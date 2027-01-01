/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.Theorems.Condensed.PointSubobjects
public import TopologyByExample.Theorems.Condensed.Monomorphisms
public import TopologyByExample.Theorems.Condensed.Recovery
public import Mathlib.Topology.Sets.Opens

/-!
# Testing open and closed subobjects

The open and closed subsets of the realisation are exactly the ones open and
closed on all compact probes. Pullback of the corresponding subobject to a probe
gives the condensation of the entire subspace. This condition on pullbacks
determines the subobject.

This file was written by Codex (OpenAI's AI model) working under the direction of Deklan Webster.
-/

@[expose] public noncomputable section

open CategoryTheory Opposite CondensedSet TopologicalSpace

universe u

namespace TopologyByExample.CondensedTopology.Ordinary

variable {X Y : CondensedSet.{u}}

/-- A subobject containing every compact Hausdorff probe is the largest subobject. -/
theorem eq_top_of_probes (S : Subobject X)
    (h : ∀ (K : CompHaus.{u}) (f : obj K ⟶ X), S.Factors f) : S = ⊤ := by
  apply (Subobject.isIso_arrow_iff_eq_top _).mp
  rw [← isIso_iff_of_reflects_iso _ (sheafToPresheaf _ _), NatTrans.isIso_iff_isIso_app,
    op_surjective.forall]
  intro K
  apply (isIso_iff_bijective _).mpr
  refine ⟨(mono_iff_injective_app S.arrow).mp inferInstance K, fun x ↦ ?_⟩
  obtain ⟨f, rfl⟩ := (homEquiv K X).surjective x
  exact ⟨homEquiv K _ (S.factorThru f (h K f)),
    congrArg (homEquiv K X) (S.factorThru_arrow f (h K f))⟩

/-- A subobject contains a map precisely when it contains every probe of the map. -/
theorem factors_of_probes (S : Subobject X) (f : Y ⟶ X)
    (h : ∀ (K : CompHaus.{u}) (g : obj K ⟶ Y), S.Factors (g ≫ f)) : S.Factors f := by
  have ht := eq_top_of_probes ((Subobject.pullback f).obj S)
    fun K g ↦ (factors_pullback_iff f S g).mpr (h K g)
  rw [← Category.id_comp f, ← factors_pullback_iff, ht]
  exact Subobject.top_factors _

/-- Compact Hausdorff probes detect the order of arbitrary subobjects. -/
theorem subobject_le_of_probes {S T : Subobject X}
    (h : ∀ (K : CompHaus.{u}) (f : obj K ⟶ X), S.Factors f → T.Factors f) : S ≤ T :=
  Subobject.le_of_factors (factors_of_probes T S.arrow
    fun K g ↦ h K _ (Subobject.factors_comp_arrow g))

/-- Compact Hausdorff probes detect equality of arbitrary subobjects. -/
theorem subobject_eq_of_probes {S T : Subobject X}
    (h : ∀ (K : CompHaus.{u}) (f : obj K ⟶ X), S.Factors f ↔ T.Factors f) : S = T :=
  le_antisymm (subobject_le_of_probes fun K f ↦ (h K f).mp)
    (subobject_le_of_probes fun K f ↦ (h K f).mpr)

/-- The condensed subobject obtained by including an entire subspace. -/
def subspace {A : Type u} [TopologicalSpace A] (U : Set A) : Subobject (obj A) :=
  @Subobject.mk _ _ _ _ _
    ((mono_map_iff (⟨Subtype.val, continuous_subtypeVal⟩ : C(U, A))).mpr Subtype.val_injective)

/-- On the condensed set of a space a subset gives the condensation of its subspace. -/
theorem pointSubobject_obj {A : Type u} [TopologicalSpace A]
    (U : Set (condensedSetToTopCat.obj (obj A))) :
    pointSubobject U = subspace (point ⁻¹' U) := by
  let V : Set A := point ⁻¹' U
  let i : C(V, A) := ⟨Subtype.val, continuous_subtypeVal⟩
  apply subobject_eq_of_probes
  intro L g
  rw [factors_probe_iff]
  obtain ⟨k, rfl⟩ := map_surjective L A g
  change (∀ l, k l ∈ V) ↔ ∃ h : obj L ⟶ obj V, h ≫ map i = map k
  constructor
  · intro h
    exact ⟨map (⟨fun l ↦ ⟨k l, h l⟩, k.continuous.subtype_mk _⟩ : C(L, V)), rfl⟩
  · rintro ⟨h, hh⟩
    obtain ⟨q, rfl⟩ := map_surjective L V h
    rw [← map_comp] at hh
    rw [← (map_bijective L A).injective hh]
    exact fun l ↦ (q l).property

/-- Pulling back along a probe recovers the full condensation of the inverse image. -/
theorem pullback_probe {K : CompHaus.{u}} (f : obj K ⟶ X)
    (U : Set (condensedSetToTopCat.obj X)) :
    (Subobject.pullback f).obj (pointSubobject U) = subspace (probePoints f ⁻¹' U) := by
  rw [pullback_pointSubobject, pointSubobject_obj]
  rfl

/-- Condensed inclusions of subspaces have the same order as the subspaces. -/
theorem subspace_le_iff {A : Type u} [TopologicalSpace A] (U V : Set A) :
    subspace U ≤ subspace V ↔ U ⊆ V := by
  have h (W : Set A) : pointSubobject ((pointEquiv A).symm ⁻¹' W) = subspace W := by
    rw [pointSubobject_obj]
    exact congrArg subspace (Set.ext fun a ↦ by
      change (pointEquiv A).symm (pointEquiv A a) ∈ W ↔ a ∈ W
      rw [Equiv.symm_apply_apply])
  rw [← h U, ← h V, pointSubobject_le_iff]
  exact Set.preimage_subset_preimage_iff (fun a _ ↦ (pointEquiv A).symm.surjective a)

/-- The condition on pullbacks specifies at most one subobject. -/
theorem eq_pointSubobject_of_pullback (S : Subobject X)
    (U : Set (condensedSetToTopCat.obj X))
    (h : ∀ (K : CompHaus.{u}) (f : obj K ⟶ X),
      (Subobject.pullback f).obj S = subspace (probePoints f ⁻¹' U)) :
    S = pointSubobject U := by
  apply subobject_eq_of_probes
  intro K f
  rw [← Category.id_comp f, ← factors_pullback_iff, ← factors_pullback_iff, h, pullback_probe]

/-- Openness of the point subset is exactly openness on each probe. -/
theorem isOpen_iff_probes (U : Set (condensedSetToTopCat.obj X)) :
    IsOpen U ↔ ∀ (K : CompHaus.{u}) (f : obj K ⟶ X), IsOpen (probePoints f ⁻¹' U) := by
  change IsOpen (X := Σ i : (K : CompHaus.{u}) × X.obj.obj (op K), i.fst)
    {p | X.obj.map ((CompHaus.of PUnit.{u + 1}).const p.2).op p.1.2 ∈ U} ↔ _
  rw [isOpen_sigma_iff]
  constructor
  · intro h K f
    obtain ⟨x, rfl⟩ := (homEquiv K X).symm.surjective f
    exact h ⟨K, x⟩
  · rintro h ⟨K, x⟩
    exact h K (ofSection K X x)

/-- Closedness of the point subset is exactly closedness on each probe. -/
theorem isClosed_iff_probes (U : Set (condensedSetToTopCat.obj X)) :
    IsClosed U ↔ ∀ (K : CompHaus.{u}) (f : obj K ⟶ X), IsClosed (probePoints f ⁻¹' U) := by
  simp only [← isOpen_compl_iff, isOpen_iff_probes Uᶜ, Set.preimage_compl]

/-- A space gives the frame of opens of its Kelleyfication. -/
def opensRecovery (A : Type u) [TopologicalSpace A] :
    Opens (condensedSetToTopCat.obj (obj A)) ≃o Opens (Kelleyfication A) :=
  (recovery A).opensCongr

end TopologyByExample.CondensedTopology.Ordinary
