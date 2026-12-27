/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.CofiniteCrossArcs
public import TopologyByExample.Spaces.CofiniteCrossCovering
public import TopologyByExample.Spaces.CofiniteCrossGame
public import TopologyByExample.Spaces.CofiniteCrossPaths
public import TopologyByExample.Spaces.CofiniteCrossSequences
public import TopologyByExample.Spaces.CrossSymmetric
public import TopologyByExample.Theorems.HomeomorphismGroupProperties
public import TopologyByExample.Theorems.DomainTheoryProperties
public import TopologyByExample.Theorems.UniqueSequentialLimits
public import TopologyByExample.Theorems.CountableDispersionSet

/-!
# Cross topologies on cofinite spaces

The mixed case of uncountably many columns and countably many rows
is symmetrizable and strategically k-Rothberger, but has no compact
testing sequence.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

public section

open Set Function Topology TopologicalSpace Filter Cardinal

namespace TopologyByExample.CofiniteCross

open CrossTopology

variable {A B : Type}

/-- The grid of two countable sets is countable. -/
theorem countable [Countable A] [Countable B] : Countable (Grid A B) := by
  have h : Injective (fun p : Grid A B ↦ (p.fst, p.snd)) :=
    fun _ _ h ↦ Space.ext (congrArg Prod.fst h) (congrArg Prod.snd h)
  exact h.countable

/-- Any single row witnesses uncountability with uncountably many columns. -/
theorem not_countable [Uncountable A] [Nonempty B] : ¬Countable (Grid A B) := by
  intro h
  obtain ⟨y⟩ : Nonempty (Label B) := inferInstance
  have hi : Injective (row y ∘ _root_.CofiniteTopology.of (X := A)) :=
    fun _ _ he ↦ _root_.CofiniteTopology.of.injective (congrArg Space.fst he)
  exact Uncountable.not_countable hi.countable

/-- Both coordinates are available. -/
theorem nonempty [Nonempty A] [Nonempty B] : Nonempty (Grid A B) := by
  obtain ⟨x⟩ : Nonempty (Label A) := inferInstance
  obtain ⟨y⟩ : Nonempty (Label B) := inferInstance
  exact ⟨col x y⟩

/-- A nontrivial row gives a nontrivial grid. -/
theorem nontrivial [Infinite A] [Nonempty B] : Nontrivial (Grid A B) := by
  obtain ⟨x, x', h⟩ := exists_pair_ne (Label A)
  obtain ⟨y⟩ : Nonempty (Label B) := inferInstance
  exact ⟨col x y, col x' y, fun he ↦ h (congrArg Space.fst he)⟩

/-- A row supplies the lower bound and the square of the continuum the upper bound. -/
theorem cardinality [Nonempty B] (ha : #A = 𝔠) (hb : #B ≤ 𝔠) : #(Grid A B) = 𝔠 := by
  obtain ⟨y⟩ : Nonempty (Label B) := inferInstance
  have hi : Injective (fun p : Grid A B ↦ (p.fst, p.snd)) :=
    fun _ _ h ↦ Space.ext (congrArg Prod.fst h) (congrArg Prod.snd h)
  have hu : #(Label A) = 𝔠 := (mk_congr _root_.CofiniteTopology.of).symm.trans ha
  have hv : #(Label B) ≤ 𝔠 := (mk_congr _root_.CofiniteTopology.of).ge.trans hb
  refine le_antisymm ((mk_le_of_injective hi).trans ?_) (hu.ge.trans ?_)
  · rw [mk_prod, lift_id, lift_id]
    exact (mul_le_mul' hu.le hv).trans_eq (mul_eq_self aleph0_le_continuum)
  exact mk_le_of_injective (f := row y) fun _ _ he ↦ congrArg Space.fst he

/-- Subsets of compact sets still lie in finitely many lines. -/
theorem coherent : CoherentSpace (Grid A B) := by
  constructor
  intro K L hk _ _ _
  obtain ⟨a, b, ha, hb, hs⟩ := compact_iff.mp hk
  exact compact_iff.mpr ⟨a, b, ha, hb, inter_subset_left.trans hs⟩

/-- An injective sequence in a row converges to every point of that row. -/
theorem not_uniqueSequentialLimits [Infinite A] [Nonempty B] :
    ¬UniqueSequentialLimitsSpace (Grid A B) := by
  intro h
  obtain ⟨y⟩ : Nonempty (Label B) := inferInstance
  obtain ⟨x, z, hx⟩ := exists_pair_ne (Label A)
  let u := Infinite.natEmbedding (Label A)
  have ht (a : Label A) : Tendsto (row y ∘ u) atTop (𝓝 (row y a)) :=
    (continuous_row y).continuousAt.tendsto.comp
      (CofiniteTopology.tendsto_of_injective u.injective a)
  exact hx (congrArg Space.fst (h.eq_of_tendsto (ht x) (ht z)))

/-- A countable deletion leaves an entire column when columns are uncountable in number. -/
theorem no_countable_dispersion [Uncountable A] [Infinite B] :
    ¬HasCountableDispersionSet (Grid A B) := by
  intro h
  obtain ⟨D, hd, ht⟩ := h.exists_set
  have : Uncountable (Label A) := _root_.CofiniteTopology.of.injective.uncountable
  obtain ⟨x, hx⟩ : ∃ x, x ∉ Space.fst '' D := by
    by_contra! h'
    exact not_countable_univ (α := Label A) ((hd.image _).mono fun x _ ↦ h' x)
  have hs : range (col x : Label B → Grid A B) ⊆ Dᶜ := by
    rintro _ ⟨y, rfl⟩ hp
    exact hx ⟨_, hp, rfl⟩
  obtain ⟨y, z, hy⟩ := exists_pair_ne (Label B)
  have hsub := ht _ hs (isPreconnected_range (continuous_col x))
  exact hy (congrArg Space.snd (hsub (mem_range_self y) (mem_range_self z)))

/-- Points in one large row need not have singleton path components. -/
theorem not_totallyPathDisconnected [Infinite A] [Nonempty B] (ha : 𝔠 ≤ #A) :
    ¬TotallyPathDisconnectedSpace (Grid A B) := by
  intro h
  obtain ⟨x, z, hx⟩ := exists_pair_ne (Label A)
  obtain ⟨y⟩ : Nonempty (Label B) := inferInstance
  exact hx (congrArg Space.fst
    (h.eq_of_joined _ _ ((CofiniteTopology.joined ha x z).map (continuous_row y))))

/-- Interchange two equal halves of the set of columns. -/
theorem not_homeomorphismFixedPoint [Infinite A] :
    ¬HomeomorphismFixedPointProperty (Grid A B) := by
  intro h
  have he : #(Label A) = #(Label A ⊕ Label A) := by
    rw [mk_sum, lift_id, add_eq_self (aleph0_le_mk _)]
  obtain ⟨e⟩ := Cardinal.eq.mp he
  let f := e.trans ((Equiv.sumComm _ _).trans e.symm)
  obtain ⟨p, hp⟩ := h.out (permute f (Equiv.refl _))
  have hf : f p.fst = p.fst := congrArg Space.fst hp
  have heq : Equiv.sumComm _ _ (e p.fst) = e p.fst := e.symm_apply_eq.mp hf
  generalize e p.fst = z at heq
  cases z <;> cases heq

variable [Infinite A] [Infinite B]

/-- Nonempty open sets already supply connected neighbourhoods. -/
theorem locallyConnected : LocallyConnectedSpace (Grid A B) :=
  locallyConnectedSpace_of_connected_bases _ _ (fun x ↦ nhds_basis_opens x)
    fun x _ h ↦ (open_connected h.2 ⟨x, h.1⟩).isPreconnected

/-- A row and its complement give a partition into nontrivial connected pieces. -/
theorem not_biconnected : ¬BiconnectedSpace (Grid A B) := by
  intro h
  obtain ⟨x, z, hx⟩ := exists_pair_ne (Label A)
  obtain ⟨y, w, hy⟩ := exists_pair_ne (Label B)
  let R := range (row y : Label A → Grid A B)
  have ho : IsOpen Rᶜ := by
    have he : R = Space.snd ⁻¹' {y} := by
      ext p
      exact ⟨by rintro ⟨_, rfl⟩; rfl, fun hp ↦ ⟨p.fst, Space.ext rfl hp.symm⟩⟩
    rw [he]
    exact (isClosed_singleton.preimage CrossTopology.continuous_snd).isOpen_compl
  have hw (a : Label A) : row w a ∈ Rᶜ := by
    rintro ⟨_, he⟩
    exact hy (congrArg Space.snd he)
  rcases h.partition_subsingleton R Rᶜ (isPreconnected_range (continuous_row y))
      (open_connected ho ⟨_, hw x⟩).isPreconnected disjoint_compl_right
      (union_compl_self _) with hr | hr
  · exact hx (congrArg Space.fst (hr (mem_range_self x) (mem_range_self z)))
  exact hx (congrArg Space.fst (hr (hw x) (hw z)))

/-- An infinite matching rules out countable compactness. -/
theorem not_countablyCompact : ¬CountablyCompactSpace (Grid A B) := by
  intro h
  let a := Infinite.natEmbedding (Label A)
  let b := Infinite.natEmbedding (Label B)
  let u : ℕ → Grid A B := fun n ↦ ⟨a n, b n⟩
  have hd := matching (u := u) a.injective b.injective
  have hi : Injective u := fun _ _ he ↦ a.injective (congrArg Space.fst he)
  obtain ⟨p, _, hp⟩ := h.isCountablyCompact_univ.exists_accPt_of_infinite
    (subset_univ _) (infinite_range_of_injective hi)
  exact hp.ne (disjoint_iff.mp (isClosed_and_discrete_iff.mp hd p))

/-- The countable grid has a compact testing sequence. -/
theorem kOmega [Countable A] [Countable B] : CompactTests.KOmega false (Grid A B) := by
  have := sequential (A := A) (B := B)
  have := hemicompact (A := A) (B := B)
  exact CompactTests.one_hemi_omega

end TopologyByExample.CofiniteCross
