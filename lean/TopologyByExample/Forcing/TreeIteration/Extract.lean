/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.TreeIteration.PrefixSuccessful

/-!
# Witnesses for dense prefix requirements in tree iterations

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing

open TreeIterPrefix

variable [TreeIteration.{u}]

/-- The full tree iteration. -/
abbrev treeIterPoset (M : CTM.{u}) :=
  csIterPoset M (TreeIteration.spec M) (ZFSet.mem_insert _ _)

/-- Restriction of the full generic filter to an initial segment. -/
abbrev treeStageGeneric (M : CTM.{u}) {δ : ZFSet.{u}}
    (hδ : δ ∈ insert (aleph2In M.carrier) (aleph2In M.carrier)) (G : Set ZFSet.{u}) :=
  {p | p ∈ (csIterPoset M (TreeIteration.spec M) hδ).P ∧ p ∈ G}

/-- A splice of conditions in the full and initial generic filters remains in
the full filter if the new prefix extends the old one. -/
theorem treeIter_concat_mem (M : CTM.{u}) {δ p s : ZFSet.{u}}
    (hδ : δ ∈ insert (aleph2In M.carrier) (aleph2In M.carrier))
    {G : Set ZFSet.{u}} (hG : IsGeneric (treeIterPoset M) G) (hp : p ∈ G)
    (hs : s ∈ treeStageGeneric M hδ G)
    (hle : (csIterPoset M (TreeIteration.spec M) hδ).Le s (restrict p δ)) :
    csIterConcat s δ p ∈ G := by
  let S := TreeIteration.spec M
  have hβ : aleph2In M.carrier ∈ insert (aleph2In M.carrier) (aleph2In M.carrier) :=
    ZFSet.mem_insert _ _
  obtain ⟨v, hv, hvp, hvs⟩ := hG.directed hp hs.2
  have h := csIter_le_restrict S hδ hβ hvs
  have hsS := (mem_csIterP S hδ).mp hs.1
  rw [CSIter.restrict_self hsS.2.1 hsS.2.2.1] at h
  have hvu := le_concat S hδ hβ (csIter_subset_kappa S hδ) hle hvp h
  exact hG.upward hv hvu.mem_right hvu

/-- Every extension of the prefix can be refined so its splice with the given
tail meets the requirement. -/
def TreePrefixDense (M : CTM.{u}) {δ : ZFSet.{u}}
    (hδ : δ ∈ insert (aleph2In M.carrier) (aleph2In M.carrier))
    (D : ZFSet.{u} → ZFSet.{u} → ZFSet.{u} → Prop) (n b p : ZFSet.{u}) : Prop :=
  let Q := csIterPoset M (TreeIteration.spec M) hδ
  ∀ r ∈ Q.P, Q.Le r (restrict p δ) → ∃ s ∈ Q.P, Q.Le s r ∧ D n b (csIterConcat s δ p)

namespace TreePrefixDense

omit [TreeIteration.{u}] in
/-- Composition with concatenation in the last argument, at arbitrary
positions in a variable assignment. -/
theorem definable_concat_apply {N : Set ZFSet.{u}} [TransitiveModel N]
    {D : ZFSet.{u} → ZFSet.{u} → ZFSet.{u} → Prop} (hD : Definable3 N D)
    (i j k l m : ℕ) : DefinablePred N
      (fun ρ ↦ D (ρ i) (ρ j) (csIterConcat (ρ k) (ρ l) (ρ m))) := by
  have h := DefinablePred.ex
    ((concat_formula (k + 1) (l + 1) (m + 1) 0).toPureFormula.toDefinablePred.and
      (hD.reindex (fun | 0 => i + 1 | 1 => j + 1 | _ => 0)))
  refine h.of_iff fun ρ hρ ↦ ?_
  simp only [Function.comp_apply, envCons_zero, envCons_succ]
  exact ⟨fun ⟨_, _, he, h⟩ ↦ he ▸ h,
    fun h ↦ ⟨_, csIterConcat_mem_M (hρ k) (hρ l) (hρ m), rfl, h⟩⟩


variable {δ n b p q : ZFSet.{u}} {D : ZFSet.{u} → ZFSet.{u} → ZFSet.{u} → Prop}

/-- Prefix density is jointly definable in the two indices and the full condition. -/
theorem definable (M : CTM.{u})
    (hδ : δ ∈ insert (aleph2In M.carrier) (aleph2In M.carrier)) (hD : Definable3 M.carrier D) :
    Definable3 M.carrier (TreePrefixDense M hδ D) := by
  let S := TreeIteration.spec M
  let Q := csIterPoset M S hδ
  have ht := M.model.trans
  have hn := TransitiveModel.nonempty (M := M.carrier)
  have hδM := csIter_mem_M S hδ
  have h := (DefinablePred.ex ((Delta0Pred.isRestrict ht hn 4 1 0).toDefinable.and
    (DefinablePred.ball_const ht Q.P_mem ((Q.delta0_le 0 1).toDefinable.imp
      (DefinablePred.bex_const ht Q.P_mem ((Q.delta0_le 0 1).toDefinable.and
        (definable_concat_apply hD 4 5 0 3 6))))))).spec hδM
  refine h.of_iff fun ρ hρ ↦ ?_
  simp only [envCons_zero, envCons_succ]
  refine ⟨?_, fun h ↦ ⟨_, restrict_mem (hρ 2) hδM, rfl, h⟩⟩
  rintro ⟨_, _, rfl, h⟩
  exact h

variable {M : CTM.{u}} {hδ : δ ∈ insert (aleph2In M.carrier) (aleph2In M.carrier)}

/-- A downward closed requirement yields downward closed prefix density. -/
theorem mono (h : TreePrefixDense M hδ D n b p) (hle : (treeIterPoset M).Le q p)
    (hdown : ∀ u v, (treeIterPoset M).Le v u → D n b u → D n b v) :
    TreePrefixDense M hδ D n b q := by
  let S := TreeIteration.spec M
  have hβ : aleph2In M.carrier ∈ insert (aleph2In M.carrier) (aleph2In M.carrier) :=
    ZFSet.mem_insert _ _
  intro r hr hrq
  have hrp := hrq.trans (csIter_le_restrict S hδ hβ hle)
  obtain ⟨s, hs, hsr, hd⟩ := h r hr hrp
  have hsub := csIter_subset_kappa S hδ
  obtain ⟨_, hres, hvq, _⟩ := csIterConcat_props S hδ hβ hsub hs hle.mem_left (hsr.trans hrq)
  refine ⟨s, hs, hsr, hdown _ _ ?_ hd⟩
  exact le_concat S hδ hβ hsub (hsr.trans hrp) (hvq.trans hle) (by rw [hres]; exact .refl hs)

/-- Extract a prefix in the earlier generic whose splice in the full generic
satisfies the prescribed requirement. -/
theorem meet (h : TreePrefixDense M hδ D n b p) (hD : Definable3 M.carrier D)
    (hn : n ∈ M.carrier) (hb : b ∈ M.carrier)
    {G : Set ZFSet.{u}} (hG : IsGeneric (treeIterPoset M) G) (hp : p ∈ G) :
    ∃ s ∈ treeStageGeneric M hδ G,
      (csIterPoset M (TreeIteration.spec M) hδ).Le s (restrict p δ) ∧
      csIterConcat s δ p ∈ G ∧ D n b (csIterConcat s δ p) := by
  let S := TreeIteration.spec M
  have hβ : aleph2In M.carrier ∈ insert (aleph2In M.carrier) (aleph2In M.carrier) :=
    ZFSet.mem_insert _ _
  have hδM := csIter_mem_M S hδ
  have hpM := M.model.trans (treeIterPoset M).P_mem (hG.subset hp)
  have hK := csIter_generic_restrict S hδ hβ (csIter_subset_kappa S hδ) hG
  have hr := csIter_le_restrict_self S hδ hβ (csIter_subset_kappa S hδ) (hG.subset hp)
  have hpk : restrict p δ ∈ treeStageGeneric M hδ G := by
    have hpQ := (csIter_le_restrict S hδ hβ (.refl (hG.subset hp))).mem_left
    exact ⟨hpQ, hG.upward hp hr.mem_right hr⟩
  have hd : Definable1 M.carrier (fun s ↦ D n b (csIterConcat s δ p)) :=
    ((((definable_concat_apply hD 0 1 4 2 3).spec hn).spec hb).spec hδM).spec hpM
  obtain ⟨s, hs, hsD, hsp⟩ := hK.meets_definable_denseBelow hpk hd h
  exact ⟨s, hs, hsp, treeIter_concat_mem M hδ hG hp hs hsp, hsD⟩

end TreePrefixDense

end TopologyByExample.Forcing
