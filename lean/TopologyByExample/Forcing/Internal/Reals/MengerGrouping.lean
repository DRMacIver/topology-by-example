/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Internal.Reals.MengerIntervals
public import TopologyByExample.Forcing.Principles.Miller
public import TopologyByExample.Forcing.Cardinals.SmallSets
import TopologyByExample.Forcing.FormulaMeta.InModel
import TopologyByExample.Forcing.Definability.Choice
import TopologyByExample.Forcing.Model.FunctionValues
import TopologyByExample.Forcing.PartitionForcing.Definability
import TopologyByExample.Forcing.Principles.Sentences

/-!
# Applying the Miller grouping principle to cylinder covers

For each infinite set `b` consider the sets with arbitrarily late gaps containing a member
of `b` and long enough to bound finitely many rows. The Menger property gives the interval
condition for this family. Grouping then yields one infinite set almost contained in a
member of each of at most ℵ₁ such families.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public section

universe u

namespace TopologyByExample.Forcing.Internal.Menger

open TransitiveModel Cylinders

/-- For every point, `a` has arbitrarily late gaps witnessing `Span`. -/
@[expose] def Gaps (b X U a : ZFSet.{u}) : Prop :=
  ∀ x ∈ X, ∀ k ∈ ZFSet.omega, ∃ n ∈ ZFSet.omega, k ⊆ n ∧ ∃ l ∈ ZFSet.omega,
    Span b U x n l ∧ ∀ i ∈ a, n ⊆ i → ¬ i ⊆ l

variable {M : Set ZFSet.{u}} [TransitiveModel M] {X U b B : ZFSet.{u}}

/-- The interval condition for the family of sets with the prescribed gaps. -/
theorem exists_gaps (h : Menger M X) (hX : X ∈ powersetIn M (cantorRealsIn M))
    (hU : U ∈ M) (hc : Cylinders.Covers X U) (hb : b ∈ M) (hi : IsInfiniteSubOmega b)
    {f : ZFSet.{u}} (hf : f ∈ omegaFunsIn M) :
    ∃ a ∈ powersetIn M ZFSet.omega, Gaps b X U a ∧
      ∀ k ∈ ZFSet.omega, ∃ n ∈ ZFSet.omega, k ⊆ n ∧
        ∀ i ∈ ZFSet.omega, n ⊆ i → i ⊆ apply f n → i ∈ a := by
  have hw : ZFSet.omega.{u} ∈ M := omega_mem
  have hs : rndBinSeqs.{u} ∈ M := rndBinSeqs_mem
  have hW : omegaFunsIn M ∈ M := omegaFunsIn_mem
  have hfM := (mem_omegaFunsIn.mp hf).1
  obtain ⟨hXM, hXC⟩ := (mem_powersetIn cantorRealsIn_mem).mp hX
  let V := ZFSet.pairSep (Prepared M b U f) ZFSet.omega rndBinSeqs
  have hV : V ∈ M := pairSep_mem (P := Prepared M b U f)
    (by unfold Prepared Span Hits; zfdef) hw hs
  have hv : Cylinders.Covers X V := by
    intro k hk x hx
    obtain ⟨s, hs, hp, hsx⟩ := exists_prepared hi hc hXC hx hf hk
    exact ⟨s, hs, pair_mem_pairSep.mpr ⟨hk, hs, hp⟩, hsx⟩
  obtain ⟨r, hr, hrge, hr'⟩ := h.frequent hXM hV hv
  obtain ⟨hrM, hrf⟩ := mem_omegaFunsIn.mp hr
  let a := ZFSet.sep (fun i ↦ ∃ j ∈ ZFSet.omega, apply r j ⊆ i ∧
    i ⊆ apply f (apply r j)) ZFSet.omega
  have ha : a ∈ M := by unfold a; in_model
  refine ⟨a, (mem_powersetIn hw).mpr ⟨ha, ZFSet.sep_subset⟩, ?_,
    fun k hk ↦ ⟨_, apply_mem_codomain hrf hk, hrge k hk, fun i hi h₁ h₂ ↦
      ZFSet.mem_sep.mpr ⟨hi, k, hk, h₁, h₂⟩⟩⟩
  intro x hx k hk
  obtain ⟨m, hm, hkm, s, -, hsp, hsx, hlen⟩ := hr' x hx k hk
  obtain ⟨n, hn, hmn, l, hl, hls, hspan, hmiss⟩ := (pair_mem_pairSep.mp hsp).2.2 r hr
  refine ⟨n, hn, hkm.trans hmn, l, hl, hspan.mono hsx, fun i hi hni hil ↦ ?_⟩
  obtain ⟨-, j, hj, hji, hij⟩ := ZFSet.mem_sep.mp hi
  rcases (isOrdinal_omega.mem hj).mem_or_subset (isOrdinal_omega.mem hm) with hjm | hmj
  · exact ZFSet.mem_irrefl _ (hij (hni (hmiss j hjm (hji.trans hil))))
  · exact ZFSet.mem_irrefl _ (hls (hil (hji (hlen j hj hmj))))

/-- One infinite set is eventually contained in a set with the prescribed gaps for
each member of a family of size at most ℵ₁. -/
theorem exists_grouped (hg : MillerGroupingIn M) (h : Menger M X)
    (hX : X ∈ powersetIn M (cantorRealsIn M)) (hU : U ∈ M) (hc : Cylinders.Covers X U)
    (hB : B ∈ M) (hsmall : SmallIn M B) (hi : ∀ b ∈ B, IsInfiniteSubOmega b) :
    ∃ c ∈ M, IsInfiniteSubOmega c ∧ ∀ b ∈ B, ∃ a, Gaps b X U a ∧ AlmostSubset c a := by
  have hw : ZFSet.omega.{u} ∈ M := omega_mem
  have hs : rndBinSeqs.{u} ∈ M := rndBinSeqs_mem
  have hp := powersetIn_mem hw
  have hXM := ((mem_powersetIn cantorRealsIn_mem).mp hX).1
  obtain ⟨D, hD, hDf, hD'⟩ := exists_selector_of_definable hB (powersetIn_mem hp)
    (P := fun b d ↦ ∀ a ∈ powersetIn M ZFSet.omega, a ∈ d ↔ Gaps b X U a)
    (by unfold Gaps Span Hits; zfdef) fun b hb ↦ by
      let d := ZFSet.sep (Gaps b X U) (powersetIn M ZFSet.omega)
      have hd : d ∈ M := by unfold d Gaps Span Hits; in_model
      exact ⟨d, (mem_powersetIn hp).mpr ⟨hd, ZFSet.sep_subset⟩, fun a ha ↦
        ZFSet.mem_sep.trans (and_iff_right ha)⟩
  have hsub {b} (hb : b ∈ B) := ((mem_powersetIn hp).mp (apply_mem_codomain hDf hb)).2
  obtain ⟨c, hcM, hci, hga⟩ := hg _ (ran_mem hD) (smallIn_ran hsmall hB hD hDf)
    fun d hd ↦ by
      obtain ⟨b, hbd⟩ := mem_ran.mp hd
      have hb := (ZFSet.pair_mem_prod.mp (hDf.1 hbd)).1
      obtain rfl := apply_eq_of_mem (isFunction_of_isFunc hDf) hbd
      refine ⟨hsub hb, fun f hf ↦ ?_⟩
      obtain ⟨a, ha, hgap, h⟩ := h.exists_gaps hX hU hc (trans hB hb) (hi b hb) hf
      exact ⟨a, (hD' b hb a ha).mpr hgap, h⟩
  refine ⟨c, hcM, hci, fun b hb ↦ ?_⟩
  obtain ⟨a, ha, hsub'⟩ := hga _ (apply_mem_ran_of_isFunc hDf hb)
  exact ⟨a, (hD' b hb a (hsub hb ha)).mp ha, hsub'⟩

end TopologyByExample.Forcing.Internal.Menger
