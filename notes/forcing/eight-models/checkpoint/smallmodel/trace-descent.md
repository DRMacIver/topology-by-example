# A possible route to the small-set model by projecting positive tests

This is an informal proof plan for PR #1776, checked against the 26 December
redesign notes. No new Lean claims are being counted. It concerns the branch
of the argument for `2 Q S`. It leaves the extra demands for the small
splitting number separate.

The Souslin tree obstruction in the Stage 3B addendum is genuine. Keep the
choice of a tree or a positive Borel cone from `extensions.md`. The proposed
change concerns the auxiliary orders. All powers of the vertex space enter
as **parameters of Borel tests**. At a positive cone step add its finite
block of variables only while analysing that individual iterand. Do the
limit argument on the original forcing. In particular the only chain
conditions on products with a pattern order are over disjoint intervals.

The central observation is that the second obstruction can be avoided by
projecting **positivity of one test at a time**, choosing one pattern per
index in the ground model, and applying the already available pattern
coverage theorem to these chosen patterns. There is no need to decide the
countable supports witnessing nonpositivity simultaneously for an
uncountable family.

## Setting and induction statements

Write $U$ for the fixed set of old vertices. All tuples in $U^m$ are
finite, with $m=0$ allowed. The parameters, subsets, codes, families and
cardinality assertions used inside a model are taken in that model.
A tuple fresh over $D$ has distinct entries and avoids $D$. A tuple of
parameters $x$ can have repetitions. Write $[x]$ for its set of entries.

A subset of $U^m$ is **positive** if it contains a fresh tuple over every
countable $D\subseteq U$. Otherwise it is thin. Write
$\mathsf{P}_y R(x,y)$ for positivity of the indicated section. At arity
zero, positivity is truth. The thin sets form a sigma ideal. For Borel sets
use the trace sigma algebra, with no change of the underlying $U$ upon
forcing. In addition to CH at proper stages, the induction keeps the following
statements in every prefix extension, in every finite arity.

1. `TraceCCC` holds. There is no uncountable family of pairwise disjoint
   positive Borel sets. Equivalently this holds for pairwise thin
   intersections, by subtracting the union of the countably many predecessors
   at each index of an $\omega_1$-sequence.
2. `Sections` holds. For each Borel $R(x,y)$ with $y$ one vertex, there
   is a countable $D$ such that every nonempty section has a witness
   in $D\cup [x]$.
3. **Uniform supports for thin sections.** For each such $R$ there is a
   countable $D$ such that
   $$
   R(x,y)\ \land\ y\notin D\cup[x]\quad\Longrightarrow\quad
   \mathsf{P}_y R(x,y).
   $$
   Equivalently all countable sections are contained in $D\cup[x]$.
   We need one $D$ for the whole family of sections.
4. Borel arrays of finite-valued tests on $U^m$ admit the prescribed
   eventual localization by a single old list. Both arbitrary $m$ and the
   comparison between a word and its pure projection are needed.

Fix a prepared world $W$ for the iteration $P_i$ with countably supported
coherent guide patterns. Write $T_i$ for its tail pattern forcing starting
at $i$, and $\pi_{i,j}$ for the pure truth map on Borel tests from
$P_j\times T_j$ to $P_i\times T_i$, the `rho` of `CaptureIteration`.
Unaugmented tests are included as cylinders. The following properties are
proved in the induction as well.

* The prefix orders are ccc. Each pure truth map is defined on all
  Boolean values, preserves finite Boolean operations and composes. On
  Borel tests of tuples the map gives a Borel test. Its projection through
  a fixed generic pattern can be read by an old Borel name for the prefix.
* If a Borel $P_j$-event $E(x)$ can be positive, then some pattern
  $u$ on $j$ forces $\pi_{0,j}E$ positive. Here $P_0$ is trivial.
  The pattern for one test may use a different support from the pattern
  for any other test.
* Keep the exact comparison of words along segments, as in the definition
  of `CaptureWords.Strong`. Its pure word depends on the fixed pattern.
  There is a common old list and, for each individual tuple, a matching
  condition with trivial prefix enforcing all the discrepancies for that
  tuple.

The second bullet is the main extra induction assertion. It is important
that pure truth need only preserve finite Boolean operations. Treating a
pure answer as commuting with countable joins would invalidate the proof.

## Fibre calculus

These facts are internal ZFC arguments about a fixed $U$.

* By `Sections`, projection of a Borel relation along one vertex is a
  countable disjunction of Borel substitutions. Iterate for a finite block.
  For $R(x,y)$ with $y$ one vertex, $\mathsf{P}_y R(x,y)$ is equivalent to
  the existence of a witness outside the uniform support and $[x]$.
  This is Borel by the projection result, applied to the restricted relation.
* Uniform support and Borel positivity hold for any finite block $y$.
  Suppose they hold for $y'$ and write $y=(y',v)$. Apply the unary
  result to $R(x,y',v)$ and the induction hypothesis to the Borel test
  $A(x,y')=\mathsf{P}_vR(x,y',v)$. A witness $(y',v)$ fresh over
  $[x]$ and the union of the two countable supports implies
  $\mathsf{P}_{y'} A(x,y')$. Conversely, that assertion gives a fresh
  $y'$ over any requested countable set followed by a $v$ fresh over
  that set and $[y']$. This proves the uniform assertion and identifies
  $\mathsf{P}_{(y',v)} R$ with $\mathsf{P}_{y'} A$, which is Borel.
  The empty block uses support $\varnothing$.
* In particular
  $$
  \mathsf{P}_{(x,y)} R
  \ \longleftrightarrow\ \mathsf{P}_x\mathsf{P}_y R
  \ \longleftrightarrow\ \mathsf{P}_y\mathsf{P}_x R .
  $$
  For the forward implication use a joint tuple fresh over the requested
  countable set and the support for the second block. For the reverse
  choose the two fresh tuples in succession.

For the initial $U$ the new unary assertion follows from
`CaptureTraces.represent` and `Construction.fresh`. Outside a countable
initial segment, for a tuple of distinct entries, membership in $R$ is
witnessed by a rectangle of tree bodies. Keep the first entries fixed.
A point of the last body can be chosen to avoid the initial segment, all
the fixed entries and any prescribed countable set. This proves the
assertion when $x$ has distinct entries off the initial segment. Otherwise
collapse two equal coordinates of $x$ or fix a coordinate to one of the
countably many early vertices. There are countably many substitutions,
each reducing the number of parameters by one. Apply induction to their
Borel pullbacks and add the resulting supports to the first one. When
there are no parameters the first argument suffices. No truth about tuples
containing early vertices is inferred from the rectangle formula by itself.

## A positive cone as one iterand

In a prefix extension write $C_k$ for the order of positive Borel subsets
of $U^k$ ordered by literal inclusion. We can work throughout below a fixed
positive Borel $B$. Compatibility is positive intersection. This is the
order of `CaptureStart/Positive`, or its restriction. The order is ccc by
`TraceCCC`. It has size at most $\aleph_1$ under CH. Write $[A]_B$ for
the Boolean value of the Borel set $B\cap A$ in its completion. Equality
is modulo thin symmetric difference on $B$, including when one side is
zero. The map preserves countable joins since any positive subset of a
countable union has positive intersection with one member. Every Boolean
value has a representative, by taking the union of a countable maximal
antichain below it.

### Reading a Borel name, and what its parameters mean

For a Borel name $E(x)$ on $U^m$ in this forcing there is a ground
jointly Borel $R(x,z)$ with $z\in U^k$ such that, for each old tuple $x$,
$$
\|E(x)\|=[R(x,-)]_B .
$$
One direct proof is `CaptureEvents.Named.induction`. Base cylinders
ignore $z$. For a mask by a forcing region intersect with the representative
of its Boolean value. Complement and countable join are pointwise
complement and countable union of representatives. For the countable
choice of joint representatives the predicate can be expressed in the
ground model by quantifying over $x$ and positive Borel conditions $A$,
requiring $A$ to force $E(x)$ iff $A\setminus R(x,-)$ is thin.
Congruence follows from equality of values. The ccc name theorem
`CaptureEvents.borel_name` supplies such names for tests in a given
extension. This argument never evaluates an old code at a newly adjoined
vertex of $U$. All finite tuples from the old set are old. There is no
assumption of a common actual $z$ satisfying the generic filter.

The following computation is the main preservation lemma, also valid
with any further fixed tuple of parameters.
$$
\|\mathsf{P}_x E(x)\|
   =[\{z:\mathsf{P}_x R(x,z)\}]_B .
$$
Write $D_+$ for the displayed Borel set. Below any positive
$A\subseteq B\cap D_+$, and given any countable old $D$, the joint test
$z\in A\land R(x,z)\land x\text{ fresh over }D$ is positive by the
fibre calculus. Thus there is a fresh $x$ with
$A\cap R(x,-)$ positive. Refine to this intersection. This works
below every subcondition and for every countable old $D$. Every new
countable subset of $U$ is covered by an old countable one by ccc.
For the converse let $A\subseteq B\setminus D_+$ be positive. Uniform
support for the block $x$ gives one old countable $D$ so that for
$x$ fresh over $D$, $z\in A$ and $R(x,z)$ imply that $z$ shares an
entry with $x$. For fixed $x$ this is a thin set of $z$. Thus $A$
forces no fresh witness over $D$, as required. For $k=0$ there are no
shared entries and the order has one element. For $m=0$ the displayed
formula reduces to the original reading.

### Preservation

* Uniform supports. Read $E(x,y)$ by $R(x,y,z)$ and take the old uniform
  support for the variable $y$ with parameters $(x,z)$. For fixed
  $x,y$ with $y$ fresh over that support and $[x]$, outside the thin set
  of $z$ sharing an entry with $y$ we have
  $R(x,y,z)\Rightarrow\mathsf{P}_{y'}R(x,y',z)$. The preceding
  computation gives the required implication of Boolean values. Each
  implication has value one, so the bounded universal assertion over
  old tuples has value one.
* Ordinary sections. Apply them to $R(x,y,z)$ with parameters $(x,z)$
  **after** requiring $y\notin[z]$. For each fixed $y$ this additional
  restriction changes the value by zero. If that restricted test holds,
  there is a witness in $D\cup[x]$ because the witnesses in $[z]$ were
  excluded. This gives the inclusion in a countable join for each
  fixed $x,y$. This argument also works when $x$ repeats.
* Chain condition on traces. A putative uncountable antichain in the
  extension can be disjointised by removing earlier sets. Take names,
  masked outside a condition forcing that statement, for an
  $\omega_1$-sequence of pairwise disjoint Borel tests, each positive
  somewhere. The joint readings, intersected with $B$ in the $z$
  variables, are jointly positive by the computation and fibre calculus.
  The intersection of two readings is jointly thin, since otherwise some
  $x$ would give a positive intersection in the $z$ variables. This
  contradicts old `TraceCCC` at arity $m+k$.
* Localization. Read each letter test of a Borel array on the joint
  tuple. Set default answers where these do not define finite partitions.
  For every fixed $x$ the set of bad $z$ is thin, including after a
  countable union over indices. Localize the resulting joint Borel word
  by one old list. The pointwise eventual assertion transfers to value
  one for each $x$ because the representation preserves countable
  Boolean operations. The eventual starting index may depend on the
  tuple and the generic.

### A single guide witnessing positivity at any arity

For every jointly positive $R(x,z)$ supported in $B$ choose one guide
whose pure answer to $R$ is positive as a test of $x$. For each $h\ge1$
take a countable support $D_h$ for the $z$-sections of
$$
B(z)\ \land\ \bigwedge_{a<h} R(x_a,z) .
$$
All the $x_a$ are free parameters here. By the fibre calculus there is a
$z_*$ fresh over $\bigcup_h D_h$ with $\mathsf{P}_x R(x,z_*)$.
For every $x$ with $R(x,z_*)$ and $[x]\cap[z_*]=\varnothing$ request
$[R(x,-)]_B$ in a single filter. Use the unit for every other $x$.
This is one Borel family of requests, with the finite tuple $z_*$ as a
constant. For a finite collection of $h$ active requests,
$z_*$ itself witnesses the displayed intersection off $D_h$ and all
the parameters, so the intersection is positive. The $x_a$ can overlap
or repeat entries and one another. The test of $x$ on which the requests
are active is positive, since deleting tuples meeting $[z_*]$ loses
only a thin set. Hence *any* guide extending these requests gives a
positive pure answer. At arity zero this asks that a particular positive
condition belong to a guide.

Use CH to enumerate every such $R$ at every finite arity by $\omega_1$
indices. Each index gets its own guide extending the corresponding
initial family. This suffices for **all** conditions to occur, by arity
zero. It also suffices for names in a preceding extension. In that
extension choose the presentation of the particular name, then an
index for it. Some prefix condition fixes that ordinal index and forces
the pure answer positive. The index need not have been known uniformly
before the prefix forcing. Order labels by their underlying conditions.
The union of the labelled conditions projects densely onto the cone,
with the same compatibility. For a fixed guide one can meet any two
conditions carrying it by intersection. Meet across different guides
uses any guide containing the positive intersection.

To complete the chosen guide use the Borel choice argument of `guides.md`.
A finite-meet positivity test is Borel by the fibre calculus, including
with all outer parameters. This is precisely what the finite-choice
construction needs, in addition to ordinary sections. Retain all
previous requests. For an array $g_n(x,z)$ first install its individual
Borel limits $v_n(x)$ by finite choices. The following detail matters
for the exact discrepancy assertion. Localize on the joint tuple by an
old list $L^0$ at a smaller width. Fix a finite pattern of old requests
and of proposed discrepancy requests, and a tuple $Y$ of all their
parameters. For integer $q$, impose the old requests and equality to the
new limits below $c_q$, where $c_q$ increases slowly in inverse scale as
in `guides.md`. The result is positive. Choose the least $N\ge c_q$ for
which also imposing membership in $L^0_n$ on all those new instances
for $n\ge N$ leaves a positive piece. Such an $N$ exists by closure of the thin ideal
under countable unions and pointwise eventual localization.
Choose the first possible finite vector of answers on $[c_q,N)$ retaining
positivity. Both choices are Borel in $Y$ by the positivity test.
Localize the vector of those answers over the $q$ with $c_q\le n$,
padding when $n\ge N$. With at most $m_n^{\epsilon/8}$ such $q$
eventually, a vector list of width $m_n^{\epsilon/4}$ costs at most
a pattern-dependent constant times $m_n^{3\epsilon/8}$ entries
eventually. Include $L^0$ and combine the countably many patterns at
increasing thresholds. For any fixed tuple and finite pattern choose
$q$ past the eventual threshold. The positive piece just constructed
now meets the whole discrepancy request
$$
\forall n\quad g_n(x,z)=v_n(x)\quad\text{or}\quad g_n(x,z)\in L_n
$$
on every proposed instance. Thus these requests can be retained through
the guide recursion. This proof uses finite intersections of filter
requests. It does not presume countable completeness of an ultrafilter.

## The other successor steps

For a requested Souslin tree $S$, use its forcing if
$S\times C_m$ is ccc for every finite $m$. This forcing adds no new
countable subsets of old sets (`CaptureBranch.Tall.fixed`). Consequently
all Borel tests on $U$ and their possible countable supports are old.
For trace ccc one also needs the product hypothesis, which says exactly
that $S$ forces the old positive order to stay ccc. A name which can
be positive is decided to be a particular positive old Borel set on
some condition. Any guide containing this condition has the required
positive pure answer simultaneously for the entire set. The usual
panel of tree guides covers all conditions and supplies the Borel and
discrepancy properties by passing to countable levels. In the other
case use a cone in the offending $C_m$ forcing that $S$ has an uncountable
antichain. Such a cone exists by the product criterion because $C_m$ is
ccc. Both choices destroy the requested Souslin tree. There is no
assumption that arbitrary ccc forcing preserves Souslin trees.

For the ultrafilter tree $L$ there are countably many stems. For each
stem $s$ and Borel test $E(x)$ let $F_s(x)$ be its Borel pure truth
test. If $p$ with stem $s$ forces $E(x)$ then $F_s(x)$ holds.
Conversely every positive pure decision at $s$ is compatible with
every condition of that stem. Use the countable union of the old
supports for the $F_s$ to preserve ordinary and uniform sections. In
detail, if $p$ forces a witness fresh over this union and the parameters,
its stem has a positive section. For every old countable set this gives
a fresh witness obtained by some refinement of $p$. Apply the same
argument to every stronger condition and use ccc to cover new countable
sets. For ordinary sections the replacement witness lies in the fixed
union or the parameters. For trace ccc, disjointise as before and
project at each stem. At each stem the Borel projections are disjoint,
so there are only countably many indices giving positive projections.
If all projections of a given test are thin, a countable union of
supports covers every possible witness. Thus every test which can be
positive has some stem with positive pure answer. The Borel projection
and discrepancy assertions here are the ultrafilter-tree arguments of
`CaptureRank` and `CaptureLists`. A filler using the trivial order is
immediate. Any discretionary multiple-choice filler needs to obey its
stated cardinality and localization hypotheses.

## From prefix tests to conditions of a limit

We use the following notation in $W$. For $p\in P_\delta$ write $g(p)$
for its guide, $p|j$ for its prefix and $g_j(p)$ for the restriction of
the guide to $[j,\delta)$. Write $s\sim t$ for agreement on overlapping
domains. Such patterns have a common extension. A pattern on $\delta$
has domain contained in $\delta$. A full suffix condition in $T_j$ may
also have coordinates at or above $\delta$.

### Transfer between the different worlds

Let $W_j$ denote the model of the preparation through $j$ from which the
prefix order comes, $W$ the longer preparation and $H_j$ a $T_j$-generic
over $W$. Then both $W$ and $W[H_j]$ are closed-forcing extensions of
$W_j$ in the sense of `CaptureWide.Prepared`. In particular
$W\subseteq W[H_j]$ has `FixedCounts` and $P_j$ from $W_j$ stays ccc
in $W[H_j]$. The last assertion uses `Safe.stays`, **not** preservation
of ccc by all forcing adding no reals. For $G_j$ generic for $P_j$
over $W[H_j]$, `ClosedOver.after` gives an accurate extension of
$W_j[G_j]$ to $W[H_j][G_j]$. Thus if trace ccc was proved in
$W_j[G_j]$, it holds in $W[H_j][G_j]$ by preservation of the old ccc
positive orders and equality of Borel families and thinness under
`FixedCounts`. Alternatively, if the induction was carried out in
$W[G_j]$, first move trace ccc down to $W_j[G_j]$ by `down_ccc` and
equality of the positive orders. Only the suffix disjoint from the
prefix is used here. Nothing asserts ccc of $P_j$ in $W[H_0]$.

The chain condition of $P_\delta$ itself follows first from
`CaptureWide.limit_ccc`. It has no trace ccc premise for the limit.
The preparation assumptions at $\delta$ concern the origin of its
stage data and are separate from preservation of trace ccc.

### Reading on a suffix cone

Let $E(x)$ be an old Borel $P_\delta$-name. Assume Borel projection
for the segment has been proved by the rank argument below. Set
$E_j=\pi_{j,\delta}E$, a Borel $P_j\times T_j$-name. For each
$T_j$-generic $H_j$ there are $t\in H_j$ and an old Borel $P_j$-name
$F$ with
$$
 \forall v\le t,\ \forall r\in P_j,\ \forall x\in U^m,\qquad
 (r,v)\Vdash E_j(x)\ \longleftrightarrow\ r\Vdash F(x).
 \tag{1}
$$
This is exactly `CaptureLocate.read_borel`. Its ingredients are
`portion_named`, `old_named` and `freeze`. In $W[H_j]$ the portion
of $E_j$ is Borel, the prefix is ccc and countable subsets of old
sets are old. Ccc gives a countable description by masks and Borel
operations, hence a representative in $W$. Equality of that one
portion to $F$ in regular open values can be frozen on one $t$ for
all parameters. The proof of `freeze` uses a first-order predicate
on conditions and `eventually_below`. It does not intersect uncountably
many dense open sets. Formula (1) is stronger than knowing the
interpretation just in one pair of mutually generic extensions.
`Reads.seen` applies it even for an arbitrary prefix generic and
a total matching pattern. `Reads.replace` allows cylinder substitution
in the witness relation at every smaller cut.

No elementary submodel is used. In particular there is no proposed
inference that a name belonging to $W$ must belong to a countable
submodel containing the *input* name. Such an inference would need
a separate argument about the pattern. The countable family used here
comes instead from `CaptureWide.coverage` in $W$.

Here are the two elementary consequences of (1) used repeatedly.

* If $g_j(p)\sim t$ and $p\Vdash E(x)$, then $p|j\Vdash F(x)$.
  Indeed combine $t$ with $g_j(p)$, and use $p$ itself as a pure
  witness at that suffix under the prefix $p|j$.
* If $g_j(p)\sim t$ and $r\le p|j$ forces $F(x)$, then there is
  $q\le p$ with $q|j\le r$ forcing $E(x)$. Take a product generic
  through $(r,t\cup g_j(p))$. Truth of $E_j(x)$ supplies a witness
  $a$ forcing $E(x)$ whose prefix belongs to the prefix generic
  and whose guide on $[j,\delta)$ agrees with the total suffix.
  A common strengthening of $r$ and $a|j$ exists in that prefix.
  Amalgamate $p,a$ over it by the equal-guide meet lemma. This
  produces an old condition. In this use of the truth map the
  existence of a direct witness follows from its open presentation,
  or from `happens_rho`. No complete distributivity of the map is needed.

In the first implication an event may be witnessed by a raw open
condition (`At`) instead of forcing. In the second one can refine once
more to a raw witness. This allows the arguments below to be stated
entirely in terms of ground tables.

### Ordinary and uniform sections at the limit

For an old Borel $P_\delta$-name $E(x,y)$ and $t$ as in (1), apply
the corresponding prefix assertion to $F(x,y)$. There is a single
old countable $D_t$ which works for the whole $P_j$-name. Indeed the
assertion of a countable support holds in each extension and is
monotone under enlarging the support. Ccc covers a name for one such
support by an old countable set. Equivalently select local supports
on a countable maximal antichain and take the union.

In the ordinary case, for each $p$ with $g_j(p)\sim t$ forcing $E(x,y)$,
the first implication gives $p|j\Vdash F(x,y)$. Below $p|j$ choose a
witness $y'\in D_t\cup[x]$ and an $r$ forcing $F(x,y')$. The second
implication gives $q\le p$ forcing $E(x,y')$. In the uniform case,
whenever $y\notin D_t\cup[x]$, for each old countable $A$ the same
reasoning gives $q\le p$ forcing $E(x,y')$ with $y'\notin A$.

For either conclusion use as the requirement in `coverage` precisely
the existence of $D_t$ with this property for $p,q$ at the limit.
This is a first-order property in $W$, using the original truth table,
agreement of patterns, and countable subsets of $U$. The intermediate
name $F$ and semantic quantifiers over generics do not occur in it.
The theorem supplies countably many $(j,t)$ meeting the requirement
and covering every old pattern on $\delta$ by agreement. Take in $W$
the countable union of their chosen supports. Every $p$ now has the
replacement property for this union, and so does every stronger
condition using its own matching pair. Density gives the required
statement in every extension. In the uniform case use ccc of $P_\delta$
to cover new countable sets. There is no need for the countable cuts
to be cofinal in $\delta$.

## Projecting one positive test

Here is a purely first-order version of the new induction assertion.
For $u$ a pattern on $\delta$, let $Q_E(u)$ mean
$$
 \begin{split}
 &\text{for every pattern }v\supseteq u\text{ on }\delta
   \text{ and every countable }D\subseteq U,\\
 &\qquad \exists x\text{ fresh over }D,\ \exists p\in P_\delta,\qquad
    p\Vdash E(x)\quad\land\quad g(p)\sim v .
 \end{split} \tag{2}
$$
All variables in (2) are in $W$. It says $u$ forces positivity of
$\pi_{0,\delta}E$. In one direction a witness in (2) allows the pattern
to be extended to include its guide, giving a direct witness in the
pure truth map. $T_0$ adds no countable subsets of $U$. In the other
direction take any $T_0$-generic through $v$ and a direct witness to
the projected test at a fresh tuple. Suffix coordinates outside
$\delta$ play no role, since such a witness depends on the pattern
only below $\delta$.

We prove the following strengthening.
If the set of tuples satisfying $E$ **somewhere** in $P_\delta$ is
positive, some $u$ satisfies (2). This hypothesis is equivalent to
positivity in some extension by the ccc lemma
`CaptureRank.thin_of_not_thick` together with `local_cover`. In
particular if a name is forced thin everywhere, there is a single old
countable set meeting all its possible distinct witnesses. The latter
conclusion also follows immediately by covering a name for a countable
support.

At zero use the empty pattern. At a successor $j+1$ work in a
$P_j$-extension where the corresponding one-step name can be positive.
The successor arguments give a guide index $a$ with positive Borel
pure answer. Fix that old ordinal by strengthening in $P_j$.
The one-step projected test with guide $a$ is read by a Borel
$P_j$-name $F$ positive somewhere. For a one-step interval the
augmented projection of a cylinder ignores the further tail, so (1)
holds with the pattern consisting just of $(j,a)$. This can also
be seen directly from the single-step presentation with mixing.
Apply induction at $j$ to get $u'$ with $Q_F(u')$.

For a nonzero limit suppose there is no cut $j<\delta$ and reading
$(t,F)$ as in (1) with $F$ positive somewhere. For every generic
suffix get a reading. Its possible witnesses are all covered by a
single old countable $D_t$ by the preceding ccc lemma. Therefore the
following first-order requirement is met in every such suffix.
There is a countable $D_t\subseteq U$ such that for all
$p\in P_\delta$ with $g_j(p)\sim t$, every distinct tuple $x$ with
$p\Vdash E(x)$ meets $D_t$. This follows from the first implication
of (1). Apply `coverage` and take the countable union of the corresponding
$D_t$ in $W$. It covers all possible distinct witnesses to $E$,
a contradiction. Thus at some proper cut there is a reading $(t,F)$
positive somewhere. Apply induction at $j$ to get $u'$ with $Q_F(u')$.

For both successor and limit set
$u=u'\cup(t|[j,\delta))$. This is a valid pattern by finite
amalgamation on disjoint domains. Given $v\supseteq u$ and countable
$D$, use $Q_F(u')$ at $v|j$ to choose a fresh $x$ and $r\in P_j$
forcing $F(x)$ with $g(r)\sim v|j$. Take a $T_0$-generic
total pattern $s$ through $v\cup t$. By (1) and `Reads.support`, $r$
supports $E_j(x)$ along $s$. Apply `Mixing.realize` to get an
actual $p\in P_\delta$ with $p|j=r$, matching $s$ on $[j,\delta)$
and forcing $E(x)$. Its guide agrees with $v$ throughout $\delta$.
Equivalently, `Reads.replace` and `Mixing.witness_compose` give the
same pure witness. A prefix merely compatible with $r$ would be
insufficient, since a strengthening can change guides. This exact
prefix assertion is the reason to use the mixing lemma here.

## Chain condition on traces at every limit

Suppose a condition of $P_\delta$ forces an uncountable antichain of
positive Borel tests on $U^m$. Ccc of $P_\delta$ preserves $\omega_1$.
Choose the names in $W$, disjointise in order type $\omega_1$, and
mask outside that condition by the empty test. We obtain one old
sequence $(E_\alpha:\alpha<\omega_1)$ of Borel names pairwise disjoint
in every extension, each positive somewhere. The choice can use
the ground family from `CaptureEvents.family`, which is closed under
masks, complements and internal countable unions. Choose in $W$ one
$u_\alpha$ satisfying (2) for each $\alpha$. This is an ordinary
internal choice using the definable property (2).

Fix any cut $j<\delta$ and pass to $W[H_j]$ by the **disjoint** suffix.
There $P_j$ is ccc and its extensions satisfy trace ccc by the transfer
argument above. Take the $H_j$-portions of the projections
$\pi_{j,\delta}E_\alpha$. These are an internal sequence in $W[H_j]$.
They are Borel in every $P_j$-extension and pairwise disjoint there, by
the Borel projection theorem and preservation of finite meets. Apply
`CaptureRank.possible_disjoint` to get $\beta<\omega_1$ such that for
each $\alpha\ge\beta$ there exists a countable $D_\alpha$ meeting
every possible distinct witness to this portion at the prefix.
Only $\beta$ is to be used as a simultaneous countable bound.

Claim that in $W[H_j]$,
$$
 u_\alpha|[j,\delta)\subseteq \bigcup H_j\quad\Longrightarrow\quad
 \alpha<\beta .
 \tag{3}
$$
Otherwise fix **one** such $\alpha\ge\beta$ and its support $D_\alpha$,
which belongs to $W$ by `FixedCounts`. Put
$w=u_\alpha|[j,\delta)$. Then $w\in H_j$, by density of deciding
compatibility. Given any suffix $v\le w$, apply (2) to
$u_\alpha\cup(v|[j,\delta))$ and $D_\alpha$. This gives a fresh
$x$ and a $p\in P_\delta$ forcing $E_\alpha(x)$ with
$g_j(p)\sim v$. Extend $v$ to include $g_j(p)$. Thus the suffixes
containing $g_j(p)$ for some such $x,p$ are dense below $w$,
by a definition using only old parameters. Pick one of them in
$H_j$. The prefix $p|j$ is a possible witness in the portion used
above, contradicting $D_\alpha$. No forcing into the overlapping
part of the pattern is needed.

Apply `eventually_below` to the first-order statement
$$
 \forall\alpha<\omega_1,\quad
 u_\alpha|[j,\delta)\subseteq v\ \Longrightarrow\ \alpha<\beta .
$$
It holds for every $v\in H_j$ by (3). Hence some $t\in H_j$ makes it
hold for every $v\le t$. Taking the union with any compatible suffix of
$u_\alpha$ gives
$$
 \forall\alpha<\omega_1,\qquad
 u_\alpha\sim t\quad\Longrightarrow\quad\alpha<\beta .
 \tag{4}
$$
This is the same last step as `CaptureWide.project_bound`. The
requirement that such a $\beta$ exists in (4) is first-order in $W$.
By `coverage` take a countable family of pairs $(j,t)$ satisfying it
and covering every pattern on $\delta$ by agreement. The supremum of
their countably many chosen $\beta$ is countable in $W$. It bounds
every $\alpha<\omega_1$ by applying (4) to $u_\alpha$, a contradiction.

This use of `coverage` involves only one countable ordinal per selected
cut. No sequence of the $D_\alpha$ is put in $W$ and no suffix
condition decides them jointly. The argument works for cofinality
$\omega_1$ as well as for cofinality $\omega$.

## Where Borel projection and localization enter

These are further informal dependencies of the argument. They are
needed before deducing trace ccc at a limit. The important point is
that no step needs trace ccc at the limit being proved.

### The countable rank bound at a fixed suffix

Obtain `Sound` at the wide parameter from `Safe` at all prefixes,
including $\delta$ itself, after proving ordinary ccc. Fix $i<\delta$.
By `CaptureLocate.of_plain` it suffices to project Borel names ignoring
the trailing factor. Use `Named.induction` with simultaneous target
all $i<\delta$. Constants, masks, complements and equivalence use
`CapturePure/Rules`, `Answers.rho_opposite` and the inclusion of
regions as masks. The remaining operation is a countable union
$E=\bigcup_b E^b$ with the pure projections of all the $E^b$ known
Borel at every cut. Write $i=i_0\le i_1\le\cdots<\delta$ for cuts
covering a common countable support of the $E^b$, which exists by
`CaptureProjection.bounded` and `common_support`. The cuts need only
cover that support. They can eventually be constant.

For a vector of Borel augmented events $A_n$ at these cuts, consider
the operator
$$
 \mathcal F(A)_n=\bigcup_b\pi_{i_n,\delta}E^b\ \cup\
                    \pi_{i_n,i_{n+1}}A_{n+1}.
$$
Starting with $A^0_n=\varnothing$ set
$A^\alpha_n=\bigcup_{\xi<\alpha}\mathcal F(A^\xi)_n$ using literal
unions of open representatives. The construction through $\omega_1$
is in $W$. Every countable stage is Borel by the induction hypotheses
at proper segments. At each cut the Borel increments
$\mathcal F(A^\alpha)_n\setminus A^\alpha_n$ are disjoint in every
product extension by `CaptureProjection.Regular.disjoint`.

Fix a $T_i$-generic total pattern $s$ and let $H_n$ be its tail
at $i_n$. In $W[H_n]$, at the single cut $n$, take the portions of
the increments. Apply `CaptureRank.possible_disjoint` as in the trace
ccc proof, using only the chain conditions for $P_{i_n}$ and its
trace orders after the **disjoint** suffix. Do this also after any
substitution of variables and constants. For a fixed substitution
there is a countable bound on stages after which all possible
increments on this substitution are thin. The same statement about
the same table holds in $W[s]$. Finite substitutions are old by
`CaptureProjection.old_map`. The tuple sets are absolute, and a
support witnessing thinness transfers by `thin_down` to $W$, then
by `thin_up` to $W[s]$. No assumption about preservation of ccc in
$W[s]$ is involved.

In $W[s]$ let $R(\alpha,x)$ say that at some $n$ the portion of
the $\alpha$-increment is possible at $x$. This is an internal
predicate on old tables and $s$. For each substitution take a
countable supremum over $n$ and use countable closure of the thin
ideal to obtain a stage where $R$ on that substitution is thin.
The bounds can be selected internally by the first-order property
of eventual thinness. It remains to check persistence and then apply
`CaptureRank.stop`. Persistence means that if there is no change at
$x$ in any position at some stage $\alpha$, there is none later.

For this check, at a given $n$ two old augmented events with the
same regular open value for their portions at $x$ give the same
supported truth at $x$ along $s$, for **all** old prefix conditions.
Indeed `read_borel` for each event and `Reads.support` replace them by
two old $P_{i_n}$-names. Equivalence for the portions is equivalence
of the old names in $W[H_n]$, hence already in $W$, since forcing
of an open table is a bounded density assertion on the old poset.
The same holds if the equality is tested in $W[s]$. Thus the projected
back terms at the preceding cut agree at $x$, by the direct witness
description. For union stages `Seen.direct` identifies supported
truth in a prefix generic with an actual open witness with tail
contained in $s$. A witness to a literal union belongs to one of its
members. Consequently at that fixed parameter the iteration is
monotone and a simultaneous fixed point at one ordinal stays fixed
by induction on later ordinals. This does not assert that pure
projection commutes with countable joins.

By `stop` obtain one countable stage $\alpha$ working for all $x,n$
at this $s$. The ordinal is old. The family $A^\alpha$ as a family of
augmented events is in $W$, even though the choice of $\alpha$ may
depend on $s$. The equality needed is at this $s$ only.

Every approximant implies the actual projection of $E$ by induction,
monotonicity and composition. Conversely, for fixed $x$ take the
thread of failures of $A^\alpha_n$ at $x$. At $s$ the fixed point
equations force each failure to imply the pure projection of the
next failure, by complement preservation. This is precisely
`Thread.Propagates`, which asks for implication in `Seen` at the
specified pattern for every prefix generic. It is weaker than
implication of the two augmented events globally. By
`Mixing.follow` an initial failure can be extended to a matching
condition whose every extension follows the failures. If $E(x)$
held in one of those extensions some $E^b(x)$ would hold. By
`CaptureProjection.later`, coherence and the common support of the
$E^b$, at a later cut one would have a matching witness to that
member, contradicting that cut's failure. Hence initial failure is
incompatible with pure truth of $E(x)$, proving equality. This is
the fixed-pattern version of `CaptureBorel/Invariant` and
`CaptureBorel/Failure`, with `Mixing.follow` in place of the
specialization for fans. The first approximant is Borel at each
fixed pattern and prefix extension, so `Borel.of_happens` yields the
Borel projection theorem.

### Lists and changes of answers

The relevant segment property has the quantifiers of
`CaptureWords.Strong`, with `wide = true`. For a fixed $s$ in an
extension with the same countable subsets, every Borel word projects
to an old Borel prefix word by reading the countably many letter
tests and using the fixed-count assumption for the resulting
sequence. Finite Boolean operations give finite partitions. One
old list, independent of the tuple, covers discrepancies at every
index on a matching condition chosen separately for each tuple and
with trivial prefix. This is stronger than merely localizing at
arity zero.

At a successor use the guide's discrepancy assertion for the
jointly Borel array in the prefix extension. For $L$ use the
corresponding fan lemma. Turn the prefix list into an old list
using prefix localization at a smaller budget on a finite coding
of its entries, making room in advance. Finitely many exceptional
indices can be settled by pure decisions with the same guide, using
mixing when the exceptional initial length depends on the prefix
generic. Two segments compose by taking the union of two lists at
smaller budgets, see `CaptureWords/Link` and `Join`.

At a limit read the projected words at countably many cuts covering
the support of all the letter tests, at the fixed $s$. Changes on
each consecutive pair of cuts satisfy the exact assertion by
induction. Merge countably many lists with increasing thresholds.
Settle the finitely many omitted answers on each segment by pure
decision, using the fact that comparisons are with the *projected*
answers. For each tuple choose the countably many segment conditions
and unite them. These choices can be made in the fixed-count
extension by bounded predicates on old tables and $s$, so the
sequence of old conditions is old. Their guide union is a valid
pattern since it is old, countable and contained in the generic
trace. Equivalently use a single condition of the pattern generic
covering their old countable union of supports. This is **not**
an assertion of countable closure of the pattern forcing.
`CaptureProjection.later` puts every true letter test at a later
cut, hence outside the merged list the letter propagates back to
the initial answer. This is the reasoning in
`CaptureWords/Consecutive` and `Limit`. The existing files use
`Plan false` and their fan-specialized hypotheses must be replaced
by `Sound`, `Mixing` and the corresponding wide reading theorems.

To deduce a common eventual list globally at a limit, fix a
$T_j$-generic suffix. Read the prefix word and use the old common
list there. Add the segment discrepancy list, with both budgets
chosen smaller. For each $p$ matching that suffix and each tuple,
the condition enforcing the discrepancies has trivial prefix,
so is compatible with $p$ by equal-guide amalgamation. Therefore
some extension of $p$ forces eventual membership for that tuple.
Strengthen again to fix the eventual threshold. Express this as a
first-order property of $p$ and the old list using the letter tables.
By `eventually_below` one $t$ in that suffix suffices for all $p$
with $g_j(p)\sim t$, exactly as in (4). Apply `coverage` to this
requirement and merge the countably many lists with smaller budgets
and increasing thresholds. Every $p$ has a strengthening witnessing
the eventual property for any fixed tuple. This gives the global
assertion, without a ccc assumption on $T_0$.

## Reusable operations and priority

1. Keep `Forcing/Boolean` as the complete Boolean algebra interface.
   A guide's pure map is a **finite** Boolean homomorphism on
   augmented values. Its concrete witness and realization laws are
   `Iter.at_rho`, `Iter.supported_rho` and `Mixing.realize`.
   `Mixing.answers_from` and `Mixing.rho_compose` are already
   polymorphic in the width. An abstract API should expose the exact
   prefix in realization, and distinguish ordinary names from names
   with a trailing pattern. No extra initial poset is needed here.
2. For the limit proof the existing `CaptureLocate.read_borel`,
   `Reads.support`, `CaptureWide.coverage`,
   `CaptureRank.thin_of_not_thick` and `possible_disjoint` cover the
   main dependencies. The useful additions are a lemma descending
   countable bounds on a family of **arbitrary patterns** as in (3)
   and (4), and a lemma transporting a countable cover of possible
   instances through a reading. Both can be independent of the
   particular Borel algebra. The new statement (2) can be checked
   with no syntax for elementary models or for arbitrary trees.
3. For the Borel projection rank, isolate agreement of supported
   predicates at a single tuple from equality of portions, then use
   the old recursion and `CaptureRank.stop`. For global words expose
   the fixed-pattern reading for a countable family and the
   exact discrepancy composition independent of any type of step.
4. For cones, a single algebra of Borel relations on concatenated
   finite tuples with pullback, section, positivity and countable
   union suffices. A general ccc reading lemma for a sigma homomorphism
   onto regular open values gives joint reading by
   `Named.induction`. The main new construction is generalizing
   the guide choice lemma to presentations for which positivity of
   every family of finite meets is Borel. Its two clients here are
   countable levels and Borel cones. Avoid realizing cone conditions
   as old vertices. At all arities, including zero, one additional
   initial family gives preservation of positivity. The discrepancy
   list then needs the positive-piece argument above.
5. The stage calendar, preserving the hypotheses in the shorter
   preparations, and the final assembly of the model remain separate.
   This plan gives no proof that forcing with $C_k$ is harmless for
   the sign-balancing property in `6 Q S`. Those statements have
   to be formulated relative to the correct inner models and checked
   separately. The present argument aims to eliminate the extra
   vertex tower for `2 Q S` only.

This note was written by Codex (OpenAI's AI model) working under the
direction of David R. MacIver.

This note was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
