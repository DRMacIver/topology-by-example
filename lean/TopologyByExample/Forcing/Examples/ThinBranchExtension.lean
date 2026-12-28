/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Examples.ThinBranchForcing
public import TopologyByExample.Forcing.Cardinals.Injection

/-!
# The sparse-family principle in the generic extension

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

@[expose] public noncomputable section

open TopologyByExample.Forcing.TransitiveModel

namespace TopologyByExample.Forcing.ThinBranch

variable {M : CTM.{0}} {p : ForcingPoset M.carrier} {G : Set ZFSet.{0}}
  {I D R B : ZFSet.{0}}

/-- No name yields an injection of the selected candidates into the alphabet. -/
theorem selected_large (hG : IsGeneric p G) (hi : I ∈ M.carrier) (hd : D ∈ M.carrier)
    (ho : Obstructs I D p.P p.le R M.carrier) (hb : Selected G D R B) :
    ¬ HasInjectionIn (M.extend p hG).carrier B I := by
  rintro ⟨f, hf, hfunc, hinj⟩
  obtain ⟨τ, ht, hn, rfl⟩ := hf
  obtain ⟨Z, hz, hz'⟩ := assignment_relation p hd hi ht
  obtain ⟨Q, hq, hdense, hfail⟩ := ho Z hz
  obtain ⟨q, hqg, hqQ⟩ := hG.meets_dense Q hq hdense
  have truth := fun b (h : b ∈ D) i (h' : i ∈ I) ↦ pair_truth p hG ht hn
    (TransitiveModel.trans hd h) (TransitiveModel.trans hi h')
  rcases hfail q hqQ with ⟨b, hbd, hm, hmiss⟩ |
      ⟨b, hbd, c, hcd, hne, i, hi', r, hr, s, hs, hqr, hqs, hzr, hzs⟩
  · have hbb := (hb b).mpr ⟨hbd, q, hqg, hm⟩
    obtain ⟨i, hbi, -⟩ := hfunc.2 b hbb
    have hi' := (ZFSet.pair_mem_prod.mp (hfunc.1 hbi)).2
    obtain ⟨r, hr, hforce⟩ := (truth b hbd i hi').mp hbi
    obtain ⟨s, hs, hsq, hsr⟩ := hG.directed hqg hr
    exact hmiss _ (hG.subset hs) hsq i hi'
      ((hz' s (hG.subset hs) b hbd i hi').mpr (hforce.mono hsr))
  have hbi := (truth b hbd i hi').mpr
    ⟨r, hG.upward hqg hr hqr, (hz' r hr b hbd i hi').mp hzr⟩
  have hci := (truth c hcd i hi').mpr
    ⟨s, hG.upward hqg hs hqs, (hz' s hs c hcd i hi').mp hzs⟩
  exact hne (hinj b (ZFSet.pair_mem_prod.mp (hfunc.1 hbi)).1
    c (ZFSet.pair_mem_prod.mp (hfunc.1 hci)).1 i hi' hbi hci)

/-- Pass from a countable model with the frame to one with a sparse family. -/
theorem extension (h : Frame M.carrier ZFSet.omega) :
    ∃ N : CTM.{0}, Statement N.carrier ZFSet.omega := by
  obtain ⟨I, hi, D, hd, P, hp, L, hl, t, ht, R, hr, hc, ho, hpre, hcl, hco, hobs⟩ := h
  obtain ⟨p, rfl, rfl⟩ := poset_of_ordered hp hl ht ho
  obtain ⟨G, hG, -⟩ := exists_generic M p p.one_mem_P
  obtain ⟨B, hb, hsel⟩ := selected_in hG hd hr
  exact ⟨M.extend p hG, I, subset_genericExtension p hG.one_mem hi, B, hb,
    selected_candidates hG hc hsel, selected_few hG hi hpre hcl hco hsel,
    selected_large hG hi hd hobs hsel⟩

end TopologyByExample.Forcing.ThinBranch
