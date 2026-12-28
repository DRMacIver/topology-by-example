---
value: false
status: lean
lean: TopologyByExample.PsiPartitions.FullTree.compact_not_strictlyFrechet
---
## Proof

Enumerate all finite binary strings as $s_n$. Let $A_n$ consist of the
codes of the strings $s_n0^k1$ for $k\in\mathbb N$. Any two of these
strings are incompatible, so each branch contains at most one of them.
Consequently $A_n$ is closed and discrete in the Ψ-space. It is infinite,
hence lies in no compact subset there, and $\infty\in\overline{A_n}$.

Choose one string $t_n$ from each such antichain. Write $[t]$ for the
clopen set of branches extending $t$ in Cantor space. For each $m$ the
open set $\bigcup_{n\ge m}[t_n]$ is dense. Indeed, every finite string
has an extension $s_n$ with $n\ge m$, and $t_n$ still extends that string.

By the Baire theorem some branch belongs to every one of these open
sets. Infinitely many chosen strings are therefore prefixes of this
branch. Its tip together with all its prefixes is compact in the
Ψ-space. The chosen sequence does not converge to $\infty$. $\blacksquare$
