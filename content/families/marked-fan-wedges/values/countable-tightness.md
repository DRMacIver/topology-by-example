---
property: countable-tightness
value: true
status: lean
lean: TopologyByExample.MarkedFanWedge.Fans.countablyTight
---
Each copy is [Fréchet–Urysohn](../../fan-wedges/values/frechet-urysohn.md).
Suppose $p∈\overline A∖A$. If $p$ lies in the closure of the trace of
$A$ on one copy, that copy supplies a countable witness. Otherwise,
every member of $F$ meets the set of indices $n$ for which $z_n$
lies in the closure of the trace. Indeed, if some member missed
all such indices, the complements of the closures of the traces
would form a neighbourhood of $p$ missing $A$. Choose a countable
witness at every such $z_n$. Their union witnesses closure at $p$.
Away from $p$ use a single punctured copy. $\blacksquare$
