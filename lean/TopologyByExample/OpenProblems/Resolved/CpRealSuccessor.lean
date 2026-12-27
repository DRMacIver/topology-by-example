/-
Copyright (c) 2026 Evgenii Pavlov. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Evgenii Pavlov
-/
module

public import TopologyByExample.OpenProblems.TkachukCpOpenProblems
import TopologyByExample.OpenProblems.Resolved.CpRealCofinal
import TopologyByExample.OpenProblems.Resolved.CpRealJumps
import TopologyByExample.OpenProblems.Resolved.CpRealSupport
import TopologyByExample.Theorems.CpExtraDensity

/-!
# A function space with no dense realcompact subspace

We answer Tkachuk, *A Cₚ-Theory Problem Book*, volume 1, Open Problem 4.3.2
(TBE-OP-1456). Let X be the closed ordinal interval ending at the successor
of the continuum. At each earlier ordinal a, density gives a function
negative at a and positive at the top.

Fix b. For any one restriction through b and value at the top, the ordinals
a at which such functions are constant on [b,a] must be bounded. Otherwise
their countable coordinate restrictions realize a function with a discontinuity
at the top, impossible for a dense realcompact subspace. There are at most
continuum many codes at b, giving a common bound F(b).

At a closure point a of F of uncountable cofinality, any continuous real
function is constant on [b,a] for some b < a. This contradicts F(b) < a.

This file was written by Codex (OpenAI's GPT-6 model) working under the direction
of Evgenii Pavlov.
-/

open Set Topology Filter
open Cardinal hiding univ

namespace TopologyByExample.OpenProblems.Resolved.CpReal

open ClosedOrdinalCPlus

private theorem ambient {D : Set (CpSpace Space)} (hd : Dense D) :
    DenseRange (fun f : D ↦ f.val.val) := by
  have hi : IsInducing (Subtype.val : CpSpace Space → Space → ℝ) := ⟨rfl⟩
  have hc : DenseRange (Subtype.val : CpSpace Space → Space → ℝ) := by
    intro z
    refine closure_mono ?_ (PointwiseFunctionSpace.denseRange_toFun z)
    rintro _ ⟨f, rfl⟩
    exact ⟨⟨f.toFun, f.toContinuousMap.continuous⟩, rfl⟩
  exact hc.comp hd.denseRange_subtypeVal hi.continuous

private theorem realize {D : Set (CpSpace Space)} (hd : Dense D) (hr : RealcompactSpace D)
    (z : Space → ℝ) (hz : ∀ a : CPlus, ∃ f : D, f.val.val ⊤ = z ⊤ ∧
      ∀ x : CPlus, x ≤ a → f.val.val x = z x) : Continuous z := by
  let J (_ : Space) : Set ℝ := univ
  let p (v : ∀ x, J x) (x : Space) := (v x).val
  have hp : IsEmbedding p := IsEmbedding.piMap fun _ ↦ IsEmbedding.subtypeVal
  let i (f : D) (x : Space) : J x := ⟨f.val.val x, mem_univ _⟩
  have hi : IsInducing (Subtype.val : CpSpace Space → Space → ℝ) := ⟨rfl⟩
  have he : IsDenseInducing i := by
    refine ⟨hp.isInducing.of_comp_iff.mp (hi.comp IsInducing.subtypeVal), fun v ↦ ?_⟩
    rw [hp.isInducing.closure_eq_preimage_closure_image, ← range_comp]
    exact ambient hd (p v)
  obtain ⟨w, hw⟩ := interpolate he (fun x ↦ ⟨z x, mem_univ _⟩) fun S hS ↦ by
    obtain ⟨a, ha⟩ := CPlus.bddAbove_of_countable
      (hS.preimage (f := WithTop.some) WithTop.coe_injective)
    obtain ⟨f, ht, hf⟩ := hz a
    refine ⟨f, fun x hx ↦ Subtype.ext ?_⟩
    induction x using WithTop.recTopCoe with
    | top => exact ht
    | coe c => exact hf c (ha hx)
  have hw' : w.val.val = z := congrArg p hw
  exact hw' ▸ w.val.property

private theorem bound {D : Set (CpSpace Space)} (hd : Dense D) (hr : RealcompactSpace D)
    (b : CPlus) : ∃ t : CPlus, ∀ (a : CPlus) (f : D), b ≤ a →
      f.val.val a < 0 → 0 < f.val.val ⊤ →
      (∀ x : CPlus, b ≤ x → x ≤ a → f.val.val x = f.val.val a) → a ≤ t := by
  classical
  obtain ⟨I, hI, c, hc⟩ := prefixes b
  let S (p : I) := {a : CPlus | ∃ f : D, c f.val = p ∧ b ≤ a ∧
    f.val.val a < 0 ∧ 0 < f.val.val ⊤ ∧
    ∀ x : CPlus, b ≤ x → x ≤ a → f.val.val x = f.val.val a}
  have small (p : I) : BddAbove (S p) := by
    by_contra h
    have co := not_bddAbove_iff.mp h
    obtain ⟨a, ⟨f, hf, hb, hneg, hpos, hfa⟩, _⟩ := co b
    let z (x : Space) := if x = ⊤ then f.val.val ⊤ else f.val.val (min x (b : Space))
    have he (x : CPlus) : z x = f.val.val (min x b : CPlus) := by
      simp only [z, WithTop.coe_ne_top, ite_false, WithTop.coe_min]
    have hz : Continuous z := by
      refine realize hd hr z fun t ↦ ?_
      obtain ⟨a', ⟨g, hg, hb', _, _, hga⟩, ha'⟩ := co t
      obtain ⟨htop, hbefore⟩ := hc g.val f.val (hg.trans hf.symm)
      refine ⟨g, by simpa only [z, ite_true] using htop, fun x hx ↦ ?_⟩
      rw [he]
      rcases le_total x b with hxb | hbx
      · rw [min_eq_left hxb]; exact hbefore x hxb
      rw [min_eq_right hbx]
      exact (hga x hbx (hx.trans ha'.le)).trans
        ((hga b le_rfl hb').symm.trans (hbefore b le_rfl))
    have ht : 0 < z ⊤ := by simpa only [z, ite_true] using hpos
    have ev : ∀ᶠ x : CPlus in atTop, 0 < z x :=
      ((hz.tendsto ⊤).comp WithTop.tendsto_coe_atTop).eventually (Ioi_mem_nhds ht)
    obtain ⟨x, hx, hx'⟩ := (ev.and (eventually_ge_atTop b)).exists
    rw [he, min_eq_right hx', hfa b le_rfl hb] at hx
    exact hneg.not_ge hx.le
  choose u hu using small
  obtain ⟨t, ht⟩ := CPlus.bddAbove_of_card_le_continuum
    (mk_range_le (f := u) |>.trans hI)
  refine ⟨t, fun a f hb hn hp h ↦ ?_⟩
  exact (hu (c f.val) (show a ∈ S _ from ⟨f, rfl, hb, hn, hp, h⟩)).trans
    (ht (mem_range_self _))

/-- The closed ordinal interval [0,𝔠⁺] gives a negative answer in ZFC. -/
public theorem op1456 : ¬ TkachukCpOpenProblems.CpHasDenseRealcompactSubspace := by
  intro h
  obtain ⟨D, hd, hr⟩ := h Space inferInstance
  choose F hF using bound hd hr
  obtain ⟨a, ha, hco⟩ := clubpoint F
  let U := {z : Space → ℝ | z a < 0 ∧ 0 < z ⊤}
  have ho : IsOpen U := (isOpen_lt (continuous_apply _) continuous_const).inter
    (isOpen_lt continuous_const (continuous_apply _))
  have hn : U.Nonempty := by
    refine ⟨fun x ↦ if x = ⊤ then 1 else -1, ?_⟩
    simp only [U, mem_ofPred_eq, WithTop.coe_ne_top, ite_false, ite_true,
      neg_lt_zero, zero_lt_one, and_self]
  obtain ⟨f, hf⟩ := (ambient hd).exists_mem_open ho hn
  obtain ⟨b, hb, he⟩ := constant_interval a hco f.val
  exact (ha b hb).not_ge (hF b a f hb.le hf.1 hf.2 he)

end TopologyByExample.OpenProblems.Resolved.CpReal
