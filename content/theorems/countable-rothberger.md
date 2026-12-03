---
name: Countable spaces are Rothberger
kind: general
status: lean
lean: TopologyByExample.SelectionPrinciples.rothberger_of_countable
references:
- source: tsaban-2011-selection-survey
  locator: §1, pp. 1–5
---
## Statement

Every [countable](../properties/countable.md) space is [Rothberger](selection-principles.md).

## Proof

Let $X$ be a countable space. In the setting of [selection principles](gamma-and-omega-covers.md), an open cover of $X$ is a nonempty family of proper open subsets whose union is $X$; in particular, the empty space has no covers, so the Rothberger property holds vacuously when $X$ is empty.

Otherwise, enumerate $X$ as $(x_n)_{n \in \mathbb{N}}$ (allowing repetitions if $X$ is finite). Given any sequence $(\mathcal{U}_n)_{n \in \mathbb{N}}$ of open covers of $X$, choose for each $n \in \mathbb{N}$ a set $U_n \in \mathcal{U}_n$ with $x_n \in U_n$. The resulting family $\{U_n : n \in \mathbb{N}\}$ is nonempty, consists of proper open subsets of $X$, and covers $X$. $\blacksquare$
