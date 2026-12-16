---
value: true
status: lean
lean: instance
---
## Proof

*Connectedness.* Let $S\subseteq X$ contain every child of each of its
vertices, and suppose $\{i:a_i\in S\}$ is large. For any nonempty clopen
$V\subseteq S$, choose $w\in V$. The indicator of $V$, pulled back by
$r_w$ to $r_w^{-1}(S)$, preserves limits of sequences from $B$ converging
to points of $r_w^{-1}(S)$ by the definition of the topology. It therefore
[extends to a continuous binary function](../../theorems/sequential-bridge-extension.md)
on $P$. This function takes value $1$ at $p$, so it takes value $1$ on
some basic neighbourhood of $p$.

For each coordinate $A$ the set of $i$ such that $e_i(A)=p(A)$ is large,
being whichever of $A$ and its complement belongs to $\mathcal F$.
Taking the intersection for the finitely many specified coordinates,
then intersecting with $\{i:a_i\in S\}$, shows that $a_i\in V$ for a large
set of $i$. Two large sets intersect, so $S\setminus V$ cannot also be
nonempty. This proves connectedness of $S$, in particular of $X$.

*Deleting a large family of apexes.* Let $D\subseteq I$ be large and
delete all $a_i$ with $i\in D$, leaving an open subspace $R$ since
all children remain. We show that continuous binary functions on $R$
distinguish its points.

Give the apexes arbitrary binary labels. At a vertex $w$ whose label is
already fixed, choose a continuous binary function on $P$ taking that
value at $p$ and the label of $a_i$ at $e_i$ for $i\notin D$. Such a
function always exists. Take the projection onto the coordinate $A$
whose elements outside $D$ are exactly the surviving indices labelled
$1$. Include all of $D$ in $A$ if $w$ has label $1$, and none of $D$
otherwise. Then $p(A)$ has the prescribed value. Use the chosen function
to label the children of $w$ and continue through all finite stages.
These choices give a continuous function on $R$. In fact, at any point
of $R$, each sequence in the definition of the topology has eventually
the label of its limit, since the continuous function on the corresponding
copy agrees with all labels there except possibly at deleted marks.

This procedure distinguishes any two surviving apexes. For any other pair
choose a child $r_v(x)$ of greatest depth in the pair. Give all earlier
levels label $0$, using constant zero functions. At the next level use
constant zero functions except at $v$, where a clopen neighbourhood of $x$
in $P$ misses $p$ and every $e_i$. Indeed, membership in $B$ is witnessed
by agreement on two complementary coordinates, which is a clopen condition.
If the other point is a child of $v$, intersect this neighbourhood with
a cylinder distinguishing $x$ from the other child. Use the indicator
of the resulting neighbourhood to label the children of $v$. Extend
to all later levels as above. The resulting function distinguishes the
two points, so every connected subset of $R$ has at most one point.

*Biconnectedness.* Every connected subset of $X$ with two distinct points
contains $a_i$ for a large set of indices. Otherwise the complementary
indices would form a large set whose deletion leaves this connected
subset intact. Thus two such connected subsets must meet, so cannot
partition $X$. $\blacksquare$
