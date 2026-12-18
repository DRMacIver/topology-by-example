/-
Copyright (c) 2026 David R. MacIver, contributors. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver, Evgenii Pavlov, Lucas Wiman, Deklan Webster
-/
module

import Mathlib.Analysis.Normed.Module.Convex
import Mathlib.Tactic
import Mathlib.Topology.LocallyFinite
import Mathlib.Topology.MetricSpace.Kuratowski
import Mathlib.Topology.MetricSpace.Thickening
import Mathlib.Topology.Semicontinuity.Hemicontinuity
import Mathlib.Topology.Semicontinuity.Michael
import Mathlib.Topology.TietzeExtension
public import TopologyByExample.OpenProblems.PearlTopologyProceedings1
import TopologyByExample.OpenProblems.Resolved.Helpers.GeneralLayer017
public import TopologyByExample.OpenProblems.Resolved.Helpers.GeneralLayer008
public import TopologyByExample.OpenProblems.Resolved.Helpers.GeneralLayer011
public import TopologyByExample.OpenProblems.Resolved.Helpers.KelleySpiral
import TopologyByExample.OpenProblems.Resolved.PearlTopologyProceedings1Part02
public import TopologyByExample.Theorems.ArcPathTools
public import TopologyByExample.Theorems.Consolidated.GeneralLayer034
import TopologyByExample.Theorems.Consolidated.GeneralLayer020
public import TopologyByExample.Theorems.Consolidated.GeneralLayer016
public import TopologyByExample.Theorems.Consolidated.GeneralLayer018
public import TopologyByExample.Theorems.Consolidated.GeneralLayer020
public import TopologyByExample.Theorems.Consolidated.GeneralLayer021
public import TopologyByExample.Theorems.Consolidated.TbeOp0219
import TopologyByExample.Theorems.TinyBundle010
import TopologyByExample.Theorems.SparseTwin004
import all TopologyByExample.OpenProblems.Resolved.PearlTopologyProceedings2

/-!
# Consolidated module `TopologyByExample.OpenProblems.Resolved.PearlTopologyProceedings1Part03`

Consolidated from 14 open-problem solution module(s).

This file was consolidated by Antigravity (Google's AI model) working under the direction
of David R. MacIver, who reviews it and is responsible for it.
-/

-- Source: TbeOp4345.lean
section _Consolidated_001

/-!
# TBE-OP-4345: the Stone–Čech compactification of a pseudocompact κ-metrizable space is
κ-metrizable (Chigogidze 1982; proof Kucharski–Turek, arXiv:1612.08838, Theorem 3.5)

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

namespace TopologyByExample.OpenProblems.Solutions.TbeOp4345

open Set Topology TopologyByExample

/-- Regular closed. -/
def RC {Z : Type*} [TopologicalSpace Z] (C : Set Z) : Prop := C = closure (interior C)

lemma rc_closure_open {Z : Type*} [TopologicalSpace Z] {O : Set Z} (hO : IsOpen O) :
    RC (closure O) := by
  unfold RC
  apply subset_antisymm
  · exact closure_mono (interior_maximal subset_closure hO)
  · exact closure_minimal interior_subset isClosed_closure

lemma rc_closure_sUnion {Z : Type*} [TopologicalSpace Z] {𝒞 : Set (Set Z)}
    (h : ∀ C ∈ 𝒞, RC C) : RC (closure (⋃₀ 𝒞)) := by
  have : closure (⋃₀ 𝒞) = closure (⋃ C ∈ 𝒞, interior C) := by
    apply subset_antisymm
    · apply closure_minimal _ isClosed_closure
      intro x hx
      obtain ⟨C, hC, hxC⟩ := hx
      have h' := h C hC
      unfold RC at h'
      rw [h'] at hxC
      exact closure_mono (subset_biUnion_of_mem (u := fun C => interior C) hC) hxC
    · exact closure_mono
        (iUnion₂_subset fun C hC => interior_subset.trans (subset_sUnion_of_mem hC))
  rw [this]
  exact rc_closure_open (isOpen_biUnion fun _ _ => isOpen_interior)

/-- Pseudocompact Dini lemma. -/
lemma exists_mem_closure_of_antitone {X : Type*} [TopologicalSpace X] [CompletelyRegularSpace X]
    [PseudocompactSpace X] {W : ℕ → Set X} (ho : ∀ n, IsOpen (W n))
    (hne : ∀ n, (W n).Nonempty) (hW : Antitone W) : ∃ z, ∀ n, z ∈ closure (W n) := by
  by_contra h
  push Not at h
  have hlf : LocallyFinite W := by
    intro z
    obtain ⟨N, hN⟩ := h z
    refine ⟨(closure (W N))ᶜ, isClosed_closure.isOpen_compl.mem_nhds hN, ?_⟩
    apply (Set.finite_lt_nat N).subset
    rintro m ⟨y, hy1, hy2⟩
    by_contra hm
    exact hy2 (subset_closure (hW (not_lt.1 hm) hy1))
  have hfin := finite_nonempty_locallyFinite_open hlf ho
  exact Set.infinite_univ (hfin.subset fun n _ => hne n)

section Beta

variable {X : Type} [TopologicalSpace X] [CompletelyRegularSpace X]

lemma isClosed_of_rc {Z : Type*} [TopologicalSpace Z] {F : Set Z} (hF : RC F) : IsClosed F := by
  unfold RC at hF
  rw [hF]; exact isClosed_closure

omit [CompletelyRegularSpace X] in
lemma rc_subset_closure_range {F : Set (StoneCech X)} (hF : RC F) :
    F ⊆ closure (F ∩ range (stoneCechUnit : X → StoneCech X)) := by
  have h1 : interior F ⊆ closure (interior F ∩ range (stoneCechUnit : X → StoneCech X)) :=
    Dense.open_subset_closure_inter denseRange_stoneCechUnit isOpen_interior
  exact (le_of_eq hF).trans ((closure_minimal h1 isClosed_closure).trans
    (closure_mono (inter_subset_inter_left _ interior_subset)))

lemma rc_preimage {F : Set (StoneCech X)} (hF : RC F) :
    RC ((stoneCechUnit : X → StoneCech X) ⁻¹' F) := by
  have hF' := hF
  unfold RC
  apply subset_antisymm
  · intro x hx
    have h1 : (stoneCechUnit : X → StoneCech X) ⁻¹' (interior F) ⊆
        interior ((stoneCechUnit : X → StoneCech X) ⁻¹' F) :=
      interior_maximal (preimage_mono interior_subset)
        (isOpen_interior.preimage continuous_stoneCechUnit)
    apply closure_mono h1
    rw [isInducing_stoneCechUnit.closure_eq_preimage_closure_image, image_preimage_eq_inter_range]
    have h2 : interior F ⊆ closure (interior F ∩ range (stoneCechUnit : X → StoneCech X)) :=
      Dense.open_subset_closure_inter denseRange_stoneCechUnit isOpen_interior
    exact ((le_of_eq hF').trans (closure_minimal h2 isClosed_closure)) hx
  · exact closure_minimal interior_subset ((isClosed_of_rc hF).preimage continuous_stoneCechUnit)

lemma preimage_closure_sUnion {𝒞' : Set (Set (StoneCech X))} (h : ∀ F ∈ 𝒞', RC F) :
    (stoneCechUnit : X → StoneCech X) ⁻¹' closure (⋃₀ 𝒞') =
      closure (⋃₀ (preimage (stoneCechUnit : X → StoneCech X) '' 𝒞')) := by
  conv_rhs => rw [isInducing_stoneCechUnit.closure_eq_preimage_closure_image]
  congr 1
  have : ⋃₀ (preimage (stoneCechUnit : X → StoneCech X) '' 𝒞') =
      (stoneCechUnit : X → StoneCech X) ⁻¹' ⋃₀ 𝒞' := by
    rw [sUnion_image, preimage_sUnion]
  rw [this, image_preimage_eq_inter_range]
  apply subset_antisymm
  · apply closure_minimal _ isClosed_closure
    apply sUnion_subset
    intro F hF
    exact (rc_subset_closure_range (h F hF)).trans
      (closure_mono (inter_subset_inter_left _ (subset_sUnion_of_mem hF)))
  · exact closure_mono inter_subset_left

omit [CompletelyRegularSpace X] in
lemma exists_ext [PseudocompactSpace X] (g : X → ℝ) (hg : Continuous g) (hg0 : ∀ x, 0 ≤ g x) :
    ∃ G : StoneCech X → ℝ, Continuous G ∧ (∀ x, G (stoneCechUnit x) = g x) ∧ ∀ p, 0 ≤ G p := by
  obtain ⟨b, hb⟩ := PseudocompactSpace.bddAbove_range (⟨g, hg⟩ : C(X, ℝ))
  let g' : X → Icc (0 : ℝ) b := fun x => ⟨g x, hg0 x, hb (mem_range_self x)⟩
  have hg' : Continuous g' := hg.subtype_mk _
  refine ⟨fun p => (stoneCechExtend hg' p).val,
    continuous_subtypeVal.comp (continuous_stoneCechExtend hg'), fun x => ?_,
    fun p => (stoneCechExtend hg' p).property.1⟩
  exact congrArg Subtype.val (congrFun (stoneCechExtend_extends hg') x)

end Beta

section KMetric

variable {X : Type} [TopologicalSpace X] [CompletelyRegularSpace X] [PseudocompactSpace X]
  {ρ : X → Set X → ℝ}
  (h0 : ∀ z C, 0 ≤ ρ z C)
  (h1 : ∀ C : Set X, C = closure (interior C) →
        (∀ z, ρ z C = 0 ↔ z ∈ C) ∧ Continuous (fun z => ρ z C))
  (h2 : ∀ C₁ C₂ : Set X, C₁ = closure (interior C₁) → C₂ = closure (interior C₂) →
        C₁ ⊆ C₂ → ∀ z, ρ z C₂ ≤ ρ z C₁)
  (h4 : ∀ 𝒞 : Set (Set X), 𝒞.Nonempty → (∀ C ∈ 𝒞, C = closure (interior C)) →
        (∀ A ∈ 𝒞, ∀ B ∈ 𝒞, A ⊆ B ∨ B ⊆ A) →
        ∀ z, ρ z (closure (⋃₀ 𝒞)) = sInf ((fun C => ρ z C) '' 𝒞))
include h4

omit [CompletelyRegularSpace X] [PseudocompactSpace X] in
lemma seqK4 (C : ℕ → Set X) (hC : ∀ n, RC (C n)) (hmono : Monotone C) (z : X) (ε : ℝ)
    (hε : ∀ n, ε ≤ ρ z (C n)) : ε ≤ ρ z (closure (⋃ n, C n)) := by
  rw [← sUnion_range, h4 (range C) (range_nonempty _) (by rintro _ ⟨n, rfl⟩; exact hC n)
    (by
      rintro _ ⟨m, rfl⟩ _ ⟨n, rfl⟩
      rcases le_total m n with h | h
      · exact Or.inl (hmono h)
      · exact Or.inr (hmono h)) z]
  apply le_csInf ((range_nonempty _).image _)
  rintro _ ⟨_, ⟨n, rfl⟩, rfl⟩
  exact hε n

include h0 h1 h2

lemma ccc (𝒜 : Set (Set X)) (hA : ∀ A ∈ 𝒜, IsOpen A ∧ A.Nonempty)
    (hd : 𝒜.PairwiseDisjoint id) : 𝒜.Countable := by
  classical
  by_contra hunc
  let r : Set X → Set X → Prop := WellOrderingRel
  let Cl : Set X → Set X := fun U => closure (⋃₀ {V ∈ 𝒜 | r V U})
  have hClRC : ∀ U, RC (Cl U) := fun U =>
    rc_closure_open (isOpen_sUnion fun V hV => (hA V hV.1).1)
  have hClmono : ∀ U U', (r U U' ∨ U = U') → Cl U ⊆ Cl U' := by
    rintro U U' (h | rfl)
    · apply closure_mono
      apply sUnion_mono
      rintro V ⟨hV, hr⟩
      exact ⟨hV, _root_.trans hr h⟩
    · exact le_rfl
  have hdisj : ∀ U ∈ 𝒜, Disjoint U (Cl U) := by
    intro U hU
    apply Disjoint.closure_right _ (hA U hU).1
    rw [disjoint_sUnion_right]
    rintro V ⟨hV, hr⟩
    exact hd hU hV (fun h => by subst h; exact irrefl _ hr)
  have hpos : ∀ U ∈ 𝒜, ∀ y ∈ U, 0 < ρ y (Cl U) := by
    intro U hU y hy
    refine lt_of_le_of_ne (h0 _ _) (fun h => ?_)
    have := ((h1 _ (hClRC U)).1 y).1 h.symm
    exact Set.disjoint_left.1 (hdisj U hU) hy this
  have hk : ∀ U : 𝒜, ∃ k : ℕ, ∃ y ∈ (U : Set X), 1 / ((k : ℝ) + 1) < ρ y (Cl U) := by
    intro U
    obtain ⟨y, hy⟩ := (hA U U.property).2
    obtain ⟨k, hk⟩ := exists_nat_one_div_lt (hpos U U.property y hy)
    exact ⟨k, y, hy, hk⟩
  choose k y hy hky using hk
  obtain ⟨n0, hS⟩ : ∃ n, {U : 𝒜 | k U = n}.Infinite := by
    by_contra hc
    push Not at hc
    apply hunc
    have hu : (univ : Set 𝒜).Countable := by
      have : (univ : Set 𝒜) = ⋃ n, {U : 𝒜 | k U = n} := by ext; simp only [mem_univ, mem_iUnion,
          mem_ofPred_eq, exists_eq']
      rw [this]
      exact countable_iUnion fun n => (hc n).countable
    rw [Set.countable_univ_iff, Set.countable_coe_iff] at hu
    exact hu
  let f := hS.natEmbedding
  let a : ℕ → Set X := fun n => ((f n : 𝒜) : Set X)
  have ha_inj : Function.Injective a := fun m n h =>
    f.injective (Subtype.ext (Subtype.ext h))
  obtain ⟨g, hg | hg⟩ := exists_increasing_or_nonincreasing_subseq r a
  swap
  · exfalso
    obtain ⟨n, hn⟩ := WellFounded.not_rel_apply_succ (r := r) (fun n => a (g n))
    have hne : a (g (n + 1)) ≠ a (g n) := fun h => by
      have := g.injective (ha_inj h); omega
    rcases trichotomous_of r (a (g (n + 1))) (a (g n)) with h | h | h
    · exact hn h
    · exact hne h
    · exact hg n (n + 1) (Nat.lt_succ_self n) h
  -- b is strictly increasing, all in the fibre k = n0
  let b : ℕ → 𝒜 := fun n => (f (g n) : 𝒜)
  have hbS : ∀ n, k (b n) = n0 := fun n => (f (g n)).property
  have hbr : ∀ m n, m < n → r (b m : Set X) (b n) := hg
  set ε : ℝ := 1 / ((n0 : ℝ) + 1) with hε_def
  have hε : 0 < ε := by positivity
  have hClb : Monotone (fun n => Cl (b n)) := by
    intro m n hmn
    rcases hmn.lt_or_eq with h | h
    · exact hClmono _ _ (Or.inl (hbr m n h))
    · subst h; exact le_rfl
  let V : ℕ → Set X := fun n => (b n : Set X) ∩ {x | ε < ρ x (Cl (b n))}
  let W : ℕ → Set X := fun n => ⋃ m ≥ n, V m
  have hWo : ∀ n, IsOpen (W n) := fun n =>
    isOpen_iUnion fun m => isOpen_iUnion fun _ => (hA _ (b m).property).1.inter
      (isOpen_lt continuous_const (h1 _ (hClRC _)).2)
  have hWne : ∀ n, (W n).Nonempty := by
    intro n
    refine ⟨y (b n), mem_iUnion₂.2 ⟨n, le_refl n, hy (b n), ?_⟩⟩
    have := hky (b n)
    rw [hbS n] at this
    exact this
  have hWa : Antitone W := by
    intro m n hmn x hx
    simp only [W, mem_iUnion] at hx ⊢
    obtain ⟨i, hi, hx⟩ := hx
    exact ⟨i, hmn.trans hi, hx⟩
  obtain ⟨z, hz⟩ := exists_mem_closure_of_antitone hWo hWne hWa
  have hzε : ∀ n, ε ≤ ρ z (Cl (b n)) := by
    intro n
    have hcl : closure (W n) ⊆ {x | ε ≤ ρ x (Cl (b n))} := by
      apply closure_minimal _ (isClosed_le continuous_const (h1 _ (hClRC _)).2)
      intro x hx
      simp only [W, mem_iUnion] at hx
      obtain ⟨m, hm, hxb, hxV⟩ := hx
      exact hxV.le.trans (h2 _ _ (hClRC _) (hClRC _) (hClb hm) x)
    exact hcl (hz n)
  have hD := seqK4 h4 (fun n => Cl (b n)) (fun n => hClRC _) hClb z ε hzε
  have hDRC : RC (closure (⋃ n, Cl (b n))) := by
    rw [← sUnion_range]; exact rc_closure_sUnion (by rintro _ ⟨n, rfl⟩; exact hClRC _)
  have hzD : z ∈ closure (⋃ n, Cl (b n)) := by
    apply closure_mono _ (hz 0)
    intro x hx
    simp only [W, mem_iUnion] at hx
    obtain ⟨m, _, hxb, _⟩ := hx
    refine mem_iUnion.2 ⟨m + 1, subset_closure ?_⟩
    exact ⟨b m, ⟨(b m).property, hbr m (m + 1) (Nat.lt_succ_self m)⟩, hxb⟩
  have := ((h1 _ hDRC).1 z).2 hzD
  linarith

/-- Uniform approximation along chains of regular closed sets. -/
lemma uniform (𝒞 : Set (Set X)) (hne : 𝒞.Nonempty) (hrc : ∀ C ∈ 𝒞, RC C)
    (hch : ∀ A ∈ 𝒞, ∀ B ∈ 𝒞, A ⊆ B ∨ B ⊆ A) (ε : ℝ) (hε : 0 < ε) :
    ∃ C ∈ 𝒞, ∀ x, ρ x C ≤ ρ x (closure (⋃₀ 𝒞)) + ε := by
  classical
  -- Step a: a countable subfamily with dense union
  let 𝒪 : Set (Set X) := {A | IsOpen A ∧ A.Nonempty ∧ ∃ C ∈ 𝒞, A ⊆ C}
  let S : Set (Set (Set X)) := {𝒜 | 𝒜 ⊆ 𝒪 ∧ 𝒜.PairwiseDisjoint id}
  obtain ⟨𝒜, h𝒜⟩ := zorn_subset S (by
    intro c hcS hc
    refine ⟨⋃₀ c, ⟨sUnion_subset fun t ht => (hcS ht).1, ?_⟩, fun s hs => subset_sUnion_of_mem hs⟩
    exact (pairwiseDisjoint_sUnion hc.directedOn).2 fun t ht => (hcS ht).2)
  have h𝒜S : 𝒜 ∈ S := h𝒜.prop
  have h𝒜c : 𝒜.Countable := ccc h0 h1 h2 h4 𝒜 (fun A hA => ⟨(h𝒜S.1 hA).1, (h𝒜S.1 hA).2.1⟩)
    h𝒜S.2
  have hcov : ∀ C ∈ 𝒞, C ⊆ closure (⋃₀ 𝒜) := by
    intro C hC
    by_contra hsub
    have hint : ¬ interior C ⊆ closure (⋃₀ 𝒜) := by
      intro h
      apply hsub
      have hC' := hrc C hC
      unfold RC at hC'
      rw [hC']
      exact closure_minimal h isClosed_closure
    obtain ⟨x, hxi, hxc⟩ := not_subset.1 hint
    let A' := interior C ∩ (closure (⋃₀ 𝒜))ᶜ
    have hA'S : insert A' 𝒜 ∈ S := by
      refine ⟨insert_subset ⟨isOpen_interior.inter isClosed_closure.isOpen_compl, ⟨x, hxi, hxc⟩,
        C, hC, inter_subset_left.trans interior_subset⟩ h𝒜S.1, ?_⟩
      refine pairwiseDisjoint_insert.2 ⟨h𝒜S.2, fun A hA _ => ?_⟩
      apply Set.disjoint_left.2
      intro y hy1 hy2
      exact hy1.2 (subset_closure (subset_sUnion_of_mem hA hy2))
    have hA'mem : A' ∈ 𝒜 := h𝒜.2 hA'S (subset_insert _ _) (mem_insert _ _)
    exact hxc (subset_closure (subset_sUnion_of_mem hA'mem ⟨hxi, hxc⟩))
  have hcof : ∀ A : 𝒜, ∃ C ∈ 𝒞, (A : Set X) ⊆ C := fun A => (h𝒜S.1 A.property).2.2
  choose cof hcof𝒞 hcofsub using hcof
  obtain ⟨C₀, hC₀⟩ := hne
  let 𝒞₀ : Set (Set X) := insert C₀ (range cof)
  have h𝒞₀c : 𝒞₀.Countable := by
    have : Countable 𝒜 := h𝒜c.to_subtype
    exact (countable_range cof).insert _
  obtain ⟨c, hc⟩ := h𝒞₀c.exists_eq_range (insert_nonempty _ _)
  have hc𝒞 : ∀ n, c n ∈ 𝒞 := by
    intro n
    have : c n ∈ 𝒞₀ := hc ▸ mem_range_self n
    rcases this with h | ⟨A, hA⟩
    · rw [h]; exact hC₀
    · rw [← hA]; exact hcof𝒞 A
  have hdense : ⋃₀ 𝒞 ⊆ closure (⋃ n, c n) := by
    apply sUnion_subset
    intro C hC
    refine (hcov C hC).trans (closure_mono ?_)
    intro x hx
    obtain ⟨A, hA, hxA⟩ := hx
    have : cof ⟨A, hA⟩ ∈ range c := hc ▸ (mem_insert_of_mem _ (mem_range_self _))
    obtain ⟨n, hn⟩ := this
    exact mem_iUnion.2 ⟨n, hn ▸ hcofsub ⟨A, hA⟩ hxA⟩
  -- Step b: an increasing sequence
  let step : ℕ → Set X → Set X := fun k Ck => Ck ∪ c (k + 1)
  let Cn : ℕ → Set X := fun n => Nat.rec (c 0) step n
  have hC0 : Cn 0 = c 0 := rfl
  have hCs : ∀ k, Cn (k + 1) = step k (Cn k) := fun k => rfl
  have hstep_mem : ∀ k, Cn k ∈ 𝒞 → step k (Cn k) ∈ 𝒞 := by
    intro k hk
    rcases hch _ (hc𝒞 (k + 1)) _ hk with h | h
    · change Cn k ∪ c (k + 1) ∈ 𝒞
      rw [union_eq_left.2 h]; exact hk
    · change Cn k ∪ c (k + 1) ∈ 𝒞
      rw [union_eq_right.2 h]; exact hc𝒞 _
  have hstep_ge : ∀ k, Cn k ∈ 𝒞 → c (k + 1) ⊆ step k (Cn k) ∧ Cn k ⊆ step k (Cn k) :=
    fun k _ => ⟨subset_union_right, subset_union_left⟩
  have hCmem : ∀ n, Cn n ∈ 𝒞 := by
    intro n
    induction n with
    | zero => rw [hC0]; exact hc𝒞 0
    | succ k ih => rw [hCs]; exact hstep_mem k ih
  have hCn : ∀ n, Cn n ∈ 𝒞 ∧ c n ⊆ Cn n ∧ Cn n ⊆ Cn (n + 1) := by
    intro n
    refine ⟨hCmem n, ?_, ?_⟩
    · cases n with
      | zero => rw [hC0]
      | succ k => rw [hCs]; exact (hstep_ge k (hCmem k)).1
    · rw [hCs]; exact (hstep_ge n (hCmem n)).2
  have hmono : Monotone Cn := monotone_nat_of_le_succ fun n => (hCn n).2.2
  set D := closure (⋃₀ 𝒞) with hD_def
  have hDeq : closure (⋃ n, Cn n) = D := by
    apply subset_antisymm
    · exact closure_mono (iUnion_subset fun n => subset_sUnion_of_mem (hCn n).1)
    · apply closure_minimal _ isClosed_closure
      refine hdense.trans (closure_mono (iUnion_mono fun n => (hCn n).2.1))
  have hDRC : RC D := rc_closure_sUnion hrc
  by_contra hcon
  push Not at hcon
  let W : ℕ → Set X := fun n => {x | ρ x D + ε < ρ x (Cn n)}
  have hWo : ∀ n, IsOpen (W n) := fun n =>
    isOpen_lt ((h1 _ hDRC).2.add continuous_const) (h1 _ (hrc _ (hCn n).1)).2
  have hWne : ∀ n, (W n).Nonempty := fun n => hcon (Cn n) (hCn n).1
  have hWa : Antitone W := by
    intro m n hmn x hx
    exact lt_of_lt_of_le hx (h2 _ _ (hrc _ (hCn m).1) (hrc _ (hCn n).1) (hmono hmn) x)
  obtain ⟨z, hz⟩ := exists_mem_closure_of_antitone hWo hWne hWa
  have hzle : ∀ n, ρ z D + ε ≤ ρ z (Cn n) := by
    intro n
    have hcl : closure (W n) ⊆ {x | ρ x D + ε ≤ ρ x (Cn n)} :=
      closure_minimal (fun x hx => show ρ x D + ε ≤ ρ x (Cn n) from le_of_lt hx)
        (isClosed_le ((h1 _ hDRC).2.add continuous_const) (h1 _ (hrc _ (hCn n).1)).2)
    exact hcl (hz n)
  have := seqK4 h4 Cn (fun n => hrc _ (hCn n).1) hmono z _ hzle
  rw [hDeq] at this
  linarith

/-- The κ-metric on `βX`. -/
lemma beta_kappa : ∃ ψ : StoneCech X → Set (StoneCech X) → ℝ,
      (∀ z C, 0 ≤ ψ z C) ∧
      (∀ C : Set (StoneCech X), C = closure (interior C) →
        (∀ z, ψ z C = 0 ↔ z ∈ C) ∧ Continuous (fun z => ψ z C)) ∧
      (∀ C₁ C₂ : Set (StoneCech X), C₁ = closure (interior C₁) → C₂ = closure (interior C₂) →
        C₁ ⊆ C₂ → ∀ z, ψ z C₂ ≤ ψ z C₁) ∧
      ∀ 𝒞 : Set (Set (StoneCech X)), 𝒞.Nonempty → (∀ C ∈ 𝒞, C = closure (interior C)) →
        (∀ A ∈ 𝒞, ∀ B ∈ 𝒞, A ⊆ B ∨ B ⊆ A) →
        ∀ z, ψ z (closure (⋃₀ 𝒞)) = sInf ((fun C => ψ z C) '' 𝒞) := by
  have hext : ∀ F : Set (StoneCech X), RC F → ∃ G : StoneCech X → ℝ, Continuous G ∧
      (∀ x, G (stoneCechUnit x) = ρ x (stoneCechUnit ⁻¹' F)) ∧ ∀ p, 0 ≤ G p :=
    fun F hF => exists_ext _ (h1 _ (rc_preimage hF)).2 (fun x => h0 _ _)
  choose G hGc hGe hG0 using hext
  let ψ : StoneCech X → Set (StoneCech X) → ℝ := fun p F =>
    @dite _ (RC F) (Classical.propDecidable _) (fun h => G F h p) (fun _ => 0)
  have hψ : ∀ F (h : RC F) p, ψ p F = G F h p := fun F h p => by
    simp only [ψ]; rw [dite_eq_left]
  have hψ0 : ∀ p F, 0 ≤ ψ p F := by
    intro p F
    by_cases h : RC F
    · rw [hψ F h]; exact hG0 _ _ _
    · simp only [ψ]; rw [dite_eq_right]; exact h
  have dense_le : ∀ f g : StoneCech X → ℝ, Continuous f → Continuous g →
      (∀ x, f (stoneCechUnit x) ≤ g (stoneCechUnit x)) → ∀ p, f p ≤ g p := by
    intro f g hf hg h p
    have : closure (range (stoneCechUnit : X → StoneCech X)) ⊆ {q | f q ≤ g q} :=
      closure_minimal (by rintro _ ⟨x, rfl⟩; exact h x) (isClosed_le hf hg)
    rw [(denseRange_stoneCechUnit (α := X)).closure_range] at this
    exact this (mem_univ p)
  have hK2 : ∀ C₁ C₂ : Set (StoneCech X), RC C₁ → RC C₂ → C₁ ⊆ C₂ →
      ∀ z, ψ z C₂ ≤ ψ z C₁ := by
    intro C₁ C₂ h₁ h₂ hsub z
    rw [hψ C₂ h₂, hψ C₁ h₁]
    apply dense_le _ _ (hGc _ _) (hGc _ _)
    intro x
    rw [hGe, hGe]
    exact h2 _ _ (rc_preimage h₁) (rc_preimage h₂) (preimage_mono hsub) x
  refine ⟨ψ, hψ0, ?_, hK2, ?_⟩
  · intro C hC
    have hcont : Continuous (fun z => ψ z C) := by
      have : (fun z => ψ z C) = G C hC := funext fun z => hψ C hC z
      rw [this]; exact hGc _ _
    refine ⟨fun p => ?_, hcont⟩
    rw [hψ C hC p]
    constructor
    · intro hp0
      by_contra hpC
      obtain ⟨u, hu, hup, huC⟩ :=
        CompletelyRegularSpace.completely_regular p C (isClosed_of_rc hC) hpC
      let φ : StoneCech X → ℝ := fun q => G C hC q + (u q : ℝ)
      have hφc : Continuous φ := (hGc _ _).add (continuous_subtypeVal.comp hu)
      have hφp : φ p = 0 := by simp only [hp0, hup, Icc.coe_zero, add_zero, φ]
      have hφpos : ∀ x, 0 < φ (stoneCechUnit x) := by
        intro x
        by_cases hx : stoneCechUnit x ∈ C
        · have h1' : (u (stoneCechUnit x) : ℝ) = 1 := by
            have := huC hx
            simp only [this, Pi.one_apply, Icc.coe_one]
          simp only [φ]
          rw [h1']
          linarith [hG0 C hC (stoneCechUnit x)]
        · have hρ : 0 < ρ x (stoneCechUnit ⁻¹' C) :=
            lt_of_le_of_ne (h0 _ _)
              (fun h => hx (((h1 _ (rc_preimage hC)).1 x).1 h.symm))
          have hG := hGe C hC x
          simp only [φ]
          linarith [(u (stoneCechUnit x)).property.1]
      let k : C(X, ℝ) := ⟨fun x => 1 / φ (stoneCechUnit x),
        continuous_const.div (hφc.comp continuous_stoneCechUnit) (fun x => (hφpos x).ne')⟩
      obtain ⟨M, hM⟩ := PseudocompactSpace.bddAbove_range k
      have hM' : 0 < max M 1 := lt_of_lt_of_le one_pos (le_max_right _ _)
      obtain ⟨x, hx⟩ := denseRange_stoneCechUnit.exists_mem_open
        (isOpen_lt hφc continuous_const) ⟨p, show φ p < 1 / max M 1 by rw [hφp]; positivity⟩
      have hkx : k x ≤ M := hM (mem_range_self x)
      have hxpos := hφpos x
      have hx' : φ (stoneCechUnit x) < 1 / max M 1 := hx
      have hlt : max M 1 < 1 / φ (stoneCechUnit x) := by
        rw [lt_div_iff₀ hxpos]
        rw [lt_div_iff₀ hM'] at hx'
        linarith [mul_comm (φ (stoneCechUnit x)) (max M 1)]
      have hkx' : k x = 1 / φ (stoneCechUnit x) := rfl
      linarith [le_max_left M 1]
    · intro hp
      have hcl : closure (C ∩ range (stoneCechUnit : X → StoneCech X)) ⊆ {q | G C hC q = 0} :=
        closure_minimal (by
          rintro _ ⟨hq, x, rfl⟩
          change G C hC (stoneCechUnit x) = 0
          exact (hGe C hC x).trans (((h1 _ (rc_preimage hC)).1 x).2 hq))
        (isClosed_eq (hGc _ _) continuous_const)
      exact hcl (rc_subset_closure_range hC hp)
  · intro 𝒞' hne hrc hch p
    have hD'RC : RC (closure (⋃₀ 𝒞')) := rc_closure_sUnion hrc
    have hbdd : BddBelow ((fun C => ψ p C) '' 𝒞') := ⟨0, by
      rintro _ ⟨F, _, rfl⟩; exact hψ0 _ _⟩
    apply le_antisymm
    · apply le_csInf (hne.image _)
      rintro _ ⟨F, hF, rfl⟩
      exact hK2 _ _ (hrc F hF) hD'RC ((subset_sUnion_of_mem hF).trans subset_closure) p
    · apply le_of_forall_pos_le_add
      intro ε hε
      obtain ⟨C, ⟨F, hF, rfl⟩, hCle⟩ := uniform h0 h1 h2 h4
        (preimage (stoneCechUnit : X → StoneCech X) '' 𝒞') (hne.image _)
        (by rintro _ ⟨F, hF, rfl⟩; exact rc_preimage (hrc F hF))
        (by
          rintro _ ⟨A, hA, rfl⟩ _ ⟨B, hB, rfl⟩
          rcases hch A hA B hB with h | h
          · exact Or.inl (preimage_mono h)
          · exact Or.inr (preimage_mono h)) ε hε
      rw [← preimage_closure_sUnion hrc] at hCle
      have hle : G F (hrc F hF) p ≤ G _ hD'RC p + ε :=
        dense_le _ (fun q => G _ hD'RC q + ε) (hGc _ _) ((hGc _ _).add continuous_const)
          (fun x => by
            show G F (hrc F hF) (stoneCechUnit x) ≤ G _ hD'RC (stoneCechUnit x) + ε
            have e1 := hGe F (hrc F hF) x
            have e2 := hGe _ hD'RC x
            linarith [hCle x]) p
      calc sInf ((fun C => ψ p C) '' 𝒞') ≤ ψ p F := csInf_le hbdd ⟨F, hF, rfl⟩
        _ = G F (hrc F hF) p := hψ F _ p
        _ ≤ G _ hD'RC p + ε := hle
        _ = ψ p (closure (⋃₀ 𝒞')) + ε := by rw [hψ _ hD'RC p]

end KMetric

open TopologyByExample.OpenProblems.PearlTopologyProceedings1 in
/-- Verified resolution of TBE-OP-4345. -/
public theorem disproved : ¬ PearlP23PseudocompactKappaMetricNonKappaBeta := by
  intro h
  obtain ⟨X, tX, hT, hP, ⟨ρ, h0, h1, h2, h4⟩, hn⟩ := h
  have := hP
  exact hn (beta_kappa h0 h1 h2 h4)

end TopologyByExample.OpenProblems.Solutions.TbeOp4345

end _Consolidated_001

-- Source: TbeOp4690.lean
section _Consolidated_002

/-!
# Universal maps on finite graphs

The intermediate value theorem characterizes universal maps from a connected
space to the interval. The real coordinate of a circle, rescaled to the
interval, supplies an example in which the domain contains a simple closed curve.
For the target assertion of the same problem, we prove that an embedded circle
in any finite graph is a retract. On each edge the inverse circle coordinate
omits a point of the circle, even after we prescribe a common value at the
vertices outside the circle. In a chart it extends by the Tietze extension
theorem, and the extensions agree at the vertices.

This file was written by Codex (OpenAI, GPT-6) under the direction of Evgenii Pavlov.
-/

public section

open Set Topology Function
open scoped OnePoint

namespace TopologyByExample.OpenProblems.Solutions.TbeOp4690

open PearlTopologyProceedings1

/-- The finite closed arc cover used in Pearl's graph question. -/
abbrev FiniteGraph (Z : Type) [TopologicalSpace Z] : Prop :=
  IsMetricContinuum Z ∧ ∃ (m : ℕ) (A : Fin m → Set Z),
    (∀ i, Nonempty (↥(A i) ≃ₜ unitInterval)) ∧ (⋃ i, A i) = univ ∧
    ∀ i j, i ≠ j → (A i ∩ A j).Finite

/-- A continuous map from a connected space to the unit interval is universal
exactly when it is surjective. -/
theorem universal_iff_surjective {X : Type*} [TopologicalSpace X] [PreconnectedSpace X]
    {f : X → unitInterval} (hf : Continuous f) : IsUniversalMap f ↔ Surjective f := by
  constructor
  · exact fun h y ↦ h.2 (fun _ ↦ y) continuous_const
  · intro hs
    obtain ⟨a, ha⟩ := hs 0
    obtain ⟨b, hb⟩ := hs 1
    exact ⟨hf, fun g hg ↦ intermediate_value_univ₂ hf hg (by rw [ha]; exact bot_le)
      (by rw [hb]; exact le_top)⟩

private theorem circle_finiteGraph : FiniteGraph Circle := by
  have hn := (Circle.neg_ne_self (1 : Circle)).symm
  let : Nontrivial Circle := ⟨⟨_, _, hn⟩⟩
  let A : Fin 2 → Set Circle := ![range (Circle.path 1 (-1)), range (Circle.path (-1) 1)]
  refine ⟨⟨⟨inferInstance, inferInstance, inferInstance, inferInstance⟩, inferInstance⟩,
    2, A, ?_, ?_, ?_⟩
  · intro i
    fin_cases i
    · exact ⟨((Circle.path 1 (-1)).continuous.isClosedEmbedding
        (Circle.path_injective_of_ne hn)).isEmbedding.toHomeomorph.symm⟩
    · exact ⟨((Circle.path (-1) 1).continuous.isClosedEmbedding
        (Circle.path_injective_of_ne hn.symm)).isEmbedding.toHomeomorph.symm⟩
  · apply eq_univ_of_forall
    intro z
    have hz : z ∈ range (Circle.path 1 (-1)) ∪ range (Circle.path (-1) 1) := by
      rw [Circle.range_path_union_range_path hn]; trivial
    exact hz.elim (fun h ↦ mem_iUnion.2 ⟨0, h⟩) (fun h ↦ mem_iUnion.2 ⟨1, h⟩)
  · intro i j hij
    fin_cases i <;> fin_cases j <;> try exact (hij rfl).elim
    · change (range (Circle.path 1 (-1)) ∩ range (Circle.path (-1) 1)).Finite
      rw [Circle.range_path_inter_range_path hn]
      exact Set.toFinite _
    · change (range (Circle.path (-1) 1) ∩ range (Circle.path 1 (-1))).Finite
      rw [Circle.range_path_inter_range_path hn.symm]
      exact Set.toFinite _

private theorem interval_finiteGraph : FiniteGraph unitInterval := by
  exact ⟨⟨⟨inferInstance, inferInstance, inferInstance, inferInstance⟩, inferInstance⟩,
    1, fun _ ↦ univ, fun _ ↦ ⟨Homeomorph.Set.univ _⟩,
    eq_univ_of_forall (fun _ ↦ mem_iUnion.2 ⟨0, trivial⟩), fun i j h ↦
      (h (Subsingleton.elim i j)).elim⟩

/-- The circle admits a universal map onto the interval. -/
theorem proved : PearlG32UniversalMapFromNonTreeGraphToGraph := by
  let f (z : Circle) : unitInterval := ⟨((z : ℂ).re + 1) / 2, by
    have h : |(z : ℂ).re| ≤ 1 := by simpa only [
        Circle.norm_coe] using Complex.abs_re_le_norm (z : ℂ)
    obtain ⟨hl, hu⟩ := abs_le.mp h
    constructor <;> linarith⟩
  have hf : Continuous f := by fun_prop
  have ha : f (-1) = 0 := Subtype.ext (by norm_num [f])
  have hb : f 1 = 1 := Subtype.ext (by norm_num [f])
  refine ⟨Circle, unitInterval, inferInstance, inferInstance, f, circle_finiteGraph,
    interval_finiteGraph, ⟨id, .id⟩, (universal_iff_surjective hf).2 ?_⟩
  intro y
  exact intermediate_value_univ (-1) 1 hf (by rw [ha, hb]; exact ⟨bot_le, le_top⟩)

/-- A continuous function on a closed subset of a normal space extends to the
circle if its image omits one circle point. -/
private theorem extend_omitting {X : Type} [TopologicalSpace X] [NormalSpace X]
    {K : Set X} (hK : IsClosed K) (f : X → Circle) (hf : ContinuousOn f K)
    (q : Circle) (hq : ∀ x ∈ K, f x ≠ q) :
    ∃ g : C(X, Circle), EqOn g f K := by
  obtain ⟨e, he⟩ := circle_chart_at_infinity q
  let chart (t : ℝ) := e (t : OnePoint ℝ)
  have hem : IsEmbedding chart := e.isEmbedding.comp OnePoint.isOpenEmbedding_coe.isEmbedding
  have hmem (x : K) : f x ∈ range chart := by
    have hne : e.symm (f x) ≠ ∞ := fun h ↦ hq x x.property (by rw [← he, ← h]; simp)
    obtain ⟨t, ht⟩ := OnePoint.ne_infty_iff_exists.mp hne
    exact ⟨t, by simp only [ht, Homeomorph.apply_symm_apply, chart]⟩
  let lift : C(K, ℝ) :=
    ⟨fun x ↦ hem.toHomeomorph.symm ⟨f x, hmem x⟩,
      hem.toHomeomorph.symm.continuous.comp (continuousOn_iff_continuous_domRestrict.1 hf
        |>.subtype_mk _)⟩
  obtain ⟨b, hb⟩ := lift.exists_restrict_eq hK
  refine ⟨⟨chart ∘ b, hem.continuous.comp b.continuous⟩, fun x hx ↦ ?_⟩
  have hbx := DFunLike.congr_fun hb (⟨x, hx⟩ : K)
  change chart (b x) = f x
  change b x = lift ⟨x, hx⟩ at hbx
  rw [hbx]
  exact congrArg Subtype.val (hem.toHomeomorph.apply_symm_apply ⟨f x, hmem ⟨x, hx⟩⟩)

/-- Every embedded circle in a finite graph is a retract. -/
theorem circle_retraction {G : Type} [TopologicalSpace G] (hG : FiniteGraph G)
    (c : Circle → G) (hc : IsEmbedding c) :
    ∃ r : C(G, Circle), LeftInverse r c := by
  classical
  obtain ⟨hcon, m, A, hA, hcover, hmeet⟩ := hG
  have : T2Space G := hcon.1.2.2.2
  have : TopologicalSpace.MetrizableSpace G := hcon.2
  let e (i) := (hA i).some
  have hclosed (i) : IsClosed (A i) :=
    (isCompact_iff_compactSpace.2 (e i).symm.compactSpace).isClosed
  have homit (i) : ∃ z, c z ∉ A i := by
    by_contra! h
    let k (z : Circle) : A i := ⟨c z, h z⟩
    have hk : Continuous k := hc.continuous.subtype_mk _
    have hki : Injective k := fun _ _ he ↦ hc.injective (congrArg Subtype.val he)
    exact Circle.not_injective_of_continuous (fun z ↦ (e i (k z) : ℝ))
      (continuous_subtypeVal.comp ((e i).continuous.comp hk))
      (Subtype.val_injective.comp ((e i).injective.comp hki))
  choose q hq using homit
  let : Infinite Circle := Circle.infinite
  obtain ⟨p, hp⟩ := (finite_range q).exists_notMem
  let V := ⋃ i, ⋃ j, if i = j then ∅ else A i ∩ A j
  have hV : V.Finite := finite_iUnion fun i ↦ finite_iUnion fun j ↦ by
    split_ifs with h
    · exact finite_empty
    · exact hmeet i j h
  let S := range c
  have hS : IsClosed S := (isCompact_range hc.continuous).isClosed
  let f (x : G) := if h : x ∈ S then hc.toHomeomorph.symm ⟨x, h⟩ else p
  have hfc (z) : f (c z) = z := by
    have h : c z ∈ S := mem_range_self z
    simp only [f, dite_eq_left h]
    exact hc.toHomeomorph_symm_apply z
  have hfS : ContinuousOn f S := by
    apply continuousOn_iff_continuous_domRestrict.2
    apply hc.toHomeomorph.symm.continuous.congr
    intro x
    change _ = f x
    simp only [f, dite_eq_left (show (x : G) ∈ S from x.property)]
  let K := S ∪ (V \ S)
  have hK : IsClosed K := hS.union (hV.sdiff).isClosed
  have hfK : ContinuousOn f K :=
    hfS.union_of_isClosed (continuousOn_const.congr fun x hx ↦ dite_eq_right hx.2)
      hS hV.sdiff.isClosed
  have hedge (i) : ∃ b : C(G, Circle), EqOn b f (A i ∩ K) := by
    refine extend_omitting ((hclosed i).inter hK) f (hfK.mono inter_subset_right) (q i) ?_
    rintro x ⟨hx, _⟩ heq
    by_cases hxs : x ∈ S
    · obtain ⟨z, rfl⟩ := hxs
      rw [hfc z] at heq
      exact hq i (heq ▸ hx)
    · have hpx : p = q i := (dite_eq_right hxs : f x = p).symm.trans heq
      exact hp ⟨i, hpx.symm⟩
  choose b hb using hedge
  let F (i) (x : A i) := b i x
  have agree : ∀ i j (x : G) (hi : x ∈ A i) (hj : x ∈ A j),
      F i ⟨x, hi⟩ = F j ⟨x, hj⟩ := by
    intro i j x hi hj
    by_cases hij : i = j
    · subst j; rfl
    have hxV : x ∈ V := mem_iUnion.2 ⟨i, mem_iUnion.2 ⟨j, by simpa [hij] using And.intro hi hj⟩⟩
    have hxK : x ∈ K := (em (x ∈ S)).imp_right fun hn ↦ ⟨hxV, hn⟩
    exact (hb i ⟨hi, hxK⟩).trans (hb j ⟨hj, hxK⟩).symm
  let r := liftCover A F agree hcover
  have hr (i) : EqOn r (b i) (A i) := fun _ hx ↦ liftCover_of_mem hx
  refine ⟨⟨r, (locallyFinite_of_finite A).continuous hcover hclosed
    (fun i ↦ (b i).continuous.continuousOn.congr (hr i))⟩, fun z ↦ ?_⟩
  obtain ⟨i, hi⟩ := iUnion_eq_univ_iff.1 hcover (c z)
  exact (hr i hi).trans ((hb i ⟨hi, Or.inl (mem_range_self z)⟩).trans (hfc z))

/-- The target of a universal map, if a finite graph, contains no simple closed
curve. This is the second assertion in the printed problem G32. -/
theorem universal_graph_target_has_no_circle {X G : Type} [TopologicalSpace X]
    [TopologicalSpace G] (hG : FiniteGraph G) {f : X → G} (hf : IsUniversalMap f)
    (c : Circle → G) : ¬ IsEmbedding c := by
  intro hc
  obtain ⟨r, hr⟩ := circle_retraction hG c hc
  obtain ⟨x, hx⟩ := hf.2 (fun x ↦ c (-r (f x)))
    (hc.continuous.comp ((r.continuous.comp hf.1).neg))
  exact Circle.neg_ne_self (r (f x)) ((hr _).symm.trans (congrArg r hx.symm))

end TopologyByExample.OpenProblems.Solutions.TbeOp4690

end
end _Consolidated_002

-- Source: TbeOp4696.lean
section _Consolidated_003


/-!
# A uniform limit of semi-confluent maps onto a Kelley continuum

Problem G39 of J. J. Charatonik and W. J. Charatonik in Pearl, *Problems from Topology
Proceedings*, p. 34, has a negative answer. L. Fernández and I. Puga gave a counterexample
in *On semi-Kelley continua*, Houston J. Math. 45 (2019), 307–315.

Here the target is the straight harmonic fan. Attach two intervals to its vertex and fix
the copy of the fan. Map the first interval up one ray to height 1/3. Map the second
interval up a different ray to height 1, then back down to height 2/3. Each map is
semi-confluent. A continuum missing the vertex meets only one ray. For a continuum
containing the vertex, the fixed copy and the initial parts of the two extra paths lie
in one component of the inverse image. Only the returning part can contribute another
component.

Let both rays converge to the limiting ray. The maps converge uniformly. The subinterval
from height 1/3 to 2/3 on the limiting ray has two isolated preimages with distinct
images, so the limiting map is not semi-confluent.

We use the harmonic fan and its subcontinuum betweenness lemma from `TbeOp4036`, and
the sufficient metric criterion for Kelley’s property from `KelleySpiral.Hyper`.

This file was written by Codex (OpenAI, GPT-6) under the direction of Evgenii Pavlov.
-/

open Set Filter Topology Metric Function
open TopologyByExample.OpenProblems.Solutions.TbeOp4036
namespace TopologyByExample.OpenProblems.Solutions.TbeOp4696

noncomputable section

/-! ## The harmonic fan and its Kelley property -/

abbrev Y := ↥L
def v : Y := ⟨A, A_mem_L⟩
instance : CompactSpace Y := isCompact_iff_compactSpace.1 (Lc_compact 0)
instance : ConnectedSpace Y := isConnected_iff_connectedSpace.1 ⟨⟨A, A_mem_L⟩, Lc_preconnected 0⟩
def radial (s : S) (u : unitInterval) : Y :=
  ⟨pt (u.val-1) s.val,
    pt_mem_Lc ⟨by linarith [u.property.1], by linarith [u.property.2]⟩ s.property⟩
theorem radial_cont : Continuous (fun z : S × unitInterval ↦ radial z.1 z.2) :=
  Continuous.subtype_mk (by unfold pt; fun_prop) _
@[simp] theorem radial_zero (s : S) : radial s 0 = v :=
  Subtype.ext (by apply Prod.ext <;> simp [radial, v, A, pt])
theorem radial_repr (y : Y) : ∃ (s : S) (u : unitInterval), radial s u = y := by
  obtain ⟨x, hx, s, hs, e⟩ := mem_Lc.1 y.property
  exact ⟨⟨s, hs⟩, ⟨x+1, by constructor <;> linarith [hx.1, hx.2]⟩,
    Subtype.ext (by simpa only [radial, add_sub_cancel_right] using e)⟩
def ht (y : Y) : unitInterval :=
  ⟨y.val.1 + 1, by obtain ⟨a, b, _⟩ := L_bounds y.property; constructor <;> linarith⟩
theorem ht_cont : Continuous ht := Continuous.subtype_mk (by fun_prop) _
@[simp] theorem ht_radial (s : S) (u : unitInterval) : ht (radial s u) = u :=
  Subtype.ext (by simp only [ht, radial, pt_fst, sub_add_cancel, Subtype.coe_eta])
theorem slope_bound (s : S) : 0 ≤ s.val ∧ s.val ≤ 1 := by
  refine ⟨S_nonneg s.property, ?_⟩
  rcases s.property with h | ⟨n, h⟩
  · rw [h]; norm_num
  · rw [←h]; exact (div_le_one (by positivity)).2 (by linarith [Nat.cast_nonneg (α := ℝ) n])
theorem radial_dist_same (s : S) (a b : unitInterval) :
    dist (radial s a) (radial s b) = dist a b := by
  change max |(a.val-1)-(b.val-1)| |(1+(a.val-1))*s.val - (1+(b.val-1))*s.val| = |a.val-b.val|
  rw [←sub_mul]
  simp [abs_mul, abs_of_nonneg (slope_bound s).1,
    mul_le_of_le_one_right (abs_nonneg _) (slope_bound s).2]
theorem height_le_dist (x y : Y) : dist (ht x) (ht y) ≤ dist x y := by
  change |(x.val.1+1)-(y.val.1+1)| ≤ max |x.val.1-y.val.1| |x.val.2-y.val.2|
  simp only [add_sub_add_right_eq_sub, le_sup_left]
theorem radial_dist_change (s t : S) (a : unitInterval) :
    dist (radial s a) (radial t a) ≤ |s.val-t.val| := by
  change max |(a.val-1)-(a.val-1)| |(1+(a.val-1))*s.val - (1+(a.val-1))*t.val| ≤ _
  simp [←mul_sub, abs_mul, abs_of_nonneg a.property.1,
    mul_le_of_le_one_left (abs_nonneg _) a.property.2]
def rawQ (Q : Set Y) := Subtype.val '' Q
theorem single_ray {Q : Set Y} (hc : IsPreconnected Q) (hv : v ∉ Q)
    {s : S} {a : unitInterval} (hy : radial s a ∈ Q) : Q ⊆ range (radial s) := by
  intro y h
  obtain ⟨t, b, rfl⟩ := radial_repr y
  by_cases he : s = t
  · exact he ▸ mem_range_self _
  have h0 (s : S) (a : unitInterval) (h : radial s a ∈ Q) : 0 < a.val := by
    refine lt_of_le_of_ne a.property.1 (fun e ↦ hv ?_)
    have e' : a = 0 := Subtype.ext e.symm
    simpa only [e', radial_zero] using h
  have ht : A ∈ rawQ Q := A_mem_of_two_legs (hc.image _ continuous_subtypeVal.continuousOn)
    (by rintro _ ⟨z, -, rfl⟩; exact z.property)
    (by linarith [h0 s a hy] : -1 < a.val-1) (by linarith [h0 t b h] : -1 < b.val-1)
    (fun e ↦ he (Subtype.ext e)) ⟨_, hy, rfl⟩ ⟨_, h, rfl⟩
  obtain ⟨z, hz, he⟩ := ht
  exact (hv ((show z = v from Subtype.ext he) ▸ hz)).elim
theorem ray_ord {Q : Set Y} (hq : IsCompact Q) (hc : IsPreconnected Q) (s : S) :
    OrdConnected ((radial s) ⁻¹' Q) where
  out' {a} ha {b} hb u hu := by
    have h := seg_sub (hq.image continuous_subtypeVal).isClosed
      (hc.image _ continuous_subtypeVal.continuousOn)
      (show rawQ Q ⊆ L by rintro _ ⟨z, -, rfl⟩; exact z.property)
      (by linarith [a.property.1] : -1 ≤ a.val-1) (by linarith [b.property.1] : -1 ≤ b.val-1)
      (t := s.val) ⟨_, ha, rfl⟩ ⟨_, hb, rfl⟩
    have hu' : u.val-1 ∈ uIcc (a.val-1) (b.val-1) :=
      Icc_subset_uIcc ⟨sub_le_sub_right (show a.val ≤ u.val from hu.1) 1,
        sub_le_sub_right (show u.val ≤ b.val from hu.2) 1⟩
    obtain ⟨y, hy, e⟩ := h ⟨u.val-1, hu', rfl⟩
    change radial s u ∈ Q
    exact (show y = radial s u from Subtype.ext e) ▸ hy

theorem cont_ray (s : S) : Continuous (radial s) :=
  radial_cont.comp (continuous_const.prodMk continuous_id)

theorem scale_dist (s t : S) (a b k : unitInterval) :
    dist (radial s (k*a)) (radial t (k*b)) ≤ dist (radial s a) (radial t b) := by
  change max |(k.val*a.val-1)-(k.val*b.val-1)|
    |(1+(k.val*a.val-1))*s.val-(1+(k.val*b.val-1))*t.val| ≤
    max |(a.val-1)-(b.val-1)| |(1+(a.val-1))*s.val-(1+(b.val-1))*t.val|
  simp only [sub_sub_sub_cancel_right, add_sub_cancel, mul_assoc, ← mul_sub, abs_mul,
    abs_of_nonneg k.property.1]
  apply max_le_max
  · exact mul_le_of_le_one_left (abs_nonneg _) k.property.2
  · exact mul_le_of_le_one_left (abs_nonneg _) k.property.2

theorem metric_at_rooted {K : Set Y} (hc : IsClosed K) (hk : IsConnected K) (hv : v ∈ K)
    {s : S} {a : unitInterval} (hx : radial s a ∈ K) :
    KelleySpiral.MetricKelleyAt (radial s a) K := by
  intro ε hε
  refine ⟨ε, hε, fun y hy ↦ ?_⟩
  obtain ⟨t, b, rfl⟩ := radial_repr y
  let seg (j : unitInterval) := radial t (j*b)
  have hs : Continuous seg := (cont_ray t).comp (continuous_id.mul continuous_const)
  let E := range seg
  have he : IsConnected E := isConnected_range hs
  have h0 : v ∈ E := ⟨0, by simp [seg]⟩
  have h1 : radial t b ∈ E := ⟨1, by simp [seg]⟩
  refine ⟨K ∪ E, hc.union (isCompact_range hs).isClosed, hk.union ⟨v, hv, h0⟩ he,
    Or.inr h1, ?_, ?_⟩
  · rintro z (h | ⟨j, rfl⟩)
    · exact mem_thickening_iff.2 ⟨z, h, by simpa only [dist_self, gt_iff_lt] using hε⟩
    · have hz := (ray_ord hc.isCompact hk.2 s).out
          (show 0 ∈ radial s ⁻¹' K by simpa using hv) hx
          (show j*a ∈ Icc 0 a from ⟨(j*a).property.1,
            mul_le_of_le_one_left a.property.1 j.property.2⟩)
      exact mem_thickening_iff.2 ⟨radial s (j*a), hz, (scale_dist t s b a j).trans_lt
        (by rwa [dist_comm])⟩
  · intro z hz
    exact mem_thickening_iff.2 ⟨z, Or.inl hz, by simpa only [dist_self, gt_iff_lt] using hε⟩

theorem metric_at_unrooted {K : Set Y} (hc : IsClosed K) (hk : IsConnected K) (hv : v ∉ K)
    {s : S} {a : unitInterval} (hx : radial s a ∈ K) :
    KelleySpiral.MetricKelleyAt (radial s a) K := by
  let x := radial s a
  have ha : a.val ≠ 0 := fun e ↦ hv (by simpa [show a = 0 from Subtype.ext e] using hx)
  let sl (y : Y) := y.val.2 / (1+y.val.1)
  have hsl : ContinuousAt sl x := (continuous_snd.comp continuous_subtypeVal).continuousAt.div
    (continuous_const.add (continuous_fst.comp continuous_subtypeVal)).continuousAt (by
      simpa only [radial, pt, add_sub_cancel, ne_eq, Icc.coe_eq_zero, x] using ha)
  have eqsl (s : S) (c : unitInterval) (hc : c.val ≠ 0) : sl (radial s c) = s.val := by
    simp only [radial, pt, add_sub_cancel, ne_eq, hc, not_false_eq_true, mul_div_cancel_left₀, sl]
  intro ε hε
  obtain ⟨δ, hδ, hd⟩ := Metric.continuousAt_iff.1 hsl (ε/2) (half_pos hε)
  refine ⟨min δ (min (ε/2) a.val),
    lt_min hδ (lt_min (half_pos hε) (lt_of_le_of_ne a.property.1 ha.symm)), fun y hy ↦ ?_⟩
  obtain ⟨t, b, rfl⟩ := radial_repr y
  obtain ⟨hδ', hε', ha'⟩ := lt_min_iff.mp hy |>.imp_right lt_min_iff.mp
  have hdist : dist a b ≤ dist (radial s a) (radial t b) := by
    simpa only [ht_radial] using height_le_dist (radial s a) (radial t b)
  have hb : b.val ≠ 0 := by
    intro hh
    change |a.val-b.val| ≤ _ at hdist
    rw [hh, sub_zero, abs_of_nonneg a.property.1] at hdist
    exact ha'.not_ge hdist
  have hst : |s.val-t.val| < ε/2 := by
    obtain h := hd (x := radial t b) (by rwa [dist_comm])
    simpa only [eqsl s a ha, eqsl t b hb, x, Real.dist_eq, abs_sub_comm t.val] using h
  let g := radial t ∘ ht
  have hg : Continuous g := (cont_ray t).comp ht_cont
  let E := (radial t) '' uIcc a b
  have hEc : IsConnected E :=
    (show IsConnected (uIcc a b) from ⟨nonempty_uIcc, isPreconnected_uIcc⟩).image _
      (cont_ray t).continuousOn
  let L := g '' K ∪ E
  have gmem (w : Y) (hw : w ∈ K) : dist (g w) w < ε/2 := by
    obtain ⟨c, rfl⟩ := single_ray hk.2 hv hx hw
    simp only [g, comp_apply, ht_radial, dist_comm (radial t c)]
    exact (radial_dist_change s t c).trans_lt hst
  have hcross : (g '' K ∩ E).Nonempty :=
    ⟨radial t a, ⟨x, hx, by simp [g, x]⟩, ⟨a, left_mem_uIcc, rfl⟩⟩
  refine ⟨L, (hc.isCompact.image hg).isClosed.union (isCompact_uIcc.image (cont_ray t)).isClosed,
    (hk.image g hg.continuousOn).union hcross hEc, Or.inr ⟨b, right_mem_uIcc, rfl⟩, ?_, ?_⟩
  · rintro z (⟨w, hw, rfl⟩ | ⟨c, hc, rfl⟩)
    · exact mem_thickening_iff.2 ⟨w, hw, (gmem w hw).trans (half_lt_self hε)⟩
    · apply mem_thickening_iff.2
      refine ⟨x, hx, lt_of_le_of_lt (dist_triangle _ (radial t a) _) ?_⟩
      have hca : dist c a ≤ dist a b := by
        change |c.val-a.val| ≤ |a.val-b.val|
        have H : c.val ∈ uIcc a.val b.val := hc
        rcases le_total a.val b.val with hab | hba
        · rw [uIcc_of_le hab] at H
          rw [abs_of_nonneg (sub_nonneg.2 H.1), abs_of_nonpos (sub_nonpos.2 hab)]
          linarith [H.2]
        · rw [uIcc_of_ge hba] at H
          rw [abs_of_nonpos (sub_nonpos.2 H.2), abs_of_nonneg (sub_nonneg.2 hba)]
          linarith [H.1]
      rw [radial_dist_same]
      have hd' : dist (radial t a) x < ε/2 := by simpa [g, x] using gmem x hx
      linarith [hca.trans hdist]
  · intro w hw
    exact mem_thickening_iff.2 ⟨g w, Or.inl ⟨w, hw, rfl⟩,
      by rw [dist_comm]; exact (gmem w hw).trans (half_lt_self hε)⟩

def slope0 : S := ⟨0, zero_mem_S⟩

instance : Nontrivial Y := ⟨⟨v, radial slope0 1, fun h ↦ by
  have := congrArg ht h
  have hv : ht v = 0 := Subtype.ext (by norm_num [ht, v, A])
  rw [hv, ht_radial] at this
  exact zero_ne_one this⟩⟩

theorem kelley : HasPropertyOfKelley Y := by
  apply KelleySpiral.hasPropertyOfKelley_of_metricKelleyAt
    ⟨inferInstance, inferInstance, inferInstance, inferInstance⟩
  intro x K hc hk hx
  obtain ⟨s, a, rfl⟩ := radial_repr x
  by_cases hv : v ∈ K
  · exact metric_at_rooted hc hk hv hx
  · exact metric_at_unrooted hc hk hv hx


abbrev I := unitInterval
/-! ## The fan with two attached intervals -/

abbrev Ambient := Y × I × I × I

def c0 (y : Y) : Ambient := (y, 0, 0, 0)
def c1 (u : I) : Ambient := (v, u, 0, 0)
def c2 (u : I) : Ambient := (v, 0, u, 0)
def c3 (u : I) : Ambient := (v, 0, 1, u)
def domain : Set Ambient := ((range c0 ∪ range c1) ∪ range c2) ∪ range c3
abbrev X := ↥domain
theorem hc0 : Continuous c0 := by unfold c0; fun_prop
theorem hc1 : Continuous c1 := by unfold c1; fun_prop
theorem hc2 : Continuous c2 := by unfold c2; fun_prop
theorem hc3 : Continuous c3 := by unfold c3; fun_prop
instance : CompactSpace X := isCompact_iff_compactSpace.1 <|
  (((isCompact_range hc0).union (isCompact_range hc1)).union (isCompact_range hc2)).union
    (isCompact_range hc3)
instance : ConnectedSpace X := by
  apply isConnected_iff_connectedSpace.1
  have h : IsConnected (range c0 ∪ range c1) := (isConnected_range hc0).union
    (show (range c0 ∩ range c1).Nonempty from ⟨c0 v, mem_range_self _, 0, rfl⟩)
    (isConnected_range hc1)
  have h' : IsConnected ((range c0 ∪ range c1) ∪ range c2) := h.union
    (show ((range c0 ∪ range c1) ∩ range c2).Nonempty from
      ⟨c0 v, Or.inl (mem_range_self _), 0, rfl⟩)
    (isConnected_range hc2)
  exact h'.union (show (((range c0 ∪ range c1) ∪ range c2) ∩ range c3).Nonempty from
    ⟨c2 1, Or.inr (mem_range_self _), 0, rfl⟩) (isConnected_range hc3)

def core (y : Y) : X := ⟨c0 y, Or.inl (Or.inl (Or.inl (mem_range_self _)))⟩
def e1 (u : I) : X := ⟨c1 u, Or.inl (Or.inl (Or.inr (mem_range_self _)))⟩
def e2 (u : I) : X := ⟨c2 u, Or.inl (Or.inr (mem_range_self _))⟩
def e3 (u : I) : X := ⟨c3 u, Or.inr (mem_range_self _)⟩
@[simp] theorem e1_zero : e1 0 = core v := rfl
@[simp] theorem e2_zero : e2 0 = core v := rfl
@[simp] theorem e3_zero : e3 0 = e2 1 := rfl
theorem cont_core : Continuous core := hc0.subtype_mk _
theorem cont_e1 : Continuous e1 := hc1.subtype_mk _
theorem cont_e2 : Continuous e2 := hc2.subtype_mk _
theorem cont_e3 : Continuous e3 := hc3.subtype_mk _
theorem casesX (x : X) :
    (∃ y, core y = x) ∨ (∃ u, e1 u = x) ∨ (∃ u, e2 u = x) ∨ (∃ u, e3 u = x) := by
  rcases x.property with (((⟨y, e⟩ | ⟨u, e⟩) | ⟨u, e⟩) | ⟨u, e⟩)
  · exact Or.inl ⟨y, Subtype.ext e⟩
  · exact Or.inr (Or.inl ⟨u, Subtype.ext e⟩)
  · exact Or.inr (Or.inr (Or.inl ⟨u, Subtype.ext e⟩))
  · exact Or.inr (Or.inr (Or.inr ⟨u, Subtype.ext e⟩))
instance : Nontrivial X :=
  (show Injective core from fun _ _ h ↦ congrArg (fun x : X ↦ x.val.1) h).nontrivial
theorem metric_X : IsMetricContinuum X :=
  ⟨⟨inferInstance, inferInstance, inferInstance, inferInstance⟩, inferInstance⟩

def third (u : I) : I := ⟨u.val/3, by constructor <;> linarith [u.property.1, u.property.2]⟩
def ret (u : I) : I := ⟨1-u.val/3, by constructor <;> linarith [u.property.1, u.property.2]⟩
def raw (s t : S) (x : Ambient) : ℝ × ℝ :=
  (x.1.val.1 + x.2.1.val/3 + x.2.2.1.val - x.2.2.2.val/3,
   x.1.val.2 + x.2.1.val/3*s.val + (x.2.2.1.val-x.2.2.2.val/3)*t.val)
theorem raw_c0 (s t : S) (y : Y) : raw s t (c0 y) = y.val := by simp only [raw, c0, Icc.coe_zero,
    zero_div, add_zero, sub_zero, zero_mul, sub_self, Prod.mk.eta]
theorem raw_c1 (s t : S) (u : I) : raw s t (c1 u) = (radial s (third u)).val := by
  ext <;> simp [raw, c1, radial, third, v, A, pt]; ring
theorem raw_c2 (s t : S) (u : I) : raw s t (c2 u) = (radial t u).val := by
  ext <;> simp [raw, c2, radial, v, A, pt]; ring
theorem raw_c3 (s t : S) (u : I) : raw s t (c3 u) = (radial t (ret u)).val := by
  apply Prod.ext <;> dsimp [raw, c3, radial, ret, v, A, pt] <;> ring
def fold (s t : S) (x : X) : Y :=
  ⟨raw s t x.val, by
    rcases casesX x with (⟨y, rfl⟩ | ⟨u, rfl⟩ | ⟨u, rfl⟩ | ⟨u, rfl⟩)
    · exact raw_c0 s t y ▸ y.property
    · exact raw_c1 s t u ▸ (radial s (third u)).property
    · exact raw_c2 s t u ▸ (radial t u).property
    · exact raw_c3 s t u ▸ (radial t (ret u)).property⟩
@[simp] theorem fold_core (s t : S) (y : Y) : fold s t (core y) = y := Subtype.ext (raw_c0 ..)
@[simp] theorem fold_e1 (s t : S) (u : I) : fold s t (e1 u) = radial s (third u) :=
  Subtype.ext (raw_c1 ..)
@[simp] theorem fold_e2 (s t : S) (u : I) : fold s t (e2 u) = radial t u := Subtype.ext (raw_c2 ..)
@[simp] theorem fold_e3 (s t : S) (u : I) : fold s t (e3 u) = radial t (ret u) :=
  Subtype.ext (raw_c3 ..)
theorem cont_fold (s t : S) : Continuous (fold s t) :=
  (show Continuous (raw s t) by unfold raw; fun_prop).comp continuous_subtypeVal
    |>.subtype_mk _
theorem surj_fold (s t : S) : Surjective (fold s t) := fun y ↦ ⟨core y, fold_core ..⟩

def sn (n : ℕ) : S := ⟨tn n, tn_mem_S n⟩
theorem sn_ne (n : ℕ) : sn n ≠ sn (n+1) := by
  intro h
  have e := congrArg Subtype.val h
  change 1/((n:ℝ)+1) = 1/(((n+1:ℕ):ℝ)+1) at e
  simp only [Nat.cast_add, Nat.cast_one] at e
  field_simp at e
  linarith
theorem uniform : ∀ ε > 0, ∃ N : ℕ, ∀ n ≥ N, ∀ x : X,
    dist (fold (sn n) (sn (n+1)) x) (fold slope0 slope0 x) < ε := by
  intro ε hε
  have lim : Tendsto (fun n : ℕ ↦ 1/((n:ℝ)+1)) atTop (𝓝 0) :=
    tendsto_one_div_add_atTop_nhds_zero_nat
  obtain ⟨N, hN⟩ := Metric.tendsto_atTop.1 lim ε hε
  have bound (n : ℕ) (hn : n ≥ N) : |(sn n).val-slope0.val| < ε := hN _ hn
  refine ⟨N, fun n hn x ↦ ?_⟩
  rcases casesX x with (⟨y, rfl⟩ | ⟨u, rfl⟩ | ⟨u, rfl⟩ | ⟨u, rfl⟩)
  · simpa only [fold_core, dist_self, gt_iff_lt] using hε
  · simp only [fold_e1]
    exact (radial_dist_change ..).trans_lt (bound n hn)
  · simp only [fold_e2]
    exact (radial_dist_change ..).trans_lt (bound _ (hn.trans (Nat.le_succ _)))
  · simp only [fold_e3]
    exact (radial_dist_change ..).trans_lt (bound _ (hn.trans (Nat.le_succ _)))

/-! ## Semi-confluence when the two rays are distinct -/

/-- If every point outside one preconnected set lies in a preconnected set mapping onto
the whole continuum, the component images are ordered by inclusion. -/
theorem component_dichotomy {A B : Type} [TopologicalSpace A] (f : A → B)
    (Q : Set B) (D : Set A) (hD : IsPreconnected D) (hDF : D ⊆ f ⁻¹' Q)
    (hrest : ∀ x ∈ f ⁻¹' Q, x ∉ D → ∃ E : Set A, IsPreconnected E ∧ x ∈ E ∧
      E ⊆ f ⁻¹' Q ∧ Q ⊆ f '' E) {x : A} (hx : x ∈ f ⁻¹' Q) :
    f '' connectedComponentIn (f ⁻¹' Q) x = Q ∨ connectedComponentIn (f ⁻¹' Q) x = D := by
  let C := connectedComponentIn (f ⁻¹' Q) x
  have hc : C ⊆ f ⁻¹' Q := connectedComponentIn_subset _ _
  by_cases h : C ⊆ D
  · exact Or.inr (h.antisymm (hD.subset_connectedComponentIn (h (mem_connectedComponentIn hx)) hDF))
  · obtain ⟨y, hy, hy'⟩ := Set.not_subset.1 h
    obtain ⟨E, he, hyE, hE, hQ⟩ := hrest y (hc hy) hy'
    exact Or.inl ((image_subset_iff.2 hc).antisymm (hQ.trans (image_mono (by
      change E ⊆ connectedComponentIn (f ⁻¹' Q) x
      rw [connectedComponentIn_eq hy]
      exact he.subset_connectedComponentIn hyE hE))))

abbrev Piece (e : I → X) (s t : S) (Q : Set Y) :=
  e '' ((fold s t ∘ e) ⁻¹' Q)
theorem piece_sub (e : I → X) (s t : S) (Q : Set Y) : Piece e s t Q ⊆ fold s t ⁻¹' Q :=
  image_subset_iff.2 Subset.rfl

theorem ray_piece (e : I → X) (he : Continuous e) (s t b : S) (g : I → I)
    (hmono : Monotone g ∨ Antitone g) (h : ∀ u, fold s t (e u) = radial b (g u))
    {Q : Set Y} (hc : IsCompact Q) (hq : IsPreconnected Q) : IsPreconnected (Piece e s t Q) := by
  apply IsPreconnected.image _ _ he.continuousOn
  apply isPreconnected_iff_ordConnected.2
  refine ⟨fun {a} ha {c} hc' u hu ↦ ?_⟩
  change fold s t (e u) ∈ Q
  rw [h]
  change fold s t (e a) ∈ Q at ha
  change fold s t (e c) ∈ Q at hc'
  rw [h] at ha hc'
  rcases hmono with hm | hm
  · exact (ray_ord hc hq b).out ha hc' ⟨hm hu.1, hm hu.2⟩
  · exact (ray_ord hc hq b).out hc' ha ⟨hm hu.2, hm hu.1⟩

theorem order_third : Monotone third := fun _ _ h ↦
  div_le_div_of_nonneg_right h (by norm_num : (0:ℝ) ≤ 3)
theorem order_ret : Antitone ret := fun a b h ↦
  sub_le_sub_left (div_le_div_of_nonneg_right (show a.val ≤ b.val from h)
    (by norm_num : (0:ℝ) ≤ 3)) 1

theorem distinct_legs {s t : S} (hst : s ≠ t) {a b : I} (h : radial s a = radial t b) :
    radial s a = v := by
  have e : a = b := by simpa only [ht_radial] using congrArg ht h
  subst b
  by_cases h0 : a.val = 0
  · simp only [show a = 0 from Subtype.ext h0, radial_zero]
  · have h' := congrArg (fun z : Y ↦ z.val.2) h
    have hs : a.val*s.val = a.val*t.val := by simpa only [mul_eq_mul_left_iff, Icc.coe_eq_zero,
        radial, pt, add_sub_cancel] using h'
    exact (hst (Subtype.ext (mul_left_cancel₀ h0 hs))).elim

theorem semi_fold {s t : S} (hst : s ≠ t) :
    PearlTopologyProceedings1.IsSemiConfluentMap (fold s t) := by
  refine ⟨cont_fold s t, surj_fold s t, fun Q hcomp hconn _ x y ↦ ?_⟩
  let f := fold s t
  let C := core '' Q
  let P := Piece e1 s t Q
  let R := Piece e2 s t Q
  let B := Piece e3 s t Q
  have hC : IsPreconnected C := hconn.2.image _ cont_core.continuousOn
  have hP : IsPreconnected P :=
    ray_piece _ cont_e1 _ _ s third (Or.inl order_third) (fold_e1 s t) hcomp hconn.2
  have hR : IsPreconnected R :=
    ray_piece _ cont_e2 _ _ t id (Or.inl monotone_id) (fold_e2 s t) hcomp hconn.2
  have hB : IsPreconnected B :=
    ray_piece _ cont_e3 _ _ t ret (Or.inr order_ret) (fold_e3 s t) hcomp hconn.2
  have hcsub : C ⊆ f ⁻¹' Q := by rintro _ ⟨w, hw, rfl⟩; simpa [f] using hw
  have hcov : Q ⊆ f '' C := fun w hw ↦ ⟨core w, ⟨w, hw, rfl⟩, fold_core ..⟩
  have hparts {x : X} (hx : x ∈ f ⁻¹' Q) : x ∈ C ∨ x ∈ P ∨ x ∈ R ∨ x ∈ B := by
    rcases casesX x with (⟨w, rfl⟩ | ⟨u, rfl⟩ | ⟨u, rfl⟩ | ⟨u, rfl⟩)
    · exact Or.inl ⟨w, by simpa [f] using hx, rfl⟩
    · exact Or.inr (Or.inl ⟨u, hx, rfl⟩)
    · exact Or.inr (Or.inr (Or.inl ⟨u, hx, rfl⟩))
    · exact Or.inr (Or.inr (Or.inr ⟨u, hx, rfl⟩))
  let Full (z : X) := ∃ E : Set X, IsPreconnected E ∧ z ∈ E ∧ E ⊆ f ⁻¹' Q ∧ Q ⊆ f '' E
  have ans : ∃ D : Set X, IsPreconnected D ∧ D ⊆ f ⁻¹' Q ∧ ∀ z ∈ f ⁻¹' Q, z ∉ D → Full z := by
    by_cases hv : v ∈ Q
    · let T := (C ∪ P) ∪ R
      have hpc : core v ∈ C := ⟨v, hv, rfl⟩
      have hpp : core v ∈ P := ⟨0, by change fold s t (core v) ∈ Q; simpa using hv, rfl⟩
      have hpr : core v ∈ R := ⟨0, by simpa [comp_def, e2_zero] using hv, rfl⟩
      have hT : IsPreconnected T :=
        (hC.union (core v) hpc hpp hP).union (core v) (Or.inl hpc) hpr hR
      refine ⟨B, hB, piece_sub .., fun z hz hb ↦ ⟨T, hT, ?_,
          union_subset (union_subset hcsub (piece_sub ..)) (piece_sub ..),
        hcov.trans (image_mono (fun w hw ↦ Or.inl (Or.inl hw)))⟩⟩
      rcases hparts hz with h | h | h | h
      exacts [Or.inl (Or.inl h), Or.inl (Or.inr h), Or.inr h, (hb h).elim]
    · by_cases hs : (Q ∩ range (radial s)).Nonempty
      · obtain ⟨_, hw, ⟨a, rfl⟩⟩ := hs
        have hsingle := single_ray hconn.2 hv hw
        have hnt (u : I) : radial t u ∉ Q := by
          intro hu
          obtain ⟨b, hb⟩ := hsingle hu
          exact hv ((distinct_legs hst hb) ▸ hb.symm ▸ hu)
        refine ⟨P, hP, piece_sub .., fun z hz hp ↦ ?_⟩
        rcases hparts hz with h | h | ⟨u, hu, rfl⟩ | ⟨u, hu, rfl⟩
        · exact ⟨C, hC, h, hcsub, hcov⟩
        · exact (hp h).elim
        · exact (hnt u (by simpa [comp_def] using hu)).elim
        · exact (hnt (ret u) (by simpa [comp_def] using hu)).elim
      · refine ⟨B, hB, piece_sub .., fun z hz hb ↦ ?_⟩
        rcases hparts hz with h | ⟨u, hu, rfl⟩ | ⟨u, hu, rfl⟩ | h
        · exact ⟨C, hC, h, hcsub, hcov⟩
        · exact (hs ⟨radial s (third u), by simpa [comp_def] using hu, mem_range_self _⟩).elim
        · have h := single_ray hconn.2 hv (show radial t u ∈ Q by simpa [comp_def] using hu)
          refine ⟨R, hR, ⟨u, hu, rfl⟩, piece_sub .., fun w hw ↦ ?_⟩
          obtain ⟨u', rfl⟩ := h hw
          exact ⟨e2 u', ⟨u', by simpa [comp_def] using hw, rfl⟩, fold_e2 ..⟩
        · exact (hb h).elim
  obtain ⟨D, hd, hsub, hrest⟩ := ans
  have dx := component_dichotomy f Q D hd hsub hrest x.property
  have dy := component_dichotomy f Q D hd hsub hrest y.property
  change f '' (Subtype.val '' connectedComponent x) ⊆ f '' (Subtype.val '' connectedComponent y) ∨ _
  rw [← connectedComponentIn_eq_image x.property, ← connectedComponentIn_eq_image y.property]
  rcases dx with h | h
  · right
    rw [h]
    exact image_subset_iff.2 (connectedComponentIn_subset _ _)
  · rcases dy with h' | h'
    · left
      rw [h']
      exact image_subset_iff.2 (connectedComponentIn_subset _ _)
    · rw [h, h']
      exact Or.inl Subset.rfl

/-! ## Failure on the limiting ray -/

def lo : I := third 1
def hi : I := ret 1
def testQ : Set Y := radial slope0 '' Icc lo hi
theorem lohi : lo < hi := by change (1:ℝ)/3 < 1-1/3; norm_num
theorem test_mem (u : I) : radial slope0 u ∈ testQ ↔ u ∈ Icc lo hi :=
  ⟨fun ⟨w, hw, h⟩ ↦ (show w = u by simpa using congrArg ht h) ▸ hw, fun h ↦ ⟨u, h, rfl⟩⟩

theorem isolated_in {A : Type} [TopologicalSpace A] [T1Space A] {F : Set A} (x : F)
    {U : Set A} (ho : IsOpen U) (hx : x.val ∈ U) (h : ∀ y ∈ F, y ∈ U → y = x.val) :
    Subtype.val '' connectedComponent x = {x.val} := by
  have eq : (Subtype.val : F → A) ⁻¹' U = {x} := by
    ext y
    exact ⟨fun hy ↦ Subtype.ext (h y.val y.property hy), fun e ↦ (mem_singleton_iff.1 e) ▸ hx⟩
  have hcl : IsClopen ({x} : Set F) :=
    ⟨isClosed_singleton, eq ▸ (ho.preimage continuous_subtypeVal)⟩
  exact (by rw [show connectedComponent x = {x} from (hcl.connectedComponent_subset rfl).antisymm
    (singleton_subset_iff.2 mem_connectedComponent), image_singleton])

theorem not_semi : ¬ PearlTopologyProceedings1.IsSemiConfluentMap (fold slope0 slope0) := by
  intro h
  let f := fold slope0 slope0
  let F := f ⁻¹' testQ
  let x : F := ⟨e1 1,
    by change fold _ _ (e1 1) ∈ testQ; rw [fold_e1, test_mem]; exact ⟨le_rfl, lohi.le⟩⟩
  let y : F := ⟨e3 1,
    by change fold _ _ (e3 1) ∈ testQ; rw [fold_e3, test_mem]; exact ⟨lohi.le, le_rfl⟩⟩
  have hU : IsOpen {z : X | 0 < z.val.2.1.val} := isOpen_lt continuous_const (by fun_prop)
  have hV : IsOpen {z : X | 0 < z.val.2.2.2.val} := isOpen_lt continuous_const (by fun_prop)
  have hx := isolated_in x hU (show 0 < (1:ℝ) by norm_num) (by
    intro z hz hu
    rcases casesX z with (⟨w, rfl⟩ | ⟨u, rfl⟩ | ⟨u, rfl⟩ | ⟨u, rfl⟩)
    · exact ((lt_irrefl (0:ℝ)) hu).elim
    · obtain hw := ((test_mem _).1 (by simpa [F, f] using hz)).1
      change (1:ℝ)/3 ≤ u.val/3 at hw
      have eu : u = 1 := Subtype.ext (by change u.val = 1; linarith [u.property.2])
      exact congrArg e1 eu
    · exact ((lt_irrefl (0:ℝ)) hu).elim
    · exact ((lt_irrefl (0:ℝ)) hu).elim)
  have hy := isolated_in y hV (show 0 < (1:ℝ) by norm_num) (by
    intro z hz hu
    rcases casesX z with (⟨w, rfl⟩ | ⟨u, rfl⟩ | ⟨u, rfl⟩ | ⟨u, rfl⟩)
    · exact ((lt_irrefl (0:ℝ)) hu).elim
    · exact ((lt_irrefl (0:ℝ)) hu).elim
    · exact ((lt_irrefl (0:ℝ)) hu).elim
    · obtain hw := ((test_mem _).1 (by simpa [F, f] using hz)).2
      change 1-u.val/3 ≤ 1-(1:ℝ)/3 at hw
      have eu : u = 1 := Subtype.ext (by change u.val = 1; linarith [u.property.2])
      exact congrArg e3 eu)
  have hQ : IsConnected testQ := (isConnected_Icc lohi.le).image _ (cont_ray slope0).continuousOn
  obtain hh := h.2.2 testQ (isCompact_Icc.image (cont_ray slope0)) hQ hQ.1 x y
  change f '' (Subtype.val '' connectedComponent x) ⊆ f '' (Subtype.val '' connectedComponent y) ∨
    f '' (Subtype.val '' connectedComponent y) ⊆ f '' (Subtype.val '' connectedComponent x) at hh
  have e : f x.val ≠ f y.val := fun he ↦ lohi.ne (by simpa [x, y, f, lo, hi] using congrArg ht he)
  simp only [hx, image_singleton, hy, subset_singleton_iff, mem_singleton_iff, forall_eq, e,
      e.symm, or_self] at hh

/-- The sequence folds two additional intervals onto distinct rays of the harmonic fan.
Its uniform limit folds them onto the same ray and fails semi-confluence. -/
public theorem disproved :
    ¬ PearlTopologyProceedings1.PearlG39UniformLimitSemiConfluentOntoKelley :=
  fun h ↦ not_semi (h X Y (fold slope0 slope0) (fun n ↦ fold (sn n) (sn (n+1)))
    metric_X kelley (fun n ↦ semi_fold (sn_ne n)) uniform)
end
end TopologyByExample.OpenProblems.Solutions.TbeOp4696

end _Consolidated_003

-- Source: TbeOp4699.lean
section _Consolidated_004

/-!
# Extendability of the domain of a refinable map

Given a map from a closed subset of the domain into a compact metric ANR, embed the ANR
in a Banach space. A sufficiently fine map to the range has small oscillation on every
fiber of the given closed subset. Convex selection gives a continuous approximation on
the range. Retracting and using extendability of the range yields a map on the domain
whose restriction to the closed subset is close to the original map. A bounded continuous
extension of their difference makes the restriction exact.

Pearl, *Problems from Topology Proceedings*, Contributed Problem O10, printed p. 40,
asks Koyama’s question for classes of ANRs. The catalogue restricts the target to compact
metrizable ANRs. Chigogidze and Valov, *Extension dimension and refinable maps*,
Proposition 3.3 and Corollary 3.5 (arXiv:math/9909134), establish general results for
CW-complex extension targets. Here we give a direct proof for the catalogue formulation.

This file was written by Codex (OpenAI, GPT-6) under the direction of Evgenii Pavlov.
-/

public section

open Set Metric Function Topology
namespace TopologyByExample.OpenProblems.Solutions.TbeOp4699

noncomputable section

/-- Approximate a Banach-valued map through a map on whose fibers its oscillation is small. -/
private theorem approximate {A Y E : Type} [TopologicalSpace A] [CompactSpace A]
    [TopologicalSpace Y] [T2Space Y]
    [NormalSpace Y] [ParacompactSpace Y] [NormedAddCommGroup E] [NormedSpace ℝ E]
    {q : A → Y} (hq : Continuous q) {u : A → E} (hu : Continuous u)
    {ε : ℝ} (hosc : ∀ a b, q a = q b → dist (u a) (u b) < ε) :
    ∃ v : Y → E, Continuous v ∧ ∀ a, dist (v (q a)) (u a) < ε := by
  classical
  let t (y : Y) : Set E := ⋂ (a : A) (_ : q a = y), ball (u a) ε
  have mem (v : E) (y : Y) : v ∈ t y ↔ ∀ a, q a = y → dist v (u a) < ε := by
    simp only [mem_iInter, mem_ball, t]
  have hop : HasOpenLowerSections t := by
    rw [hasOpenLowerSections_iff_isOpen]
    intro v
    have he : {y | v ∈ t y} = (q '' {a | ε ≤ dist v (u a)})ᶜ := by
      ext y
      simp only [mem_ofPred_eq, mem, mem_compl_iff, mem_image, not_exists, not_and]
      grind
    rw [he]
    exact ((isClosed_le continuous_const (continuous_const.dist hu)).isCompact.image
      hq).isClosed.isOpen_compl
  obtain ⟨v, hv, hv'⟩ := hop.exists_continuous_selection (fun y ↦ by
    by_cases h : y ∈ range q
    · obtain ⟨b, rfl⟩ := h
      exact ⟨u b, (mem ..).2 fun a ha ↦ hosc b a ha.symm⟩
    · exact ⟨0, (mem ..).2 fun a ha ↦ (h ⟨a, ha⟩).elim⟩)
    (fun y ↦ convex_iInter fun a ↦ convex_iInter fun _ ↦ convex_ball ..)
  exact ⟨v, hv, fun a ↦ (mem ..).1 (hv' _) a rfl⟩

/-- Extend a continuous map to a closed ball without increasing its norm bound. -/
private theorem extend_bounded {X E : Type} [MetricSpace X]
    [NormedAddCommGroup E] [NormedSpace ℝ E] [CompleteSpace E]
    {F : Set X} (hF : IsClosed F) {u : F → E} (hu : Continuous u)
    {ε : ℝ} (hε : 0 ≤ ε) (hul : ∀ x, u x ∈ closedBall 0 ε) :
    ∃ v : X → E, Continuous v ∧ (∀ x, v x ∈ closedBall 0 ε) ∧ ∀ x : F, v x.val = u x := by
  classical
  let t (x : X) : Set E := if h : x ∈ F then {u ⟨x,h⟩} else closedBall 0 ε
  have lsc : LowerHemicontinuous t := by
    rw [lowerHemicontinuous_iff_isOpen_inter_nonempty]
    intro O hO
    by_cases ho : (closedBall (0 : E) ε ∩ O).Nonempty
    · have eq : {x | (t x ∩ O).Nonempty} = ((Subtype.val : F → X) '' (u ⁻¹' Oᶜ))ᶜ := by
        ext x
        by_cases hx : x ∈ F
        · simp only [mem_ofPred_eq, hx, ↓reduceDIte, singleton_inter_nonempty, preimage_compl,
            image_val_compl, mem_compl_iff, mem_sdiff, mem_image, mem_preimage, Subtype.exists,
            exists_and_right, exists_eq_right, exists_true_left, true_and, Decidable.not_not, t]
        · simp only [mem_ofPred_eq, hx, ↓reduceDIte, ho, preimage_compl, image_val_compl,
            mem_compl_iff, mem_sdiff, mem_image, mem_preimage, Subtype.exists, exists_and_right,
            exists_eq_right, IsEmpty.exists_iff, not_false_eq_true, and_true, t]
      rw [eq]
      exact (hF.isClosedMap_subtypeVal _ (hO.isClosed_compl.preimage hu)).isOpen_compl
    · have eq : {x | (t x ∩ O).Nonempty} = ∅ := by
        apply eq_empty_iff_forall_notMem.2
        intro x hx
        apply ho
        refine hx.mono (inter_subset_inter_left O ?_)
        dsimp only [t]
        split_ifs with hm
        · exact singleton_subset_iff.2 (hul _)
        · rfl
      rw [eq]
      exact isOpen_empty
  obtain ⟨v, hv, hs⟩ := lsc.exists_continuous_selection
    (fun x ↦ by dsimp [t]; split_ifs <;> simp [hε])
    (fun x ↦ by
      dsimp [t]; split_ifs <;> first | exact convex_singleton _ | exact convex_closedBall ..)
    (fun x ↦ by
      dsimp [t]; split_ifs <;> first | exact isClosed_singleton | exact isClosed_closedBall)
  refine ⟨v, hv, fun x ↦ ?_, fun x ↦ by simpa [t, x.property] using hs x.val⟩
  by_cases hx : x ∈ F
  · have e : v x = u ⟨x,hx⟩ := by simpa [t, hx] using hs x
    exact e ▸ hul _
  · simpa [t, hx] using hs x

/-- The retraction moves points uniformly little near its compact fixed set. -/
private theorem retract_margin {K E : Type} [TopologicalSpace K] [CompactSpace K] [MetricSpace E]
    (e : K → E) (he : Continuous e) {U : Set E} (hU : IsOpen U)
    (hm : ∀ k, e k ∈ U) (r : U → K) (hr : Continuous r) (hfix : ∀ k, r ⟨e k, hm k⟩ = k)
    {ε : ℝ} (hε : 0 < ε) :
    ∃ δ > 0, ∀ k z, dist z (e k) < δ → ∃ hz : z ∈ U, dist (e (r ⟨z,hz⟩)) (e k) < ε := by
  let O (k : K) : Set E := Subtype.val '' {z : U | dist z.val (e k) < ε/2 ∧
      dist (e (r z)) (e k) < ε/2}
  have ho (k : K) : IsOpen (O k) := hU.isOpenMap_subtypeVal _ <|
    (isOpen_lt (continuous_subtypeVal.dist continuous_const) continuous_const).inter
      (isOpen_lt ((he.comp hr).dist continuous_const) continuous_const)
  have hc : range e ⊆ ⋃ k, O k := by
    rintro _ ⟨k, rfl⟩
    exact mem_iUnion.2 ⟨k, ⟨⟨e k, hm k⟩, by simp [hfix, half_pos hε], rfl⟩⟩
  obtain ⟨δ, hδ, hd⟩ := lebesgue_number_lemma_of_metric (isCompact_range he) ho hc
  refine ⟨δ,hδ, fun k z hz ↦ ?_⟩
  obtain ⟨j, hj⟩ := hd _ (mem_range_self k)
  obtain ⟨w, hw, hwe⟩ := hj (mem_ball_self hδ)
  obtain ⟨⟨_, hzu⟩, hzz, rfl⟩ := hj hz
  refine ⟨hzu, (dist_triangle _ (e j) _).trans_lt ?_⟩
  rw [dist_comm (e j) (e k), ← hwe]
  linarith [hzz.2, hw.1]

/-- Koyama's extension problem for refinable maps. -/
theorem proved : PearlTopologyProceedings1.PearlO10RefinableMapPreservesAnrExtendability := by
  classical
  intro X Y K _ _ _ r _ _ hK _ _ hmap hY F f hF hf
  obtain ⟨hKC, hKM, hANR⟩ := hK
  let := TopologicalSpace.metrizableSpaceMetric K
  let e := kuratowskiEmbedding K
  have hei := kuratowskiEmbedding.isometry K
  have he : Continuous e := hei.continuous
  obtain ⟨U, ρ, hKU, hU, hρ, hfix⟩ := hANR _ e inferInstance (he.isClosedEmbedding hei.injective)
  obtain ⟨ε, hε, hth⟩ := (isCompact_range he).exists_cthickening_subset_open hU hKU
  obtain ⟨δ, hδ, hd⟩ := retract_margin e he hU (fun k ↦ hKU (mem_range_self k)) ρ hρ hfix hε
  let : CompactSpace F := isCompact_iff_compactSpace.mp hF.isCompact
  obtain ⟨η, hη, hu⟩ := Metric.uniformContinuous_iff.mp
    (CompactSpace.uniformContinuous_of_continuous (he.comp hf)) δ hδ
  obtain ⟨q, hq, _, _, hqosc⟩ := hmap η hη
  let qF (x : F) := q x.val
  have hqF : Continuous qF := hq.comp continuous_subtypeVal
  obtain ⟨a, ha, ha'⟩ := approximate hqF (he.comp hf)
    (fun x y h ↦ hu (hqosc _ _ _ rfl h.symm))
  let R := range qF
  have memU (y : R) : a y ∈ U := by
    obtain ⟨x, hx⟩ := y.property
    obtain ⟨hz, _⟩ := hd (f x) _ (ha' x)
    simpa only [hx] using hz
  let fR (y : R) := ρ ⟨a y, memU y⟩
  have hfR : Continuous fR := hρ.comp ((ha.comp continuous_subtypeVal).subtype_mk _)
  obtain ⟨b, hb, hb'⟩ := hY R fR (isCompact_range hqF).isClosed hfR
  let v (x : X) := e (b (q x))
  have hv : Continuous v := he.comp (hb.comp hq)
  let d (x : F) := e (f x) - v x
  have hd' : Continuous d := (he.comp hf).sub (hv.comp continuous_subtypeVal)
  have hdn (x : F) : d x ∈ closedBall 0 ε := by
    obtain ⟨hz, hh⟩ := hd (f x) _ (ha' x)
    have hbx := hb' (⟨qF x, mem_range_self x⟩ : R)
    change b (q x) = ρ ⟨a (qF x), _⟩ at hbx
    simpa [d, v, mem_closedBall, dist_eq_norm, hbx, norm_sub_rev] using hh.le
  obtain ⟨D, hD, hDb, hDF⟩ := extend_bounded hF hd' hε.le hdn
  have hW (x : X) : v x + D x ∈ U := by
    apply hth (mem_cthickening_of_dist_le _ (v x) _ _ (mem_range_self _) ?_)
    simpa only [dist_self_add_left, mem_closedBall, dist_zero_right] using hDb x
  refine ⟨fun x ↦ ρ ⟨v x + D x, hW x⟩, hρ.comp ((hv.add hD).subtype_mk _), fun x ↦ ?_⟩
  have hh : v x.val + D x.val = e (f x) := by rw [hDF]; dsimp only [d]; abel
  exact (congrArg ρ (Subtype.ext hh)).trans (hfix _)
end

end TopologyByExample.OpenProblems.Solutions.TbeOp4699

end
end _Consolidated_004

-- Source: TbeOp4304.lean
section _Consolidated_005

/-!
# TBE-OP-4304: a fixed point outside the least finite derived set

We prove `disproved : ¬ PearlH18GeneratingSequenceFixedPointLastDerived`, a negative answer to
the first question of Wilson's contributed problem H18 in the *Topology Proceedings* problem list:
for a countable compact metric space `A` and a continuous surjection `g : A → A` with a generating
sequence, a fixed point of `g` need not lie in `A^(α₀)`, where `α₀` is the least ordinal for which
the Cantor–Bendixson derivative `A^(α₀)` is finite.

Let `B = ℕ ∪ {∞}` be a convergent sequence and `A = B ⊕ (ℕ × B)⁺`, the sum of `B` (points `lⱼ`,
limit `p`) and the one-point compactification of countably many copies of `B` (points `r(j, t)`,
point at infinity `q`). Then `A' = {p, q} ∪ {r(j, ∞)}` is infinite and `A'' = {q}`, so `α₀ = 2`
and `p ∉ A^(α₀)`. The map `g` fixes `p` and `q`, shifts `lⱼ₊₁ ↦ lⱼ` and `r(j + 1, t) ↦ r(j, t)`,
and sends `l₀ ↦ q` and `r(0, t) ↦ p`; it is a continuous surjection. Concatenating the descents
`lₘ₋₁, …, l₀, r(m, tₘ), …, r(0, tₘ)`, with labels `tₘ` taking every value in `B` infinitely often,
gives a sequence clustering at every point of `A` with `dist (g xₙ) xₙ₊₁ → 0`, so
`TbeOp4304.Generating` supplies a generating sequence. In this example the least finite derivative
is also the last nonempty one. The answer is elementary for the question as printed.

The example and the proof were found and formalized by an AI model (OpenAI's Codex,
GPT-6.2 Astra) and checked by Claude agents and by Lean. No published source recording this
answer was found; the result is not claimed as new and may well be known.

This file was written by Codex (OpenAI's AI model, GPT-6.2 Astra) and checked and edited by
Claude (Anthropic's AI model), working under the direction of Lucas Wiman (lucaswiman).
-/

namespace TopologyByExample.OpenProblems.Solutions.TbeOp4304

open Set Filter Function Topology TopologicalSpace
open scoped _root_.OnePoint

private abbrev B := OnePoint ℕ
private abbrev R := OnePoint (ℕ × B)
private abbrev A := B ⊕ R

private instance : Countable B := inferInstanceAs (Countable (Option ℕ))
private instance : Countable R := inferInstanceAs (Countable (Option (ℕ × B)))

private theorem cofiniteNat : coclosedCompact ℕ = atTop := by
  rw [coclosedCompact_eq_cocompact, cocompact_eq_cofinite, Nat.cofinite_eq_atTop]

private theorem escape : coclosedCompact (ℕ × B) = comap Prod.fst atTop := by
  rw [coclosedCompact_eq_cocompact, ← coprod_cocompact, cocompact_eq_bot (X := B), coprod_bot,
    cocompact_eq_cofinite, Nat.cofinite_eq_atTop]

private theorem firstCountableCompactification {Y : Type} [TopologicalSpace Y]
    [FirstCountableTopology Y] [IsCountablyGenerated (coclosedCompact Y)] :
    FirstCountableTopology (OnePoint Y) := by
  constructor
  intro z
  induction z using OnePoint.rec with
  | infty => rw [OnePoint.nhds_infty_eq]; infer_instance
  | coe y => rw [OnePoint.nhds_coe_eq]; infer_instance

private instance : FirstCountableTopology B := by
  have : IsCountablyGenerated (coclosedCompact ℕ) := cofiniteNat ▸ inferInstance
  exact firstCountableCompactification

private instance : FirstCountableTopology R := by
  have : IsCountablyGenerated (coclosedCompact (ℕ × B)) := escape ▸ inferInstance
  exact firstCountableCompactification

private instance : MetrizableSpace A := metrizableSpace_of_t3_secondCountable A

private def p : A := Sum.inl ∞
private def q : A := Sum.inr ∞
private def l (i : ℕ) : A := Sum.inl (i : B)
private def r (i : ℕ) (t : B) : A := Sum.inr ((i, t) : R)

private theorem limNat : Tendsto (fun n : ℕ ↦ (n : B)) atTop (𝓝 ∞) :=
  cofiniteNat ▸ OnePoint.tendsto_coe_infty

private theorem limLeft : Tendsto l atTop (𝓝 p) := (continuous_inl.tendsto _).comp limNat

private theorem limRight {I : Type*} {F : Filter I} {j : I → ℕ} (h : Tendsto j F atTop)
    (t : I → B) : Tendsto (fun i ↦ r (j i) (t i)) F (𝓝 q) := by
  apply (continuous_inr.tendsto _).comp
  have ht : Tendsto (fun i ↦ (j i, t i)) F (coclosedCompact (ℕ × B)) := by
    rwa [escape, tendsto_comap_iff]
  exact OnePoint.tendsto_coe_infty.comp ht

private def leftStep : ℕ → A
  | 0 => q
  | n + 1 => l n

private def rightStep : ℕ → B → A
  | 0, _ => p
  | n + 1, t => r n t

private def g : A → A :=
  Sum.elim (fun b ↦ b.elim p leftStep) (fun b ↦ b.elim q (fun v ↦ rightStep v.1 v.2))

private theorem continuous_g : Continuous g := by
  apply Continuous.sumElim
  · apply (OnePoint.continuous_iff_from_nat _).2
    apply (limLeft.comp (tendsto_sub_atTop_nat 1)).congr'
    filter_upwards [eventually_gt_atTop 0] with n hn
    obtain ⟨n, rfl⟩ := Nat.exists_eq_succ_of_ne_zero hn.ne'
    rfl
  · apply (OnePoint.continuous_iff _).2
    constructor
    · rw [escape]
      have hfst : Tendsto (Prod.fst : ℕ × B → ℕ) (comap Prod.fst atTop) atTop := tendsto_comap
      apply (limRight ((tendsto_sub_atTop_nat 1).comp hfst) Prod.snd).congr'
      filter_upwards [hfst.eventually (eventually_gt_atTop 0)] with v hv
      obtain ⟨_ | n, t⟩ := v
      · contradiction
      · rfl
    · apply continuous_prod_of_discrete_left.mpr
      rintro (_ | n)
      · exact continuous_const
      · exact continuous_inr.comp (OnePoint.continuous_coe.comp (continuous_const.prodMk
          continuous_id))

private theorem surjective_g : Surjective g := by
  rintro (b | b)
  · induction b using OnePoint.rec with
    | infty => exact ⟨p, rfl⟩
    | coe i => exact ⟨l (i + 1), rfl⟩
  · induction b using OnePoint.rec with
    | infty => exact ⟨q, rfl⟩
    | coe v => exact ⟨r (v.1 + 1) v.2, rfl⟩

private def orbit (label : ℕ → B) (n : ℕ) : A :=
  let (u, v) := n.unpair
  if u < v then l (v - 1 - u) else r (u - v) (label u)

private theorem orbit_pair (label : ℕ → B) (u v : ℕ) :
    orbit label (Nat.pair u v) = if u < v then l (v - 1 - u) else r (u - v) (label u) := by
  simp only [orbit, Nat.unpair_pair]

private theorem denseTails (label : ℕ → B) (hl : ∀ t N, ∃ m ≥ N, label m = t) :
    ∀ a, MapClusterPt a atTop (orbit label) := by
  intro a
  apply mapClusterPt_atTop_iff_forall_mem_closure.mpr
  intro N
  let C := closure (orbit label '' Ici N)
  have hL (i : ℕ) : l i ∈ C := by
    let m := N + i + 1
    have h : N < m := by dsimp only [m]; omega
    apply subset_closure
    refine ⟨Nat.pair N m, (Nat.left_le_pair N m), ?_⟩
    simp only [orbit_pair, h, ↓reduceIte, add_tsub_cancel_right, add_tsub_cancel_left, m]
  have hR (i : ℕ) (t : B) : r i t ∈ C := by
    obtain ⟨m, hm, ht⟩ := hl t (max N i)
    have hi : i ≤ m := (le_max_right ..).trans hm
    refine subset_closure ⟨Nat.pair m (m - i), ((le_max_left ..).trans hm).trans
      (Nat.left_le_pair ..), ?_⟩
    simp only [orbit_pair, Nat.not_lt.mpr (Nat.sub_le ..), ↓reduceIte, Nat.sub_sub_self hi, ht]
  rcases a with b | b
  · induction b using OnePoint.rec with
    | coe i => exact hL i
    | infty => exact isClosed_closure.mem_of_tendsto limLeft (.of_forall hL)
  · induction b using OnePoint.rec with
    | coe v => exact hR v.1 v.2
    | infty =>
      exact isClosed_closure.mem_of_tendsto (limRight tendsto_id (fun _ ↦ ∞))
        (.of_forall fun i ↦ hR i ∞)

noncomputable local instance : MetricSpace A := metrizableSpaceMetric A

private theorem asymptotic (label : ℕ → B) :
    Tendsto (fun n ↦ dist (g (orbit label n)) (orbit label (n + 1))) atTop (𝓝 0) := by
  apply Metric.tendsto_atTop.mpr
  intro ε hε
  obtain ⟨L, hL⟩ := Metric.tendsto_atTop.mp limLeft ε hε
  obtain ⟨R₀, hR⟩ := Metric.tendsto_atTop.mp (limRight tendsto_id label) ε hε
  let N := max L R₀
  have step (u v : ℕ) (hb : N ≤ max u v) :
      dist (g (orbit label (Nat.pair u v))) (orbit label (Nat.pair u v + 1)) < ε := by
    by_cases huv : u < v
    · rw [orbit_pair, ite_eq_left huv]
      by_cases h : u + 1 < v
      · have he : Nat.pair u v + 1 = Nat.pair (u + 1) v := by simp [Nat.pair, huv, h, add_assoc]
        have hk : v - 1 - u = v - 1 - (u + 1) + 1 := by omega
        rw [he, orbit_pair, ite_eq_left h, hk]
        simpa only [show ∀ i, g (l (i + 1)) = l i from fun _ ↦ rfl, dist_self] using hε
      · have he : Nat.pair u v + 1 = Nat.pair v 0 := by
          simp only [Nat.pair, huv, ↓reduceIte, not_lt_zero, add_zero]; omega
        have hk : v - 1 - u = 0 := by omega
        rw [he, orbit_pair, ite_eq_right (Nat.not_lt_zero _), Nat.sub_zero, hk]
        exact (dist_comm q _ ▸ hR v (le_trans (le_max_right ..) (max_eq_right huv.le ▸ hb)) :
          dist q (r v (label v)) < ε)
    · rw [orbit_pair, ite_eq_right huv]
      by_cases h : v < u
      · have he : Nat.pair u v + 1 = Nat.pair u (v + 1) := by
          simp [Nat.pair, huv, Nat.not_lt.mpr (by omega : v + 1 ≤ u), add_assoc]
        have hk : u - v = u - (v + 1) + 1 := by omega
        rw [he, orbit_pair, ite_eq_right (Nat.not_lt.mpr (by omega)), hk]
        simpa only [show ∀ i t, g (r (i + 1) t) = r i t from fun _ _ ↦ rfl, dist_self] using hε
      · have hvu : v = u := by omega
        subst v
        have he : Nat.pair u u + 1 = Nat.pair 0 (u + 1) := by
          simp [Nat.pair]; ring
        rw [he, orbit_pair, ite_eq_left (Nat.zero_lt_succ _)]
        simp only [Nat.sub_self, Nat.add_sub_cancel, Nat.sub_zero]
        exact (dist_comm p _ ▸ hL u ((le_max_left ..).trans (max_self u ▸ hb)) :
          dist p (l u) < ε)
  refine ⟨(N + 1) ^ 2, fun n hn ↦ ?_⟩
  obtain ⟨⟨u, v⟩, rfl⟩ := Nat.pairEquiv.surjective n
  change (N + 1) ^ 2 ≤ Nat.pair u v at hn
  have hb : N ≤ max u v := by
    by_contra! hh
    exact (Nat.pair_lt_max_add_one_sq u v).not_ge
      ((Nat.pow_le_pow_left (by omega : max u v + 1 ≤ N + 1) 2).trans hn)
  change dist (dist (g (orbit label (Nat.pair u v))) (orbit label (Nat.pair u v + 1))) 0 < ε
  simpa only [Real.dist_eq, sub_zero, abs_of_nonneg dist_nonneg] using step u v hb

private abbrev D := iteratedDerivedSet (univ : Set A)

private theorem deriv_succ (α : Ordinal.{0}) :
    D (Order.succ α) = {x ∈ D α | x ∈ closure (D α \ {x})} := by
  rw [Order.succ_eq_add_one, D, iteratedDerivedSet_succ, relDerivedSet_apply]
  ext x
  simp only [mem_inter_iff, mem_derivedSet, accPt_principal_iff_clusterPt, mem_ofPred_eq,
    mem_closure_iff_clusterPt, and_comm]

private theorem open_block (j : ℕ) : IsOpenMap (r j) := by
  have hm : IsOpenMap (Prod.mk j : B → ℕ × B) := by
    intro U hU
    rw [← singleton_prod]
    exact (isOpen_discrete _).prod hU
  exact isOpenMap_inr.comp (OnePoint.isOpenMap_coe.comp hm)

private theorem open_nat (j : ℕ) : IsOpen ({(j : B)} : Set B) := by
  simpa only [image_singleton] using OnePoint.isOpenMap_coe { j } (isOpen_discrete _)

private theorem isolated_not_first {a : A} (ha : IsOpen ({a} : Set A)) : a ∉ D 1 := by
  rw [show (1 : Ordinal) = Order.succ 0 from by norm_num [Order.succ_eq_add_one], deriv_succ]
  intro h
  obtain ⟨y, rfl : y = a, hy⟩ := mem_closure_iff_nhds.mp h.2 _ (ha.mem_nhds rfl)
  exact hy.2 rfl

private theorem left_not_first (j : ℕ) : l j ∉ D 1 := by
  apply isolated_not_first
  simpa only [l, image_singleton] using isOpenMap_inl ({(j : B)} : Set B) (open_nat j)

private theorem right_not_first (j k : ℕ) : r j k ∉ D 1 := by
  apply isolated_not_first
  simpa only [image_singleton] using open_block j ({(k : B)} : Set B) (open_nat k)

private theorem second_exclusion {x : A} {U : Set A} (ho : IsOpen U) (hx : x ∈ U)
    (hs : ∀ y ∈ U, y ∈ D 1 → y = x) : x ∉ D 2 := by
  rw [show (2 : Ordinal) = Order.succ 1 from by norm_num [Order.succ_eq_add_one], deriv_succ]
  intro h
  obtain ⟨y, hy, hd, hn⟩ := mem_closure_iff_nhds.mp h.2 _ (ho.mem_nhds hx)
  exact hn (hs y hy hd)

private theorem p_not_second : p ∉ D 2 := by
  apply second_exclusion isOpen_range_inl (mem_range_self (∞ : B))
  rintro _ ⟨b, rfl⟩ hb
  induction b using OnePoint.rec with
  | infty => rfl
  | coe i => exact (left_not_first i hb).elim

private theorem second_subset : D 2 ⊆ {q} := by
  rintro (b | b) hb
  · apply False.elim
    induction b using OnePoint.rec with
    | infty => exact p_not_second hb
    | coe i =>
      exact left_not_first i (iteratedDerivedSet_antitone _ (by norm_num : (1 : Ordinal) ≤ 2) hb)
  · induction b using OnePoint.rec with
    | infty => rfl
    | coe v =>
      obtain ⟨j, t⟩ := v
      apply False.elim
      have h1 := iteratedDerivedSet_antitone (univ : Set A) (by norm_num : (1 : Ordinal) ≤ 2) hb
      induction t using OnePoint.rec with
      | coe k => exact right_not_first j k h1
      | infty =>
        apply second_exclusion (open_block j |>.isOpen_range) (mem_range_self (∞ : B)) _ hb
        rintro _ ⟨t, rfl⟩ ht
        induction t using OnePoint.rec with
        | infty => rfl
        | coe k => exact (right_not_first j k ht).elim

private theorem tip_mem_first (j : ℕ) : r j ∞ ∈ D 1 := by
  rw [show (1 : Ordinal) = Order.succ 0 from by norm_num [Order.succ_eq_add_one], deriv_succ]
  have hcont : Continuous (r j) :=
    continuous_inr.comp (OnePoint.continuous_coe.comp (continuous_const.prodMk continuous_id))
  refine ⟨by simp [D], mem_closure_of_tendsto ((hcont.tendsto _).comp limNat) ?_⟩
  apply Eventually.of_forall
  intro k
  refine ⟨by simp only [D, iteratedDerivedSet_zero, comp_apply, mem_univ], ?_⟩
  intro h
  exact OnePoint.coe_ne_infty k
    (congrArg Prod.snd (OnePoint.coe_injective (Sum.inr_injective h)))

private theorem first_infinite : (D 1).Infinite := by
  apply infinite_of_injective_forall_mem (f := fun j ↦ r j ∞)
  · intro i j h
    exact congrArg Prod.fst (OnePoint.coe_injective (Sum.inr_injective h))
  · exact tip_mem_first

private theorem second_eq : D 2 = {q} := by
  apply Subset.antisymm second_subset
  apply singleton_subset_iff.mpr
  rw [show (2 : Ordinal) = Order.succ 1 from by norm_num [Order.succ_eq_add_one], deriv_succ]
  have ht := limRight tendsto_id (fun _ ↦ (∞ : B))
  refine ⟨(isClosed_iteratedDerivedSet isClosed_univ 1).mem_of_tendsto ht
    (.of_forall tip_mem_first), mem_closure_of_tendsto ht ?_⟩
  exact .of_forall fun i ↦ ⟨tip_mem_first i, fun h ↦ OnePoint.coe_ne_infty (i, (∞ : B))
    (Sum.inr_injective h)⟩

/-- A countable compact metric dynamical system with a generating sequence can have a
fixed point outside its last nonempty Cantor–Bendixson derivative. -/
public theorem disproved :
    ¬ PearlTopologyProceedings1.PearlH18GeneratingSequenceFixedPointLastDerived := by
  intro h
  obtain ⟨d, hd⟩ := exists_surjective_nat B
  let label (m : ℕ) := d m.unpair.1
  have hl (t : B) (N : ℕ) : ∃ m ≥ N, label m = t := by
    obtain ⟨k, rfl⟩ := hd t
    exact ⟨Nat.pair k N, Nat.right_le_pair .., by simp only [Nat.unpair_pair, label]⟩
  obtain ⟨s, T, hbase, hacc, hT, hshift, hmap⟩ :=
    generatingSequence continuous_g (denseTails label hl) (asymptotic label)
  apply p_not_second
  apply h A g s T D 2 inferInstance inferInstance inferInstance continuous_g surjective_g
    (fun a ↦ ⟨hbase a, fun b hb hb0 ↦ (hacc b hb).mp hb0⟩) hacc hT hshift hmap
    iteratedDerivedSet_zero deriv_succ _ (second_eq ▸ finite_singleton q) _ p rfl
  · intro α hpos hlim
    exact iteratedDerivedSet_limit (Order.isSuccLimit_iff_of_orderBot.mpr
      ⟨hpos.ne', Order.isSuccPrelimit_of_succ_lt hlim⟩)
  · intro β hβ
    apply first_infinite.mono
    exact iteratedDerivedSet_antitone _ (Order.lt_two_iff.mp hβ)

end TopologyByExample.OpenProblems.Solutions.TbeOp4304

end _Consolidated_005

-- Source: TbeOp4644.lean
section _Consolidated_006

/-!
# Countable closed migrant covers of subparacompact spaces

If a finite group acts freely by homeomorphisms on a regular `T₁` subparacompact space `X`, then
`X` is covered by countably many closed sets `F` that are *migrant*: `g • F` misses `F` for every
`g ≠ 1`.

The result is Theorem 2.13 of P. C. von Rosenberg, Countable migrant covers, Topology Proceedings
28 (2004), 283–295 (read), stated there for Hausdorff subparacompact spaces; it answers Problem J5
of Pearl's Topology Proceedings problem list (Balogh–Mashburn–Nyikos). The Lean proof takes a
different route from the paper: instead of passing to the orbit space and using Nagata's
characterization of subparacompactness, it extends discrete closed families step by step until each
orbit lies in the union of one family, and then picks one point of each orbit by a well-order on
the family. This route is the agents' own. Not claimed as new; not checked by a human.

This file was written by Claude (Anthropic's AI model) working under the direction of
Lucas Wiman (lucaswiman).
-/

@[expose] public section

open TopologyByExample.OpenProblems.PearlTopologyProceedings1

namespace TopologyByExample.OpenProblems.Solutions.TbeOp4644

/-- A free action of a finite group by homeomorphisms on a regular `T₁` subparacompact space
admits a countable cover by closed migrant sets. -/
theorem proved : PearlJ05SubparacompactFreeFiniteActionMigrant := by
  intro X G _ _ _ act hreg hT1 hsp h1 hmul hfree
  have := hreg
  have := hT1
  exact exists_countable_closed_migrant_cover act hsp h1 hmul hfree

end TopologyByExample.OpenProblems.Solutions.TbeOp4644

end
end _Consolidated_006

-- Source: ConnectedFilter.lean
section _Consolidated_007

/-!
# A countable Hausdorff space whose nondegenerate connected sets form a filter

Choose a filter preserving a family of independent coordinates. Each set outside
the filter admits a cut separating any two of its points. The ranks of the cuts
ensure that every filter member meets enough boundaries to be connected.

This file was written by Codex (OpenAI GPT-6) under the direction of Evgenii Pavlov.
-/

open Set Filter

namespace TopologyByExample.OpenProblems.Solutions.ConnectedFilter

/-- TBE-OP-0622. The members of a filter on the countable plane are exactly
the connected subsets containing at least two points. -/
public theorem op0622 :
    PearlTopologyProceedings1.PearlNewClassicCvidCountableConnectedT2Filter := by
  obtain ⟨I, c, r, F, large, realize, skip, sep⟩ := FilterCuts.exists_cuts
  obtain ⟨t, haus, sets⟩ := FilterCuts.topology_of_cuts c r F large realize skip sep
  refine ⟨ℕ × ℕ, t, inferInstance, inferInstance, haus, connectedSpace_iff_univ.mpr
    ((sets _).mp univ_mem).1, ?_, ?_⟩
  · intro A B ha hA hb hB
    exact (sets _).mp (inter_mem ((sets A).mpr ⟨ha, hA⟩) ((sets B).mpr ⟨hb, hB⟩))
  · intro A B ha hA h
    exact ((sets B).mp (mem_of_superset ((sets A).mpr ⟨ha, hA⟩) h)).1

end TopologyByExample.OpenProblems.Solutions.ConnectedFilter

end _Consolidated_007

-- Source: TbeOp1153.lean
section _Consolidated_008

/-!
# TBE-OP-1153: finite powers minimal does not imply all powers minimal

D. L. Grant asked (Problem L2 of *Problems from Topology Proceedings*, ed. E. Pearl, 2003) whether
a group all of whose finite powers are minimal must have all its powers minimal. The answer is
no: D. L. Grant and W. W. Comfort, *Products and cardinal invariants of minimal topological
groups*, Canad. Math. Bull. 29 (1986), 44–49, Theorem 4.1 (p. 47, read): for the subgroup `G_r` of
the torsion of the circle of elements whose order is divisible by no `r`-th power of a prime,
every finite power `G_r^m` (`0 ≤ m < ω`) is minimal while `G_r^ω` is not.

We take `r = 2`: `SqfGroup`, the elements of squarefree order with the subspace topology, written
multiplicatively. All finite powers are minimal (`isMinimalGroup_fin_pi`) and the countable power
is not (`not_isMinimalGroup_nat_pi`). The proofs, in `Squarefree`, `Criterion` and `Circle`,
differ from the paper's (a prime-order argument for the finite powers, a solenoid-type closed
subgroup for the countable power) and were proposed by an AI model (OpenAI's Codex, GPT-6.2 Astra)
asked for help on this problem, and checked by the agents and by Lean. The paper's proof of (a)
uses a criterion of R. M. Stephenson (1971, not read) as quoted there. Not claimed as new; not
checked by a human.

This file was written by Claude (Anthropic's AI model) working under the direction of
Lucas Wiman (lucaswiman).
-/

@[expose] public section

namespace TopologyByExample.OpenProblems.Solutions.TbeOp1153

open TopologyByExample.OpenProblems

/-- Grant's power problem has a negative answer: the squarefree-order torsion of the circle has
all finite powers minimal but its countable power is not minimal (Grant and Comfort 1986). -/
theorem disproved : ¬ PearlTopologyProceedings1.PearlL02AllFinitePowersMinimalImpliesAnyPower :=
  fun h => not_isMinimalGroup_nat_pi (h SqfGroup isMinimalGroup_fin_pi ℕ)

end TopologyByExample.OpenProblems.Solutions.TbeOp1153

end
end _Consolidated_008

-- Source: TbeOp3709.lean
section _Consolidated_009

/-!
# TBE-OP-3709: Tzannes's question on countably compact spaces with only constant maps

Problem C66 of Pearl's *Problems from Topology Proceedings* (posed by V. Tzannes) asks whether
there is, for every Hausdorff space `R`, a regular (first countable, separable) countably compact
space on which every continuous function into `R` is constant. The catalogue statement
`PearlC66RegularCountablyCompactOnlyConstantAnyT2` is the version without the parenthetical
"(first countable, separable)": for every Hausdorff `R` (in `Type`) there is a nontrivial regular
`T₁` countably compact space on which every continuous map into `R` is constant. We prove this
statement, in ZFC.

S. Bardyla and A. Osipov, *On regular κ-bounded spaces admitting only constant continuous mappings
into T₁ spaces of pseudo-character ≤ κ*, arXiv:1912.10423 (preprint, v2, 2020; read in full),
Theorem 3, construct for every cardinal `κ` an infinite regular `κ`-bounded space on which every
continuous map into a `T₁` space of pseudo-character at most `κ` is constant, and state that this
resolves Problems C65 and C66. Taking `κ ≥ |R|` gives the catalogue statement. Their spaces are not
separable (a separable `κ`-bounded space is compact, and a nontrivial compact regular `T₁` space
carries a nonconstant real function), so the version of C66 with the parenthetical, and the
companion statement TBE-OP-3708 for C65, which keeps it, are not answered here.

We prove the statement for every `T₁` space `R` (`exists_regular_countablyCompact_constant`). The
construction follows the outline of the paper, with these changes, which are the agents' own and
are not claimed as new:
* the gadget is a corkscrew (the library's double Jones construction) of deleted planks
  `(λ+1) × (ξ+1) ∖ {(λ, ξ)}` with `λ = (|R| + ℵ₀)⁺` and `ξ = λ⁺` (`exists_plank`); the eventual
  constancy of maps on `λ` uses a pigeonhole argument instead of the paper's argument with the
  pressing-down lemma;
* Herrlich's iterated extension, recalled in the paper, is replaced by a single space of finite
  lists in which every list is joined to the empty list by a copy of the gadget (`HSpace`);
* the Wallman `κ`-bounded extension is used only with `κ = ω` (`Wallman`), which gives countable
  compactness; its regularity comes from total countable normality of the list space, proved
  directly. The proofs of the paper's Propositions 1–3, which it takes in part from
  T. Banakh, S. Bardyla and A. Ravsky (arXiv:1906.00185), are reconstructed here; that paper,
  Herrlich's paper and Engelking's account of the Wallman extension were not read.

Not checked by a human.

This file was written by Claude (Anthropic's AI model) working under the direction of
Lucas Wiman (lucaswiman).
-/

@[expose] public section

open Set Filter Topology

namespace TopologyByExample.BardylaOsipov

/-- For every `T₁` space `R` there is a nontrivial regular `T₁` countably compact space on which
every continuous map into `R` is constant. -/
theorem exists_regular_countablyCompact_constant (R : Type) [TopologicalSpace R] [T1Space R] :
    ∃ (X : Type) (_ : TopologicalSpace X),
      Nontrivial X ∧ RegularSpace X ∧ T1Space X ∧ CountablyCompactSpace X ∧
      ∀ f : X → R, Continuous f → ∀ x y : X, f x = f y := by
  obtain ⟨Y, tY, T, K, FT, FK, h1, h2, hY, hT, hK, hTK, hFT, hFK, hFTT, hFKK, hedge⟩ :=
    exists_plank R
  let d : TopologyByExample.DoubleJones.Data Y := ⟨T, K, hT, hK, hTK⟩
  have hX0 : OmegaBounded (TopologyByExample.DoubleJones.Space d) := omegaBounded_space d hY
  have hab : (TopologyByExample.DoubleJones.Space.neg : TopologyByExample.DoubleJones.Space d)
      ≠ .pos := by
    intro h; cases h
  have hkey : ∀ g : TopologyByExample.DoubleJones.Space d → R, Continuous g →
      g .neg = g .pos :=
    fun g hg ↦ apply_neg_eq_apply_pos d FT FK hFTT hFKK hedge g hg
  obtain ⟨p, -⟩ := hFT.nonempty_of_mem univ_mem
  have hc1 := chart_ne_neg d 0 p
  have hc2 := chart_ne_pos d 0 p
  let H := HSpace (TopologyByExample.DoubleJones.Space.neg : TopologyByExample.DoubleJones.Space d)
    .pos
  have : RegularSpace H := regularSpace _ _ hX0 hab
  have hTCN : TotallyCountablyNormal H := totallyCountablyNormal _ _ hX0 hab
  have hnt : Nontrivial H := nontrivial _ _ _ hc1 hc2
  refine ⟨Wallman H, inferInstance, ?_, Wallman.regularSpace (H := H) hTCN, inferInstance,
    inferInstance, ?_⟩
  · obtain ⟨u, v, huv⟩ := hnt
    exact ⟨⟨Wallman.embed H u, Wallman.embed H v,
      fun h ↦ huv (Wallman.embed_injective (H := H) h)⟩⟩
  · intro f hf
    have hc : ∀ w : H, f (Wallman.embed H w) = f (Wallman.embed H ([] : List _)) := fun w ↦
      apply_eq_apply_nil _ _ hab hkey (f ∘ Wallman.embed H)
        (hf.comp (Wallman.continuous_embed (H := H))) w
    have hall : ∀ x, f x = f (Wallman.embed H ([] : List _)) := by
      have hcl : IsClosed (f ⁻¹' {f (Wallman.embed H ([] : List _))}) :=
        isClosed_singleton.preimage hf
      have hsub : range (Wallman.embed H) ⊆ f ⁻¹' {f (Wallman.embed H ([] : List _))} := by
        rintro _ ⟨w, rfl⟩; exact hc w
      intro x
      have hd := (Wallman.denseRange_embed (H := H)).closure_range
      exact hcl.closure_subset_iff.2 hsub (hd ▸ trivial)
    intro x y
    rw [hall x, hall y]

end TopologyByExample.BardylaOsipov

namespace TopologyByExample.OpenProblems.Solutions.TbeOp3709

open TopologyByExample.OpenProblems.PearlTopologyProceedings1

/-- **TBE-OP-3709** (Pearl C66, Tzannes): for every Hausdorff space `R` there is a nontrivial
regular `T₁` countably compact space on which every continuous map into `R` is constant
(Bardyla–Osipov). -/
theorem proved : PearlC66RegularCountablyCompactOnlyConstantAnyT2 := by
  intro R _ _
  exact TopologyByExample.BardylaOsipov.exists_regular_countablyCompact_constant R

end TopologyByExample.OpenProblems.Solutions.TbeOp3709

end
end _Consolidated_009

-- Source: TbeOp4648.lean
section _Consolidated_010

/-!
# TBE-OP-4648: a complete uniform space without a complete pseudometric subgage

We prove `disproved : ¬ PearlTopologyProceedings1.PearlU03CompleteUniformHasCompletePseudoSubgage`,
a negative answer to Borges's Problem U3 in Pearl's *Problems from Topology Proceedings* (2003),
read as the catalogue reads it (the printed hypothesis is that `(X, U)` is "topologically
complete"; the witness is a complete uniform space).

Let `S` be a countable dense subset of `ℂ` containing `0` and `1`, and embed `S` in a product of
copies of `ℂ` by `z ↦ (z, (1 / (z - a))_{a ∉ S})`. The image `X`, with the product uniformity, is
closed (it is cut out by the equations `(v₀ - a) vₐ = 1`), hence complete. Any entourage
depends on finitely many coordinates, which extend continuously to the plane minus finitely many
points, a connected space in which `S` is dense; so every partition of `X` into two sets
separated by an entourage is trivial. A complete pseudometric on the countable set `X` has, by
the Baire category theorem, a zero-distance class containing a ball, and this class is separated
from its complement by an entourage of the pseudometric; so every pseudometric of a generating
subgage vanishes identically, which is impossible since `X` is Hausdorff. No published source
recording this answer was found; the argument may well be known or folklore.

The proof was written by OpenAI's Codex (GPT-6.2 Astra) and checked by Claude agents and by
Lean.

This file was written by OpenAI's Codex (GPT-6.2 Astra) and Claude (Anthropic's AI model) working
under the direction of Lucas Wiman (lucaswiman).
-/

public section

open Set Filter Topology TopologicalSpace
open TopologyByExample.OpenProblems.PearlTopologyProceedings1

namespace TopologyByExample.OpenProblems.Solutions.TbeOp4648

/-- Borges's complete uniform space question has a counterexample on a countable Hausdorff
space. -/
theorem disproved : ¬ PearlU03CompleteUniformHasCompletePseudoSubgage := by
  classical
  intro h
  obtain ⟨D, hDcount, hD⟩ := exists_countable_dense ℂ
  let S := insert (0 : ℂ) (insert 1 D)
  have hS : Dense S := hD.mono ((subset_insert 1 D).trans (subset_insert 0 _))
  have : Countable S := ((hDcount.insert 1).insert 0).to_subtype
  have : Countable (PoleSpace S) := (polePoint_surjective S).countable
  let x₀ : PoleSpace S := polePoint ⟨0, mem_insert _ _⟩
  let x₁ : PoleSpace S := polePoint ⟨1, mem_insert_of_mem _ (mem_insert _ _)⟩
  have : Nonempty (PoleSpace S) := ⟨x₀⟩
  obtain ⟨θ, hp, hbase⟩ := h (PoleSpace S) inferInstance
  have hzero (p) (hpθ : p ∈ θ) (x y : PoleSpace S) : p x y = 0 := by
    obtain ⟨hdiag, hp₀, hsym, htri, hcomp⟩ := hp p hpθ
    obtain ⟨a, r, hr, hclass⟩ := exists_isolated_class p hdiag hsym htri hcomp
    let C := {z | p z a = 0}
    have hsmall : {v : PoleSpace S × PoleSpace S | p v.1 v.2 < r} ∈ uniformity (PoleSpace S) :=
      (hbase _).mpr ⟨{p}, r, hr, by simpa using hpθ, fun v hv ↦ hv p (by simp)⟩
    have hsame := pole_uniform_partition hS C
      (mem_of_superset hsmall (fun v hv ↦ hclass v.1 v.2 hv))
    have hxa : p x a = 0 := hsame a x (hdiag a)
    have hya : p y a = 0 := hsame a y (hdiag a)
    apply le_antisymm _ (hp₀ x y)
    simpa only [hxa, hsym a y, hya, add_zero] using htri x a y
  let proj (x : PoleSpace S) := x.val none
  have hproj : UniformContinuous proj :=
    (Pi.uniformContinuous_proj (fun _ : Index S ↦ ℂ) none).comp uniformContinuous_subtypeVal
  let E := {v : PoleSpace S × PoleSpace S | dist (proj v.1) (proj v.2) < 1}
  have hE : E ∈ uniformity (PoleSpace S) := hproj (Metric.dist_mem_uniformity zero_lt_one)
  obtain ⟨F, ε, hε, hF, hFE⟩ := (hbase E).mp hE
  have he : (x₀, x₁) ∈ E := hFE (fun p hpF ↦ (hzero p (hF p hpF) x₀ x₁).trans_lt hε)
  change dist (0 : ℂ) 1 < 1 at he
  simp only [dist_zero, norm_one, lt_self_iff_false] at he

end TopologyByExample.OpenProblems.Solutions.TbeOp4648

end
end _Consolidated_010

-- Source: TbeOp0263.lean
section _Consolidated_011

/-!
# TBE-OP-0263: closed irreducible images of M₁-spaces

For a closed irreducible map the operation of taking the small image preserves
closure preservation of open families. Apply this to simultaneous outer bases for
inverse images of a discrete closed network in the image. The outer-base result
used in this argument is proved in `Op0263.Outer`.

The answer also follows from the corollary after Theorem 2 in K.-S. Kao,
*A note on M₁-spaces*, Pacific J. Math. 108 (1983), p. 125. That result concerns
closed quasi-open maps and assumes outer bases at closed sets. The outer-base
hypothesis follows from T. Mizokami, *On closed subsets of M₁-spaces*,
Topology Appl. 141 (2004), 197–206. Here we give a direct proof for irreducible maps.

This file was written by Codex (OpenAI's AI model) working under the direction of Deklan Webster.
-/

@[expose] public section

open Set Topology TopologicalSpace

namespace TopologyByExample.OpenProblems.Op0263

open PearlTopologyProceedings1

universe u

variable {X Y : Type u} {ι : Type u} {f : X → Y}

/-- The small image consists of the points whose full fiber is inside `U`. -/
def smallImage (f : X → Y) (U : Set X) : Set Y := (f '' Uᶜ)ᶜ

/-- A set is contained in the small image if its preimage lies in the argument. -/
theorem subset_smallImage {A : Set Y} {U : Set X} (h : f ⁻¹' A ⊆ U) : A ⊆ smallImage f U := by
  rintro _ ha ⟨x, hx, rfl⟩
  exact hx (h ha)

/-- For a surjection, passing to the small image can only shrink the image. -/
theorem smallImage_subset_image (hs : Function.Surjective f) (U : Set X) :
    smallImage f U ⊆ f '' U := by
  intro y hy
  obtain ⟨x, rfl⟩ := hs y
  refine ⟨x, ?_, rfl⟩
  by_contra hx
  exact hy ⟨x, hx, rfl⟩

variable [TopologicalSpace X] [TopologicalSpace Y]

/-- Small images of open sets are open under a closed map. -/
theorem isOpen_smallImage (hc : IsClosedMap f) {U : Set X} (hu : IsOpen U) :
    IsOpen (smallImage f U) := (hc _ hu.isClosed_compl).isOpen_compl

/-- This is the use of irreducibility. The small image of a nonempty open set is
nonempty. -/
theorem smallImage_nonempty (hf : IsIrreducibleMap f) {U : Set X} (hu : IsOpen U)
    (hne : U.Nonempty) : (smallImage f U).Nonempty := by
  apply nonempty_compl.mpr
  intro hh
  have he := hf.2.2 Uᶜ hu.isClosed_compl hh
  obtain ⟨x, hx⟩ := hne
  exact (show x ∈ Uᶜ by rw [he]; exact mem_univ _) hx

/-- Every point over the closure of an open set maps into the closure of its
small image. -/
theorem image_closure_subset (hf : IsIrreducibleMap f) {U : Set X} (hu : IsOpen U) :
    f '' closure U ⊆ closure (smallImage f U) := by
  rintro _ ⟨x, hx, rfl⟩
  apply mem_closure_iff.mpr
  intro W hw hxw
  have hne := mem_closure_iff.mp hx _ (hw.preimage hf.1) hxw
  obtain ⟨y, hy⟩ := smallImage_nonempty hf ((hw.preimage hf.1).inter hu) hne
  obtain ⟨z, ⟨hz, _⟩, rfl⟩ := smallImage_subset_image hf.2.1 _ hy
  refine ⟨f z, hz, ?_⟩
  rintro ⟨a, ha, he⟩
  exact hy ⟨a, fun ht => ha ht.2, he⟩

/-- Small images of a closure-preserving open family are closure-preserving. -/
theorem cp_smallImage (hc : IsClosedMap f) (hf : IsIrreducibleMap f)
    {B : ι → Set X} (hcp : IsClosurePreserving B) (ho : ∀ i, IsOpen (B i)) :
    IsClosurePreserving (fun i => smallImage f (B i)) := by
  apply cp_of_subset
  intro J
  have hsub : (⋃ i ∈ J, smallImage f (B i)) ⊆ f '' (⋃ i ∈ J, closure (B i)) := by
    rw [image_iUnion₂]
    exact iUnion₂_mono fun i _ =>
      (smallImage_subset_image hf.2.1 (B i)).trans (image_mono subset_closure)
  refine (closure_minimal hsub (hc _ (closed_subunion hcp J))).trans ?_
  rw [image_iUnion₂]
  exact iUnion₂_mono fun i _ => image_closure_subset hf (ho i)

/-- Pull a discrete family back, take simultaneous outer bases, and push those
back to the range by the small image operation. -/
theorem image_outer_base (h : IsM1Space X) (hc : IsClosedMap f) (hf : IsIrreducibleMap f)
    {D : ι → Set Y} (hd : ∀ i, IsClosed (D i)) (he : IsDiscreteFamily D) :
    ∃ (J : Type u) (G : J → Set Y), IsClosurePreserving G ∧ (∀ j, IsOpen (G j)) ∧
      ∀ i V, IsOpen V → D i ⊆ V → ∃ j, D i ⊆ G j ∧ G j ⊆ V := by
  have hp : IsDiscreteFamily (fun i => f ⁻¹' D i) := by
    intro x
    obtain ⟨U, hu, hx, hd'⟩ := he (f x)
    refine ⟨f ⁻¹' U, hu.preimage hf.1, hx, ?_⟩
    rintro i j ⟨y, hy, hyi⟩ ⟨z, hz, hzj⟩
    exact hd' i j ⟨f y, hy, hyi⟩ ⟨f z, hz, hzj⟩
  obtain ⟨J, B, hcp, ho, hb⟩ := discrete_outer_base h (fun i => (hd i).preimage hf.1) hp
  refine ⟨J, fun j => smallImage f (B j), cp_smallImage hc hf hcp ho,
    fun j => isOpen_smallImage hc (ho j), ?_⟩
  intro i V hv hvd
  obtain ⟨j, hj, hj'⟩ := hb i (f ⁻¹' V) (hv.preimage hf.1) (preimage_mono hvd)
  exact ⟨j, subset_smallImage hj,
    (smallImage_subset_image hf.2.1 _).trans (image_subset_iff.mpr hj')⟩

/-- A regular T₁ closed irreducible image of an M₁-space is M₁. -/
theorem isM1Space_image (h : IsM1Space X) (hr : RegularSpace Y) (ht : T1Space Y)
    (hc : IsClosedMap f) (hf : IsIrreducibleMap f) : IsM1Space Y := by
  obtain ⟨S⟩ := stratification_of_m1 h
  let E := S.exhaustion.map f hf.1 hc hf.2.1
  obtain ⟨I, B, hcp, hb⟩ := h.2.2
  let K (n : ℕ) (i : I n) := f '' closure (B n i)
  have hK (n : ℕ) (J : Set (I n)) : IsClosed (⋃ i ∈ J, K n i) := by
    unfold K
    rw [← image_iUnion₂]
    exact hc _ (closed_subunion (hcp n) J)
  have hD (n : ℕ) : Nonempty (Strata (K n)) :=
    exists_strata E (fun i => hc _ isClosed_closure) (hK n)
  let D (n : ℕ) := Classical.choice (hD n)
  choose J G hcpG hoG hbG using fun n m =>
    image_outer_base h hc hf ((D n).closed m) ((D n).discrete m)
  refine ⟨hr, ht, fun k => J k.unpair.1 k.unpair.2, fun k => G k.unpair.1 k.unpair.2,
    fun k => hcpG _ _, isTopologicalBasis_of_isOpen_of_nhds ?_ ?_⟩
  · intro U hu
    obtain ⟨k, j, rfl⟩ := mem_iUnion.mp hu
    exact hoG _ _ j
  · intro y V hy hv
    obtain ⟨x, rfl⟩ := hf.2.1 y
    have : RegularSpace X := h.1
    obtain ⟨n, i, hi, hsub⟩ := exists_basic hb (hv.preimage hf.1) hy
    obtain ⟨m, P, hp⟩ := (D n).cover (f x)
    have hip : i ∈ P := ((D n).pattern hp i).mp ⟨x, subset_closure hi, rfl⟩
    have hd : (D n).d m P ⊆ V := by
      intro z hz
      exact (image_subset_iff.mpr hsub) (((D n).pattern hz i).mpr hip)
    obtain ⟨j, hj, hj'⟩ := hbG n m P V hv hd
    refine ⟨G n m j, mem_iUnion.mpr ⟨Nat.pair n m, ?_⟩, hj hp, hj'⟩
    change G n m j ∈ range (G (Nat.pair n m).unpair.1 (Nat.pair n m).unpair.2)
    rw [Nat.unpair_pair]
    exact ⟨j, rfl⟩

/-- Positive answer to Pearl's Classic Problem IV, Related Problem (3). -/
theorem proved : PearlClassic4ClosedIrreducibleImageOfM1IsM1 :=
  fun _ _ _ _ _ h hr ht hc hf => isM1Space_image h hr ht hc hf

end TopologyByExample.OpenProblems.Op0263

end
end _Consolidated_011

-- Source: KelleySpiral/Product.lean
section _Consolidated_012

/-!
# The doubled spiral continuum times an interval is neither Kelley nor semi-Kelley

Let `K ⊆ X × [0, 1]` be the subcontinuum of `KelleySpiral.ProductK` and `O` its open
`1/40`-thickening.
For `n ≥ 1` the *strip* `St_n` is the set of points `((θ, s), t)` with `s < 0` and
`|-1/s - t - n| < 1/4`. A point of `O` with `s < 0` lies within `1/40` of a point of `K`, which
has `s < 1/2` and so lies on the helix over its own `t`-coordinate; hence the angle `-1/s` of the
point is within `1/20` of `t` modulo `1`, and the point lies in exactly one strip. So the strips
split `O ∩ {s < 0}` into relatively clopen pieces, and a connected subset of `O` meeting `St_n`
lies in `St_n`, where `s < 0`.

* Not Kelley (the argument of J. J. Charatonik and W. J. Charatonik, *Property of Kelley for the
  Cartesian products and hyperspaces*, Proc. Amer. Math. Soc. 136 (2008) 341–346, Theorem 1):
  the points `y_n = ((n, -1/n), 0)` of `St_n` converge to `x = ((0, 0), 0) ∈ K`, and a subcontinuum
  through `y_n` inside `O` cannot reach the region `s > 1/2`, which `K` meets.
* Not semi-Kelley (the argument of E. Castañeda-Alvarado and I. Vidal-Escobar, *Property of being
  semi-Kelley for the cartesian products and hyperspaces*, Comment. Math. Univ. Carolin. 58 (2017)
  359–369, Theorem 2.2 (2)): the copies `M_n = {((n + t, -1/(n + t)), t)} ⊆ St_n` of the helix
  `M` converge to `M`; any limit of subcontinua `s'_n ⊇ M_n` lying in `K` lies in `K ∩ {s = 0} = M`,
  so `M` is a maximal limit continuum in `K`; so is its mirror image `L` under `τ × id`, and `M`,
  `L` are disjoint.

The strip argument uses the thickening of `K` itself in place of the preimage of a neighbourhood
of the projection of `K` used in the papers; this departure is our own. Not claimed as new.

This file was written by Claude (Anthropic's AI model) working under the direction of
Lucas Wiman (lucaswiman).
-/

@[expose] public noncomputable section

open Set Filter Topology Metric
open TopologyByExample.OpenProblems
open TopologyByExample.OpenProblems.Solutions.WijsmanBaire

namespace TopologyByExample.OpenProblems.Solutions.KelleySpiral

namespace Product

/-- The open `1/40`-thickening of `K`. -/
def Oset : Set P := thickening (1 / 40) Kset

/-- The function `-1/s - t - n`, continuous where `s ≠ 0`. -/
def fn (n : ℕ) (p : P) : ℝ := -1 / sP p - tP p - n

/-- The open half-space `s < 0`. -/
def Neg : Set P := {p | sP p < 0}

/-- The half-space `s < 0` is open. -/
theorem isOpen_Neg : IsOpen Neg := isOpen_lt continuous_sP continuous_const

/-- `-1/s - t - n` is continuous on `s < 0`. -/
theorem continuousOn_fn (n : ℕ) : ContinuousOn (fn n) Neg := by
  refine ((continuousOn_const.div continuous_sP.continuousOn fun p hp => ?_).sub
    continuous_tP.continuousOn).sub continuousOn_const
  exact (show sP p < 0 from hp).ne

/-- The strip `St_n`. -/
def St (n : ℕ) : Set P := Neg ∩ fn n ⁻¹' Ioo (-1 / 4) (1 / 4)

/-- The complement region used to separate the strip `St_n` inside `O`. -/
def Vn (n : ℕ) : Set P :=
  {p | -1 / ((n : ℝ) + 2) < sP p} ∪ (Neg ∩ fn n ⁻¹' ({x | 1 / 2 < |x|}))

/-- The strip `St_n` is open. -/
theorem isOpen_St (n : ℕ) : IsOpen (St n) :=
  (continuousOn_fn n).isOpen_inter_preimage isOpen_Neg isOpen_Ioo

/-- The separating region `Vn n` is open. -/
theorem isOpen_Vn (n : ℕ) : IsOpen (Vn n) := by
  refine (isOpen_lt continuous_const continuous_sP).union ?_
  exact (continuousOn_fn n).isOpen_inter_preimage isOpen_Neg
    (isOpen_lt continuous_const continuous_abs)

/-- The strips lie in `s < 0`. -/
theorem St_subset_Neg (n : ℕ) : St n ⊆ Neg := inter_subset_left

/-- The strip `St_n` and the separating region `Vn n` are disjoint. -/
theorem disjoint_St_Vn (n : ℕ) : Disjoint (St n) (Vn n) := by
  rw [Set.disjoint_left]
  rintro p ⟨hneg, hf⟩ (hv | ⟨_, hv⟩)
  · have hs : sP p < 0 := hneg
    have hf' : |fn n p| < 1 / 4 := abs_lt.2 ⟨by have := hf.1; linarith, hf.2⟩
    have ht : tP p ≤ 1 := p.2.property.2
    have ht0 : 0 ≤ tP p := p.2.property.1
    have hφ : -1 / sP p < n + 2 := by
      simp only [fn] at hf'
      have := (abs_lt.1 hf').2
      linarith
    have hpos : 0 < -1 / sP p := div_pos_of_neg_of_neg (by norm_num) hs
    have h2 : (0 : ℝ) < n + 2 := by positivity
    -- `s = -1/φ` with `0 < φ < n + 2`, so `s < -1/(n + 2)`.
    have key : sP p < -1 / ((n : ℝ) + 2) := by
      have e : -sP p = 1 / (-1 / sP p) := by field_simp
      have := one_div_lt_one_div_of_lt hpos hφ
      rw [neg_div]
      linarith
    linarith [show sP p > -1 / ((n : ℝ) + 2) from hv]
  · have hf' : |fn n p| < 1 / 4 := abs_lt.2 ⟨by have := hf.1; linarith, hf.2⟩
    have : 1 / 2 < |fn n p| := hv
    linarith

/-- A point of `O` with `s < 0` has angle `-1/s` within `1/20` of its `t`-coordinate, modulo
`1`. -/
theorem abs_sub_round_lt {p : P} (hp : p ∈ Oset) (hs : sP p < 0) :
    |(-1 / sP p - tP p) - round (-1 / sP p - tP p)| < 1 / 20 := by
  obtain ⟨k, hk, hpk⟩ := mem_thickening_iff.1 hp
  obtain ⟨ha, hsk, ht⟩ := coord_lt_of_dist_lt hpk
  have hk0 := sP_nonneg_of_mem hk
  have hks : sP k < 1 / 2 := by
    have := (abs_lt.1 hsk).1
    linarith
  have hak := aP_eq_of_mem hk hks
  have hap : aP p = ((-1 / sP p : ℝ) : UnitAddCircle) := ang_eq_of_sc_neg hs
  rw [← UnitAddCircle.norm_eq, AddCircle.coe_sub, ← dist_eq_norm]
  rw [hap, hak] at ha
  have h2 := dist_coe_le (tP k) (tP p)
  have h3 : |tP k - tP p| < 1 / 40 := by rw [abs_sub_comm]; exact ht
  calc dist ((-1 / sP p : ℝ) : UnitAddCircle) (tP p : UnitAddCircle)
      ≤ dist ((-1 / sP p : ℝ) : UnitAddCircle) (tP k : UnitAddCircle) +
        dist (tP k : UnitAddCircle) (tP p : UnitAddCircle) := dist_triangle _ _ _
    _ < 1 / 40 + 1 / 40 := add_lt_add_of_lt_of_le ha (h2.trans h3.le)
    _ = 1 / 20 := by norm_num

/-- `O` is covered by the strip `St_n` and the separating region `Vn n`. -/
theorem Oset_subset (n : ℕ) : Oset ⊆ St n ∪ Vn n := by
  intro p hp
  by_cases hv : -1 / ((n : ℝ) + 2) < sP p
  · exact Or.inr (Or.inl hv)
  have hs : sP p < 0 := by
    have : -1 / ((n : ℝ) + 2) < 0 := div_neg_of_neg_of_pos (by norm_num) (by positivity)
    linarith [not_lt.1 hv]
  have hr := abs_sub_round_lt hp hs
  set x := -1 / sP p - tP p with hx
  have hfn : fn n p = x - n := rfl
  by_cases hm : round x = (n : ℤ)
  · left
    refine ⟨hs, ?_⟩
    rw [hm] at hr
    push_cast at hr
    rw [mem_preimage, hfn]
    exact ⟨by linarith [(abs_lt.1 hr).1], by linarith [(abs_lt.1 hr).2]⟩
  · right; right
    refine ⟨hs, ?_⟩
    rw [mem_preimage, hfn]
    have h1 : 1 ≤ |((round x : ℤ) : ℝ) - ((n : ℤ) : ℝ)| := by
      have : 1 ≤ |round x - (n : ℤ)| := Int.one_le_abs (sub_ne_zero.mpr hm)
      exact_mod_cast this
    push_cast at h1
    have := abs_sub_abs_le_abs_sub (((round x : ℤ) : ℝ) - n) (x - n)
    have e : ((round x : ℤ) : ℝ) - n - (x - n) = -(x - round x) := by ring
    rw [e, abs_neg] at this
    change 1 / 2 < |x - n|
    linarith

/-- The strip lemma: a preconnected subset of `O` meeting `St_n` lies in `St_n`. -/
theorem subset_St {C : Set P} (hC : IsPreconnected C) (hCO : C ⊆ Oset) {n : ℕ}
    (hn : (C ∩ St n).Nonempty) : C ⊆ St n :=
  hC.subset_left_of_subset_union (isOpen_St n) (isOpen_Vn n) (disjoint_St_Vn n)
    (hCO.trans (Oset_subset n)) hn

/-! ### The hyperspace points -/

/-- The subcontinuum `K`. -/
def Kh : SubcontinuumHyperspace P :=
  ⟨⟨Kset, isClosed_Kset, isConnected_Kset.nonempty⟩, isConnected_Kset⟩

/-- The helix `M`, as a subcontinuum. -/
def Mh : SubcontinuumHyperspace P :=
  ⟨⟨Mset, isCompact_Mset.isClosed, isConnected_Mset.nonempty⟩, isConnected_Mset⟩

/-- `M_{n+1}` is connected. -/
theorem isConnected_range_mnPt (n : ℕ) : IsConnected (range (mnPt n)) :=
  isConnected_range (continuous_mnPt n)

/-- The copy `M_{n+1}` of the helix on the inner spiral, as a subcontinuum. -/
def Mnh (n : ℕ) : SubcontinuumHyperspace P :=
  ⟨⟨range (mnPt n), (isCompact_range (continuous_mnPt n)).isClosed,
    (isConnected_range_mnPt n).nonempty⟩, isConnected_range_mnPt n⟩

/-- `M_{n+1}` lies in the strip `St_{n+1}`. -/
theorem mnPt_mem_St (n : ℕ) (t : unitInterval) : mnPt n t ∈ St (n + 1) := by
  have h1 := one_le_add n t
  have hs : sP (mnPt n t) = -1 / ((n : ℝ) + 1 + t) := rfl
  have hneg : sP (mnPt n t) < 0 := by
    rw [hs]; exact div_neg_of_neg_of_pos (by norm_num) (by linarith)
  refine ⟨hneg, ?_⟩
  have : fn (n + 1) (mnPt n t) = 0 := by
    change -1 / sP (mnPt n t) - (t : ℝ) - ((n + 1 : ℕ) : ℝ) = 0
    rw [hs]
    push_cast
    field_simp
    ring
  rw [mem_preimage, this]
  norm_num

/-- `M_n → M` in the hyperspace. -/
theorem tendsto_Mnh : Tendsto Mnh atTop (𝓝 Mh) := by
  refine tendsto_of_closeTo isCompact_Mset fun ε hε => ?_
  obtain ⟨N, hN⟩ := exists_nat_one_div_lt' hε
  filter_upwards [eventually_ge_atTop N] with n hn
  have hle : 1 / ((n : ℝ) + 1) ≤ 1 / ((N : ℝ) + 1) :=
    one_div_le_one_div_of_le (by positivity) (by exact_mod_cast Nat.add_le_add_right hn 1)
  constructor
  · rintro _ ⟨t, rfl⟩
    exact mem_thickening_iff.2 ⟨mPt t, ⟨t, rfl⟩,
      ((dist_mnPt_mPt n t).trans hle).trans_lt hN⟩
  · rintro _ ⟨t, rfl⟩
    refine mem_thickening_iff.2 ⟨mnPt n t, ⟨t, rfl⟩, ?_⟩
    rw [dist_comm]
    exact ((dist_mnPt_mPt n t).trans hle).trans_lt hN

/-! ### Not Kelley -/

/-- The open region `s > 1/2`. -/
def Wset : Set P := {p | 1 / 2 < sP p}

/-- The Vietoris-open set of subcontinua inside `O` meeting `s > 1/2`. -/
def Uset : Set (SubcontinuumHyperspace P) :=
  {L | L.val.val ⊆ Oset ∧ (L.val.val ∩ Wset).Nonempty}

/-- The set `Uset` is Vietoris-open. -/
theorem isOpen_Uset : IsOpen Uset :=
  continuous_subtypeVal.isOpen_preimage _
    ((isOpen_upper isOpen_thickening).inter
      (isOpen_lower (isOpen_lt continuous_const continuous_sP)))

/-- `K` belongs to `Uset`. -/
theorem Kh_mem_Uset : Kh ∈ Uset := by
  refine ⟨self_subset_thickening (by norm_num) _, bPt 0 0, ?_, ?_⟩
  · exact subset_closure (Or.inl (Or.inl (mem_iUnion.2 ⟨0, Or.inr (mem_range_self _)⟩)))
  · change 1 / 2 < 1 / ((0 : ℕ) + 1 : ℝ)
    norm_num

/-- The points `((n + 1, -1/(n + 1)), 0)` converge to `((0, 0), 0)`. -/
theorem tendsto_mnPt_zero : Tendsto (fun n => mnPt n 0) atTop (𝓝 (mPt 0)) := by
  rw [tendsto_iff_dist_tendsto_zero]
  exact squeeze_zero (fun _ => dist_nonneg) (fun n => dist_mnPt_mPt n 0)
    tendsto_one_div_add_atTop_nhds_zero_nat

/-- A subcontinuum of `O` meeting a strip has `s < 0` throughout. -/
theorem sP_neg_of_subset {L : SubcontinuumHyperspace P} (hLO : L.val.val ⊆ Oset) {n : ℕ}
    (hn : (L.val.val ∩ St n).Nonempty) {w : P} (hw : w ∈ L.val.val) : sP w < 0 :=
  St_subset_Neg n (subset_St L.property.isPreconnected hLO hn hw)

end Product

open Product in
/-- `X × [0, 1]` does not have the property of Kelley. -/
theorem not_hasPropertyOfKelley_prod : ¬ HasPropertyOfKelley (X × unitInterval) := by
  rintro ⟨-, h⟩
  obtain ⟨V, hV, hxV, hVL⟩ :=
    h (mPt 0) Kh (Mset_subset_Kset ⟨0, rfl⟩) Uset isOpen_Uset Kh_mem_Uset
  obtain ⟨n, hn⟩ := (tendsto_mnPt_zero.eventually (hV.mem_nhds hxV)).exists
  obtain ⟨L, ⟨hLO, w, hwL, hwW⟩, hyL⟩ := hVL _ hn
  have := sP_neg_of_subset hLO ⟨_, hyL, mnPt_mem_St n 0⟩ hwL
  have hw : 1 / 2 < sP w := hwW
  linarith

namespace Product

/-- `M` is a maximal limit continuum in `K` (the predicate of `IsSemiKelleyContinuum`). -/
def IsMaxLimitIn (K M : SubcontinuumHyperspace P) : Prop :=
  (M.val.val ⊆ K.val.val ∧ ∃ s : ℕ → SubcontinuumHyperspace P, Tendsto s atTop (𝓝 M)) ∧
    ∃ s : ℕ → SubcontinuumHyperspace P, Tendsto s atTop (𝓝 M) ∧
      ∀ (s' : ℕ → SubcontinuumHyperspace P) (M' : SubcontinuumHyperspace P),
        (∀ n, (s n).val.val ⊆ (s' n).val.val) → Tendsto s' atTop (𝓝 M') →
        M'.val.val ⊆ K.val.val → M' = M

/-- The helix `M` is a maximal limit continuum in `K`. -/
theorem isMaxLimitIn_Mh : IsMaxLimitIn Kh Mh := by
  refine ⟨⟨Mset_subset_Kset, fun _ => Mh, tendsto_const_nhds⟩, Mnh, tendsto_Mnh,
    fun s' M' hss' hs' hM'K => ?_⟩
  apply Subtype.ext; apply Subtype.ext
  refine Subset.antisymm ?_ (subset_of_tendsto_of_subset tendsto_Mnh hs' hss')
  intro z hz
  have hzK : z ∈ Kset := hM'K hz
  rcases (sP_nonneg_of_mem hzK).lt_or_eq with hpos | h0
  · exfalso
    have h1 := eventually_subset_of_tendsto hs' (isOpen_thickening (δ := 1 / 40) (E := Kset))
      (hM'K.trans (self_subset_thickening (by norm_num) _))
    have h2 := eventually_inter_nonempty_of_tendsto hs'
      (isOpen_lt continuous_const continuous_sP) ⟨z, hz, hpos⟩
    obtain ⟨n, hn1, w, hw, hw0⟩ := (h1.and h2).exists
    have := sP_neg_of_subset hn1 ⟨mnPt n 0, hss' n ⟨0, rfl⟩, mnPt_mem_St n 0⟩ hw
    have hw0' : 0 < sP w := hw0
    linarith
  · exact mem_Mset_of_mem hzK h0.symm

/-- Maximal limit continua in `K` are carried to maximal limit continua in `K` by a
homeomorphism preserving `K`. -/
theorem isMaxLimitIn_hyperMap {K M : SubcontinuumHyperspace P} (h : P ≃ₜ P)
    (hK : h '' K.val.val ⊆ K.val.val) (hK' : h.symm '' K.val.val ⊆ K.val.val)
    (hM : IsMaxLimitIn K M) : IsMaxLimitIn K (hyperMap h M) := by
  obtain ⟨⟨hMK, -⟩, s, hs, hmax⟩ := hM
  refine ⟨⟨(image_mono hMK).trans hK, fun _ => hyperMap h M, tendsto_const_nhds⟩,
    fun n => hyperMap h (s n), tendsto_hyperMap h hs, fun s' M' hss' hs' hM'K => ?_⟩
  have key := hmax (fun n => hyperMap h.symm (s' n)) (hyperMap h.symm M')
    (fun n x hx => ⟨h x, hss' n ⟨x, hx, rfl⟩, h.symm_apply_apply x⟩)
    (tendsto_hyperMap h.symm hs') ((image_mono hM'K).trans hK')
  rw [← key]
  apply Subtype.ext; apply Subtype.ext
  simp only [hyperMap_val, image_image, Homeomorph.apply_symm_apply, image_id']

/-- Points of the helix have `s = 0`. -/
theorem sP_of_mem_Mset {p : P} (hp : p ∈ Mset) : sP p = 0 := by
  obtain ⟨t, rfl⟩ := hp; rfl

end Product

open Product in
/-- `X × [0, 1]` is not semi-Kelley. -/
theorem not_isSemiKelleyContinuum_prod :
    ¬ PearlTopologyProceedings1.IsSemiKelleyContinuum (X × unitInterval) := by
  rintro ⟨-, h⟩
  have hM := isMaxLimitIn_Mh
  have hL := isMaxLimitIn_hyperMap tauP tauP_image_Kset tauP_symm_image_Kset hM
  rcases h Kh Mh (hyperMap tauP Mh) hM hL with hsub | hsub
  · obtain ⟨q, hq, hq'⟩ := hsub (show mPt 0 ∈ Mset from ⟨0, rfl⟩)
    have e1 := congrArg sP hq'
    rw [sP_tauP, sP_of_mem_Mset hq, sP_of_mem_Mset ⟨0, rfl⟩] at e1
    norm_num at e1
  · have := sP_of_mem_Mset (hsub ⟨mPt 0, ⟨0, rfl⟩, rfl⟩)
    rw [sP_tauP, sP_of_mem_Mset ⟨0, rfl⟩] at this
    norm_num at this

end TopologyByExample.OpenProblems.Solutions.KelleySpiral

end
end _Consolidated_012

-- Source: TbeOp0219.lean
section _Consolidated_013

/-!
# The countable power of the Sorgenfrey line is a D-space

Problem TBE-OP-0219 (Pearl, *Problems from Topology Proceedings*, Contributed Problems D40, after
van Douwen and Pfeffer) asks whether the countable power `ℕ → ℝₗ` of the Sorgenfrey line is a
D-space: for every neighbourhood assignment `N` there is a closed discrete set `D` with
`⋃ d ∈ D, N d` the whole space. Patrakeev proved that it is.

## Main results

* `TopologyByExample.Patrakeev.correct_of_rih` (the reverse induction step in Patrakeev's proof
  of his Theorem 3.4): if `P` is a closed `{0, …, n-1}`-broom and `N` is correct on every closed
  `{0, …, m-1}`-broom inside `P` with `m > n`, then `N` is correct on `P`.
* `TopologyByExample.Patrakeev.isDSpace_sorgenfreyPow` (Patrakeev's Theorem 3.4): `ℕ → ℝₗ` is a
  D-space.
* `TopologyByExample.OpenProblems.Solutions.TbeOp0219.proved`: the problem's statement.

The step is proved as in the paper: covering sets `D_m` are chosen recursively by
Proposition 3.5, the `m`-th one handling the points whose neighbourhood contains their box of
rank `m` and that are not yet covered. Unlike the paper, we work in `ℕ → ℝₗ` directly rather than
in the power of `[0, 1)` (see `Prop35`), so no homeomorphism is needed.

## References

* M. Patrakeev, "Reverse induction proof of D property of the countable power of the Sorgenfrey
  line", Acta Math. Hungar. 165 (2021), 112–133, arXiv:2004.10775. Read directly (the whole
  paper); the formalization follows it, with the departures listed in the module docstrings of
  `Cube`, `Lemma410`, `Lemma54`, `Lemma49` and `Prop35`.
* E. K. van Douwen and W. F. Pfeffer, "Some properties of the Sorgenfrey line and related
  spaces", Pacific J. Math. 81 (1979), 371–377 (the question). Not read; cited from Patrakeev.

This file was written by Claude (Anthropic's AI model) working under the direction of
Lucas Wiman (lucaswiman).
-/

@[expose] public section

open Set Filter Topology
open scoped TopologyByExample.SorgenfreyLine

namespace TopologyByExample.Patrakeev

/-- The reverse induction step in Patrakeev's proof of his Theorem 3.4, for `ℕ → ℝₗ`. -/
theorem correct_of_rih {N : SPow → Set SPow} (hN : IsNA N) {n : ℕ} {P : Set SPow}
    (hP : IsClosed P) (hPb : IsBroom (Iio n) P) (hRIH : RIH N n P) : Correct N P := by
  classical
  have hS : ∀ m, ∀ R ⊆ P, IsClosed R → ∃ D ⊆ R, IsClosedDiscrete D ∧
      ∀ r ∈ R, box r m ⊆ N r → r ∈ ⋃ d ∈ D, N d := by
    intro m R hRP hR
    refine prop_3_5 hN hP hPb hRIH _ m ((Finset.range m).filter fun i => n ≤ i) rfl
      (fun i hi => Finset.mem_range.1 (Finset.mem_filter.1 hi).1) R hRP hR ?_
    intro p hp q hq i ⟨hi, hiA⟩
    have : i < n := by
      by_contra h
      exact hiA (Finset.mem_filter.2 ⟨Finset.mem_range.2 hi, not_lt.1 h⟩)
    exact hPb p (hRP hp) q (hRP hq) i this
  choose! Dm hDmR hDmcd hDmcov using hS
  obtain ⟨U, hU0, hU_succ⟩ : ∃ U : ℕ → Set SPow, U 0 = ∅ ∧
      ∀ k, U (k + 1) = U k ∪ ⋃ d ∈ Dm k (P \ U k), N d :=
    ⟨fun m => Nat.rec ∅ (fun k Uk => Uk ∪ ⋃ d ∈ Dm k (P \ Uk), N d) m, rfl, fun _ => rfl⟩
  obtain ⟨D, hD⟩ : ∃ D : ℕ → Set SPow, ∀ k, D k = Dm k (P \ U k) := ⟨_, fun _ => rfl⟩
  have hU_open : ∀ k, IsOpen (U k) := by
    intro k
    induction k with
    | zero => rw [hU0]; exact isOpen_empty
    | succ k ih => rw [hU_succ]; exact ih.union (isOpen_biUnion fun d _ => (hN d).2)
  have hRk : ∀ k, P \ U k ⊆ P ∧ IsClosed (P \ U k) := fun k =>
    ⟨sdiff_subset, hP.sdiff (hU_open k)⟩
  have hU_mono : Monotone U := monotone_nat_of_le_succ fun k => by
    rw [hU_succ]; exact subset_union_left
  have hDk : ∀ k, D k ⊆ P \ U k := fun k => hD k ▸ hDmR k _ (hRk k).1 (hRk k).2
  have hU_cov : ∀ k, U k ⊆ ⋃ d ∈ ⋃ j, D j, N d := by
    intro k
    induction k with
    | zero => rw [hU0]; exact empty_subset _
    | succ k ih =>
      rw [hU_succ]
      refine union_subset ih fun x hx => ?_
      obtain ⟨d, hd, hxd⟩ := mem_iUnion₂.1 hx
      exact mem_iUnion₂.2 ⟨d, mem_iUnion.2 ⟨k, (hD k).symm ▸ hd⟩, hxd⟩
  have hmemU : ∀ p ∈ P, ∀ M, box p M ⊆ N p → p ∈ U (M + 1) := by
    intro p hp M hM
    rw [hU_succ]
    by_cases hpU : p ∈ U M
    · exact Or.inl hpU
    · exact Or.inr (hDmcov M _ (hRk M).1 (hRk M).2 p ⟨hp, hpU⟩ hM)
  refine ⟨⋃ j, D j, iUnion_subset fun j => (hDk j).trans sdiff_subset, ?_, ?_⟩
  · intro r hr
    have hrP : r ∈ P :=
      closure_minimal (iUnion_subset fun j => (hDk j).trans sdiff_subset) hP
        (closure_mono sdiff_subset hr)
    obtain ⟨M, hM⟩ := exists_box_subset ((hN r).2.mem_nhds (hN r).1)
    have hrU := hmemU r hrP M hM
    have hfin : IsClosedDiscrete (⋃ j ∈ Finset.range (M + 1), D j) :=
      isClosedDiscrete_biUnion_finset _ _ fun j _ => hD j ▸ hDmcd j _ (hRk j).1 (hRk j).2
    apply hfin r
    refine closure_mono ?_ (mem_closure_inter_of_mem_nhds hr ((hU_open _).mem_nhds hrU))
    rintro y ⟨⟨hy, hyr⟩, hyU⟩
    refine ⟨?_, hyr⟩
    obtain ⟨j, hyj⟩ := mem_iUnion.1 hy
    refine mem_iUnion₂.2 ⟨j, Finset.mem_range.2 ?_, hyj⟩
    by_contra hj
    exact (hDk j hyj).2 (hU_mono (not_lt.1 hj) hyU)
  · intro p hp
    obtain ⟨M, hM⟩ := exists_box_subset ((hN p).2.mem_nhds (hN p).1)
    exact hU_cov _ (hmemU p hp M hM)

/-- **Patrakeev's Theorem 3.4.** The countable power of the Sorgenfrey line is a D-space: every
neighbourhood assignment is covered by the neighbourhoods of the points of a closed discrete set.
-/
theorem isDSpace_sorgenfreyPow (N : SPow → Set SPow) (hN : IsNA N) :
    ∃ D : Set SPow, IsClosed D ∧ IsDiscrete D ∧ ⋃ d ∈ D, N d = univ := by
  obtain ⟨D, -, hD, hcov⟩ := reverse_induction
    (fun N hN n P hP hPb hR => correct_of_rih hN hP hPb hR) N hN
  exact ⟨D, hD.isClosed_and_isDiscrete.1, hD.isClosed_and_isDiscrete.2,
    eq_univ_of_univ_subset hcov⟩

end TopologyByExample.Patrakeev

namespace TopologyByExample.OpenProblems.Solutions.TbeOp0219

/-- **TBE-OP-0219.** The countable product of Sorgenfrey lines is a D-space (Patrakeev). -/
theorem proved : PearlTopologyProceedings1.PearlD40CountableProductSorgenfreyLineIsDSpace :=
  fun N hN => Patrakeev.isDSpace_sorgenfreyPow N hN

end TopologyByExample.OpenProblems.Solutions.TbeOp0219

end
end _Consolidated_013

-- Source: TbeOp4475.lean
section _Consolidated_014

/-!
# TBE-OP-4475: a Kelley continuum whose product with `[0, 1]` is not semi-Kelley

We disprove `PearlP48KelleyContinuumTimesIntervalSemiKelley`, the question of J. J. Charatonik and
W. J. Charatonik (Topology Proc. 23 (1998), Question 4.4; Contributed Problem P48 of Topology
Proceedings 2003) whether `X × [0, 1]` is semi-Kelley for every metric continuum `X` with the
property of Kelley.

The negative answer is Theorem 2.2 (1), (2) of E. Castañeda-Alvarado and I. Vidal-Escobar, *Property
of being semi-Kelley for the cartesian products and hyperspaces*, Comment. Math. Univ. Carolin. 58
(2017) 359–369, for the continuum of their Example 2.1 (read in full).

The witness is the continuum `X` of `KelleySpiral.Defs` (the construction of the cited
Example 2.1 written in cylinder coordinates, with a straight joining arc). It is a metric
continuum with the property of Kelley (`isMetricContinuum_X`, `hasPropertyOfKelley_X`), and
`not_isSemiKelleyContinuum_prod` shows the failure for `X × [0, 1]`.

Departures from the papers: the property of Kelley is used in its Vietoris-neighbourhood form,
through a metric criterion; the lemma that a subcontinuum meeting the limit circle either contains
it or lies in it (which reduces the proof at points of the circle to the two cases treated in the
papers) and the description of the proper subcontinua of the circle as arcs are proved with our
own arguments; when the subcontinuum is a proper arc of the circle, the approximating continua are
explicit arcs on the nearby sheets rather than components of a preimage; and in place of the
components used in the papers for `X × [0, 1]`, a different argument, a "strip" lemma for the
thickening of the continuum `K`, is used. These arguments have not been checked by a human. Not
claimed as new.

This file was written by Claude (Anthropic's AI model) working under the direction of
Lucas Wiman (lucaswiman).
-/

@[expose] public section

namespace TopologyByExample.OpenProblems.Solutions.TbeOp4475

open TopologyByExample.OpenProblems.PearlTopologyProceedings1
open TopologyByExample.OpenProblems.Solutions.KelleySpiral

/-- **TBE-OP-4475** fails: the doubled spiral continuum is a metric continuum with the property of
Kelley whose product with `[0, 1]` is not semi-Kelley. -/
theorem disproved : ¬ PearlP48KelleyContinuumTimesIntervalSemiKelley := fun h =>
  not_isSemiKelleyContinuum_prod (h X isMetricContinuum_X hasPropertyOfKelley_X)

end TopologyByExample.OpenProblems.Solutions.TbeOp4475

end
end _Consolidated_014
