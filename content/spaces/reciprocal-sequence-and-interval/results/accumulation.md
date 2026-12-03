---
name: Infinite accumulation without condensation
status: lean
lean: TopologyByExample.BookIllustrations.reciprocal_accumulation
references:
  - {source: steen-seebach-2e, locator: 'Example 32, item 1, p. 60'}
---
## Statement

For $A = \{1/n : n \ge 1\} \cup [2, 3]$, the point $0$ is an accumulation point
of $A$ in $\mathbb{R}$. Every neighbourhood of $0$ meets $A$ in infinitely many
points, but some neighbourhood of $0$ meets $A$ in only countably many points.
A *condensation point* of a set is a point every neighbourhood of which meets
the set in uncountably many points; thus $0$ is not a condensation point of $A$.

## Proof

The positive reciprocals $1/n$ ($n \ge 1$) are pairwise distinct and tend to
$0$, so every neighbourhood of $0$ in $\mathbb{R}$ contains all but finitely
many of them, hence meets $A$ in infinitely many points (and in particular $0$
is an accumulation point of $A$). On the other hand, $(-\infty, 2)$ is an open
neighbourhood of $0$ whose intersection with $A$ is $\{1/n : n \ge 1\}$, which
is countable. $\blacksquare$
