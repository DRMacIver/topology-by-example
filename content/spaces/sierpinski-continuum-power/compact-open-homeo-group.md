---
value: true
status: lean
lean: TopologyByExample.SierpinskiPower.compactOpen
---
Write $X=\mathcal P(I)$ and give $G=\mathrm{Homeo}(X)$ the compact-open
topology. Each $h\in G$ preserves inclusion in both directions, since
this is the specialisation order. It therefore preserves the least element
$\varnothing$ and binary intersections, which are greatest lower bounds.

For $i\in I$ and $x\in X$, the intersection of $\{i\}$ with $h^{-1}(x)$
is nonempty exactly when $h(\{i\})$ meets $x$. Thus
$$
i\in h^{-1}(x) \quad\Longleftrightarrow\quad
\exists j\in I,\ j\in h(\{i\})\ \text{and}\ j\in x.
$$
Applying this to $h^{-1}$ and using the same equivalence at singletons
gives
$$
i\in h(x) \quad\Longleftrightarrow\quad
\exists j\in I,\ i\in h(\{j\})\ \text{and}\ j\in x.
$$
The condition $j\in h(\{i\})$ is open in $G$ since evaluation at the
fixed point $\{i\}$ is continuous, and $j\in x$ is open in $X$.
Both right-hand sides therefore define open subsets of $G\times X$.
This gives continuity of both evaluation maps $(h,x)\mapsto h^{-1}(x)$
and $(h,x)\mapsto h(x)$, hence also of $(g,h,x)\mapsto h(g(x))$.

For either group operation, the condition that the resulting map send
a compact set $K$ into an open set $U$ is open in the parameters.
Indeed, the inverse image of $U$ under the corresponding evaluation map
is open, and the tube lemma gives a neighbourhood of any such parameter
whose product with $K$ lies in this inverse image. These are precisely
the required tests for compact-open continuity. $\blacksquare$
