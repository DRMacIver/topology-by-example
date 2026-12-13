---
name: The rearrangement number is at least the uniformity of the meagre ideal
kind: general
status: lean
lean: TopologyByExample.RearrangementNumber.nonM_le_rr
references:
- {source: rodrigues-2026-rearrangement-number, locator: "Theorem 1.2"}
---
## Statement

Let $\mathfrak{rr}$ denote the *rearrangement number*: the least cardinality of a family $\mathcal{P}$ of permutations of $\mathbb{N}$ such that every conditionally convergent real series $\sum_{n=0}^{\infty} a_n$ has its sum disrupted (either failing to converge or converging to a different limit) under some $\pi \in \mathcal{P}$. Let $\operatorname{non}(\mathcal{M})$ denote the *uniformity of the meagre ideal*: the least cardinality of a nonmeagre subset of $\mathbb{R}$. Then, in ZFC,
$$\operatorname{non}(\mathcal{M}) \le \mathfrak{rr}.$$

## Proof

Let $\mathcal{P}$ be a rearranging family of permutations of $\mathbb{N}$ of cardinality $\mathfrak{rr}$. First, $|\mathcal{P}| \ge \mathfrak{b}$: if $|\mathcal{P}| < \mathfrak{b}$, there exists a strictly increasing sequence $(l_k)$ such that every $\pi \in \mathcal{P}$ eventually preserves the order of $(l_k)$, and padding any conditionally convergent series along $(l_k)$ with zeros yields a conditionally convergent series undisrupted by every $\pi \in \mathcal{P}$.

Next, construct a Tukey-style morphism from the rearranging relation to a finite-width slalom relation on $\mathbb{N}^{\mathbb{N}}$: using orthogonal Walsh sign vectors and finite-block fourth-moment bounds, assemble a catalogue of disjointly supported zero-sum blocks of unit $\ell^1$-mass so that any permutation $\pi \in \mathcal{P}$ failing to disrupt the assembled series must capture the index sequence $e \in \mathbb{N}^{\mathbb{N}}$ infinitely often in a slalom of width bounded by a fixed fast-growing function $r(n)$. Because $\mathcal{P}$ disrupts every conditionally convergent series, the resulting family of slaloms has size at most $|\mathcal{P}|$ and dominates $\mathbb{N}^{\mathbb{N}}$ under infinite coincidence.

Coding this dominating family of slaloms into a strongly coincident family $\mathcal{F} \subseteq \mathbb{N}^{\mathbb{N}}$ of size at most $|\mathcal{P}|$ and pairing it with a gap-unbounded family $\mathcal{B}$ of strictly increasing sequences of size $\mathfrak{b} \le |\mathcal{P}|$ yields, via finite-block pasting in Cantor space $2^{\mathbb{N}}$, a nonmeagre subset $Y \subseteq 2^{\mathbb{N}}$ of cardinality at most $|\mathcal{B}| \cdot |\mathcal{F}| \le |\mathcal{P}|$. Transferring nonmeagreness from $2^{\mathbb{N}}$ to $\mathbb{R}$ gives $\operatorname{non}(\mathcal{M}) \le |\mathcal{P}| = \mathfrak{rr}$. $\blacksquare$
