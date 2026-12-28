/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Operators.KatetovCozero
public import TopologyByExample.Theorems.MoreCompressions
import TopologyByExample.Theorems.WeaklyLindelofIsolated
import TopologyByExample.Theorems.AlmostLindelof
import Mathlib.Topology.MetricSpace.PiNat

/-!
# Gδ diagonals in Katětov extensions

An extension to a compact metrizable target is locally injective if
the original map is injective. Local injectivity suffices to pull a
Gδ diagonal back to the domain. In the discrete case the exact
threshold comes from the isolated points of the extension.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

public section

open Set Function Topology TopologicalSpace
open Cardinal hiding univ
open scoped unitInterval

namespace TopologyByExample

variable {X Y : Type*} [τ : TopologicalSpace X] [TopologicalSpace Y]

/-- Local injectivity suffices to pull back a Gδ diagonal. -/
theorem gdeltaDiagonal_of_local_injection {f : X → Y} (hf : Continuous f)
    (hi : ∀ x, ∃ U, IsOpen U ∧ x ∈ U ∧ InjOn f U) (hg : IsGδ (diagonal Y)) :
    IsGδ (diagonal X) := by
  choose U ho hx hu using hi
  have he : diagonal X = (⋃ x, U x ×ˢ U x) ∩ Prod.map f f ⁻¹' diagonal Y := by
    ext ⟨x, y⟩
    refine ⟨fun (e : x = y) ↦ ?_, fun h ↦ ?_⟩
    · subst y
      exact ⟨mem_iUnion.mpr ⟨x, hx x, hx x⟩, rfl⟩
    obtain ⟨z, ha, hb⟩ := mem_iUnion.mp h.1
    exact hu z ha hb h.2
  rw [he]
  exact (isOpen_iUnion fun x ↦ (ho x).prod (ho x)).isGδ.inter
    (hg.preimage (hf.prodMap hf))

namespace KatetovExtension

/-- Restrict a diagonal presentation to the original copy. -/
theorem reflect_gdeltaDiagonal (h : IsGδ (diagonal (KatetovExtension X))) :
    IsGδ (diagonal X) := by
  have he : Prod.map base base ⁻¹' diagonal (KatetovExtension X) = diagonal X :=
    Set.ext fun _ ↦ embedding.injective.eq_iff
  exact he ▸ h.preimage (embedding.continuous.prodMap embedding.continuous)

omit [TopologicalSpace Y] in
private theorem local_injection [T2Space X] {f : X → Y} (hi : Injective f)
    {g : KatetovExtension X → Y} (he : ∀ x, g (base x) = f x) (x : KatetovExtension X) :
    ∃ U, IsOpen U ∧ x ∈ U ∧ InjOn g U := by
  have hi' : InjOn g (range base) := by
    rintro _ ⟨a, rfl⟩ _ ⟨b, rfl⟩ h
    exact congrArg base (hi ((he a).symm.trans (h.trans (he b))))
  by_cases hx : x ∈ range base
  · exact ⟨_, embedding.isOpen_range, hx, hi'⟩
  let B := {y ∈ range base | g y = g x}
  have hb : B.Subsingleton := fun _ hy _ hz ↦ hi' hy.1 hz.1 (hy.2.trans hz.2.symm)
  refine ⟨_, (open_insert_range x).sdiff hb.finite.isClosed,
    ⟨mem_insert _ _, fun h ↦ hx h.1⟩, ?_⟩
  rintro y ⟨hy | hy, hn⟩ z ⟨hz | hz, hm⟩ h
  · exact (show y = x from hy).trans (Eq.symm hz)
  · exact (hm ⟨hz, h.symm.trans (congrArg g hy)⟩).elim
  · exact (hn ⟨hy, h.trans (congrArg g hz)⟩).elim
  exact hi' hy hz h

private theorem cube [MetrizableSpace X] [SeparableSpace X] :
    ∃ f : X → ℕ → I, IsEmbedding f := by
  let := metrizableSpaceMetric X
  exact Metric.PiNatEmbed.exists_embedding_to_hilbert_cube

private theorem continuous_injection (h : SeparableCompression X) :
    ∃ f : X → ℕ → I, Continuous f ∧ Injective f := by
  obtain ⟨t, ht, hm, hs⟩ := h.exists_topology
  obtain ⟨f, hf⟩ := @cube X t hm hs
  exact ⟨f, @Continuous.comp X X (ℕ → I) τ t _ id f hf.continuous
    (@continuous_id_of_le X τ t ht), hf.injective⟩

/-- A separable metrizable compression of the original space provides a
Gδ diagonal on its Katětov extension. -/
theorem gdeltaDiagonal_of_compression (h : SeparableCompression X) :
    IsGδ (diagonal (KatetovExtension X)) := by
  obtain ⟨f, hfc, hi⟩ := continuous_injection h
  have : T2Space X := .of_injective_continuous hi hfc
  obtain ⟨g, hg, he⟩ := extend_compact hfc
  exact gdeltaDiagonal_of_local_injection hg (local_injection hi he)
    isClosed_diagonal.isGδ

/-- The continuum is the exact threshold for a discrete original space. -/
theorem gdeltaDiagonal_discrete [DiscreteTopology X] :
    IsGδ (diagonal (KatetovExtension X)) ↔ #X ≤ 𝔠 := by
  refine ⟨fun h ↦ ?_, fun h ↦ gdeltaDiagonal_of_compression (.discrete h)⟩
  have : WeaklyLindelofSpace (KatetovExtension X) := quasiHClosed.almostLindelof.weaklyLindelof
  let f : X → {x : KatetovExtension X | IsOpen ({x} : Set (KatetovExtension X))} :=
    fun x ↦ ⟨base x, by
      change IsOpen ({base x} : Set (KatetovExtension X))
      simpa only [image_singleton] using embedding.isOpenMap _ (isOpen_discrete ({x} : Set X))⟩
  have hi : Injective f := fun _ _ e ↦ base.inj (congrArg Subtype.val e)
  exact (mk_le_of_injective hi).trans (WeaklyLindelofSpace.isolated_le_continuum h)

end KatetovExtension

end TopologyByExample
