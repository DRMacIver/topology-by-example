/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.CanjarIteration.Bounding
public import TopologyByExample.Forcing.RandomTreeIteration.Labels
public import TopologyByExample.Forcing.RandomTreeIteration.Runs
import TopologyByExample.Forcing.MixedIteration.Basic

/-!
# Unbounded families with labels

Let `Z` be a set of labels and let `F` be a set of finite sets which give the neighbourhoods of the
labels. A subset `D` of `ω × (ω × F)` codes a family of relations on `ω`: the pair `(n, v)` is in
the relation at the label `y` if `(n, (v, O)) ∈ D` for some `O ∈ F` disjoint from `y`. A family of
functions is unbounded with labels if for each code in the model one member of the family is
infinitely often above the relation at `y`, for all labels `y` at which the relation is total.

For an increasing family of length `ω₁` this is equivalent to a property of the subsets of
`ω₁ × Z`, which is known to be preserved by several classes of posets.

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver.
-/

public section

universe u

namespace TopologyByExample.Forcing.CanjarQSet

open TransitiveModel CanjarIteration

/-- The pair `(n, v)` is in the relation coded by `D` at the label `y`. -/
@[expose] def At (F D y n v : ZFSet.{u}) : Prop :=
  ∃ O ∈ F, (∀ k ∈ O, k ∉ y) ∧ ZFSet.pair n (ZFSet.pair v O) ∈ D

/-- The section of `B` at `ρ` meets the relation `P` infinitely often. -/
@[expose] def Hits (B ρ : ZFSet.{u}) (P : ZFSet.{u} → ZFSet.{u} → Prop) : Prop :=
  ∀ m ∈ ZFSet.omega.{u}, ∃ n ∈ ZFSet.omega.{u}, m ⊆ n ∧ ∃ v ∈ ZFSet.omega.{u},
    P n v ∧ ZFSet.pair ρ (ZFSet.pair n v) ∈ B

/-- For every code in the model, one section of `B` meets infinitely often all the relations
given by labels for which the relation is total. -/
@[expose] def LabelledUnbounded (N : Set ZFSet.{u}) (O B Z F : ZFSet.{u}) : Prop :=
  ∀ D ∈ N, ∃ ρ ∈ O, ∀ y ∈ Z, (∀ n ∈ ZFSet.omega.{u}, ∃ v ∈ ZFSet.omega.{u}, At F D y n v) →
    Hits B ρ (At F D y)

variable {N : Set ZFSet.{u}} [TransitiveModel N] {O B Z F : ZFSet.{u}}

/-- Larger sections meet the same relations. -/
theorem Hits.up {ξ η : ZFSet.{u}} {P : ZFSet.{u} → ZFSet.{u} → Prop} (hB : Increasing O B)
    (hξ : ξ ∈ O) (hη : η ∈ O) (hlt : ξ ∈ η) (h : Hits B ξ P) : Hits B η P := by
  intro m hm
  obtain ⟨k, hk, hkB⟩ := hB ξ hξ η hη hlt
  obtain ⟨a, rfl⟩ := mem_omega_iff.mp hm
  obtain ⟨b, rfl⟩ := mem_omega_iff.mp hk
  obtain ⟨n, hn, hmn, v, hv, hP, h⟩ := h _ (zfNat_mem_omega (max a b))
  exact ⟨n, hn, (zfNat_subset_iff.mpr (le_max_left a b)).trans hmn, v, hv, hP,
    hkB n hn ((zfNat_subset_iff.mpr (le_max_right a b)).trans hmn) v h⟩

/-- An unbounded family catches the rows, with labels. -/
theorem LabelledUnbounded.catches {N₀ : Set ZFSet.{u}} [TransitiveModel N₀]
    (h : LabelledUnbounded N O B Z F) (hinc : Increasing O B) (hO : O ∈ N) (hZ : Z ∈ N)
    (hF : F ∈ N) (h0 : ∅ ∈ F) (hB : B ∈ N) {k : ZFSet.{u}} (hk : k ∈ ZFSet.omega) :
    CatchesLabelled O Z F B (starts N₀ k) N := by
  intro Y hY hYs hu
  by_contra hno
  have hω : ZFSet.omega.{u} ∈ N := omega_mem
  have hω₀ : ZFSet.omega.{u} ∈ N₀ := omega_mem
  have hkN := trans hω hk
  let D := ZFSet.sep (fun p ↦ ∃ n ∈ ZFSet.omega.{u}, ∃ v ∈ ZFSet.omega.{u}, ∃ U ∈ F,
    p = ZFSet.pair n (ZFSet.pair v U) ∧ (k ⊆ n → ∀ ξ ∈ O, ∀ y ∈ Z, ZFSet.pair ξ y ∈ Y →
      (∀ i ∈ U, i ∉ y) → ZFSet.pair ξ (ZFSet.pair n v) ∉ B))
        (ZFSet.prod ZFSet.omega (ZFSet.prod ZFSet.omega F))
  have hD : D ∈ N := by
    refine sep_mem' (prod_mem hω (prod_mem hω hF)) ?_
    definable_terms
  obtain ⟨ρ, hρ, hD'⟩ := h D hD
  obtain ⟨η, y, hηy, hρη⟩ := hu ρ hρ
  obtain ⟨hη, hy⟩ := ZFSet.pair_mem_prod.mp (hYs hηy)
  suffices ht : ∀ n ∈ ZFSet.omega.{u}, ∃ v ∈ ZFSet.omega.{u}, At F D y n v by
    obtain ⟨n, hn, hkn, v, hv, ⟨U, hU, hUy, hUD⟩, hB'⟩ := (hD' y hy ht).up hinc hρ hη hρη k hk
    obtain ⟨-, n', -, v', -, U', -, he, h⟩ := ZFSet.mem_sep.mp hUD
    obtain ⟨h1, he⟩ := ZFSet.pair_inj.mp he
    obtain ⟨h2, h3⟩ := ZFSet.pair_inj.mp he
    subst h1 h2 h3
    exact h hkn η hη y hy hηy hUy hB'
  intro n hn
  by_cases hkn : k ⊆ n
  swap
  · exact ⟨∅, ZFSet.omega_zero, ∅, h0, fun _ h ↦ (ZFSet.notMem_empty _ h).elim,
      ZFSet.mem_sep.mpr ⟨ZFSet.pair_mem_prod.mpr ⟨hn, ZFSet.pair_mem_prod.mpr
        ⟨ZFSet.omega_zero, h0⟩⟩, n, hn, ∅, ZFSet.omega_zero, ∅, h0, rfl, fun h ↦ (hkn h).elim⟩⟩
  by_contra! hnt
  refine hno ⟨η, y, hηy, ZFSet.prod {n} ZFSet.omega, ZFSet.mem_sep.mpr
    ⟨(mem_powersetIn (prod_mem hω₀ hω₀)).mpr ⟨prod_mem (singleton_mem (trans hω₀ hn)) hω₀,
      fun z hz ↦ ?_⟩, n, hn, hkn, fun m hm ↦
        ZFSet.pair_mem_prod.mpr ⟨ZFSet.mem_singleton.mpr rfl, hm⟩, fun z hz ↦ ?_⟩,
          fun U hU ha z hz ↦ ?_⟩
  all_goals obtain ⟨n', hn', m, hm, rfl⟩ := ZFSet.mem_prod.mp hz
  all_goals obtain rfl := ZFSet.mem_singleton.mp hn'
  · exact ZFSet.pair_mem_prod.mpr ⟨hn, hm⟩
  · exact ⟨m, hm, rfl⟩
  · by_contra! hc
    exact hnt m hm ⟨U, hU, ha, ZFSet.mem_sep.mpr ⟨ZFSet.pair_mem_prod.mpr ⟨hn,
      ZFSet.pair_mem_prod.mpr ⟨hm, hU⟩⟩, _, hn, m, hm, U, hU, rfl, fun _ ξ _ y' _ h1 h2 h3 ↦
        hc ξ y' h1 h3 h2⟩⟩

/-- A family that catches the rows is unbounded with labels. -/
theorem LabelledUnbounded.of_catches {N₀ : Set ZFSet.{u}} [TransitiveModel N₀]
    (hZ : Z ∈ N) (hF : F ∈ N) (hB : B ∈ N)
    (h : ∀ k ∈ ZFSet.omega.{u}, CatchesLabelled (aleph1In N) Z F B (starts N₀ k) N) :
    LabelledUnbounded N (aleph1In N) B Z F := by
  intro D hD
  by_contra! hno
  have hω : ZFSet.omega.{u} ∈ N := omega_mem
  have h1 := aleph1In_mem (M := N)
  have hR : Definable2 N (fun k ξ ↦ ∃ y ∈ Z,
      (∀ n ∈ ZFSet.omega.{u}, ∃ v ∈ ZFSet.omega.{u}, At F D y n v) ∧
      ∀ n ∈ ZFSet.omega.{u}, k ⊆ n → ∀ v ∈ ZFSet.omega.{u}, At F D y n v →
        ZFSet.pair ξ (ZFSet.pair n v) ∉ B) := by
    unfold Definable2 At
    definable_terms
  obtain ⟨k, hk, hu⟩ := exists_unbounded_piece hω isCountableIn_omega h1 hR
    (fun β hβ ↦ ⟨insert β β, isLimitOrdinal_aleph1In.2.2 β hβ, ZFSet.mem_insert _ _⟩) (fun _ h ↦ h)
    fun ξ hξ ↦ by
      obtain ⟨y, hy, ht, hh⟩ := hno ξ hξ
      unfold Hits at hh
      push Not at hh
      obtain ⟨k, hk, hh⟩ := hh
      exact ⟨k, hk, y, hy, ht, fun n hn hkn v hv ha ↦ hh n hn hkn v hv ha⟩
  have hkN := trans hω hk
  let Y := ZFSet.pairSep (fun ξ y ↦
      (∀ n ∈ ZFSet.omega.{u}, ∃ v ∈ ZFSet.omega.{u}, At F D y n v) ∧
      ∀ n ∈ ZFSet.omega.{u}, k ⊆ n → ∀ v ∈ ZFSet.omega.{u}, At F D y n v →
        ZFSet.pair ξ (ZFSet.pair n v) ∉ B) (aleph1In N) Z
  have hY : Y ∈ N := pairSep_mem (by
    unfold Definable2 At
    definable_terms) h1 hZ
  obtain ⟨η, y, hηy, e, he, hc⟩ := h k hk Y hY (fun z hz ↦ by
    obtain ⟨ξ, hξ, y, hy, rfl, -⟩ := ZFSet.mem_pairSep.mp hz
    exact ZFSet.pair_mem_prod.mpr ⟨hξ, hy⟩) fun β hβ ↦ by
      obtain ⟨ξ, hξ, ⟨y, hy, h⟩, hβξ⟩ := hu β hβ
      exact ⟨ξ, y, Filling.pair_mem_pairSep.mpr ⟨hξ, hy, h⟩, hβξ⟩
  obtain ⟨n, hn, hkn, h2, -⟩ := (ZFSet.mem_sep.mp he).2
  obtain ⟨-, -, ht, -⟩ := Filling.pair_mem_pairSep.mp hηy
  obtain ⟨v, hv, U, hU, hUy, hUD⟩ := ht n hn
  obtain ⟨ξ, y', h3, h4, h5⟩ := hc U hU hUy _ (h2 v hv)
  exact (Filling.pair_mem_pairSep.mp h3).2.2.2 n hn hkn v hv ⟨U, hU, h5, hUD⟩ h4

/-- Keeping the empty label suffices for ordinary unboundedness. -/
theorem LabelledUnbounded.unbounded {N : Set ZFSet.{u}} [TransitiveModel N]
    {O B Z F : ZFSet.{u}} (h : LabelledUnbounded N O B Z F)
    (hZ : ∅ ∈ Z) (hF : ∅ ∈ F) : Unbounded N O B := by
  intro D hD htot
  have hw : ZFSet.omega.{u} ∈ N := omega_mem
  have hF0 : ({∅} : ZFSet.{u}) ∈ N := singleton_mem (empty_mem _)
  have hD' : ZFSet.sep (fun x ↦ ∃ n ∈ ZFSet.omega.{u}, ∃ v ∈ ZFSet.omega.{u},
      x = ZFSet.pair n (ZFSet.pair v ∅) ∧ ZFSet.pair n v ∈ D)
        (ZFSet.prod ZFSet.omega (ZFSet.prod ZFSet.omega {∅})) ∈ N := by
    have h0 := empty_mem N
    refine sep_mem' (prod_mem hw (prod_mem hw hF0)) ?_
    definable_terms
  obtain ⟨ρ, hρ, h⟩ := h _ hD'
  refine ⟨ρ, hρ, fun m hm ↦ ?_⟩
  obtain ⟨n, hn, hmn, v, hv, ⟨U, -, -, hU⟩, hB⟩ := h ∅ hZ (fun n hn ↦ by
    obtain ⟨v, hv, h⟩ := htot n hn
    exact ⟨v, hv, ∅, hF, fun _ h ↦ (ZFSet.notMem_empty _ h).elim,
      ZFSet.mem_sep.mpr ⟨ZFSet.pair_mem_prod.mpr ⟨hn, ZFSet.pair_mem_prod.mpr
        ⟨hv, ZFSet.mem_singleton.mpr rfl⟩⟩, n, hn, v, hv, rfl, h⟩⟩) m hm
  obtain ⟨-, n', -, v', -, he, h⟩ := ZFSet.mem_sep.mp hU
  obtain ⟨h2, he⟩ := ZFSet.pair_inj.mp he
  obtain ⟨h3, -⟩ := ZFSet.pair_inj.mp he
  subst h2 h3
  exact ⟨n, hn, hmn, v, hv, h, hB⟩

end TopologyByExample.Forcing.CanjarQSet
