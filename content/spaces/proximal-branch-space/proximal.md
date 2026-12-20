---
value: true
status: lean
lean: TopologyByExample.ProximalTree.proximal
---
Use the uniformity of agreement on finite sets of coordinates.
In the [proximal game](../../properties/proximal.md), start monitoring
each branch coordinate and each label coordinate as soon as it has a
nondefault value at a point played. For each pair of points played,
possibly the same point twice, start monitoring all nodes in the
intersection of their supports unless both points are of the forms
$q_{b,n}$ or $r_{b,n,t}$ for the same branch $b$. Each such intersection
is countable. Indeed, two distinct branches share nodes only up to their
first disagreement.

Fix an exhaustion of each of these countable sets by increasing finite
sets. At round $m$ require agreement on the $m$th finite set from
each earlier pair and on all earlier nondefault branch and label
coordinates. If the resulting balls have a common point, every monitored
coordinate is eventually constant.

*Suppose a branch occurs infinitely often.* Its branch coordinate
eventually fixes one index $n$. If a label occurs infinitely often
thereafter, its coordinate forces the play to be eventually constant.
Otherwise the play converges to $q_{b,n}$, since each fixed node or
label coordinate differs from its value there for at most one label.

*Suppose each branch occurs only finitely often.* Every node appearing
infinitely often is monitored. It occurs at a countable-support point
or on at least two different branches. Thus the set $A$ of such nodes
is countable, and each of its nodes eventually belongs to every support.
All remaining coordinates tend to their default values. The play
converges to $p_A$. $\blacksquare$
