/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Cardinals.StandardOrdered
public import TopologyByExample.Cardinals.StandardLines
import TopologyByExample.Crosswalk.AssertDecl

/-!
# Two closed orders of cardinality continuum-successor

The initial ordinal of cardinality 𝔠⁺ and the long ray of this length
both have cofinality 𝔠⁺. Their final points and cellular families give
matching lower bounds.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public noncomputable section

open Cardinal Set Topology

namespace TopologyByExample.Cardinals.Standard

open ClosedOrdinalCPlus

/-- A subset of size κ⁺ in a linear order whose closed initial segments have
size at most κ must be cofinal, so the whole order has size κ⁺. -/
theorem mk_of_small_initial_segments {X : Type} [LinearOrder X] {κ : Cardinal}
    (hk : ℵ₀ ≤ κ) (h : κ < #X) (hs : ∀ x : X, #(Iic x) ≤ κ) :
    #X = Order.succ κ := by
  refine le_antisymm ?_ (Order.succ_le_of_lt h)
  obtain ⟨S, he⟩ := le_mk_iff_exists_set.mp (Order.succ_le_of_lt h)
  have hn : ¬ BddAbove S := by
    rintro ⟨x, hx⟩
    exact (Order.lt_succ κ).not_ge (he.symm.trans_le ((mk_le_mk_of_subset hx).trans (hs x)))
  have hu : (⋃ s : S, Iic s.val) = Set.univ := by
    refine eq_univ_of_forall fun x ↦ ?_
    obtain ⟨s, hs, hx⟩ := not_bddAbove_iff.mp hn x
    exact mem_iUnion.mpr ⟨⟨s, hs⟩, hx.le⟩
  rw [← mk_univ, ← hu]
  exact (mk_iUnion_le _).trans ((mul_le_mul' he.le
    ((ciSup_le' fun s : S ↦ hs s.val).trans (Order.le_succ _))).trans_eq
    (mul_eq_self (hk.trans (Order.le_succ _))))

/-- Cellular families transfer along open embeddings. -/
theorem cellularity_le_of_openEmbedding {X Y : Type} [TopologicalSpace X] [TopologicalSpace Y]
    {f : X → Y} (hf : IsOpenEmbedding f) : cellularity X ≤ cellularity Y := by
  rw [cellularity_le_iff (aleph0_le_cellularity _)]
  intro U ho hd
  refine mk_le_cellularity_of_pairwise (fun u : U ↦ f '' u.val)
    (fun u ↦ hf.isOpenMap _ (ho _ u.property).1)
    (fun u ↦ (ho _ u.property).2.image _) ?_
  intro u v h
  exact disjoint_image_of_injective hf.injective
    (hd u.property v.property (fun he ↦ h (Subtype.ext he)))

/-- The ordered set of indices has size continuum-successor. -/
theorem mk_cPlus : #CPlus = Order.succ 𝔠 :=
  mk_of_small_initial_segments aleph0_lt_continuum.le
    (lt_of_not_ge CPlus.not_card_le_continuum) CPlus.card_Iic_le_continuum

private theorem aleph0_le_succC : ℵ₀ ≤ Order.succ (𝔠 : Cardinal.{0}) :=
  aleph0_lt_continuum.le.trans (Order.le_succ _)

/-- Adding a final point leaves the size unchanged. -/
theorem mk_closedOrdinalCPlus : #ClosedOrdinalCPlus.Space = Order.succ 𝔠 := by
  change #(Option CPlus) = _
  rw [mk_option, mk_cPlus, add_eq_max aleph0_le_succC, max_eq_left (one_le_aleph0.trans
    aleph0_le_succC)]

/-- Each successor ordinal is an isolated point. -/
theorem cellularity_closedOrdinalCPlus : Order.succ 𝔠 ≤ cellularity ClosedOrdinalCPlus.Space := by
  rw [← mk_cPlus]
  refine le_trans ?_ (cellularity_le_of_openEmbedding WithTop.isOpenEmbedding_coe)
  refine mk_le_cellularity_of_isolated Order.succ_injective ?_
  intro a
  have he : ({Order.succ a} : Set CPlus) = Ioo a (Order.succ (Order.succ a)) := by
    ext x
    rw [mem_singleton_iff, mem_Ioo, Order.lt_succ_iff, ← Order.succ_le_iff]
    exact ⟨fun h ↦ ⟨h.ge, h.le⟩, fun h ↦ le_antisymm h.2 h.1⟩
  rw [he]
  exact isOpen_Ioo

private theorem ordinal_lower :
    Order.succ 𝔠 ≤ piCharacter ClosedOrdinalCPlus.Space ∧
    Order.succ 𝔠 ≤ tightness ClosedOrdinalCPlus.Space ∧
    Order.succ 𝔠 ≤ pseudocharacter ClosedOrdinalCPlus.Space :=
  withTop_lower fun _ hs ↦ CPlus.bddAbove_of_card_le_continuum (Order.lt_succ_iff.mp hs)

theorem piCharacter_closedOrdinalCPlus : Order.succ 𝔠 ≤ piCharacter ClosedOrdinalCPlus.Space :=
  ordinal_lower.1

theorem tightness_closedOrdinalCPlus : Order.succ 𝔠 ≤ tightness ClosedOrdinalCPlus.Space :=
  ordinal_lower.2.1

theorem pseudocharacter_closedOrdinalCPlus :
    Order.succ 𝔠 ≤ pseudocharacter ClosedOrdinalCPlus.Space := ordinal_lower.2.2

open ClosedLongRayCPlus

/-- The interval factor and the final point leave the cardinality unchanged. -/
theorem mk_closedLongRayCPlus : #ClosedLongRayCPlus.Space = Order.succ 𝔠 := by
  change #(Option (CPlus × Ico (0 : ℝ) 1)) = _
  rw [mk_option, mk_prod, lift_id, lift_id, mk_cPlus, mk_Ico_real zero_lt_one,
    Cardinal.mul_eq_left aleph0_le_succC (Order.le_succ _)
      (ne_of_gt (zero_lt_one.trans (one_lt_aleph0.trans aleph0_lt_continuum))),
    add_eq_max aleph0_le_succC,
    max_eq_left (one_le_aleph0.trans aleph0_le_succC)]

/-- An open interval in each vertical fibre supplies a cellular family. -/
theorem cellularity_closedLongRayCPlus : Order.succ 𝔠 ≤ cellularity ClosedLongRayCPlus.Space := by
  rw [← mk_cPlus]
  refine le_trans ?_ (cellularity_le_of_openEmbedding WithTop.isOpenEmbedding_coe)
  let a : Ico (0 : ℝ) 1 := ⟨0, by norm_num⟩
  let b : Ico (0 : ℝ) 1 := ⟨1 / 2, by norm_num⟩
  let c : Ico (0 : ℝ) 1 := ⟨3 / 4, by norm_num⟩
  exact mk_le_cellularity_lex (a := a) (b := b) (c := c)
    (show (0 : ℝ) < 1 / 2 by norm_num) (show (1 : ℝ) / 2 < 3 / 4 by norm_num)

private theorem long_lower :
    Order.succ 𝔠 ≤ piCharacter ClosedLongRayCPlus.Space ∧
    Order.succ 𝔠 ≤ tightness ClosedLongRayCPlus.Space ∧
    Order.succ 𝔠 ≤ pseudocharacter ClosedLongRayCPlus.Space := by
  apply withTop_lower
  intro S hs
  obtain ⟨a, ha⟩ := CPlus.bddAbove_of_card_le_continuum
    (S := (fun p : LongRayCPlus ↦ (ofLex p).1) '' S)
    (mk_image_le.trans (Order.lt_succ_iff.mp hs))
  refine ⟨toLex (Order.succ a, (ofLex (⊥ : LongRayCPlus)).2), fun x hx ↦ ?_⟩
  obtain ⟨⟨b, t⟩, rfl⟩ := toLex.surjective x
  exact Prod.Lex.toLex_le_toLex.mpr (Or.inl ((ha (mem_image_of_mem _ hx)).trans_lt
    (Order.lt_succ a)))

theorem piCharacter_closedLongRayCPlus : Order.succ 𝔠 ≤ piCharacter ClosedLongRayCPlus.Space :=
  long_lower.1

theorem tightness_closedLongRayCPlus : Order.succ 𝔠 ≤ tightness ClosedLongRayCPlus.Space :=
  long_lower.2.1

theorem pseudocharacter_closedLongRayCPlus :
    Order.succ 𝔠 ≤ pseudocharacter ClosedLongRayCPlus.Space := long_lower.2.2

/-- Compact Hausdorffness bounds the weight by the cardinality. -/
theorem weight_closedOrdinalCPlus : weight ClosedOrdinalCPlus.Space ≤ Order.succ 𝔠 := by
  let := ClosedOrdinalCPlus.compactSpace
  exact (weight_le_networkWeight_of_compact _).trans ((networkWeight_le_card _).trans
    ((card_le_iff aleph0_le_succC).mpr mk_closedOrdinalCPlus.le))

/-- Compact Hausdorffness bounds the weight by the cardinality. -/
theorem weight_closedLongRayCPlus : weight ClosedLongRayCPlus.Space ≤ Order.succ 𝔠 := by
  let := ClosedLongRayCPlus.compactSpace
  exact (weight_le_networkWeight_of_compact _).trans ((networkWeight_le_card _).trans
    ((card_le_iff aleph0_le_succC).mpr mk_closedLongRayCPlus.le))

assert_standard_axioms mk_closedOrdinalCPlus
assert_standard_axioms cellularity_closedOrdinalCPlus
assert_standard_axioms pseudocharacter_closedOrdinalCPlus
assert_standard_axioms mk_closedLongRayCPlus
assert_standard_axioms cellularity_closedLongRayCPlus
assert_standard_axioms pseudocharacter_closedLongRayCPlus

end TopologyByExample.Cardinals.Standard
