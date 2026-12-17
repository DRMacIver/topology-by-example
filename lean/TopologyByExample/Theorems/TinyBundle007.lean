/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import Mathlib.Order.Filter.AtTopBot.Finite
public import Mathlib.Topology.Algebra.Module.LocallyConvex
public import Mathlib.Topology.Compactness.Lindelof
public import Mathlib.Topology.Constructions
public import TopologyByExample.Spaces.HalfOpenInterval
public import TopologyByExample.Spaces.UnitInterval
public import TopologyByExample.Theorems.ArcConnectedness
public import TopologyByExample.Theorems.Disconnectedness
public import TopologyByExample.Theorems.SparseTwin009
public import TopologyByExample.Theorems.SparseTwin014
public import TopologyByExample.Theorems.TinyBundle006
public import TopologyByExample.Theorems.UltraconnectedDispersion

/-!
# `TopologyByExample.Theorems.TinyBundle007`

Antichain bundle of 7 small modules to reduce per-file Lean startup overhead.

This file was consolidated by Antigravity (Google's AI model) working under the
direction of David R. MacIver, who reviews it and is responsible for it.
-/

-- Source: TopologyByExample.Theorems.FinitePowerSelection
section _Consolidated_001

/-!
# Finite powers of omega-selection spaces

An open neighbourhood of the finite power of a finite subset contains the
finite power of an open neighbourhood of that subset. This explicit uniform
shrinking reduces omega covers of a finite power to omega covers of the
original space. Consequently single omega-to-omega selection is preserved
by finite powers, and every finite power is Rothberger.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public noncomputable section

open Set Topology

namespace TopologyByExample.SelectionPrinciples

universe u v
variable {X : Type u} [TopologicalSpace X] {ι : Type v} [Finite ι]

/-- Uniformly shrink around a finite set inside an open neighbourhood of its finite power. -/
theorem exists_open_uniform_power (F : Finset X) {W : Set (ι → X)} (hW : IsOpen W)
    (hF : Set.univ.pi (fun _ : ι ↦ (↑F : Set X)) ⊆ W) :
    ∃ U : Set X, IsOpen U ∧ (↑F : Set X) ⊆ U ∧ Set.univ.pi (fun _ : ι ↦ U) ⊆ W := by
  classical
  have hp : ∀ p : ι → F, ∃ V : ι → Set X,
      (∀ i, IsOpen (V i) ∧ (p i).val ∈ V i) ∧ Set.univ.pi V ⊆ W := by
    intro p
    exact isOpen_pi_iff'.mp hW (fun i ↦ (p i).val)
      (hF (fun i _ ↦ (p i).property))
  choose V hV hpV using hp
  let O : F → Set X := fun x ↦ ⋂ p : ι → F, ⋂ i : ι, ⋂ (_ : p i = x), V p i
  let U : Set X := ⋃ x : F, O x
  have hO (x : F) : IsOpen (O x) := isOpen_iInter_of_finite (fun p ↦
    isOpen_iInter_of_finite (fun i ↦ isOpen_iInter_of_finite (fun _ ↦ (hV p i).1)))
  refine ⟨U, isOpen_iUnion hO, ?_, ?_⟩
  · intro x hx
    apply mem_iUnion.mpr
    refine ⟨⟨x, hx⟩, ?_⟩
    simp only [O, mem_iInter]
    intro p i he
    have h := (hV p i).2
    simpa only [he] using h
  · intro f hf
    have hchoice : ∀ i, ∃ x : F, f i ∈ O x := fun i ↦ mem_iUnion.mp (hf i (mem_univ i))
    choose p hp using hchoice
    apply hpV p
    intro i _
    exact mem_iInter.mp (mem_iInter.mp (mem_iInter.mp (hp i) p) i) rfl

namespace FinitePowerSelection

/-- Open sets whose uniform powers refine one member of a given cover. -/
def uniformFamily (𝒰 : Set (Set (ι → X))) : Set (Set X) :=
  {U | IsOpen U ∧ ∃ W ∈ 𝒰, Set.univ.pi (fun _ : ι ↦ U) ⊆ W}

/-- Uniform refinements of an open omega cover form an open omega cover. -/
theorem uniformFamily_isOmega {𝒰 : Set (Set (ι → X))}
    (h𝒰 : 𝒰 ∈ omegaCovers (ι → X)) : uniformFamily 𝒰 ∈ omegaCovers X := by
  classical
  let : Fintype ι := Fintype.ofFinite ι
  have hfinite : ∀ F : Finset X, ∃ U ∈ uniformFamily 𝒰, (↑F : Set X) ⊆ U := by
    intro F
    let P : Finset (ι → X) := Finset.univ.image (fun p : ι → F ↦ fun i ↦ (p i).val)
    obtain ⟨W, hW, hPW⟩ := h𝒰.2.finite_subset P
    have hFW : Set.univ.pi (fun _ : ι ↦ (↑F : Set X)) ⊆ W := by
      intro f hf
      apply hPW
      exact Finset.mem_image.mpr ⟨fun i ↦ ⟨f i, hf i (mem_univ i)⟩,
        Finset.mem_univ _, rfl⟩
    obtain ⟨U, ho, hFU, hUW⟩ := exists_open_uniform_power F (h𝒰.1.isOpen W hW) hFW
    exact ⟨U, ⟨ho, W, hW, hUW⟩, hFU⟩
  have hc : IsCover (uniformFamily 𝒰) := by
    refine ⟨?_, ?_, ?_⟩
    · obtain ⟨U, hU, _⟩ := hfinite ∅
      exact ⟨U, hU⟩
    · intro x
      obtain ⟨U, hU, hx⟩ := hfinite {x}
      exact ⟨U, hU, hx (Finset.mem_singleton_self x)⟩
    · rintro ⟨_, W, hW, hsub⟩
      apply h𝒰.1.not_univ
      have he : W = univ := eq_univ_iff_forall.mpr (fun f ↦ hsub (fun _ _ ↦ trivial))
      exact he ▸ hW
  exact ⟨⟨hc, fun _ h ↦ h.1⟩, ⟨hc, hfinite⟩⟩

end FinitePowerSelection

/-- Single omega-to-omega selection is preserved by every finite power. -/
theorem sOne_omega_omega_finite_power
    (h : SOne (omegaCovers X) (omegaCovers X)) :
    SOne (omegaCovers (ι → X)) (omegaCovers (ι → X)) := by
  classical
  let : Fintype ι := Fintype.ofFinite ι
  intro 𝒰 h𝒰
  obtain ⟨U, hU, huω⟩ := h (fun n ↦ FinitePowerSelection.uniformFamily (𝒰 n))
    (fun n ↦ FinitePowerSelection.uniformFamily_isOmega (h𝒰 n))
  choose W hW hUW using fun n ↦ (hU n).2
  have hfinite : ∀ F : Finset (ι → X), ∃ n, (↑F : Set (ι → X)) ⊆ W n := by
    intro F
    let A : Finset X := F.biUnion (fun f ↦ Finset.univ.image f)
    obtain ⟨V, ⟨n, rfl⟩, hAV⟩ := huω.2.finite_subset A
    refine ⟨n, ?_⟩
    intro f hf
    apply hUW n
    intro i _
    exact hAV (Finset.mem_biUnion.mpr ⟨f, hf,
      Finset.mem_image.mpr ⟨i, Finset.mem_univ _, rfl⟩⟩)
  have hc : IsOpenCover (range W) := isOpenCover_range_selection
    (fun n ↦ (h𝒰 n).1) hW (fun x ↦ by
      obtain ⟨n, hn⟩ := hfinite {x}
      exact ⟨n, hn (Finset.mem_singleton_self x)⟩)
  refine ⟨W, hW, hc, hc.toIsCover, ?_⟩
  intro F
  obtain ⟨n, hn⟩ := hfinite F
  exact ⟨W n, mem_range_self n, hn⟩

/-- Every finite power of an omega-selection space is Rothberger. -/
theorem rothberger_finite_power_of_sOne_omega_omega
    (h : SOne (omegaCovers X) (omegaCovers X)) : Rothberger (ι → X) :=
  rothberger_of_sOne_omega_omega (sOne_omega_omega_finite_power h)

end TopologyByExample.SelectionPrinciples
end

end _Consolidated_001

-- Source: TopologyByExample.Theorems.SelectionSequences
section _Consolidated_002

/-!
# Removing repetitions and repeating finite selections

An infinite range admits an increasing subsequence with distinct values.
For gamma covers this gives genuine eventual membership along the subsequence.
For Menger spaces, applying the selection property to every tail and combining
finitely many selections at each index makes every point recur infinitely often.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public noncomputable section

open Set Filter Topology

namespace TopologyByExample.SelectionPrinciples

/-- An infinite range has a strictly increasing subsequence with distinct values. -/
theorem exists_strictMono_injective_subsequence {α : Type*} {u : ℕ → α}
    (hu : (range u).Infinite) :
    ∃ e : ℕ → ℕ, StrictMono e ∧ Function.Injective (u ∘ e) := by
  classical
  let v := hu.natEmbedding (range u)
  choose e he using fun n ↦ (v n).property
  have hei : Function.Injective e := by
    intro n m h
    apply v.injective
    apply Subtype.ext
    exact (he n).symm.trans (h ▸ he m)
  have ht : Tendsto e atTop atTop := by
    apply tendsto_atTop.2
    intro k
    have hfin := (finite_Iio k).preimage hei.injOn
    simpa only [Nat.cofinite_eq_atTop, mem_preimage, mem_Iio, not_lt] using
      hfin.eventually_cofinite_notMem
  obtain ⟨φ, hφ, hmono⟩ := strictMono_subseq_of_tendsto_atTop ht
  refine ⟨e ∘ φ, hmono, ?_⟩
  intro n m h
  apply hφ.injective
  apply v.injective
  apply Subtype.ext
  exact (he (φ n)).symm.trans (h.trans (he (φ m)))

/-- Distinctly enumerated members of a gamma cover eventually contain each point. -/
theorem IsGammaCover.eventually_mem_of_injective {X : Type*} {𝒰 : Set (Set X)}
    (h𝒰 : IsGammaCover 𝒰) {U : ℕ → Set X} (hU : ∀ n, U n ∈ 𝒰)
    (hi : Function.Injective U) (x : X) : ∀ᶠ n in atTop, x ∈ U n := by
  have hfin := (h𝒰.finite_missing x).preimage hi.injOn
  have h := hfin.eventually_cofinite_notMem
  simpa only [Nat.cofinite_eq_atTop, mem_preimage, mem_ofPred_eq, hU, true_and,
    not_not] using h

/-- An increasing family absorbs each of its finite subfamilies into one member. -/
theorem exists_bound_finite_subfamily {X : Type*} {U : ℕ → Set X}
    (hU : Monotone U) (F : Finset (Set X)) (hF : (↑F : Set (Set X)) ⊆ range U) :
    ∃ k, ⋃₀ (↑F : Set (Set X)) ⊆ U k := by
  classical
  have hex : ∀ V : F, ∃ n, U n = V.val := fun V ↦ hF V.property
  choose n hn using hex
  let k := Finset.univ.sup n
  refine ⟨k, ?_⟩
  rintro x ⟨V, hV, hx⟩
  apply hU (Finset.le_sup (f := n) (Finset.mem_univ (⟨V, hV⟩ : F)))
  exact hn ⟨V, hV⟩ ▸ hx

/-- Menger selections may be arranged to cover every point infinitely often. -/
theorem Menger.frequently_finite_selections {X : Type*} [TopologicalSpace X]
    (hX : Menger X) {𝒰 : ℕ → Set (Set X)} (h𝒰 : ∀ n, IsOpenCover (𝒰 n)) :
    ∃ F : ℕ → Finset (Set X), (∀ n, (↑(F n) : Set (Set X)) ⊆ 𝒰 n) ∧
      ∀ x, ∃ᶠ n in atTop, x ∈ ⋃₀ (↑(F n) : Set (Set X)) := by
  classical
  have he (k : ℕ) := hX (fun n ↦ 𝒰 (n + k)) (fun n ↦ h𝒰 (n + k))
  choose F hF hc using he
  let G (n : ℕ) := (Finset.range (n + 1)).biUnion (fun k ↦ F k (n - k))
  refine ⟨G, ?_, ?_⟩
  · intro n U hU
    obtain ⟨k, hk, hUk⟩ := Finset.mem_biUnion.mp hU
    have hkn := Nat.le_of_lt_succ (Finset.mem_range.mp hk)
    simpa only [Nat.sub_add_cancel hkn] using hF k (n - k) hUk
  · intro x
    rw [frequently_atTop]
    intro k
    obtain ⟨U, hU, hx⟩ := (hc k).covers x
    obtain ⟨n, hn⟩ := mem_iUnion.mp hU
    refine ⟨n + k, Nat.le_add_left _ _, U, ?_, hx⟩
    apply Finset.mem_biUnion.mpr
    refine ⟨k, Finset.mem_range.mpr (Nat.lt_succ_of_le (Nat.le_add_left _ _)), ?_⟩
    simpa only [Nat.add_sub_cancel_right, Finset.mem_coe] using hn

end TopologyByExample.SelectionPrinciples
end

end _Consolidated_002

-- Source: TopologyByExample.Theorems.SmallSelection
section _Consolidated_003

/-!
# Selection properties below the bounding and dominating numbers

Every Lindelöf space smaller than the bounding number is Hurewicz, and every
Lindelöf space smaller than the dominating number is Menger. Countable
subcovers assign a natural-valued function to each point. An eventual bound,
or a function missed by domination, then chooses the required finite sets.
These are the lower-bound halves of the corresponding critical-cardinality
equalities; no converse or existence of a counterexample is assumed here.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public noncomputable section

open Set Filter Cardinal Topology

namespace TopologyByExample.SelectionPrinciples

open CardinalCharacteristics

variable {X : Type}

/-- Every open cover of a Lindelöf space has an enumerated subcover. -/
theorem IsOpenCover.exists_enumeration [TopologicalSpace X] [LindelofSpace X]
    {𝒰 : Set (Set X)} (h𝒰 : IsOpenCover 𝒰) :
    ∃ U : ℕ → Set X, (∀ n, U n ∈ 𝒰) ∧ ∀ x, ∃ n, x ∈ U n := by
  let : Nonempty 𝒰 := h𝒰.nonempty.to_subtype
  obtain ⟨f, hf⟩ := isLindelof_univ.indexed_countable_subcover
    (fun U : 𝒰 ↦ U.val) (fun U ↦ h𝒰.isOpen U U.property) (by
      intro x _
      obtain ⟨U, hU, hx⟩ := h𝒰.covers x
      exact mem_iUnion.mpr ⟨⟨U, hU⟩, hx⟩)
  exact ⟨fun n ↦ (f n).val, fun n ↦ (f n).property,
    fun x ↦ mem_iUnion.mp (hf (mem_univ x))⟩

/-- An initial finite part of an enumerated cover. -/
def initialSelection (U : ℕ → Set X) (k : ℕ) : Finset (Set X) := by
  classical
  exact (Finset.range (k + 1)).image U

/-- Every selected member belongs to its source family. -/
theorem initialSelection_subset {𝒰 : Set (Set X)} {U : ℕ → Set X}
    (hU : ∀ n, U n ∈ 𝒰) (k : ℕ) : (↑(initialSelection U k) : Set (Set X)) ⊆ 𝒰 := by
  classical
  rintro V hV
  obtain ⟨n, _, rfl⟩ := Finset.mem_image.mp hV
  exact hU n

/-- A point covered before the cutoff belongs to the selected finite union. -/
theorem mem_sUnion_initialSelection {U : ℕ → Set X} {x : X} {j k : ℕ}
    (hjk : j ≤ k) (hx : x ∈ U j) : x ∈ ⋃₀ (↑(initialSelection U k) : Set (Set X)) := by
  classical
  exact ⟨U j, Finset.mem_image.mpr
    ⟨j, Finset.mem_range.mpr (Nat.lt_succ_of_le hjk), rfl⟩, hx⟩

variable [TopologicalSpace X] [LindelofSpace X]

/-- A Lindelöf space smaller than b is Hurewicz. -/
theorem hurewicz_of_cardinal_lt_boundingNumber (hX : #X < boundingNumber) : Hurewicz X := by
  classical
  intro 𝒰 h𝒰 hn
  choose U hU hc using fun n ↦ (h𝒰 n).exists_enumeration
  choose f hf using fun (x : X) (n : ℕ) ↦ hc n x
  have hsmall : #(range f) < boundingNumber := mk_range_le.trans_lt hX
  obtain ⟨g, hg⟩ := isEventuallyBounded_of_cardinal_lt hsmall
  let F : ℕ → Finset (Set X) := fun n ↦ initialSelection (U n) (g n)
  have hF : ∀ n, (↑(F n) : Set (Set X)) ⊆ 𝒰 n :=
    fun n ↦ initialSelection_subset (hU n) (g n)
  refine ⟨F, hF, gammaCovers_of_eventual_finite_selections h𝒰 hn F hF ?_⟩
  intro x
  filter_upwards [hg (f x) (mem_range_self x)] with n hn
  exact mem_sUnion_initialSelection hn (hf x n)

/-- A Lindelöf space smaller than d is Menger. -/
theorem menger_of_cardinal_lt_dominatingNumber (hX : #X < dominatingNumber) : Menger X := by
  classical
  intro 𝒰 h𝒰
  let : Nonempty X := (h𝒰 0).toIsCover.nonempty_type
  choose U hU hc using fun n ↦ (h𝒰 n).exists_enumeration
  choose f hf using fun (x : X) (n : ℕ) ↦ hc n x
  obtain ⟨g, hg⟩ := exists_not_dominated_of_cardinal_lt (mk_range_le.trans_lt hX :
    #(range f) < dominatingNumber)
  let F : ℕ → Finset (Set X) := fun n ↦ initialSelection (U n) (g n)
  have hF : ∀ n, (↑(F n) : Set (Set X)) ⊆ 𝒰 n :=
    fun n ↦ initialSelection_subset (hU n) (g n)
  refine ⟨F, hF, isOpenCover_iUnion_selections h𝒰 F hF ?_⟩
  intro x
  have hex : ∃ n, f x n ≤ g n := by
    by_contra! h
    exact hg (f x) (mem_range_self x) (Eventually.of_forall (fun n ↦ (h n).le))
  obtain ⟨n, hn⟩ := hex
  obtain ⟨V, hV, hxV⟩ := mem_sUnion_initialSelection hn (hf x n)
  exact ⟨n, V, hV, hxV⟩

end TopologyByExample.SelectionPrinciples
end

end _Consolidated_003

-- Source: TopologyByExample.Theorems.LocalArcCardinality
section _Consolidated_004

/-!
# Cardinality obstruction to local arc connectedness

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public section
open Set Topology
namespace TopologyByExample

/-- An arc-connected set in a space smaller than continuum has at most one point. -/
theorem subsingleton_of_injectivelyPathConnectedSpace_of_cardinalityLessThanContinuum
    {X : Type*} [TopologicalSpace X] [InjectivelyPathConnectedSpace X]
    (h : CardinalityLessThanContinuum X) : Subsingleton X := by
  refine ⟨fun x y => ?_⟩
  by_contra hxy
  obtain ⟨p, hp⟩ := InjectivelyPathConnectedSpace.exists_injective_path x y hxy
  have hc := Cardinal.lift_mk_le_lift_mk_of_injective hp
  rw [Cardinal.mk_unitInterval, Cardinal.lift_continuum, Cardinal.lift_uzero] at hc
  exact (not_le_of_gt h) hc

/-- A locally arc-connected space smaller than continuum is discrete. -/
theorem discreteTopology_of_locallyInjectivelyPathConnectedSpace_of_cardinalityLessThanContinuum
    {X : Type*} [TopologicalSpace X] [LocallyInjectivelyPathConnectedSpace X]
    (h : CardinalityLessThanContinuum X) : DiscreteTopology X := by
  apply discreteTopology_iff_isOpen_singleton.mpr
  intro x
  obtain ⟨V, hVo, hxV, _, hV⟩ :=
    LocallyInjectivelyPathConnectedSpace.exists_open x univ isOpen_univ (mem_univ x)
  let := hV
  have hs : CardinalityLessThanContinuum V := (Cardinal.mk_set_le V).trans_lt h
  let := subsingleton_of_injectivelyPathConnectedSpace_of_cardinalityLessThanContinuum hs
  have he : V = {x} := by
    ext y
    constructor
    · intro hy
      exact congrArg Subtype.val (Subsingleton.elim (⟨y, hy⟩ : V) ⟨x, hxV⟩)
    · rintro rfl
      exact hxV
  rwa [he] at hVo

end TopologyByExample
end

end _Consolidated_004

-- Source: TopologyByExample.Theorems.ConvexLocalArcs
section _Consolidated_005

/-!
# Local arc connectedness of convex subspaces

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public section
open Set Topology
namespace TopologyByExample

/-- Convex subsets of real normed spaces are locally arc connected. -/
theorem locallyInjectivelyPathConnectedSpace_of_convex {E : Type*} [NormedAddCommGroup E]
    [NormedSpace ℝ E] {s : Set E} (hs : Convex ℝ s) : LocallyInjectivelyPathConnectedSpace s := by
  refine ⟨fun x U hU hx => ?_⟩
  obtain ⟨r, hr, hsub⟩ := Metric.isOpen_iff.mp hU x hx
  refine ⟨Metric.ball x r, Metric.isOpen_ball, Metric.mem_ball_self hr, hsub, ?_⟩
  let e := IsEmbedding.subtypeVal.homeomorphImage (Metric.ball x r)
  apply (Homeomorph.injectivelyPathConnectedSpace_iff e).mpr
  apply injectivelyPathConnectedSpace_of_convex
  have he : Subtype.val '' Metric.ball x r = s ∩ Metric.ball (x : E) r := by
    ext y
    constructor
    · rintro ⟨z, hz, rfl⟩
      exact ⟨z.property, hz⟩
    · rintro ⟨hy, hb⟩
      exact ⟨⟨y, hy⟩, hb, rfl⟩
  rw [he]
  exact hs.inter (convex_ball _ _)

/-- A product of arc-connected subspaces is arc connected in the product topology. -/
theorem injectivelyPathConnectedSpace_pi_set {ι : Type*} {Z : ι → Type*}
    [∀ i, TopologicalSpace (Z i)] (D : ∀ i, Set (Z i)) [∀ i, InjectivelyPathConnectedSpace (D i)] :
    InjectivelyPathConnectedSpace (Set.pi univ D) := by
  let e : (∀ i, D i) ≃ₜ Set.pi univ D :=
    { toFun := fun f => ⟨fun i => (f i).val, fun i _ => (f i).property⟩
      invFun := fun f i => ⟨f.val i, f.property i (mem_univ i)⟩
      left_inv := fun _ => rfl
      right_inv := fun _ => rfl
      continuous_toFun := (continuous_pi fun i =>
        (continuous_apply i).subtypeVal).subtype_mk _
      continuous_invFun := continuous_pi fun i =>
        ((continuous_apply i).comp continuous_subtypeVal).subtype_mk _ }
  exact (Homeomorph.injectivelyPathConnectedSpace_iff e).mp inferInstance

/-- Products of globally and locally arc-connected factors are locally arc connected. -/
theorem locallyInjectivelyPathConnectedSpace_pi {ι : Type*} {Z : ι → Type*}
    [∀ i, TopologicalSpace (Z i)] [∀ i, InjectivelyPathConnectedSpace (Z i)]
    [∀ i, LocallyInjectivelyPathConnectedSpace (Z i)] : LocallyInjectivelyPathConnectedSpace (∀ i,
        Z i) := by
  classical
  refine ⟨fun x U hU hx => ?_⟩
  obtain ⟨I, A, hA, hAU⟩ := isOpen_pi_iff.mp hU x hx
  have hchoose : ∀ i, ∃ D : Set (Z i), IsOpen D ∧ x i ∈ D ∧
      (i ∈ I → D ⊆ A i) ∧ (i ∉ I → D = univ) ∧ InjectivelyPathConnectedSpace D := by
    intro i
    by_cases hi : i ∈ I
    · obtain ⟨D, hDo, hxD, hDA, hD⟩ :=
        LocallyInjectivelyPathConnectedSpace.exists_open (x i) (A i) (hA i hi).1 (hA i hi).2
      exact ⟨D, hDo, hxD, fun _ => hDA, fun hn => (hn hi).elim, hD⟩
    · refine ⟨univ, isOpen_univ, mem_univ _, fun h => (hi h).elim, fun _ => rfl, ?_⟩
      exact (Homeomorph.injectivelyPathConnectedSpace_iff (Homeomorph.Set.univ
          (Z i))).mpr inferInstance
  choose D hDo hxD hDA hDu hD using hchoose
  let : ∀ i, InjectivelyPathConnectedSpace (D i) := hD
  have he : Set.pi univ D = Set.pi (I : Set ι) D := by
    ext f
    constructor
    · exact fun h i _ => h i (mem_univ i)
    · intro h i _
      by_cases hi : i ∈ I
      · exact h i hi
      · rw [hDu i hi]
        exact mem_univ _
  refine ⟨Set.pi univ D, ?_, fun i _ => hxD i, ?_, injectivelyPathConnectedSpace_pi_set D⟩
  · rw [he]
    exact isOpen_set_pi I.finite_toSet (fun i _ => hDo i)
  · exact fun f hf => hAU (fun i hi => hDA i hi (hf i (mem_univ i)))

/-- The closed unit interval is locally arc connected. -/
theorem locallyInjectivelyPathConnectedSpace_unitInterval : LocallyInjectivelyPathConnectedSpace
    unitInterval :=
  locallyInjectivelyPathConnectedSpace_of_convex (convex_Icc (0 : ℝ) 1)

/-- The half-open unit interval is arc connected. -/
theorem injectivelyPathConnectedSpace_halfOpenInterval : InjectivelyPathConnectedSpace (Ico
    (0 : ℝ) 1) :=
  injectivelyPathConnectedSpace_of_convex (convex_Ico (0 : ℝ) 1)

/-- The half-open unit interval is locally arc connected. -/
theorem locallyInjectivelyPathConnectedSpace_halfOpenInterval : LocallyInjectivelyPathConnectedSpace
    (Ico (0 : ℝ) 1) :=
  locallyInjectivelyPathConnectedSpace_of_convex (convex_Ico (0 : ℝ) 1)

end TopologyByExample
end

end _Consolidated_005

-- Source: TopologyByExample.Theorems.PathDispersion
section _Consolidated_006

/-!
# Specialization at a dispersion point in a path-connected space

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/
@[expose] public section
open Set Topology
namespace TopologyByExample
variable {X : Type*} [TopologicalSpace X]

/-- Every point is comparable in the specialization order with a dispersion point
of a path-connected space. -/
theorem specializes_or_of_dispersion [PathPreconnectedSpace X] {p : X}
    (hp : IsTotallyDisconnected ({p}ᶜ : Set X)) (q : X) : p ⤳ q ∨ q ⤳ p := by
  classical
  by_cases h : p ⤳ q
  · exact Or.inl h
  right
  by_contra hn
  have hqp : q ≠ p := fun he ↦ h (he ▸ specializes_rfl)
  have hclosed : IsClosed ({q} : Set X) := by
    apply isClosed_of_closure_subset
    intro z hz
    rcases closure_singleton_subset_pair_of_dispersion hp hqp hz with he | he
    · exact (hn (specializes_iff_mem_closure.mpr (he ▸ hz))).elim
    · exact he
  obtain ⟨g⟩ := PathPreconnectedSpace.joined q p
  let : LocallyPathConnectedSpace unitInterval := (convex_Icc (0 : ℝ) 1).locallyPathConnectedSpace
  let F : Set unitInterval := g ⁻¹' {q}
  have hFclosed : IsClosed F := hclosed.preimage g.continuous
  have hFopen : IsOpen F := by
    apply isOpen_iff_mem_nhds.mpr
    intro t ht
    have htq : g t = q := ht
    have htout : g t ∈ (closure ({p} : Set X))ᶜ := by
      rw [mem_compl_iff, htq]
      exact fun hh ↦ h (specializes_iff_mem_closure.mpr hh)
    obtain ⟨A, hAs, hAo, htA, hAc⟩ := locallyConnectedSpace_iff_subsets_isOpen_isConnected.mp
      (inferInstance : LocallyConnectedSpace unitInterval) t _
        ((isClosed_closure.isOpen_compl.preimage g.continuous).mem_nhds htout)
    have hsub : g '' A ⊆ ({p}ᶜ : Set X) := by
      rintro _ ⟨z, hz, rfl⟩
      intro he
      apply hAs hz
      change g z = p at he
      simpa only [he] using (subset_closure (mem_singleton p))
    have hs := hp (g '' A) hsub (hAc.isPreconnected.image g g.continuous.continuousOn)
    exact Filter.mem_of_superset (hAo.mem_nhds htA) fun z hz ↦
      (hs (mem_image_of_mem g hz) (mem_image_of_mem g htA)).trans htq
  have hall : F = univ := IsClopen.eq_univ ⟨hFclosed, hFopen⟩ ⟨0, g.source⟩
  have he : p = q := g.target.symm.trans (show g 1 = q from (hall ▸ mem_univ 1 : 1 ∈ F))
  exact hqp he.symm

/-- A dispersion point of a path-connected space either specializes to every
point or is specialized to by every point. -/
theorem dispersion_specialization_dichotomy [PathPreconnectedSpace X] {p : X}
    (hp : IsTotallyDisconnected ({p}ᶜ : Set X)) :
    (∀ q, p ⤳ q) ∨ (∀ q, q ⤳ p) := by
  classical
  by_cases h : ∀ q, p ⤳ q
  · exact Or.inl h
  push Not at h
  obtain ⟨q, hq⟩ := h
  have hqp := (specializes_or_of_dispersion hp q).resolve_left hq
  have hne : q ≠ p := fun he ↦ hq (he ▸ specializes_rfl)
  right
  intro x
  rcases specializes_or_of_dispersion hp x with hx | hx
  · have hm := closure_singleton_subset_pair_of_dispersion hp hne
      (specializes_iff_mem_closure.mp (hqp.trans hx))
    rcases hm with hx | hx
    · subst x
      exact specializes_rfl
    · simp only [mem_singleton_iff] at hx
      subst x
      exact hqp
  · exact hx

/-- A path-connected space with a dispersion point is locally path connected
or ultraconnected. -/
theorem locallyPathConnectedSpace_or_ultraconnectedSpace_of_hasDispersionPoint
    [PathPreconnectedSpace X] [HasDispersionPoint X] :
    LocallyPathConnectedSpace X ∨ UltraconnectedSpace X := by
  obtain ⟨p, hp⟩ := HasDispersionPoint.exists_point (X := X)
  rcases dispersion_specialization_dichotomy hp with h | h
  · exact Or.inl (locallyPathConnectedSpace_of_forall_specializes p h)
  · exact Or.inr ⟨fun x y ↦ ⟨p, specializes_iff_mem_closure.mp (h x),
      specializes_iff_mem_closure.mp (h y)⟩⟩

/-- Failure of local path connectedness forces ultraconnectedness in a
path-connected space with a dispersion point. -/
theorem ultraconnectedSpace_of_path_dispersion_not_locallyPathConnected
    [PathPreconnectedSpace X] [HasDispersionPoint X] (h : ¬LocallyPathConnectedSpace X) :
    UltraconnectedSpace X :=
  locallyPathConnectedSpace_or_ultraconnectedSpace_of_hasDispersionPoint.resolve_left h
end TopologyByExample
end

end _Consolidated_006

-- Source: TopologyByExample.Theorems.ArcScattered
section _Consolidated_007

/-!
# Scatteredness obstructs arcs

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public section

open Set Topology

namespace TopologyByExample

/-- An arc-connected scattered space has at most one point. -/
theorem subsingleton_of_injectivelyPathConnectedSpace_of_scatteredSpace
    {X : Type*} [TopologicalSpace X] [InjectivelyPathConnectedSpace X] [ScatteredSpace X] :
    Subsingleton X := by
  refine ⟨fun x y ↦ ?_⟩
  by_contra hxy
  obtain ⟨p, hp⟩ := InjectivelyPathConnectedSpace.exists_injective_path x y hxy
  let : ScatteredSpace unitInterval := ScatteredSpace.of_injective hp p.continuous
  have : Subsingleton unitInterval := subsingleton_of_preconnected_totallyDisconnected
  exact zero_ne_one (Subsingleton.elim (0 : unitInterval) 1)

/-- A locally arc-connected scattered space is discrete. -/
theorem discreteTopology_of_locallyInjectivelyPathConnectedSpace_of_scatteredSpace
    {X : Type*} [TopologicalSpace X] [LocallyInjectivelyPathConnectedSpace X] [ScatteredSpace X] :
    DiscreteTopology X := by
  apply discreteTopology_iff_isOpen_singleton.mpr
  intro x
  obtain ⟨V, hVo, hxV, _, hV⟩ :=
    LocallyInjectivelyPathConnectedSpace.exists_open x univ isOpen_univ (mem_univ x)
  let := hV
  let : ScatteredSpace V :=
    ScatteredSpace.of_injective Subtype.val_injective continuous_subtypeVal
  let := subsingleton_of_injectivelyPathConnectedSpace_of_scatteredSpace (X := V)
  have he : V = {x} := by
    ext y
    constructor
    · intro hy
      exact congrArg Subtype.val (Subsingleton.elim (⟨y, hy⟩ : V) ⟨x, hxV⟩)
    · rintro rfl
      exact hxV
  rwa [he] at hVo

end TopologyByExample
end

end _Consolidated_007
