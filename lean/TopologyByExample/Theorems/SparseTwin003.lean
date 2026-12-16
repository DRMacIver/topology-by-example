/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import Mathlib.Analysis.Convex.PathConnected
import Mathlib.Analysis.Real.Cardinality
import Mathlib.Analysis.SpecialFunctions.Complex.Log
public import Mathlib.Analysis.SpecialFunctions.Trigonometric.Arctan
public import Mathlib.Basic.Denumerable
public import Mathlib.Data.Set.Card
public import Mathlib.Data.ZMod.Defs
public import Mathlib.SetTheory.Cardinal.Aleph
public import Mathlib.SetTheory.Cardinal.Cofinality.Ordinal
import Mathlib.Tactic.FieldSimp
public import Mathlib.Tactic.FinCases
import Mathlib.Tactic.FunProp
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Ring
public import Mathlib.Topology.AlexandrovDiscrete
public import Mathlib.Topology.Algebra.Group.Basic
public import Mathlib.Topology.Bases
public import Mathlib.Topology.Closure
public import Mathlib.Topology.Compactness.CountablyCompact
public import Mathlib.Topology.Constructions
public import Mathlib.Topology.ContinuousMap.SecondCountableSpace
public import Mathlib.Topology.ExtremallyDisconnected
import Mathlib.Topology.LocallyFinite
import Mathlib.Topology.MetricSpace.ProperSpace.Real
public import Mathlib.Topology.MetricSpace.Pseudo.Lemmas
import Mathlib.Topology.MetricSpace.Thickening
import Mathlib.Topology.Order.Basic
public import Mathlib.Topology.Order.Compact
import Mathlib.Topology.Order.IntermediateValue
public import Mathlib.Topology.PartitionOfUnity
public import Mathlib.Topology.Separation.PerfectlyNormal
public import Mathlib.Topology.UnitInterval

/-!
# `TopologyByExample.Theorems.SparseTwin003`

Sparse DAG bundle of 10 module(s) preserving tree sparsity for parallel builds.

This file was consolidated by Antigravity (Google's AI model) working under the
direction of David R. MacIver, who reviews it and is responsible for it.
-/


-- Source: TopologyByExample.Theorems.AlexandrovGroup
section _Consolidated_001

/-!
# Alexandrov-discrete topological groups are extremally disconnected

In any Alexandrov-discrete topological group `G`, the intersection `H` of all open neighbourhoods
of `1` is an open subgroup of `G`, hence clopen. Every open set is a union of left cosets of `H`,
so every open set is also closed; in particular, the closure of every open set is open, so `G` is
extremally disconnected.

This file was written by Antigravity (Google's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public section

open Filter Set Topology TopologicalSpace

namespace TopologyByExample

/-- In an Alexandrov-discrete topological group, every open set is closed. -/
theorem isClosed_of_isOpen_of_alexandrovDiscrete_isTopologicalGroup
    {G : Type*} [Group G] [TopologicalSpace G] [IsTopologicalGroup G] [AlexandrovDiscrete G]
    {U : Set G} (hUo : IsOpen U) : IsClosed U := by
  let H : Set G := ⋂₀ {V : Set G | IsOpen V ∧ (1 : G) ∈ V}
  have hHo : IsOpen H := isOpen_sInter fun _ h ↦ h.1
  have h1H : (1 : G) ∈ H := mem_sInter.mpr fun _ h ↦ h.2
  have hHsub : ∀ V : Set G, IsOpen V → (1 : G) ∈ V → H ⊆ V := fun V hVo h1V ↦
    sInter_subset_of_mem ⟨hVo, h1V⟩
  have hHinv : ∀ x ∈ H, x⁻¹ ∈ H := by
    intro x hx
    have hV : IsOpen (Inv.inv ⁻¹' H) := hHo.preimage continuous_inv
    have h1V : (1 : G) ∈ Inv.inv ⁻¹' H := by simpa using h1H
    exact hHsub _ hV h1V hx
  rw [← isOpen_compl_iff, isOpen_iff_mem_nhds]
  intro g hg
  let C : Set G := (fun x ↦ g⁻¹ * x) ⁻¹' H
  have hCo : IsOpen C := hHo.preimage (continuous_const.mul continuous_id)
  have hgC : g ∈ C := by simpa [C] using h1H
  refine mem_of_superset (hCo.mem_nhds hgC) fun y hy hyU ↦ ?_
  have hU'o : IsOpen ((fun x ↦ y * x) ⁻¹' U) := hUo.preimage (continuous_const.mul continuous_id)
  have h1U' : (1 : G) ∈ (fun x ↦ y * x) ⁻¹' U := by simpa using hyU
  have hinv_mem : y⁻¹ * g ∈ H := by
    have h1 : (g⁻¹ * y)⁻¹ ∈ H := hHinv _ hy
    simpa [mul_inv_rev] using h1
  have hgU : y * (y⁻¹ * g) ∈ U := hHsub _ hU'o h1U' hinv_mem
  simp only [mul_inv_cancel_left] at hgU
  exact hg hgU

/-- Every Alexandrov-discrete topological group is extremally disconnected. -/
theorem extremallyDisconnected_of_alexandrovDiscrete_isTopologicalGroup
    {G : Type*} [Group G] [TopologicalSpace G] [IsTopologicalGroup G] [AlexandrovDiscrete G] :
    ExtremallyDisconnected G where
  open_closure U hUo := by
    rw [(isClosed_of_isOpen_of_alexandrovDiscrete_isTopologicalGroup hUo).closure_eq]
    exact hUo

end TopologyByExample

end
end _Consolidated_001

-- Source: TopologyByExample.Theorems.ArcLikeApproximation
section _Consolidated_002

/-!
# Small fibers and approximate factorization through an interval

A compact-domain map with small fibers has uniform small preimages of
sufficiently small target sets. A continuous interval-valued function can be
approximated through any sufficiently small-fiber interval quotient. The
approximating function is constructed from a finite partition of unity.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public section
noncomputable section

open Set Topology unitInterval
open scoped BigOperators

namespace TopologyByExample.ArcLike

/-- Fibers have pairwise distances strictly less than the specified scale. -/
def HasSmallFibers {X Y : Type*} [PseudoMetricSpace X] (f : X → Y) (ε : ℝ) : Prop :=
  ∀ x y, f x = f y → dist x y < ε

/-- Small fibers on a compact domain have uniform small inverse images of close target pairs. -/
theorem HasSmallFibers.exists_uniform_control {X Y : Type*} [MetricSpace X]
    [CompactSpace X] [MetricSpace Y] {f : X → Y} {ε : ℝ}
    (hf : Continuous f) (hsmall : HasSmallFibers f ε) :
    ∃ δ > 0, ∀ x y, dist (f x) (f y) < δ → dist x y < ε := by
  let K : Set (X × X) := {p | ε ≤ dist p.1 p.2}
  have hK : IsCompact K :=
    (isClosed_le continuous_const (continuous_fst.dist continuous_snd)).isCompact
  by_cases hne : K.Nonempty
  · obtain ⟨p, hp, _, hmin⟩ := hK.exists_sInf_image_eq_and_le hne
      ((hf.comp continuous_fst).dist (hf.comp continuous_snd)).continuousOn
    have hpos : 0 < dist (f p.1) (f p.2) := by
      apply dist_pos.mpr
      intro he
      exact not_lt_of_ge hp (hsmall p.1 p.2 he)
    refine ⟨dist (f p.1) (f p.2), hpos, fun x y hxy ↦ ?_⟩
    by_contra h
    exact not_lt_of_ge (hmin (x, y) (not_lt.mp h)) hxy
  · refine ⟨1, zero_lt_one, fun x y _ ↦ ?_⟩
    by_contra h
    exact hne ⟨(x, y), not_lt.mp h⟩

/-- A function with uniformly small variation on fibers can be approximated
through an interval map. -/
theorem exists_approximate_factor_of_fiber_variation {X : Type*} [TopologicalSpace X]
    [CompactSpace X] (g h : C(X, I)) (hh : Function.Surjective h) {η : ℝ} (hη : 0 < η)
    (hvar : ∀ x y, h x = h y → dist (g x) (g y) < η / 2) :
    ∃ f : C(I, I), ∀ x, dist (g x) (f (h x)) < η := by
  classical
  choose a ha using hh
  let U : I → Set I := fun y ↦
    (h '' {x | η / 2 ≤ dist (g x) (g (a y))})ᶜ
  have hU (y : I) : IsOpen (U y) :=
    (h.continuous.isClosedMap _ (isClosed_le continuous_const
      (g.continuous.dist continuous_const))).isOpen_compl
  have hyU (y : I) : y ∈ U y := by
    rintro ⟨x, hx, he⟩
    exact not_lt_of_ge hx (hvar x (a y) (he.trans (ha y).symm))
  obtain ⟨T, hT⟩ := isCompact_univ.elim_finite_subcover U hU
    (fun y _ ↦ mem_iUnion.mpr ⟨y, hyU y⟩)
  let V : T → Set I := fun y ↦ U y.val
  have hV : (univ : Set I) ⊆ ⋃ y : T, V y := by
    intro y hy
    obtain ⟨z, hz, hyz⟩ := mem_iUnion₂.mp (hT hy)
    exact mem_iUnion.mpr ⟨⟨z, hz⟩, hyz⟩
  obtain ⟨ρ, hρ⟩ := PartitionOfUnity.exists_isSubordinate isClosed_univ V (fun y ↦ hU y) hV
  have hsum (y : I) : ∑ i : T, ρ i y = 1 := by
    simpa only [finsum_eq_sum_of_fintype] using ρ.sum_eq_one (mem_univ y)
  let F : I → ℝ := fun y ↦ ∑ i : T, ρ i y * (g (a i.val) : ℝ)
  have hF : Continuous F := continuous_finsetSum _ fun i _ ↦
    (ρ i).continuous.mul continuous_const
  have hFI (y : I) : F y ∈ I := by
    constructor
    · exact Finset.sum_nonneg fun i _ ↦ mul_nonneg (ρ.nonneg i y) (g (a i.val)).property.1
    · calc
        F y ≤ ∑ i : T, ρ i y * 1 := Finset.sum_le_sum fun i _ ↦
          mul_le_mul_of_nonneg_left (g (a i.val)).property.2 (ρ.nonneg i y)
        _ = 1 := by simpa using hsum y
  refine ⟨⟨fun y ↦ ⟨F y, hFI y⟩, hF.subtype_mk _⟩, fun x ↦ ?_⟩
  change |(g x : ℝ) - F (h x)| < η
  have hbound (i : T) :
      |ρ i (h x) * ((g x : ℝ) - g (a i.val))| ≤ ρ i (h x) * (η / 2) := by
    by_cases hz : ρ i (h x) = 0
    · simp [hz]
    · have hmem : h x ∈ U i.val := hρ i (subset_tsupport _ (by exact hz))
      have hdist : dist (g x) (g (a i.val)) < η / 2 := by
        by_contra he
        exact hmem ⟨x, not_lt.mp he, rfl⟩
      rw [abs_mul, abs_of_nonneg (ρ.nonneg i (h x))]
      exact mul_le_mul_of_nonneg_left hdist.le (ρ.nonneg i (h x))
  calc
    |(g x : ℝ) - F (h x)| = |∑ i : T, ρ i (h x) * ((g x : ℝ) - g (a i.val))| := by
      congr 1
      simp only [mul_sub, Finset.sum_sub_distrib, ← Finset.sum_mul, hsum, one_mul, F]
    _ ≤ ∑ i : T, |ρ i (h x) * ((g x : ℝ) - g (a i.val))| := Finset.abs_sum_le_sum_abs _ _
    _ ≤ ∑ i : T, ρ i (h x) * (η / 2) := Finset.sum_le_sum fun i _ ↦ hbound i
    _ = η / 2 := by rw [← Finset.sum_mul, hsum, one_mul]
    _ < η := half_lt_self hη

/-- Every continuous interval-valued map on a compact metric space factors approximately through
all sufficiently small-fiber continuous interval surjections. -/
theorem exists_approximate_interval_factor {X : Type*} [MetricSpace X] [CompactSpace X]
    (g : C(X, I)) {η : ℝ} (hη : 0 < η) :
    ∃ ε > 0, ∀ h : C(X, I), Function.Surjective h → HasSmallFibers h ε →
      ∃ f : C(I, I), ∀ x, dist (g x) (f (h x)) < η := by
  obtain ⟨ε, hε, hg⟩ := Metric.uniformContinuous_iff.mp
    (CompactSpace.uniformContinuous_of_continuous g.continuous) (η / 2) (half_pos hη)
  refine ⟨ε, hε, fun h hh hsmall ↦ exists_approximate_factor_of_fiber_variation g h hh hη ?_⟩
  intro x y he
  exact hg (hsmall x y he)

end TopologyByExample.ArcLike

end
end
end _Consolidated_002

-- Source: TopologyByExample.Theorems.BlockPermutations
section _Consolidated_003

/-!
# Permutations of `ℕ` with prescribed cycle lengths

For `l : ℕ → ℕ` the permutation `blockPerm l` of `ℕ` is obtained by identifying `ℕ` with the
disjoint union of the blocks `Fin (l m + 1)` (`m : ℕ`) and rotating each block by one step. Its
orbits are exactly the images of the blocks, so it has one cycle of length `l m + 1` for each `m`
and no other cycles.

## Main results

* `BlockPerm.ncard_orb_blockPerm`: the orbit of a point of the `m`-th block has `l m + 1`
  elements.
* `BlockPerm.blockPerm_iter`: iterates of `blockPerm l` rotate the block.
* `BlockPerm.exists_block_avoiding`: a finite set misses all but finitely many blocks.

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public section

open Set
open scoped Fin.NatCast Fin.CommRing

namespace TopologyByExample.BlockPerm

/-- The orbit of `x` under the map `f`, as a set of iterates. -/
def orb (f : ℕ → ℕ) (x : ℕ) : Set ℕ := {y | ∃ k, f^[k] x = y}

variable (l : ℕ → ℕ)

/-- The disjoint union of the blocks `Fin (l m + 1)`. -/
abbrev Blk : Type := Σ m : ℕ, Fin (l m + 1)

instance : Infinite (Blk l) :=
  Infinite.of_injective (fun m : ℕ => (⟨m, 0⟩ : Blk l)) fun _ _ h => congrArg Sigma.fst h

/-- An identification of the blocks with `ℕ`. -/
noncomputable def enc : Blk l ≃ ℕ :=
  haveI : Denumerable (Blk l) := Denumerable.ofEncodableOfInfinite _
  Denumerable.eqv _

/-- Rotation of every block by one step. -/
def rot : Equiv.Perm (Blk l) :=
  Equiv.sigmaCongrRight fun m => Equiv.addRight (1 : Fin (l m + 1))

/-- The permutation of `ℕ` rotating each block `Fin (l m + 1)` by one step. -/
noncomputable def blockPerm : Equiv.Perm ℕ :=
  ((enc l).symm.trans (rot l)).trans (enc l)

variable {l}

theorem blockPerm_enc (m : ℕ) (i : Fin (l m + 1)) :
    blockPerm l (enc l ⟨m, i⟩) = enc l ⟨m, i + 1⟩ := by
  simp [blockPerm, rot]

theorem blockPerm_iter (k m : ℕ) (i : Fin (l m + 1)) :
    (⇑(blockPerm l))^[k] (enc l ⟨m, i⟩) = enc l ⟨m, i + (k : Fin (l m + 1))⟩ := by
  induction k with
  | zero => simp
  | succ k ih =>
    rw [Function.iterate_succ_apply', ih, blockPerm_enc]
    congr 2
    push_cast
    exact add_assoc _ _ _

theorem enc_injective_snd {m : ℕ} {i j : Fin (l m + 1)} (h : enc l ⟨m, i⟩ = enc l ⟨m, j⟩) :
    i = j := by
  have := (enc l).injective h
  exact eq_of_heq (Sigma.mk.inj_iff.1 this).2

/-- The orbit of a point of the `m`-th block is the image of that block. -/
theorem orb_blockPerm (m : ℕ) (i : Fin (l m + 1)) :
    orb (blockPerm l) (enc l ⟨m, i⟩) = range (fun j : Fin (l m + 1) => enc l ⟨m, j⟩) := by
  ext y
  constructor
  · rintro ⟨k, rfl⟩
    exact ⟨_, by rw [blockPerm_iter]⟩
  · rintro ⟨j, rfl⟩
    refine ⟨(j - i).val, ?_⟩
    rw [blockPerm_iter, Fin.cast_val_eq_self]
    simp

theorem ncard_orb_blockPerm (m : ℕ) (i : Fin (l m + 1)) :
    (orb (blockPerm l) (enc l ⟨m, i⟩)).ncard = l m + 1 := by
  rw [orb_blockPerm, ← Set.image_univ,
    Set.ncard_image_of_injective _ (fun a b h => enc_injective_snd h), Set.ncard_univ,
    Nat.card_eq_fintype_card, Fintype.card_fin]

/-- Every point lies in some block. -/
theorem exists_enc (x : ℕ) : ∃ (m : ℕ) (i : Fin (l m + 1)), x = enc l ⟨m, i⟩ :=
  ⟨((enc l).symm x).1, ((enc l).symm x).2, by simp⟩

/-- If the block lengths `l m + 1` for `m` in an infinite set `M` do not divide `k`, then the
`k`-th iterate of `blockPerm l` moves infinitely many points. -/
theorem infinite_moved {k : ℕ} {M : Set ℕ} (hM : M.Infinite)
    (hnd : ∀ m ∈ M, ¬ (l m + 1) ∣ k) : {n | (⇑(blockPerm l))^[k] n ≠ n}.Infinite := by
  have hinj : Function.Injective (fun m : ℕ => enc l ⟨m, 0⟩) := fun a b h => by
    have := (enc l).injective h
    exact (Sigma.mk.inj_iff.1 this).1
  refine ((hM.image hinj.injOn).mono ?_)
  rintro _ ⟨m, hm, rfl⟩
  intro h
  rw [blockPerm_iter] at h
  have := enc_injective_snd h
  have h2 : ((k : ℕ) : Fin (l m + 1)) = 0 := by simpa using this
  exact hnd m hm (Fin.natCast_eq_zero.1 h2)

/-- A finite set misses all the blocks with index in a given infinite set, up to finitely many
exceptions. -/
theorem exists_block_avoiding {F : Set ℕ} (hF : F.Finite) {M : Set ℕ} (hM : M.Infinite) :
    ∃ m ∈ M, ∀ j : Fin (l m + 1), enc l ⟨m, j⟩ ∉ F := by
  have hB : {m | ∃ j : Fin (l m + 1), enc l ⟨m, j⟩ ∈ F}.Finite := by
    refine (hF.image fun y => ((enc l).symm y).1).subset ?_
    rintro m ⟨j, hj⟩
    exact ⟨_, hj, by simp⟩
  obtain ⟨m, hmM, hmB⟩ := (hM.sdiff hB).nonempty
  exact ⟨m, hmM, fun j hj => hmB ⟨j, hj⟩⟩

/-- The cycle structure of `blockPerm l` when `l` is injective: every point is periodic, every
orbit has size `l m + 1` for some `m`, and for each such size there is a single orbit. -/
theorem blockPerm_spectrum (hl : Function.Injective l) :
    (∀ x : ℕ, ∃ k : ℕ, 0 < k ∧ (⇑(blockPerm l))^[k] x = x) ∧
    (∀ x : ℕ, ∃ m, (orb (blockPerm l) x).ncard = l m + 1) ∧
    ∀ m : ℕ, ∃ x : ℕ, (orb (blockPerm l) x).ncard = l m + 1 ∧
      ∀ z : ℕ, (orb (blockPerm l) z).ncard = l m + 1 → ∃ k : ℕ, (⇑(blockPerm l))^[k] x = z := by
  refine ⟨?_, ?_, ?_⟩
  · intro x
    obtain ⟨m, i, rfl⟩ := exists_enc (l := l) x
    refine ⟨l m + 1, Nat.succ_pos _, ?_⟩
    rw [blockPerm_iter]
    simp
  · intro x
    obtain ⟨m, i, rfl⟩ := exists_enc (l := l) x
    exact ⟨m, ncard_orb_blockPerm m i⟩
  · intro m
    refine ⟨enc l ⟨m, 0⟩, ncard_orb_blockPerm m 0, fun z hz => ?_⟩
    obtain ⟨m', j, rfl⟩ := exists_enc (l := l) z
    rw [ncard_orb_blockPerm] at hz
    obtain rfl : m' = m := hl (by omega)
    have : enc l ⟨m', j⟩ ∈ orb (blockPerm l) (enc l ⟨m', 0⟩) := by
      rw [orb_blockPerm]
      exact ⟨j, rfl⟩
    exact this

end TopologyByExample.BlockPerm

end
end _Consolidated_003

-- Source: TopologyByExample.Theorems.ClosureComplementWords
section _Consolidated_004

/-!
# The fourteen closure–complement words

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public section
open Set
namespace TopologyByExample.ClosureComplementWords
variable {X : Type*} [TopologicalSpace X]

/-- The seven words without a final complement. -/
def positive (A : Set X) : Fin 7 → Set X
  | 0 => A
  | 1 => closure A
  | 2 => interior A
  | 3 => closure (interior A)
  | 4 => interior (closure A)
  | 5 => closure (interior (closure A))
  | 6 => interior (closure (interior A))

/-- Adding an optional final complement gives fourteen candidate words. -/
def word (A : Set X) (p : Fin 7 × Bool) : Set X :=
  if p.2 then (positive A p.1)ᶜ else positive A p.1

/-- Index transition for closure. -/
def closeIndex : Fin 7 → Fin 7
  | 0 => 1 | 1 => 1 | 2 => 3 | 3 => 3 | 4 => 5 | 5 => 5 | 6 => 3

/-- Index transition for interior. -/
def interiorIndex : Fin 7 → Fin 7
  | 0 => 2 | 1 => 4 | 2 => 2 | 3 => 6 | 4 => 4 | 5 => 4 | 6 => 6

/-- Closure preserves the seven positive words. -/
theorem closure_positive (A : Set X) (i : Fin 7) :
    closure (positive A i) = positive A (closeIndex i) := by
  fin_cases i <;> simp [positive, closeIndex]

/-- Interior preserves the seven positive words. -/
theorem interior_positive (A : Set X) (i : Fin 7) :
    interior (positive A i) = positive A (interiorIndex i) := by
  fin_cases i <;> simp [positive, interiorIndex]

/-- Sets obtainable by finitely many closures and complements. -/
inductive Reachable (A : Set X) : Set X → Prop
  | base : Reachable A A
  | close {B} : Reachable A B → Reachable A (closure B)
  | compl {B} : Reachable A B → Reachable A Bᶜ

/-- Interior is expressible using complement, closure, and complement. -/
theorem Reachable.interior {A B : Set X} (h : Reachable A B) : Reachable A (interior B) := by
  simpa only [closure_compl, compl_compl] using h.compl.close.compl

/-- Every positive word is reachable. -/
theorem reachable_positive (A : Set X) (i : Fin 7) : Reachable A (positive A i) := by
  have h := Reachable.base (A := A)
  fin_cases i
  · exact h
  · exact h.close
  · exact h.interior
  · exact h.interior.close
  · exact h.close.interior
  · exact h.close.interior.close
  · exact h.interior.close.interior

/-- Every one of the fourteen words is reachable. -/
theorem reachable_word (A : Set X) (p : Fin 7 × Bool) : Reachable A (word A p) := by
  rcases p with ⟨i, b⟩
  cases b
  · exact reachable_positive A i
  · exact (reachable_positive A i).compl

/-- Complement stays within the fourteen-word family. -/
theorem compl_word (A : Set X) (i : Fin 7) (b : Bool) :
    (word A (i, b))ᶜ = word A (i, !b) := by
  cases b <;> simp [word]

/-- Closure stays within the fourteen-word family. -/
theorem closure_word (A : Set X) (i : Fin 7) (b : Bool) :
    closure (word A (i, b)) = word A (if b then interiorIndex i else closeIndex i, b) := by
  cases b <;> simp [word, closure_positive, closure_compl, interior_positive]

/-- These fourteen words exhaust all iterated closures and complements. -/
theorem reachable_iff (A B : Set X) : Reachable A B ↔ B ∈ range (word A) := by
  constructor
  · intro h
    induction h with
    | base => exact ⟨(0, false), rfl⟩
    | @close B h ih =>
      obtain ⟨⟨i, b⟩, rfl⟩ := ih
      exact ⟨(if b then interiorIndex i else closeIndex i, b), (closure_word A i b).symm⟩
    | @compl B h ih =>
      obtain ⟨⟨i, b⟩, rfl⟩ := ih
      exact ⟨(i, !b), (compl_word A i b).symm⟩
  · rintro ⟨p, rfl⟩
    exact reachable_word A p

end TopologyByExample.ClosureComplementWords

end
end _Consolidated_004

-- Source: TopologyByExample.Theorems.ContinuousMapSecondCountable
section _Consolidated_005

/-!
# Countability of spaces of continuous maps

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public section
namespace TopologyByExample
open TopologicalSpace

/-- Continuous maps from a locally compact second-countable space to a second-countable
space form a second-countable separable space in the compact-open topology. -/
theorem continuousMap_secondCountable_separable {X Y : Type*}
    [TopologicalSpace X] [TopologicalSpace Y] [SecondCountableTopology X]
    [LocallyCompactSpace X] [SecondCountableTopology Y] :
    SecondCountableTopology C(X, Y) ∧ SeparableSpace C(X, Y) :=
  ⟨inferInstance, inferInstance⟩

end TopologyByExample

end
end _Consolidated_005

-- Source: TopologyByExample.Theorems.IntervalGaps
section _Consolidated_006

/-!
# Endpoints of gaps in a closed subset of the interval

A closed subset containing both endpoints has a nearest point on each side
of every interval point. Outside the closed subset these are the endpoints
of a complementary interval and are constant throughout that gap.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public section
noncomputable section

open Set

namespace TopologyByExample.Peano

/-- A closed subset of the unit interval containing its two endpoints. -/
structure IntervalClosedSet where
  /-- The subset, viewed in the real line. -/
  carrier : Set ℝ
  /-- The subset is closed. -/
  isClosed : IsClosed carrier
  /-- All its points lie in the unit interval. -/
  subset_unitInterval : carrier ⊆ unitInterval
  /-- The left endpoint is present. -/
  zero_mem : 0 ∈ carrier
  /-- The right endpoint is present. -/
  one_mem : 1 ∈ carrier

namespace IntervalClosedSet

variable (C : IntervalClosedSet)

/-- The carrier is compact. -/
theorem isCompact : IsCompact C.carrier :=
  isCompact_Icc.of_isClosed_subset C.isClosed C.subset_unitInterval

instance : CompactSpace C.carrier := isCompact_iff_compactSpace.mp C.isCompact

/-- The part of the closed subset to the left of an interval point is compact. -/
theorem isCompact_left (t : unitInterval) : IsCompact (C.carrier ∩ Iic (t : ℝ)) :=
  C.isCompact.inter_right isClosed_Iic

/-- The part of the closed subset to the right of an interval point is compact. -/
theorem isCompact_right (t : unitInterval) : IsCompact (C.carrier ∩ Ici (t : ℝ)) :=
  C.isCompact.inter_right isClosed_Ici

/-- Zero witnesses nonemptiness on the left. -/
theorem nonempty_left (t : unitInterval) : (C.carrier ∩ Iic (t : ℝ)).Nonempty :=
  ⟨0, C.zero_mem, t.property.1⟩

/-- One witnesses nonemptiness on the right. -/
theorem nonempty_right (t : unitInterval) : (C.carrier ∩ Ici (t : ℝ)).Nonempty :=
  ⟨1, C.one_mem, t.property.2⟩

/-- The nearest point of the closed subset on the left. -/
def left (t : unitInterval) : C.carrier :=
  ⟨sSup (C.carrier ∩ Iic (t : ℝ)), ((C.isCompact_left t).sSup_mem (C.nonempty_left t)).1⟩

/-- The nearest point of the closed subset on the right. -/
def right (t : unitInterval) : C.carrier :=
  ⟨sInf (C.carrier ∩ Ici (t : ℝ)), ((C.isCompact_right t).sInf_mem (C.nonempty_right t)).1⟩

/-- The left endpoint precedes the interval point. -/
theorem left_le (t : unitInterval) : (C.left t : ℝ) ≤ t :=
  ((C.isCompact_left t).sSup_mem (C.nonempty_left t)).2

/-- The right endpoint follows the interval point. -/
theorem le_right (t : unitInterval) : (t : ℝ) ≤ C.right t :=
  ((C.isCompact_right t).sInf_mem (C.nonempty_right t)).2

/-- Every carrier point on the left lies before the selected left endpoint. -/
theorem le_left {t : unitInterval} {x : ℝ} (hx : x ∈ C.carrier) (hxt : x ≤ t) :
    x ≤ C.left t := le_csSup (C.isCompact_left t).bddAbove ⟨hx, hxt⟩

/-- Every carrier point on the right lies after the selected right endpoint. -/
theorem right_le {t : unitInterval} {x : ℝ} (hx : x ∈ C.carrier) (htx : (t : ℝ) ≤ x) :
    (C.right t : ℝ) ≤ x := csInf_le (C.isCompact_right t).bddBelow ⟨hx, htx⟩

/-- At a carrier point the selected left endpoint is the point itself. -/
theorem left_eq {t : unitInterval} (ht : (t : ℝ) ∈ C.carrier) : (C.left t : ℝ) = t :=
  le_antisymm (C.left_le t) (C.le_left ht le_rfl)

/-- At a carrier point the selected right endpoint is the point itself. -/
theorem right_eq {t : unitInterval} (ht : (t : ℝ) ∈ C.carrier) : (C.right t : ℝ) = t :=
  le_antisymm (C.right_le ht le_rfl) (C.le_right t)

/-- Outside the closed subset the left endpoint is strictly earlier. -/
theorem left_lt {t : unitInterval} (ht : (t : ℝ) ∉ C.carrier) : (C.left t : ℝ) < t :=
  lt_of_le_of_ne (C.left_le t) (fun he ↦ ht (he ▸ (C.left t).property))

/-- Outside the closed subset the right endpoint is strictly later. -/
theorem lt_right {t : unitInterval} (ht : (t : ℝ) ∉ C.carrier) : (t : ℝ) < C.right t :=
  lt_of_le_of_ne (C.le_right t) (fun he ↦ ht (he.symm ▸ (C.right t).property))

/-- The open interval between the selected endpoints contains no carrier point. -/
theorem not_mem_between (t : unitInterval) {x : ℝ}
    (hx : x ∈ Ioo (C.left t : ℝ) (C.right t : ℝ)) : x ∉ C.carrier := by
  intro hxC
  rcases le_total x (t : ℝ) with h | h
  · exact (not_lt_of_ge (C.le_left hxC h)) hx.1
  · exact (not_lt_of_ge (C.right_le hxC h)) hx.2

/-- The selected left endpoint is constant throughout a complementary interval. -/
theorem left_eq_of_between {t s : unitInterval}
    (hs : (s : ℝ) ∈ Ioo (C.left t : ℝ) (C.right t : ℝ)) : C.left s = C.left t := by
  apply Subtype.ext
  apply le_antisymm
  · by_contra h
    exact C.not_mem_between t ⟨not_le.mp h, (C.left_le s).trans_lt hs.2⟩ (C.left s).property
  · exact C.le_left (C.left t).property hs.1.le

/-- The selected right endpoint is constant throughout a complementary interval. -/
theorem right_eq_of_between {t s : unitInterval}
    (hs : (s : ℝ) ∈ Ioo (C.left t : ℝ) (C.right t : ℝ)) : C.right s = C.right t := by
  apply Subtype.ext
  apply le_antisymm
  · exact C.right_le (C.right t).property hs.2.le
  · by_contra h
    exact C.not_mem_between t ⟨hs.1.trans_le (C.le_right s), not_le.mp h⟩ (C.right s).property

/-- Overlapping complementary intervals have the same endpoints. -/
theorem endpoints_eq_of_overlap {t s : unitInterval} {x : ℝ}
    (hxt : x ∈ Ioo (C.left t : ℝ) (C.right t : ℝ))
    (hxs : x ∈ Ioo (C.left s : ℝ) (C.right s : ℝ)) :
    C.left t = C.left s ∧ C.right t = C.right s := by
  have hxI : x ∈ unitInterval :=
    ⟨(C.subset_unitInterval (C.left t).property).1.trans hxt.1.le,
      hxt.2.le.trans (C.subset_unitInterval (C.right t).property).2⟩
  let u : unitInterval := ⟨x, hxI⟩
  exact ⟨(C.left_eq_of_between (s := u) hxt).symm.trans (C.left_eq_of_between hxs),
    (C.right_eq_of_between (s := u) hxt).symm.trans (C.right_eq_of_between hxs)⟩

end IntervalClosedSet
end TopologyByExample.Peano

end
end
end _Consolidated_006

-- Source: TopologyByExample.Theorems.OmegaBounded
section _Consolidated_007

/-!
# ω-bounded spaces

A topological space `X` is *ω-bounded* if the closure of every countable subset of `X` is
compact. Mathlib has no name for this property, and we do not introduce one: following the
project's content, we state it as `∀ s : Set X, s.Countable → IsCompact (closure s)`.

## Main statements

* `TopologyByExample.countablyCompactSpace_of_omegaBounded`: an ω-bounded space is countably
  compact.
* `TopologyByExample.omegaBounded_pi`: a product of ω-bounded spaces, over any index type, is
  ω-bounded; `TopologyByExample.omegaBounded_pi_nat` is the case of a countable power `ℕ → X`.
* `TopologyByExample.omegaBounded_of_countable_bddAbove`: a linear order with the order topology
  in which closed intervals are compact, with a least element, is ω-bounded as soon as every
  countable set is bounded above.

(`TopologyByExample.compactSpace_of_separableSpace_of_omegaBounded`, in
`TopologyByExample.Theorems.Compactness`, is the remaining fact: a separable ω-bounded space is
compact.)

## Tags

ω-bounded, countably compact, product, order topology

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public section

open Filter Set Topology

namespace TopologyByExample

variable {X : Type*} [TopologicalSpace X]

/-- An ω-bounded space is countably compact: the closure of the range of a sequence is compact,
so the sequence has a cluster point in it. -/
theorem countablyCompactSpace_of_omegaBounded
    (h : ∀ s : Set X, s.Countable → IsCompact (closure s)) : CountablyCompactSpace X := by
  refine ⟨isCountablyCompact_iff_seq_clusterPt.2 fun x _ ↦ ?_⟩
  obtain ⟨a, -, ha⟩ := h _ (countable_range x) (f := map x atTop)
    (le_principal_iff.2 (mem_map.2 (univ_mem' fun n ↦
      show x n ∈ closure (range x) from subset_closure (mem_range_self n))))
  exact ⟨a, mem_univ a, ha⟩

/-- A product of ω-bounded spaces is ω-bounded: the closure of a countable set `s` lies in the
product of the closures of its projections, which is compact by Tychonoff's theorem. -/
theorem omegaBounded_pi {ι : Type*} {Y : ι → Type*} [∀ i, TopologicalSpace (Y i)]
    (h : ∀ i, ∀ s : Set (Y i), s.Countable → IsCompact (closure s)) :
    ∀ s : Set (∀ i, Y i), s.Countable → IsCompact (closure s) := fun _ hs ↦
  (isCompact_univ_pi fun i ↦ h i _ (hs.image (Function.eval i))).of_isClosed_subset
    isClosed_closure <| closure_minimal
      (fun _ hx i _ ↦ subset_closure (mem_image_of_mem (Function.eval i) hx))
      (isClosed_set_pi fun _ _ ↦ isClosed_closure)

/-- A countable power of an ω-bounded space is ω-bounded. -/
theorem omegaBounded_pi_nat (h : ∀ s : Set X, s.Countable → IsCompact (closure s)) :
    ∀ s : Set (ℕ → X), s.Countable → IsCompact (closure s) :=
  omegaBounded_pi fun _ ↦ h

/-- A linear order with the order topology (more generally, with closed rays `Set.Iic b`), with a
least element and compact closed intervals, in which every countable set is bounded above, is
ω-bounded: the closure of a countable set bounded above by `b` is a closed subset of the
compact interval `[⊥, b]`. -/
theorem omegaBounded_of_countable_bddAbove {α : Type*} [LinearOrder α] [OrderBot α]
    [TopologicalSpace α] [ClosedIicTopology α] [CompactIccSpace α]
    (h : ∀ s : Set α, s.Countable → BddAbove s) :
    ∀ s : Set α, s.Countable → IsCompact (closure s) := fun s hs ↦ by
  obtain ⟨b, hb⟩ := h s hs
  exact (Icc_bot (a := b) ▸ isCompact_Icc).of_isClosed_subset isClosed_closure
    (closure_minimal hb isClosed_Iic)

end TopologyByExample

end
end _Consolidated_007

-- Source: TopologyByExample.Theorems.OrdinalEndpoints
section _Consolidated_008

/-!
# Cofinality-one points below an uncountable-cofinality endpoint

Adding `ω₁` to a strict lower bound stays below any endpoint of uncountable
cofinality, with equality allowed. This supplies points of the original Rudin
space densely below the unrestricted endpoints of its realcompactification.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public section

open scoped Cardinal Ordinal

namespace TopologyByExample

/-- A strict lower bound plus `ω₁` stays below an endpoint of uncountable cofinality. -/
theorem add_omegaOne_le_of_uncountable_cofinality {a b : Ordinal.{0}}
    (hab : a < b) (hb : ℵ₀ < b.cof) : a + ω₁ ≤ b := by
  have hsub : b - a ≠ 0 := by
    intro he
    have h := Ordinal.add_sub_cancel_of_le hab.le
    rw [he, add_zero] at h
    exact hab.ne h
  have hc : (b - a).cof = b.cof := by
    rw [← Ordinal.cof_add a hsub, Ordinal.add_sub_cancel_of_le hab.le]
  have hle : ω₁ ≤ b - a := by
    have h := (Cardinal.ord_le_ord.2 (Cardinal.aleph_one_le_iff.2 hb)).trans
      (hc ▸ Ordinal.ord_cof_le (b - a))
    simpa only [Cardinal.ord_aleph] using h
  calc
    a + ω₁ ≤ a + (b - a) := add_le_add_right hle a
    _ = b := Ordinal.add_sub_cancel_of_le hab.le

end TopologyByExample

end
end _Consolidated_008

-- Source: TopologyByExample.Theorems.PerfectSecondCountableProduct
section _Consolidated_009

/-!
# Closed G-delta sets in products with a second countable factor

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public section
open Set Topology TopologicalSpace
namespace TopologyByExample

/-- If closed sets in both factors are G-delta and the second factor is second
countable, every closed set in the product is G-delta. -/
theorem isGδ_closed_prod_of_secondCountable_right
    {X Y : Type*} [TopologicalSpace X] [TopologicalSpace Y] [SecondCountableTopology Y]
    (hX : ∀ F : Set X, IsClosed F → IsGδ F)
    (hY : ∀ F : Set Y, IsClosed F → IsGδ F)
    {F : Set (X × Y)} (hF : IsClosed F) : IsGδ F := by
  classical
  let U := Fᶜ
  have hU : IsOpen U := hF.isOpen_compl
  obtain ⟨B, hBc, _, hB⟩ := exists_countable_basis Y
  let : Countable B := hBc.to_subtype
  let V (b : B) : Set X := ⋃₀ {a : Set X | IsOpen a ∧ a ×ˢ b.val ⊆ U}
  have hVo (b : B) : IsOpen (V b) := isOpen_sUnion fun _ ha ↦ ha.1
  have hVU (b : B) : V b ×ˢ b.val ⊆ U := by
    rintro ⟨x, y⟩ ⟨hx, hy⟩
    obtain ⟨a, ha, hxa⟩ := mem_sUnion.mp hx
    exact ha.2 ⟨hxa, hy⟩
  have he : U = ⋃ b : B, V b ×ˢ b.val := by
    apply Subset.antisymm
    · rintro ⟨x, y⟩ hxy
      obtain ⟨a, c, ha, hc, hxa, hyc, hac⟩ := isOpen_prod_iff.mp hU x y hxy
      obtain ⟨b, hb, hyb, hbc⟩ := hB.exists_subset_of_mem_open hyc hc
      refine mem_iUnion.mpr ⟨⟨b, hb⟩, ?_, hyb⟩
      exact mem_sUnion.mpr ⟨a, ⟨ha, (prod_mono subset_rfl hbc).trans hac⟩, hxa⟩
    · exact iUnion_subset hVU
  have hg (b : B) : IsGδ (V b ×ˢ b.val)ᶜ := by
    have he' : (V b ×ˢ b.val)ᶜ =
        Prod.fst ⁻¹' (V b)ᶜ ∪ Prod.snd ⁻¹' b.valᶜ := by ext p; simp; tauto
    rw [he']
    exact ((hX _ (hVo b).isClosed_compl).preimage continuous_fst).union
      ((hY _ (hB.isOpen b.property).isClosed_compl).preimage continuous_snd)
  have he' : F = ⋂ b : B, (V b ×ˢ b.val)ᶜ := by
    rw [← compl_iUnion, ← he]
    exact (compl_compl F).symm
  rw [he']
  exact IsGδ.iInter hg

end TopologyByExample

end
end _Consolidated_009

