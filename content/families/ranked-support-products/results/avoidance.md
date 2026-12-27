---
name: 'Avoiding sparse sets in finite tuples'
order: 1
status: lean
lean: TopologyByExample.RankedSupports.Power.avoid
---
## Statement

In each of $m$ positions use an admission rule. Let $F$ be a
family of $m$-tuples of labels admitted in the respective positions.
There is a countable set $C$ of labels with the following property.
If $F$ contains a tuple entirely outside $C$, then for every
choice of finitely many sparse sets in each position, with arbitrary
bounds, some tuple of $F$ lies entirely in $C$ and avoids all
the chosen sets in their respective positions.

## Proof

First consider any subfamily $B\subseteq F$. Build a countable
set $M$ closed under supports and the following choices. For any
finite set $K\subseteq M$ and any pattern of zeros and ones on $K$
in each position, choose a tuple of $B$ realising the pattern and
having all entries outside $K$, if one exists. Put all its entries
in $M$. This construction takes countably many steps, since each
choice depends on only finitely many labels already present.

If $t\in B$ lies entirely outside $M$, replace the support of each
$t_i$ by its intersection with $M$, keeping the rank. The resulting
labels $b_i$ are admitted, since shrinking a support preserves either
rule. For any finite test $K$ there is a tuple of $B$ in $M$ with
all entries outside $K$ matching the points $x_{b_i}$ on $K$.
Indeed, apply the choice rule to $K\cap M$ using the pattern of $t$.
Outside $M$ all the resulting supports are empty.

For each countable ordinal $\theta$ partition $F$ according to the
tuple of ranks cut off at $\theta$, that is, by the values
$\min(r(t_i),\theta)$. There are countably many classes. Form
$M_\theta$ by taking the union of the sets $M$ for these classes
and adjoining the entries of one tuple of labels $b_i$ as above for
each class admitting such a choice. Now close a countable set $C$
under adjoining $M_0$ and each $M_{r(d)}$ for $d\in C$. Again
countably many steps suffice.

Suppose $F$ has a tuple outside $C$ in every position. Given the
finite list of bounds for the sets to be avoided, choose $\theta$
equal to zero or the rank of a member of $C$, large enough to dominate
all listed bounds reached by ranks in $C$. In the partition for this
$\theta$, use the class of the outside tuple. Since $M_\theta\subseteq C$,
there is a tuple of approximated labels $b_i$ for this class.

Consider a sparse set $P$ with bound $\rho$ in position $i$.
If $r(b_i)\ge\rho$, then $\rho\le\theta$, so the whole class has
rank at least $\rho$ in position $i$ and avoids $P$ there. If
$r(b_i)<\rho$, choose a finite test about $x_{b_i}$ meeting only
finitely many labels of $P$ and enlarge the test by those labels.
Combine all these tests. The simultaneous approximation above
matches them and avoids all labels used in them. It is the desired
tuple. $\blacksquare$
