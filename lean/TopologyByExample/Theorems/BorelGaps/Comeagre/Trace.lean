/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.BorelGaps.Comeagre.Dense
import Mathlib.Topology.GDelta.MetrizableSpace
import Mathlib.Topology.Metrizable.CompletelyMetrizable
import Mathlib.Topology.Baire.LocallyCompactRegular
import Mathlib.Topology.Baire.Lemmas

/-!
# A parametrised colour is nonmeagre wherever it is dense

On a closed subset of the cube, a dense colour coming from a parametrised
Fréchet ideal cannot be meagre. If the other colour is also dense we
obtain all the refinements of the two-sided argument, with no assumption
about the complexity of the orthogonal.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

public section

open Set

namespace TopologyByExample.Alpha.Transversal.Separation.Mixed

variable {X : Type*} {p : X → ℕ → Bool} {F : Set (ℕ → Bool)} {f : (ℕ → ℕ) → Set X}

/-- A dense relative Gδ in the closed set contains a point of the
parametrised colour. Hence the colour is nonmeagre in the closed set. -/
theorem not_isMeagre_colour (hf : ∀ x, IsClosed {a | x ∈ f a}) (hi : Bipolar (range f))
    (hd : Disjoint (colour p (range f)) (colour p (orth (range f))))
    (hF : IsClosed F) (hn : F.Nonempty) (hc : F ⊆ closure (F ∩ colour p (range f))) :
    ¬ IsMeagre {z : F | z.val ∈ colour p (range f)} := by
  intro hm
  have : CompactSpace F := isCompact_iff_compactSpace.mp hF.isCompact
  obtain ⟨S, hs, hsG, hsD⟩ := mem_residual.mp hm
  obtain ⟨H, ho, he⟩ := hsG.eq_iInter_nat
  choose V hv hV using fun n ↦ isOpen_induced_iff.mp (ho n)
  obtain ⟨U, hu, hU⟩ := hF.isGδ.eq_iInter_nat
  let G (n : ℕ) := V n ∩ U n
  have hG (n) : Dense (Subtype.val ⁻¹' G n : Set F) := by
    refine hsD.mono fun z hz ↦ ?_
    exact ⟨(Set.ext_iff.mp (hV n) z).mpr (iInter_subset H n (he.subset hz)),
      iInter_subset U n (hU.subset z.property)⟩
  obtain ⟨z, hz, hg⟩ := exists_colour_of_open hf hi hd hn hc G
    (fun n ↦ (hv n).inter (hu n)) hG
  have hzF : z ∈ F := hU.symm.subset (mem_iInter.mpr fun n ↦ (hg n).2)
  have hzS : (⟨z, hzF⟩ : F) ∈ S := he.symm.subset (mem_iInter.mpr fun n ↦
    (Set.ext_iff.mp (hV n) _).mp (hg n).1)
  exact hs hzS hz

/-- With both colours dense, the parametrised side supplies the
refinements in Direct.no_refinement even when the orthogonal has no
parametrisation. -/
theorem refinement_of_mixed [Countable X] (hf : ∀ x, IsClosed {a | x ∈ f a})
    (hi : Bipolar (range f)) (hd : Disjoint (colour p (range f)) (colour p (orth (range f))))
    (hF : IsClosed F) (hn : F.Nonempty) (hc : F ⊆ closure (F ∩ colour p (range f)))
    (ho : F ⊆ closure (F ∩ colour p (orth (range f)))) :
    ∃ P : Set (ℕ → ℕ) → Set X → Prop,
      (∃ U K, P U K) ∧ (∀ U K, P U K → U.Nonempty) ∧
      ∀ U K, P U K → ∀ L : Set X, L.Finite → ∀ n : ℕ,
        ∃ d ∈ K, d ∉ L ∧ ∃ (k : ℕ) (D : ℕ → Set X),
          (∀ m, D m ⊆ K ∧ P {a ∈ U | a n = k ∧ d ∈ f a} (D m)) ∧
          ∀ B : ℕ → Set X, (∀ m, B m ∈ orth (range f)) → (∀ m, B m ⊆ D m) →
            insert d (⋃ m, B m) ∈ orth (range f) := by
  apply refinement_of_nonmeagre (p := p) (F := F)
  · apply Subtype.dense_iff.mpr
    refine ho.trans (closure_mono ?_)
    rintro z ⟨hz, hzc⟩
    exact ⟨⟨z, hz⟩, fun a h ↦ disjoint_left.mp hd ⟨_, mem_range_self a, h⟩ hzc, rfl⟩
  intro hm
  apply not_isMeagre_colour hf hi hd hF hn hc
  apply hm.mono
  rintro z ⟨_, ⟨a, rfl⟩, ha⟩
  exact ⟨a, ha⟩

end TopologyByExample.Alpha.Transversal.Separation.Mixed
