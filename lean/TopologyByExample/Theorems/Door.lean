/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.HasClosedPoint
public import TopologyByExample.Theorems.SmallClasses
public import TopologyByExample.Theorems.CompactHausdorffProperties
public import TopologyByExample.Theorems.PolishSpacesProperties
public import TopologyByExample.Theorems.CofiniteTopology
public import TopologyByExample.Theorems.CocountableTopology
public import TopologyByExample.Theorems.SecondLimitOrdinal
public import TopologyByExample.Operators.ConsolidatedPart01
public import TopologyByExample.Spaces.FreeUltrafilterTopology
public import TopologyByExample.Spaces.SimpleProducts
public import TopologyByExample.Spaces.NestedIntervalContinuum
public import TopologyByExample.Spaces.PosetTwoZeros
public import TopologyByExample.Spaces.DivisorTopology
public import TopologyByExample.Spaces.LeftRay
public import TopologyByExample.Spaces.RealsCocountablePoint
public import TopologyByExample.Theorems.RightOrderTopologies
public import TopologyByExample.Theorems.ClosedRayTopologies

/-!
# Door, Toronto and Artinian spaces

We also consider cofinite topologies and spaces with only finitely many open sets.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public section

open Set Filter TopologicalSpace Topology

namespace TopologyByExample

/-- Every subset is open or closed. -/
class DoorSpace (X : Type*) [TopologicalSpace X] : Prop where
  /-- Test an arbitrary subset. -/
  out : ∀ s : Set X, IsOpen s ∨ IsClosed s

/-- Every subspace of full cardinality is homeomorphic to the space. -/
class TorontoSpace (X : Type*) [TopologicalSpace X] : Prop where
  /-- A homeomorphism exists whenever a bijection does. -/
  out : ∀ s : Set X, Nonempty (X ≃ s) → Nonempty (X ≃ₜ s)

/-- A space with the cofinite topology. -/
class HasCofiniteTopology (X : Type*) [TopologicalSpace X] : Prop where
  /-- Nonempty open sets are exactly the nonempty sets with finite complement. -/
  out : ∀ s : Set X, IsOpen s ↔ s.Nonempty → sᶜ.Finite

/-- The descending chain condition on open sets. -/
abbrev ArtinianSpace (X : Type*) [TopologicalSpace X] : Prop :=
  WellFoundedLT (Opens X)

variable {X Y : Type*} [TopologicalSpace X] [TopologicalSpace Y]

namespace DoorSpace

/-- The door property passes to subspaces. -/
theorem of_embedding {f : X → Y} (hf : IsEmbedding f) [DoorSpace Y] : DoorSpace X := by
  constructor
  intro s
  rcases out (f '' s) with h | h
  · exact Or.inl (by simpa only [preimage_image_eq _ hf.injective] using h.preimage hf.continuous)
  · exact Or.inr (by simpa only [preimage_image_eq _ hf.injective] using h.preimage hf.continuous)

/-- The door property is invariant under homeomorphisms. -/
theorem invariant (e : X ≃ₜ Y) : DoorSpace X ↔ DoorSpace Y :=
  ⟨fun _ ↦ of_embedding e.symm.isEmbedding, fun _ ↦ of_embedding e.isEmbedding⟩

/-- A singleton or its complement distinguishes any two distinct points. -/
theorem t0 [DoorSpace X] : T0Space X := by
  refine ⟨fun x y h ↦ ?_⟩
  rcases out ({x} : Set X) with ho | hc
  · exact ((h.mem_open_iff ho).mp (mem_singleton x)).symm
  · exact ((h.mem_closed_iff hc).mp (mem_singleton x)).symm

/-- Every discrete space is a door space. -/
theorem of_discrete [DiscreteTopology X] : DoorSpace X := ⟨fun s ↦ Or.inl (isOpen_discrete s)⟩

/-- One of a set and its complement avoids the only nonisolated point. -/
theorem of_almostDiscrete [AlmostDiscreteSpace X] : DoorSpace X := by
  obtain ⟨p, _, h⟩ := AlmostDiscreteSpace.exists_not_isOpen_singleton (X := X)
  constructor
  intro s
  by_cases hp : p ∈ s
  · exact Or.inr (isOpen_compl_iff.mp
      (isOpen_of_forall_ne_isOpen_singleton h (not_not.mpr hp : p ∉ sᶜ)))
  · exact Or.inl (isOpen_of_forall_ne_isOpen_singleton h hp)

/-- Nonisolated points of a door space cannot have disjoint open neighbourhoods. -/
theorem not_separated [DoorSpace X] {x y : X} (hx : ¬IsOpen ({x} : Set X))
    (hy : ¬IsOpen ({y} : Set X)) {U V : Set X} (hu : IsOpen U) (hv : IsOpen V)
    (hxu : x ∈ U) (hyv : y ∈ V) (hd : Disjoint U V) : False := by
  let A := insert x (V \ {y})
  rcases out A with h | h
  · apply hx
    have he : U ∩ A = {x} := by
      ext z
      exact ⟨fun hz ↦ hz.2.resolve_right fun ha ↦ disjoint_left.mp hd hz.1 ha.1,
        fun hz ↦ ⟨(show z = x from hz).symm ▸ hxu, Or.inl hz⟩⟩
    exact he ▸ hu.inter h
  · apply hy
    have he : V ∩ Aᶜ = {y} := by
      ext z
      constructor
      · exact fun hz ↦ by_contra fun hn ↦ hz.2 (Or.inr ⟨hz.1, hn⟩)
      · rintro rfl
        exact ⟨hyv, fun ha ↦ ha.elim
          (fun he ↦ disjoint_left.mp hd (he.symm ▸ hxu) hyv) (fun h' ↦ h'.2 rfl)⟩
    exact he ▸ hv.inter h.isOpen_compl

/-- A nondiscrete Hausdorff door space has exactly one nonisolated point. -/
theorem almostDiscrete [DoorSpace X] [T2Space X] (h : ¬DiscreteTopology X) :
    AlmostDiscreteSpace X := by
  rw [discreteTopology_iff_isOpen_singleton, not_forall] at h
  obtain ⟨x, hx⟩ := h
  refine ⟨⟨x, hx, fun y hy ↦ by_contra fun hn ↦ ?_⟩⟩
  obtain ⟨U, V, hu, hv, hxu, hyv, hd⟩ := t2_separation hy.symm
  exact not_separated hx hn hu hv hxu hyv hd

end DoorSpace

/-- Every nonempty open set of a particular point topology contains its particular point. -/
theorem ClosedExtension.doorSpace [DiscreteTopology X] : DoorSpace (ClosedExtension X) := by
  constructor
  intro s
  by_cases h : point ∈ s
  · exact Or.inl ((isOpen_iff_of_point_mem h).mpr (isOpen_discrete _))
  · exact Or.inr (isOpen_compl_iff.mp ((isOpen_iff_of_point_mem
      (show point ∈ sᶜ from h)).mpr (isOpen_discrete _)))

/-- An ultrafilter chooses one of each complementary pair. -/
theorem UltrafilterTopology.doorSpace {F : Ultrafilter ℕ} : DoorSpace (UltrafilterTopology F) := by
  constructor
  intro s
  rcases (filter F).mem_or_compl_mem s with h | h
  · exact Or.inl (isOpen_iff.mpr (Or.inl h))
  · exact Or.inr (isOpen_compl_iff.mp (isOpen_iff.mpr (Or.inl h)))

namespace TorontoSpace

/-- Transport the subspace and its cardinality across a homeomorphism. -/
theorem of_homeomorph (e : X ≃ₜ Y) [TorontoSpace X] : TorontoSpace Y := by
  constructor
  rintro s ⟨f⟩
  let g : (e ⁻¹' s : Set X) ≃ₜ s := e.subtype fun _ ↦ Iff.rfl
  obtain ⟨h⟩ := out _ ⟨(e.toEquiv.trans f).trans g.symm.toEquiv⟩
  exact ⟨(e.symm.trans h).trans g⟩

/-- The Toronto property is invariant under homeomorphisms. -/
theorem invariant (e : X ≃ₜ Y) : TorontoSpace X ↔ TorontoSpace Y :=
  ⟨fun _ ↦ of_homeomorph e, fun _ ↦ of_homeomorph e.symm⟩

/-- In finite spaces the only subspace of full size is the whole space. -/
theorem of_finite [Finite X] : TorontoSpace X := by
  constructor
  rintro s ⟨e⟩
  have hs : s = univ := by
    apply eq_univ_of_forall
    intro x
    obtain ⟨y, rfl⟩ := Finite.surjective_of_injective
      (Subtype.val_injective.comp e.injective) x
    exact (e y).property
  subst s
  exact ⟨(Homeomorph.Set.univ X).symm⟩

/-- Every bijection between discrete spaces is a homeomorphism. -/
theorem of_discrete [DiscreteTopology X] : TorontoSpace X := by
  constructor
  rintro s ⟨e⟩
  exact ⟨⟨e, continuous_of_discreteTopology, continuous_of_discreteTopology⟩⟩

/-- Every bijection between indiscrete spaces is a homeomorphism. -/
theorem of_indiscrete [IndiscreteTopology X] : TorontoSpace X := by
  constructor
  rintro s ⟨e⟩
  exact ⟨⟨e, continuous_of_indiscreteTopology, continuous_of_indiscreteTopology⟩⟩

end TorontoSpace

namespace HasCofiniteTopology

/-- The cofinite topology is inherited by subspaces. -/
theorem of_embedding {f : X → Y} (hf : IsEmbedding f) [HasCofiniteTopology Y] :
    HasCofiniteTopology X := by
  constructor
  intro s
  constructor
  · intro ho hs
    obtain ⟨U, hu, rfl⟩ := hf.isInducing.isOpen_iff.mp ho
    exact ((out U).mp hu (hs.elim fun x hx ↦ ⟨f x, hx⟩)).preimage hf.injective.injOn
  · intro h
    by_cases hn : s.Nonempty
    · have ho : IsOpen (f '' sᶜ)ᶜ :=
        (out _).mpr fun _ ↦ by simpa using (h hn).image f
      simpa [preimage_image_eq _ hf.injective] using ho.preimage hf.continuous
    · rw [not_nonempty_iff_eq_empty.mp hn]
      exact isOpen_empty

/-- Invariance of the cofinite topology. -/
theorem invariant (e : X ≃ₜ Y) : HasCofiniteTopology X ↔ HasCofiniteTopology Y :=
  ⟨fun _ ↦ of_embedding e.symm.isEmbedding, fun _ ↦ of_embedding e.isEmbedding⟩

/-- A bijection between cofinite spaces is a homeomorphism. -/
def homeomorph [HasCofiniteTopology X] [HasCofiniteTopology Y] (e : X ≃ Y) : X ≃ₜ Y where
  toEquiv := e
  continuous_toFun := ⟨fun s hs ↦ (out _).mpr fun h ↦
    ((out s).mp hs (h.elim fun x hx ↦ ⟨e x, hx⟩)).preimage e.injective.injOn⟩
  continuous_invFun := ⟨fun s hs ↦ (out _).mpr fun h ↦
    ((out s).mp hs (h.elim fun x hx ↦ ⟨e.symm x, hx⟩)).preimage e.symm.injective.injOn⟩

/-- Cofinite spaces are Toronto. -/
theorem toronto [HasCofiniteTopology X] : TorontoSpace X := by
  constructor
  rintro s ⟨e⟩
  have : HasCofiniteTopology s := of_embedding IsEmbedding.subtypeVal
  exact ⟨homeomorph e⟩

/-- Transpositions are autohomeomorphisms in the cofinite topology. -/
theorem homogeneous [HasCofiniteTopology X] : HomogeneousSpace X := by
  classical
  exact ⟨fun x y ↦ ⟨homeomorph (Equiv.swap x y), Equiv.swap_apply_left _ _⟩⟩

/-- Complements of singletons are open. -/
theorem t1 [HasCofiniteTopology X] : T1Space X :=
  ⟨fun x ↦ isOpen_compl_iff.mp ((out _).mpr fun _ ↦ by simp)⟩

/-- Finite discrete spaces have the cofinite topology. -/
theorem of_finite_discrete [Finite X] [DiscreteTopology X] : HasCofiniteTopology X :=
  ⟨fun _ ↦ iff_of_true (isOpen_discrete _) fun _ ↦ toFinite _⟩

/-- The canonical cofinite topology. -/
theorem canonical {A : Type*} : HasCofiniteTopology (_root_.CofiniteTopology A) :=
  ⟨fun _ ↦ _root_.CofiniteTopology.isOpen_iff⟩

/-- Every subspace of a cofinite space is compact. -/
theorem noetherian [HasCofiniteTopology X] : NoetherianSpace X := by
  have := canonical (A := X)
  have e := homeomorph (_root_.CofiniteTopology.of (X := X))
  exact (noetherianSpace_iff_of_homeomorph e).mpr
    (noetherianSpace_iff_isCompact.mpr fun s ↦ CofiniteTopology.isCompact s)

end HasCofiniteTopology

namespace FiniteOpens

/-- A homeomorphism induces a bijection on open sets. -/
theorem invariant (e : X ≃ₜ Y) : Finite (Opens X) ↔ Finite (Opens Y) :=
  e.opensCongr.toEquiv.finite_iff

/-- A finite underlying set has only finitely many subsets. -/
theorem of_finite [Finite X] : Finite (Opens X) :=
  Finite.of_injective (fun U : Opens X ↦ (U : Set X)) SetLike.coe_injective

/-- An indiscrete space has at most two opens. -/
theorem of_indiscrete [IndiscreteTopology X] : Finite (Opens X) := by
  apply Finite.of_injective (fun U : Opens X ↦ (U : Set X) = ∅)
  intro U V h
  apply SetLike.coe_injective
  rcases (_root_.IndiscreteTopology.isOpen_iff _).mp U.isOpen with hu | hu
  · exact hu.trans ((Iff.of_eq h).mp hu).symm
  rcases (_root_.IndiscreteTopology.isOpen_iff _).mp V.isOpen with hv | hv
  · exact ((Iff.of_eq h).mpr hv).trans hv.symm
  exact hu.trans hv.symm

/-- Open sets separate points in a T₀ space. -/
theorem finite [T0Space X] (h : Finite (Opens X)) : Finite X := by
  apply Finite.of_injective (fun x : X ↦ {U : Opens X | x ∈ U})
  intro x y he
  exact Inseparable.eq (inseparable_iff_forall_isOpen.mpr fun s hs ↦
    Set.ext_iff.mp he ⟨s, hs⟩)

/-- All opens together form a finite basis. -/
theorem secondCountable (h : Finite (Opens X)) : SecondCountableTopology X := by
  apply isTopologicalBasis_opens.secondCountableTopology
  apply Set.Countable.mono _ (Set.countable_range (fun U : Opens X ↦ (U : Set X)))
  exact fun U hu ↦ ⟨⟨U, hu⟩, rfl⟩

/-- The ascending chain condition holds in a finite poset. -/
theorem noetherian (h : Finite (Opens X)) : NoetherianSpace X :=
  inferInstanceAs (WellFoundedGT (Opens X))

/-- The descending chain condition holds in a finite poset. -/
theorem artinian (h : Finite (Opens X)) : ArtinianSpace X :=
  inferInstanceAs (WellFoundedLT (Opens X))

end FiniteOpens

namespace ArtinianSpace

/-- A homeomorphism preserves the inclusion order on open sets. -/
theorem invariant (e : X ≃ₜ Y) : ArtinianSpace X ↔ ArtinianSpace Y :=
  ⟨fun _ ↦ e.opensCongr.symm.strictMono.wellFoundedLT,
    fun _ ↦ e.opensCongr.strictMono.wellFoundedLT⟩

/-- A minimal open superset of an intersection of opens is the intersection itself. -/
theorem alexandrov [h : ArtinianSpace X] : AlexandrovDiscrete X := by
  constructor
  intro S hS
  obtain ⟨U, hu, hm⟩ := h.exists_minimal {U : Opens X | ⋂₀ S ⊆ U}
    ⟨⊤, subset_univ _⟩
  have he : (U : Set X) = ⋂₀ S := by
    refine Subset.antisymm (subset_sInter fun V hv ↦ ?_) hu
    exact le_trans (hm (y := U ⊓ ⟨V, hS V hv⟩)
      (subset_inter hu (sInter_subset_of_mem hv)) inf_le_left) inf_le_right
  exact he ▸ U.isOpen

/-- Every subset of an Artinian space has a finite dense subset. -/
theorem finite_dense [h : ArtinianSpace X] (s : Set X) :
    ∃ F : Set X, F ⊆ s ∧ F.Finite ∧ s ⊆ closure F := by
  let U (F : Set X) : Opens X := ⟨(closure F)ᶜ, isClosed_closure.isOpen_compl⟩
  obtain ⟨_, ⟨F, ⟨hf, hfin⟩, rfl⟩, hm⟩ := h.exists_minimal (U '' {F | F ⊆ s ∧ F.Finite})
    ⟨_, ∅, ⟨empty_subset _, finite_empty⟩, rfl⟩
  refine ⟨F, hf, hfin, fun x hx ↦ by_contra fun hn ↦ ?_⟩
  have hle : U F ≤ U (insert x F) := hm ⟨_, ⟨insert_subset hx hf, hfin.insert x⟩, rfl⟩
    (compl_subset_compl.mpr (closure_mono (subset_insert _ _)))
  exact (show x ∉ closure (insert x F) from hle hn) (subset_closure (mem_insert _ _))

/-- In a T₁ space a finite dense subset is the whole space. -/
theorem finite [ArtinianSpace X] [T1Space X] : Finite X := by
  obtain ⟨F, _, hf, hd⟩ := finite_dense (univ : Set X)
  rw [hf.isClosed.closure_eq] at hd
  exact finite_univ_iff.mp (hf.subset hd)

/-- Finite dense subsets witness hereditary separability. -/
theorem hereditarilySeparable [ArtinianSpace X] : HereditarilySeparableSpace X := by
  constructor
  intro s
  obtain ⟨F, hf, hfin, hd⟩ := finite_dense s
  refine ⟨⟨Subtype.val ⁻¹' F, (hfin.preimage Subtype.val_injective.injOn).countable,
    IsInducing.subtypeVal.dense_iff.mpr fun x ↦ ?_⟩⟩
  rw [image_preimage_eq_of_subset (by simpa using hf : F ⊆ range (Subtype.val : s → X))]
  exact hd x.property

/-- A minimal open set meeting a subspace in a T₀ space isolates a point there. -/
theorem scattered [h : ArtinianSpace X] [T0Space X] : ScatteredSpace X := by
  refine scatteredSpace_iff_exists_isolated.mpr fun s hs ↦ ?_
  obtain ⟨U, ⟨x, hx, hxs⟩, hm⟩ := h.exists_minimal {U : Opens X | ((U : Set X) ∩ s).Nonempty}
    ⟨⊤, hs.mono (subset_inter (subset_univ _) subset_rfl)⟩
  have all : ∀ y ∈ (U : Set X) ∩ s, ∀ V : Set X, IsOpen V → y ∈ V → (U : Set X) ⊆ V := by
    intro y hy V hv hyv
    have le : U ≤ U ⊓ ⟨V, hv⟩ := hm ⟨y, ⟨hy.1, hyv⟩, hy.2⟩ inf_le_left
    exact le.trans inf_le_right
  exact ⟨x, hxs, U, U.isOpen.mem_nhds hx, fun y hy ↦
    Inseparable.eq (inseparable_iff_forall_isOpen.mpr fun V hv ↦
      ⟨fun h ↦ all y hy V hv h hx, fun h ↦ all x ⟨hx, hxs⟩ V hv h hy.1⟩)⟩

end ArtinianSpace

namespace ArtinianSpace

/-- A well-ordered chain suffices if the rest of the space is finite. -/
theorem of_chain {A : Type*} [LinearOrder A] [WellFoundedLT A] (f : A → X)
    (h : ∀ U : Opens X, _root_.IsLowerSet (f ⁻¹' (U : Set X)))
    (E : Set X) (he : E.Finite)
    (heq : ∀ U V : Opens X, U ≤ V → (V : Set X) ∩ E ⊆ U →
      f ⁻¹' (V : Set X) ⊆ f ⁻¹' (U : Set X) → V ≤ U) : ArtinianSpace X := by
  apply WellFounded.wellFoundedLT_iff_exists_minimal.mpr
  intro S hs
  let n (U : Opens X) := ((U : Set X) ∩ E).ncard
  obtain ⟨k, ⟨V, hv, rfl⟩, hk⟩ := wellFounded_lt.has_min (n '' S) (hs.image n)
  let T := {U ∈ S | n U = n V}
  have hm : ∃ U ∈ T, ∀ W ∈ T, f ⁻¹' (U : Set X) ⊆ f ⁻¹' (W : Set X) := by
    let B := {a | ∃ W ∈ T, f a ∉ W}
    by_cases hb : B.Nonempty
    · obtain ⟨a, ⟨U, hu, ha⟩, hm⟩ := wellFounded_lt.has_min B hb
      refine ⟨U, hu, fun W hw b hb ↦ by_contra fun hn ↦ ?_⟩
      exact ha (h U (le_of_not_gt (hm b ⟨W, hw, hn⟩)) hb)
    · exact ⟨V, ⟨hv, rfl⟩, fun W hw b _ ↦ by_contra fun hn ↦ hb ⟨b, W, hw, hn⟩⟩
  obtain ⟨U, ⟨hu, hn⟩, hm⟩ := hm
  refine ⟨U, hu, fun W hw hle ↦ ?_⟩
  have hw' : (U : Set X) ∩ E ⊆ (W : Set X) ∩ E := by
    by_contra hne
    apply hk (n W) ⟨W, hw, rfl⟩
    rw [← hn]
    exact ncard_lt_ncard ⟨inter_subset_inter hle subset_rfl, hne⟩ (he.inter_of_right _)
  exact heq W U hle (hw'.trans inter_subset_left)
    (hm W ⟨hw, (congrArg Set.ncard (Subset.antisymm
      (inter_subset_inter hle subset_rfl) hw')).trans hn⟩)

/-- A topology of lower sets on a well-order satisfies the descending chain condition. -/
theorem of_lower [LinearOrder X] [WellFoundedLT X]
    (h : ∀ U : Opens X, _root_.IsLowerSet (U : Set X)) : ArtinianSpace X :=
  of_chain id h ∅ finite_empty (fun _ _ _ _ he ↦ he)

/-- Indiscrete factors do not affect the descending chain condition. -/
theorem prod_indiscrete [ArtinianSpace X] [IndiscreteTopology Y] (y : Y) :
    ArtinianSpace (X × Y) := by
  let f : Opens (X × Y) → Opens X := fun U ↦
    ⟨(fun x ↦ (x, y)) ⁻¹' U, U.isOpen.preimage (continuous_id.prodMk continuous_const)⟩
  suffices StrictMono f from this.wellFoundedLT
  intro U V huv
  refine ⟨fun _ h ↦ huv.le h, fun h ↦ huv.not_ge ?_⟩
  rintro ⟨x, z⟩ hx
  have hz : Inseparable (x, z) (x, y) := Inseparable.prod (Inseparable.refl x)
    (indiscrete_iff_forall_inseparable.mp inferInstance z y)
  exact (hz.mem_open_iff U.isOpen).mpr (h ((hz.mem_open_iff V.isOpen).mp hx))

end ArtinianSpace

/-- In the left ray space on ω₁ all opens are lower sets. -/
theorem LeftRay.artinian : ArtinianSpace LeftRay :=
  ArtinianSpace.of_lower fun U ↦ Topology.IsLowerSet.isOpen_iff_isLowerSet.mp U.isOpen

/-- In a reverse well-order the upper sets are well-ordered by inclusion. -/
theorem RightOrderTopologies.artinian {A : Type*} [LinearOrder A] [WellFoundedGT A] :
    ArtinianSpace (WithUpper A) := by
  have : WellFoundedLT (WithUpper A)ᵒᵈ := ‹WellFoundedGT A›
  exact ArtinianSpace.of_lower (X := (WithUpper A)ᵒᵈ) fun U ↦
    fun {_ _} h hx ↦ IsUpper.isUpperSet_of_isOpen (α := WithUpper A) U.isOpen h hx

/-- The well-order of the levels controls the open sets. -/
theorem NestedIntervalContinuum.artinian : ArtinianSpace Space := by
  have := RightOrderTopologies.artinian (A := ℕᵒᵈ)
  exact ArtinianSpace.prod_indiscrete (WithTopology.toTopology ⊤ (0 : ℝ))

/-- The descending chain condition can be checked on the chain of fractions and three points. -/
theorem PosetTwoZeros.artinian : ArtinianSpace PosetTwoZeros := by
  apply ArtinianSpace.of_chain frac _ {neg, zero₀, zero₁} (by simp)
  · intro U V _ he h x hx
    cases x with
    | frac n => exact h (show n ∈ frac ⁻¹' (V : Set PosetTwoZeros) from hx)
    | _ => exact he ⟨hx, by simp⟩
  · intro U a b hab hb
    exact Topology.IsUpperSet.isOpen_iff_isUpperSet.mp U.isOpen
      (show frac a ≤ frac b from hab) hb

/-- All prime points are isolated, so a dense set cannot be finite. -/
theorem DivisorTopology.not_artinian : ¬ ArtinianSpace DivisorTopology := by
  intro h
  obtain ⟨F, _, hf, hd⟩ := ArtinianSpace.finite_dense (univ : Set DivisorTopology)
  obtain ⟨b, hb⟩ := (hf.image val).bddAbove
  obtain ⟨p, hp, hprime⟩ := Nat.exists_infinite_primes (b + 1)
  let x : DivisorTopology := ⟨p, hprime.two_le⟩
  obtain ⟨y, hy, hyf⟩ := mem_closure_iff.mp (hd (mem_univ x)) {x}
    ((isOpen_singleton_iff x).mpr hprime) rfl
  have : p ≤ b := hb ⟨y, hyf, congrArg val (show y = x from hy)⟩
  omega

namespace CocountableTopology

variable {A : Type*}

/-- Every bijection onto a subspace of the cocountable topology is a homeomorphism. -/
theorem toronto : TorontoSpace (CocountableTopology A) := by
  constructor
  rintro s ⟨e⟩
  refine ⟨⟨e, continuous_iff_isClosed.mpr ?_, continuous_iff_isClosed.mpr ?_⟩⟩
  · intro V hv
    obtain ⟨U, hu, rfl⟩ := isClosed_induced_iff.mp hv
    rcases isClosed_iff.mp hu with rfl | h
    · simp
    · exact ((h.preimage Subtype.val_injective).preimage e.injective).isClosed_cocountableTopology
  · intro U hu
    rcases isClosed_iff.mp hu with rfl | h
    · simp
    · exact isClosed_induced_iff.mpr ⟨_, ((h.preimage e.symm.injective).image
        (Subtype.val : s → CocountableTopology A)).isClosed_cocountableTopology,
        preimage_image_eq _ Subtype.val_injective⟩

/-- An uncountable set splits into two uncountable parts. -/
theorem not_door [Uncountable A] : ¬ DoorSpace (CocountableTopology A) := by
  intro h
  obtain ⟨e⟩ : Nonempty ((A × A) ≃ A) := Cardinal.eq.mp (by
    rw [Cardinal.mk_prod, Cardinal.lift_id, Cardinal.mul_eq_self (Cardinal.aleph0_le_mk A)])
  obtain ⟨x, y, hxy⟩ := exists_pair_ne A
  let f (a b : A) := of (e (a, b))
  have inj (a : A) : Function.Injective (f a) :=
    fun _ _ h ↦ (Prod.mk.inj (e.injective (of.injective h))).2
  have hdis : range (f y) ⊆ (range (f x))ᶜ := by
    rintro _ ⟨b, rfl⟩ ⟨a, ha⟩
    exact hxy (Prod.mk.inj (e.injective (of.injective ha))).1
  have hn (a : A) : ¬ (range (f a)).Countable := by
    intro ha
    have hc := ha.preimage (inj a)
    rw [preimage_range] at hc
    exact not_countable_univ hc
  rcases DoorSpace.out (range (f x)) with ho | hc
  · exact hn y (((isOpen_iff.mp ho) (range_nonempty _)).mono hdis)
  · exact hn x (isOpen_iff.mp hc.isOpen_compl ((range_nonempty _).mono hdis) |>
      fun h ↦ by simpa using h)

end CocountableTopology

/-- Deleting the extra point leaves a Hausdorff subspace of full size. -/
theorem RealsCocountablePoint.not_toronto : ¬ TorontoSpace RealsCocountablePoint := by
  intro h
  obtain ⟨e⟩ := TorontoSpace.out (range ofReal) (Cardinal.eq.mp (by
    change Cardinal.mk (Option ℝ) = Cardinal.mk (range ofReal)
    rw [Cardinal.mk_range_eq _ ofReal_injective, Cardinal.mk_option,
      Cardinal.add_one_eq (Cardinal.aleph0_le_mk ℝ)]))
  exact not_t2Space (isOpenEmbedding_ofReal.isEmbedding.toHomeomorph.trans e.symm).t2Space

/-- The second limit ordinal space contains two distinct nonisolated points. -/
theorem OrdinalSpace.secondLimit_not_door : ¬ DoorSpace (Iio secondLimitSuccessor) := by
  intro h
  have hn (x : Iio secondLimitSuccessor) (hx : Order.IsSuccLimit x.val) :
      ¬IsOpen ({x} : Set (Iio secondLimitSuccessor)) := by
    intro ho
    have hi := isOpen_Iio.isOpenEmbedding_subtypeVal.isOpenMap _ ho
    rw [image_singleton] at hi
    exact SuccOrder.isOpen_singleton_iff.mp hi hx
  let x : Iio secondLimitSuccessor := ⟨Ordinal.omega0, omega_lt_secondLimitSuccessor⟩
  let y : Iio secondLimitSuccessor := ⟨Ordinal.omega0 * 2,
    show Ordinal.omega0 * 2 < Ordinal.omega0 * 2 + 1 from Order.lt_add_one_iff.mpr le_rfl⟩
  obtain ⟨U, V, hu, hv, hx, hy, hd⟩ := t2_separation
    (show x ≠ y from fun he ↦ omega0_lt_omega0_mul_two.ne (congrArg Subtype.val he))
  exact DoorSpace.not_separated (hn x Ordinal.isSuccLimit_omega0)
    (hn y (by change Order.IsSuccLimit (Ordinal.omega0.{0} * 2)
              rw [Ordinal.mul_two]
              exact Ordinal.isSuccLimit_add _ Ordinal.isSuccLimit_omega0)) hu hv hx hy hd

/-- Distinct summands contain nonisolated points with disjoint neighbourhoods. -/
theorem CountableSumSierpinski.not_door : ¬ DoorSpace (ℕ × Prop) := by
  intro h
  have hn (n : ℕ) : ¬ IsOpen ({(n, False)} : Set (ℕ × Prop)) := by
    intro ho
    have ht := ho.preimage (show Continuous (fun p : Prop ↦ (n, p)) from
      continuous_const.prodMk continuous_id)
    have : (n, True) = (n, False) := Topology.IsUpperSet.isOpen_iff_isUpperSet.mp ht
      (show False ≤ True from fun _ ↦ trivial) rfl
    simp at this
  exact DoorSpace.not_separated (hn 0) (hn 1) ((isOpen_discrete {0}).preimage continuous_fst)
    ((isOpen_discrete {1}).preimage continuous_fst) rfl rfl
    (disjoint_left.mpr fun z hz hz' ↦ zero_ne_one ((show z.1 = 0 from hz).symm.trans hz'))

/-- A middle point of the diamond is neither open nor closed. -/
theorem SierpinskiSquare.not_door : ¬ DoorSpace (Prop × Prop) := by
  have := SierpinskiSquare.isUpperSet
  intro h
  rcases DoorSpace.out ({(True, False)} : Set (Prop × Prop)) with ho | hc
  · have : (True, True) = (True, False) :=
      Topology.IsUpperSet.isOpen_iff_isUpperSet.mp ho
        (show (True, False) ≤ (True, True) from le_top) rfl
    simp at this
  · exact Topology.IsUpperSet.isOpen_iff_isUpperSet.mp hc.isOpen_compl
      (show (False, False) ≤ (True, False) from bot_le) (by simp) rfl

/-- The middle point of the three-element chain is neither open nor closed. -/
theorem RightOrderTopologies.three_not_door : ¬ DoorSpace (WithUpper (Fin 3)) := by
  intro h
  let f := WithUpper.toUpper (α := Fin 3)
  rcases DoorSpace.out ({f 1} : Set (WithUpper (Fin 3))) with ho | hc
  · exact (by decide : (2 : Fin 3) ≠ 1) (f.injective
      (IsUpper.isUpperSet_of_isOpen ho (show f 1 ≤ f 2 from (by decide : (1 : Fin 3) ≤ 2)) rfl))
  · exact IsUpper.isUpperSet_of_isOpen hc.isOpen_compl
      (show f 0 ≤ f 1 from (by decide : (0 : Fin 3) ≤ 1))
      (fun he ↦ zero_ne_one (f.injective he)) rfl

namespace TorontoSpace

/-- A well-order whose proper initial segments have smaller cardinality is order-isomorphic
to each subset of full cardinality. -/
theorem orderIso {A : Type*} [LinearOrder A] [WellFoundedLT A]
    (h : ∀ a : A, ¬ Nonempty (A ≃ Iio a)) (s : Set A) (e : Nonempty (A ≃ s)) :
    Nonempty (A ≃o s) := by
  obtain ⟨e⟩ := e
  suffices he : Ordinal.type ((· < ·) : s → s → Prop) =
      Ordinal.type ((· < ·) : A → A → Prop) by
    obtain ⟨f⟩ := Ordinal.type_eq.mp he
    exact ⟨(OrderIso.ofRelIsoLT f).symm⟩
  apply (Ordinal.type_set_le s).eq_of_not_lt
  intro ht
  obtain ⟨g⟩ := Ordinal.type_lt_iff.mp ht
  exact h g.top ⟨e.trans g.subrelIso.symm.toEquiv⟩

/-- For a topology of upper sets, order-isomorphisms to suborders are homeomorphisms. -/
theorem of_upper [LinearOrder X]
    (h : ∀ U : Set X, IsOpen U ↔ _root_.IsUpperSet U)
    (ho : ∀ s : Set X, Nonempty (X ≃ s) → Nonempty (X ≃o s)) : TorontoSpace X := by
  constructor
  intro s e
  obtain ⟨f⟩ := ho s e
  refine ⟨⟨f.toEquiv, ⟨?_⟩, ⟨?_⟩⟩⟩
  · intro U hu
    obtain ⟨V, hv, rfl⟩ := isOpen_induced_iff.mp hu
    exact (h _).mpr fun {_ _} hab ha ↦ (h V).mp hv (f.monotone hab) ha
  · intro U hu
    let V : Set s := f.symm ⁻¹' U
    have hv : _root_.IsUpperSet V := fun {_ _} hab ha ↦ (h U).mp hu (f.symm.monotone hab) ha
    refine isOpen_induced_iff.mpr ⟨↑(upperClosure (Subtype.val '' V)), (h _).mpr
      (upperClosure _).upper, ?_⟩
    change _ = V
    ext x
    rw [mem_preimage, SetLike.mem_coe, mem_upperClosure]
    constructor
    · rintro ⟨_, ⟨y, hy, rfl⟩, hxy⟩
      exact hv (show y ≤ x from hxy) hy
    · exact fun hx ↦ ⟨x, ⟨x, hx, rfl⟩, le_rfl⟩

/-- Reversing the order gives the corresponding result for lower sets. -/
theorem of_lower [LinearOrder X]
    (h : ∀ U : Set X, IsOpen U ↔ _root_.IsLowerSet U)
    (ho : ∀ s : Set X, Nonempty (X ≃ s) → Nonempty (X ≃o s)) : TorontoSpace X := by
  apply of_upper (X := Xᵒᵈ)
  · exact h
  · intro s hs
    obtain ⟨e⟩ := ho s hs
    exact ⟨e.dual⟩

/-- Initial segments of the natural numbers are finite. -/
theorem nat_orderIso (s : Set ℕ) (h : Nonempty (ℕ ≃ s)) : Nonempty (ℕ ≃o s) := by
  apply orderIso _ s h
  rintro n ⟨e⟩
  have := (Set.finite_Iio n).to_subtype
  have := Finite.of_injective _ e.injective
  exact _root_.not_finite ℕ

/-- Proper initial segments of the first uncountable ordinal are countable. -/
theorem omegaOne_orderIso (s : Set OmegaOne) (h : Nonempty (OmegaOne ≃ s)) :
    Nonempty (OmegaOne ≃o s) := by
  apply orderIso _ s h
  rintro a ⟨e⟩
  have := (OmegaOne.countable_Iio a).to_subtype
  exact not_countable e.injective.countable

end TorontoSpace

/-- The left ray topology on the first uncountable ordinal is Toronto. -/
theorem LeftRay.toronto : TorontoSpace LeftRay :=
  TorontoSpace.of_lower (fun _ ↦ Topology.IsLowerSet.isOpen_iff_isLowerSet)
    (fun s hs ↦ TorontoSpace.omegaOne_orderIso s hs)

/-- The closed ray topology on the first uncountable ordinal is Toronto. -/
theorem ClosedRayTopologies.omegaOne_toronto : TorontoSpace (WithUpperSet OmegaOne) :=
  TorontoSpace.of_upper (fun _ ↦ Topology.IsUpperSet.isOpen_iff_isUpperSet)
    (fun s hs ↦ TorontoSpace.omegaOne_orderIso s hs)

namespace RightOrderTopologies

/-- On the naturals every upper set is open. -/
theorem nat_toronto : TorontoSpace (WithUpper ℕ) := by
  apply TorontoSpace.of_upper (X := WithUpper ℕ) _ (fun s hs ↦ TorontoSpace.nat_orderIso s hs)
  intro U
  refine ⟨IsUpper.isUpperSet_of_isOpen, fun hu ↦ ?_⟩
  by_cases h : U = univ
  · exact h.symm ▸ isOpen_univ
  apply (IsUpper.isOpen_iff_of_isUpperSet hu h).mpr
  intro m hm _
  let n := WithUpper.ofUpper m
  have hp : 0 < n := by
    by_contra! hn
    exact h (eq_univ_of_forall fun x ↦ hu (show m ≤ x from hn.trans (Nat.zero_le _)) hm)
  refine ⟨WithUpper.toUpper (n - 1), (show n - 1 < n by omega), ?_⟩
  exact eq_empty_of_forall_notMem fun x ⟨h₁, h₂⟩ ↦ by
    change n - 1 < WithUpper.ofUpper x at h₁
    change WithUpper.ofUpper x < n at h₂
    omega

/-- In reverse order the naturals carry the topology of initial segments. -/
theorem reverseNat_toronto : TorontoSpace (WithUpper ℕᵒᵈ) := by
  apply TorontoSpace.of_upper
  · intro U
    refine ⟨IsUpper.isUpperSet_of_isOpen, IsUpper.isOpen_of_isUpperSet fun x ↦ ?_⟩
    let n : ℕ := OrderDual.ofDual (WithUpper.ofUpper x)
    refine ⟨WithUpper.toUpper (OrderDual.toDual (n + 1)), ?_⟩
    ext y
    exact Nat.lt_succ_iff
  · intro s hs
    obtain ⟨e⟩ := TorontoSpace.nat_orderIso s hs
    exact ⟨e.dual⟩

/-- The final segment starting at ω is not open in the right order topology on ω₁. -/
theorem exists_not_isOpen_Ici : ∃ x : WithUpper OmegaOne, ¬ IsOpen (Ici x) := by
  let w := OmegaOne.mk ⟨Ordinal.omega0, Ordinal.omega0_lt_omega_one⟩
  have hw : OmegaOne.toOrd w = Ordinal.omega0 := OmegaOne.toOrd_mk _
  let x := WithUpper.toUpper w
  refine ⟨x, fun ho ↦ ?_⟩
  rcases IsUpper.exists_Ioi_subset_of_mem_nhds (ho.mem_nhds (mem_Ici.mpr le_rfl)) with
    ⟨a, ha, h⟩ | h
  · let b := WithUpper.ofUpper a
    have hb : b.toOrd < Ordinal.omega0 := hw ▸ OmegaOne.toOrd_lt_toOrd.mpr (show b < w from ha)
    have hs : Order.succ b < w := by
      rw [← OmegaOne.toOrd_lt_toOrd, hw, OmegaOne.toOrd_succ, ← Order.succ_eq_add_one]
      exact Ordinal.isSuccLimit_omega0.succ_lt hb
    exact hs.not_ge (h (show WithUpper.toUpper (Order.succ b) ∈ Ioi a from Order.lt_succ b))
  · have hl : w ≤ ⊥ := mem_Ici.mp (h.symm ▸ mem_univ (WithUpper.toUpper (⊥ : OmegaOne)))
    have : OmegaOne.toOrd w ≤ 0 := OmegaOne.toOrd_le_toOrd.mpr hl |>.trans
      (le_of_eq (OmegaOne.toOrd_mk ⟨0, Ordinal.omega_pos 1⟩))
    exact Ordinal.omega0_pos.not_ge (hw ▸ this)

/-- In the subspace of successors all principal final segments are open, a property
determined by the topology through the specialization order. -/
theorem omegaOne_not_toronto : ¬ TorontoSpace (WithUpper OmegaOne) := by
  intro h
  let f (x : WithUpper OmegaOne) := WithUpper.toUpper (Order.succ (WithUpper.ofUpper x))
  have inj : Function.Injective f :=
    WithUpper.toUpper.injective.comp (Order.succ_injective.comp WithUpper.ofUpper.injective)
  obtain ⟨e⟩ := TorontoSpace.out (range f) ⟨Equiv.ofInjective f inj⟩
  let g : WithUpper OmegaOne → WithUpper OmegaOne := Subtype.val ∘ e
  have hg : IsInducing g := IsInducing.subtypeVal.comp e.isInducing
  obtain ⟨x, hx⟩ := exists_not_isOpen_Ici
  obtain ⟨a, ha⟩ := (e x).property
  have he : g ⁻¹' Ioi a = Ici x := by
    ext y
    have hxy : x ≤ y ↔ g x ≤ g y :=
      IsUpper.specializes_iff.symm.trans (hg.specializes_iff.symm.trans IsUpper.specializes_iff)
    rw [mem_Ici, hxy, show g x = f a from ha.symm]
    exact (Order.succ_le_iff (a := WithUpper.ofUpper a) (b := WithUpper.ofUpper (g y))).symm
  exact hx (he ▸ isOpen_Ioi.preimage hg.continuous)

end RightOrderTopologies

/-- A nonisolated singleton in a door space is closed. -/
theorem DoorSpace.hasClosedPoint [DoorSpace X] [Nonempty X] : HasClosedPoint X := by
  by_cases h : DiscreteTopology X
  · exact ⟨⟨Classical.arbitrary X, isClosed_discrete _⟩⟩
  rw [discreteTopology_iff_isOpen_singleton, not_forall] at h
  obtain ⟨x, hx⟩ := h
  exact ⟨⟨x, (out _).resolve_left hx⟩⟩

/-- Nonempty cofinite sets meet on any infinite set. -/
theorem HasCofiniteTopology.hyperconnected [HasCofiniteTopology X] (h : ¬Finite X) :
    PreirreducibleSpace X := by
  have := not_finite_iff_infinite.mp h
  have := canonical (A := X)
  exact (Homeomorph.preirreducibleSpace_iff (homeomorph (_root_.CofiniteTopology.of (X := X)))).mpr
    CofiniteTopology.preirreducibleSpace

/-- A finite dense subset leaves an accumulation point of every infinite subset. -/
theorem ArtinianSpace.limitPointCompact [ArtinianSpace X] :
    ∀ s : Set X, s.Infinite → ∃ x, AccPt x (𝓟 s) := by
  intro s hs
  obtain ⟨F, hf, hfin, hd⟩ := finite_dense s
  obtain ⟨x, hx, hn⟩ := not_subset.mp (show ¬ s ⊆ F from fun h ↦ hs (hfin.subset h))
  refine ⟨x, accPt_iff_nhds.mpr fun U hu ↦ ?_⟩
  obtain ⟨V, hv, ho, hxv⟩ := mem_nhds_iff.mp hu
  obtain ⟨y, hy, hyf⟩ := mem_closure_iff.mp (hd hx) V ho hxv
  exact ⟨y, ⟨hv hy, hf hyf⟩, fun he ↦ hn (he ▸ hyf)⟩

/-- A dense set in an almost discrete space misses at most one point. -/
theorem ArtinianSpace.finite_of_almostDiscrete [ArtinianSpace X] [AlmostDiscreteSpace X] :
    Finite X := by
  obtain ⟨p, _, hp⟩ := AlmostDiscreteSpace.exists_not_isOpen_singleton (X := X)
  obtain ⟨F, _, hf, hd⟩ := finite_dense (univ : Set X)
  apply finite_univ_iff.mp
  apply (hf.insert p).subset
  intro x hx
  by_cases he : x = p
  · exact Or.inl he
  obtain ⟨y, hy, hyf⟩ := mem_closure_iff.mp (hd hx) {x} (hp x he) rfl
  exact Or.inr ((show y = x from hy) ▸ hyf)

/-- Removing the exceptional point of an infinite almost discrete space
leaves a discrete subspace of full size. -/
theorem TorontoSpace.finite_of_almostDiscrete [TorontoSpace X] [AlmostDiscreteSpace X] :
    Finite X := by
  by_contra h
  have := not_finite_iff_infinite.mp h
  obtain ⟨p, hn, hp⟩ := AlmostDiscreteSpace.exists_not_isOpen_singleton (X := X)
  let s := ({p} : Set X)ᶜ
  have he : Cardinal.mk s = Cardinal.mk X := Cardinal.mk_compl_of_infinite _ (by
    rw [Cardinal.mk_singleton]
    exact Cardinal.one_lt_aleph0.trans_le (Cardinal.aleph0_le_mk X))
  obtain ⟨e⟩ := out s (Cardinal.eq.mp he.symm)
  have ho : IsOpen ({e p} : Set s) := by
    have hi : (Subtype.val : s → X) ⁻¹' {(e p).val} = {e p} :=
      Set.ext fun _ ↦ ⟨fun h ↦ Subtype.ext h, fun h ↦ congrArg Subtype.val h⟩
    rw [← hi]
    exact (hp (e p).val (e p).property).preimage continuous_subtypeVal
  have hi : e ⁻¹' {e p} = {p} :=
    Set.ext fun _ ↦ ⟨fun h ↦ e.injective h, fun h ↦ congrArg e h⟩
  apply hn
  rw [← hi]
  exact ho.preimage e.continuous

end TopologyByExample
