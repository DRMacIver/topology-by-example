---
name: A pairing of the absolute of the Cantor set
status: lean
lean: TopologyByExample.PairedCompact.exists_partner
order: 2
---
## Statement

Let $Z$ be the [absolute of the Cantor set](../index.md). There is a map $\sigma:Z\to Z$ with $\sigma\circ\sigma=\mathrm{id}$ such that for all injective sequences $a,b:\mathbb N\to Z$ there are a free ultrafilter $u$ on $\mathbb N$ and a point $z\in Z$ such that $a$ converges to $z$ and $b$ converges to $\sigma(z)$ along $u$.

## Proof

The space $Z$ has [at most $2^{\mathfrak c}$ points](../../../theorems/iliadis-absolute-cardinality.md). It is infinite, so it contains the terms of a discrete sequence. By the claim in the proof on [limits along ultrafilters](limits.md) the limits of this sequence along the $2^{\mathfrak c}$ ultrafilters on $\mathbb N$ are different. Thus $Z$ has exactly $2^{\mathfrak c}$ points. So there are at most $(2^{\mathfrak c})^{\aleph_0}=2^{\mathfrak c}$ pairs $(a,b)$ of injective sequences. We enumerate them with a well-ordered index set all of whose proper initial segments have fewer than $2^{\mathfrak c}$ elements. By recursion we choose for the pair $(a^i,b^i)$ points $z_i,w_i$ that are the limits of $a^i$ and $b^i$ along one free ultrafilter, such that $z_i$ and $w_i$ are different from all $z_j$ and $w_j$ with $j<i$. This is possible by the theorem on [limits outside small sets](limits.md). Now the sets $\{z_i,w_i\}$ are pairwise disjoint. Let $\sigma$ interchange $z_i$ and $w_i$ for every $i$ and fix all other points. If $a$ and $b$ are injective sequences, then $(a,b)=(a^i,b^i)$ for some $i$, and $z=z_i$ has the required property. $\blacksquare$

The map $\sigma$ has the two properties that are required in the definition of the [space of pairs](../index.md).

*Pairs in given open sets.* Let $U,V\subseteq Z$ be open and nonempty. There are nonempty open sets $U',V'$ with $\overline{U'}\subseteq U$ and $\overline{V'}\subseteq V$. They are infinite, since $Z$ has no isolated points. Choose injective sequences $a$ in $U'$ and $b$ in $V'$. There is a point $z$ such that $a$ converges to $z$ and $b$ converges to $\sigma(z)$ along a free ultrafilter, and we have $z\in\overline{U'}\subseteq U$ and $\sigma(z)\in\overline{V'}\subseteq V$.

*Arbitrary sequences.* Let $a:\mathbb N\to Z$ be a sequence. If $a$ takes some value $z$ infinitely often, let $u$ be a free ultrafilter that contains the set of all $n$ with $a_n=z$. Then $a_n\to z$ and $\sigma(a_n)\to\sigma(z)$ along $u$. Otherwise $a$ takes infinitely many values, and there is an injective map $k:\mathbb N\to\mathbb N$ such that $a\circ k$ is injective. Then $\sigma\circ a\circ k$ is also injective. For these two sequences there are a free ultrafilter $v$ and a point $z$ such that they converge to $z$ and $\sigma(z)$ along $v$. The image of $v$ under $k$ is a free ultrafilter with the required property. $\blacksquare$
