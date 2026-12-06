/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
import Halbeisen.Glossary.Ch12

/-!
# Halbeisen 12.S.meet_join_order: the meet and join of partitions are ordered when the domains are nested

The item records a consequence of the definitions of the meet `P ⊓ Q` and the join `P ⊔ Q` of two partitions:
when the domain of `P` is contained in the domain of `Q`, the meet lies coarser than `Q`, which lies coarser than
the join. Both objects are the glossary's named objects, so the statement quantifies over every `R` with
`IsPartitionMeet P Q R` and every `S` with `IsPartitionJoin P Q S`; existence and uniqueness of these objects are
not asserted, as in the book. The partition hypotheses on `P` and `Q` are the book's standing context for this
paragraph ("for partitions `P` and `Q`") and are restored explicitly, since `IsCoarserThan` does not require them.
The statement is for arbitrary sets `α`, following the glossary's partitions of a general set.

The item has no proof in the book (`omitted_as_obvious`). No part is deferred. The proof here reads both
order facts off the definitions: the meet predicate already requires `R` to be coarser than `Q`, and the join
predicate already requires `Q` to be coarser than `S`, so the domain and partition hypotheses are not used.

This file was written by Claude (Anthropic's AI model) working under the direction of David R. MacIver, who
reviews it and is responsible for it.
-/

namespace Halbeisen

universe u

/-- Halbeisen 12.S.meet_join_order. If `P` and `Q` are partitions with `Dom(P) ⊆ Dom(Q)`, then the meet `R` of
`P` and `Q` is coarser than `Q`, and `Q` is coarser than the join `S` of `P` and `Q`. -/
theorem meet_join_order_of_dom_subset {α : Type u} (P Q R S : Set (Set α))
    (hP : IsPartition P) (hQ : IsPartition Q)
    (hdom : partitionDom P ⊆ partitionDom Q)
    (hR : IsPartitionMeet P Q R) (hS : IsPartitionJoin P Q S) :
    IsCoarserThan R Q ∧ IsCoarserThan Q S := by
  -- The partition and domain hypotheses are not needed: both conjuncts are part of the meet and join
  -- predicates. They are named in discarded hypotheses so that the unused-variable linter accepts them.
  have _hPused := hP
  have _hQused := hQ
  have _hdomused := hdom
  exact ⟨hR.2.2.2.1, hS.2.2.2.1⟩

end Halbeisen
