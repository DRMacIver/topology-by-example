/-
Copyright (c) 2026 Evgenii Pavlov. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Evgenii Pavlov
-/
module

public import TopologyByExample.OpenProblems.Resolved.CpOrdinalBase
import TopologyByExample.Theorems.ClopenFunctionSpaceTree
import TopologyByExample.Theorems.SparseTwin007
import Mathlib.SetTheory.Cardinal.Continuum

/-!
# Countably many colours recording initial segments at common jumps

At a jump b the whole pattern through b and any cut at or before b
are countable data, since the initial interval is compact second countable.
A single natural number records these data at all jumps of a given pattern.
Indeed, the jumps form a finite set and the power ℕ^[0,ω₁] is separable.
Only the data at common jumps have to agree for two patterns of the same colour.

This file was written by Codex (OpenAI's GPT-6 model) working under the direction
of Evgenii Pavlov.
-/

public section

open Set TopologicalSpace Cardinal

namespace TopologyByExample.OpenProblems.Resolved.CpOrdinalCover

variable {Γ : Finset ℚ}

private theorem finite_cuts {q : K → Γ → Bool} (hq : Continuous q) :
    {x | q x ≠ q (Order.succ x)}.Finite := by
  let v (r : Γ) (x : K) := if q x r then (1 : ℝ) else 0
  have hv (r : Γ) : Continuous (v r) :=
    (continuous_of_discreteTopology (f := fun b : Bool ↦ if b then (1 : ℝ) else 0)).comp
      ((continuous_apply r).comp hq)
  refine (finite_iUnion fun r ↦ CpOrdinal.finite_jumps (v r) (hv r)
    (1 / 2) (by norm_num)).subset ?_
  intro x hx
  obtain ⟨r, hr⟩ := Function.ne_iff.mp hx
  refine mem_iUnion.mpr ⟨r, ?_⟩
  change 1 / 2 < |v r (Order.succ x) - v r x|
  cases h : q x r <;> cases h' : q (Order.succ x) r <;>
    simp [h, h'] at hr <;> norm_num [v, h, h']

private theorem between {q : K → Γ → Bool} (hq : Continuous q) {x y : K}
    (hxy : x < y) (hne : q x ≠ q y) :
    ∃ b, x ≤ b ∧ b < y ∧ q b ≠ q (Order.succ b) := by
  obtain ⟨r, hr⟩ := Function.ne_iff.mp hne
  let v (t : K) := if q t r then (1 : ℝ) else 0
  have hv : Continuous v :=
    (continuous_of_discreteTopology (f := fun b : Bool ↦ if b then (1 : ℝ) else 0)).comp
      ((continuous_apply r).comp hq)
  have he : v x ≠ v y := by
    cases h : q x r <;> cases h' : q y r <;> simp [h, h'] at hr <;> norm_num [v, h, h']
  obtain ⟨b, hxb, hby, hb⟩ := CpOrdinal.exists_jump_between v hv hxy he
  exact ⟨b, hxb, hby, fun h ↦ hb (by simp only [v, h])⟩

/-- A nonconstant pattern takes its terminal value immediately after its last jump. -/
theorem last_cut {q : K → Γ → Bool} (hq : Continuous q) :
    (∀ x, q x = q ⊤) ∨
    ∃ b, q b ≠ q (Order.succ b) ∧ ∀ x, b < x → q x = q ⊤ := by
  by_cases h : ∀ x, q x = q ⊤
  · exact Or.inl h
  obtain ⟨x, hx⟩ := not_forall.mp h
  have hxt : x < ⊤ := lt_top_iff_ne_top.mpr fun e ↦ hx (congrArg q e)
  obtain ⟨d, _, _, hd⟩ := between hq hxt hx
  obtain ⟨b, hb⟩ := (finite_cuts hq).exists_maximalFor id _ ⟨d, hd⟩
  refine Or.inr ⟨b, hb.1, fun y hy ↦ ?_⟩
  by_contra hn
  have hyt : y < ⊤ := lt_top_iff_ne_top.mpr fun e ↦ hn (congrArg q e)
  obtain ⟨j, hj, _, hj'⟩ := between hq hyt hn
  exact (hy.trans_le hj).not_ge (hb.2 hj' (hy.le.trans hj))

private theorem small (b : K) (hb : b ≠ ⊤) : Countable (Iic b) := by
  obtain ⟨a, rfl⟩ := WithTop.ne_top_iff_exists.mp hb
  apply Set.Countable.to_subtype
  refine ((OmegaOne.countable_Iic a).image (fun x ↦ (x : K))).mono ?_
  intro x hx
  have ht : x ≠ ⊤ := ne_top_of_le_ne_top (show (a : K) ≠ ⊤ from WithTop.coe_ne_top) hx
  obtain ⟨y, rfl⟩ := WithTop.ne_top_iff_exists.mp ht
  exact ⟨y, WithTop.coe_le_coe.mp hx, rfl⟩

private theorem row (Γ : Finset ℚ) (b : K) :
    ∃ R : (K → Γ → Bool) → K → ℕ, ∀ q t p s,
      Continuous q → Continuous t → b ≠ ⊤ → R q p = R t s →
      (∀ x ≤ b, q x = t x) ∧ min p (Order.succ b) = min s (Order.succ b) := by
  classical
  by_cases hb : b = ⊤
  · exact ⟨fun _ _ ↦ 0, fun _ _ _ _ _ _ h ↦ (h hb).elim⟩
  have := small b hb
  have : CompactSpace (Iic b) := isCompact_iff_compactSpace.mp isClosed_Iic.isCompact
  have : Countable C(Iic b, Bool) := ClopenFunctionSpace.countable_binary
  let D := (Γ → C(Iic b, Bool)) × Option (Iic b)
  obtain ⟨enc, henc⟩ := Countable.exists_injective_nat D
  let tag (p : K) : Option (Iic b) := if h : p ≤ b then some ⟨p, h⟩ else none
  let G (q : K → Γ → Bool) (hq : Continuous q) (r : Γ) : C(Iic b, Bool) :=
    ⟨fun x ↦ q x.val r, (continuous_apply r).comp (hq.comp continuous_subtypeVal)⟩
  refine ⟨fun q p ↦ if h : Continuous q then enc (G q h, tag p) else 0,
    fun q t p s hq ht _ he ↦ ?_⟩
  simp only [dite_eq_left hq, dite_eq_left ht] at he
  have h := henc he
  have hf : G q hq = G t ht := congrArg Prod.fst h
  have hp : tag p = tag s := congrArg Prod.snd h
  refine ⟨fun x hx ↦ funext fun r ↦ DFunLike.congr_fun (congrFun hf r) ⟨x, hx⟩, ?_⟩
  let val (u : Option (Iic b)) : K := u.elim (Order.succ b) Subtype.val
  have hv (a : K) : val (tag a) = min a (Order.succ b) := by
    by_cases ha : a ≤ b
    · simp [tag, val, ha, min_eq_left (ha.trans (Order.le_succ _))]
    · simp [tag, val, ha, min_eq_right (Order.succ_le_of_lt (lt_of_not_ge ha))]
  rw [← hv, ← hv, hp]

private theorem sep : SeparableSpace (K → ℕ) := by
  have h : #OmegaOne ≤ 𝔠 := by
    change #(Ordinal.omega 1).ToType ≤ _
    rw [mk_toType, Ordinal.card_omega, ← Cardinal.succ_aleph0]
    exact Order.succ_le_of_lt aleph0_lt_continuum
  have hk : #K ≤ #(ℕ → Bool) := by
    change #(Option OmegaOne) ≤ _
    rw [mk_option, mk_arrow, lift_id, mk_bool, mk_nat, lift_id, two_power_aleph0]
    exact (add_le_add h (one_le_aleph0.trans aleph0_le_continuum)).trans_eq continuum_add_self
  obtain ⟨i⟩ := (le_def _ _).mp hk
  exact Solutions.CompactAbelian.separableSpace_pi_of_injective i i.injective

/-- The colours remember both a common initial segment and the position of the
assigned cutoff within that segment. -/
theorem colors (Γ : Finset ℚ) :
    ∃ χ : (K → Γ → Bool) → K → ℕ, ∀ q t p s b,
      Continuous q → Continuous t → q b ≠ q (Order.succ b) → t b ≠ t (Order.succ b) →
      χ q p = χ t s →
      (∀ x ≤ b, q x = t x) ∧ min p (Order.succ b) = min s (Order.succ b) := by
  classical
  have := sep
  obtain ⟨D, hD⟩ := exists_dense_seq (K → ℕ)
  choose R hR using row Γ
  have pick (q : K → Γ → Bool) (p : K) : ∃ n : ℕ, Continuous q →
      ∀ b, q b ≠ q (Order.succ b) → D n b = R b q p := by
    by_cases hq : Continuous q
    · obtain ⟨n, hn⟩ := hD.exists_mem_open (isOpen_set_pi (s := fun b ↦ {R b q p})
        (finite_cuts hq) (fun _ _ ↦ isOpen_discrete _)) ⟨fun b ↦ R b q p, fun _ _ ↦ rfl⟩
      exact ⟨n, fun _ ↦ hn⟩
    · exact ⟨0, fun h ↦ (hq h).elim⟩
  choose χ hχ using pick
  refine ⟨χ, fun q t p s b hq ht h1 h2 he ↦ hR b q t p s hq ht ?_ ?_⟩
  · intro e
    subst b
    exact h1 (by rw [Order.succ_top])
  · rw [← hχ q p hq b h1, ← hχ t s ht b h2, he]

end TopologyByExample.OpenProblems.Resolved.CpOrdinalCover
