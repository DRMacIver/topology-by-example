---
name: Order-connected subsets inherit the criterion for first countability
kind: general
status: lean
lean: TopologyByExample.OrdConnected.firstCountableTopology
concerns:
  properties: [first-countable, linearly-orderable]
---
## Statement

Let $<$ be a linear order on a set $L$ such that for every $a \in L$ the set
$\{s : s < a\}$ has a countable cofinal subset and the set $\{s : s > a\}$ has a
countable coinitial subset. Let $S \subseteq L$ be *order-connected*: if
$a, b \in S$ and $a \le x \le b$, then $x \in S$. Then $S$, with the order
topology of the restriction of $<$ to $S$, is
[first countable](../properties/first-countable.md).

## Proof

We check the hypotheses of the
[criterion for first countability of linearly ordered spaces](first-countable-linear-order-criterion.md)
for $S$. Let $a \in S$, and let $A$ be a countable cofinal subset of
$\{s \in L : s < a\}$. Then $A \cap S$ is countable and contained in
$\{s \in S : s < a\}$. It is cofinal there: if $b \in S$ and $b < a$, choose
$c \in A$ with $b \le c$; then $b \le c < a$, so $c \in S$ by order-connectedness,
and $c \in A \cap S$. In the same way, if $B$ is a countable coinitial subset of
$\{s \in L : s > a\}$, then $B \cap S$ is a countable coinitial subset of
$\{s \in S : s > a\}$, by the same argument with the order reversed. So $S$ is
first countable. $\blacksquare$
