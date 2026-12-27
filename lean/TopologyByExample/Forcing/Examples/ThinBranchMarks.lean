/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Examples.ThinBranchClosure
public import TopologyByExample.Forcing.Cardinals.Injection

/-!
# The generic union of marked sets

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

@[expose] public noncomputable section

open TopologyByExample.Forcing.TransitiveModel

namespace TopologyByExample.Forcing.ThinBranch

variable {M : CTM.{0}} {p : ForcingPoset M.carrier} {G : Set ZFSet.{0}}
  {I D R : ZFSet.{0}}

/-- The selected candidates are precisely those marked by some member
of the generic filter. -/
def Selected (G : Set ZFSet.{0}) (D R B : ZFSet.{0}) : Prop :=
  ∀ b, b ∈ B ↔ b ∈ D ∧ ∃ q ∈ G, ZFSet.pair q b ∈ R

theorem selected_in (hG : IsGeneric p G) (hd : D ∈ M.carrier) (hr : R ∈ M.carrier) :
    ∃ B ∈ (M.extend p hG).carrier, Selected G D R B := by
  let N := (M.extend p hG).carrier
  have hsub : M.carrier ⊆ N := subset_genericExtension p hG.one_mem
  have hgen : genericSet p G ∈ N := genericSet_mem_genericExtension p hG.toIsFilter
  let F (b : ZFSet.{0}) := ∃ q ∈ genericSet p G, ZFSet.pair q b ∈ R
  have hF : Definable1 N F := (Delta0Pred.bex_const TransitiveModel.trans hgen
    (Delta0Pred.pair_mem_const TransitiveModel.trans nonempty (hsub hr) 0 1)).toDefinable
  refine ⟨_, sep_mem_of_definable hF (hsub hd), fun b ↦ ?_⟩
  rw [ZFSet.mem_sep]
  exact and_congr_right fun _ ↦ exists_congr fun _ ↦
    and_congr (mem_genericSet (poset := p) hG.subset) Iff.rfl

theorem lift_inj (hG : IsGeneric p G) {A B : ZFSet.{0}} (h : HasInjectionIn M.carrier A B) :
    HasInjectionIn (M.extend p hG).carrier A B :=
  let ⟨f, hf, hi⟩ := h
  ⟨f, subset_genericExtension p hG.one_mem hf, hi⟩

theorem selected_candidates (hG : IsGeneric p G) (hc : Candidates M.carrier ZFSet.omega I D)
    {B : ZFSet.{0}} (hb : Selected G D R B) :
    Candidates (M.extend p hG).carrier ZFSet.omega I B := by
  refine ⟨lift_inj hG hc.1, fun b h ↦ ?_⟩
  obtain ⟨hs, hn, hi⟩ := hc.2 b ((hb b).mp h).1
  exact ⟨hs, hn, lift_inj hG hi⟩

theorem selected_few (hG : IsGeneric p G) (hi : I ∈ M.carrier)
    (hp : Preserves D p.P p.le R) (hc : Closed p.P p.le M.carrier ZFSet.omega)
    (hcom : Commits I D p.P p.le R M.carrier ZFSet.omega)
    {B : ZFSet.{0}} (hb : Selected G D R B) :
    Few (M.extend p hG).carrier ZFSet.omega I B := by
  intro S hs hsi hcount
  obtain ⟨hs', hcount'⟩ := old (sigma_closed hc) hG hi hs hsi hcount
  obtain ⟨Q, hq, hd, h⟩ := hcom S hs' hsi hcount'
  obtain ⟨q, hqg, hqQ⟩ := hG.meets_dense Q hq hd
  obtain ⟨A, ha, hca, hres⟩ := h q hqQ
  refine ⟨A, subset_genericExtension p hG.one_mem ha, lift_inj hG hca, ?_⟩
  intro b hmem ht
  obtain ⟨hbd, r, hr, hm⟩ := (hb b).mp hmem
  obtain ⟨s, hs, hsq, hsr⟩ := hG.directed hqg hr
  exact hres _ (hG.subset hs) hsq b hbd
    (hp _ (hG.subset hs) _ (hG.subset hr) hsr _ hbd hm) ht

end TopologyByExample.Forcing.ThinBranch
