/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module


public import TopologyByExample.OpenProblems.ArhangelskiiTkachenkoGroups2
import TopologyByExample.Crosswalk.AssertDecl
public import TopologyByExample.OpenProblems.Resolved.ProfileParaLifting
import Mathlib.Tactic

/-!
# Real functions on pseudo-ℵ₁-compact paratopological P-groups

Compare two points in one coset at each stage of a descending chain
of subgroups. The lifting property forces both function values to
agree at some stage.

This file was written by Codex (OpenAI's AI model) working under the
direction of David R. MacIver.
-/

open Set Filter Topology Function

namespace TopologyByExample.OpenProblems.Resolved.ParaInversion

open ArhangelskiiTkachenkoGroups2
open TopologyByExample.DowkerAlephTwo (Omega1 countable_Iio_omega1 mk_omega1)
open TopologicalSpace

open Solutions.TbeOp2343

variable {G : Type} [Group G] [TopologicalSpace G] [IsTopologicalGroup G]

private abbrev Base (G : Type) [Group G] [TopologicalSpace G] :=
  {H : Subgroup G // IsOpen (H : Set G)}

omit [IsTopologicalGroup G] in
private lemma shrink (hp : IsPSpace G) (s : Base G → Base G) :
    ∃ H : Omega1 → Base G, ∀ i j, i < j →
      (H j).val ≤ (H i).val ∧ (H j).val ≤ (s (H i)).val := by
  have step (i : Omega1) (f : ∀ j : Omega1, j < i → Base G) :
      ∃ H : Base G, ∀ j, ∀ h : j < i,
        H.val ≤ (f j h).val ∧ H.val ≤ (s (f j h)).val := by
    let D (j : Omega1) :=
      if h : j < i then (f j h).val ⊓ (s (f j h)).val else ⊤
    have ho (j) (hj : j ∈ Iio i) : IsOpen (D j : Set G) := by
      simp only [D, dite_eq_left (show j < i from hj)]
      exact (f j hj).property.inter (s (f j hj)).property
    refine ⟨⟨_, open_meet hp (countable_Iio_omega1 i) ho⟩, fun j hj ↦ ?_⟩
    apply le_inf_iff.mp
    rw [show (f j hj).val ⊓ (s (f j hj)).val = D j by simp [D, hj]]
    exact iInf₂_le j hj
  choose F hF using step
  let H := wellFounded_lt.fix (C := fun _ : Omega1 ↦ Base G) F
  refine ⟨H, fun i j hij ↦ ?_⟩
  rw [show H j = F j (fun k _ ↦ H k) from WellFounded.fix_eq _ _ _]
  exact hF j _ i hij

omit [TopologicalSpace G] [IsTopologicalGroup G] in
private lemma translate {x y : G} {H W : Subgroup G} {K : Omega1 → Subgroup G}
    (hl : ∀ y ∈ H, ∃ w ∈ W, ∀ j, y⁻¹ * w ∈ K j) (hy : x⁻¹ * y ∈ H)
    {f : G → ℝ} (hw : ∀ z, x⁻¹ * z ∈ W → f z = f x)
    (hf : ∃ j, ∀ z, y⁻¹ * z ∈ K j → f z = f y) : f y = f x := by
  obtain ⟨w, h, h'⟩ := hl _ hy
  obtain ⟨j, hj⟩ := hf
  have he := h' j
  rw [mul_inv_rev, inv_inv, mul_assoc] at he
  exact (hj (x * w) he).symm.trans (hw _ (by simpa using h))

/-- A continuous real function on a pseudo-ℵ₁-compact topological P-group
is constant on the cosets of a single open subgroup. -/
public theorem uniform (hp : IsPSpace G) (ha : IsPseudoAlephOneCompact G)
    {f : G → ℝ} (hf : Continuous f) :
    ∃ H : Subgroup G, IsOpen (H : Set G) ∧ ∀ x y, x⁻¹ * y ∈ H → f y = f x := by
  have localize (x : G) : ∃ W : Base G, ∀ y, x⁻¹ * y ∈ W.val → f y = f x := by
    have ho : IsOpen (f ⁻¹' {f x}) := by
      obtain ⟨U, hu, he⟩ := (isClosed_singleton.isGδ.preimage hf :
        IsGδ (f ⁻¹' {f x})).eq_iInter_nat
      exact he.symm ▸ hp _ hu
    have hn : (x * ·) ⁻¹' (f ⁻¹' {f x}) ∈ 𝓝 (1 : G) :=
      (ho.preimage (continuous_const.mul continuous_id)).mem_nhds (by simp)
    obtain ⟨W, hw, hs⟩ := exists_openSubgroup_subset hp hn
    refine ⟨⟨W, hw⟩, fun y hy ↦ ?_⟩
    have he : f (x * (x⁻¹ * y)) = f x := hs hy
    simpa using he
  choose W hW using localize
  by_contra! h
  choose a b hab hne using fun H : Base G ↦ h H.val H.property
  let s (H : Base G) : Base G := ⟨(W (a H)).val ⊓ (W (b H)).val,
    (W (a H)).property.inter (W (b H)).property⟩
  obtain ⟨H, hs⟩ := shrink hp s
  have hm : Antitone (fun i ↦ (H i).val) := by
    intro i j hij
    rcases hij.eq_or_lt with rfl | hl
    · exact le_rfl
    exact (hs _ _ hl).1
  obtain ⟨x, hx⟩ := cluster hp ha (fun i ↦ (H i).property) hm (fun i ↦ a (H i))
  obtain ⟨i, hi⟩ := lift_cosets hp ha (fun i ↦ (H i).property) hm _ (W x).property
  obtain ⟨j, hj, hj'⟩ := hx i
  have hb : x⁻¹ * b (H j) ∈ (H i).val := by
    simpa using (H i).val.mul_mem hj' (hm hj (hab (H j)))
  obtain ⟨k, hk⟩ := bound (countable_singleton j)
  have hk' := (hs j k (hk _ rfl)).2
  apply hne (H j)
  exact (translate hi hb (hW x) ⟨k, fun z hz ↦ hW _ _ (hk' hz).2⟩).trans
    (translate hi hj' (hW x) ⟨k, fun z hz ↦ hW _ _ (hk' hz).1⟩).symm

/-- Every regular pseudo-ℵ₁-compact paratopological P-group is
ℝ₃-factorizable, using countable discrete quotients. -/
public theorem op4171 :
    RegularPseudoAlephOneCompactParatopologicalPGroupRThreeFactorizable := by
  intro G _ _ hg hr _ hp ha f hf
  have : IsTopologicalGroup G := topological hg hp ha
  obtain ⟨H, ho, hs⟩ := uniform hp ha hf
  have hd := open_core hp ha ho
  have := countable_quotient ha hd
  have := QuotientGroup.discreteTopology hd
  let q := QuotientGroup.mk' H.normalCore
  have hq : Surjective q := QuotientGroup.mk_surjective
  refine ⟨G ⧸ H.normalCore, _, _, q, f ∘ invFun q, continuous_mul,
    inferInstance, inferInstance, inferInstance, QuotientGroup.continuous_mk, hq,
    continuous_of_discreteTopology, fun x ↦ ?_⟩
  exact hs _ _ (H.normalCore_le (QuotientGroup.eq.mp (rightInverse_invFun hq (q x))))

assert_standard_axioms op4171

end TopologyByExample.OpenProblems.Resolved.ParaInversion
