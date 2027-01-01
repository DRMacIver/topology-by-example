---
name: Automatic Smyth completeness in Noetherian quasi-sober spaces
kind: general
concerns:
  properties: [noetherian, quasi-sober, quasi-metrizable, completely-quasi-metrizable]
status: lean
lean: TopologyByExample.CompatibleQuasiMetric.smythComplete_of_noetherian
---
## Statement

On a [Noetherian](../properties/noetherian.md)
[quasi-sober](../properties/quasi-sober.md) space every compatible
[quasi-metric](../properties/quasi-metrizable.md) is
[Smyth complete](../properties/completely-quasi-metrizable.md).

## Proof

Let $(x_n)$ be forward Cauchy for a compatible quasi-metric $d$ on $X$.

*Finding the limit.* Among the closed sets visited infinitely often
by the sequence choose a minimal one $F$. Such sets include $X$,
and the descending chain condition gives a minimal member.
Every proper closed subset of $F$ is visited only finitely often.
Thus $F$ is nonempty and cannot be the union of two proper closed
subsets. By quasi-sobriety, $F=\overline{\{p\}}$ for some $p$.

For any open neighbourhood $U$ of $p$, the set $F\setminus U$ is
a proper closed subset of $F$. Consequently infinitely many terms lie
in $F\cap U$. Each such term satisfies $d(x_n,p)=0$ since every
neighbourhood of $x_n$ contains $p$.

*Convergence in both directions.* Given $\varepsilon>0$, take $N$
with $d(x_i,x_j)<\varepsilon/2$ for $N\le i\le j$. Choose $i\ge N$
with $x_i\in F$ and $d(p,x_i)<\varepsilon/2$. For any $j\ge i$,
choose $k\ge j$ with $x_k\in F$. Then
$$
d(p,x_j)\le d(p,x_i)+d(x_i,x_j)<\varepsilon,
\qquad
d(x_j,p)\le d(x_j,x_k)+d(x_k,p)<\varepsilon/2.
$$
This gives convergence to $p$ for the symmetrised metric. $\blacksquare$
