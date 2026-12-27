/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.OrderRealizationMap
public import TopologyByExample.Spaces.BlowUp.BlowExterior
public import TopologyByExample.Spaces.BlowUp.BlowSimplex
public import TopologyByExample.Spaces.CWTubePiPivot
import Mathlib.Data.Set.Card

/-!
# A section missing every open top simplex in a manifold of face pairs

Place a fixed unused vertex in the second coordinate of every pair.
The resulting section has support in a copy of the first face order.
A strict chain in this suborder is too short to meet an open simplex
of the full manifold dimension.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

open Set Metric

namespace TopologyByExample.CWTube

open McCord BlowUp

variable {V : Type} (K : Complex V) (hg : Ghosts K 4)

/-- The order section with second coordinate a fixed ghost. -/
def ghostSection : Faces K →o Pairs K where
  toFun s := ⟨(s.val, {Pivot.ghost K hg}), s.property.1, singleton_nonempty _,
    disjoint_singleton_right.mpr (Pivot.ghost_out K hg s.property.2),
    s.property.2, Pivot.one K hg⟩
  monotone' _ _ h := ⟨h, le_rfl⟩

variable [Fintype V]

/-- Projecting the realised section back to the face complex is the identity. -/
theorem leftInverse_ghostSection :
    Function.LeftInverse (Realization.map (fst K)) (Realization.map (ghostSection K hg)) :=
  Realization.map_leftInverse _ fun _ ↦ rfl

variable {m : ℕ} (hV : Fintype.card V = 2 * m + 5)
  (s : Realization.Cell (Pairs K) (2 * (m + 1)))

include hV hg in
private theorem not_all_ghosts :
    ¬∀ p ∈ s.val, p.val.2 = {Pivot.ghost K hg} := by
  intro h
  let w (p : Pairs K) := p.val.1.ncard
  have hi : InjOn w s.val := by
    intro p hp q hq he
    apply Subtype.ext
    apply Prod.ext _ ((h p hp).trans (h q hq).symm)
    rcases s.property.1.total hp hq with h' | h'
    · exact eq_of_subset_of_ncard_le h'.1 he.ge
    · exact (eq_of_subset_of_ncard_le h'.1 he.le).symm
  have ha (p : Pairs K) (_ : p ∈ s.val) : w p ∈ Finset.range (2 * (m + 1)) := by
    have hs : p.val.1 ⊆ (range hg.choose)ᶜ := by
      rintro _ hx ⟨i, rfl⟩
      exact hg.choose_spec i (K.lower (singleton_subset_iff.mpr hx) p.property.2.2.2.1)
    have hc := ncard_le_ncard hs
    rw [ncard_compl, Nat.card_eq_fintype_card, hV,
      ncard_range_of_injective hg.choose.injective, Nat.card_fin] at hc
    rw [Finset.mem_range]
    unfold w
    omega
  have hle := Finset.card_le_card_of_injOn w ha hi
  rw [Finset.card_range, s.property.2] at hle
  omega

variable (hs : ∀ t : Finset (Pairs K), IsChain (· ≤ ·) (t : Set (Pairs K)) →
  t.card ≤ 2 * (m + 1) + 1)

include hV in
/-- The whole section lies outside the chosen top cell. -/
theorem ghostSection_exterior (x : Realization (Faces K)) :
    Realization.map (ghostSection K hg) x ∈ exterior (simplexBall s hs) := by
  rintro ⟨v, hv, he⟩
  apply not_all_ghosts K hg hV s
  intro p hp
  have h : 0 < (Realization.map (ghostSection K hg) x).weight p := by
    rw [← he]
    exact (mem_of_ball s ((ballCoordinates_ball v).mpr hv) p).mpr hp
  obtain ⟨q, _, rfl⟩ := (Realization.map_weight_pos _ _ _).mp h
  rfl

end TopologyByExample.CWTube
