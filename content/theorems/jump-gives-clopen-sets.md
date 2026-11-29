---
name: A jump in a linear order gives a clopen set
kind: general
status: lean
lean: TopologyByExample.isClopen_Iic_of_covBy
concerns:
  properties: [linearly-orderable]
---
## Statement

Let $X$ carry the order topology of a linear order $<$, and let $c < d$ in $X$
with no point strictly between them. Then $\{x : x \le c\}$ is open and closed.

## Proof

It is closed, since its complement $\{x : x > c\}$ is an open ray. It is open,
since it equals the open ray $\{x : x < d\}$: a point $x < d$ satisfies $x \le c$,
as otherwise $c < x < d$. $\blacksquare$

Its complement $\{x : x \ge d\}$ is then open and closed as well.
