/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Cardinals.StandardOrdinalFan
public import TopologyByExample.Cardinals.StandardFanFalse
public import TopologyByExample.Cardinals.Bridges
import TopologyByExample.Crosswalk.AssertDecl

/-!
# Character and weight of the ordinal fan

At the true apex each neighbourhood covers a final rectangle of the grid.
Otherwise arbitrarily high rows would omit unbounded sets of ranks.
A simultaneous limit of those ranks would give arbitrarily high omissions
on a true column. The bounded part of the fibre is compact, so a finite
union of members of a fixed base suffices there.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public noncomputable section

open Set Cardinal Topology TopologicalSpace Order

namespace TopologyByExample.Cardinals.Standard

namespace OrdinalFanOrder

open VaughanSpace OrdinalFan OmegaOne

/-- Countably many unbounded sets approach a common countable limit from below. -/
private theorem common_limit (A : ℕ → Set OmegaOne) (ha : ∀ i, ¬ BddAbove (A i)) :
    ∃ μ, IsSuccLimit μ ∧ ∀ i, ∀ b < μ, ∃ a ∈ A i, b < a ∧ a < μ := by
  choose f hf using fun i ↦ not_bddAbove_iff.mp (ha i)
  have step (n : ℕ) (x : OmegaOne) : ∃ y : OmegaOne, x < y ∧ ∀ i ≤ n, f i x ≤ y := by
    obtain ⟨y, hy⟩ := bddAbove_of_countable
      ((to_countable (Iic n)).image (fun i ↦ f i x))
    have h (i) (hi : i ≤ n) : f i x ≤ y := hy (mem_image_of_mem _ hi)
    exact ⟨y, (hf n x).2.trans_le (h n le_rfl), h⟩
  choose g hg h' using step
  let t (n : ℕ) : OmegaOne := Nat.rec ⊥ g n
  have hm : StrictMono t := strictMono_nat_of_lt_succ fun n ↦ hg n (t n)
  let μ := ⨆ n, t n
  have hle (n : ℕ) : t n ≤ μ := le_ciSup (bddAbove_of_countable (countable_range _)) n
  have hlt (n : ℕ) : t n < μ := (hm n.lt_succ_self).trans_le (hle (n + 1))
  refine ⟨μ, ⟨not_isMin_of_lt (hlt 0), isSuccPrelimit_iff_succ_lt.mpr ?_⟩, ?_⟩
  · intro b hb
    obtain ⟨n, hn⟩ := exists_lt_of_lt_ciSup hb
    exact (succ_le_of_lt hn).trans_lt (hlt n)
  intro i b hb
  obtain ⟨n, hn⟩ := exists_lt_of_lt_ciSup hb
  let m := max i n
  exact ⟨f i (t m), (hf _ _).1, (hn.trans_le (hm.monotone (le_max_right i n))).trans
    (hf i (t m)).2, (h' m (t m) i (le_max_left _ _)).trans_lt (hlt (m + 1))⟩

/-- Neighbourhoods of the true apex contain a final rectangle. -/
theorem final_rectangle {U : Set OrdinalFan} (hu : IsOpen U) (hx : apex true ∈ U) :
    ∃ b : OmegaOne, ∃ n : ℕ, ∀ a > b, ∀ i ≥ n, grid a i ∈ U := by
  let A (i : ℕ) := {a : OmegaOne | grid a i ∉ U}
  suffices ∃ n, ∀ i ≥ n, BddAbove (A i) by
    obtain ⟨n, hn⟩ := this
    choose d hd using fun i : Ici n ↦ hn i.val i.property
    obtain ⟨b, hb⟩ := bddAbove_of_countable (countable_range d)
    exact ⟨b, n, fun a ha i hi ↦ by_contra fun h ↦
      ha.not_ge ((hd (⟨i, hi⟩ : Ici n) h).trans (hb (mem_range_self _)))⟩
  by_contra! h
  choose r hr hb using h
  obtain ⟨μ, hμ, hl⟩ := common_limit (A ∘ r) hb
  have ho := hu.preimage continuous_collapse
  obtain ⟨k, hk, hs⟩ := (hasBasis_nhds _).mem_iff.mp
    (ho.mem_nhds (show top μ hμ true ∈ collapse ⁻¹' U from hx))
  let i := r k.2
  have hm : pt μ i ∈ collapse ⁻¹' U :=
    hs ⟨hk.lt hμ, le_rfl, colour_pt_of_isSuccLimit hμ, hr k.2⟩
  obtain ⟨l, h, hs⟩ := (hasBasis_nhds _).mem_iff.mp (ho.mem_nhds hm)
  obtain ⟨a, ha, h₁, h₂⟩ := hl k.2 l.1 (h.lt hμ)
  exact ha (hs (show pt a i ∈ basic (pt μ i) l from
    ⟨a, rfl, fun _ ↦ ⟨h₁, h₂.le⟩, fun hn ↦ (hn hμ).elim⟩))

private def finalPart (b : OmegaOne) (n : ℕ) : Set VaughanSpace :=
  {x | b < rank x} ∩ {x | OffStrip n x} ∩ {x | IsExtra false x}ᶜ

private theorem open_finalPart (b : OmegaOne) (n : ℕ) : IsOpen (finalPart b n) := by
  have ho : IsOpen {x | b < rank x} := by
    have he : {x | b < rank x} = {x | rank x ≤ b}ᶜ := by ext; simp
    rw [he]
    exact (isClosed_setOf_rank_le b).isOpen_compl
  refine (ho.inter (isOpen_iff_mem_nhds.mpr ?_)).inter (isClosed_setOf_isExtra _).isOpen_compl
  intro x hx
  exact (hasBasis_nhds _).mem_of_superset (isIndex_bot _ n)
    (fun _ h ↦ offStrip_of_mem_basic hx h)

private theorem cover_finalPart {U : Set OrdinalFan} (hx : apex true ∈ U)
    {b : OmegaOne} {n : ℕ} (h : ∀ a > b, ∀ i ≥ n, grid a i ∈ U) :
    finalPart b n ⊆ collapse ⁻¹' U := by
  rintro (⟨a, i⟩ | ⟨a, ha⟩ | ⟨a, ha, c⟩) ⟨⟨hb, hn⟩, he⟩
  · exact h a hb i hn
  · change tipColour a ≠ false at he
    simpa [collapse, Bool.eq_true_of_not_eq_false he] using hx
  · change c ≠ false at he
    simpa [collapse, Bool.eq_true_of_not_eq_false he] using hx

private theorem fibre_apex (x : VaughanSpace) : collapse x = apex true ↔ IsExtra true x := by
  cases x <;> simp [collapse, IsExtra]

private theorem small_basis : ∃ B : Set (Set VaughanSpace), IsTopologicalBasis B ∧ #B ≤ ℵ₁ :=
  (weight_le_iff aleph0_lt_aleph_one.le).mp (weight_le_of_card_character
    ((card_le_iff aleph0_lt_aleph_one.le).mpr mk_vaughan.le)
    ((character_eq_aleph0_iff.mpr inferInstance).trans_le aleph0_lt_aleph_one.le))

private theorem local_le_of_fibre {x : OrdinalFan} (D : Set (Set VaughanSpace))
    (hd : #D ≤ ℵ₁) (h : ∀ U : Set OrdinalFan, IsOpen U → x ∈ U →
      ∃ V ∈ D, IsOpen V ∧ collapse ⁻¹' {x} ⊆ V ∧ V ⊆ collapse ⁻¹' U) :
    localCharacter OrdinalFan x ≤ ℵ₁ := by
  let C := {V ∈ D | IsOpen V ∧ collapse ⁻¹' {x} ⊆ V}
  let q (V : Set VaughanSpace) := (collapse '' Vᶜ)ᶜ
  refine (localCharacter_le_of_basis (B := q '' C) ?_ ?_).trans
    (mk_image_le.trans ((mk_le_mk_of_subset (show C ⊆ D from fun _ h ↦ h.1)).trans hd))
  · rintro _ ⟨V, h, rfl⟩
    refine ⟨(isClosedMap_collapse _ h.2.1.isClosed_compl).isOpen_compl, ?_⟩
    rintro ⟨y, hy, he⟩
    exact hy (h.2.2 he)
  · intro U hu hx
    obtain ⟨V, hv, ho, hs, he⟩ := h U hu hx
    refine ⟨q V, mem_image_of_mem _ (show V ∈ C from ⟨hv, ho, hs⟩), ?_⟩
    intro y hy
    obtain ⟨z, rfl⟩ := surjective_collapse y
    exact he (by_contra fun hz ↦ hy ⟨z, hz, rfl⟩)

theorem localCharacter_grid (a : OmegaOne) (i : ℕ) :
    localCharacter OrdinalFan (grid a i) ≤ ℵ₁ := by
  obtain ⟨B, hb, hs⟩ := small_basis
  refine local_le_of_fibre B hs fun U hu hx ↦ ?_
  obtain ⟨V, hv, h, hV⟩ := hb.exists_subset_of_mem_open
    (show pt a i ∈ collapse ⁻¹' U from hx) (hu.preimage continuous_collapse)
  refine ⟨V, hv, hb.isOpen hv, ?_, hV⟩
  have he : collapse ⁻¹' {grid a i} = {pt a i} := by
    ext x
    cases x <;> simp [collapse]
  rwa [he, singleton_subset_iff]

theorem localCharacter_true : localCharacter OrdinalFan (apex true) ≤ ℵ₁ := by
  classical
  obtain ⟨B, hb, hs⟩ := small_basis
  let Y (p : OmegaOne × ℕ × Finset B) : Set VaughanSpace :=
    finalPart p.1 p.2.1 ∪ ⋃ j ∈ p.2.2, j.val
  refine local_le_of_fibre (range Y) (mk_range_le.trans ?_) ?_
  · have hf : #(Finset B) ≤ ℵ₁ := by
      cases finite_or_infinite B with
      | inl h => exact mk_le_aleph0.trans aleph0_lt_aleph_one.le
      | inr h => exact (mk_finset_of_infinite B).trans_le hs
    simp only [mk_prod, lift_id, mk_omegaOne, mk_nat]
    exact (mul_le_mul' le_rfl ((mul_le_mul' aleph0_lt_aleph_one.le hf).trans_eq
      (mul_eq_self aleph0_lt_aleph_one.le))).trans_eq (mul_eq_self aleph0_lt_aleph_one.le)
  intro U hu hx
  obtain ⟨b, n, hr⟩ := final_rectangle hu hx
  let S := {j : B | j.val ⊆ collapse ⁻¹' U}
  have hc := (isCompact_setOf_rank_le b).inter_right (isClosed_setOf_isExtra true)
  obtain ⟨F, hF, hf, hc⟩ := hc.elim_finite_subcover_image (b := S) (c := Subtype.val)
    (fun j _ ↦ hb.isOpen j.property) (by
      intro z hz
      obtain ⟨V, hv, h, hV⟩ := hb.exists_subset_of_mem_open
        (show z ∈ collapse ⁻¹' U from
          show collapse z ∈ U by rw [(fibre_apex z).mpr hz.2]; exact hx)
        (hu.preimage continuous_collapse)
      exact mem_iUnion₂.mpr ⟨⟨V, hv⟩, hV, h⟩)
  refine ⟨Y (b, n, hf.toFinset), mem_range_self _, (open_finalPart b n).union
    (isOpen_biUnion fun j _ ↦ hb.isOpen j.property), ?_, ?_⟩
  · intro z hz
    have he := (fibre_apex z).mp hz
    rcases le_or_gt (rank z) b with h | h
    · obtain ⟨j, hj, h⟩ := mem_iUnion₂.mp (hc ⟨h, he⟩)
      exact Or.inr (mem_iUnion₂.mpr ⟨j, hf.mem_toFinset.mpr hj, h⟩)
    refine Or.inl ⟨⟨h, ?_⟩, fun h' ↦ disjoint_left.mp disjoint_setOf_isExtra he h'⟩
    change OffStrip n z
    cases z with
    | pt => exact he.elim
    | tip | top => trivial
  · exact union_subset (cover_finalPart hx hr) (iUnion₂_subset fun j hj ↦
      hF (hf.mem_toFinset.mp hj))

end OrdinalFanOrder

open OrdinalFanOrder

/-- The threshold cofinality exactly measures character. -/
theorem character_ordinalFan : character OrdinalFan = ordinalFanCof := by
  rw [ordinalFanCof_eq]
  refine le_antisymm (max_le (aleph0_lt_aleph_one.le.trans uncountable_cof)
    (ciSup_le' ?_)) (localCharacter_false.ge.trans (localCharacter_le_character _))
  rintro (⟨a, i⟩ | ⟨c⟩)
  · exact (localCharacter_grid _ _).trans uncountable_cof
  cases c
  · exact localCharacter_false.le
  · exact localCharacter_true.trans uncountable_cof

/-- The space has only ℵ₁ points, so weight agrees with character. -/
theorem weight_ordinalFan : weight OrdinalFan = ordinalFanCof :=
  le_antisymm (weight_le_of_card_character
    ((card_le_iff (aleph0_lt_aleph_one.le.trans aleph_one_le_ordinalFanCof)).mpr
      (mk_ordinalFan.trans_le aleph_one_le_ordinalFanCof)) character_ordinalFan.le)
    (character_ordinalFan.ge.trans (character_le_weight _))

assert_standard_axioms character_ordinalFan
assert_standard_axioms weight_ordinalFan

end TopologyByExample.Cardinals.Standard
