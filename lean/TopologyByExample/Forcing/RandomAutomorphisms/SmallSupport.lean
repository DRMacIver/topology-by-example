/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.RandomAutomorphisms.Blocks
import TopologyByExample.Forcing.Preservation.NiceNames
import TopologyByExample.Forcing.Random.CantorReals

/-!
# A small set of coordinates for a name

The name of a subset of a set of size at most μ uses at most μ coordinates, since each
membership question is decided by a countable antichain of conditions with countable supports.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.RandomAutomorphisms

open Forcing Forcing.TransitiveModel

open Forcing.RandomColumns Forcing.RandomPartition

variable {M : CTM.{u}} {κ μ D τ : ZFSet.{u}} (hκ : κ ∈ M.carrier) (hω : ZFSet.omega ⊆ κ)

/-- Read the part in `D` of the value of any name `τ`, using at most `μ` coordinates. -/
theorem exists_support (hμ : μ ∈ M.carrier) (ho : μ.IsOrdinal) (hw : ZFSet.omega ⊆ μ)
    (hD : D ∈ M.carrier) (hi : HasInjectionIn M.carrier D μ) (hτ : τ ∈ M.carrier)
    (hn : IsName (randomPoset M.carrier κ hκ hω).P τ) :
    ∃ S, Small M.carrier μ S ∧ ∀ x y, Gen hκ hω x → Gen hκ hω y →
      (∀ ξ ∈ S, x ξ = y ξ) → ∀ d ∈ D,
        d ∈ val (pointFilter M hκ hω x) τ ↔ d ∈ val (pointFilter M hκ hω y) τ := by
  let P := randomPoset M.carrier κ hκ hω
  obtain ⟨A, hA, -, hval⟩ := ccc_nice_antichain_map M P hD hτ hn
  have hs := randomPoset_support_card_le hκ hω hD hμ ho hw hi hA
  refine ⟨_, hs, fun x y hx hy h d hd ↦ ?_⟩
  rw [hval d hd _ hx, hval d hd _ hy]
  have ha := (mem_funsIn hD (antichainsIn_mem P)).mp hA
  have hd' := (mem_antichainsIn P).mp (apply_mem_codomain ha.2 hd)
  refine exists_congr fun p ↦ and_congr_right fun hp ↦ ?_
  obtain ⟨e, T, rfl⟩ := exists_eq_cond hκ hω (hd'.2.1 hp)
  obtain ⟨he, hei, -, hT, ht, -⟩ := (cond_iff hκ hω).mp (hd'.2.1 hp)
  refine mem_pointFilter_iff_of_agree hκ hω fun ξ hξ ↦ h ξ ?_
  obtain ⟨i, hi⟩ := mem_ran.mp hξ
  obtain ⟨hiw, hξκ⟩ := ZFSet.pair_mem_prod.mp (hei.1.1 hi)
  exact ZFSet.mem_sep.mpr ⟨hξκ, d, hd, _, hp, e, (mem_funsIn omega_mem hκ).mpr ⟨he, hei.1⟩,
    T, (mem_powersetIn rndBinSeqs_mem).mpr ⟨hT, ht.1.1⟩, rfl, i, hiw, hi⟩

end TopologyByExample.RandomAutomorphisms
