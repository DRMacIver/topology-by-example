/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.SparseTwin059
public import TopologyByExample.Spaces.OrdinalFunctionObstruction

/-!
# Closed discrete families with large closures

Suppose every open set meeting an uncountable part of a closed
discrete family contains all but countably many of its points in
its closure. Disjoint open sets cannot both meet uncountably
many points of the family.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

@[expose] public noncomputable section

open Set Filter Topology TopologicalSpace

namespace TopologyByExample.OrdinalFunction

open Cardinal

/-- Data of a family whose uncountable parts force large closures. -/
structure ClosureFamily (A X : Type) [TopologicalSpace X] where
  /-- The family of points. -/
  p : A → X
  /-- Distinct indices give distinct points. -/
  inj : Function.Injective p
  /-- Every subfamily has closed image. -/
  closed : ∀ S, IsClosed (p '' S)
  /-- Large open traces have cocountable closure. -/
  large : ∀ U, IsOpen U → ¬ (p ⁻¹' U).Countable → {i | p i ∉ closure U}.Countable

namespace ClosureFamily

variable {A X : Type} [TopologicalSpace X] (F : ClosureFamily A X)

/-- Disjoint open sets cannot both have uncountable traces. -/
theorem disjoint {U V : Set X} (ho : IsOpen U) (hv : IsOpen V) (hd : Disjoint U V)
    (hu : ¬ (F.p ⁻¹' U).Countable) : (F.p ⁻¹' V).Countable :=
  by
    refine (F.large U ho hu).mono ?_
    exact fun _ hi hm ↦ disjoint_left.mp (hd.closure_left hv) hm hi

variable [Uncountable A]

private theorem partition (A : Type) [Uncountable A] :
    ∃ q : A → ℕ, ∀ n, ¬ (q ⁻¹' {n}).Countable := by
  have he : #(ℕ × A) = #A := by
    rw [mk_prod, lift_id, lift_id, mk_nat, aleph0_mul_eq (aleph0_le_mk _)]
  obtain ⟨e⟩ := Cardinal.eq.mp he
  refine ⟨fun i ↦ (e.symm i).1, fun n hc ↦ ?_⟩
  have h := hc.preimage (f := fun i : A ↦ e (n, i))
    (e.injective.comp (fun _ _ h ↦ congrArg Prod.snd h))
  exact not_countable (α := A) (countable_univ_iff.mp (h.mono fun i _ ↦ by simp))

include F in
theorem not_normal : ¬ NormalSpace X := by
  intro h
  obtain ⟨q, hq⟩ := partition A
  obtain ⟨U, V, ho, hv, hs, ht, hd⟩ := normal_separation
    (F.closed (q ⁻¹' {0})) (F.closed (q ⁻¹' {1})) ((disjoint_image_iff F.inj).mpr
      (Disjoint.preimage q (disjoint_singleton.mpr zero_ne_one)))
  apply hq 1
  exact (F.disjoint ho hv hd (fun hc ↦ hq 0
    (hc.mono fun _ hi ↦ hs (mem_image_of_mem F.p hi)))).mono
      fun _ hi ↦ ht (mem_image_of_mem F.p hi)

include F in
theorem not_countablyParacompact : ¬ CountablyParacompactSpace X := by
  intro h
  obtain ⟨q, hq⟩ := partition A
  let B (n : ℕ) := F.p '' (q ⁻¹' Ici n)
  have he : ⋂ n, B n = ∅ := by
    apply eq_empty_of_forall_notMem
    intro x hx
    obtain ⟨i, -, rfl⟩ := mem_iInter.mp hx 0
    obtain ⟨k, hk, he⟩ := mem_iInter.mp hx (q i + 1)
    obtain rfl := F.inj he
    exact (Nat.not_succ_le_self _ hk)
  obtain ⟨V, hv, hs, hc⟩ :=
    countablyParacompactSpace_iff_exists_open_iInter_closure_eq_empty.mp h B
      (fun _ ↦ F.closed _) (fun _ _ hl ↦ image_mono (preimage_mono (Ici_subset_Ici.mpr hl))) he
  have hd (n : ℕ) : {i | F.p i ∉ closure (V n)}.Countable := by
    refine F.large _ (hv n) fun hh ↦ hq n (hh.mono ?_)
    intro i hi
    exact hs n (mem_image_of_mem F.p (show i ∈ q ⁻¹' Ici n from (show q i = n from hi).ge))
  obtain ⟨i, -, hi⟩ := not_subset.mp fun h ↦
    not_countable (α := A) (countable_univ_iff.mp ((countable_iUnion hd).mono h))
  exact hc.subset (mem_iInter.mpr fun n ↦ Classical.byContradiction fun hn ↦
    hi (mem_iUnion.mpr ⟨n, hn⟩) : F.p i ∈ ⋂ n, closure (V n))

end ClosureFamily

end TopologyByExample.OrdinalFunction
