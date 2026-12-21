---
name: 'Martin’s axiom at $\aleph_1$ implies $\mathfrak{b} > \aleph_1$'
kind: general
status: lean
lean: TopologyByExample.CardinalCharacteristics.maAlephOne_implies_not_boundingNumber_eq_aleph_one
axiom_implication:
  hypothesis: martins-axiom-aleph-one
  conclusion: ~bounding-number-aleph-one
references:
- source: kunen-1980-independence-proofs
  locator: Chapter II, Theorem 2.15
- source: blass-2003-combinatorial-cardinal
  locator: §2 and §5
---
## Statement

[Martin’s axiom at $\aleph_1$](../axioms/martins-axiom-aleph-one.md) implies [$\mathfrak{b} > \aleph_1$](../axioms/bounding-number-aleph-one.md).

## Proof

Suppose for contradiction that $\mathfrak{b} = \aleph_1$, and let $F \subseteq \mathbb{N}^{\mathbb{N}}$ be an unbounded family of cardinality $\aleph_1$. Define the Hechler dominating partial order $P$ to consist of pairs $(s, E)$ where $s$ is a finite sequence of natural numbers and $E \subseteq F$ is finite, ordered by $(s, E) \le (t, E')$ if $s$ is a prefix of $t$, $E \subseteq E'$, and $f(i) \le t(i)$ for every $f \in E$ and every index $i$ with $|s| \le i < |t|$.

Two conditions with the same stem $s$ have the common extension $(s, E_1 \cup E_2)$, so every antichain in $P$ injects into the countable set of finite sequences of natural numbers; hence $P$ satisfies the countable chain condition. For each $f \in F$ the set $D_f = \{(s, E) \in P : f \in E\}$ is open dense, and for each $n \in \mathbb{N}$ the set $D_n = \{(s, E) \in P : |s| \ge n\}$ is open dense (extend $s$ up to length $\max(n, |s|)$ using the pointwise maximum of the finite set $E$, or $0$ if $E = \emptyset$). The family $\mathcal{D} = \{D_f : f \in F\} \cup \{D_n : n \in \mathbb{N}\}$ has cardinality $\aleph_1$.

By $\mathsf{MA}(\aleph_1)$, there is a filter $G \subseteq P$ meeting every member of $\mathcal{D}$. The stems of conditions in $G$ are pairwise compatible and reach arbitrary lengths, so their union is a function $g : \mathbb{N} \to \mathbb{N}$. For each $f \in F$, choosing $(s, E) \in G \cap D_f$ ensures that $f(n) \le g(n)$ for all $n \ge |s|$. Thus $g$ eventually dominates every member of $F$, contradicting that $F$ is unbounded. $\blacksquare$
