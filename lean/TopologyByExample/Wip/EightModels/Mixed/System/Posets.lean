/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Wip.EightModels.Mixed.System.Reduct
public import TopologyByExample.Forcing.Layer016

/-!
# The posets of a mixed iteration

A mixed iteration has a poset for every pair of cuts `i ⊆ j`: its conditions consist of a prefix in
the chain at `j` and a tail born before `i`. We prove that these posets are completely embedded in
each other by inclusion, if the cut for the tails in the smaller poset is not in `Z`. The poset for
the first cut is the chain itself.

The construction follows the notes on eight models with a small category cover in pull request 1717
of this repository, written by Codex (OpenAI's AI model) under the direction of David R. MacIver.

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver.
-/

public section

universe u

namespace TopologyByExample.Forcing.EightModels.Mixed

open TransitiveModel

namespace Frame

variable {M : CTM.{u}} {F : Frame M} {A A' : ForcingPoset M.carrier}
  {C c h h' i i' j j' p q q' : ZFSet.{u}}

/-- An initial segment of the length. -/
structure Seg (F : Frame M) (i : ZFSet.{u}) : Prop where
  subset : i ⊆ F.κ
  ord : ZFSet.IsOrdinal i

theorem Seg.cases (hj : F.Seg j) : j ∈ F.κ ∨ j = F.κ := by
  rcases ZFSet.IsOrdinal.mem_trichotomous hj.ord F.κ_ord with h | h | h
  · exact .inl h
  · exact .inr h
  · exact (ZFSet.mem_irrefl _ (hj.subset h)).elim

theorem Seg.mem (hj : F.Seg j) : j ∈ M.carrier :=
  hj.cases.elim (trans F.κ_mem ·) (· ▸ F.κ_mem)

theorem restrict_κ (hq : q ∈ F.P.P) : restrict q F.κ = q :=
  restrict_eq_self' (F.fn q hq) (F.dom_subset q hq)

theorem Seg.pre (hj : F.Seg j) (hq : q ∈ F.P.P) : F.Pre j (restrict q j) := by
  rcases hj.cases with h | rfl
  · exact pre_restrict h hq
  · rw [restrict_κ hq]
    exact ⟨hq, F.dom_subset q hq⟩

theorem Seg.le_restrict (hj : F.Seg j) (hq : q ∈ F.P.P) : F.P.Le q (restrict q j) := by
  rcases hj.cases with h | rfl
  · exact F.le_restrict q hq j h
  · rw [restrict_κ hq]
    exact F.P.le_refl q hq

/-- The comparison of conditions with tails born before `j` is kept by restriction to `j`. -/
theorem Seg.restrict_le (hC : F.IsSystem C) (hj : F.Seg j) (hh' : InH C j h') (hh : InH C j h)
    (hq : F.Pre j q) (hle : F.LE C h' q' h q) : F.LE C h' (restrict q' j) h q := by
  rcases hj.cases with h | rfl
  · have h₁ := F.restrict_mono _ _ hle.1 j h
    rw [hq.restrict_eq] at h₁
    exact ⟨h₁, (hC.hLe_restrict h hh' hh).mpr hle.2⟩
  · rwa [restrict_κ hle.1.mem_left]

theorem Seg.glue (hj : F.Seg j) (hb : F.b ⊆ j) (hp : p ∈ F.P.P) (hq : F.Pre j q)
    (h : F.P.Le q (restrict p j)) : ∃ s, F.P.Le s p ∧ F.P.Le s q := by
  rcases hj.cases with hj | rfl
  · exact F.glue j hj hb p hp q hq.1 hq.2 h
  · rw [restrict_κ hp] at h
    exact ⟨q, h, F.P.le_refl q hq.1⟩

/-- The poset `A` has the prefixes at `j` and the tails born before `i`. -/
structure IsPoset (F : Frame M) (C i j : ZFSet.{u}) (A : ForcingPoset M.carrier) : Prop where
  P_eq : A.P = F.conds C i j
  le_eq : A.le = F.leSet C i j
  one_eq : A.one = ∅

theorem IsSystem.exists_poset (hC : F.IsSystem C) (hi : F.Seg i) (hj : F.Seg j) :
    ∃ A, F.IsPoset C i j A := by
  obtain ⟨A, h₁, h₂, h₃⟩ := hC.exists_stage hi.mem hi.subset hj.mem (hC.orders hi.subset hi.ord)
  exact ⟨A, h₁, h₂, h₃⟩

namespace IsPoset

variable (hA : F.IsPoset C i j A) (hC : F.IsSystem C) (hi : F.Seg i)

include hA hC hi

theorem mem_iff : c ∈ A.P ↔ ∃ q h, F.Pre j q ∧ InH C i h ∧ c = q ∪ h := by
  rw [hA.P_eq, mem_conds hC.mem hi.mem]

theorem le_iff (hq' : F.Pre j q') (hh' : InH C i h') (hq : F.Pre j q) (hh : InH C i h) :
    A.Le (q' ∪ h') (q ∪ h) ↔ F.LE C h' q' h q := by
  have h₁ := (mem_conds (F := F) (j := j) hC.mem hi.mem).mpr ⟨q', h', hq', hh', rfl⟩
  have h₂ := (mem_conds (F := F) (j := j) hC.mem hi.mem).mpr ⟨q, h, hq, hh, rfl⟩
  rw [ForcingPoset.Le, hA.le_eq, pair_mem_leSet, cle_union hq'.1 (hC.isTail hi.subset hh') hq.1
    (hC.isTail hi.subset hh)]
  exact ⟨fun h ↦ h.2.2, fun h ↦ ⟨h₁, h₂, h⟩⟩

end IsPoset

/-- No tail is born before the first cut. -/
theorem IsSystem.inH_base (hC : F.IsSystem C) : InH C F.b h ↔ h = ∅ := by
  refine ⟨fun hh ↦ hh.resolve_right fun ⟨ξ, hξ, h⟩ ↦ ?_, fun h ↦ .inl h⟩
  obtain ⟨y, -, ⟨hZ, -⟩ | ⟨-, hb, -⟩⟩ :=
    (hC.born ξ (F.κ_ord.isTransitive _ F.b_mem hξ) _).mp h
  · exact ZFSet.mem_asymm hξ (F.limit ξ hZ).1
  · exact ZFSet.mem_irrefl _ (hb hξ)

/-- The poset with no tails is the chain. -/
theorem IsPoset.base_mem_iff (hA : F.IsPoset C F.b j A) (hC : F.IsSystem C) :
    c ∈ A.P ↔ F.Pre j c := by
  have hu {q : ZFSet.{u}} : q ∪ ∅ = q := by ext; simp
  rw [hA.mem_iff hC ⟨F.κ_ord.isTransitive _ F.b_mem, F.κ_ord.mem F.b_mem⟩]
  constructor
  · rintro ⟨q, h, hq, hh, rfl⟩
    rwa [hC.inH_base.mp hh, hu]
  · exact fun hc ↦ ⟨c, ∅, hc, inH_empty, hu.symm⟩

/-- The inclusion between posets is a function in the model. -/
private theorem exists_inclusion (h : A.P ⊆ A'.P) : ∃ f ∈ M.carrier, ZFSet.IsFunc A.P A'.P f ∧
    ∀ c ∈ A.P, apply f c = c := by
  have hd : Definable1 M.carrier fun z ↦ ∃ c ∈ M.carrier, z = ZFSet.pair c c := by zfdef
  let f := ZFSet.sep (fun z ↦ ∃ c ∈ M.carrier, z = ZFSet.pair c c) (ZFSet.prod A.P A'.P)
  have hf {c e : ZFSet.{u}} : ZFSet.pair c e ∈ f ↔ c ∈ A.P ∧ e = c := by
    rw [ZFSet.mem_sep, ZFSet.pair_mem_prod]
    constructor
    · rintro ⟨h₁, d, -, he⟩
      obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp he
      exact ⟨h₁.1, rfl⟩
    · rintro ⟨hc, rfl⟩
      exact ⟨⟨hc, h hc⟩, e, trans A.P_mem hc, rfl⟩
  have hF : ZFSet.IsFunc A.P A'.P f :=
    ⟨ZFSet.sep_subset, fun c hc ↦ ⟨c, hf.mpr ⟨hc, rfl⟩, fun e he ↦ (hf.mp he).2⟩⟩
  exact ⟨f, sep_mem_of_definable hd (prod_mem A.P_mem A'.P_mem), hF, fun c hc ↦
    apply_eq_of_mem (isFunction_of_isFunc hF) (hf.mpr ⟨hc, rfl⟩)⟩

/-- **Complete embeddings.** Let `i ⊆ i'` and `j ⊆ j'` be cuts such that `i` is not in `Z`. The
poset for `i` and `j` is completely embedded by inclusion in the poset for `i'` and `j'`. -/
theorem IsSystem.exists_completeEmbedding (hC : F.IsSystem C) (hi : F.Seg i) (hi' : F.Seg i')
    (hj : F.Seg j) (hj' : F.Seg j') (hii : i ⊆ i') (hjj : j ⊆ j') (hij : i ⊆ j) (hij' : i' ⊆ j')
    (hb : F.b ⊆ i) (hZ : i ∉ F.Z) (hA : F.IsPoset C i j A) (hA' : F.IsPoset C i' j' A') :
    ∃ e : CompleteEmbedding A A', ∀ c ∈ A.P, apply e.fn c = c := by
  have hpre {q : ZFSet.{u}} (hq : F.Pre j q) : F.Pre j' q := ⟨hq.1, hq.2.trans hjj⟩
  have hsub : A.P ⊆ A'.P := fun c hc ↦ by
    obtain ⟨q, h, hq, hh, rfl⟩ := (hA.mem_iff hC hi).mp hc
    exact (hA'.mem_iff hC hi').mpr ⟨q, h, hpre hq, hh.mono hii, rfl⟩
  have hO := orders_κ hC
  -- The main step: a reduction which is stronger than two given conditions.
  have key {q h q₁ h₁ q₂ h₂ : ZFSet.{u}} (hq : F.Pre j' q) (hh : InH C i' h) (hq₁ : F.Pre j q₁)
      (hh₁ : InH C i h₁) (hq₂ : F.Pre j q₂) (hh₂ : InH C i h₂) (hle₁ : F.LE C h q h₁ q₁)
      (hle₂ : F.LE C h q h₂ q₂) : ∃ q₀ h₀, F.Pre j q₀ ∧ InH C i h₀ ∧ F.LE C h₀ q₀ h₁ q₁ ∧
        F.LE C h₀ q₀ h₂ q₂ ∧ ∀ q' h', F.Pre j q' → InH C i h' → F.LE C h' q' h₀ q₀ →
          ∃ q₃ h₃, F.Pre j' q₃ ∧ InH C i' h₃ ∧ F.LE C h₃ q₃ h' q' ∧ F.LE C h₃ q₃ h q := by
    obtain ⟨h₀, q₀, ⟨hh₀, hq₀, hred⟩, h₃, h₄⟩ :=
      hC.exists_reduct hi'.subset hi'.ord hii hi.ord hb hZ hh hq.1 hh₁ hh₂ hle₁ hle₂
    have hr := hj.pre hq₀.mem_left
    refine ⟨restrict q₀ j, h₀, hr, hh₀, hj.restrict_le hC (hh₀.mono hij) (hh₁.mono hij) hq₁ h₃,
      hj.restrict_le hC (hh₀.mono hij) (hh₂.mono hij) hq₂ h₄, fun q' h' hq' hh' hle ↦ ?_⟩
    obtain ⟨s, hs₁, hs₂⟩ := hj.glue (hb.trans hij) hq₀.mem_left hq' hle.1
    obtain ⟨h₅, q₅, hh₅, h₆, h₇⟩ := hred h' s hh' ⟨hs₁, hO.mono _ _ hs₂ _ _
      (hh'.mono hi.subset) (hh₀.mono hi.subset) hle.2⟩
    exact ⟨restrict q₅ j', h₅, hj'.pre h₆.1.mem_left, hh₅, hj'.restrict_le hC (hh₅.mono hij')
      ((hh'.mono hii).mono hij') (hpre hq') ⟨h₆.1.trans hs₂, h₆.2⟩,
      hj'.restrict_le hC (hh₅.mono hij') (hh.mono hij') hq h₇⟩
  obtain ⟨f, hf, hF, hid⟩ := exists_inclusion hsub
  refine ⟨⟨f, hf, hF, ?_, fun c' hc' c hc hle ↦ ?_, fun c' hc' c hc hn ⟨d, hd, h₁, h₂⟩ ↦ hn ?_,
    fun c hc ↦ ?_⟩, hid⟩
  · rw [hid _ A.one_mem_P, hA.one_eq, hA'.one_eq]
  · rw [hid _ hc', hid _ hc]
    obtain ⟨q', h', hq', hh', rfl⟩ := (hA.mem_iff hC hi).mp hc'
    obtain ⟨q, h, hq, hh, rfl⟩ := (hA.mem_iff hC hi).mp hc
    exact (hA'.le_iff hC hi' (hpre hq') (hh'.mono hii) (hpre hq) (hh.mono hii)).mpr
      ((hA.le_iff hC hi hq' hh' hq hh).mp hle)
  · rw [hid _ hc'] at h₁
    rw [hid _ hc] at h₂
    obtain ⟨q', h', hq', hh', rfl⟩ := (hA.mem_iff hC hi).mp hc'
    obtain ⟨q, h, hq, hh, rfl⟩ := (hA.mem_iff hC hi).mp hc
    obtain ⟨p, k, hp, hk, rfl⟩ := (hA'.mem_iff hC hi').mp hd
    rw [hA'.le_iff hC hi' hp hk (hpre hq') (hh'.mono hii)] at h₁
    rw [hA'.le_iff hC hi' hp hk (hpre hq) (hh.mono hii)] at h₂
    obtain ⟨q₀, h₀, hq₀, hh₀, h₃, h₄, -⟩ := key hp hk hq' hh' hq hh h₁ h₂
    exact ⟨q₀ ∪ h₀, (hA.mem_iff hC hi).mpr ⟨q₀, h₀, hq₀, hh₀, rfl⟩,
      (hA.le_iff hC hi hq₀ hh₀ hq' hh').mpr h₃, (hA.le_iff hC hi hq₀ hh₀ hq hh).mpr h₄⟩
  · obtain ⟨q, h, hq, hh, rfl⟩ := (hA'.mem_iff hC hi').mp hc
    have h1 : F.Pre j ∅ := ⟨F.one ▸ F.P.one_mem_P, fun x hx ↦ by simp [mem_dom] at hx⟩
    have hle : F.LE C h q ∅ ∅ := ⟨F.one ▸ F.P.le_one q hq.1, hLe_empty⟩
    obtain ⟨q₀, h₀, hq₀, hh₀, -, -, hred⟩ := key hq hh h1 inH_empty h1 inH_empty hle hle
    refine ⟨q₀ ∪ h₀, (hA.mem_iff hC hi).mpr ⟨q₀, h₀, hq₀, hh₀, rfl⟩, fun c' hc' hle' ↦ ?_⟩
    rw [hid _ hc']
    obtain ⟨q', h', hq', hh', rfl⟩ := (hA.mem_iff hC hi).mp hc'
    obtain ⟨q₃, h₃, hq₃, hh₃, h₄, h₅⟩ :=
      hred q' h' hq' hh' ((hA.le_iff hC hi hq' hh' hq₀ hh₀).mp hle')
    exact ⟨q₃ ∪ h₃, (hA'.mem_iff hC hi').mpr ⟨q₃, h₃, hq₃, hh₃, rfl⟩,
      (hA'.le_iff hC hi' hq₃ hh₃ (hpre hq') (hh'.mono hii)).mpr h₄,
      (hA'.le_iff hC hi' hq₃ hh₃ hq hh).mpr h₅⟩

end Frame

end TopologyByExample.Forcing.EightModels.Mixed

end
