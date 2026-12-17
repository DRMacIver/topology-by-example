---
name: Fréchet–Urysohn Knaster–Kuratowski bouquets
kind: transfer
operator: knaster-bouquet
clauses: [[~arg1.t2, ~arg1.regular, ~arg1.sequentially-compact, ~arg1.frechet-urysohn, result.frechet-urysohn]]
status: lean
lean: TopologyByExample.KnasterDowkerBouquet.frechet
lean_proof: "fun h₁ h₂ h₃ h₄ ↦ TopologyByExample.KnasterDowkerBouquet.frechet"
---
## Statement

The [Knaster–Kuratowski bouquet](../operators/knaster-bouquet.md) over a
[regular](../properties/regular.md) [Hausdorff](../properties/t2.md),
[sequentially compact](../properties/sequentially-compact.md)
[Fréchet–Urysohn](../properties/frechet-urysohn.md) space is Fréchet–Urysohn.

## Proof

We first prove a selection property of the index space. Suppose $x$ belongs
to the closure of each $A_n$ for $n\ge 1$. Let $C$ consist of the limits
of sequences $u_k\in A_{m_k}$ with $m_k\to\infty$. Every closed neighbourhood
of $x$ meets $C$, since we can choose a point of each $A_n$ inside it and
pass to a convergent subsequence. By regularity $x\in\overline C$.

Suppose $x\notin C$. Take a sequence $y_j\in C$ converging to $x$, and for
each $j$ choose disjoint open neighbourhoods $V_j$ of $x$ and $W_j$ of $y_j$.
Then $y_j$ belongs to the closure of $S_j=W_j\cap\bigcup_{n\ge j} A_n$.
Thus $x$ lies in the closure of $\bigcup_j S_j$. By the Fréchet–Urysohn
property take a sequence $u_k\in S_{j_k}$ converging to $x$. For every
$N$ this sequence eventually lies in $\bigcap_{j\le N}V_j$, so $j_k\to\infty$.
Choosing $m_k\ge j_k$ with $u_k\in A_{m_k}$ gives $x\in C$, a contradiction.

In the bouquet only points on the base require this argument, since all
other points have countable neighbourhood bases. Suppose a base point $x$
lies in the closure of $S$. Let $A_n$ consist of indices whose copies of the
fan contain a point of $S$ within distance $1/n$ of the foot. Every $A_n$
has $x$ in its closure by the definition of the collars at the base.
For $u_k,m_k$ chosen as above, take a point of $S$ in the copy indexed by
$u_k$ within distance $1/m_k$ of its foot. These points converge to $x$.
$\blacksquare$
