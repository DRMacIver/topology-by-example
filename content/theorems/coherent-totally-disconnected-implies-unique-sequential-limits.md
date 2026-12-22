---
name: Coherent totally disconnected spaces have unique sequential limits
kind: implication
hypotheses: [coherent, totally-disconnected]
conclusion: unique-sequential-limits
status: lean
lean: TopologyByExample.CoherentTotallyDisconnected.uniqueSequentialLimitsSpace
---
## Statement

Every [coherent](../properties/coherent.md)
[totally disconnected](../properties/totally-disconnected.md) space has
[unique sequential limits](../properties/unique-sequential-limits.md).

## Proof

Because $X$ is totally disconnected, it is $T_1$, so every subset of $X$ is
saturated. Suppose for contradiction that a sequence $(x_n)_{n \in \mathbb{N}}$
converges to two distinct points $a$ and $b$, and let
$R = \{x_n : n \in \mathbb{N}\} \setminus \{a, b\}$. For any subset
$B \subseteq R$, both $B \cup \{a\}$ and $B \cup \{b\}$ are compact (every
open neighbourhood of $a$, or of $b$, misses at most finitely many terms of the
sequence) and saturated; by coherence their intersection $B$ is compact. The
set $R$ is infinite, since otherwise $(x_n)$ would eventually remain in the
finite set $\{a, b\}$, contradicting $T_1$ and $a \ne b$. Every subset of $R$
is compact, so $R$ is an infinite Noetherian subspace; hence $R$ contains an
infinite subset on which every nonempty relatively open set is cofinite. Any
such infinite subset is connected, contradicting total disconnectedness.
$\blacksquare$
