/-
Copyright (c) 2026 Evgenii Pavlov. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Evgenii Pavlov
-/
module

public import TopologyByExample.OpenProblems.Resolved.CpWeights
import TopologyByExample.Theorems.CompleteProperties
import Mathlib.Topology.Baire.Lemmas

/-!
# The summability cone is not Čech complete

If it were, the real sequences y with |y| in the cone would form
a dense Gδ. The same holds for |y−1|. A point in both sets gives
two controls. Near their common accumulation point, both controls
stay bounded, contradicting the two summability requirements.

This file was written by Codex (OpenAI's GPT-6 model) under the direction
of Evgenii Pavlov.
-/

open Set Filter Topology Function

namespace TopologyByExample.OpenProblems.Resolved.CpSignals

variable {X : Type} [TopologicalSpace X] (z : ℕ → X)

private theorem finite_mem {y : ℕ → ℝ} (hy : ∀ n, 0 ≤ y n) (F : Finset ℕ)
    (hF : ∀ n ∉ F, y n = 0) : y ∈ cone z := by
  refine ⟨hy, ⟨fun _ ↦ 0, continuous_const⟩, summable_of_ne_finset_zero (s := F) ?_⟩
  intro n hn
  simp [charge, hF n hn]

private theorem limit_mem {y : ℕ → ℝ} (hy : ∀ n, 0 ≤ y n) : y ∈ closure (cone z) := by
  apply mem_closure_iff.mpr
  intro U hu h
  obtain ⟨F, V, hv, hs⟩ := isOpen_pi_iff.mp hu y h
  let t (n : ℕ) := if n ∈ F then y n else 0
  refine ⟨t, hs fun i hi ↦ ?_, finite_mem z ?_ F ?_⟩
  · simpa only [t, ite_eq_left (show i ∈ F from hi)] using (hv i hi).2
  · intro i
    unfold t
    split
    · exact hy _
    · exact le_rfl
  · intro i hi
    exact ite_eq_right hi

private def shifted (b : ℝ) := {y : ℕ → ℝ | (fun n ↦ |y n - b|) ∈ cone z}

private theorem dense_shift (b : ℝ) : Dense (shifted z b) := by
  intro y
  apply mem_closure_iff.mpr
  intro U hu h
  obtain ⟨F, V, hv, hs⟩ := isOpen_pi_iff.mp hu y h
  let t (n : ℕ) := if n ∈ F then y n else b
  refine ⟨t, hs fun i hi ↦ ?_, ?_⟩
  · simpa only [t, ite_eq_left (show i ∈ F from hi)] using (hv i hi).2
  · exact finite_mem z (y := fun i ↦ |t i - b|) (fun _ ↦ abs_nonneg _) F
      fun i hi ↦ by simp [t, hi]

private theorem gdelta_shift (h : TkachukCpOpenProblems.IsCechComplete (cone z))
    (b : ℝ) : IsGδ (shifted z b) := by
  have : T35Space (cone z) := h.1
  have : CechCompleteSpace (cone z) :=
    CechCompleteSpace.of_isGδ_range isDenseEmbedding_stoneCechUnit.isEmbedding h.2
  let e := Set.inclusion (subset_closure (s := cone z))
  have he : IsDenseEmbedding e := by
    refine { IsEmbedding.inclusion _ with dense := ?_ }
    intro y
    apply mem_closure_iff.mpr
    intro U hu hU
    obtain ⟨V, hv, rfl⟩ := isOpen_induced_iff.mp hu
    obtain ⟨x, hx, hx'⟩ := mem_closure_iff.mp y.property V hv hU
    exact ⟨e ⟨x, hx'⟩, hx, mem_range_self _⟩
  let d (y : ℕ → ℝ) : closure (cone z) :=
    ⟨fun n ↦ |y n - b|, limit_mem z (fun _ ↦ abs_nonneg _)⟩
  have hd : Continuous d :=
    Continuous.subtype_mk (continuous_pi fun i ↦ ((continuous_apply i).sub continuous_const).abs) _
  have eq : shifted z b = d ⁻¹' range e := by
    ext y
    refine ⟨fun hy ↦ ⟨⟨_, hy⟩, Subtype.ext rfl⟩, ?_⟩
    rintro ⟨x, hx⟩
    exact (show (d y).val ∈ cone z from hx ▸ x.property)
  rw [eq]
  exact (CechCompleteSpace.isGδ_range he).preimage hd

private theorem small_near (x : X) {y : ℕ → ℝ} {b : ℝ}
    (h : y ∈ shifted z b) :
    ∃ U ∈ 𝓝 x, ∀ᶠ n in atTop, z n ∈ U → |y n - b| < 1 / 2 := by
  obtain ⟨-, f, hf⟩ := h
  let M := 2 + |f.val x|
  have hm : 0 < M := by unfold M; positivity
  have hu : {t | 1 + |f.val t| < M} ∈ 𝓝 x :=
    (isOpen_lt (continuous_const.add f.property.abs) continuous_const).mem_nhds
      (show 1 + |f.val x| < M by unfold M; linarith)
  refine ⟨_, hu, ?_⟩
  filter_upwards [hf.tendsto_atTop_zero.eventually (gt_mem_nhds
    (show 0 < (1 / 2 : ℝ) / M by positivity))] with n hn hzn
  change |y n - b| / (1 + |f.val (z n)|) < 1 / 2 / M at hn
  have ht : 1 + |f.val (z n)| < M := hzn
  exact ((div_lt_iff₀ (by positivity : 0 < 1 + |f.val (z n)|)).mp hn).trans
    ((mul_lt_mul_of_pos_left ht (by positivity : (0 : ℝ) < 1 / 2 / M)).trans_eq
      (div_mul_cancel₀ _ hm.ne'))

/-- An accumulation point outside the controls rules out Čech completeness. -/
public theorem incomplete [T1Space X] (ha : ∃ x, x ∈ closure (range z) ∧ x ∉ range z) :
    ¬ TkachukCpOpenProblems.IsCechComplete (cone z) := by
  rintro h
  obtain ⟨x, hx, hx'⟩ := ha
  obtain ⟨y, hy, hy'⟩ := (Dense.inter_of_Gδ (gdelta_shift z h 0) (gdelta_shift z h 1)
    (dense_shift z 0) (dense_shift z 1)).nonempty
  obtain ⟨U, hu, hn⟩ := small_near z x hy
  obtain ⟨V, hv, hn'⟩ := small_near z x hy'
  obtain ⟨N, hN⟩ := eventually_atTop.1 (hn.and hn')
  have hc := ((finite_Iio N).image z).isClosed
  have hm : (z '' Iio N)ᶜ ∈ 𝓝 x := hc.isOpen_compl.mem_nhds
    (show x ∉ z '' Iio N from fun h' ↦ hx' (image_subset_range _ _ h'))
  obtain ⟨_, ⟨⟨hu', hv'⟩, hs⟩, n, rfl⟩ := mem_closure_iff_nhds.mp hx _
    (inter_mem (inter_mem hu hv) hm)
  have hge : N ≤ n := le_of_not_gt fun h' ↦ hs ⟨n, h', rfl⟩
  have ha := (abs_lt.mp ((hN n hge).1 hu')).2
  have hb := (abs_lt.mp ((hN n hge).2 hv')).1
  linarith

end TopologyByExample.OpenProblems.Resolved.CpSignals
