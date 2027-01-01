---
name: 'Prescribing $\alpha_4$ in products by choices of vertices'
kind: general
concerns:
  properties: [alpha-3, alpha-4, strongly-frechet-urysohn, frechet-urysohn, sequential, countable-strong-fan-tightness, almost-discrete, countable, t2]
  operators: [product, countable-power]
axioms: [pseudo-intersection-number-continuum]
status: lean
lean: TopologyByExample.Alpha.Arity.realize_family
---
## Statement

Assume [$\mathfrak p=\mathfrak c$](../axioms/pseudo-intersection-number-continuum.md).
Let $V$ be a set of size at most $\mathfrak c$. Let $\mathcal K$
be a family of subsets of $V$ containing the empty set and every
singleton and closed under taking subsets.

There are spaces $X_T$ indexed by the subsets $T$ of $V$. For each
nonempty $T$, the space $X_T$ is countable,
[Hausdorff](../properties/t2.md),
[almost discrete](../properties/almost-discrete.md) and
[strongly Fréchet–Urysohn](../properties/strongly-frechet-urysohn.md)
and fails [$\alpha_3$](../properties/alpha-3.md).

Let $(T_j)_{j\in J}$ be any family of nonempty subsets of $V$.
Call the family *compatible* if
$$
 \{v_j:j\in J\}\in\mathcal K
 \quad\text{for every choice of }v_j\in T_j.
$$
The product $X=\prod_{j\in J}X_{T_j}$ satisfies the following criteria.

* $X$ has [$\alpha_4$](../properties/alpha-4.md) if and only if
  $|J|<\mathfrak c$ and the family is compatible.
* $X$ has [countable strong fan tightness](../properties/countable-strong-fan-tightness.md)
  if and only if $J$ is countable.
* Each of [sequentiality](../properties/sequential.md), the
  [Fréchet–Urysohn property](../properties/frechet-urysohn.md) and
  the strong Fréchet–Urysohn property holds in $X$ if and only if
  $J$ is countable and the family is compatible.

## Proof

*Rules for the subsets of $V$.* Put $B=\mathcal P(\mathbb N)$ and
choose an injection $e:V\to B$. There are at most $\mathfrak c$
members of $\mathcal K$ of size below $\mathfrak c$. Indeed
$\mathfrak c^\lambda=\mathfrak c$ for every infinite
$\lambda<\mathfrak c$, as shown by counting relative $F_\sigma$
sets in the [proof for supports](alpha-4-branch-supports.md).
Thus there are at most $\mathfrak c$ possible ranges of maps
$\lambda\to V$, even allowing $\lambda$ to run over all cardinals
below $\mathfrak c$, including finite ones.

List these members of $\mathcal K$ as $(A_t)_{t\in B}$, allowing
repetitions. The empty set is among them. For $T\subseteq V$ use
the rule
$$
 R_T(b,t)\quad\Longleftrightarrow\quad
 \text{for each }v\in T\text{ with }e(v)=b,\ v\in A_t.
$$
Each question asks for at most one vertex. The singleton containing
that vertex is available as an answer, and an unrestricted question
permits every answer. Thus all the rules are total.

Take the spaces $X_T$ from the
[universal family for rules](alpha-4-rules.md), using $R_T$.
This gives the assertions on individual factors, the criterion for
countable strong fan tightness and all the failures for
$|J|\ge\mathfrak c$.

*From choices of vertices to common answers.* Suppose
$|J|<\mathfrak c$ and $(T_j)_{j\in J}$ is compatible. For any list
of questions, choose at each coordinate the requested vertex when
one is specified and otherwise any vertex of $T_j$, possible by
nonemptiness. By compatibility the set of chosen vertices belongs
to $\mathcal K$. It has size below $\mathfrak c$, so equals some
$A_t$. This gives a common answer.

*From common answers to choices of vertices.* Given any choice
$v_j\in T_j$, ask $e(v_j)$ at each coordinate. If $t$ is a common
answer, then $\{v_j:j\in J\}\subseteq A_t$. Closure under subsets
gives $\{v_j:j\in J\}\in\mathcal K$. The two compatibility conditions
therefore agree below the continuum, giving the remaining criteria.
$\blacksquare$
