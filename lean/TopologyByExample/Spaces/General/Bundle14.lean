/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import Mathlib.Analysis.Analytic.IsolatedZeros
public import Mathlib.Analysis.Real.Cardinality
public import Mathlib.Analysis.Real.Sqrt
public import Mathlib.Analysis.SpecialFunctions.Trigonometric.Basic
public import Mathlib.Analysis.SpecialFunctions.Trigonometric.Deriv
public import Mathlib.Analysis.SpecificLimits.Basic
import Mathlib.Data.Fintype.Pigeonhole
public import Mathlib.Data.Nat.Bits
public import Mathlib.Data.Nat.Nth
public import Mathlib.Data.Nat.Pairing
public import Mathlib.Data.Nat.Sqrt
public import Mathlib.LinearAlgebra.Countable
public import Mathlib.Logic.Equiv.Nat
import Mathlib.Tactic.FinCases
public import Mathlib.Topology.Baire.Lemmas
public import Mathlib.Topology.Compactness.Lindelof
public import Mathlib.Topology.Constructions
public import Mathlib.Topology.Constructions.SumProd
public import Mathlib.Topology.Homeomorph.Defs
public import Mathlib.Topology.InductiveDimension.Functions
public import Mathlib.Topology.Instances.Real.Lemmas
public import Mathlib.Topology.MetricSpace.PiNat
public import Mathlib.Topology.Order.Basic
public import Mathlib.Topology.Perfect
public import Mathlib.Topology.WithTopology
public import TopologyByExample.Operators.ConsolidatedPart02
public import TopologyByExample.Spaces.BaireSpace
public import TopologyByExample.Spaces.MooreLSpace.Bundle01
public import TopologyByExample.Theorems.DomainTheory.Bundle02
public import TopologyByExample.Theorems.General.Bundle02
public import TopologyByExample.Theorems.GridProperties
public import TopologyByExample.Theorems.Polish.Bundle04
public import TopologyByExample.Theorems.Polish.Bundle05
public import TopologyByExample.Theorems.Polish.Bundle06
import all TopologyByExample.Theorems.Polish.Bundle06
public import TopologyByExample.Theorems.PolishSpacesBrouwerDim
public import TopologyByExample.Theorems.PolishSpacesCore
import all TopologyByExample.Theorems.PolishSpacesCore
public import TopologyByExample.Theorems.PolishSpacesProperties
public import TopologyByExample.Theorems.SetTheoretic.Bundle01

/-!
# `TopologyByExample.Spaces.General.Bundle14`

Consolidated from 8 module(s) to reduce build overhead.

This file was consolidated by Antigravity (Google's AI model) working under the
direction of David R. MacIver, who reviews it and is responsible for it.
-/
-- Source: TopologyByExample.Spaces.DuncanSpace
section _Consolidated_001

/-!
# Duncan's space and its properties

Consolidated module combining the following components:
- `DuncanSpace`: Duncan's space of integer sequences with asymptotic density
- `DuncanFiniteChanges`: Finite changes to sequences with asymptotic density
- `DuncanInsertions`: Inserting finite dense blocks into Duncan sequences
- `DuncanSourceMetric`: Identification with Duncan's source metric
- `DuncanCategory`: Duncan's space is meagre
- `DuncanClopen`: Clopen sets of Duncan's space
- `DuncanSparse`: Sparse points of Duncan's space
- `DuncanProperties`: Properties of Duncan's space

This file was written by Claude (Anthropic's AI model), Codex (OpenAI's AI model),
and Gemini (Google's AI model) working under the direction of David R. MacIver,
who reviews it and is responsible for it.
-/

@[expose] public section

/-! ## Duncan's space of integer sequences with asymptotic density -/

noncomputable section
open Set Filter Topology TopologicalSpace
namespace TopologyByExample

/-- The number of values of a sequence below a given natural number. -/
def sequenceCountBelow (x : ℕ → ℕ) (n : ℕ) : ℕ := by
  classical
  exact ((Finset.range n).filter fun k ↦ k ∈ range x).card

/-- Duncan's space, realized as the graph of asymptotic density over strictly
increasing sequences of positive integers, with the induced product topology. -/
abbrev DuncanSpace := ↥({p : (ℕ → ℕ) × ℝ | StrictMono p.1 ∧ (∀ i, 0 < p.1 i) ∧
  Tendsto (fun n : ℕ ↦ (sequenceCountBelow p.1 n : ℝ) / n) atTop (𝓝 p.2)})

namespace DuncanSpace

example : SecondCountableTopology DuncanSpace := inferInstance

example : MetrizableSpace DuncanSpace := inferInstance

/-- Forgetting the density coordinate is continuous. -/
theorem continuous_sequence : Continuous (fun x : DuncanSpace ↦ x.val.1) :=
  continuous_fst.comp continuous_subtypeVal

/-- Asymptotic density is continuous on Duncan's space. -/
theorem continuous_density : Continuous (fun x : DuncanSpace ↦ x.val.2) :=
  continuous_snd.comp continuous_subtypeVal

/-- A sequence determines its density, so forgetting that coordinate is injective. -/
theorem sequence_injective : Function.Injective (fun x : DuncanSpace ↦ x.val.1) := by
  intro x y h
  apply Subtype.ext
  apply Prod.ext h
  exact tendsto_nhds_unique x.property.2.2 (by simpa only [h] using y.property.2.2)

/-- Duncan's space is totally separated, since its sequence coordinates separate points. -/
instance : TotallySeparatedSpace DuncanSpace := by
  apply totallySeparatedSpace_iff_exists_isClopen.mpr
  intro x y hxy
  obtain ⟨U, hU, hx, hy⟩ := exists_isClopen_of_totally_separated
    (show x.val.1 ≠ y.val.1 from fun h ↦ hxy (sequence_injective h))
  exact ⟨(fun z : DuncanSpace ↦ z.val.1) ⁻¹' U, hU.preimage continuous_sequence, hx, hy⟩

/-- The first n positive integers are precisely the values below n+1. -/
theorem countBelow_successor (n : ℕ) : sequenceCountBelow (fun i ↦ i + 1) (n + 1) = n := by
  classical
  have heq : (Finset.range (n + 1)).filter (fun k ↦ k ∈ range (fun i : ℕ ↦ i + 1)) =
      (Finset.range (n + 1)).erase 0 := by
    ext k
    simp only [Finset.mem_filter, Finset.mem_range, mem_range, Finset.mem_erase]
    constructor
    · rintro ⟨hk, i, rfl⟩
      exact ⟨by omega, hk⟩
    · rintro ⟨hk, hkn⟩
      exact ⟨hkn, k - 1, by omega⟩
  unfold sequenceCountBelow
  rw [heq]
  simp

/-- The sequence of all positive integers has density one. -/
theorem density_successor :
    Tendsto (fun n : ℕ ↦ (sequenceCountBelow (fun i ↦ i + 1) n : ℝ) / n) atTop (𝓝 1) := by
  apply (tendsto_add_atTop_iff_nat 1).mp
  simpa only [countBelow_successor, Nat.cast_add, Nat.cast_one] using
    (tendsto_natCast_div_add_atTop (1 : ℝ))

/-- The sequence of all positive integers is a point of Duncan's space. -/
def positiveIntegers : DuncanSpace :=
  ⟨(fun i ↦ i + 1, 1), fun _ _ h ↦ by dsimp; omega, fun _ ↦ by dsimp; omega, density_successor⟩

instance : Nonempty DuncanSpace := ⟨positiveIntegers⟩

end DuncanSpace
end TopologyByExample
end

/-! ## Finite changes to sequences with asymptotic density -/

noncomputable section
open Set Filter Topology
namespace TopologyByExample.DuncanSpace

/-- The number of elements of a set of natural numbers below `n`. -/
def setCountBelow (A : Set ℕ) (n : ℕ) : ℕ := by
  classical
  exact ((Finset.range n).filter fun k ↦ k ∈ A).card

/-- Counting the values of a sequence is counting the elements of its range. -/
theorem sequenceCountBelow_eq_setCountBelow (x : ℕ → ℕ) (n : ℕ) :
    sequenceCountBelow x n = setCountBelow (range x) n :=
  rfl

/-- Changing membership only below `M` changes each count by at most `M`. -/
theorem setCountBelow_le_add_of_agree_above {A B : Set ℕ} (M : ℕ)
    (h : ∀ k, M ≤ k → (k ∈ A ↔ k ∈ B)) (n : ℕ) :
    setCountBelow A n ≤ setCountBelow B n + M := by
  classical
  have hs : (Finset.range n).filter (fun k ↦ k ∈ A) ⊆
      (Finset.range n).filter (fun k ↦ k ∈ B) ∪ Finset.range M := by
    intro k hk
    obtain ⟨hkn, hkA⟩ := Finset.mem_filter.mp hk
    by_cases hMk : M ≤ k
    · exact Finset.mem_union_left _ (Finset.mem_filter.mpr ⟨hkn, (h k hMk).mp hkA⟩)
    · exact Finset.mem_union_right _ (Finset.mem_range.mpr (lt_of_not_ge hMk))
  have hc := Finset.card_union_le ((Finset.range n).filter (fun k ↦ k ∈ B)) (Finset.range M)
  exact (Finset.card_le_card hs).trans (by simpa [setCountBelow] using hc)

/-- A set of natural numbers has asymptotic density `δ` when the proportion of its elements below
`n` tends to `δ`. -/
def HasDensity (A : Set ℕ) (δ : ℝ) : Prop :=
  Tendsto (fun n : ℕ ↦ (setCountBelow A n : ℝ) / n) atTop (𝓝 δ)

/-- A change of membership below some bound preserves asymptotic density. -/
theorem HasDensity.of_agree_above {A B : Set ℕ} {δ : ℝ} (hA : HasDensity A δ) (M : ℕ)
    (h : ∀ k, M ≤ k → (k ∈ A ↔ k ∈ B)) : HasDensity B δ := by
  apply Tendsto.congr_dist hA
  have hbound (n : ℕ) : |(setCountBelow A n : ℝ) - setCountBelow B n| ≤ M := by
    have h1 : (setCountBelow A n : ℝ) ≤ setCountBelow B n + M := by
      exact_mod_cast setCountBelow_le_add_of_agree_above M h n
    have h2 : (setCountBelow B n : ℝ) ≤ setCountBelow A n + M := by
      exact_mod_cast setCountBelow_le_add_of_agree_above M (fun k hk ↦ (h k hk).symm) n
    exact abs_le.mpr ⟨by linarith, by linarith⟩
  apply squeeze_zero (fun _ ↦ dist_nonneg) (fun n ↦ ?_)
    (tendsto_const_div_atTop_nhds_zero_nat (M : ℝ))
  rw [Real.dist_eq, ← sub_div, abs_div, abs_of_nonneg (show (0 : ℝ) ≤ n from Nat.cast_nonneg n)]
  exact div_le_div_of_nonneg_right (hbound n) (Nat.cast_nonneg n)

/-- Altering membership only below M changes each counting function by at most M. -/
theorem countBelow_le_add_of_agree_above (x y : ℕ → ℕ) (M : ℕ)
    (h : ∀ k, M ≤ k → (k ∈ range x ↔ k ∈ range y)) (n : ℕ) :
    sequenceCountBelow x n ≤ sequenceCountBelow y n + M :=
  setCountBelow_le_add_of_agree_above M h n

/-- A finite change to the range of an integer sequence preserves asymptotic density. -/
theorem density_of_agree_above (x y : ℕ → ℕ) (M : ℕ)
    (h : ∀ k, M ≤ k → (k ∈ range x ↔ k ∈ range y)) (δ : ℝ)
    (hx : Tendsto (fun n : ℕ ↦ (sequenceCountBelow x n : ℝ) / n) atTop (𝓝 δ)) :
    Tendsto (fun n : ℕ ↦ (sequenceCountBelow y n : ℝ) / n) atTop (𝓝 δ) :=
  HasDensity.of_agree_above hx M h

/-- Delete the Nth term of an increasing sequence. -/
def skipTerm (x : ℕ → ℕ) (N i : ℕ) : ℕ := x (if i < N then i else i + 1)

/-- Deleting a term preserves strict increase. -/
theorem strictMono_skipTerm {x : ℕ → ℕ} (hx : StrictMono x) (N : ℕ) :
    StrictMono (skipTerm x N) := by
  intro i j hij
  apply hx
  split_ifs <;> omega

/-- Deleting a term removes exactly that value from the range. -/
theorem range_skipTerm {x : ℕ → ℕ} (hx : StrictMono x) (N : ℕ) :
    range (skipTerm x N) = range x \ {x N} := by
  ext k
  constructor
  · rintro ⟨i, rfl⟩
    refine ⟨mem_range_self _, ?_⟩
    change x (if i < N then i else i + 1) ≠ x N
    intro he
    have hi := hx.injective he
    split_ifs at hi <;> omega
  · rintro ⟨⟨i, rfl⟩, hi⟩
    have hin : i ≠ N := fun h ↦ hi (by simp [h])
    by_cases h : i < N
    · exact ⟨i, by simp [skipTerm, h]⟩
    · refine ⟨i - 1, ?_⟩
      have h' : ¬i - 1 < N := by omega
      simp only [skipTerm, ite_eq_right h']
      congr 1
      omega

/-- Deleting one term gives another point with the same density. -/
def deleteTerm (x : DuncanSpace) (N : ℕ) : DuncanSpace := by
  refine ⟨(skipTerm x.val.1 N, x.val.2), strictMono_skipTerm x.property.1 N,
    fun i ↦ x.property.2.1 _, ?_⟩
  apply density_of_agree_above x.val.1 (skipTerm x.val.1 N) (x.val.1 N + 1)
    (δ := x.val.2) ?_ x.property.2.2
  intro k hk
  rw [range_skipTerm x.property.1]
  simp only [Set.mem_sdiff, mem_singleton_iff]
  have hne : k ≠ x.val.1 N := by omega
  simp [hne]

/-- Deleting a term changes the point. -/
theorem deleteTerm_ne (x : DuncanSpace) (N : ℕ) : deleteTerm x N ≠ x := by
  intro h
  have he := congrArg (fun z : DuncanSpace ↦ z.val.1 N) h
  have hx := x.property.1 (Nat.lt_succ_self N)
  simp [deleteTerm, skipTerm] at he
  exact hx.ne he.symm

/-- Moving the deleted term to infinity converges to the original point. -/
theorem tendsto_deleteTerm (x : DuncanSpace) : Tendsto (deleteTerm x) atTop (𝓝 x) := by
  apply tendsto_subtype_rng.mpr
  apply Filter.Tendsto.prodMk_nhds
  · apply tendsto_pi_nhds.mpr
    intro i
    apply tendsto_const_nhds.congr'
    filter_upwards [eventually_gt_atTop i] with N hN
    simp [skipTerm, hN]
  · exact tendsto_const_nhds

/-- Duncan's space has no isolated points. -/
instance : PerfectSpace DuncanSpace := by
  apply perfectSpace_iff_forall_not_isolated.mpr
  intro x
  have h : Tendsto (deleteTerm x) atTop (𝓝[≠] x) :=
    tendsto_nhdsWithin_iff.mpr ⟨tendsto_deleteTerm x,
      Eventually.of_forall fun N ↦ deleteTerm_ne x N⟩
  exact h.neBot

/-- Delete a finite block of K terms beginning at N. -/
def skipBlock (x : ℕ → ℕ) (N K i : ℕ) : ℕ := x (if i < N then i else i + K)

/-- Finite block deletion preserves strict increase. -/
theorem strictMono_skipBlock {x : ℕ → ℕ} (hx : StrictMono x) (N K : ℕ) :
    StrictMono (skipBlock x N K) := by
  intro i j hij
  apply hx
  split_ifs <;> omega

/-- Finite block deletion preserves every sufficiently large value. -/
theorem range_skipBlock_agree_above {x : ℕ → ℕ} (hx : StrictMono x) (N K k : ℕ)
    (hk : x (N + K) ≤ k) : k ∈ range x ↔ k ∈ range (skipBlock x N K) := by
  constructor
  · rintro ⟨i, rfl⟩
    have hi : N + K ≤ i := hx.le_iff_le.mp hk
    refine ⟨i - K, ?_⟩
    have hni : ¬i - K < N := by omega
    simp only [skipBlock, ite_eq_right hni]
    congr 1
    omega
  · rintro ⟨i, rfl⟩
    exact mem_range_self _

/-- A point obtained by deleting a finite block, retaining the same density. -/
def deleteBlock (x : DuncanSpace) (N K : ℕ) : DuncanSpace := by
  refine ⟨(skipBlock x.val.1 N K, x.val.2), strictMono_skipBlock x.property.1 N K,
    fun i ↦ x.property.2.1 _, ?_⟩
  exact density_of_agree_above _ _ (x.val.1 (N + K))
    (range_skipBlock_agree_above x.property.1 N K) _ x.property.2.2

/-- Blocks deleted farther and farther out converge back, regardless of their lengths. -/
theorem tendsto_deleteBlock (x : DuncanSpace) (K : ℕ → ℕ) :
    Tendsto (fun N ↦ deleteBlock x N (K N)) atTop (𝓝 x) := by
  apply tendsto_subtype_rng.mpr
  apply Filter.Tendsto.prodMk_nhds
  · apply tendsto_pi_nhds.mpr
    intro i
    apply tendsto_const_nhds.congr'
    filter_upwards [eventually_gt_atTop i] with N hN
    simp [skipBlock, hN]
  · exact tendsto_const_nhds

/-- No compact subset of Duncan's space is a neighborhood of any point. -/
theorem not_mem_nhds_of_isCompact {C : Set DuncanSpace} (hC : IsCompact C) (x : DuncanSpace) :
    C ∉ 𝓝 x := by
  classical
  have hb (n : ℕ) : ∃ b : ℕ, ∀ z ∈ C, z.val.1 n ≤ b := by
    obtain ⟨b, hb⟩ :=
      (hC.image ((continuous_apply n).comp continuous_sequence)).finite_of_discrete.bddAbove
    exact ⟨b, fun z hz ↦ hb (mem_image_of_mem _ hz)⟩
  choose b hb using hb
  have hout (n : ℕ) : deleteBlock x n (b n + 1) ∉ C := by
    intro hn
    have hle := hb n _ hn
    change x.val.1 (if n < n then n else n + (b n + 1)) ≤ b n at hle
    simp only [lt_self_iff_false, ite_false] at hle
    have hlarge := x.property.1.id_le (n + (b n + 1))
    dsimp at hlarge
    omega
  intro hx
  have hmem : ∀ᶠ n in atTop, deleteBlock x n (b n + 1) ∈ C :=
    (tendsto_deleteBlock x (fun n ↦ b n + 1)) hx
  obtain ⟨n, hn⟩ := hmem.exists
  exact hout n hn

/-- Duncan's space is not weakly locally compact. -/
theorem not_weaklyLocallyCompactSpace : ¬WeaklyLocallyCompactSpace DuncanSpace := by
  intro h
  let := h
  obtain ⟨C, hC, hx⟩ := exists_compact_mem_nhds positiveIntegers
  exact not_mem_nhds_of_isCompact hC positiveIntegers hx

end TopologyByExample.DuncanSpace
end

/-! ## Inserting finite dense blocks into Duncan sequences -/

noncomputable section
open Set Filter Topology
namespace TopologyByExample.DuncanSpace

/-- Keep a prefix, insert K consecutive integers, then resume a sufficiently late tail. -/
def insertBlockSeq (x : ℕ → ℕ) (N K i : ℕ) : ℕ :=
  if i < N then x i
  else if i < N + K then x N + (i - N) + 1
  else x (i - (N + K) + (x N + K + 1))

/-- The block insertion sequence remains strictly increasing. -/
theorem strictMono_insertBlockSeq {x : ℕ → ℕ} (hx : StrictMono x) (N K : ℕ) :
    StrictMono (insertBlockSeq x N K) := by
  apply strictMono_nat_of_lt_succ
  intro i
  dsimp [insertBlockSeq]
  split_ifs with hi hj hik hjk
  · exact hx (Nat.lt_succ_self i)
  · have hle := hx.monotone (show i ≤ N by omega)
    omega
  · apply hx
    have hbase := hx.id_le N
    dsimp at hbase
    omega
  · omega
  · omega
  · have hlarge := hx.id_le ((i + 1) - (N + K) + (x N + K + 1))
    dsimp at hlarge
    omega
  · omega
  · omega
  · apply hx
    omega

/-- Inserting a finite block preserves all sufficiently large values. -/
theorem range_insertBlockSeq_agree_above {x : ℕ → ℕ} (hx : StrictMono x) (N K k : ℕ)
    (hk : x (x N + K + 1) ≤ k) : k ∈ range x ↔ k ∈ range (insertBlockSeq x N K) := by
  constructor
  · rintro ⟨i, rfl⟩
    have hi := hx.le_iff_le.mp hk
    refine ⟨N + K + (i - (x N + K + 1)), ?_⟩
    simp only [insertBlockSeq]
    split_ifs <;> try omega
    congr 1
    omega
  · rintro ⟨i, rfl⟩
    dsimp [insertBlockSeq] at hk ⊢
    split_ifs at hk ⊢ with hi hik
    · exact mem_range_self _
    · have hlarge := hx.id_le (x N + K + 1)
      dsimp at hlarge
      omega
    · exact mem_range_self _

/-- Finite insertion as a point of Duncan's space with unchanged density. -/
def insertBlock (x : DuncanSpace) (N K : ℕ) : DuncanSpace := by
  refine ⟨(insertBlockSeq x.val.1 N K, x.val.2), strictMono_insertBlockSeq x.property.1 N K,
    ?_, ?_⟩
  · intro i
    dsimp [insertBlockSeq]
    split_ifs
    · exact x.property.2.1 _
    · omega
    · exact x.property.2.1 _
  · exact density_of_agree_above _ _ (x.val.1 (x.val.1 N + K + 1))
      (range_insertBlockSeq_agree_above x.property.1 N K) _ x.property.2.2

/-- Insertions beginning farther out converge back, whatever the block lengths. -/
theorem tendsto_insertBlock (x : DuncanSpace) (K : ℕ → ℕ) :
    Tendsto (fun N ↦ insertBlock x N (K N)) atTop (𝓝 x) := by
  apply tendsto_subtype_rng.mpr
  apply Filter.Tendsto.prodMk_nhds
  · apply tendsto_pi_nhds.mpr
    intro i
    apply tendsto_const_nhds.congr'
    filter_upwards [eventually_gt_atTop i] with N hN
    simp [insertBlockSeq, hN]
  · exact tendsto_const_nhds

end TopologyByExample.DuncanSpace
end

/-! ## Identification with Duncan's source metric -/

noncomputable section
open Set Filter Topology
namespace TopologyByExample.DuncanSpace

/-- Reciprocal first-difference distance, with the first coordinate indexed by zero. -/
def prefixDistance (x y : ℕ → ℕ) : ℝ := by
  classical
  exact if x = y then 0 else 1 / ((PiNat.firstDiff x y : ℝ) + 1)

/-- The reciprocal prefix distance is nonnegative. -/
theorem prefixDistance_nonneg (x y : ℕ → ℕ) : 0 ≤ prefixDistance x y := by
  classical
  unfold prefixDistance
  split_ifs <;> positivity

/-- Agreement on a prefix bounds the reciprocal first-difference distance. -/
theorem prefixDistance_le_of_agree {x y : ℕ → ℕ} (N : ℕ)
    (h : ∀ i < N, y i = x i) : prefixDistance x y ≤ 1 / ((N : ℝ) + 1) := by
  classical
  unfold prefixDistance
  split_ifs with he
  · positivity
  · have hN : N ≤ PiNat.firstDiff x y := by
      by_contra hN
      exact PiNat.apply_firstDiff_ne he (h _ (lt_of_not_ge hN)).symm
    exact one_div_le_one_div_of_le (by positivity) (by exact_mod_cast Nat.add_le_add_right hN 1)

/-- A sufficiently small prefix distance forces agreement on a given prefix. -/
theorem agree_of_prefixDistance_lt {x y : ℕ → ℕ} (N : ℕ)
    (h : prefixDistance x y < 1 / ((N : ℝ) + 1)) : ∀ i < N, y i = x i := by
  classical
  by_cases he : x = y
  · subst y
    simp
  · have hN : N ≤ PiNat.firstDiff x y := by
      by_contra hN
      have hle : PiNat.firstDiff x y ≤ N := le_of_lt (lt_of_not_ge hN)
      have hr : 1 / ((N : ℝ) + 1) ≤ 1 / ((PiNat.firstDiff x y : ℝ) + 1) :=
        one_div_le_one_div_of_le (by positivity) (by exact_mod_cast Nat.add_le_add_right hle 1)
      simp only [prefixDistance, ite_eq_right he] at h
      exact (not_lt_of_ge hr) h
    exact fun i hi ↦ (PiNat.apply_eq_of_lt_firstDiff (hi.trans_le hN)).symm

/-- The distance appearing in the source definition of Duncan's space. -/
def sourceDistance (x y : DuncanSpace) : ℝ :=
  prefixDistance x.val.1 y.val.1 + |y.val.2 - x.val.2|

/-- Prefix agreement and density control form graph neighborhoods. -/
theorem prefix_density_mem_nhds (x : DuncanSpace) (N : ℕ) {ε : ℝ} (hε : 0 < ε) :
    {y : DuncanSpace | (∀ i < N, y.val.1 i = x.val.1 i) ∧ |y.val.2 - x.val.2| < ε} ∈ 𝓝 x := by
  have h1 := ((PiNat.isOpen_cylinder (fun _ ↦ ℕ) x.val.1 N).preimage
    continuous_sequence).mem_nhds (PiNat.self_mem_cylinder _ _)
  have h2 : (fun y : DuncanSpace ↦ y.val.2) ⁻¹' Metric.ball x.val.2 ε ∈ 𝓝 x :=
    continuous_density.continuousAt (Metric.ball_mem_nhds x.val.2 hε)
  exact inter_mem h1 (by simpa only [Metric.mem_ball, Real.dist_eq] using h2)

/-- Every graph neighborhood contains a prefix-and-density neighborhood. -/
theorem exists_prefix_density_subset {x : DuncanSpace} {U : Set DuncanSpace} (hU : U ∈ 𝓝 x) :
    ∃ N : ℕ, ∃ ε > 0, ∀ y : DuncanSpace,
      (∀ i < N, y.val.1 i = x.val.1 i) → |y.val.2 - x.val.2| < ε → y ∈ U := by
  obtain ⟨V, hV, hVU⟩ := (mem_nhds_subtype _ x U).mp hU
  obtain ⟨A, hA, B, hB, hAB⟩ := mem_nhds_prod_iff.mp hV
  obtain ⟨C, ⟨z, N, rfl⟩, hx, hCA⟩ :=
    (PiNat.isTopologicalBasis_cylinders (fun _ ↦ ℕ)).mem_nhds_iff.mp hA
  obtain ⟨ε, hε, hεB⟩ := Metric.mem_nhds_iff.mp hB
  refine ⟨N, ε, hε, fun y hy hδ ↦ hVU (hAB ⟨hCA ?_, hεB ?_⟩)⟩
  · exact fun i hi ↦ (hy i hi).trans (hx i hi)
  · simpa only [Metric.mem_ball, Real.dist_eq] using hδ

/-- The source distance balls generate exactly the graph topology used here. -/
theorem nhds_hasBasis_sourceDistance (x : DuncanSpace) :
    (𝓝 x).HasBasis (fun ε : ℝ ↦ 0 < ε) (fun ε ↦ {y | sourceDistance x y < ε}) := by
  constructor
  intro U
  constructor
  · intro hU
    obtain ⟨N, ε, hε, hsub⟩ := exists_prefix_density_subset hU
    refine ⟨min (1 / ((N : ℝ) + 1)) ε, lt_min (by positivity) hε, ?_⟩
    intro y hy
    have hp := prefixDistance_nonneg x.val.1 y.val.1
    have ha := abs_nonneg (y.val.2 - x.val.2)
    dsimp [sourceDistance] at hy
    apply hsub y
    · apply agree_of_prefixDistance_lt N
      exact (lt_of_le_of_lt (le_add_of_nonneg_right ha) hy).trans_le (min_le_left _ _)
    · exact (lt_of_le_of_lt (le_add_of_nonneg_left hp) hy).trans_le (min_le_right _ _)
  · rintro ⟨ε, hε, hsub⟩
    obtain ⟨N, hN⟩ := exists_nat_one_div_lt (half_pos hε)
    apply mem_of_superset (prefix_density_mem_nhds x N (half_pos hε))
    rintro y ⟨hy, hδ⟩
    apply hsub
    dsimp [sourceDistance]
    have hp := prefixDistance_le_of_agree N hy
    linarith

end TopologyByExample.DuncanSpace
end

/-! ## Duncan's space is meagre -/

noncomputable section
open Set Filter Topology
namespace TopologyByExample.DuncanSpace

/-- Agreement of initial coordinates gives agreement of finite counting functions. -/
theorem countBelow_eq_of_agree (x y : DuncanSpace) (n : ℕ)
    (h : ∀ i < n, y.val.1 i = x.val.1 i) :
    sequenceCountBelow x.val.1 n = sequenceCountBelow y.val.1 n := by
  classical
  unfold sequenceCountBelow
  congr 1
  ext k
  simp only [Finset.mem_filter, Finset.mem_range, mem_range]
  constructor
  · rintro ⟨hk, i, hi⟩
    have hix := x.property.1.id_le i
    dsimp at hix
    have hin : i < n := by omega
    exact ⟨hk, i, (h i hin).trans hi⟩
  · rintro ⟨hk, i, hi⟩
    have hiy := y.property.1.id_le i
    dsimp at hiy
    have hin : i < n := by omega
    exact ⟨hk, i, (h i hin).symm.trans hi⟩

/-- Each finite counting function is continuous. -/
theorem continuous_countBelow (n : ℕ) :
    Continuous (fun x : DuncanSpace ↦ sequenceCountBelow x.val.1 n) := by
  apply continuous_iff_continuousAt.mpr
  intro x
  apply tendsto_const_nhds.congr'
  filter_upwards [prefix_density_mem_nhds x n (by norm_num : (0 : ℝ) < 1)] with y hy
  exact countBelow_eq_of_agree x y n hy.1

/-- Counting below the nth term of a strictly increasing sequence gives n. -/
theorem countBelow_at_term (x : ℕ → ℕ) (hx : StrictMono x) (n : ℕ) :
    sequenceCountBelow x (x n) = n := by
  classical
  have heq : (Finset.range (x n)).filter (fun k ↦ k ∈ range x) = (Finset.range n).image x := by
    ext k
    simp only [Finset.mem_filter, Finset.mem_range, mem_range, Finset.mem_image]
    constructor
    · rintro ⟨hk, i, rfl⟩
      exact ⟨i, hx.lt_iff_lt.mp hk, rfl⟩
    · rintro ⟨i, hi, rfl⟩
      exact ⟨hx hi, i, rfl⟩
  unfold sequenceCountBelow
  rw [heq, Finset.card_image_of_injective _ hx.injective, Finset.card_range]

/-- The inserted consecutive block contributes K values below its upper endpoint. -/
theorem countBelow_insertBlock_lower (x : DuncanSpace) (N K : ℕ) :
    K ≤ sequenceCountBelow (insertBlock x N K).val.1 (x.val.1 N + K + 1) := by
  classical
  let f : ℕ → ℕ := fun i ↦ x.val.1 N + i + 1
  have hf : Function.Injective f := by intro i j h; dsimp [f] at h; omega
  have hs : (Finset.range K).image f ⊆
      (Finset.range (x.val.1 N + K + 1)).filter
        (fun k ↦ k ∈ range (insertBlock x N K).val.1) := by
    intro k hk
    obtain ⟨i, hi, rfl⟩ := Finset.mem_image.mp hk
    have hi' := Finset.mem_range.mp hi
    refine Finset.mem_filter.mpr ⟨Finset.mem_range.mpr (by dsimp [f]; omega), ?_⟩
    refine ⟨N + i, ?_⟩
    change insertBlockSeq x.val.1 N K (N + i) = f i
    simp only [insertBlockSeq, f]
    split_ifs <;> omega
  have hc := Finset.card_le_card hs
  simpa only [Finset.card_image_of_injective _ hf, Finset.card_range, sequenceCountBelow] using hc

/-- Uniform eventual accuracy of the density ratios. -/
def densityBound (N : ℕ) : Set DuncanSpace :=
  {x | ∀ n, N ≤ n → |(sequenceCountBelow x.val.1 n : ℝ) / n - x.val.2| ≤ 1 / 4}

/-- Each uniform accuracy set is closed. -/
theorem isClosed_densityBound (N : ℕ) : IsClosed (densityBound N) := by
  simp only [densityBound, ofPred_forall]
  apply isClosed_iInter
  intro n
  apply isClosed_iInter
  intro _
  apply isClosed_le _ continuous_const
  apply Continuous.abs
  apply Continuous.sub _ continuous_density
  exact ((continuous_of_discreteTopology : Continuous (fun k : ℕ ↦ (k : ℝ))).comp
    (continuous_countBelow n)).div_const _

/-- Every density-convergent sequence eventually satisfies the accuracy bound. -/
theorem iUnion_densityBound : ⋃ N, densityBound N = univ := by
  apply eq_univ_of_forall
  intro x
  obtain ⟨N, hN⟩ := Metric.tendsto_atTop.mp x.property.2.2 (1 / 4) (by norm_num)
  refine mem_iUnion.mpr ⟨N, fun n hn ↦ ?_⟩
  simpa only [Real.dist_eq] using (hN n hn).le

/-- A sufficiently long deleted block violates a fixed accuracy bound at positive density. -/
theorem deleteBlock_not_mem_densityBound (x : DuncanSpace) (hδ : (1 : ℝ) / 2 < x.val.2)
    (M N : ℕ) : deleteBlock x N (4 * N + M + 1) ∉ densityBound M := by
  let K := 4 * N + M + 1
  let m := x.val.1 (N + K)
  have hm0 := x.property.1.id_le (N + K)
  change N + K ≤ m at hm0
  have hm : M ≤ m := by dsimp [K] at hm0; omega
  have hmpos : (0 : ℝ) < m := by exact_mod_cast (show 0 < m by dsimp [K] at hm0; omega)
  have hfour : (4 : ℝ) * N < m := by
    exact_mod_cast (show 4 * N < m by dsimp [K] at hm0; omega)
  have hratio : (N : ℝ) / m < 1 / 4 := (div_lt_iff₀ hmpos).mpr (by linarith)
  have hc : sequenceCountBelow (deleteBlock x N K).val.1 m = N := by
    simpa only [deleteBlock, m, skipBlock, lt_self_iff_false, ite_false] using
      countBelow_at_term (skipBlock x.val.1 N K) (strictMono_skipBlock x.property.1 N K) N
  intro h
  have hh := h m hm
  change |(sequenceCountBelow (deleteBlock x N K).val.1 m : ℝ) / m - x.val.2| ≤ 1 / 4 at hh
  rw [hc] at hh
  have hlow := (abs_le.mp hh).1
  linarith

/-- A sufficiently long inserted dense block violates a fixed accuracy bound at low density. -/
theorem insertBlock_not_mem_densityBound (x : DuncanSpace) (hδ : x.val.2 ≤ (1 : ℝ) / 2)
    (M N : ℕ) : insertBlock x N (4 * (x.val.1 N + M + 1)) ∉ densityBound M := by
  let K := 4 * (x.val.1 N + M + 1)
  let m := x.val.1 N + K + 1
  have hm : M ≤ m := by dsimp [m, K]; omega
  have hmpos : (0 : ℝ) < m := by exact_mod_cast (show 0 < m by dsimp [m]; omega)
  have hfour : (3 : ℝ) * m < 4 * K := by
    exact_mod_cast (show 3 * m < 4 * K by dsimp [m, K]; omega)
  have hc0 := countBelow_insertBlock_lower x N K
  have hc : (K : ℝ) ≤ sequenceCountBelow (insertBlock x N K).val.1 m := by exact_mod_cast hc0
  have hratio : (3 : ℝ) / 4 < (sequenceCountBelow (insertBlock x N K).val.1 m : ℝ) / m := by
    apply (lt_div_iff₀ hmpos).mpr
    linarith
  intro h
  have hh := h m hm
  change |(sequenceCountBelow (insertBlock x N K).val.1 m : ℝ) / m - x.val.2| ≤ 1 / 4 at hh
  have hupp := (abs_le.mp hh).2
  linarith

/-- Every uniform accuracy set has empty interior. -/
theorem interior_densityBound (M : ℕ) : interior (densityBound M) = ∅ := by
  apply eq_empty_iff_forall_notMem.mpr
  intro x hx
  have hmem : densityBound M ∈ 𝓝 x := mem_interior_iff_mem_nhds.mp hx
  by_cases hδ : (1 : ℝ) / 2 < x.val.2
  · have he : ∀ᶠ N in atTop, deleteBlock x N (4 * N + M + 1) ∈ densityBound M :=
      (tendsto_deleteBlock x (fun N ↦ 4 * N + M + 1)) hmem
    obtain ⟨N, hN⟩ := he.exists
    exact deleteBlock_not_mem_densityBound x hδ M N hN
  · have he : ∀ᶠ N in atTop, insertBlock x N (4 * (x.val.1 N + M + 1)) ∈ densityBound M :=
      (tendsto_insertBlock x (fun N ↦ 4 * (x.val.1 N + M + 1))) hmem
    obtain ⟨N, hN⟩ := he.exists
    exact insertBlock_not_mem_densityBound x (le_of_not_gt hδ) M N hN

/-- Duncan's space is of first category in itself. -/
theorem isMeagre_univ : IsMeagre (univ : Set DuncanSpace) := by
  rw [← iUnion_densityBound]
  apply isMeagre_iUnion
  intro M
  apply IsNowhereDense.isMeagre
  exact (isClosed_densityBound M).isNowhereDense_iff.mpr (interior_densityBound M)

end TopologyByExample.DuncanSpace
end

/-! ## Clopen sets of Duncan's space -/

noncomputable section
open Set Filter Topology
namespace TopologyByExample.DuncanSpace

/-! ### Counting the elements of a set -/

/-- Counting below `n + 1` adds one for a member `n`. -/
theorem setCountBelow_succ_of_mem {A : Set ℕ} {n : ℕ} (h : n ∈ A) :
    setCountBelow A (n + 1) = setCountBelow A n + 1 := by
  classical
  simp only [setCountBelow, Finset.range_add_one, Finset.filter_insert, h, ite_true]
  exact Finset.card_insert_of_notMem (by simp)

/-- Counting below `n + 1` adds nothing for a nonmember `n`. -/
theorem setCountBelow_succ_of_notMem {A : Set ℕ} {n : ℕ} (h : n ∉ A) :
    setCountBelow A (n + 1) = setCountBelow A n := by
  classical
  simp only [setCountBelow, Finset.range_add_one, Finset.filter_insert, h, ite_false]

/-- At most `n` numbers lie below `n`. -/
theorem setCountBelow_le (A : Set ℕ) (n : ℕ) : setCountBelow A n ≤ n := by
  classical
  exact (Finset.card_filter_le _ _).trans (Finset.card_range n).le

/-- Counting below `n` sees only membership below `n`. -/
theorem setCountBelow_congr {A B : Set ℕ} {n : ℕ} (h : ∀ k < n, k ∈ A ↔ k ∈ B) :
    setCountBelow A n = setCountBelow B n := by
  classical
  unfold setCountBelow
  congr 1
  exact Finset.filter_congr fun k hk ↦ h k (Finset.mem_range.mp hk)

/-! ### Asymptotic density of a set -/

/-- A set with positive asymptotic density is infinite. -/
theorem HasDensity.infinite {A : Set ℕ} {δ : ℝ} (hA : HasDensity A δ) (hδ : 0 < δ) :
    A.Infinite := by
  intro hfin
  obtain ⟨b, hb⟩ := hfin.bddAbove
  have hcount (n : ℕ) : setCountBelow A n ≤ b + 1 := by
    classical
    unfold setCountBelow
    refine (Finset.card_le_card fun k hk ↦ ?_).trans (Finset.card_range (b + 1)).le
    exact Finset.mem_range.mpr (Nat.lt_succ_of_le (hb (Finset.mem_filter.mp hk).2))
  have hle : δ ≤ 0 :=
    le_of_tendsto_of_tendsto' hA (tendsto_const_div_atTop_nhds_zero_nat ((b + 1 : ℕ) : ℝ))
      fun n ↦ div_le_div_of_nonneg_right (by exact_mod_cast hcount n) (Nat.cast_nonneg n)
  exact hle.not_gt hδ

/-- Asymptotic density is nonnegative. -/
theorem HasDensity.nonneg {A : Set ℕ} {δ : ℝ} (hA : HasDensity A δ) : 0 ≤ δ :=
  ge_of_tendsto' hA fun _ ↦ by positivity

/-- Asymptotic density is at most one. -/
theorem HasDensity.le_one {A : Set ℕ} {δ : ℝ} (hA : HasDensity A δ) : δ ≤ 1 :=
  le_of_tendsto' hA fun n ↦
    div_le_one_of_le₀ (by exact_mod_cast setCountBelow_le A n) (Nat.cast_nonneg n)

/-- The jump points of `k ↦ ⌊r * k⌋₊`, the `k` with `⌊r * k⌋₊ < ⌊r * (k + 1)⌋₊`. -/
def floorJumpSet (r : ℝ) : Set ℕ := {k | ⌊r * k⌋₊ < ⌊r * (k + 1)⌋₊}

/-- For `0 ≤ r ≤ 1`, the jump points of `k ↦ ⌊r * k⌋₊` below `n` number `⌊r * n⌋₊`. -/
theorem setCountBelow_floorJumpSet {r : ℝ} (hr0 : 0 ≤ r) (hr1 : r ≤ 1) (n : ℕ) :
    setCountBelow (floorJumpSet r) n = ⌊r * n⌋₊ := by
  induction n with
  | zero => simp [setCountBelow]
  | succ n ih =>
    have hn0 : (0 : ℝ) ≤ r * n := by positivity
    have hmono : ⌊r * n⌋₊ ≤ ⌊r * (n + 1)⌋₊ := Nat.floor_le_floor (by nlinarith)
    have hup : ⌊r * (n + 1)⌋₊ ≤ ⌊r * n⌋₊ + 1 := by
      rw [← Nat.floor_add_one hn0]
      exact Nat.floor_le_floor (by nlinarith)
    push_cast
    by_cases hn : n ∈ floorJumpSet r
    · rw [setCountBelow_succ_of_mem hn, ih]
      have : ⌊r * n⌋₊ < ⌊r * (n + 1)⌋₊ := hn
      omega
    · rw [setCountBelow_succ_of_notMem hn, ih]
      have : ¬⌊r * n⌋₊ < ⌊r * (n + 1)⌋₊ := hn
      omega

/-- For `0 ≤ r ≤ 1`, the jump points of `k ↦ ⌊r * k⌋₊` have asymptotic density `r`. -/
theorem hasDensity_floorJumpSet {r : ℝ} (hr0 : 0 ≤ r) (hr1 : r ≤ 1) :
    HasDensity (floorJumpSet r) r := by
  unfold HasDensity
  simp_rw [setCountBelow_floorJumpSet hr0 hr1]
  exact (tendsto_nat_floor_mul_div_atTop hr0).comp tendsto_natCast_atTop_atTop

/-! ### Points described by their sets of values -/

/-- The range of a point of Duncan's space has the point's density. -/
theorem hasDensity_range (x : DuncanSpace) : HasDensity (range x.val.1) x.val.2 :=
  x.property.2.2

/-- The density of a point of Duncan's space lies between zero and one. -/
theorem density_mem_Icc (x : DuncanSpace) : x.val.2 ∈ Icc (0 : ℝ) 1 :=
  ⟨(hasDensity_range x).nonneg, (hasDensity_range x).le_one⟩

/-- No point of Duncan's space takes the value zero. -/
theorem zero_notMem_range (x : DuncanSpace) : 0 ∉ range x.val.1 := by
  rintro ⟨i, hi⟩
  exact (x.property.2.1 i).ne' hi

/-- An infinite set is the range of its enumeration. -/
private theorem range_nth_mem {A : Set ℕ} (hA : A.Infinite) :
    range (Nat.nth fun k ↦ k ∈ A) = A :=
  (Nat.range_nth_of_infinite (p := fun k ↦ k ∈ A) hA).trans Set.ofPred_mem_eq

/-- The point of Duncan's space enumerating an infinite set of positive integers with
asymptotic density `δ`. -/
def ofSet (A : Set ℕ) (h0 : 0 ∉ A) (hA : A.Infinite) (δ : ℝ) (hδ : HasDensity A δ) :
    DuncanSpace :=
  ⟨(Nat.nth fun k ↦ k ∈ A, δ), Nat.nth_strictMono (p := fun k ↦ k ∈ A) hA,
    fun i ↦ Nat.pos_of_ne_zero fun h ↦
      h0 (h ▸ Nat.nth_mem_of_infinite (p := fun k ↦ k ∈ A) hA i), by
      change HasDensity (range (Nat.nth fun k ↦ k ∈ A)) δ
      rwa [range_nth_mem hA]⟩

/-- The point enumerating `A` has range `A`. -/
theorem range_ofSet {A : Set ℕ} {h0 : 0 ∉ A} {hA : A.Infinite} {δ : ℝ} {hδ : HasDensity A δ} :
    range (ofSet A h0 hA δ hδ).val.1 = A :=
  range_nth_mem hA

/-- The point enumerating `A` has density `δ`. -/
theorem density_ofSet {A : Set ℕ} {h0 : 0 ∉ A} {hA : A.Infinite} {δ : ℝ} {hδ : HasDensity A δ} :
    (ofSet A h0 hA δ hδ).val.2 = δ :=
  rfl

/-- Two strictly increasing sequences whose ranges agree up to `x N` agree up to index `N`. -/
theorem eq_of_agree_range {x y : ℕ → ℕ} (hx : StrictMono x) (hy : StrictMono y) {N : ℕ}
    (h : ∀ k ≤ x N, k ∈ range y ↔ k ∈ range x) {i : ℕ} (hi : i ≤ N) : y i = x i := by
  have hle : x i ≤ x N := hx.monotone hi
  obtain ⟨j, hj⟩ := (h _ hle).mpr (mem_range_self i)
  have hcount : sequenceCountBelow y (x i) = sequenceCountBelow x (x i) :=
    setCountBelow_congr fun k hk ↦ h k (by omega)
  rw [countBelow_at_term x hx i, ← hj, countBelow_at_term y hy j] at hcount
  subst hcount
  exact hj

/-- Every neighbourhood of `x` contains every point whose range agrees with that of `x` below
some `M` and whose density is close to that of `x`. -/
theorem exists_agree_range_subset {x : DuncanSpace} {U : Set DuncanSpace} (hU : U ∈ 𝓝 x) :
    ∃ M : ℕ, ∃ ε > 0, ∀ y : DuncanSpace,
      (∀ k < M, k ∈ range y.val.1 ↔ k ∈ range x.val.1) → |y.val.2 - x.val.2| < ε → y ∈ U := by
  obtain ⟨N, ε, hε, hsub⟩ := exists_prefix_density_subset hU
  refine ⟨x.val.1 N + 1, ε, hε, fun y hy hδ ↦ hsub y (fun i hi ↦ ?_) hδ⟩
  exact eq_of_agree_range x.property.1 y.property.1 (fun k hk ↦ hy k (Nat.lt_succ_of_le hk)) hi.le

/-- A sequence of points `y n` whose `n`th term has range agreeing with that of `x` below `n`,
and whose densities converge to that of `x`, converges to `x`. -/
theorem tendsto_of_agree_range {y : ℕ → DuncanSpace} {x : DuncanSpace}
    (h : ∀ n, ∀ k < n, k ∈ range (y n).val.1 ↔ k ∈ range x.val.1)
    (hδ : Tendsto (fun n ↦ (y n).val.2) atTop (𝓝 x.val.2)) : Tendsto y atTop (𝓝 x) := by
  apply tendsto_subtype_rng.mpr
  apply Filter.Tendsto.prodMk_nhds _ hδ
  apply tendsto_pi_nhds.mpr
  intro i
  apply tendsto_const_nhds.congr'
  filter_upwards [eventually_gt_atTop (x.val.1 i)] with n hn
  exact (eq_of_agree_range x.property.1 (y n).property.1 (N := i)
    (fun k hk ↦ h n k (by omega)) le_rfl).symm

/-- The set agreeing with `A` below `n` and with `B` from `n` on. -/
private def splice (A B : Set ℕ) (n : ℕ) : Set ℕ := {k | k < n ∧ k ∈ A ∨ n ≤ k ∧ k ∈ B}

/-- Below `n`, a splice agrees with its first set. -/
private theorem mem_splice_of_lt {A B : Set ℕ} {n k : ℕ} (hk : k < n) :
    k ∈ splice A B n ↔ k ∈ A := by
  simp only [splice, mem_ofPred_eq, hk, true_and, not_le.mpr hk, false_and, or_false]

/-- From `n` on, a splice agrees with its second set. -/
private theorem mem_splice_of_le {A B : Set ℕ} {n k : ℕ} (hk : n ≤ k) :
    k ∈ splice A B n ↔ k ∈ B := by
  simp only [splice, mem_ofPred_eq, hk, true_and, not_lt.mpr hk, false_and, false_or]

/-- Every finite pattern of membership below `n > 0` not containing `0` is the initial pattern
of a point of Duncan's space of any prescribed density in `(0, 1]`. -/
theorem exists_agree_density (A : Set ℕ) (h0 : 0 ∉ A) (n : ℕ) (hn : 0 < n) {r : ℝ}
    (hr0 : 0 < r) (hr1 : r ≤ 1) :
    ∃ y : DuncanSpace, (∀ k < n, k ∈ range y.val.1 ↔ k ∈ A) ∧ y.val.2 = r := by
  have hS : HasDensity (splice A (floorJumpSet r) n) r :=
    (hasDensity_floorJumpSet hr0.le hr1).of_agree_above n fun k hk ↦ (mem_splice_of_le hk).symm
  have h0S : 0 ∉ splice A (floorJumpSet r) n := fun h ↦ h0 ((mem_splice_of_lt hn).mp h)
  refine ⟨ofSet _ h0S (hS.infinite hr0) r hS, fun k hk ↦ ?_, rfl⟩
  rw [range_ofSet]
  exact mem_splice_of_lt hk

/-! ### The greedy construction -/

/-- The points of `C` whose ranges agree with `F` below `n`. -/
private def extensions (C : Set DuncanSpace) (F : Set ℕ) (n : ℕ) : Set DuncanSpace :=
  {y | y ∈ C ∧ ∀ k < n, k ∈ range y.val.1 ↔ k ∈ F}

/-- Extensions depend only on the pattern below `n`. -/
private theorem extensions_congr {C : Set DuncanSpace} {F G : Set ℕ} {n : ℕ}
    (h : ∀ k < n, k ∈ F ↔ k ∈ G) : extensions C F n = extensions C G n := by
  ext y
  simp only [extensions, mem_ofPred_eq]
  exact and_congr_right fun _ ↦ forall₂_congr fun k hk ↦ iff_congr Iff.rfl (h k hk)

/-- Agreeing on a longer initial segment is more restrictive. -/
private theorem extensions_anti {C : Set DuncanSpace} {F : Set ℕ} {m n : ℕ} (hmn : m ≤ n) :
    extensions C F n ⊆ extensions C F m :=
  fun _ hy ↦ ⟨hy.1, fun k hk ↦ hy.2 k (hk.trans_le hmn)⟩

/-- The supremum of the densities of the points of `C` agreeing with `F` below `n` (meaningful
when there is such a point). -/
private def supDensity (C : Set DuncanSpace) (F : Set ℕ) (n : ℕ) : ℝ :=
  sSup ((fun y : DuncanSpace ↦ y.val.2) '' extensions C F n)

/-- The densities of extensions are bounded above by one. -/
private theorem bddAbove_density (C : Set DuncanSpace) (F : Set ℕ) (n : ℕ) :
    BddAbove ((fun y : DuncanSpace ↦ y.val.2) '' extensions C F n) :=
  ⟨1, by rintro _ ⟨y, -, rfl⟩; exact (density_mem_Icc y).2⟩

/-- The density of an extension is at most the supremum. -/
private theorem le_supDensity {C : Set DuncanSpace} {F : Set ℕ} {n : ℕ} {y : DuncanSpace}
    (hy : y ∈ extensions C F n) : y.val.2 ≤ supDensity C F n :=
  le_csSup (bddAbove_density C F n) ⟨y, hy, rfl⟩

/-- When there are extensions, the supremum of their densities is at most one. -/
private theorem supDensity_le_one {C : Set DuncanSpace} {F : Set ℕ} {n : ℕ}
    (hne : (extensions C F n).Nonempty) : supDensity C F n ≤ 1 :=
  csSup_le (hne.image _) (by rintro _ ⟨y, -, rfl⟩; exact (density_mem_Icc y).2)

/-- When there are always extensions, the supremum of their densities decreases. -/
private theorem supDensity_anti {C : Set DuncanSpace} {F : Set ℕ}
    (hne : ∀ n, (extensions C F n).Nonempty) : Antitone (supDensity C F) :=
  fun m n hmn ↦ csSup_le_csSup (bddAbove_density C F m) ((hne n).image _)
    (image_mono (extensions_anti hmn))

/-- The greedy rule deciding whether to take `n`, given the set `F` of numbers taken below `n`:
below `M`, copy `P`; from `M` on, take `n` when the number of elements of `F` below `n` is at
most `n` times the supremum of the densities of the points of `C` agreeing with `F` below
`n`. -/
private def GreedyRule (C : Set DuncanSpace) (P : Set ℕ) (M : ℕ) (F : Set ℕ) (n : ℕ) : Prop :=
  n < M ∧ n ∈ P ∨ M ≤ n ∧ (setCountBelow F n : ℝ) ≤ supDensity C F n * n

/-- The greedy rule at `n` depends only on the pattern below `n`. -/
private theorem greedyRule_congr {C : Set DuncanSpace} {P : Set ℕ} {M : ℕ} {F G : Set ℕ}
    {n : ℕ} (h : ∀ k < n, k ∈ F ↔ k ∈ G) : GreedyRule C P M F n ↔ GreedyRule C P M G n := by
  simp only [GreedyRule, supDensity, setCountBelow_congr h, extensions_congr h]

/-- The numbers below `n` taken by the greedy rule. -/
private def greedyWord (C : Set DuncanSpace) (P : Set ℕ) (M : ℕ) : ℕ → Set ℕ
  | 0 => ∅
  | n + 1 => {k | k ∈ greedyWord C P M n ∨ k = n ∧ GreedyRule C P M (greedyWord C P M n) n}

/-- The set of numbers taken by the greedy rule. -/
private def greedySet (C : Set DuncanSpace) (P : Set ℕ) (M : ℕ) : Set ℕ :=
  {k | k ∈ greedyWord C P M (k + 1)}

/-- The greedy word of length `n` lies below `n`. -/
private theorem lt_of_mem_greedyWord {C : Set DuncanSpace} {P : Set ℕ} {M : ℕ} {n k : ℕ}
    (hk : k ∈ greedyWord C P M n) : k < n := by
  induction n with
  | zero => exact absurd hk (notMem_empty k)
  | succ n ih =>
    rcases hk with hk | ⟨rfl, -⟩
    · exact (ih hk).trans (Nat.lt_succ_self n)
    · exact Nat.lt_succ_self k

/-- The greedy word of length `n` is the greedy set below `n`. -/
private theorem mem_greedyWord_iff {C : Set DuncanSpace} {P : Set ℕ} {M : ℕ} {n k : ℕ}
    (hk : k < n) : k ∈ greedyWord C P M n ↔ k ∈ greedySet C P M := by
  induction n with
  | zero => exact absurd hk (Nat.not_lt_zero k)
  | succ n ih =>
    rcases Nat.lt_succ_iff_lt_or_eq.mp hk with hkn | rfl
    · change k ∈ greedyWord C P M n ∨ k = n ∧ _ ↔ _
      rw [← ih hkn]
      exact or_iff_left fun h ↦ hkn.ne h.1
    · rfl

/-- The greedy set takes `n` exactly when the greedy rule says so. -/
private theorem mem_greedySet_iff {C : Set DuncanSpace} {P : Set ℕ} {M : ℕ} (n : ℕ) :
    n ∈ greedySet C P M ↔ GreedyRule C P M (greedySet C P M) n := by
  change n ∈ greedyWord C P M n ∨ n = n ∧ GreedyRule C P M (greedyWord C P M n) n ↔ _
  rw [greedyRule_congr fun k hk ↦ mem_greedyWord_iff hk]
  simp only [true_and, or_iff_right fun h ↦ (lt_of_mem_greedyWord h).false]

/-- Below `M` the greedy set copies `P`. -/
private theorem mem_greedySet_of_lt {C : Set DuncanSpace} {P : Set ℕ} {M k : ℕ} (hk : k < M) :
    k ∈ greedySet C P M ↔ k ∈ P := by
  rw [mem_greedySet_iff, GreedyRule]
  simp only [hk, true_and, not_le.mpr hk, false_and, or_false]

/-- From `M` on, the count of the greedy set grows by one exactly when the proportion of the
greedy set below `n` is at most its target. -/
private theorem setCountBelow_greedySet_succ {C : Set DuncanSpace} {P : Set ℕ} {M n : ℕ}
    (hn : M ≤ n) :
    (setCountBelow (greedySet C P M) (n + 1) : ℝ) =
      if (setCountBelow (greedySet C P M) n : ℝ) ≤ supDensity C (greedySet C P M) n * n then
        (setCountBelow (greedySet C P M) n : ℝ) + 1
      else (setCountBelow (greedySet C P M) n : ℝ) := by
  have hmem : n ∈ greedySet C P M ↔
      (setCountBelow (greedySet C P M) n : ℝ) ≤ supDensity C (greedySet C P M) n * n := by
    rw [mem_greedySet_iff, GreedyRule]
    simp only [not_lt.mpr hn, false_and, hn, true_and, false_or]
  by_cases h : (setCountBelow (greedySet C P M) n : ℝ) ≤ supDensity C (greedySet C P M) n * n
  · rw [setCountBelow_succ_of_mem (hmem.mpr h), Nat.cast_succ, ite_eq_left h]
  · rw [setCountBelow_succ_of_notMem (mt hmem.mp h), ite_eq_right h]

/-- Near a point `x` of an open set `U` there is a density `r ∈ (0, 1]`, larger than that of `x`
when that is less than one, such that every pattern agreeing with `x` below some `M > 0`
extends below every `n` to a point of `U` of density `r`. -/
private theorem exists_extension_of_mem_nhds {x : DuncanSpace} {U : Set DuncanSpace}
    (hU : U ∈ 𝓝 x) :
    ∃ M : ℕ, 0 < M ∧ ∃ r : ℝ, r ∈ Ioc (0 : ℝ) 1 ∧ (x.val.2 < 1 → x.val.2 < r) ∧
      ∀ G : Set ℕ, 0 ∉ G → (∀ k < M, k ∈ G ↔ k ∈ range x.val.1) → ∀ n : ℕ,
        ∃ y ∈ extensions U G n, y.val.2 = r := by
  obtain ⟨M₀, ε, hε, hM₀⟩ := exists_agree_range_subset hU
  have hδ := density_mem_Icc x
  set r := min (x.val.2 + ε / 2) 1
  have hr0 : 0 < r := lt_min (by linarith [hδ.1]) one_pos
  have hr1 : r ≤ 1 := min_le_right _ _
  refine ⟨M₀ + 1, M₀.succ_pos, r, ⟨hr0, hr1⟩, fun hx1 ↦ lt_min (by linarith) hx1,
    fun G hG0 hGx n ↦ ?_⟩
  obtain ⟨y, hy, hyr⟩ := exists_agree_density G hG0 (max n (M₀ + 1)) (by omega) hr0 hr1
  refine ⟨y, ⟨hM₀ y (fun k hk ↦ (hy k (by omega)).trans (hGx k (by omega))) ?_,
    fun k hk ↦ hy k (by omega)⟩, hyr⟩
  rw [hyr, abs_lt]
  constructor
  · linarith [le_min (show x.val.2 ≤ x.val.2 + ε / 2 by linarith) hδ.2]
  · linarith [min_le_left (x.val.2 + ε / 2) 1]

/-- If a closed set `C` has extensions of `G` below every `n`, and the suprema of their densities
converge to the density `t` of `G`, then the point enumerating `G` lies in `C`. -/
private theorem ofSet_mem_of_isClosed {C : Set DuncanSpace} (hC : IsClosed C) {G : Set ℕ}
    {h0 : 0 ∉ G} {hG : G.Infinite} {t : ℝ} {hGt : HasDensity G t}
    (hne : ∀ n, (extensions C G n).Nonempty) (hst : Tendsto (supDensity C G) atTop (𝓝 t)) :
    ofSet G h0 hG t hGt ∈ C := by
  have hB (n : ℕ) : ∃ y ∈ extensions C G n, supDensity C G n - 1 / ((n : ℝ) + 1) < y.val.2 := by
    have : 0 < 1 / ((n : ℝ) + 1) := by positivity
    obtain ⟨_, ⟨y, hy, rfl⟩, hlt⟩ := exists_lt_of_lt_csSup ((hne n).image _)
      (show supDensity C G n - 1 / ((n : ℝ) + 1) < supDensity C G n by linarith)
    exact ⟨y, hy, hlt⟩
  choose B hB using hB
  have hlow : Tendsto (fun n : ℕ ↦ supDensity C G n - 1 / ((n : ℝ) + 1)) atTop (𝓝 t) := by
    simpa only [sub_zero] using hst.sub tendsto_one_div_add_atTop_nhds_zero_nat
  have hBδ : Tendsto (fun n ↦ (B n).val.2) atTop (𝓝 t) :=
    tendsto_of_tendsto_of_tendsto_of_le_of_le hlow hst (fun n ↦ (hB n).2.le)
      fun n ↦ le_supDensity (hB n).1
  refine hC.mem_of_tendsto (tendsto_of_agree_range (fun n k hk ↦ ?_) hBδ)
    (Eventually.of_forall fun n ↦ (hB n).1.1)
  rw [range_ofSet]
  exact (hB n).1.2 k hk

/-! ### Clopen sets -/

/-- **Clopen sets of Duncan's space.** Every nonempty clopen subset of Duncan's space contains a
point of density one. -/
theorem exists_density_eq_one_of_isClopen {C : Set DuncanSpace} (hC : IsClopen C)
    (hne : C.Nonempty) : ∃ x ∈ C, x.val.2 = 1 := by
  obtain ⟨x₀, hx₀⟩ := hne
  obtain ⟨M, hM, α, ⟨hα0, -⟩, -, hext⟩ := exists_extension_of_mem_nhds (hC.isOpen.mem_nhds hx₀)
  -- The greedy set, copying `x₀` below `M`.
  set G := greedySet C (range x₀.val.1) M
  have hG0 : 0 ∉ G := fun h ↦ zero_notMem_range x₀ ((mem_greedySet_of_lt hM).mp h)
  have hextG := hext G hG0 fun k hk ↦ mem_greedySet_of_lt hk
  have hne (n : ℕ) : (extensions C G n).Nonempty :=
    let ⟨y, hy, _⟩ := hextG n; ⟨y, hy⟩
  -- The targets decrease to `t ≥ α > 0`, and the greedy set has density `t`.
  set s := supDensity C G
  have hαs (n : ℕ) : α ≤ s n :=
    let ⟨_, hy, hyα⟩ := hextG n; hyα ▸ le_supDensity hy
  have hsbdd : BddBelow (range s) := ⟨α, by rintro _ ⟨n, rfl⟩; exact hαs n⟩
  set t := ⨅ n, s n
  have hst : Tendsto s atTop (𝓝 t) := tendsto_atTop_ciInf (supDensity_anti hne) hsbdd
  have ht0 : 0 < t := hα0.trans_le (le_ciInf hαs)
  have ht1 : t ≤ 1 := (ciInf_le hsbdd 0).trans (supDensity_le_one (hne 0))
  have hG : HasDensity G t :=
    GreedyAverage.tendsto_div hst ht0.le ht1 fun _ hn ↦ setCountBelow_greedySet_succ hn
  -- The point enumerating `G` lies in `C`, since `C` is closed.
  set p := ofSet G hG0 (hG.infinite ht0) t hG
  have hpC : p ∈ C := ofSet_mem_of_isClosed hC.isClosed hne hst
  -- Its density `t` is one, since `C` is open: otherwise every target would be at least some
  -- `r > t`.
  refine ⟨p, hpC, ?_⟩
  by_contra hp1
  obtain ⟨_, -, r, -, htr, hextp⟩ := exists_extension_of_mem_nhds (hC.isOpen.mem_nhds hpC)
  have hrt : r ≤ t := le_ciInf fun n ↦ by
    obtain ⟨_, hy, hyr⟩ := hextp G hG0 (fun k _ ↦ by rw [range_ofSet]) n
    exact hyr ▸ le_supDensity hy
  exact (htr (lt_of_le_of_ne ht1 hp1)).not_ge hrt

end TopologyByExample.DuncanSpace
end

/-! ## Sparse points of Duncan's space -/

noncomputable section
open Set Filter Topology TopologicalSpace
namespace TopologyByExample.DuncanSpace

/-- Quadratic growth bounds the counting function by the square root. -/
theorem countBelow_le_sqrt (x : ℕ → ℕ) (hx : ∀ i, (i + 1) ^ 2 ≤ x i) (n : ℕ) :
    sequenceCountBelow x n ≤ Nat.sqrt n := by
  classical
  have hs : (Finset.range n).filter (fun k ↦ k ∈ range x) ⊆
      (Finset.range (Nat.sqrt n)).image x := by
    intro k hk
    obtain ⟨hkn, i, rfl⟩ := Finset.mem_filter.mp hk
    apply Finset.mem_image.mpr
    refine ⟨i, Finset.mem_range.mpr ?_, rfl⟩
    have hi : i + 1 ≤ Nat.sqrt n := Nat.le_sqrt'.mpr ((hx i).trans (by
      exact Nat.le_of_lt (Finset.mem_range.mp hkn)))
    omega
  exact (Finset.card_le_card hs).trans ((Finset.card_image_le).trans (by simp))

/-- A sequence growing at least quadratically has asymptotic density zero. -/
theorem density_zero_of_quadratic (x : ℕ → ℕ) (hx : ∀ i, (i + 1) ^ 2 ≤ x i) :
    Tendsto (fun n : ℕ ↦ (sequenceCountBelow x n : ℝ) / n) atTop (𝓝 0) := by
  have hlim : Tendsto (fun n : ℕ ↦ (Real.sqrt (n : ℝ))⁻¹) atTop (𝓝 0) :=
    tendsto_inv_atTop_zero.comp (Real.tendsto_sqrt_atTop.comp tendsto_natCast_atTop_atTop)
  apply squeeze_zero (fun _ ↦ by positivity) (fun n ↦ ?_) hlim
  have hsq : (Nat.sqrt n : ℝ) ≤ Real.sqrt (n : ℝ) := by
    apply (Real.le_sqrt (by positivity) (by positivity)).mpr
    exact_mod_cast Nat.sqrt_le' n
  have hc0 : (sequenceCountBelow x n : ℝ) ≤ (Nat.sqrt n : ℝ) := by
    exact_mod_cast countBelow_le_sqrt x hx n
  have hc := hc0.trans hsq
  calc
    (sequenceCountBelow x n : ℝ) / n ≤ Real.sqrt (n : ℝ) / n :=
      div_le_div_of_nonneg_right hc (Nat.cast_nonneg n)
    _ = _ := Real.sqrt_div_self

/-- An increasing sparse sequence above any prescribed coordinate bounds. -/
def sparseAbove (b : ℕ → ℕ) : ℕ → ℕ
  | 0 => max 1 (b 0 + 1)
  | n + 1 => max (sparseAbove b n + 1) (max ((n + 2) ^ 2) (b (n + 1) + 1))

/-- The sparse diagonal sequence is strictly increasing. -/
theorem strictMono_sparseAbove (b : ℕ → ℕ) : StrictMono (sparseAbove b) := by
  apply strictMono_nat_of_lt_succ
  intro n
  exact (Nat.lt_succ_self _).trans_le (le_max_left _ _)

/-- The sparse diagonal sequence grows quadratically. -/
theorem quadratic_sparseAbove (b : ℕ → ℕ) (n : ℕ) : (n + 1) ^ 2 ≤ sparseAbove b n := by
  cases n with
  | zero => simp [sparseAbove]
  | succ n => exact (le_max_left _ _).trans (le_max_right _ _)

/-- The sparse diagonal sequence exceeds each prescribed bound. -/
theorem bound_sparseAbove (b : ℕ → ℕ) (n : ℕ) : b n < sparseAbove b n := by
  cases n with
  | zero => exact (Nat.lt_succ_self _).trans_le (le_max_right _ _)
  | succ n =>
    exact (Nat.lt_succ_self _).trans_le ((le_max_right _ _).trans (le_max_right _ _))

/-- A point of density zero exceeding arbitrary coordinate bounds. -/
def sparsePoint (b : ℕ → ℕ) : DuncanSpace :=
  ⟨(sparseAbove b, 0), strictMono_sparseAbove b, fun n ↦ by
    have h := quadratic_sparseAbove b n
    dsimp
    exact (pow_pos (by omega : 0 < n + 1) 2).trans_le h,
    density_zero_of_quadratic _ (quadratic_sparseAbove b)⟩

/-- Duncan's space is not sigma compact. -/
theorem not_sigmaCompactSpace : ¬SigmaCompactSpace DuncanSpace := by
  classical
  intro h
  let := h
  have hb (n : ℕ) : ∃ b : ℕ, ∀ z ∈ compactCovering DuncanSpace n, z.val.1 n ≤ b := by
    obtain ⟨b, hb⟩ := ((isCompact_compactCovering DuncanSpace n).image
      ((continuous_apply n).comp continuous_sequence)).finite_of_discrete.bddAbove
    exact ⟨b, fun z hz ↦ hb (mem_image_of_mem _ hz)⟩
  choose b hb using hb
  obtain ⟨n, hn⟩ := exists_mem_compactCovering (sparsePoint b)
  have hle := hb n _ hn
  exact (not_lt_of_ge hle) (bound_sparseAbove b n)

/-- A binary sequence coded by small changes to a quadratic sequence. -/
def binaryCode (b : ℕ → Bool) (n : ℕ) : ℕ := (n + 1) ^ 2 + (b n).toNat

/-- Binary coding gives a strictly increasing sequence. -/
theorem strictMono_binaryCode (b : ℕ → Bool) : StrictMono (binaryCode b) := by
  apply strictMono_nat_of_lt_succ
  intro n
  dsimp [binaryCode]
  cases b n <;> cases b (n + 1) <;>
    simp only [Bool.toNat_false, Bool.toNat_true, pow_two, Nat.mul_add, Nat.add_mul,
      Nat.mul_one, Nat.one_mul] <;> omega

/-- The binary code has density zero and determines a point of Duncan's space. -/
def binaryPoint (b : ℕ → Bool) : DuncanSpace :=
  ⟨(binaryCode b, 0), strictMono_binaryCode b, fun n ↦ by
    dsimp [binaryCode]
    have hp : 0 < (n + 1) ^ 2 := pow_pos (by omega) _
    omega, density_zero_of_quadratic _ (fun _ ↦ Nat.le_add_right _ _)⟩

/-- Different binary sequences give different points. -/
theorem binaryPoint_injective : Function.Injective binaryPoint := by
  intro b c h
  funext n
  have he := congrArg (fun z : DuncanSpace ↦ z.val.1 n) h
  change (n + 1) ^ 2 + (b n).toNat = (n + 1) ^ 2 + (c n).toNat at he
  cases hbn : b n <;> cases hcn : c n <;> simp_all

/-- Duncan's space has cardinality continuum. -/
theorem cardinalityContinuum : CardinalityContinuum DuncanSpace := by
  apply le_antisymm cardinal_mk_le_continuum_of_secondCountable_t0
  have h := Cardinal.mk_le_of_injective binaryPoint_injective
  rw [Cardinal.mk_arrow, Cardinal.mk_bool, Cardinal.mk_nat, Cardinal.lift_aleph0,
    Cardinal.lift_ofNat, Cardinal.two_power_aleph0] at h
  exact h

end TopologyByExample.DuncanSpace
end

/-! ## Properties of Duncan's space -/

noncomputable section
open Topology
namespace TopologyByExample.DuncanSpace

instance : Nontrivial DuncanSpace := binaryPoint_injective.nontrivial

/-- Duncan's space has no isolated point. -/
theorem not_hasIsolatedPoint : ¬HasIsolatedPoint DuncanSpace := by
  intro h
  exact hasIsolatedPoint_iff_not_perfectSpace.mp h inferInstance

/-- Duncan's space is not of second category. -/
theorem not_not_isMeagre_univ : ¬¬IsMeagre (Set.univ : Set DuncanSpace) :=
  not_not.mpr isMeagre_univ

/-- Duncan's space is not zero-dimensional: every clopen set containing a point of density zero
contains a point of density one, so no clopen neighbourhood of that point is contained in the
open set of points of density below one. -/
theorem not_zeroDimensionalSpace : ¬ZeroDimensionalSpace DuncanSpace := by
  intro h
  have hU : {y : DuncanSpace | y.val.2 < 1} ∈ 𝓝 (binaryPoint fun _ ↦ false) :=
    (isOpen_lt continuous_density continuous_const).mem_nhds (zero_lt_one' ℝ)
  obtain ⟨V, hV, hxV, hVU⟩ :=
    (zeroDimensionalSpace_iff_isTopologicalBasis_isClopen.mp h).mem_nhds_iff.mp hU
  obtain ⟨y, hyV, hy⟩ := exists_density_eq_one_of_isClopen hV ⟨_, hxV⟩
  exact (hVU hyV).ne hy

end TopologyByExample.DuncanSpace
end

end

end _Consolidated_001

-- Source: TopologyByExample.Spaces.EitherOr
section _Consolidated_002

/-!
# The either–or topology

The *either–or topology* on the interval `[-1, 1]` declares a set open if it does not contain `0`
or it contains the whole open interval `(-1, 1)`.

The space appears in the grid as the disjoint sum of the excluded point topology on `ℝ` (the open
extension of the discrete `ℝ`) and the two-point discrete space `Bool`. This file proves that the
two are homeomorphic: `{-1}`, `{1}` and `(-1, 1)` are clopen, the points of `(-1, 1)` other than
`0` are isolated, there are continuum many of them, and the only neighbourhood of `0` in
`(-1, 1)` is the whole interval.

## Main definitions

* `TopologyByExample.eitherOrTopology`: the either–or topology on `Set.Icc (-1 : ℝ) 1`.
* `TopologyByExample.EitherOr.homeomorph`: given a bijection from `ℝ` onto the punctured interval
  `(-1, 1) \ {0}`, the homeomorphism from the sum of the excluded point topology on `ℝ` and the
  two-point discrete space onto the either–or topology.

## Main statements

* `TopologyByExample.isOpen_eitherOrTopology_iff`: the open sets.
* `TopologyByExample.EitherOr.nonempty_equiv_punctured`: the punctured interval has the
  cardinality of the continuum.
* `TopologyByExample.nonempty_homeomorph_eitherOrTopology`: the either–or topology is
  homeomorphic to the sum of the excluded point topology on `ℝ` and the two-point discrete space.

## Tags

either–or topology, excluded point topology, disjoint sum

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public section

open Set Cardinal Topology

namespace TopologyByExample

/-- The *either–or topology* on `[-1, 1]`: a set is open if, as soon as it contains `0`, it
contains every point of the open interval `(-1, 1)`. -/
@[instance_reducible]
def eitherOrTopology : TopologicalSpace (Icc (-1 : ℝ) 1) where
  IsOpen s := (∃ x ∈ s, x.val = 0) → ∀ x : Icc (-1 : ℝ) 1, x.val ∈ Ioo (-1 : ℝ) 1 → x ∈ s
  isOpen_univ _ x _ := mem_univ x
  isOpen_inter s t hs ht := by
    rintro ⟨x, ⟨hxs, hxt⟩, hx⟩ y hy
    exact ⟨hs ⟨x, hxs, hx⟩ y hy, ht ⟨x, hxt, hx⟩ y hy⟩
  isOpen_sUnion S hS := by
    rintro ⟨x, ⟨s, hs, hxs⟩, hx⟩ y hy
    exact ⟨s, hs, hS s hs ⟨x, hxs, hx⟩ y hy⟩

/-- A set is open in the either–or topology if and only if it does not contain `0` or it contains
every point of `(-1, 1)`. -/
theorem isOpen_eitherOrTopology_iff {s : Set (Icc (-1 : ℝ) 1)} :
    IsOpen[eitherOrTopology] s ↔
      (∀ x ∈ s, x.val ≠ 0) ∨ ∀ x : Icc (-1 : ℝ) 1, x.val ∈ Ioo (-1 : ℝ) 1 → x ∈ s := by
  change ((∃ x ∈ s, x.val = 0) → _) ↔ _
  by_cases h : ∃ x ∈ s, x.val = 0
  · obtain ⟨x, hxs, hx⟩ := h
    exact ⟨fun H ↦ .inr (H ⟨x, hxs, hx⟩),
      fun H _ ↦ H.resolve_left fun H' ↦ H' x hxs hx⟩
  · have h' : ∀ x ∈ s, x.val ≠ 0 := fun x hxs hx ↦ h ⟨x, hxs, hx⟩
    exact ⟨fun _ ↦ .inl h', fun _ H ↦ absurd H h⟩

namespace EitherOr

/-- The punctured interval `(-1, 1) \ {0}`, as a type. -/
abbrev Punctured : Type := {x : ℝ // x ∈ Ioo (-1 : ℝ) 1 ∧ x ≠ 0}

/-- The punctured interval `(-1, 1) \ {0}` has the cardinality of the continuum. -/
theorem mk_punctured : #Punctured = 𝔠 := by
  refine le_antisymm ?_ ?_
  · exact mk_real ▸ mk_le_of_injective (f := fun x : Punctured ↦ x.val) Subtype.val_injective
  · rw [← mk_Ioo_real (show (0 : ℝ) < 1 by norm_num)]
    refine mk_le_of_injective (f := fun x : Ioo (0 : ℝ) 1 ↦
      (⟨x.val, ⟨by linarith [x.property.1], x.property.2⟩, x.property.1.ne'⟩ : Punctured)) ?_
    intro x y h
    exact Subtype.ext (congrArg (fun p : Punctured ↦ p.val) h)

/-- There is a bijection from `ℝ` onto the punctured interval `(-1, 1) \ {0}`. -/
theorem nonempty_equiv_punctured : Nonempty (ℝ ≃ Punctured) :=
  Cardinal.eq.1 (mk_real.trans mk_punctured.symm)

variable (e : ℝ ≃ Punctured)

/-- The map from the sum of the excluded point topology on `ℝ` and the two-point set onto
`[-1, 1]`: the excluded point goes to `0`, a real number `r` to `e r`, and the two points of the
second summand to `-1` and `1`. -/
def toIcc : OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool → Icc (-1 : ℝ) 1
  | .inl OpenExtension.point => ⟨0, by norm_num, by norm_num⟩
  | .inl (OpenExtension.some r) =>
      ⟨(e (WithTopology.ofTopology r)).val,
        Ioo_subset_Icc_self (e (WithTopology.ofTopology r)).property.1⟩
  | .inr false => ⟨-1, le_rfl, by norm_num⟩
  | .inr true => ⟨1, by norm_num, le_rfl⟩

/-- The inverse of `toIcc e`. -/
noncomputable def ofIcc (x : Icc (-1 : ℝ) 1) : OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool :=
  if h0 : x.val = 0 then .inl OpenExtension.point
  else if h : x.val ∈ Ioo (-1 : ℝ) 1 then
    .inl (OpenExtension.some (WithTopology.toTopology ⊥ (e.symm ⟨x.val, h, h0⟩)))
  else .inr (decide (0 < x.val))

/-- A point of `[-1, 1]` outside `(-1, 1)` is `-1` or `1`. -/
theorem eq_neg_one_or_eq_one_of_notMem {x : ℝ} (hx : x ∈ Icc (-1 : ℝ) 1)
    (h : x ∉ Ioo (-1 : ℝ) 1) : x = -1 ∨ x = 1 := by
  rw [mem_Ioo, not_and_or, not_lt, not_lt] at h
  rcases h with h | h
  · exact .inl (le_antisymm h hx.1)
  · exact .inr (le_antisymm hx.2 h)

/-- The bijection between the sum of the excluded point topology on `ℝ` and the two-point set
and `[-1, 1]`. -/
noncomputable def equiv : OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool ≃ Icc (-1 : ℝ) 1 where
  toFun := toIcc e
  invFun := ofIcc e
  left_inv z := by
    rcases z with (_ | r) | (_ | _)
    · simp [toIcc, ofIcc]
      rfl
    · have h := (e (WithTopology.ofTopology r)).property
      simp [toIcc, ofIcc, h.1, h.2]
      rfl
    · simp [toIcc, ofIcc]
    · simp [toIcc, ofIcc]
  right_inv x := by
    by_cases h0 : x.val = 0
    · have : ofIcc e x = .inl OpenExtension.point := by simp [ofIcc, h0]
      rw [this]
      exact Subtype.ext h0.symm
    by_cases h : x.val ∈ Ioo (-1 : ℝ) 1
    · have : ofIcc e x =
          .inl (OpenExtension.some (WithTopology.toTopology ⊥ (e.symm ⟨x.val, h, h0⟩))) := by
        simp [ofIcc, h0, h]
      rw [this]
      exact Subtype.ext (by simp [toIcc])
    · rcases eq_neg_one_or_eq_one_of_notMem x.property h with hx | hx
      · have : ofIcc e x = .inr false := by simp [ofIcc, hx]
        rw [this]
        exact Subtype.ext hx.symm
      · have : ofIcc e x = .inr true := by simp [ofIcc, hx]
        rw [this]
        exact Subtype.ext hx.symm

/-- A set of the sum of the excluded point topology on `ℝ` and the two-point discrete space is
open if and only if, when it contains the excluded point, it contains every point of the first
summand. -/
theorem isOpen_sum_iff' {s : Set (OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)} :
    IsOpen s ↔ (Sum.inl OpenExtension.point ∈ s →
      ∀ r : WithDiscreteTopology ℝ, Sum.inl (OpenExtension.some r) ∈ s) := by
  rw [isOpen_sum_iff, OpenExtension.isOpen_iff]
  simp only [isOpen_discrete, true_and, and_true, mem_preimage, eq_univ_iff_forall]
  refine ⟨fun H hp r ↦ H hp r, fun H hp z ↦ ?_⟩
  cases z with
  | point => exact hp
  | coe r => exact H hp r

/-- The bijection `equiv e` carries the open sets of the either–or topology exactly onto those of
the sum. -/
theorem isOpen_preimage_equiv_iff (s : Set (Icc (-1 : ℝ) 1)) :
    IsOpen (equiv e ⁻¹' s) ↔ IsOpen[eitherOrTopology] s := by
  rw [isOpen_sum_iff']
  change (toIcc e (.inl OpenExtension.point) ∈ s →
    ∀ r, toIcc e (.inl (OpenExtension.some r)) ∈ s) ↔ _
  constructor
  · rintro H ⟨x, hxs, hx⟩ y hy
    have h0 : toIcc e (.inl OpenExtension.point) ∈ s := by
      convert hxs
      exact Subtype.ext hx.symm
    by_cases hy0 : y.val = 0
    · convert h0
      exact Subtype.ext hy0
    · convert H h0 (WithTopology.toTopology ⊥ (e.symm ⟨y.val, hy, hy0⟩))
      exact Subtype.ext (by simp [toIcc])
  · intro H h0 r
    exact H ⟨_, h0, rfl⟩ _ (e (WithTopology.ofTopology r)).property.1

/-- Given a bijection from `ℝ` onto `(-1, 1) \ {0}`, the sum of the excluded point topology on
`ℝ` and the two-point discrete space is homeomorphic to the either–or topology on `[-1, 1]`. -/
noncomputable def homeomorph : OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool ≃ₜ
    WithTopology (Icc (-1 : ℝ) 1) eitherOrTopology :=
  ((equiv e).trans (WithTopology.equiv _ eitherOrTopology).symm).toHomeomorph fun s ↦ by
    rw [WithTopology.isOpen_iff, ← isOpen_preimage_equiv_iff e]
    rfl

end EitherOr

/-- The either–or topology on `[-1, 1]` is homeomorphic to the disjoint sum of the excluded point
topology on `ℝ` and the two-point discrete space. -/
theorem nonempty_homeomorph_eitherOrTopology :
    Nonempty (OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool ≃ₜ
      WithTopology (Icc (-1 : ℝ) 1) eitherOrTopology) :=
  EitherOr.nonempty_equiv_punctured.map EitherOr.homeomorph

end TopologyByExample

end

end _Consolidated_002

-- Source: TopologyByExample.Spaces.IncidenceCycles
section _Consolidated_003

/-!
# An incidence space with countably many self-maps which fails well-filteredness

A tournament on six types specifies the directions of the edges between six
sequences of vertices. Two cycles force an infinite-image self-map to act on
the sequences by a common shift away from their first terms.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public noncomputable section

open Set Filter Topology TopologicalSpace

namespace TopologyByExample.IncidenceCycles

/-- The six vertex types. -/
abbrev Kind := Fin 6

/-- Outgoing neighbours in the tournament of types. -/
def row (i : Kind) : Finset Kind :=
  match i with
  | 0 => {4, 5}
  | 1 => {0, 5}
  | 2 => {0, 1, 4}
  | 3 => {0, 1, 2}
  | 4 => {1, 3}
  | 5 => {2, 3, 4}

private theorem antisym : ∀ i j, j ∈ row i → i ∉ row j := by decide

private theorem antichain : ∀ i k, (∀ j, j ∈ row i → j ∈ row k) → i = k := by decide

private theorem outgoing : ∀ i, ∃ j, j ∈ row i := by decide

private theorem rigid (f : Kind → Kind) (h : ∀ i j, j ∈ row i → f j ∈ row (f i)) :
    ∀ i, f i = i := by
  have check : ∀ a b, a ∈ row b → ∀ c, a ∈ row c → b ∈ row c →
      ∀ d, a ∈ row d → b ∈ row d → c ∈ row d →
      ∀ e, e ∈ row a → e ∈ row c → b ∈ row e → d ∈ row e →
      ∀ w, w ∈ row a → w ∈ row b → c ∈ row w → d ∈ row w → e ∈ row w →
      a = 0 ∧ b = 1 ∧ c = 2 ∧ d = 3 ∧ e = 4 ∧ w = 5 := by decide
  obtain ⟨a, b, c, d, e, w⟩ := check _ _ (h 1 0 (by decide))
    _ (h 2 0 (by decide)) (h 2 1 (by decide))
    _ (h 3 0 (by decide)) (h 3 1 (by decide)) (h 3 2 (by decide))
    _ (h 0 4 (by decide)) (h 2 4 (by decide)) (h 4 1 (by decide)) (h 4 3 (by decide))
    _ (h 0 5 (by decide)) (h 1 5 (by decide)) (h 5 2 (by decide)) (h 5 3 (by decide))
    (h 5 4 (by decide))
  intro i
  fin_cases i <;> assumption

/-- A vertex records a type and an index. -/
abbrev Vertex := Kind × ℕ

/-- The edge condition between two vertices. -/
def Arrow (u v : Vertex) : Prop :=
  v.1 ∈ row u.1 ∧ u.2 + (if u.1 = 0 ∧ v.1 = 5 then 1 else 0) ≤
    v.2 + (if u.1 = 1 ∧ v.1 = 0 then 1 else 0)

/-- Each oriented edge is a single point of the incidence space. -/
abbrev Edge := {p : Vertex × Vertex // Arrow p.1 p.2}

/-- The points of the incidence space are vertices and edges. -/
inductive Space
  | vertex (u : Vertex)
  | edge (e : Edge)

open Space

instance : Countable Space :=
  Function.Surjective.countable (f := Sum.elim vertex edge) (by
    rintro (u | e)
    · exact ⟨.inl u, rfl⟩
    exact ⟨.inr e, rfl⟩)

instance : Infinite Space :=
  Infinite.of_injective (fun n : ℕ ↦ vertex (0, n)) (by simp [Function.Injective])

/-- Principal lower sets for incidence, with each vertex below its incident edges. -/
def down : Space → Set Space
  | vertex u => {vertex u}
  | edge e => {edge e, vertex e.val.1, vertex e.val.2}

private theorem self (x : Space) : x ∈ down x := by cases x <;> simp [down]

private theorem finite (x : Space) : (down x).Finite := by cases x <;> simp [down]

private theorem lower {x y : Space} (h : x ∈ down y) : down x ⊆ down y := by
  cases y with
  | vertex u =>
    rw [show x = vertex u from h]
  | edge e =>
    simp only [down, mem_insert_iff, mem_singleton_iff] at h
    rcases h with rfl | rfl | rfl <;> simp [down]

instance : TopologicalSpace Space where
  IsOpen U := (U.Nonempty → Uᶜ.Finite) ∧ ∀ x y, x ∈ down y → x ∈ U → y ∈ U
  isOpen_univ := ⟨by simp, fun _ _ _ _ ↦ trivial⟩
  isOpen_inter s t hs ht := by
    refine ⟨?_, fun x y h hx ↦ ⟨hs.2 x y h hx.1, ht.2 x y h hx.2⟩⟩
    rintro ⟨x, hx, hx'⟩
    rw [compl_inter]
    exact (hs.1 ⟨x, hx⟩).union (ht.1 ⟨x, hx'⟩)
  isOpen_sUnion S hs := by
    constructor
    · rintro ⟨x, U, hu, hx⟩
      exact ((hs U hu).1 ⟨x, hx⟩).subset (compl_subset_compl.mpr (subset_sUnion_of_mem hu))
    rintro x y h ⟨U, hu, hx⟩
    exact ⟨U, hu, (hs U hu).2 x y h hx⟩

private theorem op {U : Set Space} : IsOpen U ↔
    (U.Nonempty → Uᶜ.Finite) ∧ ∀ x y, x ∈ down y → x ∈ U → y ∈ U := Iff.rfl

private theorem closed (x : Space) : IsClosed (down x) := by
  refine isOpen_compl_iff.mp (op.mpr ⟨fun _ ↦ ?_, ?_⟩)
  · simpa using finite x
  exact fun y z h hy hz ↦ hy (lower hz h)

/-- The proper closed sets are finite, so all subsets are compact. -/
theorem noetherian : NoetherianSpace Space := by
  apply noetherianSpace_iff_isCompact.mpr
  intro A
  apply isCompact_iff_finite_subcover.mpr
  intro ι U ho hu
  rcases A.eq_empty_or_nonempty with rfl | ⟨a, ha⟩
  · exact ⟨∅, empty_subset _⟩
  obtain ⟨i, hi⟩ := mem_iUnion.mp (hu ha)
  have hf : (A \ U i).Finite := ((op.mp (ho i)).1 ⟨a, hi⟩).subset (sdiff_subset_compl _ _)
  obtain ⟨s, hs⟩ := hf.isCompact.elim_finite_subcover U ho (sdiff_subset.trans hu)
  classical
  refine ⟨insert i s, fun x hx ↦ ?_⟩
  by_cases h : x ∈ U i
  · exact mem_iUnion₂.mpr ⟨i, Finset.mem_insert_self _ _, h⟩
  obtain ⟨j, hj, he⟩ := mem_iUnion₂.mp (hs ⟨hx, h⟩)
  exact mem_iUnion₂.mpr ⟨j, Finset.mem_insert_of_mem hj, he⟩

/-- The space is irreducible without a generic point, hence fails well-filteredness. -/
theorem not_wellFiltered : ¬ WellFilteredSpace Space := by
  intro h
  have := noetherian
  have hirr : IsIrreducible (univ : Set Space) := by
    refine ⟨univ_nonempty, fun U V hu hv hU hV ↦ ?_⟩
    rw [univ_inter] at hU hV ⊢
    have hf := ((op.mp hu).1 hU).union ((op.mp hv).1 hV)
    rw [← compl_inter] at hf
    exact hf.infinite_compl.nonempty.mono (by simp)
  obtain ⟨x, hx⟩ := (noetherian_wellFiltered_quasiSober (X := Space)).sober hirr isClosed_univ
  apply infinite_univ (α := Space)
  have hs : closure {x} ⊆ down x :=
    closure_minimal (singleton_subset_iff.mpr (self _)) (closed x)
  rw [show closure {x} = univ from hx] at hs
  exact (finite x).subset hs

/-- A vertex below an edge witnesses failure of T₁. -/
theorem not_t1 : ¬ T1Space Space := by
  intro h
  let e : Edge := ⟨((0, 0), (4, 0)), by decide, by simp⟩
  have ho := op.mp (isClosed_singleton (x := edge e)).isOpen_compl
  exact ho.2 (vertex (0, 0)) (edge e) (by simp [e, down]) (by simp) rfl

private theorem monotone (f : C(Space, Space)) {x y : Space} (h : x ∈ down y) :
    f x ∈ down (f y) := by
  by_contra hn
  have ho := op.mp ((closed (f y)).isOpen_compl.preimage f.continuous)
  exact ho.2 x y h hn (self _)

private theorem small_or_all (f : C(Space, Space)) (z : Space) :
    (f ⁻¹' down z).Finite ∨ ∀ x, f x ∈ down z := by
  by_cases h : ∀ x, f x ∈ down z
  · exact Or.inr h
  push Not at h
  obtain ⟨x, hx⟩ := h
  have ho := op.mp ((closed z).isOpen_compl.preimage f.continuous)
  simpa using Or.inl (b := ∀ x, f x ∈ down z) (ho.1 ⟨x, hx⟩)

/-- If some fibre is infinite the map is constant off a finite set. -/
theorem almost_constant (f : C(Space, Space)) (z : Space)
    (h : (f ⁻¹' {z}).Infinite) : {x | f x ≠ z}.Finite := by
  have hall := (small_or_all f z).resolve_left fun hf ↦
    h (hf.subset (preimage_mono (singleton_subset_iff.mpr (self z))))
  have hf : (f ⁻¹' (down z \ {z})).Finite := by
    apply (finite z).sdiff.preimage'
    intro y hy
    have hn : z ∉ down y := by
      have hm := hy.1
      have hd : y ≠ z := hy.2
      cases z <;> cases y <;> simp_all only [down, mem_singleton_iff, mem_insert_iff,
        reduceCtorEq, false_or, not_false_eq_true]
    rcases small_or_all f y with hh | hh
    · exact hh.subset (preimage_mono (singleton_subset_iff.mpr (self y)))
    obtain ⟨x, hx⟩ := h.nonempty
    exact (hn ((show f x = z from hx) ▸ hh x)).elim
  exact hf.subset fun x hx ↦ ⟨hall x, hx⟩

private def Small (f : C(Space, Space)) : Prop := ∀ z, (f ⁻¹' {z}).Finite

private theorem vertex_image (f : C(Space, Space)) (h : Small f) (u : Vertex) :
    ∃ v, f (vertex u) = vertex v := by
  cases e : f (vertex u) with
  | vertex v => exact ⟨_, rfl⟩
  | edge b =>
    obtain ⟨j, hj⟩ := outgoing u.1
    let E (n : ℕ) : Edge := ⟨(u, (j, n + u.2 + 1)), hj, by split_ifs <;> simp <;> omega⟩
    have hi : Function.Injective (fun n ↦ edge (E n)) := by
      intro m n he
      have := congrArg (fun e : Edge ↦ e.val.2.2) (edge.inj he)
      change m + u.2 + 1 = n + u.2 + 1 at this
      omega
    exfalso
    apply infinite_range_of_injective hi
    apply (h (edge b)).subset
    rintro _ ⟨n, rfl⟩
    have hm := monotone f (x := vertex u) (y := edge (E n)) (by simp [down, E])
    rw [e] at hm
    change f (edge (E n)) = edge b
    generalize f (edge (E n)) = y at *
    cases y <;> simp only [down, mem_insert_iff, edge.injEq, reduceCtorEq, mem_singleton_iff,
      or_self, or_false] at hm ⊢
    exact hm.symm

private theorem incidence {u v : Vertex} {y : Space}
    (hu : vertex u ∈ down y) (hv : vertex v ∈ down y) :
    u = v ∨ Arrow u v ∨ Arrow v u := by
  cases y with
  | vertex w =>
    simp [down] at hu hv
    exact Or.inl (hu.trans hv.symm)
  | edge e =>
    simp only [down, mem_insert_iff, reduceCtorEq, vertex.injEq, mem_singleton_iff,
      false_or] at hu hv
    rcases hu with rfl | rfl <;> rcases hv with rfl | rfl
    · exact Or.inl rfl
    · exact Or.inr (Or.inl e.property)
    · exact Or.inr (Or.inr e.property)
    exact Or.inl rfl

private theorem vertex_arrow (f : C(Space, Space)) (g : Vertex → Vertex)
    (hg : ∀ u, f (vertex u) = vertex (g u)) {u v : Vertex} (h : Arrow u v) :
    g u = g v ∨ Arrow (g u) (g v) ∨ Arrow (g v) (g u) := by
  let e : Edge := ⟨(u, v), h⟩
  exact incidence (y := f (edge e)) (by rw [← hg]; exact monotone f (by simp [down, e]))
    (by rw [← hg]; exact monotone f (by simp [down, e]))

private theorem recurring (f : C(Space, Space)) (h : Small f) (g : Vertex → Vertex)
    (hg : ∀ u, f (vertex u) = vertex (g u)) (i : Kind) :
    ∃ j, ∀ m, ∃ n, m < n ∧ (g (i, n)).1 = j ∧ m < (g (i, n)).2 := by
  obtain ⟨j, hj⟩ := Finite.exists_infinite_fiber (fun n ↦ (g (i, n)).1)
  refine ⟨j, fun m ↦ ?_⟩
  let B := (fun k ↦ vertex (j, k)) '' Iic m
  have hf : (f ⁻¹' B).Finite := ((finite_Iic m).image _).preimage' (fun z _ ↦ h z)
  have hi : Function.Injective (fun n ↦ vertex (i, n)) := by simp [Function.Injective]
  have hn := ((finite_Iic m).union (hf.preimage hi.injOn))
  have hne : {n | (g (i, n)).1 = j}.Infinite := infinite_coe_iff.mp hj
  obtain ⟨n, he, hm⟩ := not_subset.mp (fun hs ↦ hne (hn.subset hs))
  change (g (i, n)).1 = j at he
  refine ⟨n, lt_of_not_ge (fun hl ↦ hm (.inl hl)), he, lt_of_not_ge fun hl ↦ hm (.inr ?_)⟩
  exact ⟨(g (i, n)).2, hl, by rw [hg, ← he]⟩

private theorem preserves (f : C(Space, Space)) (h : Small f) (g : Vertex → Vertex)
    (hg : ∀ u, f (vertex u) = vertex (g u)) : ∀ i n, (g (i, n)).1 = i := by
  choose r hr using recurring f h g hg
  have step (i j : Kind) (hij : j ∈ row i) (n : ℕ) :
      r j ∈ row (g (i, n)).1 := by
    obtain ⟨m, hm, he, hm'⟩ := hr j (n + (g (i, n)).2 + 1)
    have ha : Arrow (i, n) (j, m) := ⟨hij, by split_ifs <;> simp <;> omega⟩
    rcases vertex_arrow f g hg ha with eq | hv | hv
    · rw [eq] at hm'
      omega
    · exact he ▸ hv.1
    have := hv.2
    split_ifs at this <;> omega
  have fix := rigid r (by
    intro i j hij
    obtain ⟨n, _, he, _⟩ := hr i 0
    rw [← he]
    exact step i j hij n)
  intro i n
  exact (antichain _ _ fun j hj ↦ by rw [← fix j]; exact step i j hj n).symm

private theorem shifted (f : C(Space, Space)) (h : Small f) :
    ∃ G : Kind → ℕ, ∀ i n, f (vertex (i, n)) =
      vertex (i, if n = 0 then G i else G 0 + n) := by
  choose g hg using vertex_image f h
  let a (i : Kind) (n : ℕ) := (g (i, n)).2
  have eq (i : Kind) (n : ℕ) : g (i, n) = (i, a i n) :=
    Prod.ext (preserves f h g hg i n) rfl
  have step (i j : Kind) (n m : ℕ) (ha : Arrow (i, n) (j, m)) :
      Arrow (i, a i n) (j, a j m) := by
    have hh := vertex_arrow f g hg ha
    rw [eq, eq] at hh
    rcases hh with he | hy | hy
    · have hie : i = j := congrArg Prod.fst he
      subst j
      exact (antisym i i ha.1 ha.1).elim
    · exact hy
    exact (antisym i j ha.1 hy.1).elim
  have shift (i : Kind) (n : ℕ) : a i (n + 1) = a 0 n + 1 := by
    have h₀ := (step 0 5 n (n + 1) ⟨by simp only; decide, by simp⟩).2
    have h₁ := (step 5 3 (n + 1) (n + 1) ⟨by simp only; decide, by simp⟩).2
    have h₂ := (step 3 2 (n + 1) (n + 1) ⟨by simp only; decide, by simp⟩).2
    have h₃ := (step 2 0 (n + 1) (n + 1) ⟨by simp only; decide, by simp⟩).2
    have h₄ := (step 0 4 (n + 1) (n + 1) ⟨by simp only; decide, by simp⟩).2
    have h₅ := (step 4 1 (n + 1) (n + 1) ⟨by simp only; decide, by simp⟩).2
    have h₆ := (step 1 0 (n + 1) n ⟨by simp only; decide, by simp⟩).2
    simp at h₀ h₁ h₂ h₃ h₄ h₅ h₆
    fin_cases i <;> norm_num <;> omega
  have hz (n : ℕ) : a 0 n = a 0 0 + n := by
    induction n with
    | zero => rfl
    | succ n ih => rw [shift, ih, add_assoc]
  refine ⟨fun i ↦ a i 0, fun i n ↦ ?_⟩
  rw [hg, eq]
  cases n with
  | zero => simp
  | succ n => rw [shift, hz n, add_assoc]; simp

private theorem only_edge (u v : Vertex) (h : v.1 ∈ row u.1) (z : Space)
    (hu : vertex u ∈ down z) (hv : vertex v ∈ down z) :
    ∃ e : Edge, z = edge e ∧ e.val = (u, v) := by
  have hn : u ≠ v := by
    rintro rfl
    exact antisym _ _ h h
  cases z with
  | vertex w =>
    simp [down] at hu hv
    exact (hn (hu.trans hv.symm)).elim
  | edge e =>
    simp only [down, mem_insert_iff, reduceCtorEq, vertex.injEq, mem_singleton_iff,
      false_or] at hu hv
    rcases hu with rfl | rfl <;> rcases hv with rfl | rfl
    · exact (hn rfl).elim
    · exact ⟨e, rfl, rfl⟩
    · exact (antisym _ _ h e.property.1).elim
    exact (hn rfl).elim

private def imageOf (G : Kind → ℕ) (v : Vertex) : Vertex :=
  (v.1, if v.2 = 0 then G v.1 else G 0 + v.2)

private theorem on_edge (f : C(Space, Space)) (G : Kind → ℕ)
    (h : ∀ u, f (vertex u) = vertex (imageOf G u)) (e : Edge) :
    ∃ b : Edge, f (edge e) = edge b ∧ b.val = (imageOf G e.val.1, imageOf G e.val.2) := by
  apply only_edge (imageOf G e.val.1) (imageOf G e.val.2) e.property.1
  · rw [← h]
    exact monotone _ (by simp [down])
  rw [← h]
  exact monotone _ (by simp [down])

/-- An infinite-image self-map preserves types, shifts each positive index
by the same amount, and sends edges to the corresponding edges. -/
theorem infinite_image (f : C(Space, Space)) (h : (range f).Infinite) :
    ∃ g : Vertex → Vertex, (∀ u, f (vertex u) = vertex (g u)) ∧
      (∀ i, (g (i, 0)).1 = i) ∧ (∀ i n, g (i, n + 1) = (i, (g (0, 0)).2 + (n + 1))) ∧
      ∀ e : Edge, ∃ b : Edge, f (edge e) = edge b ∧ b.val = (g e.val.1, g e.val.2) := by
  have hs : Small f := by
    intro z
    have hf := (small_or_all f z).resolve_right fun hh ↦ h ((finite z).subset
      (range_subset_iff.mpr hh))
    exact hf.subset (preimage_mono (singleton_subset_iff.mpr (self z)))
  obtain ⟨G, hG⟩ := shifted f hs
  have he : ∀ u, f (vertex u) = vertex (imageOf G u) := fun u ↦ hG u.1 u.2
  exact ⟨_, he, fun _ ↦ rfl, fun _ _ ↦ by simp [imageOf], on_edge f G he⟩

private abbrev Code := (Kind → ℕ) ⊕ (Space × Finset (Space × Space))

private def Fits (f : C(Space, Space)) : Code → Prop
  | .inl G => ∀ u, f (vertex u) = vertex (imageOf G u)
  | .inr (z, S) => ∀ x y, (x, y) ∈ S ↔ f x = y ∧ y ≠ z

private theorem unique (c : Code) (f g : C(Space, Space)) (hf : Fits f c) (hg : Fits g c) :
    f = g := by
  ext x
  rcases c with G | ⟨z, S⟩
  · cases x with
    | vertex v => exact (hf v).trans (hg v).symm
    | edge e =>
      obtain ⟨a, ha, ea⟩ := on_edge f G hf e
      obtain ⟨b, hb, eb⟩ := on_edge g G hg e
      rw [ha, hb, show a = b from Subtype.ext (ea.trans eb.symm)]
  by_cases h : f x = z
  · by_contra he
    exact he ((hf _ _).mp ((hg _ _).mpr ⟨rfl, fun e ↦ he (h.trans e.symm)⟩)).1
  exact ((hg _ _).mp ((hf _ _).mpr ⟨rfl, h⟩)).1.symm

private theorem code (f : C(Space, Space)) : ∃ c, Fits f c := by
  classical
  by_cases h : Small f
  · obtain ⟨G, hG⟩ := shifted f h
    exact ⟨.inl G, fun u ↦ hG u.1 u.2⟩
  unfold Small at h
  push Not at h
  obtain ⟨z, hz⟩ := h
  let hf := (almost_constant f z hz).image (fun x ↦ (x, f x))
  refine ⟨.inr (z, hf.toFinset), fun x y ↦ ?_⟩
  rw [Finite.mem_toFinset]
  constructor
  · rintro ⟨a, ha, e⟩
    cases e
    exact ⟨rfl, ha⟩
  rintro ⟨rfl, hn⟩
  exact ⟨x, hn, rfl⟩

/-- The exceptional finite graphs and the six initial indices each give countably many codes. -/
theorem countableMaps : CountableEndomorphisms Space := by
  choose c hc using code
  refine ⟨Function.Injective.countable (f := c) fun f g he ↦ unique _ f g (hc f) ?_⟩
  rw [he]
  exact hc g

end TopologyByExample.IncidenceCycles

end

end _Consolidated_003

-- Source: TopologyByExample.Spaces.OddEven
section _Consolidated_004

/-!
# The odd–even topology and the deleted integer topology

The *odd–even topology* on `ℕ` is the partition topology of the pairs `{2k, 2k + 1}`: a set is
open if and only if, with any number, it contains the other member of its pair. It is the topology
induced from the discrete topology by `n ↦ n / 2`.

The space appears in the grid as the product of the countably infinite discrete space `ℕ` with the
two-point indiscrete space; this file proves that the two are homeomorphic, by `(k, b) ↦ 2k + b`.

The *deleted integer topology* on `ℝ \ ℤ` is likewise a partition topology, that of the intervals
`(n, n + 1)`: it is induced from the discrete `ℤ` by `x ↦ ⌊x⌋`, and it is homeomorphic to the
product of the discrete `ℤ` with the indiscrete topology on `(0, 1)`, by `x ↦ (⌊x⌋, x - ⌊x⌋)`.

## Main definitions

* `TopologyByExample.oddEvenTopology`: the odd–even topology on `ℕ`.
* `TopologyByExample.deletedIntegerTopology`: the deleted integer topology on
  `TopologyByExample.DeletedInteger.Carrier`, the reals that are not integers.

## Main statements

* `TopologyByExample.isOpen_oddEvenTopology_iff`: the open sets are the unions of pairs.
* `TopologyByExample.oddEvenHomeomorph`, `TopologyByExample.nonempty_homeomorph_oddEvenTopology`:
  the odd–even topology is homeomorphic to the product of the discrete `ℕ` with the two-point
  indiscrete space.
* `TopologyByExample.isOpen_deletedIntegerTopology_iff`,
  `TopologyByExample.nonempty_homeomorph_deletedIntegerTopology`: the open sets of the deleted
  integer topology, and its homeomorphism with `ℤ × (0, 1)`, the second factor indiscrete.

## Tags

odd–even topology, deleted integer topology, partition topology

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public section

open Set Topology

namespace TopologyByExample

/-- The *odd–even topology* on `ℕ`, induced from the discrete topology by `n ↦ n / 2`: its open
sets are the unions of pairs `{2k, 2k + 1}`. -/
@[instance_reducible]
def oddEvenTopology : TopologicalSpace ℕ :=
  .induced (· / 2) inferInstance

/-- A set is open in the odd–even topology if and only if, whenever it contains a number, it
contains the other member of its pair `{2k, 2k + 1}`. -/
theorem isOpen_oddEvenTopology_iff {s : Set ℕ} :
    IsOpen[oddEvenTopology] s ↔ ∀ m n, m / 2 = n / 2 → m ∈ s → n ∈ s := by
  constructor
  · rintro ⟨t, -, rfl⟩ m n hmn hm
    simpa [mem_preimage, ← hmn] using hm
  · intro h
    refine ⟨(· / 2) '' s, isOpen_discrete _, ?_⟩
    ext n
    exact ⟨fun ⟨m, hm, hmn⟩ ↦ h m n hmn hm, fun hn ↦ ⟨n, hn, rfl⟩⟩

/-- The product of the discrete space `ℕ` with the two-point indiscrete space is homeomorphic to
`ℕ` with the odd–even topology, by `(k, b) ↦ 2k + b`. -/
def oddEvenHomeomorph : ℕ × WithTopology Bool ⊤ ≃ₜ WithTopology ℕ oddEvenTopology where
  toEquiv := ((Equiv.prodCongr (Equiv.refl ℕ) (WithTopology.equiv Bool ⊤)).trans
    (Equiv.prodComm _ _)).trans (Equiv.boolProdNatEquivNat.trans (WithTopology.equiv _ _).symm)
  continuous_toFun := by
    have hg : Continuous[_, oddEvenTopology]
        fun p : ℕ × WithTopology Bool ⊤ ↦ Nat.bit (WithTopology.ofTopology p.2) p.1 := by
      refine continuous_induced_rng.2 ?_
      have : (fun p : ℕ × WithTopology Bool ⊤ ↦
          Nat.bit (WithTopology.ofTopology p.2) p.1 / 2) = Prod.fst := by
        ext p; exact Nat.bit_div_two _ _
      simpa [Function.comp_def, this] using continuous_fst
    exact @Continuous.comp _ _ _ _ oddEvenTopology _ _ _
      (WithTopology.continuous_toTopology oddEvenTopology) hg
  continuous_invFun := by
    refine Continuous.prodMk ?_ ?_
    · exact (@Continuous.comp _ _ _ _ oddEvenTopology _ _ _ continuous_induced_dom
        (WithTopology.continuous_ofTopology oddEvenTopology)).congr
          fun n ↦ (Nat.div2_val _).symm
    · exact @Continuous.comp _ _ _ _ ⊤ _ _ _ (WithTopology.continuous_toTopology ⊤) continuous_top
/-- The product of the discrete space `ℕ` with the two-point indiscrete space is homeomorphic to
`ℕ` with the odd–even topology. -/
theorem nonempty_homeomorph_oddEvenTopology :
    Nonempty (ℕ × WithTopology Bool ⊤ ≃ₜ WithTopology ℕ oddEvenTopology) :=
  ⟨oddEvenHomeomorph⟩

/-! ### The deleted integer topology -/

namespace DeletedInteger

/-- The real numbers that are not integers. -/
abbrev Carrier : Type := {x : ℝ // x ∉ range ((↑) : ℤ → ℝ)}

/-- A real number that is not an integer has positive fractional part. -/
theorem fract_pos (x : Carrier) : 0 < Int.fract (x : ℝ) :=
  Int.fract_pos.2 fun h ↦ x.property ⟨_, h.symm⟩

/-- `x ↦ (⌊x⌋, x - ⌊x⌋)`, a bijection from `ℝ \ ℤ` onto `ℤ × (0, 1)`. -/
noncomputable def equiv : Carrier ≃ ℤ × Ioo (0 : ℝ) 1 where
  toFun x := (⌊(x : ℝ)⌋, ⟨Int.fract (x : ℝ), fract_pos x, Int.fract_lt_one _⟩)
  invFun p := ⟨p.1 + p.2, by
    rintro ⟨m, hm⟩
    have h := Int.fract_intCast (R := ℝ) m
    rw [hm, Int.fract_intCast_add, Int.fract_eq_self.2 ⟨p.2.property.1.le, p.2.property.2⟩] at h
    exact p.2.property.1.ne' h⟩
  left_inv x := Subtype.ext (Int.floor_add_fract _)
  right_inv := by
    rintro ⟨n, t, ht₀, ht₁⟩
    have hf : Int.fract t = t := Int.fract_eq_self.2 ⟨ht₀.le, ht₁⟩
    have hfl : ⌊t⌋ = 0 := Int.floor_eq_zero_iff.2 ⟨ht₀.le, ht₁⟩
    ext
    · simp [Int.floor_intCast_add, hfl]
    · simp [Int.fract_intCast_add, hf]

end DeletedInteger

/-- The *deleted integer topology* on `ℝ \ ℤ`: the partition topology of the intervals
`(n, n + 1)`, induced from the discrete `ℤ` by `x ↦ ⌊x⌋`. -/
@[instance_reducible]
noncomputable def deletedIntegerTopology : TopologicalSpace DeletedInteger.Carrier :=
  .induced (fun x ↦ ⌊(x : ℝ)⌋) inferInstance

/-- A set is open in the deleted integer topology if and only if, with any point, it contains
every point of the same interval `(n, n + 1)`. -/
theorem isOpen_deletedIntegerTopology_iff {s : Set DeletedInteger.Carrier} :
    IsOpen[deletedIntegerTopology] s ↔
      ∀ x y : DeletedInteger.Carrier, ⌊(x : ℝ)⌋ = ⌊(y : ℝ)⌋ → x ∈ s → y ∈ s := by
  constructor
  · rintro ⟨t, -, rfl⟩ x y hxy hx
    simpa [mem_preimage, ← hxy] using hx
  · intro h
    refine ⟨(fun x : DeletedInteger.Carrier ↦ ⌊(x : ℝ)⌋) '' s, isOpen_discrete _, ?_⟩
    ext y
    exact ⟨fun ⟨x, hx, hxy⟩ ↦ h x y hxy hx, fun hy ↦ ⟨y, hy, rfl⟩⟩

/-- The deleted integer topology on `ℝ \ ℤ` is homeomorphic to the product of the discrete space
`ℤ` with the indiscrete topology on `(0, 1)`. -/
theorem nonempty_homeomorph_deletedIntegerTopology :
    Nonempty (WithTopology DeletedInteger.Carrier deletedIntegerTopology ≃ₜ
      ℤ × WithTopology (Ioo (0 : ℝ) 1) ⊤) :=
  ⟨homeomorphProdOfIndiscrete (fun x : DeletedInteger.Carrier ↦ ⌊(x : ℝ)⌋)
    (DeletedInteger.equiv.trans <| Equiv.prodCongr (Equiv.refl ℤ) (WithTopology.equiv _ ⊤).symm)
    fun _ ↦ rfl⟩

end TopologyByExample

end

end _Consolidated_004

-- Source: TopologyByExample.Spaces.PengWu
section _Consolidated_005

/-!
# The Peng–Wu group

We carry out the choice of parameters preceding Definition 11 in Peng and Wu,
*A Lindelöf group with non-Lindelöf square*. At each step we avoid the inverse
images of a countable rational span under countably many affine changes of the
oscillating function. This gives independence even with integer shifts.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public section

noncomputable section

open Topology Set Filter
open TopologyByExample.OpenProblems.Solutions.MooreLSpace

namespace TopologyByExample.PengWu

/-- The oscillating function used in the coordinates. -/
def wave (x : ℝ) : ℝ := x⁻¹ * Real.sin x⁻¹

private theorem countable_level (y : ℝ) : {x : ℝ | x * Real.sin x = y}.Countable := by
  have ha : AnalyticOnNhd ℝ (fun x : ℝ ↦ x * Real.sin x) univ :=
    fun _ _ ↦ analyticAt_id.mul Real.analyticAt_sin
  have hb : AnalyticOnNhd ℝ (fun _ : ℝ ↦ y) univ := fun _ _ ↦ analyticAt_const
  rcases ha.eqOn_or_eventually_ne_of_preconnected hb isPreconnected_univ with h | h
  · have hz := h (mem_univ 0)
    have hp := h (mem_univ (Real.pi / 2))
    simp only [zero_mul, Real.sin_pi_div_two, mul_one] at hz hp
    linarith [Real.pi_pos]
  · have hd : IsDiscrete {x : ℝ | x * Real.sin x = y} := by
      simpa only [inter_univ] using isDiscrete_of_codiscreteWithin
        (s := {x : ℝ | x * Real.sin x = y}) (U := univ) h
    exact (HereditarilyLindelofSpace.isLindelof _).countable_of_isDiscrete hd

private theorem countable_wave (y : ℝ) : {x : ℝ | wave x = y}.Countable :=
  (countable_level y).preimage inv_injective

private theorem countable_span {s : Set ℝ} (h : s.Countable) :
    (↑(Submodule.span ℚ s) : Set ℝ).Countable := by
  let := h.to_subtype
  have hs : Countable (Submodule.span ℚ (range (Subtype.val : s → ℝ))) := inferInstance
  rw [Subtype.range_coe] at hs
  exact countable_coe_iff.mp hs

/-- Allow rational combinations, including rational translations. -/
def hull (s : Set ℝ) : Submodule ℚ ℝ := Submodule.span ℚ (insert 1 s)

private theorem countable_hull {s : Set ℝ} (h : s.Countable) :
    (↑(hull s) : Set ℝ).Countable := countable_span (h.insert 1)

/-- A new parameter avoids old linear combinations before and after applying the wave. -/
def Fresh (s : Set ℝ) (t : ℝ) : Prop :=
  ∀ q : ℚ, q ≠ 0 → ∀ a ∈ hull s, wave (q • t + a) ∉ hull (wave '' hull s)

/-- Countably many parameters forbid only countably many choices. -/
theorem exists_fresh {s : Set ℝ} (h : s.Countable) : ∃ t, Fresh s t := by
  have hc := countable_hull h
  have hd := countable_hull (hc.image wave)
  let bad := ⋃ q : ℚ, ⋃ (_ : q ≠ 0), ⋃ a ∈ (↑(hull s) : Set ℝ),
    ⋃ b ∈ (↑(hull (wave '' hull s)) : Set ℝ), {t : ℝ | wave (q • t + a) = b}
  have hb : bad.Countable := by
    refine countable_iUnion fun q ↦ countable_iUnion fun hq ↦ hc.biUnion fun a _ ↦
      hd.biUnion fun b _ ↦ (countable_wave b).preimage ?_
    exact (show Function.Injective (fun t : ℝ ↦ q • t + a) from
      fun _ _ he ↦ smul_right_injective ℝ (show (q : ℝ) ≠ 0 by exact_mod_cast hq)
        (by simpa [Rat.smul_def] using add_right_cancel he))
  obtain ⟨t, ht⟩ : ∃ t, t ∉ bad := by
    by_contra! hall
    exact not_countable_univ (hb.mono (fun x _ ↦ hall x))
  exact ⟨t, fun q hq a ha he ↦ ht (mem_iUnion.mpr ⟨q, mem_iUnion.mpr ⟨hq,
    mem_iUnion₂.mpr ⟨a, ha, mem_iUnion₂.mpr ⟨_, he, rfl⟩⟩⟩⟩)⟩

/-- A choice of parameters by transfinite recursion. -/
def theta : Ω → ℝ :=
  wellFounded_lt.fix fun β rec ↦
    have : Countable (Iio β) := (OmegaOne.countable_Iio β).to_subtype
    (exists_fresh (countable_range (fun a : Iio β ↦ rec a a.property))).choose

/-- The choice at each ordinal avoids the prescribed countable set. -/
theorem theta_fresh (β : Ω) : Fresh (theta '' Iio β) (theta β) := by
  conv_rhs => rw [theta, WellFounded.fix_eq]
  rw [image_eq_range]
  let : Countable (Iio β) := (OmegaOne.countable_Iio β).to_subtype
  exact (exists_fresh (countable_range (fun a : Iio β ↦ theta a))).choose_spec

open Order in
/-- Use the predecessor at a successor and an increasing cofinal sequence at a limit. -/
def ladder (β : Ω) : Set Ω := by
  classical
  exact if h : ∃ γ, β = succ γ then {h.choose} else cSeq β

open Order in
/-- The next ordinal is strictly smaller. -/
theorem ladder_step {α β : Ω} (h : α < β) :
    sInf {c ∈ ladder β | α ≤ c} < β := by
  classical
  unfold ladder
  split
  · rename_i he
    have hs := he.choose_spec
    have ha : α ≤ he.choose := lt_succ_iff.mp (hs ▸ h)
    exact (csInf_le (OrderBot.bddBelow _) (show he.choose ∈
      {c ∈ ({he.choose} : Set Ω) | α ≤ c} from ⟨rfl, ha⟩)).trans_lt
        ((lt_succ he.choose).trans_eq hs.symm)
  · exact step_lt h

/-- Maximum size of an initial segment encountered during the walk. -/
def weight (α : Ω) : Ω → ℕ :=
  wellFounded_lt.fix fun β rec ↦
    if h : α < β then max (ladder β ∩ Iio α).ncard (rec _ (ladder_step h)) else 0

/-- Record running maxima below the target, using zero when the segment is empty. -/
def traceBelow (α : Ω) : Ω → Finset Ω :=
  wellFounded_lt.fix fun β rec ↦
    if h : α < β then
      let m := sSup (ladder β ∩ Iio α)
      insert m ((rec _ (ladder_step h)).filter (m ≤ ·))
    else ∅

/-- The generator with index β vanishes from β onwards. -/
def generator (β : Ω) : Ω → ℝ := fun α ↦
  if α < β then
    wave (Int.fract (theta α * osc (fun b a ↦ weight a b) traceBelow α β + theta β))
  else 0

/-- Earlier coordinates of a generator do not vanish. -/
theorem generator_ne {α β : Ω} (h : α < β) : generator β α ≠ 0 := by
  let n := osc (fun b a ↦ weight a b) traceBelow α β
  let k := ⌊theta α * n + theta β⌋
  let M := hull (theta '' Iio β)
  have ha : theta α ∈ M := Submodule.subset_span (mem_insert_of_mem _ ⟨α, h, rfl⟩)
  have hone : (1 : ℝ) ∈ M := Submodule.subset_span (mem_insert _ _)
  have hm : theta α * n - k ∈ M := by
    have hmul := M.smul_mem (n : ℚ) ha
    have hk := M.smul_mem (k : ℚ) hone
    simpa [Rat.smul_def, mul_comm] using M.sub_mem hmul hk
  have hn := theta_fresh β 1 one_ne_zero _ hm
  rw [one_smul, ← add_sub_assoc, add_comm (theta β)] at hn
  rw [generator, ite_eq_left h]
  exact fun he ↦ hn (he.symm ▸ Submodule.zero_mem _)

/-- The group generated under pointwise addition. -/
def subgroup : AddSubgroup (Ω → ℝ) := AddSubgroup.closure (range generator)

/-- The Peng–Wu group, with the subspace topology of the product. -/
abbrev Space := ↥subgroup

/-- The indexed generating family as group elements. -/
def point (β : Ω) : Space := ⟨generator β, AddSubgroup.subset_closure (mem_range_self _)⟩

/-- All elements vanish on a final segment. -/
theorem bounded_support (x : Space) : ∃ β : Ω, ∀ α ≥ β, x.val α = 0 := by
  obtain ⟨x, hx⟩ := x
  change ∃ β : Ω, ∀ α ≥ β, x α = 0
  induction hx using AddSubgroup.closure_induction with
  | mem a ha =>
    obtain ⟨β, rfl⟩ := ha
    exact ⟨β, fun α h ↦ ite_eq_right (not_lt.mpr h)⟩
  | zero => exact ⟨⊥, fun _ _ ↦ rfl⟩
  | add a b _ _ ha hb =>
    obtain ⟨β, hβ⟩ := ha
    obtain ⟨γ, hγ⟩ := hb
    exact ⟨max β γ, fun α h ↦ by
      rw [Pi.add_apply, hβ α (le_max_left _ _ |>.trans h), zero_add,
        hγ α (le_max_right _ _ |>.trans h)]⟩
  | neg a _ ha =>
    obtain ⟨β, hβ⟩ := ha
    exact ⟨β, fun α h ↦ by rw [Pi.neg_apply, hβ α h, neg_zero]⟩

/-- The usual group operations restrict to this subspace. -/
theorem group : AdmitsTopologicalGroupStructure Space :=
  PolishSpaces.admitsTopologicalGroupStructure_of_addGroup

/-- The product is Hausdorff and regular. -/
theorem regular : RegularSpace Space ∧ T2Space Space := ⟨inferInstance, inferInstance⟩

/-- A countable family has a common tail of zeros. -/
theorem not_separable : ¬TopologicalSpace.SeparableSpace Space := by
  intro h
  obtain ⟨D, hd, hdense⟩ := h.exists_countable_dense
  choose b hb using bounded_support
  obtain ⟨δ, hδ⟩ := OmegaOne.bddAbove_of_countable (hd.image b)
  have ho : IsOpen {x : Space | x.val δ ≠ 0} :=
    isOpen_ne_fun ((continuous_apply δ).comp continuous_subtypeVal) continuous_const
  obtain ⟨x, hx, hxd⟩ := hdense.inter_open_nonempty _ ho
    ⟨point (Order.succ δ), generator_ne (Order.lt_succ δ)⟩
  exact hx (hb x δ (hδ (mem_image_of_mem b hxd)))

private def word (l : List (Ω × ℤ)) : Space :=
  (l.map fun p ↦ p.2 • point p.1).sum

private theorem word_neg (l : List (Ω × ℤ)) :
    word (l.map fun p ↦ (p.1, -p.2)) = -word l := by
  induction l with
  | nil => simp [word]
  | cons a l ih =>
    simp only [List.map_cons, word, List.sum_cons, neg_smul] at ih ⊢
    rw [ih, neg_add]

private theorem word_surjective : Function.Surjective word := by
  rintro ⟨x, hx⟩
  induction hx using AddSubgroup.closure_induction with
  | mem a ha =>
    obtain ⟨β, rfl⟩ := ha
    exact ⟨[(β, 1)], by simp [word, point]⟩
  | zero => exact ⟨[], rfl⟩
  | add a b _ _ ha hb =>
    obtain ⟨l, hl⟩ := ha
    obtain ⟨k, hk⟩ := hb
    refine ⟨l ++ k, ?_⟩
    rw [word, List.map_append, List.sum_append]
    exact congrArg₂ (· + ·) hl hk
  | neg a _ ha =>
    obtain ⟨l, hl⟩ := ha
    exact ⟨_, (word_neg l).trans (congrArg Neg.neg hl)⟩

open Cardinal in
/-- Finite integer combinations of the generators give the upper bound.
Nonseparability rules out a countable group. -/
theorem cardinality : #Space = aleph 1 := by
  have ho : #Ω = aleph 1 := by
    change #(Ordinal.omega 1 : Ordinal.{0}).ToType = _
    rw [Cardinal.mk_toType, Ordinal.card_omega]
  apply le_antisymm
  · refine (mk_le_of_surjective word_surjective).trans_eq ?_
    rw [mk_list_eq_mk, mk_prod, mk_int, ho]
    simp only [lift_id]
    exact mul_eq_left (aleph0_le_aleph 1) (aleph0_le_aleph 1) aleph0_ne_zero
  · by_contra! h
    have : Countable Space := mk_le_aleph0_iff.mp (lt_aleph_one_iff.mp h)
    exact not_separable inferInstance

end TopologyByExample.PengWu

end
end

end _Consolidated_005

-- Source: TopologyByExample.Spaces.RSWPol
section _Consolidated_006

/-!
# The Rubin–Schori–Walsh–Pol space and Pol's compactum

This file constructs two landmark infinite-dimensional Polish spaces and establishes their complete
thirty-one-property profiles for the Polish spaces study:

1. `TopologyByExample.RSWSpace`: a Rubin–Schori–Walsh–Pol space, constructed as a `G_δ` subset of
   `(ℕ → unitInterval) × ((ℕ × ℕ × Bool) → Bool) × ConvSeq` by selecting the lexicographically
   minimal point of every essential separator fiber over the Cantor cube together with a countable
   dense set of isolated seed points. It is a Polish space that is totally separated (hence
   totally disconnected and punctiform) yet strongly infinite-dimensional
   (`¬WeaklyInfiniteDimensionalSpace`).
2. `TopologyByExample.PolCompactum`: Roman Pol's 1981 compactum, constructed via Lelek's
   compactification of `RSWSpace` inside the product of two Hilbert cubes. It is a compact
   metrizable (Polish) space that is Alexandroff weakly infinite-dimensional
   (`WeaklyInfiniteDimensionalSpace`) yet not countable-dimensional
   (`¬CountableDimensionalSpace`).

This file was written by Gemini (Google's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

public noncomputable section

open Set Filter Topology TopologicalSpace Function unitInterval

namespace TopologyByExample

/-! ### Private auxiliary constructions -/

namespace RSWPol

section Aux

/-- The Hilbert cube `ℕ → unitInterval`. -/
abbrev HC := ℕ → unitInterval

/-- The Cantor cube `(ℕ × ℕ × Bool) → Bool` indexing pairs of open sets in the ambient space. -/
abbrev CantorCode := (ℕ × ℕ × Bool) → Bool

/-- The `j`-th isolated point `1 / (j + 1)` in `[0, 1]`. -/
private def sIsoVal (j : ℕ) : unitInterval :=
  ⟨1 / (j + 1 : ℝ),
    ⟨by positivity, div_le_one_of_le₀ (by linarith : (1 : ℝ) ≤ (j : ℝ) + 1) (by positivity)⟩⟩

/-- `sIsoVal j` converges to `0` in `unitInterval`. -/
private lemma tendsto_sIsoVal : Tendsto sIsoVal atTop (𝓝 (0 : unitInterval)) := by
  rw [tendsto_subtype_rng]
  simpa [sIsoVal] using tendsto_one_div_add_atTop_nhds_zero_nat (𝕜 := ℝ)

/-- The convergent sequence `{0} ∪ {1 / (j + 1) | j ∈ ℕ}` inside `[0, 1]`. -/
def convSeqSet : Set unitInterval := insert 0 (range sIsoVal)

/-- `convSeqSet` is closed in `unitInterval`. -/
private lemma isClosed_convSeqSet : IsClosed convSeqSet :=
  tendsto_sIsoVal.isCompact_insert_range.isClosed

/-- The compact convergent sequence space `{0} ∪ {1 / (j + 1) | j ∈ ℕ}`. -/
abbrev ConvSeq := convSeqSet

private instance : CompactSpace ConvSeq :=
  isCompact_iff_compactSpace.1 isClosed_convSeqSet.isCompact

/-- The limit point `0` of `ConvSeq`. -/
private def s₀ : ConvSeq := ⟨0, mem_insert 0 _⟩

/-- The `j`-th isolated point `1 / (j + 1)` of `ConvSeq`. -/
private def sIso (j : ℕ) : ConvSeq := ⟨sIsoVal j, mem_insert_of_mem 0 ⟨j, rfl⟩⟩

private lemma sIso_ne_s₀ (j : ℕ) : sIso j ≠ s₀ := by
  intro h
  have hval : (1 : ℝ) / (j + 1 : ℝ) = 0 := congrArg (fun x : ConvSeq ↦ (x.val : ℝ)) h
  have hpos : (0 : ℝ) < 1 / (j + 1 : ℝ) := by positivity
  linarith

private lemma sIso_injective : Injective sIso := by
  intro j₁ j₂ h
  have hval : (1 : ℝ) / (j₁ + 1 : ℝ) = 1 / (j₂ + 1 : ℝ) :=
    congrArg (fun x : ConvSeq ↦ (x.val : ℝ)) h
  have h1 : (j₁ + 1 : ℝ) = (j₂ + 1 : ℝ) := inv_injective (by simpa [one_div] using hval)
  exact_mod_cast (by linarith : (j₁ : ℝ) = (j₂ : ℝ))

private lemma tendsto_sIso : Tendsto sIso atTop (𝓝 s₀) :=
  tendsto_subtype_rng.2 tendsto_sIsoVal

private lemma convSeq_eq_s₀_or_sIso (s : ConvSeq) : s = s₀ ∨ ∃ j : ℕ, s = sIso j := by
  rcases s.property with h0 | ⟨j, hj⟩
  · exact Or.inl (Subtype.ext h0)
  · exact Or.inr ⟨j, Subtype.ext hj.symm⟩

private lemma isOpen_singleton_sIso (j : ℕ) : IsOpen ({sIso j} : Set ConvSeq) := by
  let a : ℝ := 1 / (j + 2 : ℝ)
  let b : ℝ := if j = 0 then 2 else 1 / (j : ℝ)
  have hcont : Continuous (fun s : ConvSeq ↦ (s.val : ℝ)) :=
    continuous_subtypeVal.comp continuous_subtypeVal
  have heq : ({sIso j} : Set ConvSeq) = (fun s : ConvSeq ↦ (s.val : ℝ)) ⁻¹' Ioo a b := by
    ext s
    simp only [mem_singleton_iff, mem_preimage, mem_Ioo]
    constructor
    · rintro rfl
      change a < 1 / (j + 1 : ℝ) ∧ 1 / (j + 1 : ℝ) < b
      refine ⟨?_, ?_⟩
      · dsimp only [a]
        exact one_div_lt_one_div_of_lt (by positivity) (by linarith)
      · rcases eq_or_ne j 0 with rfl | hj
        · simp [b]
        · have hjpos : (0 : ℝ) < (j : ℝ) := Nat.cast_pos.2 (Nat.pos_of_ne_zero hj)
          simp only [b, hj, ↓reduceIte]
          exact one_div_lt_one_div_of_lt hjpos (by linarith)
    · rintro ⟨ha, hb⟩
      rcases convSeq_eq_s₀_or_sIso s with rfl | ⟨k, rfl⟩
      · change a < (0 : ℝ) at ha
        have hapos : (0 : ℝ) < a := by dsimp only [a]; positivity
        linarith
      · change a < 1 / (k + 1 : ℝ) at ha
        change 1 / (k + 1 : ℝ) < b at hb
        have hklt : k < j + 1 := by
          by_contra hge
          push Not at hge
          have hle : (j + 2 : ℝ) ≤ (k + 1 : ℝ) := by exact_mod_cast Nat.succ_le_succ hge
          have hdiv : 1 / (k + 1 : ℝ) ≤ a := one_div_le_one_div_of_le (by positivity) hle
          linarith
        have hjlt : j ≤ k := by
          rcases eq_or_ne j 0 with rfl | hj
          · exact Nat.zero_le k
          · simp only [b, hj, ↓reduceIte] at hb
            by_contra hlt
            push Not at hlt
            have hle : (k + 1 : ℝ) ≤ (j : ℝ) := by exact_mod_cast Nat.succ_le_of_lt hlt
            have hdiv : 1 / (j : ℝ) ≤ 1 / (k + 1 : ℝ) :=
              one_div_le_one_div_of_le (by positivity) hle
            linarith
        have hkj : k = j := by omega
        rw [hkj]
  rw [heq]
  exact isOpen_Ioo.preimage hcont

private lemma totallySeparatedSpace_convSeq : TotallySeparatedSpace ConvSeq := by
  refine ⟨fun x _ y _ hxy ↦ ?_⟩
  rcases convSeq_eq_s₀_or_sIso x with rfl | ⟨j, rfl⟩
  · rcases convSeq_eq_s₀_or_sIso y with rfl | ⟨j, rfl⟩
    · exact (hxy rfl).elim
    · refine ⟨({sIso j} : Set ConvSeq)ᶜ, {sIso j}, isClosed_singleton.isOpen_compl,
        isOpen_singleton_sIso j, fun h ↦ hxy h, rfl,
        by simp, disjoint_compl_left⟩
  · refine ⟨{sIso j}, ({sIso j} : Set ConvSeq)ᶜ, isOpen_singleton_sIso j,
      isClosed_singleton.isOpen_compl, rfl, fun h ↦ hxy h.symm,
      by simp, disjoint_compl_right⟩

/-- The compact metrizable ambient space `Q × C × S`. -/
abbrev AmbY := HC × CantorCode × ConvSeq

private lemma exists_nat_basis_ambY :
    ∃ W : ℕ → Set AmbY, (∀ k, IsOpen (W k)) ∧
      ∀ U : Set AmbY, IsOpen U → ∀ y ∈ U, ∃ k, y ∈ W k ∧ W k ⊆ U := by
  obtain ⟨B, hBc, -, hBbas⟩ := TopologicalSpace.exists_countable_basis AmbY
  have _ : Countable B := hBc.to_subtype
  have hBne : B.Nonempty := by
    obtain ⟨V, hVB, _, _⟩ :=
      hBbas.exists_subset_of_mem_open (mem_univ ((fun _ ↦ 0 : HC), (fun _ ↦ false), s₀))
        isOpen_univ
    exact ⟨V, hVB⟩
  have _ : Nonempty B := hBne.to_subtype
  obtain ⟨e, he⟩ := exists_surjective_nat B
  refine ⟨fun k ↦ (e k).val, fun k ↦ hBbas.isOpen (e k).property, fun U hUo y hy ↦ ?_⟩
  obtain ⟨V, hVB, hyV, hVU⟩ := hBbas.exists_subset_of_mem_open hy hUo
  obtain ⟨k, hk⟩ := he ⟨V, hVB⟩
  exact ⟨k, by simpa [hk] using hyV, by simpa [hk] using hVU⟩

/-- Fixed countable open basis of `AmbY`. -/
private def basisW : ℕ → Set AmbY := exists_nat_basis_ambY.choose

private lemma isOpen_basisW (k : ℕ) : IsOpen (basisW k) :=
  exists_nat_basis_ambY.choose_spec.1 k

private lemma exists_basisW_subset {U : Set AmbY} (hUo : IsOpen U) {y : AmbY} (hy : y ∈ U) :
    ∃ k, y ∈ basisW k ∧ basisW k ⊆ U :=
  exists_nat_basis_ambY.choose_spec.2 U hUo y hy

/-! ### Slices, good Cantor codes, and essential separator fibers -/

private def sliceU (c : CantorCode) (n : ℕ) : Set HC :=
  {x | ∃ k, c (n, k, false) = true ∧ (x, c, s₀) ∈ basisW k}

private def sliceV (c : CantorCode) (n : ℕ) : Set HC :=
  {x | ∃ k, c (n, k, true) = true ∧ (x, c, s₀) ∈ basisW k}

private def sliceL (c : CantorCode) (n : ℕ) : Set HC :=
  (sliceU c n ∪ sliceV c n)ᶜ

private def faceA (n : ℕ) : Set HC := {x | x n = 0}

private def faceB (n : ℕ) : Set HC := {x | x n = 1}

private def CGood : Set CantorCode :=
  {c | ∀ n, Disjoint (sliceU c n) (sliceV c n) ∧
            Disjoint (sliceU c n) (faceB n) ∧
            Disjoint (sliceV c n) (faceA n)}

private lemma isOpen_sliceU (c : CantorCode) (n : ℕ) : IsOpen (sliceU c n) := by
  have heq : sliceU c n =
      ⋃ (k : ℕ) (_ : c (n, k, false) = true), (fun x : HC ↦ (x, c, s₀)) ⁻¹' basisW k := by
    ext x; simp [sliceU]
  rw [heq]
  exact isOpen_iUnion fun k ↦ isOpen_iUnion fun _ ↦
    (isOpen_basisW k).preimage (continuous_id.prodMk (continuous_const.prodMk continuous_const))

private lemma isOpen_sliceV (c : CantorCode) (n : ℕ) : IsOpen (sliceV c n) := by
  have heq : sliceV c n =
      ⋃ (k : ℕ) (_ : c (n, k, true) = true), (fun x : HC ↦ (x, c, s₀)) ⁻¹' basisW k := by
    ext x; simp [sliceV]
  rw [heq]
  exact isOpen_iUnion fun k ↦ isOpen_iUnion fun _ ↦
    (isOpen_basisW k).preimage (continuous_id.prodMk (continuous_const.prodMk continuous_const))

private lemma isClosed_sliceL (c : CantorCode) (n : ℕ) : IsClosed (sliceL c n) :=
  ((isOpen_sliceU c n).union (isOpen_sliceV c n)).isClosed_compl

private lemma isClosed_CGood : IsClosed CGood := by
  rw [← isOpen_compl_iff]
  have heq : CGoodᶜ =
      (⋃ n : ℕ, ⋃ k : ℕ, ⋃ j : ℕ, ⋃ x : HC,
        {c : CantorCode | c (n, k, false) = true} ∩
        {c : CantorCode | c (n, j, true) = true} ∩
        {c : CantorCode | (x, c, s₀) ∈ basisW k ∩ basisW j}) ∪
      (⋃ n : ℕ, ⋃ k : ℕ, ⋃ x : HC, ⋃ (_ : x ∈ faceB n),
        {c : CantorCode | c (n, k, false) = true} ∩
        {c : CantorCode | (x, c, s₀) ∈ basisW k}) ∪
      (⋃ n : ℕ, ⋃ k : ℕ, ⋃ x : HC, ⋃ (_ : x ∈ faceA n),
        {c : CantorCode | c (n, k, true) = true} ∩
        {c : CantorCode | (x, c, s₀) ∈ basisW k}) := by
    ext c
    simp only [CGood, mem_compl_iff, mem_ofPred_eq, not_forall, not_and_or,
      Set.not_disjoint_iff, mem_union, mem_iUnion, mem_inter_iff, sliceU, sliceV]
    constructor
    · rintro ⟨n, (⟨x, ⟨k, hk1, hk2⟩, ⟨j, hj1, hj2⟩⟩ | ⟨x, ⟨k, hk1, hk2⟩, hxB⟩ |
        ⟨x, ⟨k, hk1, hk2⟩, hxA⟩)⟩
      · exact Or.inl (Or.inl ⟨n, k, j, x, ⟨hk1, hj1⟩, hk2, hj2⟩)
      · exact Or.inl (Or.inr ⟨n, k, x, hxB, hk1, hk2⟩)
      · exact Or.inr ⟨n, k, x, hxA, hk1, hk2⟩
    · rintro ((⟨n, k, j, x, ⟨hk1, hj1⟩, hk2, hj2⟩ | ⟨n, k, x, hxB, hk1, hk2⟩) |
        ⟨n, k, x, hxA, hk1, hk2⟩)
      · exact ⟨n, Or.inl ⟨x, ⟨k, hk1, hk2⟩, ⟨j, hj1, hj2⟩⟩⟩
      · exact ⟨n, Or.inr (Or.inl ⟨x, ⟨k, hk1, hk2⟩, hxB⟩)⟩
      · exact ⟨n, Or.inr (Or.inr ⟨x, ⟨k, hk1, hk2⟩, hxA⟩)⟩
  rw [heq]
  have hbit : ∀ a : ℕ × ℕ × Bool, IsOpen {c : CantorCode | c a = true} := fun a ↦ by
    have hpre : {c : CantorCode | c a = true} = (fun c : CantorCode ↦ c a) ⁻¹' {true} := by
      ext c; simp
    rw [hpre]
    exact (isOpen_discrete ({true} : Set Bool)).preimage (continuous_apply a)
  have hpt : ∀ (x : HC) {U : Set AmbY}, IsOpen U → IsOpen {c : CantorCode | (x, c, s₀) ∈ U} :=
    fun x U hUo ↦ by
      have hpre : {c : CantorCode | (x, c, s₀) ∈ U} =
          (fun c : CantorCode ↦ (x, c, s₀)) ⁻¹' U := rfl
      rw [hpre]
      exact hUo.preimage (continuous_const.prodMk (continuous_id.prodMk continuous_const))
  refine ((isOpen_iUnion fun n ↦ isOpen_iUnion fun k ↦ isOpen_iUnion fun j ↦
      isOpen_iUnion fun x ↦ ((hbit _).inter (hbit _)).inter
        (hpt x ((isOpen_basisW k).inter (isOpen_basisW j)))).union
    (isOpen_iUnion fun n ↦ isOpen_iUnion fun k ↦ isOpen_iUnion fun x ↦ isOpen_iUnion fun _ ↦
      (hbit _).inter (hpt x (isOpen_basisW k)))).union
    (isOpen_iUnion fun n ↦ isOpen_iUnion fun k ↦ isOpen_iUnion fun x ↦ isOpen_iUnion fun _ ↦
      (hbit _).inter (hpt x (isOpen_basisW k)))

/-- The closed subset of `HC × CantorCode` of all `(x, c)` with `c ∈ CGood` and
`x ∈ ⋂ n, sliceL c n`. -/
private def XSet : Set (HC × CantorCode) :=
  {p | p.2 ∈ CGood ∧ ∀ n, p.1 ∈ sliceL p.2 n}

private lemma isClosed_XSet : IsClosed XSet := by
  have heq : XSet = (Prod.snd ⁻¹' CGood) ∩
      ⋂ n : ℕ, ({p : HC × CantorCode | p.1 ∈ sliceU p.2 n} ∪
                {p : HC × CantorCode | p.1 ∈ sliceV p.2 n})ᶜ := by
    ext p
    simp [XSet, sliceL]
  rw [heq]
  have hbit : ∀ a : ℕ × ℕ × Bool, IsOpen {p : HC × CantorCode | p.2 a = true} := fun a ↦ by
    have hpre : {p : HC × CantorCode | p.2 a = true} =
        (fun p : HC × CantorCode ↦ p.2 a) ⁻¹' {true} := by
      ext p; simp
    rw [hpre]
    exact (isOpen_discrete ({true} : Set Bool)).preimage
      ((continuous_apply a).comp continuous_snd)
  have hbasis : ∀ k : ℕ, IsOpen {p : HC × CantorCode | (p.1, p.2, s₀) ∈ basisW k} := fun k ↦
    (isOpen_basisW k).preimage
      (continuous_fst.prodMk (continuous_snd.prodMk continuous_const))
  refine (isClosed_CGood.preimage continuous_snd).inter (isClosed_iInter fun n ↦ ?_)
  refine (IsOpen.union ?_ ?_).isClosed_compl
  · have hU : {p : HC × CantorCode | p.1 ∈ sliceU p.2 n} =
        ⋃ k : ℕ, ({p : HC × CantorCode | p.2 (n, k, false) = true} ∩
          {p : HC × CantorCode | (p.1, p.2, s₀) ∈ basisW k}) := by
      ext p; simp [sliceU]
    rw [hU]
    exact isOpen_iUnion fun k ↦ (hbit (n, k, false)).inter (hbasis k)
  · have hV : {p : HC × CantorCode | p.1 ∈ sliceV p.2 n} =
        ⋃ k : ℕ, ({p : HC × CantorCode | p.2 (n, k, true) = true} ∩
          {p : HC × CantorCode | (p.1, p.2, s₀) ∈ basisW k}) := by
      ext p; simp [sliceV]
    rw [hV]
    exact isOpen_iUnion fun k ↦ (hbit (n, k, true)).inter (hbasis k)

/-- Finite-dimensional Poincaré–Miranda / Brouwer intersection lemma for disjoint open sets
avoiding opposite faces of `[0, 1]^N`. -/
private lemma fin_cube_avoid_opposite_faces (N : ℕ)
    (U V : Fin N → Set (Fin N → unitInterval))
    (hUo : ∀ i, IsOpen (U i)) (hVo : ∀ i, IsOpen (V i))
    (hUV : ∀ i, Disjoint (U i) (V i))
    (hUB : ∀ i, Disjoint (U i) {x | x i = 1})
    (hVA : ∀ i, Disjoint (V i) {x | x i = 0}) :
    ∃ x : Fin N → unitInterval, ∀ i : Fin N, x ∉ U i ∧ x ∉ V i := by
  let g : Fin N → (Fin N → unitInterval) → ℝ :=
    fun i x ↦ Metric.infDist x (U i)ᶜ - Metric.infDist x (V i)ᶜ
  have hg_cont : ∀ i, Continuous (g i) := fun i ↦
    (Metric.continuous_infDist_pt (U i)ᶜ).sub (Metric.continuous_infDist_pt (V i)ᶜ)
  let f : (Fin N → unitInterval) → (Fin N → unitInterval) :=
    fun x i ↦ Set.projIcc (0 : ℝ) 1 zero_le_one ((x i : ℝ) + g i x)
  have hf_cont : Continuous f :=
    continuous_pi fun i ↦ continuous_projIcc.comp
      ((continuous_subtypeVal.comp (continuous_apply i)).add (hg_cont i))
  obtain ⟨x, hx⟩ := (PolishSpaces.fixedPointProperty_fin_unitInterval N).out f hf_cont
  refine ⟨x, fun i ↦ ⟨?_, ?_⟩⟩
  · intro hxU
    have hUc_ne : (U i)ᶜ.Nonempty := ⟨fun _ ↦ 1, Set.disjoint_right.1 (hUB i) rfl⟩
    have hxVc : x ∈ (V i)ᶜ := Set.disjoint_left.1 (hUV i) hxU
    have hdV : Metric.infDist x (V i)ᶜ = 0 := Metric.infDist_zero_of_mem hxVc
    have hdU : 0 < Metric.infDist x (U i)ᶜ :=
      ((hUo i).isClosed_compl.notMem_iff_infDist_pos hUc_ne).1 (by simpa using hxU)
    have hg_pos : 0 < g i x := by simp only [g, hdV, sub_zero]; exact hdU
    have hx_lt1 : (x i : ℝ) < 1 :=
      lt_of_le_of_ne (x i).property.2 fun heq ↦
        Set.disjoint_left.1 (hUB i) hxU (Subtype.ext heq)
    have hfx : (f x i : ℝ) = (x i : ℝ) :=
      congrArg (fun z : Fin N → unitInterval ↦ (z i : ℝ)) hx
    have hgt : (x i : ℝ) < (f x i : ℝ) := by
      simp only [f, Set.coe_projIcc]
      exact lt_max_of_lt_right (lt_min hx_lt1 (by linarith))
    linarith
  · intro hxV
    have hVc_ne : (V i)ᶜ.Nonempty := ⟨fun _ ↦ 0, Set.disjoint_right.1 (hVA i) rfl⟩
    have hxUc : x ∈ (U i)ᶜ := Set.disjoint_right.1 (hUV i) hxV
    have hdU : Metric.infDist x (U i)ᶜ = 0 := Metric.infDist_zero_of_mem hxUc
    have hdV : 0 < Metric.infDist x (V i)ᶜ :=
      ((hVo i).isClosed_compl.notMem_iff_infDist_pos hVc_ne).1 (by simpa using hxV)
    have hg_neg : g i x < 0 := by simp only [g, hdU, zero_sub]; linarith
    have hx_pos : (0 : ℝ) < (x i : ℝ) :=
      lt_of_le_of_ne (x i).property.1 fun heq ↦
        Set.disjoint_left.1 (hVA i) hxV (Subtype.ext heq.symm)
    have hfx : (f x i : ℝ) = (x i : ℝ) :=
      congrArg (fun z : Fin N → unitInterval ↦ (z i : ℝ)) hx
    have hlt : (f x i : ℝ) < (x i : ℝ) := by
      simp only [f, Set.coe_projIcc]
      exact max_lt hx_pos (min_lt_of_right_lt (by linarith))
    linarith

private def padCube (N : ℕ) (y : Fin N → unitInterval) : HC :=
  fun k ↦ if h : k < N then y ⟨k, h⟩ else 0

private lemma continuous_padCube (N : ℕ) : Continuous (padCube N) := by
  refine continuous_pi fun k ↦ ?_
  by_cases h : k < N
  · simp only [padCube, h, ↓reduceDIte]; exact continuous_apply (⟨k, h⟩ : Fin N)
  · simp only [padCube, h, ↓reduceDIte]; exact continuous_const

/-- For every `c ∈ CGood`, the fiber `⋂ n, sliceL c n` is nonempty. -/
private lemma nonempty_fiber {c : CantorCode} (hc : c ∈ CGood) :
    (⋂ n, sliceL c n).Nonempty := by
  by_contra hempty
  rw [not_nonempty_iff_eq_empty] at hempty
  obtain ⟨s, hs⟩ := isCompact_univ.elim_finite_subfamily_closed (sliceL c) (isClosed_sliceL c)
    (by rw [hempty]; exact disjoint_empty _)
  let N : ℕ := s.sup id + 1
  obtain ⟨y, hy⟩ := fin_cube_avoid_opposite_faces N
    (fun i ↦ padCube N ⁻¹' sliceU c i.val)
    (fun i ↦ padCube N ⁻¹' sliceV c i.val)
    (fun i ↦ (isOpen_sliceU c i.val).preimage (continuous_padCube N))
    (fun i ↦ (isOpen_sliceV c i.val).preimage (continuous_padCube N))
    (fun i ↦ (hc i.val).1.preimage (padCube N))
    (fun i ↦ Set.disjoint_left.2 fun z hzU hz1 ↦
      Set.disjoint_left.1 (hc i.val).2.1 hzU (by simpa [faceB, padCube, i.isLt] using hz1))
    (fun i ↦ Set.disjoint_left.2 fun z hzV hz0 ↦
      Set.disjoint_left.1 (hc i.val).2.2 hzV (by simpa [faceA, padCube, i.isLt] using hz0))
  have hmem : padCube N y ∈ ⋂ n ∈ s, sliceL c n := by
    refine mem_iInter₂.2 fun n hn ↦ ?_
    have hnN : n < N := Nat.lt_succ_of_le (Finset.le_sup (f := id) hn)
    rcases hy ⟨n, hnN⟩ with ⟨hU, hV⟩
    exact fun h ↦ h.elim hU hV
  exact Set.disjoint_left.1 hs (mem_univ _) hmem

/-! ### Lexicographic minimum selection and `G_δ` structure -/

/-- `x` is the lexicographically minimal element of `K ⊆ HC`. -/
private def IsLexMin (K : Set HC) (x : HC) : Prop :=
  x ∈ K ∧ ∀ y ∈ K, ∀ n, (∀ i < n, y i = x i) → (x n : ℝ) ≤ (y n : ℝ)

private lemma isLexMin_unique {K : Set HC} {x y : HC} (hx : IsLexMin K x) (hy : IsLexMin K y) :
    x = y := by
  funext n
  induction n using Nat.strong_induction_on with
  | ind n ih =>
    have h1 : (x n : ℝ) ≤ (y n : ℝ) := hx.2 y hy.1 n fun i hi ↦ (ih i hi).symm
    have h2 : (y n : ℝ) ≤ (x n : ℝ) := hy.2 x hx.1 n fun i hi ↦ ih i hi
    exact Subtype.ext (le_antisymm h1 h2)

/-- Inductive stages minimizing coordinates `0, ..., n - 1` on `K`. -/
private def lexStage (K : Set HC) : ℕ → Set HC
  | 0 => K
  | n + 1 => {x ∈ lexStage K n | ∀ y ∈ lexStage K n, (x n : ℝ) ≤ (y n : ℝ)}

private lemma lexStage_closed_nonempty {K : Set HC} (hKc : IsClosed K) (hKne : K.Nonempty) :
    ∀ n, IsClosed (lexStage K n) ∧ (lexStage K n).Nonempty
  | 0 => ⟨hKc, hKne⟩
  | n + 1 => by
    obtain ⟨hnc, hnne⟩ := lexStage_closed_nonempty hKc hKne n
    have hcont : Continuous (fun x : HC ↦ (x n : ℝ)) :=
      continuous_subtypeVal.comp (continuous_apply n)
    obtain ⟨x₀, hx₀, hmin⟩ := hnc.isCompact.exists_isMinOn hnne hcont.continuousOn
    have heq : lexStage K (n + 1) = lexStage K n ∩ {x : HC | (x n : ℝ) ≤ (x₀ n : ℝ)} := by
      ext x
      simp only [lexStage, mem_ofPred_eq, mem_inter_iff]
      refine ⟨fun ⟨hxn, hle⟩ ↦ ⟨hxn, hle x₀ hx₀⟩,
        fun ⟨hxn, hle⟩ ↦ ⟨hxn, fun y hy ↦ hle.trans (hmin hy)⟩⟩
    exact ⟨heq ▸ hnc.inter (isClosed_le hcont continuous_const),
      ⟨x₀, hx₀, fun y hy ↦ hmin hy⟩⟩

private lemma lexStage_antitone (K : Set HC) : Antitone (lexStage K) :=
  antitone_nat_of_succ_le fun _ _ hx ↦ hx.1

private lemma exists_isLexMin {K : Set HC} (hKc : IsClosed K) (hKne : K.Nonempty) :
    ∃ x : HC, IsLexMin K x := by
  have hne : (⋂ n, lexStage K n).Nonempty :=
    IsCompact.nonempty_iInter_of_sequence_nonempty_isCompact_isClosed
      (lexStage K) (fun n ↦ lexStage_antitone K (Nat.le_succ n))
      (fun n ↦ (lexStage_closed_nonempty hKc hKne n).2)
      (lexStage_closed_nonempty hKc hKne 0).1.isCompact
      (fun n ↦ (lexStage_closed_nonempty hKc hKne n).1)
  obtain ⟨x, hx⟩ := hne
  have hx_stage : ∀ n, x ∈ lexStage K n := fun n ↦ mem_iInter.1 hx n
  have hy_stage : ∀ y ∈ K, ∀ n, (∀ i < n, y i = x i) → y ∈ lexStage K n := by
    intro y hyK n
    induction n with
    | zero => intro _; exact hyK
    | succ n ih =>
      intro hlt
      have hyn : y ∈ lexStage K n := ih fun i hi ↦ hlt i (Nat.lt_succ_of_lt hi)
      have hyn_eq : y n = x n := hlt n (Nat.lt_succ_self n)
      refine ⟨hyn, fun z hz ↦ ?_⟩
      rw [hyn_eq]
      exact (hx_stage (n + 1)).2 z hz
  exact ⟨x, hx_stage 0, fun y hyK n hlt ↦ (hx_stage (n + 1)).2 y (hy_stage y hyK n hlt)⟩

/-- The `s₀`-slice `M₀` of `RSWSpace`: lexicographically minimal fiber points over `CGood`. -/
private def M₀ : Set AmbY :=
  {z | z.2.2 = s₀ ∧ z.2.1 ∈ CGood ∧ IsLexMin (⋂ n, sliceL z.2.1 n) z.1}

private def XYSet : Set AmbY :=
  {z | z.2.2 = s₀ ∧ (z.1, z.2.1) ∈ XSet}

private lemma isClosed_XYSet : IsClosed XYSet := by
  have heq : XYSet = {z : AmbY | z.2.2 = s₀} ∩
      (fun z : AmbY ↦ (z.1, z.2.1)) ⁻¹' XSet := by
    ext z; simp [XYSet]
  rw [heq]
  exact (isClosed_eq (continuous_snd.comp continuous_snd) continuous_const).inter
    (isClosed_XSet.preimage (continuous_fst.prodMk (continuous_fst.comp continuous_snd)))

private def badLexSet (n m : ℕ) : Set AmbY :=
  {z | z.2.2 = s₀ ∧ ∃ y : HC, (y, z.2.1) ∈ XSet ∧
    (∀ i < n, y i = z.1 i) ∧ (y n : ℝ) + 1 / (m + 1 : ℝ) ≤ (z.1 n : ℝ)}

private lemma isClosed_badLexSet (n m : ℕ) : IsClosed (badLexSet n m) := by
  let B : Set (HC × AmbY) :=
    {p | p.2.2.2 = s₀} ∩
    {p | (p.1, p.2.2.1) ∈ XSet} ∩
    {p | ∀ i : Fin n, p.1 i.val = p.2.1 i.val} ∩
    {p | (p.1 n : ℝ) + 1 / (m + 1 : ℝ) ≤ (p.2.1 n : ℝ)}
  have hBc : IsClosed B := by
    have h1 : IsClosed {p : HC × AmbY | p.2.2.2 = s₀} :=
      isClosed_eq ((continuous_snd.comp continuous_snd).comp continuous_snd) continuous_const
    have h2 : IsClosed {p : HC × AmbY | (p.1, p.2.2.1) ∈ XSet} :=
      isClosed_XSet.preimage
        (continuous_fst.prodMk ((continuous_fst.comp continuous_snd).comp continuous_snd))
    have h3 : IsClosed {p : HC × AmbY | ∀ i : Fin n, p.1 i.val = p.2.1 i.val} := by
      have heq : {p : HC × AmbY | ∀ i : Fin n, p.1 i.val = p.2.1 i.val} =
          ⋂ i : Fin n, {p : HC × AmbY | p.1 i.val = p.2.1 i.val} := by ext p; simp
      rw [heq]
      exact isClosed_iInter fun i ↦ isClosed_eq
        ((continuous_apply i.val).comp continuous_fst)
        ((continuous_apply i.val).comp (continuous_fst.comp continuous_snd))
    have h4 : IsClosed {p : HC × AmbY | (p.1 n : ℝ) + 1 / (m + 1 : ℝ) ≤ (p.2.1 n : ℝ)} :=
      isClosed_le
        ((continuous_subtypeVal.comp ((continuous_apply n).comp continuous_fst)).add
          continuous_const)
        (continuous_subtypeVal.comp
          ((continuous_apply n).comp (continuous_fst.comp continuous_snd)))
    exact ((h1.inter h2).inter h3).inter h4
  have himg : Prod.snd '' B = badLexSet n m := by
    ext z
    simp only [mem_image, B, badLexSet, mem_inter_iff, mem_ofPred_eq]
    constructor
    · rintro ⟨⟨y, z'⟩, ⟨⟨⟨hs, hX⟩, hlt⟩, hle⟩, rfl⟩
      exact ⟨hs, y, hX, fun i hi ↦ hlt ⟨i, hi⟩, hle⟩
    · rintro ⟨hs, y, hX, hlt, hle⟩
      exact ⟨(y, z), ⟨⟨⟨hs, hX⟩, fun i ↦ hlt i.val i.isLt⟩, hle⟩, rfl⟩
  rw [← himg]
  exact (hBc.isCompact.image continuous_snd).isClosed

private lemma M₀_eq_inter : M₀ = XYSet ∩ ⋂ p : ℕ × ℕ, (badLexSet p.1 p.2)ᶜ := by
  ext ⟨x, c, s⟩
  simp only [M₀, XYSet, XSet, IsLexMin, badLexSet, mem_ofPred_eq, mem_inter_iff, mem_iInter,
    mem_compl_iff, not_and, not_exists, Prod.forall]
  constructor
  · rintro ⟨rfl, hc, hxL, hmin⟩
    refine ⟨⟨rfl, hc, hxL⟩, fun n m _ y hyX hlt hle ↦ ?_⟩
    have hxy : (x n : ℝ) ≤ (y n : ℝ) := hmin y hyX.2 n hlt
    have hpos : (0 : ℝ) < 1 / (m + 1 : ℝ) := by positivity
    linarith
  · rintro ⟨⟨rfl, hc, hxL⟩, hnotbad⟩
    refine ⟨rfl, hc, hxL, fun y hyL n hlt ↦ ?_⟩
    by_contra hgt
    push Not at hgt
    obtain ⟨m, hm⟩ := exists_nat_one_div_lt (sub_pos.2 hgt)
    have hle : (y n : ℝ) + 1 / (m + 1 : ℝ) ≤ (x n : ℝ) := by linarith
    exact hnotbad n m rfl y ⟨hc, hyL⟩ hlt hle

/-! ### Countable dense isolated seed `D_iso` -/

private lemma exists_dense_seq_HC_Cantor :
    ∃ d : ℕ → HC × CantorCode, DenseRange d :=
  TopologicalSpace.exists_dense_seq (HC × CantorCode)

/-- Dense sequence in `HC × CantorCode`. -/
private def denseAll : ℕ → HC × CantorCode := exists_dense_seq_HC_Cantor.choose

private lemma denseRange_denseAll : DenseRange denseAll :=
  exists_dense_seq_HC_Cantor.choose_spec

/-- Clamp coordinate `n` of the Hilbert cube factor to `0` (`false`) or `1` (`true`). -/
private def clampCoord (n : ℕ) (b : Bool) (p : HC × CantorCode) : HC × CantorCode :=
  (Function.update p.1 n (if b then 1 else 0), p.2)

private lemma continuous_clampCoord (n : ℕ) (b : Bool) : Continuous (clampCoord n b) := by
  refine Continuous.prodMk ?_ continuous_snd
  refine continuous_pi fun k ↦ ?_
  by_cases h : k = n
  · subst h
    simpa [Function.update] using (continuous_const : Continuous fun _ : HC × CantorCode ↦
      if b then (1 : unitInterval) else 0)
  · simp only [Function.update, h, ↓reduceDIte]
    exact (continuous_apply k).comp continuous_fst

/-- Seed sequence interleaving `denseAll` and all face-clamped copies with infinite repetition. -/
private def seed (j : ℕ) : HC × CantorCode :=
  let a := (Nat.unpair j).1
  let tag := (Nat.unpair a).1
  let k := (Nat.unpair a).2
  if tag = 0 then denseAll k
  else if tag % 2 = 1 then clampCoord ((tag - 1) / 2) false (denseAll k)
  else clampCoord ((tag - 2) / 2) true (denseAll k)

private lemma seed_hits_open {p : HC × CantorCode} {U : Set AmbY} (hUo : IsOpen U)
    (hpU : (p.1, p.2, s₀) ∈ U) :
    ∃ j : ℕ, ((seed j).1, (seed j).2, sIso j) ∈ U := by
  let g : (HC × CantorCode) × ConvSeq → AmbY := fun q ↦ (q.1.1, q.1.2, q.2)
  have hg : Continuous g :=
    (continuous_fst.comp continuous_fst).prodMk
      ((continuous_snd.comp continuous_fst).prodMk continuous_snd)
  obtain ⟨W₁, W₂, hW₁o, hW₂o, hpW₁, hsW₂, hWsub⟩ :=
    isOpen_prod_iff.1 (hUo.preimage hg) p s₀ hpU
  obtain ⟨k, hk⟩ := denseRange_denseAll.exists_mem_open hW₁o ⟨p, hpW₁⟩
  obtain ⟨R, hR⟩ := eventually_atTop.1 (tendsto_sIso.eventually (hW₂o.mem_nhds hsW₂))
  let a := Nat.pair 0 k
  let j := Nat.pair a R
  have hjR : R ≤ j := Nat.right_le_pair a R
  have hseed : seed j = denseAll k := by
    simp [seed, j, a, Nat.unpair_pair]
  refine ⟨j, ?_⟩
  rw [hseed]
  exact hWsub (Set.mk_mem_prod hk (hR j hjR))

private lemma seed_hits_open_face {n : ℕ} {b : Bool} {p : HC × CantorCode}
    (hp : p.1 n = if b then 1 else 0) {U : Set AmbY} (hUo : IsOpen U)
    (hpU : (p.1, p.2, s₀) ∈ U) :
    ∃ j : ℕ, ((seed j).1, (seed j).2, sIso j) ∈ U ∧ (seed j).1 n = if b then 1 else 0 := by
  let g : (HC × CantorCode) × ConvSeq → AmbY := fun q ↦ (q.1.1, q.1.2, q.2)
  have hg : Continuous g :=
    (continuous_fst.comp continuous_fst).prodMk
      ((continuous_snd.comp continuous_fst).prodMk continuous_snd)
  obtain ⟨W₁, W₂, hW₁o, hW₂o, hpW₁, hsW₂, hWsub⟩ :=
    isOpen_prod_iff.1 (hUo.preimage hg) p s₀ hpU
  have hp_clamp : clampCoord n b p = p := by
    refine Prod.ext (funext fun k ↦ ?_) rfl
    by_cases h : k = n
    · subst h; simp [clampCoord, hp]
    · simp [clampCoord, h]
  have hpre_o : IsOpen (clampCoord n b ⁻¹' W₁) := hW₁o.preimage (continuous_clampCoord n b)
  obtain ⟨k, hk⟩ := denseRange_denseAll.exists_mem_open hpre_o ⟨p, by simpa [hp_clamp] using hpW₁⟩
  obtain ⟨R, hR⟩ := eventually_atTop.1 (tendsto_sIso.eventually (hW₂o.mem_nhds hsW₂))
  let tag : ℕ := if b then 2 * n + 2 else 2 * n + 1
  let a := Nat.pair tag k
  let j := Nat.pair a R
  have hjR : R ≤ j := Nat.right_le_pair a R
  have hseed : seed j = clampCoord n b (denseAll k) := by
    cases b
    · have hmod : (2 * n + 1) % 2 = 1 := by omega
      simp [seed, j, a, tag, Nat.unpair_pair, hmod]
    · simp [seed, j, a, tag, Nat.unpair_pair]
  refine ⟨j, ?_, ?_⟩
  · rw [hseed]
    exact hWsub (Set.mk_mem_prod hk (hR j hjR))
  · rw [hseed]
    simp [clampCoord]

/-- The countable set of isolated seed points in `AmbY`. -/
private def D_iso : Set AmbY :=
  range fun j : ℕ ↦ ((seed j).1, (seed j).2, sIso j)

/-- The compact closure `K_Y = (Q × C × {s₀}) ∪ D_iso` of `D_iso` in `AmbY`. -/
private def KYSet : Set AmbY :=
  {z : AmbY | z.2.2 = s₀} ∪ D_iso

/-- The underlying set of `RSWSpace` in `AmbY`. -/
def RSWSet : Set AmbY := M₀ ∪ D_iso

private lemma rswSet_subset_kySet : RSWSet ⊆ KYSet := by
  rintro z (hM | hD)
  · exact Or.inl hM.1
  · exact Or.inr hD

private lemma isClosed_KYSet : IsClosed KYSet := by
  rw [← isOpen_compl_iff]
  have heq : KYSetᶜ = ⋃ j : ℕ,
      ((fun z : AmbY ↦ z.2.2) ⁻¹' ({sIso j} : Set ConvSeq)) ∩
      ((fun z : AmbY ↦ (z.1, z.2.1)) ⁻¹' ({seed j} : Set (HC × CantorCode))ᶜ) := by
    ext ⟨x, c, s⟩
    simp only [KYSet, D_iso, mem_compl_iff, mem_union, mem_ofPred_eq, mem_range, mem_iUnion,
      mem_inter_iff, mem_preimage, mem_singleton_iff, not_or, not_exists]
    constructor
    · rintro ⟨hs0, hnotD⟩
      rcases convSeq_eq_s₀_or_sIso s with rfl | ⟨j, rfl⟩
      · exact (hs0 rfl).elim
      · refine ⟨j, rfl, fun heq ↦ hnotD j ?_⟩
        have hx : (seed j).1 = x := congrArg Prod.fst heq.symm
        have hc : (seed j).2 = c := congrArg Prod.snd heq.symm
        exact Prod.ext hx (Prod.ext hc rfl)
    · rintro ⟨j, rfl, hne⟩
      refine ⟨sIso_ne_s₀ j, fun k hk ↦ ?_⟩
      have hkj : k = j := sIso_injective (congrArg (fun z : AmbY ↦ z.2.2) hk)
      subst hkj
      exact hne (Prod.ext (congrArg Prod.fst hk).symm (congrArg (fun z : AmbY ↦ z.2.1) hk).symm)
  rw [heq]
  exact isOpen_iUnion fun j ↦
    ((isOpen_singleton_sIso j).preimage (continuous_snd.comp continuous_snd)).inter
      (isClosed_singleton.isOpen_compl.preimage
        (continuous_fst.prodMk (continuous_fst.comp continuous_snd)))

private lemma isGδ_RSWSet : IsGδ RSWSet := by
  have hEq : RSWSet = KYSet ∩ (XYSet ∪ {z : AmbY | z.2.2 ≠ s₀}) ∩
      ⋂ p : ℕ × ℕ, (badLexSet p.1 p.2)ᶜ := by
    ext z
    simp only [RSWSet, KYSet, M₀_eq_inter, mem_union, mem_inter_iff, mem_ofPred_eq, mem_iInter,
      mem_compl_iff]
    constructor
    · rintro (⟨hXY, hnotbad⟩ | ⟨j, rfl⟩)
      · exact ⟨⟨Or.inl hXY.1, Or.inl hXY⟩, hnotbad⟩
      · exact ⟨⟨Or.inr ⟨j, rfl⟩, Or.inr (sIso_ne_s₀ j)⟩,
          fun p hbad ↦ sIso_ne_s₀ j hbad.1⟩
    · rintro ⟨⟨hzKY, hXY_or⟩, hnotbad⟩
      by_cases hs : z.2.2 = s₀
      · rcases hXY_or with hXY | hne
        · exact Or.inl ⟨hXY, hnotbad⟩
        · exact (hne hs).elim
      · rcases hzKY with hs0 | hD
        · exact (hs hs0).elim
        · exact Or.inr hD
  rw [hEq]
  have h1 : IsGδ KYSet := isClosed_KYSet.isGδ
  have h2 : IsGδ (XYSet ∪ {z : AmbY | z.2.2 ≠ s₀}) := by
    obtain ⟨S, hSo, hSc, hSeq⟩ := isClosed_XYSet.isGδ
    refine ⟨(fun U ↦ U ∪ {z : AmbY | z.2.2 ≠ s₀}) '' S, ?_, hSc.image _, ?_⟩
    · rintro _ ⟨U, hUS, rfl⟩
      exact (hSo U hUS).union
        (isClosed_eq (continuous_snd.comp continuous_snd) continuous_const).isOpen_compl
    · ext z
      simp only [mem_sInter, mem_image, forall_exists_index, and_imp, forall_apply_eq_imp_iff₂,
        mem_union, mem_ofPred_eq, hSeq]
      by_cases hs : z.2.2 = s₀ <;> simp [hs]
  have h3 : IsGδ (⋂ p : ℕ × ℕ, (badLexSet p.1 p.2)ᶜ) :=
    IsGδ.iInter_of_isOpen fun p ↦ (isClosed_badLexSet p.1 p.2).isOpen_compl
  exact (h1.inter h2).inter h3

/-- The zero code `c₀ = fun _ ↦ false` belongs to `CGood`. -/
private def zeroCode : CantorCode := fun _ ↦ false

private lemma zeroCode_mem_CGood : zeroCode ∈ CGood := by
  intro n
  have hU : sliceU zeroCode n = ∅ := by ext x; simp [sliceU, zeroCode]
  have hV : sliceV zeroCode n = ∅ := by ext x; simp [sliceV, zeroCode]
  simp [hU, hV]

private lemma zeroPt_mem_M₀ : ((fun _ ↦ 0 : HC), zeroCode, s₀) ∈ M₀ := by
  refine ⟨rfl, zeroCode_mem_CGood, ?_, fun y _ n _ ↦ (y n).property.1⟩
  refine mem_iInter.2 fun n ↦ ?_
  have hU : sliceU zeroCode n = ∅ := by ext x; simp [sliceU, zeroCode]
  have hV : sliceV zeroCode n = ∅ := by ext x; simp [sliceV, zeroCode]
  simp [sliceL, hU, hV]

/-- Extending disjoint open sets of a subspace to disjoint open sets of a completely normal
space. -/
private lemma extend_disjoint_open {Y : Type*} [TopologicalSpace Y] [CompletelyNormalSpace Y]
    {S : Set Y} {U V : Set S} (hUo : IsOpen U) (hVo : IsOpen V) (hUV : Disjoint U V) :
    ∃ U' V' : Set Y, IsOpen U' ∧ IsOpen V' ∧ Disjoint U' V' ∧
      Subtype.val ⁻¹' U' = U ∧ Subtype.val ⁻¹' V' = V := by
  obtain ⟨U₀, hU₀o, hU₀⟩ := isOpen_induced_iff.1 hUo
  obtain ⟨V₀, hV₀o, hV₀⟩ := isOpen_induced_iff.1 hVo
  have hsep1 : Disjoint (closure (Subtype.val '' U)) (Subtype.val '' V) := by
    refine Set.disjoint_right.2 fun y ⟨v, hvV, hvy⟩ hcl ↦ ?_
    subst hvy
    have hvV₀ : v.val ∈ V₀ := by
      have : v ∈ Subtype.val ⁻¹' V₀ := hV₀.symm ▸ hvV
      exact this
    obtain ⟨w, hwV₀, ⟨u, huU, rfl⟩⟩ := mem_closure_iff.1 hcl V₀ hV₀o hvV₀
    have huV : u ∈ V := hV₀ ▸ hwV₀
    exact Set.disjoint_left.1 hUV huU huV
  have hsep2 : Disjoint (Subtype.val '' U) (closure (Subtype.val '' V)) := by
    refine Set.disjoint_left.2 fun y ⟨u, huU, huy⟩ hcl ↦ ?_
    subst huy
    have huU₀ : u.val ∈ U₀ := by
      have : u ∈ Subtype.val ⁻¹' U₀ := hU₀.symm ▸ huU
      exact this
    obtain ⟨w, hwU₀, ⟨v, hvV, rfl⟩⟩ := mem_closure_iff.1 hcl U₀ hU₀o huU₀
    have hvU : v ∈ U := hU₀ ▸ hwU₀
    exact Set.disjoint_left.1 hUV hvU hvV
  obtain ⟨G, H, hGo, hHo, hUG, hVH, hGH⟩ :=
    separatedNhds_iff_disjoint.2 (completely_normal hsep1 hsep2)
  refine ⟨G ∩ U₀, H ∩ V₀, hGo.inter hU₀o, hHo.inter hV₀o,
    hGH.mono inter_subset_left inter_subset_left, ?_, ?_⟩
  · ext u
    simp only [mem_preimage, mem_inter_iff]
    refine ⟨fun h ↦ hU₀ ▸ h.2, fun hu ↦ ⟨hUG ⟨u, hu, rfl⟩, ?_⟩⟩
    have : u ∈ Subtype.val ⁻¹' U₀ := hU₀.symm ▸ hu
    exact this
  · ext v
    simp only [mem_preimage, mem_inter_iff]
    refine ⟨fun h ↦ hV₀ ▸ h.2, fun hv ↦ ⟨hVH ⟨v, hv, rfl⟩, ?_⟩⟩
    have : v ∈ Subtype.val ⁻¹' V₀ := hV₀.symm ▸ hv
    exact this

/-- Swapping two distinct isolated points of a T₁ space yields a nontrivial autohomeomorphism. -/
private lemma not_rigid_of_two_isolated {X : Type*} [TopologicalSpace X] [T1Space X]
    {a b : X} (hab : a ≠ b) (ha : IsOpen ({a} : Set X)) (hb : IsOpen ({b} : Set X)) :
    ¬RigidSpace X := by
  intro hrig
  classical
  have hcont : Continuous (Equiv.swap a b) := by
    rw [continuous_def]
    intro W hWo
    have hpre : Equiv.swap a b ⁻¹' W =
        (W \ {a, b}) ∪ (if b ∈ W then {a} else ∅) ∪ (if a ∈ W then {b} else ∅) := by
      ext z
      by_cases hza : z = a
      · subst hza; simp [hab]
      · by_cases hzb : z = b
        · subst hzb; simp [hab.symm]
        · simp [Equiv.swap_apply_of_ne_of_ne hza hzb, hza, hzb]
    rw [hpre]
    have h1 : IsOpen (W \ {a, b}) := hWo.sdiff (isClosed_singleton.union isClosed_singleton)
    have h2 : IsOpen (if b ∈ W then ({a} : Set X) else ∅) := by
      by_cases hbW : b ∈ W <;> simp [hbW, ha]
    have h3 : IsOpen (if a ∈ W then ({b} : Set X) else ∅) := by
      by_cases haW : a ∈ W <;> simp [haW, hb]
    exact (h1.union h2).union h3
  let sw : X ≃ₜ X :=
    { toEquiv := Equiv.swap a b
      continuous_toFun := hcont
      continuous_invFun := by simpa [Equiv.symm_swap] using hcont }
  have hfix : sw a = a := by rw [RigidSpace.out sw]; rfl
  exact hab (by simpa [sw] using hfix.symm)

/-- A space with a countable dense set of isolated points and at least one non-isolated point is
not countable dense homogeneous. -/
private lemma not_cdh_of_countable_dense_isolated {X : Type*} [TopologicalSpace X]
    {D : Set X} (hDc : D.Countable) (hDd : Dense D)
    (hDiso : ∀ x ∈ D, IsOpen ({x} : Set X))
    {p : X} (hp : ¬IsOpen ({p} : Set X)) :
    ¬CountableDenseHomogeneousSpace X := by
  intro _
  obtain ⟨h, hh⟩ := CountableDenseHomogeneousSpace.out D (insert p D) hDc hDd
    (hDc.insert p) (hDd.mono (subset_insert p D))
  have hp_img : p ∈ h '' D := hh.symm ▸ mem_insert p D
  obtain ⟨q, hqD, hqp⟩ := hp_img
  have hopen : IsOpen ({p} : Set X) := by
    have himg : h '' {q} = {p} := by simp [hqp]
    rw [← himg]
    exact h.isOpenMap _ (hDiso q hqD)
  exact hp hopen

/-- A T₁ space with a dense set of isolated points and a non-isolated point is not locally
connected. -/
private lemma not_locallyConnected_of_dense_isolated {X : Type*} [TopologicalSpace X] [T1Space X]
    {D : Set X} (hDd : Dense D) (hDiso : ∀ x ∈ D, IsOpen ({x} : Set X))
    {p : X} (hp : ¬IsOpen ({p} : Set X)) :
    ¬LocallyConnectedSpace X := by
  intro _
  have hUo : IsOpen (connectedComponent p) := isOpen_connectedComponent
  have hUc : IsPreconnected (connectedComponent p) := isPreconnected_connectedComponent
  have hpU : p ∈ connectedComponent p := mem_connectedComponent
  obtain ⟨q, hqU, hqD⟩ := hDd.inter_open_nonempty _ hUo ⟨p, hpU⟩
  have hqp : q ≠ p := fun h ↦ hp (h ▸ hDiso q hqD)
  have hne := hUc ({q} : Set X) ({q} : Set X)ᶜ (hDiso q hqD)
    isClosed_singleton.isOpen_compl (by intro x _; by_cases hx : x = q <;> simp [hx])
    ⟨q, hqU, rfl⟩ ⟨p, hpU, hqp.symm⟩
  obtain ⟨z, _, hz1, hz2⟩ := hne
  exact hz2 hz1

/-- Every finite cube `Fin k → unitInterval` is countable-dimensional. -/
private lemma countableDimensional_fin_unitInterval :
    ∀ k : ℕ, CountableDimensionalSpace (Fin k → unitInterval)
  | 0 => PolishSpaces.countableDimensional_of_subsingleton
  | k + 1 => by
    have _ : EmbeddableInRealLine unitInterval := ⟨Subtype.val, Topology.IsEmbedding.subtypeVal⟩
    have _ : CountableDimensionalSpace unitInterval :=
      PolishSpaces.embeddableInRealLine_countableDimensional
    have _ : CountableDimensionalSpace (Fin k → unitInterval) :=
      countableDimensional_fin_unitInterval k
    have _ : CountableDimensionalSpace (unitInterval × (Fin k → unitInterval)) :=
      PolishSpaces.prod_countableDimensional
    let e : (Fin (k + 1) → unitInterval) ≃ₜ (unitInterval × (Fin k → unitInterval)) :=
      { toFun := fun f ↦ (f 0, fun i ↦ f i.succ)
        invFun := fun p ↦ Fin.cases p.1 p.2
        left_inv := fun f ↦ funext fun i ↦ Fin.cases rfl (fun _ ↦ rfl) i
        right_inv := fun ⟨_, _⟩ ↦ rfl
        continuous_toFun :=
          (continuous_apply 0).prodMk (continuous_pi fun i ↦ continuous_apply i.succ)
        continuous_invFun := continuous_pi fun i ↦
          Fin.cases continuous_fst (fun j ↦ (continuous_apply j).comp continuous_snd) i }
    exact (Homeomorph.countableDimensionalSpace_iff e).2 inferInstance

end Aux

end RSWPol

open RSWPol

/-! ### Space 1: The Rubin–Schori–Walsh–Pol space (`RSWSpace`) -/

/-- The Rubin–Schori–Walsh–Pol space: a totally separated, strongly infinite-dimensional Polish
space obtained by selecting the lexicographically minimal point from each essential separator
fiber over the Cantor cube together with a countable dense set of isolated points. -/
abbrev RSWSpace : Type := {z : AmbY // z ∈ RSWSet}

/-- `RSWSpace` is completely metrizable (being a `G_δ` subset of the compact metrizable space
`AmbY`). -/
theorem rswSpace_completelyMetrizable : IsCompletelyMetrizableSpace RSWSpace :=
  isGδ_RSWSet.isCompletelyMetrizableSpace

/-- `RSWSpace` is separable. -/
theorem rswSpace_separable : SeparableSpace RSWSpace := inferInstance

/-- The `j`-th isolated point of `RSWSpace`. -/
private def rswIso (j : ℕ) : RSWSpace :=
  ⟨((seed j).1, (seed j).2, sIso j), Or.inr ⟨j, rfl⟩⟩

private lemma isOpen_singleton_rswIso (j : ℕ) : IsOpen ({rswIso j} : Set RSWSpace) := by
  have heq : ({rswIso j} : Set RSWSpace) =
      (fun y : RSWSpace ↦ y.val.2.2) ⁻¹' ({sIso j} : Set ConvSeq) := by
    ext ⟨⟨x, c, s⟩, hmem⟩
    simp only [mem_singleton_iff, mem_preimage]
    constructor
    · intro h
      exact congrArg (fun z : RSWSpace ↦ z.val.2.2) h
    · intro hs
      rcases hmem with hM | ⟨k, hk⟩
      · exact (sIso_ne_s₀ j (hs.symm.trans hM.1)).elim
      · have hkj : k = j := sIso_injective
          ((congrArg (fun z : AmbY ↦ z.2.2) hk).trans hs)
        subst hkj
        exact Subtype.ext hk.symm
  rw [heq]
  exact (isOpen_singleton_sIso j).preimage
    ((continuous_snd.comp continuous_snd).comp continuous_subtypeVal)

private lemma rswIso_injective : Injective rswIso := fun _ _ h ↦
  sIso_injective (congrArg (fun y : RSWSpace ↦ y.val.2.2) h)

/-- The canonical limit point `(0, zeroCode, s₀)` in `RSWSpace`. -/
private def rswZero : RSWSpace := ⟨((fun _ ↦ 0 : HC), zeroCode, s₀), Or.inl zeroPt_mem_M₀⟩

private lemma dense_range_rswIso : Dense (range rswIso) := by
  rw [dense_iff_inter_open]
  intro U hUo ⟨y, hyU⟩
  obtain ⟨W, hWo, rfl⟩ := isOpen_induced_iff.1 hUo
  have hyW : y.val ∈ W := hyU
  rcases y.property with hM | ⟨j, hj⟩
  · have hys : y.val = (y.val.1, y.val.2.1, s₀) := Prod.ext rfl (Prod.ext rfl hM.1)
    obtain ⟨j, hjW⟩ := seed_hits_open (p := (y.val.1, y.val.2.1)) hWo (hys ▸ hyW)
    exact ⟨rswIso j, hjW, j, rfl⟩
  · exact ⟨rswIso j, by change (rswIso j).val ∈ W; simpa [rswIso, hj] using hyW, j, rfl⟩

private lemma not_isOpen_singleton_rswZero : ¬IsOpen ({rswZero} : Set RSWSpace) := by
  intro hopen
  obtain ⟨y, hy1, j, rfl⟩ := dense_range_rswIso.inter_open_nonempty _ hopen (singleton_nonempty _)
  exact sIso_ne_s₀ j (congrArg (fun z : RSWSpace ↦ z.val.2.2) (mem_singleton_iff.1 hy1))

/-- `RSWSpace` is totally separated (via the continuous injection `(x, c, s) ↦ (c, s)` into the
totally separated space `CantorCode × ConvSeq`). -/
theorem rswSpace_totallySeparated : TotallySeparatedSpace RSWSpace := by
  have _ : TotallySeparatedSpace ConvSeq := totallySeparatedSpace_convSeq
  let π : RSWSpace → CantorCode × ConvSeq := fun y ↦ (y.val.2.1, y.val.2.2)
  have hπ_cont : Continuous π :=
    ((continuous_fst.comp continuous_snd).comp continuous_subtypeVal).prodMk
      ((continuous_snd.comp continuous_snd).comp continuous_subtypeVal)
  have hπ_inj : Injective π := by
    intro y₁ y₂ h
    have hc : y₁.val.2.1 = y₂.val.2.1 := congrArg Prod.fst h
    have hs : y₁.val.2.2 = y₂.val.2.2 := congrArg Prod.snd h
    rcases y₁.property with hM₁ | ⟨j₁, hj₁⟩ <;> rcases y₂.property with hM₂ | ⟨j₂, hj₂⟩
    · have hx : y₁.val.1 = y₂.val.1 := isLexMin_unique hM₁.2.2 (hc ▸ hM₂.2.2)
      exact Subtype.ext (Prod.ext hx (Prod.ext hc hs))
    · have h0 : s₀ = sIso j₂ :=
        hM₁.1.symm.trans (hs.trans (congrArg (fun z : AmbY ↦ z.2.2) hj₂.symm))
      exact (sIso_ne_s₀ j₂ h0.symm).elim
    · have h0 : sIso j₁ = s₀ :=
        (congrArg (fun z : AmbY ↦ z.2.2) hj₁).trans (hs.trans hM₂.1)
      exact (sIso_ne_s₀ j₁ h0).elim
    · have hj : j₁ = j₂ := sIso_injective
        ((congrArg (fun z : AmbY ↦ z.2.2) hj₁).trans
          (hs.trans (congrArg (fun z : AmbY ↦ z.2.2) hj₂.symm)))
      subst hj
      exact Subtype.ext (hj₁.symm.trans hj₂)
  refine ⟨fun x _ y _ hxy ↦ ?_⟩
  obtain ⟨U, V, hUo, hVo, hxU, hyV, hcov, hdisj⟩ :=
    TotallySeparatedSpace.isTotallySeparated_univ (mem_univ (π x)) (mem_univ (π y))
      (fun h ↦ hxy (hπ_inj h))
  refine ⟨π ⁻¹' U, π ⁻¹' V, hUo.preimage hπ_cont, hVo.preimage hπ_cont, hxU, hyV,
    fun z _ ↦ hcov (mem_univ (π z)), hdisj.preimage π⟩

/-- `RSWSpace` is totally disconnected. -/
theorem rswSpace_totallyDisconnected : TotallyDisconnectedSpace RSWSpace := by
  have _ : TotallySeparatedSpace RSWSpace := rswSpace_totallySeparated
  infer_instance

/-- `RSWSpace` is punctiform. -/
theorem rswSpace_punctiform : PunctiformSpace RSWSpace := by
  have _ : TotallyDisconnectedSpace RSWSpace := rswSpace_totallyDisconnected
  exact PolishSpaces.totallyDisconnected_punctiform

/-- `RSWSpace` is totally path-disconnected. -/
theorem rswSpace_totallyPathDisconnected : TotallyPathDisconnectedSpace RSWSpace := by
  have _ : PunctiformSpace RSWSpace := rswSpace_punctiform
  exact PolishSpaces.punctiform_totallyPathDisconnected

/-- `RSWSpace` has a countable dispersion set. -/
theorem rswSpace_hasCountableDispersionSet : HasCountableDispersionSet RSWSpace := by
  have _ : TotallyDisconnectedSpace RSWSpace := rswSpace_totallyDisconnected
  exact PolishSpaces.totallyDisconnected_hasCountableDispersionSet

/-- `RSWSpace` is strongly infinite-dimensional (not Alexandroff weakly infinite-dimensional). -/
theorem rswSpace_not_weaklyInfiniteDimensional : ¬WeaklyInfiniteDimensionalSpace RSWSpace := by
  classical
  intro _
  let A : ℕ → Set RSWSpace := fun n ↦ {y | y.val.1 n = 0}
  let B : ℕ → Set RSWSpace := fun n ↦ {y | y.val.1 n = 1}
  have hAB : ∀ n, IsClosed (A n) ∧ IsClosed (B n) ∧ Disjoint (A n) (B n) := fun n ↦ by
    have hcont : Continuous (fun y : RSWSpace ↦ y.val.1 n) :=
      (continuous_apply n).comp (continuous_fst.comp continuous_subtypeVal)
    refine ⟨isClosed_eq hcont continuous_const, isClosed_eq hcont continuous_const,
      Set.disjoint_left.2 fun y hyA hyB ↦ ?_⟩
    have h01 : (0 : unitInterval) = 1 := hyA.symm.trans hyB
    have := congrArg Subtype.val h01
    norm_num at this
  obtain ⟨L, hLpart, hLempty⟩ := WeaklyInfiniteDimensionalSpace.out A B hAB
  have hext : ∀ n : ℕ, ∃ UV : Set AmbY × Set AmbY,
      IsOpen UV.1 ∧ IsOpen UV.2 ∧ Disjoint UV.1 UV.2 ∧
      (∀ y ∈ A n, y.val ∈ UV.1) ∧ (∀ y ∈ B n, y.val ∈ UV.2) ∧
      Subtype.val ⁻¹' (UV.1 ∪ UV.2) = (L n)ᶜ := fun n ↦ by
    obtain ⟨_, U, V, hUo, hVo, hUV, hAU, hBV, hUVL⟩ := hLpart n
    let _ : MetricSpace AmbY := TopologicalSpace.metrizableSpaceMetric AmbY
    obtain ⟨U', V', hU'o, hV'o, hU'V', hpreU, hpreV⟩ := extend_disjoint_open hUo hVo hUV
    refine ⟨(U', V'), hU'o, hV'o, hU'V',
      fun y hy ↦ by rw [← mem_preimage, hpreU]; exact hAU hy,
      fun y hy ↦ by rw [← mem_preimage, hpreV]; exact hBV hy, ?_⟩
    rw [preimage_union, hpreU, hpreV, hUVL]
  choose UV hUo hVo hUV hAU hBV hUVL using hext
  let Utilde : ℕ → Set AmbY := fun n ↦ (UV n).1
  let Vtilde : ℕ → Set AmbY := fun n ↦ (UV n).2
  let cstar : CantorCode := fun a ↦
    if a.2.2 then decide (basisW a.2.1 ⊆ Vtilde a.1) else decide (basisW a.2.1 ⊆ Utilde a.1)
  have hsliceU : ∀ n x, x ∈ sliceU cstar n ↔ (x, cstar, s₀) ∈ Utilde n := by
    intro n x
    simp only [sliceU, cstar, Bool.false_eq_true, ↓reduceIte, decide_eq_true_eq]
    exact ⟨fun ⟨k, hsub, hmem⟩ ↦ hsub hmem, fun hx ↦ by
      obtain ⟨k, hmem, hsub⟩ := exists_basisW_subset (hUo n) hx
      exact ⟨k, hsub, hmem⟩⟩
  have hsliceV : ∀ n x, x ∈ sliceV cstar n ↔ (x, cstar, s₀) ∈ Vtilde n := by
    intro n x
    simp only [sliceV, cstar, ↓reduceIte, decide_eq_true_eq]
    exact ⟨fun ⟨k, hsub, hmem⟩ ↦ hsub hmem, fun hx ↦ by
      obtain ⟨k, hmem, hsub⟩ := exists_basisW_subset (hVo n) hx
      exact ⟨k, hsub, hmem⟩⟩
  have hcstar : cstar ∈ CGood := by
    intro n
    refine ⟨Set.disjoint_left.2 fun x hxU hxV ↦
      Set.disjoint_left.1 (hUV n) ((hsliceU n x).1 hxU) ((hsliceV n x).1 hxV), ?_, ?_⟩
    · refine Set.disjoint_left.2 fun x hxU hxB ↦ ?_
      have hxU' : (x, cstar, s₀) ∈ Utilde n := (hsliceU n x).1 hxU
      obtain ⟨j, hjU, hj1⟩ := seed_hits_open_face (n := n) (b := true) (p := (x, cstar))
        (by simpa [faceB] using hxB) (hUo n) hxU'
      have hjV : (rswIso j).val ∈ Vtilde n := hBV n (rswIso j) hj1
      exact Set.disjoint_left.1 (hUV n) hjU hjV
    · refine Set.disjoint_left.2 fun x hxV hxA ↦ ?_
      have hxV' : (x, cstar, s₀) ∈ Vtilde n := (hsliceV n x).1 hxV
      obtain ⟨j, hjV, hj0⟩ := seed_hits_open_face (n := n) (b := false) (p := (x, cstar))
        (by simpa [faceA] using hxA) (hVo n) hxV'
      have hjU : (rswIso j).val ∈ Utilde n := hAU n (rswIso j) hj0
      exact Set.disjoint_left.1 (hUV n) hjU hjV
  obtain ⟨xstar, hxstar⟩ := exists_isLexMin (isClosed_iInter (isClosed_sliceL cstar))
    (nonempty_fiber hcstar)
  let zstar : RSWSpace := ⟨(xstar, cstar, s₀), Or.inl ⟨rfl, hcstar, hxstar⟩⟩
  have hzL : zstar ∈ ⋂ n, L n := by
    refine mem_iInter.2 fun n ↦ ?_
    have hnot : zstar ∉ (L n)ᶜ := by
      rw [← hUVL n]
      rintro (hU | hV)
      · exact mem_iInter.1 hxstar.1 n (Or.inl ((hsliceU n xstar).2 hU))
      · exact mem_iInter.1 hxstar.1 n (Or.inr ((hsliceV n xstar).2 hV))
    exact not_not.1 hnot
  rw [hLempty] at hzL
  exact hzL

/-- `RSWSpace` is not countable-dimensional. -/
theorem rswSpace_not_countableDimensional : ¬CountableDimensionalSpace RSWSpace := fun _ ↦ by
  let _ : MetricSpace RSWSpace := TopologicalSpace.metrizableSpaceMetric RSWSpace
  exact rswSpace_not_weaklyInfiniteDimensional
    PolishSpaces.countableDimensional_secondCountable_completelyNormal_weaklyInfiniteDimensional

/-- `RSWSpace` is not finite-dimensional. -/
theorem rswSpace_not_finiteDimensional : ¬FiniteDimensionalSpace RSWSpace := fun _ ↦
  rswSpace_not_countableDimensional
    PolishSpaces.finiteDimensional_secondCountable_regular_countableDimensional

/-- `RSWSpace` does not have covering dimension at most `1`. -/
theorem rswSpace_not_dimAtMostOne : ¬DimAtMostOneSpace RSWSpace := fun _ ↦
  rswSpace_not_finiteDimensional PolishSpaces.dimAtMostOne_finiteDimensional

/-- `RSWSpace` does not embed into `ℝ`. -/
theorem rswSpace_not_embeddableInRealLine : ¬EmbeddableInRealLine RSWSpace := fun _ ↦
  rswSpace_not_countableDimensional PolishSpaces.embeddableInRealLine_countableDimensional

/-- `RSWSpace` is not linearly orderable. -/
theorem rswSpace_not_linearlyOrderable :
    ¬∃ o : LinearOrder RSWSpace, @OrderTopology RSWSpace _ o.toPreorder := fun h ↦
  rswSpace_not_embeddableInRealLine
    (PolishSpaces.secondCountable_linearlyOrderable_embeddableInRealLine h)

/-- `RSWSpace` is not zero-dimensional. -/
theorem rswSpace_not_zeroDimensional : ¬ZeroDimensionalSpace RSWSpace := fun _ ↦
  rswSpace_not_countableDimensional PolishSpaces.zeroDimensional_countableDimensional

/-- `RSWSpace` is not discrete. -/
theorem rswSpace_not_discrete : ¬DiscreteTopology RSWSpace := fun _ ↦
  rswSpace_not_zeroDimensional inferInstance

/-- `RSWSpace` is not σ-compact. -/
theorem rswSpace_not_sigmaCompact : ¬SigmaCompactSpace RSWSpace := fun _ ↦ by
  have _ : PunctiformSpace RSWSpace := rswSpace_punctiform
  exact rswSpace_not_zeroDimensional PolishSpaces.sigmaCompact_regular_t1_punctiform_zeroDimensional

/-- `RSWSpace` is not compact. -/
theorem rswSpace_not_compact : ¬CompactSpace RSWSpace := fun _ ↦
  rswSpace_not_sigmaCompact inferInstance

/-- `RSWSpace` is not locally compact. -/
theorem rswSpace_not_locallyCompact : ¬LocallyCompactSpace RSWSpace := fun _ ↦
  rswSpace_not_sigmaCompact inferInstance

/-- `RSWSpace` is not scattered. -/
theorem rswSpace_not_scattered : ¬ScatteredSpace RSWSpace := fun _ ↦
  rswSpace_not_sigmaCompact PolishSpaces.scattered_secondCountable_sigmaCompact

/-- `RSWSpace` has an isolated point. -/
theorem rswSpace_hasIsolatedPoint : HasIsolatedPoint RSWSpace :=
  ⟨rswIso 0, isOpen_singleton_rswIso 0⟩

/-- `RSWSpace` is not nowhere locally compact. -/
theorem rswSpace_not_nowhereLocallyCompact : ¬NowhereLocallyCompactSpace RSWSpace := by
  have _ : HasIsolatedPoint RSWSpace := rswSpace_hasIsolatedPoint
  exact PolishSpaces.hasIsolatedPoint_not_nowhereLocallyCompact

/-- `RSWSpace` is not connected. -/
theorem rswSpace_not_connected : ¬PreconnectedSpace RSWSpace := fun _ ↦ by
  have hcl : IsClopen ({rswIso 0} : Set RSWSpace) :=
    ⟨isClosed_singleton, isOpen_singleton_rswIso 0⟩
  have huniv : ({rswIso 0} : Set RSWSpace) = univ := hcl.eq_univ (singleton_nonempty _)
  have h1 : rswIso 1 ∈ ({rswIso 0} : Set RSWSpace) := huniv ▸ mem_univ _
  exact absurd (rswIso_injective (mem_singleton_iff.1 h1)) (by decide)

/-- `RSWSpace` is not path-connected. -/
theorem rswSpace_not_pathConnected : ¬PathPreconnectedSpace RSWSpace := fun _ ↦
  rswSpace_not_connected inferInstance

/-- `RSWSpace` is not locally connected. -/
theorem rswSpace_not_locallyConnected : ¬LocallyConnectedSpace RSWSpace := fun _ ↦ by
  have _ : IsCompletelyMetrizableSpace RSWSpace := rswSpace_completelyMetrizable
  have _ : TotallyPathDisconnectedSpace RSWSpace := rswSpace_totallyPathDisconnected
  exact rswSpace_not_discrete
    PolishSpaces.locallyConnected_completelyMetrizable_totallyPathDisconnected_discrete

/-- `RSWSpace` is not biconnected. -/
theorem rswSpace_not_biconnected : ¬BiconnectedSpace RSWSpace := fun _ ↦
  rswSpace_not_connected BiconnectedSpace.toPreconnectedSpace

/-- `RSWSpace` does not have a dispersion point. -/
theorem rswSpace_not_hasDispersionPoint : ¬HasDispersionPoint RSWSpace := fun _ ↦
  rswSpace_not_connected HasDispersionPoint.toPreconnectedSpace

/-- `RSWSpace` is not contractible. -/
theorem rswSpace_not_contractible : ¬ContractibleSpace RSWSpace := fun _ ↦
  rswSpace_not_pathConnected PolishSpaces.contractible_pathPreconnected

/-- `RSWSpace` does not have the fixed-point property. -/
theorem rswSpace_not_fixedPointProperty : ¬FixedPointProperty RSWSpace := fun _ ↦
  rswSpace_not_connected PolishSpaces.fixedPointProperty_preconnected

/-- `RSWSpace` is not homogeneous. -/
theorem rswSpace_not_homogeneous : ¬HomogeneousSpace RSWSpace := fun _ ↦ by
  have _ : HasIsolatedPoint RSWSpace := rswSpace_hasIsolatedPoint
  exact rswSpace_not_discrete PolishSpaces.homogeneous_hasIsolatedPoint_discrete

/-- `RSWSpace` is not bihomogeneous. -/
theorem rswSpace_not_bihomogeneous : ¬BihomogeneousSpace RSWSpace := fun _ ↦
  rswSpace_not_homogeneous PolishSpaces.bihomogeneous_homogeneous

/-- `RSWSpace` does not admit a topological group structure. -/
theorem rswSpace_not_admitsTopologicalGroupStructure :
    ¬AdmitsTopologicalGroupStructure RSWSpace := fun _ ↦
  rswSpace_not_bihomogeneous PolishSpaces.admitsTopologicalGroupStructure_bihomogeneous

/-- `RSWSpace` is not rigid. -/
theorem rswSpace_not_rigid : ¬RigidSpace RSWSpace :=
  not_rigid_of_two_isolated (fun h ↦ absurd (rswIso_injective h) (by decide))
    (isOpen_singleton_rswIso 0) (isOpen_singleton_rswIso 1)

/-- The isolated points of `RSWSpace` are dense. -/
theorem rswSpace_dense_isolated : Dense {z : RSWSpace | IsOpen ({z} : Set RSWSpace)} :=
  dense_range_rswIso.mono (by rintro _ ⟨j, rfl⟩; exact isOpen_singleton_rswIso j)

/-- `RSWSpace` is not countable dense homogeneous. -/
theorem rswSpace_not_countableDenseHomogeneous : ¬CountableDenseHomogeneousSpace RSWSpace :=
  not_cdh_of_countable_dense_isolated (countable_range rswIso) dense_range_rswIso
    (by rintro _ ⟨j, rfl⟩; exact isOpen_singleton_rswIso j)
    not_isOpen_singleton_rswZero

/-! ### Space 2: Roman Pol's 1981 compactum (`PolCompactum`) -/

namespace RSWPol

section PolAux

/-- Surjection `ℕ → ℕ × ℕ × Bool` used to interleave Cantor coordinates into the Hilbert cube. -/
private def codeDecode (m : ℕ) : ℕ × ℕ × Bool :=
  let p := Nat.unpair m
  let q := Nat.unpair p.2
  (p.1, q.1, q.2 % 2 = 1)

private lemma codeDecode_surjective : Surjective codeDecode := by
  rintro ⟨n, k, b⟩
  refine ⟨Nat.pair n (Nat.pair k (if b then 1 else 0)), ?_⟩
  cases b <;> simp [codeDecode, Nat.unpair_pair]

/-- Continuous injection `AmbY → HC` placing the `0`-th Hilbert cube coordinate at index `0`. -/
private def embY (z : AmbY) : HC
  | 0 => z.1 0
  | 1 => z.2.2.val
  | k + 2 =>
    if k % 2 = 0 then z.1 (k / 2 + 1)
    else if z.2.1 (codeDecode (k / 2)) then 1 else 0

private lemma continuous_embY : Continuous embY := by
  refine continuous_pi fun n ↦ ?_
  match n with
  | 0 => exact (continuous_apply 0).comp continuous_fst
  | 1 => exact continuous_subtypeVal.comp (continuous_snd.comp continuous_snd)
  | k + 2 =>
    by_cases h : k % 2 = 0
    · simp only [embY, h, ↓reduceIte]
      exact (continuous_apply (k / 2 + 1)).comp continuous_fst
    · simp only [embY, h, ↓reduceIte]
      have hdisc : Continuous (fun b : Bool ↦ if b then (1 : unitInterval) else 0) :=
        continuous_of_discreteTopology
      exact hdisc.comp ((continuous_apply (codeDecode (k / 2))).comp
        (continuous_fst.comp continuous_snd))

private lemma injective_embY : Injective embY := by
  intro z₁ z₂ h
  refine Prod.ext (funext fun n ↦ ?_) (Prod.ext (funext fun a ↦ ?_) ?_)
  · cases n with
    | zero => exact congrFun h 0
    | succ m =>
      have hk := congrFun h (2 * m + 2)
      have hmod : (2 * m) % 2 = 0 := by omega
      have hdiv : (2 * m) / 2 = m := by omega
      simpa [embY, hmod, hdiv] using hk
  · obtain ⟨m, rfl⟩ := codeDecode_surjective a
    have hk := congrFun h (2 * m + 1 + 2)
    have hmod : (2 * m + 1) % 2 ≠ 0 := by omega
    have hdiv : (2 * m + 1) / 2 = m := by omega
    simp only [embY, hmod, ↓reduceIte, hdiv] at hk
    cases h1 : z₁.2.1 (codeDecode m) <;> cases h2 : z₂.2.1 (codeDecode m)
    · rfl
    · simp [h1, h2] at hk
    · simp [h1, h2] at hk
    · rfl
  · exact Subtype.ext (congrFun h 1)

private lemma isClosedEmbedding_embY : Topology.IsClosedEmbedding embY :=
  continuous_embY.isClosedEmbedding injective_embY

/-- Compact image `K_Q = embY '' KYSet ⊆ HC`. -/
private def K_Q : Set HC := embY '' KYSet

/-- `G_δ` image `M_Q = embY '' RSWSet ⊆ K_Q`. -/
private def M_Q : Set HC := embY '' RSWSet

private lemma isClosed_K_Q : IsClosed K_Q :=
  isClosedEmbedding_embY.isClosedMap _ isClosed_KYSet

/-- Witness point in `KYSet \ RSWSet`. -/
private def remPtY : AmbY := (fun _ ↦ 1, zeroCode, s₀)

private lemma remPtY_mem_KYSet_diff_RSWSet : remPtY ∈ KYSet \ RSWSet := by
  refine ⟨Or.inl rfl, ?_⟩
  rintro (hM | ⟨j, hj⟩)
  · have hle := hM.2.2.2 (fun _ ↦ 0) zeroPt_mem_M₀.2.2.1 0 (fun _ hi ↦ (Nat.not_lt_zero _ hi).elim)
    change (1 : ℝ) ≤ 0 at hle
    linarith
  · exact sIso_ne_s₀ j (congrArg (fun z : AmbY ↦ z.2.2) hj)

private lemma exists_nat_open_RSWSet :
    ∃ G : ℕ → Set AmbY, (∀ m, IsOpen (G m)) ∧ RSWSet = ⋂ m, G m := by
  obtain ⟨S, hSo, hSc, hSeq⟩ := isGδ_RSWSet
  by_cases hSne : S.Nonempty
  · have _ : Countable S := hSc.to_subtype
    have _ : Nonempty S := hSne.to_subtype
    obtain ⟨e, he⟩ := exists_surjective_nat S
    refine ⟨fun m ↦ (e m).val, fun m ↦ hSo _ (e m).property, ?_⟩
    rw [hSeq]
    ext z
    simp only [mem_sInter, mem_iInter]
    refine ⟨fun h m ↦ h _ (e m).property, fun h U hUS ↦ ?_⟩
    obtain ⟨m, hm⟩ := he ⟨U, hUS⟩
    have hm' : (e m).val = U := congrArg Subtype.val hm
    rw [← hm']
    exact h m
  · rw [not_nonempty_iff_eq_empty] at hSne
    rw [hSne, sInter_empty] at hSeq
    exact ⟨fun _ ↦ univ, fun _ ↦ isOpen_univ, by rw [hSeq, iInter_const]⟩

private def openRSW : ℕ → Set AmbY := exists_nat_open_RSWSet.choose

private lemma isOpen_openRSW (m : ℕ) : IsOpen (openRSW m) :=
  exists_nat_open_RSWSet.choose_spec.1 m

private lemma rswSet_eq_iInter_openRSW : RSWSet = ⋂ m, openRSW m :=
  exists_nat_open_RSWSet.choose_spec.2

/-- Increasing sequence of compact subsets exhausting `K_Q \ M_Q`, with `remExhaust 0 = ∅` so that
the `0`-th Lelek coordinate stays `1` everywhere. -/
private def remExhaust : ℕ → Set HC
  | 0 => ∅
  | m + 1 => {embY remPtY} ∪ ⋃ i : Fin (m + 1), embY '' (KYSet \ openRSW i.val)

private lemma isClosed_remExhaust : ∀ n, IsClosed (remExhaust n)
  | 0 => isClosed_empty
  | _ + 1 => isClosed_singleton.union (isClosed_iUnion_of_finite fun i ↦
      isClosedEmbedding_embY.isClosedMap _ (isClosed_KYSet.sdiff (isOpen_openRSW i.val)))

private lemma remExhaust_nonempty (_m : ℕ) : (remExhaust (_m + 1)).Nonempty :=
  ⟨embY remPtY, Or.inl rfl⟩

private lemma remExhaust_subset_diff : ∀ n, remExhaust n ⊆ K_Q \ M_Q
  | 0 => empty_subset _
  | m + 1 => by
    rintro x (rfl | hx)
    · refine ⟨⟨remPtY, remPtY_mem_KYSet_diff_RSWSet.1, rfl⟩, ?_⟩
      rintro ⟨y, hyR, hy⟩
      exact remPtY_mem_KYSet_diff_RSWSet.2 (injective_embY hy ▸ hyR)
    · obtain ⟨i, y, ⟨hyK, hynotG⟩, rfl⟩ := mem_iUnion.1 hx
      refine ⟨⟨y, hyK, rfl⟩, ?_⟩
      rintro ⟨y', hy'R, hy'⟩
      have hEq : y' = y := injective_embY hy'
      subst hEq
      rw [rswSet_eq_iInter_openRSW] at hy'R
      exact hynotG (mem_iInter.1 hy'R i.val)

private lemma remExhaust_mono : Monotone remExhaust := by
  refine monotone_nat_of_le_succ fun n ↦ ?_
  cases n with
  | zero => exact empty_subset _
  | succ m =>
    rintro x (hx | hx)
    · exact Or.inl hx
    · obtain ⟨i, hi⟩ := mem_iUnion.1 hx
      exact Or.inr (mem_iUnion.2 ⟨i.castSucc, hi⟩)

private lemma iUnion_remExhaust_eq : (⋃ m : ℕ, remExhaust (m + 1)) = K_Q \ M_Q := by
  refine Subset.antisymm (iUnion_subset fun m ↦ remExhaust_subset_diff (m + 1)) ?_
  rintro x ⟨⟨y, hyK, rfl⟩, hnotM⟩
  have hynotR : y ∉ RSWSet := fun hyR ↦ hnotM ⟨y, hyR, rfl⟩
  rw [rswSet_eq_iInter_openRSW] at hynotR
  simp only [mem_iInter, not_forall] at hynotR
  obtain ⟨m, hm⟩ := hynotR
  exact mem_iUnion.2 ⟨m, Or.inr (mem_iUnion.2 ⟨Fin.last m, ⟨y, ⟨hyK, hm⟩, rfl⟩⟩)⟩

/-- Compatible metric on the Hilbert cube `HC`. -/
@[instance_reducible]
private def hcMetric : MetricSpace HC := TopologicalSpace.metrizableSpaceMetric HC

/-- The `n`-th distance coordinate of Lelek's map: constant `1` at `n = 0`, and
`min 1 (infDist x (remExhaust (m + 1)))` at `n = m + 1`. -/
private def lelekD : ℕ → HC → unitInterval
  | 0, _ => 1
  | m + 1, x =>
    ⟨min 1 (@Metric.infDist HC hcMetric.toPseudoMetricSpace x (remExhaust (m + 1))),
      ⟨le_min zero_le_one
        (@Metric.infDist_nonneg HC hcMetric.toPseudoMetricSpace (remExhaust (m + 1)) x),
        min_le_left _ _⟩⟩

private lemma continuous_lelekD : ∀ n, Continuous (lelekD n)
  | 0 => continuous_const
  | m + 1 =>
    (continuous_const.min
      (@Metric.continuous_infDist_pt HC hcMetric.toPseudoMetricSpace
        (remExhaust (m + 1)))).subtype_mk _

private lemma lelekD_pos_of_mem_M_Q {x : HC} (hx : x ∈ M_Q) : ∀ n, (0 : ℝ) < (lelekD n x : ℝ)
  | 0 => zero_lt_one
  | m + 1 => by
    change 0 < min (1 : ℝ) (@Metric.infDist HC hcMetric.toPseudoMetricSpace x (remExhaust (m + 1)))
    refine lt_min zero_lt_one ?_
    have hnot : x ∉ remExhaust (m + 1) := fun h ↦ (remExhaust_subset_diff (m + 1) h).2 hx
    exact ((@IsClosed.notMem_iff_infDist_pos HC hcMetric.toPseudoMetricSpace _ _
      (isClosed_remExhaust (m + 1)) (remExhaust_nonempty m)).1 hnot)

private lemma lelekD_eq_zero_of_mem_remExhaust {m : ℕ} {x : HC} (hx : x ∈ remExhaust (m + 1))
    {n : ℕ} (hn : m + 1 ≤ n) : lelekD n x = 0 := by
  rcases Nat.exists_eq_add_of_le hn with ⟨d, rfl⟩
  have hmd : m + 1 + d = (m + d) + 1 := by omega
  rw [hmd]
  have hmem : x ∈ remExhaust (m + d + 1) := remExhaust_mono (by omega) hx
  have hzero : @Metric.infDist HC hcMetric.toPseudoMetricSpace x (remExhaust (m + d + 1)) = 0 :=
    @Metric.infDist_zero_of_mem HC hcMetric.toPseudoMetricSpace _ _ hmem
  apply Subtype.ext
  change min (1 : ℝ)
    (@Metric.infDist HC hcMetric.toPseudoMetricSpace x (remExhaust (m + d + 1))) = 0
  rw [hzero, min_eq_right zero_le_one]

/-- Lelek's map `HC → HC × HC` sending `x` to `(d_n(x), d_n(x) · x_n)`. -/
private def lelekFun (x : HC) : HC × HC :=
  (fun n ↦ lelekD n x,
   fun n ↦ ⟨(lelekD n x : ℝ) * (x n : ℝ),
     ⟨mul_nonneg (lelekD n x).property.1 (x n).property.1,
      (mul_le_mul (lelekD n x).property.2 (x n).property.2 (x n).property.1 zero_le_one).trans
        (by norm_num)⟩⟩)

private lemma continuous_lelekFun : Continuous lelekFun :=
  (continuous_pi continuous_lelekD).prodMk
    (continuous_pi fun n ↦
      ((continuous_subtypeVal.comp (continuous_lelekD n)).mul
        (continuous_subtypeVal.comp (continuous_apply n))).subtype_mk _)

/-- Continuous left inverse of `lelekFun` on points whose first-component coordinates are
positive. -/
private def lelekInv (q : HC × HC) : HC :=
  fun n ↦ Set.projIcc (0 : ℝ) 1 zero_le_one ((q.2 n : ℝ) / (q.1 n : ℝ))

private lemma lelekInv_lelekFun {x : HC} (hx : x ∈ M_Q) : lelekInv (lelekFun x) = x := by
  funext n
  have hpos : (0 : ℝ) < (lelekD n x : ℝ) := lelekD_pos_of_mem_M_Q hx n
  apply Subtype.ext
  change (Set.projIcc (0 : ℝ) 1 zero_le_one
    (((lelekD n x : ℝ) * (x n : ℝ)) / (lelekD n x : ℝ)) : ℝ) = (x n : ℝ)
  rw [mul_div_cancel_left₀ _ hpos.ne', Set.coe_projIcc]
  rw [min_eq_right (x n).property.2, max_eq_right (x n).property.1]

private lemma continuousAt_lelekInv {q : HC × HC} (hq : ∀ n, (0 : ℝ) < (q.1 n : ℝ)) :
    ContinuousAt lelekInv q := by
  rw [continuousAt_pi]
  intro n
  have h1 : ContinuousAt (fun p : HC × HC ↦ (p.2 n : ℝ)) q :=
    (continuous_subtypeVal.comp ((continuous_apply n).comp continuous_snd)).continuousAt
  have h2 : ContinuousAt (fun p : HC × HC ↦ (p.1 n : ℝ)) q :=
    (continuous_subtypeVal.comp ((continuous_apply n).comp continuous_fst)).continuousAt
  exact continuous_projIcc.continuousAt.comp (h1.div h2 (hq n).ne')

/-- Underlying set of `PolCompactum` in `HC × HC`. -/
def PolSet : Set (HC × HC) := lelekFun '' K_Q

end PolAux

end RSWPol

/-- Roman Pol's 1981 compactum: a compact metrizable (Polish), Alexandroff weakly
infinite-dimensional, non-countable-dimensional space constructed as the Lelek compactification of
`RSWSpace`. -/
abbrev PolCompactum : Type := {q : HC × HC // q ∈ PolSet}

/-- `PolCompactum` is compact. -/
theorem polCompactum_compact : CompactSpace PolCompactum :=
  isCompact_iff_compactSpace.1 (isClosed_K_Q.isCompact.image continuous_lelekFun)

/-- `PolCompactum` is metrizable. -/
theorem polCompactum_metrizable : MetrizableSpace PolCompactum := inferInstance

/-- `PolCompactum` is completely metrizable. -/
theorem polCompactum_completelyMetrizable : IsCompletelyMetrizableSpace PolCompactum := by
  have _ : CompactSpace PolCompactum := polCompactum_compact
  let _ : MetricSpace PolCompactum := TopologicalSpace.metrizableSpaceMetric PolCompactum
  infer_instance

/-- `PolCompactum` is separable. -/
theorem polCompactum_separable : SeparableSpace PolCompactum := inferInstance

/-- `PolCompactum` is locally compact. -/
theorem polCompactum_locallyCompact : LocallyCompactSpace PolCompactum := by
  have _ : CompactSpace PolCompactum := polCompactum_compact
  infer_instance

/-- `PolCompactum` is σ-compact. -/
theorem polCompactum_sigmaCompact : SigmaCompactSpace PolCompactum := by
  have _ : CompactSpace PolCompactum := polCompactum_compact
  infer_instance

/-- The canonical topological embedding of `RSWSpace` into `PolCompactum`. -/
def rswToPol (y : RSWSpace) : PolCompactum :=
  ⟨lelekFun (embY y.val), embY y.val, ⟨y.val, rswSet_subset_kySet y.property, rfl⟩, rfl⟩

private lemma continuous_rswToPol : Continuous rswToPol :=
  (continuous_lelekFun.comp (continuous_embY.comp continuous_subtypeVal)).subtype_mk _

private lemma rswToPol_pos (y : RSWSpace) (n : ℕ) : (0 : ℝ) < ((rswToPol y).val.1 n : ℝ) :=
  lelekD_pos_of_mem_M_Q ⟨y.val, y.property, rfl⟩ n

/-- `rswToPol` is a topological embedding of `RSWSpace` into `PolCompactum`. -/
theorem isEmbedding_rswToPol : Topology.IsEmbedding rswToPol := by
  have hleft : ∀ y : RSWSpace, lelekInv (rswToPol y).val = embY y.val := fun y ↦
    lelekInv_lelekFun ⟨y.val, y.property, rfl⟩
  have hinj : Injective rswToPol := fun y₁ y₂ h ↦ by
    have h1 : embY y₁.val = embY y₂.val := by
      rw [← hleft y₁, ← hleft y₂, h]
    exact Subtype.ext (injective_embY h1)
  refine ⟨⟨?_⟩, hinj⟩
  ext U
  rw [isOpen_induced_iff]
  constructor
  · intro hUo
    have hind : Topology.IsInducing (fun y : RSWSpace ↦ embY y.val) :=
      isClosedEmbedding_embY.isInducing.comp Topology.IsInducing.subtypeVal
    obtain ⟨V, hVo, hVU⟩ := hind.isOpen_iff.1 hUo
    let W₀ : Set (HC × HC) := interior (lelekInv ⁻¹' V)
    refine ⟨Subtype.val ⁻¹' W₀, isOpen_interior.preimage continuous_subtypeVal, ?_⟩
    ext y
    simp only [mem_preimage, W₀]
    constructor
    · intro hy
      have hy' : (rswToPol y).val ∈ interior (lelekInv ⁻¹' V) := hy
      have hmem : (rswToPol y).val ∈ lelekInv ⁻¹' V := interior_subset hy'
      change lelekInv (rswToPol y).val ∈ V at hmem
      rw [hleft y] at hmem
      exact hVU ▸ hmem
    · intro hyU
      have hmemV : lelekInv (rswToPol y).val ∈ V := by
        rw [hleft y]
        have : y ∈ (fun z : RSWSpace ↦ embY z.val) ⁻¹' V := hVU.symm ▸ hyU
        exact this
      have hnhds : lelekInv ⁻¹' V ∈ 𝓝 (rswToPol y).val :=
        (continuousAt_lelekInv (rswToPol_pos y)).preimage_mem_nhds (hVo.mem_nhds hmemV)
      exact mem_interior_iff_mem_nhds.2 hnhds
  · rintro ⟨W, hWo, rfl⟩
    exact hWo.preimage continuous_rswToPol

/-- `PolCompactum` is not countable-dimensional (since it contains an embedded copy of
`RSWSpace`). -/
theorem polCompactum_not_countableDimensional : ¬CountableDimensionalSpace PolCompactum := fun _ ↦
  rswSpace_not_countableDimensional
    (PolishSpaces.countableDimensionalSpace_of_isEmbedding isEmbedding_rswToPol)

/-- `PolCompactum` is Alexandroff weakly infinite-dimensional. -/
theorem polCompactum_weaklyInfiniteDimensional : WeaklyInfiniteDimensionalSpace PolCompactum := by
  have _ : CompactSpace PolCompactum := polCompactum_compact
  let _ : MetricSpace PolCompactum := TopologicalSpace.metrizableSpaceMetric PolCompactum
  let P_M : Set PolCompactum := range rswToPol
  let R_m : ℕ → Set PolCompactum := fun m ↦
    Subtype.val ⁻¹' (lelekFun '' remExhaust (m + 1))
  have hPR_sub : P_Mᶜ ⊆ ⋃ m : ℕ, R_m m := by
    intro p hpnotM
    obtain ⟨x, hxK, hxp⟩ := p.property
    have hxnotM : x ∉ M_Q := by
      rintro ⟨y, hyR, rfl⟩
      exact hpnotM ⟨⟨y, hyR⟩, Subtype.ext hxp⟩
    have hxrem : x ∈ ⋃ m : ℕ, remExhaust (m + 1) := iUnion_remExhaust_eq.symm ▸ ⟨hxK, hxnotM⟩
    obtain ⟨m, hm⟩ := mem_iUnion.1 hxrem
    exact mem_iUnion.2 ⟨m, x, hm, hxp⟩
  have hRm_cd : ∀ m : ℕ, CountableDimensionalSpace (R_m m) := fun m ↦ by
    have hRm_closed : IsClosed (R_m m) :=
      (((isClosed_remExhaust (m + 1)).isCompact.image continuous_lelekFun).isClosed).preimage
        continuous_subtypeVal
    have _ : CompactSpace (R_m m) := isCompact_iff_compactSpace.1 hRm_closed.isCompact
    let proj : R_m m → (Fin (m + 1) → unitInterval) × (Fin (m + 1) → unitInterval) :=
      fun p ↦ (fun i ↦ p.val.val.1 i.val, fun i ↦ p.val.val.2 i.val)
    have hproj_cont : Continuous proj :=
      (continuous_pi fun i ↦ (continuous_apply i.val).comp
        (continuous_fst.comp (continuous_subtypeVal.comp continuous_subtypeVal))).prodMk
      (continuous_pi fun i ↦ (continuous_apply i.val).comp
        (continuous_snd.comp (continuous_subtypeVal.comp continuous_subtypeVal)))
    have hproj_inj : Injective proj := by
      intro p₁ p₂ h
      obtain ⟨x₁, hx₁, hpx₁⟩ := p₁.property
      obtain ⟨x₂, hx₂, hpx₂⟩ := p₂.property
      refine Subtype.ext (Subtype.ext (Prod.ext (funext fun n ↦ ?_) (funext fun n ↦ ?_)))
      · by_cases hn : n < m + 1
        · exact congrFun (congrArg Prod.fst h) ⟨n, hn⟩
        · have hge : m + 1 ≤ n := not_lt.1 hn
          have h1 : p₁.val.val.1 n = 0 := by
            rw [← hpx₁]; exact lelekD_eq_zero_of_mem_remExhaust hx₁ hge
          have h2 : p₂.val.val.1 n = 0 := by
            rw [← hpx₂]; exact lelekD_eq_zero_of_mem_remExhaust hx₂ hge
          exact h1.trans h2.symm
      · by_cases hn : n < m + 1
        · exact congrFun (congrArg Prod.snd h) ⟨n, hn⟩
        · have hge : m + 1 ≤ n := not_lt.1 hn
          have hd1 : lelekD n x₁ = 0 := lelekD_eq_zero_of_mem_remExhaust hx₁ hge
          have hd2 : lelekD n x₂ = 0 := lelekD_eq_zero_of_mem_remExhaust hx₂ hge
          have h1 : p₁.val.val.2 n = 0 := by
            rw [← hpx₁]; apply Subtype.ext; change (lelekD n x₁ : ℝ) * (x₁ n : ℝ) = 0
            simp [hd1]
          have h2 : p₂.val.val.2 n = 0 := by
            rw [← hpx₂]; apply Subtype.ext; change (lelekD n x₂ : ℝ) * (x₂ n : ℝ) = 0
            simp [hd2]
          exact h1.trans h2.symm
    have hproj_emb : Topology.IsEmbedding proj :=
      (hproj_cont.isClosedEmbedding hproj_inj).isEmbedding
    have _ : CountableDimensionalSpace (Fin (m + 1) → unitInterval) :=
      countableDimensional_fin_unitInterval (m + 1)
    have _ : CountableDimensionalSpace
        ((Fin (m + 1) → unitInterval) × (Fin (m + 1) → unitInterval)) :=
      PolishSpaces.prod_countableDimensional
    exact PolishSpaces.countableDimensionalSpace_of_isEmbedding hproj_emb
  have hZ_all : ∀ m : ℕ, ∃ A : ℕ → Set (R_m m),
      (⋃ k, A k) = univ ∧ ∀ k, ZeroDimensionalSpace (A k) := fun m ↦ (hRm_cd m).out
  choose A_m hA_cov hA_zd using hZ_all
  let Z : ℕ → Set PolCompactum := fun j ↦
    let p := Nat.unpair j
    Subtype.val '' A_m p.1 p.2
  have hZ_zd : ∀ j : ℕ, ZeroDimensionalSpace (Z j) := fun j ↦ by
    let m := (Nat.unpair j).1
    let k := (Nat.unpair j).2
    have _ : ZeroDimensionalSpace (A_m m k) := hA_zd m k
    have hmem : ∀ z : Z j, ∃ a : A_m m k, a.val.val = z.val := fun z ↦ by
      rcases z.property with ⟨x, hx, hxz⟩
      exact ⟨⟨x, hx⟩, hxz⟩
    let e : A_m m k ≃ₜ Z j :=
      { toFun := fun a ↦ ⟨a.val.val, a.val, a.property, rfl⟩
        invFun := fun z ↦ (hmem z).choose
        left_inv := fun a ↦ Subtype.ext (Subtype.ext (hmem _).choose_spec)
        right_inv := fun z ↦ Subtype.ext (hmem z).choose_spec
        continuous_toFun :=
          (continuous_subtypeVal.comp continuous_subtypeVal).subtype_mk _
        continuous_invFun := by
          rw [continuous_induced_rng]
          rw [continuous_induced_rng]
          have hcomp : (fun z : Z j ↦ ((hmem z).choose : A_m m k).val.val) = Subtype.val := by
            funext z; exact (hmem z).choose_spec
          simpa [Function.comp_def, hcomp] using
            (continuous_subtypeVal : Continuous (Subtype.val : Z j → PolCompactum)) }
    exact (Homeomorph.zeroDimensionalSpace_iff e).1 inferInstance
  have hPR_Z : P_Mᶜ ⊆ ⋃ j : ℕ, Z j := by
    intro p hp
    obtain ⟨m, hm⟩ := mem_iUnion.1 (hPR_sub hp)
    obtain ⟨k, hk⟩ := mem_iUnion.1 (hA_cov m ▸ mem_univ (⟨p, hm⟩ : R_m m))
    refine mem_iUnion.2 ⟨Nat.pair m k, ?_⟩
    have hZeq : Z (Nat.pair m k) = Subtype.val '' A_m m k := by
      dsimp only [Z]
      rw [Nat.unpair_pair]
    rw [hZeq]
    exact ⟨⟨p, hm⟩, hk, rfl⟩
  refine ⟨fun A B hAB ↦ ?_⟩
  have hstep : ∀ k : ℕ, ∃ L : Set PolCompactum,
      IsPartitionBetween L (A (k + 1)) (B (k + 1)) ∧ Disjoint L (Z k) := fun k ↦
    PolishSpaces.exists_partitionBetween_disjoint_of_zeroDimensional (hZ_zd k)
      (hAB (k + 1)).1 (hAB (k + 1)).2.1 (hAB (k + 1)).2.2
  choose L_succ hL_succ_part hL_succ_disj using hstep
  let K_L : Set PolCompactum := ⋂ k : ℕ, L_succ k
  have hKL_closed : IsClosed K_L := isClosed_iInter fun k ↦ (hL_succ_part k).1
  have _ : CompactSpace K_L := isCompact_iff_compactSpace.1 hKL_closed.isCompact
  have hKL_sub : K_L ⊆ P_M := by
    intro p hp
    by_contra hpnotM
    obtain ⟨k, hk⟩ := mem_iUnion.1 (hPR_Z hpnotM)
    exact Set.disjoint_left.1 (hL_succ_disj k) (mem_iInter.1 hp k) hk
  have hKL_td : TotallyDisconnectedSpace K_L := by
    have _ : TotallyDisconnectedSpace RSWSpace := rswSpace_totallyDisconnected
    have hpre : ∀ p : K_L, ∃ y : RSWSpace, rswToPol y = p.val := fun p ↦ hKL_sub p.property
    let g : K_L → RSWSpace := fun p ↦ (hpre p).choose
    have hg_eq : rswToPol ∘ g = Subtype.val := funext fun p ↦ (hpre p).choose_spec
    have hg_cont : Continuous g := isEmbedding_rswToPol.continuous_iff.2
      (hg_eq.symm ▸ continuous_subtypeVal)
    have hg_inj : Injective g := fun p₁ p₂ h ↦ Subtype.ext (by
      have := congrArg rswToPol h
      simpa [g, (hpre p₁).choose_spec, (hpre p₂).choose_spec] using this)
    refine ⟨fun s _ hs a ha b hb ↦ ?_⟩
    exact hg_inj (TotallyDisconnectedSpace.isTotallyDisconnected_univ (g '' s) (subset_univ _)
      (hs.image g hg_cont.continuousOn) ⟨a, ha, rfl⟩ ⟨b, hb, rfl⟩)
  have _ : PunctiformSpace K_L := PolishSpaces.totallyDisconnected_punctiform
  have hKL_zd : ZeroDimensionalSpace K_L :=
    PolishSpaces.sigmaCompact_regular_t1_punctiform_zeroDimensional
  obtain ⟨L₀, hL₀_part, hL₀_disj⟩ :=
    PolishSpaces.exists_partitionBetween_disjoint_of_zeroDimensional hKL_zd
      (hAB 0).1 (hAB 0).2.1 (hAB 0).2.2
  let L : ℕ → Set PolCompactum
    | 0 => L₀
    | k + 1 => L_succ k
  refine ⟨L, fun n ↦ ?_, eq_empty_iff_forall_notMem.2 fun p hp ↦ ?_⟩
  · cases n with
    | zero => exact hL₀_part
    | succ k => exact hL_succ_part k
  · have hp0 : p ∈ L₀ := mem_iInter.1 hp 0
    have hpK : p ∈ K_L := mem_iInter.2 fun k ↦ mem_iInter.1 hp (k + 1)
    exact Set.disjoint_left.1 hL₀_disj hp0 hpK

/-! ### Remaining 31-property profile for `PolCompactum` -/

private def polIso (j : ℕ) : PolCompactum := rswToPol (rswIso j)

private def polZero : PolCompactum := rswToPol rswZero

private lemma polIso_injective : Injective polIso :=
  isEmbedding_rswToPol.injective.comp rswIso_injective

private lemma isOpen_singleton_polIso (j : ℕ) : IsOpen ({polIso j} : Set PolCompactum) := by
  let K_minus : Set AmbY := KYSet ∩ (fun z : AmbY ↦ z.2.2) ⁻¹' ({sIso j} : Set ConvSeq)ᶜ
  have hKm_closed : IsClosed K_minus :=
    isClosed_KYSet.inter
      ((isOpen_singleton_sIso j).isClosed_compl.preimage (continuous_snd.comp continuous_snd))
  let C : Set (HC × HC) := lelekFun '' (embY '' K_minus)
  have hC_closed : IsClosed C :=
    ((hKm_closed.isCompact.image continuous_embY).image continuous_lelekFun).isClosed
  have heq : ({polIso j} : Set PolCompactum)ᶜ = Subtype.val ⁻¹' C := by
    ext p
    simp only [mem_compl_iff, mem_singleton_iff, mem_preimage, C, K_minus, mem_image,
      mem_inter_iff]
    constructor
    · intro hne
      obtain ⟨x, ⟨y, hyK, rfl⟩, hxp⟩ := p.property
      refine ⟨embY y, ⟨y, ⟨hyK, fun hs ↦ hne ?_⟩, rfl⟩, hxp⟩
      have hy_eq : y = (rswIso j).val := by
        rcases hyK with hs0 | ⟨k, hk⟩
        · exact (sIso_ne_s₀ j (hs.symm.trans hs0)).elim
        · have hkj : k = j := sIso_injective
            ((congrArg (fun z : AmbY ↦ z.2.2) hk).trans hs)
          subst hkj
          exact hk.symm
      exact Subtype.ext (by rw [← hxp, hy_eq]; rfl)
    · rintro ⟨x, ⟨y, ⟨hyK, hyne⟩, rfl⟩, hxp⟩ rfl
      have hpos : ∀ n, (0 : ℝ) < (lelekD n (embY y) : ℝ) := fun n ↦ by
        have h1 : (lelekFun (embY y)).1 n = (rswToPol (rswIso j)).val.1 n :=
          congrFun (congrArg Prod.fst hxp) n
        change (0 : ℝ) < ((lelekFun (embY y)).1 n : ℝ)
        rw [h1]
        exact rswToPol_pos (rswIso j) n
      have hyM : embY y ∈ M_Q := by
        by_contra hnotM
        have hyrem : embY y ∈ ⋃ m : ℕ, remExhaust (m + 1) :=
          iUnion_remExhaust_eq.symm ▸ ⟨⟨y, hyK, rfl⟩, hnotM⟩
        obtain ⟨m, hm⟩ := mem_iUnion.1 hyrem
        have h0 := lelekD_eq_zero_of_mem_remExhaust hm le_rfl
        have hlt := hpos (m + 1)
        rw [h0] at hlt
        exact lt_irrefl (0 : ℝ) hlt
      have hemb_eq : embY y = embY (rswIso j).val := by
        rw [← lelekInv_lelekFun hyM, hxp]
        exact lelekInv_lelekFun ⟨(rswIso j).val, (rswIso j).property, rfl⟩
      exact hyne (congrArg (fun z : AmbY ↦ z.2.2) (injective_embY hemb_eq))
  rw [← isClosed_compl_iff, heq]
  exact hC_closed.preimage continuous_subtypeVal

private lemma dense_range_polIso : Dense (range polIso) := by
  rw [dense_iff_inter_open]
  intro U hUo ⟨p, hpU⟩
  obtain ⟨W, hWo, rfl⟩ := isOpen_induced_iff.1 hUo
  have hpW : p.val ∈ W := hpU
  obtain ⟨x, ⟨y, hyK, rfl⟩, hxp⟩ := p.property
  have hpre_o : IsOpen ((lelekFun ∘ embY) ⁻¹' W) :=
    hWo.preimage (continuous_lelekFun.comp continuous_embY)
  have hyW : y ∈ (lelekFun ∘ embY) ⁻¹' W := by
    change lelekFun (embY y) ∈ W
    rwa [hxp]
  rcases hyK with hs0 | ⟨j, hj⟩
  · have hys : y = (y.1, y.2.1, s₀) := Prod.ext rfl (Prod.ext rfl hs0)
    obtain ⟨j, hjW⟩ := seed_hits_open (p := (y.1, y.2.1)) hpre_o (hys ▸ hyW)
    exact ⟨polIso j, hjW, j, rfl⟩
  · exact ⟨polIso j, by
      change lelekFun (embY (rswIso j).val) ∈ W
      simpa [rswIso, hj] using hyW, j, rfl⟩

private lemma not_isOpen_singleton_polZero : ¬IsOpen ({polZero} : Set PolCompactum) := by
  intro hopen
  obtain ⟨p, hp1, j, rfl⟩ := dense_range_polIso.inter_open_nonempty _ hopen (singleton_nonempty _)
  have hEq : rswIso j = rswZero := isEmbedding_rswToPol.injective (mem_singleton_iff.1 hp1)
  exact sIso_ne_s₀ j (congrArg (fun z : RSWSpace ↦ z.val.2.2) hEq)

/-- `PolCompactum` has an isolated point. -/
theorem polCompactum_hasIsolatedPoint : HasIsolatedPoint PolCompactum :=
  ⟨polIso 0, isOpen_singleton_polIso 0⟩

/-- `PolCompactum` is not nowhere locally compact. -/
theorem polCompactum_not_nowhereLocallyCompact : ¬NowhereLocallyCompactSpace PolCompactum := by
  have _ : HasIsolatedPoint PolCompactum := polCompactum_hasIsolatedPoint
  exact PolishSpaces.hasIsolatedPoint_not_nowhereLocallyCompact

/-- `PolCompactum` is not connected. -/
theorem polCompactum_not_connected : ¬PreconnectedSpace PolCompactum := fun _ ↦ by
  have hcl : IsClopen ({polIso 0} : Set PolCompactum) :=
    ⟨isClosed_singleton, isOpen_singleton_polIso 0⟩
  have huniv : ({polIso 0} : Set PolCompactum) = univ := hcl.eq_univ (singleton_nonempty _)
  have h1 : polIso 1 ∈ ({polIso 0} : Set PolCompactum) := huniv ▸ mem_univ _
  exact absurd (polIso_injective (mem_singleton_iff.1 h1)) (by decide)

/-- `PolCompactum` is not path-connected. -/
theorem polCompactum_not_pathConnected : ¬PathPreconnectedSpace PolCompactum := fun _ ↦
  polCompactum_not_connected inferInstance

/-- `PolCompactum` is not locally connected. -/
theorem polCompactum_not_locallyConnected : ¬LocallyConnectedSpace PolCompactum :=
  not_locallyConnected_of_dense_isolated dense_range_polIso
    (by rintro _ ⟨j, rfl⟩; exact isOpen_singleton_polIso j)
    not_isOpen_singleton_polZero

/-- `PolCompactum` is not biconnected. -/
theorem polCompactum_not_biconnected : ¬BiconnectedSpace PolCompactum := fun _ ↦
  polCompactum_not_connected BiconnectedSpace.toPreconnectedSpace

/-- `PolCompactum` does not have a dispersion point. -/
theorem polCompactum_not_hasDispersionPoint : ¬HasDispersionPoint PolCompactum := fun _ ↦
  polCompactum_not_connected HasDispersionPoint.toPreconnectedSpace

/-- `PolCompactum` is not contractible. -/
theorem polCompactum_not_contractible : ¬ContractibleSpace PolCompactum := fun _ ↦
  polCompactum_not_pathConnected PolishSpaces.contractible_pathPreconnected

/-- `PolCompactum` does not have the fixed-point property. -/
theorem polCompactum_not_fixedPointProperty : ¬FixedPointProperty PolCompactum := fun _ ↦
  polCompactum_not_connected PolishSpaces.fixedPointProperty_preconnected

/-- `PolCompactum` is not finite-dimensional. -/
theorem polCompactum_not_finiteDimensional : ¬FiniteDimensionalSpace PolCompactum := fun _ ↦
  polCompactum_not_countableDimensional
    PolishSpaces.finiteDimensional_secondCountable_regular_countableDimensional

/-- `PolCompactum` does not have covering dimension at most `1`. -/
theorem polCompactum_not_dimAtMostOne : ¬DimAtMostOneSpace PolCompactum := fun _ ↦
  polCompactum_not_finiteDimensional PolishSpaces.dimAtMostOne_finiteDimensional

/-- `PolCompactum` does not embed into `ℝ`. -/
theorem polCompactum_not_embeddableInRealLine : ¬EmbeddableInRealLine PolCompactum := fun _ ↦
  polCompactum_not_countableDimensional PolishSpaces.embeddableInRealLine_countableDimensional

/-- `PolCompactum` is not linearly orderable. -/
theorem polCompactum_not_linearlyOrderable :
    ¬∃ o : LinearOrder PolCompactum, @OrderTopology PolCompactum _ o.toPreorder := fun h ↦
  polCompactum_not_embeddableInRealLine
    (PolishSpaces.secondCountable_linearlyOrderable_embeddableInRealLine h)

/-- `PolCompactum` is not zero-dimensional. -/
theorem polCompactum_not_zeroDimensional : ¬ZeroDimensionalSpace PolCompactum := fun _ ↦
  polCompactum_not_countableDimensional PolishSpaces.zeroDimensional_countableDimensional

/-- `PolCompactum` is not discrete. -/
theorem polCompactum_not_discrete : ¬DiscreteTopology PolCompactum := fun _ ↦
  polCompactum_not_zeroDimensional inferInstance

/-- `PolCompactum` is not punctiform. -/
theorem polCompactum_not_punctiform : ¬PunctiformSpace PolCompactum := fun _ ↦ by
  have _ : SigmaCompactSpace PolCompactum := polCompactum_sigmaCompact
  exact polCompactum_not_zeroDimensional
    PolishSpaces.sigmaCompact_regular_t1_punctiform_zeroDimensional

/-- `PolCompactum` is not totally disconnected. -/
theorem polCompactum_not_totallyDisconnected : ¬TotallyDisconnectedSpace PolCompactum := fun _ ↦
  polCompactum_not_punctiform PolishSpaces.totallyDisconnected_punctiform

/-- `PolCompactum` is not totally separated. -/
theorem polCompactum_not_totallySeparated : ¬TotallySeparatedSpace PolCompactum := fun _ ↦
  polCompactum_not_totallyDisconnected inferInstance

/-- `PolCompactum` is not scattered. -/
theorem polCompactum_not_scattered : ¬ScatteredSpace PolCompactum := fun _ ↦ by
  have _ : Countable PolCompactum := PolishSpaces.scattered_secondCountable_countable
  obtain ⟨e, he⟩ := exists_surjective_nat (Option PolCompactum)
  refine polCompactum_not_countableDimensional ⟨fun n ↦ match e n with | none => ∅ | some x => {x},
    ?_, fun n ↦ ?_⟩
  · ext p
    simp only [mem_iUnion, mem_univ, iff_true]
    obtain ⟨n, hn⟩ := he (some p)
    exact ⟨n, by simp [hn]⟩
  · cases h : e n <;> infer_instance

/-- `PolCompactum` does not have a countable dispersion set. -/
theorem polCompactum_not_hasCountableDispersionSet : ¬HasCountableDispersionSet PolCompactum :=
  fun _ ↦ by
    have _ : SigmaCompactSpace PolCompactum := polCompactum_sigmaCompact
    exact polCompactum_not_dimAtMostOne
      PolishSpaces.sigmaCompact_regular_t1_hasCountableDispersionSet_dimAtMostOne

/-- `PolCompactum` is not totally path-disconnected (it contains a nonconstant path along the
`0`-th Hilbert cube coordinate over `zeroCode`, where the `0`-th Lelek weight is constantly `1`). -/
theorem polCompactum_not_totallyPathDisconnected : ¬TotallyPathDisconnectedSpace PolCompactum := by
  intro _
  let γY : unitInterval → AmbY := fun t ↦ (fun n ↦ if n = 0 then t else 0, zeroCode, s₀)
  have hγY_cont : Continuous γY :=
    (continuous_pi fun n ↦ by
      by_cases hn : n = 0
      · subst hn; exact continuous_id
      · simp only [hn, ↓reduceIte]; exact continuous_const).prodMk
      (continuous_const.prodMk continuous_const)
  let γ : unitInterval → PolCompactum := fun t ↦
    ⟨lelekFun (embY (γY t)), embY (γY t), ⟨γY t, Or.inl rfl, rfl⟩, rfl⟩
  have hγ_cont : Continuous γ :=
    (continuous_lelekFun.comp (continuous_embY.comp hγY_cont)).subtype_mk _
  let p : Path (γ 0) (γ 1) := ⟨⟨γ, hγ_cont⟩, rfl, rfl⟩
  have heq : γ 0 = γ 1 := TotallyPathDisconnectedSpace.eq_of_joined (γ 0) (γ 1) ⟨p⟩
  have hcoord : ((γ 0).val.2 0 : ℝ) = ((γ 1).val.2 0 : ℝ) :=
    congrArg (fun q : PolCompactum ↦ (q.val.2 0 : ℝ)) heq
  change ((lelekD 0 (embY (γY 0)) : ℝ) * ((embY (γY 0) 0) : ℝ)) =
    ((lelekD 0 (embY (γY 1)) : ℝ) * ((embY (γY 1) 0) : ℝ)) at hcoord
  simp [lelekD, embY, γY] at hcoord

/-- `PolCompactum` is not homogeneous. -/
theorem polCompactum_not_homogeneous : ¬HomogeneousSpace PolCompactum := fun _ ↦ by
  have _ : HasIsolatedPoint PolCompactum := polCompactum_hasIsolatedPoint
  exact polCompactum_not_discrete PolishSpaces.homogeneous_hasIsolatedPoint_discrete

/-- `PolCompactum` is not bihomogeneous. -/
theorem polCompactum_not_bihomogeneous : ¬BihomogeneousSpace PolCompactum := fun _ ↦
  polCompactum_not_homogeneous PolishSpaces.bihomogeneous_homogeneous

/-- `PolCompactum` does not admit a topological group structure. -/
theorem polCompactum_not_admitsTopologicalGroupStructure :
    ¬AdmitsTopologicalGroupStructure PolCompactum := fun _ ↦
  polCompactum_not_bihomogeneous PolishSpaces.admitsTopologicalGroupStructure_bihomogeneous

/-- `PolCompactum` is not rigid. -/
theorem polCompactum_not_rigid : ¬RigidSpace PolCompactum :=
  not_rigid_of_two_isolated (fun h ↦ absurd (polIso_injective h) (by decide))
    (isOpen_singleton_polIso 0) (isOpen_singleton_polIso 1)

/-- `PolCompactum` is not countable dense homogeneous. -/
theorem polCompactum_not_countableDenseHomogeneous :
    ¬CountableDenseHomogeneousSpace PolCompactum :=
  not_cdh_of_countable_dense_isolated (countable_range polIso) dense_range_polIso
    (by rintro _ ⟨j, rfl⟩; exact isOpen_singleton_polIso j)
    not_isOpen_singleton_polZero

end TopologyByExample

end

end _Consolidated_006

-- Source: TopologyByExample.Spaces.FiniteRSW
section _Consolidated_007

/-!
# Finite-coordinate sections of the Rubin–Schori–Walsh space

Remove the isolated seeds and require the selected points to vanish
beyond the first coordinates. The opposite face argument still works:
encode additional open sets forcing every unused coordinate to be zero.

This file was written by Codex (OpenAI's AI model), adapting the RSWPol
argument by Gemini (Google's AI model), under the direction of David R.
MacIver, who reviews it and is responsible for it.
-/

open Set Topology TopologicalSpace Function unitInterval

namespace TopologyByExample.FiniteRSW

open RSWPol PolishSpaces

/-- The selected points supported in the first
`N` coordinates of the Hilbert cube. -/
@[expose] public noncomputable def sectionSet (N : ℕ) : Set AmbY :=
  RSWSet ∩ ({y | y.2.2.val = 0} ∩ {y | ∀ i ≥ N, y.1 i = 0})

/-- The finite-coordinate section as a subspace of the coding space. -/
public abbrev Cut (N : ℕ) := ↥(sectionSet N)

variable (N : ℕ)

public instance : Nonempty (Cut N) :=
  ⟨⟨_, Or.inl zeroPt_mem_M₀, rfl, fun _ _ ↦ rfl⟩⟩

public instance : IsCompletelyMetrizableSpace (Cut N) := by
  have ho : IsClosed {y : AmbY | y.2.2.val = 0} :=
    isClosed_eq (continuous_subtypeVal.comp continuous_snd.snd) continuous_const
  have hc : IsClosed {y : AmbY | ∀ i ≥ N, y.1 i = 0} := by
    simp only [ofPred_forall]
    exact isClosed_iInter fun i ↦ isClosed_iInter fun _ ↦
      isClosed_eq ((continuous_apply i).comp continuous_fst) continuous_const
  exact (isGδ_RSWSet.inter (ho.isGδ.inter hc.isGδ)).isCompletelyMetrizableSpace

public instance : TotallyDisconnectedSpace (Cut N) := by
  have := rswSpace_totallyDisconnected
  exact totallyDisconnectedSpace_subtype_iff.mpr
    (fun S h ↦ (totallyDisconnectedSpace_subtype_iff.mp rswSpace_totallyDisconnected) S
      (h.trans inter_subset_left))

/-- The first `N` pairs of opposite faces are essential, so the section with
`n+1` coordinates has dimension strictly greater than `n`. -/
public theorem not_coveringDimLe (n : ℕ) : ¬CoveringDimLe (Cut (n + 1)) n := by
  classical
  intro hd
  let A : ℕ → Set (Cut (n + 1)) := fun i ↦ {y | y.val.1 i = 0}
  let B : ℕ → Set (Cut (n + 1)) := fun i ↦ {y | y.val.1 i = 1}
  have hAB (i : ℕ) : IsClosed (A i) ∧ IsClosed (B i) ∧ Disjoint (A i) (B i) := by
    have hc : Continuous (fun y : Cut (n + 1) ↦ y.val.1 i) :=
      (continuous_apply i).comp (continuous_fst.comp continuous_subtypeVal)
    exact ⟨isClosed_eq hc continuous_const, isClosed_eq hc continuous_const,
      disjoint_left.mpr fun _ ha hb ↦ zero_ne_one (α := unitInterval) (ha.symm.trans hb)⟩
  have : Nonempty (SepSeq A B) := (nonempty_sepSeq A B hAB).to_subtype
  obtain ⟨g, δ, hδ, hg⟩ := (dense_avoidCenter hd A B (Finset.range (n + 1))
    (Finset.card_range _)).nonempty
  have hext (i : ℕ) : ∃ UV : Set AmbY × Set AmbY,
      IsOpen UV.1 ∧ IsOpen UV.2 ∧ Disjoint UV.1 UV.2 ∧
      Disjoint UV.1 {y | y.1 i = 1} ∧ Disjoint UV.2 {y | y.1 i = 0} ∧
      (∀ y : Cut (n + 1), y.val ∉ UV.1 ∪ UV.2 → g.val i y = 1 / 2) := by
    have hu := isOpen_lt (g.val i).continuous (continuous_const (y := 1 / 2))
    have hv := isOpen_lt (continuous_const (y := 1 / 2)) (g.val i).continuous
    obtain ⟨U, V, hU, hV, hdj, hpreU, hpreV⟩ := extend_disjoint_open hu hv
      (disjoint_left.mpr fun _ h₁ h₂ ↦ lt_asymm h₁ h₂)
    have hc : Continuous (fun y : AmbY ↦ y.1 i) := (continuous_apply i).comp continuous_fst
    refine ⟨(U ∩ {y | y.1 i ≠ 1}, V ∩ {y | y.1 i ≠ 0}),
      hU.inter (isClosed_eq hc continuous_const).isOpen_compl,
      hV.inter (isClosed_eq hc continuous_const).isOpen_compl,
      hdj.mono inter_subset_left inter_subset_left,
      disjoint_left.mpr fun _ h ↦ h.2, disjoint_left.mpr fun _ h ↦ h.2, ?_⟩
    intro y hy
    apply le_antisymm
    · by_contra! h
      apply hy
      right
      exact ⟨show y ∈ Subtype.val ⁻¹' V by rwa [hpreV], fun h0 ↦ by
        rw [(g.property i).2.1 y h0] at h; norm_num at h⟩
    · by_contra! h
      apply hy
      left
      exact ⟨show y ∈ Subtype.val ⁻¹' U by rwa [hpreU], fun h1 ↦ by
        rw [(g.property i).2.2 y h1] at h; norm_num at h⟩
  choose UV hU hV hdj hUB hVA hmid using hext
  let Utilde (i : ℕ) : Set AmbY := if i ≤ n then (UV i).1 else ∅
  let Vtilde (i : ℕ) : Set AmbY := if i ≤ n then (UV i).2 else {y | y.1 i ≠ 0}
  have hUo (i) : IsOpen (Utilde i) := by
    unfold Utilde
    split
    · exact hU i
    exact isOpen_empty
  have hVo (i) : IsOpen (Vtilde i) := by
    unfold Vtilde
    split
    · exact hV i
    exact (isClosed_eq ((continuous_apply i).comp continuous_fst) continuous_const).isOpen_compl
  let cstar : CantorCode := fun a ↦
    if a.2.2 then decide (basisW a.2.1 ⊆ Vtilde a.1) else decide (basisW a.2.1 ⊆ Utilde a.1)
  have hsliceU : ∀ n x, x ∈ sliceU cstar n ↔ (x, cstar, s₀) ∈ Utilde n := by
    intro n x
    simp only [sliceU, cstar, Bool.false_eq_true, ↓reduceIte, decide_eq_true_eq]
    exact ⟨fun ⟨k, hsub, hmem⟩ ↦ hsub hmem, fun hx ↦ by
      obtain ⟨k, hmem, hsub⟩ := exists_basisW_subset (hUo n) hx
      exact ⟨k, hsub, hmem⟩⟩
  have hsliceV : ∀ n x, x ∈ sliceV cstar n ↔ (x, cstar, s₀) ∈ Vtilde n := by
    intro n x
    simp only [sliceV, cstar, ↓reduceIte, decide_eq_true_eq]
    exact ⟨fun ⟨k, hsub, hmem⟩ ↦ hsub hmem, fun hx ↦ by
      obtain ⟨k, hmem, hsub⟩ := exists_basisW_subset (hVo n) hx
      exact ⟨k, hsub, hmem⟩⟩
  have hcstar : cstar ∈ CGood := by
    intro i
    refine ⟨disjoint_left.mpr fun x hu hv ↦ ?_, disjoint_left.mpr fun x hu hb ↦ ?_,
      disjoint_left.mpr fun x hv ha ↦ ?_⟩
    · rw [hsliceU] at hu
      rw [hsliceV] at hv
      by_cases hi : i ≤ n
      · simp only [Utilde, ite_eq_left hi] at hu
        simp only [Vtilde, ite_eq_left hi] at hv
        exact disjoint_left.mp (hdj i) hu hv
      simp [Utilde, hi] at hu
    · rw [hsliceU] at hu
      by_cases hi : i ≤ n
      · simp only [Utilde, ite_eq_left hi] at hu
        exact disjoint_left.mp (hUB i) hu hb
      simp [Utilde, hi] at hu
    · rw [hsliceV] at hv
      by_cases hi : i ≤ n
      · simp only [Vtilde, ite_eq_left hi] at hv
        exact disjoint_left.mp (hVA i) hv ha
      simp only [Vtilde, ite_eq_right hi] at hv
      exact hv ha
  obtain ⟨x, hx⟩ := exists_isLexMin (isClosed_iInter (isClosed_sliceL cstar))
    (nonempty_fiber hcstar)
  have miss (i : ℕ) : (x, cstar, s₀) ∉ Utilde i ∪ Vtilde i := by
    rintro (h | h)
    · exact mem_iInter.mp hx.1 i (Or.inl ((hsliceU i x).mpr h))
    exact mem_iInter.mp hx.1 i (Or.inr ((hsliceV i x).mpr h))
  have ht (i : ℕ) (hi : i ≥ n + 1) : x i = 0 := by
    by_contra h
    exact miss i (Or.inr (by simp only [Vtilde, ite_eq_right (by omega : ¬i ≤ n)]; exact h))
  let y : Cut (n + 1) := ⟨(x, cstar, s₀), Or.inl ⟨rfl, hcstar, hx⟩, rfl, ht⟩
  obtain ⟨i, hi, hi'⟩ := hg y
  have hle : i ≤ n := Nat.le_of_lt_succ (Finset.mem_range.mp hi)
  have hmiss := miss i
  simp only [Utilde, Vtilde, ite_eq_left hle] at hmiss
  rw [hmid i y hmiss, sub_self, abs_zero] at hi'
  exact hδ.not_ge hi'

private noncomputable def part (b : Bool) : Set unitInterval :=
  if b then {x | Irrational (x : ℝ)} else {x | (x : ℝ) ∈ range ((↑) : ℚ → ℝ)}

private theorem zd_part (b : Bool) : ZeroDimensionalSpace (part b) := by
  apply zeroDimensional_of_embedding_real_dense_compl
    (IsEmbedding.subtypeVal.comp IsEmbedding.subtypeVal)
  cases b
  · apply dense_irrational.mono
    rintro _ h ⟨x, rfl⟩
    exact h x.property
  · apply (Rat.denseRange_cast (𝕜 := ℝ)).mono
    rintro _ h ⟨x, rfl⟩
    exact (show Irrational (x.val : ℝ) from x.property) h

/-- Splitting the first coordinates into rational and irrational parts gives
a finite cover by zero-dimensional subspaces. -/
public theorem finite_cover :
    ∃ (ι : Type) (_ : Finite ι) (U : ι → Set (Cut N)),
      (⋃ i, U i) = univ ∧ ∀ i, ZeroDimensionalSpace (U i) := by
  classical
  let U (a : Fin N → Bool) := {x : Cut N | ∀ i : Fin N, x.val.1 i ∈ part (a i)}
  refine ⟨Fin N → Bool, inferInstance, U, eq_univ_of_forall fun x ↦ ?_, fun a ↦ ?_⟩
  · refine mem_iUnion.mpr ⟨fun i ↦ decide (Irrational (x.val.1 i : ℝ)), fun i ↦ ?_⟩
    by_cases h : Irrational (x.val.1 i : ℝ)
    · simp only [h, decide_true]; exact h
    simp only [h, decide_false]
    exact not_not.mp h
  let Y := ((i : Fin N) → part (a i)) × CantorCode
  have : ∀ i : Fin N, ZeroDimensionalSpace (part (a i)) := fun _ ↦ zd_part _
  have : ZeroDimensionalSpace Y := by unfold Y; infer_instance
  let f (x : U a) : Y := (fun i ↦ ⟨x.val.val.1 i, x.property i⟩, x.val.val.2.1)
  let g (t : Y) : AmbY := (padCube N fun i ↦ (t.1 i).val, t.2, s₀)
  have hf : Continuous f :=
    (continuous_pi fun i ↦ ((continuous_apply i.val).comp
      (continuous_subtypeVal.comp continuous_subtypeVal).fst).subtype_mk _).prodMk
      (continuous_subtypeVal.comp continuous_subtypeVal).snd.fst
  have hg : Continuous g :=
    ((continuous_padCube N).comp (continuous_pi fun i ↦ continuous_subtypeVal.comp
      ((continuous_apply i).comp continuous_fst))).prodMk (continuous_snd.prodMk continuous_const)
  have he : g ∘ f = fun x : U a ↦ x.val.val := by
    funext x
    apply Prod.ext
    · funext i
      by_cases hi : i < N
      · simp [g, f, padCube, hi]
      simpa [g, f, padCube, hi] using (x.val.property.2.2 i (le_of_not_gt hi)).symm
    exact Prod.ext rfl (Subtype.ext x.val.property.2.1.symm)
  have hi : IsInducing (g ∘ f) := by
    rw [he]
    exact IsInducing.subtypeVal.comp IsInducing.subtypeVal
  exact (IsInducing.of_comp hf hg hi).hasSmallInductiveDimensionLT inferInstance

end TopologyByExample.FiniteRSW

end _Consolidated_007

-- Source: TopologyByExample.Spaces.FiniteRSWSum
section _Consolidated_008

/-!
# The disjoint sum of finite-coordinate sections

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

public section

open Set Topology TopologicalSpace Function

namespace TopologyByExample.FiniteRSW

/-- Sections of all positive coordinate lengths as clopen summands. -/
abbrev SumSpace := Σ n : ℕ, Cut (n + 1)

instance (N : ℕ) : CountableDimensionalSpace (Cut N) := by
  obtain ⟨ι, hf, U, hu, hz⟩ := finite_cover N
  obtain ⟨i, _⟩ := mem_iUnion.mp (hu.symm ▸ mem_univ (Classical.arbitrary (Cut N)) :
    Classical.arbitrary (Cut N) ∈ ⋃ i, U i)
  have : Nonempty ι := ⟨i⟩
  obtain ⟨e, he⟩ := exists_surjective_nat ι
  exact ⟨U ∘ e, (he.iUnion_comp U).trans hu, fun n ↦ hz (e n)⟩

/-- The sum is countable-dimensional by assembling the zero-dimensional covers
of its clopen summands. -/
instance : CountableDimensionalSpace SumSpace := by
  choose A ha hz using fun n ↦ CountableDimensionalSpace.out (X := Cut (n + 1))
  let C (p : ℕ × ℕ) : Set SumSpace := Sigma.mk p.1 '' A p.1 p.2
  let B (k : ℕ) : Set SumSpace := C (Nat.unpair k)
  refine ⟨B, eq_univ_of_forall ?_, fun k ↦ ?_⟩
  · rintro ⟨n, x⟩
    obtain ⟨m, hm⟩ := mem_iUnion.mp (show x ∈ ⋃ j, A n j by rw [ha]; trivial)
    have h : (⟨n, x⟩ : SumSpace) ∈ Sigma.mk n '' A n m := mem_image_of_mem _ hm
    exact mem_iUnion.mpr ⟨Nat.pair n m, by unfold B; rw [Nat.unpair_pair]; exact h⟩
  have : ZeroDimensionalSpace (A (Nat.unpair k).1 (Nat.unpair k).2) := hz _ _
  have hi : IsEmbedding (@Sigma.mk ℕ (fun n ↦ Cut (n + 1)) (Nat.unpair k).1) :=
    IsEmbedding.sigmaMk
  exact (Homeomorph.zeroDimensionalSpace_iff
    (hi.homeomorphImage (A (Nat.unpair k).1 (Nat.unpair k).2))).mp this

/-- No finite dimension bound can hold on all of the closed summands. -/
theorem not_finiteDimensional : ¬ FiniteDimensionalSpace SumSpace := by
  intro h
  obtain ⟨n, hn⟩ := h.out
  exact not_coveringDimLe n (PolishSpaces.coveringDimLe_of_isClosedEmbedding
    (IsClosedEmbedding.sigmaMk (i := n)) hn)

end TopologyByExample.FiniteRSW

end

end _Consolidated_008
