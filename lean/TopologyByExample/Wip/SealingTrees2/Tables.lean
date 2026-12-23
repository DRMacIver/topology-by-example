/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Wip.SealingTrees2.Families

/-!
# Tables for coherent families in a generic extension

Let `P` be a forcing poset. A table `E` is a set of pairs of a condition and a box. In a generic
extension it names the family of all boxes which are paired with a member of the generic filter. We
express in the ground model that a condition forces this family to be coherent. The boxes which some
extension of such a condition puts into the family form a coherent family of the ground model.

* `Yes`: the condition forces that the box is in the family;
* `Coh`: the condition forces that the family is coherent;
* `Coh.coherent`: the coherent family of possible boxes;
* `exists_coh`: if the named family is coherent, then some member of the generic filter forces it.

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing.SealingTree

open TransitiveModel CccPrecaliber PPointLimit

variable {V : Set ZFSet.{u}} [TransitiveModel V] {P : ForcingPoset V}
variable {B E F G H R R' S S' d f p q r x β δ η : ZFSet.{u}}

/-- The condition `q` forces that the family named by `E` contains `x`. -/
def Yes (P : ForcingPoset V) (E q x : ZFSet.{u}) : Prop :=
  ∀ r ∈ P.P, P.Le r q → ∃ s ∈ P.P, P.Le s r ∧ ∃ d ∈ P.P, P.Le s d ∧ ZFSet.pair d x ∈ E

/-- The condition `q` forces that the family named by `E` does not contain `x`. -/
def No (P : ForcingPoset V) (E q x : ZFSet.{u}) : Prop :=
  ∀ r ∈ P.P, P.Le r q → ∀ d ∈ P.P, P.Le r d → ZFSet.pair d x ∉ E

theorem Yes.below (h : Yes P E q x) (hr : P.Le r q) : Yes P E r x :=
  fun s hs hsr ↦ h s hs (hsr.trans hr)

theorem yes_of_mem (hd : d ∈ P.P) (hq : P.Le q d) (h : ZFSet.pair d x ∈ E) : Yes P E q x :=
  fun r hr hrq ↦ ⟨r, hr, .refl hr, d, hd, hrq.trans hq, h⟩

/-- If a condition does not force that `x` is in the family, then some extension forces that it is
not. -/
theorem exists_no (h : ¬ Yes P E q x) : ∃ r, P.Le r q ∧ No P E r x := by
  unfold Yes at h
  push Not at h
  obtain ⟨r, -, hrq, hr⟩ := h
  exact ⟨r, hrq, hr⟩

/-- If no extension forces that `x` is in the family, then the condition forces that it is not. -/
theorem no_of_forall (h : ∀ r, P.Le r q → ¬ Yes P E r x) : No P E q x :=
  fun r _ hrq _ hd hrd hx ↦ h r hrq (yes_of_mem hd hrd hx)

/-- The condition `p` forces that the family named by `E` is coherent. -/
structure Coh (P : ForcingPoset V) (H E p : ZFSet.{u}) : Prop where
  /-- The two parts of a box are disjoint. -/
  disj : ∀ {r S R}, P.Le r p → ZFSet.pair S R ∈ boxes V → Yes P E r (ZFSet.pair S R) →
    ∀ x ∈ S, x ∉ R
  /-- The family contains larger boxes. -/
  mono : ∀ {r S R S' R'}, P.Le r p → ZFSet.pair S R ∈ boxes V → Yes P E r (ZFSet.pair S R) →
    S' ⊆ S → R' ⊆ R → Yes P E r (ZFSet.pair S' R')
  /-- The family contains one of the two halves of each of its boxes. -/
  split : ∀ {r S R}, P.Le r p → ZFSet.pair S R ∈ boxes V → Yes P E r (ZFSet.pair S R) →
    ∀ x ∈ aleph1In V, ∃ s, P.Le s r ∧
      (Yes P E s (ZFSet.pair (insert x S) R) ∨ Yes P E s (ZFSet.pair S (insert x R)))
  /-- The boxes are compatible with the hitting relation. -/
  hit : ∀ {r S R δ η F}, P.Le r p → ZFSet.pair S R ∈ boxes V → Yes P E r (ZFSet.pair S R) →
    ZFSet.pair δ (ZFSet.pair η F) ∈ H → η ∈ S → F ⊆ R → δ ∉ R
  /-- The family accumulates at the empty set. -/
  near : ∀ {r}, P.Le r p → ∀ G ∈ fins V (aleph1In V), ∃ s, P.Le s r ∧ ∃ β ∈ aleph1In V,
    Yes P E s (ZFSet.pair {β} G)

theorem Coh.below (h : Coh P H E p) (hq : P.Le q p) : Coh P H E q :=
  ⟨fun hr ↦ h.disj (hr.trans hq), fun hr ↦ h.mono (hr.trans hq), fun hr ↦ h.split (hr.trans hq),
    fun hr ↦ h.hit (hr.trans hq), fun hr ↦ h.near (hr.trans hq)⟩

/-- The boxes which some extension of `p` puts into the family. -/
def possible (P : ForcingPoset V) (E p : ZFSet.{u}) : ZFSet.{u} :=
  ZFSet.sep (fun x ↦ ∃ r ∈ P.P, P.Le r p ∧ Yes P E r x) (boxes V)

theorem mem_possible : x ∈ possible P E p ↔ x ∈ boxes V ∧ ∃ r, P.Le r p ∧ Yes P E r x := by
  rw [possible, ZFSet.mem_sep]
  exact and_congr_right fun _ ↦ ⟨fun ⟨r, _, h⟩ ↦ ⟨r, h⟩, fun ⟨r, h⟩ ↦ ⟨r, h.1.mem_left, h⟩⟩

theorem pair_mem_boxes : ZFSet.pair S R ∈ boxes V ↔ S ∈ fins V (aleph1In V) ∧
    R ∈ fins V (aleph1In V) := ZFSet.pair_mem_prod

/-- **Possible boxes.** If `p` forces that the family is coherent, then the boxes which some
extension of `p` puts into the family form a coherent family of the ground model. -/
theorem Coh.coherent (h : Coh P H E p) (hp : p ∈ P.P) : Coherent V H (possible P E p) where
  sub := ZFSet.sep_subset
  disj hx := by
    obtain ⟨hb, r, hr, hy⟩ := mem_possible.mp hx
    exact h.disj hr hb hy
  mono hx h1 h2 := by
    obtain ⟨hb, r, hr, hy⟩ := mem_possible.mp hx
    obtain ⟨hS, hR⟩ := pair_mem_boxes.mp hb
    exact mem_possible.mpr ⟨pair_mem_boxes.mpr ⟨fins_of_subset hS h1, fins_of_subset hR h2⟩,
      r, hr, h.mono hr hb hy h1 h2⟩
  split hx x hxΩ := by
    obtain ⟨hb, r, hr, hy⟩ := mem_possible.mp hx
    obtain ⟨hS, hR⟩ := pair_mem_boxes.mp hb
    obtain ⟨s, hs, hsy⟩ := h.split hr hb hy x hxΩ
    exact hsy.imp
      (fun h' ↦ mem_possible.mpr ⟨pair_mem_boxes.mpr ⟨insert_fins hS hxΩ, hR⟩, s, hs.trans hr, h'⟩)
      fun h' ↦ mem_possible.mpr ⟨pair_mem_boxes.mpr ⟨hS, insert_fins hR hxΩ⟩, s, hs.trans hr, h'⟩
  hit hx := by
    obtain ⟨hb, r, hr, hy⟩ := mem_possible.mp hx
    exact h.hit hr hb hy
  near G hG := by
    obtain ⟨s, hs, β, hβ, hy⟩ := h.near (.refl hp) G hG
    exact ⟨β, hβ, mem_possible.mpr ⟨pair_mem_boxes.mpr ⟨sing_mem hβ, hG⟩, s, hs, hy⟩⟩

/-! ### Definability -/

private theorem definable_le : Definable2 V P.Le := by
  have h := P.le_mem
  exact (show Definable2 V fun p q ↦ ZFSet.pair p q ∈ P.le by zfdef)

theorem definable_yes : Definable3 V (Yes P) := by
  have hP := P.P_mem
  have hl := definable_le (P := P)
  unfold Yes
  tvdef [hl]

theorem definable_no : Definable3 V (No P) := by
  have hP := P.P_mem
  have hl := definable_le (P := P)
  unfold No
  tvdef [hl]

/-- The condition `p` forces that the family fails to be coherent, in one of five ways. -/
private def Fails (P : ForcingPoset V) (H E p : ZFSet.{u}) : Prop :=
  (∃ S ∈ fins V (aleph1In V), ∃ R ∈ fins V (aleph1In V), Yes P E p (ZFSet.pair S R) ∧
    ((∃ x ∈ S, x ∈ R) ∨ (∃ S' ∈ fins V (aleph1In V), ∃ R' ∈ fins V (aleph1In V), S' ⊆ S ∧ R' ⊆ R ∧
      No P E p (ZFSet.pair S' R')) ∨ (∃ x ∈ aleph1In V, No P E p (ZFSet.pair (insert x S) R) ∧
        No P E p (ZFSet.pair S (insert x R))) ∨ ∃ δ ∈ V, ∃ η ∈ V, ∃ F ∈ V,
          ZFSet.pair δ (ZFSet.pair η F) ∈ H ∧ η ∈ S ∧ F ⊆ R ∧ δ ∈ R)) ∨
  ∃ G ∈ fins V (aleph1In V), ∀ β ∈ aleph1In V, ∀ T ∈ fins V (aleph1In V),
    (∀ x ∈ aleph1In V, x ∈ T ↔ x = β) → No P E p (ZFSet.pair T G)

private theorem definable_fails (hH : H ∈ V) (hE : E ∈ V) : Definable1 V (Fails P H E) := by
  have hF := fin_mem (aleph1In_mem (M := V))
  have hy := definable_yes (P := P)
  have hn := definable_no (P := P)
  unfold Fails
  tvdef [hy, hn]

private theorem coh_of_not_fails (hH : HitRel V H) (hp : ∀ r, P.Le r p → ¬ Fails P H E r) :
    Coh P H E p := by
  have hHV := hH.mem
  constructor
  · intro r S R hr hb hy x hx hxR
    obtain ⟨hS, hR⟩ := pair_mem_boxes.mp hb
    exact hp r hr (.inl ⟨S, hS, R, hR, hy, .inl ⟨x, hx, hxR⟩⟩)
  · intro r S R S' R' hr hb hy h1 h2
    obtain ⟨hS, hR⟩ := pair_mem_boxes.mp hb
    by_contra hno
    obtain ⟨s, hs, hsn⟩ := exists_no hno
    exact hp s (hs.trans hr) (.inl ⟨S, hS, R, hR, hy.below hs, .inr (.inl
      ⟨S', fins_of_subset hS h1, R', fins_of_subset hR h2, h1, h2, hsn⟩)⟩)
  · intro r S R hr hb hy x hx
    obtain ⟨hS, hR⟩ := pair_mem_boxes.mp hb
    by_contra! hno
    exact hp r hr (.inl ⟨S, hS, R, hR, hy, .inr (.inr (.inl ⟨x, hx,
      no_of_forall fun s hs ↦ (hno s hs).1, no_of_forall fun s hs ↦ (hno s hs).2⟩))⟩)
  · intro r S R δ η F hr hb hy hF hη hFR hδ
    obtain ⟨hS, hR⟩ := pair_mem_boxes.mp hb
    obtain ⟨h1, h2⟩ := parts_mem hHV hF
    obtain ⟨h2, h3⟩ := parts_mem (singleton_mem h2) (ZFSet.mem_singleton.mpr rfl)
    exact hp r hr (.inl ⟨S, hS, R, hR, hy, .inr (.inr (.inr ⟨δ, h1, η, h2, F, h3, hF, hη, hFR,
      hδ⟩))⟩)
  · intro r hr G hG
    by_contra! hno
    refine hp r hr (.inr ⟨G, hG, fun β hβ T hT hTβ ↦ ?_⟩)
    have : T = {β} := by
      ext x
      rw [ZFSet.mem_singleton]
      exact ⟨fun hx ↦ (hTβ x (((mem_fin aleph1In_mem).mp hT).1 hx)).mp hx,
        by rintro rfl; exact (hTβ _ hβ).mpr rfl⟩
    exact this ▸ no_of_forall fun s hs ↦ hno s hs β hβ

theorem definable_coh (hH : HitRel V H) (hE : E ∈ V) : Definable1 V (Coh P H E) := by
  have hf := definable_fails (P := P) hH.mem hE
  have hP := P.P_mem
  have hl := definable_le (P := P)
  have h : Definable1 V fun p ↦ ∀ r ∈ P.P, P.Le r p → ¬ Fails P H E r := by tvdef [hf, hl]
  refine h.of_iff fun ρ _ ↦ ⟨fun h ↦ coh_of_not_fails hH fun r hr ↦ h r hr.mem_left hr,
    fun h r hrP hr hfr ↦ ?_⟩
  have hc := h.below hr
  have hr1 := ForcingPoset.Le.refl (poset := P) hrP
  have hnot {s x : ZFSet.{u}} (hs : P.Le s r) (hy : Yes P E s x) (hn : No P E r x) : False := by
    obtain ⟨t, ht, hts, d, hd, htd, hx⟩ := hy s hs.mem_left (.refl hs.mem_left)
    exact hn t ht (hts.trans hs) d hd htd hx
  rcases hfr with ⟨S, hS, R, hR, hy, h1⟩ | ⟨G, hG, h1⟩
  · have hb := pair_mem_boxes.mpr ⟨hS, hR⟩
    rcases h1 with ⟨x, hx, hxR⟩ | ⟨S', -, R', -, h1, h2, h3⟩ | ⟨x, hx, h1, h2⟩ |
      ⟨δ, -, η, -, F, -, h1, h2, h3, h4⟩
    · exact hc.disj hr1 hb hy x hx hxR
    · exact hnot hr1 (hc.mono hr1 hb hy h1 h2) h3
    · obtain ⟨s, hs, h3 | h3⟩ := hc.split hr1 hb hy x hx
      exacts [hnot hs h3 h1, hnot hs h3 h2]
    · exact hc.hit hr1 hb hy h1 h2 h3 h4
  · obtain ⟨s, hs, β, hβ, hy⟩ := hc.near hr1 G hG
    exact hnot hs hy (h1 β hβ _ (sing_mem hβ) fun x _ ↦ ZFSet.mem_singleton)

/-! ### Generic filters -/

variable {Γ : Set ZFSet.{u}}

theorem Yes.exists_mem (h : Yes P E q x) (hG : IsGeneric P Γ) (hq : q ∈ Γ) (hE : E ∈ V)
    (hx : x ∈ V) : ∃ d ∈ Γ, ZFSet.pair d x ∈ E := by
  have hP := P.P_mem
  have hl := definable_le (P := P)
  obtain ⟨s, hs, ⟨d, hd, hsd, hdx⟩, -⟩ := hG.meets_definable_denseBelow hq
    (Q := fun s ↦ ∃ d ∈ P.P, P.Le s d ∧ ZFSet.pair d x ∈ E) (by tvdef [hl]) h
  exact ⟨d, hG.upward hs hd hsd, hdx⟩

theorem No.notMem (h : No P E q x) (hG : IsGeneric P Γ) (hq : q ∈ Γ) (hd : d ∈ Γ) :
    ZFSet.pair d x ∉ E := by
  obtain ⟨r, hr, hrq, hrd⟩ := hG.directed hq hd
  exact h r (hG.subset hr) hrq d (hG.subset hd) hrd

/-- **Coherence is forced.** If the family named by a table in a generic extension is coherent,
then some condition in the generic filter forces this. -/
theorem exists_coh (hH : HitRel V H) (hE : E ∈ V) (hG : IsGeneric P Γ)
    (hf : ∀ x ∈ boxes V, x ∈ f ↔ ∃ d ∈ Γ, ZFSet.pair d x ∈ E) (hc : Coherent V H f) :
    ∃ p ∈ Γ, Coh P H E p := by
  have h1 := definable_coh (P := P) hH hE
  have h2 := definable_fails (P := P) hH.mem hE
  have hb := boxes_mem (V := V)
  obtain ⟨p, hp, h | h, -⟩ := hG.meets_definable_denseBelow hG.one_mem
    (Q := fun p ↦ Coh P H E p ∨ Fails P H E p) (h1.or h2) fun q hq _ ↦ by
      by_cases h : ∃ r, P.Le r q ∧ Fails P H E r
      · obtain ⟨r, hr, h⟩ := h
        exact ⟨r, hr.mem_left, hr, .inr h⟩
      · push Not at h
        exact ⟨q, hq, .refl hq, .inl (coh_of_not_fails hH h)⟩
  · exact ⟨p, hp, h⟩
  exfalso
  have hyes {S R : ZFSet.{u}} (hx : ZFSet.pair S R ∈ boxes V)
      (h : Yes P E p (ZFSet.pair S R)) : ZFSet.pair S R ∈ f :=
    (hf _ hx).mpr (h.exists_mem hG hp hE (TransitiveModel.trans hb hx))
  have hno {S R : ZFSet.{u}} (h : No P E p (ZFSet.pair S R)) : ZFSet.pair S R ∉ f := fun hx ↦ by
    obtain ⟨d, hd, h'⟩ := (hf _ (hc.sub hx)).mp hx
    exact h.notMem hG hp hd h'
  rcases h with ⟨S, hS, R, hR, hy, h1⟩ | ⟨G, hG', h1⟩
  · have hSR := hyes (pair_mem_boxes.mpr ⟨hS, hR⟩) hy
    rcases h1 with ⟨x, hx, hxR⟩ | ⟨S', -, R', -, h1, h2, h3⟩ | ⟨x, hx, h1, h2⟩ |
      ⟨δ, -, η, -, F, -, h1, h2, h3, h4⟩
    · exact hc.disj hSR x hx hxR
    · exact hno h3 (hc.mono hSR h1 h2)
    · exact (hc.split hSR x hx).elim (hno h1) (hno h2)
    · exact hc.hit hSR h1 h2 h3 h4
  · obtain ⟨β, hβ, h⟩ := hc.near G hG'
    exact hno (h1 β hβ _ (sing_mem hβ) fun x _ ↦ ZFSet.mem_singleton) h

end TopologyByExample.Forcing.SealingTree
