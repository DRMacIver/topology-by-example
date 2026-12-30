/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.IsolatedFibres
public import TopologyByExample.Theorems.SwapsAndSeparation
public import TopologyByExample.Theorems.CompactOpenPermutations

/-!
# Invariant fibres and compact-open composition

For a test sending K into U only finitely many indices need attention.
They are the common indices of K and the complement of U. Compactness
and the KC property make this intersection compact, while the singleton
condition on nonisolated fibres makes it discrete.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

public section

open Set Filter Topology TopologicalSpace

namespace TopologyByExample.IsolatedFibres

open OpenProblems.Solutions.CompactOpenPermutations (finite_of_isolated)

variable {X : Type*} [TopologicalSpace X] {F : X → Type*} [∀ i, TopologicalSpace (F i)]

local notation "E" => IsolatedFibres F
local notation "G" => (IsolatedFibres F ≃ₜ IsolatedFibres F)
local instance : TopologicalSpace G := compactOpenHomeoTopology E

private theorem test {f : G} {K U : Set E} (hk : IsCompact K) (hu : IsOpen U)
    (h : MapsTo f K U) : ∀ᶠ g : G in 𝓝 f, MapsTo g K U := by
  have hc : Continuous (Homeomorph.toContinuousMap : G → C(E, E)) := continuous_induced_dom
  exact (hc.tendsto f).eventually (ContinuousMap.eventually_mapsTo hk hu h)

variable [∀ i, CompactSpace (F i)] [∀ i, T2Space (F i)]

/-- Control the intermediate image inside an open fibre by two compact-open tests. -/
private theorem test_at_index [T1Space X] (hf : ∀ (e : G) x, base (e x) = base x)
    {K U : Set E} (hk : IsCompact K) (hu : IsOpen U) (f g : G) (h : MapsTo (f.trans g) K U)
    (i : X) (hi : IsOpen ({i} : Set X)) :
    ∀ᶠ p : G × G in 𝓝 (f, g), ∀ x ∈ K, base x = i → p.2 (p.1 x) ∈ U := by
  let L := K ∩ (base ⁻¹' {i})
  have hl : IsCompact L := hk.inter_right (isClosed_singleton.preimage continuous_base)
  have hsub : f '' L ⊆ range (mk i : F i → E) := by
    rw [range_mk]
    rintro _ ⟨x, hx, rfl⟩
    exact (hf f x).trans hx.2
  have hm : mk i ⁻¹' (g ⁻¹' U) ∈ 𝓝ˢ (mk i ⁻¹' (f '' L)) := by
    refine ((hu.preimage g.continuous).preimage (continuous_mk i)).mem_nhdsSet.mpr ?_
    exact preimage_mono (image_subset_iff.mpr fun _ hx ↦ h hx.1)
  obtain ⟨V, hv, hv₁, hv₂⟩ := (compact_slice hi (hl.image f.continuous))
    |>.exists_isOpen_closure_subset hm
  have h₁ : MapsTo f L (mk i '' V) := by
    rw [mapsTo_iff_image_subset]
    exact (image_preimage_eq_of_subset hsub).symm.subset.trans (image_mono hv₁)
  have h₂ : MapsTo g (mk i '' closure V) U := image_subset_iff.mpr hv₂
  have ha := test hl ((openEmbedding hi).isOpenMap _ hv) h₁
  have hb := test (isClosed_closure.isCompact.image (continuous_mk i)) hu h₂
  filter_upwards [(continuous_fst.tendsto (f, g)).eventually ha,
    (continuous_snd.tendsto (f, g)).eventually hb] with p hp hq
  intro x hx he
  exact hq (image_mono subset_closure (hp ⟨hx, he⟩))

/-- If each compact Hausdorff fibre is invariant and only isolated indices
carry nontrivial fibres, the full homeomorphism group is topological. -/
theorem compactOpenHomeoGroup [CompactSpace X] [KCSpace X] [∀ i, Nonempty (F i)]
    (hs : ∀ i, ¬IsOpen ({i} : Set X) → Subsingleton (F i))
    (hf : ∀ (e : G) x, base (e x) = base x) : CompactOpenHomeoGroup E := by
  have : T1Space X := ⟨fun i ↦ KCSpace.isClosed_of_isCompact _ isCompact_singleton⟩
  have : KCSpace E := kcSpace hs
  refine ⟨?_, CompactOpenTests.continuous_symm_of_compact_kc⟩
  rw [continuous_induced_rng, continuous_iff_continuousAt]
  rintro ⟨f, g⟩
  apply ContinuousMap.tendsto_nhds_compactOpen.mpr
  intro K hk U hu h
  let S := (base '' K) ∩ (base '' Uᶜ)
  have hc : IsCompact S := (hk.image continuous_base).inter_right
    (KCSpace.isClosed_of_isCompact _ (hu.isClosed_compl.isCompact.image continuous_base))
  have ho : ∀ i ∈ S, IsOpen ({i} : Set X) := by
    rintro _ ⟨⟨x, hx, rfl⟩, z, hz, he⟩
    by_contra hi
    have he' : base (g (f x)) = base z := by rw [hf, hf, he]
    suffices g (f x) = z from hz (this ▸ show g (f x) ∈ U from h hx)
    revert he'
    generalize g (f x) = y
    rintro he'
    obtain ⟨i, a⟩ := y
    obtain ⟨j, b⟩ := z
    change i = j at he'
    subst j
    change i = base x at he
    have := hs i (he.symm ▸ hi)
    rw [Subsingleton.elim a b]
  have hh := (eventually_all_finite (finite_of_isolated hc ho)).mpr
    fun i hi ↦ test_at_index hf hk hu f g h i (ho i hi)
  filter_upwards [hh] with p hp
  intro x hx
  change p.2 (p.1 x) ∈ U
  by_contra hn
  have hmem : base x ∈ S := ⟨mem_image_of_mem _ hx, _, hn, by rw [hf, hf]⟩
  exact hn (hp _ hmem x hx rfl)

end TopologyByExample.IsolatedFibres
