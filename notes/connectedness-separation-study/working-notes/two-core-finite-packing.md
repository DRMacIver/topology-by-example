# A finite bound forces an ultrafilter on a single dispersion set

This informal argument concerns the third case of the
[transversal tests](two-core-transversals.md). Here the bound is on
disjoint **countable** dispersion sets. They need not be closed.
A candidate is a nontrivial Polish biconnected space without a dispersion
point. We allow arbitrary Polish subcandidates.

Suppose there is a finite upper bound on the number of pairwise
disjoint countable dispersion sets on any subcandidate. Take a
subcandidate $X$ realizing the maximum $m$ and fix a maximizing family
$D_1,\ldots,D_m$. Write $D=\bigcup_j D_j$.

**Claim.** On a further subcandidate $Y$ there is an index $j$ and a
free ultrafilter $\mathcal U$ on $A=D_j\cap Y$ such that

* every nondegenerate connected subset of $Y$ meets $A$ in a member
  of $\mathcal U$,
* for every $P\in\mathcal U$ and every subcandidate $Z\subseteq Y$
  there is a subcandidate of $Z$ whose trace on $A$ lies inside $P$,
* $\mathcal U$ is not a P-point.

In particular for $m=2$ one can start with the two **given closed**
dispersion sets, so that $A$ is closed in $Y$. For general finite $m$
one can arrange that each maximizing set lies in one original core or
misses both, and that both original cores contain maximizing sets.
The distinguished index might then be outside both.

The first assertion concerns even non-Polish connected sets. It rules
out three nondegenerate connected subsets of this $Y$ with empty
triple intersection, and likewise for every finite family.

## Two consequences of maximality

For any subcandidate $Z$ of $X$, the inherited $D_i$ are still
pairwise disjoint countable dispersion sets, hence nonempty. Call
a set large if it contains a nondegenerate connected subset without
a dispersion point. A large Polish subspace contains a subcandidate
by taking the relative closure of the witness. We use that a Polish
space minus a countable set is Polish, and that
[finite punctures preserve candidates](../../../lean/TopologyByExample/Theorems/CompactBiconnectedObstructions.lean#L508).

First, $D\cap Z$ is a support in $Z$ in the sense of the transversal
tests. Indeed for any countable $S\subseteq Z$ missing $D$, the
complement $Z\setminus S$ is large. Otherwise its possible
nondegenerate component has a dispersion point. Puncture $Z$ at
this point if needed, making $S$ one more dispersion set. This
contradicts maximality. The [support equivalence](two-core-transversals.md#the-countable-transversal-test-without-closedness)
now applies. Consequently
$$
Z_0\cap Z_1\cap D\text{ is infinite for any two subcandidates }
Z_0,Z_1\subseteq X,
$$
by the infinite intersection theorem for supports. Equivalently, one
can apply the [Polish intersection theorem](../conjecture-5-impossibility-route.md#16-a-countable-dispersion-set-inside-a-polish-intersection)
after puncturing a putative finite intersection. It would give an
extra countable dispersion set off $D$ in one of the two spaces.

Second, for **each** $j$ and each partition of $D_j$ into two parts,
there is a subcandidate of $Z$ whose $D_j$-trace lies entirely in one
part. Otherwise removing either part from $Z$ leaves a space that is
not large. Puncture $Z$ at the at most two dispersion points of the
possible nondegenerate components of these complements. Both parts
now disperse the punctured space. Together with the other $m-1$
inherited sets this contradicts maximality.

For the alignment with two given closed cores, apply the second fact
successively for each index, first splitting by the first original
core and then, if necessary, by the second. There are only finitely
many steps. If an original core then contains no maximizing set,
it is disjoint from all of them and gives an extra one. All subsequent
passages preserve the alignment.

## Reducing the intersection to one index

For $I\subseteq\{1,\ldots,m\}$ put $D_I=\bigcup_{i\in I}D_i$. Choose
$I$ of least size for which there is a subcandidate $W$ such that
$$
Z_0\cap Z_1\cap D_I\ne\varnothing
\quad\text{for all subcandidates }Z_0,Z_1\subseteq W.
$$
This is possible by the first fact and $I$ is nonempty. Choose any
$j\in I$. By minimality there are subcandidates $W_0,W_1\subseteq W$
whose traces on $D_{I\setminus\{j\}}$ are disjoint. For $I=\{j\}$
one can simply take both to be $W$.

Now **every** subcandidate of $W_0$ meets **every** subcandidate of
$W_1$ on $D_j$. For any $P\subseteq D_j$ apply the second fact in
$W_1$ to $P$ and its complement. Whichever part carries the resulting
trace, the opposite part cannot carry the trace of any subcandidate
of $W_0$. Applying the second fact in $W_0$ shows that exactly the
same one of the two parts is possible there. This uses two different
witnesses only to force the choice. The choice then persists inside
every further subcandidate of $W_0$.

Declare $P$ positive if it carries such a trace in $W_0$, meaning
that the trace is contained in $P$. This is upward closed and decides
complementary pairs. If $P,Q$ are positive, take a witness inside
$W_0$ for $P$ and apply the second fact **inside that witness** to
$Q$. The complementary choice is impossible in $W_0$, hence
$P\cap Q$ is positive. This proves the filter law. No finite set is
positive since a finite puncture of a witness would miss $D_j$.
We have a free ultrafilter on $D_j$.

## Removing possible dispersion points of smaller connected sets

For a small (nonpositive) $P\subseteq D_j$ consider
$$
R_P=W_0\setminus(D_j\setminus P).
$$
It is not large, by Polishness and the definition of positivity.
The family is directed under inclusion because small sets are closed
under finite union. If there is a nondegenerate component in any of
these spaces, its dispersion point is common to all such components.
Indeed two of them lie in the unique nondegenerate component of a
common larger member, whose dispersion point must lie in and disperse
each smaller one. Use [uniqueness](two-core-restoration.md#testing-one-core).

Remove this one point if needed to give $Y$. All the small
restorations are now totally disconnected. Restrict the ultrafilter
to $A=D_j\cap Y$, itself positive. A nondegenerate connected set
in $Y$ cannot have small trace, since it would lie in one of the
punctured small restorations. The second fact inside any subcandidate
of $Y$ still forces the positive choice on every partition. This
proves the first two assertions.

In particular $Y$ has no nondegenerate connected subset with a
dispersion point. Otherwise a nontrivial clopen partition of its
puncture gives two nondegenerate connected subsets on restoring
the point to both, meeting only there. Each restoration is connected
since any clopen part missing the point would be clopen in the
original connected subset. This contradicts the infinite common
ultrafilter trace.

## The P-point obstruction and its precise scope

For $P\in\mathcal U$ let $C_P$ be the unique nondegenerate component
of $(Y\setminus A)\cup P$, and let $F_P$ be its closure in $Y$.
It is a candidate before taking its closure, by the second assertion
and relative closedness. If $P\setminus Q$ is finite for positive
$P,Q$, finite removal from $C_P$ gives $F_P\subseteq F_Q$ since
the remaining dense connected set lies in $C_Q$.

Take $P_n\in\mathcal U$ giving
$\bigcap_n F_{P_n}=\bigcap_{P\in\mathcal U} F_P$ by second countability.
There is **no** $B\in\mathcal U$ with all $B\setminus P_n$ finite.
Otherwise $F_B$ is the least closure, and $F_P=F_B$ for every
positive $P\subseteq B$. By relative closedness,
$$
C_P=F_B\setminus(A\setminus P)\qquad(P\subseteq B,\ P\in\mathcal U).
$$
Thus on the candidate $C_B$ with the restricted countable dispersion
set $A\cap C_B$, every positive restoration is connected in its
entirety, while every negative one is totally disconnected. This
contradicts the [separator diagonal](two-core-diagonal.md).
This is the [pseudointersection argument](../conjecture-5-impossibility-route.md#19-a-pseudointersection-controls-one-component-limit)
with that later obstruction applied. A P-point would supply just
such a $B$ for every sequence, proving the third assertion.

The distinction between a restoration containing a candidate and
being connected in its entirety is essential. The second assertion
of the claim only gives the former. Indeed the same argument inside
any subcandidate of $Y$ shows that its family of positive component
closures has no least member.

## Several indices

One can repeat the minimal-index argument on the remaining indices
whenever some nonempty subfamily of them has the intersection
property on a further subcandidate. Each step fixes another free
ultrafilter, and the conclusions already obtained persist on restriction
since every subcandidate has positive trace in each of them. Stop
after finitely many steps. In the resulting space $V$ let $J$ be
the fixed indices, with their restricted ultrafilters, and $R$ the
remaining indices.

If $R$ is nonempty, every subcandidate contains two subcandidates
with disjoint $D_R$-traces. Recursively keeping one and setting
the other aside gives countably many subcandidates with pairwise
disjoint traces on $D_R$. Their traces on each fixed index still
have infinite intersection for every finite subfamily.

There is also a formula for the countable dispersion sets of $V$.
For any countable $S\subseteq V$, the complement $V\setminus S$ is
large exactly when both of the following hold.

* $S\cap D_j$ is small for every $j\in J$.
* $V\setminus(S\cap D_R)$ is large.

Necessity follows from the ultrafilter traces and inclusion. For
sufficiency take a subcandidate in the second complement. Pass to
further subcandidates avoiding the finitely many small traces in
turn, then remove the countable part of $S$ outside $D$ by the
first maximality fact. Since there are no nondegenerate connected
subsets with dispersion points, failure of largeness is equivalent
to total disconnectedness. In particular if $R$ is empty a countable
set disperses $V$ exactly when it contains a positive trace on at
least one fixed index.

## A local version for a prescribed countable set

For the single-ultrafilter conclusion a weaker bound suffices. Suppose
$T$ is countable and every two subcandidates meet on $T$. Assume a
finite bound only on disjoint dispersion sets **contained in $T$**
on subcandidates. The maximum is positive. Indeed $X\setminus T$
cannot contain a subcandidate by the intersection hypothesis, so
it is not large and at most one puncture makes $T$ a dispersion set.

Take a maximizing family in a subcandidate and enlarge its first
member by any leftover points of $T$ in that subcandidate. Its union
now has the required intersection property by hypothesis. The
partition argument uses only sets contained in $T$, so the reduction
to one index, normalization and P-point obstruction apply unchanged.
The formula about arbitrary countable deletions outside the maximizing
family used the stronger global bound and is not needed here.

Thus if no subcandidate admits the indicated ultrafilter, **every**
countable set meeting all pairwise intersections of subcandidates
must supply arbitrarily many disjoint dispersion sets on subcandidates.
This statement does not guarantee that such a countable set exists.

This does not exclude a finite maximum with the indicated non-P-point
behaviour, or the possibility that subcandidates admit arbitrarily
large finite families of disjoint countable dispersion sets. It does
not resolve the two-core question.

This note was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver, who reviews it and is responsible for it.
