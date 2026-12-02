/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.SeparatedSequenceClosure
public import Mathlib.Basic.Denumerable

/-!
# Remainders of countable clopen-separated families

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public noncomputable section
open Set Filter Topology TopologicalSpace
namespace TopologyByExample.ClopenPatterns

variable {X : Type*} [TopologicalSpace X] [CompactSpace X] [T2Space X]

/-- The remainder of a clopen-separated sequence is a copy of the canonical remainder. -/
def sequenceRemainderHomeomorph (hS : CountableSeparation X)
    (f : ℕ → X) (U : ℕ → Clopens X) (hf : ∀ i, f i ∈ U i)
    (hU : Pairwise fun i j ↦ Disjoint (U i : Set X) (U j : Set X)) :
    StoneCechRemainder ≃ₜ ↥(closure (range f) \ range f) := by
  have hi := (isClosedEmbedding_extend hS f U hf hU).injective
  have hfree (u : StoneCechRemainder) : Ultrafilter.extend f u.val ∉ range f := by
    rintro ⟨n, hn⟩
    have he : Ultrafilter.extend f (pure n) = Ultrafilter.extend f u.val := by
      rw [ultrafilter_extend_pure]
      exact hn
    exact u.property ⟨n, hi he⟩
  let g : StoneCechRemainder → ↥(closure (range f) \ range f) := fun u ↦
    ⟨Ultrafilter.extend f u.val,
      ⟨(range_extend_eq_closure f) ▸ mem_range_self u.val, hfree u⟩⟩
  have hg : Continuous g :=
    ((continuous_ultrafilter_extend f).comp continuous_subtypeVal).subtype_mk _
  have hgi : Function.Injective g := fun u v h ↦ Subtype.ext (hi (congrArg Subtype.val h))
  have hgs : Function.Surjective g := by
    intro y
    have hy : y.val ∈ range (Ultrafilter.extend f) := by
      rw [range_extend_eq_closure]
      exact y.property.1
    obtain ⟨u, hu⟩ := hy
    have hup : u ∉ range (pure : ℕ → Ultrafilter ℕ) := by
      rintro ⟨n, rfl⟩
      exact y.property.2 ⟨n, (ultrafilter_extend_pure f n).symm.trans hu⟩
    exact ⟨⟨u, hup⟩, Subtype.ext hu⟩
  exact Continuous.homeoOfEquivCompactToT2 (f := Equiv.ofBijective g ⟨hgi, hgs⟩) hg

/-- Any countably infinite clopen-separated family has a remainder homeomorphic to N*. -/
theorem exists_homeomorph_countable_remainder {ι : Type*} [Countable ι] [Infinite ι]
    (hS : CountableSeparation X) (f : ι → X) (U : ι → Clopens X)
    (hf : ∀ i, f i ∈ U i)
    (hU : Pairwise fun i j ↦ Disjoint (U i : Set X) (U j : Set X)) :
    Nonempty (StoneCechRemainder ≃ₜ ↥(closure (range f) \ range f)) := by
  let e : ℕ ≃ ι := Classical.choice inferInstance
  have hU' : Pairwise fun i j ↦ Disjoint (U (e i) : Set X) (U (e j) : Set X) :=
    fun _ _ h ↦ hU (e.injective.ne h)
  have he : range (f ∘ e) = range f := e.surjective.range_comp f
  have hs : closure (range (f ∘ e)) \ range (f ∘ e) = closure (range f) \ range f := by rw [he]
  exact ⟨(sequenceRemainderHomeomorph hS (f ∘ e) (U ∘ e) (fun i ↦ hf (e i)) hU').trans
    (Homeomorph.setCongr hs)⟩

end TopologyByExample.ClopenPatterns
