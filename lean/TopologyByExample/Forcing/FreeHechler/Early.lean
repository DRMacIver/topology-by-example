/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.FreeHechler.Opposite
public import TopologyByExample.Forcing.FormulaMeta.Forcing
import TopologyByExample.Forcing.SouslinFree.Ground

/-!
# Reading the data for separation and unpredictability

Only the part of the quaternary relation on countable ordinals matters. Together with
any chosen subset of the first uncountable ordinal it can be read at an earlier stage.
We retain names for both objects whose values depend on that initial segment.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

public section

universe u

namespace TopologyByExample.Forcing

open TransitiveModel CoherentNormality ForcingPoset

variable {M : CTM.{u}} {G : Set ZFSet.{u}}

namespace Book

variable {B : Book M} {S R : ZFSet.{u}}

local notation "W" => aleph1In M.carrier
local notation "P" => B.poset B.index_top

/-- Simultaneous names for an early relation and a subset of the first uncountable ordinal. -/
theorem early_relation (hg : IsGeneric P G) (hS : S ∈ (M.extend _ hg).carrier)
    (hs : S ⊆ W) (hR : R ∈ (M.extend _ hg).carrier) :
    ∃ γ ∈ aleph2In M.carrier, ∃ σ τ : (P).Name,
      (∀ x ∈ W, ∀ i ∈ ZFSet.omega, ∀ y ∈ W, ∀ j ∈ W,
        Rel₄ R x i y j ↔ Rel₄ (σ.eval hg) x i y j) ∧
      ∀ L, ∀ hl : IsGeneric P L, B.res L γ = B.res G γ → σ.eval hl = σ.eval hg ∧ τ.eval hl = S := by
  let X := ZFSet.prod W W
  have hw : W ∈ M.carrier := aleph1In_mem
  have hx : X ∈ M.carrier := prod_mem hw hw
  have hi := hasInjectionIn_card_prod_self hw isCardinalIn_aleph1In omega_subset_aleph1In
  let Y := R ∩ ZFSet.prod X X
  have hy : Y ∈ (M.extend _ hg).carrier :=
    inter_mem hR (subset_ext B.index_top hg (prod_mem hx hx))
  obtain ⟨γ, hγ, h⟩ := exists_stage_forall hg [S, Y] (by
    simp only [List.mem_cons, List.not_mem_nil, or_false, forall_eq_or_imp, forall_eq]
    exact ⟨⟨hS, _, hw, hasInjectionIn_refl hw, hs⟩, hy, _, prod_mem hx hx,
      hasInjectionIn_prod_of_bounds hw isCardinalIn_aleph1In omega_subset_aleph1In hx hx hi hi,
      fun _ hp ↦ (ZFSet.mem_inter.mp hp).2⟩)
  have hj := B.index_lt hγ
  have hK := res_generic B.index_top hj (B.index_subset hj) hg
  obtain ⟨σ, hσ⟩ := early_name hg hj (h hK Y (.tail _ (.head _)))
  obtain ⟨τ, hτ⟩ := early_name hg hj (h hK S (.head _))
  refine ⟨γ, hγ, σ, τ, fun x h₁ i h₂ y h₃ j h₄ ↦ ?_, fun L hl he ↦
    ⟨(hσ L hl he).trans (hσ G hg rfl).symm, hτ L hl he⟩⟩
  rw [hσ G hg rfl]
  exact ⟨fun h ↦ ZFSet.mem_inter.mpr ⟨h, ZFSet.pair_mem_prod.mpr
    ⟨ZFSet.pair_mem_prod.mpr ⟨h₁, omega_subset_aleph1In h₂⟩, ZFSet.pair_mem_prod.mpr ⟨h₃, h₄⟩⟩⟩,
    fun h ↦ (ZFSet.mem_inter.mp h).1⟩

end Book

end TopologyByExample.Forcing
