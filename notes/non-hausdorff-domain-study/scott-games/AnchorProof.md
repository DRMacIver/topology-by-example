# Which steps of PR 3098 fail?

Assume there is a Luzin set, for example under CH. The [sparse packet example](Construction.md)
already rules out the increasing choice theorem under this hypothesis. This note separates the
earlier steps in the
[proof of PR 3098](https://github.com/DRMacIver/topology-by-example/blob/f4bc7004a73b4a7dda8bbe3db968698a3c24354c/monographs/wip/non-hausdorff-domain-theory/chapters/05a_scott_choices.tex).
All the spaces below are locally compact Scott W dcpos. In fact the
[equivalence theorem](Equivalence.md) gives all these examples from any failure of universal
sobriety. The Lean proofs use the PR’s definitions.

* **Compatible strong anchors can fail.** This happens for a singleton compact set, even when the
  surrounding open set is the whole space.
* **Preparation can fail.** There is an actual strong anchor with a legitimate request, and no
  refinement prepares it.
* **Finite trees can fail.** A valid two-node tree admits no refinement. No request or precision at
  the root is needed. There is a fresh child available at every viable piece.
* **Passing to the next open can fail separately.** In another space there are families admitting
  every neighbourhood refinement, starting at a singleton parent. Every mark at the next index lies
  above the parent point. No point of any infinite run's compact intersection lies above it.

[Ordinary strong anchors](Cantor.md) exist with any countable list of persistent open conditions in
ZFC. And under $\mathrm{MA}(\aleph_1)$, the [countable character theorem](Proof.md) recovers all
these steps without change.

### Conventions

Use $x\le y$ for $x\in\overline{\{y\}}$. A window is an open set $W=\bigcup_n L_n$ with compact
levels $L_n\subseteq\operatorname{int}L_{n+1}$. A piece is a compact set $P$ with a bound $b\in W$
such that $P\subseteq\downarrow b$ and $W\cap\downarrow b\subseteq\uparrow P$. A refinement has the
same window, a relatively closed subset of $P$ as carrier and a weakly smaller bound. In particular
one may restrict to $\downarrow w$ for $w\in W$ below $b$, taking $w$ as new bound.

An anchor is a member of $P$ each of whose neighbourhoods contains a refinement. The anchors form a
refinement. A set persists if it meets every refinement. Write $H_K(d)=\uparrow(K\cap\downarrow d)$.
For a preceding window $V=\bigcup_n M_n$, an anchor $a$ is strong if for every $d\le a$ in $M_n$,
every neighbourhood of $a$ contains a refinement in which $H_{M_{n+1}}(d)$ persists.

## 1. Prescribing the trace of an upper set

Use the packet variant $X$ in [Construction](Construction.md). Write $b$ for a label at height 1
with empty strict part. In a cell $c$, call a finite set of tokens **possible** if it is contained
in a row fitting $p(t)$ for some $t>0$.

Every single token is possible, using a single packet. Some finite set is impossible. Otherwise
choose a witnessing row for each finite set and take a membership limit along an ultrafilter
containing all inclusion tails. Each row fits $p(0)$, so the limit does too. It contains every
packet in that cell, contradicting the rank bound.

**Forcing finite demands.** Suppose $h(x)>0$. At finitely many distinct cells of positive height
where $T_x$ is empty, prescribe one possible pattern each. There is a $w\le x$ of positive height
whose profile contains them. Choose a positive rational $s$ below $h(x)$, the cell heights and the
finitely many witness heights $t$. Take the label at $s$ with strict part $T_x$ enlarged by the
witnessing rows in the empty cells.

**Two copies.** Let the eligible profiles $E$ be strict at 0, contain $T_b$, and have every finite
pattern in each row possible. These conditions are preserved by membership limits. In particular a
finite positive pattern in the limit occurs on a large set. Every $T_x$ with $0<h(x)$ and $x\le b$
is eligible.

Fix rational $q_n\downarrow0$ strictly decreasing and positive. At $c_n=(q_n,0)$ take a minimally
impossible pattern $A_n\cup\{z_n\}$, where $A_n$ is possible and $z_n\notin A_n$.

**A certificate need not be unique.** Each eligible $E$ is supplied with one of the following certificates.

* A cutoff $k\in\mathbb N$ certifies $z_m\notin E$ for all $m\ge k$.
* An occurrence $j\in\mathbb N$ certifies $q_j<1$ and $z_j\in E$.

These options can overlap. Every eligible profile has at least one certificate. If there is no
occurrence with $q_j<1$, the sequence $q_n\downarrow0$ gives a cutoff. **At fixed certificate the
requirement is closed under membership limits.**

Call an eligible $E$ with a certificate and an ordinal $\alpha<\omega_1$ strictly above all first
rank coordinates in $E$ a datum $v$. Such an ordinal exists by countability. For **every** $v$ take
two height-zero labels $p_v^+,p_v^-$ of strict part $E$ and ranks
$(\alpha,0,\operatorname{code}(\text{certificate},\pm))$, using an injective natural number code.
Comparable labels have the same height-zero packet, hence the same certificate and sign.

Let $P=\{p_v^+\}$. For any test $D$ on the certificate, choose the positive copy where $D$ holds and
the negative one elsewhere, giving a set $Q_D$. Comparability gives
$$
                      P\cap\uparrow Q_D=\{p_v^+:D(v)\}.
$$
All these $Q_D$, including $P$, are compact. Form the membership limit of the strict parts along an
ultrafilter. If the label rank is fixed on a large set, the same ordinal and certificate still work
and the sign agrees with the test. Otherwise every height-zero token disappears. Certify the limit
afresh and use the sign the test prescribes. The label is a topological limit as in
[Construction, section 6](Construction.md). In this second case **every** choice of certificate
gives a limit. We use this freedom below.

## 2. A persistent request without a strong anchor

Test for a certified cutoff at most $N$, or for any certified cutoff. Write $Q_{C_N}$ and $Q_C$ for
the resulting compact sets, with traces
$$
 C_N=\{p_v^+:v\text{ records a cutoff } k\le N\},\qquad C=\bigcup_N C_N .
$$
An occurrence certificate excludes a label from $C$ even if the profile also admits a cutoff.

Form $Y$ by adjoining minimal points $d,e_N$ below exactly the old points above $Q_C,Q_{C_N}$,
respectively. The adjoining operation preserves all the required properties. Thus $\uparrow d$ has
trace $C$ on $P$, and $\uparrow e_N$ has trace $C_N$.

Use the old open $W=\{h>0\}$ as window. Exhaust it by the saturated compact levels at $q_n$ from the
packet example. Such a level lies between $\{h>q_n\}$ and $\{h\ge q_n\}$. The set $P$ is a piece
with bound $b$, since $p_v^+\le x$ for any certificate on $T_x$ for $x\in W\cap\downarrow b$. For
the preceding window $V$ take the old points of height $>-(1+q_0)$ and all new points. Use the
saturated compact levels at $q_n-(1+q_0)$, adding $d,e_0,\ldots,e_n$ at level $n$. Every old point
used to define a new point has height 0, so each level lies in the interior of the next.

**Persistence.** Take a refinement $R$ with bound $x$. Choose $N$ with $q_n<h(x)$ for all $n\ge N$.
Given $i\in\mathbb N$ and rank $\gamma$, force $A_N,\ldots,A_i$ in a positive-height predecessor of
$x$. Lower its height a little further, using its entire profile as strict part of a label of rank
$>\gamma$. The resulting $w\in W$ still carries all the demands. Choose a member of $R$ below $w$.
Its rank is $>\gamma$ and its strict part contains the specified tokens.

Take an ultrafilter extending the tails on $\mathbb N\times R_{\rm rk}$, where $R_{\rm rk}$ is the
rank set. The limit of the strict parts is eligible and contains all $A_n$ for $n\ge N$. It omits
$z_n$ for $n\ge N$ by impossibility of $A_n\cup\{z_n\}$. The ranks escape every bound. We may
therefore use the positive limit label with cutoff $N$, whatever certificates occurred along the
way. This limit belongs to $R$ because $R$ is relatively closed in $P$. It belongs to $C_N$, proving
persistence of $H_{\{d\}}(d)=\uparrow d$.

**Failure.** For each fixed $N$, every refinement can be refined off $C_N$. Force $z_n$ at one
sufficiently late $n\ge N$ and restrict to $\downarrow w$. Every remaining label contains $z_n$. If
an anchor lies in $C_N$, it is above $e_N\in M_N$. The required $H_{M_{N+1}}(e_N)=\uparrow e_N$
persists in no refinement. Hence no strong anchor belongs to $H_Y(d)=\uparrow d$.

## 3. How the adjoining operation works

Given any family of compact sets $Q_i$ in a locally compact Scott dcpo $X$, add mutually
incomparable minimal points $d_i$ with
$$
                 d_i\le x\quad\Longleftrightarrow\quad x\in\uparrow Q_i\qquad(x\in X).
$$
A directed set meeting $X$ has cofinal old part and has its old supremum. A directed set made
entirely of new points is a singleton. Consequently an open set has open old part and must contain
$Q_i$ whenever it contains $d_i$. These conditions suffice. The old space is an open subspace with
its original topology.

For local compactness at $d_i$, take a compact neighbourhood of $Q_i$ inside the given old open part
and adjoin $d_i$. Such a neighbourhood exists by a finite cover using local compactness. Old points
retain their compact neighbourhoods.

**Preserving the W property.** Assume we can win the game around each $Q_i$ in the old space, as in
[Construction, §7](Construction.md). Play that strategy, adding $d_i$ to the moves. A reply equal to
$d_i$ can be fed back as a fixed member of $Q_i$. All other replies are old. This wins because every
open neighbourhood of $d_i$ contains $Q_i$ in its old part. If $Q_i$ is empty the singleton is open.
At old points play inside the old open subspace. The same works for any compact target there for
which the old game is won. A finite union of winnable targets is winnable by playing the union of
the moves and assigning each reply to one component that permitted it. Among finitely many
components each is either played finitely often or eventually succeeds.

We use two elementary variants. When a defining $Q_i$ is open, $\{d_i\}\cup Q_i$ is a least open
neighbourhood of $d_i$, so is compact and wins the game. One can also add a greatest point $\top$.
Its singleton is Scott open since every old directed set still has an old supremum. Every old open
extends by adding $\top$. Enlarge the old compact neighbourhoods and moves this way, ignoring
replies equal to $\top$, which already belong to every neighbourhood.

## 4. An actual strong mark that cannot be prepared

The preparation corollary starts with a strong anchor $a$ and $d'\le a$ in the preceding window. It
asks for a refinement all of whose refinements have a strong mark compatible with $d'$. We will
defeat even preparation in the whole space.

The same example will serve for the finite-tree lemma. For that purpose we want **nothing above $a$
of old height greater than 1**. This is where the two extra colour tests are used. For preparation
alone one can omit all the high-cell conditions below.

In every cell $c$ of height $>1$ there is a possible finite pattern $B_c$ which prevents an eligible
profile from containing any full packet in that cell. Choose $k$ so both $w_{c,0,k}$ and $w_{c,1,k}$
equal $k$. Put
$$
                         m=\max_{t>0} B(p(t),k).
$$
The maximum is attained, since these are integers at most $2^k$. Choose disjoint $m$-element subsets
$F,G$ of $Y_k$. At coordinate $(0,k)$ require one token of each colour in $F$, and at $(1,k)$ one of
each colour in $G$. Use the exceptional representatives for $\chi_k$. These tokens make no word
demands. The entries $F,G$ witness possibility at a height attaining the maximum. Any
positive-height witness containing these tokens has both entries filled to capacity. A full packet
would require the same colour in both entries. Already adding its two colour tokens would give an
impossible finite pattern.

Let $L$ be the subset of $P$ satisfying all the following closed demands.

* Include $A_n$ whenever $q_n<1$.
* Include $B_c$ at every cell of height $>1$.

All the prescribed cells are empty in $T_b$. Every finite list of the demands can be forced below
$b$, so $L$ is nonempty and compact. It lies in $C$, because every possible occurrence certificate
is ruled out by the corresponding $A_n$. No member of $L$ lies below an old point of height greater
than 1, since that point has a full packet at its own height.

Adjoin $a$ below $L$ by the operation just described above. Then adjoin $d'$ below $\{a,d\}$. Put
both into every level of $V$. All of $L$ and $d$ are covered there already. The enlarged piece
$P^*=P\cup\{a\}$ still has window $W$ and bound $b$.

## 5. Failure of preparation

**The added point $a$ is an anchor.** Every open neighbourhood $U$ of $a$ contains $L$. The compact
set $P\setminus U$ contains no point meeting all the defining demands of $L$, so finitely many
demands already exclude it. Force these together below $b$, obtaining $w\in W$. Then
$P^*\cap\downarrow w$ is a refinement inside $U$, as required.

**This anchor is strong.** On $P$ the upper set of $d'$ has trace $C$ because $L\subseteq C$. This
upper set persists on $P^*$. Any refinement either contains $a$, or is an ordinary refinement of $P$
after identifying the old open subspace. In the latter case apply the persistence argument. The only
points below $a$ are $a$ and $d'$. The point $d'$ belongs to every level of $V$, so its persistent
upper set suffices for both requests in the strong-anchor condition.

**Every refinement can lose $a$.** For any refinement and any $N$, force $z_n$ at a sufficiently
late $n\ge N$ with $q_n<1$ and restrict to the resulting bound $w$. No element of $L$ lies below
$w$, since it would contain both $A_n$ and $z_n$. Thus $a$ is absent from this refinement. As
before, every remaining label is outside $C_N$.

**In any refinement, the only possible strong mark above $d'$ is $a$.** Any other such mark would
lie in some $C_N$. The point $e_N$ is still minimal and lies in level $N$. The previous paragraph
shows that its upper set persists in no refinement. Thus the mark would fail the condition at $N$.

Together these observations defeat preparation. The initial mark $a$ is strong and the request
$d'\le a$ is legitimate. Whatever refinement is proposed, there is a further refinement omitting
$a$. It has no strong mark compatible with $d'$, since $d'$ is minimal.

## 6. A valid two-node tree without a refinement

In the PR a piece with window $W$ and bound $b$ is viable if $H_W(x)$ is essential for each $x\in W$
below $b$. Essential means outside a fixed maximal family of upper sets closed under finite unions
and each having dense complement. Containing a nonempty open is sufficient.

**Why the piece is viable.** Each old $x$ of positive height shares a predecessor of positive height
with every sufficiently high $y$. To see this, take $0<s<t<h(x)$. For $h(y)>t$, both profiles are
strict at $t$. At all but finitely many entries of the entire array we have
$$
                       2B(p(t),w)\le B(u(t),w).
$$
This follows from $u(t)>p(t)$ and finiteness at bounded weights. Choose $h(y)$ above the cell
heights of all exceptional entries. Where a row of $y$ is empty use the row of $x$. At every other
cell take the union of the witnessing masks. The resulting profile is wide at $t$, supported
strictly above $t$, and contains both profiles. Use it as the strict part of a label at $s$.

It follows that $H_W(x)$ contains a high open tail. For the parent use the singleton piece $\{d'\}$
with bound $d'$ and window $V$. It is viable too. Every $w\in W$ below $b$ is above $d$, since $Q_C$
contains a copy with strict part $T_w$, which lies below $w$. Thus $d'\le d\le w$. Applying the
common-predecessor argument to $b$ shows that $\uparrow d'$ contains a high tail.

Take $G_0=G_1$ to be the whole enlarged space and $G_i=\{x\in X:h(x)>1\}$ for $i\ge2$, using only
old points. This open is dense. Every new point has an old successor, and the old high sequence
tends to every old point.

**The tree.** Start with the singleton parent marked $d'$, strong by minimality. Give it the one
child $P^*$ marked $a$. The edge is legal since $d'\le a$. Fresh children are available at every
viable piece by viability and the unrequested strong-anchor lemma.

In any refinement the parent bound is still $d'$. A refined copy of its child must be marked above
$d'$, hence at $a$. That copy must itself have a child with mark in $G_2$ above its bound, hence
above $a$. This is impossible by the construction of $L$. Neither precision nor retention of the old
child was used. The argument also rules out refining the one-node tree $P^*$ with the explicit
request $d'$.

## 7. A family with all neighbourhood refinements

Here is a separate failure at the last step, even when the families in use have the full supply of
finite refinements. Return to $Y$, before adjoining $a,d'$. Add a new minimal point $u$ below all of
the original packet space $X$, incomparable with $d,e_N$. This uses the open-set variant of the
adjoining operation. Then add an isolated greatest point $\top$.

Use the preceding window $V_0=\uparrow u\cup\uparrow d$, taking this whole compact open at every
level. It consists of $u,d$, all of $X$, and $\top$. Use $W_1=W\cup\{\top\}$ as current window,
adding $\top$ to each level. Old pieces refining $P$ still work. Every refinement of $P$ in the new
space projects to an old refinement, since its bound is below $b$ and its carrier is relatively
closed in $P$.

Take all $G_i$ equal to the whole space. All pieces are viable, since every nonempty upper set
contains the open singleton $\{\top\}$.

**Every anchor of every refinement of $P$ is now strong for $V_0$.** Every point of $V_0$ is above
$u$ or $d$. The upper set of $u$ covers the whole piece, and that of $d$ persists by section 2.
Either gives persistence for the corresponding request in every neighbourhood refinement. In
particular every refinement admits a strong mark above $d$. Just apply persistence to its refinement
of anchors.

Define finite trees $T_n$ inductively. Each has the singleton piece $\{\top\}$, with bound and mark
$\top$ and window $\{\top\}$. The children of $T_n$ are $T_0,\ldots,T_{n-1}$. The singleton mark is
strong for any preceding window, since every request lies below it. Thus all these trees are valid.
By induction $T_{n+1}$ refines $T_n$ at every precision, keeping all its children and adding or
reusing a refined copy of each.

## 8. Where the order is lost

Use the following family at index 1. A member has root piece $R$ refining $P$, a strong mark
$y\ge d$ in $R$, and the list of children $T_0,\ldots,T_{n-1}$ for some $n$. Require
$$
                              R\cap C_n=\varnothing .
$$
Use marks that are anchors in the old piece, which remain anchors after the additions. The family is
nonempty by avoidance of $C_0$ and the preceding argument for choosing a mark.

**Every neighbourhood refinement is available.** Given any neighbourhood of $y$, first refine into
it, then refine off $C_{n+1}$ by forcing a single late token. Mark the result above $d$ again.
Replace the child list by $T_0,\ldots,T_n$. This keeps each old child and supplies a refinement of
each one. It satisfies every neighbourhood demand on the descendants, since they are singletons.

This family can actually be passed down by parents. At index 0 take the singleton piece $\{d\}$ with
bound and mark $d$ and window $V_0$, and any finite list of children from the family just described.
It is valid by minimality of $d$. Retain that list, add a refinement of each member, and add a fresh
member. Thus every such parent can be refined and the point of its root intersection is necessarily
$d$.

**Every infinite run loses the comparison.** The depth of a finite tree strictly increases under
refinement. A leaf must acquire a child, and a deepest old branch has a refined copy with a longer
branch. In our family the depth is $n$, counting edges. Along any successive refinements the indices
$n$ therefore tend to infinity. The nested compact pieces have a nonempty intersection. Every point
of the intersection avoids each $C_N$, since the $C_n$ increase. Hence no such point lies above $d$,
even though every mark does.

## 9. Keeping the whole game history does not help

Fix a starting member of the family at index 1. At turn $n$, allow the player to inspect the
**entire history of states**, including all the preceding compact sets. They can give a
neighbourhood $D_n$ of $d$ and prescribe a neighbourhood at every current mark. There is a legal
advance in the family with the whole next carrier $K_n$ inside $D_n$. Indeed, intersect the interior
of each prescription with $\operatorname{int}D_n$. This still works at the root, whose mark lies
above $d$, and at descendants, whose marks are $\top$. Apply §8 and recurse.

Now take *any* winning point strategy at $d$ and *any* rule for selecting replies from the just
completed carrier, using as much of the earlier history as desired. The player can reconstruct these
earlier replies at every stage. Use the strategy's move as $D_n$. The selected points converge to
$d$. We have simultaneously
$$
  K_n\subseteq D_n,\qquad K_n\cap\uparrow d\ne\varnothing,\qquad
  \varnothing\ne\bigcap_n K_n,\qquad
  \left(\bigcap_n K_n\right)\cap\uparrow d=\varnothing .
$$
The first two conditions express the precision and mark requirements. The final two statements hold
along **every** infinite advance in this family, independently of the rule. Thus the failure
survives even asking for just one suitable intersection point.

Here $\top$ supplies a trivial increasing choice. This last space isolates a failure of the
procedure for extracting the next point. The space in [Construction](Construction.md) already rules
out increasing choices themselves.

For the Lean statements see
[Persistence](../../../lean/TopologyByExample/Theorems/ScottGames/WAnchors/Persistence.lean),
[NoPrepare](../../../lean/TopologyByExample/Theorems/ScottGames/WAnchors/NoPrepare.lean),
[Trees](../../../lean/TopologyByExample/Theorems/ScottGames/WAnchors/Trees.lean),
[Passage](../../../lean/TopologyByExample/Theorems/ScottGames/WAnchors/Passage.lean),
[Adaptive](../../../lean/TopologyByExample/Theorems/ScottGames/WAnchors/Adaptive.lean) and
[Whole](../../../lean/TopologyByExample/Theorems/ScottGames/WAnchors/Whole.lean). The last file also
applies [the dichotomy](Cantor.md) to the first example. There is a compact antichain of strong
anchors mapping continuously onto Cantor space, **all outside** the requested upper cone.

This note was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
