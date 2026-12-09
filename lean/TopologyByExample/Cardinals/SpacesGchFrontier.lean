/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Cardinals.SpacesGchSuccessors

/-!
# Phase 4 Frontier Families for the Classic Six

This module adds three families resolving 19 additional GCH-core profiles (12 in pure ZFC and 7
under GCH), bringing total verified GCH-core coverage to `286 / 304` (`274 / 304` in pure ZFC):

1. **`SingDenseOnePoint μ` + `IndepTailApex`** (pure ZFC, +11 profiles of Q-II): for any sequence
   `μ : ℕ → Cardinal.{0}` with `ℵ₀ ≤ μ 0` and `∀ n, 2 ^ μ n ≤ μ (n + 1)`, setting
   `κ = Cardinal.sum μ` (e.g. `bethOmega` or `bethOmega2`), builds a `σ`-compact dense subset `K`
   of size `≤ κ` inside `(∀ n, (μ n).out) → Bool ≃ₜ CantorCube (2 ^ κ)`. Adjoining the indicator
   family `E` and `0` gives a Tychonoff ccc Lindelöf space `Y` with `d(Y) = κ`, `card(Y) = 2 ^ κ`,
   and a full `DiscreteWitness`; `IndepTailApex Y` realizes
   `(ℵ₀, κ, 2 ^ (2 ^ κ), ℵ₀, 2 ^ (2 ^ κ), 2 ^ κ)`.
2. **`BernsteinBetaN`** (pure ZFC, +1 profile of Q-III) and **`BernsteinSigCant κ`** (GCH, +6
   profiles of Q-III): Bernstein-partition refinements of `Ultrafilter ℕ` and
   `SigmaZero κ × CantorCube (2 ^ κ)` splitting the remainder into a dispersed discrete witness `E`
   and a base-topology set `Z` hitting every large closed subset, yielding `L ≤ 2 ^ κ` and, via
   `IndepTailApex`, `(ℵ₀, κ, 2 ^ (2 ^ (2 ^ κ)), 2 ^ κ, 2 ^ (2 ^ (2 ^ κ)), 2 ^ (2 ^ κ))`.
3. **`FirstCountableCMaxL`** (GCH, +1 profile of Q-IV): the elementary `T₂` space `ω₁ ⊕ ω₂`
   built from a CH-universal pairing `N : [ω₁]^2 → ℕ` and a GCH-undominated compatible family
   `g : ω₂ → (ω₁ → ℕ)`, realizing `(2 ^ 𝔠, 2 ^ 𝔠, 2 ^ 𝔠, 𝔠, ℵ₀, 2 ^ 𝔠)`.

This file was written by Gemini (Google's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public section

open Set Function Cardinal
open scoped Cardinal Topology

namespace TopologyByExample.Cardinals

/-! ### Part 1: Singular Strong-Limit `σ`-Compact Dense Subspace (`SingDenseOnePoint`) -/

/-- A strong-limit Beth sequence starting from an infinite cardinal `κ₀`. -/
noncomputable def bethSeqFrom (κ₀ : Cardinal.{0}) : ℕ → Cardinal.{0}
  | 0 => κ₀
  | n + 1 => (2 : Cardinal.{0}) ^ bethSeqFrom κ₀ n

theorem bethSeqFrom_step (κ₀ : Cardinal.{0}) (n : ℕ) :
    (2 : Cardinal.{0}) ^ bethSeqFrom κ₀ n ≤ bethSeqFrom κ₀ (n + 1) := le_rfl

/-- Second singular strong limit `ℶ_{ω·2}` strictly above `2 ^ (2 ^ bethOmega)`. -/
noncomputable def bethOmega2 : Cardinal.{0} :=
  Cardinal.sum (bethSeqFrom ((2 : Cardinal.{0}) ^ ((2 : Cardinal.{0}) ^ bethOmega)))

theorem two_pow_two_pow_bethOmega_lt_bethOmega2 :
    (2 : Cardinal.{0}) ^ ((2 : Cardinal.{0}) ^ bethOmega) < bethOmega2 := by
  let κ₀ := (2 : Cardinal.{0}) ^ ((2 : Cardinal.{0}) ^ bethOmega)
  calc
    κ₀ < (2 : Cardinal.{0}) ^ κ₀ := Cardinal.cantor κ₀
    _ = bethSeqFrom κ₀ 1 := rfl
    _ ≤ Cardinal.sum (bethSeqFrom κ₀) := Cardinal.le_sum (bethSeqFrom κ₀) 1

/-- Index type `∀ n : ℕ, (μ n).out` of cardinality `2 ^ (Cardinal.sum μ)` in pure ZFC. -/
abbrev SingIdx (μ : ℕ → Cardinal.{0}) : Type :=
  ∀ n : ℕ, (μ n).out

theorem sing_strictMono {μ : ℕ → Cardinal.{0}} (hstep : ∀ n, (2 : Cardinal.{0}) ^ μ n ≤ μ (n + 1)) :
    StrictMono μ :=
  strictMono_nat_of_lt_succ fun n ↦ lt_of_lt_of_le (Cardinal.cantor (μ n)) (hstep n)

theorem sing_aleph0_le {μ : ℕ → Cardinal.{0}} (h0 : (ℵ₀ : Cardinal.{0}) ≤ μ 0)
    (hstep : ∀ n, (2 : Cardinal.{0}) ^ μ n ≤ μ (n + 1)) (n : ℕ) :
    (ℵ₀ : Cardinal.{0}) ≤ μ n :=
  h0.trans ((sing_strictMono hstep).monotone (Nat.zero_le n))

theorem sing_aleph0_le_sum {μ : ℕ → Cardinal.{0}} (h0 : (ℵ₀ : Cardinal.{0}) ≤ μ 0) :
    (ℵ₀ : Cardinal.{0}) ≤ Cardinal.sum μ :=
  h0.trans (Cardinal.le_sum μ 0)

theorem sing_lt_sum {μ : ℕ → Cardinal.{0}} (hstep : ∀ n, (2 : Cardinal.{0}) ^ μ n ≤ μ (n + 1))
    (n : ℕ) : μ n < Cardinal.sum μ :=
  lt_of_lt_of_le ((sing_strictMono hstep) (Nat.lt_succ_self n)) (Cardinal.le_sum μ (n + 1))

theorem sing_exists_lt_of_lt_sum {μ : ℕ → Cardinal.{0}} (h0 : (ℵ₀ : Cardinal.{0}) ≤ μ 0)
    {ν : Cardinal.{0}} (hν : ν < Cardinal.sum μ) : ∃ n : ℕ, ν < μ n := by
  by_contra hall
  push Not at hall
  have hle : Cardinal.sum μ ≤ max (ℵ₀ : Cardinal.{0}) ν := by
    calc
      Cardinal.sum μ ≤ Cardinal.sum (fun _ : ℕ ↦ max (ℵ₀ : Cardinal.{0}) ν) :=
        Cardinal.sum_le_sum _ _ fun n ↦ (hall n).trans (le_max_right _ _)
      _ = #ℕ * max (ℵ₀ : Cardinal.{0}) ν := by
        rw [Cardinal.sum_const, Cardinal.lift_id, Cardinal.lift_id]
      _ = max (ℵ₀ : Cardinal.{0}) ν := by
        rw [Cardinal.mk_nat, Cardinal.mul_eq_max le_rfl (le_max_left _ _),
          max_eq_right (le_max_left _ _)]
  have h0le : (ℵ₀ : Cardinal.{0}) ≤ ν := h0.trans (hall 0)
  rw [max_eq_right h0le] at hle
  exact not_le.mpr hν hle

theorem mk_singIdx {μ : ℕ → Cardinal.{0}} (h0 : (ℵ₀ : Cardinal.{0}) ≤ μ 0)
    (hstep : ∀ n, (2 : Cardinal.{0}) ^ μ n ≤ μ (n + 1)) :
    #(SingIdx μ) = (2 : Cardinal.{0}) ^ Cardinal.sum μ := by
  have hκ : (ℵ₀ : Cardinal.{0}) ≤ Cardinal.sum μ := sing_aleph0_le_sum h0
  refine le_antisymm ?_ ?_
  · calc
      #(SingIdx μ) = Cardinal.prod (fun n : ℕ ↦ #(μ n).out) := Cardinal.mk_pi _
      _ = Cardinal.prod μ := by simp_rw [Cardinal.mk_out]
      _ ≤ Cardinal.prod (fun _ : ℕ ↦ Cardinal.sum μ) :=
        Cardinal.prod_le_prod _ _ fun n ↦ Cardinal.le_sum μ n
      _ = (Cardinal.sum μ) ^ (ℵ₀ : Cardinal.{0}) := by
        rw [Cardinal.prod_const, Cardinal.lift_id, Cardinal.lift_id, Cardinal.mk_nat]
      _ ≤ ((2 : Cardinal.{0}) ^ Cardinal.sum μ) ^ (ℵ₀ : Cardinal.{0}) :=
        Cardinal.power_le_power_right (Cardinal.cantor _).le
      _ = (2 : Cardinal.{0}) ^ (Cardinal.sum μ * (ℵ₀ : Cardinal.{0})) := by
        rw [← Cardinal.power_mul]
      _ = (2 : Cardinal.{0}) ^ Cardinal.sum μ := by
        rw [Cardinal.mul_eq_max hκ le_rfl, max_eq_left hκ]
  · have hshift : Cardinal.prod (fun n : ℕ ↦ μ (n + 1)) ≤ #(SingIdx μ) := by
      have hne0 : Nonempty (μ 0).out := by
        rw [← Cardinal.mk_ne_zero_iff, Cardinal.mk_out]
        exact (lt_of_lt_of_le Cardinal.aleph0_pos h0).ne'
      obtain ⟨z₀⟩ := hne0
      let emb : (∀ n : ℕ, (μ (n + 1)).out) → SingIdx μ := fun f n ↦
        match n with
        | 0 => z₀
        | m + 1 => f m
      have hinj : Injective emb := by
        intro f g h; funext m
        exact congrFun h (m + 1)
      have hmk : #(∀ n : ℕ, (μ (n + 1)).out) = Cardinal.prod (fun n : ℕ ↦ μ (n + 1)) := by
        rw [Cardinal.mk_pi]; simp_rw [Cardinal.mk_out]
      rw [← hmk]
      exact Cardinal.mk_le_of_injective hinj
    calc
      (2 : Cardinal.{0}) ^ Cardinal.sum μ = Cardinal.prod (fun n : ℕ ↦ (2 : Cardinal.{0}) ^ μ n) :=
        Cardinal.power_sum _ _
      _ ≤ Cardinal.prod (fun n : ℕ ↦ μ (n + 1)) := Cardinal.prod_le_prod _ _ hstep
      _ ≤ #(SingIdx μ) := hshift

/-- Chosen injection from length-`n` prefixes `∀ k : Fin n, (μ k.val).out` into `(μ n).out`. -/
noncomputable def singPrefEmb {μ : ℕ → Cardinal.{0}} (h0 : (ℵ₀ : Cardinal.{0}) ≤ μ 0)
    (hstep : ∀ n, (2 : Cardinal.{0}) ^ μ n ≤ μ (n + 1)) (n : ℕ) :
    (∀ k : Fin n, (μ k.val).out) ↪ (μ n).out := by
  have hle : #(∀ k : Fin n, (μ k.val).out) ≤ #(μ n).out := by
    rw [Cardinal.mk_out]
    cases n with
    | zero =>
      rw [Cardinal.mk_eq_one]
      exact one_le_aleph0.trans h0
    | succ m =>
      rw [Cardinal.mk_pi]
      have hμm : (ℵ₀ : Cardinal.{0}) ≤ μ m := sing_aleph0_le h0 hstep m
      have hpow : (μ m) ^ ((m + 1 : ℕ) : Cardinal.{0}) ≤ μ m := by
        clear hstep h0
        induction (m + 1) with
        | zero => simp [one_le_aleph0.trans hμm]
        | succ k ih =>
          rw [Nat.cast_add, Nat.cast_one, Cardinal.power_add, Cardinal.power_one]
          exact (mul_le_mul' ih le_rfl).trans (Cardinal.mul_eq_self hμm).le
      calc
        Cardinal.prod (fun k : Fin (m + 1) ↦ #(μ k.val).out)
            = Cardinal.prod (fun k : Fin (m + 1) ↦ μ k.val) := by simp_rw [Cardinal.mk_out]
        _ ≤ Cardinal.prod (fun _ : Fin (m + 1) ↦ μ m) :=
          Cardinal.prod_le_prod _ _ fun k ↦
            (sing_strictMono hstep).monotone (Nat.lt_succ_iff.mp k.isLt)
        _ = (μ m) ^ ((m + 1 : ℕ) : Cardinal.{0}) := by
          rw [Cardinal.prod_const, Cardinal.lift_id, Cardinal.lift_id, Cardinal.mk_fintype,
            Fintype.card_fin]
        _ ≤ μ m := hpow
        _ ≤ μ (m + 1) := (Cardinal.cantor (μ m)).le.trans (hstep m)
  exact (Cardinal.lift_mk_le.{0, 0}.mp (Cardinal.lift_le.mpr hle)).some

/-- Continuous map `CantorCube (μ n) → (SingIdx μ → Bool)` evaluating along length-`n` prefixes. -/
noncomputable def singPhi {μ : ℕ → Cardinal.{0}} (h0 : (ℵ₀ : Cardinal.{0}) ≤ μ 0)
    (hstep : ∀ n, (2 : Cardinal.{0}) ^ μ n ≤ μ (n + 1)) (n : ℕ) :
    CantorCube (μ n) → (SingIdx μ → Bool) :=
  fun f α ↦ f (singPrefEmb h0 hstep n (fun k : Fin n ↦ α k.val))

theorem continuous_singPhi {μ : ℕ → Cardinal.{0}} (h0 : (ℵ₀ : Cardinal.{0}) ≤ μ 0)
    (hstep : ∀ n, (2 : Cardinal.{0}) ^ μ n ≤ μ (n + 1)) (n : ℕ) :
    Continuous (singPhi h0 hstep n) :=
  continuous_pi fun α ↦
    (continuous_apply (singPrefEmb h0 hstep n (fun k : Fin n ↦ α k.val)) :
      Continuous fun f : CantorCube (μ n) ↦
        f (singPrefEmb h0 hstep n (fun k : Fin n ↦ α k.val)))

/-- The `σ`-compact dense subset `K = ⋃ n, range (singPhi n)` of `SingIdx μ → Bool`. -/
noncomputable def singCompactDense {μ : ℕ → Cardinal.{0}} (h0 : (ℵ₀ : Cardinal.{0}) ≤ μ 0)
    (hstep : ∀ n, (2 : Cardinal.{0}) ^ μ n ≤ μ (n + 1)) : Set (SingIdx μ → Bool) :=
  ⋃ n : ℕ, range (singPhi h0 hstep n)

theorem singCompactDense_dense {μ : ℕ → Cardinal.{0}} (h0 : (ℵ₀ : Cardinal.{0}) ≤ μ 0)
    (hstep : ∀ n, (2 : Cardinal.{0}) ^ μ n ≤ μ (n + 1)) :
    Dense (singCompactDense h0 hstep) := by
  classical
  rw [dense_iff_inter_open]
  intro U hU ⟨f₀, hf₀⟩
  obtain ⟨F, t, ht, hFsub⟩ := isOpen_pi_iff.mp hU f₀ hf₀
  -- Choose `N` larger than the first point of disagreement for every pair of distinct `α, β ∈ F`.
  let diffIdx : (SingIdx μ × SingIdx μ) → ℕ := fun p ↦
    if h : ∃ k : ℕ, p.1 k ≠ p.2 k then h.choose + 1 else 0
  let N : ℕ := (F ×ˢ F).sup diffIdx
  let pref : SingIdx μ → (μ N).out := fun α ↦ singPrefEmb h0 hstep N (fun k : Fin N ↦ α k.val)
  have hpref_inj : Set.InjOn pref F := by
    intro α hα β hβ hEq
    by_contra hne
    have hex : ∃ k : ℕ, α k ≠ β k := by
      by_contra hall; push Not at hall; exact hne (funext hall)
    have hlt : hex.choose < N := by
      have hle : diffIdx (α, β) ≤ N :=
        Finset.le_sup (f := diffIdx) (Finset.mem_product.mpr ⟨hα, hβ⟩)
      have hdiff : diffIdx (α, β) = hex.choose + 1 := by
        simp only [diffIdx, dite_eq_left hex]
      omega
    have hfunEq := (singPrefEmb h0 hstep N).injective hEq
    have hk := congrFun hfunEq ⟨hex.choose, hlt⟩
    exact hex.choose_spec hk
  let g : CantorCube (μ N) := fun i ↦
    if h : ∃ α ∈ F, pref α = i then f₀ h.choose else false
  refine ⟨singPhi h0 hstep N g, hFsub fun α hα ↦ ?_,
    mem_iUnion.mpr ⟨N, ⟨g, rfl⟩⟩⟩
  have hex : ∃ β ∈ F, pref β = pref α := ⟨α, hα, rfl⟩
  have hval : singPhi h0 hstep N g α = f₀ α := by
    change (if h : ∃ β ∈ F, pref β = pref α then f₀ h.choose else false) = f₀ α
    rw [dite_eq_left hex]
    have hEq : hex.choose = α := hpref_inj hex.choose_spec.1 hα hex.choose_spec.2
    rw [hEq]
  rw [hval]
  exact (ht α hα).2

theorem singCompactDense_mk_le {μ : ℕ → Cardinal.{0}} (h0 : (ℵ₀ : Cardinal.{0}) ≤ μ 0)
    (hstep : ∀ n, (2 : Cardinal.{0}) ^ μ n ≤ μ (n + 1)) :
    #(singCompactDense h0 hstep) ≤ Cardinal.sum μ := by
  calc
    #(singCompactDense h0 hstep)
        ≤ Cardinal.sum (fun n : ℕ ↦ #(range (singPhi h0 hstep n))) := Cardinal.mk_iUnion_le_sum_mk
    _ ≤ Cardinal.sum (fun n : ℕ ↦ #(CantorCube (μ n))) :=
      Cardinal.sum_le_sum _ _ fun _ ↦ Cardinal.mk_range_le
    _ = Cardinal.sum (fun n : ℕ ↦ (2 : Cardinal.{0}) ^ μ n) := by
      congr 1; funext n
      have : Infinite (CantorCube (μ n)) := CantorCube.infinite (sing_aleph0_le h0 hstep n)
      rw [← card_eq_mk, CantorCube.card_eq (sing_aleph0_le h0 hstep n)]
    _ ≤ Cardinal.sum (fun n : ℕ ↦ μ (n + 1)) := Cardinal.sum_le_sum _ _ hstep
    _ ≤ Cardinal.sum μ := by
      let emb : (Σ n : ℕ, (μ (n + 1)).out) → (Σ n : ℕ, (μ n).out) := fun p ↦ ⟨p.1 + 1, p.2⟩
      have hinj : Injective emb := by
        rintro ⟨n₁, x₁⟩ ⟨n₂, x₂⟩ h
        have hn : n₁ = n₂ := Nat.succ.inj (congrArg Sigma.fst h)
        subst hn
        exact Sigma.ext rfl (eq_of_heq (Sigma.ext_iff.mp h).2 ▸ HEq.rfl)
      have h1 : Cardinal.sum (fun n : ℕ ↦ μ (n + 1)) = #(Σ n : ℕ, (μ (n + 1)).out) := by
        rw [Cardinal.mk_sigma]; simp_rw [Cardinal.mk_out]
      have h2 : Cardinal.sum μ = #(Σ n : ℕ, (μ n).out) := by
        rw [Cardinal.mk_sigma]; simp_rw [Cardinal.mk_out]
      rw [h1, h2]
      exact Cardinal.mk_le_of_injective hinj

/-- Single-coordinate indicator in `SingIdx μ → Bool`. -/
noncomputable def singInd {μ : ℕ → Cardinal.{0}} (α : SingIdx μ) : SingIdx μ → Bool :=
  fun β ↦ @decide (β = α) (Classical.propDecidable _)

theorem singInd_injective {μ : ℕ → Cardinal.{0}} : Injective (singInd (μ := μ)) := by
  intro α β h
  have h1 := congrFun h α
  have htrue : @decide (α = α) (Classical.propDecidable _) = true :=
    @decide_eq_true _ (Classical.propDecidable _) rfl
  exact @of_decide_eq_true _ (Classical.propDecidable _) (h1.symm.trans htrue)

/-- Subspace `K ∪ {e_α : α ∈ SingIdx μ} ∪ {0}` of `SingIdx μ → Bool`. It is Tychonoff (`T₂`),
ccc, Lindelöf (`L = ℵ₀`), has density `Cardinal.sum μ`, cardinality `2 ^ (Cardinal.sum μ)`, and a
full-cardinality discrete witness. -/
def SingDenseOnePoint {μ : ℕ → Cardinal.{0}} (h0 : (ℵ₀ : Cardinal.{0}) ≤ μ 0)
    (hstep : ∀ n, (2 : Cardinal.{0}) ^ μ n ≤ μ (n + 1)) : Type :=
  {g : SingIdx μ → Bool // g ∈ singCompactDense h0 hstep ∪ range singInd ∪ {fun _ ↦ false}}

namespace SingDenseOnePoint

variable {μ : ℕ → Cardinal.{0}} {h0 : (ℵ₀ : Cardinal.{0}) ≤ μ 0}
  {hstep : ∀ n, (2 : Cardinal.{0}) ^ μ n ≤ μ (n + 1)}

instance : TopologicalSpace (SingDenseOnePoint h0 hstep) :=
  inferInstanceAs (TopologicalSpace
    {g : SingIdx μ → Bool // g ∈ singCompactDense h0 hstep ∪ range singInd ∪ {fun _ ↦ false}})

instance : T2Space (SingDenseOnePoint h0 hstep) :=
  inferInstanceAs (T2Space
    {g : SingIdx μ → Bool // g ∈ singCompactDense h0 hstep ∪ range singInd ∪ {fun _ ↦ false}})

/-- Homeomorphism `(SingIdx μ → Bool) ≃ₜ CantorCube (2 ^ Cardinal.sum μ)`. -/
noncomputable def piHomeomorph (h0 : (ℵ₀ : Cardinal.{0}) ≤ μ 0)
    (hstep : ∀ n, (2 : Cardinal.{0}) ^ μ n ≤ μ (n + 1)) :
    (SingIdx μ → Bool) ≃ₜ CantorCube ((2 : Cardinal.{0}) ^ Cardinal.sum μ) := by
  have e : SingIdx μ ≃ ((2 : Cardinal.{0}) ^ Cardinal.sum μ).out := by
    apply Nonempty.some
    rw [← Cardinal.eq, mk_singIdx h0 hstep, Cardinal.mk_out]
  exact Homeomorph.piCongrLeft (Y := fun _ ↦ Bool) e

theorem dense_carrier :
    Dense (singCompactDense h0 hstep ∪ range (singInd (μ := μ)) ∪ {fun _ ↦ false}) :=
  (singCompactDense_dense h0 hstep).mono (subset_union_left.trans subset_union_left)

theorem infinite : Infinite (SingDenseOnePoint h0 hstep) := by
  have : Infinite (SingIdx μ) := by
    rw [← Cardinal.aleph0_le_mk_iff, mk_singIdx h0 hstep]
    exact (sing_aleph0_le_sum h0).trans (Cardinal.cantor _).le
  exact Infinite.of_injective
    (fun α : SingIdx μ ↦ (⟨singInd α, Or.inl (Or.inr ⟨α, rfl⟩)⟩ : SingDenseOnePoint h0 hstep))
    fun _ _ h ↦ singInd_injective (congrArg Subtype.val h)

theorem card_eq : card (SingDenseOnePoint h0 hstep) = (2 : Cardinal.{0}) ^ Cardinal.sum μ := by
  have : Infinite (SingDenseOnePoint h0 hstep) := infinite
  rw [card_eq_mk]
  have hκ : (ℵ₀ : Cardinal.{0}) ≤ Cardinal.sum μ := sing_aleph0_le_sum h0
  have h2κ : (ℵ₀ : Cardinal.{0}) ≤ (2 : Cardinal.{0}) ^ Cardinal.sum μ :=
    hκ.trans (Cardinal.cantor _).le
  have hsing : #({fun _ : SingIdx μ ↦ false} : Set (SingIdx μ → Bool)) = 1 :=
    Cardinal.mk_singleton _
  refine le_antisymm ?_ ?_
  · calc
      #(SingDenseOnePoint h0 hstep)
          ≤ #(singCompactDense h0 hstep ∪ range (singInd (μ := μ)) : Set _) +
              #({fun _ : SingIdx μ ↦ false} : Set (SingIdx μ → Bool)) :=
        Cardinal.mk_union_le _ _
      _ ≤ (#(singCompactDense h0 hstep) + #(range (singInd (μ := μ)))) + 1 := by
        rw [hsing]; exact add_le_add (Cardinal.mk_union_le _ _) le_rfl
      _ ≤ (Cardinal.sum μ + (2 : Cardinal.{0}) ^ Cardinal.sum μ) + 1 := by
        refine add_le_add (add_le_add (singCompactDense_mk_le h0 hstep) ?_) le_rfl
        exact Cardinal.mk_range_le.trans (mk_singIdx h0 hstep).le
      _ = (2 : Cardinal.{0}) ^ Cardinal.sum μ := by
        rw [Cardinal.add_eq_max hκ, max_eq_right (Cardinal.cantor _).le,
          Cardinal.add_eq_max h2κ, max_eq_left (one_le_aleph0.trans h2κ)]
  · have hinj : Injective (fun α : SingIdx μ ↦
        (⟨singInd α, Or.inl (Or.inr ⟨α, rfl⟩)⟩ : SingDenseOnePoint h0 hstep)) :=
      fun _ _ h ↦ singInd_injective (congrArg Subtype.val h)
    exact (mk_singIdx h0 hstep).symm.le.trans (Cardinal.mk_le_of_injective hinj)

theorem cellularity_eq : cellularity (SingDenseOnePoint h0 hstep) = (ℵ₀ : Cardinal.{0}) := by
  change cellularity
    ((singCompactDense h0 hstep ∪ range (singInd (μ := μ)) ∪ {fun _ ↦ false}) :
      Set (SingIdx μ → Bool)) = ℵ₀
  rw [cellularity_dense_subtype (dense_carrier (h0 := h0) (hstep := hstep)),
    cellularity_homeomorph (piHomeomorph h0 hstep), CantorCube.cellularity_eq]

theorem lindelofDegree_eq :
    lindelofDegree (SingDenseOnePoint h0 hstep) = (ℵ₀ : Cardinal.{0}) := by
  refine le_antisymm ?_ (aleph0_le_lindelofDegree _)
  rw [lindelofDegree_le_iff le_rfl]
  intro 𝒰 h𝒰open h𝒰cov
  -- 1. Cover `0` and all but finitely many `e_α` by one `U₀ ∈ 𝒰`.
  let z0 : SingDenseOnePoint h0 hstep := ⟨fun _ ↦ false, Or.inr rfl⟩
  rcases mem_sUnion.mp (h𝒰cov.symm ▸ mem_univ z0) with ⟨U₀, hU₀𝒰, hz0⟩
  rcases isOpen_induced_iff.mp (h𝒰open U₀ hU₀𝒰) with ⟨V₀, hV₀open, hV₀eq⟩
  have hz0V : (fun _ : SingIdx μ ↦ false) ∈ V₀ := by rw [← hV₀eq] at hz0; exact hz0
  obtain ⟨F, t, ht, hFsub⟩ := isOpen_pi_iff.mp hV₀open (fun _ ↦ false) hz0V
  -- Pick one cover element for each `α ∈ F`.
  choose covF hcovF𝒰 hcovFmem using fun α : F ↦
    mem_sUnion.mp (h𝒰cov.symm ▸ mem_univ (⟨singInd α.val, Or.inl (Or.inr ⟨α.val, rfl⟩)⟩ :
      SingDenseOnePoint h0 hstep))
  -- 2. For each `n : ℕ`, `K_n = range (singPhi n)` is compact inside `SingDenseOnePoint`,
  --    so covered by a finite subfamily `𝒢 n ⊆ 𝒰`.
  have hcomp_cov : ∀ n : ℕ, ∃ 𝒢 : Finset (Set (SingDenseOnePoint h0 hstep)),
      (∀ U ∈ 𝒢, U ∈ 𝒰) ∧
        ∀ f : CantorCube (μ n),
          (⟨singPhi h0 hstep n f, Or.inl (Or.inl (mem_iUnion.mpr ⟨n, ⟨f, rfl⟩⟩))⟩ :
            SingDenseOnePoint h0 hstep) ∈ ⋃ U ∈ 𝒢, U := by
    intro n
    let ψ : CantorCube (μ n) → SingDenseOnePoint h0 hstep := fun f ↦
      ⟨singPhi h0 hstep n f, Or.inl (Or.inl (mem_iUnion.mpr ⟨n, ⟨f, rfl⟩⟩))⟩
    have hψcont : Continuous ψ := (continuous_singPhi h0 hstep n).subtype_mk _
    have hcomp : IsCompact (range ψ) := isCompact_range hψcont
    have hsub : range ψ ⊆ ⋃ U : 𝒰, U.val := fun x _ ↦ by
      rcases mem_sUnion.mp (h𝒰cov.symm ▸ mem_univ x) with ⟨U, hU𝒰, hxU⟩
      exact mem_iUnion.mpr ⟨⟨U, hU𝒰⟩, hxU⟩
    obtain ⟨t, ht⟩ := hcomp.elim_finite_subcover (fun U : 𝒰 ↦ U.val)
      (fun U ↦ h𝒰open U.val U.property) hsub
    classical
    refine ⟨t.image Subtype.val, ?_, fun f ↦ ?_⟩
    · intro U hU
      rcases Finset.mem_image.mp hU with ⟨u, _, rfl⟩; exact u.property
    · have hmem := ht ⟨f, rfl⟩
      rcases mem_iUnion₂.mp hmem with ⟨u, hu, hfu⟩
      exact mem_iUnion₂.mpr ⟨u.val, Finset.mem_image_of_mem _ hu, hfu⟩
  choose 𝒢 h𝒢𝒰 h𝒢cov using hcomp_cov
  let 𝒱 : Set (Set (SingDenseOnePoint h0 hstep)) :=
    insert U₀ (range covF ∪ ⋃ n : ℕ, (𝒢 n : Set (Set (SingDenseOnePoint h0 hstep))))
  refine ⟨𝒱, ?_, ?_, ?_⟩
  · rintro U (rfl | hU)
    · exact hU₀𝒰
    · rcases hU with ⟨α, rfl⟩ | hU
      · exact hcovF𝒰 α
      · rcases mem_iUnion.mp hU with ⟨n, hn⟩
        exact h𝒢𝒰 n U hn
  · have h1 : #(range covF) ≤ (ℵ₀ : Cardinal.{0}) :=
      Cardinal.mk_range_le.trans (Cardinal.lt_aleph0_of_finite _).le
    let U𝒢 : Set (Set (SingDenseOnePoint h0 hstep)) :=
      ⋃ n : ℕ, (𝒢 n : Set (Set (SingDenseOnePoint h0 hstep)))
    have h2 : #U𝒢 ≤ (ℵ₀ : Cardinal.{0}) := by
      calc
        #U𝒢 ≤ Cardinal.sum (fun n : ℕ ↦ #(𝒢 n : Set (Set (SingDenseOnePoint h0 hstep)))) :=
          Cardinal.mk_iUnion_le_sum_mk
        _ ≤ Cardinal.sum (fun _ : ℕ ↦ (ℵ₀ : Cardinal.{0})) :=
          Cardinal.sum_le_sum _ _ fun n ↦ (Cardinal.lt_aleph0_of_finite _).le
        _ = #ℕ * (ℵ₀ : Cardinal.{0}) := by
          rw [Cardinal.sum_const, Cardinal.lift_id, Cardinal.lift_id]
        _ = ℵ₀ := by rw [Cardinal.mk_nat, Cardinal.mul_eq_self le_rfl]
    calc
      #𝒱 ≤ #(range covF ∪ U𝒢 : Set (Set (SingDenseOnePoint h0 hstep))) + 1 :=
        Cardinal.mk_insert_le
      _ ≤ (#(range covF) + #U𝒢) + 1 := add_le_add (Cardinal.mk_union_le _ _) le_rfl
      _ ≤ (ℵ₀ + ℵ₀) + 1 := add_le_add (add_le_add h1 h2) le_rfl
      _ = ℵ₀ := by
        rw [Cardinal.add_eq_max le_rfl, max_self, Cardinal.add_eq_max le_rfl,
          max_eq_left one_le_aleph0]
  · ext x; simp only [mem_sUnion, mem_univ, iff_true]
    rcases x.property with (hxK | ⟨α, hα⟩) | hx0
    · rcases mem_iUnion.mp hxK with ⟨n, f, hf⟩
      rcases mem_iUnion₂.mp (h𝒢cov n f) with ⟨U, hU𝒢, hfU⟩
      have hxEq : x = ⟨singPhi h0 hstep n f, Or.inl (Or.inl (mem_iUnion.mpr ⟨n, ⟨f, rfl⟩⟩))⟩ :=
        Subtype.ext hf.symm
      exact ⟨U, Or.inr (Or.inr (mem_iUnion.mpr ⟨n, hU𝒢⟩)), hxEq ▸ hfU⟩
    · by_cases hαF : α ∈ F
      · have hxEq : x = ⟨singInd α, Or.inl (Or.inr ⟨α, rfl⟩)⟩ := Subtype.ext hα.symm
        exact ⟨covF ⟨α, hαF⟩, Or.inr (Or.inl ⟨⟨α, hαF⟩, rfl⟩), hxEq ▸ hcovFmem ⟨α, hαF⟩⟩
      · refine ⟨U₀, mem_insert _ _, ?_⟩
        rw [← hV₀eq]
        refine hFsub fun β hβF ↦ ?_
        have hβα : β ≠ α := fun h ↦ hαF (h ▸ hβF)
        have hval : x.val β = false := by
          rw [← hα]
          exact @decide_eq_false _ (Classical.propDecidable _) hβα
        rw [hval]
        exact (ht β hβF).2
    · have hxEq : x = z0 := Subtype.ext hx0
      exact ⟨U₀, mem_insert _ _, hxEq ▸ hz0⟩

theorem density_eq : density (SingDenseOnePoint h0 hstep) = Cardinal.sum μ := by
  have hκ : (ℵ₀ : Cardinal.{0}) ≤ Cardinal.sum μ := sing_aleph0_le_sum h0
  refine le_antisymm ?_ ?_
  · let K : Set (SingDenseOnePoint h0 hstep) := {x | x.val ∈ singCompactDense h0 hstep}
    have hKdense : Dense K := by
      rw [dense_iff_inter_open]
      intro U hU ⟨x, hxU⟩
      rcases isOpen_induced_iff.mp hU with ⟨V, hV, rfl⟩
      obtain ⟨k, hkV, hkK⟩ :=
        dense_iff_inter_open.mp (singCompactDense_dense h0 hstep) V hV ⟨x.val, hxU⟩
      exact ⟨⟨k, Or.inl (Or.inl hkK)⟩, hkV, hkK⟩
    have hKmk : #K ≤ Cardinal.sum μ := by
      let φ : K → singCompactDense h0 hstep := fun x ↦ ⟨x.val.val, x.property⟩
      have hinj : Injective φ := fun x₁ x₂ h ↦ by
        have h' : x₁.val.val = x₂.val.val :=
          congrArg (Subtype.val : singCompactDense h0 hstep → _) h
        exact Subtype.ext (Subtype.ext h')
      exact (Cardinal.mk_le_of_injective hinj).trans (singCompactDense_mk_le h0 hstep)
    exact (density_le_of_dense hKdense).trans (max_le hκ hKmk)
  · -- Lower bound: `2 ^ κ = w(CantorCube (2 ^ κ)) ≤ 2 ^ d(SingDenseOnePoint)`!
    have hd_pi : density (SingIdx μ → Bool) ≤ density (SingDenseOnePoint h0 hstep) := by
      obtain ⟨D, hD, hDcard⟩ := exists_dense_mk_le_density (SingDenseOnePoint h0 hstep)
      have hD' : Dense ((Subtype.val : SingDenseOnePoint h0 hstep → SingIdx μ → Bool) '' D) := by
        rw [dense_iff_inter_open]
        intro V hV hVne
        obtain ⟨k, hkV, hkK⟩ :=
          dense_iff_inter_open.mp (singCompactDense_dense h0 hstep) V hV hVne
        obtain ⟨d, hdV, hdD⟩ := dense_iff_inter_open.mp hD (Subtype.val ⁻¹' V)
          (hV.preimage continuous_subtypeVal) ⟨⟨k, Or.inl (Or.inl hkK)⟩, hkV⟩
        exact ⟨d.val, hdV, ⟨d, hdD, rfl⟩⟩
      exact (density_le_of_dense hD').trans
        (max_le (aleph0_le_density _) (Cardinal.mk_image_le.trans hDcard))
    have h2κ_le : (2 : Cardinal.{0}) ^ Cardinal.sum μ ≤
        (2 : Cardinal.{0}) ^ density (SingDenseOnePoint h0 hstep) := by
      have hw : weight (SingIdx μ → Bool) = (2 : Cardinal.{0}) ^ Cardinal.sum μ := by
        rw [weight_homeomorph (piHomeomorph h0 hstep),
          CantorCube.weight_eq (hκ.trans (Cardinal.cantor _).le)]
      calc
        (2 : Cardinal.{0}) ^ Cardinal.sum μ = weight (SingIdx μ → Bool) := hw.symm
        _ ≤ (2 : Cardinal.{0}) ^ density (SingIdx μ → Bool) := weight_le_two_pow_density _
        _ ≤ (2 : Cardinal.{0}) ^ density (SingDenseOnePoint h0 hstep) :=
          Cardinal.power_le_power_left (by norm_num) hd_pi
    by_contra hlt
    push Not at hlt
    obtain ⟨n, hn⟩ := sing_exists_lt_of_lt_sum h0 hlt
    have hbad : (2 : Cardinal.{0}) ^ density (SingDenseOnePoint h0 hstep) <
        (2 : Cardinal.{0}) ^ Cardinal.sum μ := by
      calc
        (2 : Cardinal.{0}) ^ density (SingDenseOnePoint h0 hstep)
            ≤ (2 : Cardinal.{0}) ^ μ n := Cardinal.power_le_power_left (by norm_num) hn.le
        _ ≤ μ (n + 1) := hstep n
        _ < Cardinal.sum μ := sing_lt_sum hstep (n + 1)
        _ < (2 : Cardinal.{0}) ^ Cardinal.sum μ := Cardinal.cantor _
    exact not_le.mpr hbad h2κ_le

/-- Full-cardinality discrete witness on `SingDenseOnePoint h0 hstep` via `range singInd`. -/
noncomputable def discreteWitness : DiscreteWitness (SingDenseOnePoint h0 hstep) where
  idx := SingIdx μ
  mk_idx_eq := by
    have : Infinite (SingDenseOnePoint h0 hstep) := infinite
    rw [mk_singIdx h0 hstep, ← card_eq_mk (X := SingDenseOnePoint h0 hstep), card_eq]
  infinite := infinite
  pt α := ⟨singInd α, Or.inl (Or.inr ⟨α, rfl⟩)⟩
  openSet α := {x : SingDenseOnePoint h0 hstep | x.val α = true}
  isOpen_openSet α :=
    isOpen_induced_iff.mpr ⟨{g : SingIdx μ → Bool | g α = true},
      IsOpen.preimage (continuous_apply α : Continuous fun g : SingIdx μ → Bool ↦ g α)
        (isOpen_discrete ({true} : Set Bool)), rfl⟩
  mem_openSet_iff α β := by
    change @decide (β = α) (Classical.propDecidable _) = true ↔ α = β
    classical
    simp [eq_comm]

end SingDenseOnePoint

/-- Exact pure-ZFC Classic Six vector of `IndepTailApex (SingDenseOnePoint h0 hstep)`:
`(ℵ₀, κ, 2 ^ (2 ^ κ), ℵ₀, 2 ^ (2 ^ κ), 2 ^ κ)` at `κ = Cardinal.sum μ`. -/
theorem classicSixVec_indepTailApex_singDenseOnePoint {μ : ℕ → Cardinal.{0}}
    (h0 : (ℵ₀ : Cardinal.{0}) ≤ μ 0) (hstep : ∀ n, (2 : Cardinal.{0}) ^ μ n ≤ μ (n + 1)) :
    classicSixVec (IndepTailApex (SingDenseOnePoint h0 hstep)
        (SingDenseOnePoint.discreteWitness (h0 := h0) (hstep := hstep))) =
      ![(ℵ₀ : Cardinal.{0}), Cardinal.sum μ,
        (2 : Cardinal.{0}) ^ ((2 : Cardinal.{0}) ^ Cardinal.sum μ), (ℵ₀ : Cardinal.{0}),
        (2 : Cardinal.{0}) ^ ((2 : Cardinal.{0}) ^ Cardinal.sum μ),
        (2 : Cardinal.{0}) ^ Cardinal.sum μ] := by
  rw [classicSixVec_indepTailApex]
  ext i; fin_cases i <;>
    simp [SingDenseOnePoint.cellularity_eq, SingDenseOnePoint.density_eq,
      SingDenseOnePoint.lindelofDegree_eq, SingDenseOnePoint.card_eq]

/-! ### Part 2: Bernstein-Partitioned `βℕ` and `SigmaZero κ × CantorCube (2 ^ κ)` -/

/-- From `#α ≤ #β` with `Nonempty α`, obtain a surjection `β → α`. -/
theorem exists_surj_of_le_mk {α β : Type} [Nonempty α] (h : #α ≤ #β) :
    ∃ f : β → α, Surjective f := by
  classical
  obtain ⟨e⟩ := Cardinal.lift_mk_le.{0, 0}.mp (Cardinal.lift_le.mpr h)
  exact ⟨Function.invFun e, Function.invFun_surjective e.injective⟩

/-- General Bernstein-splitting lemma: given an infinite type `X` of cardinality `λ`, a small
subset `D ⊆ X` (`#D < λ`), and a family `𝒦 : λ.ord.ToType → Set X` of subsets each of cardinality
`λ`, there exist disjoint `E, Z ⊆ X \ D` with `#E = λ` such that `Z` meets every `𝒦 α`. -/
theorem exists_bernstein_split {X : Type} {lam : Cardinal.{0}} (hlam : (ℵ₀ : Cardinal.{0}) ≤ lam)
    {D : Set X} (hD : #D < lam) (𝒦 : lam.ord.ToType → Set X) (h𝒦 : ∀ α, #(𝒦 α) = lam) :
    ∃ E Z : Set X, Disjoint E D ∧ Disjoint Z D ∧ Disjoint E Z ∧
      #E = lam ∧ ∀ α, (Z ∩ 𝒦 α).Nonempty := by
  classical
  let Λ := lam.ord.ToType
  have hIio_lt : ∀ α : Λ, #(Set.Iio α) < lam := fun α ↦ by
    let e : Set.Iio lam.ord ≃o Λ := Ordinal.ToType.mk
    let a : Ordinal.{0} := (e.symm α).val
    have hlt : a < lam.ord := (e.symm α).property
    have hmk : Cardinal.lift.{1} #(Set.Iio α) = Cardinal.lift.{1} a.card := by
      have h1 : Cardinal.lift.{1} #(Set.Iio α) = #(Set.Iio a) := by
        rw [← Cardinal.mk_uLift]
        refine Cardinal.mk_congr
          { toFun := fun x ↦ ⟨(e.symm x.down.val).val, e.symm.strictMono x.down.property⟩
            invFun := fun y ↦ ULift.up ⟨e ⟨y.val, y.property.trans hlt⟩, by
              have : (⟨y.val, y.property.trans hlt⟩ : Set.Iio lam.ord) < e.symm α := y.property
              simpa using e.strictMono this⟩
            left_inv := fun x ↦ by apply ULift.ext; apply Subtype.ext; simp
            right_inv := fun y ↦ by apply Subtype.ext; simp }
      rw [h1, Ordinal.cardinalMk_Iio]
    rw [Cardinal.lift_inj.mp hmk]
    exact Cardinal.lt_ord.mp hlt
  -- At stage `α`, pick two distinct points `(e, z)` from `𝒦 α \ (D ∪ previous)`.
  have htwo : ∀ (α : Λ) (prev : Set X), #prev < lam →
      ∃ p : X × X, p.1 ∈ 𝒦 α ∧ p.2 ∈ 𝒦 α ∧ p.1 ≠ p.2 ∧ p.1 ∉ D ∪ prev ∧ p.2 ∉ D ∪ prev := by
    intro α prev hprev
    have hbad_lt : #(D ∪ prev : Set X) < lam := by
      calc
        #(D ∪ prev : Set X) ≤ #D + #prev := Cardinal.mk_union_le _ _
        _ < lam := Cardinal.add_lt_of_lt hlam hD hprev
    have hrem : (𝒦 α \ (D ∪ prev)).Infinite := by
      by_contra hfin
      rw [Set.not_infinite] at hfin
      have : Finite (𝒦 α \ (D ∪ prev) : Set X) := hfin.to_subtype
      have hsub : 𝒦 α ⊆ (𝒦 α \ (D ∪ prev)) ∪ (D ∪ prev) := fun x hx ↦ by
        by_cases h : x ∈ D ∪ prev
        · exact Or.inr h
        · exact Or.inl ⟨hx, h⟩
      have hlt' : #(𝒦 α) < lam := by
        calc
          #(𝒦 α) ≤ #((𝒦 α \ (D ∪ prev)) ∪ (D ∪ prev) : Set X) := Cardinal.mk_le_mk_of_subset hsub
          _ ≤ #(𝒦 α \ (D ∪ prev) : Set X) + #(D ∪ prev : Set X) := Cardinal.mk_union_le _ _
          _ < lam := Cardinal.add_lt_of_lt hlam ((Cardinal.lt_aleph0_of_finite _).trans_le hlam)
            hbad_lt
      exact (h𝒦 α ▸ hlt').false
    obtain ⟨x₁, hx₁⟩ := hrem.nonempty
    obtain ⟨x₂, hx₂⟩ := (hrem.sdiff (finite_singleton x₁)).nonempty
    exact ⟨(x₁, x₂), hx₁.1, hx₂.1.1, fun h ↦ hx₂.2 h.symm, hx₁.2, hx₂.1.2⟩
  -- Define `pair : Λ → X × X` by well-founded recursion.
  let pair : Λ → X × X :=
    WellFounded.fix (wellFounded_lt (α := Λ)) fun α rec ↦
      let prev : Set X := ⋃ β : Set.Iio α, {(rec β.val β.property).1, (rec β.val β.property).2}
      if h : #prev < lam then (htwo α prev h).choose else (Classical.choice (by
        have hne : (𝒦 α).Nonempty := by
          rw [← Set.nonempty_coe_sort, ← Cardinal.mk_ne_zero_iff, h𝒦 α]
          exact (lt_of_lt_of_le Cardinal.aleph0_pos hlam).ne'
        exact ⟨(hne.some, hne.some)⟩))
  have hprev_lt : ∀ α : Λ,
      #(⋃ β : Set.Iio α, {(pair β.val).1, (pair β.val).2} : Set X) < lam := fun α ↦ by
    calc
      #(⋃ β : Set.Iio α, {(pair β.val).1, (pair β.val).2} : Set X)
          ≤ Cardinal.sum (fun β : Set.Iio α ↦ #({(pair β.val).1, (pair β.val).2} : Set X)) :=
        Cardinal.mk_iUnion_le_sum_mk
      _ ≤ Cardinal.sum (fun _ : Set.Iio α ↦ (2 : Cardinal.{0})) := by
        refine Cardinal.sum_le_sum _ _ fun β ↦ ?_
        calc
          #({(pair β.val).1, (pair β.val).2} : Set X)
              ≤ #({(pair β.val).2} : Set X) + 1 := Cardinal.mk_insert_le
          _ = 2 := by rw [Cardinal.mk_singleton]; norm_num
      _ = #(Set.Iio α) * 2 := by rw [Cardinal.sum_const, Cardinal.lift_id, Cardinal.lift_id]
      _ < lam := Cardinal.mul_lt_of_lt hlam (hIio_lt α)
        ((by norm_num : (2 : Cardinal.{0}) < ℵ₀).trans_le hlam)
  have hpair_spec : ∀ α : Λ,
      (pair α).1 ∈ 𝒦 α ∧ (pair α).2 ∈ 𝒦 α ∧ (pair α).1 ≠ (pair α).2 ∧
      (pair α).1 ∉ D ∪ (⋃ β : Set.Iio α, {(pair β.val).1, (pair β.val).2}) ∧
      (pair α).2 ∉ D ∪ (⋃ β : Set.Iio α, {(pair β.val).1, (pair β.val).2}) := fun α ↦ by
    have hEq : pair α = (htwo α _ (hprev_lt α)).choose := by
      dsimp only [pair]; rw [WellFounded.fix_eq, dite_eq_left (hprev_lt α)]
    rw [hEq]
    exact (htwo α _ (hprev_lt α)).choose_spec
  let E : Set X := range (fun α : Λ ↦ (pair α).1)
  let Z : Set X := range (fun α : Λ ↦ (pair α).2)
  have he_inj : Injective (fun α : Λ ↦ (pair α).1) := by
    intro α β h
    rcases lt_trichotomy α β with hlt | rfl | hgt
    · exfalso
      apply (hpair_spec β).2.2.2.1
      exact Or.inr (mem_iUnion.mpr ⟨⟨α, hlt⟩, Or.inl h.symm⟩)
    · rfl
    · exfalso
      apply (hpair_spec α).2.2.2.1
      exact Or.inr (mem_iUnion.mpr ⟨⟨β, hgt⟩, Or.inl h⟩)
  refine ⟨E, Z, ?_, ?_, ?_, ?_, ?_⟩
  · rw [Set.disjoint_left]; rintro _ ⟨α, rfl⟩ hD'; exact (hpair_spec α).2.2.2.1 (Or.inl hD')
  · rw [Set.disjoint_left]; rintro _ ⟨α, rfl⟩ hD'; exact (hpair_spec α).2.2.2.2 (Or.inl hD')
  · rw [Set.disjoint_left]
    rintro _ ⟨α, rfl⟩ ⟨β, hEq⟩
    rcases lt_trichotomy α β with hlt | rfl | hgt
    · exact (hpair_spec β).2.2.2.2 (Or.inr (mem_iUnion.mpr ⟨⟨α, hlt⟩, Or.inl hEq⟩))
    · exact (hpair_spec α).2.2.1 hEq.symm
    · exact (hpair_spec α).2.2.2.1 (Or.inr (mem_iUnion.mpr ⟨⟨β, hgt⟩, Or.inr hEq.symm⟩))
  · rw [Cardinal.mk_range_eq _ he_inj, Cardinal.mk_toType, Cardinal.card_ord]
  · intro α; exact ⟨(pair α).2, ⟨α, rfl⟩, (hpair_spec α).2.1⟩

/-! #### 2A: `BernsteinBetaN` (pure ZFC witness to `(0, 0, 3, 1, 3, 2)`) -/

/-- The standard Stone–Čech topology on `Ultrafilter ℕ`: basic open sets are `{u | A ∈ u}`. -/
def betaNatIsOpen (U : Set (Ultrafilter ℕ)) : Prop :=
  ∀ u ∈ U, ∃ A : Set ℕ, A ∈ u ∧ ∀ v : Ultrafilter ℕ, A ∈ v → v ∈ U

/-- If `{n} ∈ v` for an ultrafilter `v` on `ℕ`, then `v = pure n`. -/
theorem eq_pure_of_singleton_mem {n : ℕ} {v : Ultrafilter ℕ} (h : ({n} : Set ℕ) ∈ v) :
    v = pure n :=
  Ultrafilter.ext fun A ↦
    ⟨fun hAv ↦ by
      obtain ⟨m, hm1, hm2⟩ := v.nonempty_of_mem (Filter.inter_mem h hAv)
      exact (mem_singleton_iff.mp hm1) ▸ hm2,
     fun hnA ↦ Filter.mem_of_superset h (singleton_subset_iff.mpr hnA)⟩

/-- Every infinite `betaNat`-closed subset `K` of `Ultrafilter ℕ` has cardinality `2 ^ 𝔠` in pure
ZFC (by picking a countably infinite discrete sequence with pairwise disjoint clopen cylinders and
binding along `Ultrafilter ℕ`). -/
theorem mk_eq_two_pow_continuum_of_infinite_betaNatClosed {K : Set (Ultrafilter ℕ)}
    (hKclosed : betaNatIsOpen Kᶜ) (hKinf : K.Infinite) :
    #K = (2 : Cardinal.{0}) ^ (𝔠 : Cardinal.{0}) := by
  classical
  refine le_antisymm ?_ ?_
  · calc
      #K ≤ #(Ultrafilter ℕ) := Cardinal.mk_subtype_le _
      _ = (2 : Cardinal.{0}) ^ (2 : Cardinal.{0}) ^ #ℕ := Cardinal.mk_ultrafilter_of_infinite
      _ = (2 : Cardinal.{0}) ^ (𝔠 : Cardinal.{0}) := by
        rw [Cardinal.mk_nat, Cardinal.two_power_aleph0]
  · -- Recursively pick `(u n, A n, L n)` with `L n ⊆ K` infinite, `u n ∈ L n`, `A n ∈ u n`,
    -- `L (n + 1) = L n ∩ {v | A n ∉ v}` infinite.
    have hsplit : ∀ L : Set (Ultrafilter ℕ), L.Infinite →
        ∃ p : Ultrafilter ℕ × Set ℕ, p.1 ∈ L ∧ p.2 ∈ p.1 ∧
          (L ∩ {v : Ultrafilter ℕ | p.2 ∉ v}).Infinite := by
      intro L hLinf
      obtain ⟨p, hpL⟩ := hLinf.nonempty
      obtain ⟨q, hqL, hqp⟩ := (hLinf.sdiff (finite_singleton p)).nonempty
      have hex : ∃ A : Set ℕ, A ∈ p ∧ A ∉ q := by
        by_contra hall; push Not at hall
        apply hqp
        exact Ultrafilter.ext fun A ↦ ⟨fun hAq ↦ by
          by_contra hAp
          exact Ultrafilter.compl_mem_iff_notMem.mp
            (hall Aᶜ (Ultrafilter.compl_mem_iff_notMem.mpr hAp)) hAq, hall A⟩
      obtain ⟨A, hAp, hAq⟩ := hex
      by_cases h1 : (L ∩ {v : Ultrafilter ℕ | A ∉ v}).Infinite
      · exact ⟨(p, A), hpL, hAp, h1⟩
      · have h2 : (L ∩ {v : Ultrafilter ℕ | Aᶜ ∉ v}).Infinite := by
          have hcov : L ⊆ (L ∩ {v : Ultrafilter ℕ | A ∉ v}) ∪
              (L ∩ {v : Ultrafilter ℕ | Aᶜ ∉ v}) := by
            intro v hvL
            by_cases hAv : A ∈ v
            · right; exact ⟨hvL, fun hAc ↦ Ultrafilter.compl_mem_iff_notMem.mp hAc hAv⟩
            · left; exact ⟨hvL, hAv⟩
          by_contra hfin2
          rw [Set.not_infinite] at h1 hfin2
          exact hLinf ((h1.union hfin2).subset hcov)
        exact ⟨(q, Aᶜ), hqL, Ultrafilter.compl_mem_iff_notMem.mpr hAq, h2⟩
    let step : {L : Set (Ultrafilter ℕ) // L.Infinite} →
        (Ultrafilter ℕ × Set ℕ) × {L : Set (Ultrafilter ℕ) // L.Infinite} := fun L ↦
      let h := hsplit L.val L.property
      (h.choose, ⟨L.val ∩ {v | h.choose.2 ∉ v}, h.choose_spec.2.2⟩)
    let state : ℕ → {L : Set (Ultrafilter ℕ) // L.Infinite} :=
      Nat.rec ⟨K, hKinf⟩ fun _ prev ↦ (step prev).2
    let u : ℕ → Ultrafilter ℕ := fun n ↦ (step (state n)).1.1
    let Araw : ℕ → Set ℕ := fun n ↦ (step (state n)).1.2
    have hstate_sub : ∀ n, (state n).val ⊆ K := by
      intro n; induction n with
      | zero => exact Subset.rfl
      | succ m ih => exact inter_subset_left.trans ih
    have hstate_anti : ∀ m n, m ≤ n → (state n).val ⊆ (state m).val := by
      intro m n hmn
      induction hmn with
      | refl => exact Subset.rfl
      | @step k _ ih => exact inter_subset_left.trans ih
    have hu_mem_state : ∀ n, u n ∈ (state n).val := fun n ↦
      (hsplit (state n).val (state n).property).choose_spec.1
    have hu_mem_K : ∀ n, u n ∈ K := fun n ↦ hstate_sub n (hu_mem_state n)
    have hAraw_mem : ∀ n, Araw n ∈ u n := fun n ↦
      (hsplit (state n).val (state n).property).choose_spec.2.1
    have hAraw_not_mem : ∀ m n, m < n → Araw m ∉ u n := by
      intro m n hmn
      have hmem : u n ∈ (state (m + 1)).val := hstate_anti (m + 1) n hmn (hu_mem_state n)
      exact hmem.2
    -- Disjointify `A n := Araw n \ ⋃ m < n, Araw m`.
    let A : ℕ → Set ℕ := fun n ↦ Araw n \ ⋃ m < n, Araw m
    have hA_mem : ∀ n, A n ∈ u n := by
      intro n
      have hcompl : (⋃ m < n, Araw m)ᶜ ∈ u n := by
        have hEq : (⋃ m < n, Araw m)ᶜ = ⋂ m ∈ Finset.range n, (Araw m)ᶜ := by
          ext x; simp [Finset.mem_range]
        rw [hEq]
        exact (Filter.biInter_finset_mem (Finset.range n)).mpr fun m hm ↦
          Ultrafilter.compl_mem_iff_notMem.mpr (hAraw_not_mem m n (Finset.mem_range.mp hm))
      exact Filter.inter_mem (hAraw_mem n) hcompl
    have hA_disj : Pairwise (Disjoint on A) := by
      intro m n hne
      change Disjoint (A m) (A n)
      rw [Set.disjoint_left]
      intro x hxm hxn
      rcases lt_or_gt_of_ne hne with hlt | hgt
      · exact hxn.2 (mem_iUnion₂.mpr ⟨m, hlt, hxm.1⟩)
      · exact hxm.2 (mem_iUnion₂.mpr ⟨n, hgt, hxn.1⟩)
    -- Embed `Ultrafilter ℕ` into `K` via `v ↦ v.bind u`!
    let Ψ : Ultrafilter ℕ → Ultrafilter ℕ := fun v ↦ v.bind u
    have hΨ_mem : ∀ v : Ultrafilter ℕ, Ψ v ∈ K := by
      intro v
      by_contra hnotK
      obtain ⟨S, hSv, hSdisj⟩ := hKclosed (Ψ v) hnotK
      have hmemS : {n : ℕ | S ∈ u n} ∈ v := hSv
      obtain ⟨n, hn⟩ := v.nonempty_of_mem hmemS
      exact hSdisj (u n) hn (hu_mem_K n)
    have hΨ_inj : Injective Ψ := by
      intro v₁ v₂ hEq
      apply Ultrafilter.ext
      intro T
      let S : Set ℕ := ⋃ n ∈ T, A n
      have hSiff : ∀ n : ℕ, S ∈ u n ↔ n ∈ T := fun n ↦ by
        constructor
        · intro hSun
          by_contra hnT
          have hdisj : Disjoint (A n) S := by
            rw [Set.disjoint_left]
            intro x hxn hxS
            rcases mem_iUnion₂.mp hxS with ⟨m, hmT, hxm⟩
            have hnm : n ≠ m := fun h ↦ hnT (h ▸ hmT)
            exact Set.disjoint_left.mp (hA_disj hnm) hxn hxm
          have hempty : (∅ : Set ℕ) ∈ u n :=
            Filter.mem_of_superset (Filter.inter_mem (hA_mem n) hSun)
              (Set.disjoint_iff_inter_eq_empty.mp hdisj).le
          exact (u n).empty_notMem hempty
        · intro hnT
          exact Filter.mem_of_superset (hA_mem n) (subset_biUnion_of_mem hnT)
      have h1 : S ∈ Ψ v₁ ↔ T ∈ v₁ := by
        change {n : ℕ | S ∈ u n} ∈ v₁ ↔ T ∈ v₁
        have hset : {n : ℕ | S ∈ u n} = T := by ext n; exact hSiff n
        rw [hset]
      have h2 : S ∈ Ψ v₂ ↔ T ∈ v₂ := by
        change {n : ℕ | S ∈ u n} ∈ v₂ ↔ T ∈ v₂
        have hset : {n : ℕ | S ∈ u n} = T := by ext n; exact hSiff n
        rw [hset]
      rw [← h1, hEq, h2]
    have hmkU : #(Ultrafilter ℕ) = (2 : Cardinal.{0}) ^ (𝔠 : Cardinal.{0}) := by
      rw [Cardinal.mk_ultrafilter_of_infinite, Cardinal.mk_nat, Cardinal.two_power_aleph0]
    rw [← hmkU]
    exact Cardinal.mk_le_of_injective (f := fun v : Ultrafilter ℕ ↦ (⟨Ψ v, hΨ_mem v⟩ : K))
      fun _ _ h ↦ hΨ_inj (congrArg Subtype.val h)

/-- Existence of the Bernstein partition `(E, Z)` of `Ultrafilter ℕ \ range pure` in pure ZFC. -/
theorem exists_bernstein_betaNat :
    ∃ E Z : Set (Ultrafilter ℕ),
      Disjoint E (range (pure : ℕ → Ultrafilter ℕ)) ∧
      Disjoint Z (range (pure : ℕ → Ultrafilter ℕ)) ∧
      Disjoint E Z ∧
      #E = (2 : Cardinal.{0}) ^ (𝔠 : Cardinal.{0}) ∧
      ∀ K : Set (Ultrafilter ℕ), betaNatIsOpen Kᶜ →
        Disjoint K (range (pure : ℕ → Ultrafilter ℕ)) → Disjoint K Z → K.Finite := by
  classical
  let lam : Cardinal.{0} := (2 : Cardinal.{0}) ^ (𝔠 : Cardinal.{0})
  have hlam : (ℵ₀ : Cardinal.{0}) ≤ lam :=
    Cardinal.aleph0_lt_continuum.le.trans (Cardinal.cantor _).le
  let D : Set (Ultrafilter ℕ) := range (pure : ℕ → Ultrafilter ℕ)
  have hD : #D < lam :=
    (Cardinal.mk_range_le.trans (by rw [Cardinal.mk_nat])).trans_lt
      (Cardinal.aleph0_lt_continuum.trans (Cardinal.cantor _))
  let Fam : Set (Set (Ultrafilter ℕ)) :=
    {K | betaNatIsOpen Kᶜ ∧ Disjoint K D ∧ K.Infinite}
  -- Every `betaNatIsOpen` set is uniquely determined by `{A : Set ℕ | {v | A ∈ v} ⊆ U}`,
  -- so `#Fam ≤ #(Set (Set ℕ)) = 2 ^ 𝔠 = lam`.
  have hFam_le : #Fam ≤ lam := by
    let code : Fam → Set (Set ℕ) := fun K ↦ {A : Set ℕ | ∀ v : Ultrafilter ℕ, A ∈ v → v ∈ K.valᶜ}
    have hinj : Injective code := by
      intro K₁ K₂ hEq
      apply Subtype.ext
      apply compl_injective
      ext u
      constructor
      · intro hu
        obtain ⟨A, hAu, hAsub⟩ := K₁.property.1 u hu
        have hA2 : A ∈ code K₂ := hEq ▸ hAsub
        exact hA2 u hAu
      · intro hu
        obtain ⟨A, hAu, hAsub⟩ := K₂.property.1 u hu
        have hA1 : A ∈ code K₁ := hEq.symm ▸ hAsub
        exact hA1 u hAu
    calc
      #Fam ≤ #(Set (Set ℕ)) := Cardinal.mk_le_of_injective hinj
      _ = (2 : Cardinal.{0}) ^ (2 : Cardinal.{0}) ^ #ℕ := by rw [Cardinal.mk_set, Cardinal.mk_set]
      _ = lam := by rw [Cardinal.mk_nat, Cardinal.two_power_aleph0]
  have hFam_ne : Fam.Nonempty := by
    refine ⟨Dᶜ, ?_, disjoint_compl_left, ?_⟩
    · intro u hu
      rcases not_not.mp hu with ⟨n, rfl⟩
      exact ⟨{n}, rfl, fun v hv hvDc ↦ hvDc ⟨n, (eq_pure_of_singleton_mem hv).symm⟩⟩
    · by_contra hfin
      rw [Set.not_infinite] at hfin
      have : Finite (Dᶜ : Set (Ultrafilter ℕ)) := hfin.to_subtype
      have htot : #(Ultrafilter ℕ) < lam := by
        have hcov : (Set.univ : Set (Ultrafilter ℕ)) ⊆ D ∪ Dᶜ := fun _ _ ↦ em _
        calc
          #(Ultrafilter ℕ) = #(Set.univ : Set (Ultrafilter ℕ)) := Cardinal.mk_univ.symm
          _ ≤ #(D ∪ Dᶜ : Set _) := Cardinal.mk_le_mk_of_subset hcov
          _ ≤ #D + #(Dᶜ : Set _) := Cardinal.mk_union_le _ _
          _ < lam := Cardinal.add_lt_of_lt hlam hD ((Cardinal.lt_aleph0_of_finite _).trans_le hlam)
      have hmkU : #(Ultrafilter ℕ) = lam := by
        rw [Cardinal.mk_ultrafilter_of_infinite, Cardinal.mk_nat, Cardinal.two_power_aleph0]
      exact (hmkU ▸ htot).false
  have : Nonempty Fam := hFam_ne.to_subtype
  have hsurj_le : #Fam ≤ #(lam.ord.ToType) := by
    rw [Cardinal.mk_toType, Cardinal.card_ord]; exact hFam_le
  obtain ⟨eF, heF⟩ := exists_surj_of_le_mk hsurj_le
  obtain ⟨E, Z, hED, hZD, hEZ, hEcard, hZhit⟩ :=
    exists_bernstein_split hlam hD (fun α ↦ (eF α).val) fun α ↦
      mk_eq_two_pow_continuum_of_infinite_betaNatClosed (eF α).property.1 (eF α).property.2.2
  refine ⟨E, Z, hED, hZD, hEZ, hEcard, fun K hKcl hKD hKZ ↦ ?_⟩
  by_contra hKinf
  obtain ⟨α, hα⟩ := heF ⟨K, hKcl, hKD, hKinf⟩
  obtain ⟨z, hzZ, hzK⟩ := hZhit α
  have hKeq' : (eF α).val = K := congrArg Subtype.val hα
  rw [hKeq'] at hzK
  exact Set.disjoint_left.mp hKZ hzK hzZ

/-- Chosen Bernstein subset `E ⊆ Ultrafilter ℕ \ range pure`. -/
noncomputable def bernBetaE : Set (Ultrafilter ℕ) :=
  exists_bernstein_betaNat.choose

/-- Chosen Bernstein subset `Z ⊆ Ultrafilter ℕ \ range pure`. -/
noncomputable def bernBetaZ : Set (Ultrafilter ℕ) :=
  exists_bernstein_betaNat.choose_spec.choose

theorem bernBeta_spec :
    Disjoint bernBetaE (range (pure : ℕ → Ultrafilter ℕ)) ∧
    Disjoint bernBetaZ (range (pure : ℕ → Ultrafilter ℕ)) ∧
    Disjoint bernBetaE bernBetaZ ∧
    #bernBetaE = (2 : Cardinal.{0}) ^ (𝔠 : Cardinal.{0}) ∧
    ∀ K : Set (Ultrafilter ℕ), betaNatIsOpen Kᶜ →
      Disjoint K (range (pure : ℕ → Ultrafilter ℕ)) → Disjoint K bernBetaZ → K.Finite :=
  exists_bernstein_betaNat.choose_spec.choose_spec

/-- The Bernstein-partitioned `βℕ` space: points of `range pure` are isolated, points of `E` get
Katětov neighborhoods `{u} ∪ A`, and points of `Z` get standard `βℕ` neighborhoods `{v | A ∈ v}`.
It is `T₂`, ccc, separable, has `card = 2 ^ 𝔠`, `L ≤ 𝔠`, and a full discrete witness on `E`. -/
structure BernsteinBetaN : Type where
  /-- The underlying ultrafilter on `ℕ`. -/
  toUltrafilter : Ultrafilter ℕ

namespace BernsteinBetaN

theorem toUltrafilter_injective : Injective toUltrafilter := by
  rintro ⟨a⟩ ⟨b⟩ h; cases h; rfl

/-- Embedding of `ℕ` as isolated points. -/
def ofNat (n : ℕ) : BernsteinBetaN := ⟨pure n⟩

theorem ofNat_injective : Injective ofNat := fun _ _ h ↦
  Ultrafilter.pure_injective (congrArg toUltrafilter h)

instance : TopologicalSpace BernsteinBetaN where
  IsOpen U :=
    (∀ u ∈ toUltrafilter '' U, u ∉ range (pure : ℕ → Ultrafilter ℕ) → u ∉ bernBetaZ →
      ∃ A : Set ℕ, A ∈ u ∧ ∀ n ∈ A, ofNat n ∈ U) ∧
    (∀ u ∈ toUltrafilter '' U, u ∈ bernBetaZ →
      ∃ A : Set ℕ, A ∈ u ∧ ∀ v : Ultrafilter ℕ, A ∈ v → (⟨v⟩ : BernsteinBetaN) ∈ U)
  isOpen_univ := ⟨fun _ _ _ _ ↦ ⟨Set.univ, Filter.univ_mem, fun _ _ ↦ trivial⟩,
    fun _ _ _ ↦ ⟨Set.univ, Filter.univ_mem, fun _ _ ↦ trivial⟩⟩
  isOpen_inter U₁ U₂ h₁ h₂ := by
    refine ⟨fun u ⟨⟨w⟩, hw, hwEq⟩ hnp hnz ↦ ?_, fun u ⟨⟨w⟩, hw, hwEq⟩ hz ↦ ?_⟩
    · subst hwEq
      obtain ⟨A₁, hA₁u, hA₁⟩ := h₁.1 w ⟨⟨w⟩, hw.1, rfl⟩ hnp hnz
      obtain ⟨A₂, hA₂u, hA₂⟩ := h₂.1 w ⟨⟨w⟩, hw.2, rfl⟩ hnp hnz
      exact ⟨A₁ ∩ A₂, Filter.inter_mem hA₁u hA₂u, fun n hn ↦ ⟨hA₁ n hn.1, hA₂ n hn.2⟩⟩
    · subst hwEq
      obtain ⟨A₁, hA₁u, hA₁⟩ := h₁.2 w ⟨⟨w⟩, hw.1, rfl⟩ hz
      obtain ⟨A₂, hA₂u, hA₂⟩ := h₂.2 w ⟨⟨w⟩, hw.2, rfl⟩ hz
      exact ⟨A₁ ∩ A₂, Filter.inter_mem hA₁u hA₂u, fun v hv ↦
        ⟨hA₁ v (Filter.mem_of_superset hv inter_subset_left),
         hA₂ v (Filter.mem_of_superset hv inter_subset_right)⟩⟩
  isOpen_sUnion S hS := by
    refine ⟨fun u ⟨⟨w⟩, ⟨U, hUS, hwU⟩, hwEq⟩ hnp hnz ↦ ?_,
      fun u ⟨⟨w⟩, ⟨U, hUS, hwU⟩, hwEq⟩ hz ↦ ?_⟩
    · subst hwEq
      obtain ⟨A, hAu, hAsub⟩ := (hS U hUS).1 w ⟨⟨w⟩, hwU, rfl⟩ hnp hnz
      exact ⟨A, hAu, fun n hn ↦ mem_sUnion.mpr ⟨U, hUS, hAsub n hn⟩⟩
    · subst hwEq
      obtain ⟨A, hAu, hAsub⟩ := (hS U hUS).2 w ⟨⟨w⟩, hwU, rfl⟩ hz
      exact ⟨A, hAu, fun v hv ↦ mem_sUnion.mpr ⟨U, hUS, hAsub v hv⟩⟩

theorem isOpen_iff {U : Set BernsteinBetaN} :
    IsOpen U ↔
      (∀ u ∈ toUltrafilter '' U, u ∉ range (pure : ℕ → Ultrafilter ℕ) → u ∉ bernBetaZ →
        ∃ A : Set ℕ, A ∈ u ∧ ∀ n ∈ A, ofNat n ∈ U) ∧
      (∀ u ∈ toUltrafilter '' U, u ∈ bernBetaZ →
        ∃ A : Set ℕ, A ∈ u ∧ ∀ v : Ultrafilter ℕ, A ∈ v → (⟨v⟩ : BernsteinBetaN) ∈ U) := Iff.rfl

theorem isOpen_basic (A : Set ℕ) : IsOpen {x : BernsteinBetaN | A ∈ x.toUltrafilter} := by
  rw [isOpen_iff]
  refine ⟨fun u ⟨⟨w⟩, hw, hwEq⟩ _ _ ↦ ?_, fun u ⟨⟨w⟩, hw, hwEq⟩ _ ↦ ?_⟩
  · subst hwEq; exact ⟨A, hw, fun n hn ↦ hn⟩
  · subst hwEq; exact ⟨A, hw, fun v hv ↦ hv⟩

instance : T2Space BernsteinBetaN where
  t2 a b hne := by
    have hne' : a.toUltrafilter ≠ b.toUltrafilter := fun h ↦ hne (toUltrafilter_injective h)
    have hex : ∃ A : Set ℕ, A ∈ a.toUltrafilter ∧ A ∉ b.toUltrafilter := by
      by_contra hall; push Not at hall
      apply hne'
      exact Ultrafilter.ext fun A ↦ ⟨hall A, fun hAb ↦ by
        by_contra hAa
        exact (Ultrafilter.compl_mem_iff_notMem.mp
          (hall Aᶜ (Ultrafilter.compl_mem_iff_notMem.mpr hAa))) hAb⟩
    obtain ⟨A, hAa, hAb⟩ := hex
    refine ⟨{x | A ∈ x.toUltrafilter}, {x | Aᶜ ∈ x.toUltrafilter}, isOpen_basic A,
      isOpen_basic Aᶜ, hAa, Ultrafilter.compl_mem_iff_notMem.mpr hAb, ?_⟩
    rw [Set.disjoint_left]
    intro x hxA hxAc
    exact (Ultrafilter.compl_mem_iff_notMem.mp hxAc) hxA

instance : Infinite BernsteinBetaN :=
  Infinite.of_injective ofNat ofNat_injective

theorem card_eq : card BernsteinBetaN = (2 : Cardinal.{0}) ^ (𝔠 : Cardinal.{0}) := by
  rw [card_eq_mk]
  have e : BernsteinBetaN ≃ Ultrafilter ℕ :=
    ⟨toUltrafilter, BernsteinBetaN.mk, fun _ ↦ rfl, fun _ ↦ rfl⟩
  rw [Cardinal.mk_congr e, Cardinal.mk_ultrafilter_of_infinite, Cardinal.mk_nat,
    Cardinal.two_power_aleph0]

theorem dense_range_ofNat : Dense (range ofNat) := by
  rw [dense_iff_inter_open]
  intro U hU ⟨⟨u⟩, huU⟩
  by_cases hp : u ∈ range (pure : ℕ → Ultrafilter ℕ)
  · rcases hp with ⟨n, rfl⟩; exact ⟨ofNat n, huU, ⟨n, rfl⟩⟩
  · by_cases hz : u ∈ bernBetaZ
    · obtain ⟨A, hAu, hAsub⟩ := (isOpen_iff.mp hU).2 u ⟨⟨u⟩, huU, rfl⟩ hz
      obtain ⟨n, hnA⟩ := u.nonempty_of_mem hAu
      exact ⟨ofNat n, hAsub (pure n) hnA, ⟨n, rfl⟩⟩
    · obtain ⟨A, hAu, hAsub⟩ := (isOpen_iff.mp hU).1 u ⟨⟨u⟩, huU, rfl⟩ hp hz
      obtain ⟨n, hnA⟩ := u.nonempty_of_mem hAu
      exact ⟨ofNat n, hAsub n hnA, ⟨n, rfl⟩⟩

theorem density_eq : density BernsteinBetaN = (ℵ₀ : Cardinal.{0}) :=
  le_antisymm ((density_le_of_dense dense_range_ofNat).trans
    (max_le le_rfl (Cardinal.mk_range_le.trans (by rw [Cardinal.mk_nat])))) (aleph0_le_density _)

theorem cellularity_eq : cellularity BernsteinBetaN = (ℵ₀ : Cardinal.{0}) :=
  le_antisymm ((cellularity_le_density _).trans density_eq.le) (aleph0_le_cellularity _)

theorem lindelofDegree_le_continuum :
    lindelofDegree BernsteinBetaN ≤ (𝔠 : Cardinal.{0}) := by
  rw [lindelofDegree_le_iff Cardinal.aleph0_lt_continuum.le]
  intro 𝒰 h𝒰open h𝒰cov
  classical
  let good : Set (Set ℕ) := {A | ∃ U ∈ 𝒰, ∀ v : Ultrafilter ℕ, A ∈ v → (⟨v⟩ : BernsteinBetaN) ∈ U}
  choose covA hcovA𝒰 hcovAsub using fun A : good ↦ A.property
  let W : Set (Ultrafilter ℕ) := ⋃ A : good, {v : Ultrafilter ℕ | A.val ∈ v}
  have hWopen : betaNatIsOpen W := by
    intro v hv
    rcases mem_iUnion.mp hv with ⟨A, hAv⟩
    exact ⟨A.val, hAv, fun w hw ↦ mem_iUnion.mpr ⟨A, hw⟩⟩
  have hZsubW : bernBetaZ ⊆ W := by
    intro u huZ
    rcases mem_sUnion.mp (h𝒰cov.symm ▸ mem_univ (⟨u⟩ : BernsteinBetaN)) with ⟨U, hU𝒰, huU⟩
    obtain ⟨A, hAu, hAsub⟩ := (isOpen_iff.mp (h𝒰open U hU𝒰)).2 u ⟨⟨u⟩, huU, rfl⟩ huZ
    exact mem_iUnion.mpr ⟨⟨A, U, hU𝒰, hAsub⟩, hAu⟩
  -- `K := Wᶜ \ range pure` is `betaNat`-closed, disjoint from `range pure` and `bernBetaZ`,
  -- hence finite!
  let K : Set (Ultrafilter ℕ) := Wᶜ \ range (pure : ℕ → Ultrafilter ℕ)
  have hKcl : betaNatIsOpen Kᶜ := by
    intro u hu
    by_cases huW : u ∈ W
    · obtain ⟨A, hAu, hAsub⟩ := hWopen u huW
      exact ⟨A, hAu, fun v hv hbad ↦ hbad.1 (hAsub v hv)⟩
    · have hup : u ∈ range (pure : ℕ → Ultrafilter ℕ) := by
        by_contra hnp; exact hu ⟨huW, hnp⟩
      rcases hup with ⟨n, rfl⟩
      exact ⟨{n}, rfl, fun v hv hbad ↦ hbad.2 ⟨n, (eq_pure_of_singleton_mem hv).symm⟩⟩
  have hKfin : K.Finite :=
    bernBeta_spec.2.2.2.2 K hKcl disjoint_sdiff_left
      (Set.disjoint_left.mpr fun z hzK hzZ ↦ hzK.1 (hZsubW hzZ))
  -- Cover `K` (finite) and `range ofNat` (countable) directly.
  choose covK hcovK𝒰 hcovKmem using fun u : K ↦
    mem_sUnion.mp (h𝒰cov.symm ▸ mem_univ (⟨u.val⟩ : BernsteinBetaN))
  choose covN hcovN𝒰 hcovNmem using fun n : ℕ ↦
    mem_sUnion.mp (h𝒰cov.symm ▸ mem_univ (ofNat n))
  let 𝒱 : Set (Set BernsteinBetaN) := range covA ∪ range covK ∪ range covN
  refine ⟨𝒱, ?_, ?_, ?_⟩
  · rintro U ((⟨A, rfl⟩ | ⟨u, rfl⟩) | ⟨n, rfl⟩)
    · exact hcovA𝒰 A
    · exact hcovK𝒰 u
    · exact hcovN𝒰 n
  · have hA : #(range covA) ≤ (𝔠 : Cardinal.{0}) := by
      calc
        #(range covA) ≤ #good := Cardinal.mk_range_le
        _ ≤ #(Set ℕ) := Cardinal.mk_subtype_le _
        _ = 𝔠 := by rw [Cardinal.mk_set, Cardinal.mk_nat, Cardinal.two_power_aleph0]
    have hK : #(range covK) ≤ (ℵ₀ : Cardinal.{0}) := by
      have := hKfin.to_subtype
      exact Cardinal.mk_range_le.trans (Cardinal.lt_aleph0_of_finite _).le
    have hN : #(range covN) ≤ (ℵ₀ : Cardinal.{0}) :=
      Cardinal.mk_range_le.trans (by rw [Cardinal.mk_nat])
    have hcinf : (ℵ₀ : Cardinal.{0}) ≤ (𝔠 : Cardinal.{0}) := Cardinal.aleph0_lt_continuum.le
    calc
      #𝒱 ≤ #(range covA ∪ range covK : Set _) + #(range covN) := Cardinal.mk_union_le _ _
      _ ≤ (#(range covA) + #(range covK)) + #(range covN) :=
        add_le_add (Cardinal.mk_union_le _ _) le_rfl
      _ ≤ (𝔠 + ℵ₀) + ℵ₀ := add_le_add (add_le_add hA hK) hN
      _ = 𝔠 := by
        rw [Cardinal.add_eq_max hcinf, max_eq_left hcinf,
          Cardinal.add_eq_max hcinf, max_eq_left hcinf]
  · ext ⟨u⟩; simp only [mem_sUnion, mem_univ, iff_true]
    by_cases huW : u ∈ W
    · rcases mem_iUnion.mp huW with ⟨A, hAu⟩
      exact ⟨covA A, Or.inl (Or.inl ⟨A, rfl⟩), hcovAsub A u hAu⟩
    · by_cases hup : u ∈ range (pure : ℕ → Ultrafilter ℕ)
      · rcases hup with ⟨n, rfl⟩
        exact ⟨covN n, Or.inr ⟨n, rfl⟩, hcovNmem n⟩
      · exact ⟨covK ⟨u, huW, hup⟩, Or.inl (Or.inr ⟨⟨u, huW, hup⟩, rfl⟩), hcovKmem ⟨u, huW, hup⟩⟩

/-- Full-cardinality discrete witness on `BernsteinBetaN` via `bernBetaE`. -/
noncomputable def discreteWitness : DiscreteWitness BernsteinBetaN where
  idx := bernBetaE
  mk_idx_eq := by
    rw [bernBeta_spec.2.2.2.1, ← card_eq_mk (X := BernsteinBetaN), card_eq]
  infinite := inferInstance
  pt u := ⟨u.val⟩
  openSet u := insert ⟨u.val⟩ (range ofNat)
  isOpen_openSet u := by
    rw [isOpen_iff]
    refine ⟨fun v _ _ _ ↦ ⟨Set.univ, Filter.univ_mem, fun n _ ↦ Or.inr ⟨n, rfl⟩⟩,
      fun v ⟨⟨w⟩, hw, hwEq⟩ hvZ ↦ ?_⟩
    exfalso
    subst hwEq
    rcases hw with hEq | ⟨n, hEq⟩
    · have hwEq : w = u.val := congrArg toUltrafilter hEq
      exact Set.disjoint_left.mp bernBeta_spec.2.2.1 u.property (hwEq ▸ hvZ)
    · have hwEq : pure n = w := congrArg toUltrafilter hEq
      exact Set.disjoint_left.mp bernBeta_spec.2.1 hvZ ⟨n, hwEq⟩
  mem_openSet_iff v u := by
    constructor
    · rintro (hEq | ⟨n, hEq⟩)
      · exact Subtype.ext (congrArg toUltrafilter hEq)
      · exfalso
        have hvEq : pure n = v.val := congrArg toUltrafilter hEq
        exact Set.disjoint_left.mp bernBeta_spec.1 v.property ⟨n, hvEq⟩
    · rintro rfl; exact mem_insert _ _

end BernsteinBetaN

/-- Pure-ZFC witness to `(0, 0, 3, 1, 3, 2)`:
`IndepTailApex BernsteinBetaN ⊕ NiemytzkiSub 𝔠` realizes
`(ℵ₀, ℵ₀, 2 ^ (2 ^ 𝔠), 𝔠, 2 ^ (2 ^ 𝔠), 2 ^ 𝔠)` in pure ZFC! -/
theorem classicSixVec_bernsteinBetaN_apex_sum_niemytzki :
    classicSixVec (IndepTailApex BernsteinBetaN BernsteinBetaN.discreteWitness ⊕
        NiemytzkiSub (𝔠 : Cardinal.{0}) le_rfl) =
      ![(ℵ₀ : Cardinal.{0}), (ℵ₀ : Cardinal.{0}),
        (2 : Cardinal.{0}) ^ ((2 : Cardinal.{0}) ^ (𝔠 : Cardinal.{0})),
        (𝔠 : Cardinal.{0}),
        (2 : Cardinal.{0}) ^ ((2 : Cardinal.{0}) ^ (𝔠 : Cardinal.{0})),
        (2 : Cardinal.{0}) ^ (𝔠 : Cardinal.{0})] := by
  let A := IndepTailApex BernsteinBetaN BernsteinBetaN.discreteWitness
  let N := NiemytzkiSub (𝔠 : Cardinal.{0}) le_rfl
  have hc0 : (ℵ₀ : Cardinal.{0}) ≤ (𝔠 : Cardinal.{0}) := Cardinal.aleph0_lt_continuum.le
  have : Infinite N := NiemytzkiSub.infinite le_rfl
  have hA := classicSixVec_indepTailApex BernsteinBetaN.discreteWitness
  have hAc : cellularity A = ℵ₀ := by
    have h0 := congrFun hA 0
    simp only [classicSixVec, Matrix.cons_val] at h0
    exact h0.trans BernsteinBetaN.cellularity_eq
  have hAd : density A = ℵ₀ := by
    have h1 := congrFun hA 1
    simp only [classicSixVec, Matrix.cons_val] at h1
    exact h1.trans BernsteinBetaN.density_eq
  have hAw : weight A = (2 : Cardinal.{0}) ^ ((2 : Cardinal.{0}) ^ (𝔠 : Cardinal.{0})) := by
    have h2 := congrFun hA 2
    simp only [classicSixVec, Matrix.cons_val] at h2
    exact h2.trans (by rw [BernsteinBetaN.card_eq])
  have hAL : lindelofDegree A ≤ 𝔠 := by
    have h3 := congrFun hA 3
    simp only [classicSixVec, Matrix.cons_val] at h3
    change lindelofDegree A ≤ 𝔠
    rw [h3]; exact BernsteinBetaN.lindelofDegree_le_continuum
  have hAχ : character A = (2 : Cardinal.{0}) ^ ((2 : Cardinal.{0}) ^ (𝔠 : Cardinal.{0})) := by
    have h4 := congrFun hA 4
    simp only [classicSixVec, Matrix.cons_val] at h4
    exact h4.trans (by rw [BernsteinBetaN.card_eq])
  have hAX : card A = (2 : Cardinal.{0}) ^ (𝔠 : Cardinal.{0}) := by
    have h5 := congrFun hA 5
    simp only [classicSixVec, Matrix.cons_val] at h5
    exact h5.trans BernsteinBetaN.card_eq
  ext i; fin_cases i
  · have h := classicSixVec_sum A N 0
    simp only [classicSixVec] at h ⊢
    rw [h, hAc, NiemytzkiSub.cellularity_eq le_rfl, max_self]; rfl
  · have h := classicSixVec_sum A N 1
    simp only [classicSixVec] at h ⊢
    rw [h, hAd, NiemytzkiSub.density_eq le_rfl, max_self]; rfl
  · have h := classicSixVec_sum A N 2
    simp only [classicSixVec] at h ⊢
    rw [h, hAw, NiemytzkiSub.weight_eq hc0 le_rfl,
      max_eq_left ((Cardinal.cantor _).le.trans (Cardinal.cantor _).le)]; rfl
  · have h := classicSixVec_sum A N 3
    simp only [classicSixVec] at h ⊢
    rw [h, NiemytzkiSub.lindelofDegree_eq hc0 le_rfl, max_eq_right hAL]; rfl
  · have h := classicSixVec_sum A N 4
    simp only [classicSixVec] at h ⊢
    rw [h, hAχ, NiemytzkiSub.character_eq le_rfl,
      max_eq_left (hc0.trans ((Cardinal.cantor _).le.trans (Cardinal.cantor _).le))]; rfl
  · have h := classicSixVec_sum A N 5
    simp only [classicSixVec] at h ⊢
    rw [h, hAX, NiemytzkiSub.card_eq hc0 le_rfl, max_eq_left (Cardinal.cantor _).le]; rfl

/-! #### 2B: `BernsteinSigCant κ` (GCH witness to `(0, k, k+3, k+1, k+3, k+2)`) -/

/-- Existence of a Bernstein partition `(E, Z)` of `(SigmaZero κ × CantorCube (2 ^ κ)) \ D` under
GCH, where `Z` meets every closed subset of size `2 ^ (2 ^ κ)` (so every closed set disjoint from
`Z` has size `≤ 2 ^ κ`). -/
theorem exists_bernstein_sigCant {κ : Cardinal.{0}} (hκ : (ℵ₀ : Cardinal.{0}) ≤ κ)
    (hGCH : GCH.{0}) :
    ∃ E Z : Set (KatetovDenseSig.Base κ),
      Disjoint E (sigCantDenseSet κ) ∧
      Disjoint Z (sigCantDenseSet κ) ∧
      Disjoint E Z ∧
      #E = (2 : Cardinal.{0}) ^ ((2 : Cardinal.{0}) ^ κ) ∧
      ∀ K : Set (KatetovDenseSig.Base κ), IsClosed K → Disjoint K Z →
        #K ≤ (2 : Cardinal.{0}) ^ κ := by
  classical
  let B := KatetovDenseSig.Base κ
  let D := sigCantDenseSet κ
  let lam : Cardinal.{0} := (2 : Cardinal.{0}) ^ ((2 : Cardinal.{0}) ^ κ)
  have h2κ : (ℵ₀ : Cardinal.{0}) ≤ (2 : Cardinal.{0}) ^ κ := hκ.trans (Cardinal.cantor κ).le
  have hlam : (ℵ₀ : Cardinal.{0}) ≤ lam := h2κ.trans (Cardinal.cantor _).le
  have hD : #D < lam :=
    (sigCantDenseSet_mk_le hκ).trans_lt ((Cardinal.cantor κ).trans (Cardinal.cantor _))
  let Fam : Set (Set B) := {K | IsClosed K ∧ #K = lam}
  have hwB : weight B = (2 : Cardinal.{0}) ^ κ :=
    congrFun (classicSixVec_sigmaZero_prod_cantor hκ (Cardinal.cantor κ).le le_rfl) 2
  obtain ⟨ℬ, hℬbasis, hℬcard⟩ := exists_basis_mk_le_weight B
  have hFam_le : #Fam ≤ lam := by
    let code : Fam → Set ℬ := fun K ↦ {b : ℬ | b.val ⊆ K.valᶜ}
    have hinj : Injective code := by
      intro K₁ K₂ hEq
      apply Subtype.ext; apply compl_injective; ext x
      constructor
      · intro hx
        obtain ⟨b, hbℬ, hxb, hbsub⟩ :=
          hℬbasis.mem_nhds_iff.mp (K₁.property.1.isOpen_compl.mem_nhds hx)
        have hb2 : (⟨b, hbℬ⟩ : ℬ) ∈ code K₂ := hEq ▸ hbsub
        exact hb2 hxb
      · intro hx
        obtain ⟨b, hbℬ, hxb, hbsub⟩ :=
          hℬbasis.mem_nhds_iff.mp (K₂.property.1.isOpen_compl.mem_nhds hx)
        have hb1 : (⟨b, hbℬ⟩ : ℬ) ∈ code K₁ := hEq.symm ▸ hbsub
        exact hb1 hxb
    calc
      #Fam ≤ #(Set ℬ) := Cardinal.mk_le_of_injective hinj
      _ = (2 : Cardinal.{0}) ^ #ℬ := Cardinal.mk_set
      _ ≤ (2 : Cardinal.{0}) ^ ((2 : Cardinal.{0}) ^ κ) :=
        Cardinal.power_le_power_left (by norm_num) (hℬcard.trans hwB.le)
  have hBcard : #B = lam := by
    have : Infinite (SigmaZero κ) := SigmaZero.infinite hκ
    have : Infinite (CantorCube ((2 : Cardinal.{0}) ^ κ)) := CantorCube.infinite h2κ
    rw [← card_eq_mk]
    exact congrFun (classicSixVec_sigmaZero_prod_cantor hκ (Cardinal.cantor κ).le le_rfl) 5
  have hFam_ne : Fam.Nonempty := ⟨Set.univ, isClosed_univ, by rw [Cardinal.mk_univ, hBcard]⟩
  have : Nonempty Fam := hFam_ne.to_subtype
  have hsurj_le : #Fam ≤ #(lam.ord.ToType) := by
    rw [Cardinal.mk_toType, Cardinal.card_ord]; exact hFam_le
  obtain ⟨eF, heF⟩ := exists_surj_of_le_mk hsurj_le
  obtain ⟨E, Z, hED, hZD, hEZ, hEcard, hZhit⟩ :=
    exists_bernstein_split hlam hD (fun α ↦ (eF α).val) fun α ↦ (eF α).property.2
  refine ⟨E, Z, hED, hZD, hEZ, hEcard, fun K hKcl hKZ ↦ ?_⟩
  by_contra hgt
  push Not at hgt
  have hKeq : #K = lam := by
    have hKle : #K ≤ lam := (Cardinal.mk_subtype_le _).trans hBcard.le
    have hsucc : Order.succ ((2 : Cardinal.{0}) ^ κ) ≤ #K := Order.succ_le_of_lt hgt
    rw [← hGCH ((2 : Cardinal.{0}) ^ κ) h2κ] at hsucc
    exact le_antisymm hKle hsucc
  obtain ⟨α, hα⟩ := heF ⟨K, hKcl, hKeq⟩
  obtain ⟨z, hzZ, hzK⟩ := hZhit α
  have hKeq' : (eF α).val = K := congrArg Subtype.val hα
  rw [hKeq'] at hzK
  exact Set.disjoint_left.mp hKZ hzK hzZ

/-- Chosen Bernstein subset `E ⊆ Base κ \ D` under GCH. -/
noncomputable def bernSigE {κ : Cardinal.{0}} (hκ : (ℵ₀ : Cardinal.{0}) ≤ κ) (hGCH : GCH.{0}) :
    Set (KatetovDenseSig.Base κ) :=
  (exists_bernstein_sigCant hκ hGCH).choose

/-- Chosen Bernstein subset `Z ⊆ Base κ \ D` under GCH. -/
noncomputable def bernSigZ {κ : Cardinal.{0}} (hκ : (ℵ₀ : Cardinal.{0}) ≤ κ) (hGCH : GCH.{0}) :
    Set (KatetovDenseSig.Base κ) :=
  (exists_bernstein_sigCant hκ hGCH).choose_spec.choose

theorem bernSig_spec {κ : Cardinal.{0}} (hκ : (ℵ₀ : Cardinal.{0}) ≤ κ) (hGCH : GCH.{0}) :
    Disjoint (bernSigE hκ hGCH) (sigCantDenseSet κ) ∧
    Disjoint (bernSigZ hκ hGCH) (sigCantDenseSet κ) ∧
    Disjoint (bernSigE hκ hGCH) (bernSigZ hκ hGCH) ∧
    #(bernSigE hκ hGCH) = (2 : Cardinal.{0}) ^ ((2 : Cardinal.{0}) ^ κ) ∧
    ∀ K : Set (KatetovDenseSig.Base κ), IsClosed K → Disjoint K (bernSigZ hκ hGCH) →
      #K ≤ (2 : Cardinal.{0}) ^ κ :=
  (exists_bernstein_sigCant hκ hGCH).choose_spec.choose_spec

/-- The Bernstein-partitioned refinement of `SigmaZero κ × CantorCube (2 ^ κ)` under GCH. -/
structure BernsteinSigCant {κ : Cardinal.{0}} (hκ : (ℵ₀ : Cardinal.{0}) ≤ κ) (hGCH : GCH.{0}) :
    Type where
  /-- The underlying point in `SigmaZero κ × CantorCube (2 ^ κ)`. -/
  toBase : KatetovDenseSig.Base κ

namespace BernsteinSigCant

variable {κ : Cardinal.{0}} {hκ : (ℵ₀ : Cardinal.{0}) ≤ κ} {hGCH : GCH.{0}}

theorem toBase_injective : Injective (toBase (hκ := hκ) (hGCH := hGCH)) := by
  rintro ⟨a⟩ ⟨b⟩ h; cases h; rfl

instance : TopologicalSpace (BernsteinSigCant hκ hGCH) where
  IsOpen U :=
    IsOpen ((Subtype.val : sigCantDenseSet κ → KatetovDenseSig.Base κ) ⁻¹'
        (BernsteinSigCant.mk ⁻¹' U)) ∧
    (∀ y ∈ BernsteinSigCant.mk ⁻¹' U, y ∉ sigCantDenseSet κ → y ∉ bernSigZ hκ hGCH →
      ∃ V : Set (KatetovDenseSig.Base κ), IsOpen V ∧ y ∈ V ∧
        V ∩ sigCantDenseSet κ ⊆ BernsteinSigCant.mk ⁻¹' U) ∧
    (∀ y ∈ BernsteinSigCant.mk ⁻¹' U, y ∈ bernSigZ hκ hGCH →
      ∃ V : Set (KatetovDenseSig.Base κ), IsOpen V ∧ y ∈ V ∧ V ⊆ BernsteinSigCant.mk ⁻¹' U)
  isOpen_univ := ⟨isOpen_univ, fun _ _ _ _ ↦ ⟨Set.univ, isOpen_univ, trivial, subset_univ _⟩,
    fun _ _ _ ↦ ⟨Set.univ, isOpen_univ, trivial, subset_univ _⟩⟩
  isOpen_inter U₁ U₂ h₁ h₂ := by
    refine ⟨h₁.1.inter h₂.1, fun y hy hD hZ ↦ ?_, fun y hy hZ ↦ ?_⟩
    · obtain ⟨V₁, hV₁, hy₁, hsub₁⟩ := h₁.2.1 y hy.1 hD hZ
      obtain ⟨V₂, hV₂, hy₂, hsub₂⟩ := h₂.2.1 y hy.2 hD hZ
      exact ⟨V₁ ∩ V₂, hV₁.inter hV₂, ⟨hy₁, hy₂⟩,
        fun z hz ↦ ⟨hsub₁ ⟨hz.1.1, hz.2⟩, hsub₂ ⟨hz.1.2, hz.2⟩⟩⟩
    · obtain ⟨V₁, hV₁, hy₁, hsub₁⟩ := h₁.2.2 y hy.1 hZ
      obtain ⟨V₂, hV₂, hy₂, hsub₂⟩ := h₂.2.2 y hy.2 hZ
      exact ⟨V₁ ∩ V₂, hV₁.inter hV₂, ⟨hy₁, hy₂⟩, fun z hz ↦ ⟨hsub₁ hz.1, hsub₂ hz.2⟩⟩
  isOpen_sUnion S hS := by
    refine ⟨?_, fun y hy hD hZ ↦ ?_, fun y hy hZ ↦ ?_⟩
    · have hEq : (Subtype.val : sigCantDenseSet κ → KatetovDenseSig.Base κ) ⁻¹'
          (BernsteinSigCant.mk ⁻¹' ⋃₀ S) =
          ⋃ U ∈ S, (Subtype.val : sigCantDenseSet κ → KatetovDenseSig.Base κ) ⁻¹'
            (BernsteinSigCant.mk ⁻¹' U) := by ext x; simp
      rw [hEq]; exact isOpen_biUnion fun U hUS ↦ (hS U hUS).1
    · rcases mem_sUnion.mp hy with ⟨U, hUS, hyU⟩
      obtain ⟨V, hV, hyV, hsub⟩ := (hS U hUS).2.1 y hyU hD hZ
      exact ⟨V, hV, hyV, hsub.trans (preimage_mono (subset_sUnion_of_mem hUS))⟩
    · rcases mem_sUnion.mp hy with ⟨U, hUS, hyU⟩
      obtain ⟨V, hV, hyV, hsub⟩ := (hS U hUS).2.2 y hyU hZ
      exact ⟨V, hV, hyV, hsub.trans (preimage_mono (subset_sUnion_of_mem hUS))⟩

theorem isOpen_iff {U : Set (BernsteinSigCant hκ hGCH)} :
    IsOpen U ↔
      IsOpen ((Subtype.val : sigCantDenseSet κ → KatetovDenseSig.Base κ) ⁻¹'
          (BernsteinSigCant.mk ⁻¹' U)) ∧
      (∀ y ∈ BernsteinSigCant.mk ⁻¹' U, y ∉ sigCantDenseSet κ → y ∉ bernSigZ hκ hGCH →
        ∃ V : Set (KatetovDenseSig.Base κ), IsOpen V ∧ y ∈ V ∧
          V ∩ sigCantDenseSet κ ⊆ BernsteinSigCant.mk ⁻¹' U) ∧
      (∀ y ∈ BernsteinSigCant.mk ⁻¹' U, y ∈ bernSigZ hκ hGCH →
        ∃ V : Set (KatetovDenseSig.Base κ), IsOpen V ∧ y ∈ V ∧
          V ⊆ BernsteinSigCant.mk ⁻¹' U) := Iff.rfl

theorem continuous_toBase : Continuous (toBase (hκ := hκ) (hGCH := hGCH)) := by
  rw [continuous_def]
  intro V hV
  rw [isOpen_iff]
  exact ⟨hV.preimage continuous_subtypeVal,
    fun y hy _ _ ↦ ⟨V, hV, hy, inter_subset_left⟩,
    fun y hy _ ↦ ⟨V, hV, hy, Subset.rfl⟩⟩

instance : T2Space (BernsteinSigCant hκ hGCH) where
  t2 a b hne := by
    have hne' : a.toBase ≠ b.toBase := fun h ↦ hne (toBase_injective h)
    obtain ⟨U, V, hU, hV, ha, hb, hdisj⟩ := t2_separation hne'
    exact ⟨toBase ⁻¹' U, toBase ⁻¹' V, hU.preimage continuous_toBase,
      hV.preimage continuous_toBase, ha, hb, hdisj.preimage toBase⟩

instance infinite : Infinite (BernsteinSigCant hκ hGCH) := by
  have : Infinite (SigmaZero κ) := SigmaZero.infinite hκ
  have : Infinite (CantorCube ((2 : Cardinal.{0}) ^ κ)) :=
    CantorCube.infinite (hκ.trans (Cardinal.cantor κ).le)
  exact Infinite.of_injective BernsteinSigCant.mk fun _ _ h ↦ congrArg toBase h

theorem card_eq :
    card (BernsteinSigCant hκ hGCH) = (2 : Cardinal.{0}) ^ ((2 : Cardinal.{0}) ^ κ) := by
  have e : BernsteinSigCant hκ hGCH ≃ KatetovDenseSig.Base κ :=
    ⟨toBase, BernsteinSigCant.mk, fun _ ↦ rfl, fun _ ↦ rfl⟩
  rw [card_congr e]
  exact congrFun (classicSixVec_sigmaZero_prod_cantor hκ (Cardinal.cantor κ).le le_rfl) 5

/-- Homeomorphism `sigCantDenseSet κ ≃ₜ mk '' sigCantDenseSet κ`. -/
noncomputable def denseHomeomorph :
    sigCantDenseSet κ ≃ₜ (BernsteinSigCant.mk (hκ := hκ) (hGCH := hGCH) '' sigCantDenseSet κ) where
  toFun d := ⟨⟨d.val⟩, ⟨d.val, d.property, rfl⟩⟩
  invFun q := ⟨q.val.toBase, by
    rcases q.property with ⟨y, hy, hEq⟩; exact (congrArg toBase hEq) ▸ hy⟩
  left_inv _ := rfl
  right_inv _ := by rcases ‹_› with ⟨⟨_⟩, _⟩; rfl
  continuous_toFun := by
    rw [continuous_induced_rng, continuous_def]
    intro U hU; exact (isOpen_iff.mp hU).1
  continuous_invFun := by
    rw [continuous_induced_rng, continuous_def]
    intro V hV
    rw [isOpen_induced_iff]
    refine ⟨BernsteinSigCant.mk (hκ := hκ) (hGCH := hGCH) '' (V ∩ sigCantDenseSet κ), ?_, ?_⟩
    · rw [isOpen_iff]
      refine ⟨?_, fun y hy hyD _ ↦ ?_, fun y hy hyZ ↦ ?_⟩
      · have hEq : (Subtype.val : sigCantDenseSet κ → KatetovDenseSig.Base κ) ⁻¹'
            (BernsteinSigCant.mk (hκ := hκ) (hGCH := hGCH) ⁻¹'
              (BernsteinSigCant.mk (hκ := hκ) (hGCH := hGCH) '' (V ∩ sigCantDenseSet κ))) =
            Subtype.val ⁻¹' V := by
          ext ⟨x, hx⟩; simp only [mem_preimage, mem_image, mem_inter_iff]
          refine ⟨fun ⟨z, ⟨hzV, _⟩, hEq⟩ ↦ ?_, fun hxV ↦ ⟨x, ⟨hxV, hx⟩, rfl⟩⟩
          have hzx : z = x := congrArg (toBase (hκ := hκ) (hGCH := hGCH)) hEq
          exact hzx ▸ hzV
        rw [hEq]; exact hV.preimage continuous_subtypeVal
      · rcases hy with ⟨z, ⟨_, hzD⟩, hEq⟩
        have hzy : z = y := congrArg (toBase (hκ := hκ) (hGCH := hGCH)) hEq
        exact absurd (hzy ▸ hzD) hyD
      · rcases hy with ⟨z, ⟨_, hzD⟩, hEq⟩
        have hzy : z = y := congrArg (toBase (hκ := hκ) (hGCH := hGCH)) hEq
        exact absurd (hzy ▸ hzD)
          (Set.disjoint_left.mp (bernSig_spec hκ hGCH).2.1 hyZ)
    · ext ⟨x, hx⟩
      rcases hx with ⟨z, hzD, rfl⟩
      simp only [mem_preimage, mem_image, mem_inter_iff]
      refine ⟨fun ⟨w, ⟨hwV, _⟩, hEq⟩ ↦ ?_, fun hzV ↦ ⟨z, ⟨hzV, hzD⟩, rfl⟩⟩
      have hwz : w = z := congrArg (toBase (hκ := hκ) (hGCH := hGCH)) hEq
      exact hwz ▸ hwV

theorem dense_mk_denseSet :
    Dense (BernsteinSigCant.mk (hκ := hκ) (hGCH := hGCH) '' sigCantDenseSet κ) := by
  rw [dense_iff_inter_open]
  intro U hU ⟨⟨y⟩, hyU⟩
  by_cases hyD : y ∈ sigCantDenseSet κ
  · exact ⟨⟨y⟩, hyU, ⟨y, hyD, rfl⟩⟩
  · by_cases hyZ : y ∈ bernSigZ hκ hGCH
    · obtain ⟨V, hV, hyV, hsub⟩ := (isOpen_iff.mp hU).2.2 y hyU hyZ
      obtain ⟨z, hzV, hzD⟩ := dense_iff_inter_open.mp (sigCantDenseSet_dense κ) V hV ⟨y, hyV⟩
      exact ⟨⟨z⟩, hsub hzV, ⟨z, hzD, rfl⟩⟩
    · obtain ⟨V, hV, hyV, hsub⟩ := (isOpen_iff.mp hU).2.1 y hyU hyD hyZ
      obtain ⟨z, hzV, hzD⟩ := dense_iff_inter_open.mp (sigCantDenseSet_dense κ) V hV ⟨y, hyV⟩
      exact ⟨⟨z⟩, hsub ⟨hzV, hzD⟩, ⟨z, hzD, rfl⟩⟩

theorem cellularity_eq : cellularity (BernsteinSigCant hκ hGCH) = (ℵ₀ : Cardinal.{0}) := by
  rw [← cellularity_dense_subtype (dense_mk_denseSet (hκ := hκ) (hGCH := hGCH)),
    ← cellularity_homeomorph (denseHomeomorph (hκ := hκ) (hGCH := hGCH)),
    cellularity_dense_subtype (sigCantDenseSet_dense κ)]
  exact congrFun (classicSixVec_sigmaZero_prod_cantor hκ (Cardinal.cantor κ).le le_rfl) 0

theorem density_eq : density (BernsteinSigCant hκ hGCH) = κ := by
  refine le_antisymm ?_ ?_
  · have hmk : #(BernsteinSigCant.mk (hκ := hκ) (hGCH := hGCH) '' sigCantDenseSet κ) ≤ κ :=
      Cardinal.mk_image_le.trans (sigCantDenseSet_mk_le hκ)
    exact (density_le_of_dense dense_mk_denseSet).trans (max_le hκ hmk)
  · have hdBase : density (KatetovDenseSig.Base κ) = κ :=
      congrFun (classicSixVec_sigmaZero_prod_cantor hκ (Cardinal.cantor κ).le le_rfl) 1
    exact hdBase.symm.trans_le
      (density_le_of_continuous_surjective continuous_toBase fun y ↦ ⟨⟨y⟩, rfl⟩)

theorem lindelofDegree_le :
    lindelofDegree (BernsteinSigCant hκ hGCH) ≤ (2 : Cardinal.{0}) ^ κ := by
  have h2κ : (ℵ₀ : Cardinal.{0}) ≤ (2 : Cardinal.{0}) ^ κ := hκ.trans (Cardinal.cantor κ).le
  rw [lindelofDegree_le_iff h2κ]
  intro 𝒰 h𝒰open h𝒰cov
  classical
  have hwB : weight (KatetovDenseSig.Base κ) = (2 : Cardinal.{0}) ^ κ :=
    congrFun (classicSixVec_sigmaZero_prod_cantor hκ (Cardinal.cantor κ).le le_rfl) 2
  obtain ⟨ℬ, hℬbasis, hℬcard⟩ := exists_basis_mk_le_weight (KatetovDenseSig.Base κ)
  let good : Set ℬ := {b | ∃ U ∈ 𝒰, b.val ⊆ BernsteinSigCant.mk ⁻¹' U}
  choose covB hcovB𝒰 hcovBsub using fun b : good ↦ b.property
  let W : Set (KatetovDenseSig.Base κ) := ⋃ b : good, b.val.val
  have hWopen : IsOpen W := isOpen_iUnion fun b ↦ hℬbasis.isOpen b.val.property
  have hZsubW : bernSigZ hκ hGCH ⊆ W := by
    intro y hyZ
    rcases mem_sUnion.mp (h𝒰cov.symm ▸ mem_univ (⟨y⟩ : BernsteinSigCant hκ hGCH)) with ⟨U, hU𝒰, hyU⟩
    obtain ⟨V, hV, hyV, hVsub⟩ := (isOpen_iff.mp (h𝒰open U hU𝒰)).2.2 y hyU hyZ
    obtain ⟨b, hbℬ, hyb, hbV⟩ := hℬbasis.mem_nhds_iff.mp (hV.mem_nhds hyV)
    exact mem_iUnion.mpr ⟨⟨⟨b, hbℬ⟩, U, hU𝒰, hbV.trans hVsub⟩, hyb⟩
  have hWc_mk : #(Wᶜ : Set (KatetovDenseSig.Base κ)) ≤ (2 : Cardinal.{0}) ^ κ :=
    (bernSig_spec hκ hGCH).2.2.2.2 Wᶜ hWopen.isClosed_compl
      (Set.disjoint_left.mpr fun z hzWc hzZ ↦ hzWc (hZsubW hzZ))
  choose covWc hcovWc𝒰 hcovWcmem using fun y : (Wᶜ : Set (KatetovDenseSig.Base κ)) ↦
    mem_sUnion.mp (h𝒰cov.symm ▸ mem_univ (⟨y.val⟩ : BernsteinSigCant hκ hGCH))
  refine ⟨range covB ∪ range covWc, ?_, ?_, ?_⟩
  · rintro U (⟨b, rfl⟩ | ⟨y, rfl⟩)
    · exact hcovB𝒰 b
    · exact hcovWc𝒰 y
  · have h1 : #(range covB) ≤ (2 : Cardinal.{0}) ^ κ :=
      Cardinal.mk_range_le.trans ((Cardinal.mk_subtype_le _).trans (hℬcard.trans hwB.le))
    have h2 : #(range covWc) ≤ (2 : Cardinal.{0}) ^ κ := Cardinal.mk_range_le.trans hWc_mk
    calc
      #(range covB ∪ range covWc : Set _) ≤ #(range covB) + #(range covWc) :=
        Cardinal.mk_union_le _ _
      _ ≤ (2 : Cardinal.{0}) ^ κ + (2 : Cardinal.{0}) ^ κ := add_le_add h1 h2
      _ = (2 : Cardinal.{0}) ^ κ := by rw [Cardinal.add_eq_max h2κ, max_self]
  · ext ⟨y⟩; simp only [mem_sUnion, mem_univ, iff_true]
    by_cases hyW : y ∈ W
    · rcases mem_iUnion.mp hyW with ⟨b, hyb⟩
      exact ⟨covB b, Or.inl ⟨b, rfl⟩, hcovBsub b hyb⟩
    · exact ⟨covWc ⟨y, hyW⟩, Or.inr ⟨⟨y, hyW⟩, rfl⟩, hcovWcmem ⟨y, hyW⟩⟩

/-- Full-cardinality discrete witness on `BernsteinSigCant hκ hGCH` via `bernSigE`. -/
noncomputable def discreteWitness : DiscreteWitness (BernsteinSigCant hκ hGCH) where
  idx := bernSigE hκ hGCH
  mk_idx_eq := by
    rw [(bernSig_spec hκ hGCH).2.2.2.1, ← card_eq_mk (X := BernsteinSigCant hκ hGCH), card_eq]
  infinite := infinite
  pt y := ⟨y.val⟩
  openSet y := insert ⟨y.val⟩ (BernsteinSigCant.mk '' sigCantDenseSet κ)
  isOpen_openSet y := by
    rw [isOpen_iff]
    refine ⟨?_, fun z _ _ _ ↦ ⟨Set.univ, isOpen_univ, trivial, fun w hw ↦ Or.inr ⟨w, hw.2, rfl⟩⟩,
      fun z hz hzZ ↦ ?_⟩
    · have hEq : (Subtype.val : sigCantDenseSet κ → KatetovDenseSig.Base κ) ⁻¹'
          (BernsteinSigCant.mk ⁻¹'
            insert (⟨y.val⟩ : BernsteinSigCant hκ hGCH)
              (BernsteinSigCant.mk '' sigCantDenseSet κ)) =
          Set.univ := by
        ext ⟨d, hd⟩; simp only [mem_preimage, mem_insert_iff, mem_image, mem_univ, iff_true]
        exact Or.inr ⟨d, hd, rfl⟩
      rw [hEq]; exact isOpen_univ
    · exfalso
      rcases hz with hEq | ⟨d, hd, hEq⟩
      · have hzEq : z = y.val := congrArg toBase hEq
        exact Set.disjoint_left.mp (bernSig_spec hκ hGCH).2.2.1 y.property (hzEq ▸ hzZ)
      · have hdz : d = z := congrArg toBase hEq
        exact Set.disjoint_left.mp (bernSig_spec hκ hGCH).2.1 hzZ (hdz ▸ hd)
  mem_openSet_iff z y := by
    constructor
    · rintro (hEq | ⟨d, hd, hEq⟩)
      · exact Subtype.ext (congrArg toBase hEq)
      · exfalso
        have hdz : d = z.val := congrArg toBase hEq
        exact Set.disjoint_left.mp (bernSig_spec hκ hGCH).1 z.property (hdz ▸ hd)
    · rintro rfl; exact mem_insert _ _

end BernsteinSigCant

/-- GCH witness to `(0, k, k+3, k+1, k+3, k+2)`:
`IndepTailApex (BernsteinSigCant hκ hGCH) ⊕ KatetovDenseSub κ (2 ^ κ)` realizes
`(ℵ₀, κ, 2 ^ (2 ^ (2 ^ κ)), 2 ^ κ, 2 ^ (2 ^ (2 ^ κ)), 2 ^ (2 ^ κ))` under `GCH`. -/
theorem classicSixVec_bernsteinSigCant_apex_sum_katetov {κ : Cardinal.{0}}
    (hκ : (ℵ₀ : Cardinal.{0}) ≤ κ) (hGCH : GCH.{0}) :
    classicSixVec (IndepTailApex (BernsteinSigCant hκ hGCH)
        (BernsteinSigCant.discreteWitness (hκ := hκ) (hGCH := hGCH)) ⊕
        KatetovDenseSub κ ((2 : Cardinal.{0}) ^ κ)) =
      ![(ℵ₀ : Cardinal.{0}), κ,
        (2 : Cardinal.{0}) ^ ((2 : Cardinal.{0}) ^ ((2 : Cardinal.{0}) ^ κ)),
        (2 : Cardinal.{0}) ^ κ,
        (2 : Cardinal.{0}) ^ ((2 : Cardinal.{0}) ^ ((2 : Cardinal.{0}) ^ κ)),
        (2 : Cardinal.{0}) ^ ((2 : Cardinal.{0}) ^ κ)] := by
  let A := IndepTailApex (BernsteinSigCant hκ hGCH)
    (BernsteinSigCant.discreteWitness (hκ := hκ) (hGCH := hGCH))
  let K := KatetovDenseSub κ ((2 : Cardinal.{0}) ^ κ)
  have hA := classicSixVec_indepTailApex
    (BernsteinSigCant.discreteWitness (hκ := hκ) (hGCH := hGCH))
  have hK := classicSixVec_katetovDenseSub hκ (Cardinal.cantor κ).le le_rfl
  have hAc : cellularity A = ℵ₀ := by
    have h0 := congrFun hA 0
    simp only [classicSixVec, Matrix.cons_val] at h0
    exact h0.trans BernsteinSigCant.cellularity_eq
  have hAd : density A = κ := by
    have h1 := congrFun hA 1
    simp only [classicSixVec, Matrix.cons_val] at h1
    exact h1.trans BernsteinSigCant.density_eq
  have hAw : weight A = (2 : Cardinal.{0}) ^ ((2 : Cardinal.{0}) ^ ((2 : Cardinal.{0}) ^ κ)) := by
    have h2 := congrFun hA 2
    simp only [classicSixVec, Matrix.cons_val] at h2
    exact h2.trans (by rw [BernsteinSigCant.card_eq])
  have hAL : lindelofDegree A ≤ (2 : Cardinal.{0}) ^ κ := by
    have h3 := congrFun hA 3
    simp only [classicSixVec, Matrix.cons_val] at h3
    change lindelofDegree A ≤ _
    rw [h3]; exact BernsteinSigCant.lindelofDegree_le
  have hAχ : character A =
      (2 : Cardinal.{0}) ^ ((2 : Cardinal.{0}) ^ ((2 : Cardinal.{0}) ^ κ)) := by
    have h4 := congrFun hA 4
    simp only [classicSixVec, Matrix.cons_val] at h4
    exact h4.trans (by rw [BernsteinSigCant.card_eq])
  have hAX : card A = (2 : Cardinal.{0}) ^ ((2 : Cardinal.{0}) ^ κ) := by
    have h5 := congrFun hA 5
    simp only [classicSixVec, Matrix.cons_val] at h5
    exact h5.trans BernsteinSigCant.card_eq
  have hKc : cellularity K = ℵ₀ := congrFun hK 0
  have hKd : density K = κ := congrFun hK 1
  have hKw : weight K = (2 : Cardinal.{0}) ^ κ := congrFun hK 2
  have hKL : lindelofDegree K = (2 : Cardinal.{0}) ^ κ := congrFun hK 3
  have hKχ : character K = κ := congrFun hK 4
  have hKX : card K = (2 : Cardinal.{0}) ^ κ := congrFun hK 5
  ext i; fin_cases i
  · have h := classicSixVec_sum A K 0
    simp only [classicSixVec] at h ⊢
    rw [h, hAc, hKc, max_self]; rfl
  · have h := classicSixVec_sum A K 1
    simp only [classicSixVec] at h ⊢
    rw [h, hAd, hKd, max_self]; rfl
  · have h := classicSixVec_sum A K 2
    simp only [classicSixVec] at h ⊢
    rw [h, hAw, hKw, max_eq_left ((Cardinal.cantor _).le.trans (Cardinal.cantor _).le)]; rfl
  · have h := classicSixVec_sum A K 3
    simp only [classicSixVec] at h ⊢
    rw [h, hKL, max_eq_right hAL]; rfl
  · have h := classicSixVec_sum A K 4
    simp only [classicSixVec] at h ⊢
    rw [h, hAχ, hKχ, max_eq_left
      ((Cardinal.cantor κ).le.trans ((Cardinal.cantor _).le.trans (Cardinal.cantor _).le))]; rfl
  · have h := classicSixVec_sum A K 5
    simp only [classicSixVec] at h ⊢
    rw [h, hAX, hKX, max_eq_left (Cardinal.cantor _).le]; rfl

/-! ### Part 3: `FirstCountableCMaxL` (GCH witness to `(2, 2, 2, 1, 0, 2)`) -/

/-- Every proper initial segment `Set.Iio α` of `SuccOrdIdx κ` has cardinality `≤ κ`. -/
theorem mk_Iio_succOrdIdx_le {κ : Cardinal.{0}} (α : SuccOrdIdx κ) :
    #(Set.Iio α) ≤ κ := by
  have hmk : Cardinal.lift.{1} #(Set.Iio α) = Cardinal.lift.{1} (ordOf α).card := by
    have h1 : Cardinal.lift.{1} #(Set.Iio α) = #(Set.Iio (ordOf α)) := by
      rw [← Cardinal.mk_uLift]
      refine Cardinal.mk_congr
        { toFun := fun x ↦ ⟨ordOf x.down.val, ordOf_lt_iff.mpr x.down.property⟩
          invFun := fun y ↦ ULift.up ⟨ofOrd y.val (y.property.trans (ordOf_lt α)), by
            change ofOrd y.val (y.property.trans (ordOf_lt α)) < α
            rw [← ordOf_lt_iff, ordOf_ofOrd]; exact y.property⟩
          left_inv := fun x ↦ by
            apply ULift.ext; apply Subtype.ext
            exact ordOf_injective (ordOf_ofOrd _ _)
          right_inv := fun y ↦ by apply Subtype.ext; exact ordOf_ofOrd _ _ }
    rw [h1, Ordinal.cardinalMk_Iio]
  rw [Cardinal.lift_inj.mp hmk]
  exact card_ordOf_le α

/-- Every closed initial segment `Set.Iic α` of `SuccOrdIdx κ` has cardinality `≤ κ`. -/
theorem mk_Iic_succOrdIdx_le {κ : Cardinal.{0}} (hκ : (ℵ₀ : Cardinal.{0}) ≤ κ)
    (α : SuccOrdIdx κ) : #(Set.Iic α) ≤ κ := by
  have hsub : Set.Iic α ⊆ insert α (Set.Iio α) := fun x hx ↦ by
    rcases lt_or_eq_of_le (Set.mem_Iic.mp hx) with hlt | rfl
    · exact Or.inr hlt
    · exact Or.inl rfl
  calc
    #(Set.Iic α) ≤ #(insert α (Set.Iio α) : Set _) := Cardinal.mk_le_mk_of_subset hsub
    _ ≤ #(Set.Iio α) + 1 := Cardinal.mk_insert_le
    _ ≤ κ + 1 := add_le_add (mk_Iio_succOrdIdx_le α) le_rfl
    _ = κ := by rw [Cardinal.add_eq_max hκ, max_eq_left (one_le_aleph0.trans hκ)]

/-- Under `CH` (`𝔠 = Order.succ ℵ₀`), there exists a universal pairing function
`N : SuccOrdIdx ℵ₀ → SuccOrdIdx ℵ₀ → ℕ` witnessing every countable partial function
`ψ : Set.Iio γ → ℕ` at some `b ≥ γ`. -/
theorem exists_universal_pairing (hCH : (𝔠 : Cardinal.{0}) = Order.succ (ℵ₀ : Cardinal.{0})) :
    ∃ N : SuccOrdIdx (ℵ₀ : Cardinal.{0}) → SuccOrdIdx (ℵ₀ : Cardinal.{0}) → ℕ,
      ∀ (γ : SuccOrdIdx (ℵ₀ : Cardinal.{0})) (ψ : Set.Iio γ → ℕ),
        ∃ b : SuccOrdIdx (ℵ₀ : Cardinal.{0}), γ ≤ b ∧
          ∀ (α : SuccOrdIdx (ℵ₀ : Cardinal.{0})) (hα : α < γ), N α b = ψ ⟨α, hα⟩ := by
  classical
  let Ω₁ := SuccOrdIdx (ℵ₀ : Cardinal.{0})
  let T := Σ γ : Ω₁, (Set.Iio γ → ℕ)
  have hΩ₁ : #Ω₁ = Order.succ (ℵ₀ : Cardinal.{0}) := mk_succOrdIdx ℵ₀
  have hΩ₁inf : (ℵ₀ : Cardinal.{0}) ≤ #Ω₁ := hΩ₁ ▸ Order.le_succ ℵ₀
  have hTle : #T ≤ #Ω₁ := by
    have hfib : ∀ γ : Ω₁, #(Set.Iio γ → ℕ) ≤ Order.succ (ℵ₀ : Cardinal.{0}) := fun γ ↦ by
      rw [Cardinal.mk_arrow, Cardinal.mk_nat, Cardinal.lift_id, Cardinal.lift_id]
      calc
        (ℵ₀ : Cardinal.{0}) ^ #(Set.Iio γ) ≤ (ℵ₀ : Cardinal.{0}) ^ (ℵ₀ : Cardinal.{0}) :=
          Cardinal.power_le_power_left Cardinal.aleph0_ne_zero (mk_Iio_succOrdIdx_le γ)
        _ ≤ ((2 : Cardinal.{0}) ^ (ℵ₀ : Cardinal.{0})) ^ (ℵ₀ : Cardinal.{0}) :=
          Cardinal.power_le_power_right (Cardinal.cantor ℵ₀).le
        _ = (2 : Cardinal.{0}) ^ ((ℵ₀ : Cardinal.{0}) * (ℵ₀ : Cardinal.{0})) := by
          rw [← Cardinal.power_mul]
        _ = 𝔠 := by rw [Cardinal.mul_eq_self le_rfl, Cardinal.two_power_aleph0]
        _ = Order.succ (ℵ₀ : Cardinal.{0}) := hCH
    calc
      #T = Cardinal.sum (fun γ : Ω₁ ↦ #(Set.Iio γ → ℕ)) := Cardinal.mk_sigma _
      _ ≤ Cardinal.sum (fun _ : Ω₁ ↦ Order.succ (ℵ₀ : Cardinal.{0})) :=
        Cardinal.sum_le_sum _ _ hfib
      _ = #Ω₁ * Order.succ (ℵ₀ : Cardinal.{0}) := by
        rw [Cardinal.sum_const, Cardinal.lift_id, Cardinal.lift_id]
      _ = #Ω₁ * #Ω₁ := by rw [hΩ₁]
      _ = #Ω₁ := Cardinal.mul_eq_self hΩ₁inf
  have hΩ₁ne : Nonempty Ω₁ := by
    rw [← Cardinal.mk_ne_zero_iff, hΩ₁]
    exact (lt_of_lt_of_le Cardinal.aleph0_pos (Order.le_succ ℵ₀)).ne'
  have : Nonempty T := ⟨⟨hΩ₁ne.some, fun _ ↦ 0⟩⟩
  obtain ⟨enum, henum⟩ := exists_surj_of_le_mk hTle
  have hstep : ∀ (δ : Ω₁) (rec : ∀ ζ : Ω₁, ζ < δ → Ω₁),
      ∃ b : Ω₁, (enum δ).1 < b ∧ ∀ (ζ : Ω₁) (hζ : ζ < δ), rec ζ hζ < b := by
    intro δ rec
    let S : Set Ω₁ := insert (enum δ).1 (range fun ζ : Set.Iio δ ↦ rec ζ.val ζ.property)
    have hSle : #S ≤ (ℵ₀ : Cardinal.{0}) := by
      calc
        #S ≤ #(range fun ζ : Set.Iio δ ↦ rec ζ.val ζ.property) + 1 := Cardinal.mk_insert_le
        _ ≤ #(Set.Iio δ) + 1 := add_le_add Cardinal.mk_range_le le_rfl
        _ ≤ ℵ₀ + 1 := add_le_add (mk_Iio_succOrdIdx_le δ) le_rfl
        _ = ℵ₀ := by rw [Cardinal.add_eq_max le_rfl, max_eq_left one_le_aleph0]
    obtain ⟨b, hb⟩ := exists_strict_upper_bound_succOrdIdx le_rfl hSle
    exact ⟨b, hb _ (mem_insert _ _), fun ζ hζ ↦ hb _ (Or.inr ⟨⟨ζ, hζ⟩, rfl⟩)⟩
  let β : Ω₁ → Ω₁ := WellFounded.fix (wellFounded_lt (α := Ω₁)) fun δ rec ↦ (hstep δ rec).choose
  have hβ_spec : ∀ δ : Ω₁, (enum δ).1 < β δ ∧ ∀ ζ : Ω₁, ζ < δ → β ζ < β δ := fun δ ↦ by
    have hEq : β δ = (hstep δ fun ζ _ ↦ β ζ).choose := by
      dsimp only [β]; rw [WellFounded.fix_eq]
    rw [hEq]
    exact (hstep δ fun ζ _ ↦ β ζ).choose_spec
  have hβ_strictMono : StrictMono β := fun ζ δ hlt ↦ (hβ_spec δ).2 ζ hlt
  let evalP : T → Ω₁ → ℕ := fun p α ↦ if h : α < p.1 then p.2 ⟨α, h⟩ else 0
  let N : Ω₁ → Ω₁ → ℕ := fun α b ↦ if h : ∃ δ : Ω₁, β δ = b then evalP (enum h.choose) α else 0
  refine ⟨N, fun γ ψ ↦ ?_⟩
  obtain ⟨δ, hδ⟩ := henum ⟨γ, ψ⟩
  refine ⟨β δ, ?_, fun α hα ↦ ?_⟩
  · have hlt := (hβ_spec δ).1
    rw [hδ] at hlt
    exact hlt.le
  · have hex : ∃ δ' : Ω₁, β δ' = β δ := ⟨δ, rfl⟩
    have hch : hex.choose = δ := hβ_strictMono.injective hex.choose_spec
    change (if h : ∃ δ' : Ω₁, β δ' = β δ then evalP (enum h.choose) α else 0) = ψ ⟨α, hα⟩
    rw [dite_eq_left hex, hch, hδ]
    simp only [evalP, dite_eq_left hα]

/-- Under `GCH`, there exist a pairing `N : SuccOrdIdx ℵ₀ → SuccOrdIdx ℵ₀ → ℕ` and a family
`g : SuccOrdIdx 𝔠 → SuccOrdIdx ℵ₀ → ℕ` satisfying the Hausdorff bound
`min (g ξ a) (g ξ b) ≤ N a b` for `a < b` and the domination bound
`#{ξ | ∀ a, g ξ a ≤ h a} ≤ 𝔠` for every `h : SuccOrdIdx ℵ₀ → ℕ`. -/
theorem exists_dominating_family (hGCH : GCH.{0}) :
    ∃ (N : SuccOrdIdx (ℵ₀ : Cardinal.{0}) → SuccOrdIdx (ℵ₀ : Cardinal.{0}) → ℕ)
      (g : SuccOrdIdx (𝔠 : Cardinal.{0}) → SuccOrdIdx (ℵ₀ : Cardinal.{0}) → ℕ),
      (∀ ξ a b, a < b → min (g ξ a) (g ξ b) ≤ N a b) ∧
      (∀ h : SuccOrdIdx (ℵ₀ : Cardinal.{0}) → ℕ,
        #{ξ : SuccOrdIdx (𝔠 : Cardinal.{0}) | ∀ a, g ξ a ≤ h a} ≤ (𝔠 : Cardinal.{0})) := by
  classical
  let Ω₁ := SuccOrdIdx (ℵ₀ : Cardinal.{0})
  let Ω₂ := SuccOrdIdx (𝔠 : Cardinal.{0})
  have hc_inf : (ℵ₀ : Cardinal.{0}) ≤ (𝔠 : Cardinal.{0}) := Cardinal.aleph0_lt_continuum.le
  have hCH : (𝔠 : Cardinal.{0}) = Order.succ (ℵ₀ : Cardinal.{0}) :=
    Cardinal.two_power_aleph0.symm.trans (hGCH ℵ₀ le_rfl)
  have h2c : (2 : Cardinal.{0}) ^ (𝔠 : Cardinal.{0}) = Order.succ (𝔠 : Cardinal.{0}) :=
    hGCH 𝔠 hc_inf
  have hΩ₁ : #Ω₁ = (𝔠 : Cardinal.{0}) := (mk_succOrdIdx ℵ₀).trans hCH.symm
  have hΩ₂ : #Ω₂ = (2 : Cardinal.{0}) ^ (𝔠 : Cardinal.{0}) := (mk_succOrdIdx 𝔠).trans h2c.symm
  obtain ⟨N, hN⟩ := exists_universal_pairing hCH
  -- Enumerate all functions `Ω₁ → ℕ` by `Ω₂`.
  have hFnLe : #(Ω₁ → ℕ) ≤ #Ω₂ := by
    rw [Cardinal.mk_arrow, Cardinal.mk_nat, Cardinal.lift_id, Cardinal.lift_id, hΩ₁, hΩ₂]
    calc
      (ℵ₀ : Cardinal.{0}) ^ (𝔠 : Cardinal.{0})
          ≤ ((2 : Cardinal.{0}) ^ (ℵ₀ : Cardinal.{0})) ^ (𝔠 : Cardinal.{0}) :=
        Cardinal.power_le_power_right (Cardinal.cantor ℵ₀).le
      _ = (2 : Cardinal.{0}) ^ ((ℵ₀ : Cardinal.{0}) * (𝔠 : Cardinal.{0})) := by
        rw [← Cardinal.power_mul]
      _ = (2 : Cardinal.{0}) ^ (𝔠 : Cardinal.{0}) := by
        rw [Cardinal.mul_eq_right hc_inf hc_inf Cardinal.aleph0_ne_zero]
  obtain ⟨allFns, hallFns⟩ := exists_surj_of_le_mk hFnLe
  -- Construct `g ξ` independently for each `ξ : Ω₂`.
  have hrow : ∀ ξ : Ω₂, ∃ gξ : Ω₁ → ℕ,
      (∀ a b, a < b → min (gξ a) (gξ b) ≤ N a b) ∧
      (∀ η : Ω₂, η < ξ → ∃ a : Ω₁, allFns η a < gξ a) := by
    intro ξ
    by_cases hne : (Set.Iio ξ).Nonempty
    · have : Nonempty (Set.Iio ξ) := hne.to_subtype
      have hIioLe : #(Set.Iio ξ) ≤ #Ω₁ := (mk_Iio_succOrdIdx_le ξ).trans hΩ₁.symm.le
      obtain ⟨f, hf⟩ := exists_surj_of_le_mk hIioLe
      have hrecStep : ∀ (δ : Ω₁) (rec : ∀ ζ : Ω₁, ζ < δ → Ω₁ × ℕ),
          ∃ p : Ω₁ × ℕ,
            (∀ (ζ : Ω₁) (hζ : ζ < δ), (rec ζ hζ).1 < p.1) ∧
            (∀ (ζ : Ω₁) (hζ : ζ < δ),
              (∀ (ζ₁ ζ₂ : Ω₁) (h₁ : ζ₁ < δ) (h₂ : ζ₂ < δ),
                (rec ζ₁ h₁).1 = (rec ζ₂ h₂).1 → ζ₁ = ζ₂) →
              N (rec ζ hζ).1 p.1 = (rec ζ hζ).2) ∧
            p.2 = allFns (f δ).val p.1 + 1 := by
        intro δ rec
        let prev : Set Ω₁ := range fun ζ : Set.Iio δ ↦ (rec ζ.val ζ.property).1
        have hprevLe : #prev ≤ (ℵ₀ : Cardinal.{0}) :=
          Cardinal.mk_range_le.trans (mk_Iio_succOrdIdx_le δ)
        obtain ⟨γ, hγ⟩ := exists_strict_upper_bound_succOrdIdx le_rfl hprevLe
        let ψ : Set.Iio γ → ℕ := fun x ↦
          if h : ∃ ζ : Set.Iio δ, (rec ζ.val ζ.property).1 = x.val
          then (rec h.choose.val h.choose.property).2 else 0
        obtain ⟨b, hγb, hbN⟩ := hN γ ψ
        refine ⟨(b, allFns (f δ).val b + 1), fun ζ hζ ↦ (hγ _ ⟨⟨ζ, hζ⟩, rfl⟩).trans_le hγb,
          fun ζ hζ hinj ↦ ?_, rfl⟩
        have hlt : (rec ζ hζ).1 < γ := hγ _ ⟨⟨ζ, hζ⟩, rfl⟩
        rw [hbN _ hlt]
        have hex : ∃ ζ' : Set.Iio δ, (rec ζ'.val ζ'.property).1 = (rec ζ hζ).1 :=
          ⟨⟨ζ, hζ⟩, rfl⟩
        change (if h : ∃ ζ' : Set.Iio δ, (rec ζ'.val ζ'.property).1 = (rec ζ hζ).1
          then (rec h.choose.val h.choose.property).2 else 0) = (rec ζ hζ).2
        rw [dite_eq_left hex]
        have hEq : hex.choose = ⟨ζ, hζ⟩ :=
          Subtype.ext (hinj _ _ hex.choose.property hζ hex.choose_spec)
        simp only [hEq]
      let seq : Ω₁ → Ω₁ × ℕ :=
        WellFounded.fix (wellFounded_lt (α := Ω₁)) fun δ rec ↦ (hrecStep δ rec).choose
      have hseq_spec : ∀ δ : Ω₁,
          (∀ ζ, ζ < δ → (seq ζ).1 < (seq δ).1) ∧
          (∀ ζ, ζ < δ →
            (∀ ζ₁ ζ₂, ζ₁ < δ → ζ₂ < δ → (seq ζ₁).1 = (seq ζ₂).1 → ζ₁ = ζ₂) →
            N (seq ζ).1 (seq δ).1 = (seq ζ).2) ∧
          (seq δ).2 = allFns (f δ).val (seq δ).1 + 1 := fun δ ↦ by
        have hEq : seq δ = (hrecStep δ fun ζ _ ↦ seq ζ).choose := by
          dsimp only [seq]; rw [WellFounded.fix_eq]
        rw [hEq]
        exact (hrecStep δ fun ζ _ ↦ seq ζ).choose_spec
      have hα_strictMono : StrictMono (fun δ ↦ (seq δ).1) := fun ζ δ hlt ↦ (hseq_spec δ).1 ζ hlt
      let gξ : Ω₁ → ℕ := fun a ↦
        if h : ∃ δ : Ω₁, (seq δ).1 = a then (seq h.choose).2 else 0
      have hgξ_val : ∀ δ : Ω₁, gξ (seq δ).1 = (seq δ).2 := fun δ ↦ by
        have hex : ∃ δ' : Ω₁, (seq δ').1 = (seq δ).1 := ⟨δ, rfl⟩
        have hch : hex.choose = δ := hα_strictMono.injective hex.choose_spec
        change (if h : ∃ δ' : Ω₁, (seq δ').1 = (seq δ).1 then (seq h.choose).2 else 0) = (seq δ).2
        rw [dite_eq_left hex, hch]
      refine ⟨gξ, fun a b hab ↦ ?_, fun η hη ↦ ?_⟩
      · by_cases ha : ∃ ζ : Ω₁, (seq ζ).1 = a
        · by_cases hb : ∃ δ : Ω₁, (seq δ).1 = b
          · rcases ha with ⟨ζ, rfl⟩
            rcases hb with ⟨δ, rfl⟩
            have hζδ : ζ < δ := hα_strictMono.lt_iff_lt.mp hab
            rw [hgξ_val ζ]
            have hNval : N (seq ζ).1 (seq δ).1 = (seq ζ).2 :=
              (hseq_spec δ).2.1 ζ hζδ fun _ _ _ _ h ↦ hα_strictMono.injective h
            rw [hNval]
            exact min_le_left _ _
          · have hgb : gξ b = 0 := dite_eq_right_iff.mpr fun h ↦ (hb h).elim
            rw [hgb, Nat.min_zero]
            exact Nat.zero_le _
        · have hga : gξ a = 0 := dite_eq_right_iff.mpr fun h ↦ (ha h).elim
          rw [hga, Nat.zero_min]
          exact Nat.zero_le _
      · obtain ⟨δ, hδ⟩ := hf ⟨η, hη⟩
        refine ⟨(seq δ).1, ?_⟩
        rw [hgξ_val δ, (hseq_spec δ).2.2, hδ]
        exact Nat.lt_succ_self _
    · refine ⟨fun _ ↦ 0, fun _ _ _ ↦ by simp, fun η hη ↦ (hne ⟨η, hη⟩).elim⟩
  choose g hgH hgD using hrow
  refine ⟨N, g, hgH, fun h ↦ ?_⟩
  obtain ⟨η, hη⟩ := hallFns h
  have hsub : {ξ : Ω₂ | ∀ a : Ω₁, g ξ a ≤ h a} ⊆ Set.Iic η := by
    intro ξ hξ
    by_contra hnot
    have hlt : η < ξ := lt_of_not_ge hnot
    obtain ⟨a, ha⟩ := hgD ξ η hlt
    rw [hη] at ha
    exact not_lt_of_ge (hξ a) ha
  exact (Cardinal.mk_le_mk_of_subset hsub).trans (mk_Iic_succOrdIdx_le hc_inf η)

/-- Chosen universal pairing `N` under `GCH`. -/
noncomputable def fcPairing (hGCH : GCH.{0}) :
    SuccOrdIdx (ℵ₀ : Cardinal.{0}) → SuccOrdIdx (ℵ₀ : Cardinal.{0}) → ℕ :=
  (exists_dominating_family hGCH).choose

/-- Chosen dominating family `g` under `GCH`. -/
noncomputable def fcDomFam (hGCH : GCH.{0}) :
    SuccOrdIdx (𝔠 : Cardinal.{0}) → SuccOrdIdx (ℵ₀ : Cardinal.{0}) → ℕ :=
  (exists_dominating_family hGCH).choose_spec.choose

theorem fcDomFam_spec (hGCH : GCH.{0}) :
    (∀ ξ a b, a < b → min (fcDomFam hGCH ξ a) (fcDomFam hGCH ξ b) ≤ fcPairing hGCH a b) ∧
    (∀ h : SuccOrdIdx (ℵ₀ : Cardinal.{0}) → ℕ,
      #{ξ : SuccOrdIdx (𝔠 : Cardinal.{0}) | ∀ a, fcDomFam hGCH ξ a ≤ h a} ≤
        (𝔠 : Cardinal.{0})) :=
  (exists_dominating_family hGCH).choose_spec.choose_spec

/-- A first-countable Hausdorff space of cardinality `2 ^ 𝔠` with `c = d = w = 2 ^ 𝔠` and
`L = 𝔠` under `GCH`, witnessing the unique residual Q-IV profile `(2, 2, 2, 1, 0, 2)`. -/
structure FirstCountableCMaxL (hGCH : GCH.{0}) : Type where
  /-- Point in `Ω₁ ⊕ Ω₂`. -/
  val : SuccOrdIdx (ℵ₀ : Cardinal.{0}) ⊕ SuccOrdIdx (𝔠 : Cardinal.{0})

namespace FirstCountableCMaxL

variable {hGCH : GCH.{0}}

/-- Basic open neighborhood of `⟨Sum.inl a⟩` at level `n : ℕ`. -/
def basicNbhd (hGCH : GCH.{0}) (a : SuccOrdIdx (ℵ₀ : Cardinal.{0})) (n : ℕ) :
    Set (FirstCountableCMaxL hGCH) :=
  {x | x.val = Sum.inl a ∨ ∃ ξ : SuccOrdIdx (𝔠 : Cardinal.{0}),
    x.val = Sum.inr ξ ∧ n < fcDomFam hGCH ξ a}

theorem basicNbhd_mono {a : SuccOrdIdx (ℵ₀ : Cardinal.{0})} {m n : ℕ} (hmn : m ≤ n) :
    basicNbhd hGCH a n ⊆ basicNbhd hGCH a m := by
  rintro x (hx | ⟨ξ, hx, hlt⟩)
  · exact Or.inl hx
  · exact Or.inr ⟨ξ, hx, lt_of_le_of_lt hmn hlt⟩

instance : TopologicalSpace (FirstCountableCMaxL hGCH) where
  IsOpen U := ∀ a : SuccOrdIdx (ℵ₀ : Cardinal.{0}), ⟨Sum.inl a⟩ ∈ U →
    ∃ n : ℕ, basicNbhd hGCH a n ⊆ U
  isOpen_univ _ _ := ⟨0, subset_univ _⟩
  isOpen_inter U₁ U₂ h₁ h₂ a ha := by
    obtain ⟨n₁, hn₁⟩ := h₁ a ha.1
    obtain ⟨n₂, hn₂⟩ := h₂ a ha.2
    exact ⟨max n₁ n₂, fun x hx ↦
      ⟨hn₁ (basicNbhd_mono (le_max_left n₁ n₂) hx),
       hn₂ (basicNbhd_mono (le_max_right n₁ n₂) hx)⟩⟩
  isOpen_sUnion S hS a ha := by
    rcases mem_sUnion.mp ha with ⟨U, hUS, haU⟩
    obtain ⟨n, hn⟩ := hS U hUS a haU
    exact ⟨n, hn.trans (subset_sUnion_of_mem hUS)⟩

theorem isOpen_iff {U : Set (FirstCountableCMaxL hGCH)} :
    IsOpen U ↔ ∀ a : SuccOrdIdx (ℵ₀ : Cardinal.{0}), ⟨Sum.inl a⟩ ∈ U →
      ∃ n : ℕ, basicNbhd hGCH a n ⊆ U := Iff.rfl

theorem isOpen_singleton_inr (ξ : SuccOrdIdx (𝔠 : Cardinal.{0})) :
    IsOpen ({⟨Sum.inr ξ⟩} : Set (FirstCountableCMaxL hGCH)) := by
  rw [isOpen_iff]
  intro a ha
  cases congrArg val ha

theorem isOpen_basicNbhd (a : SuccOrdIdx (ℵ₀ : Cardinal.{0})) (n : ℕ) :
    IsOpen (basicNbhd hGCH a n) := by
  rw [isOpen_iff]
  intro b hb
  rcases hb with hEq | ⟨_, hEq, _⟩
  · have hba : b = a := Sum.inl.inj hEq
    subst hba
    exact ⟨n, Subset.rfl⟩
  · cases hEq

instance : T2Space (FirstCountableCMaxL hGCH) where
  t2 x y hne := by
    rcases x with ⟨a | ξ⟩ <;> rcases y with ⟨b | η⟩
    · have hab : a ≠ b := fun h ↦ hne (by rw [h])
      rcases lt_or_gt_of_ne hab with hlt | hgt
      · refine ⟨basicNbhd hGCH a (fcPairing hGCH a b), basicNbhd hGCH b (fcPairing hGCH a b),
          isOpen_basicNbhd a _, isOpen_basicNbhd b _, Or.inl rfl, Or.inl rfl, ?_⟩
        rw [Set.disjoint_left]
        rintro z (hza | ⟨ζ, hzζ, hlt1⟩) (hzb | ⟨ζ', hzζ', hlt2⟩)
        · exact hab (Sum.inl.inj (hza.symm.trans hzb))
        · exact absurd (hza.symm.trans hzζ') (by simp)
        · exact absurd (hzb.symm.trans hzζ) (by simp)
        · have hζ : ζ = ζ' := Sum.inr.inj (hzζ.symm.trans hzζ')
          subst hζ
          have hle := (fcDomFam_spec hGCH).1 ζ a b hlt
          exact not_lt_of_ge hle (lt_min hlt1 hlt2)
      · refine ⟨basicNbhd hGCH a (fcPairing hGCH b a), basicNbhd hGCH b (fcPairing hGCH b a),
          isOpen_basicNbhd a _, isOpen_basicNbhd b _, Or.inl rfl, Or.inl rfl, ?_⟩
        rw [Set.disjoint_left]
        rintro z (hza | ⟨ζ, hzζ, hlt1⟩) (hzb | ⟨ζ', hzζ', hlt2⟩)
        · exact hab (Sum.inl.inj (hza.symm.trans hzb))
        · exact absurd (hza.symm.trans hzζ') (by simp)
        · exact absurd (hzb.symm.trans hzζ) (by simp)
        · have hζ : ζ = ζ' := Sum.inr.inj (hzζ.symm.trans hzζ')
          subst hζ
          have hle := (fcDomFam_spec hGCH).1 ζ b a hgt
          exact not_lt_of_ge hle (lt_min hlt2 hlt1)
    · refine ⟨basicNbhd hGCH a (fcDomFam hGCH η a), {⟨Sum.inr η⟩},
        isOpen_basicNbhd a _, isOpen_singleton_inr η, Or.inl rfl, rfl, ?_⟩
      rw [Set.disjoint_left]
      rintro z (hza | ⟨ζ, hzζ, hlt⟩) hzη
      · rw [mem_singleton_iff.mp hzη] at hza; cases hza
      · rw [mem_singleton_iff.mp hzη] at hzζ
        have hζη : ζ = η := (Sum.inr.inj hzζ).symm
        subst hζη
        exact lt_irrefl _ hlt
    · refine ⟨{⟨Sum.inr ξ⟩}, basicNbhd hGCH b (fcDomFam hGCH ξ b),
        isOpen_singleton_inr ξ, isOpen_basicNbhd b _, rfl, Or.inl rfl, ?_⟩
      rw [Set.disjoint_left]
      rintro z hzξ (hzb | ⟨ζ, hzζ, hlt⟩)
      · rw [mem_singleton_iff.mp hzξ] at hzb; cases hzb
      · rw [mem_singleton_iff.mp hzξ] at hzζ
        have hζξ : ζ = ξ := (Sum.inr.inj hzζ).symm
        subst hζξ
        exact lt_irrefl _ hlt
    · refine ⟨{⟨Sum.inr ξ⟩}, {⟨Sum.inr η⟩},
        isOpen_singleton_inr ξ, isOpen_singleton_inr η, rfl, rfl, ?_⟩
      rw [Set.disjoint_singleton]
      exact hne

theorem mk_inr_eq (hGCH : GCH.{0}) :
    #(SuccOrdIdx (𝔠 : Cardinal.{0})) = (2 : Cardinal.{0}) ^ (𝔠 : Cardinal.{0}) :=
  (mk_succOrdIdx 𝔠).trans (hGCH 𝔠 Cardinal.aleph0_lt_continuum.le).symm

theorem mk_inl_eq (hGCH : GCH.{0}) :
    #(SuccOrdIdx (ℵ₀ : Cardinal.{0})) = (𝔠 : Cardinal.{0}) :=
  (mk_succOrdIdx ℵ₀).trans ((hGCH ℵ₀ le_rfl).symm.trans Cardinal.two_power_aleph0)

instance infinite : Infinite (FirstCountableCMaxL hGCH) := by
  have : Infinite (SuccOrdIdx (𝔠 : Cardinal.{0})) := by
    rw [← Cardinal.aleph0_le_mk_iff, mk_inr_eq hGCH]
    exact Cardinal.aleph0_lt_continuum.le.trans (Cardinal.cantor _).le
  exact Infinite.of_injective (fun ξ ↦ (⟨Sum.inr ξ⟩ : FirstCountableCMaxL hGCH))
    fun _ _ h ↦ Sum.inr.inj (congrArg val h)

theorem card_eq : card (FirstCountableCMaxL hGCH) = (2 : Cardinal.{0}) ^ (𝔠 : Cardinal.{0}) := by
  rw [card_eq_mk]
  have e : FirstCountableCMaxL hGCH ≃
      (SuccOrdIdx (ℵ₀ : Cardinal.{0}) ⊕ SuccOrdIdx (𝔠 : Cardinal.{0})) :=
    ⟨val, FirstCountableCMaxL.mk, fun _ ↦ rfl, fun _ ↦ rfl⟩
  rw [Cardinal.mk_congr e, Cardinal.mk_sum, Cardinal.lift_id, Cardinal.lift_id,
    mk_inl_eq hGCH, mk_inr_eq hGCH,
    Cardinal.add_eq_max Cardinal.aleph0_lt_continuum.le, max_eq_right (Cardinal.cantor _).le]

theorem character_eq : character (FirstCountableCMaxL hGCH) = (ℵ₀ : Cardinal.{0}) := by
  refine le_antisymm ?_ (aleph0_le_character _)
  rw [character_le_iff le_rfl]
  rintro ⟨a | ξ⟩
  · refine ⟨range (basicNbhd hGCH a), ?_, ?_,
      Cardinal.mk_range_le.trans (by rw [Cardinal.mk_nat])⟩
    · rintro _ ⟨n, rfl⟩
      exact ⟨isOpen_basicNbhd a n, Or.inl rfl⟩
    · intro U hUopen haU
      obtain ⟨n, hn⟩ := (isOpen_iff.mp hUopen) a haU
      exact ⟨basicNbhd hGCH a n, ⟨n, rfl⟩, hn⟩
  · refine ⟨{{⟨Sum.inr ξ⟩}}, ?_, ?_, by rw [Cardinal.mk_singleton]; exact one_le_aleph0⟩
    · intro U hU
      rw [mem_singleton_iff.mp hU]
      exact ⟨isOpen_singleton_inr ξ, rfl⟩
    · intro U _ hξU
      exact ⟨{⟨Sum.inr ξ⟩}, rfl, singleton_subset_iff.mpr hξU⟩

theorem two_pow_continuum_le_cellularity :
    (2 : Cardinal.{0}) ^ (𝔠 : Cardinal.{0}) ≤ cellularity (FirstCountableCMaxL hGCH) := by
  let f : SuccOrdIdx (𝔠 : Cardinal.{0}) → Set (FirstCountableCMaxL hGCH) :=
    fun ξ ↦ {⟨Sum.inr ξ⟩}
  have hinj : Injective f := fun ξ η h ↦ by
    have hmem : (⟨Sum.inr ξ⟩ : FirstCountableCMaxL hGCH) ∈ f η := h ▸ rfl
    exact Sum.inr.inj (congrArg val (mem_singleton_iff.mp hmem))
  calc
    (2 : Cardinal.{0}) ^ (𝔠 : Cardinal.{0}) = #(SuccOrdIdx (𝔠 : Cardinal.{0})) :=
      (mk_inr_eq hGCH).symm
    _ = #(range f) := (Cardinal.mk_range_eq f hinj).symm
    _ ≤ cellularity (FirstCountableCMaxL hGCH) := by
      refine mk_le_cellularity (U := range f) ?_ ?_
      · rintro _ ⟨ξ, rfl⟩; exact ⟨isOpen_singleton_inr ξ, singleton_nonempty _⟩
      · rintro _ ⟨ξ, rfl⟩ _ ⟨η, rfl⟩ hne
        change Disjoint ({FirstCountableCMaxL.mk (Sum.inr ξ)} : Set (FirstCountableCMaxL hGCH))
          ({FirstCountableCMaxL.mk (Sum.inr η)} : Set (FirstCountableCMaxL hGCH))
        rw [Set.disjoint_singleton]
        intro hEq; exact hne (congrArg f (Sum.inr.inj (congrArg val hEq)))

theorem cellularity_eq :
    cellularity (FirstCountableCMaxL hGCH) = (2 : Cardinal.{0}) ^ (𝔠 : Cardinal.{0}) :=
  le_antisymm ((cellularity_le_card _).trans card_eq.le) two_pow_continuum_le_cellularity

theorem density_eq :
    density (FirstCountableCMaxL hGCH) = (2 : Cardinal.{0}) ^ (𝔠 : Cardinal.{0}) :=
  le_antisymm ((density_le_card _).trans card_eq.le)
    (two_pow_continuum_le_cellularity.trans (cellularity_le_density _))

theorem weight_eq :
    weight (FirstCountableCMaxL hGCH) = (2 : Cardinal.{0}) ^ (𝔠 : Cardinal.{0}) := by
  refine le_antisymm ?_
    (two_pow_continuum_le_cellularity.trans
      ((cellularity_le_density _).trans (density_le_weight _)))
  calc
    weight (FirstCountableCMaxL hGCH)
        ≤ max (card (FirstCountableCMaxL hGCH)) (character (FirstCountableCMaxL hGCH)) :=
      weight_le_max_card_character _
    _ = max ((2 : Cardinal.{0}) ^ (𝔠 : Cardinal.{0})) ℵ₀ := by rw [card_eq, character_eq]
    _ = (2 : Cardinal.{0}) ^ (𝔠 : Cardinal.{0}) :=
      max_eq_left (Cardinal.aleph0_lt_continuum.le.trans (Cardinal.cantor _).le)

theorem lindelofDegree_eq : lindelofDegree (FirstCountableCMaxL hGCH) = (𝔠 : Cardinal.{0}) := by
  have hc_inf : (ℵ₀ : Cardinal.{0}) ≤ (𝔠 : Cardinal.{0}) := Cardinal.aleph0_lt_continuum.le
  refine le_antisymm ?_ ?_
  · rw [lindelofDegree_le_iff hc_inf]
    intro 𝒰 h𝒰open h𝒰cov
    classical
    choose covA hcovA𝒰 hcovAmem using fun a : SuccOrdIdx (ℵ₀ : Cardinal.{0}) ↦
      mem_sUnion.mp (h𝒰cov.symm ▸ mem_univ (⟨Sum.inl a⟩ : FirstCountableCMaxL hGCH))
    choose h hh using fun a : SuccOrdIdx (ℵ₀ : Cardinal.{0}) ↦
      (isOpen_iff.mp (h𝒰open (covA a) (hcovA𝒰 a))) a (hcovAmem a)
    let R : Set (SuccOrdIdx (𝔠 : Cardinal.{0})) := {ξ | ∀ a, fcDomFam hGCH ξ a ≤ h a}
    have hRle : #R ≤ (𝔠 : Cardinal.{0}) := (fcDomFam_spec hGCH).2 h
    choose covR hcovR𝒰 hcovRmem using fun ξ : R ↦
      mem_sUnion.mp (h𝒰cov.symm ▸ mem_univ (⟨Sum.inr ξ.val⟩ : FirstCountableCMaxL hGCH))
    refine ⟨range covA ∪ range covR, ?_, ?_, ?_⟩
    · rintro U (⟨a, rfl⟩ | ⟨ξ, rfl⟩)
      · exact hcovA𝒰 a
      · exact hcovR𝒰 ξ
    · have h1 : #(range covA) ≤ (𝔠 : Cardinal.{0}) :=
        Cardinal.mk_range_le.trans (mk_inl_eq hGCH).le
      have h2 : #(range covR) ≤ (𝔠 : Cardinal.{0}) := Cardinal.mk_range_le.trans hRle
      calc
        #(range covA ∪ range covR : Set _) ≤ #(range covA) + #(range covR) :=
          Cardinal.mk_union_le _ _
        _ ≤ 𝔠 + 𝔠 := add_le_add h1 h2
        _ = 𝔠 := by rw [Cardinal.add_eq_max hc_inf, max_self]
    · ext ⟨a | ξ⟩
      · simp only [mem_sUnion, mem_univ, iff_true]
        exact ⟨covA a, Or.inl ⟨a, rfl⟩, hcovAmem a⟩
      · simp only [mem_sUnion, mem_univ, iff_true]
        by_cases hξR : ξ ∈ R
        · exact ⟨covR ⟨ξ, hξR⟩, Or.inr ⟨⟨ξ, hξR⟩, rfl⟩, hcovRmem ⟨ξ, hξR⟩⟩
        · have hex : ∃ a, h a < fcDomFam hGCH ξ a := by
            by_contra hall; push Not at hall; exact hξR hall
          obtain ⟨a, ha⟩ := hex
          exact ⟨covA a, Or.inl ⟨a, rfl⟩, hh a (Or.inr ⟨ξ, rfl, ha⟩)⟩
  · by_contra hlt
    push Not at hlt
    have hCH : (𝔠 : Cardinal.{0}) = Order.succ (ℵ₀ : Cardinal.{0}) :=
      Cardinal.two_power_aleph0.symm.trans (hGCH ℵ₀ le_rfl)
    have hL0 : lindelofDegree (FirstCountableCMaxL hGCH) ≤ (ℵ₀ : Cardinal.{0}) :=
      Order.lt_succ_iff.mp (hCH ▸ hlt)
    have hcard_le : card (FirstCountableCMaxL hGCH) ≤ (𝔠 : Cardinal.{0}) :=
      card_le_continuum_of_character_le_aleph0_of_lindelofDegree_le_aleph0
        (character_eq (hGCH := hGCH)).le hL0
    rw [card_eq] at hcard_le
    exact not_lt_of_ge hcard_le (Cardinal.cantor 𝔠)

end FirstCountableCMaxL

/-- GCH witness to `(2, 2, 2, 1, 0, 2)`:
`FirstCountableCMaxL hGCH` realizes `(2 ^ 𝔠, 2 ^ 𝔠, 2 ^ 𝔠, 𝔠, ℵ₀, 2 ^ 𝔠)` under `GCH`. -/
theorem classicSixVec_firstCountableCMaxL (hGCH : GCH.{0}) :
    classicSixVec (FirstCountableCMaxL hGCH) =
      ![(2 : Cardinal.{0}) ^ (𝔠 : Cardinal.{0}), (2 : Cardinal.{0}) ^ (𝔠 : Cardinal.{0}),
        (2 : Cardinal.{0}) ^ (𝔠 : Cardinal.{0}), (𝔠 : Cardinal.{0}), (ℵ₀ : Cardinal.{0}),
        (2 : Cardinal.{0}) ^ (𝔠 : Cardinal.{0})] := by
  ext i; fin_cases i <;>
    simp [classicSixVec, FirstCountableCMaxL.cellularity_eq, FirstCountableCMaxL.density_eq,
      FirstCountableCMaxL.weight_eq, FirstCountableCMaxL.lindelofDegree_eq,
      FirstCountableCMaxL.character_eq, FirstCountableCMaxL.card_eq]

end TopologyByExample.Cardinals
