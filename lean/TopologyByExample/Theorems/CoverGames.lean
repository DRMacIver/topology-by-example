/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.GenericLuzinSelection
public import TopologyByExample.Spaces.SpecialLuzinSpace
public import Mathlib.Data.Nat.Pairing
import Mathlib.MeasureTheory.Measure.Lebesgue.Basic
public import TopologyByExample.Theorems.GridProperties
public import Mathlib.Topology.Compactness.Lindelof
public import Mathlib.Topology.Homeomorph.Lemmas
public import TopologyByExample.Theorems.CofiniteTopology
public import TopologyByExample.Theorems.RightOrderTopologies
public import TopologyByExample.Spaces.OverlappingInterval
public import TopologyByExample.Spaces.RealExtensions
public import TopologyByExample.Spaces.CompactComplement
public import TopologyByExample.Spaces.StrongParallelLine
public import TopologyByExample.Theorems.CocountableTopology
public import TopologyByExample.Theorems.FortissimoSpaces
public import TopologyByExample.Theorems.FortSpaces
public import TopologyByExample.Spaces.ModifiedFort
public import TopologyByExample.Spaces.OmegaOnePlusOneDoubledEndpoint
public import TopologyByExample.Spaces.OmegaOnePlusOnePlusReverseOmega

/-!
# Selection games on open covers

A strategy acts on plays. The agreement condition says exactly which innings the response
can depend on. Allowing dependence on the entire sequence gives a selection principle.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

public section

open Set TopologicalSpace

namespace TopologyByExample.CoverGames

/-- The sets which a single member of a cover must swallow. -/
inductive Kind
  /-- Singletons. -/
  | point
  /-- Finite sets. -/
  | omega
  /-- Compact sets. -/
  | compact

/-- Information available in an inning. -/
inductive Memory
  /-- The entire sequence, for a selection principle. -/
  | sequence
  /-- The history including the current move. -/
  | history
  /-- The latest two moves. -/
  | two
  /-- The current move. -/
  | current

/-- The moves visible at inning n. -/
def Memory.sees : Memory → ℕ → ℕ → Prop
  | .sequence, _, _ => True
  | .history, n, i => i ≤ n
  | .two, n, i => i = n ∨ i + 1 = n
  | .current, n, i => i = n

/-- Legal sizes of a response. -/
inductive Size
  /-- One member. -/
  | one
  /-- Finitely many members. -/
  | fin

variable {X Y : Type*} [TopologicalSpace X] [TopologicalSpace Y]

/-- The size constraint on a response. -/
def Size.allows {α : Type*} : Size → Set α → Prop
  | .one, s => ∃ a, s = {a}
  | .fin, s => s.Finite

/-- The subsets required to lie in cover members. -/
def Kind.target : Kind → Set X → Prop
  | .point, s => ∃ x, s = {x}
  | .omega, s => s.Finite
  | .compact, s => IsCompact s

/-- The winning condition on the family of selected sets. -/
def Covers (k : Kind) (U : Set (Set X)) : Prop :=
  ∀ s : Set X, k.target s → ∃ u ∈ U, s ⊆ u

/-- The first player presents a nonempty open cover. In the omega and compact games
the whole space is excluded. -/
def Legal (k : Kind) (U : Set (Set X)) : Prop :=
  U.Nonempty ∧ (∀ u ∈ U, IsOpen u) ∧ (k ≠ .point → univ ∉ U) ∧ Covers k U

/-- A winning selection subject to a size constraint and a memory constraint. -/
class Wins (k : Kind) (r : Size) (m : Memory) (X : Type*) [TopologicalSpace X] : Prop where
  /-- Plays with the same visible moves elicit the same response. -/
  out : ∃ F : (ℕ → Set (Set X)) → ℕ → Set (Set X),
    (∀ U V n, (∀ i, m.sees n i → U i = V i) → F U n = F V n) ∧
    ∀ U, (∀ n, Legal k (U n)) →
      (∀ n, F U n ⊆ U n ∧ r.allows (F U n)) ∧ Covers k (⋃ n, F U n)

/-- The corresponding countable subcover property. -/
class CountableSubcover (k : Kind) (X : Type*) [TopologicalSpace X] : Prop where
  /-- Thin out each legal cover. -/
  out : ∀ U : Set (Set X), Legal k U → ∃ V ⊆ U, V.Countable ∧ Covers k V

variable {k : Kind} {r : Size} {m : Memory}

private theorem target_image (e : X ≃ₜ Y) {s : Set X} (hs : k.target s) :
    k.target (e '' s) := by
  cases k with
  | point =>
    obtain ⟨x, rfl⟩ := hs
    exact ⟨e x, image_singleton⟩
  | omega => exact Set.Finite.image e hs
  | compact => exact IsCompact.image hs e.continuous

private theorem push (e : X ≃ₜ Y) {U : Set (Set X)} (h : Covers k U) :
    Covers k (Set.image e '' U) := by
  intro s hs
  obtain ⟨u, hu, hsu⟩ := h _ (target_image e.symm hs)
  exact ⟨_, ⟨u, hu, rfl⟩, fun y hy ↦ ⟨_, hsu (mem_image_of_mem _ hy), e.apply_symm_apply y⟩⟩

private theorem legal_image (e : X ≃ₜ Y) {U : Set (Set X)} (h : Legal k U) :
    Legal k (Set.image e '' U) := by
  refine ⟨h.1.image _, ?_, ?_, push e h.2.2.2⟩
  · rintro _ ⟨u, hu, rfl⟩
    exact e.isOpenMap _ (h.2.1 u hu)
  · rintro hk ⟨u, hu, he⟩
    have : u = univ := by
      apply eq_univ_of_forall
      intro x
      obtain ⟨z, hz, hez⟩ := (show e x ∈ e '' u by rw [he]; trivial)
      exact e.injective hez ▸ hz
    exact h.2.2.1 hk (this ▸ hu)

private theorem push_subset (e : X ≃ₜ Y) {U : Set (Set Y)} {V : Set (Set X)}
    (h : V ⊆ Set.image e.symm '' U) : Set.image e '' V ⊆ U := by
  rintro _ ⟨s, hs, rfl⟩
  obtain ⟨u, hu, rfl⟩ := h hs
  simpa [Set.image_image] using hu

private theorem push_size {α β : Type*} (f : α → β) {s : Set α} (hs : r.allows s) :
    r.allows (f '' s) := by
  cases r with
  | one =>
    obtain ⟨x, rfl⟩ := hs
    exact ⟨f x, image_singleton⟩
  | fin => exact Set.Finite.image _ hs

private theorem transport (e : X ≃ₜ Y) (h : Wins k r m X) : Wins k r m Y := by
  obtain ⟨F, hg, hw⟩ := h.out
  let pull (U : ℕ → Set (Set Y)) := fun n ↦ Set.image e.symm '' U n
  refine ⟨fun U n ↦ Set.image e '' F (pull U) n, ?_, ?_⟩
  · intro U V n he
    exact congrArg _ (hg _ _ n fun i hi ↦ congrArg (Set.image (Set.image e.symm)) (he i hi))
  · intro U hU
    obtain ⟨hs, hc⟩ := hw (pull U) fun n ↦ legal_image e.symm (hU n)
    refine ⟨fun n ↦ ⟨push_subset e (hs n).1, push_size _ (hs n).2⟩, ?_⟩
    simpa only [image_iUnion] using push e hc

/-- Transport the choice rule in both directions. -/
theorem wins_iff (e : X ≃ₜ Y) : Wins k r m X ↔ Wins k r m Y :=
  ⟨transport e, transport e.symm⟩

private theorem thin (e : X ≃ₜ Y) (h : CountableSubcover k X) : CountableSubcover k Y := by
  constructor
  intro U hU
  obtain ⟨V, hv, hc, hw⟩ := h.out _ (legal_image e.symm hU)
  exact ⟨_, push_subset e hv, hc.image _, push e hw⟩

/-- Transport the countable subcover property. -/
theorem countableSubcover_iff (e : X ≃ₜ Y) :
    CountableSubcover k X ↔ CountableSubcover k Y :=
  ⟨thin e, thin e.symm⟩

/-- Increasing the available information preserves a winning strategy. -/
theorem Wins.more {m' : Memory} (h : Wins k r m X)
    (hle : ∀ n i, m.sees n i → m'.sees n i) : Wins k r m' X := by
  obtain ⟨F, hg, hw⟩ := h.out
  exact ⟨F, fun U V n he ↦ hg U V n fun i hi ↦ he i (hle n i hi), hw⟩

/-- A Markov strategy can ignore the penultimate move. -/
theorem Wins.two (h : Wins k r .current X) : Wins k r .two X :=
  h.more fun _ _ hi ↦ Or.inl hi

/-- Two moves are included in the full history. -/
theorem Wins.history (h : Wins k r .two X) : Wins k r .history X := by
  apply h.more
  intro n i hi
  change i = n ∨ i + 1 = n at hi
  change i ≤ n
  omega

/-- A Markov strategy is a strategy. -/
theorem Wins.strategic (h : Wins k r .current X) : Wins k r .history X :=
  h.two.history

/-- Apply the strategy to a presented sequence. -/
theorem Wins.selection (h : Wins k r .history X) : Wins k r .sequence X :=
  h.more fun _ _ _ ↦ trivial

/-- A singleton is finite. -/
theorem Wins.finite (h : Wins k .one m X) : Wins k .fin m X := by
  obtain ⟨F, hg, hw⟩ := h.out
  refine ⟨F, hg, fun U hu ↦ ⟨fun n ↦ ⟨((hw U hu).1 n).1, ?_⟩, (hw U hu).2⟩⟩
  obtain ⟨x, he⟩ := ((hw U hu).1 n).2
  exact he.symm ▸ finite_singleton x

/-- A constant sequence gives a countable subcover. -/
theorem Wins.countable (h : Wins k .fin .sequence X) : CountableSubcover k X := by
  constructor
  intro U hu
  obtain ⟨F, _, hw⟩ := h.out
  obtain ⟨hs, hc⟩ := hw (fun _ ↦ U) fun _ ↦ hu
  exact ⟨_, iUnion_subset fun n ↦ (hs n).1,
    countable_iUnion fun n ↦ Set.Finite.countable (hs n).2, hc⟩

private theorem pick (x : X) (U : Set (Set X)) (h : Legal .point U) :
    ∃ u ∈ U, x ∈ u := by
  obtain ⟨u, hu, hx⟩ := h.2.2.2 {x} ⟨x, rfl⟩
  exact ⟨u, hu, hx (mem_singleton x)⟩

/-- A designated first point with cocountable neighbourhoods suffices for the
second player to win the Rothberger game. -/
theorem strategic_of_cocountable (p : X)
    (hp : ∀ u : Set X, IsOpen u → p ∈ u → uᶜ.Countable) :
    Wins .point .one .history X := by
  classical
  have : Nonempty X := ⟨p⟩
  choose! f hf hmem using pick (X := X)
  have aux (U : Set (Set X)) (hu : Legal .point U) :
      ∃ g : ℕ → X, (f p U)ᶜ ⊆ range g :=
    countable_iff_exists_subset_range.mp
      (hp _ (hu.2.1 _ (hf p U hu)) (hmem p U hu))
  choose! g hg using aux
  let a (U : Set (Set X)) : ℕ → X := fun n ↦ Nat.casesOn n p (g U)
  refine ⟨fun U n ↦ {f (a (U 0) n) (U n)}, ?_, ?_⟩
  · intro U V n he
    simp only [he 0 (Nat.zero_le _), he n le_rfl]
  · intro U hu
    refine ⟨fun n ↦ ⟨singleton_subset_iff.mpr (hf _ _ (hu n)), _, rfl⟩, ?_⟩
    rintro s ⟨x, rfl⟩
    have hit (n : ℕ) (hx : x ∈ f (a (U 0) n) (U n)) :
        ∃ u ∈ ⋃ i, ({f (a (U 0) i) (U i)} : Set (Set X)), ({x} : Set X) ⊆ u :=
      ⟨_, mem_iUnion.mpr ⟨n, rfl⟩, singleton_subset_iff.mpr hx⟩
    by_cases hx : x ∈ f p (U 0)
    · exact hit 0 hx
    obtain ⟨n, rfl⟩ := hg _ (hu 0) hx
    exact hit (n + 1) (hmem _ _ (hu _))

/-- Countable spaces admit a Markov strategy in the Rothberger game. -/
theorem markov_of_countable [Countable X] : Wins .point .one .current X := by
  classical
  by_cases h : Nonempty X
  · obtain ⟨g, hg⟩ := exists_surjective_nat X
    choose! f hf hmem using pick (X := X)
    refine ⟨fun U n ↦ {f (g n) (U n)}, ?_, fun U hu ↦ ⟨?_, ?_⟩⟩
    · intro U V n he
      simp only [he n rfl]
    · exact fun n ↦ ⟨singleton_subset_iff.mpr (hf _ _ (hu n)), _, rfl⟩
    · rintro s ⟨x, rfl⟩
      obtain ⟨n, rfl⟩ := hg x
      exact ⟨_, mem_iUnion.mpr ⟨n, rfl⟩, singleton_subset_iff.mpr (hmem _ _ (hu n))⟩
  · have : IsEmpty X := not_nonempty_iff.mp h
    refine ⟨fun _ _ ↦ {∅}, fun _ _ _ _ ↦ rfl, fun U hu ↦ ⟨?_, ?_⟩⟩
    · intro n
      obtain ⟨s, hs⟩ := (hu n).1
      exact ⟨singleton_subset_iff.mpr (Subsingleton.elim s ∅ ▸ hs), _, rfl⟩
    · rintro _ ⟨x, _⟩
      exact isEmptyElim x

open Filter Topology _root_.OnePoint

section Examples

variable {A : Type*}

/-- Every nonempty open set has countable complement. -/
theorem cocountable : Wins .point .one .history (CocountableTopology A) := by
  cases isEmpty_or_nonempty (CocountableTopology A) with
  | inl h => exact markov_of_countable.strategic
  | inr h =>
    obtain ⟨p⟩ := h
    exact strategic_of_cocountable p fun _ hu hx ↦ CocountableTopology.isOpen_iff.mp hu ⟨_, hx⟩

/-- Every nonempty open set has finite complement. -/
theorem cofinite_space : Wins .point .one .history (_root_.CofiniteTopology A) := by
  cases isEmpty_or_nonempty (_root_.CofiniteTopology A) with
  | inl h => exact markov_of_countable.strategic
  | inr h =>
    obtain ⟨p⟩ := h
    exact strategic_of_cocountable p fun _ hu hx ↦
      (_root_.CofiniteTopology.isOpen_iff.mp hu ⟨_, hx⟩).countable

/-- Start at the distinguished point of a Fortissimo space. -/
theorem fortissimo : Wins .point .one .history (Fortissimo A) := by
  apply strategic_of_cocountable Fortissimo.point
  intro u hu hx
  have h := (Fortissimo.isOpen_iff.mp hu hx).image Fortissimo.some
  rw [← preimage_compl, Fortissimo.image_some_preimage_some (not_not.mpr hx)] at h
  exact h

/-- A Fort space has cofinite neighbourhoods at infinity. -/
theorem fort [TopologicalSpace A] [DiscreteTopology A] :
    Wins .point .one .history (OnePoint A) := by
  apply strategic_of_cocountable ∞
  intro u hu hx
  exact (mem_cofinite.mp (FortSpaces.nhds_infty_le_cofinite (hu.mem_nhds hx))).countable

/-- Either infinity in the modified Fort space works. -/
theorem modified : Wins .point .one .history (ModifiedFort A) := by
  apply strategic_of_cocountable (ModifiedFort.infty false)
  intro u hu hx
  exact (mem_cofinite.mp (ModifiedFort.cofinite_le_nhds_infty false (hu.mem_nhds hx))).countable

/-- A neighbourhood of the final point leaves only a bounded initial segment. -/
theorem ordinal : Wins .point .one .history (OnePoint OmegaOne) := by
  apply strategic_of_cocountable ∞
  intro u hu hx
  have h : ((↑) : OmegaOne → OnePoint OmegaOne) ⁻¹' u ∈ coclosedCompact OmegaOne := by
    rw [← OnePoint.comap_coe_nhds_infty]
    exact preimage_mem_comap (hu.mem_nhds hx)
  obtain ⟨b, hb⟩ := mem_atTop_sets.mp (atTop_le_cocompact (cocompact_le_coclosedCompact h))
  apply ((OmegaOne.countable_Iio b).image ((↑) : OmegaOne → OnePoint OmegaOne)).mono
  intro x he
  cases x with
  | infty => exact (he hx).elim
  | coe a => exact ⟨a, lt_of_not_ge fun ha ↦ he (hb a ha), rfl⟩

open WithOrigins OmegaOnePlusOneDoubledEndpoint in
/-- There are just two endpoints, and covering one covers a tail. -/
theorem doubled : Wins .point .one .history OmegaOnePlusOneDoubledEndpoint := by
  apply strategic_of_cocountable (origin false)
  intro u hu hx
  obtain ⟨b, hb⟩ := exists_forall_ge_mem (hu.mem_nhds hx)
  apply (((OmegaOne.countable_Iio b).image embed).union
    (countable_range (origin : Bool → OmegaOnePlusOneDoubledEndpoint))).mono
  rintro x he
  obtain ⟨⟨i, a⟩, rfl⟩ := Quotient.exists_rep x
  cases a with
  | infty => exact Or.inr ⟨i, rfl⟩
  | coe a =>
    change mk (a : OnePoint OmegaOne) i ∈ _
    rw [mk_eq_mk_of_ne (OnePoint.coe_ne_infty a) i false]
    change mk (a : OnePoint OmegaOne) i ∉ u at he
    rw [mk_eq_mk_of_ne (OnePoint.coe_ne_infty a) i false] at he
    exact Or.inl ⟨a, lt_of_not_ge fun ha ↦ he (hb a ha), rfl⟩

end Examples

/-- A countable union of sets each of which can be covered by finitely many
members of any given open cover of the ambient space. -/
class SigmaRelative (X : Type*) [TopologicalSpace X] : Prop where
  /-- A sequence witnessing relative compactness. -/
  out : ∃ s : ℕ → Set X, (⋃ n, s n) = univ ∧ ∀ n, ∀ U : Set (Set X), Legal .point U →
    ∃ V ⊆ U, V.Finite ∧ s n ⊆ ⋃₀ V

/-- A compact cover supplies relatively compact pieces. -/
theorem sigmaRelative_of_sigmaCompact [SigmaCompactSpace X] : SigmaRelative X := by
  obtain ⟨s, hs, hu⟩ := SigmaCompactSpace.exists_compact_covering (X := X)
  refine ⟨s, hu, fun n U hU ↦ ?_⟩
  have h : s n ⊆ ⋃ u ∈ U, u := by
    intro x _
    obtain ⟨u, h, hx⟩ := pick x U hU
    exact mem_iUnion₂.mpr ⟨u, h, hx⟩
  obtain ⟨V, hv, hf, hc⟩ := (hs n).elim_finite_subcover_image (c := id) hU.2.1 h
  exact ⟨V, hv, hf, by simpa only [id_eq, sUnion_eq_biUnion] using hc⟩

/-- At inning n use the current cover to cover the nth piece. -/
theorem markov_of_sigmaRelative [h : SigmaRelative X] : Wins .point .fin .current X := by
  classical
  obtain ⟨s, hs, hp⟩ := h.out
  choose! f hf hfin hcov using hp
  refine ⟨fun U n ↦ f n (U n), fun U V n he ↦ congrArg (f n) (he n rfl), ?_⟩
  intro U hu
  refine ⟨fun n ↦ ⟨hf n _ (hu n), hfin n _ (hu n)⟩, ?_⟩
  rintro _ ⟨x, rfl⟩
  obtain ⟨n, hn⟩ := mem_iUnion.mp (hs.symm ▸ mem_univ x : x ∈ ⋃ i, s i)
  obtain ⟨u, hv, hx⟩ := hcov n _ (hu n) hn
  exact ⟨u, mem_iUnion.mpr ⟨n, hv⟩, singleton_subset_iff.mpr hx⟩

/-- Take the sets of points certain to be covered in each inning. -/
theorem sigmaRelative_of_markov (h : Wins .point .fin .current X) : SigmaRelative X := by
  obtain ⟨F, hg, hw⟩ := h.out
  let s (n : ℕ) := {x : X | ∀ U, Legal .point U → x ∈ ⋃₀ F (fun _ ↦ U) n}
  refine ⟨s, eq_univ_of_forall fun x ↦ ?_, ?_⟩
  · by_contra hx
    simp only [mem_iUnion, s, mem_ofPred_eq] at hx
    push Not at hx
    choose U hu hmiss using hx
    obtain ⟨u, hv, hxu⟩ := (hw U hu).2 {x} ⟨x, rfl⟩
    obtain ⟨n, hn⟩ := mem_iUnion.mp hv
    have he := hg U (fun _ ↦ U n) n fun i hi ↦ congrArg U hi
    exact hmiss n (mem_sUnion.mpr ⟨u, he ▸ hn, hxu (mem_singleton x)⟩)
  · intro n U hu
    obtain ⟨hv, hf⟩ := (hw (fun _ ↦ U) fun _ ↦ hu).1 n
    exact ⟨_, hv, hf, fun _ hx ↦ hx U hu⟩

/-- Invariance via the equivalent Markov game. -/
theorem sigmaRelative_iff (e : X ≃ₜ Y) : SigmaRelative X ↔ SigmaRelative Y :=
  ⟨fun _h ↦ sigmaRelative_of_markov ((wins_iff e).mp markov_of_sigmaRelative),
    fun _h ↦ sigmaRelative_of_markov ((wins_iff e).mpr markov_of_sigmaRelative)⟩

/-- Repeating an open cover yields a countable subcover. -/
theorem menger_lindelof (h : Wins .point .fin .sequence X) : LindelofSpace X := by
  refine ⟨isLindelof_of_countable_subcover fun U ho hc ↦ ?_⟩
  by_cases he : Nonempty X
  · obtain ⟨p⟩ := he
    obtain ⟨i, _⟩ := mem_iUnion.mp (hc (mem_univ p))
    have hl : Legal .point (range U) := by
      refine ⟨⟨_, i, rfl⟩, forall_mem_range.mpr ho, fun h ↦ (h rfl).elim, ?_⟩
      rintro _ ⟨x, rfl⟩
      obtain ⟨j, hj⟩ := mem_iUnion.mp (hc (mem_univ x))
      exact ⟨_, ⟨j, rfl⟩, singleton_subset_iff.mpr hj⟩
    obtain ⟨V, hv, hct, hcov⟩ := h.countable.out _ hl
    have := Nonempty.intro i
    choose! f hf using fun v (hv' : v ∈ V) ↦ hv hv'
    refine ⟨_, hct.image f, fun x _ ↦ ?_⟩
    obtain ⟨v, hV, hx⟩ := hcov {x} ⟨x, rfl⟩
    exact mem_iUnion₂.mpr ⟨_, mem_image_of_mem _ hV, (hf v hV).symm ▸ hx (mem_singleton x)⟩
  · exact ⟨∅, countable_empty, fun x _ ↦ (he ⟨x⟩).elim⟩

open SelectionPrinciples

private theorem legal_omega {U : Set (Set X)} (h : Legal .omega U) :
    U ∈ omegaCovers X := by
  have hc : IsCover U :=
    ⟨h.1, fun x ↦ by
      obtain ⟨u, hu, hs⟩ := h.2.2.2 {x} (finite_singleton x)
      exact ⟨u, hu, hs (mem_singleton x)⟩, h.2.2.1 (by intro he; cases he)⟩
  exact ⟨⟨hc, h.2.1⟩, hc, fun s ↦ h.2.2.2 _ s.finite_toSet⟩

/-- Pass from the single-selection formulation to unrestricted choices. -/
theorem of_sOne_omega (h : SOne (omegaCovers X) (omegaCovers X)) :
    Wins .omega .one .sequence X := by
  classical
  have aux (U : ℕ → Set (Set X)) (hu : ∀ n, Legal .omega (U n)) :=
    h U (fun n ↦ legal_omega (hu n))
  choose! f hf hw using aux
  refine ⟨fun U n ↦ {f U n}, ?_, ?_⟩
  · intro U V n he
    rw [show U = V from funext fun i ↦ he i trivial]
  · intro U hu
    refine ⟨fun n ↦ ⟨singleton_subset_iff.mpr (hf U hu n), _, rfl⟩, fun s hs ↦ ?_⟩
    change s.Finite at hs
    obtain ⟨u, ⟨n, rfl⟩, hsub⟩ := (hw U hu).2.finite_subset hs.toFinset
    exact ⟨_, mem_iUnion.mpr ⟨n, rfl⟩, by simpa using hsub⟩

/-- Under CH the generic Luzin set has the omega-Rothberger property. -/
theorem generic_luzin (hCH : Cardinal.continuum.{0} = Cardinal.aleph 1) :
    Wins .omega .one .sequence GenericLuzinSpace :=
  of_sOne_omega (GenericLuzinSpace.sOne_omega_omega hCH)

/-- A sequence whose open upper cones cover the space supplies a Markov strategy. -/
theorem markov_of_sequence (a : ℕ → X)
    (ha : ∀ x, ∃ n, ∀ u : Set X, IsOpen u → a n ∈ u → x ∈ u) :
    Wins .point .one .current X := by
  classical
  choose! f hf hmem using pick (X := X)
  refine ⟨fun U n ↦ {f (a n) (U n)}, ?_, fun U hu ↦ ⟨?_, ?_⟩⟩
  · intro U V n he
    simp only [he n rfl]
  · exact fun n ↦ ⟨singleton_subset_iff.mpr (hf _ _ (hu n)), _, rfl⟩
  · rintro s ⟨x, rfl⟩
    obtain ⟨n, hn⟩ := ha x
    have hx := hn _ ((hu n).2.1 _ (hf (a n) _ (hu n))) (hmem _ _ (hu n))
    exact ⟨_, mem_iUnion.mpr ⟨n, rfl⟩, singleton_subset_iff.mpr hx⟩

/-- Open sets in the right order topology are upper sets. -/
theorem upper {A : Type*} [LinearOrder A] [Nonempty A]
    (h : ∃ s : Set A, s.Countable ∧ ∀ x, ∃ y ∈ s, y ≤ x) :
    Wins .point .one .current (WithUpper A) := by
  obtain ⟨s, hs, hc⟩ := h
  obtain ⟨f, hf⟩ := countable_iff_exists_subset_range.mp hs
  apply markov_of_sequence (fun n ↦ WithUpper.toUpper (f n))
  intro x
  obtain ⟨y, hy, hyx⟩ := hc (WithUpper.ofUpper x)
  obtain ⟨n, rfl⟩ := hf hy
  exact ⟨n, fun _ hu hx ↦ IsUpper.isUpperSet_of_isOpen hu
    (WithUpper.toUpper_le_toUpper.mpr hyx) hx⟩

open OverlappingInterval in
/-- The two endpoint moves cover the overlapping interval. -/
theorem overlapping : Wins .point .one .current OverlappingInterval := by
  apply markov_of_sequence (fun n ↦ if n = 0 then negOne else one)
  intro x
  obtain ⟨hl, hr⟩ := toReal_mem x
  rcases le_total 0 (toReal x) with h | h
  · refine ⟨1, fun u hu hx ↦ ?_⟩
    have he : scale ⟨toReal x, h, hr⟩ one = x := by
      apply toReal_injective
      rw [toReal_scale, show toReal one = 1 from rfl, mul_one]
    exact he ▸ scale_mem hu (show one ∈ u from hx) ⟨toReal x, h, hr⟩
  · refine ⟨0, fun u hu hx ↦ ?_⟩
    let t : unitInterval := ⟨-toReal x, neg_nonneg.mpr h, neg_le.mp hl⟩
    have he : scale t negOne = x := by
      apply toReal_injective
      rw [toReal_scale, show toReal negOne = -1 from rfl, mul_neg_one]
      exact neg_neg _
    exact he ▸ scale_mem hu (show negOne ∈ u from hx) t

open OmegaOnePlusOnePlusReverseOmega in
/-- A countable reverse tail does not change the strategy at the limit point. -/
theorem reverse_tail : Wins .point .one .history OmegaOnePlusOnePlusReverseOmega := by
  apply strategic_of_cocountable (ofTop ⊤)
  intro u hu hx
  obtain ⟨l, hl, hs⟩ := exists_Ioc_subset_of_mem_nhds (hu.mem_nhds hx)
    ⟨ofTop (↑(⊥ : OmegaOne)), ofTop_lt_ofTop.mpr (WithTop.coe_lt_top _)⟩
  rcases eq_ofTop_or_eq_ofNat l with ⟨a, rfl⟩ | ⟨i, rfl⟩
  · cases a using WithTop.recTopCoe with
    | top => exact (lt_irrefl _ hl).elim
    | coe b =>
      apply (((OmegaOne.countable_Iic b).image (fun c ↦ ofTop c)).union
        (countable_range ofNat)).mono
      intro x he
      rcases eq_ofTop_or_eq_ofNat x with ⟨c, rfl⟩ | ⟨i, rfl⟩
      · cases c using WithTop.recTopCoe with
        | top => exact (he hx).elim
        | coe c =>
          refine Or.inl ⟨c, mem_Iic.mpr (le_of_not_gt fun h ↦ he (hs ⟨?_, ?_⟩)), rfl⟩
          · exact ofTop_lt_ofTop.mpr (WithTop.coe_lt_coe.mpr h)
          · exact ofTop_le_ofTop.mpr le_top
      · exact Or.inr ⟨i, rfl⟩
  · exact (not_ofNat_lt_ofTop hl).elim

/-- Split the innings into one subsequence per fibre of a countable product factor. -/
theorem prod_countable (h : Wins .point .one .history X) (_hy : Countable Y) :
    Wins .point .one .history (X × Y) := by
  classical
  cases isEmpty_or_nonempty Y with
  | inl _ => exact markov_of_countable.strategic
  | inr hY =>
    obtain ⟨a, ha⟩ := exists_surjective_nat Y
    obtain ⟨F, hg, hw⟩ := h.out
    let P (i : ℕ) (v : Set (X × Y)) := (fun x ↦ (x, a i)) ⁻¹' v
    let R (U : ℕ → Set (Set (X × Y))) (i j : ℕ) := P i '' U (Nat.pair i j)
    have hl (U : ℕ → Set (Set (X × Y))) (hu : ∀ n, Legal .point (U n)) (i j : ℕ) :
        Legal .point (R U i j) := by
      refine ⟨(hu _).1.image _, ?_, fun he ↦ (he rfl).elim, ?_⟩
      · rintro _ ⟨v, hv, rfl⟩
        exact ((hu _).2.1 _ hv).preimage (continuous_id.prodMk continuous_const)
      · rintro _ ⟨x, rfl⟩
        obtain ⟨v, hv, hx⟩ := pick (x, a i) _ (hu (Nat.pair i j))
        exact ⟨P i v, ⟨v, hv, rfl⟩, singleton_subset_iff.mpr hx⟩
    have lift (i : ℕ) (V : Set (Set (X × Y))) (S : Set (Set X))
        (hs : S ⊆ P i '' V ∧ Size.one.allows S) :
        ∃ v ∈ V, S = {P i v} := by
      obtain ⟨ht, w, rfl⟩ := hs
      obtain ⟨v, hv, rfl⟩ := ht (mem_singleton w)
      exact ⟨v, hv, rfl⟩
    choose! g hmem heq using lift
    let G (U : ℕ → Set (Set (X × Y))) (n : ℕ) :=
      g n.unpair.1 (U n) (F (R U n.unpair.1) n.unpair.2)
    refine ⟨fun U n ↦ {G U n}, ?_, ?_⟩
    · intro U V n he
      have he' : F (R U n.unpair.1) n.unpair.2 = F (R V n.unpair.1) n.unpair.2 := by
        apply hg
        intro j hj
        have hle := (strictMono_nat_of_lt_succ fun k ↦
          Nat.pair_lt_pair_right n.unpair.1 (Nat.lt_succ_self k)).monotone
        exact congrArg (Set.image (P n.unpair.1)) (he _ (show Nat.pair n.unpair.1 j ≤ n by
          simpa only [Nat.pair_unpair] using hle (show j ≤ n.unpair.2 from hj)))
      simp only [G, he n le_rfl, he']
    · intro U hu
      have hs (i j : ℕ) := (hw _ (hl U hu i)).1 j
      constructor
      · intro n
        obtain ⟨i, j, rfl⟩ : ∃ i j, Nat.pair i j = n := ⟨_, _, Nat.pair_unpair n⟩
        refine ⟨singleton_subset_iff.mpr ?_, _, rfl⟩
        simpa only [G, Nat.unpair_pair] using hmem _ _ _ (hs i j)
      · rintro _ ⟨⟨x, y⟩, rfl⟩
        obtain ⟨i, rfl⟩ := ha y
        obtain ⟨w, hw', hx⟩ := (hw _ (hl U hu i)).2 {x} ⟨x, rfl⟩
        obtain ⟨j, hj⟩ := mem_iUnion.mp hw'
        rw [heq _ _ _ (hs i j), mem_singleton_iff] at hj
        subst w
        refine ⟨G U (Nat.pair i j), mem_iUnion.mpr ⟨_, rfl⟩, singleton_subset_iff.mpr ?_⟩
        simp only [G, Nat.unpair_pair]
        exact hx (mem_singleton x)

/-- The coordinate covers of a Menger power force compactness of the factor. -/
theorem compact_of_power (h : Wins .point .fin .sequence (ℕ → X)) : CompactSpace X := by
  classical
  refine ⟨isCompact_of_finite_subcover fun {ι} U ho hc ↦ ?_⟩
  cases isEmpty_or_nonempty ι with
  | inl _ => exact ⟨∅, by simpa using hc⟩
  | inr hi =>
    let V (n : ℕ) (i : ι) : Set (ℕ → X) := {x | x n ∈ U i}
    have hl (n : ℕ) : Legal .point (range (V n)) := by
      refine ⟨range_nonempty _, forall_mem_range.mpr fun i ↦
        (ho i).preimage (continuous_apply n), fun he ↦ (he rfl).elim, ?_⟩
      rintro _ ⟨x, rfl⟩
      obtain ⟨i, hi⟩ := mem_iUnion.mp (hc (mem_univ (x n)))
      exact ⟨_, ⟨i, rfl⟩, singleton_subset_iff.mpr hi⟩
    obtain ⟨F, _, hw⟩ := h.out
    let S := F (fun n ↦ range (V n))
    obtain ⟨hs, hcov⟩ := hw _ hl
    choose! f hf using fun n v (hv : v ∈ S n) ↦ (hs n).1 hv
    have ht (n : ℕ) : (f n '' S n).Finite := Set.Finite.image _ (hs n).2
    by_contra he
    have miss (n : ℕ) : ∃ x, ∀ i ∈ f n '' S n, x ∉ U i := by
      by_contra! hall
      apply he
      refine ⟨(ht n).toFinset, fun x _ ↦ ?_⟩
      obtain ⟨i, hi, hx⟩ := hall x
      exact mem_iUnion₂.mpr ⟨i, (ht n).mem_toFinset.mpr hi, hx⟩
    choose x hx using miss
    obtain ⟨v, hv, hsub⟩ := hcov {x} ⟨x, rfl⟩
    obtain ⟨n, hn⟩ := mem_iUnion.mp hv
    apply hx n _ (mem_image_of_mem (f n) hn)
    change x ∈ V n (f n v)
    rw [hf n v hn]
    exact hsub (mem_singleton x)

open MeasureTheory
open scoped ENNReal

/-- Small intervals at the successive turns cannot cover an interval of length five. -/
theorem not_rothberger_on {f : X → ℝ} {s : Set X}
    (hf : ∀ a b : ℝ, IsOpen (sᶜ ∪ f ⁻¹' Ioo a b))
    (hr : Icc 0 5 ⊆ f '' s) : ¬Wins .point .one .sequence X := by
  intro h
  obtain ⟨F, _, hw⟩ := h.out
  let d (n : ℕ) : ℝ := (2⁻¹ : ℝ) ^ n
  let V (n : ℕ) (a : ℝ) := Ioo (a - d n) (a + d n)
  let U (n : ℕ) (a : ℝ) := sᶜ ∪ f ⁻¹' V n a
  have hl (n : ℕ) : Legal .point (range (U n)) := by
    refine ⟨range_nonempty _, forall_mem_range.mpr fun _ ↦ hf _ _,
      fun he ↦ (he rfl).elim, ?_⟩
    rintro _ ⟨x, rfl⟩
    have hd : 0 < d n := by unfold d; positivity
    exact ⟨_, ⟨f x, rfl⟩, singleton_subset_iff.mpr <| Or.inr
      (show f x ∈ V n (f x) from ⟨sub_lt_self _ hd, lt_add_of_pos_right _ hd⟩)⟩
  obtain ⟨hs, hc⟩ := hw _ hl
  have chooseCenter (n : ℕ) : ∃ a, F (fun i ↦ range (U i)) n = {U n a} := by
    obtain ⟨s, he⟩ := (hs n).2
    obtain ⟨a, rfl⟩ := (hs n).1 (he.symm ▸ mem_singleton s)
    exact ⟨a, he⟩
  choose a ha using chooseCenter
  have hsub : Icc 0 5 ⊆ ⋃ n, V n (a n) := by
    intro z hz
    obtain ⟨x, hxs, rfl⟩ := hr hz
    obtain ⟨s, hs, hx⟩ := hc {x} ⟨x, rfl⟩
    obtain ⟨n, hn⟩ := mem_iUnion.mp hs
    rw [ha n, mem_singleton_iff] at hn
    subst s
    exact mem_iUnion.mpr ⟨n, (hx (mem_singleton x)).resolve_left (not_not.mpr hxs)⟩
  have hm (n : ℕ) : volume (V n (a n)) = 2 * (2⁻¹ : ℝ≥0∞) ^ n := by
    rw [show V n (a n) = _ from rfl, Real.volume_Ioo,
      show a n + d n - (a n - d n) = 2 * d n by ring]
    simp [d, ENNReal.ofReal_mul, ENNReal.ofReal_pow, ENNReal.ofReal_inv_of_pos, ENNReal.inv_pow]
  have hle := (measure_mono (μ := volume) hsub).trans (measure_iUnion_le _)
  simp only [Real.volume_Icc, hm, ENNReal.tsum_mul_left, ENNReal.tsum_geometric_two] at hle
  norm_num at hle


/-- An interval in a real continuous image obstructs Rothberger selection. -/
theorem not_rothberger_of_interval {f : X → ℝ} (hf : Continuous f)
    (hr : Icc 0 5 ⊆ range f) : ¬Wins .point .one .sequence X :=
  not_rothberger_on (s := univ) (f := f)
    (fun a b ↦ by simpa using (isOpen_Ioo (a := a) (b := b)).preimage hf)
    (by simpa using hr)

/-- Connected Rothberger spaces admit only constant real functions. -/
theorem strongly_connected [PreconnectedSpace X] (h : Wins .point .one .sequence X) :
    StronglyConnectedSpace X := by
  constructor
  intro f x y
  by_contra hne
  let g (z : X) := (f z - f x) / (f y - f x) * 5
  have hg : Continuous g := by unfold g; fun_prop
  have hxy := intermediate_value_univ x y hg
  have hy : g y = 5 := by simp [g, sub_ne_zero.mpr (Ne.symm hne)]
  rw [show g x = 0 by simp [g], hy] at hxy
  exact not_rothberger_of_interval hg hxy h

private theorem irrational_trace {e : X ≃ ℝ}
    (h : RealExtension.DenseTrace e {x : ℝ | Irrational x}) : SigmaRelative X := by
  classical
  obtain ⟨q, hq⟩ := exists_surjective_nat ℚ
  obtain ⟨K, hk, hU⟩ := SigmaCompactSpace.exists_compact_covering (X := ℝ)
  let r (n : ℕ) := e.symm (q n)
  refine ⟨fun n ↦ insert (r n) (e ⁻¹' ({x | Irrational x} ∩ K n)), ?_, ?_⟩
  · apply eq_univ_of_forall
    intro x
    by_cases hx : Irrational (e x)
    · obtain ⟨n, hn⟩ := mem_iUnion.mp (hU.symm ▸ mem_univ (e x) : e x ∈ ⋃ n, K n)
      exact mem_iUnion.mpr ⟨n, Or.inr ⟨hx, hn⟩⟩
    · obtain ⟨a, ha⟩ := not_not.mp (show ¬ e x ∉ range ((↑) : ℚ → ℝ) from hx)
      obtain ⟨n, rfl⟩ := hq a
      exact mem_iUnion.mpr ⟨n, Or.inl (by simp [r, ha])⟩
  · intro n U hu
    choose f hf hp using fun y : ℝ ↦ pick (e.symm y) _ hu
    have aux (y : ℝ) : ∃ V ∈ 𝓝 y, e ⁻¹' ({x | Irrational x} ∩ V) ⊆ f y := by
      simpa only [e.apply_symm_apply] using h.exists_subset (e.symm y) _
        ((hu.2.1 _ (hf y)).mem_nhds (hp y))
    choose V hv hsub using aux
    obtain ⟨t, ht⟩ := (hk n).elim_finite_subcover (fun y ↦ interior (V y))
      (fun _ ↦ isOpen_interior) (fun y _ ↦ mem_iUnion.mpr ⟨y, mem_interior_iff_mem_nhds.mpr (hv y)⟩)
    obtain ⟨v, hv', hx⟩ := pick (r n) _ hu
    refine ⟨insert v (f '' (t : Set ℝ)), insert_subset hv' (image_subset_iff.mpr fun y _ ↦ hf y),
      (t.finite_toSet.image f).insert _, ?_⟩
    rintro x (rfl | ⟨hi, hxk⟩)
    · exact mem_sUnion.mpr ⟨_, Or.inl rfl, hx⟩
    · obtain ⟨y, hy, hz⟩ := mem_iUnion₂.mp (ht hxk)
      exact mem_sUnion.mpr ⟨_, Or.inr (mem_image_of_mem _ hy), hsub y ⟨hi, interior_subset hz⟩⟩

/-- Compact intervals provide relatively compact irrational traces. -/
theorem indiscrete_irrational : SigmaRelative IndiscreteIrrationalExtension :=
  irrational_trace IndiscreteIrrationalExtension.denseTrace

/-- The same traces work with pointed neighbourhoods. -/
theorem pointed_irrational : SigmaRelative PointedIrrationalExtension :=
  irrational_trace PointedIrrationalExtension.denseTrace

/-- Each relatively compact piece meets only finitely many fibres if countable
sets are closed in the target. -/
theorem countable_image [h : SigmaRelative X] {f : X → Y} (hf : Continuous f)
    (hclosed : ∀ s : Set Y, s.Countable → IsClosed s) : (range f).Countable := by
  classical
  obtain ⟨s, he, hs⟩ := h.out
  have hfin (n : ℕ) : (f '' s n).Finite := by
    by_contra hinf
    obtain ⟨t, hsub, hc, hi⟩ := Set.Infinite.exists_subset_countable_infinite hinf
    obtain ⟨p, _⟩ := hi.nonempty
    have : Nonempty Y := ⟨p⟩
    let V (y : Y) := f ⁻¹' (t \ {y})ᶜ
    have hl : Legal .point (range V) := by
      refine ⟨range_nonempty _, ?_, fun he ↦ (he rfl).elim, ?_⟩
      · exact forall_mem_range.mpr fun y ↦
          (hclosed _ (hc.mono sdiff_subset)).isOpen_compl.preimage hf
      · rintro _ ⟨x, rfl⟩
        exact ⟨_, ⟨f x, rfl⟩, singleton_subset_iff.mpr (by simp [V])⟩
    obtain ⟨U, hu, hfu, hcov⟩ := hs n _ hl
    choose! g hg using fun u (h : u ∈ U) ↦ hu h
    apply hi
    apply (hfu.image g).subset
    intro y hy
    obtain ⟨x, hx, rfl⟩ := hsub hy
    obtain ⟨u, hmem, hxu⟩ := hcov hx
    rw [← hg _ hmem] at hxu
    exact ⟨u, hmem, (show f x = g u from Classical.byContradiction fun hn ↦ hxu ⟨hy, hn⟩).symm⟩
  rw [← image_univ, ← he, image_iUnion]
  exact countable_iUnion fun n ↦ (hfin n).countable

/-- Uncountable cocountable spaces cannot be covered by countably many relatively
compact sets. -/
theorem not_sigma_cocountable {A : Type*} [Uncountable A] :
    ¬SigmaRelative (CocountableTopology A) := by
  intro h
  have hc := countable_image (X := CocountableTopology A) continuous_id
    (fun _ hs ↦ hs.isClosed_cocountableTopology)
  rw [range_id, countable_univ_iff] at hc
  have := CocountableTopology.uncountable (X := A)
  exact not_countable hc

/-- Duplicating each point does not remove the obstruction. -/
theorem not_sigma_double :
    ¬SigmaRelative (CocountableTopology ℝ × WithTopology Bool ⊤) := by
  intro h
  have hc := countable_image (X := CocountableTopology ℝ × WithTopology Bool ⊤)
    continuous_fst (fun _ hs ↦ hs.isClosed_cocountableTopology)
  have he : Function.Surjective (Prod.fst : CocountableTopology ℝ × WithTopology Bool ⊤ → _) :=
    fun x ↦ ⟨(x, WithTopology.toTopology _ false), rfl⟩
  rw [he.range_eq, countable_univ_iff] at hc
  have := CocountableTopology.uncountable (X := ℝ)
  exact not_countable hc

open CompactComplement in
/-- A compact interval carries its Euclidean topology inside the compact complement space. -/
theorem compact_complement : ¬Wins .point .one .sequence CompactComplement := by
  apply not_rothberger_on (f := toReal) (s := toReal ⁻¹' Icc 0 5)
  · intro a b
    apply CompactComplement.isOpen_iff.mpr
    right
    convert (isCompact_Icc (a := (0 : ℝ)) (b := 5)).inter_right
      (isOpen_Ioo (a := a) (b := b)).isClosed_compl using 1
    ext x
    simp
  · exact fun x hx ↦ ⟨ofReal x, hx, rfl⟩

/-- The projection covers the unit interval. -/
theorem strong_parallel : ¬Wins .point .one .sequence StrongParallelLine := by
  let f := DoubleArrow.proj ∘ StrongParallelLine.toDoubleArrow
  have hf : Continuous f :=
    DoubleArrow.continuous_proj.comp StrongParallelLine.continuous_toDoubleArrow
  have hs : Function.Surjective f :=
    DoubleArrow.surjective_proj.comp StrongParallelLine.toDoubleArrow.surjective
  apply not_rothberger_of_interval (f := fun x ↦ 5 * (f x : ℝ))
    (continuous_const.mul (continuous_subtypeVal.comp hf))
  rintro x ⟨hx, hx'⟩
  obtain ⟨z, hz⟩ := hs ⟨x / 5, by constructor <;> linarith⟩
  exact ⟨z, by simp only [hz]; ring⟩

open Cardinal

private theorem of_choices (h : ∀ U : ℕ → Set (Set X), (∀ n, Legal .point (U n)) →
    ∃ f : ℕ → Set X, (∀ n, f n ∈ U n) ∧ ∀ x, ∃ n, x ∈ f n) :
    Wins .point .one .sequence X := by
  classical
  choose! f hf hc using h
  refine ⟨fun U n ↦ {f U n}, ?_, ?_⟩
  · intro U V n he
    rw [show U = V from funext fun i ↦ he i trivial]
  · intro U hu
    refine ⟨fun n ↦ ⟨singleton_subset_iff.mpr (hf U hu n), _, rfl⟩, ?_⟩
    rintro _ ⟨x, rfl⟩
    obtain ⟨n, hn⟩ := hc U hu x
    exact ⟨_, mem_iUnion.mpr ⟨n, rfl⟩, singleton_subset_iff.mpr hn⟩

/-- Use the even turns for a dense sequence and the odd turns for the countable remainder. -/
theorem special_rothberger (hCH : continuum.{0} = aleph 1) :
    Wins .point .one .sequence SpecialLuzinSpace := by
  classical
  have := SpecialLuzinSpace.nonempty hCH
  have := SpecialLuzinSpace.secondCountableTopology
  apply of_choices
  intro U hu
  obtain ⟨d, hd⟩ := exists_dense_seq SpecialLuzinSpace
  choose f hf hmem using fun n x ↦ pick x _ (hu n)
  let V := ⋃ n, f (2*n) (d n)
  have ho : IsOpen V := isOpen_iUnion fun n ↦ (hu _).2.1 _ (hf _ _)
  have hv : Dense V := (show Dense (range d) from hd).mono <| by
    rintro _ ⟨n, rfl⟩
    exact mem_iUnion.mpr ⟨n, hmem _ _⟩
  have hc := (SpecialLuzinSpace.isLuzinSet hCH).countable_of_isMeagre
    (isClosed_compl_and_isNowhereDense_compl.mpr ⟨ho, hv⟩).2.isMeagre
  obtain ⟨g, hg⟩ := countable_iff_exists_subset_range.mp hc
  refine ⟨fun n ↦ f n (if n % 2 = 0 then d (n / 2) else g (n / 2)), fun n ↦ hf n _, ?_⟩
  intro x
  by_cases hx : x ∈ V
  · obtain ⟨n, hn⟩ := mem_iUnion.mp hx
    exact ⟨2*n, by simpa using hn⟩
  · obtain ⟨n, rfl⟩ := hg hx
    refine ⟨2*n+1, ?_⟩
    simp only [show (2*n+1) % 2 ≠ 0 by omega, ite_false, show (2*n+1) / 2 = n by omega]
    exact hmem _ _

/-- The full sumset defeats every single selection, even on pairs. -/
theorem special_not_omega (hCH : continuum.{0} = aleph 1) :
    ¬Wins .omega .one .sequence SpecialLuzinSpace := by
  intro h
  let V (n : ℕ) (k : ℤ) : Set SpecialLuzinSpace := {x | x.val n < k}
  have bad (a : ℕ → ℤ) : ∃ x y : SpecialLuzinSpace,
      ∀ n, ¬(x ∈ V n (a n) ∧ y ∈ V n (a n)) := by
    obtain ⟨x, hx, y, hy, he⟩ := SpecialLuzinSpace.full_sumset hCH (fun n ↦ a n + a n)
    refine ⟨⟨x, hx⟩, ⟨y, hy⟩, fun n hxy ↦ ?_⟩
    have hlt : x n + y n < a n + a n := add_lt_add hxy.1 hxy.2
    exact hlt.ne (congrFun he n)
  have hl (n : ℕ) : Legal .omega (range (V n)) := by
    refine ⟨range_nonempty _, forall_mem_range.mpr fun k ↦ ?_, ?_, ?_⟩
    · exact isOpen_Iio.preimage ((continuous_apply n).comp continuous_subtypeVal)
    · rintro _ ⟨k, hk⟩
      obtain ⟨x, y, hxy⟩ := bad (fun _ ↦ k)
      exact hxy n (by simp [hk])
    · intro s hs
      change s.Finite at hs
      obtain ⟨k, hk⟩ := (hs.image fun x ↦ x.val n).bddAbove
      exact ⟨_, ⟨k + 1, rfl⟩, fun x hx ↦
        (hk (mem_image_of_mem _ hx)).trans_lt (lt_add_one k)⟩
  obtain ⟨F, _, hw⟩ := h.out
  obtain ⟨hs, hc⟩ := hw _ hl
  have aux (n : ℕ) : ∃ k, F (fun i ↦ range (V i)) n = {V n k} := by
    obtain ⟨s, he⟩ := (hs n).2
    obtain ⟨k, rfl⟩ := (hs n).1 (he.symm ▸ mem_singleton s)
    exact ⟨k, he⟩
  choose a ha using aux
  obtain ⟨x, y, hxy⟩ := bad a
  obtain ⟨s, hs, ht⟩ := hc {x, y} (finite_singleton y |>.insert x)
  obtain ⟨n, hn⟩ := mem_iUnion.mp hs
  rw [ha n, mem_singleton_iff] at hn
  subst s
  exact hxy n ⟨ht (by simp), ht (by simp)⟩

end TopologyByExample.CoverGames
