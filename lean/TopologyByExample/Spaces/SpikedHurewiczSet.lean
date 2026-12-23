/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.GroupableSums
public import TopologyByExample.Theorems.GroupableClosedSubspaces
public import TopologyByExample.Theorems.FilterSubspaces
public import TopologyByExample.Theorems.HurewiczGroupable
public import TopologyByExample.Theorems.OmegaSelectionPowers
public import TopologyByExample.Theorems.RetractGames
public import TopologyByExample.Theorems.PolishSpacesProperties
public import TopologyByExample.Spaces.MengerNonSigmaCompactRealSet
import all TopologyByExample.Theorems.CoverGames

/-!
# Menger sets with countably many points added off a line

For a subset `A` of a separable metrizable space `M` we add to `A × {0}` a countable set of points
of `M × ℝ` with nonzero second coordinate. The result is a continuous image of the sum of `A` and a
countable discrete space, and `A` is a closed subspace.

There are two choices of the added points. Finitely many points at each height `1 / (n + 1)`,
accumulating at every point of `M × {0}`, are isolated and give a Baire space. A product of a
countable dense subset of `M` and the nonzero rationals gives a nowhere locally compact space which
is not Baire.

We apply both to a set of reals which is not σ-compact and all of whose finite powers are Hurewicz,
and to a filter on `ℕ`, as a subspace of Cantor space, all of whose finite powers are Menger and
which does not have groupable ω-subcovers.

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

open Set Filter Topology TopologicalSpace
namespace TopologyByExample.SpikedSet

variable {M ι : Type*} [TopologicalSpace M]

/-- The copy of `A` at height zero together with the points `d i`. -/
def carrier (A : Set M) (d : ι → M × ℝ) : Set (M × ℝ) := {p | p.1 ∈ A ∧ p.2 = 0} ∪ range d

/-- The set `A` with the points `d i` added. -/
abbrev Space (A : Set M) (d : ι → M × ℝ) : Type _ := carrier A d

variable {A : Set M} {d : ι → M × ℝ}

/-- The points of `A`. -/
def base (a : A) : Space A d := ⟨(a, 0), Or.inl ⟨a.property, rfl⟩⟩

/-- The added points. -/
def added (i : ι) : Space A d := ⟨d i, Or.inr ⟨i, rfl⟩⟩

omit [TopologicalSpace M] in
theorem range_base (hd : ∀ i, 0 < (d i).2) : range (base : A → Space A d) = {p | p.val.2 = 0} := by
  ext ⟨p, hp⟩
  refine ⟨fun ⟨a, ha⟩ ↦ ha ▸ rfl, fun h ↦ ?_⟩
  rcases hp with hp | ⟨i, rfl⟩
  · exact ⟨⟨p.1, hp.1⟩, Subtype.ext (Prod.ext rfl hp.2.symm)⟩
  · exact absurd h (hd i).ne'

/-- `A` is a closed subspace. -/
theorem isClosedEmbedding_base (hd : ∀ i, 0 < (d i).2) :
    IsClosedEmbedding (base : A → Space A d) := by
  refine ⟨.of_comp (by unfold base; fun_prop) continuous_subtypeVal.fst
    (g := fun p : Space A d ↦ p.val.1) ?_, ?_⟩
  · exact IsEmbedding.subtypeVal
  · rw [range_base hd]
    exact isClosed_eq continuous_subtypeVal.snd continuous_const

/-- Compact exhaustions restrict to `A`. -/
theorem not_sigmaCompact (hd : ∀ i, 0 < (d i).2) (h : ¬SigmaCompactSpace A) :
    ¬SigmaCompactSpace (Space A d) := fun _ ↦ h (isClosedEmbedding_base hd).sigmaCompactSpace

/-- The sum of `A` and the index set maps onto the space. -/
def cover : A ⊕ ι → Space A d := Sum.elim base added

omit [TopologicalSpace M] in
theorem surjective_cover : Function.Surjective (cover : A ⊕ ι → Space A d) := by
  rintro ⟨p, hp | ⟨i, rfl⟩⟩
  · exact ⟨.inl ⟨p.1, hp.1⟩, Subtype.ext (Prod.ext rfl hp.2.symm)⟩
  · exact ⟨.inr i, rfl⟩

section Selection

open CoverGames SelectionPrinciples

/-- Groupable ω-subcovers restrict to `A`. -/
theorem not_omegaChooseGroupable (hd : ∀ i, 0 < (d i).2) (h : ¬OmegaChooseGroupable A) :
    ¬OmegaChooseGroupable (Space A d) := fun h' ↦
  h (h'.of_isClosedEmbedding (isClosedEmbedding_base hd))

variable [TopologicalSpace ι] [DiscreteTopology ι]

theorem continuous_cover : Continuous (cover : A ⊕ ι → Space A d) := by
  refine Continuous.sumElim ?_ continuous_of_discreteTopology
  unfold base
  fun_prop

variable [Countable ι]

omit [DiscreteTopology ι] in
private theorem countable_strategic : Wins .point .fin .history ι :=
  (markov_of_countable (X := ι)).strategic.finite

/-- Adding countably many points preserves the ω-Menger property. -/
theorem omegaMenger (h : Wins .omega .fin .sequence A) :
    Wins .omega .fin .sequence (Space A d) := by
  have hs : Wins .omega .fin .sequence (A ⊕ ι) := (wins_iff (Homeomorph.sumComm _ _)).mp
    (TargetTransfers.sum_omega countable_strategic h)
  refine omega_selection_iff_fin.mpr fun n ↦ Rule.wins.mp ?_
  exact (Rule.wins.mpr (omega_selection_iff_fin.mp hs n)).surj Memory.sequence.self
    (f := Pi.map fun _ ↦ cover) (.piMap fun _ ↦ continuous_cover) (.piMap fun _ ↦ surjective_cover)

/-- Adding countably many points preserves groupable ω-subcovers of an ω-Menger space. -/
theorem omegaChooseGroupable (h : Wins .omega .fin .sequence A) (hg : OmegaChooseGroupable A) :
    OmegaChooseGroupable (Space A d) :=
  (OmegaChooseGroupable.sum_of_strategicMenger countable_strategic h hg).image continuous_cover
    surjective_cover

end Selection

variable [SeparableSpace M] [Nonempty M]

section Spikes

variable (M) in
/-- Finitely many points at each height `1 / (n + 1)`. -/
def spikes (q : ℕ × ℕ) : M × ℝ := (denseSeq M (min q.1 q.2), 1 / ((q.2 : ℝ) + 1))

theorem spikes_pos (q : ℕ × ℕ) : 0 < (spikes M q).2 := by
  simp only [spikes]
  positivity

/-- The spikes are isolated. -/
theorem isOpen_spike [T1Space M] (q : ℕ × ℕ) : IsOpen {(added q : Space A (spikes M))} := by
  let W : Set (Space A (spikes M)) := {p | 1 / ((q.2 : ℝ) + 2) < p.val.2}
  have hW : IsOpen W := isOpen_lt continuous_const continuous_subtypeVal.snd
  have hq : (added q : Space A (spikes M)) ∈ W := by
    change 1 / ((q.2 : ℝ) + 2) < 1 / ((q.2 : ℝ) + 1)
    exact one_div_lt_one_div_of_lt (by positivity) (by linarith)
  have hf : W.Finite := by
    refine ((finite_Iic q.2).prod (finite_Iic q.2) |>.image added).subset ?_
    rintro ⟨_, hp | ⟨r, rfl⟩⟩ hr
    · exact absurd (hp.2 ▸ hr : 1 / ((q.2 : ℝ) + 2) < 0) (not_lt.mpr (by positivity))
    have h : (r.2 : ℝ) + 1 < q.2 + 2 := (one_div_lt_one_div (by positivity) (by positivity)).mp hr
    have h' : r.2 ≤ q.2 := by
      have : r.2 + 1 < q.2 + 2 := by exact_mod_cast h
      lia
    exact ⟨(min r.1 r.2, r.2), ⟨(min_le_right _ _).trans h', h'⟩, by simp [added, spikes]⟩
  exact isOpen_singleton_of_finite_mem_nhds _ (hW.mem_nhds hq) hf

/-- The isolated points are dense. -/
theorem denseRange_spike : DenseRange (added : ℕ × ℕ → Space A (spikes M)) := by
  rw [DenseRange, Subtype.dense_iff]
  rintro ⟨a, t⟩ (⟨-, h0⟩ | ⟨q, h⟩)
  swap
  · exact subset_closure ⟨_, ⟨q, rfl⟩, h⟩
  obtain rfl : t = 0 := h0
  refine mem_closure_iff_nhds.mpr fun U hU ↦ ?_
  obtain ⟨V, hV, W, hW, hVW⟩ := mem_nhds_prod_iff.mp hU
  obtain ⟨_, hi, i, rfl⟩ := mem_closure_iff_nhds.mp (denseRange_denseSeq M a) V hV
  obtain ⟨n, hn, hin⟩ := ((tendsto_one_div_add_atTop_nhds_zero_nat (𝕜 := ℝ)).eventually hW |>.and
    (eventually_ge_atTop i)).exists
  exact ⟨spikes M (i, n), hVW ⟨by simpa [spikes, hin] using hi, hn⟩, _, ⟨(i, n), rfl⟩, rfl⟩

/-- The isolated points make the space Baire. -/
theorem baire_spikes [T1Space M] : BaireSpace (Space A (spikes M)) := by
  refine ⟨fun f ho hd ↦ (denseRange_spike (A := A)).mono ?_⟩
  rintro _ ⟨q, rfl⟩
  refine mem_iInter.mpr fun n ↦ ?_
  obtain ⟨_, rfl, hx⟩ := (hd n).inter_open_nonempty _ (isOpen_spike q) ⟨_, rfl⟩
  exact hx

/-- A space of this kind has an isolated point. -/
theorem hasIsolatedPoint_spikes [T1Space M] : HasIsolatedPoint (Space A (spikes M)) :=
  ⟨_, isOpen_spike (0, 0)⟩

end Spikes

section Grid

variable (M) in
/-- The product of a countable dense subset of `M` and one of the positive reals. -/
def grid (q : ℕ × ℕ) : M × ℝ := (denseSeq M q.1, denseSeq (Ioi (0 : ℝ)) q.2)

theorem grid_pos (q : ℕ × ℕ) : 0 < (grid M q).2 := (denseSeq (Ioi (0 : ℝ)) q.2).property

/-- The added points are dense. -/
theorem denseRange_grid : DenseRange (added : ℕ × ℕ → Space A (grid M)) := by
  rw [DenseRange, Subtype.dense_iff]
  rintro ⟨a, t⟩ (⟨-, h0⟩ | ⟨q, h⟩)
  swap
  · exact subset_closure ⟨_, ⟨q, rfl⟩, h⟩
  obtain rfl : t = 0 := h0
  refine mem_closure_iff_nhds.mpr fun U hU ↦ ?_
  obtain ⟨V, hV, W, hW, hVW⟩ := mem_nhds_prod_iff.mp hU
  obtain ⟨_, hi, i, rfl⟩ := mem_closure_iff_nhds.mp (denseRange_denseSeq M a) V hV
  obtain ⟨W', hW'W, hW', h0⟩ := mem_nhds_iff.mp hW
  have hc : (0 : ℝ) ∈ closure (Ioi 0) := by simp
  obtain ⟨s, hs, hs0⟩ := mem_closure_iff.mp hc W' hW' h0
  obtain ⟨_, hj, j, rfl⟩ := (denseRange_denseSeq (Ioi (0 : ℝ))).inter_open_nonempty
    (Subtype.val ⁻¹' W') (hW'.preimage continuous_subtypeVal) ⟨⟨s, hs0⟩, hs⟩
  exact ⟨grid M (i, j), hVW ⟨hi, hW'W hj⟩, _, ⟨(i, j), rfl⟩, rfl⟩

private theorem interior_added (q : ℕ × ℕ) :
    interior {(added q : Space A (grid M))} = ∅ := by
  by_contra hne
  obtain ⟨p, hp⟩ := ne_empty_iff_nonempty.mp hne
  obtain rfl : p = added q := interior_subset hp
  obtain ⟨U, hU, hUe⟩ := (IsInducing.subtypeVal (t := carrier A (grid M))).isOpen_iff.mp
    (isOpen_interior (s := {added q}))
  let g : Ioi (0 : ℝ) → M × ℝ := fun t ↦ (denseSeq M q.1, t)
  have hg : Continuous g := by fun_prop
  have hqU : denseSeq (Ioi (0 : ℝ)) q.2 ∈ g ⁻¹' U := by
    have h : (added q : Space A (grid M)) ∈ Subtype.val ⁻¹' U := hUe ▸ hp
    exact h
  have : ConnectedSpace (Ioi (0 : ℝ)) := Subtype.connectedSpace isConnected_Ioi
  have : Nontrivial (Ioi (0 : ℝ)) := ⟨⟨1, by simp⟩, ⟨2, by simp⟩, by simp⟩
  obtain ⟨_, hj, ⟨j, rfl⟩, hjq⟩ := ((denseRange_denseSeq (Ioi (0 : ℝ))).sdiff_singleton
    (denseSeq _ q.2)).inter_open_nonempty _ (hU.preimage hg) ⟨_, hqU⟩
  have h1 : (added (q.1, j) : Space A (grid M)) ∈ interior {added q} := by
    rw [← hUe]
    exact hj
  have h2 := congrArg (fun p : Space A (grid M) ↦ p.val.2) (interior_subset h1)
  exact hjq (Subtype.ext h2)

/-- No nonempty open subspace is Baire. -/
theorem not_baire_open [T1Space M] {V : Set (Space A (grid M))} (hV : IsOpen V)
    (hne : V.Nonempty) : ¬BaireSpace V := by
  intro _
  have := hne.to_subtype
  let C : Option (ℕ × ℕ) → Set (Space A (grid M)) := fun o ↦ o.elim (range base) fun q ↦ {added q}
  have hC (o) : IsClosed (C o) := by
    cases o with
    | none => exact (isClosedEmbedding_base grid_pos).isClosed_range
    | some q => exact isClosed_singleton
  have hCi (o) : interior (C o) = ∅ := by
    cases o with
    | none =>
      by_contra h
      obtain ⟨_, hq, q, rfl⟩ := (denseRange_grid (A := A)).inter_open_nonempty _ isOpen_interior
        (ne_empty_iff_nonempty.mp h)
      have := interior_subset hq
      simp only [C, Option.elim, range_base grid_pos] at this
      exact (grid_pos q).ne' this
    | some q => exact interior_added q
  obtain ⟨o, x, hx⟩ := nonempty_interior_of_iUnion_of_closed
    (f := fun o ↦ (Subtype.val ⁻¹' C o : Set V)) (fun o ↦ (hC o).preimage continuous_subtypeVal) (by
      refine eq_univ_of_forall fun x ↦ ?_
      obtain ⟨a | q, h⟩ := surjective_cover x.val
      · exact mem_iUnion.mpr ⟨none, a, h⟩
      · exact mem_iUnion.mpr ⟨some q, h.symm⟩)
  have : x.val ∈ interior (C o) := by
    refine interior_maximal ?_ (hV.isOpenMap_subtypeVal _ isOpen_interior) ⟨x, hx, rfl⟩
    rintro _ ⟨y, hy, rfl⟩
    exact (interior_subset hy : y ∈ Subtype.val ⁻¹' C o)
  exact absurd (hCi o ▸ this) (notMem_empty _)

/-- The space is not Baire. -/
theorem not_baire_grid [T1Space M] : ¬BaireSpace (Space A (grid M)) := fun _ ↦
  not_baire_open (A := A) (M := M) isOpen_univ ⟨added (0, 0), trivial⟩ isOpen_univ.baireSpace

/-- The space is nowhere locally compact. -/
theorem nowhereLocallyCompact_grid [T2Space M] :
    NowhereLocallyCompactSpace (Space A (grid M)) := by
  refine ⟨fun K hK ↦ ?_⟩
  by_contra h
  have := isCompact_iff_compactSpace.mp hK
  have hV : IsOpen (Subtype.val ⁻¹' interior K : Set K) :=
    isOpen_interior.preimage continuous_subtypeVal
  have := hV.baireSpace
  refine not_baire_open isOpen_interior (ne_empty_iff_nonempty.mp h) ?_
  let e : (Subtype.val ⁻¹' interior K : Set K) ≃ₜ interior K :=
    { toFun := fun x ↦ ⟨x.val.val, x.property⟩
      invFun := fun x ↦ ⟨⟨x.val, interior_subset x.property⟩, x.property⟩
      left_inv := fun _ ↦ rfl
      right_inv := fun _ ↦ rfl
      continuous_toFun := by fun_prop
      continuous_invFun := by fun_prop }
  exact e.symm.isOpenEmbedding.baireSpace

end Grid

end TopologyByExample.SpikedSet

namespace TopologyByExample.SpikedHurewiczSet

open CoverGames SelectionPrinciples SpikedSet

/-- A set of reals which is not σ-compact and all of whose finite powers are Hurewicz, chosen by the
existence theorem. -/
def hurewiczSet : Set ℝ := ScaleSets.exists_real_hurewicz_finite_powers_not_sigmaCompact.choose

/-- The defining properties of the chosen set. -/
theorem spec : (∀ n : ℕ, Hurewicz (Fin n → hurewiczSet)) ∧ ¬SigmaCompactSpace hurewiczSet :=
  let h := ScaleSets.exists_real_hurewicz_finite_powers_not_sigmaCompact.choose_spec
  ⟨h.2.1, h.2.2.1⟩

/-- The chosen set is ω-Menger. -/
theorem omegaMenger_set : Wins .omega .fin .sequence hurewiczSet :=
  omega_selection_of_fin fun n ↦ SatSEMengerSet.wins_of_menger (spec.1 n).menger

/-- The chosen set has groupable ω-subcovers. -/
theorem omegaChooseGroupable_set : OmegaChooseGroupable hurewiczSet :=
  .of_hurewicz_powers omegaMenger_set.countable spec.1

/-- The chosen set with isolated points converging to it. -/
abbrev Isolated : Type := SpikedSet.Space hurewiczSet (spikes ℝ)

/-- The chosen set with a countable dense-in-itself set added. -/
abbrev Dense : Type := SpikedSet.Space hurewiczSet (grid ℝ)

/-- The space is ω-Menger. -/
theorem isolated_omegaMenger : Wins .omega .fin .sequence Isolated :=
  SpikedSet.omegaMenger omegaMenger_set

/-- The space is ω-Menger. -/
theorem dense_omegaMenger : Wins .omega .fin .sequence Dense :=
  SpikedSet.omegaMenger omegaMenger_set

/-- The space has groupable ω-subcovers. -/
theorem isolated_omegaChooseGroupable : OmegaChooseGroupable Isolated :=
  SpikedSet.omegaChooseGroupable omegaMenger_set omegaChooseGroupable_set

/-- The space has groupable ω-subcovers. -/
theorem dense_omegaChooseGroupable : OmegaChooseGroupable Dense :=
  SpikedSet.omegaChooseGroupable omegaMenger_set omegaChooseGroupable_set

/-- The space is not σ-compact. -/
theorem isolated_not_sigmaCompact : ¬SigmaCompactSpace Isolated :=
  SpikedSet.not_sigmaCompact spikes_pos spec.2

/-- The space is not σ-compact. -/
theorem dense_not_sigmaCompact : ¬SigmaCompactSpace Dense :=
  SpikedSet.not_sigmaCompact grid_pos spec.2

/-- The space is metrizable. -/
theorem isolated_metrizable : MetrizableSpace Isolated := inferInstance

/-- The space is metrizable. -/
theorem dense_metrizable : MetrizableSpace Dense := inferInstance

/-- The space is a Baire space. -/
theorem isolated_baire : BaireSpace Isolated := baire_spikes

/-- The space is not a Baire space. -/
theorem dense_not_baire : ¬BaireSpace Dense := not_baire_grid

/-- The space has an isolated point. -/
theorem isolated_hasIsolatedPoint : HasIsolatedPoint Isolated := hasIsolatedPoint_spikes

/-- The space is nowhere locally compact. -/
theorem dense_nowhereLocallyCompact : NowhereLocallyCompactSpace Dense :=
  nowhereLocallyCompact_grid

instance : Nonempty Isolated := ⟨added (0, 0)⟩

instance : Nonempty Dense := ⟨added (0, 0)⟩

end TopologyByExample.SpikedHurewiczSet

namespace TopologyByExample.SpikedFilter

open CoverGames SelectionPrinciples SpikedSet GapFilter

/-- A filter on `ℕ`, as a set of points of Cantor space, with finite selections and arbitrarily late
prescribed gaps. -/
def filterSet : Set (ℕ → Bool) := points exists_menger_filter_zfc.choose

/-- The chosen set is ω-Menger. -/
theorem omegaMenger_set : Wins .omega .fin .sequence filterSet :=
  omega_selection_of_fin fun n ↦
    SatSEMengerSet.wins_of_menger (exists_menger_filter_zfc.choose_spec.2.2.power n)

/-- The chosen set does not have groupable ω-subcovers. -/
theorem not_omegaChooseGroupable_set : ¬OmegaChooseGroupable filterSet :=
  exists_menger_filter_zfc.choose_spec.2.1.not_omegaChooseGroupable_points
    exists_menger_filter_zfc.choose_spec.1

/-- The chosen set with isolated points converging to it. -/
abbrev Isolated : Type := SpikedSet.Space filterSet (spikes (ℕ → Bool))

/-- The chosen set with a countable dense-in-itself set added. -/
abbrev Dense : Type := SpikedSet.Space filterSet (grid (ℕ → Bool))

/-- The space is ω-Menger. -/
theorem isolated_omegaMenger : Wins .omega .fin .sequence Isolated :=
  SpikedSet.omegaMenger omegaMenger_set

/-- The space is ω-Menger. -/
theorem dense_omegaMenger : Wins .omega .fin .sequence Dense :=
  SpikedSet.omegaMenger omegaMenger_set

/-- The space does not have groupable ω-subcovers. -/
theorem isolated_not_omegaChooseGroupable : ¬OmegaChooseGroupable Isolated :=
  SpikedSet.not_omegaChooseGroupable spikes_pos not_omegaChooseGroupable_set

/-- The space does not have groupable ω-subcovers. -/
theorem dense_not_omegaChooseGroupable : ¬OmegaChooseGroupable Dense :=
  SpikedSet.not_omegaChooseGroupable grid_pos not_omegaChooseGroupable_set

/-- The space is metrizable. -/
theorem isolated_metrizable : MetrizableSpace Isolated := inferInstance

/-- The space is metrizable. -/
theorem dense_metrizable : MetrizableSpace Dense := inferInstance

/-- The space is a Baire space. -/
theorem isolated_baire : BaireSpace Isolated := baire_spikes

/-- The space is not a Baire space. -/
theorem dense_not_baire : ¬BaireSpace Dense := not_baire_grid

/-- The space has an isolated point. -/
theorem isolated_hasIsolatedPoint : HasIsolatedPoint Isolated := hasIsolatedPoint_spikes

/-- The space is nowhere locally compact. -/
theorem dense_nowhereLocallyCompact : NowhereLocallyCompactSpace Dense :=
  nowhereLocallyCompact_grid

instance : Nonempty Isolated := ⟨added (0, 0)⟩

instance : Nonempty Dense := ⟨added (0, 0)⟩

end TopologyByExample.SpikedFilter
