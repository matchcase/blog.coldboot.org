(use-modules (haunt asset)
             (haunt builder blog)
             (haunt builder atom)
             (haunt builder assets)
             (haunt post)
             (haunt site)
             (ice-9 match)
             (srfi srfi-19)
             (html-prime)
             (theme)
             (utils))

(define* (atom-feeds-by-tag/kebab #:key
                                  (prefix "feeds/tags")
                                  (filter posts/reverse-chronological)
                                  (last-updated (current-date))
                                  (max-entries 20)
                                  (blog-prefix ""))
  (lambda (site posts)
    (map (match-lambda
           ((tag . posts)
            ((atom-feed #:file-name (string-append prefix "/" (kebabify tag) ".xml")
                        #:subtitle (string-append "Tag: " tag)
                        #:filter filter
                        #:last-updated last-updated
                        #:max-entries max-entries
                        #:blog-prefix blog-prefix)
             site posts)))
         (posts/group-by-tag posts))))

(define %collections
  `(("Recent Posts" "index.html" ,posts/reverse-chronological)))

(define about-page
  (static-page
   "About Me"
   "about.html"
   `(div (@ (style "display:flex")) 
         (img (@ (src "images/cel7t-yui.png") 
                 (style "object-fit:contain; align-self:flex-start; 
                         width: 250px; padding-top: 20px; padding-bottom: 20px")))
         (div (@ (style "flex: 1 1 auto; padding-left: 30px"))
              (h2 "Hello 👋")
              (p "I’m Sarthak Shah, a Security Engineer at Citadel AI in Tokyo. I like mathematics, pixel art and music.")
              (p "I study AI security, agent runtimes and ML theory.")
              (p "I was previously a Recognized Student at Oxford’s Department of Computer Science, where I worked on Bluetooth fuzzing with Prof. Kasper Rasmussen, and I built "
                 ,(anchor "parameterized packages" "https://summerofcode.withgoogle.com/programs/2023/projects/heQYLzrz")
                 " for GNU Guix during Google Summer of Code 2023.")
              (p "Find my work at "
                 ,(anchor "coldboot.org" "https://coldboot.org")
                 " or on " ,(anchor "GitHub" "https://github.com/matchcase")
                 ", and follow me on " ,(anchor "X" "https://x.com/matchescase") ".")
              (p "The sprite on the left is Hirasawa Yui from the manga series " (i"K-On!") ", made in a "(i "Yume Nikki") "-esque style.")))))

(site #:title "(blog . (coldboot . org))"
      #:domain "blog.coldboot.org"
      #:default-metadata
      '((author . "Sarthak Shah")
        (email  . "shahsarthakw@gmail.com"))
      #:readers (list html-reader-prime)
      #:builders (list (blog #:theme lispy-theme #:collections %collections)
                       (atom-feed)
                       (atom-feeds-by-tag/kebab)
                       about-page
                       (static-directory "css")
                       (static-directory "js")
                       (static-directory "fonts")
                       (static-directory "images")))
