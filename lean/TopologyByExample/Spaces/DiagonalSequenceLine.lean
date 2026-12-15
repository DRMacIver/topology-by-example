/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.Theorems.BernsteinRecursion
public import TopologyByExample.Theorems.CountablyMetacompactDecreasing
public import TopologyByExample.Theorems.Disconnectedness
public import TopologyByExample.Theorems.Submetrizable
public import Mathlib.Analysis.Real.Cardinality
public import Mathlib.Topology.MetricSpace.Perfect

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
