/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.AlphaProperties
public import TopologyByExample.Theorems.CpFan
import all TopologyByExample.Theorems.AlphaProperties

/-!
# Transferring selection by matching neighbourhoods on countable sets

Suppose every countable subspace of X has an injection into Y inducing
the correct neighbourhood filter at a prescribed point. The injection
may depend on the point. This suffices to transfer all five α-properties
from Y to X, and both fan tightness properties if X is countably tight.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public section

open Set Filter Topology Function

namespace TopologyByExample.Alpha

variable {X Y : Type*} [TopologicalSpace X] [TopologicalSpace Y]

/-- Preserve the neighbourhoods of one chosen point of each countable subspace. -/
@[expose] def CountableTraces (X Y : Type*) [TopologicalSpace X] [TopologicalSpace Y] : Prop :=
  ∀ S : Set X, S.Countable → ∀ x : S, ∃ f : S → Y,
    Injective f ∧ 𝓝 x = comap f (𝓝 (f x))

private theorem trace_convergence {T : Type*} [TopologicalSpace T] {x : T} {f : T → Y}
    (hi : Injective f) (hf : 𝓝 x = comap f (𝓝 (f x))) {A : Set T} :
    Converges (f x) (f '' A) ↔ Converges x A := by
  constructor
  · intro h U hu
    rw [hf] at hu
    obtain ⟨V, hv, hsub⟩ := mem_comap.mp hu
    exact ((h V hv).preimage hi.injOn).subset fun z hz ↦
      ⟨mem_image_of_mem _ hz.1, fun h' ↦ hz.2 (hsub h')⟩
  intro h V hv
  have hm : f ⁻¹' V ∈ 𝓝 x := hf.symm ▸ preimage_mem_comap hv
  refine ((h _ hm).image f).subset ?_
  rintro _ ⟨⟨z, hz, rfl⟩, hn⟩
  exact ⟨z, ⟨hz, hn⟩, rfl⟩

/-- All five properties depend only on these traces. -/
theorem CountableTraces.alpha (h : CountableTraces X Y) {k : Kind} (hy : Space k Y) :
    Space k X := by
  constructor
  intro x s hs hd
  let S := insert x (⋃ n, s n)
  let p : S := ⟨x, mem_insert _ _⟩
  obtain ⟨f, hi, hf⟩ := h S ((countable_iUnion fun n ↦ (hs n).1).insert x) p
  let v : S → X := Subtype.val
  have hv : Injective v := Subtype.val_injective
  let A n := v ⁻¹' s n
  have he n : v '' A n = s n := image_preimage_eq_of_subset fun z hz ↦
    ⟨⟨z, mem_insert_of_mem _ (mem_iUnion.mpr ⟨n, hz⟩)⟩, rfl⟩
  have ht n : Converges p (A n) := (trace_convergence hv nhds_subtype_eq_comap).mp
    (by rw [he]; exact (hs n).2.2)
  obtain ⟨B, hb, hc, hinf, ht', hk⟩ := hy.out (f p) (fun n ↦ f '' A n)
    (fun n ↦ ⟨((hs n).1.preimage hv).image f,
      Set.Infinite.image hi.injOn (Set.Infinite.of_image v (by rw [he]; exact (hs n).2.1)),
      (trace_convergence hi hf).mpr (ht n)⟩)
    (fun e _ _ hn ↦ disjoint_image_of_injective hi ((hd e hn).preimage v))
  rw [← image_iUnion] at hb
  have he' := image_preimage_eq_of_subset (hb.trans (image_subset_range _ _))
  have hl : f ⁻¹' B ⊆ ⋃ n, A n := (image_subset_image_iff hi).mp (by rwa [he'])
  refine ⟨v '' (f ⁻¹' B), ?_, (hc.preimage hi).image _,
    (Set.Infinite.of_image f (by rwa [he'])).image hv.injOn, ?_, ?_⟩
  · simpa only [image_iUnion, he] using image_mono (f := v) hl
  · exact (trace_convergence hv (x := p) nhds_subtype_eq_comap).mpr
      ((trace_convergence hi hf).mp (by rwa [he']))
  have hA : Captures A (f ⁻¹' B) k := captures_image hi (by rwa [he'])
  have hB : Captures (fun n ↦ v '' A n) (v '' (f ⁻¹' B)) k := by
    cases k <;> simpa only [Captures, ← image_sdiff hv, ← image_inter hv,
      finite_image_iff hv.injOn, infinite_image_iff hv.injOn, image_nonempty] using hA
  simpa only [he] using hB

/-- Countable tightness lets us put witnesses for all the rows into
one countable set before transferring either fan tightness property. -/
theorem CountableTraces.fan [CountablyTightSpace X] (h : CountableTraces X Y)
    {k : CoverGames.Size} (hy : FanTightness k Y) : FanTightness k X := by
  constructor
  intro x A ha
  choose B hb hc hB using fun n ↦ CountablyTightSpace.out (A n) x (ha n)
  let S := insert x (⋃ n, B n)
  let p : S := ⟨x, mem_insert _ _⟩
  obtain ⟨f, -, hf⟩ := h S ((countable_iUnion hc).insert x) p
  let C (n : ℕ) := (Subtype.val : S → X) ⁻¹' B n
  have hC (n : ℕ) : p ∈ closure (C n) := by
    rw [IsEmbedding.subtypeVal.closure_eq_preimage_closure_image, mem_preimage]
    refine closure_mono ?_ (hB n)
    exact fun z hz ↦ ⟨⟨z, mem_insert_of_mem _ (mem_iUnion.mpr ⟨n, hz⟩)⟩, hz, rfl⟩
  have hcont : ContinuousAt f p := tendsto_iff_comap.mpr hf.le
  obtain ⟨E, he, hr, hp⟩ := hy.out (f p) _ fun n ↦ mem_closure_image hcont (hC n)
  choose g hg hg' using fun n (y : E n) ↦ he n y.property
  refine ⟨fun n ↦ Subtype.val '' range (g n), fun n ↦ image_subset_iff.mpr
    ((range_subset_iff.mpr (hg n)).trans (preimage_mono (hb n))),
    fun n ↦ CoverGames.Size.allows_image (CoverGames.Size.allows_range (hr n) _) _, ?_⟩
  rw [← image_iUnion]
  apply mem_closure_image continuous_subtypeVal.continuousAt (x := p)
  refine mem_closure_iff_nhds.mpr fun V hv ↦ ?_
  rw [hf] at hv
  obtain ⟨U, hu, hUV⟩ := mem_comap.mp hv
  obtain ⟨y, hy, hy'⟩ := mem_closure_iff_nhds.mp hp U hu
  obtain ⟨n, hn⟩ := mem_iUnion.mp hy'
  exact ⟨g n ⟨y, hn⟩, hUV (by rw [mem_preimage, hg']; exact hy),
    mem_iUnion.mpr ⟨n, mem_range_self _⟩⟩

end TopologyByExample.Alpha
