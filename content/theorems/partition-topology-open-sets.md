---
name: Open sets in a partition topology are the saturated sets
kind: general
status: lean
lean: TopologyByExample.PartitionTopology.isOpen_quotient_iff
references:
  - {source: steen-seebach-2e, locator: 'Example 5, pp. 43–44'}
---
## Statement

Let $\sim$ be an equivalence relation on $X$, and give $X$ the topology
induced by the quotient map to the discrete set $X/{\sim}$. A set $U\subseteq X$
is open exactly when
$$x\in U\text{ and }x\sim y\quad\Longrightarrow\quad y\in U.$$
These are precisely the unions of equivalence classes.

## Proof

A preimage of a subset of the quotient contains either every point of an
equivalence class or none of them. Conversely, if $U$ satisfies the stated
condition, it is the preimage of its image in the quotient, and this image
is open in the discrete topology. This proves the characterization.
$\blacksquare$
