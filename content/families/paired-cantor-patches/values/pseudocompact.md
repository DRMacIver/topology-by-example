---
property: pseudocompact
value: false
status: lean
lean: TopologyByExample.TwinPatches.Carrier.not_pseudocompact
lean_proof: 'TopologyByExample.TwinPatches.Carrier.not_pseudocompact D'
---
The set $p[K]$ is uncountable since the fibres contain at most
two points and $K$ has [size $\mathfrak c$](cardinality-c.md).
Choose $a\in C$ such that each cylinder about $a$ meets $p[K]$
uncountably. Otherwise the countably many cylinders meeting this
image countably would cover it.

Give value $0$ on the [two clopen patches](../results/sheets.md)
centred over $a$. At every other point of $K$ take the first
position where the code differs from $a$. This real function is
locally constant, since a finite prefix determines the first
difference. Every cylinder about $a$ contains codes of points
of $K$ outside the two countable patches. Thus the function is
unbounded. $\blacksquare$
