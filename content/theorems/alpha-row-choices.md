---
name: 'The three row ideals as choices avoiding partial functions'
kind: general
concerns:
  properties: [countable, t2, almost-discrete, frechet-urysohn]
status: lean
lean: TopologyByExample.Alpha.RowGraphs.presents_iff
---
## Statement

Let $B,H,T$ be families of subsets of $\mathbb N$. A function
$f:\mathbb N\to\mathbb N$ codes a partial function by forbidding
position $k$ in row $n$ when $f(n)=k+1$. The value $0$ leaves
the row unrestricted. A sequence of sets $S_n\subseteq\mathbb N$
*avoids* $F\subseteq\mathbb N^{\mathbb N}$ if, for each $f\in F$,
$$
 \{n\mid f(n)=k+1\text{ for some }k\in S_n\}
 \quad\text{is finite}.
$$

Say $F$ *presents* $(B,H,T)$ if for each $E\subseteq\mathbb N$
the membership on each line of the table is equivalent to the
existence of a sequence avoiding $F$ with the indicated property.

| Membership | Requirement for every $n\in E$ |
| --- | --- |
| $E\in B$ | $S_n$ is cofinite. |
| $E\in H$ | $S_n$ is infinite. |
| $E\in T$ | $S_n$ is nonempty. |

Such an $F$ exists if and only if the unique nonisolated point of
some countable Hausdorff [almost discrete](../properties/almost-discrete.md)
[Fréchet–Urysohn](../properties/frechet-urysohn.md) space
[displays $(B,H,T)$](alpha-triple-tests.md) on a disjoint array.

## Proof

*From choices to a space.* On $D=\mathbb N^2$ take the partial graphs
$$
 L_f=\{(n,k)\mid f(n)=k+1\},\qquad f\in F.
$$
Call $A\subseteq D$ *admissible* if it meets each graph finitely.
Isolate every point except $o=(0,0)$. A set containing $o$ is open
exactly when it contains all but finitely many points of every
admissible set. This condition persists under enlargement and finite
intersection, so it defines a topology. Every admissible set then
converges to $o$. Conversely, any set converging to $o$ meets each
$L_f$ finitely, since $D\setminus(L_f\setminus\{o\})$ is open.

Each row $\{n\}\times\mathbb N$ converges, so $o$ is nonisolated.
All other singletons are clopen, giving Hausdorffness. If $o$ lies
in the closure of a set omitting it, the complement fails the
openness test. Enumerating the infinite intersection with a
witnessing admissible set without repetitions gives a sequence
converging to $o$. This proves the Fréchet–Urysohn property.

For $A\subseteq D$, take $S_n=\{k\mid(n,k)\in A\}$. The projection
of $A\cap L_f$ onto the first coordinate is one-to-one and gives
exactly the exceptional indices for $f$. Thus admissibility means
avoidance, and the three requirements on the sections give the
three row ideals.

*From a display to choices.* Enumerate each row without repetitions
as $(e_n(k))_{k\in\mathbb N}$. Take all $f$ for which there is a
neighbourhood $U$ of the limit with
$$
 f(n)=k+1\quad\Longrightarrow\quad e_n(k)\notin U.
$$
If $A$ converges, the sections $e_n^{-1}[A]$ avoid these functions.
Indeed, the exceptions for $f$ give distinct points of $A\setminus U$
by disjointness. Conversely, for any sequence of sections avoiding
these functions, $\bigcup_n e_n[S_n]$ converges. For a fixed $U$,
choose one point outside $U$ from each section that has one, using
code zero elsewhere. Avoidance leaves only finitely many such rows,
each contributing finitely many points by row convergence. The
section sizes translate the three requirements in both directions.
$\blacksquare$

Even [arrays with overlapping or repeated rows](alpha-row-overlaps.md)
give triples admitting such presentations.

## The extreme requirements

For this same $F$, the cofinite ideal is the
[family of bounded restrictions](alpha-row-restrictions.md)
$\mathcal B(F)$. Indeed, on each required row choose $g(n)$ so
that $S_n$ contains all $k\ge g(n)$. Then $f(n)>g(n)$ forces an
exception. Conversely, use these tails on the required rows and
empty sections elsewhere.

For $E\in T$ one can keep a single choice $g(n)$ in each required
row and discard all other choices. Thus $E\in T$ exactly when some
$g:\mathbb N\to\mathbb N$ satisfies
$$
 \{n\in E\mid f(n)=g(n)+1\}\text{ is finite for every }f\in F.
$$
$\blacksquare$
