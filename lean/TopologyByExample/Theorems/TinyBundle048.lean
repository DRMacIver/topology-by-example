/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import Mathlib.Topology.AlexandrovDiscrete
public import Mathlib.Topology.Compactification.OnePoint.Basic
public import Mathlib.Topology.NoetherianSpace
public import Mathlib.Topology.Order.UpperLowerSetTopology
public import TopologyByExample.Operators.PointwiseFunctionSpace
public import TopologyByExample.Operators.Wedge
public import TopologyByExample.Theorems.Door
public import TopologyByExample.Theorems.FiniteT0
public import TopologyByExample.Theorems.GridProperties
public import TopologyByExample.Theorems.PolishSpacesProperties
public import TopologyByExample.Theorems.SparseTwin047

/-!
# `TopologyByExample.Theorems.TinyBundle048`

Antichain bundle of 3 small modules to reduce per-file Lean startup overhead.

This file was consolidated by Antigravity (Google's AI model) working under the
direction of David R. MacIver, who reviews it and is responsible for it.
-/

-- Source: TopologyByExample.Theorems.FinitePosetDimension
section _Consolidated_001

/-!
# Covering dimension in the upper set topology

The principal upper sets of the minimal elements form a canonical cover. For any open
cover, assigning each minimal element to one original member gives a shrinking with order
bounded by that of the canonical cover.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public section

namespace TopologyByExample.FinitePoset

open Set Topology

variable {α : Type*} [PartialOrder α] [Finite α]

/-- The set of minimal elements below a given point. -/
def minimalBelow (x : α) : Set α := {a | IsMin a ∧ a ≤ x}

private theorem exists_minimalBelow (x : α) : (minimalBelow x).Nonempty := by
  obtain ⟨a, hax, ha⟩ := exists_minimal_le_of_wellFoundedLT (fun _ : α ↦ True) x trivial
  exact ⟨a, fun _ hb ↦ ha.2 trivial hb, hax⟩

variable [TopologicalSpace α] [Topology.IsUpperSet α]

omit [Finite α] in
private theorem open_Ici (a : α) : IsOpen (Ici a) :=
  Topology.IsUpperSet.isOpen_iff_isUpperSet.mpr (IsUpperSet.Ici a)

/-- The covering dimension bound is the pointwise multiplicity bound of the principal
open sets of the minimal elements. -/
theorem coveringDimLe_iff (n : ℕ) :
    CoveringDimLe α n ↔ ∀ x : α, (minimalBelow x).ncard ≤ n + 1 := by
  classical
  let M := {a : α // IsMin a}
  constructor
  · intro h x
    let : Fintype M := Fintype.ofFinite M
    let e : M ≃ Fin (Fintype.card M) := Fintype.equivFin M
    let U (i : Fin (Fintype.card M)) : Set α := Ici (e.symm i).val
    have hUc : (⋃ i, U i) = univ := by
      apply eq_univ_of_forall
      intro y
      obtain ⟨a, ha, hay⟩ := exists_minimalBelow y
      exact mem_iUnion.mpr ⟨e ⟨a, ha⟩, by simpa [U] using hay⟩
    obtain ⟨V, hVo, hVU, hVc, hVn⟩ := h _ U (fun i ↦ open_Ici (e.symm i).val) hUc
    have min_mem_V (a : M) : a.val ∈ V (e a) := by
      obtain ⟨i, hi⟩ : ∃ i, a.val ∈ V i := mem_iUnion.mp (by simp [hVc])
      have hle : (e.symm i).val ≤ a.val := hVU i hi
      have heq : e.symm i = a := Subtype.ext (hle.antisymm (a.property hle))
      have hei : i = e a := by rw [← heq, e.apply_symm_apply]
      rwa [← hei]
    let f (a : minimalBelow x) : {i | x ∈ V i} :=
      ⟨e ⟨a.val, a.property.1⟩,
        Topology.IsUpperSet.isOpen_iff_isUpperSet.mp (hVo _) a.property.2 (min_mem_V _)⟩
    have hf : Function.Injective f := by
      intro a b hab
      have hab' : (⟨a.val, a.property.1⟩ : M) = ⟨b.val, b.property.1⟩ :=
        e.injective (congrArg Subtype.val hab)
      exact Subtype.ext (congrArg (fun c : M ↦ c.val) hab')
    exact (Nat.card_le_card_of_injective f hf).trans (hVn x)
  · intro h m U hUo hUc
    have hchoose (a : M) : ∃ i, a.val ∈ U i := mem_iUnion.mp (by simp [hUc])
    choose idx hidx using hchoose
    let V (i : Fin m) : Set α := {x | ∃ a : M, idx a = i ∧ a.val ≤ x}
    refine ⟨V, ?_, ?_, ?_, ?_⟩
    · intro i
      exact Topology.IsUpperSet.isOpen_iff_isUpperSet.mpr fun _ _ hxy ⟨a, ha, hax⟩ ↦
        ⟨a, ha, hax.trans hxy⟩
    · rintro i x ⟨a, rfl, hax⟩
      exact Topology.IsUpperSet.isOpen_iff_isUpperSet.mp (hUo _) hax (hidx a)
    · apply eq_univ_of_forall
      intro x
      obtain ⟨a, ha, hax⟩ := exists_minimalBelow x
      exact mem_iUnion.mpr ⟨idx ⟨a, ha⟩, ⟨⟨a, ha⟩, rfl, hax⟩⟩
    · intro x
      let f (a : minimalBelow x) := idx ⟨a.val, a.property.1⟩
      have hsub : {i | x ∈ V i} ⊆ Set.range f := by
        rintro i ⟨a, hai, hax⟩
        exact ⟨⟨a.val, a.property, hax⟩, hai⟩
      exact (ncard_le_ncard hsub).trans
        ((by simpa only [image_univ, ncard_univ, Nat.card_coe_set_eq] using
          ncard_image_le (f := f) (s := univ) : (Set.range f).ncard ≤ (minimalBelow x).ncard).trans
          (h x))

/-- Covering dimension at most one means that at most two minimal elements lie below
any point. -/
theorem dimAtMostOneSpace_iff :
    DimAtMostOneSpace α ↔ ∀ x : α, (minimalBelow x).ncard ≤ 2 :=
  ⟨fun h ↦ (coveringDimLe_iff 1).mp h.out, fun h ↦ ⟨(coveringDimLe_iff 1).mpr h⟩⟩

/-- Normality is precisely the dimension-zero covering condition in a finite upper set topology. -/
theorem normalSpace_iff_coveringDimLe_zero : NormalSpace α ↔ CoveringDimLe α 0 := by
  rw [FiniteT0.normalSpace_iff_unique_minimum_below, coveringDimLe_iff]
  simp only [zero_add, ncard_le_one_iff_subsingleton]
  constructor
  · exact fun h x a ha b hb ↦ h x a b ha.1 hb.1 ha.2 hb.2
  · exact fun h x a b ha hb hax hbx ↦ h x ⟨ha, hax⟩ ⟨hb, hbx⟩

end TopologyByExample.FinitePoset
end

end _Consolidated_001

-- Source: TopologyByExample.Theorems.NoetherianSemiregular
section _Consolidated_002

/-!
# Noetherian semiregular spaces have finitely many open sets

In a Noetherian space the closure of an open set `U` is the union of the irreducible components
that meet `U`: a nonempty open subset of an irreducible set is dense in it. A Noetherian space
has finitely many irreducible components, so the closures of open sets, and hence the regular
open sets, form a finite family. If moreover the regular open sets form a base, every open set
is a union of members of that finite family, so the topology itself is finite.

## Main results

* `TopologicalSpace.NoetherianSpace.finite_setOf_closure_of_isOpen`: in a Noetherian space only
  finitely many sets are closures of open sets.
* `TopologicalSpace.NoetherianSpace.finite_setOf_isRegularOpen`: a Noetherian space has only
  finitely many regular open sets.
* `TopologicalSpace.NoetherianSpace.finite_setOf_isOpen_of_semiregularSpace`: a Noetherian
  semiregular space has only finitely many open sets.
* `TopologicalSpace.NoetherianSpace.finite_opens_of_semiregularSpace`: the same, phrased with
  `TopologicalSpace.Opens`.
* `TopologyByExample.FiniteOpens.alexandrovDiscrete` and `TopologyByExample.FiniteOpens.baireSpace`:
  a space with finitely many open sets is Alexandrov-discrete and Baire.
* `TopologicalSpace.NoetherianSpace.alexandrovDiscrete_of_semiregularSpace`,
  `TopologicalSpace.NoetherianSpace.secondCountableTopology_of_semiregularSpace`,
  `TopologicalSpace.NoetherianSpace.firstCountableTopology_of_semiregularSpace` and
  `TopologicalSpace.NoetherianSpace.baireSpace_of_semiregularSpace`: the resulting properties of
  a Noetherian semiregular space. They are theorems rather than instances, so that they do not
  enter every search for these classes.

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public section

open Set TopologicalSpace

variable {X : Type*} [TopologicalSpace X]

namespace TopologyByExample.FiniteOpens

/-- If `Opens X` is finite, only finitely many subsets of `X` are open. -/
theorem finite_setOf_isOpen (h : Finite (Opens X)) : {U : Set X | IsOpen U}.Finite :=
  (finite_range fun U : Opens X ↦ (U : Set X)).subset fun U hU ↦ ⟨⟨U, hU⟩, rfl⟩

/-- A space with finitely many open sets is Alexandrov-discrete. -/
theorem alexandrovDiscrete (h : Finite (Opens X)) : AlexandrovDiscrete X where
  isOpen_sInter _ hS := ((finite_setOf_isOpen h).subset hS).isOpen_sInter hS

/-- A space with finitely many open sets is a Baire space: a countable family of dense open sets
has only finitely many distinct members, and a finite intersection of dense open sets is
dense. -/
theorem baireSpace (h : Finite (Opens X)) : BaireSpace X := by
  refine ⟨fun f hfo hfd ↦ ?_⟩
  have hfin : (range f).Finite := (finite_setOf_isOpen h).subset (range_subset_iff.2 hfo)
  rw [← sInter_range]
  have key : ∀ S : Set (Set X), S.Finite → S ⊆ range f → Dense (⋂₀ S) := by
    intro S hS
    refine hS.induction_on_subset _ (fun _ ↦ by simp) ?_
    intro a s has _ _ ih hsub
    rw [sInter_insert]
    obtain ⟨n, rfl⟩ := hsub (mem_insert _ _)
    exact (hfd n).inter_of_isOpen_left (ih ((subset_insert _ _).trans hsub)) (hfo n)
  exact key _ hfin subset_rfl

end TopologyByExample.FiniteOpens

namespace TopologicalSpace.NoetherianSpace

open TopologyByExample

variable [NoetherianSpace X]

/-- In a Noetherian space the closure of an open set `U` is the union of the irreducible
components that meet `U`. -/
theorem closure_eq_biUnion_irreducibleComponents_of_isOpen {U : Set X} (hU : IsOpen U) :
    closure U = ⋃ Z ∈ {Z ∈ irreducibleComponents X | (Z ∩ U).Nonempty}, Z := by
  refine subset_antisymm (closure_minimal ?_ ?_) (iUnion₂_subset fun Z hZ ↦ ?_)
  · intro x hx
    obtain ⟨Z, hZ, hxZ⟩ := mem_sUnion.1 (sUnion_irreducibleComponents (X := X) ▸ mem_univ x)
    exact mem_biUnion ⟨hZ, x, hxZ, hx⟩ hxZ
  · refine (NoetherianSpace.finite_irreducibleComponents.subset (sep_subset _ _)).isClosed_biUnion
      fun Z hZ ↦ isClosed_of_mem_irreducibleComponents Z hZ.1
  · exact (subset_closure_inter_of_isPreirreducible_of_isOpen hZ.1.1.2 hU hZ.2).trans
      (closure_mono inter_subset_right)

/-- In a Noetherian space only finitely many sets are closures of open sets. -/
theorem finite_setOf_closure_of_isOpen :
    {t : Set X | ∃ U, IsOpen U ∧ closure U = t}.Finite := by
  have : Finite (irreducibleComponents X) := NoetherianSpace.finite_irreducibleComponents.to_subtype
  refine (finite_range fun S : Set (irreducibleComponents X) ↦ ⋃ Z ∈ S, (Z : Set X)).subset ?_
  rintro _ ⟨U, hU, rfl⟩
  refine ⟨{Z | ((Z : Set X) ∩ U).Nonempty}, ?_⟩
  rw [closure_eq_biUnion_irreducibleComponents_of_isOpen hU]
  ext x
  simp only [mem_iUnion, mem_ofPred_eq, exists_prop, Subtype.exists]
  exact ⟨fun ⟨i, h1, h2, h3⟩ ↦ ⟨i, ⟨h1, h2⟩, h3⟩, fun ⟨i, ⟨h1, h2⟩, h3⟩ ↦ ⟨i, h1, h2, h3⟩⟩

/-- A Noetherian space has only finitely many regular open sets. -/
theorem finite_setOf_isRegularOpen : {s : Set X | IsRegularOpen s}.Finite := by
  refine (finite_setOf_closure_of_isOpen.image interior).subset ?_
  intro s hs
  exact ⟨closure s, ⟨s, hs.isOpen, rfl⟩, hs⟩

/-- A Noetherian semiregular space has only finitely many open sets: each is a union of regular
open sets, of which there are finitely many. -/
theorem finite_setOf_isOpen_of_semiregularSpace [SemiregularSpace X] :
    {U : Set X | IsOpen U}.Finite := by
  have hB := (semiregularSpace_iff_isRegularOpen (X := X)).1 inferInstance
  refine (finite_setOf_isRegularOpen.powerset.image sUnion).subset ?_
  intro U hU
  exact ⟨{s ∈ {s : Set X | IsRegularOpen s} | s ⊆ U}, fun _ h ↦ h.1,
    (hB.open_eq_sUnion' hU).symm⟩

/-- A Noetherian semiregular space has only finitely many open sets. -/
theorem finite_opens_of_semiregularSpace [SemiregularSpace X] : Finite (Opens X) :=
  have : Finite {U : Set X | IsOpen U} := finite_setOf_isOpen_of_semiregularSpace.to_subtype
  .of_injective (fun U : Opens X ↦ (⟨U, U.isOpen⟩ : {U : Set X | IsOpen U}))
    fun _ _ h ↦ SetLike.coe_injective (congrArg Subtype.val h)

variable [SemiregularSpace X]

/-- A Noetherian semiregular space is Alexandrov-discrete. -/
theorem alexandrovDiscrete_of_semiregularSpace : AlexandrovDiscrete X :=
  FiniteOpens.alexandrovDiscrete finite_opens_of_semiregularSpace

/-- A Noetherian semiregular space is second countable. -/
theorem secondCountableTopology_of_semiregularSpace : SecondCountableTopology X :=
  FiniteOpens.secondCountable finite_opens_of_semiregularSpace

/-- A Noetherian semiregular space is first countable. -/
theorem firstCountableTopology_of_semiregularSpace : FirstCountableTopology X :=
  have := secondCountableTopology_of_semiregularSpace (X := X)
  inferInstance

/-- A Noetherian semiregular space is a Baire space. -/
theorem baireSpace_of_semiregularSpace : BaireSpace X :=
  FiniteOpens.baireSpace finite_opens_of_semiregularSpace

end TopologicalSpace.NoetherianSpace
end

end _Consolidated_002

-- Source: TopologyByExample.Theorems.CoreCompactTransfers
section _Consolidated_003

/-!
# Core-compactness of retracts, wedges and one-point compactifications

The finite subcover condition passes to continuous images of pairs of sets.
This controls the two branches of the wedge independently, even at the glued point.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

public section

open Set Topology

namespace TopologyByExample

variable {X Y : Type*} [TopologicalSpace X] [TopologicalSpace Y]

/-- The open-cover condition passes to images, which need not themselves be open. -/
theorem WayBelowOpen.image {V U : Set X} (h : WayBelowOpen V U) {f : X → Y}
    (hf : Continuous f) : WayBelowOpen (f '' V) (f '' U) := by
  refine ⟨image_mono h.1, fun 𝒰 ho hc ↦ ?_⟩
  have hc' : U ⊆ ⋃₀ (preimage f '' 𝒰) := by
    intro x hx
    obtain ⟨W, hw, hxw⟩ := hc (mem_image_of_mem f hx)
    exact ⟨_, ⟨W, hw, rfl⟩, hxw⟩
  have h' := h.2 _ (by rintro _ ⟨W, hw, rfl⟩; exact (ho W hw).preimage hf) hc'
  obtain ⟨ℱ, hs, hfin, hcov⟩ :=
    (exists_subset_image_finite_and (p := fun t ↦ V ⊆ ⋃₀ t)).mp h'
  refine ⟨ℱ, hs, hfin, ?_⟩
  rintro _ ⟨x, hx, rfl⟩
  obtain ⟨_, ⟨W, hw, rfl⟩, hwx⟩ := hcov hx
  exact ⟨W, hw, hwx⟩

/-- A retract of a core-compact space is core-compact. -/
theorem coreCompactSpace_of_retract (s : X → Y) (r : Y → X) (hs : Continuous s)
    (hr : Continuous r) (h : Function.LeftInverse r s) [CoreCompactSpace Y] :
    CoreCompactSpace X where
  exists_wayBelowOpen U ho x hx := by
    obtain ⟨V, hv, hxv, hway⟩ := CoreCompactSpace.exists_wayBelowOpen _ (ho.preimage hr) (s x)
      (show r (s x) ∈ U by rwa [h x])
    have hsub : s ⁻¹' V ⊆ r '' V := fun z hz ↦ ⟨s z, hz, h z⟩
    exact ⟨_, hv.preimage hs, hxv, WayBelowOpen.mono hsub (hway.image hr)
      (image_preimage_subset r U)⟩

/-- Open subspaces of core-compact spaces are core-compact. -/
theorem coreCompactSpace_of_isOpenEmbedding {f : X → Y} (hf : IsOpenEmbedding f)
    [CoreCompactSpace Y] : CoreCompactSpace X where
  exists_wayBelowOpen U ho x hx := by
    obtain ⟨V, hv, hxv, hway⟩ := CoreCompactSpace.exists_wayBelowOpen _ (hf.isOpenMap U ho)
      (f x) (mem_image_of_mem f hx)
    refine ⟨_, hv.preimage hf.continuous, hxv, ?_, fun 𝒰 hopen hc ↦ ?_⟩
    · exact (preimage_mono hway.1).trans (hf.injective.preimage_image U).le
    have hc' : f '' U ⊆ ⋃₀ (image f '' 𝒰) := by
      rintro _ ⟨y, hy, rfl⟩
      obtain ⟨W, hw, hyw⟩ := hc hy
      exact ⟨_, ⟨W, hw, rfl⟩, mem_image_of_mem f hyw⟩
    have h' := hway.2 _ (by rintro _ ⟨W, hw, rfl⟩; exact hf.isOpenMap W (hopen W hw)) hc'
    obtain ⟨ℱ, hs, hfin, hcov⟩ :=
      (exists_subset_image_finite_and (p := fun t ↦ V ⊆ ⋃₀ t)).mp h'
    refine ⟨ℱ, hs, hfin, fun z hz ↦ ?_⟩
    obtain ⟨_, ⟨W, hw, rfl⟩, hwz⟩ := hcov hz
    exact ⟨W, hw, hf.injective.mem_set_image.mp hwz⟩

/-- The codomain is a retract via evaluation and constant maps. -/
theorem PointwiseFunctionSpace.reflectCoreCompactSpace [Nonempty X]
    (h : CoreCompactSpace (PointwiseFunctionSpace X Y)) : CoreCompactSpace Y :=
  coreCompactSpace_of_retract (fun y ↦ ⟨ContinuousMap.const X y⟩)
    (fun f : PointwiseFunctionSpace X Y ↦ f.toFun (Classical.arbitrary X))
    (continuous_induced_rng.mpr (continuous_pi fun _ ↦ continuous_id))
    ((continuous_apply _).comp PointwiseFunctionSpace.isEmbedding_toFun.continuous)
    (fun _ ↦ rfl)

namespace WedgeAt

/-- A wedge at closed points is core-compact exactly when both summands are. -/
theorem coreCompactSpace_iff {a : X} {b : Y} (ha : IsClosed ({a} : Set X))
    (hb : IsClosed ({b} : Set Y)) :
    CoreCompactSpace (WedgeAt X Y a b) ↔ CoreCompactSpace X ∧ CoreCompactSpace Y := by
  constructor
  · intro h
    exact ⟨coreCompactSpace_of_retract _ _ continuous_inl continuous_retractLeft
      (retractLeft_inl (x₀ := a) (y₀ := b)),
      coreCompactSpace_of_retract _ _ continuous_inr continuous_retractRight
        (retractRight_inr (x₀ := a) (y₀ := b))⟩
  rintro ⟨hX, hY⟩
  constructor
  intro U ho p hp
  have hl := ho.preimage continuous_inl
  have hr := ho.preimage continuous_inr
  cases p with
  | left x =>
    obtain ⟨V, hv, hx, hw⟩ := hX.exists_wayBelowOpen _ (hl.inter ha.isOpen_compl) x.val
      ⟨by simpa [inl_of_ne x.property], x.property⟩
    exact ⟨_, isOpen_image_inl_of_notMem hv (fun h ↦ (hw.1 h).2 rfl),
      ⟨x.val, hx, inl_of_ne x.property⟩, WayBelowOpen.mono subset_rfl
        (hw.image continuous_inl) (image_subset_iff.mpr inter_subset_left)⟩
  | right y =>
    obtain ⟨W, hw, hy, hw'⟩ := hY.exists_wayBelowOpen _ (hr.inter hb.isOpen_compl) y.val
      ⟨by simpa [inr_of_ne y.property], y.property⟩
    exact ⟨_, isOpen_image_inr_of_notMem hw (fun h ↦ (hw'.1 h).2 rfl),
      ⟨y.val, hy, inr_of_ne y.property⟩, WayBelowOpen.mono subset_rfl
        (hw'.image continuous_inr) (image_subset_iff.mpr inter_subset_left)⟩
  | glue =>
    obtain ⟨V, hv, hav, hv'⟩ := hX.exists_wayBelowOpen _ hl a (by simpa)
    obtain ⟨W, hw, hbw, hw'⟩ := hY.exists_wayBelowOpen _ hr b (by simpa)
    have h₁ := WayBelowOpen.mono subset_rfl (hv'.image continuous_inl)
      (image_preimage_subset _ U)
    have h₂ := WayBelowOpen.mono subset_rfl (hw'.image continuous_inr)
      (image_preimage_subset _ U)
    refine ⟨_, isOpen_union_image hv hw hav hbw, Or.inl ⟨a, hav, inl_base⟩,
      union_subset h₁.1 h₂.1, fun 𝒰 hopen hc ↦ ?_⟩
    obtain ⟨A, ha, hfa, hca⟩ := h₁.2 𝒰 hopen hc
    obtain ⟨B, hb, hfb, hcb⟩ := h₂.2 𝒰 hopen hc
    exact ⟨A ∪ B, union_subset ha hb, hfa.union hfb, by
      rw [sUnion_union]
      exact union_subset_union hca hcb⟩

end WedgeAt

/-- Core-compactness of a closed-point wedge is equivalent to that of both summands. -/
theorem ClosedPointWedge.coreCompactSpace_iff [hX : HasClosedPoint X] [hY : HasClosedPoint Y] :
    CoreCompactSpace (ClosedPointWedge X Y) ↔ CoreCompactSpace X ∧ CoreCompactSpace Y :=
  (Homeomorph.coreCompactSpace_iff (ClosedPointWedge.equivWedgeAt (X := X) (Y := Y))).trans
    (WedgeAt.coreCompactSpace_iff (ClosedPointWedge.isClosed_canonicalBasepoint hX)
      (ClosedPointWedge.isClosed_canonicalBasepoint hY))

/-- The open inclusion in the one-point compactification reflects core-compactness. -/
theorem coreCompactSpace_of_onePoint (h : CoreCompactSpace (OnePoint X)) :
    CoreCompactSpace X :=
  coreCompactSpace_of_isOpenEmbedding OnePoint.isOpenEmbedding_coe

/-- A closed compact enlargement of the complement of a neighbourhood of infinity
gives a compact neighbourhood inside it. -/
theorem coreCompactSpace_onePoint_of_enlargement [CoreCompactSpace X]
    (h : ∀ K : Set X, IsClosed K → IsCompact K →
      ∃ L : Set X, IsClosed L ∧ IsCompact L ∧ K ⊆ interior L) :
    CoreCompactSpace (OnePoint X) where
  exists_wayBelowOpen U ho p hp := by
    induction p using OnePoint.rec with
    | coe x =>
      obtain ⟨V, hv, hx, hw⟩ := CoreCompactSpace.exists_wayBelowOpen _
        (ho.preimage OnePoint.continuous_coe) x hp
      exact ⟨_, OnePoint.isOpen_image_coe.mpr hv, mem_image_of_mem _ hx,
        WayBelowOpen.mono subset_rfl (hw.image OnePoint.continuous_coe)
          (image_preimage_subset _ U)⟩
    | infty =>
      obtain ⟨hk, hkc⟩ := (OnePoint.isOpen_iff_of_mem hp).mp ho
      obtain ⟨L, hl, hlc, hsub⟩ := h _ hk hkc
      let i : X → OnePoint X := (↑)
      have hK : IsCompact (i '' interior L)ᶜ :=
        (OnePoint.isOpen_image_coe.mpr isOpen_interior).isClosed_compl.isCompact
      have hku : (i '' interior L)ᶜ ⊆ U := by
        intro q hq
        induction q using OnePoint.rec with
        | infty => exact hp
        | coe y =>
          by_contra hy
          exact hq ⟨y, hsub hy, rfl⟩
      have hvk : (i '' L)ᶜ ⊆ (i '' interior L)ᶜ :=
        compl_subset_compl.mpr (image_mono interior_subset)
      refine ⟨_, OnePoint.isOpen_compl_image_coe.mpr ⟨hl, hlc⟩,
        OnePoint.infty_notMem_image_coe, hvk.trans hku, fun 𝒰 hopen hc ↦ ?_⟩
      obtain ⟨ℱ, hsub, hfin, hcov⟩ := hK.elim_finite_subcover_image hopen
        (by simpa only [sUnion_eq_biUnion] using hku.trans hc)
      exact ⟨ℱ, hsub, hfin, hvk.trans (by simpa only [sUnion_eq_biUnion] using hcov)⟩

/-- Core-compactness passes to the one-point compactification of a compact space. -/
theorem coreCompactSpace_onePoint_of_compact [CompactSpace X] [CoreCompactSpace X] :
    CoreCompactSpace (OnePoint X) :=
  coreCompactSpace_onePoint_of_enlargement fun _ _ _ ↦
    ⟨univ, isClosed_univ, isCompact_univ, by simp⟩

/-- Core-compactness passes to the one-point compactification of a KC space. -/
theorem coreCompactSpace_onePoint_of_kc [KCSpace X] [CoreCompactSpace X] :
    CoreCompactSpace (OnePoint X) := by
  have : T1Space X := ⟨fun _ ↦ KCSpace.isClosed_of_isCompact _ isCompact_singleton⟩
  have : WellFilteredSpace X := wellFilteredSpace_of_kcSpace
  have : LocallyCompactSpace X := locallyCompactSpace_of_wellFiltered_of_coreCompact
  apply coreCompactSpace_onePoint_of_enlargement
  intro K _ hk
  obtain ⟨L, hl, hsub⟩ := exists_compact_superset hk
  exact ⟨L, KCSpace.isClosed_of_isCompact L hl, hl, hsub⟩

end TopologyByExample
end

end _Consolidated_003
