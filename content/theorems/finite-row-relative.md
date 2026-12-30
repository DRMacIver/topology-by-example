---
name: Self-maps of finite row complements with many rows are homotopic to the identity relative to any fixed set
kind: general
concerns:
  properties: [pointed-contractions]
status: lean
lean: TopologyByExample.FiniteRows.Rows.relative
---
## Statement

Let $X$ have the [topology of finite row complements](finite-row-complements.md).
Suppose its set $I$ of occupied labels admits an injection
$e\colon[0,1]\times I\to I$. Every continuous self-map $r$ fixing
each point of a subset $S\subseteq X$ is homotopic to the identity
relative to $S$.

## Proof

Write $p$ for the labelling map and choose $a_i$ in row $i$.
Keep $S$ fixed for all time, set $H(0,x)=x$ and $H(1,x)=r(x)$,
and at interior times $0<t<1$ put
$$
H(t,x)=a_{e(t,p(x))}\qquad(x\notin S).
$$
For a proper closed set $C$ the preimage consists of
$$
[0,1]\times(S\cap C),\quad \{0\}\times C,\quad
\{1\}\times r^{-1}[C]
$$
together with finitely many products $\{t\}\times(R_i\setminus S)$
where $R_i$ denotes row $i$. Indeed, only finitely many pairs $(t,i)$
can yield a label meeting $C$. Every subset of finitely many rows is
closed. In particular $S\cap C$ and every $R_i\setminus S$ are closed.
This expresses the preimage as a finite union of closed sets. $\blacksquare$

The injection exists whenever $|I|\ge\mathfrak c$, since then
$|[0,1]\times I|=|I|$. The set $S$ need not be closed. Taking
$S=\{x\}$ and $r$ constant gives a
[pointed contraction at every point](../properties/pointed-contractions.md).
