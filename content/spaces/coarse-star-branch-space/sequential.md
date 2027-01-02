---
value: false
status: lean
lean: TopologyByExample.Alpha.TransversalStars.Coarse.not_sequential
---
For $n\in\mathbb N$ take the words beginning with the letter $n$
and followed by $1,2,\dots,n+1$ zeroes. They form a block $B_n$ of
$n+1$ comparable words. Put $D=\bigcup_n B_n$.

*The root is in the closure of $D$.* Each test meets each block
at most once. Thus $n$ tests cannot cover $B_n$, and no finite
family of tests covers $D$. Every neighbourhood of the root meets
$D$ although the root is outside $D$.

*The set $D$ is sequentially closed.* In the
[original topology](../star-branch-space/index.md), the complement
of $D$ is a neighbourhood of the root. Indeed, each star meets $D$
at most once since every word of $D$ ends in zero, and each branch
meets at most one finite block since its first letter is fixed.

If a sequence in $D$ converged to the root in the coarser topology,
its range would converge there as a set and hence would
[converge in the original topology](results/convergence.md). The
complement of $D$ would then force the range to be finite. A
finite set of nonempty words can be omitted at the root even in the
coarser topology by using singleton tests. This rules out convergence
of the sequence. Every other point is isolated, so $D$ is
[sequentially closed](../../properties/sequential.md) without being
closed. $\blacksquare$
