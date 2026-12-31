---
name: Lefschetz numbers of maps factoring through another compact CW complex
kind: general
concerns:
  properties: [cw-complex, compact, fixed-point-property, euler-characteristic-zero]
status: lean
lean: TopologyByExample.Lefschetz.number_of_factorization
---
## Statement

Let $X$ and $Y$ be compact [CW-complexes](../properties/cw-complex.md).
Suppose that every continuous self-map of $Y$ is
[homotopic](../glossary/homotopy-and-retract.md) to a constant
or to the identity.

Let $p\colon X\to Y$ and $q\colon Y\to X$ be continuous.
If $f\colon X\to X$ is homotopic to the identity or to $qp$,
then its Lefschetz number belongs to
$$
\{\chi(X),\chi(Y),1\}.
$$

## Proof

The *Lefschetz number* of a continuous self-map is the alternating
sum of the traces of its maps on rational homology. For compact
CW-complexes the homology groups are finite dimensional and vanish
above some degree. Homotopic maps have the same Lefschetz number.
The identity contributes the alternating sum of Betti numbers,
which is the Euler characteristic.

In each degree the equality of traces
$\operatorname{tr}(q_*p_*)=\operatorname{tr}(p_*q_*)$
holds even when the two vector spaces have different dimensions.
Thus $L(qp)=L(pq)$. The hypothesis on $Y$ makes this either
$\chi(Y)$ or the Lefschetz number of a constant map.
A constant factors through a point, so by the same trace equality
its Lefschetz number is that of the identity on a point, namely one. $\blacksquare$
