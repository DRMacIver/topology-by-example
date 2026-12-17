/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.CompactHausdorffBatch3Transfers
public import TopologyByExample.Theorems.CompactHausdorffCore
public import TopologyByExample.Theorems.ManyOriginsCardinality
public import TopologyByExample.Theorems.SparseTwin075
public import TopologyByExample.Theorems.TinyBundle037
public import TopologyByExample.Theorems.TinyBundle063

/-!
# `TopologyByExample.Theorems.TinyBundle067`

Antichain bundle of 2 small modules to reduce per-file Lean startup overhead.

This file was consolidated by Antigravity (Google's AI model) working under the
direction of David R. MacIver, who reviews it and is responsible for it.
-/

-- Source: TopologyByExample.Theorems.FewOrbitActions
section _Consolidated_001

/-!
# Finite orbit spaces with countably many homeomorphisms

In a crowded open set, each nonempty clopen piece contains two points of
the same orbit. Swapping such points in locally finite disjoint pieces
permits a diagonal argument against any enumeration of homeomorphisms.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

public section

namespace TopologyByExample.HomeoGroups

open Set Filter Topology Function OpenProblems.Solutions.ClopenTranslationSwap

variable {X : Type*} [TopologicalSpace X]

variable [T2Space X] [ZeroDimensionalSpace X] [FinitelyManyOrbitsSpace X]

private theorem move_in_open (U : Set X) (ho : IsOpen U) (hne : U.Nonempty)
    (hn : ∀ x ∈ U, ¬ IsOpen ({x} : Set X)) (g : X ≃ₜ X) :
    ∃ f : X ≃ₜ X, (∀ x, x ∉ U → f x = x) ∧ ∃ x ∈ U, f x ≠ g x := by
  obtain ⟨z, hz⟩ := hne
  obtain ⟨V, hV, hzV, sub⟩ := exists_isClopen_mem_of_isOpen ho hz
  have hf : ¬ Finite V := by
    intro h
    have hc := (Set.toFinite (V \ {z})).isClosed
    have he : V ∩ (V \ {z})ᶜ = {z} := by ext; simp; grind
    exact hn z hz (he ▸ hV.isOpen.inter hc.isOpen_compl)
  have := FinitelyManyOrbitsSpace.out (X := X)
  let q : V → Quotient (homeoOrbitSetoid X) := fun x ↦ Quotient.mk _ x.val
  have hi : ¬ Injective q := fun h ↦ hf (Finite.of_injective _ h)
  unfold Injective at hi
  push Not at hi
  obtain ⟨⟨x, hx⟩, ⟨y, hy⟩, heq, hne⟩ := hi
  have hyx : y ≠ x := fun h ↦ hne (Subtype.ext h.symm)
  obtain ⟨e, hxy⟩ := Quotient.exact heq
  change e x = y at hxy
  by_cases he : g x = x
  · obtain ⟨A, hA, hxA, hyA⟩ := exists_isClopen_mem_of_isOpen
      (isClosed_singleton (X := X) (x := y)).isOpen_compl (show x ∈ ({y} : Set X)ᶜ from hyx.symm)
    have hyA : y ∉ A := fun h ↦ hyA h rfl
    let B := V ∩ A ∩ e ⁻¹' (V ∩ Aᶜ)
    have hB : IsClopen B := (hV.inter hA).inter ((hV.inter hA.compl).preimage e.continuous)
    have hxB : x ∈ B := ⟨⟨hx, hxA⟩, show e x ∈ V ∩ Aᶜ by rw [hxy]; exact ⟨hy, hyA⟩⟩
    have dis : ∀ z ∈ B, e z ∉ B := fun _ hz hz' ↦ hz.2.2 hz'.1.2
    refine ⟨clopenSwap e B hB dis, ?_, x, sub hx, ?_⟩
    · intro z hz
      apply clopenSwap_apply_of_not_mem
      · exact fun h ↦ hz (sub h.1.1)
      · exact fun h ↦ hz (sub (e.apply_symm_apply z ▸ (show e (e.symm z) ∈ V from h.2.1)))
    · rw [clopenSwap_apply_of_mem _ _ _ _ hxB, hxy, he]
      exact hyx
  · exact ⟨Homeomorph.refl X, fun _ _ ↦ rfl, x, sub hx, Ne.symm he⟩

/-- Finitely many isolated points suffice when the space has only finitely many orbits. -/
theorem finite_of_few_isolated [CountableHomeomorphismGroup X]
    (hf : {x : X | IsOpen ({x} : Set X)}.Finite) : Finite X := by
  have := countableHomeo_finitelyManyOrbits_countable (X := X)
  by_contra hinf
  let W := {x : X | IsOpen ({x} : Set X)}ᶜ
  have hne : W.Nonempty := by
    by_contra he
    have hu : {x : X | IsOpen ({x} : Set X)} = univ :=
      eq_univ_of_forall fun x ↦ by_contra fun h ↦ he ⟨x, h⟩
    exact hinf (finite_univ_iff.mp (hu ▸ hf))
  obtain ⟨U, hd, hl, hu⟩ := exists_locally_finite_pieces W hf.isClosed.isOpen_compl
    hne (fun _ hx ↦ hx)
  have := CountableHomeomorphismGroup.out (X := X)
  obtain ⟨e, he⟩ := exists_surjective_nat (X ≃ₜ X)
  choose f hfix hdiff using fun n ↦ move_in_open (U n) (hu n).1 (hu n).2.1
    (fun _ hx ↦ (hu n).2.2 hx) (e n)
  obtain ⟨g, hg⟩ := exists_locally_finite_patch U hd hl f hfix
  obtain ⟨n, rfl⟩ := he g
  obtain ⟨x, hx, hne⟩ := hdiff n
  exact hne (hg n hx).symm

/-- A zero-dimensional Hausdorff space with finitely many orbits and countably many
homeomorphisms is finite. -/
theorem finite_of_zeroDimensional_fewOrbits
    [CountableHomeomorphismGroup X] : Finite X := by
  have := countableHomeo_finitelyManyOrbits_countable (X := X)
  exact finite_of_few_isolated finite_isolated_of_countable_countableHomeomorphismGroup

end TopologyByExample.HomeoGroups
end

end _Consolidated_001

-- Source: TopologyByExample.Theorems.WeightBounds
section _Consolidated_002

/-!
# Weight bounds from small underlying sets

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

public section

open Set Filter Topology TopologicalSpace Cardinal

namespace TopologyByExample

universe u

variable {X : Type u} [TopologicalSpace X]

/-- A countable space has at most continuum many subsets, so its weight is at most
the continuum. -/
theorem countable_weightAtMostContinuum [Countable X] : WeightAtMostContinuum X := by
  refine ⟨{U : Set X | IsOpen U}, isTopologicalBasis_of_isOpen_of_nhds
    (fun _ h ↦ h) (fun _ U hx ho ↦ ⟨U, ho, hx, Subset.rfl⟩), ?_⟩
  calc
    _ ≤ #(Set X) := mk_set_le _
    _ = 2 ^ #X := mk_set
    _ ≤ 2 ^ ℵ₀ := power_le_power_left two_ne_zero mk_le_aleph0
    _ = 𝔠 := two_power_aleph0

/-- The union of countable open neighbourhood bases is a basis. -/
theorem firstCountable_cardAtMostContinuum_weightAtMostContinuum [FirstCountableTopology X]
    (h : #X ≤ 𝔠) : WeightAtMostContinuum X := by
  choose U hU hb using fun x : X ↦ (nhds_basis_opens x).exists_antitone_subbasis
  let f : X × ULift.{u} ℕ → Set X := fun p ↦ U p.1 p.2.down
  refine ⟨range f, isTopologicalBasis_of_isOpen_of_nhds ?_ ?_, ?_⟩
  · rintro _ ⟨p, rfl⟩
    exact (hU p.1 p.2.down).2
  · intro x V hx ho
    obtain ⟨n, hn⟩ := (hb x).mem_iff.mp (ho.mem_nhds hx)
    exact ⟨U x n, ⟨(x, ⟨n⟩), rfl⟩, (hU x n).1, hn⟩
  · calc
      #(range f) ≤ #(X × ULift.{u} ℕ) := mk_range_le
      _ = #X * ℵ₀ := by simp [mk_prod]
      _ ≤ 𝔠 * 𝔠 := mul_le_mul' h aleph0_lt_continuum.le
      _ = 𝔠 := mul_eq_self aleph0_lt_continuum.le

omit [TopologicalSpace X] in
/-- Every space of cardinality $\aleph_1$ has cardinality at most the continuum. -/
theorem cardAtMostContinuum_of_aleph_one (h : #X = aleph 1) : #X ≤ 𝔠 :=
  h.trans_le aleph_one_le_continuum

open WithOrigins in
/-- Distinct origins need distinct basic sets inside their own sheets. -/
theorem ManyOriginsCardinality.not_weightAtMostContinuum :
    ¬ WeightAtMostContinuum (LineWithOrigins (Set ℝ)) := by
  rintro ⟨B, hB, hc⟩
  have h (i : Set ℝ) : ∃ b : B, (origin i : LineWithOrigins (Set ℝ)) ∈ b.val ∧
      b.val ⊆ range (chart i) := by
    obtain ⟨U, hu, h₁, h₂⟩ := hB.mem_nhds_iff.mp
      ((isOpen_range_chart (X := ℝ) (p := 0) i).mem_nhds (origin_mem_range_chart_iff.mpr rfl))
    exact ⟨⟨U, hu⟩, h₁, h₂⟩
  choose f hf hs using h
  have hinj : Function.Injective f := by
    intro i j hij
    exact origin_mem_range_chart_iff.mp (hs j (hij ▸ hf i))
  have hle := (mk_le_of_injective hinj).trans hc
  rw [mk_set, mk_real] at hle
  exact (cantor 𝔠).not_ge hle

/-- Pass to the one-point compactification to bound the weight of a locally compact
Hausdorff space by the continuum. -/
theorem weaklyLocallyCompact_t2_cardAtMostContinuum_weightAtMostContinuum
    [WeaklyLocallyCompactSpace X] [T2Space X] (h : #X ≤ 𝔠) : WeightAtMostContinuum X := by
  apply CompactHausdorff.onePoint_weightAtMostContinuum_iff_of_locallyCompact_t2.mp
  exact CompactHausdorff.compact_t2_cardinalityAtMostContinuum_weight
    (CompactHausdorff.onePoint_cardinalityAtMostContinuum_iff.mpr h)

end TopologyByExample
end

end _Consolidated_002
