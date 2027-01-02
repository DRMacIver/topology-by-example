/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.QuasiForward
import Mathlib.Tactic.Linarith

/-!
# Sobriety and countable bases for quasi-metrizable spaces

On an irreducible closed set we choose the next mark inside the reply
while making its directed distance back to the current mark approximately
as large as possible. A convergent strategy then supplies a generic point.

In a T₁ space, a sequence of centres in a compact set whose shrinking
forward balls contain a fixed point can cluster only at that point.
This gives countably many open sets refining all neighbourhoods at the
points of a compact set.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public section

open Topology Set Filter TopologicalSpace

namespace TopologyByExample.QuasiMetrizableSpace

variable {X : Type*} [TopologicalSpace X]

private theorem next_mark (q : CompatibleQuasiMetric X) {A : Set X} (ha : IsIrreducible A)
    {x : X} (hx : x ∈ A) {V : Set X} (hv : V ∈ 𝓝 x) {r : ℝ} (hr : 0 < r) :
    ∃ z ∈ A ∩ interior V, ∀ y ∈ A, min 1 (q.d y x) ≤ q.d z x + 2 * r := by
  let D := (fun y ↦ min 1 (q.d y x)) '' A
  have hd : BddAbove D := ⟨1, by rintro _ ⟨y, _, rfl⟩; exact min_le_left ..⟩
  obtain ⟨_, ⟨w, hw, rfl⟩, hmax⟩ :=
    exists_lt_of_lt_csSup (show D.Nonempty from ha.1.image _) (sub_lt_self (sSup D) hr)
  obtain ⟨z, hz, hzv, hzw⟩ := ha.2 _ _ isOpen_interior isOpen_interior
    ⟨x, hx, mem_interior_iff_mem_nhds.mpr hv⟩
    ⟨w, hw, mem_interior_iff_mem_nhds.mpr ((q.basis w).mem_of_mem hr)⟩
  refine ⟨z, ⟨hz, hzv⟩, fun y hy ↦ ?_⟩
  have hle : min 1 (q.d y x) ≤ sSup D := le_csSup hd (mem_image_of_mem _ hy)
  have hlt : q.d w z < r := interior_subset hzw
  linarith [q.triangle w z x, min_le_right (1 : ℝ) (q.d w x)]

private noncomputable def radius (n : ℕ) : ℝ := 1 / (n + 1 : ℝ)

private theorem radius_pos (n : ℕ) : 0 < radius n := by unfold radius; positivity

private theorem radius_small {ε : ℝ} (he : 0 < ε) : ∀ᶠ n in atTop, radius n < ε :=
  tendsto_one_div_add_atTop_nhds_zero_nat.eventually (gt_mem_nhds he)

private abbrev Move (q : CompatibleQuasiMetric X) (A : Set X) (n : ℕ) :=
  {p : X × Set X // p.1 ∈ A ∧ p.2 ∈ 𝓝 p.1 ∧ p.2 ⊆ {y | q.d p.1 y < radius n}}

/-- A convergent strong Choquet strategy on a quasi-metrizable space
gives each irreducible closed set a unique generic point. -/
theorem sober (h : QuasiMetrizableSpace X) (hc : ConvergentlyStronglyChoquetSpace X) :
    SoberSpace X := by
  have := h.t0
  obtain ⟨q⟩ := h
  obtain ⟨V, hv, hw⟩ := hc
  refine { sober := fun {A} ha hcl ↦ ?_ }
  have step (n : ℕ) (t : Fin n → X × Set X) (p : Move q A n) :
      ∃ w : Move q A (n + 1), w.val.2 ⊆ V n t p.val ∧
        ∀ y ∈ A, min 1 (q.d y p.val.1) ≤ q.d w.val.1 p.val.1 + 2 * radius n := by
    obtain ⟨z, ⟨hz, hzv⟩, hd⟩ := next_mark q ha p.property.1
      (hv n t p.val p.property.2.1).1 (radius_pos n)
    refine ⟨⟨(z, V n t p.val ∩ {y | q.d z y < radius (n + 1)}), hz, ?_,
      inter_subset_right⟩, inter_subset_left, hd⟩
    exact inter_mem (mem_interior_iff_mem_nhds.mp hzv) ((q.basis z).mem_of_mem (radius_pos _))
  choose next hn using step
  obtain ⟨x, hx⟩ := ha.1
  let F (n : ℕ) (t : ∀ i < n, Move q A i) : Move q A n :=
    match n with
    | 0 => ⟨(x, {y | q.d x y < radius 0}), hx, (q.basis x).mem_of_mem (radius_pos 0), Subset.rfl⟩
    | n + 1 => next n (fun i ↦ (t i (i.isLt.trans n.lt_succ_self)).val) (t n n.lt_succ_self)
  let u := Nat.lt_wfRel.wf.fix F
  let p (n : ℕ) := (u n).val
  have hp (n) : (p n).2 ∈ 𝓝 (p n).1 := (u n).property.2.1
  have hs (n : ℕ) : (p (n + 1)).2 ⊆ V n (fun i ↦ p i) (p n) ∧
      ∀ y ∈ A, min 1 (q.d y (p n).1) ≤ q.d (p (n + 1)).1 (p n).1 + 2 * radius n := by
    have he : u (n + 1) = F (n + 1) (fun i _ ↦ u i) := WellFounded.fix_eq _ _ _
    unfold p
    rw [he]
    exact hn n (fun i ↦ p i) (u n)
  obtain ⟨z, hz, hb⟩ := hw p hp fun n ↦ (hs n).1
  have hanti : Antitone fun n ↦ (p n).2 :=
    antitone_nat_of_succ_le fun n ↦ (hs n).1.trans (hv n _ _ (hp n)).2
  have ht : Tendsto (fun n ↦ (p n).1) atTop (𝓝 z) := by
    refine tendsto_def.mpr fun U hu ↦ ?_
    obtain ⟨n, hn⟩ := hb U hu
    exact eventually_atTop.mpr ⟨n, fun i hi ↦ hn (hanti hi (mem_of_mem_nhds (hp i)))⟩
  have hza := hcl.mem_of_tendsto ht (.of_forall fun n ↦ (u n).property.1)
  refine ⟨z, Set.Subset.antisymm (closure_minimal (singleton_subset_iff.mpr hza) hcl)
    (fun y hy ↦ specializes_iff_mem_closure.mp ((q.zero_iff y z).mp ?_))⟩
  by_contra hne
  have hpos := lt_min zero_lt_one (lt_of_le_of_ne (q.nonneg y z) (Ne.symm hne))
  let δ := min 1 (q.d y z) / 6
  have hd : 0 < δ := div_pos hpos (by norm_num)
  obtain ⟨n, hn, hδ⟩ := ((ht.eventually ((q.basis z).mem_of_mem hd)).and (radius_small hd)).exists
  have h₁ : q.d z (p n).1 < δ := hn
  have h₂ (i : ℕ) : q.d (p i).1 z < radius i := (u i).property.2.2 (hz i)
  have h₃ : radius (n + 1) ≤ radius n := by
    apply one_div_le_one_div_of_le (by positivity)
    exact add_le_add_left (Nat.cast_le.mpr n.le_succ) _
  have h₄ := (hs n).2 y hy
  have h₅ := q.triangle (p (n + 1)).1 z (p n).1
  have h₆ := q.triangle y (p n).1 z
  have hd' : 6 * δ = min 1 (q.d y z) := by unfold δ; ring
  rcases le_total 1 (q.d y (p n).1) with hl | hl
  · rw [min_eq_left hl] at h₄
    linarith [h₂ (n + 1), min_le_left (1 : ℝ) (q.d y z)]
  · rw [min_eq_right hl] at h₄
    linarith [h₂ n, h₂ (n + 1), min_le_right (1 : ℝ) (q.d y z)]


private theorem compact_family [T1Space X] (q : CompatibleQuasiMetric X)
    {K : Set X} (hk : IsCompact K) :
    ∃ B : Set (Set X), B.Countable ∧ (∀ U ∈ B, IsOpen U) ∧
      ∀ x ∈ K, ∀ U ∈ 𝓝 x, ∃ W ∈ B, x ∈ W ∧ W ⊆ U := by
  let V (n : ℕ) (x : X) := interior {y | q.d x y < radius n}
  choose F hF hc using fun n ↦ hk.elim_nhds_subcover (V n) fun x _ ↦
    interior_mem_nhds.mpr ((q.basis x).mem_of_mem (radius_pos n))
  refine ⟨⋃ n, V n '' (F n : Set X),
    countable_iUnion fun n ↦ (F n).finite_toSet.countable.image _, ?_, ?_⟩
  · intro U hu
    obtain ⟨_, _, _, rfl⟩ := mem_iUnion.mp hu
    exact isOpen_interior
  intro x hx U hu
  choose y hy hxy using fun n ↦ mem_iUnion₂.mp (hc n hx)
  obtain ⟨z, _, hcl⟩ := hk.exists_mapClusterPt_of_frequently (f := y) (l := atTop)
    (Eventually.of_forall fun n ↦ hF n (y n) (hy n)).frequently
  have small (ε : ℝ) (he : 0 < ε) : ∃ n, q.d z (y n) + radius n < ε := by
    obtain ⟨n, hn, hr⟩ := ((mapClusterPt_iff_frequently.mp hcl _
      ((q.basis z).mem_of_mem (half_pos he))).and_eventually (radius_small (half_pos he))).exists
    change q.d z (y n) < ε / 2 at hn
    exact ⟨n, by linarith⟩
  have hzx : q.d z x = 0 := by
    refine le_antisymm (le_of_forall_pos_lt_add fun ε he ↦ ?_) (q.nonneg z x)
    obtain ⟨n, hn⟩ := small ε he
    have hlt : q.d (y n) x < radius n := interior_subset (hxy n)
    linarith [q.triangle z (y n) x]
  have hxz : x = z := ((q.zero_iff z x).mp hzx).eq
  subst z
  obtain ⟨ε, he, hs⟩ := (q.basis x).mem_iff.mp hu
  obtain ⟨n, hn⟩ := small ε he
  refine ⟨V n (y n), mem_iUnion.mpr ⟨n, mem_image_of_mem _ (hy n)⟩, hxy n, fun w hw ↦ hs ?_⟩
  have hlt : q.d (y n) w < radius n := interior_subset hw
  change q.d x w < ε
  linarith [q.triangle x (y n) w]

/-- A σ-compact T₁ space admitting a compatible quasi-metric has a countable base. -/
theorem secondCountable [SigmaCompactSpace X] [T1Space X] (h : QuasiMetrizableSpace X) :
    SecondCountableTopology X := by
  obtain ⟨q⟩ := h
  choose B hb ho hl using fun n ↦ compact_family q (isCompact_compactCovering X n)
  refine IsTopologicalBasis.secondCountableTopology ?_ (countable_iUnion hb)
  refine isTopologicalBasis_of_isOpen_of_nhds ?_ ?_
  · intro U hu
    obtain ⟨n, hn⟩ := mem_iUnion.mp hu
    exact ho n U hn
  · intro x U hx hu
    obtain ⟨n, hn⟩ := mem_iUnion.mp (show x ∈ ⋃ n, compactCovering X n from
      (iUnion_compactCovering X).symm ▸ mem_univ x)
    obtain ⟨W, hw, hW⟩ := hl n x hn U (hu.mem_nhds hx)
    exact ⟨W, mem_iUnion.mpr ⟨n, hw⟩, hW⟩

end TopologyByExample.QuasiMetrizableSpace
