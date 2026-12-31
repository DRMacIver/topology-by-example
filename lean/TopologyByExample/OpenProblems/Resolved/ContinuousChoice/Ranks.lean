/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.OpenProblems.RecentProgress3Part2
public import Mathlib.Topology.InductiveDimension.Classes

/-!
# Successive removal of isolated points

Remove the finite set chosen in each nonempty closed remainder. The
intersection of all earlier remainders after removal gives the next closed
set even at a limit stage. The process exhausts the space on any well-order
of sufficiently large cardinality.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/


@[expose] public noncomputable section

open Set Filter Topology Function
open Cardinal hiding univ

namespace TopologyByExample.OpenProblems.Resolved.ContinuousChoice

open RecentProgress3Part2


/-- A continuous multiselection taking values among the isolated points. -/
structure Choice (X : Type) [TopologicalSpace X] where
  /-- The chosen nonempty closed set. -/
  Φ : VietorisHyperspace X → VietorisHyperspace X
  /-- Upper semicontinuity. -/
  upper : IsUscMulti Φ
  /-- Lower semicontinuity. -/
  lower : IsLscMulti Φ
  /-- Only isolated points of the argument are selected. -/
  sel : ∀ F, (Φ F).val ⊆ F.val ∧ ∀ x ∈ (Φ F).val, ∃ U, IsOpen U ∧ F.val ∩ U = {x}

variable {X I : Type} [TopologicalSpace X]

namespace Choice

/-- Extend the multiselection by the empty set. -/
def pick (p : Choice X) (F : Set X) : Set X :=
  {x | ∃ h : IsClosed F ∧ F.Nonempty, x ∈ (p.Φ ⟨F, h⟩).val}

variable (p : Choice X) {F : Set X}

theorem pick_eq (h : IsClosed F ∧ F.Nonempty) : p.pick F = (p.Φ ⟨F, h⟩).val :=
  Set.ext fun _ => ⟨fun ⟨_, hx⟩ => hx, fun hx => ⟨h, hx⟩⟩

theorem sub (F : Set X) : p.pick F ⊆ F := fun _ ⟨h, hx⟩ => (p.sel ⟨F, h⟩).1 hx

theorem isolated {x : X} (hx : x ∈ p.pick F) :
    ∃ U, IsOpen U ∧ F ∩ U = {x} := by
  obtain ⟨h, hx⟩ := hx
  exact (p.sel ⟨F, h⟩).2 _ hx

theorem finite [CompactSpace X] (F : Set X) : (p.pick F).Finite := by
  rcases (p.pick F).eq_empty_or_nonempty with h | ⟨_, h, _⟩
  · exact h ▸ finite_empty
  apply IsCompact.finite
  · rw [p.pick_eq h]
    exact (p.Φ _).property.1.isCompact
  refine isDiscrete_iff_forall_mem_exists_isOpen.mpr fun x hx => ?_
  obtain ⟨U, hu, he⟩ := p.isolated hx
  refine ⟨U, hu, subset_antisymm ((inter_subset_inter_right U (p.sub F)).trans ?_) ?_⟩
  · rw [inter_comm, he]
  · exact singleton_subset_iff.mpr ⟨(show x ∈ F ∩ U from he ▸ rfl).2, hx⟩

theorem closed_rest (h : IsClosed F) : IsClosed (F \ p.pick F) := by
  apply isClosed_of_closure_subset
  intro x hx
  refine ⟨closure_minimal sdiff_subset h hx, fun hp => ?_⟩
  obtain ⟨U, hu, he⟩ := p.isolated hp
  obtain ⟨y, hy, hf, hn⟩ := mem_closure_iff.mp hx U hu
    (show x ∈ F ∩ U from he ▸ rfl).2
  have ey : y ∈ ({x} : Set X) := he ▸ (show y ∈ F ∩ U from ⟨hf, hy⟩)
  exact hn ((mem_singleton_iff.mp ey).symm ▸ hp)

/-- Every closed connected component is a singleton. -/
theorem disconnected [T2Space X] (p : Choice X) : TotallyDisconnectedSpace X := by
  refine totallyDisconnectedSpace_iff_connectedComponent_subsingleton.mpr fun x => ?_
  let F := connectedComponent x
  have hc : IsClosed F := isClosed_connectedComponent
  have hx : x ∈ F := mem_connectedComponent
  obtain ⟨z, hz⟩ : (p.pick F).Nonempty := by
    rw [p.pick_eq ⟨hc, x, hx⟩]
    exact (p.Φ _).property.2
  obtain ⟨U, ho, he⟩ := p.isolated hz
  have hsub (y : X) (hy : y ∈ F) : y = z := by
    by_contra hn
    have hzu : z ∈ F ∩ U := he ▸ rfl
    have hcov : F ⊆ U ∪ {z}ᶜ := by
      intro a _
      by_cases ha : a = z
      · exact Or.inl (ha.symm ▸ hzu.2)
      · exact Or.inr ha
    obtain ⟨a, ha, hau, hna⟩ := isPreconnected_connectedComponent U {z}ᶜ ho
      isClosed_singleton.isOpen_compl hcov ⟨z, hzu⟩ ⟨y, hy, hn⟩
    exact hna (he ▸ (show a ∈ F ∩ U from ⟨ha, hau⟩))
  exact fun y hy z hz => (hsub y hy).trans (hsub z hz).symm

end Choice

/-- A rank such that each level is exactly the selection on the
corresponding closed final segment. -/
structure Run (p : Choice X) (I : Type) [LinearOrder I] where
  /-- The stage at which a point is removed. -/
  rank : X → I
  /-- Remainders are closed. -/
  closed : ∀ i, IsClosed {x | i ≤ rank x}
  /-- The points removed at a stage are precisely the chosen ones. -/
  level : ∀ i, {x | rank x = i} = p.pick {x | i ≤ rank x}

variable [LinearOrder I] [WellFoundedLT I]

/-- The construction terminates before reaching any larger cardinal. -/
theorem run_exists (p : Choice X) (hbig : #X < #I) : Nonempty (Run p I) := by
  let step (i : I) (f : ∀ j, j < i → Set X) :=
    ⋂ j, ⋂ h : j < i, (f j h \ p.pick (f j h))
  let F := wellFounded_lt.fix (C := fun _ => Set X) step
  have eq (i : I) : F i = ⋂ j, ⋂ _ : j < i, (F j \ p.pick (F j)) :=
    wellFounded_lt.fix_eq (C := fun _ => Set X) step i
  have low (x : X) (i : I) :
      x ∈ F i ↔ ∀ j < i, x ∈ F j ∧ x ∉ p.pick (F j) := by
    rw [eq, mem_iInter₂]
    rfl
  have hc (i : I) : IsClosed (F i) := by
    refine wellFounded_lt.induction (C := fun j => IsClosed (F j)) i ?_
    intro i ih
    rw [eq]
    exact isClosed_iInter fun j => isClosed_iInter fun hj => p.closed_rest (ih j hj)
  have unique {x : X} {i j : I} (hi : x ∈ p.pick (F i)) (hj : x ∈ p.pick (F j)) : i = j := by
    rcases lt_trichotomy i j with h | h | h
    · exact ((low x j |>.mp (p.sub _ hj) i h).2 hi).elim
    · exact h
    · exact ((low x i |>.mp (p.sub _ hi) j h).2 hj).elim
  have stop : ∃ i, F i = ∅ := by
    by_contra! h
    have ne (i : I) : (p.pick (F i)).Nonempty := by
      rw [p.pick_eq ⟨hc _, h i⟩]
      exact (p.Φ _).property.2
    choose f hf using ne
    exact hbig.not_ge (mk_le_of_injective (show Injective f from fun i j e =>
      unique (hf i) (e.symm ▸ hf j)))
  obtain ⟨b, hb⟩ := stop
  have hit (x : X) : ∃ i, x ∈ p.pick (F i) := by
    by_contra! hx
    have all (i : I) : x ∈ F i := by
      refine wellFounded_lt.induction (C := fun j => x ∈ F j) i ?_
      intro i ih
      exact (low x i).mpr fun j hj => ⟨ih j hj, hx j⟩
    exact notMem_empty x (hb ▸ all b)
  choose r hr using hit
  have ht (i : I) : {x | i ≤ r x} = F i := by
    ext x
    constructor
    · intro h
      rcases (show i ≤ r x from h).eq_or_lt with he | hl
      · rw [he]
        exact p.sub _ (hr x)
      · exact ((low _ _).mp (p.sub _ (hr x)) i hl).1
    · intro h
      exact le_of_not_gt fun hn => ((low _ _).mp h _ hn).2 (hr x)
  refine ⟨r, fun i => by rw [ht]; exact hc i, fun i => ?_⟩
  rw [ht]
  ext x
  exact ⟨fun h => (show r x = i from h) ▸ hr x, fun hx => unique (hr x) hx⟩

end TopologyByExample.OpenProblems.Resolved.ContinuousChoice
