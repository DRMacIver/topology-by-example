---
name: 'Classifying $\alpha_4$ in products of arbitrary families of countable spaces'
kind: general
concerns:
  properties: [alpha-3, alpha-4, strongly-frechet-urysohn, frechet-urysohn, sequential, countable-strong-fan-tightness, almost-discrete, countable, t2]
  operators: [product, countable-power]
axioms: [pseudo-intersection-number-continuum]
status: lean
lean: TopologyByExample.Alpha.Arity.Uniform.classify
---
## Statement

Assume [$\mathfrak p=\mathfrak c$](../axioms/pseudo-intersection-number-continuum.md).
Let $V$ be any set and $Q$ a condition on maps $f:J\to V$ from
arbitrary sets. Put $B=\mathcal P(\mathbb N)$. The following
are equivalent.

* There are relations $R_v\subseteq B\times B$ for $v\in V$, each
  satisfying $\forall b\in B\ \exists t\in B\ R_v(b,t)$, such that
  $Q$ holds on $f:J\to V$ if and only if $|J|<\mathfrak c$ and
  $$
   \forall b:J\to B\quad\exists t\in B\quad
   \forall j\in J\quad R_{f(j)}(b(j),t).
  $$
* There are countable [Hausdorff](../properties/t2.md)
  [almost discrete](../properties/almost-discrete.md)
  [strongly Fréchet–Urysohn](../properties/strongly-frechet-urysohn.md)
  spaces $X_v$ for $v\in V$, each failing
  [$\alpha_3$](../properties/alpha-3.md), with the following properties
  for every $f:J\to V$. Write $X_f=\prod_{j\in J}X_{f(j)}$.

  1. $X_f$ has [$\alpha_4$](../properties/alpha-4.md) if and only if
     $Q$ holds on $f$.
  2. $X_f$ has [countable strong fan tightness](../properties/countable-strong-fan-tightness.md)
     if and only if $J$ is countable.
  3. Each of [sequentiality](../properties/sequential.md), the
     [Fréchet–Urysohn property](../properties/frechet-urysohn.md)
     and the strong Fréchet–Urysohn property holds in $X_f$ if and
     only if $J$ is countable and $Q$ holds on $f$.

## Proof

*From relations to spaces.* Take for $X_v$ the space corresponding
to $R_v$ in the [universal family](alpha-4-rules.md). The quantified
condition is precisely compatibility of $(R_{f(j)})_{j\in J}$,
and all three assertions are the product criteria for that family.

*From spaces to relations.* Each factor is nonempty and has a
proper nonempty open set since exactly one point is nonisolated.
It has [$\alpha_4$ by strong Fréchet selection](strongly-frechet-urysohn-implies-alpha-4.md).
Now apply the [coding by convergent arrays](alpha-4-questions-diagonals.md).
$\blacksquare$

Thus any family of nonempty non-indiscrete $\alpha_4$ spaces of
individual size at most $\mathfrak c$ can be replaced by countable
spaces as in the second condition, preserving $\alpha_4$ in every
product. Indeed, the coding applies at that size too.
