---
name: 'Which mixed weak powers admit a group structure?'
order: 6
status: lean
lean: TopologyByExample.WeakProduct.Switch.group_iff
---
## Statement

The space $M(G,I,L)$ [admits a compatible group structure](../../../properties/admits-topological-group-structure.md)
if and only if $|L|=|I|$.

## Proof

*Constructing the group when $|L|=|I|$.* Partition $I$ into
$|I|$ blocks, each indexed by $\mathbb N$ and containing
infinitely many points of $L$. Indeed split $L$ into two sets
of size $|I|$, identify the first with $I\times\mathbb N$, and
identify its complement in $I$ with $I\times\mathbb N$ as well.
Interleave the two enumerations in each block.

For each $x$ record a bit at every coordinate, indicating whether
it is active. In each block list the active entries in order,
omitting every $\star$. Each list is infinite since only finitely
many bits differ from the pattern $\chi_L$. The lists together
have only finitely many nonidentity entries. This yields a map
$$
M(G,I,L)\longrightarrow
\sigma_{\chi_L}(\{0,1\}^I)\times\sigma_1(G^{I\times\mathbb N}),
$$
where $\sigma$ denotes the [weak product](../../../theorems/weak-products-normality.md).
To recover the tuple, fill the active positions from the lists,
using $\star$ elsewhere. Only a changed bit or a nonidentity
entry can give a deviation from the centre, so this is a
two-sided inverse.

For a fixed tuple, finding any prescribed entry of a list requires
only finitely many bits in its block, up to and including the
position of that entry. Those bits are locally constant, so the
chosen coordinate is locally fixed. Conversely an active position's
index in the list is determined by the bits up to that position.
Both maps are therefore continuous. Both weak products
[admit group structures](../../../theorems/weak-products-group-structure.md),
using addition modulo two on the discrete pair.

*Necessity of $|L|=|I|$.* Suppose $|L|<|I|$. If $L$ is finite,
the all-$\star$ tuple belongs to the space. Its
[component](components.md) is a singleton, while varying one
active entry over $G$ gives a connected subset of more than one
point. Translations of a topological group cannot take one type
of component to the other.

Now let $L$ be infinite and suppose there is a compatible group
law with identity $q$. Define $d(x,y)=x^{-1}y$ for this law.
At most $|L|$ coordinates are active at $q$ since $S(q)$ is
finite. At each such coordinate $j$ take a countable neighbourhood
base of $q_j$ in $Z$. For each member $U$ of this base,
continuity at $(b,b)$ gives a finite set of coordinates such
that if $x,y$ agree with $b$ there then $d(x,y)_j\in U$.
The union of all these finite sets has size at most $|L|$.

Choose $i$ outside the union and let $x(t)$ agree with $b$
except that $x(t)_i=t\in G$. For each $t$, the point
$d(x(1),x(t))$ agrees with $q$ at every coordinate active at $q$,
since it passes all the corresponding neighbourhood tests.
These points form a connected set containing $q$, so they also
agree with $q$ at every inactive coordinate by the
[component criterion](components.md). Thus $x(t)=x(1)$ for
every $t$, contradicting nontriviality of $G$. $\blacksquare$
