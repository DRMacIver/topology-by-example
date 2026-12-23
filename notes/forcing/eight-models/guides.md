# Choosing ultrafilters for pure decisions

Work in a model of CH with $U$ having the two
[properties of the initial construction](vertices.md). This will
be an intermediate model. We need ultrafilters with two kinds of
uniformity in parameters from $U$. Throughout, all tuples have finite
length, possibly zero. A *guide* will mean a choice of how to make
decisions without changing the prescribed part of a forcing condition.
For example at an ultrafilter tree the prescribed part is the stem.

## The filter problem

A request is a Borel family of elements of a Boolean algebra indexed by
a power of $U$. We want every instance in the filter, with an optional
Borel hypothesis on the parameters (use the unit when the hypothesis
fails). A countable list of families has the positive finite intersection
property if every finite choice of instances, allowing repetitions
with different parameters, has positive meet.

Here are the algebras used. For the purposes of this section a Borel
family is given by an actual presentation as follows.

* On a countable alphabet $I$ use subsets with Borel membership in the
  parameters. Positivity can mean nonempty, or positive modulo an ideal.
  We use the latter for [coding a subset of a $Q$-set](coding.md).
* For a normal Souslin tree $S$ use its Boolean completion. Present
  a family by subsets of one countable level with Borel membership.
  Every element has such a presentation individually, since a countable
  maximal antichain deciding it is bounded in height. Finitely or
  countably many presentations can be put on one level, by replacing
  nodes with all their descendants there. A positive meet has a node.
* For $k$ additional vertices use Borel sets of $U^k$, modulo sets
  containing no tuple of distinct entries outside some countable subset
  of $U$. One can restrict to a fixed positive Borel set. Use jointly
  Borel membership with the parameters. The small sets form a
  $\sigma$-ideal. This algebra is used at stages where it is ccc and
  the test of positivity of a Borel family is Borel in the parameters,
  as proved in [the argument with extra vertices](extensions.md).

In all cases the positivity test on a finite meet is Borel in all the
parameters. This is the only property of the presentations needed for
the next lemma.

## Borel choices

Suppose there are countably many previous requests with positive finite
intersections. For countably many further Borel families of finite
partitions one can choose a cell at each parameter, Borelly, preserving
positive finite intersections of the entire collection. In the
ultrafilter these choices will be the limits of the corresponding
finite-valued functions.

We prove a uniform version. Allow a further tuple $a$ of outer
parameters in all the data. Require the hypothesis and conclusion
separately for each $a$, with choices Borel jointly with $a$. Induct
on a common bound $m$ for the arities of the new partitions apart
from $a$. A countable list with no common bound follows by taking
successive extensions for $m=0,1,\ldots$. There is no bound on the
arities of the previous requests.

For $m=0$ decide the partitions in order. Choose the first cell
consistent with all previous requests. Some cell works, since otherwise
the union of finitely many finite obstructions would contradict the
positive finite intersection property. The test is Borel. Failure
means that some finite pattern of requests with some tuple of
parameters has zero meet with the cell. Project out the parameters
by the section property, and take a countable union over patterns.

For $m>0$ consider the countable collection of tests for positivity
of a finite meet of old requests and proposed cells of new partitions
in all possible variables, including $a$. Allow substitutions,
identifications of variables, complements, finite conjunctions and
inequalities. Obtain one infinite countable $D\subseteq U$ by the
section property for all positions of a distinguished variable in
these tests, allowing further finite exclusions.

First choose the cells for tuples made out of $D$ and the entries of
$a$. This uses the case $m=0$, with a countable list of patterns.
Equal presentations agree because different cells are disjoint.

For the inductive step use an auxiliary filter problem on the countable
alphabet $D$, with outer parameters $(a,y)$, where $y$ is outside $D$
and the entries of $a$. For every test above impose
$$
 \{d\in D:R(a,y,z)\ \Longrightarrow\ R(a,d,z)\}
$$
whenever $y$ differs from all entries of $z$. Include requirements
that $d$ avoid any finite tuple of other vertices different from $y$.
These requests are Borel and have nonempty finite intersections. In
fact $y$ itself meets the conjunction before restriction to $D$, so
use the choice of $D$. Use trivial requests at the excluded values of
the outer variables.

Now handle, successively for $1\le j\le m$, tuples containing $j$
distinct vertices outside $D$ and the entries of $a$. Let $y$ be
the lexicographically last of these vertices. Such a tuple is a
pattern in $a$, constants of $D$, $y$ and an increasing tuple $z$
of length $j-1$. For each $d$ the choice for the tuple obtained by
replacing every occurrence of $y$ by $d$ has already been made.
It gives a Borel finite-valued function of $a,y,z,d$, using harmless
defaults off the pattern. Apply the induction hypothesis on the
alphabet $D$ with outer parameters $(a,y)$ and arity $j-1$, to
all these functions. Use the resulting cells as the new choices.
Retain all the new requests on $D$ at the next step, so a single
$d$ can preserve finitely many choices made at different steps.

To verify consistency take a finite proposed meet in the original
problem. Let $y$ be the lexicographically last outside vertex used in
the newly chosen cells. Replace it throughout the test by one $d$ in
$D$, even in the old requests. The auxiliary requests allow $d$ to
avoid the other vertices of the test, preserve all incident choices,
and preserve the truth value of positivity, using both the test and
its complement. Vertices occurring only in the old requests can be
larger than $y$, which causes no problem. Repeat until only $D$ and
the entries of $a$ appear in the proposed cells. Then positivity holds
by the initial choices, with old requests still arbitrary. This proves
the lemma.

## A list that works for every parameter

Here is the second requirement. Use the alphabet and width convention
of [the initial construction](vertices.md), with $h(j)=\lfloor
m_j^\epsilon\rfloor$. Let $g_j(u,s)\in H_j$ be a Borel sequence of
finite-valued tests. The argument $s$ denotes a letter, a node at a
common level, or the additional vertices. First install the Borel
limits $v_j(u)$, one request per $j$, by the preceding lemma.
We can impose the following *single* request for a suitable common
list $L$ of width $h$ in the current universe,
$$
 \tag{1}
 \forall j\quad g_j(u,s)=v_j(u)\quad\text{or}\quad g_j(u,s)\in L_j.
$$
Thus (1) holds on a filter set for each $u$. Its use will be to
control a moving index $j$ even though an ultrafilter need not be
countably complete. The proof for the coding ideal takes more work
and is given [separately](coding.md).

Consider a finite pattern of previous requests and of instances of (1).
Write $Y$ for all the parameters concatenated. Take increasing integers
$c_q\to\infty$ so that the number of $q$ with $c_q\le j$ is eventually
at most $m_j^{\epsilon/8}$. Require all previous requests in the pattern
and the equalities $g_j=v_j$ for all proposed instances up to $j<c_q$.
This leaves a positive set for each $Y,q$.

For the countable alphabet with nonempty positivity choose its first
witness $s_q(Y)$, Borelly. In the tree case pass to a common countable
level and do the same. For each $j$ form the vector of all answers
$g_j(u,s_q(Y))$ at the proposed instances for the $q$ with $c_q\le j$.
Apply localization to this Borel vector with width $\lfloor
m_j^{\epsilon/4}\rfloor$ and take all the component projections.

In the case of additional vertices first take, by localization on
the *joint* tuple, a list $L^0$ of width $\lfloor m_j^{\epsilon/4}\rfloor$
covering the answers eventually at every tuple. For the positive set
at $Y,q$ take the least $N\ge c_q$ such that imposing membership in
$L^0_j$ for all instances for all $j\ge N$ still leaves a positive
set. This is possible by the $\sigma$-ideal property. Choose a vector
of answers on $[c_q,N)$ still leaving a positive set. All choices are
Borel by the positivity test. Use these answers in the vector at $j$,
padding when $j\ge N$, and localize as before.

Each pattern costs at most a constant times $m_j^{3\epsilon/8}$
entries eventually. Take $L$ to include $L^0$ when used and the
projections from an increasing initial segment of the countably
many patterns, increasing sufficiently slowly to respect $h$.
Initial lists can be empty. For any fixed pattern and parameters all
its recorded answers are covered for $j$ sufficiently large. Choose
$q$ with $c_q$ beyond that threshold. Our selected witness or positive
piece works for the whole pattern including (1).

Under CH enumerate all relevant Borel presentations and arrays in
$\omega_1$ steps. There are only continuum many, even with a countable
level specified. At each step the previous requests are countably many
families. Include the binary tests of arity zero for all elements, giving
an ultrafilter. At countable alphabets include all cofinite sets when
freeness is wanted. Other initial requests and interspersed extensions
are permitted whenever they preserve positive finite intersections and
use countably many Borel families per step. Keep an operator $\Phi$
which from the code of a test gives a code for its limit, and for an
array also gives the list of (1). The limits for coinciding tests at
any given parameters agree, by finite intersections. This remains true
for tests of different arities, repeated arguments and substitutions.

## Trees with an ultrafilter at every stem

On a countably infinite alphabet $I$ use a free ultrafilter $D_t$
at each finite word $t$. A condition in $L$ is a tree with stem $t$
and sets of immediate successors belonging to $D_s$ at all nodes
$s$ extending $t$. Order by inclusion. A pure refinement keeps the
stem. Conditions of the same stem have a common pure refinement by
intersection. Every word is allowed as stem. One can always use the
full tree there.

A name for a finite value has a unique pure answer at every stem.
Give rank zero to stems of conditions in a deciding maximal antichain
and any longer stem through the corresponding tree. At such a stem
one can use the restriction of that tree. Close under the rule that
a stem receives a rank when a $D_s$-large set of children have earlier
ranks. A residual stem would generate a tree missing the antichain,
since an extension passing through an antichain member at or above
its stem has rank zero there. Assign the value at a ranked stem
by the ultrafilter limit of the earlier values at its children and
unite witnessing subtrees on a large set of children. Uniqueness
follows by intersection. In particular the child answers have limit
the parent answer, also at rank zero. The rank argument for reaching
the antichain works for **any** maximal antichain and still works if
the ultrafilters are extended in a larger universe. Every tree in the
larger order can descend the old ranks to reach a compatible member
of the antichain.

**Pure localization.** For a name for a word $f\in\prod H_j$ there
is, at each stem, a condition with that stem forcing $f(j)\in L_j$
at every $j$ for a list of the prescribed width $h$ from before the
step. Here it suffices that (1) hold at each fan for arrays without
parameters.

Indeed let $v_{s,j}$ be the pure answer at $s$. Apply (1) to the
immediate child answers, with width $\lfloor m_j^{\epsilon/4}\rfloor$,
giving lists $L_{s,j}$. Number the letters by natural numbers. After
the fixed stem require strictly increasing numbers. Choose $b(i)$
strictly increasing so that for $j\ge b(i)$ the number of possible
stems obtained using letters through $i$ is at most $m_j^{\epsilon/4}$.
At every stem $s$ prune the successors to satisfy (1) and the equality
of child and parent answers for all $j<b(i)$ where $i$ is the last
letter of $s$ beyond the fixed stem. These are finitely many additional
equalities at each $s$.

Along the generic branch the answers for each $j$ eventually stabilize
to $f(j)$ by the deciding antichain. They therefore equal it immediately
after the first edge with $b(i)>j$ for the *new* letter $i$. At this
edge the answer belongs to the parent's list or equals the parent's
answer. There are at most $m_j^{\epsilon/4}$ candidate parents
eventually, by the choice of $b$, counting also the starting stem.
Taking all these possibilities respects the width for large $j$.
Decide the remaining finitely many values by pure refinement.

For a tree or additional-vertex algebra one may prescribe a guide
which is an ultrafilter on that algebra. A condition at this guide
is any element of the ultrafilter. Pure decisions of finite tests
are immediate. For localization of a name $f$, present it by such an
array. In the tree case one countable level suffices. For the Borel
algebra use a Borel reading of the name, one countable antichain per
coordinate. Use (1) at smaller width and include the limit for each
$j$, deciding finitely many initial values separately. A discrete
choice of a single letter fixed by the guide also has both properties.

## Obtaining the small set

For a prescribed increasing function $f\in\omega^\omega$ in the current
model partition $\omega$ into successive blocks of lengths $n=1,2,\ldots$
and take $d(n)$ at least the largest $f$-value on block $n$. Use as
letters the pairs $(n,A)$ for $A$ a set of at most $n$ binary strings
of length $d(n)$. Include requests that $n$ tend to infinity and that
$$
 u\restriction d(n)\in A\qquad(u\in U).
$$
These have positive finite intersections, so can be included in every
fan. By pruning above the stem each given request holds eventually
on the generic branch. Keep the first letter and each subsequent
record high $n$. Use the strings on block $n$, truncated to the
prescribed lengths, filling unused positions arbitrarily.
Each $u$ meets infinitely many guesses.
Having such a guess at every speed is sufficient for strong measure
zero in Cantor space and hence for failure of Borel's conjecture.

Here is the distinction from [freely prescribed sparse predictions](../open-cell-obstructions.md#sparse-predictions-after-a-mathias-or-laver-step).
At the full tree a specified letter on any one block can be taken
as the first letter. But there is an infinite set of blocks on which
a single pure refinement takes **no** letters at all. In fact, push
each fan ultrafilter forward by $(n,A)\mapsto n$. These countably
many ultrafilters are free. Take an uncountable almost disjoint family
of infinite sets of block numbers, for instance the sets of codes
of initial segments of distinct infinite binary strings. Each filter
contains at most one of these sets. Pick one in none of the filters
and prune at every node to avoid it. The same pruning is possible
above the stem of **any** condition. Thus with empty predictions on
unused blocks the generic makes only finitely many nonempty predictions
on that set, even though each block is available separately in the full tree.
Also any fixed upper bound on $n$ leaves only finitely many letters,
all of which can be deleted at any one fan.

Every $L$ step adds a dominating real by pruning to have large enough
letter numbers at each height. If all fans use the *same* ultrafilter,
the range of the sequence of letters, identified with natural numbers,
is unsplit by every old subset of $\omega$, by pruning to the chosen
side of that subset. In the construction with a small splitting number
we shall need different ultrafilters at the different stems.


This note was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
