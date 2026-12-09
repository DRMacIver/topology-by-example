/-
Copyright (c) 2026 Evgenii Pavlov. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Evgenii Pavlov
-/
module

public import TopologyByExample.OpenProblems.TkachukCpOpenProblems
public import TopologyByExample.Spaces.OmegaOne

/-!
# Countable coordinate dependence on the Σ-product

Every continuous real-valued function on the countable-support subspace of the Cantor cube of
weight ω₁ depends on some countable initial segment. If this fails at a fixed positive error,
choose pairs whose values stay separated and whose coordinates agree on the supports of all
earlier pairs. The pairs lie in a single compact face. At a cluster point of the sequence
the two components agree on every coordinate, contradicting separation of the values.

This file was written by Codex (OpenAI’s GPT-6) under the direction of Evgenii Pavlov.
-/

@[expose] public noncomputable section

open Set Filter Topology Function

namespace TopologyByExample.OpenProblems.Solutions.SigmaTightness

/-- Coordinate set of the cube, the countable ordinals. -/
abbrev I := OmegaOne
/-- The ambient Cantor cube. -/
abbrev Cube := I → Bool
/-- The subspace of points taking the value true only countably often. -/
abbrev X := {z : Cube // {i | z i = true}.Countable}

/-- The countable-support cube truncated to an initial segment. -/
def truncate (b : I) (p : Cube) : X :=
  ⟨fun i ↦ if i ≤ b then p i else false, (OmegaOne.countable_Iic b).mono (by
    intro i hi
    by_contra h
    simp [show ¬i ≤ b from h] at hi)⟩

/-- Truncation preserves coordinates up to the specified bound. -/
@[simp] theorem truncate_of_le {b i : I} (p : Cube) (hi : i ≤ b) :
    (truncate b p).val i = p i := by simp [truncate, hi]

/-- The countable cube on an initial segment as a face of the full Σ-product. -/
def face (b : I) (p : Iic b → Bool) : X :=
  ⟨fun i ↦ if hi : i ≤ b then p ⟨i, hi⟩ else false, (OmegaOne.countable_Iic b).mono (by
    intro i hi
    by_contra h
    simp [show ¬i ≤ b from h] at hi)⟩

/-- Extending each face point by zero is continuous. -/
theorem continuous_face (b : I) : Continuous (face b) := by
  apply Continuous.subtype_mk
  apply continuous_pi
  intro i
  by_cases hi : i ≤ b
  · simpa [hi] using (continuous_apply (⟨i, hi⟩ : Iic b) (A := fun _ ↦ Bool))
  · simp only [hi, ↓reduceDIte]
    exact continuous_const

/-- Some initial segment contains every nonzero coordinate. -/
theorem mem_face (x : X) : ∃ b : I, ∀ i, b < i → x.val i = false := by
  obtain ⟨b, hb⟩ := OmegaOne.bddAbove_of_countable x.property
  exact ⟨b, fun i hi ↦ Bool.eq_false_iff.mpr (fun h ↦ hi.not_ge (hb h))⟩


private theorem control (f : CpSpace X) {ε : ℝ} (hε : 0 < ε) :
    ∃ b : I, ∀ x y : X, EqOn x.val y.val (Iic b) → dist (f.val x) (f.val y) < ε := by
  classical
  by_contra! bad
  choose u v huv hdist using bad
  choose bu hu using fun b ↦ mem_face (u b)
  choose bv hv using fun b ↦ mem_face (v b)
  let b : ℕ → I := Nat.rec ⊥ (fun _ t ↦ max t (max (bu t) (bv t)))
  have mono : Monotone b := monotone_nat_of_le_succ (fun _ ↦ le_max_left _ _)
  obtain ⟨B, hB⟩ := OmegaOne.bddAbove_of_countable (countable_range b)
  let Z := Iic B → Bool
  let seq (n : ℕ) : Z × Z :=
    (fun i ↦ (u (b n)).val i.val, fun i ↦ (v (b n)).val i.val)
  obtain ⟨z, hz⟩ : ∃ z, MapClusterPt z atTop seq := exists_clusterPt_of_compactSpace _
  have eu (n : ℕ) : face B (seq n).1 = u (b n) := by
    apply Subtype.ext
    funext i
    by_cases hi : i ≤ B
    · simp [face, hi, seq]
    · have hlt : bu (b n) ≤ b (n + 1) := (le_max_left _ _).trans (le_max_right _ _)
      simp [face, hi, hu _ i (lt_of_le_of_lt (hlt.trans (hB ⟨n + 1, rfl⟩)) (lt_of_not_ge hi))]
  have ev (n : ℕ) : face B (seq n).2 = v (b n) := by
    apply Subtype.ext
    funext i
    by_cases hi : i ≤ B
    · simp [face, hi, seq]
    · have hlt : bv (b n) ≤ b (n + 1) := (le_max_right _ _).trans (le_max_right _ _)
      simp [face, hi, hv _ i (lt_of_le_of_lt (hlt.trans (hB ⟨n + 1, rfl⟩)) (lt_of_not_ge hi))]
  have eq : z.1 = z.2 := by
    funext i
    have cl : IsClosed {w : Z × Z | w.1 i = w.2 i} :=
      isClosed_eq ((continuous_apply i).comp continuous_fst)
        ((continuous_apply i).comp continuous_snd)
    refine cl.mem_of_mapClusterPt hz ?_
    rcases Classical.em (∃ m : ℕ, (i : Iic B).val ≤ b m) with h | h
    · obtain ⟨m, hm⟩ := h
      filter_upwards [eventually_ge_atTop m] with n hn
      exact huv _ (hm.trans (mono hn))
    · push Not at h
      apply Eventually.of_forall
      intro n
      have hlu : bu (b n) ≤ b (n + 1) := (le_max_left _ _).trans (le_max_right _ _)
      have hlv : bv (b n) ≤ b (n + 1) := (le_max_right _ _).trans (le_max_right _ _)
      exact (hu _ _ (hlu.trans_lt (h (n+1)))).trans (hv _ _ (hlv.trans_lt (h (n+1)))).symm
  have cl : IsClosed {w : Z × Z | ε ≤ dist (f.val (face B w.1)) (f.val (face B w.2))} :=
    isClosed_le continuous_const (((f.property.comp (continuous_face B)).comp continuous_fst).dist
      ((f.property.comp (continuous_face B)).comp continuous_snd))
  have h := cl.mem_of_mapClusterPt hz (Eventually.of_forall (fun n ↦ by
    change ε ≤ dist (f.val (face B (seq n).1)) (f.val (face B (seq n).2))
    rw [eu, ev]
    exact hdist _))
  change ε ≤ dist (f.val (face B z.1)) (f.val (face B z.2)) at h
  simp [eq, hε.not_ge] at h

/-- Every continuous real-valued function on the Σ-product is determined by countably
many coordinates. -/
theorem exists_support (f : CpSpace X) :
    ∃ S : Set I, S.Countable ∧ ∀ x y : X, EqOn x.val y.val S → f.val x = f.val y := by
  choose b hb using fun n : ℕ ↦ control f (show (0 : ℝ) < 1 / (n + 1) by positivity)
  refine ⟨⋃ n, Iic (b n), countable_iUnion (fun n ↦ OmegaOne.countable_Iic (b n)), ?_⟩
  intro x y h
  apply eq_of_forall_dist_le
  intro ε hε
  obtain ⟨n, hn⟩ := exists_nat_one_div_lt hε
  exact (hb n x y (h.mono (subset_iUnion (fun k ↦ Iic (b k)) n))).le.trans hn.le

end TopologyByExample.OpenProblems.Solutions.SigmaTightness
