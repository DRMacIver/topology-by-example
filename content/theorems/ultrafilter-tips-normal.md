---
name: An extension by ultrafilter tips is normal exactly when sets of nodes code all sets of tips
kind: general
concerns: {properties: [normal, completely-normal, ultranormal]}
status: lean
lean: TopologyByExample.TipExtension.normal_iff
---
## Statement

The [extension by ultrafilter tips](ultrafilter-tips.md) of a family $(U_i)_{i\in I}$ is
[normal](../properties/normal.md) if and only if for every
$B\subseteq I$ there is a *code*, a set $P\subseteq\mathbb N$ such that
$$
P\in U_i\quad\Longleftrightarrow\quad i\in B.
$$

## Proof

Call a set of nodes large at a tip if it belongs to the ultrafilter
there. [Every set of tips is closed](ultrafilter-tips.md). In a normal
extension separate the tips indexed by $B$ and its complement by disjoint
open sets. The node part of the first open set is large at the first group of tips and disjoint from a large set at
each tip of the second group. Hence it is a code for $B$.

Conversely the code condition gives
[clopen separation of separated sets](ultrafilter-tips-clopen.md).
Apply this to disjoint closed sets. $\blacksquare$
