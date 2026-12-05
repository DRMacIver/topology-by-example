import Engelking.Glossary.Ch1
open Set Topology
namespace Engelking

universe u

/-- Engelking 1.4.16. For an open mapping `f`, the character of the image of a point is at most
the character of the point. -/
theorem charAt_image_le_charAt_of_isOpenMapping {X : Type u} {Y : Type u}
    [TopologicalSpace X] [TopologicalSpace Y] {f : X → Y} (hf : IsOpenMapping f) :
    ∀ x : X, charAt (f x) ≤ charAt x := by
  obtain ⟨hcont, hopen⟩ := hf
  intro x
  -- images of a base at `x` form a base at `f x`
  obtain ⟨B, hB, hcard⟩ := exists_isBaseAt_mk_eq_charAt x
  have hB' : IsBaseAt (f x) ((fun U => f '' U) '' B) := by
    refine ⟨?_, ?_⟩
    · rintro _ ⟨U, hU, rfl⟩
      exact ⟨hopen U (hB.1 U hU).1, mem_image_of_mem f (hB.1 U hU).2⟩
    · intro V hV
      have hpre : IsNbhd x (f ⁻¹' V) := ⟨hcont.isOpen_preimage V hV.1, hV.2⟩
      obtain ⟨U, hU, hxU, hUV⟩ := hB.2 (f ⁻¹' V) hpre
      exact ⟨f '' U, ⟨U, hU, rfl⟩, mem_image_of_mem f hxU, image_subset_iff.2 hUV⟩
  have hle : Cardinal.mk ((fun U => f '' U) '' B) ≤ Cardinal.mk B := Cardinal.mk_image_le
  exact (charAt_le_iff.2 ⟨_, hB', hle⟩).trans hcard.le

/-- Engelking 1.4.16. If an open mapping `f` maps `X` onto `Y`, then the weight of `Y` is at most
the weight of `X`. -/
theorem weight_le_weight_of_surjective_isOpenMapping {X : Type u} {Y : Type u}
    [TopologicalSpace X] [TopologicalSpace Y] {f : X → Y} (hf : IsOpenMapping f)
    (hfs : Function.Surjective f) :
    weight Y ≤ weight X := by
  obtain ⟨hcont, hopen⟩ := hf
  -- images of a base for `X` form a base for `Y`
  obtain ⟨B, hB, hcard⟩ := exists_isBase_mk_eq_weight (X := X)
  have hBn := isBase_iff_forall_isNbhd.1 hB
  have hB' : IsBase ((fun U => f '' U) '' B) := by
    refine isBase_iff_forall_isNbhd.2 ⟨?_, ?_⟩
    · rintro _ ⟨U, hU, rfl⟩
      exact hopen U (hBn.1 U hU)
    · intro y V hV
      obtain ⟨x, rfl⟩ := hfs y
      have hpre : IsNbhd x (f ⁻¹' V) := ⟨hcont.isOpen_preimage V hV.1, hV.2⟩
      obtain ⟨U, hU, hxU, hUV⟩ := hBn.2 x (f ⁻¹' V) hpre
      exact ⟨f '' U, ⟨U, hU, rfl⟩, mem_image_of_mem f hxU, image_subset_iff.2 hUV⟩
  have hle : Cardinal.mk ((fun U => f '' U) '' B) ≤ Cardinal.mk B := Cardinal.mk_image_le
  rw [← hcard]
  exact (weight_le_mk hB').trans hle

/-- Engelking 1.4.16. If an open mapping `f` maps `X` onto `Y`, then the character of `Y` is at
most the character of `X`. -/
theorem character_le_character_of_surjective_isOpenMapping {X : Type u} {Y : Type u}
    [TopologicalSpace X] [TopologicalSpace Y] {f : X → Y} (hf : IsOpenMapping f)
    (hfs : Function.Surjective f) :
    character Y ≤ character X := by
  rw [character_le_iff]
  intro y
  obtain ⟨x, rfl⟩ := hfs y
  exact (charAt_image_le_charAt_of_isOpenMapping hf x).trans (charAt_le_character x)

end Engelking
