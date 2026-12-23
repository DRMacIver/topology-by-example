/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Wip.EightModels.Mixed.System.Order

/-!
# The order at one stage of a mixed iteration

We prove the properties of the order between tails at a stage of an iterand and at a stage of
threads, and derive that the tails are preordered at all cuts.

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

variable {M : CTM.{u}} {F : Frame M} {C i j a a' q q' h h' ξ ρ ρ' σ τ : ZFSet.{u}}

/-- The properties of the order between tails at the stage `ξ`. -/
structure RelFacts (F : Frame M) (C ξ : ZFSet.{u}) : Prop where
  refl : ∀ q h, F.Pre ξ q → InH C (insert ξ ξ) h → F.Rel C ξ q h h
  trans : ∀ q h₁ h₂ h₃, F.Pre ξ q → InH C (insert ξ ξ) h₁ → InH C (insert ξ ξ) h₂ →
    InH C (insert ξ ξ) h₃ → F.Rel C ξ q h₁ h₂ → F.Rel C ξ q h₂ h₃ → F.Rel C ξ q h₁ h₃
  mono : ∀ q' q h' h, F.Pre ξ q' → F.Pre ξ q → F.P.Le q' q → InH C (insert ξ ξ) h' →
    InH C (insert ξ ξ) h → F.Rel C ξ q h' h → F.Rel C ξ q' h' h
  empty : ∀ q h, F.Pre ξ q → InH C (insert ξ ξ) h → F.Rel C ξ q h ∅
  old : ∀ q h' h, F.Pre ξ q → InH C ξ h' → InH C ξ h → (F.Rel C ξ q h' h ↔ F.HLe C q h' h)

/-! ### Stages of iterands -/

theorem View.unique (h₁ : F.View C ξ h a ρ) (h₂ : F.View C ξ h a' ρ') : a = a' ∧ ρ = ρ' := by
  rcases h₁ with h₁ | ⟨h₁, rfl, rfl⟩
  · rcases h₂ with h₂ | ⟨h₂, -, -⟩
    · exact ZFSet.pair_inj.mp (elt_inj.mp (h₁.symm.trans h₂)).2
    · exact (h₂ _ h₁).elim
  · rcases h₂ with h₂ | ⟨-, rfl, rfl⟩
    · exact (h₁ _ h₂).elim
    · exact ⟨rfl, rfl⟩

/-- The poset `A` and the forced poset `Q` are those of the stage `ξ`. -/
structure IsData (F : Frame M) (C ξ : ZFSet.{u}) (A : ForcingPoset M.carrier)
    (Q : ForcedPosetData M A) : Prop where
  P_eq : A.P = F.conds C ξ ξ
  le_eq : A.le = F.leSet C ξ ξ
  one_eq : A.one = ∅
  B_eq : Q.B = F.qB C ξ
  qP_eq : Q.qP = F.qP C ξ
  qLe_eq : Q.qLe = F.qLe C ξ
  qOne_eq : Q.qOne = F.qOne C ξ

namespace IsData

variable {A : ForcingPoset M.carrier} {Q : ForcedPosetData M A} (hD : F.IsData C ξ A Q)
  (hC : F.IsSystem C) (hξ : ξ ∈ F.κ)

include hD hC hξ

theorem mem_iff (hq : F.Pre ξ q) (ha : InH C ξ a) : q ∪ a ∈ A.P := by
  rw [hD.P_eq]
  exact (mem_conds hC.mem (trans F.κ_mem hξ)).mpr ⟨q, a, hq, ha, rfl⟩

theorem le_iff (hq' : F.Pre ξ q') (ha' : InH C ξ a') (hq : F.Pre ξ q) (ha : InH C ξ a) :
    A.Le (q' ∪ a') (q ∪ a) ↔ F.P.Le q' q ∧ F.HLe C q' a' a := by
  have h₁ := hD.mem_iff hC hξ hq' ha'
  have h₂ := hD.mem_iff hC hξ hq ha
  rw [hD.P_eq] at h₁ h₂
  have hs := F.κ_ord.isTransitive _ hξ
  rw [ForcingPoset.Le, hD.le_eq, pair_mem_leSet,
    cle_union hq'.1 (hC.isTail hs ha') hq.1 (hC.isTail hs ha)]
  exact ⟨fun h ↦ h.2.2, fun h ↦ ⟨h₁, h₂, h⟩⟩

theorem frc_iff (hq : F.Pre ξ q) (ha : InH C ξ a) (hσ : σ ∈ M.carrier) (hτ : τ ∈ M.carrier) :
    F.Frc C ξ q a σ τ ↔ ForcesMem A (q ∪ a) σ τ := by
  rw [Frc, ← hD.P_eq, ← hD.le_eq]
  exact uniformForcesMem_iff_forcesMem A (trans A.P_mem (hD.mem_iff hC hξ hq ha)) hσ hτ

/-- Every tail born before or at the stage `ξ` consists of an earlier tail and a name. -/
theorem exists_view (hZ : ξ ∉ F.Z) (hh : InH C (insert ξ ξ) h) :
    ∃ a ρ, F.View C ξ h a ρ ∧ InH C ξ a ∧ IsCondName Q ρ := by
  rcases inH_succ.mp hh with hh | hh
  · exact ⟨h, Q.qOne, .inr ⟨hC.ne_elt hξ hh, rfl, hD.qOne_eq⟩, hh, isCondName_one⟩
  · obtain ⟨y, rfl, ⟨hZ', -⟩ | ⟨-, -, a, ρ, rfl, ha, hB, hf⟩⟩ := (hC.born ξ hξ h).mp hh
    · exact (hZ hZ').elim
    · refine ⟨a, ρ, .inl rfl, ha, hD.B_eq ▸ hB, ?_⟩
      have h1 : F.Pre ξ ∅ := ⟨F.one ▸ F.P.one_mem_P, fun x hx ↦ by simp [mem_dom] at hx⟩
      rw [← hD.B_eq] at hB
      rw [← hD.qP_eq, hD.frc_iff hC hξ h1 inH_empty (trans Q.B_mem hB) Q.Q_P_mem] at hf
      rw [hD.one_eq]
      rwa [show (∅ : ZFSet.{u}) ∪ ∅ = ∅ by ext; simp] at hf

theorem stepRel_iff (hq : F.Pre ξ q) (hv' : F.View C ξ h' a' ρ') (ha' : InH C ξ a')
    (hv : F.View C ξ h a ρ) (hρ' : IsCondName Q ρ') (hρ : IsCondName Q ρ) :
    F.StepRel C ξ q h' h ↔ F.HLe C q a' a ∧
      ∀ G (hG : IsGeneric A G), q ∪ a' ∈ G → (Q.eval hG).Le (val G ρ') (val G ρ) := by
  have key : F.Frc C ξ q a' (opairName ∅ ρ' ρ) (F.qLe C ξ) ↔
      ∀ G (hG : IsGeneric A G), q ∪ a' ∈ G → (Q.eval hG).Le (val G ρ') (val G ρ) := by
    rw [← forces_le_iff (hD.mem_iff hC hξ hq ha') hρ' hρ, hD.one_eq, ← hD.qLe_eq]
    exact hD.frc_iff hC hξ hq ha' (opairName_mem (empty_mem _) (trans Q.B_mem hρ'.1)
      (trans Q.B_mem hρ.1)) Q.Q_le_mem
  rw [← key]
  constructor
  · rintro ⟨b', σ', b, σ, h₁, h₂, h₃, h₄⟩
    obtain ⟨rfl, rfl⟩ := h₁.unique hv'
    obtain ⟨rfl, rfl⟩ := h₂.unique hv
    exact ⟨h₃, h₄⟩
  · exact fun h ↦ ⟨a', ρ', a, ρ, hv', hv, h.1, h.2⟩

/-- The order at a stage of an iterand. -/
theorem relFacts (ho : F.Orders C ξ) (hZ : ξ ∉ F.Z) : F.RelFacts C ξ := by
  have hr {q h' h : ZFSet.{u}} : F.Rel C ξ q h' h ↔ F.StepRel C ξ q h' h :=
    ⟨fun h ↦ h.elim (fun h ↦ (hZ h.1).elim) And.right, fun h ↦ .inr ⟨hZ, h⟩⟩
  have hup {q₁ q₂ a₁ a₂ : ZFSet.{u}} {G : Set ZFSet.{u}} (hG : IsGeneric A G) (h₁ : F.Pre ξ q₁)
      (h₂ : F.Pre ξ q₂) (ha₁ : InH C ξ a₁) (ha₂ : InH C ξ a₂) (hq : F.P.Le q₁ q₂)
      (ha : F.HLe C q₁ a₁ a₂) (h : q₁ ∪ a₁ ∈ G) : q₂ ∪ a₂ ∈ G :=
    hG.upward h (hD.mem_iff hC hξ h₂ ha₂) ((hD.le_iff hC hξ h₁ ha₁ h₂ ha₂).mpr ⟨hq, ha⟩)
  have hold {h : ZFSet.{u}} (hh : InH C ξ h) : F.View C ξ h h Q.qOne :=
    .inr ⟨hC.ne_elt hξ hh, rfl, hD.qOne_eq⟩
  have hone : IsCondName Q Q.qOne := isCondName_one
  refine ⟨fun q h hq hh ↦ ?_, fun q h₁ h₂ h₃ hq hh₁ hh₂ hh₃ h₁₂ h₂₃ ↦ ?_,
    fun q' q h' h hq' hq hqq hh' hh h₁ ↦ ?_, fun q h hq hh ↦ ?_, fun q h' h hq hh' hh ↦ ?_⟩
  · obtain ⟨a, ρ, hv, ha, hρ⟩ := hD.exists_view hC hξ hZ hh
    exact hr.mpr ((hD.stepRel_iff hC hξ hq hv ha hv hρ hρ).mpr ⟨ho.refl a ha q hq.1,
      fun G hG _ ↦ (Q.eval hG).le_refl _ (hρ.val_mem hG)⟩)
  · obtain ⟨a₁, ρ₁, hv₁, ha₁, hρ₁⟩ := hD.exists_view hC hξ hZ hh₁
    obtain ⟨a₂, ρ₂, hv₂, ha₂, hρ₂⟩ := hD.exists_view hC hξ hZ hh₂
    obtain ⟨a₃, ρ₃, hv₃, ha₃, hρ₃⟩ := hD.exists_view hC hξ hZ hh₃
    obtain ⟨h₁, h₁'⟩ := (hD.stepRel_iff hC hξ hq hv₁ ha₁ hv₂ hρ₁ hρ₂).mp (hr.mp h₁₂)
    obtain ⟨h₂, h₂'⟩ := (hD.stepRel_iff hC hξ hq hv₂ ha₂ hv₃ hρ₂ hρ₃).mp (hr.mp h₂₃)
    refine hr.mpr ((hD.stepRel_iff hC hξ hq hv₁ ha₁ hv₃ hρ₁ hρ₃).mpr
      ⟨ho.trans q hq.1 _ _ _ ha₁ ha₂ ha₃ h₁ h₂, fun G hG hqG ↦ (h₁' G hG hqG).trans ?_⟩)
    exact h₂' G hG (hup hG hq hq ha₁ ha₂ (F.P.le_refl q hq.1) h₁ hqG)
  · obtain ⟨a', ρ', hv', ha', hρ'⟩ := hD.exists_view hC hξ hZ hh'
    obtain ⟨a, ρ, hv, ha, hρ⟩ := hD.exists_view hC hξ hZ hh
    obtain ⟨h₁, h₂⟩ := (hD.stepRel_iff hC hξ hq hv' ha' hv hρ' hρ).mp (hr.mp h₁)
    exact hr.mpr ((hD.stepRel_iff hC hξ hq' hv' ha' hv hρ' hρ).mpr
      ⟨ho.mono _ _ hqq _ _ ha' ha h₁, fun G hG hqG ↦
        h₂ G hG (hup hG hq' hq ha' ha' hqq (ho.refl a' ha' q' hq'.1) hqG)⟩)
  · obtain ⟨a, ρ, hv, ha, hρ⟩ := hD.exists_view hC hξ hZ hh
    refine hr.mpr ((hD.stepRel_iff hC hξ hq hv ha (hold inH_empty) hρ hone).mpr
      ⟨hLe_empty, fun G hG _ ↦ ?_⟩)
    rw [← Q.eval_one hG]
    exact (Q.eval hG).le_one _ (hρ.val_mem hG)
  · rw [hr, hD.stepRel_iff hC hξ hq (hold hh') hh' (hold hh) hone hone]
    exact and_iff_left fun G hG _ ↦ (Q.eval hG).le_refl _ (hone.val_mem hG)

end IsData

/-! ### Stages of threads -/

/-- Cuts outside `Z` are cofinal in a cut in `Z`. -/
theorem exists_cut (hξ : ξ ∈ F.κ) (hZ : ξ ∈ F.Z) {η : ZFSet.{u}} (hη : η ∈ ξ) :
    ∃ θ, F.Cut ξ θ ∧ η ∈ θ := by
  have hξo := F.κ_ord.mem hξ
  obtain ⟨hb, hl⟩ := F.limit ξ hZ
  obtain ⟨ζ, hζ, h₁, h₂⟩ : ∃ ζ ∈ ξ, F.b ⊆ ζ ∧ η ⊆ ζ := by
    rcases ZFSet.IsOrdinal.mem_trichotomous (hξo.mem hb) (hξo.mem hη) with h | h | h
    · exact ⟨η, hη, (hξo.mem hη).isTransitive _ h, fun _ ↦ id⟩
    · exact ⟨η, hη, h ▸ fun _ ↦ id, fun _ ↦ id⟩
    · exact ⟨F.b, hb, fun _ ↦ id, (hξo.mem hb).isTransitive _ h⟩
  have hs {x : ZFSet.{u}} (hx : x ∈ ξ) (hxs : x ⊆ ζ) : x ∈ insert ζ ζ := by
    rcases ZFSet.IsOrdinal.mem_trichotomous (hξo.mem hx) (hξo.mem hζ) with h | h | h
    · exact ZFSet.mem_insert_of_mem _ h
    · exact h ▸ ZFSet.mem_insert _ _
    · exact (ZFSet.mem_irrefl _ (hxs h)).elim
  refine ⟨insert ζ ζ, ⟨hl ζ hζ, fun x hx ↦ ZFSet.mem_insert_of_mem _ (h₁ hx), fun hz ↦ ?_⟩,
    hs hη h₂⟩
  exact ZFSet.mem_irrefl _ ((F.limit _ hz).2 ζ (ZFSet.mem_insert _ _))

/-- A tail born before a limit cut is born before some smaller cut outside `Z`. -/
theorem InH.exists_cut (hξ : ξ ∈ F.κ) (hZ : ξ ∈ F.Z) (hh : InH C ξ h) :
    ∃ θ, F.Cut ξ θ ∧ InH C θ h := by
  rcases hh with rfl | ⟨η, hη, h⟩
  · obtain ⟨θ, hθ, -⟩ := Frame.exists_cut hξ hZ (F.limit ξ hZ).1
    exact ⟨θ, hθ, inH_empty⟩
  · obtain ⟨θ, hθ, hηθ⟩ := Frame.exists_cut hξ hZ hη
    exact ⟨θ, hθ, .inr ⟨η, hηθ, h⟩⟩

/-- Two cuts below an ordinal have a common upper bound among them. -/
theorem exists_bound (hξ : ZFSet.IsOrdinal ξ) {η ζ : ZFSet.{u}} (hη : η ∈ ξ) (hζ : ζ ∈ ξ) :
    ∃ θ ∈ ξ, η ⊆ θ ∧ ζ ⊆ θ := by
  rcases ZFSet.IsOrdinal.mem_trichotomous (hξ.mem hη) (hξ.mem hζ) with h | h | h
  · exact ⟨ζ, hζ, (hξ.mem hζ).isTransitive _ h, fun _ ↦ id⟩
  · exact ⟨ζ, hζ, h ▸ fun _ ↦ id, fun _ ↦ id⟩
  · exact ⟨η, hη, fun _ ↦ id, (hξ.mem hη).isTransitive _ h⟩

theorem inV_old (hC : F.IsSystem C) (hξ : ξ ∈ F.κ) (hh : InH C ξ h) {θ h₁ q₁ : ZFSet.{u}} :
    F.InV C ξ h θ h₁ q₁ ↔ F.HLe C q₁ h₁ h :=
  ⟨fun h ↦ h.elim (fun ⟨B, h, _⟩ ↦ (hC.ne_elt hξ hh B h).elim) And.right,
    fun h ↦ .inr ⟨hC.ne_elt hξ hh, h⟩⟩

/-- The order at a stage of threads. -/
theorem IsSystem.relFacts_thread (hC : F.IsSystem C) (hξ : ξ ∈ F.κ) (ho : F.Orders C ξ)
    (hZ : ξ ∈ F.Z) : F.RelFacts C ξ := by
  have hr {q h' h : ZFSet.{u}} : F.Rel C ξ q h' h ↔ F.ThreadRel C ξ q h' h :=
    ⟨fun h ↦ h.elim And.right fun h ↦ (h.1 hZ).elim, fun h ↦ .inl ⟨hZ, h⟩⟩
  have hξo := F.κ_ord.mem hξ
  have hb := (F.limit ξ hZ).1
  refine ⟨fun q h _ _ ↦ hr.mpr ⟨F.b, hb, fun _ _ _ _ _ _ _ _ h ↦ h⟩,
    fun q h₁ h₂ h₃ hq hh₁ hh₂ hh₃ h₁₂ h₂₃ ↦ ?_, fun q' q h' h hq' hq hqq hh' hh h₁ ↦ ?_,
    fun q h _ _ ↦ hr.mpr ⟨F.b, hb, fun _ _ _ _ _ _ _ _ _ ↦
      .inr ⟨hC.ne_elt hξ inH_empty, hLe_empty⟩⟩, fun q h' h hq hh' hh ↦ ⟨fun h₁ ↦ ?_, fun h₁ ↦ ?_⟩⟩
  · obtain ⟨η, hη, h₁₂⟩ := hr.mp h₁₂
    obtain ⟨ζ, hζ, h₂₃⟩ := hr.mp h₂₃
    obtain ⟨θ, hθ, h₁, h₂⟩ := exists_bound hξo hη hζ
    exact hr.mpr ⟨θ, hθ, fun ν hν hθν a p ha hp hpq h ↦
      h₂₃ ν hν (h₂.trans hθν) a p ha hp hpq (h₁₂ ν hν (h₁.trans hθν) a p ha hp hpq h)⟩
  · obtain ⟨η, hη, h₁⟩ := hr.mp h₁
    exact hr.mpr ⟨η, hη, fun ν hν hθν a p ha hp hpq h ↦ h₁ ν hν hθν a p ha hp (hpq.trans hqq) h⟩
  · obtain ⟨η, hη, h₁⟩ := hr.mp h₁
    obtain ⟨θ, hθ, hh'θ⟩ := hh'.exists_cut hξ hZ
    obtain ⟨ζ, hζ, h₂, h₃⟩ := exists_bound hξo hη hθ.1
    obtain ⟨ν, hν, hζν⟩ := Frame.exists_cut hξ hZ hζ
    have hζν' := (hξo.mem hν.1).isTransitive _ hζν
    refine (inV_old hC hξ hh).mp (h₁ ν hν (h₂.trans hζν') h' q (hh'θ.mono (h₃.trans hζν')) hq
      (F.P.le_refl q hq.1) ((inV_old hC hξ hh').mpr (ho.refl h' hh' q hq.1)))
  · refine hr.mpr ⟨F.b, hb, fun ν hν _ a p ha hp hpq h ↦ (inV_old hC hξ hh).mpr ?_⟩
    have ha' := ha.mono (hξo.isTransitive _ hν.1)
    exact ho.trans p hp.1 _ _ _ ha' hh' hh ((inV_old hC hξ hh').mp h)
      (ho.mono _ _ hpq _ _ hh' hh h₁)

/-! ### All cuts -/

namespace IsSystem

variable (hC : F.IsSystem C)

include hC

theorem relFacts (hξ : ξ ∈ F.κ) (ho : F.Orders C ξ) : F.RelFacts C ξ := by
  by_cases hZ : ξ ∈ F.Z
  · exact hC.relFacts_thread hξ ho hZ
  · obtain ⟨A, Q, h₁, h₂, h₃, h₄, h₅, h₆, h₇⟩ := hC.exists_data hξ ho
    exact IsData.relFacts ⟨h₁, h₂, h₃, h₄, h₅, h₆, h₇⟩ hC hξ ho hZ

/-- The order between tails born at or before the stage `ξ` is given by the order at this stage. -/
theorem hLe_iff_rel (hξ : ξ ∈ F.κ) (ho : F.Orders C ξ) (hq : q ∈ F.P.P)
    (hh' : InH C (insert ξ ξ) h') (hh : InH C (insert ξ ξ) h) (hold : InH C ξ h' → InH C ξ h →
      (F.HLe C (restrict q ξ) h' h ↔ F.HLe C q h' h)) :
    F.HLe C q h' h ↔ F.Rel C ξ (restrict q ξ) h' h := by
  have hR := hC.relFacts hξ ho
  have hq' := pre_restrict hξ hq
  by_cases hn : InH C ξ h' ∧ InH C ξ h
  · rw [hR.old _ _ _ hq' hn.1 hn.2, hold hn.1 hn.2]
  · rw [hC.hLe_iff hξ hh' hh hn hq']
    exact or_iff_right_of_imp fun h ↦ h ▸ hR.empty _ _ hq' hh'

/-- The comparison of tails born before `i` depends only on the prefix at `i`. -/
theorem hLe_restrict (hi : i ∈ F.κ) (hh' : InH C i h') (hh : InH C i h) :
    F.HLe C (restrict q i) h' h ↔ F.HLe C q h' h := by
  refine or_congr_right (exists_congr fun ξ ↦ and_congr_right fun hξ ↦ ?_)
  by_cases h : ξ ∈ i
  · rw [restrict_restrict' ((F.κ_ord.mem hi).isTransitive _ h)]
  · have hs : i ⊆ ξ := by
      rcases ZFSet.IsOrdinal.mem_trichotomous (F.κ_ord.mem hξ) (F.κ_ord.mem hi) with h' | rfl | h'
      · exact (h h').elim
      · exact fun _ ↦ id
      · exact (F.κ_ord.mem hξ).isTransitive _ h'
    exact iff_of_false (fun h ↦ ((hC.rel ξ hξ _ _ _).mp h).2.2.2.1 ⟨hh'.mono hs, hh.mono hs⟩)
      fun h ↦ ((hC.rel ξ hξ _ _ _).mp h).2.2.2.1 ⟨hh'.mono hs, hh.mono hs⟩

theorem hLe_iff_rel' (hξ : ξ ∈ F.κ) (ho : F.Orders C ξ) (hq : q ∈ F.P.P)
    (hh' : InH C (insert ξ ξ) h') (hh : InH C (insert ξ ξ) h) :
    F.HLe C q h' h ↔ F.Rel C ξ (restrict q ξ) h' h :=
  hC.hLe_iff_rel hξ ho hq hh' hh fun h₁ h₂ ↦ hC.hLe_restrict hξ h₁ h₂

theorem orders_succ (hξ : ξ ∈ F.κ) (ho : F.Orders C ξ) : F.Orders C (insert ξ ξ) := by
  have hR := hC.relFacts hξ ho
  refine ⟨fun h hh q hq ↦ ?_, fun q hq h₁ h₂ h₃ hh₁ hh₂ hh₃ h₁₂ h₂₃ ↦ ?_,
    fun q' q hqq h' h hh' hh h₁ ↦ ?_⟩
  · exact (hC.hLe_iff_rel' hξ ho hq hh hh).mpr (hR.refl _ _ (pre_restrict hξ hq) hh)
  · rw [hC.hLe_iff_rel' hξ ho hq hh₁ hh₂] at h₁₂
    rw [hC.hLe_iff_rel' hξ ho hq hh₂ hh₃] at h₂₃
    exact (hC.hLe_iff_rel' hξ ho hq hh₁ hh₃).mpr
      (hR.trans _ _ _ _ (pre_restrict hξ hq) hh₁ hh₂ hh₃ h₁₂ h₂₃)
  · rw [hC.hLe_iff_rel' hξ ho hqq.mem_right hh' hh] at h₁
    exact (hC.hLe_iff_rel' hξ ho hqq.mem_left hh' hh).mpr
      (hR.mono _ _ _ _ (pre_restrict hξ hqq.mem_left) (pre_restrict hξ hqq.mem_right)
        (F.restrict_mono _ _ hqq ξ hξ) hh' hh h₁)

omit hC in
private theorem exists_common (hi : ZFSet.IsOrdinal i) {h₁ h₂ h₃ : ZFSet.{u}} (hh₁ : InH C i h₁)
    (hh₂ : InH C i h₂) (hh₃ : InH C i h₃) (hn : ¬(h₁ = ∅ ∧ h₂ = ∅ ∧ h₃ = ∅)) :
    ∃ ξ ∈ i, InH C (insert ξ ξ) h₁ ∧ InH C (insert ξ ξ) h₂ ∧ InH C (insert ξ ξ) h₃ := by
  obtain ⟨ξ₀, hξ₀⟩ : ∃ ξ, ξ ∈ i := by
    by_contra hc
    refine hn ⟨?_, ?_, ?_⟩
    · exact hh₁.resolve_right fun ⟨ξ, hξ, _⟩ ↦ hc ⟨ξ, hξ⟩
    · exact hh₂.resolve_right fun ⟨ξ, hξ, _⟩ ↦ hc ⟨ξ, hξ⟩
    · exact hh₃.resolve_right fun ⟨ξ, hξ, _⟩ ↦ hc ⟨ξ, hξ⟩
  have key {h : ZFSet.{u}} (hh : InH C i h) : ∃ ξ ∈ i, InH C (insert ξ ξ) h := by
    rcases hh with rfl | ⟨ξ, hξ, h⟩
    · exact ⟨ξ₀, hξ₀, inH_empty⟩
    · exact ⟨ξ, hξ, .inr ⟨ξ, ZFSet.mem_insert _ _, h⟩⟩
  obtain ⟨a, ha, h₁⟩ := key hh₁
  obtain ⟨c, hc, h₂⟩ := key hh₂
  obtain ⟨d, hd, h₃⟩ := key hh₃
  obtain ⟨e, he, hae, hce⟩ := exists_bound hi ha hc
  obtain ⟨f, hf, hef, hdf⟩ := exists_bound hi he hd
  have hs {x : ZFSet.{u}} (hx : x ∈ i) (hxf : x ⊆ f) : insert x x ⊆ insert f f := by
    intro y hy
    rcases ZFSet.mem_insert_iff.mp hy with rfl | hy
    · rcases ZFSet.IsOrdinal.mem_trichotomous (hi.mem hx) (hi.mem hf) with h | h | h
      · exact ZFSet.mem_insert_of_mem _ h
      · exact h ▸ ZFSet.mem_insert _ _
      · exact (ZFSet.mem_irrefl _ (hxf h)).elim
    · exact ZFSet.mem_insert_of_mem _ (hxf hy)
  exact ⟨f, hf, h₁.mono (hs ha (hae.trans hef)), h₂.mono (hs hc (hce.trans hef)),
    h₃.mono (hs hd hdf)⟩

/-- **The tails are preordered at all cuts.** -/
theorem orders (hi : i ⊆ F.κ) (hio : ZFSet.IsOrdinal i) : F.Orders C i := by
  induction hρ : ZFSet.rank i using WellFoundedLT.induction generalizing i with
  | ind r ih =>
    subst hρ
    have hs {ξ : ZFSet.{u}} (hξ : ξ ∈ i) : F.Orders C (insert ξ ξ) :=
      hC.orders_succ (hi hξ) (ih _ (ZFSet.rank_lt_of_mem hξ)
        (F.κ_ord.isTransitive _ (hi hξ)) (hio.mem hξ) rfl)
    refine ⟨fun h hh q hq ↦ ?_, fun q hq h₁ h₂ h₃ hh₁ hh₂ hh₃ h₁₂ h₂₃ ↦ ?_,
      fun q' q hqq h' h hh' hh h₁ ↦ ?_⟩
    · by_cases he : h = ∅
      · exact .inl he
      obtain ⟨ξ, hξ, h₁, -⟩ := exists_common hio hh hh hh fun h ↦ he h.1
      exact (hs hξ).refl h h₁ q hq
    · by_cases he : h₃ = ∅
      · exact .inl he
      obtain ⟨ξ, hξ, h₁, h₂, h₃⟩ := exists_common hio hh₁ hh₂ hh₃ fun h ↦ he h.2.2
      exact (hs hξ).trans q hq _ _ _ h₁ h₂ h₃ h₁₂ h₂₃
    · by_cases he : h = ∅
      · exact .inl he
      obtain ⟨ξ, hξ, h₁', h₂, -⟩ := exists_common hio hh' hh hh fun h ↦ he h.2.1
      exact (hs hξ).mono _ _ hqq _ _ h₁' h₂ h₁

end IsSystem

end Frame

end TopologyByExample.Forcing.EightModels.Mixed

end
