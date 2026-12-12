/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.PolishSpacesProperties
public import TopologyByExample.Theorems.RightOrderTopologies
public import TopologyByExample.Theorems.RightOrderSourceRepresentatives
public import TopologyByExample.Theorems.ClosedRayTopologies

/-!
# Fixed points in the two upper topologies

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public noncomputable section

open Set Topology TopologicalSpace Filter

namespace TopologyByExample

namespace FixedOrders

open RightOrderSourceRepresentatives WithUpper

private theorem upper_fixed {X : Type*} [LinearOrder X] [OrderBot X]
    (hs : ∀ u : ℕ → X, ∃ b, IsLUB (range u) b) : FixedPointProperty (WithUpper X) := by
  refine ⟨fun f hf ↦ ?_⟩
  let g : X → X := fun x ↦ ofUpper (f (toUpper x))
  have hg : Monotone g := fun x y h ↦ (IsUpper.specializes_iff (α := WithUpper X)).mp
    (((IsUpper.specializes_iff (α := WithUpper X)).mpr (show toUpper x ≤ toUpper y from h)).map hf)
  let u (n : ℕ) : X := g^[n] ⊥
  obtain ⟨b, hb⟩ := hs u
  have hu (n) : u (n + 1) = g (u n) := Function.iterate_succ_apply' _ _ _
  refine ⟨toUpper b, congrArg toUpper (show g b = b from le_antisymm ?_ ?_)⟩
  · by_contra! h
    have hn : f ⁻¹' Ioi (toUpper b) ∈ 𝓝 (toUpper b) :=
      (isOpen_Ioi.preimage hf).mem_nhds h
    have he : ∃ n, toUpper (u n) ∈ f ⁻¹' Ioi (toUpper b) := by
      rcases IsUpper.exists_Ioi_subset_of_mem_nhds hn with ⟨a, ha, hsub⟩ | h
      · by_contra! hh
        exact ha.not_ge (hb.2 (show ofUpper a ∈ upperBounds (range u) by
          rintro _ ⟨n, rfl⟩
          exact le_of_not_gt fun ht ↦ hh n (hsub ht)))
      · rw [h]
        exact ⟨0, trivial⟩
    obtain ⟨n, hn⟩ := he
    exact (show b < g (u n) from hn).not_ge ((hu n) ▸ hb.1 (mem_range_self (f := u) (n + 1)))
  · apply hb.2
    rintro _ ⟨n, rfl⟩
    cases n with
    | zero => exact bot_le
    | succ n =>
      rw [hu]
      exact hg (hb.1 (mem_range_self _))

/-- Increasing iterates have a supremum in the real interval. -/
theorem unit : FixedPointProperty (WithUpper (Icc (0 : ℝ) 1)) :=
  upper_fixed fun _ ↦ ⟨_, isLUB_sSup _⟩

/-- The countable ordinals admit suprema of all sequences. -/
theorem ordinal : FixedPointProperty (WithUpper OmegaOne) :=
  upper_fixed fun u ↦ ⟨_, isLUB_csSup (range_nonempty u)
    (OmegaOne.bddAbove_of_countable (countable_range _))⟩

/-- The successor map is monotone in the closed-ray topology. -/
theorem ordinal_free : ¬FixedPointProperty (WithUpperSet OmegaOne) := by
  intro h
  let f : WithUpperSet OmegaOne → WithUpperSet OmegaOne :=
    fun x ↦ WithUpperSet.toUpperSet (Order.succ (WithUpperSet.ofUpperSet x))
  have hm : Monotone f := fun _ _ hxy ↦ Order.succ_le_succ (α := OmegaOne) hxy
  obtain ⟨x, hx⟩ := h.out _ (IsUpperSet.monotone_iff_continuous.mp hm)
  exact (Order.lt_succ (WithUpperSet.ofUpperSet x)).ne' (congrArg WithUpperSet.ofUpperSet hx)

/-- The upper topology on the joined order admits a fixed point by countable iteration. -/
theorem joined : FixedPointProperty (WithUpper JoinedOrder) := by
  apply upper_fixed
  intro u
  let L : WithTop ℕ → JoinedOrder := fun n ↦ toLex (Sum.inl n)
  let R : ℕ → JoinedOrder := fun n ↦ toLex (Sum.inr (OrderDual.toDual n))
  have cases' (x : JoinedOrder) : (∃ n, L n = x) ∨ ∃ n, R n = x := by
    rcases h : ofLex x with n | n
    · exact .inl ⟨n, congrArg toLex h.symm⟩
    · exact .inr ⟨n, congrArg toLex h.symm⟩
  by_cases h : (R ⁻¹' range u).Nonempty
  · let n := sInf (R ⁻¹' range u)
    have hn := Nat.sInf_mem h
    refine ⟨R n, ⟨?_, fun _ hb ↦ hb hn⟩⟩
    intro x hx
    rcases cases' x with ⟨a, rfl⟩ | ⟨a, rfl⟩
    · exact Sum.Lex.inl_le_inr _ _
    · exact Sum.Lex.inr_le_inr_iff.mpr (Nat.sInf_le (show a ∈ R ⁻¹' range u from hx))
  let S := L ⁻¹' range u
  refine ⟨L (sSup S), ⟨?_, ?_⟩⟩
  · intro x hx
    rcases cases' x with ⟨a, rfl⟩ | ⟨a, rfl⟩
    · exact Sum.Lex.inl_le_inl_iff.mpr (le_sSup (s := S) hx)
    exact (h ⟨a, hx⟩).elim
  · intro x hx
    rcases cases' x with ⟨a, rfl⟩ | ⟨a, rfl⟩
    · exact Sum.Lex.inl_le_inl_iff.mpr (sSup_le fun i hi ↦
        Sum.Lex.inl_le_inl_iff.mp (hx (show L i ∈ range u from hi)))
    exact Sum.Lex.inl_le_inr _ _

private theorem upper_cont {X : Type*} [LinearOrder X] {f : WithUpper X → WithUpper X}
    (h : ∀ a : WithUpper X, IsOpen (f ⁻¹' Ioi a)) : Continuous f := by
  apply continuous_generateFrom_iff.mpr
  rintro _ ⟨a, rfl⟩
  rw [compl_Iic]
  exact h (toUpper a)

/-- The ordinary successor map is continuous in the upper topology. -/
theorem naturals : ¬FixedPointProperty (WithUpper ℕ) := by
  intro h
  let f (x : WithUpper ℕ) := toUpper (ofUpper x + 1)
  have hc : Continuous f := by
    apply upper_cont
    intro a
    induction a with | toUpper a =>
      cases a with
      | zero =>
        rw [show f ⁻¹' Ioi (toUpper (0 : ℕ)) = univ from eq_univ_of_forall
          fun x ↦ Nat.succ_pos (ofUpper x)]
        exact isOpen_univ
      | succ n =>
        convert isOpen_Ioi (a := toUpper n) using 1
        exact Set.ext fun x ↦ Nat.succ_lt_succ_iff
  obtain ⟨x, hx⟩ := h.out _ hc
  exact Nat.succ_ne_self _ (congrArg ofUpper hx)

/-- On the reverse order, the same map moves strictly downwards. -/
theorem reverseNaturals : ¬FixedPointProperty (WithUpper ℕᵒᵈ) := by
  intro h
  let f (x : WithUpper ℕᵒᵈ) := toUpper (OrderDual.toDual (OrderDual.ofDual (ofUpper x) + 1))
  have hc : Continuous f := by
    apply upper_cont
    intro a
    let n := OrderDual.ofDual (ofUpper a)
    convert isOpen_Ioi (a := toUpper (OrderDual.toDual (n - 1))) using 1
    ext x
    change OrderDual.ofDual (ofUpper x) + 1 < n ↔ OrderDual.ofDual (ofUpper x) < n - 1
    omega
  obtain ⟨x, hx⟩ := h.out _ hc
  exact Nat.succ_ne_self _ (congrArg (fun y ↦ OrderDual.ofDual (ofUpper y)) hx)

private abbrev Q := Icc (0 : ℚ) 1

private def step (x : Q) : Q :=
  ⟨(x.val + 1) / (x.val + 2), by
    have := x.property.1
    exact ⟨by positivity, div_le_one_of_le₀ (by linarith) (by positivity)⟩⟩

private theorem step_free (x : Q) : step x ≠ x := by
  intro h
  have hx := x.property.1
  have he : (x.val + 1) / (x.val + 2) = x.val := congrArg Subtype.val h
  have he' := (div_eq_iff (by positivity : x.val + 2 ≠ 0)).mp he
  have hi : Irrational (Real.sqrt 5) := by
    simpa using (show Nat.Prime 5 by decide).irrational_sqrt
  apply hi
  refine ⟨2 * x.val + 1, ?_⟩
  have hh : ((2 * x.val + 1 : ℚ) : ℝ) ^ 2 = 5 := by exact_mod_cast (by nlinarith :
    (2 * x.val + 1) ^ 2 = 5)
  rw [← hh, Real.sqrt_sq (by positivity)]

/-- A monotone rational fractional transformation with an irrational fixed point. -/
theorem closedRational : ¬FixedPointProperty (WithUpperSet (Icc (0 : ℚ) 1)) := by
  intro h
  let f (x : WithUpperSet Q) := WithUpperSet.toUpperSet (step (WithUpperSet.ofUpperSet x))
  have hm : Monotone step := by
    intro x y hxy
    have hx := x.property.1
    have hy := y.property.1
    change x.val ≤ y.val at hxy
    change (x.val + 1) / (x.val + 2) ≤ (y.val + 1) / (y.val + 2)
    rw [div_le_div_iff₀ (by positivity) (by positivity)]
    nlinarith
  obtain ⟨x, hx⟩ := h.out f (IsUpperSet.monotone_iff_continuous.mp fun _ _ h ↦ hm h)
  exact step_free _ (congrArg WithUpperSet.ofUpperSet hx)

/-- Strict superlevel sets of the transformation are open rays, empty or full. -/
theorem rightRational : ¬FixedPointProperty (WithUpper (Icc (0 : ℚ) 1)) := by
  intro h
  let f (x : WithUpper Q) := toUpper (step (ofUpper x))
  have hc : Continuous f := by
    apply upper_cont
    intro a
    let t := (ofUpper a).val
    by_cases h1 : t < 1
    · let b := (2 * t - 1) / (1 - t)
      have he (x : WithUpper Q) : x ∈ f ⁻¹' Ioi a ↔ b < (ofUpper x).val := by
        have hx := (ofUpper x).property.1
        change t < ((ofUpper x).val + 1) / ((ofUpper x).val + 2) ↔
          (2 * t - 1) / (1 - t) < (ofUpper x).val
        rw [lt_div_iff₀ (by positivity), div_lt_iff₀ (by linarith)]
        constructor <;> intro h <;> nlinarith
      rcases lt_trichotomy b 0 with hn | hn | hn
      · rw [show f ⁻¹' Ioi a = univ from eq_univ_of_forall fun x ↦
          (he x).mpr (hn.trans_le (ofUpper x).property.1)]
        exact isOpen_univ
      · convert isOpen_Ioi (a := toUpper (⟨0, by norm_num⟩ : Q)) using 1
        exact Set.ext fun x ↦ by rw [he, hn]; rfl
      by_cases h2 : b ≤ 1
      · exact (Set.ext (fun x ↦ he x) :
          f ⁻¹' Ioi a = Ioi (toUpper (⟨b, hn.le, h2⟩ : Q))) ▸ isOpen_Ioi
      rw [show f ⁻¹' Ioi a = ∅ from eq_empty_iff_forall_notMem.mpr fun x hx ↦
        h2 (((he x).mp hx).le.trans (ofUpper x).property.2)]
      exact isOpen_empty
    rw [show f ⁻¹' Ioi a = ∅ from eq_empty_iff_forall_notMem.mpr fun x hx ↦
      h1 ((show t < (ofUpper (f x)).val from hx).trans_le (ofUpper (f x)).property.2)]
    exact isOpen_empty
  obtain ⟨x, hx⟩ := h.out f hc
  exact step_free _ (congrArg ofUpper hx)

end FixedOrders

end TopologyByExample
