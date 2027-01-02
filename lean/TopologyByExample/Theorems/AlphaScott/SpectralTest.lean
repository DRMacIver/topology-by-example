/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.AlphaScott.Full
public import TopologyByExample.Theorems.AlphaInjection
import all TopologyByExample.Theorems.AlphaProductsNoethJoinLocal
import all TopologyByExample.Theorems.AlphaInjection
import all TopologyByExample.Theorems.AlphaProperties

/-!
# Spectral representations preserving all five α-properties

At each maximal point the entire local profile agrees with that in
the original compact space. Away from the maximal points even the
strongest property is automatic.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public section

open Set Filter Topology

namespace TopologyByExample.Alpha.SpectralModel

variable {X : Type*} [TopologicalSpace X] [CompactSpace X]
  {T : OmegaOne → Set X} {k : Kind} {x : X}

/-- Convergence of an image is detected in the original compact space. -/
theorem converges_image (hc : ∀ i, IsClopen (T i)) (hs : Separates T) (B : Set X) :
    Converges (encode T x) (encode T '' B) ↔ Converges x B := by
  have he := embedding hc hs
  constructor
  · intro h U hu
    rw [he.isInducing.nhds_eq_comap] at hu
    obtain ⟨V, hv, hvu⟩ := mem_comap.mp hu
    exact ((h V hv).preimage he.injective.injOn).subset fun _ hy ↦
      ⟨mem_image_of_mem _ hy.1, fun e ↦ hy.2 (hvu e)⟩
  intro h U hu
  refine ((h _ (he.continuous.continuousAt.preimage_mem_nhds hu)).image (encode T)).subset ?_
  rintro _ ⟨⟨y, hy, rfl⟩, hn⟩
  exact ⟨y, ⟨hy, hn⟩, rfl⟩

/-- A countable set converging to the image has only finitely many
points outside it. The remainder is tested by the embedding. -/
theorem converges_iff (hc : ∀ i, IsClopen (T i)) (hs : Separates T)
    {A : Set (Model T)} (ha : A.Countable) :
    Converges (encode T x) A ↔
      (A \ range (encode T)).Finite ∧ Converges x (encode T ⁻¹' A) := by
  rw [← converges_image hc hs, image_preimage_eq_inter_range]
  constructor
  · intro h
    obtain ⟨U, ho, hu, he⟩ := separates_countable hc ha
    refine ⟨(h _ (ho.mem_nhds (hu (mem_range_self x)))).subset ?_, fun V hv ↦
      (h V hv).subset fun _ hp ↦ ⟨hp.1.1, hp.2⟩⟩
    exact fun _ hp ↦ ⟨hp.1, fun e ↦ hp.2 (he ⟨hp.1, e⟩)⟩
  rintro ⟨hf, h⟩ U hu
  refine (hf.union (h U hu)).subset fun p hp ↦ ?_
  by_cases he : p ∈ range (encode T)
  · exact Or.inr ⟨⟨hp.1, he⟩, hp.2⟩
  exact Or.inl ⟨hp.1, he⟩

/-- The embedding preserves and reflects all local selection properties. -/
theorem selects_iff (hc : ∀ i, IsClopen (T i)) (hs : Separates T) :
    Selects k (encode T x) ↔ Selects k x := by
  have hi := encode_injective hs
  refine ⟨fun h ↦ h.restrict hi (converges_image hc hs), ?_⟩
  intro h s hrow hd
  have hf (n : ℕ) := (converges_iff hc hs (hrow n).1).mp (hrow n).2.2
  let t (n) := encode T ⁻¹' s n
  have ht (n) : (t n).Countable ∧ (t n).Infinite ∧ Converges x (t n) := by
    refine ⟨(hrow n).1.preimage hi, Infinite.of_image (encode T) ?_, (hf n).2⟩
    rw [show t n = encode T ⁻¹' s n from rfl, image_preimage_eq_inter_range]
    simpa only [sdiff_sdiff_right_self] using (hrow n).2.1.sdiff (hf n).1
  obtain ⟨A, ha, hA, hinf, hy, hcap⟩ := h t ht (fun hk _ _ hn ↦
    disjoint_left.mpr fun _ hx hy ↦ disjoint_left.mp (hd hk hn) hx hy)
  refine ⟨encode T '' A, image_subset_iff.mpr ?_, hA.image _, hinf.image hi.injOn,
    (converges_image hc hs A).mpr hy, capture_traces hi (fun n ↦ (hf n).1) hcap⟩
  rw [preimage_iUnion]
  exact ha

/-- The compactum and its spectral model agree on all global α-properties. -/
theorem space_iff (hc : ∀ i, IsClopen (T i)) (hs : Separates T) :
    Space k (Model T) ↔ Space k X := by
  refine ⟨fun _ ↦ of_embedding (embedding hc hs), fun h ↦ ⟨fun I ↦ ?_⟩⟩
  by_cases he : I ∈ range (encode T)
  · obtain ⟨x, rfl⟩ := he
    exact (selects_iff hc hs).mpr (h.out x)
  exact selects_of_countable (countable_away hc he)

/-- A nonempty compact space with a separating family of clopens indexed
by ω₁ embeds as the maximal points of a spectral Scott B-space with focal
point. The embedding preserves local profiles and the model preserves
global profiles. Every other point has countable character. -/
theorem compact_model [Nonempty X] (hc : ∀ i, IsClopen (T i)) (hs : Separates T) :
    SpectralSpace (Model T) ∧ T0Space (Model T) ∧ BSpace (Model T) ∧
    ScottTopologySpace (Model T) ∧ HasFocalPoint (Model T) ∧ CompactSpace (Model T) ∧
    CoherentSpace (Model T) ∧ DSpace (Model T) ∧ WellFilteredSpace (Model T) ∧
    SoberSpace (Model T) ∧ IsEmbedding (encode T) ∧
    (∀ I, I ∈ range (encode T) ↔ IsMax I) ∧
    (∀ I ∉ range (encode T), (𝓝 I).IsCountablyGenerated) ∧
    (∀ A : Set (Model T), A.Countable →
      ∃ U, IsOpen U ∧ range (encode T) ⊆ U ∧ A ∩ U ⊆ range (encode T)) ∧
    (∀ x k, Selects k (encode T x) ↔ Selects k x) ∧
    ∀ k, Space k (Model T) ↔ Space k X :=
  ⟨inferInstance, inferInstance, inferInstance, inferInstance, inferInstance,
    inferInstance, inferInstance, inferInstance, inferInstance, inferInstance,
    embedding hc hs, fun _ ↦ mem_range_iff_isMax hc hs, fun _ ↦ countable_away hc,
    fun _ ↦ separates_countable hc, fun _ _ ↦ selects_iff hc hs, fun _ ↦ space_iff hc hs⟩

end TopologyByExample.Alpha.SpectralModel
