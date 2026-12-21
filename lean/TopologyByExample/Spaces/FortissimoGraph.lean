/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.FortissimoChain
public import TopologyByExample.Theorems.GridProperties
public import Mathlib.Topology.Connected.LocallyPathConnected
import TopologyByExample.Theorems.LeafBundle032

/-!
# The complete directed graph on the Fortissimo space

An ordered edge is an isolated common generalization of its two endpoints.
The stars of open vertex sets are connected, and the loop at each vertex
prevents it from entering the interior of the closure of a star omitting it.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public section

open Set Topology TopologicalSpace Filter

namespace TopologyByExample.FortissimoGraph

/-- The vertex space. -/
abbrev F := FortissimoChain.Lower

/-- Vertices and directed edges, including loops. -/
inductive Point
  /-- Vertex. -/
  | vertex (x : F)
  /-- Edge from the first vertex to the second. -/
  | edge (x y : F)

open Point

instance : Nonempty Point := ⟨vertex Fortissimo.point⟩

open Cardinal in
/-- The graph has one edge for every ordered pair of vertices. -/
theorem cardinal : #Point = ℵ₁ := by
  let e : F ⊕ (F × F) ≃ Point :=
    { toFun := Sum.elim vertex (Function.uncurry edge)
      invFun := fun z ↦ match z with
        | vertex x => .inl x
        | edge x y => .inr (x, y)
      left_inv := by rintro (x | ⟨x, y⟩) <;> rfl
      right_inv := by rintro (x | ⟨x, y⟩) <;> rfl }
  rw [← mk_congr e, mk_sum, mk_prod, FortissimoCardinalities.alephOne_cardinal]
  simp only [lift_id, mul_eq_self (aleph0_le_aleph 1), add_eq_self (aleph0_le_aleph 1)]

instance : TopologicalSpace Point where
  IsOpen U := IsOpen (vertex ⁻¹' U) ∧
    ∀ x y, vertex x ∈ U ∨ vertex y ∈ U → edge x y ∈ U
  isOpen_univ := ⟨isOpen_univ, fun _ _ _ ↦ trivial⟩
  isOpen_inter _ _ hu hv := by
    refine ⟨hu.1.inter hv.1, fun x y h ↦ ⟨hu.2 x y ?_, hv.2 x y ?_⟩⟩
    · exact h.imp And.left And.left
    · exact h.imp And.right And.right
  isOpen_sUnion S hs := by
    refine ⟨?_, fun x y h ↦ ?_⟩
    · rw [preimage_sUnion]
      exact isOpen_biUnion fun s h ↦ (hs s h).1
    rcases h with ⟨U, hu, hx⟩ | ⟨U, hu, hy⟩
    · exact ⟨U, hu, (hs U hu).2 x y (.inl hx)⟩
    · exact ⟨U, hu, (hs U hu).2 x y (.inr hy)⟩

private def star (V : Set F) : Set Point := {q | match q with
  | vertex x => x ∈ V
  | edge x y => x ∈ V ∨ y ∈ V}

private theorem star_open {V : Set F} (h : IsOpen V) : IsOpen (star V) :=
  ⟨h, fun _ _ hxy ↦ hxy⟩

private theorem star_sub {V : Set F} {U : Set Point} (hu : IsOpen U)
    (hv : V ⊆ vertex ⁻¹' U) : star V ⊆ U := by
  rintro (x | ⟨a, b⟩) h
  · exact hv h
  · exact hu.2 _ _ (Or.imp (fun h ↦ hv h) (fun h ↦ hv h) h)

private theorem edge_open (x y : F) : IsOpen ({edge x y} : Set Point) :=
  ⟨by simp [show vertex ⁻¹' {edge x y} = ∅ by ext; simp], by simp⟩

/-- The loop at the distinguished point is isolated. -/
theorem isolated : HasIsolatedPoint Point :=
  ⟨_, edge_open Fortissimo.point Fortissimo.point⟩

/-- The vertex space is closed and has its original topology. -/
theorem embedding : IsClosedEmbedding vertex := by
  refine IsClosedEmbedding.of_continuous_injective_isClosedMap
    (continuous_def.mpr fun _ h ↦ h.1) (fun _ _ h ↦ vertex.inj h) ?_
  intro V hv
  refine isOpen_compl_iff.mp ⟨?_, by simp⟩
  rw [preimage_compl, preimage_image_eq _ (show Function.Injective vertex from
    fun _ _ h ↦ vertex.inj h)]
  exact hv.isOpen_compl

/-- Vertex singletons are closed and edge singletons are open. -/
theorem td : TDSpace Point := by
  constructor
  rintro (x | ⟨x, y⟩)
  · simpa only [image_singleton] using
      (embedding.isClosedMap _ (isClosed_singleton (x := x))).isLocallyClosed
  · exact (edge_open x y).isLocallyClosed

private theorem incident (x y : F) : edge x y ⤳ vertex x ∧ edge x y ⤳ vertex y :=
  ⟨specializes_iff_forall_open.mpr fun _ hu h ↦ hu.2 x y (.inl h),
   specializes_iff_forall_open.mpr fun _ hu h ↦ hu.2 x y (.inr h)⟩

private theorem star_connected {V : Set F} {x : F} (hx : x ∈ V) : IsPathConnected (star V) := by
  have hv (y : F) (hy : y ∈ V) : JoinedIn (star V) (vertex x) (vertex y) := by
    have h : edge x y ∈ star V := Or.inl hx
    exact ((incident x y).1.joinedIn h hx).symm.trans ((incident x y).2.joinedIn h hy)
  refine ⟨vertex x, hx, ?_⟩
  rintro (y | ⟨a, b⟩) h
  · exact hv y h
  · rcases (show a ∈ V ∨ b ∈ V from h) with ha | hb
    · exact (hv a ha).trans ((incident a b).1.joinedIn h ha).symm
    · exact (hv b hb).trans ((incident a b).2.joinedIn h hb).symm

/-- The whole space is the star of the vertex set. -/
theorem pathConnected : PathConnectedSpace Point := by
  have h : star univ = univ := by ext q; cases q <;> simp [star]
  rw [pathConnectedSpace_iff_univ, ← h]
  exact star_connected (mem_univ Fortissimo.point)

/-- Stars and edge singletons form a path connected open basis. -/
theorem locallyPathConnected : LocallyPathConnectedSpace Point := by
  refine ⟨fun q ↦ hasBasis_iff.mpr fun W ↦ ⟨fun hw ↦ ?_,
    fun ⟨_, h, hsub⟩ ↦ mem_of_superset h.1 hsub⟩⟩
  obtain ⟨U, hsub, hu, h⟩ := mem_nhds_iff.mp hw
  cases q with
  | vertex x =>
    exact ⟨star (vertex ⁻¹' U), ⟨(star_open hu.1).mem_nhds h,
      star_connected (show x ∈ vertex ⁻¹' U from h)⟩, (star_sub hu Subset.rfl).trans hsub⟩
  | edge x y =>
    exact ⟨_, ⟨(edge_open x y).mem_nhds rfl, isPathConnected_singleton _⟩,
      singleton_subset_iff.mpr (hsub h)⟩

/-- Isolated edges and the Hausdorff vertex subspace distinguish points. -/
theorem t0 : T0Space Point := by
  refine (t0Space_iff_inseparable Point).mpr fun z w h ↦ ?_
  cases z with
  | edge x y => exact (h.symm.specializes.mem_open (edge_open x y) rfl : w = edge x y).symm
  | vertex x =>
    cases w with
    | edge a b => exact h.specializes.mem_open (edge_open a b) rfl
    | vertex y => exact congrArg vertex (embedding.isInducing.inseparable_iff.mp h).eq

private theorem forced {U : Set Point} {x y : F} (h : edge x y ∈ interior (closure U)) :
    edge x y ∈ U := by
  obtain ⟨z, rfl, hz⟩ := mem_closure_iff.mp (interior_subset h) _ (edge_open x y) rfl
  exact hz

/-- Every vertex has a private loop. Every vertex is incident to at least
two edges, so individual edges also give regular open sets. -/
theorem semiregular : SemiregularSpace Point := by
  constructor
  refine isTopologicalBasis_of_isOpen_of_nhds (fun s hs ↦ ?_) ?_
  · rw [← (show interior (closure s) = s from hs)]
    exact isOpen_interior
  intro q U h hu
  cases q with
  | vertex x =>
    let V := vertex ⁻¹' U
    refine ⟨star V, ?_, h, star_sub hu Subset.rfl⟩
    refine Subset.antisymm ?_ (interior_maximal subset_closure (star_open hu.1))
    intro z hz
    cases z with
    | edge a b => exact forced hz
    | vertex a =>
      exact (show a ∈ V ∨ a ∈ V from forced
        ((incident a a).1.mem_open isOpen_interior hz)).elim id id
  | edge x y =>
    refine ⟨{edge x y}, ?_, rfl, singleton_subset_iff.mpr h⟩
    refine Subset.antisymm ?_ (interior_maximal subset_closure (edge_open x y))
    intro z hz
    cases z with
    | edge a b => exact forced hz
    | vertex a =>
      have := FortissimoCardinalities.alephOne_uncountable
      obtain ⟨b, hb⟩ := exists_ne y
      have he : edge a b = edge x y := forced ((incident a b).1.mem_open isOpen_interior hz)
      exact (hb (edge.inj he).2).elim

/-- An irreducible closed set either has an isolated generic point or lies
entirely in the Hausdorff vertex space. -/
theorem quasiSober : QuasiSober Point := by
  constructor
  intro S hs hc
  by_cases he : ∃ a b, edge a b ∈ S
  · obtain ⟨a, b, hab⟩ := he
    refine ⟨edge a b, (isGenericPoint_iff_forall_closed hc hab).mpr ?_⟩
    intro T ht ht' x hx
    by_contra hn
    obtain ⟨w, _, hw, hw'⟩ := hs.2 _ _ (edge_open a b) ht.isOpen_compl
      ⟨_, hab, rfl⟩ ⟨_, hx, hn⟩
    exact hw' ((show w = edge a b from hw).symm ▸ ht')
  have sub (w : Point) (hw : w ∈ S) : ∃ x, vertex x = w := by
    cases w with
    | vertex x => exact ⟨x, rfl⟩
    | edge a b => exact (he ⟨a, b, hw⟩).elim
  obtain ⟨w, hw⟩ := hs.nonempty
  obtain ⟨x, rfl⟩ := sub w hw
  refine ⟨vertex x, (isGenericPoint_iff_forall_closed hc hw).mpr ?_⟩
  intro T _ hx y hy
  obtain ⟨z, rfl⟩ := sub y hy
  by_cases h : x = z
  · exact h ▸ hx
  obtain ⟨A, B, ha, hb, hxa, hzb, hd⟩ := t2_separation h
  obtain ⟨q, hq, hqa, hqb⟩ := hs.2 _ _ (star_open ha) (star_open hb)
    ⟨_, hw, hxa⟩ ⟨_, hy, hzb⟩
  obtain ⟨v, rfl⟩ := sub q hq
  exact (disjoint_left.mp hd (show v ∈ A from hqa) hqb).elim

/-- The decreasing bases of vertex neighbourhoods lift to decreasing
bases of stars. -/
theorem wellBased : RadialMore.WellBased Point := by
  constructor
  rintro (x | ⟨a, b⟩)
  · obtain ⟨I, hI, lo, wf, B, hB⟩ := RadialMore.fort.out x
    have mono : Monotone star := by
      intro U V h q hq
      cases q with
      | vertex x => exact h hq
      | edge a b => exact Or.imp (fun ha ↦ h ha) (fun hb ↦ h hb) hq
    refine ⟨I, hI, lo, wf, star ∘ B, hasBasis_iff.mpr ?_, mono.comp_antitone hB.antitone⟩
    intro U
    constructor
    · intro hu
      obtain ⟨V, hv, hvo, hx⟩ := mem_nhds_iff.mp hu
      obtain ⟨i, hi⟩ := hB.mem_iff.mp (hvo.1.mem_nhds (show x ∈ vertex ⁻¹' V from hx))
      exact ⟨i, trivial, (star_sub hvo hi).trans hv⟩
    · rintro ⟨i, -, hi⟩
      obtain ⟨V, hv, hvo, hx⟩ := mem_nhds_iff.mp (hB.mem_iff.mpr ⟨i, Subset.rfl⟩)
      exact mem_nhds_iff.mpr ⟨_, (mono hv).trans hi, star_open hvo, hx⟩
  · rw [(isOpen_singleton_iff_nhds_eq_pure _).mp (edge_open a b)]
    exact RadialMore.based_countable _

/-- All compact tests see only finitely many vertices. -/
theorem not_generated : ¬CompactlyGeneratedSpace Point := by
  intro h
  let A : Set F := {Fortissimo.point}ᶜ
  have hc : IsClosed (vertex '' A) := by
    rw [CompactlyCoherentSpace.isClosed_iff]
    intro K hK
    have hf := AnticompactSpace.finite_of_isCompact _ (embedding.isCompact_preimage hK)
    have he : K ∩ vertex '' A = vertex '' ((vertex ⁻¹' K) ∩ A) := by
      ext z
      constructor
      · rintro ⟨hz, x, hx, rfl⟩
        exact ⟨x, ⟨hz, hx⟩, rfl⟩
      · rintro ⟨x, ⟨hx, ha⟩, rfl⟩
        exact ⟨hx, x, ha, rfl⟩
    rw [← Subtype.preimage_coe_inter_self, inter_comm, he]
    exact (embedding.isClosedMap _ (hf.inter_of_left A).isClosed).preimage_val
  have hh := hc.preimage embedding.continuous
  rw [preimage_image_eq _ embedding.injective] at hh
  have := FortissimoCardinalities.alephOne_uncountable
  exact Fortissimo.not_isOpen_singleton_point (X := FortissimoCardinalities.AlephOne)
    (isClosed_compl_iff.mp hh)

end TopologyByExample.FortissimoGraph
