---
name: Size of the eligible sets
status: lean
lean: TopologyByExample.NovakAccumulation.cardinal_eligible
---
## Statement

For every countably infinite $B\subseteq\beta\mathbb N$,
the set $\overline B\setminus(B\cup D)$ has cardinality $2^{\mathfrak c}$.

## Proof

Every infinite closed subset of $\beta\mathbb N$ has cardinality
$2^{\mathfrak c}$. To see this, repeatedly split an infinite collection of
ultrafilters by a basic clopen set, retaining an infinite half and selecting
one point in the other half. The selected sequence has pairwise disjoint
supports in $\mathbb N$. Unions of these supports encode every subset of
the sequence, so its continuous extension from $\beta\mathbb N$ is
injective. When the collection is closed, the extension stays inside it.

Apply this to $\overline B$. Removing the countable set $B\cup D$
does not change its cardinality. $\blacksquare$
