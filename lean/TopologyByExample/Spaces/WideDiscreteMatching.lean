/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.WideDiscreteMarkers

/-!
# Simultaneously avoiding repetitions on the required pairs

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

open Set Topology TopologicalSpace Function

namespace TopologyByExample.WideDiscrete

open DiscreteNaturalsPower

namespace Markers

variable {J : Type}

open Classical in
/-- A plain function with the prescribed diagonal. -/
def fill (g : J → ℕ) (p : J × J) : ℕ :=
  if p.1 = p.2 then g p.1 else 0

theorem fill_plain (g : J → ℕ) : fill g ∈ plain J := by
  intro i j h
  simp [fill, h]

/-- Choose distinct primary values wherever a coordinate of the
countable set mentions them. -/
theorem values {S : Set (J × J)} (hc : S.Countable) :
    ∃ g : J → ℕ, ∀ p ∈ S, g p.1 = g p.2 → p.1 = p.2 := by
  classical
  let T := Prod.fst '' S ∪ Prod.snd '' S
  have : Countable T := ((hc.image _).union (hc.image _)).to_subtype
  obtain ⟨f, hf⟩ := exists_injective_nat T
  let g (i : J) := if h : i ∈ T then f ⟨i, h⟩ else 0
  refine ⟨g, fun p hp h ↦ ?_⟩
  have hl : p.1 ∈ T := Or.inl (mem_image_of_mem _ hp)
  have hr : p.2 ∈ T := Or.inr (mem_image_of_mem _ hp)
  simp only [g, dite_eq_left hl, dite_eq_left hr] at h
  exact congrArg Subtype.val (hf h)

/-- A dense sequence on the diagonal realizes every finite test on
the marked coordinates, provided the chosen values avoid collisions there. -/
theorem match_row {d : ℕ → J → ℕ} (hd : DenseRange d) (g : J → ℕ)
    {S : Set (J × J)} (hg : ∀ p ∈ S, g p.1 = g p.2 → p.1 = p.2) (E : Finset (J × J)) :
    ∃ n, ∀ p ∈ E, p ∈ S → row d n p = fill g p := by
  classical
  let B := E.image Prod.fst ∪ E.image Prod.snd
  obtain ⟨n, hn⟩ := hd.exists_mem_open (isOpen_cylinder g B) ⟨g, mem_cylinder g B⟩
  refine ⟨n, fun p hp hs ↦ ?_⟩
  have ha : d n p.1 = g p.1 := mem_cylinder_iff.mp hn _
    (Finset.mem_union_left _ (Finset.mem_image_of_mem _ hp))
  have hb : d n p.2 = g p.2 := mem_cylinder_iff.mp hn _
    (Finset.mem_union_right _ (Finset.mem_image_of_mem _ hp))
  by_cases h : p.1 = p.2
  · simp only [fill, row, h, ite_true, hb]
  simp only [fill, row, h, ite_false, ha, hb, mt (hg p hs) h]

end Markers

end TopologyByExample.WideDiscrete
