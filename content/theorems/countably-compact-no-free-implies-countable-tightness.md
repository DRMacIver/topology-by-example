---
name: Countable tightness in the absence of uncountable free sequences
kind: general
status: lean
lean: TopologyByExample.CompactHausdorff.tight_of_countablyCompact_no_free
concerns:
  properties: [regular, countably-compact, countable-tightness]
references:
  - source: dow-juhasz-2023
    locator: Lemma 2.2
    note: constructing a free sequence at a point in the closure for the $G_\delta$ topology
---
## Statement

A sequence $(x_\alpha)_{\alpha<\omega_1}$ in $X$ is *free* if at each
$\delta<\omega_1$ the sets
$$
\overline{\{x_\alpha:\alpha<\delta\}}
\quad\text{and}\quad
\overline{\{x_\alpha:\delta\leq\alpha<\omega_1\}}
$$
are disjoint. Every [regular](../properties/regular.md)
[countably compact](../properties/countably-compact.md) space with no such
sequence has [countable tightness](../properties/countable-tightness.md).

## Proof

Let $p\in\overline A$ and let $H$ be the union of the closures of the
countable subsets of $A$. The closure of each countable subset of $H$ lies
in $H$. Indeed, for each of its points choose a countable subset of $A$
whose closure contains the point. The union of these witnesses is countable
and its closure contains all the points and hence their closure.

Every countable intersection of open neighbourhoods $U_n$ of $p$ meets $H$.
Choose closed neighbourhoods $V_n\subseteq U_n$ of $p$ and take
$a_n\in A\cap\bigcap_{i\leq n}V_i$. By countable compactness the sequence
has a cluster point. It belongs to $H$ and lies in each $V_i$, since all
but finitely many terms lie there.

If $p\notin H$, recursively choose points $x_\delta\in H$ for
$\delta<\omega_1$. At stage $\delta$ the closure of the earlier points is
contained in $H$, so regularity gives an open neighbourhood $W_\delta$ of
$p$ whose closure misses that closed set. Choose
$x_\delta\in H\cap\bigcap_{\alpha\leq\delta} W_\alpha$, possible by the
preceding paragraph since $\delta$ is countable. Every term from $\delta$
onwards lies in $W_\delta$, making the sequence free. This contradiction
gives $p\in H$ as required. $\blacksquare$
