/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.MartinPowerCentred

/-!
# Meeting activation and matching requests

Each coordinate must become active, each level attained and
each member of either dense set paired. These requirements are
upwards closed and dense.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

@[expose] public section

open Set Function

namespace TopologyByExample.MartinPower

open Cardinal SetTheory

variable {D E I : Type} (Q : I → Slot D E) (r : I)

namespace Condition

/-- All requirements on an eventual filter. -/
def request : I ⊕ ℕ ⊕ D ⊕ E → Set (Condition Q r)
  | .inl i => {p | i ∈ p.active}
  | .inr (.inl n) => {p | n ≤ p.level}
  | .inr (.inr (.inl d)) => {p | ∃ e, (d, e) ∈ p.pairs}
  | .inr (.inr (.inr e)) => {p | ∃ d, (d, e) ∈ p.pairs}

theorem upper (a : I ⊕ ℕ ⊕ D ⊕ E) : IsUpperSet (request Q r a) := by
  rcases a with i | n | d | e
  · exact fun _ _ h hp ↦ h.2.2.1 hp
  · exact fun _ _ h hp ↦ le_trans hp h.1
  · exact fun _ _ h ⟨e, he⟩ ↦ ⟨e, h.2.1 he⟩
  · exact fun _ _ h ⟨d, hd⟩ ↦ ⟨d, h.2.1 hd⟩

theorem cofinal (hf : Flexible Q r) (a : I ⊕ ℕ ⊕ D ⊕ E) : IsCofinal (request Q r a) := by
  intro p
  rcases a with i | n | d | e
  · obtain ⟨q, hpq, hi⟩ := p.add hf i
    exact ⟨q, hi, hpq⟩
  · obtain ⟨q, hpq, hn⟩ := p.higher n
    exact ⟨q, hn, hpq⟩
  · obtain ⟨e, he⟩ := hf.forward p.level p.pairs p.active p.root p.state p.valid d
    obtain ⟨q, hpq, hq⟩ := p.match_pair (d, e) he
    exact ⟨q, ⟨e, hq⟩, hpq⟩
  · obtain ⟨d, hd⟩ := hf.backward p.level p.pairs p.active p.root p.state p.valid e
    obtain ⟨q, hpq, hq⟩ := p.match_pair (d, e) hd
    exact ⟨q, ⟨d, hq⟩, hpq⟩

theorem generic [Countable D] [Countable E] {κ : Cardinal} (hκ : ℵ₀ ≤ κ)
    (hi : #I ≤ κ) (hc : #I ≤ 𝔠) (hma : MartinsAxiomSigmaCentred κ) (hf : Flexible Q r) :
    ∃ G : Set (Condition Q r), IsGenericFilter (range (request Q r)) G := by
  apply hma _ (sigma_centred Q r hc)
  · rintro _ ⟨a, rfl⟩
    exact ⟨upper Q r a, cofinal Q r hf a⟩
  refine Cardinal.mk_range_le.trans ?_
  simp only [mk_sum, lift_id, mk_nat]
  exact Cardinal.add_le_of_le hκ hi (Cardinal.add_le_of_le hκ hκ
    (Cardinal.add_le_of_le hκ (mk_le_aleph0.trans hκ) (mk_le_aleph0.trans hκ)))

end Condition

end TopologyByExample.MartinPower
