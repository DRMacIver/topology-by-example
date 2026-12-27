/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.Subspaces.BoundedSupport
public import TopologyByExample.Spaces.OmegaOne
import all TopologyByExample.Theorems.Subspaces.DiamondStar
import all TopologyByExample.Theorems.Subspaces.BoundedSupportBasis
import all TopologyByExample.Theorems.Subspaces.BoundedSupport
import Mathlib.Topology.Order.SuccPred

/-!
# A basis of comparisons in the countable power of ω₁

Use the set of coordinate values of a point as its support. An increase in
the supply of eligible basic neighborhoods between two cuts in a suitable
club requires a coordinate value between those cuts. The finite list of
lower bounds on high coordinates can be replaced by a single threshold.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

public section

open Set Order Topology TopologicalSpace
open scoped Cardinal Ordinal

namespace TopologyByExample.Subspaces

open OrdinalCombinatorics LindelofPieces SupportBounds

local notation "Ω" => OrdinalCombinatorics.OmegaOne

variable {Y : Type*} [TopologicalSpace Y] {e : Y → ℕ → Ω} {F : ℕ → Set Y}

namespace OrdinalPower

/-- The order topology on the countable ordinals used to index the club cuts. -/
noncomputable local instance ordinalTopology : TopologicalSpace Ω :=
  Preorder.topology Ω

local instance ordinalOrderTopology : OrderTopology Ω := ⟨rfl⟩

-- An even test gives an upper bound, an odd one a strict lower bound.
private def test (e : Y → ℕ → Ω) (t : Ω × ℕ) : Set Y :=
  if t.2 % 2 = 0 then {y | e y (t.2 / 2) ≤ t.1} else {y | t.1 < e y (t.2 / 2)}

private def box (e : Y → ℕ → Ω) (T : Tests) : Set Y :=
  ⋂ t ∈ T, test e t

omit [TopologicalSpace Y] in
private theorem upper (k : ℕ) (a : Ω) :
    test e (a, 2 * k) = {y | e y k ≤ a} := by
  simp only [test, show 2 * k % 2 = 0 by omega, ite_true, show 2 * k / 2 = k by omega]

omit [TopologicalSpace Y] in
private theorem lower (k : ℕ) (a : Ω) :
    test e (a, 2 * k + 1) = {y | a < e y k} := by
  simp only [test, show (2 * k + 1) % 2 ≠ 0 by omega, ite_false,
    show (2 * k + 1) / 2 = k by omega]

private theorem open_upper (he : Continuous e) (k : ℕ) (a : Ω) :
    IsOpen {y | e y k ≤ a} := by
  let : SuccOrder Ω := SuccOrder.ofLinearWellFoundedLT Ω
  exact (SuccOrder.isOpen_Iic (a := a)).preimage ((continuous_apply k).comp he)

private theorem clopen_test (he : Continuous e) (t : Ω × ℕ) : IsClopen (test e t) := by
  have h : IsClopen {y | e y (t.2 / 2) ≤ t.1} :=
    ⟨isClosed_Iic.preimage ((continuous_apply _).comp he), open_upper he _ _⟩
  unfold test
  split
  · exact h
  · convert h.compl using 1
    ext
    simp

private theorem basis (he : IsInducing e) {W : Set Y} (hw : IsOpen W) {x : Y} (hx : x ∈ W) :
    ∃ T : Tests, x ∈ box e T ∧ box e T ⊆ W := by
  classical
  obtain ⟨V, hv, rfl⟩ := he.isOpen_iff.mp hw
  obtain ⟨I, v, hi, hsub⟩ := isOpen_pi_iff.mp hv (e x) hx
  have ex (i) (h : i ∈ I) : ∃ T : Tests, x ∈ box e T ∧ ∀ y ∈ box e T, e y i ∈ v i := by
    by_cases hlo : ∃ a, a < e x i
    · obtain ⟨a, ha, hs⟩ :=
        exists_Ioc_subset_of_mem_nhds ((hi i h).1.mem_nhds (hi i h).2) hlo
      refine ⟨{(a, 2 * i + 1), (e x i, 2 * i)}, ?_, ?_⟩
      · simp [box, lower, upper, ha]
      · intro y hy
        apply hs
        simpa [box, lower, upper] using hy
    · refine ⟨{(e x i, 2 * i)}, by simp [box, upper], fun y hy ↦ ?_⟩
      have hle : e y i ≤ e x i := by simpa [box, upper] using hy
      rw [hle.antisymm (le_of_not_gt fun hlt ↦ hlo ⟨_, hlt⟩)]
      exact (hi i h).2
  choose! T hxT hT using ex
  refine ⟨I.biUnion T, mem_iInter₂.mpr fun t ht ↦ ?_, fun y hy ↦ hsub fun i h ↦ ?_⟩
  · obtain ⟨i, h, ht⟩ := Finset.mem_biUnion.mp ht
    exact mem_iInter₂.mp (hxT i h) t ht
  · exact hT i h y (mem_iInter₂.mpr fun t ht ↦ mem_iInter₂.mp hy t
      (Finset.mem_biUnion.mpr ⟨i, h, ht⟩))

private def raised (e : Y → ℕ → Ω) (T : Tests) (A : Finset ℕ) (b : Ω) :=
  box e T ∩ {y | ∀ k ∈ A, b < e y k}

omit [TopologicalSpace Y] in
private theorem lower_tests (T : Tests) (A : Finset ℕ) {a b : Ω}
    (ht : ∀ t ∈ T, t.1 < a) (hb : b < a) :
    ∃ K : Tests, (∀ t ∈ K, t.1 < a) ∧ box e K = raised e T A b := by
  classical
  refine ⟨T ∪ A.image (fun k ↦ (b, 2 * k + 1)), fun t h ↦ ?_, ?_⟩
  · rcases Finset.mem_union.mp h with h | h
    · exact ht t h
    obtain ⟨k, _, rfl⟩ := Finset.mem_image.mp h
    exact hb
  ext y
  constructor
  · intro h
    refine ⟨mem_iInter₂.mpr fun t ht ↦ mem_iInter₂.mp h t (Finset.mem_union_left _ ht),
      fun k hk ↦ ?_⟩
    have h' := mem_iInter₂.mp h _ (Finset.mem_union_right _
      (Finset.mem_image.mpr ⟨k, hk, rfl⟩))
    rwa [lower] at h'
  · rintro ⟨h, h'⟩
    refine mem_iInter₂.mpr fun t ht ↦ ?_
    rcases Finset.mem_union.mp ht with ht | ht
    · exact mem_iInter₂.mp h _ ht
    obtain ⟨k, hk, rfl⟩ := Finset.mem_image.mp ht
    rw [lower]
    exact h' k hk

-- If the interval is missed, every tested upper bound can be lowered
-- to a coordinate value below a. The remaining high tests are strict
-- lower bounds on coordinates at least b.
omit [TopologicalSpace Y] in
private theorem decompose {T : Tests} {x : Y} {a b : Ω}
    (hx : x ∈ box e T) (ht : ∀ t ∈ T, t.1 < b)
    (hgap : ¬∃ j ∈ range (e x), a ≤ j ∧ j < b) :
    ∃ L : Tests, (∀ t ∈ L, t.1 < a) ∧ x ∈ box e L ∧
      ∃ A : Finset ℕ, (∀ k ∈ A, b ≤ e x k) ∧ ∃ c, raised e L A c ⊆ box e T := by
  classical
  let U := (T.filter fun t ↦ t.2 % 2 = 0).image fun t ↦ (e x (t.2 / 2), t.2)
  let L := (T.filter fun t ↦ t.1 < a) ∪ U
  let A := (T.filter fun t ↦ a ≤ t.1 ∧ t.2 % 2 ≠ 0).image fun t ↦ t.2 / 2
  have hi (t) (h : t ∈ T) (hp : t.2 % 2 = 0) : e x (t.2 / 2) ≤ t.1 := by
    simpa only [test, hp, ite_true, mem_ofPred_eq] using mem_iInter₂.mp hx t h
  obtain ⟨c, hc⟩ := (T.image Prod.fst).finite_toSet.bddAbove
  refine ⟨L, fun t h ↦ ?_, mem_iInter₂.mpr fun t h ↦ ?_, A, fun k h ↦ ?_,
    c, fun y hy ↦ mem_iInter₂.mpr fun t h ↦ ?_⟩
  · rcases Finset.mem_union.mp h with h | h
    · exact (Finset.mem_filter.mp h).2
    obtain ⟨t, ht', rfl⟩ := Finset.mem_image.mp h
    obtain ⟨h, hp⟩ := Finset.mem_filter.mp ht'
    exact lt_of_not_ge fun hle ↦ hgap ⟨_, mem_range_self _, hle, (hi t h hp).trans_lt (ht t h)⟩
  · rcases Finset.mem_union.mp h with h | h
    · exact mem_iInter₂.mp hx t (Finset.mem_filter.mp h).1
    obtain ⟨t, ht', rfl⟩ := Finset.mem_image.mp h
    simp [test, (Finset.mem_filter.mp ht').2]
  · obtain ⟨t, ht', rfl⟩ := Finset.mem_image.mp h
    obtain ⟨h, hle, hp⟩ := Finset.mem_filter.mp ht'
    have hx' : t.1 < e x (t.2 / 2) := by
      simpa only [test, hp, ite_false, mem_ofPred_eq] using mem_iInter₂.mp hx t h
    exact le_of_not_gt fun hlt ↦ hgap ⟨_, mem_range_self _, (hle.trans hx'.le), hlt⟩
  · by_cases hlow : t.1 < a
    · exact mem_iInter₂.mp hy.1 t (Finset.mem_union_left _ (Finset.mem_filter.mpr ⟨h, hlow⟩))
    by_cases hp : t.2 % 2 = 0
    · have hU : (e x (t.2 / 2), t.2) ∈ U :=
        Finset.mem_image.mpr ⟨t, Finset.mem_filter.mpr ⟨h, hp⟩, rfl⟩
      have hy' := mem_iInter₂.mp hy.1 _ (Finset.mem_union_right _ hU)
      simp only [test, hp, ite_true, mem_ofPred_eq] at hy' ⊢
      exact hy'.trans (hi t h hp)
    · have hA : t.2 / 2 ∈ A :=
        Finset.mem_image.mpr ⟨t, Finset.mem_filter.mpr ⟨h, le_of_not_gt hlow, hp⟩, rfl⟩
      simp only [test, hp, ite_false, mem_ofPred_eq]
      exact lt_of_le_of_lt (hc (Finset.mem_image.mpr ⟨t, h, rfl⟩)) (hy.2 _ hA)

omit [TopologicalSpace Y] in
private theorem occupied (e : Y → ℕ → Ω) (p : Ω ≃ Tests) (F : ℕ → Set Y) (W : Set Y) :
    let B := fun i ↦ box e (p i)
    ∃ D : Set Ω, IsClub D ∧ ∀ a ∈ D, ∀ b ∈ D, ∀ x,
      x ∈ initialBoxes B (eligibleCodes B F W) b →
      x ∉ initialBoxes B (eligibleCodes B F W) a →
        ∃ j ∈ range (e x), a ≤ j ∧ j < b := by
  classical
  intro B
  let H (i : Ω) (n : ℕ) (A : Finset ℕ) :=
    {c : Ω | raised e (p i) A c ⊆ W ∩ (F n)ᶜ}
  let R (i : Ω) := ⋃ n, ⋃ A, ⋃ h : (H i n A).Nonempty, {h.choose}
  have hr (i) : (R i).Countable := countable_iUnion fun _ ↦ countable_iUnion fun _ ↦
    countable_iUnion fun _ ↦ countable_singleton _
  obtain ⟨C, hc, hp⟩ := coding_club p
  refine ⟨_, hc.inter uncountable_cof (club_of_bounds R hr), fun a ha b hb x hxb hxa ↦ ?_⟩
  obtain ⟨j, ⟨⟨n, hj⟩, hjb⟩, hxj⟩ := mem_iUnion₂.mp hxb
  by_contra hgap
  have hab : a < b := lt_of_not_ge fun hba ↦ hxa
    (mem_iUnion₂.mpr ⟨j, ⟨⟨n, hj⟩, lt_of_lt_of_le hjb hba⟩, hxj⟩)
  obtain ⟨L, hL, hxL, A, hA, c, hsub⟩ :=
    decompose hxj ((hp b hb.1 j).mp hjb) hgap
  let i := p.symm L
  have hi : p i = L := p.apply_symm_apply L
  have hia : i < a := (hp a ha.1 i).mpr (by rw [hi]; exact hL)
  have hn : (H i n A).Nonempty := ⟨c, by unfold H; rw [hi]; exact hsub.trans hj⟩
  have hca : hn.choose < a :=
    ha.2 i hia (mem_iUnion.mpr ⟨n, mem_iUnion.mpr ⟨A, mem_iUnion.mpr ⟨hn, rfl⟩⟩⟩)
  obtain ⟨K, hK, hKe⟩ := lower_tests (e := e) (p i) A ((hp a ha.1 i).mp hia) hca
  have hk : p (p.symm K) = K := p.apply_symm_apply K
  apply hxa
  refine mem_iUnion₂.mpr ⟨p.symm K, ⟨⟨n, ?_⟩, (hp a ha.1 _).mpr ?_⟩, ?_⟩
  · unfold B
    rw [hk, hKe]
    exact hn.choose_spec
  · rw [hk]
    exact hK
  · unfold B
    rw [hk, hKe, hi]
    exact ⟨hxL, fun k h ↦ (hca.trans hab).trans_le (hA k h)⟩

-- At a point of the closure of the earlier supports every coordinate is
-- at most a. All tests with cut at least a are then upper bounds. Dropping
-- them preserves eligibility once counterexamples have been reflected.
private theorem presentation (he : IsInducing e) (hc : ∀ n, IsClosed (F n))
    (hF : ⋂ n, F n = ∅) :
    ∃ P : Presentation F (fun x ↦ range (e x)), P.Reflects := by
  classical
  obtain ⟨p⟩ := tests_equiv
  let B (i) := box e (p i)
  have covers (W : Set Y) (hw : IsOpen W) (x : Y) (hx : x ∈ W) :
      ∃ i ∈ eligibleCodes B F W, x ∈ B i := by
    obtain ⟨n, hn⟩ := not_forall.mp fun h ↦ notMem_empty x (hF.subset (mem_iInter.mpr h))
    obtain ⟨T, ht, hT⟩ := basis he (hw.inter (hc n).isOpen_compl) (x := x) ⟨hx, hn⟩
    exact ⟨p.symm T, ⟨n, by unfold B; rw [p.apply_symm_apply]; exact hT⟩,
      by unfold B; rw [p.apply_symm_apply]; exact ht⟩
  have hel (W : Set Y) (i : Ω) (hi : i ∈ eligibleCodes B F W) :
      B i ⊆ W ∧ ∃ n, closure (B i) ⊆ (F n)ᶜ := by
    obtain ⟨n, hn⟩ := hi
    have hcl : IsClosed (B i) := isClosed_iInter fun t ↦ isClosed_iInter fun _ ↦
      (clopen_test he.continuous t).1
    exact ⟨hn.trans inter_subset_left, n, by rw [hcl.closure_eq]; exact hn.trans inter_subset_right⟩
  refine ⟨⟨B, eligibleCodes B F, fun i ↦ (p i).finite_toSet.isOpen_biInter
    fun t _ ↦ (clopen_test he.continuous t).2, hel, covers, occupied e p F⟩, ?_⟩
  intro W hw
  let bad (i) (n) := B i \ (W ∩ (F n)ᶜ)
  let R (i) := ⋃ n, ⋃ h : (bad i n).Nonempty, range (e h.choose)
  have hr (i) : (R i).Countable :=
    countable_iUnion fun _ ↦ countable_iUnion fun _ ↦ countable_range _
  obtain ⟨C, hC, hp⟩ := coding_club p
  refine ⟨_, hC.inter uncountable_cof (club_of_bounds R hr), fun a ha x hx hcl ↦ ?_⟩
  have hxle (k : ℕ) : e x k ≤ a := by
    have sub : {y | range (e y) ⊆ Iio a} ⊆ {y | e y k ≤ a} :=
      fun y hy ↦ (show e y k < a from hy (mem_range_self k)).le
    exact closure_minimal sub
      (isClosed_Iic.preimage ((continuous_apply k).comp he.continuous)) hcl
  obtain ⟨j, ⟨n, hj⟩, hxj⟩ := covers W hw x hx
  let i := p.symm ((p j).filter fun t ↦ t.1 < a)
  have hi (t) : t ∈ p i ↔ t ∈ p j ∧ t.1 < a := by
    rw [show p i = _ from p.apply_symm_apply _, Finset.mem_filter]
  have hia : i < a := (hp a ha.1 i).mpr fun t ht ↦ ((hi t).mp ht).2
  change x ∈ initialBoxes B (eligibleCodes B F W) a
  refine mem_iUnion₂.mpr ⟨i, ⟨⟨n, ?_⟩, hia⟩,
    mem_iInter₂.mpr fun t ht ↦ mem_iInter₂.mp hxj t ((hi t).mp ht).1⟩
  by_contra hbad
  have hn : (bad i n).Nonempty := not_subset.mp hbad
  obtain ⟨hy, hymiss⟩ := hn.choose_spec
  apply hymiss
  apply hj
  refine mem_iInter₂.mpr fun t ht ↦ ?_
  by_cases hta : t.1 < a
  · exact mem_iInter₂.mp hy t ((hi t).mpr ⟨ht, hta⟩)
  have hylt (k) : e hn.choose k < a := ha.2 i hia (mem_iUnion.mpr
    ⟨n, mem_iUnion.mpr ⟨hn, mem_range_self k⟩⟩)
  have h := mem_iInter₂.mp hxj t ht
  unfold test at h ⊢
  by_cases hp : t.2 % 2 = 0
  · rw [ite_eq_left hp]
    exact (hylt _).le.trans (le_of_not_gt hta)
  · rw [ite_eq_right hp] at h
    exact (hta (lt_of_lt_of_le h (hxle _))).elim

-- Change from the ordinal space to the order-isomorphic index used by
-- diamond-star. The inverse on coordinate values gives the type bound.
private theorem change_index {f : Y → ℕ → TopologyByExample.OmegaOne} (hf : IsInducing f) :
    ∃ e : Y → ℕ → Ω, IsInducing e ∧
      (∀ x, typeLT ↥(range (e x)) ≤ typeLT ↥(range (f x))) ∧
      ∀ x i j, e x i ≤ e x j → f x i ≤ f x j := by
  have hn : Nonempty (TopologyByExample.OmegaOne ≃o Ω) := by
    change Nonempty ((ω₁ : Ordinal.{0}).ToType ≃o
      (Ordinal.omega (↑(0 : ℕ) + 1) : Ordinal.{0}).ToType)
    rw [Nat.cast_zero, zero_add]
    exact ⟨OrderIso.refl _⟩
  obtain ⟨q⟩ := hn
  let g : (ℕ → TopologyByExample.OmegaOne) ≃ₜ (ℕ → Ω) :=
    Homeomorph.piCongrRight fun _ ↦ q.toHomeomorph
  refine ⟨fun x i ↦ q (f x i), g.isInducing.comp hf, fun x ↦ ?_,
    fun _ _ _ h ↦ q.le_iff_le.mp h⟩
  let A := range fun i ↦ q (f x i)
  have hs (a : A) : q.symm a ∈ range (f x) := by
    obtain ⟨a, i, rfl⟩ := a
    exact ⟨i, (q.symm_apply_apply _).symm⟩
  exact (RelEmbedding.ofMonotone (r := @LT.lt ↥A _) (s := @LT.lt ↥(range (f x)) _)
    (fun a : A ↦ (⟨q.symm a, hs a⟩ : range (f x)))
    fun _ _ h ↦ q.symm.strictMono h).ordinal_type_le

end OrdinalPower

/-- Under diamond-star, a normal subspace of the countable power of ω₁
is countably paracompact if the order types of its sets of coordinate
values are bounded by one countable ordinal. -/
theorem countablyParacompact_of_diamondStar_boundedOrdinalValues [NormalSpace Y]
    (hd : DiamondStar) {f : Y → ℕ → TopologyByExample.OmegaOne} (hf : IsEmbedding f)
    {o : Ordinal.{0}} (hcnt : o.card ≤ ℵ₀) (ht : ∀ x, typeLT ↥(range (f x)) < o) :
    CountablyParacompactSpace Y := by
  obtain ⟨e, he, hle, _⟩ := OrdinalPower.change_index hf.isInducing
  refine paracompact_of_shrinks fun F hc ha hF ↦ ?_
  obtain ⟨P, hp⟩ := OrdinalPower.presentation he hc hF
  exact P.shrink_bounded hd hc ha hF (fun x ↦ countable_range _) hp hcnt
    fun x _ ↦ (hle x).trans_lt (ht x)

end TopologyByExample.Subspaces
