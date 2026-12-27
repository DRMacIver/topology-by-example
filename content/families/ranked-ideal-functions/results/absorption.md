---
name: 'Splitting off a target factor'
order: 9
status: lean
lean: TopologyByExample.IdealPoint.System.absorb
---
## Statement

Let $D$ be infinite and $Y$ any space. For every
[one-point space of an ideal](../../ideal-point-spaces/index.md)
on $D$ there is a homeomorphism
$$
 C_p(X_{\mathcal I},Y)\ \cong\ C_p(X_{\mathcal I},Y)\times Y.
$$

## Proof

If the ideal contains an infinite set $B$, make room for one
extra label by a bijection $B\sqcup\{*\}\to B$ and fix the
remaining labels. The change in an exceptional set is confined
to $B$, so it does not affect smallness. If every small set is
finite, any bijection $D\sqcup\{*\}\to D$ works.

Reindex the values by this bijection, keeping the value at the
added point $p$. The value at $*$ is arbitrary and the remaining
map is continuous precisely when the original map is. Each
coordinate in either direction is obtained by evaluation. $\blacksquare$
