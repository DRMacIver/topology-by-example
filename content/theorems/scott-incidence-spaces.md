---
name: Scott spaces built from chains and open sets of tests
kind: general
concerns:
  properties: [scott, sober, coherent, compact-open-basis]
status: lean
lean: TopologyByExample.ScottIncidence.Pattern.properties
---
## Statement

Let $I$ be a set of labels and $S$ a space whose points we call tests.
For each $i\in I$ take a decreasing sequence of open sets
$P_{i,n}\subseteq S$. Suppose that for each $t\in S$ there is some
$n\in\mathbb N$ with $t\notin P_{i,n}$ for every $i$.

Adjoin a root $b$ and, for each $i\in I$, a foot $d_i$, a chain
$(z_{i,n})_{n\in\mathbb N}$ and a tip $q_i$. Write
$$
R=X\setminus\{d_i:i\in I\},\qquad
U_{i,n}=\{q_i\}\cup\{z_{i,k}:k\ge n\}\cup P_{i,n}
$$
in the enlarged set $X$. Give $X$ the following open neighbourhood bases.

* The root has least open neighbourhood $R$.
* The least open neighbourhood of $z_{i,n}$ is $U_{i,n}$.
* At $q_i$ take all $U_{i,n}$, and at $d_i$ take all $\{d_i\}\cup U_{i,n}$.
* At tests use the open neighbourhoods in $S$.

The nesting of the $U_{i,n}$ for fixed $i$ and the openness of the
$P_{i,n}$ ensure that these are neighbourhood bases.

Suppose $S$ is a [sober](../properties/sober.md)
[Scott space](../properties/scott.md) with a
[basis of compact open sets](../properties/compact-open-basis.md).
Assume further that

* intersections of two compact open sets of $S$ are compact,
* each $P_{i,n}$ has compact intersection with every compact open set of $S$,
* $P_{i,n}\cap P_{j,m}$ is compact whenever $i\ne j$.

Then $X$ is a sober [coherent](../properties/coherent.md) Scott space
with a basis of compact open sets.

## Proof

*Sobriety.* Open sets distinguish any two points. Indeed $S$ is open
and $T_0$. The set $R$ omits exactly the feet, and each foot has an open
neighbourhood containing no other foot. Among the remaining points outside
$S$ the sets $U_{i,n}$ distinguish the points by branch and level.

Let $F$ be an irreducible closed set. If $F$ meets $S$, then $F\cap S$
is irreducible and dense in $F$, since any two nonempty relatively open
sets of $F$ meet. Its generic point in $S$ is therefore generic for $F$.

Suppose $F$ misses $S$. If $q_i\in F$, then every open set meeting $F$
meets $F\cap U_{i,0}$ and hence contains $q_i$. Thus $q_i$ is generic.
Otherwise $F$ meets each chain in a finite initial segment, since the
complement of $F$ is a neighbourhood of each tip. If one such segment
is nonempty, its last point is isolated in $F$ by its least open
neighbourhood. If all are empty, every foot in $F$ is isolated in $F$,
leaving only the case $F=\{b\}$. An isolated point of an irreducible
space belongs to every nonempty open set and hence is generic.

*Scott topology.* The chain $(z_{i,n})_n$ has supremum $q_i$ in the
[specialisation order](../glossary/specialisation-preorder.md).
Indeed its upper bounds form $\bigcap_n U_{i,n}=\{q_i\}$, since every
test eventually leaves these sets. A Scott-open set containing $q_i$
therefore contains some $z_{i,n}$ and hence $U_{i,n}$. One containing
$d_i$ contains $q_i$ as well. At $b$ and at the chain points, upper
closure already gives a neighbourhood. Finally, the trace of a Scott-open
set on $S$ is Scott-open in $S$, since $S$ is an upper set and the
supremum of a nonempty directed subset of $S$, when it exists there,
is unchanged in $X$. Thus every Scott-open set is open. Conversely
$X$ is [well-filtered](sober-implies-well-filtered.md) by sobriety,
so its open sets are Scott-open by the
[filtered family of principal upper sets argument](c-space-well-filtered-implies-scott.md).

*Compact open basis.* The least open neighbourhood of a point is compact
because any open set containing that point contains the whole neighbourhood.
Adding one point preserves compactness. Thus the displayed neighbourhoods
outside $S$, together with the compact open sets of $S$, form a compact
open basis.

*Coherence.* Two basic sets have compact intersection. Intersecting with
$R$ removes at most the foot of a branch, leaving a basic set. Within
a branch, take the larger threshold and keep the foot only if both sets
contain it. Intersections between different branches, or with a basic
set of $S$, are compact by hypothesis. Every compact open set is a finite
union of basic sets, so any two compact open sets have compact intersection.

For compact saturated $K,L\subseteq X$, consider the sets $A\cap B$ with
$A,B$ compact open and $K\subseteq A$, $L\subseteq B$. These form a
nonempty filtered family of compact saturated sets with intersection
$K\cap L$. Indeed any open superset of $K$ contains a compact open
superset by the basis property and compactness, and the intersection
of all open supersets is $K$ by saturation. The same holds for $L$.
By well-filteredness the union of any open cover of $K\cap L$ contains
one of the sets $A\cap B$. A finite subcover of this set suffices.
$\blacksquare$
