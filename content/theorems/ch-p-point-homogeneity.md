---
name: P-point homogeneity under CH
kind: general
status: lean
axioms: [ch]
lean: TopologyByExample.StoneCechRemainder.exists_homeomorph_pPoints
references:
  - {source: van-mill-1986-puncture, locator: 'p. 82, reduction to the P-point case'}
concerns:
  spaces: [stone-cech-remainder]
---
## Statement

Assume the [continuum hypothesis](../axioms/ch.md). If $p$ and $q$ are P-points of $\mathbb{N}^* = \beta\mathbb{N} \setminus \mathbb{N}$, then there is a homeomorphism $h : \mathbb{N}^* \to \mathbb{N}^*$ with $h(p) = q$. Here a point is a *P-point* if the intersection of every countable family of its neighbourhoods is again a neighbourhood.

## Proof

We modify the clopen back-and-forth construction from the [Parovičenko characterisation](parovicenko-characterization.md) so that every matched pair of clopen sets $(A, B)$ additionally satisfies $p \in A \iff q \in B$. At a countable stage, let $(A_i)_{i \in J}$ and $(B_i)_{i \in J}$ be the matched families of clopen subsets of $\mathbb{N}^*$ (with $J$ countable), preserving all finite Boolean combinations (a finite intersection of the $A_i$ and their complements is nonempty if and only if the corresponding intersection of the $B_i$ and their complements is nonempty) and satisfying $p \in A_i \iff q \in B_i$ for all $i \in J$.

Suppose a new clopen set $U \subseteq \mathbb{N}^*$ is prescribed on the source side. The ordinary extension step from the [Parovičenko characterisation](parovicenko-characterization.md) produces a clopen set $V \subseteq \mathbb{N}^*$ whose finite Boolean combinations with the $B_i$ match those of $U$ with the $A_i$. If $p \in U \iff q \in V$, we are done.

Suppose first that $p \in U$ and $q \notin V$. Let $M$ be the intersection of all $B_i$ containing $q$ and all $\mathbb{N}^* \setminus B_i$ containing $q$. Because $J$ is countable and $q$ is a P-point, $M \setminus V$ is a neighbourhood of $q$. Since $\mathbb{N}^*$ has no isolated points, pick a point $r \in (M \setminus V) \setminus \{q\}$, and choose a clopen neighbourhood $D$ of $q$ with $D \subseteq M \setminus V$ and $r \notin D$. Replace $V$ by $V' = V \cup D$, so that $q \in V'$.

Every finite Boolean combination of the $B_i$ that meets $D$ is satisfied by $q$ (since $D \subseteq M$), so the corresponding combination of the $A_i$ contains $p \in U$ and is therefore nonempty inside $U$. Thus adding $D$ introduces no new nonempty positive combinations. On the other hand, any finite Boolean combination of the $B_i$ whose intersection with $\mathbb{N}^* \setminus V$ was contained in $D$ contains $q$, and hence also contains $r \in M \setminus (V \cup D) = M \setminus V'$. Thus all finite Boolean combinations with $\mathbb{N}^* \setminus V'$ remain nonempty whenever they were nonempty with $\mathbb{N}^* \setminus V$.

If instead $p \notin U$ and $q \in V$, apply the same adjustment to $\mathbb{N}^* \setminus U$ and $\mathbb{N}^* \setminus V$ and take complements. The symmetric back-step prescribing a clopen set on the target side uses the P-point property of $p$ in the same way.

Under CH, enumerate all clopen sets on each side in order type $\omega_1$. Performing the forward and backward pointed extension steps at each successor stage and taking unions at limit stages produces a bijection between the clopen algebras of $\mathbb{N}^*$ preserving all finite Boolean combinations and matching $p$-membership with $q$-membership. By compactness and zero-dimensional Hausdorffness, this Boolean isomorphism is induced by a homeomorphism $h : \mathbb{N}^* \to \mathbb{N}^*$ with $h(p) = q$. $\blacksquare$
