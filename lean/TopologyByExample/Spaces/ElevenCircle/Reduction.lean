/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Slices.FiniteT0.BundlePart11
public import TopologyByExample.Slices.FiniteT0.PromotedCorePart01

/-!
# Reducing the order complex of the eleven-point fixed-point space

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

public noncomputable section

namespace TopologyByExample.FinitePoset.ElevenCircle

open Set Topology McCord McCord.Realization Pi1Cert.Examples

private theorem contractible_upper {c : Code} {ups : List ℕ} (hu : c.upsOK ups = true)
    (p q : c.Space) (m : ℕ) (steps : List (ℕ × ℕ))
    (hm : ∀ x : c.Space, x ∈ c.maskSet m ↔ p < x)
    (hd : c.checkDismantle ups m steps (2 ^ q.val) = true) :
    ContractibleSpace (OfFinite (Ioi p)) := by
  have h := Code.dismantles_of_checkDismantle hu _ _ _ hd
  rw [Code.maskSet_two_pow] at h
  have hs : Ioi p = ↑(c.maskSet m) := Set.ext fun x ↦ (hm x).symm
  rw [hs]
  have := h.contractibleSpace
  have : ContractibleSpace (WithUpperSet ↥(c.maskSet m)) :=
    (Homeomorph.contractibleSpace_iff
      (homeomorphOfOrderEquiv WithUpperSet.toUpperSet (fun _ _ ↦ Iff.rfl))).mp this
  let : Fintype ↥(c.maskSet m) := Fintype.ofFinite _
  exact contractibleSpace_of_upperSet

/-- If the strict upper set of one point dismantles and its complement dismantles
to a prescribed suborder, the two order complexes are homotopy equivalent. -/
theorem reduction {c d : Code} {ups : List ℕ} (hu : c.upsOK ups = true)
    (p q : c.Space) (u m k : ℕ) (s t : List (ℕ × ℕ)) (emb : List ℕ)
    (hu' : ∀ x : c.Space, x ∈ c.maskSet u ↔ p < x)
    (hs : c.checkDismantle ups u s (2 ^ q.val) = true)
    (hm : ∀ x : c.Space, x ∈ c.maskSet m ↔ x ≠ p)
    (ht : c.checkDismantle ups m t k = true)
    (he : c.embedCheck d emb k = true) :
    Nonempty (ContinuousMap.HomotopyEquiv (OfFinite c.Space) (OfFinite d.Space)) := by
  let e := homotopyEquivDeleteOfContractibleUpper p (contractible_upper hu p q u s hu' hs)
  have h : ({p}ᶜ : Set c.Space) = ↑(c.maskSet m) := Set.ext fun x ↦ (hm x).symm
  obtain ⟨a, ha⟩ := Code.exists_equiv_of_embedCheck he
  refine ⟨e.trans ?_⟩
  rw [h]
  have hd := Code.dismantles_of_checkDismantle hu _ _ _ ht
  let b := (finsetCoeHomeomorph (c.maskSet m)).toHomotopyEquiv.trans
    (hd.homotopyEquiv.trans (homeomorphOfOrderEquiv a ha).symm.toHomotopyEquiv)
  let : Fintype ↥(c.maskSet m) := Fintype.ofFinite _
  let : Fintype d.Space := Fintype.ofFinite _
  exact homotopyEquivOfUpperSet
    ((Topology.IsUpperSet.WithUpperSetHomeomorph (α := ↥(c.maskSet m))).toHomotopyEquiv.trans
      (b.trans (Topology.IsUpperSet.WithUpperSetHomeomorph (α := d.Space)).symm.toHomotopyEquiv))

/-- The point deleted first is 1. The remaining space dismantles onto 0, 3, 9 and 10. -/
theorem reduces :
    Nonempty (ContinuousMap.HomotopyEquiv (OfFinite fppCircleElevenCode.Space)
      (OfFinite circle4Code.Space)) :=
  reduction (ups := [1841, 1986, 1876, 1960, 1808, 800, 1344, 1664, 256, 512, 1024])
    (by decide +kernel) ⟨1, by decide⟩ ⟨10, by decide⟩ 1984 2045 1545
    [(8, 6), (6, 10), (9, 7), (7, 10)]
    [(6, 2), (2, 4), (4, 0), (7, 3), (8, 5), (5, 9)] [0, 3, 9, 10]
    (by decide +kernel) (by decide +kernel) (by decide +kernel)
    (by decide +kernel) (by decide +kernel)

end TopologyByExample.FinitePoset.ElevenCircle
