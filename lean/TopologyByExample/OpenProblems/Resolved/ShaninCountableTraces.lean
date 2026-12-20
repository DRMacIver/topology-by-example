/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.OpenProblems.Opit1SetTheoretic
public import TopologyByExample.OpenProblems.QagtPartQ2
import TopologyByExample.Theorems.OrdinalCardinalities
import TopologyByExample.Cardinals.Inequalities

/-!
# The Shanin condition in first-countable Hausdorff spaces under CH

Caliber ℵ₁ gives countable cellularity. The Hajnal–Juhász inequality then
allows the countable initial segment construction of TBE-OP-1706 on the whole
space. If no segment were dense, the complements of their closures would
contradict the same caliber condition.

This file was written by Codex (OpenAI's AI model) working under the direction of Deklan Webster.
-/

open Set Cardinal TopologicalSpace

namespace TopologyByExample.OpenProblems.Resolved.ShaninCountableTraces

private theorem separable (ch : (𝔠 : Cardinal.{0}) = ℵ₁) {X : Type}
    [TopologicalSpace X] [T2Space X] [hf : FirstCountableTopology X]
    (hc : HasCaliber X OmegaOne) : SeparableSpace X := by
  have hω := OrdinalCardinalities.omegaOne
  have ccc : Cardinals.cellularity X ≤ ℵ₀ := by
    refine (Cardinals.cellularity_le_iff le_rfl).mpr ?_
    intro U ho hd
    by_contra! hlt
    obtain ⟨e⟩ := show #OmegaOne ≤ #U from hω.le.trans (aleph_one_le_iff.mpr hlt)
    obtain ⟨S,hs,x,hx⟩ := hc (fun i => (e i).val) (fun i => ho _ (e i).property)
    have hsub : S.Subsingleton := by
      intro i hi j hj
      by_contra hn
      exact Set.disjoint_left.mp
        (hd (e i).property (e j).property (Subtype.val_injective.ne (e.injective.ne hn)))
        (mem_iInter₂.mp hx i hi) (mem_iInter₂.mp hx j hj)
    exact aleph0_lt_aleph_one.not_ge
      ((hs.trans hω).symm.le.trans (le_aleph0_iff_set_countable.mpr hsub.countable))
  have hu : #X ≤ 𝔠 := (Cardinals.mk_le_card X).trans
    (Cardinals.card_le_continuum_of_cellularity_le_aleph0_of_character_le_aleph0 ccc
      (Cardinals.character_eq_aleph0_iff.mpr hf).le)
  obtain ⟨e⟩ := (hu.trans_eq (ch.trans hω.symm))
  let B (i : OmegaOne) := e ⁻¹' Iic i
  by_contra hn
  have ne (i) : (closure (B i))ᶜ.Nonempty := by
    by_contra! he
    apply hn
    refine ⟨B i, (OmegaOne.countable_Iic i).preimage e.injective, fun x => ?_⟩
    exact by_contra fun hx => Set.notMem_empty x (he ▸ (show x ∈ (closure (B i))ᶜ from hx))
  obtain ⟨S,hs,x,hx⟩ := hc (fun i => (closure (B i))ᶜ)
    (fun i => ⟨isClosed_closure.isOpen_compl, ne i⟩)
  have hsub : S ⊆ Iio (e x) := by
    intro i hi
    change i < e x
    exact lt_of_not_ge fun he => mem_iInter₂.mp hx i hi (subset_closure (show x ∈ B i from he))
  exact aleph0_lt_aleph_one.not_ge ((hs.trans hω).symm.le.trans
    (le_aleph0_iff_set_countable.mpr ((OmegaOne.countable_Iio _).mono hsub)))

/-- CH gives a positive answer to TBE-OP-1262. -/
public theorem op1262 (ch : (𝔠 : Cardinal.{0}) = ℵ₁) :
    Opit1SetTheoretic.TallFirstCountableShaninSeparable := by
  intro X t hX hf h
  have hω := OrdinalCardinalities.omegaOne
  exact separable ch (h OmegaOne (hω.symm ▸ aleph0_lt_aleph_one)
    (by rw [hω, isRegular_aleph_one.cof_ord]))

/-- For TBE-OP-2986 the external networks at singletons give first countability,
and the one at a countable dense set is a base. -/
public theorem op2986 (ch : (𝔠 : Cardinal.{0}) = ℵ₁) :
    QagtPartQ2.TkachukStronglyMonotonicallyOmegaMonolithicCaliberAlephOneSecondCountable := by
  rintro X t ht ⟨O, ho, _, _⟩ hc
  have hf : FirstCountableTopology X := by
    apply Cardinals.character_eq_aleph0_iff.mp
    refine le_antisymm ((Cardinals.character_le_iff le_rfl).mpr ?_)
      (Cardinals.aleph0_le_character _)
    intro x
    obtain ⟨hcnt, hopen, hnet⟩ := ho {x} (countable_singleton x)
    refine ⟨{b ∈ O {x} | x ∈ b}, fun b hb => ⟨hopen b hb.1, hb.2⟩, ?_,
      le_aleph0_iff_set_countable.mpr (hcnt.mono fun _ h => h.1)⟩
    intro U hu hx
    obtain ⟨b, hb, hx', hsub⟩ := hnet x (subset_closure (mem_singleton x)) U hu hx
    exact ⟨b, ⟨hb, hx'⟩, hsub⟩
  have heq : OrdinalCombinatorics.OmegaOne = OmegaOne := by
    unfold OrdinalCombinatorics.OmegaOne RudinDowker.Index OmegaOne
    norm_num
  rw [heq] at hc
  obtain ⟨D, hd, he⟩ := (separable (X := X) ch hc).exists_countable_dense
  obtain ⟨hcnt, hopen, hnet⟩ := ho D hd
  exact (isTopologicalBasis_of_isOpen_of_nhds hopen
    (fun x U hx hU => hnet x (he x) U hU hx)).secondCountableTopology hcnt

end TopologyByExample.OpenProblems.Resolved.ShaninCountableTraces
