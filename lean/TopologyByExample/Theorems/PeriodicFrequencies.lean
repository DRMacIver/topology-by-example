/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import Mathlib.Topology.Separation.Regular
public import Mathlib.Topology.Instances.Real.Lemmas
public import Mathlib.Algebra.Order.BigOperators.Expect
import Mathlib.Tactic.TypeStar
import Mathlib.Topology.Sequences

/-!
# Sampling a second-countable factor

Take a subsequence of finite samples on which the frequencies of sets in a
countable family of open tests converge. A long finite list of compact sets
of bounded multiplicity then has a member contained in a test of small
limiting frequency.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public section

open Set Topology

namespace TopologyByExample.HomeoGroups.AbelianOrbit

open Filter
open scoped BigOperators

variable {M H : Type*} [TopologicalSpace M]

/-- Countably many open tests suffice to approximate any compact set from above. -/
theorem exists_open_tests (M : Type*) [TopologicalSpace M] [SecondCountableTopology M] :
    ∃ B : Finset ℕ → Set M, (∀ j, IsOpen (B j)) ∧
      ∀ D U : Set M, IsCompact D → IsOpen U → D ⊆ U → ∃ j, D ⊆ B j ∧ B j ⊆ U := by
  obtain ⟨b, hb⟩ := TopologicalSpace.exists_seq_basis M
  have hbo (n : ℕ) : IsOpen (b n) := hb.isOpen (mem_range_self _)
  refine ⟨fun j ↦ ⋃ i ∈ j, b i, fun _ ↦ isOpen_iUnion fun i ↦ isOpen_iUnion fun _ ↦ hbo i,
    fun D U hd hu hdu ↦ ?_⟩
  let A := {n : ℕ | b n ⊆ U}
  have hsub : D ⊆ ⋃ n : A, b n := by
    intro x hx
    obtain ⟨_, ⟨n, rfl⟩, hn, hn'⟩ := hb.exists_subset_of_mem_open (hdu hx) hu
    exact mem_iUnion.mpr ⟨⟨n, hn'⟩, hn⟩
  obtain ⟨T, hT⟩ := hd.elim_finite_subcover (fun n : A ↦ b n) (fun _ ↦ hbo _) hsub
  refine ⟨T.image Subtype.val, ?_, ?_⟩
  · intro x hx
    obtain ⟨n, hn, hxn⟩ := mem_iUnion₂.mp (hT hx)
    exact mem_iUnion₂.mpr ⟨n, Finset.mem_image_of_mem _ hn, hxn⟩
  · intro x hx
    obtain ⟨i, hi, hxi⟩ := mem_iUnion₂.mp hx
    obtain ⟨n, -, rfl⟩ := Finset.mem_image.mp hi
    exact n.property hxi

private theorem swell [CompactSpace M] [T2Space M] (N : ℕ) (D : ℕ → Set M)
    (hD : ∀ i, IsCompact (D i)) :
    ∃ U : ℕ → Set M, (∀ i, IsOpen (U i)) ∧ (∀ i, D i ⊆ U i) ∧
      ∀ z : M, ∃ w : M, ∀ i ∈ Finset.range N, z ∈ U i → w ∈ D i := by
  classical
  let V (z : M) := ⋂ i ∈ (Finset.range N).filter (fun i ↦ z ∉ D i), (D i)ᶜ
  have hv (z : M) : IsOpen (V z) :=
    (Finset.finite_toSet _).isOpen_biInter fun i _ ↦ (hD i).isClosed.isOpen_compl
  have hz (z : M) : {z} ⊆ V z := singleton_subset_iff.mpr
    (mem_iInter₂.mpr fun i hi ↦ (Finset.mem_filter.mp hi).2)
  choose W hwo hw hcl _ using fun z ↦
    exists_open_between_and_isCompact_closure isCompact_singleton (hv z) (hz z)
  obtain ⟨F, hF⟩ := isCompact_univ.elim_finite_subcover W hwo fun z _ ↦
    mem_iUnion.mpr ⟨z, hw z rfl⟩
  let U (i : ℕ) := ⋂ z ∈ F.filter (fun z ↦ i < N ∧ z ∉ D i), (closure (W z))ᶜ
  refine ⟨U, fun i ↦ (Finset.finite_toSet _).isOpen_biInter fun _ _ ↦
    isClosed_closure.isOpen_compl, ?_, ?_⟩
  · intro i x hx
    refine mem_iInter₂.mpr fun z hzf hxw ↦ ?_
    obtain ⟨hi, hz'⟩ := (Finset.mem_filter.mp hzf).2
    exact mem_iInter₂.mp (hcl z hxw) i
      (Finset.mem_filter.mpr ⟨Finset.mem_range.mpr hi, hz'⟩) hx
  · intro z
    obtain ⟨w, hwf, hzw⟩ := mem_iUnion₂.mp (hF (mem_univ z))
    refine ⟨w, fun i hi hzu ↦ by_contra fun hwi ↦ ?_⟩
    exact mem_iInter₂.mp hzu w
      (Finset.mem_filter.mpr ⟨hwf, Finset.mem_range.mp hi, hwi⟩) (subset_closure hzw)


/-- The fraction of the finite sample that lands in a given set. -/
@[expose] noncomputable def frequency (F : Finset H) (p : H → M) (U : Set M) : ℝ :=
  𝔼 h ∈ F, U.indicator (fun _ ↦ (1 : ℝ)) (p h)

omit [TopologicalSpace M] in
/-- Stabilize countably many frequencies along a common subsequence. -/
theorem convergent_frequencies {J : Type*} [Countable J] (F : ℕ → Finset H)
    (hne : ∀ n, (F n).Nonempty) (p : J → H → M) (B : Finset ℕ → Set M) :
    ∃ φ : ℕ → ℕ, StrictMono φ ∧ ∀ s : J, ∃ a : Finset ℕ → ℝ,
      ∀ j, Tendsto (fun n ↦ frequency (F (φ n)) (p s) (B j)) atTop (𝓝 (a j)) := by
  let w (n : ℕ) (i : J × Finset ℕ) := frequency (F n) (p i.1) (B i.2)
  have hw : ∀ n, w n ∈ {v : J × Finset ℕ → ℝ | ∀ i, v i ∈ Icc (0 : ℝ) 1} := by
    intro n i
    refine ⟨Finset.expect_nonneg fun h _ ↦ ?_, Finset.expect_le (hne n) fun h _ ↦ ?_⟩
    · by_cases hmem : p i.1 h ∈ B i.2 <;> simp [hmem]
    · by_cases hmem : p i.1 h ∈ B i.2 <;> simp [hmem]
  obtain ⟨a, -, φ, hφ, ht⟩ := (isCompact_pi_infinite fun _ ↦ isCompact_Icc).tendsto_subseq hw
  exact ⟨φ, hφ, fun s ↦ ⟨fun j ↦ a (s, j), fun j ↦ tendsto_pi_nhds.mp ht (s, j)⟩⟩

open Classical in
/-- Given convergent sample frequencies, bounded multiplicity makes one of
sufficiently many compact sets negligible up to a prescribed tolerance. -/
theorem small_frequency [CompactSpace M] [T2Space M]
    (B : Finset ℕ → Set M)
    (hB : ∀ D U : Set M, IsCompact D → IsOpen U → D ⊆ U → ∃ j, D ⊆ B j ∧ B j ⊆ U)
    (F : ℕ → Finset H) (hne : ∀ n, (F n).Nonempty) (p : H → M)
    (a : Finset ℕ → ℝ) (ha : ∀ j, Tendsto (fun n ↦ frequency (F n) p (B j)) atTop (𝓝 (a j)))
    (D : ℕ → Set M) (hD : ∀ i, IsCompact (D i)) (r : ℕ)
    (hm : ∀ N z, ((Finset.range N).filter fun i ↦ z ∈ D i).card ≤ r)
    {ε : ℝ} (hε : 0 < ε) :
    ∃ i j, D i ⊆ B j ∧ a j < ε := by
  obtain ⟨N, hN⟩ := exists_nat_gt (r / ε)
  obtain ⟨U, hu, hd, hthin⟩ := swell N D hD
  choose j hj hj' using fun i ↦ hB _ _ (hD i) (hu i) (hd i)
  have hbound (z : M) :
      ∑ i ∈ Finset.range N, (B (j i)).indicator (fun _ ↦ (1 : ℝ)) z ≤ r := by
    obtain ⟨w, hw⟩ := hthin z
    simp only [indicator, Finset.sum_boole, Nat.cast_le]
    refine le_trans (Finset.card_le_card ?_) (hm N w)
    intro i hi
    obtain ⟨hin, hiz⟩ := Finset.mem_filter.mp hi
    exact Finset.mem_filter.mpr ⟨hin, hw i hin (hj' i hiz)⟩
  have hlim : (∑ i ∈ Finset.range N, a (j i)) ≤ r := by
    refine le_of_tendsto (tendsto_finsetSum _ fun i _ ↦ ha (j i)) (Eventually.of_forall ?_)
    intro n
    simp only [frequency]
    rw [← Finset.expect_sum_comm]
    exact Finset.expect_le (hne n) fun h _ ↦ hbound (p h)
  by_contra! hno
  have hh := (Finset.sum_le_sum (s := Finset.range N)
    (fun i _ ↦ hno i (j i) (hj i))).trans hlim
  exact (div_lt_iff₀ hε |>.mp hN).not_ge (by simpa using hh)

end TopologyByExample.HomeoGroups.AbelianOrbit
