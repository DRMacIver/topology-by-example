/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.BoxRealFibres

/-!
# Closedness of the real nabla projection

Compact boxes of finite prefixes and a diagonal choice of tail neighbourhoods
give a saturated open neighbourhood inside any open set containing a fibre.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public noncomputable section
open Set Topology TopologicalSpace
namespace TopologyByExample.BoxRealPower

/-- An open set containing a whole fibre contains an open eventual box about it. -/
theorem exists_eventualBox_subset {x : Space} {G : Set Space} (hG : IsOpen G)
    (hclass : {y | EventuallyEqual x y} ⊆ G) :
    ∃ W : ℕ → Set ℝ, (∀ n, IsOpen (W n)) ∧ x ∈ box W ∧ eventualBox W ⊆ G := by
  have htube : ∀ N : ℕ, ∃ U : ℕ → Set ℝ, (∀ n, IsOpen (U n)) ∧ x ∈ box U ∧
      ∀ v : Fin N → ℝ, (∀ i, |v i - x.coord i| ≤ N + 1) →
        ∀ y ∈ box U, replacePrefix N v y ∈ G := by
    intro N
    let K : Set (Fin N → ℝ) := Set.pi univ
      (fun i ↦ Icc (x.coord i - (N + 1)) (x.coord i + (N + 1)))
    have hK : IsCompact K := isCompact_univ_pi fun _ ↦ isCompact_Icc
    have hsub : K ×ˢ {x} ⊆
        (fun p : (Fin N → ℝ) × Space ↦ replacePrefix N p.1 p.2) ⁻¹' G := by
      rintro ⟨v, y⟩ ⟨_, hy⟩
      have hyx : y = x := hy
      subst y
      exact hclass (eventuallyEqual_replacePrefix N v x)
    obtain ⟨A, B, _, hB, hKA, hxB, hAB⟩ := generalized_tube_lemma hK isCompact_singleton
      (hG.preimage (continuous_replacePrefix N)) hsub
    obtain ⟨D, hD, hxD, hDB⟩ := basis.exists_subset_of_mem_open (hxB (mem_singleton x)) hB
    obtain ⟨U, hU, rfl⟩ := hD
    refine ⟨U, hU, hxD, ?_⟩
    intro v hv y hy
    apply hAB (show (v, y) ∈ A ×ˢ B from ⟨hKA ?_, hDB hy⟩)
    intro i _
    have hi := abs_le.mp (hv i)
    constructor <;> linarith
  choose U hU hxU hsub using htube
  let W : ℕ → Set ℝ := fun n ↦ Ioo (x.coord n - 1) (x.coord n + 1) ∩
    ⋂ k : Fin (n + 1), U k n
  refine ⟨W, fun n ↦ isOpen_Ioo.inter
    (isOpen_iInter_of_finite fun k ↦ hU k n), ?_, ?_⟩
  · intro n
    exact ⟨⟨by linarith, by linarith⟩, mem_iInter.mpr fun k ↦ hxU k n⟩
  rintro z ⟨M, hM⟩
  obtain ⟨K, hK⟩ := exists_nat_gt (∑ i : Fin M, |z.coord i - x.coord i|)
  let N := max M K
  have hMN : M ≤ N := le_max_left _ _
  have hKN : (K : ℝ) ≤ N := by exact_mod_cast (le_max_right M K)
  have hv : ∀ i : Fin N, |z.coord i - x.coord i| ≤ N + 1 := by
    intro i
    by_cases hi : (i : ℕ) < M
    · have hs : |z.coord i - x.coord i| ≤ ∑ j : Fin M, |z.coord j - x.coord j| :=
        Finset.single_le_sum (fun (j : Fin M) _ ↦ abs_nonneg (z.coord j - x.coord j))
          (Finset.mem_univ (⟨i, hi⟩ : Fin M))
      linarith
    · have hz := (hM i (Nat.le_of_not_gt hi)).1
      have hn : (0 : ℝ) ≤ N := Nat.cast_nonneg N
      rw [abs_le]
      constructor <;> linarith [hz.1, hz.2]
  let y := replacePrefix N (fun i ↦ x.coord i) z
  have hy : y ∈ box (U N) := by
    intro n
    dsimp [y, replacePrefix]
    split_ifs with hn
    · exact hxU N n
    · exact mem_iInter.mp (hM n (hMN.trans (Nat.le_of_not_gt hn))).2
        ⟨N, by omega⟩
  have he : replacePrefix N (fun i ↦ z.coord i) y = z := by
    apply Space.ext
    funext n
    dsimp [y, replacePrefix]
    split_ifs <;> rfl
  rw [← he]
  exact hsub N _ hv y hy

/-- The real box-product projection to eventual-equality classes is closed. -/
theorem isClosedMap_toNabla : IsClosedMap toNabla := by
  intro F hF
  rw [← isOpen_compl_iff]
  apply isOpen_iff_mem_nhds.mpr
  intro q hq
  obtain ⟨x, rfl⟩ := isQuotientMap_toNabla.surjective q
  have hclass : {y | EventuallyEqual x y} ⊆ Fᶜ := by
    intro y hy hyF
    exact hq ⟨y, hyF, (Quotient.sound hy).symm⟩
  obtain ⟨W, hW, hxW, hWG⟩ := exists_eventualBox_subset hF.isOpen_compl hclass
  apply Filter.mem_of_superset
    ((isOpen_image_toNabla (eventualBox_invariant W) (isOpen_eventualBox hW)).mem_nhds
      ⟨x, box_subset_eventualBox W hxW, rfl⟩)
  rintro q ⟨y, hy, rfl⟩ ⟨z, hz, he⟩
  have hzy : EventuallyEqual z y := Quotient.exact he
  have hyz := eventualSetoid.iseqv.symm hzy
  exact hWG (eventualBox_invariant W y z hyz hy) hz

end TopologyByExample.BoxRealPower
