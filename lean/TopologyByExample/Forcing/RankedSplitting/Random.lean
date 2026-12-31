/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Preservation.CCC
public import TopologyByExample.Forcing.Random.Poset
public import TopologyByExample.Forcing.RankedSplitting.Internal
import TopologyByExample.Crosswalk.AssertDecl
import TopologyByExample.Forcing.Boolean.Measure
import TopologyByExample.Forcing.Random.ChainCondition
import TopologyByExample.Forcing.RandomSouslin.Random
import TopologyByExample.Forcing.RankedSplitting.Coloring
import TopologyByExample.Forcing.RankedSplitting.Digits
import TopologyByExample.Forcing.RankedSplitting.Overlap
import TopologyByExample.Forcing.RankedSplitting.Positions
import TopologyByExample.Forcing.SplittingCompacta.Random

/-!
# Ranked splitting from `ℵ₁` random reals

View the generic filter as the set of conditions containing a point in the product space.
For almost every point, almost every substitution of any one row again gives a generic
point, and every condition in the filter gives a positive measure set of possible rows.
These facts apply to all the rows and conditions simultaneously since the ground model
is countable externally.

At such a point the splitting family with supports also satisfies the coloring clause.
Varying row `i` does not affect the codes supported off `i`, and any pair of the witnessing
conditions determines all sufficiently late bits at the levels of its first differences.
The truth lemma then gives ranked splitting in every extension.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

public noncomputable section

universe u

namespace TopologyByExample.Forcing.SplittingCompacta.Ranked

open TransitiveModel

open RandomColumns RandomAutomorphisms MeasureTheory

variable {M : CTM.{u}} {κ π : ZFSet.{u}}

/-- Properties of a point used in the coloring argument. -/
private def Good (M : CTM.{u}) {κ : ZFSet.{u}} (hκ : κ ∈ M.carrier)
    (hω : ZFSet.omega ⊆ κ) (π : ZFSet.{u}) (x : ZFSet.{u} → Bool) : Prop :=
  ∀ i ∈ κ, let b := positions κ π i
    (∀ᵐ z ∂coinMeasure, IsGeneric (randomPoset M.carrier κ hκ hω)
      (pointFilter M hκ hω (merge (ran b) (x, z)))) ∧
    ∀ p ∈ pointFilter M hκ hω x, 0 < coinMeasure.real {z | merge (ran b) (x, z) ∈ randomSet p}

private theorem ae_good (hκ : κ ∈ M.carrier) (hω : ZFSet.omega ⊆ κ) (π : ZFSet.{u}) :
    ∀ᵐ x ∂coinMeasure, Good M hκ hω π x := by
  let P := randomPoset M.carrier κ hκ hω
  have hc : {i | i ∈ κ}.Countable := M.countable.mono fun _ h ↦ trans hκ h
  have hc' : {p | p ∈ P.P}.Countable := M.countable.mono fun _ h ↦ trans P.P_mem h
  refine (ae_ball_iff hc).mpr fun i _ ↦ ?_
  let b := positions κ π i
  have hg : ∀ᵐ x ∂coinMeasure, ∀ᵐ z ∂coinMeasure,
      IsGeneric P (pointFilter M hκ hω (merge (ran b) (x, z))) :=
    Measure.ae_ae_of_ae_prod ((measurePreserving_merge (ran b)).quasiMeasurePreserving.ae
      (RandomColumns.ae_isGeneric M hκ hω))
  have hp : ∀ᵐ x ∂coinMeasure, ∀ p ∈ {p | p ∈ P.P}, x ∈ randomSet p →
      0 < coinMeasure.real {z | merge (ran b) (x, z) ∈ randomSet p} :=
    (ae_ball_iff hc').mpr fun p hp ↦
      ae_positive_section _ ((randomMeasureRep hκ hω).meas p hp)
  filter_upwards [hg, hp] with x hx hx' using ⟨hx, fun p h ↦ hx' p h.1 h.2⟩

local notation "ω₁" => aleph1In M.carrier
local notation "ℙ" => randomPoset M.carrier ω₁ aleph1In_mem omega_subset_aleph1In

private theorem statement_of_good (hπ : π ∈ M.carrier)
    (hπi : IsInjection (ZFSet.prod ω₁ ZFSet.omega) ω₁ π)
    (hπω : ∀ z ξ, ZFSet.pair z ξ ∈ π → ξ ∉ ZFSet.omega) {x : ZFSet.{u} → Bool}
    (hx : IsGeneric ℙ (pointFilter M aleph1In_mem omega_subset_aleph1In x))
    (hgood : Good M aleph1In_mem omega_subset_aleph1In π x) :
    Statement (M.extend ℙ hx).carrier ω₁ ZFSet.omega := by
  have ho : ω₁ ∈ M.carrier := aleph1In_mem
  have hw : ZFSet.omega ⊆ ω₁ := omega_subset_aleph1In
  let G := pointFilter M ho hw x
  let V := (M.extend ℙ hx).carrier
  obtain ⟨s, r, H, hr, hsa, hrm, N, hN, hsup, hNm⟩ :=
    randomPoset_family M ho hw hπ hπi hπω hx
  let D := ZFSet.sUnion (ZFSet.sUnion N)
  have hD : D ∈ V := sUnion_mem (sUnion_mem hN)
  rw [H.aleph] at hsup
  refine ⟨r, hr, N, hN, D, hD, hsup, fun _ _ _ _ h ↦
    ⟨fst_mem_sUnion_sUnion h, snd_mem_sUnion_sUnion h⟩, ?_⟩
  intro i hi j hj a ha m hm v hv A hA B hB hAo hBo hh
  obtain ⟨R, hR, hRn, hval⟩ := exists_coinName ho hw hπ hπi
  have hh' : Homogeneous ZFSet.omega ω₁ D (val G R) i j a m v A B := by
    intro t ht u hu n hn htu hmn
    exact (hval x hx i hi n hn).trans
      (((hrm i hi n hn).trans (digit_iff hπ hπi hi hn hx)).symm.trans
        (hh t ht u hu n hn htu hmn))
  have hnames {X} := localName_of_off hx hi H.s_mem H.s_func
    (N := N) (D := D) (A := X) (fun C E h ↦ ((hNm C E).mp h).2.2)
  have hQ := offConditions_mem (ℙ).P_mem H.s_mem (trans ho hi)
  obtain ⟨f, hf, -, hfg, hbits⟩ := exists_conditions hx ho hi hj ha hm hv (prod_mem ho ho)
    hQ ZFSet.sep_subset hR hRn hA hB hD hAo.1 hBo.1 (hnames hAo) (hnames hBo) hh'
  obtain ⟨hg, hp⟩ := hgood i hi
  let b := positions ω₁ π i
  have hb := positions_inj hπi hi
  refine exists_bounds hx (positions_mem ho hπ hi) hb hp hm hf hfg (v := v) ?_
  intro t ht u hu n hn htu hmn
  filter_upwards [hg] with z hz htz huz
  let y := merge (ran b) (x, z)
  have he := (hval y hz i hi n hn).symm.trans
    (hbits _ ht _ hu _ hn htu hmn _ hz ⟨(hfg _ ht).1, htz⟩ ⟨(hfg _ hu).1, huz⟩
      (filter_agree ho hw hi hsa x z))
  have hn' : apply b n ∈ ran b := mem_ran.mpr ⟨_, pair_apply_mem_of_isFunc hb.1 hn⟩
  rw [← apply_positions hπi hi hn] at he
  have heq : z (apply b n) = y (apply b n) :=
    (merge_of_mem (p := (x, z)) (A := ran b) hn').symm
  rwa [heq]

end TopologyByExample.Forcing.SplittingCompacta.Ranked

namespace TopologyByExample.Forcing

open TransitiveModel SplittingCompacta SplittingCompacta.Ranked

/-- Adding `ℵ₁` random reals gives ranked splitting. -/
theorem randomAleph1_rankedSplittingIn (M : CTM.{u}) {G : Set ZFSet.{u}}
    (hG : IsGeneric (randomPoset M.carrier (aleph1In M.carrier) aleph1In_mem
      omega_subset_aleph1In) G) : RankedSplittingIn (M.extend _ hG).carrier := by
  have ho : aleph1In M.carrier ∈ M.carrier := aleph1In_mem
  have hw : ZFSet.omega ⊆ aleph1In M.carrier := omega_subset_aleph1In
  obtain ⟨π, hπ, hπi, hπω⟩ := exists_digits_of_aleph1 ho isCardinalIn_aleph1In (fun _ h ↦ h)
  let σ : ℕ → ZFSet.{u} := fun | 0 => aleph1In M.carrier | _ => ZFSet.omega
  have hσ : ∀ n, σ n ∈ M.carrier := by
    rintro (_ | _)
    · exact ho
    · exact omega_mem
  unfold RankedSplittingIn
  rw [ccc_aleph1In_eq M _ (randomPoset_hasCCC ho hw) hG]
  refine ((randomMeasureRep ho hw).pureFormula_iff_ae
    (Statement.pureFormula.reindex Nat.succ) hσ).mpr ?_ _ hG
  filter_upwards [ae_good ho hw π] with x hx hG' using statement_of_good hπ hπi hπω hG' hx

assert_standard_axioms randomAleph1_rankedSplittingIn

end TopologyByExample.Forcing
