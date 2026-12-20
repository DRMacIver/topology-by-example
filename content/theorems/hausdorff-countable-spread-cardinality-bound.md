---
name: Cardinality of Hausdorff spaces of countable spread
kind: implication
hypotheses: [t2, countable-spread]
conclusion: cardinality-at-most-2-to-c
status: lean
lean: TopologyByExample.SpreadDimension.hausdorff
---
## Statement

Every [Hausdorff](../properties/t2.md) space of
[countable spread](../properties/countable-spread.md) has
[cardinality at most $2^{\mathfrak c}$](../properties/cardinality-at-most-2-to-c.md).

## Proof

Put $\kappa=2^{\mathfrak c}$. The closure of any countable set $D$
has size at most $\kappa$. Indeed, each point of $\overline D$ is
determined by the traces of its open neighbourhoods on $D$. At two
different points choose disjoint open neighbourhoods. The trace at
the first cannot also be a neighbourhood trace at the second, since
the intersection of two neighbourhoods of the second must meet $D$.

Use the [countable covering argument](r1-countable-spread-implies-density-at-most-c.md)
at each point $x$. It gives countably many open neighbourhoods of $x$
whose intersection lies in the closure of a countable set. Adjoin the
complements of the singletons of every other point in this closure.
The resulting family $\mathcal N(x)$ has size at most $\kappa$ and
intersection $\{x\}$.

If $X$ is nonempty, start with one point. For $\omega_1$ steps add
the closures of countable sets already chosen. Also, for each sequence
$(x_n)$ of points already chosen and each choice $U_n\in\mathcal N(x_n)$,
add one point outside
$$\overline{\{x_n:n\in\mathbb N\}}\cup\bigcup_n U_n$$
whenever such a point exists. Take unions at limits. The final union
$H$ has size at most $\kappa$ since $\kappa^{\aleph_0}=\kappa$. Every
countable subset of $H$ occurs in some stage.

Suppose $p\notin H$. For each $x\in H$ choose $U(x)\in\mathcal N(x)$
missing $p$. The covering argument gives a countable $C\subseteq H$
with $H\subseteq\overline C\cup\bigcup_{x\in C}U(x)$. Add the starting
point to $C$ and enumerate it by $(x_n)$. The displayed union with
$U_n=U(x_n)$ still misses $p$, since $\overline C\subseteq H$. But
then $H$ contains a point outside this union, a contradiction. $\blacksquare$
