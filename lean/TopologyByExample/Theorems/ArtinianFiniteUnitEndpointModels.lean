/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.ArtinianFiniteUnitEndpoints
public import TopologyByExample.Theorems.ArtinianMarkedBoundedSize
import TopologyByExample.Theorems.ArtinianMarkedMore

/-!
# Indiscrete fibres retaining one closed point

A finite or cofinite set of enlarged fibres allows a choice of
group cardinality for finite fibre sizes. For infinite fibre sizes
we vary the fibres over isolated points to prescribe local injective
path connectedness.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

public section

open Set Topology TopologicalSpace Function
open Cardinal hiding univ

namespace TopologyByExample.MarkedFibres.InfiniteBase

universe u

variable {X : Type u} [TopologicalSpace X] [ArtinianSpace X] [T0Space X]
  [Infinite X] [PreconnectedSpace X] [HasClosedPoint X]

/-- One retained closed point and an infinite fibre. Varying the sizes
on isolated points prescribes local injective path connectedness. -/
theorem endpoint_large (he : HasGenericPoint X ∨ HasFocalPoint X)
    (A L : Prop) {κ : Cardinal.{u}} (hk : ℵ₀ ≤ κ) (hl : L → ¬A ∧ 𝔠 ≤ κ) :
    ∃ (Y : Type u) (_ : TopologicalSpace Y), Large X Y κ ∧ EndpointTests X Y A ∧
      (LocallyInjectivelyPathConnectedSpace Y ↔ L) ∧
      (∀ y : Y, ∃ e : Y ≃ₜ Y, e y = y ∧ e ≠ Homeomorph.refl Y) := by
  obtain ⟨d, hd⟩ := HasClosedPoint.exists_isClosed (X := X)
  obtain ⟨u, v, hu, hu', hv, hv', hn⟩ := two_middle (X := X)
  let S (x : X) := x = d ∨ (A ∧ IsOpen ({x} : Set X))
  let T (x : X) := ¬L ∧ IsOpen ({x} : Set X)
  have h₂ : (2 : Cardinal.{u}) < ℵ₀ := ofNat_lt_aleph0
  obtain ⟨Y, t, p, m, h, hs, hsmall, hlarge, hb⟩ := three_sizes S T (h₂.trans_le hk)
  have u' : ¬S u := not_or.mpr ⟨fun e ↦ hu' (e ▸ hd), fun a ↦ hu a.2⟩
  have v' : ¬S v := not_or.mpr ⟨fun e ↦ hv' (e ▸ hd), fun a ↦ hv a.2⟩
  have ho (x) (hx : IsOpen ({x} : Set X)) : m x = 1 ↔ A := by
    have hx' : x ≠ d := fun e ↦ no_clopen x ⟨e ▸ hd, hx⟩
    simp [hs, S, hx, hx']
  have hc (x) (hx : IsClosed ({x} : Set X)) : m x = 1 ↔ x = d := by
    have hx' : ¬IsOpen ({x} : Set X) := fun h ↦ no_clopen x ⟨hx, h⟩
    simp [hs, S, hx']
  refine ⟨Y, t, large h hk hb (hlarge u u' fun a ↦ hu a.2),
    endpoint_tests h he hd hc ho, ?_, two_nontrivial h (mt (hs u).mp u') (mt (hs v).mp v') hn⟩
  rw [h.local_paths_iff]
  constructor
  · intro hy
    by_contra hL
    obtain ⟨a, ha, -⟩ := isolated d
    have ham := (hsmall a (Or.inr ⟨hL, ha⟩)).trans_lt (h₂.trans aleph0_lt_continuum)
    exact no_clopen a ⟨(hy a ha ham).1, ha⟩
  intro hL x hx hlt
  have hne := mt ((ho x hx).mp ∘ (hs x).mpr) (hl hL).1
  have heq := hlarge x hne (fun ht ↦ ht.1 hL)
  exact (hlt.not_ge ((hl hL).2.trans_eq heq.symm)).elim

/-- One retained closed point and uniformly bounded fibres.
Choose whether finitely or cofinitely many fibres are enlarged. -/
theorem endpoint_finite [FiniteHomeomorphismGroup X]
    (he : HasGenericPoint X ∨ HasFocalPoint X) (A F : Prop) {n : ℕ} (hn : 2 ≤ n) :
    ∃ (Y : Type u) (_ : TopologicalSpace Y), (F → Sparse X Y n) ∧
      (¬F → Bounded X Y n) ∧ EndpointTests X Y A ∧
      (∀ y : Y, ∃ e : Y ≃ₜ Y, e y = y ∧ e ≠ Homeomorph.refl Y) := by
  obtain ⟨d, hd⟩ := HasClosedPoint.exists_isClosed (X := X)
  obtain ⟨u, v, hu, hu', hv, hv', huv⟩ := two_middle (X := X)
  let S (x : X) := x = d ∨ (A ∧ IsOpen ({x} : Set X)) ∨
    (F ∧ ¬IsOpen ({x} : Set X) ∧ ¬IsClosed ({x} : Set X) ∧ x ≠ u ∧ x ≠ v)
  have h₂ : (2 : Cardinal.{u}) ≤ n := by exact_mod_cast hn
  obtain ⟨Y, t, p, m, h, hs, hr, -⟩ := with_marks S (Cardinal.one_lt_two.trans_le h₂)
  have hu' : m u ≠ 1 := by
    have hne : u ≠ d := fun e ↦ hu' (e ▸ hd)
    simp [hs, S, hne, hu]
  have hv' : m v ≠ 1 := by
    have hne : v ≠ d := fun e ↦ hv' (e ▸ hd)
    simp [hs, S, hne, hv]
  have ho (x) (hx : IsOpen ({x} : Set X)) : m x = 1 ↔ A := by
    have hx' : x ≠ d := fun e ↦ no_clopen x ⟨e ▸ hd, hx⟩
    simp [hs, S, hx, hx']
  have hc (x) (hx : IsClosed ({x} : Set X)) : m x = 1 ↔ x = d := by
    have hx' : ¬IsOpen ({x} : Set X) := fun h ↦ no_clopen x ⟨hx, h⟩
    simp [hs, S, hx, hx']
  refine ⟨Y, t, fun hf ↦ sparse h hn hr ?_ hu', fun hf ↦ bounded h hn hr ?_,
    endpoint_tests h he hd hc ho, two_nontrivial h hu' hv' huv⟩
  · apply (((finite_ends X).insert v).insert u).subset
    intro x hx
    by_contra h'
    have hv := mt (fun a ↦ Or.inr a) h'
    have he := mt (fun a ↦ Or.inr a) hv
    exact hx ((hs x).mpr (Or.inr (Or.inr ⟨hf, fun h ↦ he (Or.inl h),
      fun h ↦ he (Or.inr h), fun h ↦ h' (Or.inl h), fun h ↦ hv (Or.inl h)⟩)))
  apply (finite_ends X).subset
  intro x hx
  rcases (hs x).mp hx with rfl | ⟨-, ha⟩ | ⟨h, -⟩
  · exact Or.inr hd
  · exact Or.inl ha
  exact (hf h).elim

end TopologyByExample.MarkedFibres.InfiniteBase
