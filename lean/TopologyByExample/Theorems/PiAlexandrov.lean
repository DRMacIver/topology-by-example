/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.AlexandrovDSpaceScattered
public import TopologyByExample.Theorems.CoherentTotallyDisconnected
public import TopologyByExample.Theorems.Door
public import TopologyByExample.Theorems.DomainTheoryCore
public import TopologyByExample.Theorems.LocalProperties
public import TopologyByExample.Theorems.Networks

/-!
# Local finiteness and chain conditions on open sets

Artinian spaces supply minimal open sets meeting a given subspace. In a quasi-sober
Noetherian Alexandrov space one can remove the indistinguishability class of a generic
point and use induction on closed subsets.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver,
who reviews it and is responsible for it.
-/

public section

open Set Topology TopologicalSpace Filter

namespace TopologyByExample

variable {X : Type*} [TopologicalSpace X]

/-- Each nonempty subspace meets a finite open scattered subspace. -/
theorem LocallyFiniteSpace.scattered [LocallyFiniteSpace X] [T0Space X] : ScatteredSpace X := by
  refine scatteredSpace_iff_exists_isolated.mpr fun s hs ↦ ?_
  obtain ⟨x, hx⟩ := hs
  obtain ⟨K, hk, hf⟩ := LocallyFiniteSpace.out x
  have : Finite (interior K) := hf.subset interior_subset
  exact ScatteredSpace.exists_isolated_of_isOpenEmbedding isOpen_interior.isOpenEmbedding_subtypeVal
    ⟨x, hx, ⟨⟨x, mem_interior_iff_mem_nhds.mpr hk⟩, rfl⟩⟩

/-- The singleton network is locally finite. -/
theorem LocallyFiniteSpace.network [LocallyFiniteSpace X] : SigmaLocallyFiniteNetwork X := by
  let B := range (fun x : X ↦ ({x} : Set X))
  refine ⟨fun _ ↦ B, fun x U _ hx ↦
    ⟨{x}, mem_iUnion.mpr ⟨0, mem_range_self x⟩, rfl, singleton_subset_iff.mpr hx⟩, ?_⟩
  intro n x
  obtain ⟨K, hk, hf⟩ := LocallyFiniteSpace.out x
  refine ⟨K, hk, ((hf.image (fun x ↦ ({x} : Set X))).preimage
    Subtype.val_injective.injOn).subset ?_⟩
  rintro ⟨_, y, rfl⟩ ⟨z, rfl, hz⟩
  exact mem_image_of_mem _ hz

/-- A minimal open set meeting an irreducible set meets it only in generic points. -/
theorem ArtinianSpace.quasiSober [h : ArtinianSpace X] : QuasiSober X where
  sober {S} hs hc := by
    obtain ⟨U, ⟨x, hxs, hx⟩, hm⟩ := h.exists_minimal {U : Opens X | (S ∩ (U : Set X)).Nonempty}
      ⟨⊤, hs.1.mono (subset_inter subset_rfl (subset_univ _))⟩
    refine ⟨x, Subset.antisymm (closure_minimal (singleton_subset_iff.mpr hxs) hc) ?_⟩
    intro y hy
    refine mem_closure_iff.mpr fun V hv hyv ↦ ?_
    have hi := hs.2 _ _ U.isOpen hv ⟨x, hxs, hx⟩ ⟨y, hy, hyv⟩
    have hle : U ≤ U ⊓ ⟨V, hv⟩ := hm hi inf_le_left
    exact ⟨x, (hle hx).2, rfl⟩

/-- The complement of a dispersion point is a finite dense set in itself. -/
theorem ArtinianSpace.finite_of_dispersion [ArtinianSpace X] [HasDispersionPoint X] : Finite X := by
  obtain ⟨p, hp⟩ := HasDispersionPoint.exists_point (X := X)
  let S := ({p}ᶜ : Set X)
  have : TotallyDisconnectedSpace S := totallyDisconnectedSpace_subtype_iff.mpr hp
  have : T1Space S := CoherentTotallyDisconnected.t1Space_of_totallyDisconnectedSpace
  obtain ⟨F, hf, hfin, hd⟩ := ArtinianSpace.finite_dense S
  have hs : S ⊆ F := by
    intro y hy
    have hy' : (⟨y, hy⟩ : S) ∈ closure (Subtype.val ⁻¹' F : Set S) := by
      apply closure_subtype.mpr
      rw [image_preimage_eq_of_subset (by simpa using hf : F ⊆ range (Subtype.val : S → X))]
      exact hd hy
    rw [(hfin.preimage Subtype.val_injective.injOn).isClosed.closure_eq] at hy'
    exact hy'
  apply finite_univ_iff.mp
  exact (hfin.insert p).subset (by unfold S at hs; grind)

/-- Sober Alexandrov spaces are scattered by maximality in the specialisation order. -/
theorem scattered_of_sober_alexandrov [SoberSpace X] [AlexandrovDiscrete X] :
    ScatteredSpace X := by
  have : WellFilteredSpace X := wellFilteredSpace_of_soberSpace
  have : DSpace X := dSpace_of_wellFilteredSpace
  exact AlexandrovDSpace.scatteredSpace_of_alexandrov_dSpace

private theorem finite_classes [QuasiSober X] [AlexandrovDiscrete X] [NoetherianSpace X]
    (s : Closeds X) : (SeparationQuotient.mk '' (s : Set X)).Finite := by
  apply wellFounded_lt.induction s
  intro t ih
  by_cases hn : (t : Set X).Nonempty
  · by_cases hir : IsPreirreducible (t : Set X)
    · obtain ⟨x, hx⟩ := QuasiSober.sober ⟨hn, hir⟩ t.isClosed
      let d : Closeds X := ⟨(t : Set X) \ nhdsKer {x}, t.isClosed.sdiff isOpen_nhdsKer⟩
      have hlt : d < t := lt_of_le_not_ge sdiff_subset fun h ↦
        (show x ∈ (d : Set X) from h hx.mem).2 (subset_nhdsKer rfl)
      refine ((ih d hlt).insert (SeparationQuotient.mk x)).subset ?_
      rintro _ ⟨y, hy, rfl⟩
      by_cases h : y ∈ nhdsKer {x}
      · exact .inl (SeparationQuotient.mk_eq_mk.mpr
          ((mem_nhdsKer_singleton.mp h).antisymm ((isGenericPoint_iff_specializes.mp hx y).mpr hy)))
      exact .inr (mem_image_of_mem _ (show y ∈ (d : Set X) from ⟨hy, h⟩))
    · simp only [isPreirreducible_iff_isClosed_union_isClosed, not_forall, not_or] at hir
      obtain ⟨a, b, ha, hb, hc, hna, hnb⟩ := hir
      have h₁ := ih (t ⊓ ⟨a, ha⟩) (inf_lt_left.mpr hna)
      have h₂ := ih (t ⊓ ⟨b, hb⟩) (inf_lt_left.mpr hnb)
      refine (h₁.union h₂).subset ?_
      rintro _ ⟨x, hx, rfl⟩
      exact (hc hx).imp (fun h ↦ ⟨x, ⟨hx, h⟩, rfl⟩) (fun h ↦ ⟨x, ⟨hx, h⟩, rfl⟩)
  · rw [not_nonempty_iff_eq_empty.mp hn, image_empty]
    exact finite_empty

/-- Noetherian induction gives only finitely many distinguishable points and hence opens. -/
theorem finite_opens_of_quasiSober_alexandrov_noetherian [QuasiSober X] [AlexandrovDiscrete X]
    [NoetherianSpace X] : Finite (Opens X) := by
  have h : (Set.univ : Set (SeparationQuotient X)).Finite := by
    simpa [SeparationQuotient.surjective_mk.range_eq] using finite_classes (⊤ : Closeds X)
  have : Finite (SeparationQuotient X) := finite_univ_iff.mp h
  apply Finite.of_injective (fun U : Opens X ↦ SeparationQuotient.mk '' (U : Set X))
  intro U V he
  ext x
  change SeparationQuotient.mk '' (U : Set X) = SeparationQuotient.mk '' (V : Set X) at he
  constructor
  · intro hx
    obtain ⟨y, hy, hyx⟩ :=
      he ▸ (mem_image_of_mem SeparationQuotient.mk (show x ∈ (U : Set X) from hx))
    exact ((SeparationQuotient.mk_eq_mk.mp hyx).mem_open_iff V.isOpen).mp hy
  · intro hx
    obtain ⟨y, hy, hyx⟩ :=
      he.symm ▸ (mem_image_of_mem SeparationQuotient.mk (show x ∈ (V : Set X) from hx))
    exact ((SeparationQuotient.mk_eq_mk.mp hyx).mem_open_iff U.isOpen).mp hy

end TopologyByExample
