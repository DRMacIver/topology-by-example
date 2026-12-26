/-
Copyright (c) 2026 Evgenii Pavlov. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Evgenii Pavlov
-/
module

public import TopologyByExample.OpenProblems.Resolved.CpBranchDomain
public import TopologyByExample.OpenProblems.Resolved.CpBranchParameters

/-!
# A uniformly dense Lindelöf family of functions on the tree

Outside finitely many branches use a fixed real value. Each listed branch
carries a sequence of real values and a value at its marker. If the marker
belongs to that layer, require that the sequence be eventually equal to
the marker value. Overlaps use a fixed choice of one of the listed branches.

This file was written by Codex (OpenAI's GPT-6 model) working under the direction
of Evgenii Pavlov.
-/

public section

noncomputable section

open Set Topology Filter

namespace TopologyByExample.OpenProblems.Resolved.CpBranches

open X TkachukCpOpenProblems

variable {c : Branch → ℕ} {n : ℕ}

private abbrev P (n : ℕ) := ℝ × (Fin n → Branch) × (Fin n → ℕ → ℝ) × (Fin n → ℝ)

private def v (i : Fin n) (p : P n) := p.2.1 i

private theorem cv (i : Fin n) : Continuous (v i) := by unfold v; fun_prop

private def E (i : Fin n) (m : ℕ) := {p : P n | ∀ l ≥ m, p.2.2.1 i l = p.2.2.2 i}

private theorem closed_E (i : Fin n) (m : ℕ) : IsClosed (E i m) := by
  simp only [E, ofPred_forall]
  exact isClosed_iInter fun _ ↦ isClosed_iInter fun _ ↦ isClosed_eq (by fun_prop) (by fun_prop)

private def matchesAt (k : Fin n → ℕ) (p : P n) (x : X c) :=
  {i : Fin n | On (k i) (v i p) x}

private def read (p : P n) (x : X c) (i : Fin n) : ℝ :=
  match x with
  | tip => p.1
  | mark _ => p.2.2.2 i
  | node _ l _ => p.2.2.1 i l

private def selectValue (x : X c) (S : Set (Fin n)) (p : P n) : ℝ := by
  classical
  exact if h : S.Nonempty then read p x h.choose else p.1

private def assemble (k : Fin n → ℕ) (p : P n) (x : X c) : ℝ :=
  selectValue x (matchesAt k p x) p

private theorem at_tip (k : Fin n → ℕ) (p : P n) :
    assemble k p (tip : X c) = p.1 := by
  unfold assemble selectValue
  split_ifs <;> rfl

private theorem continuous_assemble (k : Fin n → ℕ) (p : P n) (hp : Valid c v k E p) :
    Continuous (assemble k p : X c → ℝ) := by
  classical
  apply continuous_iff.mpr
  constructor
  · intro a
    let z := fun l ↦ (node (c a) l (pref a l) : X c)
    let S := matchesAt k p (mark a : X c)
    have hmatch : ∀ᶠ l in atTop, matchesAt k p (z l) = S := by
      have he : ∀ᶠ l in atTop, ∀ i : Fin n, pref a l = pref (v i p) l ↔ a = v i p :=
        eventually_all.mpr (fun i ↦ eventually_pref a _)
      filter_upwards [he] with l hl
      ext i
      simp only [matchesAt, S, z, mem_ofPred_eq, On, hl]
    apply tendsto_const_nhds.congr'
    change ∀ᶠ l in atTop, selectValue (mark a : X c) S p =
      selectValue (z l) (matchesAt k p (z l)) p
    by_cases h : S.Nonempty
    · have hi : c a = k h.choose ∧ a = v h.choose p := h.choose_spec
      obtain ⟨m, hm⟩ := hp h.choose (by rw [← hi.2, hi.1])
      filter_upwards [hmatch, eventually_ge_atTop m] with l hl hml
      simp only [hl, selectValue, dite_eq_left h, read, z]
      exact (hm l hml).symm
    · filter_upwards [hmatch] with l hl
      simp only [hl, selectValue, dite_eq_right h]
  · intro ε hε
    refine ⟨range (fun i ↦ (k i, v i p)), finite_range _, fun x hx ↦ ?_⟩
    have h : ¬(matchesAt k p x).Nonempty := fun ⟨i, hi⟩ ↦ hx _ (mem_range_self i) hi
    rw [at_tip]
    unfold assemble selectValue
    rw [dite_eq_right h, sub_self, abs_zero]
    exact hε

private theorem continuous_select (x : X c) (S : Set (Fin n)) :
    Continuous (selectValue x S) := by
  classical
  unfold selectValue
  by_cases h : S.Nonempty
  · simp only [dite_eq_left h]
    cases x <;> unfold read <;> fun_prop
  · simp only [dite_eq_right h]
    exact continuous_fst

private theorem continuous_parameters (k : Fin n → ℕ) (p : P n) :
    ContinuousWithinAt (assemble k : P n → X c → ℝ)
      {q | ∀ i, c (v i p) = k i → v i q = v i p} p := by
  classical
  let W := {q | ∀ i, c (v i p) = k i → v i q = v i p}
  refine continuousWithinAt_pi.mpr fun x ↦ ?_
  have step (i : Fin n) :
      ∀ᶠ q in 𝓝[W] p, On (k i) (v i q) x ↔ On (k i) (v i p) x := by
    cases x with
    | tip => simp [On]
    | mark a =>
      by_cases h : a = v i p
      · by_cases he : c a = k i
        · filter_upwards [self_mem_nhdsWithin] with q hq
          rw [hq i (h ▸ he)]
        · simp [On, he]
      · have he : ∀ᶠ q in 𝓝[W] p, v i q ≠ a :=
          (cv i).continuousWithinAt (isClosed_singleton.isOpen_compl.mem_nhds (Ne.symm h))
        filter_upwards [he] with q hq
        simp [On, h, Ne.symm hq]
    | node j l s =>
      have he : Continuous (fun q ↦ pref (v i q) l) :=
        continuous_pi fun t ↦ (continuous_apply t.val).comp (cv i)
      have hh : ∀ᶠ q in 𝓝[W] p, pref (v i q) l = pref (v i p) l :=
        he.continuousWithinAt ((isOpen_discrete {pref (v i p) l}).mem_nhds rfl)
      filter_upwards [hh] with q hq
      simp only [On, hq]
  refine (continuous_select x (matchesAt k p x)).continuousWithinAt.congr_of_eventuallyEq ?_ rfl
  filter_upwards [eventually_all.mpr step] with q hq
  have he : matchesAt k q x = matchesAt k p x := Set.ext fun i ↦ hq i
  exact congrArg (fun S ↦ selectValue x S q) he

private def family (c : Branch → ℕ) : Set (X c → ℝ) :=
  ⋃ n : ℕ, ⋃ k : Fin n → ℕ, assemble k '' {p | Valid c v k E p}

/-- Functions given by admissible finite lists of branches. -/
def Y (c : Branch → ℕ) : Set (CpSpace (X c)) :=
  Subtype.val ⁻¹' family c

/-- The parameter theorem applies to each list of layers. -/
theorem lindelof (hc : Good c) : LindelofSpace (Y c) := by
  have hi : IsInducing (Subtype.val : CpSpace (X c) → X c → ℝ) := ⟨rfl⟩
  have hs : family c ⊆ range (Subtype.val : CpSpace (X c) → X c → ℝ) := by
    intro f hf
    obtain ⟨n, k, p, hp, rfl⟩ := mem_iUnion₂.mp hf
    exact ⟨⟨_, continuous_assemble k p hp⟩, rfl⟩
  apply isLindelof_iff_lindelofSpace.mp
  apply hi.isLindelof_iff.mpr
  have he : (Subtype.val : CpSpace (X c) → X c → ℝ) '' Y c = family c :=
    image_preimage_eq_of_subset hs
  rw [he]
  refine isLindelof_iUnion fun n ↦ isLindelof_iUnion fun k ↦ ?_
  have : PolishSpace (P n) := {}
  exact parameters hc v cv k E closed_E (assemble k) (continuous_parameters k)

private theorem approx (f : CpSpace (X c)) (r : ℝ) (hr : 0 < r) :
    ∃ y ∈ Y c, ∀ x, |y.val x - f.val x| < r := by
  classical
  obtain ⟨H, hH, hout⟩ := (continuous_iff.mp f.property).2 r hr
  have : Fintype H := hH.fintype
  let n := Fintype.card H
  let e : Fin n ≃ H := (Fintype.equivFin H).symm
  let k (i : Fin n) := (e i).val.1
  let a (i : Fin n) := (e i).val.2
  let t (i : Fin n) := f.val (mark (a i))
  let u (i : Fin n) (l : ℕ) := f.val (node (k i) l (pref (a i) l))
  have step (i : Fin n) : ∃ m : ℕ, c (a i) = k i →
      ∀ l ≥ m, |u i l - t i| < r := by
    by_cases h : c (a i) = k i
    · have ht := (continuous_iff.mp f.property).1 (a i)
      rw [h] at ht
      obtain ⟨m, hm⟩ := eventually_atTop.mp (Metric.tendsto_nhds.mp ht r hr)
      exact ⟨m, fun _ l hl ↦ by simpa only [Real.dist_eq] using hm l hl⟩
    exact ⟨0, fun h' ↦ (h h').elim⟩
  choose m hm using step
  let w (i : Fin n) (l : ℕ) := if c (a i) = k i ∧ m i ≤ l then t i else u i l
  let p : P n := (f.val tip, a, w, t)
  have hp : Valid c v k E p := by
    intro i hi
    change c (a i) = k i at hi
    exact ⟨m i, fun l hl ↦ show w i l = t i from ite_eq_left ⟨hi, hl⟩⟩
  refine ⟨⟨_, continuous_assemble k p hp⟩, mem_iUnion₂.mpr ⟨n, k, p, hp, rfl⟩, fun x ↦ ?_⟩
  change |selectValue x (matchesAt k p x) p - f.val x| < r
  unfold selectValue
  split_ifs with h
  · let i := h.choose
    have hi : On (k i) (a i) x := h.choose_spec
    change |read p x i - f.val x| < r
    cases x with
    | tip => exact hi.elim
    | mark b =>
      have he : b = a i := hi.2
      rw [he]
      change |t i - t i| < r
      simpa using hr
    | node j l s =>
      have hj : j = k i := hi.1
      have hs : s = pref (a i) l := hi.2
      rw [hj, hs]
      change |w i l - u i l| < r
      unfold w
      split_ifs with hh
      · rw [abs_sub_comm]
        exact hm i hh.1 l hh.2
      · simpa using hr
  · rw [abs_sub_comm]
    refine hout x fun b hb hbx ↦ h ?_
    obtain ⟨i, hi⟩ := e.surjective ⟨b, hb⟩
    exact ⟨i, show On (k i) (a i) x from by unfold k a; rw [hi]; exact hbx⟩

/-- Approximating at radii tending to zero witnesses uniform density. -/
theorem uniform (c : Branch → ℕ) : IsUniformlyDenseInCp (Y c) := by
  intro f
  choose y hy hu using fun n : ℕ ↦ approx f (1 / (n + 1 : ℝ)) Nat.one_div_pos_of_nat
  refine ⟨y, hy, fun ε hε ↦ ?_⟩
  obtain ⟨N, hN⟩ := eventually_atTop.mp
    ((tendsto_one_div_add_atTop_nhds_zero_nat (𝕜 := ℝ)).eventually_lt_const hε)
  exact ⟨N, fun n hn x ↦ (hu n x).trans (hN n hn)⟩

end TopologyByExample.OpenProblems.Resolved.CpBranches
