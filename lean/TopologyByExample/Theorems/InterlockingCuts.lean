/-
Copyright (c) 2026 Evgenii Pavlov. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Evgenii Pavlov
-/
module

public import TopologyByExample.Spaces.InterlockingInterval
public import TopologyByExample.Theorems.Networks
public import TopologyByExample.Theorems.DomainTheoryProperties
public import TopologyByExample.Theorems.PolishSpacesProperties
import Mathlib.Tactic.TypeStar

/-!
# Countable-dimensional Alexandrov spaces and the interlocking interval

Written by OpenAI Codex (GPT-6) under the direction of Evgenii Pavlov.
-/

public section

open Set TopologicalSpace Topology

namespace TopologyByExample

/-- In a locally finite layer, a smallest-neighbourhood witness for one
point is lost on passage to a strictly greater point. Grouping by layer
and by the number of remaining network sets gives zero-dimensional pieces. -/
theorem countableDimensional_of_alexandrov_sigmaNetwork {X : Type*} [TopologicalSpace X]
    [AlexandrovDiscrete X] [h : SigmaLocallyFiniteNetwork X] : CountableDimensionalSpace X := by
  obtain ⟨N, hn, hlf⟩ := h.out
  let U (x : X) := saturation ({x} : Set X)
  have ho (x : X) : IsOpen (U x) := isOpen_sInter fun _ hu ↦ hu.1
  have hmem (x : X) : x ∈ U x := mem_saturation_singleton x
  have hs {V : Set X} {x : X} (hv : IsOpen V) (hx : x ∈ V) : U x ⊆ V :=
    fun _ hy ↦ mem_sInter.mp hy V ⟨hv, singleton_subset_iff.mpr hx⟩
  let T (i : ℕ) (x : X) := {b : N i | b.val.Nonempty ∧ b.val ⊆ U x}
  have hf (i : ℕ) (x : X) : (T i x).Finite := by
    obtain ⟨W, hw, hw'⟩ := hlf i x
    obtain ⟨V, hv, hv', hx⟩ := mem_nhds_iff.mp hw
    refine hw'.subset fun b hb ↦ ?_
    obtain ⟨y, hy⟩ := hb.1
    exact ⟨y, hy, hv (hs hv' hx (hb.2 hy))⟩
  let A (p : ℕ × ℕ) :=
    {x | (T p.1 x).ncard = p.2 ∧ ∃ b ∈ T p.1 x, x ∈ b.val}
  have heq {p : ℕ × ℕ} {x y : A p} (hy : y.val ∈ U x.val) : x.val ∈ U y.val := by
    have hsub : T p.1 y.val ⊆ T p.1 x.val :=
      fun b hb ↦ ⟨hb.1, hb.2.trans (hs (ho _) hy)⟩
    have he := eq_of_subset_of_ncard_le hsub
      (x.property.1.trans y.property.1.symm).le (hf _ _)
    obtain ⟨b, hb, hx⟩ := x.property.2
    rw [← he] at hb
    exact hb.2 hx
  obtain ⟨e, he⟩ := exists_surjective_nat (ℕ × ℕ)
  constructor
  refine ⟨A ∘ e, eq_univ_of_forall fun x ↦ ?_, fun n ↦ ?_⟩
  · obtain ⟨B, hb, hx, hbu⟩ := hn x _ (ho x) (hmem x)
    obtain ⟨i, hi⟩ := mem_iUnion.mp hb
    obtain ⟨n, hn⟩ := he (i, (T i x).ncard)
    refine mem_iUnion.mpr ⟨n, ?_⟩
    rw [Function.comp_apply, hn]
    exact ⟨rfl, ⟨B, hi⟩, ⟨⟨x, hx⟩, hbu⟩, hx⟩
  change ZeroDimensionalSpace (A (e n))
  rw [zeroDimensionalSpace_iff_isTopologicalBasis_isClopen]
  refine isTopologicalBasis_of_isOpen_of_nhds (fun _ h ↦ h.isOpen) fun x W hx hw ↦ ?_
  refine ⟨W, ⟨isOpen_compl_iff.mp ?_, hw⟩, hx, subset_rfl⟩
  obtain ⟨V, hv, rfl⟩ := isOpen_induced_iff.mp hw
  refine isOpen_iff_forall_mem_open.mpr fun y hy ↦
    ⟨Subtype.val ⁻¹' U y.val, ?_, (ho _).preimage continuous_subtypeVal, hmem _⟩
  exact fun z hz hz' ↦ hy (hs hv hz' (heq (x := y) (y := z) hz))

/-- A finite set of open tests at every point suffices for Scott openness
to agree with openness when the space is Alexandrov. -/
theorem scott_of_finite_tests {X : Type*} [TopologicalSpace X] [AlexandrovDiscrete X]
    (P : ℕ → Set X) (ho : ∀ n, IsOpen (P n))
    (ht : ∀ a, ∃ N : ℕ, ∀ x y, SpecLE x a →
      (∀ n < N, x ∈ P n → y ∈ P n) → SpecLE x y) : ScottTopologySpace X := by
  constructor
  intro U
  constructor
  · intro hu
    refine ⟨isSaturated_iff_forall_specLE.mpr fun _ hx _ hxy ↦
      specLE_iff_forall_isOpen.mp hxy U hu hx, ?_⟩
    intro D hne hd a ha hau
    obtain ⟨N, ht⟩ := ht a
    have step (r : ℕ) : ∃ d ∈ D, ∀ n < r, ∀ x ∈ D, x ∈ P n → d ∈ P n := by
      induction r with
      | zero =>
        obtain ⟨d, h⟩ := hne
        exact ⟨d, h, fun n hn ↦ (Nat.not_lt_zero n hn).elim⟩
      | succ r ih =>
        obtain ⟨d, h, ih⟩ := ih
        by_cases hP : ∃ y ∈ D, y ∈ P r
        · obtain ⟨y, hy, hpy⟩ := hP
          obtain ⟨w, hw, hdw, hyw⟩ := hd d h y hy
          refine ⟨w, hw, fun n hn x hx hpx ↦ ?_⟩
          rcases Nat.eq_or_lt_of_le (Nat.le_of_lt_succ hn) with rfl | hlt
          · exact specLE_iff_forall_isOpen.mp hyw _ (ho _) hpy
          exact specLE_iff_forall_isOpen.mp hdw _ (ho _) (ih n hlt x hx hpx)
        refine ⟨d, h, fun n hn x hx hpx ↦ ?_⟩
        rcases Nat.eq_or_lt_of_le (Nat.le_of_lt_succ hn) with rfl | hlt
        · exact (hP ⟨x, hx, hpx⟩).elim
        exact ih n hlt x hx hpx
    obtain ⟨d, hd, h⟩ := step N
    have had : SpecLE a d :=
      ha.2 d fun x hx ↦ ht x d (ha.1 x hx) fun n hn ↦ h n hn x hx
    exact ⟨d, hd, specLE_iff_forall_isOpen.mp had U hu hau⟩
  intro h
  rw [← h.1]
  exact isOpen_sInter fun _ hw ↦ hw.1

namespace InterlockingInterval

/-- Below a point in the specialisation order, only finitely many of the
generators can be relevant. -/
theorem scottTopologySpace : ScottTopologySpace InterlockingInterval := by
  refine scott_of_finite_tests (fun n ↦ S (n + 1)) (fun n ↦ isOpen_S n.succ_pos) ?_
  intro a
  refine ⟨⌈toReal a + (toReal a)⁻¹⌉₊ + 1, fun x y hxa hxy ↦ ?_⟩
  apply specLE_iff_specializes.mpr
  refine specializes_of_forall_mem fun n hn hx ↦ ?_
  have ha := specLE_iff_forall_isOpen.mp hxa _ (isOpen_S hn) hx
  have hp := toReal_pos a
  have hi := inv_pos.mpr hp
  have hnp : (0 : ℝ) < n := by exact_mod_cast hn
  have hlt : (n : ℝ) < toReal a + (toReal a)⁻¹ := by
    rcases ha with h | ⟨h, _⟩
    · have := (lt_inv_comm₀ hp hnp).mp h
      linarith
    · linarith
  have hle := hlt.trans_le (Nat.le_ceil _)
  have hbound : n < ⌈toReal a + (toReal a)⁻¹⌉₊ := by exact_mod_cast hle
  have h := hxy (n - 1) (by omega)
  rw [Nat.sub_add_cancel hn] at h
  exact h hx

/-- Group the generating sets into arbitrarily many colours. Every colour
is forced by its own interval, and any shrinking overlaps near zero. -/
theorem not_finiteDimensional : ¬ FiniteDimensionalSpace InterlockingInterval := by
  intro h
  obtain ⟨n, hn⟩ := h.out
  let c : ℕ → Fin (n + 2) := fun k ↦ ⟨k % (n + 2), Nat.mod_lt _ (by omega)⟩
  let U (i : Fin (n + 2)) := ⋃ k, ⋃ (_ : c k = i), S (k + 1)
  have ho (i) : IsOpen (U i) :=
    isOpen_iUnion fun k ↦ isOpen_iUnion fun _ ↦ isOpen_S k.succ_pos
  have hc : (⋃ i, U i) = univ := by
    refine eq_univ_of_forall fun x ↦ ?_
    obtain ⟨k, hk, hx⟩ := exists_mem_S x
    exact mem_iUnion.mpr ⟨c (k - 1), mem_iUnion₂.mpr ⟨k - 1, rfl, by
      rwa [Nat.sub_add_cancel hk]⟩⟩
  obtain ⟨V, hv, hsub, hcov, horder⟩ := hn _ U ho hc
  have hne (i : Fin (n + 2)) : (V i).Nonempty := by
    let m := i.val + 1
    let x := mk ((m : ℝ) + 1 / 2) m (by linarith) (by linarith)
    obtain ⟨j, hj⟩ := mem_iUnion.mp (show x ∈ ⋃ j, V j from hcov.symm ▸ mem_univ x)
    obtain ⟨k, he, hx⟩ := mem_iUnion₂.mp (hsub j hj)
    have heq : k + 1 = m := (mem_S_iff_eq i.val.succ_pos k.succ_pos
      (x := x) (by unfold x; rw [toReal_mk]; unfold m; linarith)
      (by unfold x; rw [toReal_mk]; unfold m; linarith)).mp hx
    have hk : k = i.val := Nat.succ.inj heq
    have hc : c k = i := by
      rw [hk]
      exact Fin.ext (Nat.mod_eq_of_lt i.isLt)
    rw [← hc, he]
    exact ⟨x, hj⟩
  choose m hm using fun i ↦ small_mem_of_isOpen (hv i) (hne i)
  let M := Finset.univ.sup m
  have hfull : {i | small M ∈ V i} = univ := eq_univ_of_forall fun i ↦
    hm i M (Finset.le_sup (f := m) (Finset.mem_univ i))
  have hh := horder (small M)
  rw [hfull, ncard_univ, Nat.card_fin] at hh
  omega

end InterlockingInterval
end TopologyByExample
