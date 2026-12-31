/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.CpFan
public import Mathlib.Topology.Algebra.Group.CompactOpen
import all TopologyByExample.Theorems.CoverGames

/-!
# Strong fan tightness for compact-open maps to a finite discrete space

Equality on a compact set gives a neighbourhood basis. A sequence of
families of maps approximating a common map therefore gives a sequence
of k-covers by open agreement sets.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

@[expose] public noncomputable section

open Set Filter Function Topology

namespace TopologyByExample.Alpha.CompactDual

open TopologicalSpace

open CoverGames

variable {X Y : Type*} [TopologicalSpace X] [TopologicalSpace Y]

theorem agree_basis {f : C(X, Y)} {U : Set C(X, Y)} (h : U ∈ 𝓝 f) :
    ∃ K : Set X, IsCompact K ∧ ∀ g : C(X, Y), EqOn g f K → g ∈ U := by
  obtain ⟨S,hs,hc,hu⟩ := ContinuousMap.mem_nhds_iff.mp h
  refine ⟨⋃ p ∈ S, p.1, hs.isCompact_biUnion (fun p hp ↦ (hc p.1 p.2 hp).1),?_⟩
  intro g he
  apply hu
  intro K V hv x hx
  rw [he (mem_iUnion₂.mpr ⟨(K,V),hv,hx⟩)]
  exact (hc K V hv).2.2 hx

variable [Finite Y] [DiscreteTopology Y]

theorem agree_open (f : C(X, Y)) {K : Set X} (hk : IsCompact K) :
    IsOpen {g : C(X, Y) | EqOn g f K} := by
  have he : {g : C(X, Y) | EqOn g f K} =
      ⋂ b : Y, {g : C(X, Y) | MapsTo g (K ∩ f ⁻¹' {b}) {b}} := by
    ext g
    simp only [mem_iInter,mem_ofPred_eq]
    constructor
    · intro h b x hx
      rw [h hx.1]
      exact hx.2
    · intro h x hx
      exact h (f x) ⟨hx,rfl⟩
  rw [he]
  exact isOpen_iInter_of_finite fun b ↦ ContinuousMap.isOpen_setOfPred_mapsTo
    (hk.inter_right (isClosed_singleton.preimage f.continuous)) (isOpen_discrete _)

/-- Agreement with a given map on a compact set is a clopen condition. -/
theorem agree_clopen (f : C(X, Y)) {K : Set X} (hk : IsCompact K) :
    IsClopen {g : C(X, Y) | EqOn g f K} := by
  have he : {g : C(X, Y) | EqOn g f K} =
      ⋂ x ∈ K, {g : C(X, Y) | g x = f x} := by
    ext g
    exact ⟨fun hg ↦ mem_iInter₂.mpr fun _ hx ↦ hg hx,fun hg _ hx ↦ mem_iInter₂.mp hg _ hx⟩
  refine ⟨?_,agree_open f hk⟩
  rw [he]
  exact isClosed_iInter fun x ↦ isClosed_iInter fun _ ↦
    isClosed_eq (continuous_eval_const x) continuous_const

theorem zero : ZeroDimensionalSpace C(X, Y) := by
  refine zeroDimensionalSpace_iff_isTopologicalBasis_isClopen.mpr
    (isTopologicalBasis_of_isOpen_of_nhds (fun _ h ↦ h.2) fun f U hf hu ↦ ?_)
  obtain ⟨K,hk,h⟩ := agree_basis (hu.mem_nhds hf)
  exact ⟨_,agree_clopen f hk,fun _ _ ↦ rfl,fun g hg ↦ h g hg⟩

/-- The space of maps is zero-dimensional, and at each map the sets of
agreement on compact sets form a clopen neighbourhood base. -/
theorem agreement_base : ZeroDimensionalSpace C(X, Y) ∧ ∀ f : C(X, Y),
    (∀ K : Set X, IsCompact K → IsClopen {g : C(X, Y) | EqOn g f K}) ∧
      (𝓝 f).HasBasis (fun K : Set X ↦ IsCompact K) fun K ↦ {g : C(X, Y) | EqOn g f K} := by
  refine ⟨zero,fun f ↦ ⟨fun _ hk ↦ agree_clopen f hk,hasBasis_iff.mpr fun U ↦ ⟨fun h ↦ ?_,?_⟩⟩⟩
  · obtain ⟨K,hk,hs⟩ := agree_basis h
    exact ⟨K,hk,fun g hg ↦ hs g hg⟩
  · rintro ⟨K,hk,hs⟩
    exact mem_of_superset ((agree_open f hk).mem_nhds fun _ _ ↦ rfl) hs

/-- Every compact-open space of maps from a k-Rothberger space to a
finite discrete space has countable strong fan tightness. -/
theorem fan (h : Wins .compact .one .sequence X) : FanTightness .one C(X, Y) := by
  classical
  constructor
  intro f S hs
  have ne (n) : (S n).Nonempty := (nonempty_of_mem (hs n)).of_closure
  by_cases he : ∃ n, f ∈ S n
  · obtain ⟨n,hn⟩ := he
    choose g hg using ne
    let B (i : ℕ) : Set C(X, Y) := if i = n then {f} else {g i}
    refine ⟨B,?_,?_,subset_closure (mem_iUnion.mpr ⟨n,by simp [B]⟩)⟩
    · intro i
      by_cases hi : i = n
      · subst i
        simpa [B] using hn
      · simpa [B,hi] using hg i
    · intro i
      unfold B
      split <;> exact Size.allows_singleton _ _
  let A (g : C(X, Y)) := {x | g x = f x}
  let V (n : ℕ) := A '' S n
  have hv (n) : Legal .compact (V n) := by
    refine ⟨(ne n).image _,?_,?_,?_⟩
    · rintro _ ⟨g,_,rfl⟩
      exact (isOpen_discrete {p : Y × Y | p.1 = p.2}).preimage
        (g.continuous.prodMk f.continuous)
    · rintro _ ⟨g,hg,hgf⟩
      have : g = f := ContinuousMap.ext fun x ↦
        (show x ∈ A g by rw [hgf]; exact mem_univ _)
      exact he ⟨n,this ▸ hg⟩
    · intro K hk
      obtain ⟨g,hg,hgS⟩ := mem_closure_iff.mp (hs n) _ (agree_open f hk) (fun _ _ ↦ rfl)
      exact ⟨A g,mem_image_of_mem A hgS,fun _ hn ↦ hg hn⟩
  obtain ⟨F,_,hw⟩ := h.out
  obtain ⟨hp,hcov⟩ := hw V hv
  have hchoose (n) : ∃ g ∈ S n, F V n = {A g} := by
    obtain ⟨U,hu⟩ := (hp n).2
    obtain ⟨g,hg,rfl⟩ := (hp n).1 (show U ∈ F V n by rw [hu]; exact mem_singleton _)
    exact ⟨g,hg,hu⟩
  choose g hg hm using hchoose
  refine ⟨fun n ↦ {g n},fun n ↦ singleton_subset_iff.mpr (hg n),
    fun _ ↦ Size.allows_singleton _ _,mem_closure_iff_nhds.mpr fun U hu ↦ ?_⟩
  obtain ⟨K,hk,hs⟩ := agree_basis hu
  obtain ⟨W,hw,hw'⟩ := hcov K hk
  obtain ⟨i,hi⟩ := mem_iUnion.mp hw
  rw [hm,mem_singleton_iff] at hi
  subst W
  exact ⟨g i,hs _ (fun _ hn ↦ hw' hn),mem_iUnion.mpr ⟨i,rfl⟩⟩

end TopologyByExample.Alpha.CompactDual
