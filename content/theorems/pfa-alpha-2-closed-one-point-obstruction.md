---
name: 'A closed one-point compactification at a non-$G_\delta$ point under PFA'
kind: general
concerns:
  properties: [alpha-2, frechet-urysohn, unique-sequential-limits, gdelta-points]
  operators: [one-point-compactification]
axioms: [pfa]
status: lean
lean: TopologyByExample.Alpha.Selects.not_isGδ_iff_closed_onePoint
---
## Statement

Assume the [Proper Forcing Axiom](../axioms/pfa.md).
Let $X$ be [Fréchet–Urysohn](../properties/frechet-urysohn.md) with
[unique sequential limits](../properties/unique-sequential-limits.md).
Suppose [$\alpha_2$](../properties/alpha-2.md) holds at $x\in X$.

Then $\{x\}$ fails to be $G_\delta$ if and only if there is an
uncountable set $D\subseteq X\setminus\{x\}$ such that, for every
$F\subseteq D\cup\{x\}$,
$$
F\text{ is closed in }X
\quad\Longleftrightarrow\quad
F\text{ is finite or }x\in F.
$$
This says exactly that $D\cup\{x\}$ is a closed copy of the
[one-point compactification](../operators/one-point-compactification.md)
of the discrete space $D$, with $x$ at infinity.

## Proof

*The closed copy prevents countable pseudocharacter.*
For each open set containing $x$, its complement in $D\cup\{x\}$
is closed in $X$ and misses $x$, hence finite. A countable
intersection of such open sets still meets $D$.

*Failure of countable pseudocharacter gives the closed copy.*
Uniqueness of sequential limits implies
[T₁](unique-sequential-limits-implies-t1.md). Apply the
[relative separation theorem](pfa-alpha-2-relative-pseudocharacter.md)
to $Y=X\setminus\{x\}$. There is an uncountable $D\subseteq Y$
converging to $x$ in the cofinite sense. Every infinite subset of
$D$ has $x$ in its closure, and every finite set is closed.

It remains to prove that $F$ is closed whenever $x\in F\subseteq
D\cup\{x\}$. Otherwise choose $y\in\overline F\setminus F$ and
a sequence in $F$ converging to $y$. For every neighbourhood $U$
of $x$, the set $F\setminus U$ is finite, hence closed, and omits
$y$. The sequence eventually avoids this set, so it also converges
to $x$. Uniqueness gives $y=x\in F$, a contradiction. $\blacksquare$
