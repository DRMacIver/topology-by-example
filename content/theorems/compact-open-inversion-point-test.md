---
name: Inversion is discontinuous when homeomorphisms close to the identity on compact sets displace a point by their inverses
kind: general
concerns: {properties: [compact-open-homeo-group, t2]}
status: lean
lean: TopologyByExample.Independence.inversion_discontinuous
---
## Statement

Let $p$ be a point of a [Hausdorff](../properties/t2.md) space $X$ and
$V$ a fixed open neighbourhood of $p$. Suppose that for every compact
$K\subseteq X$ and open neighbourhood $U$ of $p$ there is a
homeomorphism $e$ of $X$ such that

* $e^{-1}(p)\notin V$,
* $e$ fixes $K\setminus U$ pointwise, and
* $e[K\cap U]\subseteq U$.

Then inversion on the group of homeomorphisms of $X$ is discontinuous
in the [compact-open topology](../properties/compact-open-homeo-group.md).

## Proof

Direct the pairs $(K,U)$ by increasing $K$ and shrinking $U$. The
resulting net of homeomorphisms converges to the identity. Indeed, for
a subbasic test $e[L]\subseteq W$ with $L$ compact and $W$ open
containing $L$, eventually $K$ contains $L$. If $p\in L$, eventually
$U\subseteq W$. Otherwise $L$ is closed, so eventually $U$ misses $L$.

The inverse net fails the subbasic test on the singleton $\{p\}$ with
target $V$ at every index. $\blacksquare$
