/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.LevelRefinementPrincipals
public import TopologyByExample.Theorems.CompactHausdorffProperties

/-!
# Weight of a splitting refinement

A small base would involve fewer than two to the continuum many deleted
points in total. A compact infinite fibre of the column projection avoids
all those points, contradicting anticompactness.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

@[expose] public section

open Set Function Filter Topology TopologicalSpace

namespace TopologyByExample.LevelRefinement.Beta

open NovakAccumulation
open Cardinal hiding univ

variable {h : Ultrafilter ℕ → ℕ}

/-- Outside fewer than two to the continuum many points there is an infinite
compact subset of the ordinary Stone–Čech compactification. -/
theorem compact_outside {C : Set (Ultrafilter ℕ)} (hc : #C < κ) :
    ∃ K : Set (Ultrafilter ℕ), IsCompact K ∧ K.Infinite ∧ K ⊆ Cᶜ := by
  let π (u : Ultrafilter ℕ) := u.map (fun n ↦ (Nat.unpair n).1)
  have hp : ¬univ ⊆ π '' C := by
    intro hs
    have hi := ((mk_le_mk_of_subset hs).trans mk_image_le).trans_lt hc
    rw [mk_univ, cardinal_ambient] at hi
    exact lt_irrefl _ hi
  obtain ⟨p, _, hn⟩ := not_subset.mp hp
  let s (n : ℕ) := p.map fun i ↦ Nat.pair i n
  have hs (n : ℕ) : π (s n) = p := by
    simp only [π, s, Ultrafilter.map_map, comp_def, Nat.unpair_pair, Ultrafilter.map_id']
  have ht (n : ℕ) : (s n).map (fun k ↦ (Nat.unpair k).2) = pure n := by
    simp only [s, Ultrafilter.map_map, comp_def, Nat.unpair_pair]
    exact Ultrafilter.coe_injective Filter.map_const
  have hi : Injective s := by
    intro n m he
    apply Ultrafilter.pure_injective
    rw [← ht n, ← ht m, he]
  refine ⟨π ⁻¹' {p}, (isClosed_singleton.preimage
    StoneCechRemainder.continuous_columnProjection).isCompact,
    (infinite_range_of_injective hi).mono (range_subset_iff.mpr hs), ?_⟩
  exact fun q hq he ↦ hn ⟨q, he, hq⟩

/-- On a compact set avoiding all the countable differences between ordinary
basic clopens and members of a given base, the refinement is unchanged. -/
theorem compact_of_avoiding {B : Set (Set (Space h))} (hb : IsTopologicalBasis B)
    {K : Set (Ultrafilter ℕ)} (hk : IsCompact K)
    (ha : ∀ U ∈ B, ∀ A : Set ℕ, ({u : Ultrafilter ℕ | A ∈ u} \ Space.val '' U).Countable →
      ∀ p ∈ K, A ∈ p → p ∈ Space.val '' U) :
    IsCompact ((Space.val : Space h → _) ⁻¹' K) := by
  let g : Ultrafilter ℕ → Space h := Space.mk
  suffices hg : ContinuousOn g K by
    have he : Space.val ⁻¹' K = g '' K := by
      ext p
      exact ⟨fun hp ↦ ⟨p.val, hp, rfl⟩, by rintro ⟨q, hq, rfl⟩; exact hq⟩
    rw [he]
    exact hk.image_of_continuousOn hg
  intro p hp
  apply hb.nhds_hasBasis.tendsto_right_iff.mpr
  rintro U ⟨hu, hx⟩
  obtain ⟨O, ho, hq, S, hs, _, ht⟩ := isOpen_iff.mp (hb.isOpen hu) (g p) hx
  obtain ⟨_, ⟨A, rfl⟩, hy, hi⟩ :=
    ultrafilterBasis_is_basis.mem_nhds_iff.mp (ho.mem_nhds hq)
  have hc : ({u : Ultrafilter ℕ | A ∈ u} \ Space.val '' U).Countable := by
    refine hs.countable.mono fun q hq ↦ by_contra fun hn ↦ ?_
    exact hq.2 ⟨g q, ht ⟨hi hq.1, hn⟩, rfl⟩
  filter_upwards [self_mem_nhdsWithin, mem_nhdsWithin_of_mem_nhds
    ((ultrafilter_isOpen_basic A).mem_nhds hy)] with q hq hq'
  obtain ⟨x, hx, he⟩ := ha _ hu A hc q hq hq'
  exact (show x = g q from Space.ext he) ▸ hx

/-- Every base of a splitting refinement has at least two to the continuum many sets. -/
theorem basis_lower (hs : Splits h) {B : Set (Set (Space h))} (hb : IsTopologicalBasis B) :
    κ ≤ #B := by
  classical
  by_contra! hlt
  let D (i : B × Set ℕ) := {u : Ultrafilter ℕ | i.2 ∈ u} \ Space.val '' i.1.val
  let F (i : B × Set ℕ) := if (D i).Countable then D i else ∅
  have hf (i) : #(F i) ≤ ℵ₀ := by
    apply le_aleph0_iff_set_countable.mpr
    dsimp only [F]
    split_ifs with hi
    · exact hi
    exact countable_empty
  have hc : #(⋃ i, F i) < κ := by
    refine (mk_iUnion_le F).trans_lt (mul_lt_of_lt aleph0_lt_kappa.le ?_
      ((ciSup_le' hf).trans_lt aleph0_lt_kappa))
    rw [mk_prod, lift_id, lift_id, mk_set, mk_nat, two_power_aleph0]
    exact mul_lt_of_lt aleph0_lt_kappa.le hlt (cantor 𝔠)
  obtain ⟨K, hk, hi, ha⟩ := compact_outside hc
  have hx : IsCompact ((Space.val : Space h → _) ⁻¹' K) := by
    refine compact_of_avoiding hb hk fun U hu A hn p hp hA ↦ ?_
    let i : B × Set ℕ := (⟨U, hu⟩, A)
    by_contra he
    apply ha hp
    refine mem_iUnion.mpr ⟨i, ?_⟩
    rw [show F i = D i from ite_eq_left (show (D i).Countable from hn)]
    exact ⟨hA, he⟩
  have hfin := ((anticompact hs).finite_of_isCompact _ hx).image Space.val
  exact hi (hfin.subset fun p hp ↦ ⟨⟨p⟩, hp, rfl⟩)

/-- A splitting refinement has weight strictly greater than the continuum. -/
theorem not_weightAtMostContinuum (hs : Splits h) : ¬WeightAtMostContinuum (Space h) := by
  rintro ⟨B, hb, hc⟩
  exact (cantor 𝔠).not_ge ((basis_lower hs hb).trans hc)

/-- Ordinary basic clopens and countable deletions suffice for an upper bound. -/
theorem basis_upper : ∃ B : Set (Set (Space h)), IsTopologicalBasis B ∧ #B ≤ κ := by
  let f (i : Set ℕ × (ℕ → Ultrafilter ℕ)) : Set (Space h) :=
    Space.val ⁻¹' ({u | i.1 ∈ u} \ range i.2)
  let B := {V : Set (Space h) | IsOpen V} ∩ range f
  refine ⟨B, isTopologicalBasis_of_isOpen_of_nhds (fun _ hv ↦ hv.1) ?_, ?_⟩
  · intro p U hp hu
    obtain ⟨O, ho, hx, S, hs, hn, ht⟩ := isOpen_iff.mp hu p hp
    obtain ⟨_, ⟨A, rfl⟩, hy, hi⟩ :=
      ultrafilterBasis_is_basis.mem_nhds_iff.mp (ho.mem_nhds hx)
    have := nontrivial (h := h)
    obtain ⟨q, hq⟩ := exists_ne p
    have hs' := hs.union (small_of_finite (finite_singleton q.val))
    obtain ⟨u, he⟩ := hs'.countable.exists_eq_range ⟨q.val, .inr rfl⟩
    refine ⟨_, ⟨isOpen_sdiff (ultrafilter_isOpen_basic A) hs', ⟨(A, u), ?_⟩⟩,
      ⟨hy, fun h ↦ h.elim hn fun e ↦ hq (Space.ext (Eq.symm e))⟩,
      fun _ h ↦ ht ⟨hi h.1, fun e ↦ h.2 (.inl e)⟩⟩
    rw [he]
  refine ((mk_le_mk_of_subset (show B ⊆ range f from inter_subset_right)).trans
    mk_range_le).trans ?_
  have hc : #(ℕ → Ultrafilter ℕ) = κ := by
    rw [mk_arrow, mk_nat, cardinal_ambient, lift_id, lift_id]
    change ((2 : Cardinal) ^ continuum) ^ ℵ₀ = (2 : Cardinal) ^ continuum
    rw [← power_mul, continuum_mul_aleph0]
  rw [mk_prod, lift_id, lift_id, hc, mk_set, mk_nat, two_power_aleph0]
  exact (mul_le_mul' (cantor 𝔠).le le_rfl).trans_eq (mul_eq_self aleph0_lt_kappa.le)

end TopologyByExample.LevelRefinement.Beta
