---
name: No radial space contains a copy of βℕ
kind: implication
hypotheses: [contains-beta-nat]
conclusion: ~radial
status: lean
lean: TopologyByExample.containsBetaNat_not_radialSpace
---
## Statement

No [radial](../properties/radial.md) topological space [contains a copy of $\beta\mathbb{N}$](../properties/contains-beta-nat.md).

## Proof

Suppose $X$ is radial and contains an embedded copy of $\beta\mathbb{N}$ via $f \colon \beta\mathbb{N} \to X$. Fix a free ultrafilter $u \in \beta\mathbb{N} \setminus \mathbb{N}$. Since $\mathbb{N}$ is dense in $\beta\mathbb{N}$, $f(u)$ lies in the closure of the countable set $A = f(\mathbb{N})$. By radiality, there is a nonempty well-ordered subset $S \subseteq A$ converging to $f(u)$. Since $f(u) \notin A$ and $\beta\mathbb{N}$ is Hausdorff, $S$ has no maximum element. Because $S \subseteq A$ is countable and has no maximum, it admits a strictly increasing cofinal sequence $(s_n)_{n \in \mathbb{N}}$. Pulling back along the embedding $f$ yields an injective sequence $(g(n))_{n \in \mathbb{N}}$ in $\mathbb{N}$ converging to $u$ in $\beta\mathbb{N}$. Partitioning its range into even- and odd-indexed terms, one of the two sets belongs to $u$ and defines an open neighbourhood of $u$ that misses infinitely many terms of the sequence, a contradiction. $\blacksquare$
