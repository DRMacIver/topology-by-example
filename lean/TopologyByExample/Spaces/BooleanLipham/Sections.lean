/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.BooleanLipham.Wall

/-!
# Boundaries in a dense family of sections

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public section

namespace TopologyByExample.BooleanLipham

open Set Topology TopologicalSpace Function

variable {X Y : Type} [TopologicalSpace X] [TopologicalSpace Y]

/-- The horizontal section at parameter `y`. -/
def fibre (A : Set (X × Y)) (y : Y) := {x | (x, y) ∈ A}

/-- A parameter where the two open sections together are dense. -/
def good (L R : Set (X × Y)) := {y | Dense (fibre L y ∪ fibre R y)}

/-- Section boundaries at good parameters. -/
def seam (L R : Set (X × Y)) :=
  {p : X × Y | p.2 ∈ good L R ∧ p.1 ∈ closure (fibre L p.2) ∧ p.1 ∈ closure (fibre R p.2)}

variable {L R : Set (X × Y)} {U : Set X} {V : Set Y} {x : X} {y : Y}

theorem open_fibre (hl : IsOpen L) (y : Y) : IsOpen (fibre L y) :=
  hl.preimage (continuous_id.prodMk continuous_const)

theorem open_parameter (hl : IsOpen L) (x : X) : IsOpen {y | (x, y) ∈ L} :=
  hl.preimage (continuous_const.prodMk continuous_id)

theorem dense_good [SecondCountableTopology X] [BaireSpace Y]
    (hl : IsOpen L) (hr : IsOpen R) (hd : Dense (L ∪ R)) : Dense (good L R) := by
  obtain ⟨B, hb, he, hB⟩ := exists_countable_basis X
  have : Countable B := hb.to_subtype
  let W (u : B) := Prod.snd '' ((u.val ×ˢ Set.univ) ∩ (L ∪ R))
  have ho (u : B) : IsOpen (W u) :=
    isOpenMap_snd _ (((hB.isOpen u.property).prod isOpen_univ).inter (hl.union hr))
  have hn (u : B) : Dense (W u) := by
    rw [dense_iff_inter_open]
    intro A hA hne
    have hu : u.val.Nonempty := ne_empty_iff_nonempty.mp fun h ↦ he (h ▸ u.property)
    obtain ⟨⟨x, y⟩, h, hx, hy⟩ :=
      hd.exists_mem_open ((hB.isOpen u.property).prod hA) (hu.prod hne)
    exact ⟨y, hy, (x, y), ⟨⟨hx, mem_univ _⟩, h⟩, rfl⟩
  refine (dense_iInter_of_isOpen ho hn).mono ?_
  intro y hy
  change Dense (fibre L y ∪ fibre R y)
  rw [dense_iff_inter_open]
  rintro A hA ⟨x, hx⟩
  obtain ⟨u, hu, _, hs⟩ := hB.exists_subset_of_mem_open hx hA
  obtain ⟨⟨z, w⟩, h, rfl⟩ := mem_iInter.mp hy (⟨u, hu⟩ : B)
  exact ⟨z, hs h.1.1, h.2⟩

omit [TopologicalSpace Y] in
theorem covers (hy : y ∈ good L R) (x : X) :
    x ∈ closure (fibre L y) ∪ closure (fibre R y) := by
  rw [← closure_union]
  exact hy x

omit [TopologicalSpace Y] in
theorem between (hy : y ∈ good L R) (hu : IsPreconnected U)
    (hl : (U ∩ closure (fibre L y)).Nonempty) (hr : (U ∩ closure (fibre R y)).Nonempty) :
    ∃ x ∈ U, (x,y) ∈ seam L R := by
  obtain ⟨x, hx, h⟩ := isPreconnected_closed_iff.mp hu _ _ isClosed_closure
    isClosed_closure (fun x _ ↦ covers hy x) hl hr
  exact ⟨x, hx, hy, h⟩

theorem seam_misses (hl : IsOpen L) (hr : IsOpen R) (hd : Disjoint L R)
    {p} (hp : p ∈ closure (seam L R)) : p ∉ L ∪ R := by
  have h : seam L R ⊆ (L ∪ R)ᶜ := by
    rintro ⟨x, y⟩ ⟨_, hx, hy⟩ (hu | hu)
    · obtain ⟨a, ha, ha'⟩ := mem_closure_iff.mp hy _ (open_fibre hl y) hu
      exact disjoint_left.mp hd ha ha'
    · obtain ⟨a, ha, ha'⟩ := mem_closure_iff.mp hx _ (open_fibre hr y) hu
      exact disjoint_left.mp hd ha' ha
  exact closure_minimal h (hl.union hr).isClosed_compl hp

end TopologyByExample.BooleanLipham
