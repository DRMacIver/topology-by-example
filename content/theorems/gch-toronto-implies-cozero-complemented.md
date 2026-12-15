---
name: Under GCH, Toronto spaces are cozero complemented
kind: implication
hypotheses: [toronto]
conclusion: cozero-complemented
axioms: [gch]
status: lean
lean: TopologyByExample.TorontoTraces.cozero
---
## Statement

Assume [GCH](../axioms/gch.md). Every
[Toronto space](../properties/toronto.md) is
[cozero complemented](../properties/cozero-complemented.md).

## Proof

Let $U$ be a cozero set. If it is closed, its clopen complement
works. This covers finite spaces, since a real function with
finite range has clopen fibres when continuous.

Otherwise take $x\in\overline U\setminus U$. This is a nonisolated
point. The defining function of $U$ vanishes there and therefore
at every nonisolated point, since no two of them have
[disjoint neighbourhoods](gch-toronto-nonisolated-neighbourhoods.md).
Thus $U$ lies in the set $I$ of isolated points. By
[uniformity of labels](gch-toronto-uniform-traces.md), every
nonisolated point belongs to $\overline U$.

Since $|I|<|X|$ by nondiscreteness, $U\cup(X\setminus I)$ has
full cardinality. In this subspace the isolated points are
exactly $U$, a cozero set. Transferring by a homeomorphism shows
that $I$ is cozero in $X$. Take a continuous function defining $I$
and replace its values on $U$ by zero. The result is continuous
at isolated points and remains continuous elsewhere, since the
absolute value only decreased and the original value there was
zero. Its cozero set $I\setminus U$ works because
[$I$ is dense](toronto-isolates-dense.md). $\blacksquare$
