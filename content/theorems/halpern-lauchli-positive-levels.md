---
name: 'Parametrised Halpern–Läuchli with a positive set of levels'
kind: general
concerns:
  spaces: [cantor-set]
status: lean
lean: TopologyByExample.ParameterizedHL.DiagonalIdeal.positive_levels
---
## Statement

Let $I$ be an ideal on $\mathbb N$ containing the finite sets and
[admitting positive diagonals](almost-disjoint-positive-diagonals.md).
Fix $S\notin I$, a nonnegative integer $d$ and a finite nonempty
colour set $D$. For each $k\in\mathbb N$ and $t\subseteq\{0,\ldots,k-1\}$
let $g(k,t,\cdot)$ colour $(2^k)^d$ by $D$.

There are a positive $A\subseteq S$, nonempty perfect sets
$P_j\subseteq 2^{\mathbb N}$ for $j<d$ and a single colour $e\in D$
such that for every infinite $B\subseteq A$ there are infinitely many
$k\in B$ with
$$
g(k,B\cap k,u)=e
\quad\text{for every }u\in\prod_{j<d}(P_j\mathbin{\upharpoonright}k).
$$
Here $B\cap k$ is the set of elements of $B$ below $k$ and
$P_j\mathbin{\upharpoonright}k$ consists of the length $k$ initial
segments of members of $P_j$. A *perfect* set is closed with no isolated points.

## Proof

For each $k$ and finite $t\subseteq\mathbb N$ let a box certify $e$
if every tuple $x$ in it has
$g(k,t\cap k,x\mathbin{\upharpoonright}k)=e$, truncating in each coordinate.
This is a [decision](halpern-lauchli-simultaneous-decisions.md), since
extending every string to length at least $k$ suffices to determine the
colour.

The sets $S\setminus F$ for $F\in I$ have the finite intersection
property. Extend them to a free ultrafilter $U$. All members of $U$
are positive. Obtain $(R_n)$ and $e$ from the
[diagonal levels theorem](halpern-lauchli-diagonal-levels.md).
Take a positive diagonal $A$ for the decreasing sequence $S\cap R_n$.
It is infinite, lies in $S$ and is a diagonal for $(R_n)$.
The theorem gives the $P_j$. At each successful $k$ every tuple of
initial segments in the statement extends to a tuple from the product
of the $P_j$, hence lies under the same colour decision. $\blacksquare$
