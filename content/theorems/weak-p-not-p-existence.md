---
name: A weak P-point which is not a P-point
kind: general
status: lean
lean: TopologyByExample.SpecialPoints.exists_weakPPoint_not_pPoint
references:
- source: brian-verner-2016
  locator: §4, pp. 159–162, independent linked matrices and OK refinements
- source: handbook-set-theoretic-topology
  locator: Chapter 11, §4.1 and §4.3, pp. 549–556
concerns:
  spaces:
  - stone-cech-remainder
  - weak-p-point-deletion
---
## Statement

The [Stone–Čech remainder](../spaces/stone-cech-remainder/index.md) $\mathbb N^*$ contains a weak P-point which is not a P-point. Here a weak P-point is outside the closure of every countable set omitting it; at a P-point, every countable intersection of neighbourhoods is a neighbourhood.

## Proof

We construct a free ultrafilter with an OK refinement property. For every sequence $U_n$ of its members there will be members $V_\xi$, indexed by $\mathfrak c$ many indices, such that the intersection of any $n$ distinct $V_\xi$ is contained in $U_n$ modulo a finite set, for $n\geq1$.

The combinatorial construction starts on a countable set of nodes $(k,g)$, where $g$ assigns a subset of $2^k$ to each member of $2^k$. For binary sequences $x,y$, let
$$A^y_{x,n}=\{(k,g):|g(y\mathbin{\upharpoonright}k)|\leq n,
\ x\mathbin{\upharpoonright}k\in g(y\mathbin{\upharpoonright}k)\}.$$
For a fixed column $y$, the intersection of $n+1$ distinct degree-$n$ entries is finite: sufficiently long initial segments distinguish the chosen rows. Conversely, every finite choice of columns and at most $n$ rows of degree $n$ in each column is realized at every sufficiently large level. Distinct column prefixes can be assigned their required row prefixes independently.

Replace the ground set by pairs $(r,(k,g))$ and retain an entry only when $r\leq k$. Excess intersections are still finite, and every admissible finite pattern is infinite in each row $r$. Start with the filter of sets whose sections are cofinite in all but finitely many rows. Every admissible pattern meets every member of this filter infinitely often.

Enumerate all sequences of subsets of the countable ground set in $\mathfrak c$ stages, replacing each sequence by its finite initial intersections. Maintain the independence of the unused columns. If adjoining one term destroys independence, a finite pattern witnesses the failure. Adjoin that pattern and discard its finitely many columns; the complement of the offending term then belongs to the filter. Otherwise adjoin the entire decreasing sequence. From one unused column $y$, form
$$V_x=\bigcup_{n\geq1}(A^y_{x,n}\cap U_n).$$
Adjoin all these sets and discard column $y$. Any finite intersection of the new sets contains an admissible pattern intersected with some $U_n$, so independence persists. Outside $U_n$, an intersection of $n$ distinct new sets is contained in the corresponding degree-$(n-1)$ excess intersection, and is therefore finite.

At limit stages take the generated filter. Finite patterns remain compatible because they were compatible at every earlier stage. Finitely many columns are discarded at each stage, so fewer than $\mathfrak c$ columns have been used at any proper initial segment. The construction therefore continues through all requirements. Any ultrafilter extending the resulting proper filter has the stated OK property: a sequence of its members cannot have had one of its terms excluded.

This ultrafilter is not a P-point. The initial filter contains every tail of rows and the complement of every set finite in each row. A pseudointersection of the row tails would be finite in each row and therefore could not belong to the ultrafilter. At a P-point, the clopen neighbourhood basis would supply precisely such a pseudointersection.

Finally, an uncountable OK family prevents countable accumulation. If a countable set $\{p_n:n\in\mathbb N\}$ omits the constructed point, choose its $n$th neighbourhood to avoid the first $n$ listed points. Each listed point then belongs to only finitely many of the refining neighbourhoods. One member of the uncountable family misses the entire countable set. Transporting the ultrafilter along a bijection of the ground set with $\mathbb N$ gives the required point. $\blacksquare$
