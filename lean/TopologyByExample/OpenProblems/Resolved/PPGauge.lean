/-
Copyright (c) 2026 Evgenii Pavlov. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Evgenii Pavlov
-/
module

public import TopologyByExample.OpenProblems.Resolved.PPEquicontinuity

/-!
# Continuous pseudometrics controlling all translations at once

The supremum over a family of equicontinuous translates of a bounded
continuous pseudometric is again continuous. Also, every ultrafilter
on H is Cauchy for every continuous pseudometric on the ambient group.
Indeed a separated sequence in H would give a sequence of small open
balls contradicting the accumulation property.

This file was written by Codex (OpenAI's GPT-6 model) working under the direction
of Evgenii Pavlov.
-/

open Filter Set Topology

namespace TopologyByExample.OpenProblems.Resolved.PPCompletion

@[expose] public section

namespace Gauge

variable {G : Type} [TopologicalSpace G]

/-- Pull back a metric, truncating at one. -/
noncomputable def metric {Z : Type} [MetricSpace Z] (f : G → Z) (hf : Continuous f) : Gauge G where
  d x y := min (dist (f x) (f y)) 1
  cont := ((hf.comp continuous_fst).dist (hf.comp continuous_snd)).min continuous_const
  zero x := by simp
  symm x y := by rw [dist_comm]
  tri x y z := by
    have ht := dist_triangle (f x) (f y) (f z)
    have hp : 0 ≤ dist (f x) (f y) := dist_nonneg
    have hq : 0 ≤ dist (f y) (f z) := dist_nonneg
    simp only [min_def]
    split_ifs <;> linarith
  bound _ _ := min_le_right _ _

/-- Pull back along a continuous map. -/
def pull (D : Gauge G) (f : G → G) (hf : Continuous f) : Gauge G where
  d x y := D.d (f x) (f y)
  cont := D.cont.comp ((hf.comp continuous_fst).prodMk (hf.comp continuous_snd))
  zero _ := D.zero _
  symm _ _ := D.symm _ _
  tri _ _ _ := D.tri _ _ _
  bound _ _ := D.bound _ _

variable [Group G] (A : Tower G) (S : Shift G) (D : Gauge G)

theorem control [RegularSpace G] :
    ∃ E : Gauge G, ∀ h ∈ A.H, ∀ x y, D.d (S.op h x) (S.op h y) ≤ E.d x y := by
  let d (x y : G) := ⨆ h : A.H, D.d (S.op h.val x) (S.op h.val y)
  have lower (x y : G) (h : A.H) : D.d (S.op h.val x) (S.op h.val y) ≤ d x y := by
    exact le_ciSup (f := fun h : A.H ↦ D.d (S.op h.val x) (S.op h.val y))
      ⟨1, by rintro _ ⟨a, rfl⟩; exact D.bound _ _⟩ h
  have tri (x y z : G) : d x z ≤ d x y + d y z :=
    ciSup_le fun h ↦ (D.tri _ _ _).trans (add_le_add (lower x y h) (lower y z h))
  have symm (x y : G) : d x y = d y x := by
    unfold d
    exact iSup_congr fun _ ↦ D.symm _ _
  have near (x : G) (ε : ℝ) (he : 0 < ε) : ∀ᶠ y in 𝓝 x, d x y ≤ ε := by
    filter_upwards [equicont A S D x he] with y hy
    exact ciSup_le fun h ↦ (hy h.val h.property).le
  have hc : Continuous (fun p : G × G ↦ d p.1 p.2) := by
    apply continuous_iff_continuousAt.mpr
    rintro ⟨x, y⟩
    apply Metric.tendsto_nhds.mpr
    intro ε he
    filter_upwards [(continuous_fst.tendsto (x, y)).eventually (near x (ε / 3) (by positivity)),
      (continuous_snd.tendsto (x, y)).eventually (near y (ε / 3) (by positivity))] with p hp hq
    rw [Real.dist_eq, abs_lt]
    constructor <;> linarith [tri x p.1 y, tri p.1 p.2 y, tri p.1 x p.2, tri x y p.2,
      symm x p.1, symm y p.2]
  refine ⟨⟨d, hc, ?_, symm, tri, fun _ _ ↦ ciSup_le fun _ ↦ D.bound _ _⟩, ?_⟩
  · intro x
    simp [d, D.zero]
  · exact fun h hh x y ↦ lower x y ⟨h, hh⟩

theorem small {I : Type} (p : Ultrafilter I) (f : I → A.H) (ε : ℝ) (he : 0 < ε) :
    ∃ s ∈ p, ∀ i ∈ s, ∀ j ∈ s, D.d (f i).val (f j).val < ε := by
  let B (i : I) := {j | D.d (f i).val (f j).val < ε / 2}
  by_cases h : ∃ i, B i ∈ p
  · obtain ⟨i, hi⟩ := h
    refine ⟨B i, hi, ?_⟩
    intro a ha b hb
    change D.d (f i).val (f a).val < ε / 2 at ha
    change D.d (f i).val (f b).val < ε / 2 at hb
    exact (D.tri _ (f i).val _).trans_lt (by rw [D.symm (f a).val]; linarith)
  have seq (s : Finset I) : ∃ j : I, True ∧ ∀ i ∈ s, j ∉ B i := by
    have hs : (⋂ i ∈ s, (B i)ᶜ) ∈ p.toFilter :=
      (biInter_finset_mem _).mpr fun i _ ↦ Ultrafilter.compl_mem_iff_notMem.mpr
        (fun hi ↦ h ⟨i, hi⟩)
    obtain ⟨j, hj⟩ := Filter.nonempty_of_mem hs
    exact ⟨j, trivial, mem_iInter₂.mp hj⟩
  obtain ⟨u, -, hu⟩ := exists_seq_of_forall_finset_exists (fun _ : I ↦ True)
    (fun i j ↦ j ∉ B i) (fun s _ ↦ seq s)
  let O (n : ℕ) := A.V n ∩ {x | D.d x (f (u n)).val < ε / 10}
  have ho (n : ℕ) : IsOpen (O n) ∧ (O n).Nonempty ∧ O n ⊆ A.V n := by
    have hc : Continuous (fun x ↦ D.d x (f (u n)).val) :=
      D.cont.comp (continuous_id.prodMk continuous_const)
    exact ⟨(A.opened _).inter (isOpen_lt hc continuous_const),
      ⟨_, (A.mem _).mp (f (u n)).property _, by simp [D.zero, he]⟩, inter_subset_left⟩
  obtain ⟨z, -, hz⟩ := A.cluster O ho
  have hc : Continuous (D.d z) := D.cont.comp (continuous_const.prodMk continuous_id)
  have hits := hz {x | D.d z x < ε / 10} (isOpen_lt hc continuous_const)
    (by simp [D.zero, he])
  have near (n : ℕ) (hn : n ∈ {m | ({x | D.d z x < ε / 10} ∩ O m).Nonempty}) :
      D.d z (f (u n)).val < ε / 5 := by
    obtain ⟨x, hx, -, hx'⟩ := hn
    exact (D.tri _ x _).trans_lt (lt_of_lt_of_le (add_lt_add hx hx') (by linarith))
  obtain ⟨n, hn⟩ := hits.nonempty
  obtain ⟨m, hm, hnm⟩ := hits.exists_gt n
  exfalso
  apply hu n m hnm
  change D.d (f (u n)).val (f (u m)).val < ε / 2
  exact (D.tri _ z _).trans_lt (by rw [D.symm _ z]; linarith [near _ hn, near _ hm])

end Gauge

end

end TopologyByExample.OpenProblems.Resolved.PPCompletion
