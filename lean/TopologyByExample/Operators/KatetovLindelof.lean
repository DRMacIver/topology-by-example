/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Operators.KatetovExtension
public import TopologyByExample.Theorems.LocalCountability
public import Mathlib.SetTheory.Cardinal.Arithmetic

/-!
# Lindelöf subspaces of a Katětov extension

For a discrete space the added ultrafilters form a closed discrete
remainder. Countably many of them miss a common uncountable part
of any uncountable set of isolated points. Hence every Lindelöf
subspace is countable.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public section

open Set Filter Topology
open Cardinal hiding univ

namespace TopologyByExample.KatetovExtension

variable {X : Type*} [TopologicalSpace X] [DiscreteTopology X]

private theorem isolated (x : X) : IsOpen ({base x} : Set (KatetovExtension X)) := by
  rw [← image_singleton]
  exact embedding.isOpenMap _ (isOpen_discrete _)

private theorem large_discrete {Y : Set (KatetovExtension X)} [Infinite (base ⁻¹' Y)]
    (hp : #(added ⁻¹' Y) < #(base ⁻¹' Y)) :
    ∃ V, IsOpen V ∧ IsDiscrete (Y ∩ Vᶜ) ∧ #(base ⁻¹' Y) ≤ #(↥(Y ∩ Vᶜ)) := by
  classical
  let A := base ⁻¹' Y
  let P := added ⁻¹' Y
  obtain ⟨e⟩ : Nonempty (A × A ≃ A) :=
    Cardinal.eq.mp (Cardinal.mul_eq_self (aleph0_le_mk A))
  let f (i j : A) := (e (i, j)).val
  let row (i : A) := range (f i)
  let bad (p : P) := {i | row i ∈ p.val.representative}
  have hs (p : P) : (bad p).Subsingleton := by
    intro i hi j hj
    obtain ⟨x, ⟨a, rfl⟩, b, he⟩ := Filter.nonempty_of_mem
      (inter_mem (show row i ∈ p.val.representative from hi) hj)
    exact congrArg Prod.fst (e.injective (Subtype.ext he.symm))
  let b (p : P) : A := if h : (bad p).Nonempty then h.choose else Classical.arbitrary A
  have hns : ¬ Function.Surjective b := fun h ↦ hp.not_ge (mk_le_of_surjective h)
  unfold Function.Surjective at hns
  push Not at hns
  obtain ⟨i, hi⟩ := hns
  have ht (p : P) : (row i)ᶜ ∈ p.val.sets := by
    refine p.val.mem_iff.mpr ⟨isOpen_discrete _, Ultrafilter.compl_mem_iff_notMem.mpr fun hm ↦ ?_⟩
    have hn : (bad p).Nonempty := ⟨i, hm⟩
    exact hi p (by rw [show b p = hn.choose by simp [b, hn]]; exact hs p hn.choose_spec hm)
  let V := (base '' (row i)ᶜ) ∪ ⋃ p : P, insert (added p.val) (base '' (row i)ᶜ)
  have hv : IsOpen V := (embedding.isOpenMap _ (isOpen_discrete _)).union
    (isOpen_iUnion fun p ↦ open_insert (ht p))
  have hd : IsDiscrete (Y ∩ Vᶜ) := by
    refine isDiscrete_iff_forall_mem_exists_isOpen.mpr ?_
    rintro (x | p) hx
    · exact ⟨_, isolated x, singleton_inter_of_mem hx⟩
    exact (hx.2 (.inr (mem_iUnion.mpr ⟨⟨p, hx.1⟩, mem_insert _ _⟩))).elim
  have hm (j : A) : base (f i j) ∈ Y ∩ Vᶜ := by
    refine ⟨(e (i, j)).property, ?_⟩
    rintro (h' | h')
    · exact embedding.injective.mem_set_image.mp h' (mem_range_self _)
    obtain ⟨p, hp'⟩ := mem_iUnion.mp h'
    exact embedding.injective.mem_set_image.mp (hp'.resolve_left (by simp)) (mem_range_self _)
  refine ⟨V, hv, hd, mk_le_of_injective (f := fun j ↦ (⟨_, hm j⟩ : ↥(Y ∩ Vᶜ))) ?_⟩
  intro j k h
  exact congrArg Prod.snd (e.injective (Subtype.ext (base.inj (congrArg Subtype.val h))))

omit [DiscreteTopology X] in
private theorem trace_added {Y : Set (KatetovExtension X)} :
    added ⁻¹' Y ⊆ added ⁻¹' (Y ∩ (range base)ᶜ) :=
  fun _ hm ↦ ⟨hm, by simp⟩

omit [DiscreteTopology X] in
private theorem split (Y : Set (KatetovExtension X)) :
    Y ⊆ (base '' (base ⁻¹' Y)) ∪ (added '' (added ⁻¹' Y)) := by
  rintro (x | p) h
  · exact Or.inl ⟨x, h, rfl⟩
  exact Or.inr ⟨p, h, rfl⟩

/-- Every Lindelöf subspace of the extension of a discrete space is countable. -/
theorem countable_of_isLindelof {Y : Set (KatetovExtension X)} (h : IsLindelof Y) :
    Y.Countable := by
  have hp : (added ⁻¹' Y).Countable := by
    have hc := (h.inter_right closed_discrete_remainder.1).countable_of_isDiscrete
      (discrete_remainder.mono inter_subset_right)
    exact (hc.preimage (fun _ _ ↦ added.inj)).mono trace_added
  have hx : (base ⁻¹' Y).Countable := by
    by_contra hn
    have : Uncountable (base ⁻¹' Y) := not_countable_iff.mp hn
    obtain ⟨V, hv, hd, ht⟩ := large_discrete (Y := Y)
      ((le_aleph0_iff_set_countable.mpr hp).trans_lt aleph0_lt_mk)
    exact hn (le_aleph0_iff_set_countable.mp (ht.trans (le_aleph0_iff_set_countable.mpr
      ((h.inter_right hv.isClosed_compl).countable_of_isDiscrete hd))))
  exact ((hx.image base).union (hp.image added)).mono (split Y)

/-- All compact subsets of the extension of a discrete space are finite. -/
theorem anticompact_of_discrete : AnticompactSpace (KatetovExtension X) := by
  constructor
  intro Y h
  have hp : (added ⁻¹' Y).Finite := by
    have hc := (h.inter_right closed_discrete_remainder.1).finite
      (discrete_remainder.mono inter_subset_right)
    exact (hc.preimage (show Function.Injective added from fun _ _ ↦ added.inj).injOn).subset
      trace_added
  have hx : (base ⁻¹' Y).Finite := by
    by_contra hn
    have : Infinite (base ⁻¹' Y) := Set.infinite_coe_iff.mpr hn
    obtain ⟨V, hv, hd, ht⟩ := large_discrete (Y := Y)
      ((mk_lt_aleph0_iff.mpr hp.to_subtype).trans_le (aleph0_le_mk _))
    exact hn (Set.finite_coe_iff.mp (mk_lt_aleph0_iff.mp (ht.trans_lt
      (mk_lt_aleph0_iff.mpr (((h.inter_right hv.isClosed_compl).finite hd).to_subtype)))))
  exact ((hx.image base).union (hp.image added)).subset (split Y)

/-- A locally Lindelöf Katětov extension of a discrete space requires a countable base space. -/
theorem countable_of_discrete_of_locallyLindelof
    (h : LocallyLindelofSpace (KatetovExtension X)) : Countable X := by
  let S := {U : Set (KatetovExtension X) | IsOpen U ∧ (base ⁻¹' U).Countable}
  have hc : ⋃₀ S = univ := by
    refine eq_univ_of_forall fun z ↦ ?_
    obtain ⟨Y, hy, hl⟩ := h.out z
    obtain ⟨U, hs, hu, hz⟩ := mem_nhds_iff.mp hy
    exact mem_sUnion.mpr ⟨U, ⟨hu,
      ((countable_of_isLindelof hl).mono hs).preimage embedding.injective⟩, hz⟩
  obtain ⟨F, hf, hd⟩ := QuasiHClosedSpace.iff_dense.mp quasiHClosed S (fun _ h ↦ h.1) hc
  refine countable_univ_iff.mp ((F.countable_toSet.biUnion
    (t := fun U _ ↦ base ⁻¹' U) fun U hu ↦ (hf U hu).2).mono fun x _ ↦ ?_)
  obtain ⟨_, rfl, hm⟩ := hd.inter_open_nonempty _ (isolated x) (singleton_nonempty _)
  obtain ⟨U, hu, hx⟩ := mem_iUnion₂.mp hm
  exact mem_iUnion₂.mpr ⟨U, hu, hx⟩

end TopologyByExample.KatetovExtension
