/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.FiniteRows.Basic
public import TopologyByExample.Theorems.PointGames
public import TopologyByExample.Theorems.PiBases
import all TopologyByExample.Theorems.Sapirovskii.Basic
import all TopologyByExample.Theorems.PointGames

/-!
# Neighbourhood games for finite row complements

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

@[expose] public noncomputable section

open Set Filter Topology TopologicalSpace Function

namespace TopologyByExample.FiniteRows

universe u v

variable {X : Type u} [TopologicalSpace X] {I : Type v} {p : X → I}

namespace Rows

/-- The neighbourhood player bars previously played rows, except for
the designated point itself. -/
theorem w_space (h : Rows p) : WSpace X := by
  let U (x : X) (n : ℕ) (t : Fin n → X) := (p ⁻¹' range (p ∘ t) \ {x})ᶜ
  refine ⟨fun x ↦ ⟨U x, fun n t ↦ ?_, fun s hs ↦ ?_⟩⟩
  · have hf : (p '' (p ⁻¹' range (p ∘ t) \ {x})).Finite :=
      (finite_range (p ∘ t)).subset (fun _ ⟨_, hx, he⟩ ↦ he ▸ hx.1)
    exact (h.closed hf).isOpen_compl.mem_nhds (fun hn ↦ hn.2 rfl)
  refine tendsto_nhds.mpr fun V hv hx ↦ ?_
  apply atTop_le_cofinite
  apply mem_cofinite.mpr
  have hn : ∀ i j, s j ∉ V → i < j → p (s i) ≠ p (s j) := by
    intro i j hj hij he
    exact hs j ⟨⟨⟨i, hij⟩, he⟩, fun hm ↦ hj ((show s j = x from hm).symm ▸ hx)⟩
  refine Set.Finite.of_injOn (f := p ∘ s) (fun _ hy ↦ mem_image_of_mem p hy)
    ?_ ((h V).mp hv ⟨x, hx⟩)
  exact fun i hi j hj he ↦ le_antisymm (le_of_not_gt fun ht ↦ hn _ _ hi ht he.symm)
    (le_of_not_gt fun ht ↦ hn _ _ hj ht he)

/-- A countable intersection of nonempty open sets misses points
from only countably many rows. -/
theorem common_row (h : Rows p) (hi : ¬(range p).Countable)
    {B : Set (Set X)} (hc : B.Countable) (hb : ∀ V ∈ B, IsOpen V ∧ V.Nonempty)
    {A : Set I} (ha : A.Countable) : ∃ x, p x ∉ A ∧ ∀ V ∈ B, x ∈ V := by
  have ht := ha.union (hc.biUnion fun V hv ↦ ((h V).mp (hb _ hv).1 (hb _ hv).2).countable)
  obtain ⟨_, ⟨x, rfl⟩, hx⟩ := not_subset.mp (show ¬range p ⊆ _ from fun hs ↦ hi (ht.mono hs))
  exact ⟨x, fun he ↦ hx (Or.inl he), fun V hv ↦ by_contra fun hn ↦
    hx (Or.inr (mem_iUnion₂.mpr ⟨V, hv, mem_image_of_mem p hn⟩))⟩

/-- With uncountably many occupied rows, returning the current
neighbourhood suffices in the strong Choquet game. -/
theorem choquet (h : Rows p) (hi : ¬(range p).Countable) : StronglyChoquetSpace X := by
  refine ⟨fun _ _ u ↦ u.2, fun _ _ _ hu ↦ ⟨hu, Subset.rfl⟩, fun s hs _ ↦ ?_⟩
  let U := fun n ↦ interior (s n).2
  have ho : ∀ V ∈ range U, IsOpen V ∧ V.Nonempty := by
    rintro _ ⟨n, rfl⟩
    exact ⟨isOpen_interior, _, mem_interior_iff_mem_nhds.mpr (hs n)⟩
  obtain ⟨x, -, hx⟩ := h.common_row hi (countable_range U) ho countable_empty
  exact ⟨x, fun n ↦ interior_subset (hx _ (mem_range_self n))⟩

/-- No singleton can be a Gδ with uncountably many occupied rows. -/
theorem not_gdelta (h : Rows p) (hi : ¬(range p).Countable) (x : X) :
    ¬IsGδ ({x} : Set X) := by
  rintro ⟨B, hb, hc, he⟩
  have hx : x ∈ ⋂₀ B := he ▸ mem_singleton x
  obtain ⟨y, hy, hm⟩ := h.common_row hi hc
    (fun V hv ↦ ⟨hb _ hv, x, mem_sInter.mp hx _ hv⟩) (countable_singleton (p x))
  have heq : y = x := show y ∈ ({x} : Set X) from he.symm ▸ mem_sInter.mpr hm
  exact hy (congrArg p heq)

/-- No countable family of nonempty open sets is a local π-base. -/
theorem not_pi (h : Rows p) (hi : ¬(range p).Countable) : ¬CountablePiCharacter X := by
  intro hp
  have := h.t1
  obtain ⟨_, x, rfl⟩ := (show (range p).Infinite from fun hf ↦ hi hf.countable).nonempty
  obtain ⟨B, ⟨hb, hr⟩, hc⟩ := hp.out x
  obtain ⟨y, hy, hm⟩ := h.common_row hi hc hb (countable_singleton (p x))
  obtain ⟨V, hv, hs⟩ := hr _ (isClosed_singleton (x := y)).isOpen_compl
    (fun he ↦ hy (congrArg p (show x = y from he).symm))
  exact hs (hm _ hv) rfl

end Rows

end TopologyByExample.FiniteRows
