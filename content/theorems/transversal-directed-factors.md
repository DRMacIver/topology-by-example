---
name: 'The unrestricted full dichotomy and $\alpha_3$ on a grid defined by strips'
kind: general
concerns:
  properties: [strongly-frechet-urysohn, alpha-3, full-transversal-dichotomy]
status: lean
lean: TopologyByExample.Alpha.Transversal.DirectedIdeals.Bounds.positive
---
## Statement

Let $\mathcal J$ be a [groupwise dense ideal directed modulo finite
sets for families of size below $\mathfrak b$](transversal-directed-bounds.md).
Fix [strips and test indices](transversal-directed-strips.md)
and a sequence $(L_\xi)_{\xi<\mathfrak b}$ in $\mathcal J$ with
$E\subseteq^*L_\xi$ for each $E\in\mathcal J$ and all sufficiently
large $\xi$ depending on $E$. Then the
[grid with restricted strip tests](transversal-directed-grid.md)
is [strongly Fréchet–Urysohn](../properties/strongly-frechet-urysohn.md),
has [$\alpha_3$](../properties/alpha-3.md) and satisfies the
[unrestricted full dichotomy](transversal-overlap.md).

## Proof

Only the corner $o$ admits countably infinite converging sets.
Let $(S_r)$ be a [converging array](alpha-triple-tails.md) at $o$.
Let $R$ consist of the column indices $n$ for which $C_n$ meets
infinitely many rows $S_r$ in infinite sets.

*The unrestricted full dichotomy.* Suppose that for every thinning
some set converging to $o$ meets every thinned row. If $R$ is
nonempty, list its columns in a sequence with repetitions if needed.
By [simultaneous selection for overlapping rows](transversal-simultaneous-overlap.md)
there is a single converging set meeting each of these columns
infinitely. The [infinite-intersection ideal of the columns](transversal-directed-columns.md)
is $\mathcal J$, so $R\in\mathcal J$. This also holds if $R$ is
empty. The [theorem on recurring columns](transversal-directed-capture.md)
now gives one converging set almost containing infinitely many rows.

*The property $\alpha_3$.* Start with any array. If $R$ contains
$n$, the column $C_n$ itself converges and meets infinitely many
rows infinitely. If $R$ is empty, the theorem on recurring columns
gives even cofinite capture on infinitely many rows. Intersect
the witness with $\bigcup_r S_r$ to obtain a countably infinite
witness inside that union.

*Strong Fréchet–Urysohn selection.* The grid is
[Fréchet–Urysohn](transversal-directed-grid.md), and
[$\alpha_3$ implies $\alpha_4$](alpha-3-implies-alpha-4.md).
[Together these give the strong Fréchet–Urysohn property](frechet-urysohn-alpha-4-implies-strongly-frechet-urysohn.md).
$\blacksquare$
