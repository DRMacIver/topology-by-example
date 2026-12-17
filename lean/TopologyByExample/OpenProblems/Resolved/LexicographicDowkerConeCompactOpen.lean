/-
Copyright (c) 2026 Lucas Wiman. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Lucas Wiman
-/
module

public import TopologyByExample.Spaces.LexicographicDowkerCone
public import TopologyByExample.Spaces.RudinBoxHomeomorphisms
public import TopologyByExample.OpenProblems.CompactOpenQuestions

/-!
# The compact-open homeomorphism group of the lexicographic Dowker cone

TBE-OP-5999: for the cone over Rudin's Dowker space with heights in the positive part of the
lexicographically ordered Hilbert cube, the compact-open topology does not make the homeomorphism
group a topological group.

A homeomorphism `g` of the base `X` lifts to the homeomorphism of the cone that fixes the apex and
sends `(x, t)` to `(g x, t)` (`LexicographicDowkerConeCompactOpen.coneHomeo`). The lift is a group
homomorphism and, for an R₁ base, a topology inducing map for the compact-open topologies
(`LexicographicDowkerConeCompactOpen.isInducing_coneHomeo`): a compact set of the cone is, above a
positive height, a compact set of the positive part, and open sets around the apex contain uniform
strips, which every lift preserves; composing with the top-height copy of the base recovers `g`.
So a compact-open topological homeomorphism group on the cone would give one on the base
(`LexicographicDowkerConeCompactOpen.compactOpenHomeoGroup_of_pathlessCone`), and Rudin's Dowker
space has none (`RudinDowker.not_compactOpenHomeoGroup`). This is the argument used for the
uniform cone over the Tychonoff corkscrew, with lexicographic heights. Short arguments; not
claimed as new.

This file was written by Claude Opus 5.5 (Anthropic's AI model) working under the direction of
Lucas Wiman (lucaswiman).
-/

@[expose] public section

open Set Filter Topology TopologicalSpace

namespace TopologyByExample.OpenProblems.Solutions.LexicographicDowkerConeCompactOpen

open PathlessCone

section Lift

variable {X : Type*}

/-- The cone over a self-map: the apex is fixed and heights are kept. -/
def coneFun (f : X → X) (z : PathlessCone X) : PathlessCone X :=
  Option.map (Prod.map f id) z

theorem coneFun_apex (f : X → X) : coneFun f apex = apex := rfl

theorem coneFun_of (f : X → X) (p : X × PathlessConeHeight) :
    coneFun f (of p) = of (f p.1, p.2) := rfl

variable [TopologicalSpace X]

theorem continuous_coneFun {f : X → X} (hf : Continuous f) : Continuous (coneFun f) := by
  rw [continuous_def]
  intro s hs
  obtain ⟨hs₁, hs₂⟩ := (isOpen_iff s).mp hs
  refine (isOpen_iff _).mpr ⟨hs₁.preimage (hf.prodMap continuous_id), fun ha ↦ ?_⟩
  obtain ⟨ε, hε, h⟩ := hs₂ ha
  exact ⟨ε, hε, fun p hp ↦ h (f p.1, p.2) hp⟩

/-- The homeomorphism of the cone induced by a homeomorphism of the base. -/
def coneHomeo (g : X ≃ₜ X) : PathlessCone X ≃ₜ PathlessCone X where
  toFun := coneFun g
  invFun := coneFun g.symm
  left_inv z := by
    cases z with
    | none => rfl
    | some p => exact congrArg some (Prod.ext (g.symm_apply_apply p.1) rfl)
  right_inv z := by
    cases z with
    | none => rfl
    | some p => exact congrArg some (Prod.ext (g.apply_symm_apply p.1) rfl)
  continuous_toFun := continuous_coneFun g.continuous
  continuous_invFun := continuous_coneFun g.symm.continuous

theorem coneHomeo_trans (f g : X ≃ₜ X) :
    coneHomeo (f.trans g) = (coneHomeo f).trans (coneHomeo g) :=
  Homeomorph.ext fun z ↦ by cases z <;> rfl

theorem coneHomeo_symm (f : X ≃ₜ X) : coneHomeo f.symm = (coneHomeo f).symm :=
  Homeomorph.ext fun _ ↦ rfl

/-- `g ↦ g × id` on the positive part, as a map of mapping spaces. -/
noncomputable def prodHeight (g : C(X, X)) : C(X × PathlessConeHeight, X × PathlessConeHeight) :=
  (g.comp ContinuousMap.fst).prodMk ContinuousMap.snd

theorem continuous_prodHeight [R1Space X] : Continuous (prodHeight (X := X)) :=
  ContinuousMap.continuous_prodMk.comp
    ((ContinuousMap.continuous_precomp _).prodMk continuous_const)

/-- Below a positive height, a compact set of the cone either contains nothing or is carried into
an open set containing the apex. -/
theorem exists_height {K U : Set (PathlessCone X)} (hK : IsCompact K) (hU : IsOpen U)
    (hKU : apex ∈ K → apex ∈ U) :
    ∃ ε : LexicographicHilbertCube, ⊥ < ε ∧
      ∀ p : X × PathlessConeHeight, of p ∈ K → p.2.val < ε → ∀ y, of (y, p.2) ∈ U := by
  by_cases ha : apex ∈ K
  · obtain ⟨ε, hε, hsub⟩ := exists_strip_subset (hU.mem_nhds (hKU ha))
    exact ⟨ε, hε, fun p _ hp y ↦ hsub hp⟩
  · rcases K.eq_empty_or_nonempty with rfl | hne
    · exact ⟨⊤, bot_lt_top, fun p hp ↦ hp.elim⟩
    obtain ⟨z, hz, hmin⟩ := hK.exists_isMinOn hne continuous_height.continuousOn
    cases z with
    | none => exact (ha hz).elim
    | some q =>
      refine ⟨q.2.val, q.2.property, fun p hp hlt ↦ ?_⟩
      exact ((not_lt.mpr (hmin hp)) hlt).elim

theorem isOpen_setOf_mapsTo [R1Space X] {K U : Set (PathlessCone X)} (hK : IsCompact K)
    (hU : IsOpen U) :
    IsOpen[compactOpenHomeoTopology X] {g : X ≃ₜ X | MapsTo (coneHomeo g) K U} := by
  let := compactOpenHomeoTopology X
  by_cases hKU : apex ∈ K → apex ∈ U
  · obtain ⟨ε, hε0, hε⟩ := exists_height hK hU hKU
    let K' := (of : X × PathlessConeHeight → PathlessCone X) ⁻¹' (K ∩ {z | ε ≤ height z})
    have hK' : IsCompact K' := by
      refine isOpenEmbedding_of.isInducing.isCompact_preimage'
        (hK.inter_right (isClosed_le continuous_const continuous_height)) ?_
      rintro z ⟨-, hz⟩
      cases z with
      | none =>
        exact ((not_le.mpr hε0) hz).elim
      | some p => exact ⟨p, rfl⟩
    have he : {g : X ≃ₜ X | MapsTo (coneHomeo g) K U} =
        (fun g : X ≃ₜ X ↦ prodHeight g.toContinuousMap) ⁻¹'
          {F | MapsTo F K' (of ⁻¹' U)} := by
      ext g
      refine ⟨fun h p hp ↦ h hp.1, fun h z hz ↦ ?_⟩
      cases z with
      | none => exact hKU hz
      | some p =>
        by_cases hp : ε ≤ p.2.val
        · exact h (show p ∈ K' from ⟨hz, hp⟩)
        · exact hε p hz (not_le.mp hp) (g p.1)
    rw [he]
    exact (ContinuousMap.isOpen_setOfPred_mapsTo hK' (hU.preimage continuous_of)).preimage
      (continuous_prodHeight.comp continuous_induced_dom)
  · have he : {g : X ≃ₜ X | MapsTo (coneHomeo g) K U} = ∅ := by
      push Not at hKU
      exact eq_empty_of_forall_notMem fun g h ↦ hKU.2 (h hKU.1)
    rw [he]
    exact isOpen_empty

theorem continuous_coneHomeo [R1Space X] :
    Continuous[compactOpenHomeoTopology X, compactOpenHomeoTopology (PathlessCone X)]
      (coneHomeo (X := X)) := by
  let := compactOpenHomeoTopology X
  let := compactOpenHomeoTopology (PathlessCone X)
  refine continuous_induced_rng.mpr (ContinuousMap.continuous_compactOpen.mpr fun K hK U hU ↦ ?_)
  exact isOpen_setOf_mapsTo hK hU

/-- For an R₁ base, lifting to the cone is a topology inducing map of homeomorphism groups. -/
theorem isInducing_coneHomeo [R1Space X] :
    @IsInducing _ _ (compactOpenHomeoTopology X) (compactOpenHomeoTopology (PathlessCone X))
      (coneHomeo (X := X)) := by
  let := compactOpenHomeoTopology X
  let := compactOpenHomeoTopology (PathlessCone X)
  let b : C(X, PathlessCone X) := ⟨base, continuous_base⟩
  have hcomp : (fun G : C(PathlessCone X, PathlessCone X) ↦ G.comp b) ∘
      (fun h : PathlessCone X ≃ₜ PathlessCone X ↦ h.toContinuousMap) ∘ coneHomeo =
      b.comp ∘ fun g : X ≃ₜ X ↦ g.toContinuousMap := by
    funext g
    ext x
    rfl
  have hind : IsInducing (b.comp ∘ fun g : X ≃ₜ X ↦ g.toContinuousMap) :=
    (ContinuousMap.isInducing_postcomp b isEmbedding_base.isInducing).comp
      (IsInducing.induced _)
  rw [← hcomp] at hind
  exact IsInducing.of_comp continuous_coneHomeo
    ((ContinuousMap.continuous_precomp b).comp continuous_induced_dom) hind

/-- If the homeomorphisms of the cone form a compact-open topological group, so do those
of an R₁ base. -/
theorem compactOpenHomeoGroup_of_pathlessCone [R1Space X]
    (h : CompactOpenHomeoGroup (PathlessCone X)) : CompactOpenHomeoGroup X := by
  let := compactOpenHomeoTopology X
  let := compactOpenHomeoTopology (PathlessCone X)
  have hi := isInducing_coneHomeo (X := X)
  have hc := continuous_coneHomeo (X := X)
  refine ⟨hi.continuous_iff.mpr ?_, hi.continuous_iff.mpr ?_⟩
  · have he : (coneHomeo ∘ fun p : (X ≃ₜ X) × (X ≃ₜ X) ↦ p.1.trans p.2) =
        (fun q : (PathlessCone X ≃ₜ PathlessCone X) × (PathlessCone X ≃ₜ PathlessCone X) ↦
          q.1.trans q.2) ∘ Prod.map coneHomeo coneHomeo :=
      funext fun p ↦ coneHomeo_trans p.1 p.2
    rw [he]
    exact h.continuous_comp.comp (hc.prodMap hc)
  · have he : (coneHomeo ∘ fun f : X ≃ₜ X ↦ f.symm) =
        (fun f : PathlessCone X ≃ₜ PathlessCone X ↦ f.symm) ∘ coneHomeo :=
      funext coneHomeo_symm
    rw [he]
    exact h.continuous_symm.comp hc

end Lift

/-- **TBE-OP-5999.** The compact-open topology does not make the homeomorphism group of the
lexicographic Dowker cone a topological group. -/
theorem op5999 : ¬CompactOpenQuestions.CompactOpenGroupLexicographicDowkerCone := fun h ↦
  RudinDowker.not_compactOpenHomeoGroup (compactOpenHomeoGroup_of_pathlessCone h)

end TopologyByExample.OpenProblems.Solutions.LexicographicDowkerConeCompactOpen
