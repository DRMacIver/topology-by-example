/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.Theorems.CountableDispersionSet
public import TopologyByExample.Theorems.PolishSpacesProperties
public import Mathlib.Topology.Homotopy.Contractible
import Mathlib.Tactic.TypeStar

/-!
# Properties inherited along embeddings, injections and retractions

* An embedding with clopen range is both a closed and an open embedding, so compactness, local
  compactness, σ-compactness and local connectedness pass from a space to every space embedded in
  it as a clopen set (`*_of_isEmbedding_isClopen_range`).
* Total path disconnectedness, being punctiform and having a countable dispersion set pass back
  along continuous injections; embeddability in the real line passes back along embeddings.
* Homeomorphisms preserve totally disconnected sets (`IsTotallyDisconnected.image_homeomorph`).
* A retract of a contractible space is contractible (`contractibleSpace_of_retract`).

This file was written by Claude Opus 5.5 (Anthropic's AI model) working under the direction of
Deklan Webster.
-/

@[expose] public section

open Set Topology

namespace TopologyByExample

universe u v

variable {X : Type u} {Y : Type v} [TopologicalSpace X] [TopologicalSpace Y] {f : X → Y}

/-- An embedding with clopen range is a closed embedding. -/
theorem isClosedEmbedding_of_isEmbedding_isClopen_range (hf : IsEmbedding f)
    (hc : IsClopen (range f)) : IsClosedEmbedding f :=
  ⟨hf, hc.isClosed⟩

/-- An embedding with clopen range is an open embedding. -/
theorem isOpenEmbedding_of_isEmbedding_isClopen_range (hf : IsEmbedding f)
    (hc : IsClopen (range f)) : IsOpenEmbedding f :=
  ⟨hf, hc.isOpen⟩

theorem compactSpace_of_isEmbedding_isClopen_range [CompactSpace Y] (hf : IsEmbedding f)
    (hc : IsClopen (range f)) : CompactSpace X :=
  (isClosedEmbedding_of_isEmbedding_isClopen_range hf hc).compactSpace

theorem locallyCompactSpace_of_isEmbedding_isClopen_range [LocallyCompactSpace Y]
    (hf : IsEmbedding f) (hc : IsClopen (range f)) : LocallyCompactSpace X :=
  (isClosedEmbedding_of_isEmbedding_isClopen_range hf hc).locallyCompactSpace

theorem sigmaCompactSpace_of_isEmbedding_isClopen_range [SigmaCompactSpace Y]
    (hf : IsEmbedding f) (hc : IsClopen (range f)) : SigmaCompactSpace X :=
  (isClosedEmbedding_of_isEmbedding_isClopen_range hf hc).sigmaCompactSpace

theorem locallyConnectedSpace_of_isEmbedding_isClopen_range [LocallyConnectedSpace Y]
    (hf : IsEmbedding f) (hc : IsClopen (range f)) : LocallyConnectedSpace X :=
  (isOpenEmbedding_of_isEmbedding_isClopen_range hf hc).locallyConnectedSpace

/-- A space with a continuous injection into a totally path disconnected space is totally path
disconnected. -/
theorem totallyPathDisconnectedSpace_of_injective [TotallyPathDisconnectedSpace Y]
    (hinj : Function.Injective f) (hf : Continuous f) : TotallyPathDisconnectedSpace X :=
  ⟨fun _ _ hxy ↦ hinj (TotallyPathDisconnectedSpace.eq_of_joined _ _ (hxy.map hf))⟩

/-- A space with a continuous injection into a punctiform space is punctiform. -/
theorem punctiformSpace_of_injective [PunctiformSpace Y] (hinj : Function.Injective f)
    (hf : Continuous f) : PunctiformSpace X :=
  ⟨fun K hK hKc ↦
    ((PunctiformSpace.out (f '' K) (hK.image hf) (hKc.image f hf.continuousOn)).preimage
      hinj).anti (subset_preimage_image f K)⟩

/-- A space with a continuous injection into a space with a countable dispersion set has one. -/
theorem hasCountableDispersionSet_of_injective [HasCountableDispersionSet Y]
    (hinj : Function.Injective f) (hf : Continuous f) : HasCountableDispersionSet X := by
  obtain ⟨D, hD, hDtd⟩ := HasCountableDispersionSet.exists_set (X := Y)
  refine ⟨⟨f ⁻¹' D, hD.preimage hinj, fun s hs hsc x hx y hy ↦ hinj ?_⟩⟩
  refine hDtd (f '' s) ?_ (hsc.image f hf.continuousOn) (mem_image_of_mem f hx)
    (mem_image_of_mem f hy)
  rintro _ ⟨z, hz, rfl⟩
  exact hs hz

/-- A space embedding into a space that embeds in the real line embeds in the real line. -/
theorem embeddableInRealLine_of_isEmbedding [EmbeddableInRealLine Y] (hf : IsEmbedding f) :
    EmbeddableInRealLine X := by
  obtain ⟨g, hg⟩ := EmbeddableInRealLine.out (X := Y)
  exact ⟨⟨g ∘ f, hg.comp hf⟩⟩

/-- The image of a totally disconnected set under a homeomorphism is totally disconnected. -/
theorem _root_.IsTotallyDisconnected.image_homeomorph {s : Set X} (hs : IsTotallyDisconnected s)
    (φ : X ≃ₜ X) : IsTotallyDisconnected (φ '' s) := by
  intro t hts ht
  have hpre : φ.symm '' t ⊆ s := by
    rintro _ ⟨y, hy, rfl⟩
    obtain ⟨x, hx, rfl⟩ := hts hy
    simpa using hx
  have := (hs _ hpre (ht.image _ φ.symm.continuous.continuousOn)).image φ
  simpa [Set.image_image] using this

/-- A retract of a contractible space is contractible. -/
theorem contractibleSpace_of_retract {X Y : Type*} [TopologicalSpace X] [TopologicalSpace Y]
    [ContractibleSpace Y] (i : C(X, Y)) (r : C(Y, X)) (hri : ∀ x, r (i x) = x) :
    ContractibleSpace X := by
  obtain ⟨y₀, ⟨H⟩⟩ := id_nullhomotopic Y
  refine (contractible_iff_id_nullhomotopic X).2 ⟨r y₀, ⟨?_⟩⟩
  exact
    { toFun := fun p ↦ r (H (p.1, i p.2))
      continuous_toFun := r.continuous.comp
        (H.continuous.comp (continuous_fst.prodMk (i.continuous.comp continuous_snd)))
      map_zero_left := fun x ↦ by simp [hri]
      map_one_left := fun x ↦ by simp }

end TopologyByExample
