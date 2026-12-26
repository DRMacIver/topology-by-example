/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Wip.EightModels.Iteration.Recursion
import TopologyByExample.Forcing.Examples.CardinalInjectionHelpers

/-!
# Recursion with choices from sets which depend on the earlier stages

A definable relation `Step j C v` says that `v` is a suitable stage `j` after the earlier stages
coded by `C`. If a suitable `v` can always be found in a set `B j C`, where the operation `B` is
definable, then there is a set of pairs all sections of which are suitable. The sets `B j C` need
not be contained in one set given in advance.

The construction follows the notes on eight models with a small category cover in pull request 1717
of this repository, written by Codex (OpenAI's AI model) under the direction of David R. MacIver.

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver.
-/

public section

universe u

namespace TopologyByExample.Forcing.EightModels

open TransitiveModel

variable {M : Set ZFSet.{u}} [TransitiveModel M] {κ i j r v z : ZFSet.{u}}
  {B : ZFSet.{u} → ZFSet.{u} → ZFSet.{u}}

private theorem definable_values : Definable2 M fun y r ↦ y = ZFSet.sUnion (ran r) := by
  have h : Definable2 M fun y r ↦ (∀ z ∈ y, ∃ i ∈ M, ∃ x ∈ M, ZFSet.pair i x ∈ r ∧ z ∈ x) ∧
      ∀ i ∈ M, ∀ x ∈ M, ZFSet.pair i x ∈ r → x ⊆ y := by zfdef
  refine h.of_iff fun ρ hρ ↦ ⟨fun ⟨h₁, h₂⟩ ↦ ZFSet.ext fun z ↦ ⟨fun hz ↦ ?_, fun hz ↦ ?_⟩,
    fun h ↦ ?_⟩
  · obtain ⟨i, -, x, -, h, hz⟩ := h₁ z hz
    exact ZFSet.mem_sUnion.mpr ⟨x, mem_ran.mpr ⟨i, h⟩, hz⟩
  · obtain ⟨x, hx, hz⟩ := ZFSet.mem_sUnion.mp hz
    obtain ⟨i, hi⟩ := mem_ran.mp hx
    have h := of_pair_mem (TransitiveModel.trans (hρ 1) hi)
    exact h₂ i h.1 x h.2 hi hz
  · rw [h]
    refine ⟨fun z hz ↦ ?_, fun i _ x _ hi z hz ↦
      ZFSet.mem_sUnion.mpr ⟨x, mem_ran.mpr ⟨i, hi⟩, hz⟩⟩
    obtain ⟨x, hx, hz⟩ := ZFSet.mem_sUnion.mp hz
    obtain ⟨i, hi⟩ := mem_ran.mp hx
    have h := of_pair_mem (TransitiveModel.trans (hρ 1) hi)
    exact ⟨i, h.1, x, h.2, hi, hz⟩

/-- The union of the sets `B j C`, where `C` is given by a function whose values occur in `r`. -/
private noncomputable def gather (M : Set ZFSet.{u}) [TransitiveModel M]
    (B : ZFSet.{u} → ZFSet.{u} → ZFSet.{u}) (j r : ZFSet.{u}) : ZFSet.{u} :=
  ZFSet.sUnion (ZFSet.range fun f : (funsIn M j (ZFSet.sUnion (ran r)) : ZFSet.{u}) ↦
    B j (flat f.val))

private theorem mem_gather : z ∈ gather M B j r ↔
    ∃ f ∈ funsIn M j (ZFSet.sUnion (ran r)), z ∈ B j (flat f) := by
  unfold gather
  rw [ZFSet.mem_sUnion]
  constructor
  · rintro ⟨x, hx, hz⟩
    obtain ⟨⟨f, hf⟩, rfl⟩ := ZFSet.mem_range.mp hx
    exact ⟨f, hf, hz⟩
  · rintro ⟨f, hf, hz⟩
    exact ⟨_, ZFSet.mem_range.mpr ⟨⟨f, hf⟩, rfl⟩, hz⟩

private theorem gather_mem (hB : ∀ j ∈ M, ∀ C ∈ M, B j C ∈ M)
    (hBd : Definable3 M fun j C y ↦ y = B j C) (hj : j ∈ M) (hr : r ∈ M) :
    gather M B j r ∈ M := by
  have hF := funsIn_mem hj (sUnion_mem (ran_mem hr))
  have h : Definable2 M fun f y ↦ ∃ c ∈ M, c = flat f ∧ y = B j c := by
    zfdef [definable_flat, hBd]
  obtain ⟨g, hg, hgf, hgd, hga⟩ := mkFuncIn_mem hF (F := fun f ↦ B j (flat f))
    (fun f hf ↦ hB j hj _ (flat_mem (TransitiveModel.trans hF hf)))
    (h.of_iff fun ρ hρ ↦ ⟨fun ⟨c, _, hc, h⟩ ↦ by subst hc; exact h,
      fun h ↦ ⟨_, flat_mem (hρ 0), rfl, h⟩⟩)
  convert sUnion_mem (ran_mem hg) using 1
  ext z
  rw [mem_gather, ZFSet.mem_sUnion]
  constructor
  · rintro ⟨f, hf, hz⟩
    exact ⟨_, mem_ran.mpr ⟨f, hga f hf ▸ pair_apply_mem hgf (hgd.symm ▸ hf)⟩, hz⟩
  · rintro ⟨x, hx, hz⟩
    obtain ⟨f, hfx⟩ := mem_ran.mp hx
    have hf : f ∈ funsIn M j (ZFSet.sUnion (ran r)) := by
      rw [← hgd]
      exact GuideData.dom_of_mem hfx
    exact ⟨f, hf, by rwa [← hga f hf, apply_eq_of_mem hgf hfx]⟩

private theorem definable_gather (hB : ∀ j ∈ M, ∀ C ∈ M, B j C ∈ M)
    (hBd : Definable3 M fun j C y ↦ y = B j C) :
    Definable3 M fun j r y ↦ y = gather M B j r := by
  have h : Definable3 M fun j r y ↦ ∃ X ∈ M, X = ZFSet.sUnion (ran r) ∧
      (∀ z ∈ y, ∃ f ∈ M, ZFSet.IsFunc j X f ∧ ∃ c ∈ M, c = flat f ∧ ∃ b ∈ M, b = B j c ∧ z ∈ b) ∧
      ∀ f ∈ M, ZFSet.IsFunc j X f → ∀ c ∈ M, c = flat f → ∀ b ∈ M, b = B j c → b ⊆ y := by
    zfdef [definable_flat, hBd, definable_values]
  refine h.of_iff fun ρ hρ ↦ ?_
  have hX := sUnion_mem (ran_mem (hρ 1))
  constructor
  · rintro ⟨X, -, rfl, h₁, h₂⟩
    refine ZFSet.ext fun z ↦ ⟨fun hz ↦ ?_, fun hz ↦ ?_⟩
    · obtain ⟨f, hf, hff, c, -, rfl, b, -, rfl, hz⟩ := h₁ z hz
      exact mem_gather.mpr ⟨f, (mem_funsIn (hρ 0) hX).mpr ⟨hf, hff⟩, hz⟩
    · obtain ⟨f, hf, hz⟩ := mem_gather.mp hz
      obtain ⟨hf, hff⟩ := (mem_funsIn (hρ 0) hX).mp hf
      exact h₂ f hf hff _ (flat_mem hf) rfl _ (hB _ (hρ 0) _ (flat_mem hf)) rfl hz
  · intro h
    refine ⟨_, hX, rfl, fun z hz ↦ ?_, fun f hf hff c _ hc b _ hb z hz ↦ ?_⟩
    · rw [h] at hz
      obtain ⟨f, hf, hz⟩ := mem_gather.mp hz
      obtain ⟨hf, hff⟩ := (mem_funsIn (hρ 0) hX).mp hf
      exact ⟨f, hf, hff, _, flat_mem hf, rfl, _, hB _ (hρ 0) _ (flat_mem hf), rfl, hz⟩
    · subst hc hb
      rw [h]
      exact mem_gather.mpr ⟨f, (mem_funsIn (hρ 0) hX).mpr ⟨hf, hff⟩, hz⟩

/-- **Recursion with choices.** If a suitable stage can always be found in a set which depends
definably on the earlier stages, then there is a set all sections of which are suitable. -/
theorem exists_recursive_choice (hκ : κ ∈ M) (hκo : ZFSet.IsOrdinal κ)
    (hB : ∀ j ∈ M, ∀ C ∈ M, B j C ∈ M) (hBd : Definable3 M fun j C y ↦ y = B j C)
    {Step : ZFSet.{u} → ZFSet.{u} → ZFSet.{u} → Prop} (hS : Definable3 M Step)
    (hex : ∀ j ∈ κ, ∀ C ∈ M, ∃ v ∈ B j C, Step j C v) :
    ∃ C ∈ M, (∀ z ∈ C, ∃ j ∈ κ, ∃ v, z = ZFSet.pair j v) ∧ ∀ j ∈ κ, ∃ v ∈ M,
      Step j (restrict C j) v ∧ ∀ x, ZFSet.pair j x ∈ C ↔ x ∈ v := by
  rcases ZFSet.eq_empty_or_nonempty κ with rfl | ⟨a, ha⟩
  · exact ⟨∅, empty_mem M, fun z hz ↦ (ZFSet.notMem_empty _ hz).elim,
      fun z hz ↦ (ZFSet.notMem_empty _ hz).elim⟩
  have hG := fun j (hj : j ∈ M) r (hr : r ∈ M) ↦ gather_mem hB hBd hj hr
  have hGd := definable_gather hB hBd
  let W := wfRec (gather M B)
  have hW {j : ZFSet.{u}} (hj : j ∈ M) : W j ∈ M := wfRec_mem hG hGd hj
  have hval {a z : ZFSet.{u}} : z ∈ ZFSet.sUnion (ran (wfRecGraph (gather M B) a)) ↔
      ∃ j ∈ a, z ∈ W j := by
    rw [ZFSet.mem_sUnion]
    constructor
    · rintro ⟨x, hx, hz⟩
      obtain ⟨i, hi⟩ := mem_ran.mp hx
      obtain ⟨y, hy, he⟩ := mem_wfRecGraph.mp hi
      obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp he
      exact ⟨i, hy, hz⟩
    · rintro ⟨j, hj, hz⟩
      exact ⟨_, mem_ran.mpr ⟨j, mem_wfRecGraph.mpr ⟨j, hj, rfl⟩⟩, hz⟩
  let A := ZFSet.sUnion (ran (wfRecGraph (gather M B) κ))
  have hA : A ∈ M := sUnion_mem (ran_mem (graph_mem hG hGd hκ))
  have hWB {j f z : ZFSet.{u}} (hj : j ∈ M) (hf : f ∈ M) (hff : IsFunction f) (hfd : dom f = j)
      (hfa : ∀ i ∈ j, apply f i ∈ W i) (hz : z ∈ B j (flat f)) : z ∈ W j := by
    have h : W j = gather M B j (wfRecGraph (gather M B) j) := wfRec_eq _ _
    rw [h, mem_gather]
    refine ⟨f, (mem_funsIn hj (sUnion_mem (ran_mem (graph_mem hG hGd hj)))).mpr ⟨hf, ?_, ?_⟩, hz⟩
    · intro z hz
      obtain ⟨i, x, rfl⟩ := hff.1 z hz
      have hi : i ∈ j := by
        rw [← hfd]
        exact GuideData.dom_of_mem hz
      exact ZFSet.pair_mem_prod.mpr ⟨hi, hval.mpr ⟨i, hi, apply_eq_of_mem hff hz ▸ hfa i hi⟩⟩
    · intro i hi
      exact ⟨apply f i, pair_apply_mem hff (hfd.symm ▸ hi),
        fun y hy ↦ (apply_eq_of_mem hff hy).symm⟩
  let Step' (j r y : ZFSet.{u}) : Prop := ∃ c ∈ M, c = flat r ∧ ∃ b ∈ M, b = B j c ∧ y ∈ b ∧
    Step j c y
  have hS' : Definable3 M Step' := by
    unfold Step'
    zfdef [definable_flat, hBd, hS]
  have hS'i {j r y : ZFSet.{u}} (hj : j ∈ M) (hr : r ∈ M) : Step' j r y ↔
      y ∈ B j (flat r) ∧ Step j (flat r) y := by
    constructor
    · rintro ⟨c, -, rfl, b, -, rfl, h⟩
      exact h
    · exact fun h ↦ ⟨_, flat_mem hr, rfl, _, hB j hj _ (flat_mem hr), rfl, h⟩
  have key {j r : ZFSet.{u}} (hj : j ∈ insert κ κ) (hr : r ∈ M) (hrf : IsFunction r)
      (hrd : dom r = j) (hrs : ∀ i ∈ j, Step' i (restrict r i) (apply r i)) :
      ∀ i ∈ j, apply r i ∈ W i := by
    have hjκ : j ⊆ κ := (ZFSet.mem_insert_iff.mp hj).elim (fun h ↦ h ▸ fun _ h ↦ h)
      (hκo.isTransitive _ ·)
    have hjo : ZFSet.IsOrdinal j := (ZFSet.mem_insert_iff.mp hj).elim (· ▸ hκo) (hκo.mem ·)
    intro i
    induction i using ZFSet.inductionOn with
    | h i ih =>
      intro hi
      have hiM := TransitiveModel.trans hκ (hjκ hi)
      have hij : i ⊆ j := hjo.isTransitive _ hi
      have hd : dom (restrict r i) = i := by
        ext x
        rw [mem_dom]
        simp only [pair_mem_restrict]
        refine ⟨fun ⟨y, h⟩ ↦ h.2, fun hx ↦ ?_⟩
        obtain ⟨y, hy⟩ := mem_dom.mp (hrd.symm ▸ hij hx : x ∈ dom r)
        exact ⟨y, hy, hx⟩
      refine hWB hiM (restrict_mem hr hiM) (isFunction_restrict hrf) hd (fun l hl ↦ ?_)
        ((hS'i hiM (restrict_mem hr hiM)).mp (hrs i hi)).1
      rw [apply_restrict hrf (hrd.symm ▸ hij hl) hl]
      exact ih l hl (hij hl)
  have hBA {j r y : ZFSet.{u}} (hj : j ∈ κ) (hr : r ∈ M) (hrf : IsFunction r) (hrd : dom r = j)
      (hrs : ∀ i ∈ j, Step' i (restrict r i) (apply r i)) (hy : y ∈ B j (flat r)) : y ∈ A :=
    hval.mpr ⟨j, hj, hWB (TransitiveModel.trans hκ hj) hr hrf hrd
      (key (ZFSet.mem_insert_of_mem _ hj) hr hrf hrd hrs) hy⟩
  -- the set `A` is not empty
  obtain ⟨a₀, ha₀⟩ : ∃ a₀, a₀ ∈ A := by
    have h0 : (∅ : ZFSet.{u}) ∈ κ := by
      rcases ZFSet.IsOrdinal.mem_trichotomous ZFSet.isOrdinal_empty hκo with h | h | h
      · exact h
      · exact (ZFSet.notMem_empty a (h ▸ ha)).elim
      · exact (ZFSet.notMem_empty _ h).elim
    obtain ⟨v, hv, -⟩ := hex ∅ h0 (flat ∅) (flat_mem (empty_mem M))
    have hd : dom (∅ : ZFSet.{u}) = ∅ := (ZFSet.eq_empty _).mpr fun x hx ↦ by
      obtain ⟨y, hy⟩ := mem_dom.mp hx
      exact ZFSet.notMem_empty _ hy
    exact ⟨v, hBA h0 (empty_mem M) ⟨fun z hz ↦ (ZFSet.notMem_empty _ hz).elim,
      fun _ _ _ hz ↦ (ZFSet.notMem_empty _ hz).elim⟩ hd
        (fun i hi ↦ (ZFSet.notMem_empty _ hi).elim) hv⟩
  obtain ⟨F, hF, hFs⟩ := exists_ord_seq_of_step hκ hκo hA ha₀ hS' fun j hj r hr hrf hrs ↦ by
    obtain ⟨v, hv, h⟩ := hex j hj (flat r) (flat_mem hr)
    exact ⟨v, hBA hj hr (isFunction_of_isFunc hrf) (dom_eq_of_isFunc hrf) hrs hv,
      (hS'i (TransitiveModel.trans hκ hj) hr).mpr ⟨hv, h⟩⟩
  obtain ⟨hF, hFf⟩ := (mem_funsIn hκ hA).mp hF
  have hFn := isFunction_of_isFunc hFf
  have hFd := dom_eq_of_isFunc hFf
  refine ⟨flat F, flat_mem hF, fun z hz ↦ ?_, fun j hj ↦ ?_⟩
  · obtain ⟨i, v, rfl⟩ := exists_of_mem_flat hz
    obtain ⟨x, hx, -⟩ := pair_mem_flat.mp hz
    exact ⟨i, (ZFSet.pair_mem_prod.mp (hFf.1 hx)).1, v, rfl⟩
  · have hjM := TransitiveModel.trans hκ hj
    have he : restrict (flat F) j = flat (restrict F j) := by
      refine ext_pairs (fun z hz ↦ exists_of_mem_flat (restrict_subset hz))
        (fun _ ↦ exists_of_mem_flat) fun i v ↦ ?_
      rw [pair_mem_restrict, pair_mem_flat, pair_mem_flat]
      constructor
      · rintro ⟨⟨x, hx, hv⟩, hi⟩
        exact ⟨x, pair_mem_restrict.mpr ⟨hx, hi⟩, hv⟩
      · rintro ⟨x, hx, hv⟩
        obtain ⟨hx, hi⟩ := pair_mem_restrict.mp hx
        exact ⟨⟨x, hx, hv⟩, hi⟩
    refine ⟨apply F j, apply_mem hF hjM, he ▸ ((hS'i hjM (restrict_mem hF hjM)).mp (hFs j hj)).2,
      fun x ↦ ?_⟩
    rw [pair_mem_flat]
    constructor
    · rintro ⟨y, hy, hx⟩
      rwa [apply_eq_of_mem hFn hy]
    · exact fun hx ↦ ⟨_, pair_apply_mem hFn (hFd.symm ▸ hj), hx⟩

end TopologyByExample.Forcing.EightModels

end
