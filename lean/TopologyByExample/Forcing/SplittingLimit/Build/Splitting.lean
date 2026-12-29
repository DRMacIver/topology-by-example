/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.SplittingLimit.Build.Marks
public import TopologyByExample.Forcing.SplittingLimit.Build.OneStep

/-!
# Preservation of growth when a point splits

A lift away from the split point is handled by local continuity. Over the split
point, each colour of the retained pairs gives sufficiently many whole fibres in
the desired neighbourhood.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing.SplittingLimit.Build

open TransitiveModel FarRelationRows

variable {V : Set ZFSet.{u}} [TransitiveModel V] {a K R s P x r f U : ZFSet.{u}}

theorem Active.restrict (h : Active V a K R) {S : ZFSet.{u}} (hs : S ∈ V) (hl : S ⊆ R) :
    Active V a K S :=
  ⟨hs, isCountableIn_of_subset hs h.mem hl h.count,
    fun _ hr ↦ h.sound _ (hl hr), fun _ hr ↦ h.grows _ (hl hr),
    fun _ hr _ hq ↦ h.sparse _ (hl hr) _ (hl hq)⟩

theorem Grows.next_away (hg : Grows V a K r) (ha : a ∈ V) (hp : Local V a K s P)
    (hr : Sound V a r) (hu : U ∈ basic V (insert a a)) (hx : x ∈ forkAt V a K s P)
    (he : x ∩ high r = pin r) (hh : Hits x U) (hne : x ∩ a ≠ s) :
    ∀ k ∈ ZFSet.omega, Late fun n ↦ Many V k n (good (forkAt V a K s P) r U n) := by
  obtain ⟨W, hw, hW, hm⟩ := previous_basic ha hu hh
  obtain ⟨D, hd, hD, hl⟩ := hp _ (forkAt_down hx) hne
  obtain ⟨B, hb, hB, hb'⟩ := common ha hw hd hW hD
  have ht : Meets K (high r) (pin r) B :=
    ⟨_, forkAt_down hx, (cut_cut hr.top).trans he, hB⟩
  intro k hk
  refine (hg _ hb ht _ hk).mono fun n _ hn ↦ hn.mono fun d h ↦ ?_
  obtain ⟨hd, hi⟩ := mem_good.mp h
  refine mem_good.mpr ⟨hd, fun y hy hey ↦ ?_⟩
  obtain ⟨hwy, hdy⟩ := hb' _ (hi _ (forkAt_down hy) ((cut_cut hr.sub).trans hey))
  obtain ⟨hs, hP⟩ := hl _ (forkAt_down hy) hdy
  exact hm y hwy (((mem_forkAt.mp hy).2.2.resolve_left hs).trans
    (hP.trans ((mem_forkAt.mp hx).2.2.resolve_left hne).symm))

namespace Scene.Table

variable {C : Scene V} (h : C.Table f)

include h

theorem next_over (hb : C.marks f snd ⊆ P) (hd : ∀ y ∈ C.marks f fst, y ∉ P)
    (hr : r ∈ C.R) (hu : U ∈ basic V (insert C.a C.a)) (he : x ∩ C.a = C.s) (hh : Hits x U) :
    ∀ k ∈ ZFSet.omega, Late fun n ↦ Many V k n (good (forkAt V C.a C.K C.s P) r U n) := by
  obtain ⟨W, hw, hW, hm⟩ := previous_basic C.am hu hh
  rw [he] at hW
  obtain ⟨j, hj, hcover⟩ := (C.ball_covers hw hW).exists
  have hs := C.act.sound r hr
  intro k hk
  refine (((h.late r hr k hk).and (h.late r hr j hj)).and (h.late_keep hr)).mono
    fun n hn ht ↦ ?_
  obtain ⟨⟨hk', hj'⟩, hi⟩ := ht
  have hwit {p : ZFSet.{u} → ZFSet.{u}} (hp : ∀ w, p w ⊆ both w)
      (hbit : ∀ z ∈ C.marks f p, (z ∈ P ↔ C.a ∈ x))
      (ht : Many V k n (p (atPair f r n))) :
      Many V k n (good (forkAt V C.a C.K C.s P) r U n) := by
    refine ht.mono fun d hmem ↦ ?_
    have hclaim := hp _ hmem
    refine mem_good.mpr ⟨((h.init r hr n hn).2 d hclaim).1, fun y hy hcut ↦ ?_⟩
    have hy' := forkAt_down hy
    have heq : y ∩ C.a ∩ low r = d := (cut_cut hs.sub).trans hcut
    have hmem' : y ∩ C.a ∩ low r ∈ p (atPair f r n) := by rwa [heq]
    have hcl : Claim f r n (y ∩ C.a) := hp _ hmem'
    have hmark : y ∩ C.a ∈ C.marks f p :=
      mem_marks.mpr ⟨hy', r, hr, n, hn, hi, hmem'⟩
    have hne : y ∩ C.a ≠ C.s := fun he ↦ h.not_claim hr hn (he ▸ hcl)
    exact hm _ (hcover _ ((hj'.2.2 _ hclaim).1 _ hy' heq))
      (((mem_forkAt.mp hy).2.2.resolve_left hne).trans (hbit _ hmark))
  by_cases hax : C.a ∈ x
  · exact hwit take_snd (fun _ h ↦ iff_of_true (hb h) hax) hk'.2.1
  exact hwit take_fst (fun _ h ↦ iff_of_false (hd _ h) hax) hk'.1

end Scene.Table

/-- The specified point can be split while preserving the growth and sparsity conditions. -/
theorem Active.split (h : Active V a K R) (ha : a ∈ V) (hc : IsCountableIn V a)
    (hK : K ∈ V) (hk : Closed V a K) (hs : s ∈ K) :
    ∃ P ∈ V, Local V a K s P ∧ Active V (insert a a) (forkAt V a K s P) R := by
  let S := ZFSet.sep (Under s) R
  have hsm := trans hK hs
  have hm : S ∈ V := by
    apply sep_mem_of_definable _ h.mem
    unfold Under high pin
    zfdef [definable_fst, definable_snd] <;> first | exact fun _ ↦ fst_mem | exact fun _ ↦ snd_mem
  have ht := h.restrict hm ZFSet.sep_subset
  obtain ⟨e, he, hi⟩ := hc
  obtain ⟨g, hg, hj⟩ := ht.count
  let C : Scene V := ⟨a, K, S, s, e, g, ha, hK, hs, he, hg, hi, hj, ht,
    fun _ h ↦ (ZFSet.mem_sep.mp h).2⟩
  obtain ⟨f, hf⟩ := C.exists_table
  obtain ⟨P, hp, hloc, hb, hd⟩ := hf.separator fun _ hx ↦ ((mem_powersetIn ha).mp (hk.1 hx)).2
  refine ⟨P, hp, hloc, h.mem, h.count,
    fun r hr ↦ (h.sound r hr).mono (subset_insert_self a), ?_, h.sparse⟩
  intro r hr U hu ht
  obtain ⟨x, hx, he, hh⟩ := ht
  by_cases hxs : x ∩ a = s
  · have hr' : r ∈ C.R := ZFSet.mem_sep.mpr ⟨hr, by
      unfold Under
      rw [← hxs, cut_cut (h.sound r hr).top, he]⟩
    exact hf.next_over hb hd hr' hu hxs hh
  exact (h.grows r hr).next_away ha hloc (h.sound r hr) hu hx he hh hxs

end TopologyByExample.Forcing.SplittingLimit.Build
