/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.PfaCharacter.Game

/-!
# Finite chains selected by PFA

Cover all countable ordinals with the indices of marks in a single directed family.
At each ordinal keep the least mark crossing it in the chosen finite chain.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

namespace TopologyByExample.PfaCharacter

open Set Topology TopologicalSpace OrdinalCombinatorics CompactHausdorff

variable {X : Type} [TopologicalSpace X]

open Order SetTheory Cardinal
open scoped TopologyByExample

local notation "I₁" => OrdinalCombinatorics.OmegaOne

variable [CompactSpace X] [T2Space X]

/-- The marks in a single selected condition on either side of a cut. -/
def Crosses (p : Position X) (a : Mark X) (i : OrdinalCombinatorics.OmegaOne) : Prop :=
  a ∈ p.marks ∧ i ≤ a.y.index ∧ ∀ b ∈ p.marks, i ≤ b.y.index → a.y.index ≤ b.y.index

theorem directed_family [CountablyTightSpace X] [Nonempty X] (hp : PFA) (hx : NoSingleton X) :
    ∃ (p : I₁ → Position X) (a : I₁ → Mark X), (∀ i, Crosses (p i) (a i) i) ∧
      ∀ i j, Compatible (p i) (p j) := by
  let D (i : I₁) : Set (Position X) := {q | ∃ b ∈ q.marks, i ≤ b.y.index}
  have hd (d) (h : d ∈ range D) : IsCofinal d := by
    obtain ⟨i, rfl⟩ := h
    intro p
    obtain ⟨q, hq, b, hb, -, hi⟩ := master hx p (fun _ ↦ ∅) i
    exact ⟨q, ⟨b, hb, hi.le⟩, hq⟩
  have hcard : #I₁ = (ℵ₁ : Cardinal.{0}) := by
    simp only [OrdinalCombinatorics.OmegaOne, RudinDowker.cardinal_index 0,
      CharP.cast_eq_zero, zero_add]
  obtain ⟨G, hg, hm⟩ := pfa_iff_cofinal.mp hp (Position X) (proper hx) (range D) hd
    (mk_range_le.trans_eq hcard)
  have he (i : I₁) : ∃ p ∈ G, ∃ a, Crosses p a i := by
    obtain ⟨p, hpg, hpi⟩ := hm (D i) (mem_range_self i)
    obtain ⟨b, hb, hl⟩ := Set.exists_min_image {a ∈ p.marks | i ≤ a.y.index}
      (fun a ↦ a.y.index) (p.finite.sep _) hpi
    exact ⟨p, hpg, b, hb.1, hb.2, fun a ha hi ↦ hl a ⟨ha, hi⟩⟩
  choose p hpg a ha using he
  refine ⟨p, a, ha, fun i j ↦ ?_⟩
  obtain ⟨r, -, hi, hj⟩ := hg.2.1 _ (hpg i) _ (hpg j)
  exact ⟨r, hi, hj⟩

end TopologyByExample.PfaCharacter
