/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Operators.AlphaTransfers
import all TopologyByExample.Operators.AlphaTransfers

/-!
# Amalgamating convergent sets in an open extension

The original space handles limits in its open image. At the extra point
each of the five conditions is witnessed by the entire union.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

open Set

namespace TopologyByExample.Alpha

variable {X : Type*} {k : Kind}

private theorem captures_union (s : ℕ → Set X) (hs : ∀ n, (s n).Infinite) :
    Captures s (⋃ i, s i) k := by
  have hsub (n) : (s n \ ⋃ i, s i).Finite :=
    finite_empty.subset fun _ h ↦ (h.2 (subset_iUnion s n h.1)).elim
  have hinf (n) : (s n ∩ ⋃ i, s i).Infinite :=
    (hs n).mono (subset_inter Subset.rfl (subset_iUnion s n))
  cases k with
  | one => exact hsub
  | half => exact infinite_univ.mono fun n _ ↦ hsub n
  | two => exact hinf
  | three => exact infinite_univ.mono fun n _ ↦ hinf n
  | four => exact infinite_univ.mono fun n _ ↦ (hinf n).nonempty

/-- Each sequence amalgamation property is invariant under open extension. -/
public theorem openExtension_iff [TopologicalSpace X] :
    Space k (OpenExtension X) ↔ Space k X := by
  refine ⟨fun _ ↦ of_embedding OpenExtension.isEmbedding_some, fun h ↦ ⟨?_⟩⟩
  intro x s hs hd
  cases x with
  | coe x => exact amalgamate OpenExtension.isOpenEmbedding_some h x s hs hd
  | point =>
    refine ⟨⋃ i, s i, Subset.rfl, countable_iUnion fun n ↦ (hs n).1,
      (hs 0).2.1.mono (subset_iUnion s 0), ?_, captures_union s fun n ↦ (hs n).2.1⟩
    intro U hU
    simp [OpenExtension.mem_nhds_point.mp hU]

end TopologyByExample.Alpha
