/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.ColourGraph.Fibres

/-!
# Local factorization through the space of colours

Simultaneously stabilize the preimages of a countable basis of
the target. The vertical traces then define a single continuous
map on the colour space. Openness of the original map passes to it.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

open Set Function Filter Topology

namespace TopologyByExample.ColourGraph

open TopologicalSpace

variable {X D Y : Type*} [TopologicalSpace X] [TopologicalSpace D] [TopologicalSpace Y]

namespace GraphMap

variable (g : GraphMap X D Y) {A B : Set X}


variable [BaireSpace D] [PSpace D] [RegularSpace Y] [SecondCountableTopology Y]

/-- Countably many graph opens admit simultaneous vertical descriptions
over a smaller nonempty open subset of any given open set of the base. -/
theorem vertical_family (F : ℕ → Set X) (ho : ∀ n, IsOpen (F n)) {W : Set D}
    (hw : IsOpen W) (hn : W.Nonempty) :
    ∃ U, IsOpen U ∧ U.Nonempty ∧ U ⊆ W ∧
      ∀ n, ∃ V, IsOpen V ∧ ∀ x, g.base x ∈ U → (x ∈ F n ↔ g.value x ∈ V) := by
  have ex (n : ℕ) : Nonempty (g.Side (F n) (F n)ᶜ) :=
    g.side_exists (by rw [(ho n).isClosed_compl.closure_eq]; exact disjoint_compl_right)
  let s n := Classical.choice (ex n)
  obtain ⟨d,hd,hm⟩ := (dense_iInter_of_isOpen (fun n ↦ stable.isOpen (s n).horizontal)
    (fun n ↦ stable.dense (s n).horizontal)).exists_mem_open hw hn
  choose H V hh hH hv he using fun n ↦ (s n).vertical_local (mem_iInter.mp hd n)
  exact ⟨W ∩ ⋂ n, H n,hw.inter (PSpace.isOpen_iInter _ hh),⟨d,hm,mem_iInter.mpr hH⟩,
    inter_subset_left,fun n ↦ ⟨_,hv n,fun x hx ↦ he n x (mem_iInter.mp hx.2 n)⟩⟩

variable {g} {Z : Type*} [TopologicalSpace Z] [SecondCountableTopology Z] [T0Space Z]

/-- On a smaller horizontal strip, a continuous map into a second-countable
T₀ space factors continuously through the vertical coordinate. The factor
is open if the original map is open. -/
theorem Full.factor_inside (h : g.Full) {f : X → Z} (hf : Continuous f) {W : Set D}
    (hw : IsOpen W) (hn : W.Nonempty) :
    ∃ U, IsOpen U ∧ U.Nonempty ∧ U ⊆ W ∧ ∃ F : Y → Z, Continuous F ∧
      (∀ x, g.base x ∈ U → f x = F (g.value x)) ∧ (IsOpenMap f → IsOpenMap F) := by
  obtain ⟨B,hb⟩ := exists_seq_basis Z
  obtain ⟨U,hu,hn',hs,hv⟩ := g.vertical_family (fun n ↦ f ⁻¹' B n)
    (fun n ↦ (hb.isOpen (mem_range_self n)).preimage hf) hw hn
  choose V ho he using hv
  choose c hc hm using h U hu hn'
  have hmem (n : ℕ) (y : Y) : f (c y) ∈ B n ↔ y ∈ V n := by
    simpa only [mem_preimage,hm] using he n (c y) (hc y)
  have hfac (x : X) (hx : g.base x ∈ U) : f x = (f ∘ c) (g.value x) := by
    apply Inseparable.eq
    refine hb.inseparable_iff.mpr ?_
    rintro _ ⟨n,rfl⟩
    exact (he n x hx).trans (hmem n _).symm
  refine ⟨U,hu,hn',hs,f ∘ c,hb.continuous_iff.mpr ?_,hfac,fun hfo A ha ↦ ?_⟩
  · rintro _ ⟨n,rfl⟩
    rw [show (f ∘ c) ⁻¹' B n = V n from Set.ext (hmem n)]
    exact ho n
  have him : (f ∘ c) '' A = f '' g.rect U A := by
    ext z
    constructor
    · rintro ⟨y,hy,rfl⟩
      exact ⟨c y,⟨hc y,show g.value (c y) ∈ A from (hm y).symm ▸ hy⟩,rfl⟩
    rintro ⟨x,hx,rfl⟩
    exact ⟨g.value x,hx.2,(hfac x hx.1).symm⟩
  rw [him]
  exact hfo _ (g.rect_open hu ha)

end GraphMap

end TopologyByExample.ColourGraph
