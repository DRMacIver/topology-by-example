/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Cardinals.Alephs

/-!
# The cardinality of a set in a model

Every set of a transitive model injects into an ordinal of the model; the least such ordinal is its
cardinality `cardIn`. Every set of the model has a strict well-order in the model.

This file was written by Gemini (Google's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing

variable {M : Set ZFSet.{u}} [TransitiveModel M]

/-- Helper: every infinite ordinal `α ∈ κ` injects into an infinite cardinal `μ ∈ κ` inside `M`. -/
theorem exists_infinite_cardinal_mem {κ α : ZFSet.{u}} (hκM : κ ∈ M)
    (hκOrd : ZFSet.IsOrdinal κ) (hακ : α ∈ κ) (hWα : ZFSet.omega.{u} ⊆ α) :
    ∃ μ ∈ κ, μ ∈ M ∧ IsCardinalIn M μ ∧ ZFSet.omega.{u} ⊆ μ ∧ HasInjectionIn M α μ := by
  have hT := TransitiveModel.trans (M := M)
  have hαM : α ∈ M := hT hκM hακ
  have hne : { β : ZFSet.{u} | β ∈ κ ∧ HasInjectionIn M α β }.Nonempty :=
    ⟨α, hακ, hasInjectionIn_refl hαM⟩
  let μ := ZFSet.mem_wf.min _ hne
  obtain ⟨hμκ, hαμ⟩ := ZFSet.mem_wf.min_mem _ hne
  have hμM : μ ∈ M := hT hκM hμκ
  have hμOrd : ZFSet.IsOrdinal μ := hκOrd.mem hμκ
  have hμCard : IsCardinalIn M μ := ⟨hμOrd, fun β hβμ hμβ =>
    ZFSet.mem_wf.not_lt_min { β | β ∈ κ ∧ HasInjectionIn M α β }
      ⟨hκOrd.isTransitive _ hμκ hβμ, hasInjectionIn_trans hαM hμM (hT hμM hβμ) hαμ hμβ⟩ hβμ⟩
  have hWμ : ZFSet.omega.{u} ⊆ μ := by
    rcases ZFSet.IsOrdinal.mem_trichotomous isOrdinal_omega hμOrd with hlt | heq | hgt
    · exact hμOrd.isTransitive _ hlt
    · exact heq ▸ fun _ h => h
    · have hWInj : HasInjectionIn M ZFSet.omega.{u} μ :=
        hasInjectionIn_trans TransitiveModel.omega_mem hαM hμM
          (hasInjectionIn_of_subset TransitiveModel.omega_mem hWα) hαμ
      exact ((isCardinalIn_alephNatIn 0).2 μ hgt hWInj).elim
  exact ⟨μ, hμκ, hμM, hμCard, hWμ, hαμ⟩

/-- If `α, β ∈ θ` and `θ` is an ordinal, then `α ∪ β ∈ θ`. -/
theorem union_mem_of_isOrdinal {θ α β : ZFSet.{u}} (hθ : ZFSet.IsOrdinal θ)
    (hα : α ∈ θ) (hβ : β ∈ θ) : α ∪ β ∈ θ := by
  rcases ZFSet.IsOrdinal.mem_trichotomous (hθ.mem hα) (hθ.mem hβ) with hlt | rfl | hgt
  · have : α ∪ β = β := ZFSet.ext fun z => by
      rw [ZFSet.mem_union]
      exact ⟨fun h => h.elim (fun hz => (hθ.mem hβ).isTransitive _ hlt hz) id, Or.inr⟩
    rw [this]; exact hβ
  · have : α ∪ α = α := ZFSet.ext fun z => by
      rw [ZFSet.mem_union]; exact ⟨fun h => h.elim id id, Or.inl⟩
    rw [this]; exact hα
  · have : α ∪ β = α := ZFSet.ext fun z => by
      rw [ZFSet.mem_union]
      exact ⟨fun h => h.elim id (fun hz => (hθ.mem hα).isTransitive _ hgt hz), Or.inl⟩
    rw [this]; exact hα

/-! ### The cardinality of a set -/

/-- Every `x ∈ M` injects into some ordinal in `M` (via Choice). -/
theorem exists_ordinal_hasInjectionIn {x : ZFSet.{u}} (hx : x ∈ M) :
    ∃ α ∈ M, ZFSet.IsOrdinal α ∧ HasInjectionIn M x α := by
  obtain ⟨α, hαM, hαOrd, f, hfM, hfFunc, hfSurj⟩ := TransitiveModel.choice hx
  exact ⟨α, hαM, hαOrd, hasInjectionIn_of_hasSurjectionIn hx hαM ⟨f, hfM, hfFunc, hfSurj⟩⟩

/-- Set of ordinal ranks of ordinals `α ∈ M` into which `x` injects inside `M`. -/
def cardSet (M : Set ZFSet.{u}) (x : ZFSet.{u}) : Set Ordinal.{u} :=
  { α | α.toZFSet ∈ M ∧ HasInjectionIn M x α.toZFSet }

theorem cardSet_nonempty {x : ZFSet.{u}} (hx : x ∈ M) : (cardSet M x).Nonempty := by
  obtain ⟨α, hαM, hαOrd, hinj⟩ := exists_ordinal_hasInjectionIn (M := M) hx
  exact ⟨α.rank, hαOrd.toZFSet_rank_eq.symm ▸ hαM, hαOrd.toZFSet_rank_eq.symm ▸ hinj⟩

open scoped Classical in
/-- The internal cardinality `|x|^M`: the least ordinal `κ ∈ M` into which `x` injects in `M`. -/
def cardIn (M : Set ZFSet.{u}) [TransitiveModel M] (x : ZFSet.{u}) : ZFSet.{u} :=
  if hx : x ∈ M then
    (WellFounded.min (wellFounded_lt (α := Ordinal.{u})) (cardSet M x)
      (cardSet_nonempty hx)).toZFSet
  else ∅

theorem cardIn_mem {x : ZFSet.{u}} (hx : x ∈ M) : cardIn M x ∈ M := by
  simp only [cardIn, hx, ↓reduceDIte]
  exact (WellFounded.min_mem (wellFounded_lt (α := Ordinal.{u})) (cardSet M x)
    (cardSet_nonempty hx)).1

theorem isOrdinal_cardIn {x : ZFSet.{u}} (hx : x ∈ M) : ZFSet.IsOrdinal (cardIn M x) := by
  simp only [cardIn, hx, ↓reduceDIte]
  exact ZFSet.isOrdinal_toZFSet _

theorem hasInjectionIn_cardIn {x : ZFSet.{u}} (hx : x ∈ M) :
    HasInjectionIn M x (cardIn M x) := by
  simp only [cardIn, hx, ↓reduceDIte]
  exact (WellFounded.min_mem (wellFounded_lt (α := Ordinal.{u})) (cardSet M x)
    (cardSet_nonempty hx)).2

theorem cardIn_le_of_hasInjectionIn {x α : ZFSet.{u}} (hx : x ∈ M) (hαM : α ∈ M)
    (hαOrd : ZFSet.IsOrdinal α) (hinj : HasInjectionIn M x α) :
    cardIn M x ⊆ α := by
  have hκOrd := isOrdinal_cardIn (M := M) hx
  rcases ZFSet.IsOrdinal.mem_trichotomous hκOrd hαOrd with hlt | heq | hgt
  · exact hαOrd.isTransitive _ hlt
  · exact heq ▸ fun _ h => h
  · exfalso
    simp only [cardIn, hx, ↓reduceDIte] at hgt
    have hlt : α.rank < WellFounded.min (wellFounded_lt (α := Ordinal.{u}))
        (cardSet M x) (cardSet_nonempty hx) := by
      have := ZFSet.rank_lt_of_mem hgt
      rwa [Ordinal.rank_toZFSet] at this
    exact WellFounded.not_lt_min (wellFounded_lt (α := Ordinal.{u})) (cardSet M x)
      ⟨hαOrd.toZFSet_rank_eq.symm ▸ hαM, hαOrd.toZFSet_rank_eq.symm ▸ hinj⟩ hlt

theorem isCardinalIn_cardIn {x : ZFSet.{u}} (hx : x ∈ M) : IsCardinalIn M (cardIn M x) := by
  refine ⟨isOrdinal_cardIn hx, fun α hα hinj => ?_⟩
  have hκM := cardIn_mem (M := M) hx
  have hαM := TransitiveModel.trans hκM hα
  have hαOrd := (isOrdinal_cardIn (M := M) hx).mem hα
  have hsub := cardIn_le_of_hasInjectionIn hx hαM hαOrd
    (hasInjectionIn_trans hx hκM hαM (hasInjectionIn_cardIn hx) hinj)
  exact ZFSet.mem_irrefl α (hsub hα)

theorem cardIn_mem_iff {x θ : ZFSet.{u}} (hx : x ∈ M) (hθM : θ ∈ M)
    (hθOrd : ZFSet.IsOrdinal θ) :
    cardIn M x ∈ θ ↔ ∃ κ ∈ θ, HasInjectionIn M x κ := by
  constructor
  · intro h
    exact ⟨cardIn M x, h, hasInjectionIn_cardIn hx⟩
  · rintro ⟨κ, hκθ, hinj⟩
    have hκM := TransitiveModel.trans hθM hκθ
    have hκOrd := hθOrd.mem hκθ
    have hsub := cardIn_le_of_hasInjectionIn hx hκM hκOrd hinj
    rcases ZFSet.IsOrdinal.mem_trichotomous (isOrdinal_cardIn (M := M) hx) hκOrd with
      hlt | heq | hgt
    · exact hθOrd.isTransitive.mem_trans hlt hκθ
    · exact heq ▸ hκθ
    · exact (ZFSet.mem_irrefl κ (hsub hgt)).elim

theorem definable2_cardIn : Definable2 M (fun x κ => κ = cardIn M x) := by
  have hTrans := TransitiveModel.trans (M := M)
  have hNe := TransitiveModel.nonempty (M := M)
  have hExInj : DefinablePred M (fun ρ => HasInjectionIn M (ρ 0) (ρ 1)) :=
    DefinablePred.ex (Delta0Pred.isInjection hTrans hNe 1 2 0).toDefinable
  have hDef : DefinablePred M (fun ρ =>
      ZFSet.IsOrdinal (ρ 1) ∧ HasInjectionIn M (ρ 0) (ρ 1) ∧
      ∀ α ∈ ρ 1, ¬ HasInjectionIn M (ρ 0) α) :=
    (Delta0Pred.isOrdinal hTrans hNe 1).toDefinable.and
      (hExInj.and (DefinablePred.ball hTrans 1
        (hExInj.reindex (fun | 0 => 1 | 1 => 0 | n => n)).not))
  refine hDef.of_iff fun ρ hρ => ?_
  have hxM := hρ 0
  have hκM := hρ 1
  constructor
  · rintro ⟨hκOrd, hinj, hmin⟩
    have hsub := cardIn_le_of_hasInjectionIn hxM hκM hκOrd hinj
    rcases ZFSet.IsOrdinal.mem_trichotomous (isOrdinal_cardIn (M := M) hxM) hκOrd with
      hlt | heq | hgt
    · exact (hmin _ hlt (hasInjectionIn_cardIn hxM)).elim
    · exact heq.symm
    · exact (ZFSet.mem_irrefl _ (hsub hgt)).elim
  · intro heq
    rw [heq]
    refine ⟨isOrdinal_cardIn hxM, hasInjectionIn_cardIn hxM, fun α hα hinj => ?_⟩
    have hαM := hTrans (cardIn_mem hxM) hα
    have hαOrd := (isOrdinal_cardIn (M := M) hxM).mem hα
    exact ZFSet.mem_irrefl α (cardIn_le_of_hasInjectionIn hxM hαM hαOrd hinj hα)

/-- Every set `A ∈ M` admits a strict well-order `R ∈ M` (via `TransitiveModel.choice`). -/
theorem exists_strictWellOrder_mem {A : ZFSet.{u}} (hAM : A ∈ M) :
    ∃ R ∈ M, IsStrictWellOrder A R := by
  have hTrans := TransitiveModel.trans (M := M)
  obtain ⟨α, hαM, hαOrd, f, hfM, hfInj⟩ := exists_ordinal_hasInjectionIn (M := M) hAM
  let R := ZFSet.sep (fun p => ∃ x ∈ A, ∃ y ∈ A, p = ZFSet.pair x y ∧
      ∃ ξ ∈ α, ∃ η ∈ α, ZFSet.pair x ξ ∈ f ∧ ZFSet.pair y η ∈ f ∧ ξ ∈ η)
    (ZFSet.prod A A)
  have hRM : R ∈ M := by
    have hRaw : PureDelta0 (fun ρ : ℕ → ZFSet.{u} =>
        ∃ x ∈ ρ 1, ∃ y ∈ ρ 1, ρ 0 = ZFSet.pair x y ∧
          ∃ ξ ∈ ρ 2, ∃ η ∈ ρ 2, ZFSet.pair x ξ ∈ ρ 3 ∧ ZFSet.pair y η ∈ ρ 3 ∧ ξ ∈ η) :=
      PureDelta0.bex 1 (PureDelta0.bex 2 ((PureDelta0.isPair 1 0 2).and
        (PureDelta0.bex 4 (PureDelta0.bex 5
          ((PureDelta0.pair_mem 3 1 7).and
            ((PureDelta0.pair_mem 2 0 7).and (PureDelta0.mem 1 0)))))))
    have hD1 := hRaw.toDefinable1 (M := M) [A, α, f] (fun z hz => by
      simp only [List.mem_cons, List.not_mem_nil, or_false] at hz
      rcases hz with rfl | rfl | rfl <;> assumption)
    exact TransitiveModel.sep_mem_of_definable (hD1.of_iff fun _ _ => by
      simp only [envCons_zero, envCons_succ, envOfList, List.getD_cons_zero, List.getD_cons_succ])
      (TransitiveModel.prod_mem hAM hAM)
  have hRmem : ∀ x y, x ∈ A → y ∈ A →
      (ZFSet.pair x y ∈ R ↔ apply f x ∈ apply f y) := fun x y hx hy => by
    have hfn := isFunction_of_isFunc hfInj.1
    have hdom := dom_eq_of_isFunc hfInj.1
    have hpx := pair_apply_mem hfn (hdom.symm ▸ hx)
    have hpy := pair_apply_mem hfn (hdom.symm ▸ hy)
    have hax := apply_mem_codomain hfInj.1 hx
    have hay := apply_mem_codomain hfInj.1 hy
    simp only [R, ZFSet.mem_sep, ZFSet.pair_mem_prod]
    constructor
    · rintro ⟨_, x', _, y', _, hp, ξ, _, η, _, hx'ξ, hy'η, hξη⟩
      obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hp
      rw [apply_eq_of_mem hfn hx'ξ, apply_eq_of_mem hfn hy'η]
      exact hξη
    · intro hlt
      exact ⟨⟨hx, hy⟩, x, hx, y, hy, rfl, apply f x, hax, apply f y, hay, hpx, hpy, hlt⟩
  refine ⟨R, hRM, ZFSet.sep_subset, fun x hx hxx => ZFSet.mem_irrefl _ ((hRmem x x hx hx).mp hxx),
    fun x hx y hy z hz hxy hyz => (hRmem x z hx hz).mpr
      ((hαOrd.mem (apply_mem_codomain hfInj.1 hz)).isTransitive.mem_trans
        ((hRmem x y hx hy).mp hxy) ((hRmem y z hy hz).mp hyz)),
    fun x hx y hy => ?_, ?_⟩
  · rcases ZFSet.IsOrdinal.mem_trichotomous (hαOrd.mem (apply_mem_codomain hfInj.1 hx))
        (hαOrd.mem (apply_mem_codomain hfInj.1 hy)) with hlt | heq | hgt
    · exact Or.inl ((hRmem x y hx hy).mpr hlt)
    · exact Or.inr (Or.inl (hfInj.apply_inj hx hy heq))
    · exact Or.inr (Or.inr ((hRmem y x hy hx).mpr hgt))
  · refine Subrelation.wf (r := fun a b : { z : ZFSet.{u} // z ∈ A } =>
        (apply f a.val).rank < (apply f b.val).rank) ?_
      (InvImage.wf (fun a : { z : ZFSet.{u} // z ∈ A } => (apply f a.val).rank)
        (wellFounded_lt (α := Ordinal.{u})))
    intro a b hab
    exact ZFSet.rank_lt_of_mem ((hRmem a.val b.val a.property b.property).mp hab)

end TopologyByExample.Forcing
