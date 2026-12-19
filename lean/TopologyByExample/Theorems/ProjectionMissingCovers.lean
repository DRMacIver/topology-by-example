/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.ProjectionMissingTips
public import TopologyByExample.Theorems.Refinements
public import TopologyByExample.Theorems.WeaklyLindelof
public import TopologyByExample.Theorems.SparseTwin062
import TopologyByExample.Spaces.Sphere
import Mathlib.Topology.Separation.Connected

/-!
# Covers of the star with missing tips

A neighbourhood of the centre together with a compact set covers
everything except possibly tips, even with a sphere attached. This
gives finite subfamilies with dense union. Restricting one additional
set at each tip to its punctured arm gives point-finite refinements.
The tips together with finitely many points form a closed discrete
kernel for each neighbourhood assignment.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public noncomputable section

open Set Topology Filter

namespace TopologyByExample.IndependentProjection.Missing

open WedgeAt Fan Fan.Space

variable {ι X : Type} {o d : X} {s : Tag.S} [TopologicalSpace X] [T1Space X]
  [CompactSpace X] [Nontrivial X] [ConnectedSpace X]

local notation "W" => WithSphere ι o d s

private theorem core {U : Set W} (hu : IsOpen U) (hh : inr hub ∈ U) :
    ∃ K, IsCompact K ∧ Dense (U ∪ K) ∧ ∀ z, z ∈ U ∪ K ∨ z ∈ range (inr ∘ tip o d) := by
  let f (i : ι) (x : X) : W := inr (arm i x)
  have hf (i : ι) : Continuous (f i) := WedgeAt.continuous_inr.comp (continuous_arm i)
  let D := {i : ι | ¬ MapsTo (f i) {d}ᶜ U}
  have hd : D.Finite := eventually_cofinite.mp
    (((hu.preimage (WedgeAt.continuous_inr (y₀ := hub))).2 hh).2)
  let K := range (inl : Tag.S → W) ∪ ⋃ i ∈ D, range (f i)
  have hk : IsCompact K := (isCompact_range WedgeAt.continuous_inl).union
    (hd.isCompact_biUnion fun i _ ↦ isCompact_range (hf i))
  have cov (i : ι) : MapsTo (f i) {d}ᶜ (U ∪ K) := by
    intro x hx
    by_cases hi : i ∈ D
    · exact .inr (.inr (mem_iUnion₂.mpr ⟨i, hi, mem_range_self x⟩))
    exact .inl (of_not_not hi hx)
  refine ⟨K, hk, fun z ↦ ?_, fun z ↦ ?_⟩
  · rcases Tag.parts z with ⟨b, rfl⟩ | ⟨a, rfl⟩
    · exact subset_closure (.inr (.inl (mem_range_self b)))
    cases a with
    | hub => exact subset_closure (.inl hh)
    | pt i y =>
      rw [← arm_ne i y.prop]
      exact (cov i).closure (hf i) (dense_compl_singleton d y.val)
  rcases Tag.parts z with ⟨b, rfl⟩ | ⟨a, rfl⟩
  · exact .inl (.inr (.inl (mem_range_self b)))
  cases a with
  | hub => exact .inl (.inl hh)
  | pt i y =>
    rw [← arm_ne i y.prop]
    by_cases hy : y.val = d
    · exact .inr ⟨i, congrArg (f i) hy.symm⟩
    exact .inl (cov i hy)

private theorem finite_part {U : Set (Set W)} (ho : ∀ u ∈ U, IsOpen u) (hc : ⋃₀ U = univ) :
    ∃ V ⊆ U, V.Finite ∧ Dense (⋃₀ V) ∧ ∀ z, z ∈ ⋃₀ V ∨ z ∈ range (inr ∘ tip o d) := by
  obtain ⟨u, hu, hh⟩ := mem_sUnion.mp (hc.ge (mem_univ (inr hub)))
  obtain ⟨K, hk, hd, he⟩ := core (ho u hu) hh
  obtain ⟨V, hs, hv, h⟩ := hk.elim_finite_subcover_image (c := id) ho
    (by simp only [id, ← sUnion_eq_biUnion, hc, subset_univ])
  simp only [id, ← sUnion_eq_biUnion] at h
  refine ⟨insert u V, insert_subset hu hs, hv.insert _, ?_⟩
  rw [sUnion_insert]
  have hsub := union_subset_union (Subset.rfl (s := u)) h
  exact ⟨hd.mono hsub, fun z ↦ (he z).imp_left (@hsub z)⟩

theorem weak : WeaklyLindelofSpace W := by
  constructor
  intro U ho hc
  obtain ⟨V, hs, hv, hd, _⟩ := finite_part ho hc
  exact ⟨V, hs, hv.countable, hd⟩

theorem metaLindelof (hd : d ≠ o) : MetaLindelofSpace W := by
  constructor
  intro U ho hc
  obtain ⟨V, hs, hv, _, he⟩ := finite_part ho hc
  have h (i : ι) : ∃ u ∈ U, (inr (tip o d i) : W) ∈ u :=
    mem_sUnion.mp (hc.ge (mem_univ _))
  choose u hu ht using h
  let p (i : ι) : Set W := inr '' range (pt i)
  have hp (i : ι) : IsOpen (p i) := isOpen_image_inr_of_notMem (open_punctured_arm _)
    (by simp)
  let B (i : ι) := u i ∩ p i
  refine ⟨fun _ ↦ V ∪ range B, fun _ ↦ ⟨?_, ?_, ?_⟩, fun z ↦ ?_⟩
  · rintro b (hb | ⟨i, rfl⟩)
    · exact ho b (hs hb)
    exact (ho _ (hu i)).inter (hp i)
  · refine eq_univ_of_forall fun z ↦ ?_
    rcases he z with hz | ⟨i, rfl⟩
    · exact sUnion_mono subset_union_left hz
    exact mem_sUnion.mpr ⟨_, .inr (mem_range_self i), ht i,
      tip o d i, ⟨⟨d, hd⟩, (arm_ne i hd).symm⟩, rfl⟩
  · rintro b (hb | ⟨i, rfl⟩)
    · exact ⟨b, hs hb, Subset.rfl⟩
    exact ⟨_, hu i, inter_subset_left⟩
  have ht' : {b ∈ range B | z ∈ b}.Subsingleton := by
    rintro b ⟨⟨i, rfl⟩, _, _, ⟨x, rfl⟩, hx⟩ c ⟨⟨j, rfl⟩, _, _, ⟨y, rfl⟩, hy⟩
    exact congrArg B (pt.inj (inr_injective (hx.trans hy.symm))).1
  exact (hv.countable.union ht'.countable).mono fun b h ↦
    h.1.imp_right (fun h' ↦ ⟨h', h.2⟩)

theorem kernel (hd : d ≠ o) [T1Space W] : VanDouwenDSpace W := by
  classical
  intro N hn
  let a : W := inr hub
  obtain ⟨K, hk, _, he⟩ := core (hn a).2 (hn a).1
  obtain ⟨F, hf⟩ := hk.elim_finite_subcover N (fun z ↦ (hn z).2)
    (fun z _ ↦ mem_iUnion.mpr ⟨z, (hn z).1⟩)
  let D : Set W := insert a (F : Set W)
  have hD : D.Finite := F.finite_toSet.insert _
  have emb : IsClosedEmbedding (inr : Star ι o d → W) := isClosedEmbedding_inr isClosed_singleton
  have ht : IsClosed (range (inr ∘ tip o d : ι → W)) := by
    rw [range_comp]
    exact emb.isClosed_iff_image_isClosed.mp (tips_closed hd)
  have hi : IsDiscrete (range (inr ∘ tip o d : ι → W)) := by
    rw [range_comp]
    exact (tips_discrete hd).image emb.isInducing
  refine ⟨_, hD.isClosed.union ht, hD.isDiscrete.union hi hD.isClosed ht, ?_⟩
  refine eq_univ_of_forall fun z ↦ mem_iUnion₂.mpr ?_
  rcases he z with (hz | hz) | hz
  · exact ⟨a, .inl (mem_insert _ _), hz⟩
  · obtain ⟨x, hx, hz⟩ := mem_iUnion₂.mp (hf hz)
    exact ⟨x, .inl (.inr hx), hz⟩
  exact ⟨z, .inr hz, (hn z).1⟩

end TopologyByExample.IndependentProjection.Missing
