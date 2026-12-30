/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.RudinDiagonal.Discrete
public import TopologyByExample.Theorems.RudinDiagonal.Traces
public import TopologyByExample.Spaces.RudinManifoldValues
import all TopologyByExample.Spaces.LeafBundle002

/-!
# Extent, spread and failure of submetrizability in Rudin's original manifold

These consequences use only facts proved for the existing atlas.
They do not require vertical translations.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

open Set Function Filter Topology

namespace TopologyByExample.RudinDiagonal

namespace Original

open RudinManifold RudinManifold.Panel TopologicalSpace
open scoped Cardinal

/-- Rudin's original surface has the cardinality of the continuum. -/
theorem cardinality : Cardinal.mk Space = 𝔠 := by
  let e : Space ≃ Bool × D :=
    ⟨fun z ↦ (z.below, z.pos), fun z ↦ ⟨z.1, z.2⟩, fun _ ↦ rfl, fun _ ↦ rfl⟩
  have hI : Cardinal.mk I = 𝔠 := Cardinal.mk_Ioo_real zero_lt_one
  rw [Cardinal.mk_congr e]
  simp only [D, Cardinal.mk_prod, Cardinal.lift_id, hI, Cardinal.mk_bool,
    Cardinal.continuum_mul_self, Cardinal.ofNat_mul_continuum]

theorem small : SmallIntersections (incl true) :=
  fun hs ht hd ↦ lower_inter hs ht hd

private theorem injective_lower : Injective (incl true) :=
  fun _ _ h ↦ congrArg Space.pos h

/-- Rudin's original surface has countable extent. -/
theorem extent : ∀ A : Set Space, ¬ A.Countable → ∃ x, AccPt x (𝓟 A) := by
  refine small.extent injective_lower (fun i ↦ range (run (sheet i))) chart_lindelof
    (fun d ↦ ⟨d, run_anchor d.1 d.2⟩) ?_
  rintro ⟨_ | _, d⟩
  · exact Or.inl ⟨d, rfl⟩
  exact Or.inr ⟨d, rfl⟩

/-- A continuous map to a second-countable Urysohn space can vary
on only countably many lower fibres of Rudin's manifold. -/
theorem constant_fibres {Y : Type*} [TopologicalSpace Y] [T25Space Y]
    [SecondCountableTopology Y] {f : Space → Y} (hf : Continuous f) :
    {x : I | ∃ y z : I, f (incl true (x, y)) ≠ f (incl true (x, z))}.Countable :=
  small.constant hf

/-- Rudin's original surface has no coarser metrizable topology. -/
theorem not_submetrizable : ¬ SubmetrizableSpace Space := by
  have := RudinManifold.separable
  exact small.no_metric injective_lower

private theorem inherited : Inherited (fun a ↦ (chart a).p) := by
  intro a x hx hn
  obtain ⟨b, hb, _, he⟩ := (chart_spec a).2 x hx hn
  refine ⟨b, hb, ?_⟩
  change ((chart a).p x).1 = true at hx
  rw [he.eq_of_nhds] at hx
  exact hx

/-- A discrete subset of Rudin's manifold of size continuum. -/
theorem discrete_subset : ∃ A : Set Space, IsDiscrete A ∧ Cardinal.mk A = 𝔠 := by
  refine large_discrete inherited (fun x ↦ incl true (x, mid))
    (fun _ _ h ↦ congrArg (fun z ↦ z.pos.1) h) fun a ↦ ?_
  exact ⟨_, (embedding_run (some a)).isOpen_range, ⟨_, run_anchor a mid⟩,
    fun _ h ↦ supports_mid h⟩

theorem not_countable_spread : ¬ CountableSpread Space := no_spread discrete_subset

theorem not_completely_normal : ¬ CompletelyNormalSpace Space := by
  have := RudinManifold.separable
  exact no_complete discrete_subset

end Original

end TopologyByExample.RudinDiagonal
