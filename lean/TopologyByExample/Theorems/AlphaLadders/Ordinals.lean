/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.AlphaLadders.Game
public import TopologyByExample.Spaces.LadderSystemPressingDown
public import TopologyByExample.Spaces.LadderSystemBounds

/-!
# Small games on ordinal ladders

When the ladders can be separated up to every bound, all subspaces
smaller than the cofinality admit winning neighbourhood strategies.
In particular every such compactum has the strongest α-property
when the cofinality is uncountable.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

public section

open Set Cardinal Order TopologicalSpace

namespace TopologyByExample.LadderSystems.Ladders

open Data Data.Space

variable {Γ T : Type} [LinearOrder Γ] {S : Set Γ} {L : Ladders S} {tag : ℕ → T}
  {κ : Cardinal}

private def coordinate (L : Ladders S) (tag : ℕ → T) : (L.system tag).Space → Γ
  | .tip i => i.val
  | .node u => u.1

/-- The tips in the closure of a small set are bounded, even when
the union of their ladders has many points outside the set. -/
theorem labels_bounded (P : Set (L.system tag).Space) (hp : #P < Order.cof Γ) :
    ∃ b, labels (closure P) ⊆ {i | i.val ≤ b} := by
  obtain ⟨b, hb⟩ := bounded (mk_image_le (f := coordinate L tag) (s := P) |>.trans_lt hp)
  refine ⟨b, fun i hi ↦ ?_⟩
  change tip i ∈ closure P at hi
  by_contra hn
  obtain ⟨m, hm⟩ := (L i).cofinal b (lt_of_not_ge hn)
  obtain ⟨p, hz, hz'⟩ := mem_closure_iff.mp hi _ ((L.system tag).isOpen_basic i m) rfl
  have ht := hb _ (mem_image_of_mem (coordinate L tag) hz')
  cases p with
  | tip j =>
    rw [tip_mem_basic.mp hz] at ht
    exact hn (show i.val < b from ht).le
  | node u =>
    obtain ⟨n, hmn, rfl⟩ := node_mem_basic.mp hz
    exact (hm.trans_le ((L i).strict.monotone hmn)).not_ge
      (show (L i).rung n < b from ht).le

/-- Below the cofinality, winning strategies on subspaces follow
from disjoint tails up to each bound. -/
theorem SeparatesInitial.small_w (h : L.SeparatesInitial tag)
    (hc : ℵ₀ < Order.cof Γ) (P : Set (OnePoint (L.system tag).Space))
    (hp : #P < Order.cof Γ) : WSpace P := by
  have := (L.system tag).t2
  apply (WSpace.small_iff_closure (X := (L.system tag).Space)
    (le_max_left ℵ₀ #P)).mpr _ P (le_max_right _ _)
  intro D hd
  obtain ⟨b, hb⟩ := labels_bounded D (hd.trans_lt (max_lt hc hp))
  exact ((h b).mono hb).metrizable

/-- In contrast to the global W-property, Fréchet selection and α₁
require only the bounded families here. -/
theorem SeparatesInitial.profile (h : L.SeparatesInitial tag)
    (hc : ℵ₀ < Order.cof Γ) :
    let X := OnePoint (L.system tag).Space
    (∀ P : Set X, P.Countable → SecondCountableTopology P) ∧
      FrechetUrysohnSpace X ∧ Alpha.Space .one X :=
  (L.system tag).countable_profile ((L.system tag).countable_w_iff.mp fun P hp ↦
    h.small_w hc P ((le_aleph0_iff_set_countable.mpr hp).trans_lt hc))

end TopologyByExample.LadderSystems.Ladders
