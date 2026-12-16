/-
Copyright (c) 2026 Evgenii Pavlov, Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Evgenii Pavlov, Deklan Webster
-/
module

import Mathlib.Topology.TietzeExtension
public import TopologyByExample.OpenProblems.FrontierMined.Curated100Shard01
public import TopologyByExample.OpenProblems.FrontierMined.Curated100Shard02
public import TopologyByExample.OpenProblems.FrontierMined.Curated100Shard03
public import TopologyByExample.OpenProblems.FrontierMined.Curated100Shard04
public import TopologyByExample.OpenProblems.FrontierMined.Curated100Shard05
public import TopologyByExample.OpenProblems.FrontierMined.Curated100Shard06
public import TopologyByExample.OpenProblems.FrontierMined.Curated100Shard07
public import TopologyByExample.OpenProblems.FrontierMined.Curated100Shard08
public import TopologyByExample.OpenProblems.Resolved.FrontierMinedCurated100Shard01
public import TopologyByExample.OpenProblems.Resolved.FrontierMinedCurated100Shard06
import TopologyByExample.Spaces.CWManifoldLandmarks
public import TopologyByExample.Spaces.FiniteSupportCocountable
import TopologyByExample.Spaces.RigidTreeExamples
import TopologyByExample.Theorems.CWComplexExclusions
import TopologyByExample.Theorems.Category
import TopologyByExample.Theorems.CompactHausdorffCore
import TopologyByExample.Theorems.CompactHausdorffRadialCorsonTheorems
public import TopologyByExample.Theorems.CompactnessVariants
import TopologyByExample.Theorems.CuratedPruningPass1
import TopologyByExample.Theorems.Disconnectedness
import TopologyByExample.Theorems.DomainTheoryCore
import TopologyByExample.Theorems.FullNormality
import TopologyByExample.Theorems.KCSquare
import TopologyByExample.Theorems.PolishSpacesCore
import TopologyByExample.Theorems.SparseTwin009
import TopologyByExample.Theorems.SparseTwin016
import TopologyByExample.Theorems.SparseTwin059
import TopologyByExample.Theorems.UniqueSequentialLimits

/-!
# `TopologyByExample.OpenProblems.Resolved.MultiCatLayer005`

DAG-level domain-clustered bundle of 8 module(s) for parallel build speed.

This file was consolidated by Antigravity (Google's AI model) working under the
direction of David R. MacIver, who reviews it and is responsible for it.
-/

-- Source: SphereSigns.lean
section _Consolidated_001

/-!
# A finite model of the two-sphere

Record the signs of the nonzero coordinates of a point on the unit sphere.
The finite space of sign patterns carries the upper set topology for
inclusion of signed supports. We prove that every continuous family of
patterns over a metric space lifts to the sphere, even with a prescribed
lift on a nonempty closed subset.

For each positive or negative part, use Tietze extension to keep the
prescribed values and impose zeros wherever this sign is absent. Add
distance to that closed set to ensure strict positivity elsewhere. Then
subtract the negative parts from the positive ones and normalize.

Lifting loops with endpoints prescribed proves simple connectivity.
Lifting homotopies relative to the ends and boundary of a cube detects
the nontrivial higher homotopy of the sphere.

This file was written by Codex (OpenAI GPT-6) under the direction of Evgenii Pavlov.
-/

open Set Topology TopologicalSpace Cardinal Metric
open scoped unitInterval

namespace TopologyByExample.OpenProblems.Solutions.SphereSigns

open FrontierMined Topology.IsUpperSet

private abbrev E := EuclideanSpace ℝ (Fin 3)
private abbrev S := EuclSphere 2
private abbrev Tag := Fin 3 × Bool

private def signs (x : S) : Set Tag :=
  {p | if p.2 then 0 < x.val p.1 else 0 < -x.val p.1}

private abbrev X := range signs
private instance : TopologicalSpace X := Topology.upperSet _
private instance : Topology.IsUpperSet X := ⟨rfl⟩

private def q : C(S, X) where
  toFun x := ⟨signs x, mem_range_self _⟩
  continuous_toFun := by
    refine continuous_def.mpr fun U hu ↦ isOpen_iff_mem_nhds.mpr fun x hx ↦ ?_
    have ho (p : Tag) : IsOpen {y : S | p ∈ signs y} := by
      rcases p with ⟨i, t⟩
      have h : Continuous fun y : S ↦ y.val i :=
        (PiLp.continuous_apply 2 (fun _ : Fin 3 ↦ ℝ) i).comp continuous_subtypeVal
      cases t
      · exact isOpen_lt continuous_const h.neg
      · exact isOpen_lt continuous_const h
    have hi := (signs x).toFinite.isOpen_biInter (f := fun p ↦ {y | p ∈ signs y}) fun p _ ↦ ho p
    refine Filter.mem_of_superset (hi.mem_nhds (mem_iInter₂.mpr (fun _ h ↦ h))) ?_
    intro y hy
    exact isOpen_iff_isUpperSet.mp hu (show signs x ⊆ signs y from fun _ hp ↦
      mem_iInter₂.mp hy _ hp) hx

private theorem surj : Function.Surjective q := by
  rintro ⟨_, x, rfl⟩
  exact ⟨x, rfl⟩

variable {A : Type} [MetricSpace A] {D : Set A}

private theorem part (hd : IsClosed D) (hn : D.Nonempty) {f : A → ℝ}
    (hf : ContinuousOn f D) (ho : IsOpen {x | 0 < f x}) :
    ∃ g : C(A, ℝ), (∀ x ∈ D, g x = max (f x) 0) ∧
      (∀ x, 0 < f x → 0 < g x) ∧ ∀ x, f x ≤ 0 → g x = 0 := by
  let Z := {x | 0 < f x}ᶜ
  let K := D ∪ Z
  have hk : IsClosed K := hd.union ho.isClosed_compl
  have hne : K.Nonempty := hn.mono subset_union_left
  have hc : ContinuousOn (fun x ↦ max (f x) 0) K := by
    refine (hf.sup (continuousOn_const (c := (0 : ℝ)))).union_of_isClosed ?_ hd ho.isClosed_compl
    exact continuousOn_const.congr fun _ hx ↦ max_eq_right (le_of_not_gt hx)
  let F : C(K, ℝ) := ⟨_, continuousOn_iff_continuous_domRestrict.mp hc⟩
  obtain ⟨G, he⟩ := ContinuousMap.exists_restrict_eq hk F
  let g : C(A, ℝ) := ⟨fun x ↦ |G x| + infDist x K,
    G.continuous.abs.add (continuous_infDist_pt _)⟩
  have eq (x : A) (hx : x ∈ K) : g x = max (f x) 0 := by
    have e : G x = max (f x) 0 := DFunLike.congr_fun he ⟨x, hx⟩
    change |G x| + infDist x K = _
    rw [e, infDist_zero_of_mem hx, add_zero, abs_of_nonneg (le_max_right _ _)]
  refine ⟨g, fun x hx ↦ eq x (.inl hx), ?_, ?_⟩
  · intro x hx
    by_cases h : x ∈ K
    · rw [eq x h, max_eq_left hx.le]
      exact hx
    exact add_pos_of_nonneg_of_pos (abs_nonneg _) ((hk.notMem_iff_infDist_pos hne).mp h)
  · intro x hx
    exact (eq x (.inr (not_lt.mpr hx))).trans (max_eq_right hx)

private theorem coord (hd : IsClosed D) (hn : D.Nonempty) {f : A → ℝ}
    (hf : ContinuousOn f D) (hp : IsOpen {x | 0 < f x}) (hm : IsOpen {x | 0 < -f x}) :
    ∃ g : C(A, ℝ), EqOn g f D ∧ ∀ x,
      (0 < g x ↔ 0 < f x) ∧ (0 < -g x ↔ 0 < -f x) := by
  obtain ⟨p, ep, pp, zp⟩ := part hd hn hf hp
  obtain ⟨m, em, pm, zm⟩ := part hd hn hf.neg hm
  refine ⟨p - m, ?_, fun x ↦ ?_⟩
  · intro x hx
    change p x - m x = f x
    rw [ep x hx, em x hx, Pi.neg_apply]
    rcases le_total 0 (f x) with h | h
    · rw [max_eq_left h, max_eq_right (neg_nonpos.mpr h), sub_zero]
    · rw [max_eq_right h, max_eq_left (neg_nonneg.mpr h), zero_sub, neg_neg]
  · simp only [ContinuousMap.sub_apply]
    rcases lt_trichotomy 0 (f x) with h | h | h
    · have := pp x h
      rw [zm x (neg_nonpos.mpr h.le)]
      constructor <;> constructor <;> intro <;> linarith
    · rw [zp x h.ge, zm x (neg_nonpos.mpr h.le)]
      simp [h.symm]
    · have := pm x (neg_pos.mpr h)
      rw [zp x h.le]
      constructor <;> constructor <;> intro <;> linarith


private theorem lift (hd : IsClosed D) (hn : D.Nonempty) (u : C(A, X)) (v : A → S)
    (hv : ContinuousOn v D) (he : ∀ a ∈ D, q (v a) = u a) :
    ∃ g : C(A, S), EqOn g v D ∧ ∀ a, q (g a) = u a := by
  classical
  choose r hr using surj
  let f (a : A) := if a ∈ D then v a else r (u a)
  have ev (a : A) (ha : a ∈ D) : f a = v a := ite_eq_left ha
  have hf : ContinuousOn f D := hv.congr ev
  have ef (a : A) : q (f a) = u a := by
    by_cases ha : a ∈ D
    · exact (congrArg q (ev a ha)).trans (he a ha)
    · simp [f, ha, hr]
  have ho (p : Tag) : IsOpen {a | p ∈ signs (f a)} := by
    have h : IsOpen {x : X | p ∈ x.val} :=
      isOpen_iff_isUpperSet.mpr (fun _ _ h hp ↦ h hp)
    have eq : {a | p ∈ signs (f a)} = u ⁻¹' {x | p ∈ x.val} := by
      ext a
      change p ∈ (q (f a)).val ↔ p ∈ (u a).val
      rw [ef]
    rw [eq]
    exact h.preimage u.continuous
  choose w ew hw using fun i : Fin 3 ↦ coord hd hn
    (f := fun a ↦ (f a).val i)
    (((PiLp.continuous_apply 2 (fun _ : Fin 3 ↦ ℝ) i).comp
      continuous_subtypeVal).comp_continuousOn hf)
    (ho (i, true)) (ho (i, false))
  let W (a : A) : E := WithLp.toLp 2 (fun i ↦ w i a)
  have hW : Continuous W := (PiLp.continuous_toLp 2 (fun _ : Fin 3 ↦ ℝ)).comp
    (continuous_pi fun i ↦ (w i).continuous)
  have hnW (a : A) : 0 < ‖W a‖ := by
    refine norm_pos_iff.mpr ?_
    intro h
    have hz : (f a).val = 0 := by
      ext i
      have e : w i a = 0 := congrArg (fun v : E ↦ v i) h
      have h₁ := (hw i a).1
      have h₂ := (hw i a).2
      rw [e] at h₁ h₂
      change (f a).val i = 0
      exact le_antisymm (le_of_not_gt (fun hp ↦ (lt_irrefl _) (h₁.mpr hp)))
        (le_of_not_gt (fun hn ↦ by simpa using h₂.mpr (neg_pos.mpr hn)))
    have eq := mem_sphere_zero_iff_norm.mp (f a).property
    simp [hz] at eq
  let g : C(A, S) := ⟨fun a ↦ ⟨‖W a‖⁻¹ • W a, mem_sphere_zero_iff_norm.mpr (by
      rw [norm_smul, Real.norm_eq_abs, abs_of_pos (inv_pos.mpr (hnW a)),
        inv_mul_cancel₀ (hnW a).ne'])⟩,
    ((hW.norm.inv₀ (fun a ↦ (hnW a).ne')).smul hW).subtype_mk _⟩
  refine ⟨g, ?_, fun a ↦ ?_⟩
  · intro a ha
    have eq : W a = (f a).val := by ext i; exact ew i ha
    apply Subtype.ext
    change ‖W a‖⁻¹ • W a = (v a).val
    rw [eq, ev a ha, mem_sphere_zero_iff_norm.mp (v a).property, inv_one, one_smul]
  · rw [← ef a]
    apply Subtype.ext
    ext ⟨i,t⟩
    have hp := inv_pos.mpr (hnW a)
    cases t
    · change 0 < -(‖W a‖⁻¹ * w i a) ↔ 0 < -(f a).val i
      rw [← mul_neg, mul_pos_iff_of_pos_left hp]
      exact (hw i a).2
    · change 0 < ‖W a‖⁻¹ * w i a ↔ 0 < (f a).val i
      rw [mul_pos_iff_of_pos_left hp]
      exact (hw i a).1


private instance : SimplyConnectedSpace X := by
  have : SimplyConnectedSpace S := CWManifolds.sphere_simplyConnected
  refine simply_connected_iff_loops_nullhomotopic.mpr
    ⟨surj.pathConnectedSpace q.continuous, fun x p ↦ ?_⟩
  obtain ⟨b, rfl⟩ := surj x
  have he : ∀ t ∈ ({0,1} : Set I), q b = p.toContinuousMap t := by
    rintro _ (rfl | h)
    · exact p.source.symm
    · rw [mem_singleton_iff.mp h]
      exact p.target.symm
  obtain ⟨g, eg, hg⟩ := lift (Set.toFinite _).isClosed ⟨0, by simp⟩ p.toContinuousMap
    (fun _ ↦ b) continuousOn_const he
  let l : Path b b := ⟨g, eg (by simp), eg (by simp)⟩
  have e : l.map q.continuous = p := by ext1; exact funext hg
  rw [← e]
  exact (SimplyConnectedSpace.paths_homotopic l (Path.refl b)).map q

private theorem reflects [Nonempty A] (hd : IsClosed D) {u v : C(A, S)} {b : S}
    (hu : ∀ x ∈ D, u x = b) (hv : ∀ x ∈ D, v x = b)
    (h : (q.comp u).HomotopicRel (q.comp v) D) : u.HomotopicRel v D := by
  classical
  obtain ⟨H⟩ := h
  let B := {p : I × A | p.1 = 0}
  let C := {p : I × A | p.1 = 1}
  let T := (Prod.snd : I × A → A) ⁻¹' D
  let F (p : I × A) := if p.1 = 1 then v p.2 else u p.2
  have hB : IsClosed B := isClosed_singleton.preimage continuous_fst
  have hC : IsClosed C := isClosed_singleton.preimage continuous_fst
  have hT : IsClosed T := hd.preimage continuous_snd
  have eB (p : I × A) (hp : p ∈ B) : F p = u p.2 := by
    simp [F, show p.1 = 0 from hp]
  have eC (p : I × A) (hp : p ∈ C) : F p = v p.2 :=
    ite_eq_left (show p.1 = 1 from hp)
  have eT (p : I × A) (hp : p ∈ T) : F p = u p.2 := by
    simp [F, hu _ hp, hv _ hp]
  have hf : ContinuousOn F (B ∪ T ∪ C) :=
    ((u.continuous.comp continuous_snd).continuousOn.congr (fun p hp ↦
      Or.elim hp (eB p) (eT p))).union_of_isClosed
        ((v.continuous.comp continuous_snd).continuousOn.congr eC) (hB.union hT) hC
  have eq : ∀ p ∈ B ∪ T ∪ C, q (F p) = H.toContinuousMap p := by
    rintro ⟨t,x⟩ ((ht | hx) | ht)
    · rw [eB _ ht, show t = 0 from ht]
      exact (H.map_zero_left x).symm
    · rw [eT _ hx]
      exact (H.prop' t x hx).symm
    · rw [eC _ ht, show t = 1 from ht]
      exact (H.map_one_left x).symm
  obtain ⟨a⟩ := ‹Nonempty A›
  obtain ⟨g, eg, -⟩ := lift ((hB.union hT).union hC)
    ⟨(0, a), .inl (.inl rfl)⟩ H.toContinuousMap F hf eq
  exact ⟨{
    toContinuousMap := g
    map_zero_left := fun x ↦ (eg (.inl (.inl rfl))).trans (eB (0,x) rfl)
    map_one_left := fun x ↦ (eg (.inr rfl)).trans (eC (1,x) rfl)
    prop' := fun t x hx ↦ (eg (.inl (.inr hx))).trans (eT (t,x) hx) }⟩

private theorem higher : ¬AsphericalSpace X := by
  intro he
  apply CWManifolds.sphere_not_aspherical
  refine ⟨fun b n hn ↦ ⟨fun p r ↦ ?_⟩⟩
  refine Quotient.inductionOn₂ p r fun u v ↦ Quotient.sound ?_
  let proj (w : GenLoop (Fin n) S b) : GenLoop (Fin n) X (q b) :=
    ⟨q.comp w.val, fun t ht ↦ congrArg q (w.property t ht)⟩
  have eq := (he.out (q b) n hn).elim
    (Quotient.mk (GenLoop.Homotopic.setoid (Fin n) (q b)) (proj u))
    (Quotient.mk (GenLoop.Homotopic.setoid (Fin n) (q b)) (proj v))
  have hd : IsClosed (Cube.boundary (Fin n)) := by
    have h : Cube.boundary (Fin n) =
        ⋃ i : Fin n, (fun x : Fin n → I ↦ x i) ⁻¹' {0, 1} := by
      ext x
      simp [Cube.boundary]
    rw [h]
    exact isClosed_iUnion_of_finite fun i ↦ (Set.toFinite _).isClosed.preimage (continuous_apply i)
  exact reflects hd u.property v.property (Quotient.exact eq)

private theorem not_contr : ¬ContractibleSpace X := fun _ ↦
  higher CWComplexes.contractible_aspherical


private instance : PSpace X where
  isOpen_of_isGδ S hs := by
    obtain ⟨U, hu, rfl⟩ := hs.eq_iInter_nat
    exact isOpen_iInter hu

private instance : ScatteredSpace X where
  eq_empty_of_preperfect U h := by
    by_contra hs
    obtain ⟨x, hx, hm⟩ := U.toFinite.exists_maximal (ne_empty_iff_nonempty.mp hs)
    have ho : IsOpen (Ici x) := isOpen_iff_isUpperSet.mpr (IsUpperSet.Ici x)
    obtain ⟨y, ⟨hy, hys⟩, ne⟩ := accPt_iff_nhds.mp (h x hx) _ (ho.mem_nhds self_mem_Ici)
    exact ne (le_antisymm (hm hys hy) hy)

private theorem small : #X < 𝔠 := mk_le_aleph0.trans_lt aleph0_lt_continuum

public section

/-- TBE-OP-8643. Finite, not aspherical. -/
theorem op8643 : Curated100Frontier8643 :=
  ⟨X, inferInstance, inferInstance, higher⟩

/-- TBE-OP-9462. Admitting a countable dispersion set, not aspherical. -/
theorem op9462 : Curated100Frontier9462 :=
  ⟨X, inferInstance, inferInstance, higher⟩

/-- TBE-OP-9740. Countable, not aspherical. -/
theorem op9740 : Curated100Frontier9740 :=
  ⟨X, inferInstance, inferInstance, higher⟩

/-- TBE-OP-10154. Size below the continuum, not aspherical. -/
theorem op10154 : Curated100Frontier10154 :=
  ⟨X, inferInstance, small, higher⟩

/-- TBE-OP-10156. A $P$-space, not aspherical. -/
theorem op10156 : Curated100Frontier10156 :=
  ⟨X, inferInstance, inferInstance, higher⟩

/-- TBE-OP-10158. Not aspherical, not admitting a nontrivial convergent sequence. -/
theorem op10158 : Curated100Frontier10158 :=
  ⟨X, inferInstance, higher, CompactHausdorff.finite_not_hasNontrivialConvergentSequence⟩

/-- TBE-OP-10180. Alexandrov, not aspherical. -/
theorem op10180 : Curated100Frontier10180 :=
  ⟨X, inferInstance, inferInstance, higher⟩

/-- TBE-OP-10182. Anticompact, not aspherical. -/
theorem op10182 : Curated100Frontier10182 :=
  ⟨X, inferInstance, inferInstance, higher⟩

/-- TBE-OP-10246. Finite, simply connected, not contractible. -/
theorem op10246 : Curated100Frontier10246 :=
  ⟨X, inferInstance, inferInstance, inferInstance, not_contr⟩

/-- TBE-OP-10511. Noetherian, not aspherical. -/
theorem op10511 : Curated100Frontier10511 :=
  ⟨X, inferInstance, inferInstance, higher⟩

/-- TBE-OP-10785. A $P$-space, simply connected, not contractible. -/
theorem op10785 : Curated100Frontier10785 :=
  ⟨X, inferInstance, inferInstance, inferInstance, not_contr⟩

/-- TBE-OP-10786. Simply connected, not contractible, no nontrivial convergent sequence. -/
theorem op10786 : Curated100Frontier10786 :=
  ⟨X, inferInstance, inferInstance, not_contr,
    CompactHausdorff.finite_not_hasNontrivialConvergentSequence⟩

/-- TBE-OP-10815. Alexandrov, simply connected, not contractible. -/
theorem op10815 : Curated100Frontier10815 :=
  ⟨X, inferInstance, inferInstance, inferInstance, not_contr⟩

/-- TBE-OP-10818. Anticompact, simply connected, not contractible. -/
theorem op10818 : Curated100Frontier10818 :=
  ⟨X, inferInstance, inferInstance, inferInstance, not_contr⟩

/-- TBE-OP-10907. Scattered, not aspherical. -/
theorem op10907 : Curated100Frontier10907 :=
  ⟨X, inferInstance, inferInstance, higher⟩

end

end TopologyByExample.OpenProblems.Solutions.SphereSigns

end _Consolidated_001

-- Source: TbeOp10374.lean
section _Consolidated_002

/-!
# A homogeneous locally relatively compact space that is not core-compact (TBE-OP-10374)

A compact space is locally relatively compact (the whole space is an open set with compact
closure). The compact homogeneous space that is not core-compact of
`TopologyByExample.OpenProblems.Solutions.FinsetArmTails` therefore settles TBE-OP-10374.

This file was written by Claude Opus 5.5 (Anthropic's AI model) working under the direction of
Deklan Webster.
-/

@[expose] public section

namespace TopologyByExample.OpenProblems.Solutions.TbeOp10374

/-- TBE-OP-10374 holds. -/
theorem curated100Frontier10374 :
    TopologyByExample.OpenProblems.FrontierMined.Curated100Frontier10374 := by
  obtain ⟨X, t, hc, hh, hn⟩ := FinsetArmTails.curated100Frontier9518
  exact ⟨X, t, hh, inferInstance, hn⟩

end TopologyByExample.OpenProblems.Solutions.TbeOp10374

end

end _Consolidated_002

-- Source: TbeOp6655/Cocountable.lean
section _Consolidated_003

/-!
# Further properties of the finite support extension of the cocountable reals

This file was written by Codex (OpenAI's AI model) working under the direction of
Deklan Webster.
-/

public section

open Set Filter Topology TopologicalSpace

namespace TopologyByExample.OpenProblems.Solutions.TbeOp6655.Cocountable

open FrontierMined FiniteSupportExtension

private theorem has_anticompact : AnticompactSpace CocountableReals := inferInstance

private theorem has_ultraconnected : UltraconnectedSpace CocountableReals := inferInstance

private theorem no_nontrivialConvergentSequence : ¬(HasNontrivialConvergentSequence
    CocountableReals) :=
  not_hasNontrivialConvergentSequence_of_anticompactSpace

/-- TBE-OP-7514 follows from the finite support extension of the cocountable reals. -/
theorem op7514 : Curated100Frontier7514 :=
  ⟨CocountableReals, inferInstance, has_anticompact, has_ultraconnected,
    CocountableReals.not_countablyTightSpace⟩

/-- TBE-OP-9086 follows from the finite support extension of the cocountable reals. -/
theorem op9086 : Curated100Frontier9086 :=
  ⟨CocountableReals, inferInstance, has_ultraconnected,
    CocountableReals.not_countablyTightSpace, no_nontrivialConvergentSequence⟩

/-- TBE-OP-11012 follows from the finite support extension of the cocountable reals. -/
theorem op11012 : Curated100Frontier11012 :=
  ⟨CocountableReals, inferInstance, CocountableReals.pSpace, has_ultraconnected,
    CocountableReals.not_weaklyLocallyCompactSpace⟩

end TopologyByExample.OpenProblems.Solutions.TbeOp6655.Cocountable

end

end _Consolidated_003

-- Source: TbeOp6671/Rational.lean
section _Consolidated_004

/-!
# Further properties of the rigid rational sequence space

This file was written by Codex (OpenAI's AI model) working under the direction of
Deklan Webster.
-/

public section

open Set Filter Topology TopologicalSpace

namespace TopologyByExample.OpenProblems.Solutions.TbeOp6671.Rational

open FrontierMined RigidRationalSequence

private theorem not_subsingleton_X : ¬Subsingleton Space := not_subsingleton Space

private theorem not_second_category : ¬¬IsMeagre (Set.univ : Set Space) :=
  not_not.mpr meagre

private theorem has_rigid : RigidSpace Space := inferInstance

private theorem has_totallySeparated : TotallySeparatedSpace Space := inferInstance

private theorem has_totallyDisconnected : TotallyDisconnectedSpace Space :=
  inferInstance

private theorem no_connected : ¬(PreconnectedSpace Space) := by
  intro h
  have := has_totallyDisconnected
  apply not_subsingleton_X
  exact subsingleton_of_preconnected_totallyDisconnected

private theorem has_zeroDimensional : ZeroDimensionalSpace Space := inferInstance

private theorem has_t2 : T2Space Space :=
  inferInstance

private theorem has_urysohn : T25Space Space :=
  inferInstance

private theorem has_functionallyHausdorff : FunctionallyHausdorffSpace Space :=
  inferInstance

private theorem has_completelyRegular : CompletelyRegularSpace Space :=
  inferInstance

private theorem no_hereditarilyLindelof : ¬(HereditarilyLindelofSpace Space) := by
  intro h
  apply not_lindelof
  exact inferInstance

private theorem no_countable : ¬(Countable Space) := by
  intro h
  apply not_lindelof
  exact inferInstance

private theorem no_pathConnected : ¬(PathPreconnectedSpace Space) := by
  intro h
  apply no_connected
  exact inferInstance

private theorem has_kcSpace : KCSpace Space := by
  have := has_t2
  exact kcSpace_of_t2Space

private theorem has_kcSquare : KCSquare Space := by
  have := has_t2
  exact kcSquare_of_t2Space

private theorem no_paracompact : ¬(ParacompactSpace Space) := by
  intro h
  apply not_countablyParacompact
  exact inferInstance

private theorem no_hereditarilyParacompact : ¬(HereditarilyParacompactSpace Space) := by
  intro h
  apply no_paracompact
  exact CompactHausdorff.hereditarilyParacompact_paracompact

private theorem no_sigmaCompact : ¬(SigmaCompactSpace Space) := by
  intro h
  apply not_lindelof
  exact inferInstance

private theorem has_regular : RegularSpace Space := by
  have := has_completelyRegular
  exact inferInstance

private theorem no_fullyT4 : ¬(FullyT4Space Space) := by
  intro h
  apply not_normal
  exact inferInstance

private theorem no_fullyNormal : ¬(FullyT4Space Space ∧ T1Space Space) := by
  intro h
  apply no_fullyT4
  exact fullyT4Space_of_fullyNormalSpace h

private theorem no_simplyConnected : ¬(SimplyConnectedSpace Space) := by
  intro h
  apply no_connected
  exact CWComplexes.simplyConnected_connected

private theorem has_t1 : T1Space Space := inferInstance

private theorem has_wellFiltered : WellFilteredSpace Space := by
  have := has_regular
  exact regular_wellFilteredSpace

private theorem has_uniqueSequentialLimits : UniqueSequentialLimitsSpace Space := by
  have := has_kcSpace
  exact uniqueSequentialLimitsSpace_of_kcSpace

private theorem has_sober : SoberSpace Space := by
  have := has_t2
  exact soberSpace_of_t2Space

private theorem no_perfectlyNormal : ¬(PerfectlyNormalSpace Space) := by
  intro h
  apply not_countablyParacompact
  exact countablyParacompactSpace_of_perfectlyNormalSpace

private theorem no_completelyNormal : ¬(CompletelyNormalSpace Space) := by
  intro h
  apply not_normal
  exact inferInstance

private theorem no_fixedPointProperty : ¬(FixedPointProperty Space) := by
  intro h
  apply no_connected
  exact PolishSpaces.fixedPointProperty_preconnected

private theorem has_dSpace : DSpace Space :=
  dSpace_of_t1Space

private theorem no_cardinalityLessThanC : ¬(Cardinal.mk Space < Cardinal.continuum) :=
  cardinalityContinuum_not_less cardinality

private theorem has_nontrivialConvergentSequence : HasNontrivialConvergentSequence Space :=
  inferInstance

private theorem no_anticompact : ¬(AnticompactSpace Space) := by
  intro h
  have hneg : ¬(HasNontrivialConvergentSequence Space) :=
    not_hasNontrivialConvergentSequence_of_anticompactSpace
  exact hneg has_nontrivialConvergentSequence

private theorem no_sequentiallyDiscrete : ¬(SequentiallyDiscreteSpace Space) := by
  intro h
  have hneg : ¬(HasNontrivialConvergentSequence Space) :=
    CompactHausdorff.sequentiallyDiscrete_not_hasNontrivialConvergentSequence
  exact hneg has_nontrivialConvergentSequence

private theorem no_extremallyDisconnected : ¬(ExtremallyDisconnected Space) := by
  intro h
  have := has_t2
  apply no_sequentiallyDiscrete
  exact SequentiallyDiscreteSpace.of_extremallyDisconnected

private theorem has_totallyPathDisconnected : TotallyPathDisconnectedSpace Space := by
  have := has_totallyDisconnected
  exact inferInstance

private theorem has_semiregular : SemiregularSpace Space := by
  have := has_regular
  exact inferInstance

private theorem has_countableDispersionSet : HasCountableDispersionSet Space := by
  have := has_totallyDisconnected
  exact inferInstance

private theorem no_baire : ¬(BaireSpace Space) := by
  intro h
  apply not_subsingleton_X
  exact subsingleton_of_baireSpace_of_isMeagre_univ (not_not.mp not_second_category)

private theorem no_frechetUrysohn : ¬(FrechetUrysohnSpace Space) := by
  intro h
  apply not_sequential
  exact inferInstance

/-- TBE-OP-6668 follows from the rigid rational sequence space. -/
theorem op6668 : Curated100Frontier6668 :=
  ⟨Space, inferInstance, has_rigid, no_connected, not_normal⟩

/-- TBE-OP-6693 follows from the rigid rational sequence space. -/
theorem op6693 : Curated100Frontier6693 :=
  ⟨Space, inferInstance, has_rigid, has_zeroDimensional, not_lindelof⟩

/-- TBE-OP-6694 follows from the rigid rational sequence space. -/
theorem op6694 : Curated100Frontier6694 :=
  ⟨Space, inferInstance, has_rigid, has_t2, not_hereditarilySeparable⟩

/-- TBE-OP-6695 follows from the rigid rational sequence space. -/
theorem op6695 : Curated100Frontier6695 :=
  ⟨Space, inferInstance, has_rigid, has_urysohn, not_hereditarilySeparable⟩

/-- TBE-OP-6696 follows from the rigid rational sequence space. -/
theorem op6696 : Curated100Frontier6696 :=
  ⟨Space, inferInstance, has_functionallyHausdorff, has_rigid, not_hereditarilySeparable⟩

/-- TBE-OP-6699 follows from the rigid rational sequence space. -/
theorem op6699 : Curated100Frontier6699 :=
  ⟨Space, inferInstance, has_completelyRegular, has_rigid, not_hereditarilySeparable⟩

/-- TBE-OP-6701 follows from the rigid rational sequence space. -/
theorem op6701 : Curated100Frontier6701 :=
  ⟨Space, inferInstance, has_rigid, has_zeroDimensional, no_hereditarilyLindelof⟩

/-- TBE-OP-6706 follows from the rigid rational sequence space. -/
theorem op6706 : Curated100Frontier6706 :=
  ⟨Space, inferInstance, has_rigid, has_zeroDimensional, no_countable⟩

/-- TBE-OP-6712 follows from the rigid rational sequence space. -/
theorem op6712 : Curated100Frontier6712 :=
  ⟨Space, inferInstance, has_rigid, has_totallySeparated, no_countable⟩

/-- TBE-OP-6727 follows from the rigid rational sequence space. -/
theorem op6727 : Curated100Frontier6727 :=
  ⟨Space, inferInstance, has_rigid, not_normal, no_pathConnected⟩

/-- TBE-OP-6728 follows from the rigid rational sequence space. -/
theorem op6728 : Curated100Frontier6728 :=
  ⟨Space, inferInstance, has_rigid, has_zeroDimensional, not_countablyParacompact⟩

/-- TBE-OP-6737 follows from the rigid rational sequence space. -/
theorem op6737 : Curated100Frontier6737 :=
  ⟨Space, inferInstance, has_rigid, has_zeroDimensional, not_metacompact⟩

/-- TBE-OP-6740 follows from the rigid rational sequence space. -/
theorem op6740 : Curated100Frontier6740 :=
  ⟨Space, inferInstance, has_kcSpace, has_rigid, not_hereditarilySeparable⟩

/-- TBE-OP-6741 follows from the rigid rational sequence space. -/
theorem op6741 : Curated100Frontier6741 :=
  ⟨Space, inferInstance, has_kcSquare, has_rigid, not_hereditarilySeparable⟩

/-- TBE-OP-6742 follows from the rigid rational sequence space. -/
theorem op6742 : Curated100Frontier6742 :=
  ⟨Space, inferInstance, has_rigid, has_totallySeparated, not_normal⟩

/-- TBE-OP-6743 follows from the rigid rational sequence space. -/
theorem op6743 : Curated100Frontier6743 :=
  ⟨Space, inferInstance, has_rigid, has_zeroDimensional, no_hereditarilyParacompact⟩

/-- TBE-OP-6744 follows from the rigid rational sequence space. -/
theorem op6744 : Curated100Frontier6744 :=
  ⟨Space, inferInstance, has_rigid, has_zeroDimensional, no_sigmaCompact⟩

/-- TBE-OP-6745 follows from the rigid rational sequence space. -/
theorem op6745 : Curated100Frontier6745 :=
  ⟨Space, inferInstance, has_regular, has_rigid, not_hereditarilySeparable⟩

/-- TBE-OP-6754 follows from the rigid rational sequence space. -/
theorem op6754 : Curated100Frontier6754 :=
  ⟨Space, inferInstance, has_rigid, has_totallySeparated, not_hereditarilySeparable⟩

/-- TBE-OP-6755 follows from the rigid rational sequence space. -/
theorem op6755 : Curated100Frontier6755 :=
  ⟨Space, inferInstance, has_rigid, has_totallySeparated, no_sigmaCompact⟩

/-- TBE-OP-6757 follows from the rigid rational sequence space. -/
theorem op6757 : Curated100Frontier6757 :=
  ⟨Space, inferInstance, has_rigid, has_t2, no_fullyNormal⟩

/-- TBE-OP-6760 follows from the rigid rational sequence space. -/
theorem op6760 : Curated100Frontier6760 :=
  ⟨Space, inferInstance, has_rigid, has_totallySeparated, no_hereditarilyLindelof⟩

/-- TBE-OP-6764 follows from the rigid rational sequence space. -/
theorem op6764 : Curated100Frontier6764 :=
  ⟨Space, inferInstance, has_rigid, has_totallySeparated, no_hereditarilyParacompact⟩

/-- TBE-OP-6765 follows from the rigid rational sequence space. -/
theorem op6765 : Curated100Frontier6765 :=
  ⟨Space, inferInstance, has_rigid, has_totallyDisconnected, no_paracompact⟩

/-- TBE-OP-6769 follows from the rigid rational sequence space. -/
theorem op6769 : Curated100Frontier6769 :=
  ⟨Space, inferInstance, has_rigid, has_totallyDisconnected, no_fullyNormal⟩

/-- TBE-OP-6770 follows from the rigid rational sequence space. -/
theorem op6770 : Curated100Frontier6770 :=
  ⟨Space, inferInstance, has_rigid, has_totallyDisconnected, no_countable⟩

/-- TBE-OP-6779 follows from the rigid rational sequence space. -/
theorem op6779 : Curated100Frontier6779 :=
  ⟨Space, inferInstance, has_rigid, not_normal, no_simplyConnected⟩

/-- TBE-OP-6780 follows from the rigid rational sequence space. -/
theorem op6780 : Curated100Frontier6780 :=
  ⟨Space, inferInstance, has_rigid, has_zeroDimensional, not_normal⟩

/-- TBE-OP-6781 follows from the rigid rational sequence space. -/
theorem op6781 : Curated100Frontier6781 :=
  ⟨Space, inferInstance, has_rigid, has_t1, no_fullyNormal⟩

/-- TBE-OP-6784 follows from the rigid rational sequence space. -/
theorem op6784 : Curated100Frontier6784 :=
  ⟨Space, inferInstance, has_rigid, has_wellFiltered, not_hereditarilySeparable⟩

/-- TBE-OP-6786 follows from the rigid rational sequence space. -/
theorem op6786 : Curated100Frontier6786 :=
  ⟨Space, inferInstance, has_rigid, has_t1, not_hereditarilySeparable⟩

/-- TBE-OP-6789 follows from the rigid rational sequence space. -/
theorem op6789 : Curated100Frontier6789 :=
  ⟨Space, inferInstance, has_rigid, has_uniqueSequentialLimits, not_hereditarilySeparable⟩

/-- TBE-OP-6790 follows from the rigid rational sequence space. -/
theorem op6790 : Curated100Frontier6790 :=
  ⟨Space, inferInstance, has_rigid, has_sober, not_hereditarilySeparable⟩

/-- TBE-OP-6791 follows from the rigid rational sequence space. -/
theorem op6791 : Curated100Frontier6791 :=
  ⟨Space, inferInstance, has_rigid, has_uniqueSequentialLimits, no_fullyNormal⟩

/-- TBE-OP-6792 follows from the rigid rational sequence space. -/
theorem op6792 : Curated100Frontier6792 :=
  ⟨Space, inferInstance, has_rigid, has_totallySeparated, not_countablyParacompact⟩

/-- TBE-OP-6793 follows from the rigid rational sequence space. -/
theorem op6793 : Curated100Frontier6793 :=
  ⟨Space, inferInstance, has_rigid, has_totallySeparated, not_metacompact⟩

/-- TBE-OP-6797 follows from the rigid rational sequence space. -/
theorem op6797 : Curated100Frontier6797 :=
  ⟨Space, inferInstance, has_rigid, has_zeroDimensional, no_perfectlyNormal⟩

/-- TBE-OP-6800 follows from the rigid rational sequence space. -/
theorem op6800 : Curated100Frontier6800 :=
  ⟨Space, inferInstance, has_rigid, has_zeroDimensional, not_hereditarilySeparable⟩

/-- TBE-OP-6801 follows from the rigid rational sequence space. -/
theorem op6801 : Curated100Frontier6801 :=
  ⟨Space, inferInstance, has_kcSpace, has_rigid, no_fullyNormal⟩

/-- TBE-OP-6808 follows from the rigid rational sequence space. -/
theorem op6808 : Curated100Frontier6808 :=
  ⟨Space, inferInstance, has_kcSquare, has_rigid, no_fullyNormal⟩

/-- TBE-OP-6811 follows from the rigid rational sequence space. -/
theorem op6811 : Curated100Frontier6811 :=
  ⟨Space, inferInstance, has_kcSpace, has_rigid, no_paracompact⟩

/-- TBE-OP-6812 follows from the rigid rational sequence space. -/
theorem op6812 : Curated100Frontier6812 :=
  ⟨Space, inferInstance, has_kcSquare, has_rigid, no_paracompact⟩

/-- TBE-OP-6813 follows from the rigid rational sequence space. -/
theorem op6813 : Curated100Frontier6813 :=
  ⟨Space, inferInstance, has_rigid, has_totallyDisconnected, not_lindelof⟩

/-- TBE-OP-6814 follows from the rigid rational sequence space. -/
theorem op6814 : Curated100Frontier6814 :=
  ⟨Space, inferInstance, has_rigid, has_totallySeparated, no_completelyNormal⟩

/-- TBE-OP-6819 follows from the rigid rational sequence space. -/
theorem op6819 : Curated100Frontier6819 :=
  ⟨Space, inferInstance, has_rigid, has_urysohn, no_fullyNormal⟩

/-- TBE-OP-6820 follows from the rigid rational sequence space. -/
theorem op6820 : Curated100Frontier6820 :=
  ⟨Space, inferInstance, has_rigid, has_totallySeparated, no_perfectlyNormal⟩

/-- TBE-OP-6823 follows from the rigid rational sequence space. -/
theorem op6823 : Curated100Frontier6823 :=
  ⟨Space, inferInstance, has_rigid, has_totallyDisconnected, no_sigmaCompact⟩

/-- TBE-OP-6825 follows from the rigid rational sequence space. -/
theorem op6825 : Curated100Frontier6825 :=
  ⟨Space, inferInstance, has_rigid, has_totallyDisconnected, not_hereditarilySeparable⟩

/-- TBE-OP-6827 follows from the rigid rational sequence space. -/
theorem op6827 : Curated100Frontier6827 :=
  ⟨Space, inferInstance, has_rigid, has_totallyDisconnected, not_normal⟩

/-- TBE-OP-6828 follows from the rigid rational sequence space. -/
theorem op6828 : Curated100Frontier6828 :=
  ⟨Space, inferInstance, has_rigid, has_totallyDisconnected, no_hereditarilyLindelof⟩

/-- TBE-OP-6830 follows from the rigid rational sequence space. -/
theorem op6830 : Curated100Frontier6830 :=
  ⟨Space, inferInstance, has_rigid, has_totallyDisconnected, no_completelyNormal⟩

/-- TBE-OP-6832 follows from the rigid rational sequence space. -/
theorem op6832 : Curated100Frontier6832 :=
  ⟨Space, inferInstance, has_rigid, has_totallyDisconnected, no_hereditarilyParacompact⟩

/-- TBE-OP-6833 follows from the rigid rational sequence space. -/
theorem op6833 : Curated100Frontier6833 :=
  ⟨Space, inferInstance, has_rigid, has_totallyDisconnected, no_perfectlyNormal⟩

/-- TBE-OP-6849 follows from the rigid rational sequence space. -/
theorem op6849 : Curated100Frontier6849 :=
  ⟨Space, inferInstance, has_rigid, no_fixedPointProperty, not_normal⟩

/-- TBE-OP-6852 follows from the rigid rational sequence space. -/
theorem op6852 : Curated100Frontier6852 :=
  ⟨Space, inferInstance, has_dSpace, has_rigid, not_hereditarilySeparable⟩

/-- TBE-OP-6856 follows from the rigid rational sequence space. -/
theorem op6856 : Curated100Frontier6856 :=
  ⟨Space, inferInstance, has_rigid, has_zeroDimensional, no_completelyNormal⟩

/-- TBE-OP-6871 follows from the rigid rational sequence space. -/
theorem op6871 : Curated100Frontier6871 :=
  ⟨Space, inferInstance, has_rigid, has_t1, not_normal⟩

/-- TBE-OP-6872 follows from the rigid rational sequence space. -/
theorem op6872 : Curated100Frontier6872 :=
  ⟨Space, inferInstance, has_rigid, has_uniqueSequentialLimits, no_paracompact⟩

/-- TBE-OP-6876 follows from the rigid rational sequence space. -/
theorem op6876 : Curated100Frontier6876 :=
  ⟨Space, inferInstance, has_rigid, has_totallyDisconnected, not_countablyParacompact⟩

/-- TBE-OP-6893 follows from the rigid rational sequence space. -/
theorem op6893 : Curated100Frontier6893 :=
  ⟨Space, inferInstance, has_functionallyHausdorff, has_rigid, no_paracompact⟩

/-- TBE-OP-6933 follows from the rigid rational sequence space. -/
theorem op6933 : Curated100Frontier6933 :=
  ⟨Space, inferInstance, has_rigid, has_t1, no_paracompact⟩

/-- TBE-OP-6941 follows from the rigid rational sequence space. -/
theorem op6941 : Curated100Frontier6941 :=
  ⟨Space, inferInstance, has_rigid, has_zeroDimensional, no_cardinalityLessThanC⟩

/-- TBE-OP-6944 follows from the rigid rational sequence space. -/
theorem op6944 : Curated100Frontier6944 :=
  ⟨Space, inferInstance, has_rigid, has_zeroDimensional, no_anticompact⟩

/-- TBE-OP-6949 follows from the rigid rational sequence space. -/
theorem op6949 : Curated100Frontier6949 :=
  ⟨Space, inferInstance, has_rigid, has_totallyDisconnected, not_metacompact⟩

/-- TBE-OP-6951 follows from the rigid rational sequence space. -/
theorem op6951 : Curated100Frontier6951 :=
  ⟨Space, inferInstance, has_kcSquare, has_rigid, not_lindelof⟩

/-- TBE-OP-6954 follows from the rigid rational sequence space. -/
theorem op6954 : Curated100Frontier6954 :=
  ⟨Space, inferInstance, has_rigid, has_t2, not_lindelof⟩

/-- TBE-OP-6957 follows from the rigid rational sequence space. -/
theorem op6957 : Curated100Frontier6957 :=
  ⟨Space, inferInstance, has_rigid, has_urysohn, not_lindelof⟩

/-- TBE-OP-6958 follows from the rigid rational sequence space. -/
theorem op6958 : Curated100Frontier6958 :=
  ⟨Space, inferInstance, has_rigid, has_totallySeparated, no_cardinalityLessThanC⟩

/-- TBE-OP-6960 follows from the rigid rational sequence space. -/
theorem op6960 : Curated100Frontier6960 :=
  ⟨Space, inferInstance, has_rigid, has_totallySeparated, no_anticompact⟩

/-- TBE-OP-6962 follows from the rigid rational sequence space. -/
theorem op6962 : Curated100Frontier6962 :=
  ⟨Space, inferInstance, has_regular, has_rigid, not_lindelof⟩

/-- TBE-OP-6967 follows from the rigid rational sequence space. -/
theorem op6967 : Curated100Frontier6967 :=
  ⟨Space, inferInstance, has_rigid, has_uniqueSequentialLimits, not_normal⟩

/-- TBE-OP-6969 follows from the rigid rational sequence space. -/
theorem op6969 : Curated100Frontier6969 :=
  ⟨Space, inferInstance, has_functionallyHausdorff, has_rigid, not_lindelof⟩

/-- TBE-OP-6973 follows from the rigid rational sequence space. -/
theorem op6973 : Curated100Frontier6973 :=
  ⟨Space, inferInstance, has_completelyRegular, has_rigid, not_lindelof⟩

/-- TBE-OP-6976 follows from the rigid rational sequence space. -/
theorem op6976 : Curated100Frontier6976 :=
  ⟨Space, inferInstance, has_rigid, has_totallyDisconnected, no_cardinalityLessThanC⟩

/-- TBE-OP-6978 follows from the rigid rational sequence space. -/
theorem op6978 : Curated100Frontier6978 :=
  ⟨Space, inferInstance, has_rigid, has_totallyDisconnected, no_anticompact⟩

/-- TBE-OP-6993 follows from the rigid rational sequence space. -/
theorem op6993 : Curated100Frontier6993 :=
  ⟨Space, inferInstance, has_completelyRegular, has_rigid, no_fullyNormal⟩

/-- TBE-OP-6996 follows from the rigid rational sequence space. -/
theorem op6996 : Curated100Frontier6996 :=
  ⟨Space, inferInstance, has_regular, has_rigid, no_fullyNormal⟩

/-- TBE-OP-7007 follows from the rigid rational sequence space. -/
theorem op7007 : Curated100Frontier7007 :=
  ⟨Space, inferInstance, has_rigid, has_t1, no_completelyNormal⟩

/-- TBE-OP-7015 follows from the rigid rational sequence space. -/
theorem op7015 : Curated100Frontier7015 :=
  ⟨Space, inferInstance, has_rigid, has_uniqueSequentialLimits, no_completelyNormal⟩

/-- TBE-OP-7018 follows from the rigid rational sequence space. -/
theorem op7018 : Curated100Frontier7018 :=
  ⟨Space, inferInstance, has_rigid, has_zeroDimensional, no_sequentiallyDiscrete⟩

/-- TBE-OP-7023 follows from the rigid rational sequence space. -/
theorem op7023 : Curated100Frontier7023 :=
  ⟨Space, inferInstance, has_kcSpace, has_rigid, no_completelyNormal⟩

/-- TBE-OP-7024 follows from the rigid rational sequence space. -/
theorem op7024 : Curated100Frontier7024 :=
  ⟨Space, inferInstance, has_rigid, has_zeroDimensional, no_extremallyDisconnected⟩

/-- TBE-OP-7027 follows from the rigid rational sequence space. -/
theorem op7027 : Curated100Frontier7027 :=
  ⟨Space, inferInstance, has_rigid, has_uniqueSequentialLimits, not_lindelof⟩

/-- TBE-OP-7029 follows from the rigid rational sequence space. -/
theorem op7029 : Curated100Frontier7029 :=
  ⟨Space, inferInstance, has_kcSpace, has_rigid, not_lindelof⟩

/-- TBE-OP-7030 follows from the rigid rational sequence space. -/
theorem op7030 : Curated100Frontier7030 :=
  ⟨Space, inferInstance, has_rigid, has_totallySeparated, no_sequentiallyDiscrete⟩

/-- TBE-OP-7032 follows from the rigid rational sequence space. -/
theorem op7032 : Curated100Frontier7032 :=
  ⟨Space, inferInstance, has_kcSquare, has_rigid, no_completelyNormal⟩

/-- TBE-OP-7038 follows from the rigid rational sequence space. -/
theorem op7038 : Curated100Frontier7038 :=
  ⟨Space, inferInstance, has_rigid, has_totallySeparated, no_extremallyDisconnected⟩

/-- TBE-OP-7039 follows from the rigid rational sequence space. -/
theorem op7039 : Curated100Frontier7039 :=
  ⟨Space, inferInstance, has_rigid, has_totallyPathDisconnected, no_fullyNormal⟩

/-- TBE-OP-7040 follows from the rigid rational sequence space. -/
theorem op7040 : Curated100Frontier7040 :=
  ⟨Space, inferInstance, has_rigid, has_t2, no_completelyNormal⟩

/-- TBE-OP-7047 follows from the rigid rational sequence space. -/
theorem op7047 : Curated100Frontier7047 :=
  ⟨Space, inferInstance, has_rigid, has_urysohn, no_completelyNormal⟩

/-- TBE-OP-7051 follows from the rigid rational sequence space. -/
theorem op7051 : Curated100Frontier7051 :=
  ⟨Space, inferInstance, has_rigid, has_totallyDisconnected, no_sequentiallyDiscrete⟩

/-- TBE-OP-7068 follows from the rigid rational sequence space. -/
theorem op7068 : Curated100Frontier7068 :=
  ⟨Space, inferInstance, has_kcSpace, has_rigid, not_normal⟩

/-- TBE-OP-7098 follows from the rigid rational sequence space. -/
theorem op7098 : Curated100Frontier7098 :=
  ⟨Space, inferInstance, has_rigid, has_semiregular, not_hereditarilySeparable⟩

/-- TBE-OP-7107 follows from the rigid rational sequence space. -/
theorem op7107 : Curated100Frontier7107 :=
  ⟨Space, inferInstance, has_rigid, has_t1, not_lindelof⟩

/-- TBE-OP-7113 follows from the rigid rational sequence space. -/
theorem op7113 : Curated100Frontier7113 :=
  ⟨Space, inferInstance, cardinality, has_rigid, has_totallySeparated⟩

/-- TBE-OP-7139 follows from the rigid rational sequence space. -/
theorem op7139 : Curated100Frontier7139 :=
  ⟨Space, inferInstance, has_rigid, has_totallyDisconnected, no_extremallyDisconnected⟩

/-- TBE-OP-7144 follows from the rigid rational sequence space. -/
theorem op7144 : Curated100Frontier7144 :=
  ⟨Space, inferInstance, has_completelyRegular, has_rigid, not_metacompact⟩

/-- TBE-OP-7145 follows from the rigid rational sequence space. -/
theorem op7145 : Curated100Frontier7145 :=
  ⟨Space, inferInstance, has_functionallyHausdorff, has_rigid, no_completelyNormal⟩

/-- TBE-OP-7159 follows from the rigid rational sequence space. -/
theorem op7159 : Curated100Frontier7159 :=
  ⟨Space, inferInstance, has_rigid, has_totallyPathDisconnected, not_normal⟩

/-- TBE-OP-7174 follows from the rigid rational sequence space. -/
theorem op7174 : Curated100Frontier7174 :=
  ⟨Space, inferInstance, has_kcSquare, has_rigid, not_normal⟩

/-- TBE-OP-7185 follows from the rigid rational sequence space. -/
theorem op7185 : Curated100Frontier7185 :=
  ⟨Space, inferInstance, has_functionallyHausdorff, has_rigid, not_normal⟩

/-- TBE-OP-7197 follows from the rigid rational sequence space. -/
theorem op7197 : Curated100Frontier7197 :=
  ⟨Space, inferInstance, has_rigid, has_urysohn, not_normal⟩

/-- TBE-OP-7200 follows from the rigid rational sequence space. -/
theorem op7200 : Curated100Frontier7200 :=
  ⟨Space, inferInstance, has_rigid, has_t2, not_normal⟩

/-- TBE-OP-7212 follows from the rigid rational sequence space. -/
theorem op7212 : Curated100Frontier7212 :=
  ⟨Space, inferInstance, cardinality, has_rigid, has_zeroDimensional⟩

/-- TBE-OP-7230 follows from the rigid rational sequence space. -/
theorem op7230 : Curated100Frontier7230 :=
  ⟨Space, inferInstance, cardinality, has_rigid, has_totallyDisconnected⟩

/-- TBE-OP-7234 follows from the rigid rational sequence space. -/
theorem op7234 : Curated100Frontier7234 :=
  ⟨Space, inferInstance, has_completelyRegular, has_rigid, not_normal⟩

/-- TBE-OP-7243 follows from the rigid rational sequence space. -/
theorem op7243 : Curated100Frontier7243 :=
  ⟨Space, inferInstance, has_rigid, has_totallyPathDisconnected, no_completelyNormal⟩

/-- TBE-OP-7245 follows from the rigid rational sequence space. -/
theorem op7245 : Curated100Frontier7245 :=
  ⟨Space, inferInstance, has_completelyRegular, has_rigid, not_countablyParacompact⟩

/-- TBE-OP-7251 follows from the rigid rational sequence space. -/
theorem op7251 : Curated100Frontier7251 :=
  ⟨Space, inferInstance, has_regular, has_rigid, not_normal⟩

/-- TBE-OP-7263 follows from the rigid rational sequence space. -/
theorem op7263 : Curated100Frontier7263 :=
  ⟨Space, inferInstance, has_regular, has_rigid, not_countablyParacompact⟩

/-- TBE-OP-7264 follows from the rigid rational sequence space. -/
theorem op7264 : Curated100Frontier7264 :=
  ⟨Space, inferInstance, has_regular, has_rigid, not_metacompact⟩

/-- TBE-OP-7273 follows from the rigid rational sequence space. -/
theorem op7273 : Curated100Frontier7273 :=
  ⟨Space, inferInstance, has_regular, has_rigid, no_completelyNormal⟩

/-- TBE-OP-7332 follows from the rigid rational sequence space. -/
theorem op7332 : Curated100Frontier7332 :=
  ⟨Space, inferInstance, has_rigid, has_totallyPathDisconnected, no_perfectlyNormal⟩

/-- TBE-OP-7399 follows from the rigid rational sequence space. -/
theorem op7399 : Curated100Frontier7399 :=
  ⟨Space, inferInstance, has_completelyRegular, has_rigid, no_completelyNormal⟩

/-- TBE-OP-7410 follows from the rigid rational sequence space. -/
theorem op7410 : Curated100Frontier7410 :=
  ⟨Space, inferInstance, has_functionallyHausdorff, has_rigid, not_metacompact⟩

/-- TBE-OP-7413 follows from the rigid rational sequence space. -/
theorem op7413 : Curated100Frontier7413 :=
  ⟨Space, inferInstance, has_functionallyHausdorff, has_rigid, not_countablyParacompact⟩

/-- TBE-OP-7430 follows from the rigid rational sequence space. -/
theorem op7430 : Curated100Frontier7430 :=
  ⟨Space, inferInstance, has_rigid, has_urysohn, not_countablyParacompact⟩

/-- TBE-OP-7431 follows from the rigid rational sequence space. -/
theorem op7431 : Curated100Frontier7431 :=
  ⟨Space, inferInstance, has_rigid, has_urysohn, not_metacompact⟩

/-- TBE-OP-7454 follows from the rigid rational sequence space. -/
theorem op7454 : Curated100Frontier7454 :=
  ⟨Space, inferInstance, has_rigid, has_semiregular, not_lindelof⟩

/-- TBE-OP-7510 follows from the rigid rational sequence space. -/
theorem op7510 : Curated100Frontier7510 :=
  ⟨Space, inferInstance, has_rigid, has_t1, not_metacompact⟩

/-- TBE-OP-7523 follows from the rigid rational sequence space. -/
theorem op7523 : Curated100Frontier7523 :=
  ⟨Space, inferInstance, has_rigid, has_totallyPathDisconnected, no_paracompact⟩

/-- TBE-OP-7526 follows from the rigid rational sequence space. -/
theorem op7526 : Curated100Frontier7526 :=
  ⟨Space, inferInstance, has_rigid, has_uniqueSequentialLimits, not_metacompact⟩

/-- TBE-OP-7531 follows from the rigid rational sequence space. -/
theorem op7531 : Curated100Frontier7531 :=
  ⟨Space, inferInstance, has_rigid, has_uniqueSequentialLimits, not_countablyParacompact⟩

/-- TBE-OP-7539 follows from the rigid rational sequence space. -/
theorem op7539 : Curated100Frontier7539 :=
  ⟨Space, inferInstance, has_kcSpace, has_rigid, not_metacompact⟩

/-- TBE-OP-7552 follows from the rigid rational sequence space. -/
theorem op7552 : Curated100Frontier7552 :=
  ⟨Space, inferInstance, has_kcSquare, has_rigid, not_metacompact⟩

/-- TBE-OP-7554 follows from the rigid rational sequence space. -/
theorem op7554 : Curated100Frontier7554 :=
  ⟨Space, inferInstance, has_kcSpace, has_rigid, not_countablyParacompact⟩

/-- TBE-OP-7569 follows from the rigid rational sequence space. -/
theorem op7569 : Curated100Frontier7569 :=
  ⟨Space, inferInstance, has_kcSquare, has_rigid, not_countablyParacompact⟩

/-- TBE-OP-7570 follows from the rigid rational sequence space. -/
theorem op7570 : Curated100Frontier7570 :=
  ⟨Space, inferInstance, has_rigid, has_t2, not_countablyParacompact⟩

/-- TBE-OP-7579 follows from the rigid rational sequence space. -/
theorem op7579 : Curated100Frontier7579 :=
  ⟨Space, inferInstance, has_rigid, has_t2, not_metacompact⟩

/-- TBE-OP-7620 follows from the rigid rational sequence space. -/
theorem op7620 : Curated100Frontier7620 :=
  ⟨Space, inferInstance, has_rigid, has_semiregular, no_paracompact⟩

/-- TBE-OP-7627 follows from the rigid rational sequence space. -/
theorem op7627 : Curated100Frontier7627 :=
  ⟨Space, inferInstance, has_rigid, has_totallyPathDisconnected, no_hereditarilyParacompact⟩

/-- TBE-OP-7647 follows from the rigid rational sequence space. -/
theorem op7647 : Curated100Frontier7647 :=
  ⟨Space, inferInstance, has_rigid, has_t1, not_countablyParacompact⟩

/-- TBE-OP-7674 follows from the rigid rational sequence space. -/
theorem op7674 : Curated100Frontier7674 :=
  ⟨Space, inferInstance, has_rigid, has_totallyPathDisconnected, not_hereditarilySeparable⟩

/-- TBE-OP-7752 follows from the rigid rational sequence space. -/
theorem op7752 : Curated100Frontier7752 :=
  ⟨Space, inferInstance, has_rigid, not_hereditarilySeparable, not_lindelof⟩

/-- TBE-OP-7768 follows from the rigid rational sequence space. -/
theorem op7768 : Curated100Frontier7768 :=
  ⟨Space, inferInstance, has_rigid, has_semiregular, no_fullyT4⟩

/-- TBE-OP-7812 follows from the rigid rational sequence space. -/
theorem op7812 : Curated100Frontier7812 :=
  ⟨Space, inferInstance, has_countableDispersionSet, has_rigid, no_hereditarilyLindelof⟩

/-- TBE-OP-7820 follows from the rigid rational sequence space. -/
theorem op7820 : Curated100Frontier7820 :=
  ⟨Space, inferInstance, has_countableDispersionSet, has_rigid, not_hereditarilySeparable⟩

/-- TBE-OP-7897 follows from the rigid rational sequence space. -/
theorem op7897 : Curated100Frontier7897 :=
  ⟨Space, inferInstance, has_rigid, has_semiregular, no_completelyNormal⟩

/-- TBE-OP-7935 follows from the rigid rational sequence space. -/
theorem op7935 : Curated100Frontier7935 :=
  ⟨Space, inferInstance, has_rigid, has_totallyPathDisconnected, no_hereditarilyLindelof⟩

/-- TBE-OP-8260 follows from the rigid rational sequence space. -/
theorem op8260 : Curated100Frontier8260 :=
  ⟨Space, inferInstance, has_rigid, has_totallyPathDisconnected, not_countablyParacompact⟩

/-- TBE-OP-8342 follows from the rigid rational sequence space. -/
theorem op8342 : Curated100Frontier8342 :=
  ⟨Space, inferInstance, has_countableDispersionSet, has_rigid, no_sigmaCompact⟩

/-- TBE-OP-8420 follows from the rigid rational sequence space. -/
theorem op8420 : Curated100Frontier8420 :=
  ⟨Space, inferInstance, has_countableDispersionSet, has_rigid, not_lindelof⟩

/-- TBE-OP-8431 follows from the rigid rational sequence space. -/
theorem op8431 : Curated100Frontier8431 :=
  ⟨Space, inferInstance, has_rigid, has_totallyPathDisconnected, not_lindelof⟩

/-- TBE-OP-8472 follows from the rigid rational sequence space. -/
theorem op8472 : Curated100Frontier8472 :=
  ⟨Space, inferInstance, has_rigid, has_totallyPathDisconnected, not_metacompact⟩

/-- TBE-OP-8831 follows from the rigid rational sequence space. -/
theorem op8831 : Curated100Frontier8831 :=
  ⟨Space, inferInstance, has_rigid, not_countablyParacompact, not_second_category⟩

/-- TBE-OP-8836 follows from the rigid rational sequence space. -/
theorem op8836 : Curated100Frontier8836 :=
  ⟨Space, inferInstance, has_rigid, has_semiregular, not_metacompact⟩

/-- TBE-OP-8847 follows from the rigid rational sequence space. -/
theorem op8847 : Curated100Frontier8847 :=
  ⟨Space, inferInstance, has_rigid, no_baire, not_hereditarilySeparable⟩

/-- TBE-OP-9024 follows from the rigid rational sequence space. -/
theorem op9024 : Curated100Frontier9024 :=
  ⟨Space, inferInstance, has_rigid, no_countable, not_second_category⟩

/-- TBE-OP-9089 follows from the rigid rational sequence space. -/
theorem op9089 : Curated100Frontier9089 :=
  ⟨Space, inferInstance, has_rigid, has_semiregular, not_countablyParacompact⟩

/-- TBE-OP-9094 follows from the rigid rational sequence space. -/
theorem op9094 : Curated100Frontier9094 :=
  ⟨Space, inferInstance, has_rigid, not_metacompact, not_second_category⟩

/-- TBE-OP-9097 follows from the rigid rational sequence space. -/
theorem op9097 : Curated100Frontier9097 :=
  ⟨Space, inferInstance, cardinality, has_rigid, not_sequential⟩

/-- TBE-OP-9138 follows from the rigid rational sequence space. -/
theorem op9138 : Curated100Frontier9138 :=
  ⟨Space, inferInstance, has_rigid, no_hereditarilyLindelof, not_second_category⟩

/-- TBE-OP-9140 follows from the rigid rational sequence space. -/
theorem op9140 : Curated100Frontier9140 :=
  ⟨Space, inferInstance, has_rigid, no_paracompact, not_second_category⟩

/-- TBE-OP-9170 follows from the rigid rational sequence space. -/
theorem op9170 : Curated100Frontier9170 :=
  ⟨Space, inferInstance, has_rigid, not_hereditarilySeparable, not_second_category⟩

/-- TBE-OP-9217 follows from the rigid rational sequence space. -/
theorem op9217 : Curated100Frontier9217 :=
  ⟨Space, inferInstance, has_rigid, not_lindelof, not_second_category⟩

/-- TBE-OP-9253 follows from the rigid rational sequence space. -/
theorem op9253 : Curated100Frontier9253 :=
  ⟨Space, inferInstance, has_rigid, no_baire, no_fullyT4⟩

/-- TBE-OP-9255 follows from the rigid rational sequence space. -/
theorem op9255 : Curated100Frontier9255 :=
  ⟨Space, inferInstance, has_rigid, no_baire, no_hereditarilyParacompact⟩

/-- TBE-OP-9305 follows from the rigid rational sequence space. -/
theorem op9305 : Curated100Frontier9305 :=
  ⟨Space, inferInstance, has_rigid, no_baire, no_hereditarilyLindelof⟩

/-- TBE-OP-9306 follows from the rigid rational sequence space. -/
theorem op9306 : Curated100Frontier9306 :=
  ⟨Space, inferInstance, has_rigid, no_baire, no_paracompact⟩

/-- TBE-OP-9323 follows from the rigid rational sequence space. -/
theorem op9323 : Curated100Frontier9323 :=
  ⟨Space, inferInstance, cardinality, has_rigid, not_firstCountable⟩

/-- TBE-OP-9359 follows from the rigid rational sequence space. -/
theorem op9359 : Curated100Frontier9359 :=
  ⟨Space, inferInstance, has_rigid, has_semiregular, not_normal⟩

/-- TBE-OP-9380 follows from the rigid rational sequence space. -/
theorem op9380 : Curated100Frontier9380 :=
  ⟨Space, inferInstance, cardinality, has_rigid, no_frechetUrysohn⟩

/-- TBE-OP-9507 follows from the rigid rational sequence space. -/
theorem op9507 : Curated100Frontier9507 :=
  ⟨Space, inferInstance, has_rigid, not_normal, not_second_category⟩

/-- TBE-OP-9587 follows from the rigid rational sequence space. -/
theorem op9587 : Curated100Frontier9587 :=
  ⟨Space, inferInstance, has_rigid, no_extremallyDisconnected, not_second_category⟩

/-- TBE-OP-9666 follows from the rigid rational sequence space. -/
theorem op9666 : Curated100Frontier9666 :=
  ⟨Space, inferInstance, has_rigid, no_hereditarilyParacompact, not_second_category⟩

/-- TBE-OP-9892 follows from the rigid rational sequence space. -/
theorem op9892 : Curated100Frontier9892 :=
  ⟨Space, inferInstance, has_rigid, no_frechetUrysohn, not_lindelof⟩

/-- TBE-OP-9893 follows from the rigid rational sequence space. -/
theorem op9893 : Curated100Frontier9893 :=
  ⟨Space, inferInstance, has_rigid, no_fullyT4, not_second_category⟩

/-- TBE-OP-9995 follows from the rigid rational sequence space. -/
theorem op9995 : Curated100Frontier9995 :=
  ⟨Space, inferInstance, has_rigid, not_firstCountable, not_lindelof⟩

/-- TBE-OP-10033 follows from the rigid rational sequence space. -/
theorem op10033 : Curated100Frontier10033 :=
  ⟨Space, inferInstance, has_rigid, not_second_category, no_sigmaCompact⟩

/-- TBE-OP-10122 follows from the rigid rational sequence space. -/
theorem op10122 : Curated100Frontier10122 :=
  ⟨Space, inferInstance, has_rigid, no_baire, not_countablyParacompact⟩

/-- TBE-OP-10123 follows from the rigid rational sequence space. -/
theorem op10123 : Curated100Frontier10123 :=
  ⟨Space, inferInstance, has_rigid, no_baire, not_metacompact⟩

/-- TBE-OP-10141 follows from the rigid rational sequence space. -/
theorem op10141 : Curated100Frontier10141 :=
  ⟨Space, inferInstance, has_rigid, not_lindelof, not_sequential⟩

/-- TBE-OP-10238 follows from the rigid rational sequence space. -/
theorem op10238 : Curated100Frontier10238 :=
  ⟨Space, inferInstance, has_rigid, no_baire, no_completelyNormal⟩

/-- TBE-OP-10365 follows from the rigid rational sequence space. -/
theorem op10365 : Curated100Frontier10365 :=
  ⟨Space, inferInstance, has_rigid, no_baire, not_lindelof⟩

/-- TBE-OP-10369 follows from the rigid rational sequence space. -/
theorem op10369 : Curated100Frontier10369 :=
  ⟨Space, inferInstance, has_rigid, no_cardinalityLessThanC, not_second_category⟩

/-- TBE-OP-10686 follows from the rigid rational sequence space. -/
theorem op10686 : Curated100Frontier10686 :=
  ⟨Space, inferInstance, has_rigid, no_baire, not_normal⟩

/-- TBE-OP-10698 follows from the rigid rational sequence space. -/
theorem op10698 : Curated100Frontier10698 :=
  ⟨Space, inferInstance, has_rigid, no_completelyNormal, not_second_category⟩

/-- TBE-OP-10732 follows from the rigid rational sequence space. -/
theorem op10732 : Curated100Frontier10732 :=
  ⟨Space, inferInstance, cardinality, has_rigid, not_second_category⟩

end TopologyByExample.OpenProblems.Solutions.TbeOp6671.Rational

end

end _Consolidated_004

-- Source: TbeOp6672/ProductBase.lean
section _Consolidated_005

/-!
# Further properties of the rigid extension of the power of the natural numbers

This file was written by Codex (OpenAI's AI model) working under the direction of
Deklan Webster.
-/

public section

open Set Filter Topology TopologicalSpace

namespace TopologyByExample.OpenProblems.Solutions.TbeOp6672.ProductBase

open FrontierMined RigidTreeAttachment

attribute [local instance] NaturalsContinuumPower.separableSpace

private theorem has_rigid : RigidSpace Power := inferInstance

private theorem has_zeroDimensional : ZeroDimensionalSpace Power := inferInstance

private theorem has_totallySeparated : TotallySeparatedSpace Power := inferInstance

private theorem has_totallyDisconnected : TotallyDisconnectedSpace Power :=
  inferInstance

private theorem has_completelyRegular : CompletelyRegularSpace Power :=
  inferInstance

private theorem has_regular : RegularSpace Power := by
  have := has_completelyRegular
  exact inferInstance

private theorem has_functionallyHausdorff : FunctionallyHausdorffSpace Power :=
  inferInstance

private theorem has_urysohn : T25Space Power :=
  inferInstance

private theorem has_t2 : T2Space Power := inferInstance

private theorem has_kcSquare : KCSquare Power :=
  kcSquare_of_t2Space

private theorem has_kcSpace : KCSpace Power :=
  kcSpace_of_t2Space

private theorem has_totallyPathDisconnected : TotallyPathDisconnectedSpace Power := by
  have := has_totallyDisconnected
  exact inferInstance

private theorem has_t1 : T1Space Power :=
  inferInstance

private theorem has_uniqueSequentialLimits : UniqueSequentialLimitsSpace Power := by
  have := has_kcSpace
  exact uniqueSequentialLimitsSpace_of_kcSpace

private theorem no_lindelof : ¬(LindelofSpace Power) := by
  intro h
  have := has_regular
  have := h
  apply Power.not_normal
  exact inferInstance

private theorem has_semiregular : SemiregularSpace Power := by
  have := has_regular
  exact inferInstance

private theorem no_cardinalityAtMostC : ¬(Cardinal.mk Power ≤ Cardinal.continuum) := by
  intro h
  apply Power.continuum_lt.ne'
  exact CompactHausdorff.cardinalityContinuum_of_le_of_not_lt h Power.continuum_lt.not_gt

private theorem no_radial : ¬(RadialSpace Power) := by
  intro h
  apply no_cardinalityAtMostC
  exact CompactHausdorff.t2_radial_separable_cardAtMostContinuum

/-- TBE-OP-6777 follows from the rigid extension of the power of the natural numbers. -/
theorem op6777 : Curated100Frontier6777 :=
  ⟨Power, inferInstance, has_rigid, has_zeroDimensional, Power.not_countablyMetacompact⟩

/-- TBE-OP-6785 follows from the rigid extension of the power of the natural numbers. -/
theorem op6785 : Curated100Frontier6785 :=
  ⟨Power, inferInstance, has_rigid, has_totallySeparated, Power.not_countablyMetacompact⟩

/-- TBE-OP-6937 follows from the rigid extension of the power of the natural numbers. -/
theorem op6937 : Curated100Frontier6937 :=
  ⟨Power, inferInstance, has_rigid, has_totallyDisconnected, Power.not_countablyMetacompact⟩

/-- TBE-OP-6977 follows from the rigid extension of the power of the natural numbers. -/
theorem op6977 : Curated100Frontier6977 :=
  ⟨Power, inferInstance, has_rigid, has_totallyDisconnected, Power.not_submetrizable⟩

/-- TBE-OP-7016 follows from the rigid extension of the power of the natural numbers. -/
theorem op7016 : Curated100Frontier7016 :=
  ⟨Power, inferInstance, has_rigid, has_zeroDimensional, Power.not_submetrizable⟩

/-- TBE-OP-7031 follows from the rigid extension of the power of the natural numbers. -/
theorem op7031 : Curated100Frontier7031 :=
  ⟨Power, inferInstance, has_rigid, has_totallySeparated, Power.not_submetrizable⟩

/-- TBE-OP-7121 follows from the rigid extension of the power of the natural numbers. -/
theorem op7121 : Curated100Frontier7121 :=
  ⟨Power, inferInstance, has_completelyRegular, has_rigid, Power.not_countablyMetacompact⟩

/-- TBE-OP-7240 follows from the rigid extension of the power of the natural numbers. -/
theorem op7240 : Curated100Frontier7240 :=
  ⟨Power, inferInstance, has_regular, has_rigid, Power.not_countablyMetacompact⟩

/-- TBE-OP-7261 follows from the rigid extension of the power of the natural numbers. -/
theorem op7261 : Curated100Frontier7261 :=
  ⟨Power, inferInstance, has_functionallyHausdorff, has_rigid, Power.not_countablyMetacompact⟩

/-- TBE-OP-7392 follows from the rigid extension of the power of the natural numbers. -/
theorem op7392 : Curated100Frontier7392 :=
  ⟨Power, inferInstance, has_rigid, has_urysohn, Power.not_countablyMetacompact⟩

/-- TBE-OP-7403 follows from the rigid extension of the power of the natural numbers. -/
theorem op7403 : Curated100Frontier7403 :=
  ⟨Power, inferInstance, has_rigid, has_t2, Power.not_countablyMetacompact⟩

/-- TBE-OP-7542 follows from the rigid extension of the power of the natural numbers. -/
theorem op7542 : Curated100Frontier7542 :=
  ⟨Power, inferInstance, has_kcSquare, has_rigid, Power.not_countablyMetacompact⟩

/-- TBE-OP-7730 follows from the rigid extension of the power of the natural numbers. -/
theorem op7730 : Curated100Frontier7730 :=
  ⟨Power, inferInstance, has_kcSpace, has_rigid, Power.not_countablyMetacompact⟩

/-- TBE-OP-7792 follows from the rigid extension of the power of the natural numbers. -/
theorem op7792 : Curated100Frontier7792 :=
  ⟨Power, inferInstance, has_rigid, has_totallyPathDisconnected, Power.not_submetrizable⟩

/-- TBE-OP-8023 follows from the rigid extension of the power of the natural numbers. -/
theorem op8023 : Curated100Frontier8023 :=
  ⟨Power, inferInstance, has_rigid, has_t1, Power.not_countablyMetacompact⟩

/-- TBE-OP-8061 follows from the rigid extension of the power of the natural numbers. -/
theorem op8061 : Curated100Frontier8061 :=
  ⟨Power, inferInstance, has_rigid, has_uniqueSequentialLimits, Power.not_countablyMetacompact⟩

/-- TBE-OP-8221 follows from the rigid extension of the power of the natural numbers. -/
theorem op8221 : Curated100Frontier8221 :=
  ⟨Power, inferInstance, has_rigid, has_totallyPathDisconnected, Power.not_countablyMetacompact⟩

/-- TBE-OP-9500 follows from the rigid extension of the power of the natural numbers. -/
theorem op9500 : Curated100Frontier9500 :=
  ⟨Power, inferInstance, has_rigid, Power.continuum_lt.ne', no_lindelof⟩

/-- TBE-OP-9724 follows from the rigid extension of the power of the natural numbers. -/
theorem op9724 : Curated100Frontier9724 :=
  ⟨Power, inferInstance, has_rigid, has_semiregular, Power.not_countablyMetacompact⟩

/-- TBE-OP-10717 follows from the rigid extension of the power of the natural numbers. -/
theorem op10717 : Curated100Frontier10717 :=
  ⟨Power, inferInstance, has_rigid, no_lindelof, no_radial⟩

end TopologyByExample.OpenProblems.Solutions.TbeOp6672.ProductBase

end

end _Consolidated_005

-- Source: TbeOp6674/Punctures.lean
section _Consolidated_006

/-!
# Further properties of the sum of punctured rigid squares

This file was written by Codex (OpenAI's AI model) working under the direction of
Deklan Webster.
-/

public section

open Set Filter Topology TopologicalSpace

namespace TopologyByExample.OpenProblems.Solutions.TbeOp6674.Punctures

open FrontierMined PuncturedRigidSquareSum

private theorem no_hereditarilySeparable : ¬(HereditarilySeparableSpace Space) := by
  intro h
  apply not_separableSpace
  exact CompactHausdorff.hereditarilySeparable_separable

private theorem no_hereditarilyLindelof : ¬(HereditarilyLindelofSpace Space) := by
  intro h
  apply not_lindelofSpace
  exact inferInstance

/-- TBE-OP-6705 follows from the sum of punctured rigid squares. -/
theorem op6705 : Curated100Frontier6705 :=
  ⟨Space, inferInstance, isCompletelyMetrizableSpace, rigidSpace, not_secondCountableTopology⟩

/-- TBE-OP-7303 follows from the sum of punctured rigid squares. -/
theorem op7303 : Curated100Frontier7303 :=
  ⟨Space, inferInstance, rigidSpace, sigmaLocallyFiniteBase, not_secondCountableTopology⟩

/-- TBE-OP-8079 follows from the sum of punctured rigid squares. -/
theorem op8079 : Curated100Frontier8079 :=
  ⟨Space, inferInstance, (haveI
      := locallyInjectivelyPathConnectedSpace; .of_locallyInjectivelyPathConnectedSpace),
      rigidSpace,
      not_secondCountableTopology⟩

/-- TBE-OP-8780 follows from the sum of punctured rigid squares. -/
theorem op8780 : Curated100Frontier8780 :=
  ⟨Space, inferInstance, (haveI
      := locallyInjectivelyPathConnectedSpace; .of_locallyInjectivelyPathConnectedSpace),
      rigidSpace, no_hereditarilySeparable⟩

/-- TBE-OP-8931 follows from the sum of punctured rigid squares. -/
theorem op8931 : Curated100Frontier8931 :=
  ⟨Space, inferInstance, (haveI
      := locallyInjectivelyPathConnectedSpace; .of_locallyInjectivelyPathConnectedSpace),
      rigidSpace,
      not_countableChainCondition⟩

/-- TBE-OP-9014 follows from the sum of punctured rigid squares. -/
theorem op9014 : Curated100Frontier9014 :=
  ⟨Space, inferInstance, baireSpace, rigidSpace, not_countableChainCondition⟩

/-- TBE-OP-9044 follows from the sum of punctured rigid squares. -/
theorem op9044 : Curated100Frontier9044 :=
  ⟨Space, inferInstance, (haveI
      := locallyInjectivelyPathConnectedSpace; .of_locallyInjectivelyPathConnectedSpace),
      rigidSpace, no_hereditarilyLindelof⟩

/-- TBE-OP-9104 follows from the sum of punctured rigid squares. -/
theorem op9104 : Curated100Frontier9104 :=
  ⟨Space, inferInstance, (haveI
      := locallyInjectivelyPathConnectedSpace; .of_locallyInjectivelyPathConnectedSpace),
      rigidSpace, not_separableSpace⟩

/-- TBE-OP-9314 follows from the sum of punctured rigid squares. -/
theorem op9314 : Curated100Frontier9314 :=
  ⟨Space, inferInstance, (haveI
      := locallyInjectivelyPathConnectedSpace; .of_locallyInjectivelyPathConnectedSpace),
      rigidSpace, not_lindelofSpace⟩

/-- TBE-OP-10487 follows from the sum of punctured rigid squares. -/
theorem op10487 : Curated100Frontier10487 :=
  ⟨Space, inferInstance, locallyRelativelyCompactSpace, rigidSpace, not_sigmaCompactSpace⟩

/-- TBE-OP-11045 follows from the sum of punctured rigid squares. -/
theorem op11045 : Curated100Frontier11045 :=
  ⟨Space, inferInstance, rigidSpace, weightAtMostContinuum, not_countableChainCondition⟩

end TopologyByExample.OpenProblems.Solutions.TbeOp6674.Punctures

end

end _Consolidated_006

-- Source: TbeOp6691/Included.lean
section _Consolidated_007

/-!
# Further properties of the included-point extension of the rigid tree

This file was written by Codex (OpenAI's AI model) working under the direction of
Deklan Webster.
-/

public section

open Set Filter Topology TopologicalSpace

namespace TopologyByExample.OpenProblems.Solutions.TbeOp6691.Included

open FrontierMined RigidTreeExtensions

attribute [local instance] ClosedTree.dispersion

private theorem has_biconnected : BiconnectedSpace ClosedTree :=
  inferInstance

private theorem no_sigmaLocallyCompact : ¬(SigmaCompactSpace ClosedTree ∧
    WeaklyLocallyCompactSpace ClosedTree) := by
  intro h
  apply ClosedTree.not_weaklyLocallyCompact
  exact weaklyLocallyCompactSpace_of_sigmaLocallyCompact h

/-- TBE-OP-6658 follows from the included-point extension of the rigid tree. -/
theorem op6658 : Curated100Frontier6658 :=
  ⟨ClosedTree, inferInstance, ClosedTree.dispersion, ClosedTree.rigid, ClosedTree.not_normal⟩

/-- TBE-OP-6661 follows from the included-point extension of the rigid tree. -/
theorem op6661 : Curated100Frontier6661 :=
  ⟨ClosedTree, inferInstance, has_biconnected, ClosedTree.rigid, ClosedTree.not_normal⟩

/-- TBE-OP-6669 follows from the included-point extension of the rigid tree. -/
theorem op6669 : Curated100Frontier6669 :=
  ⟨ClosedTree, inferInstance, ClosedTree.dispersion, ClosedTree.rigid,
    ClosedTree.not_hereditarilyParacompact⟩

/-- TBE-OP-6688 follows from the included-point extension of the rigid tree. -/
theorem op6688 : Curated100Frontier6688 :=
  ⟨ClosedTree, inferInstance, has_biconnected, ClosedTree.rigid,
    ClosedTree.not_hereditarilyParacompact⟩

/-- TBE-OP-6690 follows from the included-point extension of the rigid tree. -/
theorem op6690 : Curated100Frontier6690 :=
  ⟨ClosedTree, inferInstance, ClosedTree.dispersion, ClosedTree.rigid, ClosedTree.not_fullyT4⟩

/-- TBE-OP-6729 follows from the included-point extension of the rigid tree. -/
theorem op6729 : Curated100Frontier6729 :=
  ⟨ClosedTree, inferInstance, ClosedTree.dispersion, ClosedTree.rigid,
    ClosedTree.not_ultraconnected⟩

/-- TBE-OP-6732 follows from the included-point extension of the rigid tree. -/
theorem op6732 : Curated100Frontier6732 :=
  ⟨ClosedTree, inferInstance, has_biconnected, ClosedTree.rigid, ClosedTree.not_fullyT4⟩

/-- TBE-OP-6736 follows from the included-point extension of the rigid tree. -/
theorem op6736 : Curated100Frontier6736 :=
  ⟨ClosedTree, inferInstance, ClosedTree.dispersion, ClosedTree.rigid,
    ClosedTree.not_completelyNormal⟩

/-- TBE-OP-6778 follows from the included-point extension of the rigid tree. -/
theorem op6778 : Curated100Frontier6778 :=
  ⟨ClosedTree, inferInstance, has_biconnected, ClosedTree.rigid, ClosedTree.not_ultraconnected⟩

/-- TBE-OP-6850 follows from the included-point extension of the rigid tree. -/
theorem op6850 : Curated100Frontier6850 :=
  ⟨ClosedTree, inferInstance, has_biconnected, ClosedTree.rigid, ClosedTree.not_completelyNormal⟩

/-- TBE-OP-6895 follows from the included-point extension of the rigid tree. -/
theorem op6895 : Curated100Frontier6895 :=
  ⟨ClosedTree, inferInstance, ClosedTree.dispersion, ClosedTree.rigid, ClosedTree.not_metacompact⟩

/-- TBE-OP-6966 follows from the included-point extension of the rigid tree. -/
theorem op6966 : Curated100Frontier6966 :=
  ⟨ClosedTree, inferInstance, ClosedTree.dispersion, ClosedTree.rigid, ClosedTree.not_compact⟩

/-- TBE-OP-6974 follows from the included-point extension of the rigid tree. -/
theorem op6974 : Curated100Frontier6974 :=
  ⟨ClosedTree, inferInstance, ClosedTree.dispersion, ClosedTree.rigid, ClosedTree.not_paracompact⟩

/-- TBE-OP-7028 follows from the included-point extension of the rigid tree. -/
theorem op7028 : Curated100Frontier7028 :=
  ⟨ClosedTree, inferInstance, has_biconnected, ClosedTree.rigid, ClosedTree.not_compact⟩

/-- TBE-OP-7046 follows from the included-point extension of the rigid tree. -/
theorem op7046 : Curated100Frontier7046 :=
  ⟨ClosedTree, inferInstance, has_biconnected, ClosedTree.rigid, ClosedTree.not_paracompact⟩

/-- TBE-OP-7050 follows from the included-point extension of the rigid tree. -/
theorem op7050 : Curated100Frontier7050 :=
  ⟨ClosedTree, inferInstance, has_biconnected, ClosedTree.rigid, ClosedTree.not_metacompact⟩

/-- TBE-OP-7053 follows from the included-point extension of the rigid tree. -/
theorem op7053 : Curated100Frontier7053 :=
  ⟨ClosedTree, inferInstance, ClosedTree.dispersion, ClosedTree.rigid,
    ClosedTree.not_locallyRelativelyCompact⟩

/-- TBE-OP-7125 follows from the included-point extension of the rigid tree. -/
theorem op7125 : Curated100Frontier7125 :=
  ⟨ClosedTree, inferInstance, has_biconnected, ClosedTree.rigid,
    ClosedTree.not_locallyRelativelyCompact⟩

/-- TBE-OP-7280 follows from the included-point extension of the rigid tree. -/
theorem op7280 : Curated100Frontier7280 :=
  ⟨ClosedTree, inferInstance, ClosedTree.dispersion, ClosedTree.rigid, no_sigmaLocallyCompact⟩

/-- TBE-OP-7383 follows from the included-point extension of the rigid tree. -/
theorem op7383 : Curated100Frontier7383 :=
  ⟨ClosedTree, inferInstance, has_biconnected, ClosedTree.rigid, no_sigmaLocallyCompact⟩

/-- TBE-OP-7425 follows from the included-point extension of the rigid tree. -/
theorem op7425 : Curated100Frontier7425 :=
  ⟨ClosedTree, inferInstance, ClosedTree.dispersion, ClosedTree.rigid,
    ClosedTree.not_weaklyLocallyCompact⟩

/-- TBE-OP-7427 follows from the included-point extension of the rigid tree. -/
theorem op7427 : Curated100Frontier7427 :=
  ⟨ClosedTree, inferInstance, ClosedTree.dispersion, ClosedTree.rigid,
    ClosedTree.not_countablyMetacompact⟩

/-- TBE-OP-7529 follows from the included-point extension of the rigid tree. -/
theorem op7529 : Curated100Frontier7529 :=
  ⟨ClosedTree, inferInstance, ClosedTree.dispersion, ClosedTree.rigid, ClosedTree.not_seqCompact⟩

/-- TBE-OP-7560 follows from the included-point extension of the rigid tree. -/
theorem op7560 : Curated100Frontier7560 :=
  ⟨ClosedTree, inferInstance, ClosedTree.dispersion, ClosedTree.rigid,
    ClosedTree.not_countablyCompact⟩

/-- TBE-OP-7568 follows from the included-point extension of the rigid tree. -/
theorem op7568 : Curated100Frontier7568 :=
  ⟨ClosedTree, inferInstance, ClosedTree.dispersion, ClosedTree.rigid,
    ClosedTree.not_countablyParacompact⟩

/-- TBE-OP-7645 follows from the included-point extension of the rigid tree. -/
theorem op7645 : Curated100Frontier7645 :=
  ⟨ClosedTree, inferInstance, has_biconnected, ClosedTree.rigid, ClosedTree.not_seqCompact⟩

/-- TBE-OP-7679 follows from the included-point extension of the rigid tree. -/
theorem op7679 : Curated100Frontier7679 :=
  ⟨ClosedTree, inferInstance, has_biconnected, ClosedTree.rigid, ClosedTree.not_countablyCompact⟩

/-- TBE-OP-7714 follows from the included-point extension of the rigid tree. -/
theorem op7714 : Curated100Frontier7714 :=
  ⟨ClosedTree, inferInstance, has_biconnected, ClosedTree.rigid,
    ClosedTree.not_countablyParacompact⟩

/-- TBE-OP-7723 follows from the included-point extension of the rigid tree. -/
theorem op7723 : Curated100Frontier7723 :=
  ⟨ClosedTree, inferInstance, has_biconnected, ClosedTree.rigid,
    ClosedTree.not_countablyMetacompact⟩

/-- TBE-OP-7738 follows from the included-point extension of the rigid tree. -/
theorem op7738 : Curated100Frontier7738 :=
  ⟨ClosedTree, inferInstance, ClosedTree.dispersion, ClosedTree.rigid,
    ClosedTree.not_limitPointCompact⟩

/-- TBE-OP-7858 follows from the included-point extension of the rigid tree. -/
theorem op7858 : Curated100Frontier7858 :=
  ⟨ClosedTree, inferInstance, has_biconnected, ClosedTree.rigid, ClosedTree.not_limitPointCompact⟩

/-- TBE-OP-7864 follows from the included-point extension of the rigid tree. -/
theorem op7864 : Curated100Frontier7864 :=
  ⟨ClosedTree, inferInstance, has_biconnected, ClosedTree.rigid,
    ClosedTree.not_weaklyLocallyCompact⟩

end TopologyByExample.OpenProblems.Solutions.TbeOp6691.Included

end

end _Consolidated_007

-- Source: TbeOp6691/Split.lean
section _Consolidated_008

/-!
# Further properties of the one-point extension with a distinguished root

This file was written by Codex (OpenAI's AI model) working under the direction of
Deklan Webster.
-/

public section

open Set Filter Topology TopologicalSpace

namespace TopologyByExample.OpenProblems.Solutions.TbeOp6691.Split

open FrontierMined RigidTreeExtensions

private theorem has_dispersionPoint : HasDispersionPoint SplitTree := inferInstance

private theorem has_rigid : RigidSpace SplitTree := inferInstance

private theorem has_biconnected : BiconnectedSpace SplitTree :=
  inferInstance

/-- TBE-OP-7843 follows from the one-point extension with a distinguished root. -/
theorem op7843 : Curated100Frontier7843 :=
  ⟨SplitTree, inferInstance, has_dispersionPoint, has_rigid, SplitTree.not_pathConnected⟩

/-- TBE-OP-8870 follows from the one-point extension with a distinguished root. -/
theorem op8870 : Curated100Frontier8870 :=
  ⟨SplitTree, inferInstance, has_biconnected, has_rigid, SplitTree.not_pathConnected⟩

end TopologyByExample.OpenProblems.Solutions.TbeOp6691.Split

end

end _Consolidated_008
