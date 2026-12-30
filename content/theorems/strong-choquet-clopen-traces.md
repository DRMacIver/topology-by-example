---
name: 'Clopen traces are strongly Choquet exactly when the ordinary remainder is meagre'
kind: general
concerns:
  properties: [strongly-choquet, completely-metrizable, baire, gdelta-diagonal]
status: lean
lean: TopologyByExample.RigidTraces.strong_space
---
## Statement

Let $P$ be a [completely metrizable](../properties/completely-metrizable.md) space.
At each point $x$ take an ultrafilter $p_x$ converging to $x$ and
containing all residual sets. Require also that for each dense open
$D$ some open $V\in p_x$ has $\overline V\subseteq D\cup\{x\}$.

Give $S\subseteq P$ the topology with basis
$$
U^*=\{x\in S:U\in p_x\},\qquad U\subseteq P\text{ open}.
$$
For dense $S$ this is the [clopen trace topology](clopen-traces-open-sets.md).
It is [strongly Choquet](../properties/strongly-choquet.md) exactly when
$\overline S\setminus S$ is [meagre](../glossary/meagre-and-nowhere-dense.md)
in $P$, where the closure is taken in $P$.

## Proof

For sufficiency use the [projected closure criterion](strong-choquet-projected-closures.md)
for the inclusion into $P$. Given a neighbourhood of $x$, take a
basic trace $T^*$ inside it containing $x$. For the dense open test
$D$, choose an open $V\in p_x$ using $D\setminus\partial T$, which
is still dense open. Play $(T\cap V)^*$. Its ordinary closure lies
in $\overline T\cap\overline V$. Every point there other than $x$
lies in $T\cap D$. This gives both required inclusions, since points
of $S$ in $T$ belong to $T^*$.

Conversely, write $X$ for the full refinement of $P$. The topology
on $S$ is exactly the induced topology from $X$. The diagonal of $X$
is $G_\delta$ by the continuous injection into $P$. If $S$ is
strongly Choquet, the [diagonal argument](strongly-choquet-subspace-baire-property.md)
shows $\operatorname{cl}_X S\setminus S$ is meagre in $X$.

A set nowhere dense in $X$ is nowhere dense in $P$. Indeed, if
the ordinary closure of $A$ contains an ordinary open set $W$,
then every accepted test at a point of $W$ meets $W$ in a nonempty
open set and hence meets $A$. Thus $W\subseteq\operatorname{cl}_X A$.
This observation transfers meagreness to $P$ and also shows
$\operatorname{int}_P\overline S\subseteq\operatorname{cl}_X S$.
The remaining boundary of $\overline S$ is nowhere dense in $P$. $\blacksquare$
