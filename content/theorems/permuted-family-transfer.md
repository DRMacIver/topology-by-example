---
name: Transfer for a finite family of maps permuted by a covering group
kind: general
concerns:
  properties: [torsion-free-homology, trivial-first-homology]
status: lean
lean: TopologyByExample.SingularDescent.split
---
## Statement

Let $p\colon D\to X$ and $r\colon Z\to Y$ be
[quotient coverings](flat-bundle-cover.md). Suppose the group acting
on $D$ permutes a finite family of continuous maps $w_i\colon D\to Y$.
Thus for each group element $g$ there is a permutation $\sigma$ of
the indices such that $w_i g=w_{\sigma(i)}$ for all $i$.

Let $j\colon Y\to X$, $a\colon Z\to D$ and $e\colon Y\to Y$ be
continuous. Suppose
$$
jr=pa,\qquad w_o a=r,\qquad e w_i a=w_i a\quad(i\ne o)
$$
for some index $o$. In every degree and over any commutative ring
$R$, there is a linear map $T\colon H_n(X;R)\to H_n(Y;R)$ with
$$
Tj_*=\mathrm{id}-e_*.
$$
In particular, $j_*$ is injective on $\ker e_*$.

## Proof

Write $f_\#$ for the map on singular chains induced by $f$.
Since precomposition by a group element permutes the terms of
$\sum_i(w_i)_\#$, this sum
[descends](singular-chain-descent.md) to a chain map $t$ with
$t p_\#=\sum_i(w_i)_\#$.

Put $c=\mathrm{id}-e_\#$. Then
$$
c t j_\# r_\# = c t p_\# a_\#
=\sum_i c(w_i a)_\#=c r_\#.
$$
Indeed $c(w_i a)_\#=0$ for $i\ne o$. Since each singular simplex
of $Y$ lifts through $r$, its chain map $r_\#$ is surjective.
Cancelling gives $c t j_\#=c$. The map induced by $ct$ on homology
therefore has the required property. $\blacksquare$
