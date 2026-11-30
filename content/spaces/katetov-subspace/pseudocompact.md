---
value: false
status: lean
lean: TopologyByExample.KatetovSubspace.not_pseudocompactSpace_hyperfilter
---
For $m \in \mathbb{Z}$ let $I_m = \{k : \lfloor \varphi(k) \rfloor = m\}$. These sets are
pairwise disjoint, so an ultrafilter contains at most one of them. Every $u \in X$ contains one:
$\hat{k}$ contains $I_{\lfloor \varphi(k) \rfloor}$, and for $r$ irrational the open interval
$(\lfloor r \rfloor, \lfloor r \rfloor + 1)$ is a neighbourhood of $r$, so
[its set of indices belongs to $p_r$](results/points-over-reals.md), and this set lies in
$I_{\lfloor r \rfloor}$.

Let $f(u)$ be the integer $m$ with $I_m \in u$. Then $f$ is continuous, since it is constant
on the open set $\widehat{I_m} \cap X$ around each point $u$ with $I_m \in u$. It is unbounded,
since $f(\hat{k}) = m$ when $\varphi(k) = m$. So not every continuous real function on $X$ is
bounded. $\blacksquare$
