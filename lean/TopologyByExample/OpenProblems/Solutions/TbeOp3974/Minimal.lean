/-
Copyright (c) 2026 Lucas Wiman. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Lucas Wiman
-/
module
public import TopologyByExample.OpenProblems.Solutions.TbeOp3974.Group

/-!
# Total minimality via a group word that truncates the rotation coordinates

The proof was written by OpenAI's Codex (GPT-6.2 Astra) and checked by Claude agents and by
Lean.

This file was written by OpenAI's Codex (GPT-6.2 Astra) and Claude (Anthropic's AI model) working
under the direction of Lucas Wiman (lucaswiman).
-/

@[expose] public noncomputable section

open Set Function Filter Topology DihedralGroup

namespace TopologyByExample.OpenProblems.Solutions.TbeOp3974

private def restrictHom (F : Finset ℝ) : group →* (F → D) where
  toFun x i := x.val i.val
  map_one' := rfl
  map_mul' _ _ := rfl

private abbrev tail (F : Finset ℝ) := (restrictHom F).ker

private theorem mem_tail {F : Finset ℝ} {x : group} :
    x ∈ tail F ↔ ∀ i ∈ F, x.val i = 1 :=
  ⟨fun h i hi ↦ congrFun (show restrictHom F x = 1 from h) ⟨i, hi⟩,
    fun h ↦ funext fun i ↦ h i i.property⟩

private def switch (F : Finset ℝ) : group := by
  classical
  refine ⟨fun i ↦ if i ∈ F then 1 else t, ?_⟩
  have h (i : ℝ) : (if i ∈ F then (1 : D) else t) ∈ vertex := by
    split
    · exact vertex.one_mem
    · exact Or.inr rfl
  change {i | _}.Countable
  simp [h]

private def word {H : Type*} [Group H] (k x : H) : H := (k * x * k⁻¹ * x⁻¹)⁻¹ * x

private theorem word_map {G H : Type*} [Group G] [Group H] (f : G →* H) (k x : G) :
    word (f k) (f x) = f (word k x) := by simp [word]

private theorem cut_inside (F : Finset ℝ) (x : group) {i : ℝ} (hi : i ∈ F) :
    (word (switch F) x).val i = x.val i := by
  change word (if i ∈ F then 1 else t) (x.val i) = x.val i
  simp [hi, word]

private theorem cut_outside (F : Finset ℝ) (x : group) {i : ℝ} (hi : i ∉ F) :
    (word (switch F) x).val i ∈ vertex := by
  change word (if i ∈ F then 1 else t) (x.val i) ∈ vertex
  rw [ite_eq_right hi]
  exact (by decide : ∀ d : D, word t d = 1 ∨ word t d = t) _

private theorem open_tail {H : Type} [Group H] [TopologicalSpace H] [IsTopologicalGroup H]
    [T2Space H] (f : group →* H) (hf : Continuous f) (hs : Surjective f) (F : Finset ℝ) :
    IsOpen ((tail F).map f : Set H) := by
  let C := {x : group | ∀ i ∉ (∅ : Set ℝ), x.val i ∈ vertex} ∩ (tail F : Set group)
  have hct : Continuous (restrictHom F) := continuous_pi fun i ↦
    (continuous_apply i.val).comp continuous_subtypeVal
  have hclosed : IsClosed (tail F : Set group) :=
    (isClosed_singleton (x := (1 : F → D))).preimage hct
  have compactC : IsCompact C := (compact_box countable_empty).inter_right hclosed
  let W := word (f (switch F))
  have cont : Continuous W := by
    unfold W word
    fun_prop
  have eqn : ((tail F).map f : Set H) = W ⁻¹' (f '' C) := by
    ext y
    constructor
    · rintro ⟨x, hx, rfl⟩
      refine ⟨word (switch F) x, ⟨?_, ?_⟩, (word_map ..).symm⟩
      · intro i _
        by_cases hi : i ∈ F
        · rw [cut_inside _ _ hi, mem_tail.mp hx _ hi]
          exact vertex.one_mem
        · exact cut_outside _ _ hi
      · exact mem_tail.mpr fun i hi ↦ (cut_inside _ _ hi).trans (mem_tail.mp hx _ hi)
    · obtain ⟨x, rfl⟩ := hs y
      rintro ⟨c, hc, he⟩
      change f c = word (f (switch F)) (f x) at he
      rw [word_map] at he
      let z := x * (word (switch F) x)⁻¹
      have hz : z ∈ tail F := mem_tail.mpr fun i hi ↦ by
        change x.val i * ((word (switch F) x).val i)⁻¹ = 1
        simp [cut_inside _ _ hi]
      refine ⟨z * c, (tail F).mul_mem hz hc.2, ?_⟩
      simp [z, he]
  have := Subgroup.FiniteIndex.map_of_surjective (tail F) hs
  apply Subgroup.isOpen_of_isClosed_of_finiteIndex
  rw [eqn]
  exact (compactC.image hf).isClosed.preimage cont

/-- Every continuous surjective homomorphism from the group onto a Hausdorff topological
group is open. -/
theorem group_totallyMinimal : IsTotallyMinimalGroup group := by
  refine ⟨inferInstance, inferInstance, ?_⟩
  intro H _ _ f hH hT hf hs
  apply IsTopologicalGroup.isOpenMap_iff_nhds_one.mpr
  intro U hU
  obtain ⟨V, hV, hVU⟩ := mem_map_iff_exists_image.mp hU
  obtain ⟨O, hO, hOV⟩ := (mem_nhds_subtype _ _ _).mp hV
  simp only [nhds_pi, Filter.mem_pi'] at hO
  obtain ⟨F, B, hB, hBO⟩ := hO
  apply mem_of_superset ((open_tail f hf hs F).mem_nhds ((tail F).map f).one_mem)
  rintro _ ⟨x, hx, rfl⟩
  apply hVU
  refine ⟨x, hOV (hBO ?_), rfl⟩
  intro i hi
  rw [mem_tail.mp hx i hi]
  exact mem_of_mem_nhds (hB i)

end TopologyByExample.OpenProblems.Solutions.TbeOp3974
