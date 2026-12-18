---
name: Alexandroff–Urysohn characterisation of the Cantor set times the rationals
kind: characterisation
hypotheses: [sigma-compact, nowhere-locally-compact, zero-dimensional, second-countable, t1, homogeneous, ~countable]
spaces: [cantor-set-times-rationals]
status: lean
lean: TopologyByExample.Characterisations.alexandroff_urysohn_cantorSet_prod_rat
---
## Statement

Every [uncountable](../properties/countable.md), [$\sigma$-compact](../properties/sigma-compact.md), [nowhere locally compact](../properties/nowhere-locally-compact.md), [zero-dimensional](../properties/zero-dimensional.md), [second-countable](../properties/second-countable.md), [homogeneous](../properties/homogeneous.md) [$T_1$](../properties/t1.md) space is homeomorphic to the [product of the Cantor set and the rational numbers](../spaces/cantor-set-times-rationals/index.md).

## Proof

Because $X$ is second-countable, Lindelöf, homogeneous, and uncountable, no nonempty open subset of $X$ can be countable (otherwise its translates under homeomorphisms would cover $X$ by countably many countable open sets). Every nonempty clopen subset is therefore uncountable, $\sigma$-compact, and nowhere locally compact, and any compact subset has empty interior. Writing $X = \bigcup_n K_n$ as a countable union of compact sets and comparing with the analogous decomposition of $2^{\mathbb{N}} \times \mathbb{Q}$, a back-and-forth construction matches finite clopen partitions of decreasing diameter while at each step isolating any prescribed compact piece $K_n$ inside a finite union of basic clopen sets that avoid a dense complement; passing to the limit induces a homeomorphism $X \cong 2^{\mathbb{N}} \times \mathbb{Q}$. $\blacksquare$
