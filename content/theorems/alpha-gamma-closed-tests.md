---
name: 'Single $\gamma$-selection characterized by $\alpha_2$ on closed membership tests'
kind: general
concerns:
  properties: [alpha-2, alpha-4, countable]
status: lean
lean: TopologyByExample.Alpha.Orthogonal.two_closed_iff_single
---
## Statement

For a space $X$ the following are equivalent.

1. $X$ satisfies [$S_1(\Gamma,\Gamma)$](selection-principles.md).
   From each of a sequence of open
   [$\gamma$-covers](gamma-and-omega-covers.md) one can choose
   a set so that the chosen family is a $\gamma$-cover.
2. Every [family on the integers](alpha-family-diagonal.md)
   parametrised by $X$ with **closed** memberships
   $\{x:m\in A_x\}$ gives [$\alpha_2$](../properties/alpha-2.md)
   at zero.

## Proof

Apply the [uniform diagonal theorem](alpha-family-diagonal.md) to
the class of closed sets. By taking complements, condition 2 is
equivalent to the following diagonal assertion. Given open
$U_{n,k}\subseteq X$ with every point eventually in each row,
there is $g:\mathbb N\to\mathbb N$ such that each point belongs
to $U_{n,g(n)}$ for all sufficiently large $n$. The same theorem
also allows [$\alpha_4$](../properties/alpha-4.md) in place of
$\alpha_2$.

*From covers to a diagonal.* Assume condition 1. Set aside rows
containing $X$, in which that entry will do. If only finitely
many rows remain, choose arbitrarily in them. Otherwise reindex
the remaining rows by the natural numbers. Each has infinitely
many distinct members, since in a finite range of proper sets
one would recur infinitely, missing some point infinitely often.

Thin the rows to pairwise disjoint infinite ranges by enumerating
the pairs $(n,j)$ and at each step choosing from row $n$ a member
not previously chosen. Each thinned row is a $\gamma$-cover.
Apply condition 1. Since the chosen sets are distinct, the
$\gamma$-cover they form gives eventual membership along the
indices.

*From a diagonal to covers.* Choose an injective sequence from
each $\gamma$-cover. The diagonal assertion selects proper sets
covering each point eventually. Their range is infinite by the
same recurrence argument, hence is a $\gamma$-cover. $\blacksquare$

*Continuous images.* If $X$ satisfies these conditions and
$f:X\to 2^{\mathbb N}$ is continuous, take $A_x$ to be the
prefixes of $f(x)$, coded by integers. The memberships are
clopen. Condition 2 and the
[compactified Ψ-space test](compact-psi-alpha-correspondence.md)
give $\alpha_2$ on the compactified Ψ-space of the branches of
$f[X]$.

Under the cardinal hypotheses of the
[tower example](alpha-branch-tower.md), that set of labels
satisfies both conditions but fails the analogous
[test for open memberships](alpha-open-tests.md).
