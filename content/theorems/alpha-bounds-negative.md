---
name: 'Consistency of the Cohen trace hypothesis with $\operatorname{non}(\mathcal M)=\aleph_1$'
kind: general
status: lean
lean: TopologyByExample.Forcing.RowBounds.negative_certificate
---
## Statement

There is a closed first-order sentence of set theory expressing
in the ambient universe of sets the conjunction of the
[Cohen trace hypothesis](../axioms/cohen-row-traces.md) and
[$\operatorname{non}(\mathcal M)=\aleph_1$](../axioms/meagre-uniformity-aleph-one.md).
A countable transitive model of ZFC satisfies this sentence.

## Proof

*The sentence.* Read two sets $A,W$ as sequences by putting
$$
 A_\xi=\{n<\omega:(\xi,(0,n))\in A\},\qquad
 W_k=\{n<\omega:(k,n)\in W\}
$$
for $\xi<\omega_2$ and $k<\omega$. For every $A$ require a
countable family $\mathcal L$ such that for each $E\in\mathcal L$
the indices $\xi$ with $A_\xi\subseteq E$ are cofinal in $\omega_2$.
Require also that for every $W$, if each $W_k$ meets every
$E\in\mathcal L$, then some $A_\xi$ meets every $W_k$.

All the quantifiers are first-order, with countability given by
an injection into $\omega$. Every pair of sequences of the
specified lengths can be encoded this way. Intersecting each
$E$ with $\omega$ changes neither condition, so this expresses
exactly the trace clause.

Add injections in both directions between $\mathcal P(\omega)$
and $\omega_2$, expressing $\mathfrak c=\aleph_2$. Add also the
[two category clauses](alpha-bounds-category.md) expressed by
codes in Cantor space. These give
$\operatorname{cov}(\mathcal M)>\aleph_1$, the remaining part of
the trace hypothesis, and $\operatorname{non}(\mathcal M)=\aleph_1$.

*One model.* Take a countable transitive model $M$ of ZFC and
[GCH](../axioms/gch.md), as in the
[ground model construction](alpha-bounds-model.md). Add
$\omega_2^M$ Cohen reals over $M$. The
[Cohen extension theorem](cohen-row-traces-extension.md) gives
all three parts of the trace hypothesis in this extension.
The [argument with countably many codes](alpha-bounds-product.md)
applies to this same forcing over $M$. The first $\omega_1$
Cohen reals cannot be covered by countably many coded nowhere
dense sets. The codes together use only countably many coordinates,
and a real at a fresh coordinate avoids all their sets. Thus these
reals witness the additional uniformity clause in the same
countable transitive extension. $\blacksquare$
