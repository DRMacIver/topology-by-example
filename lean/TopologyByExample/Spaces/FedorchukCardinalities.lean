/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.CompactHausdorffBatch6Efimov
public import TopologyByExample.Spaces.CompactHausdorffBatch7Track1
public import TopologyByExample.Spaces.CompactHausdorffBatch8EfimovDiversity2
public import TopologyByExample.Theorems.CompactHausdorffCore
public import TopologyByExample.Theorems.LeafBundle033
import all TopologyByExample.Spaces.CompactHausdorffBatch6Efimov
import all TopologyByExample.Spaces.CompactHausdorffBatch7Track1
import all TopologyByExample.Spaces.CompactHausdorffBatch8EfimovDiversity2

/-!
# The size of duplicates and cones formed from the Fedorchuk compacta

The Fedorchuk compacta have weight at most `𝔠`, so they have at most `2 ^ 𝔠` points, and the same
holds for the duplicates, products and cones formed from them. The cone over the Stone space of
the measure algebra on `{0, 1} ^ (2 ^ 𝔠)` contains that Stone space, so it has more points.

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver.
-/

public section

open Set Topology Cardinal

namespace TopologyByExample

open OrdinalCombinatorics CompactHausdorff

private theorem mk_prod_le {X Y : Type} (hX : #X ≤ 2 ^ 𝔠) (hY : #Y ≤ 2 ^ 𝔠) :
    #(X × Y) ≤ 2 ^ 𝔠 := by
  rw [mk_prod, lift_id, lift_id]
  exact (mul_le_mul' hX hY).trans
    (mul_eq_self (aleph0_le_continuum.trans (cantor _).le)).le

private theorem mk_duplicate_le {X : Type} (hX : #X ≤ 2 ^ 𝔠) :
    #(AlexandroffDuplicate X) ≤ 2 ^ 𝔠 :=
  mk_prod_le hX (mk_le_aleph0.trans (aleph0_le_continuum.trans (cantor _).le))

private theorem mk_cone_le {X Y : Type} {y₀ : Y} (hX : #X ≤ 2 ^ 𝔠) (hY : #Y ≤ 2 ^ 𝔠) :
    #(PointedCone X Y y₀) ≤ 2 ^ 𝔠 := by
  have h : ℵ₀ ≤ (2 : Cardinal.{0}) ^ 𝔠 := aleph0_le_continuum.trans (cantor _).le
  change #(Option (X × {y : Y // y ≠ y₀})) ≤ 2 ^ 𝔠
  rw [mk_option]
  exact (add_le_add (mk_prod_le hX ((mk_subtype_le _).trans hY)) le_rfl).trans
    (add_one_eq h).le

private theorem mk_stalkDuplicate_le {X Y : Type} {S : Set X} {p₀ : Y} (hX : #X ≤ 2 ^ 𝔠)
    (hY : #Y ≤ 2 ^ 𝔠) : #(StalkDuplicate X S Y p₀) ≤ 2 ^ 𝔠 := by
  have h : ℵ₀ ≤ (2 : Cardinal.{0}) ^ 𝔠 := aleph0_le_continuum.trans (cantor _).le
  change #(X ⊕ (S × {y : Y // y ≠ p₀})) ≤ 2 ^ 𝔠
  rw [mk_sum, lift_id, lift_id]
  exact (add_le_add hX (mk_prod_le ((mk_set_le _).trans hX) ((mk_subtype_le _).trans hY))).trans
    (add_eq_self h).le

private theorem mk_fedorchuk_le (h : Diamond) : #(Fedorchuk.Space h) ≤ 2 ^ 𝔠 := by
  have := Fedorchuk.weightAtMostContinuum (h := h)
  have : T2Space (Fedorchuk.Space h) := Fedorchuk.t2Space
  exact weightAtMostContinuum_t0_cardinalityAtMostTwoToContinuum

private theorem mk_connectedFedorchuk_le (h : Diamond) :
    #(ConnectedFedorchuk.Space h) ≤ 2 ^ 𝔠 := by
  have := ConnectedFedorchuk.weightAtMostContinuum (h := h)
  have : T2Space (ConnectedFedorchuk.Space h) := ConnectedFedorchuk.t2Space
  exact weightAtMostContinuum_t0_cardinalityAtMostTwoToContinuum

private theorem mk_ord_le (h : Diamond) : #(EfimovNonTightOrd.Space h) ≤ 2 ^ 𝔠 := by
  have := EfimovNonTightOrd.weightAtMostContinuum (h := h)
  have : T2Space (EfimovNonTightOrd.Space h) := EfimovNonTightOrd.t2Space
  exact weightAtMostContinuum_t0_cardinalityAtMostTwoToContinuum

/-- The Alexandroff duplicate of Fedorchuk's compactum has at most `2 ^ 𝔠` points. -/
theorem FedorchukDuplicate.mk_le {h : Diamond} : #(Space h) ≤ 2 ^ 𝔠 :=
  mk_duplicate_le (mk_fedorchuk_le h)

/-- The Alexandroff duplicate of the connected Fedorchuk compactum has at most `2 ^ 𝔠` points. -/
theorem ConnectedFedorchukDuplicate.mk_le {h : Diamond} : #(Space h) ≤ 2 ^ 𝔠 :=
  mk_duplicate_le (mk_connectedFedorchuk_le h)

/-- The full stalk duplicate of the connected Fedorchuk compactum has at most `2 ^ 𝔠` points. -/
theorem FedorchukStalkDupFull.mk_le {h : Diamond} : #(Space h) ≤ 2 ^ 𝔠 :=
  mk_stalkDuplicate_le (mk_connectedFedorchuk_le h) (mk_connectedFedorchuk_le h)

/-- The product of the duplicate of the ordered Efimov compactum with Fedorchuk's compactum has at
most `2 ^ 𝔠` points. -/
theorem EfimovNonTightOrdADProdZd.mk_le {h : Diamond} : #(Space h) ≤ 2 ^ 𝔠 :=
  mk_prod_le (mk_duplicate_le (mk_ord_le h)) (mk_fedorchuk_le h)

/-- The product of the duplicate of the ordered Efimov compactum with the connected Fedorchuk
compactum has at most `2 ^ 𝔠` points. -/
theorem EfimovNonTightOrdADProdConn.mk_le {h : Diamond} : #(Space h) ≤ 2 ^ 𝔠 :=
  mk_prod_le (mk_duplicate_le (mk_ord_le h)) (mk_connectedFedorchuk_le h)

/-- The cone over the duplicate of the ordered Efimov compactum has at most `2 ^ 𝔠` points. -/
theorem EfimovNonTightOrdADCone.mk_le {h : Diamond} : #(Space h) ≤ 2 ^ 𝔠 :=
  mk_cone_le (mk_duplicate_le (mk_ord_le h)) (mk_connectedFedorchuk_le h)

/-- The cone over the Stone space of the measure algebra on `{0, 1} ^ (2 ^ 𝔠)` has more than
`2 ^ 𝔠` points. -/
theorem FedorchukConeMeasureAlgebraTwoToC.not_mk_le {h : Diamond} :
    ¬ #(Space h) ≤ 2 ^ 𝔠 := fun hle ↦ by
  obtain ⟨y, hy⟩ := exists_ne (fedBasePt h)
  refine CardinalityOnlyMainClosures.measureAlgebraTwoToC_not_cardinalityAtMostTwoToC
    (le_trans ?_ hle)
  exact mk_le_of_injective (f := fun x : MeasureAlgebraTwoToC.Space ↦
    (some (x, ⟨y, hy⟩) : Option (MeasureAlgebraTwoToC.Space ×
      {y : ConnectedFedorchuk.Space h // y ≠ fedBasePt h})))
    fun x x' hx ↦ congrArg Prod.fst (Option.some_injective _ hx)

end TopologyByExample
