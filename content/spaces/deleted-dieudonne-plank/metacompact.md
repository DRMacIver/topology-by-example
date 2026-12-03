---
value: true
status: lean
lean: TopologyByExample.DeletedDieudonnePlank.metacompactSpace
references:
  - {source: steen-seebach-2e, locator: "Example 89, item 3, p. 108"}
---
Every countable ordinal $x \in \omega_1$ is isolated in $F$, and every $n \in \mathbb{N}$ is
isolated in $[0, \omega]$. Removing the corner $(p, \omega)$ therefore gives a metacompact space by
the [deleted-product criterion](../../theorems/deleted-product-isolated-coordinates-metacompact.md).
Explicitly, given an open cover of $D$, choose one horizontal basic neighbourhood $U_n \times \{n\}$
for each right-edge point $(p, n)$, one vertical basic neighbourhood $\{x\} \times V_x$ for each
top-edge point $(x, \omega)$, and the singleton $\{(x, n)\}$ for each remaining point
$(x, n) \in \omega_1 \times \mathbb{N}$, each inside a member of the cover. Every point of $D$
belongs to at most three sets in this refinement (for $(x, n) \in \omega_1 \times \mathbb{N}$, at
most $U_n \times \{n\}$, $\{x\} \times V_x$, and $\{(x, n)\}$; each edge point belongs only to its
own chosen neighbourhood). $\blacksquare$
