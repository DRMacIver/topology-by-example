---
name: 'A countable family of candidate motions'
order: 23
status: lean
lean: TopologyByExample.VerticalBernstein.Complete.trapped_section
when: [controlled]
---
## Statement

Let $X=P$ in a [complete triple](construction.md), and suppose
$S$ is a relatively closed subset of $\mathbb C\setminus\{0\}$.
For every self-homeomorphism $h$ of $Y_S$ there are a countable subgroup
$G_0\le G$ and a countable set $A\subseteq V$ such that
$h(x)\in G_0x$ for all $x\in Y_S\setminus A$.

## Proof

Take the closure $R$ of the graph in $V^2$. At each graph point
both sections of $R$ are singletons, by continuity of $h$ and $h^{-1}$.
Indeed, if $y\ne h(x)$, disjoint neighbourhoods of $y$ and $h(x)$
give, by continuity, a rectangle around $(x,y)$ missing the graph.

The first alternative of the fourth requirement in the triple is
impossible. For any pair there with $x\in P\cap H$, the coordinate
$z(x)$ belongs to $\overline S$ and is nonzero, hence belongs to $S$.
Thus $x\in Y_S$ and $y=h(x)$, so $y$ cannot belong to $Q$.
Apply the second alternative to the actual graph points. Their inputs
miss $Q$, and only countably many have outputs in $K$ by injectivity.
Take those inputs for $A$. $\blacksquare$
