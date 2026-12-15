---
name: Compact final segments
order: 4
status: lean
lean: TopologyByExample.StationaryLimits.compact_tail
---
## Statement

For every $b<\omega_1$, the final segment $[b,\omega_1)$ of the
[space](../index.md) is compact.

## Proof

First every interval $[b,a]$ is compact. Proceed by induction on $a$.
The case $a\le b$ is immediate. Otherwise take a member $U$ of an
open cover containing $a$. It contains $(c,a]$ for some $c<a$.
Indeed this is immediate at a successor, and at a limit a cofinal
set of omitted points would contain a ladder at $a$. Apply the
induction hypothesis to $[b,c]$.

Now take a member of an open cover containing $b$. Its complement
is [countable](closed-countable.md) and hence bounded by some
$a<\omega_1$. Finitely many more members suffice by compactness of
$[b,a]$. $\blacksquare$
