/-
Copyright (c) 2026 Evgenii Pavlov. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Evgenii Pavlov
-/
module

public import TopologyByExample.OpenProblems.Resolved.Motion
import Mathlib.Algebra.Module.Torsion.Free
import Mathlib.Data.Set.Finite.Lattice

/-!
# Encoding finite tables of affine displacements

Given a finite alphabet of possible vectors, choose a linear combination
which distinguishes all tables on a prescribed finite list of coordinates,
including an unscaled constant term. At each step only finitely many scalars
are forbidden. The last coordinate of the corresponding test vector records
the size of the table and distinguishes tests from ordinary unit vectors.

This file was written by Codex (OpenAI's GPT-6 model) working under the direction
of Evgenii Pavlov.
-/

@[expose] public noncomputable section

open Set

namespace TopologyByExample.OpenProblems.Resolved.Motion

variable {K : Type} [Field K]

/-- First coordinate beyond the support, or zero for the zero vector. -/
def rank (x : X K) : ℕ := x.support.sup (· + 1)

theorem vanish {x : X K} {n : ℕ} (h : rank x ≤ n) : x n = 0 := by
  by_contra hn
  have hi : n + 1 ≤ rank x := Finset.le_sup (f := (· + 1)) (Finsupp.mem_support_iff.mpr hn)
  omega

theorem rank_exact {x : X K} {n : ℕ} (hn : x n ≠ 0) (ht : ∀ i > n, x i = 0) :
    rank x = n + 1 := by
  refine le_antisymm (Finset.sup_le fun i hi ↦ ?_) (Finset.le_sup
    (f := (· + 1)) (Finsupp.mem_support_iff.mpr hn))
  exact Nat.succ_le_succ (le_of_not_gt fun h ↦ Finsupp.mem_support_iff.mp hi (ht i h))

/-- The translation and the first n+1 basis displacements belong to E. -/
def Fits (E : Set (X K)) (n : ℕ) (g : action K) : Prop :=
  g • (0 : X K) ∈ E ∧ ∀ i ≤ n, delta g (basis K i) ∈ E

/-- Agreement on the translation and the first n+1 basis displacements. -/
def Agree (n : ℕ) (g h : action K) : Prop :=
  g • (0 : X K) = h • (0 : X K) ∧ ∀ i ≤ n, delta g (basis K i) = delta h (basis K i)

private theorem avoid [Infinite K] {E F : Set (X K)} (he : E.Finite) (hf : F.Finite) :
    ∃ a : K, a ≠ 0 ∧ a ≠ 1 ∧ ∀ v ∈ E, ∀ w ∈ E, ∀ b ∈ F, ∀ c ∈ F,
      a • v + b = a • w + c → v = w ∧ b = c := by
  let B (v w b c : X K) := {a : K | v ≠ w ∧ a • v + b = a • w + c}
  have hs (v w b c : X K) : (B v w b c).Finite := by
    refine Set.Subsingleton.finite fun a ha d hd ↦ ?_
    have hit (t : K) (ht : t ∈ B v w b c) : t • (v - w) = c - b := by
      rw [smul_sub, sub_eq_sub_iff_add_eq_add]
      exact ht.2.trans (add_comm _ _)
    exact smul_left_injective K (sub_ne_zero.mpr ha.1) ((hit a ha).trans (hit d hd).symm)
  have hbad := he.biUnion fun v _ ↦ he.biUnion fun w _ ↦
    hf.biUnion fun b _ ↦ hf.biUnion fun c _ ↦ hs v w b c
  obtain ⟨a, ha⟩ := ((hbad.insert 1).insert 0).exists_notMem
  simp only [mem_insert_iff, not_or] at ha
  refine ⟨a, ha.1, ha.2.1, fun v hv w hw b hb c hc h ↦ ?_⟩
  have e : v = w := by
    by_contra e
    exact ha.2.2 (mem_biUnion hv (mem_biUnion hw (mem_biUnion hb (mem_biUnion hc ⟨e, h⟩))))
  exact ⟨e, add_left_cancel (e ▸ h)⟩

private def word (s : Finset ℕ) (a : ℕ → K) (v : ℕ → X K) (b : X K) : X K :=
  (∑ i ∈ s, a i • v i) + b

private theorem coding [Infinite K] {E : Set (X K)} (he : E.Finite) (s : Finset ℕ) :
    ∃ (a : ℕ → K) (F : Set (X K)), F.Finite ∧ (∀ i ∈ s, a i ≠ 0 ∧ a i ≠ 1) ∧
      (∀ b ∈ E, ∀ v : ℕ → X K, (∀ i ∈ s, v i ∈ E) → word s a v b ∈ F) ∧
      ∀ b ∈ E, ∀ c ∈ E, ∀ v w : ℕ → X K,
        (∀ i ∈ s, v i ∈ E) → (∀ i ∈ s, w i ∈ E) →
        word s a v b = word s a w c → b = c ∧ ∀ i ∈ s, v i = w i := by
  classical
  induction s using Finset.induction_on with
  | empty =>
    refine ⟨fun _ ↦ 0, E, he, ?_, ?_, ?_⟩ <;> simp [word]
  | @insert i s hi ih =>
    obtain ⟨a, F, hf, ha, hF, hinj⟩ := ih
    obtain ⟨t, ht, ht', hsep⟩ := avoid he hf
    let d := Function.update a i t
    have hw (v : ℕ → X K) (b : X K) :
        word (insert i s) d v b = t • v i + word s a v b := by
      have eq : ∑ j ∈ s, d j • v j = ∑ j ∈ s, a j • v j := by
        refine Finset.sum_congr rfl fun j hj ↦ ?_
        have hn : j ≠ i := fun e ↦ hi (e ▸ hj)
        rw [show d j = a j from Function.update_of_ne hn _ _]
      rw [word, word, Finset.sum_insert hi, eq, add_assoc,
        show d i = t from Function.update_self ..]
    refine ⟨d, _, he.biUnion fun v _ ↦ hf.image (fun b ↦ t • v + b), ?_, ?_, ?_⟩
    · intro j hj
      rcases Finset.mem_insert.mp hj with rfl | h
      · simpa only [d, Function.update_self] using And.intro ht ht'
      · have hn : j ≠ i := fun e ↦ hi (e ▸ h)
        simpa only [d, Function.update_of_ne hn] using ha j h
    · intro b hb v hv
      rw [hw]
      exact mem_biUnion (hv i (Finset.mem_insert_self _ _)) (mem_image_of_mem _
        (hF b hb v (fun j hj ↦ hv j (Finset.mem_insert_of_mem hj))))
    · intro b hb c hc v w hv hw' h
      have hv' := fun j (hj : j ∈ s) ↦ hv j (Finset.mem_insert_of_mem hj)
      have hw'' := fun j (hj : j ∈ s) ↦ hw' j (Finset.mem_insert_of_mem hj)
      rw [hw, hw] at h
      obtain ⟨hi', he'⟩ := hsep _ (hv i (Finset.mem_insert_self _ _))
        _ (hw' i (Finset.mem_insert_self _ _)) _ (hF b hb v hv') _ (hF c hc w hw'') h
      obtain ⟨hbc, hmem⟩ := hinj b hb c hc v w hv' hw'' he'
      exact ⟨hbc, fun j hj ↦ (Finset.mem_insert.mp hj).elim
        (fun e ↦ e.symm ▸ hi') (hmem j)⟩

/-- An observation of one test vector recovers the finite table. -/
theorem probe [Infinite K] (n : ℕ) {E : Set (X K)} (he : E.Finite)
    (hl : ∀ x ∈ E, rank x ≤ n) :
    ∃ s : X K, (∀ g : action K, Fits E n g →
      rank (g • s) = n + 1 ∧ (g • s) n ≠ 1 ∧ (g • s) n = s n) ∧
      ∀ g h : action K, Fits E n g → Fits E n h → g • s = h • s → Agree n g h := by
  let I := Finset.range (n + 1)
  obtain ⟨a, _, _, ha, _, hinj⟩ := coding he I
  let s := ∑ i ∈ I, a i • basis K i
  let v (g : action K) (i : ℕ) := delta g (basis K i)
  let b (g : action K) := g • (0 : X K)
  have eq (g : action K) : g • s = s + word I a (v g) (b g) := by
    rw [motion, word, add_assoc]
    unfold s v b
    rw [map_sum]
    simp only [map_smul]
  have zero (g : action K) (hg : Fits E n g) (j : ℕ) (hj : n ≤ j) :
      (g • s) j = s j := by
    rw [eq, word, Finsupp.add_apply, Finsupp.add_apply,
      Finsupp.finsetSum_apply I (fun i ↦ a i • v g i)]
    have hz : ∀ i ∈ I, (a i • v g i) j = 0 := by
      intro i hi
      have hi' : i ≤ n := Nat.lt_succ_iff.mp (Finset.mem_range.mp hi)
      rw [Finsupp.smul_apply, vanish ((hl _ (hg.2 i hi')).trans hj), smul_zero]
    rw [Finset.sum_eq_zero hz, vanish ((hl _ hg.1).trans hj), zero_add, add_zero]
  refine ⟨s, fun g hg ↦ ?_, fun g h hg hh heq ↦ ?_⟩
  · have hI : n ∈ I := Finset.mem_range.mpr (Nat.lt_succ_self n)
    have hn : (g • s) n = a n := by
      rw [zero g hg n le_rfl]
      unfold s
      rw [Finsupp.finsetSum_apply, Finset.sum_eq_single_of_mem n hI]
      · simp [basis]
      · intro j _ hj
        simp only [Finsupp.smul_apply, basis, Finsupp.single_eq_of_ne hj.symm, smul_zero]
    refine ⟨rank_exact (hn ▸ (ha n hI).1) (fun j hj ↦ ?_), hn ▸ (ha n hI).2,
      zero g hg n le_rfl⟩
    rw [zero g hg j hj.le]
    unfold s
    rw [Finsupp.finsetSum_apply]
    refine Finset.sum_eq_zero fun i hi ↦ ?_
    have h : j ≠ i := ((Nat.lt_succ_iff.mp (Finset.mem_range.mp hi)).trans_lt hj).ne'
    simp only [Finsupp.smul_apply, basis, Finsupp.single_eq_of_ne h, smul_zero]
  · rw [eq, eq, add_right_inj] at heq
    obtain ⟨h0, hv⟩ := hinj _ hg.1 _ hh.1 (v g) (v h)
      (fun i hi ↦ hg.2 i (Nat.lt_succ_iff.mp (Finset.mem_range.mp hi)))
      (fun i hi ↦ hh.2 i (Nat.lt_succ_iff.mp (Finset.mem_range.mp hi))) heq
    exact ⟨h0, fun i hi ↦ hv i (Finset.mem_range.mpr (Nat.lt_succ_iff.mpr hi))⟩

end TopologyByExample.OpenProblems.Resolved.Motion
