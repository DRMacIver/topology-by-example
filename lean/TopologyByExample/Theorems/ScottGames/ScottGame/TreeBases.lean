/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.ScottGames.ScottGame.TreeSystem

/-!
# Countable bases for the complete lattice

Each point of positive height omits some ordinal b at every node.
A requirement at sufficiently high rank can therefore be excluded by
omitting b at a single child, even for an entry far down the tree.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

open Set Filter Topology TopologicalSpace

namespace TopologyByExample.ScottGame.Tower

open SequentialScott.Tokens
open Cardinal hiding univ

open Columns

variable {H : CoverFamilies}

theorem dependent (y : Space H) (c : Cell) (a : OmegaOne) (ha : code (c, a) ∈ y.E)
    (j : ℕ) : code (child c j, next a j) ∈ y.E := by
  rw [← rule_code]
  exact y.deps _ ha j

theorem countable_tests (x : Space H) (hx : 0 < x.ht) :
    ∃ R : Set OmegaOne, R.Countable ∧ ∀ z ∉ x.E, ∃ w ∈ R, w ∉ x.E ∧
      ∀ y : Space H, z ∈ y.E → w ∈ y.E := by
  let A := (fun z ↦ (code.symm z).2) '' x.E
  obtain ⟨b, hb⟩ := Luzin.later A ((x.countable hx).image _)
  let L := label '' (Iio b ×ˢ (univ : Set Bool))
  let R := code '' ((univ : Set Cell) ×ˢ insert b L)
  have hc := ((OmegaOne.countable_Iio b).prod (to_countable (univ : Set Bool))).image label
  refine ⟨R, ((to_countable (univ : Set Cell)).prod (hc.insert b)).image code, ?_⟩
  intro z hz
  obtain ⟨⟨c, a⟩, rfl⟩ := code.surjective z
  rcases lt_or_ge (label.symm a).1 b with hl | hl
  · refine ⟨_, mem_image_of_mem code (show (c, a) ∈ (univ : Set Cell) ×ˢ insert b L from
      ⟨trivial, Or.inr ?_⟩), hz, fun _ h ↦ h⟩
    exact ⟨label.symm a, ⟨hl, trivial⟩, label.apply_symm_apply _⟩
  obtain ⟨j, hj⟩ := CoverFamilies.occurs hl
  refine ⟨code (child c j, b), mem_image_of_mem code ⟨trivial, Or.inl rfl⟩, ?_, ?_⟩
  · intro he
    exact lt_irrefl b (hb b ⟨_, he, by simp⟩)
  intro y hy
  rw [← show next a j = b from hj]
  exact dependent y c a hy j

theorem countable_at (x : Space H) : (𝓝 x).IsCountablyGenerated := by
  classical
  rcases x.pos.eq_or_lt with h | h
  · have he : 𝓝 x = ⊤ := by
      refine top_unique (show (⊤ : Filter (Space H)) ≤ 𝓝 x from ?_)
      apply le_nhds_iff.mpr
      intro V hx hv
      exact Filter.mem_top.mpr (eq_univ_of_forall fun y ↦
        (scott_open.mp hv).1 (least h.symm y) hx)
    rw [he]
    infer_instance
  obtain ⟨R, hr, he⟩ := countable_tests x h
  have : Countable R := hr.to_subtype
  let B (i : ℚ × Finset R) := basic (system H) i.1 (i.2.image Subtype.val)
  suffices (𝓝 x).HasBasis (fun i ↦ 0 < (i.1 : ℝ) ∧ x ∈ B i) B from
    this.isCountablyGenerated
  apply hasBasis_iff.mpr
  intro V
  constructor
  · intro hv
    obtain ⟨t, F, ht, hx, hs⟩ := basis isOpen_interior
      (mem_interior_iff_mem_nhds.mpr hv) h
    choose r hr hm hi using fun z : F ↦ he z.val (hx.2 z.val z.property)
    let q (z : F) : R := ⟨r z, hr z⟩
    let G : Finset R := Finset.univ.image q
    refine ⟨(t, G), ⟨ht, hx.1, ?_⟩, fun y hy ↦ interior_subset (hs ⟨hy.1, ?_⟩)⟩
    · intro w hw
      obtain ⟨u, hu, rfl⟩ := Finset.mem_image.mp hw
      obtain ⟨z, _, rfl⟩ := Finset.mem_image.mp hu
      exact hm z
    intro z hz h'
    let j : F := ⟨z, hz⟩
    exact hy.2 _ (Finset.mem_image_of_mem _ (Finset.mem_image_of_mem q
      (Finset.mem_univ j))) (hi j y h')
  rintro ⟨i, ⟨ht, hx⟩, hs⟩
  exact mem_of_superset ((open_basic _ ht.le _).mem_nhds hx) hs

instance (H : CoverFamilies) : FirstCountableTopology (Space H) := ⟨countable_at⟩

end TopologyByExample.ScottGame.Tower
