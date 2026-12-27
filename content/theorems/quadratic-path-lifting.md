---
name: 'Lifting paths through iterated quadratic maps'
kind: general
concerns: {properties: [path-connected]}
status: lean
lean: TopologyByExample.exists_quadratic_path_lift_iterate
---
## Statement

Let $p,g:[0,1]\to\mathbb C$ be continuous and put $f_c(w)=w^2+c$.
Given $n\ge0$ and $z$ with $f_{p(0)}^n(z)=g(0)$, there is a continuous
$h:[0,1]\to\mathbb C$ satisfying
$$
h(0)=z,\qquad f_{p(t)}^n(h(t))=g(t).
$$

## Proof

For $n=0$ take $h=g$. For $n+1$ first lift $g$ through $n$ steps
with initial value $f_{p(0)}(z)$, obtaining $k$. Then take a
[continuous square root](continuous-path-root.md) of $k-p$ with
initial value $z$. This is the desired lift, even when $k(t)=p(t)$
at some times. $\blacksquare$
