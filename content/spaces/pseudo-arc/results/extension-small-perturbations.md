---
name: Extending small perturbations of maps into the pseudo-arc
status: lean
lean: TopologyByExample.PseudoArcConstruction.extend_small_perturbation
---
## Statement

Give the pseudo-arc $P$ the maximum metric of its plane construction.
For every $\varepsilon>0$
there is a $\delta>0$ with the following property.

Let $X$ be compact Hausdorff with any two intersecting subcontinua
nested, let $A$ be a subcontinuum, and take continuous maps $f:X\to P$
and $\pi:A\to P$. If $d(\pi(x),f(x))<\delta$ on $A$, then $\pi$
has a continuous extension $r:X\to P$ with $d(r(x),f(x))<\varepsilon$
throughout $X$.

## Proof

An interval-valued map on a closed subset within $\alpha$ of a
continuous interval-valued map on the whole space extends with
the same error bound. Extend the difference by Tietze's theorem
with values in $[-\alpha,\alpha]$, add it to the global map and
clamp to the interval.

*Uniform choice of coordinates.* We first find $\delta>0$ so that
for every $a\in P$ we can take $b$ outside the composant of $a$,
a continuous $u:P\to[0,1]$ with $u(a)=0$, $u(b)=1$, and $\eta>0$
satisfying
$$
d(x,y)<\delta\implies |u(x)-u(y)|\le\eta,\qquad
|u(x)-u(y)|\le2\eta\implies d(x,y)<\varepsilon.
$$

Fix $p\in P$. As in [extension from a subcontinuum](extension-from-subcontinua.md),
choose a fine chart $w$ starting at $p$, with fibres of diameter
less than $\varepsilon$. By compactness choose $s>0$ so that
$|w(x)-w(y)|\le8s$ implies $d(x,y)<\varepsilon$. Choose
$\delta_p>0$ so that $d(x,y)<\delta_p$ implies $|w(x)-w(y)|<s$.

For each $a$ in the neighbourhood $w<s$ of $p$, choose $b$
with $w(b)>1-s$ outside the composant of $a$, since that
composant has empty interior. Perturb $w$ by at most $s$ to
a continuous $u$ taking $a,b$ to $0,1$, using the interval
extension observation on $\{a,b\}$. Then $\eta=3s$ and
$\delta_p$ work by the triangle inequality. A finite subcover of
$P$ by these neighbourhoods and the minimum of the corresponding
$\delta_p$ give the uniform choice.

*Extension.* Choose $a\in\pi(A)$ and use the corresponding $b,u,\eta$.
The map $u\pi$ is within $\eta$ of $uf$ on $A$. Extend it to $v$
within $\eta$ of $uf$ on $X$. There are
[fine charts at $a,b$](../../../theorems/composants-endpoint-charts.md),
so [relative approximate lifting](../../../theorems/relative-interval-lift.md)
gives $r$ extending $\pi$ with $|ur-v|\le\eta$. Thus
$|ur-uf|\le2\eta$, which gives the claimed bound. $\blacksquare$
