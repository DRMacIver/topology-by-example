---
name: 'Simultaneous approximation on finitely many rows'
order: 4
status: lean
lean: TopologyByExample.PengWuPowers.simultaneous
---
## Statement

Let $A$ and $B$ be families of strictly increasing tuples in
$\omega_1$ of fixed finite lengths $p$ and $q$ respectively, with
$q>0$. In each family there are tuples lying wholly above any
given countable ordinal. Fix $v_j\in D^n$ for $j<q$ and open sets
$U_i\subseteq\mathbb R^n$ for $i<p$. Suppose that for each
$a\in A$ and $i<p$ the span of $\{v_j(a_i):j<q\}$ meets $U_i$.

There are $a\in A$ and $b\in B$ with every $a_i<b_0$ such that
$$
 \sum_{j<q} w_{b_j}(a_i)v_j(a_i)\in U_i\qquad(i<p).
$$

## Proof

Use the repetition of finite trace patterns in the
[oscillation argument](consecutive.md), now for finite rows and columns.
Extending the columns by a common tail makes the last comparison
in each row independent of the column. Repeating this array gives
cofinal subfamilies with fixed differences
$d_{ij}=o(a_i,b_j)-o(a_i,b_0)$ whenever the rows precede the columns.

In each subfamily choose a tuple whose real parameters recur
arbitrarily closely and arbitrarily high. For rows record the
frequencies and the evaluated coefficient vectors, and for
columns the phases and shifts. These parameter spaces have
countable bases. The union of all basic sets with bounded
preimages still has bounded preimage.

At these parameter values introduce independent variables $x_{ir}$
for the phases $t_{a_i,r}o(a_i,b_0)$ modulo one of the ordered
tuples we seek. For fixed $i,r$ the offsets
$t_{a_i,r}d_{ij}+s_{b_j}$ are distinct modulo one by independence.
In row $i$ assign the $n$ frequencies to columns whose vectors
span the indicated space, allowing repetitions. Move each
$x_{ir}$ to the pole for its assigned column. All unassigned
terms at that frequency have limits. Their combined limit with
the vertical shifts lies in the span. Write the difference from
this limit to a chosen target in $U_i$ as a linear combination of
the assigned vectors. Each assigned wave can take the required
coefficient arbitrarily close to its pole, since
$\sin(1/u)/u$ takes every real value arbitrarily near $0$ on
the right. With zero frequencies the span is zero and there is
nothing to adjust.

Thus phases away from all poles give sums in the required open
sets. By continuity we can restrict the parameters to small
neighbourhoods of the chosen tuples, still retaining cofinal
families, and take a single open box of phases that works for
all these parameters.

For each row tuple the vector of its frequencies generates a
dense positive orbit in the torus by Kronecker’s theorem.
Compactness gives a finite bound on the number of consecutive
steps needed to hit the box from any starting point. Thin the
rows to make this bound uniform. The oscillation theorem for
finite row tuples gives a row tuple and a chain of later column
tuples of this length, increasing the counts in the first
column by one at every row at each step. The phase vector
therefore enters the box, as required. $\blacksquare$
