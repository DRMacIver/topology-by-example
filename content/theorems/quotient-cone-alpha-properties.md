---
name: 'The $\alpha$-properties of a quotient cone'
kind: general
concerns:
  properties: [alpha-1, alpha-1-5, alpha-2, alpha-3, alpha-4, first-countable, countably-compact]
  operators: [pathless-circle-cone]
status: lean
lean: TopologyByExample.Alpha.QuotientCone.criterion
---
## Statement

Let $Y$ be a nontrivial [connected](../properties/connected.md)
[first countable](../properties/first-countable.md) [$T_1$](../properties/t1.md)
space and fix $t\in Y$. Write $C$ for the quotient of $X\times Y$
obtained by collapsing $X\times\{t\}$ to a point.

For $k=1,2,3,4$, $C$ has $\alpha_k$ if and only if $X$ is
[countably compact](../properties/countably-compact.md) and has
$\alpha_k$. For $\alpha_{1.5}$ on $C$ the corresponding condition
on $X$ is countable compactness together with $\alpha_1$.
The properties in question are
[$\alpha_1$](../properties/alpha-1.md),
[$\alpha_{1.5}$](../properties/alpha-1-5.md),
[$\alpha_2$](../properties/alpha-2.md),
[$\alpha_3$](../properties/alpha-3.md)
and [$\alpha_4$](../properties/alpha-4.md).

## Proof

For empty $X$ the assertion is immediate. Otherwise let $z$ be the
collapsed point. The quotient map is closed, since saturating a closed
set either leaves it unchanged or adds the closed fibre. Connectedness,
nontriviality and $T_1$ imply that $Y$ has no isolated point.
Thus by first countability a sequence in $Y\setminus\{t\}$ tends to
$t$. Each property under consideration implies $\alpha_4$, which
therefore [forces countable compactness of $X$](alpha-4-collapsed-fibre.md).

Now assume $X$ countably compact. The second projection descends to
a continuous height map on $C$. Hence
[$z$ has countable character](countable-character-collapsed-fibre.md).
It suffices to test each property
[off $z$](alpha-open-countable.md). The open complement is the
cylinder $X\times(Y\setminus\{t\})$, since the quotient map is
one-to-one there and open sets avoiding the collapsed fibre are
saturated. The punctured height space is open in $Y$, so it too
has no isolated points. It is first countable and $T_1$, hence
admits a convergent sequence of distinct points. The
[cylinder criterion](alpha-cylinder-criterion.md) now gives the result.
$\blacksquare$
