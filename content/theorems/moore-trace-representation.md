---
name: 'Representing $\aleph_1$ sets by traces on the integers'
kind: general
status: lean
lean: TopologyByExample.MooreTraces.representation
references:
  - source: van-douwen-przymusinski-1980-separable
    locator: 'Theorem 2.3, p. 149'
    note: 'The cited result gives the finite cover and disjointness conditions. Here the recursion keeps all finite membership patterns.'
---
## Statement

Let $X$ be a nonempty set and $(B_i)_{i\in I}$ a family of
subsets of $X$ with $|I|\le\aleph_1$. There are sets
$A_i\subseteq\mathbb N$ such that on every finite list
of indices the patterns of membership and nonmembership
realized in $X$ are precisely the patterns occurring
infinitely often on the integers.

## Proof

Well order the indices with all proper initial segments
countable. At each stage keep two requirements for every
finite list of assigned indices.

* Every sufficiently late integer agrees on the list
  with some point of $X$.
* The pattern of each point of $X$ on the list occurs
  arbitrarily late.

At a limit stage every finite list appeared earlier.
For the successor step let $j$ be the next index.
Exhaust its predecessors by increasing finite sets $F_k$.
First choose $g(n)\in X$ modelling the membership pattern
of $n$ on the largest $F_k$ with $k\le n$ on which this is
possible. Use any point of $X$ when there is no such $k$.
For each fixed predecessor $i$ this gives
$$
 n\in A_i\quad\Longleftrightarrow\quad g(n)\in B_i
$$
for all sufficiently large $n$, by the first requirement.

Choose a sequence $c(k)$ of points of $X$ representing every
realized pattern on every finite list of predecessors and $j$
infinitely often. There are only countably many lists, with
finitely many patterns each. Recursively choose strictly increasing
$r(k)$ so that $r(k)$ agrees with $c(k)$ on $F_k$.
This uses the second requirement only on old indices.
Replace $g(r(k))$ by $c(k)$ for all $k$, calling the resulting
function $f$. Eventual agreement at each old index still holds
because that index belongs to every sufficiently late $F_k$.

Now put $A_j=\{n:f(n)\in B_j\}$. Eventual agreement with
$f$ on every finite list gives the first requirement.
The subsequence $f(r(k))=c(k)$ gives the second.
The induction starts with the empty list since $X$ is nonempty.
On any finite list there are only finitely many possible patterns,
so the two requirements give the stated equivalence. $\blacksquare$
