/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import Mathlib.SetTheory.ZFC.Basic
public import TopologyByExample.OpenProblems.Resolved.MultiCatLayer043
import TopologyByExample.Forcing.Random.Bounding
import TopologyByExample.Forcing.Random.BoundingTree
import TopologyByExample.Forcing.Random.ChainCondition
import TopologyByExample.Forcing.Random.Counting
import TopologyByExample.Forcing.Random.Definable
import TopologyByExample.Forcing.Random.Exhaustion
import TopologyByExample.Forcing.Random.Levels
import TopologyByExample.Forcing.Random.Merge
import TopologyByExample.Forcing.Random.Model
import TopologyByExample.Forcing.Random.Poset
import TopologyByExample.Forcing.Random.Pullback
import TopologyByExample.Forcing.Random.Reals
import TopologyByExample.Forcing.Random.Supports
import TopologyByExample.Forcing.Random.TreeMeasure

/-!
# `TopologyByExample.OpenProblems.Resolved.MultiCatLayer044`

DAG-level domain-clustered bundle of 1 module(s) for parallel build speed.

This file was consolidated by Antigravity (Google's AI model) working under the
direction of David R. MacIver, who reviews it and is responsible for it.
-/

-- Source: TbeOp0562/Resolution.lean
section _Consolidated_001

/-!
# The internal compact resolution

The first failed test gives the shell number. Near the centre this number
exceeds any specified bound. Each scheduled splitter decides its colour
on a neighbourhood, and the ordinary stages give clopen coordinates.

This file was written by Codex (OpenAI's AI model) working under the direction of Deklan Webster.
-/

@[expose] public noncomputable section

namespace TopologyByExample.OpenProblems.Solutions.TbeOp0562

open TopologyByExample.Forcing TransitiveModel PerfectNormal PearlTopologyProceedings1

variable {M : Set ZFSet.{0}} [TransitiveModel M]
  {R κ p x i α e 𝒮 I : ZFSet.{0}}

private theorem agree_iff : Agree α p x ↔ x ∩ α = p ∩ α := by
  constructor
  · intro h
    exact ZFSet.ext fun i ↦ ZFSet.mem_inter.trans
      ((and_congr_left fun hi ↦ (h i hi).symm).trans ZFSet.mem_inter.symm)
  · intro h j hj
    have h' : j ∈ p ∩ α ↔ j ∈ x ∩ α := h ▸ Iff.rfl
    simpa only [ZFSet.mem_inter, hj, and_true] using h'

private theorem shell_numbers (h : Stages M κ R) (hk : κ ∈ M) (hr : R ∈ M)
    (ho : κ.IsOrdinal) (ha : α ∈ κ) (he : e ∈ M) (hinj : IsInjection α ZFSet.omega e)
    (hp : p ∈ powersetIn M κ) :
    ∃ r ∈ M, ZFSet.IsFunc (powersetIn M κ) ZFSet.omega r ∧
      ∀ x ∈ powersetIn M κ, x ∩ α ≠ p ∩ α → First M R α e p x (apply r x) := by
  let X := powersetIn M κ
  let P := fun x n ↦ (Agree α p x ∧ n = ∅) ∨ First M R α e p x n
  have hpM := ((mem_powersetIn hk).mp hp).1
  have hd : Definable2 M P :=
    (((agree_definable 0 1 2).spec (trans hk ha)).spec hpM).and
      (DefinablePred.eq_const (empty_mem M) 1) |>.or
        (((((first_definable 0 1 2 3 4 5).spec hr).spec (trans hk ha)).spec he).spec hpM)
  let r := ZFSet.pairSep P X ZFSet.omega
  have hmem {x n : ZFSet.{0}} (hm : ZFSet.pair x n ∈ r) : P x n := by
    obtain ⟨y, _, m, _, heq, hP⟩ := ZFSet.mem_pairSep.mp hm
    obtain ⟨rfl, rfl⟩ := ZFSet.pair_injective heq
    exact hP
  have hfun : ZFSet.IsFunc X ZFSet.omega r := by
    refine ⟨?_, fun x hx ↦ ?_⟩
    · intro z hz
      obtain ⟨x, hx, n, hn, rfl, _⟩ := ZFSet.mem_pairSep.mp hz
      exact ZFSet.pair_mem_prod.mpr ⟨hx, hn⟩
    by_cases hag : Agree α p x
    · refine ⟨∅, ZFSet.mem_pairSep.mpr ⟨x, hx, ∅, zfNat_mem_omega 0, rfl, Or.inl ⟨hag, rfl⟩⟩,
        fun n hn ↦ ?_⟩
      exact (hmem hn).elim And.right (fun hf ↦ (h.disagree ho ha hp hx hf hag).elim)
    · obtain ⟨n, hn, hf⟩ := h.first ho ha hinj hp hx hag
      refine ⟨n, ZFSet.mem_pairSep.mpr ⟨x, hx, n, hn, rfl, Or.inr hf⟩, fun m hm ↦ ?_⟩
      exact (hmem hm).elim (fun h' ↦ (hag h'.1).elim)
        (fun hf' ↦ hf'.unique hf (hf'.mem_omega hinj) hn)
  refine ⟨r, pairSep_mem hd (powersetIn_mem hk) omega_mem, hfun, fun x hx hne ↦ ?_⟩
  exact (hmem (pair_apply_mem (isFunction_of_isFunc hfun)
    ((dom_eq_of_isFunc hfun).symm ▸ hx))).resolve_left fun h ↦ hne (agree_iff.mp h.1)

private theorem large_shells (h : Stages M κ R) (hk : κ ∈ M) (hr : R ∈ M)
    (ho : κ.IsOrdinal) (ha : α ∈ κ) (he : e ∈ M) (hinj : IsInjection α ZFSet.omega e)
    (hp : p ∈ powersetIn M κ) {r : ZFSet.{0}}
    (hf : ∀ x ∈ powersetIn M κ, x ∩ α ≠ p ∩ α → First M R α e p x (apply r x)) :
    ∀ N ∈ ZFSet.omega, ∃ U ∈ testTopology M κ R, p ∈ U ∧
      ∀ x ∈ U, x ∩ α ≠ p ∩ α → N ∈ apply r x := by
  intro N hN
  obtain ⟨J, hj, hjf, hjs, hb⟩ := finite_first (trans hk ha) he hinj
    (isLimitOrdinal_omega.2.2 N hN)
  have hl : Local M κ R p (fun x ↦ x ∩ α ≠ p ∩ α → N ∈ apply r x) := by
    refine ⟨J, hj, hjf, hjs.trans (ho.isTransitive _ ha), fun x hx hn hd ↦ ?_⟩
    have hf' := hf x hx hd
    obtain ⟨j, hja, hjm, hbad⟩ := hf'.1
    by_contra hle
    apply hbad (hn j (hb j hja ?_))
    rw [apply_eq_of_mem (isFunction_of_isFunc hinj.1) hjm, ZFSet.mem_insert_iff]
    exact ((isOrdinal_omega.mem hN).mem_trichotomous
      (isOrdinal_omega.mem (hf'.mem_omega hinj))).resolve_left hle |>.imp_left Eq.symm
  exact hl.exists_open h hk hr ho hp

private theorem shells (h : Stages M (aleph1In M) R) (hr : R ∈ M)
    (hall : ∀ α ∈ aleph1In M, ∃ e ∈ M, IsInjection α ZFSet.omega e ∧
      ∀ S ∈ 𝒮, ∃ i ∈ aleph1In M, Assigned M (powersetIn M (aleph1In M)) R i α e S) :
    ShellsIn M (testTopology M (aleph1In M) R) 𝒮 := by
  intro p hp α ha
  have hk := aleph1In_mem (M := M)
  have ho := isOrdinal_aleph1In (M := M)
  obtain ⟨e, he, hinj, hassign⟩ := hall α ha
  obtain ⟨r, hrM, hrf, hf⟩ := shell_numbers h hk hr ho ha he hinj hp
  refine ⟨r, hrM, hrf, ?_, large_shells h hk hr ho ha he hinj hp hf, ?_⟩
  · intro y hy hne
    have hl := local_first (trans hk ha) he hinj (hf y hy hne)
      (fun j hj ↦ h.local_test hk ho hp hy (ho.mem_trans hj ha))
    apply Local.exists_open _ h hk hr ho hy
    refine hl.mono fun z hz hfirst ↦ ?_
    have hd : z ∩ α ≠ p ∩ α := mt agree_iff.mpr (h.disagree ho ha hp hz hfirst)
    exact ⟨hd, (hf z hz hd).unique hfirst (apply_mem_codomain hrf hz) (apply_mem_codomain hrf hy)⟩
  · intro S hS
    obtain ⟨i, hi, hval⟩ := hassign S hS
    have hl : Local M (aleph1In M) R p (fun x ↦
        x ∩ α ≠ p ∩ α → (apply r x ∈ S ↔ i ∈ p)) :=
      (local_match (R := R) (x := p) hk hi).mono fun x hx hm hd ↦
        (test_first h ho hp hx ha hinj (hf x hx hd) hval).symm.trans hm
    obtain ⟨U, hu, hpu, hh⟩ := hl.exists_open h hk hr ho hp
    refine ⟨U, hu, hpu, ?_⟩
    by_cases hip : i ∈ p
    · exact Or.inl (fun x hx hd ↦ (hh x hx hd).mpr hip)
    · exact Or.inr (fun x hx hd ↦ mt (hh x hx hd).mp hip)

private theorem ordinary_coordinates (hk : κ ∈ M) (his : I ⊆ κ)
    (h : ∀ i ∈ I, Ordinary M (powersetIn M κ) R i) :
    ClopenCoordinates (powersetIn M κ) (testTopology M κ R) I := by
  intro i hi
  have hx := powersetIn_mem hk
  have hu : coordinate (powersetIn M κ) i ∈ M :=
    sep_mem_of_definable (P := fun y ↦ i ∈ y) (DefinablePred.const_mem (trans hk (his hi)) 0) hx
  constructor
  · refine (mem_testTopology hk).mpr ⟨hu, ZFSet.sep_subset, fun p hp ↦ ?_⟩
    obtain ⟨hpX, hip⟩ := ZFSet.mem_sep.mp hp
    exact (local_match (R := R) (x := p) hk (his hi)).mono fun x hx' hm ↦
      ZFSet.mem_sep.mpr ⟨hx', (h i hi p hpX x hx').mp (hm.mpr hip)⟩
  · refine (mem_testTopology hk).mpr ⟨sdiff_mem hx hu,
      fun _ h ↦ (ZFSet.mem_sdiff.mp h).1, fun p hp ↦ ?_⟩
    obtain ⟨hpX, hip⟩ := ZFSet.mem_sdiff.mp hp
    exact (local_match (R := R) (x := p) hk (his hi)).mono fun x hx' hm ↦
      ZFSet.mem_sdiff.mpr ⟨hx', fun hix ↦ hip (ZFSet.mem_sep.mpr
        ⟨hpX, hm.mp ((h i hi p hpX x hx').mpr (ZFSet.mem_sep.mp hix).2)⟩)⟩

/-- The internal compact resolution of a family of size at most `ℵ₁`. -/
theorem compact_resolution (hs : 𝒮 ∈ M) (hsmall : HasInjectionIn M 𝒮 (aleph1In M)) :
    CompactResolutionIn M 𝒮 := by
  obtain ⟨E, he, hen⟩ := exists_enum (M := M)
  obtain ⟨R, hr, h, hall, I, hi, his, hunc, hord⟩ := exists_tests hs hsmall he hen
  have hk := aleph1In_mem (M := M)
  have ho := isOrdinal_aleph1In (M := M)
  exact ⟨_, testTopology_mem hk hr, testTopology_isTopology hk,
    (h.triangular ho).compact hk ho hr, shells h hr hall, I, hi, his, hunc,
    ordinary_coordinates hk his hord⟩

/-- Resolving along a splitting family rules out nontrivial convergence. -/
theorem resolution_of_splitting (h : SplittingNumberEqAleph1In M) : HasResolutionIn M := by
  obtain ⟨𝒮, hs, _, hsmall, hsplit⟩ := h
  obtain ⟨T, ht, htop, hc, hsh, hcoord⟩ := compact_resolution hs hsmall
  exact ⟨T, ht, htop, hc, hsh.hausdorff, hsh.not_converges hsplit, hcoord⟩

/-- In Model 9 the compact resolution witnesses failure of the cube-image sentence. -/
theorem model9_refutes : ∃ N : CTM.{0}, ¬ Satisfies N.carrier sentence := by
  obtain ⟨N, -, -, -, -, -, hpow, -, -, hs, -⟩ := exists_ctm_random_aleph2.{0}
  exact ⟨N, not_satisfies_sentence_of_resolution hpow (resolution_of_splitting hs)⟩

/-- The CH model and Model 9 disagree on the topological sentence. -/
theorem models0562 :
    (∃ N : CTM.{0}, Satisfies N.carrier sentence) ∧
    (∃ N : CTM.{0}, ¬ Satisfies N.carrier sentence) := ⟨model, model9_refutes⟩

/-- TBE-OP-0562, independence of Šapirovskiĭ's compact Hausdorff trilemma.
The two models interpret the cube-image formulation. The equivalence to the
original trilemma is proved in the ambient universe. -/
def independent0562 :
    IndependentOfZFC PearlC52CompactContainsBetaNatOrPiCharOrConvSeq where
  sentence := sentence
  isSentence := sentence_closed
  faithful := faithful
  model := models0562.1
  model_not := models0562.2

/-- Neither the sentence nor its negation is derivable in the library's ZFC calculus. -/
theorem independent_sentence0562 :
    ¬ Provable zfcTheory sentence ∧ ¬ Provable zfcTheory (.not sentence) :=
  independent0562.independent

end TopologyByExample.OpenProblems.Solutions.TbeOp0562

end

end _Consolidated_001
