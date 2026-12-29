/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.PPoint.Basic
public import TopologyByExample.Forcing.PPoint.LimitDecide
public import TopologyByExample.Forcing.PPoint.LimitDense

/-!
# Reduction to one color on a tail of the iteration

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing.PPointLimit

variable {M : CTM.{u}} {κ : ZFSet.{u}} {S : CSIterSpec M κ}
  {β k l r s t p q D E U B : ZFSet.{u}}
  {hβ : β ∈ insert κ κ} {hk : k ∈ insert κ κ} {hl : l ∈ insert κ κ}

/-- The old ultrafilter generates an ultrafilter in V. -/
def Generates (V : Set ZFSet.{u}) (U : ZFSet.{u}) : Prop :=
  ∀ X ∈ V, X ⊆ ZFSet.omega → ∃ A ∈ U, A ⊆ X ∨ A ∩ X = ∅

/-- A P-point generates an ultrafilter in its own model. -/
theorem _root_.TopologyByExample.Forcing.IsPPointIn.generates
    {V : Set ZFSet.{u}} [TransitiveModel V] (hu : IsPPointIn V U) : Generates V U := by
  intro x hx hsub
  rcases hu.dichotomy hx hsub with h | h
  · exact ⟨_, h, .inl fun _ hk ↦ hk⟩
  refine ⟨_, h, .inr ?_⟩
  ext i
  simp only [ZFSet.notMem_empty, iff_false, ZFSet.mem_inter]
  exact fun hi ↦ (ZFSet.mem_sdiff.mp hi.1).2 hi.2

/-- Every earlier generic extension sees the ground ultrafilter
generate an ultrafilter. -/
def Earlier (S : CSIterSpec M κ) {β : ZFSet.{u}} (hβ : β ∈ insert κ κ) (U : ZFSet.{u}) :
    Prop := ∀ k (h : k ∈ β) (G : Set ZFSet.{u})
    (hG : IsGeneric (P S (ZFSet.mem_insert_of_mem κ (csIter_subset_kappa S hβ h))) G),
      Generates (M.extend _ hG).carrier U

private theorem read_bits {V : Set ZFSet.{u}} [TransitiveModel V] {f X : ZFSet.{u}}
    (hf : f ∈ V) (hF : ZFSet.IsFunc ZFSet.omega X f) (hd : D ∈ V) :
    ∃ Y ∈ V, Y ⊆ ZFSet.omega ∧
      ∀ i ∈ ZFSet.omega, i ∈ Y ↔ ZFSet.pair (apply f (insert i i)) i ∈ D := by
  have ht := TransitiveModel.trans (M := V)
  have he := TransitiveModel.nonempty (M := V)
  have hw : ZFSet.omega.{u} ∈ V := TransitiveModel.omega_mem
  let T (i) := ∃ j ∈ ZFSet.omega, j = insert i i ∧
    ∃ a ∈ ran f, ZFSet.pair j a ∈ f ∧ ZFSet.pair a i ∈ D
  have ht' : Definable1 V T :=
    (Delta0Pred.bex_const ht hw ((Delta0Pred.isSucc ht he 1 0).and
      (Delta0Pred.bex_const ht (ran_mem hf) ((Delta0Pred.pair_mem_const ht he hf 1 0).and
        (Delta0Pred.pair_mem_const ht he hd 0 2))))).toDefinable
  refine ⟨_, TransitiveModel.sep_mem_of_definable ht' hw, ZFSet.sep_subset, fun i hi ↦ ?_⟩
  rw [ZFSet.mem_sep, and_iff_right hi]
  constructor
  · rintro ⟨_, _, rfl, a, _, ha, hd⟩
    rwa [apply_eq_of_mem (isFunction_of_isFunc hF) ha]
  intro hd
  have h := ZFSet.omega_succ hi
  have ha := pair_apply_mem (isFunction_of_isFunc hF) ((dom_eq_of_isFunc hF).symm ▸ h)
  exact ⟨_, h, rfl, _, mem_ran.mpr ⟨_, ha⟩, ha, hd⟩

/-- A projection at a preserving stage always admits finite approximations
in one of the two colors. -/
theorem Decisions.colour (h : Decisions (P S hβ) D E) (hh : Earlier S hβ U)
    (hu : IsPPointIn M.carrier U) (hkβ : k ∈ β) (hr : r ∈ (P S hβ).P) :
    ∃ s, (P S hβ).Le s r ∧ ∃ B ∈ U, App (P S hβ) D k s B ∨ App (P S hβ) E k s B := by
  have hk := ZFSet.mem_insert_of_mem κ (csIter_subset_kappa S hβ hkβ)
  have hb := (csIter_isOrdinal S hβ).isTransitive _ hkβ
  obtain ⟨G, hG, hg⟩ := exists_generic M (P S hk) (res_mem hk hr)
  obtain ⟨f, hf, hF, h0, hstep⟩ := h.sequence hb hG hr hg
  have hD : D ∈ (M.extend _ hG).carrier := subset_genericExtension _ hG.one_mem h.yes.mem
  obtain ⟨Y, hy, hys, hread⟩ := read_bits hf hF hD
  obtain ⟨B, hB, hcase⟩ := hh k hkβ G hG Y hy hys
  let g (n : ℕ) := apply f (zfNat n)
  have hs (i) : g i ∈ (P S hβ).P ∧ restrict (g i) k ∈ G :=
    ZFSet.mem_sep.mp (apply_mem_codomain hF (zfNat_mem_omega i))
  have hle {i j : ℕ} (hij : i ≤ j) : (P S hβ).Le (g j) (g i) := by
    induction hij with
    | refl => exact (P S hβ).le_refl _ (hs _).1
    | @step j _ ih => exact (hstep _ (zfNat_mem_omega j)).1.trans ih
  have hgr (m) : (P S hβ).Le (g m) r := by
    have heq : g 0 = r := h0
    rw [← heq]
    exact hle (i := 0) (j := m) (Nat.zero_le m)
  rcases hcase with hby | hby
  · obtain ⟨s, hsr, ha⟩ := app_of_generic hb h.yes (hu.mem_model hB) hr hG hg fun n hn ↦ by
      obtain ⟨m, rfl⟩ := mem_omega_iff.mp hn
      refine ⟨_, hgr m, (hs m).2, fun i hi him ↦ ?_⟩
      obtain ⟨j, rfl⟩ := mem_omega_iff.mp (hu.subset hB hi)
      exact h.yes.mono (hle (i := j+1) (j := m) (zfNat_mem_iff.mp him))
        ((hread _ (zfNat_mem_omega j)).mp (hby hi))
    exact ⟨s, hsr, B, hB, .inl ha⟩
  obtain ⟨s, hsr, ha⟩ := app_of_generic hb h.no (hu.mem_model hB) hr hG hg fun n hn ↦ by
    obtain ⟨m, rfl⟩ := mem_omega_iff.mp hn
    refine ⟨_, hgr m, (hs m).2, fun i hi him ↦ ?_⟩
    obtain ⟨j, rfl⟩ := mem_omega_iff.mp (hu.subset hB hi)
    refine h.no.mono (hle (i := j+1) (j := m) (zfNat_mem_iff.mp him)) ?_
    rcases (hstep _ (zfNat_mem_omega j)).2 with hd | he
    · have hx := (hread _ (zfNat_mem_omega j)).mpr hd
      exact (ZFSet.notMem_empty _ (hby ▸ ZFSet.mem_inter.mpr ⟨hi, hx⟩)).elim
    exact he
  exact ⟨s, hsr, B, hB, .inr ha⟩

/-- On a tail of stages and a cone of conditions, dense approximability
in a single color. -/
structure OneColour (S : CSIterSpec M κ) {β : ZFSet.{u}} (hβ : β ∈ insert κ κ)
    (D U k p : ZFSet.{u}) : Prop where
  table : Table (P S hβ) D
  mem : k ∈ β
  condition : p ∈ (P S hβ).P
  initial : ∃ B ∈ U, App (P S hβ) D k p B
  dense : ∀ l ∈ β, k ⊆ l → ∀ u, (P S hβ).Le u p →
    ∃ s, (P S hβ).Le s u ∧ ∃ B ∈ U, App (P S hβ) D l s B

/-- If positive approximation fails at a stage, negative approximation
works everywhere below that condition at all later stages. -/
theorem Decisions.one_colour (h : Decisions (P S hβ) D E) (hh : Earlier S hβ U)
    (hu : IsPPointIn M.carrier U) (hne : β ≠ ∅) (hr : r ∈ (P S hβ).P) :
    ∃ k p, (P S hβ).Le p r ∧ (OneColour S hβ D U k p ∨ OneColour S hβ E U k p) := by
  let Pos (k u) := ∃ s, (P S hβ).Le s u ∧ ∃ B ∈ U, App (P S hβ) D k s B
  by_cases hc : ∀ k ∈ β, ∀ u, (P S hβ).Le u r → Pos k u
  · obtain ⟨k, hk⟩ := (ZFSet.eq_empty_or_nonempty β).resolve_left hne
    obtain ⟨p, hpr, hi⟩ := hc k hk r ((P S hβ).le_refl _ hr)
    exact ⟨k, p, hpr, .inl ⟨h.yes, hk, hpr.mem_left, hi,
      fun l hl _ u hu ↦ hc l hl u (hu.trans hpr)⟩⟩
  push Not at hc
  obtain ⟨k, hk, u, hur, hbad⟩ := hc
  have hneg (l) (hl : l ∈ β) (hkl : k ⊆ l) (t) (ht : (P S hβ).Le t u) :
      ∃ s, (P S hβ).Le s t ∧ ∃ B ∈ U, App (P S hβ) E l s B := by
    obtain ⟨s, hs, B, hB, ha | ha⟩ := h.colour hh hu hl ht.mem_left
    · exact (hbad ⟨s, hs.trans ht, B, hB, ha.earlier hkl
        ((csIter_isOrdinal S hβ).isTransitive _ hl)
        (ZFSet.mem_insert_of_mem _ (csIter_subset_kappa S hβ hk))
        (ZFSet.mem_insert_of_mem _ (csIter_subset_kappa S hβ hl))⟩).elim
    exact ⟨s, hs, B, hB, ha⟩
  obtain ⟨p, hp, hi⟩ := hneg k hk (fun _ h ↦ h) u ((P S hβ).le_refl _ hur.mem_left)
  exact ⟨k, p, hp.trans hur, .inr ⟨h.no, hk, hp.mem_left, hi,
    fun l hl hkl t ht ↦ hneg l hl hkl t (ht.trans hp)⟩⟩

end TopologyByExample.Forcing.PPointLimit
