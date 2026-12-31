/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.RandomAutomorphisms.Exchange
import TopologyByExample.Forcing.RandomAutomorphisms.Counting
import TopologyByExample.Forcing.ColumnModels.RandomDensity
import all TopologyByExample.Forcing.RandomSouslin.RandomMeasure
import all TopologyByExample.Forcing.RandomSouslin.Random

/-!
# From rigidity over the ground model to induced automorphisms

A condition describing a noninduced automorphism gives a positive set of generic points.
Resampling the tail of the independent block leaves most points of that set in the set
with high probability. At one such point the estimates hold simultaneously for all
reals of its extension. Finite character analysis then gives the inducing relation.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.RandomAutomorphisms

open Forcing Forcing.TransitiveModel

open Forcing.FilterMiller Forcing.RandomColumns MeasureTheory Filter Set

private theorem ae_denseAt {a : ℕ → ZFSet.{u}} (ha : a.Injective)
    {X : Set (ZFSet.{u} → Bool)} (hX : MeasurableSet X) :
    ∀ᵐ x ∂coinMeasure, x ∈ X → ∃ k, DenseAt X (fun i ↦ a (k + i)) x := by
  let G := fun k ↦ (range fun i ↦ a (k + i))ᶜ
  have hm : Monotone G := by
    intro i j hij
    refine compl_subset_compl.mpr ?_
    rintro _ ⟨m, rfl⟩
    exact ⟨j - i + m, congrArg a (by omega)⟩
  have hu (ξ) : ∃ k, ξ ∈ G k := by
    by_cases h : ξ ∈ range a
    · obtain ⟨m, rfl⟩ := h
      refine ⟨m + 1, ?_⟩
      rintro ⟨i, hi⟩
      have := ha hi
      omega
    · exact ⟨0, fun ⟨i, hi⟩ ↦ h ⟨_, hi⟩⟩
  have hd := RandomDensity.ae_eventually_lt (ν := fun _ ↦ fairCoin) hm hu hX
    (show (99 : ℝ) / 100 < 1 by norm_num)
  filter_upwards [hd] with x hx h
  obtain ⟨k, hk⟩ := (hx h).exists
  have he (w) : RandomDensity.merge (G k) x w = merge (range fun i ↦ a (k + i)) (x, w) := by
    funext ξ
    by_cases hξ : ξ ∈ range fun i ↦ a (k + i)
    · rw [RandomDensity.merge_of_notMem (show ξ ∉ G k by exact not_not.mpr hξ), merge_of_mem hξ]
    · rw [RandomDensity.merge_of_mem (show ξ ∈ G k from hξ), merge_of_notMem hξ]
  refine ⟨k, ?_⟩
  simp only [he] at hk
  exact hk

variable {M : CTM.{u}} {κ μ S τ c : ZFSet.{u}} {hκ : κ ∈ M.carrier} {hω : ZFSet.omega ⊆ κ}
  {a e : ℕ → ZFSet.{u}} {X : Set (ZFSet.{u} → Bool)}

private theorem OnCone.impossible (h : OnCone hκ hω X S τ c e a) (hf : FreshBlocks M.carrier κ S)
    (he : Coord M.carrier κ e) (hcM : c ∈ M.carrier) (hc : IsLevelCode c)
    (hX : MeasurableSet X) (hpos : coinMeasure X ≠ 0)
    {t : ℕ → ZFSet.{u}} (ht : Coord M.carrier κ t)
    (hXt : ∀ x y : ZFSet.{u} → Bool, (∀ i, x (t i) = y (t i)) → (x ∈ X ↔ y ∈ X)) : False := by
  have : Countable M.carrier := M.countable.to_subtype
  have hevery : ∀ᵐ x ∂coinMeasure, ∀ k, ∀ d ∈ {d | Coord M.carrier κ d}, ∀ b ∈ M.carrier,
      IsLevelCode b → Gen hκ hω x → x ∈ X → DenseAt X (fun i ↦ a (k + i)) x →
        Estimate c e (fun i ↦ a (k + i)) x (valueAt b d x)
          (mapOf (val (pointFilter M hκ hω x) τ) (pad k (valueAt b d x))) := by
    refine ae_all_iff.mpr fun k ↦ (ae_ball_iff Coord.countable).mpr fun d hd ↦
      (ae_ball_iff M.countable).mpr fun b hb ↦ ?_
    by_cases hl : IsLevelCode b
    · exact (h.ae_estimate k hf he hc hX ht hXt hd hb hl).mono fun _ h _ ↦ h
    · exact .of_forall fun _ h ↦ (hl h).elim
  obtain ⟨x, hxX, hx, hxd, hall⟩ := ((frequently_ae_mem_iff.mpr hpos).and_eventually
    ((ae_isGeneric M hκ hω).and ((ae_denseAt h.coord.injective hX).and hevery))).exists
  obtain ⟨k, hk⟩ := hxd hxX
  have hF := h.lift _ hx hxX
  obtain ⟨G, hG, hGs, hg⟩ := exists_inducesMap_of_change (subset_model hκ hω hx) hκ
    (h.coord.tail hκ k) he (real_tosses hκ hω hx he) hcM hc k hF.func hF.modLift
    (fun C hC ↦ by
      obtain ⟨d, hd, b, hb, hl, rfl⟩ := exists_eq_value hκ hω hx hC
      exact hall k d hd b hb hl hx hxX hk)
  exact hF.fails G hG hGs hg

/-- Adding more random reals than the old continuum, if the extension is rigid over
the old model then all automorphisms are induced. -/
theorem RandomRigid.automorphismsInducedIn (hr : RandomRigid hκ hω)
    (hκc : IsCardinalIn M.carrier κ) (hμ : μ ∈ M.carrier)
    (hc : IsCardinalIn M.carrier μ) (hw : ZFSet.omega ⊆ μ) (hlt : μ ∈ κ)
    (hs : HasInjectionIn M.carrier (powersetIn M.carrier ZFSet.omega) μ)
    {G : Set ZFSet.{u}} (hG : IsGeneric (randomPoset M.carrier κ hκ hω) G) :
    AutomorphismsInducedIn (M.extend _ hG).carrier := by
  by_contra h
  obtain ⟨p, hp, S, hsS, τ, c, hcM, hcl, e, he, a, hcone⟩ :=
    exists_onCone hr hκc hμ hc hw hlt hs hG h
  have hf := hsS.freshBlocks hκ hκc hμ hc hw hlt
  let m := randomMeasureRep hκ hω
  have hpP := hG.subset hp
  have hpos : coinMeasure (randomSet p) ≠ 0 := fun h ↦
    (m.pos p hpP).ne' ((measureReal_eq_zero_iff (measure_ne_top _ _)).mpr h)
  obtain ⟨t, ht, T, -, rfl, hi, -⟩ := (mem_randomPoset_P hκ hω).mp hpP
  refine hcone.impossible hf he hcM hcl (m.meas _ hpP) hpos
    (t := place t) ⟨t, trans (funsIn_mem omega_mem hκ) ht, hi, fun _ ↦ rfl⟩ fun x y hxy ↦ ?_
  rw [randomSet_pair]
  simp only [branches, mem_ofPred_eq, hxy]

end TopologyByExample.RandomAutomorphisms
