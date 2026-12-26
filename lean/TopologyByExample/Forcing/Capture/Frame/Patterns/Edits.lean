/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

import TopologyByExample.Forcing.SouslinPair.Coherent
public import TopologyByExample.Forcing.Capture.Frame.Patterns.Base
public import TopologyByExample.Forcing.Capture.Frame.Patterns.Patterns
import TopologyByExample.Forcing.CohenSymmetry.Finite

/-!
# Finite modifications of assignments

Overwriting an assignment on a finite set does not affect coherence.
On any given countable domain there are only countably many such edits.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing.CapturePatterns

open TransitiveModel

variable {V : Set ZFSet.{u}} [TransitiveModel V]
variable {D E F B s t v e x y : ZFSet.{u}}

/-- Overwrite the values of `s` on the domain of `e`. -/
def overlay (s e : ZFSet.{u}) := e ∪ (s \ restrict s (dom e))

/-- The coordinates overwritten by an edit take the new values. -/
theorem pair_mem_overlay : ZFSet.pair x y ∈ overlay s e ↔
    ZFSet.pair x y ∈ e ∨ ZFSet.pair x y ∈ s ∧ x ∉ dom e := by
  rw [overlay, ZFSet.mem_union, ZFSet.mem_sdiff, pair_mem_restrict]
  tauto

/-- The domain after overwriting. -/
theorem dom_overlay : dom (overlay s e) = dom s ∪ dom e := by
  ext x
  rw [ZFSet.mem_union]
  constructor
  · intro h
    obtain ⟨y, hy⟩ := mem_dom.mp h
    exact (pair_mem_overlay.mp hy).elim (fun h ↦ Or.inr (mem_dom.mpr ⟨y, h⟩))
      fun h ↦ Or.inl (mem_dom.mpr ⟨y, h.1⟩)
  · intro h
    by_cases hx : x ∈ dom e
    · obtain ⟨y, hy⟩ := mem_dom.mp hx
      exact mem_dom.mpr ⟨y, pair_mem_overlay.mpr (.inl hy)⟩
    obtain ⟨y, hy⟩ := mem_dom.mp (h.resolve_right hx)
    exact mem_dom.mpr ⟨y, pair_mem_overlay.mpr (.inr ⟨hy, hx⟩)⟩

/-- The overlay contains every pair of the edit. -/
theorem sub_overlay (s e : ZFSet.{u}) : e ⊆ overlay s e :=
  fun _ h ↦ ZFSet.mem_union.mpr (.inl h)

/-- Overwriting preserves extension of the original graph. -/
theorem overlay_mono (h : s ⊆ t) (e : ZFSet.{u}) : overlay s e ⊆ overlay t e := by
  intro p hp
  rcases ZFSet.mem_union.mp hp with hp | hp
  · exact sub_overlay _ _ hp
  obtain ⟨hp, hn⟩ := ZFSet.mem_sdiff.mp hp
  exact ZFSet.mem_union.mpr (.inr (ZFSet.mem_sdiff.mpr ⟨h hp, fun h' ↦
    hn (mem_restrict.mpr ⟨hp, (mem_restrict.mp h').2⟩)⟩))

/-- If `t` extends an edit of `s`, then restoring `s` and editing again gives `t`. -/
theorem restore_overlay (h : overlay s e ⊆ t) (hs : IsFunction s) (ht : IsFunction t) :
    overlay (overlay t s) e = t := by
  ext p
  by_cases hp : ∃ i j, p = ZFSet.pair i j
  · obtain ⟨i, j, rfl⟩ := hp
    rw [pair_mem_overlay, pair_mem_overlay]
    constructor
    · rintro (he | ⟨hs | ⟨ht, -⟩, hn⟩)
      · exact h (pair_mem_overlay.mpr (.inl he))
      · exact h (pair_mem_overlay.mpr (.inr ⟨hs, hn⟩))
      · exact ht
    intro ht'
    by_cases he : i ∈ dom e
    · obtain ⟨k, hk⟩ := mem_dom.mp he
      have hj := ht.2 _ _ _ (h (pair_mem_overlay.mpr (.inl hk))) ht'
      exact Or.inl (hj ▸ hk)
    refine Or.inr ⟨?_, he⟩
    by_cases hi : i ∈ dom s
    · obtain ⟨k, hk⟩ := mem_dom.mp hi
      have hj := ht.2 _ _ _ (h (pair_mem_overlay.mpr (.inr ⟨hk, he⟩))) ht'
      exact Or.inl (hj ▸ hk)
    exact Or.inr ⟨ht', hi⟩
  constructor
  · intro h'
    rcases ZFSet.mem_union.mp h' with h' | h'
    · exact h (sub_overlay _ _ h')
    rcases ZFSet.mem_union.mp (ZFSet.mem_sdiff.mp h').1 with h' | h'
    · exact (hp (hs.1 p h')).elim
    exact (ZFSet.mem_sdiff.mp h').1
  · intro h'
    exact (hp (ht.1 p h')).elim

/-- Extending an overlay can be expressed as a bounded formula. -/
theorem overlay_sub_def : Definable3 V (fun s e t ↦ overlay s e ⊆ t) := by
  have h : Definable3 V (fun s e t ↦ e ⊆ t ∧ ∀ w ∈ s, w ∉ restrict s (dom e) → w ∈ t) := by
    zfdef
  refine h.of_iff fun _ _ ↦ ?_
  constructor
  · rintro ⟨he, hs⟩ _ hw
    exact (ZFSet.mem_union.mp hw).elim (fun h ↦ he h)
      fun h ↦ hs _ (ZFSet.mem_sdiff.mp h).1 (ZFSet.mem_sdiff.mp h).2
  · exact fun h ↦ ⟨fun _ he ↦ h (sub_overlay _ _ he), fun _ hs hn ↦
      h (ZFSet.mem_union.mpr (.inr (ZFSet.mem_sdiff.mpr ⟨hs, hn⟩)))⟩

/-- The overlay of assignments is an assignment. -/
theorem overlay_assignment {wide : Bool} (hD : D ∈ V) (hs : s ∈ assignments V D wide)
    (he : e ∈ assignments V D wide) : overlay s e ∈ assignments V D wide := by
  obtain ⟨hsm, hsp, hsf, hsc⟩ := (mem_assignments hD).mp hs
  have hrem := sdiff_mem hsm (restrict_mem hsm (dom_mem (trans (assignments_mem hD) he)))
  have hr : s \ restrict s (dom e) ∈ assignments V D wide := by
    refine (mem_assignments hD).mpr ⟨hrem, fun _ h ↦ hsp (ZFSet.mem_sdiff.mp h).1,
      ⟨fun x h ↦ hsf.1 x (ZFSet.mem_sdiff.mp h).1, fun i j k h h' ↦
        hsf.2 i j k (ZFSet.mem_sdiff.mp h).1 (ZFSet.mem_sdiff.mp h').1⟩,
      isCountableIn_of_subset (dom_mem hrem) (dom_mem hsm) ?_ hsc⟩
    intro x hx
    obtain ⟨y, hy⟩ := mem_dom.mp hx
    exact mem_dom.mpr ⟨y, (ZFSet.mem_sdiff.mp hy).1⟩
  refine union_assignment hD he hr ?_
  intro i j k hij hik
  obtain ⟨hk, hn⟩ := ZFSet.mem_sdiff.mp hik
  exact (hn (pair_mem_restrict.mpr ⟨hk, mem_dom.mpr ⟨_, hij⟩⟩)).elim

/-- The overlay of two graphs coherent with `v` is coherent with `v`. -/
theorem Coherent.overlay (h : Coherent s v) (h' : Coherent e v) :
    Coherent (overlay s e) v :=
  h'.union (h.mono (fun _ h ↦ (ZFSet.mem_sdiff.mp h).1) (fun _ h ↦ h))

/-- The finite edits of assignments. -/
def edits (V : Set ZFSet.{u}) [TransitiveModel V] (D : ZFSet.{u}) :=
  b3FinSubsetsIn V (ZFSet.prod D ZFSet.omega) ∩ assignments V D

/-- Edits form an internal set. -/
theorem edits_mem (hD : D ∈ V) : edits V D ∈ V :=
  inter_mem (b3FinSubsetsIn_mem (prod_mem hD omega_mem)) (assignments_mem hD)

/-- An edit is a finite assignment. -/
theorem mem_edits (hD : D ∈ V) :
    e ∈ edits V D ↔ e ∈ assignments V D ∧ Set.Finite {z | z ∈ e} := by
  rw [edits, ZFSet.mem_inter, mem_finSubsetsIn_iff (prod_mem hD omega_mem)]
  exact ⟨fun h ↦ ⟨h.2, h.1.2⟩, fun h ↦ ⟨⟨((mem_assignments hD).mp h.1).2.1, h.2⟩, h.1⟩⟩

/-- The set of coordinates used by an edit is finite. -/
theorem edit_dom_finite (hD : D ∈ V) (he : e ∈ edits V D) : {i | i ∈ dom e}.Finite := by
  obtain ⟨ha, hf⟩ := (mem_edits hD).mp he
  have hg := ((mem_assignments hD).mp ha).2.2.1
  refine hf.of_injOn (f := fun i ↦ ZFSet.pair i (apply e i)) ?_ ?_
  · exact fun i hi ↦ pair_apply_mem hg hi
  · exact fun i _ j _ h ↦ (ZFSet.pair_inj.mp h).1

/-- An edit is coherent with any assignment. -/
theorem edit_coherent (hD : D ∈ V) (he : e ∈ edits V D) (v : ZFSet.{u}) : Coherent e v := by
  refine (edit_dom_finite hD he).subset ?_
  rintro i ⟨j, -, hij, -⟩
  exact mem_dom.mpr ⟨j, hij⟩

/-- There are only countably many edits on a countable set of coordinates. -/
theorem edits_countable (hD : D ∈ V) (hE : E ∈ V) (hc : IsCountableIn V E) :
    IsCountableIn V (ZFSet.sep (fun e ↦ dom e ⊆ E) (edits V D)) := by
  have h := prod_mem hE (omega_mem (M := V))
  refine isCountableIn_of_subset (sep_mem_of_definable (by zfdef) (edits_mem hD))
    (b3FinSubsetsIn_mem h) ?_ (b3_hasInjectionIn_finSubsetsIn h omega_mem
      (isCardinalIn_alephNatIn 0) (fun _ h ↦ h)
      (isCountableIn_prod hE omega_mem hc isCountableIn_omega))
  intro e he
  obtain ⟨he, hd⟩ := ZFSet.mem_sep.mp he
  obtain ⟨ha, hf⟩ := (mem_edits hD).mp he
  refine (mem_finSubsetsIn_iff h).mpr ⟨fun z hz ↦ ?_, hf⟩
  obtain ⟨x, -, y, hy, rfl⟩ := ZFSet.mem_prod.mp (((mem_assignments hD).mp ha).2.1 hz)
  exact ZFSet.pair_mem_prod.mpr ⟨hd (mem_dom.mpr ⟨_, hz⟩), hy⟩


/-- Change the finitely many coordinates needed for agreement on the overlap. -/
theorem exists_edit (hD : D ∈ V) (hs : s ∈ assignments V D) (ht : t ∈ assignments V D)
    (hc : Coherent s t) : ∃ e ∈ edits V D, dom e ⊆ dom s ∧ Agree (overlay s e) t := by
  have hd : ∀ i ∈ clashes s t, i ∈ dom s := by
    rintro i ⟨j, _, h, -⟩
    exact mem_dom.mpr ⟨j, h⟩
  have hx : ∀ i ∈ clashes s t, i ∈ D := fun i hi ↦ dom_sub hD hs (hd i hi)
  obtain ⟨E, hm, -, hE⟩ := CohenSymmetry.realise_finite hc (fun i hi ↦ trans hD (hx i hi))
  have hf := ((mem_assignments hD).mp ht).2.2.1
  have he := assignments_mono hm hD (fun i hi ↦ hx i ((hE i).mp hi))
    (restrict_assignment hD hm ht)
  have hfin : {z | z ∈ restrict t E}.Finite := by
    refine (Set.Finite.image (fun i ↦ ZFSet.pair i (apply t i)) hc).subset ?_
    intro z hz
    obtain ⟨hz, i, hi, j, rfl⟩ := mem_restrict.mp hz
    exact ⟨i, (hE i).mp hi, congrArg (ZFSet.pair i) (apply_eq_of_mem hf hz)⟩
  refine ⟨_, (mem_edits hD).mpr ⟨he, hfin⟩, ?_, ?_⟩
  · rw [dom_restrict]
    exact fun i hi ↦ hd i ((hE i).mp (ZFSet.mem_inter.mp hi).2)
  intro i j k hij hik
  rcases pair_mem_overlay.mp hij with hij | ⟨hij, hn⟩
  · exact hf.2 i j k (pair_mem_restrict.mp hij).1 hik
  exact of_not_not fun hne ↦ hn (mem_dom.mpr ⟨k, pair_mem_restrict.mpr
    ⟨hik, (hE i).mpr ⟨j, k, hij, hik, hne⟩⟩⟩)

/-- The patterns with a given countable domain form a countable set. -/
theorem System.full_countable (H : System V D B) (hE : E ∈ V) (hd : E ⊆ D)
    (hc : IsCountableIn V E) :
    IsCountableIn V (ZFSet.sep (fun t ↦ dom t = E) (patterns V D B)) := by
  obtain ⟨s, hs, hse⟩ := H.full hE hd hc
  have hsm := H.internal hs
  have he := edits_mem H.coords
  have hS := patterns_mem (wide := false) H.coords H.mem
  let U := ZFSet.sep (fun e ↦ dom e ⊆ E) (edits V D)
  have hU : U ∈ V := sep_mem_of_definable (by zfdef) he
  let X := ZFSet.sep (fun t ↦ dom t = E) (patterns V D B)
  have hX : X ∈ V := sep_mem_of_definable (by zfdef) hS
  refine SouslinPair.countable_of_relation hX hU (edits_countable H.coords hE hc)
    (R := fun t e ↦ overlay s e ⊆ t) (by zfdef [overlay_sub_def (V := V)]) ?_ ?_
  · intro t ht
    obtain ⟨ht, hte⟩ := ZFSet.mem_sep.mp ht
    obtain ⟨e, he, hde, ha⟩ := exists_edit H.coords (H.mem_patterns.mp hs).1
      (H.mem_patterns.mp ht).1 (H.coherent hs ht)
    have hv := overlay_assignment H.coords (H.mem_patterns.mp hs).1 ((mem_edits H.coords).mp he).1
    refine ⟨e, ZFSet.mem_sep.mpr ⟨he, hse ▸ hde⟩, fun z hz ↦ ?_⟩
    obtain ⟨i, j, rfl⟩ := ((mem_assignments H.coords).mp hv).2.2.1.1 _ hz
    have hi : i ∈ dom (overlay s e) := mem_dom.mpr ⟨j, hz⟩
    rw [dom_overlay, ZFSet.mem_union] at hi
    obtain ⟨k, hk⟩ := mem_dom.mp (show i ∈ dom t by
      rw [hte, ← hse]
      exact hi.elim id fun h ↦ hde h)
    exact (ha i j k hz hk).symm ▸ hk
  · intro t ht v hv e _ h₁ h₂
    obtain ⟨ht, hte⟩ := ZFSet.mem_sep.mp ht
    obtain ⟨hv, hve⟩ := ZFSet.mem_sep.mp hv
    have hsub : ∀ w ∈ patterns V D B, dom w = E → overlay s e ⊆ w → w ⊆ overlay s e := by
      intro w hw hwe h z hz
      obtain ⟨i, j, rfl⟩ := (H.function hw).1 z hz
      have hi : i ∈ dom w := mem_dom.mpr ⟨_, hz⟩
      rw [hwe, ← hse] at hi
      obtain ⟨k, hk⟩ := mem_dom.mp (show i ∈ dom (overlay s e) by
        rw [dom_overlay]
        exact ZFSet.mem_union.mpr (.inl hi))
      exact (H.function hw).2 _ _ _ (h hk) hz ▸ hk
    exact ZFSet.ext fun _ ↦ ⟨fun h ↦ h₂ (hsub t ht hte h₁ h), fun h ↦ h₁ (hsub v hv hve h₂ h)⟩

end TopologyByExample.Forcing.CapturePatterns
