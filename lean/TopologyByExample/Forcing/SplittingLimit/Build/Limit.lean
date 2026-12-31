/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.SplittingLimit.Build.Completion

/-!
# Active rows at limit stages

Growth passes to the limit because every cylinder already occurs at a
previous stage. A request requiring activation at the limit was already
served at an earlier level witnessing the fork.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing.SplittingLimit.Build

open TransitiveModel FarRelationRows

variable {V : Set ZFSet.{u}} [TransitiveModel V]
  {k L a b H r q U : ZFSet.{u}}

private theorem earlier_basic (hk : k ∈ V) (ho : k.IsOrdinal) (ha : a ∈ k)
    (hs : ∀ i ∈ k, insert i i ∈ k) (hu : U ∈ basic V k) :
    ∃ b ∈ k, U ∈ basic V b := by
  have h0 := successor_le ha ho (zero_up_to (ho.mem ha))
  obtain ⟨he, hf, hl⟩ := mem_basic hu
  have ht := finite_of_mem_finSubsetsIn hk hf
  obtain ⟨b, hb, hg⟩ := exists_bound_finite ho h0 (fun i hi ↦ ⟨_, hs i hi, last i⟩)
    ht (fun _ hi ↦ basic_support hk hu hi)
  have hb' := trans hk hb
  have hf' := mem_finSubsetsIn_of_finite hb' ht (fun _ hi ↦ hg _ hi)
  exact ⟨_, hb, he ▸ pair_mem_basic.mpr ⟨hf', mem_finSubsetsIn_of_subset hb' hf' hl, hl⟩⟩

namespace Chain

variable (h : Chain V k L) (hs : ∀ i ∈ k, insert i i ∈ k)
  (hf : Frame V k H) (he : ∀ b ∈ k, apply H b = apply (diagonal V k L) b)

include h hs he

theorem valid (hq : q ∈ requests V k L) : Valid V k H q := by
  obtain ⟨a, ha, hq'⟩ := (ZFSet.mem_sep.mp hq).2
  have hg := h.agreement he ha (hs a ha)
  exact ((h.state a ha).work.valid _ hq').mono
    (fun _ hm ↦ before_last (successor_le (hs a ha) h.ord hm))
    (fun _ hm ↦ (hg.same _ hm).symm)

include hf

theorem grows (hr : r ∈ rows V k L) : Grows V k (apply H k) r := by
  intro U hu ht d hd
  obtain ⟨a, ha, hr'⟩ := (ZFSet.mem_sep.mp hr).2
  obtain ⟨b, hb, hu'⟩ := earlier_basic h.km h.ord ha hs hu
  obtain ⟨c, hc, hl, hl'⟩ := h.common ha hb
  have hc' := hs c hc
  have hg := h.agreement he hc hc'
  have hr'' := (h.le ha hc hl).rows hr'
  have hA := (h.state c hc).work.act
  have hS := hA.sound _ hr''
  have hb' := trans h.km hb
  have hU := basic_mono hb' (trans h.km hc')
    (show b ⊆ insert c c from fun _ hm ↦ before_last (hl' hm)) hu'
  have hu'' := basic_support (trans h.km hc') hU
  have hp (y) (hy : y ∈ apply H k) :
      y ∩ insert c c ∈ apply (treeOf (apply L c)) (insert c c) := by
    rw [← hg.same _ (last _)]
    exact hf.drop (before_last hc') hy
  obtain ⟨x, hx, hx', hh⟩ := ht
  refine (hA.grows _ hr'' _ hU ⟨_, hp _ hx, (cut_cut hS.top).trans hx',
    (inter_hits hu'').mpr hh⟩ d hd).mono fun n _ hm ↦ hm.mono ?_
  intro t ht
  obtain ⟨ht', hi⟩ := mem_good.mp ht
  exact mem_good.mpr ⟨ht', fun y hy hy' ↦ (inter_hits hu'').mp
    (hi _ (hp y hy) ((cut_cut hS.sub).trans hy'))⟩

theorem engaged : Engaged (apply H k) (rows V k L) := by
  intro r hr
  obtain ⟨a, ha, hr'⟩ := (ZFSet.mem_sep.mp hr).2
  have hg := h.agreement he ha (hs a ha)
  have hw := (h.state a ha).work
  apply hf.lift_fork (before_last (hs a ha)) (hw.act.sound r hr').sub
  rw [hg.same _ (last _)]
  exact hw.engaged r hr'

omit hf he in
theorem served (hp : apply H k = topPaths V k (diagonal V k L)) :
    Served (apply H k) (rows V k L) (requests V k L) := by
  intro q hq z hz ht
  obtain ⟨a, ha, hq'⟩ := (ZFSet.mem_sep.mp hq).2
  have hb := successor_le (hs a ha) h.ord ((h.state a ha).work.valid q hq').1.lo
  rw [hp] at ht
  obtain ⟨c, hc, hl, hl', ht'⟩ := h.earlier_fork hs ha hb ht
  rw [h.at_index hc] at ht'
  have hU := (h.frame hc).lift_fork (own_level c) hl' ht'
  obtain ⟨r, hr, hr'⟩ := (h.state c hc).work.served _ ((h.le ha hc hl).requests hq') z hz hU
  exact ⟨r, h.rs hc hr, hr'⟩

theorem working (hp : apply H k = topPaths V k (diagonal V k L)) :
    Working V k H (requests V k L) (rows V k L) := by
  refine ⟨hf, h.qm, h.qc hf.ac, fun _ hq ↦ h.valid hs he hq,
    ⟨h.rm, h.rc hf.ac, ?_, fun _ hr ↦ h.grows hs hf he hr, h.sparse⟩,
    ?_, h.engaged hs hf he, h.served hs hp⟩
  · intro r hr
    obtain ⟨a, ha, hr'⟩ := (ZFSet.mem_sep.mp hr).2
    exact ((h.state a ha).work.act.sound r hr').mono (successor_le ha h.ord)
  intro r hr
  obtain ⟨a, ha, hr'⟩ := (ZFSet.mem_sep.mp hr).2
  exact (h.state a ha).work.encoded r hr'

omit hf he in
theorem continue_limit (hk : k ∈ aleph1In V) :
    ∃ S, State V k S ∧ ∀ b ∈ k, Continues (insert b b) (apply L b) S := by
  obtain ⟨H, hf, he, hp⟩ := h.complete hk hs
  refine ⟨_, state_pack (h.working hs hf he hp) (h.reg he), fun b hb ↦ ?_⟩
  constructor <;> simp only [treeOf, registry, requestsOf, rowsOf, low_pack, high_pack,
    pin_pack, book_pack]
  · exact h.agreement he hb (hs b hb)
  · exact h.qs hb
  exact h.rs hb

omit hs hf he in
theorem continue_all (hk : k ∈ aleph1In V) :
    ∃ S, State V k S ∧ ∀ b ∈ k, Continues (insert b b) (apply L b) S := by
  by_cases hs : ∀ i ∈ k, insert i i ∈ k
  · exact h.continue_limit hs hk
  push Not at hs
  obtain ⟨i, hi, hm⟩ := hs
  have ho := isOrdinal_insert_self (h.ord.mem hi)
  exact h.continue_succ (((ho.subset_iff_eq_or_mem h.ord).mp
    (successor_le hi h.ord)).resolve_right hm).symm

end Chain

end TopologyByExample.Forcing.SplittingLimit.Build
