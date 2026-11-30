/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import Mathlib.Topology.Compactification.OnePoint.Basic
public import Mathlib.Topology.Homeomorph.Lemmas
public import TopologyByExample.Theorems.GridProperties
public import TopologyByExample.Theorems.FortissimoSpaces

/-!
# The modified Fort space

The *modified Fort space* on a set `X` is `X` with two new points `∞₀` and `∞₁` adjoined: every
subset of `X` is open, and a set containing `∞₀` or `∞₁` is open if it contains all but finitely
many points of `X`. We index the two new points by `Bool`.

Every point of `X` is clopen, and the space is compact (a member of a cover containing `∞₀` leaves
out finitely many points), T₁ and scattered. Every neighbourhood of a new point is cofinite, so an
injective sequence of points of `X` converges to both new points; in particular, for infinite `X`
the new points have no disjoint neighbourhoods, and the space is not Hausdorff. It is
Fréchet–Urysohn: a new point in the closure of a set not containing it is the limit of an injective
sequence in the set. For infinite `X`, a regular open set containing one new point contains the
other, so the space is not semiregular, and splitting `X` into two infinite sets `A` and `B`, the
closure of the open set `A` is `A` with both new points, which is not open: the space is not
extremally disconnected. For uncountable `X` it is not first countable and does not satisfy the
countable chain condition. Leaving out one new point gives an open subspace homeomorphic to the
Fort space on `X`.

## Main definitions

* `TopologyByExample.ModifiedFort X`: the modified Fort space on `X`, with its topology.
* `TopologyByExample.ModifiedFort.infty`: the two new points.
* `TopologyByExample.ModifiedFort.some`: the inclusion of `X`, also available as a coercion.

## Main statements

* `TopologyByExample.ModifiedFort.isOpen_iff`, `TopologyByExample.ModifiedFort.mem_nhds_infty_iff`:
  the open sets, and the neighbourhoods of the new points.
* `TopologyByExample.ModifiedFort.compactSpace`, `TopologyByExample.ModifiedFort.t1Space`,
  `TopologyByExample.ModifiedFort.scatteredSpace`,
  `TopologyByExample.ModifiedFort.frechetUrysohnSpace`: compact, T₁, scattered and
  Fréchet–Urysohn for every `X`.
* `TopologyByExample.ModifiedFort.not_semiregularSpace`,
  `TopologyByExample.ModifiedFort.not_extremallyDisconnected`: for infinite `X`, neither
  semiregular nor extremally disconnected.
* `TopologyByExample.ModifiedFort.not_firstCountableTopology`,
  `TopologyByExample.ModifiedFort.not_countableChainCondition`: for uncountable `X`, not first
  countable, and the countable chain condition fails.
* `TopologyByExample.ModifiedFort.tendsto_infty_of_injective`: an injective sequence converges to
  both new points.
* `TopologyByExample.ModifiedFort.nonempty_inter_of_infty_mem`: for infinite `X`, every open set
  containing one new point meets every open set containing the other.
* `TopologyByExample.ModifiedFort.exists_homeomorph_onePoint`: leaving out one new point gives the
  Fort space on `X`.

## References

* L. A. Steen and J. A. Seebach, *Counterexamples in Topology*, Example 27.

## Tags

modified Fort space, Fort space, not Hausdorff, not semiregular, Fréchet–Urysohn

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public section

open Set Filter Topology

namespace TopologyByExample

/-- The modified Fort space on `X`: `X` with two new points adjoined, the subsets of `X` open and
a set containing a new point open if it contains all but finitely many points of `X`. The topology
is the instance `ModifiedFort.instTopologicalSpace`. -/
def ModifiedFort (X : Type*) : Type _ := X ⊕ Bool

namespace ModifiedFort

variable {X : Type*}

/-- The inclusion of `X` in the modified Fort space. -/
@[coe, match_pattern] def some : X → ModifiedFort X := Sum.inl

/-- The two new points of the modified Fort space. -/
@[match_pattern] def infty : Bool → ModifiedFort X := Sum.inr

/-- The points of `X` are points of the modified Fort space. -/
instance : CoeTC X (ModifiedFort X) := ⟨some⟩

/-- The modified Fort space always has a point. -/
instance : Inhabited (ModifiedFort X) := ⟨infty false⟩

/-- Recursor for `ModifiedFort` using the forms `↑x` and `infty b`. -/
@[elab_as_elim, induction_eliminator, cases_eliminator]
protected def rec {C : ModifiedFort X → Sort*} (coe : ∀ x : X, C x) (infty : ∀ b, C (infty b)) :
    ∀ z : ModifiedFort X, C z
  | Sum.inl x => coe x
  | Sum.inr b => infty b

/-- The inclusion of `X` in the modified Fort space is injective. -/
theorem some_injective : Function.Injective (some : X → ModifiedFort X) :=
  Sum.inl_injective

/-- Two points of `X` are equal in the modified Fort space if and only if they are equal. -/
@[simp, norm_cast]
theorem some_inj {x y : X} : (x : ModifiedFort X) = y ↔ x = y :=
  some_injective.eq_iff

/-- The two new points are distinct. -/
@[simp]
theorem infty_inj {b c : Bool} : (infty b : ModifiedFort X) = infty c ↔ b = c :=
  Sum.inr_injective.eq_iff

/-- A point of `X` is not a new point. -/
@[simp]
theorem some_ne_infty (x : X) (b : Bool) : (x : ModifiedFort X) ≠ infty b :=
  nofun

/-- A new point is not a point of `X`. -/
@[simp]
theorem infty_ne_some (x : X) (b : Bool) : infty b ≠ (x : ModifiedFort X) :=
  nofun

/-- The trace on `X` of a singleton of a point of `X`. -/
@[simp]
theorem preimage_some_singleton_some (x : X) : some ⁻¹' {(x : ModifiedFort X)} = {x} := by
  ext
  simp

/-- The trace on `X` of a new point is empty. -/
@[simp]
theorem preimage_some_singleton_infty (b : Bool) :
    some ⁻¹' {(infty b : ModifiedFort X)} = ∅ := by
  ext
  simp

/-- The topology of the modified Fort space: a set is open if, when it contains a new point, its
complement is finite. -/
instance instTopologicalSpace : TopologicalSpace (ModifiedFort X) where
  IsOpen s := ∀ b, infty b ∈ s → (some ⁻¹' s)ᶜ.Finite
  isOpen_univ _ _ := by simp
  isOpen_inter s t hs ht b := fun ⟨hbs, hbt⟩ ↦ by
    rw [preimage_inter, compl_inter]
    exact (hs b hbs).union (ht b hbt)
  isOpen_sUnion S hS b hb := by
    obtain ⟨s, hsS, hbs⟩ := mem_sUnion.1 hb
    exact (hS s hsS b hbs).subset
      (compl_subset_compl.2 (preimage_mono (subset_sUnion_of_mem hsS)))

/-- A set is open if and only if, when it contains a new point, its trace on `X` has finite
complement. -/
theorem isOpen_iff {s : Set (ModifiedFort X)} :
    IsOpen s ↔ ∀ b, infty b ∈ s → (some ⁻¹' s)ᶜ.Finite :=
  Iff.rfl

/-- A set whose trace on `X` has finite complement is open. -/
theorem isOpen_of_finite_compl {s : Set (ModifiedFort X)} (hs : (some ⁻¹' s)ᶜ.Finite) :
    IsOpen s :=
  fun _ _ ↦ hs

/-- Every subset of `X` is open. -/
theorem isOpen_image_some (A : Set X) : IsOpen (some '' A : Set (ModifiedFort X)) := by
  rintro b ⟨x, -, hx⟩
  exact absurd hx (some_ne_infty x b)

/-- Every point of `X` is isolated. -/
theorem isOpen_singleton_some (x : X) :
    IsOpen ({(x : ModifiedFort X)} : Set (ModifiedFort X)) := by
  simpa using isOpen_image_some (X := X) {x}

/-- The modified Fort space is T₁: the complement of a singleton has a trace with at most one
point missing. -/
instance t1Space : T1Space (ModifiedFort X) :=
  ⟨fun z ↦ by
    refine isOpen_compl_iff.1 (isOpen_of_finite_compl ?_)
    cases z with
    | coe x => simp
    | infty b => simp⟩

/-- The neighbourhoods of a new point are the sets containing it whose trace on `X` has finite
complement; all of them are open. -/
theorem mem_nhds_infty_iff {b : Bool} {s : Set (ModifiedFort X)} :
    s ∈ 𝓝 (infty b) ↔ infty b ∈ s ∧ (some ⁻¹' s)ᶜ.Finite := by
  refine ⟨fun hs ↦ ?_, fun ⟨hb, hc⟩ ↦ (isOpen_of_finite_compl hc).mem_nhds hb⟩
  obtain ⟨t, hts, ht, hbt⟩ := mem_nhds_iff.1 hs
  exact ⟨hts hbt, (ht b hbt).subset (compl_subset_compl.2 (preimage_mono hts))⟩

/-- Every neighbourhood of a new point is cofinite. -/
theorem cofinite_le_nhds_infty (b : Bool) : (cofinite : Filter (ModifiedFort X)) ≤ 𝓝 (infty b) := by
  intro s hs
  obtain ⟨hb, hfin⟩ := mem_nhds_infty_iff.1 hs
  rw [mem_cofinite]
  refine ((hfin.image some).union (finite_singleton (infty (!b)))).subset fun z hz ↦ ?_
  cases z with
  | coe x => exact Or.inl ⟨x, hz, rfl⟩
  | infty c =>
    refine Or.inr ?_
    cases b <;> cases c <;> simp_all

/-- **Injective sequences converge to both new points.** -/
theorem tendsto_infty_of_injective {u : ℕ → ModifiedFort X} (hu : u.Injective) (b : Bool) :
    Tendsto u atTop (𝓝 (infty b)) := by
  rw [← Nat.cofinite_eq_atTop]
  exact hu.tendsto_cofinite.mono_right (cofinite_le_nhds_infty b)

/-- The modified Fort space is compact: a member of an open cover containing a new point leaves
out only finitely many points. -/
instance compactSpace : CompactSpace (ModifiedFort X) := by
  classical
  refine ⟨isCompact_of_finite_subcover fun {ι} U hU hcover ↦ ?_⟩
  obtain ⟨i, hi⟩ := mem_iUnion.1 (hcover (mem_univ (infty false)))
  have hc : ((U i)ᶜ).Finite := by
    refine (((hU i false hi).image some).union (finite_singleton (infty true))).subset
      fun z hz ↦ ?_
    cases z with
    | coe x => exact Or.inl ⟨x, hz, rfl⟩
    | infty b =>
      cases b
      · exact absurd hi hz
      · exact Or.inr rfl
  obtain ⟨t, ht⟩ := hc.isCompact.elim_finite_subcover U hU fun z _ ↦ hcover (mem_univ z)
  refine ⟨insert i t, fun z _ ↦ ?_⟩
  by_cases hz : z ∈ U i
  · exact mem_iUnion₂.2 ⟨i, Finset.mem_insert_self _ _, hz⟩
  · obtain ⟨j, hj, hzj⟩ := mem_iUnion₂.1 (ht hz)
    exact mem_iUnion₂.2 ⟨j, Finset.mem_insert_of_mem hj, hzj⟩

/-- The modified Fort space is scattered: a point of `X` is isolated in every set containing it,
and in a set of new points each is isolated, since the complement of the other is open. -/
instance scatteredSpace : ScatteredSpace (ModifiedFort X) := by
  refine ⟨fun s hs ↦ eq_empty_iff_forall_notMem.2 fun z hz ↦ ?_⟩
  have hsome (x : X) (hx : (x : ModifiedFort X) ∈ s) : False := by
    obtain ⟨y, ⟨hy, -⟩, hne⟩ :=
      accPt_iff_nhds.1 (hs _ hx) _ ((isOpen_singleton_some x).mem_nhds rfl)
    exact hne hy
  cases z with
  | coe x => exact hsome x hz
  | infty b =>
    obtain ⟨y, ⟨hy, hys⟩, hne⟩ := accPt_iff_nhds.1 (hs _ hz) _
      (isOpen_compl_singleton.mem_nhds (by cases b <;> simp : infty b ≠ infty (!b)))
    cases y with
    | coe x => exact hsome x hys
    | infty c => cases b <;> cases c <;> simp_all

/-- The modified Fort space is Fréchet–Urysohn: a point of `X` in the closure of a set lies in it,
and a new point in the closure of a set not containing it is the limit of an injective sequence of
points of the set, since the set contains infinitely many points of `X`. -/
instance frechetUrysohnSpace : FrechetUrysohnSpace (ModifiedFort X) := by
  refine ⟨fun s z hz ↦ ?_⟩
  by_cases hzs : z ∈ s
  · exact ⟨fun _ ↦ z, fun _ ↦ hzs, tendsto_const_nhds⟩
  cases z with
  | coe x =>
    obtain ⟨_, rfl, hxs⟩ := mem_closure_iff.1 hz _ (isOpen_singleton_some x) rfl
    exact absurd hxs hzs
  | infty b =>
    have hinf : (some ⁻¹' s).Infinite := by
      intro hfin
      have htr : some ⁻¹' (some '' (some ⁻¹' s)ᶜ ∪ {infty b}) = (some ⁻¹' s)ᶜ := by
        ext
        simp
      obtain ⟨y, hyV, hys⟩ := mem_closure_iff.1 hz (some '' (some ⁻¹' s)ᶜ ∪ {infty b})
        (isOpen_of_finite_compl (by rwa [htr, compl_compl])) (Or.inr rfl)
      rcases hyV with ⟨x, hx, rfl⟩ | rfl
      exacts [hx hys, hzs hys]
    have := hinf.to_subtype
    let e := Infinite.natEmbedding (some ⁻¹' s)
    refine ⟨fun n ↦ some (e n), fun n ↦ (e n).property, tendsto_infty_of_injective ?_ b⟩
    exact some_injective.comp (Subtype.val_injective.comp e.injective)

/-- A new point lies in the closure of every infinite set of points of `X`. -/
theorem infty_mem_closure {A : Set X} (hA : A.Infinite) (b : Bool) :
    infty b ∈ closure (some '' A : Set (ModifiedFort X)) := by
  refine mem_closure_iff.2 fun U hU hb ↦ ?_
  obtain ⟨x, hxA, hxU⟩ := (hA.sdiff (hU b hb)).nonempty
  exact ⟨x, not_not.1 hxU, x, hxA, rfl⟩

section Infinite

variable [Infinite X]

/-- **The new points have no disjoint neighbourhoods.** For infinite `X`, every open set containing
one new point meets every open set containing the other: both contain all but finitely many points
of `X`. -/
theorem nonempty_inter_of_infty_mem {U V : Set (ModifiedFort X)} (hU : IsOpen U) (hV : IsOpen V)
    (h₀ : infty false ∈ U) (h₁ : infty true ∈ V) : (U ∩ V).Nonempty := by
  obtain ⟨x, hx⟩ := ((hU false h₀).union (hV true h₁)).infinite_compl.nonempty
  rw [compl_union, compl_compl, compl_compl] at hx
  exact ⟨x, hx⟩

/-- For infinite `X` the modified Fort space is not semiregular: a regular open set containing
`infty false` contains `infty true`, since the union of the set and `infty true` is open and lies
in its closure. -/
theorem not_semiregularSpace : ¬SemiregularSpace (ModifiedFort X) := by
  intro h
  obtain ⟨v, hv, hfv, hvsub⟩ := h.isTopologicalBasis.exists_subset_of_mem_open
    (a := infty false) (u := {infty true}ᶜ) (by simp) isOpen_compl_singleton
  have hv' : interior (closure v) = v := hv
  have hvo : IsOpen v := hv' ▸ isOpen_interior
  have hcl : infty true ∈ closure v := by
    refine mem_closure_iff.2 fun t ht htrue ↦ ?_
    simpa [inter_comm] using nonempty_inter_of_infty_mem hvo ht hfv htrue
  have htr : some ⁻¹' insert (infty true) v = some ⁻¹' v := by
    ext
    simp
  have hW : IsOpen (insert (infty true) v) :=
    isOpen_of_finite_compl (htr ▸ hvo false hfv)
  have : infty true ∈ v := hv' ▸
    interior_maximal (insert_subset hcl subset_closure) hW (mem_insert _ _)
  exact hvsub this rfl

/-- For infinite `X` the modified Fort space is not extremally disconnected: if `X` is the union of
two disjoint infinite sets `A` and `B`, the closure of the open set `A` contains the new points but
no point of `B`, so it is not open. -/
theorem not_extremallyDisconnected : ¬ExtremallyDisconnected (ModifiedFort X) := by
  intro h
  obtain ⟨e⟩ := nonempty_sum_self_equiv X
  have hinf {f : X → X} (hf : f.Injective) : (range f).Infinite := infinite_range_of_injective hf
  set A := range (e ∘ Sum.inl)
  have hc := h.open_closure (some '' A) (isOpen_image_some A) false
    (infty_mem_closure (hinf (e.injective.comp Sum.inl_injective)) false)
  refine hinf (e.injective.comp Sum.inr_injective) (hc.subset ?_)
  rintro _ ⟨y, rfl⟩ hy
  obtain ⟨_, hxo, x, ⟨w, hw⟩, rfl⟩ := mem_closure_iff.1 (hy : _ ∈ closure (some '' A)) _
    (isOpen_singleton_some (e (Sum.inr y))) rfl
  rw [mem_singleton_iff, some_inj, ← hw] at hxo
  exact Sum.inl_ne_inr (e.injective hxo)

end Infinite

section Uncountable

variable [Uncountable X]

/-- For uncountable `X` the modified Fort space is not first countable at a new point: the
neighbourhoods in a countable base would leave out only countably many points of `X`, and the
complement of a point not among them is a neighbourhood containing none of them. -/
theorem not_firstCountableTopology : ¬FirstCountableTopology (ModifiedFort X) := by
  intro _
  obtain ⟨V, hV⟩ := (𝓝 (infty false : ModifiedFort X)).exists_antitone_basis
  have hc : (⋃ n, (some ⁻¹' V n)ᶜ).Countable :=
    countable_iUnion fun n ↦ (mem_nhds_infty_iff.1 (hV.mem n)).2.countable
  obtain ⟨x, hx⟩ : (⋃ n, (some ⁻¹' V n)ᶜ)ᶜ.Nonempty := by
    by_contra h'
    rw [not_nonempty_iff_eq_empty, compl_empty_iff] at h'
    rw [h', countable_univ_iff] at hc
    exact not_countable hc
  obtain ⟨n, -, hn⟩ := hV.toHasBasis.mem_iff.1
    (isOpen_compl_singleton.mem_nhds (some_ne_infty x false).symm :
      {(x : ModifiedFort X)}ᶜ ∈ 𝓝 (infty false))
  exact hx (mem_iUnion.2 ⟨n, fun hxn ↦ hn hxn rfl⟩)

/-- For uncountable `X` the modified Fort space does not satisfy the countable chain condition: its
isolated points are uncountably many pairwise disjoint nonempty open sets. -/
theorem not_countableChainCondition :
    ¬∀ S : Set (Set (ModifiedFort X)), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) →
      S.PairwiseDisjoint id → S.Countable := by
  intro h
  have hS := h (range fun x : X ↦ {(x : ModifiedFort X)})
    (by rintro _ ⟨x, rfl⟩; exact ⟨isOpen_singleton_some x, singleton_nonempty _⟩)
    (by
      rintro _ ⟨x, rfl⟩ _ ⟨y, rfl⟩ hxy
      exact disjoint_singleton.2 fun h ↦ hxy
        (show ({(x : ModifiedFort X)} : Set _) = {(y : ModifiedFort X)} by rw [h]))
  have := hS.preimage (f := fun x : X ↦ {(x : ModifiedFort X)})
    fun x y hxy ↦ some_injective (singleton_injective hxy)
  rw [preimage_range, countable_univ_iff] at this
  exact not_countable this

end Uncountable

/-! ### Leaving out one new point gives the Fort space -/

/-- The map from the Fort space on `X` onto the modified Fort space without `infty (!b)`: the
identity on `X`, and the point at infinity to `infty b`. -/
def ofOnePoint (b : Bool) (z : OnePoint X) : ModifiedFort X :=
  z.elim (infty b) some

/-- The map `ofOnePoint b` is injective. -/
theorem ofOnePoint_injective (b : Bool) : Function.Injective (ofOnePoint (X := X) b) := by
  intro z w h
  cases z using OnePoint.rec <;> cases w using OnePoint.rec <;>
    simp_all [ofOnePoint]

/-- The range of `ofOnePoint b` is everything but `infty (!b)`. -/
theorem range_ofOnePoint (b : Bool) : range (ofOnePoint (X := X) b) = {infty (!b)}ᶜ := by
  ext z
  cases z with
  | coe x => simpa using ⟨(x : OnePoint X), rfl⟩
  | infty c =>
    constructor
    · rintro ⟨w, hw⟩
      cases w using OnePoint.rec <;> cases b <;> simp_all [ofOnePoint]
    · intro hc
      refine ⟨OnePoint.infty, ?_⟩
      cases b <;> cases c <;> simp_all [ofOnePoint]

/-- The trace on `X` of the image of a set under `ofOnePoint b` is its trace on `X`. -/
theorem preimage_some_image_ofOnePoint (b : Bool) (s : Set (OnePoint X)) :
    some ⁻¹' (ofOnePoint b '' s) = ((↑) : X → OnePoint X) ⁻¹' s := by
  ext x
  constructor
  · rintro ⟨w, hw, hwx⟩
    cases w using OnePoint.rec
    · simp [ofOnePoint] at hwx
    · simp only [ofOnePoint, OnePoint.elim_some, some_inj] at hwx
      rwa [hwx] at hw
  · intro hx
    exact ⟨x, hx, rfl⟩

section OnePoint

variable [TopologicalSpace X] [DiscreteTopology X]

/-- The map `ofOnePoint b` is an open embedding: its open sets correspond, since the neighbourhoods
of the point at infinity of the Fort space and of `infty b` are the cofinite ones. -/
theorem isOpenEmbedding_ofOnePoint (b : Bool) : IsOpenEmbedding (ofOnePoint (X := X) b) := by
  refine .of_continuous_injective_isOpenMap ⟨fun t ht ↦ ?_⟩ (ofOnePoint_injective b) fun s hs ↦ ?_
  · rw [OnePoint.isOpen_def]
    refine ⟨fun hinf ↦ ?_, isOpen_discrete _⟩
    exact (isCompact_iff_finite.2 (ht b hinf))
  · intro c hc
    obtain ⟨w, hw, hwc⟩ := hc
    cases w using OnePoint.rec
    · rw [preimage_some_image_ofOnePoint]
      exact isCompact_iff_finite.1 ((OnePoint.isOpen_def.1 hs).1 hw)
    · exact absurd hwc (some_ne_infty _ c)

/-- **Leaving out one new point gives the Fort space.** For a discrete space `X`, the subspace of
the modified Fort space on `X` without `infty (!b)` is homeomorphic to the Fort space on `X` (the
one-point compactification of `X`), by a homeomorphism that is the identity on `X` and sends the
point at infinity to `infty b`. -/
theorem exists_homeomorph_onePoint (b : Bool) :
    ∃ e : OnePoint X ≃ₜ ({infty (!b)}ᶜ : Set (ModifiedFort X)),
      (e OnePoint.infty : ModifiedFort X) = infty b ∧
        ∀ x : X, (e x : ModifiedFort X) = x :=
  ⟨(isOpenEmbedding_ofOnePoint b).isEmbedding.toHomeomorph.trans
      (Homeomorph.setCongr (range_ofOnePoint b)), rfl, fun _ ↦ rfl⟩

end OnePoint

end ModifiedFort

end TopologyByExample
