/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.FreeBranches.Matching
public import TopologyByExample.Forcing.FreeBranches.TestNames
import TopologyByExample.Forcing.FormulaMeta.Tactic

/-!
# Tags for a name of a thin relation

A tag of rank x holds a table for the predecessors of x, one for
the finite sets bounded in the relation among the subsets of x + 1,
and the order restricted to x. The tables work in every extension by
the same forcing.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public noncomputable section

universe u

namespace TopologyByExample.Forcing.FreeBranches

open TransitiveModel FarRelationRows

variable {M : CTM.{u}} {P : ForcingPoset M.carrier} {x : ZFSet.{u}}

local notation "W" => aleph1In M.carrier
local notation "F" => finSubsetsIn M.carrier W
local notation "HC" => heredCardLtIn M.carrier W

/-- Every rank has a hereditarily countable tag with the correct interpretation. -/
theorem named_tag (he : P.P = W) (hp : HasCCC M.carrier P) (τ : P.Name)
    (ht : ∀ G, ∀ hg : IsGeneric P G, FreePoset.Thin (M.extend _ hg).carrier (τ.eval hg))
    (hx : x ∈ W) :
    ∃ z ∈ HC, fst z = x ∧ Prefix P.le z ∧
      ∀ G, ∀ hg : IsGeneric P G, Tag (decodes (genericSet P G)) W F (τ.eval hg) z := by
  have hw := aleph1In_mem (M := M.carrier)
  have hxv := trans hw hx
  have hxc := isCountableIn_of_mem_aleph1In hx
  have hxh := ordinal_mem_heredCardLtIn hw isCardinalIn_aleph1In hx
  have hy := insert_mem hxv hxv
  have hyc := isCountableIn_insert hxv hxv hxc
  obtain ⟨d, hd, hds, hdr⟩ := test_table he hp hxv hxc hxh τ hxv
    (fun y x S ↦ ZFSet.pair y x ∈ S) (by uform_auto)
  obtain ⟨e, ha, -, her⟩ := test_table he hp (finSubsetsIn_mem hy)
    (isCountableIn_finSubsetsIn hy hyc) (finite_tests_hc hx) τ hw
    (fun a b S ↦ Bound b S a) (by unfold Bound; uform_auto)
  let l := ZFSet.sep (fun a ↦ a ∈ P.le) (ZFSet.prod x x)
  have hl : l ∈ M.carrier := by
    have hm := P.le_mem
    exact sep_mem_of_definable (by zfdef) (prod_mem hxv hxv)
  have hlh := subset_mem_heredCardLtIn_of_mem hw isCardinalIn_aleph1In hl
    (prod_mem_heredCardLtIn hw isRegularCardinalIn_aleph1In omega_mem_aleph1In hxh hxh)
    ZFSet.sep_subset
  have pairHC {a b} (ha : a ∈ HC) (hb : b ∈ HC) :=
    pair_mem_heredCardLtIn hw isRegularCardinalIn_aleph1In omega_mem_aleph1In ha hb
  refine ⟨_, pairHC hxh (pairHC (pairHC hd hlh) (pairHC ha hlh)), fst_pair, ?_, ?_⟩
  · simp only [Prefix, fst_pair, snd_pair, l, ZFSet.mem_sep]
    exact fun a hax b hbx ↦ and_iff_right (ZFSet.pair_mem_prod.mpr ⟨hax, hbx⟩)
  intro G hg
  simp only [Tag, fst_pair, snd_pair]
  refine ⟨hx, fun y _ ↦ ?_, fun a ha h ↦ ?_⟩
  · by_cases h : y ∈ x
    · exact hdr y h G hg l
    refine iff_of_false ?_ (fun h' ↦ h ((ht G hg).lt _ _ h'))
    rintro ⟨p, -, hd⟩
    rw [fst_pair] at hd
    exact h (ZFSet.pair_mem_prod.mp (hds hd)).2
  obtain ⟨ha, -, hf⟩ := (mem_finSubsetsIn hw).mp ha
  exact her a ((mem_finSubsetsIn hy).mpr
    ⟨ha, fun z hz ↦ ZFSet.mem_insert_iff.mpr (Or.symm (h z hz)), hf⟩) G hg l

end TopologyByExample.Forcing.FreeBranches
