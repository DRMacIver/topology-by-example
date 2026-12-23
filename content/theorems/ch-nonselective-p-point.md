---
name: 'A nonselective P-point under the continuum hypothesis'
kind: general
axioms: [ch]
concerns:
  spaces: [stone-cech-remainder]
status: lean
lean: TopologyByExample.IdealForcing.exists_nonselective_p_point
---
## Statement

Assume the [continuum hypothesis](../axioms/ch.md).
There is a free [ultrafilter](../glossary/filter-and-ultrafilter.md)
on $\mathbb N$ which is a P-point and is
[not selective](selective-ultrafilter-finite-partitions.md).
Here a *P-point* is a free ultrafilter $U$ such that for every countable
partition of $\mathbb N$ either one piece belongs to $U$ or some
$A\in U$ meets each piece in a finite set.

## Proof

Identify $\mathbb N$ with $\mathbb N\times\mathbb N$. Call a set
*wide* if for every $k$ some row of index at least $k$ contains
at least $k$ of its points. Deleting finitely many points preserves
width. A finite union of sets that are not wide cannot be wide,
since sufficiently late rows in the union have a common finite
bound on their sizes.

Write $A\subseteq^* B$ if $A\setminus B$ is finite. Any countable
family of wide sets pairwise comparable under $\subseteq^*$ has a wide
set almost contained in every member. For the empty family take the
whole space. Otherwise each finite intersection
is wide, since it contains all but finitely many points of one of its
factors. Enumerate the family, repeating terms if necessary. From the
intersection of the first $k$ terms take $k$ points in one row of
index at least $k$. The union of these finite choices works.

List all subsets as $(D_\alpha)_{\alpha<\omega_1}$ using CH.
At stage $\alpha$ take a wide set almost contained in all preceding
choices. Split it by $D_\alpha$ and its complement, and let
$A_\alpha$ be a wide piece. The sets almost containing some $A_\alpha$
form a free filter, and the decisions make it an ultrafilter $U$.

Given a countable partition with no piece in $U$, the complement of
each piece almost contains a chosen set. One later $A_\alpha$ works
for all these complements by regularity of $\omega_1$, giving the
P-point property. Every member of $U$ is wide. The row index is
neither constant nor injective on any such set, so $U$ is nonselective. $\blacksquare$
