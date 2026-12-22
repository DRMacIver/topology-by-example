/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.AlphaProperties
public import TopologyByExample.Theorems.Anchor
public import TopologyByExample.Theorems.PatchCone
public import TopologyByExample.Theorems.ThreeTips
import all TopologyByExample.Theorems.AlphaProperties
import all TopologyByExample.Theorems.ThreePaths

/-!
# The α₁ property of three extensions

For the diagonal argument it suffices to refine the neighbourhoods by a
decreasing sequence of sets each meeting every sequence converging to the
point. In the anchored extension the projection preserves convergent
sequences, so we can pull such sets back from the original space.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public section

open Set Filter Topology TopologicalSpace

namespace TopologyByExample

variable {X Y : Type} [TopologicalSpace X] [TopologicalSpace Y]

namespace Alpha

private def DiagonalAt (x : X) : Prop :=
  ∃ U : ℕ → Set X, Antitone U ∧
    (∀ V, IsOpen V → x ∈ V → ∃ n, U n ⊆ V) ∧
    ∀ n (u : ℕ → X), Tendsto u atTop (𝓝 x) → ∃ k, u k ∈ U n

private theorem diagonalAt_first [FirstCountableTopology X] (x : X) : DiagonalAt x := by
  obtain ⟨U, hu⟩ := (𝓝 x).exists_antitone_basis
  exact ⟨U, hu.antitone, fun V hv hx ↦ hu.mem_iff.mp (hv.mem_nhds hx),
    fun n u ht ↦ (ht.eventually (eventually_mem_set.mpr (hu.mem n))).exists⟩

private theorem DiagonalAt.image {i : X → Y} (hi : IsOpenEmbedding i) {x : X}
    (h : DiagonalAt x) : DiagonalAt (i x) := by
  obtain ⟨U, ha, hr, ht⟩ := h
  refine ⟨fun n ↦ i '' U n, fun _ _ h ↦ image_mono (ha h), ?_, ?_⟩
  · intro V hv hx
    obtain ⟨n, hn⟩ := hr _ (hv.preimage hi.continuous) hx
    exact ⟨n, image_subset_iff.mpr hn⟩
  intro n u hu
  obtain ⟨N, hN⟩ := eventually_atTop.mp (hu.eventually
    (hi.isOpen_range.eventually_mem (mem_range_self x)))
  choose v hv using fun k ↦ hN (k + N) (Nat.le_add_left _ _)
  have ht' : Tendsto v atTop (𝓝 x) := hi.tendsto_nhds_iff.mpr
    ((hu.comp (tendsto_add_atTop_nat N)).congr (fun k ↦ (hv k).symm))
  obtain ⟨k, hk⟩ := ht n v ht'
  exact ⟨k + N, v k, hk, hv k⟩

private theorem finite_sdiff_of_meets {x : X} {A U : Set X} (ha : Converges x A)
    (hu : ∀ u : ℕ → X, Tendsto u atTop (𝓝 x) → ∃ k, u k ∈ U) : (A \ U).Finite := by
  by_contra hi
  let e := Set.Infinite.natEmbedding _ hi
  let u : ℕ → X := Subtype.val ∘ e
  have hi' : Function.Injective u := Subtype.val_injective.comp e.injective
  have ht : Tendsto u atTop (𝓝 x) := by
    apply tendsto_nhds.mpr
    intro V hv hx
    have he := ((ha _ (hv.mem_nhds hx)).preimage hi'.injOn).eventually_cofinite_notMem
    rw [Nat.cofinite_eq_atTop] at he
    exact he.mono fun n hn ↦ by_contra fun h ↦ hn ⟨(e n).property.1, h⟩
  obtain ⟨k, hk⟩ := hu u ht
  exact (e k).property.2 hk

private theorem one_of_diagonal (h : ∀ x : X, DiagonalAt x) : Space .one X := by
  constructor
  intro x s hs _
  obtain ⟨U, ha, hr, ht⟩ := h x
  let A := ⋃ n, s n ∩ U n
  have hsub : A ⊆ ⋃ n, s n := iUnion_mono fun _ ↦ inter_subset_left
  have hfin (n : ℕ) : (s n \ A).Finite := by
    refine (finite_sdiff_of_meets (hs n).2.2 (ht n)).subset fun z hz ↦ ⟨hz.1, ?_⟩
    exact fun h ↦ hz.2 (mem_iUnion.mpr ⟨n, hz.1, h⟩)
  refine ⟨A, hsub, (countable_iUnion fun n ↦ (hs n).1).mono hsub,
    ((hs 0).2.1.sdiff (hfin 0)).mono
      (fun _ hz ↦ by by_contra k; exact hz.2 ⟨hz.1, k⟩), ?_, hfin⟩
  intro V hv
  obtain ⟨W, hw, ho, hx⟩ := mem_nhds_iff.mp hv
  obtain ⟨N, hn⟩ := hr W ho hx
  refine ((finite_Iio N).biUnion (t := fun n ↦ s n \ V) fun n _ ↦
    (hs n).2.2 V hv).subset ?_
  rintro z ⟨hz, hzv⟩
  obtain ⟨n, hzn, hzu⟩ := mem_iUnion.mp hz
  exact mem_iUnion₂.mpr ⟨n, lt_of_not_ge (fun h ↦ hzv (hw (hn (ha h hzu)))), hzn, hzv⟩

end Alpha

namespace Anchor

variable (o : X) [T2Space X] [FirstCountableTopology X]

private theorem seqContinuous_down : SeqContinuous (down o) := by
  have : FirstCountableTopology (OnePoint ℕ) := by
    constructor
    intro y
    cases y with
    | coe n => rw [OnePoint.nhds_coe_eq]; infer_instance
    | infty =>
      rw [OnePoint.nhds_infty_eq, coclosedCompact_eq_cocompact, cocompact_eq_cofinite]
      infer_instance
  intro u x hu
  exact (OnePoint.continuous_iff_from_nat _).mp
    (continuous_down o (OnePoint.continuousMapMkNat u x hu).continuous)

private theorem diagonalAt (z : Space o) : Alpha.DiagonalAt z := by
  cases z with
  | inl x => exact (Alpha.diagonalAt_first x).image (old_embedding o)
  | inr D =>
    let P : Set (Space o) := {z | Sum.elim (fun _ ↦ True) (fun E : Index X ↦ E.val ⊆ D.val) z}
    have hp : IsOpen P := by
      refine ⟨isOpen_univ, fun E he ↦ ⟨trivial, ?_, fun F hf ↦ hf.trans he⟩⟩
      change (closure (E.val \ univ)).Countable
      simp
    obtain ⟨U, hu⟩ := (𝓝 o).exists_antitone_basis
    refine ⟨fun n ↦ P ∩ down o ⁻¹' U n,
      fun _ _ h ↦ inter_subset_inter_right _ (preimage_mono (hu.antitone h)), ?_, ?_⟩
    · intro V hv hz
      obtain ⟨ho, _, ht⟩ := hv.2 D hz
      obtain ⟨n, hn⟩ := hu.mem_iff.mp (hv.1.mem_nhds ho)
      refine ⟨n, ?_⟩
      rintro (x | E) ⟨h, h'⟩
      · exact hn h'
      · exact ht E h
    intro n u ht
    have he := ht.eventually (hp.eventually_mem (show tip o D ∈ P from Subset.rfl))
    have hd : Tendsto (down o ∘ u) atTop (𝓝 o) := seqContinuous_down o ht
    exact (he.and (hd.eventually (eventually_mem_set.mpr (hu.mem n)))).exists

/-- Adding the points indexed by countable sets preserves α₁ for first-countable
Hausdorff spaces. -/
theorem alphaOne : Alpha.Space .one (Space o) :=
  Alpha.one_of_diagonal (diagonalAt o)

end Anchor

namespace PatchCone

private theorem diagonalAt_base (f : C(Y, X)) (x : X) (h : Alpha.DiagonalAt x) :
    Alpha.DiagonalAt (base f x) := by
  have hi := (open_side f).isOpenEmbedding_subtypeVal
  have hx : base f x ∈ side f := by intro h; cases h
  refine Alpha.DiagonalAt.image hi (x := ⟨_, hx⟩) ?_
  obtain ⟨U, ha, hr, ht⟩ := h
  refine ⟨fun n ↦ proj f ⁻¹' U n, fun _ _ h ↦ preimage_mono (ha h), ?_, ?_⟩
  · intro V hv hxv
    have hv' := hi.isOpenMap _ hv
    obtain ⟨n, hn⟩ := hr _ (hv'.preimage (continuous_base f)) (mem_image_of_mem _ hxv)
    exact ⟨n, fun z hz ↦ Subtype.val_injective.mem_set_image.mp
      ((proj_specializes f z).mem_open hv' (hn hz))⟩
  intro n u hu
  exact ht n (proj f ∘ u) (((proj f).continuous.tendsto _).comp hu)

private theorem diagonalAt_apex (f : C(Y, X)) : Alpha.DiagonalAt (apex f) := by
  have hx : apex f ∈ (range (base f))ᶜ := by rintro ⟨_, h⟩; cases h
  refine ⟨fun _ ↦ (range (base f))ᶜ, antitone_const, ?_, fun _ u h ↦
    (h.eventually ((closed_base f).isOpen_compl.eventually_mem hx)).exists⟩
  intro V hv ha
  refine ⟨0, ?_⟩
  rintro (_ | (x | e)) h
  · exact ha
  · exact (h (mem_range_self x)).elim
  · exact hv.2.2.1 ha e

/-- The cone on any map between two anchored extensions of first-countable
Hausdorff spaces satisfies α₁. -/
theorem alphaOne [T2Space X] [FirstCountableTopology X] [T2Space Y] [FirstCountableTopology Y]
    {o : X} {e : Y} (f : C(Anchor.Space e, Anchor.Space o)) :
    Alpha.Space .one (Space f) := by
  apply Alpha.one_of_diagonal
  rintro (_ | (x | y))
  · exact diagonalAt_apex f
  · exact diagonalAt_base f x (Anchor.diagonalAt o x)
  · exact (Anchor.diagonalAt e y).image (bridge_embedding f)

end PatchCone

namespace ThreeTips

variable (f : X → ℝ)

private theorem diagonalAt_tail (hf : Continuous f) (b : Bool) :
    Alpha.DiagonalAt (tip f (some b)) := by
  refine ⟨fun n ↦ tailSet f b n, ?_, ?_, fun n u h ↦
    (h.eventually ((open_tail f hf b n).eventually_mem (mem_insert _ _))).exists⟩
  · intro n m h
    exact insert_subset_insert (image_mono fun x hx ↦
      ⟨(Nat.cast_le.mpr h).trans_lt hx.1, hx.2⟩)
  intro V hv he
  obtain ⟨r, hr⟩ := hv.2.2 b he
  obtain ⟨n, hn⟩ := exists_nat_gt r
  exact ⟨n, insert_subset he (image_subset_iff.mpr fun x hx ↦ hr x (hn.trans hx.1) hx.2)⟩

/-- The three-point extension of a first-countable Hausdorff space satisfies α₁. -/
theorem alphaOne [T2Space X] [FirstCountableTopology X] (hf : Continuous f) :
    Alpha.Space .one (Space f) := by
  apply Alpha.one_of_diagonal
  rintro (x | (_ | b))
  · exact (Alpha.diagonalAt_first x).image (old_embedding f)
  · refine ⟨fun _ ↦ {tip f none}, antitone_const,
      fun _ _ hx ↦ ⟨0, singleton_subset_iff.mpr hx⟩, ?_⟩
    intro _ u hu
    by_contra! h
    exact isSeqClosed_compl_none f h hu rfl
  · exact diagonalAt_tail f hf b

end ThreeTips

end TopologyByExample
