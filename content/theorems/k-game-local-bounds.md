---
name: A common compact bound on a nonempty open set
kind: general
concerns:
  properties: [t2, k1-space, strategically-k-menger, countable-pi-weight, compact]
status: lean
lean: TopologyByExample.CoverGames.Hausdorff.local_bound
---
## Statement

Let $X$ be a [Hausdorff](../properties/t2.md)
[$k_1$-space](../properties/k1-space.md) that is
[strategically $k$-Menger](../properties/strategically-k-menger.md).
Let $Z$ be nonempty compact Hausdorff with
[countable $\pi$-weight](../properties/countable-pi-weight.md).
Suppose $x_n\colon Z\to X$ are continuous and for each $z\in Z$
some compact set contains all the $x_n(z)$.

There is a nonempty open $V\subseteq Z$ and a single compact set
containing $x_n[V]$ for every $n$.

## Proof

Write $P=\mathbb N\times Z$, with $\mathbb N$ discrete, and
$f(n,z)=x_n(z)$. Call a set bounded if it is contained in a compact
set. Suppose that $f[\mathbb N\times V]$ is unbounded for every
nonempty open $V$ in $Z$. We will construct a binary tree of compact
sets in $X$. Some compact set will meet all the sets along any given
branch, yet none will meet the sets along an infinite antichain.

*Bounds on countable sets.* For any countable $S\subseteq X$ there
are compact sets $L_j$ such that for each compact $K$ some $L_j$
contains $K\cap S$. This is immediate for empty $S$. Otherwise
enumerate $S$ by $g\colon\mathbb N\to X$. The
[tree of finite responses](compact-bounds-strategic-sequences.md)
writes the family of $A\subseteq\mathbb N$ with $g[A]$ bounded as a
countable union of hereditary families of finite character. These are
closed in Cantor space, since a failure is witnessed by finitely many
indices. Thus the family is analytic. The strategy gives the
[$k$-Menger property](strategically-k-menger-implies-k-menger.md),
so the [criterion for analytic compact traces](compact-traces-analytic.md)
gives a countable cofinal sequence of sets $A_j$ in the family.
Choose $L_j$ bounding $g[A_j]$ and apply cofinality to $g^{-1}(K)$.

*Relations on tuples.* As a countable sum of copies of $Z$, the
space $P$ is locally compact Hausdorff of countable $\pi$-weight.
Take the [closed tests](k-cover-parameter-tests.md) $W_h$ for $f$.
By the bounds just proved, the
[lemma on open relations](k-game-stable-relations.md) applies.
Thus we can use [simultaneous extension](k-game-extending-tuples.md)
with its decreasing open relations $R^h_\alpha$.

For a tuple $s$ in $P$ and $p\in P$ we will impose the condition
$$
 s\in W_h\quad\Longrightarrow\quad
 \text{some }\alpha\text{ has }s\in R^h_\alpha
       \text{ and }(s,p)\notin R^h_\alpha.
$$
If all initial segments of an infinite sequence pass $W_h$, this
condition cannot hold for all sufficiently late extensions by the next
entry. The witnessing ordinal for the next extension would be strictly
smaller at every step.

*One level of the tree.* At depth $d$ let $J$ be the words of length
$d$ and take a strict upper bound $b$ for the finitely many integer
labels already assigned at earlier levels. For each $t\in J$ we will
choose a label $n_t\in\mathbb N$ and a nonempty open set $O_t$ in $Z$,
with closure inside its parent's open set. At the root use $Z$ in
place of the parent's set.

For all assignments $z_j\in\overline{O_j}$, $j\in J$, require the
displayed condition at each $t$ for $p=(n_t,z_t)$, every $h\leq d$
and every tuple of length at most $d$ of the form
$$
       ((k_1,z_{j_1}),\ldots,(k_r,z_{j_r})),
$$
where $k_i<b$ and the $j_i$ are distinct positions other than $t$.

Begin with the open product of the parents' sets in $Y=Z^J$.
Handle the positions successively, keeping a nonempty open set of
assignments on which the requirements already imposed hold. To
handle $t$, take a nonempty open product box inside the current set,
with factor $A_t$ at $t$. The finitely many tuple maps just described
are continuous and open on the compact Hausdorff, hence Baire, space
$Y$. They read distinct coordinates and attach fixed discrete labels.
Use simultaneous extension on the box and $\mathbb N\times A_t$,
whose image under $f$ is unbounded by hypothesis.

This gives a smaller nonempty open rectangle in $Y\times P$.
In its $P$ factor choose a nonempty open set of the form
$\{n_t\}\times V_t$. In the $Y$ factor take a nonempty open box
and replace its factor at $t$ by $V_t$. The assignments still lie in
the original box. The new condition holds because none of the tuple
maps reads position $t$. After all positions have been treated,
regularity of $Z$ gives a product of nonempty open sets $O_j$ whose
product of closures lies in the resulting open set. This completes the
level and allows the construction to continue.

*The compact sets.* For each word $t$ take
$$
   Z_t=\bigcap_{d\geq |t|}\ \bigcup_{\substack{|s|=d\\s\text{ extends }t}}
                  \overline{O_s},\qquad B_t=x_{n_t}[Z_t].
$$
Each union is finite, so $Z_t$ and $B_t$ are compact. Along any
branch the nested closures have a common point $z$. It belongs to
$Z_t$ for every prefix $t$, and a compact bound for the $x_n(z)$
meets all the corresponding $B_t$.

Now suppose a compact $K$ meets $B_t$ for infinitely many pairwise
incomparable words. Choose them as $t_i$ in order of strictly
increasing depth, discarding repetitions of depths. Take $z_i\in Z_{t_i}$
with $x_{n_{t_i}}(z_i)\in K$. Some $W_h$ accepts all tuples from
$f^{-1}(K)$. At the depth of $t_i$, each earlier $z_j$ lies in the
closure of an open set indexed by an extension of $t_j$ at this
depth. The positions are distinct and different from $t_i$ by
incomparability. The earlier labels are below the bound for the level
and $i\leq |t_i|$. Thus, as soon as $|t_i|\geq h$, the displayed
condition holds for the extension of the earlier tuple by
$(n_{t_i},z_i)$. This is the impossible infinite descent.

The space $X$ is [$k$-Lindelöf](k-menger-implies-k-lindelof.md),
so the [binary tree obstruction](k-cover-antichains.md) rules out
this family of compact sets. This proves the local bound.
$\blacksquare$
