/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.PointChains.Commitments
public import TopologyByExample.Forcing.SplittingLimit.Frame.Window

/-!
# Available extensions at a point-family stage

The test for availability in a window is the test for membership of the family of
missed boxes in the maximal ideal. The supporting relation can be formed inside
the elementary submodel even when the forcing is presented by a coded copy.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing.SplittingLimit.AtPoint

open TransitiveModel TreePoset PPointLimit PartitionTight PointProduct PointProduct.Single
open SplittingLimit.Frame

variable {V : Set ZFSet.{u}} [TransitiveModel V] {Q : ForcingPoset V}
  {K θ p q D b : ZFSet.{u}} (A : Diagram Q)

/-- Moves from a condition, parametrised by a box containing the new support. -/
def window (p : ZFSet.{u}) : Window Q :=
  ⟨bxs V {∅}, A.J, ZFSet.sep (fun z ↦ ∃ b ∈ bxs V {∅}, ∃ q ∈ Q.P,
    z = ZFSet.pair b q ∧ Q.Le q p ∧ Fits V {∅} (sup (apply A.π p)) (sup (apply A.π q)) b)
    (ZFSet.prod (bxs V {∅}) Q.P)⟩

theorem moves_iff (hb : b ∈ bxs V {∅}) (hq : q ∈ Q.P) :
    ZFSet.pair b q ∈ (window A p).moves ↔ Q.Le q p ∧
      Fits V {∅} (sup (apply A.π p)) (sup (apply A.π q)) b := by
  rw [window, ZFSet.mem_sep]
  refine ⟨?_, fun h ↦ ⟨ZFSet.pair_mem_prod.mpr ⟨hb, hq⟩,
    b, hb, q, hq, rfl, h⟩⟩
  rintro ⟨-, _, _, _, _, he, h⟩
  obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp he
  exact h

theorem internal (hK : Model V θ K) (hP : Q.P ∈ K) (ho : Q.le ∈ K)
    (hp : p ∈ Q.P) (hpk : p ∈ K) : (window A p).Internal K := by
  have h := A.data hK hP
  have ha := (pars_model hK (A.copy.map_mem hp) (A.map_model hK hP hp hpk)).2.1
  obtain ⟨E, hE, hs⟩ := A.single.support_relation hK h.pars h.conds (fun _ h ↦ h)
  let R (b q : ZFSet.{u}) := ∃ r ∈ A.single.poset.P, ZFSet.pair q r ∈ A.π ∧
    ∀ i ∈ ({∅} : ZFSet.{u}), ∀ B ∈ realsIn V, ZFSet.pair i B ∈ b →
      ∀ t ∈ rlsq V, ZFSet.pair r (ZFSet.pair i t) ∈ E → ZFSet.pair i t ∉ sup (apply A.π p) →
        ∃ m ∈ ZFSet.omega, ∀ j ∈ ZFSet.omega, ZFSet.pair m j ∈ t → j ∈ B
  have hR (b q) (hq : q ∈ Q.P) : Fits V {∅} (sup (apply A.π p)) (sup (apply A.π q)) b ↔
      R b q := by
    constructor
    · intro hf
      refine ⟨_, A.copy.map_mem hq, (A.copy.pair_iff hq).mpr rfl, fun i hi B hB hb t ht hu ↦
        hf i hi B hB hb t ht ((hs _ (A.copy.map_mem hq) _).mp hu)⟩
    rintro ⟨r, hr, he, hf⟩
    obtain rfl := (A.copy.pair_iff hq).mp he
    exact fun i hi B hB hb t ht hu ↦ hf i hi B hB hb t ht ((hs _ hr _).mpr hu)
  refine ⟨h.pars.boxes, h.pars.ideal, ?_⟩
  have he : (window A p).moves = ZFSet.sep (fun z ↦ ∃ b ∈ bxs V {∅}, ∃ q ∈ Q.P,
      z = ZFSet.pair b q ∧ Q.Le q p ∧ R b q) (ZFSet.prod (bxs V {∅}) Q.P) := by
    ext z
    rw [window, ZFSet.mem_sep, ZFSet.mem_sep]
    exact and_congr_right fun _ ↦ exists_congr fun b ↦ and_congr_right fun _ ↦
      exists_congr fun q ↦ and_congr_right fun hq ↦ and_congr_right fun _ ↦
        and_congr_right fun _ ↦ hR b q hq
  rw [he]
  have hπ : A.π ∈ K := h.map
  have hne : ∃ x, x ∈ K := ⟨_, hP⟩
  have hB := h.pars.boxes
  have hX := h.pars.index
  have hR := h.pars.reals
  have hT := h.pars.squares
  have hC := h.conds
  have hω := hK.omega_mem hX
  exact sep_mem_model hK (hK.prod_mem hB hP) (by unfold ForcingPoset.Le R; bdef hne)

theorem available_iff (hp : p ∈ Q.P) (hD : D ∈ V) (hs : D ⊆ Q.P) :
    (window A p).Available (· ∈ D) ↔ missed V {∅} (A.image D) (apply A.π p) ∈ A.J := by
  have hI : A.image D ∈ V := by
    have hπ := A.copy.mem
    exact sep_mem_of_definable (by zfdef) A.single.poset.P_mem
  have hmiss := A.single.missed_family (A.copy.map_mem hp) hI
  constructor
  · rintro ⟨O, hO, h⟩
    refine A.single.ideal.mono A.single.fams
      (trans (fms_mem A.single.fams.index_mem) hmiss) (fun b hb ↦ ?_) hO
    obtain ⟨hb, hm⟩ := ZFSet.mem_sep.mp hb
    by_contra hn
    obtain ⟨q, hq, hl, hqD⟩ := h b hb hn
    obtain ⟨hl, hf⟩ := (moves_iff A hb hq).mp hl
    exact hm ⟨_, ZFSet.mem_sep.mpr ⟨A.copy.map_mem hq, q, hqD, (A.copy.pair_iff hq).mpr rfl⟩,
      (A.single.le_iff.mp ((A.copy.le_iff _ hq _ hp).mp hl)).2.2, hf⟩
  intro h
  refine ⟨_, h, fun b hb hn ↦ ?_⟩
  obtain ⟨r, hr, hl, hf⟩ := Classical.byContradiction fun hh ↦ hn (ZFSet.mem_sep.mpr ⟨hb, hh⟩)
  obtain ⟨hr, q, hq, he⟩ := ZFSet.mem_sep.mp hr
  obtain rfl := (A.copy.pair_iff (hs hq)).mp he
  exact ⟨q, hs hq, (moves_iff A hb (hs hq)).mpr
    ⟨(A.copy.le_iff _ (hs hq) _ hp).mpr (A.single.le_iff.mpr ⟨hr, A.copy.map_mem hp, hl⟩),
      hf⟩, hq⟩

end TopologyByExample.Forcing.SplittingLimit.AtPoint
