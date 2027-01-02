---
name: Supports on a countable matrix for products below the continuum
kind: general
concerns:
  properties: [alpha-4, strongly-frechet-urysohn, countable-strong-fan-tightness]
  operators: [product, countable-power]
axioms: [martins-axiom-sigma-centred]
status: lean
lean: TopologyByExample.Alpha.Arity.Uniform.exists_complete
---
## Statement

Assume [Martin's axiom for $\sigma$-centred posets](../axioms/martins-axiom-sigma-centred.md).
Write $D=\mathbb N^2$ and $R_n=\{n\}\times\mathbb N$. A subset
of $D$ is *row-finite* if it meets each $R_n$ finitely. A *branch*
is a subset of $\mathbb N$. Write $B=\mathcal P(\mathbb N)$ for the
set of branches.

The set of *cells* is $C=D\times[\mathbb N]^{<\omega}$, where the
second coordinate is a finite subset of $\mathbb N$. Write
$o=((0,0),\emptyset)$. Fix the pairing function
$$
 \pi(n,m)=
 \begin{cases}
 m^2+n & n<m,\\
 n^2+n+m & m\le n .
 \end{cases}
$$
A branch $b$ gives a copy of $D$ in $C$ by
$p_b(d)=(d,\{i\in b:i<\pi(d)\})$.

There is a family $M$ of triples $(P,t,a)$ with *support*
$P\subseteq D$ row-finite, *answer* $t\in B$ and *colour*
$a\in\mathbb N$ satisfying the following conditions.

1. Supports of triples with different answers meet finitely.
2. Every infinite row-finite subset of $D$ meets some support infinitely.
3. The selection property below holds.

*The selection property.* For $x,y\in C$ and $H\subseteq C$ write
$$
 N(x,y,H)\quad\Longleftrightarrow\quad
 y=x\ \text{or}\ (x=o\ \text{and}\ y\notin H).
$$
A *datum* consists of a target $x\in C$, an array $s:D\to C$,
a branch $b$ and at most one exceptional answer $e\in B$.
Let $A$ be a set of fewer than $\mathfrak c$ data.

Call $A$ *feasible* for $M$ if there is a single
[ultrafilter](../glossary/filter-and-ultrafilter.md) on $D$ containing
all row tails $\bigcup_{n\ge k}R_n$ and all the following sets for
every datum in $A$.

* For each $c\in C$, take the set of $d$ with $N(x,s(d),\{c\})$.
* For each $i\in\mathbb N$, take the set of $d$ for which the
  finite set in $s(d)$ contains $i$ if and only if $i\in b$.
* For each $(P,t,a)\in M$ whose answer is not exceptional for this
  datum, take the set of $d$ with $N(x,s(d),p_b[P])$.

For every feasible $A$ and every prescribed $t_0\in B$ and
$a_0\in\mathbb N$, there are $d_k\in D$ with strictly increasing
row numbers eventually belonging to each of the listed sets,
with a possible exception in the third condition for triples
having both $t=t_0$ and $a=a_0$.

## Proof

We construct $M$ in stages. Supports introduced at different stages
meet finitely. Those introduced together share an answer and a colour.

*Counting the stages.* The axiom gives
[$\mathfrak p=\mathfrak c$](martins-axiom-sigma-centred-implies-p-eq-c.md).
In particular $\mathfrak c$ is
[regular](pseudo-intersection-number-regular.md). For
$\aleph_0\le\lambda<\mathfrak c$ we have $2^\lambda=\mathfrak c$.
Indeed, take $\lambda$ reals. [Every subset is a relative
$F_\sigma$](q-sets-below-pseudointersection.md). There are at most
$\mathfrak c$ closed sets of reals since the line is second countable,
and $\mathfrak c^{\aleph_0}=\mathfrak c$ sequences of such sets.
The reverse bound follows from $\lambda\ge\aleph_0$.

There are at most $\mathfrak c$ individual data since $C$ and $D$
are countable. For any infinite $\lambda<\mathfrak c$ there are at
most $\mathfrak c^\lambda=2^\lambda=\mathfrak c$ sets of $\lambda$
data. There are also at most $\mathfrak c$ finite sets of data.
List all triples $(A,t_0,a_0)$ as in the selection property and all
row-finite subsets of $D$ in a single list of length the initial
[ordinal](../glossary/ordinal-and-cofinality.md) of $\mathfrak c$.
At each stage introduce fewer than $\mathfrak c$ triples.
Regularity then gives fewer than $\mathfrak c$ earlier triples at
every stage.

*Meeting row-finite sets.* At the stage for $P$, if $P$ meets each
earlier support finitely, add $(P,\emptyset,0)$. Otherwise add nothing.
This gives the second condition since any infinite $P$ meets itself
infinitely.

*Selecting a diagonal.* At the stage for $(A,t_0,a_0)$, do nothing if
$A$ is infeasible for the earlier triples. Otherwise fix a witnessing
ultrafilter. In addition to the sets required for feasibility, use
the following sets in this ultrafilter. For each datum and each $H$
which is a row or an earlier support, take whichever of
$$
 \{d:s(d)\in p_b[H]\},\qquad \{d:s(d)\notin p_b[H]\}
$$
belongs to the ultrafilter.

There are fewer than $\mathfrak p$ sets in all. Every finite intersection
meets every row tail and hence is infinite. Since $D$ is countably
infinite, take an infinite
[pseudo-intersection](../axioms/pseudo-intersection-number-continuum.md).
It is almost contained in every row tail, so choose from it $d_k$
with strictly increasing row numbers. They eventually belong to
each of the sets just specified.

*Adding the supports.* For each datum put $y_k=s(d_k)$. If $y_k$
eventually misses $p_b[H]$ for each row and each earlier support $H$,
add the support
$$
 P=\{d\in D:p_b(d)=y_k\text{ for some }k\}.
$$
It meets each such $H$ finitely since $p_b$ is injective and only
finitely many $y_k$ belong to $p_b[H]$. In particular it is row-finite.
Use the answer $t_0$ and colour $a_0$ for every support added at
this stage. This adds at most $|A|$ triples. Triples with different
answers arise at different stages and hence have supports meeting
finitely, as required.

*Preserving the selection.* The chosen sequence already meets the
requirements for the earlier triples. Every triple just added
has the prescribed answer and colour and hence is exempt.

Fix a datum and any later support $Q$. If a support $P$ was added
for this datum, each $y_k$ in $p_b[Q]$ belongs to $p_b[P\cap Q]$.
Otherwise, by the ultrafilter decisions, $y_k$ eventually belongs
to $p_b[H]$ for some row or earlier support $H$. In that case
eventually every $y_k$ in $p_b[Q]$ belongs to $p_b[H\cap Q]$.
Both intersections are finite by the rules of the construction.
The singleton conditions give $N(x,y_k,F)$ eventually for every
finite $F$ since they force eventual equality to $x$ when $x\ne o$,
and eventual avoidance of $F\setminus\{o\}$ when $x=o$.
Thus $N(x,y_k,p_b[Q])$ holds eventually.

Take the union of all stages. Any $A$ feasible for this union was
feasible at its stage for each answer and colour, and the corresponding
selections still work. $\blacksquare$
