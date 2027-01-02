---
name: 'Infinite row intersections from a finite list of generators'
kind: general
concerns:
  properties: [alpha-2, alpha-3, alpha-4]
status: lean
lean: TopologyByExample.Alpha.Transversal.Sparse.Fourth.infinite_iff
---
## Statement

Take the [family $\mathcal F$ and matrix space of the cofinite
intersection criterion](transversal-sparse-cofinite.md), with all
the hypotheses there. Thus the bounding ideal $\mathcal I$ consists
of subsets of finite unions of members of $\mathcal F$, and rows
are countably infinite sets converging to the corner $o$. Write
$\mathcal G(A)$ for the generators $B\in\mathcal F$ with
$A\cap B$ infinite.

Let $(S_n)$ be any sequence of rows and $L\subseteq\mathbb N$.
There is one set converging to $o$ that meets every $S_n$ with
$n\in L$ in an infinite set if and only if some finite
$\mathcal E\subseteq\mathcal F$ satisfies
$$
 \mathcal G(S_n)\cap\mathcal E\ne\emptyset
 \qquad(n\in L).
$$

## Proof

*From a finite list to infinite intersections.* Put
$B=\bigcup\mathcal E$. For each $n\in L$ the set $S_n\cap B$
is infinite. As in the [cofinite intersection criterion](transversal-sparse-cofinite.md),
adjoin the standard fibre $R_0$ to $S_n\cap B$ for every $n$.
These are rows whose union belongs to $\mathcal I$, so one set
converging to $o$ contains almost all of every one of them. It
meets $S_n$ infinitely whenever $n\in L$.

*From infinite intersections to a finite list.* Let $A\to o$
meet $S_n$ infinitely for each $n\in L$. By the bound on converging
sets, $A$ is covered by a finite family
$\mathcal E\subseteq\mathcal F$. Each infinite $S_n\cap A$ must
meet some member of this finite family infinitely, as required.
$\blacksquare$
