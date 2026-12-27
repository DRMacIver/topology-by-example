---
name: 'Transport of dyadic smallness'
order: 13
status: lean
lean: TopologyByExample.LeftDeletion.Dyadic.transport
references:
  - source: van-mill-2013-n-homogeneity
    locator: '§6, Lemma 6.2, p. 868'
    note: 'Preservation of the deletion condition by a matching map.'
---
## Statement

Suppose the dyadic sum of $F$ at $x$ is finite. Let $h$ be an
increasing homeomorphism of the ordinary real line such that $h$
and $h^{-1}$ are $2$-Lipschitz. Then the dyadic sum of $h[F]$
at $h(x)$ is finite.

## Proof

Write $W_n(x)=[x-2^{-n},x)$. Since $h^{-1}$ is increasing and
$2$-Lipschitz, $h^{-1}[W_{n+1}(h(x))]\subseteq W_n(x)$. The map
$h$ increases outer measure by at most a factor of two, as is seen
by applying it to interval covers. Thus
$$
2^{n+1}\lambda^*(h[F]\cap W_{n+1}(h(x)))
\le 4\cdot 2^n\lambda^*(F\cap W_n(x)).
$$
These estimates bound the tail and the first term is at most one. $\blacksquare$
