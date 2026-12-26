/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.NoetherianBase.Deletion
public import TopologyByExample.Theorems.NoetherianBase.Isolated

/-!
# Turning a coloured outer base into a Noetherian one

The main lemma of Soukup and Szentmiklóssy uses the local regular open
cardinal to bound the number of Noetherian families that may be combined.
Isolated points of the target subspace are treated separately.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

open Cardinal hiding univ
open Set Function

namespace TopologyByExample.NoetherianBase

variable {X I : Type} [TopologicalSpace X] [RegularSpace X] [T1Space X]
  {Y : Set X} {F : Set (Set X)}

/-- Sufficiently many regular opens near every target point. -/
def Rich (Y : Set X) (κ : Cardinal.{0}) : Prop :=
  ∀ U, IsRegularOpen U → (U ∩ Y).Nonempty → κ ≤ rho U

omit [RegularSpace X] [T1Space X] in
theorem Rich.weaken {κ μ : Cardinal.{0}} (h : Rich Y κ) (hμ : μ ≤ κ) : Rich Y μ :=
  fun _ hu hn ↦ hμ.trans (h _ hu hn)

/-- A regular open outer base coloured by Noetherian families can be replaced by a
Noetherian regular open outer base if every patch supports enough colours. -/
theorem compress (hf : Outer Y F) (c : Set X → I) (hi : ℵ₀ ≤ #I)
    (hn : ∀ i, Noetherian {A ∈ F | c A = i}) (hr : Rich Y #I) : HasOuter Y := by
  obtain ⟨M⟩ := exists_markers hi hr
  have ht : Outer (Y \ isolated Y) (M.delete c '' choices Y F) := by
    constructor
    · rintro _ ⟨a, ha, rfl⟩
      exact (hf.1 _ ha.1).inter (M.regular _ _)
    · rintro x ⟨hy, hx⟩ U hxu hu
      obtain ⟨A, ha, hxa, hs⟩ := hf.2 x hy U hxu hu
      have hA := (hf.1 A ha).isOpen
      have hinf : (A ∩ Y).Infinite := fun h ↦ hx ⟨hy, A, hxa, hA, h⟩
      obtain ⟨s, n, ht⟩ := first_sequence hA hinf
      obtain ⟨B, hb, hxb, hl⟩ := M.covered c ha ht hxa
      exact ⟨B, hb, hxb, hl.trans hs⟩
  have hh : HasOuter (Y \ isolated Y) := ⟨_, ht, M.noetherian_delete c hn⟩
  exact (hh.union (isolated_outer Y)).mono fun _ hy ↦
    (em _).elim Or.inr fun h ↦ Or.inl ⟨hy, h⟩

/-- Cover a set by subspaces with Noetherian outer bases. When the number of
subspaces is locally small enough, one Noetherian outer base suffices. -/
theorem combine_outer {κ : Cardinal.{0}} (hκ : ℵ₀ ≤ κ) (hI : #I ≤ κ) (Z : I → Set X)
    (hz : ∀ i, HasOuter (Z i)) (hc : Y ⊆ ⋃ i, Z i) (hr : Rich Y κ) : HasOuter Y := by
  classical
  choose B hb hn using hz
  let F := ⋃ i, B i
  have hf : Outer Y F := by
    constructor
    · intro U hu
      obtain ⟨i, hi⟩ := mem_iUnion.mp hu
      exact (hb i).1 _ hi
    · intro x hx U hxU hu
      obtain ⟨i, hi⟩ := mem_iUnion.mp (hc hx)
      obtain ⟨A, ha, ht⟩ := (hb i).2 _ hi U hxU hu
      exact ⟨A, mem_iUnion_of_mem i ha, ht⟩
  let K := κ.ord.ToType
  have hk : #K = κ := mk_ord_toType _
  have : Nonempty K := mk_ne_zero_iff.mp (hk.trans_ne (aleph0_pos.trans_le hκ).ne')
  obtain ⟨e⟩ := (Cardinal.le_def I K).mp (hI.trans_eq hk.symm)
  let c (A : Set X) := if h : A ∈ F then e (mem_iUnion.mp h).choose else Classical.ofNonempty
  refine compress hf c (hκ.trans_eq hk.symm) (fun k ↦ ?_) (hr.weaken hk.le)
  apply Noetherian.upper
  rintro A ⟨ha, he⟩
  refine ⟨_, hn (mem_iUnion.mp ha).choose, ?_⟩
  rintro D ⟨hd, he'⟩ _
  have hh : c D = c A := he'.trans he.symm
  simp only [c, dite_eq_left hd, dite_eq_left ha] at hh
  rw [← e.injective hh]
  exact (mem_iUnion.mp hd).choose_spec

end TopologyByExample.NoetherianBase
