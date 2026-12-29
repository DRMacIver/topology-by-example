/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.FixedPointFaceApprox
public import TopologyByExample.Theorems.FixedPointAvoidance
import TopologyByExample.Theorems.FixedPointShear
import Mathlib.Topology.UrysohnsLemma
import Mathlib.Topology.Homeomorph.Lemmas
import Mathlib.Tactic.Linarith

/-!
# Avoiding a continuous map on a compact subset of a hyperplane

Choose a small change of the normal coordinate such that possible coincidences
lie over finitely many coordinate hyperplanes in the base. Use the result in
lower dimension to avoid the tangential coordinates on this smaller set.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

public noncomputable section

open Set Metric

namespace TopologyByExample.FixedPointIndex

private theorem cut_off {E : Type*} [MetricSpace E] {C W : Set E}
    (hC : IsCompact C) (hW : IsOpen W) (hs : C ⊆ W)
    {f : E → ℝ} (hf : Continuous f) {δ : ℝ} (hδ : 0 < δ) (hb : ∀ x ∈ C, |f x| < δ) :
    ∃ v : E → ℝ, Continuous v ∧ (∀ x ∉ W, v x = 0) ∧ (∀ x, |v x| < δ) ∧ EqOn v f C := by
  let V := W ∩ {x | |f x| < δ}
  have hV : IsOpen V := hW.inter (isOpen_lt hf.abs continuous_const)
  have hsub : C ⊆ V := fun x hx ↦ ⟨hs hx, hb x hx⟩
  obtain ⟨β, h₀, h₁, hr⟩ := exists_continuous_zero_one_of_isClosed hV.isClosed_compl
    hC.isClosed (Set.disjoint_left.mpr fun _ hx hx' ↦ hx (hsub hx'))
  have hz (x) (hx : x ∉ V) : β x * f x = 0 := by
    rw [show β x = 0 from h₀ hx, zero_mul]
  refine ⟨fun x ↦ β x * f x, β.continuous.mul hf,
    fun x hx ↦ hz x (fun h ↦ hx h.1), fun x ↦ ?_, fun x hx ↦ ?_⟩
  · change |β x * f x| < δ
    by_cases hx : x ∈ V
    · rw [abs_mul, abs_of_nonneg (hr x).1]
      exact (mul_le_of_le_one_left (abs_nonneg _) (hr x).2).trans_lt hx.2
    · rw [hz x hx, abs_zero]
      exact hδ
  · change β x * f x = f x
    rw [show β x = 1 from h₁ hx, one_mul]

variable {ι : Type*} [Fintype ι]

private theorem avoid_product (c : ℝ) {C : Set (ι → ℝ)} (hC : IsCompact C)
    (ih : ∀ A : Set (ι → ℝ), IsCompact A → OnFaces A → IsotopyAvoidable A) :
    IsotopyAvoidable ({c} ×ˢ C) := by
  intro U hU hs f hf ε hε
  obtain ⟨V, W, hV, hW, hc, hCW, hsub⟩ :=
    generalized_tube_lemma isCompact_singleton hC hU hs
  obtain ⟨r, hr, hrV⟩ := Metric.isOpen_iff.mp hV c (hc rfl)
  let a (z : ι → ℝ) := (f (c, z)).1 - c
  let b (z : ι → ℝ) := (f (c, z)).2
  have ha : Continuous a := (hf.comp (continuous_const.prodMk continuous_id)).fst.sub
    continuous_const
  have hb : Continuous b := (hf.comp (continuous_const.prodMk continuous_id)).snd
  have hδ := lt_min (half_pos hr) hε
  obtain ⟨p, hp, hnear, hpF⟩ := approximate_onFaces hC ha hδ
  obtain ⟨v, hv, hvW, hvb, hve⟩ := cut_off hC hW hCW (ha.sub hp) hδ hnear
  obtain ⟨k, hk, hkd, hkm⟩ := ih (C ∩ {z | p z = 0})
    (hC.inter_right (isClosed_eq hp continuous_const)) (hpF.mono inter_subset_right)
    hW (inter_subset_left.trans hCW) hb hε
  obtain ⟨H, hH, hfix, hd⟩ := shear_isotopy c hr hv hvW hvb k hk hkd
  refine ⟨H, fun t x hx ↦ hfix t x (fun hx' ↦ hx (hsub ⟨hrV hx'.1, hx'.2⟩)), hd, ?_⟩
  rintro ⟨u, z⟩ ⟨hu, hz⟩ he
  have hu' : u = c := hu
  subst u
  rw [hH z] at he
  have he₁ : c + v z = (f (c, z)).1 := congrArg Prod.fst he
  have hpz : p z = 0 := by
    have hvz : v z = (f (c, z)).1 - c - p z := hve hz
    linarith only [hvz, he₁]
  exact hkm z ⟨hz, hpz⟩ (congrArg Prod.snd he)

private theorem avoid_plane (i : ι) (c : ℝ) {K : Set (ι → ℝ)}
    (hK : IsCompact K) (hk : ∀ x ∈ K, x i = c)
    [DecidableEq ι]
    (ih : ∀ A : Set ({j // j ≠ i} → ℝ), IsCompact A → OnFaces A → IsotopyAvoidable A) :
    IsotopyAvoidable K := by
  intro U hU hKU f hf ε hε
  let e := Homeomorph.funSplitAt ℝ i
  let C := (Prod.snd ∘ e) '' K
  have hC : IsCompact C := hK.image (continuous_snd.comp e.continuous)
  have hsub : {c} ×ˢ C ⊆ e '' U := by
    rintro ⟨t, z⟩ ⟨ht, x, hx, rfl⟩
    exact ⟨x, hKU hx, Prod.ext ((hk x hx).trans (Eq.symm ht)) rfl⟩
  let g := e ∘ f ∘ e.symm
  have hg : Continuous g := e.continuous.comp (hf.comp e.symm.continuous)
  obtain ⟨H, hs, hd, hm⟩ := avoid_product c hC ih (e.isOpenMap _ hU) hsub hg hε
  refine ⟨H.conjugate e.symm, fun t x hx ↦ ?_, fun t x ↦ ?_, fun x hx he ↦ ?_⟩
  · change e.symm (H.map t (e x)) = x
    rw [hs t (e x) (fun h ↦ hx (e.injective.mem_set_image.mp h)), e.symm_apply_apply]
  · let y := e.symm (H.map t (e x))
    have he : dist (e y) (e x) < ε := by
      unfold y
      rw [e.apply_symm_apply]
      exact hd _ _
    rw [Prod.dist_eq, max_lt_iff] at he
    change dist y x < ε
    rw [dist_pi_lt_iff hε]
    intro j
    by_cases h : j = i
    · subst j
      exact he.1
    · exact (dist_le_pi_dist (e y).2 (e x).2 ⟨j, h⟩).trans_lt he.2
  · apply hm (e x) ⟨hk x hx, mem_image_of_mem _ hx⟩
    change H.map 1 (e x) = e (f (e.symm (e x)))
    rw [e.symm_apply_apply]
    exact e.symm_apply_eq.mp he

/-- Every compact subset of finitely many coordinate hyperplanes in a finite
real power admits arbitrarily small isotopies avoiding any continuous map. -/
theorem avoid_onFaces {K : Set (ι → ℝ)} (hK : IsCompact K) (hF : OnFaces K) :
    IsotopyAvoidable K := by
  classical
  obtain ⟨n, hn⟩ : ∃ n, Fintype.card ι = n := ⟨_, rfl⟩
  induction n using Nat.strong_induction_on generalizing ι with
  | ind n ih =>
    obtain ⟨s, hs⟩ := hF
    let A (p : ι × ℝ) := K ∩ {x | x p.1 = p.2}
    have hA (p) : IsCompact (A p) :=
      hK.inter_right (isClosed_eq (continuous_apply _) continuous_const)
    have he : K = ⋃ p ∈ s, A p := by
      refine Subset.antisymm (fun x hx ↦ ?_) (iUnion₂_subset fun _ _ ↦ inter_subset_left)
      obtain ⟨p, hp, he⟩ := hs x hx
      exact mem_iUnion₂_of_mem hp ⟨hx, he⟩
    rw [he]
    refine IsotopyAvoidable.biUnion s (fun p _ ↦ hA p) (fun p _ ↦ ?_)
    apply avoid_plane p.1 p.2 (hA p) (fun _ hx ↦ hx.2)
    intro B hB hF
    have hlt : Fintype.card {j // j ≠ p.1} < n := by
      rw [← hn]
      exact Fintype.card_subtype_lt (x := p.1) (fun h ↦ h rfl)
    exact ih _ hlt hB hF rfl

end TopologyByExample.FixedPointIndex
