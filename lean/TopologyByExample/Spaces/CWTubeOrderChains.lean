/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.CWTubeDualBase
import TopologyByExample.Slices.FiniteT0.BundlePart11

/-!
# Exactness of flag chains and acyclicity of a finite order

On a flag the linear extension gives the original order, so the alternating
signs of the faces agree. Grouping the flags by cardinality identifies the
single differential on their free abelian group with the augmented boundary
maps of the order complex. This includes the empty flag in degree zero.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

noncomputable section

namespace TopologyByExample.CWTube.Dual

open Topology OrderHomologyR
open FiniteT0.Lefschetz (Chain)

variable {P : Type} [PartialOrder P]

private def delta (P : Type) [PartialOrder P] : C P →ₗ[ℤ] C P := d (V := LinearExtension P)

private def allowed (P : Type) [PartialOrder P] (s : Finset P) : Prop :=
  IsChain (· ≤ ·) (s : Set P)

private theorem sign_flag {s : Finset P} (hs : IsChain (· ≤ ·) (s : Set P))
    {x : P} (hx : x ∈ s) :
    sign ℤ (show Finset (LinearExtension P) from s) x = sign ℤ s x := by
  classical
  unfold sign
  apply congrArg (fun t : Finset P ↦ (-1 : ℤ) ^ t.card)
  apply Finset.filter_congr
  intro y hy
  change P at y
  change toLinearExtension y < toLinearExtension x ↔ y < x
  constructor
  · intro h
    rcases hs.total hy hx with hle | hle
    · exact lt_of_le_of_ne hle (fun he ↦ h.ne (congrArg toLinearExtension he))
    · exact (h.not_ge (toLinearExtension.monotone hle)).elim
  · intro h
    exact lt_of_le_of_ne (toLinearExtension.monotone h.le) (fun he ↦ h.ne he)

open Classical in
private theorem d_flag {s : Finset P} (hs : IsChain (· ≤ ·) (s : Set P)) :
    delta P (e s) = ∑ x ∈ s, sign ℤ s x • e (s.erase x) := by
  refine (d_e (V := LinearExtension P) s).trans ?_
  refine Finset.sum_congr rfl fun x hx ↦ ?_
  rw [sign_flag hs hx]
  congr
  exact Subsingleton.elim _ _

variable (P)

/-- Include a single augmented degree by forgetting the cardinality. -/
private def put (k : ℕ) : ChainSpace ℤ P k →ₗ[ℤ] C P :=
  Finsupp.linearCombination ℤ fun s ↦ e s.carrier

/-- Project onto chains with exactly the given cardinality. -/
private def pick (k : ℕ) : C P →ₗ[ℤ] ChainSpace ℤ P k :=
  Finsupp.linearCombination ℤ (vec ℤ k)

private theorem put_single {k : ℕ} (s : Chain P k) :
    put P k (Finsupp.single s 1) = e s.carrier := by
  simp only [put, Finsupp.linearCombination_single, one_smul]

private theorem pick_e (k : ℕ) (s : Finset P) :
    pick P k (e s) = vec ℤ k s := by
  simp only [pick, e, Finsupp.linearCombination_single, one_smul]

private theorem put_mem {k : ℕ} (x : ChainSpace ℤ P k) : put P k x ∈ supported (allowed P) := by
  induction x using Finsupp.induction_linear with
  | zero => rw [map_zero]; exact zero_mem _
  | add x y hx hy => rw [map_add]; exact add_mem hx hy
  | single s r =>
    rw [← Finsupp.smul_single_one s r, map_smul, put_single]
    exact (supported (allowed P)).smul_mem r (e_mem s.isChain)

private theorem pick_put {k : ℕ} (x : ChainSpace ℤ P k) : pick P k (put P k x) = x := by
  have h : pick P k ∘ₗ put P k = LinearMap.id := by
    refine Finsupp.lhom_ext' fun s ↦ LinearMap.ext_ring ?_
    simp only [LinearMap.comp_apply, Finsupp.lsingle_apply, put_single, pick_e,
      vec_eq_single, LinearMap.id_apply]
  exact DFunLike.congr_fun h x

private theorem d_put_zero (x : ChainSpace ℤ P 0) : delta P (put P 0 x) = 0 := by
  have h : delta P ∘ₗ put P 0 = 0 := by
    refine Finsupp.lhom_ext' fun s ↦ LinearMap.ext_ring ?_
    simp only [LinearMap.comp_apply, Finsupp.lsingle_apply, put_single,
      Finset.card_eq_zero.mp s.card_eq, LinearMap.zero_apply]
    exact d_empty (V := LinearExtension P)
  exact DFunLike.congr_fun h x

private theorem d_put (k : ℕ) (x : ChainSpace ℤ P (k + 1)) :
    delta P (put P (k + 1) x) = put P k (boundary ℤ P k x) := by
  classical
  have h : delta P ∘ₗ put P (k + 1) = put P k ∘ₗ boundary ℤ P k := by
    refine Finsupp.lhom_ext' fun s ↦ LinearMap.ext_ring ?_
    simp only [LinearMap.comp_apply, Finsupp.lsingle_apply, put_single,
      d_flag s.isChain, boundary_single, map_sum]
    refine Finset.sum_congr rfl fun i hi ↦ ?_
    let t : Chain P k :=
      ⟨s.carrier.erase i, s.isChain.mono (by simp),
        by rw [Finset.card_erase_of_mem hi, s.card_eq]; rfl⟩
    rw [map_smul, show s.carrier.erase i = t.carrier from rfl, vec_eq_single, put_single]
  exact DFunLike.congr_fun h x

private theorem vec_zero {k : ℕ} {s : Finset P} (h : s.card ≠ k) :
    vec ℤ k s = 0 := by
  rw [vec, dite_eq_right fun h' ↦ h h'.2]

private theorem pick_d (k : ℕ) {x : C P} (hx : x ∈ supported (allowed P)) :
    pick P k (delta P x) = boundary ℤ P k (pick P (k + 1) x) := by
  classical
  refine supported_ext (f := pick P k ∘ₗ delta P) (g := boundary ℤ P k ∘ₗ pick P (k + 1)) ?_ hx
  intro s hs
  change IsChain (· ≤ ·) (s : Set P) at hs
  rw [LinearMap.comp_apply, LinearMap.comp_apply, pick_e, d_flag hs, map_sum]
  by_cases h : s.card = k + 1
  · rw [boundary_vec ℤ hs h]
    exact Finset.sum_congr rfl fun i _ ↦ by rw [map_smul, pick_e]
  · rw [vec_zero P h, map_zero]
    refine Finset.sum_eq_zero fun i hi ↦ ?_
    have hc : (s.erase i).card ≠ k := by
      rw [Finset.card_erase_of_mem hi]
      have := Finset.card_pos.mpr ⟨i, hi⟩
      omega
    rw [map_smul, pick_e, vec_zero P hc, smul_zero]

private theorem sum_degrees [Fintype P] {x : C P} (hx : x ∈ supported (allowed P)) :
    ∑ k ∈ Finset.range (Fintype.card P + 1), put P k (pick P k x) = x := by
  let F : C P →ₗ[ℤ] C P :=
    ∑ k ∈ Finset.range (Fintype.card P + 1), put P k ∘ₗ pick P k
  suffices F x = (LinearMap.id : C P →ₗ[ℤ] C P) x by
    simpa only [F, LinearMap.sum_apply, LinearMap.comp_apply, LinearMap.id_apply] using this
  refine supported_ext ?_ hx
  intro s hs
  have hmem : s.card ∈ Finset.range (Fintype.card P + 1) :=
    Finset.mem_range.mpr (Nat.lt_succ_of_le (Finset.card_le_univ s))
  simp only [F, LinearMap.sum_apply, LinearMap.comp_apply, pick_e, LinearMap.id_apply]
  rw [Finset.sum_eq_single_of_mem s.card hmem]
  · let t : Chain P s.card := ⟨s, hs, rfl⟩
    exact (congrArg (put P s.card) (vec_eq_single ℤ t)).trans (put_single P t)
  · intro k _ hk
    rw [vec_zero P hk.symm, map_zero]

/-- All-degree fillings project to fillings of the individual augmented cycles. -/
private theorem acyclic_of_exact (h : Exact (flags P)) : OrderComplexAcyclic ℤ P := by
  change ∀ x : C P, x ∈ supported (allowed P) → delta P x = 0 →
    ∃ y, y ∈ supported (allowed P) ∧ delta P y = x at h
  have fill (k : ℕ) (x : ChainSpace ℤ P k) (hx : delta P (put P k x) = 0) :
      ∃ y, boundary ℤ P k y = x := by
    obtain ⟨y, hy, hyx⟩ := h _ (put_mem P x) hx
    exact ⟨pick P (k + 1) y, by rw [← pick_d P k hy, hyx, pick_put]⟩
  constructor
  · exact fun x ↦ fill 0 x (d_put_zero P x)
  · intro k x hx
    rw [LinearMap.mem_ker] at hx
    exact fill (k + 1) x (by rw [d_put, hx, map_zero])

/-- Conversely, add the finitely many fillings of the homogeneous parts. -/
private theorem exact_of_acyclic [Finite P] (h : OrderComplexAcyclic ℤ P) :
    Exact (flags P) := by
  let := Fintype.ofFinite P
  change ∀ x : C P, x ∈ supported (allowed P) → delta P x = 0 →
    ∃ y, y ∈ supported (allowed P) ∧ delta P y = x
  intro x hx hd
  have fill (k : ℕ) : ∃ y, boundary ℤ P k y = pick P k x := by
    cases k with
    | zero => exact h.surjective_boundary_zero _
    | succ k =>
      apply h.ker_le_range k
      rw [LinearMap.mem_ker, ← pick_d P k hx, hd, map_zero]
  choose y hy using fill
  refine ⟨∑ k ∈ Finset.range (Fintype.card P + 1), put P (k + 1) (y k),
    (supported (allowed P)).sum_mem (fun i _ ↦ put_mem P (y i)), ?_⟩
  rw [map_sum]
  exact (Finset.sum_congr rfl (fun k _ ↦ by rw [d_put, hy])).trans (sum_degrees P hx)

/-- Exactness of augmented flag chains detects integral acyclicity of the upper-set space. -/
public theorem exact_flags_iff [Finite P] :
    Exact (flags P) ↔ AcyclicSpace (WithUpperSet P) := by
  let : PartialOrder (WithUpperSet P) := ‹PartialOrder P›
  let : Finite (WithUpperSet P) := Finite.of_equiv P WithUpperSet.toUpperSet
  have h := acyclicOver_iff_orderComplexAcyclic ℤ (P := WithUpperSet P)
  constructor
  · intro he
    obtain ⟨hc, hv⟩ := h.mpr (acyclic_of_exact P he)
    exact ⟨hc, hv⟩
  · intro ha
    exact exact_of_acyclic P (h.mp ⟨ha.pathConnected, ha.vanish⟩)

end TopologyByExample.CWTube.Dual
