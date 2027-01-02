/-
Copyright (c) 2027 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Internal.Menger
import TopologyByExample.Forcing.Cardinals.CountableGeneration
import TopologyByExample.Forcing.PartitionForcing.Definability

/-!
# From basic covers to arbitrary open covers

For each pair of row and basic code that refines some member of a cover,
choose one such member. The domain is countable and the codomain injects
into the reals. The rest of the construction uses only separation and
images of finite sets. No enumeration of the cover is required.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing.Internal.IndexedBasis

open TransitiveModel

variable {M : Set ZFSet.{u}} [TransitiveZF M] (B : IndexedBasis M)
  (L : Levels M B.index) {C n i R f g k : ZFSet.{u}}

/-- All refinements by basic opens, recorded by row. -/
def refinements (C : ZFSet.{u}) :=
  ZFSet.pairSep (fun n i ↦ ∃ U ∈ apply C n, B.basic i ⊆ U) ZFSet.omega B.index

omit [TransitiveZF M] in
theorem mem_refinements :
    ZFSet.pair n i ∈ B.refinements C ↔ n ∈ ZFSet.omega ∧ i ∈ B.index ∧
      ∃ U ∈ apply C n, B.basic i ⊆ U :=
  pair_mem_pairSep

theorem refinements_mem (hc : C ∈ M) : B.refinements C ∈ M := by
  have hx := B.carrier_mem
  exact pairSep_mem (by unfold basic; zfdef [B.definable]) omega_mem B.index_mem

omit [TransitiveZF M] in
theorem refinements_subset : B.refinements C ⊆ ZFSet.prod ZFSet.omega B.index := by
  intro z hz
  obtain ⟨n, hn, i, hi, rfl, _⟩ := ZFSet.mem_pairSep.mp hz
  exact ZFSet.pair_mem_prod.mpr ⟨hn, hi⟩

/-- The one choice step. -/
theorem choose_opens (cc : RealChoiceIn M) (hc : C ∈ M)
    (hf : ZFSet.IsFunc ZFSet.omega (powersetIn M B.space.opens) C)
    (ht : IsCountableIn M B.index) :
    ∃ g ∈ M, ∀ n i, ZFSet.pair n i ∈ B.refinements C →
      apply g (ZFSet.pair n i) ∈ apply C n ∧ B.basic i ⊆ apply g (ZFSet.pair n i) := by
  have hw := omega_mem (M := M)
  have hi := B.index_mem
  have hx := B.carrier_mem
  have hm := B.refinements_mem hc
  have hcount := isCountableIn_of_subset hm (prod_mem hw hi) B.refinements_subset
    (isCountableIn_prod hw hi isCountableIn_omega ht)
  have hτ := B.space.opens_mem
  obtain ⟨g, hg, _, hs⟩ := cc.select hm hcount hτ (B.small_opens ht)
    (P := fun z U ↦ U ∈ apply C (pairLeft z) ∧ B.basic (pairRight z) ⊆ U)
    (by unfold basic; zfdef [B.definable]) fun z hz ↦ by
      obtain ⟨n, hn, i, _, rfl, U, hu, hs⟩ := ZFSet.mem_pairSep.mp hz
      have hu' := ((mem_powersetIn hτ).mp (apply_mem_codomain hf hn)).2 hu
      exact ⟨U, hu', by simpa only [pairLeft_pair, pairRight_pair] using And.intro hu hs⟩
  exact ⟨g, hg, fun n i h ↦ by simpa only [pairLeft_pair, pairRight_pair] using hs _ h⟩

/-- Use just the selected opens whose codes fit under the current bound. -/
def chosen (R g n k : ZFSet.{u}) :=
  imageOf (ZFSet.sep (fun i ↦ ZFSet.pair n i ∈ R ∧ L.fits i k) B.index)
    (fun i ↦ apply g (ZFSet.pair n i))

omit [TransitiveZF M] in
theorem mem_chosen {U : ZFSet.{u}} :
    U ∈ B.chosen L R g n k ↔ ∃ i ∈ B.index, ZFSet.pair n i ∈ R ∧ L.fits i k ∧
      U = apply g (ZFSet.pair n i) := by
  simp only [chosen, mem_imageOf, ZFSet.mem_sep, and_assoc]

omit [TransitiveZF M] in
theorem chosen_finite (hk : k ∈ ZFSet.omega) : {U | U ∈ B.chosen L R g n k}.Finite := by
  refine ((L.finite _ hk).image (fun i ↦ apply g (ZFSet.pair n i))).subset fun U hu ↦ ?_
  obtain ⟨i, hi, _, hfit, rfl⟩ := (B.mem_chosen L).mp hu
  exact ⟨i, ⟨hi, hfit⟩, rfl⟩

theorem chosen_sequence (hr : R ∈ M) (hg : g ∈ M) (hf : f ∈ omegaFunsIn M)
    (hsub : ∀ n i, ZFSet.pair n i ∈ R → apply g (ZFSet.pair n i) ∈ B.space.opens) :
    ∃ D ∈ funsIn M ZFSet.omega (powersetIn M B.space.opens), ∀ n ∈ ZFSet.omega,
      apply D n = B.chosen L R g n (apply f n) := by
  have hw := omega_mem (M := M)
  have hi := B.index_mem
  have ht := B.space.opens_mem
  obtain ⟨hf, hu⟩ := mem_omegaFunsIn.mp hf
  obtain ⟨D, hd, hd', h⟩ := exists_graph_of_definable hw (powersetIn_mem ht)
    (P := fun n U ↦ U = B.chosen L R g n (apply f n))
    (by unfold chosen; zfdef [L.definable]) (fun n hn ↦ by
      have hs : B.chosen L R g n (apply f n) ⊆ B.space.opens := by
        intro U h
        obtain ⟨i, _, hr, _, rfl⟩ := (B.mem_chosen L).mp h
        exact hsub _ _ hr
      have hfin := mem_finSubsetsIn_of_finite ht
        (B.chosen_finite L (apply_mem_codomain hu hn)) hs
      exact ⟨_, (mem_powersetIn ht).mpr ⟨mem_of_mem_finSubsetsIn ht hfin, hs⟩, rfl⟩)
    (fun _ _ _ _ _ _ h k ↦ h.trans k.symm)
  exact ⟨D, (mem_funsIn hw (powersetIn_mem ht)).mpr ⟨hd, hd'⟩, h⟩

/-- Countable choice for sets of reals suffices to recover arbitrary open covers. -/
theorem mengerOpen_of_test (cc : RealChoiceIn M) (h : B.MengerTest L) :
    MengerOpen M B.carrier B.space.opens := by
  intro C hc hcov
  have hw := omega_mem (M := M)
  have ht := B.space.opens_mem
  obtain ⟨hc, hf⟩ := (mem_funsIn hw (powersetIn_mem ht)).mp hc
  have hr := B.refinements_mem hc
  have hopp (n : ZFSet.{u}) (hn : n ∈ ZFSet.omega) :=
    (mem_powersetIn ht).mp (apply_mem_codomain hf hn)
  obtain ⟨f, hf', hs⟩ := h _ ((mem_powersetIn (prod_mem hw B.index_mem)).mpr
    ⟨hr, B.refinements_subset⟩) fun n hn x hxx ↦ by
      obtain ⟨U, hu, hxu⟩ := hcov n hn x hxx
      obtain ⟨i, hi, hxi, hs⟩ := B.neighbourhood ((hopp _ hn).2 hu) hxu
      exact ⟨i, hi, B.mem_refinements.mpr ⟨hn, hi, U, hu, hs⟩, (B.mem_basic.mp hxi).2⟩
  obtain ⟨g, hg, hsel⟩ := B.choose_opens cc hc hf L.count
  obtain ⟨D, hd, he⟩ := B.chosen_sequence L hr hg hf' fun n i h ↦
    (hopp n (B.mem_refinements.mp h).1).2 (hsel n i h).1
  refine ⟨D, hd, fun n hn ↦ ?_, fun x hx ↦ ?_⟩
  · rw [he n hn]
    refine mem_finSubsetsIn_of_finite (hopp _ hn).1 (B.chosen_finite L
      (apply_mem_codomain (mem_omegaFunsIn.mp hf').2 hn)) ?_
    intro U hu
    obtain ⟨i, _, hr, _, rfl⟩ := (B.mem_chosen L).mp hu
    exact (hsel n i hr).1
  · obtain ⟨n, hn, i, hi, hr, hix, hfit⟩ := hs _ hx
    refine ⟨n, hn, _, ?_, (hsel n i hr).2 (B.mem_basic.mpr ⟨hx, hix⟩)⟩
    rw [he _ hn]
    exact (B.mem_chosen L).mpr ⟨i, hi, hr, hfit, rfl⟩

theorem mengerOpen_iff (cc : RealChoiceIn M) :
    MengerOpen M B.carrier B.space.opens ↔ B.MengerTest L :=
  ⟨B.mengerTest_of_open L, B.mengerOpen_of_test L cc⟩

end TopologyByExample.Forcing.Internal.IndexedBasis
