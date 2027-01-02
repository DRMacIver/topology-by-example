---
name: 'A family of $2^{\mathfrak c}$ countable spaces with $\alpha_4$ in squares and failure in mixed pairs'
kind: general
concerns:
  properties: [alpha-3, alpha-4, strongly-frechet-urysohn, frechet-urysohn, sequential, countable-strong-fan-tightness, almost-discrete, countable, t2]
  operators: [product, countable-power]
axioms: [pseudo-intersection-number-continuum]
status: lean
lean: TopologyByExample.Alpha.Arity.incompatible_family
---
## Statement

Assume [$\mathfrak p=\mathfrak c$](../axioms/pseudo-intersection-number-continuum.md).
There are $2^{\mathfrak c}$ pairwise nonhomeomorphic countable
[Hausdorff](../properties/t2.md)
[almost discrete](../properties/almost-discrete.md)
[strongly Fréchet–Urysohn](../properties/strongly-frechet-urysohn.md)
spaces $X_v$, each failing [$\alpha_3$](../properties/alpha-3.md).
Write $V$ for their index set. For every $f:J\to V$ the product
$X_f=\prod_{j\in J}X_{f(j)}$ satisfies the following criteria.

* $X_f$ has [$\alpha_4$](../properties/alpha-4.md) if and only if
  $|J|<\mathfrak c$ and $f(i)=f(j)$ for all $i,j\in J$.
* $X_f$ has [countable strong fan tightness](../properties/countable-strong-fan-tightness.md)
  if and only if $J$ is countable.
* Each of [sequentiality](../properties/sequential.md), the
  [Fréchet–Urysohn property](../properties/frechet-urysohn.md)
  and the strong Fréchet–Urysohn property holds in $X_f$ if and
  only if $J$ is countable and $f(i)=f(j)$ for all $i,j\in J$.

## Proof

*The spaces.* Take a set $B$ of size $\mathfrak c$. On the
$\mathfrak c$ vertices of $B\times\{0,1\}$ let $\mathcal K$
consist of the graphs of partial functions from $B$ to $\{0,1\}$.
A set belongs to $\mathcal K$ exactly when it contains no pair
$(b,0),(b,1)$ with the same $b$. Thus $\mathcal K$ is closed under
subsets and contains the empty set and all singletons.

Apply the [theorem on choices of vertices](alpha-4-branch-families.md).
For each total function $v:B\to\{0,1\}$ take the space $X_v$
associated with its graph. These functions form a set $V$ of size
$2^{\mathfrak c}$.

*Products of copies of one space.* If $f(i)=f(j)$ for all $i,j\in J$,
any choice of one vertex from each graph has range in $\mathcal K$.
Indeed it is empty when $J$ is empty and otherwise lies in the
common graph. Thus the family is compatible.

*Products using distinct functions.* Suppose $f(i)\ne f(j)$.
Choose $b\in B$ at which they differ. From each graph $f(k)$ take
the vertex $(b,f(k)(b))$. This choice uses both $(b,0)$ and $(b,1)$,
so the family is incompatible. This proves the criteria.

*Distinct homeomorphism types.* If $v\ne w$ then $X_v^2$ has
$\alpha_4$ and $X_v\times X_w$ fails it. A homeomorphism between
$X_v$ and $X_w$ would induce a homeomorphism of these two products.
$\blacksquare$

This is the largest possible size of such a family. Each space is
infinite since it is Hausdorff and has a nonisolated point. A bijection
with $\mathbb N$ transports its topology to a subset of
$\mathcal P(\mathbb N)$, and two spaces giving the same subset are
homeomorphic. There are $2^{\mathfrak c}$ such subsets.
