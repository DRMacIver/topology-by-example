/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.CoreCube.RowGrid

/-!
# Fixing an uncountable grid using countably many marked lines

For a Hausdorff vertex space it suffices to mark the ordinary rational
times over a dense set of vertices. More generally one can use any dense
set whose pointwise stabilization by a continuous self-map forces each
point to specialize to its image.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

public section

open Set Topology

namespace TopologyByExample.CoreCube.GridMarks

open CoreBase.Space Space

variable {F S T : Type} [TopologicalSpace F] [TopologicalSpace S] [TopologicalSpace T]
  {v : F × CoreBase.Grid} {P C Q u : Bool} {M : GridMarks v P C Q} {D : Set F}

private theorem specializes_of_dense_constant {Y : Type} [TopologicalSpace Y] (hd : Dense D)
    {f : F → Y} (hf : Continuous f) {y : Y} (h : ∀ i ∈ D, f i = y) (a : F) : y ⤳ f a := by
  refine specializes_iff_forall_open.mpr fun U hu hm ↦ ?_
  obtain ⟨b, hb, hD⟩ := hd.inter_open_nonempty _ (hu.preimage hf) ⟨a, hm⟩
  exact h b hD ▸ (show f b ∈ U from hb)

/-- The marked lines may be restricted to a dense set of vertices
determining self-maps up to specialization. -/
theorem base_fixed_of_determining [T0Space F]
    (e : Space (M.design u) S T ≃ₜ Space (M.design u) S T)
    (hd : Dense D) (hf : ∀ f : F → F, Continuous f → EqOn f id D → ∀ a, a ⤳ f a)
    (hm : ∀ y ∈ marks v P C Q, ¬ y.tag → y.vertex.1 ∈ D → y ∈ M.D)
    (z : CoreBase.Space v P C Q) : e (base z) = base z := by
  refine base_fixed_of_ordinary e (fun g x hx ↦ ?_) z
  by_cases ht : Q = true ∧ 3 < x.time
  · exact axis_fixed g x hx (congrArg Prod.fst (x.whisker ht.1 ht.2))
  refine base_fixed_of_specializes x (fun a ↦ ?_) g
  let w : F → CoreBase.Space v P C Q := fun y ↦
    ⟨(x.time, (y, x.vertex.2), x.tag), x.allowed, fun hQ h3 ↦ (ht ⟨hQ, h3⟩).elim, x.extra⟩
  have hw : Continuous w :=
    (continuous_const.prodMk ((continuous_id.prodMk continuous_const).prodMk
      continuous_const)).subtype_mk _
  let f : F → CoreBase.Space v P C Q := fun y ↦ foot (a (base (w y)))
  have hc : Continuous f := continuous_foot.comp
    (a.continuous.comp ((continuous_base (A := M.design u)).comp hw))
  have he (y : F) (hy : y ∈ D) : f y = w y := by
    have h : a (base (w y)) = base (w y) := by
      refine ordinary_fixed a (w y) hx (fun b hb hb' ↦ hm b hb ?_ ?_)
      · have hn : b.tag = x.tag := by
          change b.val.2.2 = x.tag
          rw [hb']
        rwa [hn]
      · have hn : b.vertex.1 = y := congrArg (fun p : (F × CoreBase.Grid) × Prop ↦ p.1.1) hb'
        rwa [hn]
    change foot (a (base (w y))) = w y
    rw [h]
    rfl
  have hv := continuous_vertex.comp hc
  change x ⤳ f x.vertex.1
  rw [subtype_specializes_iff]
  refine Specializes.prod
    (specializes_of_dense_constant hd (continuous_time.comp hc) ?_ _)
    (Specializes.prod (Specializes.prod (hf _ hv.fst ?_ _)
      (specializes_of_dense_constant hd hv.snd ?_ _))
      (specializes_of_dense_constant hd (continuous_tag.comp hc) ?_ _))
  all_goals
    intro y hy
    simp only [Function.comp_apply, he y hy]
    rfl

/-- In a Hausdorff vertex space any dense set of fully marked ordinary
lines suffices, even when most lines are unmarked. -/
theorem base_fixed_of_dense [T2Space F]
    (e : Space (M.design u) S T ≃ₜ Space (M.design u) S T) (hd : Dense D)
    (hm : ∀ y ∈ marks v P C Q, ¬ y.tag → y.vertex.1 ∈ D → y ∈ M.D)
    (x : CoreBase.Space v P C Q) : e (base x) = base x := by
  refine base_fixed_of_determining e hd (fun f hf he a ↦ ?_) hm x
  exact specializes_iff_eq.mpr (hd.induction (P := fun y ↦ f y = y) (fun y hy ↦ he hy)
    (isClosed_eq hf continuous_id) a).symm

end TopologyByExample.CoreCube.GridMarks
