/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Cardinals.Countable
import TopologyByExample.Forcing.PartitionForcing.Definability

/-!
# Successor cardinals in a model

The least ordinal of the model which does not inject into a given set. It is a cardinal and, for an
infinite cardinal, its successor. Infinite cardinals are limit ordinals.

This file was written by Gemini (Google's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing

variable {M : Set ZFSet.{u}} [TransitiveZF M]

/-- Auxiliary set of ordinals in `M` that do not inject into `a` inside `M`. -/
def cardSuccSet (M : Set ZFSet.{u}) (a : ZFSet.{u}) : Set Ordinal.{u} :=
  { α | α.toZFSet ∈ M ∧ ¬ HasInjectionIn M α.toZFSet a }

theorem cardSuccSet_nonempty {a : ZFSet.{u}} (ha : a ∈ M) :
    (cardSuccSet M a).Nonempty := by
  obtain ⟨γ, hγM, hγOrd, hno⟩ := exists_ordinal_not_hasInjectionIn (M := M) ha
  exact ⟨γ.rank, hγOrd.toZFSet_rank_eq.symm ▸ hγM, hγOrd.toZFSet_rank_eq.symm ▸ hno⟩

open scoped Classical in
/-- The cardinal successor `a⁺` inside `M`: the least ordinal `κ ∈ M` such that there is no
injection in `M` from `κ` into `a`. -/
def cardSuccIn (M : Set ZFSet.{u}) [TransitiveZF M] (a : ZFSet.{u}) : ZFSet.{u} :=
  if ha : a ∈ M then
    (WellFounded.min (wellFounded_lt (α := Ordinal.{u})) (cardSuccSet M a)
      (cardSuccSet_nonempty ha)).toZFSet
  else ∅

theorem cardSuccIn_mem {a : ZFSet.{u}} (ha : a ∈ M) : cardSuccIn M a ∈ M := by
  simp only [cardSuccIn, ha, ↓reduceDIte]
  exact (WellFounded.min_mem (wellFounded_lt (α := Ordinal.{u})) (cardSuccSet M a)
    (cardSuccSet_nonempty ha)).1

theorem isOrdinal_cardSuccIn {a : ZFSet.{u}} (ha : a ∈ M) :
    ZFSet.IsOrdinal (cardSuccIn M a) := by
  simp only [cardSuccIn, ha, ↓reduceDIte]
  exact ZFSet.isOrdinal_toZFSet _

theorem not_hasInjectionIn_cardSuccIn {a : ZFSet.{u}} (ha : a ∈ M) :
    ¬ HasInjectionIn M (cardSuccIn M a) a := by
  simp only [cardSuccIn, ha, ↓reduceDIte]
  exact (WellFounded.min_mem (wellFounded_lt (α := Ordinal.{u})) (cardSuccSet M a)
    (cardSuccSet_nonempty ha)).2

theorem hasInjectionIn_of_mem_cardSuccIn {a α : ZFSet.{u}} (ha : a ∈ M)
    (hα : α ∈ cardSuccIn M a) : HasInjectionIn M α a := by
  by_contra hno
  have hκM := cardSuccIn_mem (M := M) ha
  have hκOrd := isOrdinal_cardSuccIn (M := M) ha
  have hαM : α ∈ M := TransitiveModel.trans hκM hα
  have hαOrd : α.IsOrdinal := hκOrd.mem hα
  simp only [cardSuccIn, ha, ↓reduceDIte] at hα
  have hlt : α.rank < WellFounded.min (wellFounded_lt (α := Ordinal.{u}))
      (cardSuccSet M a) (cardSuccSet_nonempty ha) := by
    have := ZFSet.rank_lt_of_mem hα
    rwa [Ordinal.rank_toZFSet] at this
  exact WellFounded.not_lt_min (wellFounded_lt (α := Ordinal.{u})) (cardSuccSet M a)
    (show α.rank ∈ cardSuccSet M a from
      ⟨hαOrd.toZFSet_rank_eq.symm ▸ hαM, hαOrd.toZFSet_rank_eq.symm ▸ hno⟩) hlt

theorem isCardinalIn_cardSuccIn {a : ZFSet.{u}} (ha : a ∈ M) :
    IsCardinalIn M (cardSuccIn M a) := by
  refine ⟨isOrdinal_cardSuccIn ha, fun α hα hinj => ?_⟩
  have hκM := cardSuccIn_mem (M := M) ha
  have hαM := TransitiveModel.trans hκM hα
  exact not_hasInjectionIn_cardSuccIn ha
    (hasInjectionIn_trans hκM hαM ha hinj (hasInjectionIn_of_mem_cardSuccIn ha hα))

/-- An ordinal of the model is below the cardinal successor of `a` if and only if it injects into
`a`. -/
theorem mem_cardSuccIn_iff {a α : ZFSet.{u}} (ha : a ∈ M) (hα : α ∈ M) (ho : ZFSet.IsOrdinal α) :
    α ∈ cardSuccIn M a ↔ HasInjectionIn M α a := by
  refine ⟨hasInjectionIn_of_mem_cardSuccIn ha, fun h ↦ ?_⟩
  refine (ho.mem_or_subset (isOrdinal_cardSuccIn ha)).resolve_right fun hs ↦ ?_
  have hm := cardSuccIn_mem ha
  exact not_hasInjectionIn_cardSuccIn ha
    (hasInjectionIn_trans hm hα ha (hasInjectionIn_of_subset hm hs) h)

theorem mem_cardSuccIn_of_isOrdinal {α : ZFSet.{u}} (hαM : α ∈ M) (hαOrd : ZFSet.IsOrdinal α) :
    α ∈ cardSuccIn M α :=
  (mem_cardSuccIn_iff hαM hαM hαOrd).mpr (hasInjectionIn_refl hαM)

/-- Every infinite cardinal `κ ∈ M` (`ω ⊆ κ`) is a limit ordinal. -/
theorem isLimitOrdinal_of_isCardinalIn {κ : ZFSet.{u}} (hκM : κ ∈ M)
    (hκ : IsCardinalIn M κ) (hinf : ZFSet.omega ⊆ κ) : IsLimitOrdinal κ := by
  refine ⟨hκ.1, fun h0 => ZFSet.notMem_empty _ (h0 ▸ hinf ZFSet.omega_zero), fun β hβ => ?_⟩
  have hβOrd := hκ.1.mem hβ
  have hsOrd := ZFSet.isOrdinal_succ hβOrd
  rcases ZFSet.IsOrdinal.mem_trichotomous hsOrd hκ.1 with hlt | heq | hgt
  · exact hlt
  · exfalso
    -- `κ = insert β β`, so `β` is an infinite ordinal and `κ` injects into `β` by shifting `ω`!
    have hβM : β ∈ M := TransitiveModel.trans hκM hβ
    have hWsub : ZFSet.omega ⊆ β := by
      intro x hx
      have hxs : insert x x ∈ ZFSet.omega := ZFSet.omega_succ hx
      have hxsk : insert x x ∈ insert β β := heq ▸ hinf hxs
      rcases ZFSet.mem_insert_iff.mp hxsk with hEq | hlt'
      · exact hEq ▸ ZFSet.mem_insert x x
      · exact hβOrd.isTransitive.mem_trans (ZFSet.mem_insert x x) hlt'
    -- shift `ω` by one: `β ↦ 0`, `n ↦ n + 1` for `n ∈ ω`, and `x ↦ x` for the other `x ∈ β`
    refine hκ.2 β hβ (heq ▸ hasInjectionIn_of_unique (P := fun x y ↦ (x = β ∧ y = ∅) ∨
      (x ∈ ZFSet.omega ∧ y = insert x x) ∨ (x ∈ β ∧ x ∉ ZFSet.omega ∧ y = x))
      (TransitiveModel.insert_mem hβM hβM) hβM ?_ (fun x hx ↦ ?_) ?_ ?_)
    · have h0 := TransitiveModel.empty_mem M
      zfdef
    · rcases ZFSet.mem_insert_iff.mp hx with rfl | hx
      · exact ⟨∅, hWsub ZFSet.omega_zero, .inl ⟨rfl, rfl⟩⟩
      · by_cases h : x ∈ ZFSet.omega
        exacts [⟨_, hWsub (ZFSet.omega_succ h), .inr (.inl ⟨h, rfl⟩)⟩,
          ⟨x, hx, .inr (.inr ⟨hx, h, rfl⟩)⟩]
    · intro x _ y _ z _
      have hne : β ∉ ZFSet.omega := fun h ↦ ZFSet.mem_irrefl β (hWsub h)
      have hne' := ZFSet.mem_irrefl β
      grind only
    · rintro x - x' - y - (⟨rfl, rfl⟩ | ⟨hx, rfl⟩ | ⟨-, hx, rfl⟩)
        (⟨rfl, h⟩ | ⟨hx', h⟩ | ⟨-, hx', h⟩)
      · rfl
      · exact (ZFSet.notMem_empty _ (h ▸ ZFSet.mem_insert x' x')).elim
      · exact (hx' (h ▸ ZFSet.omega_zero)).elim
      · exact (ZFSet.notMem_empty _ (h ▸ ZFSet.mem_insert x x)).elim
      · exact insert_self_inj h
      · exact (hx' (h ▸ ZFSet.omega_succ hx)).elim
      · exact (hx (h ▸ ZFSet.omega_zero)).elim
      · exact (hx (h ▸ ZFSet.omega_succ hx')).elim
      · exact h
  · exfalso
    rcases ZFSet.mem_insert_iff.mp hgt with rfl | hκβ
    · exact ZFSet.mem_irrefl _ hβ
    · exact ZFSet.mem_irrefl _ (hκ.1.isTransitive.mem_trans hκβ hβ)

/-! ### Characterization of the cardinal successor -/

/-- Uniqueness characterization of `cardSuccIn M a`: the unique ordinal `κ` that does not inject
into `a` in `M`, while every `α ∈ κ` injects into `a` in `M`. -/
theorem eq_cardSuccIn_of_char {a κ : ZFSet.{u}} (ha : a ∈ M) (hκOrd : ZFSet.IsOrdinal κ)
    (hno : ¬ HasInjectionIn M κ a) (hmem : ∀ α ∈ κ, HasInjectionIn M α a) :
    κ = cardSuccIn M a := by
  rcases ZFSet.IsOrdinal.mem_trichotomous hκOrd (isOrdinal_cardSuccIn ha) with hlt | heq | hgt
  · exact (hno (hasInjectionIn_of_mem_cardSuccIn ha hlt)).elim
  · exact heq
  · exact (not_hasInjectionIn_cardSuccIn ha (hmem _ hgt)).elim

/-- If `a` injects into `b`, then the cardinal successor of `a` is at most that of `b`. -/
theorem cardSuccIn_subset_of_hasInjectionIn {a b : ZFSet.{u}} (ha : a ∈ M) (hb : b ∈ M)
    (h : HasInjectionIn M a b) : cardSuccIn M a ⊆ cardSuccIn M b := fun α hα ↦ by
  have hαM := TransitiveModel.trans (cardSuccIn_mem ha) hα
  exact (mem_cardSuccIn_iff hb hαM ((isOrdinal_cardSuccIn ha).mem hα)).mpr
    (hasInjectionIn_trans hαM ha hb (hasInjectionIn_of_mem_cardSuccIn ha hα) h)

/-- A cardinal which is less than the cardinal successor of the ordinal `a` is at most `a`. -/
theorem IsCardinalIn.subset_of_mem_cardSuccIn {a κ : ZFSet.{u}} (hκ : IsCardinalIn M κ) (ha : a ∈ M)
    (hao : ZFSet.IsOrdinal a) (h : κ ∈ cardSuccIn M a) : κ ⊆ a := by
  rcases hκ.1.mem_trichotomous hao with h' | rfl | h'
  exacts [hao.isTransitive _ h', subset_rfl,
    (hκ.2 a h' (hasInjectionIn_of_mem_cardSuccIn ha h)).elim]

/-- The cardinal successor of a member of a cardinal is at most this cardinal. -/
theorem IsCardinalIn.cardSuccIn_subset {a κ : ZFSet.{u}} (hκ : IsCardinalIn M κ) (hκM : κ ∈ M)
    (h : a ∈ κ) : cardSuccIn M a ⊆ κ := by
  have ha := TransitiveModel.trans hκM h
  rcases (isOrdinal_cardSuccIn ha).mem_trichotomous hκ.1 with h' | h' | h'
  exacts [hκ.1.isTransitive _ h', h' ▸ subset_rfl,
    (hκ.2 a h (hasInjectionIn_of_mem_cardSuccIn ha h')).elim]

/-- The cardinal successor in a larger model is at least the one in the smaller model. -/
theorem cardSuccIn_subset_of_subset {N : Set ZFSet.{u}} [TransitiveZF N] (hMN : M ⊆ N)
    {κ : ZFSet.{u}} (hκ : κ ∈ M) : cardSuccIn M κ ⊆ cardSuccIn N κ := fun α hα ↦ by
  have hαM := TransitiveModel.trans (cardSuccIn_mem hκ) hα
  exact (mem_cardSuccIn_iff (hMN hκ) (hMN hαM) ((isOrdinal_cardSuccIn hκ).mem hα)).mpr
    ((hasInjectionIn_of_mem_cardSuccIn hκ hα).mono hMN)

/-- Let `M ⊆ N`. If the cardinal successor of `a` in `M` does not inject into `a` in `N`, then it is
the cardinal successor of `a` in `N`. -/
theorem cardSuccIn_eq_of_subset {N : Set ZFSet.{u}} [TransitiveZF N] (hMN : M ⊆ N)
    {a : ZFSet.{u}} (ha : a ∈ M) (h : ¬ HasInjectionIn N (cardSuccIn M a) a) :
    cardSuccIn N a = cardSuccIn M a :=
  (eq_cardSuccIn_of_char (hMN ha) (isOrdinal_cardSuccIn ha) h fun _ hα ↦
    (hasInjectionIn_of_mem_cardSuccIn ha hα).mono hMN).symm

end TopologyByExample.Forcing
