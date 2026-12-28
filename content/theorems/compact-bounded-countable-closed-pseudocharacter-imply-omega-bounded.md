---
name: A compact set containing a prescribed countable subset
kind: implication
hypotheses: [compact-bounded, countable-closed-pseudocharacter]
conclusion: omega-bounded
status: lean
lean: TopologyByExample.CountableClosedPseudocharacter.omegaBounded
lean_proof: TopologyByExample.CountableClosedPseudocharacter.omegaBounded h2 h1
---
## Statement

Every [compact-bounded](../properties/compact-bounded.md) space of
[countable closed pseudocharacter](../properties/countable-closed-pseudocharacter.md)
is [ω-bounded](../properties/omega-bounded.md).

## Proof

Given a nonempty countable set $A$, fix for each $x\in A$ decreasing
open neighbourhoods $U_n(x)$ whose closures intersect in $\{x\}$.
Together these form a countable family of nonempty open sets. Choose a
compact set $K$ meeting every member.

If any $x\in A$ lay outside $K$, the
[increasing cover argument](countable-closed-pseudocharacter-implies-strongly-kc.md)
would give an $n$ with $U_n(x)$ disjoint from $K$. Thus $A\subseteq K$.
The space is [Hausdorff](countable-closed-pseudocharacter-implies-t2.md),
so $K$ is closed. Hence $\overline A$ is a closed subset of a compact
space and is compact. The empty set has compact closure as well.
$\blacksquare$
