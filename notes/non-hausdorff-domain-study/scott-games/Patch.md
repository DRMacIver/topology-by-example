# Compact targets and a Hausdorff test

There is an equivalent formulation of the W-space question in terms of ordinary compact Hausdorff
spaces. The only special condition on the compacta is an approximate coordinatewise upper bound on
subsequences.

## 1. The target may be a compact set

For a fixed $K$, play open sets containing $K$, taking a point as reply. A win means eventual
membership in every open set containing $K$. This distinguishes the size of the *target* from the
size of a *reply*.

**Two tests.** Each of the following universal assertions is equivalent to $\mathsf S$.

* A locally compact Scott dcpo is sober if the neighbourhood player wins at **every compact target**.
* At **any one compact target** of a core-compact Scott space, a win implies countable outer character.

For the first converse, the nonsober example from the closed families has a subbase of which each
point misses only countably many members. At $K$ use all finite unions of subbasic sets that cover
$K$. These form a local subbase. Indeed refine an open cover by basic neighbourhoods, retain
finitely many by compactness and distribute their union into an intersection of unions. Each reply
still misses only countably many of these tests, since a missed union has all its terms on the list
of missed subbasic sets. Impose longer initial segments of the lists for earlier replies. Each test
eventually holds forever.

For the second assertion, attach a point $d$ whose open neighbourhoods consist of $d$ together with
ordinary open neighbourhoods of $K$. The strategy transfers to $d$ by ignoring replies equal to $d$.
Its character is the outer character of $K$. The trace lemma and reflection work without any
topology assumptions on the extension. For the countable predecessor step, interpolate $K\ll B\ll U$
in the **old** space for the old part $U$ of each move. Use $\mathsf S$ to cover the at most
$\aleph_1$ points of the current trace in $B$ from below in $U$, adding $d$ as needed. Thus $d$ has
countable character. Conversely take singleton targets. See
[PatchCompact](../../../lean/TopologyByExample/Theorems/ScottGames/ScottGame/PatchCompact.lean) and
[Outer](../../../lean/TopologyByExample/Theorems/ScottGames/WAnchors/Outer.lean).

## 2. From a compact patch to a winning strategy

In a subspace of a W topological group, every compact set is a winning target. Run the identity
strategy. For its move $U_n$ play $KU_n$ intersected with the subspace. Express a reply as $k_ng_n$
with $k_n\in K$, $g_n\in U_n$ and feed back $g_n$. Since $g_n\to1$, the tube lemma gives eventual
membership in every neighbourhood of $K$. The project proves that every Corson compact space embeds
in a W group.

On a locally compact space $X$ generate the patch topology by the opens and the complements of
compact saturated sets. Assume the patch is compact. A saturated compact set is patch closed. For
compact $K$, a patch open containing $\uparrow K$ contains an ordinary open neighbourhood of $K$.
Indeed, given $x\in K$ and $y$ in the patch complement, $x\not\le y$. Choose a compact saturated
neighbourhood of $x$ missing $y$. Its complement is patch open. Finitely many of these complements
cover the patch complement for fixed $x$. Intersect the corresponding ordinary neighbourhoods and
then take the union over $x$. Thus, if the patch is Corson compact, we can follow the patch strategy
at $\uparrow K$ with ordinary moves at $K$.

For a compact coherent well-filtered $X$, patch compactness follows directly. In an ultrafilter, the
compact saturated members form a nonempty filtered family. Their intersection contains some point
outside the union of the ordinary opens missing from the ultrafilter. Otherwise well-filteredness
puts a whole member inside that union, and compactness gives a finite contradiction. This point is a
patch limit. Local compactness and $T_0$ give Hausdorffness by the same separation used above.

Consequently $\mathsf S$ implies first countability for every locally compact Scott complete lattice
whose patch is ccc Corson compact. For the converse use the restricted height lattice below. See
[Group](../../../lean/TopologyByExample/Theorems/ScottGames/ScottGame/Group.lean),
[Patch](../../../lean/TopologyByExample/Theorems/ScottGames/ScottGame/Patch.lean) and
[PatchTest](../../../lean/TopologyByExample/Theorems/ScottGames/ScottGame/PatchTest.lean).

## 3. A formulation without games or orders

**Theorem.** $\mathsf S$ holds if and only if the following is true. Let $K\subseteq[0,1]^I$ be
compact in the product topology with every member countably supported. Suppose for every
$\varepsilon>0$ and sequence $x_n\in K$ there are $y\in K$ and an infinite $T\subseteq\mathbb N$
with
$$
          x_n(i)\le y(i)+\varepsilon\qquad(i\in I,\ n\in T).
$$
Then the union of the supports is countable. One can equivalently ask for metrizability, even
testing just first-countable ccc compacta with $|I|=\aleph_1$.

Countably many active coordinates give a metric. Conversely a compact metric space is separable and
a countable dense set detects all active coordinates.

If uncountably many coordinates are active, choose $\omega_1$ of them at which the value reaches
some fixed $a>0$, possibly at different points. Choose a strictly increasing function
$p:\mathbb Q\to(0,a)$. Let $\mathcal H_t$ be all sets of the chosen coordinates on which some
$x\in K$ is everywhere at least $p(t)$. Compactness gives finite character by intersecting closed
coordinate conditions in $K$. Hence these hereditary families are closed in the cube. They contain
the singletons, and all members are countable. The displayed bound with $\varepsilon=p(t)-p(s)$
gives the subsequence union property from $t$ to $s<t$. This refutes $\mathsf S$ by the
[closed families criterion](Equivalence.md).

Conversely assume $\neg\mathsf S$ and take such families with countable members. At each rational
$0<s\le1$, form the hereditary complex of finite $F$ with $F\in\mathcal H_t$ for some rational
$t>s$. Its compact space $K_s$ consists of indicators of sets whose finite subsets all belong to the
complex. The support lies in $\mathcal H_s$. In an uncountable family of faces there is an infinite
sequence at one common threshold $t>s$. Thin it to a union in $\mathcal H_u$ for $s<u<t$. This gives
compatible faces, proving the chain condition for the complex.

## 4. Producing the compacta

By the project's ccc complex construction each $K_s$ is ccc. Concretely, in uncountably many basic
opens thin the finite coordinate sets to a delta system with fixed requirements on the common root.
The positive requirements of two opens can be combined by the chain condition, and no negative
requirement conflicts. The union of their positive coordinates supplies a common point.

Take the closure of the union of $sK_s$ for rational $0<s\le1$. This compactum is ccc by density.
Its members are of the form $h\mathbf1_E$, with $E\in\mathcal H_t$ whenever $t<h$. Indeed the common
nonzero value is forced by taking two coordinates at a time, and any finite part of $E$ is present
at a height above $t$ arbitrarily close to the given vector. All supports are countable and all
coordinates active.

For a sequence of these vectors, pass to a subsequence with heights tending to $a$. If
$a<\varepsilon$ use the zero vector. Otherwise choose rationals
$$
                 a-\varepsilon<s<u<t<a .
$$
Eventually $t<h_n<s+\varepsilon$. Thin so that the union $D$ of the remaining supports belongs to
$\mathcal H_u$. Then $s\mathbf1_D\in sK_s$ gives the required bound.

**The two patch versions.** For the restricted height lattice with $E\in\mathcal H_t$ whenever
$0<t<h$, the embedding $(h,E)\mapsto(h,h\mathbf1_E)$ makes the patch Corson compact. It is ccc by
density of the same rational slices with a height coordinate. Approximate a positive height from
below keeping the support, and approximate the bottom by empty supports. This proves the converse in
section 2, since its top lacks countable character.

To get a first-countable compactum use instead the patch of the [tree lattice](Expanded.md). For the
sequence estimate choose $a-\varepsilon<s<t<a$. The compact band $h\ge t$ supplies a common
predecessor of height greater than $s$ on an infinite subsequence. Its support contains the
corresponding union, so its vector gives the same bound, also on the height coordinate.

See [Complex](../../../lean/TopologyByExample/Theorems/ScottGames/ScottGame/Complex.lean),
[Uniform](../../../lean/TopologyByExample/Theorems/ScottGames/ScottGame/Uniform.lean),
[Approximate](../../../lean/TopologyByExample/Theorems/ScottGames/ScottGame/Approximate.lean) and
[TreeImage](../../../lean/TopologyByExample/Theorems/ScottGames/ScottGame/TreeImage.lean).

This note was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
