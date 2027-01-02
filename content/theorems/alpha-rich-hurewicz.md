---
name: 'Under CH a hereditarily Hurewicz set of reals can fail $S_1(\Gamma,\Gamma)$ for clopen covers'
kind: general
concerns:
  properties: [hurewicz]
  spaces: [real-line]
axioms: [ch]
status: lean
lean: TopologyByExample.RichTrees.exists_hurewicz
---
## Statement

Assume the [continuum hypothesis](../axioms/ch.md). There is a set
$X\subseteq\mathbb R$ such that every subspace of $X$ is
[Hurewicz](../properties/hurewicz.md) and there is a sequence
$(\mathcal U_n)$ of countable
[clopen](../glossary/clopen-set.md)
[$\gamma$-covers](gamma-and-omega-covers.md) of $X$ for which
no choice of $U_n\in\mathcal U_n$ gives a $\gamma$-cover
$\{U_n:n\in\mathbb N\}$. Thus
[$S_1(\Gamma,\Gamma)$](selection-principles.md) fails even for
such covers.

## Proof

For each function $\mathbb N\to\mathbb N$ we construct a sequence
agreeing with it infinitely often. We code these sequences by
reals so that for each
[$G_\delta$](../glossary/g-delta-and-f-sigma-sets.md) set $G$,
countably many compact subsets of $G$ cover the codes lying in $G$.
The [hull criterion](hurewicz-g-delta-hulls.md) will then give
the Hurewicz property.

*Sequences and trees.* Let $L=\mathbb N\cup\{\infty\}$ be the
[one-point compactification of the discrete natural numbers](../spaces/opc-discrete-naturals/index.md).
The product $P=L^{\mathbb N}$ is compact by
[Tychonoff's theorem](tychonoff.md) and has a clopen base.
Fix an embedding $e:P\to\mathbb R$. Indeed, the clopen conditions
$x(n)=a$ for $n,a\in\mathbb N$ separate points. Enumerate their
characteristic functions as $b_i$ and put
$e(x)=\sum_{i\ge 0}2b_i(x)/3^{i+1}$. Uniform convergence gives
continuity, and the first differing ternary digit outweighs all
later differences. Compactness makes the injection an embedding.

Write $C_s$ for the set of sequences beginning with the finite
word $s$ over $L$. This cylinder is closed and may fail to be open.
Every open neighbourhood of a sequence contains the cylinder of
some initial segment, since a basic neighbourhood restricts just
finitely many coordinates.

A *tree* is a nonempty set of finite words closed under taking
initial segments. A *branch* of $T$ is a sequence all of whose
initial segments belong to $T$. The *body* $[T]$ is the set of
all branches of $T$. Write $sv$ for concatenation and set
$A_s=\{a\in\mathbb N:sa\in T\}$.

We give the tree argument for either of two requirements on
$A_s$, chosen once throughout. The stronger one is $A_s=\mathbb N$
and the weaker one is that $A_s$ is infinite. A node $s$ is
*good* if $s\infty\in T$, the chosen requirement holds, and
$$
 s\infty v\in T\quad\Longrightarrow\quad
 sav\in T\text{ for all but finitely many }a\in A_s
$$
for every finite word $v$. A tree is *rich* if every node has
a good extension, possibly itself. Every node of a rich tree
lies on a branch. Restricting to the nodes comparable with a
fixed node preserves richness.

In a rich tree, given $g:\mathbb N\to\mathbb N$, extend to a
good node of length $n$, append a natural number at least $g(n)$
and repeat. This gives a branch attaining finite values at least
$g(n)$ infinitely often. Under the stronger requirement one can
append $g(n)$ itself each time.

*Finite approximations and fusion.* A *frame* is a finite tree
with some nodes marked and a cutoff $k\in\mathbb N$ at each
marked node. It *fits* a rich tree $T$ if it is contained in $T$
and each marked node $s$ satisfies the following rules.

* It is good in $T$. Its immediate successors in the frame are
  $s\infty$ and all $sa$ for $a\in A_s$ with $a<k$.
* If $s\infty v$ is in the frame then $sav\in T$ for every
  $a\in A_s$ with $a\ge k$.

There are countably many frames. A *refinement* of $T$ is a rich
subtree, and it preserves a frame if the frame still fits.

Enlarge a fitting frame in $T$ as follows. Extend each leaf to
a good node, mark that node with cutoff $0$ and insert its
$\infty$ successor. Process the old marked nodes from the leaves
towards the root. At $s$ increase the cutoff from $k$ to $k'$
so that $[k,k')$ meets $A_s$ and every word now recorded after
$s\infty$ occurs after $sa$ in $T$ for every $a\in A_s$ with
$a\ge k'$. Goodness allows this since the enlarged frame above
$s\infty$ is finite. Insert $sa$ for every $a\in A_s\cap[k,k')$.
At each newly recorded $sa$ copy the
**old** frame above $s\infty$, omitting its marks. These copies
are available by the old cutoff rule. The enlarged frame fits
$T$.

Starting with any fitting frame, repeatedly enlarge it and
refine the current tree preserving the enlargement. The union
of the frames is a tree contained in every tree of the sequence.
Each marked node stays good in the union. Indeed, the cutoffs
increase without bound and record at least one new natural
successor each time, or every natural successor in each new
interval under the stronger requirement. Each word recorded
after $s\infty$ is copied at every subsequently recorded $sa$.
This proves goodness and also the cutoff rule for each earlier
frame. Every node has a marked extension by the next
enlargement, so the union is rich. This procedure is called
*fusion*.

*Preserving frames when taking subtrees.* A family of rich trees
is *dense below* $T$ if every refinement of $T$ has a refinement
in the family. For such a family $\mathcal D$ we claim that
$T$ can be refined preserving any given fitting frame so that the
new body is covered by countably many bodies of members of
$\mathcal D$.

Work by induction up the finite frame, keeping the prefix of
each node fixed. At a leaf restrict to that node and take a
refinement in $\mathcal D$. At an unmarked internal node keep
only the children recorded in the frame, using the inductive
refinements at those children. The resulting tree is rich since
each retained child leads to a rich subtree.

At a marked node $s$ use the inductive refinements at $s\infty$
and at the recorded $sa$. Let $R$ be the tree of words following
$s\infty$ in its refinement. We also keep every $sa$ with
$a\in A_s$ and $a\ge k$. For each such $a$ copy a finite part
of $R$ after $sa$, always including the words of the frame after
$s\infty$. Arrange that each word of $R$ is eventually copied.

Here and below the copying can be done even if a prescribed
extension $v'$ in $R$ is required for each $v\in R$. Number the
words $v$ of $R$ by distinct natural numbers. By goodness there
is a threshold for each $v$ at and above which $sav'\in T$ for
$a\in A_s$. At $a$ take all $v'$ for which both the number and
the threshold of $v$ are at most $a$. This is finite and includes
extensions of all frame words for sufficiently large $a$.
For the finitely many remaining $a$ the original frame words
themselves are available by the cutoff rule.

Here take $v'=v$. At each $sa$ with $a\in A_s$ and $a\ge k$
restrict separately through each maximal copied word and take a
refinement in $\mathcal D$ there.
Join these refinements along their common prefixes. The maximal
words are incomparable, so each of their subtrees remains rich
and each branch lies in one of them. The copying ensures that
$s$ stays good and the frame still fits. There are only countably
many children, so the desired countable cover follows.

*Deciding Borel sets.* A set $B\subseteq P$ is *Borel* if it
belongs to the smallest family containing the open sets and
closed under complements and countable unions. For each Borel
$B$ every rich tree has a refinement whose body is contained
in $B$ or disjoint from it.

Indeed this holds for open sets by restricting through a prefix
cylinder at any branch in the open set, and passes to complements.
Suppose it holds for all $B_n$. If no refinement of $T$ has
body contained in $\bigcup_n B_n$, then for each $n$ the trees
with body disjoint from $B_n$ are dense below $T$. Apply fusion,
at step $n$ using the preceding claim to preserve the enlarged
frame while covering the new body by countably many bodies
disjoint from $B_n$. The resulting body misses the whole union.

*Closing the body inside an open set.* If $[T]\subseteq V$ with
$V$ open in $P$, we claim that some refinement preserving any
given fitting frame has the closure of its body in $V$.
Again work up the frame. At a leaf take a branch through it and
restrict to a longer prefix whose closed cylinder lies in $V$.
At an unmarked node keep only the finitely many recorded
children, so the closure is the union of the child closures.

At a marked node $s$ first refine the recorded children by
induction. As above let $R$ be the resulting tree after
$s\infty$. The closure $K$ of $[R]$ in the space of tails $P$
is compact, and $s\infty y\in V$ for every $y\in K$. There
are a clopen neighbourhood $W$ of $K$ in $P$ and a cofinite
neighbourhood $H$ of $\infty$ in $L$ with
$$
 sby\in V\qquad(b\in H,\ y\in W).
$$
Indeed, the map $(b,y)\mapsto sby$ is continuous. Cover
$\{\infty\}\times K$ by finitely many clopen rectangles inside
the inverse image of $V$. Intersect the first factors containing
$\infty$ and take the union of the corresponding second factors.

For each $v\in R$ choose a branch of $R$ through $v$ and extend
$v$ along it to a word $v'$ with $C_{v'}\subseteq W$.
Copy these extensions as above at all sufficiently large
$a\in A_s$ in $H$, restricting there to the subtrees through
the copied words. All these branches together lie in the compact
set of sequences $sby$ with $b\in H$ and $y\in W$. At each of
the finitely many remaining unrecorded successors copy the
required frame words. Apply the leaf argument at each maximal
copied word there. The compact set just described and finitely
many closed subsets of $V$ now contain all retained branches.
This proves the claim.

Consequently if $[T]\subseteq\bigcap_n V_n$ for open $V_n$,
fusion using this claim for $V_n$ at step $n$ gives a refinement
whose body has closure in $\bigcap_n V_n$.

*Recursion through the countable ordinals.* Suppose
$(\mathcal D_\alpha)_{\alpha<\omega_1}$ are families dense below
the full tree of finite words, with
[$\omega_1$](../glossary/ordinal-and-cofinality.md) the first
uncountable ordinal. We construct rich trees $T_\alpha$ so that
for each $\alpha$ the set
$$
 \bigcup_{\beta\ge\alpha}[T_\beta]
$$
is covered by countably many bodies of members of
$\mathcal D_\alpha$.

At each stage $\alpha$ construct a nonempty countable family
$\mathcal F_\alpha$ of rich trees. Require each tree in it to
have body covered by countably many bodies from $\mathcal D_\alpha$
and to lie inside a member of each earlier family. Require also
that each tree in each earlier family have a refinement in
$\mathcal F_\alpha$ preserving any specified fitting frame.

At stage $0$ take a single tree from $\mathcal D_0$. At stage
$\alpha>0$ consider each earlier $\beta$, each
$T\in\mathcal F_\beta$ and each frame fitting $T$. There are
only countably many such triples. Starting at $\beta$, follow
a nondecreasing sequence cofinal in $\alpha$, obtained by taking
successive maxima with a listing of the earlier ordinals,
allowing repetitions. Starting with $T$ and its specified frame,
use fusion along this sequence. At each increase the refinement
requirement at the next stage of the sequence allows us to
preserve the enlarged frame. On repetitions keep the tree.

The resulting tree lies inside a member of every earlier family
by cofinality and the containment requirement. Apply the claim
on dense families to refine it once more, preserving the original
frame and giving the required cover from $\mathcal D_\alpha$.
Collect one such tree for each triple. This gives
$\mathcal F_\alpha$, which is nonempty since the frame consisting
of the root alone fits every tree. Choose $T_\alpha$ from each
$\mathcal F_\alpha$. The countably many covers for the members
of $\mathcal F_\alpha$ together cover the bodies of all later
trees as required.

*The set of reals.* Use the stronger requirement $A_s=\mathbb N$
at good nodes. By CH list all pairs $(G,g)$ of a $G_\delta$
subset of $\mathbb R$ and a function $\mathbb N\to\mathbb N$
as $(G_\alpha,g_\alpha)_{\alpha<\omega_1}$. There are at most
continuum many pairs since a countable base codes every open set
by a subset of $\mathbb N$, and countably many such codes can
be combined into one.

Let $\mathcal D_\alpha$ consist of the rich trees $U$ satisfying
$$
 [U]\cap e^{-1}(G_\alpha)=\varnothing
 \quad\text{or}\quad
 \overline{[U]}\subseteq e^{-1}(G_\alpha).
$$
These families are dense by first deciding the Borel set
$e^{-1}(G_\alpha)$ and then, in the containment case, closing
the body inside its countably many defining open sets. Use the
recursion to obtain $T_\alpha$. Choose $x_\alpha\in[T_\alpha]$
agreeing with $g_\alpha$ at infinitely many coordinates.

Let $p_{n,a}\in P$ have value $a$ at $n$ and $\infty$ elsewhere.
Set
$$
 X=\{e(x_\alpha):\alpha<\omega_1\}
   \cup\{e(p_{n,a}):n,a\in\mathbb N\}.
$$
Take $Y\subseteq X$ and a $G_\delta$ set $G$ containing $Y$.
Choose $\alpha$ with $G_\alpha=G$. In the countable cover given
by $\mathcal D_\alpha$ discard the bodies missing $e^{-1}(G)$.
The images under $e$ of the remaining closures are compact
subsets of $G$ covering every $e(x_\beta)\in Y$ with
$\beta\ge\alpha$. Add the singletons of points of $Y$ coming
from earlier stages or from the $p_{n,a}$. This still gives a
[$\sigma$-compact](../properties/sigma-compact.md) set between
$Y$ and $G$. By the [hull criterion](hurewicz-g-delta-hulls.md)
$Y$ is Hurewicz.

*The covers.* In row $n$ take the clopen sets
$$
 U_{n,a}=\{e(x)\in X:x(n)\ne a\},\qquad a\in\mathbb N.
$$
The point $e(p_{n,a})$ misses just $U_{n,a}$ among all rows.
Hence all these sets are proper and distinct. Each point misses
at most one member of each row, so each row is a countable
$\gamma$-cover. Given a choice $U_{n,g(n)}$, take $\alpha$
with $g_\alpha=g$. The point $e(x_\alpha)$ misses infinitely
many distinct chosen sets. Thus the selection fails to be a
$\gamma$-cover. $\blacksquare$
