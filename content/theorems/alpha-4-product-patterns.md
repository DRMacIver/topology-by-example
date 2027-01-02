---
name: 'All possible patterns of $\alpha_4$ in mixed products with repetitions'
kind: general
concerns:
  properties: [alpha-3, alpha-4, strongly-frechet-urysohn, frechet-urysohn, sequential, countable-strong-fan-tightness, almost-discrete, countable, t2]
  operators: [product, countable-power]
axioms: [pseudo-intersection-number-continuum]
status: lean
lean: TopologyByExample.Alpha.Arity.classify
---
## Statement

Assume [$\mathfrak p=\mathfrak c$](../axioms/pseudo-intersection-number-continuum.md).
Let $V$ be nonempty with $|V|\le\mathfrak c$. A *list* is a map
$f:J\to V$ from an arbitrary set. Write
$m_f(v)=|\{j\in J:f(j)=v\}|$ for its multiplicity at $v$.

For a condition $Q$ on lists, the following are equivalent.

* $Q$ obeys the [three rules for products](alpha-product-patterns-necessary.md).
  It holds on each one-element list. If it holds on $g$ then it
  holds on every $f$ with $m_f(v)\le m_g(v)$ for all $v\in V$.
  It holds only on lists with $|J|<\mathfrak c$.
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

*From the rules to the spaces.* To distinguish repeated copies of a
factor, take a set $B$ of $\mathfrak c$ possible tags and use
$V\times B$ as the set of vertices. Its size is at most $\mathfrak c$.
Put $A\subseteq V\times B$ in $\mathcal K$ if there is a list $g$
satisfying $Q$ such that
$$
 |\{t\in B:(v,t)\in A\}|\le m_g(v)
 \quad\text{for every }v\in V.
$$
This family is closed under subsets. Every singleton $\{(v,t)\}$
belongs to it by the list consisting of $v$ alone. Since $V$ is
nonempty, $\mathcal K$ also contains the empty set.

Apply the [theorem on choices of vertices](alpha-4-branch-families.md).
For $X_v$ take the space associated with $T_v=\{v\}\times B$.
Consider a list $f:J\to V$ with $|J|<\mathfrak c$. Choosing one
vertex in $T_{f(j)}$ at each coordinate amounts to choosing a tag
$t_j\in B$.

If $Q$ holds on $f$, each choice uses at most $m_f(v)$ different
tags at $v$. Its range therefore belongs to $\mathcal K$, witnessed
by $f$ itself. Conversely, suppose the family is compatible. Choose
all the tags distinct, possible since $|J|<|B|$. In the resulting
range the number of tags at each $v$ is exactly $m_f(v)$. Since the
range belongs to $\mathcal K$, there is a list $g$ satisfying $Q$
with $m_f(v)\le m_g(v)$ everywhere. The second rule gives $Q$ on $f$.

Thus below the continuum compatibility is equivalent to $Q$.
For $|J|\ge\mathfrak c$, both $\alpha_4$ and $Q$ fail by their
size restrictions. The three product criteria follow.

*From the spaces to the rules.* Each factor is nonempty and has a
nonempty proper open set since it has exactly one nonisolated point
and is Hausdorff. Strong Fréchet selection
[implies $\alpha_4$](strongly-frechet-urysohn-implies-alpha-4.md).
The [necessary rules](alpha-product-patterns-necessary.md) applied
to $\alpha_4$ give the result. $\blacksquare$
