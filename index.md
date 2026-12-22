---
layout: default
title: About
# The buttons under the bio. Icons come from the link (see _includes/link-icon.html).
links:
  - label: gu.nat@northeastern.edu
    url: mailto:gu.nat@northeastern.edu
  - label: GitHub
    url: https://github.com/nayugu
  - label: LinkedIn
    url: https://www.linkedin.com/in/nayugu/
  - label: Coursework
    url: /coursework.html
    icon: book
---

{% include style.html %}
<style>
  .nav-links .nav-link[href$="index.html"] {
    opacity: 1 !important;
    font-weight: 600 !important;
  }
  .about-links {
    display: flex;
    flex-wrap: wrap;
    gap: 0.5rem;
    margin: 2.5rem 0 1rem !important;   /* breathing room between the bio and the buttons */
  }
</style>

<div class="page" markdown="1">

# Hi! I'm Nathan

I'm a CS + Math student at Northeastern. I'm most drawn to computer vision and animation. I like making things I can see. I also love learning how the body works, so I'm studying human movement science. Robotics is where those two worlds meet. Thanks for checking out my profile :)

<p class="link-pills about-links">{% for l in page.links %}<a href="{{ l.url }}"{% if l.url contains "://" %} target="_blank" rel="noopener"{% endif %}>{% include link-icon.html link=l %}<span>{{ l.label }}</span></a>{% endfor %}</p>

{% comment %}

- CV: [PDF](/files/cv.pdf)
{% endcomment %}

</div>
