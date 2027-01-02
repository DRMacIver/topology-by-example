# A bisequential locally compact Scott dcpo which is not sober

**Theorem (ZFC).** There is a dcpo $X$ of cardinality $\mathfrak c$ with the following properties in
its Scott topology.

* $X$ is locally compact and bisequential. In particular it is strongly Fréchet–Urysohn and sequential.
* A single sequence converges to every point of $X$. The whole space is irreducible and has no generic point.
* There are decreasing dense opens $G_n$ with empty intersection. No directed subset of $X$ meets
  them all. Yet one can choose $y_n\in G_n$ with $y_n\to x$ simultaneously for all $x$.
* The height opens form a countable $\pi$-base. The tails of the sequence are nonempty compact
  saturated sets with empty intersection.
* For every $b$, some $x\le b$ has $\uparrow x\cap\downarrow b$ non-$G_\delta$ in $\downarrow b$. In
  fact this happens for every $x\le b$ of strictly lower height.

Local compactness here means that every open neighbourhood contains a compact neighbourhood of the
point. We can take the compact neighbourhoods saturated. Bisequentiality means that whenever an
ultrafilter converges to $x$, it contains a countable family generating a filter which still
converges to $x$.

The starting point is
[the rational-height version of Zhengmao He’s construction](https://github.com/DRMacIver/topology-by-example/blob/f4bc7004a73b4a7dda8bbe3db968698a3c24354c/content/spaces/he-dcpo/index.md).
It has two useful features. A well-ordered rank controls directed sets. A rational height gives a
sequence escaping to infinity that converges to every point, so the proof of nonsobriety will be
short. The work is in getting the Scott topology and compact neighbourhoods while retaining good
sequential properties.

## The change that makes sequences possible

Represent a point by a set of tokens, ordered by reverse inclusion. A neighbourhood will impose a
lower bound on height and forbid finitely many tokens. A rank comes with countably many tests. **One
token records the outcome of one test. The rank counts for the order bound only when the entire
packet of tokens is present.**

Why split the tests? In a limit of arrays of finite sets, any one test is decided by a single finite
entry. The assertion that *all* tests succeed can become true in the limit even when it fails at
every stage. Think of a single failed test moving to coordinate $n$. Keeping that whole assertion as
an indivisible topological coordinate would lose the countable approximation argument. We let full
packets appear in the limit. We will need one further precaution with the ranks on a compact level
in §6.

## 1. Markers for ranks

Here is the combinatorics from He’s construction, included to make the set-theoretic assumptions
explicit. Put $Y_k=\{0,\ldots,2^{k+1}-1\}$ and $B(v,k)=2^{\lfloor vk\rfloor}$. A mask
$(M_k\subseteq Y_k)_k$ catches a word $w\in\prod_k Y_k$ if $w_k\in M_k$ for all sufficiently large
$k$.

Call a set of words small if, for each positive integer $m$, it can be caught by a countable family
of masks of sizes at most $B(1/m,k)$ in coordinate $k$. This is a $\sigma$-ideal containing
singletons. The whole product is too large. Already at $m=1$, given a countable list of masks,
allocate disjoint infinite sets of coordinates to them and on each allocated coordinate choose a
letter outside the corresponding mask.

Let $\kappa$ be the least size of a family of small sets with non-small union. Thus
$\aleph_0<\kappa\le\mathfrak c$. Index such a family by $\alpha<\kappa$ and let $H_\alpha$ be its
union through index $\alpha$. These initial unions are small. Every countable set of indices has a
strict bound in $\kappa$, since a countable cofinal family of initial unions would cover the whole
union.

Choose $\delta=1/m$ witnessing failure of smallness of the union. Set $\epsilon=\delta/4$. For each
$\alpha$ choose masks $\Gamma_\alpha(j,k)$ indexed by $j\in\mathbb N$, with
$$
 |\Gamma_\alpha(j,k)|\le B(\epsilon,k),
$$
together catching $H_\alpha$. We will use one consequence.

**Rank bound.** If $g(j,k)\subseteq Y_k$ has size at most $B(\delta,k)$ for each $j$ and all
sufficiently large $k$ depending on $j$, then the indices satisfying
$$
 \Gamma_\alpha(j,k)\subseteq g(j,k)\quad\text{for every }j,k
$$
are bounded strictly below $\kappa$.

Indeed, replace the finitely many oversized entries in each mask by empty sets. The resulting masks
catch $H_\alpha$ for every such index. If the indices were cofinal these masks would catch the whole
union.

Use the rank set $R=\kappa\times_{\mathrm{lex}}\mathfrak c$, taking both cardinals as initial
ordinals. Each tail has room for continuum many distinct ranks, even if $\kappa<\mathfrak c$. Fix an
injection $r:R\to\mathbb R$, with no order requirement.

For the main example $a=(\alpha,\xi)$ can simply use $\Gamma_\alpha$. For the later finite-tree
example we include two extra tests. Choose surjections $\chi_k:R\to Y_k$. Use
$\Gamma_a(0,k)=\Gamma_a(1,k)=\{\chi_k(a)\}$ and $\Gamma_a(j+2,k)=\Gamma_\alpha(j,k)$. The size bound
still holds. The rank bound follows by ignoring the first two tests and bounding the first
coordinates.

## 2. Profiles

A **cell** $c=(q,l)$ has rational height $q$ and index $l\in\mathbb N$. A **token** is a tuple
$(c,a,j,k)$ with $a\in R$ and $j,k\in\mathbb N$. A **profile** $E$ is a set of tokens. Write
$$
 P(c,a)=\{(c,a,j,k):j,k\in\mathbb N\}
$$
for the packet at that cell and rank. Call $a$ a full rank of $E$ if $P(c,a)\subseteq E$ for some cell $c$.

Use exponents
$$
  2\epsilon<p(s)<u(s)<\delta,\qquad u(t)<p(s)\text{ for }s<t,
  \qquad s,t\in\mathbb Q .
$$
These exist by embedding the countable order obtained by doubling the reversed rationals into a real
interval. Put
$$
 w_{cjk}=\max\{k,\lceil 2/\epsilon\rceil+e(c,j)\}
$$
with $e$ an injection into $\mathbb N$. Bounded weights give only finitely many triples. At fixed
$c,j$ the weights eventually equal $k$.

The row of $E$ at $c$ is **admissible at exponent $v$** if there are two lower sets $L,H$ of reals
and an array $g(j,k)\subseteq Y_k$ of sizes $\le B(v,w_{cjk})$ such that
$$
 (c,a,j,k)\in E\quad\Longleftrightarrow\quad
 r(a)\in L,\quad -r(a)\in H,\quad \Gamma_a(j,k)\subseteq g(j,k).
 \tag{1}
$$
The two cuts simply restrict the real name to an interval. Allow the empty interval, singletons and
all possibilities at endpoints. A single packet is admissible at any of the exponents in use, by
taking a singleton interval and that rank’s markers. Empty rows are admissible too.

A profile is **wide at $s$** if its rows are admissible at $u(s)$. It is **strict at $s$** if it is
supported at heights strictly above $s$ and its rows are admissible at $p(s)$. A strict profile is
wide. A profile wide at $t>s$ and supported at heights at least $t$ is strict at $s$.

Every wide profile has a strict bound on its full ranks. Apply §1 to each cell and bound the
countably many resulting bounds. There is no such requirement on the ranks of individual tokens.
There are at most $\mathfrak c$ wide profiles over all heights, and at most $\mathfrak c$ sequences
of them. Indeed each real cut is specified by at most one endpoint and an inclusion decision, and
all remaining data are countable families of finite sets.

## 3. Selecting a sequence and covering its tails

Given an ultrafilter $\mathcal F$ on an index set and profiles $E_i$, define the membership limit
$$
 E=\{z:\{i:z\in E_i\}\in\mathcal F\}.
$$

**Lemma.** If all $E_i$ are strict at $s$, so is $E$. For any $D_n\in\mathcal F$ we can choose
$i_n\in D_n$ and decreasing profiles $A_n$ wide at $s$, supported strictly above $s$, with
$$
 E\cup\bigcup_{m\ge n}E_{i_m}\subseteq A_n,\qquad
 \bigcap_n A_n=E.
 \tag{2}
$$

*Proof.* Choose witnesses to (1) for every row. The membership limit of each family of lower sets is
a lower set. At each $c,j,k$ there are only finitely many possible entries of $g$, so exactly one
value occurs on a large set. Use it as the limit entry. For a fixed token the three conditions in
(1) commute with the ultrafilter limit. This proves strictness.

For each limiting cut $C$, choose a countable coinitial subset of $\mathbb R\setminus C$. This is
possible by rational approximation, including the least element when one exists. For each sample
point require that the corresponding cut omit it. Each requirement holds on a large set. There are
countably many requirements across the cells. At stage $n$ impose the first $n$. Thus each real
outside a limiting cut eventually stays out of the chosen cuts, by downward closure.

We can afford some disagreement with the limit entry at $c,j,k$. With $w=w_{cjk}$ put
$$
 N=B(u(s)-p(s),w)-1 .
$$
At stage $n$ also require agreement with the limit for every entry with $N\le n$. There are only
finitely many such entries. Pick $i_n\in D_n$ satisfying all requirements for this stage.

Define the cuts for $A_n$ by taking each limit cut together with the union of the selected cuts from
stage $n$ onwards. Do the same for each mask entry. Leave all rows of height at most $s$ empty. In
any given entry only the first $N$ stages can disagree. Hence the union has size at most
$$
 (N+1) B(p(s),w)\le B(u(s),w)
$$
by the floor inequality. The enlarged cuts decrease to their limit cuts and each enlarged entry
eventually equals its limit entry. Applying (1) proves (2). The enlarged rows can contain tokens
assembled from different stages. Exactness of the intersection is what matters. $\square$

## 4. The ordered set and its directed suprema

A point $x$ has a profile $T_x$. Use the order
$$
                  x\le y\quad\Longleftrightarrow\quad T_y\subseteq T_x .
$$
The height $h(x)$ is the minimum height in $T_x$. The rank $\rho(x)$ is its greatest full rank. The
following rules ensure that both are attained and $T_x$ is wide at $h(x)$. Equal profiles give the
same point.

**Labels.** For every profile $E$ strict at $s$ and rank $a$ strictly above its full ranks, take the point
$$
             T_x=P((s,0),a)\cup E.
$$
Its height is $s$ and rank $a$. We call $E$ its strict part.

**Blocks.** Fix once and for all a distinct binary sequence for each sequence $\mathbf E=(E_n)$ of
wide profiles, as permitted by §2. Let $d_{\mathbf E}(i)>0$ code the length-$i$ prefix, including
its length. These indices are distinct as $i$ varies. Two different sequences of profiles have only
finitely many indices in common.

Given an already constructed point $z$, use all decreasing sequences $(E_n)$ with the following properties.

1. $E_n$ has minimum height $t_n$, is wide at $t_n$, and $t_n$ increases weakly with supremum $h(z)$.
2. $\bigcap_n E_n=T_z$.
3. For $m\ge n$, every token in $E_n$ at height $t_m$ has cell index zero.

For every rank $b$ strictly above all full ranks of $E_0$, adjoin the points
$$
 T_{c_n}=E_n\cup\bigcup_{i\ge n}P((t_i,d_{\mathbf E}(i)),b).
 \tag{3}
$$
Condition 3 gives a fresh cell for each added packet. Thus $T_{c_n}$ is wide at $t_n$ and has
greatest full rank $b$. The points increase and the intersection of their profiles is exactly $T_z$.
In particular they have supremum $z$.

Take the least set closed under these rules. One can start with all labels, repeat the block rule at
each finite stage and take the union, since each application needs only one previously constructed
endpoint. The cardinality is at most $\mathfrak c$ by the count of profiles, and at least
$\mathfrak c$ from the labels with empty strict part.

**Directed completeness.** For every nonempty directed $D$ we claim that a point $x$ exists with
$$
           T_x=\bigcap_{y\in D}T_y,\qquad h(x)=\sup_{y\in D}h(y).
 \tag{4}
$$
It will automatically be the supremum. Height is monotone and rank antitone. Choose $y_0\in D$ of
least rank $a$. The tail of $D$ above $y_0$ is cofinal and directed, with all ranks $a$. We work on
this tail.

If $y_0$ is a label, its sole full packet of rank $a$ has cell $(h(y_0),0)$. Each member of the tail
must still have a full packet of rank $a$. Hence all are labels with that same cell and rank. Their
strict parts have strict intersection, since this intersection is the membership limit along any
ultrafilter containing all directed tails. Indeed a missing token stays missing on a tail. The
intersection is contained in the strict part of $y_0$, so all its full ranks are still below $a$.
The label with this intersection as strict part and the original packet proves (4).

If $y_0$ belongs to a block, its full packets of rank $a$ use only positive indices. Every point of
the tail belongs to a block of rank $a$, and all of its infinitely many rank-$a$ indices occur in
$y_0$. By the prefix coding its sequence $\mathbf E$ agrees with that for $y_0$. The heights $t_n$
are determined by $\mathbf E$, so (3) is the same chain. A bounded set of positions has a last one.
Unbounded positions have the block endpoint as supremum. Either way (4) holds.

## 5. Computing the Scott topology

We show that the sets
$$
 W(s,F)=\{y:h(y)>s,\ T_y\cap F=\varnothing\}
 \qquad(s\in\mathbb Q,\ F\text{ a finite set of tokens})
 \tag{5}
$$
form a base. By (4) the height test and each individual omission test are Scott open. The converse
requires two applications of the block rule.

Let $U$ be Scott open and $z\in U$.

**First chain, varying height.** For some $s<h(z)$, every label of height $s$ with strict part
contained in $T_z$ belongs to $U$. Otherwise choose $s_n$ strictly increasing to $h(z)$, and at each
$s_n$ such a label $y_n\notin U$, of rank $a_n$. Put
$$
 E_n=T_z\cup\bigcup_{i\ge n}P((s_i,0),a_i).
$$
The new packets are at distinct heights below the support of $T_z$. These profiles are wide at
$s_n$, meet all three block conditions, and have intersection $T_z$. The block points $c_n$ satisfy
$c_n\le y_n$ because $T_{y_n}\subseteq E_n$. Some $c_n$ belongs to $U$ since their supremum is $z$,
a contradiction.

**Second chain, constant height.** Fix this $s$. If there were no $W(s,F)$ containing $z$ and
contained in $U$, choose for every finite $F$ disjoint from $T_z$ a point
$y_F\in W(s,F)\setminus U$. Take an ultrafilter on these finite sets containing every inclusion
tail. The $T_{y_F}$ are strict at $s$, and their membership limit $E$ is contained in $T_z$ since
any token outside $T_z$ can be forbidden. By §3 it is strict at $s$.

Choose a label $x$ with profile $P((s,0),a)\cup E$. The first chain gives $x\in U$. Apply (2) to the
family $T_{y_F}$, obtaining indices $F_n$ and profiles $A_n$. Use
$$
                 E_n=P((s,0),a)\cup A_n .
$$
Each $E_n$ is wide at $s$ with its only height-$s$ packet at index zero. These profiles decrease to
$T_x$. The resulting block points satisfy $c_n\le y_{F_n}$, and have supremum $x\in U$. This again
contradicts upperness and Scott openness. This proves (5).

## 6. Compact neighbourhoods

At each rational $t$ choose for each strict profile $E$ at $t$ a label $\lambda_t(E)$ having strict
part $E$, so that distinct profiles give distinct ranks. Use a first coordinate above all first
coordinates of full ranks of $E$, and a second coordinate coding $E$. This is the reason for
allowing copies of ranks.

For finite $F$ let
$$
 K(t,F)=\{\lambda_t(E): E\text{ strict at }t,\ E\cap F=\varnothing\}.
$$
This set is compact. Take an ultrafilter on it. If the rank is constant on a large set, the filter
is principal. Otherwise, each individual token at height $t$ is absent on a large set, since its
rank singles out at most one of our labels. The strict parts have a membership limit $E$ strict at
$t$ and missing $F$. The filter converges to $\lambda_t(E)$ by (5). Indeed the heights stay at $t$
and every token outside $T_{\lambda_t(E)}$ is absent on a large set.

Here a limit of strict parts could have gained new full packets. The ability to choose the rank of
the limit label afresh is essential to this argument.

Given $z\in W(s,F)$, choose $s<t<h(z)$ avoiding all heights occurring in $F$. Then
$$
 z\in W(t,F)\ \subseteq\ \uparrow K(t,F)\ \subseteq\ W(s,F).
$$
For the first inclusion of sets use $\lambda_t(T_y)\le y$ for each $y\in W(t,F)$. For the second use
the choice of $t$ and upperness. Saturation preserves compactness, so we have compact saturated
neighbourhoods as asserted.

## 7. Sequences

For the Fréchet–Urysohn assertion alone take $x\in\overline D$ and an ultrafilter converging to $x$
containing $D$. Choose $s_n$ strictly increasing to $h(x)$. Restrict to points of height $>s_0$,
whose profiles are strict at $s_0$. The membership limit is a subset of $T_x$, by (5). Require
$y_n\in D$ and $h(y_n)>s_n$ in (2). For any token outside $T_x$ the decreasing cover eventually
omits it. Hence $y_n\to x$.

For **bisequentiality**, let an ultrafilter on $X$ converge to $x$ and represent each point’s
profile by its cuts and masks. Use the following countably many large sets.

* Require each of the height inequalities $h(y)>s$ for rational $s<h(x)$.
* At each entry require equality to its limiting mask entry.
* For the two cuts in every cell, require omission of each of the sample points from the proof of §3.

Every token outside $T_x$ is absent from the membership limit. By (1) it fails a mask test or a cut
test there. In the first case one mask requirement forces its absence. In the second case one cut
requirement suffices, using a sample below or equal to the real tested. Thus every neighbourhood of
$x$ contains a finite intersection of the listed sets by (5).

For decreasing $D_n$ with $x\in\bigcap_n\overline{D_n}$, take an ultrafilter containing all
neighbourhoods of $x$ and all $D_n$. Choose $y_n\in D_n$ meeting the first $n$ requirements. This
gives strong Fréchet–Urysohn selection.

## 8. Nonsobriety and the obstruction to increasing choices

Let $y_n$ be any label of height $n+1$ with empty strict part. Every $W(s,F)$ contains all
sufficiently late $y_n$, since all its forbidden tokens have bounded height. Thus $y_n$ tends to
every point at once. Any two nonempty opens meet. The whole space is closed irreducible and has no
generic point, since a generic point would be greatest and heights are unbounded.

The opens $G_n=\{x:h(x)>n\}$ are dense, $y_n\in G_n$, and $\bigcap_n G_n=\varnothing$. Each directed
set has heights bounded by the height of its supremum. Thus **no directed set meets all $G_n$**. In
particular this space is not Baire and the increasing choice theorem of
[PR 3098](https://github.com/DRMacIver/topology-by-example/pull/3098) fails under the proposed
weakening.

Every nonempty open contains some $G_n$, since a finite list of forbidden tokens has bounded
heights. Thus these very opens form a countable $\pi$-base. The $y_n$ are maximal. A point above
$y_n$ has to retain a full packet, and there is only one packet in $T_{y_n}$, so the two profiles
coincide. Each tail of $(y_n)$ is saturated and is compact since it contains a limit of the
sequence. The tails decrease to the empty set. This directly defeats even countable
well-filteredness.

There is a local obstruction as well. Given $x\le b$ with $h(x)<h(b)$, take any countable list of
neighbourhoods of $x$. Refine these to basic $W(s_i,F_i)$ at $x$. Choose $a$ higher than $\rho(x)$
and all the ranks mentioned in the finite sets $F_i$. Make the label
$$
             T_y=P((h(x),0),a)\cup T_b.
$$
This is legal since $T_b$ is strict at $h(x)$ and $T_b\subseteq T_x$. Then $y\le b$, and $y$ passes
every test, yet $x\not\le y$ by rank. There are such $x$ below every $b$, by adjoining a label below
$b$. The same proof with empty strict part shows that no principal upper set is $G_\delta$ in $X$.

This explains why §7 cannot supply the countable neighbourhoods used to retain an order comparison
in the compact intersections in #3098. Its countable family depends on the ultrafilter and its
members need only belong to that filter. A fixed list of neighbourhoods at the target always admits
an unwanted point, even with the bound $b$ fixed.

---

The construction adapts the marker argument and the two uses of chains in the project’s version of
He’s space. See the [module guide and attribution](../README.md) for sources and Lean verification.

This note was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
