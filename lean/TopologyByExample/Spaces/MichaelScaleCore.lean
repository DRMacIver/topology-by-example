/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.MichaelScaleScale

/-!
# When the finite subsets form a Gδ in a Michael modification

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

open Set Topology TopologicalSpace Filter

namespace TopologyByExample.MichaelScale

open CardinalCharacteristics MichaelModification ScaleSets

namespace Family

variable (A : Family)

/-- The points where the ordinary Cantor neighbourhoods are retained. -/
def retained : Set A.space := range (keep A.codes : finiteSupport → _)

/-- The retained subspace is closed. -/
theorem closed_retained : IsClosed A.retained := closed_keep

/-- The retained points are exactly those with finite support. -/
theorem mem_retained {p : A.space} : p ∈ A.retained ↔ out p ∈ finiteSupport := by
  constructor
  · rintro ⟨d, rfl⟩
    exact d.property
  · exact fun h ↦ ⟨⟨out p, h⟩, injective_out rfl⟩

/-- Every open neighbourhood of the core misses only a pointwise bounded family. -/
theorem bound_missed {U : Set A.space} (ho : IsOpen U) (hu : A.retained ⊆ U) :
    ∃ g : ℕ → ℕ, ∀ p ∉ U, ∀ f ∈ A.members, out p = rangeCode f → ∀ n, f n ≤ g n := by
  have hs : finiteSupport ⊆ ordinary U := fun x hx ↦
    ordinary_mem ho (hu ⟨⟨x, hx⟩, rfl⟩) hx
  have hc : IsOpen (ordinary U) := isOpen_interior
  obtain ⟨g, hg⟩ := exists_bound_of_compact_disjoint_finiteSupport hc.isClosed_compl.isCompact
    (disjoint_left.mpr fun _ hx hy ↦ hx (hs hy))
  refine ⟨g, fun p hp f hf he ↦ hg f (A.increasing f hf) ?_⟩
  rw [← he]
  exact fun h ↦ hp (mem_of_ordinary h)

/-- A Gδ representation of the core yields an eventual bound on all the enumerations. -/
theorem bounded_of_gdelta (h : IsGδ A.retained) : IsEventuallyBounded A.members := by
  obtain ⟨U, ho, he⟩ := h.eq_iInter_nat
  choose g hg using fun n ↦ A.bound_missed (ho n) (he ▸ iInter_subset U n)
  obtain ⟨u, hu⟩ := isEventuallyBounded_of_countable (countable_range g)
  refine ⟨u, fun f hf ↦ ?_⟩
  let p : A.space := point (rangeCode f) (.inr ⟨f, hf, rfl⟩)
  have hn : p ∉ A.retained := fun h ↦ A.disjoint.le_bot
    ⟨⟨f, hf, rfl⟩, (A.mem_retained.mp h)⟩
  rw [he, mem_iInter] at hn
  obtain ⟨n, hn⟩ := not_forall.mp hn
  filter_upwards [hu _ (mem_range_self n)] with i hi
  exact (hg n p hn f hf rfl i).trans hi

/-- The Gδ criterion for the retained core in terms of eventual domination. -/
theorem gdelta_iff : IsGδ A.retained ↔ IsEventuallyBounded A.members := by
  refine ⟨A.bounded_of_gdelta, ?_⟩
  rintro ⟨g, hg⟩
  let K (k : ℕ) := {p : A.space | Within (fun n ↦ max k (g n)) (out p)}
  have hc : ∀ k, IsClosed (K k) := fun k ↦
    closed_within (f := fun _ n ↦ max k (g n)) (fun _ _ ↦ isOpen_const) continuous_out
  have he : A.retained = ⋂ k, (K k)ᶜ := by
    ext p
    rw [A.mem_retained, mem_iInter]
    refine ⟨fun hp k hk ↦ Within.infinite hk hp, fun h ↦ ?_⟩
    rcases MichaelModification.mem p with hp | ⟨f, hf, he⟩
    · exact hp
    obtain ⟨N, hN⟩ := eventually_atTop.mp (hg f hf)
    apply False.elim
    apply h (f N)
    change Within _ (out p)
    rw [← he]
    apply within_rangeCode (A.increasing f hf)
    intro i
    rcases le_total i N with hi | hi
    · exact le_max_of_le_left ((A.increasing f hf).monotone hi)
    · exact le_max_of_le_right (hN i hi)
  rw [he]
  exact IsGδ.iInter_of_isOpen fun k ↦ (hc k).isOpen_compl

end Family

end TopologyByExample.MichaelScale
