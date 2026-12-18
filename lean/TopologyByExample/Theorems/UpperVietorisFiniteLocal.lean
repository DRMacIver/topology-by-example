/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.UpperVietorisFiniteCompact

/-!
# Local obstructions in the nonempty finite upper hyperspace

Over a T₁ space, a compact neighbourhood containing a box forces its
underlying open set to be finite. The boxes missing individual points
of an infinite set cover the hyperspace but no finite subfamily covers
the whole box on that set.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public section

open Set Topology TopologicalSpace

namespace TopologyByExample.FiniteUpper

variable {X : Type*} [TopologicalSpace X]

omit [TopologicalSpace X] in
/-- The hyperspace is finite precisely when the underlying set is finite. -/
theorem finite_iff : Finite (FiniteUpper X) ↔ Finite X :=
  ⟨fun _ ↦ Finite.of_injective one fun _ _ he ↦ by simpa [one] using congrArg val he,
    fun _ ↦ Finite.of_injective (fun A : FiniteUpper X ↦ (A.val : Set X)) fun _ _ h ↦
      FiniteUpper.ext (Finset.coe_injective h)⟩

/-- Isolated original points correspond to isolated singleton sets. -/
theorem isolated_iff : HasIsolatedPoint (FiniteUpper X) ↔ HasIsolatedPoint X := by
  constructor
  · rintro ⟨A, ho⟩
    obtain ⟨U, hu, ha, hs⟩ := ho A rfl
    obtain ⟨x, hx⟩ := A.nonempty
    have he : U = {x} := by
      refine Subset.antisymm (fun y hy ↦ ?_) (singleton_subset_iff.mpr (ha hx))
      have hy' : one y = A := hs (one_mem.mpr hy)
      have hx' : one x = A := hs (one_mem.mpr (ha hx))
      simpa [one] using congrArg val (hy'.trans hx'.symm)
    exact ⟨x, he ▸ hu⟩
  rintro ⟨x, ho⟩
  refine ⟨one x, ?_⟩
  have he : box {x} = {one x} := by
    refine Subset.antisymm (fun A ha ↦ ?_) (singleton_subset_iff.mpr (one_mem.mpr rfl))
    obtain ⟨y, hy⟩ := A.nonempty
    have e : y = x := ha hy
    subst y
    apply FiniteUpper.ext
    ext z
    simp only [one, Finset.mem_singleton]
    exact ⟨fun hz ↦ ha hz, fun h ↦ h.symm ▸ hy⟩
  exact he ▸ open_box ho

/-- Discrete spaces give Alexandrov hyperspaces. -/
theorem alexandrov [DiscreteTopology X] : AlexandrovDiscrete (FiniteUpper X) := by
  refine ⟨fun _ h A ha ↦ ⟨A.val, isOpen_discrete _, Subset.rfl, ?_⟩⟩
  intro B hb U hu
  exact specializes_iff_forall_open.mp (spec (Finset.coe_subset.mp hb)) U (h _ hu) (ha _ hu)

variable [T1Space X]

/-- A compact family cannot contain all nonempty finite subsets of an infinite set. -/
theorem finite_of_box {K : Set (FiniteUpper X)} (hk : IsCompact K) {U : Set X}
    (hu : box U ⊆ K) : U.Finite := by
  classical
  by_contra hi
  obtain ⟨x, hx⟩ := Set.Infinite.nonempty hi
  let V (u : U) := box ({u.val}ᶜ : Set X)
  have hc : K ⊆ ⋃ u : U, V u := by
    intro A _
    obtain ⟨y, hy, hn⟩ := Set.Infinite.exists_notMem_finite hi A.val.finite_toSet
    exact mem_iUnion.mpr ⟨⟨y, hy⟩, subset_compl_singleton_iff.mpr hn⟩
  obtain ⟨F, hf⟩ := hk.elim_finite_subcover V (fun _ ↦ open_box isOpen_compl_singleton) hc
  let A : FiniteUpper X := ⟨insert x (F.image Subtype.val), Finset.insert_nonempty _ _⟩
  have ha : A ∈ box U := by
    intro y hy
    rcases Finset.mem_insert.mp hy with rfl | he
    · exact hx
    obtain ⟨u, _, rfl⟩ := Finset.mem_image.mp he
    exact u.property
  obtain ⟨u, huf, hm⟩ := mem_iUnion₂.mp (hf (hu ha))
  exact hm (Finset.mem_insert_of_mem (Finset.mem_image_of_mem _ huf)) rfl

/-- Compact neighbourhoods in the hyperspace isolate points of the original space. -/
theorem discrete_of_weaklyLocallyCompact [WeaklyLocallyCompactSpace (FiniteUpper X)] :
    DiscreteTopology X := by
  apply discreteTopology_iff_isOpen_singleton.mpr
  intro x
  obtain ⟨K, hk, hx⟩ := exists_compact_mem_nhds (one x)
  obtain ⟨G, hg, ho, hm⟩ := mem_nhds_iff.mp hx
  obtain ⟨U, hu, hxu, hs⟩ := ho _ hm
  exact isOpen_singleton_of_finite_mem_nhds x (hu.mem_nhds (one_mem.mp hxu))
    (finite_of_box hk (hs.trans hg))

/-- A compact hyperspace has finite underlying space. -/
theorem finite_of_compact [CompactSpace (FiniteUpper X)] : Finite X :=
  finite_univ_iff.mp (finite_of_box (U := univ) isCompact_univ (subset_univ _))

/-- A countable T₁ space without isolated points has a meagre upper hyperspace. -/
theorem meagre [Countable X] (hi : ¬ HasIsolatedPoint X) :
    IsMeagre (univ : Set (FiniteUpper X)) := by
  rw [← iUnion_of_singleton (FiniteUpper X)]
  refine isMeagre_iUnion fun A ↦ IsNowhereDense.isMeagre ?_
  change interior (closure {A}) = ∅
  refine eq_empty_iff_forall_notMem.mpr fun B hb ↦ ?_
  obtain ⟨U, hu, hm, hs⟩ :=
    (show IsOpen (interior (closure {A})) from isOpen_interior) B hb
  have hsub : U ⊆ (A.val : Set X) := by
    intro x hx
    by_contra hn
    have hcl : one x ∈ closure {A} := interior_subset (hs (one_mem.mpr hx))
    obtain ⟨D, hy, he⟩ := mem_closure_iff.mp hcl _
      (open_box A.val.finite_toSet.isClosed.isOpen_compl)
      (one_mem.mpr hn)
    change D = A at he
    subst D
    obtain ⟨y, hya⟩ := A.nonempty
    exact hy hya hya
  obtain ⟨x, hx⟩ := B.nonempty
  exact hi ⟨x, isOpen_singleton_of_finite_mem_nhds x (hu.mem_nhds (hm hx))
    (A.val.finite_toSet.subset hsub)⟩

/-- The two sets consisting of a common point and one other point are separated
singletons with intersecting neighbourhoods. -/
theorem finite_of_completelyNormal [CompletelyNormalSpace (FiniteUpper X)] : Finite X := by
  classical
  by_contra h
  have : Infinite X := ⟨h⟩
  obtain ⟨x, y, hx⟩ := exists_pair_ne X
  obtain ⟨z, hz⟩ := ((finite_singleton y).insert x).exists_notMem
  simp only [mem_insert_iff, mem_singleton_iff, not_or] at hz
  let A : FiniteUpper X := ⟨{x, y}, by simp⟩
  let B : FiniteUpper X := ⟨{x, z}, by simp⟩
  have h₁ : B ∉ closure {A} := by
    intro hm
    obtain ⟨D, ht, he⟩ := mem_closure_iff.mp hm _
      (open_box (isOpen_compl_singleton (x := y)))
      (by simpa [B, box] using And.intro hx.symm (Ne.symm hz.2))
    change D = A at he
    subst D
    exact ht (by simp [A] : y ∈ A.val) rfl
  have h₂ : A ∉ closure {B} := by
    intro hm
    obtain ⟨D, ht, he⟩ := mem_closure_iff.mp hm _
      (open_box (isOpen_compl_singleton (x := z)))
      (by simpa [A, box] using hz)
    change D = B at he
    subst D
    exact ht (by simp [B] : z ∈ B.val) rfl
  obtain ⟨U, V, huo, hvo, hu, hv, hd⟩ := separatedNhds_iff_disjoint.mpr
    (completely_normal (disjoint_singleton_right.mpr h₁) (disjoint_singleton_left.mpr h₂))
  have ha : one x ⤳ A := spec (by simp [one, A])
  have hb : one x ⤳ B := spec (by simp [one, B])
  exact disjoint_left.mp hd (mem_of_mem_nhds (ha (huo.mem_nhds (hu rfl))))
    (mem_of_mem_nhds (hb (hvo.mem_nhds (hv rfl))))

end TopologyByExample.FiniteUpper
