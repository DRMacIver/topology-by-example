---
name: The bounding, dominating and splitting numbers
kind: general
status: lean
lean: TopologyByExample.CardinalCharacteristics.bounding_dominating_splitting_bounds
references:
- source: tsaban-2011-selection-survey
  locator: §1, pp. 1–5
- source: bardyla-nyikos-zdomskyy-2025
  locator: §2, cardinal characteristics
---
## Statement

For $f, g \in \mathbb{N}^{\mathbb{N}}$, write $f \le^* g$ if $f(n) \le g(n)$ for all but finitely many $n \in \mathbb{N}$. A family of functions in $\mathbb{N}^{\mathbb{N}}$ is *bounded* if it has a common upper bound for $\le^*$, and *unbounded* otherwise; it is *dominating* if every $h \in \mathbb{N}^{\mathbb{N}}$ satisfies $h \le^* f$ for some member $f$ of the family. The *bounding number* $\mathfrak{b}$ is the least cardinality of an unbounded family, and the *dominating number* $\mathfrak{d}$ is the least cardinality of a dominating family.

A set $S \subseteq \mathbb{N}$ *splits* an infinite set $A \subseteq \mathbb{N}$ if both $A \cap S$ and $A \setminus S$ are infinite. A *splitting family* is a family of subsets of $\mathbb{N}$ such that each infinite subset of $\mathbb{N}$ is split by some member of the family, and the *splitting number* $\mathfrak{s}$ is the least cardinality of a splitting family. With $\mathfrak{c} = 2^{\aleph_0}$,
$$
\aleph_1 \le \mathfrak{b} \le \mathfrak{d} \le \mathfrak{c},
\qquad \aleph_1 \le \mathfrak{s} \le \mathfrak{c}.
$$

## Proof

*Existence and upper bounds.* The full family $\mathbb{N}^{\mathbb{N}}$ is dominating and unbounded (no $g \in \mathbb{N}^{\mathbb{N}}$ satisfies $g + 1 \le^* g$), and has cardinality $\mathfrak{c}$. Every infinite subset of $\mathbb{N}$ can be partitioned into two infinite subsets, so $\mathcal{P}(\mathbb{N})$ is a splitting family of cardinality $\mathfrak{c}$. Thus all three minima exist, with $\mathfrak{d} \le \mathfrak{c}$ and $\mathfrak{s} \le \mathfrak{c}$.

*Bounds on $\mathfrak{b}$ and $\mathfrak{d}$.* Every countable family $\mathcal{F} \subseteq \mathbb{N}^{\mathbb{N}}$ is bounded: if $\mathcal{F}$ is empty, the zero function bounds it; if $\mathcal{F}$ is nonempty, enumerate it (with repetitions if finite) as $(f_i)_{i \in \mathbb{N}}$ and set $g(n) = \max_{i \le n} f_i(n)$, so that $f_i(n) \le g(n)$ for all $n \ge i$. Hence every unbounded family is uncountable, giving $\aleph_1 \le \mathfrak{b}$. Every dominating family is unbounded: if $g \in \mathbb{N}^{\mathbb{N}}$ eventually bounded every member of a dominating family, then choosing a member $f$ with $g + 1 \le^* f$ would give $g(n) + 1 \le f(n) \le g(n)$ for all sufficiently large $n$, a contradiction. Therefore $\mathfrak{b} \le \mathfrak{d}$.

*Lower bound on $\mathfrak{s}$.* Let $\mathcal{S} \subseteq \mathcal{P}(\mathbb{N})$ be countable. If $\mathcal{S}$ is empty, it is not a splitting family because $\mathbb{N}$ is infinite. Otherwise enumerate $\mathcal{S}$ (with repetitions if finite) as $(S_n)_{n \in \mathbb{N}}$. Starting with $A_{-1} = \mathbb{N}$, recursively define decreasing infinite subsets $A_n \subseteq A_{n-1}$ by letting $A_n$ be whichever of $A_{n-1} \cap S_n$ or $A_{n-1} \setminus S_n$ is infinite. Recursively choose a strictly increasing sequence $(a_n)_{n \in \mathbb{N}}$ with $a_n \in A_n$, and put $A = \{a_n : n \in \mathbb{N}\}$. For each $i \in \mathbb{N}$, we have $a_n \in A_n \subseteq A_i$ for all $n \ge i$, so either $A \setminus S_i$ or $A \cap S_i$ is contained in $\{a_0, \dots, a_{i-1}\}$ and is therefore finite. Hence no $S_i$ splits the infinite set $A$, proving $\aleph_1 \le \mathfrak{s}$. $\blacksquare$
