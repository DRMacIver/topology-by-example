/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Combinatorics.DeltaSystemFunction
public import TopologyByExample.Forcing.Iteration.FiniteSupport.Stage
public import TopologyByExample.Forcing.Preservation.ProductCCC
import TopologyByExample.Forcing.Internal.Selector

/-!
# Common extensions of conditions of a finite support iteration

Two conditions of a successor stage have a common extension if their restrictions have one that
forces the last coordinates to be compatible. Two conditions of a limit stage are compatible if
their restrictions to a stage `β` are, where `β` contains all coordinates that belong to both
supports. With the `Δ`-system lemma it follows that the countable chain condition is preserved at
limit stages.

* `FSFrame.insert_spec`: the extension of a condition of a stage by one more coordinate.
* `FSFrame.compat_succ`: compatibility of two conditions of a successor stage.
* `FSFrame.compat_limit`: compatibility of two conditions of a limit stage.
* `FSFrame.prod_ccc_limit`: the countable chain condition at limit stages, for the product of the
  iteration with a poset of the ground model.

This file was written by Gemini (Google's AI model) and Claude (Anthropic's AI model) working under
the direction of David R. MacIver.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing

open TransitiveModel

namespace FSFrame

section

variable {M : Set ZFSet.{u}} [TransitiveModel M] (I : FSFrame M)

/-- A condition is extended at the last coordinate of a successor stage by a value that is forced
to be strong enough. -/
theorem insert_spec {book β u ζ : ZFSet.{u}} (hβ2 : β ∈ I.L)
    (hu : u ∈ I.conds β) (hζ1 : ζ ∈ I.W) :
    let w := insert (ZFSet.pair β ζ) u
    w ∈ I.conds (insert β β) ∧ restrict w β = u ∧ ∀ p ∈ I.conds (insert β β),
      ZFSet.pair u (restrict p β) ∈ I.le book β →
      (I.Good β (I.le book β) (apply book β) → β ∈ dom p →
        FSNameMem (I.conds β) (I.le book β) (apply book β) u ζ (apply p β)) →
      ZFSet.pair w p ∈ I.le book (insert β β) := by
  intro w
  have hβM : β ∈ M := TransitiveModel.trans I.L_mem hβ2
  have hInsM : insert β β ∈ M := TransitiveModel.insert_mem hβM hβM
  have hβSubIns : β ⊆ insert β β := fun γ hγ => ZFSet.mem_insert_of_mem _ hγ
  have h1M : I.W ∈ M := I.W_mem
  obtain ⟨huM, huSub, huFn, huFin⟩ := (I.mem_conds hβM).mp hu
  have hβNotDomU : β ∉ dom u := fun h =>
    ZFSet.mem_irrefl β ((ZFSet.pair_mem_prod.mp (huSub (mem_dom.mp h).choose_spec)).1)
  have hwM : w ∈ M := TransitiveModel.insert_mem
    (TransitiveModel.pair_mem hβM (TransitiveModel.trans h1M hζ1)) huM
  have hwP : w ∈ I.conds (insert β β) := by
    refine (I.mem_conds hInsM).mpr ⟨hwM, fun z hz => ?_, ⟨fun z hz => ?_, fun γ ξ₁ ξ₂ h1 h2 => ?_⟩,
      ?_⟩
    · rcases ZFSet.mem_insert_iff.mp hz with rfl | hzu
      · exact ZFSet.pair_mem_prod.mpr ⟨ZFSet.mem_insert _ _, hζ1⟩
      · obtain ⟨γ, hγ, ξ, hξ, rfl⟩ := ZFSet.mem_prod.mp (huSub hzu)
        exact ZFSet.pair_mem_prod.mpr ⟨ZFSet.mem_insert_of_mem _ hγ, hξ⟩
    · rcases ZFSet.mem_insert_iff.mp hz with rfl | hzu
      · exact ⟨β, ζ, rfl⟩
      · exact huFn.1 z hzu
    · rcases ZFSet.mem_insert_iff.mp h1 with h1' | h1u <;>
        rcases ZFSet.mem_insert_iff.mp h2 with h2' | h2u
      · exact (ZFSet.pair_inj.mp (h1'.trans h2'.symm)).2
      · obtain ⟨rfl, _⟩ := ZFSet.pair_inj.mp h1'; exact (hβNotDomU (mem_dom.mpr ⟨ξ₂, h2u⟩)).elim
      · obtain ⟨rfl, _⟩ := ZFSet.pair_inj.mp h2'; exact (hβNotDomU (mem_dom.mpr ⟨ξ₁, h1u⟩)).elim
      · exact huFn.2 γ ξ₁ ξ₂ h1u h2u
    · have hDomW : dom w = insert β (dom u) := by
        ext γ; simp only [w, mem_dom, ZFSet.mem_insert_iff, ZFSet.pair_inj]
        constructor
        · rintro ⟨ξ, ⟨rfl, _⟩ | hzu⟩
          · exact Or.inl rfl
          · exact Or.inr ⟨ξ, hzu⟩
        · rintro (rfl | ⟨ξ, hzu⟩)
          · exact ⟨ζ, Or.inl ⟨rfl, rfl⟩⟩
          · exact ⟨ξ, Or.inr hzu⟩
      rw [hDomW]; exact isFiniteIn_insert hβM (dom_mem huM) huFin
  have hwRes : restrict w β = u := by
    ext z; rw [mem_restrict]; constructor
    · rintro ⟨hzw, γ, hγβ, ξ, rfl⟩
      rcases ZFSet.mem_insert_iff.mp hzw with hEq | hzu
      · obtain ⟨rfl, _⟩ := ZFSet.pair_inj.mp hEq; exact (ZFSet.mem_irrefl _ hγβ).elim
      · exact hzu
    · intro hzu
      obtain ⟨γ, hγβ, ξ, _, rfl⟩ := ZFSet.mem_prod.mp (huSub hzu)
      exact ⟨ZFSet.mem_insert_of_mem _ hzu, γ, hγβ, ξ, rfl⟩
  have hwAppβ : apply w β = ζ :=
    apply_eq_of_mem ((I.mem_conds hInsM).mp hwP).2.2.1 (ZFSet.mem_insert _ _)
  have hβSub : β ⊆ I.L := I.L_ord.isTransitive _ hβ2
  have hInsSub : insert β β ⊆ I.L := fun x hx =>
    (ZFSet.mem_insert_iff.mp hx).elim (· ▸ hβ2) (fun h => hβSub h)
  have hwLe : ∀ p ∈ I.conds (insert β β),
      ZFSet.pair u (restrict p β) ∈ I.le book β →
      (I.Good β (I.le book β) (apply book β) → β ∈ dom p →
        FSNameMem (I.conds β) (I.le book β) (apply book β) u ζ (apply p β)) →
      ZFSet.pair w p ∈ I.le book (insert β β) := by
    intro p hpP hup hGoodβ
    rw [I.mem_le_iff hInsSub hInsM]
    refine ⟨hwP, hpP, fun γ hγp => ?_, fun γ hγp hGoodγ => ?_⟩
    · have hγIns : γ ∈ insert β β :=
        (ZFSet.pair_mem_prod.mp (((I.mem_conds hInsM).mp hpP).2.1 (mem_dom.mp hγp).choose_spec)).1
      rcases ZFSet.mem_insert_iff.mp hγIns with rfl | hγβ
      · exact mem_dom.mpr ⟨ζ, ZFSet.mem_insert _ _⟩
      · have hγRes : γ ∈ dom (restrict p β) := by
          obtain ⟨ξ, hγξ⟩ := mem_dom.mp hγp
          exact mem_dom.mpr ⟨ξ, mem_restrict.mpr ⟨hγξ, γ, hγβ, ξ, rfl⟩⟩
        have hγU := ((I.mem_le_iff hβSub hβM).mp hup).2.2.1 hγRes
        obtain ⟨ξ, hγξ⟩ := mem_dom.mp hγU
        exact mem_dom.mpr ⟨ξ, ZFSet.mem_insert_of_mem _ hγξ⟩
    · have hγIns : γ ∈ insert β β :=
        (ZFSet.pair_mem_prod.mp (((I.mem_conds hInsM).mp hpP).2.1 (mem_dom.mp hγp).choose_spec)).1
      rcases ZFSet.mem_insert_iff.mp hγIns with rfl | hγβ
      · rw [hwRes, hwAppβ]; exact hGoodβ hGoodγ hγp
      · have hγSubβ : γ ⊆ β := (I.L_ord.mem hβ2).isTransitive _ hγβ
        have hResW : restrict w γ = restrict u γ := by
          rw [← restrict_restrict_of_subset hγSubβ, hwRes]
        have hResP : restrict p γ = restrict (restrict p β) γ :=
          (restrict_restrict_of_subset hγSubβ).symm
        have hAppW : apply w γ = apply u γ := by
          have hγRes : γ ∈ dom (restrict p β) := by
            obtain ⟨ξ, hγξ⟩ := mem_dom.mp hγp
            exact mem_dom.mpr ⟨ξ, mem_restrict.mpr ⟨hγξ, γ, hγβ, ξ, rfl⟩⟩
          have hγU := ((I.mem_le_iff hβSub hβM).mp hup).2.2.1 hγRes
          obtain ⟨ξ, hγξ⟩ := mem_dom.mp hγU
          rw [apply_eq_of_mem ((I.mem_conds hInsM).mp hwP).2.2.1 (ZFSet.mem_insert_of_mem _ hγξ),
            apply_eq_of_mem huFn hγξ]
        have hAppP : apply p γ = apply (restrict p β) γ := by
          obtain ⟨ξ, hγξ⟩ := mem_dom.mp hγp
          have hpFn := ((I.mem_conds hInsM).mp hpP).2.2.1
          rw [apply_eq_of_mem hpFn hγξ, apply_eq_of_mem
            ((I.mem_conds hβM).mp (I.restrict_mem_conds hInsM hβM hβSubIns hpP)).2.2.1
            (mem_restrict.mpr ⟨hγξ, γ, hγβ, ξ, rfl⟩)]
        have hγRes : γ ∈ dom (restrict p β) := by
          obtain ⟨ξ, hγξ⟩ := mem_dom.mp hγp
          exact mem_dom.mpr ⟨ξ, mem_restrict.mpr ⟨hγξ, γ, hγβ, ξ, rfl⟩⟩
        rw [hResW, hAppW, hAppP]
        exact ((I.mem_le_iff hβSub hβM).mp hup).2.2.2 γ hγRes hGoodγ
  exact ⟨hwP, hwRes, hwLe⟩

/-- Helper: amalgamation of two `fsIterPoset` conditions `p₁, p₂ ∈ P_{β+1}` given
`u ≤_β p₁ ↾ β, p₂ ↾ β`
and `ζ ∈ ω₁` with `FSNameMem ... u ζ p₁(β)` and `FSNameMem ... u ζ p₂(β)` (or `¬ Good`). -/
theorem compat_succ
    {book β p₁ p₂ u ζ : ZFSet.{u}} (hBookM : book ∈ M)
    (hBookFunc : ZFSet.IsFunc I.L (I.names) book)
    (hβ2 : β ∈ I.L)
    (hβIns : insert β β ∈ insert I.L I.L)
    (hp₁ : p₁ ∈ I.conds (insert β β)) (hp₂ : p₂ ∈ I.conds (insert β β))
    (hu : u ∈ I.conds β)
    (hup₁ : (I.poset book hBookM hBookFunc β (ZFSet.mem_insert_of_mem _ hβ2)).Le u
      (restrict p₁ β))
    (hup₂ : (I.poset book hBookM hBookFunc β (ZFSet.mem_insert_of_mem _ hβ2)).Le u
      (restrict p₂ β))
    (hζ1 : ζ ∈ I.W)
    (hβGood : I.Good β (I.le book β) (apply book β) →
      (β ∈ dom p₁ → FSNameMem (I.conds β) (I.le book β) (apply book β) u ζ (apply p₁ β)) ∧
      (β ∈ dom p₂ → FSNameMem (I.conds β) (I.le book β) (apply book β) u ζ (apply p₂ β))) :
    (I.poset book hBookM hBookFunc (insert β β) hβIns).Compat p₁ p₂ :=
  have ⟨hw, _, h⟩ := I.insert_spec hβ2 hu hζ1
  ⟨_, hw, h p₁ hp₁ hup₁ fun hg ↦ (hβGood hg).1, h p₂ hp₂ hup₂ fun hg ↦ (hβGood hg).2⟩

/-- Helper: amalgamation of two `fsIterPoset` conditions `p₁, p₂ ∈ P_α` whose domains agree only
below `β ∈ α`, given `u ≤_β p₁ ↾ β, p₂ ↾ β`. -/
theorem compat_limit
    {book α β p₁ p₂ u : ZFSet.{u}} (hBookM : book ∈ M)
    (hBookFunc : ZFSet.IsFunc I.L (I.names) book)
    (hα : α ∈ insert I.L I.L) (hβα : β ∈ α)
    (hp₁ : p₁ ∈ I.conds α) (hp₂ : p₂ ∈ I.conds α)
    (hDisj : dom p₁ ∩ dom p₂ ⊆ β)
    (hu : u ∈ I.conds β)
    (hβIns : β ∈ insert I.L I.L)
    (hup₁ : (I.poset book hBookM hBookFunc β hβIns).Le u (restrict p₁ β))
    (hup₂ : (I.poset book hBookM hBookFunc β hβIns).Le u (restrict p₂ β)) :
    (I.poset book hBookM hBookFunc α hα).Compat p₁ p₂ := by
  have hω2Ord : ZFSet.IsOrdinal I.L := I.L_ord
  have hαM : α ∈ M := by
    rcases ZFSet.mem_insert_iff.mp hα with rfl | h
    · exact I.L_mem
    · exact TransitiveModel.trans I.L_mem h
  have hαOrd : ZFSet.IsOrdinal α := by
    rcases ZFSet.mem_insert_iff.mp hα with rfl | h
    · exact hω2Ord
    · exact hω2Ord.mem h
  have hβM : β ∈ M := TransitiveModel.trans hαM hβα
  have hβSubα : β ⊆ α := hαOrd.isTransitive _ hβα
  let r₁ := p₁ \ restrict p₁ β
  let r₂ := p₂ \ restrict p₂ β
  let w := u ∪ (r₁ ∪ r₂)
  obtain ⟨hp₁M, hp₁Sub, hp₁Fn, hp₁Fin⟩ := (I.mem_conds hαM).mp hp₁
  obtain ⟨hp₂M, hp₂Sub, hp₂Fn, hp₂Fin⟩ := (I.mem_conds hαM).mp hp₂
  obtain ⟨huM, huSub, huFn, huFin⟩ := (I.mem_conds hβM).mp hu
  have hr₁M : r₁ ∈ M := TransitiveModel.sdiff_mem hp₁M (restrict_mem hp₁M hβM)
  have hr₂M : r₂ ∈ M := TransitiveModel.sdiff_mem hp₂M (restrict_mem hp₂M hβM)
  have hwM : w ∈ M := TransitiveModel.union_mem huM (TransitiveModel.union_mem hr₁M hr₂M)
  have hNotβ₁ : ∀ γ ξ, ZFSet.pair γ ξ ∈ r₁ → γ ∉ β := fun γ ξ h hγβ =>
    (ZFSet.mem_sdiff.mp h).2 (mem_restrict.mpr ⟨(ZFSet.mem_sdiff.mp h).1, γ, hγβ, ξ, rfl⟩)
  have hNotβ₂ : ∀ γ ξ, ZFSet.pair γ ξ ∈ r₂ → γ ∉ β := fun γ ξ h hγβ =>
    (ZFSet.mem_sdiff.mp h).2 (mem_restrict.mpr ⟨(ZFSet.mem_sdiff.mp h).1, γ, hγβ, ξ, rfl⟩)
  have hwP : w ∈ I.conds α := by
    refine (I.mem_conds hαM).mpr ⟨hwM, fun z hz => ?_, ⟨fun z hz => ?_, fun γ ξ₁ ξ₂ h1 h2 => ?_⟩,
      ?_⟩
    · rcases ZFSet.mem_union.mp hz with h | h
      · obtain ⟨γ, hγ, ξ, hξ, rfl⟩ := ZFSet.mem_prod.mp (huSub h)
        exact ZFSet.pair_mem_prod.mpr ⟨hβSubα hγ, hξ⟩
      · rcases ZFSet.mem_union.mp h with h1 | h2
        · exact hp₁Sub (ZFSet.mem_sdiff.mp h1).1
        · exact hp₂Sub (ZFSet.mem_sdiff.mp h2).1
    · rcases ZFSet.mem_union.mp hz with h | h
      · exact huFn.1 z h
      · rcases ZFSet.mem_union.mp h with h1 | h2
        · exact hp₁Fn.1 z (ZFSet.mem_sdiff.mp h1).1
        · exact hp₂Fn.1 z (ZFSet.mem_sdiff.mp h2).1
    · rcases ZFSet.mem_union.mp h1 with h1 | h1 <;> rcases ZFSet.mem_union.mp h2 with h2 | h2
      · exact huFn.2 γ ξ₁ ξ₂ h1 h2
      · have hγβ := (ZFSet.pair_mem_prod.mp (huSub h1)).1
        rcases ZFSet.mem_union.mp h2 with h2 | h2
        · exact (hNotβ₁ γ ξ₂ h2 hγβ).elim
        · exact (hNotβ₂ γ ξ₂ h2 hγβ).elim
      · have hγβ := (ZFSet.pair_mem_prod.mp (huSub h2)).1
        rcases ZFSet.mem_union.mp h1 with h1 | h1
        · exact (hNotβ₁ γ ξ₁ h1 hγβ).elim
        · exact (hNotβ₂ γ ξ₁ h1 hγβ).elim
      · rcases ZFSet.mem_union.mp h1 with h1 | h1 <;> rcases ZFSet.mem_union.mp h2 with h2 | h2
        · exact hp₁Fn.2 γ ξ₁ ξ₂ (ZFSet.mem_sdiff.mp h1).1 (ZFSet.mem_sdiff.mp h2).1
        · exact (hNotβ₁ γ ξ₁ h1 (hDisj (ZFSet.mem_inter.mpr
            ⟨mem_dom.mpr ⟨ξ₁, (ZFSet.mem_sdiff.mp h1).1⟩, mem_dom.mpr ⟨ξ₂,
              (ZFSet.mem_sdiff.mp h2).1⟩⟩))).elim
        · exact (hNotβ₂ γ ξ₁ h1 (hDisj (ZFSet.mem_inter.mpr
            ⟨mem_dom.mpr ⟨ξ₂, (ZFSet.mem_sdiff.mp h2).1⟩, mem_dom.mpr ⟨ξ₁,
              (ZFSet.mem_sdiff.mp h1).1⟩⟩))).elim
        · exact hp₂Fn.2 γ ξ₁ ξ₂ (ZFSet.mem_sdiff.mp h1).1 (ZFSet.mem_sdiff.mp h2).1
    · have hDomSub : dom w ⊆ dom u ∪ (dom p₁ ∪ dom p₂) := fun γ hγ => by
        obtain ⟨ξ, hγξ⟩ := mem_dom.mp hγ
        rcases ZFSet.mem_union.mp hγξ with h | h
        · exact ZFSet.mem_union.mpr (Or.inl (mem_dom.mpr ⟨ξ, h⟩))
        · rcases ZFSet.mem_union.mp h with h1 | h2
          · exact ZFSet.mem_union.mpr (Or.inr (ZFSet.mem_union.mpr (Or.inl (mem_dom.mpr ⟨ξ,
              (ZFSet.mem_sdiff.mp h1).1⟩))))
          · exact ZFSet.mem_union.mpr (Or.inr (ZFSet.mem_union.mpr (Or.inr (mem_dom.mpr ⟨ξ,
              (ZFSet.mem_sdiff.mp h2).1⟩))))
      exact isFiniteIn_of_subset (dom_mem hwM)
        (TransitiveModel.union_mem (dom_mem huM) (TransitiveModel.union_mem (dom_mem hp₁M)
          (dom_mem hp₂M)))
        hDomSub (isFiniteIn_union (dom_mem huM) (TransitiveModel.union_mem (dom_mem hp₁M)
          (dom_mem hp₂M))
          huFin (isFiniteIn_union (dom_mem hp₁M) (dom_mem hp₂M) hp₁Fin hp₂Fin))
  have hwResβ : restrict w β = u := by
    ext z; rw [mem_restrict]; constructor
    · rintro ⟨hzw, γ, hγβ, ξ, rfl⟩
      rcases ZFSet.mem_union.mp hzw with h | h
      · exact h
      · rcases ZFSet.mem_union.mp h with h1 | h2
        · exact (hNotβ₁ γ ξ h1 hγβ).elim
        · exact (hNotβ₂ γ ξ h2 hγβ).elim
    · intro hzu
      obtain ⟨γ, hγβ, ξ, _, rfl⟩ := ZFSet.mem_prod.mp (huSub hzu)
      exact ⟨ZFSet.mem_union.mpr (Or.inl hzu), γ, hγβ, ξ, rfl⟩
  -- Show `w ≤_α p₁` and `w ≤_α p₂`!
  have hwLe : ∀ (p : ZFSet.{u}) (hp : p ∈ I.conds α),
      (I.poset book hBookM hBookFunc β hβIns).Le u (restrict p β) →
      (p \ restrict p β ⊆ w) →
      (I.poset book hBookM hBookFunc α hα).Le w p := by
    intro p hp hup hTail
    have hαSub : α ⊆ I.L := by
      rcases ZFSet.mem_insert_iff.mp hα with rfl | h
      · exact fun _ hx => hx
      · exact hω2Ord.isTransitive _ h
    have hβSub : β ⊆ I.L := fun x hx => hαSub (hβSubα hx)
    change ZFSet.pair w p ∈ I.le book α
    rw [I.mem_le_iff hαSub hαM]
    obtain ⟨_, hpSub, hpFn, _⟩ := (I.mem_conds hαM).mp hp
    have hwFn := ((I.mem_conds hαM).mp hwP).2.2.1
    refine ⟨hwP, hp, fun γ hγp => ?_, fun γ hγp hGoodγ => ?_⟩
    · obtain ⟨ξ, hγξ⟩ := mem_dom.mp hγp
      by_cases hγβ : γ ∈ β
      · have hγU := ((I.mem_le_iff hβSub hβM).mp hup).2.2.1
          (mem_dom.mpr ⟨ξ, mem_restrict.mpr ⟨hγξ, γ, hγβ, ξ, rfl⟩⟩)
        obtain ⟨η, hγη⟩ := mem_dom.mp hγU
        exact mem_dom.mpr ⟨η, ZFSet.mem_union.mpr (Or.inl hγη)⟩
      · exact mem_dom.mpr ⟨ξ, hTail (ZFSet.mem_sdiff.mpr ⟨hγξ, fun h => by
          obtain ⟨_, γ', hγ'β, _, hE⟩ := mem_restrict.mp h
          exact hγβ ((ZFSet.pair_inj.mp hE).1 ▸ hγ'β)⟩)⟩
    · obtain ⟨ξ, hγξ⟩ := mem_dom.mp hγp
      have hγα : γ ∈ α := (ZFSet.pair_mem_prod.mp (hpSub hγξ)).1
      by_cases hγβ : γ ∈ β
      · have hγSubβ : γ ⊆ β := (hαOrd.mem hβα).isTransitive _ hγβ
        have hResW : restrict w γ = restrict u γ := by
          rw [← restrict_restrict_of_subset hγSubβ, hwResβ]
        have hγRes : γ ∈ dom (restrict p β) := mem_dom.mpr ⟨ξ, mem_restrict.mpr ⟨hγξ, γ, hγβ, ξ,
          rfl⟩⟩
        have hγU := ((I.mem_le_iff hβSub hβM).mp hup).2.2.1 hγRes
        obtain ⟨η, hγη⟩ := mem_dom.mp hγU
        have hAppW : apply w γ = apply u γ := by
          rw [apply_eq_of_mem hwFn (ZFSet.mem_union.mpr (Or.inl hγη)), apply_eq_of_mem huFn hγη]
        have hAppP : apply p γ = apply (restrict p β) γ := by
          rw [apply_eq_of_mem hpFn hγξ,
            apply_eq_of_mem ((I.mem_conds hβM).mp (I.restrict_mem_conds hαM hβM hβSubα hp)).2.2.1
              (mem_restrict.mpr ⟨hγξ, γ, hγβ, ξ, rfl⟩)]
        rw [hResW, hAppW, hAppP]
        exact ((I.mem_le_iff hβSub hβM).mp hup).2.2.2 γ hγRes hGoodγ
      · -- For `γ ∉ β`, `w(γ) = p(γ)` (reflexivity of the preorder at stage `γ`!)
        have hγξW : ZFSet.pair γ ξ ∈ w := hTail (ZFSet.mem_sdiff.mpr ⟨hγξ, fun h => by
          obtain ⟨_, γ', hγ'β, _, hE⟩ := mem_restrict.mp h
          exact hγβ ((ZFSet.pair_inj.mp hE).1 ▸ hγ'β)⟩)
        have hAppEq : apply w γ = apply p γ := by
          rw [apply_eq_of_mem hwFn hγξW, apply_eq_of_mem hpFn hγξ]
        have hξ1 : apply p γ ∈ I.W := by
          rw [apply_eq_of_mem hpFn hγξ]; exact (ZFSet.pair_mem_prod.mp (hpSub hγξ)).2
        rw [hAppEq]
        have hγM : γ ∈ M := TransitiveModel.trans hαM hγα
        have hγSubα : γ ⊆ α := hαOrd.isTransitive _ hγα
        have hγIns : γ ∈ insert I.L I.L := by
          rcases ZFSet.mem_insert_iff.mp hα with rfl | h
          · exact ZFSet.mem_insert_of_mem _ hγα
          · exact ZFSet.mem_insert_of_mem _ (hω2Ord.isTransitive _ h hγα)
        have hRefl := (I.good_preorder hGoodγ).1 (apply p γ) hξ1
        have hResMem := I.restrict_mem_conds hαM hγM hγSubα hwP
        have hLeOne : ZFSet.pair (restrict w γ) ∅ ∈ I.le book γ :=
          (I.poset book hBookM hBookFunc γ hγIns).le_one _ hResMem
        exact fsNameMem_of_le (I.le_preorder_and_restrict (book := book) γ hγIns).2.1
          hLeOne hRefl
  exact ⟨w, hwP, hwLe p₁ hp₁ hup₁ (fun z hz =>
    ZFSet.mem_union.mpr (Or.inr (ZFSet.mem_union.mpr (Or.inl hz)))),
    hwLe p₂ hp₂ hup₂ (fun z hz => ZFSet.mem_union.mpr (Or.inr (ZFSet.mem_union.mpr (Or.inr hz))))⟩

/-- The limit step for the chain condition of the product. -/
theorem prod_ccc_limit
    {book α : ZFSet.{u}} (Tpos : ForcingPoset M)
    (hBookM : book ∈ M) (hBookFunc : ZFSet.IsFunc I.L (I.names) book)
    (hα : α ∈ insert I.L I.L) (hαNe : α ≠ ∅)
    (hαLim : ∀ β ∈ α, insert β β ∈ α)
    (hIH : ∀ β (hβα : β ∈ α), HasCCC M
      (b3ProdPoset (I.poset book hBookM hBookFunc β
        (ZFSet.mem_insert_of_mem _ (by
          rcases ZFSet.mem_insert_iff.mp hα with rfl | h
          · exact hβα
          · exact I.L_ord.isTransitive _ h hβα))) Tpos)) :
    HasCCC M (b3ProdPoset (I.poset book hBookM hBookFunc α hα) Tpos) := by
  let Pα := I.poset book hBookM hBookFunc α hα
  let Prodα := b3ProdPoset Pα Tpos
  have hω2Ord : ZFSet.IsOrdinal I.L := I.L_ord
  have hαM : α ∈ M := by
    rcases ZFSet.mem_insert_iff.mp hα with rfl | h
    · exact I.L_mem
    · exact TransitiveModel.trans I.L_mem h
  have hαOrd : ZFSet.IsOrdinal α := by
    rcases ZFSet.mem_insert_iff.mp hα with rfl | h
    · exact hω2Ord
    · exact hω2Ord.mem h
  have hαSub : α ⊆ I.L := by
    rcases ZFSet.mem_insert_iff.mp hα with rfl | h
    · exact fun _ h => h
    · exact fun γ hγ => hω2Ord.isTransitive _ h hγ
  intro A hAM hAnti
  by_contra hUnc
  -- Map each `(p, t) ∈ A` to `dom p ∈ Fin(α)`!
  let domMap := ZFSet.sep (fun z => ∃ x ∈ A, ∃ d ∈ nsvFinSubsetsIn M α, z = ZFSet.pair x d ∧
      ∃ p ∈ Pα.P, ∃ t ∈ Tpos.P, x = ZFSet.pair p t ∧ (∀ γ ∈ d, γ ∈ dom p) ∧ ∀ γ ∈ dom p, γ ∈ d)
    (ZFSet.prod A (nsvFinSubsetsIn M α))
  have hDomMapM : domMap ∈ M := by
    have hFinM := nsvFinSubsetsIn_mem (M := M) hαM
    have hRaw : PureDelta0 (fun ρ : ℕ → ZFSet.{u} =>
        ∃ x ∈ ρ 1, ∃ d ∈ ρ 2, ρ 0 = ZFSet.pair x d ∧
          ∃ p ∈ ρ 3, ∃ t ∈ ρ 4, x = ZFSet.pair p t ∧ (∀ γ ∈ d, γ ∈ dom p) ∧ ∀ γ ∈ dom p, γ ∈ d) :=
      PureDelta0.bex 1 (PureDelta0.bex 3 ((PureDelta0.isPair 1 0 2).and
        (PureDelta0.bex 5 (PureDelta0.bex 7 ((PureDelta0.isPair 1 0 3).and
          ((PureDelta0.ball 2 (PureDelta0.mem_dom 0 2)).and
           (PureDelta0.ball_dom 1 (PureDelta0.mem 0 3))))))))
    have hD1 := hRaw.toDefinable1 (M := M) [A, nsvFinSubsetsIn M α, Pα.P, Tpos.P] (fun z hz => by
      simp only [List.mem_cons, List.not_mem_nil, or_false] at hz
      rcases hz with rfl | rfl | rfl | rfl
      · exact hAM
      · exact hFinM
      · exact Pα.P_mem
      · exact Tpos.P_mem)
    exact TransitiveModel.sep_mem_of_definable (hD1.of_iff fun _ _ => by
      simp only [envCons_zero, envCons_succ, envOfList, List.getD_cons_zero, List.getD_cons_succ])
      (TransitiveModel.prod_mem hAM hFinM)
  have hDomMapFunc : ZFSet.IsFunc A (nsvFinSubsetsIn M α) domMap := by
    refine ⟨ZFSet.sep_subset, fun x hx => ?_⟩
    obtain ⟨p, hpP, t, htT, rfl⟩ := ZFSet.mem_prod.mp (hAnti.1 hx)
    obtain ⟨hpM, hpSub, _, hpFin⟩ := (I.mem_conds hαM).mp hpP
    have hdIn : dom p ∈ nsvFinSubsetsIn M α := (mem_nsvFinSubsetsIn hαM).mpr
      ⟨dom_mem hpM, fun γ hγ => (ZFSet.pair_mem_prod.mp (hpSub (mem_dom.mp hγ).choose_spec)).1,
        hpFin⟩
    refine ⟨dom p, ZFSet.mem_sep.mpr ⟨ZFSet.pair_mem_prod.mpr ⟨hx, hdIn⟩, ZFSet.pair p t, hx,
      dom p, hdIn, rfl, p, hpP, t, htT, rfl, fun _ h => h, fun _ h => h⟩, fun d' hd' => ?_⟩
    obtain ⟨_, _, _, _, _, hpq, p', _, t', _, hpt, h1, h2⟩ := ZFSet.mem_sep.mp hd'
    obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hpq; obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hpt
    exact ZFSet.ext fun γ => ⟨h1 γ, h2 γ⟩
  have hDomApp : ∀ x ∈ A, ∀ p t, x = ZFSet.pair p t → apply domMap x = dom p := by
    intro x hx p t hE
    have hPair :=
      pair_apply_mem (isFunction_of_isFunc hDomMapFunc) ((dom_eq_of_isFunc hDomMapFunc).symm ▸ hx)
    obtain ⟨_, _, _, _, _, hpq, p', _, t', _, hpt, h1, h2⟩ := ZFSet.mem_sep.mp hPair
    obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hpq; obtain ⟨rfl,
      rfl⟩ := ZFSet.pair_inj.mp (hE.symm.trans hpt)
    exact ZFSet.ext fun γ => ⟨h1 γ, h2 γ⟩
  -- Apply `exists_uncountable_delta_subset` to `domMap`!
  obtain ⟨W, hWM, hWSub, hWUnc, R, hRM, hRFin, hRSub, hDelta⟩ :=
    exists_uncountable_delta_subset hAM hαM hDomMapM hUnc hDomMapFunc
  obtain ⟨β, hβα, hRSubβ⟩ := exists_bound_finite_subset_limit hαOrd hαNe hαLim hRSub hRFin
  have hβM : β ∈ M := TransitiveModel.trans hαM hβα
  have hβSubα : β ⊆ α := hαOrd.isTransitive _ hβα
  have hβIns : β ∈ insert I.L I.L :=
    ZFSet.mem_insert_of_mem _ (by
      rcases ZFSet.mem_insert_iff.mp hα with rfl | h
      · exact hβα
      · exact hω2Ord.isTransitive _ h hβα)
  let Pβ := I.poset book hBookM hBookFunc β hβIns
  let Prodβ := b3ProdPoset Pβ Tpos
  -- Project `W` injectively to an uncountable antichain in `Prodβ` via `(p, t) ↦ (restrict p β,
  -- t)`!
  let proj := ZFSet.sep (fun z => ∃ x ∈ W, ∃ y ∈ Prodβ.P, z = ZFSet.pair x y ∧
      ∃ p ∈ Pα.P, ∃ t ∈ Tpos.P, x = ZFSet.pair p t ∧ ∃ q ∈ Pβ.P, y = ZFSet.pair q t ∧
        (∀ w ∈ q, w ∈ p ∧ ∃ γ ∈ β, ∃ η ∈ I.W, w = ZFSet.pair γ η) ∧
        (∀ w ∈ p, (∃ γ ∈ β, ∃ η ∈ I.W, w = ZFSet.pair γ η) → w ∈ q)) (ZFSet.prod W Prodβ.P)
  have hProjM : proj ∈ M := by
    have hRaw : PureDelta0 (fun ρ : ℕ → ZFSet.{u} =>
        ∃ x ∈ ρ 1, ∃ y ∈ ρ 2, ρ 0 = ZFSet.pair x y ∧
          ∃ p ∈ ρ 3, ∃ t ∈ ρ 4, x = ZFSet.pair p t ∧ ∃ q ∈ ρ 5, y = ZFSet.pair q t ∧
            (∀ w ∈ q, w ∈ p ∧ ∃ γ ∈ ρ 6, ∃ η ∈ ρ 7, w = ZFSet.pair γ η) ∧
            (∀ w ∈ p, (∃ γ ∈ ρ 6, ∃ η ∈ ρ 7, w = ZFSet.pair γ η) → w ∈ q)) :=
      PureDelta0.bex 1 (PureDelta0.bex 3 ((PureDelta0.isPair 1 0 2).and
        (PureDelta0.bex 5 (PureDelta0.bex 7 ((PureDelta0.isPair 1 0 3).and
          (PureDelta0.bex 9 ((PureDelta0.isPair 0 1 3).and
            ((PureDelta0.ball 0 ((PureDelta0.mem 0 3).and
              (PureDelta0.bex 12 (PureDelta0.bex 14 (PureDelta0.isPair 1 0 2))))).and
             (PureDelta0.ball 2 ((PureDelta0.bex 12 (PureDelta0.bex 14
               (PureDelta0.isPair 1 0 2))).imp (PureDelta0.mem 0 1)))))))))))
    have hD1 := hRaw.toDefinable1 (M := M) [W, Prodβ.P, Pα.P, Tpos.P, Pβ.P, β,
      I.W] (fun z hz => by
      simp only [List.mem_cons, List.not_mem_nil, or_false] at hz
      rcases hz with rfl | rfl | rfl | rfl | rfl | rfl | rfl
      · exact hWM
      · exact Prodβ.P_mem
      · exact Pα.P_mem
      · exact Tpos.P_mem
      · exact Pβ.P_mem
      · exact hβM
      · exact I.W_mem)
    exact TransitiveModel.sep_mem_of_definable (hD1.of_iff fun _ _ => by
      simp only [envCons_zero, envCons_succ, envOfList, List.getD_cons_zero, List.getD_cons_succ])
      (TransitiveModel.prod_mem hWM Prodβ.P_mem)
  have hProjPair : ∀ x y, ZFSet.pair x y ∈ proj ↔
      ∃ p ∈ Pα.P, ∃ t ∈ Tpos.P, x = ZFSet.pair p t ∧ x ∈ W ∧ y = ZFSet.pair (restrict p β) t := by
    intro x y; simp only [proj, ZFSet.mem_sep, ZFSet.pair_mem_prod]
    constructor
    · rintro ⟨⟨hxW, _⟩, _, _, _, _, hpq, p, hpP, t, htT, rfl, q, _, rfl, h1, h2⟩
      obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hpq
      refine ⟨p, hpP, t, htT, rfl, hxW, ?_⟩
      congr 1; ext w; constructor
      · intro hw; obtain ⟨hwp, γ, hγβ, η, _, rfl⟩ := h1 w hw; exact mem_restrict.mpr ⟨hwp, γ, hγβ,
          η, rfl⟩
      · intro hw; obtain ⟨hwp, γ, hγβ, η, rfl⟩ := mem_restrict.mp hw
        exact h2 _ hwp ⟨γ, hγβ, η, (ZFSet.pair_mem_prod.mp (((I.mem_conds hαM).mp hpP).2.1 hwp)).2,
          rfl⟩
    · rintro ⟨p, hpP, t, htT, rfl, hxW, rfl⟩
      have hqP := I.restrict_mem_conds hαM hβM hβSubα hpP
      refine ⟨⟨hxW, ZFSet.pair_mem_prod.mpr ⟨hqP, htT⟩⟩, ZFSet.pair p t, hxW,
        ZFSet.pair (restrict p β) t, ZFSet.pair_mem_prod.mpr ⟨hqP, htT⟩, rfl, p, hpP, t, htT, rfl,
        restrict p β, hqP, rfl,
        fun w hw => let ⟨hwp, γ, hγβ, η, hE⟩ := mem_restrict.mp hw
          ⟨hwp, γ, hγβ, η, (ZFSet.pair_mem_prod.mp (((I.mem_conds hαM).mp hpP).2.1 (hE ▸ hwp))).2,
            hE⟩,
        fun w hwp ⟨γ, hγβ, η, _, hE⟩ => mem_restrict.mpr ⟨hwp, γ, hγβ, η, hE⟩⟩
  have hNoComp : ∀ x₁ ∈ W, ∀ x₂ ∈ W, x₁ ≠ x₂ →
      ∀ y₁ y₂, ZFSet.pair x₁ y₁ ∈ proj → ZFSet.pair x₂ y₂ ∈ proj → ¬ Prodβ.Compat y₁ y₂ := by
    intro x₁ hx₁ x₂ hx₂ hne y₁ y₂ h1 h2 hComp
    obtain ⟨p₁, hp₁, t₁, ht₁, hE1, _, rfl⟩ := (hProjPair x₁ y₁).mp h1
    obtain ⟨p₂, hp₂, t₂, ht₂, hE2, _, rfl⟩ := (hProjPair x₂ y₂).mp h2
    obtain ⟨⟨u, huPβ, hup₁, hup₂⟩, hTComp⟩ := (b3ProdPoset_compat_iff
      (I.restrict_mem_conds hαM hβM hβSubα hp₁) ht₁
      (I.restrict_mem_conds hαM hβM hβSubα hp₂) ht₂).mp hComp
    have hDisj : dom p₁ ∩ dom p₂ ⊆ β := by
      have hEq := hDelta x₁ hx₁ x₂ hx₂ hne
      rw [hDomApp x₁ (hWSub hx₁) p₁ t₁ hE1, hDomApp x₂ (hWSub hx₂) p₂ t₂ hE2] at hEq
      exact hEq.symm ▸ hRSubβ
    have hPComp :=
      I.compat_limit hBookM hBookFunc hα hβα hp₁ hp₂ hDisj huPβ hβIns hup₁ hup₂
    exact hAnti.2 x₁ (hWSub hx₁) x₂ (hWSub hx₂) hne
      (hE1.symm ▸ hE2.symm ▸ (b3ProdPoset_compat_iff hp₁ ht₁ hp₂ ht₂).mpr ⟨hPComp, hTComp⟩)
  let B := ran proj
  have hBM : B ∈ M := ran_mem hProjM
  have hBAnti : Prodβ.IsAntichain B := by
    refine ⟨fun y hy => by
      obtain ⟨x, hxy⟩ := mem_ran.mp hy; exact (ZFSet.pair_mem_prod.mp (ZFSet.sep_subset hxy)).2,
      fun y₁ hy₁ y₂ hy₂ hne => ?_⟩
    obtain ⟨x₁, h1⟩ := mem_ran.mp hy₁; obtain ⟨x₂, h2⟩ := mem_ran.mp hy₂
    have hx₁ := (ZFSet.pair_mem_prod.mp (ZFSet.sep_subset h1)).1
    have hx₂ := (ZFSet.pair_mem_prod.mp (ZFSet.sep_subset h2)).1
    have hxne : x₁ ≠ x₂ := fun h => by
      subst h
      obtain ⟨p, _, t, _, hE1, _, rfl⟩ := (hProjPair _ _).mp h1
      obtain ⟨p', _, t', _, hE2, _, rfl⟩ := (hProjPair _ _).mp h2
      obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp (hE1.symm.trans hE2)
      exact hne rfl
    exact hNoComp x₁ hx₁ x₂ hx₂ hxne y₁ y₂ h1 h2
  have hWInjB : HasInjectionIn M W B := by
    refine ⟨proj, hProjM, ⟨fun z hz => by
      obtain ⟨x, hx, y, _, rfl⟩ := ZFSet.mem_prod.mp (ZFSet.sep_subset hz)
      exact ZFSet.pair_mem_prod.mpr ⟨hx, mem_ran.mpr ⟨x, hz⟩⟩, fun x hx => by
      obtain ⟨p, hpP, t, htT, rfl⟩ := ZFSet.mem_prod.mp (hAnti.1 (hWSub hx))
      refine ⟨ZFSet.pair (restrict p β) t, (hProjPair _ _).mpr ⟨p, hpP, t, htT, rfl, hx, rfl⟩,
        fun y' hy' => ?_⟩
      obtain ⟨p', _, t', _, hE, _, rfl⟩ := (hProjPair _ _).mp hy'
      obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hE; rfl⟩, fun x₁ hx₁ x₂ hx₂ y _ h1 h2 => ?_⟩
    by_contra hne
    have hyP := (ZFSet.pair_mem_prod.mp (ZFSet.sep_subset h1)).2
    exact hNoComp x₁ hx₁ x₂ hx₂ hne y y h1 h2 ⟨y, hyP, Prodβ.le_refl y hyP, Prodβ.le_refl y hyP⟩
  exact hWUnc (isCountableIn_of_hasInjectionIn hWM hBM hWInjB (hIH β hβα B hBM hBAnti))

end

end FSFrame

end TopologyByExample.Forcing
