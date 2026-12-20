---
name: A filter with prescribed gaps and a selection property under CH
kind: general
axioms: [ch]
status: lean
lean: TopologyByExample.GapFilter.exists_filter
concerns:
  properties: [omega-rothberger, omega-choose-groupable]
---
## Statement

Assume the [continuum hypothesis](../axioms/ch.md). There is a proper
filter $\mathcal F$ on $\mathbb N$ containing the cofinite sets with
the following properties.

* For every $f\colon\mathbb N\to\mathbb N$, some $A\in\mathcal F$
  misses $[n,f(n)]$ for arbitrarily large $n$.
* Suppose $(P_i)_{i\in\mathbb N}$ is a sequence of families of finite
  subsets of $\mathbb N$. If every $A\in\mathcal F$ contains a member
  of each $P_i$, one can choose $s_i\in P_i$ so that every
  $A\in\mathcal F$ contains some $s_i$.

## Proof

Call a family of finite sets *positive* for a filter if each filter
member contains one of those finite sets. During the construction
keep a list of families that must remain positive. Start with the
cofinite filter and put the family of all singletons on the list.
Its positivity ensures that the filter stays proper.

There are continuum many pairs of a function $f$ and a sequence
$(P_i)$ as above, since the set of finite subsets of $\mathbb N$ is
countable. List them in order type $\omega_1$. At each stage we have
a filter with countable basis $(B_i)$ and a countable list.

*Selection.* If all $P_i$ are positive, choose $s_i\in P_i$ with
$s_i\subseteq B_i$. The family of chosen sets is positive, so add it
to the list. Otherwise a filter member already witnesses failure of
the hypothesis for this sequence, and remains a witness in every
extension.

*Gaps.* Enumerate all pairs $(Q,B_i)$ of listed families and basis
sets. For each pair in turn, choose a finite $t\in Q$ contained in
$B_i$ and above all previous gaps. This is possible since intersecting
$B_i$ with a tail of $\mathbb N$ gives a filter member. Choose $n$
larger than all numbers selected so far and larger than both endpoints
of all earlier gaps. Reserve $[n,f(n)]$ as the next gap.

Let $G$ be the union of the chosen $t$. It misses the reserved
intervals. Adjoin $G$ to the filter, replacing the basis by
$(B_i\cap G)$. Every new basis set contains a member of each listed
family by construction, so positivity persists.

*Unions.* At a nonzero limit stage take the union of the preceding
filters and the union of the lists. Any one filter member and any one
listed family occur together from some stage on, so positivity is
preserved. The union of the preceding bases is a basis, still
countable at each countable limit, as is the list.

Finally take the same unions over $\omega_1$. Every function received
its gaps, and any sequence positive for the final filter was positive
at its stage. Its chosen family is still positive, as required.
$\blacksquare$
