---
value: false
status: lean
lean: TopologyByExample.TraceQSpace.not_sigmaDiscrete
---
## Proof

We first show how to choose countably many representatives for a
family of finite membership tests. We then apply this to neighbourhoods
in $X$.

**Countably many representatives.** Let $I$ be any set with a
colouring $f:I\to\mathbb N$. Give each $i\in I$ a finite family
$\mathcal E_i$ of subsets of $I$. There are a countable family
$\mathcal M$ of subsets of $I$ and a countable set $R\subseteq I$
with the following properties.

* The families $\mathcal E_a\setminus\mathcal M$ for $a\in R$ are
  pairwise disjoint.
* For all but countably many $b\in I$, some $a\in R$ has the same
  colour as $b$ and agrees with $b$ on membership in every set in
  $\mathcal E_a\cap\mathcal M$.

Indeed, for each finite family $E$ of subsets of $I$, each $L\subseteq E$
and each colour $k$, consider the points $i$ of colour $k$ with
$E\subseteq\mathcal E_i$ and $\{C\in E:i\in C\}=L$.
Fix a maximal set $K(E,L,k)$ of such points for which the families
$\mathcal E_i\setminus E$ are pairwise disjoint. This exists by
Zorn's lemma.

Starting from the empty family, at each stage consider all triples
with $E$ contained in the current family. Whenever $K(E,L,k)$ is
countable, add all the members of $\mathcal E_i$ for $i\in K(E,L,k)$.
The resulting family $\mathcal M$ after countably many stages is
countable. Since $E$ is finite, the same rule adds nothing further.

Enumerate the triples with $E\subseteq\mathcal M$ for which
$K(E,L,k)$ is uncountable. For each in turn choose one representative
$a\in K(E,L,k)$ so that $\mathcal E_a\setminus E$ misses $\mathcal M$
and all the families of previously chosen representatives. Only
countably many candidates can fail this condition by pairwise
disjointness. Thus $\mathcal E_a\cap\mathcal M=E$ and the first
property holds.

For $b\in I$ put $E=\mathcal E_b\cap\mathcal M$,
$L=\{C\in E:b\in C\}$ and $k=f(b)$. If $K(E,L,k)$ is countable,
then $\mathcal E_i\subseteq\mathcal M$ for all its members $i$, so
$\mathcal E_b\setminus E$ misses their families. By maximality $b$
belongs to $K(E,L,k)$. The union of all such countable sets for
$E\subseteq\mathcal M$ is countable. For any other $b$ the representative
chosen for its triple gives the second property.

**Neighbourhoods.** Suppose we are given points $s_i\in X$ for
$i\in I$ and open neighbourhoods $U_i$ of $s_i$. For each $i$ we
may also specify finitely many labels $j$ for which $s_i\in B_j$.
We claim there are a countable $R\subseteq I$ and a set $S\subseteq X$
of size greater than $\mathfrak c$, missing all $s_a$ for $a\in R$,
such that whenever $s_b\in S$ we can find $a\in R$ with

* $f(a)=f(b)$ and $s_b\in U_a$,
* none of the labels specified at $a$ specified at any other member
  of $R$.

Choose a basic neighbourhood of $s_i$ in $U_i$, including all the
specified $B_j$ among its intersections. Record the following sets
in a finite family $\mathcal F_i$.

* For every exclusion $C(A,n)$ record all $C(A,k)$ for $k\le n$.
* For every required $B_j$ record its complement.

Use the representative construction with
$\mathcal E_i=\{s^{-1}[C]:C\in\mathcal F_i\}$. Call $C$ a root set
if $s^{-1}[C]\in\mathcal M$. Thus no nonroot set is recorded at two
distinct representatives.

For each exclusion $C(A,n)$ at a representative which is not a root
set, require $g(y,A)>n$. For fixed $A$ these bounds come from at most
one representative. Indeed, if two representatives imposed bounds
$n\le m$ then both would record the nonroot set $C(A,n)$. Hence we
can choose a value above all required bounds in each of the countably
many subset columns used. For each required $B_j$ at a representative,
prescribe $h(y,j)=0$ if $X\setminus B_j$ is a root set and $1$ otherwise.

Take for $S$ all rows satisfying these prescriptions, discarding the
following countable sets.

* The images under $s$ of all representatives and all exceptional
  indices in the second property.
* The countable deletions at the representatives and all labels used
  there.

If $y=s_b\in S$, take a representative $a$ matching $b$. The point
$y$ passes all root tests at $a$ by agreement with $s_a$, and all
nonroot tests by construction. In particular $y\in U_a$. No required
$B_j$ at $a$ has root complement, since then $h(y,j)=0$ and $y\ne j$
would give $y\notin B_j$. Thus its specified labels cannot occur
at other representatives. This proves the claim.

**The discrete cover.** If countably many discrete sets covered $X$,
colour each point by the index of a discrete set containing it.
Take $I=X$, $s_x=x$ and choose an open neighbourhood $U_x$ meeting
that set only at $x$. The claim, with no specified labels, gives
distinct points $a\in R$ and $b\in S$ of the same colour with
$b\in U_a$, a contradiction. $\blacksquare$
