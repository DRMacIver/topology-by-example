/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.BoundaryGerms.Large
public import Mathlib.Topology.MetricSpace.Perfect
public import Mathlib.Topology.GDelta.MetrizableSpace
import Mathlib.Topology.Baire.CompleteMetrizable
import Mathlib.Tactic.TypeStar

/-!
# An uncountable closed set avoiding countably many frontiers

A dense Gδ in a nonempty Polish space without isolated
points is uncountable. Inside it use the perfect set theorem
to find a compact copy of Cantor space.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

open Set Function Filter Topology TopologicalSpace

namespace TopologyByExample.BoundaryGerms

namespace Coordinates

open Cardinal

variable {Y : Type*} [TopologicalSpace Y] [PolishSpace Y] [PerfectSpace Y] [Nonempty Y]

theorem avoid (F : ℕ → Set Y) (hf : ∀ n, IsClosed (F n)) :
    ∃ K : Set Y, IsClosed K ∧ ¬ K.Countable ∧ ∀ n, K ∩ F n ⊆ interior (F n) := by
  let U (n : ℕ) := (frontier (F n))ᶜ
  let W := ⋂ n, U n
  have ho (n : ℕ) : IsOpen (U n) := isClosed_frontier.isOpen_compl
  have hd : Dense W := by
    apply dense_iInter_of_isOpen ho
    intro n y
    rw [show U n = (frontier (F n))ᶜ from rfl, closure_compl, interior_frontier (hf n)]
    exact id
  have hg : IsGδ W := IsGδ.iInter_of_isOpen ho
  have hu : ¬ W.Countable := by
    intro hc
    have := hc.to_subtype
    let G (w : W) := ({w.val} : Set Y)ᶜ
    have hG (w : W) : IsOpen (G w) := isOpen_compl_singleton
    have he : Dense (⋂ w, G w) :=
      dense_iInter_of_isOpen hG fun w ↦ dense_compl_singleton _
    obtain ⟨x, hx, h⟩ := (hd.inter_of_Gδ hg (.iInter_of_isOpen hG) he).nonempty
    exact mem_iInter.mp h ⟨x, hx⟩ rfl
  have : PolishSpace W := hg.polishSpace
  have hu' : ¬ (univ : Set W).Countable := fun h ↦ hu (by
    simpa using h.image (Subtype.val : W → Y))
  obtain ⟨g, -, hc, hi⟩ := isClosed_univ.exists_nat_bool_injection_of_not_countable hu'
  let f := Subtype.val ∘ g
  have hn : ¬ (range f).Countable := by
    intro h
    have hu : (univ : Set (ℕ → Bool)).Countable :=
      (h.preimage (show Injective f from Subtype.val_injective.comp hi)).mono
        (fun x _ ↦ mem_range_self _)
    have ht := le_aleph0_iff_set_countable.mpr hu
    rw [mk_univ, cantor_size] at ht
    exact aleph0_lt_continuum.not_ge ht
  refine ⟨range f, (isCompact_range (continuous_subtypeVal.comp hc)).isClosed, hn,
    fun n ↦ ?_⟩
  rintro _ ⟨⟨z, rfl⟩, hz⟩
  by_contra h
  apply mem_iInter.mp (g z).property n
  rw [(hf n).frontier_eq]
  exact ⟨hz, h⟩

end Coordinates

end TopologyByExample.BoundaryGerms
