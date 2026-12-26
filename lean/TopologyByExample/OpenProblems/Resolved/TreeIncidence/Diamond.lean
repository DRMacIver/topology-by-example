/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.OpenProblems.Resolved.TreeIncidence.Guess

/-!
# Diamond on stationary sets of countable cofinality in ω₂

The second part of Shelah's argument in *Diamonds* (2010). Each initial-segment
candidate that fails a test fails at a particular countable ordinal. A bound
on these failure times suffices to read the next test correctly.

This file was written by GPT-6.3 Astra (OpenAI's AI model) working under the direction of
Deklan Webster.
-/

public section

namespace TopologyByExample.CompactHausdorff

open Set Topology Order Cardinal

local notation "I" => OrdinalCombinatorics.OmegaOne
local notation "J" => RudinDowker.Index 1

variable {L : Type} [Countable L] [Inhabited L]

private def candidates (D : J → Set (J × J)) (W : J → I → J → L) (i : I)
    (v : ∀ j, j < i → J → L) (a x : J) : Set (J × J) :=
  {p | p ∈ D a ∧ x < p.1 ∧ ∀ j (h : j < i), ∀ y < p.1, W p.2 j y = v j h y}

private noncomputable def predict (D : J → Set (J × J)) (W : J → I → J → L) (i : I)
    (v : ∀ j, j < i → J → L) (a x : J) : L := by
  classical
  exact if h : (candidates D W i v a x).Nonempty then W h.choose.2 i x else default

private theorem stabilise (S : Set (J × J)) (hs : S.Countable) (R : (J × J) → I → Prop) :
    ∃ i, ∀ p ∈ S, (∀ j < i, R p j) → R p i := by
  classical
  let F := {p | p ∈ S ∧ ∃ i, ¬ R p i}
  have hf : F.Countable := hs.mono fun _ hp ↦ hp.1
  have : Countable F := hf.to_subtype
  let f (p : F) := p.property.2.choose
  obtain ⟨i, hi⟩ := OrdinalCombinatorics.exists_bound_of_countable
    (countable_range f)
  refine ⟨i, fun p hp h ↦ ?_⟩
  by_contra h'
  let q : F := ⟨p, hp, i, h'⟩
  exact q.property.2.choose_spec (h (f q) (hi (mem_range_self q)))

/-- Diamond for countable alphabets at every stationary set of cuts of
countable cofinality in ω₂, assuming the power set of ω₁ has size ℵ₂. -/
theorem diamond_large (h : (2 : Cardinal.{0}) ^ ℵ₁ = ℵ_ 2)
    {T : Set J} (ht : IsStationary T) (hc : ∀ a ∈ T, CountableCut a) :
    ∃ d : J → J → L, ∀ f : J → L,
      IsStationary {a | a ∈ T ∧ ∀ x < a, d a x = f x} := by
  classical
  obtain ⟨D, hd, W, hw⟩ := guess_segments (L := L) h ht hc
  by_contra! hn
  choose g hg using hn
  let step (i : I) (v : ∀ j, j < i → J → L) := g (predict D W i v)
  let Z := wellFounded_lt.fix (C := fun _ : I ↦ J → L) step
  have hbad (i : I) : ¬ IsStationary
      {a | a ∈ T ∧ ∀ x < a, predict D W i (fun j _ ↦ Z j) a x = Z i x} := by
    have hzi : Z i = step i (fun j _ ↦ Z j) := WellFounded.fix_eq _ _ _
    rw [hzi]
    exact hg _
  choose C hC hdis using fun i ↦ not_isStationary_iff.mp (hbad i)
  obtain ⟨a, ⟨ha, hgood⟩, haC⟩ := hw Z (IsClub.iInter large_cof_ne
    (by simpa only [lift_id] using large_cof) hC)
  obtain ⟨i, hi⟩ := stabilise _ (hd a)
    (fun p j ↦ ∀ y < p.1, W p.2 j y = Z j y)
  refine disjoint_left.mp (hdis i) ⟨ha, fun x hx ↦ ?_⟩ (mem_iInter.mp haC i)
  obtain ⟨p, hp, hxp, he⟩ := hgood x hx
  have hm : (candidates D W i (fun j _ ↦ Z j) a x).Nonempty :=
    ⟨p, hp, hxp, fun j _ ↦ he j⟩
  unfold predict
  rw [dite_eq_left hm]
  obtain ⟨hp', hx', he'⟩ := hm.choose_spec
  exact hi _ hp' he' x hx'

end TopologyByExample.CompactHausdorff
