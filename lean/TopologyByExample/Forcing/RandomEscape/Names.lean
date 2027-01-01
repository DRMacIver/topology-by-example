/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.FSRandom.Names
public import TopologyByExample.Forcing.Model.FunctionValues
public import TopologyByExample.Forcing.RandomEscape.Relation
public import TopologyByExample.Forcing.RandomEscape.Strings
public import TopologyByExample.Forcing.CohenSymmetry.Rows

/-!
# Translating a nice tree name

Once all conditions in earlier rows can be translated, select an image
for each in the ground model and take the images of the countable rows.
At the changed stage index these rows by complemented strings.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing.RandomEscape

open TransitiveModel CohenSymmetry

variable {M : Set ZFSet.{u}} [TransitiveModel M] {d i s t T P f R : ZFSet.{u}}

/-- The string seen at a given stage after changing stage d. -/
def twist (d i s : ZFSet.{u}) := open Classical in if i = d then flip s else s

theorem twist_mem (hs : s ∈ rndBinSeqs) : twist d i s ∈ rndBinSeqs := by
  unfold twist
  split
  · exact flip_mem hs
  exact hs

theorem twist_twist (hs : s ∈ rndBinSeqs) : twist d i (twist d i s) = s := by
  by_cases h : i = d <;> simp [twist, h, flip_flip hs]

theorem relabel_iff (hs : s ∈ rndBinSeqs) : Relabel d flipGraph i s t ↔ t = twist d i s := by
  by_cases h : i = d <;> simp [Relabel, twist, h, pair_mem_flipGraph, hs, eq_comm]

private theorem definable_twist (hd : d ∈ M) (hi : i ∈ M) :
    Definable2 M (Relabel d flipGraph i) := by
  have h := (PureDelta0.eq.{u} 3 2)
  have r := ((h.and (PureDelta0.pair_mem 0 1 4)).or
    (h.not.and (PureDelta0.eq 0 1))).toDefinable2 (M := M) [d, i, flipGraph] (by
      intro x hx
      simp only [List.mem_cons, List.not_mem_nil, or_false] at hx
      rcases hx with rfl | rfl | rfl
      · exact hd
      · exact hi
      exact flipGraph_mem)
  exact r.of_iff fun _ _ ↦ by
    simp only [Relabel, ne_eq, envCons_zero, envCons_succ, envOfList,
      List.getD_cons_zero, List.getD_cons_succ]

private theorem image_countable (hp : P ∈ M) (hf : f ∈ M) (hff : ZFSet.IsFunc P P f)
    {A : ZFSet.{u}} (ha : A ∈ cntSubsetsIn M P) :
    ran (restrict f A) ∈ cntSubsetsIn M P := by
  obtain ⟨hm, hs, hc⟩ := (mem_cntSubsetsIn hp).mp ha
  have hr := restrict_mem hf hm
  have hrf := isFunc_restrict_of_subset hff hs
  refine (mem_cntSubsetsIn hp).mpr ⟨ran_mem hr, ?_,
    isCountableIn_of_hasInjectionIn (ran_mem hr) hm (hasInjectionIn_ran_of_func hm hr hrf) hc⟩
  intro y hy
  obtain ⟨x, hx⟩ := mem_ran.mp hy
  exact (ZFSet.pair_mem_prod.mp (hrf.1 hx)).2

private theorem map_rows (hd : d ∈ M) (hi : i ∈ M)
    (hp : P ∈ M) (hf : f ∈ M) (hff : ZFSet.IsFunc P P f)
    (ht : T ∈ funsIn M rndBinSeqs (cntSubsetsIn M P)) :
    ∃ U ∈ funsIn M rndBinSeqs (cntSubsetsIn M P), ∀ s ∈ rndBinSeqs,
      apply U s = ran (restrict f (apply T (twist d i s))) := by
  have hb : rndBinSeqs.{u} ∈ M := rndBinSeqs_mem
  have hc := cntSubsetsIn_mem hp
  obtain ⟨htm, htf⟩ := (mem_funsIn hb hc).mp ht
  let Q (s B : ZFSet.{u}) := ∀ t ∈ rndBinSeqs, Relabel d flipGraph i s t →
    ∀ A ∈ ran T, ZFSet.pair t A ∈ T → B = ran (restrict f A)
  have hQ : Definable2 M Q := by
    have hr := Internal.range.comp (Internal.restriction hf)
    exact DefinablePred.ball_const trans hb (((definable_twist hd hi).reindex
      (fun | 0 => 1 | _ => 0)).imp (DefinablePred.ball_const trans (ran_mem htm)
        ((Delta0Pred.pair_mem_const trans nonempty htm 1 0).toDefinable.imp
          (hr.definable.reindex (fun | 0 => 0 | _ => 3)))))
  obtain ⟨U, hum, huf, he⟩ := Singular.select_rel hb hc hQ (by
    intro s hs
    refine ⟨_, image_countable hp hf hff (apply_mem_codomain htf (twist_mem (d := d)
      (i := i) hs)), ?_⟩
    intro t ht' hr A _ hA
    rw [← (relabel_iff hs).mp hr, apply_eq_of_mem (isFunction_of_isFunc htf) hA])
  exact ⟨U, (mem_funsIn hb hc).mpr ⟨hum, huf⟩, fun s hs ↦
    he _ _ (pair_apply_mem_of_isFunc huf hs) _ (twist_mem hs) ((relabel_iff hs).mpr rfl)
      _ (mem_ran.mpr ⟨_, pair_apply_mem_of_isFunc htf (twist_mem hs)⟩)
      (pair_apply_mem_of_isFunc htf (twist_mem hs))⟩

/-- Any total symmetric internal correspondence on the earlier conditions
translates a tree name, in both directions. -/
theorem translate_name (hd : d ∈ M) (hi : i ∈ M) (hr : R ∈ M)
    (hsym : ∀ p q, ZFSet.pair p q ∈ R → ZFSet.pair q p ∈ R)
    (hall : ∀ p ∈ fsDomain M i, ∃ q ∈ fsDomain M i, ZFSet.pair p q ∈ R)
    (ht : T ∈ fsRndTreeNames M i) :
    ∃ U ∈ fsRndTreeNames M i, Rows d flipGraph R i T U ∧ Rows d flipGraph R i U T := by
  have hp := fsDomain_mem hi
  have hb : rndBinSeqs.{u} ∈ M := rndBinSeqs_mem
  have hc := cntSubsetsIn_mem hp
  have htf := ((mem_funsIn hb hc).mp ht).2
  obtain ⟨f, hf, hff, he⟩ := Singular.select_rel hp hp
    (show Definable2 M (fun p q ↦ ZFSet.pair p q ∈ R) from
      (Delta0Pred.pair_mem_const trans nonempty hr 0 1).toDefinable) hall
  obtain ⟨U, hu, hmap⟩ := map_rows hd hi hp hf hff ht
  have huf := ((mem_funsIn hb hc).mp hu).2
  refine ⟨U, hu, ?_, ?_⟩
  · intro s A hA t B hB hst p hpA
    obtain ⟨hs, ha⟩ := ZFSet.pair_mem_prod.mp (htf.1 hA)
    have hpp := ((mem_cntSubsetsIn hp).mp ha).2.1 hpA
    refine ⟨_, ?_, he _ _ (pair_apply_mem_of_isFunc hff hpp)⟩
    rw [← apply_eq_of_mem (isFunction_of_isFunc huf) hB, (relabel_iff hs).mp hst,
      hmap _ (twist_mem hs), twist_twist hs, apply_eq_of_mem (isFunction_of_isFunc htf) hA]
    exact mem_ran.mpr ⟨_, pair_mem_restrict.mpr ⟨pair_apply_mem_of_isFunc hff hpp, hpA⟩⟩
  intro s A hA t B hB hst p hpA
  have hs := (ZFSet.pair_mem_prod.mp (huf.1 hA)).1
  rw [← apply_eq_of_mem (isFunction_of_isFunc huf) hA, hmap s hs,
    ← (relabel_iff hs).mp hst, apply_eq_of_mem (isFunction_of_isFunc htf) hB] at hpA
  obtain ⟨q, hq⟩ := mem_ran.mp hpA
  obtain ⟨heq, hqb⟩ := pair_mem_restrict.mp hq
  exact ⟨q, hqb, hsym _ _ (he _ _ heq)⟩

end TopologyByExample.Forcing.RandomEscape
