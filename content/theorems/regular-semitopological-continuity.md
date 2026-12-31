---
name: 'A continuity criterion for regular semitopological groups'
kind: general
concerns:
  properties: [regular, admits-topological-group-structure]
status: lean
lean: TopologyByExample.SeparateContinuity.isTopologicalGroup_of_deltaNonmeager
---
## Statement

Suppose $G$ is a group with a [regular](../properties/regular.md)
topology and separately continuous multiplication, that is, $G$ is a
regular *semitopological group*. Assume both
conditions below.

* For every assignment of neighbourhoods $P(x)$ of $x$, the relation
  $b\in P(a)$ is dense on some nonempty open square.
* Every nonempty open $A$ contains a product $VW$ with $V$ an open
  neighbourhood of $1$ and $W$ nonempty and open.

Then $G$ is a topological group.

## Proof

For an open neighbourhood $U$ of $1$ put
$$
D(U)=\bigcap_{V\ni 1}\overline{UV},
$$
where $V$ ranges over open neighbourhoods of $1$.
Apply the density condition to $P(a)=Ua$. On the resulting open
square $W\times W$ we have $WW^{-1}\subseteq D(U)$.
Indeed, fix $x,y\in W$ and an open neighbourhood $V$ of $1$.
Choose $a\in W\cap Vx$ and $b\in W$ arbitrarily close to $y$ with
$b\in Ua$. Then $bx^{-1}\in UV$, so $yx^{-1}\in\overline{UV}$.
Right translation allows us to take $1\in W$.

Two applications of the product condition show that every nonempty
open $S$ contains $QQq$ with $Q$ an open neighbourhood of $1$ and
$q\in G$. In fact we can arrange $\overline{QQq}\subseteq S$ by
regularity. Take $W$ as above with $WW^{-1}\subseteq D(Q)$. For
$t\in q^{-1}W$, we have $(qt)^{-1}\in\overline{QQ}$, so
$t^{-1}\in\overline{QQq}\subseteq S$. Thus some nonempty open set
has all its inverses in $S$.

We claim $\operatorname{int}D(U)\subseteq\overline U$. Otherwise
choose $QQq$ as above inside
$\operatorname{int}D(U)\setminus\overline U$. Take a nonempty open
$T$ with $T^{-1}\subseteq Qq$ and choose $p\in T$.
Then $p^{-1}\in Qq\subseteq D(U)$, so
$p^{-1}\in\overline{U(Tp^{-1})}$. The open neighbourhood $Qp^{-1}$
of $p^{-1}$ therefore contains $utp^{-1}$ for some $u\in U$ and
$t\in T$. Now $ut\in Q$ and $t^{-1}\in Qq$, giving
$u\in QQq$, a contradiction.

Since $WW^{-1}$ is open, it is contained in
$\operatorname{int}D(U)\subseteq\overline U$. Regularity lets us
choose $U$ with closure inside any given neighbourhood of $1$.
Thus division is continuous at $(1,1)$ and translations give
continuity everywhere. This implies continuity of inversion and
multiplication.
$\blacksquare$
