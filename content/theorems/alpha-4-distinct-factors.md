---
name: 'Prescribing $\alpha_4$ in products of pairwise nonhomeomorphic countable spaces'
kind: general
concerns:
  properties: [alpha-3, alpha-4, strongly-frechet-urysohn, frechet-urysohn, sequential, countable-strong-fan-tightness, almost-discrete, countable, t2]
  operators: [product, countable-power]
axioms: [pseudo-intersection-number-continuum]
status: lean
lean: TopologyByExample.Alpha.Arity.Uniform.classify_distinct
---
## Statement

Assume [$\mathfrak p=\mathfrak c$](../axioms/pseudo-intersection-number-continuum.md).
For a set $V$ and a condition $Q$ on maps $f:J\to V$ from arbitrary
sets, the following are equivalent.

* $|V|\le 2^{\mathfrak c}$ and $Q$ admits the
  [description by common answers](alpha-4-arbitrary-families.md).
  That is, for $B=\mathcal P(\mathbb N)$ there are total relations
  $R_v\subseteq B\times B$ such that $Q$ holds on $f$ exactly when
  $|J|<\mathfrak c$ and for every choice $b_j\in B$ there exists
  $t\in B$ with $R_{f(j)}(b_j,t)$ for every $j$.
* There are pairwise nonhomeomorphic countable
  [Hausdorff](../properties/t2.md)
  [almost discrete](../properties/almost-discrete.md)
  [strongly Fréchet–Urysohn](../properties/strongly-frechet-urysohn.md)
  spaces $X_v$ for $v\in V$, each failing
  [$\alpha_3$](../properties/alpha-3.md), such that for every $f:J\to V$
  the product $X_f=\prod_{j\in J}X_{f(j)}$ satisfies the following.

  1. $X_f$ has [$\alpha_4$](../properties/alpha-4.md) if and only if
     $Q$ holds on $f$.
  2. $X_f$ has [countable strong fan tightness](../properties/countable-strong-fan-tightness.md)
     if and only if $J$ is countable.
  3. Each of [sequentiality](../properties/sequential.md), the
     [Fréchet–Urysohn property](../properties/frechet-urysohn.md)
     and the strong Fréchet–Urysohn property holds in $X_f$ if and
     only if $J$ is countable and $Q$ holds on $f$.

## Proof

*From relations to distinct spaces.* Use the
[interpolation theorem](subcontinuum-interpolation.md) on $V$ to
choose functions $d_t:V\to B$ indexed by $t\in B$. Encode pairs
$(y,t)\in B^2$ by elements of $B$ using a bijection. At $v$ use
the rule which permits $(y,t)$ at question $b$ exactly when
$$
 R_v(b,y)\quad\text{and}\quad d_t(v)=\emptyset.
$$
It is total by totality of $R_v$ and interpolation on $\{v\}$.
Take $X_v$ from the [universal family](alpha-4-rules.md) for this rule.

When $|J|<\mathfrak c$, one can choose $t$ with $d_t$ constantly
$\emptyset$ on $f[J]$ by interpolation. Thus any common answer $y$
for the original questions gives a common answer $(y,t)$ for the
new ones. Conversely any new common answer gives an original one
in its first component. The universal family now gives the three
product criteria, including the size restriction.

For each $w\in V$ also take from the same universal family the
space $Y_w$ whose rule permits $(y,t)$ at any question exactly when
$d_t(w)\ne\emptyset$. Then $X_v\times Y_w$ has $\alpha_4$ exactly
when $v\ne w$. For equal indices the two requirements on $d_t$
conflict. For unequal indices use totality of $R_v$ to choose $y$
and interpolation to make $d_t(v)=\emptyset$ and
$d_t(w)=\mathbb N$. In particular, if $v\ne w$ then the products
of $X_v$ and $X_w$ with $Y_w$ differ on $\alpha_4$, ruling out a
homeomorphism between $X_v$ and $X_w$.

*From spaces to the two restrictions.* The
[classification without distinctness](alpha-4-arbitrary-families.md)
gives the relations. Each $X_v$ is infinite since it is Hausdorff
and has a nonisolated point. Transport each topology to $\mathbb N$
along a bijection. Equal transported topologies would give a
homeomorphism, so the resulting subsets of $\mathcal P(\mathbb N)$
are distinct. Hence $|V|\le 2^{\mathfrak c}$. $\blacksquare$
