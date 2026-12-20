---
name: Points outside a neighbourhood that cannot be separated from its centre
kind: general
concerns:
  properties: [hereditarily-paracompact, noetherian]
status: lean
lean: TopologyByExample.HereditarilyParacompactSpace.noetherian_of_contact
---
## Statement

Let $U$ be an open neighbourhood of $x$ in a
[hereditarily paracompact](../properties/hereditarily-paracompact.md)
space $X$. Suppose $H\subseteq X\setminus U$ and no point of $H$ can
be separated from $x$ by disjoint open neighbourhoods in $X$.
Then $H$ is [Noetherian](../properties/noetherian.md).

## Proof

Fix $A\subseteq H$. The subspace
$$
T=A\cup(X\setminus\overline A)
$$
contains $U$, and $A$ is closed in $T$. Every relatively open set in
$T$ that meets $A$ meets every neighbourhood of $x$ in $T$. Indeed, the
latter neighbourhood contains an open neighbourhood of $x$ in $X$ lying
in $U$. This must meet any ambient open set whose trace on $T$ meets
$A$, and the intersection lies in $T$.

Extend an open cover of $A$ to open sets of $T$ and add $T\setminus A$.
Take a locally finite open refinement in $T$. A neighbourhood of $x$
meets only finitely many members of the refinement, so only finitely
many members meet $A$. These yield a finite subcover of $A$. Thus
every subset of $H$ is compact. $\blacksquare$
