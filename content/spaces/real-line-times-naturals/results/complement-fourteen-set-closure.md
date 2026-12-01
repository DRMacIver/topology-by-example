---
name: The complement of the fourteen-set closure is a countable sum of real lines
status: lean
lean: TopologyByExample.ComplementClosureIntervals.complementHomeomorph
references:
  - {source: steen-seebach-2e, locator: 'Example 32, item 9, pp. 61–62, Figure 12'}
---
## Statement

Let $A$ be the real subset giving [fourteen closure–complement sets](../../../theorems/fourteen-closure-complement-sets.md).
Then $\mathbb R\setminus\overline A$ is homeomorphic to $\mathbb R\times\mathbb N$,
where $\mathbb N$ has the discrete topology.

## Proof

The complementary components are the intervals
$$\left(\frac1{n+2},\frac1{n+1}\right),\qquad n\in\mathbb N,$$
together with
$$(-\infty,0),\quad(1,2),\quad(4,9/2),\quad(9/2,5),\quad(6,7),\quad(8,\infty).$$
To check that no interval is missing near zero, take $x\in(0,1]$ that is not
a reciprocal. Since $1/(k+1)$ tends to zero, there is a least $k$ for which
$1/(k+1)<x$. This index is positive. Its predecessor gives
$1/(k+1)<x<1/k$, the second inequality being strict because $x$ is not a
reciprocal. Thus $x$ lies in one of the displayed gaps. Away from $[0,1]$,
the remaining intervals follow directly by complementing the closed intervals
and the singleton in $\overline A$.

All these intervals are pairwise disjoint and open in the real line, so their
union has the topology of their disjoint sum. Each bounded open interval is
homeomorphic to $\mathbb R$; translated or reflected logarithms give the same
identification for the two open rays. There are countably infinitely many
components. Enumerating them by $\mathbb N$ gives the desired homeomorphism.
$\blacksquare$
