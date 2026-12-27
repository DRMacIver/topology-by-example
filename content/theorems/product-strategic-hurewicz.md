---
name: A strategically Menger factor preserves the Hurewicz property
kind: transfer
operator: product
clauses:
  - [~arg1.hurewicz, ~arg2.strategically-menger, result.hurewicz]
exchange: true
status: lean
lean: TopologyByExample.SelectionPrinciples.Hurewicz.prod_strategic
---
## Statement

If $X$ is [Hurewicz](../properties/hurewicz.md) and $Y$ is
[strategically Menger](../properties/strategically-menger.md), then
the [product](../operators/product.md) $X\times Y$ is Hurewicz.
The same holds with the factors exchanged.

## Proof

Suppose both factors are nonempty. Fix a winning strategy on $Y$ and
a sequence of open covers $\mathcal U_n$ of the product. We use the
[indexed Hurewicz property](hurewicz-indexed-selections.md).

Fix a history $p$ of the game on $Y$, an index $n$, and $x\in X$.
For every $y\in Y$, take an open rectangle $A_y\times B_y$ about $(x,y)$
inside some member of $\mathcal U_n$. The sets $B_y$ form a cover of $Y$.
After history $p$, the strategy selects finitely many of these sets.
For each selected set take one corresponding rectangle. The intersection
$V(p,n,x)$ of their first coordinates is an open neighbourhood of $x$.
Its product with the union of the response is covered by the finitely
many associated members of $\mathcal U_n$.

For each $p$, use Hurewicz selection on the covers
$(V(p,n,x))_{x\in X}$. Obtain finite sets $F(p,n)\subseteq X$ such that
each point lies in $\bigcup_{x\in F(p,n)}V(p,n,x)$ for all sufficiently
large $n$.

Start with just the empty history active. In round $n$, for each active
history $p$ and each $x\in F(p,n)$, take the associated members of
$\mathcal U_n$. Keep $p$ active and also activate its extensions by the
covers of $Y$ just used. Only finitely many histories are active at any
stage, so each selection is finite.

If $(a,b)$ were missed infinitely often, play against the strategy as
follows. From the current active history $p$, take a missed round $n$
late enough that $p$ was already active and $a\in V(p,n,x)$ for some
$x\in F(p,n)$. Play the corresponding cover of $Y$. The response must
miss $b$ and the extended history is active from round $n+1$ onward.
Continuing would defeat the strategy, a contradiction. $\blacksquare$
