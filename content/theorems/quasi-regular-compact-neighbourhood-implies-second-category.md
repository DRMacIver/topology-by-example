---
name: A quasi-regular space with a compact neighbourhood is of second category
kind: implication
hypotheses: [quasi-regular, ~nowhere-locally-compact]
conclusion: second-category
status: lean
lean: TopologyByExample.QuasiRegularSpace.secondCategory
---
## Statement

Every [quasi-regular](../properties/quasi-regular.md) space in which
[some point has a compact neighbourhood](../properties/nowhere-locally-compact.md)
is [of second category](../properties/second-category.md).

## Proof

Let $K$ be compact with nonempty interior, and take any nonempty open
set $U_0$ inside $K$. Given dense open sets $D_0,D_1,\ldots$, choose
nonempty open sets $U_{n+1}$ successively with
$$
\overline{U_{n+1}}\subseteq U_n\cap D_n.
$$
At each step $U_n\cap D_n$ is nonempty and open, so quasi-regularity
allows the choice.

The closures $\overline{U_{n+1}}$ are decreasing nonempty closed
subsets of $K$. A point in their intersection exists by compactness
and belongs to $U_0$ and every $D_n$. If the space were meagre, the
complements of the closures of the members of a countable nowhere
dense cover would give dense open sets with empty intersection.
$\blacksquare$
