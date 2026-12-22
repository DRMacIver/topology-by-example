/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.OpenProblems.Resolved.ClosedPartition.Interval
public import TopologyByExample.OpenProblems.Resolved.ClosedPartition.Model
public import TopologyByExample.OpenProblems.Resolved.SmallPathsBaire
public import TopologyByExample.Axioms.Independence.CH
import all TopologyByExample.Forcing.Bridge.CantorTreeCoding
import all TopologyByExample.Forcing.Bridge.MeagreCoveringSyntax
import all TopologyByExample.Forcing.Bridge.AgreementInSyntax
import all TopologyByExample.Axioms.Independence.CardinalCharacteristics

/-!
# Small closed partitions are consistent with the failure of the continuum hypothesis

The existence of a partition of the Cantor set into at most `ℵ₁` closed sets, among them the
singletons of the eventually constant sequences, is expressed by a closed sentence of set theory.
It holds together with the negation of the continuum hypothesis in a countable transitive model of
ZFC. The partition gives one of the unit interval into `ℵ₁` disjoint nonempty closed sets.

So the statement that every locally path connected `T₁` space of cardinality less than the
continuum is a Baire space follows from one consistent hypothesis, the continuum hypothesis, and
its negation follows from another.

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

open Set Cardinal

namespace TopologyByExample.Forcing.ClosedPartition

open CantorTree CichonSyntax PureDelta0 SparseAgreementIn TransitiveModel

/-- The set-theoretic content of `PartitionIn` over a model with named parameters. -/
private def Body : Set ZFSet.{0} → ZFSet.{0} → ZFSet.{0} → ZFSet.{0} → ZFSet.{0} → Prop :=
  fun M w κ C B ↦ ∃ a ∈ M, a = zfNat 2 ∧ ∃ F ∈ M, HasInjectionIn M F κ ∧
    (∀ T ∈ F, T ⊆ B ∧ ∀ s ∈ T, ∀ t ∈ B, t ⊆ s → t ∈ T) ∧
    (∀ S ∈ F, ∀ T ∈ F, S ≠ T → ∃ n ∈ w, ∀ s ∈ S, s ∈ T → ∃ j ∈ n, j ∉ dom s) ∧
    (∀ s ∈ B, ∀ b ∈ a, ∃ T ∈ F, ∀ t ∈ B, t ∈ T ↔
      ∀ p ∈ t, p ∈ s ∨ ∃ i ∈ w, p = ZFSet.pair i b ∧ i ∉ dom s) ∧
    ∀ x ∈ C, ∃ T ∈ F, Branch B x T

private theorem body_def : Expressible Body :=
  PureFormula.ex ((isNat 2 0).toPureFormula.and (PureFormula.ex ((hasInjection_def 0 5).and
    ((ball 0 (isTree_def 3 0)).and
      ((ball 0 (ball 1 ((PureDelta0.eq 1 0).not.imp (bex 8 (ball 2
        ((mem 0 2).imp (bex 1 (PureDelta0.mem_dom 0 1).not))))))).and
      ((ball 2 (ball 2 (bex 2 (ball 5 ((mem 0 1).iff (near_def 10 0 3 2)))))).and
        (ball 3 (bex 1 (branch_def 4 1 0)))))).toPureFormula)))

/-- A closed sentence for the partition of the Cantor set. -/
theorem exists_partition_sentence : ∃ φ : ZFFormula, φ.IsSentence ∧
    ∀ M : Set ZFSet.{0}, ∀ [TransitiveModel M], (Satisfies M φ ↔ PartitionIn M) :=
  closed body_def PartitionIn fun _ ↦
    ⟨fun ⟨_, _, h, h'⟩ ↦ by subst h; exact h', fun h ↦ ⟨_, alphabet_mem, rfl, h⟩⟩

private theorem mem_dom_initial {x : ℕ → Bool} {n i : ℕ} :
    zfNat i ∈ dom (initial x n) ↔ i < n := by
  rw [mem_dom]
  constructor
  · rintro ⟨b, hb⟩
    exact zfNat_mem_iff.mp (pair_mem_restrict.mp hb).2
  · exact fun h ↦ ⟨_, pair_mem_restrict.mpr ⟨pair_mem_iff.mpr rfl, zfNat_mem_iff.mpr h⟩⟩

private theorem pair_mem_initial {x : ℕ → Bool} {n i : ℕ} (h : i < n) :
    ZFSet.pair (zfNat i) (alphabet.enc (x i)) ∈ initial x n :=
  pair_mem_restrict.mpr ⟨pair_mem_iff.mpr rfl, zfNat_mem_iff.mpr h⟩

private theorem isClosed_body (T : ZFSet.{0}) : IsClosed (body T) := by
  have : body T = ⋂ s ∈ {s | s ∈ rndBinSeqs ∧ s ∉ T}, (basic s)ᶜ := by
    ext x
    simp only [mem_iInter, mem_compl_iff, mem_ofPred_eq]
    exact ⟨fun h s hs hx ↦ hs.2 (h s hs.1 hx), fun h s hs hx ↦ by_contra fun hT ↦ h s ⟨hs, hT⟩ hx⟩
  rw [this]
  exact isClosed_biInter fun s hs ↦ (isOpen_basic hs.1).isClosed_compl

private theorem initial_subset (x : ℕ → Bool) (n : ℕ) : initial x n ⊆ cantor.enc x :=
  fun _ hp ↦ (mem_restrict.mp hp).1

/-- The partition of the Cantor set of the universe gives a partition of the unit interval. -/
theorem PartitionIn.interval (h : PartitionIn (Set.univ : Set ZFSet.{0})) :
    IntervalAlephOnePartition := by
  obtain ⟨F, _, hF, _, ha, hs, hx⟩ := h
  rw [hasInjectionIn_univ_iff, card_aleph1In_univ] at hF
  refine OpenProblems.Solutions.ClosedPartition.intervalAlephOnePartition
    (K := body '' (F : Set ZFSet.{0})) ((card_image_zfSet_le body F).trans hF) ?_ ?_ ?_ ?_
  · rintro _ ⟨T, _, rfl⟩
    exact isClosed_body T
  · rintro _ ⟨S, hS, rfl⟩ _ ⟨T, hT, rfl⟩ hne
    refine disjoint_left.mpr fun x hxS hxT ↦ ?_
    obtain ⟨n, hn, h⟩ := ha S hS T hT fun h ↦ hne (congrArg body h)
    obtain ⟨n, rfl⟩ := mem_omega_iff.mp hn
    obtain ⟨j, hj, hj'⟩ := h _ (hxS _ (initial_mem x n) (initial_subset x n))
      (hxT _ (initial_mem x n) (initial_subset x n))
    obtain ⟨j, rfl⟩ := mem_omega_iff.mp (isOrdinal_omega.isTransitive _ hn hj)
    exact hj' (mem_dom_initial.mpr (zfNat_mem_iff.mp hj))
  · rintro x ⟨n, b, hb⟩
    obtain ⟨T, hT, h⟩ := hs _ (initial_mem x n) _ (alphabet.mem b)
    refine ⟨T, hT, Set.ext fun y ↦ ⟨fun hy ↦ funext fun i ↦ ?_, ?_⟩⟩
    · have hi := (h _ (initial_mem y (i + 1))).mp
        (hy _ (initial_mem y (i + 1)) (initial_subset y (i + 1))) _
        (pair_mem_initial (Nat.lt_succ_self i))
      rcases hi with hi | ⟨j, _, he, hj⟩
      · exact (alphabet.inj (pair_mem_iff.mp (initial_subset x n hi))).symm
      · obtain ⟨rfl, heb⟩ := ZFSet.pair_inj.mp he
        rw [alphabet.inj heb, hb i (not_lt.mp fun h ↦ hj (mem_dom_initial.mpr h))]
    · rintro rfl t ht hty
      refine (h t ht).mpr fun p hp ↦ ?_
      obtain ⟨m, _, hf⟩ := mem_finSeqs.mp ht
      obtain ⟨a, _, c, _, rfl⟩ := ZFSet.mem_prod.mp (hf.1 hp)
      have hac := hty hp
      obtain ⟨i, rfl⟩ := mem_omega_iff.mp (ZFSet.pair_mem_prod.mp ((isFunc_cantor y).1 hac)).1
      obtain rfl := pair_mem_iff.mp hac
      by_cases hi : i < n
      · exact Or.inl (pair_mem_initial hi)
      · exact Or.inr ⟨_, zfNat_mem_omega i, by rw [hb i (not_lt.mp hi)],
          fun h ↦ hi (mem_dom_initial.mp h)⟩
  · intro x
    obtain ⟨T, hT, h⟩ := hx _ (cantor.mem x)
    exact ⟨_, ⟨T, hT, rfl⟩, h⟩

/-- The partition of the Cantor set exists in a model of ZFC. -/
def partitionConsistent : ConsistentWithZFC (PartitionIn (Set.univ : Set ZFSet.{0})) where
  sentence := exists_partition_sentence.choose
  isSentence := exists_partition_sentence.choose_spec.1
  faithful := exists_partition_sentence.choose_spec.2 _
  model := let ⟨N, _, h⟩ := exists_model.{0}
    ⟨N, (exists_partition_sentence.choose_spec.2 _).mpr h⟩

/-- The partition of the Cantor set is consistent with the failure of the continuum hypothesis. -/
def partitionNotChConsistent : ConsistentWithZFC
    (PartitionIn (Set.univ : Set ZFSet.{0}) ∧ ¬ continuum.{0} = ℵ₁) :=
  partitionConsistent.and chIndependentOfZFC.consistentNot <|
    let ⟨N, hn, h⟩ := exists_model.{0}
    ⟨N, (exists_partition_sentence.choose_spec.2 _).mpr h,
      fun hc ↦ hn (satisfies_chSentence_iff.mp hc)⟩

/-- Whether every locally path connected `T₁` space of cardinality less than the continuum is a
Baire space is settled in opposite ways by two consistent hypotheses. -/
def smallPathsBaireSplit :
    SplitByConsistentHypotheses OpenProblems.Solutions.SmallPathsBaire.Statement where
  pos := continuum.{0} = ℵ₁
  neg := PartitionIn (Set.univ : Set ZFSet.{0}) ∧ ¬ continuum.{0} = ℵ₁
  posConsistent := chIndependentOfZFC.toConsistentWithZFC
  negConsistent := partitionNotChConsistent
  of_pos := OpenProblems.Solutions.SmallPathsBaire.statement_of_ch
  not_of_neg h := OpenProblems.Solutions.SmallPathsBaire.not_statement h.1.interval h.2

end TopologyByExample.Forcing.ClosedPartition
