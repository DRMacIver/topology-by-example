---
name: Choosing the rows for all finite powers
status: lean
lean: TopologyByExample.LuzinBoolean.exists_generators
order: 1
---
## Statement

Under the [continuum hypothesis](../../../axioms/ch.md) there are a
cofinally repeating list of codes and rows satisfying all four
conditions in the [definition](../index.md).

## Proof

**Listing the requirements.** There are $\aleph_1$ finite patterns and
$(\aleph_1)^{\aleph_0}=\aleph_1$ codes. List the codes with $\aleph_1$
copies of each, ensuring cofinal repetition.

For the fourth condition use a second list. Its entries are sequences
of pairs $(q,p)$ of a code and a pattern. For each $n$, such a sequence
specifies an open relation $R\subseteq K^n\times K$. For a pair $(q,p)$
take the box in $K^n$ given by the first $n$ patterns of $q$ and multiply
it by the cylinder for $p$. Take the union over the sequence. Again
$\aleph_1$ entries suffice to list all such sequences.

Every dense open $D\subseteq K^n\times K$ contains a dense relation
of this form. Indeed, $K$ is separable. Label the coordinates by distinct
binary sequences, possible since $\aleph_1\leq\mathfrak c$. The countably
many points obtained by assigning a bit as a function of an initial
segment of some fixed finite length meet every nonempty cylinder.
Finite products are therefore separable too. Intersect a countable dense
set with $D$ and take one basic box inside $D$ about each remaining
point. Their union is dense.

**Vertical sections.** Fix such a dense relation $R$. The section
$R_y=\{x:(y,x)\in R\}$ has a code obtained by keeping the last pattern
of each box containing $y$ in its first $n$ factors and replacing the
other patterns by a contradictory prescription at coordinate $0$.
All these codes have support in the same countable set $S$, consisting
of $0$ and the coordinates mentioned in the last patterns.

For each nonempty cylinder $V$ supported on $S$, the set of $y$ with
$R_y\cap V\ne\varnothing$ is open and dense, by projection of
$R\cap(K^n\times V)$. There are only countably many tests. Outside a
meagre exceptional set $E$, the section meets every such $V$ and hence
is dense. To meet any nonempty cylinder, first impose just its requirements
on $S$, then change the remaining bits without affecting membership
in $R_y$.

**Recursion.** At stage $\alpha$ include the codes $q_i$ for $i\leq\alpha$
and the section codes from all second-list entries through $\alpha$, at
every finite arity $n$ and every $y\in G_\alpha^n$. This is a countable
collection, since $G_\alpha$ is countable. For each included code $q$
with dense $U(q)$ require
$$
x+v\in U(q)\quad(v\in G_\alpha).
$$
The requirements on $x$ are countably many dense open conditions.
The compact Hausdorff group $K$ is Baire, so they can be met together,
inside the first cylinder of $q_\alpha$ if it is nonempty.

Use this $x$ on the coordinates through $\alpha$ and set the remaining
bits of $r_\alpha$ by condition 1. This keeps every requirement supported
on $\alpha+1$, proving conditions 2 and 3. Given $D$, take $R\subseteq D$
as above and choose $b$ bounding both its position in the second list and
its countable support $S$ in the last coordinate. At each stage $\alpha>b$
all the relevant dense sections $R_y$ for $y\in G_\alpha^n\setminus E$
were included and retained. This is condition 4. $\blacksquare$
