---
name: Homotopy classes with a first countable source
kind: general
concerns:
  properties: [first-countable, sequential]
status: lean
lean: TopologyByExample.SeqEquiv.homotopic_iff
---
## Statement

Let $e\colon X\to Y$ be a bijection preserving convergent sequences
and their limits in both directions. For every
[first countable](../properties/first-countable.md) space $D$,
postcomposition with $e$ induces a bijection
$$[D,X]\longrightarrow[D,Y]$$
on unbased homotopy classes.

## Proof

A continuous $f\colon D\to X$ gives a sequentially continuous map
$e\circ f$, hence a continuous map since $D$ is first countable.
The same argument on $[0,1]\times D$, also first countable, carries
a homotopy from $f$ to $g$ to one from $e\circ f$ to $e\circ g$.
Applying these two observations to $e^{-1}$ gives the inverse.
$\blacksquare$
