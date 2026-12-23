/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.LongMixedTower.WidePad
public import TopologyByExample.Forcing.HechlerIteration.Step
import TopologyByExample.Forcing.PartitionForcing.Definability
import all TopologyByExample.Forcing.HechlerSouslin.Traces

/-!
# Test sets for posets with countable traces

A ccc order on `ω₁` with countable traces has countably many test sets for each name of an infinite
set of natural numbers: a set which meets all the infinite test sets in infinite sets also meets the
named set in an infinite set. The same holds for the extension of the order to a larger set in which
the new elements are equivalent to the greatest element.

The proof is adapted from `TopologyByExample.Forcing.HechlerSouslin.Traces`.

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver.
-/

public section

universe u

namespace TopologyByExample.Forcing.HechlerSouslin

open TransitiveModel Hechler

variable {N : Set ZFSet.{u}} [TransitiveModel N]

private theorem free_mem {o R Neg : ZFSet.{u}} (ho : o ∈ N) (hR : R ∈ N) (hn : Neg ∈ N) :
    ZFSet.sep (fun z ↦ ∃ κ ∈ o, ∃ j ∈ ZFSet.omega.{u}, z = ZFSet.pair κ j ∧
      ∀ ζ ∈ o, ZFSet.pair ζ κ ∈ R → ZFSet.pair j ζ ∉ Neg) (ZFSet.prod o ZFSet.omega) ∈ N := by
  have hw : ZFSet.omega.{u} ∈ N := omega_mem
  exact sep_mem_of_definable (by zfdef) (prod_mem ho hw)

private theorem exists_predense {O R Y : ZFSet.{u}} (hoO : aleph1In N ⊆ O) (hR : R ∈ N)
    {Q : ForcingPoset N} (hQP : Q.P = O) (hQl : Q.le = pad (aleph1In N) R O) (hQ : HasCCC N Q)
    (hY : Y ∈ N) :
    ∃ δ ∈ aleph1In N, ∀ j ∈ ZFSet.omega.{u}, ∀ ζ ∈ aleph1In N, ZFSet.pair ζ j ∈ Y →
      ∃ κ ∈ δ, ZFSet.pair κ j ∈ Y ∧ Meets (aleph1In N) R κ ζ := by
  have ho := aleph1In_mem (M := N)
  have hw : ZFSet.omega.{u} ∈ N := omega_mem
  have h0 : (∅ : ZFSet.{u}) ∈ aleph1In N := omega_subset_aleph1In ZFSet.omega_zero
  have hD : Definable2 N (fun j γ ↦ ∀ ζ ∈ aleph1In N, ZFSet.pair ζ j ∈ Y →
      ∃ κ ∈ γ, ZFSet.pair κ j ∈ Y ∧ Meets (aleph1In N) R κ ζ) :=
    ((PureDelta0.ball 2 ((PureDelta0.pair_mem 0 1 4).imp (PureDelta0.bex 2
      ((PureDelta0.pair_mem 0 2 5).and (pureDelta0_meets 4 6 0 1))))).toDefinable2 (M := N)
      [aleph1In N, Y, R] (by simp [ho, hY, hR])).of_iff fun _ _ ↦ Iff.rfl
  obtain ⟨δ, hδ, h⟩ := exists_countable_bound hw (isCountableIn_omega) hD fun j hj ↦ by
    let S := ZFSet.sep (fun ζ ↦ ZFSet.pair ζ j ∈ Y) (aleph1In N)
    have hS : S ∈ N := sep_mem_of_definable (((PureDelta0.pair_mem 0 1 2).toDefinable1 (M := N)
      [j, Y] (by simp [trans hw hj, hY])).of_iff fun _ _ ↦ Iff.rfl) ho
    have hSO : S ⊆ Q.P := fun x hx ↦ hQP ▸ hoO (ZFSet.mem_sep.mp hx).1
    obtain ⟨A, hA, hAS, hAm⟩ := exists_max_antichain_in_subset Q hS hSO
    obtain ⟨hAN, hAa⟩ := (mem_antichainsIn Q).mp hA
    obtain ⟨γ, hγ, hb⟩ := exists_bound_of_isCountableIn_aleph1 (M := N) hAN
      (fun x hx ↦ (ZFSet.mem_sep.mp (hAS hx)).1) (hQ A hAN hAa)
    refine ⟨γ, hγ, fun ζ hζ hζi ↦ ?_⟩
    obtain ⟨κ, hκ, ρ, hρ, h1, h2⟩ := hAm ζ (ZFSet.mem_sep.mpr ⟨hζ, hζi⟩)
    have hκS := ZFSet.mem_sep.mp (hAS hκ)
    have h1 : ZFSet.pair ρ ζ ∈ Q.le := h1
    have h2 : ZFSet.pair ρ κ ∈ Q.le := h2
    rw [hQl, pair_mem_pad h0] at h1 h2
    rw [ret_of_mem hζ] at h1
    rw [ret_of_mem hκS.1] at h2
    exact ⟨κ, hb κ hκ, hκS.2, _, ret_mem h0, h2.2.2, h1.2.2⟩
  refine ⟨δ, hδ, fun i hi ζ hζ hζi ↦ ?_⟩
  obtain ⟨γ, hγ, hs⟩ := h i hi
  obtain ⟨κ, hκ, h⟩ := hs ζ hζ hζi
  exact ⟨κ, (isOrdinal_aleph1In.mem hδ).isTransitive _ hγ hκ, h⟩

private theorem tests_mem {o R Y δ δ' f : ZFSet.{u}} (ho : o ∈ N) (hR : R ∈ N) (hY : Y ∈ N)
    (hδ : δ ∈ N) (hδ' : δ' ∈ N) (hf : f ∈ N) :
    ZFSet.sep (fun z ↦ ∃ s ∈ FS.{u}, ∃ j ∈ ZFSet.omega.{u}, z = ZFSet.pair s j ∧ ∃ ζ ∈ δ',
      ∃ n ∈ ZFSet.omega.{u}, ZFSet.pair ζ n ∈ f ∧ ZFSet.pair ∅ n ∈ s ∧
        ∃ κ ∈ δ, ZFSet.pair κ j ∈ Y ∧ ∃ ρ ∈ o, ZFSet.pair ρ κ ∈ R ∧ ZFSet.pair ρ ζ ∈ R)
      (ZFSet.prod FS ZFSet.omega) ∈ N := by
  have hw : ZFSet.omega.{u} ∈ N := omega_mem
  have h0 := empty_mem N
  have hF : FS.{u} ∈ N := FS_mem
  exact sep_mem_of_definable (by zfdef) (prod_mem hF hw)

/-- **Test sets from countable traces.** For a name of an infinite set there are countably many sets
such that any set that meets the infinite ones in infinite sets also meets the named set in an
infinite set. Here `Neg` and `Pos` relate a number to the conditions that exclude it and that
include it. -/
theorem CountableTraces.exists_test_sets {O R Neg Pos : ZFSet.{u}} (hoO : aleph1In N ⊆ O)
    (hR : R ∈ N) (htr : CountableTraces (aleph1In N) R)
    {Q : ForcingPoset N} (hQP : Q.P = O) (hQl : Q.le = pad (aleph1In N) R O) (hQ : HasCCC N Q)
    (hr : ∀ a ∈ aleph1In N, ∀ b ∈ aleph1In N, ∀ c ∈ aleph1In N, ZFSet.pair a b ∈ R →
      ZFSet.pair b c ∈ R → ZFSet.pair a c ∈ R) (hn : Neg ∈ N)
    (hnm : ∀ j ξ η, ZFSet.pair j ξ ∈ Neg → ZFSet.pair η ξ ∈ pad (aleph1In N) R O →
      ZFSet.pair j η ∈ Neg)
    (hpm : ∀ j ξ η, ZFSet.pair j ξ ∈ Pos → ZFSet.pair η ξ ∈ pad (aleph1In N) R O →
      ZFSet.pair j η ∈ Pos)
    (hnp : ∀ j ξ, ZFSet.pair j ξ ∈ Neg → ZFSet.pair j ξ ∉ Pos)
    {ξ₀ : ZFSet.{u}} (hex : ∀ ξ, ZFSet.pair ξ ξ₀ ∈ pad (aleph1In N) R O → ∀ m ∈ ZFSet.omega.{u},
      ∃ η, ZFSet.pair η ξ ∈ pad (aleph1In N) R O ∧
        ∃ j ∈ ZFSet.omega.{u}, m ∈ j ∧ ZFSet.pair j η ∈ Pos) :
    ∃ V ∈ N, ∃ W ∈ N, ∀ a : ZFSet.{u}, Hechler.Meets V FS a → Hechler.Meets W FS a →
      ∀ ξ, ZFSet.pair ξ ξ₀ ∈ pad (aleph1In N) R O → ∀ m ∈ ZFSet.omega.{u},
        ∃ j ∈ a, m ∈ j ∧ ZFSet.pair j ξ ∉ Neg := by
  have ho := aleph1In_mem (M := N)
  have h0 : (∅ : ZFSet.{u}) ∈ aleph1In N := omega_subset_aleph1In ZFSet.omega_zero
  let Y := ZFSet.sep (fun z ↦ ∃ κ ∈ aleph1In N, ∃ j ∈ ZFSet.omega.{u}, z = ZFSet.pair κ j ∧
    ∀ ζ ∈ aleph1In N, ZFSet.pair ζ κ ∈ R → ZFSet.pair j ζ ∉ Neg)
      (ZFSet.prod (aleph1In N) ZFSet.omega)
  have hY : Y ∈ N := free_mem ho hR hn
  have hYm {κ j : ZFSet.{u}} : ZFSet.pair κ j ∈ Y ↔ κ ∈ aleph1In N ∧ j ∈ ZFSet.omega.{u} ∧
      ∀ ζ ∈ aleph1In N, ZFSet.pair ζ κ ∈ R → ZFSet.pair j ζ ∉ Neg := by
    refine ZFSet.mem_sep.trans ⟨?_, fun ⟨h1, h2, h3⟩ ↦ ⟨ZFSet.pair_mem_prod.mpr ⟨h1, h2⟩, κ, h1, j,
      h2, rfl, h3⟩⟩
    rintro ⟨-, κ', hκ, j', hj, he, h⟩
    obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp he
    exact ⟨hκ, hj, h⟩
  obtain ⟨δ, hδ, hpre⟩ := exists_predense hoO hR hQP hQl hQ hY
  obtain ⟨δ', hδ', htr⟩ := htr δ hδ
  have hδo := isOrdinal_aleph1In.isTransitive _ hδ
  have hδo' := isOrdinal_aleph1In.isTransitive _ hδ'
  obtain ⟨f, hf, hff, hfi⟩ : IsCountableIn N δ' := isCountableIn_of_mem_aleph1In hδ'
  let V := ZFSet.sep (fun z ↦ ∃ s ∈ FS.{u}, ∃ j ∈ ZFSet.omega.{u}, z = ZFSet.pair s j ∧ ∃ ζ ∈ δ',
      ∃ n ∈ ZFSet.omega.{u}, ZFSet.pair ζ n ∈ f ∧ ZFSet.pair ∅ n ∈ s ∧
        ∃ κ ∈ δ, ZFSet.pair κ j ∈ Y ∧
          ∃ ρ ∈ aleph1In N, ZFSet.pair ρ κ ∈ R ∧ ZFSet.pair ρ ζ ∈ R)
      (ZFSet.prod FS ZFSet.omega)
  have hV : V ∈ N := tests_mem ho hR hY (trans ho hδ) (trans ho hδ') hf
  refine ⟨V, hV, V, hV, fun a ha _ ξ hξ m hm ↦ ?_⟩
  let ζ := ret (aleph1In N) ξ
  have hξO : ξ ∈ O := ((pair_mem_pad h0).mp hξ).1
  have hζ : ζ ∈ aleph1In N := ret_mem h0
  obtain ⟨ζ', hζ', hζt⟩ := htr ζ hζ
  obtain ⟨n, hn', -⟩ := hff.2 ζ' hζ'
  have hnw : n ∈ ZFSet.omega.{u} := (ZFSet.pair_mem_prod.mp (hff.1 hn')).2
  let s := snoc ∅ n
  have hs : s ∈ FS.{u} := snoc_mem_finSeqs empty_mem_finSeqs_omega hnw
  have hsm {k : ZFSet.{u}} : ZFSet.pair ∅ k ∈ s ↔ k = n := by
    refine mem_snoc.trans ⟨?_, fun h ↦ .inl ?_⟩
    · rintro (h | h)
      · exact (ZFSet.pair_inj.mp h).2
      · exact (ZFSet.notMem_empty _ h).elim
    · have : dom (∅ : ZFSet.{u}) = ∅ := by
        ext x
        rw [mem_dom]
        exact ⟨fun ⟨_, h⟩ ↦ (ZFSet.notMem_empty _ h).elim, fun h ↦ (ZFSet.notMem_empty _ h).elim⟩
      rw [h, this]
  have hsV {j : ZFSet.{u}} : ZFSet.pair s j ∈ V ↔ j ∈ ZFSet.omega.{u} ∧
      ∃ κ ∈ δ, ZFSet.pair κ j ∈ Y ∧ Meets (aleph1In N) R κ ζ := by
    constructor
    · intro h
      obtain ⟨-, s', -, j', hj, he, z, hz, k, -, hzk, hk, κ, hκ, hκY, hm⟩ := ZFSet.mem_sep.mp h
      obtain ⟨h1, h2⟩ := ZFSet.pair_inj.mp he
      rw [← h1, hsm] at hk
      subst hk
      obtain rfl := hfi z hz ζ' hζ' _ hnw hzk hn'
      exact ⟨h2 ▸ hj, κ, hκ, h2 ▸ hκY, (hζt κ hκ).mpr hm⟩
    · rintro ⟨hj, κ, hκ, hκY, hm⟩
      exact ZFSet.mem_sep.mpr ⟨ZFSet.pair_mem_prod.mpr ⟨hs, hj⟩, s, hs, j, hj, rfl, ζ', hζ', n, hnw,
        hn', hsm.mpr rfl, κ, hκ, hκY, (hζt κ hκ).mp hm⟩
  have hpad {ρ η : ZFSet.{u}} (hη : η ∈ O) (hρ : ρ ∈ aleph1In N)
      (h : ZFSet.pair ρ (ret (aleph1In N) η) ∈ R) : ZFSet.pair ρ η ∈ pad (aleph1In N) R O :=
    (pair_mem_pad h0).mpr ⟨hoO hρ, hη, by rwa [ret_of_mem hρ]⟩
  obtain ⟨j, -, hmj, hja, hj⟩ := ha s hs (fun m hm ↦ by
    obtain ⟨η, hη, j, hj, hmj, hp⟩ := hex ξ hξ m hm
    obtain ⟨hηO, -, hηξ⟩ := (pair_mem_pad h0).mp hη
    have hηo := ret_mem (a := η) h0
    obtain ⟨κ, hκ, hκY, ρ, hρ, h1, h2⟩ := hpre j hj _ hηo (hYm.mpr ⟨hηo, hj, fun z hz h hneg ↦
      hnp _ _ hneg (hpm _ _ _ hp (hpad hηO hz h))⟩)
    exact ⟨j, hj, hmj, hsV.mpr ⟨hj, κ, hκ, hκY, ρ, hρ, h1, hr _ hρ _ hηo _ hζ h2 hηξ⟩⟩) m hm
  obtain ⟨-, κ, -, hκY, ρ, hρ, h1, h2⟩ := hsV.mp hj
  exact ⟨j, hja, hmj, fun hneg ↦ (hYm.mp hκY).2.2 ρ hρ h1 (hnm _ _ _ hneg (hpad hξO hρ h2))⟩

end TopologyByExample.Forcing.HechlerSouslin
