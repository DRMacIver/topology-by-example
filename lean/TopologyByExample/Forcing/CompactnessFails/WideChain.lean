/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.CompactnessFails.WideStage
public import TopologyByExample.Forcing.Examples.SigmaCentredPart2Base
import TopologyByExample.Forcing.SubOstaszewski.Iteration
import TopologyByExample.Forcing.Internal.Selector
import TopologyByExample.Forcing.HechlerSplitting.TwinExtend
import TopologyByExample.Forcing.ProperTreeAxiom.Souslin
import TopologyByExample.Forcing.Examples.SuslinNSVModel
import TopologyByExample.Forcing.HechlerIteration.Preserve
import all TopologyByExample.Forcing.HechlerIteration.Preserve
import all TopologyByExample.Forcing.Examples.SigmaCentredPart2Base

/-!
# Chain conditions for finite support iterations of large posets

Let `T` be a ccc poset of the ground model. If at every stage the iterand has the countable chain
condition in the extension by the earlier stages and by `T`, then the product of the iteration with
`T` has the countable chain condition.

* `Frame.compat_succ`: compatibility of two conditions of a successor stage.
* `Frame.compat_limit`: compatibility of two conditions of a limit stage.
* `Frame.prod_ccc`: the countable chain condition of the product.
* `Frame.ccc`: the countable chain condition of the iteration.

The proofs of the amalgamation lemmas and of the limit step are adapted from
`TopologyByExample.Forcing.Examples.SigmaCentredPart2Base`, a file written by Gemini (Google's AI
model).

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing

open TransitiveModel

namespace Frame

section

variable {M : Set ZFSet.{u}} [TransitiveModel M] (I : Frame M)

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
    (I.poset book hBookM hBookFunc (insert β β) hβIns).Compat p₁ p₂ := by
  have hβM : β ∈ M := TransitiveModel.trans I.L_mem hβ2
  have hInsM : insert β β ∈ M := TransitiveModel.insert_mem hβM hβM
  have hβSubIns : β ⊆ insert β β := fun γ hγ => ZFSet.mem_insert_of_mem _ hγ
  have h1M : I.W ∈ M := I.W_mem
  let w := insert (ZFSet.pair β ζ) u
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
      (I.poset book hBookM hBookFunc β (ZFSet.mem_insert_of_mem _ hβ2)).Le u (restrict p β) →
      (I.Good β (I.le book β) (apply book β) → β ∈ dom p →
        FSNameMem (I.conds β) (I.le book β) (apply book β) u ζ (apply p β)) →
      (I.poset book hBookM hBookFunc (insert β β) hβIns).Le w p := by
    intro p hpP hup hGoodβ
    change ZFSet.pair w p ∈ I.le book (insert β β)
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
  exact ⟨w, hwP, hwLe p₁ hp₁ hup₁ (fun hG h => (hβGood hG).1 h),
    hwLe p₂ hp₂ hup₂ (fun hG h => (hβGood hG).2 h)⟩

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
        have hRefl := hGoodγ.1 (apply p γ) hξ1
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
  obtain ⟨β, hβα, hRSubβ⟩ := b3_exists_bound_fin_limit hαOrd hαNe hαLim hRM hRSub hRFin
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

/-- Every subset in `N` of `W` whose members have pairwise no common lower bound in `W` with respect
to `R` is countable in `N`. -/
def RelCCC (N : Set ZFSet.{u}) (W R : ZFSet.{u}) : Prop :=
  ∀ A ∈ N, A ⊆ W → (∀ x ∈ A, ∀ y ∈ A, x ≠ y → ¬ ∃ z ∈ W, ZFSet.pair z x ∈ R ∧
    ZFSet.pair z y ∈ R) → IsCountableIn N A

section CTM

variable {M : CTM.{u}} (I : Frame M.carrier) {book : ZFSet.{u}} (hb : book ∈ M.carrier)
  (hbf : ZFSet.IsFunc I.L I.names book)

/-- The poset before the stage `β`. -/
abbrev before {β : ZFSet.{u}} (hβ : β ∈ I.L) : ForcingPoset M.carrier :=
  I.poset book hb hbf β (ZFSet.mem_insert_of_mem _ hβ)

/-- If the name of the iterand at `β` is good, then the iterand has the countable chain condition in
the extensions by the product of the earlier part with `T`. -/
def StageCCC (T : ForcingPoset M.carrier) {β : ZFSet.{u}} (hβ : β ∈ I.L) : Prop :=
  I.Good β (I.le book β) (apply book β) →
    ∀ (H : Set ZFSet.{u}) (hH : IsGeneric (b3ProdPoset (I.before hb hbf hβ) T) H),
      RelCCC (M.extend _ hH).carrier I.W (I.eval (apply book β)
        (genericSet (I.before hb hbf hβ) {p | ∃ t ∈ T.P, ZFSet.pair p t ∈ H}))

/-- Two conditions of a successor stage are compatible if their restrictions belong to one generic
filter in whose extension the last coordinates have a common lower bound. -/
theorem compat_of_generic {β p₁ p₂ ζ : ZFSet.{u}} (hβ : β ∈ I.L)
    (hδ : insert β β ∈ insert I.L I.L) {K : Set ZFSet.{u}}
    (hK : IsGeneric (I.before hb hbf hβ) K)
    (hp₁ : p₁ ∈ I.conds (insert β β)) (hp₂ : p₂ ∈ I.conds (insert β β))
    (h₁ : restrict p₁ β ∈ K) (h₂ : restrict p₂ β ∈ K) (hζ : ζ ∈ I.W)
    (h : I.Good β (I.le book β) (apply book β) →
      (β ∈ dom p₁ → ∃ t ∈ apply (apply book β) (ZFSet.pair ζ (apply p₁ β)), t ∈ K) ∧
      (β ∈ dom p₂ → ∃ t ∈ apply (apply book β) (ZFSet.pair ζ (apply p₂ β)), t ∈ K)) :
    (I.poset book hb hbf (insert β β) hδ).Compat p₁ p₂ := by
  let P := I.before hb hbf hβ
  have ht {q : ZFSet.{u}} {Q : Prop} (hQ : Q → ∃ t ∈ q, t ∈ K) : ∃ t ∈ K, Q → t ∈ q := by
    by_cases h : Q
    · obtain ⟨t, ht, htK⟩ := hQ h
      exact ⟨t, htK, fun _ ↦ ht⟩
    · exact ⟨_, hK.one_mem, fun h' ↦ (h h').elim⟩
  obtain ⟨t₁, ht₁, hq₁⟩ := ht (Q := I.Good β (I.le book β) (apply book β) ∧ β ∈ dom p₁)
    fun hQ ↦ (h hQ.1).1 hQ.2
  obtain ⟨t₂, ht₂, hq₂⟩ := ht (Q := I.Good β (I.le book β) (apply book β) ∧ β ∈ dom p₂)
    fun hQ ↦ (h hQ.1).2 hQ.2
  obtain ⟨u₁, hu₁, h11, h12⟩ := hK.directed h₁ h₂
  obtain ⟨u₂, hu₂, h21, h22⟩ := hK.directed ht₁ ht₂
  obtain ⟨u, hu, hl₁, hl₂⟩ := hK.directed hu₁ hu₂
  have hname {t F ξ : ZFSet.{u}} (ht : t ∈ K) (hut : P.Le u t) (hF : t ∈ apply F (ZFSet.pair ζ ξ)) :
      FSNameMem (I.conds β) (I.le book β) F u ζ ξ := fun q hq hqu ↦
    ⟨q, hq, P.le_refl q hq, t, hF, hK.subset ht, P.le_trans hqu hut⟩
  exact I.compat_succ hb hbf hβ hδ hp₁ hp₂ (hK.subset hu) (P.le_trans hl₁ h11)
    (P.le_trans hl₁ h12) hζ fun hgood ↦
      ⟨fun hd ↦ hname ht₁ (P.le_trans hl₂ h21) (hq₁ ⟨hgood, hd⟩),
        fun hd ↦ hname ht₂ (P.le_trans hl₂ h22) (hq₂ ⟨hgood, hd⟩)⟩

/-- The successor step for the chain condition of the product. -/
theorem prod_ccc_succ (T : ForcingPoset M.carrier) {β : ZFSet.{u}} (hβ : β ∈ I.L)
    (hδ : insert β β ∈ insert I.L I.L) (hS : I.StageCCC hb hbf T hβ)
    (ih : HasCCC M.carrier (b3ProdPoset (I.before hb hbf hβ) T)) :
    HasCCC M.carrier (b3ProdPoset (I.poset book hb hbf (insert β β) hδ) T) := by
  intro A hA hanti
  by_contra hc
  have hβM : β ∈ M.carrier := trans I.L_mem hβ
  have hδM : insert β β ∈ M.carrier := insert_mem hβM hβM
  have h1 := aleph1In_mem (M := M.carrier)
  have hsubδ : β ⊆ insert β β := fun _ h ↦ ZFSet.mem_insert_of_mem _ h
  have hP2 : I.conds (insert β β) ∈ M.carrier := I.conds_mem hδM
  have hPβ : I.conds β ∈ M.carrier := I.conds_mem hβM
  obtain ⟨e, he, hei⟩ := hasInjectionIn_aleph1_of_not_isCountableIn hA hc
  have hef := isFunction_of_isFunc hei.1
  have hep {c : ZFSet.{u}} (hc : c ∈ aleph1In M.carrier) : ZFSet.pair c (apply e c) ∈ e :=
    pair_apply_mem hef ((dom_eq_of_isFunc hei.1).symm ▸ hc)
  have heA {c : ZFSet.{u}} (hc : c ∈ aleph1In M.carrier) : apply e c ∈ A :=
    apply_mem_codomain hei.1 hc
  have hex (c : ZFSet.{u}) (hc : c ∈ aleph1In M.carrier) : ∃ p ∈ I.conds (insert β β), ∃ t ∈ T.P,
      apply e c = ZFSet.pair p t := ZFSet.mem_prod.mp (hanti.1 (heA hc))
  -- the restrictions of the first coordinates
  obtain ⟨g, hg, hgf, hgs⟩ := exists_selector_of_definable (M := M.carrier)
    (P := fun c y ↦ ∃ x ∈ ran e, ZFSet.pair c x ∈ e ∧ ∃ p ∈ I.conds (insert β β), ∃ t ∈ T.P,
      x = ZFSet.pair p t ∧ ∃ q ∈ I.conds β, y = ZFSet.pair q t ∧
        (q ⊆ p ∧ ∀ z ∈ p, z ∈ q ↔ ∃ a b, z = ZFSet.pair a b ∧ a ∈ β))
    h1 (prod_mem hPβ T.P_mem)
    (((PureDelta0.bex_ran.{u} 2 ((PureDelta0.pair_mem 1 0 3).and (PureDelta0.bex 4
      (PureDelta0.bex 6 ((PureDelta0.isPair 1 0 2).and (PureDelta0.bex 8
        ((PureDelta0.isPair 0 1 5).and (Hechler.delta0_isRestrict 0 2 10)))))))).toDefinable2
          (M := M.carrier) [e, I.conds (insert β β), T.P, I.conds β, β] (by
            simp [he, hP2, T.P_mem, hPβ, hβM])).of_iff fun _ _ ↦ Iff.rfl) fun c hc ↦ by
      obtain ⟨p, hp, t, ht, hx⟩ := hex c hc
      have hq := I.restrict_mem_conds hδM hβM hsubδ hp
      exact ⟨ZFSet.pair (restrict p β) t, ZFSet.pair_mem_prod.mpr ⟨hq, ht⟩, _,
        mem_ran.mpr ⟨c, hep hc⟩, hep hc, p, hp, t, ht, hx, _, hq, rfl,
        Hechler.isRestrict_iff.mpr rfl⟩
  have hgr {c p t : ZFSet.{u}} (hc : c ∈ aleph1In M.carrier) (hx : apply e c = ZFSet.pair p t) :
      apply g c = ZFSet.pair (restrict p β) t := by
    obtain ⟨x, -, hcx, p', -, t', -, rfl, q, -, hy, h⟩ := hgs c hc
    obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp ((apply_eq_of_mem hef hcx).symm.trans hx)
    rw [hy, Hechler.isRestrict_iff.mp h]
  obtain ⟨H, hH, B, hB, hBs, hBc, hBH⟩ :=
    SubOstaszewski.exists_generic_uncountable M _ ih h1 subset_rfl
    not_isCountableIn_aleph1In hg hgf
  let N := (M.extend _ hH).carrier
  have hκ : aleph1In N = aleph1In M.carrier := ccc_aleph1In_eq M _ ih hH
  have hsub : M.carrier ⊆ N := subset_genericExtension _ hH.one_mem
  let K : Set ZFSet.{u} := {p | ∃ t ∈ T.P, ZFSet.pair p t ∈ H}
  have hK : IsGeneric (I.before hb hbf hβ) K := (b3ProdPoset_fst_generic hH).1
  have hbF := apply_mem_codomain hbf hβ
  -- two indices whose last coordinates have a common lower bound give a contradiction
  have key {c c' ζ : ZFSet.{u}} (hc : c ∈ B) (hc' : c' ∈ B) (hne : c ≠ c') (hζ : ζ ∈ I.W)
      (h : ∀ p t p' t', apply e c = ZFSet.pair p t → apply e c' = ZFSet.pair p' t' →
        I.Good β (I.le book β) (apply book β) →
        (β ∈ dom p → ∃ t ∈ apply (apply book β) (ZFSet.pair ζ (apply p β)), t ∈ K) ∧
        (β ∈ dom p' → ∃ t ∈ apply (apply book β) (ZFSet.pair ζ (apply p' β)), t ∈ K)) : False := by
    obtain ⟨p, hp, t, ht, hx⟩ := hex c (hBs hc)
    obtain ⟨p', hp', t', ht', hx'⟩ := hex c' (hBs hc')
    have h1 := hBH c hc
    have h2 := hBH c' hc'
    rw [hgr (hBs hc) hx] at h1
    rw [hgr (hBs hc') hx'] at h2
    refine hanti.2 _ (heA (hBs hc)) _ (heA (hBs hc')) (fun h ↦ hne ?_) ?_
    · exact hei.2 c (hBs hc) c' (hBs hc') _ (heA (hBs hc)) (hep (hBs hc)) (h ▸ hep (hBs hc'))
    · rw [hx, hx', b3ProdPoset_compat_iff hp ht hp' ht']
      refine ⟨I.compat_of_generic hb hbf hβ hδ hK hp hp' ⟨t, ht, h1⟩ ⟨t', ht', h2⟩ hζ
        (h p t p' t' hx hx'), ?_⟩
      obtain ⟨w, hw, hw1, hw2⟩ := hH.directed h1 h2
      exact ((b3ProdPoset_compat_iff (ZFSet.pair_mem_prod.mp (hH.subset h1)).1 ht
        (ZFSet.pair_mem_prod.mp (hH.subset h2)).1 ht').mp ⟨w, hH.subset hw, hw1, hw2⟩).2
  have htwo {C : ZFSet.{u}} (hC : C ∈ N) (hCc : ¬ IsCountableIn N C) :
      ∃ c ∈ C, ∃ c' ∈ C, c ≠ c' := by
    by_contra! h
    refine hCc ?_
    by_cases hC0 : ∃ c, c ∈ C
    · obtain ⟨c, hc⟩ := hC0
      have hcM := trans hC hc
      exact isCountableIn_of_subset hC (singleton_mem hcM)
        (fun x hx ↦ ZFSet.mem_singleton.mpr (h x hx c hc)) (isCountableIn_singleton hcM)
    · have : C = ∅ := ZFSet.ext fun x ↦ ⟨fun hx ↦ (hC0 ⟨x, hx⟩).elim,
        fun hx ↦ (ZFSet.notMem_empty x hx).elim⟩
      exact this ▸ isCountableIn_of_isFiniteIn (empty_mem N) isFiniteIn_empty
  let D := ZFSet.sep (fun c ↦ ∃ x ∈ ran e, ZFSet.pair c x ∈ e ∧ ∃ p ∈ I.conds (insert β β),
    ∃ t ∈ T.P, x = ZFSet.pair p t ∧ β ∈ dom p) B
  have hD : D ∈ N := sep_mem_of_definable (((PureDelta0.bex_ran.{u} 1
    ((PureDelta0.pair_mem 1 0 2).and (PureDelta0.bex 3 (PureDelta0.bex 5
      ((PureDelta0.isPair 1 0 2).and
      (PureDelta0.mem_dom 7 1)))))).toDefinable1 (M := N) [e, I.conds (insert β β), T.P, β] (by
        simp [hsub he, hsub hP2, hsub T.P_mem, hsub hβM])).of_iff fun _ _ ↦ Iff.rfl) hB
  have hDm {c p t : ZFSet.{u}} (hc : c ∈ B) (hx : apply e c = ZFSet.pair p t) :
      c ∈ D ↔ β ∈ dom p := by
    constructor
    · intro h
      obtain ⟨-, x, -, hcx, p', -, t', -, rfl, h⟩ := ZFSet.mem_sep.mp h
      obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp ((apply_eq_of_mem hef hcx).symm.trans hx)
      exact h
    · intro h
      obtain ⟨p', hp, t', ht, hx'⟩ := hex c (hBs hc)
      obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp (hx.symm.trans hx')
      exact ZFSet.mem_sep.mpr ⟨hc, _, mem_ran.mpr ⟨c, hep (hBs hc)⟩, hep (hBs hc), p, hp, t, ht,
        hx, h⟩
  by_cases hDc : IsCountableIn N D
  · obtain ⟨c, hc, c', hc', hne⟩ := htwo (sdiff_mem hB hD) fun h ↦ hBc
      (isCountableIn_of_subset hB (union_mem hD (sdiff_mem hB hD)) (fun c hc ↦ by
        by_cases h : c ∈ D
        · exact ZFSet.mem_union.mpr (Or.inl h)
        · exact ZFSet.mem_union.mpr (Or.inr (ZFSet.mem_sdiff.mpr ⟨hc, h⟩)))
        (isCountableIn_union hD (sdiff_mem hB hD) hDc h))
    obtain ⟨hc, h⟩ := ZFSet.mem_sdiff.mp hc
    obtain ⟨hc', h'⟩ := ZFSet.mem_sdiff.mp hc'
    exact key hc hc' hne I.zero fun p t p' t' hx hx' _ ↦
      ⟨fun hd ↦ (h ((hDm hc hx).mpr hd)).elim, fun hd ↦ (h' ((hDm hc' hx').mpr hd)).elim⟩
  by_cases hgood : I.Good β (I.le book β) (apply book β)
  swap
  · obtain ⟨c, hc, c', hc', hne⟩ := htwo hB hBc
    exact key hc hc' hne I.zero fun _ _ _ _ _ _ h ↦ (hgood h).elim
  -- the last coordinates
  let R := I.eval (apply book β) (genericSet (I.before hb hbf hβ) K)
  have hR : RelCCC N I.W R := hS hgood H hH
  let v := ZFSet.sep (fun z ↦ ∃ c ∈ D, ∃ η ∈ I.W, z = ZFSet.pair c η ∧ ∃ x ∈ ran e,
    ZFSet.pair c x ∈ e ∧ ∃ p ∈ I.conds (insert β β), ∃ t ∈ T.P, x = ZFSet.pair p t ∧
      ZFSet.pair β η ∈ p) (ZFSet.prod D I.W)
  have hv : v ∈ N := sep_mem_of_definable (((PureDelta0.bex.{u} 1 (PureDelta0.bex 3
    ((PureDelta0.isPair 1 0 2).and (PureDelta0.bex_ran 5 ((PureDelta0.pair_mem 2 0 6).and
      (PureDelta0.bex 7 (PureDelta0.bex 9 ((PureDelta0.isPair 1 0 2).and
        (PureDelta0.pair_mem 11 3 1))))))))).toDefinable1 (M := N)
          [D, I.W, e, I.conds (insert β β), T.P, β] (by
            simp [hD, hsub I.W_mem, hsub he, hsub hP2, hsub T.P_mem, hsub hβM])).of_iff
              fun _ _ ↦ Iff.rfl) (prod_mem hD (hsub I.W_mem))
  have hvm {c η p t : ZFSet.{u}} (hc : c ∈ D) (hx : apply e c = ZFSet.pair p t) :
      ZFSet.pair c η ∈ v ↔ η ∈ I.W ∧ η = apply p β := by
    have hcB := ZFSet.sep_subset hc
    obtain ⟨p', hp, t', ht, hx'⟩ := hex c (hBs hcB)
    obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp (hx.symm.trans hx')
    have hpf := ((I.mem_conds hδM).mp hp).2.2.1
    constructor
    · intro h
      obtain ⟨-, c', -, η', hη, he', x, -, hcx, p', -, t', -, rfl, h⟩ := ZFSet.mem_sep.mp h
      obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp he'
      obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp ((apply_eq_of_mem hef hcx).symm.trans hx)
      exact ⟨hη, (apply_eq_of_mem hpf h).symm⟩
    · rintro ⟨hη, rfl⟩
      exact ZFSet.mem_sep.mpr ⟨ZFSet.pair_mem_prod.mpr ⟨hc, hη⟩, c, hc, _, hη, rfl, _,
        mem_ran.mpr ⟨c, hep (hBs hcB)⟩, hep (hBs hcB), p, hp, t, ht, hx,
        pair_apply_mem hpf ((hDm hcB hx).mp hc)⟩
  have hval {c p t : ZFSet.{u}} (hc : c ∈ D) (hx : apply e c = ZFSet.pair p t) :
      apply p β ∈ I.W := by
    have hcB := ZFSet.sep_subset hc
    obtain ⟨p', hp, t', ht, hx'⟩ := hex c (hBs hcB)
    obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp (hx.symm.trans hx')
    obtain ⟨-, hps, hpf, -⟩ := (I.mem_conds hδM).mp hp
    exact (ZFSet.pair_mem_prod.mp (hps (pair_apply_mem hpf ((hDm hcB hx).mp hc)))).2
  have hno (c : ZFSet.{u}) (hc : c ∈ D) (c' : ZFSet.{u}) (hc' : c' ∈ D) (hne : c ≠ c')
      (η η' : ZFSet.{u}) (hη : ZFSet.pair c η ∈ v) (hη' : ZFSet.pair c' η' ∈ v) :
      ¬ ∃ z ∈ I.W, ZFSet.pair z η ∈ R ∧ ZFSet.pair z η' ∈ R := by
    rintro ⟨ζ, hζ, h1, h2⟩
    refine key (ZFSet.sep_subset hc) (ZFSet.sep_subset hc') hne hζ fun p t p' t' hx hx' _ ↦ ?_
    obtain ⟨-, rfl⟩ := (hvm hc hx).mp hη
    obtain ⟨-, rfl⟩ := (hvm hc' hx').mp hη'
    obtain ⟨-, -, s, hs, hsK⟩ := I.mem_eval.mp h1
    obtain ⟨-, -, s', hs', hsK'⟩ := I.mem_eval.mp h2
    exact ⟨fun _ ↦ ⟨s, hs, (mem_genericSet hK.subset).mp hsK⟩,
      fun _ ↦ ⟨s', hs', (mem_genericSet hK.subset).mp hsK'⟩⟩
  have hrefl {η : ZFSet.{u}} (hη : η ∈ I.W) : ZFSet.pair η η ∈ R :=
    (I.stagePoset hb hbf (ZFSet.mem_insert_of_mem _ hβ) hbF hgood hK).le_refl η hη
  have hvD {c η : ZFSet.{u}} (h : ZFSet.pair c η ∈ v) : c ∈ D ∧ η ∈ I.W :=
    ZFSet.pair_mem_prod.mp (ZFSet.sep_subset h)
  have hrc : IsCountableIn N (ran v) := by
    refine hR _ (ran_mem hv) (fun η hη ↦ ?_) fun η hη η' hη' hne ↦ ?_
    · obtain ⟨c, h⟩ := mem_ran.mp hη
      exact (hvD h).2
    · obtain ⟨c, h⟩ := mem_ran.mp hη
      obtain ⟨c', h'⟩ := mem_ran.mp hη'
      refine hno c (hvD h).1 c' (hvD h').1 (fun hcc ↦ hne ?_) η η' h h'
      subst hcc
      obtain ⟨p, -, t, -, hx⟩ := hex c (hBs (ZFSet.sep_subset (hvD h).1))
      exact ((hvm (hvD h).1 hx).mp h).2.trans ((hvm (hvD h).1 hx).mp h').2.symm
  refine hDc (isCountableIn_of_hasInjectionIn hD (ran_mem hv) ⟨v, hv, ⟨fun z hz ↦ ?_,
    fun c hc ↦ ?_⟩, fun c hc c' hc' η _ h h' ↦ ?_⟩ hrc)
  · obtain ⟨c, hc, η, -, rfl⟩ := ZFSet.mem_prod.mp (ZFSet.sep_subset hz)
    exact ZFSet.pair_mem_prod.mpr ⟨hc, mem_ran.mpr ⟨c, hz⟩⟩
  · obtain ⟨p, -, t, -, hx⟩ := hex c (hBs (ZFSet.sep_subset hc))
    exact ⟨_, (hvm hc hx).mpr ⟨hval hc hx, rfl⟩, fun η h ↦ ((hvm hc hx).mp h).2⟩
  · by_contra hne
    exact hno c hc c' hc' hne η η h h' ⟨η, (hvD h).2, hrefl (hvD h).2, hrefl (hvD h).2⟩

end CTM

/-- The one element poset. -/
def pointPoset (M : Set ZFSet.{u}) [TransitiveModel M] : ForcingPoset M where
  P := {∅}
  le := {ZFSet.pair ∅ ∅}
  one := ∅
  P_mem := singleton_mem (empty_mem M)
  le_mem := singleton_mem (pair_mem (empty_mem M) (empty_mem M))
  one_mem := empty_mem M
  one_mem_P := ZFSet.mem_singleton.mpr rfl
  le_subset := fun z hz ↦ by
    rw [ZFSet.mem_singleton.mp hz]
    exact ZFSet.pair_mem_prod.mpr ⟨ZFSet.mem_singleton.mpr rfl, ZFSet.mem_singleton.mpr rfl⟩
  le_refl := fun p hp ↦ by
    rw [ZFSet.mem_singleton.mp hp]
    exact ZFSet.mem_singleton.mpr rfl
  le_trans := fun p q r h h' ↦ by
    obtain ⟨rfl, -⟩ := ZFSet.pair_inj.mp (ZFSet.mem_singleton.mp h)
    obtain ⟨-, rfl⟩ := ZFSet.pair_inj.mp (ZFSet.mem_singleton.mp h')
    exact ZFSet.mem_singleton.mpr rfl
  le_one := fun p hp ↦ by
    rw [ZFSet.mem_singleton.mp hp]
    exact ZFSet.mem_singleton.mpr rfl

theorem pointPoset_ccc (M : Set ZFSet.{u}) [TransitiveModel M] : HasCCC M (pointPoset M) :=
  fun _ hA h ↦ isCountableIn_of_subset hA (pointPoset M).P_mem h.1
    (isCountableIn_singleton (empty_mem M))

/-- If the product of two posets is ccc, then so is the first factor. -/
theorem hasCCC_of_prod {M : Set ZFSet.{u}} [TransitiveModel M] {P T : ForcingPoset M}
    (h : HasCCC M (b3ProdPoset P T)) : HasCCC M P := by
  intro A hA ha
  have h1 : {T.one} ∈ M := singleton_mem T.one_mem
  obtain ⟨f, hf, hff, hfs⟩ := exists_selector_of_definable (M := M)
    (P := fun x y ↦ y = ZFSet.pair x T.one) hA (prod_mem hA h1)
    (((PureDelta0.isPair.{u} 0 2 1).toDefinable2 (M := M) [T.one] (by simp [T.one_mem])).of_iff
      fun _ _ ↦ Iff.rfl) fun x hx ↦
        ⟨_, ZFSet.pair_mem_prod.mpr ⟨hx, ZFSet.mem_singleton.mpr rfl⟩, rfl⟩
  have hfn := isFunction_of_isFunc hff
  refine isCountableIn_of_hasInjectionIn hA (prod_mem hA h1)
    ⟨f, hf, hff, fun x hx y hy z _ h1 h2 ↦ (ZFSet.pair_inj.mp (((hfs x hx).symm.trans
      ((apply_eq_of_mem hfn h1).trans (apply_eq_of_mem hfn h2).symm)).trans (hfs y hy))).1⟩
    (h _ (prod_mem hA h1) ⟨fun z hz ↦ ?_, ?_⟩)
  · obtain ⟨p, hp, t, ht, rfl⟩ := ZFSet.mem_prod.mp hz
    exact ZFSet.pair_mem_prod.mpr ⟨ha.1 hp, ZFSet.mem_singleton.mp ht ▸ T.one_mem_P⟩
  · intro z hz w hw hne hzw
    obtain ⟨p, hp, t, ht, rfl⟩ := ZFSet.mem_prod.mp hz
    obtain ⟨q, hq, s, hs, rfl⟩ := ZFSet.mem_prod.mp hw
    obtain rfl := ZFSet.mem_singleton.mp ht
    obtain rfl := ZFSet.mem_singleton.mp hs
    exact ha.2 p hp q hq (fun h ↦ hne (h ▸ rfl))
      ((b3ProdPoset_compat_iff (ha.1 hp) T.one_mem_P (ha.1 hq) T.one_mem_P).mp hzw).1

section CTM

variable {M : CTM.{u}} (I : Frame M.carrier) {book : ZFSet.{u}} (hb : book ∈ M.carrier)
  (hbf : ZFSet.IsFunc I.L I.names book)

/-- If the iterands have the countable chain condition in the extensions by the earlier part and by
the ccc poset `T`, then the product of every stage with `T` is ccc. -/
theorem prod_ccc (T : ForcingPoset M.carrier) (hT : HasCCC M.carrier T)
    (α : ZFSet.{u}) (hα : α ∈ insert I.L I.L)
    (hS : ∀ (β : ZFSet.{u}) (hβ : β ∈ I.L), β ∈ α → I.StageCCC hb hbf T hβ) :
    HasCCC M.carrier (b3ProdPoset (I.poset book hb hbf α hα) T) := by
  induction α using ZFSet.inductionOn with
  | _ α ih =>
  have hαO : ZFSet.IsOrdinal α := by
    rcases ZFSet.mem_insert_iff.mp hα with rfl | h
    exacts [I.L_ord, I.L_ord.mem h]
  by_cases h0 : α = ∅
  · subst h0
    let P := I.poset book hb hbf ∅ hα
    have hP (p : ZFSet.{u}) (hp : p ∈ P.P) : p = ∅ := by
      obtain ⟨-, hs, -, -⟩ := (I.mem_conds (empty_mem M.carrier)).mp hp
      exact ZFSet.ext fun z ↦ ⟨fun hz ↦ by
        obtain ⟨γ, hγ, _, _, rfl⟩ := ZFSet.mem_prod.mp (hs hz)
        exact (ZFSet.notMem_empty _ hγ).elim, fun h ↦ (ZFSet.notMem_empty _ h).elim⟩
    refine b3_prod_hasCCC_of_sigmaCentred P T ⟨{P.P}, singleton_mem P.P_mem,
      isCountableIn_singleton P.P_mem, fun C hC ↦ ?_,
      fun p hp ↦ ⟨P.P, ZFSet.mem_singleton.mpr rfl, hp⟩⟩ hT
    rw [ZFSet.mem_singleton.mp hC]
    exact ⟨subset_rfl, fun F _ hF _ ↦ ⟨∅, P.one_mem_P, fun p hp ↦
      (hP p (hF hp)).symm ▸ P.le_refl _ P.one_mem_P⟩⟩
  · by_cases hlim : ∀ β ∈ α, insert β β ∈ α
    · exact I.prod_ccc_limit T hb hbf hα h0 hlim fun β hβ ↦ ih β hβ _ fun γ hγ h ↦
        hS γ hγ (hαO.isTransitive _ hβ h)
    · push Not at hlim
      obtain ⟨β, hβα, hn⟩ := hlim
      have he : α = insert β β := (Book.eq_succ_of_notMem hαO hβα hn).symm
      have hβ : β ∈ I.L := by
        rcases ZFSet.mem_insert_iff.mp hα with rfl | h
        · exact hβα
        · exact I.L_ord.isTransitive _ h hβα
      subst he
      exact I.prod_ccc_succ hb hbf T hβ hα (hS β hβ hβα) (ih β hβα _ fun γ hγ h ↦
        hS γ hγ (hαO.isTransitive _ hβα h))

/-- If the iterands have the countable chain condition in the extensions by the earlier part, then
the iteration is ccc. -/
theorem ccc (α : ZFSet.{u}) (hα : α ∈ insert I.L I.L)
    (hS : ∀ (β : ZFSet.{u}) (hβ : β ∈ I.L), β ∈ α →
      I.StageCCC hb hbf (pointPoset M.carrier) hβ) :
    HasCCC M.carrier (I.poset book hb hbf α hα) :=
  hasCCC_of_prod (I.prod_ccc hb hbf _ (pointPoset_ccc _) α hα hS)

/-- A σ-centred iterand has the countable chain condition in every further extension. -/
theorem stageCCC_of_sigmaCentred (T : ForcingPoset M.carrier) {β : ZFSet.{u}} (hβ : β ∈ I.L)
    (h : ∀ (hg : I.Good β (I.le book β) (apply book β)) (K : Set ZFSet.{u})
      (hK : IsGeneric (I.before hb hbf hβ) K), IsSigmaCentredIn (M.extend _ hK).carrier
        (I.stagePoset hb hbf (ZFSet.mem_insert_of_mem _ hβ) (apply_mem_codomain hbf hβ) hg hK)) :
    I.StageCCC hb hbf T hβ := by
  intro hg H hH A hA hAW hanti
  let P := I.before hb hbf hβ
  let N := (M.extend _ hH).carrier
  obtain ⟨hK, he⟩ := b3ProdPoset_fst_generic hH
  have hsub : M.carrier ⊆ N := subset_genericExtension _ hH.one_mem
  have hKN : (M.extend _ hK).carrier ⊆ N := genericExtension_subset_of_mem P hK.subset hsub (by
    rw [he]
    exact dom_mem (genericSet_mem_genericExtension _ hH.toIsFilter))
  obtain ⟨S, hS, hSc, hcen, hcov⟩ := h hg _ hK
  have hSN := hKN hS
  obtain ⟨f, hf, hff, hfs⟩ := exists_selector_of_definable (M := N) (P := fun x C ↦ x ∈ C) hA hSN
    ((PureDelta0.mem.{u} 0 1).toDefinable2 (M := N) [] (by simp) |>.of_iff fun _ _ ↦ Iff.rfl)
    fun x hx ↦ hcov x (hAW hx)
  refine isCountableIn_of_hasInjectionIn hA hSN ⟨f, hf, hff, fun x hx y hy C hC h1 h2 ↦ ?_⟩
    (let ⟨i, hi, hin⟩ := hSc; ⟨i, hKN hi, hin⟩)
  by_contra hne
  have hfn := isFunction_of_isFunc hff
  have hxC : x ∈ C := apply_eq_of_mem hfn h1 ▸ hfs x hx
  have hyC : y ∈ C := apply_eq_of_mem hfn h2 ▸ hfs y hy
  have hWM := subset_genericExtension P hK.one_mem I.W_mem
  have hxM := (M.extend P hK).model.trans hWM (hAW hx)
  have hyM := (M.extend P hK).model.trans hWM (hAW hy)
  obtain ⟨z, hz, hle⟩ := (hcen C hC).2 {x, y} (upair_mem hxM hyM)
    (fun w hw ↦ (ZFSet.mem_pair.mp hw).elim (· ▸ hxC) (· ▸ hyC))
    (isFiniteIn_insert hxM (singleton_mem hyM) (by
      rw [← insert_empty_eq]
      exact isFiniteIn_insert hyM (empty_mem _) isFiniteIn_empty))
  exact hanti x hx y hy hne ⟨z, hz, hle x (ZFSet.mem_pair.mpr (Or.inl rfl)),
    hle y (ZFSet.mem_pair.mpr (Or.inr rfl))⟩

end CTM

end Frame

end TopologyByExample.Forcing
