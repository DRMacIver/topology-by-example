/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.LeftExtraStages
public import TopologyByExample.Spaces.SorgenfreyLine

/-!
# D-spaces among continuous images of the Sorgenfrey line

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

open Set Topology TopologicalSpace Function Filter

namespace TopologyByExample

namespace VanDouwenDSpace

/-- Every T₁ continuous image of the Sorgenfrey line is a D-space. -/
theorem sorgenfrey_image {X : Type*} [TopologicalSpace X] [T1Space X]
    {p : SorgenfreyLine → X} (hc : Continuous p) (hp : Surjective p) :
    VanDouwenDSpace X := by
  intro N hn
  let f (t : ℝ) := p (SorgenfreyLine.toReal.symm t)
  have right (t : ℝ) {U : Set X} (hu : IsOpen U) (ht : f t ∈ U) :
      ∃ b > t, MapsTo f (Ico t b) U := by
    obtain ⟨b, hb, he⟩ := SorgenfreyLine.isOpen_iff.mp (hu.preimage hc)
      (SorgenfreyLine.toReal.symm t) ht
    exact ⟨SorgenfreyLine.toReal b, hb, fun _ h ↦ he h⟩
  let A (b : ℝ) := {t ∈ Ioo (b - 1) b | MapsTo f (Ico t b) (N (f t))}
  obtain ⟨r, hr⟩ := exists_surjective_nat ℚ
  refine finite_stages (fun x ↦ (hn x).2) (fun n ↦ f '' A (r n)) ?_ ?_
  · intro x
    obtain ⟨y, rfl⟩ := hp x
    let t := SorgenfreyLine.toReal y
    obtain ⟨b, hb, he⟩ := right t (hn (f t)).2 (hn (f t)).1
    obtain ⟨q, hq, hq'⟩ := exists_rat_btwn (lt_min hb (lt_add_one t))
    obtain ⟨n, rfl⟩ := hr q
    refine ⟨n, t, ⟨⟨sub_lt_iff_lt_add.mpr (lt_min_iff.mp hq').2, hq⟩,
      he.mono_left (Ico_subset_Ico_right (lt_min_iff.mp hq').1.le)⟩, ?_⟩
    simp [f, t]
  intro n U hu
  let B := {t ∈ A (r n) | f t ∉ U}
  by_cases he : B.Nonempty
  · let c := sInf B
    have hl : BddBelow B := ⟨(r n : ℝ) - 1, fun _ h ↦ h.1.1.1.le⟩
    have hne : f c ∉ U := by
      intro h
      obtain ⟨b, hb, hs⟩ := right c hu h
      obtain ⟨t, ht, ht'⟩ := exists_lt_of_csInf_lt he hb
      exact ht.2 (hs ⟨csInf_le hl ht, ht'⟩)
    obtain ⟨b, hb, hs⟩ := right c (hn (f c)).2 (hn (f c)).1
    obtain ⟨t, ht, ht'⟩ := exists_lt_of_csInf_lt he hb
    refine ⟨{f c, f t}, (finite_singleton _).insert _, disjoint_left.mpr ?_, ?_⟩
    · rintro _ (rfl | h)
      · exact hne
      rw [mem_singleton_iff.mp h]
      exact ht.2
    rintro _ ⟨s, hsa, rfl⟩
    by_cases hm : f s ∈ U
    · exact Or.inl hm
    right
    rcases lt_or_ge s t with h | h
    · exact mem_iUnion₂.mpr ⟨f c, mem_insert _ _,
        hs ⟨csInf_le hl (show s ∈ B from ⟨hsa, hm⟩), h.trans ht'⟩⟩
    exact mem_iUnion₂.mpr ⟨f t, by simp, ht.1.2 ⟨h, hsa.1.2⟩⟩
  refine ⟨∅, finite_empty, empty_disjoint _, ?_⟩
  rintro _ ⟨s, hs, rfl⟩
  exact Or.inl (by_contra fun h ↦ he ⟨s, hs, h⟩)

end VanDouwenDSpace

end TopologyByExample
