/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.FreeBranches.Packets
import TopologyByExample.Forcing.PartitionForcing.Definability

/-!
# Transferring predense sets to the ground model

The family to be reflected consists of the old subsets of a new
table of positive decisions. The countable chain condition gives an
old subset for each request, and the tests on finite collections
of decisions are expressed entirely in terms of the old order.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public noncomputable section

universe u

namespace TopologyByExample.Forcing.FreeBranches

open TransitiveModel

variable {M : CTM.{u}} {P Q : ForcingPoset M.carrier} {G : Set ZFSet.{u}}
  {E p D : ZFSet.{u}}

local notation "W" => aleph1In M.carrier
local notation "Z" => ZFSet.prod P.P W

/-- Reflect a table from a countably closed extension in which the
old order is still ccc. -/
theorem reflect_decisions (hc : IsCountablyClosedIn M.carrier Q) (hg : IsGeneric Q G)
    (hp : HasCCC (M.extend _ hg).carrier (P.lift (subset_genericExtension _ hg.one_mem)))
    (hE : E ∈ M.carrier) (hpm : p ∈ P.P) (hD : D ∈ (M.extend _ hg).carrier)
    (hu : ∀ α ∈ W, ∀ q ∈ P.P, P.Le q p → ∃ r ∈ P.P, P.Le r q ∧
      ∃ x ∈ W, α ∈ x ∧ ZFSet.pair r x ∈ D)
    (hl : ∀ c ∈ finSubsetsIn M.carrier Z, c ⊆ D → Extendible W P.P P.le E p c) :
    ∃ Y ∈ M.carrier, Y ⊆ Z ∧ (∀ α ∈ W, Reaches W P.P P.le p α Y) ∧
      ∀ c ∈ finSubsetsIn M.carrier Z, c ⊆ Y → Extendible W P.P P.le E p c := by
  have hw := aleph1In_mem (M := M.carrier)
  have hP := P.P_mem
  have hle := P.le_mem
  have hpm' := trans hP hpm
  have hz := prod_mem hP hw
  have ht := powersetIn_mem hz
  have sub : M.carrier ⊆ (M.extend _ hg).carrier := subset_genericExtension _ hg.one_mem
  let A := ZFSet.sep (fun d ↦ d ⊆ D) (powersetIn M.carrier Z)
  have hA : A ∈ (M.extend _ hg).carrier := sep_mem_of_definable (by zfdef) (sub ht)
  have hs := ((isCountablyClosedIn_iff_isSigmaClosed Q).mp hc).sequences hg
  have good (α) (ha : α ∈ W) : ∃ d ∈ powersetIn M.carrier Z, Reaches W P.P P.le p α d ∧
      d ∈ A := by
    obtain ⟨d, hd, hdz, hct, hdD, hr⟩ :=
      countable_decisions hp (sub hw) ha hD (hu α ha)
    have hmd := (hs.small omega_mem_aleph1In hd hz hdz hct).1
    have hdp := (mem_powersetIn hz).mpr ⟨hmd, hdz⟩
    exact ⟨d, hdp, hr, ZFSet.mem_sep.mpr ⟨hdp, hdD⟩⟩
  have hR : Definable2 M.carrier (Reaches W P.P P.le p) := by unfold Reaches; zfdef
  have hL : Definable1 M.carrier (Extendible W P.P P.le E p) := by unfold Extendible; zfdef
  have htest (c) (hc : c ∈ finSubsetsIn M.carrier Z)
      (h : ∀ z ∈ c, ∃ d ∈ powersetIn M.carrier Z, d ∈ A ∧ z ∈ d) :
      Extendible W P.P P.le E p c := hl c hc fun z hz ↦ by
    obtain ⟨d, -, hd, hh⟩ := h z hz
    exact (ZFSet.mem_sep.mp hd).2 hh
  obtain ⟨Y, hm, hy, hr, hl⟩ := reflect_family hc hg ht hz hR (T := fun d z ↦ z ∈ d)
    (by zfdef) hL hA good htest
  refine ⟨_, hm, hy, fun α ha q hq hqp ↦ ?_, hl⟩
  obtain ⟨d, hd, hd', hs⟩ := hr _ ha
  obtain ⟨r, hR, hrq, a, ha, hra, x, hx, hαx, hax⟩ := hd' q hq hqp
  exact ⟨_, hR, hrq, a, ha, hra, x, hx, hαx, hs _ (ZFSet.pair_mem_prod.mpr ⟨ha, hx⟩) hax⟩

end TopologyByExample.Forcing.FreeBranches
