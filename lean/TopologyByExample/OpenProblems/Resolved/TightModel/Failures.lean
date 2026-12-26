/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.OpenProblems.Resolved.TightModel.ActualTest

/-!
# The finitely many possible locations of old failures

Read two labels in one condition. Every missed point in the
entire prefix of the generic selection then has a witness in
this finite condition.

This file was written by GPT-6.3 Astra (OpenAI's AI model) working under the direction of
Deklan Webster.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing.LevelSelection

open TransitiveModel TreePromises TreePromises.IdealRead Requests

variable {V : Set ZFSet.{u}} [TransitiveModel V]

namespace Chart

variable (D : Chart V) {M : CTM.{u}} (E : Chart M.carrier)
  {A B X Y L U W T R I f g a b x y z i j k m n p q r s t α β δ θ K : ZFSet.{u}}
  {G : Set ZFSet.{u}}

open CoherentTree SouslinPair BranchLadder

variable {F H J C d e v w : ZFSet.{u}}

open PPointLimit ProperIteration ENS PartitionTight Parts

variable {P Z l c γ τ : ZFSet.{u}}

namespace Selection

variable {D E} (P₀ : D.Selection) (P₁ : E.Selection)
  {H₀ : Set ZFSet.{u}} {u₀ l₀ : ZFSet.{u}}

/-- Each failure at or below e has a witness at or above it
in q, still at or below e. -/
theorem failed (hg : IsGeneric P₀.poset G) (hh : IsGeneric D.poset H₀)
    (hq : q ∈ G) (hx : x ∈ q) (hy : y ∈ q)
    (ha : P₀.deck.label x = a) (he : P₀.deck.label y = e)
    (hea : left e ∈ left a) (haH : point a ∈ H₀)
    (hi : i ∈ P₀.chosen G) (hie : left i ⊆ left e)
    (hf : ¬ D.Member H₀ (D.seen H₀ i) (P₀.choices.focus a e)) :
    ∃ z ∈ q, left i ⊆ P₀.deck.ht z ∧ P₀.deck.ht z ⊆ left e ∧
      ¬ D.Member H₀ (D.seen H₀ (P₀.deck.label z)) (P₀.choices.focus a e) := by
  subst a e
  have ha := P₀.choose hg hq hx
  have he := P₀.choose hg hq hy
  have hx' := P₀.height (P₀.deck.entry (hg.subset hq) hx)
  have hy' := P₀.height (P₀.deck.entry (hg.subset hq) hy)
  have ht : P₀.deck.ht y ⊆ P₀.deck.ht x := by
    rw [hx', hy']
    exact (isOrdinal_aleph1In.mem (P₀.small ha)).isTransitive _ hea
  have hm := (P₀.actual hg hh ha he hea haH hi hie).not.mpr hf
  obtain ⟨_, p, hp, u, hu, rfl⟩ := ZFSet.mem_sep.mp hi
  obtain ⟨r, hr, hrp, hrq⟩ := hg.directed hp hq
  obtain ⟨v, hv, hvu⟩ := (P₀.deck.le_iff.mp hrp).2.2.1 u hu
  have hv' := (P₀.height (P₀.deck.entry (hg.subset hr) hv)).trans (congrArg left hvu)
  have hve : P₀.deck.ht v ⊆ P₀.deck.ht y := by rwa [hv', hy']
  obtain ⟨z, hz, hvz, hze, hf'⟩ := (P₀.deck.le_iff.mp hrq).2.2.2.1 x hx y hy ht v hv hve
    (by unfold Deck.Pass; rwa [hvu])
  rw [hv'] at hvz
  rw [hy'] at hze
  refine ⟨z, hz, hvz, hze, ?_⟩
  rw [P₀.height (P₀.deck.entry (hg.subset hq) hz)] at hze
  exact (P₀.actual hg hh ha he hea haH (P₀.choose hg hq hz) hze).not.mp hf'

/-- The failures can be bounded by a finite set strictly below the centre. -/
theorem exceptions (hg : IsGeneric P₀.poset G) (hh : IsGeneric D.poset H₀)
    (ha : a ∈ P₀.chosen G) (he : e ∈ P₀.chosen G) (hea : left e ∈ left a)
    (haH : point a ∈ H₀) :
    ∃ F : Set ZFSet.{u}, F.Finite ∧ (∀ j ∈ F, j ∈ P₀.chosen G ∧ left j ∈ left e) ∧
      ∀ i ∈ P₀.chosen G, left i ⊆ left e →
        ¬ D.Member H₀ (D.seen H₀ i) (P₀.choices.focus a e) → ∃ j ∈ F, left i ⊆ left j := by
  obtain ⟨q, hq, x, hx, y, hy, hx', hy'⟩ := P₀.both hg ha he
  let F := {j | j ∈ P₀.deck.label '' {z | z ∈ q} ∧ left j ∈ left e}
  have hf : F.Finite :=
    ((P₀.deck.mem_lists.mp (hg.subset hq)).2.1.image _).subset fun _ h ↦ h.1
  refine ⟨F, hf, ?_, ?_⟩
  · rintro _ ⟨⟨z, hz, rfl⟩, h⟩
    exact ⟨P₀.choose hg hq hz, h⟩
  intro i hi hie h
  obtain ⟨z, hz, hiz, hze, hn⟩ := P₀.failed hg hh hq hx hy hx' hy' hea haH hi hie h
  have hz' := P₀.choose hg hq hz
  rw [P₀.height (P₀.deck.entry (hg.subset hq) hz)] at hiz hze
  refine ⟨_, ⟨⟨z, hz, rfl⟩, ?_⟩, hiz⟩
  rcases ((isOrdinal_aleph1In.mem (P₀.small hz')).subset_iff_eq_or_mem
    (isOrdinal_aleph1In.mem (P₀.small he))).mp hze with he' | h'
  · rw [P₀.unique hg hz' he he'] at hn
    exact (hn ⟨_, haH, (P₀.at_pair hg hh ha he hea haH).2.2.1⟩).elim
  exact h'

end Selection

end Chart

end TopologyByExample.Forcing.LevelSelection
