/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.CornerCube
import Mathlib.Tactic.TypeStar

/-!
# Corner cube variants for the dispersion pilot

These variants of `CornerCube` allow omissions supported on finitely many axis
lines and countably many further points. The ordinary cube and each modification
receive the same continuous maps from sequential spaces. In particular all
self-maps are ordinarily continuous. But neighbourhoods of each exceptional
corner are dense, so all maps into Hausdorff spaces are constant.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public section

open Set Topology Filter
open scoped unitInterval

namespace TopologyByExample.PilotCorner

/-- Underlying ordinary cube. -/
abbrev Cube := Fin 3 → I

/-- Finitely many axis lines together with a countable set cover the given set. -/
def Thin (s : Set Cube) : Prop :=
  ∃ D : Set I, D.Finite ∧ ∃ C : Set Cube, C.Countable ∧
    ∀ x ∈ s, x ∉ C → ∀ i j : Fin 3, i ≠ j → x i ∈ D ∨ x j ∈ D

/-- The three coarsenings of the cube. -/
inductive Rule where
  /-- Large neighbourhoods at the origin. -/
  | plain
  /-- Large neighbourhoods at the origin, with countable omissions near its opposite. -/
  | restricted
  /-- Large neighbourhoods at both opposite corners. -/
  | double

/-- Where neighbourhoods are restricted. -/
def exceptions (r : Rule) : Set Cube := {x | x = 0 ∨ r = .double ∧ x = 1}

/-- Omissions allowed by the chosen rule. -/
def Small (r : Rule) (s : Set Cube) : Prop :=
  Thin s ∧ (r = .restricted → ∃ U : Set Cube, IsOpen U ∧ 1 ∈ U ∧ (s ∩ U).Countable)

variable {r : Rule} {s t : Set Cube}

/-- Subsets of thin sets are thin. -/
theorem Thin.mono (ht : Thin t) (hst : s ⊆ t) : Thin s := by
  obtain ⟨D, hd, C, hc, h⟩ := ht
  exact ⟨D, hd, C, hc, fun x hx ↦ h x (hst hx)⟩

/-- A finite union of thin sets is thin. -/
theorem Thin.union (hs : Thin s) (ht : Thin t) : Thin (s ∪ t) := by
  obtain ⟨D, hd, C, hc, h⟩ := hs
  obtain ⟨E, he, K, hk, g⟩ := ht
  refine ⟨D ∪ E, hd.union he, C ∪ K, hc.union hk, ?_⟩
  rintro x (hx | hx) hn i j hij
  · exact (h x hx (fun h' ↦ hn (Or.inl h')) i j hij).imp Or.inl Or.inl
  · exact (g x hx (fun h' ↦ hn (Or.inr h')) i j hij).imp Or.inr Or.inr

/-- All coordinates occurring in the countable exceptional set can be forbidden too. -/
theorem Thin.countable_axes (hs : Thin s) : CornerCube.Thin s := by
  obtain ⟨D, hd, C, hc, h⟩ := hs
  refine ⟨D ∪ ⋃ i, (fun x : Cube ↦ x i) '' C,
    hd.countable.union (countable_iUnion fun _ ↦ hc.image _), ?_⟩
  intro x hx i j hij
  by_cases hC : x ∈ C
  · exact Or.inl (Or.inr (mem_iUnion.mpr ⟨i, x, hC, rfl⟩))
  exact (h x hx hC i j hij).imp Or.inl Or.inl

/-- Any thin set has countable trace on the main diagonal. -/
theorem Thin.diagonal (hs : Thin s) : {t : I | (fun _ ↦ t) ∈ s}.Countable := by
  obtain ⟨D, hd, h⟩ := hs.countable_axes
  exact hd.mono fun t ht ↦ (h (fun _ ↦ t) ht 0 1 (by decide)).elim id id

/-- Subsets of allowed omissions are allowed. -/
theorem Small.mono (ht : Small r t) (hst : s ⊆ t) : Small r s := by
  refine ⟨ht.1.mono hst, fun hr ↦ ?_⟩
  obtain ⟨U, hu, ho, hc⟩ := ht.2 hr
  refine ⟨U, hu, ho, hc.mono ?_⟩
  exact fun _ hx ↦ ⟨hst hx.1, hx.2⟩

/-- The allowed omissions form an ideal under binary unions. -/
theorem Small.union (hs : Small r s) (ht : Small r t) : Small r (s ∪ t) := by
  refine ⟨hs.1.union ht.1, fun hr ↦ ?_⟩
  obtain ⟨U, hU, hu, hc⟩ := hs.2 hr
  obtain ⟨V, hV, hv, hd⟩ := ht.2 hr
  refine ⟨U ∩ V, hU.inter hV, ⟨hu, hv⟩, (hc.union hd).mono ?_⟩
  rintro x ⟨hx | hx, hxu, hxv⟩
  · exact Or.inl ⟨hx, hxu⟩
  · exact Or.inr ⟨hx, hxv⟩

/-- Countable omissions are always allowed. -/
theorem small_of_countable (hs : s.Countable) : Small r s :=
  ⟨⟨∅, finite_empty, s, hs, fun _ hx h ↦ (h hx).elim⟩,
    fun _ ↦ ⟨univ, isOpen_univ, mem_univ _, hs.mono inter_subset_left⟩⟩

/-- The modified topology. Only neighbourhoods at exceptional points change. -/
@[instance_reducible] def topology (r : Rule) : TopologicalSpace Cube where
  IsOpen s := IsOpen s ∧ ∀ x ∈ exceptions r, x ∈ s → Small r sᶜ
  isOpen_univ := ⟨isOpen_univ, fun _ _ _ ↦ small_of_countable (by simp)⟩
  isOpen_inter _ _ hs ht := by
    refine ⟨hs.1.inter ht.1, fun x hx h ↦ ?_⟩
    rw [compl_inter]
    exact (hs.2 x hx h.1).union (ht.2 x hx h.2)
  isOpen_sUnion S hS := by
    refine ⟨isOpen_sUnion (fun t ht ↦ (hS t ht).1), fun x hx h ↦ ?_⟩
    obtain ⟨s, hs, hm⟩ := mem_sUnion.mp h
    exact ((hS s hs).2 x hx hm).mono (compl_subset_compl.mpr (subset_sUnion_of_mem hs))

/-- The cube with the indicated corner rule. -/
abbrev Space (r : Rule) := WithTopology Cube (topology r)

/-- View an ordinary point in the coarsening. -/
abbrev up (r : Rule) : Cube → Space r := WithTopology.toTopology (topology r)

/-- Recover the coordinates. -/
abbrev down : Space r → Cube := WithTopology.ofTopology

/-- Characterization of opens in the modified topology. -/
theorem isOpen_iff {U : Set (Space r)} :
    IsOpen U ↔ IsOpen (up r ⁻¹' U) ∧
      ∀ x ∈ exceptions r, up r x ∈ U → Small r (up r ⁻¹' U)ᶜ := Iff.rfl

/-- The ordinary cube maps continuously onto the modification. -/
theorem continuous_up : Continuous (up r) := ⟨fun _ h ↦ (isOpen_iff.mp h).1⟩

/-- A neighbourhood of an exceptional point omits only a small set. -/
theorem small_of_mem_nhds {x : Cube} (hx : x ∈ exceptions r) {U : Set (Space r)}
    (h : U ∈ 𝓝 (up r x)) : Small r (up r ⁻¹' U)ᶜ := by
  obtain ⟨s, hs, ho, hm⟩ := mem_nhds_iff.mp h
  exact ((isOpen_iff.mp ho).2 x hx hm).mono (compl_subset_compl.mpr (preimage_mono hs))

/-- A small closed set of the ordinary cube remains closed. -/
theorem closed_down (hs : IsClosed s) (h : Small r s) : IsClosed (down (r := r) ⁻¹' s) := by
  rw [← isOpen_compl_iff, ← preimage_compl]
  refine ⟨hs.isOpen_compl, fun _ _ _ ↦ ?_⟩
  change Small r (sᶜ)ᶜ
  rwa [compl_compl]

instance (r : Rule) : T1Space (Space r) where
  t1 x := by
    have h := closed_down (r := r) (isClosed_singleton (x := down x))
      (small_of_countable (countable_singleton _))
    simpa [Set.preimage, down] using h

instance (r : Rule) : CompactSpace (Space r) :=
  (WithTopology.toTopology_surjective (topology r)).compactSpace continuous_up

/-- Continuous maps from sequential spaces lift to the ordinary topology. -/
theorem continuous_of_sequential {X : Type*} [TopologicalSpace X] [SequentialSpace X]
    {f : X → Space r} (hf : Continuous f) : Continuous (down ∘ f) := by
  rw [continuous_iff_isClosed]
  intro S hS
  apply IsSeqClosed.isClosed
  intro x p hx hxp
  obtain ⟨y, φ, hφ, hy⟩ := SeqCompactSpace.tendsto_subseq (down ∘ f ∘ x)
  have hsub : insert y (range ((down ∘ f ∘ x) ∘ φ)) ⊆ S := by
    refine insert_subset (hS.mem_of_tendsto hy (Eventually.of_forall fun n ↦ hx (φ n))) ?_
    exact range_subset_iff.mpr (fun n ↦ hx (φ n))
  have hc := closed_down (r := r) hy.isCompact_insert_range.isClosed
    (small_of_countable ((countable_range _).insert _))
  exact hsub ((hc.preimage hf).mem_of_tendsto (hxp.comp hφ.tendsto_atTop)
    (Eventually.of_forall fun n ↦ Or.inr (mem_range_self n)))

/-- The fixed-point property survives every corner rule. -/
theorem fixedPointProperty (r : Rule) : FixedPointProperty (Space r) := by
  refine ⟨fun f hf ↦ ?_⟩
  obtain ⟨x, hx⟩ := (fixedPoint_cube (Fin 3)).out _
    (continuous_of_sequential (hf.comp continuous_up))
  exact ⟨up r x, WithTopology.ofTopology_injective (topology r) hx⟩

/-- Nonempty open sets of the unit interval are uncountable. -/
theorem open_uncountable {U : Set I} (ho : IsOpen U) (hu : U.Nonempty) :
    ¬U.Countable := by
  intro hc
  obtain ⟨a, b, hab, hsub⟩ := ho.exists_Ioo_subset hu
  have h : (Ioo (a : ℝ) (b : ℝ)).Countable := by
    refine (hc.image Subtype.val).mono ?_
    intro x hx
    have hx' : x ∈ I := ⟨a.property.1.trans hx.1.le, hx.2.le.trans b.property.2⟩
    exact ⟨⟨x, hx'⟩, hsub ⟨hx.1, hx.2⟩, rfl⟩
  have hcard := Cardinal.mk_le_aleph0_iff.mpr h.to_subtype
  rw [Cardinal.mk_Ioo_real (show (a : ℝ) < b from hab)] at hcard
  exact Cardinal.aleph0_lt_continuum.not_ge hcard

open Function

/-- A fresh coordinate can always be chosen in an ordinary neighbourhood. -/
theorem vary_coordinate {x : Cube} (hx : x ∈ s) (ho : IsOpen s) (i : Fin 3)
    {D : Set I} (hd : D.Countable) : ∃ a ∉ D, update x i a ∈ s := by
  have h : Continuous (update x i) :=
    (continuous_const (y := x)).update i (continuous_id (X := I))
  have hm : x i ∈ update x i ⁻¹' s := by rwa [mem_preimage, update_eq_self]
  obtain ⟨a, ha, hn⟩ := not_subset.mp fun hsub ↦
    open_uncountable (ho.preimage h) ⟨_, hm⟩ (hd.mono hsub)
  exact ⟨a, hn, ha⟩

/-- Thin sets cannot contain any nonempty ordinary open set. -/
theorem Thin.nonempty_diff (hs : Thin s) (ht : IsOpen t) (hne : t.Nonempty) :
    (t \ s).Nonempty := by
  obtain ⟨D, hd, h⟩ := hs.countable_axes
  obtain ⟨x, hx⟩ := hne
  obtain ⟨a, ha, h₁⟩ := vary_coordinate hx ht 0 hd
  obtain ⟨b, hb, h₂⟩ := vary_coordinate h₁ ht 1 hd
  exact ⟨_, h₂, fun hm ↦ (h _ hm 0 1 (by decide)).elim
    (fun h' ↦ ha (by simpa using h')) (fun h' ↦ hb (by simpa using h'))⟩

/-- Every neighbourhood of an exceptional corner meets every nonempty open set. -/
theorem meet_of_exception {x : Cube} (hx : x ∈ exceptions r) {U V : Set (Space r)}
    (hu : U ∈ 𝓝 (up r x)) (hv : IsOpen V) (hne : V.Nonempty) : (U ∩ V).Nonempty := by
  obtain ⟨z, hz⟩ := hne
  obtain ⟨y, hy, hy'⟩ := (small_of_mem_nhds hx hu).1.nonempty_diff
    (hv.preimage continuous_up) ⟨down z, hz⟩
  exact ⟨up r y, not_not.mp hy', hy⟩

/-- The entire modified cube collapses under any map into a Hausdorff space. -/
theorem constant_of_t2 {X : Type*} [TopologicalSpace X] [T2Space X]
    {f : Space r → X} (hf : Continuous f) (x y : Space r) : f x = f y := by
  suffices h : ∀ z, f (up r 0) = f z from (h x).symm.trans (h y)
  intro z
  by_contra h
  obtain ⟨u, v, hu, hv, hm, hn, hd⟩ := t2_separation h
  obtain ⟨t, ht, ht'⟩ := meet_of_exception (x := 0) (r := r) (Or.inl rfl)
    ((hu.preimage hf).mem_nhds hm) (hv.preimage hf) ⟨z, hn⟩
  exact disjoint_left.mp hd ht ht'

end TopologyByExample.PilotCorner
