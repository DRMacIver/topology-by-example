/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.LongCircle
public import Mathlib.Topology.UrysohnsLemma

/-!
# A pinched strip on the closed long ray

Identify the two endpoints of the bottom edge of a strip. Above the long
end attach an open interval, with every point specialising to its mate
on the edge. This gives a small local π-base along the entire edge.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

open Set Topology TopologicalSpace Function
open scoped OnePoint

namespace TopologyByExample.PinchedStrip

/-- The unpinched strip. -/
abbrev Strip := OnePoint LongRay × unitInterval

/-- The two ends of the ray. -/
def ends : Set (OnePoint LongRay) := {((⊥ : LongRay) : OnePoint LongRay), ∞}

/-- The endpoint identification. -/
def r := LongCircle.exists_isQuotientMap_closedLongRay.choose

/-- The endpoint identification is a quotient. -/
theorem quotient_r : IsQuotientMap r :=
  LongCircle.exists_isQuotientMap_closedLongRay.choose_spec.1

/-- The only nontrivial equivalence class consists of the two endpoints. -/
theorem r_eq (x y : OnePoint LongRay) : r x = r y ↔ x = y ∨ (x ∈ ends ∧ y ∈ ends) :=
  LongCircle.exists_isQuotientMap_closedLongRay.choose_spec.2 x y

/-- The endpoints admit a real-valued separator. -/
theorem exists_separator : ∃ f : C(OnePoint LongRay, ℝ), f ↑(⊥ : LongRay) = 0 ∧
    f ∞ = 1 := by
  obtain ⟨f, h, k, _⟩ := exists_continuous_zero_one_of_isClosed
    (isClosed_singleton (X := OnePoint LongRay) (x := ↑(⊥ : LongRay)))
    (isClosed_singleton (x := (∞ : OnePoint LongRay))) (by simp)
  exact ⟨f, h (mem_singleton _), k (mem_singleton _)⟩

/-- At positive height the last coordinate separates the two ends. -/
def imageMap (p : Strip) : OnePoint OpenLongRay × unitInterval × ℝ :=
  (r p.1, p.2, (p.2 : ℝ) * exists_separator.choose p.1)

/-- Compact Hausdorff quotient identifying the bottom corners. -/
abbrev Core := ↥(range imageMap)

/-- The map from the strip onto the pinched strip. -/
def q : Strip → Core := rangeFactorization imageMap

/-- Continuity of the quotient parametrisation. -/
theorem continuous_q : Continuous q := by
  have h : Continuous imageMap := (quotient_r.continuous.comp continuous_fst).prodMk
    (continuous_snd.prodMk ((continuous_subtypeVal.comp continuous_snd).mul
      (exists_separator.choose.continuous.comp continuous_fst)))
  exact h.subtype_mk _

/-- The quotient map from the original compact strip. -/
theorem quotient_q : IsQuotientMap q :=
  continuous_q.isClosedMap.isQuotientMap continuous_q rangeFactorization_surjective

instance : CompactSpace Core :=
  quotient_q.surjective.compactSpace continuous_q

/-- Height coordinate. -/
def height (x : Core) : unitInterval := x.val.2.1

/-- The height is continuous, including at the pinch. -/
theorem continuous_height : Continuous height := continuous_subtypeVal.snd.fst

/-- Pinching preserves the height. -/
@[simp] theorem height_q (x : Strip) : height (q x) = x.2 := rfl

/-- The only nontrivial identification is at height zero. -/
theorem q_eq (x y : Strip) :
    q x = q y ↔ x = y ∨ x.2 = 0 ∧ y.2 = 0 ∧ x.1 ∈ ends ∧ y.1 ∈ ends := by
  rcases x with ⟨x, t⟩
  rcases y with ⟨y, s⟩
  have h := exists_separator.choose_spec
  constructor
  · intro he
    have hts : t = s := congrArg height he
    subst s
    have hr : r x = r y := congrArg (fun p : Core ↦ p.val.1) he
    obtain rfl | ⟨hx, hy⟩ := (r_eq _ _).mp hr
    · exact .inl rfl
    have hm : (t : ℝ) * exists_separator.choose x = (t : ℝ) * exists_separator.choose y :=
      congrArg (fun p : Core ↦ p.val.2.2) he
    by_cases hxy : x = y
    · exact .inl (by rw [hxy])
    have ht : t = 0 := by
      apply Subtype.ext
      rcases hx with rfl | hx <;> rcases hy with rfl | hy
      · exact (hxy rfl).elim
      · rw [mem_singleton_iff] at hy
        rw [hy, h.1, h.2, mul_zero, mul_one] at hm
        exact hm.symm
      · rw [mem_singleton_iff] at hx
        rw [hx, h.1, h.2, mul_zero, mul_one] at hm
        exact hm
      · exact (hxy ((mem_singleton_iff.mp hx).trans (mem_singleton_iff.mp hy).symm)).elim
    exact .inr ⟨ht, ht, hx, hy⟩
  · rintro (hxy | ⟨ht, hs, hx, hy⟩)
    · rw [hxy]
    change t = 0 at ht
    change s = 0 at hs
    subst t s
    exact Subtype.ext (Prod.ext ((r_eq _ _).mpr (.inr ⟨hx, hy⟩)) (Prod.ext rfl (by
      change (0 : unitInterval).val * _ = (0 : unitInterval).val * _
      simp)))

/-- The long edge of the strip. -/
def e (y : unitInterval) : Core := q (∞, y)

/-- The long edge is parametrised continuously. -/
theorem continuous_e : Continuous e :=
  continuous_q.comp (continuous_const.prodMk continuous_id)

/-- The long edge retains the topology of the interval. -/
theorem embed_e : IsClosedEmbedding e :=
  continuous_e.isClosedEmbedding (fun _ _ h ↦ congrArg height h)

/-- The pinched strip with an extra interval over its long edge. -/
inductive Space
  /-- A point of the pinched strip. -/
  | base (x : Core)
  /-- A point of the open interval layer. -/
  | tip (t : unitInterval)

open Space

instance : TopologicalSpace Space where
  IsOpen U := IsOpen (base ⁻¹' U) ∧ IsOpen (tip ⁻¹' U) ∧ ∀ t, base (e t) ∈ U → tip t ∈ U
  isOpen_univ := ⟨isOpen_univ, isOpen_univ, fun _ _ ↦ trivial⟩
  isOpen_inter _ _ h k :=
    ⟨h.1.inter k.1, h.2.1.inter k.2.1, fun t hx ↦ ⟨h.2.2 t hx.1, k.2.2 t hx.2⟩⟩
  isOpen_sUnion _ h := by
    refine ⟨?_, ?_, ?_⟩
    · rw [preimage_sUnion]
      exact isOpen_biUnion fun U hU ↦ (h U hU).1
    · rw [preimage_sUnion]
      exact isOpen_biUnion fun U hU ↦ (h U hU).2.1
    · rintro t ⟨U, hU, hx⟩
      exact ⟨U, hU, (h U hU).2.2 t hx⟩

/-- Openness amounts to open traces and the implication along each pair. -/
theorem isOpen_iff {U : Set Space} :
    IsOpen U ↔ IsOpen (base ⁻¹' U) ∧ IsOpen (tip ⁻¹' U) ∧ ∀ t, base (e t) ∈ U → tip t ∈ U :=
  Iff.rfl

/-- Projection to the strip. -/
def proj : Space → Core
  | base x => x
  | tip t => e t

/-- The projection fixes the pinched strip. -/
@[simp] theorem proj_base (x : Core) : proj (base x) = x := rfl

/-- The projection sends the extra interval onto the long edge. -/
@[simp] theorem proj_tip (t : unitInterval) : proj (tip t) = e t := rfl

/-- Continuity of the strip inclusion. -/
theorem continuous_base : Continuous base :=
  continuous_def.mpr fun _ h ↦ (isOpen_iff.mp h).1

/-- Continuity of the extra interval inclusion. -/
theorem continuous_tip : Continuous tip :=
  continuous_def.mpr fun _ h ↦ (isOpen_iff.mp h).2.1

/-- The projection is continuous on the enlarged strip. -/
theorem continuous_proj : Continuous proj :=
  continuous_def.mpr fun _ h ↦ isOpen_iff.mpr ⟨h, h.preimage continuous_e, fun _ hx ↦ hx⟩

/-- Each point specialises to its projection. -/
theorem specializes_proj (x : Space) : x ⤳ base (proj x) := by
  cases x with
  | base _ => exact specializes_rfl
  | tip t => exact specializes_iff_forall_open.mpr fun U h he ↦ (isOpen_iff.mp h).2.2 t he

/-- The extra interval is an open subspace. -/
theorem open_tip : IsOpenEmbedding tip := by
  refine .of_continuous_injective_isOpenMap continuous_tip (fun _ _ ↦ Space.tip.inj) ?_
  intro U h
  have he : base ⁻¹' (tip '' U) = ∅ := by
    ext x
    exact iff_of_false (by rintro ⟨_, _, h⟩; contradiction) (notMem_empty _)
  refine isOpen_iff.mpr ⟨he.symm ▸ isOpen_empty, ?_, ?_⟩
  · rwa [preimage_image_eq _ (show Injective tip from fun _ _ ↦ Space.tip.inj)]
  · rintro _ ⟨_, _, h⟩
    contradiction

/-- The pinched strip is a closed subspace. -/
theorem closed_base : IsClosedEmbedding base := by
  refine ⟨.of_comp continuous_base continuous_proj (.id (X := Core)), ?_⟩
  have he : (range base)ᶜ = range tip := by
    ext x
    cases x <;> simp
  exact isOpen_compl_iff.mp (he.symm ▸ open_tip.isOpen_range)

/-- The two compact pieces cover the enlarged strip. -/
theorem union_pieces : range base ∪ range tip = univ := by
  apply eq_univ_of_forall
  rintro (x | t)
  · exact .inl (mem_range_self x)
  · exact .inr (mem_range_self t)

instance : CompactSpace Space := by
  constructor
  rw [← union_pieces]
  exact (isCompact_range continuous_base).union (isCompact_range continuous_tip)

instance : Nontrivial Space := ⟨tip 0, tip 1, fun h ↦ zero_ne_one (Space.tip.inj h)⟩

end TopologyByExample.PinchedStrip
