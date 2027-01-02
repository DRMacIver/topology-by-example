/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Internal.Reals.MengerGrouping
import TopologyByExample.Forcing.FormulaMeta.InModel
import TopologyByExample.Forcing.Definability.Choice
import TopologyByExample.Forcing.Model.FunctionValues
import TopologyByExample.Forcing.PartitionForcing.Definability
import TopologyByExample.Forcing.Principles.Sentences
import TopologyByExample.Crosswalk.AssertDecl

/-!
# Small families of pointwise selections in the Miller model

Use the grouped infinite set to choose `r i` beyond `i`. For each point mark the
indices `i` at which the bound `r i` covers the point in every row through `i`.
Every member of the reaping family meets this marked set, by the gap property.
Thus some member of the reaping family is contained in it. Taking bounds along
that member gives a single function covering the point in all rows.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public section

universe u

namespace TopologyByExample.Forcing.Internal.Menger

open TransitiveModel Cylinders

variable {M : Set ZFSet.{u}} [TransitiveModel M]
variable {X U x b c a r : ZFSet.{u}}

private def GoodAt (U x r t : ZFSet.{u}) : Prop :=
  ∀ i ∈ ZFSet.omega, i ⊆ t → Hits U x i (apply r t)

private theorem exists_good (hi : IsInfiniteSubOmega b) (hci : IsInfiniteSubOmega c)
    (hr : ∀ i ∈ ZFSet.omega, apply r i ∈ c ∧ i ∈ apply r i)
    (hg : Gaps b X U a) (ha : AlmostSubset c a) (hx : x ∈ X) :
    ∃ t ∈ b, GoodAt U x r t := by
  obtain ⟨k, hk, htail⟩ := ha
  obtain ⟨n, hn, hkn, l, hl, ⟨t, ht, hnt, -, hhit⟩, hgap⟩ := hg x hx k hk
  obtain ⟨htc, htr⟩ := hr _ (hi.1 ht)
  have ho := isOrdinal_omega.mem (hci.1 htc)
  have hta := htail _ htc ((isOrdinal_omega.mem hk).mem_of_subset_of_mem ho
    (hkn.trans hnt) htr)
  have hlt : l ⊆ apply r t :=
    ho.mem_or_subset (isOrdinal_omega.mem hl) |>.elim
      (fun h ↦ (hgap _ hta (hnt.trans (ho.isTransitive _ htr))
        ((isOrdinal_omega.mem hl).isTransitive _ h)).elim) id
  refine ⟨t, ht, fun i hi hit ↦ ?_⟩
  obtain ⟨s, hs, hp, hsx, hsl⟩ := hhit i hi hit
  exact ⟨s, hs, hp, hsx, hsl.trans hlt⟩

/-- Reaping and grouping turn Menger selection into a family of at most ℵ₁ selections.
For each point one member of that family covers it in **every** row. -/
theorem exists_small_bounds (hr : MillerReapingIn M) (hg : MillerGroupingIn M)
    (h : Menger M X) (hX : X ∈ powersetIn M (cantorRealsIn M))
    (hU : U ∈ M) (hc : Cylinders.Covers X U) :
    ∃ F ∈ powersetIn M (omegaFunsIn M), SmallIn M F ∧
      ∀ x ∈ X, ∃ f ∈ F, ∀ n ∈ ZFSet.omega, Hits U x n (apply f n) := by
  have hw : ZFSet.omega.{u} ∈ M := omega_mem
  have hs : rndBinSeqs.{u} ∈ M := rndBinSeqs_mem
  obtain ⟨B, hB, hsmall, hi, hreap⟩ := hr
  obtain ⟨c, hcM, hci, ha⟩ := h.exists_grouped hg hX hU hc hB hsmall hi
  obtain ⟨r, hrM, hrf, hr⟩ := exists_selector_of_definable hw hw
    (P := fun i j ↦ j ∈ c ∧ i ∈ j) (by zfdef) fun i hi ↦ by
      obtain ⟨j, hj, hij⟩ := hci.2 i hi
      exact ⟨j, hci.1 hj, hj, hij⟩
  obtain ⟨F, hFM, hFf, hF⟩ := exists_selector_of_definable hB omegaFunsIn_mem
    (P := fun b f ↦ ∀ i ∈ ZFSet.omega, ∃ t ∈ b, i ⊆ t ∧ apply f i = apply r t)
    (by zfdef) fun b hb ↦ by
      have hbM := trans hB hb
      obtain ⟨f, hf, hff, h⟩ := exists_selector_of_definable hw hw
        (P := fun i l ↦ ∃ t ∈ b, i ⊆ t ∧ l = apply r t) (by zfdef) fun i hi' ↦ by
          obtain ⟨t, ht, hit⟩ := (hi b hb).2 i hi'
          have htw := (hi b hb).1 ht
          exact ⟨_, apply_mem_codomain hrf htw, t, ht,
            (isOrdinal_omega.mem htw).isTransitive _ hit, rfl⟩
      exact ⟨f, mem_omegaFunsIn.mpr ⟨hf, hff⟩, h⟩
  refine ⟨_, (mem_powersetIn omegaFunsIn_mem).mpr ⟨ran_mem hFM, ran_subset_of_isFunc hFf⟩,
    smallIn_ran hsmall hB hFM hFf, fun x hx ↦ ?_⟩
  let good := ZFSet.sep (GoodAt U x r) ZFSet.omega
  have hxM := trans ((mem_powersetIn cantorRealsIn_mem).mp hX).1 hx
  have hgood : good ∈ M := by unfold good GoodAt Hits; in_model
  obtain ⟨b, hb, hb'⟩ := hreap good ((mem_powersetIn hw).mpr ⟨hgood, ZFSet.sep_subset⟩)
  have hsub : b ⊆ good := by
    refine hb'.resolve_right fun he ↦ ?_
    obtain ⟨a, hgap, hstep⟩ := ha b hb
    obtain ⟨t, ht, ht'⟩ := exists_good (hi b hb) hci hr hgap hstep hx
    have hm : t ∈ b ∩ good := ZFSet.mem_inter.mpr
      ⟨ht, ZFSet.mem_sep.mpr ⟨(hi b hb).1 ht, ht'⟩⟩
    exact ZFSet.notMem_empty _ (he ▸ hm)
  refine ⟨_, apply_mem_ran_of_isFunc hFf hb, fun n hn ↦ ?_⟩
  obtain ⟨t, ht, hnt, he⟩ := hF b hb n hn
  rw [he]
  exact (ZFSet.mem_sep.mp (hsub ht)).2 _ hn hnt

assert_standard_axioms exists_small_bounds

end TopologyByExample.Forcing.Internal.Menger
