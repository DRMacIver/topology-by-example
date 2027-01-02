---
name: 'Small directed covers by subspaces on finitely many branches'
kind: general
concerns:
  properties: [alpha-1, alpha-1-5, alpha-2, alpha-3, alpha-4, countably-infinite]
status: lean
lean: TopologyByExample.Alpha.Transversal.Reduction.Branches.cover
---
## Statement

Suppose $|I|<\mathfrak b$, the
[bounding number](bounding-dominating-splitting-numbers.md).
For each $i\in I$ let $\tau_i$ be a topology on $\mathbb N$,
and let $e_i$ inject $\mathbb N$ into the positive integers.
Assume the ranges $B_i$ have pairwise finite intersections.
Fix $a\in\mathbb N$ and take the [space $Z$ on these branches](transversal-groupwise-branches.md),
prescribing $e_i[A]\to 0$ for every $A\to_{\tau_i}a$.

Choose one of the [five $\alpha$-properties](alpha-properties-hereditary.md).
Suppose it holds at $a$ in every $\tau_i$. For each $x\in Z$
there is a family of fewer than $\mathfrak b$ subspaces of $Z$
with all the following properties.

* Every member contains $x$ and has the chosen property.
* Some member contains the union of any two given members.
* Every countable set converging to $x$ is contained in a member.

## Proof

*The subspaces.* For finite $F\subseteq I$ and finite
$E\subseteq\mathbb N$ take
$$
 K_{F,E}=\{0,x\}\cup E\cup\bigcup_{i\in F}B_i .
$$
Taking unions of the two finite parameters gives directedness.
There are at most $\max\{\aleph_0,|I|\}<\mathfrak b$ choices.

Each $\{0\}\cup B_i$ is closed since its complement consists of
isolated points. To check the property there, only $0$ matters.
Delete $0$ from each row and pull the remaining points back along
$e_i$. The rows are still countably infinite, with disjointness
preserved whenever required. By the
[convergence equivalence on a branch](transversal-groupwise-branches.md)
they converge to $a$ in $\tau_i$. Apply the chosen property at $a$
and map the witness back by $e_i$. It converges to $0$ by the same
equivalence. Its intersections with the rows are preserved, and
the deletion of $0$ costs at most one point in a cofinite conclusion.

The finite set $\{0,x\}\cup E$ is closed and has the property
vacuously. The [finite closed cover theorem](alpha-closed-cover.md)
therefore gives the property on $K_{F,E}$.

*Covering converging sets.* A set converging to an isolated point
is finite. For an infinite $A\to 0$ use the constant array
$S_n=A$. Every thinning admits a converging set meeting all its
rows, namely $A$. Each prescribed set lies on one branch, so the
[finite support theorem](transversal-groupwise-support.md)
gives a finite $F$ with $A\setminus\bigcup_{i\in F}B_i$ finite.
Taking this remainder for $E$ gives $A\subseteq K_{F,E}$.
Finite $A$ are covered with $F=\emptyset$. $\blacksquare$
