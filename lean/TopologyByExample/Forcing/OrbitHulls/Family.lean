/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Submodels.CountableModel
import TopologyByExample.Forcing.LadderRows.HeightModel
import TopologyByExample.Forcing.Submodels.SkolemClub
import TopologyByExample.Forcing.Definability.Choice

/-!
# Heights of submodels containing a given stage

Keep all the Skolem hulls of countable sets containing the fixed parameters
in a sufficiently large H(θ). Record, for each stage, the heights of those
hulls which contain that stage. Both the family and the resulting sequence
of sets of heights belong to the ground model.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

public section

universe u

namespace TopologyByExample.Forcing.OrbitHulls

open TransitiveModel

variable {V : Set ZFSet.{u}} [TransitiveModel V] {X H : ZFSet.{u}}

local notation "W" => aleph1In V
local notation "κ" => aleph2In V

/-- One family of submodels with the chosen parameters covers all countable
subsets of the given set. -/
theorem exists_family (hX : X ∈ V) (l : List ZFSet.{u}) (hl : ∀ x ∈ l, x ∈ V) :
    ∃ H ∈ V, (∀ K ∈ H, (∃ θ, PPointLimit.Model V θ K) ∧ ∀ x ∈ l, x ∈ K) ∧
      ∀ E ∈ V, E ⊆ X → IsCountableIn V E → ∃ K ∈ H, E ⊆ K := by
  obtain ⟨a, ha, hp⟩ := PPointLimit.exists_parameter hl
  obtain ⟨θ, hθ, hr, h1, hb⟩ := exists_regular_uncountable_cardinal_with (upair_mem ha hX)
  let D := heredCardLtIn V θ
  have hd : D ∈ V := heredCardLtIn_mem hθ
  have ht : ZFSet.IsTransitive D := heredCardLtIn_isTransitive hθ hr.1
  have haD : a ∈ D := ht _ hb (by simp)
  have hxD : X ∈ D := ht _ hb (by simp)
  obtain ⟨R, hR, hw⟩ := exists_strictWellOrder_mem hd
  obtain ⟨P, hP, he⟩ : ∃ P, Definable2 V P ∧ ∀ Y K, P Y K ↔ K = skolemHull D R Y :=
    ⟨_, definable2_skolemHull hd hR, fun _ _ ↦ Iff.rfl⟩
  let H := ZFSet.sep (fun K ↦ ∃ Y ∈ cntSubsetsIn V D, a ∈ Y ∧ P Y K) (powersetIn V D)
  have hc := cntSubsetsIn_mem hd
  have hH : H ∈ V := sep_mem_of_definable (by zfdef [hP]) (powersetIn_mem hd)
  refine ⟨H, hH, fun K hk ↦ ?_, fun E hm hs hc ↦ ?_⟩
  · obtain ⟨-, Y, hy, hay, hk⟩ := ZFSet.mem_sep.mp hk
    obtain ⟨hy, hs, hc⟩ := (mem_cntSubsetsIn hd).mp hy
    rw [(he _ _).mp hk]
    have hm := PPointLimit.model_hull hθ hr h1 hR hw hy hs hc
    exact ⟨⟨θ, hm⟩, hp _ _ hm (skolemHull_subset_base hs hay)⟩
  have hy := insert_mem ha hm
  have hs' : insert a E ⊆ D := fun x hx ↦ (ZFSet.mem_insert_iff.mp hx).elim
    (fun he ↦ he ▸ haD) (fun h ↦ ht _ hxD (hs h))
  exact ⟨_, ZFSet.mem_sep.mpr ⟨(mem_powersetIn hd).mpr ⟨skolemHull_mem hd hR hy,
    skolemHull_subset_ambient⟩, insert a E, (mem_cntSubsetsIn hd).mpr
      ⟨hy, hs', isCountableIn_insert ha hm hc⟩, ZFSet.mem_insert _ _, (he _ _).mpr rfl⟩,
    fun _ h ↦ skolemHull_subset_base hs' (ZFSet.mem_insert_of_mem _ h)⟩

/-- Form the list of sets of heights using the whole family at once. -/
theorem exists_heights (hh : H ∈ V) :
    ∃ C ∈ V, ZFSet.IsFunc κ (powersetIn V W) C ∧
      ∀ α ∈ κ, ∀ δ, δ ∈ apply C α ↔ δ ∈ W ∧ ∃ K ∈ H, α ∈ K ∧ δ = K ∩ W := by
  have hw := aleph1In_mem (M := V)
  have hκ := aleph2In_mem (M := V)
  obtain ⟨C, hc, hf, hs⟩ := exists_selector_of_definable hκ (powersetIn_mem hw)
    (P := fun α X ↦ ∀ δ ∈ W, δ ∈ X ↔ ∃ K ∈ H, α ∈ K ∧ δ = K ∩ W)
    (by zfdef) fun α hα ↦ by
      have hm := trans hκ hα
      exact ⟨_, (mem_powersetIn hw).mpr
        ⟨sep_mem_of_definable (P := fun δ ↦ ∃ K ∈ H, α ∈ K ∧ δ = K ∩ W) (by zfdef) hw,
          ZFSet.sep_subset⟩, fun _ hδ ↦ ZFSet.mem_sep.trans (and_iff_right hδ)⟩
  refine ⟨C, hc, hf, fun α hα δ ↦ ?_⟩
  have hs' := ((mem_powersetIn hw).mp (apply_mem_codomain hf hα)).2
  exact ⟨fun h ↦ ⟨hs' h, (hs α hα δ (hs' h)).mp h⟩, fun h ↦ (hs α hα δ h.1).mpr h.2⟩

end TopologyByExample.Forcing.OrbitHulls
