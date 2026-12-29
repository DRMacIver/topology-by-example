/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.OpenProblems.Resolved.NormalRanks.Principle
public import TopologyByExample.OpenProblems.Resolved.NormalRanks.Bounded
import Mathlib.Tactic

/-!
# Cardinal bounds for the scale at the successor of ℵω

As in the construction for TBE-OP-0261, cover each initial segment
of the indexing ordinal by countably many small sets. Here the
coordinate cardinals are the finite uncountable alephs.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

namespace TopologyByExample.OpenProblems.Resolved.NormalRanks

open Set Filter
open Cardinal hiding univ

namespace ScaleConstruction

/-- The singular cardinal. -/
def μ : Cardinal.{0} := aleph Ordinal.omega0

/-- The coordinate cardinals. -/
def κ (n : ℕ) : Cardinal.{0} := Order.succ (aleph (n : Ordinal.{0}))

/-- The length of the scale. -/
def lam : Cardinal.{0} := Order.succ μ

theorem reg (n : ℕ) : (κ n).IsRegular := isRegular_succ (aleph0_le_aleph _)

theorem uncountable (n : ℕ) : ℵ₀ < κ n :=
  (aleph0_le_aleph _).trans_lt (Order.lt_succ _)

theorem mono : StrictMono κ := by
  intro m n h
  exact Order.succ_lt_succ (aleph_lt_aleph.mpr (by exact_mod_cast h))

theorem lt_μ (n : ℕ) : κ n < μ := by
  rw [κ, succ_aleph, μ, aleph_lt_aleph, ← Nat.cast_succ]
  exact Ordinal.natCast_lt_omega0 _

theorem reg_lam : lam.IsRegular := isRegular_succ (aleph0_le_aleph _)

theorem below_lam : μ < lam := Order.lt_succ _

theorem eventual_size {c : Cardinal.{1}} (hc : c < lift.{1} μ) :
    ∀ᶠ n in atTop, c < lift.{1} (κ n) := by
  rw [μ, lift_aleph, Ordinal.lift_omega0] at hc
  obtain ⟨a, ha, h⟩ :=
    (isNormal_aleph.lt_iff_exists_lt Ordinal.isSuccLimit_omega0).mp hc
  obtain ⟨n, rfl⟩ := Ordinal.lt_omega0.mp ha
  have hn : c < lift.{1} (κ n) :=
    h.trans (by simp [κ])
  exact eventually_atTop.mpr ⟨n, fun m hm ↦ hn.trans_le (Cardinal.lift_le.mpr (mono.monotone hm))⟩

/-- Cover an initial segment, with the nth piece of size below κ n. -/
theorem layers {δ : Ordinal.{0}} (hd : δ < lam.ord) :
    ∃ T : ℕ → Set (Iio δ), (∀ n, #(T n) < lift.{1} (κ n)) ∧
      ∀ β : Iio δ, ∀ᶠ n in atTop, β ∈ T n := by
  have h : #(Iio δ) ≤ #(Iio μ.ord) := by
    rw [Ordinal.cardinalMk_Iio, Ordinal.cardinalMk_Iio, card_ord, Cardinal.lift_le]
    exact Order.le_of_lt_succ (lt_ord.mp hd)
  obtain ⟨e⟩ := h
  refine ⟨fun n ↦ {β | (e β).val < (aleph (n : Ordinal.{0})).ord}, fun n ↦ ?_, fun β ↦ ?_⟩
  · refine lt_of_le_of_lt (b := #(Iio (aleph (n : Ordinal.{0})).ord)) ?_ ?_
    · refine mk_le_of_injective (f := fun j ↦ ⟨(e j.val).val, j.property⟩) ?_
      intro i j he
      have hval := congrArg Subtype.val he
      exact Subtype.ext (e.injective (Subtype.ext hval))
    rw [Ordinal.cardinalMk_Iio, card_ord, lift_lt]
    exact Order.lt_succ _
  obtain ⟨a, ha, hh⟩ := (isNormal_aleph.lt_iff_exists_lt Ordinal.isSuccLimit_omega0).mp
    (lt_ord.mp (e β).property)
  obtain ⟨n, rfl⟩ := Ordinal.lt_omega0.mp ha
  refine eventually_atTop.mpr ⟨n, fun m hm ↦ lt_ord.mpr (hh.trans_le ?_)⟩
  exact aleph_le_aleph.mpr (by exact_mod_cast hm)

/-- The full product of the coordinate ordinals. -/
abbrev Product := {g : ℕ → Ordinal.{0} // ∀ n, g n < (κ n).ord}

instance : Nonempty Product := ⟨⟨fun _ ↦ 0, fun n ↦ (high_ord (reg n) (uncountable n)).1⟩⟩

theorem enumerate (h : 2 ^ μ = lam) :
    ∃ u : Ordinal.{0} → Product, ∀ g, ∃ α < lam.ord, u α = g := by
  let code (g : Product) (n : ℕ) : Iio μ.ord := ⟨g.val n,
    (g.property n).trans (ord_strictMono (lt_μ n))⟩
  have hinj : Function.Injective code := fun _ _ he ↦ Subtype.ext (funext fun n ↦
    congrArg Subtype.val (congrFun he n))
  have hp : μ ^ ℵ₀ ≤ lam := by
    rw [← h, ← power_self_eq (show ℵ₀ ≤ μ from aleph0_le_aleph _)]
    exact power_le_power_left (ne_of_gt (aleph0_pos.trans_le (aleph0_le_aleph _)))
      (aleph0_le_aleph _)
  have hcard : #Product ≤ #(Iio lam.ord) := by
    refine (mk_le_of_injective hinj).trans ?_
    simpa [mk_arrow, lift_power] using Cardinal.lift_le.{1,0}.mpr hp
  obtain ⟨f⟩ := hcard
  let d (g) := (f g).val
  have hd : Function.Injective d := fun _ _ h ↦ f.injective (Subtype.ext h)
  exact ⟨Function.invFun d, fun g ↦ ⟨_, (f g).property, Function.leftInverse_invFun hd g⟩⟩

end ScaleConstruction

end TopologyByExample.OpenProblems.Resolved.NormalRanks
