---
name: "Closed continuous images of D-spaces"
kind: general
concerns:
  properties: [van-douwen-d-space]
status: lean
lean: TopologyByExample.VanDouwenDSpace.closed_image
references:
  - source: gruenhage-2011-d-spaces
    locator: '§7, Theorem 7.1'
    note: 'Closed images and perfect preimages, attributed to Borges and Wehrly.'
---
## Statement

Let $f:X\to Y$ be a continuous closed surjection. If $X$ is a
[D-space](../properties/van-douwen-d-space.md), so is $Y$.

## Proof

Given a neighbourhood assignment $N$ on $Y$, assign
$f^{-1}(N(f(x)))$ to $x$. Take a closed discrete kernel $D$ for
this assignment. Every subset of $D$ is closed in $X$, so every
subset of $f(D)$ is closed in $Y$ by closedness of $f$. Thus $f(D)$
is closed discrete. Its assigned neighbourhoods cover $Y$ by
surjectivity. $\blacksquare$
