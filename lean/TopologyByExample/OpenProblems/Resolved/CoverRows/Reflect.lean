/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.OpenProblems.Resolved.CoverRows.Poset
import TopologyByExample.Forcing.PartitionForcing.Definability

/-!
# Reflecting the initial columns

The code at a cut records just the old labels below that cut and the set of
row prefixes there. GCH bounds the number of codes at each cut by the first
uncountable cardinal.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing.CoverRows

open ZFSet TransitiveModel

variable {M : Set ZFSet.{u}} [TransitiveModel M]

variable {d p x r A F : ZFSet.{u}}

/-- The restriction of a row to columns below d. -/
def initial (p d x : ZFSet.{u}) := row p x ∩ bits d

/-- The set of realized initial segments. -/
def traces (M : Set ZFSet.{u}) [TransitiveModel M] (p d : ZFSet.{u}) :=
  ZFSet.sep (fun r ↦ ∃ x ∈ labels p, r = initial p d x) (powersetIn M (bits d))

theorem initial_mem (hp : p ∈ M) (hd : d ∈ M) (hx : x ∈ M) : initial p d x ∈ M :=
  inter_mem (row_mem hp hx) (bits_mem hd)

theorem traces_mem (hp : p ∈ M) (hd : d ∈ M) : traces M p d ∈ M :=
  sep_mem_of_definable (by unfold initial row line mat labels left right bits; zfdef)
    (powersetIn_mem (bits_mem hd))

theorem mem_traces (hp : p ∈ M) (hd : d ∈ M) :
    r ∈ traces M p d ↔ ∃ x ∈ labels p, r = initial p d x := by
  refine ⟨fun h ↦ (mem_sep.mp h).2, ?_⟩
  rintro ⟨x, hx, rfl⟩
  exact mem_sep.mpr ⟨(mem_powersetIn (bits_mem hd)).mpr
    ⟨initial_mem hp hd (trans (labels_mem hp) hx), fun _ h ↦ (mem_inter.mp h).2⟩, x, hx, rfl⟩

theorem traces_small (hp : p ∈ pool M) (hd : d ∈ M) : IsCountableIn M (traces M p d) := by
  have hm := obj hp
  have ha := labels_mem hm
  have ht := traces_mem hm hd
  obtain ⟨f, hf, hff, he⟩ := exists_selector_of_definable ha ht
    (P := fun x t ↦ t = initial p d x)
    (by unfold initial row line mat left right bits; zfdef)
    fun x hx ↦ ⟨_, (mem_traces hm hd).mpr ⟨x, hx, rfl⟩, rfl⟩
  refine isCountableIn_of_hasSurjectionIn ht ha ⟨f, hf, hff, fun r hr ↦ ?_⟩ (small hp)
  obtain ⟨x, hx, rfl⟩ := (mem_traces hm hd).mp hr
  exact ⟨x, hx, (pair_mem_iff_eq_apply hff hx).mpr (he _ hx).symm⟩

/-- Countable subsets in the model. -/
def pieces (M : Set ZFSet.{u}) [TransitiveModel M] (A : ZFSet.{u}) :=
  ZFSet.sep (IsCountableIn M) (powersetIn M A)

theorem pieces_mem (ha : A ∈ M) : pieces M A ∈ M :=
  sep_mem_of_definable (by unfold IsCountableIn; zfdef [definable_hasInjectionIn (V := M)])
    (powersetIn_mem ha)

theorem mem_pieces (ha : A ∈ M) :
    r ∈ pieces M A ↔ r ∈ M ∧ r ⊆ A ∧ IsCountableIn M r := by
  rw [pieces, mem_sep, mem_powersetIn ha, and_assoc]

theorem pieces_bound (hg : GCHIn M) (ha : A ∈ M) (hs : HasInjectionIn M A (prm M).W) :
    HasInjectionIn M (pieces M A) (prm M).W := by
  let c := prm M
  exact hasInjectionIn_subsets_of_gch_regular hg c.wm c.wr c.ow c.ow (pieces_mem ha) ha hs
    (fun _ h ↦ ((mem_pieces ha).mp h).2.1) fun _ h ↦ ((mem_pieces ha).mp h).2.2

/-- The code of a condition at d. -/
def code (M : Set ZFSet.{u}) [TransitiveModel M] (d p : ZFSet.{u}) :=
  pair (labels p ∩ d) (traces M p d)

/-- A small family containing all the codes at d. -/
def codes (M : Set ZFSet.{u}) [TransitiveModel M] (d : ZFSet.{u}) :=
  prod (pieces M d) (pieces M (pieces M (bits d)))

theorem codes_mem (hd : d ∈ M) : codes M d ∈ M :=
  prod_mem (pieces_mem hd) (pieces_mem (pieces_mem (bits_mem hd)))

theorem mem_codes (hp : p ∈ pool M) (hd : d ∈ M) : code M d p ∈ codes M d := by
  have ha := labels_mem (obj hp)
  have hm := inter_mem ha hd
  refine pair_mem_prod.mpr ⟨(mem_pieces hd).mpr ⟨hm, fun _ h ↦ (mem_inter.mp h).2,
    isCountableIn_of_subset hm ha (fun _ h ↦ (mem_inter.mp h).1) (small hp)⟩,
    (mem_pieces (pieces_mem (bits_mem hd))).mpr
      ⟨traces_mem (obj hp) hd, ?_, traces_small hp hd⟩⟩
  intro r hr
  obtain ⟨x, hx, rfl⟩ := (mem_traces (obj hp) hd).mp hr
  have hi := initial_mem (obj hp) hd (trans ha hx)
  exact (mem_pieces (bits_mem hd)).mpr ⟨hi, fun _ h ↦ (mem_inter.mp h).2,
    isCountableIn_of_subset hi (bits_mem ha) (fun _ h ↦ row_sub hp x (mem_inter.mp h).1)
      (bits_count ha (small hp))⟩

theorem codes_bound (hg : GCHIn M) (hd : d ∈ K M) :
    HasInjectionIn M (codes M d) (prm M).W := by
  let c := prm M
  have hm := trans (km M) hd
  have hs := hasInjectionIn_of_mem_cardSuccIn c.wm hd
  exact hasInjectionIn_prod_of_bounds c.wm c.wr.1 c.wr.2.1 (pieces_mem hm)
    (pieces_mem (pieces_mem (bits_mem hm))) (pieces_bound hg hm hs)
    (pieces_bound hg (pieces_mem (bits_mem hm))
      (pieces_bound hg (bits_mem hm) (hasInjectionIn_prod_of_bounds c.wm c.wr.1 c.wr.2.1
        hm omega_mem hs (hasInjectionIn_of_subset omega_mem (c.wr.1.1.subset_of_mem c.ow)))))

/-- The code is realized at an index below y with support inside y. -/
def Occurs (M : Set ZFSet.{u}) [TransitiveModel M] (F d r y : ZFSet.{u}) : Prop :=
  ∃ i ∈ y, labels (apply F i) ⊆ y ∧ code M d (apply F i) = r

/-- Every code in the family appears below y. -/
def Reflects (M : Set ZFSet.{u}) [TransitiveModel M] (F d y : ZFSet.{u}) : Prop :=
  ∀ r ∈ M, Occurs M F d r (K M) → Occurs M F d r y

theorem occurs_def (hf : F ∈ M) : Definable3 M (Occurs M F) := by
  unfold Occurs code traces initial row line mat labels left right bits
  zfdef

theorem reflects_def (hf : F ∈ M) : Definable2 M (Reflects M F) := by
  have hk := km M
  have h := occurs_def hf
  unfold Reflects
  zfdef [h]

theorem Occurs.mono {y} (h : Occurs M F d r x) (hs : x ⊆ y) : Occurs M F d r y := by
  obtain ⟨i, hi, ht, he⟩ := h
  exact ⟨i, hs hi, ht.trans hs, he⟩

theorem step_reflect (hg : GCHIn M) (hf : F ∈ M)
    (hc : ∀ i ∈ K M, apply F i ∈ pool M) (hd : d ∈ K M) :
    ∃ y ∈ K M, d ∈ y ∧ Reflects M F d y := by
  let c := prm M
  have h := occurs_def hf
  have hk := km M
  have hm := trans hk hd
  obtain ⟨b, hb, hh⟩ := MillerReflect.regular_bound c.km c.kr c.wk
    (codes_mem hm) (codes_bound hg hd)
    (P := fun r y ↦ Occurs M F d r (K M) → Occurs M F d r y) (by zfdef [h]) (by
      intro r _
      by_cases he : Occurs M F d r (K M)
      case neg => exact ⟨_, hd, fun e ↦ (he e).elim⟩
      obtain ⟨i, hi, hs, he⟩ := he
      obtain ⟨t, ht, ht'⟩ := exists_bound_lt_of_regular c.km c.kr c.ok
        (labels_mem (obj (hc i hi))) hs ⟨_, c.ok, small (hc i hi)⟩
      obtain ⟨y, hy, hiy, hty⟩ := c.above_two hi ht
      exact ⟨y, hy, fun _ ↦ ⟨i, hiy, fun z hz ↦ (c.ord.mem hy).subset_of_mem hty (ht' z hz), he⟩⟩)
  obtain ⟨y, hy, he, ht⟩ := c.above_two hd hb
  refine ⟨y, hy, he, fun r _ hr ↦ ?_⟩
  have hr' : r ∈ codes M d := by
    obtain ⟨i, hi, _, rfl⟩ := hr
    exact mem_codes (hc _ hi) hm
  obtain ⟨z, hz, hh'⟩ := hh r hr'
  exact (hh' hr).mono (((c.ord.mem hb).subset_of_mem hz).trans ((c.ord.mem hy).subset_of_mem ht))

theorem twins (hg : GCHIn M) (hf : F ∈ M) (hc : ∀ i ∈ K M, apply F i ∈ pool M) :
    ∃ δ ∈ K M, ∃ i ∈ δ, ∃ d ∈ K M,
      code M d (apply F i) = code M d (apply F δ) ∧
      labels (apply F i) ∩ labels (apply F δ) ⊆ d := by
  let c := prm M
  obtain ⟨δ, hδ, hlim, hb, h⟩ := MillerReflect.exists_regular_closure c.wr c.dw c.km c.kr
    c.wm c.limW c.wk (reflects_def hf) (fun _ hx ↦ step_reflect hg hf hc hx)
    fun _ _ _ _ _ hz hyz he r hr h' ↦
      (he r hr h').mono ((c.ord.mem hz).subset_of_mem hyz)
  have hm := labels_mem (obj (hc δ hδ))
  have hk := inter_mem hm (c.kmem hδ)
  obtain ⟨b, hb, he⟩ := hb _ hk
    (c.small_sub hk hm (fun _ h ↦ (mem_inter.mp h).1) (small (hc δ hδ)))
    (fun _ h ↦ (mem_inter.mp h).2)
  obtain ⟨d, hd, hbd, hu⟩ := h _ hb
  have hdM := trans (c.kmem hδ) hd
  obtain ⟨i, hi, hs, he'⟩ := hu _ (trans (codes_mem hdM) (mem_codes (hc _ hδ) hdM))
    ⟨δ, hδ, sub (hc _ hδ), rfl⟩
  refine ⟨δ, hδ, i, hi, d, c.ord.subset_of_mem hδ hd, he', fun j hj ↦ ?_⟩
  obtain ⟨hji, hjδ⟩ := mem_inter.mp hj
  exact (hlim.1.mem hd).subset_of_mem hbd (he (mem_inter.mpr ⟨hjδ, hs hji⟩))

end TopologyByExample.Forcing.CoverRows
