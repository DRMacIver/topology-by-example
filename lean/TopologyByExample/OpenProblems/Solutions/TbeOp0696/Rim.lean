/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.OpenProblems.Solutions.TbeOp0508.Faces

/-!
# Sweeping out the boundary of a cubical face

Adding a small vector and then normalizing the range of the coordinates defines
a continuous family of small moves. Sixteen moves suffice to reach every point
of the boundary from any one point, in every dimension at least two.

This file was written by Codex (OpenAI's AI model) working under the direction of Deklan Webster.
-/

@[expose] public section

open Set Topology TopologicalSpace unitInterval

namespace TopologyByExample.OpenProblems.Solutions.TbeOp0696

open TbeOp0508

variable {ι : Type} {s : Finset ι}

private theorem normalize {Z : Type} [TopologicalSpace Z] (hs : s.Nonempty)
    (v : Z → ι → ℝ) (hv : Continuous v)
    (h : ∀ z, ∃ i ∈ s, ∃ j ∈ s, v z i < v z j) :
    ∃ g : Z → ↥(rim s), Continuous g ∧
      ∀ z (y : ↥(rim s)), (∀ i ∈ s, v z i = (y.val i).val) → g z = y := by
  classical
  let a (z : Z) := s.inf' hs (v z)
  let b (z : Z) := s.sup' hs (v z)
  have ha (z : Z) (i : ι) (hi : i ∈ s) : a z ≤ v z i := Finset.inf'_le _ hi
  have hb (z : Z) (i : ι) (hi : i ∈ s) : v z i ≤ b z := Finset.le_sup' _ hi
  have hc (z : Z) : 0 < b z - a z := by
    obtain ⟨i, hi, j, hj, hij⟩ := h z
    exact sub_pos.mpr ((ha z i hi).trans_lt (hij.trans_le (hb z j hj)))
  let f (z : Z) (i : ι) : I :=
    if hi : i ∈ s then
      ⟨(v z i - a z) / (b z - a z), div_nonneg (sub_nonneg.mpr (ha z i hi)) (hc z).le,
        (div_le_one (hc z)).mpr (sub_le_sub_right (hb z i hi) _)⟩
    else 0
  have hf (z : Z) : f z ∈ rim s := by
    obtain ⟨i, hi, hbi⟩ := Finset.exists_mem_eq_sup' (s := s) hs (v z)
    obtain ⟨j, hj, haj⟩ := Finset.exists_mem_eq_inf' (s := s) hs (v z)
    change b z = v z i at hbi
    change a z = v z j at haj
    refine ⟨⟨fun k hk ↦ dite_eq_right hk, i, hi, Subtype.ext ?_⟩, j, hj, Subtype.ext ?_⟩
    · simp [f, hi, ← hbi, (hc z).ne']
    · simp [f, hj, ← haj]
  have hv' (i : ι) : Continuous (fun z ↦ v z i) := (continuous_apply i).comp hv
  have ca : Continuous a := Continuous.finset_inf'_apply (f := fun i z ↦ v z i) hs
    (fun i _ ↦ hv' i)
  have cb : Continuous b := Continuous.finset_sup'_apply (f := fun i z ↦ v z i) hs
    (fun i _ ↦ hv' i)
  refine ⟨fun z ↦ ⟨f z, hf z⟩, Continuous.subtype_mk (continuous_pi fun i ↦ ?_) _, ?_⟩
  · by_cases hi : i ∈ s
    · simp only [f, dite_eq_left hi]
      exact (((hv' i).sub ca).div (cb.sub ca) (fun z ↦ (hc z).ne')).subtype_mk _
    · simp only [f, dite_eq_right hi]
      exact continuous_const
  · intro z y hy
    obtain ⟨i, hi, h1⟩ := y.property.1.2
    obtain ⟨j, hj, h0⟩ := y.property.2
    have ea : a z = 0 := le_antisymm (by simpa [hy j hj, h0] using ha z j hj)
      (Finset.le_inf' _ _ fun k hk ↦ by rw [hy k hk]; exact (y.val k).property.1)
    have eb : b z = 1 := le_antisymm
      (Finset.sup'_le _ _ fun k hk ↦ by rw [hy k hk]; exact (y.val k).property.2)
      (by simpa [hy i hi, h1] using hb z i hi)
    refine Subtype.ext (funext fun k ↦ ?_)
    change f z k = y.val k
    by_cases hk : k ∈ s
    · apply Subtype.ext
      simp only [f, dite_eq_left hk, ea, eb, sub_zero, div_one, hy k hk]
    · exact (dite_eq_right hk).trans (y.property.1.1 k hk).symm


private def Reach (s : Finset ι) (R : ↥(rim s) → ↥(rim s) → Prop) : Prop :=
  ∃ (K : Type) (_ : TopologicalSpace K) (_ : CompactSpace K) (_ : ConnectedSpace K)
    (g : I × ↥(rim s) × K → ↥(rim s)), Continuous g ∧ (∀ x k, g (0, x, k) = x) ∧
      ∀ x y, R x y → ∃ k, g (1, x, k) = y

private theorem double {R S : ↥(rim s) → ↥(rim s) → Prop}
    (h : Reach s R) (step : ∀ x y, S x y → ∃ z, R x z ∧ R z y) : Reach s S := by
  obtain ⟨K, ht, hc, hk, g, cg, h0, h1⟩ := h
  refine ⟨K × K, inferInstance, inferInstance, inferInstance,
    fun p ↦ g (p.1, g (p.1, p.2.1, p.2.2.1), p.2.2.2), ?_, ?_, ?_⟩
  · exact cg.comp (continuous_fst.prodMk ((cg.comp (continuous_fst.prodMk
      (continuous_snd.fst.prodMk continuous_snd.snd.fst))).prodMk continuous_snd.snd.snd))
  · intro x k
    simp only [h0]
  · intro x y hxy
    obtain ⟨z, hxz, hzy⟩ := step x y hxy
    obtain ⟨a, ha⟩ := h1 x z hxz
    obtain ⟨b, hb⟩ := h1 z y hzy
    exact ⟨(a, b), by simpa only [ha] using hb⟩

private def close (r : ℝ) (x y : ↥(rim s)) : Prop :=
  ∀ i, |(y.val i).val - (x.val i).val| ≤ r

private theorem nearby (hs : s.Nonempty) : Reach s (close (1 / 4)) := by
  let v (z : I × ↥(rim s) × (ι → I)) (i : ι) :=
    (z.2.1.val i).val + z.1.val * ((z.2.2 i).val - 1 / 2) / 2
  have hv : Continuous v := by
    refine continuous_pi fun i ↦ ?_
    exact (((continuous_apply i).comp continuous_snd.fst.subtypeVal).subtypeVal).add
      ((continuous_fst.subtypeVal.mul (((continuous_apply i).comp continuous_snd.snd).subtypeVal.sub
        continuous_const)).div_const _)
  have h (z : I × ↥(rim s) × (ι → I)) : ∃ i ∈ s, ∃ j ∈ s, v z i < v z j := by
    obtain ⟨i, hi, ei⟩ := z.2.1.property.2
    obtain ⟨j, hj, ej⟩ := z.2.1.property.1.2
    refine ⟨i, hi, j, hj, ?_⟩
    simp only [v, ei, ej]
    change 0 + _ < (1 : ℝ) + _
    nlinarith [z.1.property.1, z.1.property.2, (z.2.2 i).property.2, (z.2.2 j).property.1]
  obtain ⟨g, cg, eg⟩ := normalize hs v hv h
  refine ⟨ι → I, inferInstance, inferInstance, inferInstance, g, cg, ?_, ?_⟩
  · intro x k
    exact eg _ _ fun i _ ↦ by simp [v]
  · intro x y hxy
    let k (i : ι) : I := ⟨2 * ((y.val i).val - (x.val i).val) + 1 / 2,
      by constructor <;> linarith [(abs_le.mp (hxy i)).1, (abs_le.mp (hxy i)).2]⟩
    refine ⟨k, eg _ _ fun i _ ↦ ?_⟩
    simp [v, k]


private def shared (x y : ↥(rim s)) : Prop :=
  (∃ i ∈ s, x.val i = 1 ∧ y.val i = 1) ∧ (∃ i ∈ s, x.val i = 0 ∧ y.val i = 0)

private theorem halves {r : ℝ}
    (h : Reach s (fun x y ↦ shared x y ∧ close (r / 2) x y)) :
    Reach s (fun x y ↦ shared x y ∧ close r x y) := by
  refine double h ?_
  rintro x y ⟨⟨⟨i, hi, xi, yi⟩, j, hj, xj, yj⟩, hxy⟩
  let z (k : ι) : I := ⟨((x.val k).val + (y.val k).val) / 2,
    by constructor <;> linarith [(x.val k).property.1, (x.val k).property.2,
      (y.val k).property.1, (y.val k).property.2]⟩
  have e (k : ι) (he : x.val k = y.val k) : z k = x.val k := by
    apply Subtype.ext
    simp only [z, he]
    ring
  have zi := (e i (xi.trans yi.symm)).trans xi
  have zj := (e j (xj.trans yj.symm)).trans xj
  have hz : z ∈ rim s := by
    refine ⟨⟨?_, i, hi, zi⟩, j, hj, zj⟩
    intro k hk
    exact (e k ((x.property.1.1 k hk).trans (y.property.1.1 k hk).symm)).trans
      (x.property.1.1 k hk)
  refine ⟨⟨z, hz⟩, ⟨⟨⟨i, hi, xi, zi⟩, j, hj, xj, zj⟩, ?_⟩,
    ⟨⟨⟨i, hi, zi, yi⟩, j, hj, zj, yj⟩, ?_⟩⟩
  all_goals
    intro k
    simp only [z, abs_le]
    constructor <;> linarith [(abs_le.mp (hxy k)).1, (abs_le.mp (hxy k)).2]

private theorem along (hs : s.Nonempty) : Reach s shared := by
  have h : Reach s (fun x y ↦ shared x y ∧ close (1 / 2 / 2) x y) := by
    have hn := nearby hs
    norm_num at hn ⊢
    obtain ⟨K, ht, hc, hk, g, cg, h0, h1⟩ := hn
    exact ⟨K, ht, hc, hk, g, cg, h0, fun x y h ↦ h1 x y h.2⟩
  obtain ⟨K, ht, hc, hk, g, cg, h0, h1⟩ := halves (halves h)
  refine ⟨K, ht, hc, hk, g, cg, h0, fun x y hxy ↦ h1 x y ⟨hxy, ?_⟩⟩
  intro i
  rw [abs_le]
  constructor <;> linarith [(x.val i).property.1, (x.val i).property.2,
    (y.val i).property.1, (y.val i).property.2]


private theorem twoSteps (hs : 3 ≤ s.card) :
    Reach s (fun x y ↦ ∃ i ∈ s, x.val i = 1 ∧ y.val i = 1) := by
  classical
  refine double (along (Finset.card_pos.mp (by omega))) ?_
  rintro x y ⟨i, hi, xi, yi⟩
  obtain ⟨j, hj, xj⟩ := x.property.2
  obtain ⟨k, hk, yk⟩ := y.property.2
  let z (l : ι) : I := if l = i then 1 else 0
  have zi : z i = 1 := ite_eq_left rfl
  have zj : z j = 0 := ite_eq_right fun h ↦ by simp [h, xi] at xj
  have zk : z k = 0 := ite_eq_right fun h ↦ by simp [h, yi] at yk
  refine ⟨⟨z, ⟨fun l hl ↦ ite_eq_right (fun e : l = i ↦ hl (e.symm ▸ hi)), i, hi, zi⟩,
    j, hj, zj⟩, ⟨⟨i, hi, xi, zi⟩, j, hj, xj, zj⟩, ⟨i, hi, zi, yi⟩, k, hk, zk, yk⟩

/-- A compact connected family of deformations, jointly onto at time one from
each point. The parameter space consists of sixteen independent coordinate cubes. -/
theorem sweep (hs : 3 ≤ s.card) :
    ∃ (K : Type) (_ : TopologicalSpace K) (_ : CompactSpace K) (_ : ConnectedSpace K)
      (g : I × ↥(rim s) × K → ↥(rim s)), Continuous g ∧ (∀ x k, g (0, x, k) = x) ∧
        ∀ x y, ∃ k, g (1, x, k) = y := by
  classical
  have h : Reach s fun _ _ ↦ True := by
    refine double (twoSteps hs) ?_
    intro x y _
    obtain ⟨i, hi, xi⟩ := x.property.1.2
    obtain ⟨j, hj, yj⟩ := y.property.1.2
    have hn : ¬ s ⊆ ({i, j} : Finset ι) := by
      intro h
      have hle := Finset.card_le_card h
      have hmax := Finset.card_insert_le i ({j} : Finset ι)
      rw [Finset.card_singleton] at hmax
      omega
    obtain ⟨k, hk, hk'⟩ := Finset.not_subset.mp hn
    let z (l : ι) : I := if l ∈ ({i, j} : Finset ι) then 1 else 0
    have zi : z i = 1 := ite_eq_left (by simp)
    have zj : z j = 1 := ite_eq_left (by simp)
    have hz : z ∈ rim s := by
      refine ⟨⟨?_, i, hi, zi⟩, k, hk, ite_eq_right hk'⟩
      intro l hl
      exact ite_eq_right fun e ↦
        hl ((Finset.insert_subset hi (Finset.singleton_subset_iff.mpr hj)) e)
    exact ⟨⟨z, hz⟩, ⟨i, hi, xi, zi⟩, j, hj, zj, yj⟩
  obtain ⟨K, ht, hc, hk, g, cg, h0, h1⟩ := h
  exact ⟨K, ht, hc, hk, g, cg, h0, fun x y ↦ h1 x y trivial⟩

end TopologyByExample.OpenProblems.Solutions.TbeOp0696
