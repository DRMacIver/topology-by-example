/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.SparseTwin003
public import TopologyByExample.Spaces.UniformAttachment

/-!
# An isolated point shared by the limits of single ultrafilter spaces

Mark the limit in each of a discrete family of single ultrafilter
spaces. Adjoin one isolated point belonging to every neighbourhood of
every mark. The old isolated points remain isolated, and a compact set
meets the closed original space in just finitely many points.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public section

open Set Filter Topology

namespace TopologyByExample.MarkedUltrafilter

open UltrafilterAttachment SingleUltrafilter

/-- The common summand. -/
abbrev Branch := SingleUltrafilter (hyperfilter ℕ)

/-- The special point of the summand. -/
noncomputable abbrev limit : Branch := point (hyperfilter ℕ)

/-- Mark the limit in each copy. -/
noncomputable def marks (I : Type) : Set (I × Branch) := range (fun i ↦ (i, limit))

/-- Attach an isolated point over precisely those marks. -/
abbrev Space (I : Type) := UltrafilterAttachment (pure () : Ultrafilter Unit) (marks I)

variable {I : Type}

/-- The new point belongs to the space even if there are no summands. -/
theorem nonempty : Nonempty (Space I) := ⟨core ()⟩

/-- A point of the original space differs from the new point. -/
theorem nontrivial [Nonempty I] : Nontrivial (Space I) :=
  ⟨⟨core (), base (Classical.arbitrary I, limit), Sum.inl_ne_inr⟩⟩

/-- Countably many copies still give a countable space. -/
theorem countable [Countable I] : Countable (Space I) :=
  inferInstanceAs (Countable (Unit ⊕ (I × Branch)))

variable [TopologicalSpace I] [DiscreteTopology I]

/-- A compact subset projects onto only finitely many copies and finitely
many points of the common summand after removal of the new point. -/
theorem anticompact : AnticompactSpace (Space I) := by
  constructor
  intro S hs
  let b : I × Branch → Space I := base
  have hc : IsCompact (b ⁻¹' S) := isClosedEmbedding_base.isCompact_preimage hs
  have hi := (hc.image continuous_fst).finite_of_discrete
  have ht := anticompactSpace_hyperfilter.finite_of_isCompact _ (hc.image continuous_snd)
  have hfin : (b ⁻¹' S).Finite :=
    (hi.prod ht).subset fun x hx ↦ ⟨mem_image_of_mem _ hx, mem_image_of_mem _ hx⟩
  refine ((hfin.image b).insert (core ())).subset ?_
  rintro (a | d) hx
  · exact mem_insert _ _
  exact mem_insert_of_mem _ (mem_image_of_mem b (show d ∈ b ⁻¹' S from hx))

omit [DiscreteTopology I] in
private theorem open_point : IsOpen ({core ()} : Set (Space I)) := by
  refine ⟨?_, fun _ _ _ ↦ show core () ∈ ({core ()} : Set (Space I)) from rfl⟩
  have he : base ⁻¹' ({core ()} : Set (Space I)) = ∅ :=
    eq_empty_of_forall_notMem fun _ ↦ Sum.inr_ne_inl
  rw [he]
  exact isOpen_empty

private theorem isolated (i : I) {z : Branch} (hz : z ≠ limit) :
    IsOpen ({base (i, z)} : Set (Space I)) := by
  rw [← image_singleton]
  refine ⟨?_, ?_⟩
  · rw [preimage_image_eq _ (show Function.Injective base from Sum.inr_injective),
      ← singleton_prod_singleton]
    exact (isOpen_discrete _).prod (isOpen_singleton_of_ne hz)
  rintro _ ⟨_, rfl, rfl⟩ hm
  obtain ⟨j, h⟩ := (show (i, z) ∈ marks I from hm)
  exact (hz (congrArg Prod.snd h.symm)).elim

/-- The isolated points are dense, hence the space is Baire. -/
theorem baire : BaireSpace (Space I) where
  baire_property _ _ hd := by
    refine dense_iff_inter_open.mpr fun W hw hn ↦ ?_
    have hex : ∃ x ∈ W, IsOpen ({x} : Set (Space I)) := by
      obtain ⟨a | ⟨i, z⟩, hx⟩ := hn
      · exact ⟨core (), hx, open_point⟩
      by_cases hz : z = limit
      · subst z
        exact ⟨core (), hw.2 (base (i, limit)) hx (mem_range_self i), open_point⟩
      exact ⟨_, hx, isolated i hz⟩
    obtain ⟨x, hx, ho⟩ := hex
    refine ⟨x, hx, mem_iInter.mpr fun n ↦ ?_⟩
    obtain ⟨y, rfl, hy⟩ := dense_iff_inter_open.mp (hd n) {x} ho (singleton_nonempty x)
    exact hy

/-- With one summand only the marked point is nonisolated. -/
theorem almostDiscrete : AlmostDiscreteSpace (Space Unit) := by
  refine ⟨⟨base ((), limit), ?_, ?_⟩⟩
  · intro h
    have he : core () ∈ ({base ((), limit)} : Set (Space Unit)) :=
      h.2 (base ((), limit)) rfl (mem_range_self ())
    exact Sum.inl_ne_inr he
  rintro (a | ⟨i, z⟩) hx
  · exact open_point
  exact isolated i (fun h ↦ hx (congrArg (fun y ↦ base (i, y)) h))

end TopologyByExample.MarkedUltrafilter
