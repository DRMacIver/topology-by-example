/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.CoreBase.Marks
import TopologyByExample.Theorems.PolishSpacesBrouwerDim
import TopologyByExample.Theorems.PolishSpacesOperators
import TopologyByExample.Theorems.CompactDispersionRemainder
import TopologyByExample.Theorems.SpecializationContractions
import Mathlib.Tactic.NormNum

/-!
# Collapsing the extra coordinates of the base

Moving an extra point to its ordinary counterpart gives a homotopy by
specialization. Scale the time coordinate back to zero, which never
violates the possible restriction beyond three. Contract the grid in the
remaining fibre by a second pair of specialization homotopies.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

open Set Function Topology TopologicalSpace ContinuousMap

namespace TopologyByExample.CoreBase

/-! ## Countable structure of the base

Each choice of vertex and tag allows a closed subset of the real line
as time coordinate. This gives a countable cover by σ-compact subspaces.
Dimension follows by embedding in a product with a countable factor.
-/

section

namespace Space

variable {F : Type} {v : F × Grid} {P C Q : Bool} [TopologicalSpace F] [Countable F]

/-- The base is second countable for a countable Alexandrov input. -/
theorem second [AlexandrovDiscrete F] : SecondCountableTopology (Space v P C Q) := by
  exact secondCountableTopology_induced (Space v P C Q) _ Subtype.val

/-- Countable dimension of the whole base. -/
theorem dim : CountableDimensionalSpace (Space v P C Q) := by
  have : EmbeddableInRealLine ℝ := ⟨id, IsEmbedding.id⟩
  have : CountableDimensionalSpace ℝ := PolishSpaces.embeddableInRealLine_countableDimensional
  have : CountableDimensionalSpace ((F × Grid) × Prop) :=
    PolishSpaces.countableDimensional_of_countable_cover (fun x ↦ {x})
      (eq_univ_of_forall fun x ↦ mem_iUnion.mpr ⟨x, rfl⟩)
      fun _ ↦ PolishSpaces.countableDimensional_of_subsingleton
  have : CountableDimensionalSpace (ℝ × (F × Grid) × Prop) :=
    PolishSpaces.prod_countableDimensional
  exact PolishSpaces.countableDimensionalSpace_of_isEmbedding IsEmbedding.subtypeVal

private def times (v : F × Grid) (P C Q : Bool) (r : (F × Grid) × Prop) : Set ℝ :=
  {t | Allowed P t ∧ (Q = true → 3 < t → r.1 = v) ∧ (r.2 → C = false ∧ t = 0)}

omit [TopologicalSpace F] [Countable F] in
private theorem closed_times (r : (F × Grid) × Prop) : IsClosed (times v P C Q r) :=
  (isClosed_Ici.inter (isClosed_imp isOpen_const isClosed_Iic)).inter
    ((isClosed_imp isOpen_const (isClosed_imp isOpen_Ioi isClosed_const)).inter
      (isClosed_imp isOpen_const (isClosed_const.inter isClosed_singleton)))

/-- The base is σ-compact even when the time axis is unbounded. -/
theorem sigma : SigmaCompactSpace (Space v P C Q) := by
  let S (r : (F × Grid) × Prop) := (fun t ↦ (t, r)) '' times v P C Q r
  have h : IsSigmaCompact (⋃ r, S r) := by
    refine isSigmaCompact_iUnion _ fun r ↦
      IsSigmaCompact.image (continuous_id.prodMk continuous_const) ?_
    exact isSigmaCompact_univ.of_isClosed_subset (closed_times r) (subset_univ _)
  refine (isSigmaCompact_iff_sigmaCompactSpace
    (s := {p : ℝ × (F × Grid) × Prop | p.1 ∈ times v P C Q p.2})).mp ?_
  convert h using 1
  ext ⟨t, r⟩
  constructor
  · intro ht
    exact mem_iUnion.mpr ⟨r, t, ht, rfl⟩
  · intro ht
    obtain ⟨w, s, hs, e⟩ := mem_iUnion.mp ht
    cases e
    exact hs

end Space

end

open SpecializationContractions
open scoped unitInterval

namespace Space

variable {F : Type} {v : F × Grid} {P C Q : Bool} [TopologicalSpace F]

/-- The full ordinary copy at time zero. -/
def bottom (v : F × Grid) (P C Q : Bool) : C(F × Grid, Space v P C Q) where
  toFun w := ordinary 0 w zero_allowed fun _ h ↦ by norm_num at h
  continuous_toFun :=
    (continuous_const.prodMk (continuous_id.prodMk continuous_const)).subtype_mk _

private def forgetTag (v : F × Grid) (P C Q : Bool) : C(Space v P C Q, Space v P C Q) where
  toFun x := ordinary x.time x.vertex x.allowed x.whisker
  continuous_toFun :=
    (continuous_time.prodMk (continuous_vertex.prodMk continuous_const)).subtype_mk _

omit [TopologicalSpace F] in
private theorem scale_le (t : I) (x : Space v P C Q) : t.val * x.time ≤ x.time :=
  mul_le_of_le_one_left x.allowed.1 t.property.2

private def scale (t : I) (x : Space v P C Q) : Space v P C Q :=
  ordinary (t.val * x.time) x.vertex
    ⟨mul_nonneg t.property.1 x.allowed.1, fun h ↦ (scale_le t x).trans (x.allowed.2 h)⟩
    fun hQ h ↦ x.whisker hQ (h.trans_le (scale_le t x))

private theorem retract_bottom :
    ((bottom v P C Q).comp ⟨vertex, continuous_vertex⟩).Homotopic
      (ContinuousMap.id (Space v P C Q)) := by
  refine Homotopic.trans (g := forgetTag v P C Q) ?_
    (Homotopic.symm (homotopic_of_specializes (fun _ ↦
      spec.mpr ⟨rfl, specializes_rfl, False.elim⟩)))
  exact ⟨{
    toFun p := scale p.1 p.2
    continuous_toFun :=
      (((continuous_subtypeVal.comp continuous_fst).mul
        (continuous_time.comp continuous_snd)).prodMk
        ((continuous_vertex.comp continuous_snd).prodMk continuous_const)).subtype_mk _
    map_zero_left x := eq_of_coords (zero_mul x.time) rfl rfl
    map_one_left x := eq_of_coords (one_mul x.time) rfl rfl }⟩

/-- The base is homotopy equivalent to the initially supplied space. -/
def equivalence (v : F × Grid) (P C Q : Bool) : Space v P C Q ≃ₕ F where
  toFun := ⟨fun x ↦ x.vertex.1, continuous_vertex.fst⟩
  invFun := (bottom v P C Q).comp ⟨fun z ↦ (z, Grid.origin), continuous_id.prodMk continuous_const⟩
  right_inv := Homotopic.refl _
  left_inv := by
    let up : C(Space v P C Q, F × Grid) :=
      ⟨fun x ↦ (x.vertex.1, Grid.raise x.vertex.2),
        continuous_vertex.fst.prodMk (Grid.raise.continuous.comp continuous_vertex.snd)⟩
    refine Homotopic.trans ?_ retract_bottom
    refine Homotopic.trans (g := (bottom v P C Q).comp up) ?_ (Homotopic.symm ?_)
    · exact homotopic_of_specializes fun x ↦
        (Specializes.prod (specializes_refl x.vertex.1) (Grid.origin_raise x.vertex.2)).map
          (bottom v P C Q).continuous
    · exact homotopic_of_specializes fun x ↦
        (Specializes.prod (specializes_refl x.vertex.1) (Grid.spec_raise x.vertex.2)).map
          (bottom v P C Q).continuous

private theorem path_of_equiv {X Y : Type} [TopologicalSpace X] [TopologicalSpace Y]
    [PathConnectedSpace Y] (e : X ≃ₕ Y) : PathConnectedSpace X := by
  obtain ⟨H⟩ := e.left_inv
  have h (x : X) : Joined (e.invFun (e x)) x :=
    ⟨{
      toFun t := H (t, x)
      continuous_toFun := H.continuous.comp (continuous_id.prodMk continuous_const)
      source' := H.map_zero_left x
      target' := H.map_one_left x }⟩
  exact ⟨Nonempty.map e.invFun inferInstance, fun x y ↦
    (h x).symm.trans (((PathConnectedSpace.joined (e x) (e y)).map e.invFun.continuous).trans
      (h y))⟩

/-- A path-connected input gives a connected base. -/
theorem connected [PathConnectedSpace F] : ConnectedSpace (Space v P C Q) := by
  have := path_of_equiv (equivalence v P C Q)
  infer_instance

end Space

end TopologyByExample.CoreBase
