/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.OpenProblems.Resolved.TightModel.BaseCode

/-!
# Reading subsequences in a coded space

Decode the two graphs of a sequence and its index map independently.
The bounded eventual membership test then becomes the usual convergence
test on the basis.

This file was written by GPT-6.3 Astra (OpenAI's AI model) working under the direction of
Deklan Webster.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing.SmallCompact


open Set StationaryIdeal

variable {X : Type} {K : ZFSet.{0}} (c : UniverseCode X K) {B : Set (Set X)}

private abbrev t := UniverseCode.nat

private theorem pair_iff {f : ℕ → X} {n : ℕ} {x : X} :
    ZFSet.pair (t.enc n) (c.enc x) ∈ t.graph c f ↔ x = f n := by
  have hf := t.isFunc_graph c f
  have h : ZFSet.pair (t.enc n) (c.enc (f n)) ∈ t.graph c f := by
    rw [← t.apply_graph c f n]
    exact pair_apply_mem (isFunction_of_isFunc hf) ((dom_eq_of_isFunc hf).symm ▸ t.mem n)
  exact ⟨fun h' ↦ c.inj ((isFunction_of_isFunc hf).2 _ _ _ h' h), fun he ↦ he.symm ▸ h⟩

private theorem nat_lt {n m : ℕ} : t.enc n ∈ t.enc m ↔ n < m := zfNat_mem_iff

private theorem increasing_iff {r : ℕ → ℕ} :
    IncreasingAt ZFSet.omega (t.graph t r) ↔ StrictMono r := by
  simp only [IncreasingAt, t.all_iff, nat_lt, pair_iff t, forall_eq]
  exact ⟨fun h _ _ ↦ h _ _, fun h _ _ hn ↦ h hn⟩

private theorem pow_enc (s : Set X) : c.pow.enc s = c.subsetCode s := rfl

private theorem converges_iff {f : ℕ → X} {x : X} {r : ℕ → ℕ} :
    ConvergesAt ZFSet.omega K (c.pow.subsetCode B) (t.graph c f) (c.enc x) (t.graph t r) ↔
      ∀ U ∈ B, x ∈ U → ∃ m : ℕ, ∀ n, m < n → f (r n) ∈ U := by
  simp only [ConvergesAt, c.pow.all_subset_iff, pow_enc c, t.ex_iff, t.all_iff,
    c.all_iff, c.enc_mem, nat_lt, pair_iff t, pair_iff c, forall_eq]

private theorem exists_graph {P : ZFSet.{0} → Prop} :
    (∃ f ∈ U, ZFSet.IsFunc ZFSet.omega K f ∧ P f) ↔ ∃ f, P (t.graph c f) := by
  refine ⟨?_, fun ⟨f, h⟩ ↦ ⟨_, mem_univ _, t.isFunc_graph c f, h⟩⟩
  rintro ⟨f, hf, hff, h⟩
  obtain ⟨g, rfl⟩ := ((t.maps c).mem_iff f).mp
    ((TransitiveModel.mem_funsIn (mem_univ _) (mem_univ _)).mpr ⟨hf, hff⟩)
  exact ⟨g, h⟩

/-- Sequential compactness on a coded basis. -/
theorem sequential_code : SequentialAt U ZFSet.omega K (c.pow.subsetCode B) ↔
    Subsequence B := by
  unfold SequentialAt
  have h {P : ZFSet.{0} → Prop} :
      (∀ f ∈ U, ZFSet.IsFunc ZFSet.omega K f → P f) ↔ ∀ f, P (t.graph c f) := by
    simp only [U, mem_univ, forall_true_left]
    exact t.all_graph_iff c
  rw [h]
  change (∀ f, ∃ x ∈ K, ∃ r ∈ U, ZFSet.IsFunc ZFSet.omega ZFSet.omega r ∧
    IncreasingAt ZFSet.omega r ∧ ConvergesAt ZFSet.omega K (c.pow.subsetCode B)
      (t.graph c f) x r) ↔ _
  simp only [Subsequence, c.ex_iff, exists_graph t, increasing_iff, converges_iff c]

end TopologyByExample.Forcing.SmallCompact
