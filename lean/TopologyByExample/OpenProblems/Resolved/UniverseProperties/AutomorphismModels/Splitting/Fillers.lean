/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.OpenProblems.Resolved.UniverseProperties.AutomorphismModels.Splitting.Split
public import TopologyByExample.Forcing.IndependentSplitting.Extension
import TopologyByExample.Forcing.TreeIteration.SouslinDistributive
import TopologyByExample.Forcing.IndependentSplitting.Stationary
import TopologyByExample.Forcing.MixedIteration.Basic

/-!
# Towers of functions without fillers in generic extensions

A filler of a tower of one-to-one partial functions of length `ω₁` is a one-to-one partial function
which contains each term modulo a finite set.

* `FunTower.exists_single`: if each term is contained modulo a finite set in one of countably many
  sets, then one of these sets contains all terms modulo finite sets.
* `NoFill N P R`: a combinatorial property of a preorder `R` of `P` in the model `N`, which says
  that no name is a name for a filler of a tower without fillers.
* `IsGenExt.unfilled`: generic extensions by such preorders keep towers without fillers.
* `LinkedRel.noFill`: unions of countably many linked sets have the property.

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver.
-/

public section

universe u

open Set Filter

namespace TopologyByExample.TrivialAutomorphisms

open Forcing Forcing.TransitiveModel Forcing.OCAZFC Forcing.PartitionForcing Forcing.FilterMiller
  IndependentSplitting

/-- The tower has no filler in the model `V`. The length of the tower is the `ω₁` of `N`. -/
@[expose] def Unfilled (N V : Set ZFSet.{u}) [TransitiveModel N] (S : ZFSet.{u}) : Prop :=
  ∀ r, FilterMiller.Real V r → PartialInj r → ∃ ξ ∈ aleph1In N, ¬ (term S ξ \ r).Finite

theorem PartialInj.mono {r r' : Set (ℕ × ℕ)} (h : PartialInj r) (hr : r' ⊆ r) : PartialInj r' :=
  fun p hp q hq ↦ h p (hr hp) q (hr hq)

/-- The term with index `ξ` in terms of a bounded formula. -/
@[expose] def tm (N : Set ZFSet.{u}) [TransitiveModel N] (S ξ : ZFSet.{u}) : Set (ℕ × ℕ) :=
  {p | ∃ v ∈ powersetIn N ZFSet.omega, ZFSet.pair ξ v ∈ S ∧ p ∈ rd (ℕ × ℕ) v}

theorem finite_diff_trans {α : Type*} {a b c : Set α} (h : (a \ b).Finite) (h' : (b \ c).Finite) :
    (a \ c).Finite :=
  (h.union h').subset fun i ⟨h1, h2⟩ ↦ by
    by_cases h3 : i ∈ b
    exacts [.inr ⟨h3, h2⟩, .inl ⟨h1, h3⟩]

namespace FunTower

variable {N V : Set ZFSet.{u}} [TransitiveModel N] [TransitiveModel V] {S ξ : ZFSet.{u}}

theorem tm_eq (h : FunTower N S) (hξ : ξ ∈ aleph1In N) : tm N S ξ = term S ξ := by
  ext p
  constructor
  · rintro ⟨v, -, h1, h2⟩
    obtain rfl := (pair_mem_iff_apply h.func hξ).mp h1
    exact h2
  · exact fun hp ↦ ⟨_, apply_mem_codomain h.func hξ, (pair_mem_iff_apply h.func hξ).mpr rfl, hp⟩

/-- Towers of a model are towers of each larger model with the same `ω₁`. -/
theorem up (h : FunTower N S) (hN : N ⊆ V) (h1 : aleph1In V = aleph1In N) : FunTower V S where
  mem := hN h.mem
  func := by
    rw [h1]
    refine ⟨fun z hz ↦ ?_, h.func.2⟩
    obtain ⟨ξ, hξ, v, hv, rfl⟩ := ZFSet.mem_prod.mp (h.func.1 hz)
    obtain ⟨h2, h3⟩ := (mem_powersetIn omega_mem).mp hv
    exact ZFSet.pair_mem_prod.mpr ⟨hξ, (mem_powersetIn omega_mem).mpr ⟨hN h2, h3⟩⟩
  inj ξ hξ := h.inj ξ (h1 ▸ hξ)
  mono ξ hξ := h.mono ξ (h1 ▸ hξ)

end FunTower

section Model

variable {N : Set ZFSet.{u}} [TransitiveModel N] {S ξ : ZFSet.{u}}

theorem tm_sterm (hS : S ∈ N) (i : ℕ) : STerm N (fun ρ ↦ tm N S (ρ i)) := by
  have hp := powersetIn_mem (omega_mem (M := N))
  have h : DefinablePred N (fun ρ : ℕ → ZFSet.{u} ↦ de (ℕ × ℕ) (ρ 1) ∈ rd (ℕ × ℕ) (ρ 0)) :=
    Term.mem (.ofDef (.var 1)) (.ofDef (.var 0))
  have h' : DefinablePred N (fun ρ : ℕ → ZFSet.{u} ↦ ∃ v ∈ powersetIn N ZFSet.omega,
      ZFSet.pair (ρ (i + 1)) v ∈ S ∧ de (ℕ × ℕ) (ρ 0) ∈ rd (ℕ × ℕ) v) := by zfdef [h]
  exact h'

/-- **Countably many candidates.** -/
theorem FunTower.exists_single (hS : FunTower N S) {I : ZFSet.{u}} (hI : I ∈ N)
    (hc : IsCountableIn N I) {U : ZFSet.{u} → Set (ℕ × ℕ)}
    (hU : STerm N (fun ρ ↦ U (ρ 0)))
    (h : ∀ ξ ∈ aleph1In N, ∃ i ∈ I, (term S ξ \ U i).Finite) :
    ∃ i ∈ I, ∀ ξ ∈ aleph1In N, (term S ξ \ U i).Finite := by
  by_contra! hno
  have hU' : STerm N (fun ρ ↦ U (ρ 1)) :=
    (hU.reindex (fun | 0 => 0 | _ + 1 => 2)).of_iff fun _ _ ↦ Iff.rfl
  have hR : Definable2 N (fun i ξ ↦ (tm N S ξ \ U i).Finite) :=
    (finite_diff_def (tm_sterm hS.mem 0) hU').reindex (fun | 0 => 1 | 1 => 0 | n + 2 => n + 2)
      |>.of_iff fun _ _ ↦ Iff.rfl
  have ho := isOrdinal_aleph1In (M := N)
  obtain ⟨α, hα, hb⟩ := exists_countable_bound hI hc
    (R := fun i ξ ↦ ¬ (tm N S ξ \ U i).Finite) hR.not fun i hi ↦ by
    obtain ⟨ξ, hξ, h1⟩ := hno i hi
    exact ⟨ξ, hξ, by rw [hS.tm_eq hξ]; exact h1⟩
  obtain ⟨i, hi, h1⟩ := h α hα
  obtain ⟨ξ, hξ, h2⟩ := hb i hi
  rw [hS.tm_eq (ho.isTransitive _ hα hξ)] at h2
  exact h2 (finite_diff_trans (hS.mono α hα ξ hξ) h1)

/-- The restrictions of the terms of a tower to a set form a tower. -/
theorem FunTower.exists_restrict (hS : FunTower N S) {c : Set ℕ} (hc : FilterMiller.Real N c) :
    ∃ S', FunTower N S' ∧ ∀ ξ ∈ aleph1In N, term S' ξ = {p | p ∈ term S ξ ∧ p.1 ∈ c} := by
  have hω := omega_mem (M := N)
  have hp := powersetIn_mem hω
  have hO := aleph1In_mem (M := N)
  have w (i : ℕ) : Term N (fun ρ : ℕ → ZFSet.{u} ↦ de (ℕ × ℕ) (ρ i)) := .ofDef (.var i)
  have hT (i : ℕ) : STerm N (fun ρ ↦ {p | p ∈ tm N S (ρ i) ∧ p.1 ∈ c}) :=
    .setOf (.and (Term.mem (w 0) (tm_sterm hS.mem (i + 1))) (Term.mem (w 0).fst (.const hc)))
  let Q (ξ v : ZFSet.{u}) : Prop := ∀ p, p ∈ rd (ℕ × ℕ) v ↔ p ∈ {p | p ∈ tm N S ξ ∧ p.1 ∈ c}
  have hQ : Definable2 N Q := all_coded (.iff (Term.mem (w 0) (.ofDef (.var 2)))
    (Term.mem (w 0) (hT 1)))
  let S' := ZFSet.pairSep Q (aleph1In N) (powersetIn N ZFSet.omega)
  have hm {ξ v : ZFSet.{u}} : ZFSet.pair ξ v ∈ S' ↔ ξ ∈ aleph1In N ∧
      v ∈ powersetIn N ZFSet.omega ∧ Q ξ v := Filling.pair_mem_pairSep
  have hv {ξ v : ZFSet.{u}} (hv : v ∈ powersetIn N ZFSet.omega) (h : Q ξ v) :
      v = st {p | p ∈ tm N S ξ ∧ p.1 ∈ c} := by
    ext x
    rw [mem_st]
    constructor
    · intro hx
      have hxω := ((mem_powersetIn hω).mp hv).2 hx
      exact ⟨de _ x, (h _).mp (by rwa [rd, mem_ofPred_eq, en_de hxω]), (en_de hxω).symm⟩
    · rintro ⟨p, hp, rfl⟩
      exact (h p).mpr hp
  have hst {ξ : ZFSet.{u}} (hξ : ξ ∈ aleph1In N) :
      ZFSet.pair ξ (st {p | p ∈ tm N S ξ ∧ p.1 ∈ c}) ∈ S' :=
    hm.mpr ⟨hξ, (mem_powersetIn hω).mpr ⟨(hT 0).real_of (ρ := fun _ ↦ ξ)
      fun _ ↦ trans hO hξ, st_subset _⟩, fun p ↦ by rw [rd_st]⟩
  have hSf : ZFSet.IsFunc (aleph1In N) (powersetIn N ZFSet.omega) S' :=
    ⟨Filling.pairSep_subset, fun ξ hξ ↦ ⟨_, hst hξ, fun v h ↦ hv (hm.mp h).2.1 (hm.mp h).2.2⟩⟩
  have hterm (ξ) (hξ : ξ ∈ aleph1In N) : term S' ξ = {p | p ∈ term S ξ ∧ p.1 ∈ c} := by
    rw [term, ← (pair_mem_iff_apply hSf hξ).mp (hst hξ), rd_st, hS.tm_eq hξ]
  refine ⟨S', ⟨pairSep_mem hQ hO hp, hSf, fun ξ hξ ↦ ?_, fun ξ hξ η hη ↦ ?_⟩, hterm⟩
  · rw [hterm ξ hξ]
    exact (hS.inj ξ hξ).mono fun _ h ↦ h.1
  · rw [hterm ξ hξ, hterm η (isOrdinal_aleph1In.isTransitive _ hξ hη)]
    exact (hS.mono ξ hξ η hη).subset fun p ⟨h1, h2⟩ ↦ ⟨h1.1, fun h ↦ h2 ⟨h, h1.2⟩⟩

end Model

/-- The pairs which the condition `q` puts into the set with table `Y`. -/
@[expose] def tab (Y q : ZFSet.{u}) : Set (ℕ × ℕ) := {p | ZFSet.pair q (en p) ∈ Y}

/-- The pairs which are forced by the condition `q` to be in the set with table `Y`. -/
@[expose] def forced (P R Y q : ZFSet.{u}) : Set (ℕ × ℕ) :=
  {p | ∀ q' ∈ P, ZFSet.pair q' q ∈ R → ∃ s ∈ P, ZFSet.pair s q' ∈ R ∧ p ∈ tab Y s}

/-- The table is preserved by passing to stronger conditions. -/
@[expose] def MonoTable (P R Y : ZFSet.{u}) : Prop :=
  ∀ p ∈ P, ∀ q ∈ P, ZFSet.pair q p ∈ R → tab Y p ⊆ tab Y q

/-- Conditions below `q` put no two incompatible pairs into the set with table `Y`. -/
@[expose] def Consistent (P R Y q : ZFSet.{u}) : Prop :=
  ∀ q' ∈ P, ZFSet.pair q' q ∈ R → PartialInj (tab Y q')

/-- No table is a table for a filler of a tower without fillers. -/
@[expose] def NoFill (N : Set ZFSet.{u}) [TransitiveModel N] (P R : ZFSet.{u}) : Prop :=
  ∀ Y ∈ N, MonoTable P R Y →
    ∀ S, FunTower N S → Unfilled N N S → ∀ q₀ ∈ P, Consistent P R Y q₀ →
      ∃ ξ ∈ aleph1In N, ∃ q ∈ P, ZFSet.pair q q₀ ∈ R ∧ ∀ q' ∈ P, ZFSet.pair q' q ∈ R →
        ∀ n : ℕ, ∃ p ∈ term S ξ, n ≤ Coded.enc p ∧ p ∉ forced P R Y q'

/-- The preorder is a union of countably many linked sets. -/
@[expose] def LinkedRel (N : Set ZFSet.{u}) (P R : ZFSet.{u}) : Prop :=
  ∃ L ∈ N, (∀ p ∈ P, ∃ n ∈ (ZFSet.omega : ZFSet.{u}), ZFSet.pair p n ∈ L) ∧
    ∀ n ∈ (ZFSet.omega : ZFSet.{u}), ∀ p ∈ P, ∀ q ∈ P, ZFSet.pair p n ∈ L → ZFSet.pair q n ∈ L →
      ∃ r ∈ P, ZFSet.pair r p ∈ R ∧ ZFSet.pair r q ∈ R

theorem enc_injective {α : Type} [Coded α] : Function.Injective (Coded.enc (α := α)) :=
  fun a b h ↦ by rw [← Coded.dec_enc a, h, Coded.dec_enc]

/-- A set whose elements have bounded codes is finite. -/
theorem finite_of_enc_lt {α : Type} [Coded α] {A : Set α} {n : ℕ} (h : ∀ a ∈ A, Coded.enc a < n) :
    A.Finite :=
  Set.Finite.of_finite_image ((Set.finite_Iio n).subset (by rintro _ ⟨a, ha, rfl⟩; exact h a ha))
    enc_injective.injOn

section Extension

variable {N N' : Set ZFSet.{u}} [TransitiveModel N] [TransitiveModel N'] {P R Y S q : ZFSet.{u}}
  {H : Set ZFSet.{u}}

omit [TransitiveModel N] in
theorem mem_tab {p : ℕ × ℕ} : p ∈ tab Y q ↔ ZFSet.pair q (en p) ∈ Y := Iff.rfl

theorem mem_tab_def (hY : Y ∈ N) (i j : ℕ) :
    DefinablePred N (fun ρ : ℕ → ZFSet.{u} ↦ de (ℕ × ℕ) (ρ i) ∈ tab Y (ρ j)) := by
  have h : DefinablePred N (fun ρ : ℕ → ZFSet.{u} ↦ de (ℕ × ℕ) (ρ (i + 1)) = de (ℕ × ℕ) (ρ 0)) :=
    Term.eq (.ofDef (.var _)) (.ofDef (.var 0))
  have h' : DefinablePred N (fun ρ : ℕ → ZFSet.{u} ↦ ∃ k ∈ (ZFSet.omega : ZFSet.{u}),
      de (ℕ × ℕ) (ρ i) = de (ℕ × ℕ) k ∧ ZFSet.pair (ρ j) k ∈ Y) := by zfdef [h]
  refine h'.of_iff fun ρ _ ↦ ⟨fun ⟨k, hk, h1, h2⟩ ↦ ?_, fun h ↦ ⟨_, en_mem_omega _, by simp, h⟩⟩
  rwa [mem_tab, h1, en_de hk]

theorem mem_forced_def (hP : P ∈ N) (hR : R ∈ N) (hY : Y ∈ N) (i j : ℕ) :
    DefinablePred N (fun ρ : ℕ → ZFSet.{u} ↦ de (ℕ × ℕ) (ρ i) ∈ forced P R Y (ρ j)) := by
  have h := mem_tab_def hY (i + 2) 0
  unfold forced
  simp only [mem_ofPred_eq]
  zfdef [h]

theorem consistent_def (hP : P ∈ N) (hR : R ∈ N) (hY : Y ∈ N) :
    DefinablePred N (fun ρ ↦ Consistent P R Y (ρ 0)) := by
  have h1 : DefinablePred N (fun ρ : ℕ → ZFSet.{u} ↦ PartialInj (tab Y (ρ 0))) :=
    partialInj_def (mem_tab_def hY 0 1)
  unfold Consistent
  zfdef [h1]

/-- The set `H` meets the dense sets of the preorder which belong to `N`, and its elements are
pairwise compatible. -/
structure FilterOver (N : Set ZFSet.{u}) (P R : ZFSet.{u}) (H : Set ZFSet.{u}) : Prop where
  P_mem : P ∈ N
  R_mem : R ∈ N
  le_refl : ∀ p ∈ P, ZFSet.pair p p ∈ R
  le_trans : ∀ p ∈ P, ∀ q ∈ P, ∀ r ∈ P, ZFSet.pair p q ∈ R → ZFSet.pair q r ∈ R →
    ZFSet.pair p r ∈ R
  subset : ∀ p ∈ H, p ∈ P
  compat : ∀ p ∈ H, ∀ q ∈ H, ∃ r ∈ P, ZFSet.pair r p ∈ R ∧ ZFSet.pair r q ∈ R
  meets : ∀ D ∈ N, (∀ p ∈ P, ∃ q ∈ D, q ∈ P ∧ ZFSet.pair q p ∈ R) → ∃ p ∈ H, p ∈ D

theorem _root_.TopologyByExample.IndependentSplitting.IsGenExt.filterOver
    (hX : IsGenExt N N' P R H) : FilterOver N P R H where
  P_mem := hX.P_mem
  R_mem := hX.R_mem
  le_refl := hX.le_refl
  le_trans := hX.le_trans
  subset := hX.subset
  compat p hp q hq := let ⟨r, hr, h⟩ := hX.directed p hp q hq; ⟨r, hX.subset r hr, h⟩
  meets := hX.meets

namespace FilterOver

theorem meets_dense (hX : FilterOver N P R H) {Φ : ZFSet.{u} → Prop} (hΦ : Definable1 N Φ)
    (hd : ∀ q ∈ P, ∃ r ∈ P, ZFSet.pair r q ∈ R ∧ Φ r) : ∃ q ∈ H, Φ q := by
  obtain ⟨q, hq, h⟩ := hX.meets (ZFSet.sep Φ P) (sep_mem_of_definable hΦ hX.P_mem) fun q hq ↦ by
    obtain ⟨r, hr, h1, h2⟩ := hd q hq
    exact ⟨r, ZFSet.mem_sep.mpr ⟨hr, h2⟩, hr, h1⟩
  exact ⟨q, hq, (ZFSet.mem_sep.mp h).2⟩

theorem meets_below (hX : FilterOver N P R H) {Φ : ZFSet.{u} → Prop} (hΦ : Definable1 N Φ)
    {p : ZFSet.{u}} (hp : p ∈ H)
    (hd : ∀ q ∈ P, ZFSet.pair q p ∈ R → ∃ r ∈ P, ZFSet.pair r q ∈ R ∧ Φ r) :
    ∃ q ∈ H, ZFSet.pair q p ∈ R ∧ Φ q := by
  have hP := hX.P_mem
  have hR := hX.R_mem
  have hpP := hX.subset p hp
  have hpN := trans hP hpP
  obtain ⟨q, hq, h | h⟩ := hX.meets_dense (Φ := fun q ↦ (ZFSet.pair q p ∈ R ∧ Φ q) ∨
    ∀ r ∈ P, ZFSet.pair r q ∈ R → ZFSet.pair r p ∉ R) (by zfdef [hΦ]) fun q hq ↦ by
      by_cases h : ∃ r ∈ P, ZFSet.pair r q ∈ R ∧ ZFSet.pair r p ∈ R
      · obtain ⟨r, hr, h1, h2⟩ := h
        obtain ⟨s, hs, h3, h4⟩ := hd r hr h2
        exact ⟨s, hs, hX.le_trans s hs r hr q hq h3 h1,
          .inl ⟨hX.le_trans s hs r hr p hpP h3 h2, h4⟩⟩
      · push Not at h
        exact ⟨q, hq, hX.le_refl q hq, .inr h⟩
  · exact ⟨q, hq, h⟩
  · obtain ⟨r, hr, h1, h2⟩ := hX.compat p hp q hq
    exact (h r hr h2 h1).elim

theorem exists_consistent (hX : FilterOver N P R H) (hY : Y ∈ N) {r : Set (ℕ × ℕ)}
    (hT : ∀ p, p ∈ r ↔ ∃ q ∈ H, p ∈ tab Y q) (hri : PartialInj r) :
    ∃ q ∈ H, Consistent P R Y q := by
  have hd := consistent_def hX.P_mem hX.R_mem hY
  have h1 : DefinablePred N (fun ρ : ℕ → ZFSet.{u} ↦ PartialInj (tab Y (ρ 0))) :=
    partialInj_def (mem_tab_def hY 0 1)
  obtain ⟨q, hq, h | h⟩ := hX.meets_dense (Φ := fun q ↦ Consistent P R Y q ∨
    ¬ PartialInj (tab Y q)) (hd.or h1.not) fun q hq ↦ by
      by_cases h : Consistent P R Y q
      · exact ⟨q, hq, hX.le_refl q hq, .inl h⟩
      · unfold Consistent at h
        push Not at h
        obtain ⟨q', hq', h2, h3⟩ := h
        exact ⟨q', hq', h2, .inr h3⟩
  · exact ⟨q, hq, h⟩
  · exact (h (hri.mono fun p hp ↦ (hT p).mpr ⟨q, hq, hp⟩)).elim

end FilterOver

/-- One-to-one partial functions of the extension have tables which are consistent below some
condition of the filter. -/
theorem _root_.TopologyByExample.IndependentSplitting.IsGenExt.exists_consistent
    (hX : IsGenExt N N' P R H) {r : Set (ℕ × ℕ)}
    (hr : FilterMiller.Real N' r) (hri : PartialInj r) : ∃ Y ∈ N, MonoTable P R Y ∧
      (∀ p, p ∈ r ↔ ∃ q ∈ H, p ∈ tab Y q) ∧ ∃ q ∈ H, Consistent P R Y q := by
  obtain ⟨Y, hY, hm, hT⟩ := hX.table _ hr
  have hT' (p : ℕ × ℕ) : p ∈ r ↔ ∃ q ∈ H, p ∈ tab Y q := by
    have := hT _ (omega_subset_aleph1In (en_mem_omega p))
    rwa [en_mem_st] at this
  exact ⟨Y, hY, fun p hp q hq h i hi ↦ hm p hp q hq _ h hi, hT',
    hX.filterOver.exists_consistent hY hT' hri⟩

omit [TransitiveModel N] in
theorem exists_not_tab {p : ℕ × ℕ} (h : p ∉ forced P R Y q) : ∃ s ∈ P, ZFSet.pair s q ∈ R ∧
    ∀ s' ∈ P, ZFSet.pair s' s ∈ R → p ∉ tab Y s' := by
  simp only [forced, mem_ofPred_eq] at h
  push Not at h
  exact h

/-- Forced pairs belong to the set. -/
theorem _root_.TopologyByExample.IndependentSplitting.IsGenExt.forced_subset
    (hX : IsGenExt N N' P R H) (hY : Y ∈ N) {r : Set (ℕ × ℕ)}
    (hT : ∀ p, p ∈ r ↔ ∃ q ∈ H, p ∈ tab Y q) (hq : q ∈ H) : forced P R Y q ⊆ r := by
  intro p hp
  have hpN : en p ∈ N := trans omega_mem (en_mem_omega p)
  obtain ⟨s, hs, -, h⟩ := hX.meets_below (Φ := fun s ↦ ZFSet.pair s (en p) ∈ Y) (by zfdef) hq hp
  exact (hT p).mpr ⟨s, hs, h⟩

/-- If a set of the smaller model is contained in the set `r` modulo a finite set, then some
condition of the filter forces this. -/
theorem _root_.TopologyByExample.IndependentSplitting.IsGenExt.exists_forced
    (hX : IsGenExt N N' P R H) (hY : Y ∈ N) (hm : MonoTable P R Y) {r T : Set (ℕ × ℕ)}
    (hT : ∀ p, p ∈ r ↔ ∃ q ∈ H, p ∈ tab Y q) (hTN : FilterMiller.Real N T) (hf : (T \ r).Finite) :
    ∃ q ∈ H, (T \ forced P R Y q).Finite := by
  have hP := hX.P_mem
  have hR := hX.R_mem
  have w (i : ℕ) : Term N (fun ρ : ℕ → ZFSet.{u} ↦ de (ℕ × ℕ) (ρ i)) := .ofDef (.var i)
  have hF (i : ℕ) : DefinablePred N (fun ρ : ℕ → ZFSet.{u} ↦ (T \ forced P R Y (ρ i)).Finite) :=
    finite_diff_def (.const hTN) (mem_forced_def hP hR hY 0 (i + 1))
  obtain ⟨q, hq, h⟩ := hX.meets_dense (Φ := fun q ↦ (T \ forced P R Y q).Finite ∨
    ∀ q' ∈ P, ZFSet.pair q' q ∈ R → ¬ (T \ forced P R Y q').Finite) (by
      have h := hF 0
      zfdef [h]) fun q hq ↦ by
    by_cases h : ∃ q' ∈ P, ZFSet.pair q' q ∈ R ∧ (T \ forced P R Y q').Finite
    · obtain ⟨q', hq', h1, h2⟩ := h
      exact ⟨q', hq', h1, .inl h2⟩
    · push Not at h
      exact ⟨q, hq, hX.le_refl q hq, .inr h⟩
  refine h.elim (fun h ↦ ⟨q, hq, h⟩) fun h ↦ ?_
  obtain ⟨n, hn⟩ := (hf.image Coded.enc).bddAbove
  obtain ⟨s, hs, -, p, hp, hpn, hps⟩ := hX.meets_below (Φ := fun s ↦ ∃ p : ℕ × ℕ, p ∈ T ∧
      n + 1 ≤ Coded.enc p ∧ ∀ s' ∈ P, ZFSet.pair s' s ∈ R → p ∉ tab Y s') (by
    have h := mem_tab_def hY 1 0
    refine ex_coded (P := fun p ρ ↦ p ∈ T ∧ n + 1 ≤ Coded.enc p ∧ ∀ s' ∈ P,
      ZFSet.pair s' (ρ 0) ∈ R → p ∉ tab Y s') (.and (Term.mem (w 0) (.const hTN))
        (.and (Term.le (.const _) (Term.enc (w 0))) ?_))
    zfdef [h]) hq fun q' hq' hqq ↦ by
    obtain ⟨p, hp, hpn⟩ : ∃ p ∈ T \ forced P R Y q', n + 1 ≤ Coded.enc p := by
      by_contra! h1
      exact h q' hq' hqq (finite_of_enc_lt h1)
    obtain ⟨s, hs, h2, h3⟩ := exists_not_tab hp.2
    exact ⟨s, hs, h2, p, hp.1, hpn, h3⟩
  have hpr : p ∈ r := by
    by_contra h1
    have := hn (mem_image_of_mem _ ⟨hp, h1⟩)
    omega
  obtain ⟨q₁, hq₁, h1⟩ := (hT p).mp hpr
  obtain ⟨s', hs', h2, h3⟩ := hX.directed s hs q₁ hq₁
  exact (hps s' (hX.subset s' hs') h2
    (hm q₁ (hX.subset q₁ hq₁) s' (hX.subset s' hs') h3 h1)).elim

/-- **No fillers with tables.** A set which has a table in the model is not a filler. -/
theorem NoFill.exists_infinite (hF : NoFill N P R) (hX : FilterOver N P R H) (hS : FunTower N S)
    (hu : Unfilled N N S) (hY : Y ∈ N) (hm : MonoTable P R Y) {r : Set (ℕ × ℕ)}
    (hT : ∀ p, p ∈ r ↔ ∃ q ∈ H, p ∈ tab Y q) (hri : PartialInj r) :
    ∃ ξ ∈ aleph1In N, ¬ (term S ξ \ r).Finite := by
  by_contra! hno
  obtain ⟨q₀, hq₀, hc⟩ := hX.exists_consistent hY hT hri
  have hP := hX.P_mem
  have hR := hX.R_mem
  have hq₀P := hX.subset q₀ hq₀
  have hO := aleph1In_mem (M := N)
  have hΦ : DefinablePred N (fun ρ : ℕ → ZFSet.{u} ↦ ∃ ξ ∈ aleph1In N, ∀ q' ∈ P,
      ZFSet.pair q' (ρ 0) ∈ R → ∀ n : ℕ, ∃ p : ℕ × ℕ, p ∈ tm N S ξ ∧ n ≤ Coded.enc p ∧
        p ∉ forced P R Y q') := by
    have h : DefinablePred N (fun ρ : ℕ → ZFSet.{u} ↦ ∀ n : ℕ, ∃ p : ℕ × ℕ, p ∈ tm N S (ρ 1) ∧
        n ≤ Coded.enc p ∧ p ∉ forced P R Y (ρ 0)) :=
      all_coded (ex_coded (.and (Term.mem (.ofDef (.var 0)) (tm_sterm hS.mem 3))
        (.and (Term.le (.ofDef (.var 1)) (Term.enc (.ofDef (.var 0))))
          (.not (mem_forced_def hP hR hY 0 2)))))
    zfdef [h]
  obtain ⟨q, hq, -, ξ, hξ, h⟩ := hX.meets_below (Φ := fun q ↦ ∃ ξ ∈ aleph1In N, ∀ q' ∈ P,
      ZFSet.pair q' q ∈ R → ∀ n : ℕ, ∃ p : ℕ × ℕ, p ∈ tm N S ξ ∧ n ≤ Coded.enc p ∧
        p ∉ forced P R Y q') hΦ hq₀ fun q hq hqq ↦ by
    obtain ⟨ξ, hξ, q', hq', h1, h2⟩ := hF Y hY hm S hS hu q hq fun s hs h ↦
      hc s hs (hX.le_trans s hs q hq q₀ hq₀P h hqq)
    exact ⟨q', hq', h1, ξ, hξ, fun s hs h n ↦ by rw [hS.tm_eq hξ]; exact h2 s hs h n⟩
  obtain ⟨n, hn⟩ := ((hno ξ hξ).image Coded.enc).bddAbove
  have hξN := trans hO hξ
  obtain ⟨s, hs, -, p, hp, hpn, hps⟩ := hX.meets_below (Φ := fun s ↦ ∃ p : ℕ × ℕ, p ∈ term S ξ ∧
      n + 1 ≤ Coded.enc p ∧ ∀ s' ∈ P, ZFSet.pair s' s ∈ R → p ∉ tab Y s') (by
    have h := mem_tab_def hY 1 0
    refine ex_coded (P := fun p ρ ↦ p ∈ term S ξ ∧ n + 1 ≤ Coded.enc p ∧ ∀ s' ∈ P,
      ZFSet.pair s' (ρ 0) ∈ R → p ∉ tab Y s') (.and (Term.mem (.ofDef (.var 0))
        (.const (hS.real hξ))) (.and (Term.le (.const _) (Term.enc (.ofDef (.var 0)))) ?_))
    zfdef [h]) hq fun q' hq' hqq ↦ by
    obtain ⟨p, hp, hpn, h1⟩ := h q' hq' hqq (n + 1)
    obtain ⟨s, hs, h2, h3⟩ := exists_not_tab h1
    exact ⟨s, hs, h2, p, hS.tm_eq hξ ▸ hp, hpn, h3⟩
  have hpr : p ∈ r := by
    by_contra h1
    have := hn (mem_image_of_mem _ ⟨hp, h1⟩)
    omega
  obtain ⟨q₁, hq₁, h1⟩ := (hT p).mp hpr
  obtain ⟨s', hs', h2, h3⟩ := hX.compat s hs q₁ hq₁
  exact hps s' hs' h2 (hm q₁ (hX.subset q₁ hq₁) s' hs' h3 h1)

/-- **Generic extensions without new fillers.** -/
theorem NoFill.unfilled (hF : NoFill N P R) (hX : IsGenExt N N' P R H) (hS : FunTower N S)
    (hu : Unfilled N N S) : Unfilled N N' S := by
  intro r hr hri
  obtain ⟨Y, hY, hm, hT, -⟩ := hX.exists_consistent hr hri
  exact hF.exists_infinite hX.filterOver hS hu hY hm hT hri

/-- Unions of countably many linked sets add no fillers. -/
theorem LinkedRel.noFill (h : LinkedRel N P R) (hP : P ∈ N) (hR : R ∈ N)
    (hr : ∀ p ∈ P, ZFSet.pair p p ∈ R) (ht : ∀ p ∈ P, ∀ q ∈ P, ∀ r ∈ P, ZFSet.pair p q ∈ R →
      ZFSet.pair q r ∈ R → ZFSet.pair p r ∈ R) : NoFill N P R := by
  obtain ⟨L, hL, hL1, hL2⟩ := h
  intro Y hY hm S hS hu q₀ hq₀ hc
  by_contra! hno
  let U (k : ZFSet.{u}) : Set (ℕ × ℕ) :=
    {p | ∃ q ∈ P, (ZFSet.pair q q₀ ∈ R ∧ ZFSet.pair q k ∈ L) ∧ p ∈ forced P R Y q}
  have hq₀N := trans hP hq₀
  have hU : STerm N (fun ρ ↦ U (ρ 0)) := by
    have h := mem_forced_def hP hR hY 1 0
    have h' : DefinablePred N (fun ρ : ℕ → ZFSet.{u} ↦ ∃ q ∈ P, (ZFSet.pair q q₀ ∈ R ∧
        ZFSet.pair q (ρ 1) ∈ L) ∧ de (ℕ × ℕ) (ρ 0) ∈ forced P R Y q) := by zfdef [h]
    exact h'
  obtain ⟨k, hk, h⟩ := hS.exists_single omega_mem isCountableIn_omega hU fun ξ hξ ↦ by
    obtain ⟨q, hq, hqq, n, hn⟩ := hno ξ hξ q₀ hq₀ (hr q₀ hq₀)
    obtain ⟨k, hk, hqk⟩ := hL1 q hq
    refine ⟨k, hk, finite_of_enc_lt (n := n) fun p ⟨hp, hpU⟩ ↦ ?_⟩
    by_contra h
    exact hpU ⟨q, hq, ⟨hqq, hqk⟩, hn p hp (not_lt.mp h)⟩
  have hUr : FilterMiller.Real N (U k) :=
    hU.real_of (ρ := fun _ ↦ k) fun _ ↦ trans (omega_mem (M := N)) hk
  obtain ⟨ξ, hξ, h1⟩ := hu _ hUr fun p ⟨q, hq, ⟨hqq, hqk⟩, hp⟩ p' ⟨q', hq', ⟨_, hqk'⟩, hp'⟩ ↦ by
    obtain ⟨s, hs, h2, h3⟩ := hL2 k hk q hq q' hq' hqk hqk'
    obtain ⟨s₁, hs₁, h4, h5⟩ := hp s hs h2
    obtain ⟨s₂, hs₂, h6, h7⟩ := hp' s₁ hs₁ (ht s₁ hs₁ s hs q' hq' h4 h3)
    refine hc s₂ hs₂ (ht s₂ hs₂ q hq q₀ hq₀ (ht s₂ hs₂ s hs q hq (ht s₂ hs₂ s₁ hs₁ s hs h6 h4) h2)
      hqq) p (hm s₁ hs₁ s₂ hs₂ h6 h5) p' h7
  exact h1 (h ξ hξ)

end Extension

end TopologyByExample.TrivialAutomorphisms
