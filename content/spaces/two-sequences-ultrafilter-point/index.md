---
name: Two sequences with an ultrafilter point
construction: base
conditions:
  - {condition: nonempty, status: lean, lean: "⟨TopologyByExample.FilterExtension.pt true⟩"}
lean:
  type: TopologyByExample.UltrafilterCollapse.Space
  module: TopologyByExample.Spaces.UltrafilterCollapse
forms:
  subject: the space of two sequences with an ultrafilter point
---
## Definition

Let $\mathcal U$ be a free [ultrafilter](../../glossary/filter-and-ultrafilter.md) on $\mathbb N$. The underlying set is
$$
X=\{a_n:n\in\mathbb N\}\cup\{b_n:n\in\mathbb N\}\cup\{p,q\},
$$
where all the listed points are distinct. A set $U\subseteq X$ is open if

- $q\in U$ implies that $a_n\in U$ for all but finitely many $n$, and
- $p\in U$ implies that $\{n:a_n\in U\}\in\mathcal U$ and that $b_n\in U$ for all but finitely many $n$.

These sets are closed under finite intersections and arbitrary unions. The points $a_n$ and $b_n$ are isolated. The
sequence $(a_n)$ converges to $q$ and $(b_n)$ converges to $p$. Put $A=\{a_n:n\in\mathbb N\}$ and
$B=\{b_n:n\in\mathbb N\}$. The set $A\cup\{q\}$ is not closed, since every open set containing $p$ meets $A$.

*Splitting sets of indices.* For every infinite $E\subseteq\mathbb N$ there is $G\in\mathcal U$ such that $E\setminus G$
is infinite. To see this, split $E$ into two infinite sets $E_0$ and $E_1$. If $E_0\in\mathcal U$, take $G=E_0$, and
otherwise take $G=\mathbb N\setminus E_0$.

## Description

The space is [countable](countable.md), [compact](compact.md), [coherent](coherent.md),
[semiregular](semiregular.md) and [scattered](scattered.md). The compact set $A\cup\{q\}$ is
[not closed](kc-space.md) and is [a retract](closed-retracts.md). The space is
[not compactly generated](k2-space.md) and [not locally compact](locally-compact.md), because every compact set
that omits $q$ meets $A$ in a finite set.
