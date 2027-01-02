---
name: 'Under countable traces, $\alpha_2$ on compactified branches bounds the number of labels'
kind: general
concerns:
  properties: [alpha-2]
  operators: [one-point-compactification]
  spaces: [cantor-set]
status: lean
lean: TopologyByExample.Alpha.Branch.small_of_two
---
## Statement

Assume the first clause of the
[Cohen trace hypothesis](../axioms/cohen-row-traces.md).
Let $T\subseteq 2^{\mathbb N}$ and let $K(T)$ be the
[one-point compactification](../operators/one-point-compactification.md)
of the [Ψ-space](../families/psi-spaces/index.md) on the branches
$\{x\restriction n\mid n\in\mathbb N\}$ for $x\in T$.
If $K(T)$ has [$\alpha_2$](../properties/alpha-2.md),
then $|T|\le\aleph_1$.

## Proof

Suppose $|T|>\aleph_1$ and choose distinct
$x_\xi\in T$ for $\xi<\omega_2$.
[Cantor space](../spaces/cantor-set/index.md) has a countable
base of finite prefix cylinders. By the
[closed cover form of the trace clause](cohen-closed-covers.md)
there are cofinal $D_n\subseteq\omega_2$ such that for any
countable closed cover of the chosen points, some member of
the cover contains a whole set
$$
 S_n=\{x_\xi\mid \xi\in D_n\}.
$$
Each $S_n$ is infinite since $D_n$ is cofinal and the points
are distinct.

Apply the [closed cover argument for $\alpha_2$ on branches](alpha-branch-meagre.md)
to these infinite sets. It gives closed sets $K_j$ in Cantor
space covering $T$ such that $S_n\setminus K_j$ is infinite for
all $n,j$. This is a countable closed cover of the chosen points
with no member containing any $S_n$, a contradiction.
$\blacksquare$

There is a [separate bound from pseudonormality of the puncture](alpha-interval-puncture.md).
