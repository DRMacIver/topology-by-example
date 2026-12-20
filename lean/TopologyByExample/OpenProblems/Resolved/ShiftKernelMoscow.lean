/-
Copyright (c) 2026 Deklan Webster, Evgenii Pavlov. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster, Evgenii Pavlov
-/
module

public import TopologyByExample.OpenProblems.RecentProgress2
public import TopologyByExample.OpenProblems.Resolved.Helpers.TbeOp0322

/-!
# A locally compact group without small normal Gδ subgroups

For TBE-OP-4189 take a discrete uncountable group acting by shifts on its circle power.
The single-coordinate functions with a fixed nonidentity value converge to the identity
along the cofinite filter. Every Gδ subgroup therefore contains some such function.
If the subgroup is normal, it contains one at the identity coordinate.

The shift construction adapts Evgenii Pavlov's TBE-OP-0244 solution, written with Codex.
This file was written by Codex (OpenAI's AI model) working under the direction of Deklan Webster.
-/

@[expose] public section

noncomputable section

namespace TopologyByExample.OpenProblems.Resolved.ShiftKernelMoscow

open Set Topology Filter SemidirectProduct

private def translate (D : Type) [Group D] : D →* MulAut (D → Circle) where
  toFun d := {
    toFun := fun f x => f (x * d)
    invFun := fun f x => f (x * d⁻¹)
    left_inv := fun f => by funext i; simp
    right_inv := fun f => by funext i; simp
    map_mul' := fun _ _ => rfl }
  map_one' := by
    refine MulEquiv.ext fun f => funext fun i => ?_
    exact congrArg f (mul_one i)
  map_mul' g h := by
    refine MulEquiv.ext fun f => funext fun i => ?_
    exact congrArg f (mul_assoc i g h).symm

private abbrev Shift (D : Type) [Group D] := (D → Circle) ⋊[translate D] D

variable {D : Type} [Group D] [TopologicalSpace D] [DiscreteTopology D]

private abbrev coord : Shift D ≃ (D → Circle) × D := equivProd
private abbrev topology : TopologicalSpace (Shift D) := TopologicalSpace.induced coord inferInstance
attribute [local instance] topology

omit [DiscreteTopology D] in
private theorem inducing : IsInducing (coord (D := D)) := ⟨rfl⟩

omit [DiscreteTopology D] in
private theorem contLeft : Continuous (left : Shift D → D → Circle) :=
  inducing.continuous.fst

private theorem topGroup : IsTopologicalGroup (Shift D) := by
  have hr : Continuous (right : Shift D → D) := inducing.continuous.snd
  have ht : Continuous (fun p : D × (D → Circle) => translate D p.1 p.2) :=
    continuous_prod_of_discrete_left.mpr fun g => continuous_pi fun i => continuous_apply (i * g)
  refine { continuous_mul := inducing.continuous_iff.mpr ?_,
           continuous_inv := inducing.continuous_iff.mpr ?_ }
  · exact ((contLeft.comp continuous_fst).mul (ht.comp
      ((hr.comp continuous_fst).prodMk (contLeft.comp continuous_snd)))).prodMk
      ((hr.comp continuous_fst).mul (hr.comp continuous_snd))
  · exact (ht.comp (hr.inv.prodMk contLeft.inv)).prodMk hr.inv

attribute [local instance] topGroup

private theorem completeShift : IsRaikovCompleteGroup (Shift D) := by
  have : LocallyCompactSpace (Shift D) :=
    (coord.toHomeomorphOfIsInducing inducing).isClosedEmbedding.locallyCompactSpace
  refine ⟨inferInstance, coord.injective.isEmbedding_induced.t2Space, ?_⟩
  intro H _ _ f _ _ hf
  exact (Solutions.TbeOp0322.isClosedEmbedding_of_locallyCompact f hf).isClosed_range

omit [DiscreteTopology D] in
private theorem obstruction [Uncountable D] :
    ¬ RecentProgress2.IsProjectivelyMoscow (Shift D) := by
  classical
  let a := Circle.exp Real.pi
  have ha : a ≠ 1 := Circle.exp_pi_ne_one
  let U := {g : Shift D | g.left 1 ≠ a}
  have hu : IsOpen U := isOpen_ne_fun ((continuous_apply 1).comp contLeft) continuous_const
  rintro ⟨_, _, h⟩
  obtain ⟨Q, _, _, π, _, _, _, _, _, _, small, gd⟩ := h U hu ha.symm
  let ι : (D → Circle) →* Shift D := inl
  have hc : Continuous ι := inducing.continuous_iff.mpr (continuous_id.prodMk continuous_const)
  let p (d x : D) : Circle := if x = d then a else 1
  have ht : Tendsto p cofinite (𝓝 1) := by
    refine tendsto_pi_nhds.mpr fun i => tendsto_const_nhds.congr' ?_
    filter_upwards [show ({i} : Set D)ᶜ ∈ cofinite from by simp] with j hj
    exact (ite_eq_right (Ne.symm (show j ≠ i from hj))).symm
  obtain ⟨V, hv, he⟩ := (gd.preimage hc).eq_iInter_nat
  have h1 : (1 : D → Circle) ∈ ⋂ n, V n := by
    rw [← he]
    exact show π (ι 1) = 1 by simp
  have hf (n : ℕ) : (p ⁻¹' V n)ᶜ.Finite :=
    mem_cofinite.mp (ht ((hv n).mem_nhds (mem_iInter.mp h1 n)))
  have hct : (⋃ n, (p ⁻¹' V n)ᶜ).Countable :=
    countable_iUnion fun n => (hf n).countable
  obtain ⟨d, hd⟩ := (ne_univ_iff_exists_notMem _).mp (show (⋃ n, (p ⁻¹' V n)ᶜ) ≠ univ from
    fun h => not_countable_univ (h ▸ hct))
  have hp : π (ι (p d)) = 1 := by
    have hm : p d ∈ ⋂ n, V n :=
      mem_iInter.mpr fun n => by_contra fun hn => hd (mem_iUnion.mpr ⟨n, hn⟩)
    rwa [← he] at hm
  have hshift : π (ι (translate D d (p d))) = 1 := by
    unfold ι at *
    rw [inl_aut, map_mul, map_mul, hp, map_inv, map_inv π, mul_one]
    exact _root_.mul_inv_cancel (π (inr d))
  apply small _ hshift
  change p d (1 * d) = a
  simp [p]

/-- TBE-OP-4189 fails even for a locally compact Hausdorff group. -/
theorem disproved : ¬ RecentProgress2.ArhangelskiiRaikovCompleteGroupProjectivelyMoscow := by
  intro h
  have : Uncountable (Multiplicative ℝ) := inferInstanceAs (Uncountable ℝ)
  let : TopologicalSpace (Multiplicative ℝ) := ⊥
  let : DiscreteTopology (Multiplicative ℝ) := ⟨rfl⟩
  exact obstruction (D := Multiplicative ℝ) (h _ completeShift)

end TopologyByExample.OpenProblems.Resolved.ShiftKernelMoscow

end
