---
value: true
status: lean
lean: instance
---
## Proof

For every point $x$ and countable ordinal $\beta$, let $C(x, \beta)$ be the set of functions agreeing with $x$ at every $\alpha \le \beta$. Every neighbourhood of $x$ contains some $C(x, \beta)$: an open interval $(l, u)$ containing $x$ contains $C(x, \beta)$ once $\beta$ is at least the first ordinals where $l$ and $u$ differ from $x$. Conversely, $C(x, \beta)$ is a neighbourhood of $x$: choose $\gamma > \beta$; the points $l$ and $u$ obtained from $x$ by subtracting and adding $1$ at $\gamma$ satisfy $l < x < u$, and every point of $(l, u)$ agrees with $x$ on $[0, \beta]$. Given countably many neighbourhoods of $x$, the corresponding countable ordinals have a countable upper bound $\beta$, and $C(x, \beta)$ lies in all of them. So a countable intersection of open sets is open. $\blacksquare$
