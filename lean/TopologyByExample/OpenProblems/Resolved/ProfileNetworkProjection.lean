/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.OpenProblems.Resolved.ProfileNetworkRanks
import Mathlib.Topology.Metrizable.CompletelyMetrizable
import TopologyByExample.Crosswalk.AssertDecl
import Mathlib.Tactic

/-!
# A metrizable presentation from point-finite covers

Encode a point by any sequence of cover members containing it. Shrinking
stars give uniqueness and continuity, and each fibre is a product of finite
sets. Codes for the terms of a convergent sequence can be chosen so that at
each coordinate they eventually belong to the choices for the limit point.
These codes together with the limit fibre form a compact set. This proves
the version of sequence covering that asks to cover the sequence together
with its limit by the image of a compact set.

This file was written by Codex (OpenAI's AI model) working under the
direction of David R. MacIver.
-/

open Set Topology TopologicalSpace Filter Function

namespace TopologyByExample.OpenProblems.Resolved.NetworkRanks

open Opit2Ch57To70

/-- Adjoin to a product of finite sets a sequence that is eventually in the
prescribed set at each coordinate. -/
private theorem compact_tails {Z : Type} [TopologicalSpace Z] [DiscreteTopology Z]
    (F : ℕ → Set Z) (hf : ∀ n, (F n).Finite)
    (s : ℕ → ℕ → Z) (hs : ∀ n, ∀ᶠ k in atTop, s k n ∈ F n) :
    IsCompact ({w : ℕ → Z | ∀ n, w n ∈ F n} ∪ range s) := by
  let E (n : ℕ) := {k | s k n ∉ F n}
  have he (n : ℕ) : (E n).Finite := by
    have : ∀ᶠ k in cofinite, s k n ∈ F n := Nat.cofinite_eq_atTop.symm ▸ hs n
    exact this
  let T (n : ℕ) := F n ∪ (fun k ↦ s k n) '' E n
  have ht (n : ℕ) : (T n).Finite := (hf n).union ((he n).image _)
  refine (isCompact_pi_infinite (fun n ↦ (ht n).isCompact)).of_isClosed_subset ?_ ?_
  · apply isOpen_compl_iff.mp
    rw [isOpen_iff_mem_nhds]
    intro w hw
    obtain ⟨n, hn⟩ : ∃ n, w n ∉ F n := not_forall.mp fun h ↦ hw (Or.inl h)
    have ho : IsOpen {u : ℕ → Z | u n ∉ F n} :=
      (isOpen_discrete (F n)ᶜ).preimage (f := fun u : ℕ → Z ↦ u n) (continuous_apply n)
    have hnot : w ∉ s '' E n := by
      rintro ⟨k, -, rfl⟩
      exact hw (Or.inr (mem_range_self _))
    refine mem_of_superset ((ho.inter ((he n).image s).isClosed.isOpen_compl).mem_nhds
      ⟨hn, hnot⟩) ?_
    rintro u ⟨hu, he⟩ (h | ⟨k, rfl⟩)
    · exact hu (h n)
    · exact he ⟨k, hu, rfl⟩
  · rintro w (hw | ⟨k, rfl⟩) n
    · exact Or.inl (hw n)
    · by_cases h : s k n ∈ F n
      · exact Or.inl h
      · exact Or.inr ⟨k, h, rfl⟩

private structure Letter (Y : Type) where
  val : Set Y

private instance {Y : Type} : TopologicalSpace (Letter Y) := ⊥
private instance {Y : Type} : DiscreteTopology (Letter Y) := ⟨rfl⟩

variable {Y : Type} [TopologicalSpace Y] [T2Space Y] (C : Covers Y)

private def letters (x : Y) (n : ℕ) : Set (Letter Y) :=
  Letter.mk '' through (C.Q n) x

private def domain := {w : ℕ → Letter Y | ∃ x, ∀ n, w n ∈ letters C x n}

private noncomputable def point (w : domain C) : Y := w.property.choose

omit [T2Space Y] in
private theorem spec (w : domain C) (n : ℕ) :
    w.val n ∈ letters C (point C w) n := w.property.choose_spec n

omit [T2Space Y] in
private theorem mem_val {x : Y} {n : ℕ} {L : Letter Y}
    (h : L ∈ letters C x n) : L.val ∈ through (C.Q n) x := by
  obtain ⟨_, ha, rfl⟩ := h
  exact ha

private theorem unique (w : domain C) {x : Y} (h : ∀ n, w.val n ∈ letters C x n) :
    point C w = x := by
  by_contra hne
  obtain ⟨n, hn⟩ := C.small x {point C w}ᶜ isClosed_singleton.isOpen_compl (Ne.symm hne)
  exact hn (mem_sUnion.mpr ⟨_, mem_val C (h n), (mem_val C (spec C w n)).2⟩) rfl

private theorem onto : Surjective (point C) := by
  intro x
  let w : ℕ → Letter Y := fun _ ↦ ⟨{x}⟩
  have h (n : ℕ) : w n ∈ letters C x n := ⟨_, ⟨C.sing n x, rfl⟩, rfl⟩
  exact ⟨⟨w, x, h⟩, unique C _ h⟩

omit [T2Space Y] in
private theorem cont : Continuous (point C) := by
  apply continuous_def.mpr
  intro U hu
  rw [isOpen_iff_mem_nhds]
  intro w hw
  obtain ⟨n, hn⟩ := C.small (point C w) U hu hw
  have ho : IsOpen {v : domain C | v.val n = w.val n} :=
    (isOpen_discrete {w.val n}).preimage (f := fun v : domain C ↦ v.val n)
      ((continuous_apply n).comp continuous_subtypeVal)
  refine mem_of_superset (ho.mem_nhds (show w.val n = w.val n from rfl)) ?_
  intro v hv
  have hm : v.val n ∈ letters C (point C w) n := by
    rw [show v.val n = w.val n from hv]
    exact spec C w n
  exact hn (mem_sUnion.mpr ⟨_, mem_val C hm, (mem_val C (spec C v n)).2⟩)

private theorem fibre (x : Y) :
    Subtype.val '' (point C ⁻¹' {x}) = {w : ℕ → Letter Y | ∀ n, w n ∈ letters C x n} := by
  ext w
  constructor
  · rintro ⟨v, hv, rfl⟩
    obtain rfl : point C v = x := hv
    exact spec C v
  · intro h
    exact ⟨⟨w, x, h⟩, unique C _ h, rfl⟩

private theorem compact (x : Y) : IsCompact (point C ⁻¹' {x}) := by
  rw [IsEmbedding.subtypeVal.isCompact_iff, fibre]
  exact isCompact_pi_infinite fun n ↦ ((C.finite n x).image Letter.mk).isCompact

omit [T2Space Y] in
private theorem choose_letter (x y : Y) (n : ℕ) :
    ∃ L ∈ letters C y n, y ∈ ⋃₀ through (C.Q n) x → L ∈ letters C x n := by
  by_cases h : y ∈ ⋃₀ through (C.Q n) x
  · obtain ⟨A, ha, hy⟩ := h
    exact ⟨_, ⟨A, ⟨ha.1, hy⟩, rfl⟩, fun _ ↦ ⟨A, ha, rfl⟩⟩
  · exact ⟨_, ⟨{y}, ⟨C.sing n y, rfl⟩, rfl⟩, fun he ↦ (h he).elim⟩

private theorem sequence : IsSequenceCoveringMap (point C) := by
  refine ⟨cont C, onto C, ?_⟩
  intro s x hs
  choose u hu hshare using fun k n ↦ choose_letter C x (s k) n
  let w : ℕ → domain C := fun k ↦ ⟨u k, s k, hu k⟩
  have he : point C ∘ w = s := funext fun k ↦ unique C _ (hu k)
  refine ⟨(point C ⁻¹' {x}) ∪ range w, ?_, ?_⟩
  · rw [IsEmbedding.subtypeVal.isCompact_iff, image_union, fibre, ← range_comp]
    exact compact_tails (letters C x) (fun n ↦ (C.finite n x).image _)
      u (fun n ↦ (C.seq x s hs n).mono fun k hk ↦ hshare k n hk)
  · rw [image_union, image_preimage_eq _ (onto C), ← range_comp, he, singleton_union]

/-- TBE-OP-4113. Every convergent sequence together with its limit is the
image of a compact subset, and all fibres are compact. -/
public theorem op4113 : LinPointRegularCsStarNetworkSequenceCoveringCompactImage := by
  rintro Y _ hY ⟨P, hp, hc⟩
  obtain ⟨C⟩ := covers hp hc
  exact ⟨domain C, inferInstance, point C, inferInstance, sequence C, compact C⟩

assert_standard_axioms op4113

end TopologyByExample.OpenProblems.Resolved.NetworkRanks
