---
name: Coding partitions of the tips by sets of nodes
kind: general
concerns: {properties: [normal, completely-normal, ultranormal]}
status: lean
lean: TopologyByExample.TipExtension.normal_iff
---
## Statement

The [extension by ultrafilter tips](ultrafilter-tips.md) is
[normal](../properties/normal.md) if and only if for every
$B\subseteq I$ there is a set $P\subseteq\mathbb N$ such that
$$
P\in U_i\quad\Longleftrightarrow\quad i\in B.
$$

## Proof

In a normal extension separate the tips indexed by $B$ and its
complement by disjoint opens. The node part of the first open is
large at the first group of tips and disjoint from a large set at
each tip of the second group.

Conversely the code condition gives
[clopen separation of separated sets](ultrafilter-tips-clopen.md).
Apply this to disjoint closed sets. $\blacksquare$
