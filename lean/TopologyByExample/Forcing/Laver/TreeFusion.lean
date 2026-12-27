/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.ProperPreservation.TreeFusion
public import TopologyByExample.Forcing.Proper.LaverSlalom

/-!
# Laver forcing as a tree forcing with fusion orders

A Laver tree can be refined, keeping its `n`-th level, so that only countably many conditions of a
coloured antichain, with a bounded number of colours, remain compatible with it.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing

/-- Keep the protected nodes and narrow a predense antichain both to a countable
set of conditions and to a bounded list of colours. -/
theorem laver_narrow_antichain {M : Set ZFSet.{u}} [TransitiveModel M]
    {T A : ZFSet.{u}} (hT : IsLaverTree M T) (n : ℕ)
    (hA : A ∈ M) (ha : (laverPoset M).IsAntichain A)
    (hd : IsPredenseBelow (laverPoset M) A T)
    {ι : Type*} [Finite ι] (D : ι → ZFSet.{u}) (hD : ∀ i, D i ∈ M)
    (hs : ∀ i, D i ⊆ A) (hcov : ∀ a ∈ A, ∃ i, a ∈ D i) :
    ∃ S, LaverLeAt M (zfNat n) S T ∧
      ∃ C ∈ M, IsCountableIn M C ∧ ∃ f : Fin (laverWidth n) → ι,
        ∀ a ∈ A, (laverPoset M).Compat S a → a ∈ C ∧ ∃ j, a ∈ D (f j) := by
  let P := laverPoset M
  obtain ⟨U, hu, hut, hc⟩ := laver_axiomA_compat hT (zfNat_mem_omega n) hA ha
  have hle := laverPoset_le_iff.mpr ⟨hut.1, hut.2.1, hut.2.2.1⟩
  let Q (V) := ∃ i, IsPredenseBelow P (D i) V
  obtain ⟨S, hS, F, hF, hpred⟩ := laver_keep_pieces hut.1 n (P := Q) fun V hv _ hstem ↦ by
    refine laver_pure_predense (laverPoset_le_iff.mp hv).1 hstem D hD fun R hr ↦ ?_
    obtain ⟨a, ha, h⟩ := hd R ((hr.trans hv).trans hle)
    obtain ⟨i, hi⟩ := hcov a ha
    exact ⟨i, a, hi, h⟩
  choose f hf using fun i ↦ (hF i).2
  have hsu := laverPoset_le_iff.mpr ⟨hS.1, hS.2.1, hS.2.2.1⟩
  refine ⟨S, LaverLeAt.trans (zfNat_mem_omega n) hS hut, ZFSet.sep (fun a ↦ P.Compat U a) A,
    TransitiveModel.sep_mem_of_definable
      (((P.delta0_compat 0 1).spec hut.1.1).toDefinable.of_iff fun _ _ ↦ Iff.rfl) hA, hc, f, ?_⟩
  rintro a haA ⟨R, hr, hrs, hra⟩
  refine ⟨ZFSet.mem_sep.mpr ⟨haA, R, hr, hrs.trans hsu, hra⟩, ?_⟩
  obtain ⟨j, W, -, hwr, hwj⟩ := hpred R hrs
  obtain ⟨b, hb, V, hv, hvw, hvb⟩ := hf j W hwj
  have he : a = b := by
    by_contra hne
    exact ha.2 a haA b (hs _ hb) hne ⟨V, hv, (hvw.trans hwr).trans hra, hvb⟩
  exact ⟨j, he.symm ▸ hb⟩

/-- Bounded comparison of Laver conditions, uniform in the ambient model. -/
theorem exists_laverTreeTest :
    ∃ test : (ℕ → ZFSet.{u}) → Prop, PureDelta0 test ∧
      ∀ {N : Set ZFSet.{u}} [TransitiveModel N] {n R T : ZFSet.{u}},
        R ∈ (laverPoset N).P → T ∈ (laverPoset N).P →
        (test (treeParams n R T) ↔ LaverLeAt N n R T) := by
  have hraw := (PureDelta0.subset.{u} 0 1).and
    (PureDelta0.bex 1 ((pureDelta0_isLaverStem 3 2 0).and
      ((pureDelta0_isLaverStem 3 1 0).and
        (PureDelta0.ball 2 ((pureDelta0_mem_keepNodes 5 4 3 1 6 0).imp
          (PureDelta0.mem 0 2))))))
  exact ⟨_, hraw, fun {_} [_] {_ _ _} hr ht ↦ laverLeAt_iff_pureDelta0 hr ht⟩

/-- Laver forcing with its fusion orders. -/
@[instance_reducible] def laverTreeFusion : TreeFusion.{u} := by
  exact {
    poset := laverPoset
    leAt := fun N [_] ↦ LaverLeAt N
    le h := laverPoset_le_iff.mpr ⟨h.1, h.2.1, h.2.2.1⟩
    refl h := LaverLeAt.refl (mem_laverP.mp h)
    test := exists_laverTreeTest.choose
    pure := exists_laverTreeTest.choose_spec.1
    test_iff := exists_laverTreeTest.choose_spec.2
    fusion hs hf hd := laver_fusion hs hf hd
    width := laverWidth
    narrow := fun {_} [_] {_ _} hT n hA ha hd {_} [_] D ↦
      laver_narrow_antichain (mem_laverP.mp hT) n hA ha hd D
  }

end TopologyByExample.Forcing
