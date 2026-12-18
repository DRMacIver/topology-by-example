/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.LongRecognitionClassification
public import TopologyByExample.Theorems.CWComplexProperties
public import TopologyByExample.Theorems.SpaceProperties.OpenLongRayHomeo
import all TopologyByExample.Theorems.LongRecognitionClassification
import all TopologyByExample.Theorems.SpaceProperties.OpenLongRayHomeo
import TopologyByExample.Theorems.LeafBundle017
import TopologyByExample.Theorems.SparseTwin091

/-!
# Multiplication and self-homeomorphisms of the long rays and the long line

The maximum gives an H-space multiplication on either long ray. Increasing
homeomorphisms of the open ray extend over its missing endpoint. The long
line also admits a reversal, which together with homeomorphisms supported
in open rays acts transitively on ordered pairs of distinct points.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

public section

open Set OrderDual

namespace TopologyByExample.LongRecognition

/-- A homotopy from truncation below at `e` to the identity suffices for both unit laws. -/
private theorem max_hspace {X : Type*} [LinearOrder X] [TopologicalSpace X] [OrderTopology X]
    (e : X) (H : C(unitInterval × X, X)) (h₀ : ∀ x, H (0, x) = max e x)
    (h₁ : ∀ x, H (1, x) = x) (he : ∀ t, H (t, e) = e) : AdmitsHSpaceStructure X :=
  ⟨⟨{
    hmul := ⟨fun p ↦ max p.1 p.2, continuous_fst.max continuous_snd⟩
    e := e
    hmul_e_e := max_self e
    eHmul := {
      toContinuousMap := H
      map_zero_left := h₀
      map_one_left := h₁
      prop' := by
        rintro t x (rfl : x = e)
        exact (he t).trans (max_self _).symm }
    hmulE := {
      toContinuousMap := H
      map_zero_left := fun x ↦ (h₀ x).trans (max_comm e x)
      map_one_left := h₁
      prop' := by
        rintro t x (rfl : x = e)
        exact (he t).trans (max_self _).symm }
  }⟩⟩

/-- The long ray has a strict identity for maximum. -/
theorem longRay_hspace : AdmitsHSpaceStructure LongRay :=
  max_hspace ⊥ ⟨Prod.snd, continuous_snd⟩ (fun _ ↦ (max_eq_right bot_le).symm)
    (fun _ ↦ rfl) (fun _ ↦ rfl)

/-- Decreasing the threshold to the deleted endpoint gives a relative unit homotopy. -/
theorem openLongRay_hspace : AdmitsHSpaceStructure OpenLongRay := by
  let e : OpenLongRay := default
  let p := (PathPreconnectedSpace.joined e.val ⊥).somePath
  let H : C(unitInterval × OpenLongRay, OpenLongRay) := {
    toFun z := ⟨max (min e.val (p z.1)) z.2.val,
      (show (⊥ : LongRay) < z.2.val from z.2.property).trans_le (le_max_right _ _)⟩
    continuous_toFun := ((continuous_const.min (p.continuous.comp continuous_fst)).max
      (continuous_subtypeVal.comp continuous_snd)).subtype_mk _ }
  apply max_hspace e H
  · intro x
    apply Subtype.ext
    change max (min e.val (p 0)) x.val = max e.val x.val
    rw [p.source, min_self]
  · intro x
    apply Subtype.ext
    change max (min e.val (p 1)) x.val = x.val
    rw [p.target, min_eq_right bot_le, max_eq_right bot_le]
  · exact fun _ ↦ Subtype.ext (max_eq_right (min_le_left _ _))

open SpaceProperties.OpenLongRayHomeo

/-- Extend an increasing bijection by the identity on the missing point. -/
private theorem extend (e : OpenLongRay ≃ₜ OpenLongRay) :
    ∃ f : LongRay ≃o LongRay, ∀ x : OpenLongRay, f x = (e x).val := by
  let g : OpenLongRay ≃o OpenLongRay :=
    { toEquiv := e.toEquiv, map_rel_iff' := (increasing e).le_iff_le }
  let s := OrderIso.sumLexIicIoi (⊥ : LongRay)
  refine ⟨(s.symm.trans ((OrderIso.refl _).sumLexCongr g)).trans s, fun x ↦ ?_⟩
  change s (((OrderIso.refl _).sumLexCongr g) (s.symm x.val)) = (e x).val
  rw [OrderIso.sumLexIicIoi_symm_apply_Ioi]
  rfl

/-- Move an interior point to any other while fixing some interior point. -/
private theorem move (x y : OpenLongRay) :
    ∃ f : LongRay ≃o LongRay, f x = y.val ∧ ∃ z : OpenLongRay, f z = z.val := by
  obtain ⟨e, he⟩ := homogeneous_openLongRay.out x y
  obtain ⟨z, hz⟩ := hfpp_openLongRay.out e
  obtain ⟨f, hf⟩ := extend e
  exact ⟨f, by rw [hf, he], z, by rw [hf, hz]⟩

/-- A nontrivial increasing homeomorphism has infinite order. -/
theorem longRay_not_torsion : ¬ TorsionHomeomorphismGroup LongRay := by
  intro h
  obtain ⟨x, y, hxy⟩ := exists_pair_lt OpenLongRay
  obtain ⟨f, hf, -⟩ := move x y
  obtain ⟨n, hn, he⟩ := h.out f.toHomeomorph
  have lt := f.strictMono.strictMono_iterate_of_lt_map
    (show x.val < f x from (show x.val < y.val from hxy).trans_eq hf.symm) hn
  exact lt.ne (congrFun he x.val).symm

/-- A homeomorphism moving one interior point fixes another. -/
theorem longRay_not_abelian : ¬ AbelianHomeomorphismGroup LongRay := by
  intro h
  obtain ⟨x, y, hxy⟩ := exists_pair_lt OpenLongRay
  obtain ⟨f, hf, z, hz⟩ := move x y
  obtain ⟨g, hg, -⟩ := move z x
  have he : g (f z) = f (g z) :=
    DFunLike.congr_fun (h.out f.toHomeomorph g.toHomeomorph) z.val
  rw [hz, hg, hf] at he
  exact hxy.ne (Subtype.ext he)

open OpenProblems.Solutions.Sweep29HTwoHomogeneous

/-- Three homeomorphisms supported in rays carry one increasing pair to another. -/
private theorem increasing_pair {x y a b : LongLine} (hx : x < y) (ha : a < b) :
    ∃ f : LongLine ≃ₜ LongLine, f x = a ∧ f y = b := by
  have : StronglyLocallyHomogeneousSpace LongLine :=
    LocalModels.slh (LocalModels.real_fixed LocalModels.long_line).variable
  have hb : LocalBump LongLine := localBump_of_stronglyLocallyHomogeneous
  obtain ⟨z, hzx, hza⟩ : ∃ z, z < x ∧ z < a := by
    rcases le_total x a with h | h
    · obtain ⟨z, hz⟩ := exists_lt x
      exact ⟨z, hz, hz.trans_le h⟩
    obtain ⟨z, hz⟩ := exists_lt a
    exact ⟨z, hz.trans_le h, hz⟩
  obtain ⟨f, hf, hf'⟩ := exists_supported_of_isPreconnected hb isOpen_Iio isPreconnected_Iio
    (show x ∈ Iio y from hx) (show z ∈ Iio y from hzx.trans hx)
  obtain ⟨g, hg, hg'⟩ := exists_supported_of_isPreconnected hb isOpen_Ioi isPreconnected_Ioi
    (show y ∈ Ioi z from hzx.trans hx) (show b ∈ Ioi z from hza.trans ha)
  obtain ⟨k, hk, hk'⟩ := exists_supported_of_isPreconnected hb isOpen_Iio isPreconnected_Iio
    (show z ∈ Iio b from hza.trans ha) (show a ∈ Iio b from ha)
  refine ⟨(f.trans g).trans k, ?_, ?_⟩
  · change k (g (f x)) = a
    rw [hf, hg' z (by simp), hk]
  · change k (g (f y)) = b
    rw [hf' y (by simp), hg, hk' b (by simp)]

/-- Both ends are long, so the long line is order-isomorphic to its reverse. -/
private theorem reversal : Nonempty (LongLine ≃o LongLineᵒᵈ) := by
  have : PathPreconnectedSpace LongLineᵒᵈ := (inferInstance : PathPreconnectedSpace LongLine)
  let a : LongLine := default
  obtain ⟨r⟩ := long_end a (fun _ hs ↦ (LongLine.bddAbove_bddBelow_of_countable hs).1)
  obtain ⟨l⟩ := long_end (toDual a)
    (fun _ hs ↦ (LongLine.bddAbove_bddBelow_of_countable hs).2)
  exact glue (a := a) (b := toDual a) (l.trans r.symm).dual (r.trans l.symm)

/-- The long line is strongly two-homogeneous. -/
theorem longLine_stronglyTwoHomogeneous : StronglyTwoHomogeneousSpace LongLine := by
  constructor
  intro x y a b hxy hab
  obtain ⟨e⟩ := reversal
  let r : LongLine ≃ₜ LongLine := e.toHomeomorph
  have hr : StrictAnti r := fun _ _ h ↦ e.strictMono h
  rcases hxy.lt_or_gt with h | h <;> rcases hab.lt_or_gt with k | k
  · exact increasing_pair h k
  · obtain ⟨f, hf, hg⟩ := increasing_pair (hr h) k
    exact ⟨r.trans f, hg, hf⟩
  · obtain ⟨f, hf, hg⟩ := increasing_pair (hr h) k
    exact ⟨r.trans f, hf, hg⟩
  · obtain ⟨f, hf, hg⟩ := increasing_pair h k
    exact ⟨f, hg, hf⟩

end TopologyByExample.LongRecognition
