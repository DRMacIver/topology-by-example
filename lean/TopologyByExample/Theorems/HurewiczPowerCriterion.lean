/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.HurewiczPowers
import all TopologyByExample.Theorems.CoverGames

/-!
# A criterion for the Hurewicz property in every finite power

Use ω-Menger selection on a decreasing sequence of ω-covers, group the union and
pass to blocks sufficiently far out. Covering uniform boxes then gives Hurewicz
selection on the power.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public section

open Set Filter

namespace TopologyByExample.SelectionPrinciples

open CoverGames

variable {X : Type*} [TopologicalSpace X]

/-- Finite selections from decreasing ω-covers, eventually catching each finite set. -/
theorem OmegaChooseGroupable.select_antitone (hg : OmegaChooseGroupable X)
    (hm : Wins .omega .fin .sequence X) (W : ℕ → Set (Set X)) (hw : ∀ n, W n ∈ omegaCovers X)
    (hmono : Antitone W) : ∃ B : ℕ → Finset (Set X), (∀ n, (B n : Set (Set X)) ⊆ W n) ∧
      ∀ s : Finset X, ∀ᶠ n in atTop, ∃ A ∈ B n, (s : Set X) ⊆ A := by
  classical
  have hleg (n : ℕ) : Legal .omega (W n) := by
    refine ⟨(hw n).1.nonempty, (hw n).1.isOpen, fun _ ↦ (hw n).1.not_univ, ?_⟩
    intro s hs
    change s.Finite at hs
    simpa only [Finite.coe_toFinset] using (hw n).2.finite_subset hs.toFinset
  obtain ⟨F, _, hF⟩ := hm.out
  obtain ⟨hf, hc⟩ := hF W hleg
  have hr : (⋃ n, F W n) ∈ omegaCovers X := by
    have hs : (⋃ n, F W n) ⊆ W 0 :=
      iUnion_subset fun n ↦ (hf n).1.trans (hmono (Nat.zero_le n))
    exact mem_omegaCovers_of_forall_finset_subset
      (fun A ha ↦ (hw 0).1.isOpen _ (hs ha)) (fun h ↦ (hw 0).1.not_univ (hs h))
      fun s ↦ hc s s.finite_toSet
  obtain ⟨V, hv, -, B, hb, hd, he, hcov⟩ := hg _ hr
  have hlate (n : ℕ) : ∃ k ≥ n, B k ⊆ W n := by
    let D := ⋃ i ∈ Iio n, F W i
    have hD : D.Finite := (finite_Iio n).biUnion fun i _ ↦ (hf i).2
    have havoid : ∀ᶠ k in atTop, ∀ A ∈ D, A ∉ B k := by
      refine (eventually_all_finite hD).mpr fun A _ ↦ ?_
      by_cases h : ∃ j, A ∈ B j
      · obtain ⟨j, hj⟩ := h
        filter_upwards [eventually_gt_atTop j] with k hk
        exact fun ha ↦ disjoint_left.mp (hd hk.ne) hj ha
      exact Eventually.of_forall fun k hk ↦ h ⟨k, hk⟩
    obtain ⟨k, hk, ha⟩ := ((eventually_ge_atTop n).and havoid).exists
    refine ⟨k, hk, fun A hA ↦ ?_⟩
    obtain ⟨i, hi⟩ := mem_iUnion.mp (hv (he ▸ mem_iUnion.mpr ⟨k, hA⟩))
    have hn : n ≤ i := not_lt.mp fun hlt ↦ ha A (mem_iUnion₂.mpr ⟨i, hlt, hi⟩) hA
    exact hmono hn ((hf i).1 hi)
  choose k hk hs using hlate
  refine ⟨fun n ↦ (hb (k n)).1.toFinset, fun n ↦ ?_, fun s ↦ ?_⟩
  · simpa only [Finite.coe_toFinset] using hs n
  obtain ⟨N, hN⟩ := eventually_atTop.mp (hcov s)
  filter_upwards [eventually_ge_atTop N] with n hn
  obtain ⟨A, ha, hA⟩ := hN (k n) (hn.trans (hk n))
  exact ⟨A, (hb (k n)).1.mem_toFinset.mpr ha, hA⟩

/-- Groupable ω-subcovers together with ω-Menger selection imply the Hurewicz property
in every finite power. -/
theorem OmegaChooseGroupable.omegaHurewicz (hg : OmegaChooseGroupable X)
    (hm : Wins .omega .fin .sequence X) : OmegaHurewicz X := by
  classical
  intro k U hu hn
  let W (n : ℕ) := {A : Set X | IsOpen A ∧ ∀ m ≤ n, ∃ F : Finset (Set (Fin k → X)),
    (F : Set (Set (Fin k → X))) ⊆ U m ∧
      univ.pi (fun _ : Fin k ↦ A) ⊆ ⋃₀ (F : Set (Set (Fin k → X)))}
  have hw (n : ℕ) : W n ∈ omegaCovers X := by
    refine mem_omegaCovers_of_forall_finset_subset (fun _ h ↦ h.1) ?_ fun s ↦ ?_
    · intro h
      obtain ⟨F, hf, hs⟩ := h.2 n le_rfl
      rw [pi_univ] at hs
      exact hn n F hf (univ_subset_iff.mp hs)
    have hfin : (univ.pi fun _ : Fin k ↦ (s : Set X)).Finite :=
      Set.Finite.pi fun _ ↦ s.finite_toSet
    have hcov (m : ℕ) : ∃ F : Finset (Set (Fin k → X)),
        (F : Set (Set (Fin k → X))) ⊆ U m ∧
        univ.pi (fun _ : Fin k ↦ (s : Set X)) ⊆ ⋃₀ (F : Set (Set (Fin k → X))) := by
      obtain ⟨F, hf⟩ := hfin.isCompact.elim_finite_subcover (fun i : U m ↦ i.val)
        (fun i ↦ (hu m).isOpen _ i.property) fun x _ ↦ by
          obtain ⟨A, ha, hx⟩ := (hu m).covers x
          exact mem_iUnion.mpr ⟨⟨A, ha⟩, hx⟩
      refine ⟨F.image Subtype.val, ?_, fun x hx ↦ ?_⟩
      · intro A ha
        obtain ⟨i, -, rfl⟩ := Finset.mem_image.mp ha
        exact i.property
      obtain ⟨i, hi, hxi⟩ := mem_iUnion₂.mp (hf hx)
      exact ⟨_, Finset.mem_image_of_mem _ hi, hxi⟩
    choose F hf hs using hcov
    let V (m : ℕ) := ⋃₀ (F m : Set (Set (Fin k → X)))
    have ho (m : ℕ) : IsOpen (V m) := isOpen_sUnion fun _ ha ↦ (hu m).isOpen _ (hf m ha)
    obtain ⟨A, ha, hA, hp⟩ := exists_open_uniform_power s
      (show IsOpen (⋂ m ∈ Finset.range (n + 1), V m) from isOpen_biInter_finset fun m _ ↦ ho m)
      (subset_iInter₂ fun m _ ↦ hs m)
    refine ⟨A, ⟨ha, fun m hmn ↦ ⟨F m, hf m, ?_⟩⟩, hA⟩
    exact hp.trans (biInter_subset_of_mem (Finset.mem_range.mpr (Nat.lt_succ_of_le hmn)))
  have hmono : Antitone W := fun _ _ h _ ha ↦ ⟨ha.1, fun m hm ↦ ha.2 m (hm.trans h)⟩
  obtain ⟨B, hb, hc⟩ := hg.select_antitone hm W hw hmono
  choose! F hf hs using fun n A (ha : A ∈ B n) ↦ (hb n ha).2 n le_rfl
  let G (n : ℕ) := (B n).biUnion (F n)
  have hg' (n : ℕ) : (G n : Set (Set (Fin k → X))) ⊆ U n := by
    intro V hv
    obtain ⟨A, ha, hA⟩ := Finset.mem_biUnion.mp hv
    exact hf n A ha hA
  refine ⟨G, hg', gammaCovers_of_eventual_finite_selections hu hn G hg' fun x ↦ ?_⟩
  filter_upwards [hc (finite_range x).toFinset] with n ⟨A, ha, hA⟩
  rw [Finite.coe_toFinset] at hA
  obtain ⟨V, hv, hx⟩ := hs n A ha (a := x) fun i _ ↦ hA (mem_range_self i)
  exact ⟨V, Finset.mem_biUnion.mpr ⟨A, ha, hv⟩, hx⟩

/-- The Hurewicz property of every finite power is equivalent to ω-Menger selection
and groupable ω-subcovers together. -/
theorem omegaHurewicz_iff :
    OmegaHurewicz X ↔ Wins .omega .fin .sequence X ∧ OmegaChooseGroupable X :=
  ⟨fun h ↦ ⟨h.omegaMenger, .of_hurewicz_powers h.omegaMenger.countable h⟩,
    fun ⟨hm, hg⟩ ↦ hg.omegaHurewicz hm⟩

end TopologyByExample.SelectionPrinciples
