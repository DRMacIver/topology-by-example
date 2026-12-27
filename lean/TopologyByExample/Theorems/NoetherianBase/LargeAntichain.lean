/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.NoetherianBase.Decomposition
public import TopologyByExample.Theorems.NoetherianBase.HomogeneousAntichain

/-!
# Incomparable families of full regular open cardinality

The non-atomic cells supply local antichains. If instead the trace alone
accounts for the cardinality, pairs of disjoint regions can encode arbitrary
subsets of the trace.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

open Cardinal hiding univ
open Set Function

namespace TopologyByExample.NoetherianBase

variable {X I : Type} [TopologicalSpace X] {U : Set X}

theorem Packs.antichain (h : Packs U I) (hu : IsRegularOpen U) (hi : ℵ₀ ≤ #I) :
    HasAntichain U (I → Bool) := by
  have hc : #(I × Bool) ≤ #I := by
    rw [mk_prod, lift_id, lift_id]
    exact mul_le_of_le hi le_rfl (mk_le_aleph0.trans hi)
  obtain ⟨P, hp, hd⟩ := h.smaller hc
  let A (f : I → Bool) (p : I × Bool) := if f p.1 = p.2 then P p else ∅
  have ha (f p) : A f p ∈ RO (P p) := by
    unfold A
    split
    · exact ⟨(hp _).1.1, subset_rfl⟩
    · exact ⟨isRegularOpen_empty, empty_subset _⟩
  have he (f p) : assemble (A f) ∩ P p = A f p :=
    assemble_trace (fun p ↦ (hp p).1.1.isOpen) hd (ha f) _
  refine ⟨fun f ↦ assemble (A f), fun f ↦ assemble_mem hu
    (fun p ↦ (ha f p).2.trans (hp p).2), fun f g h ↦ funext fun i ↦ ?_⟩
  have hs : A f (i, f i) ⊆ A g (i, f i) := by
    rw [← he, ← he]
    exact inter_subset_inter_left _ h
  by_contra hn
  have ht := (hp (i, f i)).1.2
  have hf : A f (i, f i) = P (i, f i) := ite_eq_left rfl
  have hg : A g (i, f i) = ∅ := ite_eq_right (Ne.symm hn)
  exact ht.ne_empty (subset_empty_iff.mp (hf ▸ hg ▸ hs))

namespace Decomposition

variable (G : Decomposition X)

/-- The homogeneous non-atomic cells on a trace. -/
def nonatomic (G : Decomposition X) (U : Set X) :=
  {i : G.trace U // Homogeneous i.val.val}

/-- The data recorded in the non-atomic cells on the trace. -/
abbrev tuple (G : Decomposition X) (U : Set X) :=
  ∀ i : G.nonatomic U, RO i.val.val.val

theorem rho_bound [RegularSpace X] (U : Set X) :
    rho U ≤ #(Set (G.trace U) × G.tuple U) := by
  let s (B : RO U) : Set (G.trace U) := {i | i.val ∈ G.trace B.val}
  let f (B : RO U) (i : G.nonatomic U) : RO i.val.val.val :=
    ⟨_, B.property.1.inter (G.cell _ i.val.val.property).1.1, inter_subset_right⟩
  apply mk_le_of_injective (f := fun B ↦ (s B, f B))
  intro A B h
  obtain ⟨he, hf⟩ := Prod.mk.inj h
  refine Subtype.ext (G.trace_ext A.property.1 B.property.1 (G.trace_mono A.property.2)
    (G.trace_mono B.property.2) fun i ↦ ?_)
  rcases (G.cell _ i.val.property).2 with h | h
  · have ht : (A.val ∩ i.val.val).Nonempty ↔ (B.val ∩ i.val.val).Nonempty :=
      Set.ext_iff.mp he i
    ext x
    constructor
    · intro hx
      obtain ⟨y, hy⟩ := ht.mp ⟨x, hx⟩
      exact (h hy.2 hx.2) ▸ hy
    · intro hx
      obtain ⟨y, hy⟩ := ht.mpr ⟨x, hx⟩
      exact (h hy.2 hx.2) ▸ hy
  · exact congrArg Subtype.val (congrFun hf ⟨i, h⟩)

variable [RegularSpace X] [T1Space X]

theorem tuple_antichain (hu : IsRegularOpen U) : HasAntichain U (G.tuple U) :=
  HasAntichain.product (Y := fun i : G.nonatomic U ↦ RO i.val.val.val)
    (P := fun i ↦ G.part U i.val) hu (fun i ↦ (G.part_region hu i.val).1.isOpen)
    (fun _ ↦ inter_subset_left) (fun _ _ h ↦ G.part_disjoint U (Subtype.val_injective.ne h))
    fun i ↦ i.property.antichain (G.part_region hu i.val) inter_subset_right

end Decomposition

end TopologyByExample.NoetherianBase
