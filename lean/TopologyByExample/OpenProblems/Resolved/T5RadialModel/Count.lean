/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.Spaces.OmegaOne
public import Mathlib.SetTheory.Cardinal.Continuum

/-!
# Counting separated families with countably many open tests

Following the counting argument of F. D. Tall, *Weakly collectionwise Hausdorff spaces*,
Theorem 4(b), code the two sides of a separation by a maximal disjoint subfamily of
open sets. Only the test sets themselves need satisfy the countable chain condition.

This file was written by GPT-6.3 Astra (OpenAI's AI model) working under the direction of
Deklan Webster.
-/

public section

open Set Cardinal Function Filter Topology

namespace TopologyByExample.CompactHausdorff.Radiality

private theorem count_codes :
    #{s : Set (OmegaOne × ℕ) // s.Countable} ≤ 𝔠 := by
  classical
  let code (s : {s : Set (OmegaOne × ℕ) // s.Countable}) :=
    insert none (some '' s.val)
  have ex (s) : ∃ f : ℕ → Option (OmegaOne × ℕ), code s = range f :=
    ((s.property.image some).insert none).exists_eq_range (insert_nonempty _ _)
  choose f hf using ex
  have hi : Injective f := by
    intro s t h
    have he : code s = code t := by rw [hf, hf, h]
    apply Subtype.ext
    ext x
    simpa [code] using (Set.ext_iff.mp he (some x))
  refine (mk_le_of_injective hi).trans ?_
  simp only [mk_arrow, mk_nat, mk_option, mk_prod, lift_id]
  apply le_trans _ continuum_power_aleph0.le
  apply power_le_power_right
  apply add_le_of_le aleph0_le_continuum _ (one_le_aleph0.trans aleph0_le_continuum)
  apply mul_le_of_le aleph0_le_continuum _ aleph0_le_continuum
  simpa [OmegaOne] using (aleph_one_le_continuum : (ℵ₁ : Cardinal.{0}) ≤ 𝔠)

variable {X : Type} [TopologicalSpace X] [CompletelyNormalSpace X]

/-- Separate the two subunions of a family of mutually isolated sets. -/
theorem separate (K : OmegaOne → Set X)
    (hK : ∀ i, ∃ O : Set X, IsOpen O ∧ K i ⊆ O ∧ ∀ j, j ≠ i → Disjoint O (K j))
    (J : Set OmegaOne) :
    ∃ U : Set X, IsOpen U ∧ (∀ i ∈ J, K i ⊆ U) ∧
      ∀ i ∉ J, Disjoint (K i) (closure U) := by
  let S (A : Set OmegaOne) := ⋃ i ∈ A, K i
  have sep (A B : Set OmegaOne) (hd : Disjoint A B) : Disjoint (S A) (closure (S B)) := by
    apply disjoint_left.mpr
    intro x hx h
    obtain ⟨i, hi, hx⟩ := mem_iUnion₂.mp hx
    obtain ⟨O, ho, hs, hn⟩ := hK i
    obtain ⟨y, hy, hy'⟩ := mem_closure_iff.mp h O ho (hs hx)
    obtain ⟨j, hj, hy'⟩ := mem_iUnion₂.mp hy'
    exact disjoint_left.mp (hn j (fun e ↦ disjoint_left.mp hd hi (e ▸ hj))) hy hy'
  obtain ⟨U, V, hu, hv, ha, hb, hd⟩ := separatedNhds_iff_disjoint.mpr
    (completely_normal (sep Jᶜ J disjoint_compl_left).symm (sep J Jᶜ disjoint_compl_right))
  exact ⟨U, hu, fun i hi x hx ↦ ha (mem_iUnion₂.mpr ⟨i, hi, hx⟩),
    fun i hi ↦ (hd.closure_left hv).symm.mono_left
      (fun _ hx ↦ hb (mem_iUnion₂.mpr ⟨i, hi, hx⟩))⟩

/-- A discrete family of sets with countably many open tests refining each neighbourhood
forces equality of the first two infinite powers if disjoint tests are countable. -/
theorem power_eq_of_tests (K : OmegaOne → Set X)
    (hK : ∀ i, ∃ O : Set X, IsOpen O ∧ K i ⊆ O ∧ ∀ j, j ≠ i → Disjoint O (K j))
    (V : OmegaOne × ℕ → Set X) (hne : ∀ p, (V p).Nonempty)
    (href : ∀ i U, IsOpen U → K i ⊆ U → ∃ n, V (i, n) ⊆ U)
    (hccc : ∀ M : Set (OmegaOne × ℕ), M.PairwiseDisjoint V → M.Countable) :
    (2 : Cardinal.{0}) ^ ℵ₁ = 𝔠 := by
  classical
  let decode (M : {s : Set (OmegaOne × ℕ) // s.Countable}) :=
    {i | (K i ∩ closure (⋃ p ∈ M.val, V p)).Nonempty}
  have enc (J : Set OmegaOne) : ∃ M, decode M = J := by
    obtain ⟨U, hu, ha, hb⟩ := separate K hK J
    let good := {p | V p ⊆ U}
    obtain ⟨M, ⟨hmg, hmd⟩, hmax⟩ :=
      zorn_subset {s | s ⊆ good ∧ s.PairwiseDisjoint V} fun c hc hchain ↦ by
        refine ⟨⋃₀ c, ⟨sUnion_subset fun s hs ↦ (hc hs).1, ?_⟩,
          fun s hs ↦ subset_sUnion_of_mem hs⟩
        intro p hp q hq hn
        obtain ⟨s, hs, hp⟩ := mem_sUnion.mp hp
        obtain ⟨t, ht, hq⟩ := mem_sUnion.mp hq
        rcases hchain.total hs ht with h | h
        · exact (hc ht).2 (h hp) hq hn
        · exact (hc hs).2 hp (h hq) hn
    let W := ⋃ p ∈ M, V p
    refine ⟨⟨M, hccc M hmd⟩, Set.ext fun i ↦ ?_⟩
    change (K i ∩ closure W).Nonempty ↔ _
    constructor
    · rintro ⟨x, hx, hxw⟩
      by_contra hn
      exact disjoint_left.mp (hb i hn) hx
        (closure_mono (show W ⊆ U from iUnion₂_subset fun p hp ↦ hmg hp) hxw)
    intro hi
    by_contra hn
    obtain ⟨n, hv⟩ := href i (U \ closure W) (hu.sdiff isClosed_closure)
      (fun x hx ↦ ⟨ha i hi hx, fun h ↦ hn ⟨x, hx, h⟩⟩)
    let p := (i, n)
    have hd (q) (hq : q ∈ M) : Disjoint (V p) (V q) := disjoint_left.mpr fun x hx h ↦
      (hv hx).2 (subset_closure (mem_iUnion₂.mpr ⟨q, hq, h⟩))
    have hp : p ∈ M := by
      apply hmax _ (subset_insert p M) (mem_insert p M)
      exact ⟨insert_subset (hv.trans sdiff_subset) hmg,
        pairwiseDisjoint_insert.mpr ⟨hmd, fun q hq _ ↦ hd q hq⟩⟩
    obtain ⟨x, hx⟩ := hne p
    exact disjoint_left.mp (hd p hp) hx hx
  have h := (mk_le_of_surjective (show Surjective decode from enc)).trans count_codes
  rw [mk_set, show #OmegaOne = ℵ₁ by simp [OmegaOne]] at h
  exact h.antisymm (two_power_aleph0.symm.le.trans
    (power_le_power_left two_ne_zero aleph0_lt_aleph_one.le))

end TopologyByExample.CompactHausdorff.Radiality
