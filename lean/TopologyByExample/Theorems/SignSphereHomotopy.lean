/-
Copyright (c) 2026 Evgenii Pavlov. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Evgenii Pavlov
-/
module

public import TopologyByExample.Theorems.FiniteHomotopyExamples
public import TopologyByExample.Spaces.CWManifoldLandmarks
import Mathlib.Topology.TietzeExtension
import TopologyByExample.Theorems.CompactHausdorffCore

/-!
# Higher homotopy of the finite sign spaces

Adapted from Evgenii Pavlov's `TopologyByExample.OpenProblems.Solutions.SphereSigns`.
We use his coordinate extension and relative homotopy arguments with triples
of signs in place of signed supports. The extension result also detects
higher homotopy in the antipodal quotient by lifting along the double cover.

The original proof was written by Codex (OpenAI GPT-6) under the direction of Evgenii Pavlov.
This adaptation was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

public section

open Set Topology TopologicalSpace Metric
open scoped unitInterval
noncomputable section

namespace TopologyByExample.SignTriples

open Sign Topology.IsUpperSet

private abbrev E := EuclideanSpace ℝ (Fin 3)
private abbrev S := EuclSphere 2

private def coordAt (x : Sheet) (i : Fin 3) : Sign :=
  if i = 0 then x.val.1 else if i = 1 then x.val.2.1 else x.val.2.2

private theorem le_iff_coord (x y : Sheet) :
    x ≤ y ↔ ∀ i, coordAt x i ≤ coordAt y i := by
  constructor
  · intro h i
    fin_cases i
    · exact h.1
    · exact h.2.1
    exact h.2.2
  intro h
  exact ⟨h 0, h 1, h 2⟩

private def sgn (x : ℝ) : Sign :=
  if 0 < x then mark true else if 0 < -x then mark false else zero

private theorem sgn_pos (x : ℝ) : sgn x = mark true ↔ 0 < x := by
  unfold sgn
  split_ifs <;> simp_all

private theorem sgn_neg (x : ℝ) : sgn x = mark false ↔ 0 < -x := by
  unfold sgn
  split_ifs <;> simp_all
  linarith

private theorem sgn_zero (x : ℝ) : sgn x = zero ↔ x = 0 := by
  unfold sgn
  split_ifs <;> simp_all <;> linarith

private def triple (x : EuclSphere 2) : Sheet :=
  ⟨(sgn (x.val 0), sgn (x.val 1), sgn (x.val 2)), by
    by_contra! h
    have hz : x.val = 0 := by
      ext i
      fin_cases i
      · exact (sgn_zero _).mp h.1
      · exact (sgn_zero _).mp h.2.1
      exact (sgn_zero _).mp h.2.2
    have hn := mem_sphere_zero_iff_norm.mp x.property
    simp [hz] at hn⟩

private theorem read_triple (x : S) (i : Fin 3) : coordAt (triple x) i = sgn (x.val i) := by
  fin_cases i <;> rfl

private theorem continuous_triple : Continuous triple := by
  refine continuous_def.mpr fun U hu ↦ isOpen_iff_mem_nhds.mpr fun x hx ↦ ?_
  have ho (i : Fin 3) : IsOpen {y : S | coordAt (triple x) i ≤ coordAt (triple y) i} := by
    have h : Continuous fun y : S ↦ y.val i :=
      (PiLp.continuous_apply 2 (fun _ : Fin 3 ↦ ℝ) i).comp continuous_subtypeVal
    simp only [read_triple]
    cases hx : sgn (x.val i) with
    | zero =>
      have hz (t : Sign) : zero ≤ t := Or.inl rfl
      simp [hz]
    | mark b =>
      have he (t : Sign) : mark b ≤ t ↔ t = mark b := by
        change mark b = zero ∨ mark b = t ↔ _
        simp [eq_comm]
      simp only [he]
      cases b
      · simp only [sgn_neg]
        exact isOpen_lt continuous_const h.neg
      simp only [sgn_pos]
      exact isOpen_lt continuous_const h
  have hi := isOpen_iInter_of_finite ho
  refine Filter.mem_of_superset (hi.mem_nhds
    (mem_iInter.mpr (fun i ↦ le_refl (coordAt (triple x) i)))) ?_
  exact fun y hy ↦ isOpen_iff_isUpperSet.mp hu ((le_iff_coord _ _).mpr (mem_iInter.mp hy)) hx

/-- Record the three signs of a point of the two-sphere. -/
def signMap : C(EuclSphere 2, Sheet) := ⟨triple, continuous_triple⟩

private def representative : Sign → ℝ
  | zero => 0
  | mark true => 1
  | mark false => -1

private theorem sgn_rep (s : Sign) : sgn (representative s) = s := by
  cases s with
  | zero => simp [representative, sgn]
  | mark b => cases b <;> norm_num [representative, sgn]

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

private theorem eq_of_coord (v w : Sheet) (h : ∀ i, coordAt v i = coordAt w i) : v = w :=
  le_antisymm ((le_iff_coord _ _).mpr fun i ↦ (h i).le)
    ((le_iff_coord _ _).mpr fun i ↦ (h i).ge)

/-- Lift a continuous map to the sign space to a sphere-valued map, keeping
a prescribed lift on a nonempty closed subset of a metric space. -/
theorem lift (hd : IsClosed D) (hn : D.Nonempty) (u : C(A, Sheet))
    (v : A → EuclSphere 2) (hv : ContinuousOn v D) (he : ∀ a ∈ D, signMap (v a) = u a) :
    ∃ g : C(A, EuclSphere 2), EqOn g v D ∧ ∀ a, signMap (g a) = u a := by
  classical
  let f (a : A) : E := if a ∈ D then (v a).val
    else WithLp.toLp 2 (fun i ↦ representative (coordAt (u a) i))
  have ev (a : A) (ha : a ∈ D) : f a = (v a).val := ite_eq_left ha
  have hf : ContinuousOn f D := (continuous_subtypeVal.comp_continuousOn hv).congr ev
  have ef (a : A) (i : Fin 3) : sgn (f a i) = coordAt (u a) i := by
    by_cases ha : a ∈ D
    · rw [ev _ ha, ← he a ha]
      exact (read_triple _ i).symm
    rw [show f a = _ from ite_eq_right ha]
    exact sgn_rep _
  have ho (i : Fin 3) (b : Bool) : IsOpen {a | sgn (f a i) = mark b} := by
    have h : IsOpen {x : Sheet | coordAt x i = mark b} := by
      apply isOpen_iff_isUpperSet.mpr
      intro x y h hx
      have hi : coordAt x i = zero ∨ coordAt x i = coordAt y i := (le_iff_coord _ _).mp h i
      exact (hi.resolve_left (by simp [show coordAt x i = mark b from hx])).symm.trans hx
    simp only [ef]
    exact h.preimage u.continuous
  choose w ew hw using fun i : Fin 3 ↦ coord hd hn
    (f := fun a ↦ f a i)
    ((PiLp.continuous_apply 2 (fun _ : Fin 3 ↦ ℝ) i).comp_continuousOn hf)
    (by simpa only [sgn_pos] using ho i true) (by simpa only [sgn_neg] using ho i false)
  let W (a : A) : E := WithLp.toLp 2 (fun i ↦ w i a)
  have hW : Continuous W := (PiLp.continuous_toLp 2 (fun _ : Fin 3 ↦ ℝ)).comp
    (continuous_pi fun i ↦ (w i).continuous)
  have hnW (a : A) : 0 < ‖W a‖ := by
    refine norm_pos_iff.mpr ?_
    intro h
    have hz (i : Fin 3) : coordAt (u a) i = zero := by
      have e : w i a = 0 := congrArg (fun v : E ↦ v i) h
      have h₁ := (hw i a).1
      have h₂ := (hw i a).2
      rw [e] at h₁ h₂
      rw [← ef, sgn_zero]
      exact le_antisymm (le_of_not_gt (fun hp ↦ (lt_irrefl _) (h₁.mpr hp)))
        (le_of_not_gt (fun hn ↦ by simpa using h₂.mpr (neg_pos.mpr hn)))
    exact (u a).property.elim (fun h ↦ h (hz 0))
      (fun h ↦ h.elim (fun h ↦ h (hz 1)) (fun h ↦ h (hz 2)))
  let g : C(A, S) := ⟨fun a ↦ ⟨‖W a‖⁻¹ • W a, mem_sphere_zero_iff_norm.mpr (by
      rw [norm_smul, Real.norm_eq_abs, abs_of_pos (inv_pos.mpr (hnW a)),
        inv_mul_cancel₀ (hnW a).ne'])⟩,
    ((hW.norm.inv₀ (fun a ↦ (hnW a).ne')).smul hW).subtype_mk _⟩
  refine ⟨g, ?_, fun a ↦ eq_of_coord _ _ fun i ↦ ?_⟩
  · intro a ha
    have eq : W a = f a := by ext i; exact ew i ha
    apply Subtype.ext
    change ‖W a‖⁻¹ • W a = (v a).val
    rw [eq, ev a ha, mem_sphere_zero_iff_norm.mp (v a).property, inv_one, one_smul]
  rw [← ef a i]
  change coordAt (triple (g a)) i = _
  rw [read_triple]
  change sgn (‖W a‖⁻¹ * w i a) = _
  have hp := inv_pos.mpr (hnW a)
  simp only [sgn, ← mul_neg, mul_pos_iff_of_pos_left hp, (hw i a).1, (hw i a).2]

private theorem reflects [Nonempty A] (hd : IsClosed D) {u v : C(A, S)} {b : S}
    (hu : ∀ x ∈ D, u x = b) (hv : ∀ x ∈ D, v x = b)
    (h : (signMap.comp u).HomotopicRel (signMap.comp v) D) : u.HomotopicRel v D := by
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
  have eq : ∀ p ∈ B ∪ T ∪ C, signMap (F p) = H.toContinuousMap p := by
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

/-- Nonzero triples of signs retain nontrivial higher homotopy of the two-sphere. -/
theorem not_aspherical : ¬AsphericalSpace Sheet := by
  intro he
  apply CWManifolds.sphere_not_aspherical
  refine ⟨fun b n hn ↦ ⟨fun p r ↦ ?_⟩⟩
  refine Quotient.inductionOn₂ p r fun u v ↦ Quotient.sound ?_
  let proj (w : GenLoop (Fin n) S b) : GenLoop (Fin n) Sheet (signMap b) :=
    ⟨signMap.comp w.val, fun t ht ↦ congrArg signMap (w.property t ht)⟩
  have eq := (he.out (signMap b) n hn).elim
    (Quotient.mk (GenLoop.Homotopic.setoid (Fin n) (signMap b)) (proj u))
    (Quotient.mk (GenLoop.Homotopic.setoid (Fin n) (signMap b)) (proj v))
  have hd : IsClosed (Cube.boundary (Fin n)) := by
    have h : Cube.boundary (Fin n) =
        ⋃ i : Fin n, (fun x : Fin n → I ↦ x i) ⁻¹' {0, 1} := by
      ext x
      simp [Cube.boundary]
    rw [h]
    exact isClosed_iUnion_of_finite fun i ↦ (Set.toFinite _).isClosed.preimage (continuous_apply i)
  exact reflects hd u.property v.property (Quotient.exact eq)

/-- A covering space of an aspherical space would itself be aspherical. -/
theorem quotient_not_aspherical : ¬AsphericalSpace Space := fun _ ↦
  not_aspherical (CWManifolds.aspherical_of_isCoveringMap_aspherical
    quotient_covering.isCoveringMap)

end TopologyByExample.SignTriples
