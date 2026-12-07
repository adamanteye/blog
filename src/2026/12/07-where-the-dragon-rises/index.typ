#import "/page.typ": *
#import "meta.typ": desc, title
#show: conf.with(title: title, desc: desc)

#lily-score("where-the-dragon-rises.ly", p => path(p), alt: title)
