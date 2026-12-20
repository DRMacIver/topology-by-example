---
name: Countable spread bounds tightness in pseudoradial $R_1$ spaces
kind: implication
hypotheses: [countable-spread, pseudoradial, r1]
conclusion: countable-tightness
status: lean
lean: TopologyByExample.RadialSpread.tight_r1
lean_proof: "@TopologyByExample.RadialSpread.tight_r1 X t h1 h2 h3"
---
## Statement

Every [pseudoradial](../properties/pseudoradial.md)
[$R_1$](../properties/r1.md) space of
[countable spread](../properties/countable-spread.md) has
[countable tightness](../properties/countable-tightness.md).

## Proof

It suffices to show that each set $A$ containing the closures of its
countable subsets is closed. Indeed, for any $D\subseteq X$ the union
of the closures of countable subsets of $D$ has this property, since
a countable union of countable sets is countable. If closed, this
union equals $\overline D$.

Suppose a well-ordered net in $A$ tends to $x\notin A$, and let $S$
be its range. Every $y\in S$ is distinguishable from $x$, since
$x\notin\overline{\{y\}}$. Choose disjoint open neighbourhoods $U_y$ of
$y$ and $V_y$ of $x$. By the
[covering observation for countable spread](r1-countable-spread-implies-density-at-most-c.md)
there is a countable $B\subseteq S$ with
$$S\subseteq\overline B\cup\bigcup_{y\in B}U_y.$$

For each $y\in B$ choose an index beyond which all terms lie in $V_y$,
including the term at that index. These indices are bounded. Indeed
the corresponding terms form a countable subset of $A$, whose closure
misses $x$, so the net eventually avoids all those terms.
Take a term past the chosen indices and outside $\overline B$.
It lies in none of the $U_y$ for $y\in B$, contradicting the covering.
Thus $A$ contains all its transfinite limits and is closed by
pseudoradiality. $\blacksquare$
