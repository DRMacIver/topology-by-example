/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import Mathlib.Topology.InductiveDimension.Classes
public import TopologyByExample.Theorems.NyikosExtensions.Bases
public import TopologyByExample.Theorems.NyikosExtensions.Iteration

/-!
# Preserving regularity in a growing extension

A pair of open sets U ⊆ V in X is retained when every point of the extension
contains either V or the complement of U in its filter. The patch of U then
has closure in the patch of V. Retaining sufficiently many pairs preserves
regularity at arbitrary increasing unions. Retaining diagonal pairs instead
preserves a clopen basis.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public section

open Set Filter Topology TopologicalSpace Cardinal

namespace TopologyByExample.Nyikos

open OpenProblems

variable {X : Type} [TopologicalSpace X]

omit [TopologicalSpace X] in
private theorem small_square {B : Set (Set X)} (hc : #B < 𝔠) : #(B × B) < 𝔠 := by
  simp only [mk_prod, lift_id]
  exact (mul_le_of_le (le_max_left ℵ₀ (#B)) (le_max_right _ _) (le_max_right _ _)).trans_lt
    (max_lt aleph0_lt_continuum hc)

/-- A zero-dimensional space of weight below the continuum has a clopen
basis of size below the continuum. -/
theorem exists_small_clopen_basis [ZeroDimensionalSpace X] (h : topWeight X < 𝔠) :
    ∃ C : Set (Set X), IsTopologicalBasis C ∧ #C < 𝔠 ∧ ∀ U ∈ C, IsClopen U := by
  obtain ⟨B, hB, hc⟩ := exists_basis X
  let R := {p : B × B | ∃ U, IsClopen U ∧ p.1.val ⊆ U ∧ U ⊆ p.2.val}
  have he (p : R) : ∃ U, IsClopen U ∧ p.val.1.val ⊆ U ∧ U ⊆ p.val.2.val := p.property
  choose C hC using he
  refine ⟨range C, ?_, mk_range_le.trans_lt
    ((mk_le_of_injective (f := @Subtype.val _ (· ∈ R)) Subtype.val_injective).trans_lt
      (small_square (hc.trans_lt h))), ?_⟩
  · refine isTopologicalBasis_of_isOpen_of_nhds ?_ ?_
    · rintro _ ⟨p, rfl⟩
      exact (hC p).1.isOpen
    intro x V hx hv
    obtain ⟨W, hw, hxw, hwv⟩ := hB.exists_subset_of_mem_open hx hv
    obtain ⟨U, hu, hxu, huw⟩ := isTopologicalBasis_isClopen.exists_subset_of_mem_open
      hxw (hB.isOpen hw)
    obtain ⟨T, ht, hxt, htu⟩ := hB.exists_subset_of_mem_open hxu hu.isOpen
    let p : R := ⟨(⟨T, ht⟩, ⟨W, hw⟩), U, hu, htu, huw⟩
    exact ⟨_, mem_range_self p, (hC p).2.1 hxt, (hC p).2.2.trans hwv⟩
  · rintro _ ⟨p, rfl⟩
    exact (hC p).1

namespace Pairs

open Iteration Point

/-- A stage equipped with pairs of traces. -/
abbrev Data (X : Type) [TopologicalSpace X] := Stage (Point X) (Set X × Set X)

/-- The pair encloses the closure of its smaller patch at a given point. -/
def Safe (p : Point X) (m : Set X × Set X) : Prop :=
  m.2 ∈ p.F ∨ m.1ᶜ ∈ p.F

variable [FirstCountableTopology X] {z : Prop} {s : Data X}

/-- Regularity data. The parameter z requests a zero-dimensional extension. -/
structure Good (z : Prop) (s : Data X) : Prop where
  /-- Original points remain present. -/
  seed : range base ⊆ s.1
  /-- Both traces in a pair are open. -/
  opens : ∀ m ∈ s.2, IsOpen m.1 ∧ IsOpen m.2
  /-- Pairs are nested. -/
  sub : ∀ m ∈ s.2, m.1 ⊆ m.2
  /-- Diagonal pairs give clopen patches. -/
  diag : z → ∀ m ∈ s.2, m.1 = m.2
  /-- The pairs refine all neighbourhoods. -/
  refine : ∀ p ∈ s.1, ∀ U ∈ p.F, ∃ m ∈ s.2, m.1 ∈ p.F ∧ m.2 ⊆ U
  /-- Each pair is respected at every point. -/
  safe : ∀ p ∈ s.1, ∀ m ∈ s.2, Safe p m

/-- Arbitrary increasing unions preserve the pair conditions. -/
theorem stable : Stable (Good (X := X) z) := by
  intro ι _ hi f hm hf
  obtain ⟨i⟩ := hi
  refine ⟨(hf i).seed.trans (subset_iUnion (fun k ↦ (f k).1) i), ?_, ?_, ?_, ?_, ?_⟩
  · intro m h
    obtain ⟨j, hj⟩ := mem_iUnion.mp h
    exact (hf j).opens m hj
  · intro m h
    obtain ⟨j, hj⟩ := mem_iUnion.mp h
    exact (hf j).sub m hj
  · intro hz m h
    obtain ⟨j, hj⟩ := mem_iUnion.mp h
    exact (hf j).diag hz m hj
  · intro p h U hu
    obtain ⟨j, hj⟩ := mem_iUnion.mp h
    obtain ⟨m, hm, hp⟩ := (hf j).refine p hj U hu
    exact ⟨m, mem_iUnion.mpr ⟨j, hm⟩, hp⟩
  · intro p hp m h
    obtain ⟨j, hj⟩ := mem_iUnion.mp hp
    obtain ⟨k, hk⟩ := mem_iUnion.mp h
    exact (hf (max j k)).safe p ((hm (le_max_left _ _)).1 hj) m ((hm (le_max_right _ _)).2 hk)

/-- A closed shrinking of an arbitrary neighbourhood, open in the diagonal case. -/
theorem Good.shrink (hs : Good z s) (p : s.1) (W : Set s.1) (hw : W ∈ 𝓝 p) :
    ∃ V ∈ 𝓝 p, IsClosed V ∧ V ⊆ W ∧ (z → IsOpen V) := by
  obtain ⟨U, hu, hsub⟩ := (subtype_basis p).mem_iff.mp hw
  obtain ⟨m, hm, hpm, hmu⟩ := hs.refine _ p.property _ hu
  let V : Set s.1 := (Subtype.val ⁻¹' patch m.1ᶜ)ᶜ
  have hsmall : Subtype.val ⁻¹' patch m.1 ⊆ V :=
    fun q h ↦ Filter.compl_notMem (f := q.val.F) h
  have hlarge : V ⊆ Subtype.val ⁻¹' patch m.2 :=
    fun q h ↦ (hs.safe _ q.property m hm).resolve_right h
  refine ⟨V, (subtype_basis p).mem_iff.mpr ⟨m.1, hpm, hsmall⟩,
    ((isOpen_patch _).preimage continuous_subtypeVal).isClosed_compl,
    hlarge.trans ((preimage_mono (patch_mono hmu)).trans hsub), ?_⟩
  intro hz
  rw [← hs.diag hz m hm] at hlarge
  rw [Subset.antisymm hlarge hsmall]
  exact (isOpen_patch _).preimage continuous_subtypeVal

/-- The shrinking property makes each intermediate space regular. -/
theorem Good.regularSpace (hs : Good z s) : RegularSpace s.1 := by
  refine RegularSpace.of_exists_mem_nhds_isClosed_subset fun p W hw ↦ ?_
  obtain ⟨V, hv, hc, hsub, -⟩ := hs.shrink p W hw
  exact ⟨V, hv, hc, hsub⟩

/-- Diagonal pairs make each intermediate space zero-dimensional. -/
theorem Good.zeroDimensionalSpace (hs : Good z s) (hz : z) : ZeroDimensionalSpace s.1 := by
  rw [zeroDimensionalSpace_iff_isTopologicalBasis_isClopen]
  refine isTopologicalBasis_of_isOpen_of_nhds (fun _ h ↦ h.isOpen) fun p W hp hw ↦ ?_
  obtain ⟨V, hv, hc, hsub, ho⟩ := hs.shrink p W (hw.mem_nhds hp)
  exact ⟨V, ⟨hc, ho hz⟩, mem_of_mem_nhds hv, hsub⟩

/-- At most continuum many pairs suffice to bound the cardinality by the continuum. -/
theorem Good.size (hs : Good z s) (hc : #s.2 ≤ 𝔠) : #s.1 ≤ 𝔠 := by
  apply mk_le_continuum
  refine (Point.weight_le (fun m : s.2 ↦ m.val.1) ?_).trans hc
  intro p hp U hu
  obtain ⟨m, hm, hv, ht⟩ := hs.refine p hp U hu
  exact ⟨⟨m, hm⟩, hv, (hs.sub m hm).trans ht⟩

/-- Choose the initial family from a basis of the original space. -/
theorem initial [T3Space X] (h : topWeight X < 𝔠) (hz : z → ZeroDimensionalSpace X) :
    ∃ s : Data X, Good z s ∧ #s.2 < 𝔠 := by
  have hb : ∃ B : Set (Set X), IsTopologicalBasis B ∧ #B < 𝔠 ∧
      (z → ∀ V ∈ B, IsClopen V) := by
    by_cases hn : z
    · have := hz hn
      obtain ⟨B, hB, hc, hcl⟩ := exists_small_clopen_basis h
      exact ⟨B, hB, hc, fun _ ↦ hcl⟩
    obtain ⟨B, hB, hc⟩ := exists_basis X
    exact ⟨B, hB, hc.trans_lt h, fun h ↦ (hn h).elim⟩
  obtain ⟨B, hB, hc, hcl⟩ := hb
  let P := {m : Set X × Set X | m.1 ∈ B ∧ m.2 ∈ B ∧ closure m.1 ⊆ m.2 ∧ (z → m.1 = m.2)}
  have hp : #P < 𝔠 := by
    let f (m : P) : B × B := (⟨m.val.1, m.property.1⟩, ⟨m.val.2, m.property.2.1⟩)
    have hi : Function.Injective f := fun _ _ he ↦ Subtype.ext
      (Prod.ext (congrArg (fun t : B × B ↦ t.1.val) he) (congrArg (fun t : B × B ↦ t.2.val) he))
    exact (mk_le_of_injective hi).trans_lt (small_square hc)
  refine ⟨(range base, P), ⟨Subset.rfl, fun _ hm ↦ ⟨hB.isOpen hm.1, hB.isOpen hm.2.1⟩,
    fun _ hm ↦ subset_closure.trans hm.2.2.1, fun z _ hm ↦ hm.2.2.2 z, ?_, ?_⟩, hp⟩
  · rintro _ ⟨x, rfl⟩ U hu
    obtain ⟨V, hv, hx, hs⟩ := hB.mem_nhds_iff.mp (show U ∈ 𝓝 x from hu)
    by_cases hn : z
    · exact ⟨(V, V), ⟨hv, hv, (hcl hn V hv).isClosed.closure_eq.subset, fun _ ↦ rfl⟩,
        (hB.isOpen hv).mem_nhds hx, hs⟩
    obtain ⟨W, hw, hxw, hsub⟩ := hB.exists_closure_subset ((hB.isOpen hv).mem_nhds hx)
    exact ⟨(W, V), ⟨hw, hv, hsub, fun h ↦ (hn h).elim⟩, (hB.isOpen hw).mem_nhds hxw, hs⟩
  · rintro _ ⟨x, rfl⟩ m hm
    by_cases hx : x ∈ closure m.1
    · exact Or.inl ((hB.isOpen hm.2.1).mem_nhds (hm.2.2.1 hx))
    exact Or.inr (mem_of_superset (isClosed_closure.isOpen_compl.mem_nhds hx)
      (compl_subset_compl.mpr subset_closure))

end Pairs

end TopologyByExample.Nyikos
