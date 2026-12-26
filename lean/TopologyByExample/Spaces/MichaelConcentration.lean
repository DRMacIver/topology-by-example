/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.MichaelSelection
import Mathlib.Topology.Baire.BaireMeasurable
import Mathlib.Topology.Homeomorph.Lemmas

/-!
# Concentration on the retained subset of a Michael space

The one-dimensional tail condition gives a Luzin set. Such a set is
concentrated on any dense subset. Concentration can equally be read
in the ambient topology or in the Michael modification.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

@[expose] public section

open Set Function Filter Topology TopologicalSpace

namespace TopologyByExample.MichaelModification

open LuzinPair

variable {X : Type} [TopologicalSpace X] {D L : Set X} {x : OmegaOne → X}

/-- A sequence with the tuple property eventually avoids any meagre set. -/
theorem eventually_avoids (hx : TailGeneric x) {M : Set X} (hm : IsMeagre M) :
    ∃ a : OmegaOne, ∀ b ≥ a, x b ∉ M := by
  let e := Homeomorph.funUnique (Fin 1) X
  have h : IsMeagre (e ⁻¹' M) := hm.preimage_of_isOpenMap e.continuous e.isOpenMap
  obtain ⟨a, ha⟩ := hx 1 _ h
  refine ⟨a, fun b hb ↦ ?_⟩
  have ht : StrictMono (fun _ : Fin 1 ↦ b) :=
    fun i j hij ↦ (hij.ne (Subsingleton.elim i j)).elim
  exact ha _ ht (fun _ ↦ hb)

/-- In a perfect T₁ space the range is a Luzin set. -/
theorem Generic.isLuzin [T1Space X] [PerfectSpace X] (hl : Generic L) : IsLuzinSet L := by
  obtain ⟨x, hx, rfl⟩ := hl
  constructor
  · intro hc
    obtain ⟨a, ha⟩ := eventually_avoids hx (LuzinCH.isMeagre_of_countable hc)
    exact ha a le_rfl (mem_range_self _)
  intro M hm
  obtain ⟨a, ha⟩ := eventually_avoids hx hm
  refine ((OmegaOne.countable_Iio a).image x).mono ?_
  rintro _ ⟨⟨b, rfl⟩, hb⟩
  exact ⟨b, lt_of_not_ge fun h ↦ ha b h hb, rfl⟩

/-- Every ambient open set containing D misses only countably many points of L. -/
def Concentrated (D L : Set X) : Prop :=
  ∀ V : Set X, IsOpen V → D ⊆ V → (L \ V).Countable

/-- Any dense subset concentrates a Luzin set. -/
theorem concentrated_of_luzin (hd : Dense D) (hl : IsLuzinSet L) : Concentrated D L := by
  intro V hv hs
  have hn := (isClosed_compl_and_isNowhereDense_compl.mpr ⟨hv, hd.mono hs⟩).2
  exact hl.countable_inter Vᶜ hn.isMeagre

/-- Concentration is equivalent in the ambient space and in the modification. -/
theorem concentrated_iff :
    Concentrated D L ↔ ∀ U : Set (Space D L), IsOpen U → range (keep L : D → _) ⊆ U →
      Uᶜ.Countable := by
  constructor
  · intro h U hu hs
    have hd : D ⊆ ordinary U := fun d hd ↦
      ordinary_mem hu (hs (mem_range_self (⟨d, hd⟩ : D))) hd
    refine ((h _ isOpen_interior hd).preimage injective_out).mono ?_
    intro p hp
    have hno : out p ∉ ordinary U := fun h ↦ hp (mem_of_ordinary h)
    exact ⟨(mem p).resolve_left (fun h ↦ hno (hd h)), hno⟩
  intro h V hv hs
  have hsub : range (keep L : D → _) ⊆ out ⁻¹' V := by
    rintro _ ⟨d, rfl⟩
    exact hs d.property
  refine ((h _ (hv.preimage continuous_out) hsub).image out).mono ?_
  rintro y ⟨hy, hn⟩
  exact ⟨point y (.inr hy), hn, rfl⟩

end TopologyByExample.MichaelModification
