/-
Copyright (c) 2026 Evgenii Pavlov. All rights reserved.
Portions adapted from TbeOp0688/LindelofLimits.lean.
Copyright (c) 2026 Lucas Wiman. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Evgenii Pavlov, Lucas Wiman (adapted portions)
-/
module

public import TopologyByExample.OpenProblems.ArhangelskiiTkachenkoGroups1
import TopologyByExample.OpenProblems.Solutions.OkunevProduct.Space
import Mathlib.Order.Filter.Cocardinal
import Mathlib.Topology.Ultrafilter
import Mathlib.Topology.Algebra.Order.Field
import Mathlib.Topology.Metrizable.Uniformity

/-!
# Two Lindelöf groups with no common Lindelöf overgroup

We use the Cantor subset B from the formalization of Okunev's example. Let X
be the Cantor space with B made isolated and Y be B with its usual topology.
Both have Lindelöf finite powers. For either space, form the group generated
by its evaluations on all continuous real functions, with pointwise convergence.
It is Lindelöf since it is a countable union of images of finite powers.

In a common Lindelöf overgroup, the products of the two evaluations at t ∈ B
would converge along a free ultrafilter on B. Say t tends to a in Cantor space.
If a ∈ B the Y evaluations converge, and otherwise the X evaluations converge.
So both converge by the group operations. But on the other space the reciprocal
of distance to a, with value zero at a, is continuous and tends to infinity.
It gives a continuous homomorphism to the reals detecting that the corresponding
evaluations cannot even be Cauchy. This argument needs no closedness assumption.

The joint limit argument adapts Lucas Wiman's TBE-OP-0688 solution. The Cantor
partition and Lindelöf theorem are imported from his OkunevProduct development.
This file was written by Codex (OpenAI GPT-6) under the direction of Evgenii Pavlov.
-/

public noncomputable section

open Filter Set Topology TopologicalSpace
namespace TopologyByExample.OpenProblems.Solutions.LindelofPair
open OkunevProduct ArhangelskiiTkachenkoGroups1

section Evaluation

variable {X : Type} [TopologicalSpace X]

private def ev (x : X) : C(X, ℝ) → ℝ := fun f ↦ f x

private theorem continuous_ev : Continuous (ev (X := X)) :=
  continuous_pi fun f ↦ f.continuous

private def spanEv (X : Type) [TopologicalSpace X] : AddSubgroup (C(X, ℝ) → ℝ) where
  carrier := {g | ∃ (n : ℕ) (a : Fin n → ℤ) (x : Fin n → X), ∑ i, a i • ev (x i) = g}
  zero_mem' := ⟨0, Fin.elim0, Fin.elim0, by simp⟩
  add_mem' := by
    rintro _ _ ⟨m, a, x, rfl⟩ ⟨n, b, y, rfl⟩
    refine ⟨m + n, Fin.append a b, Fin.append x y, ?_⟩
    rw [Fin.sum_univ_add]
    simp only [Fin.append_left, Fin.append_right]
  neg_mem' := by
    rintro _ ⟨n, a, x, rfl⟩
    exact ⟨n, -a, x, by simp [Finset.sum_neg_distrib]⟩

private abbrev EvalGroup (X : Type) [TopologicalSpace X] := Multiplicative (spanEv X)

private instance : T2Space (EvalGroup X) := inferInstanceAs (T2Space (spanEv X))

private def point (x : X) : EvalGroup X :=
  Multiplicative.ofAdd ⟨ev x, 1, fun _ ↦ 1, fun _ ↦ x, by simp⟩

private theorem continuous_point : Continuous (point (X := X)) :=
  continuous_ofAdd.comp (continuous_ev.subtype_mk _)

private theorem lindelof_eval (h : ∀ n : ℕ, IsLindelof (univ : Set (Fin n → X))) :
    LindelofSpace (EvalGroup X) := by
  change LindelofSpace (spanEv X)
  apply isLindelof_iff_lindelofSpace.mp
  let w (n : ℕ) (a : Fin n → ℤ) (x : Fin n → X) := ∑ i, a i • ev (x i)
  have hw : (spanEv X : Set (C(X, ℝ) → ℝ)) = ⋃ n, ⋃ a, w n a '' univ := by
    ext g
    change (∃ n a x, w n a x = g) ↔ _
    simp
  rw [hw]
  refine isLindelof_iUnion fun n ↦ isLindelof_iUnion fun a ↦ (h n).image ?_
  exact continuous_finsetSum _ fun i _ ↦
    (continuous_zsmul _).comp (continuous_ev.comp (continuous_apply i))

variable {G : Type} [Group G] [TopologicalSpace G] [IsTopologicalGroup G]

/-- Convergence in an overgroup forces small differences in every real coordinate. -/
private theorem no_limit {I : Type} {F : Filter I} [F.NeBot] {x : I → X} {y : G}
    (e : EvalGroup X →* G) (he : IsEmbedding (e : EvalGroup X → G))
    (h : Tendsto (fun t ↦ e (point (x t))) F (𝓝 y))
    (φ : C(X, ℝ)) (hφ : Tendsto (fun t ↦ φ (x t)) F atTop) : False := by
  have hd : Tendsto (fun z : I × I ↦ point (x z.1) / point (x z.2)) (F ×ˢ F) (𝓝 1) := by
    rw [he.tendsto_nhds_iff]
    simpa only [Function.comp_def, map_one, map_div, div_self'] using
      (h.comp (tendsto_fst (g := F))).div' (h.comp (tendsto_snd (f := F)))
  have hc : Continuous (fun u : EvalGroup X ↦ u.toAdd.val φ) :=
    (continuous_apply φ).comp (continuous_subtypeVal.comp continuous_toAdd)
  have hdiff : Tendsto (fun z : I × I ↦ φ (x z.1) - φ (x z.2)) (F ×ˢ F) (𝓝 0) :=
    (hc.tendsto _).comp hd
  obtain ⟨A, hA, D, hD, hAD⟩ := mem_prod_iff.mp (hdiff.eventually (gt_mem_nhds zero_lt_one))
  obtain ⟨t, ht⟩ := Filter.nonempty_of_mem hD
  obtain ⟨s, hs, hlt⟩ := ((eventually_mem_set.mpr hA).and
    (hφ.eventually (eventually_gt_atTop (1 + φ (x t))))).exists
  have hst : φ (x s) - φ (x t) < 1 := hAD (show (s, t) ∈ A ×ˢ D from ⟨hs, ht⟩)
  exact (not_lt.mpr hlt.le) (sub_lt_iff_lt_add.mp hst)

end Evaluation

private theorem joint_limit {B : Set Cantor} (hB : ¬ B.Countable)
    {G : Type} [TopologicalSpace G] [LindelofSpace G] (f : B → G) :
    ∃ (F : Ultrafilter B) (a : Cantor) (y : G), Tendsto (Subtype.val : B → Cantor) F (𝓝 a) ∧
      Tendsto f F (𝓝 y) ∧ ∀ᶠ t : B in (F : Filter B), t.val ≠ a := by
  let L := (cocountable : Filter B)
  have : NeBot L := by
    apply Filter.neBot_iff.mpr
    intro h
    have hh := mem_cocountable.mp (empty_mem_iff_bot.mpr h)
    apply hB
    rw [compl_empty, countable_univ_iff, countable_coe_iff] at hh
    exact hh
  have : CountableInterFilter L :=
    ⟨fun s hs h ↦ mem_cocountable.mpr (by
      rw [compl_sInter, sUnion_image]
      exact hs.biUnion (fun t ht ↦ mem_cocountable.mp (h t ht)))⟩
  obtain ⟨y, -, hy⟩ := isLindelof_univ (f := map f L) (by simp)
  obtain ⟨F, hF, hfy⟩ := mapClusterPt_iff_ultrafilter.mp (show MapClusterPt y L f from hy)
  obtain ⟨a, -, ha⟩ := isCompact_univ.ultrafilter_le_nhds (F.map Subtype.val) (by simp)
  refine ⟨F, a, y, ha, hfy, hF (mem_cocountable.mpr ?_)⟩
  apply Set.Subsingleton.countable
  intro s hs t ht
  simp only [mem_compl_iff, mem_ofPred_eq, not_not] at hs ht
  exact Subtype.ext (hs.trans ht.symm)

/-- TBE-OP-0658. Even two abelian Lindelöf groups need not have a common
Lindelöf overgroup. The overgroup is allowed to be nonabelian. -/
public theorem op0658 : ¬ At515TwoLindelofGroupsEmbedInLindelofGroup := by
  intro h
  obtain ⟨B, hB, hgood⟩ := exists_reserved
  have hX : LindelofSpace (EvalGroup (XB B)) := lindelof_eval (isLindelof_univ_pow hgood)
  have hY : LindelofSpace (EvalGroup B) := lindelof_eval fun _ ↦ isLindelof_univ
  obtain ⟨G, _, _, e, d, hg, _, hl, he, hd⟩ :=
    h (EvalGroup (XB B)) (EvalGroup B) inferInstance inferInstance hX
      inferInstance inferInstance hY
  let p (t : B) := e (point (ofC t.val))
  let q (t : B) := d (point t)
  obtain ⟨F, a, y, ha, hy, hne⟩ := joint_limit hB (fun t ↦ p t * q t)
  let := metrizableSpaceMetric Cantor
  have hzero : Tendsto (fun t : B ↦ dist t.val a) F (𝓝[>] 0) := by
    refine tendsto_nhdsWithin_iff.mpr ⟨?_, hne.mono fun _ ht ↦ dist_pos.mpr ht⟩
    simpa using ha.dist (tendsto_const_nhds (x := a))
  have hinf := tendsto_inv_nhdsGT_zero.comp hzero
  by_cases hab : a ∈ B
  · have hb : Tendsto (fun t : B ↦ t) F (𝓝 (⟨a, hab⟩ : B)) := tendsto_subtype_rng.mpr ha
    have hq : Tendsto q F (𝓝 (q ⟨a, hab⟩)) :=
      ((hd.continuous.comp continuous_point).tendsto _).comp hb
    have hp : Tendsto p F (𝓝 (y / q ⟨a, hab⟩)) := by
      simpa only [mul_div_cancel_right] using hy.div' hq
    have hc : Continuous (fun x : XB B ↦ (dist (toC x) a)⁻¹) := by
      refine continuous_iff_continuousAt.mpr fun x ↦ ?_
      by_cases hx : toC x = a
      · have ho : IsOpen ({x} : Set (XB B)) := isOpen_singleton_XB (hx ▸ hab : toC x ∈ B)
        rw [ContinuousAt, (isOpen_singleton_iff_nhds_eq_pure x).mp ho]
        exact tendsto_pure_nhds _ _
      · exact (continuous_toC.dist continuous_const).continuousAt.inv₀ (dist_ne_zero.mpr hx)
    exact no_limit (x := fun t : B ↦ ofC t.val) e he hp ⟨_, hc⟩ hinf
  · have hb : Tendsto (fun t : B ↦ ofC (B := B) t.val) F (𝓝 (ofC a)) := by
      intro O hO
      obtain ⟨V, hV, hVO⟩ := exists_of_mem_nhds_XB (x := ofC a) hab hO
      exact mem_of_superset (ha hV) fun t ht ↦ hVO (a := ofC t) ht
    have hp : Tendsto p F (𝓝 (e (point (ofC a)))) :=
      ((he.continuous.comp continuous_point).tendsto _).comp hb
    have hq : Tendsto q F (𝓝 ((e (point (ofC a)))⁻¹ * y)) := by
      simpa only [inv_mul_cancel_left] using hp.inv.mul hy
    have hc : Continuous (fun t : B ↦ (dist t.val a)⁻¹) :=
      (continuous_subtypeVal.dist continuous_const).inv₀ fun t ↦
        dist_ne_zero.mpr fun hta ↦ hab (hta ▸ t.property)
    exact no_limit (x := fun t : B ↦ t) d hd hq ⟨_, hc⟩ hinf

/-- TBE-OP-0860. In particular closed embeddings cannot always be found. -/
public theorem op0860 : ¬ At516TwoLindelofGroupsClosedEmbedInLindelofGroup := by
  intro h
  apply op0658
  intro X Y _ _ _ _ hx tx lx hy ty ly
  obtain ⟨G, _, _, e, d, hg, tg, lg, he, hd⟩ := h X Y hx tx lx hy ty ly
  exact ⟨G, _, _, e, d, hg, tg, lg, he.isEmbedding, hd.isEmbedding⟩

/-- TBE-OP-1926. Repeat the second group to make a countable family. -/
public theorem op1926 : ¬ At517CountableFamilyLindelofGroupsEmbedInLindelofGroup := by
  intro h
  apply op0658
  intro X Y _ _ _ _ hx tx lx hy ty ly
  let F : ℕ → Type := fun n ↦ Nat.casesOn n X (fun _ ↦ Y)
  let gr : ∀ n, Group (F n) := by
    rintro (_ | n)
    · exact inferInstanceAs (Group X)
    · exact inferInstanceAs (Group Y)
  let top : ∀ n, TopologicalSpace (F n) := by
    rintro (_ | n)
    · exact inferInstanceAs (TopologicalSpace X)
    · exact inferInstanceAs (TopologicalSpace Y)
  obtain ⟨G, g, t, hg, tg, lg, he⟩ := @h F gr top (by
    rintro (_ | n)
    · exact ⟨hx, tx, lx⟩
    · exact ⟨hy, ty, ly⟩)
  obtain ⟨e, h₀⟩ := he 0
  obtain ⟨d, h₁⟩ := he 1
  exact ⟨G, g, t, e, d, hg, tg, lg, h₀, h₁⟩

/-- TBE-OP-2347. The closed version for countable families also fails. -/
public theorem op2347 : ¬ At517CountableFamilyLindelofGroupsClosedEmbedInLindelofGroup := by
  intro h
  apply op1926
  intro F _ _ hF
  obtain ⟨G, g, t, hg, tg, lg, he⟩ := h F hF
  refine ⟨G, g, t, hg, tg, lg, fun n ↦ ?_⟩
  obtain ⟨e, h⟩ := he n
  exact ⟨e, h.isEmbedding⟩

end TopologyByExample.OpenProblems.Solutions.LindelofPair
