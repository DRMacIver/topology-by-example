# A group of size ℵ₁ with different Zariski and Markov topologies

The cardinality issue in TBE-OP-2395 is avoided by changing the grid in the
central extension used for TBE-OP-0052. Let the rows be indexed by natural
numbers and the columns by a nonempty linear order L without a last element
in which every countable set has an upper bound. We can take L = ω₁.

Put I = ℕ × L, T = L × Finset(I) and J = I ⊔ T. Take the free vector
space V on J over the two-element field. Specify a bilinear form B on V
by giving the basis pairs on which it takes the value one.

* B((n,α),(n,β)) = 1 when α < β.
* B((β,E),(n,α)) = 1 when the first argument is a member of T, α ≤ β
  and (n,α) ∉ E.

All remaining basis pairs have value zero. Give G = V × F₂ the product
(v,s)(w,t) = (v+w,s+t+B(v,w)). Bilinearity gives associativity and
(−v,−s+B(v,v)) is the inverse. This group has cardinality |L| since all
the supports and exception sets are finite. Write z=(0,1) and aᵢ=(eᵢ,0)
for i in I. Let A be the set of the aᵢ.

The identity does not belong to A. Given finitely many group elements,
choose a row untouched by their grid supports and a column strictly
larger than all their tester bounds. The corresponding aᵢ is an
involution outside this finite set and commutes with it. Thus A is
not algebraic by the finite word argument of TBE-OP-0052.

In any Hausdorff group topology and for any point x outside A, continuity
and z ≠ 1 give a neighbourhood U of x in which pq ≠ zqp for all p,q in U.
At most one grid element from any one row lies in U. The set of indices
of these grid elements therefore has bounded columns, say by β. Drop
from U the finitely many grid elements with indices from the support of
x, calling those indices E. The basis element b for (β,E) commutes with x
and satisfies by = zyb for every remaining y of A in U. Intersect with
the open neighbourhood of x on which by ≠ zyb. The result is disjoint
from A, proving unconditional closedness.

This argument adapts the central extension in Evgenii Pavlov's 0052
solution. It does not use a non-topologizable group or a set-theoretic
hypothesis.

This note was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
