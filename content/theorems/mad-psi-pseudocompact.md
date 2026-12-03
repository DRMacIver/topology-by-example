---
name: Maximal almost-disjoint family spaces are pseudocompact
kind: general
status: lean
lean: TopologyByExample.PsiSpace.pseudocompactSpace
references:
- source: gillman-jerison
  locator: Problem 5I.5, p. 79
concerns:
  spaces:
  - mad-psi-space
---
## Statement

Let $\mathcal{A}$ be a maximal almost-disjoint family of infinite subsets of
$\mathbb{N}$. Give $\Psi(\mathcal{A}) = \mathbb{N} \sqcup \{p_A : A \in \mathcal{A}\}$
the topology in which every point of $\mathbb{N}$ is isolated and a
neighbourhood base at $p_A$ consists of the sets $\{p_A\} \cup (A \setminus F)$
for finite $F \subseteq \mathbb{N}$. Then $\Psi(\mathcal{A})$ is
[pseudocompact](../properties/pseudocompact.md).

## Proof

Let $f : \Psi(\mathcal{A}) \to \mathbb{R}$ be continuous. Suppose for
contradiction that $f$ is not bounded above on $\mathbb{N}$. For each
$n \in \mathbb{N}$, choose $u_n \in \mathbb{N}$ with $f(u_n) > n$. The set
$S = \{u_n : n \in \mathbb{N}\}$ is infinite because $f$ is unbounded on it, so
maximality of $\mathcal{A}$ yields some $A \in \mathcal{A}$ whose intersection
with $S$ is infinite.

By continuity of $f$ at $p_A$, there is a finite set $F \subseteq \mathbb{N}$
such that $f(m) < f(p_A) + 1$ for all $m \in A \setminus F$. Choose
$N \in \mathbb{N}$ with $N \ge f(p_A) + 1$. Since $A \cap S$ is infinite, some
point $u_n \in A \cap S$ lies outside the finite set
$F \cup \{u_k : k < N\}$. Then $n \ge N$, so
$f(u_n) > n \ge N \ge f(p_A) + 1$, contradicting $u_n \in A \setminus F$.

Thus $f$ is bounded above on $\mathbb{N}$. Because every basic neighbourhood of
$p_A$ contains $A \setminus F$ and hence meets $\mathbb{N}$, the subspace
$\mathbb{N}$ is dense in $\Psi(\mathcal{A})$, so continuity bounds $f$ above on
the whole space. Applying the same argument to $-f$ gives a lower bound, so
$\Psi(\mathcal{A})$ is pseudocompact. $\blacksquare$
