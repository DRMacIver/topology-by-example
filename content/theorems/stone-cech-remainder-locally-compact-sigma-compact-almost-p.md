---
name: Almost P-spaces from Stone–Čech remainders
kind: general
concerns:
  properties: [almost-p-space, weakly-locally-compact, sigma-compact, t2]
status: lean
lean: TopologyByExample.almostP_stoneCechRemainder
---
## Statement

Let $X$ be a [locally compact](../properties/weakly-locally-compact.md),
[σ-compact](../properties/sigma-compact.md)
[Hausdorff](../properties/t2.md) space. Then the remainder
$\beta X\setminus X$ of its
[Stone–Čech compactification](../glossary/stone-cech-compactification.md)
is an [almost P-space](../properties/almost-p-space.md).

## Proof

Let $p$ belong to a $G_\delta$ set $G$ of the remainder. By regularity
of $\beta X$ take closed neighbourhoods $C_n$ of $p$ in $\beta X$ whose
intersection meets the remainder only in $G$. Choose a compact exhaustion
$K_n$ of $X$ with $K_n\subseteq\operatorname{int}K_{n+1}$. Such a sequence
can be obtained from a countable compact cover by taking a compact
neighbourhood of each successive member together with the preceding
compact set.

Since $X$ is dense and $p\notin K_n$, choose
$$
x_n\in X\setminus K_n,\qquad
x_n\in\bigcap_{i\le n}\operatorname{int} C_i.
$$
The set $A=\{x_n:n\in\mathbb N\}$ is closed in $X$ since its singletons
are locally finite. It is not compact, since every compact subset of
$X$ lies in some $K_n$. Its closure in $\beta X$ therefore meets the
remainder.

Choose a relatively compact open neighbourhood $W_n$ of $x_n$ in $X$
contained in every $C_i$ with $i\le n$. Put $B=X\setminus\bigcup_n W_n$.
The space $X$ is regular and Lindelöf, hence normal. Urysohn's lemma
gives a continuous function to $[0,1]$ separating $A$ and $B$. Its
extension to $\beta X$ separates their closures. Thus the complement
of the closure of $B$ meets the remainder in a nonempty relatively
open set $O$.

Each point of $O$ belongs to the closure of $\bigcup_n W_n$ by density
of $X$. Deleting finitely many $W_n$ preserves this, since their closures
are compact subsets of $X$. Hence $O$ lies in the closure of every tail
$\bigcup_{n\ge i}W_n$, and so in every $C_i$. This gives $O\subseteq G$.
$\blacksquare$
