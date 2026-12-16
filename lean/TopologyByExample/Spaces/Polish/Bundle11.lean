/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import Mathlib.Analysis.Real.Cardinality
import Mathlib.Logic.Equiv.List
public import Mathlib.Topology.Baire.Lemmas
public import Mathlib.Topology.Compactness.Paracompact
public import Mathlib.Topology.Compactness.SigmaCompact
public import Mathlib.Topology.Connected.LocallyConnected
public import Mathlib.Topology.Instances.Irrational
public import TopologyByExample.Spaces.General.Bundle21
public import TopologyByExample.Spaces.NiemytzkiPlane
public import TopologyByExample.Spaces.OrderAndOrdinal.Bundle09
public import TopologyByExample.Spaces.Polish.Bundle05
public import TopologyByExample.Spaces.SetTheoretic.Bundle05
public import TopologyByExample.Theorems.Compactness.Bundle01
public import TopologyByExample.Theorems.Compactness.Bundle04
public import TopologyByExample.Theorems.Connectedness.Bundle07
public import TopologyByExample.Theorems.CoverGames
import all TopologyByExample.Theorems.CoverGames
public import TopologyByExample.Theorems.General.Bundle15
public import TopologyByExample.Theorems.PSpaces
public import TopologyByExample.Theorems.Polish.Bundle01
public import TopologyByExample.Theorems.Polish.Bundle09
public import TopologyByExample.Theorems.Separation.Bundle01
public import TopologyByExample.Theorems.Separation.Bundle02
public import TopologyByExample.Theorems.SetTheoretic.Bundle01
public import TopologyByExample.Theorems.SetTheoretic.Bundle04

/-!
# `TopologyByExample.Spaces.Polish.Bundle11`

Consolidated from 8 module(s) to reduce build overhead.

This file was consolidated by Antigravity (Google's AI model) working under the
direction of David R. MacIver, who reviews it and is responsible for it.
-/
-- Source: TopologyByExample.Spaces.BernsteinNiemytzkiCorkscrew
section _Consolidated_001

/-!
# The Bernstein–Niemytzki corkscrew and its deleted variant

We partition the real line into a Bernstein set `B` and its complement `Bᶜ` such that every
countable intersection of dense open subsets of `ℝ` meets both `B` and `Bᶜ` in a dense subset
of `ℝ`. Applying the double Jones construction to the Niemytzki plane with alternating gluing
loci `H = axisPt '' B` and `K = axisPt '' Bᶜ` produces two regular, locally arc-connected,
arc-connected, countably metacompact spaces that fail to be completely regular:

* `TopologyByExample.BernsteinNiemytzkiCorkscrew.Space` (with both ideal ends): every continuous
  real-valued function takes the same value at both ends, so the space is not functionally
  Hausdorff (and not strongly connected).
* `TopologyByExample.BernsteinNiemytzkiCorkscrew.Deleted` (with the lower ideal end removed):
  every pair of distinct points is separated by a continuous `[0, 1]`-valued function, so the
  space is functionally Hausdorff, yet it remains non-completely-regular.

This file was written by Gemini (Google's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public noncomputable section
open Set Filter Topology TopologicalSpace Cardinal
open scoped unitInterval

namespace TopologyByExample.BernsteinNiemytzkiCorkscrew

/-! ### A comeagre-dense Bernstein partition of `ℝ` -/

/-- A dense open subset of `ℝ`. -/
abbrev DenseOpen := {S : Set ℝ // IsOpen S ∧ Dense S}

/-- A target set for the Bernstein recursion: a countable intersection of dense open sets
restricted to a nonempty rational open interval. -/
abbrev Target := (ℕ → DenseOpen) × {p : ℚ × ℚ // p.1 < p.2}

/-- The subset of `ℝ` specified by a target: a countable intersection of dense open sets
intersected with a rational open interval. -/
def targetSet (t : Target) : Set ℝ :=
  (⋂ k : ℕ, (t.1 k).val) ∩ Ioo (t.2.val.1 : ℝ) (t.2.val.2 : ℝ)

private theorem split_interval {S : Set ℝ} (hSo : IsOpen S) (hSd : Dense S)
    {a b : ℝ} (hab : a < b) :
    ∃ l₁ r₁ l₂ r₂ : ℝ, a < l₁ ∧ l₁ < r₁ ∧ r₁ < l₂ ∧ l₂ < r₂ ∧ r₂ < b ∧
      Icc l₁ r₁ ⊆ S ∧ Icc l₂ r₂ ⊆ S := by
  let m : ℝ := (a + b) / 2
  have ham : a < m := by dsimp only [m]; linarith
  have hmb : m < b := by dsimp only [m]; linarith
  obtain ⟨x₁, hx₁I, hx₁S⟩ :=
    hSd.inter_open_nonempty (Ioo a m) isOpen_Ioo ⟨(a + m) / 2, by linarith, by linarith⟩
  obtain ⟨ε₁, hε₁, hball₁⟩ := Metric.isOpen_iff.mp (hSo.inter isOpen_Ioo) x₁ ⟨hx₁S, hx₁I⟩
  obtain ⟨x₂, hx₂I, hx₂S⟩ :=
    hSd.inter_open_nonempty (Ioo m b) isOpen_Ioo ⟨(m + b) / 2, by linarith, by linarith⟩
  obtain ⟨ε₂, hε₂, hball₂⟩ := Metric.isOpen_iff.mp (hSo.inter isOpen_Ioo) x₂ ⟨hx₂S, hx₂I⟩
  let δ₁ := ε₁ / 2
  let δ₂ := ε₂ / 2
  have hδ₁ : 0 < δ₁ := half_pos hε₁
  have hδ₂ : 0 < δ₂ := half_pos hε₂
  have hδ₁_lt : δ₁ < ε₁ := half_lt_self hε₁
  have hδ₂_lt : δ₂ < ε₂ := half_lt_self hε₂
  have hsub₁ : Icc (x₁ - δ₁) (x₁ + δ₁) ⊆ S ∩ Ioo a m := fun y hy ↦ hball₁ (by
    rw [Metric.mem_ball, Real.dist_eq, abs_lt]
    exact ⟨by linarith [hy.1], by linarith [hy.2]⟩)
  have hsub₂ : Icc (x₂ - δ₂) (x₂ + δ₂) ⊆ S ∩ Ioo m b := fun y hy ↦ hball₂ (by
    rw [Metric.mem_ball, Real.dist_eq, abs_lt]
    exact ⟨by linarith [hy.1], by linarith [hy.2]⟩)
  have h1l := (hsub₁ ⟨le_rfl, by linarith⟩).2
  have h1r := (hsub₁ ⟨by linarith, le_rfl⟩).2
  have h2l := (hsub₂ ⟨le_rfl, by linarith⟩).2
  have h2r := (hsub₂ ⟨by linarith, le_rfl⟩).2
  refine ⟨x₁ - δ₁, x₁ + δ₁, x₂ - δ₂, x₂ + δ₂, h1l.1, by linarith,
    h1r.2.trans h2l.1, by linarith, h2r.2,
    fun y hy ↦ (hsub₁ hy).1, fun y hy ↦ (hsub₂ hy).1⟩

private def treeNext (S : DenseOpen) (p : {p : ℝ × ℝ // p.1 < p.2}) (b : Bool) :
    {p : ℝ × ℝ // p.1 < p.2} :=
  let h := split_interval S.property.1 S.property.2 p.property
  if b then ⟨(h.choose_spec.choose_spec.choose, h.choose_spec.choose_spec.choose_spec.choose),
    h.choose_spec.choose_spec.choose_spec.choose_spec.2.2.2.1⟩
  else ⟨(h.choose, h.choose_spec.choose),
    h.choose_spec.choose_spec.choose_spec.choose_spec.2.1⟩

private theorem treeNext_spec (S : DenseOpen) (p : {p : ℝ × ℝ // p.1 < p.2}) :
    p.val.1 < (treeNext S p false).val.1 ∧
    (treeNext S p false).val.1 < (treeNext S p false).val.2 ∧
    (treeNext S p false).val.2 < (treeNext S p true).val.1 ∧
    (treeNext S p true).val.1 < (treeNext S p true).val.2 ∧
    (treeNext S p true).val.2 < p.val.2 ∧
    Icc (treeNext S p false).val.1 (treeNext S p false).val.2 ⊆ S.val ∧
    Icc (treeNext S p true).val.1 (treeNext S p true).val.2 ⊆ S.val := by
  dsimp only [treeNext]
  exact (split_interval S.property.1 S.property.2 p.property).choose_spec.choose_spec
    |>.choose_spec.choose_spec

private def treeStep (U : ℕ → DenseOpen) (a b : ℝ) (hab : a < b) :
    (n : ℕ) → (Fin n → Bool) → {p : ℝ × ℝ // p.1 < p.2}
  | 0, _ => ⟨(a, b), hab⟩
  | n + 1, f => treeNext (U n) (treeStep U a b hab n (Fin.init f)) (f (Fin.last n))

/-- Every target set has cardinality continuum. -/
theorem cardinal_targetSet (t : Target) : #(targetSet t) = continuum := by
  apply le_antisymm
  · rw [← Cardinal.mk_real]
    exact mk_subtype_le _
  · let a : ℝ := t.2.val.1
    let b : ℝ := t.2.val.2
    have hab : a < b := by dsimp only [a, b]; exact_mod_cast t.2.property
    let cell := treeStep t.1 a b hab
    let left (α : ℕ → Bool) (n : ℕ) : ℝ := (cell n (fun i ↦ α i)).val.1
    let right (α : ℕ → Bool) (n : ℕ) : ℝ := (cell n (fun i ↦ α i)).val.2
    have hstep (α : ℕ → Bool) (n : ℕ) :
        left α n < left α (n + 1) ∧ left α (n + 1) < right α (n + 1) ∧
        right α (n + 1) < right α n ∧
        Icc (left α (n + 1)) (right α (n + 1)) ⊆ (t.1 n).val := by
      have hinit : Fin.init (fun i : Fin (n + 1) ↦ α i) = fun i : Fin n ↦ α i := by
        ext i; simp [Fin.init]
      have hrec : cell (n + 1) (fun i ↦ α i) = treeNext (t.1 n) (cell n (fun i ↦ α i)) (α n) := by
        change treeNext (t.1 n) (cell n (Fin.init (fun i ↦ α i))) (α (Fin.last n)) = _
        rw [hinit, Fin.val_last]
      obtain ⟨h1, h2, h3, h4, h5, hsub1, hsub2⟩ := treeNext_spec (t.1 n) (cell n (fun i ↦ α i))
      dsimp only [left, right]
      rw [hrec]
      cases hα : α n
      · exact ⟨h1, h2, h3.trans (h4.trans h5), hsub1⟩
      · exact ⟨h1.trans (h2.trans h3), h4, h5, hsub2⟩
    have hL_mono (α : ℕ → Bool) : StrictMono (left α) :=
      strictMono_nat_of_lt_succ fun n ↦ (hstep α n).1
    have hR_anti (α : ℕ → Bool) : StrictAnti (right α) :=
      strictAnti_nat_of_succ_lt fun n ↦ (hstep α n).2.2.1
    have hLR (α : ℕ → Bool) (n m : ℕ) : left α n ≤ right α m := by
      let k := max n m + 1
      have h1 : left α n ≤ left α k := (hL_mono α).monotone (Nat.le_succ_of_le (le_max_left n m))
      have h2 : left α k < right α k := (hstep α (max n m)).2.1
      have h3 : right α k ≤ right α m :=
        (hR_anti α).antitone (Nat.le_succ_of_le (le_max_right n m))
      linarith
    let pt (α : ℕ → Bool) : ℝ := ⨆ n, left α n
    have hbdd (α : ℕ → Bool) : BddAbove (range (left α)) :=
      ⟨right α 0, by rintro _ ⟨n, rfl⟩; exact hLR α n 0⟩
    have hpt_mem_Icc (α : ℕ → Bool) (m : ℕ) : pt α ∈ Icc (left α m) (right α m) :=
      ⟨le_ciSup (hbdd α) m, ciSup_le fun n ↦ hLR α n m⟩
    have hpt_mem (α : ℕ → Bool) : pt α ∈ targetSet t := by
      refine ⟨mem_iInter.mpr fun k ↦ (hstep α k).2.2.2 (hpt_mem_Icc α (k + 1)), ?_, ?_⟩
      · have h0 : left α 0 = a := rfl
        have h1 := (hstep α 0).1
        have h2 := (hpt_mem_Icc α 1).1
        linarith
      · have h0 : right α 0 = b := rfl
        have h1 := (hstep α 0).2.2.1
        have h2 := (hpt_mem_Icc α 1).2
        linarith
    have hpt_inj : Function.Injective pt := by
      classical
      intro α β hαβ
      by_contra hne
      have hex : ∃ n, α n ≠ β n := by
        by_contra hall
        exact hne (funext fun n ↦ by_contra fun h ↦ hall ⟨n, h⟩)
      let n := Nat.find hex
      have hn_ne : α n ≠ β n := Nat.find_spec hex
      have hn_eq : ∀ i : Fin n, α i = β i := fun i ↦
        by_contra fun h ↦ Nat.find_min hex i.isLt h
      have hinit_eq : (fun i : Fin n ↦ α i) = fun i : Fin n ↦ β i := funext hn_eq
      have hrecA : cell (n + 1) (fun i ↦ α i) =
          treeNext (t.1 n) (cell n (fun i ↦ α i)) (α n) := by
        change treeNext (t.1 n) (cell n (Fin.init (fun i ↦ α i))) (α (Fin.last n)) = _
        have hinit : Fin.init (fun i : Fin (n + 1) ↦ α i) = fun i : Fin n ↦ α i := by
          ext i; simp [Fin.init]
        rw [hinit, Fin.val_last]
      have hrecB : cell (n + 1) (fun i ↦ β i) =
          treeNext (t.1 n) (cell n (fun i ↦ α i)) (β n) := by
        change treeNext (t.1 n) (cell n (Fin.init (fun i ↦ β i))) (β (Fin.last n)) = _
        have hinit : Fin.init (fun i : Fin (n + 1) ↦ β i) = fun i : Fin n ↦ α i := by
          ext i; simp [Fin.init, hn_eq i]
        rw [hinit, Fin.val_last]
      have hgap := (treeNext_spec (t.1 n) (cell n (fun i ↦ α i))).2.2.1
      have pA := hpt_mem_Icc α (n + 1)
      have pB := hpt_mem_Icc β (n + 1)
      cases hαn : α n <;> cases hβn : β n
      · exact hn_ne (hαn.trans hβn.symm)
      · have hrA : right α (n + 1) = (treeNext (t.1 n) (cell n (fun i ↦ α i)) false).val.2 := by
          change (cell (n + 1) (fun i ↦ α i)).val.2 = _; rw [hrecA, hαn]
        have hlB : left β (n + 1) = (treeNext (t.1 n) (cell n (fun i ↦ α i)) true).val.1 := by
          change (cell (n + 1) (fun i ↦ β i)).val.1 = _; rw [hrecB, hβn]
        linarith [pA.2, pB.1, hαβ, hgap, hrA, hlB]
      · have hlA : left α (n + 1) = (treeNext (t.1 n) (cell n (fun i ↦ α i)) true).val.1 := by
          change (cell (n + 1) (fun i ↦ α i)).val.1 = _; rw [hrecA, hαn]
        have hrB : right β (n + 1) = (treeNext (t.1 n) (cell n (fun i ↦ α i)) false).val.2 := by
          change (cell (n + 1) (fun i ↦ β i)).val.2 = _; rw [hrecB, hβn]
        linarith [pA.1, pB.2, hαβ, hgap, hlA, hrB]
      · exact hn_ne (hαn.trans hβn.symm)
    have hcard : #(ℕ → Bool) = continuum := by
      simp only [mk_arrow, mk_bool, mk_nat, lift_ofNat, lift_aleph0, two_power_aleph0]
    rw [← hcard]
    exact mk_le_of_injective (f := fun α ↦ (⟨pt α, hpt_mem α⟩ : targetSet t))
      fun α β h ↦ hpt_inj (congrArg Subtype.val h)

private theorem cardinal_denseOpen_le : #DenseOpen ≤ continuum := by
  obtain ⟨B, hBc, -, hBb⟩ := TopologicalSpace.exists_countable_basis ℝ
  let φ (S : DenseOpen) : Set B := {b : B | b.val ⊆ S.val}
  have hopen_eq (S : DenseOpen) : S.val = ⋃₀ {U | U ∈ B ∧ U ⊆ S.val} := by
    obtain ⟨S₁, hS₁B, hS₁⟩ := hBb.open_eq_sUnion S.property.1
    ext x
    constructor
    · intro hx
      rw [hS₁] at hx
      obtain ⟨U, hUS₁, hxU⟩ := hx
      exact ⟨U, ⟨hS₁B hUS₁, hS₁.symm ▸ subset_sUnion_of_mem hUS₁⟩, hxU⟩
    · rintro ⟨U, ⟨-, hUS⟩, hxU⟩
      exact hUS hxU
  have hφ : Function.Injective φ := by
    intro S T hST
    apply Subtype.ext
    rw [hopen_eq S, hopen_eq T]
    congr 1
    ext U
    constructor
    · rintro ⟨hUB, hUS⟩
      have hmem : (⟨U, hUB⟩ : B) ∈ φ T := hST ▸ hUS
      exact ⟨hUB, hmem⟩
    · rintro ⟨hUB, hUT⟩
      have hmem : (⟨U, hUB⟩ : B) ∈ φ S := hST.symm ▸ hUT
      exact ⟨hUB, hmem⟩
  calc #DenseOpen ≤ #(Set B) := mk_le_of_injective hφ
    _ = 2 ^ #B := mk_set
    _ ≤ 2 ^ ℵ₀ := power_le_power_left two_ne_zero (le_aleph0_iff_set_countable.mpr hBc)
    _ = continuum := two_power_aleph0

/-- There are at most continuum many recursion targets. -/
theorem cardinal_target_le : #Target ≤ continuum := by
  have h1 : #(ℕ → DenseOpen) ≤ continuum := by
    calc #(ℕ → DenseOpen) = #DenseOpen ^ ℵ₀ := by simp
      _ ≤ continuum ^ ℵ₀ := power_le_power_right cardinal_denseOpen_le
      _ = continuum := by
        rw [← two_power_aleph0, ← power_mul, aleph0_mul_aleph0]
  have h2 : #{p : ℚ × ℚ // p.1 < p.2} ≤ continuum :=
    (mk_subtype_le _).trans ((mk_le_aleph0 (α := ℚ × ℚ)).trans aleph0_le_continuum)
  rw [mk_prod]
  simpa only [lift_id] using (mul_le_mul' h1 h2).trans (by rw [continuum_mul_self])

/-- An enumeration of all recursion targets by the initial ordinal of cardinality continuum. -/
def targetEnum : BernsteinRecursion.Index → Target := by
  haveI : Nonempty Target :=
    ⟨(fun _ ↦ ⟨univ, isOpen_univ, dense_univ⟩, ⟨(0, 1), zero_lt_one⟩)⟩
  have hle : #Target ≤ #BernsteinRecursion.Index := by
    rw [BernsteinRecursion.cardinal_index]
    exact cardinal_target_le
  exact Function.invFun hle.some

private theorem targetEnum_surjective : Function.Surjective targetEnum := by
  have : Nonempty Target :=
    ⟨(fun _ ↦ ⟨univ, isOpen_univ, dense_univ⟩, ⟨(0, 1), zero_lt_one⟩)⟩
  have hle : #Target ≤ #BernsteinRecursion.Index := by
    rw [BernsteinRecursion.cardinal_index]
    exact cardinal_target_le
  exact Function.invFun_surjective hle.some.injective

/-- The Bernstein subset of `ℝ` constructed by transfinite recursion so that every countable
intersection of dense open subsets of `ℝ` meets both `bernstein` and `bernsteinᶜ` densely. -/
def bernstein : Set ℝ :=
  range fun a ↦
    (BernsteinRecursion.pairs (fun a ↦ targetSet (targetEnum a))
      (fun a ↦ cardinal_targetSet (targetEnum a)) a).1

/-- Every countable intersection of dense open subsets of `ℝ` meets `bernstein` densely. -/
theorem dense_inter_bernstein {U : ℕ → Set ℝ} (hU : ∀ k, IsOpen (U k) ∧ Dense (U k)) :
    Dense ((⋂ k, U k) ∩ bernstein) := by
  refine dense_iff_inter_open.mpr fun V hVo ⟨x, hxV⟩ ↦ ?_
  obtain ⟨ε, hε, hball⟩ := Metric.isOpen_iff.mp hVo x hxV
  obtain ⟨p, hxp, hpx⟩ := exists_rat_btwn (show x - ε < x by linarith)
  obtain ⟨q, hxq, hqx⟩ := exists_rat_btwn (show x < x + ε by linarith)
  let t : Target := (fun k ↦ ⟨U k, hU k⟩, ⟨(p, q), by exact_mod_cast hpx.trans hxq⟩)
  obtain ⟨a, ha⟩ := targetEnum_surjective t
  let C : BernsteinRecursion.Index → Set ℝ := fun b ↦ targetSet (targetEnum b)
  let hC : ∀ b, #(C b) = continuum := fun b ↦ cardinal_targetSet (targetEnum b)
  let y := (BernsteinRecursion.pairs C hC a).1
  have hyT : y ∈ targetSet t := by
    have hmem : y ∈ C a := (BernsteinRecursion.pairs_spec C hC a).1
    simpa only [C, ha] using hmem
  have hyV : y ∈ V := hball (by
    rw [Metric.mem_ball, Real.dist_eq, abs_lt]
    exact ⟨by linarith [hyT.2.1], by linarith [hyT.2.2]⟩)
  exact ⟨y, hyV, hyT.1, ⟨a, rfl⟩⟩

/-- Every countable intersection of dense open subsets of `ℝ` meets `bernsteinᶜ` densely. -/
theorem dense_inter_compl_bernstein {U : ℕ → Set ℝ} (hU : ∀ k, IsOpen (U k) ∧ Dense (U k)) :
    Dense ((⋂ k, U k) ∩ bernsteinᶜ) := by
  refine dense_iff_inter_open.mpr fun V hVo ⟨x, hxV⟩ ↦ ?_
  obtain ⟨ε, hε, hball⟩ := Metric.isOpen_iff.mp hVo x hxV
  obtain ⟨p, hxp, hpx⟩ := exists_rat_btwn (show x - ε < x by linarith)
  obtain ⟨q, hxq, hqx⟩ := exists_rat_btwn (show x < x + ε by linarith)
  let t : Target := (fun k ↦ ⟨U k, hU k⟩, ⟨(p, q), by exact_mod_cast hpx.trans hxq⟩)
  obtain ⟨a, ha⟩ := targetEnum_surjective t
  let C : BernsteinRecursion.Index → Set ℝ := fun b ↦ targetSet (targetEnum b)
  let hC : ∀ b, #(C b) = continuum := fun b ↦ cardinal_targetSet (targetEnum b)
  let y := (BernsteinRecursion.pairs C hC a).2
  have hyT : y ∈ targetSet t := by
    have hmem : y ∈ C a := (BernsteinRecursion.pairs_spec C hC a).2.1
    simpa only [C, ha] using hmem
  have hyC : y ∈ bernsteinᶜ :=
    disjoint_right.mp (BernsteinRecursion.disjoint_ranges C hC) ⟨a, rfl⟩
  have hyV : y ∈ V := hball (by
    rw [Metric.mem_ball, Real.dist_eq, abs_lt]
    exact ⟨by linarith [hyT.2.1], by linarith [hyT.2.2]⟩)
  exact ⟨y, hyV, hyT.1, hyC⟩

/-- The Bernstein set is nonempty. -/
theorem bernstein_nonempty : bernstein.Nonempty := by
  obtain ⟨x, -, hx⟩ := (dense_inter_bernstein (U := fun _ ↦ univ)
    (fun _ ↦ ⟨isOpen_univ, dense_univ⟩)).nonempty
  exact ⟨x, hx⟩

/-- The complement of the Bernstein set is nonempty. -/
theorem compl_bernstein_nonempty : bernsteinᶜ.Nonempty := by
  obtain ⟨x, -, hx⟩ := (dense_inter_compl_bernstein (U := fun _ ↦ univ)
    (fun _ ↦ ⟨isOpen_univ, dense_univ⟩)).nonempty
  exact ⟨x, hx⟩

/-! ### Niemytzki Baire propagation -/

/-- If a continuous real function on the Niemytzki plane is bounded above by `a` on a
Euclidean-dense subset of the `x`-axis, then the set of axis points where it stays at most `a`
contains a countable intersection of dense open subsets of `ℝ`. -/
theorem exists_dense_open_iInter_le (g : C(Niemytzki, ℝ)) (a : ℝ) {S : Set ℝ} (hS : Dense S)
    (hSa : ∀ x ∈ S, g (Niemytzki.axisPt x) ≤ a) :
    ∃ U : ℕ → Set ℝ, (∀ k, IsOpen (U k) ∧ Dense (U k)) ∧
      (⋂ k, U k) ⊆ {x : ℝ | g (Niemytzki.axisPt x) ≤ a} := by
  let E (m k : ℕ) : Set ℝ :=
    {x : ℝ | ∀ p ∈ Niemytzki.disc x (1 / ((k : ℝ) + 1)), a + 1 / ((m : ℝ) + 1) < g p}
  have hcover : ∀ x : ℝ, a < g (Niemytzki.axisPt x) → ∃ m k, x ∈ E m k := by
    intro x hx
    obtain ⟨m, hm⟩ := exists_nat_one_div_lt (sub_pos.mpr hx)
    have hga : a + 1 / ((m : ℝ) + 1) < g (Niemytzki.axisPt x) := by linarith
    have hnhds : g ⁻¹' Ioi (a + 1 / ((m : ℝ) + 1)) ∈ 𝓝 (Niemytzki.axisPt x) :=
      (isOpen_Ioi.preimage g.continuous).mem_nhds hga
    obtain ⟨r, hr, hrsub⟩ := (Niemytzki.hasBasis_nhds_axisPt x).mem_iff.mp hnhds
    obtain ⟨k, hk⟩ := exists_nat_one_div_lt hr
    refine ⟨m, k, fun p hp ↦ hrsub (Or.inr (Niemytzki.disc_mono hk.le hp))⟩
  have hdense (m k : ℕ) : Dense (closure (E m k))ᶜ := by
    rw [← interior_eq_empty_iff_dense_compl]
    apply eq_empty_of_forall_notMem
    intro x₀ hx₀
    obtain ⟨ε, hε, hball⟩ := Metric.isOpen_iff.mp isOpen_interior x₀ hx₀
    let u := x₀ - ε
    let v := x₀ + ε
    have huv_sub : Ioo u v ⊆ closure (E m k) := by
      intro x hx
      refine interior_subset (hball ?_)
      rw [Metric.mem_ball, Real.dist_eq, abs_lt]
      exact ⟨by linarith [hx.1, show u = x₀ - ε from rfl],
        by linarith [hx.2, show v = x₀ + ε from rfl]⟩
    let u' := (2 * u + v) / 3
    let v' := (u + 2 * v) / 3
    have hu_lt : u < u' := by dsimp only [u', u, v]; linarith
    have hv_lt : v' < v := by dsimp only [v', u, v]; linarith
    have hu'v' : u' < v' := by dsimp only [u', v', u, v]; linarith
    let r : ℝ := 1 / ((k : ℝ) + 1)
    have hr : 0 < r := by dsimp only [r]; positivity
    have hstrip : ∀ p : Niemytzki, p.toPlane.1 ∈ Ioo u' v' →
        0 < p.toPlane.2 → p.toPlane.2 < r → a + 1 / ((m : ℝ) + 1) < g p := by
      intro p hpx hpy0 hpyr
      have hpx_uv : p.toPlane.1 ∈ Ioo u v :=
        ⟨hu_lt.trans hpx.1, hpx.2.trans hv_lt⟩
      let δ := min (min (p.toPlane.1 - u) (v - p.toPlane.1)) (min 1 (r * p.toPlane.2 / 2))
      have hδ : 0 < δ := lt_min (lt_min (sub_pos.mpr hpx_uv.1) (sub_pos.mpr hpx_uv.2))
        (lt_min zero_lt_one (by positivity))
      obtain ⟨x, hxE, hxd⟩ := Metric.mem_closure_iff.mp (huv_sub hpx_uv) δ hδ
      rw [Real.dist_eq] at hxd
      have habs1 : |p.toPlane.1 - x| ≤ 1 :=
        hxd.le.trans ((min_le_right _ _).trans (min_le_left _ _))
      have habs2 : |p.toPlane.1 - x| < r * p.toPlane.2 / 2 :=
        hxd.trans_le ((min_le_right _ _).trans (min_le_right _ _))
      have hsq : (p.toPlane.1 - x) ^ 2 < r * p.toPlane.2 := by
        rw [← sq_abs]
        have hnn : 0 ≤ |p.toPlane.1 - x| := abs_nonneg _
        nlinarith [mul_le_mul_of_nonneg_left habs1 hnn]
      have hdisc : p ∈ Niemytzki.disc x r := by
        change (p.toPlane.1 - x) ^ 2 + p.toPlane.2 ^ 2 < 2 * r * p.toPlane.2
        nlinarith
      exact hxE p hdisc
    obtain ⟨s, hsI, hsS⟩ := hS.inter_open_nonempty (Ioo u' v') isOpen_Ioo
      ⟨(u' + v') / 2, by linarith, by linarith⟩
    have hgs : g (Niemytzki.axisPt s) < a + 1 / ((m : ℝ) + 1) := by
      have : (0 : ℝ) < 1 / ((m : ℝ) + 1) := by positivity
      linarith [hSa s hsS]
    have hnhds : g ⁻¹' Iio (a + 1 / ((m : ℝ) + 1)) ∈ 𝓝 (Niemytzki.axisPt s) :=
      (isOpen_Iio.preimage g.continuous).mem_nhds hgs
    obtain ⟨ρ, hρ, hρsub⟩ := (Niemytzki.hasBasis_nhds_axisPt s).mem_iff.mp hnhds
    let t := min (r / 2) ρ
    have ht0 : 0 < t := lt_min (half_pos hr) hρ
    have htr : t < r := (min_le_left _ _).trans_lt (half_lt_self hr)
    have ht2ρ : t < 2 * ρ := (min_le_right _ _).trans_lt (by linarith)
    let p := Niemytzki.ofPlane (s, t)
    have hgt : a + 1 / ((m : ℝ) + 1) < g p := by
      apply hstrip p
      · simpa [p, Niemytzki.toPlane_ofPlane (q := (s, t)) ht0.le] using hsI
      · simpa [p, Niemytzki.toPlane_ofPlane (q := (s, t)) ht0.le] using ht0
      · simpa [p, Niemytzki.toPlane_ofPlane (q := (s, t)) ht0.le] using htr
    have hlt : g p < a + 1 / ((m : ℝ) + 1) :=
      hρsub (Or.inr (Niemytzki.ofPlane_mem_disc ht0 ht2ρ))
    linarith
  refine ⟨fun n ↦ (closure (E (Nat.unpair n).1 (Nat.unpair n).2))ᶜ,
    fun n ↦ ⟨isClosed_closure.isOpen_compl, hdense _ _⟩, fun x hx ↦ ?_⟩
  by_contra hlt
  have hgt : a < g (Niemytzki.axisPt x) := not_le.mp hlt
  obtain ⟨m, k, hmk⟩ := hcover x hgt
  have hmem := mem_iInter.mp hx (Nat.pair m k)
  rw [Nat.unpair_pair] at hmem
  exact hmem (subset_closure hmk)

/-! ### The corkscrew and deleted corkscrew -/

/-- The `x`-axis embedding into the Niemytzki plane is injective. -/
theorem axisPt_injective : Function.Injective Niemytzki.axisPt := fun x y h ↦ by
  have := congrArg (fun p ↦ p.toPlane.1) h
  simpa using this

/-- Every subset of the `x`-axis is closed in the Niemytzki plane. -/
theorem isClosed_axisPt_image (A : Set ℝ) : IsClosed (Niemytzki.axisPt '' A) := by
  rw [← isOpen_compl_iff, isOpen_iff_mem_nhds]
  intro p hp
  by_cases h : p.toPlane.2 = 0
  · obtain ⟨x, rfl⟩ : ∃ x, p = Niemytzki.axisPt x := ⟨_, Niemytzki.eq_axisPt h⟩
    refine mem_of_superset ((Niemytzki.hasBasis_nhds_axisPt x).mem_of_mem one_pos) ?_
    rintro q (rfl | hq) ⟨y, hyA, hyq⟩
    · exact hp ⟨y, hyA, hyq⟩
    · exact Niemytzki.notMem_disc_of_mem_axis (hyq ▸ (by simp [Niemytzki.axis])) hq
  · refine mem_of_superset (Niemytzki.isOpen_compl_axis.mem_nhds h) ?_
    rintro q hq ⟨y, -, rfl⟩
    exact hq (by simp [Niemytzki.axis])

/-- The alternating gluing data on the Niemytzki plane: even-to-odd levels glue along the
Bernstein part `H` of the `x`-axis and odd-to-even levels glue along its complement `K`. -/
def gluing : DoubleJones.Data Niemytzki where
  H := Niemytzki.axisPt '' bernstein
  K := Niemytzki.axisPt '' bernsteinᶜ
  closedH := isClosed_axisPt_image bernstein
  closedK := isClosed_axisPt_image bernsteinᶜ
  disjoint := disjoint_left.mpr fun _ ⟨_, hx, hpx⟩ ⟨_, hy, hpy⟩ ↦
    hy (axisPt_injective (hpy.trans hpx.symm) ▸ hx)

private theorem gluing_H_nonempty : gluing.H.Nonempty := bernstein_nonempty.image _

private theorem gluing_K_nonempty : gluing.K.Nonempty := compl_bernstein_nonempty.image _

/-- The Bernstein–Niemytzki corkscrew (with both ideal ends). -/
abbrev Space := DoubleJones.Space gluing

/-- The deleted Bernstein–Niemytzki corkscrew (with the lower ideal end removed). -/
abbrev Deleted := DoubleJones.Data.DeletedSpace gluing

instance : Nontrivial Space := ⟨⟨.neg, .pos, by intro h; cases h⟩⟩

instance : Nontrivial Deleted :=
  ⟨⟨DoubleJones.Data.DeletedSpace.pos gluing,
    DoubleJones.Data.DeletedSpace.chart gluing 0 (Niemytzki.axisPt 0),
    fun h ↦ by cases congrArg Subtype.val h⟩⟩

/-! ### Ideal end coincidence and separation properties -/

private theorem ideal_values_le (f : C(Space, ℝ)) : f .pos ≤ f .neg := by
  by_contra hlt
  have hgt : f .neg < f .pos := not_le.mp hlt
  let c : ℝ := (f .neg + f .pos) / 2
  have hneg : f .neg < c := by dsimp only [c]; linarith
  have hpos : c < f .pos := by dsimp only [c]; linarith
  obtain ⟨N₁, hN₁⟩ := (gluing.isOpen_iff.mp (isOpen_Iio.preimage f.continuous)).2.1 hneg
  obtain ⟨N₂, hN₂⟩ := (gluing.isOpen_iff.mp (isOpen_Ioi.preimage f.continuous)).2.2 hpos
  have hind : ∀ k : ℕ, ∃ U : ℕ → Set ℝ, (∀ j, IsOpen (U j) ∧ Dense (U j)) ∧
      (⋂ j, U j) ⊆ {x : ℝ | f (gluing.chart (N₁ + k) (Niemytzki.axisPt x)) ≤ c} := by
    intro k
    induction k with
    | zero =>
      refine ⟨fun _ ↦ univ, fun _ ↦ ⟨isOpen_univ, dense_univ⟩, fun x _ ↦ ?_⟩
      simpa using (hN₁ N₁ le_rfl (Niemytzki.axisPt x)).le
    | succ k ih =>
      obtain ⟨U, hU, hUsub⟩ := ih
      let g : C(Niemytzki, ℝ) :=
        ⟨fun p ↦ f (gluing.chart (N₁ + ((k + 1 : ℕ) : ℤ)) p),
          f.continuous.comp (gluing.continuous_chart _)⟩
      have hsucc : N₁ + ((k + 1 : ℕ) : ℤ) = (N₁ + k) + 1 := by omega
      by_cases hp : (N₁ + (k : ℤ)) % 2 = 0
      · refine exists_dense_open_iInter_le g c (dense_inter_bernstein hU) fun x ⟨hxU, hxB⟩ ↦ ?_
        change f (gluing.chart (N₁ + ((k + 1 : ℕ) : ℤ)) (Niemytzki.axisPt x)) ≤ c
        rw [hsucc, ← gluing.chart_add_one_of_even hp ⟨x, hxB, rfl⟩]
        exact hUsub hxU
      · refine exists_dense_open_iInter_le g c (dense_inter_compl_bernstein hU)
          fun x ⟨hxU, hxB⟩ ↦ ?_
        change f (gluing.chart (N₁ + ((k + 1 : ℕ) : ℤ)) (Niemytzki.axisPt x)) ≤ c
        rw [hsucc, ← gluing.chart_add_one_of_odd hp ⟨x, hxB, rfl⟩]
        exact hUsub hxU
  let k : ℕ := Int.toNat (N₂ - N₁)
  have hk : N₂ ≤ N₁ + k := by omega
  obtain ⟨U, hU, hUsub⟩ := hind k
  obtain ⟨x, hxU, -⟩ := (dense_inter_bernstein hU).nonempty
  have hle : f (gluing.chart (N₁ + k) (Niemytzki.axisPt x)) ≤ c := hUsub hxU
  have hgt2 : c < f (gluing.chart (N₁ + k) (Niemytzki.axisPt x)) := hN₂ _ hk _
  linarith

/-- Every continuous real-valued function on the Bernstein–Niemytzki corkscrew takes the same
value at both ideal ends. -/
theorem ideal_values_eq (f : C(Space, ℝ)) : f .neg = f .pos := by
  have h1 := ideal_values_le f
  have h2 := ideal_values_le ⟨fun x ↦ -f x, f.continuous.neg⟩
  change -f .pos ≤ -f .neg at h2
  linarith

/-- Every continuous `[0, 1]`-valued function on the Bernstein–Niemytzki corkscrew takes the
same value at both ideal ends. -/
theorem ideal_values_eq_unitInterval (f : C(Space, unitInterval)) : f .neg = f .pos :=
  Subtype.ext (ideal_values_eq ⟨fun x ↦ (f x : ℝ), continuous_subtypeVal.comp f.continuous⟩)

/-- The two ideal ends of the Bernstein–Niemytzki corkscrew cannot be separated by a continuous
real-valued function. -/
theorem not_functionallyHausdorffSpace : ¬FunctionallyHausdorffSpace Space := by
  intro h
  obtain ⟨f, hf⟩ := functionallyHausdorffSpace_iff_real.mp h .neg .pos (by intro h; cases h)
  exact hf (ideal_values_eq f)

/-- The Bernstein–Niemytzki corkscrew is not strongly connected: a continuous bump supported on
level `0` off the `x`-axis is nonconstant. -/
theorem not_stronglyConnectedSpace : ¬StronglyConnectedSpace Space := by
  intro h
  let p₀ : Niemytzki := Niemytzki.ofPlane (0, 1)
  have hp₀ : p₀ ∉ Niemytzki.axis := by
    change (Niemytzki.ofPlane (0, 1)).toPlane.2 ≠ 0
    rw [Niemytzki.toPlane_ofPlane (q := (0, 1)) zero_le_one]
    exact one_ne_zero
  obtain ⟨g, hg, hgp, hgax⟩ :=
    CompletelyRegularSpace.completely_regular p₀ Niemytzki.axis Niemytzki.isClosed_axis hp₀
  let fFun : Space → ℝ
    | .point k w => if k = 0 then (σ (g w) : ℝ) else 0
    | _ => 0
  have hf_chart (j : ℤ) (w : Niemytzki) :
      fFun (gluing.chart j w) = if j = 0 then (σ (g w) : ℝ) else 0 := by
    change (if gluing.slot j w = 0 then (σ (g w) : ℝ) else 0) = _
    by_cases hwH : w ∈ gluing.H
    · obtain ⟨x, -, rfl⟩ := hwH
      have hgw : g (Niemytzki.axisPt x) = 1 := hgax (by simp [Niemytzki.axis])
      simp [hgw]
    · by_cases hwK : w ∈ gluing.K
      · obtain ⟨x, -, rfl⟩ := hwK
        have hgw : g (Niemytzki.axisPt x) = 1 := hgax (by simp [Niemytzki.axis])
        simp [hgw]
      · simp [DoubleJones.Data.slot, hwH, hwK]
  have hf_cont : Continuous fFun := by
    refine continuous_def.mpr fun U hU ↦
      gluing.isOpen_iff.mpr ⟨fun j ↦ ?_, fun h0 ↦ ⟨-1, fun j hj w ↦ ?_⟩,
        fun h0 ↦ ⟨1, fun j hj w ↦ ?_⟩⟩
    · have hc : Continuous (fun w : Niemytzki ↦ if j = 0 then (σ (g w) : ℝ) else 0) := by
        by_cases hj : j = 0
        · simp only [hj, ↓reduceIte]
          exact continuous_subtypeVal.comp (unitInterval.continuous_symm.comp hg)
        · simp only [hj, ↓reduceIte]; exact continuous_const
      have heq : fFun ∘ gluing.chart j = fun w ↦ if j = 0 then (σ (g w) : ℝ) else 0 :=
        funext (hf_chart j)
      change IsOpen ((fFun ∘ gluing.chart j) ⁻¹' U)
      rw [heq]
      exact hU.preimage hc
    · change fFun (gluing.chart j w) ∈ U
      rw [hf_chart]
      have hj' : j ≠ 0 := by omega
      simpa [hj'] using (show (0 : ℝ) ∈ U from h0)
    · change fFun (gluing.chart j w) ∈ U
      rw [hf_chart]
      have hj' : j ≠ 0 := by omega
      simpa [hj'] using (show (0 : ℝ) ∈ U from h0)
  have heq := h.apply_eq_apply ⟨fFun, hf_cont⟩ (gluing.chart 0 p₀) .pos
  change fFun (gluing.chart 0 p₀) = fFun .pos at heq
  rw [hf_chart] at heq
  simp [fFun, hgp] at heq

/-! ### Full corkscrew properties -/

/-- The Bernstein–Niemytzki corkscrew is regular. -/
theorem regularSpace : RegularSpace Space := inferInstance

/-- The Bernstein–Niemytzki corkscrew is Hausdorff. -/
theorem t2Space : T2Space Space := inferInstance

/-- The Bernstein–Niemytzki corkscrew is connected. -/
theorem connectedSpace : ConnectedSpace Space := by
  let _ : PathConnectedSpace Niemytzki := PathPreconnectedSpace.pathConnectedSpace
  exact gluing.connectedSpace gluing_H_nonempty gluing_K_nonempty

/-- The Bernstein–Niemytzki corkscrew is preconnected. -/
theorem preconnectedSpace : PreconnectedSpace Space :=
  connectedSpace.toPreconnectedSpace

/-- The Bernstein–Niemytzki corkscrew is locally connected. -/
theorem locallyConnectedSpace : LocallyConnectedSpace Space := by
  let _ : PathConnectedSpace Niemytzki := PathPreconnectedSpace.pathConnectedSpace
  exact gluing.locallyConnectedSpace gluing_H_nonempty gluing_K_nonempty

/-- The Bernstein–Niemytzki corkscrew is path connected. -/
theorem pathConnectedSpace : PathConnectedSpace Space := by
  let _ : PathConnectedSpace Niemytzki := PathPreconnectedSpace.pathConnectedSpace
  exact gluing.pathConnectedSpace gluing_H_nonempty gluing_K_nonempty

/-- The Bernstein–Niemytzki corkscrew is locally path connected. -/
theorem locallyPathConnectedSpace : LocallyPathConnectedSpace Space := by
  let _ : PathConnectedSpace Niemytzki := PathPreconnectedSpace.pathConnectedSpace
  exact gluing.locallyPathConnectedSpace gluing_H_nonempty gluing_K_nonempty

/-- The Bernstein–Niemytzki corkscrew is arc connected. -/
theorem injectivelyPathConnectedSpace : InjectivelyPathConnectedSpace Space := by
  let _ := pathConnectedSpace
  exact injectivelyPathConnectedSpace_of_t2_pathPreconnected

/-- The Bernstein–Niemytzki corkscrew is locally arc connected. -/
theorem locallyInjectivelyPathConnectedSpace : LocallyInjectivelyPathConnectedSpace Space := by
  let _ := locallyPathConnectedSpace
  exact locallyInjectivelyPathConnectedSpace_of_t2_locallyPathConnected

/-- The Bernstein–Niemytzki corkscrew is countably metacompact. -/
theorem countablyMetacompactSpace : CountablyMetacompactSpace Space := by
  let _ := Niemytzki.countablyMetacompactSpace
  exact gluing.countablyMetacompactSpace

/-! ### Deleted corkscrew properties -/

namespace Deleted

/-- The deleted Bernstein–Niemytzki corkscrew is regular. -/
theorem regularSpace : RegularSpace Deleted := inferInstance

/-- The deleted Bernstein–Niemytzki corkscrew is Hausdorff. -/
theorem t2Space : T2Space Deleted := inferInstance

/-- The deleted Bernstein–Niemytzki corkscrew is functionally Hausdorff. -/
theorem functionallyHausdorffSpace : FunctionallyHausdorffSpace Deleted :=
  DoubleJones.Data.DeletedSpace.functionallyHausdorffSpace gluing

/-- The deleted Bernstein–Niemytzki corkscrew is not completely regular. -/
theorem not_completelyRegularSpace : ¬CompletelyRegularSpace Deleted :=
  DoubleJones.Data.DeletedSpace.not_completelyRegularSpace gluing ideal_values_eq_unitInterval

/-- The deleted Bernstein–Niemytzki corkscrew is connected. -/
theorem connectedSpace : ConnectedSpace Deleted := by
  let _ : PathConnectedSpace Niemytzki := PathPreconnectedSpace.pathConnectedSpace
  exact DoubleJones.Data.DeletedSpace.connectedSpace gluing gluing_H_nonempty gluing_K_nonempty

/-- The deleted Bernstein–Niemytzki corkscrew is preconnected. -/
theorem preconnectedSpace : PreconnectedSpace Deleted :=
  connectedSpace.toPreconnectedSpace

/-- The deleted Bernstein–Niemytzki corkscrew is locally connected. -/
theorem locallyConnectedSpace : LocallyConnectedSpace Deleted := by
  let _ : PathConnectedSpace Niemytzki := PathPreconnectedSpace.pathConnectedSpace
  exact DoubleJones.Data.DeletedSpace.locallyConnectedSpace gluing
    gluing_H_nonempty gluing_K_nonempty

/-- The deleted Bernstein–Niemytzki corkscrew is path connected. -/
theorem pathConnectedSpace : PathConnectedSpace Deleted := by
  let _ : PathConnectedSpace Niemytzki := PathPreconnectedSpace.pathConnectedSpace
  exact DoubleJones.Data.DeletedSpace.pathConnectedSpace gluing gluing_H_nonempty gluing_K_nonempty

/-- The deleted Bernstein–Niemytzki corkscrew is locally path connected. -/
theorem locallyPathConnectedSpace : LocallyPathConnectedSpace Deleted := by
  let _ : PathConnectedSpace Niemytzki := PathPreconnectedSpace.pathConnectedSpace
  exact DoubleJones.Data.DeletedSpace.locallyPathConnectedSpace gluing
    gluing_H_nonempty gluing_K_nonempty

/-- The deleted Bernstein–Niemytzki corkscrew is arc connected. -/
theorem injectivelyPathConnectedSpace : InjectivelyPathConnectedSpace Deleted := by
  let _ := pathConnectedSpace
  exact injectivelyPathConnectedSpace_of_t2_pathPreconnected

/-- The deleted Bernstein–Niemytzki corkscrew is locally arc connected. -/
theorem locallyInjectivelyPathConnectedSpace : LocallyInjectivelyPathConnectedSpace Deleted := by
  let _ := locallyPathConnectedSpace
  exact locallyInjectivelyPathConnectedSpace_of_t2_locallyPathConnected

/-- The deleted Bernstein–Niemytzki corkscrew is countably metacompact. -/
theorem countablyMetacompactSpace : CountablyMetacompactSpace Deleted := by
  let _ := Niemytzki.countablyMetacompactSpace
  exact DoubleJones.Data.DeletedSpace.countablyMetacompactSpace gluing

end Deleted

end TopologyByExample.BernsteinNiemytzkiCorkscrew

end

end _Consolidated_001

-- Source: TopologyByExample.Spaces.BernsteinTPDCorkscrew
section _Consolidated_002

/-!
# The Bernstein totally path-disconnected corkscrew

We replace the open upper half-plane in the Niemytzki plane with its intersection with the
Bernstein connected set `BernsteinPlane.carrier`, obtaining a subspace
`TopologyByExample.BernsteinTPDCorkscrew.Level` of `Niemytzki` consisting of the `x`-axis
together with `BernsteinPlane.carrier ∩ {y > 0}`.

`Level` inherits Hausdorffness and complete regularity from `Niemytzki`, remains connected,
locally connected, and countably metacompact, while becoming totally path disconnected: its open
upper half embeds into `BernsteinPlane.carrier` and its `x`-axis is closed discrete.

Applying the double Jones construction to `Level` with the Bernstein partition of the `x`-axis
from `BernsteinNiemytzkiCorkscrew` yields a regular, Hausdorff, connected, locally connected,
countably metacompact, totally path disconnected corkscrew `Space` on which every continuous
real-valued function takes the same value at both ideal ends.

This file was written by Gemini (Google's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public noncomputable section

open Set Filter Topology TopologicalSpace
open scoped unitInterval Cardinal

namespace TopologyByExample.BernsteinTPDCorkscrew

open BernsteinNiemytzkiCorkscrew (bernstein dense_inter_bernstein dense_inter_compl_bernstein
  bernstein_nonempty compl_bernstein_nonempty)

/-! ### The level space `Level` -/

/-- The subspace of the Niemytzki plane consisting of the `x`-axis together with the points of
`BernsteinPlane.carrier` in the open upper half-plane. -/
abbrev Level : Type :=
  {p : Niemytzki // p.toPlane.2 = 0 ∨ p.toPlane ∈ BernsteinPlane.carrier}

/-- The underlying plane point of a point in `Level`. -/
def toPlane (p : Level) : ℝ × ℝ := p.val.toPlane

/-- Distinct points of `Level` lie over distinct plane points. -/
theorem toPlane_injective : Function.Injective toPlane := fun _ _ h ↦
  Subtype.ext (Niemytzki.toPlane_injective h)

/-- The map `Level → ℝ × ℝ` is continuous. -/
theorem continuous_toPlane : Continuous toPlane :=
  Niemytzki.continuous_toPlane.comp continuous_subtypeVal

/-- Every point of `Level` has nonnegative second coordinate. -/
theorem snd_nonneg (p : Level) : 0 ≤ (toPlane p).2 := p.val.snd_nonneg

/-- The point `(x, 0)` on the `x`-axis of `Level`. -/
def axis (x : ℝ) : Level := ⟨Niemytzki.axisPt x, Or.inl (by simp)⟩

/-- `axis` is injective. -/
theorem axis_injective : Function.Injective axis := fun _ _ h ↦
  BernsteinNiemytzkiCorkscrew.axisPt_injective (congrArg Subtype.val h)

@[simp]
theorem toPlane_axis (x : ℝ) : toPlane (axis x) = (x, 0) :=
  Niemytzki.toPlane_axisPt x

/-- Constructor for points of `Level` lying in `BernsteinPlane.carrier` in the closed upper
half-plane. -/
def ofCarrier {q : ℝ × ℝ} (hq0 : 0 ≤ q.2) (hqB : q ∈ BernsteinPlane.carrier) : Level :=
  ⟨Niemytzki.ofPlane q, Or.inr (by rwa [Niemytzki.toPlane_ofPlane hq0])⟩

@[simp]
theorem toPlane_ofCarrier {q : ℝ × ℝ} (hq0 : 0 ≤ q.2) (hqB : q ∈ BernsteinPlane.carrier) :
    toPlane (ofCarrier hq0 hqB) = q :=
  Niemytzki.toPlane_ofPlane hq0

/-- Every subset of the `x`-axis is closed in `Level`. -/
theorem isClosed_axis_image (A : Set ℝ) : IsClosed (axis '' A) := by
  have hpre : ((↑) : Level → Niemytzki) ⁻¹' (Niemytzki.axisPt '' A) = axis '' A := by
    ext p
    constructor
    · rintro ⟨x, hxA, hpx⟩
      exact ⟨x, hxA, Subtype.ext hpx⟩
    · rintro ⟨x, hxA, rfl⟩
      exact ⟨x, hxA, rfl⟩
  rw [← hpre]
  exact (BernsteinNiemytzkiCorkscrew.isClosed_axisPt_image A).preimage continuous_subtypeVal

/-- The cardinality of `Level` is the continuum. -/
theorem cardinal_level : #Level = 𝔠 := by
  apply le_antisymm
  · calc #Level ≤ #(ℝ × ℝ) := Cardinal.mk_le_of_injective toPlane_injective
      _ = 𝔠 := by
        rw [Cardinal.mk_prod, Cardinal.mk_real, Cardinal.lift_uzero,
          Cardinal.mul_eq_self Cardinal.aleph0_le_continuum]
  · calc 𝔠 = #ℝ := Cardinal.mk_real.symm
      _ ≤ #Level := Cardinal.mk_le_of_injective axis_injective

/-- The open upper half-plane `{p : Level | 0 < (toPlane p).2}` embeds into `ℝ × ℝ` via
`toPlane`. -/
theorem isEmbedding_toPlane_upper :
    IsEmbedding (fun p : {p : Level // 0 < (toPlane p).2} ↦ toPlane p.val) := by
  let f : {p : Level // 0 < (toPlane p).2} → {q : ℝ × ℝ // 0 < q.2} :=
    fun p ↦ ⟨toPlane p.val, p.property⟩
  have hcomp : Niemytzki.ofUpper ∘ f = fun p ↦ p.val.val := by
    funext p
    exact Niemytzki.toPlane_injective (by
      change (Niemytzki.ofPlane (toPlane p.val)).toPlane = p.val.val.toPlane
      exact Niemytzki.toPlane_ofPlane p.property.le)
  have hf_emb : IsEmbedding f :=
    (Niemytzki.isOpenEmbedding_ofUpper.isEmbedding.of_comp_iff).mp (by
      rw [hcomp]
      exact IsEmbedding.subtypeVal.comp IsEmbedding.subtypeVal)
  exact (IsEmbedding.subtypeVal (p := fun q : ℝ × ℝ ↦ 0 < q.2)).comp hf_emb

/-- Every open convex subset `O ⊆ {q : ℝ × ℝ | 0 < q.2}` pulls back to a preconnected subset of
`Level`. -/
theorem isPreconnected_preimage_open_convex {O : Set (ℝ × ℝ)} (hO : IsOpen O) (hcO : Convex ℝ O)
    (hpos : ∀ q ∈ O, 0 < q.2) : IsPreconnected (toPlane ⁻¹' O : Set Level) := by
  let U : Set {p : Level // 0 < (toPlane p).2} := {p | toPlane p.val ∈ O}
  have himg_upper : (fun p : {p : Level // 0 < (toPlane p).2} ↦ toPlane p.val) '' U =
      BernsteinPlane.carrier ∩ O := by
    ext q
    constructor
    · rintro ⟨p, hpO, rfl⟩
      refine ⟨?_, hpO⟩
      rcases p.val.property with h0 | hB
      · exact absurd h0 (ne_of_gt p.property)
      · exact hB
    · rintro ⟨hqB, hqO⟩
      have hqpos : 0 < q.2 := hpos q hqO
      refine ⟨⟨ofCarrier hqpos.le hqB, by simpa using hqpos⟩, ?_, toPlane_ofCarrier hqpos.le hqB⟩
      change toPlane (ofCarrier hqpos.le hqB) ∈ O
      rwa [toPlane_ofCarrier hqpos.le hqB]
  have hU_pre : IsPreconnected U := by
    rw [← IsInducing.isPreconnected_image isEmbedding_toPlane_upper.isInducing, himg_upper]
    exact BernsteinPlane.isPreconnected_inter_open_convex hO hcO
  have hval_img : Subtype.val '' U = (toPlane ⁻¹' O : Set Level) := by
    ext p
    constructor
    · rintro ⟨q, hqO, rfl⟩
      exact hqO
    · intro hpO
      exact ⟨⟨p, hpos (toPlane p) hpO⟩, hpO, rfl⟩
  rw [← hval_img]
  exact hU_pre.image Subtype.val continuous_subtypeVal.continuousOn

/-- Every open tangent disc `Niemytzki.planeDisc x r` is convex in `ℝ × ℝ`. -/
theorem convex_planeDisc (x r : ℝ) : Convex ℝ (Niemytzki.planeDisc x r) := by
  intro p hp q hq a b ha hb hab
  have hp' : (p.1 - x) ^ 2 + (p.2 - r) ^ 2 < r ^ 2 := by
    change (p.1 - x) ^ 2 + p.2 ^ 2 < 2 * r * p.2 at hp
    nlinarith
  have hq' : (q.1 - x) ^ 2 + (q.2 - r) ^ 2 < r ^ 2 := by
    change (q.1 - x) ^ 2 + q.2 ^ 2 < 2 * r * q.2 at hq
    nlinarith
  have hcomb : a * ((p.1 - x) ^ 2 + (p.2 - r) ^ 2) + b * ((q.1 - x) ^ 2 + (q.2 - r) ^ 2) <
      r ^ 2 := by
    by_cases ha0 : a = 0
    · subst ha0
      have hb1 : b = 1 := by linarith
      subst hb1
      linarith
    · have ha_pos : 0 < a := lt_of_le_of_ne ha (Ne.symm ha0)
      have h1 : a * ((p.1 - x) ^ 2 + (p.2 - r) ^ 2) < a * r ^ 2 :=
        mul_lt_mul_of_pos_left hp' ha_pos
      have h2 : b * ((q.1 - x) ^ 2 + (q.2 - r) ^ 2) ≤ b * r ^ 2 :=
        mul_le_mul_of_nonneg_left hq'.le hb
      nlinarith
  have hsq1 : (a * p.1 + b * q.1 - x) ^ 2 ≤ a * (p.1 - x) ^ 2 + b * (q.1 - x) ^ 2 := by
    have hid : a * (p.1 - x) ^ 2 + b * (q.1 - x) ^ 2 - (a * p.1 + b * q.1 - x) ^ 2 =
        a * b * (p.1 - q.1) ^ 2 := by
      have hx : a * p.1 + b * q.1 - x = a * (p.1 - x) + b * (q.1 - x) := by
        have := congrArg (· * x) hab
        linarith
      rw [hx]
      calc a * (p.1 - x) ^ 2 + b * (q.1 - x) ^ 2 - (a * (p.1 - x) + b * (q.1 - x)) ^ 2
          = (a + b) * (a * (p.1 - x) ^ 2 + b * (q.1 - x) ^ 2) -
            (a * (p.1 - x) + b * (q.1 - x)) ^ 2 := by rw [hab, one_mul]
        _ = a * b * (p.1 - q.1) ^ 2 := by ring
    have hnn : 0 ≤ a * b * (p.1 - q.1) ^ 2 := mul_nonneg (mul_nonneg ha hb) (sq_nonneg _)
    linarith
  have hsq2 : (a * p.2 + b * q.2 - r) ^ 2 ≤ a * (p.2 - r) ^ 2 + b * (q.2 - r) ^ 2 := by
    have hid : a * (p.2 - r) ^ 2 + b * (q.2 - r) ^ 2 - (a * p.2 + b * q.2 - r) ^ 2 =
        a * b * (p.2 - q.2) ^ 2 := by
      have hr : a * p.2 + b * q.2 - r = a * (p.2 - r) + b * (q.2 - r) := by
        have := congrArg (· * r) hab
        linarith
      rw [hr]
      calc a * (p.2 - r) ^ 2 + b * (q.2 - r) ^ 2 - (a * (p.2 - r) + b * (q.2 - r)) ^ 2
          = (a + b) * (a * (p.2 - r) ^ 2 + b * (q.2 - r) ^ 2) -
            (a * (p.2 - r) + b * (q.2 - r)) ^ 2 := by rw [hab, one_mul]
        _ = a * b * (p.2 - q.2) ^ 2 := by ring
    have hnn : 0 ≤ a * b * (p.2 - q.2) ^ 2 := mul_nonneg (mul_nonneg ha hb) (sq_nonneg _)
    linarith
  change (a * p.1 + b * q.1 - x) ^ 2 + (a * p.2 + b * q.2) ^ 2 < 2 * r * (a * p.2 + b * q.2)
  nlinarith

/-- Every point on the `x`-axis lies in the closure of every tangent disc around it in `Level`. -/
theorem axis_mem_closure_disc (x : ℝ) {r : ℝ} (hr : 0 < r) :
    axis x ∈ closure (toPlane ⁻¹' Niemytzki.planeDisc x r : Set Level) := by
  rw [mem_closure_iff_nhds]
  intro U hU
  rw [nhds_subtype_eq_comap, mem_comap] at hU
  obtain ⟨V, hVnhds, hVU⟩ := hU
  obtain ⟨ρ, hρ, hρV⟩ := (Niemytzki.hasBasis_nhds_axisPt x).mem_iff.mp hVnhds
  let s : ℝ := min r ρ
  have hs : 0 < s := lt_min hr hρ
  have hne : (Niemytzki.planeDisc x s).Nonempty :=
    ⟨(x, s), by change (x - x) ^ 2 + s ^ 2 < 2 * s * s; nlinarith⟩
  obtain ⟨q, hqD, hqB⟩ :=
    BernsteinPlane.dense_carrier.inter_open_nonempty _ (Niemytzki.isOpen_planeDisc x s) hne
  have hq_pos : 0 < q.2 := by
    change (q.1 - x) ^ 2 + q.2 ^ 2 < 2 * s * q.2 at hqD
    nlinarith [sq_nonneg (q.1 - x), sq_nonneg q.2]
  refine ⟨ofCarrier hq_pos.le hqB, hVU ?_, ?_⟩
  · apply hρV
    refine Or.inr ?_
    change toPlane (ofCarrier hq_pos.le hqB) ∈ Niemytzki.planeDisc x ρ
    rw [toPlane_ofCarrier hq_pos.le hqB]
    change (q.1 - x) ^ 2 + q.2 ^ 2 < 2 * ρ * q.2
    have hle : s ≤ ρ := min_le_right _ _
    change (q.1 - x) ^ 2 + q.2 ^ 2 < 2 * s * q.2 at hqD
    nlinarith
  · change toPlane (ofCarrier hq_pos.le hqB) ∈ Niemytzki.planeDisc x r
    rw [toPlane_ofCarrier hq_pos.le hqB]
    change (q.1 - x) ^ 2 + q.2 ^ 2 < 2 * r * q.2
    have hle : s ≤ r := min_le_left _ _
    change (q.1 - x) ^ 2 + q.2 ^ 2 < 2 * s * q.2 at hqD
    nlinarith

/-- `Level` is connected: its open upper half is preconnected and dense. -/
instance connectedSpace_level : ConnectedSpace Level := by
  refine { toNonempty := ⟨axis 0⟩, toPreconnectedSpace := ⟨?_⟩ }
  let U : Set Level := toPlane ⁻¹' {q : ℝ × ℝ | 0 < q.2}
  have hU_pre : IsPreconnected U :=
    isPreconnected_preimage_open_convex (isOpen_lt continuous_const continuous_snd)
      (convex_halfSpace_gt (LinearMap.snd ℝ ℝ ℝ).isLinear 0) fun _ hq ↦ hq
  have hU_dense : univ ⊆ closure U := by
    intro p _
    rcases (snd_nonneg p).eq_or_lt with h0 | hpos
    · have hpax : p = axis (toPlane p).1 := Subtype.ext (Niemytzki.eq_axisPt h0.symm)
      rw [hpax]
      refine closure_mono (fun q hq ↦ ?_) (axis_mem_closure_disc (toPlane p).1 one_pos)
      change ((toPlane q).1 - (toPlane p).1) ^ 2 + (toPlane q).2 ^ 2 <
        2 * 1 * (toPlane q).2 at hq
      change 0 < (toPlane q).2
      nlinarith [sq_nonneg ((toPlane q).1 - (toPlane p).1), sq_nonneg (toPlane q).2]
    · exact subset_closure hpos
  exact hU_pre.subset_closure (subset_univ U) hU_dense

/-- `Level` is locally connected. -/
instance locallyConnectedSpace_level : LocallyConnectedSpace Level := by
  rw [locallyConnectedSpace_iff_connected_subsets]
  intro p U hU
  rw [nhds_subtype_eq_comap, mem_comap] at hU
  obtain ⟨V, hVnhds, hVU⟩ := hU
  rcases (snd_nonneg p).eq_or_lt with h0 | hpos
  · have hpax : p = axis (toPlane p).1 := Subtype.ext (Niemytzki.eq_axisPt h0.symm)
    rw [hpax] at hVnhds ⊢
    obtain ⟨r, hr, hrV⟩ := (Niemytzki.hasBasis_nhds_axisPt (toPlane p).1).mem_iff.mp hVnhds
    let D : Set Level := toPlane ⁻¹' Niemytzki.planeDisc (toPlane p).1 r
    let W : Set Level := insert (axis (toPlane p).1) D
    have hD_pre : IsPreconnected D :=
      isPreconnected_preimage_open_convex (Niemytzki.isOpen_planeDisc _ _)
        (convex_planeDisc _ _) fun q hq ↦ by
          change (q.1 - (toPlane p).1) ^ 2 + q.2 ^ 2 < 2 * r * q.2 at hq
          nlinarith [sq_nonneg (q.1 - (toPlane p).1), sq_nonneg q.2]
    have hW_pre : IsPreconnected W :=
      hD_pre.subset_closure (subset_insert _ _)
        (insert_subset (axis_mem_closure_disc (toPlane p).1 hr) subset_closure)
    have hW_nhds : W ∈ 𝓝 (axis (toPlane p).1) := by
      rw [nhds_subtype_eq_comap, mem_comap]
      refine ⟨insert (Niemytzki.axisPt (toPlane p).1) (Niemytzki.disc (toPlane p).1 r),
        (Niemytzki.isOpen_insert_disc _ hr).mem_nhds (mem_insert _ _), ?_⟩
      rintro q (hq | hq)
      · exact Or.inl (Subtype.ext hq)
      · exact Or.inr hq
    refine ⟨W, hW_nhds, hW_pre, fun q hq ↦ hVU ?_⟩
    rcases hq with rfl | hq
    · exact hrV (Or.inl rfl)
    · exact hrV (Or.inr hq)
  · have hVplane : Niemytzki.toPlane ⁻¹' (Niemytzki.ofPlane ⁻¹' V) ⊆ V := fun q hq ↦ by
      simpa [Niemytzki.ofPlane_toPlane] using hq
    have hnhds_plane : Niemytzki.ofPlane ⁻¹' V ∈ 𝓝 (toPlane p) :=
      (Niemytzki.continuousAt_ofPlane hpos).preimage_mem_nhds (by
        simpa [toPlane, Niemytzki.ofPlane_toPlane] using hVnhds)
    obtain ⟨r₀, hr₀, hr₀V⟩ := Metric.mem_nhds_iff.mp hnhds_plane
    let r : ℝ := min r₀ ((toPlane p).2 / 2)
    have hr : 0 < r := lt_min hr₀ (half_pos hpos)
    have hball_pos : ∀ q ∈ Metric.ball (toPlane p) r, 0 < q.2 := fun q hq ↦ by
      have hd : dist q.2 (toPlane p).2 < r :=
        (max_lt_iff.mp (by simpa [Prod.dist_eq] using hq)).2
      rw [Real.dist_eq, abs_lt] at hd
      have hle : r ≤ (toPlane p).2 / 2 := min_le_right _ _
      linarith [hd.1]
    let W : Set Level := toPlane ⁻¹' Metric.ball (toPlane p) r
    have hW_open : IsOpen W := Metric.isOpen_ball.preimage continuous_toPlane
    have hW_pre : IsPreconnected W :=
      isPreconnected_preimage_open_convex Metric.isOpen_ball (convex_ball _ _) hball_pos
    refine ⟨W, hW_open.mem_nhds (Metric.mem_ball_self hr), hW_pre, fun q hq ↦ hVU ?_⟩
    exact hVplane
      (hr₀V (Metric.mem_ball.mpr (lt_of_lt_of_le (Metric.mem_ball.mp hq) (min_le_left _ _))))

/-- `Level` is countably metacompact, covered by the closed discrete `x`-axis and the closed
metrizable half-planes `y ≥ 1 / (n + 1)`. -/
theorem countablyMetacompactSpace_level : CountablyMetacompactSpace Level := by
  let C : ℕ → Set Level
    | 0 => {p | (toPlane p).2 = 0}
    | n + 1 => {p | 1 / ((n : ℝ) + 1) ≤ (toPlane p).2}
  have hC_cl : ∀ k, IsClosed (C k) := by
    intro k
    cases k with
    | zero => exact isClosed_eq (continuous_snd.comp continuous_toPlane) continuous_const
    | succ n => exact isClosed_le continuous_const (continuous_snd.comp continuous_toPlane)
  have hC_cov : ⋃ k, C k = univ := by
    apply eq_univ_of_forall
    intro p
    rcases (snd_nonneg p).eq_or_lt with h0 | hpos
    · exact mem_iUnion.mpr ⟨0, h0.symm⟩
    · obtain ⟨n, hn⟩ := exists_nat_one_div_lt hpos
      exact mem_iUnion.mpr ⟨n + 1, hn.le⟩
  have hC_cm : ∀ k, CountablyMetacompactSpace (C k) := by
    intro k
    cases k with
    | zero =>
      have hdisc : DiscreteTopology (C 0) := by
        rw [discreteTopology_iff_isOpen_singleton]
        rintro ⟨p, hp0⟩
        have hcl : IsClosed (axis '' ({(toPlane p).1}ᶜ : Set ℝ)) := isClosed_axis_image _
        have hpre : (Subtype.val : C 0 → Level) ⁻¹' (axis '' ({(toPlane p).1}ᶜ : Set ℝ))ᶜ =
            {⟨p, hp0⟩} := by
          ext ⟨q, hq0⟩
          simp only [mem_preimage, mem_compl_iff, mem_image, mem_singleton_iff, Subtype.mk.injEq]
          constructor
          · intro hnot
            apply toPlane_injective
            apply Prod.ext
            · by_contra hne
              exact hnot ⟨(toPlane q).1, hne, Subtype.ext (Niemytzki.eq_axisPt hq0).symm⟩
            · exact hq0.trans hp0.symm
          · rintro rfl ⟨x, hne, hxeq⟩
            exact hne (congrArg (fun z : Level ↦ (toPlane z).1) hxeq)
        rw [← hpre]
        exact hcl.isOpen_compl.preimage continuous_subtypeVal
      refine ⟨fun U _ _ hU ↦ ?_⟩
      refine ⟨range (fun x : C 0 ↦ ({x} : Set (C 0))), ?_, ?_, ?_, ?_⟩
      · rintro _ ⟨x, rfl⟩; exact isOpen_discrete _
      · exact eq_univ_of_forall fun x ↦ mem_sUnion.mpr ⟨{x}, ⟨x, rfl⟩, rfl⟩
      · intro x
        refine Set.Finite.of_finite_image (f := Subtype.val) ?_ Subtype.val_injective.injOn
        refine (Set.finite_singleton ({x} : Set (C 0))).subset ?_
        rintro _ ⟨⟨_, ⟨y, rfl⟩⟩, hxy, rfl⟩
        rw [mem_singleton_iff.mp hxy]
        rfl
      · rintro _ ⟨x, rfl⟩
        obtain ⟨u, huU, hxu⟩ := mem_sUnion.mp (hU ▸ mem_univ x)
        exact ⟨u, huU, singleton_subset_iff.mpr hxu⟩
    | succ n =>
      let f : C (n + 1) → {p : Level // 0 < (toPlane p).2} :=
        fun p ↦ ⟨p.val, lt_of_lt_of_le (by positivity) p.property⟩
      have hf : IsEmbedding f :=
        (IsEmbedding.subtypeVal.of_comp_iff (f := f)).mp IsEmbedding.subtypeVal
      have hf_emb : IsEmbedding (fun p : C (n + 1) ↦ toPlane p.val) :=
        isEmbedding_toPlane_upper.comp hf
      let _ : MetricSpace (C (n + 1)) := hf_emb.comapMetricSpace (fun p : C (n + 1) ↦ toPlane p.val)
      infer_instance
  exact countablyMetacompactSpace_of_countable_closed_cover C hC_cl hC_cov hC_cm

/-- The open upper half of `Level` is totally path disconnected, embedding continuously into
`BernsteinPlane.carrier`. -/
theorem totallyPathDisconnectedSpace_upper :
    TotallyPathDisconnectedSpace {p : Level // 0 < (toPlane p).2} := by
  let f : {p : Level // 0 < (toPlane p).2} → BernsteinPlane.carrier :=
    fun p ↦ ⟨toPlane p.val, p.val.property.resolve_left (ne_of_gt p.property)⟩
  have hf_cont : Continuous f :=
    (continuous_toPlane.comp continuous_subtypeVal).subtype_mk _
  have hf_inj : Function.Injective f := fun _ _ h ↦
    Subtype.ext (toPlane_injective (congrArg (fun z : BernsteinPlane.carrier ↦ z.val) h))
  refine ⟨fun x y ⟨γ⟩ ↦ hf_inj ?_⟩
  exact BernsteinPlane.totally_path_disconnected.eq_of_joined _ _ ⟨γ.map hf_cont⟩

/-! ### Baire propagation on `Level` -/

/-- If a continuous real function on `Level` is bounded above by `a` on a Euclidean-dense subset of
the `x`-axis, then the set of axis points where it stays at most `a` contains a countable
intersection of dense open subsets of `ℝ`. -/
theorem exists_dense_open_iInter_le (g : C(Level, ℝ)) (a : ℝ) {S : Set ℝ} (hS : Dense S)
    (hSa : ∀ x ∈ S, g (axis x) ≤ a) :
    ∃ U : ℕ → Set ℝ, (∀ k, IsOpen (U k) ∧ Dense (U k)) ∧
      (⋂ k, U k) ⊆ {x : ℝ | g (axis x) ≤ a} := by
  let E (m k : ℕ) : Set ℝ :=
    {x : ℝ | ∀ p : Level, p.val ∈ Niemytzki.disc x (1 / ((k : ℝ) + 1)) →
      a + 1 / ((m : ℝ) + 1) < g p}
  have hcover : ∀ x : ℝ, a < g (axis x) → ∃ m k, x ∈ E m k := by
    intro x hx
    obtain ⟨m, hm⟩ := exists_nat_one_div_lt (sub_pos.mpr hx)
    have hga : a + 1 / ((m : ℝ) + 1) < g (axis x) := by linarith
    have hnhds : g ⁻¹' Ioi (a + 1 / ((m : ℝ) + 1)) ∈ 𝓝 (axis x) :=
      (isOpen_Ioi.preimage g.continuous).mem_nhds hga
    rw [nhds_subtype_eq_comap, mem_comap] at hnhds
    obtain ⟨V, hVnhds, hVsub⟩ := hnhds
    obtain ⟨r, hr, hrsub⟩ := (Niemytzki.hasBasis_nhds_axisPt x).mem_iff.mp hVnhds
    obtain ⟨k, hk⟩ := exists_nat_one_div_lt hr
    exact ⟨m, k, fun p hp ↦ hVsub (hrsub (Or.inr (Niemytzki.disc_mono hk.le hp)))⟩
  have hdense (m k : ℕ) : Dense (closure (E m k))ᶜ := by
    rw [← interior_eq_empty_iff_dense_compl]
    apply eq_empty_of_forall_notMem
    intro x₀ hx₀
    obtain ⟨ε, hε, hball⟩ := Metric.isOpen_iff.mp isOpen_interior x₀ hx₀
    let u := x₀ - ε
    let v := x₀ + ε
    have huv_sub : Ioo u v ⊆ closure (E m k) := by
      intro x hx
      refine interior_subset (hball ?_)
      rw [Metric.mem_ball, Real.dist_eq, abs_lt]
      exact ⟨by linarith [hx.1, show u = x₀ - ε from rfl],
        by linarith [hx.2, show v = x₀ + ε from rfl]⟩
    let u' := (2 * u + v) / 3
    let v' := (u + 2 * v) / 3
    have hu_lt : u < u' := by dsimp only [u', u, v]; linarith
    have hv_lt : v' < v := by dsimp only [v', u, v]; linarith
    have hu'v' : u' < v' := by dsimp only [u', v', u, v]; linarith
    let r : ℝ := 1 / ((k : ℝ) + 1)
    have hr : 0 < r := by dsimp only [r]; positivity
    have hstrip : ∀ p : Level, (toPlane p).1 ∈ Ioo u' v' →
        0 < (toPlane p).2 → (toPlane p).2 < r → a + 1 / ((m : ℝ) + 1) < g p := by
      intro p hpx hpy0 hpyr
      have hpx_uv : (toPlane p).1 ∈ Ioo u v := ⟨hu_lt.trans hpx.1, hpx.2.trans hv_lt⟩
      let δ := min (min ((toPlane p).1 - u) (v - (toPlane p).1)) (min 1 (r * (toPlane p).2 / 2))
      have hδ : 0 < δ := lt_min (lt_min (sub_pos.mpr hpx_uv.1) (sub_pos.mpr hpx_uv.2))
        (lt_min zero_lt_one (by positivity))
      obtain ⟨x, hxE, hxd⟩ := Metric.mem_closure_iff.mp (huv_sub hpx_uv) δ hδ
      rw [Real.dist_eq] at hxd
      have habs1 : |(toPlane p).1 - x| ≤ 1 :=
        hxd.le.trans ((min_le_right _ _).trans (min_le_left _ _))
      have habs2 : |(toPlane p).1 - x| < r * (toPlane p).2 / 2 :=
        hxd.trans_le ((min_le_right _ _).trans (min_le_right _ _))
      have hsq : ((toPlane p).1 - x) ^ 2 < r * (toPlane p).2 := by
        rw [← sq_abs]
        have hnn : 0 ≤ |(toPlane p).1 - x| := abs_nonneg _
        nlinarith [mul_le_mul_of_nonneg_left habs1 hnn]
      have hdisc : p.val ∈ Niemytzki.disc x r := by
        change ((toPlane p).1 - x) ^ 2 + (toPlane p).2 ^ 2 < 2 * r * (toPlane p).2
        nlinarith
      exact hxE p hdisc
    obtain ⟨s, hsI, hsS⟩ := hS.inter_open_nonempty (Ioo u' v') isOpen_Ioo
      ⟨(u' + v') / 2, by linarith, by linarith⟩
    have hgs : g (axis s) < a + 1 / ((m : ℝ) + 1) := by
      have : (0 : ℝ) < 1 / ((m : ℝ) + 1) := by positivity
      linarith [hSa s hsS]
    have hnhds : g ⁻¹' Iio (a + 1 / ((m : ℝ) + 1)) ∈ 𝓝 (axis s) :=
      (isOpen_Iio.preimage g.continuous).mem_nhds hgs
    rw [nhds_subtype_eq_comap, mem_comap] at hnhds
    obtain ⟨V, hVnhds, hVsub⟩ := hnhds
    obtain ⟨ρ, hρ, hρsub⟩ := (Niemytzki.hasBasis_nhds_axisPt s).mem_iff.mp hVnhds
    let t := min (r / 2) ρ
    have ht0 : 0 < t := lt_min (half_pos hr) hρ
    have htr : t < r := (min_le_left _ _).trans_lt (half_lt_self hr)
    have ht2ρ : t < 2 * ρ := (min_le_right _ _).trans_lt (by linarith)
    let W : Set (ℝ × ℝ) := (Ioo u' v' ×ˢ Ioo 0 r) ∩ Niemytzki.planeDisc s ρ
    have hW_open : IsOpen W :=
      (isOpen_Ioo.prod isOpen_Ioo).inter (Niemytzki.isOpen_planeDisc s ρ)
    have hW_ne : W.Nonempty := ⟨(s, t), ⟨hsI, ht0, htr⟩, by
      change (s - s) ^ 2 + t ^ 2 < 2 * ρ * t; nlinarith⟩
    obtain ⟨q, ⟨⟨hqx, hqy0, hqyr⟩, hqdisc⟩, hqB⟩ :=
      BernsteinPlane.dense_carrier.inter_open_nonempty W hW_open hW_ne
    let p : Level := ofCarrier hqy0.le hqB
    have hgt : a + 1 / ((m : ℝ) + 1) < g p := by
      apply hstrip p
      · simpa [p] using hqx
      · simpa [p] using hqy0
      · simpa [p] using hqyr
    have hlt : g p < a + 1 / ((m : ℝ) + 1) := by
      apply hVsub
      apply hρsub
      refine Or.inr ?_
      change toPlane p ∈ Niemytzki.planeDisc s ρ
      simpa [p] using hqdisc
    linarith
  refine ⟨fun n ↦ (closure (E (Nat.unpair n).1 (Nat.unpair n).2))ᶜ,
    fun n ↦ ⟨isClosed_closure.isOpen_compl, hdense _ _⟩, fun x hx ↦ ?_⟩
  by_contra hlt
  have hgt : a < g (axis x) := not_le.mp hlt
  obtain ⟨m, k, hmk⟩ := hcover x hgt
  have hmem := mem_iInter.mp hx (Nat.pair m k)
  rw [Nat.unpair_pair] at hmem
  exact hmem (subset_closure hmk)

/-! ### The double Jones corkscrew over `Level` -/

/-- The alternating gluing data on `Level`, gluing along the Bernstein partition of the `x`-axis. -/
def gluing : DoubleJones.Data Level where
  H := axis '' bernstein
  K := axis '' bernsteinᶜ
  closedH := isClosed_axis_image bernstein
  closedK := isClosed_axis_image bernsteinᶜ
  disjoint := disjoint_left.mpr fun _ ⟨_, hx, hpx⟩ ⟨_, hy, hpy⟩ ↦
    hy (axis_injective (hpy.trans hpx.symm) ▸ hx)

private theorem gluing_H_nonempty : gluing.H.Nonempty := bernstein_nonempty.image _

private theorem gluing_K_nonempty : gluing.K.Nonempty := compl_bernstein_nonempty.image _

/-- The Bernstein totally path-disconnected corkscrew. -/
abbrev Space := DoubleJones.Space gluing

instance : Nontrivial Space := ⟨⟨.neg, .pos, by intro h; cases h⟩⟩

/-- Points of `Level` with positive second coordinate do not lie in either gluing locus. -/
theorem slot_of_pos_snd (n : ℤ) {p : Level} (hp : 0 < (toPlane p).2) :
    gluing.slot n p = n := by
  have hH : p ∉ gluing.H := by
    rintro ⟨x, -, rfl⟩
    simp at hp
  have hK : p ∉ gluing.K := by
    rintro ⟨x, -, rfl⟩
    simp at hp
  simp [DoubleJones.Data.slot, hH, hK]

/-! ### Ideal end coincidence -/

private theorem ideal_values_le (f : C(Space, ℝ)) : f .pos ≤ f .neg := by
  by_contra hlt
  have hgt : f .neg < f .pos := not_le.mp hlt
  let c : ℝ := (f .neg + f .pos) / 2
  have hneg : f .neg < c := by dsimp only [c]; linarith
  have hpos : c < f .pos := by dsimp only [c]; linarith
  obtain ⟨N₁, hN₁⟩ := (gluing.isOpen_iff.mp (isOpen_Iio.preimage f.continuous)).2.1 hneg
  obtain ⟨N₂, hN₂⟩ := (gluing.isOpen_iff.mp (isOpen_Ioi.preimage f.continuous)).2.2 hpos
  have hind : ∀ k : ℕ, ∃ U : ℕ → Set ℝ, (∀ j, IsOpen (U j) ∧ Dense (U j)) ∧
      (⋂ j, U j) ⊆ {x : ℝ | f (gluing.chart (N₁ + k) (axis x)) ≤ c} := by
    intro k
    induction k with
    | zero =>
      refine ⟨fun _ ↦ univ, fun _ ↦ ⟨isOpen_univ, dense_univ⟩, fun x _ ↦ ?_⟩
      simpa using (hN₁ N₁ le_rfl (axis x)).le
    | succ k ih =>
      obtain ⟨U, hU, hUsub⟩ := ih
      let g : C(Level, ℝ) :=
        ⟨fun p ↦ f (gluing.chart (N₁ + ((k + 1 : ℕ) : ℤ)) p),
          f.continuous.comp (gluing.continuous_chart _)⟩
      have hsucc : N₁ + ((k + 1 : ℕ) : ℤ) = (N₁ + k) + 1 := by omega
      by_cases hp : (N₁ + (k : ℤ)) % 2 = 0
      · refine exists_dense_open_iInter_le g c (dense_inter_bernstein hU) fun x ⟨hxU, hxB⟩ ↦ ?_
        change f (gluing.chart (N₁ + ((k + 1 : ℕ) : ℤ)) (axis x)) ≤ c
        rw [hsucc, ← gluing.chart_add_one_of_even hp ⟨x, hxB, rfl⟩]
        exact hUsub hxU
      · refine exists_dense_open_iInter_le g c (dense_inter_compl_bernstein hU)
          fun x ⟨hxU, hxB⟩ ↦ ?_
        change f (gluing.chart (N₁ + ((k + 1 : ℕ) : ℤ)) (axis x)) ≤ c
        rw [hsucc, ← gluing.chart_add_one_of_odd hp ⟨x, hxB, rfl⟩]
        exact hUsub hxU
  let k : ℕ := Int.toNat (N₂ - N₁)
  have hk : N₂ ≤ N₁ + k := by omega
  obtain ⟨U, hU, hUsub⟩ := hind k
  obtain ⟨x, hxU, -⟩ := (dense_inter_bernstein hU).nonempty
  have hle : f (gluing.chart (N₁ + k) (axis x)) ≤ c := hUsub hxU
  have hgt2 : c < f (gluing.chart (N₁ + k) (axis x)) := hN₂ _ hk _
  linarith

/-- Every continuous real-valued function on `Space` takes the same value at both ideal ends. -/
theorem ideal_values_eq (f : C(Space, ℝ)) : f .neg = f .pos := by
  have h1 := ideal_values_le f
  have h2 := ideal_values_le ⟨fun x ↦ -f x, f.continuous.neg⟩
  change -f .pos ≤ -f .neg at h2
  linarith

/-! ### Topological properties of `Space` -/

/-- `Space` is regular. -/
theorem regularSpace : RegularSpace Space := inferInstance

/-- `Space` is Hausdorff. -/
theorem t2Space : T2Space Space := inferInstance

/-- `Space` is connected. -/
theorem connectedSpace : ConnectedSpace Space :=
  gluing.connectedSpace gluing_H_nonempty gluing_K_nonempty

/-- `Space` is locally connected. -/
theorem locallyConnectedSpace : LocallyConnectedSpace Space :=
  gluing.locallyConnectedSpace gluing_H_nonempty gluing_K_nonempty

/-- `Space` is countably metacompact. -/
theorem countablyMetacompactSpace : CountablyMetacompactSpace Space := by
  let _ : CountablyMetacompactSpace Level := countablyMetacompactSpace_level
  exact gluing.countablyMetacompactSpace

/-- `Space` is totally path disconnected. -/
theorem totallyPathDisconnectedSpace : TotallyPathDisconnectedSpace Space := by
  let posLevel : Set Level := {p | 0 < (toPlane p).2}
  have hposLevel_open : IsOpen posLevel :=
    isOpen_lt continuous_const (continuous_snd.comp continuous_toPlane)
  have hposLevel_disjH : Disjoint posLevel gluing.H := by
    refine disjoint_left.mpr ?_
    rintro p hp ⟨x, -, rfl⟩
    simp [posLevel] at hp
  have hposLevel_disjK : Disjoint posLevel gluing.K := by
    refine disjoint_left.mpr ?_
    rintro p hp ⟨x, -, rfl⟩
    simp [posLevel] at hp
  let posSlice (n : ℤ) : Set Space := gluing.chart n '' posLevel
  have hposSlice_open (n : ℤ) : IsOpen (posSlice n) :=
    gluing.isOpen_chart_image hposLevel_open hposLevel_disjH hposLevel_disjK n
  let PosUnion : Set Space := ⋃ n : ℤ, posSlice n
  refine ⟨fun x y ⟨γ⟩ ↦ ?_⟩
  by_cases hpos : ∃ t₀ : unitInterval, γ t₀ ∈ PosUnion
  · obtain ⟨t₀, ht₀⟩ := hpos
    obtain ⟨n, ht₀n⟩ := mem_iUnion.mp ht₀
    let S : Set unitInterval := {t | γ t = γ t₀}
    have hS_cl : IsClosed S := isClosed_singleton.preimage γ.continuous
    have hS_op : IsOpen S := by
      rw [Metric.isOpen_iff]
      intro t ht
      have htn : γ t ∈ posSlice n := ht ▸ ht₀n
      obtain ⟨ε, hε, hball⟩ :=
        Metric.isOpen_iff.mp ((hposSlice_open n).preimage γ.continuous) t htn
      refine ⟨ε, hε, fun s hs ↦ ?_⟩
      let seg (u : unitInterval) : unitInterval :=
        ⟨(1 - (u : ℝ)) * (t : ℝ) + (u : ℝ) * (s : ℝ),
          add_nonneg
            (mul_nonneg (sub_nonneg.mpr (unitInterval.le_one u)) (unitInterval.nonneg t))
            (mul_nonneg (unitInterval.nonneg u) (unitInterval.nonneg s)),
          by nlinarith [unitInterval.nonneg u, unitInterval.le_one u,
            unitInterval.le_one t, unitInterval.le_one s]⟩
      have hseg_in (u : unitInterval) : seg u ∈ Metric.ball t ε := by
        change dist (seg u : ℝ) (t : ℝ) < ε
        have hs' : dist (s : ℝ) (t : ℝ) < ε := hs
        rw [Real.dist_eq] at hs' ⊢
        have hdiff : (seg u : ℝ) - (t : ℝ) = (u : ℝ) * ((s : ℝ) - (t : ℝ)) := by
          dsimp [seg]; ring
        rw [hdiff, abs_mul, abs_of_nonneg (unitInterval.nonneg u)]
        nlinarith [unitInterval.le_one u, abs_nonneg ((s : ℝ) - (t : ℝ))]
      have hseg_cont : Continuous seg :=
        (((continuous_const.sub continuous_subtypeVal).mul continuous_const).add
          (continuous_subtypeVal.mul continuous_const)).subtype_mk _
      have hchart_emb : IsEmbedding (gluing.chart n ∘ Subtype.val :
          {p : Level // 0 < (toPlane p).2} → Space) :=
        (gluing.closedEmbedding_chart n).isEmbedding.comp IsEmbedding.subtypeVal
      have hrange_eq : range (gluing.chart n ∘ Subtype.val :
          {p : Level // 0 < (toPlane p).2} → Space) = posSlice n := by
        ext z
        simp [posSlice, posLevel]
      have hTPD_slice : TotallyPathDisconnectedSpace (posSlice n) := by
        let e : {p : Level // 0 < (toPlane p).2} ≃ₜ posSlice n :=
          hchart_emb.toHomeomorph.trans (Homeomorph.setCongr hrange_eq)
        refine ⟨fun a b ⟨δ⟩ ↦ ?_⟩
        exact e.symm.injective (totallyPathDisconnectedSpace_upper.eq_of_joined _ _
          ⟨δ.map e.symm.continuous⟩)
      let δ : Path (⟨γ t, htn⟩ : posSlice n) ⟨γ s, hball hs⟩ :=
        { toFun := fun u ↦ ⟨γ (seg u), hball (hseg_in u)⟩
          continuous_toFun := (γ.continuous.comp hseg_cont).subtype_mk _
          source' := Subtype.ext (by
            change γ (seg 0) = γ t
            have h0 : seg 0 = t := Subtype.ext (by simp [seg])
            rw [h0])
          target' := Subtype.ext (by
            change γ (seg 1) = γ s
            have h1 : seg 1 = s := Subtype.ext (by simp [seg])
            rw [h1]) }
      have heq := congrArg Subtype.val (hTPD_slice.eq_of_joined _ _ ⟨δ⟩)
      exact heq.symm.trans ht
    have huniv : S = univ := IsClopen.eq_univ ⟨hS_cl, hS_op⟩ ⟨t₀, rfl⟩
    have h0 : γ 0 = γ t₀ := show (0 : unitInterval) ∈ S by rw [huniv]; trivial
    have h1 : γ 1 = γ t₀ := show (1 : unitInterval) ∈ S by rw [huniv]; trivial
    rw [γ.source] at h0
    rw [γ.target] at h1
    exact h0.trans h1.symm
  · push Not at hpos
    by_cases hord : ∃ t₀ : unitInterval, γ t₀ ≠ .neg ∧ γ t₀ ≠ .pos
    · obtain ⟨t₀, ht₀_neg, ht₀_pos⟩ := hord
      obtain ⟨k, p, hγt₀⟩ : ∃ k p, γ t₀ = .point k p := by
        cases h : γ t₀ with
        | neg => exact (ht₀_neg h).elim
        | pos => exact (ht₀_pos h).elim
        | point k p => exact ⟨k, p, rfl⟩
      let V : Set Space := insert (.point k p) PosUnion
      have hV_open : IsOpen V := by
        apply gluing.isOpen_iff.mpr
        refine ⟨fun n ↦ ?_, fun h ↦ ?_, fun h ↦ ?_⟩
        · have hpre : gluing.chart n ⁻¹' V =
              (if gluing.slot n p = k then {p} else ∅) ∪ posLevel := by
            ext q
            constructor
            · rintro (heq | hmem)
              · left
                obtain ⟨hs, hqp⟩ := DoubleJones.Space.point.inj heq
                rw [hqp] at hs ⊢
                simp [hs]
              · right
                obtain ⟨m, r, hr, hrq⟩ := mem_iUnion.mp hmem
                obtain ⟨-, hrq'⟩ := DoubleJones.Space.point.inj hrq
                exact hrq' ▸ hr
            · rintro (hq | hq)
              · left
                split_ifs at hq with hslot
                · rw [mem_singleton_iff.mp hq]
                  change DoubleJones.Space.point (gluing.slot n p) p = .point k p
                  rw [hslot]
                · exact hq.elim
              · exact Or.inr (mem_iUnion.mpr ⟨n, q, hq, rfl⟩)
          rw [hpre]
          split_ifs with hslot
          · have hcompl : ({p} ∪ posLevel : Set Level)ᶜ =
                axis '' {x : ℝ | axis x ≠ p} := by
              ext q
              simp only [mem_compl_iff, mem_union, mem_singleton_iff, mem_image, mem_ofPred_eq,
                posLevel, not_or, not_lt]
              constructor
              · rintro ⟨hqne, hqle⟩
                have hq0 : (toPlane q).2 = 0 := le_antisymm hqle (snd_nonneg q)
                have hqax : axis (toPlane q).1 = q := Subtype.ext (Niemytzki.eq_axisPt hq0).symm
                exact ⟨(toPlane q).1, hqax.symm ▸ hqne, hqax⟩
              · rintro ⟨x, hne, rfl⟩
                exact ⟨hne, by simp⟩
            rw [← isClosed_compl_iff, hcompl]
            exact isClosed_axis_image _
          · rw [empty_union]
            exact hposLevel_open
        · rcases h with h | h
          · cases h
          · obtain ⟨m, q, -, hq⟩ := mem_iUnion.mp h
            cases hq
        · rcases h with h | h
          · cases h
          · obtain ⟨m, q, -, hq⟩ := mem_iUnion.mp h
            cases hq
      have hpre_V : γ ⁻¹' V = {t : unitInterval | γ t = γ t₀} := by
        ext t
        simp only [mem_preimage, mem_ofPred_eq, V, mem_insert_iff, hγt₀]
        exact ⟨fun h ↦ h.resolve_right (hpos t), fun h ↦ Or.inl h⟩
      let S : Set unitInterval := {t | γ t = γ t₀}
      have hS_clopen : IsClopen S :=
        ⟨isClosed_singleton.preimage γ.continuous, by
          change IsOpen {t : unitInterval | γ t = γ t₀}
          rw [← hpre_V]
          exact hV_open.preimage γ.continuous⟩
      have huniv : S = univ := hS_clopen.eq_univ ⟨t₀, rfl⟩
      have h0 : γ 0 = γ t₀ := show (0 : unitInterval) ∈ S by rw [huniv]; trivial
      have h1 : γ 1 = γ t₀ := show (1 : unitInterval) ∈ S by rw [huniv]; trivial
      rw [γ.source] at h0
      rw [γ.target] at h1
      exact h0.trans h1.symm
    · push Not at hord
      have hall : ∀ t : unitInterval, γ t = .neg ∨ γ t = .pos := fun t ↦ by
        by_cases hneg : γ t = .neg
        · exact Or.inl hneg
        · exact Or.inr (hord t hneg)
      let S : Set unitInterval := {t | γ t = .neg}
      have hcompl : Sᶜ = {t : unitInterval | γ t = .pos} := by
        ext t
        constructor
        · intro h
          exact (hall t).resolve_left h
        · intro h hneg
          have h1 : γ t = .pos := h
          have h2 : γ t = .neg := hneg
          rw [h2] at h1
          cases h1
      have hclopen : IsClopen S :=
        ⟨isClosed_singleton.preimage γ.continuous, by
          rw [← isClosed_compl_iff, hcompl]
          exact isClosed_singleton.preimage γ.continuous⟩
      rcases isClopen_iff.mp hclopen with hemp | huniv
      · have h0 : γ 0 = .pos := (hall 0).resolve_left (fun h ↦ by
          have : (0 : unitInterval) ∈ (∅ : Set unitInterval) := hemp ▸ h
          exact this)
        have h1 : γ 1 = .pos := (hall 1).resolve_left (fun h ↦ by
          have : (1 : unitInterval) ∈ (∅ : Set unitInterval) := hemp ▸ h
          exact this)
        rw [γ.source] at h0
        rw [γ.target] at h1
        exact h0.trans h1.symm
      · have h0 : γ 0 = .neg := show (0 : unitInterval) ∈ S by rw [huniv]; trivial
        have h1 : γ 1 = .neg := show (1 : unitInterval) ∈ S by rw [huniv]; trivial
        rw [γ.source] at h0
        rw [γ.target] at h1
        exact h0.trans h1.symm

end TopologyByExample.BernsteinTPDCorkscrew

end

end _Consolidated_002

-- Source: TopologyByExample.Spaces.KnasterNyikosBouquet
section _Consolidated_003

/-!
# The Knaster–Kuratowski bouquet over Nyikos's diamond Dowker space

Under the diamond principle, applying `KnasterDowkerBouquet` to Nyikos's diamond Dowker space
yields a Hausdorff, completely normal space with a dispersion point that is neither perfectly
normal, countably metacompact, strongly connected, nor locally connected.

This file was written by Gemini (Google's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public noncomputable section

namespace TopologyByExample

open OrdinalCombinatorics

/-- The Knaster–Kuratowski bouquet over Nyikos's diamond Dowker space. -/
abbrev KnasterNyikosBouquet (hdiam : Diamond) : Type :=
  KnasterDowkerBouquet (NyikosDowker.Space hdiam)

namespace KnasterNyikosBouquet

/-- `KnasterNyikosBouquet hdiam` is nonempty. -/
theorem nonempty (hdiam : Diamond) : Nonempty (KnasterNyikosBouquet hdiam) := inferInstance

/-- `KnasterNyikosBouquet hdiam` is nontrivial. -/
theorem nontrivial (hdiam : Diamond) : Nontrivial (KnasterNyikosBouquet hdiam) := inferInstance

/-- `KnasterNyikosBouquet hdiam` is Hausdorff. -/
theorem t2Space (hdiam : Diamond) : T2Space (KnasterNyikosBouquet hdiam) := inferInstance

/-- `KnasterNyikosBouquet hdiam` is completely normal. -/
theorem completelyNormalSpace (hdiam : Diamond) :
    CompletelyNormalSpace (KnasterNyikosBouquet hdiam) := inferInstance

/-- `KnasterNyikosBouquet hdiam` is not countably metacompact. -/
theorem not_countablyMetacompactSpace (hdiam : Diamond) :
    ¬CountablyMetacompactSpace (KnasterNyikosBouquet hdiam) :=
  KnasterDowkerBouquet.not_countablyMetacompactSpace_of_not
    (NyikosDowker.physical_not_countablyMetacompactSpace _ _)

/-- `KnasterNyikosBouquet hdiam` is not perfectly normal. -/
theorem not_perfectlyNormalSpace (hdiam : Diamond) :
    ¬PerfectlyNormalSpace (KnasterNyikosBouquet hdiam) := by
  refine KnasterDowkerBouquet.not_perfectlyNormalSpace_of_not fun h ↦ ?_
  let := h
  exact NyikosDowker.physical_not_countablyParacompactSpace
    (NyikosDowker.diamondEnumeration hdiam) (NyikosDowker.diamondLadders hdiam) inferInstance

/-- `KnasterNyikosBouquet hdiam` has a dispersion point. -/
theorem hasDispersionPoint (hdiam : Diamond) :
    HasDispersionPoint (KnasterNyikosBouquet hdiam) := inferInstance

/-- `KnasterNyikosBouquet hdiam` is not strongly connected. -/
theorem not_stronglyConnectedSpace (hdiam : Diamond) :
    ¬StronglyConnectedSpace (KnasterNyikosBouquet hdiam) :=
  KnasterDowkerBouquet.not_stronglyConnectedSpace

/-- `KnasterNyikosBouquet hdiam` is not locally connected. -/
theorem not_locallyConnectedSpace (hdiam : Diamond) :
    ¬LocallyConnectedSpace (KnasterNyikosBouquet hdiam) :=
  KnasterDowkerBouquet.not_locallyConnectedSpace

end KnasterNyikosBouquet

end TopologyByExample

end

end _Consolidated_003

-- Source: TopologyByExample.Spaces.KnasterRudinBouquet
section _Consolidated_004

/-!
# The Knaster–Kuratowski bouquet over Rudin's Dowker space

Applying `KnasterDowkerBouquet` to Rudin's Dowker space yields a ZFC example of a Hausdorff,
normal space with a dispersion point that is neither completely normal, countably metacompact,
strongly connected, nor locally connected.

This file was written by Gemini (Google's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public noncomputable section

namespace TopologyByExample

/-- The Knaster–Kuratowski bouquet over Rudin's Dowker space. -/
abbrev KnasterRudinBouquet : Type := KnasterDowkerBouquet RudinDowker.Space

namespace KnasterRudinBouquet

/-- `KnasterRudinBouquet` is nonempty. -/
theorem nonempty : Nonempty KnasterRudinBouquet := inferInstance

/-- `KnasterRudinBouquet` is nontrivial. -/
theorem nontrivial : Nontrivial KnasterRudinBouquet := inferInstance

/-- `KnasterRudinBouquet` is Hausdorff. -/
theorem t2Space : T2Space KnasterRudinBouquet := inferInstance

/-- `KnasterRudinBouquet` is normal. -/
theorem normalSpace : NormalSpace KnasterRudinBouquet := inferInstance

/-- `KnasterRudinBouquet` is not completely normal. -/
theorem not_completelyNormalSpace : ¬CompletelyNormalSpace KnasterRudinBouquet :=
  KnasterDowkerBouquet.not_completelyNormalSpace_of_not RudinDowker.not_completelyNormalSpace

/-- `KnasterRudinBouquet` is not countably metacompact. -/
theorem not_countablyMetacompactSpace : ¬CountablyMetacompactSpace KnasterRudinBouquet := by
  refine KnasterDowkerBouquet.not_countablyMetacompactSpace_of_not fun h ↦ ?_
  let := h
  exact RudinDowker.not_countablyParacompactSpace
    countablyParacompactSpace_of_normal_countablyMetacompact

/-- `KnasterRudinBouquet` has a dispersion point. -/
theorem hasDispersionPoint : HasDispersionPoint KnasterRudinBouquet := by
  have : TotallySeparatedSpace RudinDowker.Space := PSpace.totallySeparatedSpace
  exact inferInstance

/-- `KnasterRudinBouquet` is not strongly connected. -/
theorem not_stronglyConnectedSpace : ¬StronglyConnectedSpace KnasterRudinBouquet :=
  KnasterDowkerBouquet.not_stronglyConnectedSpace

/-- `KnasterRudinBouquet` is not locally connected. -/
theorem not_locallyConnectedSpace : ¬LocallyConnectedSpace KnasterRudinBouquet :=
  KnasterDowkerBouquet.not_locallyConnectedSpace

end KnasterRudinBouquet

end TopologyByExample

end

end _Consolidated_004

-- Source: TopologyByExample.Spaces.LuzinLevels
section _Consolidated_005

/-!
# A Dowker space with a continuous injection into the line

The Luzin levels and separation argument are inspired by Juhász, Kunen
and Rudin. Here diamond chooses two convergent sequences at each point,
forcing simultaneous closure whenever two levels have the same region of
condensation. Initial segments are clopen.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public noncomputable section

open Set Function Filter Topology TopologicalSpace Order
open scoped Cardinal

namespace TopologyByExample.LuzinLevels

open OrdinalCombinatorics

/-- Countable ordinal ranks. -/
abbrev Stage := OrdinalCombinatorics.OmegaOne

/-- The least countable ordinal is the initial stage. -/
local instance : OrderBot Stage := WellFoundedLT.toOrderBot Stage

variable (h : Diamond)

/-- Points at countable ordinal ranks and finite heights. -/
structure Space (_h : Diamond) where
  /-- The ordinal rank. -/
  rank : OrdinalCombinatorics.OmegaOne
  /-- The finite height. -/
  ht : ℕ
  /-- Number in a dense set of labels. -/
  num : ℕ

instance : Nontrivial (Space h) := ⟨⟨⊥,0,0⟩, ⟨⊥,1,0⟩, by simp⟩

/-- A countable basis without empty members exists. -/
theorem basis_exists :
    ∃ B : ℕ → Set ℝ, (∀ i, IsOpen (B i)) ∧ (∀ i, (B i).Nonempty) ∧
      ∀ (x : ℝ) U, IsOpen U → x ∈ U → ∃ i, x ∈ B i ∧ B i ⊆ U := by
  obtain ⟨B, hc, _, hb⟩ := exists_countable_basis ℝ
  let T := {s ∈ B | s.Nonempty}
  obtain ⟨V, hv, hx, _⟩ := hb.exists_subset_of_mem_open (mem_univ (0 : ℝ)) isOpen_univ
  obtain ⟨f, hf⟩ := (hc.mono (show T ⊆ B from sep_subset _ _)).exists_eq_range
    ⟨V, hv, 0, hx⟩
  have hm (n : ℕ) : f n ∈ T := hf.symm ▸ mem_range_self n
  refine ⟨f, fun i ↦ hb.isOpen (hm i).1, fun i ↦ (hm i).2, fun x U ho hu ↦ ?_⟩
  obtain ⟨s, hs, hx, hsub⟩ := hb.exists_subset_of_mem_open hu ho
  obtain ⟨i,rfl⟩ : s ∈ range f := hf ▸ (show s ∈ T from ⟨hs, x, hx⟩)
  exact ⟨i,hx,hsub⟩

/-- A countable basis of nonempty open subsets of the line. -/
def B := basis_exists.choose

private theorem card : Cardinal.mk (Space h) = Cardinal.aleph 1 := by
  let e : Space h ≃ Stage × ℕ × ℕ :=
    ⟨fun x ↦ (x.rank,x.ht,x.num), fun y ↦ ⟨y.1,y.2.1,y.2.2⟩, fun _ ↦ rfl, fun _ ↦ rfl⟩
  rw [Cardinal.mk_congr e, Cardinal.mk_prod, Cardinal.mk_eq_aleph0 (ℕ × ℕ),
    Cardinal.lift_id, Cardinal.lift_id, RudinDowker.cardinal_index]
  simp

/-- Points on two sides can be coded below the first uncountable ordinal. -/
theorem code_exists : Nonempty ((Bool × Space h) ↪ Stage) := by
  change Cardinal.mk (Bool × Space h) ≤ Cardinal.mk Stage
  rw [Cardinal.mk_prod, Cardinal.lift_id, Cardinal.lift_id, card, RudinDowker.cardinal_index]
  simp only [Cardinal.mk_fintype, Fintype.card_bool, Nat.cast_ofNat, CharP.cast_eq_zero, zero_add]
  rw [Cardinal.mul_eq_right (Cardinal.aleph0_le_aleph _)
    ((show (2 : Cardinal) ≤ Cardinal.aleph0 by simp).trans (Cardinal.aleph0_le_aleph _)) (by simp)]

/-- Coding points with one of two tags. -/
def code := (code_exists h).some

private theorem countable_initial (a : Stage) : {x : Space h | x.rank ≤ a}.Countable := by
  apply MapsTo.countable_of_injOn (f := fun x : Space h ↦ (x.rank,x.ht,x.num))
    (t := Iic a ×ˢ (univ : Set (ℕ × ℕ))) (fun x hx ↦ ⟨hx, trivial⟩)
  · rintro ⟨u,v,w⟩ _ ⟨u',v',w'⟩ _ he
    simpa using he
  obtain ⟨b,hb⟩ := exists_gt a
  exact ((to_countable (Iio b)).mono (Iic_subset_Iio.mpr hb)).prod (to_countable _)

/-- Distinct real labels, dense at each rank and height, meeting every
closed nowhere dense set only countably often. -/
structure Labels where
  /-- Projection to the ordinary line. -/
  val : Space h → ℝ
  /-- No two points have the same label. -/
  inj : Injective val
  /-- Density on every block. -/
  dense : ∀ a n, DenseRange fun k ↦ val ⟨a,n,k⟩
  /-- The Luzin condition for closed nowhere dense sets. -/
  luzin : ∀ F : Set ℝ, IsClosed F → IsNowhereDense F → (val ⁻¹' F).Countable

/-- Diamond permits a simultaneous choice of all the labels. -/
theorem exists_labels : Nonempty (Labels h) := by
  obtain ⟨e⟩ : Nonempty (Stage ≃ OmegaOne) := Cardinal.eq.mp (by
    rw [OrdinalCardinalities.omegaOne, RudinDowker.cardinal_index]
    simp)
  obtain ⟨f,hf⟩ := LuzinCH.exists_enumeration (X := ℝ) h.continuum_hypothesis
  let F := f ∘ e
  have hf : Surjective F := hf.comp e.surjective
  let M (x : Space h) := ⋃ a ∈ Iic x.rank, (F a).val
  have hc (a : Stage) : (Iic a).Countable := by
    obtain ⟨b,hb⟩ := exists_gt a
    exact (to_countable (Iio b)).mono (Iic_subset_Iio.mpr hb)
  let U (x : Space h) := B x.num \ M x
  have hu (x) : Cardinal.mk (Space h) ≤ Cardinal.mk (U x) := by
    rw [card, Cardinal.aleph_one_le_iff]
    apply lt_of_not_ge
    intro hle
    have : Countable (U x) := Cardinal.mk_le_aleph0_iff.mp hle
    apply not_isMeagre_of_isOpen (basis_exists.choose_spec.1 x.num)
      (basis_exists.choose_spec.2.1 x.num)
    have hm : IsMeagre (M x) := isMeagre_biUnion (hc _) fun i _ ↦ (F i).property.2.isMeagre
    exact (hm.union (LuzinCH.isMeagre_of_countable (to_countable (U x)))).mono
      fun y hy ↦ (em (y ∈ M x)).imp_right fun hn ↦ ⟨hy, hn⟩
  obtain ⟨f, hi, hu⟩ := UltraHeights.representatives U hu
  refine ⟨f,hi,fun a n y ↦ mem_closure_iff.mpr ?_, fun S hs hd ↦ ?_⟩
  · intro V hv hy
    obtain ⟨i, _, hs⟩ := basis_exists.choose_spec.2.2 y V hv hy
    exact ⟨_, hs (hu ⟨a,n,i⟩).1, mem_range_self i⟩
  obtain ⟨a, ha⟩ := hf ⟨S,hs,hd⟩
  have he : (F a).val = S := congrArg Subtype.val ha
  apply (countable_initial h a).mono
  intro x hx
  change x.rank ≤ a
  exact le_of_not_gt fun hlt ↦ (hu x).2 (mem_iUnion₂.mpr ⟨a, hlt.le, he.symm ▸ hx⟩)

/-- Use the same labels throughout. -/
def labels : Labels h := Classical.choice (exists_labels h)

/-- The real coordinate of a point. -/
def label (x : Space h) := (labels h).val x

/-- A sequence with no increase in rank or height, converging to the
prescribed real label and escaping all earlier initial segments. -/
def Suitable (x : Space h) (u : ℕ → Space h) : Prop :=
  Tendsto (label h ∘ u) atTop (𝓝 (label h x)) ∧
  (∀ k, (u k).rank ≤ x.rank ∧ (u k).ht ≤ x.ht) ∧
    ∀ b < x.rank, ∀ᶠ k in atTop, b < (u k).rank

/-- Earlier points guessed on a given side. -/
def read (x : Space h) (j : Bool) : Set (Space h) :=
  {y | y.rank < x.rank ∧ code h (j,y) ∈ h.some.guess x.rank}

/-- Use a guessed sequence if possible. -/
theorem seq_exists (x : Space h) (j : Bool) :
    ∃ u, Suitable h x u ∧ ((∃ v, Suitable h x v ∧ range v ⊆ read h x j) →
        range u ⊆ read h x j) := by
  by_cases he : ∃ v, Suitable h x v ∧ range v ⊆ read h x j
  · exact ⟨_, he.choose_spec.1, fun _ ↦ he.choose_spec.2⟩
  exact ⟨fun _ ↦ x, ⟨tendsto_const_nhds, fun _ ↦ ⟨le_rfl,le_rfl⟩,
    fun _ h ↦ Eventually.of_forall fun _ ↦ h⟩, fun h ↦ (he h).elim⟩

/-- The chosen sequence on a given side. -/
def strand (x : Space h) (j : Bool) := (seq_exists h x j).choose

private theorem spec (x : Space h) (j : Bool) : Suitable h x (strand h x j) :=
  (seq_exists h x j).choose_spec.1

instance : TopologicalSpace (Space h) where
  IsOpen S := ∀ x ∈ S, ∀ j, ∀ᶠ i in atTop, strand h x j i ∈ S
  isOpen_univ := by simp
  isOpen_inter U V hu hv x hx j := (hu x hx.1 j).and (hv x hx.2 j)
  isOpen_sUnion S hs x hx j := by
    obtain ⟨U,hu,hx⟩ := hx
    exact (hs U hu x hx j).mono fun _ hi ↦ mem_sUnion_of_mem hi hu

private theorem conv (x : Space h) (j : Bool) :
    Tendsto (strand h x j) atTop (𝓝 x) :=
  tendsto_nhds.mpr fun _ hu hx ↦ hu x hx j

/-- The projection to the line is continuous. -/
theorem cont : Continuous (label h) :=
  continuous_def.mpr fun _ ho x hx j ↦ (spec h x j).1 (ho.mem_nhds hx)

instance : T2Space (Space h) := T2Space.of_injective_continuous (labels h).inj (cont h)

/-- The subspace topology on the real labels is a separable compression. -/
theorem compression : SeparableCompression (Space h) := by
  exact SeparableCompression.of_injection (cont h) (labels h).inj

private theorem initial (a : Stage) : IsClopen {x : Space h | x.rank ≤ a} := by
  constructor
  · apply isOpen_compl_iff.mp
    intro x hx j
    exact ((spec h x j).2.2 a (lt_of_not_ge hx)).mono fun _ h ↦ h.not_ge
  intro x hx j
  exact Eventually.of_forall fun k ↦ ((spec h x j).2.1 k).1.trans hx

private theorem bounded (A : Set (Space h)) (ha : A.Countable) :
    ∃ a : Stage, A ⊆ {x : Space h | x.rank ≤ a} := by
  obtain ⟨a,hb⟩ := exists_bound_of_countable (ha.image Space.rank)
  exact ⟨a, fun x hx ↦ (show x.rank < a from hb (mem_image_of_mem _ hx)).le⟩

/-- The points of the set up to a prescribed height in a region. -/
def part (A : Set (Space h)) (n : ℕ) (U : Set ℝ) :=
  {x ∈ A | x.ht ≤ n ∧ label h x ∈ U}

private def small (A : Set (Space h)) (n : ℕ) :=
  ⋃ i : ℕ, ⋃ (_ : (part h A n (B i)).Countable), B i

private def region (A : Set (Space h)) (n : ℕ) := (closure (small h A n))ᶜ

private theorem few (A : Set (Space h)) (n) :
    (part h A n (region h A n)ᶜ).Countable := by
  let F := small h A n
  have ho : IsOpen F := isOpen_iUnion fun i ↦ isOpen_iUnion fun _ ↦
    basis_exists.choose_spec.1 i
  have hf : IsClosed (closure F \ F) := isClosed_closure.sdiff ho
  have hd : IsNowhereDense (closure F \ F) := by
    rw [IsNowhereDense, hf.closure_eq]
    apply eq_empty_of_forall_notMem
    intro x hx
    obtain ⟨y, hy, hyf⟩ := mem_closure_iff.mp (interior_subset hx).1 _
      isOpen_interior hx
    exact (interior_subset hy).2 hyf
  have hc : (part h A n F).Countable := by
    apply (countable_iUnion fun i : ℕ ↦ countable_iUnion
      fun hi : (part h A n (B i)).Countable ↦ hi).mono
    rintro x ⟨hx, hn, ht⟩
    obtain ⟨i, hi, hxi⟩ := mem_iUnion₂.mp ht
    exact mem_iUnion₂.mpr ⟨i, hi, hx, hn, hxi⟩
  apply (hc.union ((labels h).luzin _ hf hd)).mono
  rintro x ⟨hx, hn, he⟩
  by_cases hF : label h x ∈ F
  · exact Or.inl ⟨hx, hn, hF⟩
  exact Or.inr ⟨not_not.mp he,hF⟩

private theorem hit (A : Set (Space h)) (n : ℕ) (W : Set ℝ) (hW : W ⊆ region h A n)
    (i) (hi : B i ⊆ W) : ¬ (part h A n (B i)).Countable := by
  intro hc
  obtain ⟨x,hx⟩ := basis_exists.choose_spec.2.1 i
  exact hW (hi hx) (subset_closure (mem_iUnion₂.mpr ⟨i,hc,hx⟩))

private theorem use_guess (x : Space h) (j : Bool) (hx : IsSuccLimit x.rank)
    (hu : ∀ a < x.rank, ∀ V : Set ℝ, IsOpen V → label h x ∈ V →
      ∃ y ∈ read h x j, a < y.rank ∧ y.ht ≤ x.ht ∧ label h y ∈ V) :
    range (strand h x j) ⊆ read h x j := by
  apply (seq_exists h x j).choose_spec.2
  let L := (exists_ladder ⟨x.rank,hx⟩).some
  let r (i : ℕ) : ℝ := 1 / (i + 1)
  choose u hm hr ht he using fun i ↦ hu _ (L.below i) (Metric.ball (label h x) (r i))
    Metric.isOpen_ball (Metric.mem_ball_self (by unfold r; positivity))
  refine ⟨u, ⟨Metric.tendsto_nhds.mpr ?_, fun i ↦ ⟨(hm i).1.le, ht i⟩, ?_⟩,
    range_subset_iff.mpr hm⟩
  · intro ε hε
    have h₀ : Tendsto r atTop (𝓝 0) := tendsto_one_div_add_atTop_nhds_zero_nat
    filter_upwards [h₀.eventually (gt_mem_nhds hε)] with i hi
    exact lt_trans (Metric.mem_ball.mp (he i)) hi
  intro b hb
  obtain ⟨i,hi⟩ := L.cofinal b hb
  filter_upwards [eventually_ge_atTop i] with k hk
  exact (hi.trans_le (L.strictMono.monotone hk)).trans (hr k)

private theorem witnesses (A : Bool → Set (Space h)) (n : Bool → ℕ)
    (W : Set ℝ) (hs : ∀ j i, B i ⊆ W → ¬(part h (A j) (n j) (B i)).Countable) (b : Stage) :
    ∃ f : Stage, ∀ j i, B i ⊆ W → ∃ y ∈ part h (A j) (n j) (B i),
      b < y.rank ∧ y.rank < f ∧ code h (j,y) < f := by
  have he (p : Bool × {i : ℕ // B i ⊆ W}) :
      ∃ y ∈ part h (A p.1) (n p.1) (B p.2.val), b < y.rank := by
    by_contra! hn
    exact hs p.1 _ p.2.property ((countable_initial h b).mono fun _ hx ↦
      hn _ hx)
  choose y hy hb using he
  obtain ⟨c,hc⟩ := exists_bound_of_countable
    ((countable_range fun p ↦ (y p).rank).union (countable_range fun p ↦ code h (p.1,y p)))
  refine ⟨c, fun j i hi ↦ ?_⟩
  let p : Bool × {i : ℕ // B i ⊆ W} := (j,⟨i,hi⟩)
  exact ⟨y p, hy p, hb p, hc (Or.inl (mem_range_self p)), hc (Or.inr (mem_range_self p))⟩

/-- Two sets with a common open region of condensation at bounded heights
have a common limit at any prescribed greater or equal height. -/
theorem simultaneous (A : Bool → Set (Space h)) (n : Bool → ℕ)
    (m : ℕ) (hm : ∀ j, n j ≤ m) (W : Set ℝ) (ho : IsOpen W) (hw : W.Nonempty)
    (hs : ∀ j i, B i ⊆ W → ¬(part h (A j) (n j) (B i)).Countable) :
    ∃ x : Space h, x.ht = m ∧ ∀ j, x ∈ closure (A j) := by
  choose f hf using witnesses h A n W hs
  have hcf : Order.cof Stage ≠ Cardinal.aleph0 := by
    simpa only [RudinDowker.cof_index, Nat.cast_zero, zero_add] using
      Cardinal.aleph0_lt_aleph_one.ne'
  have hC : IsClub {a : Stage | ∀ b < a, f b < a} :=
    IsClub.diag hcf fun b ↦ isClub_Ioi (f b)
  let D := code h '' {p | p.2 ∈ A p.1}
  obtain ⟨a, ha, hc, hal⟩ := h.some.stationary D (hC.inter hcf isClub_limitStages)
  obtain ⟨k,hk⟩ := (labels h).dense a m |>.exists_mem_open ho hw
  let x : Space h := ⟨a,m,k⟩
  have he (j) : range (strand h x j) ⊆ read h x j := by
    apply use_guess h x j hal
    intro b hb V hv hx
    obtain ⟨i, _, hi⟩ := basis_exists.choose_spec.2.2 (label h x) _
      (hv.inter ho) ⟨hx,hk⟩
    obtain ⟨y, hy, hb', hr, he⟩ := hf b j i (hi.trans inter_subset_right)
    have hh := hc b hb
    refine ⟨y, ⟨hr.trans hh, ?_⟩, hb', hy.2.1.trans (hm j), (hi hy.2.2).1⟩
    change code h (j,y) ∈ h.some.guess a
    rw [ha]
    exact ⟨mem_image_of_mem _ (show (j,y) ∈ {p | p.2 ∈ A p.1} from hy.1), he.trans hh⟩
  refine ⟨x, rfl, fun j ↦ mem_closure_of_tendsto (conv h _ j) ?_⟩
  apply Eventually.of_forall
  intro i
  have hD : code h (j,strand h x j i) ∈ D ∩ Iio a :=
    ha ▸ (show code h (j,strand h x j i) ∈ h.some.guess a from (he j (mem_range_self i)).2)
  exact ((code h).injective.mem_set_image).mp hD.1

private structure Pair where
  left : Set (Space h)
  right : Set (Space h)
  cl : IsClosed left
  cr : IsClosed right
  dis : Disjoint left right

private def packet (x : Space h) (j : Bool) := insert x (range (strand h x j))

private theorem extend_left (P : Pair h) (x : Space h) (j : Bool) (hx : x ∉ P.right) :
    ∃ Q : Pair h, P.left ⊆ Q.left ∧ P.right ⊆ Q.right ∧
      packet h x j ⊆ Q.left ∪ Q.right := by
  let u := strand h x j
  classical
  let v (i) := if u i ∈ P.right then x else u i
  have he : Tendsto v atTop (𝓝 x) := by
    apply (conv h x j).congr'
    filter_upwards [(conv h x j).eventually (P.cr.isOpen_compl.mem_nhds hx)] with i hi
    exact (ite_eq_right (show u i ∉ P.right from hi)).symm
  have hd : Disjoint (insert x (range v)) P.right := by
    apply disjoint_left.mpr
    rintro _ (rfl | ⟨i,rfl⟩) hy
    · exact hx hy
    unfold v at hy
    split at hy
    · exact hx hy
    contradiction
  refine ⟨⟨_, _, P.cl.union he.isCompact_insert_range.isClosed, P.cr,
    disjoint_union_left.mpr ⟨P.dis,hd⟩⟩, subset_union_left, subset_rfl, ?_⟩
  rintro _ (rfl | ⟨i,rfl⟩)
  · exact Or.inl (Or.inr (mem_insert _ _))
  by_cases h : u i ∈ P.right
  · exact Or.inr h
  exact Or.inl (Or.inr (mem_insert_of_mem _ (mem_range.mpr ⟨i,ite_eq_right h⟩)))

private theorem extend (P : Pair h) (x : Space h) (j : Bool) :
    ∃ Q : Pair h, P.left ⊆ Q.left ∧ P.right ⊆ Q.right ∧
      packet h x j ⊆ Q.left ∪ Q.right := by
  by_cases hx : x ∈ P.right
  · obtain ⟨Q,hr,hl,hs⟩ := extend_left h ⟨_,_,P.cr,P.cl,P.dis.symm⟩ x j
      (fun hy ↦ disjoint_left.mp P.dis hy hx)
    exact ⟨⟨_,_,Q.cr,Q.cl,Q.dis.symm⟩,hl,hr,hs.trans (le_of_eq (union_comm _ _))⟩
  exact extend_left h P x j hx

private theorem separate_initial (a : Stage) (P : Pair h) :
    ∃ U V, IsOpen U ∧ IsOpen V ∧ Disjoint U V ∧
      (∀ x, x.rank ≤ a → x ∈ P.left → x ∈ U) ∧ (∀ x, x.rank ≤ a → x ∈ P.right → x ∈ V) := by
  let D := {x : Space h | x.rank ≤ a}
  have hc : (D ×ˢ (univ : Set Bool)).Countable := (countable_initial h a).prod (to_countable _)
  obtain ⟨f,hf⟩ := hc.exists_eq_range ⟨(⟨a,0,0⟩,true), (show a ≤ a from le_rfl),trivial⟩
  choose g hl hr hs using fun n Q ↦ extend h Q (f n).1 (f n).2
  let p (n : ℕ) : Pair h := Nat.rec P g n
  have hL : Monotone fun n ↦ (p n).left := monotone_nat_of_le_succ fun i ↦ hl i _
  have hR : Monotone fun n ↦ (p n).right := monotone_nat_of_le_succ fun i ↦ hr i _
  let U := ⋃ n, (p n).left
  let V := ⋃ n, (p n).right
  have hd : Disjoint U V := by
    apply disjoint_left.mpr
    intro x hx hy
    obtain ⟨i,hi⟩ := mem_iUnion.mp hx
    obtain ⟨k,hk⟩ := mem_iUnion.mp hy
    exact disjoint_left.mp (p (max i k)).dis (hL (le_max_left _ _) hi) (hR (le_max_right _ _) hk)
  have cover (x : Space h) (hx : x ∈ D) (j) :
      ∃ n, packet h x j ⊆ (p n).left ∪ (p n).right := by
    obtain ⟨i,hi⟩ : (x,j) ∈ range f := hf ▸ (show (x,j) ∈ D ×ˢ univ from ⟨hx,trivial⟩)
    have hi' := hs i (p i)
    rw [hi] at hi'
    exact ⟨i+1,hi'⟩
  refine ⟨D ∩ U, D ∩ V, ?_, ?_,
    hd.mono inter_subset_right inter_subset_right, ?_, ?_⟩
  · intro x hx j
    obtain ⟨n,hn⟩ := cover x hx.1 j
    have he : x ∉ (p n).right := fun h ↦ disjoint_left.mp hd hx.2 (mem_iUnion.mpr ⟨n,h⟩)
    filter_upwards [(conv h x j).eventually ((p n).cr.isOpen_compl.mem_nhds he)] with i hi
    exact ⟨((spec h x j).2.1 i).1.trans hx.1,
      mem_iUnion.mpr ⟨n, (hn (mem_insert_of_mem _ (mem_range_self i))).resolve_right hi⟩⟩
  · intro x hx j
    obtain ⟨n,hn⟩ := cover x hx.1 j
    have he : x ∉ (p n).left := fun h ↦ disjoint_left.mp hd (mem_iUnion.mpr ⟨n,h⟩) hx.2
    filter_upwards [(conv h x j).eventually ((p n).cl.isOpen_compl.mem_nhds he)] with i hi
    exact ⟨((spec h x j).2.1 i).1.trans hx.1,
      mem_iUnion.mpr ⟨n, (hn (mem_insert_of_mem _ (mem_range_self i))).resolve_left hi⟩⟩
  · exact fun x hx h ↦ ⟨hx, mem_iUnion.mpr ⟨0,h⟩⟩
  exact fun x hx h ↦ ⟨hx, mem_iUnion.mpr ⟨0,h⟩⟩

private def side (A : Set (Space h)) := ⋃ n, region h A n

private theorem open_side (A : Set (Space h)) : IsOpen (side h A) :=
  isOpen_iUnion fun _ ↦ isClosed_closure.isOpen_compl

private theorem outside (A : Set (Space h)) : (A \ label h ⁻¹' side h A).Countable := by
  apply (countable_iUnion (few h A)).mono
  rintro x ⟨hx,hn⟩
  exact mem_iUnion.mpr ⟨x.ht, hx, le_rfl, fun hc ↦ hn (mem_iUnion.mpr ⟨x.ht, hc⟩)⟩

private theorem side_disjoint (P : Pair h) : Disjoint (side h P.left) (side h P.right) := by
  apply disjoint_left.mpr
  intro x hx hy
  obtain ⟨n,hn⟩ := mem_iUnion.mp hx
  obtain ⟨m,hm⟩ := mem_iUnion.mp hy
  let A : Bool → Set (Space h) := fun b ↦ if b then P.left else P.right
  let N : Bool → ℕ := fun b ↦ if b then n else m
  let W := region h P.left n ∩ region h P.right m
  have ho : IsOpen W := isClosed_closure.isOpen_compl.inter isClosed_closure.isOpen_compl
  obtain ⟨y,_,hY⟩ := simultaneous h A N (max n m)
    (by
      rintro (_|_)
      · exact le_max_right _ _
      · exact le_max_left _ _) W ho ⟨x,hn,hm⟩
    (fun j ↦ hit h _ _ _ (by
      cases j
      · exact inter_subset_right
      · exact inter_subset_left))
  exact disjoint_left.mp P.dis (P.cl.closure_subset (hY true)) (P.cr.closure_subset (hY false))

/-- Countable exceptions are handled on a clopen initial segment. -/
theorem normal : NormalSpace (Space h) := by
  constructor
  intro H K hc hd he
  let P : Pair h := ⟨H,K,hc,hd,he⟩
  obtain ⟨a,ha⟩ := bounded h _ ((outside h H).union (outside h K))
  obtain ⟨U,V,hu,hv,hdis,hH,hK⟩ := separate_initial h a P
  let D := {x : Space h | x.rank ≤ a}
  let W (A : Set (Space h)) := Dᶜ ∩ label h ⁻¹' side h A
  have ho (A) : IsOpen (W A) :=
    (initial h a).isClosed.isOpen_compl.inter ((open_side h A).preimage (cont h))
  refine ⟨(U ∩ D) ∪ W H, (V ∩ D) ∪ W K, (hu.inter (initial h a).isOpen).union (ho _),
    (hv.inter (initial h a).isOpen).union (ho _), ?_, ?_, ?_⟩
  · intro x hx
    by_cases hx' : x ∈ D
    · exact Or.inl ⟨hH _ hx' hx,hx'⟩
    exact Or.inr ⟨hx',by_contra fun hn ↦ hx' (ha (Or.inl ⟨hx,hn⟩))⟩
  · intro x hx
    by_cases hx' : x ∈ D
    · exact Or.inl ⟨hK _ hx' hx,hx'⟩
    exact Or.inr ⟨hx',by_contra fun hn ↦ hx' (ha (Or.inr ⟨hx,hn⟩))⟩
  apply disjoint_left.mpr
  rintro x (hx|hx) (hy|hy)
  · exact disjoint_left.mp hdis hx.1 hy.1
  · exact hy.1 hx.2
  · exact hx.1 hy.2
  exact disjoint_left.mp (side_disjoint h P) hx.2 hy.2

private theorem lower (m : ℕ) (U : Set (Space h)) (hu : IsOpen U)
    (hm : ∀ x, m ≤ x.ht → x ∈ U) : {x : Space h | x.ht = 0 ∧ x ∉ U}.Countable := by
  have hn : ¬(region h Uᶜ 0).Nonempty := by
    intro hw
    obtain ⟨x,hx,ha⟩ := simultaneous h (fun _ ↦ Uᶜ) (fun _ ↦ 0) m
      (fun _ ↦ Nat.zero_le _) _ isClosed_closure.isOpen_compl hw
      (fun _ ↦ hit h _ _ _ Subset.rfl)
    exact hu.isClosed_compl.closure_subset (ha true) (hm x hx.ge)
  apply (few h Uᶜ 0).mono
  intro x hx
  exact ⟨hx.2,hx.1.le,fun hh ↦ hn ⟨_,hh⟩⟩

/-- Open supersets of the tails must have a common point at height zero. -/
theorem not_countablyMetacompact : ¬ CountablyMetacompactSpace (Space h) := by
  intro hc
  let F (n : ℕ) := {x : Space h | n ≤ x.ht}
  have hf (n) : IsClosed (F n) := by
    apply isOpen_compl_iff.mp
    intro x hx j
    exact Eventually.of_forall fun i hi ↦ hx (hi.trans ((spec h x j).2.1 i).2)
  have he : ⋂ n, F n = ∅ := eq_empty_of_forall_notMem fun x hx ↦
    Nat.not_succ_le_self _ (mem_iInter.mp hx (x.ht+1))
  obtain ⟨U,hu,ht,hn⟩ := exists_open_supersets_of_countablyMetacompactSpace F hf
    (fun _ _ h _ hx ↦ h.trans hx) he
  obtain ⟨a,ha⟩ := bounded h _ (countable_iUnion fun i ↦ lower h i (U i) (hu i)
    (fun _ hx ↦ ht i hx))
  obtain ⟨b,hb⟩ := exists_gt a
  apply eq_empty_iff_forall_notMem.mp hn (⟨b,0,0⟩ : Space h)
  exact mem_iInter.mpr fun i ↦ by_contra fun hi ↦ hb.not_ge (ha (mem_iUnion.mpr ⟨i,rfl,hi⟩))

/-- All but countably many points lie over open regions where the
set up to some finite height has uncountable traces. -/
theorem regions (A : Set (Space h)) : ∃ V : ℕ → Set ℝ, (∀ n, IsOpen (V n)) ∧
    (A \ label h ⁻¹' (⋃ n, V n)).Countable ∧
    ∀ n i, B i ⊆ V n → ¬ (part h A n (B i)).Countable :=
  ⟨region h A, fun _ ↦ isClosed_closure.isOpen_compl, outside h A,
    fun n ↦ hit h A n _ Subset.rfl⟩

/-- The portions of two disjoint closed sets on any bounded initial
segment have disjoint open neighbourhoods. -/
theorem segments (a : Stage) :
    IsClopen {x : Space h | x.rank ≤ a} ∧
    ∀ H K : Set (Space h), IsClosed H → IsClosed K → Disjoint H K →
      ∃ U V, IsOpen U ∧ IsOpen V ∧ Disjoint U V ∧
        (∀ x, x.rank ≤ a → x ∈ H → x ∈ U) ∧ (∀ x, x.rank ≤ a → x ∈ K → x ∈ V) :=
  ⟨initial h a, fun H K hc hd he ↦ separate_initial h a ⟨H,K,hc,hd,he⟩⟩

end TopologyByExample.LuzinLevels

end

end _Consolidated_005

-- Source: TopologyByExample.Spaces.PairedLuzin
section _Consolidated_006

/-!
# A Rothberger space failing the ω-Lindelöf property

Two copies of a Luzin set are concentrated on disjoint countable dense sets of real
parameters. Open sets containing only finitely many matched pairs form an ω-cover.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

public section

open Set TopologicalSpace
open Cardinal (continuum aleph)

namespace TopologyByExample.PairedLuzin

open CoverGames

private theorem denseSets : ∃ D : Bool → Set ℝ, (∀ b, (D b).Countable ∧ Dense (D b)) ∧
    Disjoint (D false) (D true) := by
  obtain ⟨T, ht, hc, hd⟩ := dense_irrational.exists_countable_dense_subset
  refine ⟨fun b ↦ if b then T else range (fun q : ℚ ↦ (q : ℝ)), fun b ↦ ?_, ?_⟩
  · cases b
    · exact ⟨countable_range _, Rat.denseRange_cast⟩
    · exact ⟨hc, hd⟩
  · exact disjoint_left.mpr fun _ hx hy ↦ ht hy hx

/-- Two disjoint countable dense subsets of the line. -/
noncomputable def D := denseSets.choose

/-- Each copy has anchor points and isolated points. -/
inductive Point
  /-- An anchor for one copy. -/
  | anchor (b : Bool) (x : D b)
  /-- An isolated point of that copy. -/
  | leaf (b : Bool) (x : GenericLuzinSpace)

open Point

instance : TopologicalSpace Point where
  IsOpen U := ∀ b x, anchor b x ∈ U → ∃ V : Set ℝ, IsOpen V ∧ x.val ∈ V ∧
    ∀ y : GenericLuzinSpace, y.val ∈ V → leaf b y ∈ U
  isOpen_univ _ _ _ := ⟨univ, isOpen_univ, mem_univ _, fun _ _ ↦ mem_univ _⟩
  isOpen_inter _ _ ho hp b x h := by
    obtain ⟨V, hv, hx, hf⟩ := ho b x h.1
    obtain ⟨W, hw, hy, hg⟩ := hp b x h.2
    exact ⟨V ∩ W, hv.inter hw, ⟨hx, hy⟩, fun _ h ↦ ⟨hf _ h.1, hg _ h.2⟩⟩
  isOpen_sUnion _ ho b x h := by
    obtain ⟨U, hu, hm⟩ := mem_sUnion.mp h
    obtain ⟨V, hv, hx, hf⟩ := ho _ hu b x hm
    exact ⟨V, hv, hx, fun y hy ↦ subset_sUnion_of_mem hu (hf y hy)⟩

private theorem facts (b : Bool) : (D b).Countable ∧ Dense (D b) :=
  denseSets.choose_spec.1 b

instance : Nontrivial Point := by
  obtain ⟨x, hx⟩ := (facts false).2.nonempty
  obtain ⟨y, hy⟩ := (facts true).2.nonempty
  exact ⟨_, _, show anchor false ⟨x, hx⟩ ≠ anchor true ⟨y, hy⟩ by simp⟩

/-- The labels occurring in both copies in a given subset. -/
def pair (U : Set Point) :=
  {x : GenericLuzinSpace | leaf false x ∈ U ∧ leaf true x ∈ U}

private def coords : Point → ℝ
  | anchor _ x => x.val
  | leaf _ y => y.val

/-- Every finite set has an open neighbourhood meeting both copies at only finitely many
matching isolated points. -/
theorem finite_pairs (s : Set Point) (hs : s.Finite) :
    ∃ U : Set Point, IsOpen U ∧ s ⊆ U ∧ (pair U).Finite := by
  let A (b : Bool) := (coords '' s) ∩ D b
  have ha (b : Bool) : IsClosed (A b) := ((hs.image _).inter_of_left _).isClosed
  have hd : Disjoint (A false) (A true) :=
    denseSets.choose_spec.2.mono inter_subset_right inter_subset_right
  obtain ⟨V, W, hv, hw, hV, hW, hd⟩ := normal_separation (ha false) (ha true) hd
  let O (b : Bool) := if b then W else V
  let U := s ∪ {y | ∃ b x, y = leaf b x ∧ x.val ∈ O b}
  refine ⟨U, ?_, subset_union_left, ?_⟩
  · intro b x hx
    have hm : anchor b x ∈ s := by
      rcases hx with h | ⟨i, y, h, -⟩
      · exact h
      · cases h
    have ht : x.val ∈ A b := ⟨⟨_, hm, rfl⟩, x.property⟩
    refine ⟨O b, ?_, ?_, fun y hy ↦ Or.inr ⟨b, y, rfl, hy⟩⟩
    · cases b <;> assumption
    · cases b
      · exact hV ht
      · exact hW ht
  · have hi (b : Bool) : Function.Injective (leaf b) := fun _ _ h ↦ (leaf.inj h).2
    apply ((hs.preimage (hi false).injOn).union (hs.preimage (hi true).injOn)).subset
    rintro x ⟨hx, hy⟩
    rcases hx with h | ⟨i, y, e, h⟩
    · exact Or.inl h
    rcases hy with h' | ⟨j, z, e', h'⟩
    · exact Or.inr h'
    cases e
    cases e'
    exact (disjoint_left.mp hd h h').elim

/-- There is no countable ω-subcover of the indicated cover. -/
theorem not_omegaLindelof (ch : continuum.{0} = aleph 1) :
    ¬CountableSubcover .omega Point := by
  intro h
  let U := {u : Set Point | IsOpen u ∧ (pair u).Finite}
  have hn := GenericLuzinSpace.not_countable ch
  have hu : Legal .omega U := by
    obtain ⟨u, ho, -, hf⟩ := finite_pairs _ finite_empty
    refine ⟨⟨u, ho, hf⟩, fun _ he ↦ he.1, fun _ he ↦ ?_, fun s hs ↦ ?_⟩
    · have ht : (pair univ).Finite := he.2
      have eq : pair univ = univ := eq_univ_of_forall fun _ ↦ ⟨mem_univ _, mem_univ _⟩
      exact hn (countable_univ_iff.mp (eq ▸ ht.countable))
    · obtain ⟨v, hv, hh, hf⟩ := finite_pairs s hs
      exact ⟨v, ⟨hv, hf⟩, hh⟩
  obtain ⟨V, hv, hc, hh⟩ := h.out U hu
  apply hn
  apply countable_univ_iff.mp
  apply (hc.biUnion fun u hm ↦ (hv hm).2.countable).mono
  intro x _
  obtain ⟨v, hm, he⟩ := hh {leaf false x, leaf true x} (finite_singleton _ |>.insert _)
  exact mem_iUnion₂.mpr ⟨v, hm, he (by simp), he (by simp)⟩

/-- Any open set containing all anchors misses only countably many points. -/
theorem concentrated (ch : continuum.{0} = aleph 1) (U : Set Point) (ho : IsOpen U)
    (ha : ∀ b x, anchor b x ∈ U) : Uᶜ.Countable := by
  have small (b : Bool) : {y : GenericLuzinSpace | leaf b y ∉ U}.Countable := by
    choose V hv hm hs using fun x ↦ ho b x (ha b x)
    have hd : Dense (⋃ x, V x) := (facts b).2.mono fun x hx ↦
      mem_iUnion.mpr ⟨⟨x, hx⟩, hm _⟩
    have hn := (isClosed_compl_and_isNowhereDense_compl.mpr ⟨isOpen_iUnion hv, hd⟩).2
    have hc := (GenericLuzinSpace.isLuzinSet ch).countable_inter _ hn.isMeagre
    apply (hc.preimage (Subtype.val_injective (p := fun z ↦ z ∈ genericLuzinSet))).mono
    intro y hy
    refine ⟨y.property, fun hh ↦ ?_⟩
    obtain ⟨x, hx⟩ := mem_iUnion.mp hh
    exact hy (hs x y hx)
  apply (countable_iUnion fun b ↦ (small b).image (leaf b)).mono
  rintro (⟨b, x⟩ | ⟨b, y⟩) h
  · exact (h (ha b x)).elim
  · exact mem_iUnion.mpr ⟨b, y, h, rfl⟩

/-- Use the first block of selections for the anchors and the second for the leftover set. -/
theorem rothberger (ch : continuum.{0} = aleph 1) : Wins .point .one .sequence Point := by
  classical
  let A := ⋃ b, range (anchor b)
  have hc : A.Countable := countable_iUnion fun b ↦ by
    have := (facts b).1.to_subtype
    exact countable_range _
  have hn : A.Nonempty := by
    obtain ⟨x, hx⟩ := (facts true).2.nonempty
    exact ⟨anchor true ⟨x, hx⟩, mem_iUnion.mpr ⟨true, mem_range_self _⟩⟩
  obtain ⟨a, ha⟩ := hc.exists_eq_range hn
  let e := Denumerable.eqv (ℕ × ℕ)
  have sel (U : ℕ → Set (Set Point)) (hu : ∀ n, Legal .point (U n)) :
      ∃ f : ℕ → Set Point, (∀ n, f n ∈ U n) ∧ ∀ x, ∃ n, x ∈ f n := by
    choose v hv hm using fun n (x : Point) ↦ (hu n).2.2.2 {x} ⟨x, rfl⟩
    let B := ⋃ i, v (e (0, i)) (a i)
    have ho : IsOpen B := isOpen_iUnion fun _ ↦ (hu _).2.1 _ (hv _ _)
    have hb := concentrated ch B ho (by
      intro b x
      have hmem : anchor b x ∈ A := mem_iUnion.mpr ⟨b, mem_range_self _⟩
      rw [ha] at hmem
      obtain ⟨j, he⟩ := hmem
      exact mem_iUnion.mpr ⟨j, hm _ _ (mem_singleton_iff.mpr he.symm)⟩)
    obtain ⟨r, hr⟩ := (hb.insert (a 0)).exists_eq_range (insert_nonempty _ _)
    let t (n : ℕ) := if (e.symm n).1 = 0 then a (e.symm n).2 else r (e.symm n).2
    refine ⟨fun n ↦ v n (t n), fun _ ↦ hv _ _, fun x ↦ ?_⟩
    by_cases hx : x ∈ B
    · obtain ⟨j, hj⟩ := mem_iUnion.mp hx
      exact ⟨e (0, j), by simpa [t] using hj⟩
    have hh : x ∈ range r := hr ▸ (show x ∈ insert (a 0) Bᶜ from Or.inr hx)
    obtain ⟨j, rfl⟩ := hh
    exact ⟨e (1, j), by simpa [t] using hm (e (1, j)) (r j) (mem_singleton _)⟩
  choose! f hf hh using sel
  refine ⟨fun U n ↦ {f U n}, fun U V _ he ↦ ?_, fun U hu ↦ ?_⟩
  · rw [show U = V from funext fun i ↦ he i trivial]
  refine ⟨fun n ↦ ⟨singleton_subset_iff.mpr (hf U hu n), _, rfl⟩, ?_⟩
  rintro _ ⟨x, rfl⟩
  obtain ⟨j, hj⟩ := hh U hu x
  exact ⟨_, mem_iUnion.mpr ⟨j, rfl⟩, singleton_subset_iff.mpr hj⟩

end TopologyByExample.PairedLuzin

end

end _Consolidated_006

-- Source: TopologyByExample.Spaces.SpecialLuzinMenger
section _Consolidated_007

/-!
# The special Luzin example for finite selections

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

public section

open Set Filter Topology TopologicalSpace

namespace TopologyByExample.ForbiddenTriples

open CoverGames

universe u

variable (X : Type u) [TopologicalSpace X]

/-- A continuous coordinate system defeating every pointwise bound obstructs finite
selection. The set witnessing failure of a bound may depend on the entire sequence. -/
private theorem no_bound {k : Kind} (z : X → ℕ → ℤ)
    (hc : ∀ n, Continuous (fun x ↦ z x n))
    (hf : ∀ s : Set X, k.target s → s.Finite)
    (h : ∀ b : ℕ → ℤ, ∃ s, k.target s ∧ ∀ n, ∃ x ∈ s, b n ≤ z x n) :
    ¬ Wins k .fin .sequence X := by
  classical
  intro hw
  let U (n : ℕ) (i : ℤ) := {x | z x n < i}
  have hl (n : ℕ) : Legal k (range (U n)) := by
    refine ⟨range_nonempty _, forall_mem_range.mpr fun i ↦ isOpen_Iio.preimage (hc n), ?_, ?_⟩
    · rintro _ ⟨i, he⟩
      obtain ⟨_, _, hb⟩ := h (fun _ ↦ i)
      obtain ⟨x, _, hx⟩ := hb n
      exact hx.not_gt (show x ∈ U n i from he.symm ▸ mem_univ x)
    · intro s hs
      obtain ⟨i, hi⟩ := ((hf s hs).image fun x ↦ z x n).bddAbove
      exact ⟨_, ⟨i + 1, rfl⟩, fun _ hx ↦
        (hi (mem_image_of_mem _ hx)).trans_lt (lt_add_one i)⟩
  obtain ⟨F, _, hw⟩ := hw.out
  obtain ⟨hs, hcov⟩ := hw _ hl
  choose! f hmem using fun n v (hv : v ∈ F (fun n ↦ range (U n)) n) ↦ (hs n).1 hv
  choose b hb using fun n ↦ (Set.Finite.image (f n) (hs n).2).bddAbove
  obtain ⟨s, ht, hbad⟩ := h b
  obtain ⟨v, hv, hsub⟩ := hcov s ht
  obtain ⟨n, hn⟩ := mem_iUnion.mp hv
  obtain ⟨x, hx, hle⟩ := hbad n
  rw [← hmem n v hn] at hsub
  exact ((hb n (mem_image_of_mem _ hn)).trans hle).not_gt (hsub hx)

/-- No finite selections from the coordinate ω-covers can capture every pair. -/
theorem special_luzin_not_omega_menger (hCH : Cardinal.continuum.{0} = Cardinal.aleph 1) :
    ¬ Wins .omega .fin .sequence SpecialLuzinSpace := by
  apply no_bound (k := .omega) _ (fun x ↦ x.val)
    (fun n ↦ (continuous_apply n).comp continuous_subtypeVal) (fun _ hs ↦ hs)
  intro b
  obtain ⟨x, hx, y, hy, he⟩ := SpecialLuzinSpace.full_sumset hCH (fun n ↦ b n + b n)
  refine ⟨{⟨x, hx⟩, ⟨y, hy⟩}, (finite_singleton _).insert _, fun n ↦ ?_⟩
  rcases le_or_gt (b n) (x n) with hle | hlt
  · exact ⟨_, Or.inl rfl, hle⟩
  refine ⟨_, Or.inr rfl, le_of_not_gt fun h ↦ ?_⟩
  exact (add_lt_add hlt h).ne (congrFun he n)

/-- Under CH the square of the special Luzin set is not Menger. -/
theorem special_luzin_square_not_menger (hCH : Cardinal.continuum.{0} = Cardinal.aleph 1) :
    ¬ Wins .point .fin .sequence (SpecialLuzinSpace × SpecialLuzinSpace) := by
  apply no_bound _ (fun x ↦ x.1.val + x.2.val)
  · intro n
    exact (continuous_apply n).comp
      ((continuous_subtypeVal.comp continuous_fst).add
        (continuous_subtypeVal.comp continuous_snd))
  · rintro _ ⟨x, rfl⟩
    exact finite_singleton _
  · intro b
    obtain ⟨x, hx, y, hy, he⟩ := SpecialLuzinSpace.full_sumset hCH b
    exact ⟨{(⟨x, hx⟩, ⟨y, hy⟩)}, ⟨_, rfl⟩, fun n ↦ ⟨_, rfl, (congrFun he n).ge⟩⟩

/-- The special Luzin space realizes the metrizable Menger non-ω-Menger profile under CH. -/
theorem special_luzin_counter (hCH : Cardinal.continuum.{0} = Cardinal.aleph 1) :
    MetrizableSpace SpecialLuzinSpace ∧ Wins .point .fin .sequence SpecialLuzinSpace ∧
      ¬ Wins .omega .fin .sequence SpecialLuzinSpace :=
  ⟨SpecialLuzinSpace.metrizableSpace, (special_rothberger hCH).finite,
    special_luzin_not_omega_menger hCH⟩

end TopologyByExample.ForbiddenTriples

end

end _Consolidated_007

-- Source: TopologyByExample.Spaces.UniformUltrafilterDoubledCantor
section _Consolidated_008

/-!
# Uniform ultrafilter doubled Cantor space

We combine the countably incomplete uniform ultrafilter `UniformUltrafilterOmegaOne.ultra` on
`ω₁ × ℕ` with two copies `base` and `dup` of the Cantor set `ℕ → Bool`, obtaining
`UniformUltrafilterDoubledCantor = (ω₁ × ℕ) ⊔ (ℕ → Bool) ⊔ (ℕ → Bool)`.

Open sets are those whose `core`-trace lies in `ultra` whenever it is nonempty, whose `base`-trace
is open in the Cantor set, and such that every `dup c ∈ U` has a Cantor open neighbourhood `W` of
`c` with `dup '' W ⊆ U`, `base '' (W \ {c}) ⊆ U`, and `core ⁻¹' U ∈ ultra`.

In ZFC, this space is a nondegenerate, $T_1$, biconnected, dispersion-free (Lipham) space that is
non-Hausdorff, non-separable, non-first-countable, non-Lindelöf, non-paracompact, non-compact,
non-$\sigma$-compact, non-Baire, has **no countable dispersion set**, is **not locally connected**,
is **not homogeneous**, and is vacuously countable dense homogeneous.

This file was written by Antigravity (Google's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public noncomputable section

open Set Filter Topology TopologicalSpace Cardinal

namespace TopologyByExample

/-- The uniform ultrafilter doubled Cantor space `(ω₁ × ℕ) ⊔ C ⊔ C`. -/
inductive UniformUltrafilterDoubledCantor : Type
  | core (x : UniformUltrafilterOmegaOne)
  | base (c : ℕ → Bool)
  | dup (c : ℕ → Bool)

namespace UniformUltrafilterDoubledCantor

/-- The countably incomplete uniform ultrafilter on `ω₁ × ℕ` used on the core. -/
abbrev F : Ultrafilter UniformUltrafilterOmegaOne := UniformUltrafilterOmegaOne.ultra

theorem core_injective : Function.Injective core := fun _ _ h ↦ by cases h; rfl
theorem base_injective : Function.Injective base := fun _ _ h ↦ by cases h; rfl
theorem dup_injective : Function.Injective dup := fun _ _ h ↦ by cases h; rfl

/-- Topology on `UniformUltrafilterDoubledCantor`. -/
instance instTopologicalSpace : TopologicalSpace UniformUltrafilterDoubledCantor where
  IsOpen U :=
    ((∃ x, core x ∈ U) → core ⁻¹' U ∈ (F : Filter UniformUltrafilterOmegaOne)) ∧
    IsOpen (base ⁻¹' U) ∧
    (∀ c : ℕ → Bool, dup c ∈ U →
      ∃ W : Set (ℕ → Bool), IsOpen W ∧ c ∈ W ∧
        (∀ c' ∈ W, dup c' ∈ U) ∧
        (∀ c' ∈ W, c' ≠ c → base c' ∈ U) ∧
        core ⁻¹' U ∈ (F : Filter UniformUltrafilterOmegaOne))
  isOpen_univ :=
    ⟨fun _ ↦ Filter.univ_mem, isOpen_univ,
     fun _ _ ↦ ⟨Set.univ, isOpen_univ, mem_univ _, fun _ _ ↦ mem_univ _,
       fun _ _ _ ↦ mem_univ _, Filter.univ_mem⟩⟩
  isOpen_inter U₁ U₂ h₁ h₂ := by
    refine ⟨fun ⟨x, hx⟩ ↦ Filter.inter_mem (h₁.1 ⟨x, hx.1⟩) (h₂.1 ⟨x, hx.2⟩),
      h₁.2.1.inter h₂.2.1, fun c hc ↦ ?_⟩
    obtain ⟨W₁, hW₁o, hcW₁, hd₁, hb₁, hu₁⟩ := h₁.2.2 c hc.1
    obtain ⟨W₂, hW₂o, hcW₂, hd₂, hb₂, hu₂⟩ := h₂.2.2 c hc.2
    exact ⟨W₁ ∩ W₂, hW₁o.inter hW₂o, ⟨hcW₁, hcW₂⟩,
      fun c' hc' ↦ ⟨hd₁ c' hc'.1, hd₂ c' hc'.2⟩,
      fun c' hc' hne ↦ ⟨hb₁ c' hc'.1 hne, hb₂ c' hc'.2 hne⟩,
      Filter.inter_mem hu₁ hu₂⟩
  isOpen_sUnion S hS := by
    refine ⟨fun ⟨x, U, hUS, hxU⟩ ↦
        Filter.mem_of_superset ((hS U hUS).1 ⟨x, hxU⟩) fun y hy ↦ ⟨U, hUS, hy⟩,
      by rw [preimage_sUnion]; exact isOpen_biUnion fun U hUS ↦ (hS U hUS).2.1,
      fun c ⟨U, hUS, hcU⟩ ↦ ?_⟩
    obtain ⟨W, hWo, hcW, hd, hb, hu⟩ := (hS U hUS).2.2 c hcU
    exact ⟨W, hWo, hcW, fun c' hc' ↦ ⟨U, hUS, hd c' hc'⟩,
      fun c' hc' hne ↦ ⟨U, hUS, hb c' hc' hne⟩,
      Filter.mem_of_superset hu fun y hy ↦ ⟨U, hUS, hy⟩⟩

theorem isOpen_iff {U : Set UniformUltrafilterDoubledCantor} :
    IsOpen U ↔
      ((∃ x, core x ∈ U) → core ⁻¹' U ∈ (F : Filter UniformUltrafilterOmegaOne)) ∧
      IsOpen (base ⁻¹' U) ∧
      (∀ c : ℕ → Bool, dup c ∈ U →
        ∃ W : Set (ℕ → Bool), IsOpen W ∧ c ∈ W ∧
          (∀ c' ∈ W, dup c' ∈ U) ∧
          (∀ c' ∈ W, c' ≠ c → base c' ∈ U) ∧
          core ⁻¹' U ∈ (F : Filter UniformUltrafilterOmegaOne)) :=
  Iff.rfl

instance : Nonempty UniformUltrafilterDoubledCantor := ⟨core (⊥, 0)⟩

instance nontrivial : Nontrivial UniformUltrafilterDoubledCantor :=
  ⟨⟨core (⊥, 0), core (⊥, 1), fun h ↦ by cases h⟩⟩

/-- Every `core '' A` with `A ∈ F` is open. -/
private theorem isOpen_core_image {A : Set UniformUltrafilterOmegaOne}
    (hA : A ∈ (F : Filter UniformUltrafilterOmegaOne)) : IsOpen (core '' A) := by
  refine ⟨fun _ ↦ Filter.mem_of_superset hA fun y hy ↦ ⟨y, hy, rfl⟩,
    by
      have : base ⁻¹' (core '' A) = ∅ := by ext c; simp
      rw [this]; exact isOpen_empty,
    fun c ⟨_, _, h⟩ ↦ by cases h⟩

/-- `range base` is open, and more generally `base '' W` is open whenever `W` is open in Cantor. -/
private theorem isOpen_base_image {W : Set (ℕ → Bool)} (hW : IsOpen W) :
    IsOpen (base '' W) := by
  refine ⟨(fun ⟨_, _, _, h⟩ ↦ by cases h),
    by
      have : base ⁻¹' (base '' W) = W := preimage_image_eq W base_injective
      rwa [this],
    (fun c ⟨_, _, h⟩ ↦ by cases h)⟩

/-- `UniformUltrafilterDoubledCantor` is $T_1$. -/
instance t1Space : T1Space UniformUltrafilterDoubledCantor := by
  refine ⟨fun x ↦ isOpen_compl_iff.mp ?_⟩
  cases x with
  | core p =>
    have hmem : core ⁻¹' ({core p}ᶜ : Set UniformUltrafilterDoubledCantor) ∈
        (F : Filter UniformUltrafilterOmegaOne) := by
      have heq : core ⁻¹' ({core p}ᶜ : Set UniformUltrafilterDoubledCantor) = {p}ᶜ := by
        ext y; simp
      rw [heq]
      exact UniformUltrafilterOmegaOne.mem_ultra_of_countable_compl (by simp)
    have hbase : base ⁻¹' ({core p}ᶜ : Set UniformUltrafilterDoubledCantor) = Set.univ := by
      ext c; simp
    refine ⟨fun _ ↦ hmem, hbase ▸ isOpen_univ,
      fun c _ ↦ ⟨Set.univ, isOpen_univ, mem_univ c, (fun _ _ h ↦ by cases h),
        (fun _ _ _ h ↦ by cases h), hmem⟩⟩
  | base c₀ =>
    have hmem : core ⁻¹' ({base c₀}ᶜ : Set UniformUltrafilterDoubledCantor) ∈
        (F : Filter UniformUltrafilterOmegaOne) :=
      Filter.mem_of_superset Filter.univ_mem fun _ _ h ↦ by cases h
    refine ⟨fun _ ↦ hmem,
      by
        have heq : base ⁻¹' ({base c₀}ᶜ : Set UniformUltrafilterDoubledCantor) = {c₀}ᶜ := by
          ext c; simp
        rw [heq]; exact isClosed_singleton.isOpen_compl,
      fun c _ ↦ ?_⟩
    by_cases hcc : c = c₀
    · subst hcc
      exact ⟨Set.univ, isOpen_univ, mem_univ c, (fun _ _ h ↦ by cases h),
        (fun c' _ hne h ↦ hne (base_injective h)), hmem⟩
    · exact ⟨{c₀}ᶜ, isClosed_singleton.isOpen_compl, hcc, (fun _ _ h ↦ by cases h),
        (fun c' hc' _ h ↦ hc' (base_injective h)), hmem⟩
  | dup c₀ =>
    have hmem : core ⁻¹' ({dup c₀}ᶜ : Set UniformUltrafilterDoubledCantor) ∈
        (F : Filter UniformUltrafilterOmegaOne) :=
      Filter.mem_of_superset Filter.univ_mem fun _ _ h ↦ by cases h
    have hbase : base ⁻¹' ({dup c₀}ᶜ : Set UniformUltrafilterDoubledCantor) = Set.univ := by
      ext c; simp
    refine ⟨fun _ ↦ hmem, hbase ▸ isOpen_univ, fun c hc ↦ ?_⟩
    have hcc : c ≠ c₀ := fun h ↦ hc (congrArg dup h)
    exact ⟨{c₀}ᶜ, isClosed_singleton.isOpen_compl, hcc,
      (fun c' hc' h ↦ hc' (dup_injective h)), (fun _ _ _ h ↦ by cases h), hmem⟩

/-- Every open set of the form `core '' A ∪ base '' W ∪ dup '' W` with `A ∈ F` and `W` open is
open. -/
private theorem isOpen_core_base_dup {A : Set UniformUltrafilterOmegaOne}
    (hA : A ∈ (F : Filter UniformUltrafilterOmegaOne)) {W : Set (ℕ → Bool)} (hW : IsOpen W) :
    IsOpen (core '' A ∪ base '' W ∪ dup '' W) := by
  have hcore : core ⁻¹' (core '' A ∪ base '' W ∪ dup '' W) ∈
      (F : Filter UniformUltrafilterOmegaOne) :=
    Filter.mem_of_superset hA fun y hy ↦ Or.inl (Or.inl ⟨y, hy, rfl⟩)
  have hbase : base ⁻¹' (core '' A ∪ base '' W ∪ dup '' W) = W := by
    ext c
    simp only [mem_preimage, mem_union, mem_image, reduceCtorEq, and_false, exists_false,
      base.injEq, exists_eq_right, false_or, or_false]
  refine ⟨fun _ ↦ hcore, by rw [hbase]; exact hW, fun c hc ↦ ?_⟩
  have hcW : c ∈ W := by
    rcases hc with (⟨_, _, h⟩ | ⟨_, _, h⟩) | ⟨c', hc', h⟩
    · cases h
    · cases h
    · exact dup_injective h ▸ hc'
  exact ⟨W, hW, hcW, fun c' hc' ↦ Or.inr ⟨c', hc', rfl⟩,
    fun c' hc' _ ↦ Or.inl (Or.inr ⟨c', hc', rfl⟩), hcore⟩

/-- Key connectedness lemma: every nontrivial preconnected subset meets `core` in a set in `F`. -/
private theorem mem_ultra_of_isPreconnected_nontrivial
    {S : Set UniformUltrafilterDoubledCantor} (hS : IsPreconnected S) (hSn : S.Nontrivial) :
    core ⁻¹' S ∈ (F : Filter UniformUltrafilterOmegaOne) := by
  by_contra hnot
  have hA : core ⁻¹' Sᶜ ∈ (F : Filter UniformUltrafilterOmegaOne) :=
    (Ultrafilter.mem_or_compl_mem F (core ⁻¹' S)).resolve_left hnot
  -- Case 1: `S` contains some `core p`.
  by_cases hcore : ∃ p, core p ∈ S
  · obtain ⟨p, hpS⟩ := hcore
    obtain ⟨y, hyS, hyp⟩ := hSn.exists_ne (core p)
    let U : Set UniformUltrafilterDoubledCantor := insert (core p) (core '' (core ⁻¹' Sᶜ))
    let V : Set UniformUltrafilterDoubledCantor := {core p}ᶜ
    have hUo : IsOpen U := by
      refine ⟨fun _ ↦ Filter.mem_of_superset hA fun q hq ↦ Or.inr ⟨q, hq, rfl⟩,
        by
          have : base ⁻¹' U = ∅ := by ext c; simp [U]
          rw [this]; exact isOpen_empty,
        fun c hc ↦ by
          rcases hc with h | ⟨_, _, h⟩ <;> cases h⟩
    have hVo : IsOpen V := isClosed_singleton.isOpen_compl
    have hcov : S ⊆ U ∪ V := fun z _ ↦ by
      by_cases hzp : z = core p
      · exact Or.inl (hzp ▸ mem_insert _ _)
      · exact Or.inr hzp
    obtain ⟨z, hzS, hzU, hzp⟩ :=
      hS U V hUo hVo hcov ⟨core p, hpS, mem_insert _ _⟩ ⟨y, hyS, hyp⟩
    rcases hzU with rfl | ⟨q, hqSc, rfl⟩
    · exact hzp rfl
    · exact hqSc hzS
  -- Case 2: `S ⊆ range base ∪ range dup`.
  · push Not at hcore
    obtain ⟨x, hxS, y, hyS, hxy⟩ := hSn
    let coord : UniformUltrafilterDoubledCantor → (ℕ → Bool)
      | core _ => fun _ ↦ false
      | base c => c
      | dup c => c
    by_cases hcoord : ∃ a ∈ S, ∃ b ∈ S, coord a ≠ coord b
    · obtain ⟨a, haS, b, hbS, hab⟩ := hcoord
      have hne : ∃ n, coord a n ≠ coord b n := by
        by_contra hall; push Not at hall; exact hab (funext hall)
      obtain ⟨n, hn⟩ := hne
      let W : Set (ℕ → Bool) := (fun c : ℕ → Bool ↦ c n) ⁻¹' {coord a n}
      have hWo : IsOpen W := (isOpen_discrete {coord a n}).preimage (continuous_apply n)
      have hWco : IsOpen Wᶜ :=
        isOpen_compl_iff.mpr ((isClosed_discrete {coord a n}).preimage (continuous_apply n))
      let U := core '' (core ⁻¹' Sᶜ) ∪ base '' W ∪ dup '' W
      let V := core '' (core ⁻¹' Sᶜ) ∪ base '' Wᶜ ∪ dup '' Wᶜ
      have hUo : IsOpen U := isOpen_core_base_dup hA hWo
      have hVo : IsOpen V := isOpen_core_base_dup hA hWco
      have hcov : S ⊆ U ∪ V := fun z hzS ↦ by
        cases z with
        | core p => exact (hcore p hzS).elim
        | base c =>
          by_cases hc : c ∈ W
          · exact Or.inl (Or.inl (Or.inr ⟨c, hc, rfl⟩))
          · exact Or.inr (Or.inl (Or.inr ⟨c, hc, rfl⟩))
        | dup c =>
          by_cases hc : c ∈ W
          · exact Or.inl (Or.inr ⟨c, hc, rfl⟩)
          · exact Or.inr (Or.inr ⟨c, hc, rfl⟩)
      have haU : a ∈ U := by
        cases a with
        | core p => exact (hcore p haS).elim
        | base c => exact Or.inl (Or.inr ⟨c, rfl, rfl⟩)
        | dup c => exact Or.inr ⟨c, rfl, rfl⟩
      have hbV : b ∈ V := by
        cases b with
        | core p => exact (hcore p hbS).elim
        | base c => exact Or.inl (Or.inr ⟨c, Ne.symm hn, rfl⟩)
        | dup c => exact Or.inr ⟨c, Ne.symm hn, rfl⟩
      obtain ⟨z, hzS, hzU, hzV⟩ := hS U V hUo hVo hcov ⟨a, haS, haU⟩ ⟨b, hbS, hbV⟩
      cases z with
      | core p => exact hcore p hzS
      | base c =>
        have hcW : c ∈ W := by
          rcases hzU with (⟨_, _, h⟩ | ⟨c', hc', h⟩) | ⟨_, _, h⟩
          · cases h
          · exact base_injective h ▸ hc'
          · cases h
        have hcWc : c ∈ Wᶜ := by
          rcases hzV with (⟨_, _, h⟩ | ⟨c', hc', h⟩) | ⟨_, _, h⟩
          · cases h
          · exact base_injective h ▸ hc'
          · cases h
        exact hcWc hcW
      | dup c =>
        have hcW : c ∈ W := by
          rcases hzU with (⟨_, _, h⟩ | ⟨_, _, h⟩) | ⟨c', hc', h⟩
          · cases h
          · cases h
          · exact dup_injective h ▸ hc'
        have hcWc : c ∈ Wᶜ := by
          rcases hzV with (⟨_, _, h⟩ | ⟨_, _, h⟩) | ⟨c', hc', h⟩
          · cases h
          · cases h
          · exact dup_injective h ▸ hc'
        exact hcWc hcW
    · -- All points of `S` share the same Cantor coordinate `c₀`, so `S = {base c₀, dup c₀}`.
      push Not at hcoord
      let c₀ := coord x
      have hall : ∀ z ∈ S, z = base c₀ ∨ z = dup c₀ := fun z hzS ↦ by
        have heq := hcoord z hzS x hxS
        cases z with
        | core p => exact (hcore p hzS).elim
        | base c => exact Or.inl (congrArg base heq)
        | dup c => exact Or.inr (congrArg dup heq)
      have hbc : base c₀ ∈ S := by
        rcases hall x hxS with hx | hx
        · exact hx ▸ hxS
        · rcases hall y hyS with hy | hy
          · exact hy ▸ hyS
          · exact (hxy (hx.trans hy.symm)).elim
      have hdc : dup c₀ ∈ S := by
        rcases hall x hxS with hx | hx
        · rcases hall y hyS with hy | hy
          · exact (hxy (hx.trans hy.symm)).elim
          · exact hy ▸ hyS
        · exact hx ▸ hxS
      let U : Set UniformUltrafilterDoubledCantor := range base
      let V : Set UniformUltrafilterDoubledCantor :=
        core '' (core ⁻¹' Sᶜ) ∪ base '' ({c₀}ᶜ) ∪ range dup
      have hUo : IsOpen U := by
        dsimp [U]; rw [← image_univ]; exact isOpen_base_image isOpen_univ
      have hVo : IsOpen V := by
        have hcoreV : core ⁻¹' V ∈ (F : Filter UniformUltrafilterOmegaOne) :=
          Filter.mem_of_superset hA fun q hq ↦ Or.inl (Or.inl ⟨q, hq, rfl⟩)
        have hbaseV : base ⁻¹' V = {c₀}ᶜ := by
          ext c; simp [V]
        refine ⟨fun _ ↦ hcoreV, by rw [hbaseV]; exact isClosed_singleton.isOpen_compl, fun c _ ↦ ?_⟩
        by_cases hcc : c = c₀
        · subst hcc
          exact ⟨Set.univ, isOpen_univ, mem_univ c₀, fun c' _ ↦ Or.inr ⟨c', rfl⟩,
            fun c' _ hne ↦ Or.inl (Or.inr ⟨c', hne, rfl⟩), hcoreV⟩
        · exact ⟨{c₀}ᶜ, isClosed_singleton.isOpen_compl, hcc, fun c' _ ↦ Or.inr ⟨c', rfl⟩,
            fun c' hc' _ ↦ Or.inl (Or.inr ⟨c', hc', rfl⟩), hcoreV⟩
      have hcov : S ⊆ U ∪ V := fun z hzS ↦ by
        rcases hall z hzS with rfl | rfl
        · exact Or.inl ⟨c₀, rfl⟩
        · exact Or.inr (Or.inr ⟨c₀, rfl⟩)
      obtain ⟨z, hzS, hzU, hzV⟩ :=
        hS U V hUo hVo hcov ⟨base c₀, hbc, ⟨c₀, rfl⟩⟩ ⟨dup c₀, hdc, Or.inr ⟨c₀, rfl⟩⟩
      rcases hall z hzS with rfl | rfl
      · rcases hzV with (⟨_, _, h⟩ | ⟨c', hc', h⟩) | ⟨_, h⟩
        · cases h
        · exact hc' (base_injective h)
        · cases h
      · obtain ⟨_, h⟩ := hzU; cases h

/-- `UniformUltrafilterDoubledCantor` is preconnected. -/
instance preconnectedSpace : PreconnectedSpace UniformUltrafilterDoubledCantor := by
  refine ⟨fun U V hUo hVo hcov ⟨x, _, hxU⟩ ⟨y, _, hyV⟩ ↦ ?_⟩
  by_contra hemp
  rw [Set.not_nonempty_iff_eq_empty] at hemp
  have hdisj : Disjoint U V := by
    rw [Set.disjoint_iff_inter_eq_empty]
    simpa [univ_inter] using hemp
  have huniv : U ∪ V = Set.univ := eq_univ_of_univ_subset hcov
  -- Both `U` and `V` are clopen, so `base ⁻¹' U` and `base ⁻¹' V` partition `ℕ → Bool`.
  -- If `U` meets `core`, then `core ⁻¹' U ∈ F`, so `V` cannot meet `core` or `dup`.
  -- Wait: then `V ⊆ range base`, so `V` is nonempty open in `range base`, hence `base c ∈ V`
  -- for some `c`. Then `dup c` must be in `U` (since `U ∪ V = univ` and `V ⊆ range base`),
  -- so `U` contains `base '' (W \ {c})` for an open `W ∋ c`, which meets `base ⁻¹' V` (Cantor
  -- set has no isolated points!), contradicting `Disjoint U V`!
  have hnot_subset_base : ∀ {A B : Set UniformUltrafilterDoubledCantor},
      IsOpen A → IsOpen B → A ∪ B = Set.univ → Disjoint A B → A.Nonempty →
      ¬(A ⊆ range base) := by
    intro A B hAo hBo hAB hdisjAB ⟨a, haA⟩ hAsub
    obtain ⟨c, rfl⟩ := hAsub haA
    have hdupB : dup c ∈ B := by
      have : dup c ∈ A ∪ B := hAB ▸ mem_univ _
      refine this.resolve_left fun h ↦ ?_
      obtain ⟨_, hc⟩ := hAsub h; cases hc
    obtain ⟨W, hWo, hcW, -, hbB, -⟩ := hBo.2.2 c hdupB
    have hU₀o : IsOpen (W ∩ base ⁻¹' A) := hWo.inter hAo.2.1
    have hcU₀ : c ∈ W ∩ base ⁻¹' A := ⟨hcW, haA⟩
    -- Cantor set `ℕ → Bool` has no isolated points, so `W ∩ base ⁻¹' A` contains `c' ≠ c`.
    obtain ⟨c', ⟨hc'W, hc'A⟩, hne⟩ : ∃ c' ∈ W ∩ base ⁻¹' A, c' ≠ c := by
      rw [isOpen_pi_iff] at hU₀o
      obtain ⟨I, u, hu, hsub⟩ := hU₀o c hcU₀
      let N : ℕ := I.sup id + 1
      have hN : N ∉ I := fun h ↦ by
        have := Finset.le_sup (f := id) h
        dsimp [id] at this; omega
      let c' : ℕ → Bool := Function.update c N (!c N)
      have hc'mem : c' ∈ W ∩ base ⁻¹' A := by
        apply hsub
        intro i hi
        have hin : i ≠ N := fun h ↦ hN (h ▸ hi)
        simpa [c', Function.update_of_ne hin] using (hu i hi).2
      have hne : c' ≠ c := fun h ↦ by
        have := congrFun h N
        simp [c'] at this
      exact ⟨c', hc'mem, hne⟩
    exact disjoint_left.mp hdisjAB hc'A (hbB c' hc'W hne)
  have hUnot : ¬(U ⊆ range base) := hnot_subset_base hUo hVo huniv hdisj ⟨x, hxU⟩
  have hVnot : ¬(V ⊆ range base) :=
    hnot_subset_base hVo hUo (union_comm U V ▸ huniv) hdisj.symm ⟨y, hyV⟩
  have hUcore : core ⁻¹' U ∈ (F : Filter UniformUltrafilterOmegaOne) := by
    obtain ⟨u, huU, hunot⟩ := Set.not_subset.mp hUnot
    cases u with
    | core p => exact hUo.1 ⟨p, huU⟩
    | base c => exact (hunot ⟨c, rfl⟩).elim
    | dup c => exact (hUo.2.2 c huU).choose_spec.2.2.2.2
  have hVcore : core ⁻¹' V ∈ (F : Filter UniformUltrafilterOmegaOne) := by
    obtain ⟨v, hvV, hvnot⟩ := Set.not_subset.mp hVnot
    cases v with
    | core p => exact hVo.1 ⟨p, hvV⟩
    | base c => exact (hvnot ⟨c, rfl⟩).elim
    | dup c => exact (hVo.2.2 c hvV).choose_spec.2.2.2.2
  obtain ⟨p, hpU, hpV⟩ := Filter.nonempty_of_mem (Filter.inter_mem hUcore hVcore)
  exact disjoint_left.mp hdisj hpU hpV

/-- `UniformUltrafilterDoubledCantor` is connected. -/
instance connectedSpace : ConnectedSpace UniformUltrafilterDoubledCantor := ⟨inferInstance⟩

/-- `UniformUltrafilterDoubledCantor` is biconnected. -/
theorem biconnectedSpace : BiconnectedSpace UniformUltrafilterDoubledCantor := by
  refine ⟨fun S T hS hT hdisj _ ↦ ?_⟩
  by_contra hnot
  push Not at hnot
  obtain ⟨p, hpS, hpT⟩ := Filter.nonempty_of_mem
    (Filter.inter_mem (mem_ultra_of_isPreconnected_nontrivial hS hnot.1)
      (mem_ultra_of_isPreconnected_nontrivial hT hnot.2))
  exact disjoint_left.mp hdisj hpS hpT

/-- Any cocountable subset of `range core` is preconnected. -/
private theorem isPreconnected_core_of_countable_compl {D : Set UniformUltrafilterDoubledCantor}
    (hD : D.Countable) : IsPreconnected (range core \ D) := by
  have hDc : core ⁻¹' Dᶜ ∈ (F : Filter UniformUltrafilterOmegaOne) :=
    UniformUltrafilterOmegaOne.mem_ultra_of_countable_compl
      (by simpa [preimage_compl] using hD.preimage core_injective)
  intro U V hUo hVo _ ⟨_, ⟨⟨p, rfl⟩, _⟩, hpU⟩ ⟨_, ⟨⟨q, rfl⟩, _⟩, hqV⟩
  have hU : core ⁻¹' U ∈ (F : Filter UniformUltrafilterOmegaOne) := hUo.1 ⟨p, hpU⟩
  have hV : core ⁻¹' V ∈ (F : Filter UniformUltrafilterOmegaOne) := hVo.1 ⟨q, hqV⟩
  obtain ⟨r, ⟨hrU, hrV⟩, hrDc⟩ :=
    Filter.nonempty_of_mem (Filter.inter_mem (Filter.inter_mem hU hV) hDc)
  exact ⟨core r, ⟨⟨r, rfl⟩, hrDc⟩, hrU, hrV⟩

/-- `UniformUltrafilterDoubledCantor` has no countable dispersion set (hence also no dispersion
point). -/
theorem not_hasCountableDispersionSet :
    ¬HasCountableDispersionSet UniformUltrafilterDoubledCantor := by
  rintro ⟨D, hDcnt, hDtd⟩
  have hpc : IsPreconnected (range core \ D) := isPreconnected_core_of_countable_compl hDcnt
  have hsub : range core \ D ⊆ Dᶜ := fun _ hx ↦ hx.2
  have hDc : core ⁻¹' Dᶜ ∈ (F : Filter UniformUltrafilterOmegaOne) :=
    UniformUltrafilterOmegaOne.mem_ultra_of_countable_compl
      (by simpa [preimage_compl] using hDcnt.preimage core_injective)
  obtain ⟨p, hp⟩ := Filter.nonempty_of_mem hDc
  have hDc' : core ⁻¹' (insert (core p) D)ᶜ ∈ (F : Filter UniformUltrafilterOmegaOne) :=
    UniformUltrafilterOmegaOne.mem_ultra_of_countable_compl
      (by simpa [preimage_compl] using (hDcnt.insert (core p)).preimage core_injective)
  obtain ⟨q, hq⟩ := Filter.nonempty_of_mem hDc'
  have hne : core p ≠ core q := fun h ↦ hq (Or.inl h.symm)
  have hss : (range core \ D).Subsingleton := hDtd (range core \ D) hsub hpc
  exact hne (hss ⟨⟨p, rfl⟩, hp⟩ ⟨⟨q, rfl⟩, fun h ↦ hq (Or.inr h)⟩)

/-- `UniformUltrafilterDoubledCantor` has no dispersion point. -/
theorem not_hasDispersionPoint : ¬HasDispersionPoint UniformUltrafilterDoubledCantor := by
  intro ⟨p, hp⟩
  exact not_hasCountableDispersionSet ⟨{p}, countable_singleton p, hp⟩

/-- `UniformUltrafilterDoubledCantor` is not Hausdorff. -/
theorem not_t2Space : ¬T2Space UniformUltrafilterDoubledCantor := by
  intro _
  obtain ⟨U, V, hUo, hVo, h0, h1, hdisj⟩ :=
    t2_separation (show (core (⊥, 0) : UniformUltrafilterDoubledCantor) ≠ core (⊥, 1) from
      fun h ↦ by cases h)
  obtain ⟨p, hpU, hpV⟩ :=
    Filter.nonempty_of_mem (Filter.inter_mem (hUo.1 ⟨(⊥, 0), h0⟩) (hVo.1 ⟨(⊥, 1), h1⟩))
  exact disjoint_left.mp hdisj hpU hpV

/-- `UniformUltrafilterDoubledCantor` is not separable. -/
theorem not_separableSpace : ¬SeparableSpace UniformUltrafilterDoubledCantor := by
  intro ⟨D, hDcnt, hDdense⟩
  have hDc : core ⁻¹' Dᶜ ∈ (F : Filter UniformUltrafilterOmegaOne) :=
    UniformUltrafilterOmegaOne.mem_ultra_of_countable_compl
      (by simpa [preimage_compl] using hDcnt.preimage core_injective)
  obtain ⟨p, hp⟩ := Filter.nonempty_of_mem hDc
  obtain ⟨_, hxD, ⟨q, hqDc, rfl⟩⟩ :=
    hDdense.exists_mem_open (isOpen_core_image hDc) ⟨core p, p, hp, rfl⟩
  exact hqDc hxD

/-- `UniformUltrafilterDoubledCantor` is not first-countable. -/
theorem not_firstCountableTopology : ¬FirstCountableTopology UniformUltrafilterDoubledCantor := by
  intro hfc
  obtain ⟨B, hB⟩ := Filter.exists_antitone_basis (𝓝 (core (⊥, 0)))
  have hne : ∀ n : ℕ, ∃ p : UniformUltrafilterOmegaOne, p ≠ (⊥, 0) ∧ core p ∈ B n := by
    intro n
    have hbmem : B n ∈ 𝓝 (core (⊥, 0)) := hB.mem n
    obtain ⟨W, hWb, hWo, h0W⟩ := mem_nhds_iff.mp hbmem
    have hW : core ⁻¹' W ∈ (F : Filter UniformUltrafilterOmegaOne) := hWo.1 ⟨(⊥, 0), h0W⟩
    have hne0 : ({(⊥, 0)}ᶜ : Set UniformUltrafilterOmegaOne) ∈
        (F : Filter UniformUltrafilterOmegaOne) :=
      UniformUltrafilterOmegaOne.mem_ultra_of_countable_compl
        (by rw [compl_compl]; exact countable_singleton _)
    obtain ⟨p, hpW, hp0⟩ := Filter.nonempty_of_mem (Filter.inter_mem hW hne0)
    exact ⟨p, hp0, hWb hpW⟩
  choose f hfne hfmem using hne
  have hfcnt : (range f).Countable := countable_range f
  have hVmem : (range f)ᶜ ∈ (F : Filter UniformUltrafilterOmegaOne) :=
    UniformUltrafilterOmegaOne.mem_ultra_of_countable_compl (by simpa using hfcnt)
  have h0V : (⊥, 0) ∈ (range f)ᶜ := fun ⟨n, hn⟩ ↦ hfne n hn
  have hVnhds : core '' (range f)ᶜ ∈ 𝓝 (core (⊥, 0)) :=
    (isOpen_core_image hVmem).mem_nhds ⟨(⊥, 0), h0V, rfl⟩
  obtain ⟨n, hnsub⟩ := hB.mem_iff.mp hVnhds
  obtain ⟨q, hq, hqf⟩ := hnsub (hfmem n)
  exact hq ⟨n, core_injective hqf.symm⟩

/-- For each `α : OmegaOne`, the open set containing `core (α, 0)` and all of
`core '' {x | 1 ≤ x.2} ∪ range base ∪ range dup`. -/
private def coverSet (α : OmegaOne) : Set UniformUltrafilterDoubledCantor :=
  insert (core (α, 0)) (core '' {x : UniformUltrafilterOmegaOne | 1 ≤ x.2} ∪ range base ∪ range dup)

private theorem isOpen_coverSet (α : OmegaOne) : IsOpen (coverSet α) := by
  have hcore : core ⁻¹' coverSet α ∈ (F : Filter UniformUltrafilterOmegaOne) :=
    Filter.mem_of_superset (UniformUltrafilterOmegaOne.tail_mem_ultra 1) fun y hy ↦
      Or.inr (Or.inl (Or.inl ⟨y, hy, rfl⟩))
  have hbase : base ⁻¹' coverSet α = Set.univ := by
    ext c; simp [coverSet]
  refine ⟨fun _ ↦ hcore, hbase ▸ isOpen_univ, fun c _ ↦
    ⟨Set.univ, isOpen_univ, mem_univ c, fun c' _ ↦ Or.inr (Or.inr ⟨c', rfl⟩),
      fun c' _ _ ↦ Or.inr (Or.inl (Or.inr ⟨c', rfl⟩)), hcore⟩⟩

private theorem iUnion_coverSet : ⋃ α : OmegaOne, coverSet α = Set.univ := by
  ext x
  simp only [mem_iUnion, mem_univ, iff_true]
  cases x with
  | core p =>
    rcases p with ⟨α, n⟩
    rcases n with _ | n
    · exact ⟨α, Or.inl rfl⟩
    · exact ⟨⊥, Or.inr (Or.inl (Or.inl ⟨(α, n + 1), Nat.succ_le_succ (Nat.zero_le n), rfl⟩))⟩
  | base c => exact ⟨⊥, Or.inr (Or.inl (Or.inr ⟨c, rfl⟩))⟩
  | dup c => exact ⟨⊥, Or.inr (Or.inr ⟨c, rfl⟩)⟩

private theorem mem_coverSet_iff_zero {α β : OmegaOne} :
    core (β, 0) ∈ coverSet α ↔ β = α := by
  constructor
  · rintro (h | ((⟨y, hy, h⟩ | ⟨_, h⟩) | ⟨_, h⟩))
    · exact congrArg Prod.fst (core_injective h)
    · have hy0 := congrArg Prod.snd (core_injective h)
      dsimp at hy hy0; omega
    · cases h
    · cases h
  · rintro rfl; exact Or.inl rfl

/-- `UniformUltrafilterDoubledCantor` is not Lindelöf. -/
theorem not_lindelofSpace : ¬LindelofSpace UniformUltrafilterDoubledCantor := by
  intro hl
  obtain ⟨t, htcnt, htcov⟩ :=
    hl.isLindelof_univ.elim_countable_subcover coverSet isOpen_coverSet (by rw [iUnion_coverSet])
  have huniv : t = Set.univ := by
    ext α
    simp only [mem_univ, iff_true]
    have hmem : core (α, 0) ∈ ⋃ β ∈ t, coverSet β := htcov (mem_univ _)
    simp only [mem_iUnion, exists_prop] at hmem
    obtain ⟨β, hβt, hαβ⟩ := hmem
    exact (mem_coverSet_iff_zero.mp hαβ) ▸ hβt
  have hcnt : Countable OmegaOne := Set.countable_univ_iff.mp (huniv ▸ htcnt)
  have hlt : ℵ₀ < #OmegaOne := by
    rw [OrdinalCardinalities.omegaOne]; exact aleph0_lt_aleph_one
  exact hlt.not_ge (Cardinal.mk_le_aleph0_iff.mpr hcnt)

/-- `UniformUltrafilterDoubledCantor` is not paracompact. -/
theorem not_paracompactSpace : ¬ParacompactSpace UniformUltrafilterDoubledCantor := by
  intro hp
  obtain ⟨ι, v, hvo, hvcov, hvlf, hvref⟩ :=
    hp.locallyFinite_refinement OmegaOne coverSet isOpen_coverSet iUnion_coverSet
  -- Every `core (α, 0)` belongs to some `v (g α)` which must refine `coverSet α`.
  have hchoose : ∀ α : OmegaOne, ∃ i : ι, core (α, 0) ∈ v i ∧ v i ⊆ coverSet α := by
    intro α
    have hmem : core (α, 0) ∈ ⋃ i, v i := hvcov ▸ mem_univ _
    obtain ⟨i, hi⟩ := mem_iUnion.mp hmem
    obtain ⟨β, hβ⟩ := hvref i
    have hαβ : α = β := mem_coverSet_iff_zero.mp (hβ hi)
    exact ⟨i, hi, hαβ ▸ hβ⟩
  choose g hgmem hgsub using hchoose
  have hginj : Function.Injective g := by
    intro α β h
    have h1 : core (α, 0) ∈ coverSet β := hgsub β (h ▸ hgmem α)
    exact mem_coverSet_iff_zero.mp h1
  -- Local finiteness at `core (⊥, 1)` fails because every `v (g α)` meets every neighborhood of
  -- `core (⊥, 1)` (both have `core`-trace in `F`).
  obtain ⟨W, hWnhds, hWfin⟩ := hvlf (core (⊥, 1))
  obtain ⟨U, hUW, hUo, h1U⟩ := mem_nhds_iff.mp hWnhds
  have hUcore : core ⁻¹' U ∈ (F : Filter UniformUltrafilterOmegaOne) := hUo.1 ⟨(⊥, 1), h1U⟩
  have hmeet : ∀ α : OmegaOne, (v (g α) ∩ W).Nonempty := fun α ↦ by
    have hvcore : core ⁻¹' (v (g α)) ∈ (F : Filter UniformUltrafilterOmegaOne) :=
      (hvo (g α)).1 ⟨(α, 0), hgmem α⟩
    obtain ⟨p, hpv, hpU⟩ := Filter.nonempty_of_mem (Filter.inter_mem hvcore hUcore)
    exact ⟨core p, hpv, hUW hpU⟩
  have hfin : (Set.univ : Set OmegaOne).Finite := by
    have hsub : range g ⊆ {i : ι | (v i ∩ W).Nonempty} := by
      rintro _ ⟨α, rfl⟩; exact hmeet α
    have hpre : g ⁻¹' range g = Set.univ := preimage_range g
    rw [← hpre]
    exact (hWfin.subset hsub).preimage hginj.injOn
  have hcnt : Countable OmegaOne := Set.countable_univ_iff.mp hfin.countable
  have hlt : ℵ₀ < #OmegaOne := by
    rw [OrdinalCardinalities.omegaOne]; exact aleph0_lt_aleph_one
  exact hlt.not_ge (Cardinal.mk_le_aleph0_iff.mpr hcnt)

/-- `UniformUltrafilterDoubledCantor` is not $\sigma$-compact. -/
theorem not_sigmaCompactSpace : ¬SigmaCompactSpace UniformUltrafilterDoubledCantor := by
  intro hsc
  -- The closed discrete subset `D = {core (α, 0) | α : OmegaOne}` meets each compact set in a
  -- finite set.
  let D : Set UniformUltrafilterDoubledCantor := range fun α : OmegaOne ↦ core (α, 0)
  have hfin_inter : ∀ K : Set UniformUltrafilterDoubledCantor, IsCompact K → (K ∩ D).Finite := by
    intro K hK
    obtain ⟨t, ht⟩ := hK.elim_finite_subcover coverSet isOpen_coverSet
      (by rw [iUnion_coverSet]; exact subset_univ _)
    have hsub : K ∩ D ⊆ (fun α : OmegaOne ↦ core (α, 0)) '' (t : Set OmegaOne) := by
      rintro _ ⟨hxK, ⟨α, rfl⟩⟩
      have hmem := ht hxK
      simp only [mem_iUnion, exists_prop] at hmem
      obtain ⟨β, hβt, hαβ⟩ := hmem
      exact ⟨α, (mem_coverSet_iff_zero.mp hαβ) ▸ hβt, rfl⟩
    exact (t.finite_toSet.image _).subset hsub
  have hDcnt : D.Countable := by
    have hD_eq : D = ⋃ n : ℕ, compactCovering UniformUltrafilterDoubledCantor n ∩ D := by
      rw [← iUnion_inter, iUnion_compactCovering, univ_inter]
    rw [hD_eq]
    exact countable_iUnion fun n ↦
      (hfin_inter _ (isCompact_compactCovering UniformUltrafilterDoubledCantor n)).countable
  have hcnt : Countable OmegaOne := by
    have hinj : Function.Injective (fun α : OmegaOne ↦ core (α, 0)) :=
      fun _ _ h ↦ congrArg Prod.fst (core_injective h)
    exact Set.countable_univ_iff.mp (by
      have hpre : (fun α : OmegaOne ↦ core (α, 0)) ⁻¹' D = Set.univ := preimage_range _
      rw [← hpre]; exact hDcnt.preimage hinj)
  have hlt : ℵ₀ < #OmegaOne := by
    rw [OrdinalCardinalities.omegaOne]; exact aleph0_lt_aleph_one
  exact hlt.not_ge (Cardinal.mk_le_aleph0_iff.mpr hcnt)

/-- `UniformUltrafilterDoubledCantor` is not Baire. -/
theorem not_baireSpace : ¬BaireSpace UniformUltrafilterDoubledCantor := by
  intro hb
  let D : ℕ → Set UniformUltrafilterDoubledCantor := fun n ↦
    core '' {x : UniformUltrafilterOmegaOne | n ≤ x.2} ∪ range base ∪ range dup
  have hDo : ∀ n, IsOpen (D n) := fun n ↦ by
    have hcore : core ⁻¹' D n ∈ (F : Filter UniformUltrafilterOmegaOne) :=
      Filter.mem_of_superset (UniformUltrafilterOmegaOne.tail_mem_ultra n) fun y hy ↦
        Or.inl (Or.inl ⟨y, hy, rfl⟩)
    have hbase : base ⁻¹' D n = Set.univ := by ext c; simp [D]
    refine ⟨fun _ ↦ hcore, hbase ▸ isOpen_univ, fun c _ ↦
      ⟨Set.univ, isOpen_univ, mem_univ c, fun c' _ ↦ Or.inr ⟨c', rfl⟩,
        fun c' _ _ ↦ Or.inl (Or.inr ⟨c', rfl⟩), hcore⟩⟩
  have hDdense : ∀ n, Dense (D n) := fun n ↦ by
    rw [dense_iff_inter_open]
    intro U hUo ⟨x, hxU⟩
    cases x with
    | core p =>
      have hU : core ⁻¹' U ∈ (F : Filter UniformUltrafilterOmegaOne) := hUo.1 ⟨p, hxU⟩
      obtain ⟨q, hqU, hqn⟩ :=
        Filter.nonempty_of_mem (Filter.inter_mem hU (UniformUltrafilterOmegaOne.tail_mem_ultra n))
      exact ⟨core q, hqU, Or.inl (Or.inl ⟨q, hqn, rfl⟩)⟩
    | base c => exact ⟨base c, hxU, Or.inl (Or.inr ⟨c, rfl⟩)⟩
    | dup c => exact ⟨dup c, hxU, Or.inr ⟨c, rfl⟩⟩
  have hdense : Dense (⋂ n : ℕ, D n) := hb.baire_property D hDo hDdense
  obtain ⟨z, hzI, hzU⟩ := hdense.exists_mem_open (isOpen_core_image Filter.univ_mem)
    ⟨core (⊥, 0), (⊥, 0), trivial, rfl⟩
  obtain ⟨p, -, rfl⟩ := hzU
  have hp := mem_iInter.mp hzI (p.2 + 1)
  rcases hp with (⟨q, hq, hqp⟩ | ⟨_, h⟩) | ⟨_, h⟩
  · have hqeq := congrArg Prod.snd (core_injective hqp)
    dsimp at hq hqeq; omega
  · cases h
  · cases h

/-- `UniformUltrafilterDoubledCantor` is not locally connected. -/
theorem not_locallyConnectedSpace : ¬LocallyConnectedSpace UniformUltrafilterDoubledCantor := by
  intro hlc
  let c₀ : ℕ → Bool := fun _ ↦ false
  have hnhds : range base ∈ 𝓝 (base c₀) :=
    (by rw [← image_univ]; exact isOpen_base_image isOpen_univ : IsOpen (range base)).mem_nhds
      ⟨c₀, rfl⟩
  obtain ⟨V, hVnhds, hVpc, hVsub⟩ :=
    locallyConnectedSpace_iff_connected_subsets.mp hlc (base c₀) (range base) hnhds
  obtain ⟨U, hUV, hUo, hc₀U⟩ := mem_nhds_iff.mp hVnhds
  have hUbase : IsOpen (base ⁻¹' U) := hUo.2.1
  rw [isOpen_pi_iff] at hUbase
  obtain ⟨I, u, hu, hsub⟩ := hUbase c₀ hc₀U
  let N : ℕ := I.sup id + 1
  have hN : N ∉ I := fun h ↦ by
    have := Finset.le_sup (f := id) h
    dsimp [id] at this; omega
  let c₁ : ℕ → Bool := Function.update c₀ N true
  have hc₁U : base c₁ ∈ U := by
    apply hsub
    intro i hi
    have hin : i ≠ N := fun h ↦ hN (h ▸ hi)
    simpa [c₁, Function.update_of_ne hin] using (hu i hi).2
  let W₀ : Set (ℕ → Bool) := (fun c : ℕ → Bool ↦ c N) ⁻¹' {false}
  let W₁ : Set (ℕ → Bool) := (fun c : ℕ → Bool ↦ c N) ⁻¹' {true}
  have hW₀o : IsOpen (base '' W₀) :=
    isOpen_base_image ((isOpen_discrete {false}).preimage (continuous_apply N))
  have hW₁o : IsOpen (base '' W₁) :=
    isOpen_base_image ((isOpen_discrete {true}).preimage (continuous_apply N))
  have hcov : V ⊆ base '' W₀ ∪ base '' W₁ := fun z hzV ↦ by
    obtain ⟨c, rfl⟩ := hVsub hzV
    cases hc : c N
    · exact Or.inl ⟨c, hc, rfl⟩
    · exact Or.inr ⟨c, hc, rfl⟩
  obtain ⟨_, _, ⟨c, hc0, rfl⟩, ⟨c', hc1, hcc'⟩⟩ :=
    hVpc (base '' W₀) (base '' W₁) hW₀o hW₁o hcov
      ⟨base c₀, hUV hc₀U, ⟨c₀, rfl, rfl⟩⟩
      ⟨base c₁, hUV hc₁U, ⟨c₁, by simp [W₁, c₁], rfl⟩⟩
  have heq : c' = c := base_injective hcc'
  rw [heq] at hc1
  exact Bool.false_ne_true (hc0.symm.trans hc1)

/-- `UniformUltrafilterDoubledCantor` is not homogeneous. -/
theorem not_homogeneousSpace : ¬HomogeneousSpace UniformUltrafilterDoubledCantor := by
  intro hhom
  obtain ⟨h, hh⟩ := hhom.out (base fun _ ↦ false) (core (⊥, 0))
  let U : Set UniformUltrafilterDoubledCantor := h '' range base
  have hUo : IsOpen U :=
    h.isOpenMap _ (by rw [← image_univ]; exact isOpen_base_image isOpen_univ)
  have h0U : core (⊥, 0) ∈ U := ⟨base fun _ ↦ false, ⟨_, rfl⟩, hh⟩
  have hUcore : core ⁻¹' U ∈ (F : Filter UniformUltrafilterOmegaOne) := hUo.1 ⟨(⊥, 0), h0U⟩
  have hne0 : ({(⊥, 0)}ᶜ : Set UniformUltrafilterOmegaOne) ∈
      (F : Filter UniformUltrafilterOmegaOne) :=
    UniformUltrafilterOmegaOne.mem_ultra_of_countable_compl
      (by rw [compl_compl]; exact countable_singleton _)
  obtain ⟨p, hpU, hp0⟩ := Filter.nonempty_of_mem (Filter.inter_mem hUcore hne0)
  have h0b : h.symm (core (⊥, 0)) ∈ range base := by
    obtain ⟨b, hb, hbe⟩ := h0U; rwa [← hbe, h.symm_apply_apply]
  have hpb : h.symm (core p) ∈ range base := by
    obtain ⟨b, hb, hbe⟩ := hpU; rwa [← hbe, h.symm_apply_apply]
  obtain ⟨c₀, hc₀⟩ := h0b
  obtain ⟨c₁, hc₁⟩ := hpb
  have hcne : c₀ ≠ c₁ := fun hceq ↦ by
    have : h.symm (core (⊥, 0)) = h.symm (core p) := hc₀.symm.trans (hceq ▸ hc₁)
    exact hp0 (core_injective (h.symm.injective this)).symm
  obtain ⟨A, B, hAo, hBo, hc₀A, hc₁B, hABdisj⟩ := t2_separation hcne
  let UA := h '' (base '' A)
  let UB := h '' (base '' B)
  have hUAo : IsOpen UA := h.isOpenMap _ (isOpen_base_image hAo)
  have hUBo : IsOpen UB := h.isOpenMap _ (isOpen_base_image hBo)
  have h0UA : core (⊥, 0) ∈ UA :=
    ⟨base c₀, ⟨c₀, hc₀A, rfl⟩, by rw [hc₀, h.apply_symm_apply]⟩
  have hpUB : core p ∈ UB :=
    ⟨base c₁, ⟨c₁, hc₁B, rfl⟩, by rw [hc₁, h.apply_symm_apply]⟩
  obtain ⟨q, hqA, hqB⟩ :=
    Filter.nonempty_of_mem (Filter.inter_mem (hUAo.1 ⟨(⊥, 0), h0UA⟩) (hUBo.1 ⟨p, hpUB⟩))
  obtain ⟨_, ⟨a, haA, rfl⟩, hqa⟩ := hqA
  obtain ⟨_, ⟨b, hbB, rfl⟩, hqb⟩ := hqB
  have hab : a = b := base_injective (h.injective (hqa.trans hqb.symm))
  exact disjoint_left.mp hABdisj haA (hab ▸ hbB)

end UniformUltrafilterDoubledCantor

end TopologyByExample

end

end _Consolidated_008
