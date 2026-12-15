/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import Mathlib.SetTheory.Cardinal.Regular
public import Mathlib.Topology.Sequences
public import Mathlib.Topology.Sober
public import Mathlib.Topology.Separation.Hausdorff
public import TopologyByExample.Theorems.KCSquare
public import TopologyByExample.Theorems.DomainTheoryProperties

/-!
# A sequentially compact space with KC square that is not sober

Let `W` be the well-ordered set `ω₂`. Declare a subset of `W` closed when it is the whole space, or
when it is bounded above and contains the least upper bound of each of its nonempty countable
subsets.

* Every set of fewer than `ℵ₂` points is bounded, so countable sets have least upper bounds.
* A sequence has a subsequence that is either eventually constant or strictly increasing; a
  strictly increasing sequence converges to its least upper bound, because a closed set not
  containing it contains only finitely many terms. So the space is sequentially compact.
* A compact set `K` is bounded. Otherwise, let `A` be the set of points of `K` with countably many
  predecessors in `K`. Every countable subset of `A` has a strict upper bound in `A`, and `A` has at
  most `ℵ₁` points, so it has a least upper bound `δ`. The sets `{z | a ≤ z < δ}`, `a ∈ A`, are
  closed and form a decreasing family meeting `K`, with empty intersection.
* Bounded initial segments `{z | z ≤ b}` are closed and Hausdorff in the subspace topology, so
  a compact subset of the square lies in a closed Hausdorff subspace and is closed.
* Singletons are closed and two proper closed sets cannot cover the space, so the space is
  irreducible without a generic point: it is not sober.

This file was written by Claude Opus 5.5 (Anthropic's AI model) working under the direction of
Deklan Webster.
-/

@[expose] public noncomputable section

open Set Filter Topology
open Ordinal hiding univ
open Cardinal hiding univ

namespace TopologyByExample.OmegaTwoCountablyClosedBounded

/-- The underlying set: the ordinal `ω₂` as a well-ordered type. -/
def Space : Type := (ω_ 2 : Ordinal.{0}).ToType

/-- The order of `ω₂`. -/
instance : LinearOrder Space := inferInstanceAs (LinearOrder (ω_ 2 : Ordinal.{0}).ToType)

/-- The order of `ω₂` is a well-order. -/
instance : WellFoundedLT Space := inferInstanceAs (WellFoundedLT (ω_ 2 : Ordinal.{0}).ToType)

/-- The space is nonempty. -/
instance : Nonempty Space := ⟨ToType.mk ⟨0, omega_pos 2⟩⟩

/-- The ordinal corresponding to a point. -/
def toOrd (x : Space) : Ordinal.{0} :=
  ((ToType.mk (o := (ω_ 2 : Ordinal.{0}))).symm x : Iio (ω_ 2 : Ordinal.{0}))

/-- The order of the space is the order of the corresponding ordinals. -/
theorem toOrd_lt_toOrd {x y : Space} : toOrd x < toOrd y ↔ x < y := by
  unfold toOrd
  rw [Subtype.coe_lt_coe]
  exact (ToType.mk (o := (ω_ 2 : Ordinal.{0}))).symm.lt_iff_lt

/-- The cofinality of `ω₂` is `ℵ₂`. -/
theorem cof_omega_two : (ω_ 2 : Ordinal.{0}).cof = ℵ_ 2 := by
  have := cof_omega_add_one (1 : Ordinal.{0})
  rwa [one_add_one_eq_two] at this

/-- Every set of fewer than `ℵ₂` points has a strict upper bound. -/
theorem exists_gt_of_mk_lt (s : Set Space) (hs : #s < ℵ_ 2) : ∃ b : Space, ∀ x ∈ s, x < b := by
  have ho : ⨆ i : s, toOrd i + 1 < ω_ 2 :=
    iSup_add_one_lt_of_lt_cof (by rwa [cof_omega_two]) fun i ↦
      ((ToType.mk (o := (ω_ 2 : Ordinal.{0}))).symm i.val).property
  refine ⟨ToType.mk ⟨_, ho⟩, fun x hx ↦ toOrd_lt_toOrd.1 ?_⟩
  have : toOrd (ToType.mk ⟨_, ho⟩) = ⨆ i : s, toOrd i + 1 := by simp [toOrd]
  rw [this]
  exact (lt_add_one _).trans_le (Ordinal.le_iSup (fun i : s ↦ toOrd i + 1) ⟨x, hx⟩)

/-- Every countable set of points has a strict upper bound. -/
theorem exists_gt_of_countable {s : Set Space} (hs : s.Countable) : ∃ b : Space, ∀ x ∈ s, x < b :=
  exists_gt_of_mk_lt s ((mk_le_aleph0_iff.2 hs.to_subtype).trans_lt
    (aleph0_lt_aleph_one.trans (aleph_lt_aleph.2 one_lt_two)))

/-- Every set with an upper bound has a least upper bound. -/
theorem exists_isLUB {s : Set Space} (hs : BddAbove s) : ∃ y, IsLUB s y := by
  obtain ⟨y, hy, hmin⟩ := wellFounded_lt.has_min (upperBounds s) hs
  exact ⟨y, hy, fun z hz ↦ not_lt.1 (hmin z hz)⟩

/-- The closed sets: the whole space, and the bounded sets containing the least upper bound of
each of their nonempty countable subsets. -/
def IsClosedSet (S : Set Space) : Prop :=
  S = univ ∨ (BddAbove S ∧
    ∀ C ⊆ S, C.Countable → C.Nonempty → ∀ y, IsLUB C y → y ∈ S)

/-- The topology whose closed sets are those of `IsClosedSet`. -/
instance : TopologicalSpace Space := TopologicalSpace.ofClosed {S | IsClosedSet S}
  (Or.inr ⟨bddAbove_empty, fun _ hC _ ⟨c, hc⟩ ↦ absurd (hC hc) (notMem_empty c)⟩)
  (by
    intro F hF
    by_cases h : ∀ S ∈ F, S = univ
    · exact Or.inl (sInter_eq_univ.2 h)
    push Not at h
    obtain ⟨S₀, hS₀, hne⟩ := h
    have hb := ((hF hS₀).resolve_left hne).1
    refine Or.inr ⟨hb.mono (sInter_subset_of_mem hS₀), fun C hC hCc hCn y hy S hS ↦ ?_⟩
    rcases hF hS with rfl | ⟨_, hS'⟩
    · exact mem_univ y
    · exact hS' C (hC.trans (sInter_subset_of_mem hS)) hCc hCn y hy)
  (by
    rintro A (rfl | ⟨hA, hA'⟩) B hB
    · exact Or.inl (univ_union _)
    rcases hB with rfl | ⟨hB, hB'⟩
    · exact Or.inl (union_univ _)
    refine Or.inr ⟨hA.union hB, fun C hC hCc hCn y hy ↦ ?_⟩
    by_cases hCA : (C ∩ A).Nonempty
    · by_cases hCB : (C ∩ B).Nonempty
      · obtain ⟨a, ha⟩ := exists_isLUB (hA.mono inter_subset_right)
        obtain ⟨b, hb⟩ := exists_isLUB (hB.mono inter_subset_right)
        have hCAB : C = (C ∩ A) ∪ (C ∩ B) := by
          rw [← inter_union_distrib_left, inter_eq_left.2 hC]
        have hy' : y = a ⊔ b := hy.unique (hCAB ▸ ha.union hb)
        rw [hy']
        rcases le_total a b with hab | hab
        · rw [sup_eq_right.2 hab]
          exact Or.inr (hB' _ inter_subset_right (hCc.mono inter_subset_left) hCB b hb)
        · rw [sup_eq_left.2 hab]
          exact Or.inl (hA' _ inter_subset_right (hCc.mono inter_subset_left) hCA a ha)
      · have : C ⊆ A := fun c hc ↦
          ((hC hc).resolve_right fun hcB ↦ hCB ⟨c, hc, hcB⟩)
        exact Or.inl (hA' C this hCc hCn y hy)
    · have : C ⊆ B := fun c hc ↦ ((hC hc).resolve_left fun hcA ↦ hCA ⟨c, hc, hcA⟩)
      exact Or.inr (hB' C this hCc hCn y hy))

/-- Closedness in the space. -/
theorem isClosed_iff {S : Set Space} : IsClosed S ↔ IsClosedSet S := by
  rw [← isOpen_compl_iff]
  change IsClosedSet Sᶜᶜ ↔ _
  rw [compl_compl]

/-- A bounded set containing the least upper bounds of its nonempty countable subsets is closed. -/
theorem isClosed_of {S : Set Space} (hS : BddAbove S)
    (h : ∀ C ⊆ S, C.Countable → C.Nonempty → ∀ y, IsLUB C y → y ∈ S) : IsClosed S :=
  isClosed_iff.2 (Or.inr ⟨hS, h⟩)

/-- A closed set other than the whole space is bounded and contains the least upper bounds of its
nonempty countable subsets. -/
theorem IsClosedSet.of_ne_univ {S : Set Space} (hS : IsClosed S) (hne : S ≠ univ) :
    BddAbove S ∧ ∀ C ⊆ S, C.Countable → C.Nonempty → ∀ y, IsLUB C y → y ∈ S :=
  (isClosed_iff.1 hS).resolve_left hne

/-- Initial segments `{z | a < z ≤ b}` are closed. -/
theorem isClosed_Ioc (a b : Space) : IsClosed (Ioc a b) :=
  isClosed_of bddAbove_Ioc fun _ hC _ ⟨_, hc⟩ _ hy ↦
    ⟨(hC hc).1.trans_le (hy.1 hc), hy.2 fun _ hz ↦ (hC hz).2⟩

/-- Initial segments `{z | z ≤ b}` are closed. -/
theorem isClosed_Iic (b : Space) : IsClosed (Iic b) :=
  isClosed_of bddAbove_Iic fun _ hC _ _ _ hy ↦ hy.2 fun _ hz ↦ hC hz

/-- Singletons are closed. -/
theorem isClosed_singleton' (x : Space) : IsClosed ({x} : Set Space) :=
  isClosed_of bddAbove_singleton fun C hC _ ⟨c, hc⟩ y hy ↦ by
    have : C = {x} := eq_singleton_iff_unique_mem.2 ⟨hC hc ▸ hc, fun z hz ↦ hC hz⟩
    rw [this] at hy
    exact (isLUB_singleton.unique hy).symm

/-- The space has no largest point. -/
theorem exists_gt (x : Space) : ∃ y, x < y := by
  obtain ⟨b, hb⟩ := exists_gt_of_countable (countable_singleton x)
  exact ⟨b, hb x rfl⟩

/-- The space is sequentially compact. -/
theorem seqCompactSpace : SeqCompactSpace Space := by
  refine ⟨fun x _ ↦ ?_⟩
  obtain ⟨g, hg | hg⟩ := exists_increasing_or_nonincreasing_subseq (· < ·) x
  · set f : ℕ → Space := fun n ↦ x (g n)
    have hf : StrictMono f := fun m n h ↦ hg m n h
    obtain ⟨s, hs⟩ := exists_isLUB (s := range f)
      (let ⟨b, hb⟩ := exists_gt_of_countable (countable_range f); ⟨b, fun z hz ↦ (hb z hz).le⟩)
    refine ⟨s, mem_univ _, g, g.strictMono, ?_⟩
    rw [tendsto_nhds]
    intro U hU hsU
    by_contra hev
    have hfr : ∃ᶠ n in atTop, f n ∈ Uᶜ := not_eventually.1 hev
    have hF : Uᶜ ≠ univ := fun h ↦ (h ▸ mem_univ s : s ∈ Uᶜ) hsU
    obtain ⟨-, hF'⟩ := IsClosedSet.of_ne_univ hU.isClosed_compl hF
    rw [frequently_atTop] at hfr
    refine hF' (range f ∩ Uᶜ) inter_subset_right ((countable_range f).mono inter_subset_left)
      (let ⟨n, _, hn⟩ := hfr 0; ⟨f n, mem_range_self n, hn⟩) s
      ⟨fun z hz ↦ hs.1 hz.1, fun b hb ↦ hs.2 ?_⟩ hsU
    rintro _ ⟨n, rfl⟩
    obtain ⟨m, hm, hmU⟩ := hfr n
    exact (hf.monotone hm).trans (hb ⟨mem_range_self m, hmU⟩)
  · obtain ⟨_, ⟨m, rfl⟩, hmin⟩ := wellFounded_lt.has_min (range fun n ↦ x (g n)) (range_nonempty _)
    refine ⟨x (g m), mem_univ _, g, g.strictMono, tendsto_const_nhds.congr' ?_⟩
    filter_upwards [eventually_ge_atTop m] with n hn
    rcases hn.eq_or_lt with rfl | hn
    · rfl
    · exact le_antisymm (not_lt.1 (hmin _ (mem_range_self n))) (not_lt.1 (hg m n hn))

/-- Every compact set is bounded above. -/
theorem bddAbove_of_isCompact {K : Set Space} (hK : IsCompact K) : BddAbove K := by
  by_contra hKb
  rw [not_bddAbove_iff] at hKb
  set A : Set Space := {k ∈ K | (K ∩ Iio k).Countable}
  -- every countable subset of `A` has a strict upper bound in `A`
  have hA : ∀ D ⊆ A, D.Countable → ∃ a ∈ A, ∀ d ∈ D, d < a := by
    intro D hDA hD
    obtain ⟨b, hb⟩ := exists_gt_of_countable hD
    obtain ⟨k, hkK, hbk⟩ := hKb b
    obtain ⟨a, ⟨haK, ha⟩, hmin⟩ := wellFounded_lt.has_min {k ∈ K | ∀ d ∈ D, d < k}
      ⟨k, hkK, fun d hd ↦ (hb d hd).trans hbk⟩
    refine ⟨a, ⟨haK, ?_⟩, ha⟩
    refine ((hD.biUnion fun d hd ↦ ((hDA hd).2.insert d)).mono ?_)
    rintro z ⟨hzK, hza⟩
    have : ¬ ∀ d ∈ D, d < z := fun h ↦ hmin z ⟨hzK, h⟩ hza
    push Not at this
    obtain ⟨d, hd, hdz⟩ := this
    refine mem_biUnion hd ?_
    rcases hdz.eq_or_lt with rfl | hdz
    · exact mem_insert _ _
    · exact mem_insert_of_mem _ ⟨hzK, hdz⟩
  -- `A` has at most `ℵ₁` points
  have hAcard : #A < ℵ_ 2 := by
    refine lt_of_le_of_lt ?_ (aleph_lt_aleph.2 one_lt_two)
    have hlt : ∀ a : A, typein (α := A) (· < ·) a < ω_ 1 := fun a ↦ by
      rw [← ord_aleph, lt_ord, card_typein]
      refine (mk_le_aleph0_iff.2 ?_).trans_lt aleph0_lt_aleph_one
      have : ((K ∩ Iio a.val).Countable) := a.property.2
      have := this.to_subtype
      exact Function.Injective.countable (f := fun y : {y : A // y < a} ↦
        (⟨y.val.val, y.val.property.1, y.property⟩ : (K ∩ Iio a.val : Set Space)))
        fun y z h ↦ by
          have h' := Subtype.ext_iff.1 h
          exact Subtype.ext (Subtype.ext h')
    calc #A ≤ #(ω_ 1 : Ordinal.{0}).ToType :=
          mk_le_of_injective (f := fun a ↦ ToType.mk ⟨_, hlt a⟩) fun a b h ↦
            typein_injective _ (congrArg Subtype.val (ToType.mk.injective h))
      _ = ℵ_ 1 := by rw [mk_toType, card_omega]
  obtain ⟨δ, hδ⟩ := exists_isLUB (let ⟨b, hb⟩ := exists_gt_of_mk_lt A hAcard;
    ⟨b, fun z hz ↦ (hb z hz).le⟩)
  have hAδ : ∀ a ∈ A, a < δ := fun a ha ↦ by
    obtain ⟨a', ha', h⟩ := hA {a} (singleton_subset_iff.2 ha) (countable_singleton a)
    exact (h a rfl).trans_le (hδ.1 ha')
  -- the closed sets `{z | a ≤ z < δ}`
  have hclosed : ∀ a : A, IsClosed (Ico a.val δ) := by
    rintro ⟨a, haA⟩
    refine isClosed_of bddAbove_Ico fun C hC hCc ⟨c, hc⟩ y hy ↦ ⟨(hC hc).1.trans (hy.1 hc), ?_⟩
    have : ∀ c : C, ∃ a ∈ A, c.val < a := fun c ↦ (lt_isLUB_iff hδ).1 (hC c.property).2
    choose f hfA hf using this
    have := hCc.to_subtype
    obtain ⟨a', ha'A, ha'⟩ := hA (range f) (range_subset_iff.2 hfA) (countable_range f)
    exact (hy.2 fun c hc ↦ ((hf ⟨c, hc⟩).trans (ha' _ (mem_range_self _))).le).trans_lt
      (hAδ a' ha'A)
  obtain ⟨z, hzK, hz⟩ := hK.inter_iInter_nonempty (fun a : A ↦ Ico a.val δ) hclosed fun u ↦ by
    obtain ⟨a', ha'A, ha'⟩ := hA (Subtype.val '' (u : Set A)) (fun _ ⟨a, _, h⟩ ↦ h ▸ a.property)
      ((u.countable_toSet).image _)
    refine ⟨a', ha'A.1, mem_iInter₂.2 fun a ha ↦ ⟨(ha' a.val ⟨a, ha, rfl⟩).le, hAδ a' ha'A⟩⟩
  rw [mem_iInter] at hz
  obtain ⟨a₀, ha₀A, -⟩ := hA ∅ (empty_subset _) countable_empty
  exact (hz ⟨a₀, ha₀A⟩).2.not_ge (hδ.2 fun a ha ↦ (hz ⟨a, ha⟩).1)

/-- Initial segments `{z | z ≤ b}` are Hausdorff in the subspace topology. -/
theorem t2Space_Iic (b : Space) : T2Space (Iic b) := by
  have key : ∀ x y : Iic b, x < y → ∃ u v : Set (Iic b), IsOpen u ∧ IsOpen v ∧ x ∈ u ∧ y ∈ v ∧
      Disjoint u v := by
    intro x y hxy
    refine ⟨Subtype.val ⁻¹' (Ioc x.val b)ᶜ, Subtype.val ⁻¹' (Iic x.val)ᶜ,
      (isClosed_Ioc _ _).isOpen_compl.preimage continuous_subtypeVal,
      (isClosed_Iic _).isOpen_compl.preimage continuous_subtypeVal,
      fun h ↦ lt_irrefl _ h.1, fun h ↦ (Subtype.coe_lt_coe.2 hxy).not_ge h, ?_⟩
    rw [Set.disjoint_left]
    intro z hz1 hz2
    exact hz1 ⟨not_le.1 hz2, z.property⟩
  refine ⟨fun x y hxy ↦ ?_⟩
  rcases lt_or_gt_of_ne hxy with h | h
  · exact key x y h
  · obtain ⟨u, v, hu, hv, hyu, hxv, huv⟩ := key y x h
    exact ⟨v, u, hv, hu, hxv, hyu, huv.symm⟩

/-- The space has KC square. -/
theorem kcSquare : TopologyByExample.KCSquare Space := by
  refine ⟨⟨fun K hK ↦ ?_⟩⟩
  obtain ⟨b₁, hb₁⟩ := bddAbove_of_isCompact (hK.image continuous_fst)
  obtain ⟨b₂, hb₂⟩ := bddAbove_of_isCompact (hK.image continuous_snd)
  set b := max b₁ b₂
  have := t2Space_Iic b
  have he : IsClosedEmbedding
      (Prod.map (Subtype.val : Iic b → Space) (Subtype.val : Iic b → Space)) :=
    (isClosed_Iic b).isClosedEmbedding_subtypeVal.prodMap
      (isClosed_Iic b).isClosedEmbedding_subtypeVal
  have hKr : K ⊆ range (Prod.map (Subtype.val : Iic b → Space) (Subtype.val : Iic b → Space)) := by
    intro p hp
    exact ⟨(⟨p.1, (hb₁ ⟨p, hp, rfl⟩).trans (le_max_left _ _)⟩,
      ⟨p.2, (hb₂ ⟨p, hp, rfl⟩).trans (le_max_right _ _)⟩), rfl⟩
  rw [← image_preimage_eq_of_subset hKr]
  exact he.isClosedMap _ (he.isCompact_preimage hK).isClosed

/-- The space is not sober: it is irreducible without a generic point. -/
theorem not_soberSpace : ¬ TopologyByExample.SoberSpace Space := by
  intro h
  have hirr : IsIrreducible (univ : Set Space) := by
    refine ⟨⟨ToType.mk ⟨0, omega_pos 2⟩, mem_univ _⟩, fun u v hu hv ⟨x, _, hx⟩ ⟨y, _, hy⟩ ↦ ?_⟩
    have hb : ∀ {w : Set Space}, IsOpen w → w.Nonempty → BddAbove wᶜ := by
      intro w hw hne
      obtain ⟨z, hz⟩ := hne
      exact (IsClosedSet.of_ne_univ hw.isClosed_compl fun h ↦ (h ▸ mem_univ z : z ∈ wᶜ) hz).1
    obtain ⟨b₁, hb₁⟩ := hb hu ⟨x, hx⟩
    obtain ⟨b₂, hb₂⟩ := hb hv ⟨y, hy⟩
    obtain ⟨z, hz⟩ := exists_gt (max b₁ b₂)
    refine ⟨z, mem_univ _, ?_, ?_⟩
    · by_contra hzu
      exact (hb₁ hzu).not_gt ((le_max_left _ _).trans_lt hz)
    · by_contra hzv
      exact (hb₂ hzv).not_gt ((le_max_right _ _).trans_lt hz)
  obtain ⟨g, hg⟩ := QuasiSober.sober hirr isClosed_univ
  have : ({g} : Set Space) = univ := by
    rw [← hg.def, (isClosed_singleton' g).closure_eq]
  obtain ⟨y, hy⟩ := exists_gt g
  exact hy.ne' (this ▸ mem_univ y : y ∈ ({g} : Set Space))

end TopologyByExample.OmegaTwoCountablyClosedBounded
