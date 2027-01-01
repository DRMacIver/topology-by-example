/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.AlphaLabels.Assignment
import all TopologyByExample.Theorems.AlphaProfile
import all TopologyByExample.Theorems.AlphaReflection
import all TopologyByExample.Theorems.AlphaProperties

/-!
# Laws for three nested selection profiles

The bottom profile can differ from the moving one only in its
first three entries. The isolated labels beyond the first row
therefore need a system with full third and fourth ideals.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

@[expose] public section

open Set Function Topology OnePoint

namespace TopologyByExample.Alpha

/-- The three profiles, in order from the strongest tests on
proper images to the ordinary properties of the original space. -/
structure ProfileConditions (P M Q : Kind → Prop) : Prop where
  /-- The proper image profile. -/
  proper : FinalSegment P
  /-- The profile on moving limits. -/
  moving : FinalSegment M
  /-- The ordinary profile. -/
  ordinary : FinalSegment Q
  /-- Proper image tests include moving tests. -/
  first : ∀ k, P k → M k
  /-- Moving tests include ordinary ones. -/
  second : ∀ k, M k → Q k
  /-- For the last two properties moving tests already suffice. -/
  last : ∀ k, k = .three ∨ k = .four → M k → P k

namespace Labels.Base

open RowSpectrum Timing

theorem rules {P M Q : Kind → Prop} (hp : ProfileConditions P M Q) :
    ∃ W, Laws W ∧ ∀ k, (univ ∈ W k ↔ P k) ∧
      ((∀ (t : Base) (F : Set Base), t ∈ F → Converges t F → assign ⁻¹' F ∈ W k) ↔ M k) ∧
      ((∀ t, assign ⁻¹' {t} ∈ W k) ↔ Q k) := by
  let R (k : Kind) := P k ∨ Kind.three.index ≤ k.index
  have hr : FinalSegment R := fun k l hl h ↦
    h.imp (hp.proper k l hl) (fun h ↦ h.trans hl)
  obtain ⟨A, ha, hq⟩ := exists_laws hp.ordinary
  obtain ⟨B, hb, hm⟩ := exists_laws hp.moving
  obtain ⟨C, hc, hi, he⟩ := protect (law_fubini law_fin) hr (.inr le_rfl)
  let W := product (parts A B C)
  have test (F : Set Base) (k) : assign ⁻¹' F ∈ W k ↔
      (∞ ∈ F → univ ∈ A k) ∧ entry 0 ⁻¹' F ∈ B k ∧ remaining ⁻¹' F ∈ C k := parts_iff ha F k
  refine ⟨W, part_laws ha hb hc, fun k ↦ ⟨⟨?_, ?_⟩, ⟨?_, ?_⟩, ⟨?_, ?_⟩⟩⟩
  · intro h
    obtain ⟨_, hB, hC⟩ := (test univ k).mp h
    rcases (he k).mp hC with hP | hl
    · exact hP
    apply hp.last k _ ((hm k).mp hB)
    cases k <;> simp only [Kind.index] at hl <;> first | exact .inl rfl | exact .inr rfl | omega
  · intro hP
    have hM := hp.first k hP
    exact (test univ k).mpr ⟨fun _ ↦ (hq k).mpr (hp.second k hM),
      (hm k).mpr hM, (he k).mpr (.inl hP)⟩
  · intro h
    let F := {row 0 ∞} ∪ range (entry 0)
    have hf : Converges (row 0 ∞) F := Converges.union
      (fun _ _ ↦ (finite_singleton _).sdiff) (converges_range_of_tendsto (tends 0))
    have hw := ((test F k).mp (h _ F (.inl rfl) hf)).2.1
    have he : univ ⊆ entry 0 ⁻¹' F := fun j _ ↦ .inr (mem_range_self j)
    exact (hm k).mp ((hb.ideal k).lower he hw)
  · intro hM t F _ hf
    exact (test F k).mpr ⟨fun _ ↦ (hq k).mpr (hp.second k hM),
      (hb.ideal k).lower (subset_univ _) ((hm k).mpr hM), hi k (small hf)⟩
  · exact fun h ↦ (hq k).mp (((test {∞} k).mp (h ∞)).1 rfl)
  exact fun hQ t ↦ (test {t} k).mpr ⟨fun _ ↦ (hq k).mpr hQ,
    (hb.ideal k).finite ((finite_singleton _).preimage (entry_injective 0).injOn),
    hi k (small (a := t) fun _ _ ↦ (finite_singleton t).sdiff)⟩

end Labels.Base

end TopologyByExample.Alpha
