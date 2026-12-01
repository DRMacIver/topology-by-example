---
name: Compact subsets
order: 20
status: lean
lean: TopologyByExample.Gao.isCompact_iff_bddBelow
references:
  - {source: gao-2024, locator: Remark 2}
---
## Statement

A subset $A$ is compact if and only if the lengths of its words are bounded below.

## Proof

The open sets $X\setminus K_n$ form an increasing cover as $n$ decreases.
A finite selection imposes a common lower bound on length. If $A$ is
nonempty and compact, it has such a finite subcover. The empty set satisfies
both conditions.

Conversely, choose a word $x$ of shortest length in a nonempty
lower-bounded set $A$. An open cover of $A$ has a member containing $x$,
and this member contains a basic neighbourhood $B$ of $x$. Every length
cutoff $K_n$ excluded from $B$ misses $A$ because $x$ already has length
greater than $n$. Each excluded $T_y$ meets $A$ in only finitely many
words. Their lengths lie between the lengths of $x$ and $y$, and $y$ has
at most one truncation of each length. Hence $A\setminus B$ is finite,
so finitely many additional members complete the cover. $\blacksquare$
