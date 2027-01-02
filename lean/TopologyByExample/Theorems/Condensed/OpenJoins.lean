/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.Theorems.Condensed.OpenSubobjects
import Mathlib.CategoryTheory.Sites.Coherent.CoherentSheaves
import Mathlib.Topology.Category.CompHaus.EffectiveEpi
import Mathlib.Condensed.Epi

/-!
# Joins of open subobjects

A probe into a union of opens admits a finite closed cover subordinate to
their inverse images. Sheaf separation makes this cover jointly epimorphic,
so factorization through any subobject can be checked on its members.

This file was written by Codex (OpenAI's AI model) working under the direction of Deklan Webster.
-/

public section

open CategoryTheory Opposite CondensedSet TopologicalSpace Set

universe u v

namespace TopologyByExample.CondensedTopology.Ordinary

variable {X : CondensedSet.{u}} {K : CompHaus.{u}}

/-- A finite jointly surjective family of compact probes detects equality of maps. -/
theorem hom_ext_finite_cover {α : Type} [Finite α] (L : α → CompHaus.{u})
    (p : ∀ i, L i ⟶ K) (hp : ∀ k : K, ∃ i, ∃ y : L i, p i y = k)
    {a b : obj K ⟶ X} (h : ∀ i, map (p i).hom.hom ≫ a = map (p i).hom.hom ≫ b) : a = b := by
  have he := ((CompHaus.effectiveEpiFamily_tfae L p).out 3 1).mp hp
  have hs := (isSheaf_iff_isSheaf_of_type _ _).mp X.property
  have hs' := (isSheaf_coherent X.obj).mp hs K α L p he
  apply (homEquiv K X).injective
  refine hs'.isSeparatedFor.ext ?_
  rintro _ _ ⟨i⟩
  exact (homEquiv_precomp (p i) a).symm.trans
    ((congrArg (homEquiv _ X) (h i)).trans (homEquiv_precomp (p i) b))

/-- Factorization through a subobject can be checked on a finite jointly surjective
family of compact Hausdorff probes. -/
theorem factors_of_finite_cover {α : Type} [Finite α] (L : α → CompHaus.{u})
    (p : ∀ i, L i ⟶ K) (hp : ∀ k : K, ∃ i, ∃ y : L i, p i y = k)
    (S : Subobject X) (f : obj K ⟶ X)
    (h : ∀ i, S.Factors (map (p i).hom.hom ≫ f)) : S.Factors f := by
  let P := (Subobject.pullback f).obj S
  have hP : Epi P.arrow := by
    constructor
    intro Y a b hab
    apply hom_ext_finite_cover L p hp
    intro i
    have hi := (factors_pullback_iff f S _).mpr (h i)
    rw [← P.factorThru_arrow _ hi, Category.assoc, hab, Category.assoc]
  have ht : P = ⊤ := (Subobject.mk_arrow P).symm.trans
    ((Subobject.epi_iff_mk_eq_top P.arrow).mp hP)
  rw [← Category.id_comp f, ← factors_pullback_iff, show (Subobject.pullback f).obj S = ⊤ from ht]
  exact Subobject.top_factors _

/-- The union of an arbitrary family of opens gives its least upper bound among
*all* condensed subobjects, including ones not specified by points. -/
theorem isLUB_pointSubobject_iUnion {ι : Type v} (U : ι → Set (condensedSetToTopCat.obj X))
    (hU : ∀ i, IsOpen (U i)) :
    IsLUB (Set.range fun i ↦ pointSubobject (U i)) (pointSubobject (⋃ i, U i)) := by
  constructor
  · rintro _ ⟨i, rfl⟩
    exact (pointSubobject_le_iff _ _).mpr (subset_iUnion U i)
  · intro S hS
    apply subobject_le_of_probes
    intro K f hf
    have h := (factors_probe_iff _ f).mp hf
    choose i hi using fun k ↦ mem_iUnion.mp (h k)
    choose V hV hc hs using fun k ↦ exists_mem_nhds_isClosed_subset
      (((isOpen_iff_probes _).mp (hU (i k)) K f).mem_nhds (hi k))
    obtain ⟨s, hs'⟩ := finite_cover_nhds hV
    let e := (Fintype.equivFin s).symm
    let L (j : Fin (Fintype.card s)) : CompHaus.{u} :=
      @CompHaus.of (V (e j)) _ (isCompact_iff_compactSpace.mp (hc (e j)).isCompact) _
    let p (j : Fin (Fintype.card s)) : L j ⟶ K :=
      ConcreteCategory.ofHom (⟨Subtype.val, continuous_subtypeVal⟩ : C(V (e j), K))
    have hp (k : K) : ∃ j, ∃ y : L j, p j y = k := by
      obtain ⟨z, hz, hk⟩ := mem_iUnion₂.mp (hs'.symm.subset (mem_univ k))
      obtain ⟨j, hj⟩ := e.surjective ⟨z, hz⟩
      exact ⟨j, ⟨k, by rw [hj]; exact hk⟩, rfl⟩
    apply factors_of_finite_cover L p hp S f
    intro j
    apply Subobject.factors_of_le _ (hS (mem_range_self (i (e j))))
    exact (factors_probe_iff _ _).mpr fun y ↦ hs (e j) y.property

/-- The frame of opens of the realisation, embedded in the full subobject order. -/
noncomputable def openSubobject (X : CondensedSet.{u}) :
    Opens (condensedSetToTopCat.obj X) ↪o Subobject X :=
  OrderEmbedding.ofMapLEIff
    (fun U : Opens (condensedSetToTopCat.obj X) ↦ pointSubobject U.carrier)
    fun U V ↦ pointSubobject_le_iff U.carrier V.carrier

/-- The frame embedding preserves arbitrary joins, including the empty join. -/
theorem isLUB_openSubobject {ι : Type v} (U : ι → Opens (condensedSetToTopCat.obj X)) :
    IsLUB (Set.range fun i ↦ openSubobject X (U i)) (openSubobject X (⨆ i, U i)) := by
  change IsLUB _ (pointSubobject (iSup U).carrier)
  rw [Opens.carrier_eq_coe, Opens.coe_iSup]
  exact isLUB_pointSubobject_iUnion (fun i ↦ (U i).carrier) (fun i ↦ (U i).isOpen)

/-- The frame embedding preserves binary meets. -/
theorem openSubobject_inf (U V : Opens (condensedSetToTopCat.obj X)) :
    openSubobject X (U ⊓ V) = openSubobject X U ⊓ openSubobject X V :=
  pointSubobject_inter U.carrier V.carrier

/-- The whole open subobject is the largest subobject. -/
theorem openSubobject_top : openSubobject X ⊤ = ⊤ := pointSubobject_univ

end TopologyByExample.CondensedTopology.Ordinary
