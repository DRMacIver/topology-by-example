/-
Copyright (c) 2026 Lucas Wiman. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Lucas Wiman
-/
module

import Mathlib.Topology.Compactification.OnePoint.Basic
import Mathlib.Topology.MetricSpace.Pseudo.Lemmas
public import TopologyByExample.OpenProblems.FrontierMined.Homeomorphisms
public import TopologyByExample.Spaces.RealsContinuumPower
public import TopologyByExample.Spaces.RigidAttachments
public import TopologyByExample.Theorems.Consolidated.Deep
public import TopologyByExample.Theorems.Consolidated.GeneralLayer002
public import TopologyByExample.Theorems.Consolidated.Sweep30
public import TopologyByExample.Theorems.HomeomorphismGroupBoost

/-!
# Consolidated module `TopologyByExample.OpenProblems.Resolved.FrontierMinedHomeomorphismsPart02`

Consolidated from 24 open-problem solution module(s).

This file was consolidated by Antigravity (Google's AI model) working under the direction
of David R. MacIver, who reviews it and is responsible for it.
-/

-- Source: TbeOp5109.lean
section _Consolidated_001

/-!
# TBE-OP-5109: a Hausdorff space with countably infinite homeomorphism group

We prove
`FrontierMined.HomeomorphismGroupsRowMUA3x096NotFiniteHomeomorphismGroupAndCountableHomeH6EBDB2`.
The witness `RigidSquareChain.Chain` is the bi-infinite chain
`(ℤ × RigidSquare) / ((n, ptB) ~ (n + 1, ptA))` formed by gluing copies of the compact connected
rigid Hausdorff space `RigidSquare` end-to-end at two distinct non-attachment base points
`ptA, ptB ∈ range baseIncl`:

* `Chain` is Hausdorff (`T2Space`, hence `T0Space`).
* Integer translations `(n, r) ↦ (n + k, r)` induce autohomeomorphisms `shift k`, giving an
  injection `ℤ ↪ (Chain ≃ₜ Chain)` so `¬FiniteHomeomorphismGroup Chain`.
* The gluing points `gluePt n = [(n, ptB)] = [(n + 1, ptA)]` are precisely the points whose
  complement splits into two disjoint open sets with non-compact closures (`IsBiNoncompactCut`),
  so every autohomeomorphism `h` preserves `glueSet = range gluePt`.
* Removing `glueSet` leaves the pairwise disjoint connected open copies `openCopy n`, so `h`
  permutes them (`h '' openCopy n = openCopy (σ n)`) and maps each closed copy `copy n` onto
  `copy (σ n)`. By rigidity of `RigidSquare`, `h` acts identically on each copy, and matching
  `[(n, ptB)] = [(n + 1, ptA)]` forces `σ (n + 1) = σ n + 1`, hence `h = shift (σ 0)`.
* Thus `shift : ℤ → (Chain ≃ₜ Chain)` is surjective, giving `CountableHomeomorphismGroup Chain`.

This file was written by Gemini (Google DeepMind's AI model, via Antigravity) working
under the direction of Lucas Wiman (lucaswiman).
-/

@[expose] public noncomputable section

namespace TopologyByExample.OpenProblems.Solutions.TbeOp5109

open Set Filter Topology TopologicalSpace Function unitInterval
open TopologyByExample TopologyByExample.OpenProblems
open TopologyByExample.OpenProblems.FrontierMined
open TopologyByExample.RigidDendriteConstruction
open TopologyByExample.RigidAttachmentsConstruction

/-- Shorthand for `RigidSquare`. -/
abbrev RS : Type := RigidSquare

namespace RigidSquareChain

/-! ### 1. Two non-attachment base points in `RigidSquare` -/

private theorem not_countable_unitInterval : ¬Countable I := by
  intro hcnt
  have hcard := Cardinal.mk_Icc_real (zero_lt_one' ℝ)
  have hle : Cardinal.mk (Icc (0 : ℝ) 1) ≤ Cardinal.aleph0 :=
    Cardinal.mk_le_aleph0_iff.2 hcnt
  rw [hcard] at hle
  have hreal : Countable ℝ := Cardinal.mk_le_aleph0_iff.1 (by rwa [Cardinal.mk_real])
  exact not_countable hreal

/-- Existence of two distinct non-attachment base points in `I × I`. -/
theorem exists_two_nonAttach :
    ∃ pA pB : I × I, pA ≠ pB ∧ pA ∉ range squareDenseSeq ∧ pB ∉ range squareDenseSeq := by
  have hnc : ¬Countable (I × I) := fun h ↦
    not_countable_unitInterval (Injective.countable (f := fun t : I ↦ (t, (0 : I)))
      fun _ _ heq ↦ congrArg Prod.fst heq)
  have hcnt : (range squareDenseSeq).Countable := countable_range _
  have hex1 : ∃ pA : I × I, pA ∉ range squareDenseSeq := by
    by_contra hall
    push Not at hall
    have huniv : range squareDenseSeq = univ := eq_univ_of_forall hall
    have : Countable (univ : Set (I × I)) := huniv ▸ hcnt.to_subtype
    exact hnc (Countable.of_equiv _ (Equiv.Set.univ _))
  obtain ⟨pA, hpA⟩ := hex1
  have hex2 : ∃ pB : I × I, pB ∉ insert pA (range squareDenseSeq) := by
    by_contra hall
    push Not at hall
    have huniv : insert pA (range squareDenseSeq) = univ := eq_univ_of_forall hall
    have hcnt' : (insert pA (range squareDenseSeq)).Countable := hcnt.insert pA
    have : Countable (univ : Set (I × I)) := huniv ▸ hcnt'.to_subtype
    exact hnc (Countable.of_equiv _ (Equiv.Set.univ _))
  obtain ⟨pB, hpB⟩ := hex2
  exact ⟨pA, pB, fun h ↦ hpB (Or.inl h.symm), hpA, fun h ↦ hpB (Or.inr h)⟩

/-- First chosen non-attachment base point in `I × I`. -/
def baseA : I × I := exists_two_nonAttach.choose

/-- Second chosen non-attachment base point in `I × I`. -/
def baseB : I × I := exists_two_nonAttach.choose_spec.choose

private theorem baseA_ne_baseB : baseA ≠ baseB :=
  exists_two_nonAttach.choose_spec.choose_spec.1

private theorem baseA_notMem : baseA ∉ range squareDenseSeq :=
  exists_two_nonAttach.choose_spec.choose_spec.2.1

private theorem baseB_notMem : baseB ∉ range squareDenseSeq :=
  exists_two_nonAttach.choose_spec.choose_spec.2.2

/-- First gluing point in `RigidSquare`. -/
def ptA : RS := RigidAttachment.baseIncl baseA

/-- Second gluing point in `RigidSquare`. -/
def ptB : RS := RigidAttachment.baseIncl baseB

private theorem ptA_ne_ptB : ptA ≠ ptB := fun h ↦
  baseA_ne_baseB (congrArg (fun x : RS ↦ x.val.1) h)

/-! ### 2. Connectedness of punctured `I × I` and `RigidSquare` -/

private theorem preconnected_punctured_sq (p : I × I) : IsPreconnected ({p}ᶜ : Set (I × I)) := by
  obtain ⟨a, ha⟩ : ∃ a : I, a ≠ p.1 := exists_ne p.1
  obtain ⟨b, hb⟩ : ∃ b : I, b ≠ p.2 := exists_ne p.2
  let col (x : I) : Set (I × I) := {x} ×ˢ univ
  let row (y : I) : Set (I × I) := univ ×ˢ {y}
  have hcol (x : I) : IsPreconnected (col x) := isPreconnected_singleton.prod isPreconnected_univ
  have hrow (y : I) : IsPreconnected (row y) := isPreconnected_univ.prod isPreconnected_singleton
  have hC {x : I} (hx : x ≠ p.1) : col x ⊆ ({p}ᶜ : Set (I × I)) := by
    rintro z hz rfl
    exact hx (mem_singleton_iff.1 hz.1).symm
  have hR {y : I} (hy : y ≠ p.2) : row y ⊆ ({p}ᶜ : Set (I × I)) := by
    rintro z hz rfl
    exact hy (mem_singleton_iff.1 hz.2).symm
  refine isPreconnected_of_forall (a, b) fun ⟨x, y⟩ hxy ↦ ?_
  by_cases hx : x = p.1
  · have hy : y ≠ p.2 := fun h ↦ hxy (Prod.ext hx h)
    exact ⟨col a ∪ row y, union_subset (hC ha) (hR hy), Or.inl ⟨rfl, trivial⟩,
      Or.inr ⟨trivial, rfl⟩, (hcol a).union (a, y) ⟨rfl, trivial⟩ ⟨trivial, rfl⟩ (hrow y)⟩
  · exact ⟨row b ∪ col x, union_subset (hR hb) (hC hx), Or.inl ⟨trivial, rfl⟩,
      Or.inr ⟨rfl, trivial⟩, (hrow b).union (x, b) ⟨trivial, rfl⟩ ⟨rfl, trivial⟩ (hcol x)⟩

private theorem exists_ne_two_unitInterval (u v : I) : ∃ w : I, w ≠ u ∧ w ≠ v := by
  have hinf : (univ : Set I).Infinite := fun hfin ↦ by
    have : Finite I := Set.finite_univ_iff.1 hfin
    exact not_countable_unitInterval inferInstance
  obtain ⟨w, -, hw⟩ := (hinf.sdiff ((finite_singleton v).insert u)).nonempty
  exact ⟨w, fun h ↦ hw (Or.inl h), fun h ↦ hw (Or.inr h)⟩

private theorem isPreconnected_square_compl_pair :
    IsPreconnected ({baseA, baseB}ᶜ : Set (I × I)) := by
  obtain ⟨x₀, hx₀A, hx₀B⟩ := exists_ne_two_unitInterval baseA.1 baseB.1
  obtain ⟨y₀, hy₀A, hy₀B⟩ := exists_ne_two_unitInterval baseA.2 baseB.2
  let col (x : I) : Set (I × I) := {x} ×ˢ univ
  let row (y : I) : Set (I × I) := univ ×ˢ {y}
  have hcol (x : I) : IsPreconnected (col x) := isPreconnected_singleton.prod isPreconnected_univ
  have hrow (y : I) : IsPreconnected (row y) := isPreconnected_univ.prod isPreconnected_singleton
  have hC {x : I} (hA : x ≠ baseA.1) (hB : x ≠ baseB.1) :
      col x ⊆ ({baseA, baseB}ᶜ : Set (I × I)) := by
    rintro z hz (rfl | rfl)
    · exact hA (mem_singleton_iff.1 hz.1).symm
    · exact hB (mem_singleton_iff.1 hz.1).symm
  have hR {y : I} (hA : y ≠ baseA.2) (hB : y ≠ baseB.2) :
      row y ⊆ ({baseA, baseB}ᶜ : Set (I × I)) := by
    rintro z hz (rfl | rfl)
    · exact hA (mem_singleton_iff.1 hz.2).symm
    · exact hB (mem_singleton_iff.1 hz.2).symm
  let spine : Set (I × I) := col x₀ ∪ row y₀
  have hspine_sub : spine ⊆ ({baseA, baseB}ᶜ : Set (I × I)) :=
    union_subset (hC hx₀A hx₀B) (hR hy₀A hy₀B)
  have hspine_conn : IsPreconnected spine :=
    (hcol x₀).union (x₀, y₀) ⟨rfl, trivial⟩ ⟨trivial, rfl⟩ (hrow y₀)
  refine isPreconnected_of_forall (x₀, y₀) fun ⟨x, y⟩ hxy ↦ ?_
  by_cases hx : x ≠ baseA.1 ∧ x ≠ baseB.1
  · refine ⟨spine ∪ col x, union_subset hspine_sub (hC hx.1 hx.2), Or.inl (Or.inl ⟨rfl, trivial⟩),
      Or.inr ⟨rfl, trivial⟩,
      hspine_conn.union (x, y₀) (Or.inr ⟨trivial, rfl⟩) ⟨rfl, trivial⟩ (hcol x)⟩
  · by_cases hy : y ≠ baseA.2 ∧ y ≠ baseB.2
    · refine ⟨spine ∪ row y, union_subset hspine_sub (hR hy.1 hy.2),
        Or.inl (Or.inl ⟨rfl, trivial⟩), Or.inr ⟨trivial, rfl⟩,
        hspine_conn.union (x₀, y) (Or.inl ⟨rfl, trivial⟩) ⟨trivial, rfl⟩ (hrow y)⟩
    · have hxyA : (x, y) ≠ baseA := fun h ↦ hxy (Or.inl h)
      have hxyB : (x, y) ≠ baseB := fun h ↦ hxy (Or.inr h)
      have hx12 : baseA.1 ≠ baseB.1 := by
        intro heq
        push Not at hx hy
        rcases eq_or_ne x baseA.1 with h1 | h1
        · rcases eq_or_ne y baseA.2 with h2 | h2
          · exact hxyA (Prod.ext h1 h2)
          · exact hxyB (Prod.ext (h1.trans heq) (hy h2))
        · exact h1 ((hx h1).trans heq.symm)
      have hy12 : baseA.2 ≠ baseB.2 := by
        intro heq
        push Not at hx hy
        rcases eq_or_ne x baseA.1 with h1 | h1
        · rcases eq_or_ne y baseA.2 with h2 | h2
          · exact hxyA (Prod.ext h1 h2)
          · exact h2 ((hy h2).trans heq.symm)
        · rcases eq_or_ne y baseA.2 with h2 | h2
          · exact hxyB (Prod.ext (hx h1) (h2.trans heq))
          · exact hxyB (Prod.ext (hx h1) (hy h2))
      let mid : I := ⟨((baseA.1 : ℝ) + (baseB.1 : ℝ)) / 2,
        by linarith [baseA.1.property.1, baseB.1.property.1],
        by linarith [baseA.1.property.2, baseB.1.property.2]⟩
      have hmidA : mid ≠ baseA.1 := fun h ↦ hx12 (Subtype.ext (by
        have := congrArg Subtype.val h; dsimp only [mid] at this; linarith))
      have hmidB : mid ≠ baseB.1 := fun h ↦ hx12 (Subtype.ext (by
        have := congrArg Subtype.val h; dsimp only [mid] at this; linarith))
      let seg : Set I := uIcc x mid
      have hseg_conn : IsPreconnected (seg ×ˢ ({y} : Set I)) :=
        isPreconnected_uIcc.prod isPreconnected_singleton
      have hseg_sub : seg ×ˢ ({y} : Set I) ⊆ ({baseA, baseB}ᶜ : Set (I × I)) := by
        rintro ⟨t, u⟩ ⟨ht, hu⟩ (hEq | hEq)
        · have hu' : u = y := mem_singleton_iff.1 hu
          have hty : y = baseA.2 := hu'.symm.trans (congrArg Prod.snd hEq)
          have htx : t = baseA.1 := congrArg Prod.fst hEq
          have hxB : x = baseB.1 := by
            push Not at hx
            rcases eq_or_ne x baseA.1 with h1 | h1
            · exact absurd (Prod.ext h1 hty) hxyA
            · exact hx h1
          change t ∈ uIcc x mid at ht
          rw [htx, hxB] at ht
          have ht1 : min (baseB.1 : ℝ) (mid : ℝ) ≤ (baseA.1 : ℝ) := ht.1
          have ht2 : (baseA.1 : ℝ) ≤ max (baseB.1 : ℝ) (mid : ℝ) := ht.2
          have hneR : (baseA.1 : ℝ) ≠ (baseB.1 : ℝ) := fun h ↦ hx12 (Subtype.ext h)
          dsimp only [mid] at ht1 ht2
          rcases lt_or_gt_of_ne hneR with hlt | hgt
          · rw [min_eq_right (by linarith)] at ht1; linarith
          · rw [max_eq_right (by linarith)] at ht2; linarith
        · have hu' : u = y := mem_singleton_iff.1 hu
          have hty : y = baseB.2 := hu'.symm.trans (congrArg Prod.snd hEq)
          have htx : t = baseB.1 := congrArg Prod.fst hEq
          have hxA : x = baseA.1 := by
            push Not at hx
            rcases eq_or_ne x baseA.1 with h1 | h1
            · exact h1
            · exact absurd (Prod.ext (hx h1) hty) hxyB
          change t ∈ uIcc x mid at ht
          rw [htx, hxA] at ht
          have ht1 : min (baseA.1 : ℝ) (mid : ℝ) ≤ (baseB.1 : ℝ) := ht.1
          have ht2 : (baseB.1 : ℝ) ≤ max (baseA.1 : ℝ) (mid : ℝ) := ht.2
          have hneR : (baseA.1 : ℝ) ≠ (baseB.1 : ℝ) := fun h ↦ hx12 (Subtype.ext h)
          dsimp only [mid] at ht1 ht2
          rcases lt_or_gt_of_ne hneR with hlt | hgt
          · rw [max_eq_right (by linarith)] at ht2; linarith
          · rw [min_eq_right (by linarith)] at ht1; linarith
      refine ⟨(spine ∪ col mid) ∪ (seg ×ˢ {y}),
        union_subset (union_subset hspine_sub (hC hmidA hmidB)) hseg_sub,
        Or.inl (Or.inl (Or.inl ⟨rfl, trivial⟩)),
        Or.inr ⟨left_mem_uIcc, rfl⟩,
        (hspine_conn.union (mid, y₀) (Or.inr ⟨trivial, rfl⟩)
          (show (mid, y₀) ∈ col mid from ⟨rfl, trivial⟩) (hcol mid)).union
          (mid, y) (Or.inr (show (mid, y) ∈ col mid from ⟨rfl, trivial⟩))
          ⟨right_mem_uIcc, rfl⟩ hseg_conn⟩

private theorem tri_succ' (k : ℕ) : tri (k + 1) = tri k + (k + 1) := by
  unfold tri
  have h1 : 2 ∣ k * (k + 1) := (Nat.even_mul_succ_self k).two_dvd
  have h2 : 2 ∣ (k + 1) * (k + 1 + 1) := (Nat.even_mul_succ_self (k + 1)).two_dvd
  have hmul : (k + 1) * (k + 1 + 1) = k * (k + 1) + 2 * (k + 1) := by ring
  omega

private theorem decodeTriAux_spec' (k n : ℕ) :
    (decodeTriAux k n).2 < (decodeTriAux k n).1 + 1 ∧
      tri (decodeTriAux k n).1 + (decodeTriAux k n).2 = tri k + n := by
  induction n using Nat.strong_induction_on generalizing k with
  | ind n ih =>
    rw [decodeTriAux]
    by_cases h : n < k + 1
    · rw [ite_eq_left h]; exact ⟨h, rfl⟩
    · rw [ite_eq_right h]
      obtain ⟨h1, h2⟩ := ih (n - (k + 1)) (by omega) (k + 1)
      refine ⟨h1, ?_⟩
      rw [h2, tri_succ']; omega

private theorem branchOf_stemEdge' (n : ℕ) : branchOf (stemEdge n) = Nat.pair 0 n := by
  have hsub : stemEdge n - 1 = tri (Nat.pair 0 n) := by
    unfold stemEdge childEdge; simp only [Fin.coe_ofNat_eq_mod, Nat.zero_mod, add_zero,
        add_tsub_cancel_left]
  unfold branchOf
  rw [hsub]
  obtain ⟨h1, h2⟩ := decodeTriAux_spec' 0 (tri (Nat.pair 0 n))
  have htri0 : tri 0 = 0 := rfl
  rw [htri0, Nat.zero_add] at h2
  have hmono : Monotone tri := monotone_nat_of_le_succ fun k ↦ by rw [tri_succ']; omega
  by_contra hne
  rcases lt_or_gt_of_ne hne with hlt | hgt
  · have hle : tri ((decodeTriAux 0 (tri (Nat.pair 0 n))).1 + 1) ≤ tri (Nat.pair 0 n) := hmono hlt
    rw [tri_succ'] at hle; omega
  · have hle : tri (Nat.pair 0 n + 1) ≤ tri (decodeTriAux 0 (tri (Nat.pair 0 n))).1 := hmono hgt
    rw [tri_succ'] at hle; omega

private theorem stemEdge_ne_zero' (n : ℕ) : stemEdge n ≠ 0 := by
  unfold stemEdge childEdge
  omega

private theorem parent_stemEdge' (n : ℕ) : parent (stemEdge n) = 0 := by
  have hne := stemEdge_ne_zero' n
  unfold parent
  simp only [hne, ↓reduceIte, branchOf_stemEdge', branchParent, Nat.unpair_pair]

private theorem stemEdge_injective' : Injective stemEdge := by
  intro m n h
  have h1 : branchOf (stemEdge m) = branchOf (stemEdge n) := congrArg branchOf h
  rw [branchOf_stemEdge', branchOf_stemEdge'] at h1
  have h2 := congrArg (fun k ↦ (Nat.unpair k).2) h1
  simpa only [Nat.unpair_pair] using h2

private theorem isPreconnected_compl_pair_RS : IsPreconnected ({ptA, ptB}ᶜ : Set RS) := by
  have _ : PreconnectedSpace RS := RigidSquare.preconnectedSpace
  have hBconn : IsPreconnected (RigidAttachment.baseIncl '' ({baseA, baseB}ᶜ : Set (I × I)) :
      Set RS) :=
    isPreconnected_square_compl_pair.image _
      RigidAttachment.isClosedEmbedding_baseIncl.continuous.continuousOn
  have hBsub : (RigidAttachment.baseIncl '' ({baseA, baseB}ᶜ : Set (I × I)) : Set RS) ⊆
      ({ptA, ptB}ᶜ : Set RS) := by
    rintro _ ⟨q, hq, rfl⟩ (hEq | hEq)
    · exact hq (Or.inl (congrArg (fun x : RS ↦ x.val.1) hEq))
    · exact hq (Or.inr (congrArg (fun x : RS ↦ x.val.1) hEq))
  have hfiber_contra : ∀ (U V : Set RS), IsOpen U → IsOpen V →
      ({ptA, ptB}ᶜ : Set RS) ⊆ U ∪ V → Disjoint ({ptA, ptB}ᶜ ∩ U) ({ptA, ptB}ᶜ ∩ V) →
      (RigidAttachment.baseIncl '' ({baseA, baseB}ᶜ : Set (I × I)) : Set RS) ⊆ U →
      ∀ x ∈ ({ptA, ptB}ᶜ : Set RS) ∩ V, False := by
    intro U V hUo hVo hcov hdisj hBU x ⟨hxab, hxV⟩
    have hx_not_base : x.val.2 ≠ 0 := by
      intro h0
      have hxB : x ∈ (RigidAttachment.baseIncl '' ({baseA, baseB}ᶜ : Set (I × I)) : Set RS) := by
        refine ⟨x.val.1, ?_, Subtype.ext (Prod.ext rfl h0.symm)⟩
        rintro (h1 | h1)
        · exact hxab (Or.inl (Subtype.ext (Prod.ext h1 h0)))
        · exact hxab (Or.inr (Subtype.ext (Prod.ext h1 h0)))
      exact Set.disjoint_left.1 hdisj ⟨hxab, hBU hxB⟩ ⟨hxab, hxV⟩
    obtain ⟨n, hxn1, _⟩ : ∃ n : ℕ, x.val.1 = squareDenseSeq n ∧ IsSubtreePoint n x.val.2 :=
      x.property.resolve_left hx_not_base
    let Fn : Set RS := {y : RS | y.val.1 = squareDenseSeq n}
    have hFn_cl : IsClosed Fn :=
      isClosed_eq (continuous_fst.comp continuous_subtypeVal) continuous_const
    have hFn_ab : Fn ⊆ ({ptA, ptB}ᶜ : Set RS) := by
      rintro y hy (rfl | rfl)
      · exact baseA_notMem ⟨n, hy.symm⟩
      · exact baseB_notMem ⟨n, hy.symm⟩
    have hbase_mem_Fn : RigidAttachment.baseIncl (squareDenseSeq n) ∈ Fn := rfl
    have hbase_mem_U : RigidAttachment.baseIncl (squareDenseSeq n) ∈ U := by
      apply hBU
      refine ⟨squareDenseSeq n, ?_, rfl⟩
      rintro (h1 | h1)
      · exact baseA_notMem ⟨n, h1⟩
      · exact baseB_notMem ⟨n, h1⟩
    let Wn : Set RS := Fn ∩ V
    have hWn_cl : IsClosed Wn := by
      have heq : Wn = Fn ∩ Uᶜ := by
        ext y
        simp only [Wn, mem_inter_iff, mem_compl_iff]
        constructor
        · rintro ⟨hyF, hyV⟩
          exact ⟨hyF, fun hyU ↦ Set.disjoint_left.1 hdisj ⟨hFn_ab hyF, hyU⟩ ⟨hFn_ab hyF, hyV⟩⟩
        · rintro ⟨hyF, hyU⟩
          exact ⟨hyF, (hcov (hFn_ab hyF)).resolve_left hyU⟩
      rw [heq]
      exact hFn_cl.inter hUo.isClosed_compl
    have hWn_op : IsOpen Wn := by
      refine isOpen_iff_mem_nhds.2 fun y ⟨hy1, hyV⟩ ↦ ?_
      have hy2_ne : y.val.2 ≠ 0 := by
        intro h0
        have hyeq : y = RigidAttachment.baseIncl (squareDenseSeq n) :=
          Subtype.ext (Prod.ext hy1 h0)
        rw [hyeq] at hyV
        exact Set.disjoint_left.1 hdisj ⟨hFn_ab hbase_mem_Fn, hbase_mem_U⟩
          ⟨hFn_ab hbase_mem_Fn, hyV⟩
      obtain ⟨m, hym1, hym2⟩ := y.property.resolve_left hy2_ne
      have hpos_m : (0 : ℝ) < (y.val.2 (stemEdge m) : ℝ) := by
        rcases hym2 with h0 | ⟨_, hpos, _⟩
        · exact (hy2_ne h0).elim
        · exact hpos
      let Om : Set RS := {z : RS | (0 : ℝ) < (z.val.2 (stemEdge m) : ℝ)} ∩ V
      have hOmo : IsOpen Om :=
        (isOpen_lt continuous_const (continuous_subtypeVal.comp
          ((continuous_apply (stemEdge m)).comp
            (continuous_snd.comp continuous_subtypeVal)))).inter hVo
      refine mem_nhds_iff.2 ⟨Om, ?_, hOmo, hpos_m, hyV⟩
      rintro z ⟨hzpos, hzV⟩
      change (0 : ℝ) < (z.val.2 (stemEdge m) : ℝ) at hzpos
      refine ⟨?_, hzV⟩
      have hz2_ne : z.val.2 ≠ 0 := fun h0 ↦ by rw [h0] at hzpos; simp only [Pi.zero_apply,
          Icc.coe_zero, lt_self_iff_false] at hzpos
      obtain ⟨k, hzk1, hzk2⟩ := z.property.resolve_left hz2_ne
      rcases hzk2 with h0 | ⟨_, hpos_k, hd⟩
      · exact (hz2_ne h0).elim
      · have hkm : k = m := by
          by_contra hne
          have hse : stemEdge k ≠ stemEdge m := fun heq ↦ hne (stemEdge_injective' heq)
          have hdisj_sib := hd.2.2 (stemEdge k) (stemEdge m) (stemEdge_ne_zero' k)
            (stemEdge_ne_zero' m) hse ((parent_stemEdge' k).trans (parent_stemEdge' m).symm)
          rw [unshift, Function.update_of_ne (stemEdge_ne_zero' k),
            Function.update_of_ne (stemEdge_ne_zero' m)] at hdisj_sib
          rcases hdisj_sib with h0 | h0 <;> linarith
        change z.val.1 = squareDenseSeq n
        rw [hzk1, hkm, ← hym1, hy1]
    have hWn_clopen : IsClopen Wn := ⟨hWn_cl, hWn_op⟩
    have hWn_ne : Wn ≠ ∅ := Set.ne_empty_iff_nonempty.2 ⟨x, hxn1, hxV⟩
    have hWn_univ : Wn = univ := (isClopen_iff.1 hWn_clopen).resolve_left hWn_ne
    have hmem : RigidAttachment.baseIncl (squareDenseSeq n) ∈ Wn := hWn_univ ▸ mem_univ _
    exact Set.disjoint_left.1 hdisj ⟨hFn_ab hbase_mem_Fn, hbase_mem_U⟩ ⟨hFn_ab hbase_mem_Fn, hmem.2⟩
  intro U V hUo hVo hcov hUne hVne
  by_contra hdisj_emp
  have hdisj : Disjoint ({ptA, ptB}ᶜ ∩ U) ({ptA, ptB}ᶜ ∩ V) := by
    rw [Set.disjoint_iff_inter_eq_empty]
    ext z
    simp only [mem_inter_iff, mem_empty_iff_false, iff_false]
    rintro ⟨⟨hz, hzU⟩, ⟨_, hzV⟩⟩
    exact hdisj_emp ⟨z, hz, hzU, hzV⟩
  have hBU_or_BV :
      (RigidAttachment.baseIncl '' ({baseA, baseB}ᶜ : Set (I × I)) : Set RS) ⊆ U ∨
      (RigidAttachment.baseIncl '' ({baseA, baseB}ᶜ : Set (I × I)) : Set RS) ⊆ V := by
    by_contra hnot
    push Not at hnot
    obtain ⟨a, haB, haU⟩ := not_subset.1 hnot.1
    obtain ⟨b, hbB, hbV⟩ := not_subset.1 hnot.2
    have haV : a ∈ V := (hcov (hBsub haB)).resolve_left haU
    have hbU : b ∈ U := (hcov (hBsub hbB)).resolve_right hbV
    obtain ⟨c, hcB, hcU, hcV⟩ := hBconn U V hUo hVo (hBsub.trans hcov) ⟨b, hbB, hbU⟩ ⟨a, haB, haV⟩
    exact hdisj_emp ⟨c, hBsub hcB, hcU, hcV⟩
  rcases hBU_or_BV with hBU | hBV
  · obtain ⟨x, hx⟩ := hVne
    exact hfiber_contra U V hUo hVo hcov hdisj hBU x hx
  · obtain ⟨x, hx⟩ := hUne
    exact hfiber_contra V U hVo hUo (union_comm U V ▸ hcov) hdisj.symm hBV x hx

private theorem exists_preconnected_pair_avoiding (z : RS) (hzA : z ≠ ptA) (hzB : z ≠ ptB) :
    ∃ S : Set RS, IsPreconnected S ∧ ptA ∈ S ∧ ptB ∈ S ∧ z ∉ S := by
  by_cases hz0 : z.val.2 = 0
  · refine ⟨RigidAttachment.baseIncl '' ({z.val.1}ᶜ : Set (I × I)),
      (preconnected_punctured_sq z.val.1).image _
        RigidAttachment.isClosedEmbedding_baseIncl.continuous.continuousOn, ?_, ?_, ?_⟩
    · refine ⟨baseA, fun h ↦ hzA (Subtype.ext (Prod.ext h.symm hz0)), rfl⟩
    · refine ⟨baseB, fun h ↦ hzB (Subtype.ext (Prod.ext h.symm hz0)), rfl⟩
    · rintro ⟨q, hq, hqz⟩
      exact hq (congrArg (fun w : RS ↦ w.val.1) hqz)
  · refine ⟨range (RigidAttachment.baseIncl (d := squareDenseSeq)),
      isPreconnected_range RigidAttachment.isClosedEmbedding_baseIncl.continuous,
      ⟨baseA, rfl⟩, ⟨baseB, rfl⟩, ?_⟩
    rintro ⟨q, hq⟩
    exact hz0 (congrArg (fun w : RS ↦ w.val.2) hq.symm)

private theorem dense_compl_pair_RS : Dense ({ptA, ptB}ᶜ : Set RS) := by
  have _ : PreconnectedSpace RS := RigidSquare.preconnectedSpace
  have _ : T2Space RS := RigidSquare.t2Space
  rw [dense_iff_inter_open]
  intro U hUo ⟨u, hu⟩
  by_contra hemp
  have hUsub : U ⊆ ({ptA, ptB} : Set RS) := by
    intro x hx
    by_contra hxnot
    exact hemp ⟨x, hx, hxnot⟩
  have hUfin : U.Finite := ((finite_singleton ptB).insert ptA).subset hUsub
  have hUcl : IsClosed U := hUfin.isClosed
  have hUuniv : U = univ :=
    (isClopen_iff.1 ⟨hUcl, hUo⟩).resolve_left (Set.ne_empty_iff_nonempty.2 ⟨u, hu⟩)
  obtain ⟨x₀, hx₀A, hx₀B⟩ := exists_ne_two_unitInterval baseA.1 baseB.1
  have hmem : RigidAttachment.baseIncl (x₀, 0) ∈ ({ptA, ptB} : Set RS) :=
    hUsub (hUuniv ▸ mem_univ _)
  rcases hmem with h | h
  · exact hx₀A (congrArg (fun w : RS ↦ w.val.1.1) h)
  · exact hx₀B (congrArg (fun w : RS ↦ w.val.1.1) h)

/-! ### 3. The bi-infinite quotient chain `Chain` -/

/-- Gluing relation on `ℤ × RS` identifying `(n, ptB)` with `(n + 1, ptA)`. -/
def ChainRel (x y : ℤ × RS) : Prop :=
  x = y ∨ (x.2 = ptB ∧ y.2 = ptA ∧ y.1 = x.1 + 1) ∨ (x.2 = ptA ∧ y.2 = ptB ∧ x.1 = y.1 + 1)

/-- `ChainRel` is an equivalence relation. -/
theorem chainRel_equivalence : Equivalence ChainRel where
  refl _ := Or.inl rfl
  symm := by
    rintro x y (rfl | ⟨h1, h2, h3⟩ | ⟨h1, h2, h3⟩)
    · exact Or.inl rfl
    · exact Or.inr (Or.inr ⟨h2, h1, h3⟩)
    · exact Or.inr (Or.inl ⟨h2, h1, h3⟩)
  trans := by
    rintro ⟨m, r₁⟩ ⟨n, r₂⟩ ⟨k, r₃⟩ h1 h2
    rcases h1 with h1 | ⟨h1b, h1a, h1n⟩ | ⟨h1a, h1b, h1n⟩
    · exact h1 ▸ h2
    · rcases h2 with h2 | ⟨h2b, h2a, h2k⟩ | ⟨h2a, h2b, h2k⟩
      · exact h2 ▸ Or.inr (Or.inl ⟨h1b, h1a, h1n⟩)
      · exact absurd (h1a.symm.trans h2b) ptA_ne_ptB
      · left
        have hmk : m = k := by dsimp only at h1n h2k; omega
        exact Prod.ext hmk (h1b.trans h2b.symm)
    · rcases h2 with h2 | ⟨h2b, h2a, h2k⟩ | ⟨h2a, h2b, h2k⟩
      · exact h2 ▸ Or.inr (Or.inr ⟨h1a, h1b, h1n⟩)
      · left
        have hmk : m = k := by dsimp only at h1n h2k; omega
        exact Prod.ext hmk (h1a.trans h2a.symm)
      · exact absurd (h1b.symm.trans h2a) ptA_ne_ptB.symm

/-- Setoid defining `Chain`. -/
def chainSetoid : Setoid (ℤ × RS) := ⟨ChainRel, chainRel_equivalence⟩

/-- The bi-infinite chain `(ℤ × RigidSquare) / ((n, ptB) ~ (n + 1, ptA))`. -/
abbrev Chain : Type := Quotient chainSetoid

/-- Inclusion of the `n`-th copy of `RigidSquare` into `Chain`. -/
def mk (n : ℤ) (r : RS) : Chain := Quotient.mk chainSetoid (n, r)

/-- The `n`-th gluing point `[(n, ptB)] = [(n + 1, ptA)]`. -/
def gluePt (n : ℤ) : Chain := mk n ptB

/-- The `n`-th closed copy of `RigidSquare` inside `Chain`. -/
def copy (n : ℤ) : Set Chain := range (mk n)

/-- The `n`-th open interior copy `mk n '' {ptA, ptB}ᶜ`. -/
def openCopy (n : ℤ) : Set Chain := mk n '' ({ptA, ptB}ᶜ : Set RS)

/-- The set of all gluing points. -/
def glueSet : Set Chain := range gluePt

private theorem mk_eq_iff {m n : ℤ} {r₁ r₂ : RS} :
    mk m r₁ = mk n r₂ ↔
      (m = n ∧ r₁ = r₂) ∨ (r₁ = ptB ∧ r₂ = ptA ∧ n = m + 1) ∨
      (r₁ = ptA ∧ r₂ = ptB ∧ m = n + 1) := by
  change Quotient.mk chainSetoid (m, r₁) = Quotient.mk chainSetoid (n, r₂) ↔ _
  rw [Quotient.eq]
  change ChainRel (m, r₁) (n, r₂) ↔ _
  simp only [ChainRel, Prod.ext_iff]

private theorem gluePt_eq_succ (n : ℤ) : gluePt n = mk (n + 1) ptA :=
  mk_eq_iff.2 (Or.inr (Or.inl ⟨rfl, rfl, rfl⟩))

private theorem mk_injective (n : ℤ) : Injective (mk n) := by
  intro r₁ r₂ h
  rcases mk_eq_iff.1 h with ⟨_, heq⟩ | ⟨_, _, h1⟩ | ⟨_, _, h1⟩
  · exact heq
  · omega
  · omega

private theorem gluePt_injective : Injective gluePt := by
  intro m n h
  rcases mk_eq_iff.1 h with ⟨hmn, _⟩ | ⟨_, h2, _⟩ | ⟨h1, _, _⟩
  · exact hmn
  · exact absurd h2.symm ptA_ne_ptB
  · exact absurd h1 ptA_ne_ptB.symm

private theorem continuous_mk (n : ℤ) : Continuous (mk n) :=
  continuous_quotient_mk'.comp (continuous_const.prodMk continuous_id)

/-- Characterization of open sets in `Chain` by slices in each copy. -/
private theorem isOpen_iff_slices {W : Set Chain} :
    IsOpen W ↔ ∀ n : ℤ, IsOpen {r : RS | mk n r ∈ W} := by
  rw [isOpen_coinduced]
  constructor
  · intro hW n
    exact hW.preimage (continuous_const.prodMk continuous_id)
  · intro hS
    have heq : Quotient.mk chainSetoid ⁻¹' W =
        ⋃ n : ℤ, ({n} : Set ℤ) ×ˢ {r : RS | mk n r ∈ W} := by
      ext ⟨m, r⟩
      simp only [mem_preimage, mk, mem_iUnion, mem_prod, mem_singleton_iff, mem_ofPred_eq,
          exists_eq_left']
    change IsOpen (Quotient.mk chainSetoid ⁻¹' W)
    rw [heq]
    exact isOpen_iUnion fun n ↦ (isOpen_discrete {n}).prod (hS n)

private theorem isOpen_image_mk {n : ℤ} {U : Set RS} (hUo : IsOpen U)
    (hA : ptA ∉ U) (hB : ptB ∉ U) : IsOpen (mk n '' U) := by
  rw [isOpen_iff_slices]
  intro m
  by_cases hmn : m = n
  · subst hmn
    have heq : {r : RS | mk m r ∈ mk m '' U} = U := by
      ext r
      simp only [mem_ofPred_eq, mem_image]
      exact ⟨fun ⟨s, hs, hms⟩ ↦ (mk_injective m hms) ▸ hs, fun hr ↦ ⟨r, hr, rfl⟩⟩
    rw [heq]; exact hUo
  · have hemp : {r : RS | mk m r ∈ mk n '' U} = ∅ := by
      ext r
      simp only [mem_ofPred_eq, mem_image, mem_empty_iff_false, iff_false]
      rintro ⟨s, hsU, hms⟩
      rcases mk_eq_iff.1 hms with ⟨hnm, _⟩ | ⟨hsB, _, _⟩ | ⟨hsA, _, _⟩
      · exact hmn hnm.symm
      · exact hB (hsB ▸ hsU)
      · exact hA (hsA ▸ hsU)
    rw [hemp]; exact isOpen_empty

private theorem isOpen_openCopy (n : ℤ) : IsOpen (openCopy n) :=
  have _ : T2Space RS := RigidSquare.t2Space
  isOpen_image_mk ((finite_singleton ptB).insert ptA).isClosed.isOpen_compl
    (fun h ↦ h (Or.inl rfl)) (fun h ↦ h (Or.inr rfl))

private theorem isOpen_glueNhd {n : ℤ} {Ub Ua : Set RS} (hUbo : IsOpen Ub) (hUao : IsOpen Ua)
    (hUbB : ptB ∈ Ub) (hUbA : ptA ∉ Ub) (hUaA : ptA ∈ Ua) (hUaB : ptB ∉ Ua) :
    IsOpen (mk n '' Ub ∪ mk (n + 1) '' Ua) := by
  rw [isOpen_iff_slices]
  intro m
  by_cases hm1 : m = n
  · subst hm1
    have heq : {r : RS | mk m r ∈ mk m '' Ub ∪ mk (m + 1) '' Ua} = Ub := by
      ext r
      simp only [mem_ofPred_eq, mem_union, mem_image]
      constructor
      · rintro (⟨s, hs, hms⟩ | ⟨s, hs, hms⟩)
        · exact (mk_injective m hms) ▸ hs
        · rcases mk_eq_iff.1 hms with ⟨h1, _⟩ | ⟨hsB, _, _⟩ | ⟨_, hrB, _⟩
          · omega
          · exact (hUaB (hsB ▸ hs)).elim
          · exact hrB ▸ hUbB
      · intro hr; exact Or.inl ⟨r, hr, rfl⟩
    rw [heq]; exact hUbo
  · by_cases hm2 : m = n + 1
    · subst hm2
      have heq : {r : RS | mk (n + 1) r ∈ mk n '' Ub ∪ mk (n + 1) '' Ua} = Ua := by
        ext r
        simp only [mem_ofPred_eq, mem_union, mem_image]
        constructor
        · rintro (⟨s, hs, hms⟩ | ⟨s, hs, hms⟩)
          · rcases mk_eq_iff.1 hms with ⟨h1, _⟩ | ⟨_, hrA, _⟩ | ⟨hsA, _, _⟩
            · omega
            · exact hrA ▸ hUaA
            · exact (hUbA (hsA ▸ hs)).elim
          · exact (mk_injective (n + 1) hms) ▸ hs
        · intro hr; exact Or.inr ⟨r, hr, rfl⟩
      rw [heq]; exact hUao
    · have hemp : {r : RS | mk m r ∈ mk n '' Ub ∪ mk (n + 1) '' Ua} = ∅ := by
        ext r
        simp only [mem_ofPred_eq, mem_union, mem_image, mem_empty_iff_false, iff_false]
        rintro (⟨s, hs, hms⟩ | ⟨s, hs, hms⟩)
        · rcases mk_eq_iff.1 hms with ⟨h1, _⟩ | ⟨_, _, h1⟩ | ⟨hsA, _, _⟩
          · exact hm1 h1.symm
          · exact hm2 h1
          · exact hUbA (hsA ▸ hs)
        · rcases mk_eq_iff.1 hms with ⟨h1, _⟩ | ⟨hsB, _, _⟩ | ⟨_, _, h1⟩
          · exact hm2 h1.symm
          · exact hUaB (hsB ▸ hs)
          · exact hm1 (by omega)
      rw [hemp]; exact isOpen_empty

private theorem mem_glueSet_iff_not_openCopy (x : Chain) :
    x ∈ glueSet ↔ ∀ n : ℤ, x ∉ openCopy n := by
  induction x using Quotient.inductionOn with
  | h p =>
    rcases p with ⟨m, r⟩
    change mk m r ∈ glueSet ↔ ∀ n : ℤ, mk m r ∉ openCopy n
    constructor
    · rintro ⟨k, hk⟩ n ⟨s, hs, hns⟩
      have heq : mk k ptB = mk n s := hk.trans hns.symm
      rcases mk_eq_iff.1 heq with ⟨_, hBs⟩ | ⟨_, hAs, _⟩ | ⟨hBA, _, _⟩
      · exact hs (Or.inr hBs.symm)
      · exact hs (Or.inl hAs)
      · exact ptA_ne_ptB hBA.symm
    · intro hall
      by_cases hrA : r = ptA
      · subst hrA
        refine ⟨m - 1, ?_⟩
        rw [gluePt_eq_succ]
        have : m - 1 + 1 = m := by omega
        rw [this]
      · by_cases hrB : r = ptB
        · subst hrB; exact ⟨m, rfl⟩
        · exact (hall m ⟨r, fun h ↦ h.elim hrA hrB, rfl⟩).elim

private theorem openCopy_disjoint {m n : ℤ} (hmn : m ≠ n) :
    Disjoint (openCopy m) (openCopy n) := by
  rw [Set.disjoint_left]
  rintro x ⟨r₁, hr₁, rfl⟩ ⟨r₂, hr₂, h2⟩
  rcases mk_eq_iff.1 h2 with ⟨hnm, _⟩ | ⟨hB, _, _⟩ | ⟨hA, _, _⟩
  · exact hmn hnm.symm
  · exact hr₂ (Or.inr hB)
  · exact hr₂ (Or.inl hA)

/-- `Chain` is Hausdorff. -/
instance : T2Space Chain := by
  have _ : T2Space RS := RigidSquare.t2Space
  refine t2Space_iff_disjoint_nhds.2 fun x y hxy ↦ ?_
  by_cases hx : x ∈ glueSet
  · obtain ⟨m, rfl⟩ := hx
    by_cases hy : y ∈ glueSet
    · obtain ⟨n, rfl⟩ := hy
      have hmn : m ≠ n := fun h ↦ hxy (h ▸ rfl)
      obtain ⟨OA, OB, hOAo, hOBo, hA, hB, hAB⟩ := t2_separation ptA_ne_ptB
      have hAnotB : ptA ∉ OB := fun h ↦ Set.disjoint_left.1 hAB hA h
      have hBnotA : ptB ∉ OA := fun h ↦ Set.disjoint_left.1 hAB h hB
      let Nm : Set Chain := mk m '' OB ∪ mk (m + 1) '' OA
      let Nn : Set Chain := mk n '' OB ∪ mk (n + 1) '' OA
      have hNmo : IsOpen Nm := isOpen_glueNhd hOBo hOAo hB hAnotB hA hBnotA
      have hNno : IsOpen Nn := isOpen_glueNhd hOBo hOAo hB hAnotB hA hBnotA
      have hdisj : Disjoint Nm Nn := by
        rw [Set.disjoint_left]
        rintro z (⟨b₁, hb₁, rfl⟩ | ⟨a₁, ha₁, rfl⟩) (⟨b₂, hb₂, h2⟩ | ⟨a₂, ha₂, h2⟩)
        · rcases mk_eq_iff.1 h2 with ⟨hnm, _⟩ | ⟨h2B, h1A, _⟩ | ⟨h2A, _, _⟩
          · exact hmn hnm.symm
          · exact hAnotB (h1A ▸ hb₁)
          · exact hAnotB (h2A ▸ hb₂)
        · rcases mk_eq_iff.1 h2 with ⟨_, h21⟩ | ⟨h2B, _, _⟩ | ⟨_, _, h1⟩
          · exact Set.disjoint_left.1 hAB ha₂ (h21 ▸ hb₁)
          · exact hBnotA (h2B ▸ ha₂)
          · exact hmn (by omega)
        · rcases mk_eq_iff.1 h2 with ⟨_, h21⟩ | ⟨_, _, h1⟩ | ⟨h2A, _, _⟩
          · exact Set.disjoint_left.1 hAB ha₁ (h21.symm ▸ hb₂)
          · exact hmn (by omega)
          · exact hAnotB (h2A ▸ hb₂)
        · rcases mk_eq_iff.1 h2 with ⟨h1, _⟩ | ⟨h2B, _, _⟩ | ⟨_, h1B, _⟩
          · exact hmn (by omega)
          · exact hBnotA (h2B ▸ ha₂)
          · exact hBnotA (h1B ▸ ha₁)
      exact Filter.disjoint_of_disjoint_of_mem hdisj
        (hNmo.mem_nhds (Or.inl ⟨ptB, hB, rfl⟩)) (hNno.mem_nhds (Or.inl ⟨ptB, hB, rfl⟩))
    · have hynot : ∃ n : ℤ, y ∈ openCopy n := by
        by_contra hall; push Not at hall
        exact hy ((mem_glueSet_iff_not_openCopy y).2 hall)
      obtain ⟨n, r, hrab, rfl⟩ := hynot
      have hrA : r ≠ ptA := fun h ↦ hrab (Or.inl h)
      have hrB : r ≠ ptB := fun h ↦ hrab (Or.inr h)
      obtain ⟨O1, O2, hO1o, hO2o, hA1, hB2, h12⟩ := t2_separation ptA_ne_ptB
      obtain ⟨OA', Or1, hOA'o, hOr1o, hA', hr1, hAr⟩ := t2_separation hrA.symm
      obtain ⟨OB', Or2, hOB'o, hOr2o, hB', hr2, hBr⟩ := t2_separation hrB.symm
      let OA := O1 ∩ OA'
      let OB := O2 ∩ OB'
      let O_r := Or1 ∩ Or2
      have hOAo : IsOpen OA := hO1o.inter hOA'o
      have hOBo : IsOpen OB := hO2o.inter hOB'o
      have hOro : IsOpen O_r := hOr1o.inter hOr2o
      have hAnotB : ptA ∉ OB := fun h ↦ Set.disjoint_left.1 h12 hA1 h.1
      have hBnotA : ptB ∉ OA := fun h ↦ Set.disjoint_left.1 h12 h.1 hB2
      have hAnotr : ptA ∉ O_r := fun h ↦ Set.disjoint_left.1 hAr hA' h.1
      have hBnotr : ptB ∉ O_r := fun h ↦ Set.disjoint_left.1 hBr hB' h.2
      let Nm := mk m '' OB ∪ mk (m + 1) '' OA
      let Nr := mk n '' O_r
      have hNmo : IsOpen Nm := isOpen_glueNhd hOBo hOAo ⟨hB2, hB'⟩ hAnotB ⟨hA1, hA'⟩ hBnotA
      have hNro : IsOpen Nr := isOpen_image_mk hOro hAnotr hBnotr
      have hdisj : Disjoint Nm Nr := by
        rw [Set.disjoint_left]
        rintro z (⟨b, hb, rfl⟩ | ⟨a, ha, rfl⟩) ⟨s, hs, h2⟩
        · rcases mk_eq_iff.1 h2 with ⟨_, hsb⟩ | ⟨hsB, _, _⟩ | ⟨hsA, _, _⟩
          · exact Set.disjoint_left.1 hBr hb.2 (hsb ▸ hs.2)
          · exact hBnotr (hsB ▸ hs)
          · exact hAnotr (hsA ▸ hs)
        · rcases mk_eq_iff.1 h2 with ⟨_, hsa⟩ | ⟨hsB, _, _⟩ | ⟨hsA, _, _⟩
          · exact Set.disjoint_left.1 hAr ha.2 (hsa ▸ hs.1)
          · exact hBnotr (hsB ▸ hs)
          · exact hAnotr (hsA ▸ hs)
      exact Filter.disjoint_of_disjoint_of_mem hdisj
        (hNmo.mem_nhds (Or.inl ⟨ptB, ⟨hB2, hB'⟩, rfl⟩)) (hNro.mem_nhds ⟨r, ⟨hr1, hr2⟩, rfl⟩)
  · have hxnot : ∃ m : ℤ, x ∈ openCopy m := by
      by_contra hall; push Not at hall
      exact hx ((mem_glueSet_iff_not_openCopy x).2 hall)
    obtain ⟨m, r₁, hr₁ab, rfl⟩ := hxnot
    by_cases hy : y ∈ glueSet
    · obtain ⟨n, rfl⟩ := hy
      have hrA : r₁ ≠ ptA := fun h ↦ hr₁ab (Or.inl h)
      have hrB : r₁ ≠ ptB := fun h ↦ hr₁ab (Or.inr h)
      obtain ⟨O1, O2, hO1o, hO2o, hA1, hB2, h12⟩ := t2_separation ptA_ne_ptB
      obtain ⟨OA', Or1, hOA'o, hOr1o, hA', hr1, hAr⟩ := t2_separation hrA.symm
      obtain ⟨OB', Or2, hOB'o, hOr2o, hB', hr2, hBr⟩ := t2_separation hrB.symm
      let OA := O1 ∩ OA'
      let OB := O2 ∩ OB'
      let O_r := Or1 ∩ Or2
      have hOAo : IsOpen OA := hO1o.inter hOA'o
      have hOBo : IsOpen OB := hO2o.inter hOB'o
      have hOro : IsOpen O_r := hOr1o.inter hOr2o
      have hAnotB : ptA ∉ OB := fun h ↦ Set.disjoint_left.1 h12 hA1 h.1
      have hBnotA : ptB ∉ OA := fun h ↦ Set.disjoint_left.1 h12 h.1 hB2
      have hAnotr : ptA ∉ O_r := fun h ↦ Set.disjoint_left.1 hAr hA' h.1
      have hBnotr : ptB ∉ O_r := fun h ↦ Set.disjoint_left.1 hBr hB' h.2
      let Nr := mk m '' O_r
      let Nn := mk n '' OB ∪ mk (n + 1) '' OA
      have hNro : IsOpen Nr := isOpen_image_mk hOro hAnotr hBnotr
      have hNno : IsOpen Nn := isOpen_glueNhd hOBo hOAo ⟨hB2, hB'⟩ hAnotB ⟨hA1, hA'⟩ hBnotA
      have hdisj : Disjoint Nr Nn := by
        rw [Set.disjoint_left]
        rintro z ⟨s, hs, rfl⟩ (⟨b, hb, h2⟩ | ⟨a, ha, h2⟩)
        · rcases mk_eq_iff.1 h2 with ⟨_, hbs⟩ | ⟨_, hsA, _⟩ | ⟨_, hsB, _⟩
          · exact Set.disjoint_left.1 hBr hb.2 (hbs.symm ▸ hs.2)
          · exact hAnotr (hsA ▸ hs)
          · exact hBnotr (hsB ▸ hs)
        · rcases mk_eq_iff.1 h2 with ⟨_, has⟩ | ⟨_, hsA, _⟩ | ⟨_, hsB, _⟩
          · exact Set.disjoint_left.1 hAr ha.2 (has.symm ▸ hs.1)
          · exact hAnotr (hsA ▸ hs)
          · exact hBnotr (hsB ▸ hs)
      exact Filter.disjoint_of_disjoint_of_mem hdisj
        (hNro.mem_nhds ⟨r₁, ⟨hr1, hr2⟩, rfl⟩) (hNno.mem_nhds (Or.inl ⟨ptB, ⟨hB2, hB'⟩, rfl⟩))
    · have hynot : ∃ n : ℤ, y ∈ openCopy n := by
        by_contra hall; push Not at hall
        exact hy ((mem_glueSet_iff_not_openCopy y).2 hall)
      obtain ⟨n, r₂, hr₂ab, rfl⟩ := hynot
      by_cases hmn : m = n
      · subst hmn
        have hr12 : r₁ ≠ r₂ := fun h ↦ hxy (h ▸ rfl)
        obtain ⟨U, V, hUo, hVo, hr1U, hr2V, hUV⟩ := t2_separation hr12
        let U' := U ∩ ({ptA, ptB}ᶜ : Set RS)
        let V' := V ∩ ({ptA, ptB}ᶜ : Set RS)
        have hclo : IsOpen ({ptA, ptB}ᶜ : Set RS) :=
          ((finite_singleton ptB).insert ptA).isClosed.isOpen_compl
        have hU'o : IsOpen (mk m '' U') := isOpen_image_mk (hUo.inter hclo)
          (fun h ↦ h.2 (Or.inl rfl)) (fun h ↦ h.2 (Or.inr rfl))
        have hV'o : IsOpen (mk m '' V') := isOpen_image_mk (hVo.inter hclo)
          (fun h ↦ h.2 (Or.inl rfl)) (fun h ↦ h.2 (Or.inr rfl))
        have hdisj : Disjoint (mk m '' U') (mk m '' V') := by
          rw [Set.disjoint_left]
          rintro _ ⟨a, ha, rfl⟩ ⟨b, hb, hba⟩
          exact Set.disjoint_left.1 hUV ha.1 ((mk_injective m hba) ▸ hb.1)
        exact Filter.disjoint_of_disjoint_of_mem hdisj
          (hU'o.mem_nhds ⟨r₁, ⟨hr1U, hr₁ab⟩, rfl⟩) (hV'o.mem_nhds ⟨r₂, ⟨hr2V, hr₂ab⟩, rfl⟩)
      · exact Filter.disjoint_of_disjoint_of_mem (openCopy_disjoint hmn)
          ((isOpen_openCopy m).mem_nhds ⟨r₁, hr₁ab, rfl⟩)
          ((isOpen_openCopy n).mem_nhds ⟨r₂, hr₂ab, rfl⟩)

private theorem isClosedEmbedding_mk (n : ℤ) : Topology.IsClosedEmbedding (mk n) := by
  have _ : CompactSpace RS := RigidSquare.compactSpace
  exact (continuous_mk n).isClosedEmbedding (mk_injective n)

private theorem isCompact_copy (n : ℤ) : IsCompact (copy n) := by
  have _ : CompactSpace RS := RigidSquare.compactSpace
  exact isCompact_range (continuous_mk n)

private theorem isClosed_copy (n : ℤ) : IsClosed (copy n) :=
  (isClosedEmbedding_mk n).isClosed_range

/-! ### 4. Integer shifts `shift : ℤ → (Chain ≃ₜ Chain)` -/

/-- Translation by `k : ℤ` along `Chain`. -/
def shiftFun (k : ℤ) : Chain → Chain :=
  Quotient.lift (fun p : ℤ × RS ↦ mk (p.1 + k) p.2) (by
    rintro ⟨m, r₁⟩ ⟨n, r₂⟩ h
    rcases h with h | ⟨h1, h2, h3⟩ | ⟨h1, h2, h3⟩
    · exact congrArg (fun p : ℤ × RS ↦ mk (p.1 + k) p.2) h
    · exact mk_eq_iff.2 (Or.inr (Or.inl ⟨h1, h2, by dsimp only at h3 ⊢; omega⟩))
    · exact mk_eq_iff.2 (Or.inr (Or.inr ⟨h1, h2, by dsimp only at h3 ⊢; omega⟩)))

private theorem shiftFun_mk (k n : ℤ) (r : RS) : shiftFun k (mk n r) = mk (n + k) r := rfl

/-- `shiftFun k` is continuous. -/
theorem continuous_shiftFun (k : ℤ) : Continuous (shiftFun k) :=
  continuous_quot_lift _ (continuous_quotient_mk'.comp
    (((continuous_fst.add continuous_const) : Continuous (fun p : ℤ × RS ↦ p.1 + k)).prodMk
      continuous_snd))

/-- Integer shift autohomeomorphism `[(n, r)] ↦ [(n + k, r)]`. -/
def shift (k : ℤ) : Chain ≃ₜ Chain where
  toEquiv :=
    { toFun := shiftFun k
      invFun := shiftFun (-k)
      left_inv := fun x ↦ by
        induction x using Quotient.inductionOn with
        | h p =>
          change mk (p.1 + k + -k) p.2 = mk p.1 p.2
          have : p.1 + k + -k = p.1 := by omega
          rw [this]
      right_inv := fun x ↦ by
        induction x using Quotient.inductionOn with
        | h p =>
          change mk (p.1 + -k + k) p.2 = mk p.1 p.2
          have : p.1 + -k + k = p.1 := by omega
          rw [this] }
  continuous_toFun := continuous_shiftFun k
  continuous_invFun := continuous_shiftFun (-k)

private theorem shift_injective : Injective shift := by
  intro k₁ k₂ h
  have h0 := congrArg (fun f : Chain ≃ₜ Chain ↦ f (gluePt 0)) h
  change gluePt (0 + k₁) = gluePt (0 + k₂) at h0
  have := gluePt_injective h0
  omega

/-- `Chain` does not have a finite homeomorphism group. -/
theorem not_finiteHomeo : ¬FiniteHomeomorphismGroup Chain := by
  intro hfin
  have := hfin.out
  exact not_finite_iff_infinite.2 (inferInstance : Infinite ℤ)
    (Finite.of_injective shift shift_injective)

/-! ### 5. Topological characterization of `glueSet` via `IsBiNoncompactCut` -/

/-- A point `z` separates `Chain` into two disjoint open sets with non-compact closures. -/
def IsBiNoncompactCut (z : Chain) : Prop :=
  ∃ U V : Set Chain, IsOpen U ∧ IsOpen V ∧ Disjoint U V ∧ U ∪ V = {z}ᶜ ∧
    ¬IsCompact (closure U) ∧ ¬IsCompact (closure V)

private theorem isBiNoncompactCut_map (h : Chain ≃ₜ Chain) (z : Chain) :
    IsBiNoncompactCut (h z) ↔ IsBiNoncompactCut z := by
  have hfwd : ∀ (k : Chain ≃ₜ Chain) (w : Chain),
      IsBiNoncompactCut w → IsBiNoncompactCut (k w) := by
    rintro k w ⟨U, V, hUo, hVo, hdisj, hcov, hUc, hVc⟩
    refine ⟨k '' U, k '' V, k.isOpenMap U hUo, k.isOpenMap V hVo,
      Set.disjoint_image_of_injective k.injective hdisj, ?_, ?_, ?_⟩
    · rw [← image_union, hcov, Set.image_compl_eq k.bijective, image_singleton]
    · intro hc
      rw [← k.image_closure] at hc
      exact hUc (k.isCompact_image.1 hc)
    · intro hc
      rw [← k.image_closure] at hc
      exact hVc (k.isCompact_image.1 hc)
  exact ⟨fun hz ↦ by simpa only [Homeomorph.symm_apply_apply] using hfwd h.symm (h z) hz, hfwd h z⟩

private theorem isClosed_glueSet : IsClosed glueSet := by
  rw [← isOpen_compl_iff]
  have heq : glueSetᶜ = ⋃ n : ℤ, openCopy n := by
    ext x
    simp only [mem_compl_iff, mem_glueSet_iff_not_openCopy, mem_iUnion]
    push Not
    rfl
  rw [heq]
  exact isOpen_iUnion isOpen_openCopy

private theorem not_isCompact_of_infinite_gluePts {K : Set Chain}
    (hinf : {m : ℤ | gluePt m ∈ K}.Infinite) : ¬IsCompact K := by
  have _ : T2Space RS := RigidSquare.t2Space
  intro hKc
  obtain ⟨OA, OB, hOAo, hOBo, hA, hB, hAB⟩ := t2_separation ptA_ne_ptB
  have hAnotB : ptA ∉ OB := fun h ↦ Set.disjoint_left.1 hAB hA h
  have hBnotA : ptB ∉ OA := fun h ↦ Set.disjoint_left.1 hAB h hB
  let U : Option ℤ → Set Chain := fun o ↦
    match o with
    | none => glueSetᶜ
    | some n => mk n '' OB ∪ mk (n + 1) '' OA
  have hUo : ∀ o, IsOpen (U o) := fun o ↦ by
    cases o with
    | none => exact isClosed_glueSet.isOpen_compl
    | some n => exact isOpen_glueNhd hOBo hOAo hB hAnotB hA hBnotA
  have hcov : K ⊆ ⋃ o : Option ℤ, U o := fun x _ ↦ by
    by_cases hx : x ∈ glueSet
    · obtain ⟨n, rfl⟩ := hx
      exact mem_iUnion.2 ⟨some n, Or.inl ⟨ptB, hB, rfl⟩⟩
    · exact mem_iUnion.2 ⟨none, hx⟩
  obtain ⟨t, ht⟩ := hKc.elim_finite_subcover U hUo hcov
  let F : Set ℤ := {m : ℤ | some m ∈ t}
  have hFfin : F.Finite := by
    have hsub : F ⊆ (fun o : Option ℤ ↦ o.getD 0) '' (t : Set (Option ℤ)) := by
      intro m hm
      exact ⟨some m, hm, rfl⟩
    exact (t.finite_toSet.image _).subset hsub
  obtain ⟨m, hmK, hmF⟩ := (hinf.sdiff hFfin).nonempty
  obtain ⟨o, hot, hmo⟩ := mem_iUnion₂.1 (ht hmK)
  cases o with
  | none => exact hmo ⟨m, rfl⟩
  | some n =>
    have hmn : m = n := by
      rcases hmo with ⟨b, hb, h2⟩ | ⟨a, ha, h2⟩
      · rcases mk_eq_iff.1 h2 with ⟨hnm, _⟩ | ⟨_, hBA, _⟩ | ⟨hbA, _, _⟩
        · exact hnm.symm
        · exact absurd hBA.symm ptA_ne_ptB
        · exact (hAnotB (hbA ▸ hb)).elim
      · rcases mk_eq_iff.1 h2 with ⟨_, hAB'⟩ | ⟨haB, _, _⟩ | ⟨_, _, h1⟩
        · exact (hBnotA (hAB' ▸ ha)).elim
        · exact (hBnotA (haB ▸ ha)).elim
        · omega
    exact hmF (hmn ▸ hot)

/-- Every gluing point satisfies `IsBiNoncompactCut`. -/
private theorem isBiNoncompactCut_gluePt (n : ℤ) : IsBiNoncompactCut (gluePt n) := by
  have _ : T2Space RS := RigidSquare.t2Space
  let L : Set Chain := (⋃ m ≤ n, copy m) \ {gluePt n}
  let Rset : Set Chain := (⋃ m ≥ n + 1, copy m) \ {gluePt n}
  have hLo : IsOpen L := by
    rw [isOpen_iff_slices]
    intro k
    by_cases hk : k < n
    · have heq : {r : RS | mk k r ∈ L} = univ := by
        ext r
        simp only [L, mem_ofPred_eq, Set.mem_sdiff, mem_iUnion, mem_singleton_iff, mem_univ,
          iff_true]
        refine ⟨⟨k, hk.le, r, rfl⟩, fun h ↦ ?_⟩
        rcases mk_eq_iff.1 h with ⟨hkn, _⟩ | ⟨_, hBA, _⟩ | ⟨_, _, hkn⟩
        · omega
        · exact ptA_ne_ptB hBA.symm
        · omega
      rw [heq]; exact isOpen_univ
    · by_cases hkeq : k = n
      · subst hkeq
        have heq : {r : RS | mk k r ∈ L} = ({ptB}ᶜ : Set RS) := by
          ext r
          simp only [L, mem_ofPred_eq, Set.mem_sdiff, mem_iUnion, mem_singleton_iff, mem_compl_iff]
          constructor
          · rintro ⟨_, hne⟩ rfl; exact hne rfl
          · intro hne
            exact ⟨⟨k, le_rfl, r, rfl⟩, fun h ↦ hne (mk_injective k h)⟩
        rw [heq]; exact isClosed_singleton.isOpen_compl
      · have hkgt : n + 1 ≤ k := by omega
        have hemp : {r : RS | mk k r ∈ L} = ∅ := by
          ext r
          simp only [L, mem_ofPred_eq, Set.mem_sdiff, mem_iUnion, mem_singleton_iff,
            mem_empty_iff_false, iff_false, not_and, not_not]
          rintro ⟨m, hmn, s, hms⟩
          rcases mk_eq_iff.1 hms with ⟨hmk, _⟩ | ⟨hsB, _, hmk⟩ | ⟨_, _, hmk⟩
          · omega
          · have hmn' : m = n := by omega
            subst hmn' hsB
            exact hms.symm
          · omega
        rw [hemp]; exact isOpen_empty
  have hRo : IsOpen Rset := by
    rw [isOpen_iff_slices]
    intro k
    by_cases hk : n + 1 < k
    · have heq : {r : RS | mk k r ∈ Rset} = univ := by
        ext r
        simp only [Rset, mem_ofPred_eq, Set.mem_sdiff, mem_iUnion, mem_singleton_iff, mem_univ,
          iff_true]
        refine ⟨⟨k, hk.le, r, rfl⟩, fun h ↦ ?_⟩
        rcases mk_eq_iff.1 h with ⟨hkn, _⟩ | ⟨_, hBA, _⟩ | ⟨_, _, hkn⟩
        · omega
        · exact ptA_ne_ptB hBA.symm
        · omega
      rw [heq]; exact isOpen_univ
    · by_cases hkeq : k = n + 1
      · subst hkeq
        have heq : {r : RS | mk (n + 1) r ∈ Rset} = ({ptA}ᶜ : Set RS) := by
          ext r
          simp only [Rset, mem_ofPred_eq, Set.mem_sdiff, mem_iUnion, mem_singleton_iff,
            mem_compl_iff]
          constructor
          · rintro ⟨_, hne⟩ rfl; exact hne (gluePt_eq_succ n).symm
          · intro hne
            refine ⟨⟨n + 1, le_rfl, r, rfl⟩, fun h ↦ hne ?_⟩
            rw [gluePt_eq_succ] at h
            exact mk_injective (n + 1) h
        rw [heq]; exact isClosed_singleton.isOpen_compl
      · have hklt : k ≤ n := by omega
        have hemp : {r : RS | mk k r ∈ Rset} = ∅ := by
          ext r
          simp only [Rset, mem_ofPred_eq, Set.mem_sdiff, mem_iUnion, mem_singleton_iff,
            mem_empty_iff_false, iff_false, not_and, not_not]
          rintro ⟨m, hmn, s, hms⟩
          rcases mk_eq_iff.1 hms with ⟨hmk, _⟩ | ⟨_, _, hmk⟩ | ⟨hsA, _, hmk⟩
          · omega
          · omega
          · have hmn' : m = n + 1 := by omega
            subst hmn' hsA
            exact hms.symm.trans (gluePt_eq_succ n).symm
        rw [hemp]; exact isOpen_empty
  have hdisj : Disjoint L Rset := by
    rw [Set.disjoint_left]
    rintro x ⟨hxL, hxne⟩ ⟨hxR, _⟩
    obtain ⟨m, hmn, r₁, rfl⟩ := mem_iUnion₂.1 hxL
    obtain ⟨k, hkn, r₂, hk⟩ := mem_iUnion₂.1 hxR
    rcases mk_eq_iff.1 hk with ⟨hkm, _⟩ | ⟨_, _, hkm⟩ | ⟨hr2A, _, hkm⟩
    · omega
    · omega
    · have hmn' : m = n := by omega
      have hkn' : k = n + 1 := by omega
      subst hmn' hkn' hr2A
      exact hxne (hk.symm.trans (gluePt_eq_succ m).symm)
  have hcov : L ∪ Rset = ({gluePt n}ᶜ : Set Chain) := by
    ext x
    induction x using Quotient.inductionOn with
    | h p =>
      rcases p with ⟨m, r⟩
      simp only [L, Rset, mem_union, Set.mem_sdiff, mem_iUnion, mem_singleton_iff, mem_compl_iff]
      constructor
      · rintro (⟨_, hne⟩ | ⟨_, hne⟩) <;> exact hne
      · intro hne
        by_cases hm : m ≤ n
        · exact Or.inl ⟨⟨m, hm, r, rfl⟩, hne⟩
        · exact Or.inr ⟨⟨m, by omega, r, rfl⟩, hne⟩
  have hL_nc : ¬IsCompact (closure L) := by
    apply not_isCompact_of_infinite_gluePts
    have hsub : range (fun k : ℕ ↦ n - 1 - (k : ℤ)) ⊆ {m : ℤ | gluePt m ∈ closure L} := by
      rintro _ ⟨k, rfl⟩
      apply subset_closure
      refine ⟨mem_iUnion₂.2 ⟨n - 1 - (k : ℤ), by omega, ptB, rfl⟩, fun h ↦ ?_⟩
      have h1 : n - 1 - (k : ℤ) = n := gluePt_injective h
      omega
    exact (Set.infinite_range_of_injective fun a b hab ↦ by omega).mono hsub
  have hR_nc : ¬IsCompact (closure Rset) := by
    apply not_isCompact_of_infinite_gluePts
    have hsub : range (fun k : ℕ ↦ n + 1 + (k : ℤ)) ⊆ {m : ℤ | gluePt m ∈ closure Rset} := by
      rintro _ ⟨k, rfl⟩
      apply subset_closure
      refine ⟨mem_iUnion₂.2 ⟨n + 1 + (k : ℤ), by omega, ptB, rfl⟩, fun h ↦ ?_⟩
      have h1 : n + 1 + (k : ℤ) = n := gluePt_injective h
      omega
    exact (Set.infinite_range_of_injective fun a b hab ↦ by omega).mono hsub
  exact ⟨L, Rset, hLo, hRo, hdisj, hcov, hL_nc, hR_nc⟩

private theorem isPreconnected_copy (n : ℤ) : IsPreconnected (copy n) := by
  have _ : PreconnectedSpace RS := RigidSquare.preconnectedSpace
  exact isPreconnected_range (continuous_mk n)

private theorem isPreconnected_tail_left (n₀ : ℤ) :
    IsPreconnected (⋃ m < n₀, copy m) := by
  refine isPreconnected_of_forall (gluePt (n₀ - 1)) fun x hx ↦ ?_
  obtain ⟨m, hm, r, rfl⟩ := mem_iUnion₂.1 hx
  have hnat : ∀ d : ℕ, IsPreconnected (⋃ k : ℤ, ⋃ (_ : n₀ - 1 - d ≤ k ∧ k ≤ n₀ - 1), copy k) := by
    intro d
    induction d with
    | zero =>
      have heq : (⋃ k : ℤ, ⋃ (_ : n₀ - 1 - (0 : ℕ) ≤ k ∧ k ≤ n₀ - 1), copy k) = copy (n₀ - 1) := by
        ext z; simp only [Nat.cast_zero, sub_zero, mem_iUnion]
        exact ⟨fun ⟨k, ⟨h1, h2⟩, hk⟩ ↦ (by omega : k = n₀ - 1) ▸ hk,
          fun hz ↦ ⟨n₀ - 1, ⟨le_rfl, le_rfl⟩, hz⟩⟩
      rw [heq]; exact isPreconnected_copy (n₀ - 1)
    | succ d ih =>
      have heq : (⋃ k : ℤ, ⋃ (_ : n₀ - 1 - (d + 1 : ℕ) ≤ k ∧ k ≤ n₀ - 1), copy k) =
          (⋃ k : ℤ, ⋃ (_ : n₀ - 1 - d ≤ k ∧ k ≤ n₀ - 1), copy k) ∪ copy (n₀ - 1 - (d + 1 : ℕ)) := by
        ext z
        simp only [mem_iUnion, mem_union]
        constructor
        · rintro ⟨k, ⟨h1, h2⟩, hk⟩
          by_cases hkd : n₀ - 1 - d ≤ k
          · exact Or.inl ⟨k, ⟨hkd, h2⟩, hk⟩
          · exact Or.inr ((by push_cast at h1 ⊢; omega : k = n₀ - 1 - (d + 1 : ℕ)) ▸ hk)
        · rintro (⟨k, ⟨h1, h2⟩, hk⟩ | hz)
          · exact ⟨k, ⟨by push_cast; omega, h2⟩, hk⟩
          · exact ⟨n₀ - 1 - (d + 1 : ℕ), ⟨le_rfl, by push_cast; omega⟩, hz⟩
      rw [heq]
      refine ih.union (gluePt (n₀ - 1 - (d + 1 : ℕ))) ?_ ⟨ptB, rfl⟩ (isPreconnected_copy _)
      refine mem_iUnion.2 ⟨n₀ - 1 - d, mem_iUnion.2 ⟨⟨le_rfl, by omega⟩, ptA, ?_⟩⟩
      rw [gluePt_eq_succ]
      have : n₀ - 1 - (d + 1 : ℕ) + 1 = n₀ - 1 - d := by push_cast; omega
      rw [this]
  let d : ℕ := (n₀ - 1 - m).toNat
  have hd : n₀ - 1 - (d : ℤ) = m := by dsimp only [d]; omega
  refine ⟨⋃ k : ℤ, ⋃ (_ : n₀ - 1 - d ≤ k ∧ k ≤ n₀ - 1), copy k, ?_, ?_, ?_, hnat d⟩
  · rintro z hz
    obtain ⟨k, ⟨_, h2⟩, hk⟩ := mem_iUnion₂.1 hz
    exact mem_iUnion₂.2 ⟨k, by omega, hk⟩
  · exact mem_iUnion.2 ⟨n₀ - 1, mem_iUnion.2 ⟨⟨by omega, le_rfl⟩, ptB, rfl⟩⟩
  · exact mem_iUnion.2 ⟨m, mem_iUnion.2 ⟨⟨hd.le, by omega⟩, r, rfl⟩⟩

private theorem isPreconnected_tail_right (n₀ : ℤ) :
    IsPreconnected (⋃ m > n₀, copy m) := by
  refine isPreconnected_of_forall (gluePt n₀) fun x hx ↦ ?_
  obtain ⟨m, hm, r, rfl⟩ := mem_iUnion₂.1 hx
  have hnat : ∀ d : ℕ, IsPreconnected (⋃ k : ℤ, ⋃ (_ : n₀ + 1 ≤ k ∧ k ≤ n₀ + 1 + d), copy k) := by
    intro d
    induction d with
    | zero =>
      have heq : (⋃ k : ℤ, ⋃ (_ : n₀ + 1 ≤ k ∧ k ≤ n₀ + 1 + (0 : ℕ)), copy k) = copy (n₀ + 1) := by
        ext z; simp only [Nat.cast_zero, add_zero, mem_iUnion]
        exact ⟨fun ⟨k, ⟨h1, h2⟩, hk⟩ ↦ (by omega : k = n₀ + 1) ▸ hk,
          fun hz ↦ ⟨n₀ + 1, ⟨le_rfl, le_rfl⟩, hz⟩⟩
      rw [heq]; exact isPreconnected_copy (n₀ + 1)
    | succ d ih =>
      have heq : (⋃ k : ℤ, ⋃ (_ : n₀ + 1 ≤ k ∧ k ≤ n₀ + 1 + (d + 1 : ℕ)), copy k) =
          (⋃ k : ℤ, ⋃ (_ : n₀ + 1 ≤ k ∧ k ≤ n₀ + 1 + d), copy k) ∪ copy (n₀ + 1 + (d + 1 : ℕ)) := by
        ext z
        simp only [mem_iUnion, mem_union]
        constructor
        · rintro ⟨k, ⟨h1, h2⟩, hk⟩
          by_cases hkd : k ≤ n₀ + 1 + d
          · exact Or.inl ⟨k, ⟨h1, hkd⟩, hk⟩
          · exact Or.inr ((by push_cast at h2 ⊢; omega : k = n₀ + 1 + (d + 1 : ℕ)) ▸ hk)
        · rintro (⟨k, ⟨h1, h2⟩, hk⟩ | hz)
          · exact ⟨k, ⟨h1, by push_cast; omega⟩, hk⟩
          · exact ⟨n₀ + 1 + (d + 1 : ℕ), ⟨by push_cast; omega, le_rfl⟩, hz⟩
      rw [heq]
      refine ih.union (gluePt (n₀ + 1 + d)) ?_ ?_ (isPreconnected_copy _)
      · exact mem_iUnion.2 ⟨n₀ + 1 + d, mem_iUnion.2 ⟨⟨by omega, le_rfl⟩, ptB, rfl⟩⟩
      · refine ⟨ptA, ?_⟩
        rw [gluePt_eq_succ]
        have : n₀ + 1 + (d : ℤ) + 1 = n₀ + 1 + (d + 1 : ℕ) := by push_cast; omega
        rw [this]
  let d : ℕ := (m - (n₀ + 1)).toNat
  have hd : n₀ + 1 + (d : ℤ) = m := by dsimp only [d]; omega
  refine ⟨⋃ k : ℤ, ⋃ (_ : n₀ + 1 ≤ k ∧ k ≤ n₀ + 1 + d), copy k, ?_, ?_, ?_, hnat d⟩
  · rintro z hz
    obtain ⟨k, ⟨h1, _⟩, hk⟩ := mem_iUnion₂.1 hz
    exact mem_iUnion₂.2 ⟨k, by omega, hk⟩
  · exact mem_iUnion.2 ⟨n₀ + 1, mem_iUnion.2 ⟨⟨le_rfl, by omega⟩, ptA, (gluePt_eq_succ n₀).symm⟩⟩
  · exact mem_iUnion.2 ⟨m, mem_iUnion.2 ⟨⟨by omega, hd.ge⟩, r, rfl⟩⟩

/-- No point outside `glueSet` satisfies `IsBiNoncompactCut`. -/
private theorem not_isBiNoncompactCut_of_notMem {z : Chain} (hz : z ∉ glueSet) :
    ¬IsBiNoncompactCut z := by
  have hex : ∃ n₀ : ℤ, z ∈ openCopy n₀ := by
    by_contra hall; push Not at hall
    exact hz ((mem_glueSet_iff_not_openCopy z).2 hall)
  obtain ⟨n₀, r₀, hr₀ab, rfl⟩ := hex
  have hr₀A : r₀ ≠ ptA := fun h ↦ hr₀ab (Or.inl h)
  have hr₀B : r₀ ≠ ptB := fun h ↦ hr₀ab (Or.inr h)
  obtain ⟨S, hSconn, hSA, hSB, hr₀S⟩ := exists_preconnected_pair_avoiding r₀ hr₀A hr₀B
  rintro ⟨U, V, hUo, hVo, hdisj, hcov, hUc, hVc⟩
  let CL : Set Chain := ⋃ m < n₀, copy m
  let CR : Set Chain := ⋃ m > n₀, copy m
  let CM : Set Chain := mk n₀ '' S
  have hCMconn : IsPreconnected CM := hSconn.image (mk n₀) (continuous_mk n₀).continuousOn
  have hCconn : IsPreconnected ((CL ∪ CM) ∪ CR) := by
    have h1 : IsPreconnected (CL ∪ CM) :=
      (isPreconnected_tail_left n₀).union (mk n₀ ptA)
        (mem_iUnion₂.2 ⟨n₀ - 1, by omega, ptB, by
          change gluePt (n₀ - 1) = mk n₀ ptA
          rw [gluePt_eq_succ]
          have : n₀ - 1 + 1 = n₀ := by omega
          rw [this]⟩)
        ⟨ptA, hSA, rfl⟩ hCMconn
    exact h1.union (mk n₀ ptB) (Or.inr ⟨ptB, hSB, rfl⟩)
      (mem_iUnion₂.2 ⟨n₀ + 1, by omega, ptA, (gluePt_eq_succ n₀).symm⟩)
      (isPreconnected_tail_right n₀)
  have hCsub : (CL ∪ CM) ∪ CR ⊆ ({mk n₀ r₀}ᶜ : Set Chain) := by
    rintro w ((hw | hw) | hw) rfl
    · obtain ⟨m, hm, s, hms⟩ := mem_iUnion₂.1 hw
      rcases mk_eq_iff.1 hms with ⟨hmn, _⟩ | ⟨_, hr0A', _⟩ | ⟨_, hr0B', _⟩
      · omega
      · exact hr₀A hr0A'
      · exact hr₀B hr0B'
    · obtain ⟨s, hsS, hms⟩ := hw
      exact hr₀S ((mk_injective n₀ hms) ▸ hsS)
    · obtain ⟨m, hm, s, hms⟩ := mem_iUnion₂.1 hw
      rcases mk_eq_iff.1 hms with ⟨hmn, _⟩ | ⟨_, hr0A', _⟩ | ⟨_, hr0B', _⟩
      · omega
      · exact hr₀A hr0A'
      · exact hr₀B hr0B'
  have hC_sub_U_or_V : ((CL ∪ CM) ∪ CR) ⊆ U ∨ ((CL ∪ CM) ∪ CR) ⊆ V := by
    by_contra hnot
    push Not at hnot
    obtain ⟨a, haC, haU⟩ := not_subset.1 hnot.1
    obtain ⟨b, hbC, hbV⟩ := not_subset.1 hnot.2
    have haV : a ∈ V := (hcov.symm ▸ hCsub haC).resolve_left haU
    have hbU : b ∈ U := (hcov.symm ▸ hCsub hbC).resolve_right hbV
    obtain ⟨c, _, hcU, hcV⟩ := hCconn U V hUo hVo (hCsub.trans hcov.symm.subset)
      ⟨b, hbC, hbU⟩ ⟨a, haC, haV⟩
    exact Set.disjoint_left.1 hdisj hcU hcV
  have hcompl_sub : ∀ x : Chain, x ∉ (CL ∪ CM) ∪ CR → x ∈ copy n₀ := fun x hx ↦ by
    induction x using Quotient.inductionOn with
    | h p =>
      rcases p with ⟨m, r⟩
      rcases lt_trichotomy m n₀ with hlt | rfl | hgt
      · exact (hx (Or.inl (Or.inl (mem_iUnion₂.2 ⟨m, hlt, r, rfl⟩)))).elim
      · exact ⟨r, rfl⟩
      · exact (hx (Or.inr (mem_iUnion₂.2 ⟨m, hgt, r, rfl⟩))).elim
  rcases hC_sub_U_or_V with hCU | hCV
  · have hVsub : V ⊆ copy n₀ := fun x hxV ↦
      hcompl_sub x fun hxC ↦ Set.disjoint_left.1 hdisj (hCU hxC) hxV
    exact hVc ((isCompact_copy n₀).of_isClosed_subset isClosed_closure
      (closure_minimal hVsub (isClosed_copy n₀)))
  · have hUsub : U ⊆ copy n₀ := fun x hxU ↦
      hcompl_sub x fun hxC ↦ Set.disjoint_left.1 hdisj hxU (hCV hxC)
    exact hUc ((isCompact_copy n₀).of_isClosed_subset isClosed_closure
      (closure_minimal hUsub (isClosed_copy n₀)))

private theorem homeo_preserves_glueSet (h : Chain ≃ₜ Chain) : h '' glueSet = glueSet := by
  ext z
  constructor
  · rintro ⟨w, ⟨n, rfl⟩, rfl⟩
    by_contra hnot
    exact not_isBiNoncompactCut_of_notMem hnot ((isBiNoncompactCut_map h (gluePt n)).2
      (isBiNoncompactCut_gluePt n))
  · rintro ⟨n, rfl⟩
    refine ⟨h.symm (gluePt n), ?_, h.apply_symm_apply _⟩
    by_contra hnot
    have hcut : IsBiNoncompactCut (h (h.symm (gluePt n))) := by
      rw [h.apply_symm_apply]; exact isBiNoncompactCut_gluePt n
    exact not_isBiNoncompactCut_of_notMem hnot ((isBiNoncompactCut_map h _).1 hcut)

/-! ### 6. Every autohomeomorphism of `Chain` is a shift -/

private theorem openCopy_nonempty (n : ℤ) : (openCopy n).Nonempty := by
  obtain ⟨x₀, hx₀A, hx₀B⟩ := exists_ne_two_unitInterval baseA.1 baseB.1
  refine ⟨mk n (RigidAttachment.baseIncl (x₀, 0)), RigidAttachment.baseIncl (x₀, 0), ?_, rfl⟩
  rintro (h | h)
  · exact hx₀A (congrArg (fun w : RS ↦ w.val.1.1) h)
  · exact hx₀B (congrArg (fun w : RS ↦ w.val.1.1) h)

private theorem isPreconnected_openCopy (n : ℤ) : IsPreconnected (openCopy n) :=
  isPreconnected_compl_pair_RS.image (mk n) (continuous_mk n).continuousOn

private theorem closure_openCopy (n : ℤ) : closure (openCopy n) = copy n := by
  apply Subset.antisymm
  · exact closure_minimal (image_subset_range _ _) (isClosed_copy n)
  · rintro _ ⟨r, rfl⟩
    have hr : r ∈ closure ({ptA, ptB}ᶜ : Set RS) := dense_compl_pair_RS r
    exact image_closure_subset_closure_image (continuous_mk n) ⟨r, hr, rfl⟩

/-- Every autohomeomorphism of `Chain` equals `shift k` for some `k : ℤ`. -/
theorem eq_shift (h : Chain ≃ₜ Chain) : ∃ k : ℤ, h = shift k := by
  have hcompl : ∀ k : Chain ≃ₜ Chain, k '' glueSetᶜ = glueSetᶜ := fun k ↦ by
    rw [Set.image_compl_eq k.bijective, homeo_preserves_glueSet k]
  have hmaps_ex : ∀ (k : Chain ≃ₜ Chain) (n : ℤ), ∃ m : ℤ, k '' openCopy n ⊆ openCopy m := by
    intro k n
    obtain ⟨x, hx⟩ := openCopy_nonempty n
    have hkx : k x ∉ glueSet := by
      have : x ∈ glueSetᶜ := fun hmem ↦ (mem_glueSet_iff_not_openCopy x).1 hmem n hx
      have hmem : k x ∈ glueSetᶜ := (hcompl k) ▸ ⟨x, this, rfl⟩
      exact hmem
    have hex : ∃ m : ℤ, k x ∈ openCopy m := by
      by_contra hall; push Not at hall
      exact hkx ((mem_glueSet_iff_not_openCopy (k x)).2 hall)
    obtain ⟨m, hkm⟩ := hex
    refine ⟨m, ?_⟩
    have hconn : IsPreconnected (k '' openCopy n) :=
      (isPreconnected_openCopy n).image k k.continuous.continuousOn
    let U := openCopy m
    let V := ⋃ j ≠ m, openCopy j
    have hUo : IsOpen U := isOpen_openCopy m
    have hVo : IsOpen V := isOpen_iUnion fun j ↦ isOpen_iUnion fun _ ↦ isOpen_openCopy j
    have hcov : k '' openCopy n ⊆ U ∪ V := by
      rintro y ⟨w, hw, rfl⟩
      have hkw : k w ∉ glueSet := by
        have : w ∈ glueSetᶜ := fun hmem ↦ (mem_glueSet_iff_not_openCopy w).1 hmem n hw
        have hmem : k w ∈ glueSetᶜ := (hcompl k) ▸ ⟨w, this, rfl⟩
        exact hmem
      have hex' : ∃ j : ℤ, k w ∈ openCopy j := by
        by_contra hall; push Not at hall
        exact hkw ((mem_glueSet_iff_not_openCopy (k w)).2 hall)
      obtain ⟨j, hj⟩ := hex'
      by_cases hjm : j = m
      · exact Or.inl (show k w ∈ openCopy m from hjm ▸ hj)
      · exact Or.inr (mem_iUnion₂.2 ⟨j, hjm, hj⟩)
    intro y hy
    by_contra hyU
    have hyV : y ∈ V := (hcov hy).resolve_left hyU
    obtain ⟨z, _, hzU, hzV⟩ := hconn U V hUo hVo hcov ⟨k x, ⟨x, hx, rfl⟩, hkm⟩ ⟨y, hy, hyV⟩
    obtain ⟨j, hjm, hzj⟩ := mem_iUnion₂.1 hzV
    exact Set.disjoint_left.1 (openCopy_disjoint hjm) hzj hzU
  choose perm hperm using hmaps_ex h
  choose invPerm hinvPerm using hmaps_ex h.symm
  have hperm_eq : ∀ n : ℤ, h '' openCopy n = openCopy (perm n) := fun n ↦ by
    apply Subset.antisymm (hperm n)
    have hτn : invPerm (perm n) = n := by
      obtain ⟨x, hx⟩ := openCopy_nonempty n
      have hx1 : h.symm (h x) ∈ openCopy (invPerm (perm n)) :=
        hinvPerm (perm n) ⟨h x, hperm n ⟨x, hx, rfl⟩, rfl⟩
      rw [h.symm_apply_apply] at hx1
      by_contra hne
      exact Set.disjoint_left.1 (openCopy_disjoint hne) hx1 hx
    intro y hy
    have hsy : h.symm y ∈ openCopy n := hτn ▸ hinvPerm (perm n) ⟨y, hy, rfl⟩
    exact ⟨h.symm y, hsy, h.apply_symm_apply y⟩
  have hcopy_eq : ∀ n : ℤ, h '' copy n = copy (perm n) := fun n ↦ by
    rw [← closure_openCopy n, ← closure_openCopy (perm n), ← hperm_eq n, h.image_closure]
  have hfix_copy : ∀ (n : ℤ) (r : RS), h (mk n r) = mk (perm n) r := fun n ↦ by
    have hL : ∀ r : RS, ∃ r' : RS, h (mk n r) = mk (perm n) r' := fun r ↦ by
      have : h (mk n r) ∈ copy (perm n) := (hcopy_eq n) ▸ ⟨mk n r, ⟨r, rfl⟩, rfl⟩
      obtain ⟨r', hr'⟩ := this
      exact ⟨r', hr'.symm⟩
    have hR : ∀ r : RS, ∃ r' : RS, h.symm (mk (perm n) r) = mk n r' := fun r ↦ by
      have : mk (perm n) r ∈ h '' copy n := (hcopy_eq n).symm ▸ ⟨r, rfl⟩
      obtain ⟨z, ⟨r', rfl⟩, hz⟩ := this
      exact ⟨r', by rw [← hz, h.symm_apply_apply]⟩
    choose f hf using hL
    choose g hg using hR
    have hfg : LeftInverse g f := fun r ↦
      mk_injective n (by rw [← hg, ← hf, h.symm_apply_apply])
    have hgf : RightInverse g f := fun r ↦
      mk_injective (perm n) (by rw [← hf, ← hg, h.apply_symm_apply])
    have hfcont : Continuous f := (isClosedEmbedding_mk (perm n)).isInducing.continuous_iff.2
      (by convert h.continuous.comp (continuous_mk n) using 1; funext r; exact (hf r).symm)
    have hgcont : Continuous g := (isClosedEmbedding_mk n).isInducing.continuous_iff.2
      (by
        convert h.symm.continuous.comp (continuous_mk (perm n)) using 1
        funext r
        exact (hg r).symm)
    let hn : RS ≃ₜ RS := ⟨⟨f, g, hfg, hgf⟩, hfcont, hgcont⟩
    have hnid : hn = Homeomorph.refl RS := RigidSquare.rigidSpace.out hn
    intro r
    have hfr : f r = r := congrArg (fun e : RS ≃ₜ RS ↦ e r) hnid
    rw [hf r, hfr]
  have hsucc : ∀ n : ℤ, perm (n + 1) = perm n + 1 := fun n ↦ by
    have h1 : h (mk n ptB) = h (mk (n + 1) ptA) := congrArg h (gluePt_eq_succ n)
    rw [hfix_copy n ptB, hfix_copy (n + 1) ptA] at h1
    rcases mk_eq_iff.1 h1 with ⟨_, hBA⟩ | ⟨_, _, h2⟩ | ⟨hBA, _, _⟩
    · exact absurd hBA.symm ptA_ne_ptB
    · exact h2
    · exact absurd hBA.symm ptA_ne_ptB
  let k : ℤ := perm 0
  have hnat : ∀ m : ℕ, perm (m : ℤ) = (m : ℤ) + k := by
    intro m
    induction m with
    | zero => simp only [CharP.cast_eq_zero, zero_add, k]
    | succ m ih =>
      have := hsucc (m : ℤ)
      push_cast at this ⊢
      omega
  have hneg : ∀ m : ℕ, perm (-(m : ℤ)) = -(m : ℤ) + k := by
    intro m
    induction m with
    | zero => simp only [CharP.cast_eq_zero, neg_zero, zero_add, k]
    | succ m ih =>
      have := hsucc (-(m + 1 : ℤ))
      have heq : -(m + 1 : ℤ) + 1 = -(m : ℤ) := by omega
      rw [heq] at this
      push_cast at this ⊢
      omega
  have hperm_all : ∀ n : ℤ, perm n = n + k := fun n ↦ by
    cases n with
    | ofNat m => exact hnat m
    | negSucc m =>
      have h1 := hneg (m + 1)
      change perm (-((m + 1 : ℕ) : ℤ)) = -((m + 1 : ℕ) : ℤ) + k at h1
      simpa only [Int.negSucc_eq, neg_add_rev, Int.reduceNeg, Nat.cast_add, Nat.cast_one] using h1
  refine ⟨k, ?_⟩
  ext x
  induction x using Quotient.inductionOn with
  | h p =>
    rcases p with ⟨n, r⟩
    change h (mk n r) = mk (n + k) r
    rw [hfix_copy n r, hperm_all n]

/-- `Chain` has a countable homeomorphism group. -/
theorem countableHomeo : CountableHomeomorphismGroup Chain :=
  ⟨Function.Surjective.countable (f := shift) fun h ↦ by
    obtain ⟨k, rfl⟩ := eq_shift h
    exact ⟨k, rfl⟩⟩

end RigidSquareChain

/-- TBE-OP-5109 holds: `RigidSquareChain.Chain` is a Hausdorff ($T_2$, hence $T_0$) space whose
homeomorphism group is isomorphic to `(ℤ, +)`, hence countably infinite. -/
theorem proved :
    HomeomorphismGroupsRowMUA3x096NotFiniteHomeomorphismGroupAndCountableHomeH6EBDB2 :=
  ⟨RigidSquareChain.Chain, inferInstance,
    RigidSquareChain.countableHomeo,
    RigidSquareChain.not_finiteHomeo,
    inferInstance,
    inferInstance⟩

end TopologyByExample.OpenProblems.Solutions.TbeOp5109

end
end _Consolidated_001

-- Source: TbeOp5111.lean
section _Consolidated_002

/-!
# TBE-OP-5111: a $T_0$, strongly 2-homogeneous, non-CDH, non-groupable, non-compact-open space

We prove
`FrontierMined.HomeomorphismGroupsRowMUA4x098NotCompactOpenHomeoGroupAndStrongly2HomogenH9D875C`.
The witness `CoIdealGrid` is `ℕ × ℕ` endowed with the co-ideal topology for the ideal `InIdeal` of
subsets meeting only finitely many columns `{i} × ℕ` infinitely often:

* It is $T_1$ (hence $T_0$) and hyperconnected (non-Hausdorff), so it cannot admit a topological
  group structure (`HomeoGroups.t0_admitsGroup_t2`).
* It is countable and non-discrete, so it is not countable dense homogeneous
  (`HomeoGroups.countable_not_discrete_not_cdh`).
* Every finite permutation (in particular every transposition) preserves `InIdeal`, hence is an
  autohomeomorphism; composing two transpositions gives strong 2-homogeneity.
* Every infinite subset contains an infinite subset in `InIdeal` (either an infinite column slice
  or the whole set when every column slice is finite), so every compact subset is finite. Using a
  3-cycle of points, inversion is discontinuous at the identity in the compact-open topology.

This file was written by Gemini (Google DeepMind's AI model, via Antigravity) working
under the direction of Lucas Wiman (lucaswiman).
-/

@[expose] public section

namespace TopologyByExample.OpenProblems.Solutions.TbeOp5111

open Set Filter Topology TopologicalSpace Function
open TopologyByExample TopologyByExample.OpenProblems
open TopologyByExample.OpenProblems.FrontierMined

/-- Carrier `ℕ × ℕ` for the co-ideal grid topology. -/
structure CoIdealGrid : Type where
  /-- First (column) coordinate. -/
  fst : ℕ
  /-- Second (row) coordinate. -/
  snd : ℕ
  deriving DecidableEq

namespace CoIdealGrid

/-- The column-slice ideal: sets meeting only finitely many columns infinitely often. -/
def InIdeal (A : Set CoIdealGrid) : Prop :=
  {i : ℕ | {j : ℕ | (⟨i, j⟩ : CoIdealGrid) ∈ A}.Infinite}.Finite

private theorem inIdeal_empty : InIdeal (∅ : Set CoIdealGrid) := by
  simp only [InIdeal, mem_empty_iff_false, ofPred_false, finite_empty, Set.Finite.not_infinite]

private theorem inIdeal_subset {A B : Set CoIdealGrid} (hAB : A ⊆ B) (hB : InIdeal B) :
    InIdeal A :=
  hB.subset fun _ hi ↦ hi.mono fun _ hj ↦ hAB hj

private theorem inIdeal_union {A B : Set CoIdealGrid} (hA : InIdeal A) (hB : InIdeal B) :
    InIdeal (A ∪ B) := by
  have heq : {i : ℕ | {j : ℕ | (⟨i, j⟩ : CoIdealGrid) ∈ A ∪ B}.Infinite} =
      {i : ℕ | {j : ℕ | (⟨i, j⟩ : CoIdealGrid) ∈ A}.Infinite} ∪
      {i : ℕ | {j : ℕ | (⟨i, j⟩ : CoIdealGrid) ∈ B}.Infinite} := by
    ext i
    simp only [mem_ofPred_eq, mem_union]
    exact Set.infinite_union (s := {j : ℕ | (⟨i, j⟩ : CoIdealGrid) ∈ A})
      (t := {j : ℕ | (⟨i, j⟩ : CoIdealGrid) ∈ B})
  change {i : ℕ | {j : ℕ | (⟨i, j⟩ : CoIdealGrid) ∈ A ∪ B}.Infinite}.Finite
  rw [heq]
  exact hA.union hB

private theorem inIdeal_of_finite {A : Set CoIdealGrid} (hA : A.Finite) : InIdeal A := by
  have hemp : {i : ℕ | {j : ℕ | (⟨i, j⟩ : CoIdealGrid) ∈ A}.Infinite} = ∅ := by
    ext i
    simp only [mem_ofPred_eq, mem_empty_iff_false, iff_false, Set.not_infinite]
    exact hA.preimage (fun a _ b _ hab ↦ (CoIdealGrid.mk.inj hab).2)
  change {i : ℕ | {j : ℕ | (⟨i, j⟩ : CoIdealGrid) ∈ A}.Infinite}.Finite
  rw [hemp]
  exact finite_empty

private theorem not_inIdeal_univ : ¬InIdeal (univ : Set CoIdealGrid) := by
  intro h
  have heq : {i : ℕ | {j : ℕ | (⟨i, j⟩ : CoIdealGrid) ∈ (univ : Set CoIdealGrid)}.Infinite} =
      univ := by
    ext i
    simp only [mem_ofPred_eq, mem_univ, iff_true]
    exact Set.infinite_univ
  rw [InIdeal, heq] at h
  exact Set.infinite_univ h

private theorem inIdeal_iUnion_finite {ι : Type*} [Finite ι] {f : ι → Set CoIdealGrid}
    (hf : ∀ i, InIdeal (f i)) : InIdeal (⋃ i, f i) := by
  classical
  have : Fintype ι := Fintype.ofFinite ι
  have hsub : (⋃ i, f i) = ⋃ i ∈ (Finset.univ : Finset ι), f i := by simp only [Finset.mem_univ,
      iUnion_true]
  rw [hsub]
  induction (Finset.univ : Finset ι) using Finset.induction_on with
  | empty => simp only [Finset.notMem_empty, iUnion_of_empty, iUnion_empty, inIdeal_empty]
  | insert a s _ ih =>
    rw [Finset.set_biUnion_insert]
    exact inIdeal_union (hf a) ih

/-- The co-ideal topology on `CoIdealGrid`. -/
instance : TopologicalSpace CoIdealGrid where
  IsOpen U := U = ∅ ∨ InIdeal Uᶜ
  isOpen_univ := Or.inr (by simpa only [compl_univ] using inIdeal_empty)
  isOpen_inter U V hU hV := by
    rcases hU with rfl | hU
    · exact Or.inl (empty_inter V)
    · rcases hV with rfl | hV
      · exact Or.inl (inter_empty U)
      · exact Or.inr (by rw [compl_inter]; exact inIdeal_union hU hV)
  isOpen_sUnion S hS := by
    by_cases hemp : ⋃₀ S = ∅
    · exact Or.inl hemp
    · obtain ⟨x, hx⟩ := Set.ne_empty_iff_nonempty.1 hemp
      obtain ⟨U, hUS, hxU⟩ := mem_sUnion.1 hx
      have hUne : U ≠ ∅ := Set.ne_empty_iff_nonempty.2 ⟨x, hxU⟩
      have hUc : InIdeal Uᶜ := (hS U hUS).resolve_left hUne
      exact Or.inr (inIdeal_subset (compl_subset_compl.2 (subset_sUnion_of_mem hUS)) hUc)

instance : T1Space CoIdealGrid where
  t1 x := by
    rw [← isOpen_compl_iff]
    exact Or.inr (by simpa only [compl_compl] using inIdeal_of_finite (finite_singleton x))

instance : Countable CoIdealGrid := by
  let e : CoIdealGrid ≃ ℕ × ℕ :=
    { toFun := fun p ↦ (p.fst, p.snd)
      invFun := fun p ↦ ⟨p.1, p.2⟩
      left_inv := fun ⟨_, _⟩ ↦ rfl
      right_inv := fun ⟨_, _⟩ ↦ rfl }
  exact Countable.of_equiv (ℕ × ℕ) e.symm

/-- `CoIdealGrid` is not Hausdorff, hence does not admit a topological group structure. -/
theorem not_admitsGroup : ¬AdmitsTopologicalGroupStructure CoIdealGrid := by
  intro hadm
  have ht2 : T2Space CoIdealGrid := HomeoGroups.t0_admitsGroup_t2
  obtain ⟨U, V, hUo, hVo, h0U, h1V, hdisj⟩ :=
    t2_separation (x := (⟨0, 0⟩ : CoIdealGrid)) (y := (⟨0, 1⟩ : CoIdealGrid)) (by decide)
  have hUc : InIdeal Uᶜ := hUo.resolve_left (Set.ne_empty_iff_nonempty.2 ⟨_, h0U⟩)
  have hVc : InIdeal Vᶜ := hVo.resolve_left (Set.ne_empty_iff_nonempty.2 ⟨_, h1V⟩)
  have hcompl : (U ∩ V)ᶜ = univ := by rw [hdisj.inter_eq, compl_empty]
  have huniv : InIdeal (univ : Set CoIdealGrid) := by
    rw [← hcompl, compl_inter]
    exact inIdeal_union hUc hVc
  exact not_inIdeal_univ huniv

/-- `CoIdealGrid` is not discrete. -/
theorem not_discrete : ¬DiscreteTopology CoIdealGrid := by
  intro hdisc
  have hopen : IsOpen ({⟨0, 0⟩} : Set CoIdealGrid) := isOpen_discrete _
  have hUc : InIdeal ({⟨0, 0⟩}ᶜ : Set CoIdealGrid) :=
    hopen.resolve_left (Set.ne_empty_iff_nonempty.2 (Set.singleton_nonempty _))
  have huniv : InIdeal (univ : Set CoIdealGrid) := by
    have : (univ : Set CoIdealGrid) = {⟨0, 0⟩} ∪ ({⟨0, 0⟩}ᶜ) := (union_compl_self _).symm
    rw [this]
    exact inIdeal_union (inIdeal_of_finite (finite_singleton _)) hUc
  exact not_inIdeal_univ huniv

/-- `CoIdealGrid` is not countable dense homogeneous. -/
theorem not_cdh : ¬CountableDenseHomogeneousSpace CoIdealGrid :=
  HomeoGroups.countable_not_discrete_not_cdh not_discrete

private theorem inIdeal_preimage_swap (a b : CoIdealGrid) {A : Set CoIdealGrid}
    (hA : InIdeal A) : InIdeal (Equiv.swap a b ⁻¹' A) := by
  have hsub : Equiv.swap a b ⁻¹' A ⊆ A ∪ ({a, b} : Set CoIdealGrid) := by
    intro x hx
    by_cases hxa : x = a
    · exact Or.inr (Or.inl hxa)
    · by_cases hxb : x = b
      · exact Or.inr (Or.inr hxb)
      · left
        have heq : Equiv.swap a b x = x := Equiv.swap_apply_of_ne_of_ne hxa hxb
        simpa only [mem_preimage, heq] using hx
  exact inIdeal_subset hsub (inIdeal_union hA (inIdeal_of_finite ((finite_singleton b).insert a)))

/-- Swapping any two points is an autohomeomorphism of `CoIdealGrid`. -/
def swapHomeo (a b : CoIdealGrid) : CoIdealGrid ≃ₜ CoIdealGrid where
  toEquiv := Equiv.swap a b
  continuous_toFun := by
    rw [continuous_def]
    intro U hU
    rcases hU with rfl | hUc
    · exact Or.inl rfl
    · exact Or.inr (by simpa [preimage_compl] using inIdeal_preimage_swap a b hUc)
  continuous_invFun := by
    rw [continuous_def]
    intro U hU
    rcases hU with rfl | hUc
    · exact Or.inl rfl
    · exact Or.inr (by simpa [preimage_compl] using inIdeal_preimage_swap a b hUc)

/-- `CoIdealGrid` is strongly 2-homogeneous. -/
theorem stronglyTwoHomogeneous : StronglyTwoHomogeneousSpace CoIdealGrid := by
  refine ⟨fun x₁ x₂ y₁ y₂ hx hy ↦ ?_⟩
  let h₁ : CoIdealGrid ≃ₜ CoIdealGrid := swapHomeo x₁ y₁
  let h₂ : CoIdealGrid ≃ₜ CoIdealGrid := swapHomeo (h₁ x₂) y₂
  have h₁x₁ : h₁ x₁ = y₁ := Equiv.swap_apply_left x₁ y₁
  have h₁x₂_ne : h₁ x₂ ≠ y₁ := fun heq ↦ hx (h₁.injective (h₁x₁.trans heq.symm))
  refine ⟨h₁.trans h₂, ?_, ?_⟩
  · change Equiv.swap (h₁ x₂) y₂ (h₁ x₁) = y₁
    rw [h₁x₁]
    exact Equiv.swap_apply_of_ne_of_ne h₁x₂_ne.symm hy
  · exact Equiv.swap_apply_left (h₁ x₂) y₂

private theorem exists_infinite_inIdeal_subset {K : Set CoIdealGrid} (hK : K.Infinite) :
    ∃ A ⊆ K, A.Infinite ∧ InIdeal A := by
  by_cases hcol : ∃ i : ℕ, {j : ℕ | (⟨i, j⟩ : CoIdealGrid) ∈ K}.Infinite
  · obtain ⟨i, hi⟩ := hcol
    let A : Set CoIdealGrid := K ∩ {p | p.fst = i}
    refine ⟨A, inter_subset_left, ?_, ?_⟩
    · refine (hi.image (f := fun j ↦ (⟨i, j⟩ : CoIdealGrid))
        (fun a _ b _ hab ↦ (CoIdealGrid.mk.inj hab).2)).mono ?_
      rintro _ ⟨j, hj, rfl⟩
      exact ⟨hj, rfl⟩
    · refine (finite_singleton i).subset fun i' hi' ↦ ?_
      by_contra hne
      have hemp : {j : ℕ | (⟨i', j⟩ : CoIdealGrid) ∈ A} = ∅ := by
        ext j
        simp only [A, mem_ofPred_eq, mem_inter_iff, mem_empty_iff_false, iff_false]
        rintro ⟨_, h1⟩
        exact hne h1
      exact Set.not_infinite.2 (hemp ▸ finite_empty) hi'
  · push Not at hcol
    refine ⟨K, Subset.rfl, hK, ?_⟩
    have hemp : {i : ℕ | {j : ℕ | (⟨i, j⟩ : CoIdealGrid) ∈ K}.Infinite} = ∅ := by
      ext i
      simp only [mem_ofPred_eq, hcol i, Set.Finite.not_infinite, mem_empty_iff_false]
    change {i : ℕ | {j : ℕ | (⟨i, j⟩ : CoIdealGrid) ∈ K}.Infinite}.Finite
    rw [hemp]
    exact finite_empty

/-- Every compact subset of `CoIdealGrid` is finite. -/
theorem finite_of_isCompact {K : Set CoIdealGrid} (hK : IsCompact K) : K.Finite := by
  by_contra hinf
  obtain ⟨A, hAK, hAinf, hAid⟩ := exists_infinite_inIdeal_subset hinf
  let U : Option A → Set CoIdealGrid := fun o ↦
    match o with
    | none => Aᶜ
    | some a => (A \ {a.val})ᶜ
  have hUo : ∀ o, IsOpen (U o) := fun o ↦ by
    cases o with
    | none => exact Or.inr (by simpa only [compl_compl, U] using hAid)
    | some a =>
      exact Or.inr (by simpa only [compl_compl, U] using inIdeal_subset sdiff_subset hAid)
  have hcov : K ⊆ ⋃ o : Option A, U o := fun x _ ↦ by
    by_cases hxA : x ∈ A
    · exact mem_iUnion.2 ⟨some ⟨x, hxA⟩, by simp [U]⟩
    · exact mem_iUnion.2 ⟨none, hxA⟩
  obtain ⟨t, ht⟩ := hK.elim_finite_subcover U hUo hcov
  let F : Set CoIdealGrid := {x : CoIdealGrid | ∃ b : A, some b ∈ t ∧ b.val = x}
  have hFfin : F.Finite := by
    have hsub : F ⊆ (fun o : Option A ↦ match o with | none => ⟨0, 0⟩ | some b => b.val) ''
        (t : Set (Option A)) := by
      rintro x ⟨b, hb, rfl⟩
      exact ⟨some b, hb, rfl⟩
    exact (t.finite_toSet.image _).subset hsub
  obtain ⟨a, haA, haF⟩ := (hAinf.sdiff hFfin).nonempty
  obtain ⟨o, hot, hao⟩ := mem_iUnion₂.1 (ht (hAK haA))
  cases o with
  | none => exact hao haA
  | some b =>
    have hab : a = b.val := by
      by_contra hne
      exact hao ⟨haA, hne⟩
    exact haF ⟨b, hot, hab.symm⟩

/-- Inversion is discontinuous in the compact-open topology on `Homeo(CoIdealGrid)`. -/
theorem not_compactOpenHomeoGroup : ¬CompactOpenHomeoGroup CoIdealGrid := by
  intro hco
  let : TopologicalSpace (CoIdealGrid ≃ₜ CoIdealGrid) := compactOpenHomeoTopology CoIdealGrid
  let p0 : CoIdealGrid := ⟨0, 0⟩
  let col0Pos : Set CoIdealGrid := range fun n : ℕ ↦ (⟨0, n + 1⟩ : CoIdealGrid)
  let U0 : Set CoIdealGrid := col0Posᶜ
  have hcol0_inf : col0Pos.Infinite :=
    Set.infinite_range_of_injective fun a b hab ↦ by
      have := (CoIdealGrid.mk.inj hab).2
      omega
  have hcol0_id : InIdeal col0Pos := by
    refine (finite_singleton (0 : ℕ)).subset fun i hi ↦ ?_
    by_contra hne
    have hemp : {j : ℕ | (⟨i, j⟩ : CoIdealGrid) ∈ col0Pos} = ∅ := by
      ext j
      simp only [col0Pos, mem_ofPred_eq, mem_range, mem_empty_iff_false, iff_false]
      rintro ⟨n, hn⟩
      exact hne (CoIdealGrid.mk.inj hn).1.symm
    exact Set.not_infinite.2 (hemp ▸ finite_empty) hi
  have hU0o : IsOpen U0 := Or.inr (by simpa only [compl_compl, U0] using hcol0_id)
  let W : Set (CoIdealGrid ≃ₜ CoIdealGrid) :=
    (fun h : CoIdealGrid ≃ₜ CoIdealGrid ↦ h.symm) ⁻¹'
      (Homeomorph.toContinuousMap ⁻¹'
        {f : C(CoIdealGrid, CoIdealGrid) | MapsTo f {p0} U0})
  have hWo : IsOpen W :=
    ((ContinuousMap.isOpen_setOfPred_mapsTo isCompact_singleton hU0o).preimage
      continuous_induced_dom).preimage hco.continuous_symm
  have hreflW : Homeomorph.refl CoIdealGrid ∈ W := by
    simp only [W, mem_preimage, mem_ofPred_eq, MapsTo, mem_singleton_iff,
      Homeomorph.coe_toContinuousMap, forall_eq, U0, mem_compl_iff, col0Pos, mem_range]
    rintro ⟨n, hn⟩
    have := (CoIdealGrid.mk.inj hn).2
    omega
  rw [isOpen_induced_iff] at hWo
  obtain ⟨V, hVo, hVW⟩ := hWo
  have hreflV : (Homeomorph.refl CoIdealGrid).toContinuousMap ∈ V := by
    rw [← hVW] at hreflW; exact hreflW
  rw [ContinuousMap.compactOpen_eq] at hVo
  have hbasis := isTopologicalBasis_of_subbasis (s := Set.image2
    (fun (K : Set CoIdealGrid) (U : Set CoIdealGrid) ↦
      {f : C(CoIdealGrid, CoIdealGrid) | MapsTo f K U})
    {K | IsCompact K} {U | IsOpen U}) rfl
  obtain ⟨_, ⟨S, ⟨hSfin, hSsub⟩, rfl⟩, hreflS, hSV⟩ := hbasis.isOpen_iff.1 hVo _ hreflV
  have hKU : ∀ s : S, ∃ K U : Set CoIdealGrid, IsCompact K ∧ IsOpen U ∧
      s.val = {f : C(CoIdealGrid, CoIdealGrid) | MapsTo f K U} := fun s ↦ by
    obtain ⟨K, hKc, U, hUo, hse⟩ := hSsub s.property
    exact ⟨K, U, hKc, hUo, hse.symm⟩
  choose Kf Uf hKf hUf hs_eq using hKU
  have : Finite S := hSfin.to_subtype
  have hKf_fin : ∀ s : S, (Kf s).Finite := fun s ↦ finite_of_isCompact (hKf s)
  let F : Set CoIdealGrid := ⋃ s : S, Kf s
  let B : Set CoIdealGrid := ⋃ s : S, if Uf s = ∅ then (∅ : Set CoIdealGrid) else (Uf s)ᶜ
  have hFfin : F.Finite := finite_iUnion hKf_fin
  have hBid : InIdeal B := inIdeal_iUnion_finite fun s ↦ by
    by_cases hUe : Uf s = ∅
    · simp only [hUe, ↓reduceIte, inIdeal_empty]
    · simp only [hUe, ↓reduceIte]
      exact (hUf s).resolve_left hUe
  obtain ⟨y, hycol, hyF⟩ := (hcol0_inf.sdiff hFfin).nonempty
  have hy0 : y ≠ p0 := by
    obtain ⟨n, rfl⟩ := hycol
    intro h
    have := (CoIdealGrid.mk.inj h).2
    omega
  have hbad_id : InIdeal (B ∪ F ∪ {p0, y}) :=
    inIdeal_union (inIdeal_union hBid (inIdeal_of_finite hFfin))
      (inIdeal_of_finite ((finite_singleton y).insert p0))
  obtain ⟨z, hz⟩ : ∃ z : CoIdealGrid, z ∉ B ∪ F ∪ {p0, y} := by
    by_contra hall
    push Not at hall
    exact not_inIdeal_univ (eq_univ_iff_forall.2 hall ▸ hbad_id)
  have hzB : z ∉ B := fun h ↦ hz (Or.inl (Or.inl h))
  have hzF : z ∉ F := fun h ↦ hz (Or.inl (Or.inr h))
  have hz0 : z ≠ p0 := fun h ↦ hz (Or.inr (Or.inl h))
  have hzy : z ≠ y := fun h ↦ hz (Or.inr (Or.inr h))
  let h : CoIdealGrid ≃ₜ CoIdealGrid := (swapHomeo y z).trans (swapHomeo p0 z)
  have h_p0 : h p0 = z := by
    change Equiv.swap p0 z (Equiv.swap y z p0) = z
    rw [Equiv.swap_apply_of_ne_of_ne hy0.symm hz0.symm, Equiv.swap_apply_left]
  have h_y : h y = p0 := by
    change Equiv.swap p0 z (Equiv.swap y z y) = p0
    rw [Equiv.swap_apply_left, Equiv.swap_apply_right]
  have h_fix : ∀ x : CoIdealGrid, x ≠ p0 → x ≠ y → x ≠ z → h x = x := fun x hx0 hxy hxz ↦ by
    change Equiv.swap p0 z (Equiv.swap y z x) = x
    rw [Equiv.swap_apply_of_ne_of_ne hxy hxz, Equiv.swap_apply_of_ne_of_ne hx0 hxz]
  have hhS : h.toContinuousMap ∈ ⋂₀ S := by
    intro s hs
    let s' : S := ⟨s, hs⟩
    have hhrefl : (Homeomorph.refl CoIdealGrid).toContinuousMap ∈ s'.val := hreflS s hs
    change h.toContinuousMap ∈ s'.val
    rw [hs_eq s'] at hhrefl ⊢
    intro x hxK
    have hxF : x ∈ F := mem_iUnion.2 ⟨s', hxK⟩
    have hxy : x ≠ y := fun heq ↦ hyF (heq ▸ hxF)
    have hxz : x ≠ z := fun heq ↦ hzF (heq ▸ hxF)
    by_cases hx0 : x = p0
    · subst hx0
      change h p0 ∈ Uf s'
      rw [h_p0]
      have hU_ne : Uf s' ≠ ∅ := by
        intro hemp
        have := hhrefl hxK
        simp only [hemp, Homeomorph.toContinuousMap_refl, ContinuousMap.id_apply,
            mem_empty_iff_false] at this
      by_contra hzU
      exact hzB (mem_iUnion.2 ⟨s', by simp [hU_ne, hzU]⟩)
    · change h x ∈ Uf s'
      rw [h_fix x hx0 hxy hxz]
      exact hhrefl hxK
  have hhW : h ∈ W := by
    rw [← hVW]
    exact hSV hhS
  have hsymm : h.symm p0 ∈ U0 := hhW rfl
  have hsymm_eq : h.symm p0 = y := by
    rw [Homeomorph.symm_apply_eq]
    exact h_y.symm
  rw [hsymm_eq] at hsymm
  exact hsymm hycol

end CoIdealGrid

/-- TBE-OP-5111 holds: `CoIdealGrid` is a $T_0$, strongly 2-homogeneous space that is not countable
dense homogeneous, does not admit a topological group structure, and does not have a compact-open
topological homeomorphism group. -/
theorem proved :
    HomeomorphismGroupsRowMUA4x098NotCompactOpenHomeoGroupAndStrongly2HomogenH9D875C :=
  ⟨CoIdealGrid, inferInstance,
    CoIdealGrid.not_admitsGroup,
    CoIdealGrid.not_compactOpenHomeoGroup,
    CoIdealGrid.not_cdh,
    CoIdealGrid.stronglyTwoHomogeneous,
    inferInstance⟩

end TopologyByExample.OpenProblems.Solutions.TbeOp5111

end
end _Consolidated_002

-- Source: TbeOp5113.lean
section _Consolidated_003

/-!
# TBE-OP-5113: a connected metrizable `T₀` space failing compact-open homeomorphism group

We prove `HomeomorphismGroupsRowMUA4x100NotCompactOpenHomeoGroupAndNotUniquelyHomogH848AE1`:
there exists a connected, metrizable `T₀` space that is not uniquely homogeneous and whose
homeomorphism group is not a topological group in the compact-open topology.

Witness: the geometric cone in `ℝ × ℝ` over the embedded copy
`B = {i + 1 | i : ℕ} ∪ {i + 1 + 1 / (k + 2) | i, k : ℕ}` of `ℕ × OnePoint ℕ`, i.e.
`Sp = {(0, 0)} ∪ {(t * x, t) | t ∈ (0, 1], x ∈ B}`. As a subspace of `ℝ × ℝ` it is metrizable
and `T₀`; it is star-shaped from `(0, 0)`, hence path-connected and connected. Lifting the
`shift n` homeomorphisms of `ℕ × OnePoint ℕ` radially yields autohomeomorphisms `shift n` of
`Sp` fixing `(0, 0)`. Since `shift 0 ≠ id` also fixes `(0, 0)`, `Sp` is not uniquely homogeneous.
Finally `shift n → id` in the compact-open topology, while `(shift n)⁻¹` maps the point
`(1 + 1 / (n + 2), 1)` of the compact set `{(x, 1) | x ∈ B ∩ [1, 2]}` to `(n + 5 / 2, 1)`,
outside the open neighborhood `{(u, t) | t > 1 / 2 ∧ u < 2 * t}`, so inversion is discontinuous.

Adaptation of `TopologyByExample.SpaceProperties.NatProdOpcHomeo`; not claimed as new.

This file was written by Gemini (Google DeepMind's AI model, via Antigravity) working
under the direction of Lucas Wiman (lucaswiman).
-/

@[expose] public noncomputable section

open Set Filter Topology TopologicalSpace Metric
open TopologyByExample TopologyByExample.HomeoGroups
open TopologyByExample.OpenProblems.FrontierMined

namespace TopologyByExample.OpenProblems.Solutions.TbeOp5113

/-- Embedded copy of `ℕ × OnePoint ℕ` inside `[1, ∞)`. -/
private def inBase (x : ℝ) : Prop :=
  ∃ i : ℕ, x = (i : ℝ) + 1 ∨ ∃ k : ℕ, x = (i : ℝ) + 1 + 1 / ((k : ℝ) + 2)

private theorem one_le_of_inBase {x : ℝ} (hx : inBase x) : 1 ≤ x := by
  rcases hx with ⟨i, rfl | ⟨k, rfl⟩⟩
  · linarith [Nat.cast_nonneg (α := ℝ) i]
  · have hk : (0 : ℝ) < 1 / ((k : ℝ) + 2) := by positivity
    linarith [Nat.cast_nonneg (α := ℝ) i]

/-- Points of the geometric cone over `inBase` in `ℝ × ℝ`. -/
private def inCone (p : ℝ × ℝ) : Prop :=
  p = (0, 0) ∨ (0 < p.2 ∧ p.2 ≤ 1 ∧ inBase (p.1 / p.2))

private abbrev Sp : Type := {p : ℝ × ℝ // inCone p}

private theorem preconnected : PreconnectedSpace Sp := by
  let o : Sp := ⟨(0, 0), Or.inl rfl⟩
  have hjoined : ∀ p : Sp, Joined o p := fun ⟨⟨u, t⟩, hp⟩ ↦ by
    have hmem : ∀ s : unitInterval, inCone ((s : ℝ) * u, (s : ℝ) * t) := fun s ↦ by
      by_cases hs : (s : ℝ) = 0
      · left; ext <;> simp [hs]
      · have hspos : 0 < (s : ℝ) := lt_of_le_of_ne s.property.1 (Ne.symm hs)
        rcases hp with h0 | ⟨ht0, ht1, hb⟩
        · rcases Prod.mk.inj h0 with ⟨rfl, rfl⟩
          left; ext <;> simp
        · right
          refine ⟨mul_pos hspos ht0, by nlinarith [s.property.2], ?_⟩
          dsimp only
          rw [mul_div_mul_left _ _ hspos.ne']
          exact hb
    refine ⟨{ toFun := fun s ↦ ⟨((s : ℝ) * u, (s : ℝ) * t), hmem s⟩
              continuous_toFun :=
                Continuous.subtype_mk ((continuous_subtypeVal.mul continuous_const).prodMk
                  (continuous_subtypeVal.mul continuous_const)) _
              source' := by ext <;> simp [o]
              target' := by ext <;> simp }⟩
  have : PathConnectedSpace Sp := ⟨⟨o⟩, fun x y ↦ (hjoined x).symm.trans (hjoined y)⟩
  infer_instance

private theorem inBase_inj_idx {i₁ i₂ : ℕ} {x : ℝ}
    (h1 : x = (i₁ : ℝ) + 1 ∨ ∃ k : ℕ, x = (i₁ : ℝ) + 1 + 1 / ((k : ℝ) + 2))
    (h2 : x = (i₂ : ℝ) + 1 ∨ ∃ k : ℕ, x = (i₂ : ℝ) + 1 + 1 / ((k : ℝ) + 2)) :
    i₁ = i₂ := by
  have bnd : ∀ i : ℕ, (x = (i : ℝ) + 1 ∨ ∃ k : ℕ, x = (i : ℝ) + 1 + 1 / ((k : ℝ) + 2)) →
      (i : ℝ) + 1 ≤ x ∧ x < (i : ℝ) + 2 := by
    rintro i (rfl | ⟨k, rfl⟩)
    · exact ⟨le_rfl, by linarith⟩
    · have hk1 : (0 : ℝ) < 1 / ((k : ℝ) + 2) := by positivity
      have hk2 : 1 / ((k : ℝ) + 2) < 1 := by
        rw [div_lt_one (by positivity)]; linarith [Nat.cast_nonneg (α := ℝ) k]
      exact ⟨by linarith, by linarith⟩
  have ⟨a1, b1⟩ := bnd i₁ h1
  have ⟨a2, b2⟩ := bnd i₂ h2
  by_contra hne
  rcases (show i₁ + 1 ≤ i₂ ∨ i₂ + 1 ≤ i₁ by omega) with h | h
  · have : (i₁ : ℝ) + 1 ≤ (i₂ : ℝ) := by exact_mod_cast h
    linarith
  · have : (i₂ : ℝ) + 1 ≤ (i₁ : ℝ) := by exact_mod_cast h
    linarith

private theorem lim_ne_pt (i j k : ℕ) : (i : ℝ) + 1 ≠ (j : ℝ) + 1 + 1 / ((k : ℝ) + 2) := by
  intro hk
  have hi := inBase_inj_idx (i₁ := i) (i₂ := j) (Or.inl rfl) (Or.inr ⟨k, hk⟩)
  subst hi
  have hpos : (0 : ℝ) < 1 / ((k : ℝ) + 2) := by positivity
  linarith

private theorem pt_inj_k {i k₁ k₂ : ℕ}
    (h : (i : ℝ) + 1 + 1 / ((k₁ : ℝ) + 2) = (i : ℝ) + 1 + 1 / ((k₂ : ℝ) + 2)) : k₁ = k₂ := by
  have h1 : 1 / ((k₁ : ℝ) + 2) = 1 / ((k₂ : ℝ) + 2) := by linarith
  have h2 : (k₁ : ℝ) + 2 = (k₂ : ℝ) + 2 := by
    have p1 : (0 : ℝ) < (k₁ : ℝ) + 2 := by positivity
    have p2 : (0 : ℝ) < (k₂ : ℝ) + 2 := by positivity
    field_simp at h1; linarith
  exact Nat.cast_injective (by linarith : (k₁ : ℝ) = (k₂ : ℝ))

open Classical in
private def fwdBase (n : ℕ) (x : ℝ) : ℝ :=
  if h0 : ∃ k : ℕ, x = 1 + 1 / ((k : ℝ) + 2) then
    let k := Classical.choose h0
    if k < n then x else 1 + 1 / (((k + 1 : ℕ) : ℝ) + 2)
  else if h1 : ∃ k : ℕ, x = ((n + 1 : ℕ) : ℝ) + 1 + 1 / ((k : ℝ) + 2) then
    let k := Classical.choose h1
    if k = 0 then 1 + 1 / ((n : ℝ) + 2)
    else ((n + 1 : ℕ) : ℝ) + 1 + 1 / (((k - 1 : ℕ) : ℝ) + 2)
  else x

open Classical in
private def bwdBase (n : ℕ) (x : ℝ) : ℝ :=
  if h0 : ∃ k : ℕ, x = 1 + 1 / ((k : ℝ) + 2) then
    let k := Classical.choose h0
    if k = n then ((n + 1 : ℕ) : ℝ) + 1 + 1 / 2
    else if k < n then x
    else 1 + 1 / (((k - 1 : ℕ) : ℝ) + 2)
  else if h1 : ∃ k : ℕ, x = ((n + 1 : ℕ) : ℝ) + 1 + 1 / ((k : ℝ) + 2) then
    let k := Classical.choose h1
    ((n + 1 : ℕ) : ℝ) + 1 + 1 / (((k + 1 : ℕ) : ℝ) + 2)
  else x

private theorem fwdBase_zero (n k : ℕ) :
    fwdBase n (1 + 1 / ((k : ℝ) + 2)) =
      if k < n then 1 + 1 / ((k : ℝ) + 2) else 1 + 1 / (((k + 1 : ℕ) : ℝ) + 2) := by
  have h0 : ∃ m : ℕ, (1 : ℝ) + 1 / ((k : ℝ) + 2) = 1 + 1 / ((m : ℝ) + 2) := ⟨k, rfl⟩
  dsimp only [fwdBase]
  simp only [h0, ↓reduceDIte]
  have hk : Classical.choose h0 = k :=
    (pt_inj_k (i := 0) (by
      simp only [Nat.cast_zero, zero_add]; exact Classical.choose_spec h0)).symm
  rw [hk]

private theorem fwdBase_succ (n k : ℕ) :
    fwdBase n (((n + 1 : ℕ) : ℝ) + 1 + 1 / ((k : ℝ) + 2)) =
      if k = 0 then 1 + 1 / ((n : ℝ) + 2)
      else ((n + 1 : ℕ) : ℝ) + 1 + 1 / (((k - 1 : ℕ) : ℝ) + 2) := by
  have hnot0 : ¬∃ m : ℕ, ((n + 1 : ℕ) : ℝ) + 1 + 1 / ((k : ℝ) + 2) = 1 + 1 / ((m : ℝ) + 2) := by
    rintro ⟨m, hm⟩
    have := inBase_inj_idx (i₁ := n + 1) (i₂ := 0) (Or.inr ⟨k, rfl⟩) (Or.inr ⟨m, by simpa using hm⟩)
    omega
  have h1 : ∃ m : ℕ, ((n + 1 : ℕ) : ℝ) + 1 + 1 / ((k : ℝ) + 2) =
      ((n + 1 : ℕ) : ℝ) + 1 + 1 / ((m : ℝ) + 2) := ⟨k, rfl⟩
  dsimp only [fwdBase]
  simp only [hnot0, h1, ↓reduceDIte]
  have hk : Classical.choose h1 = k := (pt_inj_k (Classical.choose_spec h1)).symm
  rw [hk]

private theorem fwdBase_other (n : ℕ) {x : ℝ}
    (h0 : ¬∃ k : ℕ, x = 1 + 1 / ((k : ℝ) + 2))
    (h1 : ¬∃ k : ℕ, x = ((n + 1 : ℕ) : ℝ) + 1 + 1 / ((k : ℝ) + 2)) :
    fwdBase n x = x := by
  dsimp only [fwdBase]; simp only [h0, h1, ↓reduceDIte]

private theorem bwdBase_zero (n k : ℕ) :
    bwdBase n (1 + 1 / ((k : ℝ) + 2)) =
      if k = n then ((n + 1 : ℕ) : ℝ) + 1 + 1 / 2
      else if k < n then 1 + 1 / ((k : ℝ) + 2)
      else 1 + 1 / (((k - 1 : ℕ) : ℝ) + 2) := by
  have h0 : ∃ m : ℕ, (1 : ℝ) + 1 / ((k : ℝ) + 2) = 1 + 1 / ((m : ℝ) + 2) := ⟨k, rfl⟩
  dsimp only [bwdBase]
  simp only [h0, ↓reduceDIte]
  have hk : Classical.choose h0 = k :=
    (pt_inj_k (i := 0) (by
      simp only [Nat.cast_zero, zero_add]; exact Classical.choose_spec h0)).symm
  rw [hk]

private theorem bwdBase_succ (n k : ℕ) :
    bwdBase n (((n + 1 : ℕ) : ℝ) + 1 + 1 / ((k : ℝ) + 2)) =
      ((n + 1 : ℕ) : ℝ) + 1 + 1 / (((k + 1 : ℕ) : ℝ) + 2) := by
  have hnot0 : ¬∃ m : ℕ, ((n + 1 : ℕ) : ℝ) + 1 + 1 / ((k : ℝ) + 2) = 1 + 1 / ((m : ℝ) + 2) := by
    rintro ⟨m, hm⟩
    have := inBase_inj_idx (i₁ := n + 1) (i₂ := 0) (Or.inr ⟨k, rfl⟩) (Or.inr ⟨m, by simpa using hm⟩)
    omega
  have h1 : ∃ m : ℕ, ((n + 1 : ℕ) : ℝ) + 1 + 1 / ((k : ℝ) + 2) =
      ((n + 1 : ℕ) : ℝ) + 1 + 1 / ((m : ℝ) + 2) := ⟨k, rfl⟩
  dsimp only [bwdBase]
  simp only [hnot0, h1, ↓reduceDIte]
  have hk : Classical.choose h1 = k := (pt_inj_k (Classical.choose_spec h1)).symm
  rw [hk]

private theorem bwdBase_other (n : ℕ) {x : ℝ}
    (h0 : ¬∃ k : ℕ, x = 1 + 1 / ((k : ℝ) + 2))
    (h1 : ¬∃ k : ℕ, x = ((n + 1 : ℕ) : ℝ) + 1 + 1 / ((k : ℝ) + 2)) :
    bwdBase n x = x := by
  dsimp only [bwdBase]; simp only [h0, h1, ↓reduceDIte]

private theorem fwdBase_inBase (n : ℕ) {x : ℝ} (hx : inBase x) : inBase (fwdBase n x) := by
  rcases hx with ⟨i, rfl | ⟨k, rfl⟩⟩
  · rw [fwdBase_other n]
    · exact ⟨i, Or.inl rfl⟩
    · rintro ⟨k, hk⟩
      have hi := inBase_inj_idx (i₁ := i) (i₂ := 0) (Or.inl rfl) (Or.inr ⟨k, by simpa using hk⟩)
      subst hi
      have : (0 : ℝ) < 1 / ((k : ℝ) + 2) := by positivity
      simp only [CharP.cast_eq_zero, zero_add, one_div, left_eq_add, inv_eq_zero] at hk; linarith
    · rintro ⟨k, hk⟩
      have hi := inBase_inj_idx (i₁ := i) (i₂ := n + 1) (Or.inl rfl) (Or.inr ⟨k, hk⟩)
      subst hi
      have : (0 : ℝ) < 1 / ((k : ℝ) + 2) := by positivity
      linarith
  · by_cases hi0 : i = 0
    · subst hi0; simp only [Nat.cast_zero, zero_add]
      rw [fwdBase_zero]
      split_ifs
      · exact ⟨0, Or.inr ⟨k, by simp only [one_div, CharP.cast_eq_zero, zero_add]⟩⟩
      · exact ⟨0, Or.inr ⟨k + 1, by simp⟩⟩
    · by_cases hi1 : i = n + 1
      · subst hi1; rw [fwdBase_succ]
        split_ifs
        · exact ⟨0, Or.inr ⟨n, by simp only [one_div, CharP.cast_eq_zero, zero_add]⟩⟩
        · exact ⟨n + 1, Or.inr ⟨k - 1, rfl⟩⟩
      · rw [fwdBase_other n]
        · exact ⟨i, Or.inr ⟨k, rfl⟩⟩
        · rintro ⟨m, hm⟩
          exact hi0 (inBase_inj_idx (Or.inr ⟨k, rfl⟩) (Or.inr ⟨m, by simpa using hm⟩))
        · rintro ⟨m, hm⟩
          exact hi1 (inBase_inj_idx (Or.inr ⟨k, rfl⟩) (Or.inr ⟨m, hm⟩))

private theorem bwdBase_inBase (n : ℕ) {x : ℝ} (hx : inBase x) : inBase (bwdBase n x) := by
  rcases hx with ⟨i, rfl | ⟨k, rfl⟩⟩
  · rw [bwdBase_other n]
    · exact ⟨i, Or.inl rfl⟩
    · rintro ⟨k, hk⟩; exact lim_ne_pt i 0 k (by simpa using hk)
    · rintro ⟨k, hk⟩; exact lim_ne_pt i (n + 1) k hk
  · by_cases hi0 : i = 0
    · subst hi0; simp only [Nat.cast_zero, zero_add]
      rw [bwdBase_zero]
      split_ifs
      · exact ⟨n + 1, Or.inr ⟨0, by norm_num⟩⟩
      · exact ⟨0, Or.inr ⟨k, by simp only [one_div, CharP.cast_eq_zero, zero_add]⟩⟩
      · exact ⟨0, Or.inr ⟨k - 1, by simp only [one_div, CharP.cast_eq_zero, zero_add]⟩⟩
    · by_cases hi1 : i = n + 1
      · subst hi1; rw [bwdBase_succ]
        exact ⟨n + 1, Or.inr ⟨k + 1, rfl⟩⟩
      · rw [bwdBase_other n]
        · exact ⟨i, Or.inr ⟨k, rfl⟩⟩
        · rintro ⟨m, hm⟩
          exact hi0 (inBase_inj_idx (Or.inr ⟨k, rfl⟩) (Or.inr ⟨m, by simpa using hm⟩))
        · rintro ⟨m, hm⟩
          exact hi1 (inBase_inj_idx (Or.inr ⟨k, rfl⟩) (Or.inr ⟨m, hm⟩))

private theorem bwd_fwd (n : ℕ) {x : ℝ} (hx : inBase x) : bwdBase n (fwdBase n x) = x := by
  rcases hx with ⟨i, rfl | ⟨k, rfl⟩⟩
  · have h0 : ¬∃ k : ℕ, (i : ℝ) + 1 = 1 + 1 / ((k : ℝ) + 2) := by
      rintro ⟨k, hk⟩; exact lim_ne_pt i 0 k (by simpa using hk)
    have h1 : ¬∃ k : ℕ, (i : ℝ) + 1 = ((n + 1 : ℕ) : ℝ) + 1 + 1 / ((k : ℝ) + 2) := by
      rintro ⟨k, hk⟩; exact lim_ne_pt i (n + 1) k hk
    rw [fwdBase_other n h0 h1, bwdBase_other n h0 h1]
  · by_cases hi0 : i = 0
    · subst hi0; simp only [Nat.cast_zero, zero_add]
      rw [fwdBase_zero]
      by_cases hk : k < n
      · simp only [hk, ↓reduceIte, bwdBase_zero, hk.ne]
      · simp only [hk, ↓reduceIte, bwdBase_zero]
        have h1 : ¬(k + 1 = n) := by omega
        have h2 : ¬(k + 1 < n) := by omega
        simp only [h1, h2, ↓reduceIte, Nat.add_sub_cancel]
    · by_cases hi1 : i = n + 1
      · subst hi1; rw [fwdBase_succ]
        by_cases hk : k = 0
        · subst hk
          simp only [↓reduceIte, bwdBase_zero]
          norm_num
        · simp only [hk, ↓reduceIte, bwdBase_succ]
          have : k - 1 + 1 = k := by omega
          rw [this]
      · have h0 : ¬∃ m : ℕ, (i : ℝ) + 1 + 1 / ((k : ℝ) + 2) = 1 + 1 / ((m : ℝ) + 2) := by
          rintro ⟨m, hm⟩
          exact hi0 (inBase_inj_idx (Or.inr ⟨k, rfl⟩) (Or.inr ⟨m, by simpa using hm⟩))
        have h1 : ¬∃ m : ℕ, (i : ℝ) + 1 + 1 / ((k : ℝ) + 2) =
            ((n + 1 : ℕ) : ℝ) + 1 + 1 / ((m : ℝ) + 2) := by
          rintro ⟨m, hm⟩
          exact hi1 (inBase_inj_idx (Or.inr ⟨k, rfl⟩) (Or.inr ⟨m, hm⟩))
        rw [fwdBase_other n h0 h1, bwdBase_other n h0 h1]

private theorem fwd_bwd (n : ℕ) {x : ℝ} (hx : inBase x) : fwdBase n (bwdBase n x) = x := by
  rcases hx with ⟨i, rfl | ⟨k, rfl⟩⟩
  · have h0 : ¬∃ k : ℕ, (i : ℝ) + 1 = 1 + 1 / ((k : ℝ) + 2) := by
      rintro ⟨k, hk⟩; exact lim_ne_pt i 0 k (by simpa using hk)
    have h1 : ¬∃ k : ℕ, (i : ℝ) + 1 = ((n + 1 : ℕ) : ℝ) + 1 + 1 / ((k : ℝ) + 2) := by
      rintro ⟨k, hk⟩; exact lim_ne_pt i (n + 1) k hk
    rw [bwdBase_other n h0 h1, fwdBase_other n h0 h1]
  · by_cases hi0 : i = 0
    · subst hi0; simp only [Nat.cast_zero, zero_add]
      rw [bwdBase_zero]
      by_cases hkn : k = n
      · subst k
        simp only [↓reduceIte]
        have h0 : ((n + 1 : ℕ) : ℝ) + 1 + 1 / 2 =
            ((n + 1 : ℕ) : ℝ) + 1 + 1 / (((0 : ℕ) : ℝ) + 2) := by norm_num
        rw [h0, fwdBase_succ]
        simp only [↓reduceIte, one_div]
      · by_cases hkl : k < n
        · simp only [hkn, hkl, ↓reduceIte, fwdBase_zero]
        · simp only [hkn, hkl, ↓reduceIte, fwdBase_zero]
          have h1 : ¬(k - 1 < n) := by omega
          have h2 : k - 1 + 1 = k := by omega
          simp only [h1, ↓reduceIte, h2]
    · by_cases hi1 : i = n + 1
      · subst hi1; rw [bwdBase_succ, fwdBase_succ]
        have h1 : ¬(k + 1 = 0) := by omega
        simp only [h1, ↓reduceIte, Nat.add_sub_cancel]
      · have h0 : ¬∃ m : ℕ, (i : ℝ) + 1 + 1 / ((k : ℝ) + 2) = 1 + 1 / ((m : ℝ) + 2) := by
          rintro ⟨m, hm⟩
          exact hi0 (inBase_inj_idx (Or.inr ⟨k, rfl⟩) (Or.inr ⟨m, by simpa using hm⟩))
        have h1 : ¬∃ m : ℕ, (i : ℝ) + 1 + 1 / ((k : ℝ) + 2) =
            ((n + 1 : ℕ) : ℝ) + 1 + 1 / ((m : ℝ) + 2) := by
          rintro ⟨m, hm⟩
          exact hi1 (inBase_inj_idx (Or.inr ⟨k, rfl⟩) (Or.inr ⟨m, hm⟩))
        rw [bwdBase_other n h0 h1, fwdBase_other n h0 h1]

private def liftMap (g : ℝ → ℝ) (p : ℝ × ℝ) : ℝ × ℝ :=
  if p.2 = 0 then (0, 0) else (p.2 * g (p.1 / p.2), p.2)

private theorem liftMap_inCone {g : ℝ → ℝ} (hg : ∀ x, inBase x → inBase (g x))
    {p : ℝ × ℝ} (hp : inCone p) : inCone (liftMap g p) := by
  rcases hp with rfl | ⟨ht0, ht1, hb⟩
  · left; simp only [liftMap, ↓reduceIte]
  · right
    have htne : p.2 ≠ 0 := ht0.ne'
    simp only [liftMap, htne, ↓reduceIte]
    refine ⟨ht0, ht1, ?_⟩
    rw [mul_div_cancel_left₀ _ htne]
    exact hg _ hb

private theorem continuous_lift_of_local {g : ℝ → ℝ} (hg : ∀ x, inBase x → inBase (g x))
    (B : ℝ) (hB : 0 < B) (hfar : ∀ x, inBase x → B < x → g x = x)
    (hbd : ∀ x, inBase x → x ≤ B → g x ≤ B)
    (hlim : ∀ i : ℕ, ∃ δ > 0, ∀ x, inBase x → |x - ((i : ℝ) + 1)| < δ →
      |g x - ((i : ℝ) + 1)| ≤ 2 * |x - ((i : ℝ) + 1)|) :
    Continuous (fun p : Sp ↦ (⟨liftMap g p.val, liftMap_inCone hg p.property⟩ : Sp)) := by
  refine Continuous.subtype_mk ?_ _
  rw [continuous_iff_continuousAt]
  intro ⟨⟨u, t⟩, hp⟩
  rw [Metric.continuousAt_iff]
  intro ε hε
  rcases hp with h0 | ⟨ht0, ht1, hb⟩
  · rcases Prod.mk.inj h0 with ⟨rfl, rfl⟩
    refine ⟨min (ε / (B + 1)) ε, lt_min (by positivity) hε, ?_⟩
    rintro ⟨⟨u', t'⟩, hp'⟩ hdist
    have hmax : max |u'| |t'| < min (ε / (B + 1)) ε := by
      change dist (u', t') (0, 0) < _ at hdist
      rwa [Prod.dist_eq, Real.dist_eq, Real.dist_eq, sub_zero, sub_zero] at hdist
    have hd1 : |u'| < min (ε / (B + 1)) ε := lt_of_le_of_lt (le_max_left _ _) hmax
    have hd2 : |t'| < min (ε / (B + 1)) ε := lt_of_le_of_lt (le_max_right _ _) hmax
    have hu_eps : |u'| < ε := lt_of_lt_of_le hd1 (min_le_right _ _)
    have ht_eps : |t'| < ε := lt_of_lt_of_le hd2 (min_le_right _ _)
    have ht_B : |t'| < ε / (B + 1) := lt_of_lt_of_le hd2 (min_le_left _ _)
    rcases hp' with h0' | ⟨ht'0, _, hb'⟩
    · rcases Prod.mk.inj h0' with ⟨rfl, rfl⟩
      simpa only [liftMap, ↓reduceIte, dist_self, gt_iff_lt]
    · have ht'ne : t' ≠ 0 := ht'0.ne'
      change dist (liftMap g (u', t')) (liftMap g (0, 0)) < ε
      simp only [liftMap, ht'ne, ↓reduceIte, Prod.dist_eq, Real.dist_eq, sub_zero, max_lt_iff]
      refine ⟨?_, ht_eps⟩
      by_cases hbig : B < u' / t'
      · rw [hfar _ hb' hbig, mul_div_cancel₀ _ ht'ne]
        exact hu_eps
      · have hle : u' / t' ≤ B := not_lt.1 hbig
        have hg_pos : 0 ≤ g (u' / t') := by linarith [one_le_of_inBase (hg _ hb')]
        have hg_le : g (u' / t') ≤ B := hbd _ hb' hle
        rw [abs_of_nonneg (mul_nonneg ht'0.le hg_pos)]
        rw [abs_of_pos ht'0] at ht_B
        have : t' * (B + 1) < ε := (lt_div_iff₀ (by linarith)).1 ht_B
        nlinarith
  · have hbase_cont : ∀ ε₁ > 0, ∃ δ₁ > 0, ∀ x, inBase x → |x - u / t| < δ₁ →
        |g x - g (u / t)| < ε₁ := by
      intro ε₁ hε₁
      rcases hb with ⟨i, hi | ⟨k, hk⟩⟩
      · obtain ⟨δ₀, hδ₀, hlip⟩ := hlim i
        refine ⟨min δ₀ (ε₁ / 2), lt_min hδ₀ (by positivity), fun x hx hxd ↦ ?_⟩
        rw [hi] at hxd ⊢
        have hg_fix : g ((i : ℝ) + 1) = (i : ℝ) + 1 := by
          have := hlip ((i : ℝ) + 1) ⟨i, Or.inl rfl⟩ (by simpa only [sub_self, abs_zero])
          simp only [sub_self, abs_zero, mul_zero] at this
          exact sub_eq_zero.1 (abs_nonpos_iff.1 this)
        rw [hg_fix]
        have h1 := hlip x hx (lt_of_lt_of_le hxd (min_le_left _ _))
        have h2 : |x - ((i : ℝ) + 1)| < ε₁ / 2 := lt_of_lt_of_le hxd (min_le_right _ _)
        linarith
      · have hisol : ∃ δ₁ > 0, ∀ x, inBase x → |x - u / t| < δ₁ → x = u / t := by
          let δ₁ : ℝ := 1 / (((k : ℝ) + 2) * ((k : ℝ) + 3))
          refine ⟨δ₁, by positivity, fun x hx hxd ↦ ?_⟩
          rw [hk] at hxd ⊢
          rcases hx with ⟨j, rfl | ⟨m, rfl⟩⟩
          · exfalso
            have hj : j = i := by
              by_contra hne
              rcases (show j + 1 ≤ i ∨ i + 1 ≤ j by omega) with h | h
              · have h1 : (j : ℝ) + 1 ≤ (i : ℝ) := by exact_mod_cast h
                have h2 : (0 : ℝ) < 1 / ((k : ℝ) + 2) := by positivity
                have h3 : δ₁ < 1 := by
                  dsimp only [δ₁]; rw [div_lt_one (by positivity)]
                  nlinarith [Nat.cast_nonneg (α := ℝ) k]
                rw [abs_lt] at hxd; linarith
              · have h1 : (i : ℝ) + 1 ≤ (j : ℝ) := by exact_mod_cast h
                have h2 : 1 / ((k : ℝ) + 2) ≤ 1 / 2 := by
                  rw [div_le_div_iff₀ (by positivity) (by norm_num)]
                  linarith [Nat.cast_nonneg (α := ℝ) k]
                have h3 : δ₁ < 1 / 2 := by
                  dsimp only [δ₁]; rw [div_lt_div_iff₀ (by positivity) (by norm_num)]
                  nlinarith [Nat.cast_nonneg (α := ℝ) k]
                rw [abs_lt] at hxd; linarith
            subst hj
            have hlt : δ₁ < 1 / ((k : ℝ) + 2) := by
              dsimp only [δ₁]; rw [div_lt_div_iff₀ (by positivity) (by positivity)]
              nlinarith [Nat.cast_nonneg (α := ℝ) k]
            rw [abs_lt] at hxd; linarith
          · have hj : j = i := by
              by_contra hne
              rcases (show j + 1 ≤ i ∨ i + 1 ≤ j by omega) with h | h
              · have h1 : (j : ℝ) + 1 ≤ (i : ℝ) := by exact_mod_cast h
                have h2 : 1 / ((m : ℝ) + 2) ≤ 1 / 2 := by
                  rw [div_le_div_iff₀ (by positivity) (by norm_num)]
                  linarith [Nat.cast_nonneg (α := ℝ) m]
                have h3 : (0 : ℝ) < 1 / ((k : ℝ) + 2) := by positivity
                have h4 : δ₁ < 1 / 2 := by
                  dsimp only [δ₁]; rw [div_lt_div_iff₀ (by positivity) (by norm_num)]
                  nlinarith [Nat.cast_nonneg (α := ℝ) k]
                rw [abs_lt] at hxd; linarith
              · have h1 : (i : ℝ) + 1 ≤ (j : ℝ) := by exact_mod_cast h
                have h2 : 1 / ((k : ℝ) + 2) ≤ 1 / 2 := by
                  rw [div_le_div_iff₀ (by positivity) (by norm_num)]
                  linarith [Nat.cast_nonneg (α := ℝ) k]
                have h3 : (0 : ℝ) < 1 / ((m : ℝ) + 2) := by positivity
                have h4 : δ₁ < 1 / 2 := by
                  dsimp only [δ₁]; rw [div_lt_div_iff₀ (by positivity) (by norm_num)]
                  nlinarith [Nat.cast_nonneg (α := ℝ) k]
                rw [abs_lt] at hxd; linarith
            subst hj
            have hkm : m = k := by
              by_contra hne
              rcases (show m + 1 ≤ k ∨ k + 1 ≤ m by omega) with h | h
              · have hm1 : (m : ℝ) + 1 ≤ (k : ℝ) := by exact_mod_cast h
                have hdiff : δ₁ ≤ 1 / ((m : ℝ) + 2) - 1 / ((k : ℝ) + 2) := by
                  have hle1 : 1 / ((k : ℝ) + 1) ≤ 1 / ((m : ℝ) + 2) := by
                    rw [div_le_div_iff₀ (by positivity) (by positivity)]; linarith
                  have hstep : δ₁ ≤ 1 / ((k : ℝ) + 1) - 1 / ((k : ℝ) + 2) := by
                    dsimp only [δ₁]
                    have p1 : (0 : ℝ) < (k : ℝ) + 1 := by positivity
                    have p2 : (0 : ℝ) < (k : ℝ) + 2 := by positivity
                    rw [div_sub_div _ _ p1.ne' p2.ne',
                      div_le_div_iff₀ (by positivity) (by positivity)]
                    nlinarith
                  linarith
                rw [abs_lt] at hxd; linarith
              · have hk1 : (k : ℝ) + 1 ≤ (m : ℝ) := by exact_mod_cast h
                have hdiff : δ₁ ≤ 1 / ((k : ℝ) + 2) - 1 / ((m : ℝ) + 2) := by
                  have hle1 : 1 / ((m : ℝ) + 2) ≤ 1 / ((k : ℝ) + 3) := by
                    rw [div_le_div_iff₀ (by positivity) (by positivity)]; linarith
                  have hstep : δ₁ = 1 / ((k : ℝ) + 2) - 1 / ((k : ℝ) + 3) := by
                    dsimp only [δ₁]
                    have p2 : (0 : ℝ) < (k : ℝ) + 2 := by positivity
                    have p3 : (0 : ℝ) < (k : ℝ) + 3 := by positivity
                    rw [div_sub_div _ _ p2.ne' p3.ne']; ring
                  linarith
                rw [abs_lt] at hxd; linarith
            subst hkm; rfl
        obtain ⟨δ₁, hδ₁, huniq⟩ := hisol
        exact ⟨δ₁, hδ₁, fun x hx hxd ↦ by rw [huniq x hx hxd, sub_self, abs_zero]; exact hε₁⟩
    have hdiv_cont : ContinuousAt (fun q : ℝ × ℝ ↦ q.1 / q.2) (u, t) :=
      continuousAt_fst.div continuousAt_snd ht0.ne'
    let M : ℝ := |g (u / t)| + 1
    have hM : 0 < M := by positivity
    obtain ⟨δ₁, hδ₁, hg₁⟩ := hbase_cont (ε / (2 * (t + 1))) (by positivity)
    obtain ⟨δ₂, hδ₂, hdiv⟩ := Metric.continuousAt_iff.1 hdiv_cont δ₁ hδ₁
    refine ⟨min (min (t / 2) (ε / (2 * M))) (min δ₂ ε),
      lt_min (lt_min (by positivity) (by positivity)) (lt_min hδ₂ hε), ?_⟩
    rintro ⟨⟨u', t'⟩, hp'⟩ hdist
    have hd_all : max |u' - u| |t' - t| < min (min (t / 2) (ε / (2 * M))) (min δ₂ ε) := by
      change dist (u', t') (u, t) < _ at hdist
      rwa [Prod.dist_eq, Real.dist_eq, Real.dist_eq] at hdist
    have hdt : |t' - t| < min (min (t / 2) (ε / (2 * M))) (min δ₂ ε) :=
      lt_of_le_of_lt (le_max_right _ _) hd_all
    have ht'_pos : 0 < t' := by
      have : |t' - t| < t / 2 := lt_of_lt_of_le hdt ((min_le_left _ _).trans (min_le_left _ _))
      rw [abs_lt] at this; linarith
    have ht'_eps : |t' - t| < ε := lt_of_lt_of_le hdt ((min_le_right _ _).trans (min_le_right _ _))
    have ht'_M : |t' - t| < ε / (2 * M) :=
      lt_of_lt_of_le hdt ((min_le_left _ _).trans (min_le_right _ _))
    have hdist_δ₂ : dist (u', t') (u, t) < δ₂ :=
      lt_of_lt_of_le hdist ((min_le_right _ _).trans (min_le_left _ _))
    have hdiv' : |u' / t' - u / t| < δ₁ := by simpa only [Real.dist_eq] using hdiv hdist_δ₂
    rcases hp' with h0' | ⟨_, ht'1, hb'⟩
    · rcases Prod.mk.inj h0' with ⟨rfl, rfl⟩; linarith
    · have hg' : |g (u' / t') - g (u / t)| < ε / (2 * (t + 1)) := hg₁ _ hb' hdiv'
      change dist (liftMap g (u', t')) (liftMap g (u, t)) < ε
      simp only [liftMap, ht0.ne', ht'_pos.ne', ↓reduceIte, Prod.dist_eq, Real.dist_eq, max_lt_iff]
      refine ⟨?_, ht'_eps⟩
      have htri : |t' * g (u' / t') - t * g (u / t)| ≤
          t' * |g (u' / t') - g (u / t)| + |t' - t| * |g (u / t)| := by
        have h1 : t' * g (u' / t') - t * g (u / t) =
            t' * (g (u' / t') - g (u / t)) + (t' - t) * g (u / t) := by ring
        rw [h1]
        calc |t' * (g (u' / t') - g (u / t)) + (t' - t) * g (u / t)|
            ≤ |t' * (g (u' / t') - g (u / t))| + |(t' - t) * g (u / t)| := abs_add_le _ _
          _ = t' * |g (u' / t') - g (u / t)| + |t' - t| * |g (u / t)| := by
              rw [abs_mul, abs_mul, abs_of_pos ht'_pos]
      have ht'le : t' ≤ t + 1 := by linarith [ht'1]
      have hterm1 : t' * |g (u' / t') - g (u / t)| < ε / 2 := by
        have : (t + 1) * (ε / (2 * (t + 1))) = ε / 2 := by
          have : t + 1 ≠ 0 := by linarith
          field_simp
        nlinarith [abs_nonneg (g (u' / t') - g (u / t))]
      have hterm2 : |t' - t| * |g (u / t)| < ε / 2 := by
        have : |t' - t| * M < ε / 2 := by
          have := (lt_div_iff₀ (show 0 < 2 * M by positivity)).1 ht'_M
          linarith
        nlinarith [abs_nonneg (t' - t)]
      linarith

private theorem fwdBase_local (n : ℕ) :
    (∀ x, inBase x → ((n + 3 : ℕ) : ℝ) < x → fwdBase n x = x) ∧
    (∀ x, inBase x → x ≤ ((n + 3 : ℕ) : ℝ) → fwdBase n x ≤ ((n + 3 : ℕ) : ℝ)) ∧
    (∀ i : ℕ, ∃ δ > 0, ∀ x, inBase x → |x - ((i : ℝ) + 1)| < δ →
      |fwdBase n x - ((i : ℝ) + 1)| ≤ 2 * |x - ((i : ℝ) + 1)|) := by
  refine ⟨?_, ?_, ?_⟩
  · intro x _ hbig
    apply fwdBase_other
    · rintro ⟨k, rfl⟩
      have : 1 / ((k : ℝ) + 2) ≤ 1 := by
        rw [div_le_one (by positivity)]; linarith [Nat.cast_nonneg (α := ℝ) k]
      push_cast at hbig; linarith
    · rintro ⟨k, rfl⟩
      have : 1 / ((k : ℝ) + 2) ≤ 1 := by
        rw [div_le_one (by positivity)]; linarith [Nat.cast_nonneg (α := ℝ) k]
      push_cast at hbig; linarith
  · intro x hx hle
    rcases hx with ⟨i, rfl | ⟨k, rfl⟩⟩
    · rw [fwdBase_other n]
      · exact hle
      · rintro ⟨k, hk⟩; exact lim_ne_pt i 0 k (by simpa using hk)
      · rintro ⟨k, hk⟩; exact lim_ne_pt i (n + 1) k hk
    · by_cases hi0 : i = 0
      · subst hi0; simp only [Nat.cast_zero, zero_add]; rw [fwdBase_zero]
        split_ifs
        · simpa only [one_div, Nat.cast_add, Nat.cast_ofNat, CharP.cast_eq_zero, zero_add] using hle
        · have : 1 / (((k + 1 : ℕ) : ℝ) + 2) ≤ 1 := by
            rw [div_le_one (by positivity)]; linarith [Nat.cast_nonneg (α := ℝ) (k + 1)]
          have hn0 : (0 : ℝ) ≤ (n : ℝ) := Nat.cast_nonneg n
          rw [show ((n + 3 : ℕ) : ℝ) = (n : ℝ) + 3 by push_cast; ring]
          linarith
      · by_cases hi1 : i = n + 1
        · subst hi1; rw [fwdBase_succ]
          split_ifs
          · have : 1 / ((n : ℝ) + 2) ≤ 1 := by
              rw [div_le_one (by positivity)]; linarith [Nat.cast_nonneg (α := ℝ) n]
            push_cast; linarith [Nat.cast_nonneg (α := ℝ) n]
          · have : 1 / (((k - 1 : ℕ) : ℝ) + 2) ≤ 1 := by
              rw [div_le_one (by positivity)]; linarith [Nat.cast_nonneg (α := ℝ) (k - 1)]
            push_cast; linarith
        · rw [fwdBase_other n]
          · exact hle
          · rintro ⟨m, hm⟩
            exact hi0 (inBase_inj_idx (Or.inr ⟨k, rfl⟩) (Or.inr ⟨m, by simpa using hm⟩))
          · rintro ⟨m, hm⟩
            exact hi1 (inBase_inj_idx (Or.inr ⟨k, rfl⟩) (Or.inr ⟨m, hm⟩))
  · intro i
    refine ⟨1 / ((n : ℝ) + 4), by positivity, fun x hx hxd ↦ ?_⟩
    have hδ1 : 1 / ((n : ℝ) + 4) < 1 / 2 := by
      rw [div_lt_div_iff₀ (by positivity) (by norm_num)]; linarith [Nat.cast_nonneg (α := ℝ) n]
    rcases hx with ⟨j, rfl | ⟨k, rfl⟩⟩
    · rw [fwdBase_other n]
      · linarith [abs_nonneg (((j : ℝ) + 1) - ((i : ℝ) + 1))]
      · rintro ⟨k, hk⟩; exact lim_ne_pt j 0 k (by simpa using hk)
      · rintro ⟨k, hk⟩; exact lim_ne_pt j (n + 1) k hk
    · have hj : j = i := by
        by_contra hne
        rcases (show j + 1 ≤ i ∨ i + 1 ≤ j by omega) with h | h
        · have h1 : (j : ℝ) + 1 ≤ (i : ℝ) := by exact_mod_cast h
          have h2 : 1 / ((k : ℝ) + 2) ≤ 1 / 2 := by
            rw [div_le_div_iff₀ (by positivity) (by norm_num)]
            linarith [Nat.cast_nonneg (α := ℝ) k]
          rw [abs_lt] at hxd; linarith
        · have h1 : (i : ℝ) + 1 ≤ (j : ℝ) := by exact_mod_cast h
          have h2 : (0 : ℝ) < 1 / ((k : ℝ) + 2) := by positivity
          rw [abs_lt] at hxd; linarith
      subst j
      by_cases hi0 : i = 0
      · subst hi0; simp only [Nat.cast_zero, zero_add] at hxd ⊢
        rw [fwdBase_zero]
        split_ifs with hlt
        · linarith [abs_nonneg ((1 + 1 / ((k : ℝ) + 2)) - 1)]
        · have h1 : (0 : ℝ) < 1 / (((k + 1 : ℕ) : ℝ) + 2) := by positivity
          have h2 : 1 / (((k + 1 : ℕ) : ℝ) + 2) ≤ 1 / ((k : ℝ) + 2) := by
            rw [div_le_div_iff₀ (by positivity) (by positivity)]
            push_cast; linarith
          rw [show (1 : ℝ) + 1 / (((k + 1 : ℕ) : ℝ) + 2) - 1 = 1 / (((k + 1 : ℕ) : ℝ) + 2) by ring,
            show (1 : ℝ) + 1 / ((k : ℝ) + 2) - 1 = 1 / ((k : ℝ) + 2) by ring,
            abs_of_pos h1, abs_of_pos (by positivity)]
          linarith
      · by_cases hi1 : i = n + 1
        · subst hi1; rw [fwdBase_succ]
          have hkne : k ≠ 0 := by
            rintro rfl
            rw [show ((n + 1 : ℕ) : ℝ) + 1 + 1 / (((0 : ℕ) : ℝ) + 2) - (((n + 1 : ℕ) : ℝ) + 1) =
              1 / 2 by norm_num, abs_of_pos (by norm_num)] at hxd
            linarith
          simp only [hkne, ↓reduceIte]
          have h1 : (0 : ℝ) < 1 / (((k - 1 : ℕ) : ℝ) + 2) := by positivity
          have h2 : 1 / (((k - 1 : ℕ) : ℝ) + 2) ≤ 2 * (1 / ((k : ℝ) + 2)) := by
            rw [mul_one_div, div_le_div_iff₀ (by positivity) (by positivity)]
            have hk1 : ((k - 1 : ℕ) : ℝ) + 1 = (k : ℝ) := by
              exact_mod_cast Nat.sub_add_cancel (Nat.pos_of_ne_zero hkne)
            linarith
          rw [show ((n + 1 : ℕ) : ℝ) + 1 + 1 / (((k - 1 : ℕ) : ℝ) + 2) -
              (((n + 1 : ℕ) : ℝ) + 1) = 1 / (((k - 1 : ℕ) : ℝ) + 2) by ring,
            show ((n + 1 : ℕ) : ℝ) + 1 + 1 / ((k : ℝ) + 2) - (((n + 1 : ℕ) : ℝ) + 1) =
              1 / ((k : ℝ) + 2) by ring,
            abs_of_pos h1, abs_of_pos (by positivity)]
          exact h2
        · rw [fwdBase_other n]
          · linarith [abs_nonneg (((i : ℝ) + 1 + 1 / ((k : ℝ) + 2)) - ((i : ℝ) + 1))]
          · rintro ⟨m, hm⟩
            exact hi0 (inBase_inj_idx (Or.inr ⟨k, rfl⟩) (Or.inr ⟨m, by simpa using hm⟩))
          · rintro ⟨m, hm⟩
            exact hi1 (inBase_inj_idx (Or.inr ⟨k, rfl⟩) (Or.inr ⟨m, hm⟩))

private theorem bwdBase_local (n : ℕ) :
    (∀ x, inBase x → ((n + 3 : ℕ) : ℝ) < x → bwdBase n x = x) ∧
    (∀ x, inBase x → x ≤ ((n + 3 : ℕ) : ℝ) → bwdBase n x ≤ ((n + 3 : ℕ) : ℝ)) ∧
    (∀ i : ℕ, ∃ δ > 0, ∀ x, inBase x → |x - ((i : ℝ) + 1)| < δ →
      |bwdBase n x - ((i : ℝ) + 1)| ≤ 2 * |x - ((i : ℝ) + 1)|) := by
  refine ⟨?_, ?_, ?_⟩
  · intro x _ hbig
    apply bwdBase_other
    · rintro ⟨k, rfl⟩
      have : 1 / ((k : ℝ) + 2) ≤ 1 := by
        rw [div_le_one (by positivity)]; linarith [Nat.cast_nonneg (α := ℝ) k]
      push_cast at hbig; linarith
    · rintro ⟨k, rfl⟩
      have : 1 / ((k : ℝ) + 2) ≤ 1 := by
        rw [div_le_one (by positivity)]; linarith [Nat.cast_nonneg (α := ℝ) k]
      push_cast at hbig; linarith
  · intro x hx hle
    rcases hx with ⟨i, rfl | ⟨k, rfl⟩⟩
    · rw [bwdBase_other n]
      · exact hle
      · rintro ⟨k, hk⟩; exact lim_ne_pt i 0 k (by simpa using hk)
      · rintro ⟨k, hk⟩; exact lim_ne_pt i (n + 1) k hk
    · by_cases hi0 : i = 0
      · subst hi0; simp only [Nat.cast_zero, zero_add]; rw [bwdBase_zero]
        split_ifs
        · push_cast; linarith
        · simpa only [one_div, Nat.cast_add, Nat.cast_ofNat, CharP.cast_eq_zero, zero_add] using hle
        · have : 1 / (((k - 1 : ℕ) : ℝ) + 2) ≤ 1 := by
            rw [div_le_one (by positivity)]; linarith [Nat.cast_nonneg (α := ℝ) (k - 1)]
          have hn0 : (0 : ℝ) ≤ (n : ℝ) := Nat.cast_nonneg n
          rw [show ((n + 3 : ℕ) : ℝ) = (n : ℝ) + 3 by push_cast; ring]
          linarith
      · by_cases hi1 : i = n + 1
        · subst hi1; rw [bwdBase_succ]
          have : 1 / (((k + 1 : ℕ) : ℝ) + 2) ≤ 1 := by
            rw [div_le_one (by positivity)]; linarith [Nat.cast_nonneg (α := ℝ) (k + 1)]
          rw [show ((n + 1 : ℕ) : ℝ) = (n : ℝ) + 1 by push_cast; ring,
            show ((n + 3 : ℕ) : ℝ) = (n : ℝ) + 3 by push_cast; ring]
          linarith
        · rw [bwdBase_other n]
          · exact hle
          · rintro ⟨m, hm⟩
            exact hi0 (inBase_inj_idx (Or.inr ⟨k, rfl⟩) (Or.inr ⟨m, by simpa using hm⟩))
          · rintro ⟨m, hm⟩
            exact hi1 (inBase_inj_idx (Or.inr ⟨k, rfl⟩) (Or.inr ⟨m, hm⟩))
  · intro i
    refine ⟨1 / ((n : ℝ) + 4), by positivity, fun x hx hxd ↦ ?_⟩
    have hδ1 : 1 / ((n : ℝ) + 4) < 1 / 2 := by
      rw [div_lt_div_iff₀ (by positivity) (by norm_num)]; linarith [Nat.cast_nonneg (α := ℝ) n]
    rcases hx with ⟨j, rfl | ⟨k, rfl⟩⟩
    · rw [bwdBase_other n]
      · linarith [abs_nonneg (((j : ℝ) + 1) - ((i : ℝ) + 1))]
      · rintro ⟨k, hk⟩; exact lim_ne_pt j 0 k (by simpa using hk)
      · rintro ⟨k, hk⟩; exact lim_ne_pt j (n + 1) k hk
    · have hj : j = i := by
        by_contra hne
        rcases (show j + 1 ≤ i ∨ i + 1 ≤ j by omega) with h | h
        · have h1 : (j : ℝ) + 1 ≤ (i : ℝ) := by exact_mod_cast h
          have h2 : 1 / ((k : ℝ) + 2) ≤ 1 / 2 := by
            rw [div_le_div_iff₀ (by positivity) (by norm_num)]
            linarith [Nat.cast_nonneg (α := ℝ) k]
          rw [abs_lt] at hxd; linarith
        · have h1 : (i : ℝ) + 1 ≤ (j : ℝ) := by exact_mod_cast h
          have h2 : (0 : ℝ) < 1 / ((k : ℝ) + 2) := by positivity
          rw [abs_lt] at hxd; linarith
      subst j
      by_cases hi0 : i = 0
      · subst hi0; simp only [Nat.cast_zero, zero_add] at hxd ⊢
        rw [bwdBase_zero]
        have hgt : n < k := by
          by_contra hle
          have hkn : (k : ℝ) ≤ (n : ℝ) := by exact_mod_cast not_lt.1 hle
          rw [show (1 : ℝ) + 1 / ((k : ℝ) + 2) - 1 = 1 / ((k : ℝ) + 2) by ring,
            abs_of_pos (by positivity)] at hxd
          have : 1 / ((n : ℝ) + 4) < 1 / ((k : ℝ) + 2) := by
            rw [div_lt_div_iff₀ (by positivity) (by positivity)]; linarith
          linarith
        have h1 : k ≠ n := hgt.ne'
        have h2 : ¬k < n := hgt.not_gt
        simp only [h1, h2, ↓reduceIte]
        have hpos : (0 : ℝ) < 1 / (((k - 1 : ℕ) : ℝ) + 2) := by positivity
        have hle2 : 1 / (((k - 1 : ℕ) : ℝ) + 2) ≤ 2 * (1 / ((k : ℝ) + 2)) := by
          rw [mul_one_div, div_le_div_iff₀ (by positivity) (by positivity)]
          have hk1 : ((k - 1 : ℕ) : ℝ) + 1 = (k : ℝ) := by
            exact_mod_cast Nat.sub_add_cancel (by omega : 1 ≤ k)
          linarith
        rw [show (1 : ℝ) + 1 / (((k - 1 : ℕ) : ℝ) + 2) - 1 = 1 / (((k - 1 : ℕ) : ℝ) + 2) by ring,
          show (1 : ℝ) + 1 / ((k : ℝ) + 2) - 1 = 1 / ((k : ℝ) + 2) by ring,
          abs_of_pos hpos, abs_of_pos (by positivity)]
        exact hle2
      · by_cases hi1 : i = n + 1
        · subst hi1; rw [bwdBase_succ]
          have h1 : (0 : ℝ) < 1 / (((k + 1 : ℕ) : ℝ) + 2) := by positivity
          have h2 : 1 / (((k + 1 : ℕ) : ℝ) + 2) ≤ 1 / ((k : ℝ) + 2) := by
            rw [div_le_div_iff₀ (by positivity) (by positivity)]; push_cast; linarith
          rw [show ((n + 1 : ℕ) : ℝ) + 1 + 1 / (((k + 1 : ℕ) : ℝ) + 2) -
              (((n + 1 : ℕ) : ℝ) + 1) = 1 / (((k + 1 : ℕ) : ℝ) + 2) by ring,
            show ((n + 1 : ℕ) : ℝ) + 1 + 1 / ((k : ℝ) + 2) - (((n + 1 : ℕ) : ℝ) + 1) =
              1 / ((k : ℝ) + 2) by ring,
            abs_of_pos h1, abs_of_pos (by positivity)]
          linarith
        · rw [bwdBase_other n]
          · linarith [abs_nonneg (((i : ℝ) + 1 + 1 / ((k : ℝ) + 2)) - ((i : ℝ) + 1))]
          · rintro ⟨m, hm⟩
            exact hi0 (inBase_inj_idx (Or.inr ⟨k, rfl⟩) (Or.inr ⟨m, by simpa using hm⟩))
          · rintro ⟨m, hm⟩
            exact hi1 (inBase_inj_idx (Or.inr ⟨k, rfl⟩) (Or.inr ⟨m, hm⟩))

private def shift (n : ℕ) : Sp ≃ₜ Sp where
  toFun p := ⟨liftMap (fwdBase n) p.val, liftMap_inCone (fun _ h ↦ fwdBase_inBase n h) p.property⟩
  invFun p := ⟨liftMap (bwdBase n) p.val, liftMap_inCone (fun _ h ↦ bwdBase_inBase n h) p.property⟩
  left_inv := fun ⟨⟨u, t⟩, hp⟩ ↦ by
    apply Subtype.ext
    rcases hp with h0 | ⟨ht0, _, hb⟩
    · rcases Prod.mk.inj h0 with ⟨rfl, rfl⟩; simp only [liftMap, ↓reduceIte]
    · simp only [liftMap, ht0.ne', ↓reduceIte]
      rw [mul_div_cancel_left₀ _ ht0.ne', bwd_fwd n hb, mul_div_cancel₀ _ ht0.ne']
  right_inv := fun ⟨⟨u, t⟩, hp⟩ ↦ by
    apply Subtype.ext
    rcases hp with h0 | ⟨ht0, _, hb⟩
    · rcases Prod.mk.inj h0 with ⟨rfl, rfl⟩; simp only [liftMap, ↓reduceIte]
    · simp only [liftMap, ht0.ne', ↓reduceIte]
      rw [mul_div_cancel_left₀ _ ht0.ne', fwd_bwd n hb, mul_div_cancel₀ _ ht0.ne']
  continuous_toFun :=
    let ⟨h1, h2, h3⟩ := fwdBase_local n
    continuous_lift_of_local (fun _ h ↦ fwdBase_inBase n h) ((n + 3 : ℕ) : ℝ) (by positivity)
      h1 h2 h3
  continuous_invFun :=
    let ⟨h1, h2, h3⟩ := bwdBase_local n
    continuous_lift_of_local (fun _ h ↦ bwdBase_inBase n h) ((n + 3 : ℕ) : ℝ) (by positivity)
      h1 h2 h3

private theorem not_uniquelyHomogeneous : ¬UniquelyHomogeneousSpace Sp := by
  intro h
  let o : Sp := ⟨(0, 0), Or.inl rfl⟩
  have h1 : shift 0 o = o := Subtype.ext (by simp [shift, liftMap, o])
  have h2 : Homeomorph.refl Sp o = o := rfl
  have heq : shift 0 = Homeomorph.refl Sp :=
    (h.out o o).unique h1 h2
  let pt : Sp := ⟨(1 + 1 / 2, 1), Or.inr ⟨zero_lt_one, le_rfl,
    ⟨0, Or.inr ⟨0, by norm_num⟩⟩⟩⟩
  have hpt := congrArg (fun f : Sp ≃ₜ Sp ↦ (f pt).val.1) heq
  change (liftMap (fwdBase 0) (1 + 1 / 2, 1)).1 = 1 + 1 / 2 at hpt
  simp only [liftMap, one_ne_zero, ↓reduceIte, div_one, one_mul] at hpt
  have h0 : (1 : ℝ) + 1 / 2 = 1 + 1 / (((0 : ℕ) : ℝ) + 2) := by norm_num
  rw [h0, fwdBase_zero] at hpt
  norm_num at hpt

private theorem exists_ball_subset_of_compact {K U : Set Sp} (hK : IsCompact K) (hU : IsOpen U)
    (hKU : K ⊆ U) : ∃ δ > 0, ∀ p ∈ K, ∀ q : Sp, dist q p < δ → q ∈ U := by
  choose r hr_pos hr_sub using fun p : K ↦
    Metric.isOpen_iff.1 hU p.val (hKU p.property)
  obtain ⟨t, ht⟩ := hK.elim_finite_subcover (fun p : K ↦ ball p.val (r p / 2))
    (fun _ ↦ isOpen_ball) (fun x hx ↦ mem_iUnion.2
      ⟨⟨x, hx⟩, mem_ball_self (by linarith [hr_pos ⟨x, hx⟩])⟩)
  by_cases hte : t.Nonempty
  · refine ⟨t.inf' hte (fun p ↦ r p / 2), (Finset.lt_inf'_iff hte).2 fun p _ ↦
      by linarith [hr_pos p], fun p hp q hq ↦ ?_⟩
    obtain ⟨p₀, hp₀t, hp₀⟩ := mem_iUnion₂.1 (ht hp)
    have hδle : t.inf' hte (fun p ↦ r p / 2) ≤ r p₀ / 2 := Finset.inf'_le _ hp₀t
    apply hr_sub p₀
    rw [mem_ball] at hp₀ ⊢
    calc dist q p₀.val ≤ dist q p + dist p p₀.val := dist_triangle q p p₀.val
      _ < t.inf' hte (fun p ↦ r p / 2) + r p₀ / 2 := add_lt_add hq hp₀
      _ ≤ r p₀ / 2 + r p₀ / 2 := by linarith
      _ = r p₀ := by ring
  · refine ⟨1, zero_lt_one, fun p hp _ _ ↦ ?_⟩
    have := ht hp
    rw [Finset.not_nonempty_iff_eq_empty.1 hte] at this
    simp only [Finset.notMem_empty, iUnion_of_empty, iUnion_empty, mem_empty_iff_false] at this

private theorem shift_tendsto :
    @Tendsto ℕ (Sp ≃ₜ Sp) shift atTop
      (@nhds _ (compactOpenHomeoTopology Sp) (Homeomorph.refl Sp)) := by
  let _ : TopologicalSpace (Sp ≃ₜ Sp) := compactOpenHomeoTopology Sp
  rw [nhds_induced, tendsto_comap_iff, ContinuousMap.tendsto_nhds_compactOpen]
  intro K hK U hU hKU
  obtain ⟨δ, hδ, hδU⟩ := exists_ball_subset_of_compact hK hU (fun x hx ↦ hKU hx)
  let Kfar : Set Sp := K ∩ {p : Sp | δ / 4 ≤ p.val.1 ∨ δ / 4 ≤ p.val.2}
  have hKfar_compact : IsCompact Kfar :=
    hK.inter_right ((isClosed_le continuous_const (continuous_fst.comp continuous_subtypeVal)).union
      (isClosed_le continuous_const (continuous_snd.comp continuous_subtypeVal)))
  have hKfar_pos : ∀ p ∈ Kfar, 0 < p.val.2 := by
    rintro ⟨⟨u, t⟩, hp⟩ ⟨_, hfar⟩
    rcases hp with h0 | ⟨ht0, _, _⟩
    · rcases Prod.mk.inj h0 with ⟨rfl, rfl⟩
      rcases hfar with h | h <;> dsimp only at h <;> linarith
    · exact ht0
  have hratio_cont : ContinuousOn (fun p : Sp ↦ p.val.1 / p.val.2) Kfar :=
    (continuous_fst.comp continuous_subtypeVal).continuousOn.div
      (continuous_snd.comp continuous_subtypeVal).continuousOn
      (fun p hp ↦ (hKfar_pos p hp).ne')
  obtain ⟨R, hR⟩ := (hKfar_compact.image_of_continuousOn hratio_cont).isBounded.subset_closedBall 0
  let M : ℕ := Nat.ceil (max R (4 / δ)) + 2
  filter_upwards [eventually_ge_atTop M] with n hn
  intro ⟨⟨u, t⟩, hp⟩ hpK
  have hmemU : ∀ q : Sp, dist q ⟨(u, t), hp⟩ < δ → q ∈ U := fun q hq ↦ hδU _ hpK q hq
  change shift n ⟨(u, t), hp⟩ ∈ U
  rcases hp with h0 | ⟨ht0, ht1, hb⟩
  · rcases Prod.mk.inj h0 with ⟨rfl, rfl⟩
    exact hmemU _ (by simp [shift, liftMap, hδ])
  · apply hmemU
    change dist (liftMap (fwdBase n) (u, t)) (u, t) < δ
    simp only [liftMap, ht0.ne', ↓reduceIte, Prod.dist_eq, Real.dist_eq, sub_self, abs_zero,
      max_lt_iff]
    refine ⟨?_, hδ⟩
    rcases hb with ⟨i, hi | ⟨k, hk⟩⟩
    · have hfix : fwdBase n (u / t) = u / t := by
        rw [hi]; apply fwdBase_other
        · rintro ⟨k, hk'⟩; exact lim_ne_pt i 0 k (by simpa using hk')
        · rintro ⟨k, hk'⟩; exact lim_ne_pt i (n + 1) k hk'
      rw [hfix, mul_div_cancel₀ _ ht0.ne', sub_self, abs_zero]; exact hδ
    · by_cases hi0 : i = 0
      · subst hi0; simp only [Nat.cast_zero, zero_add] at hk
        rw [hk, fwdBase_zero]
        by_cases hkn : k < n
        · simp only [hkn, ↓reduceIte, ← hk, mul_div_cancel₀ _ ht0.ne', sub_self, abs_zero]; exact hδ
        · simp only [hkn, ↓reduceIte]
          have hu_eq : u = t * (1 + 1 / ((k : ℝ) + 2)) := by rw [← hk, mul_div_cancel₀ _ ht0.ne']
          rw [hu_eq, ← mul_sub, abs_mul, abs_of_pos ht0]
          have hsub : |(1 + 1 / (((k + 1 : ℕ) : ℝ) + 2)) - (1 + 1 / ((k : ℝ) + 2))| ≤
              1 / ((n : ℝ) + 2) := by
            have p1 : (0 : ℝ) < 1 / (((k + 1 : ℕ) : ℝ) + 2) := by positivity
            have p2 : (0 : ℝ) < 1 / ((k : ℝ) + 2) := by positivity
            have hle : 1 / (((k + 1 : ℕ) : ℝ) + 2) ≤ 1 / ((k : ℝ) + 2) := by
              rw [div_le_div_iff₀ (by positivity) (by positivity)]; push_cast; linarith
            rw [show (1 + 1 / (((k + 1 : ℕ) : ℝ) + 2)) - (1 + 1 / ((k : ℝ) + 2)) =
              -(1 / ((k : ℝ) + 2) - 1 / (((k + 1 : ℕ) : ℝ) + 2)) by ring, abs_neg,
              abs_of_nonneg (by linarith)]
            have hkn' : (n : ℝ) ≤ (k : ℝ) := by exact_mod_cast not_lt.1 hkn
            have : 1 / ((k : ℝ) + 2) ≤ 1 / ((n : ℝ) + 2) := by
              rw [div_le_div_iff₀ (by positivity) (by positivity)]; linarith
            linarith
          have hnδ : 1 / ((n : ℝ) + 2) < δ := by
            have hM1 : 4 / δ ≤ (n : ℝ) := by
              have h1 : (Nat.ceil (max R (4 / δ)) : ℝ) ≤ (n : ℝ) := by
                exact_mod_cast (show Nat.ceil (max R (4 / δ)) ≤ n by omega)
              exact (le_max_right R (4 / δ)).trans ((Nat.le_ceil _).trans h1)
            rw [div_lt_iff₀ (by positivity)]
            have : 4 ≤ δ * (n : ℝ) := by
              have := (div_le_iff₀ hδ).1 hM1; linarith
            linarith
          nlinarith
      · by_cases hi1 : i = n + 1
        · subst hi1
          have hnot_far : (⟨(u, t), Or.inr ⟨ht0, ht1, ⟨n + 1, Or.inr ⟨k, hk⟩⟩⟩⟩ : Sp) ∉ Kfar := by
            intro hmem
            have hrb := hR ⟨_, hmem, rfl⟩
            simp only [mem_closedBall_zero_iff, Real.norm_eq_abs] at hrb
            have h1 : (n : ℝ) + 2 < u / t := by
              rw [hk]
              have hkpos : (0 : ℝ) < 1 / ((k : ℝ) + 2) := by positivity
              push_cast; linarith
            have h2 : R ≤ (n : ℝ) := by
              have h3 : (Nat.ceil (max R (4 / δ)) : ℝ) ≤ (n : ℝ) := by
                exact_mod_cast (show Nat.ceil (max R (4 / δ)) ≤ n by omega)
              exact (le_max_left R (4 / δ)).trans ((Nat.le_ceil _).trans h3)
            rw [abs_of_pos (by linarith [Nat.cast_nonneg (α := ℝ) n])] at hrb
            linarith
          have hsmall : u < δ / 4 ∧ t < δ / 4 := by
            by_contra hnot
            apply hnot_far
            refine ⟨hpK, ?_⟩
            by_cases hu : δ / 4 ≤ u
            · exact Or.inl hu
            · exact Or.inr (not_lt.1 fun ht' ↦ hnot ⟨not_le.1 hu, ht'⟩)
          have hu_pos : 0 < u := by
            have : 1 ≤ u / t := one_le_of_inBase ⟨n + 1, Or.inr ⟨k, hk⟩⟩
            have := (le_div_iff₀ ht0).1 this
            linarith
          rw [hk, fwdBase_succ]
          split_ifs with hk0
          · have h1 : t * (1 + 1 / ((n : ℝ) + 2)) < δ / 2 := by
              have : 1 / ((n : ℝ) + 2) ≤ 1 := by
                rw [div_le_one (by positivity)]; linarith [Nat.cast_nonneg (α := ℝ) n]
              nlinarith
            have hpos : 0 ≤ t * (1 + 1 / ((n : ℝ) + 2)) := by positivity
            rw [abs_lt]; constructor <;> linarith
          · have hu_eq : u = t * (((n + 1 : ℕ) : ℝ) + 1 + 1 / ((k : ℝ) + 2)) := by
              rw [← hk, mul_div_cancel₀ _ ht0.ne']
            rw [hu_eq, ← mul_sub, abs_mul, abs_of_pos ht0]
            have hdiff : |(((n + 1 : ℕ) : ℝ) + 1 + 1 / (((k - 1 : ℕ) : ℝ) + 2)) -
                (((n + 1 : ℕ) : ℝ) + 1 + 1 / ((k : ℝ) + 2))| ≤ 1 := by
              have p1 : (0 : ℝ) < 1 / (((k - 1 : ℕ) : ℝ) + 2) := by positivity
              have p2 : 1 / (((k - 1 : ℕ) : ℝ) + 2) ≤ 1 := by
                rw [div_le_one (by positivity)]; linarith [Nat.cast_nonneg (α := ℝ) (k - 1)]
              have p3 : (0 : ℝ) < 1 / ((k : ℝ) + 2) := by positivity
              have p4 : 1 / ((k : ℝ) + 2) ≤ 1 := by
                rw [div_le_one (by positivity)]; linarith [Nat.cast_nonneg (α := ℝ) k]
              rw [show (((n + 1 : ℕ) : ℝ) + 1 + 1 / (((k - 1 : ℕ) : ℝ) + 2)) -
                  (((n + 1 : ℕ) : ℝ) + 1 + 1 / ((k : ℝ) + 2)) =
                  1 / (((k - 1 : ℕ) : ℝ) + 2) - 1 / ((k : ℝ) + 2) by ring, abs_le]
              constructor <;> linarith
            nlinarith
        · have hfix : fwdBase n (u / t) = u / t := by
            rw [hk]; apply fwdBase_other
            · rintro ⟨m, hm⟩
              exact hi0 (inBase_inj_idx (Or.inr ⟨k, rfl⟩) (Or.inr ⟨m, by simpa using hm⟩))
            · rintro ⟨m, hm⟩
              exact hi1 (inBase_inj_idx (Or.inr ⟨k, rfl⟩) (Or.inr ⟨m, hm⟩))
          rw [hfix, mul_div_cancel₀ _ ht0.ne', sub_self, abs_zero]; exact hδ

private theorem not_compactOpen : ¬CompactOpenHomeoGroup Sp := by
  intro hco
  let _ : TopologicalSpace (Sp ≃ₜ Sp) := compactOpenHomeoTopology Sp
  have hinv : Tendsto (fun n ↦ (shift n).symm) atTop (𝓝 (Homeomorph.refl Sp)) :=
    (hco.continuous_symm.tendsto (Homeomorph.refl Sp)).comp shift_tendsto
  rw [nhds_induced, tendsto_comap_iff, ContinuousMap.tendsto_nhds_compactOpen] at hinv
  let seq : OnePoint ℕ → Sp := fun z ↦
    z.elim ⟨(1, 1), Or.inr ⟨zero_lt_one, le_rfl, ⟨0, Or.inl (by norm_num)⟩⟩⟩
      fun k ↦ ⟨(1 + 1 / ((k : ℝ) + 2), 1), Or.inr ⟨zero_lt_one, le_rfl,
        ⟨0, Or.inr ⟨k, by simp only [one_div, div_one, CharP.cast_eq_zero, zero_add]⟩⟩⟩⟩
  have hseq_cont : Continuous seq := by
    rw [OnePoint.continuous_iff_from_nat]
    refine tendsto_subtype_rng.2 ?_
    have h0 : Tendsto (fun k : ℕ ↦ (1 : ℝ) / ((k : ℝ) + 2)) atTop (𝓝 0) := by
      have h := (tendsto_one_div_add_atTop_nhds_zero_nat (𝕜 := ℝ)).comp (tendsto_add_atTop_nat 1)
      refine h.congr fun k ↦ ?_
      dsimp only [Function.comp_apply]
      push_cast; ring_nf
    have h1 : Tendsto (fun k : ℕ ↦ (1 : ℝ) + 1 / ((k : ℝ) + 2)) atTop (𝓝 (1 + 0)) :=
      tendsto_const_nhds.add h0
    rw [add_zero] at h1
    exact h1.prodMk_nhds tendsto_const_nhds
  let K : Set Sp := range seq
  have hK : IsCompact K := isCompact_range hseq_cont
  let U : Set Sp := {p : Sp | 1 / 2 < p.val.2 ∧ p.val.1 < 2 * p.val.2}
  have hU : IsOpen U :=
    (isOpen_lt continuous_const (continuous_snd.comp continuous_subtypeVal)).inter
      (isOpen_lt (continuous_fst.comp continuous_subtypeVal)
        (continuous_const.mul (continuous_snd.comp continuous_subtypeVal)))
  have hKU : MapsTo (Homeomorph.refl Sp).toContinuousMap K U := by
    rintro _ ⟨t, rfl⟩
    cases t with
    | infty => exact ⟨by dsimp [seq]; norm_num, by dsimp [seq]; norm_num⟩
    | coe k =>
      have : 1 / ((k : ℝ) + 2) ≤ 1 / 2 := by
        rw [div_le_div_iff₀ (by positivity) (by norm_num)]
        linarith [Nat.cast_nonneg (α := ℝ) k]
      exact ⟨by dsimp [seq]; norm_num, by dsimp [seq]; linarith⟩
  obtain ⟨n, hn⟩ := (hinv K hK U hU hKU).exists
  have hmem : (shift n).symm (seq (n : OnePoint ℕ)) ∈ U := hn ⟨(n : OnePoint ℕ), rfl⟩
  have hval : ((shift n).symm (seq (n : OnePoint ℕ))).val = (((n + 1 : ℕ) : ℝ) + 1 + 1 / 2, 1) := by
    change liftMap (bwdBase n) (1 + 1 / ((n : ℝ) + 2), 1) = _
    simp only [liftMap, one_ne_zero, ↓reduceIte, div_one, one_mul, bwdBase_zero]
  have hlt : ((shift n).symm (seq (n : OnePoint ℕ))).val.1 <
      2 * ((shift n).symm (seq (n : OnePoint ℕ))).val.2 := hmem.2
  rw [hval] at hlt
  dsimp only at hlt
  push_cast at hlt
  linarith [Nat.cast_nonneg (α := ℝ) n]

/-- Solution to TBE-OP-5113. -/
theorem proved : HomeomorphismGroupsRowMUA4x100NotCompactOpenHomeoGroupAndNotUniquelyHomogH848AE1 :=
  ⟨Sp, inferInstance, not_compactOpen, preconnected, inferInstance, inferInstance,
    not_uniquelyHomogeneous⟩

end TopologyByExample.OpenProblems.Solutions.TbeOp5113

end
end _Consolidated_003

-- Source: TbeOp5050.lean
section _Consolidated_004

/-!
# Solution to TBE-OP-5050

Resolves `HomeomorphismGroupsRowMUA3x037BihomogeneousAndHomeomorphismFixedPointPropHFAFAC7` in the
affirmative using `RealProjectiveCoLine.RP2`, the real projective plane with the co-line topology.

* `RP2` is `T1` (hence `T0`), bihomogeneous (`RealProjectiveCoLine.bihomogeneous`), and has the
  homeomorphism fixed-point property (`RealProjectiveCoLine.hfpp`).
* `RP2` is not countable dense homogeneous: the parabola `D₂ = {[n : n² : 1] | n : ℕ}` is
  countable dense with no three distinct collinear points, while `D₁ = D₂ ∪ {[0:0:1], [1:0:1],
  [2:0:1]}` is countable dense and contains three distinct collinear points; every homeomorphism
  preserves projective lines (`RealProjectiveCoLine.isLine_image_homeo`).

This file was written by Gemini (Google DeepMind's AI model, via Antigravity) working
under the direction of Lucas Wiman (lucaswiman).
-/

@[expose] public section

namespace TopologyByExample.OpenProblems.Solutions.TbeOp5050

open Set Function
open TopologyByExample.OpenProblems.FrontierMined
open TopologyByExample.OpenProblems.Solutions.RealProjectiveCoLine

/-- Points `[n : n² : 1]` along the standard parabola in `RP2`. -/
def parabPt (n : ℕ) : RP2 :=
  aff (n : ℝ) ((n : ℝ) ^ 2)

private theorem parabPt_injective : Injective parabPt := fun m n h ↦ by
  obtain ⟨c, _, hc⟩ := mkPt_eq_iff.1 h
  have h2 : (1 : ℝ) = c * 1 := by simpa [Pi.smul_apply] using congrFun hc 2
  have hc1 : c = 1 := by linarith
  subst hc1
  have h0 : (m : ℝ) = 1 * (n : ℝ) := by simpa only [one_mul, Nat.cast_inj, Fin.isValue,
      Matrix.cons_val_zero, Pi.smul_apply, smul_eq_mul] using congrFun hc 0
  exact Nat.cast_injective (by linarith : (m : ℝ) = (n : ℝ))

private theorem parabPt_not_collinear {m n k : ℕ} (hmn : m ≠ n) (hmk : m ≠ k) (hnk : n ≠ k)
    {L : Set RP2} (hL : IsLine L) (hm : parabPt m ∈ L) (hn : parabPt n ∈ L) :
    parabPt k ∉ L := by
  intro hk
  obtain ⟨a, ha, rfl⟩ := hL
  have hm' : a 0 * (m : ℝ) + a 1 * (m : ℝ) ^ 2 + a 2 = 0 := by
    have : dot3 a ![((m : ℝ)), (m : ℝ) ^ 2, 1] = 0 := hm
    simpa only [Fin.isValue, dot3, Matrix.cons_val_zero, Matrix.cons_val_one, Matrix.cons_val,
        mul_one] using this
  have hn' : a 0 * (n : ℝ) + a 1 * (n : ℝ) ^ 2 + a 2 = 0 := by
    have : dot3 a ![((n : ℝ)), (n : ℝ) ^ 2, 1] = 0 := hn
    simpa only [Fin.isValue, dot3, Matrix.cons_val_zero, Matrix.cons_val_one, Matrix.cons_val,
        mul_one] using this
  have hk' : a 0 * (k : ℝ) + a 1 * (k : ℝ) ^ 2 + a 2 = 0 := by
    have : dot3 a ![((k : ℝ)), (k : ℝ) ^ 2, 1] = 0 := hk
    simpa only [Fin.isValue, dot3, Matrix.cons_val_zero, Matrix.cons_val_one, Matrix.cons_val,
        mul_one] using this
  have hmnr : (m : ℝ) - (n : ℝ) ≠ 0 := sub_ne_zero.2 (Nat.cast_injective.ne hmn)
  have hmkr : (m : ℝ) - (k : ℝ) ≠ 0 := sub_ne_zero.2 (Nat.cast_injective.ne hmk)
  have hnkr : (n : ℝ) - (k : ℝ) ≠ 0 := sub_ne_zero.2 (Nat.cast_injective.ne hnk)
  have h1 : ((m : ℝ) - (n : ℝ)) * (a 0 + a 1 * ((m : ℝ) + (n : ℝ))) = 0 := by
    linear_combination hm' - hn'
  have h2 : ((m : ℝ) - (k : ℝ)) * (a 0 + a 1 * ((m : ℝ) + (k : ℝ))) = 0 := by
    linear_combination hm' - hk'
  have h1' : a 0 + a 1 * ((m : ℝ) + (n : ℝ)) = 0 := (mul_eq_zero.1 h1).resolve_left hmnr
  have h2' : a 0 + a 1 * ((m : ℝ) + (k : ℝ)) = 0 := (mul_eq_zero.1 h2).resolve_left hmkr
  have h3 : a 1 * ((n : ℝ) - (k : ℝ)) = 0 := by linear_combination h1' - h2'
  have ha1 : a 1 = 0 := (mul_eq_zero.1 h3).resolve_right hnkr
  have ha0 : a 0 = 0 := by rw [ha1] at h1'; linarith
  have ha2 : a 2 = 0 := by rw [ha0, ha1] at hm'; linarith
  apply ha
  funext i
  fin_cases i <;> assumption

private theorem dense_range_parabPt : Dense (range parabPt) := by
  rw [dense_iff_inter_open]
  intro U hUo hUne
  have hFc : IsClosed Uᶜ := hUo.isClosed_compl
  have hFne : Uᶜ ≠ univ := by
    intro h
    obtain ⟨x, hx⟩ := hUne
    have : x ∈ Uᶜ := by rw [h]; trivial
    exact this hx
  obtain ⟨Ls, S, hLs, hL, hS, hUceq⟩ :=
    (isClosed_iff_isCoLineClosed.1 hFc).resolve_left hFne
  have hpre_line : ∀ L ∈ Ls, {n : ℕ | parabPt n ∈ L}.Finite := fun L hLLs ↦ by
    by_contra hinf
    have hInf : {n : ℕ | parabPt n ∈ L}.Infinite := hinf
    obtain ⟨m, hm⟩ := hInf.nonempty
    obtain ⟨n, hn, hnm⟩ := (hInf.sdiff (finite_singleton m)).nonempty
    obtain ⟨k, hk, hknm⟩ := (hInf.sdiff ((finite_singleton m).union (finite_singleton n))).nonempty
    have hmn : m ≠ n := fun h ↦ hnm (by simp only [h, mem_singleton_iff])
    have hmk : m ≠ k := fun h ↦ hknm (by simp [h])
    have hnk : n ≠ k := fun h ↦ hknm (by simp [h])
    exact parabPt_not_collinear hmn hmk hnk (hL L hLLs) hm hn hk
  have hpre_all : {n : ℕ | parabPt n ∈ Uᶜ}.Finite := by
    have hsub : {n : ℕ | parabPt n ∈ Uᶜ} ⊆
        (⋃ L ∈ Ls, {n : ℕ | parabPt n ∈ L}) ∪ (parabPt ⁻¹' S) := by
      intro n hn
      rw [hUceq] at hn
      rcases hn with hL' | hS'
      · obtain ⟨L, hLLs, hnL⟩ := mem_iUnion₂.1 hL'
        exact Or.inl (mem_iUnion₂.2 ⟨L, hLLs, hnL⟩)
      · exact Or.inr hS'
    exact ((hLs.biUnion hpre_line).union (hS.preimage parabPt_injective.injOn)).subset hsub
  obtain ⟨n, hn⟩ := (infinite_univ.sdiff hpre_all).nonempty
  have hnU : parabPt n ∈ U := by
    by_contra hnot
    exact hn.2 hnot
  exact ⟨parabPt n, hnU, n, rfl⟩

/-- `RealProjectiveCoLine.RP2` is not countable dense homogeneous. -/
theorem not_cdh : ¬CountableDenseHomogeneousSpace RP2 := by
  intro hcdh
  let D2 : Set RP2 := range parabPt
  let p0 : RP2 := aff 0 0
  let p1 : RP2 := aff 1 0
  let p2 : RP2 := aff 2 0
  let D1 : Set RP2 := insert p0 (insert p1 (insert p2 D2))
  have hD2c : D2.Countable := countable_range _
  have hD2d : Dense D2 := dense_range_parabPt
  have hD1c : D1.Countable := ((hD2c.insert p2).insert p1).insert p0
  have hD1d : Dense D1 := hD2d.mono fun x hx ↦ Or.inr (Or.inr (Or.inr hx))
  obtain ⟨h, hh⟩ := hcdh.out D1 D2 hD1c hD1d hD2c hD2d
  let L0 : Set RP2 := lineSet ![0, 1, 0]
  have hL0 : IsLine L0 := ⟨![0, 1, 0], fun h' ↦ by
    have := congrFun h' 1; norm_num at this, rfl⟩
  have hL' : IsLine (h '' L0) := isLine_image_homeo h hL0
  have hp0L : p0 ∈ L0 := by change dot3 ![0, 1, 0] ![0, 0, 1] = 0; simp only [dot3, Fin.isValue,
      Matrix.cons_val_zero, mul_zero, Matrix.cons_val_one, add_zero, Matrix.cons_val, mul_one]
  have hp1L : p1 ∈ L0 := by change dot3 ![0, 1, 0] ![1, 0, 1] = 0; simp only [dot3, Fin.isValue,
      Matrix.cons_val_zero, mul_one, Matrix.cons_val_one, mul_zero, add_zero, Matrix.cons_val]
  have hp2L : p2 ∈ L0 := by change dot3 ![0, 1, 0] ![2, 0, 1] = 0; simp only [dot3, Fin.isValue,
      Matrix.cons_val_zero, zero_mul, Matrix.cons_val_one, mul_zero, add_zero, Matrix.cons_val,
      mul_one]
  have hp0_mem : h p0 ∈ D2 := hh ▸ ⟨p0, mem_insert p0 _, rfl⟩
  have hp1_mem : h p1 ∈ D2 := hh ▸ ⟨p1, mem_insert_of_mem _ (mem_insert p1 _), rfl⟩
  have hp2_mem : h p2 ∈ D2 :=
    hh ▸ ⟨p2, mem_insert_of_mem _ (mem_insert_of_mem _ (mem_insert p2 _)), rfl⟩
  obtain ⟨m, hm⟩ := hp0_mem
  obtain ⟨n, hn⟩ := hp1_mem
  obtain ⟨k, hk⟩ := hp2_mem
  have haff_ne : ∀ x y : ℝ, x ≠ y → aff x 0 ≠ aff y 0 := fun x y hxy heq ↦ by
    obtain ⟨c, _, hc⟩ := mkPt_eq_iff.1 heq
    have h2 : (1 : ℝ) = c * 1 := by simpa only [mul_one, Fin.isValue, Matrix.cons_val,
        Pi.smul_apply, smul_eq_mul] using congrFun hc 2
    have hc1 : c = 1 := by linarith
    subst hc1
    have h0 : x = 1 * y := by simpa only [one_mul, Fin.isValue, Matrix.cons_val_zero,
        Pi.smul_apply, smul_eq_mul] using congrFun hc 0
    exact hxy (by linarith)
  have hmn : m ≠ n := fun h' ↦ haff_ne 0 1 (by norm_num) (h.injective (by rw [← hm, ← hn, h']))
  have hmk : m ≠ k := fun h' ↦ haff_ne 0 2 (by norm_num) (h.injective (by rw [← hm, ← hk, h']))
  have hnk : n ≠ k := fun h' ↦ haff_ne 1 2 (by norm_num) (h.injective (by rw [← hn, ← hk, h']))
  exact parabPt_not_collinear hmn hmk hnk hL' (hm ▸ ⟨p0, hp0L, rfl⟩)
    (hn ▸ ⟨p1, hp1L, rfl⟩) (hk ▸ ⟨p2, hp2L, rfl⟩)

/-- TBE-OP-5050 holds: `RealProjectiveCoLine.RP2` is a `T0`, bihomogeneous space with the
homeomorphism fixed-point property that is not countable dense homogeneous. -/
theorem proved :
    HomeomorphismGroupsRowMUA3x037BihomogeneousAndHomeomorphismFixedPointPropHFAFAC7 :=
  ⟨RP2, inferInstance, bihomogeneous, not_cdh, hfpp, inferInstance⟩

end TopologyByExample.OpenProblems.Solutions.TbeOp5050

end
end _Consolidated_004

-- Source: TbeOp5116.lean
section _Consolidated_005

/-!
# Solution to TBE-OP-5116

Resolves `HomeomorphismGroupsRowMUA3x103BihomogeneousAndNotStrongly2HomogeneousAndHH5DE226` in the
affirmative using `RP2 × RP2`, the product of two copies of `RealProjectiveCoLine.RP2`.

* `RP2 × RP2` is `T1` (hence `T0`) and bihomogeneous (coordinatewise from `RP2`).
* The maximal proper irreducible closed subsets of `RP2 × RP2` are precisely the vertical and
  horizontal line cylinders `L ×ˢ univ` and `univ ×ˢ L`. Two distinct cylinders belong to the same
  factor iff their intersection is contained in a third maximal proper irreducible closed set.
* Consequently, every autohomeomorphism `h : (RP2 × RP2) ≃ₜ (RP2 × RP2)` either splits as
  `(p, q) ↦ (f p, g q)` or as `(p, q) ↦ (g q, f p)` for autohomeomorphisms `f, g : RP2 ≃ₜ RP2`.
* In both cases `h` has a fixed point (via `RealProjectiveCoLine.hfpp` applied to `f`, `g`, or
  `f.trans g`), while no autohomeomorphism can send `((a, a), (a, b))` to `((a, a), (b, b))`.

This file was written by Gemini (Google DeepMind's AI model, via Antigravity) working
under the direction of Lucas Wiman (lucaswiman).
-/

@[expose] public section

namespace TopologyByExample.OpenProblems.Solutions.TbeOp5116

open Set Function
open TopologyByExample.OpenProblems.FrontierMined
open TopologyByExample.OpenProblems.Solutions.RealProjectiveCoLine

/-- The product of two copies of `RealProjectiveCoLine.RP2`. -/
abbrev ProdRP2 : Type := RP2 × RP2

/-- `ProdRP2` is bihomogeneous (coordinatewise from `RP2`). -/
theorem bihomogeneous : BihomogeneousSpace ProdRP2 := by
  refine ⟨fun x y ↦ ?_⟩
  obtain ⟨h₁, h₁xy, h₁yx⟩ := RealProjectiveCoLine.bihomogeneous.out x.1 y.1
  obtain ⟨h₂, h₂xy, h₂yx⟩ := RealProjectiveCoLine.bihomogeneous.out x.2 y.2
  exact ⟨h₁.prodCongr h₂, Prod.ext h₁xy h₂xy, Prod.ext h₁yx h₂yx⟩

private theorem horiz_line_inj {y₁ y₂ : ℝ}
    (h : lineSet ![0, 1, -y₁] = lineSet ![0, 1, -y₂]) : y₁ = y₂ := by
  have hm : aff 0 y₁ ∈ lineSet ![0, 1, -y₂] :=
    h ▸ (by change dot3 ![0, 1, -y₁] ![0, y₁, 1] = 0; simp [dot3])
  have : dot3 ![0, 1, -y₂] ![0, y₁, 1] = 0 := hm
  simp only [dot3, Matrix.cons_val_zero, Matrix.cons_val_one, Matrix.cons_val] at this
  linarith

private theorem exists_not_mem_finite_lines_points {Ls : Set (Set RP2)} {S : Set RP2}
    (hLs : Ls.Finite) (hL : ∀ L ∈ Ls, IsLine L) (hS : S.Finite) :
    ∃ p : RP2, p ∉ (⋃ L ∈ Ls, L) ∪ S := by
  let hy : ℝ → Set RP2 := fun y ↦ lineSet ![0, 1, -y]
  have hhy_inj : Injective hy := fun _ _ h ↦ horiz_line_inj h
  have hpre : (hy ⁻¹' Ls).Finite := hLs.preimage hhy_inj.injOn
  obtain ⟨y, hyNot⟩ := (infinite_univ.sdiff hpre).nonempty
  have hyLs : hy y ∉ Ls := hyNot.2
  have ha : (![0, 1, -y] : Vec3) ≠ 0 := fun h ↦ by
    have := congrFun h 1; norm_num at this
  have hinter_fin : (hy y ∩ ((⋃ L ∈ Ls, L) ∪ S)).Finite := by
    rw [inter_union_distrib_left, inter_iUnion₂]
    refine (hLs.biUnion fun M hM ↦ ?_).union (hS.subset inter_subset_right)
    have hne : hy y ≠ M := fun h ↦ hyLs (h ▸ hM)
    obtain ⟨b, hb, rfl⟩ := hL M hM
    obtain ⟨p, hp⟩ := lineSet_inter_eq_singleton ha hb hne
    rw [hp]
    exact finite_singleton p
  obtain ⟨p, hpL, hpNot⟩ := ((lineSet_infinite ha).sdiff hinter_fin).nonempty
  exact ⟨p, fun hmem ↦ hpNot ⟨hpL, hmem⟩⟩

private theorem isIrreducible_univ_RP2 : IsIrreducible (univ : Set RP2) := by
  refine ⟨⟨aff 0 0, trivial⟩, ?_⟩
  rw [isPreirreducible_iff_isClosed_union_isClosed]
  intro F₁ F₂ hF₁ hF₂ hcov
  by_contra hnot
  push Not at hnot
  have h1ne : F₁ ≠ univ := fun h ↦ hnot.1 (by rw [h])
  have h2ne : F₂ ≠ univ := fun h ↦ hnot.2 (by rw [h])
  obtain ⟨Ls₁, S₁, hLs₁, hL₁, hS₁, hF₁eq⟩ :=
    (isClosed_iff_isCoLineClosed.1 hF₁).resolve_left h1ne
  obtain ⟨Ls₂, S₂, hLs₂, hL₂, hS₂, hF₂eq⟩ :=
    (isClosed_iff_isCoLineClosed.1 hF₂).resolve_left h2ne
  obtain ⟨p, hpNot⟩ := exists_not_mem_finite_lines_points (hLs₁.union hLs₂)
    (fun L hL ↦ hL.elim (hL₁ L) (hL₂ L)) (hS₁.union hS₂)
  rcases hcov (mem_univ p) with hp1 | hp2
  · rw [hF₁eq] at hp1
    rcases hp1 with hpL | hpS
    · obtain ⟨L, hL, hpL⟩ := mem_iUnion₂.1 hpL
      exact hpNot (Or.inl (mem_iUnion₂.2 ⟨L, Or.inl hL, hpL⟩))
    · exact hpNot (Or.inr (Or.inl hpS))
  · rw [hF₂eq] at hp2
    rcases hp2 with hpL | hpS
    · obtain ⟨L, hL, hpL⟩ := mem_iUnion₂.1 hpL
      exact hpNot (Or.inl (mem_iUnion₂.2 ⟨L, Or.inr hL, hpL⟩))
    · exact hpNot (Or.inr (Or.inr hpS))

/-- Maximal proper irreducible closed subsets of `ProdRP2`. -/
def IsMaxPropIrred (Z : Set ProdRP2) : Prop :=
  IsClosed Z ∧ Z ≠ univ ∧ IsIrreducible Z ∧
    ∀ W : Set ProdRP2, IsClosed W → W ≠ univ → IsIrreducible W → Z ⊆ W → W = Z

private theorem irred_subset_of_finite_union {Z : Set ProdRP2} (hZ : IsIrreducible Z)
    {T : Finset (Set ProdRP2)} (hTc : ∀ W ∈ T, IsClosed W) (hsub : Z ⊆ ⋃ W ∈ T, W) :
    ∃ W ∈ T, Z ⊆ W := by
  induction T using Finset.induction_on with
  | empty =>
    exfalso
    obtain ⟨x, hx⟩ := hZ.nonempty
    have := hsub hx
    simp only [Finset.notMem_empty, iUnion_of_empty, iUnion_empty, mem_empty_iff_false] at this
  | @insert A T' _ ih =>
    have hsub' : Z ⊆ A ∪ ⋃ W ∈ T', W := by
      intro x hx
      have := hsub hx
      simp only [Finset.mem_insert, mem_iUnion, exists_prop] at this
      rcases this with ⟨W, rfl | hWT, hxW⟩
      · exact Or.inl hxW
      · exact Or.inr (mem_iUnion₂.2 ⟨W, hWT, hxW⟩)
    have hT'c : IsClosed (⋃ W ∈ T', W) :=
      T'.finite_toSet.isClosed_biUnion fun W hW ↦ hTc W (Finset.mem_insert_of_mem hW)
    rcases isPreirreducible_iff_isClosed_union_isClosed.1 hZ.isPreirreducible A _
        (hTc A (Finset.mem_insert_self A T')) hT'c hsub' with hZA | hZT'
    · exact ⟨A, Finset.mem_insert_self A T', hZA⟩
    · obtain ⟨W, hWT', hZW⟩ := ih (fun W hW ↦ hTc W (Finset.mem_insert_of_mem hW)) hZT'
      exact ⟨W, Finset.mem_insert_of_mem hWT', hZW⟩

private theorem proper_irred_closed_subset_cylinder {W : Set ProdRP2}
    (hWc : IsClosed W) (hWne : W ≠ univ) (hWirr : IsIrreducible W) :
    (∃ L, IsLine L ∧ W ⊆ L ×ˢ univ) ∨ (∃ L, IsLine L ∧ W ⊆ univ ×ˢ L) := by
  have hcomp_ne : Wᶜ.Nonempty := nonempty_compl.2 hWne
  obtain ⟨⟨p₀, q₀⟩, hpq⟩ := hcomp_ne
  obtain ⟨U₁, U₂, hU₁o, hU₂o, hp₀U₁, hq₀U₂, hUsub⟩ :=
    isOpen_prod_iff.1 hWc.isOpen_compl p₀ q₀ hpq
  have hcov : W ⊆ (U₁ᶜ ×ˢ univ) ∪ (univ ×ˢ U₂ᶜ) := by
    rintro ⟨p, q⟩ hW
    by_contra hnot
    rw [mem_union] at hnot
    push Not at hnot
    have hp : p ∈ U₁ := by by_contra h; exact hnot.1 ⟨h, trivial⟩
    have hq : q ∈ U₂ := by by_contra h; exact hnot.2 ⟨trivial, h⟩
    exact hUsub ⟨hp, hq⟩ hW
  have h1c : IsClosed (U₁ᶜ ×ˢ (univ : Set RP2)) := hU₁o.isClosed_compl.prod isClosed_univ
  have h2c : IsClosed ((univ : Set RP2) ×ˢ U₂ᶜ) := isClosed_univ.prod hU₂o.isClosed_compl
  rcases isPreirreducible_iff_isClosed_union_isClosed.1 hWirr.isPreirreducible _ _ h1c h2c hcov
      with hW1 | hW2
  · left
    have hU₁ne : U₁ᶜ ≠ univ := fun h ↦ by
      have : p₀ ∈ U₁ᶜ := by rw [h]; trivial
      exact this hp₀U₁
    obtain ⟨Ls, S, hLs, hL, hS, hU₁eq⟩ :=
      (isClosed_iff_isCoLineClosed.1 hU₁o.isClosed_compl).resolve_left hU₁ne
    have hWcov : W ⊆ ((⋃ L ∈ Ls, L) ×ˢ univ) ∪ (S ×ˢ univ) := by
      rintro ⟨p, q⟩ hW
      have hp : p ∈ U₁ᶜ := (hW1 hW).1
      rw [hU₁eq] at hp
      rcases hp with hpL | hpS
      · exact Or.inl ⟨hpL, trivial⟩
      · exact Or.inr ⟨hpS, trivial⟩
    have hLc : IsClosed ((⋃ L ∈ Ls, L) ×ˢ (univ : Set RP2)) :=
      (hLs.isClosed_biUnion fun L hLLs ↦ isClosed_of_isLine (hL L hLLs)).prod isClosed_univ
    have hSc : IsClosed (S ×ˢ (univ : Set RP2)) := hS.isClosed.prod isClosed_univ
    rcases isPreirreducible_iff_isClosed_union_isClosed.1 hWirr.isPreirreducible _ _ hLc hSc hWcov
        with hWL | hWS
    · let T : Finset (Set ProdRP2) := hLs.toFinset.image (· ×ˢ (univ : Set RP2))
      have hTc : ∀ A ∈ T, IsClosed A := by
        intro A hA
        obtain ⟨L, hLLs, rfl⟩ := Finset.mem_image.1 hA
        exact (isClosed_of_isLine (hL L (hLs.mem_toFinset.1 hLLs))).prod isClosed_univ
      have hsubT : W ⊆ ⋃ A ∈ T, A := by
        rintro ⟨p, q⟩ hW
        obtain ⟨L, hLLs, hpL⟩ := mem_iUnion₂.1 (hWL hW).1
        exact mem_iUnion₂.2 ⟨L ×ˢ univ, Finset.mem_image.2 ⟨L, hLs.mem_toFinset.2 hLLs, rfl⟩,
          ⟨hpL, trivial⟩⟩
      obtain ⟨A, hAT, hWA⟩ := irred_subset_of_finite_union hWirr hTc hsubT
      obtain ⟨L, hLLs, rfl⟩ := Finset.mem_image.1 hAT
      exact ⟨L, hL L (hLs.mem_toFinset.1 hLLs), hWA⟩
    · let T : Finset (Set ProdRP2) := hS.toFinset.image fun p ↦ ({p} : Set RP2) ×ˢ (univ : Set RP2)
      have hTc : ∀ A ∈ T, IsClosed A := by
        intro A hA
        obtain ⟨p, _, rfl⟩ := Finset.mem_image.1 hA
        exact isClosed_singleton.prod isClosed_univ
      have hsubT : W ⊆ ⋃ A ∈ T, A := by
        rintro ⟨p, q⟩ hW
        have hpS : p ∈ S := (hWS hW).1
        exact mem_iUnion₂.2 ⟨{p} ×ˢ univ, Finset.mem_image.2 ⟨p, hS.mem_toFinset.2 hpS, rfl⟩,
          ⟨rfl, trivial⟩⟩
      obtain ⟨A, hAT, hWA⟩ := irred_subset_of_finite_union hWirr hTc hsubT
      obtain ⟨p, _, rfl⟩ := Finset.mem_image.1 hAT
      have hexq : ∃ q : RP2, p ≠ q := by
        by_cases hp : p = aff 0 0
        · refine ⟨aff 1 0, ?_⟩
          rw [hp]
          intro h
          obtain ⟨c, _, hc⟩ := mkPt_eq_iff.1 h
          have h2 : (1 : ℝ) = c * 1 := by simpa only [mul_one, Fin.isValue, Matrix.cons_val,
              Pi.smul_apply, smul_eq_mul] using congrFun hc 2
          have hc1 : c = 1 := by linarith
          subst hc1
          have h0 : (0 : ℝ) = 1 * 1 := by simpa only [mul_one, zero_ne_one, Fin.isValue,
              Matrix.cons_val_zero, Pi.smul_apply, smul_eq_mul] using congrFun hc 0
          norm_num at h0
        · exact ⟨aff 0 0, hp⟩
      obtain ⟨q, hpq⟩ := hexq
      obtain ⟨L, ⟨hL', hpL, _⟩, _⟩ := exists_unique_line_of_ne hpq
      refine ⟨L, hL', hWA.trans ?_⟩
      rintro ⟨x, y⟩ ⟨hx, _⟩
      exact ⟨(mem_singleton_iff.1 hx).symm ▸ hpL, trivial⟩
  · right
    have hU₂ne : U₂ᶜ ≠ univ := fun h ↦ by
      have : q₀ ∈ U₂ᶜ := by rw [h]; trivial
      exact this hq₀U₂
    obtain ⟨Ls, S, hLs, hL, hS, hU₂eq⟩ :=
      (isClosed_iff_isCoLineClosed.1 hU₂o.isClosed_compl).resolve_left hU₂ne
    have hWcov : W ⊆ (univ ×ˢ (⋃ L ∈ Ls, L)) ∪ (univ ×ˢ S) := by
      rintro ⟨p, q⟩ hW
      have hq : q ∈ U₂ᶜ := (hW2 hW).2
      rw [hU₂eq] at hq
      rcases hq with hqL | hqS
      · exact Or.inl ⟨trivial, hqL⟩
      · exact Or.inr ⟨trivial, hqS⟩
    have hLc : IsClosed ((univ : Set RP2) ×ˢ (⋃ L ∈ Ls, L)) :=
      isClosed_univ.prod (hLs.isClosed_biUnion fun L hLLs ↦ isClosed_of_isLine (hL L hLLs))
    have hSc : IsClosed ((univ : Set RP2) ×ˢ S) := isClosed_univ.prod hS.isClosed
    rcases isPreirreducible_iff_isClosed_union_isClosed.1 hWirr.isPreirreducible _ _ hLc hSc hWcov
        with hWL | hWS
    · let T : Finset (Set ProdRP2) := hLs.toFinset.image ((univ : Set RP2) ×ˢ ·)
      have hTc : ∀ A ∈ T, IsClosed A := by
        intro A hA
        obtain ⟨L, hLLs, rfl⟩ := Finset.mem_image.1 hA
        exact isClosed_univ.prod (isClosed_of_isLine (hL L (hLs.mem_toFinset.1 hLLs)))
      have hsubT : W ⊆ ⋃ A ∈ T, A := by
        rintro ⟨p, q⟩ hW
        obtain ⟨L, hLLs, hqL⟩ := mem_iUnion₂.1 (hWL hW).2
        exact mem_iUnion₂.2 ⟨univ ×ˢ L, Finset.mem_image.2 ⟨L, hLs.mem_toFinset.2 hLLs, rfl⟩,
          ⟨trivial, hqL⟩⟩
      obtain ⟨A, hAT, hWA⟩ := irred_subset_of_finite_union hWirr hTc hsubT
      obtain ⟨L, hLLs, rfl⟩ := Finset.mem_image.1 hAT
      exact ⟨L, hL L (hLs.mem_toFinset.1 hLLs), hWA⟩
    · let T : Finset (Set ProdRP2) := hS.toFinset.image fun q ↦ (univ : Set RP2) ×ˢ ({q} : Set RP2)
      have hTc : ∀ A ∈ T, IsClosed A := by
        intro A hA
        obtain ⟨q, _, rfl⟩ := Finset.mem_image.1 hA
        exact isClosed_univ.prod isClosed_singleton
      have hsubT : W ⊆ ⋃ A ∈ T, A := by
        rintro ⟨p, q⟩ hW
        have hqS : q ∈ S := (hWS hW).2
        exact mem_iUnion₂.2 ⟨univ ×ˢ {q}, Finset.mem_image.2 ⟨q, hS.mem_toFinset.2 hqS, rfl⟩,
          ⟨trivial, rfl⟩⟩
      obtain ⟨A, hAT, hWA⟩ := irred_subset_of_finite_union hWirr hTc hsubT
      obtain ⟨q, _, rfl⟩ := Finset.mem_image.1 hAT
      have hexp : ∃ p : RP2, q ≠ p := by
        by_cases hq : q = aff 0 0
        · refine ⟨aff 1 0, ?_⟩
          rw [hq]
          intro h
          obtain ⟨c, _, hc⟩ := mkPt_eq_iff.1 h
          have h2 : (1 : ℝ) = c * 1 := by simpa only [mul_one, Fin.isValue, Matrix.cons_val,
              Pi.smul_apply, smul_eq_mul] using congrFun hc 2
          have hc1 : c = 1 := by linarith
          subst hc1
          have h0 : (0 : ℝ) = 1 * 1 := by simpa only [mul_one, zero_ne_one, Fin.isValue,
              Matrix.cons_val_zero, Pi.smul_apply, smul_eq_mul] using congrFun hc 0
          norm_num at h0
        · exact ⟨aff 0 0, hq⟩
      obtain ⟨p, hqp⟩ := hexp
      obtain ⟨L, ⟨hL', hqL, _⟩, _⟩ := exists_unique_line_of_ne hqp
      refine ⟨L, hL', hWA.trans ?_⟩
      rintro ⟨x, y⟩ ⟨_, hy⟩
      exact ⟨trivial, (mem_singleton_iff.1 hy).symm ▸ hqL⟩

private theorem line_eq_of_subset {L M : Set RP2} (hL : IsLine L) (hM : IsLine M)
    (hsub : L ⊆ M) : L = M := by
  by_contra hne
  obtain ⟨a, ha, rfl⟩ := hL
  obtain ⟨b, hb, rfl⟩ := hM
  obtain ⟨p, hp⟩ := lineSet_inter_eq_singleton ha hb hne
  have hsubp : lineSet a ⊆ {p} := by
    intro x hx
    exact hp ▸ ⟨hx, hsub hx⟩
  exact (lineSet_infinite ha) ((finite_singleton p).subset hsubp)

private theorem isIrreducible_prod {A B : Set RP2} (hA : IsIrreducible A) (hB : IsIrreducible B) :
    IsIrreducible (A ×ˢ B) := by
  refine ⟨hA.nonempty.prod hB.nonempty, fun U V hUo hVo ⟨⟨a₁, b₁⟩, ⟨ha₁, hb₁⟩, hU⟩
      ⟨⟨a₂, b₂⟩, ⟨ha₂, hb₂⟩, hV⟩ ↦ ?_⟩
  obtain ⟨U₁, U₂, hU₁o, hU₂o, ha₁U, hb₁U, hUsub⟩ := isOpen_prod_iff.1 hUo a₁ b₁ hU
  obtain ⟨V₁, V₂, hV₁o, hV₂o, ha₂V, hb₂V, hVsub⟩ := isOpen_prod_iff.1 hVo a₂ b₂ hV
  obtain ⟨a, haA, haU, haV⟩ := hA.isPreirreducible U₁ V₁ hU₁o hV₁o ⟨a₁, ha₁, ha₁U⟩ ⟨a₂, ha₂, ha₂V⟩
  obtain ⟨b, hbB, hbU, hbV⟩ := hB.isPreirreducible U₂ V₂ hU₂o hV₂o ⟨b₁, hb₁, hb₁U⟩ ⟨b₂, hb₂, hb₂V⟩
  exact ⟨(a, b), ⟨haA, hbB⟩, hUsub ⟨haU, hbU⟩, hVsub ⟨haV, hbV⟩⟩

private theorem isMaxPropIrred_left {L : Set RP2} (hL : IsLine L) :
    IsMaxPropIrred (L ×ˢ (univ : Set RP2)) := by
  obtain ⟨hLc, hLne, _, hLirr⟩ := isLine_iff_topological.1 hL
  refine ⟨hLc.prod isClosed_univ, ?_, isIrreducible_prod hLirr isIrreducible_univ_RP2, ?_⟩
  · intro huniv
    apply hLne
    ext p
    simp only [mem_univ, iff_true]
    have : (p, aff 0 0) ∈ L ×ˢ (univ : Set RP2) := by rw [huniv]; trivial
    exact this.1
  · intro W hWc hWne hWirr hsub
    rcases proper_irred_closed_subset_cylinder hWc hWne hWirr with
        ⟨M, hM, hWM⟩ | ⟨M, hM, hWM⟩
    · have hLM : L ⊆ M := fun p hp ↦
        (hWM (hsub (show (p, aff 0 0) ∈ L ×ˢ univ from ⟨hp, trivial⟩))).1
      rw [← line_eq_of_subset hL hM hLM] at hWM
      exact Subset.antisymm hWM hsub
    · exfalso
      obtain ⟨p, hpL⟩ := hLirr.nonempty
      obtain ⟨b, hb, rfl⟩ := hM
      apply lineSet_ne_univ hb
      ext q
      simp only [mem_univ, iff_true]
      exact (hWM (hsub (show (p, q) ∈ L ×ˢ univ from ⟨hpL, trivial⟩))).2

private theorem isMaxPropIrred_right {L : Set RP2} (hL : IsLine L) :
    IsMaxPropIrred ((univ : Set RP2) ×ˢ L) := by
  obtain ⟨hLc, hLne, _, hLirr⟩ := isLine_iff_topological.1 hL
  refine ⟨isClosed_univ.prod hLc, ?_, isIrreducible_prod isIrreducible_univ_RP2 hLirr, ?_⟩
  · intro huniv
    apply hLne
    ext q
    simp only [mem_univ, iff_true]
    have : (aff 0 0, q) ∈ (univ : Set RP2) ×ˢ L := by rw [huniv]; trivial
    exact this.2
  · intro W hWc hWne hWirr hsub
    rcases proper_irred_closed_subset_cylinder hWc hWne hWirr with
        ⟨M, hM, hWM⟩ | ⟨M, hM, hWM⟩
    · exfalso
      obtain ⟨q, hqL⟩ := hLirr.nonempty
      obtain ⟨a, ha, rfl⟩ := hM
      apply lineSet_ne_univ ha
      ext p
      simp only [mem_univ, iff_true]
      exact (hWM (hsub (show (p, q) ∈ univ ×ˢ L from ⟨trivial, hqL⟩))).1
    · have hLM : L ⊆ M := fun q hq ↦
        (hWM (hsub (show (aff 0 0, q) ∈ univ ×ˢ L from ⟨trivial, hq⟩))).2
      rw [← line_eq_of_subset hL hM hLM] at hWM
      exact Subset.antisymm hWM hsub

private theorem isMaxPropIrred_iff {Z : Set ProdRP2} :
    IsMaxPropIrred Z ↔
      (∃ L, IsLine L ∧ Z = L ×ˢ (univ : Set RP2)) ∨
      (∃ L, IsLine L ∧ Z = (univ : Set RP2) ×ˢ L) := by
  constructor
  · intro ⟨hZc, hZne, hZirr, hZmax⟩
    rcases proper_irred_closed_subset_cylinder hZc hZne hZirr with
        ⟨L, hL, hZL⟩ | ⟨L, hL, hZL⟩
    · left
      have hM := isMaxPropIrred_left hL
      exact ⟨L, hL, (hZmax _ hM.1 hM.2.1 hM.2.2.1 hZL).symm⟩
    · right
      have hM := isMaxPropIrred_right hL
      exact ⟨L, hL, (hZmax _ hM.1 hM.2.1 hM.2.2.1 hZL).symm⟩
  · rintro (⟨L, hL, rfl⟩ | ⟨L, hL, rfl⟩)
    · exact isMaxPropIrred_left hL
    · exact isMaxPropIrred_right hL

private theorem isMaxPropIrred_image_homeo (h : ProdRP2 ≃ₜ ProdRP2) {Z : Set ProdRP2}
    (hZ : IsMaxPropIrred Z) : IsMaxPropIrred (h '' Z) := by
  refine ⟨h.isClosed_image.2 hZ.1, ?_, hZ.2.2.1.image h h.continuous.continuousOn, ?_⟩
  · intro huniv
    apply hZ.2.1
    ext x
    simp only [mem_univ, iff_true]
    have hx : h x ∈ h '' Z := by rw [huniv]; trivial
    obtain ⟨y, hy, hyx⟩ := hx
    rwa [h.injective hyx] at hy
  · intro W hWc hWne hWirr hsub
    have hW'c : IsClosed (h.symm '' W) := h.symm.isClosed_image.2 hWc
    have hW'ne : h.symm '' W ≠ univ := fun huniv ↦ by
      apply hWne
      ext x
      simp only [mem_univ, iff_true]
      have hx : h.symm x ∈ h.symm '' W := by rw [huniv]; trivial
      obtain ⟨y, hy, hyx⟩ := hx
      rwa [h.symm.injective hyx] at hy
    have hW'irr : IsIrreducible (h.symm '' W) := hWirr.image h.symm h.symm.continuous.continuousOn
    have hZW' : Z ⊆ h.symm '' W := fun z hz ↦ ⟨h z, hsub ⟨z, hz, rfl⟩, h.symm_apply_apply z⟩
    have heq := hZ.2.2.2 (h.symm '' W) hW'c hW'ne hW'irr hZW'
    ext x
    constructor
    · intro hxW
      have hx' : h.symm x ∈ Z := heq ▸ ⟨x, hxW, rfl⟩
      exact ⟨h.symm x, hx', h.apply_symm_apply x⟩
    · exact fun hx ↦ hsub hx

/-- Two maximal proper irreducible closed subsets belong to the same factor iff their intersection
lies in a third maximal proper irreducible closed subset. -/
def SameFactor (A B : Set ProdRP2) : Prop :=
  ∃ C : Set ProdRP2, IsMaxPropIrred C ∧ C ≠ A ∧ C ≠ B ∧ A ∩ B ⊆ C

private theorem sameFactor_image_homeo (h : ProdRP2 ≃ₜ ProdRP2) {A B : Set ProdRP2}
    (hAB : SameFactor A B) : SameFactor (h '' A) (h '' B) := by
  obtain ⟨C, hC, hCA, hCB, hsub⟩ := hAB
  refine ⟨h '' C, isMaxPropIrred_image_homeo h hC,
    fun heq ↦ hCA (h.injective.image_injective heq),
    fun heq ↦ hCB (h.injective.image_injective heq), ?_⟩
  rintro x ⟨⟨a, ha, rfl⟩, ⟨b, hb, hba⟩⟩
  have heq : b = a := h.injective hba
  exact ⟨a, hsub ⟨ha, heq ▸ hb⟩, rfl⟩

private theorem sameFactor_left {L₁ L₂ : Set RP2} (hL₁ : IsLine L₁) (hL₂ : IsLine L₂)
    (hne : L₁ ≠ L₂) : SameFactor (L₁ ×ˢ (univ : Set RP2)) (L₂ ×ˢ (univ : Set RP2)) := by
  obtain ⟨a, ha, rfl⟩ := hL₁
  obtain ⟨b, hb, rfl⟩ := hL₂
  obtain ⟨p, hp⟩ := lineSet_inter_eq_singleton ha hb hne
  obtain ⟨q, hq⟩ := exists_not_mem_finite_lines_points
    (Ls := {lineSet a, lineSet b}) (S := ∅)
    (by simp) (fun M hM ↦ hM.elim (fun h ↦ h ▸ ⟨a, ha, rfl⟩) (fun h ↦ h ▸ ⟨b, hb, rfl⟩))
    finite_empty
  have hpq : p ≠ q := fun heq ↦ by
    apply hq
    left
    have hpMem : p ∈ lineSet a ∩ lineSet b := by rw [hp]; rfl
    exact mem_iUnion₂.2 ⟨lineSet a, Or.inl rfl, heq ▸ hpMem.1⟩
  obtain ⟨L₃, ⟨hL₃, hpL₃, hqL₃⟩, _⟩ := exists_unique_line_of_ne hpq
  have hL₃1 : L₃ ≠ lineSet a := fun h ↦
    hq (Or.inl (mem_iUnion₂.2 ⟨lineSet a, Or.inl rfl, h ▸ hqL₃⟩))
  have hL₃2 : L₃ ≠ lineSet b := fun h ↦
    hq (Or.inl (mem_iUnion₂.2 ⟨lineSet b, Or.inr rfl, h ▸ hqL₃⟩))
  refine ⟨L₃ ×ˢ univ, isMaxPropIrred_left hL₃, ?_, ?_, ?_⟩
  · intro heq
    apply hL₃1
    ext x
    have : (x, aff 0 0) ∈ L₃ ×ˢ (univ : Set RP2) ↔
        (x, aff 0 0) ∈ lineSet a ×ˢ (univ : Set RP2) := by rw [heq]
    simpa only [mem_prod, mem_univ, and_true] using this
  · intro heq
    apply hL₃2
    ext x
    have : (x, aff 0 0) ∈ L₃ ×ˢ (univ : Set RP2) ↔
        (x, aff 0 0) ∈ lineSet b ×ˢ (univ : Set RP2) := by rw [heq]
    simpa only [mem_prod, mem_univ, and_true] using this
  · rintro ⟨x, y⟩ ⟨⟨hx1, _⟩, ⟨hx2, _⟩⟩
    have hxp : x = p := mem_singleton_iff.1 (hp ▸ ⟨hx1, hx2⟩)
    exact ⟨hxp ▸ hpL₃, trivial⟩

private theorem not_sameFactor_cross {L₁ L₂ : Set RP2} (hL₁ : IsLine L₁) (hL₂ : IsLine L₂) :
    ¬SameFactor (L₁ ×ˢ (univ : Set RP2)) ((univ : Set RP2) ×ˢ L₂) := by
  rintro ⟨C, hC, hC1, hC2, hsub⟩
  rcases isMaxPropIrred_iff.1 hC with ⟨M, hM, rfl⟩ | ⟨M, hM, rfl⟩
  · obtain ⟨q, hqL₂⟩ := (isLine_iff_topological.1 hL₂).2.2.2.nonempty
    have hLM : L₁ ⊆ M := fun p hp ↦
      (hsub (show (p, q) ∈ (L₁ ×ˢ univ) ∩ (univ ×ˢ L₂) from ⟨⟨hp, trivial⟩, ⟨trivial, hqL₂⟩⟩)).1
    exact hC1 (by rw [line_eq_of_subset hL₁ hM hLM])
  · obtain ⟨p, hpL₁⟩ := (isLine_iff_topological.1 hL₁).2.2.2.nonempty
    have hLM : L₂ ⊆ M := fun q hq ↦
      (hsub (show (p, q) ∈ (L₁ ×ˢ univ) ∩ (univ ×ˢ L₂) from ⟨⟨hpL₁, trivial⟩, ⟨trivial, hq⟩⟩)).2
    exact hC2 (by rw [line_eq_of_subset hL₂ hM hLM])

private theorem left_ne_right {L₁ L₂ : Set RP2} (hL₁ : IsLine L₁) (hL₂ : IsLine L₂) :
    L₁ ×ˢ (univ : Set RP2) ≠ (univ : Set RP2) ×ˢ L₂ := by
  intro heq
  obtain ⟨a, ha, rfl⟩ := hL₁
  obtain ⟨q, hqL₂⟩ := (isLine_iff_topological.1 hL₂).2.2.2.nonempty
  apply lineSet_ne_univ ha
  ext p
  simp only [mem_univ, iff_true]
  have : (p, q) ∈ lineSet a ×ˢ (univ : Set RP2) := heq ▸ ⟨trivial, hqL₂⟩
  exact this.1

private theorem exists_two_lines_inter_singleton (p : RP2) :
    ∃ L₁ L₂, IsLine L₁ ∧ IsLine L₂ ∧ L₁ ≠ L₂ ∧ L₁ ∩ L₂ = {p} := by
  obtain ⟨v, hv, rfl⟩ := exists_rep p
  have hex : ∃ a b : Vec3, a ≠ 0 ∧ b ≠ 0 ∧ dot3 a v = 0 ∧ dot3 b v = 0 ∧
      lineSet a ≠ lineSet b := by
    have hne : v 0 ≠ 0 ∨ v 1 ≠ 0 ∨ v 2 ≠ 0 := by
      by_contra h'
      push Not at h'
      apply hv; funext i; fin_cases i
      · exact h'.1
      · exact h'.2.1
      · exact h'.2.2
    rcases hne with h0 | h1 | h2
    · refine ⟨![-v 1, v 0, 0], ![-v 2, 0, v 0],
        fun h' ↦ h0 (by simpa using congrFun h' 1),
        fun h' ↦ h0 (by simpa using congrFun h' 2),
        by simp [dot3]; ring, by simp [dot3]; ring, fun heq ↦ ?_⟩
      obtain ⟨c, _, hc⟩ := (lineSet_eq_iff (fun h' ↦ h0 (by simpa using congrFun h' 1))
        (fun h' ↦ h0 (by simpa using congrFun h' 2))).1 heq
      have := congrFun hc 2
      exact h0 (by simpa [Pi.smul_apply] using this)
    · refine ⟨![v 1, -v 0, 0], ![0, -v 2, v 1],
        fun h' ↦ h1 (by simpa using congrFun h' 0),
        fun h' ↦ h1 (by simpa using congrFun h' 2),
        by simp [dot3]; ring, by simp [dot3]; ring, fun heq ↦ ?_⟩
      obtain ⟨c, _, hc⟩ := (lineSet_eq_iff (fun h' ↦ h1 (by simpa using congrFun h' 0))
        (fun h' ↦ h1 (by simpa using congrFun h' 2))).1 heq
      have := congrFun hc 2
      exact h1 (by simpa [Pi.smul_apply] using this)
    · refine ⟨![v 2, 0, -v 0], ![0, v 2, -v 1],
        fun h' ↦ h2 (by simpa using congrFun h' 0),
        fun h' ↦ h2 (by simpa using congrFun h' 1),
        by simp [dot3]; ring, by simp [dot3]; ring, fun heq ↦ ?_⟩
      obtain ⟨c, _, hc⟩ := (lineSet_eq_iff (fun h' ↦ h2 (by simpa using congrFun h' 0))
        (fun h' ↦ h2 (by simpa using congrFun h' 1))).1 heq
      have := congrFun hc 1
      exact h2 (by simpa [Pi.smul_apply] using this)
  obtain ⟨a, b, ha, hb, hav, hbv, hne⟩ := hex
  obtain ⟨r, hr⟩ := lineSet_inter_eq_singleton ha hb hne
  have hvr : mkPt v hv = r := mem_singleton_iff.1 (hr ▸ ⟨hav, hbv⟩)
  exact ⟨lineSet a, lineSet b, ⟨a, ha, rfl⟩, ⟨b, hb, rfl⟩, hne, hvr ▸ hr⟩

private theorem homeo_splits_of_preserves_first (h : ProdRP2 ≃ₜ ProdRP2)
    (hL0 : ∃ M₀, IsLine M₀ ∧
      h '' (lineSet ![1, 0, 0] ×ˢ (univ : Set RP2)) = M₀ ×ˢ (univ : Set RP2)) :
    ∃ (f g : RP2 ≃ₜ RP2), ∀ p q : RP2, h (p, q) = (f p, g q) := by
  let L₀ : Set RP2 := lineSet ![1, 0, 0]
  have hL₀ : IsLine L₀ := ⟨![1, 0, 0], fun h' ↦ by
    have := congrFun h' 0; norm_num at this, rfl⟩
  obtain ⟨M₀, hM₀, hL₀img⟩ := hL0
  have hleft_pres : ∀ L, IsLine L → ∃ M, IsLine M ∧ h '' (L ×ˢ (univ : Set RP2)) = M ×ˢ univ := by
    intro L hL
    by_cases hEq : L = L₀
    · exact ⟨M₀, hM₀, hEq ▸ hL₀img⟩
    · rcases isMaxPropIrred_iff.1 (isMaxPropIrred_image_homeo h (isMaxPropIrred_left hL)) with
          ⟨M, hM, himg⟩ | ⟨M, hM, himg⟩
      · exact ⟨M, hM, himg⟩
      · exfalso
        have hsf := sameFactor_image_homeo h (sameFactor_left hL₀ hL (Ne.symm hEq))
        rw [hL₀img, himg] at hsf
        exact not_sameFactor_cross hM₀ hM hsf
  have hright_pres : ∀ L, IsLine L →
      ∃ M, IsLine M ∧ h '' ((univ : Set RP2) ×ˢ L) = (univ : Set RP2) ×ˢ M := by
    intro L hL
    rcases isMaxPropIrred_iff.1 (isMaxPropIrred_image_homeo h (isMaxPropIrred_right hL)) with
        ⟨M, hM, himg⟩ | ⟨M, hM, himg⟩
    · exfalso
      by_cases hMM₀ : M = M₀
      · have heq : h '' ((univ : Set RP2) ×ˢ L) = h '' (L₀ ×ˢ (univ : Set RP2)) := by
          rw [himg, hL₀img, hMM₀]
        exact left_ne_right hL₀ hL (h.injective.image_injective heq).symm
      · have hsf : SameFactor (M₀ ×ˢ (univ : Set RP2)) (M ×ˢ (univ : Set RP2)) :=
          sameFactor_left hM₀ hM (Ne.symm hMM₀)
        have hsf' := sameFactor_image_homeo h.symm hsf
        rw [← hL₀img, ← himg] at hsf'
        have himg1 : h.symm '' (h '' (L₀ ×ˢ (univ : Set RP2))) = L₀ ×ˢ univ := by
          ext x; simp only [image_image, Homeomorph.symm_apply_apply, image_id', mem_prod,
              mem_univ, and_true]
        have himg2 : h.symm '' (h '' ((univ : Set RP2) ×ˢ L)) = univ ×ˢ L := by
          ext x; simp only [image_image, Homeomorph.symm_apply_apply, image_id', mem_prod,
              mem_univ, true_and]
        rw [himg1, himg2] at hsf'
        exact not_sameFactor_cross hL₀ hL hsf'
    · exact ⟨M, hM, himg⟩
  have hfst_indep : ∀ p q₁ q₂ : RP2, (h (p, q₁)).1 = (h (p, q₂)).1 := by
    intro p q₁ q₂
    obtain ⟨L₁, L₂, hL₁, hL₂, hne12, hinter⟩ := exists_two_lines_inter_singleton p
    obtain ⟨M₁, hM₁, himg1⟩ := hleft_pres L₁ hL₁
    obtain ⟨M₂, hM₂, himg2⟩ := hleft_pres L₂ hL₂
    have hMne : M₁ ≠ M₂ := fun hEq ↦ by
      have : h '' (L₁ ×ˢ (univ : Set RP2)) = h '' (L₂ ×ˢ (univ : Set RP2)) := by
        rw [himg1, himg2, hEq]
      have h12 := h.injective.image_injective this
      apply hne12
      ext x
      have : (x, aff 0 0) ∈ L₁ ×ˢ (univ : Set RP2) ↔
          (x, aff 0 0) ∈ L₂ ×ˢ (univ : Set RP2) := by rw [h12]
      simpa only [mem_prod, mem_univ, and_true] using this
    obtain ⟨a, ha, rfl⟩ := hM₁
    obtain ⟨b, hb, rfl⟩ := hM₂
    obtain ⟨r, hr⟩ := lineSet_inter_eq_singleton ha hb hMne
    have hm1 : p ∈ L₁ ∧ p ∈ L₂ := by
      have : p ∈ L₁ ∩ L₂ := by rw [hinter]; rfl
      exact this
    have h1a : (h (p, q₁)).1 ∈ lineSet a :=
      (himg1 ▸ ⟨(p, q₁), ⟨hm1.1, trivial⟩, rfl⟩ : h (p, q₁) ∈ lineSet a ×ˢ univ).1
    have h1b : (h (p, q₁)).1 ∈ lineSet b :=
      (himg2 ▸ ⟨(p, q₁), ⟨hm1.2, trivial⟩, rfl⟩ : h (p, q₁) ∈ lineSet b ×ˢ univ).1
    have h2a : (h (p, q₂)).1 ∈ lineSet a :=
      (himg1 ▸ ⟨(p, q₂), ⟨hm1.1, trivial⟩, rfl⟩ : h (p, q₂) ∈ lineSet a ×ˢ univ).1
    have h2b : (h (p, q₂)).1 ∈ lineSet b :=
      (himg2 ▸ ⟨(p, q₂), ⟨hm1.2, trivial⟩, rfl⟩ : h (p, q₂) ∈ lineSet b ×ˢ univ).1
    have hr1 : (h (p, q₁)).1 = r := mem_singleton_iff.1 (hr ▸ ⟨h1a, h1b⟩)
    have hr2 : (h (p, q₂)).1 = r := mem_singleton_iff.1 (hr ▸ ⟨h2a, h2b⟩)
    rw [hr1, hr2]
  have hsnd_indep : ∀ p₁ p₂ q : RP2, (h (p₁, q)).2 = (h (p₂, q)).2 := by
    intro p₁ p₂ q
    obtain ⟨L₁, L₂, hL₁, hL₂, hne12, hinter⟩ := exists_two_lines_inter_singleton q
    obtain ⟨M₁, hM₁, himg1⟩ := hright_pres L₁ hL₁
    obtain ⟨M₂, hM₂, himg2⟩ := hright_pres L₂ hL₂
    have hMne : M₁ ≠ M₂ := fun hEq ↦ by
      have : h '' ((univ : Set RP2) ×ˢ L₁) = h '' ((univ : Set RP2) ×ˢ L₂) := by
        rw [himg1, himg2, hEq]
      have h12 := h.injective.image_injective this
      apply hne12
      ext x
      have : (aff 0 0, x) ∈ (univ : Set RP2) ×ˢ L₁ ↔
          (aff 0 0, x) ∈ (univ : Set RP2) ×ˢ L₂ := by rw [h12]
      simpa only [mem_prod, mem_univ, true_and] using this
    obtain ⟨a, ha, rfl⟩ := hM₁
    obtain ⟨b, hb, rfl⟩ := hM₂
    obtain ⟨r, hr⟩ := lineSet_inter_eq_singleton ha hb hMne
    have hm1 : q ∈ L₁ ∧ q ∈ L₂ := by
      have : q ∈ L₁ ∩ L₂ := by rw [hinter]; rfl
      exact this
    have h1a : (h (p₁, q)).2 ∈ lineSet a :=
      (himg1 ▸ ⟨(p₁, q), ⟨trivial, hm1.1⟩, rfl⟩ : h (p₁, q) ∈ univ ×ˢ lineSet a).2
    have h1b : (h (p₁, q)).2 ∈ lineSet b :=
      (himg2 ▸ ⟨(p₁, q), ⟨trivial, hm1.2⟩, rfl⟩ : h (p₁, q) ∈ univ ×ˢ lineSet b).2
    have h2a : (h (p₂, q)).2 ∈ lineSet a :=
      (himg1 ▸ ⟨(p₂, q), ⟨trivial, hm1.1⟩, rfl⟩ : h (p₂, q) ∈ univ ×ˢ lineSet a).2
    have h2b : (h (p₂, q)).2 ∈ lineSet b :=
      (himg2 ▸ ⟨(p₂, q), ⟨trivial, hm1.2⟩, rfl⟩ : h (p₂, q) ∈ univ ×ˢ lineSet b).2
    have hr1 : (h (p₁, q)).2 = r := mem_singleton_iff.1 (hr ▸ ⟨h1a, h1b⟩)
    have hr2 : (h (p₂, q)).2 = r := mem_singleton_iff.1 (hr ▸ ⟨h2a, h2b⟩)
    rw [hr1, hr2]
  let o : RP2 := aff 0 0
  let fFun : RP2 → RP2 := fun p ↦ (h (p, o)).1
  let gFun : RP2 → RP2 := fun q ↦ (h (o, q)).2
  have hfg : ∀ p q : RP2, h (p, q) = (fFun p, gFun q) := fun p q ↦
    Prod.ext (hfst_indep p q o) (hsnd_indep p o q)
  have hf_bij : Bijective fFun := by
    constructor
    · intro p₁ p₂ hp
      have : h (p₁, o) = h (p₂, o) := Prod.ext hp (hsnd_indep p₁ p₂ o)
      exact congrArg Prod.fst (h.injective this)
    · intro p'
      refine ⟨(h.symm (p', o)).1, ?_⟩
      have h1 := hfg (h.symm (p', o)).1 (h.symm (p', o)).2
      rw [Prod.mk.eta, h.apply_symm_apply] at h1
      exact (congrArg Prod.fst h1).symm
  have hg_bij : Bijective gFun := by
    constructor
    · intro q₁ q₂ hq
      have : h (o, q₁) = h (o, q₂) := Prod.ext (hfst_indep o q₁ q₂) hq
      exact congrArg Prod.snd (h.injective this)
    · intro q'
      refine ⟨(h.symm (o, q')).2, ?_⟩
      have h1 := hfg (h.symm (o, q')).1 (h.symm (o, q')).2
      rw [Prod.mk.eta, h.apply_symm_apply] at h1
      exact (congrArg Prod.snd h1).symm
  let fEquiv : RP2 ≃ RP2 := Equiv.ofBijective fFun hf_bij
  let gEquiv : RP2 ≃ RP2 := Equiv.ofBijective gFun hg_bij
  have hsymm_eq : ∀ p' q' : RP2, h.symm (p', q') = (fEquiv.symm p', gEquiv.symm q') :=
    fun p' q' ↦ h.injective (by
      rw [h.apply_symm_apply, hfg]
      exact Prod.ext (fEquiv.apply_symm_apply p').symm (gEquiv.apply_symm_apply q').symm)
  let f : RP2 ≃ₜ RP2 :=
    { toEquiv := fEquiv
      continuous_toFun :=
        continuous_fst.comp (h.continuous.comp (continuous_id.prodMk continuous_const))
      continuous_invFun := by
        have heq : fEquiv.invFun = fun p' ↦ (h.symm (p', o)).1 :=
          funext fun p' ↦ by change fEquiv.symm p' = _; rw [hsymm_eq]
        rw [heq]
        exact continuous_fst.comp (h.symm.continuous.comp (continuous_id.prodMk continuous_const)) }
  let g : RP2 ≃ₜ RP2 :=
    { toEquiv := gEquiv
      continuous_toFun :=
        continuous_snd.comp (h.continuous.comp (continuous_const.prodMk continuous_id))
      continuous_invFun := by
        have heq : gEquiv.invFun = fun q' ↦ (h.symm (o, q')).2 :=
          funext fun q' ↦ by change gEquiv.symm q' = _; rw [hsymm_eq]
        rw [heq]
        exact continuous_snd.comp (h.symm.continuous.comp (continuous_const.prodMk continuous_id)) }
  exact ⟨f, g, hfg⟩

/-- Every autohomeomorphism of `RP2 × RP2` either preserves or swaps the two factors. -/
theorem homeo_splits (h : ProdRP2 ≃ₜ ProdRP2) :
    (∃ f g : RP2 ≃ₜ RP2, ∀ p q : RP2, h (p, q) = (f p, g q)) ∨
    (∃ f g : RP2 ≃ₜ RP2, ∀ p q : RP2, h (p, q) = (g q, f p)) := by
  let L₀ : Set RP2 := lineSet ![1, 0, 0]
  have hL₀ : IsLine L₀ := ⟨![1, 0, 0], fun h' ↦ by
    have := congrFun h' 0; norm_num at this, rfl⟩
  rcases isMaxPropIrred_iff.1 (isMaxPropIrred_image_homeo h (isMaxPropIrred_left hL₀)) with
      ⟨M₀, hM₀, himg⟩ | ⟨M₀, hM₀, himg⟩
  · exact Or.inl (homeo_splits_of_preserves_first h ⟨M₀, hM₀, himg⟩)
  · right
    let h' : ProdRP2 ≃ₜ ProdRP2 := h.trans (Homeomorph.prodComm RP2 RP2)
    have hL₀' : h' '' (L₀ ×ˢ (univ : Set RP2)) = M₀ ×ˢ (univ : Set RP2) := by
      ext ⟨p, q⟩
      constructor
      · rintro ⟨x, hx, hxq⟩
        have hmem : h x ∈ (univ : Set RP2) ×ˢ M₀ := himg ▸ ⟨x, hx, rfl⟩
        have hp : (h x).2 = p := congrArg Prod.fst hxq
        exact ⟨hp ▸ hmem.2, trivial⟩
      · rintro ⟨hpM, _⟩
        have hmem : (q, p) ∈ h '' (L₀ ×ˢ (univ : Set RP2)) := himg ▸ ⟨trivial, hpM⟩
        obtain ⟨x, hx, hxq⟩ := hmem
        refine ⟨x, hx, ?_⟩
        change (h x).swap = (p, q)
        rw [hxq]; rfl
    obtain ⟨f, g, hfg⟩ := homeo_splits_of_preserves_first h' ⟨M₀, hM₀, hL₀'⟩
    refine ⟨f, g, fun p q ↦ ?_⟩
    have h1 := hfg p q
    change ((h (p, q)).2, (h (p, q)).1) = (f p, g q) at h1
    exact Prod.ext (congrArg Prod.snd h1) (congrArg Prod.fst h1)

/-- `ProdRP2` has the homeomorphism fixed-point property. -/
theorem hfpp : HomeomorphismFixedPointProperty ProdRP2 := by
  refine ⟨fun h ↦ ?_⟩
  rcases homeo_splits h with ⟨f, g, hfg⟩ | ⟨f, g, hfg⟩
  · obtain ⟨p, hp⟩ := RealProjectiveCoLine.hfpp.out f
    obtain ⟨q, hq⟩ := RealProjectiveCoLine.hfpp.out g
    exact ⟨(p, q), by rw [hfg, hp, hq]⟩
  · obtain ⟨p, hp⟩ := RealProjectiveCoLine.hfpp.out (f.trans g)
    refine ⟨(p, f p), ?_⟩
    rw [hfg]
    exact Prod.ext hp rfl

/-- `ProdRP2` is not strongly 2-homogeneous. -/
theorem not_stronglyTwoHomogeneous : ¬StronglyTwoHomogeneousSpace ProdRP2 := by
  intro h2
  let a : RP2 := aff 0 0
  let b : RP2 := aff 1 0
  have hab : a ≠ b := fun h ↦ by
    obtain ⟨c, _, hc⟩ := mkPt_eq_iff.1 h
    have h2' : (1 : ℝ) = c * 1 := by simpa only [mul_one, Fin.isValue, Matrix.cons_val,
        Pi.smul_apply, smul_eq_mul] using congrFun hc 2
    have hc1 : c = 1 := by linarith
    subst hc1
    have h0 : (0 : ℝ) = 1 * 1 := by simpa only [mul_one, zero_ne_one, Fin.isValue,
        Matrix.cons_val_zero, Pi.smul_apply, smul_eq_mul] using congrFun hc 0
    norm_num at h0
  have hxne : ((a, a) : ProdRP2) ≠ (a, b) := fun h ↦ hab (congrArg Prod.snd h)
  have hyne : ((a, a) : ProdRP2) ≠ (b, b) := fun h ↦ hab (congrArg Prod.fst h)
  obtain ⟨h, h1, h2'⟩ := h2.out (a, a) (a, b) (a, a) (b, b) hxne hyne
  rcases homeo_splits h with ⟨f, g, hfg⟩ | ⟨f, g, hfg⟩
  · rw [hfg] at h1 h2'
    have hf1 : f a = a := congrArg Prod.fst h1
    have hf2 : f a = b := congrArg Prod.fst h2'
    exact hab (hf1.symm.trans hf2)
  · rw [hfg] at h1 h2'
    have hf1 : f a = a := congrArg Prod.snd h1
    have hf2 : f a = b := congrArg Prod.snd h2'
    exact hab (hf1.symm.trans hf2)

/-- TBE-OP-5116 holds: `RP2 × RP2` is a `T0`, bihomogeneous space with the homeomorphism
fixed-point property that is not strongly 2-homogeneous. -/
theorem proved :
    HomeomorphismGroupsRowMUA3x103BihomogeneousAndNotStrongly2HomogeneousAndHH5DE226 :=
  ⟨ProdRP2, inferInstance, bihomogeneous, hfpp, not_stronglyTwoHomogeneous, inferInstance⟩

end TopologyByExample.OpenProblems.Solutions.TbeOp5116

end
end _Consolidated_005

-- Source: TbeOp5014.lean
section _Consolidated_006

/-!
# TBE-OP-5014: a $T_0$ space whose homeomorphism group is infinite and torsion

We prove
`HomeomorphismGroupsRowMUA2x001NotFiniteHomeomorphismGroupAndTorsionHomeomH011D50`
(in `FrontierMined`). The witness is the space of paired chains of
`Solutions/PairedChains.lean`: for each `n`, two copies of the chain with `n + 1` points, with
the upper-set topology. It is $T_0$; every homeomorphism maps each point to itself or to the
corresponding point of the twin chain, so every homeomorphism is an involution and any two commute;
and swapping the twin chains over an arbitrary set of lengths gives uncountably many
homeomorphisms. A short argument; not claimed as new.

This file was written by Claude (Anthropic's AI model) working under the direction of
Lucas Wiman (lucaswiman).
-/

@[expose] public section

namespace TopologyByExample.OpenProblems.Solutions.TbeOp5014

open TopologyByExample TopologyByExample.OpenProblems FrontierMined Solutions.PairedChains

/-- TBE-OP-5014 holds: the space of paired chains is a $T_0$ space whose homeomorphism group is
infinite and torsion. -/
theorem proved :
    HomeomorphismGroupsRowMUA2x001NotFiniteHomeomorphismGroupAndTorsionHomeomH011D50 :=
  ⟨Space, inferInstance, not_finite, inferInstance, torsion⟩

end TopologyByExample.OpenProblems.Solutions.TbeOp5014

end
end _Consolidated_006

-- Source: TbeOp5015.lean
section _Consolidated_007

/-!
# TBE-OP-5015: a $T_0$ space whose homeomorphism group is uncountable and torsion

We prove
`HomeomorphismGroupsRowMUA2x002NotCountableHomeomorphismGroupAndTorsionHomHF29C61`
(in `FrontierMined`). The witness is the space of paired chains of
`Solutions/PairedChains.lean`: for each `n`, two copies of the chain with `n + 1` points, with
the upper-set topology. It is $T_0$; every homeomorphism maps each point to itself or to the
corresponding point of the twin chain, so every homeomorphism is an involution and any two commute;
and swapping the twin chains over an arbitrary set of lengths gives uncountably many
homeomorphisms. A short argument; not claimed as new.

This file was written by Claude (Anthropic's AI model) working under the direction of
Lucas Wiman (lucaswiman).
-/

@[expose] public section

namespace TopologyByExample.OpenProblems.Solutions.TbeOp5015

open TopologyByExample TopologyByExample.OpenProblems FrontierMined Solutions.PairedChains

/-- TBE-OP-5015 holds: the space of paired chains is a $T_0$ space whose homeomorphism group is
uncountable and torsion. -/
theorem proved :
    HomeomorphismGroupsRowMUA2x002NotCountableHomeomorphismGroupAndTorsionHomHF29C61 :=
  ⟨Space, inferInstance, not_countable, inferInstance, torsion⟩

end TopologyByExample.OpenProblems.Solutions.TbeOp5015

end
end _Consolidated_007

-- Source: TbeOp5019.lean
section _Consolidated_008

/-!
# TBE-OP-5019: a $T_0$ space whose homeomorphism group is uncountable and abelian

We prove
`HomeomorphismGroupsRowMUA2x006NotCountableHomeomorphismGroupAndAbelianHomHD788B1`
(in `FrontierMined`). The witness is the space of paired chains of
`Solutions/PairedChains.lean`: for each `n`, two copies of the chain with `n + 1` points, with
the upper-set topology. It is $T_0$; every homeomorphism maps each point to itself or to the
corresponding point of the twin chain, so every homeomorphism is an involution and any two commute;
and swapping the twin chains over an arbitrary set of lengths gives uncountably many
homeomorphisms. A short argument; not claimed as new.

This file was written by Claude (Anthropic's AI model) working under the direction of
Lucas Wiman (lucaswiman).
-/

@[expose] public section

namespace TopologyByExample.OpenProblems.Solutions.TbeOp5019

open TopologyByExample TopologyByExample.OpenProblems FrontierMined Solutions.PairedChains

/-- TBE-OP-5019 holds: the space of paired chains is a $T_0$ space whose homeomorphism group is
uncountable and abelian. -/
theorem proved :
    HomeomorphismGroupsRowMUA2x006NotCountableHomeomorphismGroupAndAbelianHomHD788B1 :=
  ⟨Space, inferInstance, abelian, not_countable, inferInstance⟩

end TopologyByExample.OpenProblems.Solutions.TbeOp5019

end
end _Consolidated_008

-- Source: TbeOp5023.lean
section _Consolidated_009

/-!
# TBE-OP-5023: infinitely many homeomorphism orbits, open homeomorphism orbits

We prove
`HomeomorphismGroupsRowMUA2x010NotFinitelyManyOrbitsAndOpenOrbits`.
The witness is `SigmaCofinite.Sp := Σ n : ℕ, CofiniteTopology (IterPow n)`. By Cantor's theorem
the connected summands have pairwise distinct cardinalities, so every autohomeomorphism preserves
each summand. Hence the orbits are the summands, which are infinitely many and open. A short
argument; not claimed as new.

This file was written by Gemini (Google DeepMind's AI model, via Antigravity) working
under the direction of Lucas Wiman (lucaswiman).
-/

@[expose] public section

namespace TopologyByExample.OpenProblems.Solutions.TbeOp5023

open TopologyByExample TopologyByExample.OpenProblems
open TopologyByExample.OpenProblems.FrontierMined
open TopologyByExample.OpenProblems.Solutions.Sweep30DConstructions

/-- TBE-OP-5023 holds, witnessed by `SigmaCofinite.Sp`. -/
theorem proved :
    HomeomorphismGroupsRowMUA2x010NotFinitelyManyOrbitsAndOpenOrbits :=
  ⟨SigmaCofinite.Sp, inferInstance, SigmaCofinite.not_finitelyManyOrbits,
    SigmaCofinite.openOrbits, inferInstance⟩

end TopologyByExample.OpenProblems.Solutions.TbeOp5023

end
end _Consolidated_009

-- Source: TbeOp5024.lean
section _Consolidated_010

/-!
# TBE-OP-5024: countably infinite, compact-open topological homeomorphism group

We prove
`HomeomorphismGroupsRowMUA3x011NotFiniteHomeomorphismGroupAndCountableHomeH478E3B`.
The witness is `ZigzagChain.Pt := ℤ × Fin 3` with the upper-set topology of the partial order
`(n, 0) < (n, 1) < (n, 2)` and `(n, 0) < (n + 1, 2)`. Its autohomeomorphism group is `(ℤ, +)`
(countably infinite) and has the discrete compact-open topology since `{(k, 2)}` is open. A short
argument; not claimed as new.

This file was written by Gemini (Google DeepMind's AI model, via Antigravity) working
under the direction of Lucas Wiman (lucaswiman).
-/

@[expose] public section

namespace TopologyByExample.OpenProblems.Solutions.TbeOp5024

open TopologyByExample TopologyByExample.OpenProblems
open TopologyByExample.OpenProblems.FrontierMined
open TopologyByExample.OpenProblems.Solutions.Sweep30DConstructions

/-- TBE-OP-5024 holds, witnessed by `ZigzagChain.Pt`. -/
theorem proved :
    HomeomorphismGroupsRowMUA3x011NotFiniteHomeomorphismGroupAndCountableHomeH478E3B :=
  ⟨ZigzagChain.Pt, inferInstance, ZigzagChain.compactOpen, ZigzagChain.countableHomeo,
    ZigzagChain.not_finiteHomeo, inferInstance⟩

end TopologyByExample.OpenProblems.Solutions.TbeOp5024

end
end _Consolidated_010

-- Source: TbeOp5025.lean
section _Consolidated_011

/-!
# TBE-OP-5025: abelian, non-torsion, compact-open topological homeomorphism group

We prove
`HomeomorphismGroupsRowMUA3x012AbelianHomeomorphismGroupAndNotTorsionHomeoH331AF2`.
The witness is `ZigzagChain.Pt := ℤ × Fin 3` with the upper-set topology of the partial order
`(n, 0) < (n, 1) < (n, 2)` and `(n, 0) < (n + 1, 2)`. Its autohomeomorphism group is `(ℤ, +)`,
which is abelian, non-torsion, and discrete in the compact-open topology. A short argument; not
claimed as new.

This file was written by Gemini (Google DeepMind's AI model, via Antigravity) working
under the direction of Lucas Wiman (lucaswiman).
-/

@[expose] public section

namespace TopologyByExample.OpenProblems.Solutions.TbeOp5025

open TopologyByExample TopologyByExample.OpenProblems
open TopologyByExample.OpenProblems.FrontierMined
open TopologyByExample.OpenProblems.Solutions.Sweep30DConstructions

/-- TBE-OP-5025 holds, witnessed by `ZigzagChain.Pt`. -/
theorem proved :
    HomeomorphismGroupsRowMUA3x012AbelianHomeomorphismGroupAndNotTorsionHomeoH331AF2 :=
  ⟨ZigzagChain.Pt, inferInstance, ZigzagChain.abelian, ZigzagChain.compactOpen, inferInstance,
    ZigzagChain.not_torsion⟩

end TopologyByExample.OpenProblems.Solutions.TbeOp5025

end
end _Consolidated_011

-- Source: TbeOp5039.lean
section _Consolidated_012

/-!
# TBE-OP-5039: uncountable homeomorphism group, strongly 2-homogeneous, not SLH

We prove
`HomeomorphismGroupsRowMUA3x026NotCountableHomeomorphismGroupAndStrongly2HHF4216B`.
The witness is `RealCoLine.Sp`, the real affine plane `ℝ × ℝ` with complements of affine lines as
a subbasis. It is `T₁`, strongly 2-homogeneous via affine automorphisms, fails strong local
homogeneity (homeomorphisms preserve lines), and has uncountably many horizontal translations. A
short argument; not claimed as new.

This file was written by Gemini (Google DeepMind's AI model, via Antigravity) working
under the direction of Lucas Wiman (lucaswiman).
-/

@[expose] public section

namespace TopologyByExample.OpenProblems.Solutions.TbeOp5039

open TopologyByExample TopologyByExample.OpenProblems
open TopologyByExample.OpenProblems.FrontierMined
open TopologyByExample.OpenProblems.Solutions.Sweep30DConstructions

/-- TBE-OP-5039 holds, witnessed by `RealCoLine.Sp`. -/
theorem proved :
    HomeomorphismGroupsRowMUA3x026NotCountableHomeomorphismGroupAndStrongly2HHF4216B :=
  ⟨RealCoLine.Sp, inferInstance, RealCoLine.not_countableHomeo, RealCoLine.stronglyTwoHomogeneous,
    RealCoLine.not_slh, inferInstance⟩

end TopologyByExample.OpenProblems.Solutions.TbeOp5039

end
end _Consolidated_012

-- Source: TbeOp5040.lean
section _Consolidated_013

/-!
# TBE-OP-5040: infinitely many homeomorphism orbits, strongly locally homogeneous

We prove
`HomeomorphismGroupsRowMUA2x027NotFinitelyManyOrbitsAndStronglyLocallyHomogeneous`.
The witness is `SigmaCofinite.Sp := Σ n : ℕ, CofiniteTopology (IterPow n)`. It has infinitely many
orbits (the pairwise non-equipotent summands) and is strongly locally homogeneous because every
bijection within a summand is a homeomorphism. A short argument; not claimed as new.

This file was written by Gemini (Google DeepMind's AI model, via Antigravity) working
under the direction of Lucas Wiman (lucaswiman).
-/

@[expose] public section

namespace TopologyByExample.OpenProblems.Solutions.TbeOp5040

open TopologyByExample TopologyByExample.OpenProblems
open TopologyByExample.OpenProblems.FrontierMined
open TopologyByExample.OpenProblems.Solutions.Sweep30DConstructions

/-- TBE-OP-5040 holds, witnessed by `SigmaCofinite.Sp`. -/
theorem proved :
    HomeomorphismGroupsRowMUA2x027NotFinitelyManyOrbitsAndStronglyLocallyHomogeneous :=
  ⟨SigmaCofinite.Sp, inferInstance, SigmaCofinite.not_finitelyManyOrbits,
    SigmaCofinite.slh, inferInstance⟩

end TopologyByExample.OpenProblems.Solutions.TbeOp5040

end
end _Consolidated_013

-- Source: TbeOp5047.lean
section _Consolidated_014

/-!
# TBE-OP-5047: infinitely many orbits, fails homeomorphism fixed-point property, not metrizable

We prove
`HomeomorphismGroupsRowMUA3x034NotFinitelyManyOrbitsAndNotHomeomorphismFixHE148E5`.
The witness is `SigmaCofinite.Sp := Σ n : ℕ, CofiniteTopology (IterPow n)`. It has infinitely many
orbits, admits a fixed-point-free involution on every summand, and is not Hausdorff (hence not
metrizable). A short argument; not claimed as new.

This file was written by Gemini (Google DeepMind's AI model, via Antigravity) working
under the direction of Lucas Wiman (lucaswiman).
-/

@[expose] public section

namespace TopologyByExample.OpenProblems.Solutions.TbeOp5047

open TopologyByExample TopologyByExample.OpenProblems
open TopologyByExample.OpenProblems.FrontierMined
open TopologyByExample.OpenProblems.Solutions.Sweep30DConstructions

/-- TBE-OP-5047 holds, witnessed by `SigmaCofinite.Sp`. -/
theorem proved :
    HomeomorphismGroupsRowMUA3x034NotFinitelyManyOrbitsAndNotHomeomorphismFixHE148E5 :=
  ⟨SigmaCofinite.Sp, inferInstance, SigmaCofinite.not_finitelyManyOrbits,
    SigmaCofinite.not_hfpp, SigmaCofinite.not_metrizable, inferInstance⟩

end TopologyByExample.OpenProblems.Solutions.TbeOp5047

end
end _Consolidated_014

-- Source: TbeOp5067.lean
section _Consolidated_015

/-!
# TBE-OP-5067: connected T₁, non-rigid, infinitely many homeomorphism orbits

We prove
`HomeomorphismGroupsRowMUA4x054NotRigidAndNotFinitelyManyOrbitsAndT1AndConnected`.
The witness is `RationalSlopeComb.Sp`, a path-connected subspace of `ℝ × ℝ` with `n` segments of
distinct rational slopes attached at `(n, 0)` for `n ≥ 1`. Removing `(n, 0)` leaves `n + 2`
connected components (giving infinitely many orbits), and swapping the two hairs at `(2, 0)` shows
non-rigidity. A short argument; not claimed as new.

This file was written by Gemini (Google DeepMind's AI model, via Antigravity) working
under the direction of Lucas Wiman (lucaswiman).
-/

@[expose] public section

namespace TopologyByExample.OpenProblems.Solutions.TbeOp5067

open TopologyByExample TopologyByExample.OpenProblems
open TopologyByExample.OpenProblems.FrontierMined
open TopologyByExample.OpenProblems.Solutions.Sweep30DConstructions

/-- TBE-OP-5067 holds, witnessed by `RationalSlopeComb.Sp`. -/
theorem proved :
    HomeomorphismGroupsRowMUA4x054NotRigidAndNotFinitelyManyOrbitsAndT1AndConnected :=
  ⟨RationalSlopeComb.Sp, inferInstance, RationalSlopeComb.preconnected,
    RationalSlopeComb.not_finitelyManyOrbits, RationalSlopeComb.not_rigid,
    inferInstance, inferInstance⟩

end TopologyByExample.OpenProblems.Solutions.TbeOp5067

end
end _Consolidated_015

-- Source: TbeOp5071.lean
section _Consolidated_016

/-!
# TBE-OP-5071: connected Hausdorff, non-rigid, infinitely many homeomorphism orbits

We prove
`HomeomorphismGroupsRowMUA4x058NotRigidAndNotFinitelyManyOrbitsAndT2AndConnected`.
The witness is `RationalSlopeComb.Sp`, a path-connected subspace of `ℝ × ℝ` (hence Hausdorff)
that is non-rigid (swapping the two hairs at `(2, 0)`) and has infinitely many orbits (the spine
points `(n, 0)` have pairwise distinct branch orders `n + 2`). A short argument; not claimed as
new.

This file was written by Gemini (Google DeepMind's AI model, via Antigravity) working
under the direction of Lucas Wiman (lucaswiman).
-/

@[expose] public section

namespace TopologyByExample.OpenProblems.Solutions.TbeOp5071

open TopologyByExample TopologyByExample.OpenProblems
open TopologyByExample.OpenProblems.FrontierMined
open TopologyByExample.OpenProblems.Solutions.Sweep30DConstructions

/-- TBE-OP-5071 holds, witnessed by `RationalSlopeComb.Sp`. -/
theorem proved :
    HomeomorphismGroupsRowMUA4x058NotRigidAndNotFinitelyManyOrbitsAndT2AndConnected :=
  ⟨RationalSlopeComb.Sp, inferInstance, RationalSlopeComb.preconnected,
    RationalSlopeComb.not_finitelyManyOrbits, RationalSlopeComb.not_rigid,
    inferInstance, inferInstance⟩

end TopologyByExample.OpenProblems.Solutions.TbeOp5071

end
end _Consolidated_016

-- Source: TbeOp5076.lean
section _Consolidated_017

/-!
# TBE-OP-5076: bihomogeneous, non-compact, connected, not countable dense homogeneous

We prove
`HomeomorphismGroupsRowMUA4x063BihomogeneousAndNotCountableDenseHomogeneouH29D96E`.
The witness is `ℝ × CofiniteTopology ℕ` (`RealCofinite.Sp`). It is connected, non-compact, and
bihomogeneous. Pairs sharing the same real coordinate are exactly the pairs inseparable by
disjoint open sets, so homeomorphisms preserve fibers `{r} × ℕ`. Thus an injective countable dense
graph of `ℚ` cannot be carried onto the set obtained by adding a second point on one fiber, so
countable dense homogeneity fails. A short argument; not claimed as new.

This file was written by Gemini (Google DeepMind's AI model, via Antigravity) working
under the direction of Lucas Wiman (lucaswiman).
-/

@[expose] public section

namespace TopologyByExample.OpenProblems.Solutions.TbeOp5076

open TopologyByExample TopologyByExample.OpenProblems
open TopologyByExample.OpenProblems.FrontierMined
open TopologyByExample.OpenProblems.Solutions.Sweep30DConstructions

/-- TBE-OP-5076 holds, witnessed by `ℝ × CofiniteTopology ℕ`. -/
theorem proved :
    HomeomorphismGroupsRowMUA4x063BihomogeneousAndNotCountableDenseHomogeneouH29D96E :=
  ⟨RealCofinite.Sp, inferInstance, RealCofinite.bihomogeneous, RealCofinite.not_compact,
    RealCofinite.preconnected, RealCofinite.not_cdh, inferInstance⟩

end TopologyByExample.OpenProblems.Solutions.TbeOp5076

end
end _Consolidated_017

-- Source: TbeOp5085.lean
section _Consolidated_018

/-!
# TBE-OP-5085: bihomogeneous, not strongly locally homogeneous, not a topological group

We prove
`HomeomorphismGroupsRowMUA3x072BihomogeneousAndNotStronglyLocallyHomogeneoHF8B5A3`.
The witness is `ℝ × CofiniteTopology ℕ` (`RealCofinite.Sp`). It is bihomogeneous, not Hausdorff
(hence admits no topological group structure), and not strongly locally homogeneous (any
homeomorphism supported outside `ℝ × {0}` fixes `(0, 0)` and hence preserves the fiber
`{0} × ℕ`). A short argument; not claimed as new.

This file was written by Gemini (Google DeepMind's AI model, via Antigravity) working
under the direction of Lucas Wiman (lucaswiman).
-/

@[expose] public section

namespace TopologyByExample.OpenProblems.Solutions.TbeOp5085

open TopologyByExample TopologyByExample.OpenProblems
open TopologyByExample.OpenProblems.FrontierMined
open TopologyByExample.OpenProblems.Solutions.Sweep30DConstructions

/-- TBE-OP-5085 holds, witnessed by `ℝ × CofiniteTopology ℕ`. -/
theorem proved :
    HomeomorphismGroupsRowMUA3x072BihomogeneousAndNotStronglyLocallyHomogeneoHF8B5A3 :=
  ⟨RealCofinite.Sp, inferInstance, RealCofinite.not_admitsGroup, RealCofinite.bihomogeneous,
    RealCofinite.not_slh, inferInstance⟩

end TopologyByExample.OpenProblems.Solutions.TbeOp5085

end
end _Consolidated_018

-- Source: TbeOp5107.lean
section _Consolidated_019

/-!
# TBE-OP-5107: infinitely many homeomorphism orbits, T₁, not Hausdorff

We prove
`HomeomorphismGroupsRowMUA3x094NotFinitelyManyOrbitsAndT1AndNotT2`.
The witness is `SigmaCofinite.Sp := Σ n : ℕ, CofiniteTopology (IterPow n)`, which is `T₁`, not
Hausdorff (its `0`-th summand is `CofiniteTopology ℕ`), and has infinitely many homeomorphism
orbits. A short argument; not claimed as new.

This file was written by Gemini (Google DeepMind's AI model, via Antigravity) working
under the direction of Lucas Wiman (lucaswiman).
-/

@[expose] public section

namespace TopologyByExample.OpenProblems.Solutions.TbeOp5107

open TopologyByExample TopologyByExample.OpenProblems
open TopologyByExample.OpenProblems.FrontierMined
open TopologyByExample.OpenProblems.Solutions.Sweep30DConstructions

/-- TBE-OP-5107 holds, witnessed by `SigmaCofinite.Sp`. -/
theorem proved :
    HomeomorphismGroupsRowMUA3x094NotFinitelyManyOrbitsAndT1AndNotT2 :=
  ⟨SigmaCofinite.Sp, inferInstance, SigmaCofinite.not_finitelyManyOrbits,
    inferInstance, inferInstance, SigmaCofinite.not_t2⟩

end TopologyByExample.OpenProblems.Solutions.TbeOp5107

end
end _Consolidated_019

-- Source: TbeOp5117.lean
section _Consolidated_020

/-!
# TBE-OP-5117: strongly 2-homogeneous, not strongly locally homogeneous, non-torsion homeo group

We prove
`HomeomorphismGroupsRowMUA3x104NotTorsionHomeomorphismGroupAndStrongly2HomH4DBD1B`.
The witness is `RealCoLine.Sp`, the real affine plane `ℝ × ℝ` with complements of affine lines as
a subbasis. It is `T₁`, strongly 2-homogeneous, fails strong local homogeneity, and admits the
horizontal translation `(x, y) ↦ (x + 1, y)` of infinite order. A short argument; not claimed as
new.

This file was written by Gemini (Google DeepMind's AI model, via Antigravity) working
under the direction of Lucas Wiman (lucaswiman).
-/

@[expose] public section

namespace TopologyByExample.OpenProblems.Solutions.TbeOp5117

open TopologyByExample TopologyByExample.OpenProblems
open TopologyByExample.OpenProblems.FrontierMined
open TopologyByExample.OpenProblems.Solutions.Sweep30DConstructions

/-- TBE-OP-5117 holds, witnessed by `RealCoLine.Sp`. -/
theorem proved :
    HomeomorphismGroupsRowMUA3x104NotTorsionHomeomorphismGroupAndStrongly2HomH4DBD1B :=
  ⟨RealCoLine.Sp, inferInstance, RealCoLine.stronglyTwoHomogeneous, RealCoLine.not_slh,
    inferInstance, RealCoLine.not_torsion⟩

end TopologyByExample.OpenProblems.Solutions.TbeOp5117

end
end _Consolidated_020

-- Source: TbeOp5026.lean
section _Consolidated_021

/-!
# TBE-OP-5026: bihomogeneous, not strongly 2-homogeneous, not a topological group

We prove
`HomeomorphismGroupsRowMUA3x013BihomogeneousAndNotStrongly2HomogeneousAndNH07069E`.
The witness is the disjoint sum `CofiniteTopology ℕ ⊕ CofiniteTopology ℕ`. Each summand is
strongly 2-homogeneous, hence bihomogeneous, so the self-sum is bihomogeneous. Because each
summand is connected and nontrivial, no homeomorphism maps two points in the same summand to
points in different summands, so strong 2-homogeneity fails. The space is not Hausdorff, hence
admits no topological group structure. A short argument; not claimed as new.

This file was written by Gemini (Google DeepMind's AI model, via Antigravity) working
under the direction of Lucas Wiman (lucaswiman).
-/

@[expose] public section

namespace TopologyByExample.OpenProblems.Solutions.TbeOp5026

open TopologyByExample TopologyByExample.OpenProblems
open TopologyByExample.OpenProblems.FrontierMined
open TopologyByExample.OpenProblems.Solutions.Sweep30DHomeo

/-- TBE-OP-5026 holds, witnessed by `CofiniteTopology ℕ ⊕ CofiniteTopology ℕ`. -/
theorem proved :
    HomeomorphismGroupsRowMUA3x013BihomogeneousAndNotStrongly2HomogeneousAndNH07069E :=
  ⟨CofinitePair.Sp, inferInstance, CofinitePair.not_admitsGroup, CofinitePair.bihomogeneous,
    CofinitePair.not_s2h, inferInstance⟩

end TopologyByExample.OpenProblems.Solutions.TbeOp5026

end
end _Consolidated_021

-- Source: TbeOp5028.lean
section _Consolidated_022

/-!
# TBE-OP-5028: strongly locally homogeneous, Hausdorff, not metrizable

We prove
`HomeomorphismGroupsRowMUA3x015StronglyLocallyHomogeneousAndT2AndNotMetrizable`.
The witness is the continuum power of the real line `RealsContinuumPower := unitInterval → ℝ`.
It is Hausdorff, fails to be first-countable and hence is not metrizable, and is strongly locally
homogeneous by `RealPowerStrongLocalHomogeneity.stronglyLocallyHomogeneousSpace_pi_real`. A short
argument; not claimed as new.

This file was written by Gemini (Google DeepMind's AI model, via Antigravity) working
under the direction of Lucas Wiman (lucaswiman).
-/

@[expose] public section

namespace TopologyByExample.OpenProblems.Solutions.TbeOp5028

open TopologyByExample TopologyByExample.OpenProblems
open TopologyByExample.OpenProblems.FrontierMined
open TopologyByExample.OpenProblems.Solutions.Sweep30DHomeo

/-- TBE-OP-5028 holds, witnessed by `RealsContinuumPower`. -/
theorem proved :
    HomeomorphismGroupsRowMUA3x015StronglyLocallyHomogeneousAndT2AndNotMetrizable :=
  ⟨RealsContinuumPower, inferInstance,
    not_metrizableSpace_of_not_firstCountable RealsContinuumPower.not_firstCountableTopology,
    RealPowerStrongLocalHomogeneity.stronglyLocallyHomogeneousSpace_pi_real unitInterval,
    inferInstance, inferInstance⟩

end TopologyByExample.OpenProblems.Solutions.TbeOp5028

end
end _Consolidated_022

-- Source: TbeOp5032.lean
section _Consolidated_023

/-!
# TBE-OP-5032: finite homeomorphism group, T₁, not metrizable

We prove
`HomeomorphismGroupsRowMUA3x019FiniteHomeomorphismGroupAndT1AndNotMetrizable`.
The witness is the one-point cofinite extension `CofiniteExt.Sp` of `RigidDendrite`: open sets
restrict to open sets on `RigidDendrite` and neighbourhoods of the added point are cofinite. It is
`T₁`, not `T₂` (hence not metrizable), and rigid (the added point is the unique point inseparable
from every other point, and `RigidDendrite` is rigid), so its homeomorphism group is finite. A
short argument; not claimed as new.

This file was written by Gemini (Google DeepMind's AI model, via Antigravity) working
under the direction of Lucas Wiman (lucaswiman).
-/

@[expose] public section

namespace TopologyByExample.OpenProblems.Solutions.TbeOp5032

open TopologyByExample TopologyByExample.OpenProblems
open TopologyByExample.OpenProblems.FrontierMined
open TopologyByExample.OpenProblems.Solutions.Sweep30DHomeo

/-- TBE-OP-5032 holds, witnessed by the one-point cofinite extension of `RigidDendrite`. -/
theorem proved :
    HomeomorphismGroupsRowMUA3x019FiniteHomeomorphismGroupAndT1AndNotMetrizable :=
  ⟨CofiniteExt.Sp, inferInstance, CofiniteExt.finiteHomeo, CofiniteExt.not_metrizable,
    inferInstance, inferInstance⟩

end TopologyByExample.OpenProblems.Solutions.TbeOp5032

end
end _Consolidated_023

-- Source: TbeOp5036.lean
section _Consolidated_024

/-!
# TBE-OP-5036: countable homeomorphism group, T₁, not metrizable

We prove
`HomeomorphismGroupsRowMUA3x023CountableHomeomorphismGroupAndT1AndNotMetrizable`.
The witness is the one-point cofinite extension `CofiniteExt.Sp` of `RigidDendrite`, which is
rigid (hence has a countable homeomorphism group), `T₁`, and not `T₂` (hence not metrizable). A
short argument; not claimed as new.

This file was written by Gemini (Google DeepMind's AI model, via Antigravity) working
under the direction of Lucas Wiman (lucaswiman).
-/

@[expose] public section

namespace TopologyByExample.OpenProblems.Solutions.TbeOp5036

open TopologyByExample TopologyByExample.OpenProblems
open TopologyByExample.OpenProblems.FrontierMined
open TopologyByExample.OpenProblems.Solutions.Sweep30DHomeo

/-- TBE-OP-5036 holds, witnessed by the one-point cofinite extension of `RigidDendrite`. -/
theorem proved :
    HomeomorphismGroupsRowMUA3x023CountableHomeomorphismGroupAndT1AndNotMetrizable :=
  ⟨CofiniteExt.Sp, inferInstance, CofiniteExt.countableHomeo, CofiniteExt.not_metrizable,
    inferInstance, inferInstance⟩

end TopologyByExample.OpenProblems.Solutions.TbeOp5036

end
end _Consolidated_024
