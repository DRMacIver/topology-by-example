/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.Zigzag.Pieces
import TopologyByExample.Spaces.Zigzag.Cover
import TopologyByExample.Spaces.Zigzag.Local
import TopologyByExample.Operators.TwoPoleTransfers

/-!
# Ultrafilter limits on the twofold suspended zigzag

Every point has a neighbourhood covered by finitely many compact pieces.
Neighbourhoods can be shrunk to have closed trace on every piece. An
ultrafilter limit in the piece carrying the ultrafilter therefore
specialises to every other limit.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public noncomputable section

open Set Filter Topology

namespace TopologyByExample.Zigzag

open TwoPoleExtension

private def circleIn (z : Circle) : Fibre := base (base z)

private theorem circleOpen : IsOpenEmbedding circleIn :=
  openEmbedding.comp openEmbedding

/-- The circle of a vertex embeds in the zigzag. -/
theorem vcEmbedding (i : ℤ) : IsEmbedding (vc i) :=
  (closedEmbedding_v dyadic i).isEmbedding.comp circleOpen.isEmbedding

/-- The circle of an edge embeds in the zigzag. -/
theorem ecEmbedding (i : ℤ) : IsEmbedding (ec i) :=
  (openEmbedding_e dyadic i).isEmbedding.comp circleOpen.isEmbedding

/-- Each point is distinguished already by its copy and the topology of the fibre. -/
theorem t0 : T0Space Space := by
  have : T0Space Fibre := TwoPoleExtension.t0Space_iff.mpr
    (TwoPoleExtension.t0Space_iff.mpr inferInstance)
  constructor
  rintro (⟨i, x⟩ | ⟨i, x⟩) y h
  · have hv := closedEmbedding_v dyadic i
    obtain ⟨z, rfl⟩ := (h.mem_closed_iff hv.isClosed_range).mp (mem_range_self x)
    exact congrArg (v i) (hv.isEmbedding.inseparable_iff.mp h).eq
  have he := openEmbedding_e dyadic i
  obtain ⟨z, rfl⟩ := (h.mem_open_iff he.isOpen_range).mp (mem_range_self x)
  exact congrArg (e i) (he.isEmbedding.inseparable_iff.mp h).eq

/-- All pieces are compact, including the circle pieces. -/
theorem Piece.compact {P : Set Space} (hp : Piece P) : IsCompact P := by
  cases hp with
  | vc i => exact isCompact_range (vcEmbedding i).continuous
  | ec i => exact isCompact_range (ecEmbedding i).continuous
  | _ => exact isCompact_singleton

private def parts (j : Fibre → Space) : Option (Bool ⊕ Bool) → Set Space
  | none => range (j ∘ circleIn)
  | some (.inl b) => {j (base (pole b))}
  | some (.inr b) => {j (pole b)}

private theorem parts_cover (j : Fibre → Space) (x : Fibre) :
    ∃ b, j x ∈ parts j b := by
  rcases x with (z | b) | b
  · exact ⟨none, mem_range_self z⟩
  · exact ⟨some (.inl b), rfl⟩
  · exact ⟨some (.inr b), rfl⟩

private def spread (i : ℤ) (U : Set Fibre) : Set Space := {z | match z with
  | v j x => j = i ∧ x ∈ U
  | e j x => j = i ∧ x ∈ U ∨ j + 1 = i ∧ dyadic x ∈ U}

private theorem spread_open (i : ℤ) {U : Set Fibre} (hu : IsOpen U) :
    IsOpen (spread i U) := by
  convert vertex_set_open dyadic i hu using 1
  ext z
  cases z <;> rfl

/-- A vertex and its two incident edges form a neighbourhood made of finitely
many pieces. -/
theorem locallyFinitePieces (x : Space) :
    ∃ S : Set (Set Space), S.Finite ∧ (∀ P ∈ S, Piece P) ∧ ⋃₀ S ∈ 𝓝 x := by
  obtain ⟨i, hi⟩ : ∃ i, x ∈ spread i univ := by
    cases x with
    | v i _ => exact ⟨i, rfl, trivial⟩
    | e i _ => exact ⟨i, .inl ⟨rfl, trivial⟩⟩
  refine ⟨range (parts (v i)) ∪ (range (parts (e i)) ∪ range (parts (e (i - 1)))),
    (finite_range _).union ((finite_range _).union (finite_range _)), ?_, ?_⟩
  · have he (k : ℤ) : ∀ P ∈ range (parts (e k)), Piece P := by
      rintro _ ⟨(_ | (b | b)), rfl⟩
      · exact .ec k
      · exact .ei k b
      · exact .eo k b
    rintro P (hp | hp | hp)
    · rcases hp with ⟨(_ | (b | b)), rfl⟩
      · exact .vc i
      · exact .vi i b
      · exact .vo i b
    · exact he i P hp
    · exact he (i - 1) P hp
  refine mem_of_superset ((spread_open i isOpen_univ).mem_nhds hi) ?_
  rintro (⟨k, z⟩ | ⟨k, z⟩) hz
  · obtain ⟨b, hb⟩ := parts_cover (v i) z
    have h : k = i := hz.1
    subst k
    exact mem_sUnion.mpr ⟨_, .inl (mem_range_self b), hb⟩
  obtain ⟨b, hb⟩ := parts_cover (e k) z
  rcases hz with ⟨rfl, _⟩ | ⟨hk, _⟩
  · exact mem_sUnion.mpr ⟨_, .inr (.inl (mem_range_self b)), hb⟩
  rw [show k = i - 1 by omega] at hb ⊢
  exact mem_sUnion.mpr ⟨_, .inr (.inr (mem_range_self b)), hb⟩

private theorem fibre_shrink {U : Set Fibre} (ho : IsOpen U) {x : Fibre} (hx : x ∈ U) :
    ∃ V ∈ 𝓝 x, V ⊆ U ∧ IsClosed (circleIn ⁻¹' V) := by
  rcases x with (z | b) | b
  · obtain ⟨K, hk, hc, hs⟩ := exists_mem_nhds_isClosed_subset
      ((ho.preimage circleOpen.continuous).mem_nhds (show z ∈ circleIn ⁻¹' U from hx))
    exact ⟨_, circleOpen.isOpenMap.image_mem_nhds hk, image_subset_iff.mpr hs,
      by rwa [preimage_image_eq _ circleOpen.injective]⟩
  · refine ⟨U, ho.mem_nhds hx, Subset.rfl, ?_⟩
    rw [eq_univ_of_forall (s := circleIn ⁻¹' U) (fun y ↦ ho.1.2 b hx y)]
    exact isClosed_univ
  refine ⟨U, ho.mem_nhds hx, Subset.rfl, ?_⟩
  rw [eq_univ_of_forall (s := circleIn ⁻¹' U) (fun y ↦ ho.2 b hx (base y))]
  exact isClosed_univ

private theorem closed_if (p : Prop) {A : Set Circle} (ha : IsClosed A) :
    IsClosed {x | p ∧ x ∈ A} := by
  by_cases h : p <;> simp [h, ha]

private theorem closed_traces {U : Set Space} (ho : IsOpen U) {x : Space} (hx : x ∈ U) :
    ∃ V ∈ 𝓝 x, V ⊆ U ∧ (∀ i, IsClosed (vc i ⁻¹' V)) ∧ ∀ i, IsClosed (ec i ⁻¹' V) := by
  cases x with
  | e i z =>
    obtain ⟨W, hw, hs, hc⟩ := fibre_shrink (ho.2.1 i) hx
    refine ⟨e i '' W, (openEmbedding_e dyadic i).isOpenMap.image_mem_nhds hw,
      image_subset_iff.mpr hs, fun j ↦ ?_, fun j ↦ ?_⟩
    · simp [preimage, vc]
    · by_cases h : i = j
      · subst j
        simpa [preimage, ec, circleIn] using hc
      · simp [preimage, ec, h]
  | v i z =>
    obtain ⟨W, hw, hs, hc⟩ := fibre_shrink (ho.1 i) hx
    refine ⟨spread i W, ?_, ?_, fun j ↦ closed_if (j = i) hc, fun j ↦ ?_⟩
    · obtain ⟨D, hd, hd', hz⟩ := mem_nhds_iff.mp hw
      refine mem_of_superset ((spread_open i hd').mem_nhds ⟨rfl, hz⟩) ?_
      rintro (⟨k, a⟩ | ⟨k, a⟩) h
      · exact ⟨h.1, hd h.2⟩
      exact Or.imp (fun h ↦ ⟨h.1, hd h.2⟩) (fun h ↦ ⟨h.1, hd h.2⟩) h
    · rintro (⟨k, a⟩ | ⟨k, a⟩) h
      · obtain ⟨rfl, ha⟩ := h
        exact hs ha
      rcases h with ⟨rfl, ha⟩ | ⟨rfl, ha⟩
      · exact ho.2.2.1 k a (hs ha)
      · exact ho.2.2.2 k a (hs ha)
    · exact (closed_if (j = i) hc).union (closed_if (j + 1 = i) (hc.preimage sq.continuous))

/-- A limit in the piece carrying an ultrafilter specialises to every other limit. -/
theorem Piece.refines {P : Set Space} (hp : Piece P) {u : Ultrafilter Space} (hu : P ∈ u)
    {x y : Space} (hx : ↑u ≤ 𝓝 x) (hy : ↑u ≤ 𝓝 y) (h : y ∈ P) : y ⤳ x := by
  refine specializes_iff_forall_open.mpr fun U ho hxU ↦ ?_
  obtain ⟨V, hv, hs, hv', he'⟩ := closed_traces ho hxU
  apply hs
  have hc : y ∈ closure (V ∩ P) := mem_closure_iff_nhds.mpr fun W hw ↦
    nonempty_of_mem (inter_mem (hy hw) (inter_mem (hx hv) hu))
  have circle (j : Circle → Space) (hj : IsEmbedding j) (hj' : IsClosed (j ⁻¹' V))
      (hm : y ∈ range j) (hl : y ∈ closure (V ∩ range j)) : y ∈ V := by
    obtain ⟨a, rfl⟩ := hm
    apply hj.isInducing.isClosed_iff'.mp hj' a
    rwa [image_preimage_eq_inter_range]
  cases hp with
  | vc i => exact circle _ (vcEmbedding i) (hv' i) h hc
  | ec i => exact circle _ (ecEmbedding i) (he' i) h hc
  | _ =>
    obtain ⟨z, hz, hz'⟩ := Filter.nonempty_of_mem (inter_mem (hx hv) hu)
    exact (mem_singleton_iff.mp h).trans (mem_singleton_iff.mp hz').symm ▸ hz

end TopologyByExample.Zigzag
