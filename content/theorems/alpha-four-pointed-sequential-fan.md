---
name: 'A pointed sequential fan characterises failure of $\alpha_4$ in Hausdorff Fréchet–Urysohn spaces'
kind: general
concerns:
  properties: [alpha-4, t2, frechet-urysohn]
  spaces: [sequential-fan]
status: lean
lean: TopologyByExample.Alpha.not_four_iff_sequentialFan
---
## Statement

Let $X$ be [Hausdorff](../properties/t2.md) and
[Fréchet–Urysohn](../properties/frechet-urysohn.md). Fix $x\in X$
and $D\subseteq X$. Then [$\alpha_4$](../properties/alpha-4.md)
fails at $x$ for rows contained in $D$ if and only if there is a
topological embedding of the
[sequential fan](../spaces/sequential-fan/index.md) in $X$ sending
the vertex to $x$ and every other point into $D$.

## Proof

*A fan gives a failure.* Use the images of the spines as the
converging rows. A set meeting infinitely many spines cannot converge
to the vertex. Indeed, select one of its points on each spine it
meets. The complement of the selection is a neighbourhood of the
vertex missing infinitely many points of the set. The same obstruction
holds in $X$ since the fan has its subspace topology.

*A failure gives a fan.* By the
[trace criterion for failure of $\alpha_4$](alpha-fan-trace.md)
there is a grid of distinct points of $D$ on which a subset
converges to $x$ exactly when it is supported on finitely many rows.

By [discrete refinement](alpha-discrete-grid-refinement.md) keep
infinitely many rows and infinitely many points of each, making the
remaining grid $G$ discrete and omitting $x$. The same convergence
criterion still holds. In $G\cup\{x\}$ all points of $G$ are isolated,
since one may remove $x$ from a neighbourhood by $T_1$.

Every neighbourhood of $x$ contains all but finitely many points
of each retained row. Conversely, suppose $A\subseteq G$ meets every
row finitely. If $x\in\overline A$, the Fréchet–Urysohn property
gives a sequence in $A$ converging to $x$. Its range is infinite
because each value differs from $x$ and must eventually disappear.
Its range converges to $x$ and therefore lies in finitely many rows.
This contradicts finiteness of $A$ on each row.
Thus $(G\cup\{x\})\setminus A$ is a neighbourhood of $x$.
These are exactly the neighbourhoods at the vertex of the sequential
fan, giving the embedding. $\blacksquare$
