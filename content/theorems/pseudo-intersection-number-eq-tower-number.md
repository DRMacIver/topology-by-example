---
name: 'The pseudo-intersection number equals the tower number'
kind: general
status: lean
lean: TopologyByExample.CardinalCharacteristics.pseudoIntersectionNumber_eq_towerNumber
references:
  - source: malliaris-shelah-2015-cofinality
    locator: 'Theorem 14.1'
  - source: ulrich-2018-streamlined
    locator: '§§2–4, especially Theorem 4.5'
    note: 'The argument below uses finite sets of choices and successive pseudo-intersections.'
---
## Statement

The [pseudo-intersection number](../axioms/pseudo-intersection-number-continuum.md)
and the [tower number](../axioms/tower-number-aleph-one.md) satisfy
$\mathfrak p=\mathfrak t$.

## Proof

Every tower has the strong finite intersection property, since the last set
in a finite subfamily is almost contained in the others. Thus
$\mathfrak p\le\mathfrak t$. Suppose for a contradiction that
$\mathfrak p<\mathfrak t$. We will construct a gap between two families
of integer-valued functions and then rule it out by colouring pairs of
indices. Identify each cardinal with its initial ordinal.

### Two selection rules

We work on an infinite set $I\subseteq\mathbb N$. An inequality between
functions on $I$ holds *eventually* if it holds off a finite subset of $I$.
Write $f\le^*g$ and $f<^*g$ for the corresponding comparisons. We may
*thin* $I$ by replacing it with an infinite almost subset, retaining all
eventual conclusions. Extend functions to omitted indices by zero, so positions in
the interval from $0$ to $n$ remain valid.

A well-ordered, almost decreasing sequence of infinite subsets of a
countably infinite set, of length less than $\mathfrak t$, has an infinite
pseudo-intersection. Indeed, keep just the first representative of each
class modulo finite differences. Failure would give a tower. Consequently a
recursion of fewer than $\mathfrak t$ successive thinnings can continue
at limit stages and has a common final thinning. In particular, for fewer
than $\mathfrak t$ comparisons we can decide each one eventually, by
keeping an infinite set on which that comparison holds or one on which
it fails.

Suppose there is a nonempty finite set of possible choices at each $n\in I$ and
requirements on the choice at $n$. A simultaneous selection on a thinning
means that each requirement holds eventually there, with its own finite
exceptional set. Two hypotheses suffice separately.

1. There are fewer than $\mathfrak p$ requirements and any finite list
   can be met simultaneously at every sufficiently large $n\in I$.
2. The requirements are indexed by a well-order of cardinality less than
   $\mathfrak t$. Each is eventually satisfiable and for each earlier
   and later pair, the later requirement eventually implies the earlier.

For each requirement take the set of pairs $(n,x)$ where $x$ is an allowed
choice at $n$ meeting it. In the first case these sets have the strong finite
intersection property. In the second they are infinite and almost decreasing
since each index has only finitely many choices. An infinite pseudo-intersection
therefore exists in either case. Its projection gives infinitely many indices,
and keeping one pair at each of these gives the selection. When there are no
requirements, choose arbitrarily at each index.

### Constructing the gap

Choose a family witnessing $\mathfrak p$ and include all the tails of
$\mathbb N$. Enumerate the resulting family as $(F_i)_{i<\mathfrak p}$.
Indeed $\mathfrak p$ is uncountable by applying the
[diagonal pseudo-intersection theorem](diagonal-pseudo-intersection.md)
to the finite intersections of any countable family with the strong finite
intersection property. On no infinite set of indices can a sequence of
natural numbers belong eventually to each $F_i$. The tails would make
its range infinite, giving a pseudo-intersection.

*Building words.* At index $n$ use the positions $0,\dots,n$ and letters
from the same set. At stage $i<\mathfrak p$ choose a word occupying the
interval $[b_i(n),n]$. Require the following eventually, for each fixed
earlier stage and each fixed natural number $k$.

* The left endpoint $b_i(n)$ exceeds $k$ and its letter belongs to $F_i$.
* For $j<i$ we have $b_i(n)<b_j(n)$. The new word agrees with the old word
  on $[b_j(n),n]$, and every letter in $[b_i(n),b_j(n)]$ belongs to $F_j$.

There are fewer than $\mathfrak p$ requirements at this stage.
To meet finitely many, take the word at the greatest earlier stage
mentioned and prepend one letter from $F_i$ and all the finitely many
specified $F_j$. Such a letter can be fixed in advance and is eventually
at most $n$. The old left endpoint eventually leaves room for this
extra letter and all the specified bounds. When no earlier stage is
mentioned, take a single letter at position $n$. The first selection
rule now applies. Take common thinnings at limit stages and after the
whole recursion, using $\mathfrak p<\mathfrak t$.

The requirement that a full word agree with the word at stage $i$ on
its interval is eventually implied by each later such requirement.
The second selection rule gives full words $w_n$ on one more thinning.
For $i\le j$, all letters of $w_n$ on $[b_j(n),b_i(n)]$ eventually
belong to $F_i$.

*The two sides.* Put
$$
a_i(n)=\max\bigl(\{0\}\cup\{r\le b_i(n): w_n(r)\notin F_i\}\bigr).
$$
For any $i,j$ take a stage $k$ beyond both. Eventually $b_k(n)>0$
and all positions from $b_k(n)$ through $b_i(n)$ carry letters in $F_i$.
Hence $a_i<^*b_k<^*b_j$. Yet on no infinite thinning can a function $z$
satisfy
$$
a_i<^* z\le^* b_i\qquad(i<\mathfrak p).
$$
Such a function would make $w_n(z(n))$ belong eventually to every $F_i$.

Thin once more to decide all comparisons $a_i\le a_j$ eventually.
There are only $\mathfrak p$ of them. Thus the lower endpoints are
linearly ordered up to eventual equality, and failure of $a_i\le^*a_j$
implies $a_j<^*a_i$.

### The cofinality of the lower side

Let $\kappa$ be the least size of a cofinal family of lower endpoints
under $\le^*$. A finite cofinal family would have a largest member up
to eventual equality. Adding one to it would fill the gap.

If $\kappa=\mathfrak p$, choose recursively a lower endpoint $d_i$ strictly
above $a_i$ and all $d_j$ for $j<i$ eventually. Those fewer than $\mathfrak p$
members are not cofinal, so the decided comparisons allow this choice.
The intervals $(d_i(n),b_i(n)]$ are eventually nonempty and eventually
nested for each pair. The second selection rule would again fill the gap.
Thus $\aleph_0\le\kappa<\mathfrak p$.

Fix a cofinal family $(c_\xi)_{\xi<\kappa}$ of lower endpoints. For each
$\eta<\kappa$ choose a lower endpoint $d_\eta$ strictly above each $c_\xi$
with $\xi\le\eta$ eventually, using minimality of $\kappa$.

### Assigning values to the upper endpoints

For $i<j<\kappa^+$ colour $(i,j)$ by $e_j(i)$, where $e_j:j\to\kappa$
is an injection. Put $q_{ij}=d_{e_j(i)}$ for these pairs and set the
other $q_{ij}$ to zero for $i,j<\mathfrak p$. In particular
$q_{ij}\le^*b_k$ for all $i,j,k$.

We claim that after thinning there are functions $x_i$ for $i<\mathfrak p$
such that
$$
x_i\le^*b_j,\qquad q_{ij}\le^*\max(x_i,x_j)
\qquad(i,j<\mathfrak p).
$$
The key is to leave enough choices for stages still to come.

At index $n$ a table $t$ assigns to each position in $\{0,\ldots,n\}$ a
value in that same set. Abbreviate $b_j(n)$ to $b_j$ and $q_{jk}(n)$ to
$q_{jk}$ for the next construction. At stage $i$ select a set $K_i(n)$
of tables. Require $K_i(n)\subseteq K_j(n)$ eventually for each $j<i$.
For every finite $E\subseteq i+1$ containing $i$ require eventually both
of the following.

1. All tables in $K_i(n)$ satisfy
   $$
   t(b_j)\le b_i\quad(j\in E),\qquad
   q_{jk}\le\max(t(b_j),t(b_k))\quad(j,k\in E).
   $$
2. Every prescription satisfying these inequalities at the positions
   $b_j$ for $j\in E$, together with arbitrary values at all positions
   below $b_i$, is realised by a table in $K_i(n)$.

*Finite satisfiability.* Merge the finitely many mentioned indices into
one set $E$ including $i$. Eventually their positions are distinct, all
at least $b_i$, and the finitely many $q_{jk}$ in question are at most
$b_i$. If $E=\{i\}$, use all tables satisfying the displayed inequalities.
Otherwise let $h$ be the largest index in $E$ below $i$. Restrict $K_h(n)$
to the tables satisfying the displayed inequalities for $E$. This retains
the required inclusions. For a prescribed assignment on $E$, the old
positions satisfy the old inequalities for $E\setminus\{i\}$ since
$b_i<b_h$. The new position $b_i$ and all smaller positions were free in
the second requirement at stage $h$. Hence the restriction realises every
allowed prescription. It does so also for each smaller set of indices
containing $i$, since we can put $b_i$ at all the extra positions. Every
pair involving an extra position then meets its lower bound.

At stage $i$ there are fewer than $\mathfrak p$ requirements, since there
are at most $\max(\aleph_0,|i|)$ finite subsets of $i+1$. Apply the first
selection rule to the finitely many possible sets of tables. Thin at limits
and at the end as before. Each $K_i(n)$ is eventually nonempty by the
singleton requirement, and these sets are eventually decreasing for each
pair of stages. The second selection rule gives tables $t_n$ eventually
in every $K_i(n)$. Put $x_i(n)=t_n(b_i(n))$. Applying the inequalities at
a stage beyond the indices in question proves the claim, since the upper
endpoints decrease eventually.

### The colouring contradiction

Decide all comparisons $x_i\le c_\xi$ on a final thinning. There are at
most $\mathfrak p$ of them. Each $i$ has some label $\xi<\kappa$ with
$x_i\le^* c_\xi$, since otherwise $x_i$ would be strictly above the
cofinal family eventually, filling the gap.

Among the first $\kappa^+$ indices, $\kappa^+$ have the same label $\xi$.
Choose one of these, $j$, with at least $\kappa$ earlier indices of that
label. Since $e_j$ is injective and $|\xi|<\kappa$, some such $i<j$ has
$e_j(i)\ge\xi$. Thus
$$
c_\xi<^* d_{e_j(i)}=q_{ij}\le^*\max(x_i,x_j)\le^*c_\xi,
$$
a contradiction. This rules out $\mathfrak p<\mathfrak t$. $\blacksquare$
