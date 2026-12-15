/-
Copyright (c) 2026 Lucas Wiman. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Lucas Wiman
-/
module

public import TopologyByExample.Spaces.UniformCorkscrewCone
public import TopologyByExample.Theorems.IsolatedComposition
public import TopologyByExample.OpenProblems.CompactOpenQuestions

/-!
# The compact-open homeomorphism group of the uniform cone over the Tychonoff corkscrew

TBE-OP-6014: for the uniform cone over the Tychonoff corkscrew, the compact-open topology does
not make the homeomorphism group a topological group.

A homeomorphism `g` of a space `X` lifts to the homeomorphism of the uniform cone that fixes the
apex and sends `(x, t)` to `(g x, t)` (`UniformCorkscrewConeCompactOpen.coneHomeo`). The lift is a
group homomorphism and, for an R₁ base, a topology inducing map for the compact-open topologies
(`UniformCorkscrewConeCompactOpen.isInducing_coneHomeo`): a compact set of the cone is, above any
positive height, a compact set of `X × (0, 1]`, and the cone's open sets around the apex contain
uniform strips, which every lift preserves. So if the cone's homeomorphism group is a
compact-open topological group, so is that of the base
(`UniformCorkscrewConeCompactOpen.compactOpenHomeoGroup_of_uniformCone`).

For the Tychonoff corkscrew itself composition is not continuous: the upper end has no compact
neighbourhood and is approached by isolated points, and isolated points are dense
(`HomeoGroups.not_compactOpenHomeoGroup_of_isolated_limit`, as for the sequentially compact
variant). Short arguments; not claimed as new.

This file was written by Claude Opus 5.5 (Anthropic's AI model) working under the direction of
Lucas Wiman (lucaswiman).
-/

@[expose] public section

open Set Filter Topology TopologicalSpace

namespace TopologyByExample.OpenProblems.Solutions.UniformCorkscrewConeCompactOpen

open UniformCone

section Lift

variable {X : Type*}

/-- The cone over a self-map: the apex is fixed and heights are kept. -/
def coneFun (f : X → X) (z : UniformCone X) : UniformCone X :=
  Option.map (Prod.map f id) z

theorem coneFun_apex (f : X → X) : coneFun f apex = apex := rfl

theorem coneFun_of (f : X → X) (p : X × ConeHeight) : coneFun f (of p) = of (f p.1, p.2) := rfl

variable [TopologicalSpace X]

theorem continuous_coneFun {f : X → X} (hf : Continuous f) : Continuous (coneFun f) := by
  rw [continuous_def]
  intro s hs
  obtain ⟨hs₁, hs₂⟩ := (isOpen_iff s).mp hs
  refine (isOpen_iff _).mpr ⟨hs₁.preimage (hf.prodMap continuous_id), fun ha ↦ ?_⟩
  obtain ⟨ε, hε, h⟩ := hs₂ ha
  exact ⟨ε, hε, fun p hp ↦ h (f p.1, p.2) hp⟩

/-- The homeomorphism of the uniform cone induced by a homeomorphism of the base. -/
def coneHomeo (g : X ≃ₜ X) : UniformCone X ≃ₜ UniformCone X where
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

/-- `g ↦ g × id` on `X × (0, 1]`, as a map of mapping spaces. -/
def prodHeight (g : C(X, X)) : C(X × ConeHeight, X × ConeHeight) :=
  (g.comp ContinuousMap.fst).prodMk ContinuousMap.snd

theorem continuous_prodHeight [R1Space X] : Continuous (prodHeight (X := X)) :=
  ContinuousMap.continuous_prodMk.comp
    ((ContinuousMap.continuous_precomp _).prodMk continuous_const)

/-- Below a positive height, a compact set of the cone either contains nothing or is carried into
an open set containing the apex. -/
theorem exists_height {K U : Set (UniformCone X)} (hK : IsCompact K) (hU : IsOpen U)
    (hKU : apex ∈ K → apex ∈ U) :
    ∃ ε : ℝ, 0 < ε ∧ ∀ p : X × ConeHeight, of p ∈ K → p.2.val < ε → ∀ y, of (y, p.2) ∈ U := by
  by_cases ha : apex ∈ K
  · obtain ⟨ε, hε, hsub⟩ := exists_strip_subset (hU.mem_nhds (hKU ha))
    exact ⟨ε, hε, fun p _ hp y ↦ hsub hp⟩
  · rcases K.eq_empty_or_nonempty with rfl | hne
    · exact ⟨1, one_pos, fun p hp ↦ hp.elim⟩
    obtain ⟨z, hz, hmin⟩ := hK.exists_isMinOn hne continuous_height.continuousOn
    cases z with
    | none => exact (ha hz).elim
    | some q =>
      refine ⟨q.2.val, q.2.property.1, fun p hp hlt ↦ ?_⟩
      exact ((not_lt.mpr (hmin hp)) hlt).elim

theorem isOpen_setOf_mapsTo [R1Space X] {K U : Set (UniformCone X)} (hK : IsCompact K)
    (hU : IsOpen U) :
    IsOpen[compactOpenHomeoTopology X] {g : X ≃ₜ X | MapsTo (coneHomeo g) K U} := by
  let := compactOpenHomeoTopology X
  by_cases hKU : apex ∈ K → apex ∈ U
  · obtain ⟨ε, hε0, hε⟩ := exists_height hK hU hKU
    let K' := (of : X × ConeHeight → UniformCone X) ⁻¹' (K ∩ {z | ε ≤ height z})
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
    Continuous[compactOpenHomeoTopology X, compactOpenHomeoTopology (UniformCone X)]
      (coneHomeo (X := X)) := by
  let := compactOpenHomeoTopology X
  let := compactOpenHomeoTopology (UniformCone X)
  refine continuous_induced_rng.mpr (ContinuousMap.continuous_compactOpen.mpr fun K hK U hU ↦ ?_)
  exact isOpen_setOf_mapsTo hK hU

/-- For an R₁ base, lifting to the cone is a topology inducing map of homeomorphism groups. -/
theorem isInducing_coneHomeo [R1Space X] :
    @IsInducing _ _ (compactOpenHomeoTopology X) (compactOpenHomeoTopology (UniformCone X))
      (coneHomeo (X := X)) := by
  let := compactOpenHomeoTopology X
  let := compactOpenHomeoTopology (UniformCone X)
  let b : C(X, UniformCone X) := ⟨base, continuous_base⟩
  have hcomp : (fun G : C(UniformCone X, UniformCone X) ↦ G.comp b) ∘
      (fun h : UniformCone X ≃ₜ UniformCone X ↦ h.toContinuousMap) ∘ coneHomeo =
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

/-- If the homeomorphisms of the uniform cone form a compact-open topological group, so do those
of an R₁ base. -/
theorem compactOpenHomeoGroup_of_uniformCone [R1Space X]
    (h : CompactOpenHomeoGroup (UniformCone X)) : CompactOpenHomeoGroup X := by
  let := compactOpenHomeoTopology X
  let := compactOpenHomeoTopology (UniformCone X)
  have hi := isInducing_coneHomeo (X := X)
  have hc := continuous_coneHomeo (X := X)
  refine ⟨hi.continuous_iff.mpr ?_, hi.continuous_iff.mpr ?_⟩
  · have he : (coneHomeo ∘ fun p : (X ≃ₜ X) × (X ≃ₜ X) ↦ p.1.trans p.2) =
        (fun q : (UniformCone X ≃ₜ UniformCone X) × (UniformCone X ≃ₜ UniformCone X) ↦
          q.1.trans q.2) ∘ Prod.map coneHomeo coneHomeo :=
      funext fun p ↦ coneHomeo_trans p.1 p.2
    rw [he]
    exact h.continuous_comp.comp (hc.prodMap hc)
  · have he : (coneHomeo ∘ fun f : X ≃ₜ X ↦ f.symm) =
        (fun f : UniformCone X ≃ₜ UniformCone X ↦ f.symm) ∘ coneHomeo :=
      funext coneHomeo_symm
    rw [he]
    exact h.continuous_symm.comp hc

end Lift

/-! ### The Tychonoff corkscrew -/

section Corkscrew

open TychonoffCorkscrew DeletedTychonoffPlank
open scoped _root_.OnePoint

theorem plank_not_isCompact : ¬IsCompact (univ : Set DeletedTychonoffPlank) := by
  intro h
  have hc := (h.image continuous_subtypeVal).isClosed
  let f : OnePoint OmegaOne → OnePoint OmegaOne × OnePoint ℕ := fun a ↦ (a, ∞)
  have hf : Continuous f := continuous_id.prodMk continuous_const
  have hs : range ((↑) : OmegaOne → OnePoint OmegaOne) ⊆
      f ⁻¹' (Subtype.val '' (univ : Set DeletedTychonoffPlank)) := by
    rintro _ ⟨a, rfl⟩
    exact ⟨mkCoe a ∞, trivial, rfl⟩
  obtain ⟨z, _, hz⟩ := closure_minimal hs (hc.preimage hf)
    (OnePoint.denseRange_coe (∞ : OnePoint OmegaOne))
  exact z.property hz

theorem pos_not_compact_nhds : ¬∃ K : Set TychonoffCorkscrew.Space, IsCompact K ∧ K ∈ 𝓝 .pos := by
  rintro ⟨K, hk, hm⟩
  obtain ⟨U, hs, ho, hu⟩ := mem_nhds_iff.mp hm
  obtain ⟨N, hN⟩ := (gluing.isOpen_iff.mp ho).2.2 hu
  have hpre : gluing.chart N ⁻¹' K = univ := eq_univ_of_forall fun y ↦ hs (hN N le_rfl y)
  exact plank_not_isCompact (hpre ▸ (gluing.closedEmbedding_chart N).isCompact_preimage hk)

/-- A point of the bottom row at the first ordinal. -/
noncomputable def corner : DeletedTychonoffPlank := mkCoe ⊥ (0 : ℕ)

theorem isOpen_chart_corner (n : ℤ) :
    IsOpen ({gluing.chart n corner} : Set TychonoffCorkscrew.Space) := by
  have hp : IsOpen ({corner} : Set DeletedTychonoffPlank) := by
    have h := isOpenEmbedding_mkCoe_zero.isOpenMap _ (OmegaOne.isOpen_Iic ⊥)
    rwa [Iic_bot, image_singleton] at h
  rw [← image_singleton (f := gluing.chart n) (a := corner)]
  exact gluing.isOpen_chart_image hp
    (disjoint_singleton_left.mpr (OnePoint.coe_ne_infty _))
    (disjoint_singleton_left.mpr (OnePoint.coe_ne_infty _)) n

/-- Composition is not continuous on the compact-open homeomorphism group of the corkscrew. -/
theorem tychonoffCorkscrew_not_compactOpenHomeoGroup :
    ¬CompactOpenHomeoGroup TychonoffCorkscrew.Space := by
  have := TychonoffCorkscrew.scatteredSpace
  refine HomeoGroups.not_compactOpenHomeoGroup_of_isolated_limit ?_ .pos pos_not_compact_nhds ?_
  · rw [dense_iff_inter_open]
    intro U hU ne
    obtain ⟨x, hx, W, hw, hs⟩ := ScatteredSpace.exists_isolated ne
    refine ⟨x, hx, ?_⟩
    change IsOpen ({x} : Set TychonoffCorkscrew.Space)
    apply isOpen_iff_mem_nhds.mpr
    rintro y (rfl : y = x)
    exact mem_of_superset (inter_mem hw (hU.mem_nhds hx)) hs
  · intro U ho hu
    obtain ⟨N, hN⟩ := (gluing.isOpen_iff.mp ho).2.2 hu
    refine ⟨fun n ↦ gluing.chart ((n : ℤ) + N) corner,
      fun n ↦ ⟨hN _ (by omega) _, isOpen_chart_corner _⟩, ?_⟩
    apply (gluing.tendsto_pos fun _ ↦ corner).comp (f := fun n : ℕ ↦ (n : ℤ) + N)
    refine tendsto_atTop.mpr fun b ↦ eventually_atTop.mpr ⟨(b - N).toNat, ?_⟩
    exact fun i hi ↦ by omega

end Corkscrew

/-- **TBE-OP-6014.** The compact-open topology does not make the homeomorphism group of the
uniform cone over the Tychonoff corkscrew a topological group. -/
theorem op6014 : ¬CompactOpenQuestions.CompactOpenGroupUniformCorkscrewCone := fun h ↦
  tychonoffCorkscrew_not_compactOpenHomeoGroup (compactOpenHomeoGroup_of_uniformCone h)

end TopologyByExample.OpenProblems.Solutions.UniformCorkscrewConeCompactOpen
