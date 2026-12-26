---
name: Two continuous extensions from the natural numbers
order: 8
status: lean
lean: TopologyByExample.UltrafilterIntervals.Domain.coincident_extensions
references:
  - source: clontz-williams-2025-separation
    locator: 'Example 4.5, p. 5 of the preprint'
    note: 'Coincidence of two maps on the natural numbers in the construction with doubled free ultrafilters.'
---
## Statement

There are continuous maps $F,G:\beta\mathbb{N}\to Y(U)$ agreeing
exactly on the principal ultrafilters.

## Proof

Choose $x\in U$. Let $y_n$ be the ordinary point $x+r_{n+1}$ whenever
this belongs to $U$, and the ordinary $x$ otherwise. Eventually
$y_n\in B_n^+(x)$ and $y_n\to x$ on the ordinary line.

Take $F$ and $G$ to send the principal ultrafilter at $n$ to $y_n$.
For $p\in\mathbb{N}^*$ put
$$
F(p)=x,\qquad G(p)=(x,+,p).
$$
These are distinct limits of $(y_n)$ along $p$. For $F$ use ordinary
convergence and the fact that $p$ contains all cofinite sets. For $G$
each $W(x,+,A)$ with $A\in p$ contains $y_n$ for all sufficiently
large $n\in A$.

Each map is continuous on the remainder with its subspace topology,
one by constancy and the other by the [fibre embedding](fibres.md).
To see continuity on $\beta\mathbb{N}$, let $H$ be either map and let
$V$ be an open neighbourhood of $H(p)$ for $p\in\mathbb{N}^*$.
Choose $B\in p$ with $H(B^*)\subseteq V$, where
$B^*=\{q\in\mathbb{N}^*:B\in q\}$. Also $A=\{n:y_n\in V\}\in p$ by
the limit property. The basic clopen $\widehat{A\cap B}$ is then a
neighbourhood of $p$ mapped into $V$. The principal points are isolated. $\blacksquare$
