/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.CDHBernsteinCantor
public import TopologyByExample.Spaces.CDHBernsteinDense

/-!
# Size of relatively open sets in a Bernstein space

In a perfect Polish space, every nonempty open set contains an
uncountable closed set. Apply the Cantor splitting argument there.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

@[expose] public section

open Set Function TopologicalSpace

namespace TopologyByExample.CDHBernstein

open Cardinal

variable {V : Type} [TopologicalSpace V] [PolishSpace V] [PerfectSpace V]

/-- A nonempty open set in a perfect Polish space contains an uncountable closed set. -/
theorem inside {U : Set V} (ho : IsOpen U) (hn : U.Nonempty) :
    ∃ F : Set V, IsClosed F ∧ ¬F.Countable ∧ F ⊆ U := by
  obtain ⟨x, hx⟩ := hn
  obtain ⟨W, hw, hW, he⟩ := normal_exists_closure_subset isClosed_singleton ho
    (singleton_subset_iff.mpr hx)
  refine ⟨closure W, isClosed_closure, ?_, he⟩
  intro hc
  obtain ⟨y, hy, hn⟩ := (dense_compl hc).inter_open_nonempty _ hw
    ⟨x, hW (mem_singleton x)⟩
  exact hn (subset_closure hy)

variable {X : Set V}

/-- Both colors are dense. -/
theorem Bernstein.dense (hX : Bernstein X) : Dense X := by
  refine dense_iff_inter_open.mpr fun U hu hn ↦ ?_
  obtain ⟨F, hf, h, hs⟩ := inside hu hn
  obtain ⟨x, hx, hxX⟩ := (hX _ hf h).1
  exact ⟨x, hs hx, hxX⟩

/-- Every nonempty relatively open set has cardinality continuum. -/
theorem Bernstein.open_card (hX : Bernstein X) {O : Set X} (ho : IsOpen O) (hn : O.Nonempty) :
    #O = 𝔠 := by
  obtain ⟨U, hu, rfl⟩ := isOpen_induced_iff.mp ho
  obtain ⟨x, hx⟩ := hn
  obtain ⟨F, hf, h, hs⟩ := inside hu ⟨x.val, hx⟩
  let e : ↥(F ∩ X : Set V) → ↥(Subtype.val ⁻¹' U : Set X) :=
    fun z ↦ ⟨⟨z.val, z.property.2⟩, hs z.property.1⟩
  have he : Injective e := fun _ _ h ↦ Subtype.ext
    (congrArg (fun z ↦ z.val.val) h)
  exact cardinal_mk_le_continuum_of_secondCountable_t0.antisymm
    ((hX.trace hf h).symm.le.trans (mk_le_of_injective he))

/-- Each color has the size of the continuum. -/
theorem Bernstein.card [Nonempty V] (hX : Bernstein X) : #X = 𝔠 := by
  have : Nonempty X := hX.dense.nonempty.to_subtype
  exact mk_univ.symm.trans (hX.open_card isOpen_univ univ_nonempty)

theorem Bernstein.uncountable [Nonempty V] (hX : Bernstein X) : Uncountable X :=
  aleph0_lt_mk_iff.mp (aleph0_lt_continuum.trans_eq hX.card.symm)

end TopologyByExample.CDHBernstein
