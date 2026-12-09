/-
Copyright (c) 2026 Lucas Wiman. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Lucas Wiman
-/
module

public import TopologyByExample.OpenProblems.Solutions.TbeOp0793.Defs
public import Mathlib.Topology.ExtremallyDisconnected
public import Mathlib.Topology.Compactification.StoneCech

/-!
# Lifting closed nowhere dense P-sets to an extremally disconnected cover

Let `X` be a nonempty compact Hausdorff space in which every point lies in a closed nowhere
dense P-set. We build a nonempty compact Hausdorff, totally disconnected space `K` with the same
property in which any two disjoint countable unions of clopen sets are separated by a clopen set
(`exists_fsep_cover`).

The construction is Gleason's projective cover (A. M. Gleason, *Projective topological spaces*,
Illinois J. Math. 2 (1958)), as used in §3.2 of V. Mykhaylyuk and R. Pol, *On a problem of
Talagrand concerning separately continuous functions* (arXiv:1809.05799). Let `S` be the
Stone–Čech compactification of `X` with the discrete topology and `π : S → X` the extension of
the identity. Mathlib provides the projectivity of `S` and Gleason's Lemma 2.4 (a closed
`E ⊆ S` that `π` maps onto `X` and that is minimal with this property). Then:

* `ρ = π|E` is *irreducible*: no proper closed subset of `E` maps onto `X`;
* a continuous `φ : E → E` with `ρ ∘ φ = ρ` is the identity, so the lift `S → E` of `π` through
  `ρ` given by projectivity is a retraction, and `E`, a retract of the extremally disconnected
  space `S`, is extremally disconnected; in particular it is totally disconnected and has the
  clopen separation property (the closure of the first union is the separating clopen set);
* preimages under `ρ` of closed nowhere dense sets are nowhere dense (irreducibility), and
  preimages of P-sets are P-sets (`ρ` is a closed map).

The paper of Mykhaylyuk and Pol was read; Gleason's paper was not. The retraction argument for
extremal disconnectedness, the transfer of nowhere density and of the P-set property, and the
clopen separation are the agents' own write-up of standard facts. Not claimed as new.

This file was written by Claude (Anthropic's AI model) working under the direction of
Lucas Wiman (lucaswiman).
-/

@[expose] public section

open Set Function TopologyByExample.SpecialPoints

namespace TopologyByExample.OpenProblems.Solutions.TbeOp0793

/-- A copy of `X` carrying the discrete topology. -/
structure DiscreteCopy (X : Type) : Type where
  /-- The underlying point of `X`. -/
  val : X

instance (X : Type) : TopologicalSpace (DiscreteCopy X) := ⊥

instance (X : Type) : DiscreteTopology (DiscreteCopy X) := ⟨rfl⟩

section Irreducible

variable {E A : Type*} [TopologicalSpace E]

/-- A continuous self-map `φ` of the domain of an irreducible surjection `ρ` from a Hausdorff
space with `ρ ∘ φ = ρ` is the identity. -/
theorem eq_id_of_comp_eq [T2Space E] {ρ : E → A} (hsurj : Surjective ρ)
    (hmin : ∀ E₀ : Set E, E₀ ≠ univ → IsClosed E₀ → ρ '' E₀ ≠ univ)
    {φ : E → E} (hφ : Continuous φ) (hρφ : ρ ∘ φ = ρ) : φ = id := by
  funext e
  by_contra hne
  obtain ⟨V, V', hV, hV', hφe, he, hVV'⟩ := t2_separation hne
  set U := V' ∩ φ ⁻¹' V with hUdef
  have hU : IsOpen U := hV'.inter (hV.preimage hφ)
  have heU : e ∈ U := ⟨he, hφe⟩
  have hne' : Uᶜ ≠ univ := fun h => (h ▸ mem_univ e : e ∈ Uᶜ) heU
  obtain ⟨x, hx⟩ := ne_univ_iff_exists_notMem _ |>.mp (hmin Uᶜ hne' hU.isClosed_compl)
  obtain ⟨e', rfl⟩ := hsurj x
  have he' : e' ∈ U := by
    by_contra h
    exact hx ⟨e', h, rfl⟩
  have hφe' : φ e' ∈ U := by
    by_contra h
    exact hx ⟨φ e', h, congrFun hρφ e'⟩
  exact disjoint_left.mp hVV' he'.2 hφe'.1

variable [TopologicalSpace A] [CompactSpace E] [T2Space A] {ρ : E → A}

/-- Under an irreducible continuous surjection from a compact space onto a Hausdorff space, the
preimage of a closed nowhere dense set is nowhere dense. -/
theorem isNowhereDense_preimage (hρ : Continuous ρ) (hsurj : Surjective ρ)
    (hmin : ∀ E₀ : Set E, E₀ ≠ univ → IsClosed E₀ → ρ '' E₀ ≠ univ)
    {s : Set A} (hs : IsClosed s) (hnd : IsNowhereDense s) : IsNowhereDense (ρ ⁻¹' s) := by
  rw [(hs.preimage hρ).isNowhereDense_iff]
  rw [hs.isNowhereDense_iff] at hnd
  by_contra hW
  obtain ⟨w, hw⟩ := Set.ne_empty_iff_nonempty.mp hW
  set W := interior (ρ ⁻¹' s)
  have hne' : Wᶜ ≠ univ := fun h => (h ▸ mem_univ w : w ∈ Wᶜ) hw
  obtain ⟨x, hx⟩ :=
    ne_univ_iff_exists_notMem _ |>.mp (hmin Wᶜ hne' isOpen_interior.isClosed_compl)
  have hO : IsOpen (ρ '' Wᶜ)ᶜ :=
    ((isOpen_interior.isClosed_compl.isCompact.image hρ).isClosed).isOpen_compl
  have hOs : (ρ '' Wᶜ)ᶜ ⊆ s := by
    intro y hy
    obtain ⟨k, rfl⟩ := hsurj y
    have hk : k ∈ W := by
      by_contra h
      exact hy ⟨k, h, rfl⟩
    exact (interior_subset hk : k ∈ ρ ⁻¹' s)
  have : x ∈ interior s := interior_maximal hOs hO hx
  rw [hnd] at this
  exact this

/-- Under a continuous map from a compact space to a Hausdorff space, the preimage of a P-set is
a P-set. -/
theorem isPSet_preimage (hρ : Continuous ρ) {s : Set A} (hs : IsPSet s) :
    IsPSet (ρ ⁻¹' s) := by
  rw [isPSet_iff] at hs ⊢
  intro G hG hsG
  have hO : ∀ n, IsOpen (ρ '' (G n)ᶜ)ᶜ := fun n =>
    (((hG n).isClosed_compl.isCompact.image hρ).isClosed).isOpen_compl
  have hsO : ∀ n, s ⊆ (ρ '' (G n)ᶜ)ᶜ := by
    rintro n a ha ⟨k, hk, rfl⟩
    exact hk (hsG n ha)
  obtain ⟨U, hU, hsU, hUO⟩ := hs _ hO hsO
  refine ⟨ρ ⁻¹' U, hU.preimage hρ, preimage_mono hsU, ?_⟩
  intro k hk
  refine mem_iInter.mpr fun n => ?_
  by_contra h
  exact (mem_iInter.mp (hUO hk) n) ⟨k, h, rfl⟩

end Irreducible

/-- A retract of an extremally disconnected space is extremally disconnected. -/
theorem extremallyDisconnected_of_retract {S : Type*} [TopologicalSpace S]
    [ExtremallyDisconnected S] {E : Set S} {h : S → E} (hh : Continuous h)
    (hid : ∀ e : E, h e = e) : ExtremallyDisconnected E := by
  refine ⟨fun U hU => ?_⟩
  have hC : IsOpen (closure (h ⁻¹' U)) :=
    ExtremallyDisconnected.open_closure _ (hU.preimage hh)
  suffices closure U = (↑) ⁻¹' closure (h ⁻¹' U) by
    rw [this]
    exact hC.preimage continuous_subtypeVal
  apply Subset.antisymm
  · refine closure_minimal (fun u hu => subset_closure ?_)
      (isClosed_closure.preimage continuous_subtypeVal)
    change h u ∈ U
    rw [hid]
    exact hu
  · intro e he
    have := map_mem_closure hh he (fun _ hx => hx)
    rwa [hid] at this

/-- An extremally disconnected space has the clopen separation property `HasFSep`. -/
theorem hasFSep_of_extremallyDisconnected {Z : Type*} [TopologicalSpace Z]
    [ExtremallyDisconnected Z] : HasFSep Z := by
  intro U V hU hV hUV
  refine ⟨closure (⋃ n, U n), ⟨isClosed_closure, ExtremallyDisconnected.open_closure _
    (isOpen_iUnion fun n => (hU n).isOpen)⟩, subset_closure, ?_⟩
  exact hUV.closure_left (isOpen_iUnion fun n => (hV n).isOpen)

/-- **Gleason cover.** If every point of a nonempty compact Hausdorff space lies in a closed
nowhere dense P-set, there is a nonempty compact Hausdorff, totally disconnected space with the
same property and with the clopen separation property `HasFSep`. -/
theorem exists_fsep_cover {X : Type} [TopologicalSpace X] [CompactSpace X] [T2Space X]
    [Nonempty X]
    (hX : ∀ x : X, ∃ A : Set X, IsClosed A ∧ IsNowhereDense A ∧ IsPSet A ∧ x ∈ A) :
    ∃ (K : Type) (_ : TopologicalSpace K), CompactSpace K ∧ T2Space K ∧
      TotallyDisconnectedSpace K ∧ Nonempty K ∧ HasFSep K ∧
      ∀ x : K, ∃ A : Set K, IsClosed A ∧ IsNowhereDense A ∧ IsPSet A ∧ x ∈ A := by
  set S := StoneCech (DiscreteCopy X)
  have hS : CompactT2.Projective S := StoneCech.projective
  have : ExtremallyDisconnected S := hS.extremallyDisconnected
  have hid : Continuous (DiscreteCopy.val : DiscreteCopy X → X) := continuous_of_discreteTopology
  set π : S → X := stoneCechExtend hid
  have hπ : Continuous π := continuous_stoneCechExtend hid
  have hπsurj : Surjective π := fun x =>
    ⟨stoneCechUnit (⟨x⟩ : DiscreteCopy X), congrFun (stoneCechExtend_extends hid) ⟨x⟩⟩
  obtain ⟨E, hEc, hEonto, hEmin⟩ := exists_compact_surjective_zorn_subset hπ hπsurj
  set ρ : E → X := E.domRestrict π
  have hρ : Continuous ρ := hπ.continuousOn.domRestrict
  have hρsurj : Surjective ρ := fun x => by
    obtain ⟨d, hd, rfl⟩ := (hEonto ▸ mem_univ x : x ∈ π '' E)
    exact ⟨⟨d, hd⟩, rfl⟩
  obtain ⟨h, hh, hρh⟩ := hS hπ hρ hρsurj
  have hφ : h ∘ Subtype.val = id := eq_id_of_comp_eq hρsurj hEmin
    (hh.comp continuous_subtypeVal) (by rw [← comp_assoc, hρh]; rfl)
  have : ExtremallyDisconnected E :=
    extremallyDisconnected_of_retract hh (fun e => congrFun hφ e)
  obtain ⟨x₀⟩ := ‹Nonempty X›
  obtain ⟨e₀, -⟩ := hρsurj x₀
  refine ⟨E, inferInstance, hEc, inferInstance, inferInstance, ⟨e₀⟩,
    hasFSep_of_extremallyDisconnected, fun k => ?_⟩
  obtain ⟨A, hAc, hAnd, hAP, hkA⟩ := hX (ρ k)
  exact ⟨ρ ⁻¹' A, hAc.preimage hρ, isNowhereDense_preimage hρ hρsurj hEmin hAc hAnd,
    isPSet_preimage hρ hAP, hkA⟩

end TopologyByExample.OpenProblems.Solutions.TbeOp0793
