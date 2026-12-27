/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.CubeBeta.Layers.Structure
public import TopologyByExample.Spaces.CubeBeta.Layers.Limits
public import TopologyByExample.Spaces.CubeBeta.Layers.Tests
public import TopologyByExample.Spaces.CubeBeta.Layers.Sequences
public import TopologyByExample.Spaces.CubeBeta.Layers.Ordinal
public import TopologyByExample.Theorems.CompactHausdorffProperties

/-!
# Common properties of the two layered spaces

The core and the addition of isolated points are treated separately.
All conclusions except the two ordinal closure tests are independent of
the continuum hypothesis. The countable tests give α₁, hence also α₄.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

namespace TopologyByExample.CubeBeta.Layers

/-! ## Necessity of the continuum hypothesis for pseudoradiality

Any linearly ordered net of small assignments which eventually covers
each coordinate gives a cover by ℵ₁ countable sets. The thresholds for
an arbitrary ℵ₁ coordinates are already cofinal among all thresholds.
Thus when CH fails the old joints are radially closed but not closed.
-/

section

open Filter Set Topology Function Cardinal

open Core Piece Leaves RadialMore

theorem threshold_bound {B I : Type} [LinearOrder I] (hs : #B = 𝔠) (D : I → Set B)
    (hd : ∀ i, (D i).Countable) (h : ∀ b, ∃ i, ∀ j ≥ i, b ∈ D j) :
    Cardinal.continuum.{0} = aleph 1 := by
  have hw : #OmegaOne = aleph 1 := by
    change #(Ordinal.omega 1).ToType = _
    rw [mk_toType, Ordinal.card_omega]
  have hc : aleph 1 ≤ Cardinal.continuum.{0} := aleph_one_le_iff.mpr aleph0_lt_continuum
  obtain ⟨e⟩ := hw.trans_le (hc.trans_eq hs.symm)
  choose u hu using h
  let E (i : OmegaOne) := D (u (e i))
  have cv : ⋃ i, E i = Set.univ := by
    apply eq_univ_of_forall
    intro b
    by_contra hn
    have h' : Set.range e ⊆ D (u b) := by
      rintro _ ⟨i, rfl⟩
      exact hu _ _ (le_of_not_ge (fun h' ↦ hn (mem_iUnion.mpr ⟨i, hu b _ h'⟩)))
    have ht := (hd _).mono h'
    have he : #OmegaOne ≤ ℵ₀ := (mk_range_eq _ e.injective).symm.trans_le ht.le_aleph0
    exact (aleph_one_le_iff.mp hw.ge).not_ge he
  refine le_antisymm ?_ hc
  have hh := mk_iUnion_le E
  rw [cv, mk_univ, hw, hs] at hh
  refine hh.trans <| (mul_le_mul' le_rfl (ciSup_le' (fun i ↦ (hd _).le_aleph0))).trans_eq ?_
  exact mul_eq_left (aleph0_le_aleph _) (aleph0_le_aleph _) aleph0_ne_zero

variable {P : Setup}

theorem ch_of_pseudo (t : P.T) (h : Pseudo (Space P)) : Cardinal.continuum.{0} = aleph 1 := by
  by_contra hc
  let A : Set (Space P) := old '' joints P
  have ha : IsClosed A := by
    apply h.out
    intro S _ _ _ hs x hx
    have he := (old_embedding (R := joints P)).isClosed_range.mem_of_tendsto hx
      (Eventually.of_forall fun i ↦ image_subset_range _ _ (hs i.property))
    obtain ⟨y, rfl⟩ := he
    suffices hy : y ∈ joints P from mem_image_of_mem _ hy
    by_contra hy
    have ht := (project_tendsto y).comp hx
    let D (i : S) := (project y i.val).piece.dom
    have hd (i : S) : (D i).Countable := by
      obtain ⟨z, hz, h'⟩ := hs i.property
      unfold D
      rw [← h']
      exact P.d.small _ hz
    apply hc
    apply threshold_bound P.size D hd
    intro b
    obtain ⟨u, hu⟩ := by_contra (fun hn ↦ hy (small_of_not_total (p := y.piece) hn))
    have hm : y ∈ cyl (full u) {b} := by
      change y.piece.Match _ _
      rw [hu]
      exact match_full _ _
    exact eventually_atTop.mp ((ht.eventually ((cyl_open ..).mem_nhds hm)).mono fun i h' ↦
      Match.left h' (Finset.mem_singleton_self b))
  have hc' : IsClosed (joints P) := by
    simpa only [A, preimage_image_eq _ old_embedding.injective] using
      ha.preimage old_embedding.continuous
  exact tip_not_joint t (hc'.closure_subset (joints_dense (tip t)))

end

section

open Filter Set Topology Function Cardinal

open Core Leaves RadialMore

/-- Properties shared by the examples, including the topological size bounds. -/
structure Profile (X : Type) [TopologicalSpace X] : Prop where
  /-- A copy of βℕ. -/
  beta : ContainsBetaNat X
  /-- Pseudoradiality. -/
  pseudo : Pseudo X
  /-- Compact generation by compact Hausdorff test spaces. -/
  generated : CompactlyGeneratedSpace X
  /-- Simultaneous convergence of almost all members of each given set. -/
  alphaOne : Alpha.Space .one X
  /-- The fourth α-property. -/
  alphaFour : Alpha.Space .four X
  /-- Generic points of irreducible closed sets. -/
  quasiSober : QuasiSober X
  /-- Topological distinguishability. -/
  t0 : T0Space X
  /-- Countable dimension. -/
  countableDim : CountableDimensionalSpace X
  /-- A basis of regular open sets. -/
  semiregular : SemiregularSpace X
  /-- Density at most the continuum. -/
  density : Cardinals.density X ≤ 𝔠
  /-- Size at most two to the continuum. -/
  cardinal : #X ≤ 2 ^ 𝔠
  /-- Countable local π-bases. -/
  pi : CountablePiCharacter X
  /-- Baire. -/
  baire : BaireSpace X
  /-- Locally connected. -/
  localConnected : LocallyConnectedSpace X
  /-- Connected. -/
  connected : ConnectedSpace X
  /-- Contractible. -/
  contractible : ContractibleSpace X
  /-- The hub is an isolated point. -/
  isolated : HasIsolatedPoint X
  /-- Admits a multiplication with a homotopy unit. -/
  hSpace : AdmitsHSpaceStructure X

variable {P : Setup}

theorem top_embedding : IsEmbedding (fun t : P.T ↦ (old (tip t) : Space P)) :=
  old_embedding.isEmbedding.comp tip_embedding

theorem beta (h : ContainsBetaNat P.T) : ContainsBetaNat (Space P) := by
  obtain ⟨_, hf⟩ := h.out
  exact ⟨_, top_embedding.comp hf⟩

theorem sequence_tests : Alpha.Space .one (Space P) :=
  alpha_one_of_tests (Leaves.tests Core.tests)

theorem regular_basis : SemiregularSpace (Space P) := by
  apply Leaves.semiregular joints_dense
  cases hs : P.style with
  | cross => exact cross_basis hs
  | fiber => exact fiber_basis hs

theorem profile (hch : Cardinal.continuum.{0} = aleph 1) (h : ContainsBetaNat P.T) :
    Profile (Space P) := by
  have ht : OrdinalTests (Space P) := Leaves.ordinal_tests (Core.ordinal_tests hch)
  have : T0Space (Core P) := Core.t0
  exact {
    beta := beta h
    pseudo := ht.pseudo
    generated := ht.generated
    alphaOne := sequence_tests
    alphaFour := Alpha.three_four (Alpha.two_three (Alpha.one_two sequence_tests))
    quasiSober := Leaves.quasi_sober Core.quasi_sober
    t0 := Leaves.t0
    countableDim := Leaves.countable_dimensional Core.countable_dimensional
    semiregular := regular_basis
    density := density_small P
    cardinal := space_size P
    pi := pi_character
    baire := Leaves.baire
    localConnected := locally_connected
    connected := Leaves.connected
    contractible := unit_contraction.1
    isolated := ⟨_, open_hub⟩
    hSpace := unit_contraction.2
  }

theorem pseudo_iff_ch {P : Setup} (t : P.T) :
    Pseudo (Space P) ↔ Cardinal.continuum.{0} = aleph 1 :=
  ⟨ch_of_pseudo t, fun hch ↦ (Leaves.ordinal_tests (R := joints P)
    (Core.ordinal_tests hch)).pseudo⟩

end

end TopologyByExample.CubeBeta.Layers
