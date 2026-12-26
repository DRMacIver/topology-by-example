/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import Mathlib.Topology.ContinuousMap.Basic
public import Mathlib.Topology.Connected.PathConnected
public import Mathlib.Topology.MetricSpace.Pseudo.Real
import Mathlib.Topology.Connected.LocallyConnected
import Mathlib.Topology.Order.IntermediateValue
import Mathlib.Tactic

/-!
# Joining finitely many continua by arcs

Let `u` be a continuous real function on a compact Hausdorff space which is path connected and
locally connected. Let `E` and `F` be continua with `u < -r` on `E` and `r < u` on `F`. Then the
set of points with `r ≤ |u|` is contained in the union of two disjoint continua, one of which
contains `E`, the other `F`. The set is covered by finitely many disjoint continua, and one joins
a continuum to the first of the other continua on a path.

This file was written by Claude Opus 5.6 (Anthropic's AI model) working under the direction of
Deklan Webster.
-/

public section

open Set Topology

namespace TopologyByExample.OpenProblems.Resolved.DrilledSeparators

variable {A : Type*} [TopologicalSpace A]

/-- A path from a set to a closed set which stops at the first point of the closed set. -/
theorem exists_first_hit [PathConnectedSpace A] {C : Set A} (hC : IsClosed C) (a : A) {e : A}
    (he : e ∈ C) : ∃ J : Set A, IsCompact J ∧ IsConnected J ∧ a ∈ J ∧
      ∃ c ∈ C, c ∈ J ∧ ∀ x ∈ J, x ∈ C → x = c := by
  obtain ⟨γ⟩ := PathConnectedSpace.joined a e
  have hT : IsCompact (γ ⁻¹' C) := (hC.preimage γ.continuous).isCompact
  obtain ⟨t, ht, hmin⟩ := hT.exists_isLeast ⟨1, by simpa using he⟩
  refine ⟨γ '' Icc 0 t, isCompact_Icc.image γ.continuous,
    ⟨⟨γ 0, mem_image_of_mem _ ⟨le_rfl, unitInterval.nonneg'⟩⟩,
      isPreconnected_Icc.image _ γ.continuous.continuousOn⟩,
    ⟨0, ⟨le_rfl, unitInterval.nonneg'⟩, γ.source⟩, γ t, ht,
    ⟨t, ⟨unitInterval.nonneg', le_rfl⟩, rfl⟩, ?_⟩
  rintro _ ⟨s, hs, rfl⟩ hsC
  rw [le_antisymm hs.2 (hmin hsC)]

/-- Finitely many disjoint continua are contained in two disjoint continua, which contain two
given ones. -/
theorem exists_two_continua [T2Space A] [PathConnectedSpace A] (n : ℕ) :
    ∀ (𝒦 : Finset (Set A)) (E F : Set A), 𝒦.card = n → (∀ K ∈ 𝒦, IsCompact K ∧ IsConnected K) →
      (∀ K ∈ 𝒦, ∀ L ∈ 𝒦, K ≠ L → Disjoint K L) → E ∈ 𝒦 → F ∈ 𝒦 → E ≠ F →
      ∃ K L : Set A, (IsCompact K ∧ IsConnected K) ∧ (IsCompact L ∧ IsConnected L) ∧
        Disjoint K L ∧ E ⊆ K ∧ F ⊆ L ∧ ∀ M ∈ 𝒦, M ⊆ K ∪ L := by
  classical
  induction n with
  | zero => exact fun 𝒦 E F h _ _ hE ↦ absurd hE (by simp [Finset.card_eq_zero.1 h])
  | succ n ih =>
    intro 𝒦 E F hcard hc hd hE hF hEF
    by_cases hex : ∃ K ∈ 𝒦, K ≠ E ∧ K ≠ F
    swap
    · push Not at hex
      refine ⟨E, F, hc E hE, hc F hF, hd E hE F hF hEF, subset_rfl, subset_rfl, fun M hM ↦ ?_⟩
      by_cases h : M = E
      · exact h ▸ subset_union_left
      · exact hex M hM h ▸ subset_union_right
    obtain ⟨K, hK, hKE, hKF⟩ := hex
    have hC : IsClosed (⋃ M ∈ 𝒦.erase K, M) := (𝒦.erase K).finite_toSet.isClosed_biUnion
      fun M hM ↦ (hc M (Finset.mem_of_mem_erase hM)).1.isClosed
    obtain ⟨a, ha⟩ := (hc K hK).2.nonempty
    obtain ⟨e, he⟩ := (hc E hE).2.nonempty
    obtain ⟨J, hJ, hJc, haJ, c, hcC, hcJ, hJC⟩ := exists_first_hit hC a
      (mem_iUnion₂.2 ⟨E, Finset.mem_erase.2 ⟨hKE.symm, hE⟩, he⟩)
    obtain ⟨M, hM, hcM⟩ := mem_iUnion₂.1 hcC
    obtain ⟨hMK, hM𝒦⟩ := Finset.mem_erase.1 hM
    let N : Set A := M ∪ (J ∪ K)
    have hN : IsCompact N ∧ IsConnected N := ⟨(hc M hM𝒦).1.union (hJ.union (hc K hK).1),
      (hc M hM𝒦).2.union ⟨c, hcM, .inl hcJ⟩ (hJc.union ⟨a, haJ, ha⟩ (hc K hK).2)⟩
    have hNd : ∀ L ∈ 𝒦, L ≠ K → L ≠ M → Disjoint N L := fun L hL hLK hLM ↦ by
      refine disjoint_union_left.2 ⟨hd M hM𝒦 L hL hLM.symm,
        disjoint_union_left.2 ⟨disjoint_left.2 fun x hxJ hxL ↦ ?_, hd K hK L hL hLK.symm⟩⟩
      have hx : x = c := hJC x hxJ (mem_iUnion₂.2 ⟨L, Finset.mem_erase.2 ⟨hLK, hL⟩, hxL⟩)
      exact disjoint_left.1 (hd M hM𝒦 L hL hLM.symm) hcM (hx ▸ hxL)
    have hNne : ∀ L ∈ 𝒦, L ≠ K → L ≠ M → L ≠ N := fun L hL hLK hLM h ↦ by
      obtain ⟨x, hx⟩ := (hc L hL).2.nonempty
      exact disjoint_left.1 (hNd L hL hLK hLM) (h ▸ hx) hx
    have hmem : ∀ L, L ∈ insert N ((𝒦.erase K).erase M) ↔ L = N ∨ (L ≠ M ∧ L ≠ K ∧ L ∈ 𝒦) :=
      fun L ↦ by simp only [Finset.mem_insert, Finset.mem_erase]
    have hcard' : (insert N ((𝒦.erase K).erase M)).card = n := by
      rw [Finset.card_insert_of_notMem, Finset.card_erase_of_mem hM, Finset.card_erase_of_mem hK,
        hcard]
      · have h1 : 1 < 𝒦.card := Finset.one_lt_card.2 ⟨E, hE, F, hF, hEF⟩
        omega
      · intro h
        simp only [Finset.mem_erase] at h
        exact hNne N h.2.2 h.2.1 h.1 rfl
    have hc' : ∀ L ∈ insert N ((𝒦.erase K).erase M), IsCompact L ∧ IsConnected L := fun L hL ↦ by
      rcases (hmem L).1 hL with rfl | h
      exacts [hN, hc L h.2.2]
    have hd' : ∀ L ∈ insert N ((𝒦.erase K).erase M), ∀ L' ∈ insert N ((𝒦.erase K).erase M),
        L ≠ L' → Disjoint L L' := fun L hL L' hL' hne ↦ by
      rcases (hmem L).1 hL with rfl | h <;> rcases (hmem L').1 hL' with rfl | h'
      · exact absurd rfl hne
      · exact hNd L' h'.2.2 h'.2.1 h'.1
      · exact (hNd L h.2.2 h.2.1 h.1).symm
      · exact hd L h.2.2 L' h'.2.2 hne
    -- the members which contain `E` and `F`
    have hup : ∀ L ∈ 𝒦, L ≠ K → ∃ L' ∈ insert N ((𝒦.erase K).erase M), L ⊆ L' ∧
        (L = M ∧ L' = N ∨ L ≠ M ∧ L' = L) := fun L hL hLK ↦ by
      by_cases h : L = M
      · exact ⟨N, (hmem N).2 (.inl rfl), h ▸ subset_union_left, .inl ⟨h, rfl⟩⟩
      · exact ⟨L, (hmem L).2 (.inr ⟨h, hLK, hL⟩), subset_rfl, .inr ⟨h, rfl⟩⟩
    obtain ⟨E', hE', hEE', hE1⟩ := hup E hE hKE.symm
    obtain ⟨F', hF', hFF', hF1⟩ := hup F hF hKF.symm
    have hne : E' ≠ F' := by
      rcases hE1 with ⟨h1, rfl⟩ | ⟨h1, rfl⟩ <;> rcases hF1 with ⟨h2, rfl⟩ | ⟨h2, rfl⟩
      · exact absurd (h1.trans h2.symm) hEF
      · exact (hNne _ hF hKF.symm h2).symm
      · exact hNne _ hE hKE.symm h1
      · exact hEF
    obtain ⟨K', L', hK', hL', hKL, hEK, hFL, hall⟩ := ih _ E' F' hcard' hc' hd' hE' hF' hne
    refine ⟨K', L', hK', hL', hKL, hEE'.trans hEK, hFF'.trans hFL, fun L hL ↦ ?_⟩
    by_cases hLK : L = K
    · subst hLK
      exact (subset_union_right.trans subset_union_right).trans (hall N ((hmem N).2 (.inl rfl)))
    · obtain ⟨L₁, hL₁, hLL, -⟩ := hup L hL hLK
      exact hLL.trans (hall L₁ hL₁)

/-- The set of points with `r ≤ |u|` is contained in two disjoint continua. -/
theorem exists_drill [CompactSpace A] [T2Space A] [LocallyConnectedSpace A] [PathConnectedSpace A]
    {E F : Set A} (hE : IsCompact E) (hEc : IsConnected E) (hF : IsCompact F)
    (hFc : IsConnected F) {u : A → ℝ} (hu : Continuous u) {r : ℝ} (hr : 0 < r)
    (hEu : ∀ x ∈ E, u x < -r) (hFu : ∀ x ∈ F, r < u x) :
    ∃ K L : Set A, (IsCompact K ∧ IsConnected K) ∧ (IsCompact L ∧ IsConnected L) ∧
      Disjoint K L ∧ E ⊆ K ∧ F ⊆ L ∧ {x | r ≤ |u x|} ⊆ K ∪ L := by
  classical
  let G : Set A := {x | r / 2 < |u x|}
  have hG : IsOpen G := isOpen_lt continuous_const hu.abs
  have hG' : IsClosed {x | r / 2 ≤ |u x|} := isClosed_le continuous_const hu.abs
  have hCc : IsCompact {x | r ≤ |u x|} := (isClosed_le continuous_const hu.abs).isCompact
  have hsub : ∀ x, closure (connectedComponentIn G x) ⊆ {x | r / 2 ≤ |u x|} := fun x ↦
    closure_minimal ((connectedComponentIn_subset G x).trans fun y hy ↦
      le_of_lt (show r / 2 < |u y| from hy)) hG'
  obtain ⟨t, ht, htC⟩ := hCc.elim_nhds_subcover (fun x ↦ connectedComponentIn G x) fun x hx ↦
    hG.connectedComponentIn.mem_nhds (mem_connectedComponentIn (show r / 2 < |u x| by
      have : r ≤ |u x| := hx
      linarith))
  have htG : ∀ x ∈ t, x ∈ G := fun x hx ↦ by
    have : r ≤ |u x| := ht x hx
    change r / 2 < |u x|
    linarith
  let D : Set A := (E ∪ F) ∪ ⋃ x ∈ t, closure (connectedComponentIn G x)
  have hD : IsClosed D := (hE.isClosed.union hF.isClosed).union
    (t.finite_toSet.isClosed_biUnion fun _ _ ↦ isClosed_closure)
  have hDu : ∀ x ∈ D, r / 2 ≤ |u x| := by
    rintro x ((hx | hx) | hx)
    · rw [abs_of_neg (by linarith [hEu x hx])]
      linarith [hEu x hx]
    · rw [abs_of_pos (by linarith [hFu x hx])]
      linarith [hFu x hx]
    · obtain ⟨y, -, hy⟩ := mem_iUnion₂.1 hx
      exact hsub y hy
  have hcomp : ∀ x, IsClosed (connectedComponentIn D x) := fun x ↦ by
    by_cases hx : x ∈ D
    · refine isClosed_of_closure_subset
        (isPreconnected_connectedComponentIn.closure.subset_connectedComponentIn
          (subset_closure (mem_connectedComponentIn hx))
          (closure_minimal (connectedComponentIn_subset D x) hD))
    · rw [connectedComponentIn_eq_empty hx]
      exact isClosed_empty
  obtain ⟨e, he⟩ := hEc.nonempty
  obtain ⟨f, hf⟩ := hFc.nonempty
  have heD : e ∈ D := .inl (.inl he)
  have hfD : f ∈ D := .inl (.inr hf)
  have hED : E ⊆ connectedComponentIn D e := hEc.isPreconnected.subset_connectedComponentIn he
    (subset_union_left.trans subset_union_left)
  have hFD : F ⊆ connectedComponentIn D f := hFc.isPreconnected.subset_connectedComponentIn hf
    (subset_union_right.trans subset_union_left)
  let s : Finset A := insert e (insert f t)
  have hsD : ∀ x ∈ s, x ∈ D := fun x hx ↦ by
    simp only [s, Finset.mem_insert] at hx
    rcases hx with rfl | rfl | hx
    exacts [heD, hfD, .inr (mem_iUnion₂.2 ⟨x, hx,
      subset_closure (mem_connectedComponentIn (htG x hx))⟩)]
  have hne : connectedComponentIn D e ≠ connectedComponentIn D f := fun h ↦ by
    obtain ⟨x, hx, hx0⟩ := isPreconnected_connectedComponentIn.intermediate_value
      (hED he) (h ▸ hFD hf) hu.continuousOn
      (show (0 : ℝ) ∈ Icc (u e) (u f) from ⟨by linarith [hEu e he], by linarith [hFu f hf]⟩)
    have := hDu x (connectedComponentIn_subset _ _ hx)
    rw [hx0, abs_zero] at this
    linarith
  obtain ⟨K, L, hK, hL, hKL, hEK, hFL, hall⟩ := exists_two_continua _
    (s.image (connectedComponentIn D)) _ _ rfl
    (fun K hK ↦ by
      obtain ⟨x, hx, rfl⟩ := Finset.mem_image.1 hK
      exact ⟨(hcomp x).isCompact, isConnected_connectedComponentIn_iff.2 (hsD x hx)⟩)
    (fun K hK L hL hKL ↦ by
      obtain ⟨x, hx, rfl⟩ := Finset.mem_image.1 hK
      obtain ⟨y, hy, rfl⟩ := Finset.mem_image.1 hL
      refine disjoint_left.2 fun z hz hz' ↦ hKL ?_
      rw [connectedComponentIn_eq hz, connectedComponentIn_eq hz'])
    (Finset.mem_image_of_mem _ (Finset.mem_insert_self _ _))
    (Finset.mem_image_of_mem _ (Finset.mem_insert_of_mem (Finset.mem_insert_self _ _))) hne
  refine ⟨K, L, hK, hL, hKL, hED.trans hEK, hFD.trans hFL, fun x hx ↦ ?_⟩
  obtain ⟨y, hy, hxy⟩ := mem_iUnion₂.1 (htC hx)
  refine hall _ (Finset.mem_image_of_mem _
    (Finset.mem_insert_of_mem (Finset.mem_insert_of_mem hy))) ?_
  have hyD : closure (connectedComponentIn G y) ⊆ D := fun z hz ↦
    .inr (mem_iUnion₂.2 ⟨y, hy, hz⟩)
  exact isPreconnected_connectedComponentIn.closure.subset_connectedComponentIn
    (subset_closure (mem_connectedComponentIn (htG y hy))) hyD (subset_closure hxy)

end TopologyByExample.OpenProblems.Resolved.DrilledSeparators
