/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Operators.DuplicateSelections
public import TopologyByExample.Operators.IndiscreteBlowUps
public import TopologyByExample.Operators.LeafBundle001
public import TopologyByExample.Operators.SparseTwin001
public import TopologyByExample.Theorems.DomainProducts
public import TopologyByExample.Theorems.DomainTheoryOperatorTransfers
public import TopologyByExample.Theorems.DuplicateCovering
public import TopologyByExample.Theorems.FiniteLeafExtension
public import TopologyByExample.Theorems.PrivateExtension
public import TopologyByExample.Theorems.QuasiSoberCompactOpenBasis
public import TopologyByExample.Theorems.SectionCompactTests
public import TopologyByExample.Theorems.SectionGames
public import TopologyByExample.Theorems.TinyBundle048
import all TopologyByExample.Theorems.CoverGames
import all TopologyByExample.Theorems.PointGames

/-!
# Selection games on extensions by isolated points

The private extension of a space has the same cover games as the space. The private sequence
extension `L(X)` is a retract of the Alexandroff duplicate of the product of `X` with a countable
indiscrete space, so the results on duplicates give the corresponding results for `L(X)`. Finally,
the closed extension of a space has the same ω-cover and compact-cover games as the space and is
always strongly Choquet.

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver.
-/

public section

open Set Filter Topology

namespace TopologyByExample

open CoverGames SelectionPrinciples

variable {X : Type*} [TopologicalSpace X] {k : Kind} {r : Size} {m : Memory}

namespace PrivateExtension

/-- Every open set containing an original point contains its leaves. -/
theorem specializes_base (y : PrivateExtension X) : y ⤳ base (proj y) :=
  specializes_iff_forall_open.mpr fun _ hs h ↦ expand_subset hs h

omit [TopologicalSpace X] in
private theorem proj_base : Function.LeftInverse (proj : PrivateExtension X → X) base :=
  fun _ ↦ rfl

/-- A space and its private extension have the same cover games. -/
theorem wins_iff : Wins k r m (PrivateExtension X) ↔ Wins k r m X :=
  wins_iff_of_section embedding.continuous continuous_proj proj_base specializes_base

/-- A space and its private extension have the same countable subcover properties. -/
theorem countableSubcover_iff :
    CountableSubcover k (PrivateExtension X) ↔ CountableSubcover k X :=
  countableSubcover_iff_of_section embedding.continuous continuous_proj proj_base specializes_base

/-- A space has groupable ω-subcovers if and only if its private extension does. -/
theorem omegaChooseGroupable_iff :
    OmegaChooseGroupable (PrivateExtension X) ↔ OmegaChooseGroupable X :=
  ⟨fun h ↦ h.image continuous_proj fun x ↦ ⟨base x, rfl⟩,
    fun h ↦ h.of_section embedding.continuous specializes_base⟩

/-- A space is strongly Choquet if and only if its private extension is. -/
theorem stronglyChoquetSpace_iff :
    StronglyChoquetSpace (PrivateExtension X) ↔ StronglyChoquetSpace X := by
  refine ⟨fun _ ↦ .of_retract embedding.continuous continuous_proj proj_base,
    fun h ↦ h.of_isolated embedding.continuous continuous_proj proj_base fun y hy ↦ ?_⟩
  cases y with
  | base x => exact (hy rfl).elim
  | leaf x j => exact open_leaf x j

/-- A space is σ-compact if and only if its private extension is. -/
theorem sigmaCompactSpace_iff :
    SigmaCompactSpace (PrivateExtension X) ↔ SigmaCompactSpace X := by
  refine ⟨fun _ ↦ embedding.sigmaCompactSpace, fun _ ↦ ?_⟩
  refine ⟨fun n ↦ expand (compactCovering X n), fun n ↦ ?_, ?_⟩
  · refine isCompact_iff_finite_subcover.mpr fun {ι} U ho hc ↦ ?_
    obtain ⟨t, ht⟩ := (isCompact_compactCovering X n).elim_finite_subcover
      (fun j ↦ base ⁻¹' U j) (fun j ↦ (ho j).preimage embedding.continuous)
      fun x hx ↦ by simpa using hc (show base x ∈ expand (compactCovering X n) from hx)
    refine ⟨t, fun y hy ↦ ?_⟩
    obtain ⟨j, hj, hx⟩ := mem_iUnion₂.mp (ht (show proj y ∈ compactCovering X n from hy))
    exact mem_iUnion₂.mpr ⟨j, hj, expand_subset (ho j) hx⟩
  · exact eq_univ_of_forall fun y ↦ mem_iUnion.mpr
      (iUnion_eq_univ_iff.mp (iUnion_compactCovering X) (proj y))

/-- A space is core-compact if and only if its private extension is. -/
theorem coreCompactSpace_iff :
    CoreCompactSpace (PrivateExtension X) ↔ CoreCompactSpace X := by
  refine ⟨fun _ ↦ coreCompactSpace_of_retract base proj embedding.continuous continuous_proj
    proj_base, fun h ↦ ⟨fun U hU y hy ↦ ?_⟩⟩
  cases y with
  | leaf x j =>
    refine ⟨{leaf x j}, open_leaf x j, rfl, singleton_subset_iff.mpr hy, fun 𝒰 _ hc ↦ ?_⟩
    obtain ⟨V, hV, hm⟩ := hc hy
    exact ⟨{V}, singleton_subset_iff.mpr hV, finite_singleton V, by simpa using hm⟩
  | base x =>
    obtain ⟨V, hV, hx, hVU, hw⟩ := h.exists_wayBelowOpen _ (hU.preimage embedding.continuous) x hy
    refine ⟨expand V, open_expand hV, hx,
      (preimage_mono hVU).trans (expand_subset hU), fun 𝒰 ho hc ↦ ?_⟩
    obtain ⟨ℱ, hs, hf, hcov⟩ := hw (preimage base '' 𝒰)
      (by rintro _ ⟨W, hW, rfl⟩; exact (ho W hW).preimage embedding.continuous) fun z hz ↦ by
        obtain ⟨W, hW, hzW⟩ := hc hz
        exact ⟨_, mem_image_of_mem _ hW, hzW⟩
    obtain ⟨𝒢, h𝒢, hfin, rfl⟩ := hf.exists_subset_finite_image_eq hs
    refine ⟨𝒢, h𝒢, hfin, fun y hy ↦ ?_⟩
    obtain ⟨_, ⟨W, hW, rfl⟩, hz⟩ := hcov hy
    exact ⟨W, hW, expand_subset (ho W (h𝒢 hW)) hz⟩

/-- A space is well-filtered if and only if its private extension is. -/
theorem wellFilteredSpace_iff :
    WellFilteredSpace (PrivateExtension X) ↔ WellFilteredSpace X := by
  refine ⟨fun _ ↦ wellFilteredSpace_of_retract base proj embedding.continuous continuous_proj
    proj_base, fun _ ↦ wellFilteredSpace_of_isolated embedding fun y hy ↦ ?_⟩
  cases y with
  | base x => exact (hy ⟨x, rfl⟩).elim
  | leaf x j => exact open_leaf x j

/-- A space is compactly coherent if and only if its private extension is. -/
theorem compactlyCoherentSpace_iff :
    CompactlyCoherentSpace (PrivateExtension X) ↔ CompactlyCoherentSpace X := by
  refine ⟨fun _ ↦ compactlyCoherentSpace_of_retract embedding.continuous continuous_proj
    proj_base, fun _ ↦ .of_isOpen fun A hA ↦ ?_⟩
  have hc {K : Set X} (hK : IsCompact K) : IsCompact (expand K) :=
    isCompact_preimage_of_finite (i := base) (p := proj)
      (fun V hV x hx ↦ ⟨base ⁻¹' V, hV.preimage embedding.continuous, hx, by
        exact (sdiff_eq_empty.mpr (expand_subset hV) : expand (base ⁻¹' V) \ V = ∅) ▸
          finite_empty⟩) hK fun _ hx ↦ hx
  have ho : IsOpen (base ⁻¹' A) := CompactlyCoherentSpace.isOpen_iff.mpr fun K hK ↦
    (hA _ (hc hK)).preimage (f := fun x : K ↦ (⟨base x, x.property⟩ : expand K))
      ((embedding.continuous.comp continuous_subtypeVal).subtype_mk _)
  refine isOpen_iff_forall_mem_open.mpr fun y hy ↦ ?_
  cases y with
  | leaf x j => exact ⟨{leaf x j}, singleton_subset_iff.mpr hy, open_leaf x j, rfl⟩
  | base x =>
    refine ⟨expand (base ⁻¹' A), fun z hz ↦ ?_, open_expand ho, hy⟩
    obtain ⟨O, hO, he⟩ := isOpen_induced_iff.mp (hA _ (hc (isCompact_singleton (x := proj z))))
    have hb : base (proj z) ∈ O := (Set.ext_iff.mp he ⟨base (proj z), rfl⟩).mpr hz
    exact (Set.ext_iff.mp he ⟨z, rfl⟩).mp (expand_subset hO hb)

end PrivateExtension

namespace FiniteLeafExtension

omit [TopologicalSpace X] in
private theorem proj_base : Function.LeftInverse (proj : FiniteLeafExtension X → X) base :=
  fun _ ↦ rfl

private theorem finite_exception (V : Set (FiniteLeafExtension X)) (hV : IsOpen V) (x : X)
    (hx : base x ∈ V) : ∃ W : Set X, IsOpen W ∧ x ∈ W ∧ (proj ⁻¹' W \ V).Finite := by
  obtain ⟨S, F, hS, hxS, hF, hs⟩ := hV x hx
  refine ⟨S, hS, hxS, (hF.image leaf).subset fun y ⟨h1, h2⟩ ↦ ?_⟩
  by_contra h
  exact h2 (hs ⟨h1, h⟩)

/-- The point-cover games with finite selections agree for a space and its private sequence
extension. -/
theorem wins_fin_iff : Wins .point .fin m (FiniteLeafExtension X) ↔ Wins .point .fin m X :=
  ⟨fun h ↦ h.of_retract embedding.continuous continuous_proj proj_base,
    fun h ↦ h.lift_finite (i := base) (p := proj) finite_exception⟩

/-- The duplicate that the private sequence extension is a retract of. -/
private abbrev Big (X : Type*) :=
  AlexandroffDuplicate (IndiscreteCountableProd X)

/-- Original points go to inner points and leaves to outer points. -/
private def lift : FiniteLeafExtension X → Big X
  | .base x => .inner (x, ⟨0⟩)
  | .leaf q => .outer (q.1, ⟨q.2⟩)

open Classical in
private noncomputable def collapse (z : Big X) : FiniteLeafExtension X :=
  if z = .inner (AlexandroffDuplicate.fst z) then .base (AlexandroffDuplicate.fst z).1
  else .leaf ((AlexandroffDuplicate.fst z).1, (AlexandroffDuplicate.fst z).2.val)

omit [TopologicalSpace X] in
private theorem collapse_inner (y : IndiscreteCountableProd X) :
    collapse (.inner y : Big X) = .base y.1 := by
  simp [collapse]

omit [TopologicalSpace X] in
private theorem collapse_outer (y : IndiscreteCountableProd X) :
    collapse (.outer y : Big X) = .leaf (y.1, y.2.val) := by
  simp [collapse]

omit [TopologicalSpace X] in
private theorem collapse_lift : Function.LeftInverse (collapse : Big X → _) lift := by
  rintro (x | q)
  · exact collapse_inner _
  · exact collapse_outer _

private theorem continuous_lift : Continuous (lift : FiniteLeafExtension X → Big X) := by
  refine continuous_def.mpr fun O hO x hx ↦ ?_
  obtain ⟨U, hU, hxU, F, hF, hs⟩ := AlexandroffDuplicate.exists_cylinder_subset hO hx
  refine ⟨(fun z ↦ (z, (⟨0⟩ : IndiscreteNat))) ⁻¹' U,
    (fun q : X × ℕ ↦ (q.1, (⟨q.2⟩ : IndiscreteNat))) ⁻¹' F, hU.preimage (by fun_prop),
    hxU, hF.preimage ?_, ?_⟩
  · rintro ⟨a, m⟩ - ⟨b, n⟩ - h
    simpa using h
  · have hsat (z : X) (a b : IndiscreteNat) (h : (z, a) ∈ U) : (z, b) ∈ U :=
      ((specializes_refl z).prod (Inseparable.all b a).specializes).mem_open hU h
    rintro (z | q) hz
    · have hzU := base_mem.mp hz
      exact @hs (.inner (z, ⟨0⟩)) ⟨hzU, by rintro ⟨_, _, h⟩; cases h⟩
    · obtain ⟨h1, h2⟩ := leaf_mem.mp hz
      refine @hs (.outer (q.1, ⟨q.2⟩)) ⟨hsat _ _ _ h1, ?_⟩
      rintro ⟨y, hy, he⟩
      cases he
      exact h2 hy

private theorem continuous_collapse : Continuous (collapse : Big X → FiniteLeafExtension X) := by
  refine continuous_iff_continuousAt.mpr fun z ↦ ?_
  induction z using AlexandroffDuplicate.induction with
  | outer y =>
    rw [ContinuousAt, (isOpen_singleton_iff_nhds_eq_pure _).mp
      (AlexandroffDuplicate.isOpen_singleton_outer y)]
    exact tendsto_pure_left.mpr fun s hs ↦ mem_of_mem_nhds hs
  | inner y =>
    refine tendsto_nhds.mpr fun O hO hy ↦ ?_
    rw [collapse_inner] at hy
    obtain ⟨S, F, hS, hyS, hF, hs⟩ := hO _ hy
    let G : Set (Big X) := ⋃ q ∈ F, {.outer (q.1, ⟨q.2⟩)}
    have hG : IsClosed G := hF.isClosed_biUnion fun q _ ↦
      (AlexandroffDuplicate.isClopen_singleton_outer _).1
    refine mem_of_superset ((((hS.preimage continuous_fst).preimage
      AlexandroffDuplicate.continuous_fst).sdiff hG).mem_nhds ⟨hyS, ?_⟩) ?_
    · intro h
      obtain ⟨q, _, h⟩ := mem_iUnion₂.mp h
      exact AlexandroffDuplicate.inner_ne_outer _ _ h
    · rintro w ⟨h1, h2⟩
      induction w using AlexandroffDuplicate.induction with
      | inner w =>
        exact mem_preimage.mpr (by rw [collapse_inner]; exact hs (base_mem.mpr h1))
      | outer w =>
        refine mem_preimage.mpr ?_
        rw [collapse_outer]
        exact hs (leaf_mem.mpr ⟨h1, fun h ↦ h2 (mem_iUnion₂.mpr ⟨_, h, rfl⟩)⟩)

private theorem section_specializes (y : IndiscreteCountableProd X) : y ⤳ (y.1, ⟨0⟩) :=
  (specializes_refl y.1).prod (Inseparable.all _ _).specializes

private theorem wins_product : Wins k r m (IndiscreteCountableProd X) ↔ Wins k r m X :=
  wins_iff_of_section (i := fun x ↦ (x, ⟨0⟩)) (p := Prod.fst) (by fun_prop) continuous_fst
    (fun _ ↦ rfl) section_specializes

/-- The Menger and Rothberger properties agree for a space and its private sequence extension. -/
theorem wins_point_iff :
    Wins .point r .sequence (FiniteLeafExtension X) ↔ Wins .point r .sequence X :=
  ⟨fun h ↦ h.of_retract embedding.continuous continuous_proj proj_base, fun h ↦
    (AlexandroffDuplicate.wins_point_lift (wins_product.mpr h)).of_retract continuous_lift
      continuous_collapse collapse_lift⟩

/-- The ω-Menger and ω-Rothberger properties agree for a space and its private sequence
extension. -/
theorem wins_omega_iff :
    Wins .omega r .sequence (FiniteLeafExtension X) ↔ Wins .omega r .sequence X :=
  ⟨fun h ↦ h.of_retract embedding.continuous continuous_proj proj_base, fun h ↦
    (AlexandroffDuplicate.wins_omega_lift (wins_product.mpr h)).of_retract continuous_lift
      continuous_collapse collapse_lift⟩

/-- The compact-cover games agree for a space and its private sequence extension. -/
theorem wins_compact_iff : Wins .compact r m (FiniteLeafExtension X) ↔ Wins .compact r m X :=
  ⟨fun h ↦ h.of_retract embedding.continuous continuous_proj proj_base, fun h ↦
    (AlexandroffDuplicate.wins_compact_iff.mpr (wins_product.mpr h)).of_retract continuous_lift
      continuous_collapse collapse_lift⟩

/-- A space is k-Lindelöf if and only if its private sequence extension is. -/
theorem kLindelof_iff :
    CountableSubcover .compact (FiniteLeafExtension X) ↔ CountableSubcover .compact X :=
  ⟨fun h ↦ h.of_retract embedding.continuous continuous_proj proj_base, fun h ↦
    (AlexandroffDuplicate.kLindelof_iff.mpr ((countableSubcover_iff_of_section
      (i := fun x ↦ (x, ⟨0⟩)) (p := Prod.fst) (by fun_prop) continuous_fst (fun _ ↦ rfl)
      section_specializes).mpr h)).of_retract continuous_lift continuous_collapse collapse_lift⟩

/-- A space has groupable ω-subcovers if and only if its private sequence extension does. -/
theorem omegaChooseGroupable_iff :
    OmegaChooseGroupable (FiniteLeafExtension X) ↔ OmegaChooseGroupable X :=
  ⟨fun h ↦ h.image continuous_proj fun x ↦ ⟨base x, rfl⟩, fun h ↦
    (AlexandroffDuplicate.omegaChooseGroupable_lift (h.of_section (Y := IndiscreteCountableProd X)
      (i := fun x ↦ (x, ⟨0⟩)) (p := Prod.fst) (by fun_prop) section_specializes)).image
      continuous_collapse collapse_lift.surjective⟩

/-- A space is Lindelöf if and only if its private sequence extension is. -/
theorem lindelofSpace_iff : LindelofSpace (FiniteLeafExtension X) ↔ LindelofSpace X := by
  refine ⟨fun h ↦ ?_, fun h ↦ ?_⟩
  · have := (isLindelof_univ (X := FiniteLeafExtension X)).image continuous_proj
    rw [image_univ, proj_base.surjective.range_eq] at this
    exact ⟨this⟩
  have : LindelofSpace (Big X) := AlexandroffDuplicate.lindelofSpace_iff.mpr
    (IndiscreteProd.lindelofSpace_iff.mpr h)
  have := (isLindelof_univ (X := Big X)).image continuous_collapse
  rw [image_univ, collapse_lift.surjective.range_eq] at this
  exact ⟨this⟩

/-- A space is σ-compact if and only if its private sequence extension is. -/
theorem sigmaCompactSpace_iff :
    SigmaCompactSpace (FiniteLeafExtension X) ↔ SigmaCompactSpace X := by
  refine ⟨fun _ ↦ embedding.sigmaCompactSpace, fun _ ↦ ⟨fun n ↦ proj ⁻¹' compactCovering X n,
    fun n ↦ isCompact_preimage_of_finite (i := base) finite_exception
      (isCompact_compactCovering X n) fun _ hx ↦ hx, ?_⟩⟩
  rw [← preimage_iUnion, iUnion_compactCovering, preimage_univ]

/-- A space is core-compact if and only if its private sequence extension is. -/
theorem coreCompactSpace_iff :
    CoreCompactSpace (FiniteLeafExtension X) ↔ CoreCompactSpace X := by
  refine ⟨fun _ ↦ coreCompactSpace_of_retract base proj embedding.continuous continuous_proj
    proj_base, fun _ ↦ ?_⟩
  have : CoreCompactSpace IndiscreteNat := coreCompactSpace_of_locallyCompactSpace
  have : CoreCompactSpace (Big X) := AlexandroffDuplicate.coreCompactSpace_iff.mpr inferInstance
  exact coreCompactSpace_of_retract lift collapse continuous_lift continuous_collapse collapse_lift

/-- A space is well-filtered if and only if its private sequence extension is. -/
theorem wellFilteredSpace_iff :
    WellFilteredSpace (FiniteLeafExtension X) ↔ WellFilteredSpace X := by
  refine ⟨fun _ ↦ wellFilteredSpace_of_retract base proj embedding.continuous continuous_proj
    proj_base, fun _ ↦ ?_⟩
  have : QuasiSober IndiscreteNat := ⟨fun {S} hS hSc ↦ by
    obtain ⟨x, hx⟩ := hS.nonempty
    refine ⟨x, (closure_minimal (singleton_subset_iff.mpr hx) hSc).antisymm fun y _ ↦ ?_⟩
    exact (Inseparable.all x y).specializes.mem_closure⟩
  have : WellFilteredSpace IndiscreteNat := TopologyByExample.SatF.wellFilteredSpace_of_quasiSober
  have : WellFilteredSpace (Big X) := AlexandroffDuplicate.wellFilteredSpace_iff.mpr
    wellFilteredSpace_prod
  exact wellFilteredSpace_of_retract lift collapse continuous_lift continuous_collapse
    collapse_lift

/-- A space is strongly Choquet if and only if its private sequence extension is. -/
theorem stronglyChoquetSpace_iff :
    StronglyChoquetSpace (FiniteLeafExtension X) ↔ StronglyChoquetSpace X := by
  refine ⟨fun _ ↦ .of_retract embedding.continuous continuous_proj proj_base,
    fun h ↦ h.of_isolated embedding.continuous continuous_proj proj_base fun y hy ↦ ?_⟩
  cases y with
  | base x => exact (hy rfl).elim
  | leaf q => exact (clopen_leaf q).isOpen

private theorem clopen (y : FiniteLeafExtension X) (hy : y ≠ base (proj y)) :
    IsClopen ({y} : Set (FiniteLeafExtension X)) := by
  cases y with
  | base x => exact (hy rfl).elim
  | leaf q => exact clopen_leaf q

/-- If the private sequence extension is compactly coherent, then so is the space. -/
theorem compactlyCoherentSpace_reflect [CompactlyCoherentSpace (FiniteLeafExtension X)] :
    CompactlyCoherentSpace X :=
  compactlyCoherentSpace_of_retract embedding.continuous continuous_proj proj_base

/-- The private sequence extension of a compactly coherent `T₁` space is compactly coherent. -/
theorem compactlyCoherentSpace_lift [T1Space X] [CompactlyCoherentSpace X] :
    CompactlyCoherentSpace (FiniteLeafExtension X) :=
  compactlyCoherentSpace_of_isolated embedding.continuous continuous_proj proj_base clopen
    finite_exception

/-- If the private sequence extension is compactly generated, then so is the space. -/
theorem compactlyGeneratedSpace_reflect [CompactlyGeneratedSpace (FiniteLeafExtension X)] :
    CompactlyGeneratedSpace X :=
  compactlyGeneratedSpace_of_retract embedding.continuous continuous_proj proj_base

/-- The private sequence extension of a compactly generated `T₁` space is compactly generated. -/
theorem compactlyGeneratedSpace_lift [T1Space X] [CompactlyGeneratedSpace X] :
    CompactlyGeneratedSpace (FiniteLeafExtension X) :=
  compactlyGeneratedSpace_of_isolated embedding.continuous continuous_proj proj_base clopen
    finite_exception

/-- If all retracts of the private sequence extension are closed, then so are all retracts of the
space. -/
theorem closedRetracts_reflect (h : ClosedRetracts (FiniteLeafExtension X)) : ClosedRetracts X :=
  h.of_retract embedding.continuous continuous_proj proj_base

/-- If the private sequence extension is a KC space, then so is the space. -/
theorem kcSpace_reflect [KCSpace (FiniteLeafExtension X)] : KCSpace X where
  isClosed_of_isCompact K hK := by
    have := (KCSpace.isClosed_of_isCompact _ (hK.image embedding.continuous)).preimage
      embedding.continuous
    rwa [preimage_image_eq _ embedding.injective] at this

/-- If the private sequence extension is Hausdorff, then so is the space. -/
theorem t2Space_reflect [T2Space (FiniteLeafExtension X)] : T2Space X :=
  embedding.isEmbedding.t2Space

/-- If the private sequence extension is `T₁`, then so is the space. -/
theorem t1Space_reflect [T1Space (FiniteLeafExtension X)] : T1Space X :=
  embedding.isEmbedding.t1Space

/-- If the private sequence extension is coherent, then so is the space. -/
theorem coherentSpace_reflect [CoherentSpace (FiniteLeafExtension X)] : CoherentSpace X where
  isCompact_inter K L hK hsK hL hsL := by
    have hs {A : Set X} (hA : IsSaturated A) : IsSaturated (proj ⁻¹' A) :=
      isSaturated_iff_forall_specLE.mpr fun y hy z hz ↦
        isSaturated_iff_forall_specLE.mp hA _ hy _ (specLE_iff_forall_isOpen.mpr fun V hV ↦
          specLE_iff_forall_isOpen.mp hz _ (hV.preimage continuous_proj))
    have hc {A : Set X} (hA : IsCompact A) : IsCompact (proj ⁻¹' A) :=
      isCompact_preimage_of_finite (i := base) finite_exception hA fun _ hx ↦ hx
    have := (CoherentSpace.isCompact_inter _ _ (hc hK) (hs hsK) (hc hL) (hs hsL)).image
      continuous_proj
    rwa [← preimage_inter, image_preimage_eq _ proj_base.surjective] at this

/-- The private sequence extension is a Baire space. -/
theorem baireSpace : BaireSpace (FiniteLeafExtension X) := by
  refine ⟨fun f ho hd ↦ ?_⟩
  have hl (q : X × ℕ) : leaf q ∈ ⋂ n, f n := mem_iInter.mpr fun n ↦ by
    obtain ⟨_, rfl, h⟩ := (hd n).inter_open_nonempty _ (clopen_leaf q).isOpen ⟨_, rfl⟩
    exact h
  refine dense_iff_inter_open.mpr fun U hU ⟨y, hy⟩ ↦ ?_
  cases y with
  | leaf q => exact ⟨_, hy, hl q⟩
  | base x =>
    obtain ⟨S, F, -, hxS, hF, hs⟩ := hU x hy
    obtain ⟨n, hn⟩ := (hF.preimage (f := fun n : ℕ ↦ (x, n))
      fun _ _ _ _ h ↦ congrArg Prod.snd h).infinite_compl.nonempty
    exact ⟨_, hs (leaf_mem.mpr ⟨hxS, hn⟩), hl (x, n)⟩

end FiniteLeafExtension

namespace AlexandroffDuplicate

private theorem finite_exception (V : Set (AlexandroffDuplicate X)) (hV : IsOpen V) (x : X)
    (hx : inner x ∈ V) : ∃ W : Set X, IsOpen W ∧ x ∈ W ∧ (fst ⁻¹' W \ V).Finite := by
  obtain ⟨S, hS, hxS, F, hF, hs⟩ := exists_cylinder_subset hV hx
  refine ⟨S, hS, hxS, (hF.image outer).subset fun y ⟨h1, h2⟩ ↦ ?_⟩
  by_contra h
  exact h2 (hs ⟨h1, h⟩)

private theorem clopen (y : AlexandroffDuplicate X) (hy : y ≠ inner (fst y)) :
    IsClopen ({y} : Set (AlexandroffDuplicate X)) := by
  induction y using AlexandroffDuplicate.induction with
  | inner x => exact (hy rfl).elim
  | outer x => exact isClopen_singleton_outer x

/-- If the duplicate is compactly coherent, then so is the space. -/
theorem compactlyCoherentSpace_reflect [CompactlyCoherentSpace (AlexandroffDuplicate X)] :
    CompactlyCoherentSpace X :=
  compactlyCoherentSpace_of_retract continuous_inner continuous_fst fst_inner

/-- The duplicate of a compactly coherent `T₁` space is compactly coherent. -/
theorem compactlyCoherentSpace_lift [T1Space X] [CompactlyCoherentSpace X] :
    CompactlyCoherentSpace (AlexandroffDuplicate X) :=
  compactlyCoherentSpace_of_isolated continuous_inner continuous_fst fst_inner clopen
    finite_exception

/-- If the duplicate is compactly generated, then so is the space. -/
theorem compactlyGeneratedSpace_reflect [CompactlyGeneratedSpace (AlexandroffDuplicate X)] :
    CompactlyGeneratedSpace X :=
  compactlyGeneratedSpace_of_retract continuous_inner continuous_fst fst_inner

/-- The duplicate of a compactly generated `T₁` space is compactly generated. -/
theorem compactlyGeneratedSpace_lift [T1Space X] [CompactlyGeneratedSpace X] :
    CompactlyGeneratedSpace (AlexandroffDuplicate X) :=
  compactlyGeneratedSpace_of_isolated continuous_inner continuous_fst fst_inner clopen
    finite_exception

/-- If all retracts of the duplicate are closed, then so are all retracts of the space. -/
theorem closedRetracts_reflect (h : ClosedRetracts (AlexandroffDuplicate X)) : ClosedRetracts X :=
  h.of_retract continuous_inner continuous_fst fst_inner

/-- The duplicate has the same point-cover games with finite selections as the space. -/
theorem wins_fin_iff : Wins .point .fin m (AlexandroffDuplicate X) ↔ Wins .point .fin m X :=
  ⟨fun h ↦ h.of_retract continuous_inner continuous_fst fst_inner,
    fun h ↦ h.lift_finite (i := inner) (p := fst) finite_exception⟩

end AlexandroffDuplicate

namespace ClosedExtension

private theorem image_target (hk : k ≠ .point) {s : Set X} (hs : k.target s) :
    k.target (insert point (some '' s) : Set (ClosedExtension X)) := by
  cases k with
  | point => exact (hk rfl).elim
  | omega => exact (Set.Finite.image some hs).insert point
  | compact => exact (IsCompact.image hs continuous_some).insert point

private theorem preimage_target (hk : k ≠ .point) {s : Set (ClosedExtension X)} (hs : k.target s) :
    k.target (some ⁻¹' s : Set X) := by
  cases k with
  | point => exact (hk rfl).elim
  | omega => exact Set.Finite.preimage some_injective.injOn hs
  | compact => exact isClosedEmbedding_some.isCompact_preimage hs

private theorem reflect_sim (hk : k ≠ .point) (U : Set (Set X)) (hU : Legal k U) :
    ∃ V : Set (Set (ClosedExtension X)), Legal k V ∧ ∃ ρ : Set (ClosedExtension X) → Set X,
      MapsTo ρ V U ∧ ∀ s, k.target s → ∀ v ∈ V, insert point (some '' s) ⊆ v → s ⊆ ρ v := by
  refine ⟨(fun u ↦ insert point (some '' u)) '' U, ⟨hU.1.image _, ?_, fun _ ⟨u, hu, he⟩ ↦
    hU.2.2.1 hk ?_, fun t ht ↦ ?_⟩, preimage some, ?_, fun s _ v _ h ↦
    image_subset_iff.mp ((subset_insert _ _).trans h)⟩
  · rintro _ ⟨u, hu, rfl⟩
    exact isOpen_insert_point_image (hU.2.1 u hu)
  · have := congrArg (preimage some) he
    simp only [preimage_some_insert_point, preimage_some_image_some, preimage_univ] at this
    exact this ▸ hu
  · obtain ⟨u, hu, hs⟩ := hU.2.2.2 _ (preimage_target hk ht)
    refine ⟨_, mem_image_of_mem _ hu, fun y hy ↦ ?_⟩
    cases y with
    | point => exact mem_insert _ _
    | coe x => exact mem_insert_of_mem _ (mem_image_of_mem _ (hs hy))
  · rintro _ ⟨u, hu, rfl⟩
    simpa only [preimage_some_insert_point, preimage_some_image_some] using hu

private theorem lift_sim (hk : k ≠ .point) (U : Set (Set (ClosedExtension X))) (hU : Legal k U) :
    ∃ V : Set (Set X), Legal k V ∧ ∃ ρ : Set X → Set (ClosedExtension X),
      MapsTo ρ V U ∧ ∀ s, k.target s → ∀ v ∈ V, some ⁻¹' s ⊆ v → s ⊆ ρ v := by
  let A := {u ∈ U | point ∈ u}
  have hex (t : Set X) (ht : k.target t) : ∃ v ∈ preimage some '' A, t ⊆ v := by
    obtain ⟨u, hu, hs⟩ := hU.2.2.2 _ (image_target hk ht)
    exact ⟨_, ⟨u, ⟨hu, hs (mem_insert _ _)⟩, rfl⟩,
      image_subset_iff.mp ((subset_insert _ _).trans hs)⟩
  have hρ (v : Set X) (hv : v ∈ preimage some '' A) :
      Function.invFunOn (preimage some) A v ∈ A ∧
        some ⁻¹' Function.invFunOn (preimage some) A v = v :=
    ⟨Function.invFunOn_mem hv, Function.invFunOn_eq hv⟩
  refine ⟨preimage some '' A, ⟨?_, ?_, ?_, hex⟩, Function.invFunOn (preimage some) A,
    fun v hv ↦ (hρ v hv).1.1, fun s _ v hv hs y hy ↦ ?_⟩
  · have : k.target (∅ : Set X) := by
      cases k with
      | point => exact (hk rfl).elim
      | omega => exact finite_empty
      | compact => exact isCompact_empty
    obtain ⟨v, hv, -⟩ := hex ∅ this
    exact ⟨v, hv⟩
  · rintro _ ⟨u, hu, rfl⟩
    exact (hU.2.1 u hu.1).preimage continuous_some
  · rintro _ ⟨u, hu, he⟩
    refine hU.2.2.1 hk ?_
    have : u = univ := eq_univ_of_forall fun y ↦ by
      cases y with
      | point => exact hu.2
      | coe x => exact he.ge (mem_univ x)
    exact this ▸ hu.1
  · cases y with
    | point => exact (hρ v hv).1.2
    | coe x => exact (hρ v hv).2.ge (hs hy)

/-- A space and its closed extension have the same ω-cover games and compact-cover games. -/
theorem wins_iff (hk : k ≠ .point) : Wins k r m (ClosedExtension X) ↔ Wins k r m X :=
  ⟨fun h ↦ h.simulate _ (fun _ ↦ image_target hk) (reflect_sim hk),
    fun h ↦ h.simulate _ (fun _ ↦ preimage_target hk) (lift_sim hk)⟩

/-- Every closed extension is strongly Choquet: every nonempty open set contains the new point. -/
theorem stronglyChoquetSpace : StronglyChoquetSpace (ClosedExtension X) := by
  refine ⟨fun _ _ q ↦ q.2, fun _ _ _ hq ↦ ⟨hq, Subset.rfl⟩, fun q hq _ ↦ ⟨point, fun n ↦ ?_⟩⟩
  exact mem_of_mem_nhds (point_specializes (q n).1 (hq n))

/-- The closed extension of a compactly coherent space is compactly coherent. -/
theorem compactlyCoherentSpace [CompactlyCoherentSpace X] :
    CompactlyCoherentSpace (ClosedExtension X) := by
  refine .of_isOpen fun A hA ↦ ?_
  rcases A.eq_empty_or_nonempty with rfl | ⟨y, hy⟩
  · exact isOpen_empty
  have hp : point ∈ A := by
    obtain ⟨O, hO, he⟩ := isOpen_induced_iff.mp (hA {point, y} (toFinite _).isCompact)
    have hyO : y ∈ O := (Set.ext_iff.mp he ⟨y, by simp⟩).mpr hy
    exact (Set.ext_iff.mp he ⟨point, by simp⟩).mp (point_mem_of_isOpen hO ⟨y, hyO⟩)
  refine (isOpen_iff_of_point_mem hp).mpr (CompactlyCoherentSpace.isOpen_iff.mpr fun K hK ↦ ?_)
  exact (hA _ (hK.image continuous_some)).preimage
    (f := fun x : K ↦ (⟨some x, mem_image_of_mem some x.property⟩ : some '' K))
      ((continuous_some.comp continuous_subtypeVal).subtype_mk _)

end ClosedExtension

end TopologyByExample
