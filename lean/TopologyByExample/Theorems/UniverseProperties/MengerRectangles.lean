/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.UniverseProperties.CompactSeparation
import TopologyByExample.Theorems.MengerProductReal
import TopologyByExample.Theorems.MillerProductHeight
import TopologyByExample.Theorems.FreeSelectionWords
import TopologyByExample.Theorems.LeafBundle006

/-!
# Menger products from compact separation

Compact separation of disjoint Menger sets implies the productivity of the Menger property.

Refine the covers of the product by open rectangles indexed in rows. Consider binary matrices
marking, from some row on, all the first-coordinate neighbourhoods of a single point with zero.
These matrices form a Menger space. So do the matrices marking the second-coordinate
neighbourhoods of a single point with one. The sets are disjoint since each row covers the
product. Cover the first set by fewer than `𝔡` compact sets missing the second. Close their
union downwards, ignoring finitely many initial rows. The resulting Menger set still misses
the second set, so we can cover the second set by fewer than `𝔡` compact sets missing this
enlargement. For any pair from the two covers, compactness bounds the column needed to find
a conflict arbitrarily far down the rows. A function exceeding each bound somewhere supplies
the desired finite selections.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public section

open Cardinal Set TopologicalSpace

namespace TopologyByExample.CoverGames

open CardinalCharacteristics SelectionPrinciples

namespace Rectangles

private abbrev MatrixSpace := ℕ × ℕ → Bool

variable {X Y : Type} [TopologicalSpace X] [TopologicalSpace Y]

private theorem refine_cover [Nonempty (X × Y)] [LindelofSpace (X × Y)]
    (W : ℕ → Set (X × Y)) (ho : ∀ k, IsOpen (W k)) (hc : ∀ p, ∃ k, p ∈ W k) :
    ∃ (U : ℕ → Set X) (V : ℕ → Set Y) (r : ℕ → ℕ),
      (∀ k, IsOpen (U k)) ∧ (∀ k, IsOpen (V k)) ∧ (∀ k, U k ×ˢ V k ⊆ W (r k)) ∧
      ∀ x y, ∃ k, x ∈ U k ∧ y ∈ V k := by
  choose i hi using hc
  choose U V hU hV hx hy hsub using fun p : X × Y ↦
    isOpen_prod_iff.mp (ho (i p)) p.1 p.2 (hi p)
  obtain ⟨t, ht, ht'⟩ := isLindelof_univ.elim_countable_subcover
    (fun p ↦ U p ×ˢ V p) (fun p ↦ (hU p).prod (hV p))
    (fun p _ ↦ mem_iUnion.mpr ⟨p, hx p, hy p⟩)
  obtain ⟨p⟩ : Nonempty (X × Y) := inferInstance
  obtain ⟨e, he⟩ := (ht.insert p).exists_eq_range (insert_nonempty _ _)
  refine ⟨U ∘ e, V ∘ e, i ∘ e, fun k ↦ hU _, fun k ↦ hV _, fun k ↦ hsub _, fun x y ↦ ?_⟩
  obtain ⟨q, hq, h⟩ := mem_iUnion₂.mp (ht' (mem_univ (x, y)))
  obtain ⟨k, rfl⟩ : q ∈ range e := he ▸ mem_insert_of_mem _ hq
  exact ⟨k, h⟩

private def marked (U : ℕ → ℕ → Set X) (b : Bool) : Set MatrixSpace :=
  {z | ∃ (n : ℕ) (x : X), ∀ j ≥ n, ∀ k, x ∈ U j k → z (j, k) = b}

private theorem marked_menger {U : ℕ → ℕ → Set X} (hU : ∀ j k, IsOpen (U j k)) (b : Bool)
    (hX : Wins .point .fin .sequence X) : Wins .point .fin .sequence (marked U b) := by
  let E (n : ℕ) : Set (X × MatrixSpace) :=
    {p | ∀ j ≥ n, ∀ k, p.1 ∈ U j k → p.2 (j, k) = b}
  have hE (n) : IsClosed (E n) := by
    have he : E n = ⋂ j ≥ n, ⋂ k, Prod.fst ⁻¹' (U j k)ᶜ ∪
        {p : X × MatrixSpace | p.2 (j, k) = b} := by
      ext p
      simp only [E, mem_ofPred_eq, mem_iInter, mem_union, mem_preimage, mem_compl_iff,
        imp_iff_not_or]
    rw [he]
    exact isClosed_iInter fun j ↦ isClosed_iInter fun _ ↦ isClosed_iInter fun k ↦
      ((hU j k).isClosed_compl.preimage continuous_fst).union
        (isClosed_eq ((continuous_apply (j, k)).comp continuous_snd) continuous_const)
  let f (n : ℕ) (p : E n) : marked U b := ⟨p.val.2, n, p.val.1, p.property⟩
  refine point_selection_of_iUnion_range f (fun _ ↦
    (continuous_snd.comp continuous_subtypeVal).subtype_mk _) ?_
      (fun n ↦ (SatX3.wins_prod_compact hX).closed_subspace (hE n))
  refine eq_univ_of_forall fun z ↦ ?_
  obtain ⟨n, x, hx⟩ := z.property
  exact mem_iUnion.mpr ⟨n, ⟨(x, z.val), hx⟩, rfl⟩

omit [TopologicalSpace X] [TopologicalSpace Y] in
private theorem marked_disjoint {U : ℕ → ℕ → Set X} {V : ℕ → ℕ → Set Y}
    (hc : ∀ n x y, ∃ k, x ∈ U n k ∧ y ∈ V n k) :
    Disjoint (marked U false) (marked V true) := by
  refine disjoint_left.mpr ?_
  rintro z ⟨n, x, hx⟩ ⟨m, y, hy⟩
  obtain ⟨k, h, h'⟩ := hc (max n m) x y
  exact Bool.false_ne_true ((hx _ (le_max_left ..) k h).symm.trans (hy _ (le_max_right ..) k h'))

private def conflict (n k : ℕ) : Set (MatrixSpace × MatrixSpace) :=
  ⋃ j ≥ n, {p | p.1 (j, k) = false ∧ p.2 (j, k) = true}

private theorem open_conflict (n k) : IsOpen (conflict n k) := by
  refine isOpen_iUnion fun j ↦ isOpen_iUnion fun _ ↦ ?_
  have hm (b : Bool) : IsOpen {z : MatrixSpace | z (j, k) = b} :=
    (isOpen_discrete ({b} : Set Bool)).preimage
      (show Continuous (fun z : MatrixSpace ↦ z (j, k)) from continuous_apply _)
  exact (hm false).prod (hm true)

private def lower (K : Set MatrixSpace) (n : ℕ) : Set MatrixSpace :=
  Prod.snd '' (Prod.fst ⁻¹' K ∩ (⋃ k, conflict n k)ᶜ)

private theorem compact_lower {K : Set MatrixSpace} (hK : IsCompact K) (n : ℕ) :
    IsCompact (lower K n) :=
  ((hK.isClosed.preimage continuous_fst).inter
    (isOpen_iUnion (open_conflict n)).isClosed_compl).isCompact.image continuous_snd

omit [TopologicalSpace Y] in
private theorem lower_disjoint {V : ℕ → ℕ → Set Y} {K : Set MatrixSpace}
    (h : Disjoint K (marked V true)) (n : ℕ) : Disjoint (lower K n) (marked V true) := by
  refine disjoint_left.mpr ?_
  rintro _ ⟨p, ⟨hp, hn⟩, rfl⟩ ⟨m, y, hy⟩
  refine disjoint_left.mp h hp ⟨max n m, y, fun j hj k hk ↦ Bool.eq_true_of_ne_false fun he ↦ ?_⟩
  exact hn (mem_iUnion.mpr ⟨k, mem_iUnion₂.mpr ⟨j, (le_max_left ..).trans hj, he,
    hy _ ((le_max_right ..).trans hj) k hk⟩⟩)

private theorem conflict_bound {K L : Set MatrixSpace} (hK : IsCompact K) (hL : IsCompact L)
    (n : ℕ) (hd : Disjoint L (lower K n)) :
    ∃ m, ∀ z ∈ K, ∀ w ∈ L, ∃ j ≥ n, ∃ k ≤ m, z (j, k) = false ∧ w (j, k) = true := by
  have hc (p : MatrixSpace × MatrixSpace) (hp : p ∈ K ×ˢ L) : ∃ k, p ∈ conflict n k := by
    by_contra h
    exact disjoint_left.mp hd hp.2 ⟨p, ⟨hp.1, fun hm ↦ h (mem_iUnion.mp hm)⟩, rfl⟩
  obtain ⟨m, hm⟩ := bound_open_hits (hK.prod hL) _ (open_conflict n) hc
  refine ⟨m, fun z hz w hw ↦ ?_⟩
  obtain ⟨k, hk, h⟩ := hm (z, w) ⟨hz, hw⟩
  obtain ⟨j, hj, he⟩ := mem_iUnion₂.mp h
  exact ⟨j, hj, k, hk, he⟩

private theorem select (hs : MengerCompactSeparation)
    {U : ℕ → ℕ → Set X} {V : ℕ → ℕ → Set Y} (hU : ∀ n k, IsOpen (U n k))
    (hV : ∀ n k, IsOpen (V n k)) (hc : ∀ n x y, ∃ k, x ∈ U n k ∧ y ∈ V n k)
    (hX : Wins .point .fin .sequence X) (hY : Wins .point .fin .sequence Y) :
    ∃ d : ℕ → ℕ, ∀ x y, ∃ n, ∃ k ≤ d n, x ∈ U n k ∧ y ∈ V n k := by
  classical
  have hB := marked_menger hV true hY
  obtain ⟨ι, K, hi, hK, hcov⟩ := hs.exists_hull (marked_menger hU false hX) hB
    (marked_disjoint hc)
  let P (p : ι × ℕ) := lower (K p.1) p.2
  have hp : #(ι × ℕ) < dominatingNumber := by
    rw [mk_prod, lift_id, lift_id, mk_nat]
    exact mul_lt_of_lt aleph0_lt_dominatingNumber.le hi aleph0_lt_dominatingNumber
  have hP := menger_of_small_compact_union (K := P) hp
    (fun p ↦ compact_lower (hK p.1).1 p.2)
  have hdis : Disjoint (marked V true) (⋃ p, P p) :=
    disjoint_iUnion_right.mpr fun p ↦ (lower_disjoint (hK p.1).2 p.2).symm
  obtain ⟨κ, L, hl, hL, hcov'⟩ := hs.exists_hull hB hP hdis
  choose f hf using fun (p : ι × κ) n ↦ conflict_bound (hK p.1).1 (hL p.2).1 n
    ((hL p.2).2.mono_right (subset_iUnion P (p.1, n)))
  have hsmall : #(ι × κ) < dominatingNumber := by
    rw [mk_prod, lift_id, lift_id]
    exact mul_lt_of_lt aleph0_lt_dominatingNumber.le hi hl
  obtain ⟨g, hg⟩ := exists_exceeding hsmall f
  refine ⟨fun j ↦ (Finset.range (j + 1)).sup g, fun x y ↦ ?_⟩
  let z (p : ℕ × ℕ) : Bool := decide (x ∉ U p.1 p.2)
  let w (p : ℕ × ℕ) : Bool := decide (y ∈ V p.1 p.2)
  have hz : z ∈ marked U false := ⟨0, x, fun _ _ _ hx ↦ decide_eq_false (not_not.mpr hx)⟩
  have hw : w ∈ marked V true := ⟨0, y, fun _ _ _ hy ↦ decide_eq_true hy⟩
  obtain ⟨i, hi⟩ := hcov z hz
  obtain ⟨l, hl⟩ := hcov' w hw
  obtain ⟨n, hn⟩ := hg (i, l)
  obtain ⟨j, hj, k, hk, he, he'⟩ := hf (i, l) n z hi w hl
  refine ⟨j, k, hk.trans (hn.le.trans (Finset.le_sup
    (Finset.mem_range.mpr (Nat.lt_succ_of_le hj)))), ?_, ?_⟩
  · simpa [z] using he
  · simpa [w] using he'

end Rectangles

/-- Compact separation of disjoint Menger subspaces implies Menger productivity. -/
theorem MengerCompactSeparation.mengerProductive (hs : MengerCompactSeparation) :
    MengerProductive := by
  intro X Y _ _ _ _ _ _ hx hy
  cases isEmpty_or_nonempty (X × Y)
  · exact SatX3.wins_of_countable
  let := metrizableSpaceMetric X
  let := metrizableSpaceMetric Y
  apply Miller.menger_of_increasing
  intro W ho hm hc
  choose U V r hU hV hsub hcov using fun n ↦ Rectangles.refine_cover (W n) (ho n) (hc n)
  obtain ⟨d, hd⟩ := Rectangles.select hs hU hV hcov hx hy
  refine ⟨fun n ↦ (Finset.range (d n + 1)).sup (r n), ?_⟩
  rintro ⟨x, y⟩
  obtain ⟨n, k, hk, h⟩ := hd x y
  exact ⟨n, hm n (Finset.le_sup (f := r n) (Finset.mem_range.mpr (Nat.lt_succ_of_le hk)))
    (hsub n k h)⟩

/-- With `𝔡 = 𝔠`, Menger productivity is equivalent to compact separation of disjoint Menger
sets. -/
theorem mengerProductive_iff_compactSeparation (hd : dominatingNumber = 𝔠) :
    MengerProductive ↔ MengerCompactSeparation :=
  ⟨fun hm ↦ hm.compactSeparation hd, fun hs ↦ hs.mengerProductive⟩

end TopologyByExample.CoverGames
