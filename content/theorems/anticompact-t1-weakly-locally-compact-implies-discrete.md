---
name: Weakly locally compact T₁ anticompact spaces are discrete
kind: implication
hypotheses: [anticompact, t1, weakly-locally-compact]
conclusion: discrete
axioms: []
status: lean
lean: TopologyByExample.discreteTopology_of_anticompactSpace_of_t1Space_of_weaklyLocallyCompactSpace
---
## Statement

Every [weakly locally compact](../properties/weakly-locally-compact.md) $T_1$
[anticompact](../properties/anticompact.md) space is
[discrete](../properties/discrete.md).

## Proof

Let $x$ be a point of $X$. By weak local compactness, $x$ has a compact neighbourhood
$K$. Since $X$ is anticompact, $K$ is finite, so $K \setminus \{x\}$ is finite and
therefore closed in the $T_1$ space $X$. Its complement $X \setminus (K \setminus \{x\})$
is an open neighbourhood of $x$, so $\{x\} = K \cap (X \setminus (K \setminus \{x\}))$
is a neighbourhood of $x$, and hence $\{x\}$ is open. As $x$ was arbitrary, $X$ is
discrete. $\blacksquare$
