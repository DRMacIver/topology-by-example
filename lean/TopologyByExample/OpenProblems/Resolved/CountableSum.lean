/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.OpenProblems.Resolved.NbhdExtensor
import TopologyByExample.OpenProblems.Resolved.PlankExtensor
import Mathlib.Tactic

/-!
# Extensions over countable unions of closed sets

Let `N` be a neighbourhood extensor for metrizable spaces. If `N` is an absolute extensor for the
members of a sequence of closed subsets of a metrizable space, then a map from a closed subset
to `N` extends to an open set which contains the whole sequence.

This file was written by Claude Opus 5.6 (Anthropic's AI model) working under the direction of
Deklan Webster.
-/

open Set Topology TopologicalSpace

namespace TopologyByExample.OpenProblems.Resolved.CountableSum

open QagtPartQ1 NbhdExtensor

variable {X N : Type} [TopologicalSpace X] [MetrizableSpace X] [TopologicalSpace N]

/-- One step of the extension. -/
theorem exists_step (hN : NbhdExt N) {C A : Set X} (hC : IsClosed C) (hA : IsClosed A)
    (hAN : IsAbsExtensor A N) {φ : X → N} (hφ : ContinuousOn φ C) :
    ∃ (C' : Set X) (φ' : X → N), IsClosed C' ∧ C ∪ A ⊆ interior C' ∧ ContinuousOn φ' C' ∧
      EqOn φ' φ C := by
  classical
  obtain ⟨g, hg, hgφ⟩ := Attach.exists_extension_on hAN hC hφ
  let ψ : X → N := fun x ↦ if x ∈ C then φ x else g x
  have hψC : EqOn ψ φ C := fun x hx ↦ ite_eq_left hx
  have hψA : EqOn ψ g A := fun x hx ↦ by
    by_cases hxC : x ∈ C
    · exact (ite_eq_left hxC).trans (hgφ ⟨hxC, hx⟩).symm
    · exact ite_eq_right hxC
  obtain ⟨U, φ', hU, hCU, hφ', hφψ⟩ := hN X (C ∪ A) ψ (hC.union hA)
    ((hφ.congr hψC).union_of_isClosed (hg.congr hψA) hC hA)
  obtain ⟨V, hV, hCV, hVU⟩ := normal_exists_closure_subset (hC.union hA) hU hCU
  exact ⟨closure V, φ', isClosed_closure, hCV.trans (interior_maximal subset_closure hV),
    hφ'.mono hVU, fun x hx ↦ (hφψ (Or.inl hx)).trans (hψC hx)⟩

/-- A partial map extends to a neighbourhood of a countable union of closed sets for which the
range is an absolute extensor. -/
public theorem exists_extension (hN : NbhdExt N) {F : Set X} (hF : IsClosed F) {A : ℕ → Set X}
    (hA : ∀ i, IsClosed (A i)) (hAN : ∀ i, IsAbsExtensor (A i) N) {φ : X → N}
    (hφ : ContinuousOn φ F) :
    ∃ (U : Set X) (φ' : X → N), IsOpen U ∧ F ⊆ U ∧ (∀ i, A i ⊆ U) ∧ ContinuousOn φ' U ∧
      EqOn φ' φ F := by
  classical
  let S : Type := {p : Set X × (X → N) // IsClosed p.1 ∧ ContinuousOn p.2 p.1}
  have hs : ∀ (i : ℕ) (p : S), ∃ q : S, p.val.1 ∪ A i ⊆ interior q.val.1 ∧
      EqOn q.val.2 p.val.2 p.val.1 := fun i p ↦ by
    obtain ⟨C', φ', h1, h2, h3, h4⟩ := exists_step hN p.property.1 (hA i) (hAN i) p.property.2
    exact ⟨⟨(C', φ'), h1, h3⟩, h2, h4⟩
  choose nxt hn1 hn2 using hs
  let s : ℕ → S := fun n ↦ Nat.rec ⟨(F, φ), hF, hφ⟩ (fun i p ↦ nxt i p) n
  have h1 : ∀ n, (s n).val.1 ∪ A n ⊆ interior (s (n + 1)).val.1 := fun n ↦ hn1 n (s n)
  have h2 : ∀ n, EqOn (s (n + 1)).val.2 (s n).val.2 (s n).val.1 := fun n ↦ hn2 n (s n)
  have hmono : Monotone fun n ↦ (s n).val.1 := monotone_nat_of_le_succ fun n ↦
    subset_union_left.trans ((h1 n).trans interior_subset)
  have heq : ∀ m n, m ≤ n → EqOn (s n).val.2 (s m).val.2 (s m).val.1 := fun m n hmn ↦ by
    induction n, hmn using Nat.le_induction with
    | base => exact fun _ _ ↦ rfl
    | succ n hmn ih => exact fun x hx ↦ (h2 n (hmono hmn hx)).trans (ih hx)
  let U : Set X := ⋃ n, interior (s (n + 1)).val.1
  have hU : ∀ x ∈ U, ∃ n, x ∈ (s n).val.1 := fun x hx ↦ by
    obtain ⟨n, hn⟩ := mem_iUnion.1 hx
    exact ⟨n + 1, interior_subset hn⟩
  let φ' : X → N := fun x ↦ if hx : ∃ n, x ∈ (s n).val.1 then (s (Nat.find hx)).val.2 x else φ x
  have hφ' : ∀ n, EqOn φ' (s n).val.2 (s n).val.1 := fun n x hx ↦ by
    have h : ∃ n, x ∈ (s n).val.1 := ⟨n, hx⟩
    exact (dite_eq_left h).trans (heq _ _ (Nat.find_min' h hx) (Nat.find_spec h)).symm
  refine ⟨U, φ', isOpen_iUnion fun _ ↦ isOpen_interior, fun x hx ↦ ?_, fun i x hx ↦ ?_,
    fun x hx ↦ ?_, hφ' 0⟩
  · exact mem_iUnion.2 ⟨0, h1 0 (Or.inl hx)⟩
  · exact mem_iUnion.2 ⟨i, h1 i (Or.inr hx)⟩
  · obtain ⟨n, hn⟩ := mem_iUnion.1 hx
    have h3 : (s (n + 1)).val.1 ∈ 𝓝 x := mem_interior_iff_mem_nhds.1 hn
    exact (((s (n + 1)).property.2.congr (hφ' (n + 1))).continuousAt h3).continuousWithinAt

/-- The countable closed sum theorem for absolute extensors. -/
public theorem isAbsExtensor_of_iUnion [Nonempty N] (hN : NbhdExt N) {A : ℕ → Set X}
    (hA : ∀ i, IsClosed (A i)) (hAN : ∀ i, IsAbsExtensor (A i) N) (hU : ⋃ i, A i = univ) :
    IsAbsExtensor X N := by
  classical
  intro F hF f hf
  let φ : X → N := fun x ↦ if hx : x ∈ F then f ⟨x, hx⟩ else Classical.arbitrary N
  have hφ : ∀ x : F, φ x = f x := fun x ↦ dite_eq_left x.property
  obtain ⟨U, g, -, -, hAU, hg, hgφ⟩ := exists_extension hN hF hA hAN (φ := φ) (by
    rw [continuousOn_iff_continuous_domRestrict]
    convert hf using 1
    exact funext hφ)
  obtain rfl : U = univ := univ_subset_iff.1 (hU ▸ iUnion_subset hAU)
  exact ⟨g, continuousOn_univ.1 hg, fun x ↦ (hgφ x.property).trans (hφ x)⟩

end TopologyByExample.OpenProblems.Resolved.CountableSum
