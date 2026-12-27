/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Capture.Frame.Patterns.Dovetail
public import TopologyByExample.Forcing.Capture.Frame.Patterns.Marked
public import TopologyByExample.Forcing.Cardinals.AlephOneBounds
public import TopologyByExample.Forcing.Definability.Choice

/-!
# Sealing possible antichain members

First stabilise the labels that can occur while extending one marked
condition. Applying this to every finite edit and then restoring the
distinguished assignment leaves only countably many possible labels.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing.CapturePatterns

open TransitiveModel

open TreePoset (ctbl ctbl_mem mem_ctbl)

variable {V : Set ZFSet.{u}} [TransitiveModel V]
variable {D Y B a b s t v e C x y : ZFSet.{u}} {hD : D ∈ V}

namespace MarkedChain

/-- Finite sets in the domain of the limit already lie in the domain of
one distinguished assignment of the chain. -/
theorem finite_cover (H : MarkedChain hD C) (hn : ∃ x, x ∈ C)
    {F : Set ZFSet.{u}} (hf : F.Finite) (h : ∀ x ∈ F, x ∈ dom (ZFSet.sUnion (ran C))) :
    ∃ a s, ZFSet.pair a s ∈ C ∧ ∀ x ∈ F, x ∈ dom s := by
  induction F, hf using Set.Finite.induction_on with
  | empty =>
    obtain ⟨x, hx⟩ := hn
    obtain ⟨a, s, rfl, -⟩ := marked_cases (((mem_ctbl (marked_mem hD)).mp H.countable).2.1 hx)
    exact ⟨a, s, hx, fun _ h ↦ h.elim⟩
  | @insert i F _ _ ih =>
    obtain ⟨a, s, has, hd⟩ := ih (fun x hx ↦ h x (Set.mem_insert_of_mem _ hx))
    obtain ⟨t, ht, hi⟩ := mem_support.mp (h i (Set.mem_insert _ _))
    obtain ⟨b, hbt⟩ := mem_ran.mp ht
    rcases H.linear _ has _ hbt with hl | hl
    · have hv := (((H.member hbt).le_iff (H.member has)).mp hl).2
      obtain ⟨k, hk⟩ := mem_dom.mp hi
      refine ⟨a, s, has, fun x hx ↦ ?_⟩
      rcases Set.mem_insert_iff.mp hx with rfl | hx
      · exact mem_dom.mpr ⟨k, hv hk⟩
      exact hd _ hx
    · have hv := (((H.member has).le_iff (H.member hbt)).mp hl).2
      refine ⟨b, t, hbt, fun x hx ↦ ?_⟩
      rcases Set.mem_insert_iff.mp hx with rfl | hx
      · exact hi
      obtain ⟨k, hk⟩ := mem_dom.mp (hd _ hx)
      exact mem_dom.mpr ⟨k, hv hk⟩

end MarkedChain

private def Supported (hD : D ∈ V) (x e : ZFSet.{u}) :=
  ∃ a ∈ (prep hD).P, ∃ s ∈ assignments V D, x = ZFSet.pair a s ∧ dom e ⊆ dom s

private theorem supported_iff (h : Marked hD a s) :
    Supported hD (ZFSet.pair a s) e ↔ dom e ⊆ dom s := by
  constructor
  · rintro ⟨a, -, s, -, he, h⟩
    obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp he
    exact h
  · exact fun hd ↦ ⟨a, h.family, s, h.assignment, rfl, hd⟩

private theorem supported_countable (hx : x ∈ marked hD) :
    IsCountableIn V (ZFSet.sep (Supported hD x) (edits V D)) := by
  obtain ⟨a, s, rfl, h⟩ := marked_cases hx
  have he : ZFSet.sep (Supported hD (ZFSet.pair a s)) (edits V D) =
      ZFSet.sep (fun e ↦ dom e ⊆ dom s) (edits V D) := by
    ext e
    rw [ZFSet.mem_sep, ZFSet.mem_sep, supported_iff h]
  rw [he]
  obtain ⟨hm, -, -, hc⟩ := (mem_assignments hD).mp h.assignment
  exact edits_countable hD (dom_mem hm) hc

private theorem supported_continuous (hD : D ∈ V) (C : ZFSet.{u}) (hC : C ∈ ctbl V (marked hD))
    (hn : ∃ x, x ∈ C) (hl : ∀ x ∈ C, ∀ y ∈ C, (pairOrder hD).Le x y ∨ (pairOrder hD).Le y x) :
    ∃ q ∈ marked hD, (∀ x ∈ C, (pairOrder hD).Le q x) ∧
      ∀ e ∈ edits V D, Supported hD q e → ∃ x ∈ C, Supported hD x e := by
  have H : MarkedChain hD C := ⟨hC, hl⟩
  refine ⟨_, mem_marked.mpr H.limit, fun _ hx ↦ H.limit_le hx, fun e he hs ↦ ?_⟩
  obtain ⟨a, s, ha, hd⟩ := H.finite_cover hn (edit_dom_finite hD he)
    (fun _ hi ↦ (supported_iff H.limit).mp hs hi)
  exact ⟨_, ha, (supported_iff (H.member ha)).mpr fun _ hi ↦ hd _ hi⟩

variable {R S : ZFSet.{u} → ZFSet.{u} → Prop}

private def Bounds (hD : D ∈ V) (R : ZFSet.{u} → ZFSet.{u} → Prop)
    (Y x e B : ZFSet.{u}) : Prop :=
  ∃ a ∈ (prep hD).P, ∃ s ∈ assignments V D, x = ZFSet.pair a s ∧
    ∀ b ∈ (prep hD).P, ∀ t ∈ assignments V D, ZFSet.pair b t ∈ marked hD →
      a ⊆ b → overlay s e ⊆ t → ∀ y ∈ Y, R (ZFSet.pair b t) y → y ∈ B

private theorem bounds_def (hD : D ∈ V) (hY : Y ∈ V) (hR : Definable2 V R) :
    Definable3 V (Bounds hD R Y) := by
  have hp := (prep hD).P_mem
  have ht := assignments_mem (wide := false) hD
  have hm := marked_mem hD
  unfold Bounds
  zfdef [overlay_sub_def (V := V), hR]

private theorem bounds_iff (h : Marked hD a s) :
    Bounds hD R Y (ZFSet.pair a s) e B ↔
      ∀ b t, Marked hD b t → a ⊆ b → overlay s e ⊆ t → ∀ y ∈ Y, R (ZFSet.pair b t) y → y ∈ B := by
  constructor
  · rintro ⟨a, -, s, -, he, h⟩ b t h'
    obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp he
    exact h b h'.family t h'.assignment (mem_marked.mpr h')
  · exact fun h' ↦ ⟨_, h.family, _, h.assignment, rfl,
      fun b _ t _ hm ↦ h' b t (mem_marked.mp hm)⟩

private theorem bounds_mono (hx : x ∈ marked hD) (hy : y ∈ marked hD)
    (hl : (pairOrder hD).Le y x) (h : Bounds hD R Y x e B) : Bounds hD R Y y e B := by
  obtain ⟨a, s, rfl, ha⟩ := marked_cases hx
  obtain ⟨b, t, rfl, hb⟩ := marked_cases hy
  obtain ⟨hab, hst⟩ := (ha.le_iff hb).mp hl
  refine (bounds_iff hb).mpr fun c u hc hbc htu ↦ (bounds_iff ha).mp h c u hc
    (fun _ h ↦ hbc (hab h)) (fun _ h ↦ htu (overlay_mono hst _ h))

private theorem bounds_collect (h : Marked hD a s) (hY : Y ∈ V) (hR : Definable2 V R)
    (hall : ∀ e ∈ edits V D, Supported hD (ZFSet.pair a s) e →
      ∃ B ∈ ctbl V Y, Bounds hD R Y (ZFSet.pair a s) e B) :
    ∃ B ∈ ctbl V Y, ∀ e ∈ edits V D, dom e ⊆ dom s → Bounds hD R Y (ZFSet.pair a s) e B := by
  let A := ZFSet.sep (fun e ↦ dom e ⊆ dom s) (edits V D)
  have ham := (mem_prep.mp h.family).1
  obtain ⟨hsm, -, -, hsc⟩ := (mem_assignments hD).mp h.assignment
  have hA : A ∈ V := sep_mem_of_definable (by zfdef) (edits_mem hD)
  have he : Definable2 V (Bounds hD R Y (ZFSet.pair a s)) := by
    zfdef [bounds_def hD hY hR]
  obtain ⟨f, hfm, hf, hf'⟩ := exists_selector_of_definable hA (ctbl_mem hY) he
    (fun e he ↦ hall e (ZFSet.mem_sep.mp he).1 ((supported_iff h).mpr (ZFSet.mem_sep.mp he).2))
  have hb : ZFSet.sUnion (ran f) ∈ ctbl V Y := by
    have hg {U} (hu : U ∈ ran f) := (mem_ctbl hY).mp
      (ZFSet.pair_mem_prod.mp (hf.1 (mem_ran.mp hu).choose_spec)).2
    refine (mem_ctbl hY).mpr ⟨sUnion_mem (ran_mem hfm), ?_,
      isCountableIn_sUnion_of_isCountableIn (ran_mem hfm)
        (isCountableIn_ran hA (edits_countable hD (dom_mem hsm) hsc) hfm hf)
        (fun _ hu ↦ (hg hu).2.2)⟩
    intro z hz
    obtain ⟨U, hu, hz⟩ := ZFSet.mem_sUnion.mp hz
    exact (hg hu).2.1 hz
  refine ⟨_, hb, fun e he hd ↦ (bounds_iff h).mpr ?_⟩
  have hea : e ∈ A := ZFSet.mem_sep.mpr ⟨he, hd⟩
  have hfe : apply f e ∈ ran f := mem_ran.mpr ⟨e, pair_apply_mem (isFunction_of_isFunc hf)
    ((dom_eq_of_isFunc hf).symm ▸ hea)⟩
  exact fun b t h' h₁ h₂ y hy hR' ↦ ZFSet.mem_sUnion.mpr
    ⟨_, hfe, (bounds_iff h).mp (hf' e hea) b t h' h₁ h₂ y hy hR'⟩

/-- A single marked pair stabilises the labels below every finite edit of
its distinguished assignment. -/
theorem seal_marked (h : Marked hD a s) (hY : Y ∈ V) (hR : Definable2 V R)
    (hthin : ∀ B ∈ V, B ⊆ Y → (∀ y ∈ B, ∀ z ∈ B, y ≠ z → S y z) → IsCountableIn V B)
    (hpairs : ∀ x ∈ marked hD, ∀ x' ∈ marked hD,
      ((pairOrder hD).Le x x' ∨ (pairOrder hD).Le x' x) →
      ∀ y ∈ Y, ∀ y' ∈ Y, R x y → R x' y' → y ≠ y' → S y y') :
    ∃ b t, Marked hD b t ∧ a ⊆ b ∧ s ⊆ t ∧ ∃ B ∈ ctbl V Y,
      ∀ e ∈ edits V D, dom e ⊆ dom t →
      ∀ c u, Marked hD c u → b ⊆ c → overlay t e ⊆ u →
        ∀ y ∈ Y, R (ZFSet.pair c u) y → y ∈ B := by
  let L (x e : ZFSet.{u}) := ∃ B ∈ ctbl V Y, Bounds hD R Y x e B
  have hp := (prep hD).P_mem
  have ht := assignments_mem (wide := false) hD
  have hm := ctbl_mem hY
  have hd : Definable2 V L := by unfold L; zfdef [bounds_def hD hY hR]
  have hk : Definable2 V (Supported hD) := by unfold Supported; zfdef
  have hdense : ∀ x ∈ marked hD, ∀ e ∈ edits V D, ∃ y ∈ marked hD,
      (pairOrder hD).Le y x ∧ L y e := by
    intro x hx e he
    obtain ⟨c, u, rfl, hc⟩ := marked_cases hx
    have hec := hc.edit he
    obtain ⟨y, hy, hl, B, hB, h'⟩ :=
      exists_stable (marked_mem hD) (marked_sub hD) hY (mem_marked.mpr hec)
        (marked_closed hD) hR hthin hpairs
    obtain ⟨d, v, rfl, hv⟩ := marked_cases hy
    obtain ⟨hcd, huv⟩ := (hec.le_iff hv).mp hl
    obtain ⟨hr, hr'⟩ := hc.restore hv he huv
    refine ⟨_, mem_marked.mpr hr, (hc.le_iff hr).mpr ⟨hcd, sub_overlay _ _⟩,
      B, hB, (bounds_iff hr).mpr ?_⟩
    intro b t hb hl₁ hl₂
    rw [hr'] at hl₂
    exact h' _ (mem_marked.mpr hb) ((hv.le_iff hb).mpr ⟨hl₁, hl₂⟩)
  obtain ⟨y, hy, hl, hall⟩ := dovetail (marked_mem hD) (marked_sub hD) (edits_mem hD)
    (mem_marked.mpr h) (marked_closed hD) hk hd (fun _ hx ↦ supported_countable hx)
      (fun _ hx _ hy hl _ _ ⟨B, hb, hB⟩ ↦ ⟨B, hb, bounds_mono hx hy hl hB⟩)
      (fun _ _ y hy _ e he _ ↦ hdense y hy e he) (supported_continuous hD)
  obtain ⟨b, t, rfl, hb⟩ := marked_cases hy
  obtain ⟨hab, hst⟩ := (h.le_iff hb).mp hl
  obtain ⟨B, hB, h'⟩ := bounds_collect hb hY hR hall
  exact ⟨b, t, hb, hab, hst, B, hB, fun e he hd ↦ (bounds_iff hb).mp (h' e he hd)⟩

end TopologyByExample.Forcing.CapturePatterns
