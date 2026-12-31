/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.CWFixedPoints.Transfer.Tower
import TopologyByExample.Theorems.CWPointedContraction
import Mathlib.Topology.Homotopy.Contractible

/-!
# Short lifted paths are accepted

At each ambient point there is a neighbourhood in which every path
lifting to a specified sphere fits into a single contractible open set
of the preceding stage.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

public noncomputable section

open Set Topology Filter
open scoped unitInterval

namespace TopologyByExample.FixedPointIndex.Tower

variable {X : Type} [TopologicalSpace X] [T2Space X] {n : ℕ} (T : Tower X n) (i : Fin n)

theorem accepts_near (x : X) :
    ∃ U ∈ 𝓝 x, ∀ p : C(I, X), range p ⊆ U →
      (∃ b : C(I, T.boundary i), ∀ t, T.wall i (b t) = p t) → T.accepts i p := by
  let Y := T.stage i.val
  by_cases hx : x ∈ range Y.incl
  · obtain ⟨y, rfl⟩ := hx
    obtain ⟨V, hv, hy, ⟨H⟩⟩ := CWComplexes.exists_pointedContraction Y.carrier y
    have hc : ContractibleSpace V :=
      (contractible_iff_id_nullhomotopic V).mpr ⟨⟨y, hy⟩,
        (show (ContinuousMap.const V (⟨y, hy⟩ : V)).Homotopic (ContinuousMap.id V) from
          ⟨⟨H.map, H.start, H.finish⟩⟩).symm⟩
    have hn : Y.incl y ∉ Y.incl '' Vᶜ := by
      rintro ⟨u, hu, he⟩
      exact hu (Y.inj he ▸ hy)
    refine ⟨(Y.incl '' Vᶜ)ᶜ,
      (Y.incl.continuous.isClosedMap _ hv.isClosed_compl).isOpen_compl.mem_nhds hn,
      fun p hp hl ↦ ⟨hl, V, hv, ?_, hc⟩⟩
    obtain ⟨b, hb⟩ := hl
    rintro _ ⟨t, rfl⟩
    exact ⟨(T.step i).wall (b t), by
      by_contra he
      exact hp (mem_range_self t) ⟨_, he, hb t⟩, hb t⟩
  refine ⟨(range Y.incl)ᶜ, (isCompact_range Y.incl.continuous).isClosed.isOpen_compl.mem_nhds hx,
    ?_⟩
  rintro p hp ⟨b, hb⟩
  exact (hp (mem_range_self 0) ⟨(T.step i).wall (b 0), hb 0⟩).elim

theorem accepts_const {x : X} (hx : x ∈ range (T.wall i)) :
    T.accepts i (ContinuousMap.const I x) := by
  obtain ⟨s, rfl⟩ := hx
  obtain ⟨U, hu, h⟩ := T.accepts_near i (T.wall i s)
  exact h _ (range_subset_iff.mpr fun _ ↦ mem_of_mem_nhds hu)
    ⟨ContinuousMap.const I s, fun _ ↦ rfl⟩

end TopologyByExample.FixedPointIndex.Tower
