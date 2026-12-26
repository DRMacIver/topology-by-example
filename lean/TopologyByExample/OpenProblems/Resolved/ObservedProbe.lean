/-
Copyright (c) 2026 Evgenii Pavlov. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Evgenii Pavlov
-/
module

public import TopologyByExample.OpenProblems.Resolved.ObservedMotion
import Mathlib.Algebra.Module.Torsion.Free
import Mathlib.Data.Set.Finite.Lattice
import Mathlib.Order.Filter.Finite

/-!
# Testing an uncountable direct sum by a sequence

The alphabet now bounds individual scalar coefficients, with no bound
on the real labels that can occur. One combination of the test axes
recovers the displacement table coordinate by coordinate. Its unique
highest term is on the zero-labelled axis, so the ordinary rich patterns
can use every nonzero label.

This file was written by Codex (OpenAI's GPT-6 model) working under the direction
of Evgenii Pavlov.
-/

@[expose] public noncomputable section

open Set Filter

namespace TopologyByExample.OpenProblems.Resolved.Motion.Wide

variable {K : Type} [Field K]

/-- One beyond the last occupied level, or zero for the zero vector. -/
def height (x : V I K) : ℕ := x.support.sup (fun i ↦ i.1 + 1)

theorem vanish {x : V I K} {j : I} (h : height x ≤ j.1) : x j = 0 := by
  by_contra hn
  exact (Nat.not_succ_le_self _) ((Finset.le_sup (f := fun i : I ↦ i.1 + 1)
    (Finsupp.mem_support_iff.mpr hn)).trans h)

theorem height_of_top {x : V I K} {i : I} (hi : x i ≠ 0) (ht : ∀ j : I, i.1 < j.1 → x j = 0) :
    height x = i.1 + 1 := by
  refine le_antisymm (Finset.sup_le fun j hj ↦ ?_) (Finset.le_sup
    (f := fun i : I ↦ i.1 + 1) (Finsupp.mem_support_iff.mpr hi))
  exact Nat.succ_le_succ (le_of_not_gt fun h ↦ Finsupp.mem_support_iff.mp hj (ht j h))

/-- A motion fits a table when both the shift and the tested axis displacements fit. -/
def fits (E : Set (V I K)) (n : ℕ) (g : actionOn high K) : Prop :=
  g • (0 : V I K) ∈ E ∧ ∀ i ≤ n, delta g (basis K (i, (0 : ℝ))) ∈ E

/-- Agreement on the origin and the first n+1 test axes. -/
def agree (n : ℕ) (g h : actionOn high K) : Prop :=
  g • (0 : V I K) = h • (0 : V I K) ∧
    ∀ i ≤ n, delta g (basis K (i, (0 : ℝ))) = delta h (basis K (i, (0 : ℝ)))

private theorem avoidScalar [Infinite K] {E F : Set K} (he : E.Finite) (hf : F.Finite) :
    ∃ a : K, a ≠ 0 ∧ a ≠ 1 ∧ ∀ v ∈ E, ∀ w ∈ E, ∀ b ∈ F, ∀ c ∈ F,
      a • v + b = a • w + c → v = w ∧ b = c := by
  let B (v w b c : K) := {a : K | v ≠ w ∧ a • v + b = a • w + c}
  have hs (v w b c : K) : (B v w b c).Finite := by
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

private def word (s : Finset ℕ) (a : ℕ → K) (v : ℕ → K) (b : K) : K :=
  (∑ i ∈ s, a i • v i) + b

private theorem coding [Infinite K] {E : Set K} (he : E.Finite) (s : Finset ℕ) :
    ∃ (a : ℕ → K) (F : Set K), F.Finite ∧ (∀ i ∈ s, a i ≠ 0 ∧ a i ≠ 1) ∧
      (∀ b ∈ E, ∀ v : ℕ → K, (∀ i ∈ s, v i ∈ E) → word s a v b ∈ F) ∧
      ∀ b ∈ E, ∀ c ∈ E, ∀ v w : ℕ → K,
        (∀ i ∈ s, v i ∈ E) → (∀ i ∈ s, w i ∈ E) →
        word s a v b = word s a w c → b = c ∧ ∀ i ∈ s, v i = w i := by
  classical
  induction s using Finset.induction_on with
  | empty =>
    refine ⟨fun _ ↦ 0, E, he, ?_, ?_, ?_⟩ <;> simp [word]
  | @insert i s hi ih =>
    obtain ⟨a, F, hf, ha, hF, hinj⟩ := ih
    obtain ⟨t, ht, ht', hsep⟩ := avoidScalar he hf
    let d := Function.update a i t
    have hw (v : ℕ → K) (b : K) :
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

/-- The vectors whose scalar entries lie in B and whose support lies below n. -/
def allowed (B : Set K) (n : ℕ) : Set (V I K) :=
  {x | height x ≤ n ∧ ∀ j, x j ∈ B}

/-- A rigidly recognizable top term. -/
def top (v : V I K) (n : ℕ) : Prop :=
  v (n, 0) ≠ 0 ∧ ∀ j : I, n ≤ j.1 → j ≠ (n, 0) → v j = 0

theorem top.height_eq {v : V I K} {n : ℕ} (h : top v n) : height v = n + 1 :=
  height_of_top h.1 fun _ hj ↦ h.2 _ hj.le fun e ↦ hj.ne' (congrArg Prod.fst e)

theorem top.nonzero {v : V I K} {n : ℕ} (h : top v n) : v ≠ 0 :=
  fun e ↦ h.1 (e ▸ rfl)

/-- The m-th test separates all tables fitting that stage. -/
theorem probe [Infinite K] (n : ℕ) {B : Set K} (hb : B.Finite) :
    ∃ s : V I K, (∀ g : actionOn high K, fits (allowed B n) n g →
      top (g • s) n ∧ (g • s) (n, 0) = s (n, 0)) ∧
      ∀ g h : actionOn high K, fits (allowed B n) n g → fits (allowed B n) n h →
        g • s = h • s → agree n g h := by
  let t := Finset.range (n + 1)
  obtain ⟨a, _, _, ha, _, hinj⟩ := coding hb t
  let s := ∑ i ∈ t, a i • basis K (i, (0 : ℝ))
  let v (g : actionOn high K) (i : ℕ) := delta g (basis K (i, (0 : ℝ)))
  let b (g : actionOn high K) := g • (0 : V I K)
  have eq (g : actionOn high K) (j : I) :
      (g • s) j = s j + word t a (fun i ↦ v g i j) (b g j) := by
    rw [motion, word, add_assoc]
    unfold s v b
    simp only [map_sum, Finsupp.add_apply, Finsupp.finsetSum_apply, map_smul, Finsupp.smul_apply]
  have zero (g : actionOn high K) (hg : fits (allowed B n) n g) (j : I) (hj : n ≤ j.1) :
      (g • s) j = s j := by
    rw [eq, word]
    have hz : ∀ i ∈ t, a i • (v g i j) = 0 := by
      intro i hi
      have hi' : i ≤ n := Nat.lt_succ_iff.mp (Finset.mem_range.mp hi)
      exact (congrArg (a i • ·) (vanish ((hg.2 i hi').1.trans hj))).trans (smul_zero _)
    change s j + ((∑ i ∈ t, a i • v g i j) + (g • (0 : V I K)) j) = _
    rw [Finset.sum_eq_zero hz, vanish (hg.1.1.trans hj), zero_add, add_zero]
  refine ⟨s, fun g hg ↦ ?_, fun g h hg hh heq ↦ ?_⟩
  · have hI : n ∈ t := Finset.mem_range.mpr (Nat.lt_succ_self n)
    have hn : (g • s) (n, (0 : ℝ)) = a n := by
      rw [zero g hg _ le_rfl]
      unfold s
      rw [Finsupp.finsetSum_apply, Finset.sum_eq_single_of_mem n hI]
      · simp [basis]
      · intro j _ hj
        have hh : (n, (0 : ℝ)) ≠ (j, 0) := fun e ↦ hj (Prod.mk.inj e).1.symm
        rw [Finsupp.smul_apply, basis, Finsupp.single_eq_of_ne hh, smul_zero]
    refine ⟨⟨hn.trans_ne (ha n hI).1, fun j hj hn' ↦ ?_⟩, zero g hg _ le_rfl⟩
    rw [zero g hg j hj]
    unfold s
    rw [Finsupp.finsetSum_apply]
    refine Finset.sum_eq_zero fun i hi ↦ ?_
    have h : j ≠ (i, (0 : ℝ)) := by
      rintro rfl
      exact hn' (Prod.ext (le_antisymm (Nat.lt_succ_iff.mp (Finset.mem_range.mp hi)) hj) rfl)
    rw [Finsupp.smul_apply, basis, Finsupp.single_eq_of_ne h, smul_zero]
  · have aux (j : I) : b g j = b h j ∧ ∀ i ∈ t, v g i j = v h i j := by
      have e := congrArg (fun z : V I K ↦ z j) heq
      simp only [eq, add_right_inj] at e
      exact hinj _ (hg.1.2 j) _ (hh.1.2 j) (fun i ↦ v g i j) (fun i ↦ v h i j)
        (fun i hi ↦ (hg.2 i (Nat.lt_succ_iff.mp (Finset.mem_range.mp hi))).2 j)
        (fun i hi ↦ (hh.2 i (Nat.lt_succ_iff.mp (Finset.mem_range.mp hi))).2 j) e
    exact ⟨Finsupp.ext fun j ↦ (aux j).1, fun i hi ↦ Finsupp.ext fun j ↦
      (aux j).2 i (Finset.mem_range.mpr (Nat.lt_succ_iff.mpr hi))⟩

end TopologyByExample.OpenProblems.Resolved.Motion.Wide
