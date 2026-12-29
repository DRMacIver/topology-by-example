/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.OpenProblems.Resolved.CompactTests.Pin
public import TopologyByExample.OpenProblems.TkachukCpOpenProblems
public import TopologyByExample.Spaces.TightSigma.Sequences
import Mathlib.Tactic

/-!
# Cylinders and real-valued tests

If a compact family of real functions is nonmetrizable, no countable
set of arguments distinguishes its members.

This file was written by Codex (OpenAI's AI model) working under the
direction of David R. MacIver.
-/

open Set Filter Topology Function

namespace TopologyByExample.OpenProblems.Resolved.CompactTests

@[expose] public noncomputable section

local notation "Ω" => OmegaOne
open FinallyDense

open TopologicalSpace

variable {Y : Type} [TopologicalSpace Y] {x : Ω → Cube} {p : Y → Ω}

/-- The cylinders refine every open neighbourhood. -/
theorem cylinder (he : IsEmbedding (x ∘ p)) (y : Y) {U : Set Y} (ho : IsOpen U) (hy : y ∈ U) :
    ∃ F : Finset Ω, ∀ z : Y, EqOn (x (p z)) (x (p y)) (F : Set Ω) → z ∈ U := by
  obtain ⟨V, hv, rfl⟩ := he.isInducing.isOpen_iff.mp ho
  obtain ⟨F, u, hu, hs⟩ := isOpen_pi_iff.mp hv _ hy
  refine ⟨F, fun z h ↦ hs fun i hi ↦ ?_⟩
  change x (p z) i ∈ _
  rw [h hi]
  exact (hu i hi).2

/-- The pointwise distance between two members of a compact family. -/
def gap {K : Set (CpSpace Y)} (v : K × K) (y : Y) := |v.1.val.val y - v.2.val.val y|

variable {K : Set (CpSpace Y)}

/-- Continuity for fixed test. -/
theorem gap_left (v : K × K) : Continuous (gap v) :=
  (v.1.val.property.sub v.2.val.property).abs

/-- Continuity for fixed argument. -/
theorem gap_right (y : Y) : Continuous fun v : K × K ↦ gap v y := by
  have he : Continuous fun f : K ↦ f.val.val y :=
    (continuous_apply y).comp (continuous_subtypeVal.comp continuous_subtypeVal)
  exact ((he.comp continuous_fst).sub (he.comp continuous_snd)).abs

/-- A compact nonmetrizable family separates somewhere even after requiring
agreement on any prescribed initial segment. -/
theorem distinguish (hp : Injective p) (hk : IsCompact K) (hn : ¬ MetrizableSpace K)
    (i : Ω) : ∃ v : K × K, (∀ y, p y < i → gap v y = 0) ∧ ∃ z, 0 < gap v z := by
  let D := {y | p y < i}
  have : Countable D := ((OmegaOne.countable_Iio i).preimage hp).to_subtype
  have : CompactSpace K := isCompact_iff_compactSpace.mp hk
  let r (f : K) (y : D) := f.val.val y
  have h : Continuous r := continuous_pi fun y ↦
    (continuous_apply (y : Y)).comp (continuous_subtypeVal.comp continuous_subtypeVal)
  have h' : ¬ Injective r := fun hi ↦ hn (h.isClosedEmbedding hi).isEmbedding.metrizableSpace
  obtain ⟨f, g, he, hne⟩ := not_injective_iff.mp h'
  refine ⟨(f, g), fun y hy ↦ abs_eq_zero.mpr (sub_eq_zero.mpr (congrFun he ⟨y, hy⟩)), ?_⟩
  by_contra! he
  apply hne
  refine Subtype.ext (Subtype.ext (funext fun y ↦ sub_eq_zero.mp (abs_eq_zero.mp ?_)))
  exact le_antisymm (he y) (abs_nonneg _)

/-- A nonmetrizable compactum would give a uniform gap test for all finite
patterns on some uncountable subset. -/
theorem shatter (hx : Rich x) (he : IsEmbedding (x ∘ p))
    (hk : IsCompact K) (hn : ¬ MetrizableSpace K) :
    ∃ (A : Set Y), Uncountable A ∧ ∃ ε : ℝ, 0 < ε ∧ ∀ B : Finset A, ∀ e : Ω → Bool,
      ∃ v : K × K, ∀ b ∈ B, if e (p b.val) then ε ≤ gap v b.val else gap v b.val ≤ ε / 2 := by
  classical
  have hp : Injective p := fun _ _ h ↦ he.injective (congrArg x h)
  choose v hv z hz using distinguish hp hk hn
  choose n hn using fun i ↦ exists_nat_one_div_lt (hz i)
  obtain ⟨S, hS, m, hm⟩ := stable n
  let ε : ℝ := 1 / (m + 1 : ℝ)
  have hε : 0 < ε := by unfold ε; positivity
  have hc (i : S) : ε < gap (v i.val) (z i.val) := by
    have h := hn i.val
    rwa [hm i] at h
  have ha (i : S) : i.val ≤ p (z i.val) :=
    le_of_not_gt fun h ↦ (hz i.val).ne' (hv _ _ h)
  choose H hH using fun i : S ↦ cylinder he (z i.val)
    (isOpen_lt (continuous_const (y := ε)) (gap_left (v i.val))) (hc i)
  have hl (i : S) (y : Y) : ∃ F : Finset Ω, p y < i.val →
      ∀ b : Y, EqOn (x (p b)) (x (p y)) (F : Set Ω) → gap (v i.val) b < ε / 2 := by
    by_cases h : p y < i.val
    · obtain ⟨F, hf⟩ := cylinder he y (isOpen_lt (gap_left (v i.val))
        (continuous_const (y := ε / 2))) (show gap (v i.val) y < ε / 2 by
          rw [hv _ _ h]; exact half_pos hε)
      exact ⟨F, fun _ ↦ hf⟩
    exact ⟨∅, fun h' ↦ (h h').elim⟩
  choose L hL using hl
  obtain ⟨A, hu, h⟩ := hx.contrast (z := fun i : S ↦ z i.val) (p := p)
    Subtype.val_injective ha H L
  refine ⟨A, hu, ε, hε, fun B e ↦ ?_⟩
  obtain ⟨i, w, hw, ht⟩ := h B e
  refine ⟨v i.val, fun b hb ↦ ?_⟩
  have h' := ht b hb
  split
  next he =>
    rw [ite_eq_left he] at h'
    exact le_of_lt (hH i _ h')
  next he =>
    rw [ite_eq_right he] at h'
    exact (hL i w hw _ h').le

end

end TopologyByExample.OpenProblems.Resolved.CompactTests
