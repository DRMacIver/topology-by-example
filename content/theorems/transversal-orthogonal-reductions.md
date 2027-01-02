---
name: 'Reducing coanalytic sets to an orthogonal by a labelled tree'
kind: general
concerns:
  spaces: [baire-space]
status: lean
lean: TopologyByExample.Alpha.Transversal.Separation.TreeWitness.hard
---
## Statement

Let $\mathcal I$ be a family of subsets of a set $D$. Suppose it
has a [tree witness](transversal-orthogonal-labelling.md).
Thus distinct labels $d_s\in D$ on the finite strings of natural
numbers put each branch in $\mathcal I$ and test well-foundedness
of trees by membership of their label sets in $\mathcal I^\perp$.

Every [coanalytic](../glossary/analytic-and-projective-sets.md)
subset $A$ of [Baire space](../spaces/baire-space/index.md)
$P=\mathbb N^{\mathbb N}$ admits a
[continuous reduction](transversal-orthogonal-complete.md)
to $\mathcal I^\perp$. In other words, there is a continuous map
$g\colon P\to 2^D$ with
$$
 x\in A\quad\Longleftrightarrow\quad g(x)\in\mathcal I^\perp.
$$
Here $2^D$ carries the product topology.

## Proof

*Coding the complement by branches.* Choose a closed set
$H\subseteq P\times P$ projecting onto $P\setminus A$ in the
first coordinate. For a nonempty analytic complement use
$H=\{(h(y),y):y\in P\}$ for a continuous parametrisation $h$
of the complement. For an empty complement take $H=\emptyset$.

For $x\in P$ put a string $s$ of length $n$ in $T_x$ if some
$(u,v)\in H$ has
$$
 u\mathbin{\upharpoonright}n=x\mathbin{\upharpoonright}n,
 \qquad v\mathbin{\upharpoonright}n=s.
$$
This condition passes to initial segments, so $T_x$ is a tree.
Every $(x,y)\in H$ gives a branch $y$ through $T_x$. Conversely,
a branch $y$ implies that every basic neighbourhood of $(x,y)$
meets $H$, by taking $n$ large enough to include the coordinates
it specifies. Thus $(x,y)\in H$ since $H$ is closed.

*Reading the tree in $2^D$.* Set $g(x)=\{d_s:s\in T_x\}$.
Membership of $s$ in $T_x$ depends only on the first $|s|$
digits of $x$. Each coordinate of $g$ is either constantly zero
or given by one such clopen test, since the labels are distinct.
Hence $g$ is continuous. By the defining property of the labels,
$$
 g(x)\in\mathcal I^\perp
 \quad\Longleftrightarrow\quad T_x\text{ has no branch}
 \quad\Longleftrightarrow\quad x\in A.
$$
$\blacksquare$
