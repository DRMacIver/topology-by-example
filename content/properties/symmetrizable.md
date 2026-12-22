---
name: Symmetrizable
role: secondary
cross_ids:
  pi-base: P000104
lean: TopologyByExample.Develop.Symmetrizable X
lean_invariant: TopologyByExample.Develop.symm_iff
forms:
  adjective: symmetrizable
  predicate: is symmetrizable
  negation: is not symmetrizable
  plural: are symmetrizable
  plural_negation: are not symmetrizable
---
## Definition

A *symmetric distance* on $X$ is a function $d:X\times X\to[0,\infty)$
with $d(x,y)=d(y,x)$ and $d(x,y)=0$ exactly when $x=y$. Write
$B_d(x,r)=\{y:d(x,y)<r\}$.

A space is **symmetrizable** if it admits a symmetric distance such that
$U$ is open exactly when each $x\in U$ has some $r>0$ with $B_d(x,r)\subseteq U$.

Equivalently, one can test openness with decreasing sequences of sets
$B_n(x)$ satisfying $\bigcap_n B_n(x)=\{x\}$ and
$y\in B_n(x)\iff x\in B_n(y)$. Take balls of radius $1/(n+1)$.
Conversely, assign distance zero on the diagonal and distance $1/(k+1)$
to distinct points $x,y$ when $k$ is the first index with $y\notin B_k(x)$.
The ball of radius $1/(n+1)$ about $x$ is then $B_n(x)$.

## Motivation

Symmetrizability generalises [metrizability](metrizable.md) by dropping the triangle inequality while keeping symmetry and positivity of the distance function. Every [semimetrizable](semimetrizable.md) space is symmetrizable, and every symmetrizable space is [$T_1$](t1.md) and [sequential](sequential.md), though unlike semimetrizable spaces it need not be [first countable](first-countable.md). Symmetrizable spaces appear naturally as quotients of metrizable spaces and in the study of generalised metric spaces.
