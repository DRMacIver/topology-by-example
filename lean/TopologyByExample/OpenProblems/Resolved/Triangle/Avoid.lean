/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.OpenProblems.Resolved.Triangle.Reflect
public import TopologyByExample.OpenProblems.Resolved.Triangle.Generic
import TopologyByExample.Forcing.PartitionForcing.Definability

/-!
# Uncountable families of rows

Reflect the possibility of forcing a new member of the family to a cut d. Using
the amalgamation at that cut, find such a member avoiding every bit in a
prescribed countable initial segment of column d.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing.Triangle

open ZFSet TransitiveModel

open CoverRows (left right left_pair right_pair left_mem right_mem EqOn line line_mem mem_line
  prm K km pieces pieces_mem pieces_bound mem_pieces)

variable {M : Set ZFSet.{u}} [TransitiveModel M]

variable {τ p q s a d i : ZFSet.{u}} {G : Set ZFSet.{u}}

/-- The extension q forces a member of the family using at least one new label. -/
def Fresh (M : Set ZFSet.{u}) [TransitiveModel M] (τ p q : ZFSet.{u}) : Prop :=
  Extends M q p ∧ ∃ s ∈ finSubsetsIn M (labels q), ¬ s ⊆ labels p ∧
    ForcesMem (poset M) q (check (poset M).one s) τ

theorem fresh_def (ht : τ ∈ M) : Definable2 M (Fresh M τ) := by
  have hf := definable1_isFiniteIn (M := M)
  have h := definable2_forcesCheckMem (poset M) ht
  unfold Fresh labels finSubsetsIn left
  zfdef [hf, h, extends_def (M := M)]

theorem chosen_iff (hg : IsGeneric (poset M) G) (ht : τ ∈ M) (hname : IsName (pool M) τ)
    (hs : s ∈ M) : s ∈ val G τ ↔ ∃ p ∈ G, ForcesMem (poset M) p (check (poset M).one s) τ := by
  have h := truth_mem hg (check_mem (poset M).one_mem hs) ht
    (isName_check (poset M).one_mem_P _) hname
  rwa [val_check hg.one_mem] at h

theorem fresh_exists (hg : IsGeneric (poset M) G) (ht : τ ∈ M) (hname : IsName (pool M) τ)
    (hsub : val G τ ⊆ finSubsetsIn M (K M))
    (hu : ∀ A ∈ M, IsCountableIn M A → ¬ val G τ ⊆ finSubsetsIn M A) (hp : p ∈ G) :
    Within M (Fresh M τ) p (K M) := by
  have hp' := hg.subset hp
  have h : ∃ s ∈ val G τ, ¬ s ⊆ labels p := by
    by_contra! hh
    exact hu _ (lm hp') (small hp') fun _ hs ↦ mem_finSubsetsIn_of_finite (lm hp')
      (finite_of_mem_finSubsetsIn (km M) (hsub hs)) (hh _ hs)
  obtain ⟨s, hs, hn⟩ := h
  obtain ⟨q, hq, hq'⟩ := has_row hg (hsub hs)
  obtain ⟨r, hr, hr'⟩ := (chosen_iff hg ht hname
    (mem_of_mem_finSubsetsIn (km M) (hsub hs))).mp hs
  obtain ⟨u, hu', hup, huq⟩ := hg.directed hp hq
  obtain ⟨v, hv, hvu, hvr⟩ := hg.directed hu' hr
  exact ⟨v, hg.subset hv, ⟨(le_iff.mp (hvu.trans hup)).2.2, s, inc_fin (hvu.trans huq) hq',
    hn, ForcesMem.mono hr' hvr⟩, sub (hg.subset hv)⟩

/-- A decision avoiding the specified bits. -/
def Avoid (M : Set ZFSet.{u}) [TransitiveModel M] (τ d i p : ZFSet.{u}) : Prop :=
  d ∈ labels p ∧ i ⊆ labels p ∧ ∃ s ∈ finSubsetsIn M (labels p),
    ForcesMem (poset M) p (check (poset M).one s) τ ∧ ∀ j ∈ i, pair d j ∉ row p s

theorem avoid_def (ht : τ ∈ M) (hd : d ∈ M) (hi : i ∈ M) :
    Definable1 M (Avoid M τ d i) := by
  have hf := definable1_isFiniteIn (M := M)
  have h := definable2_forcesCheckMem (poset M) ht
  unfold Avoid row line labels left right finSubsetsIn
  zfdef [hf, h]

theorem avoid (hg : IsGeneric (poset M) G) (hgch : GCHIn M) (ht : τ ∈ M)
    (hname : IsName (pool M) τ) (hsub : val G τ ⊆ finSubsetsIn M (K M))
    (hu : ∀ A ∈ M, IsCountableIn M A → ¬ val G τ ⊆ finSubsetsIn M A) (ha : a ∈ K M) :
    ∃ d ∈ K M, a ∈ d ∧ ∀ i ∈ aleph1In M, ∃ s ∈ val G τ,
      ∀ j ∈ i, pair d j ∉ line (matrix M G) s := by
  obtain ⟨d, hd, had, hw, hr⟩ := reflect hgch ha (fresh_def ht)
  refine ⟨d, hd, had, fun i hi ↦ ?_⟩
  have hm := trans (km M) hd
  have hi' := trans aleph1In_mem hi
  obtain ⟨p, hp, hdp, hip, s, hs, hc, he⟩ := hg.meets_of_refinements
    (F := Avoid M τ d i) (avoid_def ht hm hi') (by
      intro p hp
      have hiK : i ⊆ K M := ((prm M).ord.mem hd).subset_of_mem (hw hi) |>.trans
        ((prm M).ord.subset_of_mem hd)
      obtain ⟨v, hv, hv'⟩ := covered hg (insert_mem hm hi')
        (isCountableIn_insert hm hi' (isCountableIn_of_mem_aleph1In hi))
        (fun _ e ↦ (mem_insert_iff.mp e).elim (fun e ↦ e.symm ▸ hd) (hiK ·))
      obtain ⟨w, hw', hwp, hwv⟩ := hg.directed hp hv
      have hdw := inc hwv (hv' (mem_insert _ _))
      have hiw : i ⊆ labels w := fun _ e ↦ inc hwv (hv' (mem_insert_iff.mpr (.inr e)))
      obtain ⟨r, hwr, er⟩ := reduce (hg.subset hw') hd
      have hr' := hg.upward hw' hwr.mem_right hwr
      obtain ⟨q, hq, ⟨hqr, t, ht', hn, hf⟩, hq'⟩ := hr r hwr.mem_right
        (by rw [er]; exact fun _ e ↦ (mem_inter.mp e).2)
        (fresh_exists hg ht hname hsub hu hr')
      have h : Span M d w q r :=
        ⟨hd, hw, hwr, le_iff.mpr ⟨hq, hwr.mem_right, hqr⟩, er, hq'⟩
      obtain ⟨u, huw, huq, he⟩ := h.amalgam
      exact ⟨u, huw.mem_left, huw.trans hwp, inc huw hdw, hiw.trans (inc huw),
        t, inc_fin huq ht', ForcesMem.mono hf huq, fun _ e ↦ he _ ht' hn hdw _ (hiw e)⟩)
  refine ⟨s, (chosen_iff hg ht hname (mem_of_mem_finSubsetsIn (lm (hg.subset hp)) hs)).mpr
    ⟨_, hp, hc⟩, fun j hj he' ↦ he _ hj ?_⟩
  exact (matrix_old hg hp hs _ (pair_mem_prod.mpr ⟨hdp, hip hj⟩)).mp he'

end TopologyByExample.Forcing.Triangle
