---
name: Extremally disconnected hereditarily paracompact spaces are coherent
kind: implication
hypotheses: [extremally-disconnected, hereditarily-paracompact]
conclusion: coherent
status: lean
lean: TopologyByExample.StoneClasses.coherent
---
## Statement

Every [extremally disconnected](../properties/extremally-disconnected.md)
[hereditarily paracompact](../properties/hereditarily-paracompact.md)
space is [coherent](../properties/coherent.md). In fact every subset of a
compact set is compact.

## Proof

Put two points in the same class if they belong to the same clopen sets.
We prove that each compact set meets only finitely many classes and that
every subset of one class is compact.

**Each class is relatively open on every compact set.** Fix a compact set
$K$, a point $p$ and its class $F$. Cover $S=K\setminus F$ by all clopen
sets missing $p$, restricted to $S$. By hereditary paracompactness take
a locally finite open refinement in $S$. For each member $V$ choose a
clopen set $C(V)$ missing $p$ that contains $V$.

Suppose no clopen set missing $p$ contains $S$. Recursively choose
$x_n\in S$ outside $\bigcup_{i<n} C(V_i)$ and a refinement member $V_n$
containing $x_n$. This is possible because the finite union is clopen
and misses $p$. The $V_n$ are distinct. For every clopen $C$ missing
$p$, the set $K\cap C$ is a compact subset of $S$, so only finitely
many $V_n$ meet it. Thus the sequence is eventually outside $C$.

The pairwise disjoint open sets
$$R_n=C(V_n)\setminus\bigcup_{i<n} C(V_i)$$
contain the respective $x_n$. The closure of the union of the even
$R_n$ is clopen by extremal disconnectedness. It contains every even
term and misses every odd term, since the odd $R_n$ are open and
disjoint from that union. Either this clopen set or its complement
misses $p$ and contains infinitely many terms, a contradiction.

Consequently there is a clopen set missing $p$ and containing $S$.
It misses all of $F$, so its complement meets $K$ exactly in $K\cap F$.
The classes therefore give a relatively open partition of $K$, which
must be finite by compactness.

**Every subset of one class is compact.** Let $A$ be a nonempty subset
of a single class and cover $A$ by open sets in the ambient space. Take
a locally finite open refinement on their union $Y$. Each refinement
member is open in the ambient space, since $Y$ is open. Its closure is
clopen, so if the member meets $A$, its closure contains all of $A$.
At any fixed point of $A$ only finitely many members can have this
property by local finiteness in $Y$. They cover $A$, giving a finite
subcover from the original cover.

Every subset of $K$ is now a finite union of compact sets and is compact.
In particular the intersection of two compact saturated sets is compact.
$\blacksquare$
