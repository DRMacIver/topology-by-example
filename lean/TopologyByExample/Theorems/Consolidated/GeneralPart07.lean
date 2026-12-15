/-
Copyright (c) 2026 Lucas Wiman, Evgenii Pavlov, David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Lucas Wiman, Evgenii Pavlov, David R. MacIver
-/
module

import Mathlib.Algebra.BigOperators.Group.Finset.Basic
public import Mathlib.Algebra.Group.Finsupp
import Mathlib.Algebra.Group.Pointwise.Set.Finite
import Mathlib.Algebra.Group.Subgroup.ZPowers.Lemmas
public import Mathlib.Algebra.Order.Field.Rat
public import Mathlib.Algebra.Order.Floor.Ring
public import Mathlib.Algebra.Order.Ring.Rat
public import Mathlib.Analysis.Complex.Basic
public import Mathlib.Basic.Denumerable
public import Mathlib.Basic.Real.Basic
public import Mathlib.Data.Fintype.Pi
import Mathlib.Data.Int.Interval
import Mathlib.Data.Nat.Factorial.Basic
import Mathlib.Data.Nat.Find
public import Mathlib.Data.Rat.Floor
public import Mathlib.Data.Set.Countable
public import Mathlib.GroupTheory.FreeGroup.Basic
public import Mathlib.GroupTheory.Perm.Cycle.Concrete
public import Mathlib.GroupTheory.SpecificGroups.Alternating
import Mathlib.GroupTheory.SpecificGroups.Cyclic
public import Mathlib.Order.Filter.Cofinite
public import Mathlib.Order.Filter.Ultrafilter.Defs
public import Mathlib.SetTheory.Cardinal.Cofinality.Ordinal
public import Mathlib.SetTheory.Cardinal.Regular
import Mathlib.Tactic
import Mathlib.Tactic.Abel
public import Mathlib.Tactic.FieldSimp
import Mathlib.Tactic.Linarith
public import Mathlib.Tactic.LinearCombination
public import Mathlib.Tactic.Ring
public import Mathlib.Topology.Algebra.Group.Basic
public import Mathlib.Topology.Algebra.Group.Defs
public import Mathlib.Topology.Algebra.Group.Subgroup
public import Mathlib.Topology.Algebra.IsUniformGroup.Basic
public import Mathlib.Topology.Algebra.Module.LocallyConvex
public import Mathlib.Topology.Baire.CompleteMetrizable
public import Mathlib.Topology.Baire.Lemmas
public import Mathlib.Topology.Clopen
public import Mathlib.Topology.ClopenBox
public import Mathlib.Topology.CompactOpen
public import Mathlib.Topology.Compactness.Lindelof
public import Mathlib.Topology.Connected.LocallyConnected
public import Mathlib.Topology.DenseEmbedding
public import Mathlib.Topology.DiscreteSubset
public import Mathlib.Topology.Homeomorph.Lemmas
public import Mathlib.Topology.Instances.Rat
public import Mathlib.Topology.Maps.Proper.CompactlyGenerated
public import Mathlib.Topology.Neighborhoods
public import Mathlib.Topology.Order
public import Mathlib.Topology.Separation.GDelta
public import Mathlib.Topology.Separation.Hausdorff
public import Mathlib.Topology.Separation.Regular
public import Mathlib.Topology.Sets.VietorisTopology
public import Mathlib.Topology.UniformSpace.Pi
import TopologyByExample.Crosswalk.AssertDecl
public import TopologyByExample.Spaces.OmegaOne
public import TopologyByExample.Spaces.VaughanLocalCountability
public import TopologyByExample.Theorems.CompactHausdorffBatch3Harvest
public import TopologyByExample.Theorems.CompactHausdorffOperatorTransfers
public import TopologyByExample.Theorems.Consolidated.General
public import TopologyByExample.Theorems.Consolidated.GeneralPart02
public import TopologyByExample.Theorems.Consolidated.MooreLSpace
public import TopologyByExample.Theorems.HomeomorphismGroupProperties
public import TopologyByExample.Theorems.PolishSpacesProperties
public import TopologyByExample.Theorems.SuccessorCardinalStages

/-!
# Consolidated module `TopologyByExample.Theorems.Consolidated.GeneralPart07`

Consolidated from 26 open-problem solution module(s).

This file was consolidated by Antigravity (Google's AI model) working under the direction
of David R. MacIver, who reviews it and is responsible for it.
-/

-- Source: TbeOp4248/CountableSpreadBound.lean
section _Consolidated_001

/-!
# Hausdorff spaces of countable spread have at most `2 ^ 2 ^ ℵ₀` points

If `X` is a Hausdorff space in which every discrete subset is countable, then
`#X ≤ 2 ^ 2 ^ ℵ₀`. This is the countable case of the bound `|X| ≤ 2 ^ 2 ^ s(X)`.

## Proof

* **Covering lemma.** If every point `x` of a set `S` lies in an open set `U x`, there is a
  countable `C ⊆ S` with `S ⊆ closure C ∪ ⋃ y ∈ C, U y`. Otherwise one chooses, by recursion
  along `ω₁`, points `x_a ∈ S` outside the closure of the earlier points and outside the sets
  `U` of the earlier points. The set `U x_a \ closure {x_b : b < a}` isolates `x_a` among all
  chosen points, so they form an uncountable discrete set.
* **Small closures.** The closure of a countable set `D` has at most `2 ^ 2 ^ ℵ₀` points: a point
  is determined by the traces on `D` of its open neighbourhoods.
* **Small pseudobases.** Every point `x` is the intersection of at most `2 ^ 2 ^ ℵ₀` open sets:
  separate each `y ≠ x` from `x` by disjoint open sets `V y ∋ y` and `W y ∋ x`, apply the covering
  lemma to `{x}ᶜ` and the sets `V y`, and take the sets `W y` (`y ∈ C`) together with the
  complements of the points of `closure C`.
* **Closing off.** A set `H` of size at most `2 ^ 2 ^ ℵ₀` containing a given point is closed
  under countably many operations of arity `ℕ`, each producing at most `2 ^ 2 ^ ℵ₀` points
  (an `ω₁`-indexed union of stages). We close under closures of countable sets and under the
  choice of a point outside `closure D ∪ ⋃ₙ Gₙ` for countable `D ⊆ H` and members `Gₙ` of the
  pseudobases of points of `D`.
* **`H` is everything.** Given `p ∉ H`, pick for each `x ∈ H` a pseudobase member `G x ∌ p`.
  The covering lemma gives countable `C ⊆ H` with `H ⊆ closure C ∪ ⋃ y ∈ C, G y`; neither side
  contains `p`, so `H` contains a point outside the right-hand side, which is absurd.

## References

The bound `|X| ≤ 2 ^ 2 ^ s(X)` for Hausdorff spaces is due to A. Hajnal and I. Juhász,
*Discrete subspaces of topological spaces*, Indag. Math. 29 (1967) (not read here). The argument
above is a self-contained closing-off proof, outlined by an AI model (OpenAI's Codex, GPT-6.2
Astra) and checked by the agents and by Lean.

This file was written by Claude (Anthropic's AI model) working under the direction of
Lucas Wiman (lucaswiman).
-/

@[expose] public noncomputable section

open Set Topology Cardinal Order Function

namespace TopologyByExample.CardinalFunctions.CountableSpread

universe u

section ClosingOff

variable {X : Type u}

/-- One closing-off step: add the point `x₀` and every `F s` with `s` valued in `P`. -/
def step (F : (ℕ → X) → Set X) (x₀ : X) (P : Set X) : Set X :=
  insert x₀ (P ∪ ⋃ s : ℕ → P, F fun n => (s n).val)

/-- The stages of the closing-off construction, indexed by the countable ordinals. -/
def stages (F : (ℕ → X) → Set X) (x₀ : X) :
    SuccessorStages.Stage.{u} ℵ₀ → Set X :=
  wellFounded_lt.fix fun a old => step F x₀ (⋃ b : Iio a, old b.val b.property)

/-- The recursive equation of the stages. -/
theorem stages_eq (F : (ℕ → X) → Set X) (x₀ : X) (a : SuccessorStages.Stage.{u} ℵ₀) :
    stages F x₀ a = step F x₀ (⋃ b : Iio a, stages F x₀ b.val) := by
  rw [stages, WellFounded.fix_eq]

/-- Closing off under operations of arity `ℕ`: if `μ ^ ℵ₀ = μ` and each `F s` has at most `μ`
points, some set of at most `μ` points containing `x₀` is closed under `F`. -/
theorem exists_closed_under {μ : Cardinal.{u}} (hμ : ℵ₀ ≤ μ) (hμω : μ ^ ℵ₀ = μ)
    (F : (ℕ → X) → Set X) (hF : ∀ s, #(F s) ≤ μ) (x₀ : X) :
    ∃ H : Set X, x₀ ∈ H ∧ #H ≤ μ ∧ ∀ s : ℕ → X, (∀ n, s n ∈ H) → F s ⊆ H := by
  have hstep : ∀ P : Set X, #P ≤ μ → #(step F x₀ P) ≤ μ := by
    intro P hP
    have harrow : #(ℕ → P) ≤ μ := by
      simp only [mk_arrow, lift_uzero, mk_nat, lift_aleph0]
      rw [← hμω]
      exact power_le_power_right hP
    have hU : #(⋃ s : ℕ → P, F fun n => (s n).val) ≤ μ :=
      (mk_iUnion_le _).trans ((mul_le_mul' harrow (ciSup_le' fun s => hF _)).trans
        (mul_eq_self hμ).le)
    calc
      #(step F x₀ P) ≤ #(P ∪ ⋃ s : ℕ → P, F fun n => (s n).val : Set X) + 1 := mk_insert_le
      _ ≤ (#P + #(⋃ s : ℕ → P, F fun n => (s n).val)) + 1 := add_le_add (mk_union_le _ _) le_rfl
      _ ≤ (μ + μ) + 1 := add_le_add (add_le_add hP hU) le_rfl
      _ = μ := by rw [add_eq_self hμ, add_one_eq hμ]
  have hstages : ∀ a, #(stages F x₀ a) ≤ μ := by
    intro a
    induction a using
        (wellFounded_lt : WellFounded ((· < ·) : SuccessorStages.Stage.{u} ℵ₀ → _ → Prop)).induction
        with
    | h a ih =>
      rw [stages_eq]
      apply hstep
      calc
        #(⋃ b : Iio a, stages F x₀ b.val) ≤ #(Iio a) * ⨆ b : Iio a, #(stages F x₀ b.val) :=
          mk_iUnion_le _
        _ ≤ μ * μ := mul_le_mul' ((SuccessorStages.cardinal_Iio_le a).trans hμ)
          (ciSup_le' fun b => ih b.val b.property)
        _ = μ := mul_eq_self hμ
  have hω₁ : #(SuccessorStages.Stage.{u} ℵ₀) ≤ μ := by
    rw [SuccessorStages.cardinal_stage]
    refine succ_le_of_lt ((cantor ℵ₀).trans_le ?_)
    rw [← hμω]
    exact power_le_power_right (ofNat_le_aleph0.trans hμ)
  refine ⟨⋃ a, stages F x₀ a, ?_, ?_, ?_⟩
  · obtain ⟨a⟩ := SuccessorStages.nonempty_stage (le_refl (ℵ₀ : Cardinal.{u}))
    refine mem_iUnion.2 ⟨a, ?_⟩
    rw [stages_eq]
    exact mem_insert _ _
  · exact (mk_iUnion_le _).trans ((mul_le_mul' hω₁ (ciSup_le' hstages)).trans
      (mul_eq_self hμ).le)
  · intro s hs
    choose g hg using fun n => mem_iUnion.1 (hs n)
    obtain ⟨a, ha⟩ := SuccessorStages.exists_strict_upper_bound
      (le_refl (ℵ₀ : Cardinal.{u})) (ι := ULift.{u} ℕ) (by simp) fun n => g n.down
    let t : ℕ → ⋃ b : Iio a, stages F x₀ b.val :=
      fun n => ⟨s n, mem_iUnion.2 ⟨⟨g n, ha ⟨n⟩⟩, hg n⟩⟩
    intro y hy
    refine mem_iUnion.2 ⟨a, ?_⟩
    rw [stages_eq]
    exact mem_insert_of_mem _ (Or.inr (mem_iUnion.2 ⟨t, hy⟩))

end ClosingOff

variable {X : Type u} [TopologicalSpace X]

section Cover

variable (S : Set X) (U : X → Set X)

/-- The points of `S` neither in the closure of `P` nor in a set `U y` with `y ∈ P`. -/
def uncovered (P : Set X) : Set X := S \ (closure P ∪ ⋃ y ∈ P, U y)

/-- The `ω₁`-sequence choosing at each stage an uncovered point, when there is one. -/
def coverSeq [Nonempty X] : SuccessorStages.Stage.{u} ℵ₀ → X :=
  wellFounded_lt.fix fun a old =>
    Classical.epsilon (· ∈ uncovered S U (range fun b : Iio a => old b.val b.property))

/-- The recursive equation of `coverSeq`. -/
theorem coverSeq_eq [Nonempty X] (a : SuccessorStages.Stage.{u} ℵ₀) :
    coverSeq S U a = Classical.epsilon (· ∈ uncovered S U (coverSeq S U '' Iio a)) := by
  rw [coverSeq, WellFounded.fix_eq, image_eq_range]

end Cover

/-- **Covering lemma.** In a space whose discrete subsets are countable, if each point `x` of `S`
lies in an open set `U x`, then `S ⊆ closure C ∪ ⋃ y ∈ C, U y` for some countable `C ⊆ S`. -/
theorem exists_countable_cover (hs : ∀ D : Set X, IsDiscrete D → D.Countable)
    (S : Set X) (U : X → Set X) (hU : ∀ x ∈ S, IsOpen (U x) ∧ x ∈ U x) :
    ∃ C ⊆ S, C.Countable ∧ S ⊆ closure C ∪ ⋃ y ∈ C, U y := by
  by_contra hcon
  have hne : ∀ C ⊆ S, C.Countable → (uncovered S U C).Nonempty := by
    intro C hCS hC
    by_contra h
    refine hcon ⟨C, hCS, hC, fun x hx => ?_⟩
    by_contra hx'
    exact h ⟨x, hx, hx'⟩
  obtain ⟨x₀, hx₀⟩ := hne ∅ (empty_subset _) countable_empty
  have : Nonempty X := ⟨x₀⟩
  set f := coverSeq S U with hf
  have hcount : ∀ a, (f '' Iio a).Countable := fun a =>
    (le_aleph0_iff_set_countable.1 (SuccessorStages.cardinal_Iio_le a)).image f
  have hmem : ∀ a, f a ∈ uncovered S U (f '' Iio a) := by
    intro a
    induction a using
        (wellFounded_lt : WellFounded ((· < ·) : SuccessorStages.Stage.{u} ℵ₀ → _ → Prop)).induction
        with
    | h a ih =>
      have hsub : f '' Iio a ⊆ S := by
        rintro _ ⟨b, hb, rfl⟩
        exact (ih b hb).1
      rw [hf, coverSeq_eq]
      exact Classical.epsilon_spec (hne _ hsub (hcount a))
  have hlt : ∀ a b, b < a → f b ≠ f a := by
    intro a b hba he
    exact (hmem a).2 (Or.inl (subset_closure ⟨b, hba, he⟩))
  have hinj : Injective f := by
    intro a b he
    rcases lt_trichotomy a b with h | h | h
    · exact absurd he (hlt b a h)
    · exact h
    · exact absurd he.symm (hlt a b h)
  have hdisc : IsDiscrete (range f) := by
    rw [isDiscrete_iff_forall_mem_exists_isOpen]
    rintro _ ⟨a, rfl⟩
    refine ⟨U (f a) \ closure (f '' Iio a), ((hU _ (hmem a).1).1).sdiff isClosed_closure, ?_⟩
    ext z
    simp only [mem_inter_iff, mem_sdiff, mem_range, mem_singleton_iff]
    constructor
    · rintro ⟨⟨hzU, hzc⟩, b, rfl⟩
      rcases lt_trichotomy b a with h | h | h
      · exact absurd (subset_closure (mem_image_of_mem f h)) hzc
      · rw [h]
      · exact absurd (mem_biUnion (mem_image_of_mem f h) hzU) fun h' => (hmem b).2 (Or.inr h')
    · rintro rfl
      exact ⟨⟨(hU _ (hmem a).1).2, (hmem a).2 ∘ Or.inl⟩, a, rfl⟩
  have hle : #(SuccessorStages.Stage.{u} ℵ₀) ≤ ℵ₀ := by
    rw [← mk_range_eq f hinj]
    exact le_aleph0_iff_set_countable.2 (hs _ hdisc)
  rw [SuccessorStages.cardinal_stage] at hle
  exact (lt_succ (ℵ₀ : Cardinal.{u})).not_ge hle

/-- In a Hausdorff space the closure of a countable set has at most `2 ^ 2 ^ ℵ₀` points. -/
theorem mk_closure_le [T2Space X] {D : Set X} (hD : D.Countable) :
    #(closure D) ≤ 2 ^ (2 : Cardinal) ^ ℵ₀ := by
  let φ : closure D → Set (Set D) :=
    fun x => {A | ∃ V : Set X, IsOpen V ∧ x.val ∈ V ∧ Subtype.val ⁻¹' V = A}
  have hφ : Injective φ := by
    intro x y hxy
    by_contra hne
    obtain ⟨V, W, hV, hW, hxV, hyW, hVW⟩ := t2_separation (Subtype.coe_ne_coe.2 hne)
    have hmem : Subtype.val ⁻¹' V ∈ φ y := by
      rw [← hxy]
      exact ⟨V, hV, hxV, rfl⟩
    obtain ⟨V', hV', hyV', hpre⟩ := hmem
    obtain ⟨d, ⟨hdV', hdW⟩, hdD⟩ :=
      mem_closure_iff.1 y.property (V' ∩ W) (hV'.inter hW) ⟨hyV', hyW⟩
    have hdV : (⟨d, hdD⟩ : D) ∈ Subtype.val ⁻¹' V := hpre ▸ hdV'
    exact disjoint_left.1 hVW hdV hdW
  calc
    #(closure D) ≤ #(Set (Set D)) := mk_le_of_injective hφ
    _ = (2 : Cardinal.{u}) ^ (2 : Cardinal.{u}) ^ #D := by rw [mk_set, mk_set]
    _ ≤ 2 ^ (2 : Cardinal) ^ ℵ₀ := power_le_power_left two_ne_zero
      (power_le_power_left two_ne_zero (le_aleph0_iff_set_countable.2 hD))

/-- In a Hausdorff space whose discrete subsets are countable, every point `x` has a family of at
most `2 ^ 2 ^ ℵ₀` open neighbourhoods whose intersection is `{x}`. -/
theorem exists_pseudobase [T2Space X] (hs : ∀ D : Set X, IsDiscrete D → D.Countable) (x : X) :
    ∃ N : Set (Set X), #N ≤ 2 ^ (2 : Cardinal) ^ ℵ₀ ∧ (∀ G ∈ N, IsOpen G ∧ x ∈ G) ∧
      ∀ z, z ≠ x → ∃ G ∈ N, z ∉ G := by
  have hμ : (ℵ₀ : Cardinal.{u}) ≤ 2 ^ (2 : Cardinal) ^ ℵ₀ := (cantor _).le.trans (cantor _).le
  choose! V W hV hW hyV hxW hVW using fun (y : X) (hy : y ≠ x) => t2_separation hy
  obtain ⟨C, hCS, hC, hcov⟩ :=
    exists_countable_cover hs {x}ᶜ V fun y hy => ⟨hV y hy, hyV y hy⟩
  refine ⟨W '' C ∪ (fun p => ({p}ᶜ : Set X)) '' (closure C \ {x}), ?_, ?_, ?_⟩
  · calc
      _ ≤ #(W '' C) + #((fun p => ({p}ᶜ : Set X)) '' (closure C \ {x})) := mk_union_le _ _
      _ ≤ 2 ^ (2 : Cardinal) ^ ℵ₀ + 2 ^ (2 : Cardinal) ^ ℵ₀ := add_le_add
          (mk_image_le.trans ((le_aleph0_iff_set_countable.2 hC).trans hμ))
          (mk_image_le.trans ((mk_le_mk_of_subset sdiff_subset).trans (mk_closure_le hC)))
      _ = 2 ^ (2 : Cardinal) ^ ℵ₀ := add_eq_self hμ
  · rintro G (⟨y, hy, rfl⟩ | ⟨p, ⟨-, hpx⟩, rfl⟩)
    · exact ⟨hW y (hCS hy), hxW y (hCS hy)⟩
    · exact ⟨isOpen_compl_singleton, fun h => hpx (mem_singleton_iff.2 h).symm⟩
  · intro z hz
    rcases hcov (show z ∈ ({x}ᶜ : Set X) from hz) with hz' | hz'
    · exact ⟨{z}ᶜ, Or.inr ⟨z, ⟨hz', hz⟩, rfl⟩, fun h => h rfl⟩
    · obtain ⟨y, hy, hzy⟩ := mem_iUnion₂.1 hz'
      exact ⟨W y, Or.inl ⟨y, hy, rfl⟩, disjoint_left.1 (hVW y (hCS hy)) hzy⟩

/-- **Countable spread bound.** A Hausdorff space in which every discrete subset is countable has
at most `2 ^ 2 ^ ℵ₀` points. -/
theorem mk_le_two_pow_two_pow_aleph0 [T2Space X]
    (hs : ∀ D : Set X, IsDiscrete D → D.Countable) : #X ≤ 2 ^ (2 : Cardinal) ^ ℵ₀ := by
  classical
  rcases isEmpty_or_nonempty X with hX | ⟨⟨x₀⟩⟩
  · simp
  have hμ : (ℵ₀ : Cardinal.{u}) ≤ 2 ^ (2 : Cardinal) ^ ℵ₀ := (cantor _).le.trans (cantor _).le
  have hμω : ((2 : Cardinal.{u}) ^ (2 : Cardinal.{u}) ^ ℵ₀) ^ ℵ₀ = 2 ^ (2 : Cardinal) ^ ℵ₀ := by
    rw [← power_mul, Cardinal.mul_eq_left ((cantor _).le) ((cantor _).le) aleph0_ne_zero]
  choose N hNcard hNopen hNsep using exists_pseudobase hs
  let out : (s : ℕ → X) → (∀ n, N (s n)) → X := fun s W =>
    if h : (closure (range s) ∪ ⋃ n, (W n).val)ᶜ.Nonempty then h.choose else x₀
  have hout : ∀ s W, (closure (range s) ∪ ⋃ n, (W n).val)ᶜ.Nonempty →
      out s W ∉ closure (range s) ∪ ⋃ n, (W n).val := by
    intro s W h
    simp only [out, dite_eq_left h]
    exact h.choose_spec
  let F : (ℕ → X) → Set X := fun s => closure (range s) ∪ range (out s)
  have hF : ∀ s, #(F s) ≤ 2 ^ (2 : Cardinal) ^ ℵ₀ := by
    intro s
    have hpi : #(∀ n, N (s n)) ≤ 2 ^ (2 : Cardinal) ^ ℵ₀ := by
      rw [mk_pi, ← hμω]
      calc
        prod (fun n => #(N (s n))) ≤ prod fun _ : ℕ => 2 ^ (2 : Cardinal) ^ ℵ₀ :=
          prod_le_prod _ _ fun n => hNcard (s n)
        _ = _ := by simp [prod_const]
    calc
      #(F s) ≤ #(closure (range s)) + #(range (out s)) := mk_union_le _ _
      _ ≤ 2 ^ (2 : Cardinal) ^ ℵ₀ + 2 ^ (2 : Cardinal) ^ ℵ₀ :=
        add_le_add (mk_closure_le (countable_range s)) (mk_range_le.trans hpi)
      _ = 2 ^ (2 : Cardinal) ^ ℵ₀ := add_eq_self hμ
  obtain ⟨H, hx₀H, hHcard, hHF⟩ := exists_closed_under hμ hμω F hF x₀
  suffices hH : H = Set.univ by
    rw [← mk_univ, ← hH]
    exact hHcard
  refine eq_univ_of_forall fun p => ?_
  by_contra hp
  choose! G hGN hpG using fun x (hx : x ∈ H) => hNsep x p fun h => hp (h ▸ hx)
  obtain ⟨C, hCH, hC, hcov⟩ :=
    exists_countable_cover hs H G fun x hx => hNopen x _ (hGN x hx)
  obtain ⟨s, hs⟩ := (hC.insert x₀).exists_eq_range (insert_nonempty _ _)
  have hsH : ∀ n, s n ∈ H := fun n => insert_subset hx₀H hCH (hs ▸ mem_range_self n)
  let W : ∀ n, N (s n) := fun n => ⟨G (s n), hGN _ (hsH n)⟩
  have hFH := hHF s hsH
  have hpout : p ∉ closure (range s) ∪ ⋃ n, (W n).val := by
    rintro (h | h)
    · exact hp (hFH (Or.inl h))
    · obtain ⟨n, hn⟩ := mem_iUnion.1 h
      exact hpG _ (hsH n) hn
  have hq := hout s W ⟨p, hpout⟩
  apply hq
  rcases hcov (hFH (Or.inr (mem_range_self W))) with h | h
  · exact Or.inl (closure_mono (hs ▸ subset_insert _ _) h)
  · obtain ⟨y, hy, hyG⟩ := mem_iUnion₂.1 h
    have hy' : y ∈ range s := hs ▸ mem_insert_of_mem x₀ hy
    obtain ⟨n, rfl⟩ := hy'
    exact Or.inr (mem_iUnion.2 ⟨n, hyG⟩)

end TopologyByExample.CardinalFunctions.CountableSpread

end
end _Consolidated_001

-- Source: TbeOp4268/Separation.lean
section _Consolidated_002

/-!
# Separating closed sets with countably many nonisolated points

In a space in which every point has arbitrarily small clopen neighbourhoods, two disjoint closed
sets `A` and `B` such that only countably many points of `A ∪ B` are nonisolated have disjoint
open neighbourhoods. Enumerate those points; at each step cover the current point by a clopen
set that misses the other closed set and everything chosen so far for the other side. The
isolated points of `A` and of `B` are added at the end.

This file was written by Claude (Anthropic's AI model) working under the direction of
Lucas Wiman (lucaswiman).
-/

@[expose] public section

open Set

namespace TopologyByExample.OpenProblems.Solutions.TbeOp4268

variable {X : Type*} [TopologicalSpace X]

/-- One step of the separation: given the current pair of sets and a point `p`, enlarge the
first set by a clopen neighbourhood of `p` missing `B` and the second set if `p ∈ A`, and
symmetrically if `p ∈ B`. -/
noncomputable def sepStep (A B : Set X) (UV : Set X × Set X) (p : X) : Set X × Set X := by
  classical
  exact if h : p ∈ A ∧ ∃ W, IsClopen W ∧ p ∈ W ∧ Disjoint W (B ∪ UV.2) then
      (UV.1 ∪ h.2.choose, UV.2)
    else if h' : p ∈ B ∧ ∃ W, IsClopen W ∧ p ∈ W ∧ Disjoint W (A ∪ UV.1) then
      (UV.1, UV.2 ∪ h'.2.choose)
    else UV

/-- The pairs of sets built by iterating `sepStep` along the sequence `f`. -/
noncomputable def sepSeq (A B : Set X) (f : ℕ → X) : ℕ → Set X × Set X
  | 0 => (∅, ∅)
  | n + 1 => sepStep A B (sepSeq A B f n) (f n)

/-- The invariant of the separation: both sets are clopen, the first misses `B`, the second
misses `A`, and they are disjoint. -/
def SepInv (A B : Set X) (UV : Set X × Set X) : Prop :=
  IsClopen UV.1 ∧ IsClopen UV.2 ∧ Disjoint UV.1 B ∧ Disjoint UV.2 A ∧ Disjoint UV.1 UV.2

/-- A step preserves the invariant and enlarges both sets. -/
theorem sepStep_spec (A B : Set X) (UV : Set X × Set X) (p : X) (h : SepInv A B UV) :
    SepInv A B (sepStep A B UV p) ∧ UV ≤ sepStep A B UV p := by
  classical
  obtain ⟨h1, h2, h1B, h2A, h12⟩ := h
  unfold sepStep
  split_ifs with hA hB
  · obtain ⟨hWc, -, hWd⟩ := hA.2.choose_spec
    rw [disjoint_union_right] at hWd
    refine ⟨⟨h1.union hWc, h2, disjoint_union_left.2 ⟨h1B, hWd.1⟩, h2A,
      disjoint_union_left.2 ⟨h12, hWd.2⟩⟩, subset_union_left, le_rfl⟩
  · obtain ⟨hWc, -, hWd⟩ := hB.2.choose_spec
    rw [disjoint_union_right] at hWd
    refine ⟨⟨h1, h2.union hWc, h1B, disjoint_union_left.2 ⟨h2A, hWd.1⟩,
      disjoint_union_right.2 ⟨h12, hWd.2.symm⟩⟩, le_rfl, subset_union_left⟩
  · exact ⟨⟨h1, h2, h1B, h2A, h12⟩, le_rfl⟩

/-- Every stage of the construction satisfies the invariant. -/
theorem sepSeq_inv (A B : Set X) (f : ℕ → X) (n : ℕ) : SepInv A B (sepSeq A B f n) := by
  induction n with
  | zero => exact ⟨isClopen_empty, isClopen_empty, disjoint_bot_left, disjoint_bot_left,
      disjoint_bot_left⟩
  | succ n ih => exact (sepStep_spec A B _ _ ih).1

/-- The stages of the construction increase. -/
theorem sepSeq_mono (A B : Set X) (f : ℕ → X) : Monotone (sepSeq A B f) :=
  monotone_nat_of_le_succ fun n ↦ (sepStep_spec A B _ (f n) (sepSeq_inv A B f n)).2

/-- If every point has arbitrarily small clopen neighbourhoods, then each point of `A` (resp.
`B`) lies in the first (resp. second) set after its own step. -/
theorem mem_sepSeq_succ
    (hb : ∀ (x : X) (U : Set X), IsOpen U → x ∈ U → ∃ W, IsClopen W ∧ x ∈ W ∧ W ⊆ U)
    {A B : Set X} (hA : IsClosed A) (hB : IsClosed B) (hAB : Disjoint A B) (f : ℕ → X) (n : ℕ) :
    (f n ∈ A → f n ∈ (sepSeq A B f (n + 1)).1) ∧ (f n ∈ B → f n ∈ (sepSeq A B f (n + 1)).2) := by
  classical
  obtain ⟨h1, h2, h1B, h2A, h12⟩ := sepSeq_inv A B f n
  simp only [sepSeq, sepStep]
  constructor
  · intro hpA
    have hex : ∃ W, IsClopen W ∧ f n ∈ W ∧ Disjoint W (B ∪ (sepSeq A B f n).2) := by
      obtain ⟨W, hW, hpW, hWU⟩ := hb (f n) (B ∪ (sepSeq A B f n).2)ᶜ
        (hB.union h2.isClosed).isOpen_compl
        (by simp [disjoint_left.1 hAB hpA, disjoint_left.1 h2A.symm hpA])
      exact ⟨W, hW, hpW, subset_compl_iff_disjoint_right.1 hWU⟩
    rw [dite_eq_left ⟨hpA, hex⟩]
    exact Or.inr (⟨hpA, hex⟩ : f n ∈ A ∧ _).2.choose_spec.2.1
  · intro hpB
    have hpA : f n ∉ A := fun h ↦ disjoint_left.1 hAB h hpB
    have hex : ∃ W, IsClopen W ∧ f n ∈ W ∧ Disjoint W (A ∪ (sepSeq A B f n).1) := by
      obtain ⟨W, hW, hpW, hWU⟩ := hb (f n) (A ∪ (sepSeq A B f n).1)ᶜ
        (hA.union h1.isClosed).isOpen_compl
        (by simp [hpA, disjoint_left.1 h1B.symm hpB])
      exact ⟨W, hW, hpW, subset_compl_iff_disjoint_right.1 hWU⟩
    rw [dite_eq_right (fun h ↦ hpA h.1), dite_eq_left ⟨hpB, hex⟩]
    exact Or.inr (⟨hpB, hex⟩ : f n ∈ B ∧ _).2.choose_spec.2.1

/-- The set of isolated points of a set is open. -/
theorem isOpen_isolated (A : Set X) : IsOpen {x | x ∈ A ∧ IsOpen ({x} : Set X)} :=
  isOpen_iff_forall_mem_open.2 fun x hx ↦
    ⟨{x}, fun _ hy ↦ (mem_singleton_iff.1 hy) ▸ hx, hx.2, rfl⟩

/-- In a space in which every point has arbitrarily small clopen neighbourhoods, two disjoint
closed sets whose union has only countably many nonisolated points have disjoint open
neighbourhoods. -/
theorem exists_open_separation_of_countable
    (hb : ∀ (x : X) (U : Set X), IsOpen U → x ∈ U → ∃ W, IsClopen W ∧ x ∈ W ∧ W ⊆ U)
    {A B : Set X} (hA : IsClosed A) (hB : IsClosed B) (hAB : Disjoint A B)
    (hc : ((A ∪ B) ∩ {x | ¬ IsOpen ({x} : Set X)}).Countable) :
    ∃ U V : Set X, IsOpen U ∧ IsOpen V ∧ A ⊆ U ∧ B ⊆ V ∧ Disjoint U V := by
  rcases isEmpty_or_nonempty X with hX | hX
  · exact ⟨∅, ∅, isOpen_empty, isOpen_empty, fun x ↦ isEmptyElim x, fun x ↦ isEmptyElim x,
      disjoint_bot_left⟩
  obtain ⟨f, hf⟩ := countable_iff_exists_subset_range.1 hc
  let s := sepSeq A B f
  have hmem := mem_sepSeq_succ hb hA hB hAB f
  refine ⟨(⋃ n, (s n).1) ∪ {x | x ∈ A ∧ IsOpen ({x} : Set X)},
    (⋃ n, (s n).2) ∪ {x | x ∈ B ∧ IsOpen ({x} : Set X)},
    (isOpen_iUnion fun n ↦ (sepSeq_inv A B f n).1.isOpen).union (isOpen_isolated A),
    (isOpen_iUnion fun n ↦ (sepSeq_inv A B f n).2.1.isOpen).union (isOpen_isolated B),
    ?_, ?_, ?_⟩
  · intro x hx
    by_cases ho : IsOpen ({x} : Set X)
    · exact Or.inr ⟨hx, ho⟩
    · obtain ⟨n, rfl⟩ := hf ⟨Or.inl hx, ho⟩
      exact Or.inl (mem_iUnion.2 ⟨n + 1, (hmem n).1 hx⟩)
  · intro x hx
    by_cases ho : IsOpen ({x} : Set X)
    · exact Or.inr ⟨hx, ho⟩
    · obtain ⟨n, rfl⟩ := hf ⟨Or.inr hx, ho⟩
      exact Or.inl (mem_iUnion.2 ⟨n + 1, (hmem n).2 hx⟩)
  · rw [disjoint_union_left, disjoint_union_right, disjoint_union_right]
    refine ⟨⟨?_, ?_⟩, ?_, ?_⟩
    · rw [disjoint_iUnion_left]
      intro m
      rw [disjoint_iUnion_right]
      intro n
      have h := (sepSeq_inv A B f (max m n)).2.2.2.2
      exact h.mono ((sepSeq_mono A B f (le_max_left m n)).1)
        ((sepSeq_mono A B f (le_max_right m n)).2)
    · rw [disjoint_iUnion_left]
      exact fun m ↦ (sepSeq_inv A B f m).2.2.1.mono_right fun x hx ↦ hx.1
    · rw [disjoint_iUnion_right]
      exact fun n ↦ ((sepSeq_inv A B f n).2.2.2.1.mono_right fun x hx ↦ hx.1).symm
    · exact hAB.mono (fun x hx ↦ hx.1) (fun x hx ↦ hx.1)

end TopologyByExample.OpenProblems.Solutions.TbeOp4268

end
end _Consolidated_002

-- Source: TbeOp4484/Orbits.lean
section _Consolidated_003

/-!
# Orbit spaces of continuous involutions

Represent each orbit as a compact subset of the original space. Its quotient topology
agrees with the induced Vietoris topology, and saturation by the involution preserves
open sets.

This file was written by OpenAI's Codex (GPT-6.2 Astra) and revised by Claude (Anthropic's AI
model), working under the direction of Lucas Wiman (lucaswiman); the proof was checked by Claude
agents and by Lean.
-/

public section

open Set Topology TopologicalSpace

namespace TopologyByExample.OpenProblems.Solutions.TbeOp4484

/-- A nonidentity continuous involution on a compact Hausdorff space gives a finite-to-one
open continuous surjection onto a Hausdorff space which identifies at least two points. -/
theorem exists_open_orbit_map {X : Type} [TopologicalSpace X] [CompactSpace X] [T2Space X]
    (r : X → X) (hr : Continuous r) (hi : Function.Involutive r) (hn : ∃ x, r x ≠ x) :
    ∃ (Y : Type) (_ : TopologicalSpace Y) (f : X → Y), T2Space Y ∧ Continuous f ∧
      IsOpenMap f ∧ Function.Surjective f ∧ (∀ y, (f ⁻¹' {y}).Finite) ∧ ¬ Function.Injective f := by
  let O (x : X) : NonemptyCompacts X := {x} ⊔ {r x}
  have ho : Continuous O := NonemptyCompacts.continuous_singleton.sup
    (NonemptyCompacts.continuous_singleton.comp hr)
  have hmem (x y : X) : x ∈ O y ↔ x = y ∨ x = r y := Iff.rfl
  have hor (x : X) : O (r x) = O x := by simp [O, hi x, sup_comm]
  let f := rangeFactorization O
  have hf : Continuous f := ho.subtype_mk _
  have hs : Function.Surjective f := rangeFactorization_surjective
  have hid {x y : X} (h : f x = f y) : x = y ∨ x = r y :=
    (hmem x y).mp (by
      rw [← show O x = O y from congrArg Subtype.val h]
      exact (hmem x x).mpr (Or.inl rfl))
  refine ⟨range O, inferInstance, f, inferInstance, hf, ?_, hs, ?_, ?_⟩
  · intro U hU
    apply (IsQuotientMap.of_surjective_continuous hs hf).isCoinducing.isOpen_preimage.mp
    have he : f ⁻¹' (f '' U) = U ∪ r ⁻¹' U := by
      ext x
      constructor
      · rintro ⟨y, hy, h⟩
        rcases hid h with rfl | he
        · exact Or.inl hy
        · exact Or.inr (show r x ∈ U from he ▸ hy)
      · rintro (hx | hx)
        · exact mem_image_of_mem f hx
        · exact ⟨r x, hx, Subtype.ext (hor x)⟩
    exact he ▸ hU.union (hU.preimage hr)
  · rintro ⟨_, ⟨x, rfl⟩⟩
    apply (finite_singleton x |>.insert (r x)).subset
    intro y hy
    rcases hid (show f y = f x from hy) with rfl | rfl <;> simp
  · obtain ⟨x, hx⟩ := hn
    exact fun h ↦ hx (h (Subtype.ext (hor x) : f (r x) = f x))

end TopologyByExample.OpenProblems.Solutions.TbeOp4484

end
end _Consolidated_003

-- Source: TbeOp4508/Construction.lean
section _Consolidated_004

/-!
# A family of pairwise complementary Alexandrov topologies indexed by `ℚ`

The carrier is `X = (ℚ × ℚ) ⊕ Set (Set (ℚ × ℚ))`, with the projection `proj : X → ℚ × ℚ` that is
the identity on the left summand and `0` on the right one. For `s : ℚ` let `φ s (u, v) = v - s * u`.
Each point gets a level in `{0, 1, 2}` from the sign of the first coordinate of its projection.
The preorder `rel s` relates `x` to `y` when `φ s` agrees on their projections and, if that common
value is `0`, the levels compare: a lower level is below a higher one, two points of level `0` or of
level `2` are related, and a point of level `1` is related only to itself among level-`1` points.
The topology `topS s` has as open sets the `rel s`-upper sets.

For `s ≠ r` the topologies `topS s` and `topS r` are complementary. In Mathlib's order on
topologies (finer is smaller), `topS s ⊓ topS r` is discrete: two distinct linear functionals of
the family agreeing on two points of `ℚ²` force the points to coincide. And `topS s ⊔ topS r` is
indiscrete: an `s`-step fixes `φ s` and moves `φ r` freely off the axis, and the axes feed into
the points over `0`. In the inclusion order on topologies these say that the join of the two
topologies is discrete and their meet is indiscrete.

This file was written by Claude (Anthropic's AI model) working under the direction of
Lucas Wiman (lucaswiman).
-/

@[expose] public section

open Set Topology

namespace TopologyByExample.OpenProblems.Solutions.TbeOp4508

/-- The carrier: the rational plane together with a large set of extra points over the origin. -/
abbrev Carrier : Type := (ℚ × ℚ) ⊕ Set (Set (ℚ × ℚ))

/-- The projection of the carrier to the rational plane. -/
def proj : Carrier → ℚ × ℚ
  | Sum.inl p => p
  | Sum.inr _ => 0

/-- The linear functional `(u, v) ↦ v - s * u`. -/
def phi (s : ℚ) (p : ℚ × ℚ) : ℚ := p.2 - s * p.1

/-- The level of a point, from the sign of the first coordinate of its projection. -/
noncomputable def lev (x : Carrier) : ℕ :=
  if (proj x).1 < 0 then 0 else if 0 < (proj x).1 then 2 else 1

/-- The level relation used on an axis. -/
def LevRel (x y : Carrier) : Prop :=
  lev x < lev y ∨ (lev x = lev y ∧ lev x ≠ 1) ∨ x = y

/-- The preorder defining the topology `topS s`. -/
def rel (s : ℚ) (x y : Carrier) : Prop :=
  phi s (proj x) = phi s (proj y) ∧ (phi s (proj x) ≠ 0 ∨ LevRel x y)

/-- The Alexandrov topology of `rel s`: the open sets are the `rel s`-upper sets. -/
@[instance_reducible]
def topS (s : ℚ) : TopologicalSpace Carrier where
  IsOpen U := ∀ ⦃x y⦄, rel s x y → x ∈ U → y ∈ U
  isOpen_univ := fun _ _ _ _ => trivial
  isOpen_inter := fun _ _ hU hV _ _ h hx => ⟨hU h hx.1, hV h hx.2⟩
  isOpen_sUnion := fun _ hS _ _ h hx => by
    obtain ⟨U, hU, hxU⟩ := hx
    exact ⟨U, hU, hS U hU h hxU⟩

/-- The level relation is transitive. -/
theorem levRel_trans {x y z : Carrier} (h₁ : LevRel x y) (h₂ : LevRel y z) : LevRel x z := by
  unfold LevRel at *
  rcases h₁ with h₁ | ⟨h₁, h₁'⟩ | rfl
  · rcases h₂ with h₂ | ⟨h₂, -⟩ | rfl
    · exact Or.inl (h₁.trans h₂)
    · exact Or.inl (h₂ ▸ h₁)
    · exact Or.inl h₁
  · rcases h₂ with h₂ | ⟨h₂, -⟩ | rfl
    · exact Or.inl (h₁ ▸ h₂)
    · exact Or.inr (Or.inl ⟨h₁.trans h₂, h₁'⟩)
    · exact Or.inr (Or.inl ⟨h₁, h₁'⟩)
  · exact h₂

/-- The relation `rel s` is reflexive. -/
theorem rel_refl (s : ℚ) (x : Carrier) : rel s x x :=
  ⟨rfl, Or.inr (Or.inr (Or.inr rfl))⟩

/-- The relation `rel s` is transitive. -/
theorem rel_trans {s : ℚ} {x y z : Carrier} (h₁ : rel s x y) (h₂ : rel s y z) : rel s x z := by
  refine ⟨h₁.1.trans h₂.1, ?_⟩
  by_cases h : phi s (proj x) = 0
  · rcases h₁.2 with h₁' | h₁'
    · exact absurd h h₁'
    · rcases h₂.2 with h₂' | h₂'
      · exact absurd (h₁.1 ▸ h) h₂'
      · exact Or.inr (levRel_trans h₁' h₂')
  · exact Or.inl h

/-- The open sets of `topS s` are the `rel s`-upper sets. -/
theorem isOpen_topS_iff {s : ℚ} {U : Set Carrier} :
    IsOpen[topS s] U ↔ ∀ ⦃x y⦄, rel s x y → x ∈ U → y ∈ U :=
  Iff.rfl

/-- The upper cone of a point is open. -/
theorem isOpen_cone (s : ℚ) (x : Carrier) : IsOpen[topS s] {y | rel s x y} :=
  fun _ _ h hy => rel_trans hy h

/-- Points over the origin have level `1`. -/
theorem lev_of_proj_eq_zero {x : Carrier} (h : proj x = 0) : lev x = 1 := by
  simp [lev, h]

/-- Two distinct functionals of the family agreeing on two points force the points to coincide. -/
theorem proj_eq_of_phi_eq {s r : ℚ} (hsr : s ≠ r) {p q : ℚ × ℚ} (hs : phi s p = phi s q)
    (hr : phi r p = phi r q) : p = q := by
  unfold phi at hs hr
  have h1 : p.1 = q.1 := by
    have h : (r - s) * (p.1 - q.1) = 0 := by linear_combination hs - hr
    rcases mul_eq_zero.1 h with h | h
    · exact absurd (sub_eq_zero.1 h).symm hsr
    · exact sub_eq_zero.1 h
  have h2 : p.2 = q.2 := by linear_combination hs + s * h1
  exact Prod.ext h1 h2

/-- Two distinct preorders of the family relate a point only to itself. -/
theorem eq_of_rel_rel {s r : ℚ} (hsr : s ≠ r) {x y : Carrier} (hs : rel s x y) (hr : rel r x y) :
    x = y := by
  have hp : proj x = proj y := proj_eq_of_phi_eq hsr hs.1 hr.1
  by_cases h0 : proj x = 0
  · have hφ : phi s (proj x) = 0 := by simp [phi, h0]
    rcases hs.2 with h | h | h | h
    · exact absurd hφ h
    · rw [lev_of_proj_eq_zero h0, lev_of_proj_eq_zero (hp ▸ h0)] at h
      exact absurd h (lt_irrefl 1)
    · exact absurd (lev_of_proj_eq_zero h0) h.2
    · exact h
  · cases x with
    | inr _ => exact absurd rfl h0
    | inl p =>
      cases y with
      | inl q => exact congrArg Sum.inl hp
      | inr _ => exact absurd hp h0

/-- The meet of two distinct topologies of the family is discrete. -/
theorem topS_inf_eq_bot {s r : ℚ} (hsr : s ≠ r) : topS s ⊓ topS r = ⊥ := by
  refine eq_bot_of_singletons_open fun x => ?_
  have hs : {y | rel s x y} ∈ @nhds Carrier (topS s) x :=
    @IsOpen.mem_nhds _ (topS s) _ _ (isOpen_cone s x) (rel_refl s x)
  have hr : {y | rel r x y} ∈ @nhds Carrier (topS r) x :=
    @IsOpen.mem_nhds _ (topS r) _ _ (isOpen_cone r x) (rel_refl r x)
  have hmem : {x} ∈ @nhds Carrier (topS s ⊓ topS r) x := by
    rw [nhds_inf]
    refine Filter.mem_of_superset (Filter.inter_mem_inf hs hr) ?_
    rintro y ⟨h₁, h₂⟩
    exact (eq_of_rel_rel hsr h₁ h₂).symm
  rw [@isOpen_iff_mem_nhds _ (topS s ⊓ topS r)]
  rintro y rfl
  exact hmem

/-- The point with prescribed values `a = φ r` and `b = φ s`. -/
noncomputable def pt (s r a b : ℚ) : Carrier :=
  Sum.inl ((a - b) / (s - r), a + r * ((a - b) / (s - r)))

/-- The value of `phi r` at `pt s r a b` is `a`. -/
theorem phi_r_pt {s r : ℚ} (a b : ℚ) : phi r (proj (pt s r a b)) = a := by
  simp [pt, proj, phi]

/-- The value of `phi s` at `pt s r a b` is `b`. -/
theorem phi_s_pt {s r : ℚ} (hsr : s ≠ r) (a b : ℚ) : phi s (proj (pt s r a b)) = b := by
  have h : s - r ≠ 0 := sub_ne_zero.2 hsr
  simp only [pt, proj, phi]
  field_simp
  ring

/-- A point on both axes lies over the origin. -/
theorem proj_eq_zero_of_phi {s r : ℚ} (hsr : s ≠ r) {x : Carrier} (hs : phi s (proj x) = 0)
    (hr : phi r (proj x) = 0) : proj x = 0 :=
  proj_eq_of_phi_eq hsr (hs.trans (by simp [phi])) (hr.trans (by simp [phi]))

/-- A set that is upper for two distinct preorders and contains a point off both axes contains a
fixed point off both axes. -/
theorem pt_mem_of_mem {s r : ℚ} (hsr : s ≠ r) {U : Set Carrier} (hUs : IsOpen[topS s] U)
    (hUr : IsOpen[topS r] U) {x : Carrier} (hx : x ∈ U) : pt s r 1 1 ∈ U := by
  have key : ∀ y ∈ U, phi s (proj y) ≠ 0 ∨ phi r (proj y) ≠ 0 → pt s r 1 1 ∈ U := by
    intro y hy hy'
    rcases hy' with h | h
    · have h1 : pt s r 1 (phi s (proj y)) ∈ U :=
        hUs ⟨(phi_s_pt hsr _ _).symm, Or.inl h⟩ hy
      exact hUr ⟨by rw [phi_r_pt, phi_r_pt], Or.inl (by rw [phi_r_pt]; exact one_ne_zero)⟩ h1
    · have h1 : pt s r (phi r (proj y)) 1 ∈ U :=
        hUr ⟨(phi_r_pt _ _).symm, Or.inl h⟩ hy
      exact hUs ⟨by rw [phi_s_pt hsr, phi_s_pt hsr],
        Or.inl (by rw [phi_s_pt hsr]; exact one_ne_zero)⟩ h1
  by_cases h : phi s (proj x) ≠ 0 ∨ phi r (proj x) ≠ 0
  · exact key x hx h
  · rw [not_or, not_not, not_not] at h
    have h0 := proj_eq_zero_of_phi hsr h.1 h.2
    let w : Carrier := Sum.inl (1, s)
    have hw : w ∈ U := by
      refine hUs ⟨by rw [h.1]; simp [phi, w, proj], Or.inr (Or.inl ?_)⟩ hx
      rw [lev_of_proj_eq_zero h0]
      norm_num [lev, w, proj]
    refine key w hw (Or.inr ?_)
    simp only [phi, w, proj]
    intro h'
    exact hsr (by linear_combination h')

/-- The join of two distinct topologies of the family is indiscrete. -/
theorem topS_sup_eq_top {s r : ℚ} (hsr : s ≠ r) : topS s ⊔ topS r = ⊤ := by
  refine le_antisymm le_top (TopologicalSpace.le_def.2 fun U hU => ?_)
  have hU' : IsOpen[topS s ⊔ topS r] U := hU
  obtain ⟨hUs, hUr⟩ := isOpen_sup.1 hU'
  rw [TopologicalSpace.isOpen_top_iff]
  rcases U.eq_empty_or_nonempty with h | ⟨x, hx⟩
  · exact Or.inl h
  right
  have hp := pt_mem_of_mem hsr hUs hUr hx
  have key : ∀ z : Carrier, phi s (proj z) ≠ 0 ∨ phi r (proj z) ≠ 0 → z ∈ U := by
    intro z hz
    rcases hz with h | h
    · have h1 : pt s r 1 (phi s (proj z)) ∈ U :=
        hUr ⟨by rw [phi_r_pt, phi_r_pt], Or.inl (by rw [phi_r_pt]; exact one_ne_zero)⟩ hp
      exact hUs ⟨by rw [phi_s_pt hsr], Or.inl (by rw [phi_s_pt hsr]; exact h)⟩ h1
    · have h1 : pt s r (phi r (proj z)) 1 ∈ U :=
        hUs ⟨by rw [phi_s_pt hsr, phi_s_pt hsr],
          Or.inl (by rw [phi_s_pt hsr]; exact one_ne_zero)⟩ hp
      exact hUr ⟨by rw [phi_r_pt], Or.inl (by rw [phi_r_pt]; exact h)⟩ h1
  refine eq_univ_of_forall fun z => ?_
  by_cases h : phi s (proj z) ≠ 0 ∨ phi r (proj z) ≠ 0
  · exact key z h
  · rw [not_or, not_not, not_not] at h
    have h0 := proj_eq_zero_of_phi hsr h.1 h.2
    let c : Carrier := Sum.inl (-1, -s)
    have hc : c ∈ U := by
      refine key c (Or.inr ?_)
      simp only [phi, c, proj]
      intro h'
      exact hsr (by linear_combination -h')
    refine hUs ⟨by rw [h.1]; simp [phi, c, proj], Or.inr (Or.inl ?_)⟩ hc
    rw [lev_of_proj_eq_zero h0]
    norm_num [lev, c, proj]

/-- Distinct topologies of the family are complementary. -/
theorem topS_compl {s r : ℚ} (hsr : s ≠ r) : topS s ⊓ topS r = ⊥ ∧ topS s ⊔ topS r = ⊤ :=
  ⟨topS_inf_eq_bot hsr, topS_sup_eq_top hsr⟩

/-- The base point `(-1, 0)` of the plane. -/
def basePt : Carrier := Sum.inl (-1, 0)

/-- Every `topS 0`-open set containing the base point contains all the extra points. -/
theorem inr_mem_of_basePt_mem {U : Set Carrier} (hU : IsOpen[topS 0] U) (hb : basePt ∈ U)
    (k : Set (Set (ℚ × ℚ))) : Sum.inr k ∈ U :=
  hU ⟨by simp [phi, basePt, proj], Or.inr (Or.inl (by simp [lev, basePt, proj]))⟩ hb

end TopologyByExample.OpenProblems.Solutions.TbeOp4508

end
end _Consolidated_004

-- Source: TbeOp4512/Cells.lean
section _Consolidated_005

/-!
# Stopping at the first partition that refines an open cover

The proof was written by OpenAI's Codex (GPT-6.2 Astra) and checked by Claude agents and by Lean.

This file was written by OpenAI's Codex (GPT-6.2 Astra) and Claude (Anthropic's AI model) working
under the direction of Lucas Wiman (lucaswiman).
-/

public section

open Set Filter
open scoped Topology

namespace TopologyByExample.OpenProblems.Solutions.TbeOp4512

/-- Points have the same labels through step `n`. -/
@[expose] def cell {X L : Type} (f : ℕ → X → L) (n : ℕ) (x : X) : Set X :=
  {y | ∀ m ≤ n, f m y = f m x}

private theorem cell_overlap {X L : Type} {f : ℕ → X → L} {n m : ℕ} {x y z : X}
    (h : n ≤ m) (hx : z ∈ cell f n x) (hy : z ∈ cell f m y) :
    cell f n x = cell f n y := by
  have He (k) (hk : k ≤ n) : f k x = f k y := (hx k hk).symm.trans (hy k (hk.trans h))
  ext w
  exact forall_congr' fun k => forall_congr' fun hk => by rw [He k hk]

/-- If the atoms of successively more labels get arbitrarily fine, every open cover has
a disjoint open refinement covering all points in the interiors of their atoms. -/
theorem stopping_refinement {X L : Type} [TopologicalSpace X] (f : ℕ → X → L)
    (U : Set (Set X)) (hf : ∀ x, ∃ n, ∃ W ∈ U, cell f n x ⊆ W) :
    ∃ V : Set (Set X), (∀ D ∈ V, IsOpen D ∧ ∃ W ∈ U, D ⊆ W) ∧ V.PairwiseDisjoint id ∧
      ∀ x, (∀ n, x ∈ interior (cell f n x)) → x ∈ ⋃₀ V := by
  classical
  let k (x : X) := Nat.find (hf x)
  let V := range fun x => interior (cell f (k x) x)
  have hgood (x : X) : ∃ W ∈ U, cell f (k x) x ⊆ W := Nat.find_spec (hf x)
  have hEq {x y z : X} (h : k x ≤ k y) (hx : z ∈ cell f (k x) x) (hy : z ∈ cell f (k y) y) :
      cell f (k x) x = cell f (k y) y := by
    have he := cell_overlap h hx hy
    have hsmall : ∃ W ∈ U, cell f (k x) y ⊆ W := he ▸ hgood x
    have hxy : k x = k y := h.antisymm (Nat.find_min' (hf y) hsmall)
    simpa only [← hxy] using he
  refine ⟨V, ?_, ?_, fun x hx => mem_sUnion.mpr ⟨_, mem_range_self x, hx _⟩⟩
  · rintro _ ⟨x, rfl⟩
    obtain ⟨W, hw, hW⟩ := hgood x
    exact ⟨isOpen_interior, W, hw, interior_subset.trans hW⟩
  · rintro _ ⟨x, rfl⟩ _ ⟨y, rfl⟩ hn
    apply disjoint_left.mpr
    intro z hx hy
    have ha := interior_subset hx
    have hb := interior_subset hy
    rcases le_total (k x) (k y) with h | h
    · exact hn (congrArg interior (hEq h ha hb))
    · exact hn (congrArg interior (hEq h hb ha).symm)

end TopologyByExample.OpenProblems.Solutions.TbeOp4512

end
end _Consolidated_005

-- Source: TbeOp4583/HomeoGroup.lean
section _Consolidated_006

/-!
# The homeomorphism group of a compact Hausdorff space

For a compact Hausdorff space `K`, `HomeoGroup K` is the group `K ≃ₜ K` of self-homeomorphisms
of `K` under composition, with the topology induced by the compact-open topology on `C(K, K)`.
We show that it is a topological group: composition is jointly continuous because `K` is
locally compact, and inversion is continuous because, for a bijection `g`, the condition
`g⁻¹ '' A ⊆ U` is equivalent to `g '' Uᶜ ⊆ Aᶜ`, which turns subbasic open sets of the
compact-open topology into subbasic open sets. These are standard facts.

We also identify `HomeoGroup K` with the subspace of bijective maps in `C(K, K)`
(`homeoBij`), compatibly with the group structure.

This file was written by Claude (Anthropic's AI model) working under the direction of
Lucas Wiman (lucaswiman).
-/

@[expose] public section

open Set Function

namespace TopologyByExample.OpenProblems.Solutions.TbeOp4583

variable (K : Type*) [TopologicalSpace K]

/-- The group of self-homeomorphisms of `K`, with the compact-open topology. -/
def HomeoGroup : Type _ := K ≃ₜ K

namespace HomeoGroup

variable {K}

instance : Group (HomeoGroup K) := inferInstanceAs (Group (K ≃ₜ K))

instance : EquivLike (HomeoGroup K) K K := inferInstanceAs (EquivLike (K ≃ₜ K) K K)

/-- The underlying homeomorphism of an element of `HomeoGroup K`. -/
def toHomeomorph (g : HomeoGroup K) : K ≃ₜ K := g

/-- The underlying homeomorphism has the same underlying function. -/
@[simp]
theorem coe_toHomeomorph (g : HomeoGroup K) : ⇑g.toHomeomorph = ⇑g := rfl

/-- The underlying continuous map of an element of `HomeoGroup K`. -/
def toContinuousMap (g : HomeoGroup K) : C(K, K) := g.toHomeomorph.toContinuousMap

/-- The underlying continuous map has the same underlying function. -/
@[simp]
theorem coe_toContinuousMap (g : HomeoGroup K) : ⇑g.toContinuousMap = ⇑g := rfl

/-- Multiplication is composition. -/
@[simp]
theorem mul_apply (f g : HomeoGroup K) (x : K) : (f * g) x = f (g x) := rfl

/-- The identity element is the identity map. -/
@[simp]
theorem one_apply (x : K) : (1 : HomeoGroup K) x = x := rfl

/-- The inverse undoes the homeomorphism. -/
@[simp]
theorem inv_apply_self (g : HomeoGroup K) (x : K) : g⁻¹ (g x) = x :=
  Homeomorph.symm_apply_apply (g : K ≃ₜ K) x

/-- The homeomorphism undoes its inverse. -/
@[simp]
theorem apply_inv_self (g : HomeoGroup K) (x : K) : g (g⁻¹ x) = x :=
  Homeomorph.apply_symm_apply (g : K ≃ₜ K) x

/-- An element of `HomeoGroup K` as a bijective continuous map. -/
def toBij (g : HomeoGroup K) : {h : C(K, K) // Bijective h} :=
  ⟨g.toContinuousMap, EquivLike.bijective g⟩

/-- The topology on `HomeoGroup K` induced by the compact-open topology on `C(K, K)`. -/
instance : TopologicalSpace (HomeoGroup K) :=
  TopologicalSpace.induced (fun g : HomeoGroup K => g.toContinuousMap) inferInstance

/-- The map to `C(K, K)` is continuous. -/
theorem continuous_toContinuousMap :
    Continuous (fun g : HomeoGroup K => (g.toContinuousMap : C(K, K))) :=
  continuous_induced_dom

/-- A map into `HomeoGroup K` is continuous if its composite with the map to
`C(K, K)` is. -/
theorem continuous_of_toContinuousMap {X : Type*} [TopologicalSpace X] {f : X → HomeoGroup K}
    (h : Continuous fun x => ((f x).toContinuousMap : C(K, K))) : Continuous f :=
  continuous_induced_rng.2 h

/-- The map to the bijective continuous maps is continuous. -/
theorem continuous_toBij : Continuous (toBij : HomeoGroup K → {h : C(K, K) // Bijective h}) :=
  continuous_toContinuousMap.subtype_mk _

variable [CompactSpace K] [T2Space K]

/-- The homeomorphism group of a compact Hausdorff space is a topological group. -/
instance : IsTopologicalGroup (HomeoGroup K) where
  continuous_mul := by
    refine continuous_of_toContinuousMap ?_
    have : (fun p : HomeoGroup K × HomeoGroup K => (p.1 * p.2).toContinuousMap) =
        (fun q : C(K, K) × C(K, K) => q.2.comp q.1) ∘
          (fun p : HomeoGroup K × HomeoGroup K => (p.2.toContinuousMap, p.1.toContinuousMap)) :=
      rfl
    rw [this]
    exact ContinuousMap.continuous_comp'.comp
      ((continuous_toContinuousMap.comp continuous_snd).prodMk
        (continuous_toContinuousMap.comp continuous_fst))
  continuous_inv := by
    refine continuous_of_toContinuousMap ?_
    rw [continuous_generateFrom_iff]
    rintro _ ⟨A, hA, U, hU, rfl⟩
    have hpre : ((fun g : HomeoGroup K => (g⁻¹).toContinuousMap) ⁻¹'
        {f : C(K, K) | MapsTo f A U}) =
        (fun g : HomeoGroup K => g.toContinuousMap) ⁻¹' {f : C(K, K) | MapsTo f Uᶜ Aᶜ} := by
      ext g
      simp only [mem_preimage, mem_ofPred_eq, coe_toContinuousMap]
      constructor
      · intro h x hx hxA
        exact hx (by simpa using h hxA)
      · intro h x hx
        by_contra hU'
        exact h hU' (by simpa using hx)
    rw [hpre]
    exact isOpen_induced (ContinuousMap.isOpen_setOfPred_mapsTo
      (hU.isClosed_compl.isCompact) (hA.isClosed.isOpen_compl))

/-- The homeomorphism group of a compact Hausdorff space is a topological group. -/
theorem isTopologicalGroup_homeoGroup : IsTopologicalGroup (HomeoGroup K) := inferInstance

/-- A bijective continuous self-map of `K`, as an element of `HomeoGroup K`. -/
noncomputable def ofBij (h : {h : C(K, K) // Bijective h}) : HomeoGroup K :=
  Continuous.homeoOfEquivCompactToT2
    (f := Equiv.ofBijective h.val h.property) h.val.continuous

/-- `HomeoGroup K` is homeomorphic to the subspace of bijective maps in `C(K, K)`. -/
noncomputable def homeoBij : HomeoGroup K ≃ₜ {h : C(K, K) // Bijective h} where
  toFun := toBij
  invFun := ofBij
  left_inv g := by
    apply DFunLike.coe_injective
    rfl
  right_inv h := by
    apply Subtype.ext
    ext x
    rfl
  continuous_toFun := continuous_toBij
  continuous_invFun :=
    continuous_of_toContinuousMap (continuous_subtypeVal.congr fun _ => rfl)

/-- `homeoBij` does not change the underlying function. -/
@[simp]
theorem homeoBij_apply (g : HomeoGroup K) (x : K) : (homeoBij g).val x = g x := rfl

/-- `homeoBij` sends the identity element to the identity map. -/
theorem homeoBij_one : ∀ x : K, (homeoBij (1 : HomeoGroup K)).val x = x := fun _ => rfl

/-- `homeoBij` sends products to composites. -/
theorem homeoBij_mul : ∀ (a b : HomeoGroup K) (x : K),
    (homeoBij (a * b)).val x = (homeoBij a).val ((homeoBij b).val x) := fun _ _ _ => rfl

end HomeoGroup

end TopologyByExample.OpenProblems.Solutions.TbeOp4583

end
end _Consolidated_006

-- Source: TbeOp4648/CompleteGauge.lean
section _Consolidated_007

/-!
# An isolated zero-distance class

Baire category gives a uniformly isolated zero-distance class in every complete
pseudometric on a nonempty countable set.

The proof was written by OpenAI's Codex (GPT-6.2 Astra) and checked by Claude agents and by
Lean.

This file was written by OpenAI's Codex (GPT-6.2 Astra) and Claude (Anthropic's AI model) working
under the direction of Lucas Wiman (lucaswiman).
-/

public section

open Set Filter Topology

namespace TopologyByExample.OpenProblems.Solutions.TbeOp4648

/-- Some zero-distance equivalence class of a complete pseudometric on a countable set
is uniformly separated from its complement. -/
theorem exists_isolated_class {X : Type*} [Nonempty X] [Countable X] (p : X → X → ℝ)
    (hdiag : ∀ x, p x x = 0) (hsym : ∀ x y, p x y = p y x)
    (htri : ∀ x y z, p x z ≤ p x y + p y z)
    (hcomplete : ∀ s : ℕ → X,
      (∀ ε : ℝ, 0 < ε → ∃ N, ∀ m ≥ N, ∀ n ≥ N, p (s m) (s n) < ε) →
        ∃ x : X, ∀ ε : ℝ, 0 < ε → ∃ N, ∀ n ≥ N, p (s n) x < ε) :
    ∃ a : X, ∃ r > 0, ∀ x y : X, p x y < r → (p x a = 0 ↔ p y a = 0) := by
  let : PseudoMetricSpace X :=
    { dist := p, dist_self := hdiag, dist_comm := hsym, dist_triangle := htri }
  have : CompleteSpace X := Metric.complete_of_cauchySeq_tendsto fun s hs ↦ by
    obtain ⟨x, hx⟩ := hcomplete s (Metric.cauchySeq_iff.mp hs)
    exact ⟨x, Metric.tendsto_atTop.mpr hx⟩
  let C (x : X) := {y : X | p y x = 0}
  have hC (x : X) : IsClosed (C x) :=
    isClosed_eq (f := fun y : X ↦ dist y x) (continuous_id.dist continuous_const) continuous_const
  have hcover : ⋃ x, C x = univ := eq_univ_of_forall fun y ↦ mem_iUnion.mpr ⟨y, hdiag y⟩
  obtain ⟨a, z, hz⟩ := nonempty_interior_of_iUnion_of_closed hC hcover
  obtain ⟨r, hr, hball⟩ := Metric.mem_nhds_iff.mp (mem_interior_iff_mem_nhds.mp hz)
  have hza : p z a = 0 := interior_subset hz
  have hforward (x y : X) (hxy : p x y < r) (hx : p x a = 0) : p y a = 0 := by
    apply hball
    change p y z < r
    have h₁ := htri y x z
    have h₂ := htri x a z
    rw [hsym y x] at h₁
    rw [hx, hsym a z, hza] at h₂
    linarith
  exact ⟨a, r, hr, fun x y hxy ↦
    ⟨hforward x y hxy, hforward y x ((hsym x y) ▸ hxy)⟩⟩

end TopologyByExample.OpenProblems.Solutions.TbeOp4648

end
end _Consolidated_007

-- Source: TbeOp4648/PoleGraph.lean
section _Consolidated_008

/-!
# A complete uniform space over a subset of the complex plane

Add a reciprocal coordinate at each missing point to obtain a closed graph.

The proof was written by OpenAI's Codex (GPT-6.2 Astra) and checked by Claude agents and by
Lean.

This file was written by OpenAI's Codex (GPT-6.2 Astra) and Claude (Anthropic's AI model) working
under the direction of Lucas Wiman (lucaswiman).
-/

@[expose] public section

noncomputable section

open Set Topology

namespace TopologyByExample.OpenProblems.Solutions.TbeOp4648

/-- The identity coordinate and one reciprocal coordinate per missing point. -/
abbrev Index (S : Set ℂ) := Option ↥(Sᶜ)

/-- Coordinates of a point of the plane in the graph model. -/
def coord (S : Set ℂ) (z : ℂ) : Index S → ℂ
  | none => z
  | some a => (z - a.val)⁻¹

/-- The graph on the prescribed set, with the product subspace uniformity. -/
abbrev PoleSpace (S : Set ℂ) := range (fun x : S ↦ coord S x.val)

/-- Lift a point to the graph. -/
def polePoint {S : Set ℂ} (x : S) : PoleSpace S := ⟨coord S x.val, x, rfl⟩

/-- Every point of the graph comes from the prescribed set. -/
theorem polePoint_surjective (S : Set ℂ) : Function.Surjective (polePoint (S := S)) := by
  rintro ⟨_, x, rfl⟩
  exact ⟨x, rfl⟩

/-- The graph is the common closed solution set of one polynomial equation per pole. -/
theorem isClosed_poleGraph (S : Set ℂ) : IsClosed (range (fun x : S ↦ coord S x.val)) := by
  have heq : range (fun x : S ↦ coord S x.val) =
      ⋂ a : ↥(Sᶜ), {v : Index S → ℂ | (v none - a.val) * v (some a) = 1} := by
    ext v
    constructor
    · rintro ⟨x, rfl⟩
      apply mem_iInter.mpr
      intro a
      have hxa : x.val ≠ a.val := fun h ↦ a.property (h ▸ x.property)
      exact mul_inv_cancel₀ (sub_ne_zero.mpr hxa)
    · intro hv
      have h (a : ↥(Sᶜ)) : (v none - a.val) * v (some a) = 1 := mem_iInter.mp hv a
      have hmem : v none ∈ S := by
        by_contra hn
        simpa using h ⟨v none, hn⟩
      refine ⟨⟨v none, hmem⟩, funext fun i ↦ ?_⟩
      cases i with
      | none => rfl
      | some a =>
        exact ((eq_inv_of_mul_eq_one_right (h a))).symm
  rw [heq]
  exact isClosed_iInter fun a ↦ isClosed_eq
    (((continuous_apply none).sub continuous_const).mul (continuous_apply (some a)))
      continuous_const

/-- The pole graph is complete as a closed subspace of the product. -/
instance (S : Set ℂ) : CompleteSpace (PoleSpace S) := (isClosed_poleGraph S).completeSpace_coe

end TopologyByExample.OpenProblems.Solutions.TbeOp4648

end

end
end _Consolidated_008

-- Source: TbeOp4715/Compression.lean
section _Consolidated_009

/-!
# The compression lemma of Juhász and Shelah

This file proves the combinatorial core of Juhász and Shelah's theorem that every compact
Hausdorff space has a dense subspace whose density equals its `π`-weight.

For a regular cardinal `κ` and a `κ`-sequence `p` of open sets, and an open set `b`, the
*generator* `genSet p b` is the set of indices `α` such that some finite set `F` of earlier
indices makes `b \ closure (⋃ ξ ∈ F, p ξ)` nonempty and contained in `closure (p α)`. A set of
indices is *small* (`IsSmall κ p`) if it is covered by fewer than `κ` generators. The
*compression lemma* (`exists_weakRefines_of_compressionHyp`) says: if `ℵ₀ ≤ ν` and, for every
regular `κ` with `ν < κ ≤ μ`, the whole index set of every `κ`-sequence of nonempty open sets is
small, then every family of at most `μ` nonempty open sets is weakly refined (each member's
closure contains a member of the refiner) by a family of at most `ν` nonempty open sets. The
proof is by induction on the size of the family; the regular step builds continuous chains of
families and iterates a refinement step `ω` times.

As a consequence (`exists_not_isSmall_of_lt`), in a regular space whose `π`-bases all have more
than `ν` members, some regular `κ > ν` bounded by the size of a `π`-base carries a sequence of
nonempty open sets whose index set is not small.

The argument follows the proof of the lemma in Juhász–Shelah, *`π(X) = δ(X)` for compact `X`*,
Topology Appl. 32 (1989), with nonempty open sets and weak refinement in place of the algebra of
regular open sets.

This file was written by Claude (Anthropic's AI model) working under the direction of
Lucas Wiman (lucaswiman).
-/

@[expose] public section

namespace TopologyByExample.OpenProblems.Solutions.TbeOp4715

open Set Cardinal Order

universe u v

variable {X : Type u} [TopologicalSpace X]

/-- The nonempty open subsets of `X`. -/
def openNonempty (X : Type u) [TopologicalSpace X] : Set (Set X) :=
  {U | IsOpen U ∧ U.Nonempty}

/-- `C` weakly refines `B`: the closure of every member of `B` contains a member of `C`. -/
def WeakRefines (C B : Set (Set X)) : Prop :=
  ∀ b ∈ B, ∃ c ∈ C, c ⊆ closure b

/-- A `π`-base: a family of nonempty open sets such that every nonempty open set contains one. -/
def IsPiBase (P : Set (Set X)) : Prop :=
  (∀ U ∈ P, IsOpen U ∧ U.Nonempty) ∧ ∀ V, IsOpen V → V.Nonempty → ∃ U ∈ P, U ⊆ V

/-- The generator of `b` for the sequence `p`: indices `α` for which a finite set `F` of earlier
indices makes `b \ closure (⋃ ξ ∈ F, p ξ)` nonempty and contained in `closure (p α)`. -/
def genSet {W : Type v} [LinearOrder W] (p : W → Set X) (b : Set X) : Set W :=
  {α | ∃ F : Finset W, (∀ ξ ∈ F, ξ < α) ∧ (b \ closure (⋃ ξ ∈ F, p ξ)).Nonempty ∧
    b \ closure (⋃ ξ ∈ F, p ξ) ⊆ closure (p α)}

/-- A set of indices is `κ`-small for `p` if fewer than `κ` generators of open sets cover it. -/
def IsSmall {W : Type v} [LinearOrder W] (κ : Cardinal.{u}) (p : W → Set X) (T : Set W) :
    Prop :=
  ∃ S : Set (Set X), (∀ s ∈ S, IsOpen s) ∧ #S < κ ∧ T ⊆ ⋃ s ∈ S, genSet p s

/-- The hypothesis of the compression lemma: for every regular `κ` with `ν < κ ≤ μ`, the index
set of every `κ`-sequence of nonempty open sets is small. -/
def CompressionHyp (X : Type u) [TopologicalSpace X] (ν μ : Cardinal.{u}) : Prop :=
  ∀ κ : Cardinal.{u}, κ.IsRegular → ν < κ → κ ≤ μ → ∀ p : κ.ord.ToType → Set X,
    (∀ α, p α ∈ openNonempty X) → IsSmall κ p univ

theorem WeakRefines.trans {A B C : Set (Set X)} (hAB : WeakRefines A B)
    (hBC : WeakRefines B C) : WeakRefines A C := by
  intro c hc
  obtain ⟨b, hb, hbc⟩ := hBC c hc
  obtain ⟨a, ha, hab⟩ := hAB b hb
  exact ⟨a, ha, hab.trans (by simpa using closure_mono hbc)⟩

theorem WeakRefines.refl (B : Set (Set X)) : WeakRefines B B :=
  fun b hb ↦ ⟨b, hb, subset_closure⟩

/-- A family of finite subsets of a small type is small. -/
theorem mk_finset_lt {α : Type v} {κ : Cardinal.{v}} (hκ : ℵ₀ < κ) (h : #α < κ) :
    #(Finset α) < κ := by
  rcases finite_or_infinite α with hα | hα
  · have := Fintype.ofFinite α
    exact (lt_aleph0_of_finite _).trans hκ
  · rwa [mk_finset_of_infinite]

theorem mk_Iic_lt {κ : Cardinal.{u}} (hκ : ℵ₀ ≤ κ) (w : κ.ord.ToType) : #(Iic w) < κ := by
  have h : #(Iio w) < κ := by
    simpa using mk_Iio_lt w (by simp)
  rw [← insert_Iio]
  exact mk_insert_le.trans_lt (add_lt_of_lt hκ h (one_lt_aleph0.trans_le hκ))

/-! ### The singular step -/

theorem singular_step {ν κ : Cardinal.{u}} (hν : ℵ₀ ≤ ν) (hνκ : ν < κ) (hsing : ¬ κ.IsRegular)
    (IH : ∀ B ⊆ openNonempty X, #B < κ →
      ∃ C ⊆ openNonempty X, #C ≤ ν ∧ WeakRefines C B)
    (B : Set (Set X)) (hB : B ⊆ openNonempty X) (hBκ : #B = κ) :
    ∃ C ⊆ openNonempty X, #C ≤ ν ∧ WeakRefines C B := by
  have hκ : ℵ₀ ≤ κ := hν.trans hνκ.le
  have hcof : κ.ord.cof < κ :=
    (Ordinal.cof_ord_le κ).lt_of_ne fun h ↦ hsing ⟨hκ, h.ge⟩
  obtain ⟨e⟩ : Nonempty (κ.ord.ToType ≃ B) := Cardinal.eq.1 (by simp [hBκ])
  obtain ⟨s, hs, hscard⟩ := Order.exists_cof_eq κ.ord.ToType
  rw [Ordinal.cof_toType] at hscard
  let Bw : s → Set (Set X) := fun w ↦ (fun x ↦ (e x : Set X)) '' Iic (w : κ.ord.ToType)
  have hBw : ∀ w, Bw w ⊆ openNonempty X := by
    rintro w _ ⟨x, -, rfl⟩
    exact hB (e x).property
  have hBwκ : ∀ w, #(Bw w) < κ := fun w ↦ mk_image_le.trans_lt (mk_Iic_lt hκ w)
  choose Cw hCwR hCwν hCwB using fun w ↦ IH (Bw w) (hBw w) (hBwκ w)
  let D : Set (Set X) := ⋃ w, Cw w
  have hDR : D ⊆ openNonempty X := iUnion_subset hCwR
  have hDκ : #D < κ := by
    refine (mk_iUnion_le _).trans_lt ?_
    refine (mul_le_mul_right (ciSup_le' hCwν) _).trans_lt ?_
    exact mul_lt_of_lt hκ (hscard ▸ hcof) hνκ
  obtain ⟨C, hCR, hCν, hCD⟩ := IH D hDR hDκ
  refine ⟨C, hCR, hCν, hCD.trans ?_⟩
  intro b hb
  obtain ⟨x, hx⟩ := e.surjective ⟨b, hb⟩
  obtain ⟨w, hw, hxw⟩ := hs x
  obtain ⟨c, hc, hcb⟩ := hCwB ⟨w, hw⟩ b ⟨x, hxw, by simp [hx]⟩
  exact ⟨c, mem_iUnion.2 ⟨_, hc⟩, hcb⟩

/-! ### The regular step -/

/-- A *nice* chain of families of nonempty open sets, indexed by a well-order: increasing,
continuous at limits, and with the `α`-th family of size at most `ν + #(Iio α)`. -/
structure IsNice {W : Type u} [LinearOrder W] (ν : Cardinal.{u}) (F : W → Set (Set X)) :
    Prop where
  subset : ∀ α, F α ⊆ openNonempty X
  mono : Monotone F
  cont : ∀ α, IsSuccLimit α → F α ⊆ ⋃ β ∈ Iio α, F β
  card : ∀ α, #(F α) ≤ ν + #(Iio α)

theorem mul_le_add_aux {ν : Cardinal.{u}} (hν : ℵ₀ ≤ ν) (a : Cardinal.{u}) :
    (a + 1) * ν ≤ ν + a := by
  calc (a + 1) * ν ≤ max (a + 1) ν := mul_le_max_of_aleph0_le_right hν
    _ ≤ ν + (a + 1) := max_le le_add_self le_self_add
    _ = ν + a := by rw [← add_assoc, add_one_of_aleph0_le (hν.trans le_self_add)]

theorem mk_Iic_le_succ {W : Type u} [LinearOrder W] (α : W) : #(Iic α) ≤ #(Iio α) + 1 := by
  rw [← insert_Iio]
  exact mk_insert_le

theorem mk_Iio_succ_le {W : Type u} [LinearOrder W] [SuccOrder W] (α : W) :
    #(Iio (succ α)) ≤ #(Iio α) + 1 :=
  (mk_le_mk_of_subset fun _ h ↦ le_of_lt_succ h).trans (mk_Iic_le_succ α)

/-- The refinement step of the regular case: every nice chain `F` has a nice chain `F'` with
`F' α` weakly refining `F (succ α)` for every `α`. -/
theorem exists_nice_refine {W : Type u} [LinearOrder W] [SuccOrder W] [NoMaxOrder W]
    {ν κ : Cardinal.{u}} (hν : ℵ₀ ≤ ν) (hνκ : ν < κ) (hreg : κ.IsRegular)
    (hW : ∀ α : W, #(Iio α) < κ) [Nonempty X]
    (Himp : ∀ p : W → Set X, (∀ α, p α ∈ openNonempty X) → IsSmall κ p univ)
    (IH : ∀ B ⊆ openNonempty X, #B < κ →
      ∃ C ⊆ openNonempty X, #C ≤ ν ∧ WeakRefines C B)
    {F : W → Set (Set X)} (hF : IsNice ν F) :
    ∃ F' : W → Set (Set X), IsNice ν F' ∧ ∀ α, WeakRefines (F' α) (F (succ α)) := by
  classical
  have hκ : ℵ₀ < κ := hν.trans_lt hνκ
  -- columns: `ν.ord.ToType ⊕ W`; at stage `α` the active ones come from `ν.ord.ToType ⊕ Iio α`
  let A : W → Type u := fun α ↦ ν.ord.ToType ⊕ Iio α
  let emb : ∀ α, A α → ν.ord.ToType ⊕ W := fun _ ↦ Sum.map id Subtype.val
  have emb_inj : ∀ α, Function.Injective (emb α) :=
    fun _ ↦ Sum.map_injective.2 ⟨Function.injective_id, Subtype.val_injective⟩
  have hAcard : ∀ α, #(A α) = ν + #(Iio α) := by
    intro α
    simp [A, mk_sum]
  have hA : ∀ α, #(F (succ α)) ≤ #(A α) := by
    intro α
    rw [hAcard]
    refine (hF.card _).trans ?_
    calc ν + #(Iio (succ α)) ≤ ν + (#(Iio α) + 1) := add_le_add le_rfl (mk_Iio_succ_le α)
      _ = ν + #(Iio α) := by
        rw [← add_assoc, add_one_of_aleph0_le (hν.trans le_self_add)]
  let ι : ∀ α, F (succ α) ↪ A α := fun α ↦ Classical.choice ((le_def _ _).1 (hA α))
  let ι' : ∀ α, F (succ α) → ν.ord.ToType ⊕ W := fun α ↦ emb α ∘ ι α
  have ι'_inj : ∀ α, Function.Injective (ι' α) := fun α ↦ (emb_inj α).comp (ι α).injective
  let q : ν.ord.ToType ⊕ W → W → Set X := fun j α ↦
    if h : ∃ d, ι' α d = j then (h.choose : Set X) else univ
  have hq : ∀ j α, q j α ∈ openNonempty X := by
    intro j α
    simp only [q]
    split_ifs with h
    · exact hF.subset _ h.choose.property
    · exact ⟨isOpen_univ, univ_nonempty⟩
  have hq_hit : ∀ α, ∀ d ∈ F (succ α), ∃ a : A α, q (emb α a) α = d := by
    intro α d hd
    refine ⟨ι α ⟨d, hd⟩, ?_⟩
    have h : ∃ d', ι' α d' = emb α (ι α ⟨d, hd⟩) := ⟨⟨d, hd⟩, rfl⟩
    simp only [q, dite_eq_left h]
    rw [ι'_inj α h.choose_spec]
  choose S hSopen hScard hScover using fun j ↦ Himp (q j) (hq j)
  let act : ν.ord.ToType ⊕ W → W → Prop := fun j α ↦ ∃ a : A α, emb α a = j
  let E : W → Set (Set X) := fun α ↦ {c | c.Nonempty ∧ ∃ j, act j α ∧ ∃ s ∈ S j,
    ∃ G : Finset W, (∀ ξ ∈ G, ξ < α) ∧ c = s \ closure (⋃ ξ ∈ G, q j ξ)}
  have hER : ∀ α, E α ⊆ openNonempty X := by
    rintro α c ⟨hc, j, -, s, hs, G, -, rfl⟩
    exact ⟨(hSopen j s hs).sdiff isClosed_closure, hc⟩
  have hErefine : ∀ α, WeakRefines (E α) (F (succ α)) := by
    intro α d hd
    obtain ⟨a, rfl⟩ := hq_hit α d hd
    obtain ⟨s, hs, hαs⟩ := mem_iUnion₂.1 (hScover (emb α a) (mem_univ α))
    obtain ⟨G, hG, hne, hsub⟩ := hαs
    exact ⟨_, ⟨hne, emb α a, ⟨a, rfl⟩, s, hs, G, hG, rfl⟩, hsub⟩
  have hEcont : ∀ α, IsSuccLimit α → ∀ c ∈ E α, ∃ β < α, c ∈ E β := by
    rintro α hα c ⟨hc, j, ⟨a, rfl⟩, s, hs, G, hG, rfl⟩
    -- a stage below `α` where the column is active
    obtain ⟨β₁, hβ₁, a', ha'⟩ : ∃ β₁ < α, ∃ a' : A β₁, emb β₁ a' = emb α a := by
      rcases a with n | ⟨β, hβ⟩
      · obtain ⟨β₁, hβ₁⟩ := not_isMin_iff.1 hα.not_isMin
        exact ⟨β₁, hβ₁, Sum.inl n, rfl⟩
      · exact ⟨succ β, hα.succ_lt hβ, Sum.inr ⟨β, lt_succ_of_not_isMax (hβ.trans_le
          le_rfl).not_isMax⟩, rfl⟩
    -- a stage below `α` above every member of `G`
    obtain ⟨β₂, hβ₂, hGβ₂⟩ : ∃ β₂ < α, ∀ ξ ∈ G, ξ < β₂ := by
      rcases G.eq_empty_or_nonempty with rfl | hGne
      · obtain ⟨β₂, hβ₂⟩ := not_isMin_iff.1 hα.not_isMin
        exact ⟨β₂, hβ₂, by simp⟩
      · refine ⟨succ (G.max' hGne), hα.succ_lt (hG _ (G.max'_mem hGne)), fun ξ hξ ↦ ?_⟩
        exact (G.le_max' ξ hξ).trans_lt
          (lt_succ_of_not_isMax (hG _ (G.max'_mem hGne)).not_isMax)
    refine ⟨max β₁ β₂, max_lt hβ₁ hβ₂, hc, emb α a, ?_, s, hs, G,
      fun ξ hξ ↦ (hGβ₂ ξ hξ).trans_le (le_max_right _ _), rfl⟩
    rcases a' with n | ⟨β, hβ⟩
    · exact ⟨Sum.inl n, ha'⟩
    · exact ⟨Sum.inr ⟨β, hβ.trans_le (le_max_left _ _)⟩, ha'⟩
  have hEcard : ∀ α, #(E α) < κ := by
    intro α
    let f : (Σ a : A α, S (emb α a) × Finset (Iio α)) → Set X := fun x ↦
      (x.2.1 : Set X) \ closure (⋃ ξ ∈ x.2.2, q (emb α x.1) (ξ : W))
    have hsub : E α ⊆ range f := by
      rintro c ⟨-, j, ⟨a, rfl⟩, s, hs, G, hG, rfl⟩
      refine ⟨⟨a, ⟨s, hs⟩, G.subtype (· < α)⟩, ?_⟩
      simp only [f]
      congr 2
      ext x
      simp only [mem_iUnion, Finset.mem_subtype, exists_prop]
      constructor
      · rintro ⟨ξ, hξ, hx⟩
        exact ⟨ξ, hξ, hx⟩
      · rintro ⟨ξ, hξ, hx⟩
        exact ⟨⟨ξ, hG ξ hξ⟩, hξ, hx⟩
    refine (mk_le_mk_of_subset hsub).trans_lt (mk_range_le.trans_lt ?_)
    rw [mk_sigma]
    refine sum_lt_of_isRegular hreg ?_ fun a ↦ ?_
    · rw [hAcard]
      exact add_lt_of_lt hreg.aleph0_le hνκ (hW α)
    · rw [mk_prod, lift_id, lift_id]
      exact mul_lt_of_lt hreg.aleph0_le (hScard _) (mk_finset_lt hκ (hW α))
  choose C hCR hCν hCE using fun α ↦ IH (E α) (hER α) (hEcard α)
  let F' : W → Set (Set X) := fun α ↦
    if IsSuccLimit α then ⋃ β ∈ Iio α, C β else ⋃ β ∈ Iic α, C β
  have hF'le : ∀ α, F' α ⊆ ⋃ β ∈ Iic α, C β := by
    intro α
    simp only [F']
    split_ifs
    · exact biUnion_subset_biUnion_left Iio_subset_Iic_self
    · exact le_rfl
  have hCF' : ∀ α, C α ⊆ F' (succ α) := by
    intro α
    simp only [F', ite_eq_right (not_isSuccLimit_succ α)]
    exact subset_biUnion_of_mem (u := C) (show α ∈ Iic (succ α) from le_succ α)
  have hF'ge : ∀ α β, α < β → ⋃ γ ∈ Iic α, C γ ⊆ F' β := by
    intro α β hαβ
    simp only [F']
    split_ifs
    · exact biUnion_subset_biUnion_left fun γ hγ ↦ lt_of_le_of_lt hγ hαβ
    · exact biUnion_subset_biUnion_left fun γ hγ ↦ le_trans hγ hαβ.le
  refine ⟨F', ⟨fun α ↦ ?_, fun α β hαβ ↦ ?_, fun α hα ↦ ?_, fun α ↦ ?_⟩, fun α ↦ ?_⟩
  · exact (hF'le α).trans (iUnion₂_subset fun β _ ↦ hCR β)
  · rcases hαβ.eq_or_lt with rfl | hlt
    · exact le_rfl
    · exact (hF'le α).trans (hF'ge α β hlt)
  · simp only [F', ite_eq_left hα]
    refine iUnion₂_subset fun β hβ ↦ (hCF' β).trans ?_
    exact subset_biUnion_of_mem (u := F') (hα.succ_lt hβ)
  · have hC : ∀ s : Set W, #(⋃ β ∈ s, C β) ≤ #s * ν := fun s ↦
      (mk_biUnion_le _ _).trans (mul_le_mul' le_rfl (ciSup_le' fun β ↦ hCν β))
    simp only [F']
    split_ifs
    · exact (hC _).trans ((mul_le_mul' le_self_add le_rfl).trans (mul_le_add_aux hν _))
    · exact (hC _).trans ((mul_le_mul' (mk_Iic_le_succ α) le_rfl).trans (mul_le_add_aux hν _))
  · by_cases hα : IsSuccLimit α
    · intro d hd
      obtain ⟨c, hc, hcd⟩ := hErefine α d hd
      obtain ⟨β, hβ, hcβ⟩ := hEcont α hα c hc
      obtain ⟨c', hc', hc'c⟩ := hCE β c hcβ
      refine ⟨c', ?_, hc'c.trans (by simpa using closure_mono hcd)⟩
      simp only [F', ite_eq_left hα]
      exact mem_biUnion hβ hc'
    · refine WeakRefines.trans (fun e he ↦ ?_) (hErefine α)
      obtain ⟨c, hc, hce⟩ := hCE α e he
      refine ⟨c, ?_, hce⟩
      simp only [F', ite_eq_right hα]
      exact mem_biUnion le_rfl hc

/-- The regular step of the compression lemma: a family of `κ` nonempty open sets, `κ` regular,
is weakly refined by `ν` of them, given the hypothesis at `κ` and the result below `κ`. -/
theorem regular_step {ν κ : Cardinal.{u}} (hν : ℵ₀ ≤ ν) (hνκ : ν < κ) (hreg : κ.IsRegular)
    (Himp : ∀ p : κ.ord.ToType → Set X, (∀ α, p α ∈ openNonempty X) → IsSmall κ p univ)
    (IH : ∀ B ⊆ openNonempty X, #B < κ →
      ∃ C ⊆ openNonempty X, #C ≤ ν ∧ WeakRefines C B)
    (B : Set (Set X)) (hB : B ⊆ openNonempty X) (hBκ : #B = κ) :
    ∃ C ⊆ openNonempty X, #C ≤ ν ∧ WeakRefines C B := by
  classical
  have hκ0 : ℵ₀ ≤ κ := hreg.aleph0_le
  have : NoMaxOrder κ.ord.ToType := noMaxOrder hκ0
  obtain ⟨e⟩ : Nonempty (κ.ord.ToType ≃ B) := Cardinal.eq.1 (by simp [hBκ])
  have : Nonempty κ.ord.ToType := nonempty_ord_toType hreg.pos.ne'
  have : Nonempty X := ⟨(hB (e (Classical.arbitrary _)).property).2.some⟩
  have hW : ∀ α : κ.ord.ToType, #(Iio α) < κ := fun α ↦ by simpa using mk_Iio_lt α (by simp)
  let F0 : κ.ord.ToType → Set (Set X) := fun α ↦ (fun β ↦ (e β : Set X)) '' Iio α
  have hF0 : IsNice ν F0 := by
    refine ⟨?_, fun α α' h ↦ image_mono (Iio_subset_Iio h), ?_, fun α ↦ ?_⟩
    · rintro α _ ⟨β, -, rfl⟩
      exact hB (e β).property
    · rintro α hα _ ⟨β, hβ, rfl⟩
      exact mem_iUnion₂.2 ⟨succ β, hα.succ_lt hβ, ⟨β, lt_succ β, rfl⟩⟩
    · exact mk_image_le.trans le_add_self
  have step : ∀ F : {F : κ.ord.ToType → Set (Set X) // IsNice ν F},
      ∃ F' : {F : κ.ord.ToType → Set (Set X) // IsNice ν F},
        ∀ α, WeakRefines (F'.val α) (F.val (succ α)) := fun F ↦
    let ⟨F', h1, h2⟩ := exists_nice_refine hν hνκ hreg hW Himp IH F.property
    ⟨⟨F', h1⟩, h2⟩
  choose next hnext using step
  let seq : ℕ → {F : κ.ord.ToType → Set (Set X) // IsNice ν F} := fun n ↦ next^[n] ⟨F0, hF0⟩
  have hseq : ∀ n, next (seq n) = seq (n + 1) := fun n ↦
    (Function.iterate_succ_apply' next n _).symm
  let C : Set (Set X) := ⋃ n, ⋃ α ∈ {α : κ.ord.ToType | IsMin α}, (seq n).val α
  have key : ∀ α n, ∀ b ∈ (seq n).val α, ∃ c ∈ C, c ⊆ closure b := by
    intro α
    induction α using WellFoundedLT.induction with
    | _ α IHα =>
      intro n b hb
      by_cases hmin : IsMin α
      · exact ⟨b, mem_iUnion.2 ⟨n, mem_biUnion hmin hb⟩, subset_closure⟩
      by_cases hlim : IsSuccLimit α
      · obtain ⟨β, hβ, hbβ⟩ := mem_iUnion₂.1 ((seq n).property.cont α hlim hb)
        exact IHα β hβ n b hbβ
      · obtain ⟨β, hβα⟩ :=
          not_isSuccPrelimit_iff.1 ((not_isSuccLimit_iff.1 hlim).resolve_left hmin)
        obtain ⟨b', hb', hb'b⟩ := hnext (seq n) β b (hβα.succ_eq ▸ hb)
        obtain ⟨c, hc, hcb'⟩ := IHα β hβα.lt (n + 1) b' (hseq n ▸ hb')
        exact ⟨c, hc, hcb'.trans (by simpa using closure_mono hb'b)⟩
  refine ⟨C, ?_, ?_, ?_⟩
  · exact iUnion_subset fun n ↦ iUnion₂_subset fun α _ ↦ (seq n).property.subset α
  · have hn : ∀ n, #(⋃ α ∈ {α : κ.ord.ToType | IsMin α}, (seq n).val α) ≤ ν := by
      intro n
      refine (mk_biUnion_le _ _).trans ?_
      have h1 : #{α : κ.ord.ToType | IsMin α} ≤ 1 :=
        mk_le_one_iff_set_subsingleton.2 fun a ha b hb ↦
          (le_total a b).elim (fun h ↦ le_antisymm h (hb h)) fun h ↦ le_antisymm (ha h) h
      have h2 : (⨆ α : {α : κ.ord.ToType | IsMin α}, #((seq n).val α.val)) ≤ ν := by
        refine ciSup_le' fun α ↦ ((seq n).property.card α).trans ?_
        simp [α.property.Iio_eq]
      calc _ ≤ 1 * ν := mul_le_mul' h1 h2
        _ = ν := one_mul ν
    have := mk_iUnion_le_lift (fun n : ℕ ↦ ⋃ α ∈ {α : κ.ord.ToType | IsMin α}, (seq n).val α)
    simp only [lift_uzero, mk_nat, lift_aleph0] at this
    exact this.trans ((mul_le_mul' le_rfl (ciSup_le' hn)).trans
      (mul_le_max_of_aleph0_le_right hν |>.trans (max_le hν le_rfl)))
  · intro b hb
    obtain ⟨β, hβ⟩ := e.surjective ⟨b, hb⟩
    exact key (succ β) 0 b ⟨β, lt_succ β, by simp [hβ]⟩

/-! ### The compression lemma -/

/-- **Compression lemma** (Juhász–Shelah). If `ℵ₀ ≤ ν` and, for every regular `κ` with
`ν < κ ≤ μ`, the index set of every `κ`-sequence of nonempty open sets is small, then every
family of at most `μ` nonempty open sets is weakly refined by at most `ν` nonempty open sets. -/
theorem exists_weakRefines_of_compressionHyp {ν μ : Cardinal.{u}} (hν : ℵ₀ ≤ ν)
    (H : CompressionHyp X ν μ) (B : Set (Set X)) (hB : B ⊆ openNonempty X) (hBμ : #B ≤ μ) :
    ∃ C ⊆ openNonempty X, #C ≤ ν ∧ WeakRefines C B := by
  suffices h : ∀ κ : Cardinal.{u}, κ ≤ μ → ∀ B ⊆ openNonempty X, #B = κ →
      ∃ C ⊆ openNonempty X, #C ≤ ν ∧ WeakRefines C B from h _ hBμ B hB rfl
  intro κ
  induction κ using WellFoundedLT.induction with
  | _ κ IHκ =>
    intro hκμ B hB hBκ
    have IH : ∀ B ⊆ openNonempty X, #B < κ →
        ∃ C ⊆ openNonempty X, #C ≤ ν ∧ WeakRefines C B := fun B' hB' hB'κ ↦
      IHκ _ hB'κ (hB'κ.le.trans hκμ) B' hB' rfl
    rcases le_or_gt κ ν with hκν | hνκ
    · exact ⟨B, hB, hBκ ▸ hκν, WeakRefines.refl B⟩
    by_cases hreg : κ.IsRegular
    · exact regular_step hν hνκ hreg (H κ hreg hνκ hκμ) IH B hB hBκ
    · exact singular_step hν hνκ hreg IH B hB hBκ

/-- In a regular space, a weak refiner of a `π`-base by nonempty open sets is a `π`-base. -/
theorem IsPiBase.of_weakRefines [RegularSpace X] {P C : Set (Set X)} (hP : IsPiBase P)
    (hC : C ⊆ openNonempty X) (hCP : WeakRefines C P) : IsPiBase C := by
  refine ⟨hC, fun V hV ⟨x, hx⟩ ↦ ?_⟩
  obtain ⟨t, ht, htc, htV⟩ := exists_mem_nhds_isClosed_subset (hV.mem_nhds hx)
  obtain ⟨U, hU, hUt⟩ := hP.2 (interior t) isOpen_interior ⟨x, mem_interior_iff_mem_nhds.2 ht⟩
  obtain ⟨c, hc, hcU⟩ := hCP U hU
  refine ⟨c, hc, hcU.trans ((closure_mono hUt).trans ?_)⟩
  exact (closure_minimal interior_subset htc).trans htV

/-- In a regular space all of whose `π`-bases have more than `ν ≥ ℵ₀` members, some regular
`κ > ν`, at most the size of a given `π`-base `P`, carries a sequence of nonempty open sets whose
index set is not small. -/
theorem exists_not_isSmall_of_lt [RegularSpace X] {ν : Cardinal.{u}} (hν : ℵ₀ ≤ ν)
    {P : Set (Set X)} (hP : IsPiBase P) (hmin : ∀ Q : Set (Set X), IsPiBase Q → ν < #Q) :
    ∃ κ : Cardinal.{u}, κ.IsRegular ∧ ν < κ ∧ κ ≤ #P ∧ ∃ p : κ.ord.ToType → Set X,
      (∀ α, p α ∈ openNonempty X) ∧ ¬ IsSmall κ p univ := by
  by_contra h
  push Not at h
  have H : CompressionHyp X ν #P := fun κ hκ hνκ hκP p hp ↦ h κ hκ hνκ hκP p hp
  obtain ⟨C, hCR, hCν, hCP⟩ := exists_weakRefines_of_compressionHyp hν H P hP.1 le_rfl
  exact (hmin C (hP.of_weakRefines hCR hCP)).not_ge hCν

end TopologyByExample.OpenProblems.Solutions.TbeOp4715

end
end _Consolidated_009

-- Source: TbeOp5064/Criteria.lean
section _Consolidated_010

/-!
# Compact frontier neighborhoods and countable dense homogeneity

A regular, locally connected space with a basis of open sets of compact frontier has continuous
joint inverse evaluation for its compact-open homeomorphism group. The compact frontier of a
small source neighborhood constrains which side of its image contains a connected target
neighborhood.

This file was written by Codex (OpenAI's AI model) working under the direction of Lucas Wiman.
-/

@[expose] public section

open Set Filter Topology

namespace TopologyByExample.OpenProblems.Solutions.TbeOp5064

variable {X : Type*} [TopologicalSpace X]

private theorem continuous_inverse_eval [RegularSpace X] [LocallyConnectedSpace X]
    (hBasis : ∀ x : X, ∀ U : Set X, IsOpen U → x ∈ U →
      ∃ V, IsOpen V ∧ x ∈ V ∧ V ⊆ U ∧ IsCompact (frontier V)) :
    let : TopologicalSpace (X ≃ₜ X) := compactOpenHomeoTopology X
    Continuous (fun p : (X ≃ₜ X) × X ↦ p.1.symm p.2) := by
  let : TopologicalSpace (X ≃ₜ X) := compactOpenHomeoTopology X
  refine continuous_def.mpr fun U hU ↦ isOpen_iff_mem_nhds.mpr fun ⟨f, x⟩ hx ↦ ?_
  obtain ⟨V, hV, hxV, hVU, hK⟩ := hBasis (f.symm x) U hU hx
  have hfx : x ∈ f '' V := ⟨f.symm x, hxV, f.apply_symm_apply x⟩
  have hfo := f.isOpenMap V hV
  obtain ⟨V', hV', hcV'⟩ := (hasBasis_opens_closure x).mem_iff.mp (hfo.mem_nhds hfx)
  obtain ⟨W, ⟨hW, hxW, hWcon⟩, hWV'⟩ :=
    (LocallyConnectedSpace.open_connected_basis x).mem_iff.mp (hV'.2.mem_nhds hV'.1)
  have hcW : closure W ⊆ f '' V := (closure_mono hWV').trans hcV'
  have htest : MapsTo f (frontier V) (closure W)ᶜ := by
    intro y hy hfy
    obtain ⟨z, hz, he⟩ := hcW hfy
    exact hy.2 (hV.interior_eq.symm ▸ f.injective he ▸ hz)
  let F := Homeomorph.toContinuousMap ⁻¹'
    {g : C(X, X) | MapsTo g (frontier V) (closure W)ᶜ}
  let E := Homeomorph.toContinuousMap ⁻¹' {g : C(X, X) | MapsTo g {f.symm x} W}
  have hF : IsOpen F := (ContinuousMap.isOpen_setOfPred_mapsTo hK
    isClosed_closure.isOpen_compl).preimage continuous_induced_dom
  have hE : IsOpen E := (ContinuousMap.isOpen_setOfPred_mapsTo isCompact_singleton hW).preimage
    continuous_induced_dom
  have hfE : f ∈ E := by simpa [E, MapsTo] using hxW
  refine mem_nhds_iff.mpr ⟨(F ∩ E) ×ˢ W, ?_, (hF.inter hE).prod hW, ⟨⟨htest, hfE⟩, hxW⟩⟩
  intro ⟨g, y⟩ hy
  have hL : MapsTo g (frontier V) (closure W)ᶜ := hy.1.1
  have hR : MapsTo g {f.symm x} W := hy.1.2
  have hclosure : closure (g '' V) ∩ W ⊆ g '' V := by
    rintro z ⟨hzc, hzW⟩
    by_contra hzn
    have hzI : z ∉ interior (g '' V) := fun hi ↦ hzn (interior_subset hi)
    have hzF : z ∈ g '' frontier V := (g.image_frontier V).symm ▸ ⟨hzc, hzI⟩
    obtain ⟨w, hw, rfl⟩ := hzF
    exact hL hw (subset_closure hzW)
  have hsub : W ⊆ g '' V := hWcon.isPreconnected.subset_of_closure_inter_subset
    (g.isOpenMap V hV) ⟨g (f.symm x), hR (mem_singleton _), mem_image_of_mem _ hxV⟩ hclosure
  obtain ⟨z, hz, he⟩ := hsub hy.2
  change g z = y at he
  change g.symm y ∈ U
  rw [← he, g.symm_apply_apply]
  exact hVU hz

/-- In a regular, locally connected space with a basis of open sets of compact frontier, the
compact-open topology on its homeomorphism group makes composition and inversion continuous. -/
theorem compactOpenHomeoGroup_of_compact_frontier_basis [RegularSpace X]
    [LocallyConnectedSpace X]
    (hBasis : ∀ x : X, ∀ U : Set X, IsOpen U → x ∈ U →
      ∃ V, IsOpen V ∧ x ∈ V ∧ V ⊆ U ∧ IsCompact (frontier V)) :
    CompactOpenHomeoGroup X := by
  let : TopologicalSpace (X ≃ₜ X) := compactOpenHomeoTopology X
  have h := continuous_inverse_eval hBasis
  have hinv : Continuous (fun f : X ≃ₜ X ↦ f.symm) := by
    rw [continuous_induced_rng]
    exact ContinuousMap.continuous_of_continuous_uncurry _ h
  have he : Continuous (fun p : (X ≃ₜ X) × X ↦ p.1 p.2) := by
    simpa only [Function.comp_def, Homeomorph.symm_symm] using h.comp
      ((hinv.comp continuous_fst).prodMk (continuous_snd (X := X ≃ₜ X) (Y := X)))
  refine ⟨?_, hinv⟩
  rw [continuous_induced_rng]
  apply ContinuousMap.continuous_of_continuous_uncurry
  change Continuous (fun p : ((X ≃ₜ X) × (X ≃ₜ X)) × X ↦ p.1.2 (p.1.1 p.2))
  exact he.comp ((continuous_snd.comp continuous_fst).prodMk
    (he.comp ((continuous_fst.comp continuous_fst).prodMk continuous_snd)))

private theorem exists_dense_countable_gdelta [Nonempty X] [SecondCountableTopology X]
    [T1Space X] [PerfectlyNormalSpace X] (F : ℕ → Set X) (hc : ∀ n, IsClosed (F n))
    (hn : ∀ n, IsNowhereDense (F n)) (hcover : (⋃ n, F n) = univ) :
    ∃ D : Set X, D.Countable ∧ Dense D ∧ IsGδ D := by
  classical
  let B := TopologicalSpace.countableBasis X
  have hB := TopologicalSpace.isBasis_countableBasis X
  let x : X := Classical.choice ‹Nonempty X›
  obtain ⟨V, hVB, _, _⟩ := hB.exists_subset_of_mem_open (mem_univ x) isOpen_univ
  obtain ⟨b, hb⟩ := (TopologicalSpace.countable_countableBasis X).exists_eq_range ⟨V, hVB⟩
  have hbB (n : ℕ) : b n ∈ B := by
    change b n ∈ TopologicalSpace.countableBasis X
    rw [hb]
    exact mem_range_self n
  have hchoose (n : ℕ) : ∃ x ∈ b n, ∀ i ≤ n, x ∉ F i := by
    let s : Set X := ⋃ j : Fin (n + 1), F j
    have hsc : IsClosed s := isClosed_iUnion_of_finite (fun j ↦ hc j)
    have hsn : IsNowhereDense s := .iUnion (fun j ↦ hn j)
    have hsd := (isClosed_isNowhereDense_iff_compl.mp ⟨hsc, hsn⟩).2
    obtain ⟨z, hz⟩ := TopologicalSpace.nonempty_of_mem_countableBasis (hbB n)
    obtain ⟨y, hyS, hyB⟩ := hsd.inter_nhds_nonempty
      ((TopologicalSpace.isOpen_of_mem_countableBasis (hbB n)).mem_nhds hz)
    refine ⟨y, hyB, fun i hi hfi ↦ hyS ?_⟩
    exact mem_iUnion.mpr ⟨⟨i, Nat.lt_succ_of_le hi⟩, hfi⟩
  choose p hp havoid using hchoose
  refine ⟨range p, countable_range _, hB.dense_iff.mpr fun U hU _ ↦ ?_, ?_⟩
  · obtain ⟨n, rfl⟩ := show U ∈ range b from hb ▸ hU
    exact ⟨p n, hp n, mem_range_self _⟩
  · let E (n : ℕ) : Set X := F n ∩ p '' Iio n
    have hE (n : ℕ) : IsClosed (E n) :=
      ((finite_Iio n).image p |>.inter_of_right (F n)).isClosed
    have heq : range p = ⋂ n, ((F n)ᶜ ∪ E n) := by
      ext y
      constructor
      · rintro ⟨k, rfl⟩
        refine mem_iInter.mpr fun n ↦ ?_
        rcases lt_or_ge k n with hkn | hnk
        · by_cases hf : p k ∈ F n
          · exact Or.inr ⟨hf, mem_image_of_mem p hkn⟩
          · exact Or.inl hf
        · exact Or.inl (havoid k n hnk)
      · intro hy
        have hyF : y ∈ ⋃ n, F n := hcover ▸ mem_univ _
        obtain ⟨n, hn⟩ := mem_iUnion.mp hyF
        rcases mem_iInter.mp hy n with h | h
        · exact (h hn).elim
        · exact (image_subset_range p _) h.2
    rw [heq]
    exact .iInter fun n ↦ (hc n).isOpen_compl.isGδ.union
      ((hE n).isGδ)

private theorem not_gdelta_of_countable_dense_real {D : Set ℝ} (hc : D.Countable)
    (hd : Dense D) : ¬IsGδ D := by
  intro hg
  have heq : D ⊆ ⋃ x ∈ D, ({x} : Set ℝ) := by simp
  have hn := hg.dense_biUnion_interior_of_closed hd hc (fun x _ ↦ isClosed_singleton) heq
  have hz := hn (0 : ℝ)
  simp [interior_singleton] at hz

/-- A second-countable, perfectly normal space covered by countably many closed nowhere dense
sets cannot be countable dense homogeneous if it contains a continuously embedded real line. -/
theorem not_cdh_of_closed_nowhereDense_cover [SecondCountableTopology X] [T1Space X]
    [PerfectlyNormalSpace X] (F : ℕ → Set X) (hc : ∀ n, IsClosed (F n))
    (hn : ∀ n, IsNowhereDense (F n)) (hcover : (⋃ n, F n) = univ)
    (e : ℝ → X) (he : Continuous e) (hei : Function.Injective e) :
    ¬CountableDenseHomogeneousSpace X := by
  have : Nonempty X := ⟨e 0⟩
  obtain ⟨D, hDc, hDd, hDg⟩ := exists_dense_countable_gdelta F hc hn hcover
  let E := D ∪ range (fun q : ℚ ↦ e q)
  have hEc : E.Countable := hDc.union (countable_range _)
  have hEd : Dense E := hDd.mono subset_union_left
  have hpre : Dense (e ⁻¹' E) := Rat.denseRange_cast.mono fun x hx ↦ by
    obtain ⟨q, rfl⟩ := hx
    exact Or.inr (mem_range_self q)
  intro h
  obtain ⟨f, hf⟩ := h.out D E hDc hDd hEc hEd
  have hEg : IsGδ E := by
    rw [← hf, ← f.preimage_symm]
    exact hDg.preimage f.symm.continuous
  exact not_gdelta_of_countable_dense_real (hEc.preimage hei) hpre (hEg.preimage he)

end TopologyByExample.OpenProblems.Solutions.TbeOp5064

end
end _Consolidated_010

-- Source: TbeOp5064/Motions.lean
section _Consolidated_011

/-!
# Countable families of supported homeomorphisms

In a second-countable strongly locally homogeneous space, countably many supported motions
suffice to bring specified points into matching small source and target neighborhoods.
The family can be used to choose motions that preserve a subspace defined by saturation.

This file was written by Codex (OpenAI's AI model) working under the direction of Lucas Wiman.
-/

@[expose] public section

open Set Topology TopologicalSpace

namespace TopologyByExample.OpenProblems.Solutions.TbeOp5064

variable {X : Type*} [TopologicalSpace X]

private theorem exists_countable_motions_for [SecondCountableTopology X] {B : Set (Set X)}
    (hB : IsTopologicalBasis B) {U L M : Set X}
    (hmove : ∀ a ∈ U, ∀ b ∈ U, ∃ f : X ≃ₜ X, f a = b ∧ ∀ z ∉ U, f z = z)
    (hLU : L ⊆ U) (hMU : M ⊆ U) (hL : IsOpen L) (hM : IsOpen M) :
    ∃ S : Set (X ≃ₜ X), S.Countable ∧
      ∀ a ∈ L, ∀ b ∈ M, ∃ f ∈ S, ∃ V ∈ B, f a ∈ V ∧ b ∈ V ∧
        V ⊆ M ∧ f ⁻¹' V ⊆ L ∧ ∀ z ∉ U, f z = z := by
  let A : Set ((X ≃ₜ X) × Set X) :=
    {p | p.2 ∈ B ∧ p.2 ⊆ M ∧ p.1 ⁻¹' p.2 ⊆ L ∧ ∀ z ∉ U, p.1 z = z}
  let W : (X ≃ₜ X) × Set X → Set (X × X) := fun p ↦ (p.1 ⁻¹' p.2) ×ˢ p.2
  have hWo : ∀ p ∈ A, IsOpen (W p) := fun p hp ↦
    ((hB.isOpen hp.1).preimage p.1.continuous).prod (hB.isOpen hp.1)
  have hcover : L ×ˢ M ⊆ ⋃ p ∈ A, W p := by
    rintro ⟨a, b⟩ ⟨ha, hb⟩
    obtain ⟨f, hf, hfix⟩ := hmove a (hLU ha) b (hMU hb)
    have hb' : b ∈ M ∩ f '' L := ⟨hb, ⟨a, ha, hf⟩⟩
    obtain ⟨V, hVB, hbV, hV⟩ :=
      hB.exists_subset_of_mem_open hb' (hM.inter (f.isOpenMap L hL))
    have hpre : f ⁻¹' V ⊆ L := fun z hz ↦ by
      obtain ⟨z', hz', he⟩ := (hV hz).2
      exact f.injective he ▸ hz'
    exact mem_iUnion₂.mpr ⟨(f, V), ⟨hVB, fun _ hz ↦ (hV hz).1, hpre, hfix⟩, hf ▸ hbV, hbV⟩
  obtain ⟨S, hSA, hSc, hS⟩ :=
    (HereditarilyLindelofSpace.isLindelof (L ×ˢ M)).elim_countable_subcover_image hWo hcover
  refine ⟨Prod.fst '' S, hSc.image _, fun a ha b hb ↦ ?_⟩
  obtain ⟨⟨f, V⟩, hp, hfa, hbV⟩ := mem_iUnion₂.mp (hS (show (a, b) ∈ L ×ˢ M from ⟨ha, hb⟩))
  obtain ⟨hVB, hVM, hfVL, hfix⟩ := hSA hp
  exact ⟨f, ⟨(f, V), hp, rfl⟩, V, hVB, hfa, hbV, hVM, hfVL, hfix⟩

/-- A second-countable strongly locally homogeneous space has a countable family of
homeomorphisms that can take points into compatible small neighborhoods within a prescribed
basis neighborhood, while fixing its complement. -/
theorem exists_countable_supported_motions [SecondCountableTopology X]
    [StronglyLocallyHomogeneousSpace X] :
    ∃ (B : Set (Set X)) (S : Set (X ≃ₜ X)), IsTopologicalBasis B ∧ S.Countable ∧
      ∀ U ∈ B, ∀ L ∈ B, ∀ M ∈ B, L ⊆ U → M ⊆ U →
        ∀ a ∈ L, ∀ b ∈ M, ∃ f ∈ S, ∃ V ∈ B, f a ∈ V ∧ b ∈ V ∧
          V ⊆ M ∧ f ⁻¹' V ⊆ L ∧ ∀ z ∉ U, f z = z := by
  classical
  let T : Set (Set X) := {U | IsOpen U ∧
    ∀ a ∈ U, ∀ b ∈ U, ∃ f : X ≃ₜ X, f a = b ∧ ∀ z ∉ U, f z = z}
  have hT : IsTopologicalBasis T := by
    refine isTopologicalBasis_of_isOpen_of_nhds (fun U hU ↦ hU.1) ?_
    intro a W ha hW
    obtain ⟨U, hU, haU, hUW, hmove⟩ := StronglyLocallyHomogeneousSpace.out a W hW ha
    exact ⟨U, ⟨hU, hmove⟩, haU, hUW⟩
  obtain ⟨B, hBT, hBc, hB⟩ := hT.exists_countable
  let : Countable B := hBc.to_subtype
  let I := {p : B × B × B // (p.2.1 : Set X) ⊆ p.1 ∧ (p.2.2 : Set X) ⊆ p.1}
  have hCount : ∀ i : I, ∃ S : Set (X ≃ₜ X), S.Countable ∧
      ∀ a ∈ (i.val.2.1 : Set X), ∀ b ∈ (i.val.2.2 : Set X),
        ∃ f ∈ S, ∃ V ∈ B, f a ∈ V ∧ b ∈ V ∧ V ⊆ i.val.2.2 ∧
          f ⁻¹' V ⊆ i.val.2.1 ∧ ∀ z ∉ (i.val.1 : Set X), f z = z :=
    fun i ↦ exists_countable_motions_for hB (hBT i.val.1.property).2
      i.property.1 i.property.2 (hB.isOpen i.val.2.1.property) (hB.isOpen i.val.2.2.property)
  choose S hS hprop using hCount
  refine ⟨B, ⋃ i, S i, hB, countable_iUnion hS, fun U hU L hL M hM hLU hMU a ha b hb ↦ ?_⟩
  let i : I := ⟨(⟨U, hU⟩, ⟨L, hL⟩, ⟨M, hM⟩), hLU, hMU⟩
  obtain ⟨f, hf, V, hV, hfa, hbV, hVM, hpre, hfix⟩ := hprop i a ha b hb
  exact ⟨f, mem_iUnion.mpr ⟨i, hf⟩, V, hV, hfa, hbV, hVM, hpre, hfix⟩

end TopologyByExample.OpenProblems.Solutions.TbeOp5064

end
end _Consolidated_011

-- Source: TbeOp5269/Scale.lean
section _Consolidated_012

/-!
# A scale for a ray compactification

The functions indexed by the first uncountable ordinal stay an unbounded distance
below the identity function and are eventually separated by at least two. The
available room allows disjoint unit transitions within growing intervals of a ray.

This file was written by Codex (OpenAI's AI model) working under the direction of Lucas Wiman.
-/

public noncomputable section

open Set Filter Topology

namespace TopologyByExample.RayCompactification

private abbrev BelowIdentity := {f : ℕ → ℕ // ∀ k, ∀ᶠ n in atTop, f n + k ≤ n}

private def zeroBelowIdentity : BelowIdentity :=
  ⟨fun _ ↦ 0, fun k ↦ by simpa using eventually_ge_atTop k⟩

private def shiftedMax (f : ℕ → BelowIdentity) (n : ℕ) : ℕ :=
  (Finset.range (n + 1)).sup fun i ↦ min ((f i).val n + 2) (n - i)

private theorem shiftedMax_add_le (f : ℕ → BelowIdentity) (k : ℕ) :
    ∀ᶠ n in atTop, shiftedMax f n + k ≤ n := by
  have he (i : ℕ) := (f i).property (2 + k)
  have hfin : ∀ᶠ n in atTop, ∀ i ∈ Finset.range k, (f i).val n + (2 + k) ≤ n :=
    (Filter.eventually_all_finset (Finset.range k)).2 fun i _ ↦ he i
  filter_upwards [hfin, eventually_ge_atTop k] with n hn hkn
  have hs : shiftedMax f n ≤ n - k := by
    apply Finset.sup_le
    intro i _
    by_cases hi : i < k
    · exact min_le_of_left_le (by have := hn i (Finset.mem_range.2 hi); omega)
    · exact min_le_of_right_le (Nat.sub_le_sub_left (Nat.le_of_not_gt hi) n)
  omega

private theorem le_shiftedMax (f : ℕ → BelowIdentity) (i : ℕ) :
    ∀ᶠ n in atTop, (f i).val n + 2 ≤ shiftedMax f n := by
  filter_upwards [(f i).property (2 + i), eventually_ge_atTop i] with n hn hi
  have hs := Finset.le_sup (f := fun j ↦ min ((f j).val n + 2) (n - j))
    (Finset.mem_range.2 (Nat.lt_succ_of_le hi))
  rwa [min_eq_left (by omega)] at hs

private def scaleStep (a : OmegaOne) (prev : ∀ b : OmegaOne, b < a → BelowIdentity) :
    BelowIdentity := by
  classical
  exact if h : (Iio a).Nonempty then
    let f := fun n ↦ prev (OmegaOne.enumIio a n) (OmegaOne.enumIio_lt h n)
    ⟨shiftedMax f, shiftedMax_add_le f⟩
  else zeroBelowIdentity

private def fullScale (a : OmegaOne) : BelowIdentity :=
  wellFounded_lt.fix scaleStep a

/-- A family of eventually separated integer thresholds below the identity. -/
def rampThreshold (a : OmegaOne) (n : ℕ) : ℕ := (fullScale a).val n

/-- The thresholds eventually leave any fixed amount of room below the identity. -/
theorem rampThreshold_add_le (a : OmegaOne) (k : ℕ) :
    ∀ᶠ n in atTop, rampThreshold a n + k ≤ n :=
  (fullScale a).property k

/-- Two thresholds, in index order, are eventually separated by at least two. -/
theorem rampThreshold_separated {a b : OmegaOne} (h : a < b) :
    ∀ᶠ n in atTop, rampThreshold a n + 2 ≤ rampThreshold b n := by
  have hb : (Iio b).Nonempty := ⟨a, h⟩
  obtain ⟨i, hi⟩ := OmegaOne.exists_enumIio_eq h
  have hrec : fullScale b = scaleStep b (fun c _ ↦ fullScale c) :=
    wellFounded_lt.fix_eq scaleStep b
  unfold rampThreshold
  rw [hrec, scaleStep, dite_eq_left hb]
  simpa only [hi] using le_shiftedMax (fun j ↦ fullScale (OmegaOne.enumIio b j)) i

private theorem separatedNhds_of_subset_open_core {X : Type*} [TopologicalSpace X]
    {W A B : Set X} (hW : IsOpen W) [NormalSpace W] (hA : IsClosed A)
    (hB : IsClosed B) (hd : Disjoint A B) (hAW : A ⊆ W)
    {U : Set X} (hU : IsOpen U) (hAU : A ⊆ U) (hUW : closure U ⊆ W) :
    SeparatedNhds A B := by
  let f : W → X := Subtype.val
  have hf : IsOpenEmbedding f := hW.isOpenEmbedding_subtypeVal
  obtain ⟨V, V', hV, hV', hAV, hBV', hdV⟩ := normal_separation
    (hA.preimage hf.continuous) (hB.preimage hf.continuous) (hd.preimage f)
  let P := U ∩ f '' V
  have hP : IsOpen P := hU.inter (hf.isOpenMap _ hV)
  have hAP : A ⊆ P := fun x hx ↦ ⟨hAU hx, ⟨⟨x, hAW hx⟩, hAV hx, rfl⟩⟩
  have hdPB : Disjoint (closure P) B := by
    rw [Set.disjoint_left]
    intro x hxP hxB
    have hxW := hUW (closure_mono inter_subset_left hxP)
    let w : W := ⟨x, hxW⟩
    have hw : w ∈ closure V := by
      rw [hf.isInducing.closure_eq_preimage_closure_image V]
      exact closure_mono inter_subset_right hxP
    exact Set.disjoint_left.1 (hdV.closure_left hV') hw (hBV' hxB)
  exact ⟨P, (closure P)ᶜ, hP, isClosed_closure.isOpen_compl, hAP,
    hdPB.symm.subset_compl_right, disjoint_compl_right_iff_subset.2 subset_closure⟩

/-- A regular space with a normal open subspace is normal if closed sets in that subspace
can be shrunk inside it, and at least one of any two disjoint closed sets meets its
complement in a subset of a compact neighbourhood. -/
theorem normalSpace_of_open_core {X : Type*} [TopologicalSpace X] [RegularSpace X]
    {W : Set X} (hW : IsOpen W) [NormalSpace W]
    (hshrink : ∀ A : Set X, IsClosed A → A ⊆ W →
      ∃ U : Set X, IsOpen U ∧ A ⊆ U ∧ closure U ⊆ W)
    (hbounded : ∀ A B : Set X, IsClosed A → IsClosed B → Disjoint A B →
      ∃ K : Set X, IsClosed K ∧ IsCompact K ∧
        (A \ W ⊆ interior K ∨ B \ W ⊆ interior K)) :
    NormalSpace X where
  normal A B hA hB hd := by
    obtain ⟨K, hK, hKc, hbound⟩ := hbounded A B hA hB hd
    have hsep {A B : Set X} (hA : IsClosed A) (hB : IsClosed B)
        (hd : Disjoint A B) (hbound : A \ W ⊆ interior K) : SeparatedNhds A B := by
      have hA' : IsClosed (A \ interior K) := hA.sdiff isOpen_interior
      have hAW : A \ interior K ⊆ W := by
        intro x hx
        by_contra h
        exact hx.2 (hbound ⟨hx.1, h⟩)
      obtain ⟨U, hU, hAU, hUW⟩ := hshrink _ hA' hAW
      have hSep₁ := SeparatedNhds.of_isCompact_isClosed
        (hKc.of_isClosed_subset (hA.inter hK) inter_subset_right) hB
        (hd.mono_left inter_subset_left)
      have hSep₂ := separatedNhds_of_subset_open_core hW hA' hB
        (hd.mono_left sdiff_subset) hAW hU hAU hUW
      refine (hSep₁.union_left hSep₂).mono ?_ Subset.rfl
      intro x hx
      by_cases hxK : x ∈ K
      · exact Or.inl ⟨hx, hxK⟩
      · exact Or.inr ⟨hx, fun hi ↦ hxK (interior_subset hi)⟩
    exact hbound.elim (hsep hA hB hd) (fun h ↦ (hsep hB hA hd.symm h).symm)

end TopologyByExample.RayCompactification

end
end _Consolidated_012

-- Source: VaughanCharges/Basic.lean
section _Consolidated_013

/-!
# Probability charges on the clopen sets of Vaughan's space

The space consists of finitely additive probability charges carried by some
compact clopen initial part of Vaughan's space. Each such supporting condition
defines a compact face, and their increasing union is convex.

This file was written by Codex (OpenAI's AI model) working under the direction
of Lucas Wiman (lucaswiman).
-/

@[expose] public noncomputable section

open Set Topology TopologicalSpace

namespace TopologyByExample.VaughanCharges

/-- The product of real coordinate spaces indexed by clopen sets. -/
abbrev Cube := Clopens VaughanSpace → ℝ

/-- A probability charge on the clopen algebra. -/
def IsProbability (f : Cube) : Prop :=
  (∀ A, f A ∈ Icc 0 1) ∧ f ⊤ = 1 ∧
    ∀ ⦃A B : Clopens VaughanSpace⦄, Disjoint A B → f (A ⊔ B) = f A + f B

/-- The compact clopen initial part of Vaughan's space through rank `α`. -/
def cut (α : OmegaOne) : Clopens VaughanSpace :=
  ⟨{x | VaughanSpace.rank x ≤ α},
    (VaughanSpace.isCompact_setOf_rank_le α).isClosed, VaughanSpace.isOpen_setOf_rank_le α⟩

@[simp] theorem mem_cut (α : OmegaOne) (x : VaughanSpace) :
    x ∈ cut α ↔ VaughanSpace.rank x ≤ α := Iff.rfl

/-- The cuts are increasing with rank. -/
theorem cut_mono : Monotone cut :=
  fun α β h x hx ↦ (mem_cut β x).2 (((mem_cut α x).1 hx).trans h)

/-- Every cut is compact. -/
theorem isCompact_cut (α : OmegaOne) : IsCompact (cut α : Set VaughanSpace) :=
  VaughanSpace.isCompact_setOf_rank_le α

/-- Probability charges carried by a single cut. -/
def Face (α : OmegaOne) : Set Cube := {f | IsProbability f ∧ f (cut α) = 1}

/-- The union of all the compact faces. -/
def carrier : Set Cube := ⋃ α : OmegaOne, Face α

/-- The space of probability charges carried by a bounded initial part. -/
abbrev Space := carrier

/-- Every charge in the space satisfies the probability axioms. -/
theorem probability (f : Space) : IsProbability f.val :=
  (mem_iUnion.mp f.property).choose_spec.1

/-- Every charge in the space gives full mass to some cut. -/
theorem exists_cut_mass_one (f : Space) : ∃ α, f.val (cut α) = 1 :=
  ⟨_, (mem_iUnion.mp f.property).choose_spec.2⟩

/-- A charge splits into its parts inside and outside any clopen set. -/
theorem IsProbability.split {f : Cube} (hf : IsProbability f) (A C : Clopens VaughanSpace) :
    f A = f (A ⊓ C) + f (A ⊓ Cᶜ) := by
  have hd : Disjoint (A ⊓ C) (A ⊓ Cᶜ) :=
    disjoint_compl_right.mono inf_le_right inf_le_right
  simpa only [← inf_sup_left, sup_compl_eq_top, inf_top_eq] using hf.2.2 hd

/-- Complementary clopen sets have masses summing to one. -/
theorem IsProbability.compl {f : Cube} (hf : IsProbability f) (C : Clopens VaughanSpace) :
    f Cᶜ = 1 - f C := by
  have h := hf.split ⊤ C
  rw [hf.2.1, top_inf_eq, top_inf_eq] at h
  linarith

/-- Every probability charge is monotone on clopen sets. -/
theorem IsProbability.mono {f : Cube} (hf : IsProbability f) : Monotone f := by
  intro A B hAB
  have h := hf.split B A
  rw [inf_eq_right.mpr hAB] at h
  linarith [(hf.1 (B ⊓ Aᶜ)).1]

/-- Restricting a coordinate to a clopen set changes its mass by at most the mass omitted. -/
theorem IsProbability.sub_inf_le {f : Cube} (hf : IsProbability f) (A C : Clopens VaughanSpace) :
    f A - f (A ⊓ C) ≤ 1 - f C := by
  rw [hf.split A C, add_sub_cancel_left, ← hf.compl C]
  exact hf.mono inf_le_right

/-- For a probability charge, restricting to a full-mass clopen set preserves every value. -/
theorem IsProbability.eq_inf_of_mass_one {f : Cube} (hf : IsProbability f)
    (A C : Clopens VaughanSpace) (hC : f C = 1) : f A = f (A ⊓ C) := by
  have h := hf.sub_inf_le A C
  rw [hC, sub_self] at h
  exact le_antisymm (sub_nonpos.mp h) (hf.mono inf_le_left)

/-- A cut of full mass forces all larger cuts to have full mass. -/
theorem face_mono : Monotone Face := by
  intro α β hab f hf
  exact ⟨hf.1, le_antisymm (hf.1.1 _).2 (hf.2 ▸ hf.1.mono (cut_mono hab))⟩

/-- The probability equations and inequalities are closed conditions in the product. -/
theorem isClosed_probability : IsClosed {f : Cube | IsProbability f} := by
  have heq : {f : Cube | IsProbability f} =
      (⋂ A : Clopens VaughanSpace, (fun f : Cube ↦ f A) ⁻¹' Icc 0 1) ∩
        {f : Cube | f ⊤ = 1} ∩
        (⋂ A : Clopens VaughanSpace, ⋂ B : Clopens VaughanSpace, ⋂ _ : Disjoint A B,
          {f : Cube | f (A ⊔ B) = f A + f B}) := by
    ext f
    simp [IsProbability, and_assoc]
  rw [heq]
  exact ((isClosed_iInter fun A ↦ isClosed_Icc.preimage (continuous_apply A)).inter
    (isClosed_eq (continuous_apply ⊤) continuous_const)).inter
    (isClosed_iInter fun A ↦ isClosed_iInter fun B ↦ isClosed_iInter fun _ ↦
      isClosed_eq (continuous_apply (A ⊔ B)) ((continuous_apply A).add (continuous_apply B)))

/-- Each supported face is compact in the product topology. -/
theorem isCompact_face (α : OmegaOne) : IsCompact (Face α) := by
  have hC : IsCompact (Set.pi (univ : Set (Clopens VaughanSpace)) (fun _ ↦ Icc (0 : ℝ) 1)) :=
    isCompact_univ_pi fun _ ↦ isCompact_Icc
  refine hC.of_isClosed_subset (isClosed_probability.inter
    (isClosed_eq (continuous_apply (cut α)) continuous_const)) ?_
  intro f hf
  exact fun A _ ↦ hf.1.1 A

/-- Each supported face is convex. -/
theorem convex_face (α : OmegaOne) : Convex ℝ (Face α) := by
  intro f hf g hg a b ha hb hab
  refine ⟨⟨fun A ↦ ?_, ?_, fun A B hd ↦ ?_⟩, ?_⟩
  · exact convex_Icc 0 1 (hf.1.1 A) (hg.1.1 A) ha hb hab
  · simpa [hf.1.2.1, hg.1.2.1] using hab
  · simp only [Pi.add_apply, Pi.smul_apply, smul_eq_mul, hf.1.2.2 hd, hg.1.2.2 hd]
    ring
  · simpa [hf.2, hg.2] using hab

/-- The increasing union of the supported faces is convex. -/
theorem convex_carrier : Convex ℝ carrier := by
  intro f hf g hg a b ha hb hab
  obtain ⟨α, hf⟩ := mem_iUnion.mp hf
  obtain ⟨β, hg⟩ := mem_iUnion.mp hg
  exact mem_iUnion.mpr ⟨max α β,
    convex_face _ (face_mono (le_max_left _ _) hf) (face_mono (le_max_right _ _) hg) ha hb hab⟩

instance : LocallyPathConnectedSpace Space := convex_carrier.locallyPathConnectedSpace

end TopologyByExample.VaughanCharges

end
end _Consolidated_013

-- Source: Wallace/ConeSpec.lean
section _Consolidated_014

/-!
# Group topologies with ordered ultrafilter limits

Let `I` be a linearly ordered set and `G = I →₀ ℤ` the free abelian group on `I`, with basis
vectors `e_i = Finsupp.single i 1`. An *ordered limit topology* on `G` is a Hausdorff group
topology with two properties:

* every injective sequence `s` has a subsequence `s ∘ φ` converging along a free ultrafilter to
  a basis vector `e_i` whose index lies strictly above every coordinate occurring in `s`;
* every convergent sequence is eventually constant.

Fraga and Rodrigues construct such a topology in ZFC on the free abelian group of rank `𝔠`, with `I`
the initial ordinal of `𝔠` (arXiv:2608.17317, preprint, Sections 5 and 8: the enumeration `(s_α)`,
the coordinates `ι(α)` above the supports of `s_α`, and the limits `p_α-lim h_α = e_ι(α)`). The
first property implies the conclusion of Banakh and Ravsky's Lemma 3.21 (arXiv:1003.5343), from
which their Example 3.22 builds a countably compact paratopological group that is not a topological
group. This file only records the interface; the construction is connected to it elsewhere in this
directory.

This file was written by Claude (Anthropic's AI model) working under the direction of
Lucas Wiman (lucaswiman).
-/

@[expose] public section

open Filter Topology

namespace TopologyByExample.Wallace

/-- A Hausdorff group topology on `I →₀ ℤ` in which every injective sequence has a subsequence
converging along a free ultrafilter to a basis vector lying above all coordinates of the
sequence, and in which every convergent sequence is eventually constant. -/
structure OrderedLimitTopology (I : Type) [LinearOrder I] where
  /-- The topology. -/
  topology : TopologicalSpace (I →₀ ℤ)
  /-- It is a group topology. -/
  isTopologicalAddGroup : @IsTopologicalAddGroup (I →₀ ℤ) topology _
  /-- It is Hausdorff. -/
  t2Space : @T2Space (I →₀ ℤ) topology
  /-- Ordered free-ultrafilter limits of subsequences of injective sequences. -/
  limit : ∀ s : ℕ → I →₀ ℤ, Function.Injective s →
    ∃ (φ : ℕ → ℕ) (p : Ultrafilter ℕ) (i : I),
      StrictMono φ ∧ (p : Filter ℕ) ≤ cofinite ∧
        Tendsto (s ∘ φ) p (@nhds (I →₀ ℤ) topology (Finsupp.single i 1)) ∧
        ∀ n, ∀ j ∈ (s n).support, j < i
  /-- Every convergent sequence is eventually constant. -/
  eventually_eq : ∀ (s : ℕ → I →₀ ℤ) (x : I →₀ ℤ),
    Tendsto s atTop (@nhds (I →₀ ℤ) topology x) → ∀ᶠ n in atTop, s n = x

end TopologyByExample.Wallace

end
end _Consolidated_014

-- Source: RealImage.lean
section _Consolidated_015

/-!
# A nonmetrizable continuous image of the real line in a countably tight compactum

Take the cone on the one-point compactification of the rational sequence space. This is
path connected, separable, compact Hausdorff and countably tight, and fails first countability.
A real curve can visit a countable dense set together with a point of uncountable character.
Its image cannot be first countable there. In a regular space, closures of neighborhoods
from a dense subspace give a neighborhood basis at each of its points.

The rational sequence space is Example 65 in Steen and Seebach. We use the project’s existing
verified results about its compactification and the uniform cone.

This file was written by Codex (OpenAI's AI model) working under the direction of Evgenii Pavlov.
-/

@[expose] public section

open Set Filter Topology TopologicalSpace
open TopologyByExample.CompactHausdorff

namespace TopologyByExample.OpenProblems.Solutions.RealImage

private theorem bad_curve {K : Type} [TopologicalSpace K] [RegularSpace K] [Nonempty K]
    [SeparableSpace K] (h : ¬ FirstCountableTopology K)
    (visit : ∀ s : ℕ → K, ∃ f : ℝ → K, Continuous f ∧ ∀ n : ℕ, f n = s n) :
    ∃ f : ℝ → K, Continuous f ∧ ¬ MetrizableSpace (range f) := by
  obtain ⟨p, hp⟩ : ∃ p : K, ¬ (𝓝 p).IsCountablyGenerated := by
    by_contra! hall
    exact h ⟨hall⟩
  obtain ⟨s, hs⟩ := exists_dense_seq K
  let u : ℕ → K := fun n ↦ Nat.casesOn n p s
  obtain ⟨f, hf, hu⟩ := visit u
  refine ⟨f, hf, fun hmet ↦ ?_⟩
  have hd : Dense (range f) := hs.mono (by rintro _ ⟨n, rfl⟩; exact ⟨_, hu (n+1)⟩)
  let q : range f := ⟨p, _, hu 0⟩
  obtain ⟨B, hB⟩ := (𝓝 q).exists_antitone_basis
  exact hp (hB.toHasBasis.hasBasis_of_isDenseInducing hd.isDenseInducing_val).isCountablyGenerated

private abbrev L := OnePoint RationalSequence
private abbrev K := UniformCone L

/-- The cone admits a continuous real curve whose image is not metrizable. -/
theorem exists_counterexample :
    ∃ (Y : Type) (_ : TopologicalSpace Y) (f : ℝ → Y),
      CompactSpace Y ∧ T2Space Y ∧ CountablyTightSpace Y ∧ Continuous f ∧
      ¬ MetrizableSpace (range f) := by
  have hcomp : CompactSpace K := UniformCone.compactSpace_iff.mpr inferInstance
  have hsep : SeparableSpace K := UniformCone.separableSpace_iff.mpr inferInstance
  have hct : CountablyTightSpace K :=
    uniformCone_countablyTight_iff.mpr rationalSequenceCompactification_countablyTight
  have hn : ¬ FirstCountableTopology K := fun h ↦
    RationalSequence.not_firstCountableTopology_onePoint (uniformCone_firstCountable_iff.mp h)
  obtain ⟨f, hf, hbad⟩ := bad_curve hn ContinuousVisit.exists_continuous_interpolant
  exact ⟨K, inferInstance, f, hcomp, inferInstance, hct, hf, hbad⟩

end TopologyByExample.OpenProblems.Solutions.RealImage

end
end _Consolidated_015

-- Source: FilippovPlane/Local.lean
section _Consolidated_016

/-!
# Local connectedness and separability of the resolved plane

Angular sectors form a neighborhood basis. When the angular set is an arc,
the preimage of the punctured sector is preconnected and its closure contains
the relevant arc of the center fiber. One lift of each point of a countable
dense set in the plane is dense in the resolution.

This file was written by Codex (OpenAI's AI model) working under the direction
of Lucas Wiman (lucaswiman).
-/

@[expose] public noncomputable section

open Filter Set Topology TopologicalSpace

namespace TopologyByExample.FilippovPlane

open FilippovDiskConstructions (S1 exists_open_pathConnected_arc isOpen_planeSector
    norm_mul_unitDir oneS1 planeSector planeSector_inter_ball_nonempty unitDir_add_smul_pos)

/-- The angular neighborhood above the ball of radius `r` about `a`. -/
def sectorNbhd (a : ℂ) (A : Set S1) (r : ℝ) : Set Space :=
  {p | projection p ∈ Metric.ball a r ∧ direction a p ∈ A}

private theorem isOpen_sectorNbhd (a : ℂ) {A : Set S1} (hA : IsOpen A) (r : ℝ) :
    IsOpen (sectorNbhd a A r) :=
  (Metric.isOpen_ball.preimage continuous_projection).inter
    (hA.preimage (continuous_direction a))

private theorem mem_sectorNbhd_of_mem_planeSector {a : ℂ} {A : Set S1} {r : ℝ}
    {p : Space} (hp : projection p ∈ planeSector a A r) : p ∈ sectorNbhd a A r := by
  obtain ⟨hb, hn, hA⟩ := hp
  exact ⟨hb, (direction_eq_unitDir p a hn).symm ▸ hA⟩

/-- Every open neighborhood contains a sector neighborhood about the given point. -/
theorem exists_sectorNbhd_subset {p : Space} {U : Set Space} (hU : IsOpen U) (hp : p ∈ U) :
    ∃ (A : Set S1) (r : ℝ), IsOpen A ∧ direction (projection p) p ∈ A ∧ 0 < r ∧
      sectorNbhd (projection p) A r ⊆ U := by
  classical
  obtain ⟨U', hU', rfl⟩ := isOpen_induced_iff.mp hU
  obtain ⟨V₁, V₂, hV₁, hV₂, hp₁, hp₂, hVsub⟩ :=
    isOpen_prod_iff.mp hU' p.val.1 p.val.2 hp
  obtain ⟨I, T, hT, hTsub⟩ := isOpen_pi_iff.mp hV₂ p.val.2 hp₂
  let a := projection p
  let A : Set S1 := if a ∈ I then T a else univ
  have hA : IsOpen A := by
    by_cases ha : a ∈ I
    · simpa [A, ha] using (hT a ha).1
    · simp [A, ha]
  have hpA : direction a p ∈ A := by
    by_cases ha : a ∈ I
    · simpa [A, ha, direction] using (hT a ha).2
    · simp [A, ha]
  let W : Set ℂ := V₁ ∩ ⋂ b ∈ I.erase a, planeSector b (T b) (dist a b + 1)
  have hWo : IsOpen W := hV₁.inter <| isOpen_biInter_finset fun b hb ↦
    isOpen_planeSector _ (hT b (Finset.mem_of_mem_erase hb)).1 _
  have haW : a ∈ W := by
    refine ⟨hp₁, mem_iInter₂.mpr fun b hb ↦ ?_⟩
    have hb' := Finset.mem_erase.mp hb
    refine ⟨Metric.mem_ball.mpr (lt_add_of_pos_right _ zero_lt_one), Ne.symm hb'.1, ?_⟩
    rw [← direction_eq_unitDir p b (Ne.symm hb'.1)]
    exact (hT b hb'.2).2
  obtain ⟨r, hr, hrW⟩ := Metric.isOpen_iff.mp hWo a haW
  refine ⟨A, r, hA, hpA, hr, fun q hq ↦ ?_⟩
  have hqW : projection q ∈ W := hrW hq.1
  apply hVsub (mk_mem_prod hqW.1 (hTsub ?_))
  intro b hb
  by_cases hba : b = a
  · subst b
    have hqA : direction a q ∈ A := hq.2
    simpa [A, show a ∈ I from hb, direction] using hqA
  · have hqSec := mem_iInter₂.mp hqW.2 b (Finset.mem_erase.mpr ⟨hba, hb⟩)
    obtain ⟨_, hn, hqT⟩ := hqSec
    change direction b q ∈ T b
    exact (direction_eq_unitDir q b hn).symm ▸ hqT

private theorem planeSector_eq_image (a : ℂ) (A : Set S1) (r : ℝ) :
    planeSector a A r =
      (fun p : ℝ × S1 ↦ a + (p.1 : ℂ) * (p.2 : ℂ)) '' (Ioo 0 r ×ˢ A) := by
  ext q
  constructor
  · rintro ⟨hq, hqa, hqA⟩
    refine ⟨(‖q - a‖, FilippovDiskConstructions.unitDir a q hqa), ⟨⟨?_, ?_⟩, hqA⟩, ?_⟩
    · exact norm_pos_iff.mpr (sub_ne_zero.mpr hqa)
    · simpa only [dist_eq_norm] using Metric.mem_ball.mp hq
    · change a + (‖q - a‖ : ℂ) * _ = q
      rw [norm_mul_unitDir]
      ring
  · rintro ⟨⟨t, u⟩, ⟨⟨ht₀, htᵣ⟩, hu⟩, rfl⟩
    obtain ⟨hne, hdir⟩ := unitDir_add_smul_pos a u ht₀
    refine ⟨?_, hne, hdir.symm ▸ hu⟩
    have hnorm : ‖(u : ℂ)‖ = 1 := by simp
    rw [Metric.mem_ball, dist_eq_norm,
      show a + (t : ℂ) * (u : ℂ) - a = (t : ℂ) * (u : ℂ) by ring,
      norm_mul, Complex.norm_real, Real.norm_of_nonneg ht₀.le, hnorm, mul_one]
    exact htᵣ

private theorem isPreconnected_planeSector (a : ℂ) {A : Set S1}
    (hA : IsPreconnected A) (r : ℝ) : IsPreconnected (planeSector a A r) := by
  rw [planeSector_eq_image]
  refine (isPreconnected_Ioo.prod hA).image _ ?_
  exact (continuous_const.add ((Complex.continuous_ofReal.comp continuous_fst).mul
    (continuous_subtypeVal.comp continuous_snd))).continuousOn

private theorem sectorNbhd_subset_closure (a : ℂ) {A : Set S1} {r : ℝ} (hr : 0 < r) :
    sectorNbhd a A r ⊆ closure (projection ⁻¹' planeSector a A r) := by
  intro p hp
  by_cases hpa : projection p = a
  · rw [mem_closure_iff]
    intro W hWo hpW
    obtain ⟨V, s, _, hpV, hs, hVsub⟩ := exists_sectorNbhd_subset hWo hpW
    rw [hpa] at hpV hVsub
    have hAV : (A ∩ V).Nonempty := ⟨direction a p, hp.2, hpV⟩
    obtain ⟨q, hq, _⟩ := planeSector_inter_ball_nonempty hAV (lt_min hr hs)
      (Metric.mem_ball_self zero_lt_one : a ∈ Metric.ball a 1)
    obtain ⟨hqBall, hqne, hqAng⟩ := hq
    let x := lift q oneS1
    have hxA : projection x ∈ planeSector a A r :=
      ⟨Metric.ball_subset_ball (min_le_left _ _) hqBall, hqne, hqAng.1⟩
    have hxV : projection x ∈ planeSector a V s :=
      ⟨Metric.ball_subset_ball (min_le_right _ _) hqBall, hqne, hqAng.2⟩
    exact ⟨x, hVsub (mem_sectorNbhd_of_mem_planeSector hxV), hxA⟩
  · apply subset_closure
    exact ⟨hp.1, hpa, direction_eq_unitDir p a hpa ▸ hp.2⟩

private theorem isPreconnected_sectorNbhd (a : ℂ) {A : Set S1}
    (hA : IsPreconnected A) {r : ℝ} (hr : 0 < r) :
    IsPreconnected (sectorNbhd a A r) :=
  (isPreconnected_preimage_projection (isPreconnected_planeSector a hA r)).subset_closure
    (fun _ h ↦ mem_sectorNbhd_of_mem_planeSector h) (sectorNbhd_subset_closure a hr)

instance : LocallyConnectedSpace Space := by
  apply locallyConnectedSpace_iff_connected_subsets.mpr
  intro p U hpU
  obtain ⟨W, hWU, hWo, hpW⟩ := mem_nhds_iff.mp hpU
  obtain ⟨A, r, hA, hpA, hr, hAW⟩ := exists_sectorNbhd_subset hWo hpW
  obtain ⟨V, hV, hpV, hVA, hVp⟩ := exists_open_pathConnected_arc hA hpA
  have hpV' : p ∈ sectorNbhd (projection p) V r := ⟨Metric.mem_ball_self hr, hpV⟩
  exact ⟨_, (isOpen_sectorNbhd _ hV _).mem_nhds hpV',
    isPreconnected_sectorNbhd _ hVp.isConnected.isPreconnected hr,
    fun q hq ↦ hWU (hAW ⟨hq.1, hVA hq.2⟩)⟩

instance : SeparableSpace Space := by
  obtain ⟨D, hDc, hDd⟩ := exists_countable_dense ℂ
  let f (a : ℂ) := lift a oneS1
  refine ⟨⟨f '' D, hDc.image f, dense_iff_inter_open.mpr ?_⟩⟩
  intro U hU ⟨p, hp⟩
  obtain ⟨A, r, hA, hpA, hr, hAU⟩ := exists_sectorNbhd_subset hU hp
  have hne : (planeSector (projection p) A r).Nonempty :=
    (planeSector_inter_ball_nonempty ⟨_, hpA⟩ hr
      (Metric.mem_ball_self zero_lt_one : projection p ∈ Metric.ball (projection p) 1)).mono
      inter_subset_left
  obtain ⟨a, haS, haD⟩ := hDd.inter_open_nonempty _ (isOpen_planeSector _ hA _) hne
  exact ⟨f a, hAU (mem_sectorNbhd_of_mem_planeSector (by simpa [f] using haS)),
    mem_image_of_mem f haD⟩

end TopologyByExample.FilippovPlane

end
end _Consolidated_016

-- Source: IngramWordThree.lean
section _Consolidated_017

/-!
# Ingram's four-leg graph-word has no combinatorial triod cover

We prove the case n = 3 of Lemma 7.4 in Hoehn and Maldonado-Garcia,
*Combinatorial n-od covers of graphs* (arXiv:2506.11979). Each source leg is an
eight-edge walk from their common branch vertex. Its placement marks restrict which positions
can collide, and the four legs have distinct radial marks at the three internal even positions.

The distance to the target hub changes by one along an edge. When the image of the common source
vertex is farther than nine edges from the hub, shifting all four walks inward preserves
adjacency and collisions. It therefore suffices to enumerate a finite collection of walks.
The enumeration discards walks as soon as they identify differently colored positions.
Lean's kernel checks that none of the remaining quadruples meets the radial inequality.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver,
who reviews it and is responsible for it.
-/

@[expose] public section
open Function

namespace TopologyByExample.OpenProblems.Solutions.IngramStar.WordThree
/-- Vertices of the subdivided target triod. -/
abbrev V := Vertex 3

/-- The four numbered branch markings, with 4 representing the intermediate origin mark. -/
def color (p : ℕ) := if p % 2 = 1 then 4 else p / 2 % 4

private def neighbors : V → List V
  | none => [some (0, 0), some (1, 0), some (2, 0)]
  | some (i, 0) => [none, some (i, 1)]
  | some (i, j + 1) => [some (i, j), some (i, j + 2)]

private lemma mem_neighbors {v w : V} (h : Adj v w) : w ∈ neighbors v := by
  cases v with
  | none =>
    obtain _ | ⟨i, j⟩ := w
    · exact False.elim h
    change j = 0 at h
    subst j
    fin_cases i <;> decide
  | some v =>
    obtain ⟨i, k⟩ := v
    cases w with
    | none =>
      change k = 0 at h
      subst k
      simp [neighbors]
    | some w =>
      obtain ⟨j, l⟩ := w
      obtain ⟨rfl, hh⟩ := h
      cases k <;> simp [neighbors] <;> omega

private def extend (p : List V) : List (List V) :=
  ((neighbors (p.getLastD none)).filter fun w ↦
    (List.range p.length).all fun j ↦ decide (p[j]! ≠ w ∨ color j = color p.length)).map
    fun w ↦ p ++ [w]

private def walks (r : V) : ℕ → List (List V)
  | 0 => [[r]]
  | k + 1 => (walks r k).flatMap extend

private def word (f : ℕ → V) (k : ℕ) := (List.range (k + 1)).map f

private theorem word_mem (f : ℕ → V) {k : ℕ} (hk : k ≤ 8)
    (hadj : ∀ k < 8, Adj (f k) (f (k + 1)))
    (hci : ∀ i ≤ 8, ∀ j ≤ 8, f i = f j → color i = color j) :
    word f k ∈ walks (f 0) k := by
  induction k with
  | zero => simp [word, walks]
  | succ k ih =>
    have hk' : k < 8 := by omega
    apply List.mem_flatMap.2 ⟨_, ih (by omega), ?_⟩
    apply List.mem_map.2 ⟨f (k + 1), ?_, ?_⟩
    · apply List.mem_filter.2
      constructor
      · have hlast : (word f k).getLastD none = f k := by
          simp [word, List.range_succ]
        rw [hlast]
        exact mem_neighbors (hadj _ hk')
      · simp only [List.all_eq_true, List.mem_range, decide_eq_true_eq]
        intro i hi
        have hplen : (word f k).length = k + 1 := by simp [word]
        rw [hplen] at hi ⊢
        have hh : (word f k)[i]! = f i := by simp [word, hi]
        exact or_iff_not_imp_left.2 fun h ↦ hci i (by omega) _ (by omega) (by simpa [hh] using h)
    · simp [word, List.range_succ]

/-- The color collision and radial ordering implications restricted to two legs, with the
first leg carrying the greater radial marks. -/
private def compatible (a b : List V) : Bool :=
  ((List.range 9).all fun i ↦ (List.range 9).all fun j ↦
    decide (a[i]! ≠ b[j]! ∨ color i = color j)) &&
  ([2, 4, 6].all fun p ↦ decide
    (a[p]! ≠ b[p]! ∨ b[p]! = none ∨ b[p - 1]! = b[p + 1]!))

private def obstructed (r : V) : Bool :=
  let ws := walks r 8
  ws.all fun a ↦ ws.all fun b ↦ !compatible a b ||
    ws.all fun c ↦ !(compatible a c && compatible b c) ||
    ws.all fun d ↦ !(compatible a d && compatible b d && compatible c d)

set_option maxRecDepth 100000 in
set_option maxHeartbeats 2000000 in
-- The kernel checks all walks of length eight starting at the finitely many normalized roots.
private theorem computed :
    (obstructed none = true) ∧ ∀ (i : Fin 3) (k : Fin 9), obstructed (some (i, k.val)) = true := by
  decide +kernel


private def depth : V → ℕ
  | none => 0
  | some (_, k) => k + 1

private def shift (t : ℕ) : V → V
  | none => none
  | some (i, k) => some (i, k - t)

private def safe (t : ℕ) (v : V) := t = 0 ∨ t < depth v

private lemma depth_step {v w : V} (h : Adj v w) : depth v ≤ depth w + 1 := by
  cases v with
  | none => simp [depth]
  | some v =>
    obtain ⟨i, k⟩ := v
    cases w with
    | none => simpa [Adj, depth] using h
    | some w =>
      obtain ⟨j, l⟩ := w
      obtain ⟨_, hh⟩ := h
      simp only [depth]
      omega

private theorem shift_adj {t : ℕ} {v w : V} (h : Adj v w) (hv : safe t v) (hw : safe t w) :
    Adj (shift t v) (shift t w) := by
  cases v with
  | none =>
    obtain _ | ⟨i, k⟩ := w
    · exact h
    · change k = 0 at h
      simp [shift, h, Adj]
  | some v =>
    obtain ⟨i, k⟩ := v
    cases w with
    | none =>
      change k = 0 at h
      simp [shift, h, Adj]
    | some w =>
      obtain ⟨j, l⟩ := w
      obtain ⟨rfl, hh⟩ := h
      simp only [safe, depth] at hv hw
      change i = i ∧ (_ = _ ∨ _ = _)
      exact ⟨rfl, by omega⟩

private theorem shift_inj {t : ℕ} {v w : V} (hv : safe t v) (hw : safe t w) :
    shift t v = shift t w → v = w := by
  cases v with
  | none => cases w <;> simp [shift]
  | some v =>
    obtain ⟨i, k⟩ := v
    cases w with
    | none => simp [shift]
    | some w =>
      obtain ⟨j, l⟩ := w
      simp only [shift, Option.some.injEq, Prod.mk.injEq, and_imp]
      simp only [safe, depth] at hv hw
      exact fun h₁ h₂ ↦ ⟨h₁, by omega⟩

private theorem computed_shift (v : V) : obstructed (shift (depth v - 9) v) = true := by
  obtain _ | ⟨i, k⟩ := v
  · exact computed.1
  · exact computed.2 i ⟨k - (k + 1 - 9), by omega⟩

/-- At an internal even vertex the radial marks decrease as the leg index increases. If
the higher and lower marks collide away from the hub, the walk of the lower mark must turn. -/
def TurnsAtCollisions (f : Fin 4 → ℕ → V) : Prop :=
  ∀ i j, i < j → ∀ p ∈ [2, 4, 6], f i p ≠ f j p ∨ f j p = none ∨ f j (p - 1) = f j (p + 1)

/-- A common starting vertex and four walks cannot realize Ingram's eight - edge word in a
triod while preserving the colors of marked vertices and turning at lower radial collisions. -/
theorem no_four_walks (r : V) (f : Fin 4 → ℕ → V) (hr : ∀ i, f i 0 = r)
    (he : ∀ i k, k < 8 → Adj (f i k) (f i (k + 1)))
    (hc : ∀ i j p q, p ≤ 8 → q ≤ 8 → f i p = f j q → color p = color q)
    (ht : TurnsAtCollisions f) : False := by
  let t := depth r - 9
  let g (i : Fin 4) (k : ℕ) := shift t (f i k)
  have hbound (i : Fin 4) {k : ℕ} (hk : k ≤ 8) : depth r ≤ depth (f i k) + k := by
    induction k with
    | zero => simp [hr]
    | succ k ih =>
      have := ih (by omega)
      have := depth_step (he i k (by omega))
      omega
  have hs (i : Fin 4) {k : ℕ} (hk : k ≤ 8) : safe t (f i k) := by
    have := hbound i hk
    dsimp [safe, t]
    omega
  have hgmem (i : Fin 4) : word (g i) 8 ∈ walks (shift t r) 8 := by
    have := word_mem (g i) (k := 8) le_rfl
      (fun k hk ↦ shift_adj (he i k hk) (hs i (by omega)) (hs i (by omega)))
      (fun p hp q hq heq ↦ hc i i p q hp hq (shift_inj (hs i hp) (hs i hq) heq))
    simpa [g, hr] using this
  have compat {i j : Fin 4} (hij : i < j) : compatible (word (g i) 8) (word (g j) 8) = true := by
    simp only [compatible, Bool.and_eq_true, List.all_eq_true, List.mem_range, decide_eq_true_eq]
    constructor
    · intro p hp q hq
      simpa [word, hp, hq] using (or_iff_not_imp_left.2 fun heq ↦
        hc i j p q (by omega) (by omega)
          (shift_inj (hs i (by omega)) (hs j (by omega)) (not_not.mp heq)) :
          g i p ≠ g j q ∨ color p = color q)
    · intro p hp
      have hp' : p = 2 ∨ p = 4 ∨ p = 6 := by simpa using hp
      have hp₁ : p < 9 := by omega
      have hp₂ : p - 1 < 9 := by omega
      have hp₃ : p + 1 < 9 := by omega
      have ev (F : ℕ → V) {k : ℕ} (hk : k < 9) : (word F 8)[k]! = F k := by
        simp [word, hk]
      rw [ev _ hp₁, ev _ hp₁, ev _ hp₂, ev _ hp₃]
      rcases ht i j hij p hp with h | h | h
      · exact Or.inl (fun heq ↦ h (shift_inj (hs i (by omega)) (hs j (by omega)) heq))
      · exact Or.inr (Or.inl (by simp [g, h, shift]))
      · exact Or.inr (Or.inr (congrArg (shift t) h))
  have hcheck := computed_shift r
  change obstructed (shift t r) = true at hcheck
  simp only [obstructed, List.all_eq_true, Bool.or_eq_true, Bool.not_eq_true']
    at hcheck
  specialize hcheck _ (hgmem 0) _ (hgmem 1)
  rcases hcheck with hh | hh
  · simp [compat (i := 0) (j := 1) (by decide)] at hh
  specialize hh _ (hgmem 2)
  rcases hh with hh | hh
  · simp [compat (i := 0) (j := 2) (by decide), compat (i := 1) (j := 2) (by decide)] at hh
  specialize hh _ (hgmem 3)
  simp [compat (i := 0) (j := 3) (by decide), compat (i := 1) (j := 3) (by decide),
    compat (i := 2) (j := 3) (by decide)] at hh

/-- Marks are the origin or a branch number together with a radial coordinate. -/
abbrev Mark := Option (ℕ × ℝ)

/-- The three conditions on marked graphs of Definition 4.1 of Hoehn and Maldonado-Garcia,
*Combinatorial n - od covers of graphs*. -/
structure CombinatorialCover {α : Type*} (n : ℕ) (edge : α → α → Prop)
    (mark : α → Mark) (δ : ℝ) where
  /-- Assignment of marked vertices to the subdivided target star. -/
  vertex : α → Vertex n
  /-- Each collision preserves the origin or the branch number. -/
  color_eq : ∀ u v, vertex u = vertex v → (mark u).map Prod.fst = (mark v).map Prod.fst
  /-- The assignment respects edges. -/
  adjacent : ∀ u v, edge u v → Adj (vertex u) (vertex v)
  /-- Two different radial marks at a noncentral straight passage differ by less than δ
  when the lower mark lies on the passage. -/
  radial : ∀ x y z v, edge x y → edge y z → x ≠ z →
    v ≠ x → v ≠ y → v ≠ z → vertex x ≠ vertex z → vertex v = vertex y → vertex y ≠ none →
    ∀ b s t, 0 ≤ s → s < t → t ≤ 1 →
      mark y = some (b, s) → mark v = some (b, t) → t - s < δ

/-- The branch vertex and the eight further vertices of each of four source legs. -/
abbrev WordVertex := Option (Fin 4 × Fin 8)

/-- The point at index p of a leg, used at indices 0 through 8. -/
def atLeg (i : Fin 4) (p : ℕ) : WordVertex :=
  if p = 0 then none else some (i, ⟨(p - 1) % 8, by omega⟩)

/-- Positions of vertices in the subdivided source four - od. -/
def sourcePosition : WordVertex → Vertex 4
  | none => none
  | some (i, k) => some (i, k.val)

/-- The edges of the eight-times subdivided four - od. -/
def sourceAdj (u v : WordVertex) : Prop := Adj (sourcePosition u) (sourcePosition v)

/-- The placement from Definition 7.2 for n=3. -/
noncomputable def ingramMark : WordVertex → Mark
  | none => some (0, 1)
  | some (i, k) => if color (k.val + 1) = 4 then none else
      some (color (k.val + 1), if k.val = 7 then 1 else 1 - (i.val : ℝ) / 3)

private theorem edges (i : Fin 4) {p : ℕ} (hp : p < 8) :
    sourceAdj (atLeg i p) (atLeg i (p + 1)) := by
  interval_cases p <;> norm_num [sourceAdj, sourcePosition, atLeg, Adj]

private theorem mark_color (i : Fin 4) {p : ℕ} (hp : p ≤ 8) :
    ((ingramMark (atLeg i p)).map Prod.fst).getD 4 = color p := by
  interval_cases p <;> rfl

private theorem marked_even (i : Fin 4) {p : ℕ} (hp : p ∈ [2, 4, 6]) :
    ingramMark (atLeg i p) = some (color p, 1 - (i.val : ℝ) / 3) := by
  simp only [List.mem_cons, List.not_mem_nil, or_false] at hp
  rcases hp with rfl | rfl | rfl <;> rfl

/-- Ingram's four-leg graph-word has no δ-combinatorial triod cover for δ ≤ 1 / 3
(Hoehn and Maldonado-Garcia, Lemma 7.4 at n = 3). -/
theorem no_triod_cover {δ : ℝ} (hδ : δ ≤ 1 / 3) :
    ¬ Nonempty (CombinatorialCover 3 sourceAdj ingramMark δ) := by
  rintro ⟨F⟩
  let f (i : Fin 4) (p : ℕ) := F.vertex (atLeg i p)
  apply no_four_walks (F.vertex none) f (fun _ ↦ rfl)
    (fun i k hk ↦ F.adjacent _ _ (edges i hk))
  · intro i j p q hp hq heq
    exact (mark_color i hp).symm.trans <|
      (congrArg (fun a : Option ℕ ↦ a.getD 4) (F.color_eq _ _ heq)).trans (mark_color j hq)
  · intro i j hij p hp
    by_contra! hn
    obtain ⟨heq, hhub, hstraight⟩ := hn
    have hp' : p = 2 ∨ p = 4 ∨ p = 6 := by simpa using hp
    have hlt : (i.val : ℝ) + 1 ≤ j.val := by exact_mod_cast (show i.val + 1 ≤ j.val from hij)
    have hle : (j.val : ℝ) ≤ 3 := by exact_mod_cast (show j.val ≤ 3 by omega)
    have h₁ : sourceAdj (atLeg j (p - 1)) (atLeg j p) := by
      have := edges j (p := p - 1) (by omega)
      rwa [show p - 1 + 1 = p by omega] at this
    have h₂ := edges j (p := p) (by omega)
    have hj : (p - 1) ≠ 0 ∧ p ≠ 0 ∧ p + 1 ≠ 0 := by omega
    have hxz : atLeg j (p - 1) ≠ atLeg j (p + 1) := by
      rcases hp' with rfl | rfl | rfl <;> norm_num [atLeg]
    have hdiff {k : ℕ} (hk : k ≠ 0) : atLeg i p ≠ atLeg j k := by
      simp [atLeg, hj.2.1, hk, ne_of_lt hij]
    have hd := F.radial _ _ _ _ h₁ h₂ hxz (hdiff hj.1) (hdiff hj.2.1) (hdiff hj.2.2)
      hstraight heq hhub _ _ _ (by linarith : 0 ≤ 1 - (j.val : ℝ) / 3)
      (by linarith : 1 - (j.val : ℝ) / 3 < 1 - i.val / 3)
      (by linarith [Nat.cast_nonneg (α := ℝ) i.val] : 1 - (i.val : ℝ) / 3 ≤ 1)
      (marked_even j hp) (marked_even i hp)
    linarith
assert_standard_axioms no_triod_cover

end TopologyByExample.OpenProblems.Solutions.IngramStar.WordThree

end
end _Consolidated_017

-- Source: MarkovWitness/Closed.lean
section _Consolidated_018

/-!
# Closure in every Hausdorff group topology

At a point outside the set of basis elements, continuity of multiplication gives a
neighborhood containing at most one basis element per row. A group element encoding
those choices distinguishes them all from the given point by a single continuous
test.

This file was written by Codex (OpenAI) under the direction of Evgenii Pavlov.
-/

@[expose] public section

namespace TopologyByExample.OpenProblems.Solutions.MarkovWitness

open Set Topology Filter

noncomputable section

theorem isClosed_A (t₀ : TopologicalSpace G) (ht : @IsTopologicalGroup G t₀ _)
    (h₂ : @T2Space G t₀) : @IsClosed G t₀ A := by
  let _ := t₀
  classical
  rw [← isOpen_compl_iff, isOpen_iff_mem_nhds]
  intro x hx
  let good : Set (G × G) := {p | p.1 * p.2 ≠ marker * (p.2 * p.1)}
  have hgood : IsOpen good := isOpen_ne_fun (continuous_fst.mul continuous_snd)
    (continuous_const.mul (continuous_snd.mul continuous_fst))
  have hxx : (x, x) ∈ good := by
    intro h
    apply marker_ne
    exact mul_right_cancel (h.symm.trans (one_mul _).symm)
  obtain ⟨u, hu, v, hv, huv⟩ := mem_nhds_prod_iff.mp (hgood.mem_nhds hxx)
  let S : Set G := a '' (↑x.p.1.support : Set I)
  have hS : Sᶜ ∈ 𝓝 x := by
    apply (x.p.1.support.finite_toSet.image a).isClosed.isOpen_compl.mem_nhds
    rintro ⟨i, _, e⟩
    exact hx ⟨i, e⟩
  let U : Set G := (u ∩ v) ∩ Sᶜ
  have hU : U ∈ 𝓝 x := inter_mem (inter_mem hu hv) hS
  have unique_lt {n i j : ℕ} (hi : a (n, i) ∈ U) (hj : a (n, j) ∈ U) : ¬ i < j := by
    intro h
    have hp : (a (n,i),a (n,j)) ∈ good := huv (show (a (n,i),a (n,j)) ∈ u ×ˢ v from ⟨hi.1.1,hj.1.2⟩)
    exact hp (row_pair (n := n) h)
  have unique {n i j : ℕ} (hi : a (n, i) ∈ U) (hj : a (n, j) ∈ U) : i = j :=
    le_antisymm (Nat.le_of_not_gt (unique_lt hj hi)) (Nat.le_of_not_gt (unique_lt hi hj))
  let t : T := fun n =>
    if h : ∃ j, a (n, j) ∈ U then Finsupp.single h.choose 1 else 0
  have hit {n j : ℕ} (h : a (n, j) ∈ U) : t n j = 1 := by
    have he : ∃ k, a (n, k) ∈ U := ⟨j, h⟩
    simp [t, he, unique he.choose_spec h]
  have miss (i : I) (hi : i ∈ x.p.1.support) : t i.1 i.2 = 0 := by
    rcases i with ⟨n, j⟩
    dsimp [t]
    split_ifs with h
    · have hne : j ≠ h.choose := by
        rintro rfl
        exact h.choose_spec.2 ⟨_, hi, rfl⟩
      simp [Finsupp.single_eq_of_ne hne]
    · rfl
  let E : Set G := {y | tester t * y ≠ marker * (y * tester t)}
  have hE : IsOpen E := isOpen_ne_fun (continuous_const.mul continuous_id)
    (continuous_const.mul (continuous_id.mul continuous_const))
  have hEx : x ∈ E := by
    intro h
    have he := (tester_pair t x).mp h
    rw [Finsupp.linearCombination_apply, Finsupp.sum, Finset.sum_eq_zero
      (fun i hi => by rw [miss i hi, smul_zero])] at he
    exact zero_ne_one he
  refine mem_of_superset (inter_mem hU (hE.mem_nhds hEx)) ?_
  rintro _ ⟨hu', he'⟩ ⟨⟨n, j⟩, rfl⟩
  apply he'
  apply (tester_pair _ _).mpr
  simp [a, hit hu']

end
end TopologyByExample.OpenProblems.Solutions.MarkovWitness

end
end _Consolidated_018

-- Source: MarkovWitness/Fresh.lean
section _Consolidated_019

/-!
# Involutions commuting with finitely many prescribed elements

Choose a row outside the vector supports of the given elements. In that row choose a
column outside their finitely many remaining supports. The corresponding involution
commutes with all of them.

This file was written by Codex (OpenAI) under the direction of Evgenii Pavlov.
-/

@[expose] public section

namespace TopologyByExample.OpenProblems.Solutions.MarkovWitness
noncomputable section

/-- The finite set of rows used by the grid vector. -/
def rows (x : G) : Finset ℕ := x.p.1.support.image Prod.fst

theorem coc_a_left_zero (x : G) (i : I) (hr : i.1 ∉ rows x) :
    coc (a i).p x.p = 0 := by
  classical
  simp only [coc, kernel, a, Finsupp.bilinearCombination_apply, Finsupp.linearCombination_single,
    one_smul, Pi.zero_apply, Finsupp.zero_apply]
  rw [Finsupp.linearCombination_apply, Finsupp.sum]
  apply Finset.sum_eq_zero
  intro j hj
  have hne : i.1 ≠ j.1 := fun he => hr (Finset.mem_image.mpr ⟨j, hj, he.symm⟩)
  simp [triangular, hne]

theorem coc_a_right_zero (x : G) (i : I) (hr : i.1 ∉ rows x)
    (ht : i.2 ∉ (x.p.2 i.1).support) : coc x.p (a i).p = 0 := by
  classical
  simp only [coc, kernel, a, Finsupp.bilinearCombination_apply, Finsupp.linearCombination_single,
    one_smul, Pi.add_apply, Finsupp.notMem_support_iff.mp ht, add_zero]
  rw [Finsupp.linearCombination_apply, Finsupp.sum, Finset.sum_apply]
  apply Finset.sum_eq_zero
  intro j hj
  have hne : j.1 ≠ i.1 := fun he => hr (Finset.mem_image.mpr ⟨j, hj, he⟩)
  simp [triangular, hne]

theorem fresh (F : Finset G) : ∃ b ∈ A, b * b = 1 ∧ b ∉ F ∧ ∀ g ∈ F, Commute b g := by
  classical
  obtain ⟨n, hn⟩ := Infinite.exists_notMem_finset (F.biUnion rows)
  obtain ⟨j, hj⟩ := Infinite.exists_notMem_finset (F.biUnion fun g => (g.p.2 n).support)
  have hr : ∀ g ∈ F, n ∉ rows g := fun g hg h => hn (Finset.mem_biUnion.mpr ⟨g, hg, h⟩)
  refine ⟨a (n, j), ⟨(n, j), rfl⟩, a_invol _, ?_, ?_⟩
  · intro h
    apply hr _ h
    simp [rows, a]
  · intro g hg
    have ht : j ∉ (g.p.2 n).support := fun h => hj (Finset.mem_biUnion.mpr ⟨g, hg, h⟩)
    apply G.ext
    · simp [add_comm]
    · rw [mul_z, mul_z, coc_a_left_zero _ _ (hr _ hg), coc_a_right_zero _ _ (hr _ hg) ht]; abel

end
end TopologyByExample.OpenProblems.Solutions.MarkovWitness

end
end _Consolidated_019

-- Source: TbeOp1487/Core.lean
section _Consolidated_020

/-!
# Uniform simultaneous approximation after discarding one frequency

Write `circNorm x` for the distance from a real number `x` to the nearest integer. Let
`c : Fin M → ℝ` be linearly independent over `ℚ`, with `M ≥ 1`.

## Main results

* `exists_kroneckerIndependent_erase`: for every `t ≠ 0` one can discard a single index `j₀`
  so that `1` and the numbers `t * c j`, `j ≠ j₀`, are rationally independent. Indeed the integer
  relations between `1` and the `t * c j` form a group of rank at most one, because two such
  relations can be combined into a relation among the `c j` alone.
* `exists_uniform_bound`: for `ε > 0` and `T > 0` there is a bound `K` such that for all
  `t ∈ [T⁻¹, T]` and `s ∈ [0, T]` some natural number `k ≤ K` and some index `j₀` satisfy
  `circNorm ((k * t - s) * c j) < ε` for every `j ≠ j₀`.

## Proof

The pointwise statement is Kronecker's theorem applied to the family left after discarding
`j₀`. For fixed `k` and `j₀` the condition is a finite conjunction of strict inequalities between
continuous functions of `(t, s)`, so it defines an open set; these open sets cover the compact
box `[T⁻¹, T] × [0, T]`, and the bound `K` is the largest `k` in a finite subcover. No
quantitative form of Kronecker's theorem is needed.

This file is part of our own argument for Open Problem 1.4.4 of Arhangel'skii and Tkachenko
(see `TopologyByExample.OpenProblems.Solutions.TbeOp1487`); it is not taken from a source and is not
claimed as new.

This file was written by Claude (Anthropic's AI model) working under the direction of
Lucas Wiman (lucaswiman).
-/

@[expose] public noncomputable section

open Set Filter Topology

namespace TopologyByExample.OpenProblems.Solutions.TbeOp1487

open TopologyByExample.OpenProblems.Solutions.MooreLSpace

/-- The distance from a real number to the nearest integer, as the norm in `ℝ ⧸ ℤ`. -/
def circNorm (x : ℝ) : ℝ := ‖(x : UnitAddCircle)‖

/-- The distance to the nearest integer is nonnegative. -/
theorem circNorm_nonneg (x : ℝ) : 0 ≤ circNorm x := norm_nonneg _

/-- The distance from `0` to the nearest integer is `0`. -/
theorem circNorm_zero : circNorm 0 = 0 := by simp [circNorm]

/-- The distance to the nearest integer is even. -/
theorem circNorm_neg (x : ℝ) : circNorm (-x) = circNorm x := by
  rw [circNorm, circNorm, AddCircle.coe_neg, norm_neg]

/-- The distance to the nearest integer is subadditive. -/
theorem circNorm_add_le (x y : ℝ) : circNorm (x + y) ≤ circNorm x + circNorm y := by
  rw [circNorm, circNorm, circNorm, AddCircle.coe_add]
  exact norm_add_le _ _

/-- The distance to the nearest integer is at most `1 / 2`. -/
theorem circNorm_le_half (x : ℝ) : circNorm x ≤ 1 / 2 := by
  have := AddCircle.norm_le_half_period (p := (1 : ℝ)) (x := (x : UnitAddCircle)) one_ne_zero
  simpa [circNorm] using this

/-- The distance to the nearest integer is at most the absolute value. -/
theorem circNorm_le_abs (x : ℝ) : circNorm x ≤ |x| := by
  rw [circNorm, UnitAddCircle.norm_eq]
  simpa using round_le x 0

/-- Subadditivity for differences. -/
theorem circNorm_sub_le (x y : ℝ) : circNorm (x - y) ≤ circNorm x + circNorm y := by
  simpa [sub_eq_add_neg, circNorm_neg] using circNorm_add_le x (-y)

/-- The distance to the nearest integer is `1`-Lipschitz. -/
theorem abs_circNorm_sub_circNorm_le (x y : ℝ) : |circNorm x - circNorm y| ≤ |x - y| := by
  rw [abs_sub_le_iff]
  constructor
  · have := circNorm_add_le (x - y) y
    rw [sub_add_cancel] at this
    linarith [circNorm_le_abs (x - y)]
  · have := circNorm_add_le (y - x) x
    rw [sub_add_cancel] at this
    linarith [circNorm_le_abs (y - x), abs_sub_comm x y]

/-- Near `0`, the distance to the nearest integer is the absolute value. -/
theorem circNorm_eq_abs {x : ℝ} (hx : |x| ≤ 1 / 2) : circNorm x = |x| := by
  rw [circNorm, AddCircle.norm_coe_eq_abs_iff (p := (1 : ℝ)) one_ne_zero]
  simpa using hx

/-- The distance to the nearest integer is continuous. -/
theorem continuous_circNorm : Continuous circNorm :=
  continuous_norm.comp (AddCircle.continuous_mk' (1 : ℝ))

/-- Atoms of the form `θ (κ j) + q j`, with `κ` injective, rational `q j`, and `1, θ k`
rationally independent, are rationally independent. -/
theorem linearIndependent_add_rat {M : ℕ} {θ : ℕ → ℝ}
    (hθ : LinearIndependent ℚ (Option.elim' (1 : ℝ) θ)) (κ : Fin M → ℕ)
    (hκ : Function.Injective κ) (q : Fin M → ℚ) :
    LinearIndependent ℚ (fun j ↦ θ (κ j) + q j) := by
  have h := hθ.comp (Option.map κ) (Option.map_injective hκ)
  rw [Fintype.linearIndependent_iff] at h ⊢
  intro g hg j
  have key := h (Option.elim' (∑ i, g i * q i) g) (by
    rw [Fintype.sum_option]
    simp only [Function.comp_apply, Option.map_none, Option.map_some, Option.elim'_none,
      Option.elim'_some, Rat.smul_def] at hg ⊢
    rw [← hg]
    push_cast
    rw [Finset.sum_mul, ← Finset.sum_add_distrib]
    refine Finset.sum_congr rfl fun i _ ↦ ?_
    ring)
  simpa using key (some j)

/-- Rational independence rules out integer relations. -/
theorem eq_zero_of_sum_int_mul_eq_zero {ι : Type*} [Fintype ι] {c : ι → ℝ}
    (hc : LinearIndependent ℚ c) {m : ι → ℤ} (hm : ∑ j, (m j : ℝ) * c j = 0) : m = 0 := by
  rw [Fintype.linearIndependent_iff] at hc
  funext j
  have := hc (fun j ↦ (m j : ℚ)) (by simpa [Rat.smul_def] using hm) j
  simpa using this

section Erase

variable {M : ℕ}

/-- Extend an integer vector on the indices different from `j₀` by zero. -/
def extZero (j₀ : Fin M) (m : {j // j ≠ j₀} → ℤ) (j : Fin M) : ℤ :=
  if h : j ≠ j₀ then m ⟨j, h⟩ else 0

/-- A sum against the extension by zero is the sum over the remaining indices. -/
theorem sum_extZero (j₀ : Fin M) (m : {j // j ≠ j₀} → ℤ) (x : Fin M → ℝ) :
    ∑ j, (extZero j₀ m j : ℝ) * x j = ∑ j : {j // j ≠ j₀}, (m j : ℝ) * x j := by
  rw [← Fintype.sum_subtype_add_sum_subtype (fun j ↦ j ≠ j₀)]
  have h2 : ∑ j : {j // ¬ j ≠ j₀}, (extZero j₀ m j : ℝ) * x j = 0 := by
    refine Finset.sum_eq_zero fun j _ ↦ ?_
    simp [extZero, j.property]
  rw [h2, add_zero]
  refine Finset.sum_congr rfl fun j _ ↦ ?_
  simp [extZero, j.property]

/-- If the extension by zero vanishes, so does the vector. -/
theorem extZero_eq_zero_iff (j₀ : Fin M) (m : {j // j ≠ j₀} → ℤ) :
    extZero j₀ m = 0 → m = 0 := by
  intro h
  funext j
  have := congrFun h j.val
  simpa [extZero, j.property] using this

/-- After discarding one index, `1` and the numbers `t * c j` are rationally independent. -/
theorem exists_kroneckerIndependent_erase {c : Fin M → ℝ} (hc : LinearIndependent ℚ c)
    (hM : 0 < M) {t : ℝ} (ht : t ≠ 0) :
    ∃ j₀ : Fin M, KroneckerIndependent (fun j : {j // j ≠ j₀} ↦ t * c j) := by
  have rel : ∀ m : Fin M → ℤ, ∑ j, (m j : ℝ) * (t * c j) = 0 → m = 0 := by
    intro m hm
    apply eq_zero_of_sum_int_mul_eq_zero hc
    have : t * ∑ j, (m j : ℝ) * c j = 0 := by
      rw [Finset.mul_sum, ← hm]
      exact Finset.sum_congr rfl fun j _ ↦ by ring
    exact (mul_eq_zero.mp this).resolve_left ht
  by_cases hgood : KroneckerIndependent (fun j ↦ t * c j)
  · refine ⟨⟨0, hM⟩, fun m ⟨n, hn⟩ ↦ extZero_eq_zero_iff _ _ (hgood _ ⟨n, ?_⟩)⟩
    rw [sum_extZero]
    exact hn
  · simp only [KroneckerIndependent, not_forall] at hgood
    obtain ⟨k, ⟨n, hn⟩, hk⟩ := hgood
    obtain ⟨j₀, hj₀⟩ := Function.ne_iff.mp hk
    refine ⟨j₀, fun m ⟨n', hn'⟩ ↦ extZero_eq_zero_iff _ _ ?_⟩
    have hn'' : ∑ j, (extZero j₀ m j : ℝ) * (t * c j) = n' := by
      rw [sum_extZero (x := fun j ↦ t * c j)]
      exact hn'
    have hg := rel (fun j ↦ n' * k j - n * extZero j₀ m j) (by
      push_cast
      simp only [sub_mul, Finset.sum_sub_distrib, mul_assoc, ← Finset.mul_sum, hn, hn'']
      ring)
    have h0 : (n' : ℤ) = 0 := by
      have := congrFun hg j₀
      simp only [extZero, ne_eq, not_true_eq_false, dite_false, mul_zero, sub_zero,
        Pi.zero_apply, mul_eq_zero] at this
      exact this.resolve_right hj₀
    subst h0
    exact rel _ (by simpa using hn'')

end Erase

/-- **Uniform approximation.** For rationally independent `c : Fin M → ℝ` with `M ≥ 1`, every
`ε > 0` and `T > 0`, one bound `K` works for all `t ∈ [T⁻¹, T]` and `s ∈ [0, T]`, at the cost
of discarding one index `j₀` (depending on `t` and `s`). -/
theorem exists_uniform_bound {M : ℕ} {c : Fin M → ℝ} (hc : LinearIndependent ℚ c) (hM : 0 < M)
    {ε T : ℝ} (hε : 0 < ε) (hT : 0 < T) :
    ∃ K : ℕ, ∀ t ∈ Icc T⁻¹ T, ∀ s ∈ Icc (0 : ℝ) T, ∃ k ≤ K, ∃ j₀ : Fin M,
      ∀ j, j ≠ j₀ → circNorm ((k * t - s) * c j) < ε := by
  let U : ℕ × Fin M → Set (ℝ × ℝ) := fun p ↦
    {x | ∀ j, j ≠ p.2 → circNorm ((p.1 * x.1 - x.2) * c j) < ε}
  have hU : ∀ p, IsOpen (U p) := by
    intro p
    simp only [U, Set.ofPred_forall]
    refine isOpen_iInter_of_finite fun j ↦ isOpen_iInter_of_finite fun _ ↦ ?_
    exact isOpen_lt (continuous_circNorm.comp (by fun_prop)) continuous_const
  have hcov : Icc T⁻¹ T ×ˢ Icc (0 : ℝ) T ⊆ ⋃ p, U p := by
    rintro ⟨t, s⟩ ⟨ht, -⟩
    have htpos : 0 < t := lt_of_lt_of_le (inv_pos.mpr hT) ht.1
    obtain ⟨j₀, hj₀⟩ := exists_kroneckerIndependent_erase hc hM htpos.ne'
    obtain ⟨m, -, hm⟩ := exists_ge_mem_of_isOpen hj₀
      (Metric.isOpen_ball (x := fun j : {j // j ≠ j₀} ↦ ((s * c j : ℝ) : UnitAddCircle))
        (ε := ε)) (Metric.nonempty_ball.mpr hε) 0
    refine mem_iUnion.mpr ⟨(m, j₀), fun j hj ↦ ?_⟩
    have hi := (dist_pi_lt_iff hε).mp (Metric.mem_ball.mp hm) ⟨j, hj⟩
    rw [dist_eq_norm, ← AddCircle.coe_sub] at hi
    simp only [circNorm]
    convert hi using 3
    ring
  obtain ⟨F, hF⟩ := (isCompact_Icc.prod isCompact_Icc).elim_finite_subcover U hU hcov
  refine ⟨F.sup Prod.fst, fun t ht s hs ↦ ?_⟩
  obtain ⟨p, hpF, hp⟩ := mem_iUnion₂.mp (hF (mk_mem_prod ht hs))
  exact ⟨p.1, Finset.le_sup (f := Prod.fst) hpF, p.2, hp⟩

end TopologyByExample.OpenProblems.Solutions.TbeOp1487

end
end _Consolidated_020

-- Source: TbeOp1978/Setup.lean
section _Consolidated_021

/-!
# Kirchberg's property for `S_∞`: the setup

Two ingredients for the failure of Kirchberg's property in the infinite symmetric group.

* The topology of pointwise convergence on `Equiv.Perm ℕ` has as open sets exactly the sets `S`
  such that every `g ∈ S` has a finite set `F ⊆ ℕ` with every permutation agreeing with `g` on `F`
  in `S` (`isOpen_pointwiseTopology_iff`).
* The group `paritySwapGroup` of permutations of `ℚ` generated by `x ↦ x + 1`, `x ↦ 2x` and the
  swap `2j ↔ 2j + 1` of the integers. It is countable and infinite, and its generators `a`, `b`,
  `c` satisfy `b a b⁻¹ = a²` and `c a² = a² c` but `c a ≠ a c`.

This file was written by Claude (Anthropic's AI model) working under the direction of
Lucas Wiman (lucaswiman).
-/

@[expose] public section

open Set Equiv Topology

namespace TopologyByExample.OpenProblems.Solutions.TbeOp1978

/-! ### The topology of pointwise convergence on `Equiv.Perm ℕ` -/

/-- The open sets of the topology of pointwise convergence on `Equiv.Perm ℕ` are the sets
containing, with each `g`, every permutation agreeing with `g` on some finite set. -/
theorem isOpen_pointwiseTopology_iff (S : Set (Perm ℕ)) :
    IsOpen[Perm.pointwiseTopology ℕ] S ↔
      ∀ g ∈ S, ∃ F : Finset ℕ, ∀ h : Perm ℕ, (∀ n ∈ F, h n = g n) → h ∈ S := by
  let := Perm.pointwiseTopology ℕ
  constructor
  · intro hS
    induction hS with
    | basic s hs =>
      obtain ⟨x, y, rfl⟩ := hs
      intro g hg
      refine ⟨{x}, fun h hh => ?_⟩
      simp only [Finset.mem_singleton, forall_eq] at hh
      simp only [mem_ofPred_eq] at hg ⊢
      rw [hh, hg]
    | univ => exact fun _ _ => ⟨∅, fun _ _ => mem_univ _⟩
    | inter s t _ _ ihs iht =>
      rintro g ⟨hgs, hgt⟩
      obtain ⟨F₁, hF₁⟩ := ihs g hgs
      obtain ⟨F₂, hF₂⟩ := iht g hgt
      refine ⟨F₁ ∪ F₂, fun h hh => ⟨hF₁ h fun n hn => hh n ?_, hF₂ h fun n hn => hh n ?_⟩⟩
      · exact Finset.mem_union_left _ hn
      · exact Finset.mem_union_right _ hn
    | sUnion T _ ih =>
      rintro g ⟨t, htT, hgt⟩
      obtain ⟨F, hF⟩ := ih t htT g hgt
      exact ⟨F, fun h hh => ⟨t, htT, hF h hh⟩⟩
  · intro hS
    refine isOpen_iff_forall_mem_open.2 fun g hg => ?_
    obtain ⟨F, hF⟩ := hS g hg
    refine ⟨{h | ∀ n ∈ F, h n = g n}, fun h hh => hF h hh, ?_, fun n _ => rfl⟩
    have : {h : Perm ℕ | ∀ n ∈ F, h n = g n} = ⋂ n ∈ F, {h : Perm ℕ | h n = g n} := by
      ext h
      simp
    rw [this]
    exact isOpen_biInter_finset fun n _ => Perm.isOpen_pointwiseTopology_setOf_apply_eq n (g n)

/-! ### The group generated by translation, doubling and a parity swap -/

/-- The translation `x ↦ x + 1` of `ℚ`. -/
def shift : Perm ℚ := Equiv.addRight 1

/-- The doubling `x ↦ 2x` of `ℚ`. -/
def double : Perm ℚ := Equiv.mulLeft₀ 2 two_ne_zero

/-- The parity swap on `ℚ`: it exchanges `2j` and `2j + 1` for every integer `j` and fixes every
non-integer. -/
noncomputable def parityFun (x : ℚ) : ℚ :=
  if (⌊x⌋ : ℚ) = x then (if Even ⌊x⌋ then x + 1 else x - 1) else x

/-- The parity swap is an involution. -/
theorem parityFun_involutive : Function.Involutive parityFun := by
  intro x
  by_cases hx : (⌊x⌋ : ℚ) = x
  · by_cases he : Even ⌊x⌋
    · have h1 : ((⌊x + 1⌋ : ℤ) : ℚ) = x + 1 := by
        rw [Int.floor_add_one]; push_cast; rw [hx]
      have h2 : ¬ Even ⌊x + 1⌋ := by
        rw [Int.floor_add_one, Int.even_add_one]; exact not_not.2 he
      simp only [parityFun, hx, he, h1, h2, ↓reduceIte, add_sub_cancel_right]
    · have h1 : ((⌊x - 1⌋ : ℤ) : ℚ) = x - 1 := by
        rw [Int.floor_sub_one]; push_cast; rw [hx]
      have h2 : Even ⌊x - 1⌋ := by
        rw [Int.floor_sub_one, Int.even_sub_one]; exact he
      simp only [parityFun, hx, he, h1, h2, ↓reduceIte, sub_add_cancel]
  · simp only [parityFun, hx, ↓reduceIte]

/-- The parity swap as a permutation of `ℚ`. -/
noncomputable def parity : Perm ℚ := parityFun_involutive.toPerm _

/-- The parity swap commutes with the translation by two. -/
theorem parityFun_add_two (x : ℚ) : parityFun (x + 2) = parityFun x + 2 := by
  have hfl : ⌊x + 2⌋ = ⌊x⌋ + 2 := by exact_mod_cast Int.floor_add_intCast x 2
  have hiff : ((⌊x + 2⌋ : ℤ) : ℚ) = x + 2 ↔ (⌊x⌋ : ℚ) = x := by
    rw [hfl]; push_cast; constructor <;> intro h <;> linarith
  have heven : Even ⌊x + 2⌋ ↔ Even ⌊x⌋ := by
    rw [hfl]; exact Int.even_add.trans (by simp)
  unfold parityFun
  by_cases hx : (⌊x⌋ : ℚ) = x
  · by_cases he : Even ⌊x⌋
    · simp only [hiff.2 hx, hx, heven.2 he, he, ↓reduceIte]; ring
    · simp only [hiff.2 hx, hx, show ¬ Even ⌊x + 2⌋ from fun h => he (heven.1 h), he,
        ↓reduceIte]; ring
  · simp only [show ¬ ((⌊x + 2⌋ : ℤ) : ℚ) = x + 2 from fun h => hx (hiff.1 h), hx, ↓reduceIte]

/-- Doubling conjugates the translation by one to the translation by two. -/
theorem double_mul_shift_mul_double_inv : double * shift * double⁻¹ = shift ^ 2 := by
  ext x
  simp only [double, shift, Perm.coe_mul, Function.comp_apply, pow_two, Equiv.Perm.inv_def,
    Equiv.mulLeft₀_symm_apply, Equiv.mulLeft₀_apply, Equiv.coe_addRight]
  field_simp
  ring

/-- The parity swap commutes with the translation by two. -/
theorem parity_mul_shift_sq : parity * shift ^ 2 = shift ^ 2 * parity := by
  ext x
  simp only [parity, shift, Perm.coe_mul, Function.comp_apply, pow_two,
    Function.Involutive.coe_toPerm, Equiv.coe_addRight, add_assoc, one_add_one_eq_two]
  exact parityFun_add_two x

/-- The parity swap does not commute with the translation by one. -/
theorem parity_mul_shift_ne : parity * shift ≠ shift * parity := by
  intro h
  have h0 := congrArg (fun p : Perm ℚ => p 0) h
  simp only [parity, shift, Perm.coe_mul, Function.comp_apply, Function.Involutive.coe_toPerm,
    Equiv.coe_addRight, zero_add, parityFun] at h0
  norm_num at h0

/-- The three generators `x ↦ x + 1`, `x ↦ 2x` and the parity swap. -/
noncomputable def generators : Fin 3 → Perm ℚ := ![shift, double, parity]

/-- The group of permutations of `ℚ` generated by `x ↦ x + 1`, `x ↦ 2x` and the parity swap. -/
noncomputable def paritySwapGroup : Subgroup (Perm ℚ) := (FreeGroup.lift generators).range

instance : Countable paritySwapGroup := by
  have : Countable (FreeGroup (Fin 3)) := inferInstanceAs <| Countable (Quot _)
  have : (paritySwapGroup : Set (Perm ℚ)).Countable := by
    rw [paritySwapGroup, MonoidHom.coe_range]
    exact countable_range _
  exact this.to_subtype

/-- The generator `x ↦ x + 1` of `paritySwapGroup`. -/
noncomputable def ga : paritySwapGroup := ⟨shift, ⟨FreeGroup.of 0, by simp [generators]⟩⟩

/-- The generator `x ↦ 2x` of `paritySwapGroup`. -/
noncomputable def gb : paritySwapGroup := ⟨double, ⟨FreeGroup.of 1, by simp [generators]⟩⟩

/-- The parity swap, as a generator of `paritySwapGroup`. -/
noncomputable def gc : paritySwapGroup := ⟨parity, ⟨FreeGroup.of 2, by simp [generators]⟩⟩

/-- The `k`-th power of the translation by one sends `0` to `k`. -/
theorem shift_pow_apply_zero (k : ℕ) : (shift ^ k) 0 = k := by
  induction k with
  | zero => simp
  | succ k ih => rw [pow_succ', Perm.coe_mul, Function.comp_apply, ih]; simp [shift]

instance : Infinite paritySwapGroup := by
  refine Infinite.of_injective (fun k : ℕ => ga ^ k) fun k l hkl => ?_
  have := congrArg (fun g : paritySwapGroup => (g : Perm ℚ) 0) hkl
  simpa [ga, shift_pow_apply_zero] using this

/-- The relation `b a b⁻¹ = a²` in `paritySwapGroup`. -/
theorem gb_mul_ga_mul_gb_inv : gb * ga * gb⁻¹ * (ga ^ 2)⁻¹ = 1 := by
  rw [mul_inv_eq_one]
  exact Subtype.ext double_mul_shift_mul_double_inv

/-- The relation `c a² = a² c` in `paritySwapGroup`. -/
theorem gc_mul_ga_sq_mul_gc_inv : gc * ga ^ 2 * gc⁻¹ * (ga ^ 2)⁻¹ = 1 := by
  rw [mul_inv_eq_one, mul_inv_eq_iff_eq_mul]
  exact Subtype.ext parity_mul_shift_sq

/-- The commutator of `c` and `a` in `paritySwapGroup` is nontrivial. -/
theorem gc_mul_ga_mul_gc_inv_ne : gc * ga * gc⁻¹ * ga⁻¹ ≠ 1 := by
  rw [Ne, mul_inv_eq_one, mul_inv_eq_iff_eq_mul]
  exact fun h => parity_mul_shift_ne (congrArg Subtype.val h)

end TopologyByExample.OpenProblems.Solutions.TbeOp1978

end
end _Consolidated_021

-- Source: TbeOp2435/Normal.lean
section _Consolidated_022

/-!
# Closed normal subgroups of an infinite symmetric group

For an infinite type `X`, every normal subgroup `N ≠ ⊥` of `Equiv.Perm X` contains a three-cycle,
and then it meets every basic open set `{n | ∀ x ∈ F, n x = p x}` of the topology of pointwise
convergence. Hence the only closed normal subgroups of `Equiv.Perm X` are `⊥` and `⊤`. These are
standard facts about symmetric groups; the proofs here are our own.

We also record the neighbourhoods and closures in the pointwise topology in terms of finite
sets.

## Main results

* `TbeOp2435.mem_nhds_pointwise_iff`: `U` is a neighbourhood of `g` iff it contains
  `{q | ∀ x ∈ F, q x = g x}` for a finite set `F`.
* `TbeOp2435.mem_closure_pointwise_iff`: `q` lies in the closure of `A` iff `A` meets each
  `{a | ∀ x ∈ F, a x = q x}`.
* `TbeOp2435.exists_swap_mul_swap_mem`: a nontrivial normal subgroup contains a three-cycle.
* `TbeOp2435.normal_eq_bot_or_eq_top`: a closed normal subgroup is `⊥` or `⊤`.

This file was written by Claude (Anthropic's AI model) working under the direction of
Lucas Wiman (lucaswiman).
-/

@[expose] public section

open Set TopologicalSpace Topology

open Equiv Equiv.Perm

namespace TopologyByExample.OpenProblems.Solutions.TbeOp2435

variable {X : Type*}

/-- The basic set of permutations agreeing with `g` on the finite set `F`. -/
def agreeSet (g : Perm X) (F : Finset X) : Set (Perm X) := {q | ∀ x ∈ F, q x = g x}

theorem mem_agreeSet {g q : Perm X} {F : Finset X} : q ∈ agreeSet g F ↔ ∀ x ∈ F, q x = g x :=
  Iff.rfl

theorem self_mem_agreeSet (g : Perm X) (F : Finset X) : g ∈ agreeSet g F := fun _ _ => rfl

theorem isOpen_agreeSet (g : Perm X) (F : Finset X) :
    IsOpen[pointwiseTopology X] (agreeSet g F) := by
  let := pointwiseTopology X
  have : agreeSet g F = ⋂ x ∈ F, {q : Perm X | q x = g x} := by
    ext q
    simp [mem_agreeSet]
  rw [this]
  exact F.finite_toSet.isOpen_biInter fun x _ => isOpen_pointwiseTopology_setOf_apply_eq x (g x)

/-- Neighbourhoods in the pointwise topology. -/
theorem mem_nhds_pointwise_iff {g : Perm X} {U : Set (Perm X)} :
    U ∈ @nhds _ (pointwiseTopology X) g ↔ ∃ F : Finset X, agreeSet g F ⊆ U := by
  let := pointwiseTopology X
  constructor
  · intro hU
    obtain ⟨V, hVU, hV, hgV⟩ := mem_nhds_iff.1 hU
    suffices h : ∀ V : Set (Perm X), GenerateOpen {U | ∃ x y : X, U = {g | g x = y}} V →
        ∀ g ∈ V, ∃ F : Finset X, agreeSet g F ⊆ V by
      obtain ⟨F, hF⟩ := h V hV g hgV
      exact ⟨F, hF.trans hVU⟩
    intro V hV
    induction hV with
    | basic s hs =>
      obtain ⟨x, y, rfl⟩ := hs
      intro g hg
      refine ⟨{x}, fun q hq => ?_⟩
      have := hq x (Finset.mem_singleton_self x)
      simp only [mem_ofPred_eq] at hg ⊢
      rw [this, hg]
    | univ => exact fun g _ => ⟨∅, subset_univ _⟩
    | inter s t _ _ ihs iht =>
      intro g hg
      obtain ⟨F₁, h₁⟩ := ihs g hg.1
      obtain ⟨F₂, h₂⟩ := iht g hg.2
      classical
      refine ⟨F₁ ∪ F₂, fun q hq => ⟨h₁ fun x hx => hq x (Finset.mem_union_left _ hx),
        h₂ fun x hx => hq x (Finset.mem_union_right _ hx)⟩⟩
    | sUnion S _ ih =>
      intro g hg
      obtain ⟨s, hs, hgs⟩ := hg
      obtain ⟨F, hF⟩ := ih s hs g hgs
      exact ⟨F, hF.trans (subset_sUnion_of_mem hs)⟩
  · rintro ⟨F, hF⟩
    exact Filter.mem_of_superset ((isOpen_agreeSet g F).mem_nhds (self_mem_agreeSet g F)) hF

/-- Closures in the pointwise topology. -/
theorem mem_closure_pointwise_iff {q : Perm X} {A : Set (Perm X)} :
    q ∈ @closure _ (pointwiseTopology X) A ↔ ∀ F : Finset X, ∃ a ∈ A, ∀ x ∈ F, a x = q x := by
  let := pointwiseTopology X
  rw [mem_closure_iff_nhds]
  constructor
  · intro h F
    obtain ⟨a, haF, haA⟩ := h _ (mem_nhds_pointwise_iff.2 ⟨F, subset_rfl⟩)
    exact ⟨a, haA, haF⟩
  · intro h U hU
    obtain ⟨F, hF⟩ := mem_nhds_pointwise_iff.1 hU
    obtain ⟨a, haA, ha⟩ := h F
    exact ⟨a, hF ha, haA⟩

section Normal

section Decidable

variable [DecidableEq X]

/-- The permutation identity behind the three-cycle extraction. -/
theorem swap_mul_swap_mul_conj {a b c d e : X} (hab : a ≠ b) (hac : a ≠ c) (had : a ≠ d)
    (hae : a ≠ e) (hbc : b ≠ c) (hbd : b ≠ d) (hbe : b ≠ e) (hcd : c ≠ d) (hce : c ≠ e)
    (hde : d ≠ e) :
    swap b d * swap a c * (swap c e * (swap b d * swap a c) * swap c e) = swap a c * swap a e := by
  have := hab.symm; have := hac.symm; have := had.symm; have := hae.symm; have := hbc.symm
  have := hbd.symm; have := hbe.symm; have := hcd.symm; have := hce.symm; have := hde.symm
  ext x
  simp only [Perm.coe_mul, Function.comp_apply]
  by_cases h1 : x = a
  · subst h1; simp [swap_apply_def, *]
  by_cases h2 : x = b
  · subst h2; simp [swap_apply_def, *]
  by_cases h3 : x = c
  · subst h3; simp [swap_apply_def, *]
  by_cases h4 : x = d
  · subst h4; simp [swap_apply_def, *]
  by_cases h5 : x = e
  · subst h5; simp [swap_apply_def, *]
  simp [swap_apply_of_ne_of_ne, *]

variable [Infinite X]

/-- A normal subgroup `N ≠ ⊥` of `Equiv.Perm X`, for an infinite `X`, contains a three-cycle
`swap a b * swap a c`. -/
theorem exists_swap_mul_swap_mem {N : Subgroup (Perm X)} [hN : N.Normal] (hne : N ≠ ⊥) :
    ∃ a b c : X, a ≠ b ∧ a ≠ c ∧ b ≠ c ∧ swap a b * swap a c ∈ N := by
  obtain ⟨⟨h, hhN⟩, hh1⟩ := Subgroup.ne_bot_iff_exists_ne_one.1 hne
  have hh1' : h ≠ 1 := fun h' => hh1 (Subtype.ext h')
  obtain ⟨a, ha⟩ : ∃ a, h a ≠ a := by
    by_contra! H
    exact hh1' (Equiv.ext H)
  obtain ⟨c, hc⟩ := Infinite.exists_notMem_finset ({a, h a, h⁻¹ a} : Finset X)
  simp only [Finset.mem_insert, Finset.mem_singleton, not_or] at hc
  obtain ⟨hca, hcb, hcb'⟩ := hc
  have hk : swap (h a) (h c) * swap a c ∈ N := by
    rw [swap_apply_apply]
    have := hN.conj_mem _ (N.inv_mem hhN) (swap a c)
    rw [swap_inv] at this
    have := N.mul_mem hhN this
    simpa [mul_assoc] using this
  have hca' : h c ≠ a := fun e => hcb' (by rw [← e]; simp)
  have hcb'' : h c ≠ h a := fun e => hca (h.injective e)
  by_cases hfix : h c = c
  · rw [hfix] at hk
    refine ⟨c, h a, a, hcb, hca, ha, ?_⟩
    rwa [swap_comm c, swap_comm c]
  · obtain ⟨e, he⟩ := Infinite.exists_notMem_finset ({a, h a, c, h c} : Finset X)
    simp only [Finset.mem_insert, Finset.mem_singleton, not_or] at he
    obtain ⟨hea, heb, hec, hed⟩ := he
    have hk' := hN.conj_mem _ hk (swap c e)
    rw [swap_inv] at hk'
    have := N.mul_mem hk hk'
    rw [swap_mul_swap_mul_conj (Ne.symm ha) (Ne.symm hca) (Ne.symm hca') (Ne.symm hea)
      (fun e => hcb e.symm) hcb''.symm (Ne.symm heb) (Ne.symm hfix) (Ne.symm hec)
      (Ne.symm hed)] at this
    exact ⟨a, c, e, Ne.symm hca, Ne.symm hea, Ne.symm hec, this⟩

end Decidable

variable [Infinite X]

/-- A normal subgroup `N ≠ ⊥` of `Equiv.Perm X`, for an infinite `X`, meets every basic open set
of the pointwise topology. -/
theorem exists_mem_agreeSet {N : Subgroup (Perm X)} [hN : N.Normal] (hne : N ≠ ⊥) (p : Perm X)
    (F : Finset X) : ∃ n ∈ N, n ∈ agreeSet p F := by
  classical
  obtain ⟨a, b, c, hab, hac, hbc, habc⟩ := exists_swap_mul_swap_mem hne
  obtain ⟨e₁, he₁⟩ := Infinite.exists_notMem_finset (F ∪ F.image p)
  obtain ⟨e₂, he₂⟩ := Infinite.exists_notMem_finset (F ∪ F.image p ∪ {e₁})
  let S : Finset X := F ∪ F.image p ∪ {a, b, c, e₁, e₂}
  have hSF : ∀ x ∈ F, x ∈ S := fun x hx => by simp [S, hx]
  have hSp : ∀ x ∈ F, p x ∈ S := fun x hx => by simp [S, Finset.mem_image_of_mem p hx]
  have hS : ∀ x ∈ ({a, b, c, e₁, e₂} : Finset X), x ∈ S := fun x hx =>
    Finset.mem_union_right _ hx
  let H : Subgroup (Perm S) := N.comap (ofSubtype : Perm S →* Perm X)
  have hHn : H.Normal := hN.comap _
  let a' : S := ⟨a, hS a (by simp)⟩
  let b' : S := ⟨b, hS b (by simp)⟩
  let c' : S := ⟨c, hS c (by simp)⟩
  have h3 : (swap a' b' * swap a' c').IsThreeCycle :=
    isThreeCycle_swap_mul_swap_same (fun e => hab (congrArg Subtype.val e))
      (fun e => hac (congrArg Subtype.val e)) (fun e => hbc (congrArg Subtype.val e))
  have h3H : swap a' b' * swap a' c' ∈ H := by
    change ofSubtype (swap a' b' * swap a' c') ∈ N
    rwa [map_mul, ofSubtype_swap_eq, ofSubtype_swap_eq]
  have hAlt : alternatingGroup S ≤ H := by
    rw [← closure_three_cycles_eq_alternating, Subgroup.closure_le]
    intro σ hσ
    obtain ⟨g, rfl⟩ := isConj_iff.1
      (isConj_iff_cycleType_eq.2 (h3.cycleType.trans (hσ : σ.IsThreeCycle).cycleType.symm))
    exact hHn.conj_mem _ h3H g
  -- the restriction of `p` to `F`, as a bijection onto `p '' F` inside `S`
  let e : {s : S // (s : X) ∈ F} ≃ {s : S // (s : X) ∈ F.image p} :=
    Equiv.ofBijective
      (fun s => ⟨⟨p s.val, hSp _ s.property⟩, Finset.mem_image_of_mem p s.property⟩) (by
      constructor
      · intro s t hst
        exact Subtype.ext (Subtype.ext (p.injective (congrArg (fun u => (u.val : X)) hst)))
      · rintro ⟨⟨y, hyS⟩, hy⟩
        obtain ⟨x, hx, rfl⟩ := Finset.mem_image.1 hy
        exact ⟨⟨⟨x, hSF x hx⟩, hx⟩, rfl⟩)
  let ψ₀ : Perm S := e.extendSubtype
  have hψ₀ : ∀ s : S, (s : X) ∈ F → ((ψ₀ s : S) : X) = p s := fun s hs => by
    simp only [ψ₀, extendSubtype_apply_of_mem e s hs]
    rfl
  let e₁' : S := ⟨e₁, hS e₁ (by simp)⟩
  let e₂' : S := ⟨e₂, hS e₂ (by simp)⟩
  have he₁₂ : e₁' ≠ e₂' := fun h => he₂ (by simp [show e₂ = e₁ from (congrArg Subtype.val h).symm])
  have hfix : ∀ s : S, (s : X) ∈ F → swap e₁' e₂' (ψ₀ s) = ψ₀ s := by
    intro s hs
    refine swap_apply_of_ne_of_ne ?_ ?_
    · intro h
      apply he₁
      rw [show e₁ = ((ψ₀ s : S) : X) from congrArg Subtype.val h.symm, hψ₀ s hs]
      exact Finset.mem_union_right _ (Finset.mem_image_of_mem p hs)
    · intro h
      apply he₂
      rw [show e₂ = ((ψ₀ s : S) : X) from congrArg Subtype.val h.symm, hψ₀ s hs]
      exact Finset.mem_union_left _ (Finset.mem_union_right _ (Finset.mem_image_of_mem p hs))
  obtain ⟨ψ, hψA, hψ⟩ : ∃ ψ : Perm S, ψ ∈ alternatingGroup S ∧
      ∀ s : S, (s : X) ∈ F → ((ψ s : S) : X) = p s := by
    rcases Int.units_eq_one_or (sign ψ₀) with h | h
    · exact ⟨ψ₀, mem_alternatingGroup.2 h, hψ₀⟩
    · refine ⟨swap e₁' e₂' * ψ₀, mem_alternatingGroup.2 ?_, fun s hs => ?_⟩
      · rw [Perm.sign_mul, sign_swap he₁₂, h]
        rfl
      · rw [Perm.coe_mul, Function.comp_apply, hfix s hs, hψ₀ s hs]
  refine ⟨ofSubtype ψ, hAlt hψA, fun x hx => ?_⟩
  rw [ofSubtype_apply_of_mem ψ (hSF x hx)]
  exact hψ ⟨x, hSF x hx⟩ hx

/-- For an infinite `X`, a closed normal subgroup of `Equiv.Perm X` (pointwise topology) is
`⊥` or `⊤`. -/
theorem normal_eq_bot_or_eq_top {N : Subgroup (Perm X)} [N.Normal]
    (hN : IsClosed[pointwiseTopology X] (N : Set (Perm X))) : N = ⊥ ∨ N = ⊤ := by
  let := pointwiseTopology X
  by_cases hne : N = ⊥
  · exact Or.inl hne
  refine Or.inr (eq_top_iff.2 fun p _ => ?_)
  rw [← SetLike.mem_coe, ← hN.closure_eq, mem_closure_pointwise_iff]
  intro F
  exact exists_mem_agreeSet hne p F

end Normal

end TopologyByExample.OpenProblems.Solutions.TbeOp2435

end
end _Consolidated_022

-- Source: MarkovWitness/Words.lean
section _Consolidated_023

/-!
# Avoiding finite families of word equations

If an involution commutes with every coefficient in a word, evaluation at that
involution differs from evaluation at the identity by at most the involution
itself. A set with sufficiently many such involutions therefore has the
identity in its Zariski closure.

This file was written by Codex (OpenAI) under the direction of Evgenii Pavlov.
-/

@[expose] public section

open Set TopologyByExample.GroupTopologies
namespace TopologyByExample.OpenProblems.Solutions.MarkovWitness.Words

variable {G : Type} [Group G]

private noncomputable def coeffs (w : List (G ⊕ Bool)) : Finset G := by
  classical
  exact w.foldr (fun t s => match t with | .inl g => insert g s | .inr _ => s) ∅

private theorem eval_involution (w : List (G ⊕ Bool)) (a : G) (ha : a * a = 1)
    (hc : ∀ g ∈ coeffs w, Commute a g) :
    evalWord w a = evalWord w 1 ∨ evalWord w a = a * evalWord w 1 := by
  classical
  have hainv : a⁻¹ = a := inv_eq_of_mul_eq_one_right ha
  induction w with
  | nil => simp
  | cons t w ih =>
    cases t with
    | inl g =>
      have hg := hc g (by simp [coeffs])
      have hw := ih fun b hb => hc b (by
        simpa [coeffs] using (Or.inr hb : b = g ∨ b ∈ coeffs w))
      simp only [evalWord_cons, wordLetter_inl]
      rcases hw with h|h
      · exact Or.inl (congrArg (g * ·) h)
      · right; rw [h, ←mul_assoc, ←hg.eq, mul_assoc]
    | inr b =>
      have hw := ih (fun g h => hc g h)
      cases b <;> simp only [evalWord_cons, wordLetter_inr_false, wordLetter_inr_true,
        inv_one, one_mul, hainv] <;> rcases hw with h|h
      all_goals first
        | exact Or.inr (congrArg (a * ·) h)
        | exact Or.inl (by rw [h, ← mul_assoc, ha, one_mul])

/-- If an involution outside each finite test set centralizes that test set,
every Zariski neighborhood of the identity meets A. -/
theorem not_closed_of_fresh (A : Set G) (h1 : (1 : G) ∉ A)
    (fresh : ∀ F : Finset G, ∃ a ∈ A, a * a = 1 ∧ a ∉ F ∧ ∀ g ∈ F, Commute a g) :
    ¬ @IsClosed G (zariskiTopology G) A := by
  classical
  intro h
  obtain ⟨S, hS⟩ := isClosed_zariskiTopology_iff.mp h
  rw [hS] at h1
  simp only [mem_iInter, mem_iUnion] at h1
  push Not at h1
  obtain ⟨W, hw, hv⟩ := h1
  let F := W.biUnion (fun w => insert (evalWord w (1 : G))⁻¹ (coeffs w))
  obtain ⟨a, ha, hord, hout, hcomm⟩ := fresh F
  rw [hS] at ha
  obtain ⟨w, hm, he⟩ := mem_iUnion₂.mp (mem_iInter₂.mp ha W hw)
  have hmF {x : G} (hx : x ∈ insert (evalWord w 1)⁻¹ (coeffs w)) : x ∈ F :=
    Finset.mem_biUnion.mpr ⟨w, hm, hx⟩
  have heq : evalWord w a = 1 := he
  rcases eval_involution w a hord (fun g hg => hcomm g (hmF (Finset.mem_insert_of_mem hg))) with e|e
  · exact hv _ hm (show evalWord w 1 = 1 from e.symm.trans heq)
  · have hh : a = (evalWord w 1)⁻¹ := eq_inv_of_mul_eq_one_left (e ▸ heq)
    exact hout (hmF (by simp [hh]))

end TopologyByExample.OpenProblems.Solutions.MarkovWitness.Words

end
end _Consolidated_023

-- Source: PermTopology/Symmetric.lean
section _Consolidated_024

/-!
# Zariski, Markov and pointwise topologies on an infinite symmetric group

For an infinite type `X`, the Zariski topology, the Markov topology and the topology of pointwise
convergence on the symmetric group `Equiv.Perm X` coincide. This is the case `G = S(X)` of
Theorem 2.1 and Corollary 3.1 of Banakh, Guran and Protasov, *Algebraically determined topologies
on permutation groups* (Topology Appl. 2012). In particular, every unconditionally closed subset
of `Equiv.Perm X` is Zariski-closed, so the Zariski and Markov topologies of the symmetric group
agree; this answers a question of Dikranjan and Shakhmatov.

Since the Zariski topology is always coarser than the Markov topology, which is coarser than any
Hausdorff group topology, it suffices to show that each set `{g | g x = y}` is Zariski-open.
The proof follows Banakh, Guran and Protasov, working throughout in the Zariski topology:

* For a finite set `A ⊆ X` with three elements, the pointwise stabiliser `Fix A` of `A` is
  Zariski-closed: if `f` moves `a ∈ A`, choose `b ∈ A \ {a, f a}`; the transposition `t` of `a`
  and `b` commutes with every element of `Fix A` but not with `f`, and
  `{g | g * t * g⁻¹ ≠ t}` is a Zariski-open set.
* Take disjoint three-element sets `A` and `B`. If neither `Fix A` nor `Fix B` had interior,
  then the set of `g` with `g '' A ⊆ A ∪ B`, a subset of finitely many translates of `Fix A`,
  would have empty interior, and likewise for `B`. But the Zariski-open neighbourhood of `1`
  cut out by the conditions `(u s u⁻¹) t (u s u⁻¹)⁻¹ ≠ t` for the non-commuting transpositions
  `s = (a b)`, `t = (a c)` with `a ∈ A`, `b ≠ c ∈ B` contains an element `u` moving some `a ∈ A`
  and some `b ∈ B` outside `A ∪ B`, and then `u s u⁻¹` commutes with `t`, a contradiction.
* So some `Fix A` with `A` nonempty is open, hence (conjugating) each stabiliser of a point is
  open, and so is each set `{g | g x = y}`, a translate of a stabiliser.

## Main results

* `zariskiTopology_perm_eq_pointwiseTopology`: for infinite `X`, the Zariski topology of
  `Equiv.Perm X` is the topology of pointwise convergence.
* `markovTopology_perm_eq_zariskiTopology`: for infinite `X`, the Markov and Zariski topologies
  of `Equiv.Perm X` coincide.
* `isClosed_zariskiTopology_perm_of_isUnconditionallyClosed`: for infinite `X`, every
  unconditionally closed subset of `Equiv.Perm X` is Zariski-closed.

This file was written by Claude (Anthropic's AI model) working under the direction of
Lucas Wiman (lucaswiman).
-/

@[expose] public section

open Set TopologicalSpace Topology Equiv

namespace TopologyByExample.GroupTopologies

variable {X : Type*}

section Zariski

attribute [local instance] zariskiTopology

/-- The pointwise stabiliser of a finite set, as a subgroup of `Equiv.Perm X`. -/
def fixFinset (A : Finset X) : Subgroup (Perm X) where
  carrier := {g | ∀ x ∈ A, g x = x}
  mul_mem' {g h} hg hh x hx := by simp [hh x hx, hg x hx]
  one_mem' _ _ := rfl
  inv_mem' {g} hg x hx := Perm.inv_eq_iff_eq.2 (hg x hx).symm

theorem mem_fixFinset {A : Finset X} {g : Perm X} : g ∈ fixFinset A ↔ ∀ x ∈ A, g x = x :=
  Iff.rfl

/-- A permutation moving `a` does not commute with the transposition of `a` and a point `b`
different from `a` and `f a` (Banakh–Guran–Protasov, Lemma 2.2). -/
theorem mul_swap_mul_inv_ne [DecidableEq X] {f : Perm X} {a b : X} (ha : f a ≠ a) (hba : b ≠ a)
    (hbf : b ≠ f a) : f * swap a b * f⁻¹ ≠ swap a b := by
  intro h
  have h₁ : (f * swap a b * f⁻¹) (f a) = f b := by simp
  have h₂ : swap a b (f a) = f a := swap_apply_of_ne_of_ne ha (Ne.symm hbf)
  rw [h, h₂] at h₁
  exact hba (f.injective h₁).symm

/-- A permutation that fixes `a` and `b` commutes with their transposition. -/
theorem mul_swap_mul_inv_of_apply_eq [DecidableEq X] {g : Perm X} {a b : X} (ha : g a = a)
    (hb : g b = b) :
    g * swap a b * g⁻¹ = swap a b := by
  rw [mul_swap_eq_swap_mul, ha, hb, mul_inv_cancel_right]

/-- The pointwise stabiliser of a three-element set is Zariski-closed (Banakh–Guran–Protasov,
Lemma 2.4). -/
theorem isClosed_zariskiTopology_fixFinset {A : Finset X} (hA : A.card = 3) :
    IsClosed (fixFinset A : Set (Perm X)) := by
  classical
  rw [← isOpen_compl_iff, isOpen_iff_forall_mem_open]
  intro f hf
  have hf' : ¬ ∀ x ∈ A, f x = x := fun h => hf (mem_fixFinset.2 h)
  push Not at hf'
  obtain ⟨a, haA, hfa⟩ := hf'
  obtain ⟨b, hbA, hbf⟩ : ∃ b ∈ A.erase a, b ≠ f a :=
    Finset.exists_mem_ne (by rw [Finset.card_erase_of_mem haA, hA]; omega) (f a)
  have hba : b ≠ a := Finset.ne_of_mem_erase hbA
  refine ⟨{g | g * swap a b * g⁻¹ ≠ swap a b}, fun g hg hgA => hg ?_,
    isOpen_zariskiTopology_setOf_conj_ne _ _, mul_swap_mul_inv_ne hfa hba hbf⟩
  exact mul_swap_mul_inv_of_apply_eq (mem_fixFinset.1 hgA a haA)
    (mem_fixFinset.1 hgA b (Finset.mem_of_mem_erase hbA))

/-- A subgroup that is not Zariski-open has empty interior. -/
theorem interior_zariskiTopology_subgroup_eq_empty {G : Type*} [Group G] {H : Subgroup G}
    (hH : ¬ IsOpen (H : Set G)) : interior (H : Set G) = ∅ := by
  by_contra hne
  exact hH (isOpen_zariskiTopology_subgroup isOpen_interior
    (Set.ne_empty_iff_nonempty.1 hne) interior_subset)

/-- If the stabiliser of `A` is closed with empty interior, then so is (a closed set containing)
the set of permutations mapping `A` into a finite set `C` (Banakh–Guran–Protasov, Claim 2.7). -/
theorem exists_isClosed_zariskiTopology_mapsTo (A C : Finset X)
    (hcl : IsClosed (fixFinset A : Set (Perm X)))
    (hint : interior (fixFinset A : Set (Perm X)) = ∅) :
    ∃ M : Set (Perm X), IsClosed M ∧ interior M = ∅ ∧ {g : Perm X | ∀ x ∈ A, g x ∈ C} ⊆ M := by
  classical
  -- For each map `φ : A → C` realised by some permutation, choose such a permutation.
  let rep : (A → C) → Perm X := fun φ =>
    if h : ∃ g : Perm X, ∀ x : A, g x = φ x then h.choose else 1
  let piece : (A → C) → Set (Perm X) := fun φ =>
    (fun g => (rep φ)⁻¹ * g * 1) ⁻¹' (fixFinset A : Set (Perm X))
  refine ⟨⋃ φ ∈ (Finset.univ : Finset (A → C)), piece φ, ?_, ?_, ?_⟩
  · exact isClosed_biUnion_finset fun φ _ =>
      hcl.preimage (continuous_zariskiTopology_mul_mul _ _)
  · refine interior_biUnion_finset_eq_empty _ _ (fun φ _ =>
      hcl.preimage (continuous_zariskiTopology_mul_mul _ _)) fun φ _ => ?_
    simp only [piece]
    rw [interior_zariskiTopology_preimage_mul_mul, hint, preimage_empty]
  · intro g hg
    let φ : A → C := fun x => ⟨g x, hg x x.property⟩
    have hex : ∃ k : Perm X, ∀ x : A, k x = φ x := ⟨g, fun x => rfl⟩
    have hrep : ∀ x : A, rep φ x = g x := by
      intro x
      simp only [rep, hex, ↓reduceDIte]
      exact hex.choose_spec x
    simp only [mem_iUnion]
    refine ⟨φ, Finset.mem_univ _, ?_⟩
    simp only [piece, mem_preimage, mul_one, SetLike.mem_coe, mem_fixFinset, Perm.coe_mul,
      Function.comp_apply]
    intro x hx
    exact Perm.inv_eq_iff_eq.2 (hrep ⟨x, hx⟩).symm

variable [Infinite X]

/-- For an infinite `X`, the pointwise stabiliser of some nonempty finite set is Zariski-open
(Banakh–Guran–Protasov, Lemma 2.5). -/
theorem exists_isOpen_zariskiTopology_fixFinset :
    ∃ A : Finset X, A.Nonempty ∧ IsOpen (fixFinset A : Set (Perm X)) := by
  classical
  obtain ⟨A, hA⟩ := Infinite.exists_subset_card_eq X 3
  obtain ⟨B, hBA, hB⟩ := (A.finite_toSet.infinite_compl).exists_subset_card_eq 3
  have hAne : A.Nonempty := Finset.card_pos.1 (by omega)
  have hBne : B.Nonempty := Finset.card_pos.1 (by omega)
  by_contra hcon
  push Not at hcon
  have hintA := interior_zariskiTopology_subgroup_eq_empty (hcon A hAne)
  have hintB := interior_zariskiTopology_subgroup_eq_empty (hcon B hBne)
  set C := A ∪ B
  obtain ⟨MA, hMAc, hMAi, hMA⟩ :=
    exists_isClosed_zariskiTopology_mapsTo A C (isClosed_zariskiTopology_fixFinset hA) hintA
  obtain ⟨MB, hMBc, hMBi, hMB⟩ :=
    exists_isClosed_zariskiTopology_mapsTo B C (isClosed_zariskiTopology_fixFinset hB) hintB
  have hM : interior (MA ∪ MB) = ∅ := by
    rw [interior_union_isClosed_of_interior_empty hMAc hMBi, hMAi]
  have hdisj : ∀ a ∈ A, ∀ b ∈ B, b ≠ a := by
    intro a ha b hb hab
    exact hBA (Finset.mem_coe.2 hb) (hab ▸ Finset.mem_coe.2 ha)
  -- The Zariski-open neighbourhood of `1`.
  let U : Set (Perm X) := ⋂ a ∈ A, ⋂ b ∈ B, ⋂ c ∈ B.erase b,
    {u | (u * swap a b * u⁻¹) * swap a c * (u * swap a b * u⁻¹)⁻¹ ≠ swap a c}
  have hU : IsOpen U :=
    isOpen_biInter_finset fun a _ => isOpen_biInter_finset fun b _ =>
      isOpen_biInter_finset fun c _ => isOpen_zariskiTopology_setOf_conj_conj_ne _ _ _
  have h1U : (1 : Perm X) ∈ U := by
    simp only [U, mem_iInter, mem_ofPred_eq, one_mul, inv_one, mul_one]
    intro a ha b hb c hc
    refine mul_swap_mul_inv_ne ?_ (hdisj a ha c (Finset.mem_of_mem_erase hc)) ?_
    · rw [swap_apply_left]
      exact hdisj a ha b hb
    · rw [swap_apply_left]
      exact Finset.ne_of_mem_erase hc
  obtain ⟨u, huU, huM⟩ : ∃ u ∈ U, u ∉ MA ∪ MB := by
    by_contra! h
    have : U ⊆ interior (MA ∪ MB) := interior_maximal h hU
    rw [hM] at this
    exact this h1U
  have huA : u ∉ {g : Perm X | ∀ x ∈ A, g x ∈ C} := fun h => huM (Or.inl (hMA h))
  have huB : u ∉ {g : Perm X | ∀ x ∈ B, g x ∈ C} := fun h => huM (Or.inr (hMB h))
  simp only [mem_ofPred_eq, not_forall] at huA huB
  obtain ⟨a, haA, hua⟩ := huA
  obtain ⟨b, hbB, hub⟩ := huB
  obtain ⟨c, hcB, hcb⟩ : ∃ c ∈ B, c ≠ b := Finset.exists_mem_ne (by omega) b
  have hcB' : c ∈ B.erase b := Finset.mem_erase.2 ⟨hcb, hcB⟩
  have huU' := mem_iInter₂.1 (mem_iInter₂.1 (mem_iInter₂.1 huU a haA) b hbB) c hcB'
  apply huU'
  have hC : ∀ x ∈ C, ∀ y, y ∉ C → y ≠ x := fun x hx y hy hyx => hy (hyx ▸ hx)
  have haC : a ∈ C := Finset.mem_union_left _ haA
  have hcC : c ∈ C := Finset.mem_union_right _ hcB
  rw [mul_swap_eq_swap_mul u a b, mul_inv_cancel_right]
  refine mul_swap_mul_inv_of_apply_eq ?_ ?_
  · exact swap_apply_of_ne_of_ne (hC a haC _ hua).symm (hC a haC _ hub).symm
  · exact swap_apply_of_ne_of_ne (hC c hcC _ hua).symm (hC c hcC _ hub).symm

/-- For an infinite `X`, the stabiliser of each point is Zariski-open in `Equiv.Perm X`. -/
theorem isOpen_zariskiTopology_perm_setOf_apply_eq_self (a : X) :
    IsOpen {g : Perm X | g a = a} := by
  obtain ⟨A, ⟨a₀, ha₀⟩, hA⟩ := exists_isOpen_zariskiTopology_fixFinset (X := X)
  classical
  let c : Perm X := swap a a₀
  have hS : ({g : Perm X | g a = a} : Set (Perm X)) = (fixFinset {a} : Set (Perm X)) := by
    ext g
    simp [mem_fixFinset]
  rw [hS]
  refine isOpen_zariskiTopology_subgroup
    (hA.preimage (continuous_zariskiTopology_mul_mul c⁻¹ c)) ⟨1, ?_⟩ ?_
  · simp only [mem_preimage, mul_one, inv_mul_cancel, SetLike.mem_coe]
    exact (fixFinset A).one_mem
  · intro g hg
    have := mem_fixFinset.1 hg a₀ ha₀
    simp only [Perm.coe_mul, Function.comp_apply, c, swap_inv, swap_apply_right] at this
    rw [swap_apply_eq_iff, swap_apply_right] at this
    simpa [mem_fixFinset] using this

/-- For an infinite `X`, each set `{g | g x = y}` is Zariski-open in `Equiv.Perm X`. -/
theorem isOpen_zariskiTopology_perm_setOf_apply_eq (x y : X) : IsOpen {g : Perm X | g x = y} := by
  classical
  have : {g : Perm X | g x = y} = (fun g => swap x y * g * 1) ⁻¹' {g : Perm X | g x = x} := by
    ext g
    simp only [mem_ofPred_eq, mem_preimage, mul_one, Perm.coe_mul, Function.comp_apply]
    rw [swap_apply_eq_iff, swap_apply_left]
  rw [this]
  exact (isOpen_zariskiTopology_perm_setOf_apply_eq_self x).preimage
    (continuous_zariskiTopology_mul_mul _ _)

end Zariski

variable [Infinite X]

/-- For an infinite `X`, the Zariski topology of `Equiv.Perm X` is the topology of pointwise
convergence (Banakh–Guran–Protasov, Theorem 2.1). -/
theorem zariskiTopology_perm_eq_pointwiseTopology :
    zariskiTopology (Perm X) = Perm.pointwiseTopology X := by
  apply le_antisymm
  · exact Perm.le_pointwiseTopology_iff.2 isOpen_zariskiTopology_perm_setOf_apply_eq
  · let := Perm.pointwiseTopology X
    have := Perm.isTopologicalGroup_pointwiseTopology (X := X)
    have := Perm.t2Space_pointwiseTopology (X := X)
    exact le_zariskiTopology

/-- For an infinite `X`, the Markov and Zariski topologies of `Equiv.Perm X` coincide, and both
are the topology of pointwise convergence (Banakh–Guran–Protasov, Corollary 3.1). -/
theorem markovTopology_perm_eq_zariskiTopology :
    markovTopology (Perm X) = zariskiTopology (Perm X) := by
  apply le_antisymm markovTopology_le_zariskiTopology
  rw [zariskiTopology_perm_eq_pointwiseTopology]
  let := Perm.pointwiseTopology X
  have := Perm.isTopologicalGroup_pointwiseTopology (X := X)
  have := Perm.t2Space_pointwiseTopology (X := X)
  exact le_markovTopology

/-- For an infinite `X`, every unconditionally closed subset of `Equiv.Perm X` is
Zariski-closed. -/
theorem isClosed_zariskiTopology_perm_of_isUnconditionallyClosed {F : Set (Perm X)}
    (hF : IsUnconditionallyClosed F) : IsClosed[zariskiTopology (Perm X)] F := by
  rw [← markovTopology_perm_eq_zariskiTopology]
  exact isClosed_markovTopology_iff.2 hF

end TopologyByExample.GroupTopologies

end
end _Consolidated_024

-- Source: Prodanov/Family.lean
section _Consolidated_025

/-!
# Finding subgroups to control all integer multiples

Here we adapt the strategy of Banakh, *A quantitative generalization of
Prodanov-Stoyanov Theorem on minimal Abelian topological groups*,
arXiv:1706.05411. We need only the qualitative theorem, and can use a
single construction with factorial multiples in the hypocompact case.

Suppose that for each identity neighborhood U some nonzero multiple of X
can be covered by finitely many translates of U. Set N = j! X. The integers
k such that kX is precompact modulo N form a subgroup dℤ containing j!.
Put H equal to the closure of dX. The same integers k still characterize
precompactness modulo H. There are just finitely many nonzero residues
modulo d, so one neighborhood suffices to witness failure of precompactness
for all these residues simultaneously.

The H decrease as j increases. For each U, all sufficiently late H are
covered by finitely many translates of U. By completeness, their intersection
is compact and the H eventually lie in every uniform neighborhood of it.

In the other case there is already one neighborhood witnessing failure for
all nonzero integers. Here we simply take the trivial subgroups.

This proof was developed with OpenAI Codex under the direction of Evgenii Pavlov.
-/

open Set Function Filter Topology
open scoped Pointwise
namespace TopologyByExample.OpenProblems.Solutions.Prodanov
noncomputable section

variable {X : Type} [AddCommGroup X]

private def cover (S U : Set X) := ∃ F : Set X, F.Finite ∧ S ⊆ F + U

private lemma cover.mono {S S' U U' : Set X} (h : cover S U)
    (hs : S' ⊆ S) (hu : U ⊆ U') : cover S' U' := by
  obtain ⟨F, hf, hh⟩ := h
  exact ⟨F, hf, hs.trans (hh.trans (add_subset_add_left hu))⟩

private lemma cover.compose {S T U V : Set X}
    (h : cover S (U + T)) (ht : cover T V) : cover S (U + V) := by
  obtain ⟨F, hf, hh⟩ := h
  obtain ⟨G, hg, hg'⟩ := ht
  refine ⟨_, hf.add hg, hh.trans ?_⟩
  calc
    _ ⊆ F + (U + (G + V)) := add_subset_add_left (add_subset_add_left hg')
    _ = F + G + (U + V) := by rw [← add_assoc U, add_comm U, add_assoc, add_assoc]

private def mult (k : ℤ) : AddSubgroup X := (zsmulAddGroupHom k).range

private lemma mult_mem (k : ℤ) (x : X) : k • x ∈ (mult k : AddSubgroup X) := ⟨x, rfl⟩

private lemma mult_le {k l : ℤ} (h : k ∣ l) : (mult l : AddSubgroup X) ≤ mult k := by
  obtain ⟨a, rfl⟩ := h
  rintro _ ⟨x, rfl⟩
  exact ⟨a • x, (mul_smul k a x).symm⟩

private lemma cover.shift {k l : ℤ} {U : Set X} {H : AddSubgroup X}
    (h : cover (mult (X := X) k) (U + (H : Set X))) (hl : mult l ≤ H) :
    cover (mult (X := X) (k-l)) (U + (H : Set X)) := by
  obtain ⟨F, hf, hh⟩ := h
  refine ⟨F, hf, ?_⟩
  rintro _ ⟨x, rfl⟩
  obtain ⟨a, ha, _, ⟨u, hu, y, hy, rfl⟩, he⟩ := hh (mult_mem k x)
  change a + (u + y) = k • x at he
  refine ⟨a, ha, _, ⟨u, hu, _, H.sub_mem hy (hl (mult_mem l x)), rfl⟩, ?_⟩
  change a + (u + (y - l • x)) = (k - l) • x
  rw [sub_smul, ← he]
  abel

section

variable [TopologicalSpace X] [IsTopologicalAddGroup X]

private lemma small {U : Set X} (hU : U ∈ 𝓝 0) :
    ∃ V ∈ 𝓝 (0 : X), V - V ⊆ U := by
  have ht := (continuous_fst.sub continuous_snd).tendsto ((0 : X), (0 : X))
  change Tendsto (fun p : X × X => p.1 - p.2) (𝓝 (0,0)) (𝓝 (0 - 0)) at ht
  rw [sub_self, nhds_prod_eq] at ht
  obtain ⟨A, hA, B, hB, h⟩ := mem_prod_iff.mp (ht hU)
  refine ⟨A ∩ B, inter_mem hA hB, ?_⟩
  rintro _ ⟨x, hx, y, hy, rfl⟩
  exact h (a := (x,y)) ⟨hx.1, hy.2⟩

private lemma half {U : Set X} (hU : U ∈ 𝓝 0) :
    ∃ V ∈ 𝓝 (0 : X), V + V ⊆ U := by
  obtain ⟨V, hV, h⟩ := exists_nhds_zero_half hU
  refine ⟨V, hV, ?_⟩
  rintro _ ⟨x, hx, y, hy, rfl⟩
  exact h _ hx _ hy

private def good (N : AddSubgroup X) : AddSubgroup ℤ :=
  AddSubgroup.ofSub
    {k | ∀ U ∈ 𝓝 (0 : X), cover (mult (X := X) k) (U + (N : Set X))}
    ⟨0, by
      intro U hU
      refine ⟨{0}, finite_singleton _, ?_⟩
      rintro _ ⟨x, rfl⟩
      refine ⟨0, rfl, _, ⟨0, mem_of_mem_nhds hU, 0, N.zero_mem, rfl⟩, ?_⟩
      change 0 + (0 + 0) = (0 : ℤ) • x
      simp⟩
    (by
      intro k hk l hl U hU
      obtain ⟨V, hV, hv⟩ := small hU
      obtain ⟨F, hf, hh⟩ := hk V hV
      obtain ⟨G, hg, hg'⟩ := hl V hV
      refine ⟨_, hf.sub hg, ?_⟩
      rintro _ ⟨x, rfl⟩
      obtain ⟨a, ha, _, ⟨u, hu, y, hy, rfl⟩, he⟩ := hh (mult_mem k x)
      obtain ⟨b, hb, _, ⟨v, hv', z, hz, rfl⟩, he'⟩ := hg' (mult_mem l x)
      change a + (u + y) = k • x at he
      change b + (v + z) = l • x at he'
      refine ⟨_, sub_mem_sub ha hb, _,
        ⟨_, hv (sub_mem_sub hu hv'), _, N.sub_mem hy hz, rfl⟩, ?_⟩
      change a - b + (u - v + (y - z)) = (k - l) • x
      rw [sub_smul, ← he, ← he']
      abel)

private lemma divisor (N : AddSubgroup X) : ∃ d : ℤ, ∀ k : ℤ, k ∈ good N ↔ d ∣ k := by
  obtain ⟨d, hd⟩ := (good N).isAddCyclic_iff_exists_zmultiples_eq.mp inferInstance
  exact ⟨d, fun k => by rw [← hd, Int.mem_zmultiples_iff]⟩

private lemma good_mono {M N : AddSubgroup X} (h : M ≤ N) : good M ≤ good N := by
  intro k hk U hU
  exact (hk U hU).mono Subset.rfl (add_subset_add_left h)

private lemma good_self (n : ℤ) : n ∈ good (mult n : AddSubgroup X) := by
  intro U hU
  refine ⟨{0}, finite_singleton _, fun x hx => ?_⟩
  exact ⟨0, rfl, x, ⟨0, mem_of_mem_nhds hU, x, hx, zero_add _⟩, zero_add _⟩

private lemma cover.thicken {M : AddSubgroup X} {T U : Set X}
    (h : cover M (U + T)) {V : Set X} (hV : V ∈ 𝓝 0) :
    cover M.topologicalClosure ((U + V) + T) := by
  obtain ⟨F, hf, hh⟩ := h
  refine ⟨F, hf, fun x hx => ?_⟩
  have ht : Tendsto (fun y : X => x - y) (𝓝 x) (𝓝 0) := by
    simpa using (continuous_const (y := x) |>.tendsto x).sub (tendsto_id (x := 𝓝 x))
  obtain ⟨y, hy, hym⟩ := (mem_closure_iff_nhds.mp hx) _ (ht hV)
  obtain ⟨f, hF, _, ⟨u, hu, t, ht', rfl⟩, he⟩ := hh hym
  change f + (u + t) = y at he
  refine ⟨f, hF, _, ⟨_, add_mem_add hu (show x - y ∈ V from hy), t, ht', rfl⟩, ?_⟩
  change f + (u + (x - y) + t) = x
  rw [← he]
  abel

private lemma good_closure {N : AddSubgroup X} {d : ℤ} (hd : d ∈ good N) :
    ∀ U ∈ 𝓝 (0 : X), cover (mult (X := X) d).topologicalClosure (U + (N : Set X)) := by
  intro U hU
  obtain ⟨V, hV, hv⟩ := half hU
  exact ((hd V hV).thicken hV).mono Subset.rfl (add_subset_add hv Subset.rfl)

private lemma good_enlarge {N : AddSubgroup X} {d : ℤ} (hd : d ∈ good N) :
    good (mult (X := X) d).topologicalClosure ≤ good N := by
  intro k hk U hU
  obtain ⟨V, hV, hv⟩ := half hU
  have h := (hk V hV).compose (good_closure hd V hV)
  rw [← add_assoc] at h
  exact h.mono Subset.rfl (add_subset_add hv Subset.rfl)

private def separates (H : AddSubgroup X) (U : Set X) : Prop :=
  ∀ k : ℤ, cover (mult (X := X) k) (U + (H : Set X)) → mult k ≤ H

private lemma residue {N : AddSubgroup X} {d : ℤ} (hd : d ≠ 0)
    (hg : ∀ k : ℤ, k ∈ good N ↔ d ∣ k) :
    ∃ U ∈ 𝓝 (0 : X), separates (mult d).topologicalClosure U := by
  let H := (mult (X := X) d).topologicalClosure
  let S := {k ∈ Ico (0 : ℤ) (d.natAbs : ℤ) | ¬ d ∣ k}
  have hs : S.Finite := (finite_Ico _ _).sep _
  have chooseU (k : ℤ) : ∃ U ∈ 𝓝 (0 : X), k ∈ S → ¬ cover (mult (X := X) k) (U + (H : Set X)) := by
    by_cases hk : k ∈ S
    · have hn : k ∉ good H := fun he => hk.2 ((hg k).mp
        (good_enlarge ((hg d).mpr dvd_rfl) he))
      change ¬ ∀ U ∈ 𝓝 (0 : X), cover (mult (X := X) k) (U + (H : Set X)) at hn
      push Not at hn
      obtain ⟨U, hU, hu⟩ := hn
      exact ⟨U, hU, fun _ => hu⟩
    · exact ⟨univ, univ_mem, fun h => (hk h).elim⟩
  choose U hU hu using chooseU
  refine ⟨⋂ k ∈ S, U k, (biInter_mem hs).mpr (fun k _ => hU k), ?_⟩
  intro k hk
  by_cases hdvd : d ∣ k
  · exact (mult_le hdvd).trans (AddSubgroup.le_topologicalClosure _)
  have hi : k % d ∈ S := by
    refine ⟨⟨Int.emod_nonneg _ hd, Int.emod_lt _ hd⟩, ?_⟩
    intro h
    apply hdvd
    nth_rw 1 [← Int.emod_add_mul_ediv k d]
    exact dvd_add h (dvd_mul_right _ _)
  have hc := hk.shift (l := d * (k / d))
    ((mult_le (dvd_mul_right d _)).trans (AddSubgroup.le_topologicalClosure _))
  rw [show k - d * (k / d) = k % d from
    sub_eq_iff_eq_add.mpr (Int.emod_add_mul_ediv k d).symm] at hc
  exact (hu _ hi (hc.mono Subset.rfl (add_subset_add
    (iInter₂_subset _ hi) Subset.rfl))).elim

private lemma saturated {H : AddSubgroup X} (hs : ∃ U ∈ 𝓝 (0 : X), separates H U) :
    ∃ W ∈ 𝓝 (0 : X), (∀ k : ℤ, (∀ x : X, k • x ∈ H) ∨
      ∀ F : Set X, F.Finite → ∃ x : X, k • x ∉ F + (W - W)) ∧
      ∀ y ∈ W, ∀ z ∈ H, y - z ∈ W := by
  obtain ⟨U, hU, hu⟩ := hs
  obtain ⟨V, hV, hv⟩ := small hU
  let W := V + (H : Set X)
  have hw : W ∈ 𝓝 (0 : X) :=
    mem_of_superset hV fun y hy => ⟨y, hy, 0, H.zero_mem, add_zero _⟩
  refine ⟨W, hw, ?_, ?_⟩
  · intro k
    by_cases hle : mult k ≤ H
    · exact Or.inl fun x => hle (mult_mem k x)
    right
    intro F hF
    by_contra! h
    apply hle
    apply hu k
    refine ⟨F, hF, ?_⟩
    rintro _ ⟨x, rfl⟩
    obtain ⟨f, hf, _, ⟨_, ⟨v, hv', a, ha, rfl⟩, _, ⟨w, hw', b, hb, rfl⟩, rfl⟩, he⟩ := h x
    refine ⟨f, hf, _, ⟨_, hv (sub_mem_sub hv' hw'), _, H.sub_mem ha hb, rfl⟩, ?_⟩
    change f + (v + a - (w + b)) = k • x at he
    change f + (v - w + (a - b)) = k • x
    rw [← he]
    abel
  · rintro _ ⟨u, hu', a, ha, rfl⟩ z hz
    exact ⟨u, hu', _, H.sub_mem ha hz, by dsimp; abel⟩

private lemma family [T2Space X] :
    ∃ H : ℕ → AddSubgroup X, Antitone H ∧ (∀ j, IsClosed (H j : Set X)) ∧
      (∀ j, ∃ U ∈ 𝓝 (0 : X), separates (H j) U) ∧
      ∀ U ∈ 𝓝 (0 : X), ∃ j, cover (H j) U := by
  by_cases h : ∀ U ∈ 𝓝 (0 : X), ∃ k : ℤ, k ≠ 0 ∧ cover (mult (X := X) k) U
  · let N (j : ℕ) : AddSubgroup X := mult j.factorial
    choose d hd using fun j => divisor (N j)
    let H (j : ℕ) := (mult (X := X) (d j)).topologicalClosure
    have hgood (j) := (hd j (d j)).mpr dvd_rfl
    refine ⟨H, ?_, fun j => AddSubgroup.isClosed_topologicalClosure _, ?_, ?_⟩
    · intro i j hij
      apply AddSubgroup.topologicalClosure_mono
      apply mult_le
      apply (hd i _).mp
      exact good_mono (mult_le (Int.natCast_dvd_natCast.mpr (Nat.factorial_dvd_factorial hij)))
        (hgood j)
    · intro j
      have hdvd : d j ∣ (j.factorial : ℤ) := (hd j _).mp (good_self _)
      exact residue (ne_zero_of_dvd_ne_zero (by positivity) hdvd) (hd j)
    · intro U hU
      obtain ⟨V, hV, hv⟩ := half hU
      obtain ⟨k, hk, hc⟩ := h V hV
      have hdvd : k ∣ (k.natAbs.factorial : ℤ) :=
        Int.natAbs_dvd.mp (Int.natCast_dvd_natCast.mpr
          (Nat.dvd_factorial (Nat.pos_of_ne_zero (Int.natAbs_ne_zero.mpr hk)) le_rfl))
      exact ⟨k.natAbs, ((good_closure (hgood k.natAbs) V hV).compose
        (hc.mono (mult_le hdvd) Subset.rfl)).mono Subset.rfl hv⟩
  · push Not at h
    obtain ⟨V, hV, hv⟩ := h
    refine ⟨fun _ => ⊥, antitone_const, fun _ => ?_, fun _ => ⟨V, hV, ?_⟩, ?_⟩
    · simp
    · intro k hk
      by_cases hk' : k = 0
      · subst k
        rintro _ ⟨x, rfl⟩
        change (0 : ℤ) • x ∈ (⊥ : AddSubgroup X)
        simp
      · apply (hv k hk' (hk.mono Subset.rfl ?_)).elim
        rintro _ ⟨v, hv', z, hz, rfl⟩
        have he : z = 0 := hz
        simpa [he] using hv'
    · intro U hU
      refine ⟨0, {0}, finite_singleton _, fun x hx => ?_⟩
      exact ⟨x, hx, 0, mem_of_mem_nhds hU, add_zero _⟩

end

variable [UniformSpace X] [IsUniformAddGroup X] [CompleteSpace X] [T2Space X]

omit [T2Space X] in
private lemma converges (H : ℕ → AddSubgroup X) (hc : ∀ j, IsClosed (H j : Set X))
    (hb : ∀ U ∈ 𝓝 (0 : X), ∃ j, cover (H j) U) (p : Ultrafilter X)
    (hp : ∀ j, (H j : Set X) ∈ p) :
    ∃ x ∈ (⨅ i, H i), (p : Filter X) ≤ 𝓝 x := by
  have hca : Cauchy (p : Filter X) := by
    refine (IsUniformAddGroup.cauchy_iff_tendsto _).mpr ⟨inferInstance, ?_⟩
    intro U hU
    obtain ⟨V, hV, hv⟩ := small hU
    obtain ⟨j, F, hf, hh⟩ := hb V hV
    let : Finite F := hf
    have he : ∀ᶠ x in (p : Filter X), ∃ a : F, x - a.val ∈ V := by
      filter_upwards [show (H j : Set X) ∈ (p : Filter X) from hp j] with x hx
      obtain ⟨a, ha, v, hvm, rfl⟩ := hh hx
      exact ⟨⟨a, ha⟩, by simpa using hvm⟩
    obtain ⟨a, ha⟩ := Ultrafilter.eventually_exists_iff.mp he
    apply mem_of_superset (ha.prod_mk ha)
    rintro ⟨x, y⟩ ⟨hx, hy⟩
    change x - y ∈ U
    simpa using hv (sub_mem_sub hx hy)
  obtain ⟨x, hx⟩ := cauchy_iff_exists_le_nhds.mp hca
  exact ⟨x, AddSubgroup.mem_iInf.mpr fun i => (hc i).mem_of_tendsto
    (tendsto_id.mono_right hx) (hp i), hx⟩

omit [T2Space X] in
private lemma approach (H : ℕ → AddSubgroup X) (hH : Antitone H)
    (hc : ∀ j, IsClosed (H j : Set X)) (hb : ∀ U ∈ 𝓝 (0 : X), ∃ j, cover (H j) U) :
    ∀ U ∈ 𝓝 (0 : X), ∃ j, (H j : Set X) ⊆ U + ((⨅ i, H i : AddSubgroup X) : Set X) := by
  intro U hU
  by_contra! h
  have hx (i) := not_subset.mp (h i)
  choose x hx hn using hx
  let p := Ultrafilter.map x (Ultrafilter.of atTop)
  have hp (j) : (H j : Set X) ∈ p := by
    apply Ultrafilter.of_le
    filter_upwards [eventually_ge_atTop j] with i hi
    exact hH hi (hx i)
  obtain ⟨y, hy, hl⟩ := converges H hc hb p hp
  have ht : Tendsto (fun z : X => z - y) (𝓝 y) (𝓝 0) := by
    simpa using (tendsto_id (x := 𝓝 y)).sub (tendsto_const_nhds (x := y))
  have he : ∀ᶠ i in (Ultrafilter.of (atTop : Filter ℕ) : Filter ℕ), x i - y ∈ U := hl (ht hU)
  obtain ⟨i, hi⟩ := he.exists
  exact hn i ⟨_, hi, y, hy, sub_add_cancel _ _⟩

/-- Complete noncompact abelian groups admit a strictly coarser Hausdorff group
topology, given the local character lemma for compact intersections. -/
public theorem coarser_of_noncompact (hn : ¬ CompactSpace X)
    (character : ∀ (K : AddSubgroup X), IsCompact (K : Set X) →
      ∀ H : ℕ → AddSubgroup X, Antitone H → (∀ n, K ≤ H n) →
      (∀ U ∈ 𝓝 (0 : X), ∃ n, (H n : Set X) ⊆ U + (K : Set X)) →
      ∀ x ∈ K, x ≠ 0 →
        ∃ (j : ℕ) (U : Set X) (χ : X →+ AddCircle (1 : ℝ)) (V : Set (AddCircle (1 : ℝ))),
          U ∈ 𝓝 x ∧ V ∈ 𝓝 0 ∧ ∀ y ∈ H j, y ∈ U → χ y ∉ V) :
    ∃ t' : TopologicalSpace X, ‹UniformSpace X›.toTopologicalSpace ≤ t' ∧
      @IsTopologicalAddGroup X t' _ ∧ @T2Space X t' ∧ t' ≠ ‹UniformSpace X›.toTopologicalSpace := by
  obtain ⟨H, hH, hc, hs, hb⟩ := family (X := X)
  let K := ⨅ i, H i
  have hin (i) : K ≤ H i := iInf_le _ i
  have hK : IsCompact (K : Set X) := by
    apply isCompact_iff_ultrafilter_le_nhds'.mpr
    intro p hp
    exact converges H hc hb p fun i => mem_of_superset hp (hin i)
  have hex : ∃ i, H i ≠ ⊤ := by
    by_contra! h
    apply hn
    apply isCompact_univ_iff.mp
    simpa [K, h] using hK
  obtain ⟨i, hi⟩ := hex
  choose W hw hh hm using fun j => saturated (hs j)
  apply coarser H hc W hw hh hm i hi
  exact fun x hx => character K hK H hH hin (approach H hH hc hb) x (AddSubgroup.mem_iInf.mpr hx)

end
end TopologyByExample.OpenProblems.Solutions.Prodanov

end _Consolidated_025

-- Source: ProperFsigma/Codes.lean
section _Consolidated_026

/-!
# Coding countable unions of closed sets in Baire space

A row of bits specifies open basis elements whose union is the complement of a closed set.
A sequence of rows codes a countable union of such sets.

This file was written by Codex (OpenAI, GPT-6) under the direction of Evgenii Pavlov.
-/

@[expose] public section

open Set TopologicalSpace
namespace TopologyByExample.OpenProblems.Solutions.ProperFsigma

/-- The common parameter and section space. -/
abbrev Baire := ℕ → ℕ

/-- The chosen countable open basis of Baire space. -/
noncomputable abbrev Basic := countableBasis Baire

/-- A code marking countably many families of basic open sets. -/
abbrev Bits := ℕ → Basic → Bool

/-- The closed set specified by one row of a code. -/
def Row (b : Bits) (n : ℕ) (x : Baire) : Prop := ∀ U : Basic, b n U = true → x ∉ U.val

/-- The Fσ set specified by all rows of a code. -/
def eval (b : Bits) : Set Baire := {x | ∃ n, Row b n x}

theorem closed_row (n : ℕ) : IsClosed {z : Bits × Baire | Row z.1 n z.2} := by
  have he : {z : Bits × Baire | Row z.1 n z.2} =
      ⋂ U : Basic, {z | z.1 n U ≠ true} ∪ {z | z.2 ∉ U.val} := by
    ext z
    simp only [mem_ofPred_eq, mem_iInter, mem_union, Row]
    grind
  rw [he]
  apply isClosed_iInter
  intro U
  have hf : Continuous (fun z : Bits × Baire => z.1 n U) :=
    (continuous_apply U).comp ((continuous_apply n).comp continuous_fst)
  exact ((isOpen_discrete ({true} : Set Bool)).preimage hf).isClosed_compl.union
    ((isOpen_of_mem_countableBasis U.property).preimage continuous_snd).isClosed_compl

/-- Every sequence of closed sets can be represented by a single code. -/
theorem code_for (F : ℕ → Set Baire) (hF : ∀ n, IsClosed (F n)) :
    ∃ b : Bits, ∀ n x, Row b n x ↔ x ∈ F n := by
  classical
  refine ⟨fun n U ↦ decide (U.val ⊆ (F n)ᶜ), ?_⟩
  intro n x
  constructor
  · intro h
    by_contra hx
    obtain ⟨U,hU,hxU,hs⟩ := (isBasis_countableBasis Baire).isOpen_iff.mp
      (hF n).isOpen_compl x hx
    exact h ⟨U,hU⟩ (decide_eq_true hs) hxU
  · intro h U hU hx
    exact of_decide_eq_true hU hx h

/-- A code together with two sequences of points in Baire space. -/
abbrev Witness := Bits × (ℕ → Baire) × (ℕ → Baire)

/-- One countable family of tests for two sequences having the same closure. -/
def Hits (p : ℕ → Baire) (U : Basic) : Prop := ∃ n, p n ∈ U.val

theorem hits_iff_closures (p q : ℕ → Baire) :
    (∀ U, Hits p U ↔ Hits q U) ↔ closure (range p) = closure (range q) := by
  have hpq (a b : ℕ → Baire) (h : ∀ U, Hits a U → Hits b U) :
      closure (range a) ⊆ closure (range b) := by
    intro x hx
    apply (isBasis_countableBasis Baire).mem_closure_iff.mpr
    intro U hU hxU
    obtain ⟨_,hy, n,rfl⟩ := (isBasis_countableBasis Baire).mem_closure_iff.mp hx U hU hxU
    obtain ⟨k,hk⟩ := h ⟨U,hU⟩ ⟨n,hy⟩
    exact ⟨_, hk, mem_range_self k⟩
  have rev (a b : ℕ → Baire) (h : closure (range a) ⊆ closure (range b)) (U : Basic) :
      Hits a U → Hits b U := by
    rintro ⟨n,hn⟩
    obtain ⟨_,hy,k,rfl⟩ := (isBasis_countableBasis Baire).mem_closure_iff.mp
      (h (subset_closure (mem_range_self n))) U.val U.property hn
    exact ⟨k,hy⟩
  constructor
  · intro h
    exact Subset.antisymm (hpq p q fun U ↦ (h U).mp) (hpq q p fun U ↦ (h U).mpr)
  · intro h U
    exact ⟨rev p q h.le U, rev q p h.ge U⟩

end TopologyByExample.OpenProblems.Solutions.ProperFsigma

end
end _Consolidated_026
