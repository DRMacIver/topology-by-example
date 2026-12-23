/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.TowerQSet.Poset
public import TopologyByExample.Forcing.IndependentSplitting.Uniform
public import TopologyByExample.Forcing.PartitionForcing.Definability

/-!
# Trees guided by an ultrafilter

Let `U` be a nonprincipal ultrafilter on `ω` in a transitive model. A condition is a pair `(s, φ)`
of a finite sequence of natural numbers, the stem, and an assignment of a set of forbidden values
to each finite sequence, where the complement of each assigned set belongs to `U`. It stands for
the tree of all extensions of `s` which avoid the forbidden values. Conditions with the same stem
have a common extension with this stem.

We define the poset, and we prove induction principles for finite sequences and for the members of
the tree of a condition.

The construction follows notes in this repository written by Codex (OpenAI's AI model) under the
direction of David R. MacIver.

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver.
-/

public section

universe u

namespace TopologyByExample.EightModels.Trees

open Forcing TransitiveModel Hechler Avoid Tower IndependentSplitting

variable {N : Set ZFSet.{u}} [TransitiveModel N] {U D X s t r k p q φ ψ χ : ZFSet.{u}}

/-! ### Finite sequences -/

omit [TransitiveModel N] in
/-- Membership of a pair in a set of pairs given by a relation. -/
theorem pair_mem_pairSep {R : ZFSet.{u} → ZFSet.{u} → Prop} {A B a b : ZFSet.{u}} :
    ZFSet.pair a b ∈ ZFSet.pairSep R A B ↔ a ∈ A ∧ b ∈ B ∧ R a b := by
  rw [ZFSet.mem_pairSep]
  constructor
  · rintro ⟨a', ha, b', hb, he, h⟩
    obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp he
    exact ⟨ha, hb, h⟩
  · exact fun ⟨ha, hb, h⟩ ↦ ⟨a, ha, b, hb, rfl, h⟩

/-- A set of pairs given by a relation is a subset of the product. -/
theorem pairSep_subset {R : ZFSet.{u} → ZFSet.{u} → Prop} {A B : ZFSet.{u}} :
    ZFSet.pairSep R A B ⊆ ZFSet.prod A B := fun _ hz ↦ by
  obtain ⟨a, ha, b, hb, rfl, -⟩ := ZFSet.mem_pairSep.mp hz
  exact ZFSet.pair_mem_prod.mpr ⟨ha, hb⟩

/-- A sequence with one more value belongs to the model. -/
theorem snoc_mem (hs : s ∈ N) (hk : k ∈ N) : snoc s k ∈ N :=
  insert_mem (pair_mem (dom_mem hs) hk) hs

/-- Adding a value to a sequence is definable. -/
theorem definable_snoc : Definable3 N fun y s k ↦ y = snoc s k :=
  ((PureDelta0.isSnoc.{u} 1 2 0).toDefinable3 (M := N) [] (by simp)).of_iff fun _ _ ↦ Iff.rfl

/-- Induction on finite sequences. -/
theorem fs_induction {P : ZFSet.{u} → Prop} (h0 : P ∅)
    (hs : ∀ r ∈ FS.{u}, ∀ k ∈ ZFSet.omega.{u}, P r → P (snoc r k)) (ht : t ∈ FS.{u}) : P t := by
  generalize hd : dom t = d
  induction d using ZFSet.inductionOn generalizing t with
  | h d ih =>
    rcases eq_empty_or_snoc ht with rfl | ⟨r, hr, k, hk, rfl⟩
    · exact h0
    · exact hs r hr k hk (ih (dom r) (hd ▸ dom_snoc hr hk ▸ ZFSet.mem_insert _ _) hr rfl)

/-- A proper initial segment can be prolonged by one value of the longer sequence. -/
theorem exists_snoc_subset (hs : s ∈ FS.{u}) (ht : t ∈ FS.{u}) (hst : s ⊆ t) (hne : s ≠ t) :
    ∃ k ∈ ZFSet.omega.{u}, snoc s k ⊆ t := by
  revert hst hne
  refine fs_induction (P := fun t ↦ s ⊆ t → s ≠ t → ∃ k ∈ ZFSet.omega.{u}, snoc s k ⊆ t)
    (fun h hne ↦ (hne ((ZFSet.eq_empty s).mpr fun x hx ↦ ZFSet.notMem_empty x (h hx))).elim)
    (fun r hr k hk ih h hne ↦ ?_) ht
  have h := ((subset_snoc_iff hs hr hk).mp h).resolve_left hne
  by_cases hsr : s = r
  · exact hsr ▸ ⟨k, hk, fun _ h ↦ h⟩
  · obtain ⟨j, hj, h'⟩ := ih h hsr
    exact ⟨j, hj, h'.trans (subset_snoc r k)⟩

/-! ### The trees of conditions -/

/-- A stem of a stronger condition belongs to the tree of the weaker condition. -/
theorem ale_self (h : ALe t χ s φ) : ALe t φ s φ := ⟨h.1, fun _ h ↦ h, h.2.2⟩

/-- More forbidden values give a stronger condition. -/
theorem ale_of_ale_self (h : ALe t φ s φ) (hφ : φ ⊆ χ) : ALe t χ s φ := ⟨h.1, hφ, h.2.2⟩

/-- Induction along the tree of a condition. -/
theorem ale_induction {P : ZFSet.{u} → Prop} (hs : s ∈ FS.{u}) (h0 : P s)
    (hstep : ∀ r ∈ FS.{u}, ALe r φ s φ → ∀ k ∈ ZFSet.omega.{u}, ZFSet.pair r k ∉ φ → P r →
      P (snoc r k)) (ht : t ∈ FS.{u}) (h : ALe t φ s φ) : P t := by
  revert h
  refine fs_induction (P := fun t ↦ ALe t φ s φ → P t) (fun h ↦ ?_) (fun r hr k hk ih h ↦ ?_) ht
  · rwa [← (ZFSet.eq_empty s).mpr fun x hx ↦ ZFSet.notMem_empty x (h.1 hx)]
  · rcases (subset_snoc_iff hs hr hk).mp h.1 with h1 | h1
    · exact h1 ▸ h0
    · have h2 : ALe r φ s φ := ⟨h1, fun _ h ↦ h, fun u hu j hj h3 h4 ↦
        h.2.2 u hu j hj h3 (h4.trans (subset_snoc r k))⟩
      exact hstep r hr h2 k hk (h.2.2 r hr k hk h1 fun _ h ↦ h) (ih h2)

/-- A proper extension passes through an immediate successor of the stem. -/
theorem exists_ale_snoc (hs : s ∈ FS.{u}) (ht : t ∈ FS.{u}) (h : ALe t χ s φ) (hne : s ≠ t) :
    ∃ k ∈ ZFSet.omega.{u}, ZFSet.pair s k ∉ φ ∧ ALe t χ (snoc s k) φ := by
  obtain ⟨k, hk, hkt⟩ := exists_snoc_subset hs ht h.1 hne
  exact ⟨k, hk, h.2.2 s hs k hk (fun _ h ↦ h) hkt, hkt, h.2.1, fun u hu j hj h1 h2 ↦
    h.2.2 u hu j hj ((subset_snoc s k).trans h1) h2⟩

/-! ### The ultrafilter -/

omit [TransitiveModel N] in
/-- An ultrafilter in a model has a member. -/
theorem exists_mem_ultrafilter [TransitiveModel N] (hU : IsUltrafilterIn N U) : ∃ D, D ∈ U :=
  (hU.ultra ∅ (empty_mem N) (ZFSet.empty_subset _)).elim (fun h ↦ ⟨_, h⟩) fun h ↦ ⟨_, h⟩

/-- An ultrafilter in a model is directed. -/
theorem ultrafilter_directed (hU : IsUltrafilterIn N U) :
    ∀ D ∈ U, ∀ D' ∈ U, ∃ E ∈ U, E ⊆ D ∧ E ⊆ D' := fun D hD D' hD' ↦
  ⟨_, hU.inter D hD D' hD', fun _ h ↦ (ZFSet.mem_inter.mp h).1, fun _ h ↦
    (ZFSet.mem_inter.mp h).2⟩

/-- A set defined over the model which contains a member of the ultrafilter belongs to it. -/
theorem sep_mem_ultrafilter (hU : IsUltrafilterIn N U) {P : ZFSet.{u} → Prop}
    (hP : Definable1 N P) (hD : D ∈ U) (h : ∀ k ∈ D, k ∈ ZFSet.omega.{u} → P k) :
    ZFSet.sep P ZFSet.omega ∈ U := by
  have hw : ZFSet.omega.{u} ∈ N := omega_mem
  have hDN := trans hU.mem hD
  let E := ZFSet.sep (fun k ↦ k ∈ D) ZFSet.omega.{u}
  have hE : E ∈ N := sep_mem_of_definable (by zfdef) hw
  have hEU : E ∈ U := by
    refine (hU.ultra E hE ZFSet.sep_subset).resolve_right fun h' ↦ ?_
    obtain ⟨j, hj, -, h1⟩ := hU.often _ (hU.inter _ hD _ h') ∅ ZFSet.omega_zero
    obtain ⟨h1, h2⟩ := ZFSet.mem_inter.mp h1
    exact (ZFSet.mem_sdiff.mp h2).2 (ZFSet.mem_sep.mpr ⟨hj, h1⟩)
  exact hU.upward E hEU _ (sep_mem_of_definable hP hw) ZFSet.sep_subset fun k hk ↦
    let ⟨hk, hkD⟩ := ZFSet.mem_sep.mp hk; ZFSet.mem_sep.mpr ⟨hk, h k hkD hk⟩

/-- A definable set or its complement belongs to the ultrafilter. -/
theorem sep_mem_or (hU : IsUltrafilterIn N U) {P : ZFSet.{u} → Prop} (hP : Definable1 N P) :
    ZFSet.sep P ZFSet.omega ∈ U ∨ ZFSet.sep (fun k ↦ ¬ P k) ZFSet.omega ∈ U := by
  refine (hU.ultra _ (sep_mem_of_definable hP omega_mem) ZFSet.sep_subset).imp_right fun h ↦ ?_
  exact sep_mem_ultrafilter hU hP.not h fun k hk hkw hPk ↦
    (ZFSet.mem_sdiff.mp hk).2 (ZFSet.mem_sep.mpr ⟨hkw, hPk⟩)

/-- A member of the ultrafilter contains arbitrarily large natural numbers. -/
theorem exists_mem_of_mem (hU : IsUltrafilterIn N U) (hD : D ∈ U) (hr : r ∈ ZFSet.omega.{u}) :
    ∃ k ∈ ZFSet.omega.{u}, r ∈ k ∧ k ∈ D := hU.often D hD r hr

/-- The numbers above a given number form a member of the ultrafilter. -/
theorem above_mem (hU : IsUltrafilterIn N U) (hr : r ∈ ZFSet.omega.{u}) :
    ZFSet.sep (fun k ↦ r ∈ k) ZFSet.omega ∈ U := by
  have hrN : r ∈ N := trans omega_mem hr
  refine (sep_mem_or hU (P := fun k ↦ r ∈ k) (by zfdef)).resolve_right fun h ↦ ?_
  obtain ⟨j, -, h1, h2⟩ := hU.often _ h r hr
  exact (ZFSet.mem_sep.mp h2).2 h1

/-- A definable assignment whose sections avoid members of the ultrafilter. -/
theorem pairSep_mem_dual {P : ZFSet.{u} → ZFSet.{u} → Prop} (hP : Definable2 N P)
    (h : ∀ u ∈ FS.{u}, ∃ D ∈ U, ∀ k ∈ D, ¬ P u k) :
    ZFSet.pairSep P FS ZFSet.omega ∈ dual N U :=
  mem_dual.mpr ⟨pairSep_mem hP FS_mem omega_mem, pairSep_subset, fun u hu ↦
    let ⟨D, hD, h⟩ := h u hu
    ⟨D, hD, fun k hk hp ↦ h k hk (pair_mem_pairSep.mp hp).2.2⟩⟩

/-- The values allowed at a sequence form a member of the ultrafilter. -/
theorem allowed_mem (hU : IsUltrafilterIn N U) (hφ : φ ∈ dual N U) (hs : s ∈ FS.{u}) :
    ZFSet.sep (fun k ↦ ZFSet.pair s k ∉ φ) ZFSet.omega ∈ U := by
  obtain ⟨h1, -, h3⟩ := mem_dual.mp hφ
  obtain ⟨D, hD, h⟩ := h3 s hs
  have hsN : s ∈ N := trans FS_mem hs
  exact sep_mem_ultrafilter hU (by zfdef) hD fun k hk _ ↦ h k hk

/-! ### The poset -/

/-- The order on pairs of a stem and an assignment. -/
def PairLe (N : Set ZFSet.{u}) [TransitiveModel N] (U p q : ZFSet.{u}) : Prop :=
  ∃ s ∈ FS.{u}, ∃ φ ∈ dual N U, ∃ t ∈ FS.{u}, ∃ ψ ∈ dual N U,
    p = ZFSet.pair s φ ∧ q = ZFSet.pair t ψ ∧ ALe s φ t ψ

/-- The order on pairs is definable. -/
theorem definable_pairLe (hU : U ∈ N) : Definable2 N (PairLe N U) := by
  have h1 := dual_mem (N := N) hU
  have h2 : FS.{u} ∈ N := FS_mem
  have hsn := definable_snoc (N := N)
  unfold PairLe ALe
  zfdef [hsn]
  exact fun a ha b hb ↦ snoc_mem ha hb

/-- The poset of trees guided by the ultrafilter `U`. -/
@[expose] noncomputable def treePoset (N : Set ZFSet.{u}) [TransitiveModel N] {U : ZFSet.{u}}
    (hU : IsUltrafilterIn N U) : ForcingPoset N where
  P := ZFSet.prod FS (dual N U)
  le := ZFSet.pairSep (PairLe N U) (ZFSet.prod FS (dual N U)) (ZFSet.prod FS (dual N U))
  one := ZFSet.pair ∅ ∅
  P_mem := prod_mem FS_mem (dual_mem hU.mem)
  le_mem := pairSep_mem (definable_pairLe hU.mem) (prod_mem FS_mem (dual_mem hU.mem))
    (prod_mem FS_mem (dual_mem hU.mem))
  one_mem := pair_mem (empty_mem N) (empty_mem N)
  one_mem_P := ZFSet.pair_mem_prod.mpr ⟨empty_mem_finSeqs_omega,
    empty_dual (exists_mem_ultrafilter hU)⟩
  le_subset := pairSep_subset
  le_refl p hp := by
    refine pair_mem_pairSep.mpr ⟨hp, hp, ?_⟩
    obtain ⟨s, hs, φ, hφ, rfl⟩ := ZFSet.mem_prod.mp hp
    exact ⟨s, hs, φ, hφ, s, hs, φ, hφ, rfl, rfl, .refl⟩
  le_trans p q r hpq hqr := by
    obtain ⟨hp, -, s, hs, φ, hφ, t, ht, ψ, hψ, rfl, rfl, h⟩ := pair_mem_pairSep.mp hpq
    obtain ⟨-, hr, t', -, ψ', -, r, hr', χ, hχ, he, rfl, h'⟩ := pair_mem_pairSep.mp hqr
    obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp he
    exact pair_mem_pairSep.mpr ⟨hp, hr, s, hs, φ, hφ, r, hr', χ, hχ, rfl, rfl,
      h.trans h' hs ht⟩
  le_one p hp := by
    have h1 := empty_dual (N := N) (exists_mem_ultrafilter hU)
    refine pair_mem_pairSep.mpr ⟨hp, ZFSet.pair_mem_prod.mpr
      ⟨empty_mem_finSeqs_omega, h1⟩, ?_⟩
    obtain ⟨s, hs, φ, hφ, rfl⟩ := ZFSet.mem_prod.mp hp
    exact ⟨s, hs, φ, hφ, ∅, empty_mem_finSeqs_omega, ∅, h1, rfl, rfl, ZFSet.empty_subset _,
      ZFSet.empty_subset _, fun _ _ _ _ _ _ ↦ ZFSet.notMem_empty _⟩

variable {hU : IsUltrafilterIn N U}

/-- The conditions are the pairs of a finite sequence and an assignment. -/
theorem pair_mem_treePoset : ZFSet.pair s φ ∈ (treePoset N hU).P ↔ s ∈ FS.{u} ∧ φ ∈ dual N U :=
  ZFSet.pair_mem_prod

/-- Each condition is a pair of a finite sequence and an assignment. -/
theorem exists_of_mem_treePoset (h : p ∈ (treePoset N hU).P) :
    ∃ s ∈ FS.{u}, ∃ φ ∈ dual N U, p = ZFSet.pair s φ := ZFSet.mem_prod.mp h

/-- The order of the poset. -/
theorem treePoset_le_iff : (treePoset N hU).Le (ZFSet.pair s φ) (ZFSet.pair t ψ) ↔
    (s ∈ FS.{u} ∧ φ ∈ dual N U) ∧ (t ∈ FS.{u} ∧ ψ ∈ dual N U) ∧ ALe s φ t ψ := by
  constructor
  · intro h
    obtain ⟨-, -, s', hs, φ', hφ, t', ht, ψ', hψ, h1, h2, h⟩ := pair_mem_pairSep.mp h
    obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp h1
    obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp h2
    exact ⟨⟨hs, hφ⟩, ⟨ht, hψ⟩, h⟩
  · rintro ⟨⟨hs, hφ⟩, ⟨ht, hψ⟩, h⟩
    exact pair_mem_pairSep.mpr ⟨ZFSet.pair_mem_prod.mpr ⟨hs, hφ⟩,
      ZFSet.pair_mem_prod.mpr ⟨ht, hψ⟩, s, hs, φ, hφ, t, ht, ψ, hψ, rfl, rfl, h⟩

/-- Every condition below a given one is a pair related by the order on pairs. -/
theorem exists_of_le (h : (treePoset N hU).Le p (ZFSet.pair s φ)) :
    ∃ t ∈ FS.{u}, ∃ χ ∈ dual N U, p = ZFSet.pair t χ ∧ ALe t χ s φ := by
  obtain ⟨t, ht, χ, hχ, rfl⟩ := exists_of_mem_treePoset h.mem_left
  exact ⟨t, ht, χ, hχ, rfl, (treePoset_le_iff.mp h).2.2⟩

/-- Assignments are closed under unions. -/
theorem union_mem_dual (hU : IsUltrafilterIn N U) (hφ : φ ∈ dual N U) (hψ : ψ ∈ dual N U) :
    φ ∪ ψ ∈ dual N U := union_dual (ultrafilter_directed hU) hφ hψ

/-- More forbidden values with the same stem give a stronger condition. -/
theorem pure_le (hs : s ∈ FS.{u}) (hφ : φ ∈ dual N U) (hψ : ψ ∈ dual N U) (h : φ ⊆ ψ) :
    (treePoset N hU).Le (ZFSet.pair s ψ) (ZFSet.pair s φ) :=
  treePoset_le_iff.mpr ⟨⟨hs, hψ⟩, ⟨hs, hφ⟩, .of_subset h⟩

/-- Conditions with the same stem have a common extension with this stem. -/
theorem union_le_left (hs : s ∈ FS.{u}) (hφ : φ ∈ dual N U) (hψ : ψ ∈ dual N U) :
    (treePoset N hU).Le (ZFSet.pair s (φ ∪ ψ)) (ZFSet.pair s φ) :=
  pure_le hs hφ (union_mem_dual hU hφ hψ) fun _ h ↦ ZFSet.mem_union.mpr (.inl h)

/-- Conditions with the same stem have a common extension with this stem. -/
theorem union_le_right (hs : s ∈ FS.{u}) (hφ : φ ∈ dual N U) (hψ : ψ ∈ dual N U) :
    (treePoset N hU).Le (ZFSet.pair s (φ ∪ ψ)) (ZFSet.pair s ψ) :=
  pure_le hs hψ (union_mem_dual hU hφ hψ) fun _ h ↦ ZFSet.mem_union.mpr (.inr h)

/-- An allowed value can be added to the stem. -/
theorem snoc_le (hs : s ∈ FS.{u}) (hφ : φ ∈ dual N U) (hk : k ∈ ZFSet.omega.{u})
    (h : ZFSet.pair s k ∉ φ) :
    (treePoset N hU).Le (ZFSet.pair (snoc s k) φ) (ZFSet.pair s φ) :=
  treePoset_le_iff.mpr ⟨⟨snoc_mem_finSeqs hs hk, hφ⟩, ⟨hs, hφ⟩, .step hs hk h⟩

end TopologyByExample.EightModels.Trees
