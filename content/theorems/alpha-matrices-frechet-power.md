---
name: 'Separating the $\alpha$-properties with Fréchet–Urysohn countable powers'
kind: general
status: lean
axioms: [tower-number-continuum]
lean: TopologyByExample.Alpha.PowerMatrices.realize
---
## Statement

Assume [the tower number equals the continuum](../axioms/tower-number-continuum.md).
For any $P,Q,\mathcal I$ satisfying the
[matrix ideal requirements](../families/alpha-matrices/index.md)
there is a countable [almost discrete](../properties/almost-discrete.md)
[$T_1$](../properties/t1.md) space $X$ with $P$ and without $Q$ such
that its [countable power](../operators/countable-power.md) is
[Fréchet–Urysohn](../properties/frechet-urysohn.md).

In particular, this works for every adjacent pair in
$\alpha_1\Rightarrow\alpha_{1.5}\Rightarrow\alpha_2\Rightarrow
\alpha_3\Rightarrow\alpha_4$, with $P$ the weaker property.

## Proof

By [the equality of the pseudo-intersection and tower numbers](pseudo-intersection-number-eq-tower-number.md),
$\mathfrak p=\mathfrak c$. Choose
[tests for the matrix and its power](../families/power-alpha-matrices/results/tests.md).
Take the [corner topology](../families/power-alpha-matrices/index.md)
determined by them. This topology is $T_1$ because deleting a singleton
does not affect whether a set contains all but finitely many points
of each admissible set. Only the corner $o$ is nonisolated.

An infinite set converges to $o$ exactly when it is admissible,
so the third test condition gives $P$ there. The rows are pairwise
disjoint and converge to $o$, but a convergent $Q$-amalgamation of
them would be admissible, hence in $\mathcal I$, contrary to the
hypotheses. The fourth test condition makes the
[countable power Fréchet–Urysohn](../families/power-alpha-matrices/results/power.md).

For the last assertion choose the two tests defining the ideal in
the four possible ways. Using the ultrafilter test at both steps gives
[$\alpha_{1.5}$ without $\alpha_1$](../spaces/power-matrix-alpha-1-5/index.md).
Using it only within rows gives
[$\alpha_2$ without $\alpha_{1.5}$](../spaces/power-matrix-alpha-2/index.md).
Using it only on the exceptional indices gives
[$\alpha_3$ without $\alpha_2$](../spaces/power-matrix-alpha-3/index.md).
Using finiteness at both steps gives
[$\alpha_4$ without $\alpha_3$](../spaces/power-matrix-alpha-4/index.md).
$\blacksquare$
