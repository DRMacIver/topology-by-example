/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module


public import TopologyByExample.OpenProblems.Resolved.CccIncidence.Core

/-!
# Inner expansions at each closed row

Each row contains an increasing sequence of point ordinals, since it
contains all deeper rows. Apply selection and reindex the result so
that the nth neighbourhood comes from a selected index greater than n.

This file was written by GPT-6.3 Astra (OpenAI's AI model) working under the direction of
Deklan Webster.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing.ENS

open TransitiveModel ProperIteration

variable {V : Set ZFSet.{u}} [TransitiveModel V]
namespace BasicSpace

variable {D A B U W K S F H E a c f g x y w α β γ δ κ : ZFSet.{u}}

open RowHitting

/-- The values of an internal list of length less than ω₁ are bounded. -/
theorem values_bound (hd : δ ∈ aleph1In V) (hf : f ∈ V)
    (hff : ZFSet.IsFunc δ (aleph1In V) f) :
    ∃ γ ∈ aleph1In V, ∀ i ∈ δ, apply f i ∈ γ := by
  obtain ⟨γ, hg, h⟩ := exists_countable_bound (trans aleph1In_mem hd)
    (isCountableIn_of_mem_aleph1In hd) (R := fun i x ↦ ZFSet.pair i x ∈ f)
    (by zfdef) fun i hi ↦ ⟨_, apply_mem_codomain hff hi, edge hff hi⟩
  refine ⟨γ, hg, fun i hi ↦ ?_⟩
  obtain ⟨x, hx, he⟩ := h _ hi
  rwa [apply_eq_of_mem (isFunction_of_isFunc hff) he]

/-- The rows contain points arbitrarily high in the underlying ordinal. -/
theorem above (h : Cores κ D F) (hl : IsLimitOrdinal κ) (ha : α ∈ κ) (hb : β ∈ κ) :
    ∃ x ∈ κ, α ∈ x ∧ ZFSet.pair β x ∈ F := by
  obtain ⟨γ, hg, ht⟩ := threshold hl.1 ha hb
  have hs := hl.2.2 _ hg
  obtain ⟨h₁, h₂⟩ := ht _ hs (ZFSet.mem_insert _ _)
  obtain ⟨x, hx, he⟩ := h.1 _ hs
  refine ⟨x, hx, ?_, h.2.1 _ hb _ hs h₂ _ hx he⟩
  have hn := h.2.2.1 _ hs _ hx he
  rcases (hl.1.mem ha).mem_trichotomous (hl.1.mem hx) with hm | rfl | hm
  · exact hm
  · exact (hn h₁).elim
  exact (hn ((hl.1.mem hs).isTransitive.mem_trans hm h₁)).elim

/-- Choose an increasing sequence inside one row. -/
theorem sequence (h : Cores (aleph1In V) D F) (hv : F ∈ V) (hb : β ∈ aleph1In V) :
    ∃ f ∈ V, ZFSet.IsFunc ZFSet.omega (aleph1In V) f ∧ Escapes V ZFSet.omega ZFSet.omega f ∧
      ∀ n ∈ ZFSet.omega, ZFSet.pair β (apply f n) ∈ F := by
  have h1 : aleph1In V ∈ V := aleph1In_mem
  have hw : ZFSet.omega ∈ V := omega_mem
  have hb' := trans h1 hb
  let R (n g y : ZFSet.{u}) := ZFSet.pair β y ∈ F ∧
    ∀ i ∈ n, ∀ x ∈ aleph1In V, ZFSet.pair i x ∈ g → x ∈ y
  obtain ⟨f, hf, hff, ht⟩ := exists_recursion_of_definable hw isOrdinal_omega h1
    omega_mem_aleph1In (R := R) (by unfold R; zfdef)
  have step (n) (hn : n ∈ ZFSet.omega) : R n (restrict f n) (apply f n) := by
    have hr := CohenSymmetry.restrict_func hff (isOrdinal_omega.isTransitive _ hn)
    obtain ⟨α, ha, hp⟩ := values_bound (omega_subset_aleph1In hn)
      (restrict_mem hf (trans hw hn)) hr
    obtain ⟨x, hx, hax, hx'⟩ := above h isLimitOrdinal_aleph1In ha hb
    refine ht n hn ⟨x, hx, hx', fun i hi y _ he ↦ ?_⟩
    rw [← apply_eq_of_mem (isFunction_of_isFunc hr) he]
    exact (isOrdinal_aleph1In.mem hx).isTransitive.mem_trans (hp _ hi) hax
  refine ⟨f, hf, hff, ?_, fun n hn ↦ (step n hn).1⟩
  intro x hx
  by_cases he : ∃ m ∈ ZFSet.omega, ZFSet.pair m x ∈ f
  · obtain ⟨m, hm, he⟩ := he
    refine ⟨m, hm, fun n hn hmn h' ↦ ZFSet.mem_irrefl x ?_⟩
    have hx' := (step n hn).2 _ hmn x hx (pair_mem_restrict.mpr ⟨he, hmn⟩)
    rwa [apply_eq_of_mem (isFunction_of_isFunc hff) h'] at hx'
  exact ⟨_, ZFSet.omega_zero, fun n hn _ h ↦ he ⟨n, hn, h⟩⟩

/-- A sequence of basic open sets meeting the row and tending to one of its points. -/
def Converges (κ D F β c : ZFSet.{u}) : Prop :=
  ZFSet.IsFunc ZFSet.omega D c ∧
  (∀ n ∈ ZFSet.omega, ∀ U ∈ D, ZFSet.pair n U ∈ c → ∃ y ∈ U, ZFSet.pair β y ∈ F) ∧
  ∃ w ∈ κ, ZFSet.pair β w ∈ F ∧ ∀ U ∈ D, w ∈ U →
    ∃ m ∈ ZFSet.omega, ∀ n ∈ ZFSet.omega, m ∈ n → ∀ W ∈ D, ZFSet.pair n W ∈ c → W ⊆ U

/-- One inner expansion at a specified stage. -/
theorem converges (h : Cores (aleph1In V) D F) (hs : Selection V D)
    (hd : D ∈ V) (hv : F ∈ V) (hb : β ∈ aleph1In V) :
    ∃ c ∈ powersetIn V (ZFSet.prod ZFSet.omega D), Converges (aleph1In V) D F β c := by
  have hw : ZFSet.omega ∈ V := omega_mem
  obtain ⟨f, hf, hff, he, hF⟩ := sequence h hv hb
  have hc : ZFSet.omega ∈ cofinals V ZFSet.omega := ZFSet.mem_sep.mpr
    ⟨(mem_powersetIn hw).mpr ⟨hw, fun _ h ↦ h⟩, fun _ h ↦
      ⟨_, ZFSet.omega_succ h, ZFSet.mem_insert _ _⟩⟩
  obtain ⟨B, hB, hsub, w, hw', g, hg, hn⟩ := hs _ omega_mem_aleph1In
    isLimitOrdinal_omega _ hc _ hf hff he
  have hB' := trans (cofinals_mem hw) hB
  let R (n U : ZFSet.{u}) := ∃ i ∈ B, n ∈ i ∧ ZFSet.pair i U ∈ g
  obtain ⟨c, hc, hcf, ht⟩ := exists_selector_of_definable hw hd
    (P := R) (by unfold R; zfdef) fun n h ↦ by
      obtain ⟨i, hi, hni⟩ := (ZFSet.mem_sep.mp hB).2 _ h
      exact ⟨_, apply_mem_codomain hn.1 hi, i, hi, hni, edge hn.1 hi⟩
  have hp {n U} (hm : n ∈ ZFSet.omega) (hu : ZFSet.pair n U ∈ c) : R n U :=
    apply_eq_of_mem (isFunction_of_isFunc hcf) hu ▸ ht n hm
  refine ⟨c, (mem_powersetIn (prod_mem hw hd)).mpr ⟨hc, hcf.1⟩, hcf, ?_, w, hw', ?_, ?_⟩
  · intro n hm U _ hu
    obtain ⟨i, hi, _, hi'⟩ := hp hm hu
    exact ⟨_, hn.2.1 _ hi _ (edge hff (hsub hi)) _ hi', hF _ (hsub hi)⟩
  · by_contra h'
    obtain ⟨U, hu, hwu, h'⟩ := h.2.2.2.1 β hb _ hw' h'
    obtain ⟨m, hm, hh⟩ := hn.2.2 _ hu hwu
    obtain ⟨i, hi, hmi⟩ := (ZFSet.mem_sep.mp hB).2 _ hm
    exact h' _ (hh _ hi hmi _ (edge hn.1 hi)
      (hn.2.1 _ hi _ (edge hff (hsub hi)) _ (edge hn.1 hi))) (hF _ (hsub hi))
  intro U hu hwu
  obtain ⟨m, hm, hh⟩ := hn.2.2 _ hu hwu
  refine ⟨m, hm, fun n hn' hmn W _ he ↦ ?_⟩
  obtain ⟨i, hi, hni, hi'⟩ := hp hn' he
  exact hh _ hi ((isOrdinal_omega.mem (hsub hi)).isTransitive.mem_trans hmn hni) _ hi'

end BasicSpace

end TopologyByExample.Forcing.ENS
