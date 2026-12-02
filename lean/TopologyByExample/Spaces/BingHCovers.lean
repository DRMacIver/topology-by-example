/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.BingHSeparation
public import TopologyByExample.Theorems.CollectionwiseNormal
public import TopologyByExample.Theorems.Metacompactness

/-!
# Covering obstructions in Bing's Example H

Among an uncountable family of finite parity specifications with finite heights,
some fixed height and specification size occur infinitely often. The canonical
binary compatibility theorem then produces one high point lying in infinitely
many selected neighbourhoods. This excludes metacompactness and disjoint open
expansions of the distinguished singleton family.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public noncomputable section

open Set Filter Topology TopologicalSpace

namespace TopologyByExample.BingExampleH

/-- Lift a binary pattern above a fixed finite height. -/
def liftBinary (s : Set Coord) (n : ℕ) : Space := by
  classical
  exact ⟨fun q ↦ 2 * (n + 2) + if q ∈ s then 1 else 0⟩

/-- Every coordinate of a lifted pattern exceeds the required height. -/
theorem liftBinary_high (s : Set Coord) (n : ℕ) (q : Coord) :
    n + 1 < (liftBinary s n).value q := by
  classical
  dsimp [liftBinary]
  split_ifs <;> omega

open Classical in
/-- The lift has the prescribed parity at every coordinate. -/
theorem liftBinary_parity (s : Set Coord) (n : ℕ) (q : Coord) :
    (liftBinary s n).value q % 2 = if q ∈ s then 1 else 0 := by
  classical
  by_cases h : q ∈ s <;> simp [liftBinary, h, Nat.add_mod]

/-- A lifted pattern is never distinguished. -/
theorem liftBinary_not_principal (s : Set Coord) (n : ℕ) :
    liftBinary s n ∉ range point := by
  rintro ⟨p, hp⟩
  have h := liftBinary_high s n ∅
  rw [← hp, point_empty] at h
  omega

/-- Infinitely many chosen distinguished neighbourhoods have a common point. -/
theorem infinite_spikes (f : ℝ → Finset Coord) (height : ℝ → ℕ) :
    ∃ x : Space, {p | x ∈ spike (point p) (f p) (height p)}.Infinite := by
  classical
  obtain ⟨a, ha⟩ : ∃ a : ℕ × ℕ, ({p | ((f p).card, height p) = a}).Infinite := by
    by_contra! h
    have hc := countable_iUnion fun a ↦ (h a).countable
    apply not_countable_univ (α := ℝ)
    exact hc.mono fun p _ ↦ mem_iUnion.2 ⟨((f p).card, height p), rfl⟩
  obtain ⟨s, hs⟩ := BingExampleG.compatible_of_bounded
    (fun p ↦ (BingExampleG.point p).support) a.1 ha f
    (fun p hp ↦ (congrArg Prod.fst hp).le)
  refine ⟨liftBinary s a.2, hs.mono ?_⟩
  intro p hp
  apply Or.inr
  constructor
  · intro q
    rw [show height p = a.2 from congrArg Prod.snd hp.1]
    exact liftBinary_high s a.2 q
  · intro q hq
    rw [liftBinary_parity]
    have hq' : q ∈ s ↔ p ∈ q := hp.2 q hq
    by_cases h : p ∈ q <;> simp [point, h, hq']

/-- The distinguished singleton family is discrete. -/
theorem isDiscreteFamily_points : IsDiscreteFamily (fun p : ℝ ↦ ({point p} : Set Space)) := by
  apply isDiscreteFamily_of_pairwiseDisjoint_of_isClosed_biUnion
  · intro p q hpq
    exact disjoint_singleton.2 (fun he ↦ hpq (point_injective he))
  · intro J
    convert isClosed_point_image J using 1
    ext x
    simp only [mem_iUnion, mem_singleton_iff, mem_image, exists_prop]
    exact exists_congr fun p ↦ and_congr_right fun _ ↦ eq_comm

/-- Example H is not collectionwise normal. -/
theorem not_collectionwiseNormalSpace : ¬CollectionwiseNormalSpace Space := by
  intro h
  let := h
  obtain ⟨U, hUo, hU, hUU⟩ := CollectionwiseNormalSpace.disjoint_open_expansion
    (fun p : ℝ ↦ ({point p} : Set Space)) (fun _ ↦ isClosed_singleton) isDiscreteFamily_points
  have hb (p : ℝ) := (nhds_point p).mem_iff.1 ((hUo p).mem_nhds (hU p rfl))
  choose a _ ha using hb
  obtain ⟨x, hx⟩ := infinite_spikes (fun p ↦ (a p).1) (fun p ↦ (a p).2)
  obtain ⟨p, hp, q, hq, hpq⟩ := hx.nontrivial
  exact disjoint_left.1 (hUU hpq) (ha p hp) (ha q hq)

/-- Open sets meeting at most one distinguished point. -/
def separatingCover : Set (Set Space) := {U | IsOpen U ∧ (point ⁻¹' U).Subsingleton}

/-- The separating open sets cover Example H. -/
theorem sUnion_separatingCover : ⋃₀ separatingCover = univ := by
  apply eq_univ_of_forall
  intro x
  obtain ⟨U, hUo, hxU, hU⟩ := isDiscreteFamily_points x
  refine mem_sUnion.2 ⟨U, ⟨hUo, ?_⟩, hxU⟩
  intro p hp q hq
  exact hU p q ⟨point p, hp, rfl⟩ ⟨point q, hq, rfl⟩

/-- Example H is not metacompact. -/
theorem not_metacompactSpace : ¬MetacompactSpace Space := by
  classical
  intro h
  obtain ⟨V, hVo, hV, hVf, hVU⟩ := h.pointFinite_refinement separatingCover
    (fun _ h ↦ h.1) sUnion_separatingCover
  have hchoose (p : ℝ) : ∃ v : V, point p ∈ v.val := by
    obtain ⟨v, hv, hpv⟩ := mem_sUnion.1 (hV ▸ mem_univ (point p))
    exact ⟨⟨v, hv⟩, hpv⟩
  choose k hk using hchoose
  have hki : Function.Injective k := by
    intro p q he
    obtain ⟨U, hU, hsub⟩ := hVU _ (k p).property
    exact hU.2 (hsub (hk p)) (hsub (he.symm ▸ hk q))
  have hb (p : ℝ) := (nhds_point p).mem_iff.1
    ((hVo _ (k p).property).mem_nhds (hk p))
  choose a _ ha using hb
  obtain ⟨x, hx⟩ := infinite_spikes (fun p ↦ (a p).1) (fun p ↦ (a p).2)
  exact hx (((hVf x).preimage hki.injOn).subset fun p hp ↦ ha p hp)

/-- The failure of collectionwise normality excludes open point-star refinements. -/
theorem not_fullyT4Space : ¬FullyT4Space Space := by
  intro h
  let := h
  exact not_collectionwiseNormalSpace inferInstance

end TopologyByExample.BingExampleH
