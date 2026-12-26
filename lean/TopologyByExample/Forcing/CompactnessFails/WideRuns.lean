/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Universe.Realised
public import TopologyByExample.Forcing.CompactnessFails.WideLabels
import TopologyByExample.Forcing.Examples.CardinalInjectionHelpers
import TopologyByExample.Forcing.RandomTreeIteration.Runs
import all TopologyByExample.Forcing.RandomTreeIteration.QSet

/-!
# Small bounding and splitting numbers in iterations of large posets

Let `d` be a sequence of `ω₁` points of Cantor space, with labels, which escapes the codes of the
first model. After a ccc iteration with tempered iterands the sequence still has long constant runs.
Hence `𝔟 = 𝔰 = ℵ₁`. The continuum of the first model is arbitrary.

* `Frame.bounding_and_splitting_of_escapes`: the theorem.

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver.
-/

public section

universe u

namespace TopologyByExample.Forcing.Frame

open TransitiveModel

variable {M : CTM.{u}} {I : Frame M.carrier} {book : ZFSet.{u}} {hb : book ∈ M.carrier}
  {hbf : ZFSet.IsFunc I.L I.names book}

/-- **Small bounding and splitting numbers.** A sequence of points of Cantor space which escapes the
codes of the first model, with labels, shows that `𝔟 = 𝔰 = ℵ₁` in the extension by each stage of a
ccc iteration with tempered iterands. -/
theorem bounding_and_splitting_of_escapes {d : EscapeData.{u}} (hd : d.In M.carrier)
    (hW : d.W = aleph1In M.carrier) (hL : d.L ⊆ cantorRealsIn M.carrier)
    (h0Z : ∅ ∈ d.Z)
    (hF : ∀ O, O ∈ d.F ↔ O ⊆ ZFSet.omega ∧ {x | x ∈ O}.Finite)
    (hFc : IsCountableIn M.carrier d.F) {j : ZFSet.{u}} (hj : j ∈ M.carrier) (hJ : IsJoin d j)
    (hesc : d.Escapes M.carrier) (hWI : aleph1In M.carrier ⊆ I.W) (hB : I.IsTempered hb hbf d)
    (hccc : ∀ (α : ZFSet.{u}) (hα : α ∈ insert I.L I.L),
      HasCCC M.carrier (I.poset book hb hbf α hα))
    {α : ZFSet.{u}} (hα : α ∈ insert I.L I.L) {G : Set ZFSet.{u}}
    (hG : IsGeneric (I.poset book hb hbf α hα) G) :
    BoundingNumberEqAleph1In (M.extend _ hG).carrier ∧
      SplittingNumberEqAleph1In (M.extend _ hG).carrier := by
  have hω : ZFSet.omega.{u} ∈ M.carrier := omega_mem
  have hωω := prod_mem hω hω
  have hMN : M.carrier ⊆ (M.extend _ hG).carrier := subset_genericExtension _ hG.one_mem
  have h1N : aleph1In (M.extend _ hG).carrier = aleph1In M.carrier :=
    ccc_aleph1In_eq M _ (hccc α hα) hG
  have hXc : IsCountableIn M.carrier (ZFSet.prod (ZFSet.prod ZFSet.omega ZFSet.omega) d.F) :=
    isCountableIn_prod hωω hd.F
      (hasInjectionIn_card_prod_self hω (isCardinalIn_alephNatIn 0) fun _ h ↦ h) hFc
  have hruns : HasRuns (M.extend _ hG).carrier d.l := hasRuns_of_catches (N₀ := M.carrier)
    fun k hk b hb' ↦ by
      have hbM : b ∈ M.carrier :=
        TransitiveModel.trans (TransitiveModel.trans omega_mem (zfNat_mem_omega 2)) hb'
      have h := catchesLabelled_extend hd hW hj hJ (fun O hO ↦ ?_) (fun y hy k hk ↦ ?_) hωω hXc hWI
        hB hccc (runs_mem hd.W hd.l hbM) (starts_mem hk) (fun e he ↦ subset_of_mem_starts he)
        (hW ▸ spined_runs (N := M.carrier) (W := d.W)) (hW ▸ hesc.catchesLabelled_runs hd hk hb')
        α hα G hG
      · rw [h1N, ← hW] at *
        exact h.catches h0Z ((hF ∅).mpr ⟨ZFSet.empty_subset _, by simp⟩)
      · obtain ⟨hOω, hOf⟩ := (hF O).mp hO
        obtain ⟨m, hm⟩ := (hOf.preimage (f := zfNat.{u})
          (fun _ _ _ _ h ↦ zfNat_injective h)).bddAbove
        refine ⟨zfNat (m + 1), zfNat_mem_omega _, fun i hi ↦ ?_⟩
        obtain ⟨i, rfl⟩ := mem_omega_iff.mp (hOω hi)
        exact zfNat_mem_iff.mpr (Nat.lt_succ_of_le (hm hi))
      · refine (hF _).mpr
          ⟨fun i hi ↦ isOrdinal_omega.isTransitive _ hk (ZFSet.mem_sdiff.mp hi).1, ?_⟩
        obtain ⟨m, rfl⟩ := mem_omega_iff.mp hk
        refine ((Finset.range m).finite_toSet.image zfNat.{u}).subset fun i hi ↦ ?_
        have hi := (ZFSet.mem_sdiff.mp hi).1
        obtain ⟨i, rfl⟩ := mem_omega_iff.mp
          (isOrdinal_omega.isTransitive _ (zfNat_mem_omega m) hi)
        exact ⟨i, by simpa using zfNat_mem_iff.mp hi, rfl⟩
  have hlf : ZFSet.IsFunc (aleph1In (M.extend _ hG).carrier)
      (cantorRealsIn (M.extend _ hG).carrier) d.l := by
    rw [h1N, ← hW]
    refine ⟨fun z hz ↦ ?_, hd.func.2⟩
    obtain ⟨ξ, hξ, y, hy, rfl⟩ := ZFSet.mem_prod.mp (hd.func.1 hz)
    obtain ⟨hy, hyf⟩ := mem_cantorRealsIn.mp (hL hy)
    exact ZFSet.pair_mem_prod.mpr ⟨hξ, mem_cantorRealsIn.mpr ⟨hMN hy, hyf⟩⟩
  exact ⟨hruns.boundingNumberEqAleph1In (hMN hd.l) hlf,
    hruns.splittingNumberEqAleph1In (hMN hd.l) hlf⟩

end TopologyByExample.Forcing.Frame
