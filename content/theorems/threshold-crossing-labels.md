---
name: Threshold labels on a separating level
kind: general
concerns:
  properties: [compact, metrizable]
status: lean
lean: TopologyByExample.Gate.Labels.impossible
---
## Statement

Put $P=[0,\infty)^{\mathbb N}$ with the product topology and
$I=[0,1]$. Let $z:P\times I\to\mathbb R$ be continuous with
$z(x,0)=0$ and $z(x,1)=1$ for every $x$. Write $C=z^{-1}(1/2)$.

There is no sequence of real functions $p_j$ on $P\times I$,
each continuous at every point of $C$, satisfying all of the following.

* $p_0(x,t)=1$ whenever $x_0=0$.
* At each $w\in C$, some $p_j(w)>1/2$ and only finitely many
  $p_j(w)\ge1/2$.
* For $w=(x,t)\in C$, positivity of $p_j(w)$ implies $x_0<j+1$.
  If also $i<j$ and $p_i(w)>0$, then $x_{i+1}<j+1$.

## Proof

Suppose such functions exist. We construct the family and the tests
excluded by the [grid obstruction](ordered-grid-obstruction.md).

*The hereditary family.* Put a finite set $A$ of labels in
$\mathcal K$ if there is a point $(x,t)\in C$ such that for every
$j\in A$,
$$
p_j(x,t)\ge1/2,\qquad x_i<j+1\quad(0\le i\le j).
$$
This family is hereditary and contains $\{0\}$ by the intermediate
value theorem on the time interval over the origin.

Suppose $A_n\in\mathcal K$ increase strictly and choose a witness for
each. For each fixed $i$, some label $j\ge i$ belongs to all sufficiently
late $A_n$, since the union is infinite. This bounds coordinate $i$
of the witnesses eventually and hence throughout the sequence. The
witnesses lie in a countable product of compact intervals, so a
subsequence converges. Its limit belongs to $C$, and every label in
the union has weight at least $1/2$ there, a contradiction.

*The length of a zero block.* For each $q$ choose $B(q)$ such that
whenever $(x,t)\in C$ satisfies
$$
x_i<q+1\quad(i\le q),\qquad x_i=0\quad(q<i\le B(q)),
$$
some $p_j(x,t)>1/2$ with $j\le B(q)$. If no such bound exists, take
counterexamples with the proposed bound tending to infinity. Again
each coordinate is bounded, since each coordinate above $q$ is
eventually zero. At a subsequential limit every weight is at most
$1/2$, a contradiction.

*The finite box.* Choose a [reversible pebble invariant](reversible-pebble-invariant.md)
$g$ detecting label zero, with support below some $N\ge1$.
On the compact set $C\cap([0,N]^{\mathbb N}\times I)$ the strict
inequalities $p_j>1/2$ have a finite subcover. Fix $M>0$ so the labels
$j<M$ suffice. Work on the rectangle with $x_0,\ldots,x_M\in[0,N]$,
all remaining parameters zero, and time in $I$.

At each point choose a neighbourhood preserving strict comparisons of
$z$ with $1/2$. At points of $C$ also preserve strict comparisons of
$p_j$ with $1/2$ for $j<M$. Make each neighbourhood disjoint from all
the coordinate faces at zero or $N$ missing its centre. There are
only finitely many such faces. By a Lebesgue number, a sufficiently
fine regular grid makes every unit of the subdivision lie in one such
neighbourhood.

*Reading the tests.* Give each vertex the test $\gamma$ for $z\ge1/2$
and the tests $\chi_j$ for $p_j\ge1/2$. On a cube where $\gamma$
varies, the centre of the chosen neighbourhood must belong to $C$.
If any vertex has $\chi_j=1$, then $p_j\ge1/2$ at the centre. If
any vertex has $\chi_j=0$, then $p_j\le1/2$ there. The centre lies in
every coordinate face containing the cube.

Use the ordered products $U_j(S),T_j(S)$ of the grid obstruction.
A nonzero $U_M(S)$ would give a crossing with all $p_j\le1/2$ for
$j<M$, contrary to the choice of $M$. A nonzero $T_j(S)$ gives a
crossing with
$$
p_i\ge1/2\quad(i\in S\cup\{j\}),\qquad p_i\le1/2\quad(i<j).
$$
For $j<N$ the upper faces $x_0=N$ and $x_{i+1}=N$ with $i\in S$
are impossible since positivity gives $x_0,x_{i+1}<j+1\le N$.

*The lower faces.* Consider a nonzero $T_j(S)$ on the face with
$x_0,t$ and the $x_{i+1}$ for $i\in S\setminus\{q\}$ free, where
$q\in S$. For $k\in S\cup\{j\}$ the corresponding crossing satisfies
$x_0<k+1$. If $i<k$, then $x_{i+1}$ is either fixed at zero or less
than $k+1$ by the simultaneous positivity of labels $i,k$. Thus
$S\cup\{j\}\in\mathcal K$.

If no member of $S\cup\{j\}$ belonged to $(q,B(q)]$, then $j>B(q)$
and every coordinate $x_i$ with $q<i\le B(q)$ would be fixed at zero.
By the choice of $B(q)$ some label below $j$ would have weight
strictly greater than $1/2$, a contradiction. This gives the last
condition of the grid obstruction and completes the proof.
$\blacksquare$
