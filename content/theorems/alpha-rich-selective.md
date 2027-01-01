---
name: 'Hereditary $S_1(\Gamma,\Gamma)$ with arbitrarily large finite coordinates under CH'
kind: general
concerns:
  spaces: [real-line, opc-discrete-naturals]
  operators: [one-point-compactification]
axioms: [ch]
status: lean
lean: TopologyByExample.RichTrees.exists_selective
---
## Statement

Let $L=\mathbb N\cup\{\infty\}$ be the
[one-point compactification of the discrete natural numbers](../spaces/opc-discrete-naturals/index.md).
Assume the [continuum hypothesis](../axioms/ch.md). There exist
a set $X\subseteq\mathbb R$ and a continuous map
$r:X\to L^{\mathbb N}$ with the following two properties.

* Every subspace of $X$ satisfies
  [$S_1(\Gamma,\Gamma)$](selection-principles.md). Given a
  sequence of open [$\gamma$-covers](gamma-and-omega-covers.md)
  one can choose a member from each cover so that the selected
  family is a $\gamma$-cover.
* For every $g:\mathbb N\to\mathbb N$ there is $z\in X$ such
  that for infinitely many $n$ we have $r(z)(n)=a$ for some
  $a\in\mathbb N$ with $a\ge g(n)$.

## Proof

We use the [rich trees and fusion argument](alpha-rich-hurewicz.md)
on $P=L^{\mathbb N}$, with the weaker requirement that good
nodes have infinitely many natural successors. Write $[T]$ for
the body of a tree and $C_v$ for the set of sequences beginning
with $v$. We first obtain a common set of indices for a whole
tree of branches. A single ultrafilter will then allow selections
for countably many trees at once.

*One sequence of open sets.* Suppose $T$ is rich and $V_m$ are
open in $P$, with each branch of $T$ in $V_m$ for all sufficiently
large $m$. Fix a frame fitting $T$. We claim that for all
sufficiently large $m$ there is a refinement preserving the frame
whose body lies in $V_m$. The refinement may depend on $m$.

Work up the frame. At a leaf choose a branch through it. For
all sufficiently large $m$ the branch belongs to $V_m$, so
restricting through a long enough prefix gives the claim. At
an unmarked internal node keep only the recorded children. The
inductive conclusion holds for all of them simultaneously once
$m$ is sufficiently large, since there are only finitely many.

At a marked node $s$ with cutoff $k$, again take $m$ large
enough for all recorded children and refine them by induction.
Let $R$ be the resulting tree of tails after $s\infty$. Given
$v\in R$, take a branch $y$ of $R$ through $v$. Since
$s\infty y\in V_m$, there is a longer prefix $v'$ of $y$ such
that
$$
 saz\in V_m\qquad\text{for every }z\in C_{v'}
                    \text{ and every sufficiently large }a\in\mathbb N.
$$
Indeed, a basic neighbourhood restricts the coordinate just
after $s$ to a cofinite neighbourhood of $\infty$ and restricts
only finitely many later coordinates. By goodness $sav'\in T$
for all sufficiently large $a$ with $sa\in T$.

Copy these extensions after $sa$ as in the tree argument,
including the threshold for the displayed inclusion in the
threshold for each $v$. Thus at each sufficiently large $a\ge k$
with $sa\in T$ we have finitely many words $v'$ whose prefixes
include all frame words after $s\infty$. Each $v\in R$ occurs as a prefix
eventually. Restrict at $sa$ to the subtrees through these words.
Discard the finitely many remaining unrecorded children. This
leaves infinitely many natural successors and preserves both
goodness and the frame. All the new branches lie in $V_m$,
proving the claim.

*Countably many sequences.* Fix the embedding
$e:P\to\mathbb R$ from the tree argument. For an array
$O=(O_{n,m})_{n,m\in\mathbb N}$ of open sets of reals put
$$
 G_O=\bigcap_n\bigcup_j\bigcap_{m\ge j}e^{-1}(O_{n,m}).
$$
This is Borel. Suppose $[T]\subseteq G_O$ and $B\subseteq\mathbb N$
is infinite. At step $j$ of fusion enlarge the frame and use
the preceding claim with
$$
 V_m=\bigcap_{n\le j}e^{-1}(O_{n,m}).
$$
Every current branch is eventually in $V_m$ since only finitely
many rows occur. Choose $m_j\in B$ strictly increasing with $j$,
large enough to refine the tree into $V_{m_j}$ preserving
the enlarged frame. The resulting rich subtree $U$ satisfies
$$
 [U]\subseteq e^{-1}(O_{n,m})
 \quad\text{for each }n\text{ and all but finitely many }
 m\in B'=\{m_j:j\in\mathbb N\}.
$$

*A common ultrafilter.* For each pair $(T,O)$ with $T$ rich
and $[T]\subseteq G_O$ take the family of all infinite $B'$ for
which such a refinement $U$ exists. Each family is dense under
inclusion by the preceding paragraph. There are at most continuum
many pairs, since finite words form a countable set and an array
of open sets can be coded by a subset of $\mathbb N$ using a
countable base. Under CH
[the tower number equals the continuum](ch-implies-tower-number-continuum.md).
The [dense family theorem](tower-number-dense-families.md)
therefore gives a free
[ultrafilter](../glossary/filter-and-ultrafilter.md) $p$ on
$\mathbb N$ meeting every one of these families.

For each array $O$ let $\mathcal D_O$ consist of the rich trees
$U$ whose bodies miss $G_O$ or satisfy
$$
 \{m:e([U])\subseteq O_{n,m}\}\in p\qquad\text{for every }n.
$$
Here $e([U])$ is the image of the body of $U$. This family
is dense among rich trees. First decide the Borel set $G_O$
as in the [tree argument](alpha-rich-hurewicz.md). If the
resulting body lies in $G_O$, use a member $B'$ of $p$ from
the family for this tree and array. The refinement it supplies
satisfies the display since removing finitely many points from
$B'$ leaves a member of $p$.

*The set of reals.* By CH list all pairs $(O,g)$ of an array
and a function $g:\mathbb N\to\mathbb N$ as
$(O^\alpha,g_\alpha)_{\alpha<\omega_1}$, where
[$\omega_1$](../glossary/ordinal-and-cofinality.md) is the first
uncountable ordinal. Use the
[recursion on rich trees](alpha-rich-hurewicz.md) for the
families $\mathcal D_{O^\alpha}$. It gives trees $T_\alpha$
such that for each $\alpha$ countably many bodies from
$\mathcal D_{O^\alpha}$ cover all $[T_\beta]$ with
$\beta\ge\alpha$. Choose $x_\alpha\in[T_\alpha]$ with finite
values at least $g_\alpha(n)$ at infinitely many coordinates
$n$, using successive good extensions. Take
$$
 X=\{e(x_\alpha):\alpha<\omega_1\},\qquad r(e(x_\alpha))=x_\alpha.
$$
The inverse of the embedding on its image is continuous, so
$r$ is continuous. The listing of the functions gives the
required coordinate property.

*Selection on each subspace.* Fix $Y\subseteq X$ and a sequence
of open $\gamma$-covers of $Y$. Take a sequence of distinct
members of each cover and write them as $Y\cap O_{n,m}$ for
open $O_{n,m}\subseteq\mathbb R$. Each point of $Y$ belongs
to all but finitely many entries in each row, so
$e^{-1}(Y)\subseteq G_O$. Choose $\alpha$ with $O^\alpha=O$.

Cover $Y$ by the singletons of its points from earlier stages
and the sets $Y\cap e([U])$ from the countable cover at stage
$\alpha$. For every piece $E$ of this cover and every $n$,
$$
 \{m:E\subseteq O_{n,m}\}\in p.
$$
For singletons the set is cofinite. For the other pieces the
assertion follows from membership in $\mathcal D_O$, since a
body missing $G_O$ gives an empty piece.

Assign distinct natural numbers to the pieces. At row $n$ choose
$m$ so that $O_{n,m}$ contains every piece numbered at most $n$.
Such indices form a member of $p$ by finite intersection.
The chosen relative open sets contain each point of $Y$ eventually.
They are proper and have infinite range, since otherwise one of
them would recur infinitely often and omit a point infinitely
often. Their range is therefore a $\gamma$-cover. $\blacksquare$
