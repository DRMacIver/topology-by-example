/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.CoreCube.RowLeaves
import TopologyByExample.Theorems.CoreCube.Tubes
import TopologyByExample.Theorems.CoreCube.Retraction

/-!
# Limit point compactness for arbitrary row designs

Each site can contribute one terminal point to a closed discrete set.
An inactive site can contribute infinitely many. For finitely many active
sites and no others, the tails force every closed discrete set to meet
only finitely many rows.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

open Set Function Filter Topology TopologicalSpace

namespace TopologyByExample.CoreCube.Space

private def FiniteClosedDiscrete (X : Type) [TopologicalSpace X] : Prop :=
  ∀ D : Set X, IsClosed D → IsDiscrete D → D.Finite

private theorem lpc_iff {X : Type} [TopologicalSpace X] :
    (∀ D : Set X, D.Infinite → ∃ x, AccPt x (𝓟 D)) ↔ FiniteClosedDiscrete X := by
  constructor
  · intro h D hc hd
    by_contra hi
    obtain ⟨x, hx⟩ := h D hi
    exact hx.ne (isClosed_and_discrete_iff.mp ⟨hc, hd⟩ x).eq_bot
  · intro h D hi
    by_contra! hn
    have hf : Dᶜ ∈ codiscrete X := by rw [mem_codiscrete_accPt, compl_compl]; exact hn
    obtain ⟨hc, hd⟩ := compl_mem_codiscrete_iff.mp hf
    exact hi (h D hc hd)

private theorem closed_piece {X Y : Type} [TopologicalSpace X] [TopologicalSpace Y]
    {f : X → Y} (he : IsClosedEmbedding f) (h : FiniteClosedDiscrete Y) :
    FiniteClosedDiscrete X :=
  fun D hc hd ↦ (finite_image_iff he.injective.injOn).mp
    (h _ (he.isClosedMap D hc) (hd.image he.isInducing))

private theorem finite_trace {X Y : Type} [TopologicalSpace X] [TopologicalSpace Y]
    {f : X → Y} (he : IsEmbedding f) (h : FiniteClosedDiscrete X)
    {D : Set Y} (hc : IsClosed D) (hd : IsDiscrete D) :
    (f '' (f ⁻¹' D)).Finite :=
  (h _ (hc.preimage he.continuous)
    (hd.preimage he.continuous.continuousOn he.injective)).image f

variable {A : Design} {S T : Type} [TopologicalSpace S] [TopologicalSpace T]

private theorem active_of_finite (h : FiniteClosedDiscrete (Space A S T)) : A.active = univ := by
  refine eq_univ_of_forall fun d ↦ ?_
  by_contra hi
  let f : ℕ → Space A S T := fun i ↦ row (d, i) none
  have hf : Injective f := fun _ _ e ↦ congrArg Prod.snd (row.inj e).1
  have hc : IsClosed (range f) ∧ IsDiscrete (range f) := by
    refine closed_discrete_terminals 0 ?_
    rintro _ ⟨i, rfl⟩
    exact ⟨(d, i), fun ha ↦ (hi ha).elim, rfl⟩
  exact infinite_range_of_injective hf (h _ hc.1 hc.2)

private theorem finite_base (h : FiniteClosedDiscrete (Space A S T)) (ha : A.D.Finite) :
    FiniteClosedDiscrete A.B := by
  intro D hc hd
  have he : (base : A.B → Space A S T) '' (D \ A.D) = foot ⁻¹' (D \ A.D) := by
    ext x
    constructor
    · rintro ⟨b, hb, rfl⟩
      exact hb
    · exact fun hx ↦ ⟨foot x, hx, (foot_unique hx.2 rfl).symm⟩
  have hc' : IsClosed ((base : A.B → Space A S T) '' (D \ A.D)) := by
    rw [he]
    exact (isClosed_of_subset_discrete_closed sdiff_subset hd hc).preimage continuous_foot
  have hf : (D \ A.D).Finite :=
    (finite_image_iff embedding_base.injective.injOn).mp
      (h _ hc' ((hd.mono sdiff_subset).image embedding_base.isInducing))
  exact (hf.union ha).subset fun x hx ↦ or_iff_not_imp_right.mpr fun hn ↦ ⟨hx, hn⟩

private theorem finite_rows (ha : A.D.Finite) (hu : A.active = univ)
    {D : Set (Space A S T)} (hc : IsClosed D) (hd : IsDiscrete D) :
    ∃ E : Set (Space A S T), E.Finite ∧ ∀ r i, row r i ∈ D → row r i ∈ E := by
  have hb (d : A.D) : base d.val ∉ D := by
    intro hm
    have hs := foot_specializes (row (d, 0) none : Space A S T)
    cases hd.eq_of_specializes hs hm (hs.mem_closed hc hm)
  have ht (d : A.D) := has_tail hc.isOpen_compl d (hu.symm.subset trivial) (hb d)
  choose n hn using ht
  have : Finite A.D := ha.to_subtype
  refine ⟨⋃ d : A.D, (fun j ↦ row (d, j) none) '' Iio (n d),
    finite_iUnion (fun _ ↦ (finite_Iio _).image _), ?_⟩
  rintro ⟨d, j⟩ (_ | k) hm
  · exact mem_iUnion.mpr ⟨d, j, lt_of_not_ge (fun h ↦ hn d j h none hm), rfl⟩
  · have hs : (row (d, j) (some k) : Space A S T) ⤳ row (d, j) (some (k + 1)) :=
      row_specializes.mpr (Nat.le_succ k)
    have he := hd.eq_of_specializes hs hm (hs.mem_closed hc hm)
    exact (Nat.succ_ne_self k (Option.some.inj (row.inj he).2).symm).elim

/-- Limit point compactness passes to the three pieces. In the other
direction one needs precisely finitely many sites, all active. -/
theorem limitPointCompact_iff :
    (∀ D : Set (Space A S T), D.Infinite → ∃ x, AccPt x (𝓟 D)) ↔
      A.D.Finite ∧ A.active = univ ∧
      (∀ D : Set A.B, D.Infinite → ∃ x, AccPt x (𝓟 D)) ∧
      (∀ D : Set S, D.Infinite → ∃ x, AccPt x (𝓟 D)) ∧
      (∀ D : Set T, D.Infinite → ∃ x, AccPt x (𝓟 D)) := by
  simp only [lpc_iff]
  constructor
  · intro h
    have ha : A.D.Finite := by
      by_contra hi
      exact not_limitPointCompact hi (lpc_iff.mpr h)
    exact ⟨ha, active_of_finite h, finite_base h ha,
      closed_piece closed_left h, closed_piece closed_right h⟩
  rintro ⟨ha, hu, hb, hs, ht⟩ D hc hd
  obtain ⟨E, he, hr⟩ := finite_rows ha hu hc hd
  have hf := (finite_trace embedding_base hb hc hd).union
    ((finite_trace closed_left.isEmbedding hs hc hd).union
      ((finite_trace closed_right.isEmbedding ht hc hd).union he))
  refine hf.subset fun x hx ↦ ?_
  cases x with
  | base b => exact .inl ⟨b, hx, rfl⟩
  | left s => exact .inr (.inl ⟨s, hx, rfl⟩)
  | right t => exact .inr (.inr (.inl ⟨t, hx, rfl⟩))
  | row r i => exact .inr (.inr (.inr (hr r i hx)))

end TopologyByExample.CoreCube.Space
