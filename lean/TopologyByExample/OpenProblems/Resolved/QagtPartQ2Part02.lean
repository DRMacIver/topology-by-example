/-
Copyright (c) 2026 Lucas Wiman, Evgenii Pavlov, David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Lucas Wiman, Evgenii Pavlov, David R. MacIver
-/
module

public import Mathlib.Topology.Algebra.Order.Archimedean
import Mathlib.Topology.Algebra.Order.ArchimedeanDiscrete
public import Mathlib.Order.CompletePartialOrder
public import Mathlib.SetTheory.Ordinal.Topology
public import Mathlib.Topology.Compactification.OnePoint.Basic
public import Mathlib.Topology.Separation.CompletelyRegular
import Mathlib.Algebra.Order.Ring.Star
import Mathlib.Analysis.Normed.Order.Lattice
import Mathlib.Data.Nat.Prime.Basic
import Mathlib.Topology.Baire.LocallyCompactRegular
import Mathlib.Topology.Connected.Separation
import Mathlib.Topology.GDelta.MetrizableSpace
import Mathlib.Topology.UniformSpace.Uniformizable
public import TopologyByExample.OpenProblems.Resolved.QagtPartQ2Part03

/-!
# Consolidated module `TopologyByExample.OpenProblems.Resolved.QagtPartQ2Part02`

Consolidated from 12 open-problem solution module(s).

This file was consolidated by Antigravity (Google's AI model) working under the direction
of David R. MacIver, who reviews it and is responsible for it.
-/

-- Source: TbeOp2848/Orbitals.lean
section _Consolidated_001

/-!
# Orbitals and clopen transversals on real subgroups

Convex hulls of integer orbits partition the subgroup into open sets. A cut missing from the
subgroup inside each orbital gives one clopen fundamental domain for the entire action.

This file was written by Codex (OpenAI's AI model, GPT-6.2 Astra) and checked and edited by
Claude (Anthropic's AI model), working under the direction of Lucas Wiman (lucaswiman).
-/

open Set Function

namespace TopologyByExample.OpenProblems.Solutions.TbeOp2848

variable {G : AddSubgroup ℝ} {f : G ≃ₜ G}

private theorem mono_inv (hm : StrictMono f) : StrictMono f.symm := by
  intro x y h
  exact hm.lt_iff_lt.mp (by simpa only [Homeomorph.apply_symm_apply] using h)

private theorem mono_pow (hm : StrictMono f) (n : ℕ) : StrictMono (f ^ n) := by
  induction n with
  | zero => rw [pow_zero]; exact strictMono_id
  | succ n ih =>
    rw [pow_succ]
    exact ih.comp hm

private theorem mono_zpow (hm : StrictMono f) (n : ℤ) : StrictMono (f ^ n) := by
  cases n with
  | ofNat n => simpa only [Int.ofNat_eq_natCast, zpow_natCast] using mono_pow hm n
  | negSucc n =>
    rw [zpow_negSucc]
    exact mono_inv (mono_pow hm _)

private theorem orbit_add (m n : ℤ) (x : G) : (f ^ m) ((f ^ n) x) = (f ^ (m + n)) x := by
  rw [zpow_add, Homeomorph.mul_apply]

private def Bracket (f : G ≃ₜ G) (x y : G) : Prop :=
  ∃ m n : ℤ, (f ^ m) x ≤ y ∧ y ≤ (f ^ n) x

private theorem bracket_refl (x : G) : Bracket f x x := ⟨0, 0, by simp⟩

private theorem bracket_symm (hm : StrictMono f) {x y : G}
    (h : Bracket f x y) : Bracket f y x := by
  obtain ⟨m, n, hl, hu⟩ := h
  exact ⟨-n, -m, by simpa [orbit_add] using (mono_zpow hm (-n)).monotone hu,
    by simpa [orbit_add] using (mono_zpow hm (-m)).monotone hl⟩

private theorem bracket_trans (hm : StrictMono f) {x y z : G}
    (h₁ : Bracket f x y) (h₂ : Bracket f y z) : Bracket f x z := by
  obtain ⟨m, n, hl, hu⟩ := h₁
  obtain ⟨i, j, hl', hu'⟩ := h₂
  refine ⟨i + m, j + n, ?_, ?_⟩
  · simpa only [orbit_add] using ((mono_zpow hm i).monotone hl).trans hl'
  · simpa only [orbit_add] using hu'.trans ((mono_zpow hm j).monotone hu)

private theorem bracket_pow (x : G) (n : ℤ) : Bracket f x ((f ^ n) x) :=
  ⟨n, n, le_rfl, le_rfl⟩

private theorem lt_inv_of_lt (hm : StrictMono f) {u : G} (h : f u < u) : u < f⁻¹ u :=
  hm.lt_iff_lt.mp (by simpa only [Homeomorph.inv_apply, Homeomorph.apply_symm_apply] using h)

private theorem inv_lt_of_lt (hm : StrictMono f) {u : G} (h : u < f u) : f⁻¹ u < u :=
  hm.lt_iff_lt.mp (by simpa only [Homeomorph.inv_apply, Homeomorph.apply_symm_apply] using h)

private theorem inv_free (hf : ∀ x, f x ≠ x) : ∀ x, f⁻¹ x ≠ x := by
  intro x h
  exact hf x (by simpa using (congrArg f h).symm)

private theorem strict_bracket (hm : StrictMono f) (hf : ∀ x, f x ≠ x) (y : G) :
    ∃ m n : ℤ, (f ^ m) y < y ∧ y < (f ^ n) y := by
  rcases lt_or_gt_of_ne (hf y) with h | h
  · exact ⟨1, -1, by simpa using h, by simpa using lt_inv_of_lt hm h⟩
  · exact ⟨-1, 1, by simpa using inv_lt_of_lt hm h, by simpa using h⟩

private theorem isOpen_bracket (hm : StrictMono f) (hf : ∀ x, f x ≠ x) (x : G) :
    IsOpen {y : G | Bracket f x y} := by
  refine isOpen_iff_forall_mem_open.mpr fun y hy => ?_
  obtain ⟨m, n, hl, hu⟩ := strict_bracket hm hf y
  refine ⟨Subtype.val ⁻¹' Ioo (((f ^ m) y : G) : ℝ) (((f ^ n) y : G) : ℝ), ?_,
    isOpen_Ioo.preimage continuous_subtypeVal, hl, hu⟩
  intro z hz
  exact bracket_trans hm hy ⟨m, n, hz.1.le, hz.2.le⟩

/-- Either the integer iterates of zero bracket the entire group, or an increasing
fixed-point-free homeomorphism has a strictly increasing forward orbit bounded in the real line. -/
public theorem orbital_alternative (G : AddSubgroup ℝ) (f : G ≃ₜ G)
    (hm : StrictMono f) (hf : ∀ x, f x ≠ x) :
    (∀ y : G, ∃ m n : ℤ, (f ^ m) 0 ≤ y ∧ y ≤ (f ^ n) 0) ∨
      ∃ (h : G ≃ₜ G) (u : G), StrictMono h ∧ (∀ x, h x ≠ x) ∧ u < h u ∧
        BddAbove (range (fun n : ℕ => (((h ^ n) u : G) : ℝ))) := by
  classical
  by_cases hall : ∀ y : G, Bracket f 0 y
  · exact Or.inl hall
  right
  obtain ⟨y, hy⟩ := not_forall.mp hall
  have hb : ∃ u b : G, ∀ n : ℤ, (f ^ n) u ≤ b := by
    by_cases h : 0 ≤ y
    · refine ⟨0, y, fun n => le_of_not_gt fun hn => hy ⟨0, n, by simpa using h, hn.le⟩⟩
    · refine ⟨y, 0, fun n => le_of_not_gt fun hn => hy (bracket_symm hm ?_)⟩
      exact ⟨0, n, by simpa using le_of_not_ge h, hn.le⟩
  obtain ⟨u, b, hb⟩ := hb
  rcases lt_or_gt_of_ne (hf u) with hu | hu
  · refine ⟨f⁻¹, u, mono_inv hm, inv_free hf, lt_inv_of_lt hm hu, b, ?_⟩
    rintro _ ⟨n, rfl⟩
    simpa only [inv_pow, Homeomorph.inv_apply, Subtype.coe_le_coe, zpow_neg,
        zpow_natCast] using hb (-(n : ℤ))
  · refine ⟨f, u, hm, hf, hu, b, ?_⟩
    rintro _ ⟨n, rfl⟩
    simpa only [Subtype.coe_le_coe, zpow_natCast] using hb n

private theorem orbital_cuts (hm : StrictMono f) (hf : ∀ x, f x ≠ x)
    (hd : Dense ((G : Set ℝ)ᶜ)) :
    ∃ c : G → ℝ, Continuous c ∧ (∀ x, c x ∉ G) ∧
      (∀ x (n : ℤ), c ((f ^ n) x) = c x) ∧
      ∀ x, (∃ m : ℤ, (((f ^ m) x : G) : ℝ) < c x) ∧
        (∃ n : ℤ, c x < (((f ^ n) x : G) : ℝ)) := by
  classical
  let s : Setoid G := ⟨Bracket f, bracket_refl, bracket_symm hm, bracket_trans hm⟩
  let q := Quotient.mk s
  have hc (b : Quotient s) : ∃ r ∉ G, (∃ m : ℤ, (((f ^ m) b.out : G) : ℝ) < r) ∧
      (∃ n : ℤ, r < (((f ^ n) b.out : G) : ℝ)) := by
    obtain ⟨m, n, hl, hu⟩ := strict_bracket hm hf b.out
    obtain ⟨r, hr, h₁, h₂⟩ := hd.exists_between (show (((f ^ m) b.out : G) : ℝ) <
      (((f ^ n) b.out : G) : ℝ) from hl.trans hu)
    exact ⟨r, hr, ⟨m, h₁⟩, ⟨n, h₂⟩⟩
  choose cut hcut ha hb using hc
  have hq {x y : G} (h : Bracket f x y) : q x = q y := Quotient.sound h
  refine ⟨fun x => cut (q x), continuous_iff_continuousAt.mpr fun x => ?_,
    fun x => hcut (q x), fun x n => congrArg cut (hq (bracket_pow x n)).symm, ?_⟩
  · apply Filter.EventuallyEq.continuousAt (y := cut (q x))
    filter_upwards [(isOpen_bracket hm hf x).mem_nhds (bracket_refl x)] with y hy
    exact congrArg cut (hq hy).symm
  · intro x
    have hx : Bracket f x (q x).out := bracket_symm hm (Quotient.mk_out x (s := s))
    obtain ⟨m, n, hl, hu⟩ := hx
    obtain ⟨i, hi⟩ := ha (q x)
    obtain ⟨j, hj⟩ := hb (q x)
    refine ⟨⟨i + m, ?_⟩, ⟨j + n, ?_⟩⟩
    · have hle := (mono_zpow hm i).monotone hl
      rw [orbit_add] at hle
      exact lt_of_le_of_lt (show (_ : ℝ) ≤ _ from hle) hi
    · have hle := (mono_zpow hm j).monotone hu
      rw [orbit_add] at hle
      exact lt_of_lt_of_le hj (show (_ : ℝ) ≤ _ from hle)

private theorem switch_of_downward {p : ℤ → Prop} (h₁ : ∃ i, p i) (h₂ : ∃ j, ¬ p j)
    (hd : ∀ ⦃i j⦄, i ≤ j → p j → p i) : ∃! k, ¬ (p k ↔ p (k + 1)) := by
  obtain ⟨j, hj⟩ := h₂
  obtain ⟨k, hk, hmax⟩ := Int.exists_greatest_of_bdd
    (P := p) ⟨j, fun i hi => le_of_not_gt fun h => hj (hd h.le hi)⟩ h₁
  have hnext : ¬ p (k + 1) := fun h => by have := hmax _ h; omega
  refine ⟨k, fun h => hnext (h.mp hk), fun i hi => ?_⟩
  rcases lt_trichotomy i k with h | h | h
  · exact (hi ⟨fun _ => hd (by omega) hk, fun _ => hd h.le hk⟩).elim
  · exact h
  · exact (hi ⟨fun hp => (h.not_ge (hmax _ hp)).elim, fun hp => hd (by omega) hp⟩).elim

private theorem unique_switch {p : ℤ → Prop} (h₁ : ∃ i, p i) (h₂ : ∃ j, ¬ p j)
    (hd : (∀ ⦃i j⦄, i ≤ j → p j → p i) ∨ (∀ ⦃i j⦄, i ≤ j → p i → p j)) :
    ∃! k, ¬ (p k ↔ p (k + 1)) := by
  classical
  rcases hd with h | h
  · exact switch_of_downward h₁ h₂ h
  · have hx := switch_of_downward (p := fun i => ¬ p i) h₂
      (h₁.imp fun _ hp => not_not_intro hp) (fun _ _ hij hj hi => hj (h hij hi))
    simpa only [not_iff_not] using hx

private theorem bijective_of_unique_visit {F : Set G}
    (hv : ∀ x : G, ∃! n : ℤ, (f ^ n) x ∈ F) :
    Bijective (fun p : ℤ × F => (f ^ p.1) p.2.val) := by
  constructor
  · rintro ⟨m, a⟩ ⟨n, b⟩ e
    change (f ^ m) a.val = (f ^ n) b.val at e
    have hm : (f ^ (-m)) ((f ^ m) a.val) ∈ F := by simp only [zpow_neg, Homeomorph.inv_apply,
        Homeomorph.symm_apply_apply, Subtype.coe_prop]
    have hn : (f ^ (-n)) ((f ^ m) a.val) ∈ F := by rw [e]; simp only [zpow_neg,
        Homeomorph.inv_apply, Homeomorph.symm_apply_apply, Subtype.coe_prop]
    have hmn := (hv ((f ^ m) a.val)).unique hm hn
    have : m = n := by omega
    subst n
    exact Prod.ext rfl (Subtype.ext ((f ^ m).injective e))
  · intro x
    obtain ⟨n, hn, _⟩ := hv x
    exact ⟨⟨-n, ⟨_, hn⟩⟩, by simp⟩

/-- A dense complement supplies a clopen set meeting every orbit in exactly one point. -/
public theorem exists_clopen_transversal (G : AddSubgroup ℝ) (f : G ≃ₜ G)
    (hm : StrictMono f) (hf : ∀ x, f x ≠ x) (hd : Dense ((G : Set ℝ)ᶜ)) :
    ∃ F : Set G, IsClopen F ∧ Bijective (fun p : ℤ × F => (f ^ p.1) p.2.val) := by
  obtain ⟨c, hc, hg, hi, hbr⟩ := orbital_cuts hm hf hd
  let S : Set G := {x | (x : ℝ) < c x}
  have hS : IsClopen S := by
    constructor
    · convert isClosed_le continuous_subtypeVal hc using 1
      ext x
      change (x : ℝ) < c x ↔ (x : ℝ) ≤ c x
      exact ⟨le_of_lt, fun h => h.lt_of_ne fun he => hg x (he ▸ x.property)⟩
    · exact isOpen_lt continuous_subtypeVal hc
  let F := (S \ (f ⁻¹' S)) ∪ ((f ⁻¹' S) \ S)
  have hpre := hS.preimage f.continuous
  refine ⟨F, (hS.diff hpre).union (hpre.diff hS), bijective_of_unique_visit fun x => ?_⟩
  let a (n : ℤ) : ℝ := (f ^ n) x
  let p (n : ℤ) := a n < c x
  have hstep (n : ℤ) : (f ^ (n + 1)) x = f ((f ^ n) x) := by
    rw [add_comm, zpow_add, zpow_one, Homeomorph.mul_apply]
  have htest (n : ℤ) : (f ^ n) x ∈ F ↔ ¬ (p n ↔ p (n + 1)) := by
    change (_ ∧ ¬ _) ∨ (_ ∧ ¬ _) ↔ _
    simp only [S, mem_preimage, mem_ofPred_eq, ← hstep, hi, p, a]
    tauto
  simp_rw [htest]
  obtain ⟨hl, hu⟩ := hbr x
  apply unique_switch hl (hu.imp fun _ h => not_lt_of_gt h)
  rcases lt_or_gt_of_ne (hf x) with hx | hx
  · right
    have ha : StrictAnti a := strictAnti_int_of_succ_lt fun n => by
      dsimp only [a]
      rw [zpow_add, zpow_one, Homeomorph.mul_apply]
      exact mono_zpow hm n hx
    exact fun i j hij hp => lt_of_le_of_lt (ha.antitone hij) hp
  · left
    have ha : StrictMono a := strictMono_int_of_lt_succ fun n => by
      dsimp only [a]
      rw [zpow_add, zpow_one, Homeomorph.mul_apply]
      exact mono_zpow hm n hx
    exact fun i j hij hp => lt_of_le_of_lt (ha.monotone hij) hp

end TopologyByExample.OpenProblems.Solutions.TbeOp2848

end _Consolidated_001

-- Source: TbeOp2848/Shrinking.lean
section _Consolidated_002

/-!
# Clopen copies near the endpoint of a bounded orbit

The finite endpoint of a strictly increasing bounded orbit lies outside the subgroup.
The successive intervals of this orbit contain shrinking copies of one clopen tile
for a translation of the subgroup.

This file was written by Codex (OpenAI's AI model, GPT-6.2 Astra) and checked and edited by
Claude (Anthropic's AI model), working under the direction of Lucas Wiman (lucaswiman).
-/

public section

open Set Filter Function Topology

namespace TopologyByExample.OpenProblems.Solutions.TbeOp2848

private theorem strictMono_pow {X : Type*} [TopologicalSpace X] [LinearOrder X]
    {h : X ≃ₜ X} (hm : StrictMono h) (n : ℕ) : StrictMono (h ^ n) := by
  induction n with
  | zero => rw [pow_zero]; exact strictMono_id
  | succ n ih =>
    rw [pow_succ]
    exact ih.comp hm

private theorem boundedOrbit_limit {G : AddSubgroup ℝ} (h : G ≃ₜ G)
    (hm : StrictMono h) (hf : ∀ x, h x ≠ x) (u : G) (hu : u < h u)
    (hbd : BddAbove (range (fun n : ℕ => (((h ^ n) u : G) : ℝ)))) :
    ∃ L ∉ G, Tendsto (fun n : ℕ => (((h ^ n) u : G) : ℝ)) atTop (𝓝 L) ∧
      (∀ n : ℕ, (((h ^ n) u : G) : ℝ) ≤ L) ∧ Dense (G : Set ℝ) := by
  let s (n : ℕ) : G := (h ^ n) u
  let r (n : ℕ) : ℝ := s n
  have hstep (n : ℕ) : s (n + 1) = h (s n) := by simp only [pow_succ', Homeomorph.mul_apply, s]
  have hs : StrictMono r := strictMono_nat_of_lt_succ fun n => by
    have ht := strictMono_pow hm n hu
    simpa only [pow_succ, Homeomorph.mul_apply, Subtype.coe_lt_coe, gt_iff_lt, r, s] using ht
  let L := ⨆ n, r n
  have ht : Tendsto r atTop (𝓝 L) := tendsto_atTop_ciSup hs.monotone hbd
  have ht' : Tendsto (fun n => r (n + 1)) atTop (𝓝 L) := ht.comp (tendsto_add_atTop_nat 1)
  have hL : L ∉ G := by
    intro hLG
    let l : G := ⟨L, hLG⟩
    have htG : Tendsto s atTop (𝓝 l) := tendsto_subtype_rng.mpr ht
    have hshift : Tendsto (fun n => h (s n)) atTop (𝓝 l) := by
      simpa only [← hstep] using (tendsto_subtype_rng.mpr ht' :
        Tendsto (fun n => s (n + 1)) atTop (𝓝 l))
    exact hf l (tendsto_nhds_unique (h.continuous.continuousAt.tendsto.comp htG) hshift)
  refine ⟨L, hL, ht, le_ciSup hbd, G.dense_of_not_isolated_zero ?_⟩
  intro ε hε
  have hd : Tendsto (fun n => r (n + 1) - r n) atTop (𝓝 0) := by
    simpa only [sub_self] using ht'.sub ht
  obtain ⟨n, hn⟩ := (hd.eventually_lt_const hε).exists
  exact ⟨r (n + 1) - r n, G.sub_mem (s _).property (s _).property,
    sub_pos.mpr (hs n.lt_succ_self), hn⟩

private theorem complement_dense_of_gap {G : AddSubgroup ℝ}
    (hd : Dense (G : Set ℝ)) {L : ℝ} (hL : L ∉ G) : Dense (G : Set ℝ)ᶜ := by
  apply dense_of_exists_between
  intro x y hxy
  obtain ⟨z, hz, hx, hy⟩ := hd.exists_between (sub_lt_sub_right hxy L)
  refine ⟨L + z, ?_, by linarith, by linarith⟩
  exact fun hmem => hL (by simpa only [add_sub_cancel_right] using G.sub_mem hmem hz)

private theorem translation_tile (G : AddSubgroup ℝ) {p q : ℝ} (hpq : p < q)
    (hd : Dense (G : Set ℝ)) (hc : Dense (G : Set ℝ)ᶜ) :
    ∃ (a : G) (B : Set G), IsClopen B ∧
      Bijective (fun w : ℤ × B => w.2.val + w.1 • a) ∧
      ∀ x ∈ B, p < (x : ℝ) ∧ (x : ℝ) < q := by
  obtain ⟨c, hcG, hpc, hcq⟩ := hc.exists_between hpq
  obtain ⟨b, hbG, hb, hbc⟩ := hd.exists_between (sub_pos.mpr hcq)
  let a : G := ⟨b, hbG⟩
  let B : Set G := (Subtype.val : G → ℝ) ⁻¹' Ico c (c + b)
  have hleft (x : G) : (x : ℝ) ≠ c := fun he => hcG (he ▸ x.property)
  have hright (x : G) : (x : ℝ) ≠ c + b := by
    intro he
    have hx := G.sub_mem x.property hbG
    rw [he, add_sub_cancel_right] at hx
    exact hcG hx
  have eopen : B = Subtype.val ⁻¹' Ioo c (c + b) := by
    ext x
    exact and_congr_left fun _ => ⟨fun h => lt_of_le_of_ne h (hleft x).symm, le_of_lt⟩
  have eclosed : B = Subtype.val ⁻¹' Icc c (c + b) := by
    ext x
    exact and_congr_right fun _ => ⟨le_of_lt, fun h => lt_of_le_of_ne h (hright x)⟩
  refine ⟨a, B, ⟨eclosed ▸ isClosed_Icc.preimage continuous_subtypeVal,
    eopen ▸ isOpen_Ioo.preimage continuous_subtypeVal⟩, ⟨?_, ?_⟩, ?_⟩
  · rintro ⟨n, x⟩ ⟨m, y⟩ (he : x.val + n • a = y.val + m • a)
    let z : G := x.val + n • a
    have h₁ : (z : ℝ) - n • b ∈ Ico c (c + b) := by
      change ((x.val + n • a : G) : ℝ) - n • b ∈ _
      simp only [AddSubgroup.coe_add, AddSubgroup.coe_zsmul, a, add_sub_cancel_right]
      exact x.property
    have h₂ : (z : ℝ) - m • b ∈ Ico c (c + b) := by
      change ((x.val + n • a : G) : ℝ) - m • b ∈ _
      rw [he]
      simp only [AddSubgroup.coe_add, AddSubgroup.coe_zsmul, a, add_sub_cancel_right]
      exact y.property
    obtain rfl := (existsUnique_sub_zsmul_mem_Ico hb (z : ℝ) c).unique h₁ h₂
    exact Prod.ext rfl (Subtype.ext (add_right_cancel he))
  · intro z
    obtain ⟨n, hn⟩ := (existsUnique_sub_zsmul_mem_Ico hb (z : ℝ) c).exists
    have hz : z - n • a ∈ B := by simpa [B, a] using hn
    exact ⟨⟨n, ⟨z - n • a, hz⟩⟩, sub_add_cancel _ _⟩
  · intro x hx
    have hmem : (x : ℝ) ∈ Ico c (c + b) := hx
    exact ⟨hpc.trans_le hmem.1, hmem.2.trans (by linarith)⟩

private theorem locallyFinite_strips {G : AddSubgroup ℝ} {s : ℕ → G} {L : ℝ}
    (ht : Tendsto (fun n => (s n : ℝ)) atTop (𝓝 L))
    (hL : L ∉ G) (hb : ∀ n, (s n : ℝ) ≤ L) :
    LocallyFinite (fun n => Ioo (s n) (s (n + 1))) := by
  intro x
  have hx : (x : ℝ) ≠ L := fun he => hL (he ▸ x.property)
  rcases lt_or_gt_of_ne hx with hlt | hgt
  · obtain ⟨r, hxr, hr⟩ := exists_between hlt
    obtain ⟨N, hN⟩ := eventually_atTop.mp (ht.eventually_const_lt hr)
    refine ⟨Subtype.val ⁻¹' Iio r, (isOpen_Iio.preimage continuous_subtypeVal).mem_nhds hxr,
      (finite_Iio N).subset ?_⟩
    rintro i ⟨z, hz, hzr⟩
    change i < N
    by_contra! hNi
    exact (hN i hNi).not_ge ((show (s i : ℝ) < z from hz.1).trans hzr).le
  · refine ⟨Subtype.val ⁻¹' Ioi L, (isOpen_Ioi.preimage continuous_subtypeVal).mem_nhds hgt,
      (finite_empty : (∅ : Set ℕ).Finite).subset ?_⟩
    rintro i ⟨z, hz, hLz⟩
    exact (show L < (z : ℝ) from hLz).not_ge
      ((show (z : ℝ) < s (i + 1) from hz.2).le.trans (hb _))

private theorem copies_in_open {G : AddSubgroup ℝ} (h : G ≃ₜ G)
    (hm : StrictMono h) (u : G) (hu : u < h u) {L : ℝ} (hL : L ∉ G)
    (ht : Tendsto (fun n : ℕ => (((h ^ n) u : G) : ℝ)) atTop (𝓝 L))
    (hb : ∀ n : ℕ, (((h ^ n) u : G) : ℝ) ≤ L)
    (B : Set G) (hB : IsClopen B) (hsub : B ⊆ Ioo u (h u))
    (V : Set G) (hV : IsOpen V) (hne : V.Nonempty) :
    ∃ g : ℕ × B → G, IsOpenEmbedding g ∧ IsClosed (range g) ∧ range g ⊆ V := by
  let s (n : ℕ) : G := (h ^ n) u
  have hs : StrictMono s := strictMono_nat_of_lt_succ fun n => by
    simpa only [pow_succ, Homeomorph.mul_apply, s] using strictMono_pow hm n hu
  let C (n : ℕ) := (h ^ n) '' B
  have hC (n : ℕ) : C n ⊆ Ioo (s n) (s (n + 1)) := by
    rintro _ ⟨x, hx, rfl⟩
    exact ⟨strictMono_pow hm n (hsub hx).1,
      by simpa only [pow_succ, Homeomorph.mul_apply, s] using strictMono_pow hm n (hsub hx).2⟩
  have hloc : LocallyFinite C := (locallyFinite_strips ht hL hb).subset hC
  obtain ⟨v, hv⟩ := hne
  obtain ⟨ε, hε, hball⟩ := Metric.isOpen_iff.mp hV v hv
  obtain ⟨N, hN⟩ := eventually_atTop.mp (ht.eventually_const_lt (sub_lt_self L hε))
  let g₀ (p : ℕ × B) : G := (h ^ (p.1 + N)) p.2.val
  have hin (n : ℕ) (x : B) : g₀ (n, x) ∈ C (n + N) := ⟨x, x.property, rfl⟩
  have hi : Injective g₀ := by
    rintro ⟨i, x⟩ ⟨j, y⟩ he
    have lims (i j : ℕ) (x y : B) (hij : i < j) : g₀ (i, x) < g₀ (j, y) :=
      ((hC _ (hin i x)).2.trans_le (hs.monotone (by omega))).trans (hC _ (hin j y)).1
    rcases lt_trichotomy i j with hij | rfl | hji
    · exact (ne_of_lt (lims i j x y hij) he).elim
    · exact Prod.ext rfl (Subtype.ext ((h ^ (i + N)).injective he))
    · exact (ne_of_lt (lims j i y x hji) he.symm).elim
  have ho : IsOpenEmbedding g₀ := .of_continuous_injective_isOpenMap
    (continuous_prod_of_discrete_left.mpr fun i =>
      (h ^ (i + N)).continuous.comp continuous_subtypeVal) hi
    (isOpenMap_prod_of_discrete_left.mpr fun i =>
      (h ^ (i + N)).isOpenMap.comp hB.isOpen.isOpenMap_subtypeVal)
  have hc : IsClosed (range g₀) := by
    have he : range g₀ = ⋃ n : ℕ, C (n + N) := by
      ext y
      constructor
      · rintro ⟨⟨n, x⟩, rfl⟩
        exact mem_iUnion.mpr ⟨n, hin n x⟩
      · intro hy
        obtain ⟨n, x, hx, rfl⟩ := mem_iUnion.mp hy
        exact ⟨(n, ⟨x, hx⟩), rfl⟩
    rw [he]
    have htail := hloc.comp_injective (g := fun n => n + N) (fun _ _ => Nat.add_right_cancel)
    exact htail.isClosed_iUnion fun n => (h ^ (n + N)).isClosedMap B hB.isClosed
  let e := Homeomorph.addRight (v - s N)
  refine ⟨e ∘ g₀, e.isOpenEmbedding.comp ho, ?_, ?_⟩
  · rw [range_comp]
    exact e.isClosedMap _ hc
  · rintro _ ⟨⟨n, x⟩, rfl⟩
    apply hball
    change dist ((g₀ (n, x) : ℝ) + ((v : ℝ) - (s N : ℝ))) (v : ℝ) < ε
    rw [Real.dist_eq, abs_lt]
    have h₁ : (s N : ℝ) ≤ g₀ (n, x) :=
      (hs.monotone (Nat.le_add_left N n)).trans (hC _ (hin n x)).1.le
    have h₂ : (g₀ (n, x) : ℝ) ≤ L :=
      (show (g₀ (n, x) : ℝ) ≤ s (n + N + 1) from (hC _ (hin n x)).2.le).trans (hb _)
    have h₃ : L - ε < (s N : ℝ) := hN N le_rfl
    constructor <;> linarith

/-- A bounded increasing orbit supplies a clopen translation tile with countably many disjoint
copies forming a closed subspace of each prescribed nonempty open set. -/
theorem shrinking_data (G : AddSubgroup ℝ) (h : G ≃ₜ G) (hm : StrictMono h)
    (hf : ∀ x, h x ≠ x) (u : G) (hu : u < h u)
    (hbd : BddAbove (range (fun n : ℕ => (((h ^ n) u : G) : ℝ)))) :
    Dense (G : Set ℝ)ᶜ ∧ ∃ (a : G) (B : Set G), IsClopen B ∧
      Bijective (fun p : ℤ × B => p.2.val + p.1 • a) ∧
      ∀ V : Set G, IsOpen V → V.Nonempty →
        ∃ g : ℕ × B → G, IsOpenEmbedding g ∧ IsClosed (range g) ∧ range g ⊆ V := by
  obtain ⟨L, hL, ht, hb, hd⟩ := boundedOrbit_limit h hm hf u hu hbd
  have hc := complement_dense_of_gap hd hL
  obtain ⟨a, B, hB, hbij, hsub⟩ := translation_tile G (show (u : ℝ) < h u from hu) hd hc
  exact ⟨hc, a, B, hB, hbij, copies_in_open h hm u hu hL ht hb B hB (fun _ hx => hsub _ hx)⟩

end TopologyByExample.OpenProblems.Solutions.TbeOp2848

end
end _Consolidated_002

-- Source: TbeOp2848/SingleOrbital.lean
section _Consolidated_003

/-!
# Conjugacy on a single orbital

Integer iterates of a half-open fundamental interval give coordinates in which the action
becomes translation. The resulting bijection preserves order even at the interval endpoints.

This file was written by Codex (OpenAI's AI model, GPT-6.2 Astra) and checked and edited by
Claude (Anthropic's AI model), working under the direction of Lucas Wiman (lucaswiman).
-/

public section

open Set

namespace TopologyByExample.OpenProblems.Solutions.TbeOp2848

private theorem continuous_subgroup_orderIso (G : AddSubgroup ℝ) (e : G ≃o G) :
    Continuous e := by
  rcases G.dense_or_isCyclic with hd | hc
  · have : OrderTopology G :=
      induced_orderTopology ((↑) : G → ℝ) Iff.rfl fun {x y} hxy => by
        obtain ⟨a, hag, ha⟩ := hd.exists_mem_open isOpen_Ioo (nonempty_Ioo.mpr hxy)
        exact ⟨⟨a, hag⟩, ha⟩
    exact e.continuous
  · have := AddSubgroup.isAddCyclic_iff_discreteTopology.mp hc
    exact continuous_of_discreteTopology

private theorem strictMono_symm {G : AddSubgroup ℝ} {f : G ≃ₜ G} (hm : StrictMono f) :
    StrictMono f.symm := by
  intro x y h
  apply hm.lt_iff_lt.mp
  simpa only [Homeomorph.apply_symm_apply] using h

private theorem strictMono_powers {G : AddSubgroup ℝ} {f : G ≃ₜ G} (hm : StrictMono f)
    (n : ℤ) : StrictMono ⇑(f ^ n) := by
  have hn (h : G ≃ₜ G) (hh : StrictMono h) (k : ℕ) : StrictMono ⇑(h ^ k) := by
    induction k with
    | zero =>
      intro x y hxy
      simpa only [pow_zero, Homeomorph.one_apply] using hxy
    | succ k ih =>
      intro x y hxy
      simpa only [pow_succ, Homeomorph.mul_apply] using ih (hh hxy)
  cases n with
  | ofNat k => simpa only [Int.ofNat_eq_natCast, zpow_natCast] using hn f hm k
  | negSucc k => simpa only [zpow_negSucc, ← inv_pow] using hn f⁻¹ (strictMono_symm hm) (k + 1)

private theorem conjugate_of_positive (G : AddSubgroup ℝ) (f : G ≃ₜ G) (hm : StrictMono f)
    (ha : 0 < f 0)
    (hall : ∀ y : G, ∃ m n : ℤ, (f ^ m) 0 ≤ y ∧ y ≤ (f ^ n) 0) :
    ∃ (t : G ≃ₜ G) (a : G), ∀ x, t (f x) = t x + a := by
  classical
  let a := f 0
  let I := Ico (0 : G) a
  let F (p : ℤ × I) : G := (f ^ p.1) p.2.val
  let T (p : ℤ × I) : G := p.1 • a + p.2.val
  have ho : StrictMono (fun n : ℤ => (f ^ n) 0) := by
    refine strictMono_int_of_lt_succ fun n => ?_
    simpa only [zpow_add_one, Homeomorph.mul_apply] using strictMono_powers hm n ha
  have hF (p : ℤ × I) : (f ^ p.1) 0 ≤ F p ∧ F p < (f ^ (p.1 + 1)) 0 := by
    exact ⟨(strictMono_powers hm p.1).monotone p.2.property.1,
      by simpa only [zpow_add_one, Homeomorph.mul_apply] using
           strictMono_powers hm p.1 p.2.property.2⟩
  have hT (p : ℤ × I) : p.1 • a ≤ T p ∧ T p < (p.1 + 1) • a := by
    refine ⟨le_add_of_nonneg_right p.2.property.1, ?_⟩
    simpa only [T, add_zsmul, one_zsmul] using
      add_lt_add_right p.2.property.2 (p.1 • a)
  have hsep {p q : ℤ × I} (hlt : p.1 < q.1) : F p < F q ∧ T p < T q := by
    have hij : p.1 + 1 ≤ q.1 := by omega
    exact ⟨(hF p).2.trans_le ((ho.monotone hij).trans (hF q).1),
      (hT p).2.trans_le ((zsmul_le_zsmul_left ha.le hij).trans (hT q).1)⟩
  have order (p q : ℤ × I) : F p < F q ↔ T p < T q := by
    rcases lt_trichotomy p.1 q.1 with h | h | h
    · exact iff_of_true (hsep h).1 (hsep h).2
    · simp only [F, T, h, (strictMono_powers hm q.1).lt_iff_lt, add_lt_add_iff_left]
    · exact iff_of_false (hsep h).1.not_gt (hsep h).2.not_gt
  have hinjF : Function.Injective F := by
    intro p q he
    have hp : p.1 = q.1 := by
      rcases lt_trichotomy p.1 q.1 with h | h | h
      · exact False.elim ((hsep h).1.ne he)
      · exact h
      · exact False.elim ((hsep h).1.ne he.symm)
    apply Prod.ext hp
    apply Subtype.ext
    exact (f ^ q.1).injective (by simpa only [F, hp] using he)
  have hsurF : Function.Surjective F := by
    intro y
    obtain ⟨l, u, hl, hu⟩ := hall y
    obtain ⟨n, hn, hmax⟩ := Int.exists_greatest_of_bdd
      (P := fun n : ℤ => (f ^ n) 0 ≤ y)
      ⟨u, fun z hz => ho.le_iff_le.mp (hz.trans hu)⟩ ⟨l, hl⟩
    have hn' : y < (f ^ (n + 1)) 0 := lt_of_not_ge fun h => by
      have := hmax (n + 1) h
      omega
    let b := (f ^ n).symm y
    have hb : b ∈ I := by
      refine ⟨(strictMono_powers hm n).le_iff_le.mp (by simpa [b] using hn), ?_⟩
      apply (strictMono_powers hm n).lt_iff_lt.mp
      simpa only [b, a, zpow_add_one, Homeomorph.mul_apply, Homeomorph.apply_symm_apply] using hn'
    exact ⟨(n, ⟨b, hb⟩), (f ^ n).apply_symm_apply _⟩
  have hsurT : Function.Surjective T := by
    intro y
    have : Archimedean G := Archimedean.comap G.subtype (fun _ _ h ↦ h)
    obtain ⟨n, hn, -⟩ := existsUnique_sub_zsmul_mem_Ico ha y 0
    refine ⟨(n, ⟨y - n • a, by simpa only [mem_Ico, sub_nonneg, zero_add, I, a] using hn⟩), ?_⟩
    simp only [add_sub_cancel, T]
  let e := Equiv.ofBijective F ⟨hinjF, hsurF⟩
  let t (x : G) := T (e.symm x)
  have ht (p : ℤ × I) : t (F p) = T p := by
    change T (e.symm (e p)) = _
    simp only [Equiv.symm_apply_apply]
  have hmono : StrictMono t := by
    intro x y hxy
    obtain ⟨p, rfl⟩ := hsurF x
    obtain ⟨q, rfl⟩ := hsurF y
    simpa only [ht] using (order p q).mp hxy
  have hsur : Function.Surjective t := fun y => by
    obtain ⟨p, rfl⟩ := hsurT y
    exact ⟨F p, ht p⟩
  let o : G ≃o G := ⟨Equiv.ofBijective t ⟨hmono.injective, hsur⟩, hmono.le_iff_le⟩
  let H : G ≃ₜ G := ⟨o.toEquiv, continuous_subgroup_orderIso G o,
    continuous_subgroup_orderIso G o.symm⟩
  refine ⟨H, a, fun x => ?_⟩
  obtain ⟨p, rfl⟩ := hsurF x
  have hstep : f (F p) = F (p.1 + 1, p.2) := by
    change f ((f ^ p.1) _) = (f ^ (p.1 + 1)) _
    rw [add_comm p.1, zpow_add, zpow_one, Homeomorph.mul_apply]
  change t (f (F p)) = t (F p) + a
  rw [hstep, ht, ht]
  simp only [add_zsmul, one_smul, add_right_comm, T]

/-- If the iterates of zero bracket every subgroup element, the given action is conjugate
to a translation of the subgroup. -/
theorem conjugate_of_single_orbital (G : AddSubgroup ℝ) (f : G ≃ₜ G) (hm : StrictMono f)
    (hfree : ∀ x, f x ≠ x)
    (hall : ∀ y : G, ∃ m n : ℤ, (f ^ m) 0 ≤ y ∧ y ≤ (f ^ n) 0) :
    ∃ (t : G ≃ₜ G) (a : G), ∀ x, t (f x) = t x + a := by
  rcases lt_or_gt_of_ne (hfree 0) with h | h
  · have h' : 0 < f.symm 0 := hm.lt_iff_lt.mp (by simpa only [Homeomorph.apply_symm_apply] using h)
    have hall' (y : G) : ∃ m n : ℤ, (f⁻¹ ^ m) 0 ≤ y ∧ y ≤ (f⁻¹ ^ n) 0 := by
      obtain ⟨m, n, hm', hn'⟩ := hall y
      exact ⟨-m, -n, by simpa using hm', by simpa using hn'⟩
    obtain ⟨t, a, ht⟩ := conjugate_of_positive G f⁻¹ (strictMono_symm hm) h' hall'
    refine ⟨t, -a, fun x => ?_⟩
    have hx := ht (f x)
    simp only [Homeomorph.inv_apply, Homeomorph.symm_apply_apply] at hx
    rw [hx]
    abel
  · exact conjugate_of_positive G f hm h hall

end TopologyByExample.OpenProblems.Solutions.TbeOp2848

end
end _Consolidated_003

-- Source: TbeOp2959.lean
section _Consolidated_004

/-!
# TBE-OP-2959: An `H`-Lindelöf Hausdorff space without countable `u`-Lindelöf degree

We disprove `QagtPartQ2.BellaHLindelofULindelof` (Bella, QAGT 36(2), Question 3.3, p. 72):
there exists an `H`-Lindelöf Hausdorff space `X` and an open cover `𝒰` of `X` containing no
countable `u`-cover.

## Counterexample

Let `C := ℕ → Bool` carry the Cantor product topology, `A := C × ℕ` the product topology, `D := C`,
and `B := List Bool` (countable). On `X := A ⊔ D ⊔ B`, declare `O ⊆ X` open iff `inA⁻¹(O)` is
open in `C × ℕ` and every `inD x ∈ O` admits `N : ℕ` with `nbhdD x N ⊆ O`, where
`nbhdD x N` consists of `inD x`, all `inA y m` with `y|_N = x|_N` and `m ≥ N`, and all
`inB (pref x m)` with `m ≥ N`.

1. **`T2Space X`:** Points of `B` are isolated, `A` is open Hausdorff, and distinct `inD x, inD y`
   disagree at some index `k`, so `nbhdD x (k + 1)` and `nbhdD y (k + 1)` are disjoint.
2. **`IsHLindelof X`:** `B` is countable, hence covered by a countable subfamily `𝒱₀ ⊆ 𝒰`.
   Identifying `A ⊔ D` with the compact space `C × OnePoint ℕ`, every `inD x ∈ G ∈ 𝒰` has a
   `C × OnePoint ℕ`-open neighborhood contained in `closure G`, so finitely many closures cover
   `A ∪ D`.
3. **Failure of countable `u`-cover:** For `𝒰 = {A} ∪ { {inB b} } ∪ {nbhdD x 0}`, any countable
   `𝒱 ⊆ 𝒰` omits `nbhdD x₀ 0` for some `x₀ ∈ C`. Extending the tail open filter along
   `inB (pref x₀ m)` by Zorn's lemma gives an open ultrafilter `𝒫` converging to `inD x₀` that
   contains no member of `𝒱`.

This formalization was generated with Gemini 4 Neon in Antigravity and submitted by
Evgenii Pavlov. Codex prepared the submission.
-/

@[expose] public section

namespace TopologyByExample.OpenProblems.Solutions.TbeOp2959

open TopologyByExample.OpenProblems TopologyByExample.OpenProblems.QagtPartQ2
open Set Topology Filter

/-- Underlying type of the counterexample space: `(C × ℕ) ⊔ C ⊔ List Bool`. -/
inductive Space2959 : Type where
  /-- Point `(y, m)` in the open Cantor-times-`ℕ` part `A`. -/
  | inA : (ℕ → Bool) → ℕ → Space2959
  /-- Point `x` in the uncountable closed discrete part `D`. -/
  | inD : (ℕ → Bool) → Space2959
  /-- Point `b` in the countable isolated part `B`. -/
  | inB : List Bool → Space2959

/-- The length-`m` binary prefix of `x : ℕ → Bool`. -/
def pref (x : ℕ → Bool) (m : ℕ) : List Bool :=
  List.ofFn fun i : Fin m ↦ x i.val

lemma pref_length (x : ℕ → Bool) (m : ℕ) : (pref x m).length = m := by
  simp only [pref, List.length_ofFn]

lemma pref_getElem (x : ℕ → Bool) (m k : ℕ) (hk : k < m) :
    (pref x m)[k]'(by rw [pref_length]; exact hk) = x k := by
  simp only [pref, List.getElem_ofFn]

lemma pref_eq_imp {x y : ℕ → Bool} {m₁ m₂ k : ℕ}
    (h : pref x m₁ = pref y m₂) (hk : k < m₂) : x k = y k := by
  have hlen : m₁ = m₂ := by
    have := congrArg List.length h
    simpa only [pref_length] using this
  subst hlen
  have hget : (pref x m₁)[k]'(by rw [pref_length]; exact hk) =
      (pref y m₁)[k]'(by rw [pref_length]; exact hk) := by
    simp only [h]
  simpa only [pref_getElem x m₁ k hk, pref_getElem y m₁ k hk] using hget

/-- Basic open neighborhood `U(x, N)` of `inD x` in `Space2959`. -/
def nbhdD (x : ℕ → Bool) (N : ℕ) : Set Space2959 :=
  {p | p = .inD x ∨
    (∃ y m, p = .inA y m ∧ (∀ k < N, y k = x k) ∧ N ≤ m) ∨
    (∃ m, p = .inB (pref x m) ∧ N ≤ m)}

lemma nbhdD_antitone (x : ℕ → Bool) {N M : ℕ} (h : N ≤ M) :
    nbhdD x M ⊆ nbhdD x N := by
  rintro p (rfl | ⟨y, m, rfl, hy, hm⟩ | ⟨m, rfl, hm⟩)
  · exact Or.inl rfl
  · exact Or.inr (Or.inl ⟨y, m, rfl, fun k hk ↦ hy k (lt_of_lt_of_le hk h), le_trans h hm⟩)
  · exact Or.inr (Or.inr ⟨m, rfl, le_trans h hm⟩)

lemma mem_nbhdD_self (x : ℕ → Bool) (N : ℕ) : Space2959.inD x ∈ nbhdD x N :=
  Or.inl rfl

/-- Openness predicate for `Space2959`. -/
def isOpenSpace (O : Set Space2959) : Prop :=
  IsOpen {p : (ℕ → Bool) × ℕ | Space2959.inA p.1 p.2 ∈ O} ∧
  ∀ x : ℕ → Bool, Space2959.inD x ∈ O → ∃ N : ℕ, nbhdD x N ⊆ O

/-- The topology on `Space2959`. -/
instance instTopologicalSpace2959 : TopologicalSpace Space2959 where
  IsOpen := isOpenSpace
  isOpen_univ := ⟨isOpen_univ, fun _ _ ↦ ⟨0, subset_univ _⟩⟩
  isOpen_inter s t hs ht := by
    refine ⟨hs.1.inter ht.1, fun x ⟨hxs, hxt⟩ ↦ ?_⟩
    obtain ⟨N₁, hN₁⟩ := hs.2 x hxs
    obtain ⟨N₂, hN₂⟩ := ht.2 x hxt
    refine ⟨max N₁ N₂, fun p hp ↦ ⟨hN₁ (nbhdD_antitone x (le_max_left _ _) hp),
      hN₂ (nbhdD_antitone x (le_max_right _ _) hp)⟩⟩
  isOpen_sUnion S hS := by
    refine ⟨?_, fun x hx ↦ ?_⟩
    · have heq : {p : (ℕ → Bool) × ℕ | Space2959.inA p.1 p.2 ∈ ⋃₀ S} =
          ⋃ s ∈ S, {p : (ℕ → Bool) × ℕ | Space2959.inA p.1 p.2 ∈ s} := by
        ext p; simp only [mem_sUnion, mem_ofPred_eq, mem_iUnion, exists_prop]
      rw [heq]
      exact isOpen_biUnion fun s hs ↦ (hS s hs).1
    · obtain ⟨s, hsS, hxs⟩ := hx
      obtain ⟨N, hN⟩ := (hS s hsS).2 x hxs
      exact ⟨N, subset_trans hN (subset_sUnion_of_mem hsS)⟩

/-- Open cylinder `{y : ℕ → Bool | ∀ k < N, y k = x k}` in Cantor space. -/
def cyl (x : ℕ → Bool) (N : ℕ) : Set (ℕ → Bool) :=
  {y | ∀ k < N, y k = x k}

lemma isOpen_cyl (x : ℕ → Bool) (N : ℕ) : IsOpen (cyl x N) := by
  have heq : cyl x N = ⋂ k : Fin N, (fun y : ℕ → Bool ↦ y k.val) ⁻¹' {x k.val} := by
    ext y
    simp only [cyl, mem_ofPred_eq, mem_iInter, mem_preimage, mem_singleton_iff]
    exact ⟨fun h k ↦ h k.val k.isLt, fun h k hk ↦ h ⟨k, hk⟩⟩
  rw [heq]
  exact isOpen_iInter_of_finite fun k ↦
    (isOpen_discrete {x k.val}).preimage (continuous_apply k.val)

lemma isOpen_nbhdD (x : ℕ → Bool) (N : ℕ) : IsOpen (nbhdD x N) := by
  refine ⟨?_, fun y hy ↦ ?_⟩
  · have heq : {p : (ℕ → Bool) × ℕ | Space2959.inA p.1 p.2 ∈ nbhdD x N} =
        cyl x N ×ˢ {m : ℕ | N ≤ m} := by
      ext ⟨y, m⟩
      simp only [nbhdD, mem_ofPred_eq, reduceCtorEq, Space2959.inA.injEq, ↓existsAndEq, and_true,
          exists_eq_left', false_and, exists_const, or_false, false_or, cyl, mem_prod]
    rw [heq]
    exact (isOpen_cyl x N).prod (isOpen_discrete _)
  · rcases hy with h | ⟨_, _, h, _⟩ | ⟨_, h, _⟩
    · cases h
      exact ⟨N, subset_rfl⟩
    · cases h
    · cases h

lemma isOpen_setOf_inB (S : Set (List Bool)) : IsOpen (Space2959.inB '' S) := by
  refine ⟨?_, fun x hx ↦ ?_⟩
  · have heq : {p : (ℕ → Bool) × ℕ | Space2959.inA p.1 p.2 ∈ Space2959.inB '' S} = ∅ := by
      ext p; simp only [mem_image, reduceCtorEq, and_false, exists_const, ofPred_false,
          mem_empty_iff_false]
    rw [heq]; exact isOpen_empty
  · rcases hx with ⟨b, _, hb⟩; cases hb

lemma isOpen_singleton_inB (b : List Bool) : IsOpen ({Space2959.inB b} : Set Space2959) := by
  simpa only [image_singleton] using isOpen_setOf_inB { b }

/-- The open part `A = range inA` inside `Space2959`. -/
def setA : Set Space2959 := {p | ∃ y m, p = .inA y m}

/-- The open part `B = range inB` inside `Space2959`. -/
def setB : Set Space2959 := Space2959.inB '' univ

lemma isOpen_setB : IsOpen setB := isOpen_setOf_inB univ

lemma isOpen_inA_image {U : Set ((ℕ → Bool) × ℕ)} (hU : IsOpen U) :
    IsOpen ((fun p : (ℕ → Bool) × ℕ ↦ Space2959.inA p.1 p.2) '' U) := by
  refine ⟨?_, fun x hx ↦ ?_⟩
  · have heq : {p : (ℕ → Bool) × ℕ | Space2959.inA p.1 p.2 ∈
        (fun q : (ℕ → Bool) × ℕ ↦ Space2959.inA q.1 q.2) '' U} = U := by
      ext ⟨y, m⟩
      simp only [mem_image, Space2959.inA.injEq, Prod.exists, exists_eq_right_right,
          exists_eq_right, Prod.mk.eta, ofPred_mem_eq]
    rw [heq]; exact hU
  · rcases hx with ⟨q, _, hq⟩; cases hq

lemma isOpen_setA : IsOpen setA := by
  have heq : setA = (fun p : (ℕ → Bool) × ℕ ↦ Space2959.inA p.1 p.2) '' univ := by
    ext p; cases p <;> simp [setA]
  rw [heq]
  exact isOpen_inA_image isOpen_univ

/-- `Space2959` is Hausdorff (`T2Space`). -/
instance instT2Space2959 : T2Space Space2959 := by
  rw [t2Space_iff_disjoint_nhds]
  intro p q hpq
  cases p with
  | inB b₁ =>
    cases q with
    | inB b₂ =>
      refine disjoint_of_disjoint_of_mem (s := {Space2959.inB b₁}) (t := {Space2959.inB b₂})
        ?_ ((isOpen_singleton_inB b₁).mem_nhds rfl) ((isOpen_singleton_inB b₂).mem_nhds rfl)
      simp only [disjoint_singleton_left, mem_singleton_iff, hpq, not_false_eq_true]
    | inA y m =>
      refine disjoint_of_disjoint_of_mem (s := {Space2959.inB b₁}) (t := setA)
        ?_ ((isOpen_singleton_inB b₁).mem_nhds rfl) (isOpen_setA.mem_nhds ⟨y, m, rfl⟩)
      rw [Set.disjoint_left]
      rintro _ rfl ⟨y', m', h⟩; cases h
    | inD x =>
      refine disjoint_of_disjoint_of_mem (s := {Space2959.inB b₁}) (t := nbhdD x (b₁.length + 1))
        ?_ ((isOpen_singleton_inB b₁).mem_nhds rfl)
        ((isOpen_nbhdD x _).mem_nhds (mem_nbhdD_self x _))
      rw [Set.disjoint_left]
      rintro _ rfl (h | ⟨_, _, h, _⟩ | ⟨m, h, hm⟩)
      · cases h
      · cases h
      · injection h with hb
        have hlen := congrArg List.length hb
        rw [pref_length] at hlen
        omega
  | inA y₁ m₁ =>
    cases q with
    | inB b₂ =>
      refine disjoint_of_disjoint_of_mem (s := setA) (t := {Space2959.inB b₂})
        ?_ (isOpen_setA.mem_nhds ⟨y₁, m₁, rfl⟩) ((isOpen_singleton_inB b₂).mem_nhds rfl)
      rw [Set.disjoint_left]
      rintro _ ⟨y', m', rfl⟩ h; cases h
    | inA y₂ m₂ =>
      have hne : (y₁, m₁) ≠ (y₂, m₂) := fun h ↦ hpq (by cases h; rfl)
      obtain ⟨U, V, hUo, hVo, hUmem, hVmem, hdisj⟩ := t2_separation hne
      let f : (ℕ → Bool) × ℕ → Space2959 := fun r ↦ .inA r.1 r.2
      refine disjoint_of_disjoint_of_mem (s := f '' U) (t := f '' V) ?_
        ((isOpen_inA_image hUo).mem_nhds ⟨(y₁, m₁), hUmem, rfl⟩)
        ((isOpen_inA_image hVo).mem_nhds ⟨(y₂, m₂), hVmem, rfl⟩)
      rw [Set.disjoint_left]
      rintro _ ⟨r₁, hr₁, rfl⟩ ⟨r₂, hr₂, heq⟩
      have hreq : r₂ = r₁ := by
        cases r₁; cases r₂; injection heq with h1 h2; subst h1; subst h2; rfl
      exact Set.disjoint_left.mp hdisj hr₁ (hreq ▸ hr₂)
    | inD x =>
      let slice : Set Space2959 :=
        (fun r : (ℕ → Bool) × ℕ ↦ Space2959.inA r.1 r.2) '' (univ ×ˢ {m₁})
      refine disjoint_of_disjoint_of_mem (s := slice) (t := nbhdD x (m₁ + 1)) ?_
        ((isOpen_inA_image (isOpen_univ.prod (isOpen_discrete _))).mem_nhds
          ⟨(y₁, m₁), ⟨trivial, rfl⟩, rfl⟩)
        ((isOpen_nbhdD x _).mem_nhds (mem_nbhdD_self x _))
      rw [Set.disjoint_left]
      rintro _ ⟨⟨y', m'⟩, ⟨_, hm'⟩, rfl⟩ (h | ⟨y'', m'', h, _, hm''⟩ | ⟨_, h, _⟩)
      · cases h
      · dsimp only [mem_singleton_iff] at hm'
        subst hm'
        injection h with _ hm_eq
        omega
      · cases h
  | inD x₁ =>
    cases q with
    | inB b₂ =>
      refine disjoint_of_disjoint_of_mem (s := nbhdD x₁ (b₂.length + 1)) (t := {Space2959.inB b₂})
        ?_ ((isOpen_nbhdD x₁ _).mem_nhds (mem_nbhdD_self x₁ _))
        ((isOpen_singleton_inB b₂).mem_nhds rfl)
      rw [Set.disjoint_left]
      rintro _ (h | ⟨_, _, h, _⟩ | ⟨m, h, hm⟩) h₂
      · rw [mem_singleton_iff] at h₂; rw [h₂] at h; cases h
      · rw [mem_singleton_iff] at h₂; rw [h₂] at h; cases h
      · rw [mem_singleton_iff] at h₂; rw [h₂] at h
        injection h with hb
        have hlen := congrArg List.length hb
        rw [pref_length] at hlen
        omega
    | inA y₂ m₂ =>
      let slice : Set Space2959 :=
        (fun r : (ℕ → Bool) × ℕ ↦ Space2959.inA r.1 r.2) '' (univ ×ˢ {m₂})
      refine disjoint_of_disjoint_of_mem (s := nbhdD x₁ (m₂ + 1)) (t := slice) ?_
        ((isOpen_nbhdD x₁ _).mem_nhds (mem_nbhdD_self x₁ _))
        ((isOpen_inA_image (isOpen_univ.prod (isOpen_discrete _))).mem_nhds
          ⟨(y₂, m₂), ⟨trivial, rfl⟩, rfl⟩)
      rw [Set.disjoint_left]
      rintro _ (h | ⟨y'', m'', h, _, hm''⟩ | ⟨_, h, _⟩) ⟨⟨y', m'⟩, ⟨_, hm'⟩, heq⟩
      · rw [← heq] at h; cases h
      · dsimp only [mem_singleton_iff] at hm'
        subst hm'
        rw [← heq] at h
        injection h with _ hm_eq
        omega
      · rw [← heq] at h; cases h
    | inD x₂ =>
      have hne : x₁ ≠ x₂ := fun h ↦ hpq (congrArg Space2959.inD h)
      have hex : ∃ k : ℕ, x₁ k ≠ x₂ k := by
        by_contra hall
        push Not at hall
        exact hne (funext hall)
      obtain ⟨k, hk⟩ := hex
      refine disjoint_of_disjoint_of_mem (s := nbhdD x₁ (k + 1)) (t := nbhdD x₂ (k + 1)) ?_
        ((isOpen_nbhdD x₁ _).mem_nhds (mem_nbhdD_self x₁ _))
        ((isOpen_nbhdD x₂ _).mem_nhds (mem_nbhdD_self x₂ _))
      rw [Set.disjoint_left]
      rintro _ (rfl | ⟨y, m, rfl, hy₁, _⟩ | ⟨m, rfl, hm₁⟩)
        (h | ⟨y', m', h, hy₂, _⟩ | ⟨m', h, hm₂⟩)
      · exact hpq h
      · cases h
      · cases h
      · cases h
      · injection h with hy_eq _
        subst hy_eq
        exact hk ((hy₁ k (Nat.lt_succ_self k)).symm.trans (hy₂ k (Nat.lt_succ_self k)))
      · cases h
      · cases h
      · cases h
      · injection h with hpref
        exact hk (pref_eq_imp hpref (Nat.lt_of_lt_of_le (Nat.lt_succ_self k) hm₂))

/-- Auxiliary compact space `K = (ℕ → Bool) × OnePoint ℕ` mapping onto `A ∪ D`. -/
abbrev CompAD := (ℕ → Bool) × OnePoint ℕ

/-- Map from `CompAD` onto `A ∪ D ⊆ Space2959`. -/
def toSpace (q : CompAD) : Space2959 :=
  q.2.elim (.inD q.1) (fun m ↦ .inA q.1 m)

lemma toSpace_infty (x : ℕ → Bool) : toSpace (x, OnePoint.infty) = .inD x := rfl

lemma toSpace_coe (y : ℕ → Bool) (m : ℕ) : toSpace (y, (m : OnePoint ℕ)) = .inA y m := rfl

/-- Tail neighborhood of `OnePoint.infty` in `OnePoint ℕ`. -/
def tailOnePoint (N : ℕ) : Set (OnePoint ℕ) :=
  (((↑) : ℕ → OnePoint ℕ) '' {m : ℕ | m < N})ᶜ

lemma isOpen_tailOnePoint (N : ℕ) : IsOpen (tailOnePoint N) := by
  have hinf : (OnePoint.infty : OnePoint ℕ) ∈ tailOnePoint N := by
    rintro ⟨m, _, hm⟩
    exact OnePoint.coe_ne_infty m hm
  rw [OnePoint.isOpen_iff_of_mem hinf]
  have hpre : (((↑) : ℕ → OnePoint ℕ) ⁻¹' tailOnePoint N)ᶜ = {m : ℕ | m < N} := by
    ext m
    simp only [tailOnePoint, preimage_compl, compl_compl, mem_preimage,
        OnePoint.coe_injective.mem_set_image, mem_ofPred_eq]
  rw [hpre]
  exact ⟨isClosed_discrete _, (Set.finite_lt_nat N).isCompact⟩

/-- `Space2959` is `H`-Lindelöf (`IsHLindelof Space2959`). -/
lemma isHLindelof_space2959 : IsHLindelof Space2959 := by
  refine ⟨inferInstance, fun 𝒰 h𝒰o h𝒰cov ↦ ?_⟩
  have hcover_pt : ∀ p : Space2959, ∃ G ∈ 𝒰, p ∈ G := fun p ↦ by
    have : p ∈ ⋃₀ 𝒰 := by rw [h𝒰cov]; trivial
    exact mem_sUnion.mp this
  choose G_of hG_mem hG_in using hcover_pt
  let 𝒱₀ : Set (Set Space2959) := Set.range fun b : List Bool ↦ G_of (.inB b)
  have h𝒱₀_sub : 𝒱₀ ⊆ 𝒰 := by
    rintro _ ⟨b, rfl⟩
    exact hG_mem (.inB b)
  have h𝒱₀_cnt : 𝒱₀.Countable := Set.countable_range _
  have hK_nbhd : ∀ q : CompAD, ∃ W : Set CompAD,
      IsOpen W ∧ q ∈ W ∧ toSpace '' W ⊆ closure (G_of (toSpace q)) := by
    intro ⟨x, o⟩
    induction o using OnePoint.rec with
    | infty =>
      obtain ⟨N, hN⟩ := (h𝒰o _ (hG_mem (.inD x))).2 x (hG_in (.inD x))
      refine ⟨cyl x N ×ˢ tailOnePoint N, (isOpen_cyl x N).prod (isOpen_tailOnePoint N),
        ⟨fun _ _ ↦ rfl, by rintro ⟨m, _, hm⟩; exact OnePoint.coe_ne_infty m hm⟩, ?_⟩
      rintro _ ⟨⟨y, o'⟩, ⟨hy, ho'⟩, rfl⟩
      induction o' using OnePoint.rec with
      | coe m =>
        have hm : N ≤ m := by
          by_contra hlt
          push Not at hlt
          exact ho' ⟨m, hlt, rfl⟩
        rw [toSpace_coe, toSpace_infty]
        exact subset_closure (hN (Or.inr (Or.inl ⟨y, m, rfl, hy, hm⟩)))
      | infty =>
        rw [toSpace_infty, toSpace_infty, mem_closure_iff]
        intro O hOo hyO
        obtain ⟨M, hM⟩ := hOo.2 y hyO
        refine ⟨.inA y (max N M), hM (Or.inr (Or.inl ⟨y, max N M, rfl, fun _ _ ↦ rfl,
          le_max_right _ _⟩)), hN (Or.inr (Or.inl ⟨y, max N M, rfl, hy, le_max_left _ _⟩))⟩
    | coe m =>
      let U_A : Set ((ℕ → Bool) × ℕ) := {r | Space2959.inA r.1 r.2 ∈ G_of (.inA x m)}
      have hU_Ao : IsOpen U_A := (h𝒰o _ (hG_mem (.inA x m))).1
      let U_slice : Set (ℕ → Bool) := {y | (y, m) ∈ U_A}
      have hU_sliceo : IsOpen U_slice :=
        hU_Ao.preimage (continuous_id.prodMk continuous_const)
      have hm_open : IsOpen ({(m : OnePoint ℕ)} : Set (OnePoint ℕ)) := by
        simpa using (OnePoint.isOpen_image_coe (s := ({m} : Set ℕ))).mpr (isOpen_discrete _)
      refine ⟨U_slice ×ˢ {(m : OnePoint ℕ)}, hU_sliceo.prod hm_open,
        ⟨hG_in (.inA x m), rfl⟩, ?_⟩
      rintro _ ⟨⟨y, o'⟩, ⟨hy, ho'⟩, rfl⟩
      dsimp only [mem_singleton_iff] at ho'
      subst ho'
      rw [toSpace_coe, toSpace_coe]
      exact subset_closure hy
  choose W hWo hWmem hWcl using hK_nbhd
  have hcovK : (univ : Set CompAD) ⊆ ⋃ q : CompAD, W q :=
    fun q _ ↦ mem_iUnion.mpr ⟨q, hWmem q⟩
  obtain ⟨F, hFcov⟩ := isCompact_univ.elim_finite_subcover W hWo hcovK
  classical
  let 𝒲 : Finset (Set Space2959) := F.image fun q ↦ G_of (toSpace q)
  refine ⟨𝒱₀, 𝒲, h𝒱₀_sub, h𝒱₀_cnt, ?_, ?_⟩
  · intro U hU
    obtain ⟨q, _, rfl⟩ := Finset.mem_image.mp hU
    exact hG_mem (toSpace q)
  · ext p
    simp only [mem_union, mem_sUnion, mem_iUnion, mem_univ, iff_true]
    cases p with
    | inB b =>
      exact Or.inl ⟨G_of (.inB b), ⟨b, rfl⟩, hG_in (.inB b)⟩
    | inA y m =>
      obtain ⟨q, hqF, hqW⟩ := mem_iUnion₂.mp (hFcov (mem_univ (y, (m : OnePoint ℕ))))
      exact Or.inr ⟨G_of (toSpace q), Finset.mem_image_of_mem _ hqF,
        hWcl q ⟨(y, (m : OnePoint ℕ)), hqW, toSpace_coe y m⟩⟩
    | inD x =>
      obtain ⟨q, hqF, hqW⟩ := mem_iUnion₂.mp (hFcov (mem_univ (x, OnePoint.infty)))
      exact Or.inr ⟨G_of (toSpace q), Finset.mem_image_of_mem _ hqF,
        hWcl q ⟨(x, OnePoint.infty), hqW, toSpace_infty x⟩⟩

/-- Proper open filter predicate used for the Zorn extension. -/
def IsProperOpenFilter (ℱ : Set (Set Space2959)) : Prop :=
  (∀ U ∈ ℱ, IsOpen U ∧ U.Nonempty) ∧ univ ∈ ℱ ∧
  (∀ U ∈ ℱ, ∀ V ∈ ℱ, U ∩ V ∈ ℱ) ∧
  (∀ U ∈ ℱ, ∀ V : Set Space2959, IsOpen V → U ⊆ V → V ∈ ℱ)

/-- Tail open filter along `inB (pref x₀ m)` converging to `inD x₀`. -/
def tailFilter (x₀ : ℕ → Bool) : Set (Set Space2959) :=
  {W | IsOpen W ∧ ∃ N : ℕ, ∀ m ≥ N, Space2959.inB (pref x₀ m) ∈ W}

lemma isProperOpenFilter_tailFilter (x₀ : ℕ → Bool) :
    IsProperOpenFilter (tailFilter x₀) := by
  refine ⟨fun W ⟨hWo, N, hN⟩ ↦ ⟨hWo, ⟨_, hN N le_rfl⟩⟩,
    ⟨isOpen_univ, 0, fun _ _ ↦ trivial⟩, ?_, ?_⟩
  · rintro U ⟨hUo, N₁, hN₁⟩ V ⟨hVo, N₂, hN₂⟩
    exact ⟨hUo.inter hVo, max N₁ N₂, fun m hm ↦
      ⟨hN₁ m (le_trans (le_max_left _ _) hm), hN₂ m (le_trans (le_max_right _ _) hm)⟩⟩
  · rintro U ⟨_, N, hN⟩ V hVo hUV
    exact ⟨hVo, N, fun m hm ↦ hUV (hN m hm)⟩

/-- Zorn extension of `tailFilter x₀` to an open ultrafilter on `Space2959`. -/
lemma exists_openUltrafilter_of_tailFilter (x₀ : ℕ → Bool) :
    ∃ P : Set (Set Space2959), tailFilter x₀ ⊆ P ∧ IsOpenUltrafilter P := by
  let S : Set (Set (Set Space2959)) :=
    {ℱ | IsProperOpenFilter ℱ ∧ tailFilter x₀ ⊆ ℱ}
  have hchain : ∀ c ⊆ S, IsChain (· ⊆ ·) c → c.Nonempty →
      ∃ ub ∈ S, ∀ ℱ ∈ c, ℱ ⊆ ub := by
    intro c hcS hch ⟨ℱ₀, hℱ₀c⟩
    refine ⟨⋃₀ c, ⟨⟨?_, ?_, ?_, ?_⟩, ?_⟩, fun ℱ hℱc ↦ subset_sUnion_of_mem hℱc⟩
    · rintro U ⟨ℱ, hℱc, hUℱ⟩
      exact (hcS hℱc).1.1 U hUℱ
    · exact ⟨ℱ₀, hℱ₀c, (hcS hℱ₀c).1.2.1⟩
    · rintro U ⟨ℱ₁, hℱ₁c, hU⟩ V ⟨ℱ₂, hℱ₂c, hV⟩
      rcases hch.total hℱ₁c hℱ₂c with h12 | h21
      · exact ⟨ℱ₂, hℱ₂c, (hcS hℱ₂c).1.2.2.1 U (h12 hU) V hV⟩
      · exact ⟨ℱ₁, hℱ₁c, (hcS hℱ₁c).1.2.2.1 U hU V (h21 hV)⟩
    · rintro U ⟨ℱ, hℱc, hU⟩ V hVo hUV
      exact ⟨ℱ, hℱc, (hcS hℱc).1.2.2.2 U hU V hVo hUV⟩
    · exact subset_trans (hcS hℱ₀c).2 (subset_sUnion_of_mem hℱ₀c)
  obtain ⟨P, hsub, hmax⟩ := zorn_subset_nonempty S hchain (tailFilter x₀)
    ⟨isProperOpenFilter_tailFilter x₀, subset_rfl⟩
  have hPS : P ∈ S := hmax.prop
  refine ⟨P, hsub, hPS.1.1, hPS.1.2.1, hPS.1.2.2.1, hPS.1.2.2.2, ?_⟩
  intro U hUo hmeet
  let P' : Set (Set Space2959) :=
    {W | IsOpen W ∧ ∃ V ∈ P, U ∩ V ⊆ W}
  have hP_sub : P ⊆ P' := fun V hV ↦ ⟨(hPS.1.1 V hV).1, V, hV, inter_subset_right⟩
  have hP'S : P' ∈ S := by
    refine ⟨⟨?_, ?_, ?_, ?_⟩, subset_trans hsub hP_sub⟩
    · rintro W ⟨hWo, V, hV, hsubW⟩
      exact ⟨hWo, (hmeet V hV).mono hsubW⟩
    · exact ⟨isOpen_univ, univ, hPS.1.2.1, subset_univ _⟩
    · rintro W₁ ⟨hW₁o, V₁, hV₁, h1⟩ W₂ ⟨hW₂o, V₂, hV₂, h2⟩
      refine ⟨hW₁o.inter hW₂o, V₁ ∩ V₂, hPS.1.2.2.1 V₁ hV₁ V₂ hV₂, fun p ⟨hpU, hp₁, hp₂⟩ ↦
        ⟨h1 ⟨hpU, hp₁⟩, h2 ⟨hpU, hp₂⟩⟩⟩
    · rintro W₁ ⟨_, V, hV, h1⟩ W₂ hW₂o h12
      exact ⟨hW₂o, V, hV, subset_trans h1 h12⟩
  have heq : P = P' := hmax.eq_of_subset hP'S hP_sub
  rw [heq]
  exact ⟨hUo, univ, hPS.1.2.1, inter_subset_left⟩

/-- `ℕ → Bool` is uncountable. -/
lemma not_countable_cantor : ¬ Countable (ℕ → Bool) := by
  intro h
  obtain ⟨f, hf⟩ := exists_surjective_nat (ℕ → Bool)
  obtain ⟨n, hn⟩ := hf fun k ↦ !(f k k)
  have hfn : f n n = !(f n n) := congrFun hn n
  cases hval : f n n <;> simp [hval] at hfn

/-- **TBE-OP-2959** is false: `Space2959` is `H`-Lindelöf Hausdorff, yet its open cover
`{setA} ∪ { {inB b} } ∪ {nbhdD x 0}` contains no countable `u`-cover. -/
theorem disproved : ¬ QagtPartQ2.BellaHLindelofULindelof := by
  intro h
  let 𝒰 : Set (Set Space2959) :=
    {setA} ∪ Set.range (fun b : List Bool ↦ ({Space2959.inB b} : Set Space2959)) ∪
      Set.range (fun x : ℕ → Bool ↦ nbhdD x 0)
  have h𝒰o : ∀ U ∈ 𝒰, IsOpen U := by
    rintro U ((rfl | ⟨b, rfl⟩) | ⟨x, rfl⟩)
    · exact isOpen_setA
    · exact isOpen_singleton_inB b
    · exact isOpen_nbhdD x 0
  have h𝒰cov : ⋃₀ 𝒰 = univ := by
    ext p
    simp only [mem_sUnion, mem_univ, iff_true]
    cases p with
    | inA y m => exact ⟨setA, Or.inl (Or.inl rfl), ⟨y, m, rfl⟩⟩
    | inB b => exact ⟨{Space2959.inB b}, Or.inl (Or.inr ⟨b, rfl⟩), rfl⟩
    | inD x => exact ⟨nbhdD x 0, Or.inr ⟨x, rfl⟩, mem_nbhdD_self x 0⟩
  obtain ⟨𝒱, h𝒱sub, h𝒱cnt, _, h𝒱ucov⟩ := h Space2959 isHLindelof_space2959 𝒰 h𝒰o h𝒰cov
  have hinj : Function.Injective (fun x : ℕ → Bool ↦ nbhdD x 0) := by
    intro x₁ x₂ heq
    have hmem : Space2959.inD x₁ ∈ nbhdD x₂ 0 := by
      have h1 : Space2959.inD x₁ ∈ nbhdD x₁ 0 := mem_nbhdD_self x₁ 0
      simpa only [heq] using h1
    rcases hmem with h1 | ⟨_, _, h1, _⟩ | ⟨_, h1, _⟩
    · injection h1
    · cases h1
    · cases h1
  have hEcnt : {x : ℕ → Bool | nbhdD x 0 ∈ 𝒱}.Countable :=
    h𝒱cnt.preimage hinj
  have hex : ∃ x₀ : ℕ → Bool, nbhdD x₀ 0 ∉ 𝒱 := by
    by_contra hall
    push Not at hall
    have huniv : (univ : Set (ℕ → Bool)).Countable := by
      have : (univ : Set (ℕ → Bool)) = {x | nbhdD x 0 ∈ 𝒱} := by ext x; simp only [mem_univ,
          mem_ofPred_eq, hall x]
      rw [this]; exact hEcnt
    exact not_countable_cantor (countable_univ_iff.mp huniv)
  obtain ⟨x₀, hx₀⟩ := hex
  obtain ⟨P, htail, hPultra⟩ := exists_openUltrafilter_of_tailFilter x₀
  have hconv : OpenUltrafilterConvergesTo P (.inD x₀) := by
    intro W hWo hx₀W
    obtain ⟨N, hN⟩ := hWo.2 x₀ hx₀W
    exact htail ⟨hWo, N, fun m hm ↦ hN (Or.inr (Or.inr ⟨m, rfl, hm⟩))⟩
  obtain ⟨V, hV𝒱, hVP⟩ := h𝒱ucov P (.inD x₀) hPultra hconv
  rcases h𝒱sub hV𝒱 with (rfl | ⟨b, rfl⟩) | ⟨x, rfl⟩
  · have hBP : setB ∈ P := htail ⟨isOpen_setB, 0, fun m _ ↦ ⟨pref x₀ m, trivial, rfl⟩⟩
    obtain ⟨p, hpA, hpB⟩ := (hPultra.1 _ (hPultra.2.2.1 _ hVP _ hBP)).2
    rcases hpA with ⟨y, m, rfl⟩
    rcases hpB with ⟨b, _, hb⟩
    cases hb
  · let T : Set Space2959 := Space2959.inB '' {s : List Bool | s ≠ b}
    have hTP : T ∈ P := htail ⟨isOpen_setOf_inB _, b.length + 1, fun m hm ↦ by
      refine ⟨pref x₀ m, ?_, rfl⟩
      intro heq
      have hlen := congrArg List.length heq
      rw [pref_length] at hlen
      omega⟩
    obtain ⟨p, hpb, hpT⟩ := (hPultra.1 _ (hPultra.2.2.1 _ hVP _ hTP)).2
    rw [mem_singleton_iff] at hpb
    subst hpb
    rcases hpT with ⟨s, hsne, hs⟩
    injection hs with hsb
    exact hsne hsb
  · have hne : x ≠ x₀ := fun heq ↦ hx₀ (heq ▸ hV𝒱)
    have hexk : ∃ k : ℕ, x k ≠ x₀ k := by
      by_contra hall; push Not at hall; exact hne (funext hall)
    obtain ⟨k, hk⟩ := hexk
    let T : Set Space2959 := Space2959.inB '' {s : List Bool | ∃ m ≥ k + 1, s = pref x₀ m}
    have hTP : T ∈ P := htail ⟨isOpen_setOf_inB _, k + 1, fun m hm ↦
      ⟨pref x₀ m, ⟨m, hm, rfl⟩, rfl⟩⟩
    obtain ⟨p, hpU, hpT⟩ := (hPultra.1 _ (hPultra.2.2.1 _ hVP _ hTP)).2
    rcases hpT with ⟨_, ⟨m, hm, rfl⟩, rfl⟩
    rcases hpU with h1 | ⟨_, _, h1, _⟩ | ⟨m', h1, _⟩
    · cases h1
    · cases h1
    · injection h1 with hpref
      exact hk (pref_eq_imp hpref.symm (Nat.lt_of_lt_of_le (Nat.lt_succ_self k) hm))

end TopologyByExample.OpenProblems.Solutions.TbeOp2959

end
end _Consolidated_004

-- Source: TbeOp3127.lean
section _Consolidated_005

/-!
# TBE-OP-3127: Monotone Sokolov property of the `ω`-modification of `α + 1`

We prove `QagtPartQ2.TkachukOrdinalSuccOmegaModMonotonicallySokolov` (Tkachuk, *Sixteen years
of `C_p`-theory*, QAGT 35(1), Problem 54, p. 29): for every ordinal `α : Ordinal.{0}`, the
`ω`-modification `(Set.Iic α, omegaModTopology (Set.Iic α))` is monotonically Sokolov.

## Proof Overview

Let `X = Set.Iic α` with the order subspace topology, and `τ_ω = omegaModTopology X`.
For `lo : Option X` and `hi : X`, define the half-open/closed clopen interval
`ordInt lo hi`: `[0, hi]` when `lo = none` and `(c, hi]` when `lo = some c`.

1. **Local basis of `τ_ω` and `T35Space`:** Every point `p : X` is either isolated in `τ_ω`
   (which occurs when `p = 0`, `p` is a successor, or `p` has countable cofinality) or has
   uncountable cofinality, in which case every `τ_ω`-open neighborhood of `p` contains a clopen
   interval `ordInt (some γ) p` for some `γ < p`. Consequently `(X, τ_ω)` is Hausdorff and
   zero-dimensional, hence `T35Space`.
2. **Well-founded induction on `hi : X`:** For every interval `S = ordInt lo hi`, we construct
   ambient `τ_ω`-continuous retractions `r^S(ℱ)` preserving each `F ∈ ℱ` and a countable,
   monotone, `ω`-continuous range-superset operator `D^S(ℱ)` on countable `τ_ω`-closed families `ℱ`:
   - If `hi ∉ S`, `S = ∅` is trivial.
   - If `{hi}` is `τ_ω`-open:
     - `hi = 0` gives `S = {hi}` (trivial);
     - `hi = δ + 1` splits `S = ordInt lo δ ∪ {hi}`;
     - `hi` limit of countable cofinality splits `S` into `{hi}` plus a fixed countable family
       of disjoint `X`-clopen intervals below `hi` independent of `ℱ`.
   - If `{hi}` is not `τ_ω`-open: fix once for each `τ_ω`-closed `F ∌ hi` an ordinal `b F < hi`
     with `ordInt (some (b F)) hi ⊆ Fᶜ` (with `b F ≥ c` if `lo = some c`). For countable `ℱ`,
     enumerating `{F ∈ ℱ | hi ∉ F}` as `e` and taking running maxima `M j = max_{i ≤ j} b (e i)`
     partitions `S` into the `τ_ω`-open set `G = S ∩ ⋂ j, ordInt (some (b (e j))) hi` (retracted
     to `hi`) and pairwise disjoint `X`-clopen intervals `ordInt lo (M 0)`,
     `ordInt (some (M j)) (M (j + 1))` with endpoints drawn from `{lo} ∪ {some (b F)}` and `{b F}`.
     The union of `D` over all such endpoint pairs is countable, monotone, and `ω`-continuous.
3. Applying the induction to `S = ordInt none ⟨α, le_rfl⟩ = univ` with `N(ℱ) = { {c} | c ∈ D(ℱ) }`
   proves `IsMonotonicallySokolovSpace`.

This formalization was generated with Gemini 4 Neon in Antigravity and submitted by
Evgenii Pavlov. Codex prepared the submission.
-/

@[expose] public section

namespace TopologyByExample.OpenProblems.Solutions.TbeOp3127

open TopologyByExample TopologyByExample.OpenProblems TopologyByExample.OpenProblems.QagtPartQ2
open Set Topology Filter

section OrdinalIntervals

variable {α : Ordinal.{0}}

/-- Clopen interval `[0, hi]` (for `lo = none`) or `(c, hi]` (for `lo = some c`) in `Set.Iic α`. -/
def ordInt (lo : Option (Set.Iic α)) (hi : Set.Iic α) : Set (Set.Iic α) :=
  match lo with
  | none => {x | x ≤ hi}
  | some c => {x | c < x ∧ x ≤ hi}

lemma isClopen_Iic_sub (hi : Set.Iic α) : IsClopen {x : Set.Iic α | x ≤ hi} := by
  refine ⟨?_, ?_⟩
  · have heq : {x : Set.Iic α | x ≤ hi} = Subtype.val ⁻¹' Set.Iic hi.val := rfl
    rw [heq]
    exact isClosed_Iic.preimage continuous_subtypeVal
  · have heq : {x : Set.Iic α | x ≤ hi} = Subtype.val ⁻¹' Set.Iio (Order.succ hi.val) := by
      ext x
      exact (Order.lt_succ_iff (a := x.val) (b := hi.val)).symm
    rw [heq]
    exact isOpen_Iio.preimage continuous_subtypeVal

lemma isClopen_ordInt (lo : Option (Set.Iic α)) (hi : Set.Iic α) :
    IsClopen (ordInt lo hi) := by
  cases lo with
  | none => exact isClopen_Iic_sub hi
  | some c =>
    have heq : ordInt (some c) hi = {x : Set.Iic α | x ≤ hi} \ {x : Set.Iic α | x ≤ c} := by
      ext x
      simp only [ordInt, Set.mem_sdiff, mem_ofPred_eq, not_le]
      exact and_comm
    rw [heq]
    exact (isClopen_Iic_sub hi).diff (isClopen_Iic_sub c)

lemma omegaModTopology_le_sub :
    omegaModTopology (Set.Iic α) ≤ (inferInstance : TopologicalSpace (Set.Iic α)) := by
  intro U hU
  exact TopologicalSpace.isOpen_generateFrom_of_mem hU.isGδ

lemma isClopen_omega_iInter_ordInt {I : ℕ → Set (Set.Iic α)} (hI : ∀ n, IsClopen (I n)) :
    @IsClopen (Set.Iic α) (omegaModTopology (Set.Iic α)) (⋂ n, I n) := by
  refine ⟨?_, ?_⟩
  · have hc : IsClosed (⋂ n, I n) := isClosed_iInter fun n ↦ (hI n).isClosed
    exact (@isOpen_compl_iff (Set.Iic α) _ (omegaModTopology (Set.Iic α))).mp
      (omegaModTopology_le_sub _ hc.isOpen_compl)
  · exact TopologicalSpace.isOpen_generateFrom_of_mem
      (IsGδ.iInter_of_isOpen fun n ↦ (hI n).isOpen)

/-- Every open neighborhood of a limit ordinal `p : Set.Iic α` in the order topology contains
some interval `ordInt (some γ) p` with `γ < p`. -/
lemma exists_ordInt_subset_open_of_limit {p : Set.Iic α} (hp : Order.IsSuccLimit p.val)
    {U : Set (Set.Iic α)} (hUo : IsOpen U) (hpU : p ∈ U) :
    ∃ γ : Set.Iic α, γ < p ∧ ordInt (some γ) p ⊆ U := by
  rw [isOpen_induced_iff] at hUo
  obtain ⟨V, hVo, rfl⟩ := hUo
  have hVnhds : V ∈ 𝓝 p.val := hVo.mem_nhds hpU
  obtain ⟨a, b, ⟨ha, hb⟩, hIoo⟩ := (mem_nhds_iff_exists_Ioo_subset' ⟨0, hp.bot_lt⟩
    ⟨Order.succ p.val, Order.lt_succ p.val⟩).mp hVnhds
  let γ : Set.Iic α := ⟨a, le_of_lt (lt_of_lt_of_le ha p.prop)⟩
  refine ⟨γ, ha, fun x hx ↦ hIoo ⟨hx.1, lt_of_le_of_lt hx.2 hb⟩⟩

/-- Every `omegaModTopology`-open neighborhood of `p` contains a `G_δ` neighborhood of `p`. -/
lemma exists_isGδ_mem_subset_omegaOpen {U : Set (Set.Iic α)}
    (hU : @IsOpen (Set.Iic α) (omegaModTopology (Set.Iic α)) U) {p : Set.Iic α} (hpU : p ∈ U) :
    ∃ G : Set (Set.Iic α), IsGδ G ∧ p ∈ G ∧ G ⊆ U := by
  induction hU with
  | basic s hs => exact ⟨s, hs, hpU, subset_rfl⟩
  | univ => exact ⟨univ, IsGδ.univ, trivial, subset_rfl⟩
  | inter s t _ _ ihs iht =>
    obtain ⟨G₁, hG₁, hp₁, hsub₁⟩ := ihs hpU.1
    obtain ⟨G₂, hG₂, hp₂, hsub₂⟩ := iht hpU.2
    exact ⟨G₁ ∩ G₂, hG₁.inter hG₂, ⟨hp₁, hp₂⟩, inter_subset_inter hsub₁ hsub₂⟩
  | sUnion S _ ih =>
    obtain ⟨s, hsS, hps⟩ := hpU
    obtain ⟨G, hG, hpG, hsub⟩ := ih s hsS hps
    exact ⟨G, hG, hpG, subset_trans hsub (subset_sUnion_of_mem hsS)⟩

/-- If `p : Set.Iic α` is a limit ordinal and `{p}` is open in `omegaModTopology`, then `p` has
a monotone cofinal sequence `d : ℕ → Set.Iic α` strictly below `p`. -/
lemma exists_cofinal_seq_of_isOpen_singleton {p : Set.Iic α} (hp : Order.IsSuccLimit p.val)
    (hopen : @IsOpen (Set.Iic α) (omegaModTopology (Set.Iic α)) {p}) :
    ∃ c : ℕ → Set.Iic α, (∀ n, c n < p) ∧ Monotone c ∧ ∀ x : Set.Iic α, x < p → ∃ n, x ≤ c n := by
  obtain ⟨G, hG, hpG, hGsub⟩ := exists_isGδ_mem_subset_omegaOpen hopen rfl
  obtain ⟨U, hUo, rfl⟩ := isGδ_iff_eq_iInter_nat.mp hG
  have hex : ∀ n, ∃ γ : Set.Iic α, γ < p ∧ ordInt (some γ) p ⊆ U n :=
    fun n ↦ exists_ordInt_subset_open_of_limit hp (hUo n) (mem_iInter.mp hpG n)
  choose γ hγlt hγsub using hex
  let c : ℕ → Set.Iic α := fun n ↦ Nat.rec (γ 0) (fun k acc ↦ max acc (γ (k + 1))) n
  have hclt : ∀ n, c n < p := by
    intro n
    induction n with
    | zero => exact hγlt 0
    | succ k ih => exact max_lt ih (hγlt (k + 1))
  have hcmono : Monotone c := by
    refine monotone_nat_of_le_succ fun k ↦ ?_
    exact le_max_left (c k) (γ (k + 1))
  have hγle : ∀ n, γ n ≤ c n := by
    intro n
    cases n with
    | zero => exact le_rfl
    | succ k => exact le_max_right (c k) (γ (k + 1))
  refine ⟨c, hclt, hcmono, fun x hxp ↦ ?_⟩
  by_contra hall
  push Not at hall
  have hxG : x ∈ ⋂ n, U n := mem_iInter.mpr fun n ↦
    hγsub n ⟨lt_of_le_of_lt (hγle n) (hall n), le_of_lt hxp⟩
  exact ne_of_lt hxp (hGsub hxG)

/-- If `{p}` is not open in `omegaModTopology`, then `p` is a limit ordinal and every
`omegaModTopology`-open neighborhood of `p` contains `ordInt (some γ) p` for some `γ < p`. -/
lemma exists_ordInt_subset_omegaOpen_of_not_isOpen_singleton {p : Set.Iic α}
    (hnotopen : ¬ @IsOpen (Set.Iic α) (omegaModTopology (Set.Iic α)) {p})
    {U : Set (Set.Iic α)} (hU : @IsOpen (Set.Iic α) (omegaModTopology (Set.Iic α)) U)
    (hpU : p ∈ U) :
    ∃ γ : Set.Iic α, γ < p ∧ ordInt (some γ) p ⊆ U := by
  have hplim : Order.IsSuccLimit p.val := by
    rcases Ordinal.zero_or_succ_or_isSuccLimit p.val with h0 | ⟨δ, hδ⟩ | hlim
    · exfalso
      have heq : ({p} : Set (Set.Iic α)) = {x | x ≤ p} := by
        ext x
        simp only [mem_singleton_iff, mem_ofPred_eq]
        constructor
        · rintro rfl; exact le_rfl
        · intro hxp
          have hle : x.val ≤ 0 := h0 ▸ (show x.val ≤ p.val from hxp)
          exact Subtype.ext (le_antisymm hle (bot_le : 0 ≤ x.val) |>.trans h0.symm)
      exact hnotopen (omegaModTopology_le_sub _ (heq ▸ (isClopen_Iic_sub p).isOpen))
    · exfalso
      let γ : Set.Iic α := ⟨δ, le_of_lt (lt_of_lt_of_le (hδ ▸ Order.lt_succ δ) p.prop)⟩
      have heq : ({p} : Set (Set.Iic α)) = ordInt (some γ) p := by
        ext x
        simp only [mem_singleton_iff, ordInt, mem_ofPred_eq]
        constructor
        · rintro rfl
          exact ⟨show δ < x.val from hδ ▸ Order.lt_succ δ, le_rfl⟩
        · rintro ⟨h1, h2⟩
          have hge : Order.succ δ ≤ x.val := Order.succ_le_of_lt h1
          exact Subtype.ext (le_antisymm h2 (hδ.symm ▸ hge))
      exact hnotopen (omegaModTopology_le_sub _ (heq ▸ (isClopen_ordInt (some γ) p).isOpen))
    · exact hlim
  obtain ⟨G, hG, hpG, hGsub⟩ := exists_isGδ_mem_subset_omegaOpen hU hpU
  obtain ⟨V, hVo, rfl⟩ := isGδ_iff_eq_iInter_nat.mp hG
  have hex : ∀ n, ∃ γ : Set.Iic α, γ < p ∧ ordInt (some γ) p ⊆ V n :=
    fun n ↦ exists_ordInt_subset_open_of_limit hplim (hVo n) (mem_iInter.mp hpG n)
  choose γ hγlt hγsub using hex
  let g : Ordinal.{0} := ⨆ n : ℕ, (γ n).val
  have hgle : g ≤ p.val := ciSup_le fun n ↦ le_of_lt (hγlt n)
  have hglt : g < p.val := by
    refine lt_of_le_of_ne hgle ?_
    intro hgeq
    have hsing : ({p} : Set (Set.Iic α)) = ⋂ n : ℕ, ordInt (some (γ n)) p := by
      ext x
      simp only [mem_singleton_iff, mem_iInter, ordInt, mem_ofPred_eq]
      constructor
      · rintro rfl n
        exact ⟨hγlt n, le_rfl⟩
      · intro hx
        have hxge : g ≤ x.val := ciSup_le fun n ↦ le_of_lt (hx n).1
        exact Subtype.ext (le_antisymm (hx 0).2 (hgeq ▸ hxge))
    have hopen : @IsOpen (Set.Iic α) (omegaModTopology (Set.Iic α)) {p} := by
      rw [hsing]
      exact (isClopen_omega_iInter_ordInt fun n ↦ isClopen_ordInt (some (γ n)) p).2
    exact hnotopen hopen
  let γ0 : Set.Iic α := ⟨g, le_of_lt (lt_of_lt_of_le hglt p.prop)⟩
  refine ⟨γ0, hglt, fun x hx ↦ hGsub (mem_iInter.mpr fun n ↦ hγsub n ⟨?_, hx.2⟩)⟩
  have hle : (γ n).val ≤ g := le_ciSup Ordinal.bddAbove_of_small n
  exact lt_of_le_of_lt hle hx.1

/-- `(Set.Iic α, omegaModTopology (Set.Iic α))` is `T35Space`. -/
lemma t35Space_omegaMod_Iic :
    @T35Space (Set.Iic α) (omegaModTopology (Set.Iic α)) := by
  have hT2 : @T2Space (Set.Iic α) (omegaModTopology (Set.Iic α)) :=
    t2Space_antitone omegaModTopology_le_sub inferInstance
  have hT1 : @T1Space (Set.Iic α) (omegaModTopology (Set.Iic α)) :=
    @T2Space.t1Space _ (omegaModTopology (Set.Iic α)) hT2
  have hT0 : @T0Space (Set.Iic α) (omegaModTopology (Set.Iic α)) :=
    @T1Space.t0Space _ (omegaModTopology (Set.Iic α)) hT1
  have hCR : @CompletelyRegularSpace (Set.Iic α) (omegaModTopology (Set.Iic α)) := by
    refine @CompletelyRegularSpace.mk _ (omegaModTopology (Set.Iic α)) ?_
    intro p F hFc hpF
    have hclopen : ∃ H : Set (Set.Iic α),
        @IsClopen (Set.Iic α) (omegaModTopology (Set.Iic α)) H ∧ p ∈ H ∧ H ⊆ Fᶜ := by
      by_cases hopen : @IsOpen (Set.Iic α) (omegaModTopology (Set.Iic α)) {p}
      · refine ⟨{p}, ⟨@isClosed_singleton _ (omegaModTopology (Set.Iic α)) hT1 p, hopen⟩,
          rfl, singleton_subset_iff.mpr hpF⟩
      · obtain ⟨γ, hγlt, hsub⟩ := exists_ordInt_subset_omegaOpen_of_not_isOpen_singleton hopen
          ((@isOpen_compl_iff _ F (omegaModTopology (Set.Iic α))).mpr hFc) hpF
        have hHcl : IsClopen (ordInt (some γ) p) := isClopen_ordInt (some γ) p
        refine ⟨ordInt (some γ) p, ⟨?_, omegaModTopology_le_sub _ hHcl.isOpen⟩,
          ⟨hγlt, le_rfl⟩, hsub⟩
        exact (@isOpen_compl_iff _ _ (omegaModTopology (Set.Iic α))).mp
          (omegaModTopology_le_sub _ hHcl.isClosed.isOpen_compl)
    obtain ⟨H, hHcl, hpH, hHsub⟩ := hclopen
    classical
    let f : Set.Iic α → unitInterval := fun y ↦ if y ∈ H then 0 else 1
    have hfcont : @Continuous (Set.Iic α) unitInterval (omegaModTopology (Set.Iic α)) _ f := by
      rw [@continuous_def _ unitInterval (omegaModTopology (Set.Iic α)) _]
      intro U _
      have heq : f ⁻¹' U = (if (0 : unitInterval) ∈ U then H else ∅) ∪
          (if (1 : unitInterval) ∈ U then Hᶜ else ∅) := by
        ext y
        by_cases hyH : y ∈ H <;> simp [f, hyH]
      rw [heq]
      refine @IsOpen.union _ _ _ (omegaModTopology (Set.Iic α)) ?_ ?_
      · split_ifs
        · exact hHcl.2
        · exact @isOpen_empty _ (omegaModTopology (Set.Iic α))
      · split_ifs
        · exact (@isOpen_compl_iff _ H (omegaModTopology (Set.Iic α))).mpr hHcl.1
        · exact @isOpen_empty _ (omegaModTopology (Set.Iic α))
    refine ⟨f, hfcont, by simp only [hpH, ↓reduceIte, f], fun y hyF ↦ ?_⟩
    have hyH : y ∉ H := fun hy ↦ hHsub hy hyF
    simp only [hyH, ↓reduceIte, Pi.one_apply, f]
  exact @T35Space.mk _ (omegaModTopology (Set.Iic α)) hT0 hCR

end OrdinalIntervals

section MonotoneSokolovInduction

variable {α : Ordinal.{0}}

/-- Ambient monotone Sokolov retraction and range-superset data on `S ⊆ Set.Iic α`. -/
def HasMonoSokolovData (S : Set (Set.Iic α)) : Prop :=
  ∃ (r : Set (Set (Set.Iic α)) → Set.Iic α → Set.Iic α)
    (D : Set (Set (Set.Iic α)) → Set (Set.Iic α)),
    (∀ ℱ : Set (Set (Set.Iic α)), ℱ.Countable →
      (∀ F ∈ ℱ, @IsClosed (Set.Iic α) (omegaModTopology (Set.Iic α)) F) →
      (∀ x ∈ S, @ContinuousAt (Set.Iic α) (Set.Iic α)
        (omegaModTopology (Set.Iic α)) (omegaModTopology (Set.Iic α)) (r ℱ) x) ∧
      (∀ x ∈ S, r ℱ x ∈ S) ∧
      (∀ x ∈ S, r ℱ (r ℱ x) = r ℱ x) ∧
      (∀ F ∈ ℱ, ∀ x ∈ F ∩ S, r ℱ x ∈ F) ∧
      (D ℱ).Countable ∧ (∀ x ∈ S, r ℱ x ∈ D ℱ)) ∧
    (∀ ℱ₁ ℱ₂ : Set (Set (Set.Iic α)), ℱ₁.Countable → ℱ₂.Countable →
      (∀ F ∈ ℱ₁, @IsClosed (Set.Iic α) (omegaModTopology (Set.Iic α)) F) →
      (∀ F ∈ ℱ₂, @IsClosed (Set.Iic α) (omegaModTopology (Set.Iic α)) F) →
      ℱ₁ ⊆ ℱ₂ → D ℱ₁ ⊆ D ℱ₂) ∧
    (∀ ℱ : ℕ → Set (Set (Set.Iic α)), Monotone ℱ →
      (∀ n, (ℱ n).Countable ∧ ∀ F ∈ ℱ n, @IsClosed (Set.Iic α) (omegaModTopology (Set.Iic α)) F) →
      D (⋃ n, ℱ n) = ⋃ n, D (ℱ n))

lemma hasMonoSokolovData_empty : HasMonoSokolovData (∅ : Set (Set.Iic α)) := by
  refine ⟨fun _ x ↦ x, fun _ ↦ ∅, ?_, fun _ _ _ _ _ _ _ ↦ subset_rfl, fun _ _ _ ↦ by simp⟩
  intro _ _ _
  exact ⟨fun _ h ↦ h.elim, fun _ h ↦ h.elim, fun _ h ↦ h.elim,
    fun _ _ _ h ↦ h.2.elim, countable_empty, fun _ h ↦ h.elim⟩

lemma hasMonoSokolovData_singleton (p : Set.Iic α) :
    HasMonoSokolovData ({p} : Set (Set.Iic α)) := by
  refine ⟨fun _ _ ↦ p, fun _ ↦ {p}, ?_, fun _ _ _ _ _ _ _ ↦ subset_rfl, fun _ _ _ ↦ by simp⟩
  intro _ _ _
  refine ⟨fun x _ ↦ @continuousAt_const _ _ (omegaModTopology (Set.Iic α))
      (omegaModTopology (Set.Iic α)) x p,
    fun _ _ ↦ rfl, fun _ _ ↦ rfl, fun _ _ _ ⟨hxF, hxp⟩ ↦ hxp ▸ hxF,
    countable_singleton p, fun _ _ ↦ rfl⟩

/-- Gluing `HasMonoSokolovData` across a countable pairwise disjoint `τ_ω`-open partition. -/
lemma hasMonoSokolovData_of_countable_open_partition {ι : Type*} [Countable ι]
    {S : Set (Set.Iic α)} {P : ι → Set (Set.Iic α)}
    (hPo : ∀ i, @IsOpen (Set.Iic α) (omegaModTopology (Set.Iic α)) (P i))
    (hPdisj : Pairwise fun i j ↦ Disjoint (P i) (P j))
    (hPcov : ⋃ i, P i = S)
    (hPdata : ∀ i, HasMonoSokolovData (P i)) :
    HasMonoSokolovData S := by
  classical
  choose rP DP hPmain hPmono hPcont using hPdata
  let r : Set (Set (Set.Iic α)) → Set.Iic α → Set.Iic α := fun ℱ x ↦
    if hx : ∃ i, x ∈ P i then rP hx.choose ℱ x else x
  let D : Set (Set (Set.Iic α)) → Set (Set.Iic α) := fun ℱ ↦ ⋃ i, DP i ℱ
  have hr_eq : ∀ (ℱ : Set (Set (Set.Iic α))) (i : ι) {x : Set.Iic α},
      x ∈ P i → r ℱ x = rP i ℱ x := by
    intro ℱ i x hxi
    have hex : ∃ j, x ∈ P j := ⟨i, hxi⟩
    dsimp only [r]
    simp only [hex, ↓reduceDIte]
    have heq : hex.choose = i := by
      by_contra hne
      exact Set.disjoint_left.mp (hPdisj hne) hex.choose_spec hxi
    rw [heq]
  refine ⟨r, D, ?_, ?_, ?_⟩
  · intro ℱ hℱcnt hℱcl
    refine ⟨?_, ?_, ?_, ?_, ?_, ?_⟩
    · intro x hxS
      obtain ⟨i, hxi⟩ := mem_iUnion.mp (hPcov.symm ▸ hxS)
      have hev : r ℱ =ᶠ[@nhds _ (omegaModTopology (Set.Iic α)) x] rP i ℱ :=
        Filter.eventually_of_mem
          (@IsOpen.mem_nhds _ (omegaModTopology (Set.Iic α)) _ _ (hPo i) hxi)
          fun y hy ↦ hr_eq ℱ i hy
      exact @ContinuousAt.congr _ _ (omegaModTopology (Set.Iic α)) (omegaModTopology (Set.Iic α))
        (rP i ℱ) x (r ℱ) ((hPmain i ℱ hℱcnt hℱcl).1 x hxi) hev.symm
    · intro x hxS
      obtain ⟨i, hxi⟩ := mem_iUnion.mp (hPcov.symm ▸ hxS)
      rw [hr_eq ℱ i hxi, ← hPcov]
      exact mem_iUnion.mpr ⟨i, (hPmain i ℱ hℱcnt hℱcl).2.1 x hxi⟩
    · intro x hxS
      obtain ⟨i, hxi⟩ := mem_iUnion.mp (hPcov.symm ▸ hxS)
      have hrx : rP i ℱ x ∈ P i := (hPmain i ℱ hℱcnt hℱcl).2.1 x hxi
      rw [hr_eq ℱ i hxi, hr_eq ℱ i hrx]
      exact (hPmain i ℱ hℱcnt hℱcl).2.2.1 x hxi
    · intro F hFℱ x ⟨hxF, hxS⟩
      obtain ⟨i, hxi⟩ := mem_iUnion.mp (hPcov.symm ▸ hxS)
      rw [hr_eq ℱ i hxi]
      exact (hPmain i ℱ hℱcnt hℱcl).2.2.2.1 F hFℱ x ⟨hxF, hxi⟩
    · exact countable_iUnion fun i ↦ (hPmain i ℱ hℱcnt hℱcl).2.2.2.2.1
    · intro x hxS
      obtain ⟨i, hxi⟩ := mem_iUnion.mp (hPcov.symm ▸ hxS)
      rw [hr_eq ℱ i hxi]
      exact mem_iUnion.mpr ⟨i, (hPmain i ℱ hℱcnt hℱcl).2.2.2.2.2 x hxi⟩
  · intro ℱ₁ ℱ₂ h1c h2c h1cl h2cl h12
    exact iUnion_mono fun i ↦ hPmono i ℱ₁ ℱ₂ h1c h2c h1cl h2cl h12
  · intro ℱ hmono hℱ
    ext x
    simp only [D, mem_iUnion]
    constructor
    · rintro ⟨i, hxi⟩
      rw [hPcont i ℱ hmono hℱ] at hxi
      obtain ⟨m, hxm⟩ := mem_iUnion.mp hxi
      exact ⟨m, i, hxm⟩
    · rintro ⟨m, i, hxm⟩
      refine ⟨i, ?_⟩
      rw [hPcont i ℱ hmono hℱ]
      exact mem_iUnion.mpr ⟨m, hxm⟩

/-- Endpoint pairs `(lo', d)` generated by a fixed choice function `b : Set (Set.Iic α) → Set.Iic α`
on a family `ℱ`. -/
def subInts (lo : Option (Set.Iic α)) (hi : Set.Iic α) (b : Set (Set.Iic α) → Set.Iic α)
    (ℱ : Set (Set (Set.Iic α))) : Set (Option (Set.Iic α) × Set.Iic α) :=
  {q | (∃ F ∈ ℱ, hi ∉ F ∧ q.2 = b F) ∧
       (q.1 = lo ∨ ∃ F' ∈ ℱ, hi ∉ F' ∧ q.1 = some (b F'))}

lemma subInts_countable {lo : Option (Set.Iic α)} {hi : Set.Iic α}
    {b : Set (Set.Iic α) → Set.Iic α} {ℱ : Set (Set (Set.Iic α))} (hℱ : ℱ.Countable) :
    (subInts lo hi b ℱ).Countable := by
  have h1 : ({lo} ∪ (fun F ↦ some (b F)) '' ℱ).Countable :=
    (countable_singleton lo).union (hℱ.image _)
  have h2 : (b '' ℱ).Countable := hℱ.image _
  refine (h1.prod h2).mono ?_
  rintro ⟨lo', d⟩ ⟨⟨F, hF, _, rfl⟩, hlo'⟩
  refine Set.mem_prod.mpr ⟨?_, ⟨F, hF, rfl⟩⟩
  rcases hlo' with rfl | ⟨F', hF', _, rfl⟩
  · exact Or.inl rfl
  · exact Or.inr ⟨F', hF', rfl⟩

lemma subInts_mono {lo : Option (Set.Iic α)} {hi : Set.Iic α}
    {b : Set (Set.Iic α) → Set.Iic α} {ℱ₁ ℱ₂ : Set (Set (Set.Iic α))} (h12 : ℱ₁ ⊆ ℱ₂) :
    subInts lo hi b ℱ₁ ⊆ subInts lo hi b ℱ₂ := by
  rintro q ⟨⟨F, hF, hhiF, hd⟩, hlo'⟩
  refine ⟨⟨F, h12 hF, hhiF, hd⟩, ?_⟩
  rcases hlo' with h | ⟨F', hF', hhiF', hlo'⟩
  · exact Or.inl h
  · exact Or.inr ⟨F', h12 hF', hhiF', hlo'⟩

lemma subInts_iUnion {lo : Option (Set.Iic α)} {hi : Set.Iic α}
    {b : Set (Set.Iic α) → Set.Iic α} {ℱ : ℕ → Set (Set (Set.Iic α))} (hmono : Monotone ℱ) :
    subInts lo hi b (⋃ n, ℱ n) = ⋃ n, subInts lo hi b (ℱ n) := by
  ext q
  constructor
  · rintro ⟨⟨F, hF, hhiF, hd⟩, hlo'⟩
    obtain ⟨n₁, hn₁⟩ := mem_iUnion.mp hF
    rcases hlo' with h | ⟨F', hF', hhiF', hlo'⟩
    · exact mem_iUnion.mpr ⟨n₁, ⟨F, hn₁, hhiF, hd⟩, Or.inl h⟩
    · obtain ⟨n₂, hn₂⟩ := mem_iUnion.mp hF'
      exact mem_iUnion.mpr ⟨max n₁ n₂,
        ⟨F, hmono (le_max_left _ _) hn₁, hhiF, hd⟩,
        Or.inr ⟨F', hmono (le_max_right _ _) hn₂, hhiF', hlo'⟩⟩
  · intro hq
    obtain ⟨n, hn⟩ := mem_iUnion.mp hq
    exact subInts_mono (subset_iUnion ℱ n) hn

lemma exists_min_nat {p : ℕ → Prop} (h : ∃ n, p n) : ∃ n, p n ∧ ∀ k < n, ¬ p k := by
  classical
  exact ⟨Nat.find h, Nat.find_spec h, fun k hk ↦ Nat.find_min h hk⟩

/-- Construction of a single retraction on `ordInt lo hi` in the uncountable-cofinality case. -/
lemma exists_retraction_uncountable_cf
    {lo : Option (Set.Iic α)} {hi : Set.Iic α} {b : Set (Set.Iic α) → Set.Iic α}
    {rQ : Option (Set.Iic α) × Set.Iic α → Set (Set (Set.Iic α)) → Set.Iic α → Set.Iic α}
    {DQ : Option (Set.Iic α) × Set.Iic α → Set (Set (Set.Iic α)) → Set (Set.Iic α)}
    (hhiS : hi ∈ ordInt lo hi)
    (hb_lt : ∀ F, b F < hi)
    (hb_lo : ∀ c, lo = some c → ∀ F, c ≤ b F)
    (hb_sub : ∀ F, (@IsClosed (Set.Iic α) (omegaModTopology (Set.Iic α)) F ∧ hi ∉ F) →
      ordInt (some (b F)) hi ⊆ Fᶜ)
    (hQspec : ∀ q : Option (Set.Iic α) × Set.Iic α, q.2 < hi →
      ∀ ℱ : Set (Set (Set.Iic α)), ℱ.Countable →
        (∀ F ∈ ℱ, @IsClosed (Set.Iic α) (omegaModTopology (Set.Iic α)) F) →
        (∀ x ∈ ordInt q.1 q.2, @ContinuousAt (Set.Iic α) (Set.Iic α)
          (omegaModTopology (Set.Iic α)) (omegaModTopology (Set.Iic α)) (rQ q ℱ) x) ∧
        (∀ x ∈ ordInt q.1 q.2, rQ q ℱ x ∈ ordInt q.1 q.2) ∧
        (∀ x ∈ ordInt q.1 q.2, rQ q ℱ (rQ q ℱ x) = rQ q ℱ x) ∧
        (∀ F ∈ ℱ, ∀ x ∈ F ∩ ordInt q.1 q.2, rQ q ℱ x ∈ F) ∧
        (∀ x ∈ ordInt q.1 q.2, rQ q ℱ x ∈ DQ q ℱ))
    {ℱ : Set (Set (Set.Iic α))} (hℱcnt : ℱ.Countable)
    (hℱcl : ∀ F ∈ ℱ, @IsClosed (Set.Iic α) (omegaModTopology (Set.Iic α)) F) :
    ∃ f : Set.Iic α → Set.Iic α,
      (∀ x ∈ ordInt lo hi, @ContinuousAt (Set.Iic α) (Set.Iic α)
        (omegaModTopology (Set.Iic α)) (omegaModTopology (Set.Iic α)) f x) ∧
      (∀ x ∈ ordInt lo hi, f x ∈ ordInt lo hi) ∧
      (∀ x ∈ ordInt lo hi, f (f x) = f x) ∧
      (∀ F ∈ ℱ, ∀ x ∈ F ∩ ordInt lo hi, f x ∈ F) ∧
      (∀ x ∈ ordInt lo hi, f x ∈ ({hi} ∪ ⋃ q ∈ subInts lo hi b ℱ, DQ q ℱ)) := by
  classical
  let A : Set (Set (Set.Iic α)) := {F ∈ ℱ | hi ∉ F}
  by_cases hAne : A.Nonempty
  · have hAcnt : A.Countable := hℱcnt.mono fun _ h ↦ h.1
    obtain ⟨e, he⟩ := hAcnt.exists_eq_range hAne
    have he_mem : ∀ j, e j ∈ ℱ ∧ hi ∉ e j := fun j ↦ by
      have h1 : e j ∈ A := by rw [he]; exact mem_range_self j
      exact h1
    let M : ℕ → Set.Iic α := fun n ↦ Nat.rec (b (e 0)) (fun k acc ↦ max acc (b (e (k + 1)))) n
    have hM_att : ∀ j, ∃ i ≤ j, M j = b (e i) := by
      intro j
      induction j with
      | zero => exact ⟨0, le_rfl, rfl⟩
      | succ k ih =>
        obtain ⟨i, hik, hiM⟩ := ih
        rcases le_total (M k) (b (e (k + 1))) with hle | hle
        · exact ⟨k + 1, le_rfl, max_eq_right hle⟩
        · exact ⟨i, Nat.le_succ_of_le hik, (max_eq_left hle).trans hiM⟩
    have hM_ge : ∀ j, b (e j) ≤ M j := by
      intro j
      cases j with
      | zero => exact le_rfl
      | succ k => exact le_max_right (M k) (b (e (k + 1)))
    have hM_mono : Monotone M := monotone_nat_of_le_succ fun k ↦ le_max_left (M k) (b (e (k + 1)))
    have hM_lt : ∀ j, M j < hi := fun j ↦ by
      obtain ⟨i, _, hiM⟩ := hM_att j
      exact hiM ▸ hb_lt (e i)
    let Q : ℕ → Option (Set.Iic α) × Set.Iic α := fun j ↦
      match j with
      | 0 => (lo, M 0)
      | k + 1 => (some (M k), M (k + 1))
    let P : ℕ → Set (Set.Iic α) := fun j ↦ ordInt (Q j).1 (Q j).2
    have hQ_mem : ∀ j, Q j ∈ subInts lo hi b ℱ := fun j ↦ by
      cases j with
      | zero => exact ⟨⟨e 0, (he_mem 0).1, (he_mem 0).2, rfl⟩, Or.inl rfl⟩
      | succ k =>
        obtain ⟨i₁, _, hi₁⟩ := hM_att k
        obtain ⟨i₂, _, hi₂⟩ := hM_att (k + 1)
        exact ⟨⟨e i₂, (he_mem i₂).1, (he_mem i₂).2, hi₂⟩,
          Or.inr ⟨e i₁, (he_mem i₁).1, (he_mem i₁).2, congrArg some hi₁⟩⟩
    have hP_sub : ∀ j, P j ⊆ ordInt lo hi := fun j x hx ↦ by
      cases j with
      | zero =>
        cases lo with
        | none => exact le_of_lt (lt_of_le_of_lt hx (hM_lt 0))
        | some c => exact ⟨hx.1, le_of_lt (lt_of_le_of_lt hx.2 (hM_lt 0))⟩
      | succ k =>
        cases lo with
        | none => exact le_of_lt (lt_of_le_of_lt hx.2 (hM_lt (k + 1)))
        | some c =>
          obtain ⟨i, _, hiM⟩ := hM_att k
          have hcM : c ≤ M k := hiM ▸ hb_lo c rfl (e i)
          exact ⟨lt_of_le_of_lt hcM hx.1, le_of_lt (lt_of_le_of_lt hx.2 (hM_lt (k + 1)))⟩
    let G : Set (Set.Iic α) := ordInt lo hi ∩ ⋂ j : ℕ, ordInt (some (b (e j))) hi
    have hG_om : @IsOpen (Set.Iic α) (omegaModTopology (Set.Iic α)) G :=
      @IsOpen.inter _ (omegaModTopology (Set.Iic α)) _ _
        (omegaModTopology_le_sub _ (isClopen_ordInt lo hi).isOpen)
        (isClopen_omega_iInter_ordInt fun j ↦ isClopen_ordInt (some (b (e j))) hi).2
    have hP_om : ∀ j, @IsOpen (Set.Iic α) (omegaModTopology (Set.Iic α)) (P j) := fun j ↦
      omegaModTopology_le_sub _ (isClopen_ordInt (Q j).1 (Q j).2).isOpen
    have hG_disj : ∀ j, Disjoint G (P j) := fun j ↦ by
      rw [Set.disjoint_left]
      intro x hxG hxP
      obtain ⟨i, _, hiM⟩ := hM_att j
      have hxle : x ≤ M j := by
        cases j with
        | zero => cases lo with | none => exact hxP | some _ => exact hxP.2
        | succ _ => exact hxP.2
      exact not_lt_of_ge (hiM ▸ hxle) (mem_iInter.mp hxG.2 i).1
    have hP_disj : Pairwise fun j₁ j₂ ↦ Disjoint (P j₁) (P j₂) := by
      intro j₁ j₂ hne
      rw [Set.disjoint_left]
      intro x hx1 hx2
      have hle_of : ∀ j, x ∈ P j → x ≤ M j := fun j hx ↦ by
        cases j with
        | zero => cases lo with | none => exact hx | some _ => exact hx.2
        | succ _ => exact hx.2
      have hlt_imp : ∀ {a₁ a₂}, a₁ < a₂ → x ∈ P a₁ → x ∈ P a₂ → False :=
        fun {a₁ a₂} hab hxa hxb ↦ by
          have hne0 : a₂ ≠ 0 := by omega
          obtain ⟨k, rfl⟩ := Nat.exists_eq_succ_of_ne_zero hne0
          exact not_lt_of_ge (le_trans (hle_of a₁ hxa) (hM_mono (Nat.lt_succ_iff.mp hab))) hxb.1
      rcases lt_or_gt_of_ne hne with hlt | hgt
      · exact hlt_imp hlt hx1 hx2
      · exact hlt_imp hgt hx2 hx1
    have hhiG : hi ∈ G := ⟨hhiS, mem_iInter.mpr fun j ↦ ⟨hb_lt (e j), le_rfl⟩⟩
    have hcov : ∀ x ∈ ordInt lo hi, x ∈ G ∨ ∃ j, x ∈ P j := by
      intro x hxS
      by_cases hxG : x ∈ G
      · exact Or.inl hxG
      · refine Or.inr ?_
        have hex : ∃ j, x ≤ M j := Classical.byContradiction fun hall ↦ by
          push Not at hall
          refine hxG ⟨hxS, mem_iInter.mpr fun j ↦ ⟨?_, ?_⟩⟩
          · exact lt_of_le_of_lt (hM_ge j) (hall j)
          · cases lo with | none => exact hxS | some _ => exact hxS.2
        obtain ⟨j, hj, hmin⟩ := exists_min_nat hex
        cases j with
        | zero =>
          refine ⟨0, ?_⟩
          cases lo with
          | none => exact hj
          | some _ => exact ⟨hxS.1, hj⟩
        | succ k =>
          exact ⟨k + 1, lt_of_not_ge (hmin k (Nat.lt_succ_self k)), hj⟩
    let f : Set.Iic α → Set.Iic α := fun x ↦
      if hx : ∃ j, x ∈ P j then rQ (Q hx.choose) ℱ x else hi
    have hf_G : ∀ x ∈ G, f x = hi := fun x hxG ↦ by
      have hnot : ¬ ∃ j, x ∈ P j := fun ⟨j, hxj⟩ ↦ Set.disjoint_left.mp (hG_disj j) hxG hxj
      dsimp only [f]; simp only [hnot, ↓reduceDIte]
    have hf_P : ∀ j {x}, x ∈ P j → f x = rQ (Q j) ℱ x := fun j x hxj ↦ by
      have hex : ∃ i, x ∈ P i := ⟨j, hxj⟩
      dsimp only [f]; simp only [hex, ↓reduceDIte]
      have heq : hex.choose = j := by
        by_contra hne
        exact Set.disjoint_left.mp (hP_disj hne) hex.choose_spec hxj
      rw [heq]
    have hQlt : ∀ j, (Q j).2 < hi := fun j ↦ by
      cases j with
      | zero => exact hM_lt 0
      | succ k => exact hM_lt (k + 1)
    refine ⟨f, ?_, ?_, ?_, ?_, ?_⟩
    · intro x hxS
      rcases hcov x hxS with hxG | ⟨j, hxj⟩
      · have hev : f =ᶠ[@nhds _ (omegaModTopology (Set.Iic α)) x] fun _ ↦ hi :=
          Filter.eventually_of_mem
            (@IsOpen.mem_nhds _ (omegaModTopology (Set.Iic α)) _ _ hG_om hxG) hf_G
        exact @ContinuousAt.congr _ _ (omegaModTopology (Set.Iic α))
          (omegaModTopology (Set.Iic α)) (fun _ ↦ hi) x f
          (@continuousAt_const _ _ (omegaModTopology (Set.Iic α))
            (omegaModTopology (Set.Iic α)) x hi) hev.symm
      · have hev : f =ᶠ[@nhds _ (omegaModTopology (Set.Iic α)) x] rQ (Q j) ℱ :=
          Filter.eventually_of_mem
            (@IsOpen.mem_nhds _ (omegaModTopology (Set.Iic α)) _ _ (hP_om j) hxj)
            fun y hy ↦ hf_P j hy
        exact @ContinuousAt.congr _ _ (omegaModTopology (Set.Iic α))
          (omegaModTopology (Set.Iic α)) (rQ (Q j) ℱ) x f
          ((hQspec (Q j) (hQlt j) ℱ hℱcnt hℱcl).1 x hxj) hev.symm
    · intro x hxS
      rcases hcov x hxS with hxG | ⟨j, hxj⟩
      · rw [hf_G x hxG]; exact hhiS
      · rw [hf_P j hxj]
        exact hP_sub j ((hQspec (Q j) (hQlt j) ℱ hℱcnt hℱcl).2.1 x hxj)
    · intro x hxS
      rcases hcov x hxS with hxG | ⟨j, hxj⟩
      · rw [hf_G x hxG, hf_G hi hhiG]
      · have hsp := hQspec (Q j) (hQlt j) ℱ hℱcnt hℱcl
        rw [hf_P j hxj, hf_P j (hsp.2.1 x hxj)]
        exact hsp.2.2.1 x hxj
    · intro F hFℱ x ⟨hxF, hxS⟩
      rcases hcov x hxS with hxG | ⟨j, hxj⟩
      · rw [hf_G x hxG]
        by_contra hhiF
        have hmemA : F ∈ A := ⟨hFℱ, hhiF⟩
        rw [he] at hmemA
        obtain ⟨j, rfl⟩ := hmemA
        exact hb_sub (e j) ⟨hℱcl (e j) hFℱ, hhiF⟩ (mem_iInter.mp hxG.2 j) hxF
      · rw [hf_P j hxj]
        exact (hQspec (Q j) (hQlt j) ℱ hℱcnt hℱcl).2.2.2.1 F hFℱ x ⟨hxF, hxj⟩
    · intro x hxS
      rcases hcov x hxS with hxG | ⟨j, hxj⟩
      · rw [hf_G x hxG]; exact Or.inl rfl
      · rw [hf_P j hxj]
        exact Or.inr (mem_iUnion₂.mpr ⟨Q j, hQ_mem j,
          (hQspec (Q j) (hQlt j) ℱ hℱcnt hℱcl).2.2.2.2 x hxj⟩)
  · refine ⟨fun _ ↦ hi, fun x _ ↦ @continuousAt_const _ _ (omegaModTopology (Set.Iic α))
      (omegaModTopology (Set.Iic α)) x hi, fun _ _ ↦ hhiS, fun _ _ ↦ rfl, ?_,
      fun _ _ ↦ Or.inl rfl⟩
    intro F hFℱ _ _
    by_contra hhiF
    exact hAne ⟨F, hFℱ, hhiF⟩

/-- Uncountable-cofinality induction step on `ordInt lo hi`. -/
lemma hasMonoSokolovData_uncountable_cf
    {lo : Option (Set.Iic α)} {hi : Set.Iic α}
    (hhiS : hi ∈ ordInt lo hi)
    (hnotopen : ¬ @IsOpen (Set.Iic α) (omegaModTopology (Set.Iic α)) {hi})
    (hIH : ∀ (lo' : Option (Set.Iic α)) (d : Set.Iic α), d < hi →
      HasMonoSokolovData (ordInt lo' d)) :
    HasMonoSokolovData (ordInt lo hi) := by
  classical
  have h0lt : (0 : Ordinal.{0}) < hi.val := by
    by_contra h0
    have hzero : hi.val = 0 := le_antisymm (not_lt.mp h0) bot_le
    have heq : ({hi} : Set (Set.Iic α)) = {x | x ≤ hi} := by
      ext x
      simp only [mem_singleton_iff, mem_ofPred_eq]
      constructor
      · rintro rfl; exact le_rfl
      · intro h
        have hle : x.val ≤ 0 := hzero ▸ (show x.val ≤ hi.val from h)
        exact Subtype.ext (le_antisymm hle (bot_le : 0 ≤ x.val) |>.trans hzero.symm)
    exact hnotopen (omegaModTopology_le_sub _ (heq ▸ (isClopen_Iic_sub hi).isOpen))
  have hb_ex : ∀ F : Set (Set.Iic α), ∃ d : Set.Iic α, d < hi ∧
      (∀ c, lo = some c → c ≤ d) ∧
      ((@IsClosed (Set.Iic α) (omegaModTopology (Set.Iic α)) F ∧ hi ∉ F) →
        ordInt (some d) hi ⊆ Fᶜ) := by
    intro F
    by_cases h : @IsClosed (Set.Iic α) (omegaModTopology (Set.Iic α)) F ∧ hi ∉ F
    · obtain ⟨γ, hγlt, hsub⟩ := exists_ordInt_subset_omegaOpen_of_not_isOpen_singleton hnotopen
        ((@isOpen_compl_iff _ F (omegaModTopology (Set.Iic α))).mpr h.1) h.2
      cases lo with
      | none => exact ⟨γ, hγlt, (fun _ h' ↦ by cases h'), fun _ ↦ hsub⟩
      | some c =>
        have hclt : c < hi := hhiS.1
        refine ⟨max c γ, max_lt hclt hγlt, fun c' hc' ↦ Option.some.inj hc' ▸ le_max_left c γ,
          fun _ x hx ↦ hsub ⟨lt_of_le_of_lt (le_max_right c γ) hx.1, hx.2⟩⟩
    · cases lo with
      | none =>
        exact ⟨⟨0, Set.mem_Iic.mpr bot_le⟩, h0lt, (fun _ h' ↦ by cases h'), fun h' ↦ absurd h' h⟩
      | some c =>
        exact ⟨c, hhiS.1, fun c' hc' ↦ Option.some.inj hc' ▸ le_rfl, fun h' ↦ absurd h' h⟩
  choose b hb_lt hb_lo hb_sub using hb_ex
  have hQ_ex : ∀ q : Option (Set.Iic α) × Set.Iic α,
      ∃ (rQ : Set (Set (Set.Iic α)) → Set.Iic α → Set.Iic α)
        (DQ : Set (Set (Set.Iic α)) → Set (Set.Iic α)),
        q.2 < hi →
        (∀ ℱ : Set (Set (Set.Iic α)), ℱ.Countable →
          (∀ F ∈ ℱ, @IsClosed (Set.Iic α) (omegaModTopology (Set.Iic α)) F) →
          (∀ x ∈ ordInt q.1 q.2, @ContinuousAt (Set.Iic α) (Set.Iic α)
            (omegaModTopology (Set.Iic α)) (omegaModTopology (Set.Iic α)) (rQ ℱ) x) ∧
          (∀ x ∈ ordInt q.1 q.2, rQ ℱ x ∈ ordInt q.1 q.2) ∧
          (∀ x ∈ ordInt q.1 q.2, rQ ℱ (rQ ℱ x) = rQ ℱ x) ∧
          (∀ F ∈ ℱ, ∀ x ∈ F ∩ ordInt q.1 q.2, rQ ℱ x ∈ F) ∧
          (DQ ℱ).Countable ∧ (∀ x ∈ ordInt q.1 q.2, rQ ℱ x ∈ DQ ℱ)) ∧
        (∀ ℱ₁ ℱ₂ : Set (Set (Set.Iic α)), ℱ₁.Countable → ℱ₂.Countable →
          (∀ F ∈ ℱ₁, @IsClosed (Set.Iic α) (omegaModTopology (Set.Iic α)) F) →
          (∀ F ∈ ℱ₂, @IsClosed (Set.Iic α) (omegaModTopology (Set.Iic α)) F) →
          ℱ₁ ⊆ ℱ₂ → DQ ℱ₁ ⊆ DQ ℱ₂) ∧
        (∀ ℱ : ℕ → Set (Set (Set.Iic α)), Monotone ℱ →
          (∀ n, (ℱ n).Countable ∧
            ∀ F ∈ ℱ n, @IsClosed (Set.Iic α) (omegaModTopology (Set.Iic α)) F) →
          DQ (⋃ n, ℱ n) = ⋃ n, DQ (ℱ n)) := by
    intro q
    by_cases hlt : q.2 < hi
    · obtain ⟨rQ, DQ, h1, h2, h3⟩ := hIH q.1 q.2 hlt
      exact ⟨rQ, DQ, fun _ ↦ ⟨h1, h2, h3⟩⟩
    · exact ⟨fun _ x ↦ x, fun _ ↦ ∅, fun h' ↦ absurd h' hlt⟩
  choose rQ DQ hQspec using hQ_ex
  let D : Set (Set (Set.Iic α)) → Set (Set.Iic α) :=
    fun ℱ ↦ {hi} ∪ ⋃ q ∈ subInts lo hi b ℱ, DQ q ℱ
  have hr_ex : ∀ ℱ : Set (Set (Set.Iic α)), ∃ f : Set.Iic α → Set.Iic α,
      (ℱ.Countable ∧ ∀ F ∈ ℱ, @IsClosed (Set.Iic α) (omegaModTopology (Set.Iic α)) F) →
      (∀ x ∈ ordInt lo hi, @ContinuousAt (Set.Iic α) (Set.Iic α)
        (omegaModTopology (Set.Iic α)) (omegaModTopology (Set.Iic α)) f x) ∧
      (∀ x ∈ ordInt lo hi, f x ∈ ordInt lo hi) ∧
      (∀ x ∈ ordInt lo hi, f (f x) = f x) ∧
      (∀ F ∈ ℱ, ∀ x ∈ F ∩ ordInt lo hi, f x ∈ F) ∧
      (∀ x ∈ ordInt lo hi, f x ∈ D ℱ) := by
    intro ℱ
    by_cases hℱ : ℱ.Countable ∧ ∀ F ∈ ℱ, @IsClosed (Set.Iic α) (omegaModTopology (Set.Iic α)) F
    · obtain ⟨f, hf⟩ := exists_retraction_uncountable_cf hhiS hb_lt (fun c hc F ↦ hb_lo F c hc)
        hb_sub (fun q hqlt ℱ' h1 h2 ↦ by
          have h := (hQspec q hqlt).1 ℱ' h1 h2
          exact ⟨h.1, h.2.1, h.2.2.1, h.2.2.2.1, h.2.2.2.2.2⟩) hℱ.1 hℱ.2
      exact ⟨f, fun _ ↦ hf⟩
    · exact ⟨fun x ↦ x, fun h' ↦ absurd h' hℱ⟩
  choose r hr_spec using hr_ex
  have hsub_lt : ∀ ℱ q, q ∈ subInts lo hi b ℱ → q.2 < hi := fun _ _ hq ↦ by
    rcases hq.1 with ⟨F, _, _, hq2⟩
    rw [hq2]
    exact hb_lt F
  refine ⟨r, D, ?_, ?_, ?_⟩
  · intro ℱ hℱcnt hℱcl
    have hmain := hr_spec ℱ ⟨hℱcnt, hℱcl⟩
    refine ⟨hmain.1, hmain.2.1, hmain.2.2.1, hmain.2.2.2.1, ?_, hmain.2.2.2.2⟩
    refine (countable_singleton hi).union ((subInts_countable hℱcnt).biUnion fun q hq ↦ ?_)
    exact ((hQspec q (hsub_lt ℱ q hq)).1 ℱ hℱcnt hℱcl).2.2.2.2.1
  · intro ℱ₁ ℱ₂ h1c h2c h1cl h2cl h12
    refine union_subset_union_right {hi} ?_
    rintro x hx
    obtain ⟨q, hq1, hxq⟩ := mem_iUnion₂.mp hx
    refine mem_iUnion₂.mpr ⟨q, subInts_mono h12 hq1, ?_⟩
    exact (hQspec q (hsub_lt ℱ₁ q hq1)).2.1 ℱ₁ ℱ₂ h1c h2c h1cl h2cl h12 hxq
  · intro ℱ hmono hℱ
    have hUcnt : (⋃ n, ℱ n).Countable := countable_iUnion fun n ↦ (hℱ n).1
    have hUcl : ∀ F ∈ ⋃ n, ℱ n, @IsClosed (Set.Iic α) (omegaModTopology (Set.Iic α)) F := by
      rintro F hF
      obtain ⟨n, hn⟩ := mem_iUnion.mp hF
      exact (hℱ n).2 F hn
    ext x
    constructor
    · rintro (rfl | hx)
      · exact mem_iUnion.mpr ⟨0, Or.inl rfl⟩
      · obtain ⟨q, hq, hxq⟩ := mem_iUnion₂.mp hx
        rw [subInts_iUnion hmono] at hq
        obtain ⟨n₀, hn₀⟩ := mem_iUnion.mp hq
        have hqlt := hsub_lt (ℱ n₀) q hn₀
        rw [(hQspec q hqlt).2.2 ℱ hmono hℱ] at hxq
        obtain ⟨n₁, hn₁⟩ := mem_iUnion.mp hxq
        let n := max n₀ n₁
        refine mem_iUnion.mpr ⟨n, Or.inr (mem_iUnion₂.mpr ⟨q,
          subInts_mono (hmono (le_max_left _ _)) hn₀, ?_⟩)⟩
        exact (hQspec q hqlt).2.1 (ℱ n₁) (ℱ n) (hℱ n₁).1 (hℱ n).1 (hℱ n₁).2 (hℱ n).2
          (hmono (le_max_right _ _)) hn₁
    · intro hx
      obtain ⟨n, hn⟩ := mem_iUnion.mp hx
      rcases hn with rfl | hxQ
      · exact Or.inl rfl
      · obtain ⟨q, hqn, hxq⟩ := mem_iUnion₂.mp hxQ
        refine Or.inr (mem_iUnion₂.mpr ⟨q, subInts_mono (subset_iUnion ℱ n) hqn, ?_⟩)
        exact (hQspec q (hsub_lt (ℱ n) q hqn)).2.1 (ℱ n) (⋃ m, ℱ m)
          (hℱ n).1 hUcnt (hℱ n).2 hUcl (subset_iUnion ℱ n) hxq

/-- Well-founded induction on `hi : Set.Iic α` proving `HasMonoSokolovData (ordInt lo hi)`. -/
lemma hasMonoSokolovData_ordInt :
    ∀ (hi : Set.Iic α) (lo : Option (Set.Iic α)), HasMonoSokolovData (ordInt lo hi) := by
  intro hi
  induction hi using WellFoundedLT.induction with
  | ind hi ih =>
    intro lo
    by_cases hhiS : hi ∈ ordInt lo hi
    · by_cases hopen : @IsOpen (Set.Iic α) (omegaModTopology (Set.Iic α)) {hi}
      · rcases Ordinal.zero_or_succ_or_isSuccLimit hi.val with h0 | ⟨δ, hδ⟩ | hlim
        · have heq : ordInt lo hi = {hi} := by
            cases lo with
            | none =>
              ext x
              simp only [ordInt, mem_ofPred_eq, mem_singleton_iff]
              constructor
              · intro h
                have hle : x.val ≤ 0 := h0 ▸ (show x.val ≤ hi.val from h)
                exact Subtype.ext (le_antisymm hle (bot_le : 0 ≤ x.val) |>.trans h0.symm)
              · rintro rfl; exact le_rfl
            | some c =>
              exfalso
              exact not_lt_of_ge (h0.symm ▸ bot_le : hi.val ≤ c.val) hhiS.1
          rw [heq]
          exact hasMonoSokolovData_singleton hi
        · let δ' : Set.Iic α := ⟨δ, le_of_lt (lt_of_lt_of_le (hδ ▸ Order.lt_succ δ) hi.prop)⟩
          have hδlt : δ' < hi := show δ < hi.val from hδ ▸ Order.lt_succ δ
          let P : Bool → Set (Set.Iic α) := fun b ↦ if b then {hi} else ordInt lo δ'
          refine hasMonoSokolovData_of_countable_open_partition (P := P) ?_ ?_ ?_ ?_
          · intro b
            cases b
            · exact omegaModTopology_le_sub _ (isClopen_ordInt lo δ').isOpen
            · exact hopen
          · intro b₁ b₂ hne
            rw [Set.disjoint_left]
            intro x h1 h2
            cases b₁ <;> cases b₂
            · exact hne rfl
            · have hxle : x ≤ δ' := by
                cases lo with | none => exact h1 | some _ => exact h1.2
              exact not_lt_of_ge (h2 ▸ hxle) hδlt
            · have hxle : x ≤ δ' := by
                cases lo with | none => exact h2 | some _ => exact h2.2
              exact not_lt_of_ge (h1 ▸ hxle) hδlt
            · exact hne rfl
          · ext x
            simp only [mem_iUnion, P, Bool.exists_bool, Bool.false_eq_true, ↓reduceIte,
              mem_singleton_iff]
            constructor
            · rintro (hx | rfl)
              · cases lo with
                | none => exact le_of_lt (lt_of_le_of_lt hx hδlt)
                | some _ => exact ⟨hx.1, le_of_lt (lt_of_le_of_lt hx.2 hδlt)⟩
              · exact hhiS
            · intro hx
              by_cases hxhi : x = hi
              · exact Or.inr hxhi
              · refine Or.inl ?_
                have hxlt : x.val < Order.succ δ := by
                  have hle : x ≤ hi := by cases lo with | none => exact hx | some _ => exact hx.2
                  exact hδ ▸ lt_of_le_of_ne hle (fun h ↦ hxhi (Subtype.ext h))
                have hxle : x ≤ δ' := show x.val ≤ δ from Order.le_of_lt_succ hxlt
                cases lo with
                | none => exact hxle
                | some _ => exact ⟨hx.1, hxle⟩
          · intro b
            cases b
            · exact ih δ' hδlt lo
            · exact hasMonoSokolovData_singleton hi
        · obtain ⟨c, hclt, hcmono, hccof⟩ := exists_cofinal_seq_of_isOpen_singleton hlim hopen
          let d : ℕ → Set.Iic α := fun n ↦
            match lo with
            | none => c n
            | some a => max a (c n)
          have hdlt : ∀ n, d n < hi := fun n ↦ by
            cases lo with
            | none => exact hclt n
            | some a => exact max_lt hhiS.1 (hclt n)
          have hdmono : Monotone d := fun m n hmn ↦ by
            cases lo with
            | none => exact hcmono hmn
            | some a => exact max_le_max_left a (hcmono hmn)
          let P : Option ℕ → Set (Set.Iic α) := fun i ↦
            match i with
            | none => {hi}
            | some 0 => ordInt lo (d 0)
            | some (k + 1) => ordInt (some (d k)) (d (k + 1))
          refine hasMonoSokolovData_of_countable_open_partition (P := P) ?_ ?_ ?_ ?_
          · intro i
            rcases i with _ | _ | k
            · exact hopen
            · exact omegaModTopology_le_sub _ (isClopen_ordInt lo (d 0)).isOpen
            · exact omegaModTopology_le_sub _ (isClopen_ordInt (some (d k)) (d (k + 1))).isOpen
          · intro i₁ i₂ hne
            rw [Set.disjoint_left]
            intro x h1 h2
            have hle_some : ∀ n, x ∈ P (some n) → x ≤ d n := fun n hx ↦ by
              cases n with
              | zero => cases lo with | none => exact hx | some _ => exact hx.2
              | succ _ => exact hx.2
            rcases i₁ with _ | n₁ <;> rcases i₂ with _ | n₂
            · exact hne rfl
            · exact not_lt_of_ge (h1 ▸ hle_some n₂ h2) (hdlt n₂)
            · exact not_lt_of_ge (h2 ▸ hle_some n₁ h1) (hdlt n₁)
            · have hne' : n₁ ≠ n₂ := fun h ↦ hne (congrArg some h)
              rcases lt_or_gt_of_ne hne' with hlt | hgt
              · obtain ⟨k, rfl⟩ := Nat.exists_eq_succ_of_ne_zero
                  (Nat.ne_of_gt (Nat.zero_le n₁ |>.trans_lt hlt))
                have hle := le_trans (hle_some n₁ h1) (hdmono (Nat.lt_succ_iff.mp hlt))
                exact not_lt_of_ge hle h2.1
              · obtain ⟨k, rfl⟩ := Nat.exists_eq_succ_of_ne_zero
                  (Nat.ne_of_gt (Nat.zero_le n₂ |>.trans_lt hgt))
                have hle := le_trans (hle_some n₂ h2) (hdmono (Nat.lt_succ_iff.mp hgt))
                exact not_lt_of_ge hle h1.1
          · ext x
            simp only [mem_iUnion]
            constructor
            · rintro ⟨i, hxi⟩
              rcases i with _ | _ | k
              · exact hxi ▸ hhiS
              · cases lo with
                | none => exact le_of_lt (lt_of_le_of_lt hxi (hdlt 0))
                | some _ => exact ⟨hxi.1, le_of_lt (lt_of_le_of_lt hxi.2 (hdlt 0))⟩
              · cases lo with
                | none => exact le_of_lt (lt_of_le_of_lt hxi.2 (hdlt (k + 1)))
                | some a =>
                  exact ⟨lt_of_le_of_lt (le_max_left a (c k)) hxi.1,
                    le_of_lt (lt_of_le_of_lt hxi.2 (hdlt (k + 1)))⟩
            · intro hx
              by_cases hxhi : x = hi
              · exact ⟨none, hxhi⟩
              · have hxlt : x < hi := by
                  have hle : x ≤ hi := by cases lo with | none => exact hx | some _ => exact hx.2
                  exact lt_of_le_of_ne hle hxhi
                have hex : ∃ n, x ≤ d n := by
                  obtain ⟨n, hn⟩ := hccof x hxlt
                  refine ⟨n, ?_⟩
                  cases lo with
                  | none => exact hn
                  | some a => exact le_trans hn (le_max_right a (c n))
                obtain ⟨n, hn, hmin⟩ := exists_min_nat hex
                cases n with
                | zero =>
                  refine ⟨some 0, ?_⟩
                  cases lo with
                  | none => exact hn
                  | some _ => exact ⟨hx.1, hn⟩
                | succ k =>
                  exact ⟨some (k + 1), lt_of_not_ge (hmin k (Nat.lt_succ_self k)), hn⟩
          · intro i
            rcases i with _ | _ | k
            · exact hasMonoSokolovData_singleton hi
            · exact ih (d 0) (hdlt 0) lo
            · exact ih (d (k + 1)) (hdlt (k + 1)) (some (d k))
      · exact hasMonoSokolovData_uncountable_cf hhiS hopen fun lo' d hdlt ↦ ih d hdlt lo'
    · have hempty : ordInt lo hi = ∅ := by
        cases lo with
        | none => exact absurd (by simp only [ordInt, mem_ofPred_eq, Std.le_refl]) hhiS
        | some c =>
          have hle : hi ≤ c := not_lt.mp fun h ↦ hhiS ⟨h, le_rfl⟩
          ext x
          simp only [ordInt, mem_ofPred_eq, mem_empty_iff_false, iff_false, not_and]
          exact fun hcx hxh ↦ not_lt_of_ge (le_trans hxh hle) hcx
      rw [hempty]
      exact hasMonoSokolovData_empty

end MonotoneSokolovInduction

/-- **TBE-OP-3127** is true: for every ordinal `α : Ordinal.{0}`, the `ω`-modification of
`Set.Iic α` is monotonically Sokolov. -/
theorem proved : QagtPartQ2.TkachukOrdinalSuccOmegaModMonotonicallySokolov := by
  intro α
  refine ⟨t35Space_omegaMod_Iic, ?_⟩
  let top : Set.Iic α := ⟨α, Set.mem_Iic.mpr le_rfl⟩
  have huniv : ordInt (none : Option (Set.Iic α)) top = univ := by
    ext x
    exact ⟨fun _ ↦ trivial, fun _ ↦ x.prop⟩
  obtain ⟨r, D, hmain, hmono, hcont⟩ := hasMonoSokolovData_ordInt top none
  rw [huniv] at hmain
  let N : Set (Set (Set.Iic α)) → Set (Set (Set.Iic α)) :=
    fun ℱ ↦ (fun c : Set.Iic α ↦ ({c} : Set (Set.Iic α))) '' D ℱ
  refine ⟨r, N, ?_, ?_, ?_⟩
  · intro ℱ hℱcnt hℱcl
    obtain ⟨hrc, _, hrid, hrF, hDcnt, hrD⟩ := hmain ℱ hℱcnt hℱcl
    refine ⟨?_, fun x ↦ hrid x trivial, ?_, hDcnt.image _, ?_⟩
    · rw [@continuous_iff_continuousAt _ _ (omegaModTopology (Set.Iic α))
        (omegaModTopology (Set.Iic α))]
      exact fun x ↦ hrc x trivial
    · rintro F hF _ ⟨x, hxF, rfl⟩
      exact hrF F hF x ⟨hxF, trivial⟩
    · rintro y ⟨x, rfl⟩ U _ hyU
      exact ⟨{r ℱ x}, ⟨r ℱ x, hrD x trivial, rfl⟩, rfl, singleton_subset_iff.mpr hyU⟩
  · intro ℱ₁ ℱ₂ h1c h2c h1cl h2cl h12
    exact image_mono (hmono ℱ₁ ℱ₂ h1c h2c h1cl h2cl h12)
  · intro ℱ hℱmono hℱ
    dsimp only [N]
    rw [hcont ℱ hℱmono hℱ, image_iUnion]

end TopologyByExample.OpenProblems.Solutions.TbeOp3127

end
end _Consolidated_005

-- Source: TbeOp3132.lean
section _Consolidated_006

/-!
TBE-OP-3132: not every Sokolov space has a point-countable π-base.

Witness: the countable subspace `D ⊆ Bool^(ℕ → Bool)` of functions that factor through restriction
to finitely many coordinates. Countable Tychonoff spaces are Sokolov (take `f = id`); a
point-countable π-base of a countable space is countable; and `D` has no countable π-base.

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

open Set TopologicalSpace

namespace TopologyByExample.OpenProblems.Solutions.TbeOp3132

open TopologyByExample.OpenProblems.QagtPartQ2

/-- The (uncountable) index set: Cantor space as a type. -/
abbrev I := ℕ → Bool

/-- Functions on `I` depending only on the first `n` coordinates. -/
def lift (n : ℕ) (g : (Fin n → Bool) → Bool) : I → Bool := fun i => g (fun k => i k)

/-- The countable set of finitely determined functions. -/
def D : Set (I → Bool) := ⋃ n, range (lift n)

lemma D_countable : D.Countable := countable_iUnion fun _ => countable_range _

instance : Countable D := D_countable.to_subtype

lemma I_not_countable (A : Set I) (hA : A.Countable) : ∃ t, t ∉ A := by
  by_contra h
  push Not at h
  have huniv : (univ : Set I).Countable := hA.mono fun x _ => h x
  have : Countable I := countable_univ_iff.mp huniv
  have hne : Nonempty I := ⟨fun _ => false⟩
  obtain ⟨f, hf⟩ := exists_surjective_nat I
  obtain ⟨m, hm⟩ := hf (fun n => !(f n n))
  have := congrFun hm m
  cases h' : f m m <;> simp_all

/-- Extension lemma: a finitely determined function can be modified to take value `true` at a
new point `t` while keeping its values on a finite set not containing `t`. -/
lemma extend (x : I → Bool) (hx : x ∈ D) (s : Finset I) (t : I) (ht : t ∉ s) :
    ∃ y ∈ D, (∀ i ∈ s, y i = x i) ∧ y t = true := by
  classical
  obtain ⟨n, g, rfl⟩ := mem_iUnion.mp hx
  have hk : ∀ i ∈ s, ∃ k, i k ≠ t k := by
    intro i hi
    by_contra hc
    push Not at hc
    exact ht (funext hc ▸ hi)
  choose! k hk using hk
  set m := n + s.sup k + 1 with hm
  let h : (Fin m → Bool) → Bool := fun r =>
    if r = (fun j : Fin m => t j) then true
    else g (fun j : Fin n => r (Fin.castLE (by omega) j))
  refine ⟨lift m h, mem_iUnion.mpr ⟨m, h, rfl⟩, ?_, ?_⟩
  · intro i hi
    have hlt : k i < m := by
      have := Finset.le_sup (f := k) hi
      omega
    have hne : (fun j : Fin m => i j) ≠ (fun j : Fin m => t j) := by
      intro he
      exact hk i hi (congrFun he ⟨k i, hlt⟩)
    simp only [lift, h, hne, ite_false]
    rfl
  · simp only [lift, Bool.ite_true_left, decide_true, Fin.val_castLE, Bool.true_or, h]

/-- Every open set of `D` contains a cylinder around each of its points. -/
lemma cyl (U : Set D) (hU : IsOpen U) (x : D) (hx : x ∈ U) :
    ∃ s : Finset I, ∀ y : D, (∀ i ∈ s, y.val i = x.val i) → y ∈ U := by
  obtain ⟨V, hV, rfl⟩ := isOpen_induced_iff.mp hU
  obtain ⟨s, u, hu, hsub⟩ := isOpen_pi_iff.mp hV x.val hx
  refine ⟨s, fun y hy => hsub ?_⟩
  intro i hi
  rw [hy i hi]
  exact (hu i hi).2

lemma isSokolov : IsSokolovSpace D := by
  refine ⟨inferInstance, fun F _ => ⟨id, continuous_id, ?_, fun n p hp => hp⟩⟩
  refine ⟨range (fun y : range (id : D → D) => ({y} : Set (range (id : D → D)))),
    countable_range _, ?_⟩
  intro U _ x hx
  exact ⟨{x}, ⟨x, rfl⟩, rfl, by simpa only [singleton_subset_iff] using hx⟩

lemma not_pcpb : ¬ HasPointCountablePiBase D := by
  rintro ⟨P, hP, hπ, hpc⟩
  -- P is countable
  have hPc : P.Countable := by
    refine (countable_iUnion fun x : D => hpc x).mono ?_
    intro U hU
    obtain ⟨x, hx⟩ := (hP U hU).2
    exact mem_iUnion.mpr ⟨x, hU, hx⟩
  have hs : ∀ U ∈ P, ∃ x ∈ U, ∃ s : Finset I, ∀ y : D, (∀ i ∈ s, y.val i = x.val i) → y ∈ U := by
    intro U hU
    obtain ⟨x, hx⟩ := (hP U hU).2
    exact ⟨x, hx, cyl U (hP U hU).1 x hx⟩
  choose x hx s hs using hs
  have hA : (⋃ U, ⋃ (hU : U ∈ P), ((s U hU : Finset I) : Set I)).Countable :=
    hPc.biUnion fun U hU => (s U hU).countable_toSet
  obtain ⟨t, ht⟩ := I_not_countable _ hA
  let W : Set D := {z | z.val t = false}
  have hWo : IsOpen W := by
    have hc : Continuous (fun z : D => z.val t) := (continuous_apply t).comp continuous_subtypeVal
    exact hc.isOpen_preimage ({false} : Set Bool) (isOpen_discrete _)
  have hWn : W.Nonempty :=
    ⟨⟨lift 0 (fun _ => false), mem_iUnion.mpr ⟨0, _, rfl⟩⟩, rfl⟩
  obtain ⟨U, hU, hUW⟩ := hπ W hWo hWn
  have htU : t ∉ s U hU := fun h => ht (mem_iUnion₂.mpr ⟨U, hU, h⟩)
  obtain ⟨y, hyD, hya, hyt⟩ := extend (x U hU).val (x U hU).property (s U hU) t htU
  have hyU : (⟨y, hyD⟩ : D) ∈ U := hs U hU ⟨y, hyD⟩ hya
  have := hUW hyU
  simp only [mem_ofPred_eq, hyt, Bool.true_eq_false, W] at this

/-- Verified resolution of TBE-OP-3132. -/
public theorem disproved : ¬ TkachukSokolovHasPointCountablePiBase :=
  fun h => not_pcpb (h D isSokolov)

end TopologyByExample.OpenProblems.Solutions.TbeOp3132

end _Consolidated_006

-- Source: TbeOp3889/Retractions.lean
section _Consolidated_007

/-!
# Collapsing a pair under countably many retractions

Support for TBE-OP-3889.

This file was written by Codex (OpenAI's AI model, GPT-6.2 Astra) and checked and edited by
Claude (Anthropic's AI model), working under the direction of Lucas Wiman (lucaswiman).
-/

@[expose] public noncomputable section

open Set Function Topology

namespace TopologyByExample.OpenProblems.Solutions.TbeOp3889

/-- The retractions and monotone networks assigned to countable sets. -/
structure Scheme (X : Type) [TopologicalSpace X] where
  /-- The retraction chosen for each countable set. -/
  r : Set X → X → X
  /-- The network of each retraction. -/
  net : Set X → Set (Set X)
  /-- Continuity on countable inputs. -/
  cont : ∀ A, A.Countable → Continuous (r A)
  /-- Every point in the input is fixed. -/
  fixes : ∀ A, A.Countable → ∀ x ∈ A, r A x = x
  /-- The network is countable. -/
  count : ∀ A, A.Countable → (net A).Countable
  /-- The network refines inverse images of open sets. -/
  refines : ∀ A, A.Countable → ∀ x W, IsOpen W → r A x ∈ W →
    ∃ M ∈ net A, x ∈ M ∧ r A '' M ⊆ W
  /-- Networks increase on countable inputs. -/
  mono : ∀ A B, A.Countable → B.Countable → A ⊆ B → net A ⊆ net B
  /-- Networks preserve countable increasing unions. -/
  unions : ∀ A : ℕ → Set X, Monotone A → (∀ n, (A n).Countable) →
    net (⋃ n, A n) = ⋃ n, net (A n)

variable {X : Type} [TopologicalSpace X] (s : Scheme X)

omit [TopologicalSpace X] in
private theorem sample (P Q : Set (Set X)) (hp : P.Countable) (hq : Q.Countable) :
    ∃ C : Set X, C.Countable ∧
      ∀ M ∈ P, ∀ K ∈ Q, (M ∩ K).Nonempty → ∃ z ∈ C, z ∈ M ∧ z ∈ K := by
  classical
  let J := {p : P × Q // (p.1.val ∩ p.2.val).Nonempty}
  let := hp.to_subtype
  let := hq.to_subtype
  let f (j : J) : X := j.property.choose
  refine ⟨range f, countable_range _, ?_⟩
  intro M hM K hK h
  let j : J := ⟨(⟨M, hM⟩, ⟨K, hK⟩), h⟩
  exact ⟨f j, mem_range_self j, j.property.choose_spec⟩

private theorem closed_sample (Q : Set (Set X)) (hq : Q.Countable) :
    ∃ C : Set X, C.Countable ∧
      ∀ M ∈ s.net C, ∀ K ∈ Q, (M ∩ K).Nonempty → ∃ z ∈ C, z ∈ M ∧ z ∈ K := by
  classical
  let add (A : {B : Set X // B.Countable}) := sample (s.net A.val) Q (s.count _ A.property) hq
  let step (A : {B : Set X // B.Countable}) : {B : Set X // B.Countable} :=
    ⟨A.val ∪ (add A).choose, A.property.union (add A).choose_spec.1⟩
  let D (n : ℕ) := step^[n] ⟨∅, countable_empty⟩
  have ds (n) : D (n+1) = step (D n) := iterate_succ_apply' ..
  let A (n : ℕ) := (D n).val
  have inc : Monotone A := monotone_nat_of_le_succ fun n => by
    dsimp only [A]
    rw [ds]
    exact subset_union_left
  refine ⟨⋃ n, A n, countable_iUnion (fun n => (D n).property), ?_⟩
  rw [s.unions A inc (fun n => (D n).property)]
  intro M hM K hK h
  obtain ⟨n, hn⟩ := mem_iUnion.mp hM
  obtain ⟨z, hz, hzm, hzk⟩ := (add (D n)).choose_spec.2 M hn K hK h
  refine ⟨z, mem_iUnion.mpr ⟨n+1, ?_⟩, hzm, hzk⟩
  change z ∈ (D (n+1)).val
  rw [ds]
  exact Or.inr hz

/-- In a space without a countable network, any countable family of the specified retractions
collapses some pair of distinct points simultaneously. -/
theorem exists_pair [T2Space X] (hn : ¬ HasCountableNetwork X) {I : Type} [Countable I]
    (A : I → Set X) (hA : ∀ i, (A i).Countable) :
    ∃ p : X × X, p.1 ≠ p.2 ∧ ∀ i, s.r (A i) p.1 = s.r (A i) p.2 := by
  let Q := ⋃ i, s.net (A i)
  obtain ⟨C, hc, hs⟩ := closed_sample s Q (countable_iUnion fun i => s.count _ (hA i))
  have hne : ∃ x, x ≠ s.r C x := by
    by_contra! h
    apply hn
    refine ⟨s.net C, s.count _ hc, ?_⟩
    intro U hU x hx
    obtain ⟨M, hm, hxm, him⟩ := s.refines C hc x U hU (h x ▸ hx)
    exact ⟨M, hm, hxm, fun y hy => h y ▸ him (mem_image_of_mem _ hy)⟩
  obtain ⟨x, hx⟩ := hne
  refine ⟨(x, s.r C x), hx, ?_⟩
  intro i
  by_contra he
  obtain ⟨U, V, hu, hv, hxu, hxv, huv⟩ := t2_separation he
  have ho : IsOpen (s.r (A i) ⁻¹' V) := hv.preimage (s.cont _ (hA i))
  obtain ⟨M, hm, hxm, hmv⟩ := s.refines C hc x _ ho hxv
  obtain ⟨K, hk, hxk, hku⟩ := s.refines _ (hA i) x U hu hxu
  obtain ⟨z, hzc, hzm, hzk⟩ := hs M hm K (mem_iUnion.mpr ⟨i, hk⟩) ⟨x, hxm, hxk⟩
  have hz := hmv (mem_image_of_mem _ hzm)
  rw [s.fixes _ hc z hzc] at hz
  exact disjoint_left.mp huv (hku (mem_image_of_mem _ hzk)) hz

end TopologyByExample.OpenProblems.Solutions.TbeOp3889

end
end _Consolidated_007

-- Source: TbeOp4145.lean
section _Consolidated_008

/-!
# A space with monotonically retractable off-diagonal square is cosmic

We prove that if `X` is a Tychonoff space whose off-diagonal square
`Y = (X × X) \ Δ` is monotonically retractable, then `X` has a countable network.

Source question: V. V. Tkachuk, "Sixteen years of `C_p`-theory", *Questions and Answers in General
Topology* 35 (2017), Problem 48, p. 28 (statement read; the problem is attributed there to
R. Rojas-Hernández).

The argument: build an increasing sequence of countable sets `A n ⊆ Y` which, for every pair of
members `M, L` of the network `N (A n)` such that `M ×ˢ L` meets the relation
`R = {(u, v) | u.1 = v.2}`, contains a witness pair. With `A = ⋃ n, A n` and `r = r A`, the points
of `A` are fixed by `r`, the relation `R` is invariant under `r`, so `r` acts coordinatewise by an
injective map `g : X → X`; idempotence gives `g = id`, hence `r = id`, so `N A` is a countable
network of `Y` and its image under the first projection is a countable network of `X`.
Continuity of `r` is not used. No published source recording the answer was found. The argument
was proposed by an AI model (OpenAI's Codex, GPT-6.2 Astra) and checked by the agents and by Lean.
Not claimed as new (it may well be known); not checked by a human.

This file was written by Claude (Anthropic's AI model) working under the direction of
Lucas Wiman (lucaswiman).
-/

public section

open Set

namespace TopologyByExample.OpenProblems.Solutions.TbeOp4145

variable {X : Type*}

/-- Coordinate lemma: a self-map `r` of the off-diagonal square of a set with at least two points
which preserves the relation `u.1 = v.2` and is idempotent is the identity. -/
theorem eq_id_of_rel_invariant [Nontrivial X] (r : {p : X × X // p.1 ≠ p.2} →
    {p : X × X // p.1 ≠ p.2}) (hidem : ∀ u, r (r u) = r u)
    (hR : ∀ u v, u.val.1 = v.val.2 → (r u).val.1 = (r v).val.2) (u : {p : X × X // p.1 ≠ p.2}) :
    r u = u := by
  -- a point with prescribed first (resp. second) coordinate
  let fst' : X → {p : X × X // p.1 ≠ p.2} := fun x ↦ ⟨(x, (exists_ne x).choose),
    (exists_ne x).choose_spec.symm⟩
  let snd' : X → {p : X × X // p.1 ≠ p.2} := fun x ↦ ⟨((exists_ne x).choose, x),
    (exists_ne x).choose_spec⟩
  let g : X → X := fun x ↦ (r (snd' x)).val.2
  have h1 : ∀ w, (r w).val.1 = g w.val.1 := fun w ↦ hR w (snd' w.val.1) rfl
  have h2 : ∀ w, (r w).val.2 = g w.val.2 := fun w ↦ by
    rw [← hR (fst' w.val.2) w rfl, h1]
  have hg : ∀ x, g (g x) = g x := fun x ↦ by
    have := congrArg (fun w ↦ w.val.1) (hidem (fst' x))
    simp only [h1] at this
    exact this
  have hinj : ∀ x y, g x = g y → x = y := fun x y hxy ↦ by
    by_contra hne
    exact (r ⟨(x, y), hne⟩).property (by rw [h1, h2]; exact hxy)
  apply Subtype.ext
  refine Prod.ext ?_ ?_
  · rw [h1]; exact hinj _ _ (hg _)
  · rw [h2]; exact hinj _ _ (hg _)

open QagtPartQ2

/-- If the off-diagonal square of a Tychonoff space `X` is monotonically retractable, then `X`
has a countable network. -/
theorem proved : TkachukOffDiagonalMonotonicallyRetractableCosmic := by
  intro X _ hX hmr
  rcases subsingleton_or_nontrivial X with hsub | hnt
  · refine ⟨{univ}, countable_singleton _, fun U _ x hx ↦ ⟨univ, rfl, mem_univ _, ?_⟩⟩
    intro y _
    rwa [Subsingleton.elim y x]
  obtain ⟨_, r, N, ha, hb, hc⟩ := hmr
  let Y := ({p : X × X | p.1 ≠ p.2} : Set (X × X))
  let R : Set (Y × Y) := {q | q.1.val.1 = q.2.val.2}
  -- one step of the construction
  let step : Set Y → Set Y := fun B ↦ B ∪ ⋃ M ∈ N B, ⋃ L ∈ N B,
    ⋃ h : (M ×ˢ L ∩ R).Nonempty, {h.some.1, h.some.2}
  have hstep : ∀ B : Set Y, B.Countable → (step B).Countable := fun B hB ↦ by
    refine hB.union ?_
    refine (ha B hB).2.2.2.1.biUnion fun M _ ↦ (ha B hB).2.2.2.1.biUnion fun L _ ↦ ?_
    exact countable_iUnion fun _ ↦ (countable_singleton _).insert _
  let A : ℕ → Set Y := fun n ↦ Nat.rec ∅ (fun _ B ↦ step B) n
  have hAc : ∀ n, (A n).Countable := fun n ↦ by
    induction n with
    | zero => exact countable_empty
    | succ n ih => exact hstep _ ih
  have hAm : Monotone A := monotone_nat_of_le_succ fun n ↦ subset_union_left
  let A' := ⋃ n, A n
  have hA'c : A'.Countable := countable_iUnion hAc
  obtain ⟨-, hidem, hrange, -, hnet⟩ := ha A' hA'c
  have hfix : ∀ a ∈ A', r A' a = a := fun a haA ↦ by
    obtain ⟨b, rfl⟩ := hrange haA
    exact hidem b
  have hNA : N A' = ⋃ n, N (A n) := hc A hAm hAc
  -- the relation `R` is invariant under `r A'`
  have hR : ∀ u v : Y, u.val.1 = v.val.2 → (r A' u).val.1 = (r A' v).val.2 := fun u v huv ↦ by
    by_contra hne
    obtain ⟨U₁, U₂, hU₁, hU₂, h1, h2, hdisj⟩ := t2_separation hne
    have hW₁ : IsOpen {y : Y | y.val.1 ∈ U₁} :=
      hU₁.preimage (continuous_fst.comp continuous_subtypeVal)
    have hW₂ : IsOpen {y : Y | y.val.2 ∈ U₂} :=
      hU₂.preimage (continuous_snd.comp continuous_subtypeVal)
    obtain ⟨M, hM, huM, hMW⟩ := hnet u _ hW₁ h1
    obtain ⟨L, hL, hvL, hLW⟩ := hnet v _ hW₂ h2
    rw [hNA, mem_iUnion] at hM hL
    obtain ⟨i, hi⟩ := hM
    obtain ⟨j, hj⟩ := hL
    have hMk : M ∈ N (A (max i j)) :=
      hb _ _ (hAc i) (hAc _) (hAm (le_max_left i j)) hi
    have hLk : L ∈ N (A (max i j)) :=
      hb _ _ (hAc j) (hAc _) (hAm (le_max_right i j)) hj
    have hne' : (M ×ˢ L ∩ R).Nonempty := ⟨(u, v), ⟨huM, hvL⟩, huv⟩
    have hsub : {hne'.some.1, hne'.some.2} ⊆ A' := by
      refine Subset.trans ?_ (subset_iUnion A (max i j + 1))
      refine Subset.trans ?_ subset_union_right
      exact subset_iUnion_of_subset M (subset_iUnion_of_subset hMk
        (subset_iUnion_of_subset L (subset_iUnion_of_subset hLk
          (subset_iUnion_of_subset hne' Subset.rfl))))
    have hs := hne'.some_mem
    have hx₁ : hne'.some.1 ∈ {y : Y | y.val.1 ∈ U₁} := by
      rw [← hfix _ (hsub (mem_insert _ _))]
      exact hMW (mem_image_of_mem _ hs.1.1)
    have hx₂ : hne'.some.2 ∈ {y : Y | y.val.2 ∈ U₂} := by
      rw [← hfix _ (hsub (mem_insert_of_mem _ rfl))]
      exact hLW (mem_image_of_mem _ hs.1.2)
    have hx₂' : hne'.some.1.val.1 ∈ U₂ := by
      have : hne'.some.1.val.1 = hne'.some.2.val.2 := hs.2
      rw [this]; exact hx₂
    exact disjoint_left.mp hdisj hx₁ hx₂'
  have hid : ∀ u, r A' u = u := eq_id_of_rel_invariant (r A') hidem hR
  -- the image of `N A'` under the first projection is a countable network of `X`
  refine ⟨(fun M : Set Y ↦ (fun y : Y ↦ y.val.1) '' M) '' N A', (ha A' hA'c).2.2.2.1.image _, ?_⟩
  intro U hU x hx
  obtain ⟨y, hy⟩ := exists_ne x
  have hW : IsOpen {w : Y | w.val.1 ∈ U} :=
    hU.preimage (continuous_fst.comp continuous_subtypeVal)
  let u : Y := ⟨(x, y), hy.symm⟩
  obtain ⟨M, hM, huM, hMW⟩ := hnet u _ hW (by rw [hid]; exact hx)
  refine ⟨_, mem_image_of_mem _ hM, ⟨u, huM, rfl⟩, ?_⟩
  rintro _ ⟨w, hw, rfl⟩
  have := hMW (mem_image_of_mem _ hw)
  rwa [hid] at this

end TopologyByExample.OpenProblems.Solutions.TbeOp4145

end
end _Consolidated_008

-- Source: TbeOp4243.lean
section _Consolidated_009

/-!
# TBE-OP-4243: Existence of `k`-weakly `n`-dimensional topological spaces

We prove `QagtPartQ2.MegaritisIliadisKWeaklyNDimSpace` (Megaritis, QAGT 35(2), Question 5.9, p. 86):
for all `1 < k ≤ n`, there exists a `k`-weakly `n`-dimensional topological space `X`, i.e. a space
whose iterated dimensional kernels `K_0 = X`, `K_{i+1} = K(K_i)` satisfy `ind(K_j) = n - j` for all
`0 ≤ j ≤ k`.

## Construction

We construct an inductive family of finite Alexandroff `T₀`-spaces `PosetTop (WeakNDimType k n)`
(equipped with the upper-set topology of a finite partial order with maximum `weakTop k n`) for all
`k ≤ n`:

- Base `k = 0`: the `(n + 1)`-element chain `Fin (n + 1)` with maximum `Fin.last n`, which has
  `ind = n` and whose punctured complement `Fin (n + 1) \ {⊤}` has `ind ≤ n - 1`.
- Step `k + 1` (with `k + 1 ≤ n`): the disjoint sum `Fin n ⊕ WeakNDimType k (n - 1)` where every
  element of `Fin n` is placed strictly below the maximum `⊤` of `WeakNDimType k (n - 1)` and
  incomparable with all other elements of `WeakNDimType k (n - 1)`.
  - Every `y ∈ WeakNDimType k (n - 1)` has `frontier (Ici (inr y)) = Fin n ⊔ frontier_Y (Ici y)`,
    whose two clopen pieces have `ind = n - 1` and `ind ≤ n - 2`, giving `ind_{inr y} = n`.
  - Every `i ∈ Fin n` has `frontier (Ici (inl i)) = {j < i} ⊔ (Y \ {⊤})`, whose two clopen pieces
    each have `ind ≤ n - 2`, giving `ind_{inl i} ≤ n - 1`.
  - Hence `ind(X) = n` and the dimensional kernel `K(X)` is precisely `range Sum.inr ≃ₜ Y`,
    completing the induction.

This formalization was generated with Gemini 4 Neon in Antigravity and submitted by
Evgenii Pavlov. Codex prepared the submission.
-/

@[expose] public section

namespace TopologyByExample.OpenProblems.Solutions.TbeOp4243

open TopologyByExample.OpenProblems TopologyByExample.OpenProblems.QagtPartQ2
open Set Topology

/-! ### General `SmallInductiveDimLe` and `SmallIndAtLe` lemmas -/

/-- Homeomorphism between `frontier V` and `frontier (e '' V)` induced by `e : X ≃ₜ Y`. -/
def homeomorphFrontier {X Y : Type} [TopologicalSpace X] [TopologicalSpace Y]
    (e : X ≃ₜ Y) (V : Set X) : ↥(frontier V) ≃ₜ ↥(frontier (e '' V)) where
  toFun z := ⟨e z.val, by rw [← e.image_frontier]; exact mem_image_of_mem e z.property⟩
  invFun w := ⟨e.symm w.val, by
    have hw : w.val ∈ e '' frontier V := by rw [e.image_frontier]; exact w.property
    obtain ⟨z, hz, hzeq⟩ := hw
    simpa only [← hzeq, Homeomorph.symm_apply_apply] using hz⟩
  left_inv z := Subtype.ext (e.symm_apply_apply z.val)
  right_inv w := Subtype.ext (e.apply_symm_apply w.val)
  continuous_toFun := (e.continuous.comp continuous_subtypeVal).subtype_mk _
  continuous_invFun := (e.symm.continuous.comp continuous_subtypeVal).subtype_mk _

/-- `SmallInductiveDimLe` is invariant under homeomorphisms. -/
lemma smallInductiveDimLe_of_homeomorph :
    ∀ (d : ℕ) {X Y : Type} [TopologicalSpace X] [TopologicalSpace Y],
      (X ≃ₜ Y) → SmallInductiveDimLe d X → SmallInductiveDimLe d Y
  | 0, _, _, _, _, e, hX => by
    intro y U hUo hyU
    obtain ⟨V, hVo, hxV, hVsub, hVfr⟩ := hX (e.symm y) (e ⁻¹' U) (hUo.preimage e.continuous)
      (by simpa only [mem_preimage, Homeomorph.apply_symm_apply] using hyU)
    refine ⟨e '' V, e.isOpenMap V hVo, ⟨e.symm y, hxV, e.apply_symm_apply y⟩, ?_, ?_⟩
    · rintro _ ⟨x, hx, rfl⟩; exact hVsub hx
    · rw [← e.image_frontier, hVfr, image_empty]
  | d + 1, _, _, _, _, e, hX => by
    intro y U hUo hyU
    obtain ⟨V, hVo, hxV, hVsub, hVfr⟩ := hX (e.symm y) (e ⁻¹' U) (hUo.preimage e.continuous)
      (by simpa only [mem_preimage, Homeomorph.apply_symm_apply] using hyU)
    refine ⟨e '' V, e.isOpenMap V hVo, ⟨e.symm y, hxV, e.apply_symm_apply y⟩, ?_,
      smallInductiveDimLe_of_homeomorph d (homeomorphFrontier e V) hVfr⟩
    rintro _ ⟨x, hx, rfl⟩; exact hVsub hx

/-- `SmallIndAtLe` is transported forward by a homeomorphism. -/
lemma smallIndAtLe_of_homeomorph {X Y : Type} [TopologicalSpace X] [TopologicalSpace Y]
    (e : X ≃ₜ Y) (x : X) : ∀ (d : ℕ), SmallIndAtLe d X x → SmallIndAtLe d Y (e x)
  | 0, hx => by
    intro U hUo hyU
    obtain ⟨V, hVo, hxV, hVsub, hVfr⟩ := hx (e ⁻¹' U) (hUo.preimage e.continuous) hyU
    refine ⟨e '' V, e.isOpenMap V hVo, ⟨x, hxV, rfl⟩, ?_, ?_⟩
    · rintro _ ⟨z, hz, rfl⟩; exact hVsub hz
    · rw [← e.image_frontier, hVfr, image_empty]
  | d + 1, hx => by
    intro U hUo hyU
    obtain ⟨V, hVo, hxV, hVsub, hVfr⟩ := hx (e ⁻¹' U) (hUo.preimage e.continuous) hyU
    refine ⟨e '' V, e.isOpenMap V hVo, ⟨x, hxV, rfl⟩, ?_,
      smallInductiveDimLe_of_homeomorph d (homeomorphFrontier e V) hVfr⟩
    rintro _ ⟨z, hz, rfl⟩; exact hVsub hz

/-- `SmallIndAtLe` is invariant under homeomorphisms. -/
lemma smallIndAtLe_iff_of_homeomorph {X Y : Type} [TopologicalSpace X] [TopologicalSpace Y]
    (e : X ≃ₜ Y) (x : X) (d : ℕ) : SmallIndAtLe d X x ↔ SmallIndAtLe d Y (e x) :=
  ⟨smallIndAtLe_of_homeomorph e x d, fun h ↦ by
    simpa only [Homeomorph.symm_apply_apply] using smallIndAtLe_of_homeomorph e.symm (e x) d h⟩

/-- `SmallIndEq` is invariant under homeomorphisms. -/
lemma smallIndEq_of_homeomorph {X Y : Type} [TopologicalSpace X] [TopologicalSpace Y]
    (e : X ≃ₜ Y) (d : ℕ) (h : SmallIndEq d X) : SmallIndEq d Y := by
  refine ⟨smallInductiveDimLe_of_homeomorph d e h.1, fun hd ↦ ?_, fun m hm hmY ↦ ?_⟩
  · obtain ⟨x⟩ := h.2.1 hd
    exact ⟨e x⟩
  · exact h.2.2 m hm (smallInductiveDimLe_of_homeomorph m e.symm hmY)

/-- `SmallInductiveDimLe d` holds for any empty space. -/
lemma smallInductiveDimLe_empty {X : Type} [TopologicalSpace X] [IsEmpty X] :
    ∀ d : ℕ, SmallInductiveDimLe d X
  | 0 => fun x ↦ isEmptyElim x
  | _ + 1 => fun x ↦ isEmptyElim x

/-- `SmallInductiveDimLe` is monotone in `d`. -/
lemma smallInductiveDimLe_mono :
    ∀ (d : ℕ) {X : Type} [TopologicalSpace X],
      SmallInductiveDimLe d X → SmallInductiveDimLe (d + 1) X
  | 0, _, _, hX => by
    intro x U hUo hxU
    obtain ⟨V, hVo, hxV, hVsub, hVfr⟩ := hX x U hUo hxU
    refine ⟨V, hVo, hxV, hVsub, ?_⟩
    intro z
    have hz : z.val ∈ (∅ : Set _) := hVfr ▸ z.property
    exact False.elim hz
  | d + 1, _, _, hX => by
    intro x U hUo hxU
    obtain ⟨V, hVo, hxV, hVsub, hVfr⟩ := hX x U hUo hxU
    exact ⟨V, hVo, hxV, hVsub, smallInductiveDimLe_mono d hVfr⟩

/-- `SmallInductiveDimLe` is monotone under `d₁ ≤ d₂`. -/
lemma smallInductiveDimLe_of_le {X : Type} [TopologicalSpace X] {d₁ d₂ : ℕ}
    (hle : d₁ ≤ d₂) (h : SmallInductiveDimLe d₁ X) : SmallInductiveDimLe d₂ X := by
  induction hle with
  | refl => exact h
  | step _ ih => exact smallInductiveDimLe_mono _ ih

/-- If `A` is clopen in `X`, then `frontier (Subtype.val '' V) = Subtype.val '' frontier V`. -/
lemma frontier_image_subtype_of_clopen {X : Type} [TopologicalSpace X] {A : Set X}
    (hA : IsClopen A) (V : Set ↥A) :
    frontier ((Subtype.val : ↥A → X) '' V) = (Subtype.val : ↥A → X) '' frontier V := by
  have hcl : closure ((Subtype.val : ↥A → X) '' V) = (Subtype.val : ↥A → X) '' closure V := by
    rw [hA.isClosed.isClosedEmbedding_subtypeVal.closure_image_eq]
  have hint : interior ((Subtype.val : ↥A → X) '' V) = (Subtype.val : ↥A → X) '' interior V := by
    apply subset_antisymm
    · intro x hx
      have hxA : x ∈ A := by
        obtain ⟨a, _, rfl⟩ := interior_subset hx
        exact a.property
      refine ⟨⟨x, hxA⟩, ?_, rfl⟩
      rw [mem_interior_iff_mem_nhds] at hx ⊢
      have hpre : (Subtype.val : ↥A → X) ⁻¹' ((Subtype.val : ↥A → X) '' V) = V :=
        preimage_image_eq V Subtype.val_injective
      rw [← hpre]
      exact continuous_subtypeVal.continuousAt.preimage_mem_nhds hx
    · rintro _ ⟨a, ha, rfl⟩
      have hopen : IsOpen ((Subtype.val : ↥A → X) '' interior V) :=
        hA.isOpen.isOpenEmbedding_subtypeVal.isOpenMap _ isOpen_interior
      exact interior_maximal (image_mono interior_subset) hopen ⟨a, ha, rfl⟩
  rw [frontier, frontier, hcl, hint, image_sdiff Subtype.val_injective]

/-- Homeomorphism between `↥S` and `↥(Subtype.val '' S)` for any subset `S` of a subtype `↥A`. -/
def subtypeImageHomeomorph {X : Type} [TopologicalSpace X] {A : Set X} (S : Set ↥A) :
    ↥S ≃ₜ ↥((Subtype.val : ↥A → X) '' S) where
  toFun w := ⟨w.val.val, mem_image_of_mem Subtype.val w.property⟩
  invFun z :=
    ⟨⟨z.val, by obtain ⟨b, _, hbz⟩ := z.property; exact hbz ▸ b.property⟩, by
      obtain ⟨b, hb, hbz⟩ := z.property
      have heq : (⟨z.val, hbz ▸ b.property⟩ : ↥A) = b := Subtype.ext hbz.symm
      exact heq ▸ hb⟩
  left_inv _ := rfl
  right_inv _ := rfl
  continuous_toFun := (continuous_subtypeVal.comp continuous_subtypeVal).subtype_mk _
  continuous_invFun := (continuous_subtypeVal.subtype_mk _).subtype_mk _

/-- `SmallInductiveDimLe d` passes to any clopen subspace. -/
lemma smallInductiveDimLe_of_clopen {X : Type} [TopologicalSpace X] {A : Set X}
    (hA : IsClopen A) (d : ℕ) (hX : SmallInductiveDimLe d X) : SmallInductiveDimLe d ↥A := by
  cases d with
  | zero =>
    intro a U hUo haU
    let U' : Set X := (Subtype.val : ↥A → X) '' U
    have hU'o : IsOpen U' := hA.isOpen.isOpenEmbedding_subtypeVal.isOpenMap U hUo
    obtain ⟨V, hVo, haV, hVsub, hVfr⟩ := hX a.val U' hU'o ⟨a, haU, rfl⟩
    let V' : Set ↥A := Subtype.val ⁻¹' V
    have hV'o : IsOpen V' := hVo.preimage continuous_subtypeVal
    have hV'img : (Subtype.val : ↥A → X) '' V' = V := by
      ext x
      constructor
      · rintro ⟨b, hb, rfl⟩; exact hb
      · intro hxV; obtain ⟨b, _, rfl⟩ := hVsub hxV; exact ⟨b, hxV, rfl⟩
    refine ⟨V', hV'o, haV, ?_, ?_⟩
    · intro b hbV; obtain ⟨c, hcU, hcb⟩ := hVsub hbV; exact Subtype.ext hcb ▸ hcU
    · have himg := frontier_image_subtype_of_clopen hA V'
      rw [hV'img, hVfr] at himg
      exact image_eq_empty.mp himg.symm
  | succ d =>
    intro a U hUo haU
    let U' : Set X := (Subtype.val : ↥A → X) '' U
    have hU'o : IsOpen U' := hA.isOpen.isOpenEmbedding_subtypeVal.isOpenMap U hUo
    obtain ⟨V, hVo, haV, hVsub, hVfr⟩ := hX a.val U' hU'o ⟨a, haU, rfl⟩
    let V' : Set ↥A := Subtype.val ⁻¹' V
    have hV'o : IsOpen V' := hVo.preimage continuous_subtypeVal
    have hV'img : (Subtype.val : ↥A → X) '' V' = V := by
      ext x
      constructor
      · rintro ⟨b, hb, rfl⟩; exact hb
      · intro hxV; obtain ⟨b, _, rfl⟩ := hVsub hxV; exact ⟨b, hxV, rfl⟩
    have hfreq : frontier V = (Subtype.val : ↥A → X) '' frontier V' := by
      rw [← hV'img, frontier_image_subtype_of_clopen hA V']
    have hfr_img : SmallInductiveDimLe d ↥((Subtype.val : ↥A → X) '' frontier V') :=
      hfreq ▸ hVfr
    refine ⟨V', hV'o, haV, ?_,
      smallInductiveDimLe_of_homeomorph d (subtypeImageHomeomorph (frontier V')).symm hfr_img⟩
    intro b hbV; obtain ⟨c, hcU, hcb⟩ := hVsub hbV; exact Subtype.ext hcb ▸ hcU

/-- If `X` is covered by two clopen sets `A` and `B` of `ind ≤ d`, then `ind(X) ≤ d`. -/
lemma smallInductiveDimLe_of_clopen_union {X : Type} [TopologicalSpace X] {A B : Set X}
    (hA : IsClopen A) (hB : IsClopen B) (hAB : A ∪ B = univ) (d : ℕ)
    (hdA : SmallInductiveDimLe d ↥A) (hdB : SmallInductiveDimLe d ↥B) :
    SmallInductiveDimLe d X := by
  have step : ∀ {C : Set X} (hC : IsClopen C) (hdC : SmallInductiveDimLe d ↥C)
      (x : X) (hxC : x ∈ C) (U : Set X) (hUo : IsOpen U) (hxU : x ∈ U),
      match d with
      | 0 => ∃ V : Set X, IsOpen V ∧ x ∈ V ∧ V ⊆ U ∧ frontier V = ∅
      | d' + 1 => ∃ V : Set X, IsOpen V ∧ x ∈ V ∧ V ⊆ U ∧
          SmallInductiveDimLe d' ↥(frontier V) := by
    intro C hC hdC x hxC U hUo hxU
    cases d with
    | zero =>
      obtain ⟨V, hVo, hxV, hVsub, hVfr⟩ :=
        hdC ⟨x, hxC⟩ (Subtype.val ⁻¹' U) (hUo.preimage continuous_subtypeVal) hxU
      refine ⟨Subtype.val '' V, hC.isOpen.isOpenEmbedding_subtypeVal.isOpenMap V hVo,
        ⟨⟨x, hxC⟩, hxV, rfl⟩, ?_, ?_⟩
      · rintro _ ⟨a, haV, rfl⟩; exact hVsub haV
      · rw [frontier_image_subtype_of_clopen hC V, hVfr, image_empty]
    | succ d' =>
      obtain ⟨V, hVo, hxV, hVsub, hVfr⟩ :=
        hdC ⟨x, hxC⟩ (Subtype.val ⁻¹' U) (hUo.preimage continuous_subtypeVal) hxU
      have hfreq := frontier_image_subtype_of_clopen hC V
      have hfr_img : SmallInductiveDimLe d' ↥((Subtype.val : ↥C → X) '' frontier V) :=
        smallInductiveDimLe_of_homeomorph d' (subtypeImageHomeomorph (frontier V)) hVfr
      refine ⟨Subtype.val '' V, hC.isOpen.isOpenEmbedding_subtypeVal.isOpenMap V hVo,
        ⟨⟨x, hxC⟩, hxV, rfl⟩, ?_, hfreq ▸ hfr_img⟩
      rintro _ ⟨a, haV, rfl⟩; exact hVsub haV
  cases d with
  | zero =>
    intro x U hUo hxU
    rcases eq_univ_iff_forall.mp hAB x with hxA | hxB
    · exact step hA hdA x hxA U hUo hxU
    · exact step hB hdB x hxB U hUo hxU
  | succ d' =>
    intro x U hUo hxU
    rcases eq_univ_iff_forall.mp hAB x with hxA | hxB
    · exact step hA hdA x hxA U hUo hxU
    · exact step hB hdB x hxB U hUo hxU

/-! ### Wrapper `PosetTop` giving any partial order the Alexandroff upper-set topology -/

/-- Wrapper equipping a partial order `P` with its Alexandroff upper-set topology. -/
structure PosetTop (P : Type) where
  /-- The underlying element of the partial order. -/
  val : P

instance {P : Type} [PartialOrder P] : PartialOrder (PosetTop P) where
  le a b := a.val ≤ b.val
  le_refl _ := le_rfl
  le_trans _ _ _ h1 h2 := le_trans h1 h2
  le_antisymm a b h1 h2 := by cases a; cases b; congr; exact le_antisymm h1 h2

instance {P : Type} [PartialOrder P] : TopologicalSpace (PosetTop P) where
  IsOpen U := IsUpperSet U
  isOpen_univ := isUpperSet_univ
  isOpen_inter _ _ hU hV := hU.inter hV
  isOpen_sUnion _ hS := isUpperSet_sUnion hS

/-- Homeomorphism between a subspace `↥S` of `PosetTop P` and `PosetTop ↥S`. -/
def subtypePosetTopHomeomorph {P : Type} [PartialOrder P] (S : Set (PosetTop P)) :
    ↥S ≃ₜ PosetTop ↥S where
  toFun a := ⟨a⟩
  invFun a := a.val
  left_inv _ := rfl
  right_inv _ := rfl
  continuous_toFun := by
    rw [continuous_def]
    intro V hVo
    refine isOpen_induced_iff.mpr
      ⟨{x : PosetTop P | ∃ a : ↥S, (⟨a⟩ : PosetTop ↥S) ∈ V ∧ a.val ≤ x}, ?_, ?_⟩
    · rintro x y hxy ⟨a, haV, hax⟩; exact ⟨a, haV, hax.trans hxy⟩
    · ext a
      constructor
      · rintro ⟨b, hbV, hba⟩; exact hVo hba hbV
      · intro haV; exact ⟨a, haV, le_rfl⟩
  continuous_invFun := by
    rw [continuous_def]
    intro V hVo
    obtain ⟨U, hUo, rfl⟩ := isOpen_induced_iff.mp hVo
    intro a b hab ha
    exact hUo hab ha

/-- An order isomorphism induces a homeomorphism between `PosetTop` spaces. -/
def posetTopHomeomorph {P Q : Type} [PartialOrder P] [PartialOrder Q] (e : P ≃o Q) :
    PosetTop P ≃ₜ PosetTop Q where
  toFun a := ⟨e a.val⟩
  invFun b := ⟨e.symm b.val⟩
  left_inv a := by cases a; simp only [OrderIso.symm_apply_apply]
  right_inv b := by cases b; simp only [OrderIso.apply_symm_apply]
  continuous_toFun := by
    rw [continuous_def]
    intro U hUo a b hab ha
    exact hUo (e.monotone hab) ha
  continuous_invFun := by
    rw [continuous_def]
    intro U hUo a b hab ha
    exact hUo (e.symm.monotone hab) ha

/-- In `PosetTop P`, `frontier (Ici x)` consists of points below some element of `Ici x` that
are not in `Ici x`. -/
lemma frontier_Ici_posetTop {P : Type} [PartialOrder P] (x : PosetTop P) :
    frontier (Ici x) = {z : PosetTop P | (∃ y : PosetTop P, x ≤ y ∧ z ≤ y) ∧ ¬ x ≤ z} := by
  have hopen : IsOpen (Ici x) := IsUpperSet.Ici x
  rw [frontier, hopen.interior_eq]
  ext z
  simp only [mem_sdiff, mem_closure_iff, mem_Ici, mem_ofPred_eq]
  constructor
  · rintro ⟨hcl, hnot⟩
    refine ⟨?_, hnot⟩
    obtain ⟨y, hyz, hyx⟩ := hcl (Ici z) (IsUpperSet.Ici z) le_rfl
    exact ⟨y, hyx, hyz⟩
  · rintro ⟨⟨y, hxy, hzy⟩, hnot⟩
    refine ⟨?_, hnot⟩
    intro U hUo hzU
    exact ⟨y, hUo hzy hzU, hxy⟩

/-- Characterization of `SmallIndAtLe 0` in `PosetTop P`. -/
lemma smallIndAtLe_zero_posetTop_iff {P : Type} [PartialOrder P] (x : PosetTop P) :
    SmallIndAtLe 0 (PosetTop P) x ↔ frontier (Ici x) = ∅ := by
  constructor
  · intro h
    obtain ⟨V, hVo, hxV, hVsub, hVfr⟩ := h (Ici x) (IsUpperSet.Ici x) le_rfl
    have hVeq : V = Ici x := subset_antisymm hVsub fun y hxy ↦ hVo hxy hxV
    rwa [← hVeq]
  · intro hfr U hUo hxU
    exact ⟨Ici x, IsUpperSet.Ici x, le_rfl, fun y hxy ↦ hUo hxy hxU, hfr⟩

/-- Characterization of `SmallIndAtLe (d + 1)` in `PosetTop P`. -/
lemma smallIndAtLe_succ_posetTop_iff {P : Type} [PartialOrder P] (d : ℕ) (x : PosetTop P) :
    SmallIndAtLe (d + 1) (PosetTop P) x ↔ SmallInductiveDimLe d ↥(frontier (Ici x)) := by
  constructor
  · intro h
    obtain ⟨V, hVo, hxV, hVsub, hVfr⟩ := h (Ici x) (IsUpperSet.Ici x) le_rfl
    have hVeq : V = Ici x := subset_antisymm hVsub fun y hxy ↦ hVo hxy hxV
    subst hVeq
    exact hVfr
  · intro hfr U hUo hxU
    exact ⟨Ici x, IsUpperSet.Ici x, le_rfl, fun y hxy ↦ hUo hxy hxU, hfr⟩

/-- `SmallInductiveDimLe d X ↔ ∀ x, SmallIndAtLe d X x`. -/
lemma smallInductiveDimLe_iff_forall_at {X : Type} [TopologicalSpace X] :
    ∀ d : ℕ, SmallInductiveDimLe d X ↔ ∀ x : X, SmallIndAtLe d X x
  | 0 => Iff.rfl
  | _ + 1 => Iff.rfl

/-- Lifting `SmallIndAtLe d` to `SmallIndAtLe (d + 1)` in `PosetTop P`. -/
lemma smallIndAtLe_mono_posetTop {P : Type} [PartialOrder P] (x : PosetTop P) :
    ∀ d : ℕ, SmallIndAtLe d (PosetTop P) x → SmallIndAtLe (d + 1) (PosetTop P) x
  | 0, h => by
    rw [smallIndAtLe_zero_posetTop_iff] at h
    rw [smallIndAtLe_succ_posetTop_iff]
    have _ : IsEmpty ↥(frontier (Ici x)) :=
      ⟨fun z ↦ by have hz : z.val ∈ (∅ : Set _) := h ▸ z.property; exact hz⟩
    exact smallInductiveDimLe_empty 0
  | d + 1, h => by
    rw [smallIndAtLe_succ_posetTop_iff] at h ⊢
    exact smallInductiveDimLe_mono d h

lemma smallIndAtLe_of_le_posetTop {P : Type} [PartialOrder P] (x : PosetTop P) {d₁ d₂ : ℕ}
    (hle : d₁ ≤ d₂) (h : SmallIndAtLe d₁ (PosetTop P) x) : SmallIndAtLe d₂ (PosetTop P) x := by
  induction hle with
  | refl => exact h
  | step _ ih => exact smallIndAtLe_mono_posetTop x _ ih

/-- Homeomorphism between `↥S` (subspace of `PosetTop P`) and `PosetTop Q` given `e : ↥S ≃o Q`
where `S : Set P` is viewed as `PosetTop.mk '' S`. -/
def subtypePosetTopIsoHomeomorph {P Q : Type} [PartialOrder P] [PartialOrder Q]
    (S : Set (PosetTop P)) (e : ↥S ≃o Q) : ↥S ≃ₜ PosetTop Q :=
  (subtypePosetTopHomeomorph S).trans (posetTopHomeomorph e)

/-! ### Exact `ind` of finite chains `PosetTop (Fin (m + 1))` -/

/-- Exact small inductive dimension of the chain `PosetTop (Fin (m + 1))` is `m`. -/
lemma smallIndEq_fin_succ : ∀ m : ℕ, SmallIndEq m (PosetTop (Fin (m + 1)))
  | 0 => by
    refine ⟨?_, fun _ ↦ ⟨⟨0⟩⟩, fun m hm ↦ (Nat.not_lt_zero m hm).elim⟩
    rw [smallInductiveDimLe_iff_forall_at]
    intro x
    rw [smallIndAtLe_zero_posetTop_iff, frontier_Ici_posetTop]
    ext z
    simp only [mem_ofPred_eq, mem_empty_iff_false, iff_false, not_and, not_not]
    intro _
    change x.val ≤ z.val
    rw [Fin.eq_zero x.val, Fin.eq_zero z.val]
  | m + 1 => by
    have ih := smallIndEq_fin_succ m
    refine ⟨?_, by simp only [Nat.add_eq_zero_iff, one_ne_zero, and_false, IsEmpty.forall_iff], ?_⟩
    · rw [smallInductiveDimLe_iff_forall_at]
      intro i
      rw [smallIndAtLe_succ_posetTop_iff]
      have hfr : ∀ z : PosetTop (Fin (m + 2)), z ∈ frontier (Ici i) ↔ z.val < i.val := by
        intro z
        rw [frontier_Ici_posetTop]
        simp only [mem_ofPred_eq]
        constructor
        · intro h; exact lt_of_not_ge (show ¬ i.val ≤ z.val from h.2)
        · intro hzi
          exact ⟨⟨i, le_rfl, show z.val ≤ i.val from le_of_lt hzi⟩,
            show ¬ i.val ≤ z.val from not_le_of_gt hzi⟩
      cases hi : i.val.val with
      | zero =>
        have _ : IsEmpty ↥(frontier (Ici i)) := ⟨fun z ↦ by
          have hz : z.val.val.val < i.val.val := (hfr z.val).mp z.property
          rw [hi] at hz
          exact Nat.not_lt_zero _ hz⟩
        exact smallInductiveDimLe_empty m
      | succ r =>
        have hr_le : r ≤ m := by
          have : r + 1 < m + 2 := hi ▸ i.val.isLt
          omega
        let e : ↥(frontier (Ici i)) ≃o Fin (r + 1) :=
          { toFun := fun z ↦ ⟨z.val.val.val, by
              have hz : z.val.val < i.val := (hfr z.val).mp z.property
              exact hi ▸ hz⟩
            invFun := fun k ↦ ⟨⟨⟨k.val, by omega⟩⟩, (hfr _).mpr (by
              change k.val < i.val.val; omega)⟩
            left_inv := fun z ↦ by
              cases z with
              | mk a ha =>
                cases a with
                | mk x =>
                  exact Subtype.ext (congrArg PosetTop.mk (Fin.ext rfl))
            right_inv := fun _ ↦ Fin.ext rfl
            map_rel_iff' := fun {_ _} ↦ Iff.rfl }
        exact smallInductiveDimLe_of_le hr_le
          (smallInductiveDimLe_of_homeomorph r (subtypePosetTopIsoHomeomorph _ e).symm
            (smallIndEq_fin_succ r).1)
    · intro k hk hdim
      have hle : k ≤ m := Nat.lt_succ_iff.mp hk
      have hdim_m := smallInductiveDimLe_of_le hle hdim
      have hlast := (smallInductiveDimLe_iff_forall_at m).mp hdim_m ⟨Fin.last (m + 1)⟩
      have hfr : ∀ z : PosetTop (Fin (m + 2)),
          z ∈ frontier (Ici (⟨Fin.last (m + 1)⟩ : PosetTop (Fin (m + 2)))) ↔
            z.val < Fin.last (m + 1) := by
        intro z
        rw [frontier_Ici_posetTop]
        simp only [mem_ofPred_eq]
        exact ⟨fun h ↦ lt_of_not_ge (show ¬ Fin.last (m + 1) ≤ z.val from h.2),
          fun h ↦ ⟨⟨⟨Fin.last (m + 1)⟩, le_rfl, show z.val ≤ Fin.last (m + 1) from le_of_lt h⟩,
            show ¬ Fin.last (m + 1) ≤ z.val from not_le_of_gt h⟩⟩
      cases m with
      | zero =>
        rw [smallIndAtLe_zero_posetTop_iff] at hlast
        have h0 : (⟨0⟩ : PosetTop (Fin 2)) ∈
            frontier (Ici (⟨Fin.last 1⟩ : PosetTop (Fin 2))) := (hfr _).mpr (by decide)
        rw [hlast] at h0
        exact h0
      | succ m' =>
        rw [smallIndAtLe_succ_posetTop_iff] at hlast
        let e : ↥(frontier (Ici (⟨Fin.last (m' + 2)⟩ : PosetTop (Fin (m' + 3))))) ≃o
            Fin (m' + 2) :=
          { toFun := fun z ↦ ⟨z.val.val.val, (hfr z.val).mp z.property⟩
            invFun := fun k ↦ ⟨⟨⟨k.val, by omega⟩⟩, (hfr _).mpr k.isLt⟩
            left_inv := fun z ↦ by
              cases z with
              | mk a ha =>
                cases a with
                | mk x =>
                  exact Subtype.ext (congrArg PosetTop.mk (Fin.ext rfl))
            right_inv := fun _ ↦ Fin.ext rfl
            map_rel_iff' := fun {_ _} ↦ Iff.rfl }
        have hbad := smallInductiveDimLe_of_homeomorph m' (subtypePosetTopIsoHomeomorph _ e) hlast
        exact ih.2.2 m' (Nat.lt_succ_self m') hbad

/-! ### Inductive poset family `WeakNDimType k n` -/

/-- Inductive carrier for the `k`-weakly `n`-dimensional finite poset (used for `k ≤ n`). -/
def WeakNDimType : ℕ → ℕ → Type
  | 0, n => Fin (n + 1)
  | k + 1, n => Fin n ⊕ WeakNDimType k (n - 1)

/-- Maximum element of `WeakNDimType k n`. -/
def weakTop : ∀ (k n : ℕ), WeakNDimType k n
  | 0, n => Fin.last n
  | k + 1, n => Sum.inr (weakTop k (n - 1))

/-- Order relation on `WeakNDimType k n`. -/
def weakLe : ∀ {k n : ℕ}, WeakNDimType k n → WeakNDimType k n → Prop
  | 0, _, a, b => Fin.val a ≤ Fin.val b
  | _ + 1, _, Sum.inl i, Sum.inl j => i ≤ j
  | k + 1, n, Sum.inl _, Sum.inr y => y = weakTop k (n - 1)
  | _ + 1, _, Sum.inr _, Sum.inl _ => False
  | _ + 1, _, Sum.inr y₁, Sum.inr y₂ => weakLe y₁ y₂

lemma weakLe_top : ∀ {k n : ℕ} (x : WeakNDimType k n), weakLe x (weakTop k n)
  | 0, _, a => Fin.le_last a
  | _ + 1, _, Sum.inl _ => rfl
  | _ + 1, _, Sum.inr y => weakLe_top y

lemma weakLe_refl : ∀ {k n : ℕ} (x : WeakNDimType k n), weakLe x x
  | 0, _, _ => Nat.le_refl _
  | _ + 1, _, Sum.inl _ => le_rfl
  | _ + 1, _, Sum.inr y => weakLe_refl y

lemma weakLe_antisymm :
    ∀ {k n : ℕ} {x y : WeakNDimType k n}, weakLe x y → weakLe y x → x = y
  | 0, _, _, _, h1, h2 => Fin.ext (Nat.le_antisymm h1 h2)
  | _ + 1, _, Sum.inl _, Sum.inl _, h1, h2 => congrArg Sum.inl (le_antisymm h1 h2)
  | _ + 1, _, Sum.inl _, Sum.inr _, _, h2 => False.elim h2
  | _ + 1, _, Sum.inr _, Sum.inl _, h1, _ => False.elim h1
  | _ + 1, _, Sum.inr _, Sum.inr _, h1, h2 => congrArg Sum.inr (weakLe_antisymm h1 h2)

lemma weakLe_trans (k : ℕ) :
    ∀ {n : ℕ} {x y z : WeakNDimType k n}, weakLe x y → weakLe y z → weakLe x z := by
  induction k with
  | zero => exact fun h1 h2 ↦ Nat.le_trans h1 h2
  | succ k ih =>
    intro n x y z h1 h2
    cases x with
    | inl i =>
      cases y with
      | inl j =>
        cases z with
        | inl l => exact le_trans h1 h2
        | inr w => exact h2
      | inr u =>
        cases z with
        | inl l => exact False.elim h2
        | inr w =>
          change u = weakTop k (n - 1) at h1
          change weakLe u w at h2
          subst h1
          exact weakLe_antisymm (weakLe_top w) h2
    | inr u =>
      cases y with
      | inl j => exact False.elim h1
      | inr v =>
        cases z with
        | inl l => exact False.elim h2
        | inr w => exact ih h1 h2

instance instPartialOrderWeakNDim (k n : ℕ) : PartialOrder (WeakNDimType k n) where
  le := weakLe
  le_refl := weakLe_refl
  le_trans := fun _ _ _ ↦ weakLe_trans k
  le_antisymm := fun _ _ ↦ weakLe_antisymm

/-- For any subset `S` of `PosetTop (WeakNDimType (k + 1) (m + 1))` not containing `weakTop`,
`S` decomposes into two clopen pieces corresponding to `Sum.inl` and `Sum.inr`, homeomorphic
to the corresponding subspaces of `PosetTop (Fin (m + 1))` and `PosetTop (WeakNDimType k m)`. -/
lemma split_weak_clopen {k m : ℕ}
    (S : Set (PosetTop (WeakNDimType (k + 1) (m + 1))))
    (hnot : (⟨weakTop (k + 1) (m + 1)⟩ : PosetTop (WeakNDimType (k + 1) (m + 1))) ∉ S) :
    let SA : Set (PosetTop (Fin (m + 1))) := {i | (⟨Sum.inl i.val⟩ : PosetTop _) ∈ S}
    let SB : Set (PosetTop (WeakNDimType k m)) := {y | (⟨Sum.inr y.val⟩ : PosetTop _) ∈ S}
    (∀ d : ℕ, SmallInductiveDimLe d ↥SA → SmallInductiveDimLe d ↥SB →
      SmallInductiveDimLe d ↥S) ∧
    (∀ d : ℕ, SmallInductiveDimLe d ↥S → SmallInductiveDimLe d ↥SA) := by
  intro SA SB
  let X := WeakNDimType (k + 1) (m + 1)
  let Y := WeakNDimType k m
  let A : Set ↥S := {z : ↥S | ∃ i : Fin (m + 1), z.val.val = Sum.inl i}
  let B : Set ↥S := {z : ↥S | ∃ y : Y, z.val.val = Sum.inr y}
  have hAopen : IsOpen A := by
    refine isOpen_induced_iff.mpr
      ⟨{x : PosetTop X | (∃ i : Fin (m + 1), x.val = Sum.inl i) ∨ x.val = weakTop (k + 1) (m + 1)},
        ?_, ?_⟩
    · rintro ⟨x₁⟩ ⟨x₂⟩ hle hx₁
      rcases hx₁ with ⟨i, hi⟩ | htop
      · subst hi
        cases x₂ with
        | inl j => exact Or.inl ⟨j, rfl⟩
        | inr y => exact Or.inr (congrArg Sum.inr hle)
      · subst htop
        cases x₂ with
        | inl j => exact False.elim hle
        | inr y =>
          have hle' : weakLe (weakTop k m) y := hle
          exact Or.inr (congrArg Sum.inr (weakLe_antisymm (weakLe_top y) hle'))
    · ext ⟨⟨x⟩, hxS⟩
      simp only [mem_preimage, mem_ofPred_eq, A]
      constructor
      · rintro (h | htop)
        · exact h
        · exact False.elim (hnot (by cases htop; exact hxS))
      · exact Or.inl
  have hBopen : IsOpen B := by
    refine isOpen_induced_iff.mpr ⟨{x : PosetTop X | ∃ y : Y, x.val = Sum.inr y}, ?_, rfl⟩
    rintro ⟨x₁⟩ ⟨x₂⟩ hle ⟨y₁, hy₁⟩
    subst hy₁
    cases x₂ with
    | inl j => exact False.elim hle
    | inr y₂ => exact ⟨y₂, rfl⟩
  have hBcompl : B = Aᶜ := by
    ext ⟨⟨x⟩, _⟩
    cases x with
    | inl i => simp only [mem_compl_iff, mem_ofPred_eq, A, B, reduceCtorEq, exists_false,
        false_iff, not_not]; exact ⟨i, rfl⟩
    | inr y => simp only [mem_compl_iff, mem_ofPred_eq, A, B, reduceCtorEq, exists_false,
        not_false_eq_true, iff_true]; exact ⟨y, rfl⟩
  have hAcompl : A = Bᶜ := by
    rw [hBcompl, compl_compl]
  have hAclopen : IsClopen A := ⟨by rw [hAcompl]; exact hBopen.isClosed_compl, hAopen⟩
  have hBclopen : IsClopen B := ⟨by rw [hBcompl]; exact hAopen.isClosed_compl, hBopen⟩
  have hAB : A ∪ B = univ := by
    rw [hBcompl, union_compl_self]
  let eA : ↥A ≃ₜ ↥SA :=
    { toFun := fun z ↦ ⟨⟨Classical.choose z.property⟩, by
        rcases z with ⟨⟨⟨x⟩, hxS⟩, hAz⟩
        have hspec : x = Sum.inl (Classical.choose hAz) := Classical.choose_spec hAz
        change (⟨Sum.inl (Classical.choose hAz)⟩ : PosetTop X) ∈ S
        exact hspec ▸ hxS⟩
      invFun := fun a ↦ ⟨⟨⟨Sum.inl a.val.val⟩, a.property⟩, ⟨a.val.val, rfl⟩⟩
      left_inv := fun z ↦ by
        apply Subtype.ext; apply Subtype.ext
        cases z with
        | mk b hb =>
          cases b with
          | mk c hc =>
            cases c with
            | mk x =>
              exact congrArg PosetTop.mk (Classical.choose_spec hb).symm
      right_inv := fun a ↦ by
        apply Subtype.ext
        cases a with
        | mk b hb =>
          cases b with
          | mk i =>
            exact congrArg PosetTop.mk (Sum.inl.inj (Classical.choose_spec
              (⟨i, rfl⟩ : ∃ j, (Sum.inl i : X) = Sum.inl j)).symm)
      continuous_toFun := by
        rw [continuous_induced_rng, continuous_def]
        intro U hUo
        refine isOpen_induced_iff.mpr ⟨Subtype.val ⁻¹'
          {x : PosetTop X | (∃ i : Fin (m + 1), x.val = Sum.inl i ∧ (⟨i⟩ : PosetTop _) ∈ U) ∨
            x.val = weakTop (k + 1) (m + 1)}, ?_, ?_⟩
        · refine isOpen_induced_iff.mpr ⟨_, ?_, rfl⟩
          rintro ⟨x₁⟩ ⟨x₂⟩ hle hx₁
          rcases hx₁ with ⟨i, hi, hiU⟩ | htop
          · subst hi
            cases x₂ with
            | inl j => exact Or.inl ⟨j, rfl, hUo hle hiU⟩
            | inr y => exact Or.inr (congrArg Sum.inr hle)
          · subst htop
            cases x₂ with
            | inl j => exact False.elim hle
            | inr y =>
              have hle' : weakLe (weakTop k m) y := hle
              exact Or.inr (congrArg Sum.inr (weakLe_antisymm (weakLe_top y) hle'))
        · ext ⟨⟨⟨x⟩, hxS⟩, hAz⟩
          simp only [mem_preimage]
          have hspec : x = Sum.inl (Classical.choose hAz) := Classical.choose_spec hAz
          constructor
          · rintro (⟨j, hj, hjU⟩ | htop)
            · have heq : Classical.choose hAz = j := Sum.inl.inj (hspec.symm.trans hj)
              change (⟨Classical.choose hAz⟩ : PosetTop _) ∈ U
              exact heq ▸ hjU
            · exact False.elim (Sum.inl_ne_inr (hspec.symm.trans htop))
          · intro hmem
            exact Or.inl ⟨Classical.choose hAz, hspec, hmem⟩
      continuous_invFun := by
        rw [continuous_induced_rng, continuous_induced_rng, continuous_def]
        intro U hUo
        refine isOpen_induced_iff.mpr
          ⟨{i : PosetTop (Fin (m + 1)) | (⟨Sum.inl i.val⟩ : PosetTop X) ∈ U}, ?_, rfl⟩
        rintro ⟨i₁⟩ ⟨i₂⟩ hle hi₁
        exact hUo hle hi₁ }
  let eB : ↥B ≃ₜ ↥SB :=
    { toFun := fun z ↦ ⟨⟨Classical.choose z.property⟩, by
        rcases z with ⟨⟨⟨x⟩, hxS⟩, hBz⟩
        have hspec : x = Sum.inr (Classical.choose hBz) := Classical.choose_spec hBz
        change (⟨Sum.inr (Classical.choose hBz)⟩ : PosetTop X) ∈ S
        exact hspec ▸ hxS⟩
      invFun := fun b ↦ ⟨⟨⟨Sum.inr b.val.val⟩, b.property⟩, ⟨b.val.val, rfl⟩⟩
      left_inv := fun z ↦ by
        apply Subtype.ext; apply Subtype.ext
        cases z with
        | mk b hb =>
          cases b with
          | mk c hc =>
            cases c with
            | mk x =>
              exact congrArg PosetTop.mk (Classical.choose_spec hb).symm
      right_inv := fun b ↦ by
        apply Subtype.ext
        cases b with
        | mk c hc =>
          cases c with
          | mk y =>
            exact congrArg PosetTop.mk (Sum.inr.inj (Classical.choose_spec
              (⟨y, rfl⟩ : ∃ v, (Sum.inr y : X) = Sum.inr v)).symm)
      continuous_toFun := by
        rw [continuous_induced_rng, continuous_def]
        intro U hUo
        refine isOpen_induced_iff.mpr ⟨Subtype.val ⁻¹'
          {x : PosetTop X | ∃ y : Y, x.val = Sum.inr y ∧ (⟨y⟩ : PosetTop Y) ∈ U}, ?_, ?_⟩
        · refine isOpen_induced_iff.mpr ⟨_, ?_, rfl⟩
          rintro ⟨x₁⟩ ⟨x₂⟩ hle ⟨y₁, hy₁, hy₁U⟩
          subst hy₁
          cases x₂ with
          | inl j => exact False.elim hle
          | inr y₂ => exact ⟨y₂, rfl, hUo hle hy₁U⟩
        · ext ⟨⟨⟨x⟩, hxS⟩, hBz⟩
          simp only [mem_preimage]
          have hspec : x = Sum.inr (Classical.choose hBz) := Classical.choose_spec hBz
          constructor
          · rintro ⟨y, hy, hyU⟩
            have heq : Classical.choose hBz = y := Sum.inr.inj (hspec.symm.trans hy)
            change (⟨Classical.choose hBz⟩ : PosetTop Y) ∈ U
            exact heq ▸ hyU
          · intro hmem
            exact ⟨Classical.choose hBz, hspec, hmem⟩
      continuous_invFun := by
        rw [continuous_induced_rng, continuous_induced_rng, continuous_def]
        intro U hUo
        refine isOpen_induced_iff.mpr ⟨{y : PosetTop Y | (⟨Sum.inr y.val⟩ : PosetTop X) ∈ U},
          ?_, rfl⟩
        rintro ⟨y₁⟩ ⟨y₂⟩ hle hy₁
        exact hUo hle hy₁ }
  refine ⟨fun d hdA hdB ↦ ?_, fun d hdS ↦ ?_⟩
  · exact smallInductiveDimLe_of_clopen_union hAclopen hBclopen hAB d
      (smallInductiveDimLe_of_homeomorph d eA.symm hdA)
      (smallInductiveDimLe_of_homeomorph d eB.symm hdB)
  · exact smallInductiveDimLe_of_homeomorph d eA
      (smallInductiveDimLe_of_clopen hAclopen d hdS)

/-- Lift an `IsKWeaklyNDim k (n - 1)` witness on `Y` across a homeomorphism
`Y ≃ₜ ↥(dimKernelNat n X)`. -/
lemma isKWeaklyNDim_step {X Y : Type} [TopologicalSpace X] [TopologicalSpace Y]
    {k n : ℕ} (e : Y ≃ₜ ↥(dimKernelNat n X))
    (hXeq : SmallIndEq n X) (hY : IsKWeaklyNDim k (n - 1) Y) :
    IsKWeaklyNDim (k + 1) n X := by
  obtain ⟨KY, hKY0, hKYstep, hKYdim⟩ := hY
  let emb : Y → X := fun y ↦ (e y).val
  have hemb_inj : Function.Injective emb := Subtype.val_injective.comp e.injective
  let KX : Fin (k + 2) → Set X := Fin.cases univ (fun j ↦ emb '' KY j)
  have hKX_succ : ∀ j : Fin (k + 1), KX j.succ = emb '' KY j := fun _ ↦ rfl
  let hsub_homeo : ∀ j : Fin (k + 1), ↥(KY j) ≃ₜ ↥(KX j.succ) := fun j ↦
    { toFun := fun y ↦ ⟨emb y.val, ⟨y.val, y.property, rfl⟩⟩
      invFun := fun x ↦
        let hx : x.val ∈ emb '' KY j := x.property
        ⟨Classical.choose hx, (Classical.choose_spec hx).1⟩
      left_inv := fun y ↦ Subtype.ext (hemb_inj (Classical.choose_spec
        (⟨y.val, y.property, rfl⟩ : emb y.val ∈ emb '' KY j)).2)
      right_inv := fun x ↦ Subtype.ext (Classical.choose_spec
        (x.property : x.val ∈ emb '' KY j)).2
      continuous_toFun :=
        ((continuous_subtypeVal.comp e.continuous).comp continuous_subtypeVal).subtype_mk _
      continuous_invFun := by
        have hcomp : (fun x : ↥(KX j.succ) ↦
            (Classical.choose (x.property : x.val ∈ emb '' KY j) : Y)) =
            fun x : ↥(KX j.succ) ↦ e.symm ⟨x.val, by
              obtain ⟨y, _, hy⟩ := (x.property : x.val ∈ emb '' KY j)
              exact hy ▸ (e y).property⟩ := by
          funext x
          have hspec := (Classical.choose_spec (x.property : x.val ∈ emb '' KY j)).2
          apply e.injective
          apply Subtype.ext
          rw [e.apply_symm_apply]
          exact hspec
        refine Continuous.subtype_mk ?_ _
        rw [hcomp]
        exact e.symm.continuous.comp (continuous_subtypeVal.subtype_mk _) }
  refine ⟨KX, rfl, ?_, ?_⟩
  · intro i
    refine Fin.cases ?_ ?_ i
    · change emb '' KY 0 =
        (Subtype.val : ↥(univ : Set X) → X) '' dimKernelNat (n - 0) ↥(univ : Set X)
      rw [hKY0, Nat.sub_zero]
      have hrange : emb '' univ = dimKernelNat n X := by
        ext x
        simp only [mem_image, mem_univ, true_and, emb]
        constructor
        · rintro ⟨y, rfl⟩; exact (e y).property
        · intro hx; exact ⟨e.symm ⟨x, hx⟩, congrArg Subtype.val (e.apply_symm_apply ⟨x, hx⟩)⟩
      rw [hrange]
      ext x
      simp only [mem_image, Subtype.exists, mem_univ, exists_true_left]
      let euniv : X ≃ₜ ↥(univ : Set X) := (Homeomorph.Set.univ X).symm
      constructor
      · intro hx
        refine ⟨x, ?_, rfl⟩
        exact ⟨(smallIndAtLe_iff_of_homeomorph euniv x n).mp hx.1,
          fun m hm ↦ mt (smallIndAtLe_iff_of_homeomorph euniv x m).mpr (hx.2 m hm)⟩
      · rintro ⟨x', hx', rfl⟩
        exact ⟨(smallIndAtLe_iff_of_homeomorph euniv x' n).mpr hx'.1,
          fun m hm ↦ mt (smallIndAtLe_iff_of_homeomorph euniv x' m).mp (hx'.2 m hm)⟩
    · intro j
      have hdim_eq : n - j.succ.val = n - 1 - j.val := by
        simp only [Fin.val_succ, Nat.sub_sub, Nat.add_comm]
      have hcast : j.succ.castSucc = j.castSucc.succ := rfl
      change emb '' KY j.succ =
        (Subtype.val : ↥(KX j.succ.castSucc) → X) ''
          dimKernelNat (n - j.succ.val) ↥(KX j.succ.castSucc)
      rw [hcast, hKYstep j]
      let eh := hsub_homeo j.castSucc
      have heh_val : ∀ y : ↥(KY j.castSucc), (eh y).val = emb y.val := fun _ ↦ rfl
      ext x
      simp only [mem_image]
      constructor
      · rintro ⟨_, ⟨y, hyK, rfl⟩, rfl⟩
        refine ⟨eh y, ?_, heh_val y⟩
        rw [hdim_eq]
        exact ⟨(smallIndAtLe_iff_of_homeomorph eh y _).mp hyK.1,
          fun m hm ↦ mt (smallIndAtLe_iff_of_homeomorph eh y m).mpr (hyK.2 m hm)⟩
      · rintro ⟨z, hzK, rfl⟩
        let y := eh.symm z
        have hyz : eh y = z := eh.apply_symm_apply z
        have hval : emb y.val = z.val := (heh_val y).symm.trans (congrArg Subtype.val hyz)
        refine ⟨y.val, ⟨y, ?_, rfl⟩, hval⟩
        rw [← hdim_eq]
        rw [← hyz] at hzK
        exact ⟨(smallIndAtLe_iff_of_homeomorph eh y _).mpr hzK.1,
          fun m hm ↦ mt (smallIndAtLe_iff_of_homeomorph eh y m).mp (hzK.2 m hm)⟩
  · intro j
    refine Fin.cases ?_ ?_ j
    · change SmallIndEq (n - 0) ↥(univ : Set X)
      rw [Nat.sub_zero]
      exact smallIndEq_of_homeomorph (Homeomorph.Set.univ X).symm n hXeq
    · intro j'
      have hdim_eq : n - j'.succ.val = n - 1 - j'.val := by
        simp only [Fin.val_succ, Nat.sub_sub, Nat.add_comm]
      rw [hdim_eq]
      exact smallIndEq_of_homeomorph (hsub_homeo j') (n - 1 - j'.val) (hKYdim j')

lemma weakNDim_fr_inr_inl {k m : ℕ} (y : WeakNDimType k m) (i : Fin (m + 1)) :
    (⟨Sum.inl i⟩ : PosetTop (WeakNDimType (k + 1) (m + 1))) ∈
      frontier (Ici (⟨Sum.inr y⟩ : PosetTop (WeakNDimType (k + 1) (m + 1)))) := by
  rw [frontier_Ici_posetTop]
  exact ⟨⟨⟨Sum.inr (weakTop k m)⟩, weakLe_top y, rfl⟩, id⟩

lemma weakNDim_fr_inr_inr {k m : ℕ} (y z : WeakNDimType k m) :
    (⟨Sum.inr z⟩ : PosetTop (WeakNDimType (k + 1) (m + 1))) ∈
      frontier (Ici (⟨Sum.inr y⟩ : PosetTop (WeakNDimType (k + 1) (m + 1)))) ↔
      (⟨z⟩ : PosetTop (WeakNDimType k m)) ∈ frontier (Ici (⟨y⟩ : PosetTop (WeakNDimType k m))) := by
  rw [frontier_Ici_posetTop, frontier_Ici_posetTop]
  simp only [mem_ofPred_eq]
  constructor
  · rintro ⟨⟨⟨w⟩, hyw, hzw⟩, hnot⟩
    cases w with
    | inl _ => exact False.elim hyw
    | inr u => exact ⟨⟨⟨u⟩, hyw, hzw⟩, hnot⟩
  · rintro ⟨⟨⟨u⟩, hyu, hzu⟩, hnot⟩
    exact ⟨⟨⟨Sum.inr u⟩, hyu, hzu⟩, hnot⟩

lemma weakNDim_fr_inl_inl {k m : ℕ} (i j : Fin (m + 1)) :
    (⟨Sum.inl j⟩ : PosetTop (WeakNDimType (k + 1) (m + 1))) ∈
      frontier (Ici (⟨Sum.inl i⟩ : PosetTop (WeakNDimType (k + 1) (m + 1)))) ↔ j < i := by
  rw [frontier_Ici_posetTop]
  simp only [mem_ofPred_eq]
  constructor
  · rintro ⟨_, hnot⟩; exact lt_of_not_ge (show ¬ i ≤ j from hnot)
  · intro hji
    exact ⟨⟨⟨Sum.inl i⟩, le_rfl, show j ≤ i from le_of_lt hji⟩,
      show ¬ i ≤ j from not_le_of_gt hji⟩

lemma weakNDim_fr_inl_inr {k m : ℕ} (i : Fin (m + 1)) (y : WeakNDimType k m) :
    (⟨Sum.inr y⟩ : PosetTop (WeakNDimType (k + 1) (m + 1))) ∈
      frontier (Ici (⟨Sum.inl i⟩ : PosetTop (WeakNDimType (k + 1) (m + 1)))) ↔
      y ≠ weakTop k m := by
  rw [frontier_Ici_posetTop]
  simp only [mem_ofPred_eq]
  constructor
  · rintro ⟨_, hnot⟩; exact hnot
  · intro hne; exact ⟨⟨⟨Sum.inr (weakTop k m)⟩, rfl, weakLe_top y⟩, hne⟩

/-- Local small inductive dimension at every point `Sum.inr y` is exactly `m + 1`. -/
lemma weakNDim_inr_at {k m : ℕ} (ihEq : SmallIndEq m (PosetTop (WeakNDimType k m)))
    (y : WeakNDimType k m) :
    SmallIndAtLe (m + 1) (PosetTop (WeakNDimType (k + 1) (m + 1))) ⟨Sum.inr y⟩ ∧
    ¬ SmallIndAtLe m (PosetTop (WeakNDimType (k + 1) (m + 1))) ⟨Sum.inr y⟩ := by
  let X := WeakNDimType (k + 1) (m + 1)
  let Y := WeakNDimType k m
  let F := frontier (Ici (⟨Sum.inr y⟩ : PosetTop X))
  have hnot : (⟨weakTop (k + 1) (m + 1)⟩ : PosetTop X) ∉ F := by
    intro hmem
    change (⟨weakTop (k + 1) (m + 1)⟩ : PosetTop X) ∈
      frontier (Ici (⟨Sum.inr y⟩ : PosetTop X)) at hmem
    rw [frontier_Ici_posetTop] at hmem
    exact hmem.2 (weakLe_top y)
  obtain ⟨hsplit_up, hsplit_down⟩ := split_weak_clopen F hnot
  have hSAeq : {i : PosetTop (Fin (m + 1)) | (⟨Sum.inl i.val⟩ : PosetTop X) ∈ F} = univ :=
    eq_univ_iff_forall.mpr fun i ↦ weakNDim_fr_inr_inl y i.val
  have hSBeq : {z : PosetTop Y | (⟨Sum.inr z.val⟩ : PosetTop X) ∈ F} =
      frontier (Ici (⟨y⟩ : PosetTop Y)) := by
    ext ⟨z⟩; exact weakNDim_fr_inr_inr y z
  have hdimSA : SmallInductiveDimLe m
      ↥({i : PosetTop (Fin (m + 1)) | (⟨Sum.inl i.val⟩ : PosetTop X) ∈ F}) := by
    rw [hSAeq]
    exact smallInductiveDimLe_of_homeomorph m (Homeomorph.Set.univ _).symm
      (smallIndEq_fin_succ m).1
  have hdimSB : SmallInductiveDimLe m
      ↥({z : PosetTop Y | (⟨Sum.inr z.val⟩ : PosetTop X) ∈ F}) := by
    rw [hSBeq]
    have hy_at := (smallInductiveDimLe_iff_forall_at m).mp ihEq.1 ⟨y⟩
    cases m with
    | zero =>
      rw [smallIndAtLe_zero_posetTop_iff] at hy_at
      have _ : IsEmpty ↥(frontier (Ici (⟨y⟩ : PosetTop Y))) :=
        ⟨fun z ↦ by have hz : z.val ∈ (∅ : Set _) := hy_at ▸ z.property; exact hz⟩
      exact smallInductiveDimLe_empty 0
    | succ m' =>
      rw [smallIndAtLe_succ_posetTop_iff] at hy_at
      exact smallInductiveDimLe_mono m' hy_at
  constructor
  · rw [smallIndAtLe_succ_posetTop_iff]
    exact hsplit_up m hdimSA hdimSB
  · cases m with
    | zero =>
      rw [smallIndAtLe_zero_posetTop_iff]
      intro hfeq
      have h0 : (⟨Sum.inl 0⟩ : PosetTop X) ∈ frontier (Ici (⟨Sum.inr y⟩ : PosetTop X)) :=
        weakNDim_fr_inr_inl y 0
      rw [hfeq] at h0
      exact h0
    | succ m' =>
      rw [smallIndAtLe_succ_posetTop_iff]
      intro hFdim
      have hAdim : SmallInductiveDimLe m'
          ↥({i : PosetTop (Fin (m' + 2)) | (⟨Sum.inl i.val⟩ : PosetTop X) ∈ F}) :=
        hsplit_down m' hFdim
      rw [hSAeq] at hAdim
      exact (smallIndEq_fin_succ (m' + 1)).2.2 m' (Nat.lt_succ_self m')
        (smallInductiveDimLe_of_homeomorph m' (Homeomorph.Set.univ _) hAdim)

/-- Local small inductive dimension at every point `Sum.inl i` is at most `m`. -/
lemma weakNDim_inl_at {k m : ℕ}
    (ihPunct : ∀ m' : ℕ, m = m' + 1 →
      SmallInductiveDimLe m' ↥({x : PosetTop (WeakNDimType k m) | x.val ≠ weakTop k m}))
    (ihZero : m = 0 → {x : PosetTop (WeakNDimType k m) | x.val ≠ weakTop k m} = ∅)
    (i : Fin (m + 1)) :
    SmallIndAtLe m (PosetTop (WeakNDimType (k + 1) (m + 1))) ⟨Sum.inl i⟩ := by
  let X := WeakNDimType (k + 1) (m + 1)
  let Y := WeakNDimType k m
  cases m with
  | zero =>
    rw [smallIndAtLe_zero_posetTop_iff]
    ext ⟨x⟩
    simp only [mem_empty_iff_false, iff_false]
    cases x with
    | inl j =>
      rw [weakNDim_fr_inl_inl i j]
      have : j.val < i.val → False := by omega
      exact this
    | inr y =>
      rw [weakNDim_fr_inl_inr i y]
      intro hne
      have hmem : (⟨y⟩ : PosetTop Y) ∈ {u : PosetTop Y | u.val ≠ weakTop k 0} := hne
      rw [ihZero rfl] at hmem
      exact hmem
  | succ m' =>
    rw [smallIndAtLe_succ_posetTop_iff]
    let F := frontier (Ici (⟨Sum.inl i⟩ : PosetTop X))
    have hnot : (⟨weakTop (k + 1) (m' + 2)⟩ : PosetTop X) ∉ F := by
      rw [show (⟨weakTop (k + 1) (m' + 2)⟩ : PosetTop X) = ⟨Sum.inr (weakTop k (m' + 1))⟩
        from rfl, weakNDim_fr_inl_inr]
      exact fun h ↦ h rfl
    obtain ⟨hsplit_up, _⟩ := split_weak_clopen F hnot
    have hSAeq : {j : PosetTop (Fin (m' + 2)) | (⟨Sum.inl j.val⟩ : PosetTop X) ∈ F} =
        {j : PosetTop (Fin (m' + 2)) | j.val < i} := by
      ext ⟨j⟩; exact weakNDim_fr_inl_inl i j
    have hSBeq : {y : PosetTop Y | (⟨Sum.inr y.val⟩ : PosetTop X) ∈ F} =
        {y : PosetTop Y | y.val ≠ weakTop k (m' + 1)} := by
      ext ⟨y⟩; exact weakNDim_fr_inl_inr i y
    have hdimSA : SmallInductiveDimLe m'
        ↥({j : PosetTop (Fin (m' + 2)) | (⟨Sum.inl j.val⟩ : PosetTop X) ∈ F}) := by
      rw [hSAeq]
      cases hi : i.val with
      | zero =>
        have _ : IsEmpty ↥({j : PosetTop (Fin (m' + 2)) | j.val < i}) := ⟨fun z ↦ by
          have hz : z.val.val.val < i.val := z.property
          rw [hi] at hz; exact Nat.not_lt_zero _ hz⟩
        exact smallInductiveDimLe_empty m'
      | succ r =>
        have hr_le : r ≤ m' := by have : r + 1 < m' + 2 := hi ▸ i.isLt; omega
        let eA : ↥({j : PosetTop (Fin (m' + 2)) | j.val < i}) ≃o Fin (r + 1) :=
          { toFun := fun z ↦ ⟨z.val.val.val, by
              have hz : z.val.val < i := z.property
              exact hi ▸ hz⟩
            invFun := fun j ↦ ⟨⟨⟨j.val, by omega⟩⟩, by change j.val < i.val; omega⟩
            left_inv := fun z ↦ by
              cases z with
              | mk a ha =>
                cases a with
                | mk x =>
                  exact Subtype.ext (congrArg PosetTop.mk (Fin.ext rfl))
            right_inv := fun _ ↦ Fin.ext rfl
            map_rel_iff' := fun {_ _} ↦ Iff.rfl }
        exact smallInductiveDimLe_of_le hr_le
          (smallInductiveDimLe_of_homeomorph r (subtypePosetTopIsoHomeomorph _ eA).symm
            (smallIndEq_fin_succ r).1)
    have hdimSB : SmallInductiveDimLe m'
        ↥({y : PosetTop Y | (⟨Sum.inr y.val⟩ : PosetTop X) ∈ F}) := by
      rw [hSBeq]
      exact ihPunct m' rfl
    exact hsplit_up m' hdimSA hdimSB

/-- Main inductive specification for `PosetTop (WeakNDimType k n)` (`k ≤ n`). -/
theorem weakNDim_spec : ∀ (k n : ℕ), k ≤ n →
    SmallIndEq n (PosetTop (WeakNDimType k n)) ∧
    (∀ m : ℕ, n = m + 1 →
      SmallInductiveDimLe m
        ↥({x : PosetTop (WeakNDimType k n) | x.val ≠ weakTop k n})) ∧
    (n = 0 → {x : PosetTop (WeakNDimType k n) | x.val ≠ weakTop k n} = ∅) ∧
    IsKWeaklyNDim k n (PosetTop (WeakNDimType k n))
  | 0, n, _ => by
    let e0 : WeakNDimType 0 n ≃o Fin (n + 1) :=
      { toFun := id, invFun := id, left_inv := fun _ ↦ rfl, right_inv := fun _ ↦ rfl,
        map_rel_iff' := fun {_ _} ↦ Iff.rfl }
    have hEq : SmallIndEq n (PosetTop (WeakNDimType 0 n)) :=
      smallIndEq_of_homeomorph (posetTopHomeomorph e0.symm) n (smallIndEq_fin_succ n)
    refine ⟨hEq, ?_, ?_, ?_⟩
    · intro m hnm
      subst hnm
      let e : ↥({x : PosetTop (WeakNDimType 0 (m + 1)) | x.val ≠ weakTop 0 (m + 1)}) ≃o
          Fin (m + 1) :=
        { toFun := fun z ↦ ⟨(e0 z.val.val).val, by
            have hne : z.val.val ≠ weakTop 0 (m + 1) := z.property
            have hlt : (e0 z.val.val).val < m + 2 := (e0 z.val.val).isLt
            have hne' : (e0 z.val.val).val ≠ m + 1 := fun h ↦ hne (Fin.ext h)
            omega⟩
          invFun := fun k ↦ ⟨⟨⟨k.val, by omega⟩⟩, fun h ↦ by
            have : k.val = m + 1 := congrArg Fin.val h; omega⟩
          left_inv := fun z ↦ by
            cases z with
            | mk a ha =>
              cases a with
              | mk x =>
                exact Subtype.ext (congrArg PosetTop.mk (Fin.ext rfl))
          right_inv := fun _ ↦ Fin.ext rfl
          map_rel_iff' := fun {_ _} ↦ Iff.rfl }
      exact smallInductiveDimLe_of_homeomorph m (subtypePosetTopIsoHomeomorph _ e).symm
        (smallIndEq_fin_succ m).1
    · intro hn0
      subst hn0
      ext ⟨x⟩
      simp only [mem_ofPred_eq, mem_empty_iff_false, iff_false, not_not]
      exact Fin.eq_zero (e0 x)
    · refine ⟨fun _ ↦ univ, rfl, fun i ↦ Fin.elim0 i, fun j ↦ ?_⟩
      have hj : j = 0 := Fin.eq_zero j
      subst hj
      rw [Fin.val_zero, Nat.sub_zero]
      exact smallIndEq_of_homeomorph (Homeomorph.Set.univ _).symm n hEq
  | k + 1, n, hkn => by
    obtain ⟨m, rfl⟩ : ∃ m, n = m + 1 := ⟨n - 1, by omega⟩
    have hkm : k ≤ m := by omega
    obtain ⟨ihEq, ihPunct, ihZero, ihWeak⟩ := weakNDim_spec k m hkm
    let X := WeakNDimType (k + 1) (m + 1)
    let Y := WeakNDimType k m
    have h_inr_at := weakNDim_inr_at ihEq
    have h_inl_at := weakNDim_inl_at ihPunct ihZero
    have hXeq : SmallIndEq (m + 1) (PosetTop X) := by
      refine ⟨?_, by simp, ?_⟩
      · rw [smallInductiveDimLe_iff_forall_at]
        rintro ⟨x⟩
        cases x with
        | inl i => exact smallIndAtLe_mono_posetTop _ m (h_inl_at i)
        | inr y => exact (h_inr_at y).1
      · intro d hd hdim
        have hle : d ≤ m := Nat.lt_succ_iff.mp hd
        have hdim_m := smallInductiveDimLe_of_le hle hdim
        exact (h_inr_at (weakTop k m)).2
          ((smallInductiveDimLe_iff_forall_at m).mp hdim_m ⟨Sum.inr (weakTop k m)⟩)
    have hPunct : ∀ m' : ℕ, m + 1 = m' + 1 →
        SmallInductiveDimLe m'
          ↥({x : PosetTop X | x.val ≠ weakTop (k + 1) (m + 1)}) := by
      intro m' hm'
      rcases Nat.succ.inj hm' with rfl
      let P : Set (PosetTop X) := {x | x.val ≠ weakTop (k + 1) (m + 1)}
      have hnot : (⟨weakTop (k + 1) (m + 1)⟩ : PosetTop X) ∉ P := fun h ↦ h rfl
      obtain ⟨hsplit_up, _⟩ := split_weak_clopen P hnot
      have hSAeq : {i : PosetTop (Fin (m + 1)) | (⟨Sum.inl i.val⟩ : PosetTop X) ∈ P} = univ :=
        eq_univ_iff_forall.mpr fun _ ↦ Sum.inl_ne_inr
      have hSBeq : {y : PosetTop Y | (⟨Sum.inr y.val⟩ : PosetTop X) ∈ P} =
          {y : PosetTop Y | y.val ≠ weakTop k m} := by
        ext ⟨y⟩
        change (Sum.inr y : X) ≠ Sum.inr (weakTop k m) ↔ y ≠ weakTop k m
        simp only [Nat.add_one_sub_one, ne_eq, Sum.inr.injEq]
      have hdimSA : SmallInductiveDimLe m
          ↥({i : PosetTop (Fin (m + 1)) | (⟨Sum.inl i.val⟩ : PosetTop X) ∈ P}) := by
        rw [hSAeq]
        exact smallInductiveDimLe_of_homeomorph m (Homeomorph.Set.univ _).symm
          (smallIndEq_fin_succ m).1
      have hdimSB : SmallInductiveDimLe m
          ↥({y : PosetTop Y | (⟨Sum.inr y.val⟩ : PosetTop X) ∈ P}) := by
        rw [hSBeq]
        cases m with
        | zero =>
          have _ : IsEmpty ↥({y : PosetTop Y | y.val ≠ weakTop k 0}) :=
            ⟨fun z ↦ by have hz : z.val ∈ (∅ : Set _) := ihZero rfl ▸ z.property; exact hz⟩
          exact smallInductiveDimLe_empty 0
        | succ m' =>
          exact smallInductiveDimLe_mono m' (ihPunct m' rfl)
      exact hsplit_up m hdimSA hdimSB
    have hker : ∀ x : PosetTop X,
        x ∈ dimKernelNat (m + 1) (PosetTop X) ↔ ∃ y : Y, x.val = Sum.inr y := by
      rintro ⟨x⟩
      cases x with
      | inl i =>
        constructor
        · intro hx; exact False.elim (hx.2 m (Nat.lt_succ_self m) (h_inl_at i))
        · rintro ⟨_, hcon⟩; exact False.elim (Sum.inl_ne_inr hcon)
      | inr y =>
        constructor
        · intro _; exact ⟨y, rfl⟩
        · intro _
          exact ⟨(h_inr_at y).1, fun d hd hAtd ↦
            (h_inr_at y).2 (smallIndAtLe_of_le_posetTop _ (Nat.lt_succ_iff.mp hd) hAtd)⟩
    let eKerOrd : ↥(dimKernelNat (m + 1) (PosetTop X)) ≃o Y :=
      { toFun := fun z ↦ Classical.choose ((hker z.val).mp z.property)
        invFun := fun y ↦ ⟨⟨Sum.inr y⟩, (hker _).mpr ⟨y, rfl⟩⟩
        left_inv := fun z ↦ by
          apply Subtype.ext
          cases z with
          | mk a ha =>
            cases a with
            | mk x =>
              exact congrArg PosetTop.mk (Classical.choose_spec ((hker ⟨x⟩).mp ha)).symm
        right_inv := fun y ↦ Sum.inr.inj (Classical.choose_spec
          (⟨y, rfl⟩ : ∃ u, (Sum.inr y : X) = Sum.inr u)).symm
        map_rel_iff' := by
          rintro ⟨⟨x₁⟩, hz₁⟩ ⟨⟨x₂⟩, hz₂⟩
          have h1 : x₁ = Sum.inr (Classical.choose ((hker ⟨x₁⟩).mp hz₁)) :=
            Classical.choose_spec ((hker ⟨x₁⟩).mp hz₁)
          have h2 : x₂ = Sum.inr (Classical.choose ((hker ⟨x₂⟩).mp hz₂)) :=
            Classical.choose_spec ((hker ⟨x₂⟩).mp hz₂)
          change weakLe (Classical.choose ((hker ⟨x₁⟩).mp hz₁))
              (Classical.choose ((hker ⟨x₂⟩).mp hz₂)) ↔
            weakLe x₁ x₂
          conv_rhs => rw [h1, h2]
          rfl }
    let eKer : PosetTop Y ≃ₜ ↥(dimKernelNat (m + 1) (PosetTop X)) :=
      (subtypePosetTopIsoHomeomorph _ eKerOrd).symm
    exact ⟨hXeq, hPunct, by simp, isKWeaklyNDim_step eKer hXeq ihWeak⟩

/-- **TBE-OP-4243** holds: for all `1 < k ≤ n`, there exists a `k`-weakly `n`-dimensional
topological space. -/
theorem proved : QagtPartQ2.MegaritisIliadisKWeaklyNDimSpace := by
  intro k n _ hkn
  exact ⟨PosetTop (WeakNDimType k n), inferInstance, (weakNDim_spec k n hkn).2.2.2⟩

end TopologyByExample.OpenProblems.Solutions.TbeOp4243

end
end _Consolidated_009

-- Source: TbeOp4244.lean
section _Consolidated_010

/-!
# TBE-OP-4244: Dimensional kernel of a compact Hausdorff space of weight `> ℵ₀` need not be `F_σ`

We disprove `QagtPartQ2.MegaritisUnmetrizableWeightGtAlephZeroKernelFSigma`
(Megaritis, QAGT 35(2), Question 5.6, p. 86): there exists a compact Hausdorff space `X` with
`w(X) > ℵ₀` and `ind(X) = 1` whose dimensional kernel `K(X) = {x ∈ X | ind_x(X) = 1}` is not an
`F_σ`-subset of `X`.

## Counterexample

Let `D := ℕ → Bool` carry the discrete topology, and let `X := OnePoint (D × unitInterval)` be the
one-point compactification of `D × [0, 1]`.

1. **Weight `> ℵ₀`:** The clopen fibres `{(d, t) | t ∈ [0, 1]}` (`d ∈ D`) form an uncountable
   family of pairwise disjoint nonempty open sets, so every topological basis of `X` has
   cardinality at least `#D = 𝔠 > ℵ₀`.
2. **Exact small inductive dimension `ind(X) = 1`:**
   - Every neighborhood of `∞` has compact complement in `D × [0, 1]`, whose projection to `D` is
     finite (`F`), so `X \ (F × [0, 1])` is a clopen neighborhood of `∞` inside it; thus
     `ind_∞(X) = 0`.
   - Every point `(d, t)` has arbitrarily small open interval neighborhoods `{d} × (t - ε, t + ε)`
     in its fibre whose frontier in `X` has at most two points (hence is finite Hausdorff, so
     `ind = 0`), giving `ind_{(d, t)}(X) ≤ 1`.
   - By connectedness of `[0, 1]`, no `(d, t)` has a clopen neighborhood omitting another point
     of its fibre, so `ind_{(d, t)}(X) ≠ 0`.
3. **Dimensional kernel `K(X) = X \ {∞}` is not `F_σ`:** Any closed subset of `X` contained in
   `X \ {∞}` is compact in `D × [0, 1]`, hence projects onto a finite subset of `D`. A countable
   union of such closed sets can therefore project onto only a countable subset of `D`,
   contradicting that `D = ℕ → Bool` is uncountable.

The same construction is described in PR 222, using an uncountable family of intervals.

This file was written by Gemini 4 Neon (Google), using Antigravity under the direction of
Evgenii Pavlov. Codex (OpenAI) checked the proof and prepared it for submission.
-/

@[expose] public section

namespace TopologyByExample.OpenProblems.Solutions.TbeOp4244

open TopologyByExample.OpenProblems TopologyByExample.OpenProblems.QagtPartQ2
open Set Topology Cardinal

/-- An uncountable discrete index type `ℕ → Bool` wrapped so it carries the discrete topology. -/
structure DiscIdx where
  /-- The underlying sequence of booleans. -/
  val : ℕ → Bool

instance : TopologicalSpace DiscIdx := ⊥

instance : DiscreteTopology DiscIdx := ⟨rfl⟩

instance : Uncountable DiscIdx := by
  rw [← not_countable_iff]
  intro h
  have _ : Nonempty DiscIdx := ⟨⟨fun _ ↦ false⟩⟩
  obtain ⟨f, hf⟩ := exists_surjective_nat DiscIdx
  obtain ⟨n, hn⟩ := hf ⟨fun k ↦ !(f k).val k⟩
  have hfn : (f n).val n = !(f n).val n := congrFun (congrArg DiscIdx.val hn) n
  cases hval : (f n).val n <;> simp [hval] at hfn

/-- The counterexample space: the one-point compactification of `DiscIdx × [0, 1]`. -/
abbrev CounterSpace := OnePoint (DiscIdx × unitInterval)

/-- The fibre of `d : DiscIdx` embedded into `CounterSpace`. -/
def fibre (d : DiscIdx) : Set CounterSpace :=
  ((↑) : DiscIdx × unitInterval → CounterSpace) ''
    (({d} : Set DiscIdx) ×ˢ (univ : Set unitInterval))

lemma isOpen_fibre (d : DiscIdx) : IsOpen (fibre d) := by
  rw [fibre, OnePoint.isOpen_image_coe]
  exact (isOpen_discrete {d}).prod isOpen_univ

lemma mem_fibre_zero (d : DiscIdx) : ((d, (0 : unitInterval)) : CounterSpace) ∈ fibre d :=
  ⟨(d, 0), ⟨rfl, trivial⟩, rfl⟩

lemma pairwiseDisjoint_fibre : Pairwise fun d₁ d₂ ↦ Disjoint (fibre d₁) (fibre d₂) := by
  intro d₁ d₂ hne
  rw [Set.disjoint_left]
  rintro _ ⟨⟨a, t⟩, ⟨ha, _⟩, rfl⟩ ⟨⟨b, s⟩, ⟨hb, _⟩, heq⟩
  have hpair : (b, s) = (a, t) := OnePoint.coe_injective heq
  exact hne ((mem_singleton_iff.mp ha).symm.trans ((congrArg Prod.fst hpair).symm.trans
    (mem_singleton_iff.mp hb)))

/-- `topWeight CounterSpace > ℵ₀`. -/
lemma aleph0_lt_topWeight_counterSpace : ℵ₀ < topWeight CounterSpace := by
  have hcard : ℵ₀ < #DiscIdx := Cardinal.aleph0_lt_mk_iff.mpr inferInstance
  refine lt_of_lt_of_le hcard ?_
  unfold topWeight
  apply le_csInf
  · exact ⟨#{U : Set CounterSpace | IsOpen U}, {U : Set CounterSpace | IsOpen U},
      TopologicalSpace.isTopologicalBasis_opens, rfl⟩
  · rintro κ ⟨B, hB, rfl⟩
    have hchoose : ∀ d : DiscIdx, ∃ V ∈ B, ((d, (0 : unitInterval)) : CounterSpace) ∈ V ∧
        V ⊆ fibre d := by
      intro d
      exact hB.exists_subset_of_mem_open (mem_fibre_zero d) (isOpen_fibre d)
    choose V hVB hVmem hVsub using hchoose
    have hinj : Function.Injective (fun d : DiscIdx ↦ (⟨V d, hVB d⟩ : B)) := by
      intro d₁ d₂ heq
      by_contra hne
      have hVeq : V d₁ = V d₂ := congrArg Subtype.val heq
      have hmem : ((d₁, (0 : unitInterval)) : CounterSpace) ∈ fibre d₂ :=
        hVsub d₂ (hVeq ▸ hVmem d₁)
      exact Set.disjoint_left.mp (pairwiseDisjoint_fibre hne) (mem_fibre_zero d₁) hmem
    exact Cardinal.mk_le_of_injective hinj

/-- Local small inductive dimension at `OnePoint.infty` is `0`. -/
lemma smallIndAtLe_zero_infty : SmallIndAtLe 0 CounterSpace (OnePoint.infty : CounterSpace) := by
  intro U hUo hUinf
  have hcomp : IsCompact (((↑) : DiscIdx × unitInterval → CounterSpace) ⁻¹' U)ᶜ :=
    ((OnePoint.isOpen_iff_of_mem hUinf).mp hUo).2
  let F : Set DiscIdx := Prod.fst '' (((↑) : DiscIdx × unitInterval → CounterSpace) ⁻¹' U)ᶜ
  have hFcomp : IsCompact F := hcomp.image continuous_fst
  have hFfin : F.Finite := isCompact_iff_finite.mp hFcomp
  let K : Set (DiscIdx × unitInterval) := F ×ˢ (univ : Set unitInterval)
  have hKcomp : IsCompact K := hFcomp.prod isCompact_univ
  have hKclosed : IsClosed K := hFfin.isClosed.prod isClosed_univ
  have hKopen : IsOpen K := (isOpen_discrete F).prod isOpen_univ
  let V : Set CounterSpace := (((↑) : DiscIdx × unitInterval → CounterSpace) '' K)ᶜ
  have hVinf : (OnePoint.infty : CounterSpace) ∈ V := by
    rintro ⟨p, _, hp⟩
    exact OnePoint.coe_ne_infty p hp
  have hVpre : (((↑) : DiscIdx × unitInterval → CounterSpace) ⁻¹' V)ᶜ = K := by
    ext p
    simp only [preimage_compl, compl_compl, mem_preimage, OnePoint.coe_injective.mem_set_image, V]
  have hVopen : IsOpen V := by
    rw [OnePoint.isOpen_iff_of_mem hVinf, hVpre]
    exact ⟨hKclosed, hKcomp⟩
  have hVclosed : IsClosed V := by
    rw [isClosed_compl_iff, OnePoint.isOpen_image_coe]
    exact hKopen
  have hVsub : V ⊆ U := by
    intro x hxV
    induction x using OnePoint.rec with
    | infty => exact hUinf
    | coe p =>
      by_contra hpU
      have hpF : p.1 ∈ F := ⟨p, hpU, rfl⟩
      exact hxV ⟨p, ⟨hpF, trivial⟩, rfl⟩
  refine ⟨V, hVopen, hVinf, hVsub, ?_⟩
  rw [frontier, hVclosed.closure_eq, hVopen.interior_eq, sdiff_self]

/-- Any finite `T₁` space has small inductive dimension `0`. -/
lemma smallInductiveDimLe_zero_of_finite_t1 {Z : Type} [TopologicalSpace Z]
    [Finite Z] [T1Space Z] : SmallInductiveDimLe 0 Z := by
  intro z U _ hzU
  have hzo : IsOpen ({z} : Set Z) := isOpen_discrete {z}
  have hzc : IsClosed ({z} : Set Z) := isClosed_singleton
  refine ⟨{z}, hzo, mem_singleton z, singleton_subset_iff.mpr hzU, ?_⟩
  rw [frontier, hzc.closure_eq, hzo.interior_eq, sdiff_self]

/-- Local small inductive dimension at every finite point `(d, t)` is at most `1`. -/
lemma smallIndAtLe_one_coe (d : DiscIdx) (t : unitInterval) :
    SmallIndAtLe 1 CounterSpace ((d, t) : CounterSpace) := by
  intro U hUo hUmem
  let f : unitInterval → CounterSpace := fun s ↦ ((d, s) : CounterSpace)
  have hf_cont : Continuous f :=
    OnePoint.continuous_coe.comp (continuous_const.prodMk continuous_id)
  have hpre_open : IsOpen (f ⁻¹' U) := hUo.preimage hf_cont
  obtain ⟨ε, hεpos, hεsub⟩ := Metric.isOpen_iff.mp hpre_open t hUmem
  let J : Set unitInterval := {s : unitInterval | (t : ℝ) - ε < s ∧ (s : ℝ) < t + ε}
  let K : Set unitInterval := {s : unitInterval | (t : ℝ) - ε ≤ s ∧ (s : ℝ) ≤ t + ε}
  have hJopen : IsOpen J :=
    (isOpen_lt continuous_const continuous_subtypeVal).inter
      (isOpen_lt continuous_subtypeVal continuous_const)
  have hKclosed : IsClosed K :=
    (isClosed_le continuous_const continuous_subtypeVal).inter
      (isClosed_le continuous_subtypeVal continuous_const)
  have hKcomp : IsCompact K := hKclosed.isCompact
  have htJ : t ∈ J := ⟨by linarith, by linarith⟩
  have hJsub : J ⊆ f ⁻¹' U := by
    intro s hs
    apply hεsub
    rw [Metric.mem_ball, Subtype.dist_eq, Real.dist_eq, abs_lt]
    exact ⟨by linarith [hs.1], by linarith [hs.2]⟩
  let V : Set CounterSpace :=
    ((↑) : DiscIdx × unitInterval → CounterSpace) '' (({d} : Set DiscIdx) ×ˢ J)
  let C : Set CounterSpace :=
    ((↑) : DiscIdx × unitInterval → CounterSpace) '' (({d} : Set DiscIdx) ×ˢ K)
  have hVopen : IsOpen V := by
    rw [OnePoint.isOpen_image_coe]
    exact (isOpen_discrete {d}).prod hJopen
  have hVmem : ((d, t) : CounterSpace) ∈ V := ⟨(d, t), ⟨rfl, htJ⟩, rfl⟩
  have hVsub : V ⊆ U := by
    rintro _ ⟨⟨a, s⟩, ⟨ha, hsJ⟩, rfl⟩
    dsimp only [mem_singleton_iff] at ha
    subst ha
    exact hJsub hsJ
  have hCclosed : IsClosed C := by
    have hnotinf : (OnePoint.infty : CounterSpace) ∉ C := by
      rintro ⟨p, _, hp⟩
      exact OnePoint.coe_ne_infty p hp
    rw [OnePoint.isClosed_iff_of_notMem hnotinf]
    have hpre : ((↑) : DiscIdx × unitInterval → CounterSpace) ⁻¹' C = ({d} : Set DiscIdx) ×ˢ K := by
      ext p
      simp only [mem_preimage, OnePoint.coe_injective.mem_set_image, mem_prod, mem_singleton_iff, C]
    rw [hpre]
    exact ⟨isClosed_singleton.prod hKclosed, isCompact_singleton.prod hKcomp⟩
  have hVsubC : V ⊆ C := by
    rintro _ ⟨⟨a, s⟩, ⟨ha, hs⟩, rfl⟩
    exact ⟨(a, s), ⟨ha, le_of_lt hs.1, le_of_lt hs.2⟩, rfl⟩
  have hfrSub : frontier V ⊆
      ((↑) : DiscIdx × unitInterval → CounterSpace) ''
        (({d} : Set DiscIdx) ×ˢ {s : unitInterval | (s : ℝ) = t - ε ∨ (s : ℝ) = t + ε}) := by
    intro x hx
    have hxC : x ∈ C := closure_minimal hVsubC hCclosed hx.1
    have hxnotV : x ∉ V := by
      rw [frontier, hVopen.interior_eq] at hx
      exact hx.2
    obtain ⟨⟨a, s⟩, ⟨ha, hs1, hs2⟩, rfl⟩ := hxC
    refine ⟨(a, s), ⟨ha, ?_⟩, rfl⟩
    by_contra hne
    rcases not_or.mp hne with ⟨hne1, hne2⟩
    exact hxnotV ⟨(a, s), ⟨ha, lt_of_le_of_ne hs1 (Ne.symm hne1), lt_of_le_of_ne hs2 hne2⟩, rfl⟩
  have hSfin : ({s : unitInterval | (s : ℝ) = t - ε ∨ (s : ℝ) = t + ε}).Finite := by
    have hsub : {s : unitInterval | (s : ℝ) = t - ε ∨ (s : ℝ) = t + ε} ⊆
        (Subtype.val : unitInterval → ℝ) ⁻¹' {(t : ℝ) - ε, (t : ℝ) + ε} := by
      intro s hs
      exact hs
    exact (Set.toFinite ({(t : ℝ) - ε, (t : ℝ) + ε} : Set ℝ)).preimage
      Subtype.val_injective.injOn |>.subset hsub
  have hfrFin : (frontier V).Finite :=
    (((finite_singleton d).prod hSfin).image _).subset hfrSub
  have _ : Finite ↥(frontier V) := hfrFin.to_subtype
  have _ : T1Space CounterSpace := inferInstance
  exact ⟨V, hVopen, hVmem, hVsub, smallInductiveDimLe_zero_of_finite_t1⟩

/-- Local small inductive dimension at every finite point `(d, t)` is not `0`. -/
lemma not_smallIndAtLe_zero_coe (d : DiscIdx) (t : unitInterval) :
    ¬ SmallIndAtLe 0 CounterSpace ((d, t) : CounterSpace) := by
  intro h0
  obtain ⟨t', ht'ne⟩ : ∃ t' : unitInterval, t' ≠ t := by
    by_cases ht : t = 0
    · exact ⟨1, by rw [ht]; exact one_ne_zero⟩
    · exact ⟨0, Ne.symm ht⟩
  let U : Set CounterSpace :=
    ((↑) : DiscIdx × unitInterval → CounterSpace) ''
      (({d} : Set DiscIdx) ×ˢ ({t'}ᶜ : Set unitInterval))
  have hUopen : IsOpen U := by
    rw [OnePoint.isOpen_image_coe]
    exact (isOpen_discrete {d}).prod isClosed_singleton.isOpen_compl
  have hUmem : ((d, t) : CounterSpace) ∈ U := ⟨(d, t), ⟨rfl, Ne.symm ht'ne⟩, rfl⟩
  obtain ⟨V, hVo, hVmem, hVsub, hVfr⟩ := h0 U hUopen hUmem
  have hVc : IsClosed V := by
    rw [← closure_subset_iff_isClosed]
    intro x hx
    by_contra hxV
    have : x ∈ frontier V := ⟨hx, by rwa [hVo.interior_eq]⟩
    rw [hVfr] at this
    exact this
  let f : unitInterval → CounterSpace := fun s ↦ ((d, s) : CounterSpace)
  have hf_cont : Continuous f :=
    OnePoint.continuous_coe.comp (continuous_const.prodMk continuous_id)
  have hclopen : IsClopen (f ⁻¹' V) := ⟨hVc.preimage hf_cont, hVo.preimage hf_cont⟩
  rcases isClopen_iff.mp hclopen with hempty | huniv
  · have : t ∈ (∅ : Set unitInterval) := hempty ▸ hVmem
    exact this
  · have ht'V : ((d, t') : CounterSpace) ∈ V := by
      have : t' ∈ f ⁻¹' V := by rw [huniv]; trivial
      exact this
    obtain ⟨⟨a, s⟩, ⟨_, hsne⟩, heq⟩ := hVsub ht'V
    have : s = t' := congrArg Prod.snd (OnePoint.coe_injective heq)
    exact hsne this

/-- `CounterSpace` has exact small inductive dimension `1`. -/
lemma smallIndEq_one_counterSpace : SmallIndEq 1 CounterSpace := by
  refine ⟨?_, by simp only [one_ne_zero, IsEmpty.forall_iff], ?_⟩
  · intro x U hUo hxU
    induction x using OnePoint.rec with
    | infty =>
      obtain ⟨V, hVo, hVmem, hVsub, hVfr⟩ := smallIndAtLe_zero_infty U hUo hxU
      refine ⟨V, hVo, hVmem, hVsub, ?_⟩
      intro z
      have hz : z.val ∈ (∅ : Set CounterSpace) := hVfr ▸ z.property
      exact False.elim hz
    | coe p =>
      exact smallIndAtLe_one_coe p.1 p.2 U hUo hxU
  · intro m hm hdim
    have hm0 : m = 0 := Nat.lt_one_iff.mp hm
    subst hm0
    let d₀ : DiscIdx := ⟨fun _ ↦ false⟩
    exact not_smallIndAtLe_zero_coe d₀ 0 (hdim ((d₀, (0 : unitInterval)) : CounterSpace))

/-- The dimensional kernel `dimKernelNat 1 CounterSpace` is `CounterSpace \ {∞}`. -/
lemma dimKernelNat_one_counterSpace :
    dimKernelNat 1 CounterSpace = {x : CounterSpace | x ≠ (OnePoint.infty : CounterSpace)} := by
  ext x
  induction x using OnePoint.rec with
  | infty =>
    simp only [dimKernelNat, mem_ofPred_eq, ne_eq, not_true_eq_false, iff_false, not_and,
      not_forall, not_not]
    intro _
    exact ⟨0, Nat.zero_lt_one, smallIndAtLe_zero_infty⟩
  | coe p =>
    simp only [dimKernelNat, mem_ofPred_eq, ne_eq, OnePoint.coe_ne_infty, not_false_eq_true,
      iff_true]
    refine ⟨smallIndAtLe_one_coe p.1 p.2, ?_⟩
    intro m hm
    have hm0 : m = 0 := Nat.lt_one_iff.mp hm
    subst hm0
    exact not_smallIndAtLe_zero_coe p.1 p.2

/-- The dimensional kernel `CounterSpace \ {∞}` is not an `F_σ`-set. -/
lemma not_isFSigmaSet_dimKernel : ¬ IsFSigmaSet (dimKernelNat 1 CounterSpace) := by
  rw [dimKernelNat_one_counterSpace]
  rintro ⟨F, hFc, hFeq⟩
  have hproj_fin : ∀ n : ℕ,
      (Prod.fst '' (((↑) : DiscIdx × unitInterval → CounterSpace) ⁻¹' F n)).Finite := by
    intro n
    have hnotinf : (OnePoint.infty : CounterSpace) ∉ F n := by
      intro hinf
      have hmem : (OnePoint.infty : CounterSpace) ∈ ⋃ k, F k := mem_iUnion.mpr ⟨n, hinf⟩
      rw [← hFeq] at hmem
      exact hmem rfl
    have hcomp : IsCompact (((↑) : DiscIdx × unitInterval → CounterSpace) ⁻¹' F n) :=
      ((OnePoint.isClosed_iff_of_notMem hnotinf).mp (hFc n)).2
    exact isCompact_iff_finite.mp (hcomp.image continuous_fst)
  have hcov : (univ : Set DiscIdx) =
      ⋃ n : ℕ, Prod.fst '' (((↑) : DiscIdx × unitInterval → CounterSpace) ⁻¹' F n) := by
    ext d
    simp only [mem_univ, mem_iUnion, mem_image, mem_preimage, true_iff]
    have hmem : ((d, (0 : unitInterval)) : CounterSpace) ∈ ⋃ n, F n := by
      rw [← hFeq]
      exact OnePoint.coe_ne_infty (d, 0)
    obtain ⟨n, hn⟩ := mem_iUnion.mp hmem
    exact ⟨n, (d, 0), hn, rfl⟩
  have hcount : (univ : Set DiscIdx).Countable := by
    rw [hcov]
    exact countable_iUnion fun n ↦ (hproj_fin n).countable
  have hDcount : Countable DiscIdx := countable_univ_iff.mp hcount
  have hDunc : ¬ Countable DiscIdx := not_countable_iff.mpr inferInstance
  exact hDunc hDcount

/-- **TBE-OP-4244** is false: `OnePoint ((ℕ → Bool) × [0, 1])` is a compact Hausdorff space of
weight `> ℵ₀` with `ind(X) = 1` whose dimensional kernel is not `F_σ`. -/
theorem disproved : ¬ QagtPartQ2.MegaritisUnmetrizableWeightGtAlephZeroKernelFSigma := by
  intro h
  exact not_isFSigmaSet_dimKernel
    (h CounterSpace 1 le_rfl aleph0_lt_topWeight_counterSpace smallIndEq_one_counterSpace)

end TopologyByExample.OpenProblems.Solutions.TbeOp4244

end
end _Consolidated_010

-- Source: TbeOp4800.lean
section _Consolidated_011

/-!
# TBE-OP-4800: Inclusion of Vitali topologies does not imply inclusion of Vitali semigroups

We disprove `QagtPartQ2.ChatyrkoNyagahakwaVitaliTopologyInclusionImpliesSemigroup`
(Chatyrko and Nyagahakwa, *Vitali selectors in topological groups and related semigroups of sets*,
QAGT 33(2), Question 3.4, p. 101).

Take `G = ℝ` with the two countable dense subgroups `Q₁ = ℚ` and `Q₂ = ℤ[1/2]` (the dyadic
rationals). Since `Q₂ ⊆ Q₁`, every Vitali `Q₁`-selector meets each `Q₂`-coset in at most one point
and therefore extends to a Vitali `Q₂`-selector. Consequently, every finite union of Vitali
`Q₁`-selectors is contained in a finite union of Vitali `Q₂`-selectors, which yields
`τ(Q₁) ⊆ τ(Q₂)`. However, because `Q₂ ⊊ Q₁` (for example `1 / 3 ∈ Q₁ \ Q₂`), no Vitali
`Q₁`-selector `V₁` can belong to `SV(Q₂)`: any member of `SV(Q₂)` contains a Vitali `Q₂`-selector,
which must meet both `0 + Q₂` and `1/3 + Q₂` and hence contain two distinct points in the single
`Q₁`-coset `Q₁`.

This formalization was generated with Gemini 4 Neon in Antigravity and submitted by
Evgenii Pavlov. Codex prepared the submission.
-/

@[expose] public noncomputable section

namespace TopologyByExample.OpenProblems.Solutions.TbeOp4800

open TopologyByExample.OpenProblems TopologyByExample.OpenProblems.QagtPartQ2
open Set Topology

/-- The subgroup `ℚ` viewed as a subset of `ℝ`. -/
private def ratSet : Set ℝ := range ((↑) : ℚ → ℝ)

/-- The subgroup `ℤ[1/2]` of dyadic rationals in `ℝ`. -/
private def dyadicSet : Set ℝ := {x : ℝ | ∃ (k : ℤ) (n : ℕ), x = (k : ℝ) / (2 : ℝ) ^ n}

private lemma zero_mem_ratSet : (0 : ℝ) ∈ ratSet := ⟨0, by simp only [Rat.cast_zero]⟩

private lemma sub_mem_ratSet {x y : ℝ} (hx : x ∈ ratSet) (hy : y ∈ ratSet) : x - y ∈ ratSet := by
  rcases hx with ⟨p, rfl⟩
  rcases hy with ⟨q, rfl⟩
  exact ⟨p - q, by push_cast; ring⟩

private lemma countable_ratSet : ratSet.Countable := countable_range _

private lemma dense_ratSet : Dense ratSet := Rat.denseRange_cast

private lemma zero_mem_dyadicSet : (0 : ℝ) ∈ dyadicSet := ⟨0, 0, by simp⟩

private lemma sub_mem_dyadicSet {x y : ℝ} (hx : x ∈ dyadicSet) (hy : y ∈ dyadicSet) :
    x - y ∈ dyadicSet := by
  rcases hx with ⟨k₁, n₁, rfl⟩
  rcases hy with ⟨k₂, n₂, rfl⟩
  refine ⟨k₁ * (2 : ℤ) ^ n₂ - k₂ * (2 : ℤ) ^ n₁, n₁ + n₂, ?_⟩
  have h1 : (2 : ℝ) ^ n₁ ≠ 0 := by positivity
  have h2 : (2 : ℝ) ^ n₂ ≠ 0 := by positivity
  push_cast
  rw [pow_add]
  field_simp

private lemma countable_dyadicSet : dyadicSet.Countable := by
  have hsub : dyadicSet ⊆ range (fun p : ℤ × ℕ => (p.1 : ℝ) / (2 : ℝ) ^ p.2) := by
    rintro x ⟨k, n, rfl⟩
    exact ⟨(k, n), rfl⟩
  exact (countable_range _).mono hsub

private lemma dense_dyadicSet : Dense dyadicSet := by
  rw [dense_iff_inter_open]
  rintro U hU ⟨x, hxU⟩
  obtain ⟨ε, hε, hball⟩ := Metric.isOpen_iff.mp hU x hxU
  obtain ⟨n, hn⟩ := exists_nat_gt (1 / ε)
  have h2gt : (1 / ε : ℝ) < (2 : ℝ) ^ n := lt_trans hn (by exact_mod_cast Nat.lt_two_pow_self)
  have h2pos : (0 : ℝ) < (2 : ℝ) ^ n := by positivity
  have hstep : (1 : ℝ) / (2 : ℝ) ^ n < ε := by
    rw [div_lt_iff₀ h2pos]
    have := (div_lt_iff₀ hε).mp h2gt
    linarith
  let k : ℤ := ⌊x * (2 : ℝ) ^ n⌋
  let d : ℝ := (k : ℝ) / (2 : ℝ) ^ n
  refine ⟨d, hball ?_, ⟨k, n, rfl⟩⟩
  rw [Metric.mem_ball, Real.dist_eq, abs_lt]
  have hle : (k : ℝ) ≤ x * (2 : ℝ) ^ n := Int.floor_le _
  have hlt : x * (2 : ℝ) ^ n < (k : ℝ) + 1 := Int.lt_floor_add_one _
  constructor
  · have h1 : x - d < 1 / (2 : ℝ) ^ n := by
      have : (x - d) * (2 : ℝ) ^ n < 1 := by
        dsimp only [d]
        rw [sub_mul, div_mul_cancel₀ _ h2pos.ne']
        linarith
      rw [lt_div_iff₀ h2pos]
      linarith
    linarith
  · have h1 : d ≤ x := by
      dsimp only [d]
      exact (div_le_iff₀ h2pos).mpr hle
    linarith

private lemma dyadicSet_subset_ratSet : dyadicSet ⊆ ratSet := by
  rintro x ⟨k, n, rfl⟩
  exact ⟨(k : ℚ) / (2 : ℚ) ^ n, by push_cast; rfl⟩

private lemma one_third_mem_ratSet : ((1 : ℝ) / 3) ∈ ratSet :=
  ⟨(1 : ℚ) / 3, by push_cast; rfl⟩

private lemma one_third_not_mem_dyadicSet : ((1 : ℝ) / 3) ∉ dyadicSet := by
  rintro ⟨k, n, h⟩
  have h2pos : (0 : ℝ) < (2 : ℝ) ^ n := by positivity
  have hreal : (2 : ℝ) ^ n = 3 * (k : ℝ) := by
    have := (div_eq_div_iff (by norm_num : (3 : ℝ) ≠ 0) h2pos.ne').mp h
    linarith
  have hint : (2 : ℤ) ^ n = 3 * k := by exact_mod_cast hreal
  have hdvd : (3 : ℤ) ∣ (2 : ℤ) ^ n := ⟨k, hint⟩
  have hdvdNat : (3 : ℕ) ∣ (2 : ℕ) ^ n := by
    have : ((3 : ℕ) : ℤ) ∣ (((2 : ℕ) ^ n : ℕ) : ℤ) := by simpa only [Nat.cast_ofNat,
        Nat.cast_pow] using hdvd
    exact Int.ofNat_dvd.mp this
  have h32 : (3 : ℕ) ∣ 2 := Nat.Prime.dvd_of_dvd_pow Nat.prime_three hdvdNat
  omega

/-- Coset equivalence relation for a subgroup `Q ⊆ G`. -/
private def cosetSetoid {G : Type*} [AddCommGroup G] (Q : Set G)
    (h0 : (0 : G) ∈ Q) (hsub : ∀ x ∈ Q, ∀ y ∈ Q, x - y ∈ Q) : Setoid G where
  r x y := x - y ∈ Q
  iseqv :=
    { refl := fun x => by simpa only [sub_self] using h0
      symm := fun {x y} h => by
        have := hsub 0 h0 (x - y) h
        simpa only [sub_eq_add_neg, neg_add_rev, neg_neg, add_comm, add_zero] using this
      trans := fun {x y z} hxy hyz => by
        have hneg : z - y ∈ Q := by
          have := hsub 0 h0 (y - z) hyz
          simpa only [sub_eq_add_neg, neg_add_rev, neg_neg, add_comm, add_zero] using this
        have := hsub (x - y) hxy (z - y) hneg
        simpa only [sub_sub_sub_cancel_right] using this }

/-- Every subgroup admits a Vitali selector. -/
private lemma exists_vitaliSelector {G : Type*} [AddCommGroup G] (Q : Set G)
    (h0 : (0 : G) ∈ Q) (hsub : ∀ x ∈ Q, ∀ y ∈ Q, x - y ∈ Q) :
    ∃ V : Set G, IsVitaliSelector Q V := by
  let s := cosetSetoid Q h0 hsub
  let V : Set G := range (@Quotient.out G s)
  refine ⟨V, fun x => ?_⟩
  refine ⟨@Quotient.out G s (Quotient.mk s x), ⟨⟨_, rfl⟩, ?_⟩, ?_⟩
  · have heq : Quotient.mk s (@Quotient.out G s (Quotient.mk s x)) = Quotient.mk s x :=
      Quotient.out_eq _
    exact (Quotient.exact heq.symm : x - _ ∈ Q)
  · rintro v ⟨⟨c, rfl⟩, hxv⟩
    have hmk : Quotient.mk s (@Quotient.out G s c) = Quotient.mk s x :=
      (Quotient.sound hxv).symm
    rw [Quotient.out_eq] at hmk
    rw [hmk]

/-- If `Q₂ ⊆ Q₁` are subgroups, every Vitali `Q₁`-selector extends to a Vitali `Q₂`-selector. -/
private lemma exists_vitaliSelector_superset {G : Type*} [AddCommGroup G] {Q₁ Q₂ V₁ : Set G}
    (h0₁ : (0 : G) ∈ Q₁)
    (h0₂ : (0 : G) ∈ Q₂) (hsub₂ : ∀ x ∈ Q₂, ∀ y ∈ Q₂, x - y ∈ Q₂)
    (hQ : Q₂ ⊆ Q₁) (hV₁ : IsVitaliSelector Q₁ V₁) :
    ∃ V₂ : Set G, IsVitaliSelector Q₂ V₂ ∧ V₁ ⊆ V₂ := by
  classical
  let s₂ := cosetSetoid Q₂ h0₂ hsub₂
  let pick : Quotient s₂ → G := fun c =>
    if h : ∃ v ∈ V₁, Quotient.mk s₂ v = c then h.choose else @Quotient.out G s₂ c
  have hpick_mk : ∀ c, Quotient.mk s₂ (pick c) = c := fun c => by
    dsimp only [pick]
    split_ifs with h
    · exact h.choose_spec.2
    · exact Quotient.out_eq c
  refine ⟨range pick, fun x => ?_, fun v hv => ?_⟩
  · refine ⟨pick (Quotient.mk s₂ x), ⟨⟨_, rfl⟩, ?_⟩, ?_⟩
    · exact (Quotient.exact (hpick_mk (Quotient.mk s₂ x)).symm : x - _ ∈ Q₂)
    · rintro y ⟨⟨c, rfl⟩, hxy⟩
      have hmk : Quotient.mk s₂ (pick c) = Quotient.mk s₂ x := (Quotient.sound hxy).symm
      rw [hpick_mk] at hmk
      rw [hmk]
  · refine ⟨Quotient.mk s₂ v, ?_⟩
    have hex : ∃ w ∈ V₁, Quotient.mk s₂ w = Quotient.mk s₂ v := ⟨v, hv, rfl⟩
    dsimp only [pick]
    rw [dite_eq_left_of_eq_true (eq_true hex)]
    have hwV : hex.choose ∈ V₁ := hex.choose_spec.1
    have hwQ₂ : v - hex.choose ∈ Q₂ := Quotient.exact hex.choose_spec.2.symm
    exact (hV₁ v).unique ⟨hwV, hQ hwQ₂⟩ ⟨hv, by simpa only [sub_self] using h0₁⟩

/-- Consequently, `Q₂ ⊆ Q₁` implies `τ(Q₁) ⊆ τ(Q₂)`. -/
private lemma vitaliTopology_mono {G : Type*} [AddCommGroup G] {Q₁ Q₂ : Set G}
    (h0₁ : (0 : G) ∈ Q₁)
    (h0₂ : (0 : G) ∈ Q₂) (hsub₂ : ∀ x ∈ Q₂, ∀ y ∈ Q₂, x - y ∈ Q₂)
    (hQ : Q₂ ⊆ Q₁) :
    ∀ U : Set G, @IsOpen G (vitaliTopology Q₁) U → @IsOpen G (vitaliTopology Q₂) U := by
  intro U hU
  have hle : vitaliTopology Q₂ ≤ vitaliTopology Q₁ := by
    refine le_generateFrom fun W hW => ?_
    refine TopologicalSpace.isOpen_generateFrom_of_mem ?_
    rcases hW with rfl | ⟨S₁, ⟨n, V₁, hV₁, rfl⟩, hWsub⟩
    · exact Or.inl rfl
    · right
      choose V₂ hV₂ hsubV using fun i =>
        exists_vitaliSelector_superset h0₁ h0₂ hsub₂ hQ (hV₁ i)
      refine ⟨⋃ i, V₂ i, ⟨n, V₂, hV₂, rfl⟩, hWsub.trans (iUnion_mono hsubV)⟩
  exact hle U hU

/-- Disproof of `QagtPartQ2.ChatyrkoNyagahakwaVitaliTopologyInclusionImpliesSemigroup`
(TBE-OP-4800). -/
theorem disproved : ¬ ChatyrkoNyagahakwaVitaliTopologyInclusionImpliesSemigroup := by
  intro h
  have hnotMeagre : ¬ IsMeagre (univ : Set ℝ) := by
    intro hm
    have hres : (univ : Set ℝ)ᶜ ∈ residual ℝ := hm
    simp only [compl_univ] at hres
    have hne : (∅ : Set ℝ).Nonempty := dense_of_mem_residual hres |>.nonempty
    exact hne.ne_empty rfl
  have hnotCount : ¬ Countable ℝ := not_countable_iff.mpr inferInstance
  have hSV := h ℝ inferInstance (continuous_fst.sub continuous_snd) hnotCount hnotMeagre
    ratSet dyadicSet
    zero_mem_ratSet (fun x hx y hy => sub_mem_ratSet hx hy) countable_ratSet dense_ratSet
    zero_mem_dyadicSet (fun x hx y hy => sub_mem_dyadicSet hx hy)
    countable_dyadicSet dense_dyadicSet
    (vitaliTopology_mono zero_mem_ratSet
      zero_mem_dyadicSet (fun x hx y hy => sub_mem_dyadicSet hx hy) dyadicSet_subset_ratSet)
  obtain ⟨V₁, hV₁⟩ := exists_vitaliSelector ratSet zero_mem_ratSet
    (fun x hx y hy => sub_mem_ratSet hx hy)
  have hV₁_in : InFiniteUnionVitali ratSet V₁ :=
    ⟨0, fun _ => V₁, fun _ => hV₁, (iUnion_const V₁).symm⟩
  obtain ⟨m, W, hW, hV₁_eq⟩ := hSV V₁ hV₁_in
  have hW0_sub : W 0 ⊆ V₁ := by
    rw [hV₁_eq]
    exact subset_iUnion W 0
  obtain ⟨v₀, ⟨hv₀W, hv₀Q₂⟩, _⟩ := hW 0 0
  obtain ⟨v₁, ⟨hv₁W, hv₁Q₂⟩, _⟩ := hW 0 ((1 : ℝ) / 3)
  have hv₀_mem : v₀ ∈ ratSet := by
    have := sub_mem_dyadicSet zero_mem_dyadicSet hv₀Q₂
    rw [zero_sub, zero_sub, neg_neg] at this
    exact dyadicSet_subset_ratSet this
  have hv₁_mem : v₁ ∈ ratSet := by
    have h1 := sub_mem_ratSet one_third_mem_ratSet (dyadicSet_subset_ratSet hv₁Q₂)
    simpa only [one_div, sub_sub_cancel] using h1
  have heq : v₀ = v₁ := by
    have h0v₀ : 0 - v₀ ∈ ratSet := dyadicSet_subset_ratSet hv₀Q₂
    have h0v₁ : 0 - v₁ ∈ ratSet := sub_mem_ratSet zero_mem_ratSet hv₁_mem
    exact (hV₁ 0).unique ⟨hW0_sub hv₀W, h0v₀⟩ ⟨hW0_sub hv₁W, h0v₁⟩
  subst heq
  have hnegv₀ : v₀ ∈ dyadicSet := by
    have := sub_mem_dyadicSet zero_mem_dyadicSet hv₀Q₂
    simpa only [zero_sub, sub_neg_eq_add, zero_add] using this
  have hthird : ((1 : ℝ) / 3) ∈ dyadicSet := by
    have h1 := sub_mem_dyadicSet hv₁Q₂ (sub_mem_dyadicSet zero_mem_dyadicSet hnegv₀)
    simpa only [one_div, zero_sub, sub_neg_eq_add, sub_add_cancel] using h1
  exact one_third_not_mem_dyadicSet hthird

end TopologyByExample.OpenProblems.Solutions.TbeOp4800

end
end _Consolidated_011

-- Source: TbeOp4387.lean
section _Consolidated_012

/-!
# The `ℕ`-compact-open topology on `C(ℕ^ω, ℕ)` is the compact-open topology

We prove `TopologyByExample.OpenProblems.QagtPartQ2.GeorgiouCompactOpenCoincidesBaireSpace`,
Question 5 of Georgiou, Megaritis and Papadopoulos (*Questions and Answers in General Topology*
32 (2014)): the compact-open topology and the `ℕ`-compact-open topology coincide on
`C(ℕ → ℕ, ℕ)`, where `ℕ` is discrete and `ℕ → ℕ` carries the product topology.

The question has a short affirmative answer. The product topology on `ℕ → ℕ` is generated by the
sets `{x | x i ∈ U}`, and each of these is the preimage of an open set of `ℕ` under the continuous
coordinate map `x ↦ x i`. So the `ℕ`-open sets generate the topology, by Alexander's subbasis
theorem the `ℕ`-compact sets are the compact sets, and the two topologies coincide. The same
argument works for `C(ι → Z, Z)` with any space `Z` and index type `ι`
(`TopologyByExample.OpenProblems.Solutions.ZCompactOpen.zCompactOpenTopology_pi_eq`).

This file was written by Claude (Anthropic's AI model) working under the direction of
Lucas Wiman (lucaswiman).
-/

@[expose] public section

namespace TopologyByExample.OpenProblems.Solutions.TbeOp4387

/-- The compact-open and `ℕ`-compact-open topologies coincide on `C(ℕ → ℕ, ℕ)`. -/
theorem proved :
    TopologyByExample.OpenProblems.QagtPartQ2.GeorgiouCompactOpenCoincidesBaireSpace :=
  ZCompactOpen.zCompactOpenTopology_pi_eq ℕ

end TopologyByExample.OpenProblems.Solutions.TbeOp4387

end
end _Consolidated_012
