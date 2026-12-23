/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.CaptureVertices.Branch

/-!
# A new vertex and the sections of predense sets

Keep the arity fixed when taking a section. A coordinate used for the new
vertex becomes unrestricted. This permits taking sections in any order.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing.CaptureVertices

open TransitiveModel

variable {V : Set ZFSet.{u}} [TransitiveModel V] {J K X S T m D k x q : ZFSet.{u}}

/-- One may replace a single coordinate in a tuple. -/
theorem replace_entry (hm : m ∈ ZFSet.omega) (hq : ZFSet.IsFunc m J q)
    (hk : k ∈ m) (ht : T ∈ J) :
    ∃ r, ZFSet.IsFunc m J r ∧ apply r k = T ∧
      ∀ i ∈ m, i ≠ k → apply r i = apply q i := by
  classical
  obtain ⟨m, rfl⟩ := mem_omega_iff.mp hm
  let f (i : Fin m) := if zfNat i.val = k then T else apply q (zfNat i.val)
  have hf (i) : f i ∈ J := by
    unfold f
    split
    · exact ht
    exact apply_mem_codomain hq (index_mem _)
  refine ⟨_, tuple_func hf, ?_, fun i hi hne ↦ ?_⟩
  · obtain ⟨i, rfl⟩ := index_cases hk
    simp only [tuple_apply, f, ite_true]
  obtain ⟨i, rfl⟩ := index_cases hi
  rw [tuple_apply, show f i = _ from ite_eq_right hne]

/-- For a given tuple there is a witness in the old family, compatible at the
other coordinates and containing the whole chosen tree at the given coordinate. -/
def Witness (J m D k q S : ZFSet.{u}) : Prop :=
  ∃ d ∈ D, S ⊆ apply d k ∧ ∀ i ∈ m, i ≠ k → Common J (apply q i) (apply d i)

/-- Predensity gives a dense set of witnesses for any fixed tuple. -/
theorem Predense.witness (h : Predense J m D) (hm : m ∈ ZFSet.omega) (hk : k ∈ m)
    (hq : ZFSet.IsFunc m J q) (hs : S ∈ J) : ∃ T ∈ J, T ⊆ S ∧ Witness J m D k q T := by
  obtain ⟨r, hr, he, h'⟩ := replace_entry hm hq hk hs
  obtain ⟨d, hd, h⟩ := h.2 _ hr
  obtain ⟨T, ht, hle, hle'⟩ := h k hk
  exact ⟨T, ht, he ▸ hle, d, hd, hle', fun i hi hn ↦ h' i hi hn ▸ h i hi⟩

/-- Addresses for the tests consist of a sealed family, a position and a tuple. -/
def addresses (J K : ZFSet.{u}) : ZFSet.{u} :=
  ZFSet.prod K (ZFSet.prod ZFSet.omega (finSeqs J))

/-- The section test for a given address. -/
def SectionTest (V : Set ZFSet.{u}) (J z S : ZFSet.{u}) : Prop :=
  ∀ m ∈ ZFSet.omega.{u}, ∀ D ∈ V, ∀ k ∈ m, ∀ q ∈ V,
    z = ZFSet.pair (ZFSet.pair m D) (ZFSet.pair k q) → ZFSet.IsFunc m J q →
    Witness J m D k q S

/-- Section tests are definable and dense. -/
theorem section_tests (hJ : Forest V J) (hs : Seals V J K) :
    DenseTests V J (addresses J K) (SectionTest V J) := by
  have hj := hJ.mem
  refine ⟨?_, fun z hz S hS ↦ ?_⟩
  · unfold SectionTest Witness
    zfdef [def_app, app_mem, definable_common]
  obtain ⟨u, hu, v, hv, rfl⟩ := ZFSet.mem_prod.mp hz
  obtain ⟨k, -, q, -, rfl⟩ := ZFSet.mem_prod.mp hv
  obtain ⟨m, hm, D, -, rfl, hd⟩ := hs u hu
  suffices ∃ T ∈ J, T ⊆ S ∧ (k ∈ m → ZFSet.IsFunc m J q → Witness J m D k q T) by
    obtain ⟨T, ht, hle, h⟩ := this
    refine ⟨T, ht, hle, fun _ _ _ _ _ hk _ _ he hq ↦ ?_⟩
    obtain ⟨e, e'⟩ := ZFSet.pair_inj.mp he
    obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp e
    obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp e'
    exact h hk hq
  by_cases h : k ∈ m ∧ ZFSet.IsFunc m J q
  · obtain ⟨T, ht, hle, h⟩ := hd.witness hm h.1 h.2 hS
    exact ⟨_, ht, hle, fun _ _ ↦ h⟩
  exact ⟨_, hS, fun _ h ↦ h, fun hk hq ↦ (h ⟨hk, hq⟩).elim⟩

/-- A tree can be narrowed to omit any given Cantor real. -/
theorem Forest.skip (hJ : Forest V J) (hx : x ∈ cantorRealsIn V) (hs : S ∈ J) :
    ∃ T ∈ J, T ⊆ S ∧ ¬ InTreeBody x T := by
  obtain ⟨T, ht, U, hu, hts, hus, n, ha⟩ := hJ.separate hs hs
  by_cases h : InTreeBody x T
  · refine ⟨_, hu, hus, fun h' ↦ ?_⟩
    have hxf := (mem_cantorRealsIn.mp hx).2
    have h₁ := (inTreeBody_iff_restrict hxf).mp h n
    have h₂ := (inTreeBody_iff_restrict hxf).mp h' n
    have hd : zfNat.{u} n ⊆ dom x := by
      rw [dom_eq_of_isFunc hxf]
      exact fun _ hi ↦ isOrdinal_omega.isTransitive.mem_trans hi (zfNat_mem_omega n)
    exact ZFSet.mem_irrefl _ ((dom_restrict_of_subset hd) ▸ ha _ h₁ h₂)
  exact ⟨_, ht, hts, h⟩

/-- Require avoidance of old vertices in addition to the section tests. -/
theorem vertex_tests (hJ : Forest V J) (hk : K ∈ V) (hs : Seals V J K)
    (hx : X ∈ V) (hx' : X ⊆ cantorRealsIn V) :
    DenseTests V J (addresses J K ∪ X) (fun z T ↦
      (z ∈ addresses J K → SectionTest V J z T) ∧ (z ∈ X → ¬ InTreeBody z T)) := by
  have h := section_tests hJ hs
  have ha : addresses J K ∈ V := prod_mem hk (prod_mem omega_mem (finSeqs_mem_of_mem hJ.mem))
  refine ⟨?_, fun z _ S hS ↦ ?_⟩
  · zfdef [h.defn, definable_body]
  have h' : ∃ T ∈ J, T ⊆ S ∧ (z ∈ X → ¬ InTreeBody z T) := by
    by_cases hz : z ∈ X
    · obtain ⟨T, ht, hle, h⟩ := hJ.skip (hx' hz) hS
      exact ⟨_, ht, hle, fun _ ↦ h⟩
    exact ⟨_, hS, fun _ h ↦ h, fun h ↦ (hz h).elim⟩
  obtain ⟨T, ht, hle, h'⟩ := h'
  by_cases hz : z ∈ addresses J K
  · obtain ⟨U, hu, hle', h⟩ := h.dense _ hz _ ht
    exact ⟨_, hu, fun _ h ↦ hle (hle' h), fun _ ↦ h,
      fun hx h ↦ h' hx (body_mono h hle')⟩
  exact ⟨_, ht, hle, fun h ↦ (hz h).elim, h'⟩

end TopologyByExample.Forcing.CaptureVertices
