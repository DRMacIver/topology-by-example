/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.ScottGames.ScottGame.Viable
public import TopologyByExample.Theorems.ScottClosedSubspace

/-!
# Cantor quotients of compact antichains in the absence of a greatest point

This refines the open-set conclusion in ScottCompactAntichains. In
an irreducible locally compact Scott dcpo without a greatest point,
inside every nonempty open V there is a smaller nonempty open in
which every point dominates a compact antichain in V mapping onto
Cantor space. The argument works without first countability or W.

For an arbitrary locally compact T₀ Scott space, a dense supply of
points whose ideals have no such antichain gives the increasing
choice theorem. The argument needs no directed completeness.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public section

open Set Topology Filter

namespace TopologyByExample.ScottGame

open FirstCountableScott CoherentScott

variable {X : Type*} [TopologicalSpace X] {V : Set X}

/-- Points dominating a compact antichain in V with a continuous
surjection onto Cantor space. -/
@[expose] def cantorBelow (V : Set X) : Set X :=
  {b | ∃ M ⊆ V, IsCompact M ∧ IsAntichain SpecLE M ∧ (∀ x ∈ M, SpecLE x b) ∧
    ∃ f : M → ℕ → Bool, Continuous f ∧ Function.Surjective f}

theorem upper_cantor (V : Set X) : IsSaturated (cantorBelow V) := by
  apply isSaturated_iff_forall_specLE.mpr
  rintro x ⟨M, hm, hk, ha, hs, he⟩ y hle
  exact ⟨M, hm, hk, ha, fun z hz ↦ (hs z hz).trans hle, he⟩

theorem cantor_image {Y : Type*} [TopologicalSpace Y] {e : X → Y} (he : IsEmbedding e)
    {x : X} (hx : x ∈ cantorBelow V) {U : Set Y} (hs : MapsTo e V U) :
    e x ∈ cantorBelow U := by
  obtain ⟨M, hm, hk, ha, hle, f, hf, hf'⟩ := hx
  let g := (he.homeomorphImage M).symm
  refine ⟨e '' M, image_subset_iff.mpr (hm.trans hs), hk.image he.continuous, ?_, ?_,
    f ∘ g, hf.comp g.continuous, hf'.comp g.surjective⟩
  · rintro _ ⟨a, ha', rfl⟩ _ ⟨b, hb, rfl⟩ hn h
    exact ha ha' hb (fun h ↦ hn (congrArg _ h)) (specLE_iff_specializes.mpr
      (he.isInducing.specializes_iff.mp (specLE_iff_specializes.mp h)))
  rintro _ ⟨a, ha', rfl⟩
  exact (hle a ha').map he.continuous

section

variable [ScottTopologySpace X] [T0Space X]

/-- If the points carrying a Cantor quotient are avoidable, a viable
piece actually has a singleton refinement. -/
theorem viable_singleton {I : Set (Set X)} (hi : Maximal (Avoidable univ) I)
    (hb : cantorBelow V ∈ I) {W : Window X} {p : Piece W} (hp : p.Viable I)
    (hv : p.carrier ⊆ V) : p.HasSingleton := by
  obtain ⟨C, hc, U, ho, hn, he⟩ := cover_of_notMem hi (isSaturated_saturation _)
    (hp p.bound p.mem (specLE_refl _))
  obtain ⟨t, ht, ht'⟩ := not_subset.mp (hi.prop.avoid (hi.prop.union_mem hc hb) _ ho hn)
  obtain ⟨z, hz, hzt⟩ := mem_saturation_iff.mp
    ((he ht).resolve_left fun h ↦ ht' (Or.inl h))
  obtain ⟨q, hq, heq⟩ := p.restrict_bound hz.1 hz.2
  by_contra hs
  obtain ⟨M, hM, hk, ha, _, _, hm⟩ := Piece.antichain_of_no_singleton
    (p := q) (fun h ↦ hs (h.mono hq)) W (fun _ ↦ univ) (fun _ ↦ isOpen_univ)
    (fun _ r _ ↦ by simpa using r.nonempty)
  exact ht' (Or.inr ⟨M, hM.trans (hq.subset.trans hv), hk, ha,
    fun x hx ↦ (q.below _ (hM hx)).trans (heq.symm ▸ hzt), hm⟩)

variable [LocallyCompactSpace X]

/-- Density of the points without such a quotient below them suffices. -/
theorem essential_dense (ho : IsOpen V) (hd : Dense V) (hn : Dense (cantorBelow V)ᶜ) :
    ∃ I : Set (Set X), Maximal (Avoidable univ) I ∧ Dense (essential I) := by
  obtain ⟨I, hi, hb⟩ := maximal_with (upper_cantor V) hn
  refine ⟨I, hi, dense_iff_inter_open.mpr ?_⟩
  intro U hu he
  obtain ⟨W, p, hp, hs⟩ := exists_viable hi.prop (hu.inter ho)
    (dense_iff_inter_open.mp hd _ hu he) hi.prop.empty_mem
  obtain ⟨q, hq, x, hx⟩ := viable_singleton hi hb hp (fun _ h ↦ (hs h).1.2)
  have hm : x ∈ q.carrier := hx ▸ mem_singleton _
  exact ⟨x, (hs (hq.subset hm)).1.1, essential_of_singleton hi (hp.mono hq) hx⟩

/-- Increasing choice for arbitrary dense opens without any point game. -/
theorem choices_of_no_cantor (hn : Dense (cantorBelow (univ : Set X))ᶜ) (G : ℕ → Set X)
    (ho : ∀ n, IsOpen (G n)) (hd : ∀ n, Dense (G n))
    {O : Set X} (hO : IsOpen O) (hO' : O.Nonempty) :
    ∃ x : ℕ → X, x 0 ∈ O ∧ (∀ n, x n ∈ G n) ∧ ∀ n, SpecLE (x n) (x (n + 1)) := by
  obtain ⟨I, hi, he⟩ := essential_dense isOpen_univ dense_univ hn
  obtain ⟨x, hx, hg, hs⟩ := chain_of_dense hi.prop he G ho hd hO hO'
  exact ⟨x, hx, fun n ↦ (hg n).1, hs⟩

end

variable [DSpace X] [ScottTopologySpace X] [LocallyCompactSpace X]

/-- A uniform strengthening of the cardinal obstruction to a greatest point. -/
theorem cantor_in_open [IrreducibleSpace X] (h : ¬∃ z : X, ∀ y, SpecLE y z)
    (ho : IsOpen V) (hn : V.Nonempty) :
    ∃ U ⊆ V, IsOpen U ∧ U.Nonempty ∧ U ⊆ cantorBelow V := by
  have : T0Space X := DSpace.t0
  by_contra! he
  have hd : Dense (cantorBelow V)ᶜ := by
    apply dense_iff_inter_open.mpr
    intro U hu hm
    obtain ⟨x, ⟨hx, _⟩, hs⟩ := not_subset.mp (he _ inter_subset_right (hu.inter ho)
      (dense_iff_inter_open.mp (ho.dense hn) _ hu hm))
    exact ⟨x, hx, hs⟩
  obtain ⟨I, hi, he⟩ := essential_dense ho (ho.dense hn) hd
  exact h (greatest_of_dense hi.prop he)

/-- A universal sequence with no greatest point eventually dominates
a compact Cantor quotient in each prescribed nonempty open. -/
theorem eventually_cantor (h : ¬∃ z : X, ∀ y, SpecLE y z)
    {s : ℕ → X} (hs : ∀ y, Tendsto s atTop (𝓝 y))
    (ho : IsOpen V) (hn : V.Nonempty) : ∀ᶠ n in atTop, s n ∈ cantorBelow V := by
  have : IrreducibleSpace X := by
    apply (irreducibleSpace_def X).mpr
    refine ⟨⟨s 0, trivial⟩, ?_⟩
    rintro U W hu hw ⟨x, _, hx⟩ ⟨y, _, hy⟩
    obtain ⟨n, h⟩ := (((hs x).eventually (hu.mem_nhds hx)).and
      ((hs y).eventually (hw.mem_nhds hy))).exists
    exact ⟨s n, trivial, h⟩
  obtain ⟨U, _, hu, ⟨x, hx⟩, he⟩ := cantor_in_open h ho hn
  exact ((hs x).eventually (hu.mem_nhds hx)).mono fun _ h ↦ he h

/-- A Cantor quotient of a compact antichain bounded above is necessary
for any failure of sobriety. -/
theorem sober_of_no_cantor (hn : ∀ x : X, x ∉ cantorBelow univ) : SoberSpace X where
  toT0Space := DSpace.t0
  sober {A} hi ha := by
    have : DSpace A := ScottClosed.dSpace ha
    have : ScottTopologySpace A := ScottClosed.scottTopologySpace ha
    have : LocallyCompactSpace A := ha.locallyCompactSpace
    have : IrreducibleSpace A := Subtype.irreducibleSpace hi
    have hex : ∃ z : A, ∀ y, SpecLE y z := by
      by_contra h
      obtain ⟨_, _, _, ⟨x, hx⟩, he⟩ := cantor_in_open h isOpen_univ univ_nonempty
      exact hn x.val (cantor_image IsEmbedding.subtypeVal (he hx) fun _ _ ↦ trivial)
    obtain ⟨x, hx⟩ := hex
    exact ⟨x.val, subset_antisymm (closure_minimal (singleton_subset_iff.mpr x.property) ha)
      fun y hy ↦ (hx ⟨y, hy⟩).map continuous_subtypeVal⟩

end TopologyByExample.ScottGame
