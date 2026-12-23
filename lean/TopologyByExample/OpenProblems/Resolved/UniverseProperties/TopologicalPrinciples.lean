/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.OpenProblems.Resolved.UniverseProperties.Definitions
public import TopologyByExample.OpenProblems.Resolved.LindelofCones.Uniformisation
public import TopologyByExample.Theorems.CountableSpread
public import TopologyByExample.Theorems.SparseTwin012
public import TopologyByExample.Theorems.SparseTwin007
import TopologyByExample.Theorems.CompactTestTightness
import TopologyByExample.Theorems.LeafBundle027

/-!
# Topological properties of universes: further principles

Principles which decide some of the topological properties, stated for topological spaces or for
functions on the countable ordinals, with the short implications between them. The names are the
codes in `notes/forcing/universe-principles.yaml`.

* `SR`: separable completely normal compacta have countable spread;
* `SZ`: countably tight compacta of countable spread are hereditarily Lindelöf (Szentmiklóssy);
* `KC`: countably tight compacta have a point of character at most `ℵ₁`;
* `Fp`: the variant of `F` for points of character at most `ℵ₁`;
* `OZ`: there is an Ostaszewski topology on the countable ordinals;
* `WS`: a weak diamond on every stationary set;
* `SU`: there is a selective `P`-point for families of size `ℵ₁`.

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver.
-/

public section

open Cardinal Filter Set TopologicalSpace Topology

namespace TopologyByExample.UniversePrinciple

open OrdinalCombinatorics UniverseProperty

/-- Every separable completely normal compact Hausdorff space has countable spread. -/
@[expose] def SR : Prop :=
  ∀ (X : Type) [TopologicalSpace X], CompactSpace X → T2Space X → SeparableSpace X →
    CompletelyNormalSpace X → CountableSpread X

/-- Every countably tight compact Hausdorff space of countable spread is hereditarily Lindelöf. -/
@[expose] def SZ : Prop :=
  ∀ (X : Type) [TopologicalSpace X], CompactSpace X → T2Space X → CountablyTightSpace X →
    CountableSpread X → HereditarilyLindelofSpace X

/-- Every nonempty countably tight compact Hausdorff space has a point of character at most
`ℵ₁`. -/
@[expose] def KC : Prop :=
  ∀ (X : Type) [TopologicalSpace X], Nonempty X → CompactSpace X → T2Space X →
    CountablyTightSpace X → ∃ (x : X) (B : Set (Set X)), (𝓝 x).HasBasis (· ∈ B) id ∧
      #B ≤ (ℵ₁ : Cardinal.{0})

/-- Every normal `T₁` space in which each point has character at most `ℵ₁` is
`ℵ₁`-collectionwise Hausdorff. -/
@[expose] def Fp : Prop :=
  ∀ (X : Type) [TopologicalSpace X], NormalSpace X → T1Space X →
    (∀ x : X, ∃ B : Set (Set X), (𝓝 x).HasBasis (· ∈ B) id ∧ #B ≤ (ℵ₁ : Cardinal.{0})) →
    ∀ D : Set X, IsClosed D → IsDiscrete D → #D ≤ (ℵ₁ : Cardinal.{0}) →
      ∃ U : D → Set X, (∀ x : D, IsOpen (U x) ∧ x.val ∈ U x) ∧
        Pairwise (fun x y ↦ Disjoint (U x) (U y))

/-- There is an Ostaszewski topology on the countable ordinals: Hausdorff, locally compact and not
compact, with all initial segments open, in which every closed set is compact or has a countable
complement. -/
@[expose] def OZ : Prop :=
  ∃ _ : TopologicalSpace OmegaOne, T2Space OmegaOne ∧ LocallyCompactSpace OmegaOne ∧
    NoncompactSpace OmegaOne ∧ (∀ a : OmegaOne, IsOpen (Iio a)) ∧
    ∀ C : Set OmegaOne, IsClosed C → IsCompact C ∨ Cᶜ.Countable

/-- For each stationary set `S` and each prediction `G` from restrictions of functions to initial
segments there is a set `A` which is predicted stationarily often in `S`, for every function. A
restriction to the ordinals below `e` is given by `e` and a function, and `G` may depend only on the
values below `e`. -/
@[expose] def WS : Prop :=
  ∀ S : Set OmegaOne, IsStationary S → ∀ G : OmegaOne → (OmegaOne → OmegaOne) → Prop,
    (∀ e r s, EqOn r s (Iio e) → (G e r ↔ G e s)) →
    ∃ A : Set OmegaOne, ∀ r : OmegaOne → OmegaOne, IsStationary {e ∈ S | e ∈ A ↔ G e r}

/-- There is a selective nonprincipal ultrafilter on the natural numbers in which every family of
at most `ℵ₁` members has a pseudointersection belonging to the ultrafilter. -/
@[expose] def SU : Prop :=
  ∃ U : Ultrafilter ℕ, (U : Filter ℕ) ≤ cofinite ∧ UltrafilterProperties.IsSelective U ∧
    ∀ F : Set (Set ℕ), #F ≤ (ℵ₁ : Cardinal.{0}) → (∀ A ∈ F, A ∈ U) →
      ∃ P ∈ U, ∀ A ∈ F, (P \ A).Finite

/-- Rule `SR => J`: a compact Hausdorff space of countable spread is countably tight. -/
theorem SR_imp_J (h : SR) : J := by
  intro X _ _ _ _ _
  have := h X inferInstance inferInstance inferInstance inferInstance
  refine CompactRadialLayers.tight_of_closed fun A hA ↦ ?_
  simpa using (hA.compact_inter isCompact_univ).isClosed

/-- Rule `SR, SZ => B`. -/
theorem SR_and_SZ_imp_B (h : SR) (hz : SZ) : B := by
  intro X _ _ _ _
  refine ⟨fun u _ ↦ ?_⟩
  let K : Set X := closure (range u)
  have hK : IsClosed K := isClosed_closure
  have : CompactSpace K := isCompact_iff_compactSpace.mp hK.isCompact
  have hsep : SeparableSpace K := by
    refine ⟨range fun n ↦ ⟨u n, subset_closure (mem_range_self n)⟩, countable_range _, fun x ↦ ?_⟩
    rw [closure_subtype, ← range_comp]
    exact x.property
  have : CompletelyNormalSpace K := IsEmbedding.subtypeVal.completelyNormalSpace
  have hs := h K inferInstance inferInstance hsep inferInstance
  have := hz K inferInstance inferInstance (SR_imp_J h K) hs
  have := SequenceLimits.compactHL (X := K)
  obtain ⟨x, -, f, hf, hx⟩ := isSeqCompact_univ (X := K)
    (x := fun n ↦ ⟨u n, subset_closure (mem_range_self n)⟩) (fun _ ↦ mem_univ _)
  exact ⟨x, mem_univ _, f, hf, (continuous_subtypeVal.tendsto x).comp hx⟩

/-- Rule `Fp => F`. -/
theorem Fp_imp_F (h : Fp) : F := by
  intro X _ hn ht hf
  refine h X hn ht fun x ↦ ?_
  obtain ⟨B, hB⟩ := (𝓝 x).exists_antitone_basis
  refine ⟨range B, ⟨fun s ↦ ?_⟩, (mk_le_aleph0_iff.mpr (countable_range B)).trans
    aleph0_lt_aleph_one.le⟩
  rw [hB.mem_iff]
  simp

end TopologyByExample.UniversePrinciple
