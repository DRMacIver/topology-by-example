---
name: 'An open retained set'
order: 16
status: lean
lean: TopologyByExample.IsolatedTwins.before_open
---
## Statement

In the [modified system](moving.md) the retained set $K$ is
open in the ambient space.

## Proof

Each child of a retained point is retained. By well-founded
induction every point of its patch is retained, using the
[recursive formula](../../paired-cantor-patches/results/patches.md).
Each point of $K$ thus has an ambient open patch inside $K$. $\blacksquare$
