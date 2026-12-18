---
name: Brouwer's characterisation of the Cantor set
kind: characterisation
hypotheses: [compact, zero-dimensional, second-countable, t1, ~has-isolated-point, ~empty-space-property]
spaces: [cantor-set]
status: lean
lean: TopologyByExample.Characterisations.brouwer_cantorSet
---
## Statement

Every nonempty [compact](../properties/compact.md) [zero-dimensional](../properties/zero-dimensional.md) [second-countable](../properties/second-countable.md) [$T_1$](../properties/t1.md) space with [no isolated points](../properties/has-isolated-point.md) is homeomorphic to the [Cantor set](../spaces/cantor-set/index.md).

## Proof

A compact zero-dimensional second-countable $T_1$ space is metrizable by Urysohn's metrization theorem, with a complete metric $d$ of diameter at most $1$. Because $X$ has no isolated points and is compact and zero-dimensional, every nonempty clopen subset can be partitioned into two nonempty clopen subsets of diameter at most half the previous bound (by covering it with finitely many disjoint clopen balls of small radius and regrouping into two nonempty unions). Iterating this splitting recursively yields a Cantor scheme of clopen sets $\{C_s : s \in \{0, 1\}^{<\omega}\}$ with $\operatorname{diam}(C_s) \to 0$ as $|s| \to \infty$ that partitions $X$ at every level. By compactness and vanishing diameter, mapping $x \in 2^{\mathbb{N}}$ to the unique point in $\bigcap_{n \in \mathbb{N}} C_{x|_n}$ defines a continuous bijection, hence a homeomorphism $2^{\mathbb{N}} \cong X$. $\blacksquare$
