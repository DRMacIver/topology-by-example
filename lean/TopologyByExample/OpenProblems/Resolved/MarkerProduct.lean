/-
Copyright (c) 2026 Evgenii Pavlov. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Evgenii Pavlov
-/
module

public import TopologyByExample.OpenProblems.Resolved.MarkerGroup

/-!
# Open rectangles in the product of two marker groups

Each index is visible by an open condition. A product of two such
conditions meets a pair of basic neighborhoods exactly when the
respective labels contain the finite tests of both neighborhoods.

This file was written by Codex (OpenAI's GPT-6 model) under the direction
of Evgenii Pavlov.
-/

open Set Topology Filter
open TopologyByExample.OpenProblems.ArhangelskiiTkachenkoGroups1

namespace TopologyByExample.OpenProblems.Resolved.Marker

variable {X Y I J : Type} (U : I → Set X) (V : J → Set Y)

private def box (p : I × J) : Set (G U × G V) := mark U p.1 ×ˢ mark V p.2

private theorem test (R : Set (I × J)) :
    ((1, 1) : G U × G V) ∈ closure (⋃₀ (box U V '' R)) ↔
      ∀ (F : Finset X) (D : Finset Y), ∃ p ∈ R, (↑F : Set X) ⊆ U p.1 ∧
        (↑D : Set Y) ⊆ V p.2 := by
  rw [mem_closure_iff_frequently, nhds_prod_eq,
    ((basis U).nhds_one_hasBasis.prod (basis V).nhds_one_hasBasis).frequently_iff]
  constructor
  · intro h F D
    obtain ⟨⟨g, k⟩, ⟨hg, hk⟩, ha⟩ :=
      h (N U F, N V D) ⟨⟨F, rfl⟩, ⟨D, rfl⟩⟩
    obtain ⟨_, ⟨p, hp, rfl⟩, hi, hj⟩ := mem_sUnion.mp ha
    exact ⟨p, hp, hg _ hi, hk _ hj⟩
  · rintro h ⟨_, _⟩ ⟨⟨F, rfl⟩, ⟨D, rfl⟩⟩
    obtain ⟨p, hp, hi, hj⟩ := h F D
    obtain ⟨g, hg, hgF⟩ := hit hi
    obtain ⟨k, hk, hkD⟩ := hit hj
    exact ⟨(g, k), ⟨hgF, hkD⟩, mem_sUnion.mpr ⟨_, ⟨p, hp, rfl⟩, hg, hk⟩⟩

/-- An open rectangle obstruction to countable o-tightness. -/
public theorem obstruction (R : Set (I × J))
    (hu : ∀ i, U i ≠ univ) (hv : ∀ j, V j ≠ univ)
    (hc : ∀ (F : Finset X) (D : Finset Y), ∃ p ∈ R,
      (↑F : Set X) ⊆ U p.1 ∧ (↑D : Set Y) ⊆ V p.2)
    (hd : ∀ T ⊆ R, T.Countable → ∃ x y, ∀ p ∈ T, x ∉ U p.1 ∨ y ∉ V p.2) :
    ¬ IsCountablyOTight (G U × G V) := by
  intro h
  have hopen : ∀ B ∈ box U V '' R, IsOpen B := by
    rintro _ ⟨p, _, rfl⟩
    exact (open_mark hu p.1).prod (open_mark hv p.2)
  obtain ⟨C, hC, hcount, hmem⟩ := h _ _ hopen ((test U V R).mpr hc)
  choose f hf he using fun c : C ↦ hC c.property
  have := hcount.to_subtype
  obtain ⟨x, y, hxy⟩ := hd (range f) (range_subset_iff.mpr hf) (countable_range f)
  have hs : C ⊆ box U V '' range f :=
    fun c h ↦ ⟨_, mem_range_self (⟨c, h⟩ : C), he ⟨c, h⟩⟩
  obtain ⟨p, hp, hx, hy⟩ := (test U V _).mp
    (closure_mono (sUnion_mono hs) hmem) {x} {y}
  exact (hxy p hp).elim (fun hn ↦ hn (hx (Finset.mem_singleton_self _)))
    (fun hn ↦ hn (hy (Finset.mem_singleton_self _)))

end TopologyByExample.OpenProblems.Resolved.Marker
