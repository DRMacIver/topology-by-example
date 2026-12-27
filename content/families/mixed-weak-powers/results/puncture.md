---
name: 'A nonrealcompact puncture for uncountable index sets'
order: 17
status: lean
lean: TopologyByExample.WeakProduct.Switch.puncture_not_realcompact
---
## Statement

If $I$ is uncountable, the punctured space
$P=M(G,I,L)\setminus\{b\}$ is not [realcompact](../../../properties/realcompact.md).

## Proof

Let $u_i$ be the point obtained from $b$ by interchanging $1$ and
$\star$ at $i$ alone, and $u_{ij}$ the point obtained by making that
change on the set $\{i,j\}$. For fixed $i$ all but finitely many
$u_{ij}$ belong to any given neighbourhood of $u_i$, by the finite
coordinate tests.

Choose distinct indices $i_0,i_1,\ldots$. For each continuous
$f:P\to\mathbb R$ the sequence $f(u_{i_n})$ converges. Indeed, for
each $i$ there are only countably many $j$ with
$f(u_{ij})\ne f(u_i)$, by applying the preceding observation to a
countable local base at $f(u_i)$. Choose $j$ outside all exceptional
sets for $i=i_n$. Then
$$
 f(u_{i_n})=f(u_{i_nj})=f(u_{ji_n})\longrightarrow f(u_j).
$$

Thus the evaluation images of $u_{i_n}$ converge in the power of
$\mathbb R$ indexed by all continuous real functions on $P$. If
$P$ were realcompact, evaluation would be a closed embedding and
$u_{i_n}$ would converge in $P$. But in the Hausdorff space
$M(G,I,L)$ the sequence converges to the missing point $b$. $\blacksquare$
