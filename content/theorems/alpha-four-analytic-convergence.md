---
name: 'Analytic codes of converging sets turn $\alpha_4$ into countable control'
kind: general
concerns:
  properties: [alpha-1, alpha-4]
status: lean
lean: TopologyByExample.Alpha.SelectsOn.countablyTested_of_four_analytic_convergence
---
## Statement

Fix $x\in X$ and $f:\mathbb N\to X$, allowing repetitions.
Put $D=f(\mathbb N)$. A set *converges* to $x$ if each neighbourhood
of $x$ misses only finitely many of its points.

Suppose that the selection condition for
[$\alpha_4$](../properties/alpha-4.md) holds at $x$ for rows in $D$
and that the family
$$
 \mathcal C=\{I\subseteq\mathbb N:f(I)\text{ converges to }x\}
$$
is [analytic](../glossary/analytic-and-projective-sets.md)
when coded by characteristic functions in Cantor space.

Then there is a sequence $(E_n)$ of sets such that for all $A\subseteq D$,
$$
 A\text{ converges to }x
 \quad\Longleftrightarrow\quad
 A\cap E_n\text{ is finite for every }n.
$$

## Proof

Parametrise the characteristic functions of $\mathcal C$ continuously
by a [Polish space](../properties/polish.md) $P$, writing $I_p$
for the subset with parameter $p$. Set $C_p=f(I_p)$.
Every $C_p$ converges to $x$. For $z\in D$, membership is open since
$$
 \{p:z\in C_p\}=\bigcup_{i:f(i)=z}\{p:i\in I_p\}.
$$
Every converging $A\subseteq D$ occurs as a $C_p$, since
$f(f^{-1}(A))=A$. The
[positive family theorem](alpha-four-positive-control.md) gives the
countable tests. $\blacksquare$

## Consequences

The [same theorem](alpha-four-positive-control.md) gives
[$\alpha_1$](../properties/alpha-1.md) at $x$ on $D$ by trimming
each row against finitely many tests. Also $\mathcal C$ is
[$F_{\sigma\delta}$](alpha-finite-row-codes.md). For a fixed $n$,
finiteness of $f(I)\cap E_n$ says that for
some finite $F\subseteq D$ all $i$ with $f(i)\in E_n\setminus F$
lie outside $I$. This is a countable union of closed conditions
and we intersect them over $n$. Counting distinct images here is
important when $f$ has repetitions. $\blacksquare$

The [three possible complexities](alpha-positive-code-trichotomy.md)
are distinguished by convergence of all of $D$, a single test, and
an injective grid. Analyticity may equivalently be imposed on the
[sequences of indices converging to the point](alpha-convergence-definability.md).
