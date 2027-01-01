/-
Copyright (c) 2027 Vinicius de Oliveira Rodrigues. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Vinicius de Oliveira Rodrigues
-/
module

public import TopologyByExample.Forcing.ForestNodes.Types
public import TopologyByExample.Forcing.QSetIteration.Truth
import TopologyByExample.Forcing.Capture.Frame.Vertices.Tuple

/-!
# Forcing tests for a forest

Use the forcing theorem twice. Positive and negative edge tests yield a tree name for
`IsTreeName.exists_order`. Testing alignment of a finite tuple at a given cut permits the
choice of witnesses inside the ground model, including agreement on the entire cut.

This file was written by Codex (OpenAI's AI model) working under the direction of
Vinicius de Oliveira Rodrigues.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing.PnRows

open TransitiveModel Runs CoherentTree

/-- A name for an index tree with early representatives of predecessor sets. -/
structure ForestName (M : CTM.{u}) (P : ForcingPoset M.carrier) (ν : ZFSet.{u}) : Prop where
  mem : ν ∈ M.carrier
  name : IsName P.P ν
  tree : ∀ G, ∀ hG : IsGeneric P G,
    IndexTree (M.extend P hG).carrier (aleph1In M.carrier) (val G ν)
  early : ∀ G, IsGeneric P G → EarlyPredecessors (aleph1In M.carrier) (val G ν)

variable {M : CTM.{u}} {P : ForcingPoset M.carrier} {ν I d : ZFSet.{u}} {m : ℕ}

local notation "W" => aleph1In M.carrier

private theorem ForestName.tests (h : ForestName M P ν)
    {Z : ZFSet.{u}} (hZ : Z ∈ M.carrier) {l : List ZFSet.{u}} (hl : ∀ c ∈ l, c ∈ M.carrier)
    {φ : (ℕ → ZFSet.{u}) → Prop} (hφ : PureDelta0 φ) :
    ∃ U ∈ M.carrier, (∀ p q z, P.Le q p → ZFSet.pair p z ∈ U → ZFSet.pair q z ∈ U) ∧
      (∀ p z, ZFSet.pair p z ∈ U ↔ p ∈ P.P ∧ z ∈ Z ∧
        ∀ G, IsGeneric P G → p ∈ G → φ (genericEnv P.P G z [ν] l)) ∧
      ∀ G, IsGeneric P G → ∀ z ∈ Z, φ (genericEnv P.P G z [ν] l) ↔
        ∃ p ∈ G, ZFSet.pair p z ∈ U := by
  obtain ⟨U, hU, he, ht⟩ := exists_forcing_relation M P (names := [ν]) hφ.toPureFormula hZ
    (by simpa only [List.mem_singleton, forall_eq] using And.intro h.mem h.name) hl
  refine ⟨U, hU, fun p q z hqp hp ↦ ?_, he, ht⟩
  obtain ⟨hp', hz, h⟩ := (he p z).mp hp
  exact (he q z).mpr ⟨hqp.mem_left, hz, fun G hG hq ↦ h G hG (hG.upward hq hp' hqp)⟩

/-- The order on the nodes is given by positive and negative forcing tests. -/
theorem ForestName.decisions (h : ForestName M P ν) :
    ∃ A B, IsTreeName M P A B ∧
      (∀ p x y, Tr A p x y → ∀ G, IsGeneric P G → p ∈ G → ZFSet.pair x y ∈ val G ν) ∧
      (∀ p x y, Tr B p x y → ∀ G, IsGeneric P G → p ∈ G → ZFSet.pair x y ∉ val G ν) := by
  have hO := aleph1In_mem (M := M.carrier)
  have hZ := prod_mem hO hO
  have he : ∀ c ∈ ([] : List ZFSet.{u}), c ∈ M.carrier := by simp
  obtain ⟨A, hA, hAm, hAe, hAt⟩ := h.tests hZ he (PureDelta0.mem 0 2)
  obtain ⟨B, hB, hBm, hBe, hBt⟩ := h.tests hZ he (PureDelta0.mem 0 2).not
  have ha {p x y} (hp : Tr A p x y) {G} (hG : IsGeneric P G) (hpG : p ∈ G) :
      ZFSet.pair x y ∈ val G ν := ((hAe p _).mp hp).2.2 G hG hpG
  have hb {p x y} (hp : Tr B p x y) {G} (hG : IsGeneric P G) (hpG : p ∈ G) :
      ZFSet.pair x y ∉ val G ν := ((hBe p _).mp hp).2.2 G hG hpG
  have hw {p x y} (hp : Tr A p x y) := ZFSet.pair_mem_prod.mp ((hAe p _).mp hp).2.1
  refine ⟨A, B, ⟨hA, hB, hAm, hBm, fun p hp y hy x hxy ↦ ?_,
    fun p x y z hxy hyz hxz ↦ ?_, fun p x y z hxz hyz hxy hn ↦ ?_⟩,
    fun _ _ _ hp _ ↦ ha hp, fun _ _ _ hp _ ↦ hb hp⟩
  · have hz := ZFSet.pair_mem_prod.mpr (And.intro (isOrdinal_aleph1In.isTransitive.mem_trans hxy hy)
      hy)
    obtain ⟨G, hG, hpG⟩ := exists_generic M P hp
    have hd : ∃ q ∈ G, Tr A q x y ∨ Tr B q x y := by
      by_cases he : ZFSet.pair x y ∈ val G ν
      · obtain ⟨q, hq, h⟩ := (hAt G hG _ hz).mp he
        exact ⟨q, hq, .inl h⟩
      obtain ⟨q, hq, h⟩ := (hBt G hG _ hz).mp he
      exact ⟨q, hq, .inr h⟩
    obtain ⟨q, hq, h⟩ := hd
    obtain ⟨r, hr, hrp, hrq⟩ := hG.directed hpG hq
    exact ⟨r, hG.subset hr, hrp, h.imp (hAm _ _ _ hrq) (hBm _ _ _ hrq)⟩
  · obtain ⟨G, hG, hpG⟩ := exists_generic M P ((hBe p _).mp hxz).1
    exact hb hxz hG hpG ((h.tree G hG).trans x (hw hxy).1 y (hw hxy).2 z (hw hyz).2
      (ha hxy hG hpG) (ha hyz hG hpG))
  · obtain ⟨G, hG, hpG⟩ := exists_generic M P ((hBe p _).mp hn).1
    exact hb hn hG hpG (TraceForest.earlier (h.tree G hG) (hw hxz).1 (hw hyz).1
      (hw hxz).2 hxy (ha hxz hG hpG) (ha hyz hG hpG))

private def AlignmentTest (ρ : ℕ → ZFSet.{u}) : Prop :=
  ∃ α t, ρ 0 = ZFSet.pair α t ∧ ∀ i k, ZFSet.pair i k ∈ t → ∀ j l, ZFSet.pair j l ∈ t →
    i ∈ j → ∀ x ∈ ρ 3, ∀ y ∈ ρ 3, ∀ a ∈ ρ 5, Tr (ρ 4) k x a → Tr (ρ 4) l y a →
      ZFSet.pair x y ∉ ρ 2 ∧ ∀ z ∈ α, ZFSet.pair z x ∈ ρ 2 → ZFSet.pair z y ∈ ρ 2

private theorem delta0_alignmentTest : PureDelta0.{u} AlignmentTest :=
  .bex_pair 0 (.ball_pair_mem 0 (.ball_pair_mem 2 ((PureDelta0.mem 3 1).imp
    (.ball 9 (.ball 10 (.ball 13 ((delta0_tr 13 5 2 0).imp ((delta0_tr 13 3 1 0).imp
      ((PureDelta0.pair_mem 2 1 11).not.and
        (.ball 8 ((PureDelta0.pair_mem 0 3 12).imp (.pair_mem 0 2 12))))))))))))

private theorem alignmentTest_iff {α t b : ZFSet.{u}} (ht : ZFSet.IsFunc b I t)
    (G : Set ZFSet.{u}) :
    AlignmentTest (genericEnv P.P G (ZFSet.pair α t) [ν] [W, d, ZFSet.omega]) ↔
      Aligned (val G ν) d t α b W := by
  constructor
  · rintro ⟨α', t', he, h⟩ i hi j hj
    change ZFSet.pair α t = ZFSet.pair α' t' at he
    obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp he
    exact h _ _ (pair_apply_mem_of_isFunc ht hi) _ _ (pair_apply_mem_of_isFunc ht hj)
  · refine fun h ↦ ⟨α, t, rfl, fun i k hi j l hj ↦ ?_⟩
    obtain rfl := apply_eq_of_mem (isFunction_of_isFunc ht) hi
    obtain rfl := apply_eq_of_mem (isFunction_of_isFunc ht) hj
    exact h i (ZFSet.pair_mem_prod.mp (ht.1 hi)).1 j (ZFSet.pair_mem_prod.mp (ht.1 hj)).1

/-- Conditions forcing alignment form a ground set, and every aligned row is witnessed by
one such condition in the generic filter. -/
theorem ForestName.alignment (h : ForestName M P ν) (hI : I ∈ M.carrier) (hd : d ∈ M.carrier)
    (m : ℕ) :
    ∃ U ∈ M.carrier, (∀ p q z, P.Le q p → ZFSet.pair p z ∈ U → ZFSet.pair q z ∈ U) ∧
      ∀ α ∈ W, ∀ t, ZFSet.IsFunc (zfNat m) I t → ∀ G, IsGeneric P G →
        (Aligned (val G ν) d t α (zfNat m) W ↔ ∃ p ∈ G, Tr U p α t) := by
  have hO := aleph1In_mem (M := M.carrier)
  have hw := omega_mem (M := M.carrier)
  have hZ := prod_mem hO (CaptureVertices.funs_mem (zfNat_mem_omega m) hI)
  have hl : ∀ c ∈ [W, d, ZFSet.omega], c ∈ M.carrier := by simp [hO, hd, hw]
  obtain ⟨U, hU, hm, -, he⟩ := h.tests hZ hl delta0_alignmentTest
  refine ⟨U, hU, hm, fun α hα t ht G hG ↦ ?_⟩
  exact (alignmentTest_iff (P := P) ht G).symm.trans
    (he G hG _ (ZFSet.pair_mem_prod.mpr ⟨hα, ZFSet.mem_funs.mpr ht⟩))

end TopologyByExample.Forcing.PnRows
