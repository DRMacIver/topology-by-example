---
name: 'Many limits of isolated points in a Mrówka space'
kind: general
concerns:
  spaces: [mad-psi-space]
status: lean
lean: TopologyByExample.ParameterizedHL.card_psiLimits
---
## Statement

Let $\mathcal A$ be an
[infinite maximal almost-disjoint family](infinite-maximal-almost-disjoint-family.md)
of infinite subsets of $\mathbb N$. For $S\subseteq\mathbb N$ put
$$
L_S=\{p_M:M\in\mathcal A,\ M\cap S\text{ is infinite}\}
$$
in the [space $\Psi(\mathcal A)$](psi-compact-traces.md).
These are precisely the added points that are limits of increasing
sequences from $S$, since convergence to $p_M$ requires eventual membership
in $M$ and the increasing enumeration of $S\cap M$ works when this
intersection is infinite. If finitely many members of $\mathcal A$ cannot
cover $S$ up to a finite set, then $|L_S|\ge\mathfrak a$, where
$\mathfrak a$ is the least cardinality of an infinite maximal
almost-disjoint family of infinite subsets of $\mathbb N$.

## Proof

Take the infinite traces $M\cap S$ of members of $\mathcal A$.
If there were only finitely many, removing them from $S$ would leave
an infinite set almost disjoint from every member of $\mathcal A$,
contrary to maximality. The traces are pairwise almost disjoint.
Every infinite subset of $S$ meets some trace infinitely, again by
maximality. Transporting the family of traces to $\mathbb N$ by the
increasing enumeration of $S$ therefore gives a family of size at least
$\mathfrak a$. Distinct infinite traces come from distinct added points. $\blacksquare$
