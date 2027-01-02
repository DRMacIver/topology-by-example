/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.Transversal.Groupwise.Reduction.Capture
public import TopologyByExample.Theorems.Transversal.Groupwise.Reduction.Diagonal
public import TopologyByExample.Theorems.Transversal.Groupwise.Reduction.Mixed
import all TopologyByExample.Theorems.AlphaProperties
import all TopologyByExample.Theorems.AlphaBreaks

/-!
# From an obstruction in a small product to a single power

The countable support, almost disjoint copies and diagonal map give
a power with a countable Hausdorff almost discrete Fréchet–Urysohn
base and the same index set as the original product.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

public section

open Set Function Topology
open Cardinal hiding univ

namespace TopologyByExample.Alpha.Transversal.Reduction

open CardinalCharacteristics

variable {I : Type} {T : I → TopologicalSpace ℕ} {a : ℕ}

/-- An obstruction in a common refinement of fewer than 𝔟 topologies
on ℕ yields a power obstruction for one topology on ℕ. -/
theorem power_of_joint_failure [Nonempty I] (hi : #I < boundingNumber)
    (h : ∀ i, @UnrestrictedFullAt ℕ (T i) a) (hn : ¬@FullAt ℕ (⨅ i, T i) a) :
    ∃ t : TopologicalSpace ℕ, @T2Space ℕ t ∧ @FrechetUrysohnSpace ℕ t ∧
      @AlmostDiscreteSpace ℕ t ∧ @UnrestrictedFullTransversalDichotomy ℕ t ∧
      ¬@FullAt (I → ℕ) (@Pi.topologicalSpace I (fun _ ↦ ℕ) fun _ ↦ t) (fun _ ↦ 0) := by
  obtain ⟨B⟩ := branches (hi.le.trans boundingNumber_le_continuum)
  refine ⟨B.top T a, Apex.hausdorff 0 (B.prescribed T a), Apex.frechet 0 (B.prescribed T a),
    ?_, B.unrestricted hi h, fun hf ↦ hn (B.fullAt_of_diagonal hf)⟩
  have ex : ∃ A, A.Infinite ∧ @Converges ℕ (⨅ i, T i) a A := by
    by_contra he
    exact hn fun s hs ↦ (he ⟨s 0, (hs 0).2⟩).elim
  obtain ⟨A, hA, ha⟩ := ex
  obtain ⟨i⟩ := ‹Nonempty I›
  exact Apex.almost 0 (B.prescribed T a) ⟨i, A, (jointConvergence_iInf a T A).mp ha i, rfl⟩
    (hA.image (B.inj i).injOn)

variable {Y : I → Type*} [∀ i, TopologicalSpace (Y i)]

/-- Below 𝔟 a counterexample to unrestricted preservation at one
point of a mixed product gives a disjoint counterexample at a constant
point of a power. The base has just one nonisolated point. -/
theorem small_power_of_failure (x : ∀ i, Y i) (hi : #I < boundingNumber)
    (h : ∀ i, UnrestrictedFullAt (x i)) (hn : ¬UnrestrictedFullAt x) :
    ∃ t : TopologicalSpace ℕ, @T2Space ℕ t ∧ @FrechetUrysohnSpace ℕ t ∧
      @AlmostDiscreteSpace ℕ t ∧ @UnrestrictedFullTransversalDichotomy ℕ t ∧
      ¬@FullAt (I → ℕ) (@Pi.topologicalSpace I (fun _ ↦ ℕ) fun _ ↦ t) (fun _ ↦ 0) := by
  have : Nonempty I := by
    by_contra he
    have : IsEmpty I := not_nonempty_iff.mp he
    exact hn fun s hs ↦ ((hs 0).2.1 (toFinite (s 0))).elim
  obtain ⟨T, a, hu, hf⟩ := joint_failure x h hn
  exact power_of_joint_failure hi hu hf

end TopologyByExample.Alpha.Transversal.Reduction
