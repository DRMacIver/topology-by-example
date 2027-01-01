---
name: 'A universal family for $\alpha_4$ in products'
kind: general
concerns:
  properties: [alpha-3, alpha-4, strongly-frechet-urysohn, frechet-urysohn, sequential, countable-strong-fan-tightness, almost-discrete, countable, t2]
  operators: [product, countable-power]
axioms: [pseudo-intersection-number-continuum]
status: lean
lean: TopologyByExample.Alpha.Arity.Uniform.realize_rules
---
## Statement

Assume [$\mathfrak p=\mathfrak c$](../axioms/pseudo-intersection-number-continuum.md).
Put $B=\mathcal P(\mathbb N)$. A *rule* is a relation
$R\subseteq B\times B$. Say question $b$ permits answer $t$ when
$R(b,t)$ holds. A rule is *total* if every question permits some
answer. A family of rules $(R_j)_{j\in J}$ is *compatible* if
$$
 \forall b:J\to B\quad\exists t\in B\quad
 \forall j\in J\quad R_j(b(j),t).
$$

There are spaces $X_R$ indexed by all rules. For each total rule
$R$, the space $X_R$ is countable,
[Hausdorff](../properties/t2.md),
[almost discrete](../properties/almost-discrete.md) and
[strongly Fréchet–Urysohn](../properties/strongly-frechet-urysohn.md)
and fails [$\alpha_3$](../properties/alpha-3.md).
For every family of rules $(R_j)_{j\in J}$ the product
$X=\prod_{j\in J}X_{R_j}$ satisfies the following criteria.

* $X$ has [$\alpha_4$](../properties/alpha-4.md) if and only if
  $|J|<\mathfrak c$ and the family is compatible.
* $X$ has [countable strong fan tightness](../properties/countable-strong-fan-tightness.md)
  if and only if $J$ is countable.
* Each of [sequentiality](../properties/sequential.md), the
  [Fréchet–Urysohn property](../properties/frechet-urysohn.md) and
  the strong Fréchet–Urysohn property holds in $X$ if and only if
  $J$ is countable and the family is compatible.

## Proof

*Reserving an answer.* Choose an injection $e:B\to B$ missing a
point $t_*$. Replace each rule $R$ by $R'$ which at $b$ permits
precisely the answers $e(t)$ for which $R(b,t)$ holds. This preserves
totality and compatibility. A common answer $t$ gives the new common
answer $e(t)$. Conversely, for a nonempty family every new common
answer is in the image of $e$ and has a unique preimage which works
throughout the original family. The empty family is always compatible.

*Products.* By the hypothesis,
[Martin's axiom for $\sigma$-centred posets](p-eq-c-implies-martins-axiom-sigma-centred.md)
holds. Take the [supports on a countable matrix](alpha-4-branch-supports.md)
and apply the [product criterion](alpha-4-branch-products.md).
Use for $X_R$ the space associated there with $R'$. Since compatibility
is preserved, this gives all three criteria. These spaces are countable
and Hausdorff with exactly one nonisolated point by the proof of the
product criterion. For a total rule the family with just that rule
is compatible, giving strong Fréchet selection.

*Failure of $\alpha_3$.* Let $Y$ be the space given by the product
criterion for the rule permitting only $t_*$ at every question.
It is strongly Fréchet–Urysohn by totality, so has
[$\alpha_4$](strongly-frechet-urysohn-implies-alpha-4.md).
No $R'$ permits $t_*$, so $X_R\times Y$ fails $\alpha_4$.
If $X_R$ had $\alpha_3$ then
[its product with $Y$ would have $\alpha_4$](product-alpha-3-alpha-4.md).
Thus $X_R$ fails $\alpha_3$. $\blacksquare$
