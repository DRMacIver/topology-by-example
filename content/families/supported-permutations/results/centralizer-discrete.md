---
name: 'When is the centralizer topology discrete?'
order: 24
status: lean
lean: TopologyByExample.PointwisePerm.Data.centralizer_bounds
references:
  - source: banakh-guran-protasov-permutation-topologies
    locator: 'Theorem 5.1, arXiv pp. 5–6'
    note: 'The criterion there concerns the full symmetric group.'
---
## Statement

On $\operatorname{Sym}(I)$ the [centralizer topology](centralizer-topology.md)
is discrete if and only if $|I|\le\mathfrak c$. In that case two
permutations have trivial common centralizer.

For $|I|>\mathfrak c$ discreteness fails in every group containing
$\operatorname{Count}(I)$. It also fails for $\operatorname{Fin}(I)$,
and for every group contained in $\operatorname{Count}(I)$ when
$I$ is uncountable.

## Proof

*Small full groups.* Identify $I$ with $I\times\mathbb Z$ and
give each $i\in I$ a distinct code $A_i\subseteq\mathbb N$.
Let $T$ shift each integer block by one. Let $B$ swap $0$ with
$1$ in each block and also interchange $n+2$ with $-(n+2)$ in
block $i$ for every $n\in A_i$, fixing the remaining positions.

The origins $(i,0)$ are exactly the points where $B$ and $T$
agree. A permutation commuting with both sends origins to origins.
If it sends $(i,0)$ to $(j,0)$, commutation with $T$ gives
$(i,z)\mapsto(j,z)$ for every integer $z$. Commutation with $B$
then gives $A_i=A_j$, hence $i=j$. Apply the
[finite centralizer criterion](rigidity.md).

*Large sets.* A finite family generates a countable group $H$.
There are at most $\mathfrak c$ possible stabilizers, since each
is a subset of $H$. If $|I|>\mathfrak c$, two points $x,y$ in
different orbits have the same stabilizer, as each orbit is
countable. Exchange $h(x)$ with $h(y)$ for each $h\in H$, fixing
all points outside the two orbits. Equality of the stabilizers
makes the exchanges well-defined. They form a countably supported
nonidentity permutation commuting with all of $H$.

*Small supports.* A finite family in $\operatorname{Fin}(I)$
leaves two points fixed, as does a finite family in
$\operatorname{Count}(I)$ when $I$ is uncountable. The
transposition of those points commutes with the whole family. $\blacksquare$
