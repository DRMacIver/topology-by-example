---
value: true
status: lean
lean: TopologyByExample.ScottLadder.rothberger
---
We show that from any sequence of open covers of $P$ one can
choose a member of each to cover all of $P$.

### Reducing to a family of roots

For families $A,B\subseteq P$ say that $A$ reduces to $B$ at
stage $n$ if every sequence $(x_i)_{i<\omega_1}$ in $A$ admits
a map $\phi:\omega_1\to\omega_1$ with $\phi(i)\ge i$ such that
either $x_{\phi(i)}$ is constant or
$$
x_{\phi(i)}=R\cup T_i,\qquad R\in B,\quad
\varnothing\ne T_i\in K_n,\qquad T_i\subseteq(i,\omega_1).
$$
The root $R$ is fixed as $i$ varies. Such changes of indices
can be composed, since passing to a later index preserves the bound
on the remainder.

Suppose $A$ reduces to $B$ and an open set $V$ contains $B$.
Then $A\setminus V$ is countable. Otherwise take a sequence of
distinct elements of $A\setminus V$ indexed by $\omega_1$.
The constant alternative is impossible. By the
[guessing property](index.md) some row consists entirely of the $T_i$.
The unions of $R$ with successive tails of this row belong to $P$.
They increase in the order of $P$ to $R$, since the blocks are
disjoint. As $R\in V$, some such union belongs to $V$. It contains
$R$ together with one of the $T_i$ as a subset, so $V$ contains
$x_{\phi(i)}$ by upward closure. This is a contradiction.

Consider the least class of families containing all countable
subfamilies of $P$ and closed under countable unions and reduction
to a family already in the class, at any fixed stage. Every family
in the class can be covered by selections. For a countable family
use one cover per member. For a countable union partition the sequence
into countably many infinite subsequences. For a reduction, use half
the covers to cover the roots. By the preceding paragraph only
countably many points are left for the other half.

### Finite unions of supports

Write $A*B=\{x\cup y:x\in A,\ y\in B\}$. The class just described
is closed under this operation. To see this, use induction on the
construction of $A$ and, for each $A$, on that of $B$. Countable
unions distribute over $*$, and a countable family reduces to the
empty family since every sequence in it has a cofinally repeated term.

For the reduction step let $A$ reduce to $A'$ and $B$ to $B'$.
Increase the two stages to their maximum $n$. For a sequence
$x_i\cup y_i$ first apply the reduction to $x_i$, then to the
corresponding $y_i$. If both become constant, so does their union.
Otherwise the remainder is the union of the nonempty remainders
and belongs to $K_n$, which is closed under finite unions.
The possible roots belong to
$$
(A'*B)\cup(A*B')\cup(A'*B').
$$
All three families belong to the class by the induction hypotheses
or are empty. This proves the assertion. Consequently the family of
all finite unions of members of any family in the class belongs to
it too.

### The stages of the construction

We prove inductively that each $K_n$ belongs to the class and
reduces to itself at stage $n$. For the latter property, finite unions
of supports present no difficulty. For a sequence of such unions
one can first fix the number of terms on a cofinal set of indices
and apply the individual reductions successively. The union of the
constant terms and the roots is again in the same stage, as is the
union of the remainders.

The family of singletons reduces to $\{\varnothing\}$ at stage zero.
Indeed, unless some singleton occurs cofinally, for every $i$ the
indices of terms meeting $[0,i]$ are bounded, by countability.
One can thus choose a later singleton wholly above $i$. This proves
both assertions for $K_0$ by taking finite unions.

Suppose they hold for $K_n$. We show that the family of tail unions
used in [forming $K_{n+1}$](index.md) reduces to $K_n$ at stage $n+1$.
Given a sequence of these tails, suppose none occurs cofinally.
Pass to a cofinal set of indices with the same starting position.
The row indices must be unbounded, since there are only countably
many tails below any countable ordinal.

Some block position in the tails takes uncountably many distinct
values. Otherwise all the blocks used would together be bounded
in $\omega_1$, contradicting cofinality of each row in its index.
Take the first such position. There are only countably many possible
earlier finite lists, so fix one for which that position still takes
uncountably many values. Pass to a subsequence of length $\omega_1$
with distinct blocks at that position. Apply the reduction of $K_n$
to itself to those blocks. The constant alternative is impossible.
Adjoin the earlier fixed blocks to the root. At each index $i$
the nonempty remainder above $i$ can be enlarged by the union of
all subsequent blocks, since those blocks lie entirely above it.
This enlarged remainder belongs to $K_{n+1}$, as required.

The old family $K_n$ and the new tails therefore both belong to
the class and reduce to $K_{n+1}$ at stage $n+1$. Their union has
the same properties, since one of the two alternatives occurs
cofinally. Taking finite unions completes the induction. Finally
$P=\bigcup_n K_n$ belongs to the class, proving the assertion.
$\blacksquare$
