/-
Copyright (c) 2026 David R. MacIver, contributors. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Evgenii Pavlov, David R. MacIver, Deklan Webster, Lucas Wiman
-/
module

import Mathlib.Order.Zorn
public import Mathlib.SetTheory.Cardinal.Ordinal
import Mathlib.Tactic.DeriveFintype
public import Mathlib.Topology.Compactification.StoneCech
import Mathlib.Topology.Connected.Basic
import Mathlib.Topology.LocalAtTarget
import Mathlib.Topology.MetricSpace.Closeds
import Mathlib.Topology.MetricSpace.HausdorffDistance
import Mathlib.Topology.Separation.Regular
import Mathlib.Topology.Sets.VietorisTopology
public import Mathlib.Topology.UrysohnsLemma
public import TopologyByExample.OpenProblems.PearlTopologyProceedings1
public import TopologyByExample.Spaces.MarkedWordSpace
public import TopologyByExample.Theorems.SparseTwin088
import TopologyByExample.Theorems.DiscreteNaturalsPower

/-!
# Consolidated module `TopologyByExample.OpenProblems.Resolved.PearlTopologyProceedings1`

Consolidated from 10 open-problem solution module(s).

This file was consolidated by Antigravity (Google's AI model) working under the direction
of David R. MacIver, who reviews it and is responsible for it.
-/

-- Source: AgySetTheoryWave12E.lean
section _Consolidated_001

/-!
# Wave 12E: Williams Coabsoluteness of `ℕ*`, `ℝ*`, `ℕ* × ℕ*`, and `ℝ* × ℝ*` under CH

This module proves Woods's / Williams's coabsoluteness theorem under the Continuum Hypothesis
(`𝔠 = ℵ₁`): every nonempty compact Hausdorff space having an `ω`-closed `π`-base of cardinality
at most `𝔠` with no isolated points has a dense tree `π`-base indexed by the canonical `ω₁`-tree
`UTree = Σ α : ω₁, (Iio α → ω₁)`, hence has the Stone space of `RO(UTree)` as its Iliadis
absolute. Consequently, any two such spaces are coabsolute under CH.

Applying this to `ℕ*`, `ℝ*`, and their products resolves three open problems (210 pts):

1. `TBE-OP-0196` (`PearlP01BetaNatAndBetaRealRemaindersCoabsolute`, A-tier, CH `consistent`):
   `ℕ*` and `ℝ*` are coabsolute under CH.
2. `TBE-OP-0197` (`PearlP02BetaNatRemainderCoabsoluteWithSquare`, A-tier, CH `consistent`):
   `ℕ*` and `ℕ* × ℕ*` are coabsolute under CH.
3. `TBE-OP-4273` (`PearlP03BetaRealRemainderCoabsoluteWithSquare`, B-tier, CH `consistent`):
   `ℝ*` and `ℝ* × ℝ*` are coabsolute under CH.

This file was written by Antigravity (Google's Gemini 4 Neon) working under the direction of
Evgenii Pavlov.
-/

@[expose] public section

open Set Filter Topology Function TopologicalSpace
open scoped Cardinal unitInterval

namespace TopologyByExample.OpenProblems.Solutions.AgySetTheoryWave12E

/-! ### Section 1: Universal `ω₁`-tree `UTree`, regular open algebra `ROTree`, and Stone space -/

private abbrev Ω₁ : Type := TopologyByExample.OmegaOne

private theorem mk_omegaOne : #Ω₁ = ℵ₁ := by
  have h1 : Cardinal.lift.{1, 0} #Ω₁ = Cardinal.lift.{1, 0} (ℵ₁ : Cardinal.{0}) := by
    have heq := Cardinal.lift_mk_eq'.mpr ⟨TopologyByExample.OmegaOne.mk.symm.toEquiv⟩
    rw [Cardinal.lift_uzero, Ordinal.cardinalMk_Iio, Ordinal.card_omega] at heq
    exact heq
  exact Cardinal.lift_injective h1

/-- The canonical `ℵ₁`-branching tree of height `ω₁`. -/
private abbrev UTree : Type := Σ α : Ω₁, (Set.Iio α → Ω₁)

/-- Tree extension order: `TreeLe s t` means `t` extends `s` (so `W t ⊆ W s`). -/
private def TreeLe (s t : UTree) : Prop :=
  ∃ h : s.1 ≤ t.1, ∀ β : Set.Iio s.1, t.2 ⟨β.val, lt_of_lt_of_le β.property h⟩ = s.2 β

private theorem treeLe_refl (s : UTree) : TreeLe s s := ⟨le_rfl, fun _ => rfl⟩

private theorem treeLe_trans {s t r : UTree} (h1 : TreeLe s t) (h2 : TreeLe t r) :
    TreeLe s r := by
  rcases h1 with ⟨hst, h1⟩
  rcases h2 with ⟨htr, h2⟩
  refine ⟨hst.trans htr, fun β => ?_⟩
  rw [h2 ⟨β.val, lt_of_lt_of_le β.property hst⟩, h1 β]

/-- Regular open subsets of `UTree` (downward-closed under `TreeLe` and dense-closure closed). -/
private def IsRegTree (A : Set UTree) : Prop :=
  (∀ s ∈ A, ∀ t, TreeLe s t → t ∈ A) ∧
  (∀ s : UTree, (∀ t, TreeLe s t → ∃ r, TreeLe t r ∧ r ∈ A) → s ∈ A)

@[ext]
private structure ROTree : Type where
  val : Set UTree
  property : IsRegTree val

private def roTreeCompl (A : ROTree) : ROTree :=
  ⟨{s : UTree | ∀ t, TreeLe s t → t ∉ A.val},
    ⟨fun _ hs _ hst r htr => hs r (treeLe_trans hst htr),
     fun s h t hst htA => by
       obtain ⟨r, htr, hr⟩ := h t hst
       exact hr r (treeLe_refl r) (A.property.1 t htA r htr)⟩⟩

private def roTreeInf (A B : ROTree) : ROTree :=
  ⟨A.val ∩ B.val,
    ⟨fun s ⟨hA, hB⟩ t hst => ⟨A.property.1 s hA t hst, B.property.1 s hB t hst⟩,
     fun s h => ⟨A.property.2 s fun t hst => let ⟨r, htr, hr⟩ := h t hst; ⟨r, htr, hr.1⟩,
       B.property.2 s fun t hst => let ⟨r, htr, hr⟩ := h t hst; ⟨r, htr, hr.2⟩⟩⟩⟩

private def roTreeSup (A B : ROTree) : ROTree :=
  roTreeCompl (roTreeInf (roTreeCompl A) (roTreeCompl B))

private def roTreeBot : ROTree :=
  ⟨∅, ⟨fun _ h => h.elim, fun s h => let ⟨_, _, hr⟩ := h s (treeLe_refl s); hr⟩⟩

private def roTreeTop : ROTree :=
  ⟨univ, ⟨fun _ _ _ _ => mem_univ _, fun _ _ => mem_univ _⟩⟩

private theorem roTree_le_compl_iff {A B : ROTree} :
    A.val ⊆ (roTreeCompl B).val ↔ A.val ∩ B.val = ∅ := by
  constructor
  · intro h
    ext s; simp only [mem_inter_iff, mem_empty_iff_false, iff_false, not_and]
    intro hsA hsB
    exact h hsA s (treeLe_refl s) hsB
  · intro h s hsA t hst htB
    have htA : t ∈ A.val := A.property.1 s hsA t hst
    have : t ∈ A.val ∩ B.val := ⟨htA, htB⟩
    rw [h] at this
    exact this

private theorem roTree_compl_compl (A : ROTree) : roTreeCompl (roTreeCompl A) = A := by
  ext s
  constructor
  · intro hs
    refine A.property.2 s fun t hst => ?_
    have hnot : ¬ ∀ r, TreeLe t r → r ∉ A.val := hs t hst
    push Not at hnot
    exact hnot
  · intro hsA t hst htc
    exact htc t (treeLe_refl t) (A.property.1 s hsA t hst)

private instance : BooleanAlgebra ROTree where
  le A B := A.val ⊆ B.val
  le_refl _ := Subset.rfl
  le_trans _ _ _ := Subset.trans
  le_antisymm _ _ h1 h2 := ROTree.ext (Subset.antisymm h1 h2)
  inf := roTreeInf
  inf_le_left _ _ := inter_subset_left
  inf_le_right _ _ := inter_subset_right
  le_inf _ _ _ h1 h2 := subset_inter h1 h2
  sup := roTreeSup
  le_sup_left A B s hsA t hst hnot := hnot.1 t (treeLe_refl t) (A.property.1 s hsA t hst)
  le_sup_right A B s hsB t hst hnot := hnot.2 t (treeLe_refl t) (B.property.1 s hsB t hst)
  sup_le A B C hAC hBC s hs := by
    refine C.property.2 s fun t hst => ?_
    have hnot : ¬ (t ∈ (roTreeCompl A).val ∧ t ∈ (roTreeCompl B).val) := hs t hst
    by_cases h1 : t ∈ (roTreeCompl A).val
    · have h2 : ¬ ∀ r, TreeLe t r → r ∉ B.val := fun hb => hnot ⟨h1, hb⟩
      push Not at h2
      obtain ⟨r, htr, hrB⟩ := h2
      exact ⟨r, htr, hBC hrB⟩
    · have h1' : ¬ ∀ r, TreeLe t r → r ∉ A.val := h1
      push Not at h1'
      obtain ⟨r, htr, hrA⟩ := h1'
      exact ⟨r, htr, hAC hrA⟩
  le_sup_inf A B C s h := by
    rcases h with ⟨hAB, hAC⟩
    refine (roTreeSup A (roTreeInf B C)).property.2 s fun t hst => ?_
    by_cases hA : ∃ r, TreeLe t r ∧ r ∈ A.val
    · obtain ⟨r, htr, hrA⟩ := hA
      exact ⟨r, htr, fun u hru hu => hu.1 u (treeLe_refl u) (A.property.1 r hrA u hru)⟩
    · push Not at hA
      have htAc : t ∈ (roTreeCompl A).val := hA
      have hB' : ¬ ∀ r, TreeLe t r → r ∉ B.val := fun hBc => hAB t hst ⟨htAc, hBc⟩
      push Not at hB'
      obtain ⟨r₁, htr₁, hr₁B⟩ := hB'
      have hr₁Ac : r₁ ∈ (roTreeCompl A).val := (roTreeCompl A).property.1 t htAc r₁ htr₁
      have hC' : ¬ ∀ r, TreeLe r₁ r → r ∉ C.val := fun hCc =>
        hAC r₁ (treeLe_trans hst htr₁) ⟨hr₁Ac, hCc⟩
      push Not at hC'
      obtain ⟨r₂, hr₁r₂, hr₂C⟩ := hC'
      have hr₂B : r₂ ∈ B.val := B.property.1 r₁ hr₁B r₂ hr₁r₂
      refine ⟨r₂, treeLe_trans htr₁ hr₁r₂, fun u hr₂u hu =>
        hu.2 u (treeLe_refl u) ⟨B.property.1 r₂ hr₂B u hr₂u, C.property.1 r₂ hr₂C u hr₂u⟩⟩
  bot := roTreeBot
  bot_le _ := empty_subset _
  top := roTreeTop
  le_top _ := subset_univ _
  compl := roTreeCompl
  sdiff A B := roTreeInf A (roTreeCompl B)
  sdiff_eq _ _ := rfl
  himp A B := roTreeSup B (roTreeCompl A)
  himp_eq _ _ := rfl
  inf_compl_le_bot A s h := h.2 s (treeLe_refl s) h.1
  top_le_sup_compl A s _ t hst h := h.2 t (treeLe_refl t) h.1

private theorem roTree_exists_sSup (𝒮 : Set ROTree) :
    ∃ B : ROTree, (∀ A ∈ 𝒮, A ≤ B) ∧ (∀ C : ROTree, (∀ A ∈ 𝒮, A ≤ C) → B ≤ C) := by
  let S : Set UTree := {s | ∀ t, TreeLe s t → ∃ r, TreeLe t r ∧ ∃ A ∈ 𝒮, r ∈ A.val}
  have hSreg : IsRegTree S :=
    ⟨fun s hs t hst u htu => hs u (treeLe_trans hst htu),
     fun s h t hst => by
       obtain ⟨r, htr, hr⟩ := h t hst
       obtain ⟨u, hru, hu⟩ := hr r (treeLe_refl r)
       exact ⟨u, treeLe_trans htr hru, hu⟩⟩
  refine ⟨⟨S, hSreg⟩, ?_, ?_⟩
  · intro A hA s hsA t hst
    exact ⟨t, treeLe_refl t, A, hA, A.property.1 s hsA t hst⟩
  · intro C hC s hs
    refine C.property.2 s fun t hst => ?_
    obtain ⟨r, htr, A, hA, hrA⟩ := hs t hst
    exact ⟨r, htr, hC A hA hrA⟩

/-- The canonical universal Stone space `E := StoneSpace (ROTree)`. -/
private abbrev TreeStoneSpace : Type :=
  {u : ROTree → Bool //
    u ⊥ = false ∧ u ⊤ = true ∧
    (∀ A, u Aᶜ = !u A) ∧ (∀ A B, u (A ⊓ B) = (u A && u B))}

private theorem treeStone_mono (u : TreeStoneSpace) {A B : ROTree} (hle : A ≤ B)
    (hA : u.val A = true) : u.val B = true := by
  have hinf : A ⊓ B = A := inf_eq_left.mpr hle
  have h := u.property.2.2.2 A B
  rw [hinf, hA] at h
  simpa only [Bool.true_and] using h.symm

private theorem exists_treeStone_of_fip {ℱ : Set ROTree}
    (hfip : ∀ F : Finset ROTree, (↑F : Set ROTree) ⊆ ℱ → F.inf id ≠ ⊥) :
    ∃ u : TreeStoneSpace, ∀ A ∈ ℱ, u.val A = true := by
  classical
  let 𝒞 : Set (Set ROTree) := {𝒢 |
    ℱ ⊆ 𝒢 ∧ (⊥ : ROTree) ∉ 𝒢 ∧
    (∀ x y, x ∈ 𝒢 → y ∈ 𝒢 → x ⊓ y ∈ 𝒢) ∧
    (∀ x y, x ∈ 𝒢 → x ≤ y → y ∈ 𝒢)}
  let gen : Set ROTree := {B | ∃ F : Finset ROTree, (↑F : Set ROTree) ⊆ ℱ ∧ F.inf id ≤ B}
  have hgen_mem : gen ∈ 𝒞 := by
    refine ⟨fun A hA => ⟨{A}, by simpa using hA, by simp⟩,
      fun ⟨F, hF, hle⟩ => hfip F hF (le_bot_iff.mp hle),
      fun x y ⟨F₁, hF₁, h1⟩ ⟨F₂, hF₂, h2⟩ =>
        ⟨F₁ ∪ F₂, by rw [Finset.coe_union]; exact union_subset hF₁ hF₂,
          le_inf ((Finset.inf_mono Finset.subset_union_left).trans h1)
            ((Finset.inf_mono Finset.subset_union_right).trans h2)⟩,
      fun x y ⟨F, hF, h1⟩ hxy => ⟨F, hF, h1.trans hxy⟩⟩
  obtain ⟨M, hMmax⟩ := zorn_subset 𝒞 fun c hc hchain => by
    by_cases hce : c.Nonempty
    · refine ⟨⋃₀ c, ⟨?_, ?_, ?_, ?_⟩, fun s hs => subset_sUnion_of_mem hs⟩
      · obtain ⟨s, hs⟩ := hce; exact (hc hs).1.trans (subset_sUnion_of_mem hs)
      · rintro ⟨s, hs, hbot⟩; exact (hc hs).2.1 hbot
      · rintro x y ⟨s₁, hs₁, hx⟩ ⟨s₂, hs₂, hy⟩
        rcases hchain.total hs₁ hs₂ with h12 | h21
        · exact mem_sUnion.mpr ⟨s₂, hs₂, (hc hs₂).2.2.1 x y (h12 hx) hy⟩
        · exact mem_sUnion.mpr ⟨s₁, hs₁, (hc hs₁).2.2.1 x y hx (h21 hy)⟩
      · rintro x y ⟨s, hs, hx⟩ hxy
        exact mem_sUnion.mpr ⟨s, hs, (hc hs).2.2.2 x y hx hxy⟩
    · refine ⟨gen, hgen_mem, fun s hs => (hce ⟨s, hs⟩).elim⟩
  have hM := hMmax.prop
  have hMtop : (⊤ : ROTree) ∈ M := by
    have hgen_top : (⊤ : ROTree) ∈ gen := ⟨∅, by simp only [Finset.coe_empty, empty_subset], le_top⟩
    by_cases hne : M.Nonempty
    · obtain ⟨a, ha⟩ := hne; exact hM.2.2.2 a ⊤ ha le_top
    · have hMsub : M ⊆ gen := fun x hx => (hne ⟨x, hx⟩).elim
      exact (hMmax.eq_of_subset hgen_mem hMsub) ▸ hgen_top
  have hMcompl : ∀ x : ROTree, x ∈ M ∨ xᶜ ∈ M := by
    intro x
    by_cases hx : x ∈ M
    · exact Or.inl hx
    · right
      by_contra hxc
      have hbad : ∃ m ∈ M, m ⊓ x = ⊥ := by
        by_contra hno; push Not at hno
        let M' : Set ROTree := {y | ∃ m ∈ M, m ⊓ x ≤ y}
        have hsub : M ⊆ M' := fun m hm => ⟨m, hm, inf_le_left⟩
        have hM' : M' ∈ 𝒞 :=
          ⟨hM.1.trans hsub, fun ⟨m, hm, hle⟩ => hno m hm (le_bot_iff.mp hle),
            fun y₁ y₂ ⟨m₁, hm₁, h1⟩ ⟨m₂, hm₂, h2⟩ =>
              ⟨m₁ ⊓ m₂, hM.2.2.1 m₁ m₂ hm₁ hm₂,
                le_inf ((inf_le_inf_right x inf_le_left).trans h1)
                  ((inf_le_inf_right x inf_le_right).trans h2)⟩,
            fun y₁ y₂ ⟨m, hm, h1⟩ h12 => ⟨m, hm, h1.trans h12⟩⟩
        have heq := hMmax.eq_of_subset hM' hsub
        exact hx (heq ▸ ⟨⊤, hMtop, inf_le_right⟩)
      obtain ⟨m, hm, hmx⟩ := hbad
      have hle : m ≤ xᶜ := le_compl_iff_disjoint_right.mpr (disjoint_iff.mpr hmx)
      exact hxc (hM.2.2.2 m xᶜ hm hle)
  have hMnotboth : ∀ x : ROTree, ¬ (x ∈ M ∧ xᶜ ∈ M) := fun x ⟨h1, h2⟩ =>
    hM.2.1 (by simpa only [inf_compl_self] using hM.2.2.1 x xᶜ h1 h2)
  refine ⟨⟨fun x => decide (x ∈ M), ?_, ?_, ?_, ?_⟩, fun A hA => by simp [hM.1 hA]⟩
  · simp only [hM.2.1, decide_false]
  · simp only [hMtop, decide_true]
  · intro x
    rcases hMcompl x with hx | hxc
    · have : xᶜ ∉ M := fun h => hMnotboth x ⟨hx, h⟩
      simp only [this, decide_false, hx, decide_true, Bool.not_true]
    · have : x ∉ M := fun h => hMnotboth x ⟨h, hxc⟩
      simp only [hxc, decide_true, this, decide_false, Bool.not_false]
  · intro x y
    by_cases hx : x ∈ M <;> by_cases hy : y ∈ M
    · simp only [hM.2.2.1 x y hx hy, decide_true, hx, hy, Bool.and_self]
    · have : x ⊓ y ∉ M := fun h => hy (hM.2.2.2 _ _ h inf_le_right)
      simp only [this, decide_false, hx, decide_true, hy, Bool.and_false]
    · have : x ⊓ y ∉ M := fun h => hx (hM.2.2.2 _ _ h inf_le_left)
      simp only [this, decide_false, hx, hy, decide_true, Bool.and_true]
    · have : x ⊓ y ∉ M := fun h => hx (hM.2.2.2 _ _ h inf_le_left)
      simp only [this, decide_false, hx, hy, Bool.and_self]

private theorem exists_treeStone_mem {A : ROTree} (hA : A ≠ ⊥) :
    ∃ u : TreeStoneSpace, u.val A = true := by
  obtain ⟨u, hu⟩ := exists_treeStone_of_fip (ℱ := {A}) fun F hF => by
    intro hbot
    by_cases hAF : A ∈ F
    · have hge : A ≤ F.inf id := Finset.le_inf fun B hB => by
        have hBA : B = A := hF hB; rw [hBA]; exact le_rfl
      exact hA (le_bot_iff.mp (hge.trans hbot.le))
    · have hFe : F = ∅ := by
        ext B; simp only [Finset.notMem_empty, iff_false]
        intro hB; have : B = A := hF hB; exact hAF (this ▸ hB)
      rw [hFe, Finset.inf_empty] at hbot
      have hroot :
          (⟨⊥, fun β => (not_lt_bot (mem_Iio.mp β.property)).elim⟩ : UTree) ∈ (⊤ : ROTree).val :=
        mem_univ _
      rw [hbot] at hroot
      exact hroot
  exact ⟨u, hu A rfl⟩

private theorem treeStone_compact : CompactSpace TreeStoneSpace := by
  let P : Set (ROTree → Bool) := {u |
    u ⊥ = false ∧ u ⊤ = true ∧
    (∀ A, u Aᶜ = !u A) ∧ (∀ A B, u (A ⊓ B) = (u A && u B))}
  have hPclosed : IsClosed P := by
    have h1 : IsClosed {u : ROTree → Bool | u ⊥ = false} :=
      isClosed_eq (continuous_apply ⊥) continuous_const
    have h2 : IsClosed {u : ROTree → Bool | u ⊤ = true} :=
      isClosed_eq (continuous_apply ⊤) continuous_const
    have h3 : IsClosed {u : ROTree → Bool | ∀ A : ROTree, u Aᶜ = !u A} := by
      simp_rw [Set.ofPred_forall]
      exact isClosed_iInter fun A =>
        isClosed_eq (continuous_apply Aᶜ)
          ((continuous_of_discreteTopology (f := fun b : Bool => !b)).comp (continuous_apply A))
    have h4 : IsClosed {u : ROTree → Bool | ∀ A B : ROTree, u (A ⊓ B) = (u A && u B)} := by
      simp_rw [Set.ofPred_forall]
      exact isClosed_iInter fun A => isClosed_iInter fun B =>
        isClosed_eq (continuous_apply (A ⊓ B))
          (show Continuous (fun u : ROTree → Bool =>
            (fun p : Bool × Bool => p.1 && p.2) (u A, u B))
            from (continuous_of_discreteTopology (f := fun p : Bool × Bool => p.1 && p.2)).comp
              ((continuous_apply A).prodMk (continuous_apply B)))
    exact h1.inter (h2.inter (h3.inter h4))
  exact isCompact_iff_compactSpace.mp hPclosed.isCompact

private theorem treeStone_extremallyDisconnected : ExtremallyDisconnected TreeStoneSpace := by
  classical
  constructor
  intro U hUo
  let basic : ROTree → Set TreeStoneSpace := fun A => {u | u.val A = true}
  have hbasic_clop : ∀ A : ROTree, IsClopen (basic A) := fun A =>
    (isClopen_discrete {true}).preimage ((continuous_apply A).comp continuous_subtypeVal)
  have hbasic_nhds : ∀ (u : TreeStoneSpace) {V : Set TreeStoneSpace},
      IsOpen V → u ∈ V → ∃ A : ROTree, u ∈ basic A ∧ basic A ⊆ V := by
    intro u V hVo huV
    rw [isOpen_induced_iff] at hVo
    obtain ⟨W, hWo, rfl⟩ := hVo
    rw [isOpen_pi_iff] at hWo
    obtain ⟨J, T, hT, hJT⟩ := hWo u.val huV
    let A : ROTree := J.inf fun i => if u.val i then i else iᶜ
    have huA : u.val A = true := by
      change u.val (J.inf fun i => if u.val i then i else iᶜ) = true
      clear hJT hT
      induction J using Finset.cons_induction with
      | empty => exact u.property.2.1
      | cons i s his ih =>
        rw [Finset.inf_cons, u.property.2.2.2, ih, Bool.and_true]
        cases h : u.val i <;> simp [u.property.2.2.1, h]
    refine ⟨A, huA, fun v hv => hJT fun i hi => ?_⟩
    have hle : A ≤ (if u.val i then i else iᶜ) := Finset.inf_le hi
    have hvi := treeStone_mono v hle hv
    have heq : v.val i = u.val i := by
      cases h : u.val i
      · simp only [h, Bool.false_eq_true, ↓reduceIte] at hvi
        rw [v.property.2.2.1, Bool.not_eq_true'] at hvi
        exact hvi
      · simpa only [h, ↓reduceIte] using hvi
    rw [heq]; exact (hT i hi).2
  let 𝒮 : Set ROTree := {A | basic A ⊆ U}
  obtain ⟨B, hB_ub, hB_lub⟩ := roTree_exists_sSup 𝒮
  have hcl_eq : closure U = basic B := by
    refine Subset.antisymm ?_ ?_
    · refine (hbasic_clop B).isClosed.closure_subset_iff.mpr fun u hu => ?_
      obtain ⟨A, huA, hAU⟩ := hbasic_nhds u hUo hu
      exact treeStone_mono u (hB_ub A hAU) huA
    · intro u huB
      rw [mem_closure_iff]
      intro V hVo huV
      obtain ⟨C, huC, hCV⟩ := hbasic_nhds u hVo huV
      have hBC_ne : B ⊓ C ≠ ⊥ := by
        intro hbot
        have h1 : u.val (B ⊓ C) = true := by rw [u.property.2.2.2, huB, huC]; rfl
        rw [hbot, u.property.1] at h1
        exact Bool.false_ne_true h1
      have hex_A : ∃ A ∈ 𝒮, A ⊓ C ≠ ⊥ := by
        by_contra hall; push Not at hall
        have hle_Cc : B ≤ Cᶜ := hB_lub Cᶜ fun A hA =>
          le_compl_iff_disjoint_right.mpr (disjoint_iff.mpr (hall A hA))
        exact hBC_ne (disjoint_iff.mp (le_compl_iff_disjoint_right.mp hle_Cc))
      obtain ⟨A, hA𝒮, hAC⟩ := hex_A
      obtain ⟨v, hvAC⟩ := exists_treeStone_mem hAC
      exact ⟨v, hCV (treeStone_mono v inf_le_right hvAC), hA𝒮 (treeStone_mono v inf_le_left hvAC)⟩
  rw [hcl_eq]
  exact (hbasic_clop B).isOpen

/-! ### Section 2: Compact `T₂` space with a `UTree` `π`-base has `TreeStoneSpace` as absolute -/

private structure HasTreePiBase (X : Type) [TopologicalSpace X] (W : UTree → Set X) : Prop where
  isOpen : ∀ s, IsOpen (W s)
  nonempty : ∀ s, (W s).Nonempty
  anti : ∀ {s t}, TreeLe s t → W t ⊆ W s
  disj : ∀ {s t}, ¬ TreeLe s t → ¬ TreeLe t s → Disjoint (W s) (W t)
  piBase : ∀ {U : Set X}, IsOpen U → U.Nonempty → ∃ s : UTree, W s ⊆ U

private def treePiBasePhi {X : Type} [TopologicalSpace X] {W : UTree → Set X}
    (hW : HasTreePiBase X W) (U : Set X) : ROTree :=
  ⟨{s : UTree | W s ⊆ interior (closure U)},
    ⟨fun _ hs _ hst => (hW.anti hst).trans hs,
     fun s h => by
       classical
       have hsub : W s ⊆ closure U := by
         intro x hx
         rw [mem_closure_iff]
         intro V hVo hxV
         obtain ⟨t, ht⟩ := hW.piBase (hVo.inter (hW.isOpen s)) ⟨x, hxV, hx⟩
         have hcomp : TreeLe s t ∨ TreeLe t s := by
           by_contra hnc; push Not at hnc
           obtain ⟨y, hy⟩ := hW.nonempty t
           exact Set.disjoint_left.mp (hW.disj hnc.1 hnc.2) (ht hy).2 hy
         let t' : UTree := if TreeLe s t then t else s
         have hst' : TreeLe s t' := by
           dsimp only [t']; split_ifs with h1
           · exact h1
           · exact treeLe_refl s
         have ht'V : W t' ⊆ V := by
           dsimp only [t']; split_ifs with h1
           · exact ht.trans inter_subset_left
           · have hts : TreeLe t s := hcomp.resolve_left h1
             exact (hW.anti hts).trans (ht.trans inter_subset_left)
         obtain ⟨r, ht'r, hr⟩ := h t' hst'
         obtain ⟨z, hz⟩ := hW.nonempty r
         have hzcl : z ∈ closure U := interior_subset (hr hz)
         obtain ⟨w, hw1, hw2⟩ := (mem_closure_iff.mp hzcl) (W r) (hW.isOpen r) hz
         exact ⟨w, ht'V (hW.anti ht'r hw1), hw2⟩
       exact interior_maximal hsub (hW.isOpen s)⟩⟩

private theorem treePiBasePhi_inter {X : Type} [TopologicalSpace X] {W : UTree → Set X}
    (hW : HasTreePiBase X W) {U V : Set X} (hUo : IsOpen U) :
    treePiBasePhi hW (U ∩ V) = treePiBasePhi hW U ⊓ treePiBasePhi hW V := by
  apply le_antisymm
  · exact le_inf (fun _ hs => hs.trans (interior_mono (closure_mono inter_subset_left)))
      (fun _ hs => hs.trans (interior_mono (closure_mono inter_subset_right)))
  · intro s ⟨hsU, hsV⟩
    have hsub : W s ⊆ closure (U ∩ V) := by
      intro x hx
      rw [mem_closure_iff]
      intro O hOo hxO
      have hxclU : x ∈ closure U := interior_subset (hsU hx)
      obtain ⟨y, ⟨hyO, hys⟩, hyU⟩ :=
        (mem_closure_iff.mp hxclU) (O ∩ W s) (hOo.inter (hW.isOpen s)) ⟨hxO, hx⟩
      have hyclV : y ∈ closure V := interior_subset (hsV hys)
      obtain ⟨z, ⟨hzO, hzU⟩, hzV⟩ :=
        (mem_closure_iff.mp hyclV) (O ∩ U) (hOo.inter hUo) ⟨hyO, hyU⟩
      exact ⟨z, hzO, hzU, hzV⟩
    exact interior_maximal hsub (hW.isOpen s)

private theorem treePiBasePhi_compl {X : Type} [TopologicalSpace X] {W : UTree → Set X}
    (hW : HasTreePiBase X W) {U : Set X} (hUo : IsOpen U) :
    treePiBasePhi hW (closure U)ᶜ = (treePiBasePhi hW U)ᶜ := by
  classical
  ext s
  constructor
  · intro hs t hst htU
    obtain ⟨x, hx⟩ := hW.nonempty t
    have hxcl : x ∈ closure (closure U)ᶜ := interior_subset (hs (hW.anti hst hx))
    have hxint : x ∈ interior (closure U) := htU hx
    obtain ⟨y, hyint, hyc⟩ := (mem_closure_iff.mp hxcl) (interior (closure U)) isOpen_interior hxint
    exact hyc (interior_subset hyint)
  · intro hs
    have hsub : W s ⊆ (closure U)ᶜ := by
      intro x hx hxcl
      obtain ⟨y, hys, hyU⟩ := (mem_closure_iff.mp hxcl) (W s) (hW.isOpen s) hx
      obtain ⟨t, ht⟩ := hW.piBase ((hW.isOpen s).inter hUo) ⟨y, hys, hyU⟩
      have hcomp : TreeLe s t ∨ TreeLe t s := by
        by_contra hnc; push Not at hnc
        obtain ⟨z, hz⟩ := hW.nonempty t
        exact Set.disjoint_left.mp (hW.disj hnc.1 hnc.2) (ht hz).1 hz
      let t' : UTree := if TreeLe s t then t else s
      have hst' : TreeLe s t' := by
        dsimp only [t']; split_ifs with h1
        · exact h1
        · exact treeLe_refl s
      have ht'U : W t' ⊆ U := by
        dsimp only [t']; split_ifs with h1
        · exact ht.trans inter_subset_right
        · exact (hW.anti (hcomp.resolve_left h1)).trans (ht.trans inter_subset_right)
      exact hs t' hst' (interior_maximal (ht'U.trans subset_closure) (hW.isOpen t'))
    exact interior_maximal (hsub.trans subset_closure) (hW.isOpen s)

private theorem treePiBasePhi_ne {X : Type} [TopologicalSpace X] {W : UTree → Set X}
    (hW : HasTreePiBase X W) {U : Set X} (hUo : IsOpen U) (hUne : U.Nonempty) :
    treePiBasePhi hW U ≠ ⊥ := by
  intro hbot
  obtain ⟨s, hs⟩ := hW.piBase hUo hUne
  have hsPhi : s ∈ (treePiBasePhi hW U).val :=
    interior_maximal (hs.trans subset_closure) (hW.isOpen s)
  rw [hbot] at hsPhi
  exact hsPhi

private theorem treePiBasePhi_empty {X : Type} [TopologicalSpace X] {W : UTree → Set X}
    (hW : HasTreePiBase X W) : treePiBasePhi hW ∅ = ⊥ := by
  ext s
  constructor
  · intro hs
    have hsub : W s ⊆ ∅ := by simpa only [subset_empty_iff, treePiBasePhi, isClosed_empty,
        IsClosed.closure_eq, interior_empty, mem_ofPred_eq] using hs
    exact ((hW.nonempty s).ne_empty (subset_empty_iff.mp hsub)).elim
  · intro hs; exact hs.elim

private theorem isAbsolute_of_hasTreePiBase {X : Type} [TopologicalSpace X]
    [CompactSpace X] [T2Space X] {W : UTree → Set X} (hW : HasTreePiBase X W) :
    IsAbsoluteOf TreeStoneSpace X := by
  classical
  have : CompactSpace TreeStoneSpace := treeStone_compact
  have : ExtremallyDisconnected TreeStoneSpace := treeStone_extremallyDisconnected
  let Phi : Set X → ROTree := treePiBasePhi hW
  have hPhi_inter : ∀ {U V : Set X}, IsOpen U → Phi (U ∩ V) = Phi U ⊓ Phi V :=
    fun hUo => treePiBasePhi_inter hW hUo
  have hPhi_compl : ∀ {U : Set X}, IsOpen U → Phi (closure U)ᶜ = (Phi U)ᶜ :=
    fun hUo => treePiBasePhi_compl hW hUo
  have hPhi_ne : ∀ {U : Set X}, IsOpen U → U.Nonempty → Phi U ≠ ⊥ :=
    fun hUo hUne => treePiBasePhi_ne hW hUo hUne
  have hPhi_empty : Phi ∅ = ⊥ := treePiBasePhi_empty hW
  have hex_pt : ∀ u : TreeStoneSpace,
      ∃ x : X, ∀ U : Set X, IsOpen U → u.val (Phi U) = true → x ∈ closure U := by
    intro u
    let Idx := {U : Set X // IsOpen U ∧ u.val (Phi U) = true}
    have hclosed : ∀ i : Idx, IsClosed (closure i.val) := fun _ => isClosed_closure
    have hfip : ∀ t : Finset Idx, (univ ∩ ⋂ i ∈ t, closure i.val).Nonempty := by
      intro t
      have hphi_true : u.val (Phi (⋂ i ∈ t, i.val)) = true := by
        induction t using Finset.cons_induction with
        | empty =>
          have htop : Phi (⋂ i ∈ (∅ : Finset Idx), i.val) = ⊤ := by
            ext s; simp only [Phi, treePiBasePhi, Finset.notMem_empty, iInter_of_empty,
              iInter_univ, closure_univ, interior_univ, mem_ofPred_eq]
            exact ⟨fun _ => mem_univ s, fun _ => subset_univ _⟩
          rw [htop]; exact u.property.2.1
        | cons a s has ih =>
          have heq : (⋂ i ∈ Finset.cons a s has, i.val) = a.val ∩ ⋂ i ∈ s, i.val := by
            ext x; simp only [Finset.cons_eq_insert, Finset.mem_insert, iInter_iInter_eq_or_left,
                mem_inter_iff, mem_iInter]
          rw [heq, hPhi_inter a.property.1, u.property.2.2.2, a.property.2, ih]; rfl
      have hne : (⋂ i ∈ t, i.val).Nonempty := by
        by_contra hempty
        rw [Set.not_nonempty_iff_eq_empty] at hempty
        rw [hempty, hPhi_empty, u.property.1] at hphi_true
        exact Bool.false_ne_true hphi_true
      obtain ⟨x, hx⟩ := hne
      exact ⟨x, mem_univ x, mem_iInter₂.mpr fun i hit => subset_closure (mem_iInter₂.mp hx i hit)⟩
    have hne : (univ ∩ ⋂ i : Idx, closure i.val).Nonempty := by
      by_contra hempty
      rw [Set.not_nonempty_iff_eq_empty] at hempty
      obtain ⟨t, ht⟩ := (isCompact_iff_finite_subfamily_closed.mp isCompact_univ)
        (fun i : Idx => closure i.val) hclosed (Set.disjoint_iff_inter_eq_empty.mpr hempty)
      exact (hfip t).ne_empty (Set.disjoint_iff_inter_eq_empty.mp ht)
    obtain ⟨x, _, hx⟩ := hne
    exact ⟨x, fun U hUo huU => (mem_iInter.mp hx) ⟨U, hUo, huU⟩⟩
  let f : TreeStoneSpace → X := fun u => Classical.choose (hex_pt u)
  have hf_cl : ∀ (u : TreeStoneSpace) {U : Set X}, IsOpen U → u.val (Phi U) = true →
      f u ∈ closure U := fun u {U} hUo huU => Classical.choose_spec (hex_pt u) U hUo huU
  have hf_open : ∀ (u : TreeStoneSpace) {U : Set X}, IsOpen U → f u ∈ U →
      u.val (Phi U) = true := by
    intro u U hUo hfuU
    by_contra hnot
    have hfalse : u.val (Phi U) = false := Bool.eq_false_iff.mpr hnot
    have hcompl : u.val (Phi (closure U)ᶜ) = true := by
      rw [hPhi_compl hUo, u.property.2.2.1, hfalse]; rfl
    have hmem : f u ∈ closure (closure U)ᶜ := hf_cl u isClosed_closure.isOpen_compl hcompl
    obtain ⟨y, hyU, hyc⟩ := (mem_closure_iff.mp hmem) U hUo hfuU
    exact hyc (subset_closure hyU)
  have hf_cont : Continuous f := by
    rw [continuous_iff_continuousAt]
    intro u
    rw [ContinuousAt, Filter.tendsto_def]
    intro V hV
    obtain ⟨W₀, hW₀nhds, hW₀V⟩ := (nhds_basis_opens (f u)).mem_iff.mp hV
    obtain ⟨U, ⟨hUnhds, hUcl⟩, hUW₀⟩ := (closed_nhds_basis (f u)).mem_iff.mp
      (hW₀nhds.2.mem_nhds hW₀nhds.1)
    let U₀ := interior U
    have hfuU₀ : f u ∈ U₀ := mem_interior_iff_mem_nhds.mpr hUnhds
    have hclU₀ : closure U₀ ⊆ V :=
      (hUcl.closure_subset_iff.mpr interior_subset).trans (hUW₀.trans hW₀V)
    refine Filter.mem_of_superset
      ((ultrafilter_isOpen_basic_aux (A := Phi U₀)).mem_nhds
        (hf_open u isOpen_interior hfuU₀))
      fun v hv => hclU₀ (hf_cl v isOpen_interior hv)
  have hf_surj : Surjective f := by
    intro x
    let ℱ : Set ROTree := {A | ∃ U : Set X, IsOpen U ∧ x ∈ U ∧ A = Phi U}
    have hfip : ∀ F : Finset ROTree, (↑F : Set ROTree) ⊆ ℱ → F.inf id ≠ ⊥ := by
      intro F hF
      have hch : ∀ A : F, ∃ U : Set X, IsOpen U ∧ x ∈ U ∧ A.val = Phi U := fun A => hF A.property
      choose g hg using hch
      let U : Set X := ⋂ A ∈ F.attach, g A
      have hUo : IsOpen U := isOpen_biInter_finset fun A _ => (hg A).1
      have hxU : x ∈ U := mem_iInter₂.mpr fun A _ => (hg A).2.1
      have hle : Phi U ≤ F.inf id := Finset.le_inf fun A hA => by
        dsimp only [id]
        have hAeq : A = Phi (g ⟨A, hA⟩) := (hg ⟨A, hA⟩).2.2
        rw [hAeq]
        exact fun s hs => hs.trans (interior_mono (closure_mono
          (biInter_subset_of_mem (Finset.mem_attach F ⟨A, hA⟩))))
      intro hbot
      exact hPhi_ne hUo ⟨x, hxU⟩ (le_bot_iff.mp (hle.trans hbot.le))
    obtain ⟨u, hu⟩ := exists_treeStone_of_fip hfip
    refine ⟨u, ?_⟩
    by_contra hne
    obtain ⟨U, V, hUo, hVo, hfxU, hxV, hdisj⟩ := t2_separation hne
    have hfxcl : f u ∈ closure V := hf_cl u hVo (hu (Phi V) ⟨V, hVo, hxV, rfl⟩)
    obtain ⟨y, hyU, hyV⟩ := (mem_closure_iff.mp hfxcl) U hUo hfxU
    exact Set.disjoint_left.mp hdisj hyU hyV
  have hf_perf : IsPerfectMap f :=
    ⟨hf_cont, hf_cont.isClosedMap, hf_surj, fun x =>
      (isClosed_singleton.preimage hf_cont).isCompact⟩
  have hf_irred : IsIrreducibleMap f := by
    refine ⟨hf_cont, hf_surj, fun F hFclosed hFsurj => ?_⟩
    by_contra hne
    have hFc_open : IsOpen Fᶜ := hFclosed.isOpen_compl
    have hFc_ne : Fᶜ.Nonempty := Set.nonempty_compl.mpr hne
    obtain ⟨u₀, hu₀⟩ := hFc_ne
    rw [isOpen_induced_iff] at hFc_open
    obtain ⟨G, hGo, hGpre⟩ := hFc_open
    have hu₀G : u₀.val ∈ G := by rw [← hGpre] at hu₀; exact hu₀
    rw [isOpen_pi_iff] at hGo
    obtain ⟨J, T, hT, hJT⟩ := hGo u₀.val hu₀G
    let A : ROTree := J.inf fun i => if u₀.val i then i else iᶜ
    have hu₀A : u₀.val A = true := by
      change u₀.val (J.inf fun i => if u₀.val i then i else iᶜ) = true
      clear hJT hT hGpre hu₀G
      induction J using Finset.cons_induction with
      | empty => exact u₀.property.2.1
      | cons i s his ih =>
        rw [Finset.inf_cons, u₀.property.2.2.2, ih, Bool.and_true]
        cases h : u₀.val i <;> simp [u₀.property.2.2.1, h]
    have hA_sub : {v : TreeStoneSpace | v.val A = true} ⊆ Fᶜ := fun v hv => by
      rw [← hGpre]; refine hJT fun i hi => ?_
      have hvi := treeStone_mono v (Finset.inf_le hi) hv
      have heq : v.val i = u₀.val i := by
        cases h : u₀.val i
        · simp only [h, Bool.false_eq_true, ↓reduceIte] at hvi
          rw [v.property.2.2.1, Bool.not_eq_true'] at hvi
          exact hvi
        · simpa only [h, ↓reduceIte] using hvi
      rw [heq]; exact (hT i hi).2
    have hA_ne : A ≠ ⊥ := fun hbot => by
      rw [hbot, u₀.property.1] at hu₀A; exact Bool.false_ne_true hu₀A
    have hA_nonempty : A.val.Nonempty := by
      by_contra hempty
      rw [Set.not_nonempty_iff_eq_empty] at hempty
      exact hA_ne (ROTree.ext hempty)
    obtain ⟨s, hsA⟩ := hA_nonempty
    obtain ⟨x, hxWs⟩ := hW.nonempty s
    have hximg : x ∈ f '' F := by rw [hFsurj]; exact mem_univ x
    obtain ⟨u, huF, hfu⟩ := hximg
    have huPhi : u.val (Phi (W s)) = true := hf_open u (hW.isOpen s) (hfu ▸ hxWs)
    have hPhi_le : Phi (W s) ≤ A := by
      intro t ht
      refine A.property.2 t fun r htr => ?_
      have hrsub : W r ⊆ closure (W s) := (hW.anti htr).trans (ht.trans interior_subset)
      have hcomp : TreeLe s r ∨ TreeLe r s := by
        by_contra hnc; push Not at hnc
        obtain ⟨y, hy⟩ := hW.nonempty r
        obtain ⟨z, hz1, hz2⟩ := (mem_closure_iff.mp (hrsub hy)) (W r) (hW.isOpen r) hy
        exact Set.disjoint_left.mp (hW.disj hnc.1 hnc.2) hz2 hz1
      rcases hcomp with hsr | hrs
      · exact ⟨r, treeLe_refl r, A.property.1 s hsA r hsr⟩
      · exact ⟨s, hrs, hsA⟩
    exact hA_sub (treeStone_mono u hPhi_le huPhi) huF
  exact ⟨inferInstance, inferInstance, inferInstance, f, hf_perf, hf_irred⟩
where
  ultrafilter_isOpen_basic_aux {A : ROTree} :
      IsOpen {v : TreeStoneSpace | v.val A = true} := by
    have h : {v : TreeStoneSpace | v.val A = true} =
        ((fun p : ROTree → Bool => p A) ∘ Subtype.val) ⁻¹' {true} := rfl
    rw [h]
    exact (isOpen_discrete {true}).preimage ((continuous_apply A).comp continuous_subtypeVal)

/-! ### Section 3: Constructing a `UTree` `π`-base under CH from a good `π`-base -/

private structure HasGoodPiBase (X : Type) [TopologicalSpace X] : Prop where
  exists_piBase : ∃ PB : Set (Set X), #PB ≤ (𝔠 : Cardinal.{0}) ∧
    (∀ U ∈ PB, IsOpen U ∧ U.Nonempty) ∧
    (∀ V : Set X, IsOpen V → V.Nonempty → ∃ U ∈ PB, U ⊆ V)
  no_isolated : ∀ U : Set X, IsOpen U → U.Nonempty →
    ∃ V₁ V₂ : Set X, IsOpen V₁ ∧ IsOpen V₂ ∧ V₁.Nonempty ∧ V₂.Nonempty ∧
      Disjoint V₁ V₂ ∧ closure V₁ ⊆ U ∧ closure V₂ ⊆ U
  omega_closed : ∀ U : ℕ → Set X, (∀ n, IsOpen (U n) ∧ (U n).Nonempty) →
    (∀ n, closure (U (n + 1)) ⊆ U n) →
    ∃ V : Set X, IsOpen V ∧ V.Nonempty ∧ ∀ n, V ⊆ U n

/-- Every nonempty open set in a space with a good `π`-base contains `𝔠` pairwise disjoint
nonempty open subsets. -/
private theorem exists_continuum_disjoint_open {X : Type} [TopologicalSpace X]
    (hg : HasGoodPiBase X) {U : Set X} (hUo : IsOpen U) (hUne : U.Nonempty) :
    ∃ F : (ℕ → Bool) → Set X,
      (∀ b, IsOpen (F b) ∧ (F b).Nonempty ∧ F b ⊆ U) ∧
      Pairwise (fun b₁ b₂ => Disjoint (F b₁) (F b₂)) := by
  classical
  let Step : Set X → Set X × Set X := fun V =>
    if h : IsOpen V ∧ V.Nonempty then
      let V₁ := Classical.choose (hg.no_isolated V h.1 h.2)
      let V₂ := Classical.choose (Classical.choose_spec (hg.no_isolated V h.1 h.2))
      (V₁, V₂)
    else (∅, ∅)
  have hStep : ∀ {V : Set X}, IsOpen V → V.Nonempty →
      IsOpen (Step V).1 ∧ IsOpen (Step V).2 ∧ (Step V).1.Nonempty ∧ (Step V).2.Nonempty ∧
      Disjoint (Step V).1 (Step V).2 ∧ closure (Step V).1 ⊆ V ∧ closure (Step V).2 ⊆ V := by
    intro V hVo hVne
    dsimp only [Step]
    have h : IsOpen V ∧ V.Nonempty := ⟨hVo, hVne⟩
    simp only [h]
    exact Classical.choose_spec (Classical.choose_spec (hg.no_isolated V hVo hVne))
  let T : List Bool → Set X := fun l =>
    List.rec U (fun b _ prev => if b then (Step prev).1 else (Step prev).2) l
  have hT_ok : ∀ l : List Bool, IsOpen (T l) ∧ (T l).Nonempty ∧ T l ⊆ U := by
    intro l
    induction l with
    | nil => exact ⟨hUo, hUne, Subset.rfl⟩
    | cons b l ih =>
      have hs := hStep ih.1 ih.2.1
      dsimp only [T]
      split_ifs
      · exact ⟨hs.1, hs.2.2.1, (subset_closure.trans hs.2.2.2.2.2.1).trans ih.2.2⟩
      · exact ⟨hs.2.1, hs.2.2.2.1, (subset_closure.trans hs.2.2.2.2.2.2).trans ih.2.2⟩
  have hT_cl : ∀ (b : Bool) (l : List Bool), closure (T (b :: l)) ⊆ T l := fun b l => by
    have hs := hStep (hT_ok l).1 (hT_ok l).2.1
    dsimp only [T]; split_ifs
    · exact hs.2.2.2.2.2.1
    · exact hs.2.2.2.2.2.2
  have hT_disj : ∀ (l : List Bool), Disjoint (T (true :: l)) (T (false :: l)) := fun l => by
    have hs := hStep (hT_ok l).1 (hT_ok l).2.1
    dsimp only [T]; simpa only [↓reduceIte, Bool.false_eq_true] using hs.2.2.2.2.1
  let pref : (ℕ → Bool) → ℕ → List Bool := fun b n =>
    Nat.rec [] (fun k acc => b k :: acc) n
  have hex : ∀ b : ℕ → Bool, ∃ V : Set X, IsOpen V ∧ V.Nonempty ∧ ∀ n, V ⊆ T (pref b n) := fun b =>
    hg.omega_closed (fun n => T (pref b n))
      (fun n => ⟨(hT_ok _).1, (hT_ok _).2.1⟩) (fun n => hT_cl (b n) (pref b n))
  choose F hF using hex
  refine ⟨F, fun b => ⟨(hF b).1, (hF b).2.1, (hF b).2.2 0⟩, fun b₁ b₂ hne => ?_⟩
  have hex_diff : ∃ n : ℕ, b₁ n ≠ b₂ n := by
    by_contra hall; push Not at hall; exact hne (funext hall)
  let n := Nat.find hex_diff
  have hn : b₁ n ≠ b₂ n := Nat.find_spec hex_diff
  have hpref_eq : pref b₁ n = pref b₂ n := by
    have hlt : ∀ k < n, b₁ k = b₂ k := fun k hk => by
      by_contra hne'; exact Nat.find_min hex_diff hk hne'
    have hgen : ∀ m, (∀ k < m, b₁ k = b₂ k) → pref b₁ m = pref b₂ m := fun m => by
      induction m with
      | zero => intro _; rfl
      | succ k ih =>
        intro hk
        change b₁ k :: pref b₁ k = b₂ k :: pref b₂ k
        rw [hk k (Nat.lt_succ_self k), ih fun j hj => hk j (hj.trans (Nat.lt_succ_self k))]
    exact hgen n hlt
  have hsub1 : F b₁ ⊆ T (b₁ n :: pref b₁ n) := (hF b₁).2.2 (n + 1)
  have hsub2 : F b₂ ⊆ T (b₂ n :: pref b₁ n) := by rw [hpref_eq]; exact (hF b₂).2.2 (n + 1)
  cases hb1 : b₁ n <;> cases hb2 : b₂ n
  · exact (hn (hb1.trans hb2.symm)).elim
  · rw [hb1] at hsub1; rw [hb2] at hsub2
    exact (hT_disj (pref b₁ n)).symm.mono hsub1 hsub2
  · rw [hb1] at hsub1; rw [hb2] at hsub2
    exact (hT_disj (pref b₁ n)).mono hsub1 hsub2
  · exact (hn (hb1.trans hb2.symm)).elim

/-- Partition any nonempty open set `U` into an `Ω₁`-indexed pairwise disjoint family of nonempty
open subsets with closures inside `U`, whose union is dense in `U` and each deciding `P`. -/
private theorem exists_omegaOne_partition_deciding (hch : (𝔠 : Cardinal.{0}) = ℵ₁)
    {X : Type} [TopologicalSpace X] [RegularSpace X] (hg : HasGoodPiBase X)
    {PB : Set (Set X)} (hPBcard : #PB ≤ (𝔠 : Cardinal.{0}))
    (hPBopen : ∀ V ∈ PB, IsOpen V ∧ V.Nonempty)
    (hPBbase : ∀ V : Set X, IsOpen V → V.Nonempty → ∃ W ∈ PB, W ⊆ V)
    {U P : Set X} (hUo : IsOpen U) (hUne : U.Nonempty) (hPo : IsOpen P) :
    ∃ ch : Ω₁ → Set X,
      (∀ γ, IsOpen (ch γ) ∧ (ch γ).Nonempty ∧ closure (ch γ) ⊆ U) ∧
      (∀ γ, ch γ ⊆ P ∨ Disjoint (ch γ) P) ∧
      Pairwise (fun γ₁ γ₂ => Disjoint (ch γ₁) (ch γ₂)) ∧
      (∀ V : Set X, IsOpen V → V.Nonempty → V ⊆ U → ∃ γ, (V ∩ ch γ).Nonempty) := by
  classical
  have hex_seed : ∃ W₀ : Set X, IsOpen W₀ ∧ W₀.Nonempty ∧ closure W₀ ⊆ U ∧
      (W₀ ⊆ P ∨ Disjoint W₀ P) := by
    by_cases hmeet : (U ∩ P).Nonempty
    · obtain ⟨x, hxU, hxP⟩ := hmeet
      obtain ⟨C, ⟨hCnhds, hCcl⟩, hCU⟩ := (closed_nhds_basis x).mem_iff.mp
        ((hUo.inter hPo).mem_nhds ⟨hxU, hxP⟩)
      exact ⟨interior C, isOpen_interior, ⟨x, mem_interior_iff_mem_nhds.mpr hCnhds⟩,
        (hCcl.closure_subset_iff.mpr interior_subset).trans (hCU.trans inter_subset_left),
        Or.inl (interior_subset.trans (hCU.trans inter_subset_right))⟩
    · obtain ⟨x, hxU⟩ := hUne
      obtain ⟨C, ⟨hCnhds, hCcl⟩, hCU⟩ := (closed_nhds_basis x).mem_iff.mp (hUo.mem_nhds hxU)
      exact ⟨interior C, isOpen_interior, ⟨x, mem_interior_iff_mem_nhds.mpr hCnhds⟩,
        (hCcl.closure_subset_iff.mpr interior_subset).trans hCU,
        Or.inr ((Set.disjoint_iff_inter_eq_empty.mpr
          (Set.not_nonempty_iff_eq_empty.mp hmeet)).mono_left (interior_subset.trans hCU))⟩
  obtain ⟨W₀, hW₀o, hW₀ne, hW₀U, hW₀P⟩ := hex_seed
  obtain ⟨F, hFok, hFdisj⟩ := exists_continuum_disjoint_open hg hW₀o hW₀ne
  have hFshrink : ∀ b : ℕ → Bool, ∃ V ∈ PB, V ⊆ F b := fun b =>
    hPBbase (F b) (hFok b).1 (hFok b).2.1
  choose G hGPB hGF using hFshrink
  have hGinj : Injective G := fun b₁ b₂ heq => by
    by_contra hne
    obtain ⟨x, hx⟩ := (hPBopen (G b₁) (hGPB b₁)).2
    exact Set.disjoint_left.mp (hFdisj hne) (hGF b₁ hx) (hGF b₂ (heq ▸ hx))
  let 𝒢₀ : Set (Set X) := Set.range G
  let 𝒜_ok : Set (Set X) := {V ∈ PB | closure V ⊆ U ∧ (V ⊆ P ∨ Disjoint V P)}
  have h𝒢₀_sub : 𝒢₀ ⊆ 𝒜_ok := by
    rintro _ ⟨b, rfl⟩
    refine ⟨hGPB b, (closure_mono ((hGF b).trans (hFok b).2.2)).trans hW₀U, ?_⟩
    rcases hW₀P with h1 | h2
    · exact Or.inl ((hGF b).trans ((hFok b).2.2.trans h1))
    · exact Or.inr (h2.mono_left ((hGF b).trans (hFok b).2.2))
  have h𝒢₀_disj : 𝒢₀.PairwiseDisjoint id := by
    rintro _ ⟨b₁, rfl⟩ _ ⟨b₂, rfl⟩ hne
    exact (hFdisj fun h => hne (congrArg G h)).mono (hGF b₁) (hGF b₂)
  let 𝒞 : Set (Set (Set X)) := {ℳ | 𝒢₀ ⊆ ℳ ∧ ℳ ⊆ 𝒜_ok ∧ ℳ.PairwiseDisjoint id}
  obtain ⟨ℳ, hℳmax⟩ := zorn_subset 𝒞 fun c hc hchain => by
    by_cases hce : c.Nonempty
    · refine ⟨⋃₀ c, ⟨?_, ?_, ?_⟩, fun s hs => subset_sUnion_of_mem hs⟩
      · obtain ⟨s, hs⟩ := hce; exact (hc hs).1.trans (subset_sUnion_of_mem hs)
      · rintro V ⟨s, hs, hVs⟩; exact (hc hs).2.1 hVs
      · rintro V₁ ⟨s₁, hs₁, h1⟩ V₂ ⟨s₂, hs₂, h2⟩ hne
        rcases hchain.total hs₁ hs₂ with h12 | h21
        · exact (hc hs₂).2.2 (h12 h1) h2 hne
        · exact (hc hs₁).2.2 h1 (h21 h2) hne
    · refine ⟨𝒢₀, ⟨Subset.rfl, h𝒢₀_sub, h𝒢₀_disj⟩, fun s hs => (hce ⟨s, hs⟩).elim⟩
  have hℳ := hℳmax.prop
  have hℳcard : #ℳ = #Ω₁ := by
    rw [mk_omegaOne, ← hch]
    refine le_antisymm
      ((Cardinal.mk_le_mk_of_subset (hℳ.2.1.trans fun _ h => h.1)).trans hPBcard) ?_
    calc (𝔠 : Cardinal.{0}) = #(ℕ → Bool) := by
          simp only [Cardinal.mk_pi, Cardinal.mk_fintype, Fintype.card_bool, Nat.cast_ofNat,
              Cardinal.prod_const, Cardinal.lift_eq_id, id_eq, Cardinal.mk_eq_aleph0,
              Cardinal.two_power_aleph0]
      _ = #𝒢₀ := Cardinal.eq.mpr ⟨Equiv.ofInjective G hGinj⟩
      _ ≤ #ℳ := Cardinal.mk_le_mk_of_subset hℳ.1
  obtain ⟨eqM⟩ := Cardinal.eq.mp hℳcard.symm
  refine ⟨fun γ => (eqM γ).val, ?_, ?_, ?_, ?_⟩
  · intro γ
    have hmem := hℳ.2.1 (eqM γ).property
    exact ⟨(hPBopen _ hmem.1).1, (hPBopen _ hmem.1).2, hmem.2.1⟩
  · intro γ; exact (hℳ.2.1 (eqM γ).property).2.2
  · intro γ₁ γ₂ hne
    exact hℳ.2.2 (eqM γ₁).property (eqM γ₂).property fun h => hne (eqM.injective (Subtype.ext h))
  · intro V hVo hVne hVU
    by_contra hall; push Not at hall
    have hdisj_all : ∀ W ∈ ℳ, Disjoint V W := fun W hW => by
      rw [Set.disjoint_iff_inter_eq_empty]
      obtain ⟨γ, hγ⟩ := eqM.surjective ⟨W, hW⟩
      have hWeq : W = (eqM γ).val := (congrArg Subtype.val hγ).symm
      rw [hWeq]
      exact hall γ
    have hex_V' : ∃ V' ∈ 𝒜_ok, V' ⊆ V := by
      by_cases hVP : (V ∩ P).Nonempty
      · obtain ⟨x, hxV, hxP⟩ := hVP
        obtain ⟨C, ⟨hCnhds, hCcl⟩, hCVP⟩ := (closed_nhds_basis x).mem_iff.mp
          ((hVo.inter hPo).mem_nhds ⟨hxV, hxP⟩)
        obtain ⟨W, hWPB, hWsub⟩ := hPBbase (interior C) isOpen_interior
          ⟨x, mem_interior_iff_mem_nhds.mpr hCnhds⟩
        have hWcl : closure W ⊆ V ∩ P :=
          (hCcl.closure_subset_iff.mpr (hWsub.trans interior_subset)).trans hCVP
        exact ⟨W, ⟨hWPB, hWcl.trans (inter_subset_left.trans hVU),
          Or.inl ((subset_closure.trans hWcl).trans inter_subset_right)⟩,
          (subset_closure.trans hWcl).trans inter_subset_left⟩
      · obtain ⟨x, hxV⟩ := hVne
        obtain ⟨C, ⟨hCnhds, hCcl⟩, hCV⟩ := (closed_nhds_basis x).mem_iff.mp (hVo.mem_nhds hxV)
        obtain ⟨W, hWPB, hWsub⟩ := hPBbase (interior C) isOpen_interior
          ⟨x, mem_interior_iff_mem_nhds.mpr hCnhds⟩
        have hWcl : closure W ⊆ V :=
          (hCcl.closure_subset_iff.mpr (hWsub.trans interior_subset)).trans hCV
        exact ⟨W, ⟨hWPB, hWcl.trans hVU, Or.inr ((Set.disjoint_iff_inter_eq_empty.mpr
          (Set.not_nonempty_iff_eq_empty.mp hVP)).mono_left (subset_closure.trans hWcl))⟩,
          subset_closure.trans hWcl⟩
    obtain ⟨V', hV'ok, hV'V⟩ := hex_V'
    have hV'not : V' ∉ ℳ := fun hmem => by
      obtain ⟨x, hx⟩ := (hPBopen V' hV'ok.1).2
      exact Set.disjoint_left.mp (hdisj_all V' hmem) (hV'V hx) hx
    have hins : insert V' ℳ ∈ 𝒞 := by
      refine ⟨hℳ.1.trans (subset_insert _ _), Set.insert_subset hV'ok hℳ.2.1, ?_⟩
      rintro A hA B hB hne
      rcases hA with rfl | hA <;> rcases hB with rfl | hB
      · exact (hne rfl).elim
      · exact (hdisj_all B hB).mono_left hV'V
      · exact (hdisj_all A hA).symm.mono_right hV'V
      · exact hℳ.2.2 hA hB hne
    have heq := hℳmax.eq_of_subset hins (subset_insert _ _)
    exact hV'not (heq ▸ Set.mem_insert V' ℳ)

private theorem exists_cofinal_nat_of_isLimit (α : Ω₁) (h0 : α ≠ ⊥)
    (hlim : ∀ β < α, Order.succ β < α) :
    ∃ seq : ℕ → Ω₁, StrictMono seq ∧ (∀ n, seq n < α) ∧ (∀ β < α, ∃ n, β ≤ seq n) := by
  classical
  have : Countable (Set.Iio α) := (TopologyByExample.OmegaOne.countable_Iio α).to_subtype
  have hne : (Set.Iio α).Nonempty := ⟨⊥, lt_of_le_of_ne bot_le h0.symm⟩
  have : Nonempty (Set.Iio α) := hne.to_subtype
  obtain ⟨e, he⟩ := exists_surjective_nat (Set.Iio α)
  let seq : ℕ → Ω₁ := Nat.rec (e 0).val fun k prev => Order.succ (max prev (e (k + 1)).val)
  have hlt : ∀ n : ℕ, seq n < α := by
    intro n
    induction n with
    | zero => exact (e 0).property
    | succ k ih => exact hlim _ (max_lt ih (e (k + 1)).property)
  have hmono : StrictMono seq := strictMono_nat_of_lt_succ fun k =>
    (le_max_left _ _).trans_lt (Order.lt_succ _)
  have hcof : ∀ β < α, ∃ n, β ≤ seq n := fun β hβ => by
    obtain ⟨n, hn⟩ := he ⟨β, hβ⟩
    cases n with
    | zero =>
      refine ⟨0, ?_⟩
      change β ≤ (e 0).val
      rw [hn]
    | succ k =>
      refine ⟨k + 1, ?_⟩
      have h1 : β = (e (k + 1)).val := (congrArg Subtype.val hn).symm
      rw [h1]
      exact (le_max_right _ _).trans (Order.le_succ _)
  exact ⟨seq, hmono, hlt, hcof⟩

private abbrev LevelData (X : Type) (α : Ω₁) : Type := (Set.Iio α → Ω₁) → Set X

private structure LevelOk {X : Type} [TopologicalSpace X] (α : Ω₁)
    (L : LevelData X α) : Prop where
  isOpen : ∀ s, IsOpen (L s)
  nonempty : ∀ s, (L s).Nonempty
  disj : Pairwise fun s₁ s₂ => Disjoint (L s₁) (L s₂)
  dense : ∀ V : Set X, IsOpen V → V.Nonempty → ∃ s, (V ∩ L s).Nonempty

private def restrictBranch {β α : Ω₁} (h : β ≤ α) (s : Set.Iio α → Ω₁) : Set.Iio β → Ω₁ :=
  fun γ => s ⟨γ.val, lt_of_lt_of_le γ.property h⟩

private theorem build_tree_level_limit
    {X : Type} [TopologicalSpace X] [RegularSpace X] (hg : HasGoodPiBase X)
    (α : Ω₁) (h0 : α ≠ ⊥) (hlim : ∀ β < α, Order.succ β < α)
    (prev : ∀ β < α, {L : LevelData X β // LevelOk β L})
    (hanti : ∀ β₁ (h₁ : β₁ < α) β₂ (h₂ : β₂ < α) (hlt : β₁ < β₂) (s : Set.Iio β₂ → Ω₁),
      closure ((prev β₂ h₂).val s) ⊆ (prev β₁ h₁).val (restrictBranch hlt.le s)) :
    ∃ L : {L : LevelData X α // LevelOk α L},
      ∀ β (hβ : β < α) (s : Set.Iio α → Ω₁),
        closure (L.val s) ⊆ (prev β hβ).val (restrictBranch hβ.le s) := by
  classical
  have hanti_le : ∀ β₁ (h₁ : β₁ < α) β₂ (h₂ : β₂ < α) (hle : β₁ ≤ β₂) (s : Set.Iio β₂ → Ω₁),
      (prev β₂ h₂).val s ⊆ (prev β₁ h₁).val (restrictBranch hle s) := by
    intro β₁ h₁ β₂ h₂ hle s
    rcases eq_or_lt_of_le hle with rfl | hlt
    · exact Subset.rfl
    · exact subset_closure.trans (hanti β₁ h₁ β₂ h₂ hlt s)
  obtain ⟨seq, hseq_mono, hseq_lt, hseq_cof⟩ := exists_cofinal_nat_of_isLimit α h0 hlim
  let L : LevelData X α := fun s =>
    interior (⋂ β : Set.Iio α, (prev β.val β.property).val (restrictBranch β.property.le s))
  have hinter_eq : ∀ s : Set.Iio α → Ω₁,
      (⋂ β : Set.Iio α, (prev β.val β.property).val (restrictBranch β.property.le s)) =
      ⋂ n : ℕ, (prev (seq n) (hseq_lt n)).val (restrictBranch (hseq_lt n).le s) := fun s => by
    refine Subset.antisymm (subset_iInter fun n =>
      iInter_subset (fun β : Set.Iio α =>
        (prev β.val β.property).val (restrictBranch β.property.le s)) ⟨seq n, hseq_lt n⟩)
      (subset_iInter fun ⟨β, hβ⟩ => ?_)
    obtain ⟨n, hn⟩ := hseq_cof β hβ
    exact (iInter_subset _ n).trans (hanti_le β hβ (seq n) (hseq_lt n) hn _)
  have hok : LevelOk α L :=
    { isOpen := fun _ => isOpen_interior
      nonempty := fun s => by
        let Fseq : ℕ → Set X := fun n =>
          (prev (seq n) (hseq_lt n)).val (restrictBranch (hseq_lt n).le s)
        have hcl : ∀ n : ℕ, closure (Fseq (n + 1)) ⊆ Fseq n := fun n =>
          hanti (seq n) (hseq_lt n) (seq (n + 1)) (hseq_lt (n + 1))
            (hseq_mono (Nat.lt_succ_self n)) _
        obtain ⟨V, hVo, hVne, hVsub⟩ := hg.omega_closed Fseq
          (fun n => ⟨(prev _ _).property.isOpen _, (prev _ _).property.nonempty _⟩) hcl
        refine hVne.mono (interior_maximal ?_ hVo)
        rw [hinter_eq s]; exact subset_iInter hVsub
      disj := fun s₁ s₂ hne => by
        have hex : ∃ β : Set.Iio α, s₁ β ≠ s₂ β := by
          by_contra hall; push Not at hall; exact hne (funext hall)
        obtain ⟨⟨β, hβ⟩, hβne⟩ := hex
        have hβs : Order.succ β < α := hlim β hβ
        have hres_ne : restrictBranch hβs.le s₁ ≠ restrictBranch hβs.le s₂ := fun h =>
          hβne (congrFun h ⟨β, Order.lt_succ β⟩)
        exact ((prev (Order.succ β) hβs).property.disj hres_ne).mono
          (interior_subset.trans (iInter_subset _ ⟨Order.succ β, hβs⟩))
          (interior_subset.trans (iInter_subset _ ⟨Order.succ β, hβs⟩))
      dense := fun V hVo hVne => by
        have hshrink : ∀ (W : Set X), IsOpen W → W.Nonempty →
            ∃ W' : Set X, IsOpen W' ∧ W'.Nonempty ∧ closure W' ⊆ W := by
          intro W hWo ⟨x, hx⟩
          obtain ⟨C, ⟨hCnhds, hCcl⟩, hCW⟩ := (closed_nhds_basis x).mem_iff.mp (hWo.mem_nhds hx)
          exact ⟨interior C, isOpen_interior, ⟨x, mem_interior_iff_mem_nhds.mpr hCnhds⟩,
            (hCcl.closure_subset_iff.mpr interior_subset).trans hCW⟩
        let step (n : ℕ) (Ucur : Set X) : Set X × (Set.Iio (seq n) → Ω₁) :=
          if h : IsOpen Ucur ∧ Ucur.Nonempty then
            let s := Classical.choose ((prev (seq n) (hseq_lt n)).property.dense Ucur h.1 h.2)
            let hmeet :=
              Classical.choose_spec ((prev (seq n) (hseq_lt n)).property.dense Ucur h.1 h.2)
            let W' := Classical.choose (hshrink (Ucur ∩ (prev (seq n) (hseq_lt n)).val s)
              (h.1.inter ((prev _ _).property.isOpen s)) hmeet)
            (W', s)
          else (∅, fun _ => ⊥)
        let recS : ℕ → Σ n : ℕ, Set X × (Set.Iio (seq n) → Ω₁) :=
          Nat.rec ⟨0, step 0 V⟩ fun k acc => ⟨k + 1, step (k + 1) acc.2.1⟩
        have hrec_fst : ∀ n : ℕ, (recS n).1 = n := by
          intro n; induction n with | zero => rfl | succ k _ => rfl
        let Un : ℕ → Set X := fun n => (recS n).2.1
        let sn : ∀ n : ℕ, Set.Iio (seq n) → Ω₁ := fun n => (hrec_fst n) ▸ (recS n).2.2
        have hUn_ok : ∀ n : ℕ, IsOpen (Un n) ∧ (Un n).Nonempty ∧ Un n ⊆ V ∧
            Un n ⊆ (prev (seq n) (hseq_lt n)).val (sn n) := by
          intro n
          induction n with
          | zero =>
            have h : IsOpen V ∧ V.Nonempty := ⟨hVo, hVne⟩
            have hstep0 : step 0 V =
                (Classical.choose (hshrink _
                  (hVo.inter ((prev (seq 0) (hseq_lt 0)).property.isOpen _))
                  (Classical.choose_spec ((prev (seq 0) (hseq_lt 0)).property.dense V hVo hVne))),
                 Classical.choose ((prev (seq 0) (hseq_lt 0)).property.dense V hVo hVne)) :=
              dite_eq_left h
            have hsp := Classical.choose_spec (hshrink _
              (hVo.inter ((prev (seq 0) (hseq_lt 0)).property.isOpen _))
              (Classical.choose_spec ((prev (seq 0) (hseq_lt 0)).property.dense V hVo hVne)))
            change IsOpen (step 0 V).1 ∧ (step 0 V).1.Nonempty ∧ (step 0 V).1 ⊆ V ∧
              (step 0 V).1 ⊆ (prev (seq 0) (hseq_lt 0)).val (step 0 V).2
            rw [hstep0]
            exact ⟨hsp.1, hsp.2.1, (subset_closure.trans hsp.2.2).trans inter_subset_left,
              (subset_closure.trans hsp.2.2).trans inter_subset_right⟩
          | succ k ih =>
            have h : IsOpen (Un k) ∧ (Un k).Nonempty := ⟨ih.1, ih.2.1⟩
            have hstepk : step (k + 1) (Un k) =
                (Classical.choose (hshrink _
                  (ih.1.inter ((prev (seq (k + 1)) (hseq_lt (k + 1))).property.isOpen _))
                  (Classical.choose_spec
                    ((prev (seq (k + 1)) (hseq_lt (k + 1))).property.dense (Un k) ih.1 ih.2.1))),
                 Classical.choose
                   ((prev (seq (k + 1)) (hseq_lt (k + 1))).property.dense (Un k) ih.1 ih.2.1)) :=
              dite_eq_left h
            have hsp := Classical.choose_spec (hshrink _
              (ih.1.inter ((prev (seq (k + 1)) (hseq_lt (k + 1))).property.isOpen _))
              (Classical.choose_spec
                ((prev (seq (k + 1)) (hseq_lt (k + 1))).property.dense (Un k) ih.1 ih.2.1)))
            change IsOpen (step (k + 1) (Un k)).1 ∧ (step (k + 1) (Un k)).1.Nonempty ∧
              (step (k + 1) (Un k)).1 ⊆ V ∧
              (step (k + 1) (Un k)).1 ⊆
                (prev (seq (k + 1)) (hseq_lt (k + 1))).val (step (k + 1) (Un k)).2
            rw [hstepk]
            exact ⟨hsp.1, hsp.2.1,
              ((subset_closure.trans hsp.2.2).trans inter_subset_left).trans ih.2.2.1,
              (subset_closure.trans hsp.2.2).trans inter_subset_right⟩
        have hUn_cl : ∀ k : ℕ, closure (Un (k + 1)) ⊆ Un k := fun k => by
          have h : IsOpen (Un k) ∧ (Un k).Nonempty := ⟨(hUn_ok k).1, (hUn_ok k).2.1⟩
          have hstepk : (step (k + 1) (Un k)).1 =
              Classical.choose (hshrink _
                (h.1.inter ((prev (seq (k + 1)) (hseq_lt (k + 1))).property.isOpen _))
                (Classical.choose_spec
                  ((prev (seq (k + 1)) (hseq_lt (k + 1))).property.dense (Un k) h.1 h.2))) := by
            dsimp only [step]; rw [dite_eq_left h]
          have hsp := Classical.choose_spec (hshrink _
            (h.1.inter ((prev (seq (k + 1)) (hseq_lt (k + 1))).property.isOpen _))
            (Classical.choose_spec
              ((prev (seq (k + 1)) (hseq_lt (k + 1))).property.dense (Un k) h.1 h.2)))
          change closure (step (k + 1) (Un k)).1 ⊆ Un k
          rw [hstepk]
          exact hsp.2.2.trans inter_subset_left
        have hUn_anti : Antitone Un := antitone_nat_of_succ_le fun k =>
          subset_closure.trans (hUn_cl k)
        have hsn_coh : ∀ m n : ℕ, (hmn : m ≤ n) →
            restrictBranch (hseq_mono.monotone hmn) (sn n) = sn m := by
          intro m n hmn
          by_contra hne
          have hdisj := (prev (seq m) (hseq_lt m)).property.disj hne
          obtain ⟨x, hx⟩ := (hUn_ok n).2.1
          have hx1 : x ∈ (prev (seq m) (hseq_lt m)).val
              (restrictBranch (hseq_mono.monotone hmn) (sn n)) :=
            hanti_le (seq m) (hseq_lt m) (seq n) (hseq_lt n) (hseq_mono.monotone hmn) (sn n)
              ((hUn_ok n).2.2.2 hx)
          have hx2 : x ∈ (prev (seq m) (hseq_lt m)).val (sn m) :=
            (hUn_ok m).2.2.2 (hUn_anti hmn hx)
          exact Set.disjoint_left.mp hdisj hx1 hx2
        let s : Set.Iio α → Ω₁ := fun β =>
          let n := Classical.choose (hseq_cof β.val β.property)
          let hβn := Classical.choose_spec (hseq_cof β.val β.property)
          sn (n + 1) ⟨β.val, hβn.trans_lt (hseq_mono (Nat.lt_succ_self n))⟩
        have hs_res : ∀ n : ℕ, restrictBranch (hseq_lt n).le s = sn n := fun n => by
          funext ⟨β, hβ⟩
          dsimp only [restrictBranch, s]
          set m := Classical.choose (hseq_cof β (lt_trans hβ (hseq_lt n)))
          have hβm := Classical.choose_spec (hseq_cof β (lt_trans hβ (hseq_lt n)))
          rcases le_total (m + 1) n with hle | hle
          · exact (congrFun (hsn_coh (m + 1) n hle)
              ⟨β, hβm.trans_lt (hseq_mono (Nat.lt_succ_self m))⟩).symm
          · exact congrFun (hsn_coh n (m + 1) hle) ⟨β, hβ⟩
        obtain ⟨W, hWo, hWne, hWsub⟩ := hg.omega_closed Un
          (fun n => ⟨(hUn_ok n).1, (hUn_ok n).2.1⟩) hUn_cl
        refine ⟨s, hWne.mono fun x hx => ⟨(hUn_ok 0).2.2.1 (hWsub 0 hx), ?_⟩⟩
        refine interior_maximal ?_ hWo hx
        rw [hinter_eq s]
        refine subset_iInter fun n => (hWsub n).trans ?_
        rw [hs_res n]; exact (hUn_ok n).2.2.2 }
  refine ⟨⟨L, hok⟩, fun β hβ s => ?_⟩
  have hβs : Order.succ β < α := hlim β hβ
  have hsub : L s ⊆ (prev (Order.succ β) hβs).val (restrictBranch hβs.le s) :=
    interior_subset.trans (iInter_subset (fun γ : Set.Iio α =>
      (prev γ.val γ.property).val (restrictBranch γ.property.le s)) ⟨Order.succ β, hβs⟩)
  exact (closure_mono hsub).trans (hanti β hβ (Order.succ β) hβs (Order.lt_succ β) _)

private theorem build_tree_level_step (hch : (𝔠 : Cardinal.{0}) = ℵ₁)
    {X : Type} [TopologicalSpace X] [RegularSpace X] (hg : HasGoodPiBase X)
    {PB : Set (Set X)} (hPBcard : #PB ≤ (𝔠 : Cardinal.{0}))
    (hPBopen : ∀ V ∈ PB, IsOpen V ∧ V.Nonempty)
    (hPBbase : ∀ V : Set X, IsOpen V → V.Nonempty → ∃ W ∈ PB, W ⊆ V)
    (ePB : Ω₁ → PB) (α : Ω₁)
    (prev : ∀ β < α, {L : LevelData X β // LevelOk β L})
    (hanti : ∀ β₁ (h₁ : β₁ < α) β₂ (h₂ : β₂ < α) (hlt : β₁ < β₂) (s : Set.Iio β₂ → Ω₁),
      closure ((prev β₂ h₂).val s) ⊆ (prev β₁ h₁).val (restrictBranch hlt.le s)) :
    ∃ L : {L : LevelData X α // LevelOk α L},
      (∀ β (hβ : β < α) (s : Set.Iio α → Ω₁),
        closure (L.val s) ⊆ (prev β hβ).val (restrictBranch hβ.le s)) ∧
      (∀ β, α = Order.succ β → ∀ (s : Set.Iio α → Ω₁),
        L.val s ⊆ (ePB β).val ∨ Disjoint (L.val s) (ePB β).val) := by
  classical
  have hanti_le : ∀ β₁ (h₁ : β₁ < α) β₂ (h₂ : β₂ < α) (hle : β₁ ≤ β₂) (s : Set.Iio β₂ → Ω₁),
      (prev β₂ h₂).val s ⊆ (prev β₁ h₁).val (restrictBranch hle s) := by
    intro β₁ h₁ β₂ h₂ hle s
    rcases eq_or_lt_of_le hle with rfl | hlt
    · exact Subset.rfl
    · exact subset_closure.trans (hanti β₁ h₁ β₂ h₂ hlt s)
  by_cases h0 : α = ⊥
  · subst h0
    let L : LevelData X ⊥ := fun _ => univ
    have hok : LevelOk ⊥ L :=
      { isOpen := fun _ => isOpen_univ
        nonempty := fun _ => (hPBopen (ePB ⊥).val (ePB ⊥).property).2.mono (subset_univ _)
        disj := fun s₁ s₂ hne =>
          (hne (funext fun β => (not_lt_bot (mem_Iio.mp β.property)).elim)).elim
        dense := fun V _ hVne =>
          ⟨fun β => (not_lt_bot (mem_Iio.mp β.property)).elim, by simpa [L] using hVne⟩ }
    refine ⟨⟨L, hok⟩, fun β hβ => (not_lt_bot hβ).elim, fun β hβ => ?_⟩
    exact (not_lt_bot (hβ ▸ Order.lt_succ β)).elim
  · by_cases hsucc : ∃ β : Ω₁, α = Order.succ β
    · obtain ⟨β, rfl⟩ := hsucc
      have hβα : β < Order.succ β := Order.lt_succ β
      have hpart : ∀ s : Set.Iio β → Ω₁,
          ∃ ch : Ω₁ → Set X,
            (∀ γ, IsOpen (ch γ) ∧ (ch γ).Nonempty ∧ closure (ch γ) ⊆ (prev β hβα).val s) ∧
            (∀ γ, ch γ ⊆ (ePB β).val ∨ Disjoint (ch γ) (ePB β).val) ∧
            Pairwise (fun γ₁ γ₂ => Disjoint (ch γ₁) (ch γ₂)) ∧
            (∀ V : Set X, IsOpen V → V.Nonempty → V ⊆ (prev β hβα).val s →
              ∃ γ, (V ∩ ch γ).Nonempty) := fun s =>
        exists_omegaOne_partition_deciding hch hg hPBcard hPBopen hPBbase
          ((prev β hβα).property.isOpen s) ((prev β hβα).property.nonempty s)
          (hPBopen (ePB β).val (ePB β).property).1
      choose ch hch_ok hch_dec hch_disj hch_dense using hpart
      let L : LevelData X (Order.succ β) := fun s =>
        ch (restrictBranch hβα.le s) (s ⟨β, hβα⟩)
      have hok : LevelOk (Order.succ β) L :=
        { isOpen := fun s => (hch_ok _ _).1
          nonempty := fun s => (hch_ok _ _).2.1
          disj := fun s₁ s₂ hne => by
            by_cases hpre : restrictBranch hβα.le s₁ = restrictBranch hβα.le s₂
            · have hlast : s₁ ⟨β, hβα⟩ ≠ s₂ ⟨β, hβα⟩ := by
                intro heq; apply hne; funext ⟨γ, hγ⟩
                rcases lt_or_eq_of_le (Order.lt_succ_iff.mp (mem_Iio.mp hγ)) with hlt | rfl
                · exact congrFun hpre ⟨γ, hlt⟩
                · exact heq
              dsimp only [L]; rw [hpre]; exact hch_disj _ hlast
            · exact ((prev β hβα).property.disj hpre).mono
                (subset_closure.trans (hch_ok _ _).2.2) (subset_closure.trans (hch_ok _ _).2.2)
          dense := fun V hVo hVne => by
            obtain ⟨s₀, hVs₀⟩ := (prev β hβα).property.dense V hVo hVne
            obtain ⟨γ, hγ⟩ := hch_dense s₀ (V ∩ (prev β hβα).val s₀)
              (hVo.inter ((prev β hβα).property.isOpen s₀)) hVs₀ inter_subset_right
            let s : Set.Iio (Order.succ β) → Ω₁ := fun δ =>
              if h : δ.val < β then s₀ ⟨δ.val, h⟩ else γ
            have hs_res : restrictBranch hβα.le s = s₀ := by
              funext ⟨δ, hδ⟩; simp only [restrictBranch, mem_Iio.mp hδ, ↓reduceDIte, s]
            have hs_last : s ⟨β, hβα⟩ = γ := by simp only [lt_self_iff_false, ↓reduceDIte, s]
            obtain ⟨x, ⟨hxV, _⟩, hxch⟩ := hγ
            refine ⟨s, ⟨x, hxV, ?_⟩⟩
            dsimp only [L]; rw [hs_res, hs_last]; exact hxch }
      refine ⟨⟨L, hok⟩, ?_, ?_⟩
      · intro δ hδ s
        have hδβ : δ ≤ β := Order.lt_succ_iff.mp hδ
        exact (hch_ok _ _).2.2.trans (hanti_le δ (lt_of_le_of_lt hδβ hβα) β hβα hδβ _)
      · intro δ hδ s
        have hδeq : δ = β := Order.succ_injective hδ.symm
        subst hδeq
        exact hch_dec _ _
    · push Not at hsucc
      have hlim : ∀ β < α, Order.succ β < α := fun β hβ =>
        lt_of_le_of_ne (Order.succ_le_of_lt hβ) (fun h => hsucc β h.symm)
      obtain ⟨L, hL⟩ := build_tree_level_limit hg α h0 hlim prev hanti
      exact ⟨L, hL, fun β hβ => (hsucc β hβ).elim⟩

/-- Under CH (`𝔠 = ℵ₁`), any nonempty regular space with a good `π`-base admits a `UTree`
`π`-base. -/
private theorem exists_treePiBase_of_goodPiBase (hch : (𝔠 : Cardinal.{0}) = ℵ₁)
    {X : Type} [TopologicalSpace X] [RegularSpace X] [Nonempty X] (hg : HasGoodPiBase X) :
    ∃ W : UTree → Set X, HasTreePiBase X W := by
  classical
  obtain ⟨PB, hPBcard, hPBopen, hPBbase⟩ := hg.exists_piBase
  have : Nonempty PB :=
    let ⟨U, hU, _⟩ := hPBbase univ isOpen_univ Set.univ_nonempty; ⟨⟨U, hU⟩⟩
  have hle : #PB ≤ #Ω₁ := by rw [mk_omegaOne, ← hch]; exact hPBcard
  obtain ⟨emb⟩ := (Cardinal.le_def PB Ω₁).mp hle
  let ePB : Ω₁ → PB := Function.invFun emb
  have hePB : Surjective ePB := Function.invFun_surjective emb.injective
  let OptLevel (α : Ω₁) := Option {L : LevelData X α // LevelOk α L}
  let recStep (α : Ω₁) (prev : ∀ β < α, OptLevel β) : OptLevel α :=
    if h : ∃ (p : ∀ β < α, {L : LevelData X β // LevelOk β L}),
        (∀ β (hβ : β < α), prev β hβ = some (p β hβ)) ∧
        (∀ β₁ (h₁ : β₁ < α) β₂ (h₂ : β₂ < α) (hlt : β₁ < β₂) (s : Set.Iio β₂ → Ω₁),
          closure ((p β₂ h₂).val s) ⊆ (p β₁ h₁).val (restrictBranch hlt.le s)) then
      some (Classical.choose (build_tree_level_step hch hg hPBcard hPBopen hPBbase ePB α
        (Classical.choose h) (Classical.choose_spec h).2))
    else none
  let raw : ∀ α : Ω₁, OptLevel α := WellFoundedLT.fix recStep
  have hraw : ∀ α : Ω₁, ∃ L : {L : LevelData X α // LevelOk α L},
      raw α = some L ∧
      (∀ β (hβ : β < α), ∀ Lβ : {L : LevelData X β // LevelOk β L}, raw β = some Lβ →
        ∀ s : Set.Iio α → Ω₁, closure (L.val s) ⊆ Lβ.val (restrictBranch hβ.le s)) ∧
      (∀ β, α = Order.succ β → ∀ (s : Set.Iio α → Ω₁),
        L.val s ⊆ (ePB β).val ∨ Disjoint (L.val s) (ePB β).val) := by
    intro α
    induction α using WellFoundedLT.induction with
    | ind α ih =>
      let p : ∀ β < α, {L : LevelData X β // LevelOk β L} :=
        fun β hβ => Classical.choose (ih β hβ)
      have hp_eq : ∀ β (hβ : β < α), raw β = some (p β hβ) :=
        fun β hβ => (Classical.choose_spec (ih β hβ)).1
      have hp_anti : ∀ β₁ (h₁ : β₁ < α) β₂ (h₂ : β₂ < α) (hlt : β₁ < β₂) (s : Set.Iio β₂ → Ω₁),
          closure ((p β₂ h₂).val s) ⊆ (p β₁ h₁).val (restrictBranch hlt.le s) :=
        fun β₁ h₁ β₂ h₂ hlt s =>
          (Classical.choose_spec (ih β₂ h₂)).2.1 β₁ hlt (p β₁ h₁) (hp_eq β₁ h₁) s
      have hex : ∃ (q : ∀ β < α, {L : LevelData X β // LevelOk β L}),
          (∀ β (hβ : β < α), raw β = some (q β hβ)) ∧
          (∀ β₁ (h₁ : β₁ < α) β₂ (h₂ : β₂ < α) (hlt : β₁ < β₂) (s : Set.Iio β₂ → Ω₁),
            closure ((q β₂ h₂).val s) ⊆ (q β₁ h₁).val (restrictBranch hlt.le s)) :=
        ⟨p, hp_eq, hp_anti⟩
      let q := Classical.choose hex
      have hq := Classical.choose_spec hex
      let L := Classical.choose (build_tree_level_step hch hg hPBcard hPBopen hPBbase ePB α q hq.2)
      have hLspec :=
        Classical.choose_spec (build_tree_level_step hch hg hPBcard hPBopen hPBbase ePB α q hq.2)
      have hraw_eq : raw α = some L := by
        change WellFoundedLT.fix recStep α = some L
        rw [WellFoundedLT.fix_eq]
        dsimp only [recStep]
        split_ifs with h
        · rfl
        · exact (h hex).elim
      refine ⟨L, hraw_eq, ?_, hLspec.2⟩
      intro β hβ Lβ hLβ s
      have hLβq : Lβ = q β hβ := Option.some.inj (hLβ.symm.trans (hq.1 β hβ))
      subst hLβq
      exact hLspec.1 β hβ s
  let levels : ∀ α : Ω₁, {L : LevelData X α // LevelOk α L} := fun α => Classical.choose (hraw α)
  have hlevels_eq : ∀ α, raw α = some (levels α) := fun α => (Classical.choose_spec (hraw α)).1
  have hlevels_anti : ∀ {β α : Ω₁} (h : β ≤ α) (s : Set.Iio α → Ω₁),
      (levels α).val s ⊆ (levels β).val (restrictBranch h s) := by
    intro β α h s
    rcases eq_or_lt_of_le h with rfl | hlt
    · exact Subset.rfl
    · exact subset_closure.trans
        ((Classical.choose_spec (hraw α)).2.1 β hlt (levels β) (hlevels_eq β) s)
  have hlevels_dec : ∀ (β : Ω₁) (s : Set.Iio (Order.succ β) → Ω₁),
      (levels (Order.succ β)).val s ⊆ (ePB β).val ∨
      Disjoint ((levels (Order.succ β)).val s) (ePB β).val :=
    fun β s => (Classical.choose_spec (hraw (Order.succ β))).2.2 β rfl s
  let W : UTree → Set X := fun s => (levels s.1).val s.2
  refine ⟨W,
    { isOpen := fun s => (levels s.1).property.isOpen s.2
      nonempty := fun s => (levels s.1).property.nonempty s.2
      anti := fun {s t} ⟨hst, hfun⟩ => by
        have hres : restrictBranch hst t.2 = s.2 := funext hfun
        simpa only [ge_iff_le, hres, W] using hlevels_anti hst t.2
      disj := fun {s t} h1 h2 => by
        rcases le_total s.1 t.1 with hst | hts
        · have hne : restrictBranch hst t.2 ≠ s.2 := fun h => h1 ⟨hst, fun β => congrFun h β⟩
          exact ((levels s.1).property.disj hne).symm.mono Subset.rfl (hlevels_anti hst t.2)
        · have hne : restrictBranch hts s.2 ≠ t.2 := fun h => h2 ⟨hts, fun β => congrFun h β⟩
          exact ((levels t.1).property.disj hne).mono (hlevels_anti hts s.2) Subset.rfl
      piBase := fun {U} hUo hUne => by
        obtain ⟨P, hPPB, hPU⟩ := hPBbase U hUo hUne
        obtain ⟨β, hβ⟩ := hePB ⟨P, hPPB⟩
        have hPe : (ePB β).val = P := congrArg Subtype.val hβ
        obtain ⟨s, hs⟩ := (levels (Order.succ β)).property.dense P
          (hPBopen P hPPB).1 (hPBopen P hPPB).2
        rcases hlevels_dec β s with hsub | hdisj
        · rw [hPe] at hsub
          exact ⟨⟨Order.succ β, s⟩, hsub.trans hPU⟩
        · rw [hPe] at hdisj
          obtain ⟨x, hxP, hxL⟩ := hs
          exact (Set.disjoint_left.mp hdisj hxL hxP).elim }⟩

private theorem areCoabsolute_of_goodPiBase_of_ch (hch : (𝔠 : Cardinal.{0}) = ℵ₁)
    {X Y : Type} [TopologicalSpace X] [TopologicalSpace Y]
    [CompactSpace X] [T2Space X] [Nonempty X] [CompactSpace Y] [T2Space Y] [Nonempty Y]
    (hX : HasGoodPiBase X) (hY : HasGoodPiBase Y) :
    PearlTopologyProceedings1.AreCoabsolute X Y := by
  obtain ⟨WX, hWX⟩ := exists_treePiBase_of_goodPiBase hch hX
  obtain ⟨WY, hWY⟩ := exists_treePiBase_of_goodPiBase hch hY
  exact ⟨TreeStoneSpace, inferInstance, isAbsolute_of_hasTreePiBase hWX,
    isAbsolute_of_hasTreePiBase hWY⟩

/-! ### Section 4: `HasGoodPiBase` for products, `ℕ*`, and `ℝ*` -/

private theorem compact_inter_nonempty_of_closure_chain {X : Type} [TopologicalSpace X]
    [CompactSpace X] (U : ℕ → Set X) (hne : ∀ n, (U n).Nonempty)
    (hcl : ∀ n, closure (U (n + 1)) ⊆ U n) :
    (⋂ n : ℕ, U n).Nonempty := by
  have hanti : Antitone (fun n => closure (U n)) :=
    antitone_nat_of_succ_le fun n => (hcl n).trans subset_closure
  have hfip : ∀ t : Finset ℕ, (univ ∩ ⋂ n ∈ t, closure (U n)).Nonempty := fun t => by
    let m : ℕ := t.sup id
    obtain ⟨x, hx⟩ := hne m
    refine ⟨x, mem_univ x, mem_iInter₂.mpr fun n hnt => ?_⟩
    exact hanti (Finset.le_sup (f := id) hnt) (subset_closure hx)
  have hne_cl : (univ ∩ ⋂ n : ℕ, closure (U n)).Nonempty := by
    by_contra hempty
    rw [Set.not_nonempty_iff_eq_empty] at hempty
    obtain ⟨t, ht⟩ := (isCompact_iff_finite_subfamily_closed.mp isCompact_univ)
      (fun n : ℕ => closure (U n)) (fun _ => isClosed_closure)
      (Set.disjoint_iff_inter_eq_empty.mpr hempty)
    exact (hfip t).ne_empty (Set.disjoint_iff_inter_eq_empty.mp ht)
  obtain ⟨x, _, hx⟩ := hne_cl
  exact ⟨x, mem_iInter.mpr fun n => hcl n (mem_iInter.mp hx (n + 1))⟩

private theorem hasGoodPiBase_prod {X Y : Type} [TopologicalSpace X] [TopologicalSpace Y]
    [CompactSpace X] [T2Space X] [CompactSpace Y] [T2Space Y]
    (hX : HasGoodPiBase X) (hY : HasGoodPiBase Y) : HasGoodPiBase (X × Y) := by
  classical
  obtain ⟨PBX, hPXcard, hPXopen, hPXbase⟩ := hX.exists_piBase
  obtain ⟨PBY, hPYcard, hPYopen, hPYbase⟩ := hY.exists_piBase
  refine ⟨⟨Set.range fun p : PBX × PBY => p.1.val ×ˢ p.2.val, ?_, ?_, ?_⟩, ?_, ?_⟩
  · calc #(Set.range fun p : PBX × PBY => p.1.val ×ˢ p.2.val)
        ≤ #(PBX × PBY) := Cardinal.mk_range_le
      _ = #PBX * #PBY := by simp only [Cardinal.mk_prod, Cardinal.lift_eq_id, id_eq]
      _ ≤ 𝔠 * 𝔠 := mul_le_mul' hPXcard hPYcard
      _ = 𝔠 := Cardinal.mul_eq_self Cardinal.aleph0_le_continuum
  · rintro _ ⟨⟨A, B⟩, rfl⟩
    exact ⟨(hPXopen A.val A.property).1.prod (hPYopen B.val B.property).1,
      (hPXopen A.val A.property).2.prod (hPYopen B.val B.property).2⟩
  · intro V hVo ⟨⟨x, y⟩, hxy⟩
    rw [isOpen_prod_iff] at hVo
    obtain ⟨U₁, U₂, hU₁o, hU₂o, hxU₁, hyU₂, hprod⟩ := hVo x y hxy
    obtain ⟨A, hAPB, hAU₁⟩ := hPXbase U₁ hU₁o ⟨x, hxU₁⟩
    obtain ⟨B, hBPB, hBU₂⟩ := hPYbase U₂ hU₂o ⟨y, hyU₂⟩
    exact ⟨A ×ˢ B, ⟨(⟨A, hAPB⟩, ⟨B, hBPB⟩), rfl⟩, (Set.prod_mono hAU₁ hBU₂).trans hprod⟩
  · intro U hUo ⟨⟨x, y⟩, hxy⟩
    rw [isOpen_prod_iff] at hUo
    obtain ⟨U₁, U₂, hU₁o, hU₂o, hxU₁, hyU₂, hprod⟩ := hUo x y hxy
    obtain ⟨C₂, ⟨hC₂nhds, hC₂cl⟩, hC₂U₂⟩ := (closed_nhds_basis y).mem_iff.mp (hU₂o.mem_nhds hyU₂)
    obtain ⟨A₁, A₂, hA₁o, hA₂o, hA₁ne, hA₂ne, hAdisj, hA₁U, hA₂U⟩ :=
      hX.no_isolated U₁ hU₁o ⟨x, hxU₁⟩
    refine ⟨A₁ ×ˢ interior C₂, A₂ ×ˢ interior C₂, hA₁o.prod isOpen_interior,
      hA₂o.prod isOpen_interior, hA₁ne.prod ⟨y, mem_interior_iff_mem_nhds.mpr hC₂nhds⟩,
      hA₂ne.prod ⟨y, mem_interior_iff_mem_nhds.mpr hC₂nhds⟩, ?_, ?_, ?_⟩
    · exact Set.disjoint_left.mpr fun p hp1 hp2 => Set.disjoint_left.mp hAdisj hp1.1 hp2.1
    · rw [closure_prod_eq]
      exact (Set.prod_mono hA₁U ((hC₂cl.closure_subset_iff.mpr interior_subset).trans hC₂U₂)).trans
        hprod
    · rw [closure_prod_eq]
      exact (Set.prod_mono hA₂U ((hC₂cl.closure_subset_iff.mpr interior_subset).trans hC₂U₂)).trans
        hprod
  · intro U hU hUcl
    obtain ⟨⟨x, y⟩, hxy⟩ := compact_inter_nonempty_of_closure_chain U (fun n => (hU n).2) hUcl
    have hrect : ∀ n : ℕ, ∃ A : Set X, ∃ B : Set Y,
        IsOpen A ∧ IsOpen B ∧ x ∈ A ∧ y ∈ B ∧ A ×ˢ B ⊆ U n := fun n =>
      isOpen_prod_iff.mp (hU n).1 x y (mem_iInter.mp hxy n)
    choose A₀ B₀ hA₀o hB₀o hxA₀ hyB₀ hAB₀ using hrect
    have hshX : ∀ (W : Set X), IsOpen W → x ∈ W →
        ∃ W' : Set X, IsOpen W' ∧ x ∈ W' ∧ closure W' ⊆ W := fun W hWo hxW => by
      obtain ⟨C, ⟨hCnhds, hCcl⟩, hCW⟩ := (closed_nhds_basis x).mem_iff.mp (hWo.mem_nhds hxW)
      exact ⟨interior C, isOpen_interior, mem_interior_iff_mem_nhds.mpr hCnhds,
        (hCcl.closure_subset_iff.mpr interior_subset).trans hCW⟩
    have hshY : ∀ (W : Set Y), IsOpen W → y ∈ W →
        ∃ W' : Set Y, IsOpen W' ∧ y ∈ W' ∧ closure W' ⊆ W := fun W hWo hyW => by
      obtain ⟨C, ⟨hCnhds, hCcl⟩, hCW⟩ := (closed_nhds_basis y).mem_iff.mp (hWo.mem_nhds hyW)
      exact ⟨interior C, isOpen_interior, mem_interior_iff_mem_nhds.mpr hCnhds,
        (hCcl.closure_subset_iff.mpr interior_subset).trans hCW⟩
    let recA : ℕ → Set X := Nat.rec (A₀ 0) fun k prev =>
      if h : IsOpen prev ∧ x ∈ prev then
        Classical.choose (hshX (prev ∩ A₀ (k + 1)) (h.1.inter (hA₀o (k + 1))) ⟨h.2, hxA₀ (k + 1)⟩)
      else ∅
    let recB : ℕ → Set Y := Nat.rec (B₀ 0) fun k prev =>
      if h : IsOpen prev ∧ y ∈ prev then
        Classical.choose (hshY (prev ∩ B₀ (k + 1)) (h.1.inter (hB₀o (k + 1))) ⟨h.2, hyB₀ (k + 1)⟩)
      else ∅
    have hrecA_ok : ∀ n, IsOpen (recA n) ∧ x ∈ recA n ∧ recA n ⊆ A₀ n := by
      intro n; induction n with
      | zero => exact ⟨hA₀o 0, hxA₀ 0, Subset.rfl⟩
      | succ k ih =>
        have h : IsOpen (recA k) ∧ x ∈ recA k := ⟨ih.1, ih.2.1⟩
        have heq : recA (k + 1) =
            Classical.choose (hshX (recA k ∩ A₀ (k + 1)) (h.1.inter (hA₀o (k + 1)))
              ⟨h.2, hxA₀ (k + 1)⟩) := dite_eq_left h
        have hsp := Classical.choose_spec
          (hshX (recA k ∩ A₀ (k + 1)) (h.1.inter (hA₀o (k + 1))) ⟨h.2, hxA₀ (k + 1)⟩)
        rw [heq]
        exact ⟨hsp.1, hsp.2.1, (subset_closure.trans hsp.2.2).trans inter_subset_right⟩
    have hrecA_cl : ∀ k, closure (recA (k + 1)) ⊆ recA k := fun k => by
      have h : IsOpen (recA k) ∧ x ∈ recA k := ⟨(hrecA_ok k).1, (hrecA_ok k).2.1⟩
      have heq : recA (k + 1) =
          Classical.choose (hshX (recA k ∩ A₀ (k + 1)) (h.1.inter (hA₀o (k + 1)))
            ⟨h.2, hxA₀ (k + 1)⟩) := dite_eq_left h
      rw [heq]
      exact (Classical.choose_spec
        (hshX (recA k ∩ A₀ (k + 1)) (h.1.inter (hA₀o (k + 1))) ⟨h.2, hxA₀ (k + 1)⟩)).2.2.trans
        inter_subset_left
    have hrecB_ok : ∀ n, IsOpen (recB n) ∧ y ∈ recB n ∧ recB n ⊆ B₀ n := by
      intro n; induction n with
      | zero => exact ⟨hB₀o 0, hyB₀ 0, Subset.rfl⟩
      | succ k ih =>
        have h : IsOpen (recB k) ∧ y ∈ recB k := ⟨ih.1, ih.2.1⟩
        have heq : recB (k + 1) =
            Classical.choose (hshY (recB k ∩ B₀ (k + 1)) (h.1.inter (hB₀o (k + 1)))
              ⟨h.2, hyB₀ (k + 1)⟩) := dite_eq_left h
        have hsp := Classical.choose_spec
          (hshY (recB k ∩ B₀ (k + 1)) (h.1.inter (hB₀o (k + 1))) ⟨h.2, hyB₀ (k + 1)⟩)
        rw [heq]
        exact ⟨hsp.1, hsp.2.1, (subset_closure.trans hsp.2.2).trans inter_subset_right⟩
    have hrecB_cl : ∀ k, closure (recB (k + 1)) ⊆ recB k := fun k => by
      have h : IsOpen (recB k) ∧ y ∈ recB k := ⟨(hrecB_ok k).1, (hrecB_ok k).2.1⟩
      have heq : recB (k + 1) =
          Classical.choose (hshY (recB k ∩ B₀ (k + 1)) (h.1.inter (hB₀o (k + 1)))
            ⟨h.2, hyB₀ (k + 1)⟩) := dite_eq_left h
      rw [heq]
      exact (Classical.choose_spec
        (hshY (recB k ∩ B₀ (k + 1)) (h.1.inter (hB₀o (k + 1))) ⟨h.2, hyB₀ (k + 1)⟩)).2.2.trans
        inter_subset_left
    obtain ⟨VX, hVXo, hVXne, hVXsub⟩ := hX.omega_closed recA
      (fun n => ⟨(hrecA_ok n).1, ⟨x, (hrecA_ok n).2.1⟩⟩) hrecA_cl
    obtain ⟨VY, hVYo, hVYne, hVYsub⟩ := hY.omega_closed recB
      (fun n => ⟨(hrecB_ok n).1, ⟨y, (hrecB_ok n).2.1⟩⟩) hrecB_cl
    exact ⟨VX ×ˢ VY, hVXo.prod hVYo, hVXne.prod hVYne, fun n =>
      (Set.prod_mono ((hVXsub n).trans (hrecA_ok n).2.2) ((hVYsub n).trans (hrecB_ok n).2.2)).trans
        (hAB₀ n)⟩

/-! ### `ℕ*` (`BetaNatRemainder`) properties -/

private theorem betaNatRemainder_compact : CompactSpace BetaNatRemainder := by
  have hcl : IsClosed {u : Ultrafilter ℕ | (u : Filter ℕ) ≤ cofinite} := by
    rw [← isOpen_compl_iff]
    have hcompl : ({u : Ultrafilter ℕ | (u : Filter ℕ) ≤ cofinite})ᶜ =
        ⋃ n : ℕ, {u : Ultrafilter ℕ | ({n} : Set ℕ) ∈ u} := by
      ext u
      simp only [mem_compl_iff, mem_ofPred_eq, mem_iUnion]
      constructor
      · intro hnot
        rw [Filter.le_def] at hnot
        push Not at hnot
        obtain ⟨s, hs, hsu⟩ := hnot
        have hfin : sᶜ.Finite := Filter.mem_cofinite.mp hs
        have hcmem : sᶜ ∈ u := Ultrafilter.compl_mem_iff_notMem.mpr hsu
        have hbi : (⋃ n ∈ sᶜ, ({n} : Set ℕ)) ∈ u := by
          convert hcmem using 1; ext x; simp only [mem_compl_iff, mem_iUnion, mem_singleton_iff,
              exists_prop, exists_eq_right']
        obtain ⟨n, _, hsn⟩ := (Ultrafilter.finite_biUnion_mem_iff hfin).mp hbi
        exact ⟨n, hsn⟩
      · rintro ⟨n, hsn⟩ hle
        have hcof : ({n}ᶜ : Set ℕ) ∈ cofinite := by simp only [mem_cofinite, compl_compl,
            finite_singleton]
        exact Ultrafilter.compl_mem_iff_notMem.mp (hle hcof) hsn
    rw [hcompl]
    exact isOpen_iUnion fun n => ultrafilter_isOpen_basic {n}
  exact isCompact_iff_compactSpace.mp hcl.isCompact

private theorem exists_free_ultrafilter_mem {A : Set ℕ} (hA : A.Infinite) :
    ∃ q : BetaNatRemainder, A ∈ q.val := by
  let F : Filter ℕ := Filter.cofinite ⊓ Filter.principal A
  have hne : F.NeBot := by
    rw [Filter.inf_principal_neBot_iff]
    intro s hs
    obtain ⟨n, hnA, hns⟩ := (hA.sdiff (Filter.mem_cofinite.mp hs)).nonempty
    exact ⟨n, by by_contra h; exact hns h, hnA⟩
  exact ⟨⟨Ultrafilter.of F, (Ultrafilter.of_le F).trans inf_le_left⟩,
    Ultrafilter.of_le F (Filter.mem_inf_of_right (Filter.mem_principal_self A))⟩

private theorem infinite_of_mem_free {u : BetaNatRemainder} {A : Set ℕ} (hA : A ∈ u.val) :
    A.Infinite := fun hfin => by
  have hcf : Aᶜ ∈ Filter.cofinite := by rw [Filter.mem_cofinite, compl_compl]; exact hfin
  exact Ultrafilter.compl_mem_iff_notMem.mp (u.property hcf) hA

private theorem hasGoodPiBase_betaNatRemainder : HasGoodPiBase BetaNatRemainder := by
  classical
  have : CompactSpace BetaNatRemainder := betaNatRemainder_compact
  let clop : Set ℕ → Set BetaNatRemainder := fun A => {u | A ∈ u.val}
  have hclop_open : ∀ A : Set ℕ, IsOpen (clop A) := fun A =>
    (ultrafilter_isOpen_basic A).preimage continuous_subtypeVal
  have hclop_closed : ∀ A : Set ℕ, IsClosed (clop A) := fun A =>
    (ultrafilter_isClosed_basic A).preimage continuous_subtypeVal
  have hclop_ne : ∀ {A : Set ℕ}, A.Infinite → (clop A).Nonempty := fun hA =>
    exists_free_ultrafilter_mem hA
  have hclop_nhds : ∀ {u : BetaNatRemainder} {U : Set BetaNatRemainder},
      IsOpen U → u ∈ U → ∃ A : Set ℕ, A ∈ u.val ∧ clop A ⊆ U := by
    intro u U hUo huU
    rw [isOpen_induced_iff] at hUo
    obtain ⟨W, hWo, hWpre⟩ := hUo
    have huW : u.val ∈ W := by rw [← hWpre] at huU; exact huU
    obtain ⟨B, ⟨A, rfl⟩, huB, hBW⟩ :=
      (ultrafilterBasis_is_basis (α := ℕ)).exists_subset_of_mem_open huW hWo
    exact ⟨A, huB, fun v hv => by rw [← hWpre]; exact hBW hv⟩
  refine ⟨⟨Set.range (fun A : {A : Set ℕ // A.Infinite} => clop A.val), ?_, ?_, ?_⟩, ?_, ?_⟩
  · calc #(Set.range (fun A : {A : Set ℕ // A.Infinite} => clop A.val))
        ≤ #{A : Set ℕ // A.Infinite} := Cardinal.mk_range_le
      _ ≤ #(Set ℕ) := Cardinal.mk_subtype_le _
      _ = 𝔠 := by simp only [Cardinal.mk_set, Cardinal.mk_eq_aleph0, Cardinal.two_power_aleph0]
  · rintro _ ⟨A, rfl⟩; exact ⟨hclop_open A.val, hclop_ne A.property⟩
  · intro V hVo ⟨u, huV⟩
    obtain ⟨A, hAu, hAV⟩ := hclop_nhds hVo huV
    exact ⟨clop A, ⟨⟨A, infinite_of_mem_free hAu⟩, rfl⟩, hAV⟩
  · intro U hUo ⟨u, huU⟩
    obtain ⟨A, hAu, hAU⟩ := hclop_nhds hUo huU
    have hAinf : A.Infinite := infinite_of_mem_free hAu
    let e : ℕ → ℕ := Nat.nth (· ∈ A)
    have he_mono : StrictMono e := Nat.nth_strictMono hAinf
    have he_mem : ∀ k, e k ∈ A := fun k => Nat.nth_mem_of_infinite hAinf k
    let A₁ : Set ℕ := Set.range fun k : ℕ => e (2 * k)
    let A₂ : Set ℕ := Set.range fun k : ℕ => e (2 * k + 1)
    have hA₁inf : A₁.Infinite := Set.infinite_range_of_injective
      (he_mono.injective.comp fun a b h => by omega)
    have hA₂inf : A₂.Infinite := Set.infinite_range_of_injective
      (he_mono.injective.comp fun a b h => by omega)
    refine ⟨clop A₁, clop A₂, hclop_open A₁, hclop_open A₂, hclop_ne hA₁inf, hclop_ne hA₂inf,
      ?_, ?_, ?_⟩
    · refine Set.disjoint_left.mpr fun v hv1 hv2 => ?_
      have hempty : (A₁ ∩ A₂) = ∅ := by
        ext n; simp only [mem_inter_iff, mem_empty_iff_false, iff_false, not_and]
        rintro ⟨k₁, rfl⟩ ⟨k₂, hk⟩
        have := he_mono.injective hk; omega
      exact Ultrafilter.empty_notMem (hempty ▸ Filter.inter_mem hv1 hv2)
    · rw [(hclop_closed A₁).closure_eq]
      exact fun v hv => hAU (Filter.mem_of_superset hv (by rintro _ ⟨k, rfl⟩; exact he_mem _))
    · rw [(hclop_closed A₂).closure_eq]
      exact fun v hv => hAU (Filter.mem_of_superset hv (by rintro _ ⟨k, rfl⟩; exact he_mem _))
  · intro U hU hUcl
    obtain ⟨p, hp⟩ := compact_inter_nonempty_of_closure_chain U (fun n => (hU n).2) hUcl
    have hpick : ∀ n : ℕ, ∃ A : Set ℕ, A ∈ p.val ∧ clop A ⊆ U n := fun n =>
      hclop_nhds (hU n).1 (mem_iInter.mp hp n)
    choose A hAp hAU using hpick
    have hfin_inf : ∀ k : ℕ, (⋂ j ∈ Finset.range (k + 1), A j).Infinite := fun k => by
      have hmem : (⋂ j ∈ Finset.range (k + 1), A j) ∈ p.val :=
        (Filter.biInter_finset_mem (Finset.range (k + 1))).mpr fun j _ => hAp j
      exact infinite_of_mem_free hmem
    have hstep : ∀ k m : ℕ, ∃ d : ℕ, m ≤ d ∧ d ∈ ⋂ j ∈ Finset.range (k + 1), A j := fun k m => by
      obtain ⟨d, hd, hdm⟩ := (hfin_inf k).exists_gt m
      exact ⟨d, hdm.le, hd⟩
    let d : ℕ → ℕ := Nat.rec (Classical.choose (hstep 0 0)) fun k prev =>
      Classical.choose (hstep (k + 1) (prev + 1))
    have hd_mono : StrictMono d := strictMono_nat_of_lt_succ fun k =>
      Nat.succ_le_iff.mp (Classical.choose_spec (hstep (k + 1) (d k + 1))).1
    have hd_mem : ∀ k : ℕ, d k ∈ ⋂ j ∈ Finset.range (k + 1), A j := fun k => by
      cases k with
      | zero => exact (Classical.choose_spec (hstep 0 0)).2
      | succ k => exact (Classical.choose_spec (hstep (k + 1) (d k + 1))).2
    let D : Set ℕ := Set.range d
    have hDinf : D.Infinite := Set.infinite_range_of_injective hd_mono.injective
    refine ⟨clop D, hclop_open D, hclop_ne hDinf, fun n q hqD => hAU n ?_⟩
    have hdiff : (D \ A n).Finite := by
      have hsub : D \ A n ⊆ (Finset.range n).image d := by
        rintro _ ⟨⟨k, rfl⟩, hnot⟩
        by_cases hkn : k < n
        · exact Finset.mem_coe.mpr (Finset.mem_image_of_mem d (Finset.mem_range.mpr hkn))
        · exact (hnot (mem_iInter₂.mp (hd_mem k) n (Finset.mem_range.mpr (by omega)))).elim
      exact ((Finset.range n).image d).finite_toSet.subset hsub
    have hcof : (D \ A n)ᶜ ∈ q.val :=
      q.property (by rw [Filter.mem_cofinite, compl_compl]; exact hdiff)
    exact Filter.mem_of_superset (Filter.inter_mem hqD hcof) fun k ⟨hkD, hkc⟩ => by
      by_contra hkA; exact hkc ⟨hkD, hkA⟩

/-! ### `ℝ*` (`StoneCech ℝ \ range stoneCechUnit`) properties -/

private abbrev RStar : Type :=
  {p : StoneCech ℝ // p ∉ range (stoneCechUnit : ℝ → StoneCech ℝ)}

private noncomputable def tentFun (a r t : ℝ) : ℝ := max 0 (1 - |t - a| / r)

private theorem tentFun_continuous (a r : ℝ) : Continuous (tentFun a r) :=
  continuous_const.max
    (continuous_const.sub (((continuous_id.sub continuous_const).abs).div_const r))

private theorem tentFun_nonneg (a r t : ℝ) : 0 ≤ tentFun a r t := le_max_left _ _

private theorem tentFun_le_one {a r : ℝ} (hr : 0 < r) (t : ℝ) : tentFun a r t ≤ 1 := by
  refine max_le zero_le_one ?_
  have : 0 ≤ |t - a| / r := div_nonneg (abs_nonneg _) hr.le
  linarith

private theorem tentFun_self (a r : ℝ) : tentFun a r a = 1 := by
  simp only [tentFun, sub_self, abs_zero, zero_div, sub_zero, zero_le_one, sup_of_le_right]

private theorem tentFun_eq_zero_of_ge {a r t : ℝ} (hr : 0 < r) (h : r ≤ |t - a|) :
    tentFun a r t = 0 := by
  refine max_eq_left ?_
  have h1 : 1 ≤ |t - a| / r := (one_le_div hr).mpr h
  linarith

/-- Build a continuous `h : ℝ → unitInterval` with `h (x n) = 1` and `h t = 0` outside
`⋃ n, (x n - ε n, x n + ε n)`, whenever `|x n| ≥ n + 1`, `|x m - x n| ≥ 1` (`m ≠ n`), and
`0 < ε n ≤ 1 / 4`. -/
private theorem exists_disjoint_tent_map (x ε : ℕ → ℝ)
    (hx_grow : ∀ n : ℕ, (n : ℝ) + 1 ≤ |x n|)
    (hx_sep : ∀ m n : ℕ, m ≠ n → 1 ≤ |x m - x n|)
    (hε : ∀ n : ℕ, 0 < ε n ∧ ε n ≤ 1 / 4) :
    ∃ h : C(ℝ, unitInterval),
      (∀ n : ℕ, (h (x n) : ℝ) = 1) ∧
      (∀ t : ℝ, 0 < (h t : ℝ) → ∃ n : ℕ, |t - x n| < ε n) := by
  let hVal : ℝ → ℝ := fun t => ∑ n ∈ Finset.range (Nat.ceil |t| + 2), tentFun (x n) (ε n) t
  have hzero_large : ∀ (t : ℝ) (n : ℕ), |t| + 1 ≤ (n : ℝ) → tentFun (x n) (ε n) t = 0 := by
    intro t n hn
    apply tentFun_eq_zero_of_ge (hε n).1
    have htri : |x n| - |t| ≤ |t - x n| := by
      have := abs_sub_abs_le_abs_sub (x n) t
      rw [abs_sub_comm] at this
      exact this
    have h1 := hx_grow n
    have h2 := (hε n).2
    linarith
  have hVal_eq_sum : ∀ (t : ℝ) (N : ℕ), |t| + 1 ≤ (N : ℝ) →
      hVal t = ∑ n ∈ Finset.range N, tentFun (x n) (ε n) t := by
    intro t N hN
    let M := Nat.ceil |t| + 2
    have hM : |t| + 1 ≤ (M : ℝ) := by
      have : |t| ≤ (Nat.ceil |t| : ℝ) := Nat.le_ceil |t|
      push_cast [M]; linarith
    have hsum_eq : ∀ K L : ℕ, K ≤ L → |t| + 1 ≤ (K : ℝ) →
        ∑ n ∈ Finset.range K, tentFun (x n) (ε n) t =
        ∑ n ∈ Finset.range L, tentFun (x n) (ε n) t := fun K L hKL hK => by
      refine Finset.sum_subset (Finset.range_mono hKL) fun n _ hnK => ?_
      rw [Finset.mem_range, not_lt] at hnK
      exact hzero_large t n (hK.trans (Nat.cast_le.mpr hnK))
    have h1 := hsum_eq M (max M N) (le_max_left M N) hM
    have h2 := hsum_eq N (max M N) (le_max_right M N) hN
    exact h1.trans h2.symm
  have hVal_cont : Continuous hVal := by
    rw [continuous_iff_continuousAt]
    intro t₀
    let N := Nat.ceil |t₀| + 3
    have hev : hVal =ᶠ[𝓝 t₀] fun t => ∑ n ∈ Finset.range N, tentFun (x n) (ε n) t := by
      filter_upwards [Metric.ball_mem_nhds t₀ zero_lt_one] with t ht
      rw [Metric.mem_ball, Real.dist_eq] at ht
      apply hVal_eq_sum t N
      have hceil : |t₀| ≤ (Nat.ceil |t₀| : ℝ) := Nat.le_ceil |t₀|
      have htri : |t| - |t₀| ≤ |t - t₀| := abs_sub_abs_le_abs_sub t t₀
      push_cast [N]; linarith
    have hsum_cont : Continuous (fun t => ∑ n ∈ Finset.range N, tentFun (x n) (ε n) t) := by
      induction N with
      | zero => simpa only [Finset.range_zero,
          Finset.sum_empty] using (continuous_const : Continuous fun _ : ℝ => (0 : ℝ))
      | succ k ih =>
        have hfun : (fun t => ∑ n ∈ Finset.range (k + 1), tentFun (x n) (ε n) t) =
            fun t => (∑ n ∈ Finset.range k, tentFun (x n) (ε n) t) + tentFun (x k) (ε k) t :=
          funext fun t => Finset.sum_range_succ _ k
        rw [hfun]
        exact ih.add (tentFun_continuous (x k) (ε k))
    exact hsum_cont.continuousAt.congr hev.symm
  have hat_most_one : ∀ (t : ℝ) (m n : ℕ),
      tentFun (x m) (ε m) t ≠ 0 → tentFun (x n) (ε n) t ≠ 0 → m = n := by
    intro t m n hm hn
    by_contra hne
    have hltm : |t - x m| < ε m := by
      by_contra hge; push Not at hge; exact hm (tentFun_eq_zero_of_ge (hε m).1 hge)
    have hltn : |t - x n| < ε n := by
      by_contra hge; push Not at hge; exact hn (tentFun_eq_zero_of_ge (hε n).1 hge)
    have hsep := hx_sep m n hne
    have htri : |x m - x n| ≤ |t - x m| + |t - x n| := by
      have : x m - x n = (t - x n) - (t - x m) := by ring
      rw [this]
      calc |(t - x n) - (t - x m)| ≤ |t - x n| + |t - x m| := abs_sub _ _
        _ = |t - x m| + |t - x n| := add_comm _ _
    have h1 := (hε m).2; have h2 := (hε n).2
    linarith
  have hVal_bounds : ∀ t : ℝ, hVal t ∈ unitInterval := fun t => by
    constructor
    · exact Finset.sum_nonneg fun n _ => tentFun_nonneg (x n) (ε n) t
    · by_cases hex : ∃ n ∈ Finset.range (Nat.ceil |t| + 2), tentFun (x n) (ε n) t ≠ 0
      · obtain ⟨n₀, hn₀, hne⟩ := hex
        have hsum : hVal t = tentFun (x n₀) (ε n₀) t := by
          dsimp only [hVal]
          rw [Finset.sum_eq_single n₀]
          · intro m _ hm; by_contra h'; exact hm (hat_most_one t m n₀ h' hne)
          · intro hnot; exact (hnot hn₀).elim
        rw [hsum]; exact tentFun_le_one (hε n₀).1 t
      · push Not at hex
        have hsum : hVal t = 0 := Finset.sum_eq_zero hex
        rw [hsum]; exact zero_le_one
  refine ⟨⟨fun t => ⟨hVal t, hVal_bounds t⟩, hVal_cont.subtype_mk hVal_bounds⟩, ?_, ?_⟩
  · intro n
    have hN : |x n| + 1 ≤ ((Nat.ceil |x n| + n + 2 : ℕ) : ℝ) := by
      have : |x n| ≤ (Nat.ceil |x n| : ℝ) := Nat.le_ceil |x n|
      push_cast; linarith
    change hVal (x n) = 1
    rw [hVal_eq_sum (x n) (Nat.ceil |x n| + n + 2) hN]
    rw [Finset.sum_eq_single n]
    · exact tentFun_self (x n) (ε n)
    · intro m _ hm
      by_contra h'
      exact hm (hat_most_one (x n) m n h' (by rw [tentFun_self (x n) (ε n)]; norm_num))
    · intro hnot; exact (hnot (Finset.mem_range.mpr (by omega))).elim
  · intro t ht
    by_contra hall; push Not at hall
    have hzero : hVal t = 0 := Finset.sum_eq_zero fun n _ => tentFun_eq_zero_of_ge (hε n).1 (hall n)
    change 0 < hVal t at ht
    linarith

private theorem rStar_compact : CompactSpace RStar := by
  have hopen : IsOpen (range (stoneCechUnit : ℝ → StoneCech ℝ)) := by
    rw [isOpen_iff_forall_mem_open]
    rintro _ ⟨x, rfl⟩
    let g : ℝ → unitInterval := fun t =>
      ⟨tentFun x 1 t, tentFun_nonneg x 1 t, tentFun_le_one zero_lt_one t⟩
    have hg_cont : Continuous g := (tentFun_continuous x 1).subtype_mk _
    let G : StoneCech ℝ → unitInterval := stoneCechExtend hg_cont
    have hGc : Continuous G := continuous_stoneCechExtend hg_cont
    let O : Set (StoneCech ℝ) := {p | (1 / 2 : ℝ) < (G p : ℝ)}
    have hOo : IsOpen O := isOpen_lt continuous_const (continuous_subtypeVal.comp hGc)
    have hxO : stoneCechUnit x ∈ O := by
      change (1 / 2 : ℝ) < (G (stoneCechUnit x) : ℝ)
      have hGx : G (stoneCechUnit x) = g x := stoneCechExtend_stoneCechUnit hg_cont x
      rw [hGx]; change (1 / 2 : ℝ) < tentFun x 1 x
      rw [tentFun_self x 1]; norm_num
    refine ⟨O, fun p hpO => ?_, hOo, hxO⟩
    have hKcl : IsClosed (stoneCechUnit '' Icc (x - 1) (x + 1)) :=
      (isCompact_Icc.image continuous_stoneCechUnit).isClosed
    have hpK : p ∈ stoneCechUnit '' Icc (x - 1) (x + 1) := by
      by_contra hnot
      have hVopen : IsOpen (O ∩ (stoneCechUnit '' Icc (x - 1) (x + 1))ᶜ) :=
        hOo.inter hKcl.isOpen_compl
      obtain ⟨t, ht⟩ := denseRange_stoneCechUnit.exists_mem_open hVopen ⟨p, hpO, hnot⟩
      have hgt : (1 / 2 : ℝ) < tentFun x 1 t := by
        have h1 : (1 / 2 : ℝ) < (G (stoneCechUnit t) : ℝ) := ht.1
        simpa [G, g] using h1
      have hlt1 : |t - x| < 1 := by
        by_contra hge; push Not at hge
        have h0 := tentFun_eq_zero_of_ge zero_lt_one hge
        linarith
      have htI : t ∈ Icc (x - 1) (x + 1) := by
        rw [abs_lt] at hlt1; exact ⟨by linarith, by linarith⟩
      exact ht.2 ⟨t, htI, rfl⟩
    obtain ⟨t, _, rfl⟩ := hpK
    exact ⟨t, rfl⟩
  exact isCompact_iff_compactSpace.mp hopen.isClosed_compl.isCompact

private theorem rStar_open_unbounded {W : Set (StoneCech ℝ)} (hWo : IsOpen W)
    (hWne : (W ∩ (range (stoneCechUnit : ℝ → StoneCech ℝ))ᶜ).Nonempty) (M : ℝ) :
    ∃ x : ℝ, M ≤ |x| ∧ stoneCechUnit x ∈ W := by
  by_contra hall; push Not at hall
  obtain ⟨p, hpW, hpR⟩ := hWne
  let R := max M 0
  have hKcl : IsClosed (stoneCechUnit '' Icc (-R) R) :=
    (isCompact_Icc.image continuous_stoneCechUnit).isClosed
  have hpnot : p ∉ stoneCechUnit '' Icc (-R) R := by
    rintro ⟨t, _, rfl⟩; exact hpR ⟨t, rfl⟩
  obtain ⟨t, htW, htnot⟩ := denseRange_stoneCechUnit.exists_mem_open
    (hWo.inter hKcl.isOpen_compl) ⟨p, hpW, hpnot⟩
  have hlt : |t| < M := by
    by_contra hge
    exact hall t (not_lt.mp hge) htW
  have htI : t ∈ Icc (-R) R := by
    have hltR : |t| ≤ R := hlt.le.trans (le_max_left M 0)
    rw [abs_le] at hltR; exact hltR
  exact htnot ⟨t, htI, rfl⟩

private theorem rStar_piBase :
    ∃ PB : Set (Set RStar), #PB ≤ (𝔠 : Cardinal.{0}) ∧
      (∀ U ∈ PB, IsOpen U ∧ U.Nonempty) ∧
      (∀ V : Set RStar, IsOpen V → V.Nonempty → ∃ U ∈ PB, U ⊆ V) := by
  classical
  let bas (g : C(ℝ, unitInterval)) : Set RStar :=
    {p : RStar | (1 / 2 : ℝ) < ((stoneCechExtend g.continuous p.val : unitInterval) : ℝ)}
  have hbas_open : ∀ g, IsOpen (bas g) := fun g =>
    (isOpen_lt continuous_const
      (continuous_subtypeVal.comp (continuous_stoneCechExtend g.continuous))).preimage
      continuous_subtypeVal
  have hbas_card : #(C(ℝ, unitInterval)) ≤ (𝔠 : Cardinal.{0}) := by
    let restr : C(ℝ, unitInterval) → (ℚ → unitInterval) := fun g q => g (q : ℝ)
    have hinj : Injective restr := fun g₁ g₂ h => by
      ext t
      have heq : (g₁ : ℝ → unitInterval) = g₂ :=
        Rat.denseRange_cast.equalizer g₁.continuous g₂.continuous (funext fun q => congrFun h q)
      exact congrArg Subtype.val (congrFun heq t)
    have hunit : #(unitInterval) ≤ (𝔠 : Cardinal.{0}) :=
      (Cardinal.mk_subtype_le _).trans Cardinal.mk_real.le
    have hrat : #ℚ ≤ ℵ₀ := Cardinal.mk_le_aleph0
    calc #(C(ℝ, unitInterval)) ≤ #(ℚ → unitInterval) := Cardinal.mk_le_of_injective hinj
      _ = #(unitInterval) ^ #ℚ := by simp only [Cardinal.mk_pi, Cardinal.mk_unitInterval,
          Cardinal.prod_const, Cardinal.lift_eq_id, id_eq, Cardinal.mk_eq_aleph0,
          Cardinal.continuum_power_aleph0]
      _ ≤ (𝔠 : Cardinal.{0}) ^ #ℚ := Cardinal.power_le_power_right hunit
      _ ≤ (𝔠 : Cardinal.{0}) ^ (ℵ₀ : Cardinal.{0}) :=
          Cardinal.power_le_power_left
            (Cardinal.aleph0_pos.trans_le Cardinal.aleph0_le_continuum).ne' hrat
      _ = 𝔠 := by
          rw [← Cardinal.two_power_aleph0, ← Cardinal.power_mul, Cardinal.aleph0_mul_aleph0]
  let PB : Set (Set RStar) := {U | U.Nonempty ∧ ∃ g : C(ℝ, unitInterval), U = bas g}
  refine ⟨PB, ?_, ?_, ?_⟩
  · have hsub : PB ⊆ Set.range bas := fun _ ⟨_, g, hg⟩ => ⟨g, hg.symm⟩
    exact (Cardinal.mk_le_mk_of_subset hsub).trans (Cardinal.mk_range_le.trans hbas_card)
  · rintro _ ⟨hne, g, rfl⟩; exact ⟨hbas_open g, hne⟩
  · intro V hVo ⟨p, hpV⟩
    rw [isOpen_induced_iff] at hVo
    obtain ⟨W, hWo, hWpre⟩ := hVo
    have hpW : p.val ∈ W := by rw [← hWpre] at hpV; exact hpV
    obtain ⟨F, hF0, hF1, hFrng⟩ := exists_continuous_zero_one_of_isClosed
      hWo.isClosed_compl isClosed_singleton (Set.disjoint_singleton_right.mpr (not_not.mpr hpW))
    let g : C(ℝ, unitInterval) :=
      ⟨fun t => ⟨F (stoneCechUnit t), hFrng _⟩,
        (F.continuous.comp continuous_stoneCechUnit).subtype_mk _⟩
    have hFext : ∀ q : StoneCech ℝ,
        ((stoneCechExtend g.continuous q : unitInterval) : ℝ) = F q := fun q => by
      have heq : (fun q => ((stoneCechExtend g.continuous q : unitInterval) : ℝ)) = F :=
        stoneCech_hom_ext (continuous_subtypeVal.comp (continuous_stoneCechExtend g.continuous))
          F.continuous (funext fun t => by simp [g])
      exact congrFun heq q
    have hpbas : p ∈ bas g := by
      change (1 / 2 : ℝ) < ((stoneCechExtend g.continuous p.val : unitInterval) : ℝ)
      rw [hFext p.val, hF1 (mem_singleton p.val)]; norm_num
    refine ⟨bas g, ⟨⟨p, hpbas⟩, g, rfl⟩, fun q hq => ?_⟩
    rw [← hWpre]
    by_contra hnot
    have h0 : F q.val = 0 := hF0 hnot
    change (1 / 2 : ℝ) < ((stoneCechExtend g.continuous q.val : unitInterval) : ℝ) at hq
    rw [hFext q.val, h0] at hq
    linarith

private theorem rStar_tent_set (x ε : ℕ → ℝ)
    (hx_grow : ∀ n : ℕ, (n : ℝ) + 1 ≤ |x n|)
    (hε : ∀ n : ℕ, 0 < ε n ∧ ε n ≤ 1 / 4)
    (h : C(ℝ, unitInterval))
    (hh1 : ∀ n : ℕ, (h (x n) : ℝ) = 1)
    (hh0 : ∀ t : ℝ, 0 < (h t : ℝ) → ∃ n : ℕ, |t - x n| < ε n) :
    let G : Set RStar :=
      {p | (1 / 2 : ℝ) < ((stoneCechExtend h.continuous p.val : unitInterval) : ℝ)}
    IsOpen G ∧ G.Nonempty ∧
      ∀ W : Set (StoneCech ℝ),
        (∃ N : ℕ, ∀ n ≥ N, ∀ t : ℝ, |t - x n| < ε n → stoneCechUnit t ∈ W) →
        closure G ⊆ ((↑) : RStar → StoneCech ℝ) ⁻¹' (closure W) := by
  let H : StoneCech ℝ → unitInterval := stoneCechExtend h.continuous
  have hHc : Continuous H := continuous_stoneCechExtend h.continuous
  let G : Set RStar := {p | (1 / 2 : ℝ) < (H p.val : ℝ)}
  have hGo : IsOpen G :=
    (isOpen_lt continuous_const (continuous_subtypeVal.comp hHc)).preimage continuous_subtypeVal
  have hGne : G.Nonempty := by
    have : (Filter.map (stoneCechUnit ∘ x) atTop).NeBot := Filter.map_neBot
    obtain ⟨p, _, hp⟩ := isCompact_univ.exists_clusterPt
      (f := Filter.map (stoneCechUnit ∘ x) atTop)
      (Filter.le_principal_iff.mpr Filter.univ_mem)
    have hpR : p ∉ range (stoneCechUnit : ℝ → StoneCech ℝ) := by
      rintro ⟨t₀, rfl⟩
      let g : ℝ → unitInterval := fun t =>
        ⟨tentFun t₀ 1 t, tentFun_nonneg t₀ 1 t, tentFun_le_one zero_lt_one t⟩
      have hg_cont : Continuous g := (tentFun_continuous t₀ 1).subtype_mk _
      let Gt : StoneCech ℝ → unitInterval := stoneCechExtend hg_cont
      have hgt : Continuous Gt := continuous_stoneCechExtend hg_cont
      let O : Set (StoneCech ℝ) := {q | (1 / 2 : ℝ) < (Gt q : ℝ)}
      have hOo : IsOpen O := isOpen_lt continuous_const (continuous_subtypeVal.comp hgt)
      have ht₀O : stoneCechUnit t₀ ∈ O := by
        change (1 / 2 : ℝ) < (Gt (stoneCechUnit t₀) : ℝ)
        have h1 : Gt (stoneCechUnit t₀) = g t₀ := stoneCechExtend_stoneCechUnit hg_cont t₀
        rw [h1]; change (1 / 2 : ℝ) < tentFun t₀ 1 t₀
        rw [tentFun_self t₀ 1]; norm_num
      rw [clusterPt_iff_nonempty] at hp
      have hev : {n : ℕ | |t₀| + 2 ≤ (n : ℝ)} ∈ (atTop : Filter ℕ) :=
        Filter.eventually_atTop.mpr ⟨Nat.ceil (|t₀| + 2), fun n hn =>
          (Nat.le_ceil _).trans (Nat.cast_le.mpr hn)⟩
      obtain ⟨q, hqO, n, hn, rfl⟩ := hp (hOo.mem_nhds ht₀O) (Filter.image_mem_map hev)
      have h1 : Gt (stoneCechUnit (x n)) = g (x n) := stoneCechExtend_stoneCechUnit hg_cont (x n)
      change (1 / 2 : ℝ) < (Gt (stoneCechUnit (x n)) : ℝ) at hqO
      rw [h1] at hqO
      have hge : 1 ≤ |x n - t₀| := by
        have htri : |x n| - |t₀| ≤ |x n - t₀| := abs_sub_abs_le_abs_sub (x n) t₀
        have h1 := hx_grow n
        have h2 : |t₀| + 2 ≤ (n : ℝ) := hn
        linarith
      have h0 := tentFun_eq_zero_of_ge zero_lt_one hge
      change (1 / 2 : ℝ) < tentFun t₀ 1 (x n) at hqO
      linarith
    have hHp : (H p : ℝ) = 1 := by
      have hcont : Continuous (fun q : StoneCech ℝ => (H q : ℝ)) :=
        continuous_subtypeVal.comp hHc
      have hcl :
          ClusterPt (H p : ℝ) (Filter.map (fun n => (H (stoneCechUnit (x n)) : ℝ)) atTop) := by
        have := hp.map hcont.continuousAt tendsto_map
        simpa only [comp_def, map_map] using this
      have hconst : (fun n => (H (stoneCechUnit (x n)) : ℝ)) = fun _ => 1 := funext fun n => by
        have h1 : H (stoneCechUnit (x n)) = h (x n) := stoneCechExtend_stoneCechUnit h.continuous _
        rw [h1]; exact hh1 n
      rw [hconst, Filter.map_const] at hcl
      exact eq_of_nhds_neBot (hcl.mono (pure_le_nhds 1))
    exact ⟨⟨p, hpR⟩, by change (1 / 2 : ℝ) < (H p : ℝ); rw [hHp]; norm_num⟩
  refine ⟨hGo, hGne, fun W ⟨N, hN⟩ p hpcl => ?_⟩
  have hHp_ge : (1 / 2 : ℝ) ≤ (H p.val : ℝ) := by
    have hcl_le : IsClosed {q : RStar | (1 / 2 : ℝ) ≤ (H q.val : ℝ)} :=
      isClosed_le continuous_const (continuous_subtypeVal.comp (hHc.comp continuous_subtypeVal))
    exact hcl_le.closure_subset_iff.mpr
      (fun q hq => le_of_lt (show (1 / 2 : ℝ) < (H q.val : ℝ) from hq)) hpcl
  change p.val ∈ closure W
  rw [mem_closure_iff]
  intro O hOo hpO
  let B : ℝ := ∑ n ∈ Finset.range N, (|x n| + 1)
  have hKcl : IsClosed (stoneCechUnit '' Icc (-B) B) :=
    (isCompact_Icc.image continuous_stoneCechUnit).isClosed
  have hpK : p.val ∉ stoneCechUnit '' Icc (-B) B := by
    rintro ⟨t, _, ht⟩; exact p.property ⟨t, ht⟩
  let O' : Set (StoneCech ℝ) :=
    O ∩ {q | (1 / 4 : ℝ) < (H q : ℝ)} ∩ (stoneCechUnit '' Icc (-B) B)ᶜ
  have hO'o : IsOpen O' :=
    (hOo.inter (isOpen_lt continuous_const (continuous_subtypeVal.comp hHc))).inter
      hKcl.isOpen_compl
  have hpO' : p.val ∈ O' := ⟨⟨hpO, show (1 / 4 : ℝ) < (H p.val : ℝ) by linarith⟩, hpK⟩
  obtain ⟨t, ⟨htO, htH⟩, htK⟩ := denseRange_stoneCechUnit.exists_mem_open hO'o ⟨p.val, hpO'⟩
  have hpos : 0 < (h t : ℝ) := by
    have h1 : H (stoneCechUnit t) = h t := stoneCechExtend_stoneCechUnit h.continuous t
    change (1 / 4 : ℝ) < (H (stoneCechUnit t) : ℝ) at htH
    rw [h1] at htH; linarith
  obtain ⟨n, htn⟩ := hh0 t hpos
  have hnN : N ≤ n := by
    by_contra hlt; push Not at hlt
    have htB : |t| ≤ B := by
      have hle_sum : |x n| + 1 ≤ B := Finset.single_le_sum (f := fun k => |x k| + 1)
        (fun k _ => by positivity) (Finset.mem_range.mpr hlt)
      have htri : |t| - |x n| ≤ |t - x n| := abs_sub_abs_le_abs_sub t (x n)
      have hεn := (hε n).2
      linarith
    exact htK ⟨t, abs_le.mp htB, rfl⟩
  exact ⟨stoneCechUnit t, htO, hN n hnN t htn⟩

private theorem rStar_no_isolated (U : Set RStar) (hUo : IsOpen U) (hUne : U.Nonempty) :
    ∃ V₁ V₂ : Set RStar, IsOpen V₁ ∧ IsOpen V₂ ∧ V₁.Nonempty ∧ V₂.Nonempty ∧
      Disjoint V₁ V₂ ∧ closure V₁ ⊆ U ∧ closure V₂ ⊆ U := by
  classical
  obtain ⟨p, hpU⟩ := hUne
  rw [isOpen_induced_iff] at hUo
  obtain ⟨W, hWo, hWpre⟩ := hUo
  have hpW : p.val ∈ W := by rw [← hWpre] at hpU; exact hpU
  obtain ⟨C, ⟨hCnhds, hCcl⟩, hCW⟩ := (closed_nhds_basis p.val).mem_iff.mp (hWo.mem_nhds hpW)
  let W₀ := interior C
  have hW₀o : IsOpen W₀ := isOpen_interior
  have hpW₀ : p.val ∈ W₀ := mem_interior_iff_mem_nhds.mpr hCnhds
  have hW₀cl : closure W₀ ⊆ W := (hCcl.closure_subset_iff.mpr interior_subset).trans hCW
  have hpick : ∀ m : ℝ, ∃ x : ℝ, ∃ ε : ℝ, m ≤ |x| ∧ 0 < ε ∧ ε ≤ 1 / 4 ∧
      ∀ t : ℝ, |t - x| < ε → stoneCechUnit t ∈ W₀ := fun m => by
    obtain ⟨x, hxm, hxW₀⟩ := rStar_open_unbounded hW₀o ⟨p.val, hpW₀, p.property⟩ m
    have hpre_o : IsOpen (stoneCechUnit ⁻¹' W₀) := hW₀o.preimage continuous_stoneCechUnit
    obtain ⟨r, hrpos, hrsub⟩ := Metric.isOpen_iff.mp hpre_o x hxW₀
    refine ⟨x, min (r / 2) (1 / 4), hxm, lt_min (half_pos hrpos) (by norm_num), min_le_right _ _,
      fun t ht => hrsub ?_⟩
    rw [Metric.mem_ball, Real.dist_eq]
    exact lt_of_lt_of_le ht ((min_le_left _ _).trans (by linarith))
  let seq : ℕ → ℝ × ℝ := Nat.rec
    (let x0 := Classical.choose (hpick 1)
     let ε0 := Classical.choose (Classical.choose_spec (hpick 1))
     (x0, ε0))
    (fun k prev =>
     let m := max ((k : ℝ) + 2) (|prev.1| + 2)
     let xk := Classical.choose (hpick m)
     let εk := Classical.choose (Classical.choose_spec (hpick m))
     (xk, εk))
  have hseq_ok : ∀ n : ℕ, (n : ℝ) + 1 ≤ |(seq n).1| ∧ 0 < (seq n).2 ∧ (seq n).2 ≤ 1 / 4 ∧
      (∀ t : ℝ, |t - (seq n).1| < (seq n).2 → stoneCechUnit t ∈ W₀) := by
    intro n; cases n with
    | zero =>
      have hsp := Classical.choose_spec (Classical.choose_spec (hpick 1))
      simpa only [CharP.cast_eq_zero, zero_add, one_div, exists_and_left, sup_le_iff, Nat.rec_zero,
          seq] using hsp
    | succ k =>
      have hsp := Classical.choose_spec (Classical.choose_spec
        (hpick (max ((k : ℝ) + 2) (|(seq k).1| + 2))))
      refine ⟨by have := (le_max_left ((k : ℝ) + 2) (|(seq k).1| + 2)).trans hsp.1
                 push_cast; linarith,
        hsp.2.1, hsp.2.2.1, hsp.2.2.2⟩
  have hseq_step : ∀ k : ℕ, |(seq k).1| + 2 ≤ |(seq (k + 1)).1| := fun k =>
    (le_max_right _ _).trans
      (Classical.choose_spec (Classical.choose_spec
        (hpick (max ((k : ℝ) + 2) (|(seq k).1| + 2))))).1
  have hseq_abs : ∀ m n : ℕ, m < n → |(seq m).1| + 2 ≤ |(seq n).1| := by
    intro m n hmn
    induction n with
    | zero => omega
    | succ k ih =>
      rcases eq_or_lt_of_le (Nat.lt_succ_iff.mp hmn) with rfl | hlt
      · exact hseq_step m
      · linarith [ih hlt, hseq_step k]
  have hseq_sep : ∀ m n : ℕ, m ≠ n → 2 ≤ |(seq m).1 - (seq n).1| := fun m n hne => by
    rcases lt_or_gt_of_ne hne with hlt | hgt
    · have := hseq_abs m n hlt
      have htri : |(seq n).1| - |(seq m).1| ≤ |(seq m).1 - (seq n).1| := by
        rw [abs_sub_comm]; exact abs_sub_abs_le_abs_sub _ _
      linarith
    · have := hseq_abs n m hgt
      have htri : |(seq m).1| - |(seq n).1| ≤ |(seq m).1 - (seq n).1| :=
        abs_sub_abs_le_abs_sub _ _
      linarith
  have hgrow₁ : ∀ k : ℕ, (k : ℝ) + 1 ≤ |(seq (2 * k)).1| := fun k => by
    have := (hseq_ok (2 * k)).1; push_cast at this ⊢; linarith
  have hgrow₂ : ∀ k : ℕ, (k : ℝ) + 1 ≤ |(seq (2 * k + 1)).1| := fun k => by
    have := (hseq_ok (2 * k + 1)).1; push_cast at this ⊢; linarith
  have hε₁ : ∀ k, 0 < (seq (2 * k)).2 ∧ (seq (2 * k)).2 ≤ 1 / 4 :=
    fun k => ⟨(hseq_ok (2 * k)).2.1, (hseq_ok (2 * k)).2.2.1⟩
  have hε₂ : ∀ k, 0 < (seq (2 * k + 1)).2 ∧ (seq (2 * k + 1)).2 ≤ 1 / 4 :=
    fun k => ⟨(hseq_ok (2 * k + 1)).2.1, (hseq_ok (2 * k + 1)).2.2.1⟩
  obtain ⟨h₁, hh₁1, hh₁0⟩ := exists_disjoint_tent_map (fun k => (seq (2 * k)).1)
    (fun k => (seq (2 * k)).2) hgrow₁
    (fun m n hne => by have := hseq_sep (2 * m) (2 * n) (by omega); linarith) hε₁
  obtain ⟨h₂, hh₂1, hh₂0⟩ := exists_disjoint_tent_map (fun k => (seq (2 * k + 1)).1)
    (fun k => (seq (2 * k + 1)).2) hgrow₂
    (fun m n hne => by have := hseq_sep (2 * m + 1) (2 * n + 1) (by omega); linarith) hε₂
  let H₁ : StoneCech ℝ → unitInterval := stoneCechExtend h₁.continuous
  let H₂ : StoneCech ℝ → unitInterval := stoneCechExtend h₂.continuous
  have hsum_le : ∀ q : StoneCech ℝ, (H₁ q : ℝ) + (H₂ q : ℝ) ≤ 1 := by
    have hcl : IsClosed {q : StoneCech ℝ | (H₁ q : ℝ) + (H₂ q : ℝ) ≤ 1} :=
      isClosed_le ((continuous_subtypeVal.comp (continuous_stoneCechExtend h₁.continuous)).add
        (continuous_subtypeVal.comp (continuous_stoneCechExtend h₂.continuous))) continuous_const
    have hsub : range (stoneCechUnit : ℝ → StoneCech ℝ) ⊆
        {q : StoneCech ℝ | (H₁ q : ℝ) + (H₂ q : ℝ) ≤ 1} := by
      rintro _ ⟨t, rfl⟩
      change (H₁ (stoneCechUnit t) : ℝ) + (H₂ (stoneCechUnit t) : ℝ) ≤ 1
      have h1e : H₁ (stoneCechUnit t) = h₁ t := stoneCechExtend_stoneCechUnit h₁.continuous t
      have h2e : H₂ (stoneCechUnit t) = h₂ t := stoneCechExtend_stoneCechUnit h₂.continuous t
      rw [h1e, h2e]
      by_cases h1 : 0 < (h₁ t : ℝ)
      · obtain ⟨k₁, hk₁⟩ := hh₁0 t h1
        have h2zero : (h₂ t : ℝ) = 0 := by
          by_contra h2ne
          have h2pos : 0 < (h₂ t : ℝ) := lt_of_le_of_ne (h₂ t).property.1 (Ne.symm h2ne)
          obtain ⟨k₂, hk₂⟩ := hh₂0 t h2pos
          have hsep := hseq_sep (2 * k₁) (2 * k₂ + 1) (by omega)
          have htri : |(seq (2 * k₁)).1 - (seq (2 * k₂ + 1)).1| ≤
              |t - (seq (2 * k₁)).1| + |t - (seq (2 * k₂ + 1)).1| := by
            have : (seq (2 * k₁)).1 - (seq (2 * k₂ + 1)).1 =
                (t - (seq (2 * k₂ + 1)).1) - (t - (seq (2 * k₁)).1) := by ring
            rw [this]
            calc |(t - (seq (2 * k₂ + 1)).1) - (t - (seq (2 * k₁)).1)|
                ≤ |t - (seq (2 * k₂ + 1)).1| + |t - (seq (2 * k₁)).1| := abs_sub _ _
              _ = |t - (seq (2 * k₁)).1| + |t - (seq (2 * k₂ + 1)).1| := add_comm _ _
          have ha := (hseq_ok (2 * k₁)).2.2.1; have hb := (hseq_ok (2 * k₂ + 1)).2.2.1
          linarith
        rw [h2zero, add_zero]; exact (h₁ t).property.2
      · have h1zero : (h₁ t : ℝ) = 0 := le_antisymm (not_lt.mp h1) (h₁ t).property.1
        rw [h1zero, zero_add]; exact (h₂ t).property.2
    exact fun q => hcl.closure_subset_iff.mpr hsub (denseRange_stoneCechUnit q)
  have hG₁ := rStar_tent_set _ _ hgrow₁ hε₁ h₁ hh₁1 hh₁0
  have hG₂ := rStar_tent_set _ _ hgrow₂ hε₂ h₂ hh₂1 hh₂0
  refine ⟨{p : RStar | (1 / 2 : ℝ) < (H₁ p.val : ℝ)},
    {p : RStar | (1 / 2 : ℝ) < (H₂ p.val : ℝ)}, hG₁.1, hG₂.1, hG₁.2.1, hG₂.2.1, ?_, ?_, ?_⟩
  · refine Set.disjoint_left.mpr fun q hq1 hq2 => ?_
    have h1 : (1 / 2 : ℝ) < (H₁ q.val : ℝ) := hq1
    have h2 : (1 / 2 : ℝ) < (H₂ q.val : ℝ) := hq2
    linarith [hsum_le q.val]
  · refine (hG₁.2.2 W₀ ⟨0, fun k _ t ht => (hseq_ok (2 * k)).2.2.2 t ht⟩).trans ?_
    rw [← hWpre]; exact preimage_mono hW₀cl
  · refine (hG₂.2.2 W₀ ⟨0, fun k _ t ht => (hseq_ok (2 * k + 1)).2.2.2 t ht⟩).trans ?_
    rw [← hWpre]; exact preimage_mono hW₀cl

private theorem rStar_omega_closed (U : ℕ → Set RStar)
    (hU : ∀ n, IsOpen (U n) ∧ (U n).Nonempty)
    (hUcl : ∀ n, closure (U (n + 1)) ⊆ U n) :
    ∃ V : Set RStar, IsOpen V ∧ V.Nonempty ∧ ∀ n, V ⊆ U n := by
  classical
  have : CompactSpace RStar := rStar_compact
  obtain ⟨p, hp⟩ := compact_inter_nonempty_of_closure_chain U (fun n => (hU n).2) hUcl
  have hopenW : ∀ n : ℕ, ∃ W : Set (StoneCech ℝ), IsOpen W ∧
      ((↑) : RStar → StoneCech ℝ) ⁻¹' W = U n := fun n => isOpen_induced_iff.mp (hU n).1
  choose W₀ hW₀o hW₀pre using hopenW
  have hpW₀ : ∀ n : ℕ, p.val ∈ W₀ n := fun n => by
    have := mem_iInter.mp hp n
    rw [← hW₀pre n] at this; exact this
  have hsh : ∀ O : Set (StoneCech ℝ), IsOpen O → p.val ∈ O →
      ∃ O' : Set (StoneCech ℝ), IsOpen O' ∧ p.val ∈ O' ∧ closure O' ⊆ O := fun O hOo hpO => by
    obtain ⟨C, ⟨hCnhds, hCcl⟩, hCO⟩ := (closed_nhds_basis p.val).mem_iff.mp (hOo.mem_nhds hpO)
    exact ⟨interior C, isOpen_interior, mem_interior_iff_mem_nhds.mpr hCnhds,
      (hCcl.closure_subset_iff.mpr interior_subset).trans hCO⟩
  let W : ℕ → Set (StoneCech ℝ) := Nat.rec
    (Classical.choose (hsh (W₀ 0) (hW₀o 0) (hpW₀ 0)))
    (fun k prev =>
      if h : IsOpen prev ∧ p.val ∈ prev then
        Classical.choose (hsh (prev ∩ W₀ (k + 1)) (h.1.inter (hW₀o (k + 1))) ⟨h.2, hpW₀ (k + 1)⟩)
      else ∅)
  have hW_ok : ∀ n : ℕ, IsOpen (W n) ∧ p.val ∈ W n ∧ closure (W n) ⊆ W₀ n := by
    intro n; induction n with
    | zero => exact Classical.choose_spec (hsh (W₀ 0) (hW₀o 0) (hpW₀ 0))
    | succ k ih =>
      have h : IsOpen (W k) ∧ p.val ∈ W k := ⟨ih.1, ih.2.1⟩
      have heq : W (k + 1) =
          Classical.choose (hsh (W k ∩ W₀ (k + 1)) (h.1.inter (hW₀o (k + 1)))
            ⟨h.2, hpW₀ (k + 1)⟩) := dite_eq_left h
      have hsp := Classical.choose_spec
        (hsh (W k ∩ W₀ (k + 1)) (h.1.inter (hW₀o (k + 1))) ⟨h.2, hpW₀ (k + 1)⟩)
      rw [heq]
      exact ⟨hsp.1, hsp.2.1, hsp.2.2.trans inter_subset_right⟩
  have hW_anti : Antitone W := antitone_nat_of_succ_le fun k => by
    have h : IsOpen (W k) ∧ p.val ∈ W k := ⟨(hW_ok k).1, (hW_ok k).2.1⟩
    have heq : W (k + 1) =
        Classical.choose (hsh (W k ∩ W₀ (k + 1)) (h.1.inter (hW₀o (k + 1)))
          ⟨h.2, hpW₀ (k + 1)⟩) := dite_eq_left h
    have hsp := Classical.choose_spec
      (hsh (W k ∩ W₀ (k + 1)) (h.1.inter (hW₀o (k + 1))) ⟨h.2, hpW₀ (k + 1)⟩)
    rw [heq]
    exact subset_closure.trans (hsp.2.2.trans inter_subset_left)
  have hpick : ∀ (n : ℕ) (m : ℝ), ∃ x : ℝ, ∃ ε : ℝ, m ≤ |x| ∧ 0 < ε ∧ ε ≤ 1 / 4 ∧
      ∀ t : ℝ, |t - x| < ε → stoneCechUnit t ∈ W n := fun n m => by
    obtain ⟨x, hxm, hxW⟩ := rStar_open_unbounded (hW_ok n).1 ⟨p.val, (hW_ok n).2.1, p.property⟩ m
    have hpre_o : IsOpen (stoneCechUnit ⁻¹' W n) := (hW_ok n).1.preimage continuous_stoneCechUnit
    obtain ⟨r, hrpos, hrsub⟩ := Metric.isOpen_iff.mp hpre_o x hxW
    refine ⟨x, min (r / 2) (1 / 4), hxm, lt_min (half_pos hrpos) (by norm_num), min_le_right _ _,
      fun t ht => hrsub ?_⟩
    rw [Metric.mem_ball, Real.dist_eq]
    exact lt_of_lt_of_le ht ((min_le_left _ _).trans (by linarith))
  let seq : ℕ → ℝ × ℝ := Nat.rec
    (let x0 := Classical.choose (hpick 0 1)
     let ε0 := Classical.choose (Classical.choose_spec (hpick 0 1))
     (x0, ε0))
    (fun k prev =>
     let m := max ((k : ℝ) + 2) (|prev.1| + 2)
     let xk := Classical.choose (hpick (k + 1) m)
     let εk := Classical.choose (Classical.choose_spec (hpick (k + 1) m))
     (xk, εk))
  have hseq_ok : ∀ n : ℕ, (n : ℝ) + 1 ≤ |(seq n).1| ∧ 0 < (seq n).2 ∧ (seq n).2 ≤ 1 / 4 ∧
      (∀ t : ℝ, |t - (seq n).1| < (seq n).2 → stoneCechUnit t ∈ W n) := by
    intro n; cases n with
    | zero =>
      have hsp := Classical.choose_spec (Classical.choose_spec (hpick 0 1))
      simpa only [CharP.cast_eq_zero, zero_add, one_div, exists_and_left, sup_le_iff, Nat.rec_zero,
          seq] using hsp
    | succ k =>
      have hsp := Classical.choose_spec (Classical.choose_spec
        (hpick (k + 1) (max ((k : ℝ) + 2) (|(seq k).1| + 2))))
      refine ⟨by have := (le_max_left ((k : ℝ) + 2) (|(seq k).1| + 2)).trans hsp.1
                 push_cast; linarith,
        hsp.2.1, hsp.2.2.1, hsp.2.2.2⟩
  have hseq_step : ∀ k : ℕ, |(seq k).1| + 2 ≤ |(seq (k + 1)).1| := fun k =>
    (le_max_right _ _).trans
      (Classical.choose_spec (Classical.choose_spec
        (hpick (k + 1) (max ((k : ℝ) + 2) (|(seq k).1| + 2))))).1
  have hseq_abs : ∀ m n : ℕ, m < n → |(seq m).1| + 2 ≤ |(seq n).1| := by
    intro m n hmn
    induction n with
    | zero => omega
    | succ k ih =>
      rcases eq_or_lt_of_le (Nat.lt_succ_iff.mp hmn) with rfl | hlt
      · exact hseq_step m
      · linarith [ih hlt, hseq_step k]
  have hseq_sep : ∀ m n : ℕ, m ≠ n → 1 ≤ |(seq m).1 - (seq n).1| := fun m n hne => by
    rcases lt_or_gt_of_ne hne with hlt | hgt
    · have := hseq_abs m n hlt
      have htri : |(seq n).1| - |(seq m).1| ≤ |(seq m).1 - (seq n).1| := by
        rw [abs_sub_comm]; exact abs_sub_abs_le_abs_sub _ _
      linarith
    · have := hseq_abs n m hgt
      have htri : |(seq m).1| - |(seq n).1| ≤ |(seq m).1 - (seq n).1| :=
        abs_sub_abs_le_abs_sub _ _
      linarith
  obtain ⟨h, hh1, hh0⟩ := exists_disjoint_tent_map (fun k => (seq k).1) (fun k => (seq k).2)
    (fun k => (hseq_ok k).1) hseq_sep (fun k => ⟨(hseq_ok k).2.1, (hseq_ok k).2.2.1⟩)
  have hG := rStar_tent_set (fun k => (seq k).1) (fun k => (seq k).2)
    (fun k => (hseq_ok k).1) (fun k => ⟨(hseq_ok k).2.1, (hseq_ok k).2.2.1⟩) h hh1 hh0
  refine ⟨_, hG.1, hG.2.1, fun n => ?_⟩
  have hclG : closure _ ⊆ ((↑) : RStar → StoneCech ℝ) ⁻¹' (closure (W n)) :=
    hG.2.2 (W n) ⟨n, fun m hmn t ht => hW_anti hmn ((hseq_ok m).2.2.2 t ht)⟩
  refine subset_closure.trans (hclG.trans ?_)
  rw [← hW₀pre n]
  exact preimage_mono (hW_ok n).2.2

private theorem hasGoodPiBase_betaRealRemainder : HasGoodPiBase RStar :=
  ⟨rStar_piBase, rStar_no_isolated, rStar_omega_closed⟩

private theorem betaNatRemainder_nonempty : Nonempty BetaNatRemainder :=
  let ⟨u, _⟩ := exists_free_ultrafilter_mem (A := univ) Set.infinite_univ
  ⟨u⟩

private theorem rStar_nonempty : Nonempty RStar := by
  obtain ⟨h, hh1, hh0⟩ := exists_disjoint_tent_map (fun n : ℕ => (n : ℝ) + 1) (fun _ => 1 / 4)
    (fun n => by rw [abs_of_nonneg (by positivity)])
    (fun m n hne => by
      have : (m : ℝ) + 1 - ((n : ℝ) + 1) = (m : ℝ) - n := by ring
      rw [this]
      rcases lt_or_gt_of_ne hne with hlt | hgt
      · have h1 : (m : ℝ) + 1 ≤ n := by exact_mod_cast hlt
        rw [abs_of_neg (by linarith)]; linarith
      · have h1 : (n : ℝ) + 1 ≤ m := by exact_mod_cast hgt
        rw [abs_of_pos (by linarith)]; linarith)
    (fun _ => ⟨by norm_num, le_rfl⟩)
  have hG := rStar_tent_set (fun n : ℕ => (n : ℝ) + 1) (fun _ => 1 / 4)
    (fun n => by rw [abs_of_nonneg (by positivity)]) (fun _ => ⟨by norm_num, le_rfl⟩) h hh1 hh0
  exact ⟨hG.2.1.some⟩

/-! ### Section 5: Public Theorems (Williams 1984 / Woods 1971 under CH) -/

/-- Under CH (`𝔠 = ℵ₁`), `ℕ* = βℕ \ ℕ` and `ℝ* = βℝ \ ℝ` are coabsolute (`TBE-OP-0196`,
Williams 1984). -/
public theorem pearlP01BetaNatAndBetaRealRemaindersCoabsolute_of_ch
    (hch : (𝔠 : Cardinal.{0}) = ℵ₁) :
    PearlTopologyProceedings1.PearlP01BetaNatAndBetaRealRemaindersCoabsolute := by
  have : CompactSpace BetaNatRemainder := betaNatRemainder_compact
  have : CompactSpace RStar := rStar_compact
  have : Nonempty BetaNatRemainder := betaNatRemainder_nonempty
  have : Nonempty RStar := rStar_nonempty
  exact areCoabsolute_of_goodPiBase_of_ch hch hasGoodPiBase_betaNatRemainder
    hasGoodPiBase_betaRealRemainder

/-- Under CH (`𝔠 = ℵ₁`), `ℕ*` and `ℕ* × ℕ*` are coabsolute (`TBE-OP-0197`, Williams 1984). -/
public theorem pearlP02BetaNatRemainderCoabsoluteWithSquare_of_ch
    (hch : (𝔠 : Cardinal.{0}) = ℵ₁) :
    PearlTopologyProceedings1.PearlP02BetaNatRemainderCoabsoluteWithSquare := by
  have : CompactSpace BetaNatRemainder := betaNatRemainder_compact
  have : Nonempty BetaNatRemainder := betaNatRemainder_nonempty
  exact areCoabsolute_of_goodPiBase_of_ch hch hasGoodPiBase_betaNatRemainder
    (hasGoodPiBase_prod hasGoodPiBase_betaNatRemainder hasGoodPiBase_betaNatRemainder)

/-- Under CH (`𝔠 = ℵ₁`), `ℝ*` and `ℝ* × ℝ*` are coabsolute (`TBE-OP-4273`, Williams 1984). -/
public theorem pearlP03BetaRealRemainderCoabsoluteWithSquare_of_ch
    (hch : (𝔠 : Cardinal.{0}) = ℵ₁) :
    PearlTopologyProceedings1.PearlP03BetaRealRemainderCoabsoluteWithSquare := by
  have : CompactSpace RStar := rStar_compact
  have : Nonempty RStar := rStar_nonempty
  exact areCoabsolute_of_goodPiBase_of_ch hch hasGoodPiBase_betaRealRemainder
    (hasGoodPiBase_prod hasGoodPiBase_betaRealRemainder hasGoodPiBase_betaRealRemainder)

end TopologyByExample.OpenProblems.Solutions.AgySetTheoryWave12E

end
end _Consolidated_001

-- Source: FortissimoRestrictionNotNormal.lean
section _Consolidated_002

/-!
# Teng's restriction space of a Fortissimo space is not normal

Let `I` be an uncountable set and `X = I ∪ {∞}` the Fortissimo space on it: the points of `I`
are isolated and the neighbourhoods of `∞` are the co-countable sets containing it. A real
function on `X` is continuous exactly when it is constant off a countable subset of `I`, with
that constant as its value at `∞`. So the restriction space `C_p(I | X)` of restrictions to `I`
of continuous functions on `X`, with the pointwise topology, is the subspace of `ℝ^I` of
functions that are constant off a countable set.

That subspace is not normal. Stone's argument for the non-normality of uncountable powers of the
discrete naturals adapts: the natural-valued functions whose fibres other than the one over `0`
(respectively `1`) have at most one point form two disjoint closed sets, and Stone's recursive
construction of a common point of any two of their neighbourhoods produces a function equal to
`1` off a countable set, which lies in the subspace.

Teng's question L41 in Pearl's list of problems from *Topology Proceedings*, catalogued as
`TBE-OP-3877`,
`TopologyByExample.OpenProblems.PearlTopologyProceedings1.PearlL41FortissimoRestrictionCpNormal`,
was answered negatively by Osipov and Reznichenko (Remark 6.9, with Example 6.8, of the paper
cited below); this file formalises a proof, by the adaptation of Stone's argument above.

## Main results

* `TopologyByExample.OpenProblems.Solutions.not_normalSpace_countablyConstant`: on an uncountable
  index set the space of countably constant real functions is not normal.
* `TopologyByExample.OpenProblems.Solutions.not_pearlL41FortissimoRestrictionCpNormal`: the
  catalogued statement is false.

## References

* A. V. Osipov and E. Reznichenko, *Lindelöf-type properties of spaces of Baire-one functions*,
  arXiv:2610.08206, Example 6.8 and Remark 6.9.

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public section

open Set Topology TopologicalSpace TopologyByExample.StoneProduct
  TopologyByExample.DiscreteNaturalsPower

namespace TopologyByExample.OpenProblems.Solutions

variable {ι : Type}

/-- The real functions on `ι` that are constant off a countable set, with the topology of
pointwise convergence. -/
abbrev CountablyConstant (ι : Type) := {f : ι → ℝ // ∃ c : ℝ, {i : ι | f i ≠ c}.Countable}

/-- The natural-valued functions `ι → ℝ` whose fibres have at most one point, except the fibre
over `k`. -/
def realExceptional (k : ℕ) : Set (ι → ℝ) :=
  {g | (∀ i, ∃ n : ℕ, g i = n) ∧ ∀ i j, g i = g j → g i ≠ (k : ℝ) → i = j}

/-- Natural numbers at distance less than `1 / 2` are equal. -/
private theorem dist_natCast_eq {n m : ℕ} (h : dist (n : ℝ) (m : ℝ) < 1 / 2) : n = m := by
  by_contra hne
  rw [Real.dist_eq, abs_lt] at h
  rcases Nat.lt_or_gt_of_ne hne with h1 | h1
  · have h2 : ((n + 1 : ℕ) : ℝ) ≤ (m : ℝ) := by exact_mod_cast h1
    push_cast at h2
    linarith [h.1, h.2]
  · have h2 : ((m + 1 : ℕ) : ℝ) ≤ (n : ℝ) := by exact_mod_cast h1
    push_cast at h2
    linarith [h.1, h.2]

/-- Each set `realExceptional k` is closed. -/
theorem isClosed_realExceptional (k : ℕ) : IsClosed (realExceptional (ι := ι) k) := by
  classical
  rw [← isOpen_compl_iff]
  refine isOpen_iff_forall_mem_open.2 fun g hg ↦ ?_
  by_cases hN : ∀ i, ∃ n : ℕ, g i = n
  · have hx : ¬ ∀ i j, g i = g j → g i ≠ (k : ℝ) → i = j := fun h ↦ hg ⟨hN, h⟩
    push Not at hx
    obtain ⟨i, j, hgij, hne, hij⟩ := hx
    obtain ⟨m, hm⟩ := hN i
    obtain ⟨m', hm'⟩ := hN j
    refine ⟨(fun h : ι → ℝ ↦ h i) ⁻¹' Metric.ball (g i) (1 / 2) ∩
      (fun h : ι → ℝ ↦ h j) ⁻¹' Metric.ball (g j) (1 / 2), ?_, ?_, ?_⟩
    · intro h hh hK
      obtain ⟨hi, hj⟩ := hh
      obtain ⟨hNh, hexh⟩ := hK
      have hi' : dist (h i) (g i) < 1 / 2 := hi
      have hj' : dist (h j) (g j) < 1 / 2 := hj
      have e1 : h i = g i := by
        obtain ⟨a, ha⟩ := hNh i
        rw [ha, hm] at hi'
        rw [ha, hm, dist_natCast_eq hi']
      have e2 : h j = g j := by
        obtain ⟨a, ha⟩ := hNh j
        rw [ha, hm'] at hj'
        rw [ha, hm', dist_natCast_eq hj']
      have hgh : h i = h j := by rw [e1, e2, hgij]
      have hne' : h i ≠ (k : ℝ) := by rw [e1]; exact hne
      exact hij (hexh i j hgh hne')
    · exact (Metric.isOpen_ball.preimage (continuous_apply i)).inter
        (Metric.isOpen_ball.preimage (continuous_apply j))
    · exact ⟨by norm_num [Metric.mem_ball], by norm_num [Metric.mem_ball]⟩
  · push Not at hN
    obtain ⟨i, hi⟩ := hN
    refine ⟨(fun h : ι → ℝ ↦ h i) ⁻¹' (Set.range ((↑) : ℕ → ℝ))ᶜ, ?_, ?_, ?_⟩
    · intro h hh hK
      obtain ⟨hNh, -⟩ := hK
      obtain ⟨n, hn⟩ := hNh i
      exact hh ⟨n, hn.symm⟩
    · exact (Nat.isClosedEmbedding_coe_real.isClosedMap.isClosed_range.isOpen_compl).preimage
        (continuous_apply i)
    · intro hmem
      obtain ⟨n, hn⟩ := hmem
      exact hi n hn.symm

/-- On an uncountable index set `realExceptional 0` and `realExceptional 1` are disjoint. -/
theorem disjoint_realExceptional (hι : ¬Countable ι) :
    Disjoint (realExceptional (ι := ι) 0) (realExceptional 1) := by
  classical
  rw [Set.disjoint_left]
  intro g h0 h1
  obtain ⟨hN0, ex0⟩ := h0
  obtain ⟨-, ex1⟩ := h1
  choose x hx using hN0
  apply hι
  have hinj : Function.Injective x := by
    intro i j hij
    have hg : g i = g j := by rw [hx i, hx j, hij]
    by_cases h0' : x i = 0
    · exact ex1 i j hg (by rw [hx i, h0']; norm_num)
    · exact ex0 i j hg (by rw [hx i]; exact_mod_cast h0')
  exact Function.Injective.countable hinj

/-- Natural-valued functions as real-valued ones. -/
def natCastFun (x : ι → ℕ) : ι → ℝ := fun i ↦ (x i : ℝ)

/-- The inclusion of `ι → ℕ` in `ι → ℝ` is continuous. -/
theorem continuous_natCastFun : Continuous (natCastFun (ι := ι)) :=
  continuous_pi fun i ↦ Nat.isClosedEmbedding_coe_real.continuous.comp (continuous_apply i)

/-- A function in `exceptional k` differs from `k` at countably many points. -/
theorem countable_ne_of_mem_exceptional {x : ι → ℕ} {k : ℕ} (hx : x ∈ exceptional k) :
    {i | x i ≠ k}.Countable := by
  classical
  have hinj : Function.Injective (fun a : {i | x i ≠ k} ↦ x a) := by
    rintro ⟨a, ha⟩ ⟨b, hb⟩ hab
    exact Subtype.ext (hx a b hab ha)
  exact Set.countable_coe_iff.mp hinj.countable

/-- The inclusion sends `exceptional k` into `realExceptional k`. -/
theorem natCastFun_mem_realExceptional {x : ι → ℕ} {k : ℕ} (hx : x ∈ exceptional k) :
    natCastFun x ∈ realExceptional (ι := ι) k :=
  ⟨fun i ↦ ⟨x i, rfl⟩, fun i j hij hne ↦
    hx i j (by simpa [natCastFun] using hij) (by simpa [natCastFun] using hne)⟩

/-- The image of a function in `exceptional k` is countably constant. -/
theorem exists_countable_natCastFun_ne {x : ι → ℕ} {k : ℕ} (hx : x ∈ exceptional k) :
    ∃ c : ℝ, {i : ι | natCastFun x i ≠ c}.Countable := by
  refine ⟨k, ?_⟩
  have h : {i : ι | natCastFun x i ≠ (k : ℝ)} = {i | x i ≠ k} := by
    ext i
    simp only [natCastFun, ne_eq, Nat.cast_inj, mem_ofPred_eq]
  rw [h]
  exact countable_ne_of_mem_exceptional hx

/-- Stone's intersection argument: open neighbourhoods of `exceptional 0` and `exceptional 1` in
`ι → ℕ` have a common point equal to `1` off a countable set. -/
theorem exists_mem_inter_countable_ne_one {W W' : Set (ι → ℕ)} (hW : IsOpen W)
    (hW' : IsOpen W') (hA : exceptional 0 ⊆ W) (hA' : exceptional 1 ⊆ W') :
    ∃ z ∈ W ∩ W', {i : ι | z i ≠ 1}.Countable := by
  classical
  have hex (p : Code ι) := exists_cylinder hW (hA (p.point_mem_exceptional 0))
  choose F hF using hex
  let next (p : Code ι) := (p.exists_extension (F p)).choose
  have hnext (p : Code ι) : p ≤ next p ∧ F p ⊆ (next p).support :=
    (p.exists_extension (F p)).choose_spec
  let c : ℕ → Code ι := Nat.rec Code.empty (fun _ p ↦ next p)
  have hc : Monotone c := monotone_nat_of_le_succ fun n ↦ (hnext (c n)).1
  have hFc (n : ℕ) : F (c n) ⊆ (c (n + 1)).support := (hnext (c n)).2
  let y := Code.limit c 1
  have hyV : y ∈ W' := hA' (Code.limit_mem_exceptional c hc 1)
  obtain ⟨G, hG⟩ := exists_cylinder hW' hyV
  obtain ⟨n, hn⟩ := Code.exists_support_bound c hc G
  let z : ι → ℕ := fun i ↦ if i ∈ F (c n) then (c n).point 0 i else y i
  refine ⟨z, ⟨hF (c n) ?_, hG ?_⟩, ?_⟩
  · rw [mem_cylinder_iff]
    intro i hi
    simp only [z, ite_eq_left hi]
  · rw [mem_cylinder_iff]
    intro i hi
    by_cases hiF : i ∈ F (c n)
    · have hic : i ∈ (c n).support := hn i hi ⟨n + 1, hFc n hiF⟩
      simp only [z, ite_eq_left hiF, Code.point_of_mem _ _ hic]
      exact (Code.limit_of_mem c hc 1 hic).symm
    · simp only [z, ite_eq_right hiF]
  · refine Set.Countable.mono ?_
      (Set.countable_iUnion fun m : ℕ ↦ (c m).support.countable_toSet)
    intro i hi
    have hi' : z i ≠ 1 := hi
    simp only [mem_iUnion, Finset.mem_coe]
    by_cases hiF : i ∈ F (c n)
    · exact ⟨n + 1, hFc n hiF⟩
    · have hzi : z i = y i := ite_eq_right hiF
      have hy : y i ≠ 1 := by rwa [hzi] at hi'
      by_contra hno
      exact hy (Code.limit_of_notMem c 1 hno)

/-- On an uncountable index set the space of countably constant functions is not normal. -/
theorem not_normalSpace_countablyConstant (hι : ¬Countable ι) :
    ¬ NormalSpace (CountablyConstant ι) := by
  classical
  intro hN
  have hA0 : IsClosed (Subtype.val ⁻¹' realExceptional 0 : Set (CountablyConstant ι)) :=
    (isClosed_realExceptional 0).preimage continuous_subtypeVal
  have hA1 : IsClosed (Subtype.val ⁻¹' realExceptional 1 : Set (CountablyConstant ι)) :=
    (isClosed_realExceptional 1).preimage continuous_subtypeVal
  have hdisj : Disjoint (Subtype.val ⁻¹' realExceptional 0 : Set (CountablyConstant ι))
      (Subtype.val ⁻¹' realExceptional 1) :=
    Disjoint.preimage Subtype.val (disjoint_realExceptional hι)
  obtain ⟨U, V, hU, hV, hAU, hAV, hUV⟩ := normal_separation hA0 hA1 hdisj
  obtain ⟨U', hU', rfl⟩ := isOpen_induced_iff.mp hU
  obtain ⟨V', hV', rfl⟩ := isOpen_induced_iff.mp hV
  have hAUe : exceptional 0 ⊆ natCastFun ⁻¹' U' := fun x hx ↦
    hAU (show (⟨natCastFun x, exists_countable_natCastFun_ne hx⟩ : CountablyConstant ι) ∈
      Subtype.val ⁻¹' realExceptional 0 from natCastFun_mem_realExceptional hx)
  have hAVe : exceptional 1 ⊆ natCastFun ⁻¹' V' := fun x hx ↦
    hAV (show (⟨natCastFun x, exists_countable_natCastFun_ne hx⟩ : CountablyConstant ι) ∈
      Subtype.val ⁻¹' realExceptional 1 from natCastFun_mem_realExceptional hx)
  obtain ⟨z, ⟨hzU, hzV⟩, hzc⟩ :=
    exists_mem_inter_countable_ne_one (hU'.preimage continuous_natCastFun)
      (hV'.preimage continuous_natCastFun) hAUe hAVe
  let e : CountablyConstant ι := ⟨natCastFun z, ⟨((1 : ℕ) : ℝ), by
    have h : {i : ι | natCastFun z i ≠ ((1 : ℕ) : ℝ)} = {i | z i ≠ 1} := by
      ext i
      simp only [natCastFun, Nat.cast_one, ne_eq, Nat.cast_eq_one, mem_ofPred_eq]
    rw [h]
    exact hzc⟩⟩
  exact Set.disjoint_left.mp hUV (show e ∈ Subtype.val ⁻¹' U' from hzU)
    (show e ∈ Subtype.val ⁻¹' V' from hzV)

/-- `TBE-OP-3877` is false: for the uncountable set `ℝ` the restriction space is not normal. -/
theorem not_pearlL41FortissimoRestrictionCpNormal :
    ¬ PearlTopologyProceedings1.PearlL41FortissimoRestrictionCpNormal := fun h ↦
  have hR : ¬ Countable ℝ := fun hc ↦ Cardinal.not_countable_real (countable_univ_iff.mpr hc)
  not_normalSpace_countablyConstant hR (h ℝ hR)

end TopologyByExample.OpenProblems.Solutions

end
end _Consolidated_002

-- Source: NeutralPointPicking.lean
section _Consolidated_003

/-!
# A countable Hausdorff space with a neutral point-picking game

The space and its properties are in `TopologyByExample.Theorems.GameNeutral`; this file applies the
result to the catalogue statement.

This file was written by Codex (OpenAI GPT-6.3 Astra) under the direction of Evgenii Pavlov.
-/

namespace TopologyByExample.OpenProblems.Solutions.NeutralPointPicking

/-- TBE-OP-0624. In ZFC neither player has a winning strategy on this space. -/
public theorem op0624 : PearlTopologyProceedings1.PearlY01NeutralPointPickingGameZfc :=
  BranchGame.exists_neutral_space

end TopologyByExample.OpenProblems.Solutions.NeutralPointPicking

end _Consolidated_003

-- Source: SemiKelleyMaps.lean
section _Consolidated_004

/-!
# Monotone and open images of semi-Kelley continua

J. J. Charatonik and W. J. Charatonik asked whether these maps preserve the semi-Kelley
property in Problem G38 of Pearl, *Problems from Topology Proceedings*, p. 34.
L. Fernández and I. Puga answered both questions affirmatively in *On semi-Kelley continua*,
Houston J. Math. 45 (2019), 307–315. A. Illanes, *Semi-Kelley continua*, Colloq. Math. 163
(2021), 53–69, gives an endpoint characterization and a more general preservation theorem.

For a continuum irreducible between two points, at least one of two prescribed sequences
converging to the endpoints must admit approximating continua. A failure yields incomparable
maximal limits by compactness of the hyperspace. Conversely, given incomparable maximal
limits, join one point from each difference by an irreducible continuum. A successful
approximation through either endpoint would enlarge the corresponding maximal limit.

For monotone maps the full inverse image of the target continuum is connected. For open
maps each component of the inverse image maps onto the continuum, and openness gives lifts
near specified endpoints. In either case an irreducible continuum in the domain projects
onto the irreducible continuum in the range, transferring the endpoint property.

This file was written by Codex (OpenAI, GPT-6) under the direction of Evgenii Pavlov.
-/

public section

open Topology TopologicalSpace Function Filter Set Metric

namespace TopologyByExample.OpenProblems.Solutions.SemiKelley

variable {X Y : Type} [MetricSpace X] [CompactSpace X]
private abbrev NC (X : Type) [TopologicalSpace X] := NonemptyCompacts X
private abbrev C (X : Type) [TopologicalSpace X] := {K : NC X // IsConnected (K : Set X)}

omit [CompactSpace X] in
private theorem isClosed_connected : IsClosed {K : NC X | IsConnected (K : Set X)} := by
  rw [← isOpen_compl_iff, isOpen_iff_mem_nhds]
  intro K hK
  have hn : ¬IsPreconnected (K : Set X) := fun h ↦ hK ⟨K.nonempty, h⟩
  rw [isPreconnected_closed_iff] at hn
  push Not at hn
  obtain ⟨A, B, hA, hB, hm, ha, hb, hab⟩ := hn
  have hdis : Disjoint ((K : Set X) ∩ A) ((K : Set X) ∩ B) := by
    apply disjoint_left.2
    exact fun x ⟨hx, hxA⟩ ⟨_, hxB⟩ ↦ (eq_empty_iff_forall_notMem.1 hab x) ⟨hx, hxA, hxB⟩
  obtain ⟨U, V, hU, hV, hu, hv, hd⟩ := normal_separation (K.isCompact.isClosed.inter hA)
    (K.isCompact.isClosed.inter hB) hdis
  have hsub : (K : Set X) ⊆ U ∪ V := fun x hx ↦
    (hm hx).elim (fun ha ↦ Or.inl (hu ⟨hx, ha⟩)) (fun hb ↦ Or.inr (hv ⟨hx, hb⟩))
  obtain ⟨a, ha1, ha2⟩ := ha
  obtain ⟨b, hb1, hb2⟩ := hb
  filter_upwards [(NonemptyCompacts.isOpen_subsets_of_isOpen (hU.union hV)).mem_nhds hsub,
    (NonemptyCompacts.isOpen_inter_nonempty_of_isOpen hU).mem_nhds
      (x := K) ⟨a, ha1, hu ⟨ha1, ha2⟩⟩,
    (NonemptyCompacts.isOpen_inter_nonempty_of_isOpen hV).mem_nhds
      (x := K) ⟨b, hb1, hv ⟨hb1, hb2⟩⟩] with L hL hU' hV'
  intro hc
  obtain ⟨z, _, hz⟩ := hc.2 U V hU hV hL hU' hV'
  exact hd.notMem_of_mem_left hz.1 hz.2

private instance : CompactSpace (C X) := isCompact_iff_compactSpace.1 isClosed_connected.isCompact

private def toCat (K : C X) : SubcontinuumHyperspace X :=
  ⟨⟨K.val, K.val.isCompact.isClosed, K.val.nonempty⟩, K.property⟩

private def fromCat (K : SubcontinuumHyperspace X) : C X :=
  ⟨⟨⟨K.val.val, K.val.property.1.isCompact⟩, K.val.property.2⟩, K.property⟩

omit [CompactSpace X] in
private theorem cont_toCat : Continuous (toCat (X := X)) := by
  apply continuous_induced_rng.2
  apply continuous_generateFrom_iff.2
  rintro _ (⟨U, hU, rfl⟩ | ⟨U, hU, rfl⟩)
  · exact (NonemptyCompacts.isOpen_subsets_of_isOpen hU).preimage continuous_subtypeVal
  · exact (NonemptyCompacts.isOpen_inter_nonempty_of_isOpen hU).preimage continuous_subtypeVal

private theorem cont_fromCat : Continuous (fromCat (X := X)) := by
  apply continuous_induced_rng.2
  let _ := TopologicalSpace.vietoris X
  apply NonemptyCompacts.isEmbedding_coe.continuous_iff.2
  apply continuous_generateFrom_iff.2
  rintro _ (⟨U, hU, rfl⟩ | ⟨U, hU, rfl⟩)
  · have : IsOpen {k : VietorisHyperspace X | k.val ⊆ U} :=
      TopologicalSpace.GenerateOpen.basic _ (Or.inl ⟨U, hU, rfl⟩)
    exact this.preimage continuous_subtypeVal
  · have : IsOpen {k : VietorisHyperspace X | (k.val ∩ U).Nonempty} :=
      TopologicalSpace.GenerateOpen.basic _ (Or.inr ⟨U, hU, rfl⟩)
    exact this.preimage continuous_subtypeVal

private def homeo : C X ≃ₜ SubcontinuumHyperspace X where
  toFun := toCat
  invFun := fromCat
  left_inv := fun _ ↦ rfl
  right_inv := fun _ ↦ rfl
  continuous_toFun := cont_toCat
  continuous_invFun := cont_fromCat

/-- Every element of a compact set in a poset with closed upper cones lies below a maximal one. -/
private theorem compact_max {P : Type} [PartialOrder P] [TopologicalSpace P] [ClosedIciTopology P]
    {S : Set P} (hc : IsCompact S) {x : P} (hx : x ∈ S) : ∃ y, x ≤ y ∧ Maximal (· ∈ S) y := by
  classical
  apply zorn_le_nonempty₀ S _ x hx
  intro c hcs hch z hz
  let A (p : c) := Ici p.val
  obtain ⟨ub, hubs, h⟩ := hc.inter_iInter_nonempty A (fun _ ↦ isClosed_Ici) (by
    intro J
    have aux : ∃ w ∈ c, ∀ p ∈ J, p.val ≤ w := by
      induction J using Finset.induction_on with
      | empty => exact ⟨z, hz, by simp only [Finset.notMem_empty, IsEmpty.forall_iff, implies_true]⟩
      | @insert i J _ ih =>
        obtain ⟨v, hv, hv'⟩ := ih
        obtain ⟨w, hw, h1, h2⟩ := hch.directedOn i.val i.property v hv
        exact ⟨w, hw, fun p hp ↦ (Finset.mem_insert.1 hp).elim
          (fun e ↦ e ▸ h1) (fun hl ↦ (hv' p hl).trans h2)⟩
    obtain ⟨w, hw, hw'⟩ := aux
    exact ⟨w, hcs hw, mem_iInter₂.2 hw'⟩)
  exact ⟨ub, hubs, fun z hz ↦ mem_iInter.1 h ⟨z, hz⟩⟩

private abbrev underlying (k : C X) : Set X := k.val
private abbrev incl (k l : C X) : Prop := k.val ≤ l.val
private abbrev MaxLimit (K M : C X) : Prop :=
  incl M K ∧ ∃ s : ℕ → C X, Tendsto s atTop (𝓝 M) ∧
    ∀ s' : ℕ → C X, ∀ M' : C X, (∀ n, incl (s n) (s' n)) →
      Tendsto s' atTop (𝓝 M') → incl M' K → M' = M
private abbrev Semi (X : Type) [MetricSpace X] := ∀ K M N : C X,
  MaxLimit K M → MaxLimit K N → incl M N ∨ incl N M

private theorem semicat (hm : IsMetricContinuum X) :
    PearlTopologyProceedings1.IsSemiKelleyContinuum X ↔ Semi X := by
  let e := homeo (X := X)
  have cv (s : ℕ → C X) (M : C X) : Tendsto (e ∘ s) atTop (𝓝 (e M)) ↔ Tendsto s atTop (𝓝 M) :=
    e.isEmbedding.tendsto_nhds_iff.symm
  have cv' (s : ℕ → SubcontinuumHyperspace X) (M : SubcontinuumHyperspace X) :
      Tendsto (e.symm ∘ s) atTop (𝓝 (e.symm M)) ↔ Tendsto s atTop (𝓝 M) :=
    e.symm.isEmbedding.tendsto_nhds_iff.symm
  let Q (K M : SubcontinuumHyperspace X) := (M.val.val ⊆ K.val.val ∧
    ∃ s : ℕ → SubcontinuumHyperspace X, Tendsto s atTop (𝓝 M)) ∧
    ∃ s : ℕ → SubcontinuumHyperspace X, Tendsto s atTop (𝓝 M) ∧
    ∀ s' : ℕ → SubcontinuumHyperspace X, ∀ M' : SubcontinuumHyperspace X,
      (∀ n, (s n).val.val ⊆ (s' n).val.val) → Tendsto s' atTop (𝓝 M') →
        M'.val.val ⊆ K.val.val → M' = M
  have equiv (K M : C X) : Q (e K) (e M) ↔ MaxLimit K M := by
    constructor
    · rintro ⟨⟨hMK, -⟩, s, hs, hm⟩
      refine ⟨hMK, e.symm ∘ s, (cv' ..).2 hs, fun t L ht hL hLK ↦ e.injective ?_⟩
      exact hm (e ∘ t) (e L) ht ((cv ..).2 hL) hLK
    · rintro ⟨hMK, s, hs, hm⟩
      refine ⟨⟨hMK, e ∘ s, (cv ..).2 hs⟩, e ∘ s, (cv ..).2 hs, fun t L ht hL hLK ↦ ?_⟩
      exact e.symm.injective (hm (e.symm ∘ t) (e.symm L) ht ((cv' ..).2 hL) hLK)
  exact ⟨fun h K M N hM hN ↦ h.2 (e K) (e M) (e N) ((equiv ..).2 hM) ((equiv ..).2 hN),
    fun h ↦ ⟨hm, fun K M N hM hN ↦ h (e.symm K) (e.symm M) (e.symm N)
      ((equiv ..).1 hM) ((equiv ..).1 hN)⟩⟩

private def single (p : X) : C X := ⟨{p}, isConnected_singleton⟩
omit [CompactSpace X] in
private theorem csingle : Continuous (single (X := X)) :=
  NonemptyCompacts.continuous_singleton.subtype_mk _

omit [CompactSpace X] in
private theorem cmem : IsClosed {p : X × C X | p.1 ∈ underlying p.2} :=
  NonemptyCompacts.isClosed_setOfPred_mem.preimage
    (continuous_fst.prodMk (continuous_subtypeVal.comp continuous_snd))

omit [CompactSpace X] in
private theorem cincl : IsClosed {p : C X × C X | incl p.1 p.2} :=
  isClosed_le (continuous_subtypeVal.comp continuous_fst)
    (continuous_subtypeVal.comp continuous_snd)

/-- Cluster limits of continua meeting arbitrarily late terms of a given sequence. -/
private def acc (a : ℕ → X) : Set (C X) :=
  ⋂ N : ℕ, closure {A | ∃ n ≥ N, a n ∈ underlying A}

omit [CompactSpace X] in
private theorem acc_iff (a : ℕ → X) (M : C X) :
    M ∈ acc a ↔ ∃ (s : ℕ → C X) (k : ℕ → ℕ), (∀ n, n ≤ k n ∧ a (k n) ∈ underlying (s n)) ∧
      Tendsto s atTop (𝓝 M) := by
  constructor
  · intro h
    obtain ⟨ε, -, hε, he⟩ := exists_seq_strictAnti_tendsto' (zero_lt_one : (0 : ℝ) < 1)
    have H n := Metric.mem_closure_iff.1 (mem_iInter.1 h n) (ε n) (hε n).1
    choose s hs hd using H
    choose k hk ha using hs
    exact ⟨s, k, fun n ↦ ⟨hk n, ha n⟩, Metric.tendsto_nhds.2 fun r hr ↦ by
      filter_upwards [he (gt_mem_nhds hr)] with n hn using
        (dist_comm M (s n) ▸ hd n).trans hn⟩
  · rintro ⟨s, k, hm, hs⟩
    apply mem_iInter.2
    intro N
    apply mem_closure_of_tendsto hs
    filter_upwards [eventually_ge_atTop N] with n hn using ⟨_, hn.trans (hm n).1, (hm n).2⟩

/-- Extend the limiting singleton to a maximal limit while retaining contact with the sequence. -/
private theorem maximal (K : C X) (p : X) (hp : p ∈ underlying K)
    (a : ℕ → X) (ha : Tendsto a atTop (𝓝 p)) : ∃ M : C X,
    MaxLimit K M ∧ p ∈ underlying M ∧ M ∈ acc a := by
  let S := {L : NC X | IsConnected (L : Set X) ∧ L ≤ K.val ∧
    ∃ h : IsConnected (L : Set X), (⟨L, h⟩ : C X) ∈ acc a}
  have accC : IsClosed (acc a) := isClosed_iInter fun _ ↦ isClosed_closure
  have clo : IsClosed S := by
    have h : S = Subtype.val '' ((acc a) ∩ {L : C X | L.val ≤ K.val}) := by
      ext x
      constructor
      · rintro ⟨hx, hk, h, hacc⟩
        exact ⟨⟨x, hx⟩, ⟨hacc, hk⟩, rfl⟩
      · rintro ⟨⟨_, hx⟩, ⟨hacc, hk⟩, rfl⟩
        exact ⟨hx, hk, hx, hacc⟩
    rw [h]
    exact (isClosed_connected.isClosedEmbedding_subtypeVal.isClosedMap _)
      (accC.inter (isClosed_le continuous_subtypeVal continuous_const))
  have h0 : (single p).val ∈ S := ⟨isConnected_singleton, singleton_subset_iff.2 hp,
    isConnected_singleton, (acc_iff ..).2 ⟨single ∘ a, id, fun n ↦ ⟨le_rfl, rfl⟩,
      csingle.continuousAt.tendsto.comp ha⟩⟩
  obtain ⟨m, hle, hm⟩ := compact_max clo.isCompact h0
  obtain ⟨_, hk, hmconn, hacc⟩ := hm.1
  let M : C X := ⟨m, hmconn⟩
  obtain ⟨s, k, hk', hs⟩ := (acc_iff a M).1 hacc
  refine ⟨M, ⟨hk, s, hs, fun s' M' hs' hM' hK ↦ ?_⟩, hle rfl, hacc⟩
  have hm' : M' ∈ acc a := (acc_iff ..).2 ⟨s', k, fun n ↦ ⟨(hk' n).1, hs' n (hk' n).2⟩, hM'⟩
  have le : incl M M' := cincl.mem_of_tendsto (hs.prodMk_nhds hM') (.of_forall hs')
  exact Subtype.ext ((hm.2 ⟨M'.property, hK, M'.property, hm'⟩ le).antisymm le)

private abbrev Irred (K : C X) (p q : X) :=
  p ∈ underlying K ∧ q ∈ underlying K ∧
    ∀ L : C X, incl L K → p ∈ underlying L → q ∈ underlying L → L = K

private theorem irred_sub (K : C X) {p q : X} (hp : p ∈ underlying K) (hq : q ∈ underlying K) :
    ∃ J : C X, incl J K ∧ Irred J p q := by
  let S : Set (NC X) :=
    {L | IsConnected (L : Set X) ∧ L ≤ K.val ∧ p ∈ (L : Set X) ∧ q ∈ (L : Set X)}
  have memc (x : X) : IsClosed {L : NC X | x ∈ (L : Set X)} :=
    NonemptyCompacts.isClosed_setOfPred_mem.preimage (continuous_const.prodMk continuous_id)
  have clo : IsClosed S := isClosed_connected.inter (isClosed_Iic.inter ((memc p).inter (memc q)))
  obtain ⟨l, hl, hm⟩ := @compact_max (NC X)ᵒᵈ _ _ _ S clo.isCompact K.val
    ⟨K.property, le_rfl, hp, hq⟩
  let J : C X := ⟨l, hm.1.1⟩
  refine ⟨J, hl, hm.1.2.2.1, hm.1.2.2.2, fun L hL hpL hqL ↦ ?_⟩
  have hL' : L.val ∈ S := ⟨L.property, hL.trans hl, hpL, hqL⟩
  exact Subtype.ext (le_antisymm hL (hm.2 hL' hL))

private abbrev Approx (a : ℕ → X) (J : C X) :=
  ∃ s : ℕ → C X, (∀ n, a n ∈ underlying (s n)) ∧ Tendsto s atTop (𝓝 J)
private abbrev Bad (a : ℕ → X) (J : C X) :=
  ∃ r > 0, ∀ n (L : C X), a n ∈ underlying L → r ≤ dist L J

/-- Failed approximation gives a subsequence uniformly separated from the target continuum. -/
private theorem not_approx {a : ℕ → X} {J : C X} (h : ¬ Approx a J) :
    ∃ k : ℕ → ℕ, Tendsto k atTop atTop ∧ Bad (a ∘ k) J := by
  have opt (n : ℕ) : ∃ L : C X, a n ∈ underlying L ∧
      ∀ M : C X, a n ∈ underlying M → dist L J ≤ dist M J := by
    let F := {L : C X | a n ∈ underlying L}
    have hc : IsClosed F := cmem.preimage (continuous_const.prodMk continuous_id)
    exact hc.isCompact.exists_isMinOn ⟨single (a n), rfl⟩
      (continuous_id.dist continuous_const).continuousOn
  choose s hs hmin using opt
  have hn : ¬ Tendsto s atTop (𝓝 J) := fun ht ↦ h ⟨s, hs, ht⟩
  rw [Metric.tendsto_atTop] at hn
  push Not at hn
  obtain ⟨r, hr, hbad⟩ := hn
  choose k hk hdist using hbad
  exact ⟨k, tendsto_atTop.2 fun N ↦ (eventually_ge_atTop N).mono fun n h ↦ h.trans (hk n),
    r, hr, fun n L hL ↦ (hdist n).trans (hmin _ _ hL)⟩

omit [CompactSpace X] in
private theorem bad_excludes {a : ℕ → X} {J M : C X} (hb : Bad a J) (hm : M ∈ acc a) :
    M ≠ J := by
  rintro rfl
  obtain ⟨r, hr, hb⟩ := hb
  obtain ⟨s, k, hh, hs⟩ := (acc_iff ..).1 hm
  obtain ⟨n, hn⟩ := (Metric.tendsto_nhds.1 hs r hr).exists
  exact hn.not_ge (hb _ _ (hh n).2)

private theorem semi_not_both_bad (h : Semi X) {p q : X} {J : C X} (hJ : Irred J p q)
    {a b : ℕ → X} (ha : Tendsto a atTop (𝓝 p)) (hb : Tendsto b atTop (𝓝 q))
    (hA : Bad a J) (hB : Bad b J) : False := by
  obtain ⟨M, hm, hp, hm'⟩ := maximal J p hJ.1 a ha
  obtain ⟨N, hn, hq, hn'⟩ := maximal J q hJ.2.1 b hb
  rcases h J M N hm hn with h | h
  · exact bad_excludes hB hn' (hJ.2.2 N hn.1 (h hp) hq)
  · exact bad_excludes hA hm' (hJ.2.2 M hm.1 hp (h hq))

private theorem semi_approx (h : Semi X) {p q : X} {J : C X} (hJ : Irred J p q)
    {a b : ℕ → X} (ha : Tendsto a atTop (𝓝 p)) (hb : Tendsto b atTop (𝓝 q)) :
    Approx a J ∨ Approx b J := by
  by_contra hn
  obtain ⟨h1, h2⟩ := not_or.1 hn
  obtain ⟨k, hk, hk'⟩ := not_approx h1
  obtain ⟨l, hl, hl'⟩ := not_approx h2
  exact semi_not_both_bad h hJ (ha.comp hk) (hb.comp hl) hk' hl'

omit [CompactSpace X] in
private theorem points_tendsto {M : C X} {s : ℕ → C X} (hs : Tendsto s atTop (𝓝 M))
    {p : X} (hp : p ∈ underlying M) :
    ∃ a : ℕ → X, (∀ n, a n ∈ underlying (s n)) ∧ Tendsto a atTop (𝓝 p) := by
  choose a ha hd using fun n ↦ (s n).val.isCompact.exists_infDist_eq_dist (s n).val.nonempty p
  refine ⟨a, ha, Metric.tendsto_nhds.2 fun r hr ↦ ?_⟩
  filter_upwards [Metric.tendsto_nhds.1 hs r hr] with n hn
  rw [dist_comm, ← hd]
  have h := infDist_le_hausdorffDist_of_mem hp
    (show hausdorffEDist (underlying M) (underlying (s n)) ≠ ⊤ from edist_ne_top M.val (s n).val)
  exact h.trans_lt (by change dist M (s n) < r; rwa [dist_comm])

private def unionC (M J : C X) (h : (underlying M ∩ underlying J).Nonempty) : C X :=
  ⟨M.val ⊔ J.val, M.property.union h J.property⟩

private theorem maximal_no_approx {K M J : C X} {p q : X} (hm : MaxLimit K M)
    (hp : p ∈ underlying M) (hpJ : p ∈ underlying J) (hq : q ∈ underlying J)
    (hqm : q ∉ underlying M) (hj : incl J K) :
    ∃ a : ℕ → X, Tendsto a atTop (𝓝 p) ∧ Bad a J := by
  obtain ⟨hMK, s, hs, hm⟩ := hm
  obtain ⟨a, ha, hat⟩ := points_tendsto hs hp
  have hbad : ¬ Approx a J := by
    rintro ⟨t, ht, htt⟩
    let u n := unionC (s n) (t n) ⟨a n, ha n, ht n⟩
    let V := unionC M J ⟨p, hp, hpJ⟩
    have hs1 : Tendsto (fun n ↦ (s n).val) atTop (𝓝 M.val) :=
      continuous_subtypeVal.continuousAt.tendsto.comp hs
    have ht1 : Tendsto (fun n ↦ (t n).val) atTop (𝓝 J.val) :=
      continuous_subtypeVal.continuousAt.tendsto.comp htt
    have hu : Tendsto u atTop (𝓝 V) := tendsto_subtype_rng.2
      (continuous_sup.continuousAt.tendsto.comp (hs1.prodMk_nhds ht1))
    have he : V = M := hm u V (fun _ ↦ le_sup_left) hu (sup_le hMK hj)
    exact hqm (he ▸ (show q ∈ underlying V from Or.inr hq))
  obtain ⟨k, hk, hb⟩ := not_approx hbad
  exact ⟨a ∘ k, hat.comp hk, hb⟩

private theorem failure {X : Type} [MetricSpace X] [CompactSpace X] (h : ¬ Semi X) :
    ∃ (J : C X) (p q : X) (a b : ℕ → X), Irred J p q ∧
    Tendsto a atTop (𝓝 p) ∧ Tendsto b atTop (𝓝 q) ∧ Bad a J ∧ Bad b J := by
  unfold Semi at h
  push Not at h
  obtain ⟨K, M, N, hm, hn, hmn, hnm⟩ := h
  obtain ⟨p, hp, hpn⟩ := Set.not_subset.1 hmn
  obtain ⟨q, hq, hqm⟩ := Set.not_subset.1 hnm
  obtain ⟨J, hj, hJ⟩ := irred_sub K (hm.1 hp) (hn.1 hq)
  obtain ⟨a, ha, hab⟩ := maximal_no_approx hm hp hJ.1 hJ.2.1 hqm hj
  obtain ⟨b, hb, hbb⟩ := maximal_no_approx hn hq hJ.2.1 hJ.1 hpn hj
  exact ⟨J, p, q, a, b, hJ, ha, hb, hab, hbb⟩

variable [MetricSpace Y] [CompactSpace Y] {f : X → Y}

private def mapC (hf : Continuous f) (L : C X) : C Y :=
  ⟨L.val.map f hf, L.property.image f hf.continuousOn⟩

omit [CompactSpace X] [CompactSpace Y] in
private theorem cmap (hf : Continuous f) : Continuous (mapC hf) :=
  (hf.nonemptyCompacts_map.comp continuous_subtypeVal).subtype_mk _

omit [CompactSpace Y] in
private theorem lift_contra (hf : Continuous f) (h : Semi X) {J : C Y} {H : C X} {p q : X}
    (hp : p ∈ underlying H) (hq : q ∈ underlying H) (hH : MapsTo f (underlying H) (underlying J))
    (hJ : Irred J (f p) (f q)) {a b : ℕ → X} (ha : Tendsto a atTop (𝓝 p))
    (hb : Tendsto b atTop (𝓝 q)) (hab : Bad (f ∘ a) J) (hbb : Bad (f ∘ b) J) : False := by
  obtain ⟨L, hle, hir⟩ := irred_sub H hp hq
  have eq : mapC hf L = J := hJ.2.2 _ (image_subset_iff.2 (fun _ hx ↦ hH (hle hx)))
    ⟨p, hir.1, rfl⟩ ⟨q, hir.2.1, rfl⟩
  have forb (s : ℕ → X) (hbad : Bad (f ∘ s) J) (happ : Approx s L) : False := by
    obtain ⟨t, ht, htt⟩ := happ
    have ht' : Tendsto (mapC hf ∘ t) atTop (𝓝 J) := eq ▸ (cmap hf).continuousAt.tendsto.comp htt
    obtain ⟨r, hr, hd⟩ := hbad
    obtain ⟨n, hn⟩ := (Metric.tendsto_nhds.1 ht' r hr).exists
    exact hn.not_ge (hd n _ ⟨s n, ht n, rfl⟩)
  exact (semi_approx h hir ha hb).elim (forb a hab) (forb b hbb)

omit [CompactSpace Y] in
private theorem lift_compact (hf : Continuous f) (hs : Surjective f) {J : C Y}
    {u : ℕ → Y} {p : Y} (hu : Tendsto u atTop (𝓝 p)) (hbad : Bad u J) :
    ∃ (x : X) (a : ℕ → X), f x = p ∧ Tendsto a atTop (𝓝 x) ∧ Bad (f ∘ a) J := by
  choose s h using fun n ↦ hs (u n)
  obtain ⟨x, k, hk, ht⟩ := CompactSpace.tendsto_subseq s
  refine ⟨x, s ∘ k, tendsto_nhds_unique (hf.continuousAt.tendsto.comp ht) ?_, ht, ?_⟩
  · simpa only [comp_def, h] using hu.comp hk.tendsto_atTop
  · obtain ⟨r, hr, hd⟩ := hbad
    exact ⟨r, hr, fun n L hn ↦ hd (k n) L (by simpa only [comp_apply, h] using hn)⟩

private theorem monotone_transfer (hf : IsMonotoneMap f) (h : Semi X) : Semi Y := by
  by_contra hn
  obtain ⟨J, p, q, a, b, hJ, ha, hb, hab, hbb⟩ := failure hn
  obtain ⟨x, u, hx, hu, hbu⟩ := lift_compact hf.1 hf.2.1 ha hab
  obtain ⟨y, v, hy, hv, hbv⟩ := lift_compact hf.1 hf.2.1 hb hbb
  let S := f ⁻¹' underlying J
  have cS : IsConnected S :=
    (hf.1.isClosedMap.isQuotientMap hf.1 hf.2.1).isCoinducing.isConnected_preimage_of_isClosed
      hf.2.2 J.val.isCompact.isClosed J.property
  let H : C X := ⟨⟨⟨S, (J.val.isCompact.isClosed.preimage hf.1).isCompact⟩, cS.nonempty⟩, cS⟩
  apply lift_contra hf.1 h (H := H) (p := x) (q := y) _ _ (fun _ hx ↦ hx) _ hu hv hbu hbv
  · change f x ∈ underlying J
    simpa only [hx] using hJ.1
  · change f y ∈ underlying J
    simpa only [hy] using hJ.2.1
  · rwa [hx, hy]

omit [CompactSpace X] [CompactSpace Y] in
private theorem lift_open (ho : IsOpenMap f) {J : C Y} {u : ℕ → Y} {x : X}
    (hu : Tendsto u atTop (𝓝 (f x))) (hbad : Bad u J) :
    ∃ a : ℕ → X, Tendsto a atTop (𝓝 x) ∧ Bad (f ∘ a) J := by
  obtain ⟨ε, -, hε, he⟩ := exists_seq_strictAnti_tendsto' (zero_lt_one : (0 : ℝ) < 1)
  have lift (n : ℕ) : ∃ (a : X) (k : ℕ), a ∈ ball x (ε n) ∧ f a = u k := by
    have ev : ∀ᶠ k in atTop, u k ∈ f '' ball x (ε n) := hu ((ho _ isOpen_ball).mem_nhds
      ⟨x, mem_ball_self (hε n).1, rfl⟩)
    obtain ⟨k, hk⟩ := ev.exists
    obtain ⟨a, ha, hf⟩ := hk
    exact ⟨a, k, ha, hf⟩
  choose a k ha hk using lift
  refine ⟨a, Metric.tendsto_nhds.2 (fun r hr ↦ ?_), ?_⟩
  · filter_upwards [he (gt_mem_nhds hr)] with n hn using (mem_ball.1 (ha n)).trans hn
  · obtain ⟨r, hr, hd⟩ := hbad
    exact ⟨r, hr, fun n L hn ↦ hd (k n) L (by simpa only [comp_apply, hk] using hn)⟩

/-- An open map from a compact Hausdorff space to a connected space is onto on each component. -/
private theorem comp_surj {A B : Type} [TopologicalSpace A] [CompactSpace A] [T2Space A]
    [TopologicalSpace B] [T2Space B] [ConnectedSpace B] {g : A → B}
    (hg : Continuous g) (ho : IsOpenMap g) (z : A) (y : B) :
    ∃ a ∈ connectedComponent z, g a = y := by
  classical
  let F := g ⁻¹' {y}
  have hc : IsClosed F := isClosed_singleton.preimage hg
  let D := {s : Set A // IsClopen s ∧ z ∈ s}
  obtain ⟨a, ha, ha'⟩ := hc.isCompact.inter_iInter_nonempty (fun d : D ↦ d.val)
    (fun d ↦ d.property.1.1) (by
      intro I
      let W := ⋂ d ∈ I, (d : Set A)
      have hw : IsClopen W := isClopen_biInter_finset fun d _ ↦ d.property.1
      have hz : z ∈ W := mem_iInter₂.2 fun d _ ↦ d.property.2
      have hIm : IsClopen (g '' W) := ⟨hg.isClosedMap _ hw.1, ho _ hw.2⟩
      obtain ⟨v, hv, hvy⟩ : y ∈ g '' W := hIm.eq_univ ⟨g z, z, hz, rfl⟩ ▸ mem_univ y
      exact ⟨v, hvy, hv⟩)
  exact ⟨a, connectedComponent_eq_iInter_isClopen z ▸ ha', ha⟩

private theorem open_transfer (hf : Continuous f) (ho : IsOpenMap f) (hs : Surjective f)
    (h : Semi X) : Semi Y := by
  by_contra hn
  obtain ⟨J, p, q, a, b, hJ, ha, hb, hab, hbb⟩ := failure hn
  let A := f ⁻¹' underlying J
  let : CompactSpace A := isCompact_iff_compactSpace.1
    (J.val.isCompact.isClosed.preimage hf).isCompact
  let : ConnectedSpace (underlying J) := isConnected_iff_connectedSpace.1 J.property
  let g := (underlying J).restrictPreimage f
  obtain ⟨z, hz⟩ := hs p
  let z' : A := ⟨z, show f z ∈ underlying J by simpa only [hz] using hJ.1⟩
  obtain ⟨y, hy, hgy⟩ := comp_surj (g := g) hf.restrictPreimage
    (ho.restrictPreimage _) z' ⟨q, hJ.2.1⟩
  have fy : f y.val = q := congrArg Subtype.val hgy
  let E := Subtype.val '' connectedComponent z'
  have hE : IsConnected E :=
    isConnected_connectedComponent.image _ continuous_subtypeVal.continuousOn
  let H : C X :=
    ⟨⟨⟨E, isClosed_connectedComponent.isCompact.image continuous_subtypeVal⟩, hE.1⟩, hE⟩
  obtain ⟨u, hu, hbu⟩ := lift_open ho (x := z) (hz ▸ ha) hab
  obtain ⟨v, hv, hbv⟩ := lift_open ho (x := y.val) (fy ▸ hb) hbb
  apply lift_contra hf h (H := H) (p := z) (q := y.val)
    ⟨z', mem_connectedComponent, rfl⟩ ⟨y, hy, rfl⟩ _ _ hu hv hbu hbv
  · rintro _ ⟨x, -, rfl⟩
    exact x.property
  · rwa [hz, fy]

/-- Monotone images of semi-Kelley continua are semi-Kelley. -/
theorem monotone : PearlTopologyProceedings1.PearlG38MonotoneMapPreservesSemiKelley := by
  intro X Y _ _ f hx hy hf
  let := hx.1.1.2.1
  let := hx.1.2
  let := hy.1.2.1
  let := hy.2
  let := metrizableSpaceMetric X
  let := metrizableSpaceMetric Y
  exact (semicat hy).2 (monotone_transfer hf ((semicat hx.1).1 hx))

/-- Open continuous images of semi-Kelley continua are semi-Kelley. -/
theorem open_map : PearlTopologyProceedings1.PearlG38OpenMapPreservesSemiKelley := by
  intro X Y _ _ f hx hy hf ho hs
  let := hx.1.1.2.1
  let := hx.1.2
  let := hy.1.2.1
  let := hy.2
  let := metrizableSpaceMetric X
  let := metrizableSpaceMetric Y
  exact (semicat hy).2 (open_transfer hf ho hs ((semicat hx.1).1 hx))

end TopologyByExample.OpenProblems.Solutions.SemiKelley

end
end _Consolidated_004

-- Source: TbeOp0535.lean
section _Consolidated_005

/-!
# A noncompact pseudocompact space with a point-countable base

For the question recorded as C30 by Pearl see W. Stephen Watson,
*A pseudocompact meta-Lindelöf space which is not compact*, Topology Appl. 20
(1985), 237–243. We give a separate construction by finite sets.
A block codes a pointwise convergent sequence of finite
sets of older coordinates. Its point has the limiting support and its own private
sequence of markers. We add a block only if no old support is contained in the limit.

This file was written by Codex (OpenAI's AI model) working under the direction of Deklan Webster.
-/

@[expose] public section

open Set Filter Function Topology TopologicalSpace
open TopologyByExample TopologyByExample.OpenProblems

noncomputable section

namespace TopologyByExample.OpenProblems.Solutions.TbeOp0535

/-- A tree coding a sequence of finite sets of earlier coordinates, with a tag to
distinguish infinitely many trees encoding the empty sequence of sets. -/
inductive Block where
  /-- The children at each index are listed with their marker numbers. -/
  | node (tag : ℕ) (d : ℕ → List (Block × ℕ))

/-- Each block supplies a countable set of markers. -/
abbrev Vertex := Block × ℕ

open Classical in
/-- Decode the finite sets stored at the root. -/
def row : Block → ℕ → Finset Vertex
  | .node _ d, n => (d n).toFinset

/-- Encode a sequence with a chosen tag. -/
def code (t : ℕ) (d : ℕ → Finset Vertex) : Block :=
  .node t fun n => (d n).toList

@[simp]
theorem row_code (t : ℕ) (d : ℕ → Finset Vertex) : row (code t d) = d := by
  classical
  funext n
  exact Finset.toList_toFinset (d n)

/-- Direct precedence between blocks. -/
def Earlier (a b : Block) : Prop := ∃ n i, (a, i) ∈ row b n

theorem earlier_wf : WellFounded Earlier := by
  classical
  refine ⟨Block.rec (motive_1 := Acc Earlier)
    (motive_2 := fun l => ∀ v ∈ l, Acc Earlier v.1)
    (motive_3 := fun v => Acc Earlier v.1) ?_ ?_ ?_ ?_⟩
  · intro t d ih
    refine Acc.intro _ ?_
    rintro a ⟨n, i, hi⟩
    exact ih n (a, i) (List.mem_toFinset.mp hi)
  · simp only [List.not_mem_nil, IsEmpty.forall_iff, implies_true]
  · intro v l hv hl w hw
    rcases List.mem_cons.mp hw with rfl | hw
    · exact hv
    · exact hl _ hw
  · exact fun _ _ ih => ih

/-- The old markers eventually present, and all markers of the block itself. -/
def support (b : Block) : Set Vertex :=
  {v | v.1 = b ∨ ∀ᶠ n in atTop, v ∈ row b n}

theorem marker_mem (b : Block) (i : ℕ) : (b, i) ∈ support b := Or.inl rfl

theorem support_countable (b : Block) : (support b).Countable := by
  have h := (countable_range (fun i : ℕ => (b, i))).union
    (countable_iUnion fun n => (row b n).finite_toSet.countable)
  apply h.mono
  rintro ⟨a, i⟩ (ha | ha)
  · exact Or.inl ⟨i, Prod.ext ha.symm rfl⟩
  · exact Or.inr (mem_iUnion.mpr ha.exists)

/-- Every coordinate has a limiting truth value. -/
def Stable (d : ℕ → Finset Vertex) : Prop :=
  ∀ v, (∀ᶠ n in atTop, v ∈ d n) ∨ (∀ᶠ n in atTop, v ∉ d n)

/-- A sequence needs a new block if it fails to capture any existing support. -/
def Fresh (d : ℕ → Finset Vertex) : Prop :=
  ∀ b, ∃ v ∈ support b, ∀ᶠ n in atTop, v ∉ d n

/-- A face at block `b` uses one row and markers through the index of that row. -/
inductive Face : Finset Vertex → Prop where
  /-- The empty set is the initial face. -/
  | empty : Face ∅
  /-- Old coordinates come from a single row and all new indices are bounded. -/
  | step (b : Block) (hs : Stable (row b)) (hf : Fresh (row b))
      (hd : ∀ n, Face (row b n)) (n : ℕ) (F : Finset Vertex)
      (h : ∀ v ∈ F, v ∈ row b n ∨ v.1 = b ∧ v.2 ≤ n) : Face F

/-- Points of the space are the blocks with stable fresh sequences of faces. -/
def Valid (b : Block) : Prop :=
  Stable (row b) ∧ Fresh (row b) ∧ ∀ n, Face (row b n)

/-- The space of points. -/
abbrev Point := {b : Block // Valid b}

/-- The positive cylinder of a finite set of coordinates. -/
def cylinder (F : Finset Vertex) : Set Point := {x | ↑F ⊆ support x.val}

theorem eventually_row {b : Block} {A : Finset Vertex}
    (hA : ↑A ⊆ support b) :
    ∀ᶠ n in atTop, ∀ v ∈ A, v ∈ row b n ∨ v.1 = b ∧ v.2 ≤ n := by
  apply (A.eventually_all).mpr
  intro v hv
  rcases hA hv with h | h
  · exact (eventually_ge_atTop v.2).mono fun _ hn => Or.inr ⟨h, hn⟩
  · exact h.mono fun _ hn => Or.inl hn

theorem face_of_mem {x : Point} {A : Finset Vertex} (h : x ∈ cylinder A) : Face A := by
  obtain ⟨n, hn⟩ := (eventually_row (b := x.val) h).exists
  exact .step x.val x.property.1 x.property.2.1 x.property.2.2 n A hn

theorem Face.valid {F : Finset Vertex} (h : Face F) : ∀ v ∈ F, Valid v.1 := by
  induction h with
  | empty => simp only [Finset.notMem_empty, IsEmpty.forall_iff, implies_true]
  | step b hs hf hd n _ h ih =>
    intro v hv
    rcases h v hv with h' | ⟨h', -⟩
    · exact ih n v h'
    · rw [h']
      exact ⟨hs, hf, hd⟩

theorem fresh_const (F : Finset Vertex) : Fresh (fun _ => F) := by
  classical
  intro b
  obtain ⟨i, hi⟩ := Infinite.exists_notMem_finset (F.image Prod.snd)
  exact ⟨(b, i), marker_mem b i, Eventually.of_forall fun _ hv =>
    hi (Finset.mem_image_of_mem Prod.snd hv)⟩

/-- A point whose old coordinates are exactly a prescribed face. -/
def constantPoint (t : ℕ) (F : Finset Vertex) (hF : Face F) : Point :=
  ⟨code t (fun _ => F), by
    rw [Valid, row_code]
    refine ⟨?_, fresh_const F, fun _ => hF⟩
    intro v
    by_cases h : v ∈ F
    · exact Or.inl (Eventually.of_forall fun _ => h)
    · exact Or.inr (Eventually.of_forall fun _ => h)⟩

theorem Face.realize {F : Finset Vertex} (hF : Face F) : (cylinder F).Nonempty := by
  refine ⟨constantPoint 0 F hF, ?_⟩
  intro v hv
  right
  simp only [constantPoint, row_code]
  exact Eventually.of_forall fun _ => hv


/-! ### Finite witnesses to exclusion -/

/-- Two coordinates of any old support never occur together in a fresh sequence. -/
theorem Fresh.witness {d : ℕ → Finset Vertex} (hd : Fresh d) (b : Block) :
    ∃ w ∈ support b, ∃ j, ∀ n, w ∈ d n → (b, j) ∉ d n := by
  classical
  obtain ⟨w, hw, hw'⟩ := hd b
  obtain ⟨m, hm⟩ := eventually_atTop.mp hw'
  let H := (Finset.range m).biUnion d
  obtain ⟨j, hj⟩ := Infinite.exists_notMem_finset (H.image Prod.snd)
  refine ⟨w, hw, j, ?_⟩
  intro n hn hnj
  have hnm : n < m := lt_of_not_ge fun h => hm n h hn
  exact hj (Finset.mem_image_of_mem Prod.snd
    (Finset.mem_biUnion.mpr ⟨n, Finset.mem_range.mpr hnm, hnj⟩ : (b, j) ∈ H))

theorem predecessor_ne {a b : Block} {n i : ℕ} (h : (b, i) ∈ row a n) {w : Vertex}
    (hw : w ∈ support b) (hne : b ≠ a) : w.1 ≠ a := by
  intro he
  rcases hw with hw | hw
  · exact hne (hw.symm.trans he)
  obtain ⟨m, hm⟩ := hw.exists
  have hab : Earlier a b := by
    rw [← he]
    exact ⟨m, w.2, hm⟩
  exact earlier_wf.asymm.asymm _ _ hab ⟨n, i, h⟩

/-- A face containing both sufficiently late markers of `b` and the witness `w`
cannot contain the unwanted vertex `v`. -/
theorem Face.exclude {b : Block} {v w : Vertex} {k j : ℕ}
    (hv : v.1 ≠ b) (hk : ∀ n ≥ k, v ∉ row b n)
    (hw : w ∈ support b) (hj : ∀ n, w ∈ row v.1 n → (b, j) ∉ row v.1 n)
    {F : Finset Vertex} (hF : Face F) :
    (b, k) ∈ F → (b, j) ∈ F → w ∈ F → v ∉ F := by
  induction hF with
  | empty => simp only [Finset.notMem_empty, not_false_eq_true, implies_true]
  | step a _ _ _ n _ h ih =>
    intro hbk hbj hfw hfv
    by_cases hba : b = a
    · subst a
      have hm : k ≤ n := by
        rcases h _ hbk with hr | hnew
        · exact False.elim (earlier_wf.irrefl.irrefl b ⟨n, k, hr⟩)
        · exact hnew.2
      exact hk n hm ((h _ hfv).resolve_right fun ht => hv ht.1)
    have hbkr := (h _ hbk).resolve_right fun ht => hba ht.1
    have hbjr := (h _ hbj).resolve_right fun ht => hba ht.1
    have hwr := (h _ hfw).resolve_right fun ht => predecessor_ne hbkr hw hba ht.1
    rcases h _ hfv with hr | ⟨ha, -⟩
    · exact ih n hbkr hbjr hwr hr
    · subst a
      exact hj n hwr hbjr

/-- Every missing coordinate can be excluded using finitely many positive coordinates. -/
theorem exists_guard (x : Point) (v : Vertex) (h : v ∉ support x.val) :
    ∃ A : Finset Vertex, x ∈ cylinder A ∧ ∀ y ∈ cylinder A, v ∉ support y.val := by
  classical
  by_cases hf : Fresh (row v.1)
  · obtain ⟨w, hw, j, hj⟩ := hf.witness x.val
    have hn : ∀ᶠ n in atTop, v ∉ row x.val n :=
      (x.property.1 v).resolve_left fun he => h (Or.inr he)
    obtain ⟨k, hk⟩ := eventually_atTop.mp hn
    let A : Finset Vertex := {(x.val, k), (x.val, j), w}
    refine ⟨A, ?_, ?_⟩
    · intro z hz
      simp only [A, Finset.mem_coe, Finset.mem_insert, Finset.mem_singleton] at hz
      rcases hz with rfl | rfl | rfl
      · exact marker_mem _ _
      · exact marker_mem _ _
      · exact hw
    · intro y hy hv
      have hm : y ∈ cylinder (insert v A) := by
        intro z hz
        rcases Finset.mem_insert.mp hz with rfl | hz
        · exact hv
        · exact hy hz
      exact (face_of_mem hm).exclude (fun he => h (Or.inl he)) hk hw hj
        (by simp [A]) (by simp [A]) (by simp [A]) (by simp)
  · refine ⟨∅, by simp only [cylinder, Finset.coe_empty, empty_subset, ofPred_true, mem_univ], ?_⟩
    intro y _ hy
    have hm : y ∈ cylinder {v} := by simpa only [cylinder, Finset.coe_singleton,
        singleton_subset_iff, mem_ofPred_eq] using hy
    exact hf ((face_of_mem hm).valid v (by simp only [Finset.mem_singleton])).2.1

/-! ### The topology and separation -/

instance : TopologicalSpace Point where
  IsOpen U := ∀ x ∈ U, ∃ F, x ∈ cylinder F ∧ cylinder F ⊆ U
  isOpen_univ _ _ := ⟨∅, by simp [cylinder], subset_univ _⟩
  isOpen_inter _ _ hU hV x hx := by
    classical
    obtain ⟨F, hxF, hF⟩ := hU x hx.1
    obtain ⟨G, hxG, hG⟩ := hV x hx.2
    refine ⟨F ∪ G, ?_, ?_⟩
    · change ↑(F ∪ G) ⊆ support x.val
      rw [Finset.coe_union]
      exact union_subset hxF hxG
    · intro y hy
      change ↑(F ∪ G) ⊆ support y.val at hy
      rw [Finset.coe_union] at hy
      exact ⟨hF ((subset_union_left.trans hy) : y ∈ cylinder F),
        hG ((subset_union_right.trans hy) : y ∈ cylinder G)⟩
  isOpen_sUnion _ hU x hx := by
    obtain ⟨U, hU', hx'⟩ := mem_sUnion.mp hx
    obtain ⟨F, hxF, hF⟩ := hU U hU' x hx'
    exact ⟨F, hxF, hF.trans (subset_sUnion_of_mem hU')⟩

theorem isOpen_cylinder (F : Finset Vertex) : IsOpen (cylinder F) :=
  fun _ hx => ⟨F, hx, Subset.rfl⟩

theorem isClisOpen_cylinder (F : Finset Vertex) : IsClopen (cylinder F) := by
  refine ⟨isOpen_compl_iff.mp ?_, isOpen_cylinder F⟩
  intro x hx
  obtain ⟨v, hv, hv'⟩ := Set.not_subset.mp (show ¬ ↑F ⊆ support x.val from hx)
  obtain ⟨A, hA, ha⟩ := exists_guard x v hv'
  exact ⟨A, hA, fun y hy h => ha y hy (h hv)⟩

instance : T1Space Point := by
  rw [t1Space_iff_exists_open]
  intro x y hxy
  obtain ⟨v, hv, he⟩ := y.property.2.1 x.val
  have hne : x.val ≠ y.val := fun h => hxy (Subtype.ext h)
  have h : ¬ support x.val ⊆ support y.val := by
    intro hsub
    have hm := (show x.val = y.val ∨ ∀ᶠ n in atTop, (x.val, 0) ∈ row y.val n from
      hsub (marker_mem _ 0)).resolve_left hne
    obtain ⟨n, hn⟩ := hm.exists
    rcases hsub hv with h | h
    · exact predecessor_ne hn hv hne h
    · obtain ⟨m, hm, hm'⟩ := (h.and he).exists
      exact hm' hm
  obtain ⟨z, hz, hz'⟩ := not_subset.mp h
  exact ⟨cylinder {z}, isOpen_cylinder _, by simpa [cylinder] using hz,
    by simpa only [cylinder, Finset.coe_singleton, singleton_subset_iff, mem_ofPred_eq] using hz'⟩

instance : CompletelyRegularSpace Point where
  completely_regular x K hK hx := by
    classical
    obtain ⟨F, hxF, hF⟩ := hK.isOpen_compl x hx
    refine ⟨(cylinder F).piecewise (fun _ => 0) (fun _ => 1), ?_, ?_, ?_⟩
    · apply continuous_piecewise _ continuousOn_const continuousOn_const
      simp only [(isClisOpen_cylinder F).frontier_eq, mem_empty_iff_false, zero_ne_one, imp_self,
          implies_true]
    · simp only [hxF, piecewise_eq_of_mem]
    · intro y hy
      have hn : y ∉ cylinder F := fun h => hF h hy
      simp only [hn, not_false_eq_true, piecewise_eq_of_notMem, Pi.one_apply]


/-! ### Point-countability and noncompactness -/

theorem point_countable : IsPointCountable cylinder := by
  classical
  intro x
  let S := support x.val
  let : Countable S := (support_countable _).to_subtype
  let g : Finset S → Finset Vertex := Finset.map (Embedding.subtype (· ∈ S))
  apply (countable_range g).mono
  intro F hF
  refine ⟨F.subtype (· ∈ S), ?_⟩
  unfold g
  rw [Finset.subtype_map]
  exact Finset.filter_true_of_mem fun _ hv => hF hv

theorem isMetaLindelof : IsMetaLindelof Point := by
  intro 𝒰 h𝒰 hcover
  let I := {F : Finset Vertex // ∃ U ∈ 𝒰, cylinder F ⊆ U}
  refine ⟨I, fun i => cylinder i.val, ?_, fun i => ⟨isOpen_cylinder _, i.property⟩, ?_⟩
  · intro x
    exact (point_countable x).preimage (Subtype.val_injective (p := fun F =>
      ∃ U ∈ 𝒰, cylinder F ⊆ U))
  · apply eq_univ_of_forall
    intro x
    obtain ⟨U, hU, hx⟩ := mem_sUnion.mp (hcover.symm ▸ mem_univ x : x ∈ ⋃₀ 𝒰)
    obtain ⟨F, hxF, hFU⟩ := h𝒰 U hU x hx
    exact mem_iUnion.mpr ⟨⟨F, U, hU, hFU⟩, hxF⟩

/-- The tag distinguishes points with pairwise disjoint supports. -/
def tag : Block → ℕ
  | .node t _ => t

theorem not_compactSpace : ¬ CompactSpace Point := by
  intro h
  let U (v : Vertex) := cylinder {v}
  have hU : (univ : Set Point) ⊆ ⋃ v, U v := by
    intro x _
    exact mem_iUnion.mpr ⟨(x.val, 0), by simpa [U, cylinder] using marker_mem x.val 0⟩
  obtain ⟨F, hF⟩ := isCompact_univ.elim_finite_subcover U (fun _ => isOpen_cylinder _) hU
  obtain ⟨t, ht⟩ := Infinite.exists_notMem_finset (F.image fun v => tag v.1)
  let x := constantPoint t ∅ .empty
  obtain ⟨v, hv, hx⟩ := mem_iUnion₂.mp (hF (mem_univ x))
  have hmem : v ∈ support x.val := by simpa [U, cylinder] using hx
  rcases hmem with he | he
  · exact ht (Finset.mem_image.mpr ⟨v, hv, congrArg tag he⟩)
  · obtain ⟨n, hn⟩ := he.exists
    simp only [constantPoint, row_code, Finset.notMem_empty, x] at hn

/-! ### Pseudocompactness -/

/-- A sequence of finite sets has a subsequence with stabilizing membership. -/
theorem stable_subseq (d : ℕ → Finset Vertex) :
    ∃ φ : ℕ → ℕ, StrictMono φ ∧ Stable (d ∘ φ) := by
  classical
  let S := ⋃ n, (↑(d n) : Set Vertex)
  let : Countable S :=
    (countable_iUnion fun n => (d n).finite_toSet.countable).to_subtype
  let f (n : ℕ) (v : S) : Bool := decide (v.val ∈ d n)
  obtain ⟨a, φ, hφ, ha⟩ := SeqCompactSpace.tendsto_subseq f
  refine ⟨φ, hφ, ?_⟩
  intro v
  by_cases hv : v ∈ S
  · let w : S := ⟨v, hv⟩
    have he : ∀ᶠ n in atTop, (f ∘ φ) n w = a w :=
      (tendsto_pi_nhds.mp ha w).eventually
        ((isOpen_discrete {a w}).mem_nhds (mem_singleton _))
    cases e : a w with
    | false => right; simpa only [comp_apply, eventually_atTop, e, decide_eq_false_iff_not, f,
        w] using he
    | true => left; simpa only [comp_apply, eventually_atTop, e, decide_eq_true_eq, f, w] using he
  · exact Or.inr (Eventually.of_forall fun n hn => hv (mem_iUnion.mpr ⟨φ n, hn⟩))

/-- A stable sequence of faces clusters at a point in the sense of the positive cylinders. -/
theorem cluster_point {d : ℕ → Finset Vertex} (hs : Stable d) (hd : ∀ n, Face (d n)) :
    ∃ x : Point, ∀ A, x ∈ cylinder A →
      ∀ᶠ n in atTop, (cylinder A ∩ cylinder (d n)).Nonempty := by
  classical
  by_cases hf : Fresh d
  · let b := code 0 d
    have hb : Valid b := by
      rw [Valid, show row b = d from row_code 0 d]
      exact ⟨hs, hf, hd⟩
    refine ⟨⟨b, hb⟩, ?_⟩
    intro A hA
    filter_upwards [eventually_row (b := b) hA] with n hn
    have hF : Face (A ∪ d n) := by
      apply Face.step b hb.1 hb.2.1 hb.2.2 n
      intro v hv
      rcases Finset.mem_union.mp hv with h | h
      · exact hn v h
      · left
        rwa [show row b = d from row_code 0 d]
    obtain ⟨y, hy⟩ := hF.realize
    change ↑(A ∪ d n) ⊆ support y.val at hy
    rw [Finset.coe_union] at hy
    exact ⟨y, subset_union_left.trans hy, subset_union_right.trans hy⟩
  · have hex : ∃ b, ∀ v ∈ support b, ∀ᶠ n in atTop, v ∈ d n := by
      by_contra! h
      apply hf
      intro b
      obtain ⟨v, hv, he⟩ := h b
      exact ⟨v, hv, (hs v).resolve_left fun h => he (h.mono fun _ hi hni => hni hi)⟩
    obtain ⟨b, hb⟩ := hex
    obtain ⟨n, hn⟩ := (hb _ (marker_mem b 0)).exists
    refine ⟨⟨b, (hd n).valid _ hn⟩, ?_⟩
    intro A hA
    have he : ∀ᶠ m in atTop, ∀ v ∈ A, v ∈ d m :=
      (A.eventually_all).mpr fun v hv => hb v (hA hv)
    filter_upwards [he] with m hm
    obtain ⟨y, hy⟩ := (hd m).realize
    exact ⟨y, fun v hv => hy (hm v hv), hy⟩

theorem bounded_above (f : Point → ℝ) (hf : Continuous f) : BddAbove (range f) := by
  by_contra h
  have hex (n : ℕ) : ∃ F, Face F ∧ cylinder F ⊆ {x | (n : ℝ) < f x} := by
    obtain ⟨_, ⟨x, rfl⟩, hx⟩ := not_bddAbove_iff.mp h n
    obtain ⟨F, hxF, hF⟩ := (isOpen_lt continuous_const hf) x hx
    exact ⟨F, face_of_mem hxF, hF⟩
  choose d hd hbound using hex
  obtain ⟨φ, hφ, hs⟩ := stable_subseq d
  obtain ⟨x, hx⟩ := cluster_point hs (fun n => hd (φ n))
  obtain ⟨m, hm⟩ := exists_nat_gt (f x)
  obtain ⟨A, hxA, hA⟩ := (isOpen_lt hf continuous_const) x hm
  obtain ⟨n, hmn, y, hy, hy'⟩ := ((eventually_ge_atTop m).and (hx A hxA)).exists
  have hle : (m : ℝ) ≤ φ n := Nat.cast_le.mpr (hmn.trans (hφ.id_le n))
  exact (not_lt_of_ge hle) (lt_trans (hbound _ hy') (hA hy))

instance : PseudocompactSpace Point where
  bddAbove_and_bddBelow_range f := by
    refine ⟨bounded_above _ f.continuous, ?_⟩
    obtain ⟨a, ha⟩ := bounded_above _ f.continuous.neg
    refine ⟨-a, ?_⟩
    rintro _ ⟨x, rfl⟩
    exact neg_le.mp (ha (mem_range_self x))

/-- The Tychonoff example answers Watson's question, Pearl C30, in ZFC. -/
theorem solution :
    PearlTopologyProceedings1.PearlC30PseudocompactMetaLindelofNoncompactZfc :=
  ⟨Point, inferInstance, T35Space.mk, inferInstance, isMetaLindelof, not_compactSpace⟩

end TopologyByExample.OpenProblems.Solutions.TbeOp0535

end
end
end _Consolidated_005

-- Source: TbeOp0562/Trace.lean
section _Consolidated_006

/-!
# A formulation of TBE-OP-0562 by Cantor cube images

For compact Hausdorff spaces without nontrivial convergent sequences, ask whether
a closed subspace mapping onto an uncountable Cantor cube guarantees a closed
subspace mapping onto the Cantor cube of weight continuum. This statement about
all such compacta is equivalent to Šapirovskiĭ's trilemma.

To express the maps in the language of sets, record the traces of ambient open
sets on the closed domain. Each trace is clopen and the traces realize every
membership pattern.

This file was written by Codex (OpenAI's AI model) working under the direction of Deklan Webster.
-/

@[expose] public noncomputable section

namespace TopologyByExample.OpenProblems.Solutions.TbeOp0562

open Cardinal Function Set TopologicalSpace Topology Sapirovskii
open PearlTopologyProceedings1

variable {X : Type} [TopologicalSpace X]

/-- The opens in `D` restrict on one closed subset of `X` to clopens which
realize every pattern. Their indicator functions give a map onto `2^D`. -/
def CubeFamily (D : Set (Set X)) : Prop :=
  (∀ U ∈ D, IsOpen U) ∧ ∃ K : Set X, IsClosed K ∧
    (∀ U ∈ D, ∃ V : Set X, IsOpen V ∧ ∀ x ∈ K, x ∈ V ↔ x ∉ U) ∧
    ∀ A ⊆ D, ∃ x ∈ K, ∀ U ∈ D, x ∈ U ↔ U ∈ A

/-- A cube family gives a continuous surjection onto the corresponding cube. -/
theorem CubeFamily.surjection {D : Set (Set X)} (h : CubeFamily D) :
    ∃ K : Set X, IsClosed K ∧ ∃ f : K → D → Bool, Continuous f ∧ Surjective f := by
  classical
  obtain ⟨ho, K, hK, hcl, hp⟩ := h
  let f : K → D → Bool := fun x U ↦ decide (x.val ∈ U.val)
  refine ⟨K, hK, f, continuous_pi fun U ↦ ?_, fun b ↦ ?_⟩
  · apply continuous_discrete_rng.mpr
    intro i
    cases i
    · obtain ⟨V, hV, hmem⟩ := hcl U U.property
      refine isOpen_induced_iff.mpr ⟨V, hV, ?_⟩
      ext x
      simp only [mem_preimage, hmem x x.property, mem_singleton_iff, decide_eq_false_iff_not, f]
    · refine isOpen_induced_iff.mpr ⟨U.val, ho U U.property, ?_⟩
      ext x
      simp only [mem_preimage, mem_singleton_iff, decide_eq_true_eq, f]
  · let A := {U : Set X | ∃ hU : U ∈ D, b ⟨U, hU⟩ = true}
    obtain ⟨x, hx, hmem⟩ := hp A (fun _ ⟨hU, _⟩ ↦ hU)
    refine ⟨⟨x, hx⟩, funext fun U ↦ ?_⟩
    apply Bool.eq_iff_iff.mpr
    simp only [hmem U U.property, mem_ofPred_eq, Subtype.coe_eta, U.property, exists_const,
        Bool.decide_eq_true, f, A]

/-- Each coordinate of a surjection from a closed subspace to a cube can be
represented by an ambient open. Distinct coordinates require distinct opens. -/
theorem cubeFamily_of_surjection {ι : Type} {K : Set X} (hK : IsClosed K)
    {f : K → ι → Bool} (hf : Continuous f) (hs : Surjective f) :
    ∃ D : Set (Set X), CubeFamily D ∧ #D = #ι := by
  classical
  have hop (i : ι) (b : Bool) : IsOpen {x : K | f x i = b} :=
    (isOpen_discrete ({b} : Set Bool)).preimage ((continuous_apply i).comp hf)
  choose U ho hU using fun i ↦ isOpen_induced_iff.mp (hop i true)
  have hu (i : ι) (x : K) : x.val ∈ U i ↔ f x i = true :=
    Set.ext_iff.mp (hU i) x
  have hi : Injective U := by
    intro i j he
    obtain ⟨x, hx⟩ := hs fun k ↦ decide (i = k)
    have hxi : x.val ∈ U i := (hu i x).mpr (by simp only [hx, decide_true])
    have hxj := (hu j x).mp (he ▸ hxi)
    simpa only [hx, decide_eq_true_eq] using hxj
  refine ⟨range U, ⟨?_, K, hK, ?_, ?_⟩, lift_inj.mp (mk_range_eq_of_injective hi)⟩
  · rintro _ ⟨i, rfl⟩
    exact ho i
  · rintro _ ⟨i, rfl⟩
    obtain ⟨V, hV, hmem⟩ := isOpen_induced_iff.mp (hop i false)
    refine ⟨V, hV, fun x hx ↦ ?_⟩
    have hv : x ∈ V ↔ f ⟨x, hx⟩ i = false := Set.ext_iff.mp hmem ⟨x, hx⟩
    exact hv.trans (by simpa only [Bool.not_eq_true] using not_congr (hu i ⟨x, hx⟩).symm)
  · intro A _
    obtain ⟨x, hx⟩ := hs fun i ↦ decide (U i ∈ A)
    refine ⟨x, x.property, ?_⟩
    rintro _ ⟨i, rfl⟩
    exact (hu i x).trans (by simp only [hx, decide_eq_true_eq])

/-- A closed subspace mapping onto a cube carries a dyadic system in the ambient space. -/
private theorem dyadic_of_surjection {ι : Type} {K : Set X} (hK : IsClosed K)
    {f : K → ι → Bool} (hf : Continuous f) (hs : Surjective f) :
    ∃ A B : ι → Set X, IsDyadicSystem A B := by
  classical
  let C : Bool → ι → Set X := fun b i ↦ Subtype.val '' {x : K | f x i = b}
  have hc (b : Bool) (i : ι) : IsClosed (C b i) :=
    hK.isClosedEmbedding_subtypeVal.isClosedMap _
      (isClosed_eq ((continuous_apply i).comp hf) continuous_const)
  refine ⟨C true, C false, hc true, hc false, fun i ↦ disjoint_left.mpr ?_,
    fun F G hdisj ↦ ?_⟩
  · rintro _ ⟨x, hx, rfl⟩ ⟨y, hy, he⟩
    obtain rfl := Subtype.val_injective he
    exact Bool.false_ne_true ((Eq.symm hy).trans hx)
  · obtain ⟨x, hx⟩ := hs fun i ↦ decide (i ∈ F)
    refine ⟨x, mem_iInter₂.mpr fun i hi ↦ ⟨x, ?_, rfl⟩,
      mem_iInter₂.mpr fun i hi ↦ ⟨x, ?_, rfl⟩⟩
    · simp only [mem_ofPred_eq, hx, hi, decide_true]
    · simp only [mem_ofPred_eq, hx, Finset.disjoint_right.mp hdisj hi, decide_false]

/-- The closed-subspace cube image of weight continuum supplied by a copy of `βℕ`. -/
theorem exists_isClosed_cube_of_containsBetaNat [CompactSpace X] [T2Space X]
    (h : ContainsBetaNat X) :
    ∃ Y : Set X, IsClosed Y ∧ ∃ φ : Y → unitInterval → Bool, Continuous φ ∧ Surjective φ := by
  let := ContinuumCube.separableSpace
  obtain ⟨f, hf⟩ := exists_dense_seq ContinuumCube
  have hcont := continuous_ultrafilter_extend f
  have hd : DenseRange (Ultrafilter.extend f) :=
    DenseRange.of_comp (g := pure) (by rwa [ultrafilter_extend_extends])
  have hs : Surjective (Ultrafilter.extend f) :=
    range_eq_univ.mp ((isCompact_range hcont).isClosed.closure_eq.symm.trans hd.closure_eq)
  obtain ⟨Y, hY, φ, hφ, hsurj⟩ := exists_isClosed_surjective_of_surjective_cube hcont hs
  obtain ⟨e, he⟩ := h.out
  have : Infinite unitInterval := aleph0_le_mk_iff.mp (mk_unitInterval.symm ▸ aleph0_le_continuum)
  obtain ⟨g, hg, hg'⟩ := exists_continuous_surjective_cube_of_isClosedEmbedding
    ((he.continuous.isClosedEmbedding he.injective).comp hY.isClosedEmbedding_subtypeVal) hφ hsurj
  exact exists_isClosed_surjective_of_surjective_cube hg hg'

/-- Some nonempty closed part of `βℕ` has π-character at least continuum everywhere. -/
theorem exists_isClosed_continuum_le_topPiCharacterAt :
    ∃ K : Set (Ultrafilter ℕ), IsClosed K ∧ K.Nonempty ∧ ∀ p : K, 𝔠 ≤ topPiCharacterAt K p := by
  obtain ⟨Y, hY, φ, hφ, hs⟩ := exists_isClosed_cube_of_containsBetaNat
    (X := Ultrafilter ℕ) ⟨id, IsEmbedding.id⟩
  have hι : ℵ₀ < #unitInterval := mk_unitInterval.symm ▸ aleph0_lt_continuum
  simpa only [mk_unitInterval] using
    exists_isClosed_le_topPiCharacterAt_of_isClosed_surjective hι hY hφ hs

/-- A cube family of size at least continuum detects `βℕ`. -/
theorem containsBetaNat_iff_cubeFamily [CompactSpace X] [T2Space X] :
    ContainsBetaNat X ↔ ∃ D : Set (Set X), CubeFamily D ∧ 𝔠 ≤ #D := by
  constructor
  · intro h
    obtain ⟨K, hK, f, hf, hs⟩ := exists_isClosed_cube_of_containsBetaNat h
    obtain ⟨D, hD, hd⟩ := cubeFamily_of_surjection hK hf hs
    exact ⟨D, hD, (hd.trans mk_unitInterval).ge⟩
  · rintro ⟨D, hD, hd⟩
    obtain ⟨K, hK, f, hf, hs⟩ := hD.surjection
    obtain ⟨A, B, hAB⟩ := dyadic_of_surjection hK hf hs
    obtain ⟨g, hg⟩ := hAB.exists_isClosedEmbedding_ultrafilter_of_continuum_le hd
    exact ⟨g, hg.isEmbedding⟩

/-- The trilemma in terms of closed subspaces mapping onto Cantor cubes. -/
theorem iff_cubeFamilies :
    PearlC52CompactContainsBetaNatOrPiCharOrConvSeq ↔
      ∀ (X : Type) [TopologicalSpace X], CompactSpace X → T2Space X →
        ¬ HasNontrivialConvergentSequence X →
        (∃ D : Set (Set X), CubeFamily D ∧ ¬ D.Countable) →
        ∃ D : Set (Set X), CubeFamily D ∧ 𝔠 ≤ #D := by
  constructor
  · rintro h X _ _ _ hn ⟨D, hD, hd⟩
    have hcard : ℵ₀ < #D := lt_of_not_ge (fun hle ↦ hd (le_aleph0_iff_set_countable.mp hle))
    obtain ⟨K, hK, f, hf, hs⟩ := hD.surjection
    obtain ⟨F, hF, ⟨p, hp⟩, hπ⟩ :=
      exists_isClosed_le_topPiCharacterAt_of_isClosed_surjective hcard hK hf hs
    have hi : Infinite F := by
      refine ⟨fun hfin ↦ ?_⟩
      have := hfin
      have hc : topPiCharacterAt F ⟨p, hp⟩ ≤ ℵ₀ :=
        topPiCharacterAt_le_aleph0_iff.mpr ⟨_, isLocalPiBase_nonempty_open _, to_countable _⟩
      exact hcard.not_ge ((hπ _).trans hc)
    have hc := isCompact_iff_compactSpace.mp hF.isCompact
    rcases h F hi hc inferInstance with ⟨⟨g, hg⟩⟩ | ⟨x, hx⟩ | ⟨⟨u, x, hu, ht⟩⟩
    · exact containsBetaNat_iff_cubeFamily.mp ⟨_, IsEmbedding.subtypeVal.comp hg⟩
    · exact (hcard.not_ge ((hπ x).trans hx)).elim
    · exact (hn ⟨⟨Subtype.val ∘ u, x.val, Subtype.val_injective.comp hu,
        (continuous_subtypeVal.tendsto x).comp ht⟩⟩).elim
  · intro h X _ _ hc ht
    by_cases hseq : HasNontrivialConvergentSequence X
    · exact Or.inr (Or.inr hseq)
    by_cases hπ : ∃ x : X, topPiCharacterAt X x ≤ ℵ₀
    · exact Or.inr (Or.inl hπ)
    obtain ⟨K, hK, f, hf, hs⟩ :=
      exists_isClosed_surjective_cantorCube_omegaOne (X := X) (not_exists.mp hπ)
    obtain ⟨D, hD, hd⟩ := cubeFamily_of_surjection hK hf hs
    refine Or.inl (containsBetaNat_iff_cubeFamily.mpr (h X hc ht hseq ⟨D, hD, ?_⟩))
    rw [← le_aleph0_iff_set_countable, hd, not_le]
    exact aleph0_lt_mk_iff.mpr inferInstance

end TopologyByExample.OpenProblems.Solutions.TbeOp0562

end
end _Consolidated_006

-- Source: TbeOp0596.lean
section _Consolidated_007

/-!
# TBE-OP-0596: Fixed-point-free homeomorphisms of compact zero-dimensional homogeneous spaces

We disprove `PearlTopologyProceedings1.PearlH06InfiniteHomogCompactZeroDimHomeoFPP` (van Douwen's
Problem H6 in Pearl, *Problems from Topology Proceedings*, 2003, p. 35): no infinite (in fact, no
nontrivial) compact Hausdorff zero-dimensional homogeneous space has the fixed-point property for
autohomeomorphisms.

## Proof overview

Let `X` be a nontrivial compact Hausdorff zero-dimensional homogeneous space.

1. **Clopen swap involution (`clopenSwap`):** Given a clopen set `C ⊆ X` and an autohomeomorphism
   `h : X ≃ₜ X` with `Disjoint C (h '' C)`, the piecewise map swapping `C` with `h '' C` via `h`
   and `h.symm` and fixing `(C ∪ h '' C)ᶜ` is a homeomorphic involution of `X`.
2. **Finite clopen displacing cover:** For each `x ∈ X`, nontriviality, homogeneity, the Hausdorff
   property, and zero-dimensionality yield a clopen neighborhood `C x` of `x` and `h x : X ≃ₜ X`
   with `Disjoint (C x) (h x '' C x)`. Compactness extracts a finite subcover `{C x | x ∈ s}`.
3. **Induction over the finite cover:** By induction on `t : Finset X`, we build a clopen set
   `A ⊇ ⋃ x ∈ t, C x` and `f : X ≃ₜ X` with `∀ y ∈ A, f y ≠ y` and `∀ y ∉ A, f y = y`. To absorb
   `V := C a` (with displacing homeomorphism `h := h a`), split `D := V \ A` into clopen sets
   `D₁ := D ∩ h ⁻¹' Aᶜ` and `D₂ := D ∩ h ⁻¹' A`. First composing `f` with the clopen swap of `D₁`
   expands the moving set to `A' := A ∪ D₁ ∪ h '' D₁` (disjoint from `D₂`, with `h '' D₂ ⊆ A'`);
   then composing with the clopen swap of `D₂` expands the moving set to `A' ∪ D₂ ⊇ A ∪ V`.
4. Taking `t = s` gives `A = univ` and hence a fixed-point-free autohomeomorphism of `X`.

This file was written by Antigravity (Google's AI model) working under the direction of
Evgenii Pavlov.
-/

@[expose] public noncomputable section

namespace TopologyByExample.OpenProblems.Solutions.TbeOp0596

open TopologyByExample TopologyByExample.OpenProblems
open Filter Set Topology

section ClopenSwap

variable {X : Type*} [TopologicalSpace X]

private def clopenSwapFun (h : X ≃ₜ X) (C : Set X) (x : X) : X :=
  open Classical in
  if x ∈ C then h x else if x ∈ h '' C then h.symm x else x

private lemma clopenSwapFun_of_mem {h : X ≃ₜ X} {C : Set X} {x : X} (hx : x ∈ C) :
    clopenSwapFun h C x = h x := by
  classical
  simp only [clopenSwapFun, hx, ↓reduceIte]

private lemma clopenSwapFun_of_mem_image {h : X ≃ₜ X} {C : Set X}
    (hdisj : Disjoint C (h '' C)) {x : X} (hx : x ∈ h '' C) :
    clopenSwapFun h C x = h.symm x := by
  classical
  have hxC : x ∉ C := fun hmem => Set.disjoint_left.mp hdisj hmem hx
  simp only [clopenSwapFun, hxC, ↓reduceIte, hx]

private lemma clopenSwapFun_of_not_mem {h : X ≃ₜ X} {C : Set X} {x : X}
    (hxC : x ∉ C) (hxhC : x ∉ h '' C) :
    clopenSwapFun h C x = x := by
  classical
  simp only [clopenSwapFun, hxC, ↓reduceIte, hxhC]

private lemma clopenSwapFun_involutive {h : X ≃ₜ X} {C : Set X}
    (hdisj : Disjoint C (h '' C)) :
    Function.Involutive (clopenSwapFun h C) := by
  intro x
  by_cases hxC : x ∈ C
  · have hmem : h x ∈ h '' C := ⟨x, hxC, rfl⟩
    rw [clopenSwapFun_of_mem hxC, clopenSwapFun_of_mem_image hdisj hmem, h.symm_apply_apply]
  · by_cases hxhC : x ∈ h '' C
    · rcases hxhC with ⟨y, hyC, rfl⟩
      have hmem : h y ∈ h '' C := ⟨y, hyC, rfl⟩
      rw [clopenSwapFun_of_mem_image hdisj hmem, h.symm_apply_apply, clopenSwapFun_of_mem hyC]
    · rw [clopenSwapFun_of_not_mem hxC hxhC, clopenSwapFun_of_not_mem hxC hxhC]

private lemma continuous_clopenSwapFun {h : X ≃ₜ X} {C : Set X}
    (hC : IsClopen C) (hdisj : Disjoint C (h '' C)) :
    Continuous (clopenSwapFun h C) := by
  have hhC : IsClopen (h '' C) := by
    rw [Homeomorph.image_eq_preimage_symm]
    exact hC.preimage h.symm.continuous
  rw [continuous_iff_continuousAt]
  intro x
  by_cases hxC : x ∈ C
  · refine (h.continuous.continuousAt (x := x)).congr ?_
    filter_upwards [hC.isOpen.mem_nhds hxC] with y hy
    exact (clopenSwapFun_of_mem hy).symm
  · by_cases hxhC : x ∈ h '' C
    · refine (h.symm.continuous.continuousAt (x := x)).congr ?_
      filter_upwards [hhC.isOpen.mem_nhds hxhC] with y hy
      exact (clopenSwapFun_of_mem_image hdisj hy).symm
    · have hU : IsOpen (C ∪ h '' C)ᶜ := (hC.isClosed.union hhC.isClosed).isOpen_compl
      have hxU : x ∈ (C ∪ h '' C)ᶜ := by
        simp only [compl_sup, mem_inter_iff, mem_compl_iff, hxC, not_false_eq_true, hxhC, and_self]
      refine (continuous_id.continuousAt (x := x)).congr ?_
      filter_upwards [hU.mem_nhds hxU] with y hy
      simp only [mem_compl_iff, mem_union, not_or] at hy
      exact (clopenSwapFun_of_not_mem hy.1 hy.2).symm

private def clopenSwap (h : X ≃ₜ X) (C : Set X) (hC : IsClopen C)
    (hdisj : Disjoint C (h '' C)) : X ≃ₜ X where
  toFun := clopenSwapFun h C
  invFun := clopenSwapFun h C
  left_inv := clopenSwapFun_involutive hdisj
  right_inv := clopenSwapFun_involutive hdisj
  continuous_toFun := continuous_clopenSwapFun hC hdisj
  continuous_invFun := continuous_clopenSwapFun hC hdisj

private lemma map_mem_iff_of_eq_outside {A : Set X} {f : X ≃ₜ X}
    (hmove : ∀ y ∈ A, f y ≠ y) (hfix : ∀ y ∉ A, f y = y) (y : X) :
    f y ∈ A ↔ y ∈ A := by
  constructor
  · intro hfy
    by_contra hy
    rw [hfix y hy] at hfy
    exact hy hfy
  · intro hy
    by_contra hfy
    have hff : f (f y) = f y := hfix (f y) hfy
    exact hmove y hy (f.injective hff)

private lemma exists_clopen_disjoint_image [Nontrivial X] [T2Space X] [ZeroDimensionalSpace X]
    (hHom : IsHomogeneousSpace X) (x : X) :
    ∃ (C : Set X) (h : X ≃ₜ X), IsClopen C ∧ x ∈ C ∧ Disjoint C (h '' C) := by
  obtain ⟨y, hyx⟩ := exists_ne x
  obtain ⟨h, hxy⟩ := hHom x y
  obtain ⟨U, V, hU, hV, hxU, hyV, hUV⟩ := t2_separation (Ne.symm hyx)
  have hW_open : IsOpen (U ∩ h ⁻¹' V) := hU.inter (hV.preimage h.continuous)
  have hxW : x ∈ U ∩ h ⁻¹' V := ⟨hxU, by simpa only [mem_preimage, hxy] using hyV⟩
  obtain ⟨C, hC_clopen, hxC, hCW⟩ := exists_isClopen_mem_of_isOpen hW_open hxW
  refine ⟨C, h, hC_clopen, hxC, ?_⟩
  rw [Set.disjoint_left]
  intro z hzC hzhC
  rcases hzhC with ⟨w, hwC, rfl⟩
  exact Set.disjoint_left.mp hUV (hCW hzC).1 (hCW hwC).2

private lemma exists_clopen_moving_cover
    (C : X → Set X) (h : X → (X ≃ₜ X))
    (hC : ∀ x, IsClopen (C x)) (hdisj : ∀ x, Disjoint (C x) (h x '' C x)) :
    ∀ t : Finset X,
      ∃ (A : Set X) (f : X ≃ₜ X),
        IsClopen A ∧ (⋃ x ∈ t, C x) ⊆ A ∧
        (∀ y ∈ A, f y ≠ y) ∧ (∀ y ∉ A, f y = y) := by
  classical
  intro t
  induction t using Finset.induction_on with
  | empty =>
    refine ⟨∅, Homeomorph.refl X, isClopen_empty, by simp, ?_, ?_⟩
    · intro y hy; exact False.elim hy
    · intro y _; rfl
  | @insert a s _ ih =>
    rcases ih with ⟨A, f, hA, hsA, hf_move, hf_fix⟩
    have hf_mem : ∀ y, f y ∈ A ↔ y ∈ A := map_mem_iff_of_eq_outside hf_move hf_fix
    set V := C a
    set ha := h a
    have hV : IsClopen V := hC a
    have hV_disj : Disjoint V (ha '' V) := hdisj a
    set D := V \ A
    set D₁ := D ∩ ha ⁻¹' Aᶜ
    set D₂ := D ∩ ha ⁻¹' A
    have hD : IsClopen D := hV.diff hA
    have hD₁ : IsClopen D₁ := hD.inter (hA.compl.preimage ha.continuous)
    have hD₂ : IsClopen D₂ := hD.inter (hA.preimage ha.continuous)
    have hD₁_sub_V : D₁ ⊆ V := fun y hy => hy.1.1
    have hD₂_sub_V : D₂ ⊆ V := fun y hy => hy.1.1
    have hdisj₁ : Disjoint D₁ (ha '' D₁) :=
      hV_disj.mono hD₁_sub_V (image_mono hD₁_sub_V)
    have hdisj₂ : Disjoint D₂ (ha '' D₂) :=
      hV_disj.mono hD₂_sub_V (image_mono hD₂_sub_V)
    have hhD₁_clopen : IsClopen (ha '' D₁) := by
      rw [Homeomorph.image_eq_preimage_symm]
      exact hD₁.preimage ha.symm.continuous
    -- Step 1: compose `f` with the clopen swap of `D₁` to cover `A' := A ∪ D₁ ∪ ha '' D₁`.
    set σ₁ := clopenSwap ha D₁ hD₁ hdisj₁
    set g := f.trans σ₁
    set A' := A ∪ D₁ ∪ ha '' D₁
    have hA' : IsClopen A' := (hA.union hD₁).union hhD₁_clopen
    have hg_move : ∀ y ∈ A', g y ≠ y := by
      intro y hy
      rcases hy with (hyA | hyD₁) | hyhD₁
      · have hfyA : f y ∈ A := (hf_mem y).mpr hyA
        have hfy_not_D₁ : f y ∉ D₁ := fun hmem => hmem.1.2 hfyA
        have hfy_not_hD₁ : f y ∉ ha '' D₁ := by
          rintro ⟨z, hz, hzeq⟩
          exact hz.2 (hzeq ▸ hfyA)
        change clopenSwapFun ha D₁ (f y) ≠ y
        rw [clopenSwapFun_of_not_mem hfy_not_D₁ hfy_not_hD₁]
        exact hf_move y hyA
      · have hy_not_A : y ∉ A := hyD₁.1.2
        change clopenSwapFun ha D₁ (f y) ≠ y
        rw [hf_fix y hy_not_A, clopenSwapFun_of_mem hyD₁]
        intro heq
        exact Set.disjoint_left.mp hdisj₁ hyD₁ ⟨y, hyD₁, heq⟩
      · have hy_not_A : y ∉ A := by
          rcases hyhD₁ with ⟨z, hz, rfl⟩
          exact hz.2
        change clopenSwapFun ha D₁ (f y) ≠ y
        rw [hf_fix y hy_not_A, clopenSwapFun_of_mem_image hdisj₁ hyhD₁]
        intro heq
        rcases hyhD₁ with ⟨z, hz, rfl⟩
        rw [ha.symm_apply_apply] at heq
        exact Set.disjoint_left.mp hdisj₁ hz ⟨z, hz, heq.symm⟩
    have hg_fix : ∀ y ∉ A', g y = y := by
      intro y hy
      have hyA : y ∉ A := fun hmem => hy (Or.inl (Or.inl hmem))
      have hyD₁ : y ∉ D₁ := fun hmem => hy (Or.inl (Or.inr hmem))
      have hyhD₁ : y ∉ ha '' D₁ := fun hmem => hy (Or.inr hmem)
      change clopenSwapFun ha D₁ (f y) = y
      rw [hf_fix y hyA, clopenSwapFun_of_not_mem hyD₁ hyhD₁]
    have hg_mem : ∀ y, g y ∈ A' ↔ y ∈ A' := map_mem_iff_of_eq_outside hg_move hg_fix
    -- `D₂` is disjoint from `A'`, and `ha '' D₂ ⊆ A ⊆ A'`.
    have hD₂_disj_A' : Disjoint D₂ A' := by
      rw [Set.disjoint_left]
      intro y hyD₂ hyA'
      rcases hyA' with (hyA | hyD₁) | hyhD₁
      · exact hyD₂.1.2 hyA
      · exact hyD₁.2 hyD₂.2
      · exact Set.disjoint_left.mp hV_disj (hD₂_sub_V hyD₂) (image_mono hD₁_sub_V hyhD₁)
    have hhD₂_sub_A' : ha '' D₂ ⊆ A' := by
      rintro _ ⟨z, hz, rfl⟩
      exact Or.inl (Or.inl hz.2)
    -- Step 2: compose `g` with the clopen swap of `D₂` to cover `A'' := A' ∪ D₂`.
    set σ₂ := clopenSwap ha D₂ hD₂ hdisj₂
    set f' := g.trans σ₂
    set A'' := A' ∪ D₂
    refine ⟨A'', f', hA'.union hD₂, ?_, ?_, ?_⟩
    · intro y hy
      simp only [mem_iUnion, Finset.mem_insert] at hy
      rcases hy with ⟨x, rfl | hxs, hyx⟩
      · by_cases hyA : y ∈ A
        · exact Or.inl (Or.inl (Or.inl hyA))
        · by_cases hhayA : ha y ∈ A
          · exact Or.inr ⟨⟨hyx, hyA⟩, hhayA⟩
          · exact Or.inl (Or.inl (Or.inr ⟨⟨hyx, hyA⟩, hhayA⟩))
      · exact Or.inl (Or.inl (Or.inl (hsA (mem_biUnion hxs hyx))))
    · intro y hy
      rcases hy with hyA' | hyD₂
      · have hgyA' : g y ∈ A' := (hg_mem y).mpr hyA'
        have hgy_not_D₂ : g y ∉ D₂ := fun hmem => Set.disjoint_left.mp hD₂_disj_A' hmem hgyA'
        change clopenSwapFun ha D₂ (g y) ≠ y
        by_cases hgy_hD₂ : g y ∈ ha '' D₂
        · rw [clopenSwapFun_of_mem_image hdisj₂ hgy_hD₂]
          rcases hgy_hD₂ with ⟨z, hz, hzeq⟩
          rw [← hzeq, ha.symm_apply_apply]
          intro heq
          exact Set.disjoint_left.mp hD₂_disj_A' (heq ▸ hz) hyA'
        · rw [clopenSwapFun_of_not_mem hgy_not_D₂ hgy_hD₂]
          exact hg_move y hyA'
      · have hy_not_A' : y ∉ A' := fun hmem => Set.disjoint_left.mp hD₂_disj_A' hyD₂ hmem
        change clopenSwapFun ha D₂ (g y) ≠ y
        rw [hg_fix y hy_not_A', clopenSwapFun_of_mem hyD₂]
        intro heq
        exact Set.disjoint_left.mp hdisj₂ hyD₂ ⟨y, hyD₂, heq⟩
    · intro y hy
      have hyA' : y ∉ A' := fun hmem => hy (Or.inl hmem)
      have hyD₂ : y ∉ D₂ := fun hmem => hy (Or.inr hmem)
      have hyhD₂ : y ∉ ha '' D₂ := fun hmem => hyA' (hhD₂_sub_A' hmem)
      change clopenSwapFun ha D₂ (g y) = y
      rw [hg_fix y hyA', clopenSwapFun_of_not_mem hyD₂ hyhD₂]

private theorem exists_fixed_point_free_homeo [Nontrivial X] [CompactSpace X] [T2Space X]
    [ZeroDimensionalSpace X] (hHom : IsHomogeneousSpace X) :
    ∃ f : X ≃ₜ X, ∀ x : X, f x ≠ x := by
  choose C h hC hxC hdisj using exists_clopen_disjoint_image hHom
  have hcov : (univ : Set X) ⊆ ⋃ x, C x := fun x _ => mem_iUnion.mpr ⟨x, hxC x⟩
  obtain ⟨s, hs⟩ := isCompact_univ.elim_finite_subcover C (fun x => (hC x).isOpen) hcov
  obtain ⟨A, f, _, hsA, hf_move, _⟩ := exists_clopen_moving_cover C h hC hdisj s
  exact ⟨f, fun x => hf_move x (hsA (hs (mem_univ x)))⟩

end ClopenSwap

/-- **TBE-OP-0596** is false: every infinite (indeed, every nontrivial) compact Hausdorff
zero-dimensional homogeneous space admits a fixed-point-free autohomeomorphism. -/
theorem disproved :
    ¬ PearlTopologyProceedings1.PearlH06InfiniteHomogCompactZeroDimHomeoFPP := by
  rintro ⟨X, tX, hInf, hComp, hT2, hZD, hHom, hFPP⟩
  let _ : TopologicalSpace X := tX
  have _ : Infinite X := hInf
  have _ : CompactSpace X := hComp
  have _ : T2Space X := hT2
  have _ : ZeroDimensionalSpace X := hZD
  obtain ⟨f, hf⟩ := exists_fixed_point_free_homeo hHom
  obtain ⟨x, hx⟩ := hFPP f
  exact hf x hx

end TopologyByExample.OpenProblems.Solutions.TbeOp0596

end
end _Consolidated_007

-- Source: TbeOp1049.lean
section _Consolidated_008

/-!
# TBE-OP-1049: linearly many pairwise complementary `T₀` topologies on a finite set

We prove `proved : PearlNewClassicWatsonLinearLowerBoundFiniteT0`, a positive answer to Watson's
Problem 2 in the New Classic Problems section of Pearl's *Topology Proceedings* problem list
(p. 103): with `ε = 1 / 20`, every `n`-element set with `n ≥ 2` carries at least `ε · n` pairwise
complementary `T₀` topologies (two topologies are complementary when their join is discrete and
their meet is indiscrete).

For `n ≥ 10` put `k = ⌊n / 10⌋` and use the points `a(j, s)`, `b(j, s)` (`j < k`) and `c(t, s)`
(`t < 3k`), `s ∈ Bool`, plus `n - 10k` filler points. For each `i < k` the `i`-th topology is the
Alexandrov topology (upper sets) of a partial order with two strands, each with a least point
(`a(i, s)`), a greatest point (`b(i, 1 - s)`) and three middle levels whose comparabilities are
governed by the keys `i + 2 * j` and `j + 2 * i`. A case analysis (`exclusive`) shows that every
strict comparison occurs in at most one of the orders, so the join of two of the topologies is
discrete; the paths `b(i, s) → c(j + 2i, s) → a(j, s) → a(i, s)` show that a nonempty set open in
two of them is everything, so their meet is indiscrete. For `2 ≤ n < 10` a single discrete
topology suffices.

For sufficiently large sizes, Brown and Watson, *Mutually complementary partial orders*,
Discrete Math. 113 (1993), 27–39, give a lower bound of order n/log n and an upper
bound of 0.486n.

The construction and the proof were found and formalized by an AI model (OpenAI's Codex,
GPT-6.2 Astra) and checked by Claude agents and by Lean. No published source recording this
answer was found; the result is not claimed as new and may well be known.

This file was written by Codex (OpenAI's AI model, GPT-6.2 Astra) and checked and edited by
Claude (Anthropic's AI model), working under the direction of Lucas Wiman (lucaswiman).
-/

@[expose] public noncomputable section

open Set TopologicalSpace

namespace TopologyByExample.OpenProblems.Solutions.TbeOp1049

private inductive Point (k r : ℕ) where
  | a (j : Fin k) (s : Bool)
  | b (j : Fin k) (s : Bool)
  | c (j : Fin (3 * k)) (s : Bool)
  | extra (j : Fin r)
  deriving DecidableEq, Fintype

private def strand {k r} (i : Fin k) : Point k r → Bool
  | .a _ s => s
  | .b j s => if i = j then !s else s
  | .c _ s => s
  | .extra _ => false

private def level {k r} (i : Fin k) : Point k r → ℕ
  | .a j _ => if i = j then 0 else 3
  | .b j _ => if i = j then 4 else 1
  | .c .. | .extra .. => 2

private def key {k r} (i : Fin k) : Point k r → Option ℕ
  | .a j _ => some (j.val + 2 * i.val)
  | .b j _ => some (i.val + 2 * j.val)
  | .c j _ => some j.val
  | .extra _ => none

private def Step {k r} (i : Fin k) (x y : Point k r) : Prop :=
  strand i x = strand i y ∧ level i x < level i y ∧
    (level i x = 0 ∨ level i y = 4 ∨ key i x = key i y)

private def Rel {k r} (i : Fin k) (x y : Point k r) : Prop := x = y ∨ Step i x y

private theorem level_le {k r} (i : Fin k) (x : Point k r) : level i x ≤ 4 := by
  cases x <;> simp only [level] <;> (try split) <;> decide

private theorem rel_trans {k r} {i : Fin k} {x y z : Point k r} :
    Rel i x y → Rel i y z → Rel i x z := by
  rintro (rfl | ⟨h₁, h₂, h₃⟩) (rfl | ⟨h₄, h₅, h₆⟩)
  · exact Or.inl rfl
  · exact Or.inr ⟨h₄, h₅, h₆⟩
  · exact Or.inr ⟨h₁, h₂, h₃⟩
  refine Or.inr ⟨h₁.trans h₄, h₂.trans h₅, ?_⟩
  have := level_le i z
  grind

private theorem exclusive {k r} {i j : Fin k} (hij : i ≠ j) (x y : Point k r) :
    Step i x y → Step j x y → False := by
  have hne : i.val ≠ j.val := fun e => hij (Fin.ext e)
  cases x <;> cases y <;>
    simp only [Step, strand, level, key, Option.some.injEq] <;>
    (try split_ifs) <;> grind

private theorem from_bottom {k r} (i : Fin k) (x : Point k r) :
    Rel i (.a i (strand i x)) x := by
  cases x with
  | a j s => by_cases h : i = j <;> simp [Rel, Step, strand, level, h]
  | b j s => by_cases h : i = j <;> simp [Rel, Step, strand, level, h]
  | c j s => simp only [Rel, strand, reduceCtorEq, Step, level, ↓reduceIte, Order.lt_two_iff,
      zero_le, Nat.reduceEqDiff, false_or, true_or, and_self, or_true]
  | extra j => simp only [Rel, strand, reduceCtorEq, Step, level, ↓reduceIte, Order.lt_two_iff,
      zero_le, Nat.reduceEqDiff, false_or, true_or, and_self, or_true]

private theorem to_top {k r} (i : Fin k) (x : Point k r) :
    Rel i x (.b i (!(strand i x))) := by
  cases x with
  | a j s => by_cases h : i = j <;> simp [Rel, Step, strand, level, h]
  | b j s => by_cases h : i = j <;> simp [Rel, Step, strand, level, h]
  | c j s => simp only [Rel, strand, reduceCtorEq, Step, ↓reduceIte, Bool.not_not, level,
      Nat.reduceLT, OfNat.ofNat_ne_zero, true_or, or_true, and_self]
  | extra j => simp only [Rel, strand, Bool.not_false, reduceCtorEq, Step, ↓reduceIte,
      Bool.not_true, level, Nat.reduceLT, OfNat.ofNat_ne_zero, true_or, or_true, and_self]

private def bridge {k} (i j : Fin k) : Fin (3 * k) := ⟨i.val + 2 * j.val, by omega⟩

private theorem top_to_bridge {k r} {i j : Fin k} (hij : i ≠ j) (s : Bool) :
    Rel j (.b i s : Point k r) (.c (bridge j i) s) := by
  simp only [Rel, bridge, reduceCtorEq, Step, strand, Ne.symm hij, ↓reduceIte, level,
      Order.lt_two_iff, Std.le_refl, one_ne_zero, Nat.reduceEqDiff, key, or_true, and_self]

private theorem bridge_to_bottom {k r} {i j : Fin k} (hij : i ≠ j) (s : Bool) :
    Rel i (.c (bridge j i) s : Point k r) (.a j s) := by
  simp only [Rel, bridge, reduceCtorEq, Step, strand, level, hij, ↓reduceIte, Nat.lt_add_one,
      OfNat.ofNat_ne_zero, Nat.reduceEqDiff, key, or_true, and_self]

private theorem all_of_both {k r} {i j : Fin k} (hij : i ≠ j) (U : Set (Point k r))
    (hi : ∀ x ∈ U, ∀ y, Rel i x y → y ∈ U) (hj : ∀ x ∈ U, ∀ y, Rel j x y → y ∈ U)
    (hne : U.Nonempty) : U = univ := by
  obtain ⟨x, hx⟩ := hne
  have cross (s : Bool) (ht : Point.b i s ∈ U) : Point.a i s ∈ U := by
    have hc := hj _ ht _ (top_to_bridge hij s)
    have ha := hi _ hc _ (bridge_to_bottom hij s)
    exact hj _ ha _ (from_bottom j (Point.a i s))
  have first := cross _ (hi _ hx _ (to_top i x))
  have second := cross _ (hi _ first _ (to_top i _))
  apply eq_univ_of_forall
  intro y
  apply hi _ _ _ (from_bottom i y)
  change Point.a i (!!(strand i x)) ∈ U at second
  cases hs : strand i x <;> cases ht : strand i y <;> simp_all

@[instance_reducible] private def topology {α : Type} {k r} (e : α ≃ Point k r) (i : Fin k) :
    TopologicalSpace α where
  IsOpen U := ∀ x ∈ U, ∀ y, Rel i (e x) (e y) → y ∈ U
  isOpen_univ := by simp
  isOpen_inter _ _ hU hV x hx y h := ⟨hU x hx.1 y h, hV x hx.2 y h⟩
  isOpen_sUnion _ h x hx y hxy := by
    obtain ⟨U, hU, hxU⟩ := hx
    exact mem_sUnion.mpr ⟨U, hU, h _ hU _ hxU _ hxy⟩

private def cone {α : Type} {k r} (e : α ≃ Point k r) (i : Fin k) (x : α) : Set α :=
  {y | Rel i (e x) (e y)}

private theorem open_cone {α : Type} {k r} (e : α ≃ Point k r) (i : Fin k) (x : α) :
    @IsOpen α (topology e i) (cone e i x) := fun _ h _ h' => rel_trans h h'

private theorem t0 {α : Type} {k r} (e : α ≃ Point k r) (i : Fin k) :
    @T0Space α (topology e i) := by
  let := topology e i
  constructor
  intro x y h
  have hxy := (inseparable_iff_forall_isOpen.mp h _ (open_cone e i x)).mp (Or.inl rfl)
  have hyx := (inseparable_iff_forall_isOpen.mp h _ (open_cone e i y)).mpr (Or.inl rfl)
  apply e.injective
  rcases hxy with he | ⟨_, hlt, _⟩
  · exact he
  rcases hyx with he | ⟨_, hgt, _⟩
  · exact he.symm
  exact (lt_asymm hlt hgt).elim

private theorem complement {α : Type} {k r} (e : α ≃ Point k r) {i j : Fin k} (hij : i ≠ j) :
    topology e i ⊓ topology e j = ⊥ ∧ topology e i ⊔ topology e j = ⊤ := by
  constructor
  · apply eq_bot_of_singletons_open
    intro x
    have heq : cone e i x ∩ cone e j x = {x} := by
      ext y
      constructor
      · rintro ⟨he | hi, he' | hj⟩
        · exact (e.injective he).symm
        · exact (e.injective he).symm
        · exact (e.injective he').symm
        · exact (exclusive hij _ _ hi hj).elim
      · rintro rfl
        exact ⟨Or.inl rfl, Or.inl rfl⟩
    rw [← heq]
    let := topology e i ⊓ topology e j
    exact ((open_cone e i x).mono inf_le_left).inter ((open_cone e j x).mono inf_le_right)
  · apply top_unique
    intro U hU
    rcases U.eq_empty_or_nonempty with h | hne
    · exact (isOpen_top_iff U).mpr (Or.inl h)
    apply (isOpen_top_iff U).mpr ∘ Or.inr
    have h := all_of_both hij (e.symm ⁻¹' U)
      (fun x hx y hxy => hU.1 _ hx _ (by simpa only [Equiv.apply_symm_apply] using hxy))
      (fun x hx y hxy => hU.2 _ hx _ (by simpa using hxy)) (hne.preimage e.symm.surjective)
    exact eq_univ_of_forall fun x => by
      have := eq_univ_iff_forall.mp h (e x)
      simpa only [mem_preimage, Equiv.symm_apply_apply] using this

private theorem point_card (k r : ℕ) : Fintype.card (Point k r) = 10 * k + r := by
  let e : Point k r ≃ ((Fin k × Bool) ⊕ (Fin k × Bool) ⊕ (Fin (3 * k) × Bool) ⊕ Fin r) :=
    { toFun := fun
        | .a j s => .inl (j, s)
        | .b j s => .inr (.inl (j, s))
        | .c j s => .inr (.inr (.inl (j, s)))
        | .extra j => .inr (.inr (.inr j))
      invFun := fun
        | .inl (j, s) => .a j s
        | .inr (.inl (j, s)) => .b j s
        | .inr (.inr (.inl (j, s))) => .c j s
        | .inr (.inr (.inr j)) => .extra j
      left_inv := by rintro (_ | _ | _ | _) <;> rfl
      right_inv := by rintro (⟨_, _⟩ | ⟨_, _⟩ | ⟨_, _⟩ | _) <;> rfl }
  rw [Fintype.card_congr e]
  simp only [Fintype.card_sum, Fintype.card_prod, Fintype.card_fin, Fintype.card_bool]
  omega

/-- Every finite set of size at least two has at least a twentieth as many pairwise
complementary T₀ topologies as points. -/
theorem proved : PearlTopologyProceedings1.PearlNewClassicWatsonLinearLowerBoundFiniteT0 := by
  refine ⟨1 / 20, by norm_num, ?_⟩
  intro n hn
  by_cases h : n < 10
  · refine ⟨1, fun _ => ⊥, ?_, fun _ => ?_, ?_⟩
    · have : (n : ℝ) < 10 := by exact_mod_cast h
      norm_num
      linarith
    · let : TopologicalSpace (Fin n) := ⊥
      have : DiscreteTopology (Fin n) := ⟨rfl⟩
      infer_instance
    · intro i j hij
      exact (hij (Subsingleton.elim i j)).elim
  · let k := n / 10
    let r := n % 10
    let e : Fin n ≃ Point k r := (Fintype.equivFinOfCardEq (by
      rw [point_card]
      exact Nat.div_add_mod n 10)).symm
    refine ⟨k, topology e, ?_, t0 e, fun _ _ => complement e⟩
    have hk : n ≤ 20 * k := by dsimp only [k]; omega
    have : (n : ℝ) ≤ 20 * (k : ℝ) := by exact_mod_cast hk
    linarith

end TopologyByExample.OpenProblems.Solutions.TbeOp1049

end
end _Consolidated_008

-- Source: TbeOp1278.lean
section _Consolidated_009

/-!
# A submetrizable pseudonormal space failing countable metacompactness

Nyikos asks for such a space in Classic Problem VII, Related Problem (1), part D,
in E. Pearl (ed.), *Problems from Topology Proceedings* (2003), p. 82 (PDF page 88).
The space of marked words, `TopologyByExample.MarkedWordSpace`, is a ZFC example.

This file was written by Codex (OpenAI's AI model) working under the direction of Evgenii Pavlov.
-/

public section

namespace TopologyByExample.OpenProblems.Solutions.TbeOp1278

/-- TBE-OP-1278. The space of marked words is a ZFC example. -/
theorem proved : PearlTopologyProceedings1.PearlClassic7SubmetrizablePseudonormalNonCmZfc :=
  ⟨MarkedWordSpace, inferInstance, inferInstance, inferInstance,
    MarkedWordSpace.not_countablyMetacompactSpace,
    fun _ _ hF hK hc hd ↦ PseudonormalSpace.out hc hF hK hd⟩

end TopologyByExample.OpenProblems.Solutions.TbeOp1278

end
end _Consolidated_009

-- Source: TbeOp4340.lean
section _Consolidated_010

/-!
# Expansiveness for a subgage does not pass to the full gage

Problem TBE-OP-4340 (Borges, Pearl's H15) asks: if `f : X → X` is `(θ, ξ)`-expansive for a subgage
`θ` of a uniform space, that is `p x y < ξ → p x y ≤ p (f x) (f y)` for every `p ∈ θ`, is `f`
also `(θ^{**}, ξ)`-expansive, with the same `ξ`, for every uniformly continuous pseudometric?

The answer is no. On the two-point discrete uniform space take for `θ` the single `0`–`1` metric
and `ξ = 1/2`: the hypothesis then only concerns pairs at distance `0`, so every map is
`(θ, 1/2)`-expansive, including a constant map. The uniformly continuous pseudometric equal to
`1/4` at distinct points is not preserved by a constant map. The space is separated and `θ` is
separating, as in Borges's standing assumptions. The only point is that `ξ` is kept fixed while
the full gage is closed under multiplication by positive constants, so the answer is elementary
for the question as printed, with the same `ξ` on both sides.

## References and sources

* C. R. Borges, *Topology Proc.* 12 (1987), Proposition 7, Definition 8(a) and the question on
  p. 52 (read).
* E. Pearl (ed.), *Problems from Topology Proceedings*, Topology Atlas, 2003, Contributed
  Problems H15 (read).

The example is the agents' own, a smaller variant of an example (a cyclic permutation of three
points) proposed by an AI model (OpenAI's Codex, GPT-6.2 Astra) asked for help on this problem, and
checked by the agents and by Lean. Not claimed as new; not checked by a human.

This file was written by Claude (Anthropic's AI model) working under the direction of
Lucas Wiman (lucaswiman).
-/

@[expose] public section

open Set Filter Uniformity

namespace TopologyByExample.OpenProblems.Solutions.TbeOp4340

/-- The `0`–`1` metric on `Bool`. -/
def d (x y : Bool) : ℝ := if x = y then 0 else 1

/-- The answer to Borges's question is negative. -/
theorem disproved : ¬ PearlTopologyProceedings1.PearlH15ExpansiveGageExtendsToFullGage := by
  intro h
  let _ : UniformSpace Bool := ⊥
  have hU : ∀ E : Set (Bool × Bool), E ∈ uniformity Bool ↔ ∀ x, (x, x) ∈ E := fun E => by
    change E ∈ 𝓟 SetRel.id ↔ _
    rw [mem_principal]
    refine ⟨fun hE x => hE rfl, ?_⟩
    rintro hE ⟨a, b⟩ hab
    obtain rfl : a = b := hab
    exact hE a
  have key := h Bool {d} (fun _ => false) (1 / 2) (by norm_num) ?_ ?_ ?_ (fun a b => d a b / 4)
    (by simp [d]) (by intro a b; unfold d; split_ifs <;> norm_num)
    (by intro a b; unfold d; split_ifs <;> simp_all [eq_comm])
    (by intro a b c; unfold d; split_ifs <;> simp_all)
    (fun ε hε => (hU _).2 fun x => by simp only [d, mem_ofPred_eq, ↓reduceIte, zero_div, hε])
    true false (by norm_num [d])
  · norm_num [d] at key
  · rintro p rfl
    refine ⟨by simp [d], fun x y => ?_, fun x y => ?_, fun x y z => ?_⟩ <;> unfold d <;>
      split_ifs <;> simp_all [eq_comm]
  · intro E
    rw [hU]
    constructor
    · intro hE
      refine ⟨{d}, 1 / 2, by norm_num, by simp, fun q hq => ?_⟩
      have := hq d (by simp only [Finset.mem_singleton])
      obtain ⟨a, b⟩ := q
      by_cases hab : a = b
      · subst hab; exact hE a
      · simp only [d, hab, ↓reduceIte, one_div] at this; norm_num at this
    · rintro ⟨F, ε, hε, hF, hsub⟩ x
      refine hsub fun p hp => ?_
      have := hF p hp
      rw [mem_singleton_iff] at this
      subst this
      simp only [d, ↓reduceIte, hε]
  · intro p hp x y hxy
    rw [mem_singleton_iff] at hp
    subst hp
    by_cases hxy' : x = y
    · subst hxy'; simp only [d, ↓reduceIte, Std.le_refl]
    · simp only [d, hxy', ↓reduceIte, one_div] at hxy; norm_num at hxy

end TopologyByExample.OpenProblems.Solutions.TbeOp4340

end
end _Consolidated_010
