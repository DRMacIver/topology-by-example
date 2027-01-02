---
name: 'Combining up to $2^{\mathfrak c}$ independent patterns of $\alpha_4$ in products'
kind: general
concerns:
  properties: [alpha-3, alpha-4, strongly-frechet-urysohn, frechet-urysohn, sequential, countable-strong-fan-tightness, almost-discrete, countable, t2]
  operators: [product, countable-power]
axioms: [pseudo-intersection-number-continuum]
status: lean
lean: TopologyByExample.Alpha.Arity.Uniform.independent
---
## Statement

Assume [$\mathfrak p=\mathfrak c$](../axioms/pseudo-intersection-number-continuum.md).
Let $|U|\le 2^{\mathfrak c}$ and let $V$ be any set. For each $u\in U$
suppose that a condition $Q_u$ on maps into $V$ admits the
[description by common answers](alpha-4-arbitrary-families.md).

For $f:J\to U\times V$ write $f(j)=(u_j,v_j)$. Put
$J_u=\{j:u_j=u\}$ and let $f_u:J_u\to V$ be given by $f_u(j)=v_j$.
There are countable [Hausdorff](../properties/t2.md)
[almost discrete](../properties/almost-discrete.md)
[strongly Fréchet–Urysohn](../properties/strongly-frechet-urysohn.md)
spaces $X_{u,v}$ for $(u,v)\in U\times V$, each failing
[$\alpha_3$](../properties/alpha-3.md), such that for every $f$
the product $X_f=\prod_{j\in J}X_{u_j,v_j}$ satisfies the following.

* $X_f$ has [$\alpha_4$](../properties/alpha-4.md) if and only if
  $|J|<\mathfrak c$ and $Q_u$ holds on $f_u$ for every $u$.
* $X_f$ has [countable strong fan tightness](../properties/countable-strong-fan-tightness.md)
  if and only if $J$ is countable.
* Each of [sequentiality](../properties/sequential.md), the
  [Fréchet–Urysohn property](../properties/frechet-urysohn.md)
  and the strong Fréchet–Urysohn property holds in $X_f$ if and
  only if $J$ is countable and $Q_u$ holds on $f_u$ for every $u$.

## Proof

*Combining the rules.* Write $B=\mathcal P(\mathbb N)$. Let
$R_{u,v}\subseteq B\times B$ be total relations giving the
description of $Q_u$. Take
[interpolation functions](subcontinuum-interpolation.md)
$d_t:U\to B$ indexed by $t\in B$. Use for $(u,v)$ the rule
$$
 S_{u,v}(b,t)\quad\Longleftrightarrow\quad R_{u,v}(b,d_t(u)).
$$
Every such rule is total since any individual answer at $u$ can
be prescribed by interpolation on $\{u\}$. Take the spaces for
these rules in the [universal family](alpha-4-rules.md).

*From the individual conditions to the product.* Suppose
$|J|<\mathfrak c$ and $Q_u$ holds on each $f_u$. Given questions
$b_j\in B$, choose for each $u$ a common answer $y_u$ for the
questions with $j\in J_u$ under the original rules $R_{u,v_j}$.
Only $|\{u_j:j\in J\}|\le |J|<\mathfrak c$ values need to be
prescribed. Thus some $d_t$ takes value $y_{u_j}$ at each $u_j$,
and $t$ is a common answer under the new rules.

*From the product to the individual conditions.* Conversely, if
$X_f$ has $\alpha_4$ then $|J|<\mathfrak c$ and the new rules
are compatible. Fix $u$ and questions for $j\in J_u$. Extend them
to all $j\in J$ by arbitrary questions. A common answer $t$ yields
$d_t(u)$ as a common answer for the original rules at $u$. Since
$|J_u|<\mathfrak c$ this gives $Q_u$ on $f_u$. Together the two
directions identify the $\alpha_4$ criterion, and the other assertions
follow from the same universal family. $\blacksquare$

For nonempty $V$ with $|V|\le\mathfrak c$, any $Q_u$ satisfying the
[three rules on multiplicities and size](alpha-product-patterns-necessary.md)
can be used. Indeed the
[classification in terms of multiplicities](alpha-4-product-patterns.md)
first realises it on countable spaces, giving the required
[description by common answers](alpha-4-arbitrary-families.md).
