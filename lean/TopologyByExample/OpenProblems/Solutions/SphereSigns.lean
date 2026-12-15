/-
Copyright (c) 2026 Evgenii Pavlov. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Evgenii Pavlov
-/
module

public import TopologyByExample.OpenProblems.FrontierMined.Curated100Shard04
public import TopologyByExample.OpenProblems.FrontierMined.Curated100Shard05
public import TopologyByExample.OpenProblems.FrontierMined.Curated100Shard06
public import TopologyByExample.OpenProblems.FrontierMined.Curated100Shard07
public import TopologyByExample.OpenProblems.FrontierMined.Curated100Shard08
import Mathlib.Topology.TietzeExtension
import TopologyByExample.Theorems.CompactHausdorffCore
import TopologyByExample.Spaces.CWManifoldLandmarks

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
