/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.OpenProblems.Resolved.CsLift.Capture
public import TopologyByExample.OpenProblems.Resolved.CsLift.Patches
import Mathlib.Tactic

/-!
# Closing the pieces of a network

At a point take all network members containing it. Repeatedly include
also each member of a minimal finite cover of any set already taken.
The resulting collection is countable. A finite list from this
collection may be used at the point whenever its union contains the
point. Encoding successive neighbourhoods by such lists gives closed
patches on every compact subspace.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

open Set Filter TopologicalSpace Topology TopologyByExample.BasisMultiplicity

namespace TopologyByExample.OpenProblems.Resolved.CsLift

variable {Y : Type} [TopologicalSpace Y] (p : Net Y)

private def step (D : Set (Set Y)) := ⋃ A ∈ D, ⋃ n, Essential p.P A n

private def origin (y : Y) := {A ∈ p.P | y ∈ A}

private def support (y : Y) : Set (Set Y) := ⋃ n : ℕ, (step p)^[n] (origin p y)

private theorem countable_support (y : Y) : (support p y).Countable := by
  apply countable_iUnion
  intro n
  induction n with
  | zero => exact p.small y
  | succ n ih =>
    rw [Function.iterate_succ_apply']
    exact ih.biUnion fun A _ ↦ countable_iUnion (countable_essential p.small A)

private theorem start {A : Set Y} (ha : A ∈ p.P) {y : Y} (hy : y ∈ A) :
    A ∈ support p y := mem_iUnion.mpr ⟨0, ha, hy⟩

private theorem inherit_cover {G : Finset (Set Y)} (hg : ∀ A ∈ G, A ∈ p.P)
    {B : Set Y} (hb : B.Nonempty) (hs : B ⊆ ⋃₀ (G : Set (Set Y))) :
    ∃ F : Finset (Set Y), F ⊆ G ∧ F.Nonempty ∧ B ⊆ ⋃₀ (F : Set (Set Y)) ∧
      ∀ y, B ∈ support p y → ∀ A ∈ F, A ∈ support p y := by
  classical
  let T := G.powerset.filter fun H : Finset (Set Y) ↦ B ⊆ ⋃₀ (H : Set (Set Y))
  have ht : G ∈ T := Finset.mem_filter.mpr
    ⟨Finset.mem_powerset.mpr (Finset.Subset.refl _), hs⟩
  obtain ⟨F, hf, hm⟩ := Finset.exists_minimal (show T.Nonempty from ⟨_, ht⟩)
  obtain ⟨hf', hcov⟩ := Finset.mem_filter.mp hf
  have hfg := Finset.mem_powerset.mp hf'
  obtain ⟨x, hx⟩ := hb
  obtain ⟨a, ha, _⟩ := mem_sUnion.mp (hcov hx)
  refine ⟨F, hfg, ⟨a, ha⟩, hcov, ?_⟩
  intro y hy A hA
  obtain ⟨n, hn⟩ := mem_iUnion.mp hy
  apply mem_iUnion.mpr
  refine ⟨n + 1, ?_⟩
  rw [Function.iterate_succ_apply']
  apply mem_iUnion₂.mpr
  refine ⟨B, hn, mem_iUnion.mpr ⟨F.card, F, le_rfl, fun V hv ↦ hg V (hfg hv),
    fun z hz ↦ mem_sUnion.mp (hcov hz), hA, ?_⟩⟩
  by_contra! h
  apply Finset.notMem_erase A F
  refine hm (Finset.mem_filter.mpr ⟨Finset.mem_powerset.mpr
    ((Finset.erase_subset _ _).trans hfg), ?_⟩) (Finset.erase_subset _ _) hA
  intro z hz
  obtain ⟨V, hv, hzv, hne⟩ := h z hz
  exact mem_sUnion.mpr ⟨V, Finset.mem_erase.mpr ⟨hne, hv⟩, hzv⟩

private abbrev Label (Y : Type) := Set (Set Y)

private def patch (H : Label Y) : Set Y :=
  {y | H ⊆ support p y ∧ y ∈ ⋃₀ H}

/-- A point-countable family of sets indexed by finite lists. -/
private def family : Set (Set Y) := patch p '' {H | H.Finite}

private theorem small_family (y : Y) : {U ∈ family p | y ∈ U}.Countable := by
  apply ((countable_ofPred_finite_subset (countable_support p y)).image (patch p)).mono
  rintro _ ⟨⟨H, hf, rfl⟩, hs, _⟩
  exact ⟨H, ⟨hf, hs⟩, rfl⟩

variable {K : Set Y}

private def Joins (C : Set (Label Y)) : Prop :=
  ∀ B ⊆ C, B.Nonempty → ⋃₀ B ∈ C

private def State (C : Set (Label Y)) (x : K) : Prop :=
  Joins C ∧ ∃ (G : Finset (Set Y)) (t : Set Y → Label Y), G.Nonempty ∧
    (∀ A ∈ G, A ∈ p.P ∧ x.val ∈ A ∧ t A ∈ C ∧ A ⊆ ⋃₀ t A ∧
      ∀ y, A ∈ support p y → t A ⊆ support p y) ∧
    ∀ᶠ z : K in 𝓝 x, z ≠ x → z.val ∈ interior (⋃₀ (G : Set (Set Y)))

private theorem joins_cut {C : Set (Label Y)} (hc : Joins C) (x : Y) :
    Joins {H ∈ C | x ∈ patch p H} := by
  rintro B hb hn
  obtain ⟨H, hH⟩ := hn
  exact ⟨hc B (fun _ h ↦ (hb h).1) ⟨H, hH⟩, sUnion_subset fun _ h ↦ (hb h).2.1,
    sUnion_mono (subset_sUnion_of_mem hH) (hb hH).2.2⟩

variable [T2Space Y] [FrechetUrysohnSpace Y] [SecondCountableTopology K]

private theorem advance (C : Set (Label Y)) (x : K) (hx : State p C x) :
    (∃ H ∈ C, x.val ∈ patch p H) ∧
    ∀ᶠ z in 𝓝 x, z ≠ x → State p C z ∧ State p {i ∈ C | x.val ∈ patch p i} z := by
  classical
  obtain ⟨hc, G, t, hn, ht, ho⟩ := hx
  have hcut (A : Set Y) (ha : A ∈ G) : x.val ∈ patch p (t A) := by
    obtain ⟨hp, hxA, _, hs, h⟩ := ht A ha
    exact ⟨h _ (start p hp hxA), hs hxA⟩
  obtain ⟨A, ha⟩ := hn
  refine ⟨⟨t A, (ht A ha).2.2.1, hcut A ha⟩, ?_⟩
  filter_upwards [ho] with z hz hne
  obtain ⟨J, hj, hne', hjo⟩ := frame p z isOpen_interior (hz hne)
  have nextCode (B : Set Y) (hb : B ∈ J) :
      ∃ L ∈ C, x.val ∈ patch p L ∧ B ⊆ ⋃₀ L ∧
        ∀ y, B ∈ support p y → L ⊆ support p y := by
    obtain ⟨F, hf, hfn, hcov, hsup⟩ := inherit_cover p (G := G) (B := B)
      (fun A hA ↦ (ht A hA).1) ⟨z.val, (hj B hb).2.1⟩ ((hj B hb).2.2.trans interior_subset)
    have hn' : (t '' (F : Set (Set Y))).Nonempty := hfn.to_set.image t
    have hm : ⋃₀ (t '' (F : Set (Set Y))) ∈ {L ∈ C | x.val ∈ patch p L} := by
      apply joins_cut p hc x.val _ _ hn'
      rintro _ ⟨D, hd, rfl⟩
      exact ⟨(ht D (hf hd)).2.2.1, hcut D (hf hd)⟩
    refine ⟨_, hm.1, hm.2, hcov.trans ?_, ?_⟩
    · refine sUnion_subset fun D hd ↦ (ht D (hf hd)).2.2.2.1.trans ?_
      exact sUnion_mono (subset_sUnion_of_mem (mem_image_of_mem _ hd))
    · intro y hy
      refine sUnion_subset ?_
      rintro _ ⟨D, hd, rfl⟩
      exact (ht D (hf hd)).2.2.2.2 y (hsup y hy D hd)
  choose! t' ht' hx' hsub hsup using nextCode
  exact ⟨⟨hc, J, t', hne', fun B hb ↦ ⟨(hj B hb).1, (hj B hb).2.1, ht' B hb,
    hsub B hb, hsup B hb⟩, hjo⟩,
    joins_cut p hc x.val, J, t', hne', fun B hb ↦ ⟨(hj B hb).1, (hj B hb).2.1,
      ⟨ht' B hb, hx' B hb⟩, hsub B hb, hsup B hb⟩, hjo⟩

/-- A network whose finite covers can be refined by closed patches on compact sets. -/
def Refines (Q : Set (Set Y)) : Prop :=
  ∀ (K : Set Y) [CompactSpace K], ∀ (x : K) (U : Set Y), IsOpen U → x.val ∈ U →
    ∃ C : Set (Set Y), C.Finite ∧ (∀ A ∈ C, A ∈ Q ∧ A ⊆ U) ∧
      Good (fun A ↦ (Subtype.val : K → Y) ⁻¹' A) C x

/-- The union of the closed patches with the same label is closed. -/
private theorem refines : Refines (family p) := by
  classical
  intro K _ x U hu hx
  have := compact_small p K
  obtain ⟨F, hf, hn, ho⟩ := frame p x hu hx
  let C := 𝒫 (F : Set (Set Y))
  have hc : C.Finite := F.finite_toSet.powerset
  have startState : State p C x := by
    refine ⟨fun B hb _ ↦ sUnion_subset (fun _ h ↦ hb h), F, fun A ↦ {A}, hn, ?_, ho⟩
    intro A hA
    exact ⟨(hf _ hA).1, (hf _ hA).2.1, singleton_subset_iff.mpr hA,
      by simp, fun _ h ↦ singleton_subset_iff.mpr h⟩
  obtain ⟨T, ht, hcov⟩ := patches
    (fun H ↦ (Subtype.val : K → Y) ⁻¹' patch p H) (State p) (advance p) hc x startState
  refine ⟨patch p '' C, hc.image _, ?_, fun A ↦ ⋃ H ∈ {H ∈ C | patch p H = A}, T H, ?_, ?_⟩
  · rintro _ ⟨H, hH, rfl⟩
    exact ⟨⟨H, F.finite_toSet.subset hH, rfl⟩,
      fun y hy ↦ sUnion_subset (fun B hB ↦ (hf B (hH hB)).2.2) hy.2⟩
  · intro A
    refine ⟨(hc.sep _).isClosed_biUnion (fun H _ ↦ (ht H).1), ?_⟩
    refine iUnion₂_subset ?_
    rintro H ⟨_, rfl⟩
    exact (ht H).2
  · filter_upwards [hcov] with z hz
    obtain ⟨H, hH, hz⟩ := hz
    exact ⟨patch p H, mem_image_of_mem _ hH, mem_iUnion₂.mpr ⟨H, ⟨hH, rfl⟩, hz⟩⟩

/-- Point-countable network with closed covers of compact neighbourhoods. -/
theorem exists_refines (p : Net Y) :
    ∃ Q : Set (Set Y), (∀ y, {U ∈ Q | y ∈ U}.Countable) ∧ Refines Q :=
  ⟨family p, small_family p, refines p⟩

end TopologyByExample.OpenProblems.Resolved.CsLift
