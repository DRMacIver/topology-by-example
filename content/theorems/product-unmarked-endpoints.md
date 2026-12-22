---
name: Commuting actions on a marked product with one kind of endpoint unmarked
kind: general
concerns:
  properties: [artinian, finite, t0, has-closed-point, has-isolated-point, connected,
    abelian-homeomorphism-group]
  operators: [product]
status: lean
lean: TopologyByExample.MarkedFibres.Moving.controlled_endpoints
---
## Statement

Take a [product with moving marked points](product-moving-marked-points.md)
$F\times R$, with the marks
\[
 M=\{(x,y):x\in P\ \text{or}\ g(y)\ne y\}.
\]
Assume that each fixed point of $g$ is fixed by every homeomorphism
of $R$, that the homeomorphism group of $R$ is abelian, and that
the homeomorphisms of $F$ preserving $P$ commute with one another
and fix every point of $F\setminus P$.

If no isolated point of $F$ is marked, or no closed point of $F$
is marked, the homeomorphisms of $F\times R$ preserving $M$ commute
with one another and fix every point outside $M$. Here $F$ may
be disconnected and $R$ may have nontrivial homeomorphisms.

## Proof

Each point of $F$ has a closed specialisation and an isolated
generisation by finiteness and the T₀ property. Thus each connected
component contains an unmarked point.

By the [product action theorem](product-initial-chain-actions.md)
each homeomorphism acts as $(x,y)\mapsto(f(x),k_x(y))$, where the
homeomorphism $k_x$ of $R$ is constant as $x$ varies in one
component. At the least point of $R$ every $k_x$ acts trivially.
Consequently preservation of $M$ forces $f$ to preserve $P$.
The map $f$ fixes the unmarked points and hence preserves every
component. The homeomorphisms therefore commute on each component
by commutativity in the two coordinates separately. They fix every
point outside $M$ since these points have unmarked first coordinate
and second coordinate fixed by $g$. $\blacksquare$
