/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.OpenProblems.Resolved.TowerPathsSentence
public import TopologyByExample.OpenProblems.Resolved.TowerPathsTrace
public import TopologyByExample.OpenProblems.Resolved.TowerPathsGround
public import TopologyByExample.Forcing.Examples.SuslinNSVModel

/-!
# Ground clubs suffice for separation in the growth extension

Code the intervals, their traces, and the relation of almost disjointness
in the ground model. Every club in the extension contains a ground club.

This file was written by GPT-6.3 Astra (OpenAI's AI model) working under the
direction of Deklan Webster.
-/

public section

universe u

namespace TopologyByExample.Forcing.Dow

open TransitiveModel Hechler Avoid


namespace IntervalOrder

open Filling

variable {M : CTM.{u}} {P : ForcingPoset M.carrier} {G : Set ZFSet.{u}}
  {A B T e : ZFSet.{u}}

/-- The ordinal interval traces are separated after the growth extension. -/
theorem split (hG : IsGeneric P G) (hccc : HasCCC M.carrier P)
    (hc : IsCopy (blocks M.carrier P.P B) P.le P.P e)
    (he : e ∈ M.carrier) (hb : B ∈ M.carrier)
    (hw : Crossing.Wide (blocks M.carrier P.P B) e G)
    (hma : MartinAxiomSigmaCentredIn M.carrier) (hch : ¬ CHIn M.carrier)
    (ha : A ∈ M.carrier) (hA : IsIncOmega1TowerIn M.carrier A) (ht : T ∈ M.carrier)
    (hsc : ∀ C, ∀ hC : C ∈ M.carrier, IsClubIn M.carrier C →
      nsvIsSigmaCentredIn M.carrier (nsvPoset M.carrier A C ha hC))
    (htm : ∀ i ∈ aleph1In M.carrier, ∀ k ∈ ZFSet.omega, ZFSet.pair i k ∈ T ↔ k ∈ apply A i) :
    Split (M.extend P hG).carrier ZFSet.omega (aleph1In (M.extend P hG).carrier) T := by
  let N := M.carrier
  let O := aleph1In M.carrier
  have hO : O ∈ N := aleph1In_mem
  have hw' : ZFSet.omega.{u} ∈ N := omega_mem
  intro C hC hclub X hX Y hY hx hy hxy
  obtain ⟨C₀, hC₀, hclub₀, hsub⟩ := ccc_club_contains_ground_club M P hccc hG hC hclub
  rw [ccc_aleph1In_eq M P hccc hG] at hx hy hxy ⊢
  let I := ZFSet.sep (Valid O C₀) (ZFSet.prod O O)
  have hi : I ∈ N := sep_mem_of_definable (by unfold Valid; zfdef) (prod_mem hO hO)
  have sub (i) (h : Valid O C i) : i ∈ I := by
    obtain ⟨x, hx, y, hy, rfl, hlt, hd⟩ := h
    exact ZFSet.mem_sep.mpr ⟨ZFSet.pair_mem_prod.mpr ⟨hx, hy⟩, x, hx, y, hy, rfl, hlt,
      fun z hz ↦ hd z (hsub hz)⟩
  let K := ZFSet.pairSep (Trace O T) I ZFSet.omega
  have hk : K ∈ N := pairSep_mem (by unfold Trace; zfdef) hi hw'
  have hK {i n} (hii : i ∈ I) (hn : n ∈ ZFSet.omega.{u}) :
      ZFSet.pair i n ∈ K ↔ Trace O T i n := by
    unfold K
    rw [pair_mem_pairSep, and_iff_right hii, and_iff_right hn]
  have codes : Codes N A C₀ I K := by
    constructor
    · intro i hii k hkw
      obtain ⟨-, x, hx, y, hy, rfl, hlt, hd⟩ := ZFSet.mem_sep.mp hii
      exact mem_nsvTriplesIn.mpr ⟨x, hx, y, hy, k, hkw, rfl, hlt, hd⟩
    intro i hii
    obtain ⟨x, hx, y, hy, rfl, -⟩ := (ZFSet.mem_sep.mp hii).2
    refine ⟨x, y, rfl, fun n ↦ ?_⟩
    constructor
    · intro hn
      obtain ⟨-, hn, a, -, b, -, h, h₁, h₂⟩ := pair_mem_pairSep.mp hn
      obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp h
      exact ⟨(htm _ hy _ hn).mp h₁, fun h ↦ h₂ ((htm _ hx _ hn).mpr h)⟩
    rintro ⟨hn, hn'⟩
    have hnw := ((mem_powersetIn hw').mp (apply_mem_codomain
      hA.1 hy)).2 hn
    exact (hK hii hnw).mpr ⟨x, hx, y, hy, rfl, (htm _ hy _ hnw).mpr hn,
      fun hh ↦ hn' ((htm _ hx _ hnw).mp hh)⟩
  let R := ZFSet.pairSep (fun i j ↦ ∃ b ∈ ZFSet.omega, ∀ n ∈ ZFSet.omega,
    ZFSet.pair i n ∈ K → ZFSet.pair j n ∈ K → n ∈ b) I I
  have hr : R ∈ N := pairSep_mem (by zfdef) hi hi
  have hs : Crossing.Separates N I R K := by
    refine separate hma hch ha hC₀ hi hk (hsc _ hC₀ hclub₀) ZFSet.sep_subset codes ?_
    intro i j h
    obtain ⟨-, -, b, hb, h⟩ := pair_mem_pairSep.mp h
    exact ⟨b, hb, fun n h₁ ↦ h n (pair_mem_pairSep.mp h₁).2.1 h₁⟩
  let V := (M.extend P hG).carrier
  let : TransitiveModel (genericExtension M.carrier P.P G) := (M.extend P hG).model
  have hp : Crossing.Separates V I R K := Crossing.preserve hG hc he P.P_mem hb hw hi hr hk hs
  have hxi : X ⊆ I := fun i h ↦ sub i (hx i h)
  have hyi : Y ⊆ I := fun i h ↦ sub i (hy i h)
  obtain ⟨U, hu, h₁, h₂⟩ := hp _ hX hxi _ hY hyi fun i hii j hj ↦ by
    obtain ⟨b, hb, h⟩ := hxy i hii j hj
    exact pair_mem_pairSep.mpr ⟨hxi hii, hyi hj, b, hb, fun n hn h₁ h₂ ↦
      h n hn ((hK (hxi hii) hn).mp h₁) ((hK (hyi hj) hn).mp h₂)⟩
  refine ⟨U, ((mem_powersetIn omega_mem).mp hu).1, fun i hii ↦ ?_, fun i hii ↦ ?_⟩
  · obtain ⟨b, hb, h⟩ := h₁ i hii
    exact ⟨b, hb, fun n hn hbn h' ↦ h n hn hbn ((hK (hxi hii) hn).mpr h')⟩
  obtain ⟨b, hb, h⟩ := h₂ i hii
  exact ⟨b, hb, fun n hn hbn h' ↦ h n hn hbn ((hK (hyi hii) hn).mpr h')⟩

end IntervalOrder

end TopologyByExample.Forcing.Dow
