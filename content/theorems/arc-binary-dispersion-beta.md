---
name: "Maximum size and a copy of the Stone–Čech compactification of the naturals with countable dispersion"
kind: general
concerns:
  properties: [arc-connected, has-countable-dispersion-set, contains-beta-nat, cardinality-2-to-c, closed-discrete-continuum, lindelof, weight-at-most-c]
status: lean
lean: TopologyByExample.ArcSize.binary
---
## Statement

There exists an arc-connected space of cardinality $2^{\mathfrak c}$
with a [countable dispersion set](../properties/has-countable-dispersion-set.md).
The space contains a copy of $\beta\mathbb N$ and a closed discrete
subset of size $2^{\mathfrak c}$. It is not Lindelöf and its
weight exceeds $\mathfrak c$.

## Proof

Use a binary version of the [tree construction](arc-dispersion-tree.md).
Write $W=2^{\mathbb N}$. Let $K=2^W$ have its product topology and
let $E$ be the same set with the discrete topology. Take $K\times E$
as the space of labels. A label $(u,v)$ permits the word $(d,i,w)$,
where $d,i$ are bits and $w\in W$ is the remaining tail, when
$d=u(w)$ for $i=1$ or $d=v(w)$ for $i=0$.
Each label permits at least one word, and constant functions account
for every word. Distinct labels disagree in one of the two functions.
A tail witnessing the disagreement gives words permitted by each and
excluded by the other.

As in the tree construction, give the nodes below height one the
coordinates
$$
v_b(t)_n=b_n\max(0,t-n(1-t)).
$$
Test openness on the permitted rays and additionally on $K\times E$.
This embeds the label space as a closed subspace. Indeed any closed
subset of labels pulls back to a closed set on every ray.
The open sets excluding a ray and its permitting labels remain open,
since permission for a fixed word is clopen in $K\times E$.
Height and the coordinates multiplied by $1-t$ are constant on the
labels and still continuous. Hence the proof with two stopped rays
still gives arcs. Each lower level is finite by finite branching.
Removing the rational levels below one leaves a totally disconnected
space by the same argument, since $K\times E$ is totally disconnected.

Fixing the first factor gives a closed discrete copy of $E$ of size
$2^{\mathfrak c}$. This gives the lower bound matching the
[upper bound by traces](arc-connected-has-countable-dispersion-set-implies-cardinality-at-most-2-to-c.md).
A closed discrete subspace of this size rules out Lindelöfness, since a
closed subspace would be Lindelöf and its singleton cover has no
countable subcover. Its points require distinct members of any base
isolating them in the subspace.

Fixing the second factor gives a copy of $K$. In the
[ultrafilter model of $\beta\mathbb N$](../spaces/stone-cech-naturals/index.md),
assign to an ultrafilter the function in $K$ with value one at $w$
exactly when the set $\{n:w_n=1\}$ coded by $w$ belongs to the
ultrafilter. The coordinate tests recover precisely the usual
clopen base on ultrafilters and separate distinct ultrafilters. $\blacksquare$
