---
name: 'Countable Kurepa families of paths'
order: 2
status: lean
lean: TopologyByExample.ThinBranch.traces
references:
  - source: basak-et-al-kurepa-2026
    locator: '§3, Definition 3.1, pp. 12–13'
---
## Statement

Call a family of countable subsets of $T$ a *countable Kurepa family*
if on every countable set $D\subseteq T$ it has only countably many
traces $x\cap D$. Each of the following three families has this
property if and only if $B$ is thin.

* The paths $P(b)$ of branches in $B$.
* The set $E$ of all generators.
* The whole group $G$.

## Proof

*From thinness to countable traces.* The supports in $G$ are
[countable](supports.md). Choose a countable alphabet $S$ with
$D\subseteq T_S$. Each finite chain restricts on $T_S$ to the
chain of its longest prefix over $S$. A branch leaving $S$ gives
the same kind of trace, by stopping just before the first letter
outside $S$. This accounts for only countably many traces. By
thinness there are also only countably many branches in $B$
entirely over $S$. The traces of $G$ are finite sums of those of
$E$, so they too form a countable family.

*From countable traces to thinness.* For any countable $S$ take
$D=T_S$. The branches of $B$ over $S$ give distinct traces in
all three families. $\blacksquare$
