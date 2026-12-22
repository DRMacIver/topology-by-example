---
name: A discrete kernel from a moving closed point in a pseudonormal Alexandrov space
kind: implication
hypotheses: [alexandrov, pseudonormal, has-closed-point, ~nontrivial-point-stabilizers, ~homeomorphism-fixed-point-property]
conclusion: van-douwen-d-space
status: lean
lean: TopologyByExample.PointStabilizers.kernel_of_moving_closed
---
## Statement

Let $X$ be a [pseudonormal](../properties/pseudonormal.md)
[Alexandrov space](../properties/alexandrov.md) with a
[closed point](../properties/has-closed-point.md). Suppose some point
has [trivial stabilizer](../properties/nontrivial-point-stabilizers.md)
and there is a [fixed-point-free homeomorphism](../properties/homeomorphism-fixed-point-property.md).
Then $X$ is a [D-space](../properties/van-douwen-d-space.md).

## Proof

Let $p$ have trivial stabilizer and let $f$ be a fixed-point-free
homeomorphism. Every nonempty clopen set $U$ contains $p$ or $f^{-1}(p)$.
Indeed, if $p\notin U$ then $U$ meets each orbit
[at most once](trivial-stabilizer-clopen-orbit-intersection.md).
Thus $U$ and $f[U]$ are disjoint. Interchanging them by $f$ and
$f^{-1}$ and fixing the remaining points gives a nonidentity
homeomorphism, so $p$ must belong to $f[U]$.

Write $V_x$ for the least open neighbourhood of $x$. If $x$ is
closed then $V_x$ is [clopen](alexandrov-pseudonormal-closed-point-implies-h-space.md).
Given any closed point $x$, we have $p\in V_x$ or $p\in V_{f(x)}$.
Thus some closed point $q$ satisfies $p\in V_q$. The clopen set
$V_q\cup V_{f^{-1}(q)}$ contains both $p$ and $f^{-1}(p)$, so its
complement is empty. The closed discrete pair $\{q,f^{-1}(q)\}$
therefore works as a kernel for every open neighbourhood assignment.
$\blacksquare$
