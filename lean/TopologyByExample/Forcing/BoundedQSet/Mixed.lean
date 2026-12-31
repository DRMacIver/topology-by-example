/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.BoundedQSet.Slalom
public import TopologyByExample.Forcing.BoundedQSet.Souslin
public import TopologyByExample.Forcing.PartitionForcing.OneStepSlalom
public import TopologyByExample.Forcing.PartitionForcing.Test
import Mathlib.Order.Filter.Finite
import TopologyByExample.Forcing.CanjarIteration.Definable
import TopologyByExample.Forcing.Definability.Choice
import TopologyByExample.Forcing.PartitionForcing.Definability

/-!
# Forcings with two kinds of tasks

A set of the ground model describes either a set of indices to be coded or a family of closed sets
to be destroyed as a partition; the empty set belongs to it in the first case. The order of the
corresponding forcing is given by one formula in all models.

This file was written by Claude (Anthropic's AI model) and Codex (OpenAI's AI model) working under
the direction of David R. MacIver.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing.BoundedQSet

open TransitiveModel PartitionForcing

/-- The subset of `I` coded by `c`, decoded with the filter `g`. -/
def target (I c g : ZFSet.{u}) : ZFSet.{u} :=
  ZFSet.sep (fun i ↦ ∃ p ∈ g, ZFSet.pair p (ZFSet.pair i ∅) ∈ c) I

/-- The decoded set belongs to every model containing the code and the filter. -/
theorem target_mem {W : Set ZFSet.{u}} [TransitiveModel W] {I c g : ZFSet.{u}} (hI : I ∈ W)
    (hc : c ∈ W) (hg : g ∈ W) : target I c g ∈ W := by
  have h0 : (∅ : ZFSet.{u}) ∈ W := empty_mem W
  exact sep_mem_of_definable (by zfdef) hI

open Classical in
/-- The forcing for the task described by `c`. -/
def mixPoset (W : Set ZFSet.{u}) [TransitiveModel W] {I B A e c g : ZFSet.{u}} (hI : I ∈ W)
    (hB : B ∈ W) (hA : A ∈ W) (he : e ∈ W) (hc : c ∈ W) (hg : g ∈ W)
    (mode : GapDemand := .rapid) : ForcingPoset W :=
  if ∅ ∈ c then codePoset W hI hB hA he (target_mem hI hc hg) mode
  else thinPoset W hI (decode_mem hI hc hg)

/-- The set `I` is an ordinal at most `ω₁`. -/
structure IsIndex (W : Set ZFSet.{u}) (I : ZFSet.{u}) : Prop where
  ord : ZFSet.IsOrdinal I
  countable : ∀ i ∈ I, IsCountableIn W i

variable {mode : GapDemand}

/-- The index set of a tower is not countable. -/
theorem IsTower.not_countable {W : Set ZFSet.{u}} [TransitiveModel W] {I B A : ZFSet.{u}}
    (hI : I ∈ W) (hB : B ∈ W) (h : IsTower W I B A mode) : ¬IsCountableIn W I := by
  rintro ⟨f, hf, hff, hinj⟩
  have hω := omega_mem (M := W)
  have hinf {i} (hi : i ∈ I) (n : ℕ) : ∃ k, n < k ∧ ZFSet.pair i (zfNat k) ∈ B := by
    obtain ⟨a, ha⟩ := Filter.eventually_atTop.mp (ev_iff.mp (h.2.1 i hi))
    obtain ⟨k, hk, hak, hkA⟩ := h.2.2.2.1 i hi _ (zfNat_mem_omega (max a (n+1)))
    obtain ⟨k, rfl⟩ := mem_omega_iff.mp hk
    have := zfNat_subset_iff.mp hak
    exact ⟨k, by omega, ha k (by omega) hkA⟩
  obtain ⟨g, hg, hgf, hgs⟩ := exists_selector_of_definable (P := fun x z ↦ ∀ i ∈ I,
    ∀ a ∈ insert x x, ZFSet.pair i a ∈ f → ∃ y ∈ ZFSet.omega.{u}, y ⊆ z ∧ x ∈ y ∧
      ZFSet.pair i y ∈ B) hω hω (by zfdef) fun x hx ↦ by
    obtain ⟨n, rfl⟩ := mem_omega_iff.mp hx
    have key : ∀ᶠ z : ℕ in Filter.atTop, ∀ a ∈ Finset.range (n+1), ∀ i ∈ I,
        ZFSet.pair i (zfNat a) ∈ f → ∃ y ≤ z, n < y ∧ ZFSet.pair i (zfNat y) ∈ B := by
      refine (Filter.eventually_all_finset _).mpr fun a _ ↦ ?_
      by_cases hex : ∃ i ∈ I, ZFSet.pair i (zfNat a) ∈ f
      · obtain ⟨i, hi, hia⟩ := hex
        obtain ⟨y, hy, hyB⟩ := hinf hi n
        filter_upwards [Filter.eventually_ge_atTop y] with z hz i' hi' h'
        obtain rfl := hinj i hi i' hi' _ (zfNat_mem_omega a) hia h'
        exact ⟨y, hz, hy, hyB⟩
      · exact .of_forall fun z i hi h ↦ (hex ⟨i, hi, h⟩).elim
    obtain ⟨z, hz⟩ := key.exists
    refine ⟨_, zfNat_mem_omega z, fun i hi a ha hia ↦ ?_⟩
    obtain ⟨a, -, rfl⟩ := mem_zfNat_nat_iff.mp (show a ∈ zfNat (n+1) from ha)
    obtain ⟨y, hy, hny, hyB⟩ := hz a (Finset.mem_range.mpr (zfNat_mem_iff.mp
      (show zfNat a ∈ zfNat (n+1) from ha))) i hi hia
    exact ⟨_, zfNat_mem_omega y, zfNat_subset_iff.mpr hy, zfNat_mem_iff.mpr hny, hyB⟩
  obtain ⟨i, hi, hig⟩ := h.unbounded.2.2.2.2 g hg hgf
  have hfi := pair_apply_mem (isFunction_of_isFunc hff) ((dom_eq_of_isFunc hff).symm ▸ hi)
  obtain ⟨n, hn⟩ := mem_omega_iff.mp (apply_mem_codomain hff hi)
  rw [hn] at hfi
  obtain ⟨x, hx, hnx, hxg⟩ := hig _ (zfNat_mem_omega n)
  obtain ⟨x, rfl⟩ := mem_omega_iff.mp hx
  have := zfNat_subset_iff.mp hnx
  have hxω := zfNat_mem_omega.{u} x
  obtain ⟨y, hy, hyz, hxy, hyB⟩ := hgs _ hxω i hi (zfNat n)
    (show zfNat n ∈ zfNat (x+1) from zfNat_mem_iff.mpr (by omega)) hfi
  have := hxg y hy hyB hxy _ (apply_mem_codomain hgf hxω)
    (pair_apply_mem (isFunction_of_isFunc hgf) ((dom_eq_of_isFunc hgf).symm ▸ hxω))
  exact ZFSet.mem_irrefl _ (hyz this)

/-- The index set of a tower is the first uncountable ordinal. -/
theorem IsTower.eq_aleph1 {W : Set ZFSet.{u}} [TransitiveModel W] {I B A : ZFSet.{u}}
    (hI : I ∈ W) (hB : B ∈ W) (h : IsTower W I B A mode) (hi : IsIndex W I) : I = aleph1In W :=
  eq_aleph1In_of_char hI hi.ord (h.not_countable hI hB) hi.countable

section Poset

variable {W : Set ZFSet.{u}} [TransitiveModel W] {I B A e c g : ZFSet.{u}} {hI : I ∈ W}
  {hB : B ∈ W} {hA : A ∈ W} {he : e ∈ W} {hc : c ∈ W} {hg : g ∈ W}

/-- The forcing for a set to be coded. -/
theorem mixPoset_code (h : ∅ ∈ c) : mixPoset W hI hB hA he hc hg mode =
    codePoset W hI hB hA he (target_mem hI hc hg) mode := ite_eq_left h

/-- The forcing for a family of closed sets. -/
theorem mixPoset_thin (h : ∅ ∉ c) : mixPoset W hI hB hA he hc hg mode =
    thinPoset W hI (decode_mem hI hc hg) := ite_eq_right h

/-- The largest condition consists of all finite sequences. -/
theorem mixPoset_one : (mixPoset W hI hB hA he hc hg mode).one = rndBinSeqs.{u} := by
  by_cases h : ∅ ∈ c
  · rw [mixPoset_code h]; rfl
  · rw [mixPoset_thin h]; rfl

/-- The conditions are sets of finite sequences. -/
theorem mixPoset_subset {T : ZFSet.{u}} (hT : T ∈ (mixPoset W hI hB hA he hc hg mode).P) :
    T ⊆ rndBinSeqs.{u} := by
  by_cases h : ∅ ∈ c
  · rw [mixPoset_code h] at hT; exact codeP_subset hT
  · rw [mixPoset_thin h] at hT; exact (thinPoset_mem.mp hT).subset

/-- The forcing is proper. -/
theorem mixPoset_isProper (hi : IsIndex W I) :
    IsProperIn W (mixPoset W hI hB hA he hc hg mode) := by
  by_cases h : ∅ ∈ c
  · rw [mixPoset_code h]
    by_cases ht : IsCode e ∧ IsTower W I B A mode
    · obtain rfl := ht.2.eq_aleph1 hI hB hi
      exact codePoset_isProper
    · exact (codePoset_single ht).isProper
  · rw [mixPoset_thin h]; exact (thinPoset_finitelyDecisive _ _).isProper

/-- Both types of tasks give bounding extensions, even for unbounded gaps. -/
theorem mixPoset_bounding (hi : IsIndex W I) {Q : ForcingPoset W}
    (hQ : Q = mixPoset W hI hB hA he hc hg mode)
    {G : Set ZFSet.{u}} (hG : IsGeneric Q G) :
    Different.Bounding W (genericExtension W Q.P G) := by
  by_cases h : ∅ ∈ c
  · rw [mixPoset_code h] at hQ
    subst hQ
    by_cases ht : IsCode e ∧ IsTower W I B A mode
    · obtain rfl := ht.2.eq_aleph1 hI hB hi
      exact codePoset_bounding hG
    · exact (codePoset_single ht).reflecting.bounding hG
  · rw [mixPoset_thin h] at hQ
    subst hQ
    exact (thinPoset_finitelyDecisive _ _).reflecting.bounding hG

/-- The forcing has the slalom property for rapid towers. -/
theorem mixPoset_slalom (hi : IsIndex W I) {Q : ForcingPoset W}
    (hQ : Q = mixPoset W hI hB hA he hc hg)
    {G : Set ZFSet.{u}} (hG : IsGeneric Q G) : Slalom W (genericExtension W Q.P G) := by
  by_cases h : ∅ ∈ c
  · rw [mixPoset_code h] at hQ
    subst hQ
    by_cases ht : IsCode e ∧ IsTower W I B A
    · obtain rfl := ht.2.eq_aleph1 hI hB hi
      exact codePoset_slalom hG
    · exact (codePoset_single ht).slalom hG
  · rw [mixPoset_thin h] at hQ; subst hQ; exact (thinPoset_finitelyDecisive _ _).slalom hG

end Poset

/-- The forcing preserves Souslin trees. -/
theorem mixPoset_souslin (M : CTM.{u}) {I B A e c g T : ZFSet.{u}} {hI : I ∈ M.carrier}
    (hi : IsIndex M.carrier I) {hB : B ∈ M.carrier}
    {hA : A ∈ M.carrier} {he : e ∈ M.carrier} {hc : c ∈ M.carrier} {hg : g ∈ M.carrier}
    {Q : ForcingPoset M.carrier} (hQ : Q = mixPoset M.carrier hI hB hA he hc hg mode)
    (hT : T ∈ M.carrier) (hTS : IsBinarySouslinTreeIn M.carrier T) {G : Set ZFSet.{u}}
    (hG : IsGeneric Q G) : IsBinarySouslinTreeIn (M.extend Q hG).carrier T := by
  by_cases h : ∅ ∈ c
  · rw [mixPoset_code h] at hQ
    subst hQ
    by_cases ht : IsCode e ∧ IsTower M.carrier I B A mode
    · obtain rfl := ht.2.eq_aleph1 hI hB hi
      exact codePoset_souslin M hT hTS hG
    · exact (codePoset_single ht).souslin M hT hTS hG
  · rw [mixPoset_thin h] at hQ; subst hQ
    exact (thinPoset_finitelyDecisive _ _).souslin M hT hTS hG

/-! ### The formula -/

/-- The value of the function represented by a tree, for the formula below. -/
def HasOn (ρ : ℕ → ZFSet.{u}) (T k b : ZFSet.{u}) : Prop :=
  ∃ s ∈ ρ 2, ZFSet.pair k (ZFSet.pair b s) ∈ ρ 13 ∧ s ∉ T

/-- The property of being a code, for the formula below. -/
def CodeOn (ρ : ℕ → ZFSet.{u}) : Prop :=
  (∀ k ∈ ρ 7, ∀ b ∈ ρ 8, ∃ s ∈ ρ 2, ZFSet.pair k (ZFSet.pair b s) ∈ ρ 13 ∧
    ∀ t ∈ ρ 2, ZFSet.pair k (ZFSet.pair b t) ∈ ρ 13 → t = s) ∧
  ∀ k ∈ ρ 7, ∀ b ∈ ρ 8, ∀ l ∈ ρ 7, ∀ c ∈ ρ 8, ∀ s ∈ ρ 2,
    ZFSet.pair k (ZFSet.pair b s) ∈ ρ 13 → ZFSet.pair l (ZFSet.pair c s) ∈ ρ 13 → k = l ∧ b = c

/-- The properties of the tower, for the formula below. -/
def TowerOn (W : Set ZFSet.{u}) (ρ : ℕ → ZFSet.{u}) (mode : GapDemand := .rapid) : Prop :=
  (∀ i ∈ ρ 6, ∀ j ∈ i, ∃ m ∈ ρ 7, ∀ k ∈ ρ 7, m ⊆ k → ZFSet.pair i k ∈ ρ 11 →
    ZFSet.pair j k ∈ ρ 11) ∧
  (∀ i ∈ ρ 6, ∃ m ∈ ρ 7, ∀ k ∈ ρ 7, m ⊆ k → ZFSet.pair i k ∈ ρ 12 → ZFSet.pair i k ∈ ρ 11) ∧
  (∀ i ∈ ρ 6, ∀ j ∈ i, ∃ m ∈ ρ 7, ∀ k ∈ ρ 7, m ⊆ k → ZFSet.pair j k ∈ ρ 12 →
    ZFSet.pair i k ∉ ρ 11) ∧
  (∀ i ∈ ρ 6, ∀ m ∈ ρ 7, ∃ k ∈ ρ 7, m ⊆ k ∧ ZFSet.pair i k ∈ ρ 12) ∧
  ∀ g ∈ W, ZFSet.IsFunc (ρ 7) (ρ 7) g → ∃ i ∈ ρ 6, mode.gaps (ρ 11) i g (ρ 7)

/-- The property of coding the decoded set, for the formula below. -/
def CodingOn (ρ : ℕ → ZFSet.{u}) (T : ZFSet.{u}) : Prop :=
  T ⊆ ρ 2 ∧
  (∀ s ∈ ρ 2, s ∉ T → ∃ k ∈ ρ 7, ∃ b ∈ ρ 8, ZFSet.pair k (ZFSet.pair b s) ∈ ρ 13) ∧
  (∀ k ∈ ρ 7, ¬(HasOn ρ T k (ρ 3) ∧ HasOn ρ T k (ρ 4))) ∧
  (∃ i ∈ ρ 6, ∃ m ∈ ρ 7, ∀ k ∈ ρ 7, m ⊆ k → ZFSet.pair i k ∈ ρ 11 → ∀ b ∈ ρ 8, ¬HasOn ρ T k b) ∧
  ∀ i ∈ ρ 6, ∃ m ∈ ρ 7, ∀ k ∈ ρ 7, m ⊆ k → ZFSet.pair i k ∈ ρ 12 →
    ((∃ p ∈ ρ 10, ZFSet.pair p (ZFSet.pair i (ρ 3)) ∈ ρ 9) → ¬HasOn ρ T k (ρ 3)) ∧
    ((¬∃ p ∈ ρ 10, ZFSet.pair p (ZFSet.pair i (ρ 3)) ∈ ρ 9) → ¬HasOn ρ T k (ρ 4))

/-- The formula for the order. -/
def MixOn (W : Set ZFSet.{u}) (ρ : ℕ → ZFSet.{u}) (mode : GapDemand := .rapid) : Prop :=
  (ρ 3 ∈ ρ 9 → (ρ 0 = ρ 2 ∨ (CodeOn ρ ∧ TowerOn W ρ mode) ∧ CodingOn ρ (ρ 0)) ∧
    (ρ 1 = ρ 2 ∨ (CodeOn ρ ∧ TowerOn W ρ mode) ∧ CodingOn ρ (ρ 1)) ∧ ρ 0 ⊆ ρ 1) ∧
  (ρ 3 ∉ ρ 9 → OrderOn W ρ)

open CanjarIteration in
/-- Show that a predicate is given by a formula. -/
local macro "pure_steps" : tactic => `(tactic| repeat' first
    | with_reducible exact (PureDelta0.isFunc _ _ _).toPureFormula
    | with_reducible refine pure_ex ?_
    | with_reducible refine pure_all ?_
    | with_reducible refine pure_bex _ ?_
    | with_reducible refine pure_ball _ ?_
    | with_reducible refine PureFormula.and ?_ ?_
    | with_reducible refine PureFormula.not ?_
    | with_reducible refine PureFormula.imp ?_ ?_
    | with_reducible exact pure_triple _ _ _ _
    | with_reducible exact (PureDelta0.pair_mem _ _ _).toPureFormula
    | with_reducible exact (PureDelta0.subset _ _).toPureFormula
    | with_reducible exact (PureDelta0.eq _ _).toPureFormula
    | with_reducible exact (PureDelta0.mem _ _).toPureFormula)

theorem pure_codeOn : PureFormula (fun _ ↦ CodeOn.{u}) := by
  unfold CodeOn
  pure_steps

theorem pure_towerOn (d : GapDemand := .rapid) :
    PureFormula (fun W ρ ↦ TowerOn.{u} W ρ d) := by
  cases d <;> unfold TowerOn GapDemand.gaps <;> dsimp only <;> pure_steps

private theorem pure_codingOn (k : ℕ) :
    PureFormula (fun _ (ρ : ℕ → ZFSet.{u}) ↦ CodingOn ρ (ρ k)) := by
  unfold CodingOn HasOn
  pure_steps

/-- The order is given by a formula. -/
theorem pure_mixOn (d : GapDemand := .rapid) : PureFormula (fun W ρ ↦ MixOn.{u} W ρ d) := by
  have h (k : ℕ) := ((PureDelta0.eq.{u} k 2).toPureFormula.or
    ((pure_codeOn.and (pure_towerOn d)).and (pure_codingOn k)))
  exact ((PureDelta0.mem 3 9).toPureFormula.imp ((h 0).and ((h 1).and
    (PureDelta0.subset 0 1).toPureFormula))).and
      ((PureDelta0.mem 3 9).toPureFormula.not.imp pure_orderOn)

/-- The formula describes the order of the forcing for the decoded task. -/
theorem mixOn_iff {W : Set ZFSet.{u}} [TransitiveModel W] {I : ZFSet.{u}} {ρ : ℕ → ZFSet.{u}}
    (h : ∀ i, ρ i ∈ W) {hI : I ∈ W} {hB : ρ 11 ∈ W} {hA : ρ 12 ∈ W}
    {he : ρ 13 ∈ W} {hc : ρ 9 ∈ W} {hg : ρ 10 ∈ W}
    (hρ : ∀ i, 2 ≤ i → i ≤ 8 → ρ i = constants I i) :
    MixOn W ρ mode ↔ (mixPoset W hI hB hA he hc hg mode).Le (ρ 0) (ρ 1) := by
  have h2 : ρ 2 = rndBinSeqs.{u} := hρ 2 (by decide) (by decide)
  have h3 : ρ 3 = ∅ := hρ 3 (by decide) (by decide)
  have h4 : ρ 4 = zfNat 1 := hρ 4 (by decide) (by decide)
  have h6 : ρ 6 = I := hρ 6 (by decide) (by decide)
  have h7 : ρ 7 = ZFSet.omega := hρ 7 (by decide) (by decide)
  have h8 : ρ 8 = zfNat 2 := hρ 8 (by decide) (by decide)
  have hho T k b : HasOn ρ T k b ↔ Has (ρ 13) T k b := by unfold HasOn Has; rw [h2]
  have hcode : CodeOn ρ ↔ IsCode (ρ 13) := by unfold CodeOn IsCode; rw [h2, h7, h8]
  have htower : TowerOn W ρ mode ↔ IsTower W I (ρ 11) (ρ 12) mode := by
    unfold TowerOn IsTower Ev; rw [h6, h7]
  have hcoding T : CodingOn ρ T ↔ IsCoding I (ρ 11) (ρ 12) (ρ 13)
      (· ∈ target I (ρ 9) (ρ 10)) T := by
    unfold CodingOn IsCoding Ev Free
    simp only [hho]
    rw [h2, h3, h4, h6, h7, h8]
    refine and_congr_right fun _ ↦ and_congr_right fun _ ↦ and_congr_right fun _ ↦
      and_congr_right fun _ ↦ forall₂_congr fun i hi ↦ ?_
    have : i ∈ target I (ρ 9) (ρ 10) ↔
        ∃ p ∈ ρ 10, ZFSet.pair p (ZFSet.pair i ∅) ∈ ρ 9 := ZFSet.mem_sep.trans (and_iff_right hi)
    simp only [this]
  unfold MixOn
  rw [h3]
  by_cases h0 : ∅ ∈ ρ 9
  · rw [mixPoset_code h0, codePoset_le, mem_codeP, mem_codeP, IsCond, IsCond, hcode, htower,
      hcoding, hcoding, h2]
    simp only [h0, h 0, h 1, true_and, not_true_eq_false, false_imp_iff, and_true, true_imp_iff]
  · rw [mixPoset_thin h0, orderOn_iff (h 0) (h 1) hρ]
    simp only [h0, not_false_eq_true, true_imp_iff, false_imp_iff, true_and]
    rfl

end TopologyByExample.Forcing.BoundedQSet
