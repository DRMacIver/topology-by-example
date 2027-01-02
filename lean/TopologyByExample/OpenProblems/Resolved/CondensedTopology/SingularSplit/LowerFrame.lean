/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.OpenProblems.Resolved.CondensedTopology.SingularSplit.LowerAction
import TopologyByExample.Forcing.Iteration.FiniteSupport.Amalgamation
import TopologyByExample.Crosswalk.AssertDecl

/-!
# A tail of translates in a finite support iteration

For a nonempty condition take the last member of its finite domain. In a
prefix generic containing the restriction of this condition, find a value
at the last coordinate below all late images. One stronger condition forces
all the comparisons. Apply the induction hypothesis to the strengthening.

This file was written by Codex (OpenAI's AI model) working under the direction of
Deklan Webster.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.OpenProblems.CondensedTopology.SplitModel.Lower

open Forcing Forcing.TransitiveModel

variable {M : CTM.{u}} {P : ForcingPoset M.carrier}

open Filter SplitCopy

variable {I : FSFrame M.carrier} {b α β p : ZFSet.{u}} {hb : b ∈ M.carrier}
  {hf : ZFSet.IsFunc I.L I.names b} {m : ℕ → Motion M.carrier I.W}

/-- Coded motions preserving the iteration at all prefixes. -/
structure Motions (I : FSFrame M.carrier) {b : ZFSet.{u}} (hb : b ∈ M.carrier)
    (hf : ZFSet.IsFunc I.L I.names b) (m : ℕ → Motion M.carrier I.W) : Prop where
  /-- The motions act on the entries of conditions. -/
  acts : ∀ n, (m n).ActsOn I
  /-- One ground code for all the motions on this alphabet. -/
  coded : ∃ c ∈ M.carrier, ∀ n, ∀ w ∈ I.W, apply (apply c (zfNat n)) w = (m n).fn w
  /-- Invariance of each prefix. -/
  preserves : ∀ α, ∀ hα : α ∈ insert I.L I.L, ∀ n,
    (m n).Preserves (I.poset b hb hf α hα)

/-- The local lower bound in a generic extension by the preceding stages. -/
def Step (I : FSFrame M.carrier) {b : ZFSet.{u}} (hb : b ∈ M.carrier)
    (hf : ZFSet.IsFunc I.L I.names b) (m : ℕ → Motion M.carrier I.W) : Prop :=
  ∀ β, ∀ hβ : β ∈ I.L, ∀ A : Symmetries (I.before hb hf hβ), Realizes m A →
    ∀ G, IsGeneric (I.before hb hf hβ) G →
      let R := I.eval (apply b β) (genericSet (I.before hb hf hβ) G)
      ∀ w ∈ I.W, ∃ z ∈ I.W, ZFSet.pair z w ∈ R ∧ ∀ᶠ n in atTop, ZFSet.pair z ((m n).fn w) ∈ R

namespace Motions

variable (H : Motions I hb hf m)

include H

theorem zero (n : ℕ) : (m n).fn ∅ = ∅ := by
  apply (ZFSet.eq_empty _).mpr
  intro z hz
  obtain ⟨x, hx, -⟩ := ((H.acts n).set _ (I.empty_mem_conds I.L_mem) z).mp hz
  exact ZFSet.notMem_empty _ hx

theorem action {hα : α ∈ insert I.L I.L} (h : Tail m (I.poset b hb hf α hα)) :
    ∃ A : Symmetries (I.poset b hb hf α hα), Realizes m A := by
  obtain ⟨c, hc, he⟩ := H.coded
  refine h.action hc ?_ (H.preserves α hα) H.zero
  intro n p hp
  exact he n p ((H.acts n).sub (I.conds_mono (I.stage_mem hα) I.L_mem (I.stage_subset hα) hp))

private theorem lower_prefix (hs : Step I hb hf m) (hβ : β ∈ I.L)
    (A : Symmetries (I.before hb hf hβ)) (ha : Realizes m A)
    (hp : p ∈ I.conds β) {w : ZFSet.{u}} (hw : w ∈ I.W) :
    ∃ u ∈ I.conds β, ∃ z ∈ I.W,
      ZFSet.pair u p ∈ I.le b β ∧ FSNameMem (I.conds β) (I.le b β) (apply b β) u z w ∧
      ∀ᶠ n in atTop, ZFSet.pair u ((m n).fn p) ∈ I.le b β ∧
        FSNameMem (I.conds β) (I.le b β) (apply b β) u z ((m n).fn w) := by
  let P := I.before hb hf hβ
  obtain ⟨G, hg, hpg⟩ := exists_generic M P hp
  obtain ⟨z, hz, hzw, he⟩ := hs β hβ A ha G hg w hw
  obtain ⟨-, -, t, ht, htg⟩ := I.mem_eval.mp hzw
  have htg' := (mem_genericSet hg.subset).mp htg
  have hlate : ∀ᶠ n in atTop, ∃ t ∈ apply (apply b β) (ZFSet.pair z ((m n).fn w)), t ∈ G := by
    filter_upwards [he] with n hn
    obtain ⟨-, -, r, hr, hrg⟩ := I.mem_eval.mp hn
    exact ⟨r, hr, (mem_genericSet hg.subset).mp hrg⟩
  obtain ⟨c, hc, hce⟩ := H.coded
  obtain ⟨q, hq, hqt⟩ := simultaneous hg (apply_mem hb (trans I.L_mem hβ))
    (trans I.W_mem hz) (trans I.W_mem hw) hc (fun n ↦ hce n w hw) hlate
  obtain ⟨r, hr, hrp, hrt⟩ := hg.directed hpg htg'
  obtain ⟨s, hsg, hsr, hsq⟩ := hg.directed hr hq
  obtain ⟨u, hus, hum⟩ := A.lower _ (hg.subset hsg)
  refine ⟨u, hus.mem_left, z, hz, hus.trans (hsr.trans hrp), ?_, ?_⟩
  · exact fun v hv hvu ↦ ⟨v, hv, P.le_refl _ hv, t, ht, hg.subset htg',
      P.le_trans hvu (hus.trans (hsr.trans hrt))⟩
  filter_upwards [hum, hqt] with n hu ho
  refine ⟨?_, fsNameMem_of_le (fun _ _ _ h1 h2 ↦ P.le_trans h1 h2) (hus.trans hsq) ho⟩
  rw [← ha n p hp]
  exact hu.trans (((A.move n).le_iff _ (hg.subset hsg) _ hp).mp (hsr.trans hrp))

private theorem last (hs : Step I hb hf m) (hβ : β ∈ I.L)
    (hδ : insert β β ∈ insert I.L I.L)
    (A : Symmetries (I.before hb hf hβ)) (ha : Realizes m A)
    (hp : p ∈ I.conds (insert β β)) (hlast : β ∈ dom p) :
    ∃ q ∈ I.conds (insert β β), ZFSet.pair q p ∈ I.le b (insert β β) ∧
      ∀ᶠ n in atTop, ZFSet.pair q ((m n).fn p) ∈ I.le b (insert β β) := by
  have hδm := I.stage_mem hδ
  have hβm := trans I.L_mem hβ
  have hr := I.restrict_mem_conds hδm hβm (fun _ he ↦ ZFSet.mem_insert_of_mem _ he) hp
  have hw := I.apply_mem_aleph1 hδ hp hlast
  have hpL := I.conds_mono hδm I.L_mem (I.stage_subset hδ) hp
  have hrL := I.conds_mono hβm I.L_mem (I.L_ord.isTransitive _ hβ) hr
  obtain ⟨u, hu, z, hz, hup, hzw, ht⟩ := H.lower_prefix hs hβ A ha hr hw
  obtain ⟨hq, -, hle⟩ := I.insert_spec (book := b) hβ hu hz
  refine ⟨_, hq, hle p hp hup (fun _ _ ↦ hzw), ?_⟩
  filter_upwards [ht] with n hn
  apply hle _ (((H.acts n).mem_stage hδ).mpr hp)
  · rw [(H.acts n).restrict_image hpL hrL]
    exact hn.1
  · intro _ _
    rw [(H.acts n).apply_image hpL hlast]
    exact hn.2

/-- At every stage a single condition extends any given condition and all
sufficiently late translates. The restriction of the motion sequence is
coded in the model. -/
theorem lift (hs : Step I hb hf m) (α) (hα : α ∈ insert I.L I.L) :
    ∃ A : Symmetries (I.poset b hb hf α hα), Realizes m A := by
  induction α using ZFSet.inductionOn with
  | _ α ih =>
  apply H.action
  intro p hp
  have hαm := I.stage_mem hα
  have hsub := I.stage_subset hα
  have hd := ((I.mem_conds_iff hαm I.L_mem hsub).mp hp).2
  have hfin := ((I.mem_conds hαm).mp hp).2.2.2
  rcases exists_last_mem (S := α) hfin (fun _ h ↦ (I.ordinal hα).mem (hd h)) with
    he | ⟨β, hbp, hβα, hl⟩
  · have hp0 : p = ∅ := by
      apply (ZFSet.eq_empty _).mpr
      intro z hz
      obtain ⟨i, hi, y, -, rfl⟩ := ZFSet.mem_prod.mp (((I.mem_conds hαm).mp hp).2.1 hz)
      exact he i (mem_dom.mpr ⟨y, hz⟩) hi
    refine ⟨p, .refl hp, Eventually.of_forall (fun n ↦ ?_)⟩
    rw [hp0, H.zero]
    exact ForcingPoset.Le.refl (I.empty_mem_conds hαm)
  obtain ⟨hδ, hsδ⟩ := I.succ_stage hα hβα
  have hβ := hsub hβα
  have hpδ : p ∈ I.conds (insert β β) :=
    (I.mem_conds_iff (I.stage_mem hδ) hαm hsδ).mpr ⟨hp, fun _ h ↦ hl _ h (hd h)⟩
  obtain ⟨A, ha⟩ := ih β hβα (ZFSet.mem_insert_of_mem _ hβ)
  obtain ⟨q, hq, hqp, ht⟩ := H.last hs hβ hδ A ha hpδ hbp
  refine ⟨q, (I.iter_le_iff_of_mem hα hδ hsδ hq hpδ).mpr hqp, ?_⟩
  filter_upwards [ht] with n hn
  exact (I.iter_le_iff_of_mem hα hδ hsδ hq (((H.acts n).mem_stage hδ).mpr hpδ)).mpr hn

assert_standard_axioms lift

end Motions

end TopologyByExample.OpenProblems.CondensedTopology.SplitModel.Lower
