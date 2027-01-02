---
name: 'Avoiding a graph at isolated points of countably many fibres'
kind: general
concerns:
  properties: [partial-transversal-dichotomy]
  spaces: [cantor-set]
status: lean
lean: TopologyByExample.Alpha.Transversal.UncountableCutoff.exists_rich
---
## Statement

Let $Z=2^{\mathbb N}$ be [Cantor space](../spaces/cantor-set/index.md).
Consider the following condition on $S\subseteq Z$. For every
sequence of continuous maps $g_i:Z\to Z$ there is a common $t\in Z$
such that for every $i\in\mathbb N$,
$$
 t\text{ is isolated in }g_i^{-1}[\{g_i(t)\}]
 \quad\Longrightarrow\quad g_i(t)\in S.
$$
Isolation here means that some finite prefix of $t$ distinguishes
it from every other point in that fibre.

Let $\aleph_0<|I|<\mathfrak c$, where $\mathfrak c$ is the
cardinality of the continuum. For every injection $d:I\times Z\to Z$
there is a function $a:Z\to I$ such that
$$
 S=Z\setminus\{d(a(z),z):z\in Z\}
$$
satisfies this condition.

## Proof

*Counting the choices.* The eventually zero paths form a countable
dense subset of $Z$. Two continuous maps agreeing there agree
everywhere, since their equaliser is closed. Thus a sequence of
continuous maps is determined by countably many values in $Z$.
As [$|Z|=\mathfrak c$](../spaces/cantor-set/cardinality-c.md),
the number of such sequences is at most
$\mathfrak c^{\aleph_0}=2^{\aleph_0\cdot\aleph_0}=\mathfrak c$.

Fix one sequence $g=(g_i)$ and a value $v\in Z$. Only countably
many $t$ are isolated points of some fibre $g_i^{-1}[\{v\}]$.
Indeed, each is determined by $i$ and an isolating prefix.

*Choosing the inputs.* For $g$ and $t$ put
$$
 P(g,t)=\{(j,z): t\text{ is isolated in }
                 g_i^{-1}[\{d(j,z)\}]\text{ for some }i\}.
$$
This is countable, since $d$ is injective and the possible values
$d(j,z)$ belong to the countable set $\{g_i(t):i\in\mathbb N\}$.

List the sequences in order type at most the least
[ordinal](../glossary/ordinal-and-cofinality.md) of cardinality
$\mathfrak c$. For each sequence $g$ choose $t$ so that the second
coordinates occurring in $P(g,t)$ are disjoint from those used at
earlier stages. Indeed, at stage $\alpha$ the set $B$ of earlier
second coordinates has size at most $|\alpha|\cdot\aleph_0$.
For each $(j,z)\in I\times B$ only countably many $t$ would put
$(j,z)$ in $P(g,t)$. Thus at most
$|I|\cdot|\alpha|\cdot\aleph_0$ inputs are excluded. This is less
than $\mathfrak c$, since each factor is smaller and the product
of finitely many infinite cardinals is their maximum.

*Choosing the graph.* For each $z$, at most one stage used $z$
as a second coordinate. Choose $a(z)$ outside the countable set
of first coordinates paired with $z$ at that stage, or arbitrarily
if there was no such stage. This is possible since $I$ is
uncountable. For each sequence $g$ its chosen $t$ now has
$(a(z),z)\notin P(g,t)$ for every $z$, as required. $\blacksquare$
