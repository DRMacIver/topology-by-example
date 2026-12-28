/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Model.Naturals
public import TopologyByExample.Forcing.Model.Recursion

/-!
# Addition of ordinals in a transitive model

Addition of von Neumann ordinals by recursion on `∈`. It agrees with the addition of Mathlib's
ordinals, stays in every transitive model and is definable there.

This file was written by Gemini (Google's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing

/-- Step function for internal ordinal addition `ordAdd α`:
`ordAddStep α _ r = α ∪ ⋃₀ (ran r) ∪ ran r`. -/
def ordAddStep (α _ r : ZFSet.{u}) : ZFSet.{u} :=
  α ∪ ZFSet.sUnion (ran r) ∪ ran r

/-- Internal ordinal addition `ordAdd α β`, defined by well-founded `∈`-recursion on `β`. -/
def ordAdd (α β : ZFSet.{u}) : ZFSet.{u} :=
  wfRec (ordAddStep α) β

/-- On von Neumann ordinals, `ordAdd α β` equals `(α.rank + β.rank).toZFSet`. -/
theorem ordAdd_eq_toZFSet {α β : ZFSet.{u}} (hα : ZFSet.IsOrdinal α) (hβ : ZFSet.IsOrdinal β) :
    ordAdd α β = (α.rank + β.rank).toZFSet := by
  induction β using ZFSet.inductionOn with
  | h β ih =>
    unfold ordAdd
    rw [wfRec_eq, ordAddStep]
    ext z
    rw [ZFSet.mem_union, ZFSet.mem_union, ZFSet.mem_sUnion, Ordinal.mem_toZFSet_iff]
    constructor
    · rintro ((hzα | ⟨t, htr, hzt⟩) | hzr)
      · rw [← hα.toZFSet_rank_eq, Ordinal.mem_toZFSet_iff] at hzα
        obtain ⟨c, hc, rfl⟩ := hzα
        have hle : α.rank ≤ α.rank + β.rank := by
          have := (add_le_add_iff_left α.rank).mpr (zero_le : (0 : Ordinal.{u}) ≤ β.rank)
          rwa [add_zero] at this
        exact ⟨c, lt_of_lt_of_le hc hle, rfl⟩
      · obtain ⟨γ, hγ⟩ := mem_ran.mp htr
        obtain ⟨γ', hγ'β, hpair⟩ := mem_wfRecGraph.mp hγ
        obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hpair
        have hγOrd := hβ.mem hγ'β
        rw [show wfRec (ordAddStep α) γ = ordAdd α γ from rfl, ih γ hγ'β hγOrd,
          Ordinal.mem_toZFSet_iff] at hzt
        obtain ⟨c, hc, rfl⟩ := hzt
        exact ⟨c, hc.trans ((add_lt_add_iff_left α.rank).mpr (ZFSet.rank_lt_of_mem hγ'β)), rfl⟩
      · obtain ⟨γ, hγ⟩ := mem_ran.mp hzr
        obtain ⟨γ', hγ'β, hpair⟩ := mem_wfRecGraph.mp hγ
        obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hpair
        have hγOrd := hβ.mem hγ'β
        refine ⟨α.rank + γ.rank,
          (add_lt_add_iff_left α.rank).mpr (ZFSet.rank_lt_of_mem hγ'β), ?_⟩
        exact (ih γ hγ'β hγOrd).symm
    · rintro ⟨c, hc, rfl⟩
      by_cases hca : c < α.rank
      · left; left
        rw [← hα.toZFSet_rank_eq, Ordinal.mem_toZFSet_iff]
        exact ⟨c, hca, rfl⟩
      · have hac : α.rank ≤ c := le_of_not_gt hca
        let d := c - α.rank
        have hcd : α.rank + d = c := Ordinal.add_sub_cancel_of_le hac
        have hdb : d < β.rank := by
          by_contra h
          have hbd : β.rank ≤ d := le_of_not_gt h
          exact not_lt_of_ge (hcd ▸ (add_le_add_iff_left α.rank).mpr hbd) hc
        have hdβ : d.toZFSet ∈ β := by
          rw [← hβ.toZFSet_rank_eq, Ordinal.mem_toZFSet_iff]
          exact ⟨d, hdb, rfl⟩
        have hdOrd : ZFSet.IsOrdinal d.toZFSet := hβ.mem hdβ
        right
        have heq : wfRec (ordAddStep α) d.toZFSet = c.toZFSet := by
          change ordAdd α d.toZFSet = c.toZFSet
          rw [ih d.toZFSet hdβ hdOrd, Ordinal.rank_toZFSet, hcd]
        rw [← heq]
        exact mem_ran.mpr ⟨d.toZFSet, mem_wfRecGraph.mpr ⟨d.toZFSet, hdβ, rfl⟩⟩

theorem isOrdinal_ordAdd {α β : ZFSet.{u}} (hα : ZFSet.IsOrdinal α) (hβ : ZFSet.IsOrdinal β) :
    ZFSet.IsOrdinal (ordAdd α β) := by
  rw [ordAdd_eq_toZFSet hα hβ]
  exact ZFSet.isOrdinal_toZFSet _

theorem ordAdd_empty {α : ZFSet.{u}} (hα : ZFSet.IsOrdinal α) : ordAdd α ∅ = α := by
  rw [ordAdd_eq_toZFSet hα ZFSet.isOrdinal_empty, ZFSet.rank_empty, add_zero, hα.toZFSet_rank_eq]

theorem ordAdd_succ {α β : ZFSet.{u}} (hα : ZFSet.IsOrdinal α) (hβ : ZFSet.IsOrdinal β) :
    ordAdd α (insert β β) = insert (ordAdd α β) (ordAdd α β) := by
  have hβs : ZFSet.IsOrdinal (insert β β) := ZFSet.isOrdinal_succ hβ
  rw [ordAdd_eq_toZFSet hα hβs, ordAdd_eq_toZFSet hα hβ]
  have hr : (insert β β).rank = Order.succ β.rank := by
    rw [ZFSet.rank_insert, max_eq_left (Order.le_succ β.rank)]
  rw [hr, Order.succ_eq_add_one, ← add_assoc, ← Order.succ_eq_add_one, toZFSet_succ]

theorem ordAdd_zfNat (m n : ℕ) :
    ordAdd (zfNat.{u} m) (zfNat.{u} n) = zfNat.{u} (m + n) := by
  induction n with
  | zero => exact ordAdd_empty (isOrdinal_zfNat m)
  | succ n ih =>
    rw [zfNat, ordAdd_succ (isOrdinal_zfNat m) (isOrdinal_zfNat n), ih, Nat.add_succ, zfNat]

theorem ordAdd_mem_of_isLimitOrdinal {lam α n : ZFSet.{u}}
    (hlam : IsLimitOrdinal lam) (hα : α ∈ lam) (hn : n ∈ ZFSet.omega) :
    ordAdd α n ∈ lam := by
  obtain ⟨k, rfl⟩ := mem_omega_iff.mp hn
  clear hn
  induction k with
  | zero => rwa [zfNat, ordAdd_empty (hlam.1.mem hα)]
  | succ k ih =>
    rw [zfNat, ordAdd_succ (hlam.1.mem hα) (isOrdinal_zfNat k)]
    exact hlam.2.2 _ ih

theorem ordAdd_right_inj {α β₁ β₂ : ZFSet.{u}} (hα : ZFSet.IsOrdinal α)
    (hβ₁ : ZFSet.IsOrdinal β₁) (hβ₂ : ZFSet.IsOrdinal β₂)
    (heq : ordAdd α β₁ = ordAdd α β₂) : β₁ = β₂ := by
  rw [ordAdd_eq_toZFSet hα hβ₁, ordAdd_eq_toZFSet hα hβ₂] at heq
  have hr : α.rank + β₁.rank = α.rank + β₂.rank := Ordinal.toZFSet_injective heq
  have hβr : β₁.rank = β₂.rank := add_left_cancel hr
  rw [← hβ₁.toZFSet_rank_eq, ← hβ₂.toZFSet_rank_eq, hβr]

variable {M : Set ZFSet.{u}} [TransitiveModel M]

private theorem definable4_ordAddStep :
    DefinablePred M (fun ρ => ρ 3 = ordAddStep (ρ 0) (ρ 1) (ρ 2)) := by
  have hTrans := TransitiveModel.trans (M := M)
  have hNe := TransitiveModel.nonempty (M := M)
  have h1 : DefinablePred M (fun ρ =>
      ∀ z ∈ ρ 3, z ∈ ρ 0 ∨
        ∃ p ∈ ρ 2, ∃ u ∈ p, ∃ a ∈ u, ∃ v ∈ p, ∃ t ∈ v,
          p = ZFSet.pair a t ∧ (z ∈ t ∨ z = t)) :=
    (Delta0Pred.ball hTrans 3
      ((Delta0Pred.mem hNe 0 1).or
        (Delta0Pred.bex hTrans 3
          (Delta0Pred.bex hTrans 0
            (Delta0Pred.bex hTrans 0
              (Delta0Pred.bex hTrans 2
                (Delta0Pred.bex hTrans 0
                  ((Delta0Pred.isPair hTrans hNe 2 0 4).and
                    ((Delta0Pred.mem hNe 5 0).or (Delta0Pred.eq hNe 5 0)))))))))).toDefinable
  have h2 : DefinablePred M (fun ρ =>
      ρ 0 ⊆ ρ 3 ∧
        ∀ p ∈ ρ 2, ∀ u ∈ p, ∀ a ∈ u, ∀ v ∈ p, ∀ t ∈ v,
          p = ZFSet.pair a t → (t ⊆ ρ 3 ∧ t ∈ ρ 3)) :=
    ((Delta0Pred.subset hTrans hNe 0 3).and
      (Delta0Pred.ball hTrans 2
        (Delta0Pred.ball hTrans 0
          (Delta0Pred.ball hTrans 0
            (Delta0Pred.ball hTrans 2
              (Delta0Pred.ball hTrans 0
                ((Delta0Pred.isPair hTrans hNe 2 0 4).imp
                  ((Delta0Pred.subset hTrans hNe 0 8).and
                    (Delta0Pred.mem hNe 0 8))))))))).toDefinable
  refine (h1.and h2).of_iff fun ρ _ => ?_
  unfold ordAddStep
  constructor
  · rintro ⟨hfwd, hsub, hbwd⟩
    ext z
    rw [ZFSet.mem_union, ZFSet.mem_union, ZFSet.mem_sUnion]
    constructor
    · intro hzy
      rcases hfwd z hzy with hz0 | ⟨p, hpr, _, _, a, _, _, _, t, _, hpeq, hzt | rfl⟩
      · exact Or.inl (Or.inl hz0)
      · exact Or.inl (Or.inr ⟨t, mem_ran.mpr ⟨a, hpeq ▸ hpr⟩, hzt⟩)
      · exact Or.inr (mem_ran.mpr ⟨a, hpeq ▸ hpr⟩)
    · rintro ((hz0 | ⟨t, htr, hzt⟩) | hzr)
      · exact hsub hz0
      · obtain ⟨a, ha⟩ := mem_ran.mp htr
        exact (hbwd (ZFSet.pair a t) ha {a} (ZFSet.mem_pair.mpr (Or.inl rfl)) a
          (ZFSet.mem_singleton.mpr rfl) {a, t} (ZFSet.mem_pair.mpr (Or.inr rfl)) t
          (ZFSet.mem_pair.mpr (Or.inr rfl)) rfl).1 hzt
      · obtain ⟨a, ha⟩ := mem_ran.mp hzr
        exact (hbwd (ZFSet.pair a z) ha {a} (ZFSet.mem_pair.mpr (Or.inl rfl)) a
          (ZFSet.mem_singleton.mpr rfl) {a, z} (ZFSet.mem_pair.mpr (Or.inr rfl)) z
          (ZFSet.mem_pair.mpr (Or.inr rfl)) rfl).2
  · intro heq
    refine ⟨fun z hzy => ?_,
      fun z hz0 => heq ▸ ZFSet.mem_union.mpr (Or.inl (ZFSet.mem_union.mpr (Or.inl hz0))),
      fun p hpr _ _ a _ _ _ t _ hpeq => ?_⟩
    · rw [heq, ZFSet.mem_union, ZFSet.mem_union, ZFSet.mem_sUnion] at hzy
      rcases hzy with (hz0 | ⟨t, htr, hzt⟩) | hzr
      · exact Or.inl hz0
      · obtain ⟨a, ha⟩ := mem_ran.mp htr
        exact Or.inr ⟨ZFSet.pair a t, ha, {a}, ZFSet.mem_pair.mpr (Or.inl rfl), a,
          ZFSet.mem_singleton.mpr rfl, {a, t}, ZFSet.mem_pair.mpr (Or.inr rfl), t,
          ZFSet.mem_pair.mpr (Or.inr rfl), rfl, Or.inl hzt⟩
      · obtain ⟨a, ha⟩ := mem_ran.mp hzr
        exact Or.inr ⟨ZFSet.pair a z, ha, {a}, ZFSet.mem_pair.mpr (Or.inl rfl), a,
          ZFSet.mem_singleton.mpr rfl, {a, z}, ZFSet.mem_pair.mpr (Or.inr rfl), z,
          ZFSet.mem_pair.mpr (Or.inr rfl), rfl, Or.inr rfl⟩
    · have htr : t ∈ ran (ρ 2) := mem_ran.mpr ⟨a, hpeq ▸ hpr⟩
      rw [heq]
      exact ⟨fun z hzt => ZFSet.mem_union.mpr
          (Or.inl (ZFSet.mem_union.mpr (Or.inr (ZFSet.mem_sUnion.mpr ⟨t, htr, hzt⟩)))),
        ZFSet.mem_union.mpr (Or.inr htr)⟩

theorem ordAdd_mem {α β : ZFSet.{u}} (hα : α ∈ M) (hβ : β ∈ M) : ordAdd α β ∈ M := by
  have hStep : Definable3 M (fun x r y => y = ordAddStep α x r) :=
    (definable4_ordAddStep (M := M)).spec hα
  exact wfRec_mem (fun _ _ r hr => TransitiveModel.union_mem
    (TransitiveModel.union_mem hα (TransitiveModel.sUnion_mem (ran_mem hr))) (ran_mem hr))
    hStep hβ

/-- `ordAdd α β` is jointly definable in `(α, β, z)` inside `M`. -/
theorem definable3_ordAdd : Definable3 M (fun α β z => z = ordAdd α β) := by
  have hTrans := TransitiveModel.trans (M := M)
  have hNe := TransitiveModel.nonempty (M := M)
  -- `IsWfRecApprox (ordAddStep α) f` is jointly `Definable2 M (fun α f => ...)`
  have hApprox : Definable2 M (fun α f => IsWfRecApprox (ordAddStep α) f) := by
    have hInner : DefinablePred M (fun ρ =>
        ρ 0 = restrict (ρ 4) (ρ 1) ∧
        ∃ y ∈ M, ZFSet.pair (ρ 1) y ∈ ρ 4 ∧ y = ordAddStep (ρ 3) (ρ 1) (ρ 0)) :=
      (Delta0Pred.isRestrict hTrans hNe 4 1 0).toDefinable.and
        (DefinablePred.ex
          ((Delta0Pred.pair_mem hTrans hNe 2 0 5).toDefinable.and
            ((definable4_ordAddStep (M := M)).reindex
              (fun | 0 => 4 | 1 => 2 | 2 => 1 | 3 => 0 | n => n))))
    have hStep : DefinablePred M (fun ρ =>
        ρ 0 = dom (ρ 2) ∧ (ρ 0).IsTransitive ∧
        ∀ z ∈ ρ 0, ∃ r ∈ M, r = restrict (ρ 2) z ∧
          ∃ y ∈ M, ZFSet.pair z y ∈ ρ 2 ∧ y = ordAddStep (ρ 1) z r) :=
      (Delta0Pred.isDom hTrans hNe 2 0).toDefinable.and
        ((Delta0Pred.isTransitive hTrans hNe 0).toDefinable.and
          (DefinablePred.ball hTrans 0 (DefinablePred.ex hInner)))
    have hFull : DefinablePred M (fun ρ =>
        IsFunction (ρ 1) ∧
        ∃ d ∈ M, d = dom (ρ 1) ∧ d.IsTransitive ∧
          ∀ z ∈ d, ∃ r ∈ M, r = restrict (ρ 1) z ∧
            ∃ y ∈ M, ZFSet.pair z y ∈ ρ 1 ∧ y = ordAddStep (ρ 0) z r) :=
      (Delta0Pred.isFunction hTrans hNe 1).toDefinable.and (DefinablePred.ex hStep)
    refine hFull.of_iff fun ρ hρ => ?_
    unfold IsWfRecApprox
    refine and_congr_right fun hfunc => ?_
    constructor
    · rintro ⟨d, _, rfl, hdT, hb⟩
      refine ⟨hdT, fun z hz => ?_⟩
      obtain ⟨r, _, rfl, y, _, hyf, hyG⟩ := hb z hz
      rw [apply_eq_of_mem hfunc hyf, hyG]
    · rintro ⟨hdT, hb⟩
      refine ⟨dom (ρ 1), dom_mem (hρ 1), rfl, hdT, fun z hz => ?_⟩
      have hzM := hTrans (dom_mem (hρ 1)) hz
      exact ⟨restrict (ρ 1) z, restrict_mem (hρ 1) hzM, rfl,
        apply (ρ 1) z, apply_mem (hρ 1) hzM, pair_apply_mem hfunc hz, hb z hz⟩
  -- `z = ordAdd α β ↔ ∃ f ∈ M, IsWfRecApprox (ordAddStep α) f ∧ pair β z ∈ f`
  have hDef : DefinablePred M (fun ρ =>
      ∃ f ∈ M, IsWfRecApprox (ordAddStep (ρ 0)) f ∧ ZFSet.pair (ρ 1) (ρ 2) ∈ f) :=
    DefinablePred.ex
      ((hApprox.reindex (fun | 0 => 1 | 1 => 0 | n => n)).and
        (Delta0Pred.pair_mem hTrans hNe 2 3 0).toDefinable)
  refine hDef.of_iff fun ρ hρ => ?_
  have hStep : Definable3 M (fun x r y => y = ordAddStep (ρ 0) x r) :=
    (definable4_ordAddStep (M := M)).spec (hρ 0)
  have hClosed : ∀ x ∈ M, ∀ r ∈ M, ordAddStep (ρ 0) x r ∈ M := fun _ _ r hr =>
    TransitiveModel.union_mem
      (TransitiveModel.union_mem (hρ 0) (TransitiveModel.sUnion_mem (ran_mem hr))) (ran_mem hr)
  constructor
  · rintro ⟨f, _, hf, hp⟩
    rw [← apply_eq_of_mem hf.1 hp, hf.apply_eq (mem_dom.mpr ⟨ρ 2, hp⟩)]
    rfl
  · intro heq
    obtain ⟨f, hfM, hf, hmem⟩ := exists_wfRecApprox_mem hClosed hStep (hρ 1)
    refine ⟨f, hfM, hf, ?_⟩
    rw [heq]
    have hpair := pair_apply_mem hf.1 hmem
    rwa [hf.apply_eq hmem] at hpair

end TopologyByExample.Forcing
