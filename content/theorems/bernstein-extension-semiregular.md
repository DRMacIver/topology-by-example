---
name: Semiregularity of a Bernstein extension
kind: transfer
operator: bernstein-extension
conditions: [arg2.nonempty]
clauses:
  - [~result.semiregular, arg2.semiregular]
  - [~arg2.semiregular, result.semiregular]
status: lean
lean: TopologyByExample.BernsteinExtension.semiregularSpace_iff
lean_proof: >-
  ⟨TopologyByExample.BernsteinExtension.semiregularSpace_iff.mp, TopologyByExample.BernsteinExtension.semiregularSpace_iff.mpr⟩
---
## Statement

If $N$ is nonempty, then the [Bernstein extension](../operators/bernstein-extension.md) $\mathcal B(X,N)$ is [semiregular](../properties/semiregular.md) if and only if $N$ is.

## Proof

Each copy $N_j$ of $N$ is clopen. So a subset of $N_j$ is regular open in $\mathcal B(X,N)$ if and only if it is regular open in
$N_j$.

*If the extension is semiregular.* Let $O$ be an open neighbourhood of a point $p$ in a copy $N_j$. Some regular open set $G$ of the
extension satisfies $p\in G\subseteq O$, and $G$ is regular open in $N_j$.

*If $N$ is semiregular.* Points of copies have the required neighbourhoods. Let $U$ be an open set containing $x\in X$. Let $M$ be the
union of $U\cap X$, all shared copies contained in $U$, and all private copies contained in $U$ that belong to points of $U$. The set
$M$ is open. Indeed, for $z\in M\cap X$ the copies missed by $M$ are those missed by $U$ and the private copies of points outside $U$.
The latter do not belong to points of the neighbourhood $U\cap X$ of $z$. Moreover $x\in M\subseteq U$.

We show that $M$ is regular open. A copy not contained in $M$ is disjoint from $M$, and hence from $\overline M$. So the interior of
$\overline M$ contains no point of such a copy. Suppose that it contains a point $z\in X\setminus U$. Then it misses only
finitely many private copies of $z$. But none of these copies is contained in $M$, so all of them are disjoint from
$\overline M$, and they are nonempty. This is a contradiction. $\blacksquare$
