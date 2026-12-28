/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.RadialMore
import all TopologyByExample.Spaces.CrossWeakBase

/-!
# Finite families refining open sets up to finite remainders

A weak base can be constructed from finitely many open sets when each
neighbourhood almost contains a member through the point. The tests
used for cofinite spaces are applied on each of the finitely many sets
of points sharing the same membership pattern.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

public section

open Set Topology TopologicalSpace Filter

namespace TopologyByExample.RadialMore

variable {X : Type*}

private theorem local_tests (A : Set X) :
    ∃ T : X → ℕ → Set X, (∀ x, Antitone (T x)) ∧ (∀ x n, T x n ⊆ A) ∧
      (∀ x y, ∀ᶠ n in atTop, y ∉ T x n) ∧
      ∀ U : Set X, (∀ y ∈ U ∩ A, ∃ n, T y n ⊆ U) → ∀ x n, T x n ⊆ U → (A \ U).Finite := by
  rcases A.finite_or_infinite with h | h
  · exact ⟨fun _ _ ↦ ∅, fun _ ↦ antitone_const, fun _ _ ↦ empty_subset _,
      fun _ _ ↦ Eventually.of_forall fun _ ↦ notMem_empty _,
      fun _ _ _ _ _ ↦ h.subset sdiff_subset⟩
  have : Infinite A := h.to_subtype
  obtain ⟨e⟩ := CrossTopology.blocks A
  obtain ⟨S, hm, ht, hs⟩ := CrossTopology.tests A
  let T (x : X) (n : ℕ) :=
    Subtype.val '' {y : A | n ≤ (e y).1 ∨ ∃ hx : x ∈ A, y ∈ S (e ⟨x, hx⟩).2 n}
  refine ⟨T, ?_, ?_, ?_, ?_⟩
  · intro x i j hij
    refine image_mono ?_
    rintro y (hy | ⟨hx, hy⟩)
    · exact .inl (hij.trans hy)
    exact .inr ⟨hx, hm _ hij hy⟩
  · exact fun _ _ ↦ image_subset_iff.mpr fun y _ ↦ y.property
  · intro x y
    by_cases hy : y ∈ A
    · let a : A := ⟨y, hy⟩
      have htest : ∀ᶠ n in atTop, ∀ hx : x ∈ A, a ∉ S (e ⟨x, hx⟩).2 n := by
        by_cases hx : x ∈ A
        · exact (ht (e ⟨x, hx⟩).2 a).mono fun _ h _ ↦ h
        exact Eventually.of_forall fun _ h ↦ (hx h).elim
      filter_upwards [eventually_gt_atTop (e a).1, htest] with n hn h
      rintro ⟨z, hz, he⟩
      have ha : z = a := Subtype.ext he
      rw [ha] at hz
      rcases hz with hz | ⟨hx, hz⟩
      · exact hn.not_ge hz
      exact h hx hz
    exact Eventually.of_forall fun _ ⟨z, _, he⟩ ↦ hy (he ▸ z.property)
  intro U hu x n hn
  let D := {y : A | y.val ∉ U}
  suffices D.Finite from (this.image Subtype.val).subset fun y h ↦ ⟨⟨y, h.1⟩, h.2, rfl⟩
  by_contra hi
  obtain ⟨a, ha⟩ := hs D hi
  let y := e.symm (n, a)
  have hey : e y = (n, a) := e.apply_symm_apply _
  have hy : y.val ∈ U := hn ⟨y, .inl (by rw [hey]), rfl⟩
  obtain ⟨m, hmy⟩ := hu y.val ⟨hy, y.property⟩
  obtain ⟨z, hz, hmz⟩ := ha m
  exact hz (hmy ⟨z, .inr ⟨y.property, by simpa only [hey] using hmz⟩, rfl⟩)

variable [TopologicalSpace X]

private theorem weak_of_sets (W : X → Set X) (ho : ∀ x, IsOpen (W x))
    (hx : ∀ x, x ∈ W x) (hf : (range W).Finite)
    (hm : ∀ x y, y ∈ W x → W y ⊆ W x)
    (ha : ∀ x U, IsOpen U → x ∈ U → (W x \ U).Finite) : Weak X := by
  let A (V : range W) := {y | W y = V.val}
  choose T ht hs he hd using fun V ↦ local_tests (A V)
  have : Finite (range W) := hf.to_subtype
  let C (x : X) := {V : range W | V.val ⊆ W x}
  let K (x : X) := {y | ({y} : Set X)ᶜ ∉ 𝓝 x}
  let B (x : X) (n : ℕ) := K x ∪ ⋃ V ∈ C x, T V x n
  refine ⟨B, fun x n ↦ .inl (fun h ↦ mem_of_mem_nhds h rfl),
    fun x _ _ h ↦ union_subset_union_right _ (iUnion₂_mono fun V _ ↦ ht V x h), fun U ↦ ?_⟩
  constructor
  · intro hu x hxu
    have hout (y : X) (_ : y ∈ W x \ U) :
        ∀ᶠ n in atTop, ∀ V : range W, y ∉ T V x n :=
      eventually_all.mpr fun V ↦ he V x y
    obtain ⟨n, hn⟩ := ((ha x U hu hxu).eventually_all.mpr hout).exists
    refine ⟨n, union_subset (fun y hy ↦ by_contra fun h ↦ ?_) (iUnion₂_subset fun V hv y hy ↦ ?_)⟩
    · exact hy (mem_of_superset (hu.mem_nhds hxu)
        (fun _ h' he ↦ h ((mem_singleton_iff.mp he) ▸ h')))
    have hy' : W y = V.val := hs V x n hy
    have hm : y ∈ W x := (show V.val ⊆ W x from hv) (hy' ▸ hx y)
    exact by_contra fun h ↦ hn y ⟨hm, h⟩ V hy
  intro hu
  apply isOpen_iff_mem_nhds.mpr
  intro x hxu
  obtain ⟨n, hn⟩ := hu x hxu
  have hfin (V : range W) (hv : V ∈ C x) : (A V \ U).Finite := by
    refine hd V U ?_ x n fun y hy ↦ hn (.inr (mem_iUnion₂.mpr ⟨V, hv, hy⟩))
    intro y hy
    obtain ⟨m, hmy⟩ := hu y hy.1
    have hv' : V ∈ C y := (show W y = V.val from hy.2).symm.subset
    exact ⟨m, fun _ hh ↦ hmy (.inr (mem_iUnion₂.mpr ⟨V, hv', hh⟩))⟩
  have hfx : (W x \ U).Finite := by
    refine ((toFinite (C x)).biUnion hfin).subset fun y hy ↦ ?_
    exact mem_iUnion₂.mpr ⟨⟨W y, mem_range_self _⟩, hm x y hy.1, rfl, hy.2⟩
  have hv : (⋂ y ∈ W x \ U, {y}ᶜ) ∈ 𝓝 x :=
    (biInter_mem hfx).mpr fun y hy ↦ by_contra fun h ↦ hy.2 (hn (.inl h))
  refine mem_of_superset (inter_mem ((ho x).mem_nhds (hx x)) hv) fun y hy ↦ ?_
  exact by_contra fun h ↦ mem_iInter₂.mp hy.2 y ⟨hy.1, h⟩ rfl

/-- A finite family of open sets refining each neighbourhood up to a
finite error implies weak first countability. -/
theorem weak_of_finite_family {F : Set (Set X)} (hf : F.Finite)
    (ho : ∀ V ∈ F, IsOpen V)
    (ha : ∀ x U, IsOpen U → x ∈ U → ∃ V ∈ F, x ∈ V ∧ (V \ U).Finite) : Weak X := by
  let R (x : X) := {V ∈ F | x ∈ V}
  let W (x : X) := ⋂₀ R x
  refine weak_of_sets W (fun x ↦ (hf.subset (show R x ⊆ F from fun _ h ↦ h.1)).isOpen_sInter
    fun _ h ↦ ho _ h.1) (fun x ↦ mem_sInter.mpr fun _ h ↦ h.2) ?_ ?_ ?_
  · refine (hf.powerset.image sInter).subset ?_
    rintro _ ⟨x, rfl⟩
    exact ⟨R x, fun _ h ↦ h.1, rfl⟩
  · intro x y hy z hz
    exact mem_sInter.mpr fun V hv ↦ mem_sInter.mp hz V ⟨hv.1, mem_sInter.mp hy V hv⟩
  intro x U hu hx
  obtain ⟨V, hv, hm, hs⟩ := ha x U hu hx
  exact hs.subset fun _ hy ↦ ⟨mem_sInter.mp hy.1 V ⟨hv, hm⟩, hy.2⟩

end TopologyByExample.RadialMore
