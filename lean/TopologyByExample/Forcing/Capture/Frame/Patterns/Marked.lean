/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Capture.Frame.Patterns.Edits
public import TopologyByExample.Forcing.Capture.Frame.Patterns.Label
public import TopologyByExample.Forcing.Capture.Frame.Patterns.Priority
public import TopologyByExample.Forcing.Poset.Product

/-!
# The closed order of conditions with a distinguished assignment

Keep a single assignment alongside a preparation condition. It covers the
support and agrees modulo finite changes with every member of the condition.
Both the condition and the assignment grow by inclusion.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing.CapturePatterns

open TransitiveModel

open TreePoset (ctbl ctbl_mem mem_ctbl)

variable {V : Set ZFSet.{u}} [TransitiveModel V]
variable {D X a b s t v e C x y : ZFSet.{u}} {hD : D ∈ V}

variable {wide : Bool}

/-- The product order on families and distinguished assignments. -/
def pairOrder (hD : D ∈ V) (wide : Bool := false) :=
  prodPoset (prep hD wide)
    (extensions (assignments_mem (wide := wide) hD) (empty_mem_assignments hD))

/-- A distinguished assignment covering all the support of a preparation condition. -/
structure Marked (hD : D ∈ V) (a s : ZFSet.{u}) (wide : Bool := false) : Prop where
  family : a ∈ (prep hD wide).P
  assignment : s ∈ assignments V D wide
  covers : ∀ t ∈ a, dom t ⊆ dom s
  coherent : ∀ t ∈ a, Coherent s t

/-- The suborder of the product satisfying the coverage and coherence conditions. -/
def marked (hD : D ∈ V) (wide : Bool := false) :=
  ZFSet.pairSep (fun a s ↦ ∀ t ∈ a, dom t ⊆ dom s ∧ CoherentIn V D s t)
    (prep hD wide).P (assignments V D wide)

/-- The set of marked conditions is internal. -/
theorem marked_mem (hD : D ∈ V) (wide : Bool := false) : marked hD wide ∈ V :=
  pairSep_mem (by zfdef [definable_coherentIn hD]) (prep hD wide).P_mem (assignments_mem hD)

/-- Marked conditions are pairs in the product order. -/
theorem marked_sub (hD : D ∈ V) (wide : Bool := false) :
    marked hD wide ⊆ (pairOrder hD wide).P := Filling.pairSep_subset

/-- Characterisation of marked pairs. -/
theorem mem_marked : ZFSet.pair a s ∈ marked hD wide ↔ Marked hD a s wide := by
  rw [marked, pair_mem_pairSep]
  constructor
  · rintro ⟨ha, hs, h⟩
    exact ⟨ha, hs, fun t ht ↦ (h t ht).1, fun t ht ↦
      (coherentIn_iff hD hs ((mem_prep.mp ha).2.1 ht)).mp (h t ht).2⟩
  · intro h
    exact ⟨h.family, h.assignment, fun t ht ↦ ⟨h.covers t ht,
      (coherentIn_iff hD h.assignment ((mem_prep.mp h.family).2.1 ht)).mpr (h.coherent t ht)⟩⟩

/-- Eliminate an arbitrary element of the marked order. -/
theorem marked_cases (hx : x ∈ marked hD wide) :
    ∃ a s, x = ZFSet.pair a s ∧ Marked hD a s wide := by
  obtain ⟨a, -, s, -, rfl⟩ := ZFSet.mem_prod.mp (marked_sub hD wide hx)
  exact ⟨a, s, rfl, mem_marked.mp hx⟩

/-- The order on two marked conditions is coordinatewise reverse inclusion. -/
theorem Marked.le_iff (h : Marked hD a s wide) (h' : Marked hD b t wide) :
    (pairOrder hD wide).Le (ZFSet.pair b t) (ZFSet.pair a s) ↔ a ⊆ b ∧ s ⊆ t := by
  rw [pairOrder, prodPoset_le_iff, prep_le, extensions_le]
  exact ⟨fun h ↦ ⟨h.1.2.2, h.2.2.2⟩, fun hl ↦
    ⟨⟨h'.family, h.family, hl.1⟩, h'.assignment, h.assignment, hl.2⟩⟩

/-- Any assignment coherent with a family extends to a distinguished assignment. -/
theorem exists_marked (ha : a ∈ (prep hD wide).P) (hs : s ∈ assignments V D wide)
    (hc : ∀ t ∈ a, Coherent s t) : ∃ v, Marked hD a v wide ∧ s ⊆ v := by
  obtain ⟨t, ht, hd⟩ := exists_prep_anchor ha
  have hx := mem_prep.mp ht.mem_left
  have hta := hx.2.1 (ZFSet.mem_insert t a)
  refine ⟨overlay t s, ⟨ha, overlay_assignment hD hta hs, ?_, ?_⟩, sub_overlay _ _⟩
  · intro v hv i hi
    rw [dom_overlay, hd]
    exact ZFSet.mem_union.mpr (.inl (mem_support.mpr ⟨v, hv, hi⟩))
  · intro v hv
    exact (hx.2.2.2 t (ZFSet.mem_insert _ _) v (ZFSet.mem_insert_of_mem _ hv)).overlay (hc v hv)

/-- Every preparation condition admits a distinguished assignment. -/
theorem exists_mark (ha : a ∈ (prep hD wide).P) : ∃ v, Marked hD a v wide := by
  obtain ⟨v, h, -⟩ := exists_marked ha (empty_mem_assignments hD) (fun _ _ ↦ agree_empty.coherent)
  exact ⟨v, h⟩

/-- The distinguished assignment can be adjoined to the preparation. -/
theorem Marked.insert (h : Marked hD a s wide) : (prep hD wide).Le (insert s a) a :=
  insert_prep h.family h.assignment h.coherent

/-- Overwriting the distinguished assignment with a finite edit preserves markedness. -/
theorem Marked.edit (h : Marked hD a s) (he : e ∈ edits V D) :
    Marked hD a (overlay s e) := by
  refine ⟨h.family, overlay_assignment hD h.assignment ((mem_edits hD).mp he).1,
    fun t ht i hi ↦ ?_, fun t ht ↦ (h.coherent t ht).overlay (edit_coherent hD he t)⟩
  rw [dom_overlay]
  exact ZFSet.mem_union.mpr (.inl (h.covers _ ht hi))

/-- After extending a finitely edited assignment, the original values can be restored. -/
theorem Marked.restore (h : Marked hD a s) (h' : Marked hD b t)
    (he : e ∈ edits V D) (hl : overlay s e ⊆ t) :
    Marked hD b (overlay t s) ∧ overlay (overlay t s) e = t := by
  have hs := ((mem_assignments hD).mp h.assignment).2.2.1
  have ht := ((mem_assignments hD).mp h'.assignment).2.2.1
  have hc : Coherent s t := by
    refine (edit_coherent hD he s).subset ?_
    rintro i ⟨j, k, hj, hk, hn⟩
    by_cases hi : i ∈ dom e
    · obtain ⟨l, hl'⟩ := mem_dom.mp hi
      exact ⟨l, j, hl', hj, fun heq ↦ hn (ht.2 _ _ _ (heq ▸ hl (sub_overlay _ _ hl')) hk)⟩
    exact (hn (ht.2 i j k (hl (pair_mem_overlay.mpr (.inr ⟨hj, hi⟩))) hk)).elim
  refine ⟨⟨h'.family, overlay_assignment hD h'.assignment h.assignment, ?_,
    fun v hv ↦ (h'.coherent v hv).overlay
      (hc.trans (h'.coherent v hv) fun _ hi ↦ h'.covers _ hv (ZFSet.mem_inter.mp hi).2)⟩,
    restore_overlay hl hs ht⟩
  intro v hv i hi
  rw [dom_overlay]
  exact ZFSet.mem_union.mpr (.inl (h'.covers _ hv hi))

/-- The union of a countable family of agreeing assignments is an assignment. -/
theorem sUnion_assignment (hD : D ∈ V) (hm : X ∈ V) (hc : IsCountableIn V X)
    (hs : X ⊆ assignments V D wide) (h : ∀ s ∈ X, ∀ t ∈ X, Agree s t) :
    ZFSet.sUnion X ∈ assignments V D wide := by
  refine (mem_assignments hD).mpr ⟨sUnion_mem hm, fun z hz ↦ ?_, ⟨fun z hz ↦ ?_, ?_⟩,
    hasInjectionIn_dom_sUnion omega_mem (isCardinalIn_alephNatIn 0) (fun _ h ↦ h) hm hc
      (fun _ hx ↦ ((mem_assignments hD).mp (hs hx)).2.2.2)⟩
  · obtain ⟨s, hs', hz⟩ := ZFSet.mem_sUnion.mp hz
    exact ((mem_assignments hD).mp (hs hs')).2.1 hz
  · obtain ⟨s, hs', hz⟩ := ZFSet.mem_sUnion.mp hz
    exact ((mem_assignments hD).mp (hs hs')).2.2.1.1 z hz
  · intro i j k hj hk
    obtain ⟨s, hs, hj⟩ := ZFSet.mem_sUnion.mp hj
    obtain ⟨t, ht, hk⟩ := ZFSet.mem_sUnion.mp hk
    exact h _ hs _ ht i j k hj hk

/-- A chain in the marked order. -/
structure MarkedChain (hD : D ∈ V) (C : ZFSet.{u}) (wide : Bool := false) : Prop where
  countable : C ∈ ctbl V (marked hD wide)
  linear : ∀ x ∈ C, ∀ y ∈ C, (pairOrder hD wide).Le x y ∨ (pairOrder hD wide).Le y x

namespace MarkedChain

variable (H : MarkedChain hD C wide)
include H

/-- Each member of a chain is marked. -/
theorem member (h : ZFSet.pair a s ∈ C) : Marked hD a s wide :=
  mem_marked.mp (((mem_ctbl (marked_mem hD wide)).mp H.countable).2.1 h)

/-- The union condition is marked. -/
theorem limit : Marked hD (ZFSet.sUnion (dom C)) (ZFSet.sUnion (ran C)) wide := by
  obtain ⟨hm, -, hc⟩ := (mem_ctbl (marked_mem hD wide)).mp H.countable
  have hs : dom C ⊆ (prep hD wide).P := fun _ h ↦ (H.member (mem_dom.mp h).choose_spec).family
  have ht : ran C ⊆ assignments V D wide :=
    fun _ h ↦ (H.member (mem_ran.mp h).choose_spec).assignment
  have ha : ZFSet.sUnion (dom C) ∈ (prep hD wide).P := by
    refine sUnion_prep (dom_mem hm) (dom_countable hm hc) hs ?_
    intro a ha b hb
    obtain ⟨s, has⟩ := mem_dom.mp ha
    obtain ⟨t, hbt⟩ := mem_dom.mp hb
    rcases H.linear _ has _ hbt with h | h
    · exact ⟨a, hs ha, (prep hD wide).le_refl _ (hs ha), (prodPoset_le_iff.mp h).1⟩
    · exact ⟨b, hs hb, (prodPoset_le_iff.mp h).1, (prep hD wide).le_refl _ (hs hb)⟩
  have hv : ZFSet.sUnion (ran C) ∈ assignments V D wide := by
    refine sUnion_assignment hD (ran_mem hm) (isCountableIn_ran_of_isCountableIn hm hc) ht ?_
    intro s h₁ t h₂ i j k hj hk
    obtain ⟨a, has⟩ := mem_ran.mp h₁
    obtain ⟨b, hbt⟩ := mem_ran.mp h₂
    rcases H.linear _ has _ hbt with h | h
    · have hts := (((H.member hbt).le_iff (H.member has)).mp h).2
      exact ((mem_assignments hD).mp (ht h₁)).2.2.1.2 i j k hj (hts hk)
    · have hst := (((H.member has).le_iff (H.member hbt)).mp h).2
      exact ((mem_assignments hD).mp (ht h₂)).2.2.1.2 i j k (hst hj) hk
  have hd {s} (hs : s ∈ ran C) : s ⊆ ZFSet.sUnion (ran C) :=
    fun _ h ↦ ZFSet.mem_sUnion.mpr ⟨s, hs, h⟩
  refine ⟨ha, hv, ?_, ?_⟩
  · intro v hv
    obtain ⟨a, ha, hv⟩ := ZFSet.mem_sUnion.mp hv
    obtain ⟨s, has⟩ := mem_dom.mp ha
    exact fun i hi ↦ mem_support.mpr ⟨s, mem_ran.mpr ⟨_, has⟩, (H.member has).covers v hv hi⟩
  · intro v hv'
    obtain ⟨a, ha, hv'⟩ := ZFSet.mem_sUnion.mp hv'
    obtain ⟨s, has⟩ := mem_dom.mp ha
    have h := H.member has
    have he : Agree s (ZFSet.sUnion (ran C)) := fun i j k hj hk ↦
      ((mem_assignments hD).mp hv).2.2.1.2 i j k (hd (mem_ran.mpr ⟨_, has⟩) hj) hk
    exact he.symm.coherent.trans (h.coherent v hv') fun _ h' ↦
      h.covers _ hv' (ZFSet.mem_inter.mp h').2

/-- The union extends every member of the chain. -/
theorem limit_le (hx : x ∈ C) :
    (pairOrder hD wide).Le (ZFSet.pair (ZFSet.sUnion (dom C)) (ZFSet.sUnion (ran C))) x := by
  obtain ⟨a, s, rfl, h⟩ := marked_cases (((mem_ctbl (marked_mem hD wide)).mp H.countable).2.1 hx)
  exact (h.le_iff H.limit).mpr
    ⟨fun _ h ↦ ZFSet.mem_sUnion.mpr ⟨a, mem_dom.mpr ⟨s, hx⟩, h⟩,
      fun _ h ↦ ZFSet.mem_sUnion.mpr ⟨s, mem_ran.mpr ⟨a, hx⟩, h⟩⟩

end MarkedChain

/-- Countable chains in the marked order have lower bounds. -/
theorem marked_closed (hD : D ∈ V) (wide : Bool := false) :
    Closed (pairOrder hD wide) (marked hD wide) := by
  intro C hC hlin
  have H : MarkedChain hD C wide := ⟨hC, hlin⟩
  exact ⟨_, mem_marked.mpr H.limit, fun _ hx ↦ H.limit_le hx⟩

end TopologyByExample.Forcing.CapturePatterns
