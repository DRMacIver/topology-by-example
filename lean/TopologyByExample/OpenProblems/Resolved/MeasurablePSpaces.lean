/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.Forcing.LargeCardinals.SupercompactCardinals
public import TopologyByExample.OpenProblems.FrontierMined.Curated100Shard08
public import TopologyByExample.OpenProblems.FrontierMined.Questions
public import TopologyByExample.OpenProblems.Resolved.LeastUniverse
public import TopologyByExample.OpenProblems.Resolved.SupercompactMeasurable
public import TopologyByExample.Theorems.BelowMeasurable
import TopologyByExample.OpenProblems.Resolved.MeasurableIndependence

/-!
# Extremally disconnected P-spaces and measurable cardinals (TBE-OP-10749)

An extremally disconnected P-space which is not locally connected exists if and only if some set
carries a nonprincipal countably complete ultrafilter.

Given such an ultrafilter on a set `A`, add to the discrete space `A` one point whose neighbourhoods
are given by the ultrafilter.

Conversely let `x` be a point of an extremally disconnected P-space, and take a maximal disjoint
family of open subsets of a neighbourhood `G` of `x` whose closures miss `x`. If `x` is in the
closure of the union, then the subfamilies whose union has `x` in its closure form a nonprincipal
countably complete ultrafilter. Otherwise `x` has a neighbourhood inside `G` in which any two
nonempty open sets meet, and which is therefore connected.

So the existence of such a space is independent of ZFC, relative to a supercompact cardinal.

This file was written by Claude Opus 5.6 (Anthropic's AI model) working under the direction of
Deklan Webster.
-/

public section

open Filter Set Topology

namespace TopologyByExample.OpenProblems.Resolved.MeasurablePSpaces

open Forcing LeastUniverse SupercompactMeasurable

/-! ### The space of an ultrafilter -/

section Ultrafilter

variable {A : Type}

/-- The discrete space `A` with one more point, whose neighbourhoods are given by `u`. -/
private abbrev top (u : Ultrafilter A) : TopologicalSpace (Option A) where
  IsOpen V := none ∈ V → some ⁻¹' V ∈ u
  isOpen_univ _ := univ_mem
  isOpen_inter V W hV hW h := inter_mem (hV h.1) (hW h.2)
  isOpen_sUnion S hS := by
    rintro ⟨V, hV, h⟩
    exact mem_of_superset (hS V hV h) fun a ha ↦ ⟨V, hV, ha⟩

private theorem isOpen_iff {u : Ultrafilter A} {V : Set (Option A)} :
    IsOpen[top u] V ↔ (none ∈ V → some ⁻¹' V ∈ u) := Iff.rfl

private theorem extremallyDisconnected (u : Ultrafilter A) :
    @ExtremallyDisconnected _ (top u) := by
  let := top u
  refine ⟨fun V hV hn ↦ ?_⟩
  by_contra h
  have h1 : some ⁻¹' V ∉ u := fun h' ↦ h (mem_of_superset h' fun a ha ↦ subset_closure ha)
  have h2 : IsOpen Vᶜ := fun _ ↦ Ultrafilter.compl_mem_iff_notMem.mpr h1
  have h3 : none ∉ V := fun h ↦ h1 (hV h)
  obtain ⟨y, hy, hy'⟩ := mem_closure_iff.mp hn _ h2 h3
  exact hy hy'

private theorem not_locallyConnected {u : Ultrafilter A} (hu : ∀ a, {a} ∉ u) :
    ¬@LocallyConnectedSpace _ (top u) := by
  let := top u
  intro h
  obtain ⟨V, -, hV, hn, hc⟩ :=
    locallyConnectedSpace_iff_subsets_isOpen_isConnected.mp h none univ univ_mem
  obtain ⟨a, ha⟩ := Ultrafilter.nonempty_of_mem (hV hn)
  have hcl : IsClopen ({some a} : Set (Option A)) := by
    refine ⟨isOpen_compl_iff.mp fun _ ↦ ?_, fun h ↦ (Option.some_ne_none a h.symm).elim⟩
    refine mem_of_superset (Ultrafilter.compl_mem_iff_notMem.mpr (hu a)) fun b hb h ↦ hb ?_
    exact Option.some_injective _ h
  exact Option.some_ne_none a (hc.isPreconnected.subset_isClopen hcl ⟨some a, ha, rfl⟩ hn).symm

end Ultrafilter

/-! ### The ultrafilter at a point -/

section Point

variable {X : Type} [TopologicalSpace X]

/-- In an extremally disconnected space, a point is in the closure of only one of two disjoint open
sets. -/
private theorem not_both [ExtremallyDisconnected X] {V W : Set X} (hV : IsOpen V) (hW : IsOpen W)
    (h : Disjoint V W) {x : X} (hx : x ∈ closure V) : x ∉ closure W := by
  intro hx'
  have h1 : Disjoint (closure V) W := h.closure_left hW
  exact (h1.closure_right (ExtremallyDisconnected.open_closure V hV)).le_bot ⟨hx, hx'⟩

/-- A disjoint family of open sets whose union accumulates at a point, but none of whose members
does, carries a nonprincipal countably complete ultrafilter. -/
private theorem not_below [ExtremallyDisconnected X] [PSpace X] {x : X} {S : Set (Set X)}
    (hS : ∀ V ∈ S, IsOpen V ∧ x ∉ closure V) (hd : S.PairwiseDisjoint id)
    (hx : x ∈ closure (⋃₀ S)) : ¬BelowMeasurable S := by
  let un (T : Set S) : Set X := ⋃ V ∈ T, V.val
  have hun {T : Set S} {y : X} : y ∈ un T ↔ ∃ V ∈ T, y ∈ V.val := by simp [un]
  have hop (T : Set S) : IsOpen (un T) := isOpen_biUnion fun V _ ↦ (hS V V.property).1
  have hmono {T T' : Set S} (h : T ⊆ T') : un T ⊆ un T' := biUnion_subset_biUnion_left h
  have huniv : un univ = ⋃₀ S := by
    ext y
    rw [hun]
    exact ⟨fun ⟨V, _, h⟩ ↦ ⟨V, V.property, h⟩, fun ⟨V, hV, h⟩ ↦ ⟨⟨V, hV⟩, trivial, h⟩⟩
  have hsame {V W : S} {y : X} (h : y ∈ V.val) (h' : y ∈ W.val) : V = W := by
    by_contra hne
    exact (hd V.property W.property fun h ↦ hne (Subtype.ext h)).le_bot ⟨h, h'⟩
  have hdis {T T' : Set S} (h : Disjoint T T') : Disjoint (un T) (un T') := by
    refine disjoint_left.mpr fun y hy hy' ↦ ?_
    obtain ⟨V, hV, h1⟩ := hun.mp hy
    obtain ⟨W, hW, h2⟩ := hun.mp hy'
    exact h.le_bot ⟨hV, hsame h1 h2 ▸ hW⟩
  have hcompl (T : Set S) : x ∉ closure (un Tᶜ) ↔ x ∈ closure (un T) := by
    constructor
    · intro h
      have h1 : un univ ⊆ un T ∪ un Tᶜ := fun y hy ↦ by
        obtain ⟨V, -, hV⟩ := hun.mp hy
        by_cases h : V ∈ T
        · exact Or.inl (hun.mpr ⟨V, h, hV⟩)
        · exact Or.inr (hun.mpr ⟨V, h, hV⟩)
      have h2 := closure_mono h1 (huniv ▸ hx)
      rw [closure_union] at h2
      exact h2.resolve_right h
    · exact fun h ↦ not_both (hop _) (hop _) (hdis disjoint_compl_right) h
  have hcount {C : Set (Set S)} (hC : C.Countable) (h : ∀ T ∈ C, x ∈ closure (un T)) :
      x ∈ closure (un (⋂₀ C)) := by
    refine mem_closure_iff.mpr fun O hO hxO ↦ ?_
    let G : Set X := ⋂₀ ((fun T : Set S ↦ (closure (un Tᶜ))ᶜ) '' C)
    have hG : IsOpen G := PSpace.isOpen_of_isGδ _
      ⟨_, by rintro _ ⟨T, -, rfl⟩; exact isClosed_closure.isOpen_compl, hC.image _, rfl⟩
    have hxG : x ∈ G := by
      rintro _ ⟨T, hT, rfl⟩
      exact (hcompl T).mpr (h T hT)
    obtain ⟨y, ⟨hyO, hyG⟩, hy⟩ := mem_closure_iff.mp hx _ (hO.inter hG) ⟨hxO, hxG⟩
    obtain ⟨V, hV, hyV⟩ := hy
    refine ⟨y, hyO, hun.mpr ⟨⟨V, hV⟩, fun T hT ↦ ?_, hyV⟩⟩
    by_contra hVT
    exact hyG _ ⟨T, hT, rfl⟩ (subset_closure (hun.mpr ⟨⟨V, hV⟩, hVT, hyV⟩))
  let F : Filter S :=
    { sets := {T | x ∈ closure (un T)}
      univ_sets := by
        change x ∈ closure (un univ)
        rwa [huniv]
      sets_of_superset := fun h h' ↦ closure_mono (hmono h') h
      inter_sets := fun {T T'} h h' ↦ by
        have h1 := hcount (C := {T, T'}) ((countable_singleton T').insert T) (by
          rintro _ (rfl | rfl)
          · exact h
          · exact h')
        rwa [sInter_pair] at h1 }
  intro hB
  obtain ⟨V, hV⟩ := hB.out (Ultrafilter.ofComplNotMemIff F hcompl)
    ⟨fun C hC h ↦ hcount hC h⟩
  have hV : x ∈ closure (un {V}) := hV
  refine (hS V V.property).2 (closure_mono (fun y hy ↦ ?_) hV)
  obtain ⟨W, rfl, h⟩ := hun.mp hy
  exact h

/-- If there is no measurable cardinal, then extremally disconnected P-spaces are locally
connected. -/
private theorem locallyConnected [ExtremallyDisconnected X] [PSpace X]
    (h : ∀ A : Type, BelowMeasurable A) : LocallyConnectedSpace X := by
  refine locallyConnectedSpace_iff_subsets_isOpen_isConnected.mpr fun x G hG ↦ ?_
  let 𝓕 : Set (Set (Set X)) :=
    {S | (∀ V ∈ S, IsOpen V ∧ x ∉ closure V) ∧ S.PairwiseDisjoint id}
  obtain ⟨S, hS⟩ : ∃ S, Maximal (· ∈ 𝓕) S := by
    refine zorn_subset 𝓕 fun c hc hchain ↦ ⟨⋃₀ c, ⟨?_, ?_⟩, fun s hs ↦ subset_sUnion_of_mem hs⟩
    · rintro V ⟨s, hs, hV⟩
      exact (hc hs).1 V hV
    · exact (pairwiseDisjoint_sUnion hchain.directedOn).mpr fun s hs ↦ (hc hs).2
  have hx : x ∉ closure (⋃₀ S) := fun hx ↦ not_below hS.prop.1 hS.prop.2 hx (h S)
  let N : Set X := interior G ∩ (closure (⋃₀ S))ᶜ
  have hN : IsOpen N := isOpen_interior.inter isClosed_closure.isOpen_compl
  have hxN : x ∈ N := ⟨mem_interior_iff_mem_nhds.mpr hG, hx⟩
  -- every nonempty open subset of the neighbourhood accumulates at the point
  have hacc {V : Set X} (hV : IsOpen V) (hne : V.Nonempty) (hVN : V ⊆ N) : x ∈ closure V := by
    by_contra hxV
    have hdV : ∀ W ∈ S, Disjoint V W := fun W hW ↦ disjoint_left.mpr fun y hy hyW ↦
      (hVN hy).2 (subset_closure ⟨W, hW, hyW⟩)
    have hmem : insert V S ∈ 𝓕 := by
      refine ⟨?_, (pairwiseDisjoint_insert.mpr ⟨hS.prop.2, fun W hW _ ↦ hdV W hW⟩)⟩
      rintro W (rfl | hW)
      · exact ⟨hV, hxV⟩
      · exact hS.prop.1 W hW
    have hVS : V ∈ S := hS.le_of_ge hmem (subset_insert V S) (mem_insert V S)
    obtain ⟨y, hy⟩ := hne
    exact (hdV V hVS).le_bot ⟨hy, hy⟩
  refine ⟨N, fun y hy ↦ interior_subset hy.1, hN, hxN, ⟨x, hxN⟩,
    IsPreirreducible.isPreconnected ?_⟩
  rintro V W hV hW hNV hNW
  by_contra hempty
  have hd : Disjoint (N ∩ V) (N ∩ W) := disjoint_left.mpr fun y hy hy' ↦
    hempty ⟨y, hy.1, hy.2, hy'.2⟩
  exact not_both (hN.inter hV) (hN.inter hW) hd
    (hacc (hN.inter hV) hNV inter_subset_left) (hacc (hN.inter hW) hNW inter_subset_left)

end Point

/-- An extremally disconnected P-space which is not locally connected exists if and only if some set
carries a nonprincipal countably complete ultrafilter. -/
theorem frontier10749_iff :
    FrontierMined.Curated100Frontier10749 ↔ ∃ A : Type, ¬BelowMeasurable A := by
  constructor
  · rintro ⟨X, _, _, _, hX⟩
    by_contra! h
    exact hX (locallyConnected h)
  · rintro ⟨A, hA⟩
    have : ∃ u : Ultrafilter A, CountableInterFilter (u : Filter A) ∧ ∀ a, {a} ∉ u := by
      by_contra! h
      exact hA ⟨h⟩
    obtain ⟨u, hc, hu⟩ := this
    refine ⟨Option A, top u, extremallyDisconnected u, ?_, not_locallyConnected hu⟩
    let := top u
    refine ⟨fun {s} hs ↦ ?_⟩
    obtain ⟨T, hT, hTc, rfl⟩ := hs
    intro hn
    rw [sInter_eq_biInter, preimage_iInter₂]
    exact (countable_bInter_mem hTc).mpr fun V hV ↦ hT V hV (hn V hV)

/-- TBE-OP-10749 is the negation of TBE-OP-4886. -/
theorem op10749_iff_not_op4886 :
    FrontierMined.Curated100Frontier10749 ↔ ¬FrontierMined.DiscreteSpacesRealcompact := by
  rw [frontier10749_iff, MeasurableIndependence.discreteSpacesRealcompact_iff, not_forall]

/-- TBE-OP-10749, positive side: with a supercompact cardinal such a space exists. -/
theorem op10749_of_supercompact :
    (∃ κ : ZFSet.{0}, IsSupercompactIn univ κ) → FrontierMined.Curated100Frontier10749 :=
  fun ⟨_, hκ⟩ ↦ frontier10749_iff.mpr (exists_not_belowMeasurable hκ)

/-- TBE-OP-10749, negative side: without Grothendieck universes there is no such space. -/
theorem op10749_not_of_noUniverse :
    (¬∃ U : ZFSet.{0}, IsUniverseIn univ U) → ¬FrontierMined.Curated100Frontier10749 := by
  intro h h'
  obtain ⟨A, hA⟩ := frontier10749_iff.mp h'
  exact hA (MeasurableIndependence.belowMeasurable_of_noUniverse h A)

end TopologyByExample.OpenProblems.Resolved.MeasurablePSpaces
