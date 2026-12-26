---
name: Meta-Lindelöfness after attaching lines
kind: transfer
operator: attached-lines
rule: iff-all
property: meta-lindelof
status: lean
lean: TopologyByExample.AttachedLines.metaLindelof_iff
---
## Statement

The space with [attached lines](../operators/attached-lines.md) $L(X)$ is
[meta-Lindelöf](../properties/meta-lindelof.md) if and only if $X$ is.

## Proof

Suppose $X$ is meta-Lindelöf. Restrict an open cover of $L(X)$ to the
zero section and choose a point-countable open refinement there.
For each refining set $V$ choose a member $U$ of the original cover
containing $V\times\{0\}$. Use $U\cap(V\times\mathbb R)$ in the new
cover. These open sets cover the zero section, and only those coming
from sets $V$ containing $x$ can meet the line at $x$.

On each attached line choose countably many original members covering
it and restrict them to that line minus the origin. These restrictions
are open in $L(X)$ because they are open on every line and miss the
zero section. Adding these families completes a point-countable open
refinement.

Conversely, pull an open cover of $X$ back along the projection
$L(X)\to X$, refine it by a point-countable open cover and restrict to
the zero section. $\blacksquare$
