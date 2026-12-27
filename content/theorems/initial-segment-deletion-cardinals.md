---
name: 'Three successive cardinal values in a Toronto space'
kind: general
concerns:
  properties: [toronto, countable-extent, countable-spread, countable-chain-condition, separable, hereditarily-separable, lindelof, hereditarily-lindelof, countable-network]
status: lean
lean: TopologyByExample.DeletionToronto.cardinal_profile
---
## Statement

In the [Toronto space $X_\mu$](initial-segment-deletion-toronto.md)
put $\nu=\mu^+$ and $\kappa=\nu^+$. Then
$$e(X_\mu)=\mu,\quad c(X_\mu)=d(X_\mu)=hd(X_\mu)=s(X_\mu)=\nu,$$
$$L(X_\mu)=hL(X_\mu)=nw(X_\mu)=\kappa.$$
Here $e,c,d,hd,s,L,hL,nw$ denote extent, cellularity, density,
hereditary density, spread, Lindelöf degree, hereditary Lindelöf
degree and network weight, respectively.

## Proof

Every point of $D=[0,\nu)$ is isolated since at most $\mu$
predecessors need to be deleted. Every neighbourhood of every
point $x\geq\nu$ contains all but at most $\mu$ points of $D$.
Thus $D$ is dense and its singletons witness $c\geq\nu$.
This gives $d=\nu$. By the Toronto property, each subspace
has either the same density or cardinality at most $\nu$.
Consequently $hd=\nu$, and $s=\nu$ follows from $c\leq s\leq hd$.

Every subset of size at most $\mu$ is closed discrete, since one can
delete it or all but one of its points. From a larger subset $A$
choose $B\subseteq A$ of size $\nu$. Some $x$ is strictly above $B$.
Otherwise $X_\mu$ would be the union of $\nu$ initial segments
of size at most $\nu$. Every neighbourhood of $x$ meets $B$,
so $x$ is an accumulation point of $A$. This gives $e=\mu$.

The open cover by initial segments $[0,x]$ has no subcover of
cardinality at most $\nu$, again by the size of each segment.
The last equalities follow from $L\leq hL\leq nw\leq\kappa$. $\blacksquare$
