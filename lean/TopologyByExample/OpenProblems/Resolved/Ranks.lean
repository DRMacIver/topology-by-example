/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import Mathlib.SetTheory.Cardinal.Regular
public import Mathlib.Topology.Order.Compact
import Mathlib.Tactic

/-!
# Long well-ordered spaces

For a type `T` we take the least ordinal whose cardinality is the successor of the cardinality of
`T` (or of `ℵ₀`, if `T` is finite), with the order topology. Families indexed by `T` are bounded in
it, and its closed initial segments are compact and open.

This file was written by Claude Opus 5.6 (Anthropic's AI model) working under the direction of
Deklan Webster.
-/

@[expose] public section

open Set Topology Cardinal

namespace TopologyByExample.OpenProblems.Resolved

/-- The least ordinal of cardinality greater than that of `T` and `ℵ₀`. -/
def Rank (T : Type) : Type := (Order.succ (max ℵ₀ #T)).ord.ToType

namespace Rank

variable {T : Type}

noncomputable instance : LinearOrder (Rank T) :=
  inferInstanceAs (LinearOrder (Order.succ (max ℵ₀ #T)).ord.ToType)

instance : WellFoundedLT (Rank T) :=
  inferInstanceAs (WellFoundedLT (Order.succ (max ℵ₀ #T)).ord.ToType)

theorem isRegular_succ : (Order.succ (max ℵ₀ #T)).IsRegular :=
  Cardinal.isRegular_succ (le_max_left _ _)

theorem cof_eq : Order.cof (Rank T) = Order.succ (max ℵ₀ #T) :=
  (Ordinal.cof_toType _).trans isRegular_succ.cof_ord

theorem bddAbove_of_card {s : Set (Rank T)} (hs : #s ≤ max ℵ₀ #T) : BddAbove s := by
  refine .of_not_isCofinal fun h ↦ ?_
  have h1 := (Order.cof_le h).trans hs
  rw [cof_eq] at h1
  exact (Order.lt_succ (max ℵ₀ #T)).not_ge h1

theorem bddAbove_range (f : T → Rank T) : BddAbove (range f) :=
  bddAbove_of_card (mk_range_le.trans (le_max_right _ _))

theorem bddAbove_range_nat (f : ℕ → Rank T) : BddAbove (range f) :=
  bddAbove_of_card ((mk_range_le.trans mk_nat.le).trans (le_max_left _ _))

instance : Nonempty (Rank T) := by
  rw [← mk_ne_zero_iff]
  change #(Order.succ (max ℵ₀ #T)).ord.ToType ≠ 0
  rw [Cardinal.mk_toType, card_ord]
  exact (isRegular_succ (T := T)).pos.ne'

instance : NoMaxOrder (Rank T) := by
  refine ⟨fun a ↦ ?_⟩
  by_contra! h
  have h1 : IsCofinal ({a} : Set (Rank T)) := fun b ↦ ⟨a, rfl, h b⟩
  have h2 := Order.cof_le h1
  rw [cof_eq, mk_singleton] at h2
  exact (h2.trans (one_lt_aleph0.le.trans (le_max_left _ _))).not_gt (Order.lt_succ _)

noncomputable instance : OrderBot (Rank T) :=
  WellFoundedLT.toOrderBot (Rank T)

noncomputable instance : ConditionallyCompleteLinearOrderBot (Rank T) :=
  WellFoundedLT.conditionallyCompleteLinearOrderBot _

noncomputable instance : SuccOrder (Rank T) := SuccOrder.ofLinearWellFoundedLT _

noncomputable instance : TopologicalSpace (Rank T) := Preorder.topology _

instance : OrderTopology (Rank T) := ⟨rfl⟩

theorem isCompact_Iic (a : Rank T) : IsCompact (Iic a) := Icc_bot (a := a) ▸ isCompact_Icc

theorem isOpen_Iic (a : Rank T) : IsOpen (Iic a) := Order.Iio_succ a ▸ isOpen_Iio

theorem isClopen_Iic (a : Rank T) : IsClopen (Iic a) := ⟨isClosed_Iic, isOpen_Iic a⟩

instance : TotallyDisconnectedSpace (Rank T) := by
  refine ⟨fun s _ hs x hx y hy ↦ ?_⟩
  by_contra hxy
  rcases lt_or_gt_of_ne hxy with h | h
  · exact (hs.subset_isClopen (isClopen_Iic x) ⟨x, hx, mem_Iic.2 le_rfl⟩ hy).not_gt h
  · exact (hs.subset_isClopen (isClopen_Iic y) ⟨y, hy, mem_Iic.2 le_rfl⟩ hx).not_gt h

/-- Small clopen neighbourhoods. -/
theorem exists_isClopen {a : Rank T} {O : Set (Rank T)} (hO : IsOpen O) (ha : a ∈ O) :
    ∃ J, IsClopen J ∧ IsCompact J ∧ a ∈ J ∧ J ⊆ O := by
  by_cases h : ∃ b, b < a
  · obtain ⟨b, hb, hbO⟩ := exists_Ioc_subset_of_mem_nhds (hO.mem_nhds ha) h
    have h1 : IsClopen (Iic a \ Iic b) := (isClopen_Iic a).diff (isClopen_Iic b)
    refine ⟨_, h1, (isCompact_Iic a).of_isClosed_subset h1.1 sdiff_subset,
      ⟨mem_Iic.2 le_rfl, hb.not_ge⟩,
      fun x hx ↦ hbO ⟨not_le.1 hx.2, hx.1⟩⟩
  · push Not at h
    have h1 : Iic a = {a} := by
      ext x
      exact ⟨fun hx ↦ le_antisymm hx (h x), fun hx ↦ hx.le⟩
    exact ⟨_, isClopen_Iic a, isCompact_Iic a, mem_Iic.2 le_rfl, by simpa [h1] using ha⟩

/-- If each of the given sets contains arbitrarily large elements, some element is a limit of
elements of each of the sets. -/
theorem exists_common_limit (M : T → Set (Rank T)) (hM : ∀ t β, ∃ γ ∈ M t, β < γ) :
    ∃ a, ∀ t, a ∈ closure (M t) := by
  choose F hF hlt using hM
  have hb (β : Rank T) : ∃ γ, ∀ t, F t β ≤ γ := by
    obtain ⟨γ, hγ⟩ := bddAbove_range fun t ↦ F t β
    exact ⟨γ, fun t ↦ hγ (mem_range_self t)⟩
  choose G hG using hb
  let u : ℕ → Rank T := fun n ↦ Nat.rec ⊥ (fun _ x ↦ max (Order.succ x) (G x)) n
  have hu (n) : u (n + 1) = max (Order.succ (u n)) (G (u n)) := rfl
  have hmono : StrictMono u := strictMono_nat_of_lt_succ fun n ↦
    (Order.lt_succ _).trans_le ((le_max_left _ _).trans (hu n).ge)
  have hlim := tendsto_atTop_isLUB hmono.monotone (isLUB_ciSup (bddAbove_range_nat u))
  refine ⟨⨆ n, u n, fun t ↦ ?_⟩
  have h1 (n) : u n ≤ F t (u n) := (hlt t (u n)).le
  have h2 (n) : F t (u n) ≤ u (n + 1) := (hG (u n) t).trans ((le_max_right _ _).trans (hu n).ge)
  exact mem_closure_of_tendsto (tendsto_of_tendsto_of_tendsto_of_le_of_le hlim
    (hlim.comp (Filter.tendsto_add_atTop_nat 1)) h1 h2) (.of_forall fun n ↦ hF t (u n))

end Rank

end TopologyByExample.OpenProblems.Resolved
