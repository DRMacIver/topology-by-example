/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.IntervalFan
public import TopologyByExample.Theorems.CpFanAlpha
import all TopologyByExample.Spaces.IntervalFan
import all TopologyByExample.Theorems.CoverGames

/-!
# The interval fan detects finiteness of its base

Distinct intervals support a sequential fan at the common apex. For
finite bases one can shrink the height neighbourhood simultaneously in
all intervals, even when the base is not discrete.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public section

open Set Topology TopologicalSpace Function Filter
open scoped unitInterval

namespace TopologyByExample.IntervalFan

variable {X : Type*} [TopologicalSpace X]

/-- A finite set of labels gives a countable neighbourhood base everywhere. -/
theorem first_of_finite [Finite X] : FirstCountableTopology (IntervalFan X) := by
  classical
  constructor
  intro z
  let t := height z
  have ha : t = 1 ↔ z = apex := by
    cases z with
    | apex => exact iff_of_true rfl rfl
    | point x u hu => exact iff_of_false hu (by simp)
  obtain ⟨V, hv, hb⟩ := (nhds_basis_opens t).exists_antitone_subbasis
  let W (i : ℕ × Set X) := assemble (z = apex) fun x ↦ {r | x ∈ i.2 ∧ r ∈ V i.1}
  refine HasBasis.isCountablyGenerated (p := fun i ↦ IsOpen (W i) ∧ z ∈ W i)
    (s := W) ⟨fun U ↦ ⟨?_, ?_⟩⟩
  · intro hu
    obtain ⟨A, hs, ho, hz⟩ := mem_nhds_iff.mp hu
    let F := {x | edge x t ∈ A}
    have he : ∀ᶠ r in 𝓝 t, ∀ x ∈ F, edge x r ∈ A :=
      (Set.toFinite F).eventually_all.mpr fun x hx ↦
        (continuous_edge x).continuousAt.preimage_mem_nhds (ho.mem_nhds hx)
    have endpt (b : I) : ∀ᶠ r in 𝓝 t, r = b → t = b := by
      by_cases h : t = b
      · exact Eventually.of_forall fun _ _ ↦ h
      exact ((isClosed_singleton (x := b)).isOpen_compl.eventually_mem h).mono
        fun _ hn hh ↦ (hn hh).elim
    obtain ⟨n, hn⟩ := hb.mem_iff.mp (he.and ((endpt 0).and (endpt 1)))
    refine ⟨(n, F), ⟨?_, ?_⟩, ?_⟩
    · refine assemble_open (U := if t = 0 then vertex ⁻¹' A else ∅)
        (by split <;> simp [ho.preimage continuous_vertex])
        (fun x ↦ ?_) (fun x ↦ ?_) (fun x ↦ ?_)
      · by_cases h : x ∈ F <;> simp [h, (hv n).2]
      · by_cases h : t = 0
        · have hm := (hv n).1
          simpa [h, F] using (show (edge x t ∈ A ∧ t ∈ V n) ↔ vertex x ∈ A by
            simpa [h] using (and_iff_left (a := vertex x ∈ A) hm))
        simp [h, show 0 ∉ V n from fun hh ↦ h ((hn hh).2.1 rfl)]
      · change x ∈ F ∧ 1 ∈ V n ↔ z = apex
        refine ⟨fun h ↦ ha.mp ((hn h.2).2.2 rfl), fun h ↦ ?_⟩
        have ht := ha.mpr h
        exact ⟨by simpa [F, ht, h] using hz, ht ▸ (hv n).1⟩
    · cases z with
      | apex => exact rfl
      | point x r hr =>
        exact ⟨show edge x r ∈ A by simpa [edge, hr] using hz, (hv n).1⟩
    rintro (_ | ⟨x, r, hr⟩) hw
    · exact hs ((show z = apex from hw) ▸ hz)
    change x ∈ F ∧ r ∈ V n at hw
    exact hs (by simpa [edge, hr] using (hn hw.2).1 x hw.1)
  rintro ⟨i, ⟨ho, hz⟩, hs⟩
  exact mem_of_superset (ho.mem_nhds hz) hs

private theorem array [Infinite X] :
    ∃ p : ℕ → ℕ → IntervalFan X, (∀ i j m n, p i m = p j n → i = j ∧ m = n) ∧
      (∀ i, Tendsto (p i) atTop (𝓝 apex)) ∧
      ∀ B : ℕ → Set (IntervalFan X), (∀ n, B n ⊆ range (p n)) → (∀ n, (B n).Finite) →
        apex ∉ closure (⋃ n, B n) := by
  let f := Infinite.natEmbedding X
  obtain ⟨t, hi, hm, ht⟩ := exists_seq_strictMono_tendsto' (show (0 : I) < 1 from zero_lt_one)
  let p (i n : ℕ) := edge (f i) (t n)
  have label {x r i n} (he : edge x r = p i n) : x = f i := by
    by_cases h : r = 1
    · simp [edge, h, p, (hm n).2.ne] at he
    exact (point.inj (by simpa [edge, p, h, (hm n).2.ne] using he :
      point x r h = point (f i) (t n) (hm n).2.ne)).1
  refine ⟨p, fun i j m n h ↦ ⟨f.injective (label h), hi.injective ?_⟩, ?_, ?_⟩
  · simpa only [p, height_edge] using congrArg height h
  · intro i
    rw [← edge_one (f i)]
    exact ((continuous_edge (f i)).tendsto 1).comp ht
  intro B hs hf
  have hc : IsClosed (⋃ n, B n) := by
    refine closed_iff.mpr ⟨?_, fun x ↦ ?_⟩
    · suffices vertex ⁻¹' (⋃ n, B n) = ∅ from this ▸ isClosed_empty
      refine eq_empty_of_forall_notMem fun x hx ↦ ?_
      obtain ⟨n, hn⟩ := mem_iUnion.mp hx
      obtain ⟨m, he⟩ := hs n hn
      exact (hm m).1.ne' ((height_edge (f n) (t m)).symm.trans (congrArg height he))
    have hin : Injective (edge x) := fun _ _ he ↦ by
      simpa only [height_edge] using congrArg height he
    refine Set.Finite.isClosed ((((finite_singleton x).preimage f.injective.injOn).biUnion
      (t := B) fun n _ ↦ hf n).preimage hin.injOn |>.subset ?_)
    intro r hr
    obtain ⟨n, hn⟩ := mem_iUnion.mp hr
    obtain ⟨m, he⟩ := hs n hn
    exact mem_iUnion₂.mpr ⟨n, (label he.symm).symm, hn⟩
  rw [hc.closure_eq]
  intro h
  obtain ⟨n, hn⟩ := mem_iUnion.mp h
  obtain ⟨m, he⟩ := hs n hn
  exact (hm m).2.ne ((height_edge (f n) (t m)).symm.trans (congrArg height he))

/-- In a fan with α₄ only finitely many intervals can meet at the apex. -/
theorem finite_of_four (h : Alpha.Space .four (IntervalFan X)) : Finite X := by
  by_contra! hn
  obtain ⟨p, hi, ht, hc⟩ := array (X := X)
  refine Alpha.not_four_of_fan apex p hi ht (fun d ↦ ?_) h
  let B (n) : Set (IntervalFan X) := {p n (d n)}
  exact ⟨_, isClosed_closure.isOpen_compl.mem_nhds
    (hc B (fun n ↦ singleton_subset_iff.mpr (mem_range_self _)) (fun _ ↦ finite_singleton _)),
    fun n h ↦ h (subset_closure (mem_iUnion.mpr ⟨n, rfl⟩))⟩

/-- Countable fan tightness also forces a finite base. -/
theorem finite_of_fan (h : FanTightness .fin (IntervalFan X)) : Finite X := by
  by_contra! hn
  obtain ⟨p, -, ht, hc⟩ := array (X := X)
  obtain ⟨B, hs, hf, ha⟩ := h.out apex (fun n ↦ range (p n)) fun n ↦
    mem_closure_of_tendsto (ht n) (Eventually.of_forall fun _ ↦ mem_range_self _)
  exact hc B hs hf ha

end TopologyByExample.IntervalFan
