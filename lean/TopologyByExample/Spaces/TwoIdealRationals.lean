/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.MaximalIdealRationals
public import TopologyByExample.Theorems.OmegaResolvable

/-!
# Two disjoint dense sets but no three on a refinement of the rationals

Intersect two maximal codense ideals, each containing the complement
of a prescribed dense set. A set outside either ideal must occupy an
ordinary open set up to a member of that ideal. Thus three disjoint
dense sets would leave the last of them small in both ideals on a
common open set.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

@[expose] public noncomputable section

open Set Topology TopologicalSpace

namespace TopologyByExample.TwoIdealRationals

open LocalRefinement
open IdealRefinement (union_mem mem_mono)

/-- A maximal codense ideal concentrating on the indicated dense set. -/
def M (n : ℕ) : Order.Ideal (Set ℚ) :=
  (exists_isMaxCodense_compl_mem (MaximalIdealRationals.dense n)).choose

private theorem maximal (n : ℕ) : IsMaxCodense (M n) :=
  (exists_isMaxCodense_compl_mem (MaximalIdealRationals.dense n)).choose_spec.1

private theorem compl_mem (n : ℕ) : (MaximalIdealRationals.D n)ᶜ ∈ M n :=
  (exists_isMaxCodense_compl_mem (MaximalIdealRationals.dense n)).choose_spec.2

/-- The rationals refined by the intersection of the two chosen ideals. -/
abbrev Space := LocalRefinement fun _ : ℚ ↦ M 0 ⊓ M 1

private def e : Space ≃ ℚ := toBase

/-- The refinement is countable. -/
theorem countable : Countable Space := e.injective.countable

/-- The usual topology is coarser. -/
theorem submetrizable : SubmetrizableSpace Space := LocalRefinement.submetrizable

private theorem still_dense (n : ℕ) (h : M 0 ⊓ M 1 ≤ M n) :
    Dense (e ⁻¹' MaximalIdealRationals.D n) := by
  refine dense_iff_inter_open.mpr ?_
  rintro W hw ⟨x, hx⟩
  obtain ⟨U, hu, hxu, A, ha, hs⟩ := hw _ hx
  obtain ⟨z, hz, hm⟩ := (maximal n).codense _ (union_mem (h ha) (compl_mem n))
    U hu ⟨_, hxu⟩
  exact ⟨e.symm z, hs ⟨hz, fun h ↦ hm (.inl h)⟩, by_contra fun h ↦ hm (.inr h)⟩

/-- The two prescribed dense sets remain dense after refinement. -/
theorem resolvable : ResolvableSpace Space :=
  ⟨_, _, still_dense 0 inf_le_left, still_dense 1 inf_le_right,
    (MaximalIdealRationals.denseSets.choose_spec.2 zero_ne_one).preimage e⟩

private theorem positive {A : Set Space} (ha : Dense A) {U : Set ℚ}
    (hu : IsOpen U) (hn : U.Nonempty) : U ∩ e.symm ⁻¹' A ∉ M 0 ⊓ M 1 := by
  intro hm
  let E := U ∩ e.symm ⁻¹' A
  have ho : IsOpen (e ⁻¹' (U \ E)) :=
    LocalRefinement.isOpen_iff.mpr fun _ hz ↦ ⟨U, hu, hz.1, E, hm, fun _ h ↦ h⟩
  obtain ⟨x, hx⟩ := (maximal 0).codense _ (Order.Ideal.mem_inf.mp hm).1 U hu hn
  obtain ⟨z, hz, hza⟩ := ha.inter_open_nonempty _ ho ⟨e.symm x, hx⟩
  exact hz.2 ⟨hz.1, hza⟩

private theorem conflict {A B C : Set Space} (hb : Dense B) (hc : Dense C)
    (hab : Disjoint A B) (hac : Disjoint A C) (hbc : Disjoint B C)
    {I J : Order.Ideal (Set ℚ)} (hi : IsMaxCodense I) (hj : IsMaxCodense J)
    (he : I ⊓ J = M 0 ⊓ M 1) (ha : e.symm ⁻¹' A ∉ I) : False := by
  obtain ⟨E, hE, U, hu, hn, hs⟩ := (hi.mem_or _).resolve_left ha
  have hbi : U ∩ e.symm ⁻¹' B ∈ I :=
    mem_mono hE fun _ hx ↦ (hs hx.1).resolve_right fun h ↦ disjoint_left.mp hab h hx.2
  have hbj : U ∩ e.symm ⁻¹' B ∉ J := fun h ↦
    positive hb hu hn (he ▸ Order.Ideal.mem_inf.mpr ⟨hbi, h⟩)
  obtain ⟨F, hF, V, hv, hvn, ht⟩ := (hj.mem_or _).resolve_left hbj
  obtain ⟨z, hz, hzf⟩ := hj.codense _ hF V hv hvn
  apply positive hc (hu.inter hv) ⟨z, ((ht hz).resolve_left hzf).1, hz⟩
  rw [← he]
  exact Order.Ideal.mem_inf.mpr
    ⟨mem_mono hE fun _ hx ↦ (hs hx.1.1).resolve_right fun h ↦ disjoint_left.mp hac h hx.2,
      mem_mono hF fun _ hx ↦ (ht hx.1.2).resolve_right fun h ↦ disjoint_left.mp hbc h.2 hx.2⟩

/-- Even three pairwise disjoint dense sets are impossible. -/
theorem not_three {A B C : Set Space} (ha : Dense A) (hb : Dense B) (hc : Dense C)
    (hab : Disjoint A B) (hac : Disjoint A C) (hbc : Disjoint B C) : False := by
  have hs := positive ha isOpen_univ univ_nonempty
  rw [univ_inter, Order.Ideal.mem_inf] at hs
  by_cases h : e.symm ⁻¹' A ∈ M 0
  · exact conflict hb hc hab hac hbc (maximal 1) (maximal 0) (inf_comm _ _)
      fun h' ↦ hs ⟨h, h'⟩
  exact conflict hb hc hab hac hbc (maximal 0) (maximal 1) rfl h

/-- The topology fails countable resolvability. -/
theorem not_omega : ¬OmegaResolvableSpace Space := by
  rintro ⟨D, hd, hp⟩
  exact not_three (hd 0) (hd 1) (hd 2) (hp (by decide)) (hp (by decide)) (hp (by decide))

end TopologyByExample.TwoIdealRationals
