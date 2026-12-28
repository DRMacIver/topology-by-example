/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.OpenProblems.Resolved.TransfiniteGapWordDescent
import Mathlib.Tactic

/-!
# Binary graph stages preserve the signed axis test

This file was written by GPT-6.3 Astra (OpenAI's AI model) working under the
direction of Deklan Webster.
-/

@[expose] public noncomputable section

namespace TopologyByExample.OpenProblems.Resolved.GapProduct

open Set Filter Topology TopologicalSpace
open scoped unitInterval

namespace Join
open Set Topology
open scoped unitInterval

variable {X J : Type} [TopologicalSpace X] (f : X → Z) (S : Labels Bit) (T : Labels J)

/-- A signed coordinate for the binary side and weights for the fine side. -/
abbrev Room (J : Type) := ℝ × (J → ℝ)

/-- The binary vertices have opposite signs. -/
def low (J : Type) (i : Bit) : Room J := (if i = 0 then -1 else 1, 0)

/-- The fine vertices have disjoint supports. -/
def high (j : J) : Room J := by
  classical
  exact (0, fun k ↦ if k = j then 1 else 0)

/-- A segment joining the two types of vertices. -/
def segment (i : Bit) (j : J) (t : I) : Room J :=
  (1 - (t : ℝ)) • low J i + (t : ℝ) • high j

/-- Initial vertex. -/
theorem start (i : Bit) (j : J) : segment i j 0 = low J i := by simp [segment]

/-- Final vertex. -/
theorem finish (i : Bit) (j : J) : segment i j 1 = high j := by simp [segment]

/-- The straight segment is continuous. -/
theorem continuous_segment (i : Bit) (j : J) : Continuous (segment i j) := by
  unfold segment
  fun_prop

/-- The graph over z. -/
def graph (z : Z) : Set (Room J) :=
  {v | ∃ i j, z ∈ S.sets i ∧ z ∈ T.sets j ∧ v ∈ range (segment i j)}

/-- Every permitted binary vertex occurs. -/
theorem low_mem {z : Z} {i : Bit} (h : z ∈ S.sets i) : low J i ∈ graph S T z :=
  ⟨i, T.pick z, h, T.mem z, 0, start _ _⟩

/-- Every permitted fine vertex occurs. -/
theorem high_mem {z : Z} {j : J} (h : z ∈ T.sets j) : high j ∈ graph S T z :=
  ⟨S.pick z, j, S.mem z, h, 1, finish _ _⟩

/-- Any point is joined to a fixed binary vertex by at most two segments. -/
theorem graph_connected (z : Z) : IsPreconnected (graph S T z) := by
  apply isPreconnected_of_forall (low J (S.pick z))
  rintro v ⟨i, j, hi, hj, hv⟩
  refine ⟨range (segment (S.pick z) j) ∪ range (segment i j),
    union_subset (fun _ h ↦ ⟨_, _, S.mem z, hj, h⟩) (fun _ h ↦ ⟨_, _, hi, hj, h⟩),
    .inl ⟨0, start _ _⟩, .inr hv, ?_⟩
  exact IsPreconnected.union (high j) ⟨1, finish _ _⟩ ⟨1, finish _ _⟩
    (isPreconnected_range (continuous_segment _ _)) (isPreconnected_range (continuous_segment _ _))

/-- The total space of the new stage. -/
def total : Set (X × Room J) := {p | p.2 ∈ graph S T (f p.1)}

/-- Base points over which the whole edge is available. -/
def domain (i : Bit) (j : J) : Set X := f ⁻¹' (S.sets i ∩ T.sets j)

/-- Every edge has a closed domain. -/
theorem closed_domain (hf : Continuous f) (i : Bit) (j : J) : IsClosed (domain f S T i j) :=
  ((S.closed i).inter (T.closed j)).preimage hf

/-- Finite unions of the closed edge cylinders give a compact space. -/
theorem compact_total [CompactSpace X] [Finite J] (hf : Continuous f) :
    IsCompact (total f S T) := by
  have e : total f S T = ⋃ i, ⋃ j, domain f S T i j ×ˢ range (segment i j) := by
    ext p
    simp only [total, graph, domain, mem_ofPred_eq, mem_iUnion, mem_prod,
      mem_preimage, mem_inter_iff,
      and_assoc]
  rw [e]
  exact isCompact_iUnion fun i ↦ isCompact_iUnion fun j ↦
    (closed_domain f S T hf i j).isCompact.prod (isCompact_range (continuous_segment i j))

/-- Forget the new graph. -/
def project (x : total f S T) : X := x.val.1

/-- Projection to the preceding stage. -/
theorem continuous_project : Continuous (project f S T) := continuous_subtypeVal.fst

/-- The stage conditions persist under adding an independent graph factor. -/
theorem stage (hf : Stage f) : Stage (f ∘ project f S T) := by
  refine ⟨hf.cont.comp (continuous_project _ _ _), ?_, ?_⟩
  · intro z
    obtain ⟨x, rfl⟩ := hf.onto z
    exact ⟨⟨(x, low J (S.pick (f x))), low_mem S T (S.mem _)⟩, rfl⟩
  · intro z
    rw [← IsInducing.subtypeVal.isPreconnected_image]
    have e : Subtype.val '' ((f ∘ project f S T) ⁻¹' {z}) =
        (f ⁻¹' {z}) ×ˢ graph S T z := by
      ext p
      constructor
      · rintro ⟨x, hx, rfl⟩
        change f x.val.1 = z at hx
        subst z
        exact ⟨rfl, x.property⟩
      · rintro ⟨hx, hy⟩
        change f p.1 = z at hx
        subst z
        exact ⟨⟨p, hy⟩, rfl, rfl⟩
    rw [e]
    exact (hf.fibre z).prod (graph_connected S T z)

end Join

namespace Join
open Set Topology Filter
open scoped unitInterval

variable {X J : Type} [TopologicalSpace X] {f : X → Z} {S : Labels Bit} {T : Labels J}
  {a : Two Z}

/-- The primitive equation restricted to the total space, using ambient cochain values. -/
def Works (f : X → Z) (S : Labels Bit) (T : Labels J) (a : Two Z)
    (b : X × Room J → X × Room J → F) : Prop :=
  ∀ p : total f S T, ∀ᶠ U in (𝓝 p).smallSets,
    PrimitiveOn (pull (f ∘ project f S T) a) (fun x y ↦ b x.val y.val) U

private theorem exists_works (he : ExactNear (pull (f ∘ project f S T) a)) :
    ∃ b, Works f S T a b := by
  classical
  obtain ⟨g, hg⟩ := he
  let b (x y : X × Room J) :=
    if hx : x ∈ total f S T then
      if hy : y ∈ total f S T then g ⟨x, hx⟩ ⟨y, hy⟩ else 0 else 0
  have e : (fun x y : total f S T ↦ b x.val y.val) = g := by
    funext x y
    simp [b, x.property, y.property]
  refine ⟨b, fun p ↦ ?_⟩
  rw [e]
  exact hg p

variable {b : X × Room J → X × Room J → F}

private theorem horizontal (hf : Stage f) (hb : Works f S T a b) (p : X)
    (i : Bit) (hi : S.Active (f p) i) :
    ∀ᶠ U in (𝓝 p).smallSets, PrimitiveOn (pull f a)
      (fun x y ↦ b (x, low J i) (y, low J i)) U := by
  let g : X → X × Room J := fun x ↦ (x, low J i)
  let y : total f S T := ⟨g p, low_mem S T (interior_subset hi)⟩
  obtain ⟨V, hv, hV⟩ := (hb y).exists_mem_of_smallSets
  obtain ⟨W, hw, he⟩ := (mem_nhds_subtype _ _ _).mp hv
  have hg : Continuous g := continuous_id.prodMk continuous_const
  have h : ∀ᶠ x in 𝓝 p, f x ∈ S.sets i ∧ g x ∈ W :=
    Eventually.and (hf.cont.continuousAt (x := p) (mem_interior_iff_mem_nhds.mp hi) :
      ∀ᶠ x in 𝓝 p, f x ∈ S.sets i) (hg.continuousAt (x := p) hw)
  filter_upwards [h.smallSets] with U hu x hx z hz t ht
  have hm (v : X) (h : v ∈ U) :
      (⟨g v, low_mem S T (hu _ h).1⟩ : total f S T) ∈ V := he (hu _ h).2
  exact hV _ (hm x hx) _ (hm z hz) _ (hm t ht)

private theorem corrections [CompactSpace X] (hf : Stage f) (hb : Works f S T a b)
    (i : Bit) (j : J) :
    ∃ D : X → F, ∀ p, S.Active (f p) i → T.Active (f p) j →
      ∀ᶠ U in (𝓝 p).smallSets, ∀ x ∈ U, ∀ y ∈ U,
        b (x, low J i) (y, low J i) - b (x, high j) (y, high j) = D y - D x := by
  classical
  let A := domain f S T i j
  have : CompactSpace A :=
    isCompact_iff_compactSpace.mp (closed_domain f S T hf.cont i j).isCompact
  let g : A × I → total f S T := fun x ↦
    ⟨(x.1.val, segment i j x.2), i, j, x.1.property.1, x.1.property.2, x.2, rfl⟩
  have hg : Continuous g :=
    (continuous_fst.subtypeVal.prodMk ((continuous_segment i j).comp continuous_snd)).subtype_mk _
  let h : Two A := pull (fun x : A ↦ f x.val) a
  let c : A × I → A × I → F := fun x y ↦ b (g x).val (g y).val
  have hc : ∀ p, ∀ᶠ U in (𝓝 p).smallSets, PrimitiveOn (pull Prod.fst h) c U := by
    intro p
    obtain ⟨V, hv, hV⟩ := (hb (g p)).exists_mem_of_smallSets
    filter_upwards [eventually_smallSets_subset.mpr (hg.continuousAt (x := p) hv)]
      with U hu x hx y hy z hz
    exact hV _ (hu hx) _ (hu hy) _ (hu hz)
  obtain ⟨D, hD⟩ := vertical h c hc
  let d (x : X) : F := if hx : x ∈ A then D ⟨x, hx⟩ else 0
  refine ⟨d, fun p hi hj ↦ ?_⟩
  have ha : A ∈ 𝓝 p := hf.cont.continuousAt
    (inter_mem (mem_interior_iff_mem_nhds.mp hi) (mem_interior_iff_mem_nhds.mp hj))
  let p' : A := ⟨p, mem_of_mem_nhds ha⟩
  obtain ⟨V, hv, hV⟩ := (hD p').exists_mem_of_smallSets
  obtain ⟨W, hw, he⟩ := (mem_nhds_subtype _ _ _).mp hv
  filter_upwards [eventually_smallSets_subset.mpr (inter_mem ha hw)] with U hu x hx y hy
  let X' : A := ⟨x, (hu hx).1⟩
  let Y' : A := ⟨y, (hu hy).1⟩
  have e := hV X' (he (hu hx).2) Y' (he (hu hy).2)
  simpa only [c, g, start, finish, X', Y', d, (hu hx).1, (hu hy).1, dite_true] using e

/-- Adding a binary join preserves the detection of a nonzero common-axis integral. -/
theorem keeps [CompactSpace X] [Finite J] (hf : Stage f) (hk : Keeps f)
    (S : Labels Bit) (T : Labels J) : Keeps (f ∘ project f S T) := by
  intro a ha he
  obtain ⟨b, hb⟩ := exists_works he
  choose D hd using corrections hf hb
  apply Frame.neutral (S := S) (T := T) hf hk ha
  refine ⟨fun i x y ↦ b (x, low J i) (y, low J i), fun j x y ↦ b (x, high j) (y, high j),
    D, fun p ↦ eventually_all.mpr fun i ↦ ?_, fun p ↦ eventually_all.mpr fun i ↦ ?_⟩
  · by_cases h : S.Active (f p) i
    · exact (horizontal hf hb p i h).mono fun _ hu _ ↦ hu
    · exact Eventually.of_forall fun _ e ↦ (h e).elim
  · by_cases h : S.Active (f p) i
    · have e : ∀ᶠ U in (𝓝 p).smallSets, ∀ j, T.Active (f p) j →
          ∀ x ∈ U, ∀ y ∈ U, b (x, low J i) (y, low J i) - b (x, high j) (y, high j) =
            D i j y - D i j x := by
        refine eventually_all.mpr fun j ↦ ?_
        by_cases ht : T.Active (f p) j
        · exact (hd i j p h ht).mono fun _ hu _ ↦ hu
        · exact Eventually.of_forall fun _ e ↦ (ht e).elim
      exact e.mono fun _ hu _ ↦ hu
    · exact Eventually.of_forall fun _ e ↦ (h e).elim

end Join

end TopologyByExample.OpenProblems.Resolved.GapProduct
