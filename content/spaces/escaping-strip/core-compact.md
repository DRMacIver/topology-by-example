---
value: true
status: lean
lean: TopologyByExample.Escaping.Base.core
lean_proof: TopologyByExample.Escaping.Base.core (TopologyByExample.Escaping.auxiliary required_pos_diamond)
---
The auxiliary space $Y$ is Hausdorff and has a compact open
neighbourhood at each point, so it is locally compact. The cocompact
topology $Y'$ is locally compact as well. Indeed, given $i\notin C$
with $C$ compact in $Y$, cover $C$ by interiors of compact
neighbourhoods in $Y$ missing $i$. A finite subcover gives a compact
set $L$ missing $i$ with $C\subseteq\operatorname{int}_Y L$. Now
$$
i\in I\setminus L\subseteq I\setminus\operatorname{int}_Y L
\subseteq I\setminus C.
$$
Here $I\setminus L$ is open in $Y'$ and $I\setminus\operatorname{int}_Y L$ is
[compact in $Y'$](results/cocompact.md).

The lower rays give $H$ a base of compact neighbourhoods of the
form $(0,t]$, since any open set containing $t$ contains this whole
interval. Hence $Y'\times H$ is locally compact and therefore
[core-compact](../../theorems/locally-compact-implies-core-compact.md).

Let $U,V$ be open in this product with $U\cap X\subseteq V\cap X$.
For every $(i,t)\in U$ there is a higher $(i,s)\in U$ with
$s\ne d(i)$. Thus $(i,s)\in V$ and consequently $(i,t)\in V$.
So $U\subseteq V$, and the
[open trace criterion](../../theorems/core-compact-open-traces.md)
gives core compactness of $X$. $\blacksquare$
