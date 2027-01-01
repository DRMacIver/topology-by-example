/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
import Mathlib.Topology.ContinuousMap.SecondCountableSpace
import Engelking.Glossary.Ch4
import Engelking.Ch1.Part1
import Engelking.Ch1.Part2
import Engelking.Ch1.Part3
import Engelking.Ch2.Part1
import Engelking.Ch2.Part2
import Engelking.Ch2.Part3
import Engelking.Ch3.Part1
import Engelking.Ch3.Part2
import Engelking.Ch3.Part3
import Engelking.Ch3.Part4
import Engelking.Ch3.Part7
import Engelking.Ch4.Part1
import Engelking.Ch4.Part2

/-!
# `Engelking.Ch4.Part3` (part 3 of 3)

This module consolidates 36 items of the library, each in its own section, in dependency order:

* `Engelking.Ch4.S4_1.I4_1_15`
* `Engelking.Ch4.S4_1.I4_1_16`
* `Engelking.Ch4.S4_1.I4_1_P_countably_compact_lindelof`
* `Engelking.Ch4.S4_1.I4_1_17`
* `Engelking.Ch4.S4_1.I4_1_18`
* `Engelking.Ch4.S4_1.I4_1_P_convergence_matches_topological_limit`
* `Engelking.Ch4.S4_1.I4_1_P_pseudocompactness_adjoin`
* `Engelking.Ch4.S4_1.I4_1_P_sequential_continuity`
* `Engelking.Ch4.S4_2.I4_2_9`
* `Engelking.Ch4.S4_2.I4_2_13`
* `Engelking.Ch4.S4_2.I4_2_15`
* `Engelking.Ch4.S4_2.I4_2_16`
* `Engelking.Ch4.S4_2.I4_2_18`
* `Engelking.Ch4.S4_2.I4_2_7`
* `Engelking.Ch4.S4_2.I4_2_8`
* `Engelking.Ch4.S4_3.I4_3_12`
* `Engelking.Ch4.S4_3.I4_3_19`
* `Engelking.Ch4.S4_3.I4_3_23`
* `Engelking.Ch4.S4_3.I4_3_25`
* `Engelking.Ch4.S4_3.I4_3_26`
* `Engelking.Ch4.S4_3.I4_3_29`
* `Engelking.Ch4.S4_3.I4_3_7`
* `Engelking.Ch4.S4_3.I4_3_D_separable_embeds_RN0`
* `Engelking.Ch4.S4_4.I4_4_11`
* `Engelking.Ch4.S4_4.I4_4_13`
* `Engelking.Ch4.S4_4.I4_4_14`
* `Engelking.Ch4.S4_4.I4_4_5`
* `Engelking.Ch4.S4_4.I4_4_7`
* `Engelking.Ch4.S4_4.I4_4_15`
* `Engelking.Ch4.S4_4.I4_4_16`
* `Engelking.Ch4.S4_4.I4_4_17`
* `Engelking.Ch4.S4_4.I4_4_18`
* `Engelking.Ch4.S4_4.I4_4_19`
* `Engelking.Ch4.S4_4.I4_4_6`
* `Engelking.Ch4.S4_4.I4_4_8`
* `Engelking.Ch4.S4_4.I4_4_9`

The items collected here come from the raw import described in `lean/Textbooks/Engelking/manifest.yaml`. This
file was assembled by `tools/consolidate_textbook.py`, a generator written by Claude (Anthropic's AI model)
working under the direction of David R. MacIver, who reviews it and is responsible for it.
-/

section I4_1_15

open Set Topology
namespace Engelking

universe u

section Helpers

variable {X : Type u} [TopologicalSpace X]

private theorem rho_refl {ρ : X → X → ℝ} (hρ : IsMetricOn ρ) (x : X) : ρ x x = 0 :=
  hρ.1.1.1 x

private theorem rho_nonneg {ρ : X → X → ℝ} (hρ : IsMetricOn ρ) (x y : X) : 0 ≤ ρ x y :=
  hρ.1.1.2.1 x y

private theorem rho_symm {ρ : X → X → ℝ} (hρ : IsMetricOn ρ) (x y : X) : ρ x y = ρ y x :=
  hρ.1.1.2.2.1 x y

private theorem rho_tri {ρ : X → X → ℝ} (hρ : IsMetricOn ρ) (x y z : X) :
    ρ x z ≤ ρ x y + ρ y z :=
  hρ.1.1.2.2.2 x y z

private theorem rho_eq_zero {ρ : X → X → ℝ} (hρ : IsMetricOn ρ) {x y : X} (h : ρ x y = 0) :
    x = y :=
  hρ.1.2 x y h

/-- Openness of a set, read off from the metric `ρ` that induces the topology. -/
private theorem isOpen_iff_of_isMetricOn_I4_1_15 {ρ : X → X → ℝ} (hρ : IsMetricOn ρ) {U : Set X} :
    IsOpen U ↔ ∀ x ∈ U, ∃ r > 0, ∀ y, ρ x y < r → y ∈ U := by
  rw [← hρ.2]
  exact Iff.rfl

private theorem isOpen_openBall_of {ρ : X → X → ℝ} (hρ : IsMetricOn ρ) (x : X) (r : ℝ) :
    IsOpen (openBall ρ x r) := by
  rw [isOpen_iff_of_isMetricOn_I4_1_15 hρ]
  intro y hy
  have hy' : ρ x y < r := hy
  refine ⟨r - ρ x y, sub_pos.2 hy', fun z hz => ?_⟩
  have htri := rho_tri hρ x y z
  show ρ x z < r
  linarith

/-- A point of a discrete subspace `A` has an open neighbourhood meeting `A` only in that point. -/
private theorem exists_open_of_discrete {A : Set X} (hA : DiscreteTopology A) {a : X} (ha : a ∈ A) :
    ∃ V : Set X, IsOpen V ∧ a ∈ V ∧ ∀ y ∈ A, y ∈ V → y = a := by
  obtain ⟨V, hV, hpre⟩ := isOpen_induced_iff.1 (isOpen_discrete ({⟨a, ha⟩} : Set A))
  refine ⟨V, hV, ?_, fun y hy hyV => ?_⟩
  · have h1 : (⟨a, ha⟩ : A) ∈ Subtype.val ⁻¹' V := by
      rw [hpre]
      exact mem_singleton _
    exact h1
  · have h2 : (⟨y, hy⟩ : A) ∈ Subtype.val ⁻¹' V := hyV
    rw [hpre] at h2
    exact congrArg Subtype.val (mem_singleton_iff.1 h2)

private theorem exists_radius_of_discrete {ρ : X → X → ℝ} (hρ : IsMetricOn ρ) {A : Set X}
    (hA : DiscreteTopology A) {a : X} (ha : a ∈ A) :
    ∃ r > 0, ∀ y ∈ A, ρ a y < r → y = a := by
  obtain ⟨V, hV, haV, hVA⟩ := exists_open_of_discrete hA ha
  obtain ⟨r, hr, hball⟩ := (isOpen_iff_of_isMetricOn_I4_1_15 hρ).1 hV a haV
  exact ⟨r, hr, fun y hy hlt => hVA y hy (hball y hlt)⟩

/-- A countable union of sets of cardinality at most an infinite `m` has cardinality at most `m`. -/
private theorem card_iUnion_nat_le {Y : Type u} {m : Cardinal.{u}} (hm : Cardinal.aleph0 ≤ m)
    (F : ℕ → Set Y) (h : ∀ n, Cardinal.mk (F n) ≤ m) : Cardinal.mk (⋃ n, F n) ≤ m := by
  have hU : (⋃ n, F n) = ⋃ i : ULift.{u} ℕ, F i.down := by
    ext x
    simp
  rw [hU]
  calc Cardinal.mk (⋃ i : ULift.{u} ℕ, F i.down)
      ≤ Cardinal.mk (ULift.{u} ℕ) * ⨆ i : ULift.{u} ℕ, Cardinal.mk (F i.down) :=
        Cardinal.mk_iUnion_le _
    _ ≤ Cardinal.aleph0 * m :=
        mul_le_mul' Cardinal.mk_le_aleph0 (ciSup_le' fun i => h i.down)
    _ = m := Cardinal.aleph0_mul_eq hm

/-- A set in which distinct points are at distance at least `ε` is closed. -/
private theorem isClosed_of_separated {ρ : X → X → ℝ} (hρ : IsMetricOn ρ) {S : Set X} {ε : ℝ}
    (hε : 0 < ε) (hS : ∀ a ∈ S, ∀ b ∈ S, a ≠ b → ε ≤ ρ a b) : IsClosed S := by
  apply isClosed_of_closure_subset
  intro x hx
  obtain ⟨a, hxa, haS⟩ := mem_closure_iff.1 hx (openBall ρ x (ε / 2))
    (isOpen_openBall_of hρ x _) (by show ρ x x < ε / 2; rw [rho_refl hρ]; positivity)
  have hxa' : ρ x a < ε / 2 := hxa
  have hxeq : x = a := by
    by_contra hne
    have hpos : 0 < ρ x a :=
      lt_of_le_of_ne (rho_nonneg hρ x a) (fun h0 => hne (rho_eq_zero hρ h0.symm))
    have hδ : 0 < min (ε / 2) (ρ x a) := lt_min (by positivity) hpos
    obtain ⟨y, hy, hyS⟩ := mem_closure_iff.1 hx (openBall ρ x (min (ε / 2) (ρ x a)))
      (isOpen_openBall_of hρ x _) (by show ρ x x < _; rw [rho_refl hρ]; exact hδ)
    have hy' : ρ x y < min (ε / 2) (ρ x a) := hy
    have hyε : ρ x y < ε / 2 := lt_of_lt_of_le hy' (min_le_left _ _)
    have hay : ρ a y < ε := by
      have htri := rho_tri hρ a x y
      have hsym := rho_symm hρ a x
      linarith
    have hya : y = a := by
      by_contra hne'
      exact absurd (hS a haS y hyS (Ne.symm hne')) (not_le.2 hay)
    rw [hya] at hy'
    exact lt_irrefl _ (lt_of_lt_of_le hy' (min_le_right _ _))
  rw [hxeq]
  exact haS

omit [TopologicalSpace X] in
/-- Metric form of the Zorn argument: there is a maximal `ε`-separated set. -/
private theorem exists_maximal_separated {ρ : X → X → ℝ} (hsym : ∀ x y, ρ x y = ρ y x)
    (ε : ℝ) :
    ∃ M : Set X, (∀ a ∈ M, ∀ b ∈ M, a ≠ b → ε ≤ ρ a b) ∧
      ∀ x, x ∉ M → ∃ a ∈ M, ρ x a < ε := by
  classical
  let 𝒮 : Set (Set X) := {S | ∀ a ∈ S, ∀ b ∈ S, a ≠ b → ε ≤ ρ a b}
  have h : ∀ c ⊆ 𝒮, IsChain (· ⊆ ·) c → ∃ ub ∈ 𝒮, ∀ s ∈ c, s ⊆ ub := by
    intro c hc hchain
    refine ⟨⋃₀ c, ?_, fun s hs => subset_sUnion_of_mem hs⟩
    intro a ha b hb hne
    obtain ⟨s, hs, has⟩ := mem_sUnion.1 ha
    obtain ⟨t, ht, hbt⟩ := mem_sUnion.1 hb
    rcases hchain.total hs ht with hst | hts
    · exact hc ht a (hst has) b hbt hne
    · exact hc hs a has b (hts hbt) hne
  obtain ⟨M, hM⟩ := zorn_subset 𝒮 h
  refine ⟨M, hM.1, fun x hx => ?_⟩
  by_contra hno
  simp only [not_exists, not_and, not_lt] at hno
  have hins : insert x M ∈ 𝒮 := by
    intro a ha b hb hne
    rcases ha with rfl | ha <;> rcases hb with rfl | hb
    · exact absurd rfl hne
    · exact hno b hb
    · rw [hsym]
      exact hno a ha
    · exact hM.1 a ha b hb hne
  have hle := hM.2 hins (subset_insert x M)
  exact hx (hle (mem_insert x M))

/-- A network of cardinality at most `m` yields subcovers of cardinality at most `m` (1.1.16). -/
private theorem subcover_of_network {m : Cardinal.{u}} {𝒩 : Set (Set X)} (hN : IsNetwork 𝒩)
    (hc : Cardinal.mk 𝒩 ≤ m) {S : Type u} (A : S → Set X) (hA : IsOpenCover A) :
    ∃ T : Set S, IsSubcover A T ∧ Cardinal.mk T ≤ m := by
  obtain ⟨T, hT, hU⟩ :=
    exists_subset_card_le_iUnion_eq_iUnion_of_card_le_of_forall_isNbhd_exists_mem hc hN A hA.2
  refine ⟨T, isSubcover_iff.2 ?_, hT⟩
  rw [hU]
  exact hA.1

/-- The card bound of a subcover of an open cover, in the indexed form of `(iii)`. -/
private theorem card_le_of_subcover {m : Cardinal.{u}}
    (hC : ∀ (S : Type u) (A : S → Set X), IsOpenCover A →
      ∃ T : Set S, IsSubcover A T ∧ Cardinal.mk T ≤ m)
    (A : Set X) (hAc : IsClosed A) (hAd : DiscreteTopology A) : Cardinal.mk A ≤ m := by
  choose V hVo hVa hVA using fun a : A => exists_open_of_discrete hAd a.2
  let F : Option A → Set X := fun o => o.elim Aᶜ V
  have hF : IsOpenCover F := by
    refine ⟨?_, ?_⟩
    · show (⋃ s, F s) = univ
      apply eq_univ_of_forall
      intro x
      by_cases hx : x ∈ A
      · exact mem_iUnion.2 ⟨some ⟨x, hx⟩, hVa ⟨x, hx⟩⟩
      · exact mem_iUnion.2 ⟨none, hx⟩
    · intro o
      cases o with
      | none => exact hAc.isOpen_compl
      | some a => exact hVo a
  obtain ⟨T, hT, hTm⟩ := hC (Option A) F hF
  have hTcov : ⋃ s ∈ T, F s = univ := isSubcover_iff.1 hT
  have hmem : ∀ x : A, some x ∈ T := by
    intro x
    have hx : x.1 ∈ ⋃ s ∈ T, F s := by
      rw [hTcov]
      exact mem_univ _
    obtain ⟨s, hs, hxs⟩ := mem_iUnion₂.1 hx
    cases s with
    | none => exact absurd x.2 (show x.1 ∉ A from hxs)
    | some a =>
      have hax : a = x := Subtype.ext (hVA a x.1 x.2 hxs).symm
      rw [← hax]
      exact hs
  have hinj : Function.Injective (fun x : A => (⟨some x, hmem x⟩ : T)) := by
    intro x y h
    have h1 : (some x : Option A) = some y := congrArg Subtype.val h
    exact Option.some_injective _ h1
  calc Cardinal.mk A ≤ Cardinal.mk T := Cardinal.mk_le_of_injective hinj
    _ ≤ m := hTm

/-- From `(4)` to `(5)` for infinite `m`: a discrete subspace is a countable union of closed
discrete pieces, each of which is bounded by `(4)`. -/
private theorem card_discrete_le_of_closed {ρ : X → X → ℝ} (hρ : IsMetricOn ρ) {m : Cardinal.{u}}
    (hm : Cardinal.aleph0 ≤ m)
    (h4 : ∀ A : Set X, IsClosed A → DiscreteTopology A → Cardinal.mk A ≤ m)
    (A : Set X) (hA : DiscreteTopology A) : Cardinal.mk A ≤ m := by
  classical
  let F : ℕ → Set X := fun n =>
    {a | a ∈ A ∧ ∃ r : ℝ, 1 / ((n : ℝ) + 1) ≤ r ∧ ∀ y ∈ A, ρ a y < r → y = a}
  have hFA : ∀ n, F n ⊆ A := fun n a ha => ha.1
  have hsep : ∀ n, ∀ a ∈ F n, ∀ b ∈ F n, a ≠ b → 1 / ((n : ℝ) + 1) ≤ ρ a b := by
    intro n a ha b hb hne
    obtain ⟨_, r, hr, hiso⟩ := ha
    by_contra hlt
    exact hne (hiso b hb.1 (lt_of_lt_of_le (not_le.1 hlt) hr)).symm
  have hFcl : ∀ n, IsClosed (F n) := fun n =>
    isClosed_of_separated hρ (by positivity) (hsep n)
  have hFdisc : ∀ n, DiscreteTopology (F n) := by
    intro n
    rw [discreteTopology_iff_isOpen_singleton]
    rintro ⟨x, hx⟩
    obtain ⟨V, hV, hxV, hVA⟩ := exists_open_of_discrete hA (hFA n hx)
    have hset : ({⟨x, hx⟩} : Set (F n)) = Subtype.val ⁻¹' V := by
      ext ⟨y, hy⟩
      constructor
      · intro h
        have h1 : y = x := congrArg Subtype.val (mem_singleton_iff.1 h)
        show y ∈ V
        rw [h1]
        exact hxV
      · intro h
        exact mem_singleton_iff.2 (Subtype.ext (hVA y (hFA n hy) h))
    rw [hset]
    exact hV.preimage continuous_subtypeVal
  have hFcard : ∀ n, Cardinal.mk (F n) ≤ m := fun n => h4 (F n) (hFcl n) (hFdisc n)
  have hAeq : A = ⋃ n, F n := by
    ext x
    constructor
    · intro hx
      obtain ⟨r, hr, hiso⟩ := exists_radius_of_discrete hρ hA hx
      obtain ⟨n, hn⟩ := exists_nat_one_div_lt hr
      exact mem_iUnion.2 ⟨n, hx, r, hn.le, hiso⟩
    · intro hx
      obtain ⟨n, hxn⟩ := mem_iUnion.1 hx
      exact hFA n hxn
  calc Cardinal.mk A = Cardinal.mk (⋃ n, F n) := by rw [hAeq]
    _ ≤ m := card_iUnion_nat_le hm F hFcard

/-- Points of a pairwise disjoint family of open sets: `(5)` gives `(6)`. -/
private theorem card_le_of_pairwise_of_discrete {m : Cardinal.{u}}
    (h5 : ∀ A : Set X, DiscreteTopology A → Cardinal.mk A ≤ m)
    {S : Type u} (A : S → Set X) (hA : ∀ s, IsOpen (A s) ∧ (A s).Nonempty)
    (hdisj : Pairwise (fun s t => Disjoint (A s) (A t))) : Cardinal.mk S ≤ m := by
  choose p hp using fun s => (hA s).2
  have hinj : Function.Injective p := by
    intro s t hst
    by_contra hne
    have hpt : p s ∈ A t := by
      rw [hst]
      exact hp t
    exact Set.disjoint_left.1 (hdisj hne) (hp s) hpt
  have hdisc : DiscreteTopology (Set.range p) := by
    rw [discreteTopology_iff_isOpen_singleton]
    intro x
    obtain ⟨s, hs⟩ := x.2
    have hset : ({x} : Set (Set.range p)) = Subtype.val ⁻¹' A s := by
      ext ⟨y, hy⟩
      constructor
      · intro hyx
        have hy1 : y = x.1 := congrArg Subtype.val (mem_singleton_iff.1 hyx)
        show y ∈ A s
        rw [hy1, ← hs]
        exact hp s
      · intro hys
        obtain ⟨t, ht⟩ := hy
        by_cases hts : t = s
        · refine mem_singleton_iff.2 (Subtype.ext ?_)
          show y = x.1
          rw [← hs, ← ht, hts]
        · exfalso
          exact Set.disjoint_left.1 (hdisj hts) (show y ∈ A t by rw [← ht]; exact hp t) hys
    rw [hset]
    exact (hA s).1.preimage continuous_subtypeVal
  calc Cardinal.mk S = Cardinal.mk (Set.range p) := by
        simpa using (Cardinal.mk_range_eq_of_injective hinj).symm
    _ ≤ m := h5 _ hdisc

/-- From `(6)` to `(7)` for infinite `m`: maximal separated sets at every scale give a dense set. -/
private theorem dense_of_separated {ρ : X → X → ℝ} (hρ : IsMetricOn ρ) {m : Cardinal.{u}}
    (hm : Cardinal.aleph0 ≤ m)
    (h6 : ∀ (S : Type u) (A : S → Set X), (∀ s, IsOpen (A s) ∧ (A s).Nonempty) →
      Pairwise (fun s t => Disjoint (A s) (A t)) → Cardinal.mk S ≤ m) :
    ∃ D : Set X, Dense D ∧ Cardinal.mk D ≤ m := by
  have hM : ∀ n : ℕ, ∃ M : Set X, (∀ a ∈ M, ∀ b ∈ M, a ≠ b → 1 / ((n : ℝ) + 1) ≤ ρ a b) ∧
      ∀ x, x ∉ M → ∃ a ∈ M, ρ x a < 1 / ((n : ℝ) + 1) :=
    fun n => exists_maximal_separated (fun x y => rho_symm hρ x y) _
  choose M hMsep hMcov using hM
  have hcard : ∀ n, Cardinal.mk (M n) ≤ m := by
    intro n
    refine h6 (M n) (fun a => openBall ρ a.1 (1 / ((n : ℝ) + 1) / 2)) ?_ ?_
    · intro a
      refine ⟨isOpen_openBall_of hρ _ _, a.1, ?_⟩
      show ρ a.1 a.1 < 1 / ((n : ℝ) + 1) / 2
      rw [rho_refl hρ]
      positivity
    · intro a b hab
      refine Set.disjoint_left.2 (fun z hza hzb => ?_)
      have hza' : ρ a.1 z < 1 / ((n : ℝ) + 1) / 2 := hza
      have hzb' : ρ b.1 z < 1 / ((n : ℝ) + 1) / 2 := hzb
      have hsep := hMsep n a.1 a.2 b.1 b.2 (fun h => hab (Subtype.ext h))
      have htri := rho_tri hρ a.1 z b.1
      have hsym := rho_symm hρ z b.1
      linarith
  refine ⟨⋃ n, M n, ?_, card_iUnion_nat_le hm M hcard⟩
  rw [dense_iff_inter_open]
  intro U hU hne
  obtain ⟨x, hxU⟩ := hne
  obtain ⟨δ, hδ, hball⟩ := (isOpen_iff_of_isMetricOn_I4_1_15 hρ).1 hU x hxU
  obtain ⟨n, hn⟩ := exists_nat_one_div_lt hδ
  by_cases hxM : x ∈ M n
  · exact ⟨x, hxU, mem_iUnion.2 ⟨n, hxM⟩⟩
  · obtain ⟨a, haM, hxa⟩ := hMcov n x hxM
    exact ⟨a, hball a (lt_trans hxa hn), mem_iUnion.2 ⟨n, haM⟩⟩

/-- From `(7)` to `(1)` for infinite `m`: balls around a dense set with rational radii form a base. -/
private theorem base_of_dense {ρ : X → X → ℝ} (hρ : IsMetricOn ρ) {m : Cardinal.{u}}
    (hm : Cardinal.aleph0 ≤ m) {D : Set X} (hD : Dense D) (hDm : Cardinal.mk D ≤ m) :
    ∃ B : Set (Set X), IsBase B ∧ Cardinal.mk B ≤ m := by
  let f : D × ULift.{u} ℚ → Set X := fun p => openBall ρ p.1.1 ((p.2.down : ℚ) : ℝ)
  refine ⟨Set.range f, (isBase_iff_forall_isNbhd).2 ⟨?_, ?_⟩, ?_⟩
  · rintro _ ⟨p, rfl⟩
    exact isOpen_openBall_of hρ _ _
  · intro x V hV
    obtain ⟨r, hr, hball⟩ := (isOpen_iff_of_isMetricOn_I4_1_15 hρ).1 hV.1 x hV.2
    obtain ⟨d, hdD, hd⟩ := hD.exists_mem_open (isOpen_openBall_of hρ x (r / 3))
      ⟨x, by show ρ x x < r / 3; rw [rho_refl hρ]; positivity⟩
    have hd' : ρ x d < r / 3 := hd
    obtain ⟨q, hq1, hq2⟩ := exists_rat_btwn (show r / 3 < r / 2 by linarith)
    refine ⟨openBall ρ d (q : ℝ), ⟨(⟨d, hdD⟩, ULift.up q), rfl⟩, ?_, ?_⟩
    · show ρ d x < (q : ℝ)
      rw [rho_symm hρ d x]
      linarith
    · intro y hy
      have hy' : ρ d y < (q : ℝ) := hy
      exact hball y (by linarith [rho_tri hρ x d y])
  · have hQ : Cardinal.mk (ULift.{u} ℚ) ≤ Cardinal.aleph0 := Cardinal.mk_le_aleph0
    calc Cardinal.mk (Set.range f) ≤ Cardinal.mk (D × ULift.{u} ℚ) := Cardinal.mk_range_le
      _ = Cardinal.mk D * Cardinal.mk (ULift.{u} ℚ) := by
          rw [Cardinal.mk_prod, Cardinal.lift_id, Cardinal.lift_id]
      _ ≤ m * Cardinal.aleph0 := mul_le_mul' hDm hQ
      _ = Cardinal.aleph0 * m := mul_comm _ _
      _ = m := Cardinal.aleph0_mul_eq hm

omit [TopologicalSpace X] in
/-- For finite `m`, a subset of `X` with more than `m` points contains one with exactly `m + 1`
points, and that one is finite. -/
private theorem exists_finite_subset_of_lt {m : Cardinal.{u}} (hm : m < Cardinal.aleph0)
    (hlt : m < Cardinal.mk X) : ∃ p : Set X, p.Finite ∧ m < Cardinal.mk p := by
  obtain ⟨k, rfl⟩ := Cardinal.lt_aleph0.1 hm
  have h1 : ((k + 1 : ℕ) : Cardinal.{u}) ≤ Cardinal.mk X := by
    rw [Nat.cast_succ]
    exact Cardinal.natCast_add_one_le_iff.2 hlt
  have h2 : ((k + 1 : ℕ) : Cardinal.{u}) ≤ Cardinal.mk (Set.univ : Set X) := by
    rwa [Cardinal.mk_univ]
  obtain ⟨p, _, hp⟩ := Cardinal.le_mk_iff_exists_subset.1 h2
  refine ⟨p, ?_, ?_⟩
  · apply Cardinal.lt_aleph0_iff_set_finite.1
    rw [hp]
    exact Cardinal.natCast_lt_aleph0
  · rw [hp]
    exact_mod_cast Nat.lt_succ_self k

/-- For finite `m`: `(4)` forces `|X| ≤ m`. -/
private theorem card_le_of_four_finite [T1Space X] {m : Cardinal.{u}} (hm : m < Cardinal.aleph0)
    (h4 : ∀ A : Set X, IsClosed A → DiscreteTopology A → Cardinal.mk A ≤ m) :
    Cardinal.mk X ≤ m := by
  by_contra hlt
  obtain ⟨p, hpfin, hpm⟩ := exists_finite_subset_of_lt hm (not_le.1 hlt)
  have : Finite p := hpfin.to_subtype
  have : DiscreteTopology p := Finite.instDiscreteTopology
  exact absurd (h4 p hpfin.isClosed inferInstance) (not_le.2 hpm)

/-- For finite `m`: `(6)` forces `|X| ≤ m`, using Hausdorff separation of finite sets. -/
private theorem card_le_of_six_finite [T2Space X] {m : Cardinal.{u}} (hm : m < Cardinal.aleph0)
    (h6 : ∀ (S : Type u) (A : S → Set X), (∀ s, IsOpen (A s) ∧ (A s).Nonempty) →
      Pairwise (fun s t => Disjoint (A s) (A t)) → Cardinal.mk S ≤ m) :
    Cardinal.mk X ≤ m := by
  by_contra hlt
  obtain ⟨p, hpfin, hpm⟩ := exists_finite_subset_of_lt hm (not_le.1 hlt)
  obtain ⟨U, hU, hdisj⟩ := hpfin.t2_separation
  have hc := h6 p (fun s => U s.1) (fun s => ⟨(hU s.1).2, s.1, (hU s.1).1⟩)
    (fun s t hst => hdisj s.2 t.2 (fun h => hst (Subtype.ext h)))
  exact absurd hc (not_le.2 hpm)

/-- For finite `m`: `(7)` forces `|X| ≤ m`, since a finite dense set in a `T₁`-space is everything. -/
private theorem card_le_of_dense_finite [T1Space X] {m : Cardinal.{u}} (hm : m < Cardinal.aleph0)
    {D : Set X} (hD : Dense D) (hDm : Cardinal.mk D ≤ m) : Cardinal.mk X ≤ m := by
  have hfin : D.Finite := Cardinal.lt_aleph0_iff_set_finite.1 (lt_of_le_of_lt hDm hm)
  have hDuniv : D = univ := by
    have h := hD.closure_eq
    rwa [hfin.isClosed.closure_eq] at h
  calc Cardinal.mk X = Cardinal.mk (univ : Set X) := Cardinal.mk_univ.symm
    _ = Cardinal.mk D := by rw [hDuniv]
    _ ≤ m := hDm

/-- For finite `m`: `|X| ≤ m` gives a base of singletons. -/
private theorem exists_base_of_card_le [T1Space X] {m : Cardinal.{u}} (hm : m < Cardinal.aleph0)
    (hK : Cardinal.mk X ≤ m) : ∃ B : Set (Set X), IsBase B ∧ Cardinal.mk B ≤ m := by
  have : Finite X := Cardinal.lt_aleph0_iff_finite.1 (lt_of_le_of_lt hK hm)
  have : DiscreteTopology X := Finite.instDiscreteTopology
  refine ⟨Set.range (fun x : X => ({x} : Set X)), (isBase_iff_forall_isNbhd).2 ⟨?_, ?_⟩, ?_⟩
  · rintro _ ⟨x, rfl⟩
    exact isOpen_discrete _
  · intro x V hV
    exact ⟨{x}, ⟨x, rfl⟩, mem_singleton x, singleton_subset_iff.2 hV.2⟩
  · exact Cardinal.mk_range_le.trans hK

end Helpers

/-- Engelking 4.1.15. For a metrizable space `X` and a cardinal `m`, the following are equivalent:
(i) `X` has a base of cardinality at most `m`; (ii) `X` has a network of cardinality at most `m`;
(iii) every open cover of `X` has a subcover of cardinality at most `m`; (iv) every closed discrete
subspace of `X` has cardinality at most `m`; (v) every discrete subspace of `X` has cardinality at
most `m`; (vi) every family of pairwise disjoint non-empty open subsets of `X` has cardinality at
most `m`; (vii) `X` has a dense subset of cardinality at most `m`.
Open covers and families are indexed, and cardinalities of subcovers and families are counted by index
(decision D1). -/
theorem isMetrizable_tfae_card_le {X : Type u} [TopologicalSpace X] (hX : IsMetrizable X)
    (m : Cardinal.{u}) :
    [ (∃ B : Set (Set X), IsBase B ∧ Cardinal.mk B ≤ m),
      (∃ 𝒩 : Set (Set X), IsNetwork 𝒩 ∧ Cardinal.mk 𝒩 ≤ m),
      (∀ (S : Type u) (A : S → Set X), IsOpenCover A →
        ∃ T : Set S, IsSubcover A T ∧ Cardinal.mk T ≤ m),
      (∀ A : Set X, IsClosed A → DiscreteTopology ↥A → Cardinal.mk A ≤ m),
      (∀ A : Set X, DiscreteTopology ↥A → Cardinal.mk A ≤ m),
      (∀ (S : Type u) (A : S → Set X), (∀ s, IsOpen (A s) ∧ (A s).Nonempty) →
        Pairwise (fun s t => Disjoint (A s) (A t)) → Cardinal.mk S ≤ m),
      (∃ D : Set X, Dense D ∧ Cardinal.mk D ≤ m) ].TFAE := by
  obtain ⟨ρ, hρ⟩ := hX
  have : TopologicalSpace.MetrizableSpace X := isMetrizable_iff_metrizableSpace.1 ⟨ρ, hρ⟩
  rcases lt_or_ge m Cardinal.aleph0 with hm | hm
  · tfae_have 1 → 2 := by
      rintro ⟨B, hB, hc⟩
      exact ⟨B, hB.isNetwork, hc⟩
    tfae_have 2 → 3 := by
      rintro ⟨N, hN, hc⟩ S A hA
      exact subcover_of_network hN hc A hA
    tfae_have 3 → 4 := by
      intro h A hC hd
      exact card_le_of_subcover h A hC hd
    tfae_have 4 → 5 := by
      intro h A hd
      exact (Cardinal.mk_set_le A).trans (card_le_of_four_finite hm h)
    tfae_have 5 → 6 := by
      intro h S A hA hdisj
      exact card_le_of_pairwise_of_discrete h A hA hdisj
    tfae_have 6 → 7 := by
      intro h
      exact ⟨univ, dense_univ, by rw [Cardinal.mk_univ]; exact card_le_of_six_finite hm h⟩
    tfae_have 7 → 1 := by
      rintro ⟨D, hD, hDm⟩
      exact exists_base_of_card_le hm (card_le_of_dense_finite hm hD hDm)
    tfae_finish
  · tfae_have 1 → 2 := by
      rintro ⟨B, hB, hc⟩
      exact ⟨B, hB.isNetwork, hc⟩
    tfae_have 2 → 3 := by
      rintro ⟨N, hN, hc⟩ S A hA
      exact subcover_of_network hN hc A hA
    tfae_have 3 → 4 := by
      intro h A hC hd
      exact card_le_of_subcover h A hC hd
    tfae_have 4 → 5 := by
      intro h A hd
      exact card_discrete_le_of_closed hρ hm h A hd
    tfae_have 5 → 6 := by
      intro h S A hA hdisj
      exact card_le_of_pairwise_of_discrete h A hA hdisj
    tfae_have 6 → 7 := by
      intro h
      exact dense_of_separated hρ hm h
    tfae_have 7 → 1 := by
      rintro ⟨D, hD, hDm⟩
      exact base_of_dense hρ hm hD hDm
    tfae_finish

end Engelking

end I4_1_15

section I4_1_16

open Set Topology
namespace Engelking

universe u

section Helpers

/-- For a metrizable space, Engelking's Lindelöf property is the countable-subcover property
(regularity is automatic). -/
private theorem isLindelofSpace_iff_of_isMetrizable {X : Type u} [TopologicalSpace X]
    (hX : IsMetrizable X) : IsLindelofSpace X ↔ HasCountableOpenSubcovers X := by
  have : TopologicalSpace.MetrizableSpace X := isMetrizable_iff_metrizableSpace.1 hX
  exact ⟨fun h => h.2, fun h => ⟨isRegularSpace_iff_t3Space.2 inferInstance, h⟩⟩

/-- The indexed subcover statement with bound `ℵ₀` is the countable-subcover property. -/
private theorem countable_subcover_iff_hasCountable {X : Type u} [TopologicalSpace X] :
    (∀ (S : Type u) (A : S → Set X), IsOpenCover A →
        ∃ T : Set S, IsSubcover A T ∧ Cardinal.mk T ≤ Cardinal.aleph0) ↔
      HasCountableOpenSubcovers X := by
  constructor
  · intro h S U hU
    obtain ⟨T, hT, hTm⟩ := h S U hU
    exact ⟨T, Set.countable_coe_iff.1 (Cardinal.mk_le_aleph0_iff.1 hTm), isSubcover_iff.1 hT⟩
  · intro h S U hU
    obtain ⟨T, hTc, hT⟩ := h U hU
    exact ⟨T, isSubcover_iff.2 hT, Cardinal.mk_le_aleph0_iff.2 (Set.countable_coe_iff.2 hTc)⟩

/-- The indexed pairwise-disjoint statement with bound `ℵ₀` is the countable-family statement
for sets of open sets. -/
private theorem countable_family_iff {X : Type u} [TopologicalSpace X] :
    (∀ (S : Type u) (A : S → Set X), (∀ s, IsOpen (A s) ∧ (A s).Nonempty) →
        Pairwise (fun s t => Disjoint (A s) (A t)) → Cardinal.mk S ≤ Cardinal.aleph0) ↔
      (∀ 𝓐 : Set (Set X), (∀ A ∈ 𝓐, IsOpen A ∧ A.Nonempty) → 𝓐.PairwiseDisjoint id →
        𝓐.Countable) := by
  constructor
  · intro h 𝓐 h𝓐 hdisj
    have hle := h 𝓐 (fun A : 𝓐 => (A : Set X)) (fun s => h𝓐 s.1 s.2)
      (fun s t hst => hdisj s.2 t.2 (fun e => hst (Subtype.ext e)))
    exact Set.countable_coe_iff.1 (Cardinal.mk_le_aleph0_iff.1 hle)
  · intro h S A hA hdisj
    have hinj : Function.Injective A := by
      intro s t hst
      by_contra hne
      obtain ⟨x, hx⟩ := (hA s).2
      have hx' : x ∈ A t := by rw [← hst]; exact hx
      exact Set.disjoint_left.1 (hdisj hne) hx hx'
    have hcount : (Set.range A).Countable := by
      refine h (Set.range A) ?_ ?_
      · rintro _ ⟨s, rfl⟩
        exact hA s
      · rintro _ ⟨s, rfl⟩ _ ⟨t, rfl⟩ hne
        have hst : s ≠ t := fun e => hne (by rw [e])
        exact hdisj hst
    have hle : Cardinal.mk S ≤ Cardinal.mk (Set.range A) :=
      Cardinal.mk_le_of_injective (f := fun s => (⟨A s, s, rfl⟩ : Set.range A))
        (fun s t hst => hinj (congrArg Subtype.val hst))
    exact hle.trans (Cardinal.mk_le_aleph0_iff.2 (Set.countable_coe_iff.2 hcount))

end Helpers

/-- Engelking 4.1.16. For a metrizable space, second countability is equivalent to the
Lindelöf property (first link of the four-way equivalence). -/
theorem secondCountable_iff_isLindelofSpace_of_isMetrizable {X : Type u} [TopologicalSpace X]
    (hX : IsMetrizable X) :
    SecondCountable X ↔ IsLindelofSpace X := by
  have h := (isMetrizable_tfae_card_le hX Cardinal.aleph0).out 1 3
  rw [isLindelofSpace_iff_of_isMetrizable hX, ← countable_subcover_iff_hasCountable]
  unfold SecondCountable
  rw [weight_le_iff]
  exact h

/-- Engelking 4.1.16. For a metrizable space, the Lindelöf property is equivalent to
separability (second link of the four-way equivalence). -/
theorem isLindelofSpace_iff_separable_of_isMetrizable {X : Type u} [TopologicalSpace X]
    (hX : IsMetrizable X) :
    IsLindelofSpace X ↔ Separable X := by
  have h := (isMetrizable_tfae_card_le hX Cardinal.aleph0).out 3 7
  rw [isLindelofSpace_iff_of_isMetrizable hX, ← countable_subcover_iff_hasCountable]
  unfold Separable
  rw [density_le_iff]
  exact h

/-- Engelking 4.1.16. For a metrizable space, separability is equivalent to the condition that
every family of pairwise disjoint non-empty open subsets is countable (third link of the
four-way equivalence). The family is taken as an unindexed set of open sets (D1). -/
theorem separable_iff_countable_pairwiseDisjoint_open_of_isMetrizable {X : Type u}
    [TopologicalSpace X] (hX : IsMetrizable X) :
    Separable X ↔
      ∀ 𝓐 : Set (Set X), (∀ A ∈ 𝓐, IsOpen A ∧ A.Nonempty) → 𝓐.PairwiseDisjoint id →
        𝓐.Countable := by
  have h := (isMetrizable_tfae_card_le hX Cardinal.aleph0).out 6 7
  unfold Separable
  rw [density_le_iff]
  exact h.symm.trans countable_family_iff

end Engelking

end I4_1_16

section I4_1_P_countably_compact_lindelof

open Set Topology
namespace Engelking

universe u

/-- Engelking 4.1.P.countably-compact-lindelof. A countably compact metrizable space has the
Lindelöf property (regular, with every open cover having a countable subcover). Stated with
`IsMetrizable`, `IsCountablyCompactSpace` and `IsLindelofSpace` from the glossary. -/
theorem isLindelofSpace_of_isCountablyCompactSpace_of_isMetrizable {X : Type u} [TopologicalSpace X]
    (hX : IsMetrizable X) (hc : IsCountablyCompactSpace X) :
    IsLindelofSpace X := by
  -- Pass to Mathlib's notions via the glossary bridges.
  have hM : TopologicalSpace.MetrizableSpace X := isMetrizable_iff_metrizableSpace.1 hX
  have hCC : CountablyCompactSpace X := (isCountablyCompactSpace_iff.1 hc).2
  -- In a metrizable space a countably compact set is sequentially compact, hence compact
  -- (the Lindelöf property of metrizable spaces is then automatic for compact spaces).
  have hseq : IsSeqCompact (univ : Set X) := (isCountablyCompact_univ_iff.2 hCC).isSeqCompact
  have hcompact : IsCompact (univ : Set X) := hseq.isCompact
  have hlind : LindelofSpace X := isLindelof_univ_iff.1 hcompact.isLindelof
  exact isLindelofSpace_iff_mathlib.2 ⟨inferInstance, hlind⟩

end Engelking

end I4_1_P_countably_compact_lindelof

section I4_1_17

open Set Topology

namespace Engelking

universe u

/-- Engelking 4.1.17. For a metrizable space `X`, the following are equivalent: `X` is compact,
`X` is countably compact, and `X` is sequentially compact. -/
theorem isCompactSpace_iff_isCountablyCompactSpace_iff_isSequentiallyCompactSpace_of_isMetrizable
    {X : Type u} [TopologicalSpace X] (hX : IsMetrizable X) :
    (IsCompactSpace X ↔ IsCountablyCompactSpace X) ∧
      (IsCountablyCompactSpace X ↔ IsSequentiallyCompactSpace X) := by
  -- A metrizable space is first countable, hence sequential.
  have hM : TopologicalSpace.MetrizableSpace X := isMetrizable_iff_metrizableSpace.1 hX
  have hFC : FirstCountable X := firstCountable_iff.2 inferInstance
  constructor
  · constructor
    · -- Compact implies countably compact.
      intro h
      exact h.isCountablyCompactSpace
    · -- Countably compact metrizable spaces are Lindelöf, and Lindelöf plus countably compact
      -- gives compact (3.10.1).
      intro h
      exact isCompactSpace_iff_countablyCompact_and_lindelof.2
        ⟨h, isLindelofSpace_of_isCountablyCompactSpace_of_isMetrizable hX h⟩
  · -- Sequentially compact and countably compact coincide for first-countable spaces (3.10.31).
    exact (isSequentiallyCompactSpace_iff_isCountablyCompactSpace_of_firstCountable hFC).symm

end Engelking

end I4_1_17

section I4_1_18

open Set Topology
namespace Engelking

universe u

/-- Engelking 4.1.18. A compact metrizable space has a countable dense subset
(it is separable). Stated with `IsCompactSpace`, `IsMetrizable` and `Separable` from the glossary. -/
theorem separable_of_isCompactSpace_of_isMetrizable {X : Type u} [TopologicalSpace X]
    (hK : IsCompactSpace X) (hM : IsMetrizable X) : Separable X := by
  -- Every open cover of a compact space has a finite, hence countable, subcover.
  have hcov : ∀ (S : Type u) (A : S → Set X), IsOpenCover A →
      ∃ T : Set S, IsSubcover A T ∧ Cardinal.mk T ≤ Cardinal.aleph0 := by
    intro S A hA
    obtain ⟨T, hT⟩ := compactSpace_iff_finite_subcover.1 hK.2 A hA.2 hA.1
    refine ⟨(T : Set S), isSubcover_iff.2 ?_, ?_⟩
    · simpa using hT
    · exact Cardinal.mk_le_aleph0_iff.2 T.finite_toSet.countable.to_subtype
  -- By 4.1.15 (iii) gives (vii) for `m = ℵ₀`: a dense set of cardinality at most `ℵ₀`.
  obtain ⟨D, hD, hDm⟩ := ((isMetrizable_tfae_card_le hM Cardinal.aleph0).out 3 7).1 hcov
  exact separable_iff.2 ⟨D, Cardinal.mk_le_aleph0_iff.1 hDm, hD⟩

end Engelking

end I4_1_18

section I4_1_P_convergence_matches_topological_limit

open Set Topology

namespace Engelking

universe u

/-- Engelking 4.1.P.convergence-matches-topological-limit. For a metric `ρ` on `X`, a sequence
converges to `p` in the metric sense exactly when `p` is a limit of the sequence in the topology
induced by `ρ`. -/
theorem convergesTo_iff_tendsto_metricTopology {X : Type u} {ρ : X → X → ℝ} (hρ : IsMetric ρ)
    (s : ℕ → X) (p : X) :
    ConvergesTo ρ s p ↔ Filter.Tendsto s Filter.atTop (@nhds X (metricTopology ρ) p) := by
  -- Pass to the Mathlib metric space carrying `ρ` as its distance; its topology is `metricTopology ρ`.
  rw [← IsMetric.toMetricSpace_topology hρ]
  exact @convergesTo_dist_iff X hρ.toMetricSpace.toPseudoMetricSpace s p

end Engelking

end I4_1_P_convergence_matches_topological_limit

section I4_1_P_pseudocompactness_adjoin

open Set Topology
namespace Engelking

universe u

/-- Auxiliary step: a metrizable space is Tychonoff and normal, so 3.10.20 and 3.10.21 apply to it. -/
private theorem pseudocompact_iff_countablyCompact_aux {X : Type u} [TopologicalSpace X]
    (hX : IsMetrizable X) :
    IsPseudocompactSpace X ↔ IsCountablyCompactSpace X := by
  have hM : TopologicalSpace.MetrizableSpace X := isMetrizable_iff_metrizableSpace.1 hX
  have hT : IsTychonoff X := isTychonoff_iff.2 ⟨inferInstance, inferInstance⟩
  have hN : IsNormalSpace X := isNormalSpace_iff.2 ⟨inferInstance, inferInstance⟩
  exact ⟨fun hP => isCountablyCompactSpace_of_isPseudocompactSpace_of_isNormalSpace hN hP,
    fun hc => isPseudocompactSpace_of_isTychonoff_and_isCountablyCompactSpace hT hc⟩

/-- Engelking 4.1.P.pseudocompactness-adjoin. For a metrizable space, pseudocompactness is equivalent
to compactness, so it can be added to the list of equivalent conditions of 4.1.17. -/
theorem isPseudocompactSpace_iff_isCompactSpace_of_isMetrizable {X : Type u} [TopologicalSpace X]
    (hX : IsMetrizable X) :
    IsPseudocompactSpace X ↔ IsCompactSpace X := by
  rw [pseudocompact_iff_countablyCompact_aux hX]
  exact (isCompactSpace_iff_isCountablyCompactSpace_iff_isSequentiallyCompactSpace_of_isMetrizable
    hX).1.symm

/-- Engelking 4.1.P.pseudocompactness-adjoin. For a metrizable space, pseudocompactness is equivalent
to countable compactness, which is one of the conditions of 4.1.17. -/
theorem isPseudocompactSpace_iff_isCountablyCompactSpace_of_isMetrizable {X : Type u}
    [TopologicalSpace X] (hX : IsMetrizable X) :
    IsPseudocompactSpace X ↔ IsCountablyCompactSpace X :=
  pseudocompact_iff_countablyCompact_aux hX

/-- Engelking 4.1.P.pseudocompactness-adjoin. For a metrizable space, pseudocompactness is equivalent
to sequential compactness, which is one of the conditions of 4.1.17. -/
theorem isPseudocompactSpace_iff_isSequentiallyCompactSpace_of_isMetrizable {X : Type u}
    [TopologicalSpace X] (hX : IsMetrizable X) :
    IsPseudocompactSpace X ↔ IsSequentiallyCompactSpace X := by
  rw [pseudocompact_iff_countablyCompact_aux hX]
  exact (isCompactSpace_iff_isCountablyCompactSpace_iff_isSequentiallyCompactSpace_of_isMetrizable
    hX).2

end Engelking

end I4_1_P_pseudocompactness_adjoin

section I4_1_P_sequential_continuity

open Set Topology

namespace Engelking

universe u

/-- Engelking 4.1.P.sequential-continuity. Between metrizable spaces, a map is continuous exactly
when it preserves limits of sequences: whenever a sequence converges to `x`, its image sequence
converges to `f x`. Limits are taken in the topologies of `X` and `Y`, which agree with the
metric notion of convergence for metrizable spaces. -/
theorem continuous_iff_tendsto_comp_of_isMetrizable {X Y : Type u}
    [TopologicalSpace X] [TopologicalSpace Y]
    (hX : IsMetrizable X) (hY : IsMetrizable Y) (f : X → Y) :
    Continuous f ↔
      ∀ (x : X) (s : ℕ → X), Filter.Tendsto s Filter.atTop (𝓝 x) →
        Filter.Tendsto (f ∘ s) Filter.atTop (𝓝 (f x)) := by
  -- The metrizable domain is first countable, hence sequential, so sequential continuity
  -- is the same as continuity. The codomain's metrizability is not needed.
  have _ : TopologicalSpace.MetrizableSpace Y := isMetrizable_iff_metrizableSpace.1 hY
  have hXm : TopologicalSpace.MetrizableSpace X := isMetrizable_iff_metrizableSpace.1 hX
  have : SequentialSpace X := inferInstance
  refine continuous_iff_seqContinuous.trans ⟨fun h x s hs => h hs, fun h => ?_⟩
  intro s x hs
  exact h x s hs

end Engelking

end I4_1_P_sequential_continuity

section I4_2_9

open Set Topology
namespace Engelking

universe u

/-- Engelking 4.2.9. A second-countable space is metrizable exactly when it is a regular space. -/
theorem isMetrizable_iff_isRegularSpace_of_secondCountable {X : Type u} [TopologicalSpace X]
    (hX : SecondCountable X) :
    IsMetrizable X ↔ IsRegularSpace X := by
  constructor
  · -- Metrizable spaces are regular (Mathlib gives `T3Space`).
    intro hM
    have hMS : TopologicalSpace.MetrizableSpace X := isMetrizable_iff_metrizableSpace.1 hM
    exact isRegularSpace_iff_t3Space.2 inferInstance
  · -- A second-countable regular space is `T₃`, hence metrizable by Urysohn's theorem.
    intro hR
    have hT3 : T3Space X := isRegularSpace_iff_t3Space.1 hR
    have hSC : SecondCountableTopology X := secondCountable_iff.1 hX
    exact isMetrizable_iff_metrizableSpace.2 inferInstance

end Engelking

end I4_2_9

section I4_2_13

open Set Topology
namespace Engelking

universe u

/-- The natural mapping `X → X/E` of a closed equivalence relation with compact classes is a
perfect mapping: its domain is Hausdorff, it is closed, and its fibres are the classes of `E`. -/
private lemma isPerfectMapping_quotient_mk {X : Type u} [TopologicalSpace X] [T2Space X]
    (E : Setoid X) (hE : IsClosedEquivalence E)
    (hCompact : ∀ x : X, IsCompact {y : X | E x y}) :
    IsPerfectMapping (Quotient.mk E) := by
  refine ⟨inferInstance, hE, ?_⟩
  intro y
  obtain ⟨x, rfl⟩ := Quotient.mk_surjective y
  have hfib : Quotient.mk E ⁻¹' {Quotient.mk E x} = {y : X | E x y} := by
    ext z
    simp only [Set.mem_preimage, Set.mem_singleton_iff, Set.mem_ofPred_eq]
    exact ⟨fun h => Setoid.symm (Quotient.exact h), fun h => Quotient.sound (Setoid.symm h)⟩
  rw [hfib]
  exact hCompact x

/-- Engelking 4.2.13. Let `X` be a separable metrizable space and `E` a closed equivalence
relation on `X` all of whose equivalence classes are compact. Then the quotient space `X/E`
is metrizable. -/
theorem isMetrizable_quotient_of_isClosedEquivalence_of_compact_classes {X : Type u}
    [TopologicalSpace X] (hX : IsMetrizable X) (hSep : Separable X)
    (E : Setoid X) (hE : IsClosedEquivalence E)
    (hCompact : ∀ x : X, IsCompact {y : X | E x y}) :
    IsMetrizable (Quotient E) := by
  -- `X` is metrizable, hence Hausdorff, and separable and metrizable, hence second countable
  have hMet : TopologicalSpace.MetrizableSpace X := isMetrizable_iff_metrizableSpace.1 hX
  have hT2X : T2Space X := inferInstance
  have hSepX : TopologicalSpace.SeparableSpace X := separable_iff.1 hSep
  have hSCX : SecondCountableTopology X := by
    let := TopologicalSpace.pseudoMetrizableSpaceUniformity X
    have := TopologicalSpace.pseudoMetrizableSpaceUniformity_countably_generated X
    have := hSepX
    exact UniformSpace.secondCountable_of_separable X
  -- the natural mapping is perfect, hence surjective and continuous
  have hP : IsPerfectMapping (Quotient.mk E) := isPerfectMapping_quotient_mk E hE hCompact
  have hs : Function.Surjective (Quotient.mk E) := Quotient.mk_surjective
  have hc : Continuous (Quotient.mk E) := continuous_quotient_mk'
  -- the quotient is Hausdorff and regular (3.7.20, the cases `i = 2` and `i = 3`)
  have hT2Y : T2Space (Quotient E) :=
    t2Space_isInvariantOf_perfectMapping X (Quotient E) (Quotient.mk E) hP hc hs hT2X
  have hRegX : IsRegularSpace X := isRegularSpace_iff.2 ⟨inferInstance, inferInstance⟩
  have hRegY : IsRegularSpace (Quotient E) :=
    t3Space_isInvariantOf_perfectMapping X (Quotient E) (Quotient.mk E) hP hc hs hRegX
  -- the quotient is second countable: its weight is at most the weight of `X` (3.7.19)
  have hWY : weight (Quotient E) ≤ weight X :=
    weight_le_weight_of_isPerfectMapping_surjective hP hs
  have hXsc : SecondCountable X := secondCountable_iff.2 hSCX
  have hYsc : SecondCountable (Quotient E) := le_trans hWY hXsc
  have : SecondCountableTopology (Quotient E) := secondCountable_iff.1 hYsc
  have hT3Y : T3Space (Quotient E) := isRegularSpace_iff_t3Space.1 hRegY
  have : T3Space (Quotient E) := hT3Y
  -- a regular second countable space is metrizable (Urysohn's metrization theorem)
  exact isMetrizable_iff_metrizableSpace.2 inferInstance

end Engelking

end I4_2_13

section I4_2_15

open Set Topology
namespace Engelking

universe u

/-- A bounded set of a metric space has a uniform bound on the distances between its points. -/
private lemma exists_bound_of_isBoundedSet_I4_2_15 {Y : Type u} {ρ : Y → Y → ℝ} {A : Set Y}
    (h : IsBoundedSet ρ A) : ∃ M : ℝ, ∀ a ∈ A, ∀ b ∈ A, ρ a b ≤ M := by
  have hlt : diam ρ A < ⊤ := h
  refine ⟨(diam ρ A).toReal, fun a ha b hb => ?_⟩
  have h1 : ENNReal.ofReal (ρ a b) ≤ diam ρ A := by
    unfold diam
    exact le_iSup₂_of_le a ha (le_iSup₂_of_le b hb le_rfl)
  exact (ENNReal.ofReal_le_iff_le_toReal hlt.ne).1 h1

/-- A supremum of real numbers bounded by a nonnegative `a` is at most `a`. -/
private lemma iSup_le_of_le_nonneg {ι : Type*} (f : ι → ℝ) {a : ℝ} (h : ∀ i, f i ≤ a)
    (ha : 0 ≤ a) : ⨆ i, f i ≤ a := by
  rcases isEmpty_or_nonempty ι with hι | hι
  · rw [Real.iSup_of_isEmpty]
    exact ha
  · exact ciSup_le h

/-- For bounded `f, g : X → (Y, ρ)` the family `x ↦ ρ(f x, g x)` is bounded above. -/
private lemma bddAbove_dist_range {X Y : Type u} {ρ : Y → Y → ℝ} (hP : IsPseudometric ρ)
    {f g : X → Y} (hf : IsBoundedSet ρ (range f)) (hg : IsBoundedSet ρ (range g)) :
    BddAbove (range fun x => ρ (f x) (g x)) := by
  obtain ⟨-, -, -, htri⟩ := hP
  obtain ⟨Mf, hMf⟩ := exists_bound_of_isBoundedSet_I4_2_15 hf
  obtain ⟨Mg, hMg⟩ := exists_bound_of_isBoundedSet_I4_2_15 hg
  rcases isEmpty_or_nonempty X with hX | ⟨⟨x'⟩⟩
  · exact ⟨0, by rintro _ ⟨x, -⟩; exact isEmptyElim x⟩
  · refine ⟨Mf + ρ (f x') (g x') + Mg, ?_⟩
    rintro _ ⟨x, rfl⟩
    have h1 := hMf (f x) ⟨x, rfl⟩ (f x') ⟨x', rfl⟩
    have h2 := hMg (g x') ⟨x', rfl⟩ (g x) ⟨x, rfl⟩
    have h3 := htri (f x) (f x') (g x)
    have h4 := htri (f x') (g x') (g x)
    linarith

/-- The sup distance dominates each pointwise distance. -/
private lemma dist_le_supMetric {X Y : Type u} [TopologicalSpace X] [TopologicalSpace Y]
    {ρ : Y → Y → ℝ} (hP : IsPseudometric ρ) {f g : X → Y} (hf : IsBoundedSet ρ (range f))
    (hg : IsBoundedSet ρ (range g)) (x : X) : ρ (f x) (g x) ≤ supMetric ρ f g := by
  unfold supMetric
  exact le_ciSup (bddAbove_dist_range hP hf hg) x

/-- The sup distance is nonnegative. -/
private lemma supMetric_nonneg' {X Y : Type u} [TopologicalSpace X] [TopologicalSpace Y]
    {ρ : Y → Y → ℝ} (hP : IsPseudometric ρ) (f g : X → Y) : 0 ≤ supMetric ρ f g := by
  unfold supMetric
  exact Real.iSup_nonneg fun x => (hP.2.1 _ _)

/-- The sup distance satisfies the triangle inequality on bounded mappings. -/
private lemma supMetric_triangle {X Y : Type u} [TopologicalSpace X] [TopologicalSpace Y]
    {ρ : Y → Y → ℝ} (hP : IsPseudometric ρ) {f g h : X → Y} (hf : IsBoundedSet ρ (range f))
    (hg : IsBoundedSet ρ (range g)) (hh : IsBoundedSet ρ (range h)) :
    supMetric ρ f h ≤ supMetric ρ f g + supMetric ρ g h := by
  have htri := hP.2.2.2
  show (⨆ x, ρ (f x) (h x)) ≤ supMetric ρ f g + supMetric ρ g h
  refine iSup_le_of_le_nonneg _ (fun x => ?_)
    (add_nonneg (supMetric_nonneg' hP f g) (supMetric_nonneg' hP g h))
  have h1 := dist_le_supMetric hP hf hg x
  have h2 := dist_le_supMetric hP hg hh x
  have h3 := htri (f x) (g x) (h x)
  linarith

/-- Open balls of the metric `ρ` on `Y` are open for the topology of `Y`. -/
private lemma isOpen_ball_of_metric {Y : Type u} [TopologicalSpace Y] {ρ : Y → Y → ℝ}
    (hP : IsPseudometric ρ) (hopen : metricTopology ρ = ‹TopologicalSpace Y›) (y0 : Y) (s : ℝ) :
    IsOpen {z : Y | ρ y0 z < s} := by
  obtain ⟨-, -, -, htri⟩ := hP
  have hm : IsOpen[metricTopology ρ] {z : Y | ρ y0 z < s} := by
    refine isOpen_metricTopology_iff.2 ?_
    intro z hz
    refine ⟨s - ρ y0 z, by simp only [Set.mem_ofPred_eq] at hz; linarith, fun w hw => ?_⟩
    simp only [Set.mem_ofPred_eq] at hz hw ⊢
    linarith [htri y0 z w]
  rw [hopen] at hm
  exact hm

/-- The open balls of the sup distance are open in the topology `supTopology`. -/
private lemma isOpen_supBall {X Y : Type u} [TopologicalSpace X] [TopologicalSpace Y]
    {ρ : Y → Y → ℝ} (hP : IsPseudometric ρ)
    (hbd : ∀ f : C(X, Y), IsBoundedSet ρ (range (f : X → Y))) (f0 : C(X, Y)) (s : ℝ) :
    IsOpen[supTopology (X := X) (Y := Y) ρ]
      {g : C(X, Y) | supMetric ρ (f0 : X → Y) (g : X → Y) < s} := by
  unfold supTopology
  refine isOpen_metricTopology_iff.2 ?_
  intro g hg
  simp only [Set.mem_ofPred_eq] at hg
  refine ⟨s - supMetric ρ (f0 : X → Y) (g : X → Y), by linarith, fun h hh => ?_⟩
  simp only [Set.mem_ofPred_eq] at hh ⊢
  have htri := supMetric_triangle hP (hbd f0) (hbd g) (hbd h)
  linarith

/-- Engelking 4.2.15. Let `(Y, ρ)` be a metric space, so `ρ` is a metric inducing the topology of `Y`
(`IsMetricOn ρ`). If every bounded continuous mapping of `X` into `(Y, ρ)` is bounded, so that
`B(X,(Y,ρ)) = Y^X`, then the topology on `Y^X` induced by the sup metric `ρ̂` is admissible. -/
theorem isAdmissibleTopology_supTopology {X Y : Type u} [TopologicalSpace X] [TopologicalSpace Y]
    (ρ : Y → Y → ℝ) (hρ : IsMetricOn ρ) (hB : boundedContinuousMaps (X := X) (Y := Y) ρ = Set.univ) :
    IsAdmissibleTopology (supTopology (X := X) (Y := Y) ρ) := by
  obtain ⟨⟨hP, -⟩, hopen⟩ := hρ
  let : TopologicalSpace C(X, Y) := supTopology (X := X) (Y := Y) ρ
  have hbd : ∀ f : C(X, Y), IsBoundedSet ρ (range (f : X → Y)) := by
    intro f
    have hf : f ∈ boundedContinuousMaps (X := X) (Y := Y) ρ := by
      rw [hB]
      exact mem_univ f
    exact hf
  refine (isAdmissibleTopology_iff_continuous_evaluationMap
    (supTopology (X := X) (Y := Y) ρ)).2 ?_
  refine continuous_def.2 fun V hV => ?_
  rw [isOpen_iff_forall_mem_open]
  rintro ⟨f0, x0⟩ hfx
  have hVm : IsOpen[metricTopology ρ] V := by
    rw [hopen]
    exact hV
  obtain ⟨r, hr, hball⟩ := isOpen_metricTopology_iff.1 hVm (f0 x0) hfx
  have hW : IsOpen ((f0 : X → Y) ⁻¹' {z : Y | ρ (f0 x0) z < r / 2}) :=
    f0.continuous.isOpen_preimage _ (isOpen_ball_of_metric hP hopen (f0 x0) (r / 2))
  refine ⟨{g : C(X, Y) | supMetric ρ (f0 : X → Y) (g : X → Y) < r / 2} ×ˢ
    ((f0 : X → Y) ⁻¹' {z : Y | ρ (f0 x0) z < r / 2}), ?_,
    (isOpen_supBall hP hbd f0 (r / 2)).prod hW, ?_⟩
  · rintro ⟨g, x⟩ ⟨hg, hx⟩
    have hg' : supMetric ρ (f0 : X → Y) (g : X → Y) < r / 2 := hg
    have hx' : ρ (f0 x0) (f0 x) < r / 2 := hx
    show g x ∈ V
    apply hball
    have h1 : ρ (f0 x) (g x) ≤ supMetric ρ (f0 : X → Y) (g : X → Y) :=
      dist_le_supMetric hP (hbd f0) (hbd g) x
    have h2 := (hP.2.2.2 : ∀ a b c : Y, ρ a c ≤ ρ a b + ρ b c) (f0 x0) (f0 x) (g x)
    linarith
  · have hff : supMetric ρ (f0 : X → Y) (f0 : X → Y) ≤ 0 := by
      unfold supMetric
      exact iSup_le_of_le_nonneg _ (fun x => (hP.1 _).le) le_rfl
    refine ⟨lt_of_le_of_lt hff (half_pos hr), ?_⟩
    show ρ (f0 x0) (f0 x0) < r / 2
    rw [hP.1]
    exact half_pos hr

end Engelking

end I4_2_15

section I4_2_16

open Set Topology
namespace Engelking

universe u

/-- Engelking 4.2.16. Let `X` be any topological space and `(Y, ρ)` a metric space whose metric
induces the topology of `Y`. If every continuous mapping of `X` into `(Y, ρ)` is bounded,
so that `B(X,(Y,ρ)) = Y^X`, then the topology on `Y^X` induced by the sup metric `ρ̂` is finer than
the compact-open topology. -/
theorem supTopology_le_compactOpen {X Y : Type u} [TopologicalSpace X] [TopologicalSpace Y]
    (ρ : Y → Y → ℝ) (hρ : IsMetricOn ρ)
    (hB : boundedContinuousMaps (X := X) (Y := Y) ρ = Set.univ) :
    supTopology (X := X) (Y := Y) ρ ≤ (ContinuousMap.compactOpen : TopologicalSpace C(X, Y)) := by
  -- The sup topology is admissible by 4.2.15, and the compact-open topology is proper by 3.4.1.
  -- By 2.6.12(iii), an admissible topology is finer than any proper one.
  exact finer_iff_le.1
    (finer_of_isProperTopology_of_isAdmissibleTopology (isProperTopology_compactOpen X Y)
      (isAdmissibleTopology_supTopology ρ hρ hB))

end Engelking

end I4_2_16

section I4_2_18

open Set Topology
namespace Engelking

universe u

/-! Helpers. For a compact `X` and a metric space `Y`, the sup metric on `C(X, Y)` is the
metric of Mathlib's `ContinuousMap` metric instance, so its topology is the compact-open topology.
Separability then follows from second countability of `X` and `Y`. -/

/-- For a compact `X` and a metric space `Y`, the topology induced by the sup distance on `C(X, Y)`
is the compact-open topology. -/
private lemma metricTopology_supMetric_eq_compactOpen {X Y : Type u} [TopologicalSpace X]
    [CompactSpace X] [MetricSpace Y] :
    metricTopology (fun f g : C(X, Y) => supMetric (dist : Y → Y → ℝ) (f : X → Y) (g : X → Y)) =
      ContinuousMap.compactOpen := by
  have hd : (fun f g : C(X, Y) => supMetric (dist : Y → Y → ℝ) (f : X → Y) (g : X → Y)) =
      fun f g : C(X, Y) => dist f g := by
    funext f g
    unfold supMetric
    exact ContinuousMap.dist_eq_iSup.symm
  rw [hd]
  exact metricTopology_dist

/-- Engelking 4.2.18. For a compact metrizable space `X` and a separable metric space `(Y, ρ)`,
the space `Y^X` (the continuous maps `X → Y`) with the topology induced by the sup metric `ρ̂`
is separable. -/
theorem separable_supTopology_of_isCompact_isMetrizable {X Y : Type u}
    [TopologicalSpace X] [TopologicalSpace Y]
    (hX : IsCompactSpace X) (hXm : IsMetrizable X)
    (ρ : Y → Y → ℝ) (hρ : IsMetricOn ρ) (hY : Separable Y) :
    @Separable C(X, Y) (supTopology (X := X) (Y := Y) ρ) := by
  have : CompactSpace X := (isCompactSpace_iff.1 hX).2
  -- the topology of `Y` is the one induced by the metric `ρ`
  have H : ‹TopologicalSpace Y› = (hρ.1.toMetricSpace).toUniformSpace.toTopologicalSpace :=
    ((IsMetric.toMetricSpace_topology hρ.1).trans hρ.2).symm
  let M : MetricSpace Y := (hρ.1.toMetricSpace).replaceTopology H
  have key : supTopology (X := X) (Y := Y) ρ = (ContinuousMap.compactOpen : TopologicalSpace C(X, Y)) :=
    @metricTopology_supMetric_eq_compactOpen X Y _ _ M
  rw [key]
  have : TopologicalSpace.SeparableSpace Y := separable_iff.1 hY
  have : TopologicalSpace.MetrizableSpace Y := (isMetrizable_iff_metrizableSpace).1 ⟨ρ, hρ⟩
  have : TopologicalSpace.MetrizableSpace X := (isMetrizable_iff_metrizableSpace).1 hXm
  have : SecondCountableTopology Y := inferInstance
  have : SecondCountableTopology X := inferInstance
  exact separable_iff.2 inferInstance

end Engelking

end I4_2_18

section I4_2_7

open Set Topology
namespace Engelking

universe u

/-- Engelking 4.2.7. In a Cartesian product of metrizable spaces, a sequence of points converges
to a point if and only if each coordinate sequence converges to the corresponding coordinate
of that point. -/
theorem tendsto_pi_nat_iff_of_metrizable {X : ℕ → Type u} [∀ i, TopologicalSpace (X i)]
    (hX : ∀ i, IsMetrizable (X i)) (x : ℕ → ∀ i, X i) (y : ∀ i, X i) :
    Filter.Tendsto x Filter.atTop (𝓝 y) ↔
      ∀ i, Filter.Tendsto (fun k => x k i) Filter.atTop (𝓝 (y i)) := by
  -- The metrizability hypotheses are not needed for this direct argument: the topology is the
  -- Tychonoff topology, in which convergence is coordinatewise (Mathlib's `tendsto_pi_nhds`).
  have _h := hX
  exact tendsto_pi_nhds

end Engelking

end I4_2_7

section I4_2_8

open Set Topology
namespace Engelking

universe u

/-- A continuous embedding cannot increase the weight: pulling back a base of the target along
the embedding gives a base of the source. -/
private theorem weight_le_of_isEmbedding' {X Y : Type u} [TopologicalSpace X] [TopologicalSpace Y]
    {f : X → Y} (hf : Topology.IsEmbedding f) : weight X ≤ weight Y := by
  obtain ⟨B, hB, hcard⟩ := exists_isBase_mk_eq_weight (X := Y)
  have hB' : IsBase ((fun U : Set Y => f ⁻¹' U) '' B) := by
    refine ⟨?_, ?_⟩
    · rintro _ ⟨U, hU, rfl⟩
      exact (hB.1 U hU).preimage hf.continuous
    · intro V hV hne
      obtain ⟨W, hW, rfl⟩ := (hf.isInducing.isOpen_iff).1 hV
      have hWne : W.Nonempty := by
        obtain ⟨x, hx⟩ := hne
        exact ⟨f x, hx⟩
      obtain ⟨A, hAB, hA⟩ := hB.2 W hW hWne
      refine ⟨(fun U : Set Y => f ⁻¹' U) '' A, ?_, ?_⟩
      · rintro _ ⟨U, hU, rfl⟩
        exact ⟨U, hAB hU, rfl⟩
      · rw [hA]
        ext x
        simp
  calc weight X ≤ Cardinal.mk ((fun U : Set Y => f ⁻¹' U) '' B) := weight_le_mk hB'
    _ ≤ Cardinal.mk B := Cardinal.mk_image_le
    _ = weight Y := hcard

/-- The Tychonoff cube `I^{ℵ₀}` (in the universe `u` of the space under study) is metrizable.
It is a countable product of metrizable spaces; this is the content of 4.2.3 in this universe. -/
private theorem isMetrizable_tychonoffCube_aleph0 :
    IsMetrizable (TychonoffCube.{u} Cardinal.aleph0) := by
  rw [isMetrizable_iff_metrizableSpace]
  have : Countable (Cardinal.aleph0.{u}).out :=
    Cardinal.mk_le_aleph0_iff.1 (Cardinal.mk_out _).le
  infer_instance

/-- Engelking 4.2.8. A compact space (Engelking's sense, which includes the Hausdorff axiom) is
metrizable if and only if it is second-countable. -/
theorem isMetrizable_iff_secondCountable_of_isCompactSpace {X : Type u} [TopologicalSpace X]
    (hX : IsCompactSpace X) :
    IsMetrizable X ↔ SecondCountable X := by
  obtain ⟨hT2, hCpt⟩ := hX
  have := hT2
  have := hCpt
  constructor
  · intro hM
    -- Compact metrizable spaces are Lindelöf, hence second-countable by 4.1.16.
    exact (secondCountable_iff_isLindelofSpace_of_isMetrizable hM).2
      (isLindelofSpace_iff_mathlib.2 ⟨inferInstance, inferInstance⟩)
  · intro hS
    -- A compact Hausdorff space is Tychonoff.
    have hTX : IsTychonoff X := isTychonoff_iff.2 ⟨inferInstance, inferInstance⟩
    set C : Type u := TychonoffCube.{u} Cardinal.aleph0 with hCdef
    have hC : IsTychonoffOfWeight Cardinal.aleph0 C :=
      ⟨isTychonoff_tychonoffCube Cardinal.aleph0 le_rfl, weight_tychonoffCube Cardinal.aleph0 le_rfl⟩
    have hCw : weight C = Cardinal.aleph0 := weight_tychonoffCube Cardinal.aleph0 le_rfl
    have hCsec : SecondCountableTopology C := secondCountable_iff.1 (le_of_eq hCw)
    have hCmetr : TopologicalSpace.MetrizableSpace C := isMetrizable_iff_metrizableSpace.1 isMetrizable_tychonoffCube_aleph0
    have hSX : SecondCountableTopology X := secondCountable_iff.1 hS
    -- The product `X × I^{ℵ₀}` is Tychonoff and second-countable of weight exactly `ℵ₀`.
    have hYT : IsTychonoff (X × C) := isTychonoff_iff.2 ⟨inferInstance, inferInstance⟩
    have hYsec : SecondCountable (X × C) := secondCountable_iff.2 inferInstance
    rcases isEmpty_or_nonempty X with hE | hne
    · have := hE
      exact isMetrizable_iff_metrizableSpace.2 inferInstance
    · obtain ⟨x0⟩ := hne
      have hle : weight C ≤ weight (X × C) :=
        weight_le_of_isEmbedding' (Function.LeftInverse.isEmbedding (f := Prod.snd)
          (g := fun y : C => (x0, y)) (fun _ => rfl) continuous_snd (by fun_prop))
      have hYw : weight (X × C) = Cardinal.aleph0 := by
        rw [hCw] at hle
        exact le_antisymm hYsec hle
      -- By 2.3.23, `X × I^{ℵ₀}` embeds in `I^{ℵ₀}`.
      obtain ⟨e, he⟩ := isEmbeddableIn_tychonoffCube Cardinal.aleph0 le_rfl (X × C) ⟨hYT, hYw⟩
      -- Restricting to the slice `X × {c₀}` embeds `X` in `I^{ℵ₀}`.
      let c0 : C := fun _ => 0
      have hslice : Topology.IsEmbedding (fun x : X => (x, c0)) :=
        Function.LeftInverse.isEmbedding (f := Prod.fst) (g := fun x : X => (x, c0))
          (fun _ => rfl) continuous_fst (by fun_prop)
      have hemb : Topology.IsEmbedding (fun x : X => e (x, c0)) := he.comp hslice
      -- A subspace of a metrizable space is metrizable.
      exact isMetrizable_iff_metrizableSpace.2 hemb.metrizableSpace

end Engelking

end I4_2_8

section I4_3_12

open Set Topology Filter
namespace Engelking

universe u

/-- The weights `(1/2)^(i+1)` of the product metric are summable. -/
private theorem summable_half_pow_succ : Summable (fun i : ℕ => (1 / 2 : ℝ) ^ (i + 1)) :=
  (summable_geometric_two.mul_right (1 / 2 : ℝ)).congr (fun i => by ring)

/-- A metric bounded by `1` takes values `≤ 1`. -/
private theorem le_one_of_isBoundedByReal {X : Type u} {ρ : X → X → ℝ} (h : IsBoundedByReal ρ 1)
    (x y : X) : ρ x y ≤ 1 := by
  have h1 : ENNReal.ofReal (ρ x y) ≤ diam ρ univ :=
    le_iSup₂_of_le x (mem_univ x) (le_iSup₂_of_le y (mem_univ y) le_rfl)
  have h2 : ENNReal.ofReal (ρ x y) < ENNReal.ofReal 1 := lt_of_le_of_lt h1 h
  exact ((ENNReal.ofReal_lt_ofReal_iff one_pos).mp h2).le

/-- The diagonal of a metric vanishes. -/
private theorem self_eq_zero_of_isMetric {X : Type u} {ρ : X → X → ℝ} (h : IsMetric ρ) (x : X) :
    ρ x x = 0 := by
  obtain ⟨⟨h1, -, -, -⟩, -⟩ := h
  exact h1 x

/-- A metric is nonnegative. -/
private theorem nonneg_of_isMetric {X : Type u} {ρ : X → X → ℝ} (h : IsMetric ρ) (x y : X) :
    0 ≤ ρ x y := by
  obtain ⟨⟨-, h2, -, -⟩, -⟩ := h
  exact h2 x y

/-- Every summand of the product metric formula is bounded by the corresponding weight. -/
private theorem term_le_weight {X : ℕ → Type u} {ρ : ∀ i, X i → X i → ℝ}
    (hbd : ∀ i, IsBoundedByReal (ρ i) 1) (i : ℕ) (x y : X i) :
    (1 / 2 : ℝ) ^ (i + 1) * ρ i x y ≤ (1 / 2 : ℝ) ^ (i + 1) :=
  mul_le_of_le_one_right (by positivity) (le_one_of_isBoundedByReal (hbd i) x y)

/-- The series defining the product metric converges. -/
private theorem summable_productTerms {X : ℕ → Type u} {ρ : ∀ i, X i → X i → ℝ}
    (hρ : ∀ i, IsMetric (ρ i)) (hbd : ∀ i, IsBoundedByReal (ρ i) 1) (x y : ∀ i, X i) :
    Summable (fun i : ℕ => (1 / 2 : ℝ) ^ (i + 1) * ρ i (x i) (y i)) :=
  Summable.of_nonneg_of_le
    (fun i => mul_nonneg (by positivity) (nonneg_of_isMetric (hρ i) _ _))
    (fun i => term_le_weight hbd i (x i) (y i)) summable_half_pow_succ

/-- A single weighted coordinate distance is at most the product distance. -/
private theorem weighted_coord_le_productMetric {X : ℕ → Type u} {ρ : ∀ i, X i → X i → ℝ}
    (hρ : ∀ i, IsMetric (ρ i)) (hbd : ∀ i, IsBoundedByReal (ρ i) 1) (x y : ∀ i, X i) (i : ℕ) :
    (1 / 2 : ℝ) ^ (i + 1) * ρ i (x i) (y i) ≤ productMetric ρ x y := by
  unfold productMetric
  exact (summable_productTerms hρ hbd x y).le_tsum i
    (fun j _ => mul_nonneg (by positivity) (nonneg_of_isMetric (hρ j) _ _))

/-- Engelking 4.3.12. Let `(X i, ρ i)` be a sequence of nonempty metric spaces whose metrics are bounded by `1`.
The product `∏ X i`, with the metric `productMetric ρ` of formula (2), is complete if and only if every
`(X i, ρ i)` is complete. -/
theorem isCompleteMetric_productMetric_iff {X : ℕ → Type u}
    (hne : ∀ i, Nonempty (X i))
    (ρ : ∀ i, X i → X i → ℝ)
    (hρ : ∀ i, IsMetric (ρ i))
    (hbd : ∀ i, IsBoundedByReal (ρ i) 1) :
    IsCompleteMetric (productMetric ρ) ↔ ∀ i, IsCompleteMetric (ρ i) := by
  constructor
  · -- Necessity: embed a Cauchy sequence of `X j` into the product by padding with fixed points.
    intro hcomp j s hs
    let a : ∀ i, X i := fun i => (hne i).some
    let t : ℕ → ∀ i, X i := fun n => Function.update a j (s n)
    have ht_self : ∀ n k, productMetric ρ (t n) (t k) = (1 / 2 : ℝ) ^ (j + 1) * ρ j (s n) (s k) := by
      intro n k
      unfold productMetric
      rw [tsum_eq_single j]
      · simp only [t, Function.update_self]
      · intro i hi
        simp only [t, Function.update_of_ne hi, self_eq_zero_of_isMetric (hρ i), mul_zero]
    have hCauchy : IsCauchySeqMetric (productMetric ρ) t := by
      intro ε hε
      have hc : (0 : ℝ) < (1 / 2) ^ (j + 1) := by positivity
      obtain ⟨k, hk⟩ := hs (ε / (1 / 2) ^ (j + 1)) (div_pos hε hc)
      refine ⟨k, fun i hi => ?_⟩
      rw [ht_self]
      have h1 := mul_le_mul_of_nonneg_left (hk i hi) hc.le
      have h2 : (1 / 2 : ℝ) ^ (j + 1) * (ε / (1 / 2) ^ (j + 1)) = ε := by
        field_simp
      linarith
    obtain ⟨p, hp⟩ := hcomp t hCauchy
    have hp' : Tendsto (fun n => productMetric ρ p (t n)) atTop (𝓝 0) := hp
    refine ⟨p j, ?_⟩
    have hup : ∀ n, (1 / 2 : ℝ) ^ (j + 1) * ρ j (p j) (s n) ≤ productMetric ρ p (t n) := by
      intro n
      have h := weighted_coord_le_productMetric hρ hbd p (t n) j
      simpa only [t, Function.update_self] using h
    have hlim : Tendsto (fun n => (2 : ℝ) ^ (j + 1) * productMetric ρ p (t n)) atTop (𝓝 0) := by
      simpa using hp'.const_mul ((2 : ℝ) ^ (j + 1))
    refine tendsto_of_tendsto_of_tendsto_of_le_of_le tendsto_const_nhds hlim
      (fun n => nonneg_of_isMetric (hρ j) _ _) (fun n => ?_)
    have e : (2 : ℝ) ^ (j + 1) * ((1 / 2 : ℝ) ^ (j + 1) * ρ j (p j) (s n)) = ρ j (p j) (s n) := by
      rw [← mul_assoc, ← mul_pow]
      norm_num
    rw [← e]
    exact mul_le_mul_of_nonneg_left (hup n) (by positivity)
  · -- Sufficiency: coordinatewise limits give the limit in the product.
    intro hcomp s hs
    have hcoord : ∀ i, IsCauchySeqMetric (ρ i) (fun n => s n i) := by
      intro i ε hε
      have hδ : (0 : ℝ) < (1 / 2) ^ (i + 1) * ε := by positivity
      obtain ⟨K, hK⟩ := hs _ hδ
      refine ⟨K, fun n hn => ?_⟩
      have h1 := weighted_coord_le_productMetric hρ hbd (s n) (s K) i
      have h3 : (1 / 2 : ℝ) ^ (i + 1) * ρ i (s n i) (s K i) ≤ (1 / 2 : ℝ) ^ (i + 1) * ε :=
        le_trans h1 (hK n hn)
      exact le_of_mul_le_mul_left h3 (by positivity)
    choose L hL using fun i => hcomp i (fun n => s n i) (hcoord i)
    refine ⟨L, ?_⟩
    show Tendsto (fun n => productMetric ρ L (s n)) atTop (𝓝 0)
    unfold productMetric
    have key := tendsto_tsum_of_dominated_convergence
      (𝓕 := atTop) (f := fun n i => (1 / 2 : ℝ) ^ (i + 1) * ρ i (L i) (s n i))
      (g := fun _ => (0 : ℝ)) (bound := fun i => (1 / 2 : ℝ) ^ (i + 1))
      summable_half_pow_succ
      (fun i => by
        have h := (hL i : Tendsto (fun n => ρ i (L i) (s n i)) atTop (𝓝 0))
        simpa using h.const_mul ((1 / 2 : ℝ) ^ (i + 1)))
      (Eventually.of_forall fun n i => by
        rw [Real.norm_eq_abs, abs_of_nonneg (mul_nonneg (by positivity) (nonneg_of_isMetric (hρ i) _ _))]
        exact term_le_weight hbd i (L i) (s n i))
    simpa using key

end Engelking

end I4_3_12

section I4_3_19

open Set Topology
namespace Engelking

universe u

/-- Helper: density in a metric topology, read off from the metric. -/
private theorem i4319_dense_iff {X : Type u} {ρ : X → X → ℝ} (hρ : IsMetric ρ) (S : Set X) :
    @Dense X (metricTopology ρ) S ↔ ∀ x : X, ∀ ε : ℝ, 0 < ε → ∃ s ∈ S, ρ x s < ε := by
  let _m := hρ.toMetricSpace
  rw [← hρ.toMetricSpace_topology, Metric.dense_iff]
  constructor
  · intro h x ε hε
    obtain ⟨y, hy, hyS⟩ := h x ε hε
    have hxy : dist x y < ε := by
      rw [dist_comm]
      exact Metric.mem_ball.1 hy
    exact ⟨y, hyS, hxy⟩
  · intro h x r hr
    obtain ⟨s, hs, hlt⟩ := h x r hr
    refine ⟨s, Metric.mem_ball.2 ?_, hs⟩
    rw [dist_comm]
    exact hlt

/-- Helper: a metric topology is `T1`. -/
private theorem i4319_t1 {Z : Type u} {σ : Z → Z → ℝ} (hσ : IsMetric σ) :
    @T1Space Z (metricTopology σ) := by
  let _m := hσ.toMetricSpace
  rw [← hσ.toMetricSpace_topology]
  infer_instance

/-- Helper: a finite dense set in a `T1` space is the whole space. -/
private theorem i4319_eq_univ {Z : Type u} [TopologicalSpace Z] [T1Space Z] {E : Set Z}
    (hE : E.Finite) (hd : Dense E) : E = univ :=
  hE.isClosed.closure_eq.symm.trans hd.closure_eq

/-- Helper: in a metrizable space, weight is at most `m` iff there is a dense set of cardinality at most `m`
(Engelking 4.1.15, the equivalence of (i) and (vii)). -/
private theorem i4319_weight_le {X : Type u} [TopologicalSpace X] (hX : IsMetrizable X)
    (m : Cardinal.{u}) :
    weight X ≤ m ↔ ∃ D : Set X, Dense D ∧ Cardinal.mk D ≤ m := by
  rw [weight_le_iff]
  exact (isMetrizable_tfae_card_le hX m).out 1 7

/-- Helper: the image of a dense set under an isometry into a space where the image of the isometry is dense
is dense. -/
private theorem i4319_dense_image {X Z : Type u} {ρ : X → X → ℝ} {σ : Z → Z → ℝ}
    (hρ : IsMetric ρ) (hσ : IsMetric σ) (f : X → Z) (hf : IsIsometryWrt ρ σ f)
    (hd : @Dense Z (metricTopology σ) (Set.range f)) (D : Set X)
    (hDd : @Dense X (metricTopology ρ) D) :
    @Dense Z (metricTopology σ) (f '' D) := by
  rw [i4319_dense_iff hσ] at hd ⊢
  rw [i4319_dense_iff hρ] at hDd
  intro z ε hε
  obtain ⟨_, ⟨x, rfl⟩, hx⟩ := hd z (ε / 2) (by linarith)
  obtain ⟨d, hdD, hxd⟩ := hDd x (ε / 2) (by linarith)
  refine ⟨f d, ⟨d, hdD, rfl⟩, ?_⟩
  have h1 := hσ.1.2.2.2 z (f x) (f d)
  rw [hf x d] at h1
  linarith

/-- Helper: from a dense set of cardinality at most `m` in the completion, one gets a dense set of the same
bound in the original space (infinite `m` by approximating, finite `m` because then the completion is finite). -/
private theorem i4319_dense_preimage {X Z : Type u} {ρ : X → X → ℝ} {σ : Z → Z → ℝ}
    (hρ : IsMetric ρ) (hσ : IsMetric σ) (f : X → Z) (hf : IsIsometryWrt ρ σ f)
    (hd : @Dense Z (metricTopology σ) (Set.range f)) (m : Cardinal.{u}) (E : Set Z)
    (hEd : @Dense Z (metricTopology σ) E) (hEm : Cardinal.mk E ≤ m) :
    ∃ D : Set X, @Dense X (metricTopology ρ) D ∧ Cardinal.mk D ≤ m := by
  have hinj : Function.Injective f := by
    intro x y h
    apply hρ.2 x y
    have h1 := hf x y
    rw [h, hσ.1.1 (f y)] at h1
    exact h1.symm
  by_cases hm : Cardinal.aleph0 ≤ m
  · rw [i4319_dense_iff hσ] at hEd hd
    have hex : ∀ (e : E) (n : ℕ), ∃ x : X, σ (e : Z) (f x) < 1 / ((n : ℝ) + 1) := by
      intro e n
      obtain ⟨_, ⟨x, rfl⟩, hx⟩ := hd (e : Z) (1 / ((n : ℝ) + 1)) (by positivity)
      exact ⟨x, hx⟩
    choose g hg using hex
    refine ⟨Set.range (fun p : E × ℕ => g p.1 p.2), ?_, ?_⟩
    · rw [i4319_dense_iff hρ]
      intro x0 ε hε
      obtain ⟨e, he, hel⟩ := hEd (f x0) (ε / 3) (by linarith)
      obtain ⟨n, hn⟩ := exists_nat_one_div_lt (show 0 < ε / 3 by linarith)
      refine ⟨g ⟨e, he⟩ n, ⟨(⟨e, he⟩, n), rfl⟩, ?_⟩
      have h1 := hσ.1.2.2.2 (f x0) e (f (g ⟨e, he⟩ n))
      rw [hf x0 (g ⟨e, he⟩ n)] at h1
      have h2 : σ e (f (g ⟨e, he⟩ n)) < 1 / ((n : ℝ) + 1) := hg ⟨e, he⟩ n
      linarith
    · have hp : Cardinal.mk (E × ℕ) = Cardinal.mk E * Cardinal.aleph0 := by
        rw [Cardinal.mk_prod, Cardinal.mk_nat, Cardinal.lift_aleph0, Cardinal.lift_uzero]
      calc Cardinal.mk (Set.range (fun p : E × ℕ => g p.1 p.2))
          ≤ Cardinal.mk (E × ℕ) := Cardinal.mk_range_le
        _ ≤ m := by
          rw [hp]
          exact (Cardinal.mul_le_max _ _).trans (max_le (max_le hEm hm) hm)
  · rw [not_le] at hm
    have hEf : E.Finite := Cardinal.lt_aleph0_iff_set_finite.1 (lt_of_le_of_lt hEm hm)
    have hEu : E = univ := @i4319_eq_univ Z (metricTopology σ) (i4319_t1 hσ) E hEf hEd
    refine ⟨univ, @dense_univ X (metricTopology ρ), ?_⟩
    rw [hEu, Cardinal.mk_univ] at hEm
    rw [Cardinal.mk_univ]
    exact (Cardinal.mk_le_of_injective hinj).trans hEm

/-- Engelking 4.3.19. Existence part: every metric space `(X, ρ)` has a completion, that is, a complete metric
space `(Z, σ)` containing a dense subspace isometric to `(X, ρ)`. -/
theorem exists_isCompletionOf_of_isMetric {X : Type u} (ρ : X → X → ℝ) (hρ : IsMetric ρ) :
    ∃ (Z : Type u) (σ : Z → Z → ℝ), IsCompletionOf ρ σ := by
  obtain ⟨Y, τ, hτ, hc, f, hf⟩ := exists_complete_metric_isometric_embedding ρ hρ
  let _m := hτ.toMetricSpace
  have hYc : CompleteSpace Y :=
    (@isCompleteMetric_dist_iff Y hτ.toMetricSpace.toPseudoMetricSpace).1 hc
  have hcl : IsClosed (closure (range f)) := isClosed_closure
  have : CompleteSpace ↥(closure (range f)) := hcl.completeSpace_coe
  have hσ' : IsMetric (dist : ↥(closure (range f)) → ↥(closure (range f)) → ℝ) := isMetric_dist
  refine ⟨↥(closure (range f)), dist, ?_⟩
  unfold IsCompletionOf
  refine ⟨hσ', ?_, fun x => ⟨f x, subset_closure ⟨x, rfl⟩⟩, ?_, ?_⟩
  · exact (isCompleteMetric_dist_iff).2 inferInstance
  · intro x y
    exact hf x y
  · rw [i4319_dense_iff hσ']
    intro z ε hε
    obtain ⟨_, ⟨x, rfl⟩, hb⟩ := Metric.mem_closure_iff.1 z.2 ε hε
    refine ⟨⟨f x, subset_closure ⟨x, rfl⟩⟩, ⟨x, rfl⟩, ?_⟩
    rw [Subtype.dist_eq]
    exact hb

/-- Engelking 4.3.19. Uniqueness part: any two completions of a metric space `(X, ρ)` are isometric to each
other. -/
theorem areIsometric_of_isCompletionOf {X : Type u} (ρ : X → X → ℝ) (hρ : IsMetric ρ)
    {Z₁ Z₂ : Type u} (σ₁ : Z₁ → Z₁ → ℝ) (σ₂ : Z₂ → Z₂ → ℝ)
    (h₁ : IsCompletionOf ρ σ₁) (h₂ : IsCompletionOf ρ σ₂) :
    AreIsometric σ₁ σ₂ := by
  obtain ⟨hσ₁, hc₁, f₁, hf₁, hd₁⟩ := h₁
  obtain ⟨hσ₂, hc₂, f₂, hf₂, hd₂⟩ := h₂
  have hinj₁ : Function.Injective f₁ := by
    intro x y h
    apply hρ.2 x y
    have h1 := hf₁ x y
    rw [h, hσ₁.1.1 (f₁ y)] at h1
    exact h1.symm
  have hinj₂ : Function.Injective f₂ := by
    intro x y h
    apply hρ.2 x y
    have h1 := hf₂ x y
    rw [h, hσ₂.1.1 (f₂ y)] at h1
    exact h1.symm
  let e₁ := Equiv.ofInjective f₁ hinj₁
  let e₂ := Equiv.ofInjective f₂ hinj₂
  let φ : Set.range f₁ ≃ Set.range f₂ := e₁.symm.trans e₂
  have hφ : ∀ a : Set.range f₁, ((φ a : Set.range f₂) : Z₂) = f₂ (e₁.symm a) := fun a => rfl
  have hfa : ∀ a : Set.range f₁, (a : Z₁) = f₁ (e₁.symm a) := by
    intro a
    have h2 : ((e₁ (e₁.symm a) : Set.range f₁) : Z₁) = (a : Z₁) :=
      congrArg Subtype.val (e₁.apply_symm_apply a)
    exact h2.symm
  have hiso : IsIsometryWrt (restrictMetric σ₁ (Set.range f₁))
      (restrictMetric σ₂ (Set.range f₂)) φ := by
    intro a b
    show σ₂ ((φ a : Set.range f₂) : Z₂) ((φ b : Set.range f₂) : Z₂) = σ₁ (a : Z₁) (b : Z₁)
    rw [hφ a, hφ b, hf₂, hfa a, hfa b, hf₁]
  obtain ⟨F, hFbij, hFiso, -⟩ := exists_isometry_extension_of_dense_isometry σ₁ σ₂ hσ₁ hσ₂ hc₁ hc₂
    (Set.range f₁) (Set.range f₂) hd₁ hd₂ φ φ.bijective hiso
  exact ⟨F, hFbij, hFiso⟩

/-- Engelking 4.3.19. Weight part: for a completion `(Z, σ)` of a metric space `(X, ρ)`, the weight of `Z` in the
metric topology of `σ` equals the weight of `X` in the metric topology of `ρ`. -/
theorem weight_isCompletionOf_eq {X Z : Type u} (ρ : X → X → ℝ) (hρ : IsMetric ρ)
    (σ : Z → Z → ℝ) (h : IsCompletionOf ρ σ) :
    @weight Z (metricTopology σ) = @weight X (metricTopology ρ) := by
  obtain ⟨hσ, -, f, hf, hd⟩ := h
  have hX : @IsMetrizable X (metricTopology ρ) := ⟨ρ, hρ, rfl⟩
  have hZ : @IsMetrizable Z (metricTopology σ) := ⟨σ, hσ, rfl⟩
  have key : ∀ m : Cardinal.{u},
      @weight Z (metricTopology σ) ≤ m ↔ @weight X (metricTopology ρ) ≤ m := by
    intro m
    rw [@i4319_weight_le Z (metricTopology σ) hZ m, @i4319_weight_le X (metricTopology ρ) hX m]
    constructor
    · rintro ⟨E, hE, hEm⟩
      exact i4319_dense_preimage hρ hσ f hf hd m E hE hEm
    · rintro ⟨D, hD, hDm⟩
      exact ⟨f '' D, i4319_dense_image hρ hσ f hf hd D hD, Cardinal.mk_image_le.trans hDm⟩
  exact le_antisymm ((key (@weight X (metricTopology ρ))).2 le_rfl)
    ((key (@weight Z (metricTopology σ))).1 le_rfl)

/-- Engelking 4.3.19. Total boundedness part: if a metric space `(X, ρ)` is totally bounded, then so is every
completion `(Z, σ)` of it. -/
theorem isTotallyBoundedMetric_of_isCompletionOf {X Z : Type u} (ρ : X → X → ℝ) (hρ : IsMetric ρ)
    (hb : IsTotallyBoundedMetric ρ) (σ : Z → Z → ℝ) (h : IsCompletionOf ρ σ) :
    IsTotallyBoundedMetric σ := by
  have _hρ := hρ
  obtain ⟨hσ, -, f, hf, hd⟩ := h
  rw [i4319_dense_iff hσ] at hd
  intro ε hε
  obtain ⟨B, hBf, hB⟩ := hb (ε / 2) (by linarith)
  refine ⟨f '' B, hBf.image f, ?_⟩
  intro z
  obtain ⟨_, ⟨x, rfl⟩, hx⟩ := hd z (ε / 2) (by linarith)
  obtain ⟨b, hbB, hxb⟩ := hB x
  refine ⟨f b, ⟨b, hbB, rfl⟩, ?_⟩
  have h1 := hσ.1.2.2.2 z (f x) (f b)
  rw [hf x b] at h1
  linarith

end Engelking

end I4_3_19

section I4_3_23

open Set Topology
namespace Engelking

universe u

/-- Engelking 4.3.23. A `G_δ`-subset of a completely metrizable space is completely metrizable
(with its subspace topology). -/
theorem isCompletelyMetrizableSpace_of_isGδ {X : Type u} [TopologicalSpace X]
    (hX : TopologicalSpace.IsCompletelyMetrizableSpace X) {M : Set X} (hM : IsGδ M) :
    TopologicalSpace.IsCompletelyMetrizableSpace M := by
  -- A completely metrizable space is metrizable in Engelking's sense (4.1 bridge).
  have hXm : IsMetrizable X := isMetrizable_iff_metrizableSpace.2 inferInstance
  -- Lemma 4.3.22: `M` is homeomorphic to a closed subspace `C` of `X × ℝ^ℕ₀`.
  obtain ⟨C, hC, ⟨e⟩⟩ := nonempty_homeomorph_closed_subspace_prod_RN0_of_isGδ hXm hM
  -- `ℝ^ℕ₀` is completely metrizable (a countable product of complete metric spaces, cf. 4.3.12),
  -- hence so is `X × ℝ^ℕ₀`.
  have : TopologicalSpace.IsCompletelyMetrizableSpace (X × (ℕ → ℝ)) := inferInstance
  -- A closed subspace of a completely metrizable space is completely metrizable (cf. 4.3.11).
  have : TopologicalSpace.IsCompletelyMetrizableSpace C := hC.isCompletelyMetrizableSpace
  -- Transport along the homeomorphism `M ≃ₜ C`.
  exact e.isClosedEmbedding.IsCompletelyMetrizableSpace

end Engelking

end I4_3_23

section I4_3_25

open Set Topology

namespace Engelking

universe u

/-- Auxiliary: a nonempty separable metric space embeds in `ℕ → ℝ` (product topology) by recording
its distances to a dense sequence. The coordinate `n` of the image of `y` is `dist y (u n)`. -/
private lemma i4325_isEmbedding_dist {Y : Type u} [MetricSpace Y] [Nonempty Y]
    [TopologicalSpace.SeparableSpace Y] :
    ∃ e : Y → (ℕ → ℝ), Topology.IsEmbedding e := by
  obtain ⟨u, hu⟩ := TopologicalSpace.exists_dense_seq Y
  have hcont : Continuous (fun y : Y => fun n : ℕ => dist y (u n)) :=
    continuous_pi fun n => continuous_id.dist continuous_const
  refine ⟨fun y n => dist y (u n), { eq_induced := ?_, injective := ?_ }⟩
  · refine le_antisymm hcont.le_induced ?_
    rw [TopologicalSpace.le_def]
    intro U hU
    rw [isOpen_induced_iff]
    -- The open set of sequences that record a point of `U` in one coordinate, with a margin.
    let S : Set (ℕ → ℝ) :=
      ⋃ (x : Y) (_ : x ∈ U) (n : ℕ) (ε : ℝ)
        (_ : 0 < ε ∧ Metric.ball x ε ⊆ U ∧ dist x (u n) < ε / 4),
        {z : ℕ → ℝ | |z n - dist x (u n)| < ε / 2}
    have hS : IsOpen S := by
      refine isOpen_iUnion fun x => isOpen_iUnion fun _ => isOpen_iUnion fun n =>
        isOpen_iUnion fun ε => isOpen_iUnion fun _ => ?_
      exact isOpen_lt (by fun_prop) continuous_const
    refine ⟨S, hS, ?_⟩
    ext y
    simp only [S, Set.mem_preimage, Set.mem_iUnion, Set.mem_ofPred_eq, exists_prop]
    constructor
    · rintro ⟨x, hxU, n, ε, ⟨hε, hball, hxn⟩, hy⟩
      apply hball
      rw [Metric.mem_ball]
      have hab := abs_lt.1 hy
      have htri := dist_triangle y (u n) x
      rw [dist_comm (u n) x] at htri
      linarith [hab.1, hab.2, htri, hxn]
    · intro hyU
      obtain ⟨ε, hε, hball⟩ := Metric.isOpen_iff.1 hU y hyU
      obtain ⟨n, hn⟩ := hu.exists_dist_lt y (div_pos hε (by norm_num : (0 : ℝ) < 4))
      exact ⟨y, hyU, n, ε, ⟨hε, hball, hn⟩, by rw [sub_self, abs_zero]; exact half_pos hε⟩
  · intro y z hyz
    by_contra hne
    have hpos : 0 < dist y z := dist_pos.2 hne
    obtain ⟨n, hn⟩ := hu.exists_dist_lt y (div_pos hpos (by norm_num : (0 : ℝ) < 3))
    have h1 : dist y (u n) = dist z (u n) := congrFun hyz n
    have htri := dist_triangle y (u n) z
    rw [dist_comm (u n) z] at htri
    linarith

/-- Auxiliary: every separable metrizable space embeds in `ℕ → ℝ` with the product topology. -/
private lemma i4325_exists_isEmbedding_RN0 {X : Type u} [TopologicalSpace X]
    (hsep : Separable X) (hmet : IsMetrizable X) :
    ∃ e : X → (ℕ → ℝ), Topology.IsEmbedding e := by
  have hM : TopologicalSpace.MetrizableSpace X := isMetrizable_iff_metrizableSpace.1 hmet
  have hS : TopologicalSpace.SeparableSpace X := separable_iff.1 hsep
  rcases isEmpty_or_nonempty X with hE | hNE
  · let f : X → (ℕ → ℝ) := fun x => isEmptyElim x
    exact ⟨f, Topology.IsEmbedding.of_subsingleton f⟩
  · let _ := TopologicalSpace.metrizableSpaceMetric X
    have : @TopologicalSpace.SeparableSpace X
        (TopologicalSpace.metrizableSpaceMetric X).toUniformSpace.toTopologicalSpace := hS
    have : Nonempty X := hNE
    exact i4325_isEmbedding_dist

/-- Engelking 4.3.25. For a separable metrizable space, complete metrizability implies that the
space embeds in the countable product `ℝ^ℕ₀` (here `ℕ → ℝ` with the product topology) as a closed
subspace. -/
theorem exists_isClosedEmbedding_real_pi_of_isCompletelyMetrizableSpace (X : Type u) [TopologicalSpace X]
    (hsep : Engelking.Separable X) (hmet : IsMetrizable X)
    (hcm : TopologicalSpace.IsCompletelyMetrizableSpace X) :
    ∃ e : X → (ℕ → ℝ), Topology.IsClosedEmbedding e := by
  -- Every separable metrizable space embeds in `ℝ^ℕ₀`; let `T` be the homeomorphism onto the image.
  obtain ⟨e, he⟩ := i4325_exists_isEmbedding_RN0 hsep hmet
  let T : X ≃ₜ Set.range e := he.toHomeomorph
  -- The image is completely metrizable, being homeomorphic to the completely metrizable `X`.
  have hA : TopologicalSpace.IsCompletelyMetrizableSpace (Set.range e) :=
    T.symm.isClosedEmbedding.IsCompletelyMetrizableSpace
  -- `ℝ^ℕ₀` is metrizable, so by 4.3.24 the image is a `G_δ` in it.
  have hYm : IsMetrizable (ℕ → ℝ) := isMetrizable_iff_metrizableSpace.2 inferInstance
  have hAG : IsGδ (Set.range e) :=
    isGδ_of_isCompletelyMetrizableSpace_subset (ℕ → ℝ) hYm (Set.range e) hA
  -- By 4.3.22 the image is homeomorphic to a closed subspace `C` of `ℝ^ℕ₀ × ℝ^ℕ₀`.
  obtain ⟨C, hC, ⟨ψ⟩⟩ := nonempty_homeomorph_closed_subspace_prod_RN0_of_isGδ hYm hAG
  -- `ℝ^ℕ₀ × ℝ^ℕ₀` is homeomorphic to `ℝ^ℕ₀`: split `ℕ ⊕ ℕ` into `ℕ` and reindex.
  let H : ((ℕ → ℝ) × (ℕ → ℝ)) ≃ₜ (ℕ → ℝ) :=
    Homeomorph.sumArrowHomeomorphProdArrow.symm.trans
      (Homeomorph.piCongrLeft (Y := fun _ : ℕ => ℝ) Equiv.natSumNatEquivNat)
  have h1 : Topology.IsClosedEmbedding
      (fun x : X => ((ψ (T x) : C) : (ℕ → ℝ) × (ℕ → ℝ))) :=
    hC.isClosedEmbedding_subtypeVal.comp (ψ.isClosedEmbedding.comp T.isClosedEmbedding)
  exact ⟨fun x => H ((ψ (T x) : C) : (ℕ → ℝ) × (ℕ → ℝ)), H.isClosedEmbedding.comp h1⟩

/-- Engelking 4.3.25. For a separable metrizable space, an embedding into the countable product
`ℝ^ℕ₀` (`ℕ → ℝ` with the product topology) whose image is closed forces the space to be
completely metrizable. -/
theorem isCompletelyMetrizableSpace_of_exists_isClosedEmbedding_real_pi (X : Type u) [TopologicalSpace X]
    (hsep : Engelking.Separable X) (hmet : IsMetrizable X)
    (he : ∃ e : X → (ℕ → ℝ), Topology.IsClosedEmbedding e) :
    TopologicalSpace.IsCompletelyMetrizableSpace X := by
  -- `ℝ^ℕ₀` is completely metrizable, so a closed subspace of it is completely metrizable (4.3.11),
  -- and transporting along the closed embedding gives the claim. Separability and metrizability
  -- are not needed for this direction.
  have _hsep' := hsep
  have _hmet' := hmet
  obtain ⟨e, he⟩ := he
  exact he.IsCompletelyMetrizableSpace

end Engelking

end I4_3_25

section I4_3_26

open Set Topology

namespace Engelking

universe u

/-- Engelking 4.3.26. A topological space is completely metrizable if and only if it is a
metrizable space that is Čech-complete. -/
theorem isCompletelyMetrizableSpace_iff_isMetrizable_and_isCechComplete (X : Type u) [TopologicalSpace X] :
    TopologicalSpace.IsCompletelyMetrizableSpace X ↔ (IsMetrizable X ∧ IsCechComplete X) := by
  constructor
  · intro hX
    -- Replace the topology of `X` by the one of a complete metric `m`.
    obtain ⟨m, hm, hcomp⟩ := hX.complete
    subst hm
    let _inst : MetricSpace X := m
    refine ⟨isMetrizable_iff_metrizableSpace.2 inferInstance, ?_⟩
    have hTych : IsTychonoff X := isTychonoff_iff.2 ⟨inferInstance, inferInstance⟩
    -- The covers `{B(x, 1/(i+1))}_{x ∈ X}`, which are open.
    let A : ℕ → X → Set X := fun i s => openBall (dist : X → X → ℝ) s (1 / ((i : ℝ) + 1))
    have hA : ∀ i, IsOpenCover (A i) := by
      intro i
      refine ⟨Set.eq_univ_of_forall fun x => mem_iUnion.2 ⟨x, ?_⟩, fun s => ?_⟩
      · simp only [A, openBall, Set.mem_ofPred_eq, dist_self]
        positivity
      · simp only [A]
        rw [openBall_dist_eq]
        exact Metric.isOpen_ball
    -- The completeness of the metric gives the covering property (via 4.3.10).
    have hcompl : IsCompleteMetric (dist : X → X → ℝ) := (isCompleteMetric_dist_iff).2 hcomp
    have hprop : ∀ 𝓕 : Set (Set X), (∀ F ∈ 𝓕, IsClosed F) → FiniteIntersectionPropertySet 𝓕 →
        (∀ i, ∃ F ∈ 𝓕, DiamLessThanCover F (A i)) → (⋂₀ 𝓕).Nonempty := by
      intro 𝓕 hcl hfip hsmall
      have hfip' : FiniteIntersectionProperty (fun s : 𝓕 => (s : Set X)) := hfip
      have key := (isCompleteMetric_iff_nonempty_iInter_of_fip_of_small_diam
        (dist : X → X → ℝ) isMetric_dist).1 hcompl (↥𝓕) (fun s : 𝓕 => (s : Set X))
        (fun s => by
          rw [metricTopology_dist]
          exact hcl _ s.2) hfip' ?_
      · rw [sInter_eq_iInter]
        exact key
      · intro ε hε
        obtain ⟨n, hn⟩ := exists_nat_one_div_lt (half_pos hε)
        obtain ⟨F, hF, hdl⟩ := hsmall n
        unfold DiamLessThanCover at hdl
        obtain ⟨s, hFs⟩ := hdl
        refine ⟨⟨F, hF⟩, ?_⟩
        show diam (dist : X → X → ℝ) F < ENNReal.ofReal ε
        rw [diam_dist]
        have hball : ∀ x ∈ F, dist s x < 1 / ((n : ℝ) + 1) := fun x hx => hFs hx
        have hdist : ∀ x ∈ F, ∀ y ∈ F, dist x y ≤ 2 * (1 / ((n : ℝ) + 1)) := by
          intro x hx y hy
          have h1 := hball x hx
          have h2 := hball y hy
          linarith [dist_triangle_right x y s, dist_comm s x, dist_comm s y]
        exact lt_of_le_of_lt (Metric.ediam_le_of_forall_dist_le hdist)
          ((ENNReal.ofReal_lt_ofReal_iff hε).2 (by linarith))
    exact (isCechComplete_iff_exists_countable_open_covers hTych).2
      ⟨fun _ => X, A, hA, hprop⟩
  · rintro ⟨hM, hC⟩
    obtain ⟨ρ, ⟨hρ, hτ⟩⟩ := hM
    -- Replace the topology of `X` by the one of the metric `ρ`.
    obtain ⟨m, rfl⟩ : ∃ m : MetricSpace X,
        m.toUniformSpace.toTopologicalSpace = ‹TopologicalSpace X› :=
      ⟨hρ.toMetricSpace, (IsMetric.toMetricSpace_topology hρ).trans hτ⟩
    let _inst : MetricSpace X := m
    -- The completion `X̃` of `X` is completely metrizable and Tychonoff.
    have hYm : TopologicalSpace.IsCompletelyMetrizableSpace (UniformSpace.Completion X) :=
      ⟨⟨inferInstance, rfl, inferInstance⟩⟩
    have hYT : IsTychonoff (UniformSpace.Completion X) :=
      isTychonoff_iff.2 ⟨inferInstance, inferInstance⟩
    -- A compactification `β` of `X̃`, and the induced compactification `K` of `X`.
    let β := betaCompactification (UniformSpace.Completion X) hYT
    have hcoe : IsEmbedding (fun x : X => (x : UniformSpace.Completion X)) :=
      (UniformSpace.Completion.isUniformEmbedding_coe X).isEmbedding
    let K : Compactification X :=
      { Y := β.Y
        c := fun x => β.c (x : UniformSpace.Completion X)
        isEmbedding := β.isEmbedding.comp hcoe
        dense := β.dense.comp UniformSpace.Completion.denseRange_coe β.isEmbedding.continuous }
    -- `X` is `G_δ` in `β`, since its remainder is `F_σ`.
    have hG : IsGδ (Set.range K.c) := isGδ_iff_isFsigma_compl.2 (hC.2 K)
    -- Hence `X` is a `G_δ` in `X̃`.
    have hpre : Set.range (fun x : X => (x : UniformSpace.Completion X)) =
        β.c ⁻¹' Set.range K.c := by
      ext y
      constructor
      · rintro ⟨x, rfl⟩
        exact ⟨x, rfl⟩
      · intro hy
        obtain ⟨x, hx⟩ := hy
        exact ⟨x, β.isEmbedding.injective hx⟩
    have hGδ : IsGδ (Set.range (fun x : X => (x : UniformSpace.Completion X))) := by
      rw [hpre]
      exact IsGδ.preimage β.isEmbedding.continuous hG
    -- By 4.3.23, `X` is completely metrizable, being homeomorphic to that `G_δ`-set.
    have hM' := isCompletelyMetrizableSpace_of_isGδ hYm hGδ
    have := hM'
    exact (hcoe.toHomeomorph).isClosedEmbedding.IsCompletelyMetrizableSpace

end Engelking

end I4_3_26

section I4_3_29

open Set Topology Filter

namespace Engelking

universe u

/-- Helper (book's `1/2i`-dense covering step): from an infinite `A` and a totally bounded metric, pick an
infinite subset `B ⊆ A` lying in one ball of radius `1/(2(n+1))`. -/
private theorem exists_infinite_small_subset {X : Type u} [TopologicalSpace X] {ρ : X → X → ℝ}
    (hρ : IsMetricOn ρ) (htb : IsTotallyBoundedMetric ρ) (n : ℕ) (A : Set X) (hA : A.Infinite) :
    ∃ B ⊆ A, B.Infinite ∧ ∃ c : X, ∀ y ∈ B, ρ c y < 1 / (2 * ((n : ℝ) + 1)) := by
  have hε : (0 : ℝ) < 1 / (2 * ((n : ℝ) + 1)) := by positivity
  obtain ⟨F, hFfin, hFdense⟩ := htb _ hε
  have hcover : A ⊆ ⋃ c ∈ F, A ∩ openBall ρ c (1 / (2 * ((n : ℝ) + 1))) := by
    intro a ha
    obtain ⟨c, hcF, hac⟩ := hFdense a
    refine mem_iUnion₂.2 ⟨c, hcF, ha, ?_⟩
    show ρ c a < _
    rw [hρ.1.1.2.2.1 c a]
    exact hac
  have hex : ∃ c ∈ F, (A ∩ openBall ρ c (1 / (2 * ((n : ℝ) + 1)))).Infinite := by
    by_contra hno
    apply hA
    have hfin : ∀ c ∈ F, (A ∩ openBall ρ c (1 / (2 * ((n : ℝ) + 1)))).Finite :=
      fun c hc => Set.not_infinite.1 (fun h => hno ⟨c, hc, h⟩)
    exact (hFfin.biUnion hfin).subset hcover
  obtain ⟨c, _, hcinf⟩ := hex
  exact ⟨A ∩ openBall ρ c (1 / (2 * ((n : ℝ) + 1))), inter_subset_left, hcinf, c, fun y hy => hy.2⟩

/-- Helper (book's nested sets `A_1 ⊇ A_2 ⊇ …` with diameters shrinking, then the accumulation point via
completeness): every infinite subset of a totally bounded complete metric space has an accumulation point. -/
private theorem exists_accPt_of_infinite_I4_3_29 {X : Type u} [TopologicalSpace X] {ρ : X → X → ℝ}
    (hρ : IsMetricOn ρ) (htb : IsTotallyBoundedMetric ρ) (hcomp : IsCompleteMetric ρ)
    (A0 : Set X) (hA0 : A0.Infinite) : ∃ x : X, IsAccPt x A0 := by
  -- Step 1: choose the shrinking infinite subsets `A (k+1)`, each inside one ball of radius `1/(2(k+1))`.
  have key : ∀ (n : ℕ) (A : Set X), ∃ B : Set X, A.Infinite →
      (B ⊆ A ∧ B.Infinite ∧ ∃ c : X, ∀ y ∈ B, ρ c y < 1 / (2 * ((n : ℝ) + 1))) := by
    intro n A
    by_cases h : A.Infinite
    · obtain ⟨B, hB1, hB2, hB3⟩ := exists_infinite_small_subset hρ htb n A h
      exact ⟨B, fun _ => ⟨hB1, hB2, hB3⟩⟩
    · exact ⟨∅, fun h' => absurd h' h⟩
  choose g hg using key
  obtain ⟨A, hA0eq, hAsucc⟩ : ∃ A : ℕ → Set X, A 0 = A0 ∧ ∀ k, A (k + 1) = g k (A k) :=
    ⟨fun n => Nat.rec (motive := fun _ => Set X) A0 (fun k S => g k S) n, rfl, fun k => rfl⟩
  have hinf : ∀ n, (A n).Infinite := by
    intro n
    induction n with
    | zero => rw [hA0eq]; exact hA0
    | succ k ih => rw [hAsucc]; exact (hg k (A k) ih).2.1
  have hsub : ∀ k, A (k + 1) ⊆ A k := by
    intro k
    rw [hAsucc]
    exact (hg k (A k) (hinf k)).1
  have hanti : Antitone A := antitone_nat_of_succ_le hsub
  -- Each `A (k+1)` has diameter below `1/(k+1)`.
  have hsmall : ∀ k : ℕ, ∀ y ∈ A (k + 1), ∀ z ∈ A (k + 1), ρ y z < 1 / ((k : ℝ) + 1) := by
    intro k y hy z hz
    rw [hAsucc] at hy hz
    obtain ⟨c, hc⟩ := (hg k (A k) (hinf k)).2.2
    have h1 := hc y hy
    have h2 := hc z hz
    have h3 : ρ y c = ρ c y := hρ.1.1.2.2.1 y c
    have h4 := hρ.1.1.2.2.2 y c z
    have h5 : 2 * (1 / (2 * ((k : ℝ) + 1))) = 1 / ((k : ℝ) + 1) := by
      field_simp
    linarith
  -- Step 2: pick `s n ∈ A n`; it is a Cauchy sequence, so by completeness it converges to some `p`.
  choose s hs using fun n => (hinf n).nonempty
  have hcauchy : IsCauchySeqMetric ρ s := by
    intro ε hε
    obtain ⟨k, hk⟩ := exists_nat_one_div_lt hε
    refine ⟨k + 1, fun i hi => ?_⟩
    have hi' : s i ∈ A (k + 1) := hanti hi (hs i)
    exact (hsmall k _ hi' _ (hs (k + 1))).le.trans hk.le
  obtain ⟨p, hp⟩ := hcomp s hcauchy
  have hp' : Tendsto (fun i => ρ p (s i)) atTop (nhds 0) := hp
  -- Step 3: `p` is an accumulation point of `A0`.
  refine ⟨p, ?_⟩
  show p ∈ closure (A0 \ {p})
  rw [mem_closure_iff]
  intro U hU hpU
  have hUm : @IsOpen X (metricTopology ρ) U := by
    rw [hρ.2]
    exact hU
  obtain ⟨r, hr, hball⟩ := isOpen_metricTopology_iff.1 hUm p hpU
  obtain ⟨n, hn⟩ := exists_nat_one_div_lt (half_pos hr)
  obtain ⟨N, hN⟩ := Metric.tendsto_atTop.1 hp' (r / 2) (half_pos hr)
  have hsm : ρ p (s (max N (n + 1))) < r / 2 := by
    have := hN (max N (n + 1)) (le_max_left _ _)
    rw [Real.dist_eq, sub_zero] at this
    exact lt_of_le_of_lt (le_abs_self _) this
  have hsmem : s (max N (n + 1)) ∈ A (n + 1) := hanti (le_max_right _ _) (hs _)
  have hsubU : A (n + 1) ⊆ U := by
    intro y hy
    apply hball y
    have h1 := hsmall n _ hsmem y hy
    have h2 := hρ.1.1.2.2.2 p (s (max N (n + 1))) y
    linarith
  have h0 : A (n + 1) ⊆ A0 := by
    have := hanti (Nat.zero_le (n + 1))
    rw [hA0eq] at this
    exact this
  have hne : (A (n + 1) \ {p}).Nonempty :=
    ((hinf (n + 1)).sdiff (Set.finite_singleton p)).nonempty
  obtain ⟨y, hyA, hyne⟩ := hne
  exact ⟨y, hsubU hyA, h0 hyA, hyne⟩

/-- Engelking 4.3.29. A metrizable space `X` is compact if and only if there is a metric `ρ` on `X`
(inducing its topology) which is both totally bounded and complete. -/
theorem isCompactSpace_iff_exists_totallyBounded_complete_metric (X : Type u) [TopologicalSpace X]
    (hX : IsMetrizable X) :
    IsCompactSpace X ↔
      ∃ ρ : X → X → ℝ, IsMetricOn ρ ∧ IsTotallyBoundedMetric ρ ∧ IsCompleteMetric ρ := by
  constructor
  · -- Necessity: a compact space has a metric, every such metric is totally bounded and complete.
    intro hc
    obtain ⟨ρ, hρ⟩ := hX
    have hcs : CompactSpace X := (isCompactSpace_iff.mp hc).2
    exact ⟨ρ, hρ, isTotallyBoundedMetric_of_isCompactSpace hc hρ,
      isCompleteMetric_of_compactSpace ρ hρ⟩
  · -- Sufficiency: every infinite set has an accumulation point, hence `X` is countably compact,
    -- and for metrizable spaces this gives compactness.
    rintro ⟨ρ, hρ, htb, hcomp⟩
    have hT2 : T2Space X := t2Space_of_isMetricOn hρ
    have hcc : IsCountablyCompactSpace X :=
      ((tfae_isCountablyCompactSpace (X := X)).out 1 4).2
        (fun A hA => exists_accPt_of_infinite_I4_3_29 hρ htb hcomp A hA)
    exact (isCompactSpace_iff_isCountablyCompactSpace_iff_isSequentiallyCompactSpace_of_isMetrizable
      hX).1.2 hcc

end Engelking

end I4_3_29

section I4_3_7

open Set Topology Filter
namespace Engelking

universe u

/-- Engelking 4.3.7 (helper). In the discrete metric, a Cauchy sequence is eventually constant: after
some index `N` all terms equal the `N`-th one, since two distinct points are at distance `1`. -/
private theorem exists_eventually_const_aux {X : Type u} (s : ℕ → X)
    (hs : IsCauchySeqMetric (discreteMetric X) s) :
    ∃ N : ℕ, ∀ i, N ≤ i → s i = s N := by
  obtain ⟨N, hN⟩ := hs (1 / 2) (by norm_num)
  refine ⟨N, fun i hi => ?_⟩
  by_contra hne
  have h := hN i hi
  have h1 : discreteMetric X (s i) (s N) = 1 := by simp [discreteMetric, hne]
  rw [h1] at h
  norm_num at h

/-- Engelking 4.3.7. The discrete metric space of 4.1.4 is complete. -/
theorem isCompleteMetric_discreteMetric (X : Type u) :
    IsCompleteMetric (discreteMetric X) := by
  intro s hs
  obtain ⟨N, hN⟩ := exists_eventually_const_aux s hs
  refine ⟨s N, ?_⟩
  unfold ConvergesTo
  have hev : (fun i => discreteMetric X (s N) (s i)) =ᶠ[atTop] fun _ => (0:ℝ) := by
    filter_upwards [eventually_ge_atTop N] with i hi
    rw [hN i hi]
    simp [discreteMetric]
  exact tendsto_const_nhds.congr' hev.symm

/-- Engelking 4.3.7. In the discrete metric space of 4.1.4, every Cauchy sequence is eventually
constant. -/
theorem exists_eventually_const_of_isCauchySeqMetric_discreteMetric {X : Type u}
    (s : ℕ → X) (hs : IsCauchySeqMetric (discreteMetric X) s) :
    ∃ N : ℕ, ∀ i, N ≤ i → s i = s N := by
  exact exists_eventually_const_aux s hs

/-- Engelking 4.3.7. The real line with its natural metric is a complete metric space. -/
theorem isCompleteMetric_real_dist :
    IsCompleteMetric (dist : ℝ → ℝ → ℝ) :=
  isCompleteMetric_dist_iff.2 inferInstance

/-- Engelking 4.3.7. Every closed interval `[a, b]` of the real line, with the restricted natural
metric, is a complete metric space. -/
theorem isCompleteMetric_dist_Icc (a b : ℝ) (hab : a ≤ b) :
    IsCompleteMetric (dist : ↥(Set.Icc a b) → ↥(Set.Icc a b) → ℝ) := by
  exact (fun _ : a ≤ b => isCompleteMetric_dist_iff.2 isClosed_Icc.isComplete.completeSpace_coe) hab

/-- Engelking 4.3.7 (cf. Theorem 4.3.28). Every compact metric space is complete. -/
theorem isCompleteMetric_dist_of_compactSpace (X : Type u) [MetricSpace X] [CompactSpace X] :
    IsCompleteMetric (dist : X → X → ℝ) :=
  isCompleteMetric_dist_iff.2 inferInstance

-- LOCAL DEF
/-- Engelking 4.3.7. The sequence `n ↦ 1 - 1/(n+1)` (the book's `1 - 1/n`, indexed from
0), regarded as a sequence in the open interval `(-1, 1)`. -/
noncomputable def oneMinusInvSeqInOpenInterval : ℕ → ↥(Set.Ioo (-1:ℝ) 1) := fun n =>
  ⟨1 - 1 / ((n:ℝ) + 1), by
    have h0 : (0:ℝ) < 1 / ((n:ℝ) + 1) := by positivity
    have h1 : 1 / ((n:ℝ) + 1) ≤ 1 := by
      rw [div_le_one (by positivity)]
      linarith [(Nat.cast_nonneg n : (0:ℝ) ≤ n)]
    exact Set.mem_Ioo.mpr ⟨by linarith, by linarith⟩⟩

/-- Engelking 4.3.7 (helper). The coordinates of `oneMinusInvSeqInOpenInterval` tend to `1` in `ℝ`. -/
private theorem tendsto_oneMinusInvSeq_val :
    Tendsto (fun n => ((oneMinusInvSeqInOpenInterval n : ↥(Set.Ioo (-1:ℝ) 1)) : ℝ)) atTop
      (𝓝 (1:ℝ)) := by
  have h : Tendsto (fun n : ℕ => (1:ℝ) - 1 / ((n:ℝ) + 1)) atTop (𝓝 (1 - 0)) :=
    (tendsto_const_nhds : Tendsto (fun _ : ℕ => (1:ℝ)) atTop (𝓝 1)).sub
      tendsto_one_div_add_atTop_nhds_zero_nat
  rw [sub_zero] at h
  exact h

/-- Engelking 4.3.7 (helper). A sequence in `(a, b)` whose coordinates converge in `ℝ` is Cauchy in the
restricted natural metric. -/
private theorem isCauchySeqMetric_Ioo_of_tendsto {a b : ℝ} (s : ℕ → ↥(Set.Ioo a b)) {L : ℝ}
    (h : Tendsto (fun n => ((s n : ↥(Set.Ioo a b)) : ℝ)) atTop (𝓝 L)) :
    IsCauchySeqMetric (dist : ↥(Set.Ioo a b) → ↥(Set.Ioo a b) → ℝ) s := by
  rw [isCauchySeqMetric_dist_iff, Metric.cauchySeq_iff]
  intro ε hε
  obtain ⟨N, hN⟩ := Metric.cauchySeq_iff.1 h.cauchySeq ε hε
  exact ⟨N, fun m hm n hn => by rw [Subtype.dist_eq]; exact hN m hm n hn⟩

/-- Engelking 4.3.7. The sequence `1 - 1/n` is a Cauchy sequence in the open interval `(-1, 1)`. -/
theorem isCauchySeqMetric_dist_oneMinusInvSeqInOpenInterval :
    IsCauchySeqMetric (dist : ↥(Set.Ioo (-1:ℝ) 1) → ↥(Set.Ioo (-1:ℝ) 1) → ℝ)
      oneMinusInvSeqInOpenInterval :=
  isCauchySeqMetric_Ioo_of_tendsto _ tendsto_oneMinusInvSeq_val

/-- Engelking 4.3.7. The sequence `1 - 1/n` does not converge to any point of the open interval
`(-1, 1)`. -/
theorem not_convergesTo_dist_oneMinusInvSeqInOpenInterval (p : ↥(Set.Ioo (-1:ℝ) 1)) :
    ¬ ConvergesTo (dist : ↥(Set.Ioo (-1:ℝ) 1) → ↥(Set.Ioo (-1:ℝ) 1) → ℝ)
      oneMinusInvSeqInOpenInterval p := by
  intro h
  have h1 : Tendsto (fun n => ((oneMinusInvSeqInOpenInterval n : ↥(Set.Ioo (-1:ℝ) 1)) : ℝ)) atTop
      (𝓝 (p : ℝ)) :=
    (continuous_subtypeVal.tendsto p).comp (convergesTo_dist_iff.1 h)
  have h2 := tendsto_nhds_unique h1 tendsto_oneMinusInvSeq_val
  have h3 := (Set.mem_Ioo.1 p.2).2
  linarith

/-- Engelking 4.3.7 (helper). The sequence `n ↦ a + (b - a)/(n+2)` in the open interval `(a, b)`. -/
private noncomputable def seqInIoo {a b : ℝ} (hab : a < b) (n : ℕ) : ↥(Set.Ioo a b) :=
  ⟨a + (b - a) / ((n:ℝ) + 2), by
    have h0 : 0 < (b - a) / ((n:ℝ) + 2) := div_pos (sub_pos.2 hab) (by positivity)
    have h1 : (b - a) / ((n:ℝ) + 2) < b - a := by
      rw [div_lt_iff₀ (by positivity)]
      nlinarith [mul_nonneg (sub_pos.2 hab).le (Nat.cast_nonneg (α := ℝ) n)]
    exact Set.mem_Ioo.mpr ⟨by linarith, by linarith⟩⟩

/-- Engelking 4.3.7 (helper). The coordinates of `seqInIoo` tend to `a`. -/
private theorem tendsto_seqInIoo_val {a b : ℝ} (hab : a < b) :
    Tendsto (fun n => ((seqInIoo hab n : ↥(Set.Ioo a b)) : ℝ)) atTop (𝓝 a) := by
  have hd : Tendsto (fun n : ℕ => (b - a) / ((n:ℝ) + 2)) atTop (𝓝 0) :=
    Tendsto.div_atTop tendsto_const_nhds
      (tendsto_atTop_add_const_right _ 2 tendsto_natCast_atTop_atTop)
  have h := (tendsto_const_nhds (x := a)).add hd
  rw [add_zero] at h
  exact h

/-- Engelking 4.3.7. Every open interval `(a, b)` of the real line, with the restricted natural
metric, is not a complete metric space. -/
theorem not_isCompleteMetric_dist_Ioo (a b : ℝ) (hab : a < b) :
    ¬ IsCompleteMetric (dist : ↥(Set.Ioo a b) → ↥(Set.Ioo a b) → ℝ) := by
  intro h
  obtain ⟨p, hp⟩ := h (seqInIoo hab) (isCauchySeqMetric_Ioo_of_tendsto _ (tendsto_seqInIoo_val hab))
  have h1 : Tendsto (fun n => ((seqInIoo hab n : ↥(Set.Ioo a b)) : ℝ)) atTop (𝓝 (p : ℝ)) :=
    (continuous_subtypeVal.tendsto p).comp (convergesTo_dist_iff.1 hp)
  have h2 := tendsto_nhds_unique h1 (tendsto_seqInIoo_val hab)
  have h3 := (Set.mem_Ioo.1 p.2).1
  linarith

/-- Engelking 4.3.7. The open interval `(-1, 1)` is homeomorphic to the real line. -/
theorem homeomorphic_Ioo_neg_one_one_real :
    Homeomorphic ↥(Set.Ioo (-1:ℝ) 1) ℝ :=
  homeomorphic_iff_nonempty.2 ⟨(orderIsoIooNegOneOne ℝ).symm.toHomeomorph⟩

/-- Engelking 4.3.7. The open interval `(-1, 1)` is a completely metrizable space. -/
theorem isCompletelyMetrizableSpace_Ioo_neg_one_one :
    TopologicalSpace.IsCompletelyMetrizableSpace ↥(Set.Ioo (-1:ℝ) 1) :=
  isOpen_Ioo.isCompletelyMetrizableSpace

/-- Engelking 4.3.7. A metric space isometric to a complete metric space is complete. -/
theorem isCompleteMetric_of_areIsometric {X Y : Type u} (ρ : X → X → ℝ) (σ : Y → Y → ℝ)
    (hiso : AreIsometric ρ σ) (hY : IsCompleteMetric σ) :
    IsCompleteMetric ρ := by
  obtain ⟨f, hbij, hf⟩ := hiso
  intro s hs
  have hs' : IsCauchySeqMetric σ (f ∘ s) := by
    intro ε hε
    obtain ⟨k, hk⟩ := hs ε hε
    refine ⟨k, fun i hi => ?_⟩
    rw [Function.comp_apply, Function.comp_apply, hf]
    exact hk i hi
  obtain ⟨q, hq⟩ := hY (f ∘ s) hs'
  obtain ⟨p, rfl⟩ := hbij.2 q
  refine ⟨p, ?_⟩
  unfold ConvergesTo at hq ⊢
  exact Filter.Tendsto.congr (fun i => hf p (s i)) hq

/-- Engelking 4.3.7. The open subset `(-1, 1)` of the complete real line is an open subset that is
not complete. -/
theorem isOpen_Ioo_neg_one_one_and_not_isCompleteMetric :
    IsOpen (Set.Ioo (-1:ℝ) 1) ∧
      ¬ IsCompleteMetric (dist : ↥(Set.Ioo (-1:ℝ) 1) → ↥(Set.Ioo (-1:ℝ) 1) → ℝ) :=
  ⟨isOpen_Ioo, not_isCompleteMetric_dist_Ioo (-1) 1 (by norm_num)⟩

end Engelking

end I4_3_7

section I4_3_D_separable_embeds_RN0

open Set Topology
namespace Engelking

universe u

/-- Auxiliary: a metric space that is separable embeds into `ℕ → ℝ` with the product topology.
The coordinates are the functions `x ↦ max 0 (q - dist x (u j))` for a dense sequence `u` and
rational `q`; these separate points from open sets, which gives an embedding. -/
private lemma exists_isEmbedding_nat_real_of_metric (Y : Type*) [MetricSpace Y] [TopologicalSpace.SeparableSpace Y] :
    ∃ e : Y → (ℕ → ℝ), IsEmbedding e := by
  rcases isEmpty_or_nonempty Y with hY | hY
  · exact ⟨fun y => isEmptyElim y, IsEmbedding.of_subsingleton _⟩
  obtain ⟨u, hu⟩ := TopologicalSpace.exists_dense_seq Y
  obtain ⟨σ, hσ⟩ := exists_surjective_nat (ℕ × ℚ)
  let F : Y → ℕ → ℝ := fun y k => max 0 (((σ k).2 : ℝ) - dist y (u (σ k).1))
  have hFc : ∀ k, Continuous fun y => F y k := fun k => by
    unfold F
    fun_prop
  -- Separation: for each open `V` and `x ∈ V` some coordinate is positive at `x` and positive
  -- only on `V`.
  have key : ∀ (x : Y) (V : Set Y), IsOpen V → x ∈ V →
      ∃ k, 0 < F x k ∧ ∀ y, 0 < F y k → y ∈ V := by
    intro x V hV hx
    obtain ⟨ε, hε, hball⟩ := Metric.isOpen_iff.1 hV x hx
    have hdense : Dense (Set.range u) := hu
    have hex := hdense.exists_dist_lt x (show 0 < ε / 3 by positivity)
    obtain ⟨y0, hy0, hj⟩ := hex
    obtain ⟨j, rfl⟩ := hy0
    obtain ⟨q, hq1, hq2⟩ := exists_rat_btwn (show dist x (u j) < ε / 2 by linarith)
    obtain ⟨k, hk⟩ := hσ (j, q)
    refine ⟨k, ?_, ?_⟩
    · show 0 < max 0 (((σ k).2 : ℝ) - dist x (u (σ k).1))
      rw [hk]
      exact lt_max_of_lt_right (by linarith)
    · intro y hy
      have hy' : 0 < ((q : ℝ)) - dist y (u j) := by
        have h1 : 0 < max 0 (((σ k).2 : ℝ) - dist y (u (σ k).1)) := hy
        rw [hk] at h1
        exact (lt_max_iff.1 h1).resolve_left (lt_irrefl 0)
      apply hball
      rw [Metric.mem_ball]
      have := dist_triangle y (u j) x
      rw [dist_comm (u j) x] at this
      linarith
  have hF : Continuous F := continuous_pi hFc
  have hinj : Function.Injective F := by
    intro x y hxy
    by_contra hne
    have hd : 0 < dist x y := dist_pos.2 hne
    obtain ⟨k, hk1, hk2⟩ := key x (Metric.ball x (dist x y / 2)) Metric.isOpen_ball
      (Metric.mem_ball_self (by linarith))
    have hk1' : 0 < F y k := by rw [← congrFun hxy k]; exact hk1
    have hy := hk2 y hk1'
    rw [Metric.mem_ball, dist_comm] at hy
    linarith
  have hind : IsInducing F := by
    refine ⟨le_antisymm (continuous_iff_le_induced.1 hF) ?_⟩
    intro V hV
    have hkey : ∀ x ∈ V, ∃ k, 0 < F x k ∧ ∀ y, 0 < F y k → y ∈ V :=
      fun x hx => key x V hV hx
    choose! κ hκ1 hκ2 using hkey
    refine isOpen_induced_iff.2 ⟨⋃ x ∈ V, {z : ℕ → ℝ | 0 < z (κ x)}, ?_, ?_⟩
    · exact isOpen_biUnion fun x _ => isOpen_lt continuous_const (continuous_apply _)
    · ext y
      simp only [mem_preimage, mem_iUnion, Set.mem_ofPred_eq, exists_prop]
      constructor
      · rintro ⟨x, hx, hpos⟩
        exact hκ2 x hx y hpos
      · intro hy
        exact ⟨y, hy, hκ1 y hy⟩
  exact ⟨F, ⟨hind, hinj⟩⟩

/-- Engelking 4.3.D.separable-embeds-RN0. Every separable metrizable space admits a topological
embedding into the Cartesian product `ℝ^ℕ₀`, which is `ℕ → ℝ` with the product topology. This is the
fact the item takes as known before it applies 4.3.22–4.3.24. -/
theorem exists_isEmbedding_RN0_of_separable_metrizable (X : Type u) [TopologicalSpace X]
    (hsep : Separable X) (hmet : IsMetrizable X) :
    ∃ e : X → (ℕ → ℝ), IsEmbedding e := by
  obtain ⟨ρ, hρ, hτ⟩ := hmet
  subst hτ
  let _ : MetricSpace X := hρ.toMetricSpace
  rw [← IsMetric.toMetricSpace_topology hρ] at hsep ⊢
  have : TopologicalSpace.SeparableSpace X := separable_iff.1 hsep
  exact exists_isEmbedding_nat_real_of_metric X

/-- Engelking 4.3.D.separable-embeds-RN0. For a separable metrizable space `X`, `X` is completely
metrizable if and only if it embeds in `ℝ^ℕ₀` with closed image. This is the consequence drawn from
4.3.22–4.3.24 together with the embedding fact above. -/
theorem isCompletelyMetrizableSpace_iff_closed_embedding_RN0 (X : Type u) [TopologicalSpace X]
    (hsep : Separable X) (hmet : IsMetrizable X) :
    TopologicalSpace.IsCompletelyMetrizableSpace X ↔
      ∃ e : X → (ℕ → ℝ), IsEmbedding e ∧ IsClosed (Set.range e) := by
  constructor
  · intro hcm
    have := hcm
    obtain ⟨e, he⟩ := exists_isEmbedding_RN0_of_separable_metrizable X hsep hmet
    -- Work in the metrizable space `ULift (ℕ → ℝ)`, which lives in the universe of `X`.
    have : TopologicalSpace.MetrizableSpace (ULift.{u} (ℕ → ℝ)) := Homeomorph.ulift.isEmbedding.metrizableSpace
    have hMU : IsMetrizable (ULift.{u} (ℕ → ℝ)) := isMetrizable_iff_metrizableSpace.2 inferInstance
    -- The embedding into the ambient space, and its image `A`.
    let ι : X → ULift.{u} (ℕ → ℝ) := fun x => ULift.up (e x)
    have hι : IsEmbedding ι := Homeomorph.ulift.symm.isEmbedding.comp he
    let h : X ≃ₜ Set.range ι := hι.toHomeomorph
    have hAcm : TopologicalSpace.IsCompletelyMetrizableSpace (Set.range ι) :=
      h.symm.isClosedEmbedding.IsCompletelyMetrizableSpace
    -- 4.3.24: the image is a `G_δ` in the ambient space.
    have hGδ : IsGδ (Set.range ι) :=
      isGδ_of_isCompletelyMetrizableSpace_subset (ULift.{u} (ℕ → ℝ)) hMU (Set.range ι) hAcm
    -- 4.3.22: the `G_δ` set is homeomorphic to a closed subspace `C` of the product.
    obtain ⟨C, hCc, ⟨φ⟩⟩ :=
      nonempty_homeomorph_closed_subspace_prod_RN0_of_isGδ hMU hGδ
    -- The product `ULift (ℕ → ℝ) × (ℕ → ℝ)` is homeomorphic to `ℕ → ℝ`.
    let T : ULift.{u} (ℕ → ℝ) × (ℕ → ℝ) ≃ₜ (ℕ → ℝ) :=
      (Homeomorph.prodCongr Homeomorph.ulift (Homeomorph.refl _)).trans
        (Homeomorph.sumArrowHomeomorphProdArrow.symm.trans
          (Homeomorph.piCongrLeft (Y := fun _ : ℕ => ℝ) Equiv.natSumNatEquivNat))
    let Θ : X ≃ₜ C := h.trans φ
    let F : X → (ℕ → ℝ) := fun x => T (Θ x : ULift.{u} (ℕ → ℝ) × (ℕ → ℝ))
    have hF : IsClosedEmbedding F :=
      T.isClosedEmbedding.comp (hCc.isClosedEmbedding_subtypeVal.comp Θ.isClosedEmbedding)
    exact ⟨F, hF.isEmbedding, hF.isClosed_range⟩
  · rintro ⟨e, he, hc⟩
    exact (show IsClosedEmbedding e from ⟨he, hc⟩).IsCompletelyMetrizableSpace

end Engelking

end I4_3_D_separable_embeds_RN0

section I4_4_11

open Set Topology
namespace Engelking

/-! Engelking 4.4.11: an open map from a metrizable space onto a non-metrizable space whose fibres
are discrete of size `ℵ₁`. The example is built from `W₀`, the ordinals below `ω₁` (Example 3.1.27). -/

-- LOCAL DEF
/-- Engelking 4.4.11. The space `Y = W₀`, the subspace `ordinalW0` of the ordinal space `W`. -/
abbrev W0Space : Type 1 := ↥ordinalW0

-- LOCAL DEF
/-- Engelking 4.4.11. The summand `X_α = {x ∈ W₀ : x ≤ α}` of `X`, a subspace of `W₀`. -/
abbrev W0Summand (α : W0Space) : Type 1 := {x : W0Space // x ≤ α}

-- LOCAL DEF
/-- Engelking 4.4.11. The topological sum `X = ⊕_{α<ω₁} X_α`, indexed by the points
`α` of `W₀` (every ordinal below `ω₁` is such a point). Lean's `Sigma` type carries the sum topology. -/
abbrev W0SumSpace : Type 1 := Σ α : W0Space, W0Summand α

-- LOCAL DEF
/-- Engelking 4.4.11. The map `f = ∇ i_α : X → Y`, given by the inclusion of each summand. -/
def W0SumProj : W0SumSpace → W0Space := fun p => p.2.1

/-! ### Auxiliary facts about the ordinal space `W` (private to this file) -/

/-- The top point `ω₁` of `W`. -/
private noncomputable def w0Top : OrdinalW := ⟨Ordinal.omega 1, Set.mem_Iic.2 le_rfl⟩

private theorem le_w0Top (z : OrdinalW) : z ≤ w0Top :=
  show z.1 ≤ Ordinal.omega 1 from Set.mem_Iic.1 z.2

private theorem zero_le_W (x : OrdinalW) : ordinalWZero ≤ x :=
  show (0 : Ordinal) ≤ x.1 from zero_le

private theorem ne_top_of_mem {z : OrdinalW} (hz : z ∈ ordinalW0) : z ≠ w0Top :=
  fun h => (show z.1 ≠ Ordinal.omega 1 from hz) (congrArg Subtype.val h)

private theorem mem_W0_of_lt {z : OrdinalW} (h : z < w0Top) : z ∈ ordinalW0 :=
  show z.1 ≠ Ordinal.omega 1 from fun e => ne_of_lt h (Subtype.ext e)

/-- Every segment `{y, x]` (possibly empty) is open in `W`. -/
private theorem isOpen_seg (y x : OrdinalW) : IsOpen {z : OrdinalW | y < z ∧ z ≤ x} := by
  by_cases h : y < x
  · exact TopologicalSpace.isOpen_generateFrom_of_mem (Or.inl ⟨_, _, h, rfl⟩)
  · have hE : {z : OrdinalW | y < z ∧ z ≤ x} = ∅ := by
      ext z
      simp only [Set.mem_ofPred_eq, mem_empty_iff_false, iff_false]
      rintro ⟨h1, h2⟩
      exact h (lt_of_lt_of_le h1 h2)
    rw [hE]
    exact isOpen_empty

/-- The initial segment `{z : z ≤ x}` is open in `W`. -/
private theorem isOpen_le_W (x : OrdinalW) : IsOpen {z : OrdinalW | z ≤ x} := by
  have hE : {z : OrdinalW | z ≤ x} = {ordinalWZero} ∪ {z : OrdinalW | ordinalWZero < z ∧ z ≤ x} := by
    ext z
    constructor
    · intro hz
      by_cases h0 : z = ordinalWZero
      · exact Or.inl (Set.mem_singleton_iff.2 h0)
      · exact Or.inr ⟨lt_of_le_of_ne (zero_le_W z) (Ne.symm h0), hz⟩
    · rintro (h | h)
      · rw [Set.mem_singleton_iff.1 h]
        exact zero_le_W x
      · exact h.2
  rw [hE]
  exact isOpen_ordinalWZero.union (isOpen_seg _ _)

/-- The final segment `{z : x < z}` is open in `W`. -/
private theorem isOpen_gt_W (x : OrdinalW) : IsOpen {z : OrdinalW | x < z} := by
  have hE : {z : OrdinalW | x < z} = {z : OrdinalW | x < z ∧ z ≤ w0Top} := by
    ext z
    exact ⟨fun h => ⟨h, le_w0Top z⟩, fun h => h.1⟩
  rw [hE]
  exact isOpen_seg x w0Top

/-- A basic neighbourhood of `W` inside an open set (from the base 3.1.27). -/
private theorem exists_seg_base {a : OrdinalW} {V : Set OrdinalW} (hV : IsOpen V) (ha : a ∈ V) :
    ∃ B ∈ ordinalWBase, a ∈ B ∧ B ⊆ V :=
  (isBase_iff_isTopologicalBasis.1 ordinalWBase_isBase).mem_nhds_iff.1 (hV.mem_nhds ha)

/-- The projection of a summand `X_α` to `W`. -/
private theorem continuous_toW (α : W0Space) : Continuous (fun z : W0Summand α => z.1.1) :=
  continuous_subtypeVal.comp continuous_subtypeVal

private theorem isOpen_segS (α : W0Space) (y x : W0Summand α) :
    IsOpen {z : W0Summand α | y < z ∧ z ≤ x} :=
  (continuous_toW α).isOpen_preimage _ (isOpen_seg y.1.1 x.1.1)

private theorem isOpen_leS (α : W0Space) (x : W0Summand α) :
    IsOpen {z : W0Summand α | z ≤ x} :=
  (continuous_toW α).isOpen_preimage _ (isOpen_le_W x.1.1)

private theorem isOpen_gtS (α : W0Space) (x : W0Summand α) :
    IsOpen {z : W0Summand α | x < z} :=
  (continuous_toW α).isOpen_preimage _ (isOpen_gt_W x.1.1)

private theorem isClosed_segS (α : W0Space) (y x : W0Summand α) :
    IsClosed {z : W0Summand α | y < z ∧ z ≤ x} := by
  rw [← isOpen_compl_iff]
  have hE : {z : W0Summand α | y < z ∧ z ≤ x}ᶜ =
      {z : W0Summand α | z ≤ y} ∪ {z : W0Summand α | x < z} := by
    ext z
    constructor
    · intro h
      rcases le_or_gt z y with h1 | h1
      · exact Or.inl h1
      · exact Or.inr (not_le.1 fun h2 => h ⟨h1, h2⟩)
    · rintro (h | h) ⟨h1, h2⟩
      · exact absurd h1 (not_lt.2 h)
      · exact absurd h2 (not_le.2 h)
  rw [hE]
  exact (isOpen_leS α y).union (isOpen_gtS α x)

private theorem isClosed_leS (α : W0Space) (x : W0Summand α) :
    IsClosed {z : W0Summand α | z ≤ x} := by
  rw [← isOpen_compl_iff]
  have hE : {z : W0Summand α | z ≤ x}ᶜ = {z : W0Summand α | x < z} := by
    ext z
    simp
  rw [hE]
  exact isOpen_gtS α x

/-- The clopen base of the summand `X_α`: segments `(y, x]` and initial segments `[·, x]`,
with endpoints in `X_α`. -/
private def summandBase (α : W0Space) : Set (Set (W0Summand α)) :=
  (Set.range fun p : W0Summand α × W0Summand α => {z : W0Summand α | p.1 < z ∧ z ≤ p.2}) ∪
    Set.range fun x : W0Summand α => {z : W0Summand α | z ≤ x}

private theorem summandBase_clopen (α : W0Space) :
    ∀ v ∈ summandBase α, IsOpen v ∧ IsClosed v := by
  rintro v (⟨⟨y, x⟩, rfl⟩ | ⟨x, rfl⟩)
  · exact ⟨isOpen_segS α y x, isClosed_segS α y x⟩
  · exact ⟨isOpen_leS α x, isClosed_leS α x⟩

private theorem summand_nhds_base (α : W0Space) (a : W0Summand α) (u : Set (W0Summand α))
    (hu : IsOpen u) (ha : a ∈ u) : ∃ v ∈ summandBase α, a ∈ v ∧ v ⊆ u := by
  obtain ⟨t, ht, rfl⟩ := isOpen_induced_iff.1 hu
  obtain ⟨V, hV, rfl⟩ := isOpen_induced_iff.1 ht
  have haV : a.1.1 ∈ V := ha
  obtain ⟨B, hB, haB, hBV⟩ := exists_seg_base hV haV
  have hαlt : α.1 < w0Top := lt_of_le_of_ne (le_w0Top _) (ne_top_of_mem α.2)
  have ha_le : a.1.1 ≤ α.1 := a.2
  have hay : a.1.1 < w0Top := lt_of_le_of_lt ha_le hαlt
  rcases hB with ⟨y', x', -, rfl⟩ | hB0
  · have hy'top : y' < w0Top := lt_trans haB.1 hay
    let y0 : W0Summand α :=
      ⟨⟨y', mem_W0_of_lt hy'top⟩, le_of_lt (lt_of_lt_of_le haB.1 ha_le)⟩
    have hmin : min x' α.1 ≤ α.1 := min_le_right _ _
    let x0 : W0Summand α :=
      ⟨⟨min x' α.1, mem_W0_of_lt (lt_of_le_of_lt hmin hαlt)⟩, hmin⟩
    refine ⟨{z : W0Summand α | y0 < z ∧ z ≤ x0}, Or.inl ⟨(y0, x0), rfl⟩, ?_, ?_⟩
    · exact ⟨haB.1, le_min haB.2 ha_le⟩
    · intro z hz
      have h1 : y' < z.1.1 := hz.1
      have h2 : z.1.1 ≤ min x' α.1 := hz.2
      exact hBV ⟨h1, le_trans h2 (min_le_left _ _)⟩
  · have h1 : B = {ordinalWZero} := Set.mem_singleton_iff.1 hB0
    subst h1
    have h0 : a.1.1 = ordinalWZero := Set.mem_singleton_iff.1 haB
    let z0 : W0Summand α :=
      ⟨⟨ordinalWZero, mem_W0_of_lt (Ordinal.omega_pos 1)⟩, zero_le_W α.1⟩
    refine ⟨{z : W0Summand α | z ≤ z0}, Or.inr ⟨z0, rfl⟩, ?_, ?_⟩
    · exact le_of_eq h0
    · intro z hz
      have h2 : z.1.1 ≤ ordinalWZero := hz
      have e : z.1.1 = ordinalWZero := le_antisymm h2 (zero_le_W _)
      exact hBV (Set.mem_singleton_iff.2 e)

private theorem summandBase_isBasis (α : W0Space) :
    TopologicalSpace.IsTopologicalBasis (summandBase α) :=
  TopologicalSpace.isTopologicalBasis_of_isOpen_of_nhds (fun v hv => (summandBase_clopen α v hv).1)
    (fun a u ha hu => summand_nhds_base α a u hu ha)

private theorem summand_regular (α : W0Space) : RegularSpace (W0Summand α) := by
  refine RegularSpace.of_exists_mem_nhds_isClosed_subset fun x s hs => ?_
  obtain ⟨v, hv, hxv, hvs⟩ := (summandBase_isBasis α).mem_nhds_iff.1 hs
  exact ⟨v, (summandBase_clopen α v hv).1.mem_nhds hxv, (summandBase_clopen α v hv).2, hvs⟩

/-- Every point of `W₀` below `α` lies below `ω₁`, and the set of such points is countable. -/
private theorem countable_le (α : W0Space) : {x : W0Space | x ≤ α}.Countable := by
  have hinj : Function.Injective (fun x : W0Space => x.1.1) :=
    fun x y h => Subtype.ext (Subtype.ext h)
  have hα : α.1.1 < Ordinal.omega 1 := lt_of_le_of_ne (Set.mem_Iic.1 α.1.2) α.2
  have hsucc : α.1.1 + 1 < Ordinal.omega 1 := (Cardinal.isSuccLimit_omega 1).add_one_lt hα
  refine ((Cardinal.countable_Iio_of_lt_omega_one hsucc).preimage hinj).mono ?_
  intro x hx
  have h : x.1.1 ≤ α.1.1 := hx
  exact lt_of_le_of_lt h (lt_add_one _)

private theorem countable_summand (α : W0Space) : Countable (W0Summand α) :=
  (countable_le α).to_subtype

private theorem summandBase_countable (α : W0Space) [Countable (W0Summand α)] :
    (summandBase α).Countable :=
  (Set.countable_range _).union (Set.countable_range _)

private theorem secondCountable_summand (α : W0Space) :
    Engelking.SecondCountable (W0Summand α) := by
  have := countable_summand α
  exact Engelking.secondCountable_iff.2
    ((summandBase_isBasis α).secondCountableTopology (summandBase_countable α))

private theorem isMetrizable_summand (α : W0Space) : Engelking.IsMetrizable (W0Summand α) := by
  have : T2Space OrdinalW := ordinalW_t2Space
  have := countable_summand α
  have : SecondCountableTopology (W0Summand α) :=
    Engelking.secondCountable_iff.1 (secondCountable_summand α)
  have : RegularSpace (W0Summand α) := summand_regular α
  exact Engelking.isMetrizable_iff_metrizableSpace.2 inferInstance

/-- The fibres of `f` are separated by the summands: two points of `X` with the same image
and the same summand index coincide. -/
private theorem sumProj_eq {p q : W0SumSpace} (hpq : W0SumProj p = W0SumProj q)
    (h : p.1 = q.1) : p = q :=
  Sigma.subtype_ext h hpq

/-- The cardinal of the ordinals of `W₀` is `ℵ₁`. -/
private theorem mk_W0Space : Cardinal.mk W0Space = Cardinal.aleph 1 := by
  let e : W0Space ≃ Set.Iio (Ordinal.omega 1) :=
    { toFun := fun x => ⟨x.1.1, Set.mem_Iio.2 (lt_of_le_of_ne (Set.mem_Iic.1 x.1.2) x.2)⟩
      invFun := fun β => ⟨⟨β.1, Set.mem_Iic.2 (le_of_lt (Set.mem_Iio.1 β.2))⟩,
        ne_of_lt (Set.mem_Iio.1 β.2)⟩
      left_inv := fun x => Subtype.ext (Subtype.ext rfl)
      right_inv := fun β => Subtype.ext rfl }
  rw [Cardinal.mk_congr e, Ordinal.cardinalMk_Iio, Ordinal.card_omega, Cardinal.lift_aleph,
    Ordinal.lift_one]

/-- The points of `W₀` that are `≥ y` form a set of cardinality `ℵ₁`. -/
private theorem mk_tail (y : W0Space) :
    Cardinal.mk {x : W0Space | y ≤ x} = Cardinal.aleph 1 := by
  have hy : y.1.1 < Ordinal.omega 1 := lt_of_le_of_ne (Set.mem_Iic.1 y.1.2) y.2
  have hinj : Function.Injective (fun x : W0Space => x.1.1) :=
    fun x x' h => Subtype.ext (Subtype.ext h)
  have hL : ({x : W0Space | x < y}).Countable :=
    (Cardinal.countable_Iio_of_lt_omega_one hy).preimage hinj
  have hU : ({x : W0Space | x < y} ∪ {x : W0Space | y ≤ x}) = univ := by
    ext x
    simp only [mem_union, Set.mem_ofPred_eq, mem_univ, iff_true]
    exact lt_or_ge x y
  have hD : Disjoint {x : W0Space | x < y} {x : W0Space | y ≤ x} := by
    rw [Set.disjoint_left]
    intro x hx hx'
    exact not_lt.2 (show y ≤ x from hx') (show x < y from hx)
  have hsum : Cardinal.mk W0Space =
      Cardinal.mk {x : W0Space | x < y} + Cardinal.mk {x : W0Space | y ≤ x} := by
    rw [← Cardinal.mk_univ, ← hU, Cardinal.mk_union_of_disjoint hD]
  have hLc : Cardinal.mk {x : W0Space | x < y} ≤ Cardinal.aleph0 :=
    Cardinal.mk_le_aleph0_iff.2 hL.to_subtype
  apply le_antisymm
  · rw [← mk_W0Space]
    exact Cardinal.mk_set_le _
  · by_contra hcon
    have hcon' : Cardinal.mk {x : W0Space | y ≤ x} < Cardinal.aleph 1 := not_le.1 hcon
    have h1 : Cardinal.mk {x : W0Space | y ≤ x} ≤ Cardinal.aleph0 :=
      Cardinal.lt_aleph_one_iff.1 hcon'
    have h2 : Cardinal.mk W0Space ≤ Cardinal.aleph0 := by
      rw [hsum]
      exact Cardinal.add_le_aleph0.2 ⟨hLc, h1⟩
    rw [mk_W0Space] at h2
    exact absurd h2 (not_le.2 Cardinal.aleph0_lt_aleph_one)

/-! ### The statements of Engelking 4.4.11 -/

/-- Engelking 4.4.11: each summand `X_α = {x ∈ W₀ : x ≤ α}` is an open subset of `Y = W₀`. -/
theorem isOpen_w0Summand_set (α : W0Space) : IsOpen {x : W0Space | x ≤ α} := by
  have hE : {x : W0Space | x ≤ α} = Subtype.val ⁻¹' {z : OrdinalW | z ≤ α.1} := rfl
  rw [hE]
  exact continuous_subtypeVal.isOpen_preimage _ (isOpen_le_W α.1)

/-- Engelking 4.4.11: each summand `X_α` is second-countable (in fact it is countable). -/
theorem secondCountable_w0Summand (α : W0Space) : Engelking.SecondCountable (W0Summand α) := by
  exact secondCountable_summand α

/-- Engelking 4.4.11: the map `f : X → Y` is surjective. -/
theorem surjective_w0SumProj : Function.Surjective W0SumProj := by
  intro y
  exact ⟨⟨y, ⟨y, le_refl y⟩⟩, rfl⟩

/-- Engelking 4.4.11: the map `f : X → Y` is an open mapping (continuous, and open on open sets). -/
theorem isOpenMapping_w0SumProj : Engelking.IsOpenMapping W0SumProj := by
  refine ⟨?_, fun U hU => ?_⟩
  · show Continuous (fun p : W0SumSpace => p.2.1)
    exact continuous_sigma_iff.2 fun α => continuous_subtypeVal
  · have hEq : W0SumProj '' U =
        ⋃ α : W0Space, (fun z : W0Summand α => z.1) '' (Sigma.mk α ⁻¹' U) := by
      ext y
      simp only [mem_image, mem_iUnion]
      constructor
      · rintro ⟨p, hp, rfl⟩
        exact ⟨p.1, p.2, hp, rfl⟩
      · rintro ⟨α, z, hz, rfl⟩
        exact ⟨⟨α, z⟩, hz, rfl⟩
    rw [hEq]
    refine isOpen_iUnion fun α => ?_
    have hopen : IsOpen (Sigma.mk α ⁻¹' U : Set (W0Summand α)) :=
      (continuous_sigmaMk (i := α)).isOpen_preimage U hU
    exact (isOpen_w0Summand_set α).isOpenMap_subtypeVal _ hopen

/-- Engelking 4.4.11: the sum `X` is metrizable. -/
theorem isMetrizable_w0SumSpace : Engelking.IsMetrizable W0SumSpace :=
  (Engelking.isMetrizable_sigma_iff (fun α : W0Space => W0Summand α)).2 isMetrizable_summand

/-- Engelking 4.4.11: `Y = W₀` is not metrizable. -/
theorem not_isMetrizable_w0Space : ¬ Engelking.IsMetrizable W0Space := by
  intro h
  exact not_isCompactSpace_ordinalW0
    ((Engelking.isCompactSpace_iff_isCountablyCompactSpace_iff_isSequentiallyCompactSpace_of_isMetrizable
      h).1.2 isCountablyCompactSpace_ordinalW0)

/-- Engelking 4.4.11: `Y = W₀` is countably compact. -/
theorem isCountablyCompactSpace_w0Space : Engelking.IsCountablyCompactSpace W0Space :=
  isCountablyCompactSpace_ordinalW0

/-- Engelking 4.4.11: `Y = W₀` is not compact. -/
theorem not_isCompactSpace_w0Space : ¬ Engelking.IsCompactSpace W0Space :=
  not_isCompactSpace_ordinalW0

/-- Engelking 4.4.11: every fibre `f⁻¹(y)` of `f` is a discrete subspace of `X`. Together with the
cardinality statement below, this says that each fibre is homeomorphic to the discrete space `D(ℵ₁)`
(any two discrete spaces of cardinality `ℵ₁` are homeomorphic). -/
theorem discreteTopology_w0SumProj_fibre (y : W0Space) :
    DiscreteTopology ↥(W0SumProj ⁻¹' {y}) := by
  rw [discreteTopology_iff_isOpen_singleton]
  rintro ⟨p, hp⟩
  have hp' : W0SumProj p = y := hp
  have hS : IsOpen (Sigma.fst ⁻¹' {p.1} : Set W0SumSpace) := isOpen_sigma_fst_preimage _
  have hE : ({⟨p, hp⟩} : Set ↥(W0SumProj ⁻¹' {y})) =
      Subtype.val ⁻¹' (Sigma.fst ⁻¹' {p.1}) := by
    ext ⟨q, hq⟩
    constructor
    · intro h
      have h' : (⟨q, hq⟩ : ↥(W0SumProj ⁻¹' {y})) = ⟨p, hp⟩ := h
      exact congrArg (fun z : ↥(W0SumProj ⁻¹' {y}) => z.1.1) h'
    · intro h
      have hq' : W0SumProj q = y := hq
      have hpq : W0SumProj q = W0SumProj p := hq'.trans hp'.symm
      exact Subtype.ext (sumProj_eq hpq h)
  rw [hE]
  exact hS.preimage continuous_subtypeVal

/-- A point of the fibre over `y` lies in a summand `X_α` with `y ≤ α`. -/
private theorem le_of_mem_fibre {y : W0Space} (q : ↥(W0SumProj ⁻¹' {y})) : y ≤ q.1.1 := by
  have hq : W0SumProj q.1 = y := q.2
  exact le_trans (le_of_eq hq.symm) q.1.2.2

/-- Engelking 4.4.11: every fibre `f⁻¹(y)` of `f` has cardinality `ℵ₁`. -/
theorem mk_w0SumProj_fibre (y : W0Space) :
    Cardinal.mk ↥(W0SumProj ⁻¹' {y}) = Cardinal.aleph 1 := by
  have h1 : Cardinal.mk ↥(W0SumProj ⁻¹' {y}) ≤ Cardinal.mk {x : W0Space | y ≤ x} := by
    refine Cardinal.mk_le_of_injective (f := fun q : ↥(W0SumProj ⁻¹' {y}) =>
      (⟨q.1.1, le_of_mem_fibre q⟩ : ↥{x : W0Space | y ≤ x})) ?_
    · intro q q' h
      have hf : q.1.1 = q'.1.1 := congrArg Subtype.val h
      have hp : W0SumProj q.1 = W0SumProj q'.1 :=
        (show W0SumProj q.1 = y from q.2).trans (show W0SumProj q'.1 = y from q'.2).symm
      exact Subtype.ext (sumProj_eq hp hf)
  have h2 : Cardinal.mk {x : W0Space | y ≤ x} ≤ Cardinal.mk ↥(W0SumProj ⁻¹' {y}) := by
    refine Cardinal.mk_le_of_injective (f := fun α : ↥{x : W0Space | y ≤ x} =>
      (⟨⟨α.1, ⟨y, α.2⟩⟩, rfl⟩ : ↥(W0SumProj ⁻¹' {y}))) ?_
    intro α α' h
    apply Subtype.ext
    exact congrArg (fun q : ↥(W0SumProj ⁻¹' {y}) => q.1.1) h
  exact le_antisymm (h1.trans_eq (mk_tail y)) (by rw [← mk_tail y]; exact h2)

end Engelking

end I4_4_11

section I4_4_13

open Set Topology
namespace Engelking

universe u

/-- Engelking 4.4.13. If a metrizable space `X` is mapped perfectly onto a space `Y`, then every open
cover of `Y` has an open locally finite refinement. Here a refinement is an unindexed family of sets
(D1), and each of its members lies in some member of the cover. -/
theorem exists_isOpenCoverSet_locallyFiniteSet_refinement_of_isPerfectMapping
    {X : Type u} [TopologicalSpace X] {Y : Type u} [TopologicalSpace Y]
    (f : X → Y) (hX : IsMetrizable X) (hf : IsPerfectMapping f) (hsurj : Function.Surjective f) :
    ∀ 𝒱 : Set (Set Y), IsOpenCoverSet 𝒱 →
      ∃ 𝒲 : Set (Set Y), IsOpenCoverSet 𝒲 ∧ LocallyFiniteSet 𝒲 ∧ ∀ W ∈ 𝒲, ∃ V ∈ 𝒱, W ⊆ V := by
  classical
  intro 𝒱 h𝒱
  -- Step 1: the open cover `{f⁻¹(V)}` of `X` has a locally finite open refinement (Stone).
  have hfpre : IsOpenCover (fun V : 𝒱 => f ⁻¹' (V : Set Y)) :=
    ⟨eq_univ_of_forall fun x => by
      have hy : f x ∈ ⋃₀ 𝒱 := by rw [h𝒱.1]; exact mem_univ _
      obtain ⟨A, hA, hyA⟩ := mem_sUnion.1 hy
      exact mem_iUnion.2 ⟨⟨A, hA⟩, hyA⟩,
     fun V => (h𝒱.2 V.1 V.2).preimage hf.2.1.1⟩
  -- The cover `𝒱` of `Y` itself, indexed by its own members.
  have hYcov : IsOpenCover (fun V : 𝒱 => (V : Set Y)) :=
    ⟨eq_univ_of_forall fun y => by
      have hy : y ∈ ⋃₀ 𝒱 := by rw [h𝒱.1]; exact mem_univ _
      obtain ⟨A, hA, hyA⟩ := mem_sUnion.1 hy
      exact mem_iUnion.2 ⟨⟨A, hA⟩, hyA⟩,
     fun V => h𝒱.2 V.1 V.2⟩
  -- Step 2: every open cover of `Y` has a locally finite closed refinement.
  have hclosed : ∀ (S : Type u) (V : S → Set Y), IsOpenCover V →
      ∃ (T : Type u) (F : T → Set Y), IsClosedCover F ∧ IsRefinement F V ∧ LocallyFiniteFamily F := by
    intro S V hV
    have hU : IsOpenCover (fun s => f ⁻¹' V s) :=
      ⟨eq_univ_of_forall fun x => by
        have hy : f x ∈ ⋃ s, V s := by rw [hV.1]; exact mem_univ _
        obtain ⟨s, hs⟩ := mem_iUnion.1 hy
        exact mem_iUnion.2 ⟨s, hs⟩,
       fun s => (hV.2 s).preimage hf.2.1.1⟩
    obtain ⟨T, W, hWcov, hWref, hWlf, -⟩ := exists_openRefinement_locallyFinite_sigmaDiscrete hX _ hU
    -- `X` is normal, being metrizable.
    have : TopologicalSpace.MetrizableSpace X := isMetrizable_iff_metrizableSpace.1 hX
    have hXn : IsNormalSpace X := isNormalSpace_iff_t4Space.2 inferInstance
    -- Point-finiteness of `W` follows from local finiteness.
    have hpf : PointFinite W := fun x => by
      obtain ⟨N, hN, hfin⟩ := hWlf x
      exact hfin.subset fun t ht => ⟨x, hN.2, ht⟩
    -- Step 3: shrink `W` to an open cover `Z` with `closure (Z t) ⊆ W t` (1.5.18).
    obtain ⟨Z, hZcov', hZcl⟩ := exists_isOpenCover_closure_subset_of_pointFinite hXn W hWcov hpf
    have hZcov : ⋃ t, Z t = univ := hZcov'.1
    -- The closed sets `closure (Z t)` in `X`, and their images in `Y`.
    have hGlf : LocallyFiniteFamily (fun t => closure (Z t)) := by
      intro x
      obtain ⟨N, hN, hfin⟩ := hWlf x
      exact ⟨N, hN, hfin.subset fun t ⟨y, hyN, hyG⟩ => ⟨y, hyN, hZcl t hyG⟩⟩
    refine ⟨T, fun t => f '' closure (Z t), ⟨?_, ?_⟩, ?_, ?_⟩
    · -- covering of `Y`, using surjectivity of `f`
      refine eq_univ_of_forall fun y => ?_
      obtain ⟨x, rfl⟩ := hsurj y
      have hx : x ∈ ⋃ t, Z t := by rw [hZcov]; exact mem_univ x
      obtain ⟨t, ht⟩ := mem_iUnion.1 hx
      exact mem_iUnion.2 ⟨t, mem_image_of_mem f (subset_closure ht)⟩
    · intro t
      exact hf.2.1.2 _ isClosed_closure
    · intro t
      obtain ⟨s, hs⟩ := hWref t
      refine ⟨s, ?_⟩
      rintro _ ⟨x, hx, rfl⟩
      exact hs (hZcl t hx)
    · exact locallyFiniteFamily_image_of_isPerfectMapping hf hGlf
  -- Step 4: convert the closed refinement into an open locally finite refinement (4.4.12).
  obtain ⟨T, V', hV'cov, hV'ref, hV'lf⟩ :=
    exists_locallyFiniteOpenRefinement_of_locallyFiniteClosedRefinement hclosed _ _ hYcov
  refine ⟨range V', ⟨?_, ?_⟩, ?_, ?_⟩
  · unfold IsCoverSet
    rw [sUnion_range]
    exact hV'cov.1
  · rintro _ ⟨t, rfl⟩
    exact hV'cov.2 t
  · intro x
    obtain ⟨N, hN, hfin⟩ := hV'lf x
    refine ⟨N, hN, ?_⟩
    refine (hfin.image (fun t => (⟨V' t, t, rfl⟩ : ↥(range V')))).subset ?_
    rintro ⟨_, t, rfl⟩ ⟨y, hyN, hyA⟩
    exact ⟨t, ⟨y, hyN, hyA⟩, rfl⟩
  · rintro _ ⟨t, rfl⟩
    obtain ⟨s, hs⟩ := hV'ref t
    exact ⟨s.1, s.2, hs⟩

end Engelking

end I4_4_13

section I4_4_14

open Set Topology
namespace Engelking

universe u

/-- Engelking 4.4.14. Remark on the proof of 4.4.13: the argument there uses only that the domain
`X` is normal and that every open cover of `X` has a locally finite open refinement, not that `X`
is metrizable. Stated as a theorem: if `X` is normal, every open cover of `X` has a locally finite
open refinement, and `f : X → Y` is a perfect mapping onto `Y`, then every open cover of `Y` has a
locally finite open refinement. -/
theorem exists_locallyFiniteOpenRefinement_of_isPerfectMapping_onto
    {X Y : Type u} [TopologicalSpace X] [TopologicalSpace Y]
    (hnormal : IsNormalSpace X)
    (hrefine : ∀ (S : Type u) (U : S → Set X), IsOpenCover U →
      ∃ (T : Type u) (V : T → Set X), IsOpenCover V ∧ IsRefinement V U ∧ LocallyFiniteFamily V)
    {f : X → Y} (hf : IsPerfectMapping f) (hsurj : Function.Surjective f) :
    ∀ (S : Type u) (V : S → Set Y), IsOpenCover V →
      ∃ (T : Type u) (W : T → Set Y), IsOpenCover W ∧ IsRefinement W V ∧ LocallyFiniteFamily W := by
  classical
  -- Step 1: every open cover of `Y` has a locally finite closed refinement. This is the
  -- argument of 4.4.13, with the Stone theorem replaced by the hypothesis `hrefine`.
  have hclosed : ∀ (S : Type u) (V : S → Set Y), IsOpenCover V →
      ∃ (T : Type u) (F : T → Set Y), IsClosedCover F ∧ IsRefinement F V ∧ LocallyFiniteFamily F := by
    intro S V hV
    -- Pull the cover back to `X`.
    have hU : IsOpenCover (fun s => f ⁻¹' V s) :=
      ⟨eq_univ_of_forall fun x => by
        have hy : f x ∈ ⋃ s, V s := by rw [hV.1]; exact mem_univ _
        obtain ⟨s, hs⟩ := mem_iUnion.1 hy
        exact mem_iUnion.2 ⟨s, hs⟩,
       fun s => (hV.2 s).preimage hf.2.1.1⟩
    -- `X` has a locally finite open refinement by hypothesis.
    obtain ⟨T, W, hWcov, hWref, hWlf⟩ := hrefine S _ hU
    -- Point-finiteness of `W` follows from local finiteness.
    have hpf : PointFinite W := fun x => by
      obtain ⟨N, hN, hfin⟩ := hWlf x
      exact hfin.subset fun t ht => ⟨x, hN.2, ht⟩
    -- Shrink `W` to an open cover `Z` with `closure (Z t) ⊆ W t` (1.5.18, using normality).
    obtain ⟨Z, hZcov', hZcl⟩ := exists_isOpenCover_closure_subset_of_pointFinite hnormal W hWcov hpf
    have hZcov : ⋃ t, Z t = univ := hZcov'.1
    -- The closures of the `Z t` form a locally finite closed family in `X`.
    have hGlf : LocallyFiniteFamily (fun t => closure (Z t)) := by
      intro x
      obtain ⟨N, hN, hfin⟩ := hWlf x
      exact ⟨N, hN, hfin.subset fun t ⟨y, hyN, hyG⟩ => ⟨y, hyN, hZcl t hyG⟩⟩
    refine ⟨T, fun t => f '' closure (Z t), ⟨?_, ?_⟩, ?_, ?_⟩
    · -- The images cover `Y`, by surjectivity of `f`.
      refine eq_univ_of_forall fun y => ?_
      obtain ⟨x, rfl⟩ := hsurj y
      have hx : x ∈ ⋃ t, Z t := by rw [hZcov]; exact mem_univ x
      obtain ⟨t, ht⟩ := mem_iUnion.1 hx
      exact mem_iUnion.2 ⟨t, mem_image_of_mem f (subset_closure ht)⟩
    · -- Each image is closed, since `f` is a closed mapping.
      intro t
      exact hf.2.1.2 _ isClosed_closure
    · -- Refinement of `V`.
      intro t
      obtain ⟨s, hs⟩ := hWref t
      refine ⟨s, ?_⟩
      rintro _ ⟨x, hx, rfl⟩
      exact hs (hZcl t hx)
    · -- Local finiteness is preserved by images under the perfect mapping `f` (3.10.11).
      exact locallyFiniteFamily_image_of_isPerfectMapping hf hGlf
  -- Step 2: convert the closed refinement into an open locally finite one (4.4.12).
  exact exists_locallyFiniteOpenRefinement_of_locallyFiniteClosedRefinement hclosed

end Engelking

end I4_4_14

section I4_4_5

open Set Topology
namespace Engelking

universe u

/-- A subfamily of a locally finite family (termwise smaller sets) is locally finite. -/
private theorem lf_of_subfamily {X : Type u} [TopologicalSpace X] {S : Type*} {A B : S → Set X}
    (hA : LocallyFiniteFamily A) (hBA : ∀ s, B s ⊆ A s) : LocallyFiniteFamily B := by
  intro x
  obtain ⟨U, hU, hfin⟩ := hA x
  refine ⟨U, hU, hfin.subset ?_⟩
  rintro s ⟨y, hyU, hys⟩
  exact ⟨y, hyU, hBA s hys⟩

/-- Key step: in a regular space with a base `B = ⋃ₙ F n` (each `F n` locally finite), every open
set `W` is a union of a sequence of open sets whose closures lie in `W`. -/
private theorem exists_open_decomp {X : Type u} [TopologicalSpace X] {B : Set (Set X)}
    (hreg : IsRegularSpace X) (hB : IsBase B) {F : ℕ → Set (Set X)}
    (hF : ∀ n, LocallyFiniteSet (F n)) (hBeq : B = ⋃ n, F n) (W : Set X) (hW : IsOpen W) :
    ∃ W' : ℕ → Set X, (∀ n, IsOpen (W' n)) ∧ W = ⋃ n, W' n ∧ ∀ n, closure (W' n) ⊆ W := by
  classical
  obtain ⟨hBopen, hBsplit⟩ := hB
  obtain ⟨-, hsep⟩ := hreg
  -- Every point of `W` lies in a basic set from some `F n` whose closure is inside `W`.
  have hcov : ∀ x ∈ W, ∃ n, ∃ V ∈ F n, x ∈ V ∧ closure V ⊆ W := by
    intro x hx
    obtain ⟨U₁, U₂, hU₁, hU₂, hxU₁, hWU₂, hdisj⟩ :=
      hsep x Wᶜ hW.isClosed_compl (fun h => h hx)
    have hd : Disjoint U₁ U₂ := Set.disjoint_iff_inter_eq_empty.2 hdisj
    have hcl : closure U₁ ⊆ W := by
      have h1 : closure U₁ ⊆ U₂ᶜ :=
        closure_minimal (fun y hy hy2 => Set.disjoint_left.1 hd hy hy2) hU₂.isClosed_compl
      have h2 : U₂ᶜ ⊆ W := fun y hy => by
        by_contra hyW
        exact hy (hWU₂ hyW)
      exact h1.trans h2
    obtain ⟨A, hAB, hUA⟩ := hBsplit U₁ hU₁ ⟨x, hxU₁⟩
    have hxA : x ∈ ⋃₀ A := by
      rw [← hUA]
      exact hxU₁
    obtain ⟨V, hVA, hxV⟩ := Set.mem_sUnion.1 hxA
    have hVU₁ : V ⊆ U₁ := by
      rw [hUA]
      exact Set.subset_sUnion_of_mem hVA
    have hVB : V ∈ B := hAB hVA
    rw [hBeq] at hVB
    obtain ⟨n, hn⟩ := Set.mem_iUnion.1 hVB
    exact ⟨n, V, hn, hxV, (closure_mono hVU₁).trans hcl⟩
  refine ⟨fun n => ⋃ s : F n, (if closure (s : Set X) ⊆ W then (s : Set X) else ∅), ?_, ?_, ?_⟩
  · -- Each `W' n` is open: it is a union of members of the base (or empty sets).
    intro n
    refine isOpen_iUnion fun s => ?_
    have hsB : (s : Set X) ∈ B := by
      rw [hBeq]
      exact Set.mem_iUnion.2 ⟨n, s.2⟩
    split_ifs
    · exact hBopen _ hsB
    · exact isOpen_empty
  · -- The union of the `W' n` is `W`.
    apply Set.Subset.antisymm
    · intro x hx
      obtain ⟨n, V, hVn, hxV, hcl⟩ := hcov x hx
      refine Set.mem_iUnion.2 ⟨n, Set.mem_iUnion.2 ⟨⟨V, hVn⟩, ?_⟩⟩
      simp [hcl, hxV]
    · intro x hx
      obtain ⟨n, hxn⟩ := Set.mem_iUnion.1 hx
      obtain ⟨s, hs⟩ := Set.mem_iUnion.1 hxn
      split_ifs at hs with hcl
      · exact hcl (subset_closure hs)
      · simp at hs
  · -- Closures: by local finiteness (1.1.11) the closure of the union is the union of closures.
    intro n
    dsimp only
    have hloc : LocallyFiniteFamily
        (fun s : F n => if closure (s : Set X) ⊆ W then (s : Set X) else ∅) :=
      lf_of_subfamily (hF n) fun s => by
        split_ifs
        · exact subset_rfl
        · exact Set.empty_subset _
    refine (closure_iUnion_eq_iUnion_closure_of_locallyFiniteFamily _ hloc).subset.trans ?_
    refine Set.iUnion_subset fun s => ?_
    split_ifs with h
    · exact h
    · simp

/-- Engelking 4.4.5. A regular space that has a base which is σ-locally finite is perfectly normal. -/
theorem isPerfectlyNormal_of_isRegularSpace_of_exists_isBase_isSigmaLocallyFiniteSet
    {X : Type u} [TopologicalSpace X] (hreg : IsRegularSpace X)
    (hbase : ∃ B : Set (Set X), IsBase B ∧ IsSigmaLocallyFiniteSet B) :
    IsPerfectlyNormal X := by
  obtain ⟨B, hB, F, hF, hBeq⟩ := hbase
  have hT1 : T1Space X := by
    obtain ⟨h1, -⟩ := hreg
    exact h1
  unfold IsPerfectlyNormal
  refine ⟨isNormalSpace_of_forall_exists_seq_closure_subset hT1 ?_, ?_⟩
  · intro K W _ hW hKW
    obtain ⟨W', hW'o, hWeq, hW'c⟩ := exists_open_decomp hreg hB hF hBeq W hW
    exact ⟨W', hW'o, by rw [← hWeq]; exact hKW, hW'c⟩
  · intro K hK
    obtain ⟨W', -, hWeq, hW'c⟩ := exists_open_decomp hreg hB hF hBeq Kᶜ hK.isOpen_compl
    have hset : K = ⋂ n, (closure (W' n))ᶜ := by
      ext x
      simp only [Set.mem_iInter, Set.mem_compl_iff]
      constructor
      · intro hx n hcl
        exact (hW'c n hcl) hx
      · intro hx
        by_contra hxK
        have hxW : x ∈ Kᶜ := hxK
        rw [hWeq] at hxW
        obtain ⟨n, hn⟩ := Set.mem_iUnion.1 hxW
        exact hx n (subset_closure hn)
    rw [hset]
    exact IsGδ.iInter_of_isOpen fun n => isClosed_closure.isOpen_compl

end Engelking

end I4_4_5

section I4_4_7

open Set Topology
namespace Engelking

universe u

/-! ### Auxiliary material for the Nagata–Smirnov theorem.

The strategy follows the book: in a perfectly normal space every open set is a cozero set, so each
basic set `U` carries a continuous `g U : X → ℝ` with `U = {x | 0 < g U x}`. For each level `n` of
the σ-locally finite base, the locally finite sum `∑ᶠ_{U ∈ F n} |g U x - g U y|` is a continuous
pseudo-distance on `X`; a series of capped versions of these gives a single metric inducing the
topology of `X`. -/

/-- Cozero representation of an open set in a perfectly normal space. -/
private theorem exists_cont_pos_iff_mem {X : Type u} [TopologicalSpace X] (hX : IsPerfectlyNormal X)
    {U : Set X} (hU : IsOpen U) :
    ∃ g : X → ℝ, Continuous g ∧ (∀ x, 0 ≤ g x) ∧ ∀ x, 0 < g x ↔ x ∈ U := by
  have hF : IsFsigma U := isFsigma_iff_isGδ_compl.2 (hX.2 _ hU.isClosed_compl)
  obtain ⟨f, hf, hfU⟩ := (isOpen_and_isFsigma_iff_exists_continuous_preimage_Ioc hX.1 U).1 ⟨hU, hF⟩
  refine ⟨fun x => (f x : ℝ), continuous_subtypeVal.comp hf, fun x => (f x).2.1, fun x => ?_⟩
  rw [hfU, mem_preimage, mem_Ioc]
  constructor
  · intro h
    exact ⟨by exact_mod_cast h, unitInterval.le_one'⟩
  · rintro ⟨h1, -⟩
    exact_mod_cast h1

/-- Every open set of a perfectly normal space has a continuous cozero function (uniform choice). -/
private theorem exists_fun_all {X : Type u} [TopologicalSpace X] (hX : IsPerfectlyNormal X) :
    ∃ g : Set X → X → ℝ, ∀ U : Set X, IsOpen U →
      Continuous (g U) ∧ (∀ x, 0 ≤ g U x) ∧ ∀ x, (0 < g U x ↔ x ∈ U) := by
  have h : ∀ U : Set X, ∃ g : X → ℝ, IsOpen U →
      (Continuous g ∧ (∀ x, 0 ≤ g x) ∧ ∀ x, (0 < g x ↔ x ∈ U)) := by
    intro U
    by_cases hU : IsOpen U
    · obtain ⟨g, h1, h2, h3⟩ := exists_cont_pos_iff_mem hX hU
      exact ⟨g, fun _ => ⟨h1, h2, h3⟩⟩
    · exact ⟨fun _ => 0, fun h' => absurd h' hU⟩
  choose g hg using h
  exact ⟨g, hg⟩

/-- A point lies in only finitely many members of a locally finite family. -/
private theorem finite_mem_of_locallyFiniteSet {X : Type u} [TopologicalSpace X]
    {S : Set (Set X)} (hS : LocallyFiniteSet S) (x : X) :
    {U : S | x ∈ U.1}.Finite := by
  obtain ⟨V, hV, hfin⟩ := hS x
  exact hfin.subset fun U hU => ⟨x, hV.2, hU⟩

/-- The finite-support property of a finite sum of two finitely supported functions. -/
private theorem hasFiniteSupport_add {α : Type*} {f g : α → ℝ}
    (hf : Function.HasFiniteSupport f) (hg : Function.HasFiniteSupport g) :
    Function.HasFiniteSupport (fun a => f a + g a) := by
  refine (Set.Finite.union hf hg).subset ?_
  intro a ha
  rw [Function.mem_support] at ha
  by_contra hc
  simp only [Set.mem_union, Function.mem_support, not_or, not_not] at hc
  exact ha (by simp [hc.1, hc.2])

/-- Pairwise finite support of the family `|g U x - g U y|`. -/
private theorem hasFiniteSupport_pair {X : Type u} [TopologicalSpace X] {S : Set (Set X)}
    (hS : LocallyFiniteSet S) (g : Set X → X → ℝ)
    (hz : ∀ U ∈ S, ∀ x, x ∉ U → g U x = 0) (x y : X) :
    Function.HasFiniteSupport (fun U : S => |g U.1 x - g U.1 y|) := by
  refine ((finite_mem_of_locallyFiniteSet hS x).union
    (finite_mem_of_locallyFiniteSet hS y)).subset ?_
  intro U hU
  rw [Function.mem_support] at hU
  by_contra hc
  simp only [Set.mem_union, Set.mem_ofPred_eq, not_or] at hc
  exact hU (by simp [hz U.1 U.2 x hc.1, hz U.1 U.2 y hc.2])

/-- The local (level) pseudo-distance `∑ᶠ_{U ∈ S} |g U x - g U y|`. -/
private noncomputable def nagataLev {X : Type u} (g : Set X → X → ℝ) (S : Set (Set X)) (x y : X) : ℝ :=
  ∑ᶠ U : S, |g U.1 x - g U.1 y|

private theorem nagataLev_nonneg {X : Type u} (g : Set X → X → ℝ) (S : Set (Set X)) (x y : X) :
    0 ≤ nagataLev g S x y :=
  finsum_nonneg fun _ => abs_nonneg _

private theorem nagataLev_self {X : Type u} (g : Set X → X → ℝ) (S : Set (Set X)) (x : X) :
    nagataLev g S x x = 0 := by
  simp [nagataLev]

private theorem nagataLev_symm {X : Type u} (g : Set X → X → ℝ) (S : Set (Set X)) (x y : X) :
    nagataLev g S x y = nagataLev g S y x :=
  finsum_congr fun _ => abs_sub_comm _ _

private theorem nagataLev_triangle {X : Type u} [TopologicalSpace X] {S : Set (Set X)}
    (hS : LocallyFiniteSet S) (g : Set X → X → ℝ)
    (hz : ∀ U ∈ S, ∀ x, x ∉ U → g U x = 0) (x y z : X) :
    nagataLev g S x z ≤ nagataLev g S x y + nagataLev g S y z := by
  unfold nagataLev
  rw [← finsum_add_distrib (hasFiniteSupport_pair hS g hz x y) (hasFiniteSupport_pair hS g hz y z)]
  exact finsum_le_finsum (hasFiniteSupport_pair hS g hz x z)
    (hasFiniteSupport_add (hasFiniteSupport_pair hS g hz x y) (hasFiniteSupport_pair hS g hz y z))
    (fun U => abs_sub_le _ _ _)

/-- The local pseudo-distance is jointly continuous on `X × X`. -/
private theorem nagataLev_continuous {X : Type u} [TopologicalSpace X] {S : Set (Set X)}
    (hS : LocallyFiniteSet S) (g : Set X → X → ℝ)
    (hc : ∀ U ∈ S, Continuous (g U)) (hz : ∀ U ∈ S, ∀ x, x ∉ U → g U x = 0) :
    Continuous fun p : X × X => nagataLev g S p.1 p.2 := by
  unfold nagataLev
  refine continuous_finsum (fun U => ?_) ?_
  · exact (((hc U.1 U.2).comp continuous_fst).sub
      ((hc U.1 U.2).comp continuous_snd)).abs
  · intro p
    obtain ⟨V1, hV1, hfin1⟩ := hS p.1
    obtain ⟨V2, hV2, hfin2⟩ := hS p.2
    refine ⟨V1 ×ˢ V2, (hV1.1.prod hV2.1).mem_nhds (Set.mk_mem_prod hV1.2 hV2.2), ?_⟩
    refine (hfin1.union hfin2).subset ?_
    rintro U ⟨q, hq, hqt⟩
    rw [Function.mem_support] at hq
    by_cases h1 : q.1 ∈ U.1
    · exact Or.inl ⟨q.1, hqt.1, h1⟩
    · have h2 : q.2 ∈ U.1 := by
        by_contra h2
        exact hq (by simp [hz U.1 U.2 q.1 h1, hz U.1 U.2 q.2 h2])
      exact Or.inr ⟨q.2, hqt.2, h2⟩

/-- The triangle inequality survives capping both sides at `1`. -/
private theorem min_one_triangle {a b c : ℝ} (hb : 0 ≤ b) (hc : 0 ≤ c) (h : a ≤ b + c) :
    min 1 a ≤ min 1 b + min 1 c := by
  rcases le_total 1 b with h1 | h1
  · have e1 : min 1 b = 1 := min_eq_left h1
    have e2 : min 1 a ≤ 1 := min_le_left 1 a
    have e3 : 0 ≤ min 1 c := le_min zero_le_one hc
    linarith
  · rcases le_total 1 c with h2 | h2
    · have e1 : min 1 c = 1 := min_eq_left h2
      have e2 : min 1 a ≤ 1 := min_le_left 1 a
      have e3 : 0 ≤ min 1 b := le_min zero_le_one hb
      linarith
    · rw [min_eq_right h1, min_eq_right h2]
      exact le_trans (min_le_right 1 a) h

/-- The series `∑ₙ 2^{-(n+1)} min(1, ρₙ(x,y))` of the levels `F n`. -/
private noncomputable def nagataMet {X : Type u} (g : Set X → X → ℝ) (F : ℕ → Set (Set X))
    (x y : X) : ℝ :=
  ∑' n : ℕ, (1 / 2 : ℝ) ^ (n + 1) * min 1 (nagataLev g (F n) x y)

private theorem summable_nagataMet_term {X : Type u} (g : Set X → X → ℝ) (F : ℕ → Set (Set X))
    (x y : X) :
    Summable fun n : ℕ => (1 / 2 : ℝ) ^ (n + 1) * min 1 (nagataLev g (F n) x y) := by
  have hgeo : Summable (fun n : ℕ => (1 / 2 : ℝ) ^ (n + 1)) := by
    simpa only [pow_succ] using summable_geometric_two.mul_right (1 / 2 : ℝ)
  refine Summable.of_nonneg_of_le (fun n => ?_) (fun n => ?_) hgeo
  · exact mul_nonneg (by positivity) (le_min zero_le_one (nagataLev_nonneg _ _ x y))
  · exact mul_le_of_le_one_right (by positivity) (min_le_left _ _)

private theorem nagataMet_term_le {X : Type u} (g : Set X → X → ℝ) (F : ℕ → Set (Set X))
    (x y : X) (n : ℕ) :
    (1 / 2 : ℝ) ^ (n + 1) * min 1 (nagataLev g (F n) x y) ≤ nagataMet g F x y :=
  (summable_nagataMet_term g F x y).le_tsum n fun j _ =>
    mul_nonneg (by positivity) (le_min zero_le_one (nagataLev_nonneg _ _ x y))

private theorem nagataMet_nonneg {X : Type u} (g : Set X → X → ℝ) (F : ℕ → Set (Set X))
    (x y : X) : 0 ≤ nagataMet g F x y :=
  tsum_nonneg fun n => mul_nonneg (by positivity) (le_min zero_le_one (nagataLev_nonneg _ _ x y))

private theorem nagataMet_self {X : Type u} (g : Set X → X → ℝ) (F : ℕ → Set (Set X)) (x : X) :
    nagataMet g F x x = 0 := by
  unfold nagataMet
  simp [nagataLev_self]

private theorem nagataMet_symm {X : Type u} (g : Set X → X → ℝ) (F : ℕ → Set (Set X))
    (x y : X) : nagataMet g F x y = nagataMet g F y x := by
  unfold nagataMet
  exact tsum_congr fun n => by rw [nagataLev_symm]

private theorem nagataMet_triangle {X : Type u} [TopologicalSpace X] {F : ℕ → Set (Set X)}
    (hF : ∀ n, LocallyFiniteSet (F n)) (g : Set X → X → ℝ)
    (hz : ∀ n, ∀ U ∈ F n, ∀ x, x ∉ U → g U x = 0) (x y z : X) :
    nagataMet g F x z ≤ nagataMet g F x y + nagataMet g F y z := by
  have hs1 := summable_nagataMet_term g F x y
  have hs2 := summable_nagataMet_term g F y z
  unfold nagataMet
  rw [← hs1.tsum_add hs2]
  refine Summable.tsum_le_tsum (fun n => ?_) (summable_nagataMet_term g F x z) (hs1.add hs2)
  rw [← mul_add]
  exact mul_le_mul_of_nonneg_left
    (min_one_triangle (nagataLev_nonneg _ _ _ _) (nagataLev_nonneg _ _ _ _)
      (nagataLev_triangle (hF n) (g) (hz n) x y z)) (by positivity)

private theorem nagataMet_continuous_right {X : Type u} [TopologicalSpace X] {F : ℕ → Set (Set X)}
    (hF : ∀ n, LocallyFiniteSet (F n)) (g : Set X → X → ℝ)
    (hc : ∀ n, ∀ U ∈ F n, Continuous (g U))
    (hz : ∀ n, ∀ U ∈ F n, ∀ x, x ∉ U → g U x = 0) (x : X) :
    Continuous fun y => nagataMet g F x y := by
  have hgeo : Summable (fun n : ℕ => (1 / 2 : ℝ) ^ (n + 1)) := by
    simpa only [pow_succ] using summable_geometric_two.mul_right (1 / 2 : ℝ)
  unfold nagataMet
  refine continuous_tsum (fun n => ?_) hgeo (fun n y => ?_)
  · have hl : Continuous fun y => nagataLev g (F n) x y :=
      (nagataLev_continuous (hF n) g (hc n) (hz n)).comp (continuous_const.prodMk continuous_id)
    fun_prop
  · rw [Real.norm_of_nonneg (mul_nonneg (by positivity)
      (le_min zero_le_one (nagataLev_nonneg _ _ _ _)))]
    exact mul_le_of_le_one_right (by positivity) (min_le_left _ _)

/-- Separation: for an open `U ∋ x`, some level `n` and some `ε > 0` make the capped distance from `x`
to every point outside `U` at least `ε`. -/
private theorem exists_levelBound {X : Type u} [TopologicalSpace X] {B : Set (Set X)}
    (hB : IsBase B) {F : ℕ → Set (Set X)} (hF : ∀ n, LocallyFiniteSet (F n))
    (hBeq : B = ⋃ n, F n) (g : Set X → X → ℝ)
    (hz : ∀ n, ∀ U ∈ F n, ∀ x, x ∉ U → g U x = 0)
    (hp : ∀ n, ∀ U ∈ F n, ∀ x, x ∈ U → 0 < g U x)
    (U : Set X) (hU : IsOpen U) (x : X) (hx : x ∈ U) :
    ∃ n : ℕ, ∃ ε > 0, ∀ y, y ∉ U → ε ≤ min 1 (nagataLev g (F n) x y) := by
  obtain ⟨A, hAB, hUA⟩ := hB.2 U hU ⟨x, hx⟩
  have hxA : x ∈ ⋃₀ A := by rw [← hUA]; exact hx
  obtain ⟨V, hVA, hxV⟩ := mem_sUnion.1 hxA
  have hVU : V ⊆ U := by
    rw [hUA]
    exact subset_sUnion_of_mem hVA
  have hVB : V ∈ B := hAB hVA
  rw [hBeq] at hVB
  obtain ⟨n, hn⟩ := mem_iUnion.1 hVB
  refine ⟨n, min 1 (g V x), lt_min one_pos (hp n V hn x hxV), fun y hy => ?_⟩
  have hyV : y ∉ V := fun h => hy (hVU h)
  have hle : |g V x - g V y| ≤ nagataLev g (F n) x y :=
    single_le_finsum (⟨V, hn⟩ : F n) (hasFiniteSupport_pair (hF n) g (hz n) x y)
      (fun U => abs_nonneg _)
  rw [hz n V hn y hyV, sub_zero, abs_of_pos (hp n V hn x hxV)] at hle
  exact min_le_min_left 1 hle

/-- Core construction: a regular space with a σ-locally finite base carrying cozero functions is
metrizable. -/
private theorem isMetrizable_of_locallyFinite_base {X : Type u} [TopologicalSpace X]
    (hreg : IsRegularSpace X) {B : Set (Set X)} (hB : IsBase B)
    {F : ℕ → Set (Set X)} (hF : ∀ n, LocallyFiniteSet (F n)) (hBeq : B = ⋃ n, F n)
    (g : Set X → X → ℝ)
    (hg : ∀ U : Set X, IsOpen U →
      Continuous (g U) ∧ (∀ x, 0 ≤ g U x) ∧ ∀ x, (0 < g U x ↔ x ∈ U)) :
    IsMetrizable X := by
  have hT1 : T1Space X := hreg.1
  have hFo : ∀ n, ∀ U ∈ F n, IsOpen U := fun n U hU =>
    hB.1 U (by rw [hBeq]; exact mem_iUnion.2 ⟨n, hU⟩)
  have hFc : ∀ n, ∀ U ∈ F n, Continuous (g U) := fun n U hU => (hg U (hFo n U hU)).1
  have hFz : ∀ n, ∀ U ∈ F n, ∀ x, x ∉ U → g U x = 0 := by
    intro n U hU x hx
    have h1 := (hg U (hFo n U hU)).2.1 x
    have h2 : ¬ (0 < g U x) := fun h => hx (((hg U (hFo n U hU)).2.2 x).1 h)
    exact le_antisymm (not_lt.1 h2) h1
  have hFp : ∀ n, ∀ U ∈ F n, ∀ x, x ∈ U → 0 < g U x := fun n U hU x hx =>
    ((hg U (hFo n U hU)).2.2 x).2 hx
  -- The metric.
  refine ⟨nagataMet g F, ⟨⟨⟨nagataMet_self g F, nagataMet_nonneg g F,
    nagataMet_symm g F, nagataMet_triangle hF g hFz⟩, ?_⟩, ?_⟩⟩
  · -- Points are separated.
    intro x y hxy
    by_contra hne
    have hUo : IsOpen ({y}ᶜ : Set X) := isOpen_compl_singleton
    obtain ⟨n, ε, hε, hbd⟩ := exists_levelBound hB hF hBeq g hFz hFp {y}ᶜ hUo x
      (mem_compl_singleton_iff.2 hne)
    have h1 := hbd y (by simp)
    have h2 := nagataMet_term_le g F x y n
    have h3 : 0 < (1 / 2 : ℝ) ^ (n + 1) * ε := mul_pos (by positivity) hε
    have h4 : (1 / 2 : ℝ) ^ (n + 1) * ε ≤ (1 / 2 : ℝ) ^ (n + 1) * min 1 (nagataLev g (F n) x y) :=
      mul_le_mul_of_nonneg_left h1 (by positivity)
    linarith
  · -- The metric topology is the given one.
    refine TopologicalSpace.ext_iff.2 fun U => ?_
    rw [isOpen_metricTopology_iff]
    constructor
    · intro h
      rw [isOpen_iff_forall_mem_open]
      intro x hx
      obtain ⟨r, hr, hball⟩ := h x hx
      refine ⟨{y | nagataMet g F x y < r}, fun y hy => hball y hy, ?_, ?_⟩
      · exact isOpen_lt (nagataMet_continuous_right hF g hFc hFz x) continuous_const
      · show nagataMet g F x x < r
        rw [nagataMet_self]
        exact hr
    · intro hU x hx
      obtain ⟨n, ε, hε, hbd⟩ := exists_levelBound hB hF hBeq g hFz hFp U hU x hx
      refine ⟨(1 / 2 : ℝ) ^ (n + 1) * ε, mul_pos (by positivity) hε, fun y hy => ?_⟩
      by_contra hyU
      have h1 := hbd y hyU
      have h2 := nagataMet_term_le g F x y n
      have h3 : (1 / 2 : ℝ) ^ (n + 1) * ε ≤ (1 / 2 : ℝ) ^ (n + 1) * min 1 (nagataLev g (F n) x y) :=
        mul_le_mul_of_nonneg_left h1 (by positivity)
      linarith

/-- Engelking 4.4.7. (Nagata–Smirnov.) A topological space is metrizable exactly when it is regular and has a
base that is σ-locally finite as a family of sets. -/
theorem isMetrizable_iff_isRegularSpace_and_exists_isBase_isSigmaLocallyFiniteSet
    (X : Type u) [TopologicalSpace X] :
    IsMetrizable X ↔
      IsRegularSpace X ∧ ∃ B : Set (Set X), IsBase B ∧ IsSigmaLocallyFiniteSet B := by
  constructor
  · intro hX
    obtain ⟨B, hB, hsig⟩ := exists_isBase_isSigmaLocallyFiniteSet_of_isMetrizable hX
    have hM : TopologicalSpace.MetrizableSpace X := isMetrizable_iff_metrizableSpace.1 hX
    exact ⟨isRegularSpace_iff.2 ⟨inferInstance, inferInstance⟩, B, hB, hsig⟩
  · rintro ⟨hreg, B, hB, hsig⟩
    have hPN : IsPerfectlyNormal X :=
      isPerfectlyNormal_of_isRegularSpace_of_exists_isBase_isSigmaLocallyFiniteSet hreg
        ⟨B, hB, hsig⟩
    obtain ⟨F, hF, hBeq⟩ := hsig
    obtain ⟨g, hg⟩ := exists_fun_all hPN
    exact isMetrizable_of_locallyFinite_base hreg hB hF hBeq g hg

end Engelking

end I4_4_7

section I4_4_15

open Set Topology
namespace Engelking

universe u

/-- Membership in a ball about a set, unfolded. -/
private theorem mem_ballAbout_iff' {X : Type u} (ρ : X → X → ℝ) (A : Set X) (r : ℝ) (x : X) :
    x ∈ ballAbout ρ A r ↔ ∃ a ∈ A, ρ a x < r := by
  simp only [ballAbout, openBall, mem_iUnion, exists_prop]
  rfl

/-- The `r`-neighbourhood `U_r(y) = B(f⁻¹(y), r)` of the fibre over `y`. -/
private def fibreBall {X Y : Type u} (ρ : X → X → ℝ) (f : X → Y) (r : ℝ) (y : Y) : Set X :=
  ballAbout ρ (f ⁻¹' {y}) r

/-- `W_r(y) = {z : f⁻¹(z) ⊆ U_r(y)}`, the set of points whose whole fibre lies in `U_r(y)`. -/
private def fibreStar {X Y : Type u} (ρ : X → X → ℝ) (f : X → Y) (r : ℝ) (y : Y) : Set Y :=
  {z | f ⁻¹' {z} ⊆ fibreBall ρ f r y}

private theorem mem_fibreBall {X Y : Type u} (ρ : X → X → ℝ) (f : X → Y) (r : ℝ) (y : Y) (x : X) :
    x ∈ fibreBall ρ f r y ↔ ∃ a ∈ f ⁻¹' {y}, ρ a x < r :=
  mem_ballAbout_iff' ρ _ r x

private theorem fibreBall_mono {X Y : Type u} (ρ : X → X → ℝ) (f : X → Y) {r s : ℝ} (h : r ≤ s)
    (y : Y) : fibreBall ρ f r y ⊆ fibreBall ρ f s y := by
  intro x hx
  obtain ⟨a, ha, hax⟩ := (mem_fibreBall ρ f r y x).1 hx
  exact (mem_fibreBall ρ f s y x).2 ⟨a, ha, lt_of_lt_of_le hax h⟩

private theorem fibreStar_mono {X Y : Type u} (ρ : X → X → ℝ) (f : X → Y) {r s : ℝ} (h : r ≤ s)
    (z : Y) : fibreStar ρ f r z ⊆ fibreStar ρ f s z :=
  fun _ ht _ hx => fibreBall_mono ρ f h _ (ht hx)

private theorem mem_fibreStar_self {X Y : Type u} (ρ : X → X → ℝ) (f : X → Y)
    (hself : ∀ x, ρ x x = 0) {r : ℝ} (hr : 0 < r) (y : Y) : y ∈ fibreStar ρ f r y := by
  intro x hx
  exact (mem_fibreBall ρ f r y x).2 ⟨x, hx, by rw [hself x]; exact hr⟩

private theorem isOpen_fibreBall {X Y : Type u} (ρ : X → X → ℝ) (hρ : IsPseudometric ρ)
    (f : X → Y) (r : ℝ) (y : Y) : @IsOpen X (metricTopology ρ) (fibreBall ρ f r y) := by
  rw [isOpen_metricTopology_iff]
  intro x hx
  obtain ⟨a, ha, hax⟩ := (mem_fibreBall ρ f r y x).1 hx
  refine ⟨r - ρ a x, by linarith, fun x' hx' => ?_⟩
  exact (mem_fibreBall ρ f r y x').2 ⟨a, ha, lt_of_le_of_lt (hρ.2.2.2 a x x') (by linarith)⟩

/-- Preimages of open sets under a closed mapping: the set of points whose fibre lies in an open
set `U` is open. -/
private theorem isOpen_fibreStar {X Y : Type u} [TopologicalSpace X] [TopologicalSpace Y]
    (ρ : X → X → ℝ) (f : X → Y) (hcl : IsClosedMapping f) (r : ℝ) (y : Y)
    (hU : IsOpen (fibreBall ρ f r y)) : IsOpen (fibreStar ρ f r y) := by
  have heq : fibreStar ρ f r y = (f '' (fibreBall ρ f r y)ᶜ)ᶜ := by
    ext z
    constructor
    · intro h hz
      obtain ⟨x, hxU, hfx⟩ := hz
      exact hxU (h (show x ∈ f ⁻¹' {z} from hfx))
    · intro h x hx
      by_contra hxU
      exact h ⟨x, hxU, hx⟩
  rw [heq]
  exact (hcl.2 _ hU.isClosed_compl).isOpen_compl

/-- Engelking 4.4.15. Explicit form of the invariance of metrizability under perfect mappings:
if `f : X → Y` is a perfect mapping of a metrizable space `X` onto a space `Y`, then `Y` is
metrizable. -/
theorem isMetrizable_of_isPerfectMapping {X : Type u} {Y : Type u}
    [TopologicalSpace X] [TopologicalSpace Y] (f : X → Y) (hf : IsPerfectMapping f)
    (honto : Function.Surjective f) (hX : IsMetrizable X) :
    IsMetrizable Y := by
  -- Fix a metric `ρ` on `X` inducing its topology.
  obtain ⟨ρ, hρ, hτ⟩ := id hX
  subst hτ
  let : TopologicalSpace X := metricTopology ρ
  have hρ1 : IsPseudometric ρ := hρ.1
  have hcont : Continuous f := hf.2.1.1
  have hcl : IsClosedMapping f := hf.2.1
  -- `X` is normal, hence so is `Y` (1.5.20), hence `Y` is regular.
  have hXn : IsNormalSpace X := by
    have : TopologicalSpace.MetrizableSpace X := isMetrizable_iff_metrizableSpace.1 hX
    exact isNormalSpace_iff_t4Space.2 inferInstance
  have hYn : IsNormalSpace Y := isNormalSpace_of_isClosedMapping_surjective X Y f hcl honto hXn
  have hYr : IsRegularSpace Y := by
    have : T4Space Y := isNormalSpace_iff_t4Space.1 hYn
    exact isRegularSpace_iff_t3Space.2 inferInstance
  -- (8) The sets `W_{1/(n+1)}(y)` form a neighbourhood base at each point.
  have hstep8 : ∀ (y : Y) (G : Set Y), IsOpen G → y ∈ G →
      ∃ r > 0, fibreStar ρ f r y ⊆ G := by
    intro y G hG hyG
    have hA : IsCompact (f ⁻¹' {y}) := hf.2.2 y
    have hUo : IsOpen (f ⁻¹' G) := hG.preimage hcont
    have hsub : f ⁻¹' {y} ⊆ f ⁻¹' G := by
      intro x hx
      have hfx : f x = y := hx
      show f x ∈ G
      rw [hfx]
      exact hyG
    obtain ⟨r, hr, hrG⟩ :=
      exists_pos_ballAbout_subset_of_isCompact_of_isOpen ρ hρ (f ⁻¹' {y}) (f ⁻¹' G) hA hUo hsub
    refine ⟨r, hr, fun z hz => ?_⟩
    obtain ⟨x, hx⟩ := honto z
    have hxz : x ∈ f ⁻¹' {z} := hx
    have hxG : x ∈ f ⁻¹' G := hrG (hz hxz)
    have hfxG : f x ∈ G := hxG
    rw [hx] at hfxG
    exact hfxG
  have hstep8' : ∀ (y : Y) (G : Set Y), IsOpen G → y ∈ G →
      ∃ n : ℕ, fibreStar ρ f (1 / ((n : ℝ) + 1)) y ⊆ G := by
    intro y G hG hyG
    obtain ⟨r, hr, hrG⟩ := hstep8 y G hG hyG
    obtain ⟨n, hn⟩ := exists_nat_one_div_lt hr
    exact ⟨n, (fibreStar_mono ρ f hn.le y).trans hrG⟩
  -- (9) For each `W_r(y)` there is `δ` such that every `W_δ(z)` containing `y` lies in `W_r(y)`.
  have hstep9 : ∀ (y : Y) (r : ℝ), 0 < r →
      ∃ δ > 0, ∀ z : Y, y ∈ fibreStar ρ f δ z → fibreStar ρ f δ z ⊆ fibreStar ρ f r y := by
    intro y r hr
    have hopen : IsOpen (f ⁻¹' fibreStar ρ f (r / 2) y) :=
      (isOpen_fibreStar ρ f hcl (r / 2) y (isOpen_fibreBall ρ hρ1 f (r / 2) y)).preimage hcont
    have hA : f ⁻¹' {y} ⊆ f ⁻¹' fibreStar ρ f (r / 2) y := by
      intro x hx
      have hfx : f x = y := hx
      show f x ∈ fibreStar ρ f (r / 2) y
      rw [hfx]
      exact mem_fibreStar_self ρ f hρ1.1 (half_pos hr) y
    obtain ⟨δ1, hδ1, hδ1sub⟩ :=
      exists_pos_ballAbout_subset_of_isCompact_of_isOpen ρ hρ (f ⁻¹' {y})
        (f ⁻¹' fibreStar ρ f (r / 2) y) (hf.2.2 y) hopen hA
    have hδ1sub' : ∀ w, w ∈ fibreBall ρ f δ1 y → f w ∈ fibreStar ρ f (r / 2) y :=
      fun w hw => hδ1sub hw
    refine ⟨min δ1 (r / 2), lt_min hδ1 (half_pos hr), fun z hyz => ?_⟩
    have hδle1 : min δ1 (r / 2) ≤ δ1 := min_le_left _ _
    have hδle2 : min δ1 (r / 2) ≤ r / 2 := min_le_right _ _
    intro t ht x hx
    have ht' : f ⁻¹' {t} ⊆ fibreBall ρ f (min δ1 (r / 2)) z := ht
    have hxt : f x = t := hx
    have hxδ : x ∈ fibreBall ρ f (min δ1 (r / 2)) z := ht' hx
    obtain ⟨w, hw, hwx⟩ := (mem_fibreBall ρ f _ z x).1 hxδ
    obtain ⟨p, hp⟩ := honto y
    have hpy : p ∈ f ⁻¹' {y} := hp
    have hpδ : p ∈ fibreBall ρ f (min δ1 (r / 2)) z := hyz hpy
    obtain ⟨w', hw', hw'p⟩ := (mem_fibreBall ρ f _ z p).1 hpδ
    have hpw' : ρ p w' < δ1 := by
      rw [hρ1.2.2.1 p w']
      linarith
    have hw'B : w' ∈ fibreBall ρ f δ1 y := (mem_fibreBall ρ f δ1 y w').2 ⟨p, hpy, hpw'⟩
    have hzS : z ∈ fibreStar ρ f (r / 2) y := by
      have h : f w' ∈ fibreStar ρ f (r / 2) y := hδ1sub' w' hw'B
      have hw'z : f w' = z := hw'
      rw [hw'z] at h
      exact h
    have hwS : w ∈ fibreBall ρ f (r / 2) y := hzS hw
    obtain ⟨q, hqy, hqw⟩ := (mem_fibreBall ρ f (r / 2) y w).1 hwS
    exact (mem_fibreBall ρ f r y x).2 ⟨q, hqy, lt_of_le_of_lt (hρ1.2.2.2 q w x) (by linarith)⟩
  -- The covers `𝒱_n = {W_{1/(n+1)}(y)}_{y ∈ Y}` are open covers of `Y`.
  have hcov : ∀ n : ℕ, IsOpenCoverSet
      (Set.range fun y : Y => fibreStar ρ f (1 / ((n : ℝ) + 1)) y) := by
    intro n
    refine ⟨?_, ?_⟩
    · refine isCoverSet_iff_forall_exists.2 fun y => ⟨_, ⟨y, rfl⟩, ?_⟩
      exact mem_fibreStar_self ρ f hρ1.1 (by positivity) y
    · rintro _ ⟨y, rfl⟩
      exact isOpen_fibreStar ρ f hcl _ y (isOpen_fibreBall ρ hρ1 f _ y)
  -- (4.4.13) Locally finite open refinements `𝓑_n` of these covers.
  choose B hBcov hBlf hBref using fun n : ℕ =>
    exists_isOpenCoverSet_locallyFiniteSet_refinement_of_isPerfectMapping f hX hf honto _ (hcov n)
  -- Every `y ∈ V` (V open) lies in some member of `⋃ₙ 𝓑_n` which is contained in `V`.
  have hbase : ∀ V : Set Y, IsOpen V → ∀ y ∈ V, ∃ W ∈ ⋃ n, B n, y ∈ W ∧ W ⊆ V := by
    intro V hV y hyV
    obtain ⟨n₀, hn₀⟩ := hstep8' y V hV hyV
    have hε : 0 < 1 / ((n₀ : ℝ) + 1) := by positivity
    obtain ⟨δ, hδ, hδP⟩ := hstep9 y (1 / ((n₀ : ℝ) + 1)) hε
    obtain ⟨m, hm⟩ := exists_nat_one_div_lt hδ
    obtain ⟨W, hWB, hyW⟩ := isCoverSet_iff_forall_exists.1 (hBcov m).1 y
    obtain ⟨V', ⟨z, rfl⟩, hWV'⟩ := hBref m W hWB
    have hyδ : y ∈ fibreStar ρ f δ z := fibreStar_mono ρ f hm.le z (hWV' hyW)
    refine ⟨W, mem_iUnion.2 ⟨m, hWB⟩, hyW, fun v hv => ?_⟩
    exact hn₀ (hδP z hyδ (fibreStar_mono ρ f hm.le z (hWV' hv)))
  -- `⋃ₙ 𝓑_n` is a base for `Y`.
  have hbaseY : IsBase (⋃ n, B n) := by
    refine ⟨fun U hU => ?_, fun V hV _ => ?_⟩
    · obtain ⟨n, hn⟩ := mem_iUnion.1 hU
      exact (hBcov n).2 U hn
    · refine ⟨{W | W ∈ ⋃ n, B n ∧ W ⊆ V}, fun W hW => by obtain ⟨h1, _⟩ := hW; exact h1, ?_⟩
      ext y
      constructor
      · intro hy
        obtain ⟨W, hW, hyW, hWV⟩ := hbase V hV y hy
        exact mem_sUnion.2 ⟨W, ⟨hW, hWV⟩, hyW⟩
      · intro hy
        obtain ⟨W, hW, hyW⟩ := mem_sUnion.1 hy
        exact hW.2 hyW
  -- Nagata-Smirnov (4.4.7), using regularity of `Y`.
  have hsig : IsSigmaLocallyFiniteSet (⋃ n, B n) := by
    unfold IsSigmaLocallyFiniteSet
    exact ⟨B, hBlf, rfl⟩
  exact (isMetrizable_iff_isRegularSpace_and_exists_isBase_isSigmaLocallyFiniteSet Y).2
    ⟨hYr, ⋃ n, B n, hbaseY, hsig⟩

/-- Engelking 4.4.15. Metrizability is an invariant of perfect mappings, in the sense of
`IsInvariantOf`: if `f : X → Y` is a perfect mapping of `X` onto `Y` and `X` is metrizable, then
`Y` is metrizable. -/
theorem isMetrizable_isInvariantOf_perfectMapping :
    IsInvariantOf (IsMetrizable : SpaceProperty.{u}) perfectMappingClass := by
  intro X Y _ _ f hf _ hsurj hX
  exact isMetrizable_of_isPerfectMapping f hf hsurj hX

end Engelking

end I4_4_15

section I4_4_16

open Set Topology
namespace Engelking

universe u

/-- Engelking 4.4.16 (Vainštein's lemma). Let `f : X → Y` be a closed mapping of a metrizable space `X`
onto `Y`. If the character of `Y` at a point `y` is at most `ℵ₀`, then the frontier of the fibre
`f⁻¹(y)` is compact. Here `frontier` is the boundary, as in Mathlib, and `charAt y` is `χ(y, Y)`. -/
theorem isCompact_frontier_preimage_singleton_of_charAt_le_aleph0
    {X Y : Type u} [TopologicalSpace X] [TopologicalSpace Y]
    (hX : IsMetrizable X) {f : X → Y} (hf : IsClosedMapping f) (hsurj : Function.Surjective f)
    (y : Y) (hy : charAt y ≤ Cardinal.aleph0) :
    IsCompact (frontier (f ⁻¹' {y})) := by
  classical
  -- Fix a metric inducing the topology of `X`; compactness is read off from sequences.
  have hM : TopologicalSpace.MetrizableSpace X := isMetrizable_iff_metrizableSpace.1 hX
  let _inst : MetricSpace X := TopologicalSpace.metrizableSpaceMetric X
  obtain ⟨hcont, hclos⟩ := hf
  -- The fibre over `y` is closed, since `{y}` is the image of a closed point.
  obtain ⟨x0, hx0⟩ := hsurj y
  have hy_closed : IsClosed ({y} : Set Y) := by
    have h := hclos {x0} isClosed_singleton
    rwa [Set.image_singleton, hx0] at h
  have hS : IsClosed (f ⁻¹' {y}) := hy_closed.preimage hcont
  -- A countable base at `y`, enumerated by `ℕ`.
  obtain ⟨B, hB, hBle⟩ := charAt_le_iff.1 hy
  have hBc : B.Countable := Cardinal.mk_le_aleph0_iff.1 hBle
  have hBne : B.Nonempty := by
    obtain ⟨U, hU, -⟩ := hB.2 Set.univ ⟨isOpen_univ, Set.mem_univ y⟩
    exact ⟨U, hU⟩
  obtain ⟨V, hVB⟩ := hBc.exists_eq_range hBne
  have hVn : ∀ n, V n ∈ 𝓝 y := fun n => by
    have h : V n ∈ B := hVB ▸ Set.mem_range_self n
    exact (hB.1 _ h).mem_nhds
  have hVbase : ∀ W ∈ 𝓝 y, ∃ n, V n ⊆ W := by
    intro W hW
    obtain ⟨U, hU, -, hUW⟩ := hB.2 (interior W)
      ⟨isOpen_interior, mem_interior_iff_mem_nhds.2 hW⟩
    have hU' : U ∈ Set.range V := hVB ▸ hU
    obtain ⟨n, rfl⟩ := hU'
    exact ⟨n, hUW.trans interior_subset⟩
  -- Every point of the frontier of the fibre lies in the fibre.
  have hfr_sub : ∀ x, x ∈ frontier (f ⁻¹' {y}) → x ∈ f ⁻¹' {y} := by
    intro x hx
    have h := frontier_subset_closure hx
    rwa [hS.closure_eq] at h
  have hfr_int : ∀ x, x ∈ frontier (f ⁻¹' {y}) → x ∉ interior (f ⁻¹' {y}) := by
    intro x hx
    rw [frontier] at hx
    exact hx.2
  -- Main step: every sequence in the frontier has a cluster point, which lies in the frontier.
  have key : ∀ x : ℕ → X, (∀ n, x n ∈ frontier (f ⁻¹' {y})) →
      ∃ p ∈ frontier (f ⁻¹' {y}), ∀ n : ℕ, ∃ᶠ m in Filter.atTop,
        dist (x m) p < 1 / ((n : ℝ) + 1) := by
    intro x hx
    -- Perturb each `x n` to a point `x' n` outside the fibre, close to `x n`, with image in `V n`.
    have hex : ∀ n : ℕ, ∃ z : X, dist z (x n) < 1 / ((n : ℝ) + 1) ∧ f z ∈ V n ∧ f z ≠ y := by
      intro n
      by_contra hno
      push Not at hno
      have hT : Metric.ball (x n) (1 / ((n : ℝ) + 1)) ∩ f ⁻¹' V n ∈ 𝓝 (x n) := by
        refine Filter.inter_mem (Metric.ball_mem_nhds _ (by positivity)) ?_
        exact hcont.continuousAt.preimage_mem_nhds (by
          rw [show f (x n) = y from hfr_sub _ (hx n)]
          exact hVn n)
      have hSn : f ⁻¹' {y} ∈ 𝓝 (x n) := by
        apply Filter.mem_of_superset hT
        intro z hz
        show f z = y
        exact hno z (Metric.mem_ball.1 hz.1) hz.2
      exact hfr_int _ (hx n) (mem_interior_iff_mem_nhds.2 hSn)
    choose x' hd hfV hfy using hex
    -- The set of the `x' n` is not closed, since its image accumulates at `y` but misses it.
    have hnotcl : ¬ IsClosed (Set.range x') := by
      intro hc
      have h1 : IsClosed (f '' Set.range x') := hclos _ hc
      have hyc : y ∈ closure (f '' Set.range x') := by
        rw [mem_closure_iff_nhds]
        intro W hW
        obtain ⟨n, hn⟩ := hVbase W hW
        exact ⟨f (x' n), hn (hfV n), Set.mem_image_of_mem f (Set.mem_range_self n)⟩
      rw [h1.closure_eq] at hyc
      obtain ⟨z, ⟨n, rfl⟩, hz⟩ := hyc
      exact hfy n hz
    -- Hence there is a point `p` of the closure of the range which is not in the range.
    obtain ⟨p, hpcl, hpn⟩ : ∃ p, p ∈ closure (Set.range x') ∧ p ∉ Set.range x' := by
      by_contra hcon
      push Not at hcon
      exact hnotcl (isClosed_of_closure_subset fun q hq => hcon q hq)
    -- `p` is a cluster point of the sequence `x'`.
    have hc1 : ∀ U : Set X, IsOpen U → p ∈ U → ∀ N : ℕ, ∃ n, N ≤ n ∧ x' n ∈ U := by
      intro U hU hpU N
      have hfin : (x' '' Set.Iio N).Finite := (Set.finite_Iio N).image x'
      have hW : IsOpen (U ∩ (x' '' Set.Iio N)ᶜ) := hU.inter hfin.isClosed.isOpen_compl
      have hpW : p ∈ U ∩ (x' '' Set.Iio N)ᶜ := by
        refine ⟨hpU, fun h => hpn ?_⟩
        obtain ⟨n, _, hn⟩ := h
        exact ⟨n, hn⟩
      obtain ⟨z, ⟨hzU, hzE⟩, n, rfl⟩ := mem_closure_iff.1 hpcl _ hW hpW
      by_cases hn : N ≤ n
      · exact ⟨n, hn, hzU⟩
      · exact absurd (Set.mem_image_of_mem x' (Set.mem_Iio.2 (not_le.1 hn))) hzE
    -- Transfer the cluster property from `x'` to `x`, using `dist (x n) (x' n) < 1 / (n + 1)`.
    have hc2 : ∀ ε : ℝ, 0 < ε → ∀ N : ℕ, ∃ m, N ≤ m ∧ dist (x m) p < ε := by
      intro ε hε N
      obtain ⟨M0, hM0⟩ := exists_nat_one_div_lt (half_pos hε)
      obtain ⟨m, hm, hmball⟩ := hc1 (Metric.ball p (ε / 2)) Metric.isOpen_ball
        (Metric.mem_ball_self (half_pos hε)) (max N M0)
      have hmN : N ≤ m := le_trans (le_max_left _ _) hm
      have hmM : M0 ≤ m := le_trans (le_max_right _ _) hm
      have hb : (1 : ℝ) / ((m : ℝ) + 1) ≤ 1 / ((M0 : ℝ) + 1) := by
        apply one_div_le_one_div_of_le (by positivity)
        have : (M0 : ℝ) ≤ m := by exact_mod_cast hmM
        linarith
      have h1 := hd m
      rw [dist_comm] at h1
      have h2 := Metric.mem_ball.1 hmball
      have htri := dist_triangle (x m) (x' m) p
      refine ⟨m, hmN, ?_⟩
      linarith
    -- The cluster point lies in the frontier, since the frontier is closed.
    have hpF : p ∈ frontier (f ⁻¹' {y}) := by
      have hFc : IsClosed (frontier (f ⁻¹' {y})) := isClosed_frontier
      rw [← hFc.closure_eq, Metric.mem_closure_iff]
      intro ε hε
      obtain ⟨m, -, hm⟩ := hc2 ε hε 0
      exact ⟨x m, hx m, by rw [dist_comm]; exact hm⟩
    refine ⟨p, hpF, fun n => Filter.frequently_atTop.2 fun N => ?_⟩
    obtain ⟨m, hm, hmd⟩ := hc2 (1 / ((n : ℝ) + 1)) (by positivity) N
    exact ⟨m, hm, hmd⟩
  -- Sequential compactness of the frontier gives compactness.
  refine isCompact_iff_isSeqCompact.2 ?_
  intro x hx
  obtain ⟨p, hpF, hp⟩ := key x hx
  obtain ⟨φ, hφ, hφP⟩ := Filter.extraction_forall_of_frequently
    (P := fun n k => dist (x k) p < 1 / ((n : ℝ) + 1)) hp
  refine ⟨p, hpF, φ, hφ, ?_⟩
  rw [Metric.tendsto_atTop]
  intro ε hε
  obtain ⟨M, hM⟩ := exists_nat_one_div_lt hε
  refine ⟨M, fun n hn => ?_⟩
  have h1 : dist (x (φ n)) p < 1 / ((n : ℝ) + 1) := hφP n
  have h2 : (1 : ℝ) / ((n : ℝ) + 1) ≤ 1 / ((M : ℝ) + 1) := by
    apply one_div_le_one_div_of_le (by positivity)
    have : (M : ℝ) ≤ n := by exact_mod_cast hn
    linarith
  simp only [Function.comp_apply]
  linarith

end Engelking

end I4_4_16

section I4_4_17

open Set Topology
namespace Engelking

universe u

/-- Engelking 4.4.17. Hanai-Morita-Stone theorem. For a closed mapping `f` of a metrizable
space `X` onto a space `Y`, the following are equivalent: `Y` is metrizable; `Y` is first
countable; for every `y ∈ Y` the frontier of the fibre `f⁻¹ {y}` is compact. The statement is
recorded as a list of three propositions that are pairwise equivalent (`List.TFAE`). -/
theorem tfae_metrizable_firstCountable_compact_frontier_fiber
    {X : Type u} {Y : Type u} [TopologicalSpace X] [TopologicalSpace Y]
    (hX : IsMetrizable X) (f : X → Y) (hf : IsClosedMapping f) (hsurj : Function.Surjective f) :
    List.TFAE
      [IsMetrizable Y,
       FirstCountable Y,
       ∀ y : Y, IsCompact (frontier (f ⁻¹' {y}))] := by
  classical
  have hXm : TopologicalSpace.MetrizableSpace X := isMetrizable_iff_metrizableSpace.1 hX
  have hcont : Continuous f := hf.1
  have hclos : ∀ S : Set X, IsClosed S → IsClosed (f '' S) := hf.2
  -- Points of `Y` are closed, since each is the image of a closed point of `X`.
  have hyc : ∀ y : Y, IsClosed ({y} : Set Y) := by
    intro y
    obtain ⟨x0, hx0⟩ := hsurj y
    have h := hclos {x0} isClosed_singleton
    rwa [Set.image_singleton, hx0] at h
  have hS : ∀ y : Y, IsClosed (f ⁻¹' {y}) := fun y => (hyc y).preimage hcont
  have hfrsub : ∀ y : Y, frontier (f ⁻¹' {y}) ⊆ f ⁻¹' {y} := by
    intro y x hx
    have h := frontier_subset_closure hx
    rwa [(hS y).closure_eq] at h
  tfae_have 1 → 2 := by
    intro hY
    have hYm : TopologicalSpace.MetrizableSpace Y := isMetrizable_iff_metrizableSpace.1 hY
    exact firstCountable_iff.2 inferInstance
  tfae_have 2 → 3 := by
    intro hfc y
    have hfc' : character Y ≤ Cardinal.aleph0 := hfc
    exact isCompact_frontier_preimage_singleton_of_charAt_le_aleph0 hX hf hsurj y
      ((charAt_le_character y).trans hfc')
  tfae_have 3 → 1 := by
    intro hcomp
    -- A choice of a preimage point over each `y`.
    set g : Y → X := Function.surjInv hsurj with hgdef
    have hfg : ∀ y, f (g y) = y := fun y => Function.surjInv_eq hsurj y
    -- The set `A`: the frontier of each fibre, together with one chosen point of each fibre.
    set A : Set X := {x | x ∈ frontier (f ⁻¹' {f x}) ∨ x = g (f x)} with hAdef
    have hmemA : ∀ x, x ∈ A ↔ (x ∈ frontier (f ⁻¹' {f x}) ∨ x = g (f x)) := fun x => Iff.rfl
    -- `A` is closed: its complement is open, since near a point outside `A` it is the
    -- interior of the fibre with at most one point removed.
    have hAc : IsClosed A := by
      rw [← isOpen_compl_iff, isOpen_iff_forall_mem_open]
      intro x hx
      have hxA : x ∉ A := hx
      rw [hmemA, not_or] at hxA
      obtain ⟨hxF, hxg⟩ := hxA
      have hxint : x ∈ interior (f ⁻¹' {f x}) := by
        by_contra hc
        exact hxF ⟨subset_closure (show x ∈ f ⁻¹' {f x} from rfl), hc⟩
      refine ⟨interior (f ⁻¹' {f x}) \ {g (f x)}, ?_, ?_, ⟨hxint, hxg⟩⟩
      · rintro z ⟨hzint, hzg⟩ hzA
        have hfz : f z = f x := interior_subset hzint
        rw [hmemA] at hzA
        rcases hzA with h | h
        · rw [hfz] at h
          exact h.2 hzint
        · rw [hfz] at h
          exact hzg h
      · exact isOpen_interior.sdiff isClosed_singleton
    -- The fibres of `f ∘ val : A → Y` are the preimages of `Fr f⁻¹(y) ∪ {g y}`.
    have hfib : ∀ y : Y, ((f ∘ Subtype.val : A → Y) ⁻¹' {y}) =
        Subtype.val ⁻¹' (frontier (f ⁻¹' {y}) ∪ {g y}) := by
      intro y
      ext a
      have ha : (a : X) ∈ A := a.2
      rw [hmemA] at ha
      simp only [Set.mem_preimage, Set.mem_singleton_iff, Function.comp_apply, Set.mem_union]
      constructor
      · intro h
        rcases ha with h1 | h1
        · exact Or.inl (by rw [h] at h1; exact h1)
        · exact Or.inr (h1.trans (congrArg g h))
      · intro h
        rcases h with h1 | h1
        · exact hfrsub y h1
        · rw [h1]
          exact hfg y
    have hcptfib : ∀ y : Y, IsCompact ((f ∘ Subtype.val : A → Y) ⁻¹' {y}) := by
      intro y
      rw [hfib y]
      exact hAc.isClosedEmbedding_subtypeVal.isProperMap.isCompact_preimage
        ((hcomp y).union isCompact_singleton)
    have hAm : IsMetrizable A := isMetrizable_iff_metrizableSpace.2 inferInstance
    have hpm : IsPerfectMapping (f ∘ Subtype.val : A → Y) := by
      refine ⟨inferInstance, ⟨hcont.comp continuous_subtypeVal, fun C hC => ?_⟩, hcptfib⟩
      rw [Set.image_comp]
      exact hclos _ (hAc.isClosedEmbedding_subtypeVal.isClosedMap C hC)
    have hsurjA : Function.Surjective (f ∘ Subtype.val : A → Y) := by
      intro y
      exact ⟨⟨g y, (hmemA _).2 (Or.inr (by rw [hfg y]))⟩, hfg y⟩
    exact isMetrizable_of_isPerfectMapping _ hpm hsurjA hAm
  tfae_finish

end Engelking

end I4_4_17

section I4_4_18

open Set Topology
namespace Engelking

universe u

-- LOCAL DEF: the class of closed-and-open mappings, as a `MapClass`, so that the invariance
-- clause of 1.4.D.invariant-of-class (`IsInvariantOf`) can be stated for it. Mirrors
-- `perfectMappingClass` in the glossary (S3_7).
/-- Engelking 4.4.18 (auxiliary): the class of all closed-and-open mappings, as a `MapClass`. -/
def closedAndOpenMappingClass : MapClass.{u} := fun _ _ _ _ f => IsClosedAndOpenMapping f

/-- Engelking 4.4.18. Explicit form: if a metrizable space `X` is mapped onto a space `Y` by a
closed-and-open mapping `f`, then `Y` is metrizable. -/
theorem isMetrizable_of_isClosedAndOpenMapping {X : Type u} {Y : Type u}
    [TopologicalSpace X] [TopologicalSpace Y] (f : X → Y) (hf : IsClosedAndOpenMapping f)
    (hsurj : Function.Surjective f) (hX : IsMetrizable X) :
    IsMetrizable Y := by
  -- `f` is open, so every point of `Y` has character at most that of a preimage point, which is
  -- at most `ℵ₀` because `X` is metrizable (hence first countable).
  have hXfc : FirstCountable X := by
    have : TopologicalSpace.MetrizableSpace X := isMetrizable_iff_metrizableSpace.1 hX
    exact firstCountable_iff.2 inferInstance
  have hchar : ∀ y : Y, charAt y ≤ Cardinal.aleph0 := by
    intro y
    obtain ⟨x, rfl⟩ := hsurj y
    exact (charAt_image_le_charAt_of_isOpenMapping hf.2 x).trans
      ((charAt_le_character x).trans hXfc)
  -- by 4.4.16 the frontiers of all fibres are compact; 4.4.17 then gives metrizability of `Y`
  have hcompact : ∀ y : Y, IsCompact (frontier (f ⁻¹' {y})) := fun y =>
    isCompact_frontier_preimage_singleton_of_charAt_le_aleph0 hX hf.1 hsurj y (hchar y)
  have htfae := tfae_metrizable_firstCountable_compact_frontier_fiber hX f hf.1 hsurj
  exact (htfae.out 3 1).mp hcompact

/-- Engelking 4.4.18. Metrizability is an invariant of closed-and-open mappings, in the sense of
`IsInvariantOf`: for every closed-and-open mapping `f` of a space `X` onto `Y`, if `X` is
metrizable then `Y` is metrizable. -/
theorem isMetrizable_isInvariantOf_closedAndOpenMapping :
    IsInvariantOf (IsMetrizable : SpaceProperty.{u}) closedAndOpenMappingClass := by
  intro X Y _ _ f hf _ hsurj hX
  exact isMetrizable_of_isClosedAndOpenMapping f hf hsurj hX

end Engelking

end I4_4_18

section I4_4_19

open Set Topology
namespace Engelking

universe u

/-- A homeomorphism onto a metrizable space: the domain is metrizable, so Hausdorff, and the
homeomorphism is a perfect mapping, since it is closed with singleton fibres. -/
private theorem isMetrizable_isTopologicalProperty :
    IsTopologicalProperty (IsMetrizable : SpaceProperty.{u}) := by
  intro X Y _ _ f hf _ hsurj hX
  obtain ⟨hcont, _, g, hgl, hgc⟩ := hf
  -- `f ∘ g = id`, obtained from surjectivity and the left inverse `g`.
  have hfg : ∀ y, f (g y) = y := by
    intro y
    obtain ⟨x, rfl⟩ := hsurj y
    rw [hgl x]
  have hT2 : T2Space X := by
    have := isMetrizable_iff_metrizableSpace.1 hX
    infer_instance
  have hclosed : IsClosedMap f := by
    intro A hA
    have : f '' A = g ⁻¹' A := by
      ext y
      constructor
      · rintro ⟨x, hx, rfl⟩
        show g (f x) ∈ A
        rw [hgl x]
        exact hx
      · intro hy
        exact ⟨g y, hy, hfg y⟩
    rw [this]
    exact hA.preimage hgc
  have hfib : ∀ y, IsCompact (f ⁻¹' {y}) := by
    intro y
    have : f ⁻¹' {y} = {g y} := by
      ext x
      simp only [Set.mem_preimage, Set.mem_singleton_iff]
      constructor
      · intro h
        rw [← h]
        exact (hgl x).symm
      · intro h
        rw [h, hfg]
    rw [this]
    exact isCompact_singleton
  exact isMetrizable_isInvariantOf_perfectMapping X Y f ⟨hT2, ⟨hcont, hclosed⟩, hfib⟩ hcont
    hsurj hX

/-- Metrizability is additive, by 4.2.1. -/
private theorem isMetrizable_isAdditive : IsAdditive (IsMetrizable : SpaceProperty.{u}) := by
  intro S X _ hX
  exact (isMetrizable_sigma_iff X).2 hX

/-- Engelking 4.4.19. If a topological space `X` has a locally finite closed cover by metrizable
subspaces, then `X` is metrizable. The cover is an indexed family `A : S → Set X` (D1) that is a
closed cover (`IsClosedCover`), is locally finite (`LocallyFiniteFamily`), and whose members
`A s` are each metrizable as subspaces of `X`. -/
theorem isMetrizable_of_exists_locallyFinite_closed_cover_metrizable
    {X : Type u} [TopologicalSpace X]
    (h : ∃ (S : Type u) (A : S → Set X),
      IsClosedCover A ∧ LocallyFiniteFamily A ∧ ∀ s, IsMetrizable (A s)) :
    IsMetrizable X := by
  obtain ⟨S, A, hcov, hLF, hM⟩ := h
  have hT2 : ∀ s, T2Space ↥(A s) := fun s => by
    have := isMetrizable_iff_metrizableSpace.1 (hM s)
    infer_instance
  exact additive_invariant_perfect_of_locallyFinite_closed_cover (P := IsMetrizable)
    isMetrizable_isTopologicalProperty isMetrizable_isAdditive
    isMetrizable_isInvariantOf_perfectMapping X A hcov.2 hLF hcov.1 hT2 hM

end Engelking

end I4_4_19

section I4_4_6

open Set Topology
namespace Engelking

universe u

-- LOCAL DEF
/-- Engelking 4.4.6. The series `ρ = ∑ᵢ 2⁻ⁱ ρᵢ` of a countable family `ρ : ℕ+ → X → X → ℝ`
(the indices run over `1, 2, …`, as in the item). -/
noncomputable def seriesPseudometric {X : Type u} (ρ : ℕ+ → X → X → ℝ) : X → X → ℝ :=
  fun x y => ∑' i : ℕ+, (1 / 2 ^ (i : ℕ)) * ρ i x y

/-- Helper: the distance from a point to a set is at most the distance to any member of the set,
for a pseudometric with non-negative values. -/
private theorem distPtSet_le_of_mem_aux {X : Type u} (ρ : X → X → ℝ) (hnn : ∀ x y, 0 ≤ ρ x y)
    {x y : X} {A : Set X} (hy : y ∈ A) : distPtSet ρ x A ≤ ρ x y := by
  have hA : A.Nonempty := ⟨y, hy⟩
  simp only [distPtSet, hA, ↓reduceIte]
  exact csInf_le ⟨0, by rintro _ ⟨a, _, rfl⟩; exact hnn x a⟩ ⟨y, hy, rfl⟩

/-- Helper: the common argument of the three statements. The series `∑ᵢ 2⁻ⁱ ρᵢ` is a metric on
the set `X` (positivity uses `T₀` together with the separation condition on closures of points),
and it induces the topology of `X`: open sets of `X` are unions of balls of the series, and
balls of the series are open because the series is jointly continuous. -/
private theorem isMetricOn_seriesPseudometric_aux {X : Type u} [TopologicalSpace X] [T0Space X]
    (ρ : ℕ+ → X → X → ℝ)
    (hpm : ∀ i, IsPseudometric (ρ i))
    (hbd : ∀ i, diam (ρ i) univ ≤ ENNReal.ofReal 1)
    (hcont : ∀ i, Continuous fun p : X × X => ρ i p.1 p.2)
    (hsep : ∀ (x : X) (A : Set X), A.Nonempty → IsClosed A → x ∉ A →
      ∃ i, 0 < distPtSet (ρ i) x A) :
    IsMetricOn (seriesPseudometric ρ) := by
  have hc0 : ∀ i : ℕ+, (0 : ℝ) ≤ 1 / 2 ^ (i : ℕ) := fun i => by positivity
  have hρ0 : ∀ i x y, 0 ≤ ρ i x y := fun i x y => (hpm i).2.1 x y
  have hρself : ∀ i x, ρ i x x = 0 := fun i x => (hpm i).1 x
  have hρsymm : ∀ i x y, ρ i x y = ρ i y x := fun i x y => (hpm i).2.2.1 x y
  have hρ1 : ∀ i x y, ρ i x y ≤ 1 := by
    intro i x y
    have h1 : ENNReal.ofReal (ρ i x y) ≤ diam (ρ i) univ :=
      le_iSup₂_of_le x (mem_univ x) (le_iSup₂_of_le y (mem_univ y) le_rfl)
    exact (ENNReal.ofReal_le_ofReal_iff zero_le_one).1 (h1.trans (hbd i))
  have hgeom : Summable (fun i : ℕ+ => (1 : ℝ) / 2 ^ (i : ℕ)) := by
    have g : Summable (fun n : ℕ => (1 : ℝ) / 2 ^ n) :=
      summable_geometric_two.congr fun n => by rw [one_div_pow]
    exact g.comp_injective PNat.coe_injective
  have hsum : ∀ x y, Summable (fun i : ℕ+ => (1 / 2 ^ (i : ℕ)) * ρ i x y) := by
    intro x y
    refine Summable.of_nonneg_of_le (fun i => mul_nonneg (hc0 i) (hρ0 i x y)) (fun i => ?_) hgeom
    exact mul_le_of_le_one_right (hc0 i) (hρ1 i x y)
  -- pseudometric axioms
  have hpsd : IsPseudometric (seriesPseudometric ρ) := by
    refine ⟨fun x => ?_, fun x y => ?_, fun x y => ?_, fun x y z => ?_⟩
    · unfold seriesPseudometric
      simp [hρself]
    · unfold seriesPseudometric
      exact tsum_nonneg fun i => mul_nonneg (hc0 i) (hρ0 i x y)
    · unfold seriesPseudometric
      exact tsum_congr fun i => by rw [hρsymm i x y]
    · unfold seriesPseudometric
      calc ∑' i : ℕ+, (1 / 2 ^ (i : ℕ)) * ρ i x z
          ≤ ∑' i : ℕ+, ((1 / 2 ^ (i : ℕ)) * ρ i x y + (1 / 2 ^ (i : ℕ)) * ρ i y z) := by
            refine Summable.tsum_le_tsum (fun i => ?_) (hsum x z) ((hsum x y).add (hsum y z))
            rw [← mul_add]
            exact mul_le_mul_of_nonneg_left ((hpm i).2.2.2 x y z) (hc0 i)
        _ = ∑' i : ℕ+, (1 / 2 ^ (i : ℕ)) * ρ i x y + ∑' i : ℕ+, (1 / 2 ^ (i : ℕ)) * ρ i y z :=
            Summable.tsum_add (hsum x y) (hsum y z)
  -- positivity off the closure of a point
  have hpos : ∀ x y : X, x ∉ closure ({y} : Set X) → 0 < seriesPseudometric ρ x y := by
    intro x y hx
    have hyA : y ∈ closure ({y} : Set X) := subset_closure (mem_singleton y)
    obtain ⟨i, hi⟩ := hsep x (closure ({y} : Set X)) ⟨y, hyA⟩ isClosed_closure hx
    have hle : distPtSet (ρ i) x (closure ({y} : Set X)) ≤ ρ i x y :=
      distPtSet_le_of_mem_aux (ρ i) (hρ0 i) hyA
    have hterm : (1 / 2 ^ (i : ℕ)) * ρ i x y ≤ seriesPseudometric ρ x y :=
      (hsum x y).le_tsum i (fun j _ => mul_nonneg (hc0 j) (hρ0 j x y))
    have hpos_term : 0 < (1 / 2 ^ (i : ℕ)) * ρ i x y :=
      mul_pos (by positivity) (lt_of_lt_of_le hi hle)
    exact lt_of_lt_of_le hpos_term hterm
  -- separation: uses T₀ to get one of the two points outside the closure of the other
  have hsepZ : ∀ x y, seriesPseudometric ρ x y = 0 → x = y := by
    intro x y h
    by_contra hne
    by_cases hxy : x ∈ closure ({y} : Set X)
    · by_cases hyx : y ∈ closure ({x} : Set X)
      · exact hne (Specializes.antisymm (specializes_iff_mem_closure.2 hxy)
          (specializes_iff_mem_closure.2 hyx)).eq.symm
      · linarith [hpos y x hyx, hpsd.2.2.1 x y]
    · linarith [hpos x y hxy]
  have hzero : ∀ x, seriesPseudometric ρ x x = 0 := hpsd.1
  have hcontS : Continuous fun p : X × X => seriesPseudometric ρ p.1 p.2 := by
    refine continuous_tsum (f := fun (i : ℕ+) (p : X × X) => (1 / 2 ^ (i : ℕ)) * ρ i p.1 p.2)
      (u := fun i : ℕ+ => (1 : ℝ) / 2 ^ (i : ℕ)) (fun i => continuous_const.mul (hcont i))
      hgeom (fun i p => ?_)
    show ‖(1 / 2 ^ (i : ℕ)) * ρ i p.1 p.2‖ ≤ 1 / 2 ^ (i : ℕ)
    rw [Real.norm_eq_abs, abs_of_nonneg (mul_nonneg (hc0 i) (hρ0 i p.1 p.2))]
    exact mul_le_of_le_one_right (hc0 i) (hρ1 i p.1 p.2)
  have hcontx : ∀ x : X, Continuous fun y => seriesPseudometric ρ x y := fun x =>
    hcontS.comp (continuous_const.prodMk continuous_id)
  refine ⟨⟨hpsd, hsepZ⟩, ?_⟩
  ext U
  constructor
  · intro hU
    refine isOpen_iff_forall_mem_open.2 fun x hx => ?_
    obtain ⟨r, hr, hball⟩ := (isOpen_metricTopology_iff).1 hU x hx
    refine ⟨{y | seriesPseudometric ρ x y < r}, fun y hy => hball y hy, ?_, ?_⟩
    · exact isOpen_lt (hcontx x) continuous_const
    · show seriesPseudometric ρ x x < r
      rw [hzero x]
      exact hr
  · intro hU
    refine (isOpen_metricTopology_iff).2 fun x hx => ?_
    by_cases hF : Uᶜ.Nonempty
    · have hxF : x ∉ Uᶜ := fun h => h hx
      obtain ⟨i, hi⟩ := hsep x Uᶜ hF hU.isClosed_compl hxF
      refine ⟨(1 / 2 ^ (i : ℕ)) * distPtSet (ρ i) x Uᶜ, mul_pos (by positivity) hi,
        fun y hy => ?_⟩
      by_contra hyU
      have hyF : y ∈ Uᶜ := hyU
      have h1 : distPtSet (ρ i) x Uᶜ ≤ ρ i x y := distPtSet_le_of_mem_aux (ρ i) (hρ0 i) hyF
      have h2 : (1 / 2 ^ (i : ℕ)) * ρ i x y ≤ seriesPseudometric ρ x y :=
        (hsum x y).le_tsum i (fun j _ => mul_nonneg (hc0 j) (hρ0 j x y))
      have h3 : (1 / 2 ^ (i : ℕ)) * distPtSet (ρ i) x Uᶜ ≤ (1 / 2 ^ (i : ℕ)) * ρ i x y :=
        mul_le_mul_of_nonneg_left h1 (hc0 i)
      linarith
    · refine ⟨1, one_pos, fun y _ => ?_⟩
      by_contra hyU
      exact hF ⟨y, hyU⟩

/-- Engelking 4.4.6. A `T₀` space with a countable family of bounded continuous pseudometrics,
such that every point outside a nonempty closed set is at positive distance from that set for
some member of the family, is metrizable. -/
theorem isMetrizable_of_countable_continuous_pseudometrics {X : Type u} [TopologicalSpace X]
    [T0Space X] (ρ : ℕ+ → X → X → ℝ)
    (hpm : ∀ i, IsPseudometric (ρ i))
    (hbd : ∀ i, diam (ρ i) univ ≤ ENNReal.ofReal 1)
    (hcont : ∀ i, Continuous fun p : X × X => ρ i p.1 p.2)
    (hsep : ∀ (x : X) (A : Set X), A.Nonempty → IsClosed A → x ∉ A →
      ∃ i, 0 < distPtSet (ρ i) x A) :
    IsMetrizable X := by
  unfold IsMetrizable
  exact ⟨seriesPseudometric ρ, isMetricOn_seriesPseudometric_aux ρ hpm hbd hcont hsep⟩

/-- Engelking 4.4.6. Under the same hypotheses, the series `∑ᵢ 2⁻ⁱ ρᵢ` is a metric on the
underlying set of `X`. -/
theorem isMetric_seriesPseudometric_of_countable_continuous_pseudometrics {X : Type u}
    [TopologicalSpace X] [T0Space X] (ρ : ℕ+ → X → X → ℝ)
    (hpm : ∀ i, IsPseudometric (ρ i))
    (hbd : ∀ i, diam (ρ i) univ ≤ ENNReal.ofReal 1)
    (hcont : ∀ i, Continuous fun p : X × X => ρ i p.1 p.2)
    (hsep : ∀ (x : X) (A : Set X), A.Nonempty → IsClosed A → x ∉ A →
      ∃ i, 0 < distPtSet (ρ i) x A) :
    IsMetric (seriesPseudometric ρ) := by
  exact (isMetricOn_seriesPseudometric_aux ρ hpm hbd hcont hsep).1

/-- Engelking 4.4.6. Under the same hypotheses, the series `∑ᵢ 2⁻ⁱ ρᵢ` is a metric on the space
`X`, that is, it is a metric on the set `X` inducing the topology of `X`. -/
theorem isMetricOn_seriesPseudometric_of_countable_continuous_pseudometrics {X : Type u}
    [TopologicalSpace X] [T0Space X] (ρ : ℕ+ → X → X → ℝ)
    (hpm : ∀ i, IsPseudometric (ρ i))
    (hbd : ∀ i, diam (ρ i) univ ≤ ENNReal.ofReal 1)
    (hcont : ∀ i, Continuous fun p : X × X => ρ i p.1 p.2)
    (hsep : ∀ (x : X) (A : Set X), A.Nonempty → IsClosed A → x ∉ A →
      ∃ i, 0 < distPtSet (ρ i) x A) :
    IsMetricOn (seriesPseudometric ρ) := by
  exact isMetricOn_seriesPseudometric_aux ρ hpm hbd hcont hsep

end Engelking

end I4_4_6

section I4_4_8

open Set Topology
namespace Engelking

universe u

/-- Engelking 4.4.8 (Bing metrization theorem). A topological space is metrizable if and only if it is
regular and has a base that is σ-discrete. -/
theorem isMetrizable_iff_isRegularSpace_and_exists_isBase_isSigmaDiscreteSet
    {X : Type u} [TopologicalSpace X] :
    IsMetrizable X ↔
      IsRegularSpace X ∧ ∃ B : Set (Set X), IsBase B ∧ IsSigmaDiscreteSet B := by
  constructor
  · intro hX
    -- A metrizable space is regular, and has a σ-discrete base by 4.4.3.
    have hM : TopologicalSpace.MetrizableSpace X := isMetrizable_iff_metrizableSpace.1 hX
    exact ⟨isRegularSpace_iff.2 ⟨inferInstance, inferInstance⟩,
      exists_isBase_isSigmaDiscreteSet_of_isMetrizable X hX⟩
  · rintro ⟨hreg, B, hB, hσ⟩
    -- A σ-discrete family is σ-locally finite, so Nagata–Smirnov (4.4.7) applies.
    exact (isMetrizable_iff_isRegularSpace_and_exists_isBase_isSigmaLocallyFiniteSet X).2
      ⟨hreg, B, hB, isSigmaLocallyFiniteSet_of_isSigmaDiscreteSet hσ⟩

end Engelking

end I4_4_8

section I4_4_9

open Set Topology
namespace Engelking

universe u

/-! ### Helpers about the hedgehog and about pasting functions on a discrete family -/

/-- A hedgehog point determines its height and spine, unless both heights are `0`. -/
private theorem hedgehogPointJ_eq_iff (m : Cardinal.{u}) {s s' : m.out} {a b : unitInterval}
    (h : hedgehogPointJ m s a = hedgehogPointJ m s' b) :
    (a = 0 ∧ b = 0) ∨ (s = s' ∧ a = b) := by
  unfold hedgehogPointJ hedgehogPoint at h
  rcases Quotient.exact h with ⟨h1, h2⟩ | h3
  · exact Or.inl ⟨h1, h2⟩
  · exact Or.inr ⟨congrArg Prod.fst h3, congrArg Prod.snd h3⟩

/-- All hedgehog points of height `0` coincide (the centre). -/
private theorem hedgehogPointJ_zero (m : Cardinal.{u}) (s s' : m.out) :
    hedgehogPointJ m s 0 = hedgehogPointJ m s' 0 := by
  unfold hedgehogPointJ hedgehogPoint
  exact Quotient.sound (show (hedgehogSetoid m.out).r (s, 0) (s', 0) from Or.inl ⟨rfl, rfl⟩)

/-- The points of positive height on one spine form an open subset of the hedgehog. -/
private theorem isOpen_spinePos (m : Cardinal.{u}) (s : m.out) :
    IsOpen {y : Hedgehog m | ∃ h : unitInterval, 0 < (h : ℝ) ∧ y = hedgehogPointJ m s h} := by
  refine (isOpen_metricTopology_iff (ρ := hedgehogMetricJ m)).2 ?_
  rintro y ⟨h, hh, rfl⟩
  refine ⟨(h : ℝ), hh, ?_⟩
  intro z hz
  obtain ⟨p, rfl⟩ := Quotient.exists_rep z
  change hedgehogMetric m.out (Quotient.mk _ (s, h)) (Quotient.mk _ p) < (h : ℝ) at hz
  rw [hedgehogMetric_mk] at hz
  by_cases hs : s = p.1
  · rw [hedgehogDist_of_eq (show (s, h).1 = p.1 from hs)] at hz
    dsimp only at hz
    have h1 := (abs_lt.1 hz).2
    refine ⟨p.2, ?_, ?_⟩
    · show (0 : ℝ) < (p.2 : ℝ)
      linarith
    · show Quotient.mk _ p = Quotient.mk _ (s, p.2)
      exact congrArg (Quotient.mk _) (Prod.ext hs.symm rfl)
  · rw [hedgehogDist_of_ne (show (s, h).1 ≠ p.1 from hs)] at hz
    dsimp only at hz
    exfalso
    linarith [(p.2).2.1]

/-- A family `𝓖` of sets is *locally discrete*: every point has an open neighbourhood meeting at
most one member of `𝓖`. -/
private def LocallyDiscrete {Y : Type u} [TopologicalSpace Y] (𝓖 : Set (Set Y)) : Prop :=
  ∀ x : Y, ∃ W : Set Y, IsOpen W ∧ x ∈ W ∧
    ∀ A ∈ 𝓖, ∀ B ∈ 𝓖, (W ∩ A).Nonempty → (W ∩ B).Nonempty → A = B

private theorem locallyDiscrete_of_discreteSet {Y : Type u} [TopologicalSpace Y] {𝓕 : Set (Set Y)}
    (h : DiscreteSet 𝓕) : LocallyDiscrete 𝓕 := by
  intro x
  obtain ⟨V, hV, hsub⟩ := h x
  refine ⟨V, hV.1, hV.2, fun A hA B hB hAV hBV => ?_⟩
  have := hsub (show (⟨A, hA⟩ : 𝓕) ∈ {s : 𝓕 | (V ∩ (s : Set Y)).Nonempty} from hAV)
    (show (⟨B, hB⟩ : 𝓕) ∈ {s : 𝓕 | (V ∩ (s : Set Y)).Nonempty} from hBV)
  exact congrArg Subtype.val this

private theorem LocallyDiscrete.mono_I4_4_9 {Y : Type u} [TopologicalSpace Y] {𝓖 𝓖' : Set (Set Y)}
    (h : LocallyDiscrete 𝓖) (hsub : 𝓖' ⊆ 𝓖) : LocallyDiscrete 𝓖' := by
  intro x
  obtain ⟨W, hW, hxW, hs⟩ := h x
  exact ⟨W, hW, hxW, fun A hA B hB => hs A (hsub hA) B (hsub hB)⟩

/-- The pasted cover of a locally discrete family: the closures of its members, together with
the complement of their union (indexed by `none`). -/
private def pasteSet {Y : Type u} [TopologicalSpace Y] (𝓖 : Set (Set Y)) : Option 𝓖 → Set Y
  | none => (⋃₀ 𝓖)ᶜ
  | some A => closure (A : Set Y)

/-- The maps on the pasted cover: the spine map on the closure of a member, the centre on the
complement of the union. -/
private noncomputable def pasteMap {Y : Type u} [TopologicalSpace Y] (m : Cardinal.{u})
    (ι : Set Y → m.out) (gA : Set Y → Y → unitInterval) (s0 : m.out) (𝓖 : Set (Set Y)) :
    (o : Option 𝓖) → pasteSet 𝓖 o → Hedgehog m
  | none, _ => hedgehogPointJ m s0 0
  | some A, x => hedgehogPointJ m (ι A) (gA A x.1)

/-- Pasting over a locally discrete family of open sets, each the non-zero set of a continuous
function. -/
private theorem exists_pasting {Y : Type u} [TopologicalSpace Y] (hY : IsMetrizable Y)
    (m : Cardinal.{u}) (hm : Cardinal.aleph0 ≤ m) (s0 : m.out) (ι : Set Y → m.out)
    (𝓖 : Set (Set Y)) (hopen : ∀ A ∈ 𝓖, IsOpen A) (hloc : LocallyDiscrete 𝓖)
    (hι : Set.InjOn ι 𝓖) :
    ∃ g : Y → Hedgehog m, Continuous g ∧
      ∀ A ∈ 𝓖, ∀ x ∈ A, ∀ F : Set Y, Disjoint A F → g x ∉ closure (g '' F) := by
  classical
  have hfun : ∀ A ∈ 𝓖, ∃ g : Y → unitInterval, Continuous g ∧ A = {y | g y ≠ 0} := by
    intro A hA
    obtain ⟨g, hg, hgA⟩ :=
      isFunctionallyClosed_of_isClosed_of_isMetrizable hY (hopen A hA).isClosed_compl
    refine ⟨g, hg, ?_⟩
    ext y
    show y ∈ A ↔ g y ≠ 0
    have h := Set.ext_iff.1 hgA y
    simp only [mem_compl_iff, mem_preimage, mem_singleton_iff] at h
    constructor
    · intro hy hg0
      exact h.2 hg0 hy
    · intro hne
      by_contra hy
      exact hne (h.1 hy)
  choose! gA hgAc hgAeq using hfun
  have key0 : ∀ A ∈ 𝓖, ∀ x, x ∉ A → gA A x = 0 := by
    intro A hA x hx
    by_contra hne
    apply hx
    rw [hgAeq A hA]
    exact hne
  have keyp : ∀ A ∈ 𝓖, ∀ x ∈ A, gA A x ≠ 0 := by
    intro A hA x hx
    rw [hgAeq A hA] at hx
    exact hx
  have hcov : IsCover (pasteSet 𝓖) := by
    unfold IsCover
    apply Set.eq_univ_of_forall
    intro x
    by_cases hx : x ∈ ⋃₀ 𝓖
    · obtain ⟨A, hA, hxA⟩ := Set.mem_sUnion.1 hx
      exact Set.mem_iUnion.2 ⟨some ⟨A, hA⟩, subset_closure hxA⟩
    · exact Set.mem_iUnion.2 ⟨none, hx⟩
  have hclosed : ∀ o, IsClosed (pasteSet 𝓖 o) := by
    intro o
    cases o with
    | none => exact (isOpen_sUnion fun A hA => hopen A hA).isClosed_compl
    | some A => exact isClosed_closure
  have hcc : IsClosedCover (pasteSet 𝓖) := ⟨hcov, hclosed⟩
  have hlf : LocallyFiniteFamily (pasteSet 𝓖) := by
    unfold LocallyFiniteFamily
    intro x
    obtain ⟨W, hW, hxW, hWsub⟩ := hloc x
    refine ⟨W, ⟨hW, hxW⟩, ?_⟩
    have hT : {A : 𝓖 | (W ∩ (A : Set Y)).Nonempty}.Finite := by
      apply Set.Subsingleton.finite
      intro A hA B hB
      exact Subtype.ext (hWsub A.1 A.2 B.1 B.2 hA hB)
    refine ((hT.image some).insert none).subset ?_
    rintro (_ | A) hmem
    · exact Set.mem_insert _ _
    · obtain ⟨y, hyW, hy⟩ := hmem
      have hAW : (W ∩ (A : Set Y)).Nonempty := mem_closure_iff.1 hy W hW hyW
      exact Set.mem_insert_of_mem _ ⟨A, hAW, rfl⟩
  have hpc : ∀ o, Continuous (pasteMap m ι gA s0 𝓖 o) := by
    intro o
    cases o with
    | none => exact continuous_const
    | some A =>
      exact (hedgehogPoint_isEmbedding m hm (ι A.1)).continuous.comp
        ((hgAc A.1 A.2).comp continuous_subtypeVal)
  have hcompat : AreCompatible (pasteSet 𝓖) (pasteMap m ι gA s0 𝓖) := by
    unfold AreCompatible
    intro o₁ o₂ x h₁ h₂
    cases o₁ with
    | none =>
      cases o₂ with
      | none => rfl
      | some B =>
        have h₁' : x ∉ ⋃₀ 𝓖 := h₁
        have hxB : x ∉ B.1 := fun hxB => h₁' (Set.mem_sUnion.2 ⟨B.1, B.2, hxB⟩)
        show hedgehogPointJ m s0 0 = hedgehogPointJ m (ι B.1) (gA B.1 x)
        rw [key0 B.1 B.2 x hxB]
        exact hedgehogPointJ_zero m _ _
    | some A =>
      cases o₂ with
      | none =>
        have h₂' : x ∉ ⋃₀ 𝓖 := h₂
        have hxA : x ∉ A.1 := fun hxA => h₂' (Set.mem_sUnion.2 ⟨A.1, A.2, hxA⟩)
        show hedgehogPointJ m (ι A.1) (gA A.1 x) = hedgehogPointJ m s0 0
        rw [key0 A.1 A.2 x hxA]
        exact hedgehogPointJ_zero m _ _
      | some B =>
        by_cases hAB : A = B
        · subst hAB
          rfl
        · exfalso
          obtain ⟨W, hW, hxW, hWsub⟩ := hloc x
          have hA' : (W ∩ (A : Set Y)).Nonempty := mem_closure_iff.1 h₁ W hW hxW
          have hB' : (W ∩ (B : Set Y)).Nonempty := mem_closure_iff.1 h₂ W hW hxW
          exact hAB (Subtype.ext (hWsub A.1 A.2 B.1 B.2 hA' hB'))
  obtain ⟨g, hcomb, hgc⟩ := exists_continuous_isCombination_of_locallyFinite_closedCover
    hcc hlf (pasteMap m ι gA s0 𝓖) hpc hcompat
  refine ⟨g, hgc, ?_⟩
  intro A hA x hx F hdisj hcl
  have hgx : g x = hedgehogPointJ m (ι A) (gA A x) :=
    hcomb (some ⟨A, hA⟩) ⟨x, subset_closure hx⟩
  have hpos : (0 : ℝ) < (gA A x : ℝ) := by
    rcases lt_or_eq_of_le (gA A x).2.1 with h | h
    · exact h
    · exact absurd (Subtype.ext h.symm) (keyp A hA x hx)
  have hgO : g x ∈ {y : Hedgehog m | ∃ h : unitInterval, 0 < (h : ℝ) ∧
      y = hedgehogPointJ m (ι A) h} :=
    ⟨gA A x, hpos, hgx⟩
  obtain ⟨y, hyO, w, hwF, rfl⟩ := mem_closure_iff.1 hcl _ (isOpen_spinePos m (ι A)) hgO
  obtain ⟨h, hh, hyeq⟩ := hyO
  by_cases hw : w ∈ ⋃₀ 𝓖
  · obtain ⟨B, hB, hwB⟩ := Set.mem_sUnion.1 hw
    have hgw : g w = hedgehogPointJ m (ι B) (gA B w) :=
      hcomb (some ⟨B, hB⟩) ⟨w, subset_closure hwB⟩
    rcases hedgehogPointJ_eq_iff m (hgw.symm.trans hyeq) with ⟨h1, _⟩ | ⟨hs, _⟩
    · exact keyp B hB w hwB h1
    · have hBA : B = A := hι hB hA hs
      rw [hBA] at hwB
      exact Set.disjoint_left.1 hdisj hwB hwF
  · have hgw : g w = hedgehogPointJ m s0 0 := hcomb none ⟨w, hw⟩
    have hh0 : h = 0 := by
      rcases hedgehogPointJ_eq_iff m (hgw.symm.trans hyeq) with ⟨_, h2⟩ | ⟨_, h2⟩
      · exact h2
      · exact h2.symm
    rw [hh0] at hh
    simp at hh

/-- The family of pasted maps for a locally discrete family, as in the book's proof of 4.4.9. -/
private theorem exists_family_nat (Y : Type u) [TopologicalSpace Y] (m : Cardinal.{u})
    (hm : Cardinal.aleph0 ≤ m) (hY : IsMetrizable Y) (hw : weight Y ≤ m) :
    ∃ f : ℕ → Y → Hedgehog m, (∀ n, Continuous (f n)) ∧
      ∀ (x : Y) (F : Set Y), IsClosed F → x ∉ F → ∃ n, f n x ∉ closure (f n '' F) := by
  classical
  obtain ⟨B, hBbase, hBsd⟩ := exists_isBase_isSigmaDiscreteSet_of_isMetrizable Y hY
  obtain ⟨B₀, hB₀base, hB₀card, hB₀sub⟩ := exists_isBase_subset_card_le_of_weight_le hw hBbase
  obtain ⟨Fam, hFamD, hBeq⟩ := hBsd
  have hB₀ub : ∀ A ∈ B₀, ∃ n, A ∈ Fam n := by
    intro A hA
    have hAB : A ∈ B := hB₀sub hA
    rw [hBeq] at hAB
    exact Set.mem_iUnion.1 hAB
  have hm0 : m ≠ 0 := (Cardinal.aleph0_pos.trans_le hm).ne'
  obtain ⟨s0⟩ : Nonempty m.out := Cardinal.mk_ne_zero_iff.1 (by rw [Cardinal.mk_out]; exact hm0)
  obtain ⟨eι⟩ := (Cardinal.le_def B₀ m.out).1 (by rw [Cardinal.mk_out]; exact hB₀card)
  obtain ⟨ι, hιdef⟩ : ∃ ι : Set Y → m.out, ∀ A (hA : A ∈ B₀), ι A = eι ⟨A, hA⟩ :=
    ⟨fun A => if h : A ∈ B₀ then eι ⟨A, h⟩ else s0, fun A hA => by simp [hA]⟩
  have hι : Set.InjOn ι B₀ := by
    intro A hA A' hA' hAA'
    rw [hιdef A hA, hιdef A' hA'] at hAA'
    exact congrArg Subtype.val (eι.injective hAA')
  have hper : ∀ n, ∃ g : Y → Hedgehog m, Continuous g ∧
      ∀ A ∈ B₀ ∩ Fam n, ∀ x ∈ A, ∀ F : Set Y, Disjoint A F → g x ∉ closure (g '' F) := by
    intro n
    exact exists_pasting hY m hm s0 ι (B₀ ∩ Fam n) (fun A hA => hB₀base.1 A hA.1)
      ((locallyDiscrete_of_discreteSet (hFamD n)).mono_I4_4_9 Set.inter_subset_right)
      (hι.mono Set.inter_subset_left)
  choose g hgc hgsep using hper
  refine ⟨g, hgc, ?_⟩
  intro x F hF hxF
  obtain ⟨U, hU, hxU, hUF⟩ :=
    (isBase_iff_forall_isNbhd.1 hB₀base).2 x Fᶜ ⟨hF.isOpen_compl, hxF⟩
  obtain ⟨n, hn⟩ := hB₀ub U hU
  exact ⟨n, hgsep n U ⟨hU, hn⟩ x hxU F (Set.disjoint_left.2 fun y hyU hyF => hUF hyU hyF)⟩

/-- A metrizable space of weight at most `m` embeds into `[J(m)]^{ℵ₀}`. -/
private theorem isEmbeddableIn_power_of (m : Cardinal.{u}) (hm : Cardinal.aleph0 ≤ m)
    (Y : Type u) [TopologicalSpace Y] (hY : IsMetrizable Y) (hw : weight Y ≤ m) :
    IsEmbeddableIn Y (Power (Hedgehog m) Cardinal.aleph0) := by
  obtain ⟨f, hfc, hsep⟩ := exists_family_nat Y m hm hY hw
  have hmet : TopologicalSpace.MetrizableSpace Y := isMetrizable_iff_metrizableSpace.1 hY
  have : T1Space Y := inferInstance
  have : Infinite Cardinal.aleph0.out := Cardinal.infinite_iff.2 (Cardinal.mk_out _).ge
  obtain ⟨π, hπ⟩ : ∃ π : Cardinal.aleph0.out → ℕ, ∀ n, π (Infinite.natEmbedding _ n) = n :=
    ⟨Function.invFun (Infinite.natEmbedding _),
      fun n => Function.leftInverse_invFun (Infinite.natEmbedding _).injective n⟩
  have hsepc : ∀ (x : Y) (F : Set Y), IsClosed F → x ∉ F →
      ∃ s : Cardinal.aleph0.out, f (π s) x ∉ closure (f (π s) '' F) := by
    intro x F hF hx
    obtain ⟨n, hn⟩ := hsep x F hF hx
    refine ⟨Infinite.natEmbedding _ n, ?_⟩
    rw [hπ]
    exact hn
  have hsepp : ∀ x y : Y, x ≠ y → ∃ s : Cardinal.aleph0.out, f (π s) x ≠ f (π s) y := by
    intro x y hxy
    obtain ⟨s, hs⟩ := hsepc x {y} isClosed_singleton (fun h => hxy (Set.mem_singleton_iff.1 h))
    exact ⟨s, fun heq => hs (by rw [heq]; exact subset_closure (mem_image_of_mem _ rfl))⟩
  exact ⟨diagonalMap (fun s : Cardinal.aleph0.out => f (π s)),
    isEmbedding_diagonalMap_of_familySeparatesPointsAndClosedSets
      (fun s : Cardinal.aleph0.out => f (π s)) (fun s => hfc (π s)) hsepp hsepc⟩

/-- Engelking 2.3.13-style bound: an embedding does not increase the weight. -/
private theorem weight_le_of_isEmbedding_aux_I4_4_9 {X Y : Type u} [TopologicalSpace X]
    [TopologicalSpace Y] {f : X → Y} (hf : Topology.IsEmbedding f) : weight X ≤ weight Y := by
  obtain ⟨B, hB, hcard⟩ := exists_isBase_mk_eq_weight (X := Y)
  have hB' : IsBase ((fun U : Set Y => f ⁻¹' U) '' B) := by
    refine ⟨?_, ?_⟩
    · rintro _ ⟨U, hU, rfl⟩
      exact (hB.1 U hU).preimage hf.continuous
    · intro V hV hne
      obtain ⟨W, hW, rfl⟩ := (hf.isInducing.isOpen_iff).1 hV
      have hWne : W.Nonempty := by
        obtain ⟨x, hx⟩ := hne
        exact ⟨f x, hx⟩
      obtain ⟨A, hAB, hA⟩ := hB.2 W hW hWne
      refine ⟨(fun U : Set Y => f ⁻¹' U) '' A, ?_, ?_⟩
      · rintro _ ⟨U, hU, rfl⟩
        exact ⟨U, hAB hU, rfl⟩
      · rw [hA]
        ext x
        simp
  calc weight X ≤ Cardinal.mk ((fun U : Set Y => f ⁻¹' U) '' B) := weight_le_mk hB'
    _ ≤ Cardinal.mk B := Cardinal.mk_image_le
    _ = weight Y := hcard

private theorem isMetrizable_hedgehog' (m : Cardinal.{u}) : IsMetrizable (Hedgehog m) :=
  ⟨hedgehogMetricJ m, isMetric_hedgehogMetric m.out, (topology_hedgehog m).symm⟩

/-! ### The three statements of 4.4.9 -/

/-- Engelking 4.4.9. For an infinite cardinal `m`, the countable power `[J(m)]^{ℵ₀}` of the hedgehog
`J(m)` is a metrizable space of weight `m`. -/
theorem isMetrizable_power_hedgehog_aleph0 (m : Cardinal.{u}) (hm : Cardinal.aleph0 ≤ m) :
    IsMetrizable (Power (Hedgehog m) Cardinal.aleph0) := by
  have _unused := hm
  have hcount : Countable Cardinal.aleph0.out := Cardinal.mk_le_aleph0_iff.1 (Cardinal.mk_out _).le
  obtain ⟨s0⟩ : Nonempty m.out :=
    Cardinal.mk_ne_zero_iff.1 (by
      rw [Cardinal.mk_out]
      exact (Cardinal.aleph0_pos.trans_le hm).ne')
  exact (isMetrizable_pi_iff (fun _ : Cardinal.aleph0.out => ⟨hedgehogPointJ m s0 0⟩)).2
    ⟨fun _ => isMetrizable_hedgehog' m, Set.univ, Set.countable_univ,
      fun s hs => absurd (Set.mem_univ s) hs⟩

/-- Engelking 4.4.9. For an infinite cardinal `m`, the countable power `[J(m)]^{ℵ₀}` of the hedgehog
`J(m)` has weight `m`. -/
theorem weight_power_hedgehog_aleph0 (m : Cardinal.{u}) (hm : Cardinal.aleph0 ≤ m) :
    weight (Power (Hedgehog m) Cardinal.aleph0) = m := by
  apply le_antisymm
  · exact weight_pi_le_of_forall_weight_le (X := fun _ : Cardinal.aleph0.out => Hedgehog m) hm
      (fun _ => (weight_hedgehog_eq m hm).le) (by rw [Cardinal.mk_out]; exact hm)
  · obtain ⟨f, hf⟩ := isEmbeddableIn_power_of m hm (Hedgehog m) (isMetrizable_hedgehog' m)
      (weight_hedgehog_eq m hm).le
    exact (weight_hedgehog_eq m hm).ge.trans (weight_le_of_isEmbedding_aux_I4_4_9 hf)

/-- Engelking 4.4.9. For an infinite cardinal `m`, the countable power `[J(m)]^{ℵ₀}` of the hedgehog
`J(m)` is universal for the metrizable spaces of weight `m`: it is itself such a space, and every
metrizable space of weight `m` embeds in it. -/
theorem isUniversalFor_metrizable_weight_power_hedgehog_aleph0 (m : Cardinal.{u})
    (hm : Cardinal.aleph0 ≤ m) :
    IsUniversalFor (fun (Y : Type u) [TopologicalSpace Y] => IsMetrizable Y ∧ weight Y = m)
      (Power (Hedgehog m) Cardinal.aleph0) := by
  refine ⟨⟨isMetrizable_power_hedgehog_aleph0 m hm, weight_power_hedgehog_aleph0 m hm⟩, ?_⟩
  intro Y _ hY
  exact isEmbeddableIn_power_of m hm Y hY.1 hY.2.le

end Engelking

end I4_4_9
