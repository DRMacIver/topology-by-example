/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import Mathlib.Topology.Algebra.Module.FiniteDimension
public import TopologyByExample.Theorems.CompleteProperties
public import TopologyByExample.Theorems.CoverGames
import all TopologyByExample.Theorems.CoverGames
public import TopologyByExample.Theorems.EuclideanCharts
import all TopologyByExample.Theorems.EuclideanCharts
public import TopologyByExample.Theorems.EuclideanEmbedding
public import TopologyByExample.Theorems.PointGames
public import TopologyByExample.Theorems.PolishSpacesOperators

/-!
# Dimension, selection and local coordinates

Small real images permit separation of zero sets by clopen cuts.
Half-space charts give local compactness, and where countably many
suffice they also give countable dimension.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

public noncomputable section

open Set Filter Topology TopologicalSpace
open scoped Cardinal

namespace TopologyByExample

variable {X : Type*} [TopologicalSpace X]

namespace CoverGames

private theorem choose_blocks (h : Wins .omega .one .sequence X) [Nonempty X]
    (V : ℕ → X → Set X) (ho : ∀ n x, IsOpen (V n x)) (hv : ∀ n x, x ∈ V n x) :
    ∃ f : ℕ → X, ∀ x, ∃ n, x ∈ V n (f n) := by
  let W (i : ℕ) (u : ℕ → X) := ⋃ j, V (Nat.pair i j) (u j)
  suffices ∃ p : ℕ → ℕ → X, ∀ x, ∃ i, x ∈ W i (p i) by
    obtain ⟨p, hp⟩ := this
    refine ⟨fun n ↦ p (Nat.unpair n).1 (Nat.unpair n).2, fun x ↦ ?_⟩
    obtain ⟨i, hi⟩ := hp x
    obtain ⟨j, hj⟩ := mem_iUnion.mp hi
    exact ⟨Nat.pair i j, by simpa using hj⟩
  by_cases hm : ∃ i u, W i u = univ
  · obtain ⟨i, u, hu⟩ := hm
    exact ⟨fun _ ↦ u, fun x ↦ ⟨i, hu.symm ▸ mem_univ _⟩⟩
  have hl (i : ℕ) : Legal .omega (range (W i)) := by
    refine ⟨range_nonempty _, forall_mem_range.mpr (fun u ↦ isOpen_iUnion fun j ↦ ho _ _),
      fun _ ⟨u, hu⟩ ↦ hm ⟨i, u, hu⟩, ?_⟩
    intro s hs
    rcases s.eq_empty_or_nonempty with rfl | hne
    · exact ⟨_, mem_range_self (fun _ ↦ Classical.arbitrary X), empty_subset _⟩
    obtain ⟨u, rfl⟩ := (show s.Finite from hs).countable.exists_eq_range hne
    refine ⟨W i u, mem_range_self u, range_subset_iff.mpr fun j ↦ ?_⟩
    exact mem_iUnion.mpr ⟨j, hv _ _⟩
  obtain ⟨F, -, hw⟩ := h.out
  obtain ⟨hr, hc⟩ := hw _ hl
  have he (i) : ∃ u, F (fun j ↦ range (W j)) i = {W i u} := by
    obtain ⟨s, hs⟩ := (hr i).2
    obtain ⟨u, rfl⟩ := (hr i).1 (hs.symm ▸ mem_singleton s)
    exact ⟨u, hs⟩
  choose p hp using he
  refine ⟨p, fun x ↦ ?_⟩
  obtain ⟨s, hs, hx⟩ := hc {x} (finite_singleton _)
  obtain ⟨i, hi⟩ := mem_iUnion.mp hs
  rw [hp, mem_singleton_iff] at hi
  exact ⟨i, hi ▸ hx rfl⟩

/-- Grouping the covers into infinite blocks reduces ordinary one-point selection
to one-point selection from omega-covers. -/
theorem rothberger_of_omega (h : Wins .omega .one .sequence X) : Wins .point .one .sequence X := by
  classical
  have aux (U : ℕ → Set (Set X)) (hu : ∀ n, Legal .point (U n)) :
      ∃ f : ℕ → Set X, (∀ n, f n ∈ U n) ∧ ∀ x, ∃ n, x ∈ f n := by
    cases isEmpty_or_nonempty X with
    | inl he =>
      choose f hf using fun n ↦ (hu n).1
      exact ⟨f, hf, isEmptyElim⟩
    | inr he =>
      choose V hm hv using fun n x ↦ (hu n).2.2.2 {x} ⟨x, rfl⟩
      obtain ⟨p, hp⟩ := choose_blocks h V (fun n x ↦ (hu n).2.1 _ (hm n x))
        (fun n x ↦ hv n x rfl)
      exact ⟨fun n ↦ V n (p n), fun n ↦ hm n _, hp⟩
  let G (U : ℕ → Set (Set X)) := if hu : ∀ n, Legal .point (U n) then
    (aux U hu).choose else fun _ ↦ ∅
  refine ⟨fun U n ↦ {G U n}, fun U V n he ↦ ?_, fun U hu ↦ ?_⟩
  · rw [show U = V from funext fun i ↦ he i trivial]
  have hg : (∀ n, G U n ∈ U n) ∧ ∀ x, ∃ n, x ∈ G U n := by
    simpa [G, hu] using (aux U hu).choose_spec
  refine ⟨fun n ↦ ⟨singleton_subset_iff.mpr (hg.1 n), _, rfl⟩, ?_⟩
  rintro _ ⟨x, rfl⟩
  obtain ⟨n, hn⟩ := hg.2 x
  exact ⟨G U n, mem_iUnion.mpr ⟨n, rfl⟩, singleton_subset_iff.mpr hn⟩

end CoverGames

/-- An omitted intermediate value of a quotient of absolute values gives
a clopen separator. -/
theorem StronglyZeroDimensionalSpace.of_interval_omission
    (h : ∀ f : X → ℝ, Continuous f → ¬Icc 0 5 ⊆ range f) : StronglyZeroDimensionalSpace X := by
  refine ⟨fun A B ha hb hd ↦ ?_⟩
  obtain ⟨f, hf, rfl⟩ := ha
  obtain ⟨g, hg, rfl⟩ := hb
  have hpos (x : X) : 0 < |f x| + |g x| := by
    by_cases he : f x = 0
    · exact add_pos_of_nonneg_of_pos (abs_nonneg _) (abs_pos.mpr (disjoint_left.mp hd he))
    exact add_pos_of_pos_of_nonneg (abs_pos.mpr he) (abs_nonneg _)
  let k := fun x ↦ |f x| / (|f x| + |g x|) * 7 - 1
  have hk : Continuous k :=
    ((hf.abs.div (hf.abs.add hg.abs) fun x ↦ (hpos x).ne').mul continuous_const).sub
      continuous_const
  obtain ⟨r, ⟨hr, hr'⟩, hn⟩ := not_subset.mp (h k hk)
  refine ⟨{x | k x < r}, ⟨isOpen_compl_iff.mp ?_, isOpen_lt hk continuous_const⟩, ?_, ?_⟩
  · have he : {x | k x < r}ᶜ = {x | r < k x} := by
      ext x
      exact ⟨fun hx ↦ (le_of_not_gt hx).lt_of_ne (fun he ↦ hn ⟨x, he.symm⟩),
        fun hx ↦ not_lt_of_ge (le_of_lt (show r < k x from hx))⟩
    rw [he]
    exact isOpen_lt continuous_const hk
  · intro x hx
    change f x = 0 at hx
    change k x < r
    simp only [k, hx, abs_zero, zero_div, zero_mul]
    linarith
  intro x hx
  change g x = 0 at hx
  have he : f x ≠ 0 := disjoint_left.mp hd.symm hx
  change ¬k x < r
  simp only [k, hx, abs_zero, add_zero, div_self (abs_ne_zero.mpr he)]
  linarith

/-- Continuous images of smaller spaces cannot fill an interval. -/
theorem StronglyZeroDimensionalSpace.of_small (h : #X < 𝔠) :
    StronglyZeroDimensionalSpace X := by
  apply of_interval_omission
  intro f _ hs
  have hl := Cardinal.mk_le_mk_of_subset hs
  rw [Cardinal.mk_Icc_real (by norm_num : (0 : ℝ) < 5)] at hl
  have hk := (Cardinal.lift_le.mpr hl).trans (Cardinal.mk_range_le_lift (f := f))
  exact h.not_ge (by simpa using hk)

/-- The real interval obstruction for Rothberger spaces gives clopen cuts. -/
theorem StronglyZeroDimensionalSpace.of_rothberger (h : CoverGames.Wins .point .one .sequence X) :
    StronglyZeroDimensionalSpace X :=
  of_interval_omission fun _ hf hr ↦ CoverGames.not_rothberger_of_interval hf hr h

/-- Choose compact replies, all nested in a common Hausdorff subspace. -/
theorem StronglyChoquetSpace.of_locallyHausdorff [LocallyCompactSpace X]
    [h : LocallyHausdorffSpace X] : StronglyChoquetSpace X := by
  refine tactic (fun _ _ _ V ↦ IsCompact V ∧ ∃ H : Set X, V ⊆ H ∧ T2Space H)
    (fun _ x U hu ↦ ?_) fun x U hu _ hr ↦ ?_
  · obtain ⟨H, hh, ht⟩ := h.out x
    obtain ⟨K, hk, hs, hc⟩ := LocallyCompactSpace.local_compact_nhds x _ (inter_mem hu hh)
    exact ⟨K, hk, hs.trans inter_subset_left, hc, H, hs.trans inter_subset_right, ht⟩
  choose V hv hs hc hr using hr
  obtain ⟨H, hh, ht⟩ := (hc 0).2
  have hm : Antitone V := antitone_nat_of_succ_le fun n ↦ (hs _).trans (hr n)
  have hk (n) : IsCompact ((Subtype.val : H → X) ⁻¹' V n) := by
    apply IsInducing.subtypeVal.isCompact_preimage' (hc n).1
    rw [Subtype.range_coe]
    exact (hm (Nat.zero_le n)).trans hh
  have hn (n) : ((Subtype.val : H → X) ⁻¹' V n).Nonempty := by
    have hx := mem_of_mem_nhds (hv n)
    exact ⟨⟨_, hh (hm (Nat.zero_le n) hx)⟩, hx⟩
  obtain ⟨y, hy⟩ := IsCompact.nonempty_iInter_of_sequence_nonempty_isCompact_isClosed
    (fun n ↦ (Subtype.val : H → X) ⁻¹' V n) (fun n ↦ preimage_mono ((hs _).trans (hr n)))
    hn (hk 0) (fun n ↦ (hk n).isClosed)
  exact ⟨y.val, fun n ↦ hs n (mem_iInter.mp hy n)⟩

/-- Countably many countable decompositions form one countable decomposition. -/
theorem CountableDimensionalSpace.of_cover (U : ℕ → Set X) (hu : univ ⊆ ⋃ n, U n)
    (hd : ∀ n, CountableDimensionalSpace (U n)) : CountableDimensionalSpace X := by
  choose Z hz hc using fun n ↦ (hd n).out
  let A (p : ℕ × ℕ) := Subtype.val '' Z p.1 p.2
  refine ⟨fun k ↦ A (Nat.unpair k), eq_univ_of_forall fun x ↦ ?_, fun k ↦ ?_⟩
  · obtain ⟨n, hn⟩ := mem_iUnion.mp (hu (mem_univ x))
    have hm : (⟨x, hn⟩ : U n) ∈ ⋃ m, Z n m := by rw [hz]; trivial
    obtain ⟨m, hm⟩ := mem_iUnion.mp hm
    refine mem_iUnion.mpr ⟨Nat.pair n m, ?_⟩
    rw [Nat.unpair_pair]
    exact mem_image_of_mem Subtype.val hm
  exact (Homeomorph.zeroDimensionalSpace_iff
    (IsEmbedding.subtypeVal.homeomorphImage (Z _ _))).mp (hc _ _)

namespace EuclideanEmbeddable

open PolishSpaces

private theorem fin_dim (n : ℕ) : CountableDimensionalSpace (Fin n → ℝ) := by
  induction n with
  | zero => exact countableDimensional_of_subsingleton
  | succ n ih =>
    let e : (Fin (n + 1) → ℝ) ≃L[ℝ] ((Fin n → ℝ) × ℝ) :=
      ContinuousLinearEquiv.ofFinrankEq (by simp [Module.finrank_prod])
    have : EmbeddableInRealLine ℝ := ⟨id, IsEmbedding.id⟩
    have : CountableDimensionalSpace ℝ := embeddableInRealLine_countableDimensional
    exact (Homeomorph.countableDimensionalSpace_iff e.toHomeomorph).mpr prod_countableDimensional

/-- Subspaces of finite powers of the line are countable-dimensional. -/
theorem countableDimensional [h : EuclideanEmbeddable X] : CountableDimensionalSpace X := by
  obtain ⟨ι, hi, f, hf⟩ := h.out
  let := Fintype.ofFinite ι
  let e : (ι → ℝ) ≃L[ℝ] (Fin (Fintype.card ι) → ℝ) :=
    ContinuousLinearEquiv.ofFinrankEq (by simp)
  have := fin_dim (Fintype.card ι)
  exact countableDimensionalSpace_of_isEmbedding (e.toHomeomorph.isEmbedding.comp hf)

end EuclideanEmbeddable

namespace LocalModels

private theorem neighbourhood {x : X} {M : Type*} [TopologicalSpace M]
    [LocallyCompactSpace M] (h : At x M) (he : EuclideanEmbeddable M) :
    ∃ U : Set X, IsOpen U ∧ x ∈ U ∧ LocallyCompactSpace U ∧ EuclideanEmbeddable U := by
  obtain ⟨e, hx⟩ := h
  have ho := e.open_target.isOpenEmbedding_subtypeVal.comp
    e.toHomeomorphSourceTarget.isOpenEmbedding
  exact ⟨_, e.open_source, hx, ho.locallyCompactSpace, .of_embedding ho.isEmbedding he⟩

private theorem model_cover (h : Variable true X) (x : X) :
    ∃ U : Set X, IsOpen U ∧ x ∈ U ∧ LocallyCompactSpace U ∧ EuclideanEmbeddable U := by
  obtain ⟨n, hn⟩ := h.out x
  have hp (k) : EuclideanEmbeddable (Fin k → ℝ) := ⟨Fin k, inferInstance, id, IsEmbedding.id⟩
  cases n with
  | zero => exact neighbourhood hn (hp 0)
  | succ n =>
    have : LocallyCompactSpace (Ici (0 : ℝ)) := isClosed_Ici.locallyCompactSpace
    exact neighbourhood (show At x ((Fin n → ℝ) × Ici (0 : ℝ)) from hn)
      (.prod (hp n) (.of_embedding IsEmbedding.subtypeVal .real))

/-- Local compactness follows from the open half-space charts. -/
theorem compact_of_half (h : Variable true X) : LocallyCompactSpace X := by
  constructor
  intro x U hu
  obtain ⟨V, ho, hx, hc, -⟩ := model_cover h x
  let y : V := ⟨x, hx⟩
  obtain ⟨K, hk, hs, hkc⟩ := LocallyCompactSpace.local_compact_nhds y _
    (continuous_subtypeVal.continuousAt.preimage_mem_nhds hu)
  exact ⟨_, ho.isOpenEmbedding_subtypeVal.isOpenMap.image_mem_nhds hk,
    image_subset_iff.mpr hs, hkc.image continuous_subtypeVal⟩

/-- Countably many charts suffice in a Lindelöf space. -/
theorem countableDimensional_of_half (h : Variable true X) [LindelofSpace X] :
    CountableDimensionalSpace X := by
  cases isEmpty_or_nonempty X with
  | inl _ => exact PolishSpaces.countableDimensional_of_isEmpty
  | inr _ =>
    choose U ho hx hc he using model_cover h
    obtain ⟨f, hf⟩ := isLindelof_univ.indexed_countable_subcover U ho
      (fun x _ ↦ mem_iUnion.mpr ⟨x, hx x⟩)
    exact CountableDimensionalSpace.of_cover _ hf (fun i ↦ by
      have := he (f i)
      exact EuclideanEmbeddable.countableDimensional)

end LocalModels

end TopologyByExample
