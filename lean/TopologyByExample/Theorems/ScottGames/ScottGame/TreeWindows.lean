/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.ScottGames.ScottGame.TreeFinite

/-!
# Coding a nonempty patch open set

Inside any nonempty patch open there is a point at a rational
height with room to spare. Its positive requirements can be closed
under dependencies, and its negative ones coded in a countable set.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

open Set Filter Topology TopologicalSpace

namespace TopologyByExample.ScottGame.Tower

open SequentialScott.Tokens
open Cardinal hiding univ

open Columns

variable {H : CoverFamilies} {V : Set (K H)}

private theorem window (ho : IsOpen V) (hn : V.Nonempty) :
    ∃ s t : ℚ, 0 < (s : ℝ) ∧ s < t ∧ (t : ℝ) ≤ 1 ∧
      ∃ E, ClosedUnder E ∧ Fits H t E ∧ ∃ F : Finset OmegaOne,
        ∀ z : K H, z.val.ht = (s : ℝ) → (∀ a ∈ F, a ∈ E ↔ a ∈ z.val.E) → z ∈ V := by
  classical
  obtain ⟨x, hx⟩ := hn
  obtain ⟨U, hu, rfl⟩ := (embedding H).isInducing.isOpen_iff.mp ho
  let D : Set OmegaOne := if x.val.ht = 0 then ∅ else x.val.E
  let ray (r : ℝ) : Option OmegaOne → ℝ
    | none => r
    | some i => if i ∈ D then r else 0
  have hc : Continuous ray := by
    apply continuous_pi
    rintro (_ | i)
    · exact continuous_id
    by_cases h : i ∈ D
    · simp only [ray, ite_eq_left h]; exact continuous_id
    simp only [ray, ite_eq_right h]; exact continuous_const
  have eq : ray x.val.ht = vector x := by
    ext i
    cases i with
    | none => rfl
    | some i => by_cases h : x.val.ht = 0 <;> simp [ray, vector, D, h]
  obtain ⟨a, b, ⟨ha, hb⟩, hsub⟩ := mem_nhds_iff_exists_Ioo_subset.mp
    ((hu.preimage hc).mem_nhds (show x.val.ht ∈ ray ⁻¹' U from
      (show ray x.val.ht ∈ U from eq.symm ▸ (show vector x ∈ U from hx))))
  have hd : ClosedUnder D := by
    by_cases h : x.val.ht = 0
    · simp [D, h, ClosedUnder]
    simpa [D, h] using (show ClosedUnder x.val.E from x.val.deps)
  have he : ∃ s t : ℚ, 0 < (s : ℝ) ∧ s < t ∧ (t : ℝ) ≤ 1 ∧
      (s : ℝ) ∈ Ioo a b ∧ Fits H t D := by
    rcases x.val.pos.eq_or_lt with h | h
    · obtain ⟨s, hl, ht⟩ := exists_rat_btwn (lt_min (h ▸ hb : 0 < b) zero_lt_one)
      obtain ⟨hs, hs'⟩ := lt_min_iff.mp ht
      exact ⟨s, 1, hl, by exact_mod_cast hs', by simp, ⟨ha.trans (h ▸ hl), hs⟩,
        (Fits.one H 1 ⊥).restrict le_rfl (by simp [D, h.symm])⟩
    obtain ⟨s, hl, ht⟩ := exists_rat_btwn (max_lt ha h)
    obtain ⟨ha', hp⟩ := max_lt_iff.mp hl
    obtain ⟨t, he, ht'⟩ := exists_rat_btwn ht
    refine ⟨s, t, hp, by exact_mod_cast he, ht'.le.trans x.val.bound, ⟨ha', ht.trans hb⟩, ?_⟩
    rw [show D = x.val.E from ite_eq_right h.ne']
    exact x.val.fit t (hp.trans he) ht'
  obtain ⟨s, t, hp, hst, ht, hi, hf⟩ := he
  have hm := hu.mem_nhds (show ray s ∈ U from hsub hi)
  rw [nhds_pi, Filter.mem_pi'] at hm
  obtain ⟨I, G, hg, hs⟩ := hm
  let F := I.image (fun i ↦ i.getD ⊥)
  refine ⟨s, t, hp, hst, ht, D, hd, hf, F, fun z hz he ↦ hs ?_⟩
  apply Set.mem_pi.mpr
  intro i h
  have heq : vector z i = ray s i := by
    cases i with
    | none => exact hz
    | some j =>
      have hj : j ∈ F := Finset.mem_image.mpr ⟨_, h, rfl⟩
      simp [ray, vector, hz, he j hj]
  rw [heq]
  exact mem_of_mem_nhds (hg _)

/-- A rational height, a higher threshold, and the forbidden patterns. -/
abbrev Description := ℚ × ℚ × Finset Test

/-- The allowed supports of a given description which imply membership
in the patch open set at the lower height. -/
def Represents (V : Set (K H)) (p : Description) (E : Set OmegaOne) :=
  0 < (p.1 : ℝ) ∧ p.1 < p.2.1 ∧ (p.2.1 : ℝ) ≤ 1 ∧ ClosedUnder E ∧ Fits H p.2.1 E ∧
    Disjoint E (forbidden p.2.2) ∧ ∀ z : K H, z.val.ht = (p.1 : ℝ) →
      E ⊆ z.val.E → Disjoint z.val.E (forbidden p.2.2) → z ∈ V

theorem represent (ho : IsOpen V) (hn : V.Nonempty) : ∃ p E, Represents V p E := by
  obtain ⟨s, t, hp, hst, ht, E, hc, hf, F, hs⟩ := window ho hn
  obtain ⟨G, hg, hge, hgc, hgf⟩ := finite_closure (F.finite_toSet.inter_of_left E)
    inter_subset_right hc
  obtain ⟨R, hr, hgr⟩ := separate_many hgf (F.finite_toSet.sdiff (t := E))
    (disjoint_left.mpr fun _ h h' ↦ h'.2 (hge h))
  refine ⟨(s, t, R), G, hp, hst, ht, hgc, hf.restrict le_rfl hge, hgr, ?_⟩
  intro z hz he hd
  refine hs z hz fun i hi ↦ ⟨fun h ↦ he (hg ⟨hi, h⟩),
    fun h ↦ by_contra fun h' ↦ disjoint_left.mp hd h (hr ⟨hi, h'⟩)⟩

end TopologyByExample.ScottGame.Tower
