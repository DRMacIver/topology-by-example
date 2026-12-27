/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.EverySubsetGDelta
public import TopologyByExample.Theorems.SmallDiagonalTests
public import Mathlib.SetTheory.Cardinal.Continuum

/-!
# Diagonals in Q-spaces

Equality of arbitrary real codes is a Gδ relation in a Q-space. We need
injective codes only on the endpoints of ℵ₁ pairs to obtain a small diagonal.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public section

open Set Function
open Cardinal hiding univ

namespace TopologyByExample.EverySubsetGDelta

variable {X : Type*} [TopologicalSpace X]

private theorem codes {Y : Type*} (hc : #Y ≤ 𝔠) : Nonempty (Y ↪ Set ℕ) :=
  lift_mk_le'.mp (by simpa only [lift_uzero, mk_set, mk_nat, two_power_aleph0,
    lift_continuum] using hc)

/-- Equality of arbitrary codes is a Gδ relation in a Q-space. -/
theorem codedEquality (h : EverySubsetGDelta X) (f : X → Set ℕ) :
    IsGδ {p : X × X | f p.1 = f p.2} := by
  let A (n : ℕ) := {x | n ∈ f x}
  let sq (s : Set X) := Prod.fst ⁻¹' s ∩ Prod.snd ⁻¹' s
  have he : {p : X × X | f p.1 = f p.2} = ⋂ n, sq (A n) ∪ sq (A n)ᶜ := by
    ext p
    simp only [A, sq, mem_ofPred_eq, mem_iInter, mem_union, mem_inter_iff, mem_preimage,
      mem_compl_iff]
    rw [Set.ext_iff]
    exact forall_congr' fun n ↦ by tauto
  have hs (s : Set X) : IsGδ (sq s) :=
    ((h s).preimage continuous_fst).inter ((h s).preimage continuous_snd)
  rw [he]
  exact IsGδ.iInter fun n ↦ (hs (A n)).union (hs (A n)ᶜ)

/-- A Q-space of cardinality at most the continuum has a Gδ diagonal. -/
theorem gdeltaDiagonal (h : EverySubsetGDelta X) (hc : #X ≤ 𝔠) : IsGδ (diagonal X) := by
  obtain ⟨f⟩ := codes hc
  simpa only [f.injective.eq_iff, diagonal] using h.codedEquality f

/-- On the endpoints of ℵ₁ pairs, real codes suffice to separate all the pairs. -/
theorem smallDiagonal (h : EverySubsetGDelta X) : SmallDiagonal X := by
  refine SmallDiagonal.iff_on.mpr fun S hs hu ↦ ?_
  have hle := aleph_one_le_iff.mpr (lt_of_not_ge (mt le_aleph0_iff_set_countable.mp hu))
  obtain ⟨R, hr, hcard⟩ := le_mk_iff_exists_subset.mp hle
  let E := Prod.fst '' R ∪ Prod.snd '' R
  have hR : #R ≤ 𝔠 := hcard.trans_le aleph_one_le_continuum
  have hE : #E ≤ 𝔠 := (mk_union_le _ _).trans (add_le_of_le aleph0_le_continuum
    (mk_image_le.trans hR) (mk_image_le.trans hR))
  obtain ⟨g⟩ := codes hE
  let f := Function.extend (Subtype.val : E → X) g (fun _ ↦ ∅)
  have hf (x : E) : f x.val = g x := Subtype.val_injective.extend_apply _ _ x
  let D := {p : X × X | f p.1 = f p.2}
  have hD : SmallDiagonal.On Dᶜ := by
    have hd : diagonal X ⊆ D := fun p hp ↦ congrArg f hp
    obtain ⟨U, ho, hc, he⟩ := h.codedEquality f
    change D = ⋂₀ U at he
    rw [he, compl_sInter, sUnion_image]
    exact SmallDiagonal.On.biUnion hc fun V hv ↦ SmallDiagonal.On.of_closed
      (ho V hv).isClosed_compl (compl_subset_compl.mpr (hd.trans (he ▸ sInter_subset_of_mem hv)))
  have ho : R ⊆ Dᶜ := by
    intro p hp he
    let x : E := ⟨p.1, Or.inl ⟨p, hp, rfl⟩⟩
    let y : E := ⟨p.2, Or.inr ⟨p, hp, rfl⟩⟩
    exact hs (hr hp) (congrArg Subtype.val (g.injective ((hf x).symm.trans (he.trans (hf y)))))
  obtain ⟨T, ht, hT⟩ := hD R ho (fun hc ↦ aleph0_lt_aleph_one.not_ge
    (hcard.symm.trans_le hc.le_aleph0))
  exact ⟨T, ht.trans hr, hT⟩

end TopologyByExample.EverySubsetGDelta
