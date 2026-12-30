/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.LuzinResolution.Segments
import Mathlib.Tactic.FunProp

/-!
# Regular neighbourhoods and global spherical contractions

The positive part of a box pulled back from the prism contracts
along lifted line segments. The same argument applies to the
entire space.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public section

open Set Function Filter Topology TopologicalSpace

namespace TopologyByExample.LuzinResolution

variable {E : Set ℝ}

/-- Every open set contains positive-height points as soon as
it contains any point. -/
theorem above_nonempty {U : Set (Space E)} (hu : IsOpen U) (hn : U.Nonempty) :
    (above U).Nonempty := by
  obtain ⟨p, hp⟩ := hn
  let f : C(Unit, U) := ContinuousMap.const _ ⟨p, hp⟩
  have hs : (sites (range (fun m ↦ (f m).val))).Subsingleton := by
    rintro x ⟨_, ⟨m, rfl⟩, hx⟩ y ⟨_, ⟨n, rfl⟩, hy⟩
    exact hx.unique hy
  obtain ⟨g, -⟩ := move hu f hs.countable
  exact ⟨_, (g ()).property⟩

/-- For a convex positive part use straight-line interpolation
to any of its points. -/
theorem null_segments {U : Set (Space E)} (hu : IsOpen U) (hn : U.Nonempty)
    (hs : ∀ s, ∀ p ∈ above U, ∀ q ∈ above U, segment s p q ∈ U) :
    ContractibleSpace (above U) := by
  obtain ⟨q, hq⟩ := above_nonempty hu hn
  refine (contractible_iff_id_nullhomotopic _).mpr ⟨⟨q, hq⟩,
    homotopic_segment (fun p ↦ p.property.1) (fun _ ↦ hq.1) ?_⟩
  exact fun s p ↦ ⟨segment_positive _ p.property.1 hq.1, hs s _ p.property _ hq⟩

/-- Pull a small box back from the prism. -/
def box (p : Space E) (ε : ℝ) : Set (Space E) :=
  {q | |t q - t p| < ε ∧ |u q - u p| < ε ∧ |v q - v p| < ε}

theorem isOpen_box (p : Space E) (ε : ℝ) : IsOpen (box p ε) :=
  (isOpen_lt (continuous_t.sub continuous_const).abs continuous_const).inter
    ((isOpen_lt (continuous_u.sub continuous_const).abs continuous_const).inter
      (isOpen_lt (continuous_v.sub continuous_const).abs continuous_const))

theorem mem_box (p : Space E) {ε : ℝ} (he : 0 < ε) : p ∈ box p ε := by
  simp [box, he]

theorem box_contracts (p : Space E) {ε : ℝ} (he : 0 < ε) :
    ContractibleSpace (above (box p ε)) := by
  refine null_segments (isOpen_box p ε) ⟨p, mem_box p he⟩ ?_
  rintro s q ⟨-, ht, hu, hv⟩ r ⟨-, ht', hu', hv'⟩
  exact ⟨mix_close s ht ht', mix_close s hu hu', mix_close s hv hv'⟩

/-- The positive part of the whole resolution similarly contracts. -/
theorem whole_contracts (E : Set ℝ) :
    ContractibleSpace (above (univ : Set (Space E))) :=
  null_segments isOpen_univ univ_nonempty fun _ _ _ _ _ ↦ mem_univ _

/-- Every map whose range meets just countably many
exceptional fibres is nullhomotopic. -/
theorem null_of_sites {M : Type*} [TopologicalSpace M]
    (f : C(M, Space E)) (h : (sites (range f)).Countable) :
    f.Nullhomotopic := by
  let g : C(M, (univ : Set (Space E))) := ⟨fun m ↦ ⟨f m, mem_univ _⟩,
    f.continuous.subtype_mk _⟩
  exact (null_of_above isOpen_univ (whole_contracts E) g h).comp_right
    ⟨Subtype.val, continuous_subtypeVal⟩

/-- In particular this holds for every map from a second countable
domain. -/
theorem Thin.null {M : Type*} [TopologicalSpace M]
    [SecondCountableTopology M] (h : Thin E) (f : C(M, Space E)) : f.Nullhomotopic :=
  null_of_sites f (h.countable_sites f.continuous)

end TopologyByExample.LuzinResolution
