---
name: Spaces with a generic point and countably many endomorphisms are second-countable
kind: implication
hypotheses: [has-generic-point, countable-endomorphisms]
conclusion: second-countable
status: lean
lean: TopologyByExample.secondCountableTopology_of_hasGenericPoint_of_countableEndomorphisms
---
## Statement

Every space that [has a generic point](../properties/has-generic-point.md) and [countably many continuous self-maps](../properties/countable-endomorphisms.md) is [second-countable](../properties/second-countable.md).

## Proof

If $X$ has at most one point, it has finitely many open sets and is therefore second-countable. Otherwise let $p \in X$ be a generic point and choose $q \neq p$. For each open set $U \subseteq X$, define $f_U : X \to X$ by sending $U$ to $p$ and $X \setminus U$ to $q$. Every nonempty open set contains $p$, so the preimage of any open set $V$ under $f_U$ is empty (if $V = \varnothing$), $X$ (if $q \in V$), or $U$ (if $V \ne \varnothing$ and $q \notin V$), all of which are open. Since $p \neq q$, the assignment $U \mapsto f_U$ is injective. Because $X$ has only countably many continuous self-maps, the entire topology is countable and forms a countable basis. $\blacksquare$
