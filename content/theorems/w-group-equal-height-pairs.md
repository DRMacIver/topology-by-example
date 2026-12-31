---
name: Equal-height pairs over a long order in a W-group
kind: general
concerns: {properties: [embeds-in-w-group, t2, linearly-orderable, separable]}
status: lean
lean: TopologyByExample.ChartWGroup.paired_unique
---
## Statement

Let $L$ be a nonempty linear order without a greatest element, with
the [order topology](../properties/linearly-orderable.md). Suppose
each nonempty set bounded above has a supremum, every countable set
is bounded above, and there is a dense $D\subseteq L$ with countable
initial segments. Let $T$ be [separable](../properties/separable.md)
and $f:L\times T\to X$ continuous. Suppose $X$ is
[Hausdorff](../properties/t2.md) and
[embeds in a topological $W$-group](../properties/embeds-in-w-group.md).

There is a closed cofinal $C\subseteq L$ with the following property
for each $c\in C$. Suppose $p,q\in X$ and for every $b<c$ and every
pair of neighbourhoods $U$ of $p$ and $V$ of $q$ there are $x,z\in(b,c)$
and $t\in T$ with $f(x,t)\in U$ and $f(z,t)\in V$. Then $p=q$.

## Proof

Regard $X$ as a subspace of a topological $W$-group $G$. The group is
regular by its compatible uniformity. Apply
[uniform diagonal control](w-space-uniform-diagonal.md) to
$$
d(x,z,t)=f(x,t)f(z,t)^{-1},
$$
which takes the value $1$ whenever $x=z$.

Fix a resulting $c$. Suppose $p\ne q$ and choose disjoint open
neighbourhoods $U$ of $p$ and $V$ of $q$ in $X$. Write $V=X\cap A$
with $A$ open in $G$. Choose neighbourhoods $W$ of $1$ and $B$ of
$q$ in $G$ with $WB\subseteq A$. For some $b<c$, every $x,z\in(b,c)$
and $t\in T$ satisfy $d(x,z,t)\in W$. Choose such a triple with
$f(x,t)\in U$ and $f(z,t)\in X\cap B$. Then $f(x,t)\in WB$ and
hence $f(x,t)\in V$, a contradiction. This argument only uses
Hausdorffness in the subspace $X$. $\blacksquare$
