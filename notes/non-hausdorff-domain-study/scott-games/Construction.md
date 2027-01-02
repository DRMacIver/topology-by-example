# A locally compact Scott W dcpo without a generic point

**Theorem.** Suppose there is a Luzin set, of any uncountable size. There is a locally compact Scott
W dcpo of size $\mathfrak c$ in which a single sequence converges to every point, but no directed
set meets all the members of a certain decreasing sequence of dense open sets. The space is
irreducible, nonsober and non-Baire.

The idea is to make every neighbourhood test have only countably many ways to fail **at each
individual reply**. A strategy can then rule out old failures one by one. There are still
uncountably many ways a new point can fail a test. The construction uses rational heights and two
types of increasing chains as in
[the project's version of Zhengmao He's dcpo](https://github.com/DRMacIver/topology-by-example/blob/f4bc7004a73b4a7dda8bbe3db968698a3c24354c/content/spaces/he-dcpo/index.md).

We describe the simpler construction and a variant needed only for
[the analysis of the trees](AnchorProof.md). For the theorem it suffices to use a single token at
each cell and rank.

## 1. A family of words with small supports

The ranks form a well-order $R$ of size $\aleph_1$ in which every countable subset has a strict
upper bound. Take $R=\omega_1$. In the variant use
$R=\omega_1\times_{\rm lex}(\omega_1\times_{\rm lex}\mathbb N)$.

Let $Y_k=\{0,\ldots,2^{k+1}-1\}$. A Luzin set here is an uncountable subset of Baire space meeting
every meagre set in a countable set. Choose distinct $r_a$ in a Luzin subset of
$\mathbb N^{\mathbb N}$, one for each rank $a$. Define $f_a(k)=r_a(k)\bmod 2^{k+1}$. For any
sequence of masks $g_k\subseteq Y_k$ we have
$$
 |g_k|\le 2^k\text{ eventually}\quad\Longrightarrow\quad
             \{a:\forall k,\ f_a(k)\in g_k\}\ \text{is countable}.       \tag{1}
$$
Indeed the corresponding condition on a Baire real is closed and nowhere dense. Any finite
prescription of coordinates can be extended to miss a mask at a later coordinate. Now use the Luzin
property. This is the only use of a set-theoretic hypothesis in the construction.

## 2. Profiles of tokens

A cell $c=(q,l)$ has rational height $q$ and index $l\in\mathbb N$. A profile $E$ is a set of
tokens. Tokens are grouped into packets $P(c,a)$ at a cell $c$ and rank $a$. In the simple version
this packet is just the singleton $\{(c,a)\}$. Call $a$ a full rank of $E$ if $P(c,a)\subseteq E$
for some $c$.

Use exponents
$$
      0<p(s)<u(s)<1,\qquad u(t)<p(s)\quad(s<t,\ s,t\in\mathbb Q).
$$
These exist by embedding the doubled reverse rationals in a real interval. Put
$B(v,w)=2^{\lfloor vw\rfloor}$. Choose natural weights $w_{cjk}$ so bounded weights give only
finitely many triples, and for each fixed $c,j$ the weight eventually equals $k$. For instance take
$\max\{k,1+e(c,j)\}$ with $e$ injective into $\mathbb N$.

The row at $c$ *fits* exponent $v$ if a common array of masks $g(j,k)\subseteq Y_k$ with
$$
                         |g(j,k)|\le B(v,w_{cjk})
$$
satisfies every demand made by its tokens. There is no obligation to use every token that fits. In
the **single-token construction** the token at rank $a$ demands $f_a(k)\in g(j,k)$ for all $j,k$.
Here one could just use a single test index $j$.

**Variant for the trees.** Take $P(c,a)=\{(c,a,j,k):j,k\in\mathbb N\}$. Choose surjections
$\chi_k:R\to Y_k$, with one representative per letter at first ordinal coordinate zero. Let $H$ be
the countable set of these representatives. Use the following demands on a token $(c,a,j,k)$.

* If $j<2$, require $\chi_k(a)\in g(j,k)$.
* If $a\notin H$, require $f_a(k')\in g(j',k')$ for **all** $j'\ge2,k'\in\mathbb N$, regardless of $j,k$.

In either version a single full packet fits at any exponent in use. A profile is *wide at* $s$ if
all its rows fit $u(s)$. It is *strict at* $s$ if it is supported at heights strictly above $s$ and
all its rows fit $p(s)$. Thus a wide profile at $t>s$ supported at heights at least $t$ is strict at
$s$.

By (1) at test index $2$, each wide row uses only countably many ranks. Hence the entire profile is
countable. Its ranks have a strict upper bound, and there are at most $\mathfrak c$ possible wide
profiles, even allowing all heights at once.

## 3. Selecting a sequence and covering its tails

Let $E_i$ be strict at $s$, and let $\mathcal F$ be an ultrafilter on the index set. Write
$$
                 E=\{z:\{i:z\in E_i\}\in\mathcal F\}.
$$
This *membership limit* is strict at $s$. In each row take witnessing masks, and in each entry use
the unique value attained on a large set. Such a value exists by finiteness of the alphabet. Each
individual demand of a token in $E$ holds in that entry because the token is present on a large set.

**Lemma.** We can choose $i_n$ so that
$$
 A_n=E\cup\bigcup_{m\ge n} E_{i_m}
 \quad\text{is wide at }s,\qquad \bigcap_n A_n=E .                     \tag{2}
$$

At stage $n$ impose two finite lists of large conditions.

1. From each previously chosen profile take the first $n$ tokens in a fixed enumeration, or all if
   shorter. Require $E_{i_n}$ to omit every one of these tokens outside $E$.
2. For each entry at weight $w$ such that $N=B(u(s)-p(s),w)-1\le n$, require agreement of its mask
   with the limit mask. There are only finitely many such entries.

Every token outside $E$ ever selected is eventually avoided, which gives the intersection in (2). At
each entry only the first $N$ stages may disagree. The union of their masks and the limit mask has
size at most $(N+1)B(p(s),w)\le B(u(s),w)$. It covers all the demands in the union. This proves the
lemma.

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
$\mathfrak c$ by independently choosing whether to put a packet of one fixed smaller rank at each of
countably many different cells above a label.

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

Take all labels at height $t$ with strict part $E$ disjoint from $F$ and label rank $a$ strictly
above the ranks of **all tokens** of $E$. Denote this set by $K(t,F)$. Every strict $E$ missing $F$
occurs since each such profile is countable. The extra restriction prevents any problem from new
full packets appearing in a limit.

To see compactness, take an ultrafilter on this set and form the membership limit $E$ of the strict
parts. It is strict at $t$ and misses $F$. If the label rank is constant on a large set, use that
rank for the limit label. Every token of $E$ still has strictly smaller rank. Otherwise, every fixed
height-$t$ token is absent on a large set. In this case choose any rank strictly above the ranks in
$E$. In both cases the ultrafilter converges to the chosen label by (5).

Given $z\in W(s,F)$, choose $s<t<h(z)$ avoiding all heights in $F$. Then
$$
      z\in W(t,F)\subseteq\uparrow K(t,F)\subseteq W(s,F).
$$
For $y\in W(t,F)$ use a label with strict part $T_y$, which lies below $y$. The other inclusion
follows from the choice of $t$ and upperness. Saturation preserves compactness, giving local
compactness.

## 7. The winning strategy

Fix $x$. Use thresholds increasing strictly to $h(x)$ from below. After each reply $y$, enumerate
$T_y\setminus T_x$, possible by countability. At turn $n$ exclude the first $n$ entries of each of
the $n$ earlier lists. Along a play every token outside $T_x$ either never occurs or is eventually
forbidden. Each finite exclusion in (5) therefore holds eventually, so the play converges to $x$.

We will need a little more. For **any compact target** $K$, the player can choose open
neighbourhoods of $K$ so that arbitrary single replies eventually belong to every neighbourhood of
$K$. Here is the general reason. The subbasic opens consisting of threshold tests and individual
omission tests have the property that each point misses only countably many of them. A point
therefore misses only countably many finite unions of them. The finite unions containing $K$
generate its neighbourhood filter by finite intersections. Indeed, take a finite cover of $K$ by
basic opens inside the given neighbourhood and distribute unions over intersections. Schedule the
tests containing $K$ missed at earlier replies as above. This proves the claim and will let us add
new minimal points. The replies are still individual points in this game.

## 8. Failure of sobriety and increasing choices

Let $y_n$ be any label at height $n+1$ with empty strict part. Every nonempty open contains
$G_m=\{y:h(y)>m\}$ for some $m$, since a finite set of tokens uses only bounded heights. Hence $y_n$
converges to every point. Any two nonempty opens meet, and a generic point of the whole space would
be greatest, which is impossible by heights. The $G_n$ are dense open and decreasing with empty
intersection. Every directed set has heights bounded by that of its supremum. Thus no directed set
meets them all, although $y_n\in G_n$.

Each $y_n$ is maximal, because every point must carry a full packet. Every tail of this sequence is
a compact saturated set as it contains a limit of the sequence. This also witnesses failure of
countable well-filteredness.

There is a direct obstruction to countable tests. If $x\le b$ with $h(x)<h(b)$, refine any countably
many neighbourhoods of $x$ to sets $W(s_i,F_i)$. Take a label at $h(x)$ of rank above $\rho(x)$ and
every rank mentioned in the $F_i$, with strict part $T_b$. It belongs to all the neighbourhoods and
lies below $b$, yet is outside $\uparrow x$ by rank. With empty strict part one sees that no point
of the whole space has a $G_\delta$ upper cone.

The single-token version is checked in
[LuzinExample](../../../lean/TopologyByExample/Theorems/ScottGames/ScottGame/LuzinExample.lean),
apart from the cardinality $\mathfrak c$, which is argued only in §4, and
[Board](../../../lean/TopologyByExample/Theorems/ScottGames/WAnchors/Board.lean) checks the packet
variant with the more general [ordinal support condition](Equivalence.md). The common arguments
about masks and games are in
[Rows](../../../lean/TopologyByExample/Theorems/ScottGames/ScottGame/Rows.lean) and
[Subbase](../../../lean/TopologyByExample/Theorems/ScottGames/ScottGame/Subbase.lean). The block
rules and topology are in the `Token*` files of
[SequentialScott](../../../lean/TopologyByExample/Theorems/ScottGames/SequentialScott) and
[PacketScott](../../../lean/TopologyByExample/Theorems/ScottGames/PacketScott).

This note was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
