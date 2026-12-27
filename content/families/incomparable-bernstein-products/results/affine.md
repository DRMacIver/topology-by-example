---
name: 'Continuous maps between factors'
order: 3
status: lean
lean: TopologyByExample.BernsteinCross.affine
---
## Statement

Every continuous $f:G_i\to G_j$ has the form $f(x)=qx+b$ for some
$q\in\mathbb Q$ and $b\in G_j$.

## Proof

The closure $R$ of the graph in $V^2$ meets the vertical fibre over
each $x\in G_i$ only at $(x,f(x))$, by continuity. In particular
$R$ contains no eligible closed relation, since that would give a
pair with first coordinate in $G_i$ and second coordinate outside $G_j$.

Apply the [closed remainder argument](../../bernstein-colors/results/varying-core.md)
to the tests $x$ and $y-qx$ for rational $q$ on $R$.
If no countable set of values covered $R$, the remainder would
be eligible by [simultaneous avoidance](../../bernstein-colors/results/avoid-tests.md).
Thus off a countable set of inputs, $f$ agrees pointwise with one
of a countable family of rational affine maps.

Delete the exceptional inputs and the coincidence points of distinct
formulas. This deletes countably many points, since any two distinct
formulas agree at most once. On the
[σ-connected remainder](../../bernstein-colors/results/sigma-deletion.md)
the sets of agreement with the formulas are disjoint, relatively
closed and cover it. A single formula therefore suffices.
The remainder is [still Bernstein](../../bernstein-colors/results/small-deletions.md)
and hence dense. Continuity extends the equality to all inputs,
and $b=f(0)$ belongs to $G_j$. $\blacksquare$
