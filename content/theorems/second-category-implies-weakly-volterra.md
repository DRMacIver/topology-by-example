---
name: 'Spaces of second category are weakly Volterra'
kind: implication
hypotheses: [second-category]
conclusion: weakly-volterra
status: lean
lean: TopologyByExample.WeaklyVolterraSpace.of_secondCategory
---
## Statement

Every space of [second category](../properties/second-category.md) is
[weakly Volterra](../properties/weakly-volterra.md).

## Proof

The complement of a dense $G_\delta$ set is a countable union of
closed sets with empty interior. Two disjoint dense $G_\delta$ sets
would yield two such unions covering the space, making it meagre. $\blacksquare$
