---
name: 'Switching two adjacent $\alpha$-gaps while preserving both transversal truth values'
kind: general
concerns:
  properties: [alpha-1-5, alpha-2, alpha-3, full-transversal-dichotomy, partial-transversal-dichotomy, compact, t2, pseudonormal]
status: lean
lean: TopologyByExample.Alpha.Branch.tower_comparison
---
## Statement

Take the following two hypotheses, using the
[uniformity](../axioms/meagre-uniformity-aleph-one.md) and
[covering number](../axioms/meagre-covering-aleph-one.md)
of the meagre ideal.

1. The [Cohen trace hypothesis](../axioms/cohen-row-traces.md) and
   $\operatorname{non}(\mathcal M)=\aleph_1$.
2. The [row bounds hypothesis](alpha-scheduled-bounds.md) and
   $\operatorname{non}(\mathcal M)=\aleph_1<\operatorname{cov}(\mathcal M)$.

For each hypothesis there is a closed first-order sentence of set theory
equivalent to it in the ambient universe and satisfied by a countable
transitive model of ZFC. Both hypotheses give [the same cardinal values](alpha-bounds-diagram.md)
throughout Cichoń’s diagram, with
$\mathfrak p=\mathfrak t=\mathfrak h=\mathfrak s=\mathfrak b=\aleph_1<\mathfrak d=\mathfrak r=\mathfrak c=\aleph_2$.

For a set $T$ in [Cantor space](../spaces/cantor-set/index.md) write $\Psi(T)$ for the
[Ψ-space](../families/psi-spaces/index.md) of its branches and
$K(T)$ for the [one-point compactification](../operators/one-point-compactification.md)
of $\Psi(T)$.

Under the first hypothesis, if $K(T)$ has [$\alpha_2$](../properties/alpha-2.md) or
$\Psi(T)$ is [pseudonormal](../properties/pseudonormal.md) then $|T|\le\aleph_1$.

Under the second hypothesis there is an
[$\aleph_1$-generalised tower](alpha-interval-lower.md)
$X$ of size $\mathfrak c$ which is a
[cofinite scale](alpha-interval-positive.md) and satisfies the
[countability and interval requirements](alpha-interval-partitions.md).
Identify subsets of $\mathbb N$ with their characteristic functions.
Put $Y=\{x[\mathbb N]\mid x\in X\}$ and
$L=Y\cup\mathrm{Fin}$ where $\mathrm{Fin}$ consists of the finite
sets. Then $L$ has the [Gerlits–Nagy property](selection-principles.md)
and we have the following table. The last two columns give the
[full](../properties/full-transversal-dichotomy.md) and
[partial](../properties/partial-transversal-dichotomy.md)
transversal dichotomies of the compactification.

| Labels $T$ | $\Psi(T)$ pseudonormal | Holds / fails on $K(T)$ | Full | Partial |
| --- | --- | --- | --- | --- |
| $L$ | No | $\alpha_2$ / $\alpha_{1.5}$ | No | Yes |
| $Y$ | Yes | [$\alpha_3$](../properties/alpha-3.md) / $\alpha_2$ | No | Yes |

Both label sets, the compacta and their [first derivatives](../properties/finite-cantor-bendixson-rank.md) have
cardinality $\mathfrak c$. Each second derivative consists just of
infinity and the third is empty. There is a closed continuous
surjection $K(L)\to K(Y)$ mapping infinity to infinity. Its fibre
there is homeomorphic to a convergent sequence with its limit. All
other fibres are singletons.

## Proof

The sentences and models are supplied by the
[Cohen construction](alpha-bounds-negative.md) and the
[construction of row bounds with both category requirements](alpha-bounds-category.md).
The first hypothesis already specifies the continuum and both
category values. In the second, the [list bounds](alpha-scheduled-cardinals.md)
give $\mathfrak c=\aleph_2$. Thus the
[cardinal calculation](alpha-bounds-diagram.md) applies in both cases.

Under the first hypothesis apply the size bounds for
[$\alpha_2$](alpha-interval-compact.md) and for
[pseudonormality](alpha-interval-puncture.md) separately.

Under the second take the [tower supplied by the row bounds](alpha-interval-models.md).
Use the [deletion quotient](alpha-branch-tower-quotient.md)
for the first two conclusions in each row, the Gerlits–Nagy
property and the map with its stated fibres. Apply the
[size and rank calculation](alpha-branch-tower-size.md) to this tower.

Both compacta have $\alpha_3$ since
[$\alpha_2$ implies $\alpha_3$](alpha-2-implies-alpha-3.md).
Thus both have the [partial dichotomy](alpha-3-implies-partial-transversal-dichotomy.md).
For $K(L)$ the full dichotomy would give
[$\alpha_{1.5}$](alpha-2-full-transversal-dichotomy-implies-alpha-1-5.md),
contrary to the failure of $\alpha_{1.5}$ on $K(L)$. For $K(Y)$ the
[array of finite words](alpha-interval-rows.md) [witnesses failure](alpha-interval-full.md)
of the full dichotomy directly. $\blacksquare$

One can also use [the same array of finite words](alpha-interval-intermediate.md)
at both ends and at every intermediate stage of the deletion.
