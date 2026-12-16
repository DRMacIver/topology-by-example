/-
Copyright (c) 2026 Deklan Webster, David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster, David R. MacIver
-/
module

public import Mathlib.Analysis.Real.Cardinality
public import Mathlib.Topology.Baire.CompleteMetrizable
import Mathlib.Topology.DiscreteSubset
public import Mathlib.Topology.MetricSpace.HausdorffDistance
public import Mathlib.Topology.MetricSpace.Perfect
public import Mathlib.Topology.MetricSpace.Polish
public import Mathlib.Topology.Separation.PerfectlyNormal
public import Mathlib.Topology.UnitInterval
public import TopologyByExample.Spaces.CompactHausdorff.Bundle01
public import TopologyByExample.Spaces.UnitInterval
public import TopologyByExample.Theorems.Category
public import TopologyByExample.Theorems.Compactness.Bundle01
public import TopologyByExample.Theorems.Disconnectedness
public import TopologyByExample.Theorems.General.Bundle07
public import TopologyByExample.Theorems.General.Bundle08
public import TopologyByExample.Theorems.GridProperties
public import TopologyByExample.Theorems.Polish.Bundle01
public import TopologyByExample.Theorems.PolishSpacesProperties
public import TopologyByExample.Theorems.Submetrizable

/-!
# `TopologyByExample.Spaces.RealAndMetric.Bundle07`

Consolidated from 4 module(s) to reduce build overhead.

This file was consolidated by Antigravity (Google's AI model) working under the
direction of David R. MacIver, who reviews it and is responsible for it.
-/
-- Source: TopologyByExample.Spaces.DiagonalSequenceLine
section _Consolidated_001

/-!
# A locally compact submetrizable space failing countable metacompactness

We adapt the diagonal argument in A. Leiderman and P. Szeptycki, *On Δ-spaces*,
Israel J. Math. 268 (2025), 117–146, Example 4.5. Choosing distinct real limits
before selecting the convergent sequences gives a continuous injection into the real line.
The isolated points at level zero supply an uncountable ground set for the sequences.

## Main results

* `DiagonalSequenceLine.locallyCompactSpace`, `firstCountableTopology`,
  `zeroDimensionalSpace`, `scatteredSpace`, `submetrizableSpace`.
* `DiagonalSequenceLine.not_countablyMetacompactSpace`.

This file was written by Codex (OpenAI's AI model) working under the direction of
Deklan Webster.
-/

@[expose] public noncomputable section

open Set Filter Topology TopologicalSpace Cardinal

namespace TopologyByExample

namespace DiagonalSequenceLine

/-- A request prescribes a level and a countable set of candidate sequence terms. -/
abbrev Request := ℕ × (ℕ → ℝ)

private theorem mk_request : #Request = 𝔠 := by
  simp only [mk_prod, mk_arrow, lift_id, mk_nat, mk_real, continuum_power_aleph0,
    aleph0_mul_continuum]

private theorem mk_closed {S : Set ℝ} (hS : IsClosed S) (hu : ¬S.Countable) : #S = 𝔠 := by
  refine le_antisymm (mk_set_le _ |>.trans_eq mk_real) ?_
  obtain ⟨f, hf, -, hinj⟩ := hS.exists_nat_bool_injection_of_not_countable hu
  let g : (ℕ → Bool) → S := fun v ↦ ⟨f v, hf (mem_range_self v)⟩
  have hg : Function.Injective g := fun _ _ h ↦ hinj (congrArg Subtype.val h)
  have hc : #(ℕ → Bool) = 𝔠 := by simp [mk_pi, two_power_aleph0]
  exact hc.ge.trans (mk_le_of_injective hg)

/-- Choose a different real for each request, in the prescribed closure whenever possible
for the diagonal argument. -/
theorem exists_labels :
    ∃ p : Request → ℝ, Function.Injective p ∧
      ∀ i, ¬(closure (range i.2)).Countable → p i ∈ closure (range i.2) := by
  classical
  let e : Request ≃ BernsteinRecursion.Index :=
    (Cardinal.eq.mp (mk_request.trans BernsteinRecursion.cardinal_index.symm)).some
  let C (i : Request) : Set ℝ :=
    if (closure (range i.2)).Countable then univ else closure (range i.2)
  have hc (i : Request) : #(C i) = 𝔠 := by
    unfold C
    split
    · rw [mk_univ, mk_real]
    · exact mk_closed isClosed_closure ‹_›
  let T := C ∘ e.symm
  have hT : ∀ a, #(T a) = 𝔠 := fun a ↦ hc (e.symm a)
  refine ⟨fun i ↦ (BernsteinRecursion.pairs T hT (e i)).1,
    (BernsteinRecursion.first_injective T hT).comp e.injective, ?_⟩
  intro i hu
  simpa only [T, Function.comp_apply, Equiv.symm_apply_apply, C, hu, ↓reduceIte] using
    (BernsteinRecursion.pairs_spec T hT (e i)).1

/-- The real assigned to each request. -/
def label : Request → ℝ := exists_labels.choose

/-- Distinct requests have distinct labels. -/
theorem label_injective : Function.Injective label := exists_labels.choose_spec.1

/-- The ground set of isolated points at level zero. -/
def ground : Set ℝ := {r | ∃ i : Request, i.1 = 0 ∧ label i = r}

/-- The ground set is uncountable. -/
theorem ground_uncountable : ¬ground.Countable := by
  intro hc
  let g : ℝ → ℝ := fun r ↦ label (0, fun _ ↦ r)
  have hg : Function.Injective g := fun _ _ h ↦
    congrFun (congrArg Prod.snd (label_injective h)) 0
  apply not_countable_univ (α := ℝ)
  apply (hc.preimage hg).mono
  exact fun r _ ↦ ⟨(0, fun _ ↦ r), rfl, rfl⟩

/-- Positive levels use countable subsets of the ground set with uncountable closure. -/
def Active (i : Request) : Prop :=
  0 < i.1 ∧ range i.2 ⊆ ground ∧ ¬(closure (range i.2)).Countable

/-- Each real receives a sequence, constant except at the active labels. -/
theorem exists_sequence (r : ℝ) :
    ∃ s : ℕ → ℝ, Tendsto s atTop (𝓝 r) ∧
      (∀ k, s k = r ∨ s k ∈ ground) ∧ (r ∈ ground → ∀ k, s k = r) ∧
      ∀ i, Active i → label i = r → ∀ k, s k ∈ range i.2 := by
  by_cases h : ∃ i, Active i ∧ label i = r
  · obtain ⟨i, hi, rfl⟩ := h
    obtain ⟨s, hs, ht⟩ := mem_closure_iff_seq_limit.mp
      (exists_labels.choose_spec.2 i hi.2.2)
    refine ⟨s, ht, fun k ↦ Or.inr (hi.2.1 (hs k)), ?_, ?_⟩
    · rintro ⟨j, hj, he⟩
      exact (hi.1.ne' ((congrArg Prod.fst (label_injective he)).symm.trans hj)).elim
    · intro j _ he
      exact label_injective he ▸ hs
  · exact ⟨fun _ ↦ r, tendsto_const_nhds, fun _ ↦ Or.inl rfl, fun _ _ ↦ rfl,
      fun i hi he ↦ (h ⟨i, hi, he⟩).elim⟩

end DiagonalSequenceLine

/-- The real line with neighbourhoods determined by the chosen sequences. -/
structure DiagonalSequenceLine where
  /-- Coordinate in the ordinary real line. -/
  coord : ℝ

namespace DiagonalSequenceLine

/-- The coordinate determines the point. -/
theorem coord_injective : Function.Injective coord := fun _ _ h ↦ congrArg mk h

/-- The new line has cardinality continuum. -/
theorem cardinality : #DiagonalSequenceLine = 𝔠 :=
  (Cardinal.mk_congr (show DiagonalSequenceLine ≃ ℝ from
    ⟨coord, mk, fun _ ↦ rfl, fun _ ↦ rfl⟩)).trans mk_real

/-- The sequence assigned to a point. -/
def terms (x : DiagonalSequenceLine) (k : ℕ) : DiagonalSequenceLine :=
  ⟨(exists_sequence x.coord).choose k⟩

/-- Every term other than the given point lies in the ground set. -/
theorem terms_mem (x : DiagonalSequenceLine) (k : ℕ) : terms x k = x ∨ (terms x k).coord ∈ ground :=
  ((exists_sequence x.coord).choose_spec.2.1 k).imp (congrArg mk) id

/-- At a ground point the assigned sequence is constant. -/
theorem terms_ground {x : DiagonalSequenceLine} (hx : x.coord ∈ ground) (k : ℕ) : terms x k = x :=
  congrArg mk ((exists_sequence x.coord).choose_spec.2.2.1 hx k)

instance : TopologicalSpace DiagonalSequenceLine where
  IsOpen U := ∀ x ∈ U, ∀ᶠ k in atTop, terms x k ∈ U
  isOpen_univ _ _ := Eventually.of_forall fun _ ↦ trivial
  isOpen_inter _ _ hu hv x hx := (hu x hx.1).and (hv x hx.2)
  isOpen_sUnion S hS x hx := by
    obtain ⟨U, hU, hxU⟩ := hx
    exact (hS U hU x hxU).mono fun _ hk ↦ mem_sUnion_of_mem hk hU

/-- The coordinate map is a continuous injection into the usual line. -/
theorem continuous_coord : Continuous coord := by
  rw [continuous_def]
  intro U hu x hx
  exact (exists_sequence x.coord).choose_spec.1 (hu.mem_nhds hx)

/-- The ordinary metric topology is coarser than the new topology. -/
instance submetrizableSpace : SubmetrizableSpace DiagonalSequenceLine := by
  refine ⟨TopologicalSpace.induced coord inferInstance,
    continuous_iff_le_induced.mp continuous_coord, ?_⟩
  let : TopologicalSpace DiagonalSequenceLine := TopologicalSpace.induced coord inferInstance
  exact (show IsEmbedding coord from ⟨⟨rfl⟩, coord_injective⟩).metrizableSpace

/-- The ordinary continuous real functions separate points. -/
theorem functionallyHausdorffSpace : FunctionallyHausdorffSpace DiagonalSequenceLine :=
  inferInstance

/-- The point together with the tail starting at position `n`. -/
def basic (x : DiagonalSequenceLine) (n : ℕ) : Set DiagonalSequenceLine :=
  insert x (range fun k ↦ terms x (k + n))

/-- Each basic tail neighbourhood is open. -/
theorem basic_open (x : DiagonalSequenceLine) (n : ℕ) : IsOpen (basic x n) := by
  have ht : ∀ᶠ k in atTop, terms x k ∈ basic x n :=
    (eventually_ge_atTop n).mono fun k hk ↦
      Or.inr ⟨k - n, congrArg (terms x) (Nat.sub_add_cancel hk)⟩
  rintro y (rfl | ⟨k, rfl⟩)
  · exact ht
  · rcases terms_mem x (k + n) with h | h
    · simpa only [h] using ht
    · exact Eventually.of_forall fun j ↦ (terms_ground h j).symm ▸ Or.inr (mem_range_self k)

/-- Each basic tail neighbourhood is compact. -/
theorem basic_compact (x : DiagonalSequenceLine) (n : ℕ) : IsCompact (basic x n) := by
  have h : Tendsto (terms x) atTop (𝓝 x) := by
    apply tendsto_def.mpr
    intro U hu
    obtain ⟨V, hvu, hv, hx⟩ := mem_nhds_iff.mp hu
    exact (hv x hx).mono fun _ hk ↦ hvu hk
  exact (h.comp (tendsto_add_atTop_nat n)).isCompact_insert_range

/-- The tails form a countable basis of compact open neighbourhoods. -/
theorem nhds_basis (x : DiagonalSequenceLine) : (𝓝 x).HasBasis (fun _ : ℕ ↦ True) (basic x) := by
  constructor
  intro U
  constructor
  · intro hu
    obtain ⟨V, hvu, hv, hx⟩ := mem_nhds_iff.mp hu
    obtain ⟨n, hn⟩ := eventually_atTop.mp (hv x hx)
    refine ⟨n, trivial, ?_⟩
    rintro _ (rfl | ⟨k, rfl⟩)
    · exact hvu hx
    · exact hvu (hn _ (Nat.le_add_left _ _))
  · rintro ⟨n, _, hn⟩
    exact mem_of_superset ((basic_open x n).mem_nhds (mem_insert _ _)) hn

/-- Every neighbourhood contains a compact neighbourhood of its point. -/
instance locallyCompactSpace : LocallyCompactSpace DiagonalSequenceLine where
  local_compact_nhds x U hu := by
    obtain ⟨n, _, hn⟩ := (nhds_basis x).mem_iff.mp hu
    exact ⟨basic x n, (basic_open x n).mem_nhds (mem_insert _ _), hn, basic_compact x n⟩

/-- The sequence tails give a countable local basis at each point. -/
instance firstCountableTopology : FirstCountableTopology DiagonalSequenceLine where
  nhds_generated_countable x := (nhds_basis x).isCountablyGenerated

/-- Compactness makes the basic open sets closed as well. -/
instance zeroDimensionalSpace : ZeroDimensionalSpace DiagonalSequenceLine := by
  rw [zeroDimensionalSpace_iff_nhds_hasBasis_isClopen]
  intro x
  constructor
  intro U
  constructor
  · intro hu
    obtain ⟨n, _, hn⟩ := (nhds_basis x).mem_iff.mp hu
    exact ⟨basic x n, ⟨⟨(basic_compact x n).isClosed, basic_open x n⟩, mem_insert _ _⟩, hn⟩
  · rintro ⟨V, ⟨hv, hx⟩, hs⟩
    exact mem_of_superset (hv.isOpen.mem_nhds hx) hs

/-- The ground points are isolated, and every basic set meets their complement
in at most one point. -/
instance scatteredSpace : ScatteredSpace DiagonalSequenceLine := by
  apply scatteredSpace_iff_exists_isolated.mpr
  intro S hs
  by_cases h : ∃ x ∈ S, x.coord ∈ ground
  · obtain ⟨x, hx, hg⟩ := h
    have ho : IsOpen ({x} : Set DiagonalSequenceLine) := by
      rintro y (rfl : y = x)
      exact Eventually.of_forall (terms_ground hg)
    exact ⟨x, hx, {x}, ho.mem_nhds rfl, inter_subset_left⟩
  · obtain ⟨x, hx⟩ := hs
    refine ⟨x, hx, basic x 0, (basic_open x 0).mem_nhds (mem_insert _ _), ?_⟩
    rintro y ⟨hy, hys⟩
    rcases hy with hy | ⟨k, rfl⟩
    · exact hy
    · exact (terms_mem x (k + 0)).resolve_right fun hg ↦ h ⟨_, hys, hg⟩

/-- Labels above level `n`. -/
def high (n : ℕ) : Set DiagonalSequenceLine := {x | ∃ i : Request, n < i.1 ∧ label i = x.coord}

/-- Each high level is closed. -/
theorem high_closed (n : ℕ) : IsClosed (high n) := by
  apply isOpen_compl_iff.mp
  intro x hx
  refine Eventually.of_forall fun k hk ↦ ?_
  rcases terms_mem x k with he | ⟨j, hj, he⟩
  · exact hx (he ▸ hk)
  · obtain ⟨i, hi, hi'⟩ := hk
    have : i.1 = 0 := (congrArg Prod.fst (label_injective (hi'.trans he.symm))).trans hj
    exact (Nat.not_lt_zero n) (this ▸ hi)

/-- The high levels have empty intersection. -/
theorem high_empty : ⋂ n, high n = ∅ := by
  refine eq_empty_iff_forall_notMem.mpr fun x hx ↦ ?_
  obtain ⟨i, _, hi⟩ := mem_iInter.mp hx 0
  obtain ⟨j, hj, hj'⟩ := mem_iInter.mp hx i.1
  exact hj.ne (congrArg Prod.fst (label_injective (hi.trans hj'.symm)))

/-- Each open superset of a high level misses at most countably many ground points. -/
theorem ground_sdiff_countable (n : ℕ) {U : Set DiagonalSequenceLine} (ho : IsOpen U)
    (hu : high n ⊆ U) :
    (ground \ mk ⁻¹' U).Countable := by
  by_contra h
  obtain ⟨Q, hc, hs, hd⟩ := exists_countable_dense_subset (ground \ mk ⁻¹' U)
  have hne : Q.Nonempty := by
    by_contra! he
    rw [he, closure_empty] at hd
    exact h (countable_empty.mono hd)
  obtain ⟨f, rfl⟩ := hc.exists_eq_range hne
  let i : Request := (n + 1, f)
  have hi : Active i := ⟨Nat.zero_lt_succ n, hs.trans sdiff_subset, fun hc' ↦ h (hc'.mono hd)⟩
  have hx : mk (label i) ∈ U := hu ⟨i, Nat.lt_succ_self n, rfl⟩
  obtain ⟨k, hk⟩ := (ho _ hx).exists
  exact (hs ((exists_sequence (label i)).choose_spec.2.2.2 i hi rfl k)).2 hk

/-- Countable metacompactness would expand the decreasing closed levels to open supersets
with empty intersection, contradicting the uncountability of the ground set. -/
theorem not_countablyMetacompactSpace : ¬CountablyMetacompactSpace DiagonalSequenceLine := by
  intro h
  have hm : Antitone high := by
    rintro n m hnm x ⟨i, hi, he⟩
    exact ⟨i, hnm.trans_lt hi, he⟩
  obtain ⟨G, ho, hs, he⟩ :=
    exists_open_supersets_of_countablyMetacompactSpace high high_closed hm high_empty
  apply ground_uncountable
  apply (countable_iUnion fun n ↦ ground_sdiff_countable n (ho n) (hs n)).mono
  intro r hr
  by_contra hn
  have hx : mk r ∈ ⋂ n, G n := mem_iInter.mpr fun n ↦
    by_contra fun h' ↦ hn (mem_iUnion.mpr ⟨n, hr, h'⟩)
  rw [he] at hx
  exact hx

end DiagonalSequenceLine

end TopologyByExample

end

end _Consolidated_001

-- Source: TopologyByExample.Spaces.FibreLine
section _Consolidated_002

/-!
# A semimetrizable line with uncountable fibres

A neighbourhood at a point contains all nearby fibres except possibly
the one containing that point. This prevents both a Gδ diagonal and
a σ-locally finite network.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public section

open Set Topology TopologicalSpace Filter

namespace TopologyByExample.FibreLine

/-- A copy of the reals over each real number. -/
@[ext] structure Space where
  /-- The base coordinate. -/
  base : ℝ
  /-- The point's position in its fibre. -/
  pos : ℝ

instance : Nontrivial Space := ⟨⟨0, 0⟩, ⟨0, 1⟩, by simp⟩

/-- A point together with the other fibres over a set. -/
def patch (p : Space) (V : Set ℝ) : Set Space :=
  {q | q = p ∨ q.base ≠ p.base ∧ q.base ∈ V}

private theorem mono {V W : Set ℝ} (p) (h : V ⊆ W) : patch p V ⊆ patch p W := by
  rintro q (rfl | ⟨hne, hv⟩)
  · exact Or.inl rfl
  exact Or.inr ⟨hne, h hv⟩

instance : TopologicalSpace Space where
  IsOpen U := ∀ p ∈ U, ∃ V : Set ℝ, IsOpen V ∧ p.base ∈ V ∧ patch p V ⊆ U
  isOpen_univ := fun _ _ ↦ ⟨univ, isOpen_univ, trivial, subset_univ _⟩
  isOpen_inter U W hu hw := by
    intro p hp
    obtain ⟨A, ha, hp', hs⟩ := hu p hp.1
    obtain ⟨B, hb, hp'', ht⟩ := hw p hp.2
    exact ⟨_, ha.inter hb, ⟨hp', hp''⟩, subset_inter ((mono _ inter_subset_left).trans hs)
      ((mono _ inter_subset_right).trans ht)⟩
  isOpen_sUnion S hs := by
    intro p hp
    obtain ⟨U, hu, hp⟩ := mem_sUnion.mp hp
    obtain ⟨V, hv, hp', ht⟩ := hs U hu p hp
    exact ⟨_, hv, hp', ht.trans (subset_sUnion_of_mem hu)⟩

private theorem op {U : Set Space} :
    IsOpen U ↔ ∀ p ∈ U, ∃ V : Set ℝ, IsOpen V ∧ p.base ∈ V ∧ patch p V ⊆ U := Iff.rfl

private theorem patch_open {p : Space} {V : Set ℝ} (h : IsOpen V) (hp : p.base ∈ V) :
    IsOpen (patch p V) := by
  apply op.mpr
  rintro q (rfl | ⟨hne, hq⟩)
  · exact ⟨_, h, hp, Subset.rfl⟩
  refine ⟨V \ {p.base}, h.sdiff isClosed_singleton, ⟨hq, hne⟩, ?_⟩
  rintro r (rfl | ⟨_, hr, hn⟩)
  · exact Or.inr ⟨hne, hq⟩
  exact Or.inr ⟨hn, hr⟩

private theorem basic {S : Set Space} {p} (hs : S ∈ 𝓝 p) :
    ∃ V : Set ℝ, IsOpen V ∧ p.base ∈ V ∧ patch p V ⊆ S := by
  obtain ⟨W, hw, hw', hp⟩ := mem_nhds_iff.mp hs
  obtain ⟨V, hv, hp', ht⟩ := op.mp hw' _ hp
  exact ⟨_, hv, hp', ht.trans hw⟩

instance : T1Space Space := by
  apply t1Space_iff_exists_open.mpr
  intro p q h
  by_cases he : q.base = p.base
  · exact ⟨_, patch_open (p := p) isOpen_univ trivial, Or.inl rfl,
      fun hq ↦ hq.elim h.symm fun hh ↦ hh.1 he⟩
  exact ⟨_, patch_open (p := p) (isClosed_singleton (x := q.base)).isOpen_compl (Ne.symm he),
    Or.inl rfl, fun hq ↦ hq.elim h.symm fun hh ↦ hh.2 rfl⟩

instance : Develop.Semi Space := by
  let B (n : ℕ) (p : Space) := patch p (Metric.ball p.base (1 / (n + 1 : ℝ)))
  refine ⟨inferInstance, B, ?_, ?_⟩
  · rintro n p q (rfl | ⟨hne, h⟩)
    · exact Or.inl rfl
    exact Or.inr ⟨hne.symm, Metric.mem_ball'.mpr (Metric.mem_ball.mp h)⟩
  intro p
  apply hasBasis_iff.mpr
  intro S
  constructor
  · intro hs
    obtain ⟨V, hv, hp, ht⟩ := basic hs
    obtain ⟨n, _, hn⟩ := Metric.nhds_basis_ball_inv_nat_succ.mem_iff.mp (hv.mem_nhds hp)
    exact ⟨n, trivial, (mono p hn).trans ht⟩
  rintro ⟨n, _, hn⟩
  exact mem_of_superset ((patch_open (p := p) Metric.isOpen_ball
    (Metric.mem_ball_self (by positivity : 0 < 1 / (n + 1 : ℝ)))).mem_nhds (Or.inl rfl)) hn

private theorem small (A : Set ℝ)
    (h : ∀ x : ℝ, ∃ S ∈ 𝓝 (Space.mk x 0), ∀ y, (∀ t, Space.mk y t ∈ S) → y ∉ A) :
    A.Countable := by
  apply (HereditarilyLindelofSpace.isLindelof A).countable_of_isDiscrete
  apply isDiscrete_iff_forall_mem_exists_isOpen.mpr
  intro x hx
  obtain ⟨S, hs, hm⟩ := h x
  obtain ⟨V, hv, hx', ht⟩ := basic hs
  refine ⟨V, hv, ?_⟩
  ext y
  constructor
  · rintro ⟨hy, ha⟩
    by_contra hn
    exact hm y (fun _ ↦ ht (Or.inr ⟨hn, hy⟩)) ha
  rintro (rfl : y = x)
  exact ⟨hx', hx⟩

/-- Every open neighbourhood of the diagonal contains the squares of all
but countably many fibres. -/
theorem almost_all_squares (U : Set (Space × Space)) (hu : IsOpen U)
    (hd : diagonal Space ⊆ U) :
    {x | ¬ ∀ s t, (Space.mk x s, Space.mk x t) ∈ U}.Countable := by
  apply small
  intro x
  obtain ⟨A, B, ha, hb, hx, hx', hs⟩ :=
    isOpen_prod_iff.mp hu ⟨x, 0⟩ ⟨x, 0⟩ (hd rfl)
  exact ⟨_, (ha.inter hb).mem_nhds ⟨hx, hx'⟩, fun _ h hn ↦
    hn fun s t ↦ hs ⟨(h s).1, (h t).2⟩⟩

/-- No countable family of open sets cuts out the diagonal. -/
theorem not_gdelta : ¬ IsGδ (diagonal Space) := by
  intro h
  obtain ⟨U, hu, he⟩ := isGδ_iff_eq_iInter_nat.mp h
  have hd (n) : diagonal Space ⊆ U n := he.symm ▸ iInter_subset U n
  apply not_countable_univ (α := ℝ)
  apply (countable_iUnion fun n ↦ almost_all_squares _ (hu n) (hd n)).mono
  intro x _
  by_contra h
  have he' : (Space.mk x 0, Space.mk x 1) ∈ diagonal Space := by
    rw [he]
    apply mem_iInter.mpr
    intro n
    by_contra hn
    exact h (mem_iUnion.mpr ⟨n, fun e ↦ hn (e 0 1)⟩)
  exact zero_ne_one (congrArg Space.pos (show Space.mk x 0 = Space.mk x 1 from he'))

/-- Only countably many fibres can meet infinitely many members of a locally finite family. -/
theorem almost_all_finite (B : Set (Set Space)) (h : LocallyFinite (fun b : B ↦ (b : Set Space))) :
    {x | ¬ {b ∈ B | ∃ t, Space.mk x t ∈ b}.Finite}.Countable := by
  apply small
  intro x
  obtain ⟨S, hs, hf⟩ := h ⟨x, 0⟩
  refine ⟨S, hs, fun y hy hn ↦ hn ((hf.image Subtype.val).subset ?_)⟩
  rintro b ⟨hb, t, ht⟩
  exact ⟨⟨_, hb⟩, ⟨_, ht, hy t⟩, rfl⟩

/-- A fibre would have to be separated by countably many members of the network. -/
theorem not_network : ¬ SigmaLocallyFiniteNetwork Space := by
  rintro ⟨B, hn, hf⟩
  obtain ⟨x, _, hx⟩ := not_subset.mp
    (show ¬ univ ⊆ ⋃ n, {x | ¬ {b ∈ B n | ∃ t, Space.mk x t ∈ b}.Finite} from
      fun h ↦ not_countable_univ ((countable_iUnion fun n ↦ almost_all_finite _ (hf n)).mono h))
  have fin (n) : {b ∈ B n | ∃ t, Space.mk x t ∈ b}.Finite :=
    Classical.byContradiction fun h ↦ hx (mem_iUnion.mpr ⟨n, h⟩)
  choose f hmem ht hs using fun t ↦ hn (Space.mk x t) _ (patch_open isOpen_univ trivial)
    (Or.inl rfl)
  have hi : Function.Injective f := by
    intro s t he
    have h : Space.mk x s ∈ f t := he ▸ ht s
    rcases hs t h with h' | h'
    · exact congrArg Space.pos h'
    exact (h'.1 rfl).elim
  apply not_countable_univ (α := ℝ)
  refine countable_of_injective_of_countable_image hi.injOn
    ((countable_iUnion fun n ↦ (fin n).countable).mono ?_)
  rintro _ ⟨t, _, rfl⟩
  obtain ⟨n, hn⟩ := mem_iUnion.mp (hmem t)
  exact mem_iUnion.mpr ⟨n, hn, t, ht t⟩

end TopologyByExample.FibreLine

end

end _Consolidated_002

-- Source: TopologyByExample.Spaces.HairyInterval
section _Consolidated_003

/-!
# A hairy interval

The space is a unit interval (the trunk) with a unit interval (a hair) attached by its end `0` at
each point `1 / (n + 1)` of the trunk, carrying the final topology of all these intervals: a set
is open when its traces on the trunk and on every hair are open.

* Fixed points: retracting onto the trunk gives a fixed point `t` of the induced self-map of the
  trunk. If the map sends `t` up the hair attached at `t`, retracting onto that hair gives a fixed
  point of the induced self-map of the hair, which is not its base and hence a genuine fixed point.
* Perfect normality: every closed set is the zero set of a continuous function, built from the
  distance function on the trunk and, on each hair, a rescaled distance function matching the
  value at the base.
* The point `0` of the trunk lies in the closure of the union of the hairs, but no sequence of hair
  points converges to it: such a sequence visits each hair only finitely often, so its range is
  closed. Hence the space is not Fréchet–Urysohn, and a perfectly normal radial space would be.

The declarations are in the namespace `TopologyByExample.HairyInterval`.

This file was written by Claude Opus 5.5 (Anthropic's AI model) working under the direction of
Deklan Webster.
-/

@[expose] public noncomputable section

open Set Filter Topology unitInterval

namespace TopologyByExample.HairyInterval

/-- The attaching point `1 / (n + 1)` of the `n`th hair. -/
def base (n : ℕ) : I := ⟨1 / (n + 1), by
  constructor
  · positivity
  · rw [div_le_one (by positivity)]
    linarith [(n.cast_nonneg : (0 : ℝ) ≤ n)]⟩

theorem base_pos (n : ℕ) : 0 < (base n : ℝ) := by
  change (0 : ℝ) < 1 / (n + 1)
  positivity

/-- The points: trunk points and the points of the hairs other than their bases. -/
inductive Pt : Type
  /-- A point of the trunk. -/
  | trunk : I → Pt
  /-- The point at height `s > 0` of the `n`th hair. -/
  | hair (n : ℕ) (s : I) (hs : 0 < (s : ℝ)) : Pt

open Pt

/-- The parametrisation of the `n`th hair, starting at its base. -/
def hairMap (n : ℕ) (s : I) : Pt :=
  if hs : 0 < (s : ℝ) then hair n s hs else trunk (base n)

theorem hairMap_zero (n : ℕ) {s : I} (hs : ¬ 0 < (s : ℝ)) : hairMap n s = trunk (base n) := by
  simp [hairMap, hs]

theorem hairMap_pos (n : ℕ) {s : I} (hs : 0 < (s : ℝ)) : hairMap n s = hair n s hs := by
  simp [hairMap, hs]

/-- The final topology of the trunk and the hairs. -/
instance : TopologicalSpace Pt where
  IsOpen U := IsOpen (trunk ⁻¹' U) ∧ ∀ n, IsOpen (hairMap n ⁻¹' U)
  isOpen_univ := ⟨isOpen_univ, fun _ ↦ isOpen_univ⟩
  isOpen_inter U V hU hV := ⟨hU.1.inter hV.1, fun n ↦ (hU.2 n).inter (hV.2 n)⟩
  isOpen_sUnion 𝒰 h𝒰 := by
    refine ⟨?_, fun n ↦ ?_⟩
    · rw [preimage_sUnion]
      exact isOpen_biUnion fun U hU ↦ (h𝒰 U hU).1
    · rw [preimage_sUnion]
      exact isOpen_biUnion fun U hU ↦ (h𝒰 U hU).2 n

theorem continuous_trunk : Continuous trunk := ⟨fun _ hU ↦ hU.1⟩

theorem continuous_hairMap (n : ℕ) : Continuous (hairMap n) := ⟨fun _ hU ↦ hU.2 n⟩

/-- A map out of the space is continuous when it is continuous on the trunk and on each hair. -/
theorem continuous_of_pieces {Y : Type*} [TopologicalSpace Y] {g : Pt → Y}
    (ht : Continuous (g ∘ trunk)) (hh : ∀ n, Continuous (g ∘ hairMap n)) : Continuous g :=
  ⟨fun _ hV ↦ ⟨(hV.preimage ht), fun n ↦ hV.preimage (hh n)⟩⟩

/-! ### Retractions and the fixed-point property -/

/-- The retraction onto the trunk. -/
def rho : Pt → I
  | trunk t => t
  | hair n _ _ => base n

theorem continuous_rho : Continuous rho := by
  refine continuous_of_pieces continuous_id fun n ↦ ?_
  convert (continuous_const : Continuous fun _ : I ↦ base n) using 1
  ext s
  by_cases hs : 0 < (s : ℝ)
  · simp [hairMap_pos n hs, rho]
  · simp [hairMap_zero n hs, rho]

/-- The retraction onto the `n`th hair. -/
def sigma (n : ℕ) : Pt → I
  | trunk _ => 0
  | hair m s _ => if m = n then s else 0

theorem continuous_sigma (n : ℕ) : Continuous (sigma n) := by
  refine continuous_of_pieces continuous_const fun m ↦ ?_
  by_cases hm : m = n
  · subst hm
    convert (continuous_id : Continuous fun s : I ↦ s) using 1
    ext s
    by_cases hs : 0 < (s : ℝ)
    · simp [hairMap_pos m hs, sigma]
    · simp only [Function.comp_apply, hairMap_zero m hs, sigma, id_eq]
      have : (s : ℝ) = ((0 : I) : ℝ) := le_antisymm (not_lt.1 hs) s.property.1
      exact this.symm
  · convert (continuous_const : Continuous fun _ : I ↦ (0 : I)) using 1
    ext s
    by_cases hs : 0 < (s : ℝ)
    · simp [hairMap_pos m hs, sigma, hm]
    · simp [hairMap_zero m hs, sigma]

theorem fixedPointProperty : FixedPointProperty Pt := by
  refine ⟨fun f hf ↦ ?_⟩
  obtain ⟨t0, ht0⟩ : ∃ u, (rho ∘ f ∘ trunk) u = u :=
    UnitInterval.exists_isFixedPt (continuous_rho.comp (hf.comp continuous_trunk))
  rcases hx : f (trunk t0) with t | ⟨n, s, hs⟩
  · refine ⟨trunk t0, ?_⟩
    have : rho (f (trunk t0)) = t0 := ht0
    rw [hx] at this ⊢
    exact congrArg trunk this
  · have hbase : base n = t0 := by
      have : rho (f (trunk t0)) = t0 := ht0
      rw [hx] at this
      exact this
    obtain ⟨s1, hs1⟩ : ∃ u, (sigma n ∘ f ∘ hairMap n) u = u :=
      UnitInterval.exists_isFixedPt
        ((continuous_sigma n).comp (hf.comp (continuous_hairMap n)))
    have hs1pos : 0 < (s1 : ℝ) := by
      by_contra hneg
      have h0 : (sigma n ∘ f ∘ hairMap n) s1 = s := by
        simp only [Function.comp_apply, hairMap_zero n hneg, hbase, hx, sigma, ite_true]
      have : (s1 : ℝ) = 0 := le_antisymm (not_lt.1 hneg) s1.property.1
      rw [hs1] at h0
      rw [← h0] at hs
      exact hneg hs
    refine ⟨hair n s1 hs1pos, ?_⟩
    have hval : sigma n (f (hair n s1 hs1pos)) = s1 := by
      have := hs1
      simp only [Function.comp_apply, hairMap_pos n hs1pos] at this
      exact this
    rcases hy : f (hair n s1 hs1pos) with t' | ⟨m, s', hs'⟩
    · rw [hy] at hval
      simp only [sigma] at hval
      rw [← hval] at hs1pos
      simp at hs1pos
    · rw [hy] at hval
      simp only [sigma] at hval
      split_ifs at hval with hm
      · subst hm
        subst hval
        rfl
      · rw [← hval] at hs1pos
        simp at hs1pos

/-! ### Perfect normality -/

/-- A distance-type function vanishing exactly on a closed subset of `I`. -/
def zf (T : Set I) (x : I) : ℝ := if T = ∅ then 1 else Metric.infDist x T

theorem continuous_zf (T : Set I) : Continuous (zf T) := by
  unfold zf
  split_ifs
  · exact continuous_const
  · exact Metric.continuous_infDist_pt T

theorem zf_nonneg (T : Set I) (x : I) : 0 ≤ zf T x := by
  unfold zf
  split_ifs
  · exact zero_le_one
  · exact Metric.infDist_nonneg

theorem zf_eq_zero {T : Set I} (hT : IsClosed T) (x : I) : zf T x = 0 ↔ x ∈ T := by
  unfold zf
  split_ifs with h
  · simp [h]
  · exact (hT.mem_iff_infDist_zero (ne_empty_iff_nonempty.1 h)).symm

theorem perfectlyNormalSpace : PerfectlyNormalSpace Pt := by
  refine perfectlyNormalSpace_iff_forall_isClosed_preimage_zero.2 fun K hK ↦ ?_
  have hT : IsClosed (trunk ⁻¹' K) := hK.preimage continuous_trunk
  have hH (n : ℕ) : IsClosed (hairMap n ⁻¹' K) := hK.preimage (continuous_hairMap n)
  let a : I → ℝ := zf (trunk ⁻¹' K)
  let hv (n : ℕ) (s : I) : ℝ :=
    if a (base n) = 0 then zf (hairMap n ⁻¹' K) s
    else a (base n) * min 1 (zf (hairMap n ⁻¹' K) s / zf (hairMap n ⁻¹' K) 0)
  let F : Pt → ℝ := fun x ↦ match x with
    | trunk t => a t
    | hair n s _ => hv n s
  have hv0 (n : ℕ) : hv n 0 = a (base n) := by
    simp only [hv]
    split_ifs with h
    · rw [h, zf_eq_zero (hH n)]
      have : (0 : ℝ) = 0 := rfl
      rw [mem_preimage, hairMap_zero n (by simp), ← mem_preimage]
      exact (zf_eq_zero hT _).1 h
    · have hne : zf (hairMap n ⁻¹' K) 0 ≠ 0 := by
        rw [Ne, zf_eq_zero (hH n), mem_preimage, hairMap_zero n (by simp), ← mem_preimage,
          ← zf_eq_zero hT]
        exact h
      rw [div_self hne, min_self, mul_one]
  have hFh (n : ℕ) : F ∘ hairMap n = hv n := by
    ext s
    by_cases hs : 0 < (s : ℝ)
    · simp [hairMap_pos n hs, F]
    · have : s = 0 := Subtype.ext (le_antisymm (not_lt.1 hs) s.property.1)
      subst this
      simp only [Function.comp_apply, hairMap_zero n hs, F]
      exact (hv0 n).symm
  have hcont : Continuous F := by
    refine continuous_of_pieces (continuous_zf _) fun n ↦ ?_
    rw [hFh n]
    simp only [hv]
    split_ifs
    · exact continuous_zf _
    · exact continuous_const.mul (continuous_const.min
        ((continuous_zf _).div_const _))
  have hzero : ∀ x, F x = 0 ↔ x ∈ K := by
    intro x
    rcases x with t | ⟨n, s, hs⟩
    · exact zf_eq_zero hT t
    · have hmem : hair n s hs ∈ K ↔ s ∈ hairMap n ⁻¹' K := by
        rw [mem_preimage, hairMap_pos n hs]
      rw [hmem]
      change hv n s = 0 ↔ _
      simp only [hv]
      split_ifs with h
      · exact zf_eq_zero (hH n) s
      · have hpos : 0 < zf (hairMap n ⁻¹' K) 0 := lt_of_le_of_ne (zf_nonneg _ _) (by
          intro h'
          rw [eq_comm, zf_eq_zero (hH n), mem_preimage, hairMap_zero n (by simp),
            ← mem_preimage, ← zf_eq_zero hT] at h'
          exact h h')
        rw [← zf_eq_zero (hH n) s, mul_eq_zero, or_iff_right h]
        constructor
        · intro h'
          rcases min_eq_iff.1 h' with ⟨h1, -⟩ | ⟨h1, -⟩
          · exact absurd h1 one_ne_zero
          · exact (div_eq_zero_iff.1 h1).resolve_right hpos.ne'
        · intro h'
          rw [h', zero_div]
          exact min_eq_right zero_le_one
  have hnonneg : ∀ x, 0 ≤ F x := by
    intro x
    rcases x with t | ⟨n, s, hs⟩
    · exact zf_nonneg _ t
    · change 0 ≤ hv n s
      simp only [hv]
      split_ifs with h
      · exact zf_nonneg _ s
      · exact mul_nonneg (zf_nonneg _ _) (le_min zero_le_one
          (div_nonneg (zf_nonneg _ _) (zf_nonneg _ _)))
  refine ⟨⟨fun x ↦ min (F x) 1, hcont.min continuous_const⟩, ?_, fun x ↦ ?_⟩
  · ext x
    simp only [mem_preimage, mem_singleton_iff, ContinuousMap.coe_mk]
    rw [← hzero x]
    constructor
    · intro h
      rw [h]
      exact min_eq_left zero_le_one
    · intro h
      rcases min_eq_iff.1 h with ⟨h1, -⟩ | ⟨h1, -⟩
      · exact h1
      · exact absurd h1 one_ne_zero
  · simp only [ContinuousMap.coe_mk]
    exact ⟨le_min (hnonneg x) zero_le_one, min_le_right _ _⟩

/-! ### Not Fréchet–Urysohn, hence not radial -/

/-- The hair points. -/
def hairs : Set Pt := {x | ∃ n s hs, x = hair n s hs}

theorem trunk_zero_mem_closure : trunk 0 ∈ closure hairs := by
  rw [mem_closure_iff]
  intro U hU h0
  obtain ⟨δ, hδ, hball⟩ := Metric.isOpen_iff.1 hU.1 0 h0
  obtain ⟨n, hn⟩ := exists_nat_one_div_lt hδ
  have hbn : trunk (base n) ∈ U := hball (by
    rw [Metric.mem_ball, Subtype.dist_eq]
    change dist (1 / ((n : ℝ) + 1)) 0 < δ
    rw [Real.dist_eq, sub_zero, abs_of_pos (by positivity)]
    exact hn)
  have h0' : (0 : I) ∈ hairMap n ⁻¹' U := by
    rw [mem_preimage, hairMap_zero n (by simp)]
    exact hbn
  obtain ⟨ε, hε, hball'⟩ := Metric.isOpen_iff.1 (hU.2 n) 0 h0'
  let s : I := ⟨min (ε / 2) 1, le_min (by positivity) zero_le_one, min_le_right _ _⟩
  have hs : 0 < (s : ℝ) := lt_min (by positivity) one_pos
  have hsU : s ∈ hairMap n ⁻¹' U := hball' (by
    rw [Metric.mem_ball, Subtype.dist_eq]
    change dist (min (ε / 2) 1) 0 < ε
    rw [Real.dist_eq, sub_zero, abs_of_pos hs]
    exact (min_le_left _ _).trans_lt (by linarith))
  rw [mem_preimage, hairMap_pos n hs] at hsU
  exact ⟨_, hsU, n, s, hs, rfl⟩

theorem not_tendsto {u : ℕ → Pt} (hu : ∀ k, u k ∈ hairs)
    (hlim : Tendsto u atTop (𝓝 (trunk 0))) : False := by
  have hρ : Tendsto (fun k ↦ (rho (u k) : ℝ)) atTop (𝓝 0) := by
    have := ((continuous_subtypeVal.comp continuous_rho).tendsto _).comp hlim
    exact this
  have hfin : ∀ n, {k | rho (u k) = base n}.Finite := fun n ↦ by
    obtain ⟨N, hN⟩ := eventually_atTop.1 (hρ.eventually (gt_mem_nhds (base_pos n)))
    refine (finite_lt_nat N).subset fun k hk ↦ ?_
    by_contra hkN
    have := hN k (not_lt.1 hkN)
    rw [show rho (u k) = base n from hk] at this
    exact lt_irrefl _ this
  have hopen : IsOpen (range u)ᶜ := by
    refine ⟨?_, fun n ↦ ?_⟩
    · convert isOpen_univ
      ext t
      simp only [mem_preimage, mem_compl_iff, mem_range, mem_univ, iff_true, not_exists]
      intro k hk
      obtain ⟨m, s, hs, he⟩ := hu k
      rw [he] at hk
      cases hk
    · rw [preimage_compl, isOpen_compl_iff]
      refine (((hfin n).image fun k ↦ sigma n (u k)).subset ?_).isClosed
      rintro s ⟨k, hk⟩
      by_cases hs : 0 < (s : ℝ)
      · rw [hairMap_pos n hs] at hk
        exact ⟨k, by simp [hk, rho], by simp [hk, sigma]⟩
      · rw [hairMap_zero n hs] at hk
        obtain ⟨m, s', hs', he⟩ := hu k
        rw [he] at hk
        cases hk
  have h0 : trunk 0 ∈ (range u)ᶜ := by
    rintro ⟨k, hk⟩
    obtain ⟨m, s, hs, he⟩ := hu k
    rw [he] at hk
    cases hk
  obtain ⟨k, hk⟩ := (hlim.eventually (hopen.mem_nhds h0)).exists
  exact hk ⟨k, rfl⟩

theorem not_radialSpace : ¬ RadialSpace Pt := fun _ ↦ by
  have := perfectlyNormalSpace
  have := RadialSpace.frechetUrysohnSpace_of_perfectlyNormalSpace (X := Pt)
  obtain ⟨u, hu, hlim⟩ := mem_closure_iff_seq_limit.1 trunk_zero_mem_closure
  exact not_tendsto hu hlim

end TopologyByExample.HairyInterval

end

end _Consolidated_003

-- Source: TopologyByExample.Spaces.StrongParallelLine
section _Consolidated_004

/-!
# The strong parallel line topology

The strong parallel line topology lives on the set of the double arrow space,
`(0, 1] × {0} ∪ [0, 1) × {1}`: a *lower line* `A = (0, 1] × {0}` and an *upper line*
`B = [0, 1) × {1}`. A base consists of the half-open intervals `[a, b) × {1}` of the upper line
and the sets `(a, b] × {0} ∪ (a, b) × {1}`. Equivalently, the topology is generated by the order
topology of the double arrow together with the single set `B`: it is the double arrow with its
upper line made open.

We define it this way, as a type synonym `TopologyByExample.StrongParallelLine` of
`TopologyByExample.DoubleArrow` with the topology `t ⊓ generateFrom {B}`, where `t` is the order
topology of the double arrow, and check in `isTopologicalBasis` that the sets above form a base.
The neighbourhoods of a point of the lower line are its neighbourhoods in the double arrow; those of
a point of the upper line are its neighbourhoods in the double arrow intersected with `B`.

## Main statements

* `TopologyByExample.StrongParallelLine.isTopologicalBasis`: the base above.
* `TopologyByExample.StrongParallelLine.continuous_toDoubleArrow`,
  `TopologyByExample.StrongParallelLine.isOpen_upperLine`: the topology is finer than that of the
  double arrow, and the upper line is open.
* The values: `t2Space`, `totallySeparatedSpace`, `firstCountableTopology`, `separableSpace`,
  `hereditarilyLindelofSpace`, `not_secondCountableTopology`, `not_sigmaCompactSpace`,
  `not_semiregularSpace`, `pseudocompactSpace`, `not_hasIsolatedPoint`, `baireSpace`.
* `TopologyByExample.StrongParallelLine.countable_of_isCompact_of_subset_lowerLine`: every compact
  subset of the lower line is countable.

## References

* L. A. Steen and J. A. Seebach, *Counterexamples in Topology*, Example 96.

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public section

open Filter Set Topology TopologicalSpace

namespace TopologyByExample

namespace DoubleArrow

/-- The upper arrow `[0, 1) × {1}` of the double arrow. -/
def upperArrow : Set DoubleArrow := {p | (ofLex (p : unitInterval ×ₗ Bool)).2 = true}

variable {x : unitInterval}

theorem upper_mem_upperArrow {hx : x < 1} : upper x hx ∈ upperArrow := rfl

@[simp]
theorem lower_notMem_upperArrow {hx : 0 < x} : lower x hx ∉ upperArrow := by
  simp [upperArrow, lower]

/-- The least point of the double arrow is `(0, 1)`. -/
theorem upper_zero_le (p : DoubleArrow) : upper 0 zero_lt_one ≤ p := by
  induction p using induction with
  | lower y hy => simpa using hy
  | upper y hy => simp

/-- The greatest point of the double arrow is `(1, 0)`. -/
theorem le_lower_one (p : DoubleArrow) : p ≤ lower 1 zero_lt_one := by
  induction p using induction with
  | lower y hy => exact lower_le_lower.2 unitInterval.le_one'
  | upper y hy => simpa using hy

/-- For a point `p` of the upper arrow, `[p, →)` is open: it is everything if `p = (0, 1)`, and
otherwise `(x, 0) ⋖ (x, 1) = p` gives `[p, →) = ((x, 0), →)`. -/
theorem isOpen_Ici_of_mem_upperArrow {p : DoubleArrow} (hp : p ∈ upperArrow) : IsOpen (Ici p) := by
  induction p using induction with
  | lower y hy => exact absurd hp lower_notMem_upperArrow
  | upper y hy =>
    rcases (unitInterval.nonneg' (t := y)).lt_or_eq with h0 | rfl
    · rw [← (lower_covBy_upper (hx := h0) (hx' := hy)).Ioi_eq]
      exact isOpen_Ioi
    · convert isOpen_univ
      exact eq_univ_of_forall upper_zero_le

/-- For a point `p` of the lower arrow, `(p, →)` is closed: it is empty if `p = (1, 0)`, and
otherwise `p = (x, 0) ⋖ (x, 1)` gives `(p, →) = [(x, 1), →)`. -/
theorem isClosed_Ioi_of_notMem_upperArrow {p : DoubleArrow} (hp : p ∉ upperArrow) :
    IsClosed (Ioi p) := by
  induction p using induction with
  | upper y hy => exact absurd upper_mem_upperArrow hp
  | lower y hy =>
    rcases (unitInterval.le_one' (t := y)).lt_or_eq with h1 | rfl
    · rw [(lower_covBy_upper (hx := hy) (hx' := h1)).Ioi_eq]
      exact isClosed_Ici
    · convert isClosed_empty
      exact eq_empty_of_forall_notMem fun q hq ↦ (le_lower_one q).not_gt hq

/-- For a point `p` of the lower arrow, `(←, p]` is open: it is everything if `p = (1, 0)`, and
otherwise `p = (x, 0) ⋖ (x, 1)` gives `(←, p] = (←, (x, 1))`. -/
theorem isOpen_Iic_of_notMem_upperArrow {p : DoubleArrow} (hp : p ∉ upperArrow) :
    IsOpen (Iic p) := by
  induction p using induction with
  | upper y hy => exact absurd upper_mem_upperArrow hp
  | lower y hy =>
    rcases (unitInterval.le_one' (t := y)).lt_or_eq with h1 | rfl
    · rw [← (lower_covBy_upper (hx := hy) (hx' := h1)).Iio_eq]
      exact isOpen_Iio
    · convert isOpen_univ
      exact eq_univ_of_forall le_lower_one

/-- The point `(proj u, 0)` lies below `u`. -/
theorem lower_proj_le (u : DoubleArrow) (h : 0 < proj u) : DoubleArrow.lower (proj u) h ≤ u := by
  induction u using induction with
  | lower y hy => exact le_rfl
  | upper y hy => simp

/-- The point `(proj l, 1)` lies above `l`. -/
theorem le_upper_proj (l : DoubleArrow) (h : proj l < 1) : l ≤ DoubleArrow.upper (proj l) h := by
  induction l using induction with
  | lower y hy => simp
  | upper y hy => exact le_rfl

/-- If `(x, 1) < u` then `x < proj u`. -/
theorem lt_proj_of_upper_lt {x : unitInterval} {hx : x < 1} {u : DoubleArrow}
    (h : DoubleArrow.upper x hx < u) : x < proj u := by
  induction u using induction with
  | lower y hy => simpa using h
  | upper y hy => simpa using h

/-- If `l < (x, 0)` then `proj l < x`. -/
theorem proj_lt_of_lt_lower {x : unitInterval} {hx : 0 < x} {l : DoubleArrow}
    (h : l < DoubleArrow.lower x hx) : proj l < x := by
  induction l using induction with
  | lower y hy => simpa using h
  | upper y hy => simpa using h

/-- Every compact subset of the double arrow lying in the lower arrow is countable.

For `p = (x, 0)` in such a set `K`, the set `K ∩ (p, →)` is compact, since `(p, →)` is closed, so
it is empty or has a least element `(y, 0)` with `x < y`. In either case there is a rational `q > x`
below the first coordinate of every point of `K` above `p`, and `p ↦ q` is strictly monotone. -/
theorem countable_of_isCompact_of_subset {K : Set DoubleArrow} (hK : IsCompact K)
    (hKA : K ⊆ upperArrowᶜ) : K.Countable := by
  have key : ∀ p ∈ K, ∃ q : ℚ, (proj p : ℝ) < q ∧ ∀ r ∈ K, p < r → (q : ℝ) < proj r := by
    intro p hp
    rcases (K ∩ Ioi p).eq_empty_or_nonempty with h | h
    · obtain ⟨q, hq⟩ := exists_rat_gt (proj p : ℝ)
      exact ⟨q, hq, fun r hr hpr ↦ (eq_empty_iff_forall_notMem.1 h r ⟨hr, hpr⟩).elim⟩
    · obtain ⟨m, ⟨hmK, hpm⟩, hm⟩ :=
        (hK.inter_right (isClosed_Ioi_of_notMem_upperArrow (hKA hp))).exists_isLeast h
      have hlt : (proj p : ℝ) < proj m := by
        have hpA := hKA hp
        have hmA := hKA hmK
        induction p using induction with
        | upper x hx => exact absurd upper_mem_upperArrow hpA
        | lower x hx =>
          induction m using induction with
          | upper y hy => exact absurd upper_mem_upperArrow hmA
          | lower y hy => simpa using lower_lt_lower.1 hpm
      obtain ⟨q, hpq, hqm⟩ := exists_rat_btwn hlt
      refine ⟨q, hpq, fun r hr hpr ↦ hqm.trans_le ?_⟩
      exact_mod_cast monotone_proj (hm ⟨hr, hpr⟩)
  choose! q hpq hq using key
  refine (mapsTo_univ q K).countable_of_injOn (StrictMonoOn.injOn fun a ha b hb hab ↦ ?_)
    countable_univ
  exact_mod_cast (hq a ha b hb hab).trans (hpq b hb)

end DoubleArrow

open DoubleArrow

/-- The strong parallel line topology: the set of the double arrow space with the topology
generated by the open sets of the double arrow together with its upper arrow
`[0, 1) × {1}`. -/
def StrongParallelLine : Type := DoubleArrow

namespace StrongParallelLine

/-- The identity map from the strong parallel line topology to the double arrow. -/
def toDoubleArrow : StrongParallelLine ≃ DoubleArrow := Equiv.refl _

/-- The strong parallel line topology: the order topology of the double arrow with the upper arrow
added as an open set. -/
instance instTopologicalSpace : TopologicalSpace StrongParallelLine :=
  (DoubleArrow.instTopologicalSpace ⊓ generateFrom {upperArrow} : TopologicalSpace DoubleArrow)

/-- The upper line `[0, 1) × {1}`. -/
def upperLine : Set StrongParallelLine := toDoubleArrow ⁻¹' upperArrow

/-- The point `(x, 0)` of the lower line, for `0 < x`. -/
def lower (x : unitInterval) (hx : 0 < x) : StrongParallelLine :=
  toDoubleArrow.symm (DoubleArrow.lower x hx)

/-- The point `(x, 1)` of the upper line, for `x < 1`. -/
def upper (x : unitInterval) (hx : x < 1) : StrongParallelLine :=
  toDoubleArrow.symm (DoubleArrow.upper x hx)

/-- The strong parallel line is nonempty. -/
instance : Nonempty StrongParallelLine := ⟨upper 0 zero_lt_one⟩

/-- Every point is a point `(x, 0)` of the lower line or a point `(x, 1)` of the upper line. -/
@[elab_as_elim]
theorem induction {motive : StrongParallelLine → Prop} (lower : ∀ x hx, motive (lower x hx))
    (upper : ∀ x hx, motive (upper x hx)) (p : StrongParallelLine) : motive p :=
  DoubleArrow.induction (motive := fun q ↦ motive (toDoubleArrow.symm q)) lower upper
    (toDoubleArrow p)

variable {x : unitInterval}

@[simp]
theorem toDoubleArrow_lower {hx : 0 < x} : toDoubleArrow (lower x hx) = .lower x hx := rfl

@[simp]
theorem toDoubleArrow_upper {hx : x < 1} : toDoubleArrow (upper x hx) = .upper x hx := rfl

theorem upper_mem_upperLine {hx : x < 1} : upper x hx ∈ upperLine := rfl

@[simp]
theorem lower_notMem_upperLine {hx : 0 < x} : lower x hx ∉ upperLine :=
  DoubleArrow.lower_notMem_upperArrow (hx := hx)

/-- The topology is finer than that of the double arrow. -/
theorem continuous_toDoubleArrow : Continuous toDoubleArrow :=
  continuous_id_of_le (t := (instTopologicalSpace : TopologicalSpace DoubleArrow)) inf_le_left

/-- The upper line is open. -/
theorem isOpen_upperLine : IsOpen upperLine :=
  (inf_le_right : (instTopologicalSpace : TopologicalSpace DoubleArrow) ≤ _) _
    (isOpen_generateFrom_of_mem rfl)

/-- The lower line is closed. -/
theorem isClosed_upperLine_compl : IsClosed upperLineᶜ :=
  isOpen_upperLine.isClosed_compl

/-- The preimage of an open set of the double arrow is open. -/
theorem isOpen_preimage {s : Set DoubleArrow} (hs : IsOpen s) : IsOpen (toDoubleArrow ⁻¹' s) :=
  hs.preimage continuous_toDoubleArrow

/-- The neighbourhoods of a point of the upper line: its neighbourhoods in the double arrow,
intersected with the upper line. -/
theorem nhds_of_mem {p : StrongParallelLine} (hp : p ∈ upperLine) :
    𝓝 p = comap toDoubleArrow (𝓝 (toDoubleArrow p)) ⊓ 𝓟 upperLine := by
  have h := @nhds_inf DoubleArrow DoubleArrow.instTopologicalSpace (generateFrom {upperArrow})
    (toDoubleArrow p)
  rw [nhds_generateFrom (g := {upperArrow})] at h
  have h2 : (⨅ s ∈ {s | toDoubleArrow p ∈ s ∧ s ∈ ({upperArrow} : Set (Set DoubleArrow))},
      𝓟 s) = 𝓟 upperArrow := by
    refine le_antisymm (biInf_le _ ⟨hp, rfl⟩) (le_iInf₂ fun s hs ↦ ?_)
    obtain ⟨-, rfl⟩ := hs
    exact le_rfl
  rw [h2] at h
  exact h.trans (congrArg (· ⊓ 𝓟 upperArrow) comap_id.symm)

/-- The neighbourhoods of a point of the lower line are its neighbourhoods in the double arrow. -/
theorem nhds_of_notMem {p : StrongParallelLine} (hp : p ∉ upperLine) :
    𝓝 p = comap toDoubleArrow (𝓝 (toDoubleArrow p)) := by
  have h := @nhds_inf DoubleArrow DoubleArrow.instTopologicalSpace (generateFrom {upperArrow})
    (toDoubleArrow p)
  rw [nhds_generateFrom (g := {upperArrow})] at h
  have h2 : (⨅ s ∈ {s | toDoubleArrow p ∈ s ∧ s ∈ ({upperArrow} : Set (Set DoubleArrow))},
      𝓟 s) = ⊤ := by
    refine iInf₂_eq_top.2 fun s hs ↦ ?_
    obtain ⟨hps, rfl⟩ := hs
    exact absurd hps hp
  rw [h2, inf_top_eq] at h
  exact h.trans comap_id.symm

/-- A set is a neighbourhood of a point `p` of the upper line iff it contains `V ∩ B` for an
open set `V` of the double arrow containing `p`. -/
theorem mem_nhds_iff_of_mem {p : StrongParallelLine} (hp : p ∈ upperLine)
    {s : Set StrongParallelLine} :
    s ∈ 𝓝 p ↔ ∃ V, IsOpen V ∧ toDoubleArrow p ∈ V ∧ toDoubleArrow ⁻¹' V ∩ upperLine ⊆ s := by
  rw [nhds_of_mem hp]
  constructor
  · intro hs
    obtain ⟨t, ht, v, hv, rfl⟩ := mem_inf_iff.1 hs
    obtain ⟨W, hW, hWt⟩ := mem_comap.1 ht
    obtain ⟨V, hVW, hV, hpV⟩ := mem_nhds_iff.1 hW
    exact ⟨V, hV, hpV, fun q ⟨hqV, hqB⟩ ↦ ⟨hWt (hVW hqV), mem_principal.1 hv hqB⟩⟩
  · rintro ⟨V, hV, hpV, hVs⟩
    exact mem_of_superset
      (inter_mem_inf (preimage_mem_comap (hV.mem_nhds hpV)) (mem_principal_self _)) hVs

/-- A set is a neighbourhood of a point `p` of the lower line iff it contains an open set of the
double arrow containing `p`. -/
theorem mem_nhds_iff_of_notMem {p : StrongParallelLine} (hp : p ∉ upperLine)
    {s : Set StrongParallelLine} :
    s ∈ 𝓝 p ↔ ∃ V, IsOpen V ∧ toDoubleArrow p ∈ V ∧ toDoubleArrow ⁻¹' V ⊆ s := by
  rw [nhds_of_notMem hp]
  constructor
  · intro hs
    obtain ⟨W, hW, hWs⟩ := mem_comap.1 hs
    obtain ⟨V, hVW, hV, hpV⟩ := mem_nhds_iff.1 hW
    exact ⟨V, hV, hpV, fun q hq ↦ hWs (hVW hq)⟩
  · rintro ⟨V, hV, hpV, hVs⟩
    exact mem_of_superset (preimage_mem_comap (hV.mem_nhds hpV)) hVs

/-- A neighbourhood of `(x, 1)` contains `[(x, 1), u) ∩ B` for some `u > (x, 1)` of the double
arrow. -/
theorem exists_Ico_of_mem_nhds {hx : x < 1} {s : Set StrongParallelLine}
    (hs : s ∈ 𝓝 (upper x hx)) :
    ∃ u, DoubleArrow.upper x hx < u ∧ toDoubleArrow ⁻¹' Ico (.upper x hx) u ∩ upperLine ⊆ s := by
  rw [nhds_of_mem upper_mem_upperLine] at hs
  obtain ⟨t, ht, v, hv, hts⟩ := mem_inf_iff.1 hs
  obtain ⟨w, hw, hwt⟩ := mem_comap.1 ht
  obtain ⟨u, hu, huw⟩ := exists_Ico_subset_of_mem_nhds hw
    ⟨.lower 1 zero_lt_one, by simpa using hx⟩
  refine ⟨u, hu, fun q ⟨hq, hqB⟩ ↦ hts ▸ ⟨hwt (huw hq), mem_principal.1 hv hqB⟩⟩

/-- A neighbourhood of `(x, 0)` contains `(l, (x, 0)]` for some `l < (x, 0)` of the double
arrow. -/
theorem exists_Ioc_of_mem_nhds {hx : 0 < x} {s : Set StrongParallelLine}
    (hs : s ∈ 𝓝 (lower x hx)) :
    ∃ l, l < DoubleArrow.lower x hx ∧ toDoubleArrow ⁻¹' Ioc l (.lower x hx) ⊆ s := by
  rw [nhds_of_notMem lower_notMem_upperLine] at hs
  obtain ⟨w, hw, hws⟩ := mem_comap.1 hs
  obtain ⟨l, hl, hlw⟩ := exists_Ioc_subset_of_mem_nhds hw
    ⟨.upper 0 zero_lt_one, by simpa using hx⟩
  exact ⟨l, hl, fun q hq ↦ hws (hlw hq)⟩

/-- Below a point `(x, 0)` of the lower line, every interval `(l, (x, 0)]` of the double arrow
contains points of the upper line with first coordinate arbitrarily close to `x` from below. -/
theorem exists_upper_mem_Ioc {hx : 0 < x} {l : DoubleArrow} (hl : l < .lower x hx) :
    ∃ w hw, proj l < w ∧ w < x ∧ DoubleArrow.upper w hw ∈ Ioc l (.lower x hx) := by
  have hlx : proj l < x := proj_lt_of_lt_lower hl
  obtain ⟨w, hlw, hwx⟩ := exists_between hlx
  have hw : w < 1 := hwx.trans_le unitInterval.le_one'
  exact ⟨w, hw, hlw, hwx, lt_of_proj_lt (by simpa using hlw), (lt_of_proj_lt (by simpa)).le⟩

/-! ### The base of the book -/

/-- The sets `[a, b) × {1}` and `(a, b] × {0} ∪ (a, b) × {1}`, for `0 ≤ a < b ≤ 1`, form a base of
the strong parallel line topology. In the order of the double arrow they are `[p, q) ∩ B` and
`(p, q]` for `p = (a, 1)` and `q = (b, 0)`. -/
theorem isTopologicalBasis :
    IsTopologicalBasis
      ({s | ∃ p q, p ∈ upperArrow ∧ q ∉ upperArrow ∧ p < q ∧
          s = toDoubleArrow ⁻¹' Ico p q ∩ upperLine} ∪
        {s | ∃ p q, p ∈ upperArrow ∧ q ∉ upperArrow ∧ p < q ∧ s = toDoubleArrow ⁻¹' Ioc p q}) := by
  refine isTopologicalBasis_of_isOpen_of_nhds ?_ fun r U hrU hU ↦ ?_
  · rintro s (⟨p, q, hp, -, -, rfl⟩ | ⟨p, q, -, hq, -, rfl⟩)
    · rw [← Ici_inter_Iio, preimage_inter]
      exact ((isOpen_preimage (isOpen_Ici_of_mem_upperArrow hp)).inter
        (isOpen_preimage isOpen_Iio)).inter isOpen_upperLine
    · rw [← Ioi_inter_Iic, preimage_inter]
      exact (isOpen_preimage isOpen_Ioi).inter
        (isOpen_preimage (isOpen_Iic_of_notMem_upperArrow hq))
  · induction r using induction with
    | upper x hx =>
      obtain ⟨u, hu, huU⟩ := exists_Ico_of_mem_nhds (hU.mem_nhds hrU)
      have hxu : x < proj u := lt_proj_of_upper_lt hu
      have h0 : 0 < proj u := unitInterval.nonneg'.trans_lt hxu
      refine ⟨_, .inl ⟨_, _, upper_mem_upperArrow, lower_notMem_upperArrow (hx := h0),
        by simpa using hxu, rfl⟩, ⟨⟨le_rfl, by simpa using hxu⟩, upper_mem_upperLine⟩,
        fun q ⟨hq, hqB⟩ ↦ huU ⟨⟨hq.1, hq.2.trans_le (lower_proj_le u h0)⟩, hqB⟩⟩
    | lower x hx =>
      obtain ⟨l, hl, hlU⟩ := exists_Ioc_of_mem_nhds (hU.mem_nhds hrU)
      have hlx : proj l < x := proj_lt_of_lt_lower hl
      have h1 : proj l < 1 := hlx.trans_le unitInterval.le_one'
      refine ⟨_, .inr ⟨_, _, upper_mem_upperArrow (hx := h1), lower_notMem_upperArrow (hx := hx),
        by simpa using hlx, rfl⟩, ⟨by simpa using hlx, le_rfl⟩,
        fun q hq ↦ hlU ⟨(le_upper_proj l h1).trans_lt hq.1, hq.2⟩⟩

/-! ### Values -/

/-- The upper line is dense: every neighbourhood `(l, (x, 0)]` of a point of the lower line
contains points of the upper line. -/
theorem dense_upperLine : Dense upperLine := by
  refine dense_iff_inter_open.2 fun U hU ⟨p, hp⟩ ↦ ?_
  induction p using induction with
  | upper x hx => exact ⟨_, hp, upper_mem_upperLine⟩
  | lower x hx =>
    obtain ⟨l, hl, hlU⟩ := exists_Ioc_of_mem_nhds (hU.mem_nhds hp)
    obtain ⟨w, hw, -, -, hwI⟩ := exists_upper_mem_Ioc hl
    exact ⟨upper w hw, hlU hwI, upper_mem_upperLine⟩

/-- The topology is finer than that of the double arrow, and the upper line is open and dense. -/
theorem continuous_toDoubleArrow_and_isOpen_and_dense :
    Continuous toDoubleArrow ∧ IsOpen upperLine ∧ Dense upperLine :=
  ⟨continuous_toDoubleArrow, isOpen_upperLine, dense_upperLine⟩

/-- The neighbourhoods of the points: a set is a neighbourhood of a point `p` of the upper line iff
it contains `V ∩ B` for an open set `V` of the double arrow containing `p`, and a neighbourhood of
a point `p` of the lower line iff it contains an open set of the double arrow containing `p`. -/
theorem mem_nhds_iff (p : StrongParallelLine) (s : Set StrongParallelLine) :
    (p ∈ upperLine →
      (s ∈ 𝓝 p ↔ ∃ V, IsOpen V ∧ toDoubleArrow p ∈ V ∧ toDoubleArrow ⁻¹' V ∩ upperLine ⊆ s)) ∧
    (p ∉ upperLine → (s ∈ 𝓝 p ↔ ∃ V, IsOpen V ∧ toDoubleArrow p ∈ V ∧ toDoubleArrow ⁻¹' V ⊆ s)) :=
  ⟨fun hp ↦ mem_nhds_iff_of_mem hp, fun hp ↦ mem_nhds_iff_of_notMem hp⟩

/-- The strong parallel line topology is Hausdorff, being finer than the topology of the double
arrow. -/
instance t2Space : T2Space StrongParallelLine :=
  T2Space.of_injective_continuous toDoubleArrow.injective continuous_toDoubleArrow

/-- The strong parallel line topology is totally separated: the preimage of a clopen set of the
double arrow is clopen. -/
instance totallySeparatedSpace : TotallySeparatedSpace StrongParallelLine := by
  rw [totallySeparatedSpace_iff_exists_isClopen]
  intro p q hpq
  obtain ⟨U, hU, hp, hq⟩ := totallySeparatedSpace_iff_exists_isClopen.1
    (inferInstance : TotallySeparatedSpace DoubleArrow) (toDoubleArrow.injective.ne hpq)
  exact ⟨toDoubleArrow ⁻¹' U, hU.preimage continuous_toDoubleArrow, hp, hq⟩

/-- The strong parallel line topology is first countable: the neighbourhood filters are those of
the double arrow, intersected with the upper line at its points. -/
instance firstCountableTopology : FirstCountableTopology StrongParallelLine := ⟨fun p ↦ by
  by_cases hp : p ∈ upperLine
  · rw [nhds_of_mem hp]
    infer_instance
  · rw [nhds_of_notMem hp]
    infer_instance⟩

/-- The strong parallel line topology is separable: the points `(d, 1)`, for `d` in a countable
dense subset of `[0, 1]`, are dense. -/
instance separableSpace : SeparableSpace StrongParallelLine := by
  obtain ⟨D, hDc, hD⟩ := exists_countable_dense unitInterval
  refine ⟨⟨{p | p ∈ upperLine ∧ proj (toDoubleArrow p) ∈ D},
    ((countable_proj_preimage hDc).preimage toDoubleArrow.injective).mono fun p hp ↦ hp.2,
    dense_iff_inter_open.2 fun U hU ⟨p, hp⟩ ↦ ?_⟩⟩
  induction p using induction with
  | upper x hx =>
    obtain ⟨u, hu, huU⟩ := exists_Ico_of_mem_nhds (hU.mem_nhds hp)
    obtain ⟨z, hzD, hxz, hzu⟩ := hD.exists_between (lt_proj_of_upper_lt hu)
    have hz : z < 1 := hzu.trans_le unitInterval.le_one'
    exact ⟨upper z hz, huU ⟨⟨(lt_of_proj_lt (by simpa using hxz)).le,
      lt_of_proj_lt (by simpa using hzu)⟩, upper_mem_upperLine⟩, upper_mem_upperLine,
      by simpa using hzD⟩
  | lower x hx =>
    obtain ⟨l, hl, hlU⟩ := exists_Ioc_of_mem_nhds (hU.mem_nhds hp)
    obtain ⟨z, hzD, hlz, hzx⟩ := hD.exists_between (proj_lt_of_lt_lower hl)
    have hz : z < 1 := hzx.trans_le unitInterval.le_one'
    exact ⟨upper z hz, hlU ⟨lt_of_proj_lt (by simpa using hlz),
      (lt_of_proj_lt (by simpa using hzx)).le⟩, upper_mem_upperLine, by simpa using hzD⟩

/-- Every family of open sets of the strong parallel line topology has a countable subfamily with
the same union.

Each member `U` is the union of the preimage of an open set `O` of the double arrow (the points of
`U` with a neighbourhood of the double arrow inside `U`) and of `P ∩ B` for an open set `P` of the
double arrow (the points with such a neighbourhood whose intersection with `B` lies in `U`). The
double arrow is hereditarily Lindelöf, so countably many of the sets `O` and countably many of the
sets `P` have the same unions as all of them. -/
theorem exists_countable_biUnion_eq {ι : Type*} (U : ι → Set StrongParallelLine)
    (hU : ∀ i, IsOpen (U i)) : ∃ r : Set ι, r.Countable ∧ ⋃ i ∈ r, U i = ⋃ i, U i := by
  set O : ι → Set DoubleArrow := fun i ↦ {q | ∃ V, IsOpen V ∧ q ∈ V ∧ toDoubleArrow ⁻¹' V ⊆ U i}
  set P : ι → Set DoubleArrow :=
    fun i ↦ {q | ∃ V, IsOpen V ∧ q ∈ V ∧ toDoubleArrow ⁻¹' V ∩ upperLine ⊆ U i}
  have hO (i : ι) : IsOpen (O i) := isOpen_iff_forall_mem_open.2 fun q ⟨V, hV, hqV, hVU⟩ ↦
    ⟨V, fun r hr ↦ ⟨V, hV, hr, hVU⟩, hV, hqV⟩
  have hP (i : ι) : IsOpen (P i) := isOpen_iff_forall_mem_open.2 fun q ⟨V, hV, hqV, hVU⟩ ↦
    ⟨V, fun r hr ↦ ⟨V, hV, hr, hVU⟩, hV, hqV⟩
  obtain ⟨r₁, hr₁, h₁⟩ := DoubleArrow.exists_countable_biUnion_eq O hO
  obtain ⟨r₂, hr₂, h₂⟩ := DoubleArrow.exists_countable_biUnion_eq P hP
  refine ⟨r₁ ∪ r₂, hr₁.union hr₂,
    (iUnion₂_subset fun i _ ↦ subset_iUnion U i).antisymm fun p hp ↦ ?_⟩
  obtain ⟨i, hpi⟩ := mem_iUnion.1 hp
  by_cases hpB : p ∈ upperLine
  · have : toDoubleArrow p ∈ ⋃ i, P i :=
      mem_iUnion.2 ⟨i, (mem_nhds_iff_of_mem hpB).1 ((hU i).mem_nhds hpi)⟩
    rw [← h₂, mem_iUnion₂] at this
    obtain ⟨j, hj, V, -, hpV, hVU⟩ := this
    exact mem_biUnion (.inr hj) (hVU ⟨hpV, hpB⟩)
  · have : toDoubleArrow p ∈ ⋃ i, O i :=
      mem_iUnion.2 ⟨i, (mem_nhds_iff_of_notMem hpB).1 ((hU i).mem_nhds hpi)⟩
    rw [← h₁, mem_iUnion₂] at this
    obtain ⟨j, hj, V, -, hpV, hVU⟩ := this
    exact mem_biUnion (.inl hj) (hVU hpV)

/-- The strong parallel line topology is hereditarily Lindelöf. -/
instance hereditarilyLindelofSpace : HereditarilyLindelofSpace StrongParallelLine where
  isHereditarilyLindelof_univ t _ := isLindelof_of_countable_subcover fun U hU htU ↦ by
    obtain ⟨r, hr, h⟩ := exists_countable_biUnion_eq U hU
    exact ⟨r, hr, h ▸ htU⟩

/-- If the upper line were countable, so would be `[0, 1]`, and so the double arrow. -/
theorem not_countable_upperLine : ¬upperLine.Countable := by
  intro hB
  have hI : (univ : Set unitInterval).Countable := by
    refine ((hB.image (proj ∘ toDoubleArrow)).insert 1).mono fun x _ ↦ ?_
    rcases (unitInterval.le_one' (t := x)).lt_or_eq with h1 | rfl
    · exact .inr ⟨upper x h1, upper_mem_upperLine, rfl⟩
    · exact .inl rfl
  exact DoubleArrow.not_countable (countable_univ_iff.1 (by simpa using countable_proj_preimage hI))

/-- If the lower line were countable, so would be `[0, 1]`, and so the double arrow. -/
theorem not_countable_lowerLine : ¬(upperLineᶜ).Countable := by
  intro hA
  have hI : (univ : Set unitInterval).Countable := by
    refine ((hA.image (proj ∘ toDoubleArrow)).insert 0).mono fun x _ ↦ ?_
    rcases (unitInterval.nonneg' (t := x)).lt_or_eq with h0 | rfl
    · exact .inr ⟨lower x h0, lower_notMem_upperLine, rfl⟩
    · exact .inl rfl
  exact DoubleArrow.not_countable (countable_univ_iff.1 (by simpa using countable_proj_preimage hI))

/-- The strong parallel line topology is not second countable: for each point `p` of the upper
line, `[p, →) ∩ B` is an open set with least element `p`, so a base would need a member with least
element `p` for each of the uncountably many points `p` of the upper line. -/
theorem not_secondCountableTopology : ¬SecondCountableTopology StrongParallelLine := by
  intro
  obtain ⟨b, hbc, -, hb⟩ := exists_countable_basis StrongParallelLine
  have : ∀ p ∈ upperLine, ∃ v ∈ b, p ∈ v ∧
      v ⊆ toDoubleArrow ⁻¹' Ici (toDoubleArrow p) ∩ upperLine := fun p hp ↦
    hb.exists_subset_of_mem_open ⟨show toDoubleArrow p ≤ toDoubleArrow p from le_rfl, hp⟩
      ((isOpen_preimage (isOpen_Ici_of_mem_upperArrow hp)).inter isOpen_upperLine)
  choose! c hcb hpc hcW using this
  refine not_countable_upperLine (MapsTo.countable_of_injOn hcb (fun p hp q hq hpq ↦ ?_) hbc)
  have h1 := (hcW q hq (hpq ▸ hpc p hp)).1
  have h2 := (hcW p hp (hpq.symm ▸ hpc q hq)).1
  exact toDoubleArrow.injective (le_antisymm h2 h1)

/-- Every compact subset of the lower line is countable. -/
theorem countable_of_isCompact_of_subset_lowerLine {K : Set StrongParallelLine} (hK : IsCompact K)
    (hKA : K ⊆ upperLineᶜ) : K.Countable := by
  have := DoubleArrow.countable_of_isCompact_of_subset (hK.image continuous_toDoubleArrow)
    (by rintro _ ⟨p, hp, rfl⟩; exact hKA hp)
  exact (this.preimage toDoubleArrow.injective).mono (subset_preimage_image _ _)

/-- The strong parallel line topology is not σ-compact: the lower line is closed and uncountable,
and its compact subsets are countable. -/
theorem not_sigmaCompactSpace : ¬SigmaCompactSpace StrongParallelLine := by
  intro
  refine not_countable_lowerLine ?_
  rw [← inter_univ upperLineᶜ, ← iUnion_compactCovering, inter_iUnion]
  exact countable_iUnion fun n ↦ countable_of_isCompact_of_subset_lowerLine
    ((isCompact_compactCovering _ n).inter_left isClosed_upperLine_compl) inter_subset_left

/-- The strong parallel line topology is not semiregular: every regular open set containing `(0, 1)`
contains points of the lower line, so none lies inside the upper line.

If `R ⊆ B` is open and contains `(0, 1)`, it contains `[(0, 1), u) ∩ B` for some `u`, and every
point of the open interval `((0, 1), u)` of the double arrow lies in the closure of `R`, so this
interval lies in the interior of the closure of `R`; it contains points of the lower line. -/
theorem not_semiregularSpace : ¬SemiregularSpace StrongParallelLine := by
  intro h
  obtain ⟨R, hR, h0R, hRB⟩ := h.isTopologicalBasis.exists_subset_of_mem_open
    (upper_mem_upperLine (x := 0) (hx := zero_lt_one)) isOpen_upperLine
  obtain ⟨u, hu, huR⟩ := exists_Ico_of_mem_nhds ((h.isTopologicalBasis.isOpen hR).mem_nhds h0R)
  obtain ⟨z, h0z, hzu⟩ := exists_between (lt_proj_of_upper_lt hu)
  have hN : toDoubleArrow ⁻¹' Ioo (DoubleArrow.upper 0 zero_lt_one) u ⊆ closure R := by
    intro q hq
    induction q using induction with
    | upper w hw => exact subset_closure (huR ⟨⟨hq.1.le, hq.2⟩, upper_mem_upperLine⟩)
    | lower y hy =>
      refine mem_closure_iff_nhds.2 fun t ht ↦ ?_
      obtain ⟨l, hl, hlt⟩ := exists_Ioc_of_mem_nhds ht
      obtain ⟨w, hw, -, -, hwI⟩ := exists_upper_mem_Ioc hl
      exact ⟨upper w hw, hlt hwI,
        huR ⟨⟨upper_zero_le _, hwI.2.trans_lt hq.2⟩, upper_mem_upperLine⟩⟩
  have hz : lower z h0z ∈ R := by
    have hR' : interior (closure R) = R := hR
    rw [← hR']
    exact interior_maximal hN (isOpen_preimage isOpen_Ioo)
      ⟨by simpa using h0z, lt_of_proj_lt (by simpa using hzu)⟩
  exact lower_notMem_upperLine (hRB hz)

/-- The strong parallel line topology is pseudocompact.

Let `f` be a continuous real function, and suppose `|f|` unbounded. As the upper line is dense
there are points `q n` of the upper line with `n < |f (q n)|`. The double arrow is compact and first
countable, so a subsequence converges there to some point `c`; since the points lie in the upper
line, it also converges to `c` in the strong parallel line topology, and then `f` is bounded along
it, a contradiction. -/
instance pseudocompactSpace : PseudocompactSpace StrongParallelLine := by
  refine ⟨fun f ↦ ?_⟩
  suffices ∃ M, ∀ p, |f p| ≤ M by
    obtain ⟨M, hM⟩ := this
    exact ⟨⟨M, by rintro _ ⟨p, rfl⟩; exact (le_abs_self _).trans (hM p)⟩,
      ⟨-M, by rintro _ ⟨p, rfl⟩; exact neg_le.1 ((neg_le_abs _).trans (hM p))⟩⟩
  by_contra! h
  have : ∀ n : ℕ, ∃ p ∈ upperLine, (n : ℝ) < |f p| := fun n ↦ by
    obtain ⟨p, hp⟩ := h n
    obtain ⟨q, hq, hqB⟩ := dense_upperLine.inter_open_nonempty {p | (n : ℝ) < |f p|}
      (isOpen_lt continuous_const (continuous_abs.comp f.continuous)) ⟨p, hp⟩
    exact ⟨q, hqB, hq⟩
  choose q hqB hq using this
  obtain ⟨c, φ, hφ, hc⟩ := CompactSpace.tendsto_subseq (toDoubleArrow ∘ q)
  have hc' : Tendsto (q ∘ φ) atTop (𝓝 (toDoubleArrow.symm c)) := by
    by_cases hcB : toDoubleArrow.symm c ∈ upperLine
    · rw [nhds_of_mem hcB]
      exact tendsto_inf.2 ⟨tendsto_comap_iff.2 hc,
        tendsto_principal.2 (Eventually.of_forall fun n ↦ hqB _)⟩
    · rw [nhds_of_notMem hcB]
      exact tendsto_comap_iff.2 hc
  have hb := (continuous_abs.tendsto _).comp ((f.continuous.tendsto _).comp hc')
  obtain ⟨N, hN⟩ := (hb.eventually (gt_mem_nhds (lt_add_one _))).exists_forall_of_atTop
  obtain ⟨n, hn⟩ := exists_nat_ge (|f (toDoubleArrow.symm c)| + 1)
  have h1 := hN (max n N) (le_max_right _ _)
  have h2 := hq (φ (max n N))
  have h3 : (n : ℝ) ≤ φ (max n N) := by exact_mod_cast (le_max_left n N).trans (hφ.id_le _)
  simp only [Function.comp_apply] at h1
  linarith

/-- The strong parallel line topology has no isolated point: every neighbourhood of a point
contains points of the upper line other than it. -/
theorem not_hasIsolatedPoint : ¬HasIsolatedPoint StrongParallelLine := by
  rintro ⟨p, hp⟩
  have hs := hp.mem_nhds (mem_singleton p)
  induction p using induction with
  | upper x hx =>
    obtain ⟨u, hu, hus⟩ := exists_Ico_of_mem_nhds hs
    obtain ⟨w, hxw, hwu⟩ := exists_between (lt_proj_of_upper_lt hu)
    have hw : w < 1 := hwu.trans_le unitInterval.le_one'
    have := congrArg toDoubleArrow (mem_singleton_iff.1 (hus ⟨⟨(lt_of_proj_lt (by simpa using
      hxw)).le, lt_of_proj_lt (by simpa using hwu)⟩, upper_mem_upperLine (hx := hw)⟩))
    simp only [toDoubleArrow_upper, DoubleArrow.upper_inj] at this
    exact hxw.ne' this
  | lower x hx =>
    obtain ⟨l, hl, hls⟩ := exists_Ioc_of_mem_nhds hs
    obtain ⟨w, hw, -, -, hwI⟩ := exists_upper_mem_Ioc hl
    have h := mem_singleton_iff.1 (hls (a := upper w hw) hwI)
    exact DoubleArrow.upper_ne_lower (hx := hw) (hy := hx) (congrArg toDoubleArrow h)

/-- On the upper line, the first coordinate lies in `[0, 1)`. -/
theorem proj_lt_one_of_mem {p : StrongParallelLine} (hp : p ∈ upperLine) :
    proj (toDoubleArrow p) < 1 := by
  induction p using induction with
  | lower x hx => exact absurd hp lower_notMem_upperLine
  | upper x hx => simpa using hx

/-- The upper line, as a subspace, is a Baire space: the first coordinate maps it continuously onto
`[0, 1)`, which is a Baire space, and every nonempty open subset `[(x, 1), u) ∩ B` contains the
preimage of an open interval. -/
theorem baireSpace_upperLine : BaireSpace upperLine := by
  have : IsGδ (Ico (0 : ℝ) 1) := by
    rw [← Ici_inter_Iio]
    exact isClosed_Ici.isGδ.inter isOpen_Iio.isGδ
  have := this.isCompletelyMetrizableSpace
  let f : upperLine → Ico (0 : ℝ) 1 := fun p ↦
    ⟨proj (toDoubleArrow p), (proj (toDoubleArrow p)).property.1, by
      exact_mod_cast proj_lt_one_of_mem p.property⟩
  have hf : Continuous f := ((continuous_subtypeVal.comp
    (continuous_proj.comp continuous_toDoubleArrow)).comp continuous_subtypeVal).subtype_mk _
  refine baireSpace_of_continuous_of_surjective hf (fun y ↦ ?_) fun U hU ⟨q, hq⟩ ↦ ?_
  · have hy1 : (⟨y, y.property.1, y.property.2.le⟩ : unitInterval) < 1 := by
      change (y : ℝ) < 1
      exact y.property.2
    exact ⟨⟨upper _ hy1, upper_mem_upperLine⟩, rfl⟩
  · obtain ⟨U', hU', rfl⟩ := isOpen_induced_iff.1 hU
    obtain ⟨q, hqB⟩ := q
    change q ∈ U' at hq
    induction q using induction with
    | lower x hx => exact absurd hqB lower_notMem_upperLine
    | upper x hx =>
      obtain ⟨u, hu, huU⟩ := exists_Ico_of_mem_nhds (hU'.mem_nhds hq)
      obtain ⟨w, hxw, hwu⟩ := exists_between (lt_proj_of_upper_lt hu)
      refine ⟨{y | (x : ℝ) < y ∧ (y : ℝ) < proj u},
        (isOpen_Ioo (a := (x : ℝ)) (b := proj u)).preimage continuous_subtypeVal,
        ⟨⟨w, w.property.1, by exact_mod_cast hwu.trans_le unitInterval.le_one'⟩, hxw, hwu⟩,
        fun r ⟨hr1, hr2⟩ ↦ huU ⟨⟨(lt_of_proj_lt (by exact_mod_cast hr1)).le,
          lt_of_proj_lt (by exact_mod_cast hr2)⟩, r.property⟩⟩

/-- The strong parallel line topology is a Baire space: the upper line is a dense open subset which
is a Baire space. -/
theorem baireSpace : BaireSpace StrongParallelLine :=
  haveI := baireSpace_upperLine
  baireSpace_of_isOpen_of_dense isOpen_upperLine dense_upperLine

end StrongParallelLine

end TopologyByExample

end

end _Consolidated_004
