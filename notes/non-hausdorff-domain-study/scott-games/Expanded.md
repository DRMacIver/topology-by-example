# The same obstruction in the two domain theory studies

[PR 3112](https://github.com/DRMacIver/topology-by-example/pull/3112) adds convergent strong Choquet
play to the domain theory study. Here is a connection with the W-space question that goes beyond
having the same two consistency witnesses. See
[Equivalence.lean](../../../lean/TopologyByExample/Theorems/ScottGames/Expanded/Equivalence.lean),
[Intrinsic.lean](../../../lean/TopologyByExample/Theorems/ScottGames/Expanded/Intrinsic.lean) and
the [28-property trial](study3112/Study.md).

## 1. One independence question

Write $G$ for admitting a convergent strong Choquet strategy. Player I marks a point and an open
neighbourhood of it inside the previous response. Player II gives a smaller open neighbourhood of
the mark. The strategy must ensure that the played opens form a local base at some point belonging
to them all. In the W game there is a single fixed target and the point player need only choose a
point of the current neighbourhood.

**Theorem.** The following are equivalent over ZFC.

* $\mathsf S$. Every locally compact Scott W dcpo is sober.
* $\mathsf C$. Every first-countable locally compact Scott dcpo has $G$.
* Every locally compact Scott W dcpo has $G$.
* Every first-countable locally compact Scott complete lattice whose patch is first countable, ccc
  and Corson compact has $G$.

The first question asks for a generic point. The second asks for a strategy on a class known to be
sober by PR 3098. A counterexample to either yields counterexamples to both, in general on different
spaces. In particular the four conditional profiles of PR 3112 and the 28 additional conditional
profiles after adjoining W **stand or fall together in every model**.

**Why a positive answer transfers.** By the [equivalence theorem](Equivalence.md), $\mathsf S$ gives
first countability of locally compact Scott W-spaces and the following covering property without a
game hypothesis. Whenever $K\subseteq U$ with $K$ compact and $U$ open in a locally compact Scott
space, any $\aleph_1$ points of $K$ can be covered from below by countably many points of $U$. Apply
this to a first-countable locally compact Scott dcpo. It is sober by PR 3098, so the
[predecessor theorem of PR 3112](https://github.com/DRMacIver/topology-by-example/blob/bd2ce8130f18ea0ff8af0a6f4d8cdb017fbd27bd/lean/TopologyByExample/Theorems/DomainQuasiMartin.lean#L159)
gives $G$.

This proves all the forward implications from $\mathsf S$. The last assertion follows already from
$\mathsf C$. We prove the converse to the last assertion below by constructing a first-countable
complete lattice from an arbitrary failed cover.

## 2. A countable family of bases from a strategy

**A point.** In any space with $G$, each point $x$ lies in the closure of
$$
 D_x=\{y:y\le x,\ \chi(y,X)\le\aleph_0\}.
$$
Indeed mark $x$ forever, starting in the desired open set. The point given by convergence is in that
open, has countable character, and is below $x$ since every basic neighbourhood contains $x$. One
may also impose countably many neighbourhoods, one at a time.

If $x$ has countable tightness, take a countable $C\subseteq D_x$ accumulating at $x$. Take open
local bases at its members. Their union is a local base at $x$. Each set contains $x$ by upperness,
and every open neighbourhood of $x$ meets $C$. This works with tightness restricted to
$\downarrow x$. Thus in spaces with $G$, first countability, W, Fréchet–Urysohn, sequentiality and
countable tightness are equivalent. No separation hypothesis is required.

**A compact set.** Say a countable family gives bases *along* $Y$ if its members are open in $X$ and
those containing any $y\in Y$ give a base at $y$ in $X$. Suppose $G$ holds and
$$
                  K\subseteq A=\bigcap_n U_n
$$
with $K$ compact and $U_n$ open. There is a compact $Y\subseteq A$ with $K\subseteq\uparrow Y$ and
one countable family giving bases along $Y$. In fact $L=\uparrow Y$ has countable outer character.

Start with region $X$. At stage $n$, for each point of $K$ choose a current region containing it,
play that point in that region, take the strategy response and intersect with $U_n$. These new
regions still cover $K$. Keep a finite subcover with parent information and continue. Let $L$ be the
intersection of the level unions. Then $K\subseteq L\subseteq A$.

## 3. Compact subspaces characterize convergent play

If no level union is covered by finitely many members of a given open cover of $L$, the finitely
branching tree has an infinite branch of regions without such a finite subcover. Convergence gives a
point in $L$ at which the branch is a base. A single member of the cover contains a whole region on
this branch, a contradiction. Thus $L$ is compact and the level unions give an outer base. Every
$z\in L$ lies along some branch, again by finite branching. Its limit $y\in L$ satisfies $y\le z$.
All such limits form a set $Y$ with bases from the countable tree. Since $L$ is saturated,
$L=\uparrow Y$. An open cover of $Y$ covers $L$, so $Y$ is compact.

**Criterion.** For a locally compact sober space, the following are equivalent.

1. $G$ holds.
2. For each compact $G_\delta$ set $K$, one countable family gives ambient bases along $\min K$.
3. For each such $K$, a countable family of opens **in $K$** gives bases **in $K$** at every minimal
   point of $K$.
4. Every neighbourhood contains a compact neighbourhood $K$ with the relative base property in 3.

Take $A=K$ above. Every minimal point belongs to $Y$, proving 2. Restrict to $K$ for 3. Locally
compact sober spaces have compact $G_\delta$ neighbourhoods inside every prescribed neighbourhood.
Use the saturation of a compact neighbourhood of countable outer character from PR 3112. This gives
4.

To see sufficiency, choose $K\subseteq U$ as in 4 around $x\in U$ open. Take a compact neighbourhood
$P$ of $x$ inside $\operatorname{int}K$. Each $z\in P$ lies above a minimal $f\in K$, by compactness
and Zorn's lemma. For every neighbourhood $V$ of $f$ some relative test $B$ contains $f$ and lies in
$V$. By upperness in $K$, $z\in B$, so $B$ is an ambient neighbourhood of $z$.

## 4. From the local tests to the converse example

This is the hypothesis of the
[countable tests lemma of PR 3112](https://github.com/DRMacIver/topology-by-example/blob/bd2ce8130f18ea0ff8af0a6f4d8cdb017fbd27bd/lean/TopologyByExample/Theorems/DomainQuasiCompactOpen.lean#L37).
At each turn take a response inside the new compact neighbourhood $P$ and the first finitely many
earlier tests that are neighbourhoods of the mark, eventually considering each test at every turn.
After stage $i$ the marks have a cluster point $z\in P_i$. Every neighbourhood of the associated
$f_i$ contains an eventual region, since a test inside it is a neighbourhood of $z$ and is triggered
by a late mark. As $f_i$ belongs to the $i$-th played open, the set of the $f_i$ is irreducible. The
generic point of its closure belongs to every played open, and every neighbourhood of it contains
some played open. This proves 1.

The compact predecessor criterion with ambient bases from section 2 is likewise sufficient on
locally compact quasi-sober spaces, even testing just open $A$. For a core-compact $d$-space, $G$ is
equivalent to sobriety together with condition 3, using PR 3112 for $G\Rightarrow$ sobriety and the
Hofmann–Mislove theorem for local compactness.

**Construction for the converse to section 1.** Assume $\neg\mathsf S$. Take the closed families
$\mathcal H_t$ of the [failed-cover construction](Equivalence.md). We use its wide row test at each
of countably many cells, now indexed by the nodes $c\in\mathbb N^{<\omega}$. The entries at a node
are countable ordinals $a$. A support $E$ consists of pairs $(c,a)$. Write $E_c$ for the row at $c$.
The wide tests have the following features.

* At each rational threshold they are hereditary, closed under membership limits and allow one entry
  per node. They imply countability of the whole support.
* For $0<s<t<1$, any sequence passing at $t$ has an infinite subsequence whose entire union passes at $s$.

These features hold simultaneously over all nodes by the weighted thinning argument. We add two more
conditions.

## 5. First countability at every depth

Identify the ordinals below $\omega_1$ with pairs consisting of a countable ordinal and a bit. Write
$\lambda(\alpha,i)$ for the code and $\rho(a)$ for its first component. Fix words
$e_\alpha:\mathbb N\to\alpha+1$ listing all ordinals through $\alpha$. Also inject the possible
entries $a$ into binary words $w_a$.

**Dependencies.** At every node impose
$$
   (c,a)\in E\quad\Longrightarrow\quad
   (c^\frown j,e_{\rho(a)}(j))\in E\quad(j\in\mathbb N).
$$
This condition is preserved by arbitrary intersections and unions.

**Agreement.** Number the pairs $(c,k)$ by distinct integers $m$. At rational threshold $s$ with
$1-s<1/(m+1)$, require the $k$-th digit of $w_a$ to be constant for $a\in E_c$. At $s<1$ there are
finitely many such demands.

Take a bottom $(0,\text{all entries})$ and points $(h,E)$ with $0<h\le1$ satisfying dependencies and
passing the wide and agreement tests for all rational $0<s<h$. Order by increasing height and
reverse inclusion. Joins take suprema of heights and intersections of supports, since any threshold
strictly below a supremum is passed by some member. This gives a complete lattice.

**Scott topology.** At positive heights the basis is
$$
       B(t,F)=\{(h,E):h>t,\ E\cap F=\varnothing\}
$$
for rational $t>0$ and finite $F$. The tests are Scott open by the join formula. For the converse
let a Scott open $U$ contain $(h,E)$. Take $0<s<t<h$ rational with $(s,E)\in U$ by inaccessibility.
If no finite exclusion works, choose $(h_F,E_F)\in B(t,F)\setminus U$ for every finite $F$ disjoint
from $E$. Take an ultrafilter containing the inclusion tails. The membership limit $E'$ is contained
in $E$. Before choosing a sequence, restrict to a large set on which the finitely many digits due at
$s$ agree across all supports. Empty rows allow either bit.

## 6. A countable base cannot separate all pairs

Select a sequence converging in membership to $E'$ by listing its tokens and those seen in previous
supports and imposing longer finite initial tests at each step. Thin from $t$ to $s$. The tail
unions $D_n$ are legal at height $s$, including the dependencies and agreements. Each $(s,D_n)$ is
below a point outside $U$, but their supremum $(s,E')$ is in $U$, a contradiction. Replacing $h>t$
by $h\ge t$ in $B(t,F)$ gives a compact band. For any ultrafilter on it the membership limit at
height $t$ works by closedness of the tests and dependencies. This gives local compactness.

**A base at one point.** For a positive-height point choose a countable ordinal $b$ above every
entry anywhere in $E$. At all nodes retain omission tests only for $b$ and the entries $a$ with
$\rho(a)<b$. These are countably many. For any other entry at a node, its presence would force $b$
at a particular child, by the enumeration of $\rho(a)+1$. That child omission is available and
suffices. The argument applies at every depth. At the bottom the only neighbourhood is the whole
space.

**Failure of $G$.** The level $L$ at height one is a compact $G_\delta$. Every row has at most one
entry, by agreement. For each $\alpha$ take the two full trees rooted at $\lambda(\alpha,0)$ and
$\lambda(\alpha,1)$, filling descendants recursively by the dependency rule. These are minimal
points of $L$, since the supports cannot be enlarged there. Each pair differs only at its root.

Suppose a countable family gives bases in $L$ at these points. For each pair $x_\alpha^+,x_\alpha^-$
choose two family members $C,B$ and a finite omission test $V$ with
$$
       x_\alpha^+\in C\subseteq V\subseteq B,\qquad x_\alpha^-\notin B .
$$
First take $B$ excluding the negative root, then $V$, then $C$. For a fixed $C,B$, **one**
intervening $V$ separates every pair using them. Each such pair costs a distinct negative root in
its finite list. This accounts for only countably many pairs, a contradiction.

## 7. The patch of the tree lattice

The Scott lattice is compact, coherent, sober and Baire, as in the
[two height lattices](study/Study.md). Its patch adds the complements of compact saturated sets to
the Scott topology. The patch is compact Hausdorff and embeds by
$$
                (h,E)\longmapsto (h,h\mathbf1_E).
$$
Indeed the tests $h>t$ are open, the bands $h\ge t$ are compact saturated, omission of an entry is
open, and the bands also forbidding that entry are compact saturated. These give continuity of the
coordinates, including at height zero. The supports of the vectors are countable, so the patch is
Corson compact. It is nonseparable since a countable family misses some possible positive root
coordinate.

**First countability.** Every singleton is a patch $G_\delta$. Use a countable Scott local base to
impose being above the given point. Fix the height and require the countably many positive
coordinates of the given vector to stay positive. This forces equality. Now use compact
Hausdorffness.

**Countable chain condition.** Any nonempty patch open allows finitely many presence and absence
tests at a rational height $s>0$, with the witnessing support legal at some rational $t>s$. Lower
the height a little in the embedding, or use the empty support close to height zero. Keep only the
closure of the required presences under dependencies. Each node has finitely many entries, since
each original presence contributes at most one there. Each forbidden entry can therefore be
separated from those present at its node by finitely many binary digits. Forbid this whole pattern
at that node. There are only countably many descriptions consisting of $s,t$ and the finite list of
forbidden patterns.

Given a sequence with the same description, take the resulting points at height $t$. By the Scott
lower-bound lemma for the compact band inside $h>s$, infinitely many have a common predecessor of
height greater than $s$. Their union of supports is included in its support, satisfies the
dependencies and misses the common forbidden patterns. At height $s$ this union meets every open in
that subsequence. This proves ccc, and completes the restricted converse of section 1.

## 8. Two direct hypotheses for the tagged products

There is also a short route to the four profiles using the
[tagged products of PR 3112](https://github.com/DRMacIver/topology-by-example/blob/bd2ce8130f18ea0ff8af0a6f4d8cdb017fbd27bd/content/spaces/luzin-tagged-products/index.md).
Either
$$
             \operatorname{non}(\mathcal M)=\aleph_1
       \qquad\text{or}\qquad \operatorname{non}(\mathcal N)=\aleph_1
$$
suffices. These are the least sizes of a nonmeagre set and a set of positive outer measure, respectively.

The alphabet in coordinate $i$ has size $(i+2)^{i+1}+1$. Call a product $\prod_i T_i$ *slim* if
$|T_i|\le(i+2)^i$. The allowed products at a height $r<1$ are all slim, since the exponent is
$\lfloor(i+1)r\rfloor$. The proof in the PR needs countable traces of distinguished labels only on
slim products. At a point, all other tags are excluded by the countably many ordinary coordinate
tests. This is the only change needed in the first-countability and Scott topology arguments.

Partition the coordinates into infinite columns $I_j$, $j\in\mathbb N$. Choose rows $z_\beta$ for
$\beta<\omega_1$ such that for each slim product some row escapes it on **every** column. For
category use a nonmeagre family in Baire space, reducing the digits modulo the alphabet sizes. Being
caught throughout any one given column is closed nowhere dense. For measure use a set of positive
outer measure for the product of the uniform probabilities. Being caught throughout a fixed column
has probability at most $1/(i+2)$ for every $i$ in that column, hence zero. In either case a
countable union cannot catch the family.

Set $y_\alpha(i)=z_{e_\alpha(j)}(i)$ when $i\in I_j$. If $z_\beta$ escapes, no $y_\alpha$ with
$\alpha\ge\beta$ can fit, since $\beta$ is listed on some column. Thus each slim product contains
only countably many $y_\alpha$, even counting repetitions. Singleton products show that the range is
uncountable. This supplies the required labels.

## 9. Why a countable family of tests is different from a cover

In the very same construction take **no distinguished labels**. With all tags gone there are only
rational height tests and restrictions in finitely many finite alphabets, giving a second-countable
basis. The space is a locally compact coherent Scott dcpo. PR 3098 gives sobriety, and PR 3112 gives
$G$ and quasi-Polishness. These are unconditional conclusions.

The compact level $r=0$ contains a point $p_z$ for every sequence of letters $z$, using the
singleton choices $T_i=\{z(i)\}$. If a point $q$ lies below $p_z$, necessarily $z(i)\in T_i(q)$ for
every $i$. Given any list $q_n$ anywhere in the space, take
$$
                        z(n)\notin T_n(q_n).
$$
The point $p_z$ lies above none of the list. Thus even for this particular quasi-Polish Scott dcpo
the full compact level has **no countable cover by principal upper sets**, allowing the generators
anywhere. In particular the compact $Y$ in section 2 cannot in general be chosen countable.

Under either uniformity hypothesis of section 8, even the family of $\aleph_1$ points $p_{z_\beta}$
resists such a cover. Given proposed $q_j$, form one slim product by setting $T_i=T_i(q_j)$ on
column $I_j$. Choose a row escaping on every column. This deals with every $q_j$ at once. The result
distinguishes the universal equivalence in section 1 from a characterization of $G$ on a single
space.

**Lean guide.** The results on compact sets use
[Ambient](../../../lean/TopologyByExample/Theorems/ScottGames/Expanded/Ambient.lean),
[Minimal](../../../lean/TopologyByExample/Theorems/ScottGames/Expanded/Minimal.lean) and
[Intrinsic](../../../lean/TopologyByExample/Theorems/ScottGames/Expanded/Intrinsic.lean). The
lattice is in
[TreeSystem](../../../lean/TopologyByExample/Theorems/ScottGames/ScottGame/TreeSystem.lean),
[TreeBases](../../../lean/TopologyByExample/Theorems/ScottGames/ScottGame/TreeBases.lean),
[TreeObstruction](../../../lean/TopologyByExample/Theorems/ScottGames/ScottGame/TreeObstruction.lean)
and [TreeCcc](../../../lean/TopologyByExample/Theorems/ScottGames/ScottGame/TreeCcc.lean). The
direct examples use
[Restricted](../../../lean/TopologyByExample/Theorems/ScottGames/Expanded/Restricted.lean),
[Columns](../../../lean/TopologyByExample/Theorems/ScottGames/Expanded/Columns.lean),
[Category](../../../lean/TopologyByExample/Theorems/ScottGames/Expanded/Category.lean),
[Measure](../../../lean/TopologyByExample/Theorems/ScottGames/Expanded/Measure.lean) and
[Untagged](../../../lean/TopologyByExample/Theorems/ScottGames/Expanded/Untagged.lean).

This note was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
