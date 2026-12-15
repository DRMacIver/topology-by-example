---
name: 'Countably compact Dieudonné complete spaces are compact'
kind: implication
hypotheses: [countably-compact, dieudonne-complete]
conclusion: compact
status: lean
lean: TopologyByExample.SatV2.compactSpace_of_countablyCompact_dieudonneComplete
---
## Statement

Every [countably compact](../properties/countably-compact.md)
[Dieudonné complete](../properties/dieudonne-complete.md) space is [compact](../properties/compact.md).

## Proof

Fix a complete uniformity inducing the topology. It suffices to show that the space is totally bounded, since a
complete totally bounded uniform space is compact. Let $E$ be an entourage; choose a symmetric entourage $F$ with
$F\circ F\subseteq E$. By Zorn's lemma there is a maximal set $A$ that is $F\circ F$-separated: no two distinct points of
$A$ are related by $F\circ F$ (the union of a chain of such sets is again such a set).

If $A$ were infinite, take a sequence of distinct points of $A$. By countable compactness it has a cluster point $p$,
so the neighbourhood $F[p]$ of $p$ contains two distinct terms $a,b$ of the sequence. Then $(a,b)\in F\circ F$,
contradicting separation. So $A$ is finite. By maximality every point $x$ is related by $F\circ F$ to some point of $A$
(or lies in $A$), and so the finitely many sets $E[a]$, $a\in A$, cover the space. Hence the space is totally
bounded, and therefore compact. $\blacksquare$
