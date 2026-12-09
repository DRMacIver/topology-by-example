/-
Copyright (c) 2026 Lucas Wiman. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Lucas Wiman
-/
module

public import Mathlib.Topology.Baire.Lemmas
public import Mathlib.Topology.Constructions
public import Mathlib.Topology.Baire.CompleteMetrizable

/-!
# Two transfer lemmas for the Baire property

* `baireSpace_of_pi_embedding`: let `e : Z → T` be continuous with open range, and suppose that
  every nonempty open subset of `Z` contains a nonempty set of the form `e ⁻¹' W` with `W` open.
  If `T` is a Baire space, then so is `Z`.
* `baireSpace_of_forall_isOpenMap`: a space in which every point lies in the range of a
  continuous open map from a Baire space is a Baire space.

Both are standard elementary facts, proved here directly from the definition of a Baire space.

This file was written by Claude (Anthropic's AI model) working under the direction of
Lucas Wiman (lucaswiman).
-/

@[expose] public section

open Set

namespace TopologyByExample.OpenProblems.Solutions.WijsmanBaire

/-- Let `e : Z → T` be continuous with open range, such that every nonempty open subset of `Z`
contains a nonempty preimage `e ⁻¹' W` of an open set `W`. If `T` is a Baire space, so is `Z`. -/
theorem baireSpace_of_pi_embedding {Z T : Type*} [TopologicalSpace Z] [TopologicalSpace T]
    [BaireSpace T] (e : Z → T) (he : Continuous e) (hr : IsOpen (range e))
    (hpi : ∀ U : Set Z, IsOpen U → U.Nonempty →
      ∃ W : Set T, IsOpen W ∧ (e ⁻¹' W).Nonempty ∧ e ⁻¹' W ⊆ U) :
    BaireSpace Z := by
  refine ⟨fun G hGo hGd => ?_⟩
  -- the sets `H n` are open and dense in `T`
  let H : ℕ → Set T := fun n =>
    (⋃₀ {W : Set T | IsOpen W ∧ e ⁻¹' W ⊆ G n}) ∪ (closure (range e))ᶜ
  have hHo : ∀ n, IsOpen (H n) := fun n =>
    (isOpen_sUnion fun W (hW : IsOpen W ∧ e ⁻¹' W ⊆ G n) => hW.1).union
      isClosed_closure.isOpen_compl
  have hHd : ∀ n, Dense (H n) := by
    intro n
    rw [dense_iff_inter_open]
    intro V hVo ⟨v, hv⟩
    by_cases hvc : v ∈ closure (range e)
    · obtain ⟨_, hzV, z, rfl⟩ := mem_closure_iff.1 hvc V hVo hv
      have hUo : IsOpen (e ⁻¹' V ∩ G n) := (hVo.preimage he).inter (hGo n)
      obtain ⟨W, hWo, hWne, hWsub⟩ :=
        hpi _ hUo ((hGd n).inter_open_nonempty _ (hVo.preimage he) ⟨z, hzV⟩)
      obtain ⟨w, hw⟩ := hWne
      refine ⟨e w, (hWsub hw).1, Or.inl ⟨W ∩ V, ⟨hWo.inter hVo, ?_⟩, hw, (hWsub hw).1⟩⟩
      intro y hy
      exact (hWsub hy.1).2
    · exact ⟨v, hv, Or.inr hvc⟩
  have hD := dense_iInter_of_isOpen_nat hHo hHd
  rw [dense_iff_inter_open]
  intro U hUo hUne
  obtain ⟨W, hWo, ⟨z, hz⟩, hWsub⟩ := hpi U hUo hUne
  obtain ⟨_, ⟨hbW, z', rfl⟩, hbH⟩ :=
    hD.inter_open_nonempty (W ∩ range e) (hWo.inter hr) ⟨e z, hz, z, rfl⟩
  refine ⟨z', hWsub hbW, mem_iInter.2 fun n => ?_⟩
  rcases mem_iInter.1 hbH n with h | h
  · obtain ⟨W', ⟨_, hW'⟩, hz'⟩ := h
    exact hW' hz'
  · exact absurd (subset_closure (mem_range_self z')) h

/-- A space is a Baire space if each of its points lies in the range of a continuous open map
from some Baire space. -/
theorem baireSpace_of_forall_isOpenMap {T : Type*} [TopologicalSpace T]
    (h : ∀ t : T, ∃ (Z : Type*) (_ : TopologicalSpace Z) (_ : BaireSpace Z) (g : Z → T),
      Continuous g ∧ IsOpenMap g ∧ t ∈ range g) :
    BaireSpace T := by
  refine ⟨fun G hGo hGd => ?_⟩
  rw [dense_iff_inter_open]
  intro V hVo ⟨t, ht⟩
  obtain ⟨Z, _, _, g, hgc, hgo, z, rfl⟩ := h t
  have hd : ∀ n, Dense (g ⁻¹' G n) := by
    intro n
    rw [dense_iff_inter_open]
    intro U hUo hUne
    obtain ⟨_, ⟨u, hu, rfl⟩, hG⟩ :=
      (hGd n).inter_open_nonempty _ (hgo U hUo) (hUne.image g)
    exact ⟨u, hu, hG⟩
  obtain ⟨w, hwV, hwG⟩ := (dense_iInter_of_isOpen_nat
    (fun n => (hGo n).preimage hgc) hd).inter_open_nonempty _ (hVo.preimage hgc) ⟨z, ht⟩
  exact ⟨g w, hwV, by simpa using hwG⟩

end TopologyByExample.OpenProblems.Solutions.WijsmanBaire
