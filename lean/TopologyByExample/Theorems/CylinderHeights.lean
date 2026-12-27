/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.CylinderLocalConnectivity

/-!
# Connected subsets at positive height

With totally disconnected labels, every connected set missing
the base is vertical. This uses the open chart on the positive
part and works for noncompact label spaces too.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public section

open Set Topology Function
open scoped unitInterval

namespace TopologyByExample.IsMappingCylinder

variable {K X : Type*} [TopologicalSpace K] [TopologicalSpace X]
  {q : I × K → X} (h : IsMappingCylinder q)

/-- Height in a mapping cylinder. -/
noncomputable def height (h : IsMappingCylinder q) (x : X) : I :=
  (surjInv h.quotient.surjective x).1

/-- Equal points have the same height. -/
theorem height_eq (p : I × K) : h.height (q p) = p.1 := by
  let r := surjInv h.quotient.surjective (q p)
  have he : q r = q p := surjInv_eq h.quotient.surjective _
  by_cases hr : r.1 = 0
  · by_cases hp : p.1 = 0
    · exact hr.trans hp.symm
    exact congrArg Prod.fst (h.unique p r hp he.symm).symm
  exact congrArg Prod.fst (h.unique r p hr he)

/-- Height is continuous on the quotient. -/
theorem continuous_height : Continuous h.height :=
  h.quotient.continuous_iff.mpr (continuous_fst.congr (fun p ↦ (h.height_eq p).symm))

/-- Height zero characterises the base. -/
theorem height_eq_zero_iff {x : X} : h.height x = 0 ↔ x ∈ cylinderBase q := by
  constructor
  · obtain ⟨⟨t, s⟩, rfl⟩ := h.quotient.surjective x
    rw [h.height_eq]
    intro ht
    exact ⟨s, by rw [show t = 0 from ht]⟩
  · rintro ⟨s, rfl⟩
    exact h.height_eq _

/-- A connected subset at positive height stays in a single
vertical interval when labels are totally disconnected. -/
theorem label_eq_of_isPreconnected [TotallyDisconnectedSpace K] (h : IsMappingCylinder q)
    {S : Set X} (hs : IsPreconnected S) (hp : ∀ x ∈ S, h.height x ≠ 0)
    {a b : I} {s u : K} (ha : q (a, s) ∈ S) (hb : q (b, u) ∈ S) : s = u := by
  let U := {p : I × K | p.1 ≠ 0}
  let g : U → X := fun p ↦ q p.val
  have hr : S ⊆ range g := by
    intro x hx
    obtain ⟨p, rfl⟩ := h.quotient.surjective x
    exact ⟨⟨p, fun he ↦ hp _ hx ((h.height_eq p).trans he)⟩, rfl⟩
  have hi : IsInducing g := h.isOpenEmbedding_positive.isEmbedding.isInducing
  have hc : IsPreconnected (g ⁻¹' S) := hi.isPreconnected_image.mp
    (by rwa [image_preimage_eq_of_subset hr])
  exact (hc.image (fun p ↦ p.val.2) continuous_subtypeVal.snd.continuousOn).subsingleton
    ⟨⟨(a, s), fun he ↦ hp _ ha ((h.height_eq _).trans he)⟩, ha, rfl⟩
    ⟨⟨(b, u), fun he ↦ hp _ hb ((h.height_eq _).trans he)⟩, hb, rfl⟩

end TopologyByExample.IsMappingCylinder
