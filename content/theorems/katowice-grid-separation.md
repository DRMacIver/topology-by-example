---
name: Separation on a tail of a grid
kind: general
concerns:
  operators: [discrete-remainder]
status: lean
lean: PaperOmegaStar.tailSeparation
references:
- source: rodrigues-katowice
  locator: Accompanying proof, separation on a tail
---
## Statement

Let $I$ be a linear order in which each strict initial segment
$\{j:j<i\}$ is countable. Put $P=\mathbb N\times I$. Suppose
$(A_i)_{i\in I}$ is a family of subsets of $P$ such that every
countable subset of $P$ lies in some $A_i$. Write $U\subseteq^* W$
if $U\setminus W$ is finite. A condition holds *on a tail* if it
holds for all $i\ge j$ for some $j\in I$.

Let $U_i,V_i$ be countable subsets of $P$ for $i\in I$. Suppose that

1. for each $j\in I$, $U_i\cap A_j$ is finite on a tail, and
2. for each $W\subseteq P$, the implication $U_i\subseteq^*W\implies V_i\subseteq^*W$ holds on a tail.

Then $V_i\subseteq^* U_i$ on a tail.

## Proof

Suppose instead that arbitrarily late indices $i$ are bad, meaning
that $V_i\setminus U_i$ is infinite. We construct one set $W$
contradicting the second hypothesis.

*Disjoint pieces.* Put $H_i=U_i\cup V_i$. For fixed $j$, both
$U_i$ and $V_i$ meet $A_j$ in finite sets on a tail, by taking
$W=P\setminus A_j$ in the second hypothesis. Choose a maximal family
of pairs $(i,T)$ with $i$ bad and $T$ cofinite in $H_i$, whose
second coordinates are pairwise disjoint. Such a family exists by
Zorn's lemma since a union of a chain of such families works.

*Unbounded indices.* If the family were countable, the union of all
its pieces $T$ would be countable and contained in some $A_j$.
Choose a bad $i$ so late that $H_i\cap A_j$ is finite.
Then $H_i\setminus A_j$ is infinite and could be added as a further
piece. This contradicts maximality. Since two cofinite subsets of the
same infinite set must meet, all chosen indices are distinct. They are
unbounded since each strict initial segment is countable.

*One test set.* Let $W$ be the union of all $U_i\cap T$ for chosen
pairs $(i,T)$. At each such $i$ we have $U_i\subseteq^*W$.
Yet $(V_i\setminus U_i)\cap T$ is infinite and misses $W$ by
disjointness of the pieces. Taking a chosen index in the tail for
$W$ gives the contradiction. $\blacksquare$
