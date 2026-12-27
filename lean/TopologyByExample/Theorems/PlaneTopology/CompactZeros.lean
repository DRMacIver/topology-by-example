/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.PlaneTopology.MovingZeros
public import TopologyByExample.Theorems.MovingFrontiers
public import TopologyByExample.Theorems.ClosedBoundedProjections
import Mathlib.Analysis.Analytic.IsolatedZeros
import Mathlib.LinearAlgebra.Complex.FiniteDimensional

/-!
# Continuous compact sets of zeros

A compact zero set of an entire function is finite.
In a continuous family, compact bounds on all roots over compact
parameter sets rule out the loss of roots to infinity. Persistence
of isolated zeros gives the other half of Vietoris continuity.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public section

open Filter Function Set TopologicalSpace Topology

namespace TopologyByExample

/-- An entire function with compact zero set has only finitely many zeros. -/
theorem finite_zeros_of_isCompact {f : ℂ → ℂ} (hd : Differentiable ℂ f)
    (hk : IsCompact {z | f z = 0}) : {z | f z = 0}.Finite := by
  have ha : AnalyticOnNhd ℂ f univ := fun w _ ↦ hd.analyticAt w
  obtain ⟨w, hw⟩ := (ne_univ_iff_exists_notMem _).mp hk.ne_univ
  have he := (ha.eqOn_zero_or_eventually_ne_zero_of_preconnected isPreconnected_univ).resolve_left
    fun h ↦ hw (h (mem_univ w))
  have hs : {z | f z ≠ 0} ∈ codiscreteWithin {z | f z = 0} :=
    codiscreteWithin_mono (subset_univ _) he
  exact (hk.finite_sdiff_of_mem_codiscreteWithin hs).subset fun _ hz ↦ ⟨hz, fun hn ↦ hn hz⟩

/-- Vietoris continuity of nonempty compact zero sets of a family
of entire functions when all roots over each compact parameter set
are confined to a compact set. -/
theorem continuous_nonemptyCompacts_zeros {X : Type*} [TopologicalSpace X] [T2Space X]
    [CompactlyGeneratedSpace X] {f : X → ℂ → ℂ} {Z : X → NonemptyCompacts ℂ}
    (hc : Continuous (uncurry f)) (hd : ∀ x, Differentiable ℂ (f x))
    (hz : ∀ x, ↑(Z x) = {z | f x z = 0})
    (hb : ∀ K : Set X, IsCompact K → ∃ L : Set ℂ, IsCompact L ∧ ∀ x ∈ K, ↑(Z x) ⊆ L) :
    Continuous Z := by
  have hn (x : X) : ∃ z, f x z ≠ 0 := by
    obtain ⟨z, hen⟩ := (ne_univ_iff_exists_notMem _).mp (Z x).isCompact.ne_univ
    rw [hz] at hen
    exact ⟨z, hen⟩
  apply continuous_iff_continuousAt.mpr
  intro x
  apply tendsto_nonemptyCompacts_iff.mpr
  constructor
  · intro U hu h
    let S := {a : X × ℂ | f a.1 a.2 = 0} ∩ Prod.snd ⁻¹' Uᶜ
    have hs : IsClosed S :=
      (isClosed_eq hc continuous_const).inter (hu.isClosed_compl.preimage continuous_snd)
    have he : IsClosed (Prod.fst '' S) := by
      apply isClosed_fst_image_of_compact_bounds hs
      intro K hk
      obtain ⟨L, hl, hsub⟩ := hb K hk
      refine ⟨L, hl, fun a ha hK ↦ hsub a.1 hK ?_⟩
      rw [hz]
      exact ha.1
    have hne : x ∉ Prod.fst '' S := by
      rintro ⟨⟨y, z⟩, ⟨heq, hnu⟩, rfl⟩
      exact hnu (h (by rw [hz]; exact heq))
    filter_upwards [he.isOpen_compl.mem_nhds hne] with y hy z hzy
    rw [hz] at hzy
    exact by_contra fun hnu ↦ hy ⟨(y, z), ⟨hzy, hnu⟩, rfl⟩
  · rintro U hu ⟨z, hz₀, hzu⟩
    rw [hz] at hz₀
    filter_upwards [(isOpen_setOf_exists_zero hc hd hn hu).mem_nhds ⟨z, hzu, hz₀⟩] with y hy
    obtain ⟨w, hw, he⟩ := hy
    exact ⟨w, by rw [hz]; exact he, hw⟩

end TopologyByExample
