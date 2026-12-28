---
name: 'Patches by well-founded descent'
order: 7
status: lean
lean: TopologyByExample.TwinPatches.Forest.construct
---
## Statement

Suppose some codes $a$ carry pairs of sequences $y_{bn}$ and
clopen blocks $V_{bn}$ as in the [branch construction](branches.md),
with mutually disjoint blocks omitting $a$ and approaching $a$
on each side. Suppose descent from a parent $(a,b)$ to its
children $y_{bn}$ is well founded. Give childless points singleton
patches and put
$$
 P_{(a,b)}=\{(a,b)\}\cup\bigcup_n
 \bigl(P_{y_{bn}}\cap p^{-1}[V_{bn}]\bigr)
$$
at the other points. These are coherent paired patches.

## Proof

The recursion is well defined by well-foundedness. Each child
belongs to its parent's patch since its code belongs to the
corresponding block. The patch is countable by induction and
countable unions. On a fixed block the parent agrees with the
corresponding child patch, since the other blocks and the parent
code miss it. This gives injectivity of the code on the patch by
induction. At a point in that block, intersect a cylinder witnessing
the child's coherence with a smaller cylinder inside the block.
This proves coherence for the parent. At the parent itself the
agreement is automatic. The twins' patches are disjoint since
their central points are different and all the blocks on the two sides
are mutually disjoint.

The projected pieces are compact by induction, as cuts of compact
sets by clopen blocks. One member of an open cover containing
the central code covers all late pieces. Finitely many compact
pieces remain, so the projection is compact. $\blacksquare$
