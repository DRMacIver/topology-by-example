---
name: 'Separability of repetitions of cones'
status: lean
lean: TopologyByExample.OrbitRepetition.fan_repetition_separable_iff
order: 23
---
## Statement

The space $R(F_J)$ is separable if and only if $|J|\le\mathfrak c$.

## Proof

By the [separability criterion](separability.md) it suffices to test $F_J$.

*If $|J|\le\mathfrak c$.* Label the indices by distinct infinite binary
sequences. For each $n\in\mathbb N$ and each assignment of a bit to
every length-$n$ word, form the point of $\{0,1\}^J$ whose value at
$j$ is the assigned bit for the length-$n$ prefix of its label.
These countably many points are dense, since any finite set of
distinct labels has distinct prefixes at some common length.
The product with the interval is separable, hence so is its image
$F_J$.

*If $F_J$ is separable.* Restrict the continuous weighted coordinate
functions to a countable dense set. Their restrictions are distinct
since any two coordinates differ somewhere on the level of height one.
There are at most $\mathfrak c^{\aleph_0}=\mathfrak c$ such restrictions. $\blacksquare$
