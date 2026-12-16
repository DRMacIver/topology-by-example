/-
Copyright (c) 2026 David R. MacIver, Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver, Deklan Webster
-/
module

public import Mathlib.Order.WellQuasiOrder
public import Mathlib.Topology.Compactification.StoneCech
public import Mathlib.Topology.UrysohnsLemma
public import TopologyByExample.Spaces.CompactHausdorff.Bundle04
public import TopologyByExample.Spaces.OrderAndOrdinal.Bundle05
public import TopologyByExample.Spaces.CWComplexes.Bundle03
public import TopologyByExample.Spaces.CWWedgeLandmarks
public import TopologyByExample.Spaces.OrderAndOrdinal.Bundle03
public import TopologyByExample.Spaces.OrderAndOrdinal.Bundle12
public import TopologyByExample.Spaces.OrderAndOrdinal.Bundle09
public import TopologyByExample.Spaces.Polish.Bundle03
public import TopologyByExample.Spaces.General.Bundle01
public import TopologyByExample.Spaces.CompactHausdorffBatch6CorEb
public import TopologyByExample.Spaces.General.Bundle06
public import TopologyByExample.Spaces.General.Bundle13
public import TopologyByExample.Spaces.OrderAndOrdinal.Bundle08
public import TopologyByExample.Spaces.CofiniteAndFilter.Bundle06
public import TopologyByExample.Spaces.DomainTheory.Bundle02
public import TopologyByExample.Spaces.RealAndMetric.Bundle05
public import TopologyByExample.Spaces.CofiniteAndFilter.Bundle02
public import TopologyByExample.Spaces.OrderAndOrdinal.Bundle06
public import TopologyByExample.Spaces.CofiniteAndFilter.Bundle01
public import TopologyByExample.Spaces.General.Bundle08
public import TopologyByExample.Spaces.General.Bundle20
public import TopologyByExample.Spaces.General.Bundle23
public import TopologyByExample.Spaces.OmegaOne
public import TopologyByExample.Spaces.RealAndMetric.Bundle02
public import TopologyByExample.Spaces.RealAndMetric.Bundle04
public import TopologyByExample.Spaces.RealAndMetric.Bundle12
public import TopologyByExample.Spaces.RealAndMetric.Bundle11
public import TopologyByExample.Spaces.CofiniteAndFilter.Bundle03
public import TopologyByExample.Spaces.Polish.Bundle08
public import TopologyByExample.Spaces.General.Bundle15
public import TopologyByExample.Spaces.General.Bundle11
public import TopologyByExample.Theorems.CompactHausdorffProperties
public import TopologyByExample.Theorems.Connectedness.Bundle02
public import TopologyByExample.Theorems.CountableDispersionSet
public import TopologyByExample.Theorems.DispersionPoint
public import TopologyByExample.Theorems.DomainTheoryProperties
public import TopologyByExample.Theorems.General.Bundle04
public import TopologyByExample.Theorems.General.Bundle22
public import TopologyByExample.Theorems.Metacompactness
public import TopologyByExample.Theorems.SmallClasses
public import TopologyByExample.Theorems.Submetrizable
public import TopologyByExample.Theorems.UniqueSequentialLimits

/-!
# `TopologyByExample.Theorems.General.Bundle24`

Consolidated from 4 module(s) to reduce build overhead.

This file was consolidated by Antigravity (Google's AI model) working under the
direction of David R. MacIver, who reviews it and is responsible for it.
-/
-- Source: TopologyByExample.Theorems.SmallDiagonalReflection
section _Consolidated_001

/-!
# Reflecting Lindelöf covers off a small diagonal

An uncountable subset of the complement of a small diagonal in a compact square has
an uncountable subset contained in a compact part of the complement. We use this
property to reflect covers along an increasing chain of countable families of closed
sets. Compare the pair argument in TBE-OP-3889 and Dow and Hart, *Elementary chains
and compact spaces with a small diagonal*.

We also prove the separable reduction of Dow and Pavlov via the free sequence
theorem used in TBE-OP-1090. This allows independent families on the closures
of countable subsets.

For a closed family over a compact parameter space with at most ℵ₁ open sets
separating ordered pairs, the parameters of nonmetrizable members satisfy the
same capture property. We use this to split uncountably many members into
two nonmetrizable pieces with one pair of disjoint closed sets.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public section

open Set Function Topology TopologicalSpace

namespace TopologyByExample.SmallDiagonalReflection

variable {X : Type} [TopologicalSpace X] {A : Set X}

/-- Every uncountable subset has an uncountable part inside a compact subset of A. -/
def Captures (A : Set X) : Prop :=
  ∀ S ⊆ A, ¬ S.Countable → ∃ K ⊆ A, IsCompact K ∧ ¬ (S ∩ K).Countable

/-- The points satisfying all closed tests in F that hold at x. -/
def cell (F : Set (Set X)) (x : X) : Set X :=
  {y | ∀ D ∈ F, x ∈ D → y ∈ D}

private theorem captured_indices (h : Captures A) (p : OmegaOne → X)
    (hp : ∀ a, p a ∈ A) :
    ∃ K ⊆ A, IsCompact K ∧ ¬ BddAbove {a | p a ∈ K} := by
  by_contra! hn
  have bd (K : Set X) (hk : K ⊆ A) (hc : IsCompact K) : {a | p a ∈ K}.Countable := by
    obtain ⟨b, hb⟩ := hn K hk hc
    exact (OmegaOne.countable_Iic b).mono fun _ ha ↦ hb ha
  have hu : ¬ (range p).Countable := by
    intro he
    have hh := he.biUnion (fun x hx ↦ bd {x} (singleton_subset_iff.mpr
      (by obtain ⟨a, rfl⟩ := hx; exact hp a)) isCompact_singleton)
    exact not_countable_univ (hh.mono fun a _ ↦ mem_iUnion₂.mpr ⟨p a, mem_range_self a, rfl⟩)
  obtain ⟨K, hk, hc, hu'⟩ := h _ (range_subset_iff.mpr hp) hu
  exact hu' (((bd K hk hc).image p).mono (by
    rintro _ ⟨⟨a, rfl⟩, ha⟩
    exact ⟨a, ha, rfl⟩))

private theorem bounded_cover (h : Captures A) (V : OmegaOne → Set X)
    (ho : ∀ a, IsOpen (V a)) (hm : Monotone V) (hv : A ⊆ ⋃ a, V a) :
    ∃ a, A ⊆ V a := by
  classical
  by_contra! hn
  choose p hp hmiss using fun a ↦ not_subset.mp (hn a)
  obtain ⟨K, hk, hc, hu⟩ := captured_indices h p hp
  obtain ⟨F, hF⟩ := hc.elim_finite_subcover V ho (hk.trans hv)
  obtain ⟨b, hb⟩ := OmegaOne.bddAbove_of_countable F.countable_toSet
  obtain ⟨a, ha, hba⟩ := not_bddAbove_iff.mp hu b
  obtain ⟨i, hi, hx⟩ := mem_iUnion₂.mp (hF ha)
  exact hmiss a (hm ((hb hi).trans hba.le) hx)

omit [TopologicalSpace X] in
private theorem reflect_finite (F : Set (Set X)) (hf : F.Countable)
    (p : OmegaOne → X) (K : Set X) (hu : ¬ BddAbove {a | p a ∈ K}) :
    ∃ a, ∀ t : Finset F, (∀ i ∈ t, p a ∈ i.val) →
      ∃ b > a, p b ∈ K ∧ ∀ i ∈ t, p b ∈ i.val := by
  classical
  let := hf.to_subtype
  let S (t : Finset F) := {b | p b ∈ K ∧ ∀ i ∈ t, p b ∈ i.val}
  let J := {t : Finset F // BddAbove (S t)}
  let f (j : J) := j.property.choose
  obtain ⟨d, hd⟩ := OmegaOne.bddAbove_of_countable (countable_range f)
  obtain ⟨a, ha, hda⟩ := not_bddAbove_iff.mp hu d
  refine ⟨a, fun t ht ↦ ?_⟩
  suffices hu' : ¬ BddAbove (S t) by
    obtain ⟨b, hb, hab⟩ := not_bddAbove_iff.mp hu' a
    exact ⟨b, hab, hb⟩
  intro hb
  let j : J := ⟨t, hb⟩
  exact hda.not_ge ((show a ≤ f j from j.property.choose_spec ⟨ha, ht⟩).trans
    (hd (mem_range_self j)))

private theorem countable_tests (h : Captures A) (F : Set (Set X)) (hf : F.Countable)
    (hc : ∀ D ∈ F, IsClosed D) {ι : Type} (U : ι → Set X) (ho : ∀ i, IsOpen (U i))
    (B : Set X) (hb : B ⊆ A) (J : B → Set ι) (hj : ∀ x, (J x).Countable)
    (hs : ∀ x : B, A ∩ cell F x.val ⊆ ⋃ i ∈ J x, U i) :
    ∃ t : Set ι, t.Countable ∧ B ⊆ ⋃ i ∈ t, U i := by
  classical
  by_contra! hn
  have pick (a : OmegaOne) (f : ∀ b, b < a → B) :
      ∃ x : B, x.val ∉ ⋃ i ∈ (⋃ b : Iio a, J (f b b.property)), U i := by
    let := (OmegaOne.countable_Iio a).to_subtype
    obtain ⟨x, hx, hm⟩ := not_subset.mp (hn _ (countable_iUnion fun b : Iio a ↦
      hj (f b b.property)))
    exact ⟨⟨x, hx⟩, hm⟩
  let step (a : OmegaOne) (f : ∀ b, b < a → B) := (pick a f).choose
  let p : OmegaOne → B := wellFounded_lt.fix step
  have miss {a b : OmegaOne} (hab : a < b) : (p b).val ∉ ⋃ i ∈ J (p a), U i := by
    have eqn : p b = (pick b (fun c _ ↦ p c)).choose := wellFounded_lt.fix_eq step b
    intro hx
    obtain ⟨i, hi, hu⟩ := mem_iUnion₂.mp hx
    apply (pick b (fun c _ ↦ p c)).choose_spec
    exact mem_iUnion₂.mpr ⟨i, mem_iUnion.mpr ⟨⟨a, hab⟩, hi⟩, eqn ▸ hu⟩
  obtain ⟨K, hk, hK, hu⟩ := captured_indices h (fun a ↦ (p a).val) (fun a ↦ hb (p a).property)
  obtain ⟨a, ha⟩ := reflect_finite F hf (fun a ↦ (p a).val) K hu
  let L := {i : F // (p a).val ∈ i.val}
  have hu' := isOpen_biUnion (s := J (p a)) (fun i _ ↦ ho i)
  have hfin (t : Finset L) :
      ((K \ ⋃ i ∈ J (p a), U i) ∩ ⋂ j ∈ t, j.val.val).Nonempty := by
    obtain ⟨b, hab, hbk, hmem⟩ := ha (t.image Subtype.val) (by
      intro i hi
      obtain ⟨j, _, rfl⟩ := Finset.mem_image.mp hi
      exact j.property)
    exact ⟨(p b).val, ⟨hbk, miss hab⟩, mem_iInter₂.mpr fun j hj ↦
      hmem j.val (Finset.mem_image_of_mem _ hj)⟩
  obtain ⟨y, ⟨hy, hn'⟩, he⟩ := (hK.diff hu').inter_iInter_nonempty (fun j : L ↦ j.val.val)
    (fun j ↦ hc _ j.val.property) hfin
  exact hn' (hs (p a) ⟨hk hy, fun D hd hx ↦ mem_iInter.mp he ⟨⟨D, hd⟩, hx⟩⟩)

private theorem closed_cell {F : Set (Set X)} (hc : ∀ D ∈ F, IsClosed D) (x : X) :
    IsClosed (cell F x) := by
  have he : cell F x = ⋂ D ∈ {D ∈ F | x ∈ D}, D := by
    ext y
    simp [cell]
  rw [he]
  exact isClosed_biInter fun D h ↦ hc D h.1

private theorem partial_cover (h : Captures A) (F : OmegaOne → Set (Set X)) (hm : Monotone F)
    (hf : ∀ a, (F a).Countable) (hc : ∀ a, ∀ D ∈ F a, IsClosed D)
    {ι : Type} (U : ι → Set X) (ho : ∀ i, IsOpen (U i)) (hU : A ⊆ ⋃ i, U i) :
    ∃ I : OmegaOne → Set ι, (∀ a, (I a).Countable) ∧
      Monotone (fun a ↦ ⋃ i ∈ I a, U i) ∧
      ∀ x ∈ A, IsLindelof (A ∩ cell (⋃ a, F a) x) → x ∈ ⋃ a, ⋃ i ∈ I a, U i := by
  classical
  let B (a : OmegaOne) := {x ∈ A | ∃ t : Set ι, t.Countable ∧
    A ∩ cell (F a) x ⊆ ⋃ i ∈ t, U i}
  have cov : ∀ x ∈ A, IsLindelof (A ∩ cell (⋃ a, F a) x) → x ∈ ⋃ a, B a := by
    intro x hx hl
    obtain ⟨t, ht, hs⟩ := hl.elim_countable_subcover U ho (inter_subset_left.trans hU)
    let V (a : OmegaOne) := (cell (F a) x)ᶜ ∪ ⋃ i ∈ t, U i
    have hm' : Monotone V := fun _ _ hab ↦ union_subset_union_left _
      (compl_subset_compl.mpr fun _ hy D hd ↦ hy D (hm hab hd))
    have hv : A ⊆ ⋃ a, V a := by
      intro y hy
      by_contra hn
      apply (show y ∉ V ⊥ from fun h' ↦ hn (mem_iUnion.mpr ⟨⊥, h'⟩))
      right
      apply hs
      refine ⟨hy, fun D hd hx' ↦ ?_⟩
      obtain ⟨a, ha⟩ := mem_iUnion.mp hd
      by_contra hmiss
      exact hn (mem_iUnion.mpr ⟨a, Or.inl fun he ↦ hmiss (he D ha hx')⟩)
    obtain ⟨a, ha⟩ := bounded_cover h V (fun a ↦ (closed_cell (hc a) x).isOpen_compl.union
      (isOpen_biUnion fun i _ ↦ ho i)) hm' hv
    exact mem_iUnion.mpr ⟨a, hx, t, ht, fun _ hy ↦ (ha hy.1).resolve_left fun hn ↦ hn hy.2⟩
  have stage (a : OmegaOne) : ∃ t : Set ι, t.Countable ∧ B a ⊆ ⋃ i ∈ t, U i := by
    choose J hj hs using fun x : B a ↦ x.property.2
    exact countable_tests h (F a) (hf a) (hc a) U ho (B a) (fun _ hx ↦ hx.1) J hj hs
  choose J hj hs using stage
  let I (a : OmegaOne) := ⋃ b ∈ Iic a, J b
  let V (a : OmegaOne) := ⋃ i ∈ I a, U i
  have hv : ∀ x ∈ A, IsLindelof (A ∩ cell (⋃ a, F a) x) → x ∈ ⋃ a, V a := by
    intro x hx hl
    obtain ⟨a, ha⟩ := mem_iUnion.mp (cov x hx hl)
    obtain ⟨i, hi, hu⟩ := mem_iUnion₂.mp (hs a ha)
    exact mem_iUnion.mpr ⟨a, mem_iUnion₂.mpr ⟨i, mem_iUnion₂.mpr ⟨a, mem_Iic.mpr le_rfl, hi⟩, hu⟩⟩
  have mono : Monotone V := by
    intro a b hab x hx
    obtain ⟨i, hi, hu⟩ := mem_iUnion₂.mp hx
    obtain ⟨c, hc', hj'⟩ := mem_iUnion₂.mp hi
    exact mem_iUnion₂.mpr ⟨i, mem_iUnion₂.mpr ⟨c, le_trans hc' hab, hj'⟩, hu⟩
  exact ⟨I, fun a ↦ (OmegaOne.countable_Iic a).biUnion fun b _ ↦ hj b, mono, hv⟩

/-- A chain of countable closed tests suffices if each final cell is Lindelöf inside A. -/
theorem Captures.lindelof (h : Captures A) (F : OmegaOne → Set (Set X)) (hm : Monotone F)
    (hf : ∀ a, (F a).Countable) (hc : ∀ a, ∀ D ∈ F a, IsClosed D)
    (hl : ∀ x ∈ A, IsLindelof (A ∩ cell (⋃ a, F a) x)) : IsLindelof A := by
  classical
  refine isLindelof_iff_countable_subcover.mpr ?_
  intro ι U ho hU
  obtain ⟨I, hi, mono, cov⟩ := partial_cover h F hm hf hc U ho hU
  let V (a : OmegaOne) := ⋃ i ∈ I a, U i
  have hv : A ⊆ ⋃ a, V a := fun x hx ↦ cov x hx (hl x hx)
  obtain ⟨a, ha⟩ := bounded_cover h V (fun _ ↦ isOpen_biUnion fun i _ ↦ ho i) mono hv
  exact ⟨I a, hi a, ha⟩

/-- A compact Hausdorff space with Lindelöf off-diagonal is metrizable. -/
theorem metrizable_of_offDiag [CompactSpace X] [T2Space X]
    (hl : IsLindelof (diagonal X)ᶜ) : MetrizableSpace X := by
  let P := (diagonal X)ᶜ
  have sep (p : P) : ∃ f : C(X, ℝ), f p.val.1 ≠ f p.val.2 := by
    obtain ⟨f, h, k, _⟩ := exists_continuous_zero_one_of_isClosed
      (isClosed_singleton (x := p.val.1)) (isClosed_singleton (x := p.val.2))
      (disjoint_singleton.mpr p.property)
    exact ⟨f, by rw [h (mem_singleton _), k (mem_singleton _)]; exact zero_ne_one⟩
  choose f hf using sep
  let V (p : P) := {q : X × X | f p q.1 ≠ f p q.2}
  have ho (p : P) : IsOpen (V p) := isOpen_ne_fun ((f p).continuous.comp continuous_fst)
    ((f p).continuous.comp continuous_snd)
  obtain ⟨J, hj, hc⟩ := hl.elim_countable_subcover V ho
    (fun p hp ↦ mem_iUnion.mpr ⟨⟨p, hp⟩, hf ⟨p, hp⟩⟩)
  let := hj.to_subtype
  let g (x : X) (i : J) := f i.val x
  have hg : Continuous g := continuous_pi fun i ↦ (f i.val).continuous
  have hi : Injective g := by
    intro x y he
    by_contra hne
    obtain ⟨p, hp, h⟩ := mem_iUnion₂.mp (hc (show (x, y) ∈ P from hne))
    exact h (congrFun he ⟨p, hp⟩)
  exact (hg.isClosedEmbedding hi).isEmbedding.metrizableSpace

private theorem product_lindelof {B C : Set X} [SecondCountableTopology B]
    [SecondCountableTopology C] (S : Set (X × X)) (hs : S ⊆ B ×ˢ C) : IsLindelof S := by
  let f := Prod.map (@Subtype.val X (· ∈ B)) (@Subtype.val X (· ∈ C))
  have h : IsLindelof (f ⁻¹' S) := isLindelof_iff_lindelofSpace.mpr inferInstance
  have he : f '' (f ⁻¹' S) = S := by
    refine Subset.antisymm (image_preimage_subset _ _) fun p hp ↦ ?_
    exact ⟨(⟨p.1, (hs hp).1⟩, ⟨p.2, (hs hp).2⟩), hp, rfl⟩
  exact he ▸ h.image (continuous_subtypeVal.prodMap continuous_subtypeVal)

open TopologyByExample.OpenProblems

/-- In a compact space the small diagonal captures uncountable sets off the diagonal. -/
theorem captures_offDiag [CompactSpace X] (h : HasSmallDiagonal X) :
    Captures (diagonal X)ᶜ := by
  intro S hs hu
  obtain ⟨T, ht, htu, hoff⟩ := h S hu (fun _ hp ↦ hs hp)
  exact ⟨closure T, fun _ hp ↦ hoff _ hp, isClosed_closure.isCompact,
    fun hc ↦ htu (hc.mono (subset_inter ht subset_closure))⟩

/-- Closed tests on the square need only leave Lindelöf pieces off the diagonal. -/
theorem metrizable_of_square_cells [CompactSpace X] [T2Space X] (h : HasSmallDiagonal X)
    (F : OmegaOne → Set (Set (X × X))) (hm : Monotone F) (hf : ∀ a, (F a).Countable)
    (hc : ∀ a, ∀ D ∈ F a, IsClosed D)
    (hl : ∀ p : X × X, p.1 ≠ p.2 → IsLindelof ((diagonal X)ᶜ ∩ cell (⋃ a, F a) p)) :
    MetrizableSpace X :=
  metrizable_of_offDiag ((captures_offDiag h).lindelof F hm hf hc hl)

/-- A compact Hausdorff space with a small diagonal is metrizable if an increasing chain
of countable families of closed sets leaves a metrizable intersection at every point.
The sets through different points need not give disjoint intersections. -/
theorem metrizable_of_cells [CompactSpace X] [T2Space X] (h : HasSmallDiagonal X)
    (F : OmegaOne → Set (Set X)) (hm : Monotone F) (hf : ∀ a, (F a).Countable)
    (hc : ∀ a, ∀ D ∈ F a, IsClosed D)
    (hl : ∀ x, MetrizableSpace (cell (⋃ a, F a) x)) : MetrizableSpace X := by
  let l (D : Set X) : Set (X × X) := Prod.fst ⁻¹' D
  let r (D : Set X) : Set (X × X) := Prod.snd ⁻¹' D
  let G (a : OmegaOne) := l '' F a ∪ r '' F a
  have hG (a : OmegaOne) : ∀ D ∈ G a, IsClosed D := by
    rintro _ (⟨D, hd, rfl⟩ | ⟨D, hd, rfl⟩)
    · exact (hc a D hd).preimage continuous_fst
    · exact (hc a D hd).preimage continuous_snd
  have sc (x : X) : SecondCountableTopology (cell (⋃ a, F a) x) := by
    have hcl : IsClosed (cell (⋃ a, F a) x) := closed_cell (by
      intro D hd
      obtain ⟨a, ha⟩ := mem_iUnion.mp hd
      exact hc a D ha) x
    let := hl x
    let := isCompact_iff_compactSpace.mp hcl.isCompact
    infer_instance
  apply metrizable_of_square_cells h G
    (fun _ _ hab ↦ union_subset_union (image_mono (hm hab)) (image_mono (hm hab)))
    (fun a ↦ ((hf a).image l).union ((hf a).image r)) hG
  intro p _
  let := sc p.1
  let := sc p.2
  apply product_lindelof (B := cell (⋃ a, F a) p.1) (C := cell (⋃ a, F a) p.2)
  intro q hq
  constructor
  · intro D hd hp
    obtain ⟨a, ha⟩ := mem_iUnion.mp hd
    exact hq.2 (l D) (mem_iUnion.mpr ⟨a, Or.inl (mem_image_of_mem l ha)⟩) hp
  · intro D hd hp
    obtain ⟨a, ha⟩ := mem_iUnion.mp hd
    exact hq.2 (r D) (mem_iUnion.mpr ⟨a, Or.inr (mem_image_of_mem r ha)⟩) hp

open Filter

private theorem tight [CompactSpace X] [T2Space X] (h : HasSmallDiagonal X)
    (hs : ∀ S : Set X, S.Countable → MetrizableSpace (closure S)) : CountablyTightSpace X := by
  classical
  have nc : ¬ ∃ Y : Set X, IsClosed Y ∧
      ∃ f : Y → CantorCubeOmegaOne.Space, Continuous f ∧ Surjective f := by
    rintro ⟨Y, hy, f, hf, hf'⟩
    let := CantorCubeOmegaOne.separableSpace
    obtain ⟨D, hd, hd'⟩ := exists_countable_dense CantorCubeOmegaOne.Space
    choose g hg using hf'
    let S := (fun z ↦ (g z).val) '' D
    have sub : closure S ⊆ Y := closure_minimal (image_subset_iff.mpr fun z _ ↦ (g z).property) hy
    let k : closure S → CantorCubeOmegaOne.Space := fun z ↦ f ⟨z.val, sub z.property⟩
    have hk : Continuous k := hf.comp (continuous_subtypeVal.subtype_mk fun z ↦ sub z.property)
    let := isCompact_iff_compactSpace.mp (isClosed_closure (s := S)).isCompact
    let := hs S (hd.image _)
    have sur : Surjective k := by
      have inc : D ⊆ range k := fun z hz ↦
        ⟨⟨(g z).val, subset_closure (mem_image_of_mem _ hz)⟩, hg z⟩
      exact fun z ↦ closure_minimal inc (isCompact_range hk).isClosed (hd' z)
    let := secondCountable_of_compact_surjection hk sur
    exact CantorCubeOmegaOne.not_metrizableSpace inferInstance
  by_contra hn
  obtain ⟨y, p, free, ht⟩ :=
    ConvergentFreeSequence.exists_tendsto_freeSequence_of_not_countablyTight hn nc
  have ne (a : OmegaOne) : ∃ b ≥ a, y b ≠ p := by
    by_contra! he
    obtain ⟨b, hb⟩ := exists_gt a
    exact disjoint_left.mp (free b) (subset_closure ⟨a, hb, he a le_rfl⟩)
      (subset_closure ⟨b, mem_Ici.mpr le_rfl, he b hb.le⟩)
  choose f hf hne using ne
  obtain ⟨K, hk, hc, hu⟩ := captured_indices (captures_offDiag h)
    (fun a ↦ (y (f a), p)) hne
  have ho := hc.isClosed.isOpen_compl.preimage
    (show Continuous fun z : X ↦ (z, p) from continuous_id.prodMk continuous_const)
  obtain ⟨b, hb⟩ := eventually_atTop.mp (ht.eventually
    (ho.mem_nhds (show (p, p) ∉ K from fun hp ↦ hk hp rfl)))
  obtain ⟨a, ha, hba⟩ := not_bddAbove_iff.mp hu b
  exact hb (f a) (hba.le.trans (hf a)) ha

/-- In a countably tight ambient space it suffices to check the part of A in
each separable closed subspace. -/
theorem Captures.lindelof_of_countable [CountablyTightSpace X] (h : Captures A)
    (hl : ∀ S : Set X, S.Countable → IsLindelof (A ∩ closure S)) : IsLindelof A := by
  classical
  refine isLindelof_iff_countable_subcover.mpr ?_
  intro ι U ho hU
  choose J hj hs using fun S : {S : Set X // S.Countable} ↦
    (hl S.val S.property).elim_countable_subcover U ho (inter_subset_left.trans hU)
  let seg (a : OmegaOne) (f : Iio a → A) : {S : Set X // S.Countable} :=
    ⟨range fun b ↦ (f b).val, by
      let := (OmegaOne.countable_Iio a).to_subtype
      exact countable_range _⟩
  by_contra! hn
  have pick (a : OmegaOne) (f : ∀ b, b < a → A) :
      ∃ x : A, x.val ∉ ⋃ i ∈ (⋃ b : Iic a, J (seg b.val
        (fun c ↦ f c.val (lt_of_lt_of_le c.property b.property)))), U i := by
    let := (OmegaOne.countable_Iic a).to_subtype
    obtain ⟨x, hx, hm⟩ := not_subset.mp (hn _ (countable_iUnion fun b : Iic a ↦
      hj (seg b.val (fun c ↦ f c.val (lt_of_lt_of_le c.property b.property)))))
    exact ⟨⟨x, hx⟩, hm⟩
  let step (a : OmegaOne) (f : ∀ b, b < a → A) := (pick a f).choose
  let p : OmegaOne → A := wellFounded_lt.fix step
  let q (a : OmegaOne) := (p a).val
  let S (a : OmegaOne) := seg a fun b ↦ p b.val
  let V (a : OmegaOne) := ⋃ b ∈ Iic a, ⋃ i ∈ J (S b), U i
  have miss (a : OmegaOne) : q a ∉ V a := by
    have eqn : p a = (pick a (fun c _ ↦ p c)).choose := wellFounded_lt.fix_eq step a
    intro hx
    obtain ⟨b, hb, h'⟩ := mem_iUnion₂.mp hx
    obtain ⟨i, hi, hu⟩ := mem_iUnion₂.mp h'
    apply (pick a (fun c _ ↦ p c)).choose_spec
    exact mem_iUnion₂.mpr ⟨i, mem_iUnion.mpr ⟨⟨b, hb⟩, hi⟩, by unfold q at hu; rwa [← eqn]⟩
  have cap : Captures (A ∩ closure (range q)) := by
    intro T ht hu
    obtain ⟨K, hk, hc, h'⟩ := h T (ht.trans inter_subset_left) hu
    refine ⟨K ∩ closure (range q), inter_subset_inter hk (Subset.refl _),
      hc.inter_right isClosed_closure, ?_⟩
    intro he
    apply h'
    apply Set.Countable.mono _ he
    exact fun _ hx ↦ ⟨hx.1, hx.2, (ht hx.1).2⟩
  have cov : A ∩ closure (range q) ⊆ ⋃ a, V a := by
    rintro x ⟨hx, hx'⟩
    obtain ⟨T, ht, hc, he⟩ := CountablyTightSpace.out _ _ hx'
    choose g hg using fun z : T ↦ ht z.property
    let := hc.to_subtype
    obtain ⟨a, ha⟩ := OmegaOne.bddAbove_of_countable (countable_range g)
    obtain ⟨b, hb⟩ := exists_gt a
    have sub : T ⊆ (S b).val := fun z hz ↦
      ⟨⟨g ⟨z, hz⟩, (ha (mem_range_self _)).trans_lt hb⟩, hg ⟨z, hz⟩⟩
    exact mem_iUnion.mpr ⟨b, mem_iUnion₂.mpr
      ⟨b, mem_Iic.mpr le_rfl, hs _ ⟨hx, closure_mono sub he⟩⟩⟩
  obtain ⟨a, ha⟩ := bounded_cover cap V
    (fun _ ↦ isOpen_biUnion fun _ _ ↦ isOpen_biUnion fun i _ ↦ ho i)
    (fun _ _ hab ↦ biUnion_subset_biUnion_left (Iic_subset_Iic.mpr hab)) cov
  exact miss a (ha ⟨(p a).property, subset_closure (mem_range_self _)⟩)

/-- The separable reduction for compact spaces with a small diagonal (Dow and Pavlov). -/
theorem metrizable_of_separable_closures [CompactSpace X] [T2Space X] (h : HasSmallDiagonal X)
    (hs : ∀ S : Set X, S.Countable → MetrizableSpace (closure S)) : MetrizableSpace X := by
  let := tight h hs
  let : CountablyTightSpace (X × X) := CompactHausdorff.product_countablyTight_of_compact_t2
  apply metrizable_of_offDiag
  apply (captures_offDiag h).lindelof_of_countable
  intro S hc
  have sc (f : X × X → X) : SecondCountableTopology (closure (f '' S)) := by
    let := hs _ (hc.image f)
    let := isCompact_iff_compactSpace.mp (isClosed_closure (s := f '' S)).isCompact
    infer_instance
  let := sc Prod.fst
  let := sc Prod.snd
  apply product_lindelof (B := closure (Prod.fst '' S)) (C := closure (Prod.snd '' S))
  exact fun p hp ↦ ⟨image_closure_subset_closure_image continuous_fst
    (mem_image_of_mem _ hp.2), image_closure_subset_closure_image continuous_snd
    (mem_image_of_mem _ hp.2)⟩

/-- The small diagonal property passes to subspaces. -/
theorem restrict_small (h : HasSmallDiagonal X) (Y : Set X) : HasSmallDiagonal Y := by
  let f := Prod.map (@Subtype.val X (· ∈ Y)) (@Subtype.val X (· ∈ Y))
  have hf : Continuous f := continuous_subtypeVal.prodMap continuous_subtypeVal
  have hi : Injective f := Subtype.val_injective.prodMap Subtype.val_injective
  intro S hu hs
  obtain ⟨T, ht, htu, hoff⟩ := h (f '' S)
    (fun hc ↦ hu (countable_of_injective_of_countable_image hi.injOn hc)) (by
      rintro _ ⟨p, hp, rfl⟩ he
      exact hs p hp (Subtype.ext he))
  refine ⟨S ∩ f ⁻¹' T, inter_subset_left, fun hc ↦ htu ((hc.image f).mono ?_), ?_⟩
  · intro z hz
    obtain ⟨p, hp, rfl⟩ := ht hz
    exact ⟨p, ⟨hp, hz⟩, rfl⟩
  · intro p hp he
    have sub : S ∩ f ⁻¹' T ⊆ f ⁻¹' closure T := fun z hz ↦ subset_closure (hz.2 : f z ∈ T)
    exact hoff (f p) (closure_minimal sub (isClosed_closure.preimage hf) hp)
      (congrArg Subtype.val he)

/-- Each countable set may use its own closed tests on its closure. -/
theorem metrizable_of_local_cells [CompactSpace X] [T2Space X] (h : HasSmallDiagonal X)
    (hs : ∀ S : Set X, S.Countable → ∃ F : OmegaOne → Set (Set (closure S)),
      Monotone F ∧ (∀ a, (F a).Countable) ∧ (∀ a, ∀ D ∈ F a, IsClosed D) ∧
        ∀ x, MetrizableSpace (cell (⋃ a, F a) x)) : MetrizableSpace X := by
  apply metrizable_of_separable_closures h
  intro S hc
  let := isCompact_iff_compactSpace.mp (isClosed_closure (s := S)).isCompact
  obtain ⟨F, hm, hf, hd, hl⟩ := hs S hc
  exact metrizable_of_cells (restrict_small h _) F hm hf hd hl

omit [TopologicalSpace X] in
private theorem fibre_cell {Y : Type} (q : X → Y) (U : OmegaOne → Set Y)
    (sep : ∀ y z : Y, y ≠ z → ∃ a, y ∈ U a ∧ z ∉ U a) (x : X) :
    cell (⋃ a, (fun b ↦ (q ⁻¹' U b)ᶜ) '' Iic a) x = q ⁻¹' {q x} := by
  let D (a : OmegaOne) := (q ⁻¹' U a)ᶜ
  ext z
  constructor
  · intro hz
    change q z = q x
    by_contra hn
    obtain ⟨a, ha, hb⟩ := sep _ _ hn
    exact hz (D a) (mem_iUnion.mpr ⟨a, mem_image_of_mem D (mem_Iic.mpr le_rfl)⟩) hb ha
  · intro hz B hB hx
    obtain ⟨a, ha⟩ := mem_iUnion.mp hB
    obtain ⟨b, _, rfl⟩ := ha
    change q z = q x at hz
    exact fun he ↦ hx (hz ▸ (show q z ∈ U b from he) : q x ∈ U b)

/-- An open family indexed by ω₁ separating ordered pairs in the target suffices.
In particular one can use a base of size at most ℵ₁ in a T₁ target. -/
theorem metrizable_of_fibres [CompactSpace X] [T2Space X] (h : HasSmallDiagonal X)
    {Y : Type} [TopologicalSpace Y] {q : X → Y} (hq : Continuous q)
    (U : OmegaOne → Set Y) (ho : ∀ a, IsOpen (U a))
    (sep : ∀ y z : Y, y ≠ z → ∃ a, y ∈ U a ∧ z ∉ U a)
    (hm : ∀ y : Y, MetrizableSpace (q ⁻¹' {y})) : MetrizableSpace X := by
  let D (a : OmegaOne) := (q ⁻¹' U a)ᶜ
  let F (a : OmegaOne) := D '' Iic a
  apply metrizable_of_cells h F (fun _ _ hab ↦ image_mono (Iic_subset_Iic.mpr hab))
    (fun a ↦ (OmegaOne.countable_Iic a).image D)
  · rintro a _ ⟨b, _, rfl⟩
    exact ((ho b).preimage hq).isClosed_compl
  intro x
  rw [show cell (⋃ a, F a) x = q ⁻¹' {q x} from fibre_cell q U sep x]
  exact hm _

/-- The target and each fibre may independently have up to ℵ₁ open sets
separating ordered pairs. In particular they can all have weight at most ℵ₁. -/
theorem metrizable_of_separated_fibres [CompactSpace X] [T2Space X] (h : HasSmallDiagonal X)
    {Y : Type} [TopologicalSpace Y] [T1Space Y] {q : X → Y} (hq : Continuous q)
    (U : OmegaOne → Set Y) (ho : ∀ a, IsOpen (U a))
    (sep : ∀ y z : Y, y ≠ z → ∃ a, y ∈ U a ∧ z ∉ U a)
    (hf : ∀ y : Y, ∃ V : OmegaOne → Set (q ⁻¹' {y}), (∀ a, IsOpen (V a)) ∧
      ∀ x z : q ⁻¹' {y}, x ≠ z → ∃ a, x ∈ V a ∧ z ∉ V a) : MetrizableSpace X := by
  apply metrizable_of_fibres h hq U ho sep
  intro y
  let := isCompact_iff_compactSpace.mp ((isClosed_singleton (x := y)).preimage hq).isCompact
  obtain ⟨V, hv, hs⟩ := hf y
  apply metrizable_of_fibres (restrict_small h _) continuous_id V hv hs
  intro z
  change MetrizableSpace ({z} : Set (q ⁻¹' {y}))
  infer_instance

variable {Y : Type} [TopologicalSpace Y]

/-- Capture passes to closed parts. -/
theorem Captures.inter (h : Captures A) {B : Set X} (hb : IsClosed B) :
    Captures (A ∩ B) := by
  intro S hs hu
  obtain ⟨K, hk, hc, h'⟩ := h S (hs.trans inter_subset_left) hu
  refine ⟨K ∩ B, inter_subset_inter hk (Subset.refl _), hc.inter_right hb, ?_⟩
  intro he
  apply h'
  apply Set.Countable.mono _ he
  exact fun _ hx ↦ ⟨hx.1, hx.2, (hs hx.1).2⟩

/-- Capture passes to continuous images. -/
theorem Captures.image (h : Captures A) {q : X → Y} (hq : Continuous q) :
    Captures (q '' A) := by
  classical
  intro S hs hu
  choose g hg he using fun z : S ↦ hs z.property
  have hn : ¬ (range g).Countable := by
    intro hc
    apply hu
    apply (hc.image q).mono
    exact fun z hz ↦ ⟨g ⟨z, hz⟩, mem_range_self _, he _⟩
  obtain ⟨K, hk, hc, h'⟩ := h _ (range_subset_iff.mpr hg) hn
  refine ⟨q '' K, image_mono hk, hc.image hq, fun hd ↦ h' ?_⟩
  apply countable_of_injective_of_countable_image (f := q)
  · rintro _ ⟨⟨i, rfl⟩, _⟩ _ ⟨⟨j, rfl⟩, _⟩ hij
    exact congrArg g (Subtype.ext ((he i).symm.trans (hij.trans (he j))))
  apply hd.mono
  rintro _ ⟨_, ⟨⟨z, rfl⟩, hz⟩, rfl⟩
  exact ⟨(he z).symm ▸ z.property, mem_image_of_mem _ hz⟩

private theorem Captures.indexed (h : Captures A) {ι : Type} (q : ι → X)
    (S : Set ι) (hs : S ⊆ q ⁻¹' A) (hu : ¬ S.Countable) :
    ∃ K ⊆ A, IsCompact K ∧ ¬ (S ∩ q ⁻¹' K).Countable := by
  by_cases hc : (q '' S).Countable
  · have ex : ∃ z ∈ q '' S, ¬ (S ∩ q ⁻¹' {z}).Countable := by
      by_contra! hn
      apply hu
      apply (hc.biUnion (t := fun z _ ↦ S ∩ q ⁻¹' {z}) hn).mono
      exact fun x hx ↦ mem_iUnion₂.mpr ⟨q x, mem_image_of_mem _ hx, hx, rfl⟩
    obtain ⟨z, hz, he⟩ := ex
    exact ⟨{z}, singleton_subset_iff.mpr (image_subset_iff.mpr hs hz), isCompact_singleton, he⟩
  obtain ⟨K, hk, hK, he⟩ := h _ (image_subset_iff.mpr hs) hc
  refine ⟨K, hk, hK, fun hd ↦ he ?_⟩
  apply (hd.image q).mono
  rintro _ ⟨⟨x, hx, rfl⟩, h'⟩
  exact ⟨x, ⟨hx, h'⟩, rfl⟩

/-- In a compact domain the inverse image of a captured set in a Hausdorff space
is captured. -/
theorem Captures.preimage [T2Space X] [CompactSpace Y] (h : Captures A)
    {q : Y → X} (hq : Continuous q) : Captures (q ⁻¹' A) := by
  intro S hs hu
  obtain ⟨K, hk, hK, he⟩ := h.indexed q S hs hu
  exact ⟨q ⁻¹' K, preimage_mono hk, (hK.isClosed.preimage hq).isCompact, he⟩

/-- A cover detecting the parameters of interest only needs to fail to have
a countable subcover on their fibres. -/
theorem Captures.parameters [T1Space Y] (h : Captures A) {q : X → Y} (hq : Continuous q)
    (U : OmegaOne → Set Y) (ho : ∀ a, IsOpen (U a))
    (sep : ∀ y z : Y, y ≠ z → ∃ a, y ∈ U a ∧ z ∉ U a)
    {ι : Type} (W : ι → Set X) (hw : ∀ i, IsOpen (W i)) (ha : A ⊆ ⋃ i, W i)
    (B : Set Y) (good : ∀ y ∉ B, IsLindelof (A ∩ q ⁻¹' {y}))
    (bad : ∀ y ∈ B, ∀ t : Set ι, t.Countable → ¬ A ∩ q ⁻¹' {y} ⊆ ⋃ i ∈ t, W i) :
    Captures B := by
  let D (a : OmegaOne) := (q ⁻¹' U a)ᶜ
  let F (a : OmegaOne) := D '' Iic a
  have hd (a : OmegaOne) : ∀ E ∈ F a, IsClosed E := by
    rintro _ ⟨b, _, rfl⟩
    exact ((ho b).preimage hq).isClosed_compl
  obtain ⟨I, hi, mono, cov⟩ := partial_cover h F
    (fun _ _ hab ↦ image_mono (Iic_subset_Iic.mpr hab))
    (fun a ↦ (OmegaOne.countable_Iic a).image D) hd W hw ha
  let V (a : OmegaOne) := ⋃ i ∈ I a, W i
  have hv (a) : IsOpen (V a) := isOpen_biUnion fun i _ ↦ hw i
  have he : q '' (A ∩ (⋃ a, V a)ᶜ) = B := by
    ext y
    constructor
    · rintro ⟨x, ⟨hx, hn⟩, rfl⟩
      by_contra hb
      apply hn
      apply cov x hx
      rw [show cell (⋃ a, F a) x = q ⁻¹' {q x} from fibre_cell q U sep x]
      exact good _ hb
    · intro hy
      by_contra hn
      have sub : A ∩ q ⁻¹' {y} ⊆ ⋃ a, V a := by
        rintro x ⟨hx, he⟩
        by_contra hh
        exact hn ⟨x, ⟨hx, hh⟩, he⟩
      have cl : IsClosed (q ⁻¹' {y}) := isClosed_singleton.preimage hq
      obtain ⟨a, ha'⟩ := bounded_cover (h.inter cl) V hv mono sub
      exact bad y hy _ (hi a) ha'
  rw [← he]
  exact (h.inter (isOpen_iUnion hv).isClosed_compl).image hq

/-- For a compact family of closed subsets of a compact space with small diagonal,
the parameters of nonmetrizable members capture uncountable sets. -/
theorem captures_nonmetrizable [CompactSpace X] [T2Space X] [CompactSpace Y] [T2Space Y]
    (h : HasSmallDiagonal X) (U : OmegaOne → Set Y) (ho : ∀ a, IsOpen (U a))
    (sep : ∀ y z : Y, y ≠ z → ∃ a, y ∈ U a ∧ z ∉ U a)
    (K : Y → Set X) (hk : IsClosed {p : Y × X | p.2 ∈ K p.1}) :
    Captures {y | ¬ MetrizableSpace (K y)} := by
  classical
  let R := {p : Y × X × X | p.2.1 ∈ K p.1 ∧ p.2.2 ∈ K p.1}
  have hr : IsClosed R :=
    (hk.preimage (continuous_fst.prodMk (continuous_fst.comp continuous_snd))).inter
      (hk.preimage (continuous_fst.prodMk (continuous_snd.comp continuous_snd)))
  let A := (Prod.snd ⁻¹' (diagonal X)ᶜ) ∩ R
  have cap : Captures A := ((captures_offDiag h).preimage continuous_snd).inter hr
  let W (f : C(X, ℝ)) := {p : Y × X × X | f p.2.1 ≠ f p.2.2}
  have hw (f : C(X, ℝ)) : IsOpen (W f) := isOpen_ne_fun
    (f.continuous.comp (continuous_fst.comp continuous_snd))
    (f.continuous.comp (continuous_snd.comp continuous_snd))
  have ha : A ⊆ ⋃ f, W f := by
    intro p hp
    obtain ⟨f, h0, h1, _⟩ := exists_continuous_zero_one_of_isClosed
      (isClosed_singleton (x := p.2.1)) (isClosed_singleton (x := p.2.2))
      (disjoint_singleton.mpr hp.1)
    exact mem_iUnion.mpr ⟨f, by
      change f p.2.1 ≠ f p.2.2
      rw [h0 (mem_singleton _), h1 (mem_singleton _)]
      exact zero_ne_one⟩
  have compact (y : Y) : CompactSpace (K y) := isCompact_iff_compactSpace.mp
    (hk.preimage (show Continuous fun x : X ↦ (y, x) from
      continuous_const.prodMk continuous_id)).isCompact
  apply cap.parameters continuous_fst U ho sep W hw ha
  · intro y hy
    let := compact y
    let : MetrizableSpace (K y) := of_not_not hy
    let g : X × X → Y × X × X := fun p ↦ (y, p)
    have hg : Continuous g := continuous_const.prodMk continuous_id
    let S := A ∩ Prod.fst ⁻¹' {y}
    have eq : g '' (g ⁻¹' S) = S := by
      refine Subset.antisymm (image_preimage_subset _ _) ?_
      rintro ⟨z, p⟩ ⟨hp, he⟩
      change z = y at he
      subst z
      exact ⟨p, ⟨hp, rfl⟩, rfl⟩
    have hl := product_lindelof (B := K y) (C := K y) (g ⁻¹' S) (fun _ hp ↦ hp.1.2)
    change IsLindelof S
    exact eq ▸ hl.image hg
  · intro y hy t ht hs
    let := compact y
    let := ht.to_subtype
    let g (x : K y) (f : t) := f.val x.val
    have hg : Continuous g := continuous_pi fun f ↦ f.val.continuous.comp continuous_subtypeVal
    have hi : Injective g := by
      intro x z he
      apply Subtype.ext
      by_contra hn
      have hp : (y, x.val, z.val) ∈ A ∩ Prod.fst ⁻¹' {y} :=
        ⟨⟨hn, x.property, z.property⟩, rfl⟩
      obtain ⟨f, hf, hf'⟩ := mem_iUnion₂.mp (hs hp)
      exact hf' (congrFun he ⟨f, hf⟩)
    exact hy (hg.isClosedEmbedding hi).isEmbedding.metrizableSpace


/-- Capture globalizes local hereditary Lindelöfness. -/
theorem Captures.hereditarily (h : Captures A)
    (hl : ∀ x ∈ A, ∃ V, IsOpen V ∧ x ∈ V ∧ ∀ B ⊆ A ∩ V, IsLindelof B)
    (S : Set X) (hs : S ⊆ A) : IsLindelof S := by
  classical
  refine isLindelof_iff_countable_subcover.mpr ?_
  intro ι U ho hu
  choose i hi using fun x : S ↦ mem_iUnion.mp (hu x.property)
  by_contra! hn
  have pick (a : OmegaOne) (f : ∀ b, b < a → S) :
      ∃ x : S, x.val ∉ ⋃ j ∈ range (fun b : Iio a ↦ i (f b b.property)), U j := by
    let := (OmegaOne.countable_Iio a).to_subtype
    obtain ⟨x, hx, hm⟩ := not_subset.mp (hn (range fun b : Iio a ↦ i (f b b.property))
      (countable_range _))
    exact ⟨⟨x, hx⟩, hm⟩
  let step (a : OmegaOne) (f : ∀ b, b < a → S) := (pick a f).choose
  let p : OmegaOne → S := wellFounded_lt.fix step
  let q (a : OmegaOne) := (p a).val
  obtain ⟨K, hk, hc, hb⟩ := captured_indices h q (fun a ↦ hs (p a).property)
  choose V hv hx hm using fun z : K ↦ hl z.val (hk z.property)
  obtain ⟨F, hf⟩ := hc.elim_finite_subcover V hv
    (fun x hx' ↦ mem_iUnion.mpr ⟨⟨x, hx'⟩, hx _⟩)
  have hl' : IsLindelof (range q ∩ K) := by
    have eq : range q ∩ K = ⋃ z ∈ F, (range q ∩ K) ∩ V z := by
      ext x
      constructor
      · intro hx'
        obtain ⟨z, hz, h'⟩ := mem_iUnion₂.mp (hf hx'.2)
        exact mem_iUnion₂.mpr ⟨z, hz, hx', h'⟩
      · intro h'
        obtain ⟨z, _, hz⟩ := mem_iUnion₂.mp h'
        exact hz.1
    rw [eq]
    exact F.countable_toSet.isLindelof_biUnion fun z _ ↦ hm z _
      (fun _ h' ↦ ⟨hk h'.1.2, h'.2⟩)
  obtain ⟨J, hj, hJ⟩ := hl'.elim_countable_subcover (fun a ↦ U (i (p a)))
    (fun _ ↦ ho _) (by
      rintro _ ⟨⟨a, rfl⟩, _⟩
      exact mem_iUnion.mpr ⟨a, hi _⟩)
  obtain ⟨d, hd⟩ := OmegaOne.bddAbove_of_countable hj
  obtain ⟨a, ha, hda⟩ := not_bddAbove_iff.mp hb d
  obtain ⟨b, hbj, hu'⟩ := mem_iUnion₂.mp (hJ ⟨mem_range_self a, ha⟩)
  have eqn : p a = (pick a (fun c _ ↦ p c)).choose := wellFounded_lt.fix_eq step a
  apply (pick a (fun c _ ↦ p c)).choose_spec
  exact mem_iUnion₂.mpr ⟨i (p b), ⟨⟨b, (hd hbj).trans_lt hda⟩, rfl⟩,
    by unfold q at hu'; rwa [← eqn]⟩

/-- Even after excluding any one point there is a point of a nonmetrizable closed
subspace with no relatively second countable neighbourhood. -/
theorem exists_large_point [CompactSpace X] [T2Space X] (h : HasSmallDiagonal X)
    {K : Set X} (hk : IsClosed K) (hn : ¬ MetrizableSpace K) (x : X) :
    ∃ y ∈ K, y ≠ x ∧ ∀ V : Set X, IsOpen V → y ∈ V →
      ¬ SecondCountableTopology (K ∩ V : Set X) := by
  classical
  by_contra! he
  let A := (fun y : X ↦ (y, x)) ⁻¹' (diagonal X)ᶜ ∩ K
  have cap : Captures A := ((captures_offDiag h).preimage
    (show Continuous fun y : X ↦ (y, x) from continuous_id.prodMk continuous_const)).inter hk
  choose V hv hy hm using fun y : A ↦ he y.val y.property.2 y.property.1
  have hl : IsLindelof A := by
    apply cap.hereditarily _ A (Subset.refl _)
    intro y h'
    let z : A := ⟨y, h'⟩
    refine ⟨V z, hv z, hy z, fun B hb ↦ ?_⟩
    let := hm z
    have sub : B ⊆ K ∩ V z := fun _ hp ↦ ⟨(hb hp).1.2, (hb hp).2⟩
    let := (IsEmbedding.inclusion sub).secondCountableTopology
    exact isLindelof_iff_lindelofSpace.mpr inferInstance
  obtain ⟨J, hj, hJ⟩ := hl.elim_countable_subcover V hv
    (fun y h' ↦ mem_iUnion.mpr ⟨⟨y, h'⟩, hy _⟩)
  let := hj.to_subtype
  let B : Option J → Set X
    | none => {x}
    | some i => K ∩ V i.val
  have sc (i : Option J) : SecondCountableTopology (B i) := by
    cases i with
    | none => change SecondCountableTopology ({x} : Set X); infer_instance
    | some i => exact hm _
  have cov (y : K) : ∃ i, y.val ∈ B i := by
    by_cases hy' : y.val = x
    · exact ⟨none, hy'⟩
    obtain ⟨z, hz, hv'⟩ := mem_iUnion₂.mp (hJ ⟨hy', y.property⟩)
    exact ⟨some ⟨z, hz⟩, y.property, hv'⟩
  let := isCompact_iff_compactSpace.mp hk.isCompact
  apply hn
  apply metrizable_of_offDiag
  let f := Prod.map (@Subtype.val X (· ∈ K)) (@Subtype.val X (· ∈ K))
  rw [(show IsEmbedding f from IsEmbedding.subtypeVal.prodMap
    IsEmbedding.subtypeVal).isLindelof_iff]
  let S := f '' (diagonal K)ᶜ
  have eq : S = ⋃ i, ⋃ j, S ∩ (B i ×ˢ B j) := by
    refine Subset.antisymm ?_ (iUnion_subset fun _ ↦ iUnion_subset fun _ ↦ inter_subset_left)
    rintro _ ⟨p, hp, rfl⟩
    obtain ⟨i, hi⟩ := cov p.1
    obtain ⟨j, hj'⟩ := cov p.2
    exact mem_iUnion₂.mpr ⟨i, j, ⟨p, hp, rfl⟩, hi, hj'⟩
  change IsLindelof S
  rw [eq]
  exact isLindelof_iUnion fun i ↦ isLindelof_iUnion fun j ↦
    product_lindelof (B := B i) (C := B j) _ inter_subset_right

/-- One pair of disjoint closed sets splits uncountably many members of the family
into two nonmetrizable pieces each. No topology on the index set is needed. -/
theorem uniform_split [CompactSpace X] [T2Space X] (h : HasSmallDiagonal X)
    {ι : Type} (K : ι → Set X) (hk : ∀ i, IsClosed (K i))
    (S : Set ι) (hs : ¬ S.Countable) (hn : ∀ i ∈ S, ¬ MetrizableSpace (K i)) :
    ∃ B C : Set X, IsClosed B ∧ IsClosed C ∧ Disjoint B C ∧
      ¬ {i ∈ S | ¬ MetrizableSpace (K i ∩ B : Set X) ∧
        ¬ MetrizableSpace (K i ∩ C : Set X)}.Countable := by
  classical
  obtain ⟨i, hi⟩ := Set.ne_empty_iff_nonempty.mp (show S ≠ ∅ from
    fun he ↦ hs (he.symm ▸ countable_empty))
  have hne : (K i).Nonempty := by
    by_contra! he
    apply hn i hi
    rw [he]
    infer_instance
  obtain ⟨x, _⟩ := hne
  have point (j : ι) : ∃ p : X × X, j ∈ S → p.1 ≠ p.2 ∧
      ∀ V : Set X, IsOpen V →
        (p.1 ∈ V → ¬ MetrizableSpace (K j ∩ closure V : Set X)) ∧
        (p.2 ∈ V → ¬ MetrizableSpace (K j ∩ closure V : Set X)) := by
    by_cases hj : j ∈ S
    · obtain ⟨z, _, _, hz⟩ := exists_large_point h (hk j) (hn j hj) x
      obtain ⟨y, _, hyz, hy⟩ := exists_large_point h (hk j) (hn j hj) z
      refine ⟨(y, z), fun _ ↦ ⟨hyz, fun V hv ↦ ?_⟩⟩
      have sc (hm : MetrizableSpace (K j ∩ closure V : Set X)) :
          SecondCountableTopology (K j ∩ V : Set X) := by
        let := isCompact_iff_compactSpace.mp ((hk j).inter
          (isClosed_closure (s := V))).isCompact
        exact (IsEmbedding.inclusion (inter_subset_inter (Subset.refl (K j))
          (subset_closure (s := V)))).secondCountableTopology
      exact ⟨fun he hm ↦ hy V hv he (sc hm), fun he hm ↦ hz V hv he (sc hm)⟩
    exact ⟨(x, x), fun he ↦ (hj he).elim⟩
  choose p hp using point
  obtain ⟨L, hl, hc, hu⟩ := (captures_offDiag h).indexed p S (fun j hj ↦ (hp j hj).1) hs
  choose V hV hv W hW hw hd using fun a : L ↦
    exists_open_nhds_disjoint_closure (show a.val.1 ≠ a.val.2 from hl a.property)
  obtain ⟨F, hf⟩ := hc.elim_finite_subcover (fun a ↦ V a ×ˢ W a)
    (fun a ↦ (hv a).prod (hw a)) (fun a ha ↦ mem_iUnion.mpr ⟨⟨a, ha⟩, hV _, hW _⟩)
  by_contra! he
  apply hu
  have small (a : L) : {j ∈ S | p j ∈ V a ×ˢ W a}.Countable := by
    apply (he (closure (V a)) (closure (W a)) isClosed_closure isClosed_closure (hd a)).mono
    rintro j ⟨hj, hv', hw'⟩
    exact ⟨hj, ((hp j hj).2 _ (hv a)).1 hv', ((hp j hj).2 _ (hw a)).2 hw'⟩
  apply (F.countable_toSet.biUnion (fun a _ ↦ small a)).mono
  rintro j ⟨hj, hl'⟩
  obtain ⟨a, ha, h'⟩ := mem_iUnion₂.mp (hf hl')
  exact mem_iUnion₂.mpr ⟨a, ha, hj, h'⟩

/-- A single split remains valid throughout a compact set of parameters meeting
the prescribed family uncountably. -/
theorem compact_split [CompactSpace X] [T2Space X] [CompactSpace Y] [T2Space Y]
    (h : HasSmallDiagonal X) (U : OmegaOne → Set Y) (ho : ∀ a, IsOpen (U a))
    (sep : ∀ y z : Y, y ≠ z → ∃ a, y ∈ U a ∧ z ∉ U a)
    (K : Y → Set X) (hk : IsClosed {p : Y × X | p.2 ∈ K p.1})
    (S : Set Y) (hs : ¬ S.Countable) (hn : ∀ y ∈ S, ¬ MetrizableSpace (K y)) :
    ∃ B C : Set X, IsClosed B ∧ IsClosed C ∧ Disjoint B C ∧
      ∃ L : Set Y, IsCompact L ∧ ¬ (S ∩ L).Countable ∧
        ∀ y ∈ L, ¬ MetrizableSpace (K y ∩ B : Set X) ∧
          ¬ MetrizableSpace (K y ∩ C : Set X) := by
  have cl (y : Y) : IsClosed (K y) := hk.preimage
    (show Continuous fun x : X ↦ (y, x) from continuous_const.prodMk continuous_id)
  obtain ⟨B, C, hb, hc, hd, hu⟩ := uniform_split h K cl S hs hn
  let bad (D : Set X) := {y | ¬ MetrizableSpace (K y ∩ D : Set X)}
  have cap (D : Set X) (hD : IsClosed D) : Captures (bad D) :=
    captures_nonmetrizable h U ho sep (fun y ↦ K y ∩ D) (hk.inter (hD.preimage continuous_snd))
  let T := S ∩ (bad B ∩ bad C)
  obtain ⟨P, hp, hp', hu'⟩ := cap B hb T (fun _ ht ↦ ht.2.1) hu
  obtain ⟨Q, hq, hq', hu''⟩ := cap C hc (T ∩ P) (fun _ ht ↦ ht.1.2.2) hu'
  refine ⟨B, C, hb, hc, hd, P ∩ Q, hp'.inter_right hq'.isClosed, ?_,
    fun _ hy ↦ ⟨hp hy.1, hq hy.2⟩⟩
  intro he
  apply hu''
  apply he.mono
  exact fun _ hy ↦ ⟨hy.1.1.1, hy.1.2, hy.2⟩

end TopologyByExample.SmallDiagonalReflection

end

end _Consolidated_001

-- Source: TopologyByExample.Theorems.StationaryPsi
section _Consolidated_002

/-!
# A Ψ-like space over `ω₁` from disjoint stationary sets

Let `ω₁` carry the discrete structure and consider its ultrafilters. A *ladder* at a countable
ordinal `δ` is a set of ordinals below `δ` with only finitely many members below each `β < δ`.
The space consists of the principal ultrafilters together with the ultrafilters containing a
ladder, with the topology of the Stone–Čech compactification of the discrete space `ω₁`; it is
completely regular as a subspace of a compact Hausdorff space.

The principal ultrafilters form a dense set of isolated points. Every infinite set of countable
ordinals has a monotone subsequence that is either eventually constant or ranges over a ladder, and
any ultrafilter finer than the tails of that subsequence lies in the space. A continuous real
function unbounded on the space would therefore be unbounded near one of its points, so the space
is pseudocompact.

By Ulam's argument, `ω₁` contains infinitely many disjoint stationary sets `T₀, T₁, …`. Colour a
countable ordinal `k + 1` when it lies in `T k`, and `0` otherwise. The open sets `U n`, made of the
principal ultrafilters and the ultrafilters containing a ladder at an ordinal of colour at most `n`,
cover the space. A point-finite open refinement gives every ordinal `a` a bound `b a` on the
indices of the members containing the principal ultrafilter at `a`; some fibre `b ⁻¹' {k}` is
uncountable, its limit points form a closed unbounded set, and a ladder inside the fibre
converging to a point of `T k` gives an ultrafilter outside `U k` whose neighbourhoods all contain
principal ultrafilters of the fibre, a contradiction.

Clubs and stationary sets are the library's
`TopologyByExample.FirstCountableCorsonNonEberlein.IsClub` and `IsStationary`.
The declarations are in the namespace `TopologyByExample.StationaryPsi`.

This file was written by Claude Opus 5.5 (Anthropic's AI model) working under the direction of
Deklan Webster.
-/

@[expose] public section

open Set Filter Topology Function
open TopologyByExample.FirstCountableCorsonNonEberlein (IsClub IsStationary)
local notation "IsClub" => TopologyByExample.FirstCountableCorsonNonEberlein.IsClub
local notation "IsStationary" => TopologyByExample.FirstCountableCorsonNonEberlein.IsStationary

namespace TopologyByExample.StationaryPsi

/-! ### Closed unbounded and stationary sets of countable ordinals -/


/-- A countable intersection of closed unbounded sets is closed and unbounded. -/
theorem isClubIInter {C : ℕ → Set OmegaOne} (hC : ∀ n, IsClub (C n)) :
    IsClub (⋂ n, C n) := by
  refine ⟨isClosed_iInter fun n ↦ (hC n).1, not_bddAbove_iff.2 fun α₀ ↦ ?_⟩
  have hnext : ∀ (n : ℕ) (x : OmegaOne), ∃ y ∈ C n, x < y := fun n x ↦
    not_bddAbove_iff.1 (hC n).2 x
  choose nx hnxC hnx using hnext
  let seq : ℕ → OmegaOne := fun j ↦ Nat.rec α₀ (fun j prev ↦ nx (Nat.unpair j).1 prev) j
  have hgt : ∀ j, seq j < seq (j + 1) := fun j ↦ hnx _ (seq j)
  have hmono : StrictMono seq := strictMono_nat_of_lt_succ hgt
  have hbdd : BddAbove (range seq) := OmegaOne.bddAbove_of_countable (countable_range seq)
  have hlim : Tendsto seq atTop (𝓝 (⨆ j, seq j)) := tendsto_atTop_ciSup hmono.monotone hbdd
  refine ⟨⨆ j, seq j, mem_iInter.2 fun n ↦ ?_, (hgt 0).trans_le (le_ciSup hbdd 1)⟩
  have hsub : Tendsto (fun i ↦ Nat.pair n i + 1) atTop atTop :=
    tendsto_atTop_mono (fun i ↦ (Nat.right_le_pair n i).trans (Nat.le_succ _)) tendsto_id
  refine (hC n).1.mem_of_tendsto (hlim.comp hsub) (Eventually.of_forall fun i ↦ ?_)
  change nx (Nat.unpair (Nat.pair n i)).1 (seq (Nat.pair n i)) ∈ C n
  rw [Nat.unpair_pair]
  exact hnxC _ _

/-- Ulam's theorem: there are infinitely many pairwise disjoint stationary sets of countable
ordinals. -/
theorem existsDisjointStationary :
    ∃ T : ℕ → Set OmegaOne, (∀ k, IsStationary (T k)) ∧ Pairwise (Disjoint on T) := by
  have hinj : ∀ ξ : OmegaOne, ∃ f : Iio ξ → ℕ, Function.Injective f := fun ξ ↦ by
    have : Countable (Iio ξ) := (OmegaOne.countable_Iio ξ).to_subtype
    exact Countable.exists_injective_nat (Iio ξ)
  choose f hf using hinj
  let U : OmegaOne → ℕ → Set OmegaOne := fun α n ↦ {ξ | ∃ h : α < ξ, f ξ ⟨α, h⟩ = n}
  have hstat : ∀ α, ∃ n, IsStationary (U α n) := by
    intro α
    by_contra hnone
    have hex : ∀ n, ∃ C, IsClub C ∧ ¬(C ∩ U α n).Nonempty := fun n ↦ by
      by_contra hcon
      exact hnone ⟨n, fun C hC ↦ by
        by_contra h
        exact hcon ⟨C, hC, h⟩⟩
    choose C hC hCU using hex
    obtain ⟨ξ, hξ, hαξ⟩ := not_bddAbove_iff.1 (isClubIInter hC).2 α
    exact hCU (f ξ ⟨α, hαξ⟩) ⟨ξ, mem_iInter.1 hξ _, hαξ, rfl⟩
  choose g hg using hstat
  obtain ⟨n, hn⟩ : ∃ n, (g ⁻¹' {n}).Infinite := by
    by_contra hcon
    have hfin : ∀ n, (g ⁻¹' {n}).Finite := fun n ↦ by
      by_contra h
      exact hcon ⟨n, h⟩
    have huniv : (univ : Set OmegaOne) = ⋃ n, g ⁻¹' {n} := by
      ext x
      simp
    have : (univ : Set OmegaOne).Countable := huniv ▸ countable_iUnion fun n ↦ (hfin n).countable
    exact not_countable (α := OmegaOne) (countable_univ_iff.1 this)
  let e := hn.natEmbedding
  refine ⟨fun k ↦ U (e k) n, fun k ↦ ?_, fun i j hij ↦ ?_⟩
  · have hk : g (e k) = n := (e k).property
    have := hg (e k)
    rwa [hk] at this
  · refine Set.disjoint_left.2 ?_
    rintro ξ ⟨h1, hf1⟩ ⟨h2, hf2⟩
    have hsub : (⟨e i, h1⟩ : Iio ξ) = ⟨e j, h2⟩ := hf ξ (hf1.trans hf2.symm)
    exact hij (e.injective (Subtype.ext (congrArg Subtype.val hsub :)))

/-- A fixed sequence of pairwise disjoint stationary sets. -/
noncomputable def statT : ℕ → Set OmegaOne :=
  Classical.choose existsDisjointStationary

theorem statTStationary (k : ℕ) : IsStationary (statT k) :=
  (Classical.choose_spec existsDisjointStationary).1 k

theorem statTDisjoint : Pairwise (Disjoint on statT) :=
  (Classical.choose_spec existsDisjointStationary).2

/-- The colour of a countable ordinal: `k + 1` on `statT k`, and `0` off all of them. -/
noncomputable def colour (δ : OmegaOne) : ℕ := by
  classical exact if h : ∃ k, δ ∈ statT k then h.choose + 1 else 0

theorem colourEq {δ : OmegaOne} {k : ℕ} (h : δ ∈ statT k) : colour δ = k + 1 := by
  have hk : ∀ h' : ∃ k, δ ∈ statT k, h'.choose = k := fun h' ↦ by
    by_contra hne
    exact Set.disjoint_left.1 (statTDisjoint hne) h'.choose_spec h
  unfold colour
  split_ifs with h0
  · rw [hk h0]
  · exact absurd ⟨k, h⟩ h0

/-! ### Ladders -/

/-- A ladder at `δ`: a set of ordinals below `δ` with finitely many members below each `β < δ`. -/
def IsLadder (δ : OmegaOne) (L : Set OmegaOne) : Prop :=
  L ⊆ Iio δ ∧ ∀ β < δ, (L ∩ Iic β).Finite

/-- Ladders at different ordinals meet in a finite set. -/
theorem finiteInterOfLadder {δ δ' : OmegaOne} {L L' : Set OmegaOne} (h : IsLadder δ L)
    (h' : IsLadder δ' L') (hne : δ ≠ δ') : (L ∩ L').Finite := by
  rcases lt_or_gt_of_ne hne with hlt | hlt
  · exact (h'.2 δ hlt).subset fun x hx ↦ ⟨hx.2, mem_Iic.2 (le_of_lt (h.1 hx.1))⟩
  · exact (h.2 δ' hlt).subset fun x hx ↦ ⟨hx.1, mem_Iic.2 (le_of_lt (h'.1 hx.2))⟩

/-- The range of a monotone sequence below `δ` that is cofinal in `δ` is a ladder at `δ`. -/
theorem isLadderOfCofinal {u : ℕ → OmegaOne} {δ : OmegaOne} (hu : Monotone u)
    (hlt : ∀ n, u n < δ) (hcof : ∀ β < δ, ∃ n, β < u n) : IsLadder δ (range u) := by
  refine ⟨?_, fun β hβ ↦ ?_⟩
  · rintro _ ⟨n, rfl⟩
    exact hlt n
  · obtain ⟨N, hN⟩ := hcof β hβ
    refine ((finite_Iio N).image u).subset ?_
    rintro _ ⟨⟨i, rfl⟩, hi⟩
    refine ⟨i, ?_, rfl⟩
    by_contra h
    exact absurd (hN.trans_le (hu (not_lt.1 h))) (not_lt.2 hi)

/-- The range of a monotone sequence that is not eventually constant is a ladder at its
supremum. -/
theorem isLadderRange {u : ℕ → OmegaOne} (hu : Monotone u) (hne : ∀ n, ∃ m, u n < u m) :
    IsLadder (⨆ n, u n) (range u) := by
  have hb : BddAbove (range u) := OmegaOne.bddAbove_of_countable (countable_range u)
  refine isLadderOfCofinal hu (fun n ↦ ?_) fun β hβ ↦ (lt_ciSup_iff hb).1 hβ
  obtain ⟨m, hm⟩ := hne n
  exact hm.trans_le (le_ciSup hb m)

/-- An uncountable set of countable ordinals contains a strictly increasing ladder at a point of
any given stationary set. -/
theorem existsLadderIn {A : Set OmegaOne} (hA : ¬A.Countable) {S : Set OmegaOne}
    (hS : IsStationary S) :
    ∃ δ ∈ S, ∃ s : ℕ → OmegaOne, StrictMono s ∧ (∀ n, s n ∈ A) ∧ IsLadder δ (range s) := by
  let C : Set OmegaOne := {δ | ⊥ < δ ∧ ∀ β < δ, ∃ a ∈ A, β < a ∧ a < δ}
  have hunb : ∀ β, ∃ a ∈ A, β < a := by
    intro β
    by_contra h
    push Not at h
    exact hA ((OmegaOne.countable_Iic β).mono fun a ha ↦ h a ha)
  have hC : IsClub C := by
    refine ⟨?_, ?_⟩
    · rw [← isOpen_compl_iff, isOpen_iff_mem_nhds]
      intro δ hδ
      by_cases h0 : ⊥ < δ
      · have : ∃ β < δ, ∀ a ∈ A, β < a → δ ≤ a := by
          by_contra hcon
          push Not at hcon
          exact hδ ⟨h0, hcon⟩
        obtain ⟨β, hβ, hβA⟩ := this
        refine Filter.mem_of_superset
          ((isOpen_Ioi.inter (OmegaOne.isOpen_Iic δ)).mem_nhds ⟨hβ, mem_Iic.2 le_rfl⟩) ?_
        rintro x ⟨hx1, hx2⟩ ⟨-, hxC⟩
        obtain ⟨a, haA, hba, hax⟩ := hxC β hx1
        exact absurd (hax.trans_le hx2) (not_lt.2 (hβA a haA hba))
      · refine Filter.mem_of_superset ((OmegaOne.isOpen_Iic δ).mem_nhds (mem_Iic.2 le_rfl)) ?_
        rintro x hx ⟨hx0, -⟩
        exact h0 (hx0.trans_le hx)
    · rw [not_bddAbove_iff]
      intro α₀
      choose nx hnxA hnx using hunb
      let seq : ℕ → OmegaOne := fun n ↦ Nat.rec (nx α₀) (fun _ prev ↦ nx prev) n
      have hgt : ∀ n, seq n < seq (n + 1) := fun n ↦ hnx (seq n)
      have hmem : ∀ n, seq n ∈ A := fun n ↦ by
        cases n with
        | zero => exact hnxA _
        | succ n => exact hnxA _
      have hmono : StrictMono seq := strictMono_nat_of_lt_succ hgt
      have hbdd : BddAbove (range seq) := OmegaOne.bddAbove_of_countable (countable_range seq)
      have h0 : α₀ < ⨆ n, seq n := (hnx α₀).trans_le (le_ciSup hbdd 0)
      refine ⟨⨆ n, seq n, ⟨bot_le.trans_lt h0, fun β hβ ↦ ?_⟩, h0⟩
      obtain ⟨N, hN⟩ := (lt_ciSup_iff hbdd).1 hβ
      exact ⟨seq N, hmem N, hN, (hgt N).trans_le (le_ciSup hbdd (N + 1))⟩
  obtain ⟨δ, ⟨hδ0, hδA⟩, hδS⟩ := hS C hC
  have hstep : ∀ β, ∃ a, β < δ → a ∈ A ∧ β < a ∧ a < δ := fun β ↦ by
    by_cases h : β < δ
    · obtain ⟨a, h1, h2, h3⟩ := hδA β h
      exact ⟨a, fun _ ↦ ⟨h1, h2, h3⟩⟩
    · exact ⟨β, fun h' ↦ absurd h' h⟩
  choose t ht using hstep
  have hne : (Iio δ).Nonempty := ⟨⊥, hδ0⟩
  let s : ℕ → OmegaOne := fun n ↦
    Nat.rec (t (OmegaOne.enumIio δ 0)) (fun n prev ↦ t (max prev (OmegaOne.enumIio δ (n + 1)))) n
  have hs : ∀ n, s n < δ ∧ s n ∈ A ∧ OmegaOne.enumIio δ n < s n := by
    intro n
    induction n with
    | zero =>
      have := ht _ (OmegaOne.enumIio_lt hne 0)
      exact ⟨this.2.2, this.1, this.2.1⟩
    | succ n ih =>
      have := ht _ (max_lt ih.1 (OmegaOne.enumIio_lt hne (n + 1)))
      exact ⟨this.2.2, this.1, (le_max_right _ _).trans_lt this.2.1⟩
  have hsgt : ∀ n, s n < s (n + 1) := fun n ↦
    (le_max_left _ _).trans_lt (ht _ (max_lt (hs n).1 (OmegaOne.enumIio_lt hne (n + 1)))).2.1
  have hsm : StrictMono s := strictMono_nat_of_lt_succ hsgt
  refine ⟨δ, hδS, s, hsm, fun n ↦ (hs n).2.1, isLadderOfCofinal hsm.monotone (fun n ↦ (hs n).1)
    fun β hβ ↦ ?_⟩
  obtain ⟨j, hj⟩ := OmegaOne.exists_enumIio_eq hβ
  exact ⟨j, hj ▸ (hs j).2.2⟩

/-! ### The space -/

/-- The ultrafilters on `ω₁` making up the space: the principal ones and those containing a
ladder. -/
def carrier : Set (Ultrafilter OmegaOne) :=
  {p | (∃ a, p = pure a) ∨ ∃ δ L, L ∈ p ∧ IsLadder δ L}

/-- The space of principal ultrafilters on `ω₁` and ultrafilters containing a ladder, as a
subspace of the Stone–Čech compactification of the discrete space `ω₁`. -/
abbrev Space : Type := {p : Ultrafilter OmegaOne // p ∈ carrier}

/-- The principal ultrafilter at a countable ordinal, as a point of the space. -/
def point (a : OmegaOne) : Space :=
  ⟨pure a, Or.inl ⟨a, rfl⟩⟩

/-- Every neighbourhood of a point of the space contains the points of a basic set `{q | B ∈ q}`
with `B` in the point. -/
theorem existsBasic {V : Set Space} (hV : IsOpen V) {p : Space} (hp : p ∈ V) :
    ∃ B ∈ p.val, ∀ q : Space, B ∈ q.val → q ∈ V := by
  obtain ⟨W, hW, rfl⟩ := isOpen_induced_iff.1 hV
  obtain ⟨t, ⟨B, rfl⟩, hpt, htW⟩ := ultrafilterBasis_is_basis.exists_subset_of_mem_open hp hW
  exact ⟨B, hpt, fun q hq ↦ htW hq⟩

/-- An ultrafilter finer than the tails of a sequence contains, for every member `B` and every
`M`, a term of index at least `M` lying in `B`. -/
theorem existsHit {u : ℕ → OmegaOne} {B : Set OmegaOne}
    (hB : B ∈ Ultrafilter.of (Filter.map u atTop)) (M : ℕ) : ∃ i, M ≤ i ∧ u i ∈ B := by
  have hM : u '' Ici M ∈ Ultrafilter.of (Filter.map u atTop) :=
    Ultrafilter.of_le _ (image_mem_map (mem_atTop M))
  obtain ⟨_, hxB, i, hi, rfl⟩ := Filter.nonempty_of_mem (Filter.inter_mem hB hM)
  exact ⟨i, hi, hxB⟩

/-- The space is pseudocompact. -/
theorem pseudocompactSpace : PseudocompactSpace Space := by
  refine ⟨fun f ↦ ?_⟩
  suffices h : ∃ K, ∀ x, |f x| ≤ K by
    obtain ⟨K, hK⟩ := h
    refine ⟨⟨K, ?_⟩, ⟨-K, ?_⟩⟩
    · rintro _ ⟨x, rfl⟩
      exact (le_abs_self _).trans (hK x)
    · rintro _ ⟨x, rfl⟩
      exact neg_le_of_abs_le (hK x)
  by_contra hcon
  push Not at hcon
  have hground : ∀ n : ℕ, ∃ a, (n : ℝ) < |f (point a)| := by
    intro n
    obtain ⟨x, hx⟩ := hcon n
    have hopen : IsOpen {y : Space | (n : ℝ) < |f y|} :=
      isOpen_lt continuous_const (continuous_abs.comp f.continuous)
    obtain ⟨B, hB, hBV⟩ := existsBasic hopen hx
    obtain ⟨b, hb⟩ := Ultrafilter.nonempty_of_mem hB
    exact ⟨b, hBV (point b) (Ultrafilter.mem_pure.2 hb)⟩
  choose a ha using hground
  obtain ⟨g, hg⟩ := (wellQuasiOrdered_le (α := OmegaOne)).exists_monotone_subseq a
  obtain ⟨u, hmono, hgi⟩ : ∃ u : ℕ → OmegaOne, Monotone u ∧ ∀ i : ℕ, (i : ℝ) < |f (point (u i))| :=
    ⟨fun i ↦ a (g i), fun m n h ↦ hg m n h,
      fun i ↦ (Nat.cast_le.2 (g.strictMono.id_le i)).trans_lt (ha (g i))⟩
  by_cases hne : ∀ n, ∃ m, u n < u m
  · let p : Ultrafilter OmegaOne := Ultrafilter.of (Filter.map u atTop)
    have hpc : p ∈ carrier := Or.inr ⟨_, range u,
      Filter.mem_of_superset (Ultrafilter.of_le _ (image_mem_map (mem_atTop 0)))
        (image_subset_range _ _), isLadderRange hmono hne⟩
    have hopen : IsOpen {y : Space | |f y| < |f ⟨p, hpc⟩| + 1} :=
      isOpen_lt (continuous_abs.comp f.continuous) continuous_const
    obtain ⟨B, hB, hBV⟩ := existsBasic hopen (show |f ⟨p, hpc⟩| < |f ⟨p, hpc⟩| + 1 by linarith)
    obtain ⟨M, hM⟩ := exists_nat_gt (|f ⟨p, hpc⟩| + 1)
    obtain ⟨i, hi, hiB⟩ := existsHit hB M
    have h1 : |f (point (u i))| < |f ⟨p, hpc⟩| + 1 := hBV (point (u i)) (Ultrafilter.mem_pure.2 hiB)
    have h2 := hgi i
    have h3 : (M : ℝ) ≤ i := Nat.cast_le.2 hi
    linarith
  · push Not at hne
    obtain ⟨n, hn⟩ := hne
    obtain ⟨M, hM⟩ := exists_nat_gt |f (point (u n))|
    have heq : u (max n M) = u n := le_antisymm (hn _) (hmono (le_max_left _ _))
    have h1 := hgi (max n M)
    rw [heq] at h1
    have h2 : (M : ℝ) ≤ (max n M : ℕ) := Nat.cast_le.2 (le_max_right _ _)
    linarith

/-- The `n`-th member of the cover: principal ultrafilters and ultrafilters containing a ladder at
an ordinal of colour at most `n`. -/
def cover (n : ℕ) : Set Space :=
  {p | (∃ a, p.val = pure a) ∨ ∃ δ L, colour δ ≤ n ∧ L ∈ p.val ∧ IsLadder δ L}

theorem isOpenCover (n : ℕ) : IsOpen (cover n) := by
  rw [isOpen_iff_forall_mem_open]
  rintro p (⟨a, ha⟩ | ⟨δ, L, hc, hL, hlad⟩)
  · refine ⟨Subtype.val ⁻¹' {u | {a} ∈ u}, fun q hq ↦ ?_,
      (ultrafilter_isOpen_basic _).preimage continuous_subtypeVal, ?_⟩
    · obtain ⟨x, hx, hqx⟩ := Ultrafilter.eq_pure_of_finite_mem (finite_singleton a) hq
      rw [mem_singleton_iff] at hx
      subst hx
      exact Or.inl ⟨_, hqx⟩
    · change {a} ∈ p.val
      rw [ha]
      exact Ultrafilter.mem_pure.2 rfl
  · exact ⟨Subtype.val ⁻¹' {u | L ∈ u}, fun q hq ↦ Or.inr ⟨δ, L, hc, hq, hlad⟩,
      (ultrafilter_isOpen_basic _).preimage continuous_subtypeVal, hL⟩

theorem sUnionCover : ⋃₀ range cover = univ := by
  refine eq_univ_of_forall fun p ↦ ?_
  rcases p.property with ⟨a, ha⟩ | ⟨δ, L, hL, hlad⟩
  · exact mem_sUnion.2 ⟨cover 0, ⟨0, rfl⟩, Or.inl ⟨a, ha⟩⟩
  · exact mem_sUnion.2 ⟨cover (colour δ), ⟨_, rfl⟩, Or.inr ⟨δ, L, le_rfl, hL, hlad⟩⟩

/-- The space is not countably metacompact. -/
theorem notCountablyMetacompactSpace : ¬CountablyMetacompactSpace Space := by
  intro h
  obtain ⟨V, hVo, hVcov, hVfin, hVref⟩ := h.pointFinite_refinement (range cover)
    (countable_range _) (by rintro _ ⟨n, rfl⟩; exact isOpenCover n) sUnionCover
  have hidx : ∀ v : V, ∃ n, (v : Set Space) ⊆ cover n := fun v ↦ by
    obtain ⟨_, ⟨n, rfl⟩, hv⟩ := hVref v v.property
    exact ⟨n, hv⟩
  choose idx hidx using hidx
  have hbound : ∀ a : OmegaOne, ∃ b, ∀ v : V, point a ∈ (v : Set Space) → idx v ≤ b := by
    intro a
    obtain ⟨b, hb⟩ := ((hVfin (point a)).image idx).bddAbove
    exact ⟨b, fun v hv ↦ hb ⟨v, hv, rfl⟩⟩
  choose bound hbound using hbound
  obtain ⟨k, hk⟩ : ∃ k, ¬(bound ⁻¹' {k}).Countable := by
    by_contra hcon
    have hc : ∀ k, (bound ⁻¹' {k}).Countable := fun k ↦ by
      by_contra h
      exact hcon ⟨k, h⟩
    have huniv : (univ : Set OmegaOne) = ⋃ k, bound ⁻¹' {k} := by
      ext x
      simp
    have : (univ : Set OmegaOne).Countable := huniv ▸ countable_iUnion hc
    exact not_countable (α := OmegaOne) (countable_univ_iff.1 this)
  obtain ⟨δ, hδT, s, hs, hsA, hlad⟩ := existsLadderIn hk (statTStationary k)
  let p : Ultrafilter OmegaOne := Ultrafilter.of (Filter.map s atTop)
  have hrange : range s ∈ p :=
    Filter.mem_of_superset (Ultrafilter.of_le _ (image_mem_map (mem_atTop 0)))
      (image_subset_range _ _)
  have hpc : p ∈ carrier := Or.inr ⟨δ, range s, hrange, hlad⟩
  have hout : ∀ m, (⟨p, hpc⟩ : Space) ∈ cover m → k + 1 ≤ m := by
    rintro m (⟨a, ha⟩ | ⟨δ', L, hc, hL, hlad'⟩)
    · exfalso
      have hpa : p = pure a := ha
      have hmem : ({a} : Set OmegaOne) ∈ p := by
        rw [hpa]
        exact Ultrafilter.mem_pure.2 rfl
      obtain ⟨i, -, hi⟩ := existsHit hmem 0
      obtain ⟨j, hj, hj'⟩ := existsHit hmem (i + 1)
      have := hs.injective ((mem_singleton_iff.1 hi).trans (mem_singleton_iff.1 hj').symm)
      omega
    · by_contra hlt
      have hcol : colour δ = k + 1 := colourEq hδT
      have hne : δ ≠ δ' := fun heq ↦ by
        rw [heq] at hcol
        omega
      have hfin := finiteInterOfLadder hlad hlad' hne
      have hF : range s ∩ L ∈ p := Filter.inter_mem hrange hL
      obtain ⟨M, hM⟩ := (hfin.preimage hs.injective.injOn).bddAbove
      obtain ⟨i, hi, hiF⟩ := existsHit hF (M + 1)
      have := hM hiF
      omega
  obtain ⟨v, hvV, hpv⟩ := mem_sUnion.1 (hVcov.symm ▸ mem_univ (⟨p, hpc⟩ : Space))
  have hk1 : k + 1 ≤ idx ⟨v, hvV⟩ := hout _ (hidx ⟨v, hvV⟩ hpv)
  obtain ⟨B, hB, hBv⟩ := existsBasic (hVo v hvV) hpv
  obtain ⟨i, -, hiB⟩ := existsHit hB 0
  have h1 := hbound (s i) ⟨v, hvV⟩ (hBv (point (s i)) (Ultrafilter.mem_pure.2 hiB))
  have h2 : bound (s i) = k := hsA i
  omega

end TopologyByExample.StationaryPsi

end

end _Consolidated_002

-- Source: TopologyByExample.Theorems.SubmetrizableCccCard
section _Consolidated_003

/-!
# Cardinality bound for ccc submetrizable spaces

Every submetrizable topological space satisfying the countable chain condition has cardinality at
most `𝔠` (and hence at most `2 ^ 𝔠`): any coarser metrizable topology inherits the countable chain
condition, is Hausdorff and first-countable, and therefore has cardinality at most `𝔠` by the
Hajnal–Juhász inequality (`cardinal_le_continuum_of_ccc_firstCountable`).

This file was written by Antigravity (Google's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public section

open Set Cardinal TopologicalSpace

namespace TopologyByExample

/-- Every submetrizable space satisfying the countable chain condition has cardinality at most
`𝔠`. -/
theorem cardinal_le_continuum_of_ccc_submetrizable {X : Type*} [τ : TopologicalSpace X]
    [hSub : SubmetrizableSpace X]
    (hccc : ∀ S : Set (Set X), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id →
      S.Countable) : #X ≤ 𝔠 := by
  obtain ⟨t, hle, hMet⟩ := hSub.exists_metrizable_le
  let _ : TopologicalSpace X := t
  have _ : MetrizableSpace X := hMet
  let _ : MetricSpace X := TopologicalSpace.metrizableSpaceMetric X
  have hccc_t : ∀ S : Set (Set X), (∀ s ∈ S, @IsOpen X t s ∧ s.Nonempty) → S.PairwiseDisjoint id →
      S.Countable := fun S hS hpd ↦ hccc S (fun s hs ↦ ⟨hle s (hS s hs).1, (hS s hs).2⟩) hpd
  exact @HarvestedImplications.cardinal_le_continuum_of_ccc_firstCountable X t
    inferInstance inferInstance hccc_t

/-- Every submetrizable space satisfying the countable chain condition has cardinality at most
`2 ^ 𝔠`. -/
theorem cardinal_le_two_pow_continuum_of_ccc_submetrizable {X : Type*} [TopologicalSpace X]
    [SubmetrizableSpace X]
    (hccc : ∀ S : Set (Set X), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id →
      S.Countable) : #X ≤ 2 ^ 𝔠 :=
  (cardinal_le_continuum_of_ccc_submetrizable hccc).trans (Cardinal.cantor 𝔠).le

end TopologyByExample

end

end _Consolidated_003

-- Source: TopologyByExample.Theorems.TailCleanupMainClosures
section _Consolidated_004

/-!
# Main-property closures for small-tail base spaces

This file proves remaining main-property facts for standalone base spaces with small
unknown tails.

This file was written by Gemini (Google's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public section

open Set Filter Topology TopologicalSpace Function
open scoped unitInterval

namespace TopologyByExample.TailCleanupMainClosures

/-! ### Reusable helper lemmas -/

/-- `CountablyTightSpace` is hereditary under inducing maps. -/
theorem not_countablyTightSpace_of_isInducing {X Y : Type*} [TopologicalSpace X]
    [TopologicalSpace Y] {f : X → Y} (hf : IsInducing f) (h : ¬CountablyTightSpace X) :
    ¬CountablyTightSpace Y := by
  intro hct
  apply h
  refine ⟨fun A x hx ↦ ?_⟩
  have hfx : f x ∈ closure (f '' A) := by
    rw [hf.closure_eq_preimage_closure_image] at hx
    exact hx
  obtain ⟨C', hC'sub, hC'cnt, hfxC'⟩ := hct.out (f '' A) (f x) hfx
  classical
  have hmem : ∀ y : C', ∃ a ∈ A, f a = y.val := fun y ↦ hC'sub y.property
  choose g hgA hgf using hmem
  let C : Set X := range g
  refine ⟨C, ?_, ?_, ?_⟩
  · rintro _ ⟨y, rfl⟩; exact hgA y
  · have : Countable C' := hC'cnt.to_subtype
    exact countable_range g
  · rw [hf.closure_eq_preimage_closure_image]
    have himg : f '' C = C' := by
      ext z
      constructor
      · rintro ⟨_, ⟨y, rfl⟩, rfl⟩; rw [hgf y]; exact y.property
      · intro hz; exact ⟨g ⟨z, hz⟩, mem_range_self _, hgf ⟨z, hz⟩⟩
    rwa [himg]

/-- An uncountable family of pairwise disjoint non-subsingleton preconnected subsets
obstructs `HasCountableDispersionSet`. -/
theorem not_hasCountableDispersionSet_of_disjoint_preconnected
    {X ι : Type*} [TopologicalSpace X] [Uncountable ι]
    (S : ι → Set X)
    (hdisj : Pairwise (fun i j ↦ Disjoint (S i) (S j)))
    (hconn : ∀ i, IsPreconnected (S i))
    (hnontriv : ∀ i, ¬(S i).Subsingleton) :
    ¬HasCountableDispersionSet X := by
  rintro ⟨D, hDcnt, hDtd⟩
  have hmeet : ∃ i : ι, Disjoint (S i) D := by
    by_contra! hall
    have hmem : ∀ i : ι, ∃ x, x ∈ S i ∧ x ∈ D := fun i ↦ Set.not_disjoint_iff.mp (hall i)
    choose f hfS hfD using hmem
    have hinj : Injective f := by
      intro i j hij
      by_contra hne
      exact Set.disjoint_left.mp (hdisj hne) (hfS i) (hij ▸ hfS j)
    have hcntI : Countable ι :=
      have : Countable D := hDcnt.to_subtype
      Function.Injective.countable (f := fun i ↦ (⟨f i, hfD i⟩ : D))
        (fun i j h ↦ hinj (congrArg Subtype.val h))
    exact not_countable_iff.mpr inferInstance hcntI
  obtain ⟨i, hi⟩ := hmeet
  exact hnontriv i (hDtd (S i) (Set.subset_compl_iff_disjoint_right.mpr hi) (hconn i))

/-- A non-subsingleton subset in which every two nonempty relatively open sets meet
is preconnected. -/
theorem isPreconnected_of_inter_open {X : Type*} [TopologicalSpace X] {s : Set X}
    (h : ∀ U V : Set X, IsOpen U → IsOpen V → (s ∩ U).Nonempty → (s ∩ V).Nonempty →
      (s ∩ (U ∩ V)).Nonempty) : IsPreconnected s :=
  fun U V hU hV _ hsu hsv ↦ h U V hU hV hsu hsv

/-! ### Batch 1: Khalimsky line, continuum powers, CW-star/bouquet, RealDirectSum, TwoLimitLattice,
CofiniteLeftRayOmegaOne, CofiniteLeftRayRat, ConvergentRows, RationalAffinePlaneCoLineSpace -/

/-- Every compact subset of the Khalimsky line is finite. -/
theorem khalimskyLine_anticompactSpace : AnticompactSpace KhalimskyLine where
  finite_of_isCompact s hs := by
    have hfin : ∀ a : KhalimskyLine, (Ici a).Finite := fun a ↦ by
      have hsub : Ici a ⊆ ({⟨a.toInt⟩, ⟨a.toInt + 1⟩, ⟨a.toInt - 1⟩} : Set KhalimskyLine) := by
        intro b hb
        rw [KhalimskyLine.mem_Ici] at hb
        rcases hb with h | ⟨_, h | h⟩
        · exact Or.inl (KhalimskyLine.ext h.symm)
        · exact Or.inr (Or.inl (KhalimskyLine.ext h))
        · exact Or.inr (Or.inr (KhalimskyLine.ext h))
      exact ((finite_singleton _).insert _ |>.insert _).subset hsub
    obtain ⟨t, ht⟩ := hs.elim_finite_subcover (fun a : KhalimskyLine ↦ Ici a)
      KhalimskyLine.isOpen_Ici (fun a _ ↦ mem_iUnion.mpr ⟨a, Set.mem_Ici.mpr le_rfl⟩)
    exact (t.finite_toSet.biUnion fun a _ ↦ hfin a).subset ht

/-- `NaturalsContinuumPower` (`unitInterval → ℕ`) is not countably tight. -/
theorem naturalsContinuumPower_not_countablyTightSpace :
    ¬CountablyTightSpace NaturalsContinuumPower := by
  intro hct
  let z : NaturalsContinuumPower := fun _ ↦ 0
  let A : Set NaturalsContinuumPower := {f | {r : unitInterval | f r = 0}.Finite}
  have hzcl : z ∈ closure A := by
    rw [mem_closure_iff]
    intro U hUo hzU
    obtain ⟨J, V, hV, hsub⟩ := isOpen_pi_iff.mp hUo z hzU
    classical
    let f : NaturalsContinuumPower := fun r ↦ if r ∈ J then 0 else 1
    refine ⟨f, hsub fun r hr ↦ ?_, ?_⟩
    · have hr' : r ∈ J := hr
      have : f r = z r := by simp [f, z, hr']
      simpa [this] using (hV r hr).2
    · change {r : unitInterval | f r = 0}.Finite
      have heq : {r : unitInterval | f r = 0} = (J : Set unitInterval) := by ext r; simp [f]
      rw [heq]
      exact J.finite_toSet
  obtain ⟨C, hCA, hCcnt, hzC⟩ := hct.out A z hzcl
  have hunion : (⋃ f ∈ C, {r : unitInterval | f r = 0}).Countable :=
    hCcnt.biUnion fun f hf ↦ (hCA hf).countable
  have hnotuniv : (⋃ f ∈ C, {r : unitInterval | f r = 0}) ≠ univ := by
    intro heq
    have hcnt : Countable unitInterval :=
      countable_univ_iff.mp (heq ▸ hunion)
    have hcard : Cardinal.mk unitInterval ≤ Cardinal.aleph0 := Cardinal.mk_le_aleph0
    rw [Cardinal.mk_unitInterval] at hcard
    exact (Cardinal.aleph0_lt_continuum).not_ge hcard
  obtain ⟨r₀, hr₀⟩ : ∃ r₀ : unitInterval, r₀ ∉ ⋃ f ∈ C, {r : unitInterval | f r = 0} := by
    by_contra! hall
    exact hnotuniv (eq_univ_of_forall hall)
  let U : Set NaturalsContinuumPower := (fun f : NaturalsContinuumPower ↦ f r₀) ⁻¹' {0}
  have hUo : IsOpen U := (isOpen_discrete ({0} : Set ℕ)).preimage (continuous_apply r₀)
  obtain ⟨f, hfU, hfC⟩ := mem_closure_iff.mp hzC U hUo rfl
  exact hr₀ (mem_iUnion₂.mpr ⟨f, hfC, hfU⟩)

/-- `RealsContinuumPower` is not countably tight. -/
theorem realsContinuumPower_not_countablyTightSpace :
    ¬CountablyTightSpace RealsContinuumPower :=
  not_countablyTightSpace_of_isInducing RealsContinuumPower.isClosedEmbedding_naturals.isInducing
    naturalsContinuumPower_not_countablyTightSpace

/-- `NaturalsSupercontinuumPower` is not countably tight. -/
theorem naturalsSupercontinuumPower_not_countablyTightSpace :
    ¬CountablyTightSpace NaturalsSupercontinuumPower := by
  obtain ⟨s, hs⟩ := NaturalsSupercontinuumPower.exists_isClosedEmbedding
  exact not_countablyTightSpace_of_isInducing hs.isInducing
    naturalsContinuumPower_not_countablyTightSpace

/-- `UncountableStar` has no countable dispersion set: its uncountably many punctured spokes
are pairwise disjoint nondegenerate connected sets. -/
theorem uncountableStar_not_hasCountableDispersionSet :
    ¬HasCountableDispersionSet UncountableStar := by
  have : Uncountable OmegaOne := by
    rw [← Cardinal.aleph0_lt_mk_iff]
    change Cardinal.aleph0 < Cardinal.mk ((Ordinal.omega 1 : Ordinal.{0}).ToType)
    rw [Cardinal.mk_toType, Ordinal.card_omega]
    exact Cardinal.aleph0_lt_aleph_one
  refine not_hasCountableDispersionSet_of_disjoint_preconnected
    (fun α : OmegaOne ↦ CWStar.spoke α '' {t : I | (0 : ℝ) < t.val}) ?_ ?_ ?_
  · intro α β hne
    rw [Set.disjoint_left]
    rintro _ ⟨t₁, ht₁, rfl⟩ ⟨t₂, ht₂, heq⟩
    rw [CWStar.spoke_of_pos α ht₁, CWStar.spoke_of_pos β ht₂] at heq
    exact hne (CWStar.pt.inj heq).1.symm
  · intro α
    have hconn : IsPreconnected ({t : I | (0 : ℝ) < t.val}) := by
      have heq : ({t : I | (0 : ℝ) < t.val}) =
          ((↑) : I → ℝ) ⁻¹' Ioc (0 : ℝ) 1 := by
        ext t; simp [t.property.2]
      have hconv : Convex ℝ (Ioc (0 : ℝ) 1) := convex_Ioc 0 1
      have hpre : IsPreconnected (Ioc (0 : ℝ) 1) := hconv.isPreconnected
      have hsub : IsPreconnected ((Subtype.val : I → ℝ) '' {t : I | (0 : ℝ) < t.val}) := by
        convert hpre using 1
        ext r
        constructor
        · rintro ⟨t, ht, rfl⟩; exact ⟨ht, t.property.2⟩
        · rintro ⟨h0, h1⟩; exact ⟨⟨r, h0.le, h1⟩, h0, rfl⟩
      exact (Topology.IsEmbedding.subtypeVal.isPreconnected_image).mp hsub
    exact hconn.image _ (CWStar.continuous_spoke α).continuousOn
  · intro α hsub
    let half : I := ⟨1 / 2, by norm_num, by norm_num⟩
    have h1 : CWStar.spoke α half ∈ CWStar.spoke α '' {t : I | (0 : ℝ) < t.val} :=
      ⟨half, show (0 : ℝ) < (1 / 2 : ℝ) by norm_num, rfl⟩
    have h2 : CWStar.spoke α 1 ∈ CWStar.spoke α '' {t : I | (0 : ℝ) < t.val} :=
      ⟨1, show (0 : ℝ) < (1 : ℝ) by norm_num, rfl⟩
    have heq := CWStar.spoke_injective α (hsub h1 h2)
    have hval : (1 / 2 : ℝ) = 1 := congrArg Subtype.val heq
    norm_num at hval

/-- `UncountableBouquet` has no countable dispersion set: its uncountably many punctured petals
are pairwise disjoint nondegenerate connected sets. -/
theorem uncountableBouquet_not_hasCountableDispersionSet :
    ¬HasCountableDispersionSet UncountableBouquet := by
  have : Uncountable OmegaOne := by
    rw [← Cardinal.aleph0_lt_mk_iff]
    change Cardinal.aleph0 < Cardinal.mk ((Ordinal.omega 1 : Ordinal.{0}).ToType)
    rw [Cardinal.mk_toType, Ordinal.card_omega]
    exact Cardinal.aleph0_lt_aleph_one
  refine not_hasCountableDispersionSet_of_disjoint_preconnected
    (fun α : OmegaOne ↦ Bouquet.petal α '' {t : I | (0 : ℝ) < t.val ∧ t.val < 1}) ?_ ?_ ?_
  · intro α β hne
    rw [Set.disjoint_left]
    rintro _ ⟨t₁, ht₁, rfl⟩ ⟨t₂, ht₂, heq⟩
    rw [Bouquet.petal_of_mem_Ioo α ht₁.1 ht₁.2, Bouquet.petal_of_mem_Ioo β ht₂.1 ht₂.2] at heq
    exact hne (Bouquet.pt.inj heq).1.symm
  · intro α
    have hconn : IsPreconnected ({t : I | (0 : ℝ) < t.val ∧ t.val < 1}) := by
      have hpre : IsPreconnected (Ioo (0 : ℝ) 1) := (convex_Ioo 0 1).isPreconnected
      have hsub : IsPreconnected
          ((Subtype.val : I → ℝ) '' {t : I | (0 : ℝ) < t.val ∧ t.val < 1}) := by
        convert hpre using 1
        ext r
        constructor
        · rintro ⟨t, ht, rfl⟩; exact ht
        · rintro ⟨h0, h1⟩; exact ⟨⟨r, h0.le, h1.le⟩, ⟨h0, h1⟩, rfl⟩
      exact (Topology.IsEmbedding.subtypeVal.isPreconnected_image).mp hsub
    have hcont : Continuous (Bouquet.petal α) := by
      rw [continuous_def]
      intro U hU
      exact (Bouquet.isOpen_iff U).mp hU α
    exact hconn.image _ hcont.continuousOn
  · intro α hsub
    let p1 : I := ⟨1 / 3, by norm_num, by norm_num⟩
    let p2 : I := ⟨2 / 3, by norm_num, by norm_num⟩
    have h1 : Bouquet.petal α p1 ∈ Bouquet.petal α '' {t : I | (0 : ℝ) < t.val ∧ t.val < 1} :=
      ⟨p1, ⟨by norm_num [p1], by norm_num [p1]⟩, rfl⟩
    have h2 : Bouquet.petal α p2 ∈ Bouquet.petal α '' {t : I | (0 : ℝ) < t.val ∧ t.val < 1} :=
      ⟨p2, ⟨by norm_num [p2], by norm_num [p2]⟩, rfl⟩
    have heq := hsub h1 h2
    rw [Bouquet.petal_of_mem_Ioo α (by norm_num [p1]) (by norm_num [p1]),
      Bouquet.petal_of_mem_Ioo α (by norm_num [p2]) (by norm_num [p2])] at heq
    have hval : (1 / 3 : ℝ) = 2 / 3 := congrArg Subtype.val (Bouquet.pt.inj heq).2
    norm_num at hval

/-- `RealDirectSum` is not Fréchet–Urysohn. -/
theorem realDirectSum_not_frechetUrysohnSpace : ¬FrechetUrysohnSpace RealDirectSum := by
  intro hfu
  let pt (m n : ℕ) : RealDirectSum :=
    RealDirectSum.single 0 (1 / ((m : ℝ) + 1)) +
      RealDirectSum.single (m + 1) (1 / ((n : ℝ) + 1))
  let A : Set RealDirectSum := {x | ∃ m n : ℕ, x = pt m n}
  have h0cl : (0 : RealDirectSum) ∈ closure A := by
    rw [mem_closure_iff]
    intro U hUo h0U
    obtain ⟨ε, hεpos, hbox⟩ := RealDirectSum.exists_openBox_subset hUo h0U
    obtain ⟨m, hm⟩ := exists_nat_one_div_lt (hεpos 0)
    obtain ⟨n, hn⟩ := exists_nat_one_div_lt (hεpos (m + 1))
    refine ⟨pt m n, hbox ?_, ⟨m, n, rfl⟩⟩
    intro k
    simp only [RealDirectSum.zero_apply, sub_zero, pt, RealDirectSum.add_apply,
      RealDirectSum.single_apply]
    by_cases hk0 : k = 0
    · subst hk0
      simp only [↓reduceIte, Nat.add_eq_zero_iff, one_ne_zero, and_false, add_zero]
      rw [abs_of_pos (by positivity)]
      exact hm
    · by_cases hkm : k = m + 1
      · subst hkm
        have h0m : (0 : ℕ) ≠ m + 1 := Nat.zero_ne_add_one m
        simp only [h0m, ↓reduceIte, zero_add]
        rw [abs_of_pos (by positivity)]
        exact hn
      · have h0k : 0 ≠ k := Ne.symm hk0
        have hmk : m + 1 ≠ k := Ne.symm hkm
        simp only [h0k, hmk, ↓reduceIte, add_zero, abs_zero]
        exact hεpos k
  obtain ⟨u, huA, hutend⟩ := hfu.closure_subset_seqClosure A h0cl
  choose m n humn using huA
  have hm_unbdd : ∀ M : ℕ, ∃ k : ℕ, M < m k := by
    intro M
    by_contra! hbdd
    have h0tend : Tendsto (fun k ↦ u k 0) atTop (𝓝 ((0 : RealDirectSum) 0)) :=
      (RealDirectSum.continuous_eval 0).tendsto 0 |>.comp hutend
    rw [RealDirectSum.zero_apply] at h0tend
    have hpos : (0 : ℝ) < 1 / ((M : ℝ) + 1) := by positivity
    obtain ⟨K, hK⟩ := (Metric.tendsto_atTop.mp h0tend) (1 / ((M : ℝ) + 1)) hpos
    have hlt := hK K le_rfl
    rw [Real.dist_eq, sub_zero, humn K] at hlt
    have hu0 : pt (m K) (n K) 0 = 1 / ((m K : ℝ) + 1) := by
      simp [pt]
    rw [hu0, abs_of_pos (by positivity)] at hlt
    have hge : 1 / ((M : ℝ) + 1) ≤ 1 / ((m K : ℝ) + 1) :=
      one_div_le_one_div_of_le (by positivity) (by exact_mod_cast Nat.add_le_add_right (hbdd K) 1)
    linarith
  have hm_unbdd_tail : ∀ K M : ℕ, ∃ k : ℕ, K < k ∧ M < m k := by
    intro K M
    let M' := max M ((Finset.range (K + 1)).sup m)
    obtain ⟨k, hk⟩ := hm_unbdd M'
    refine ⟨k, ?_, lt_of_le_of_lt (le_max_left _ _) hk⟩
    by_contra! hle
    have hmem : k ∈ Finset.range (K + 1) := Finset.mem_range.mpr (Nat.lt_succ_of_le hle)
    have hle' : m k ≤ (Finset.range (K + 1)).sup m := Finset.le_sup (f := m) hmem
    have : m k ≤ M' := le_trans hle' (le_max_right _ _)
    omega
  -- Build a strictly increasing subsequence of indices k with strictly increasing m(k)
  let step : ℕ → ℕ := fun i ↦
    Nat.rec (Classical.choose (hm_unbdd_tail 0 0))
      (fun _ prev ↦ Classical.choose (hm_unbdd_tail prev (m prev))) i
  have hstep_gt : ∀ i, step i < step (i + 1) ∧ m (step i) < m (step (i + 1)) := fun i ↦
    Classical.choose_spec (hm_unbdd_tail (step i) (m (step i)))
  have hstep_strict : StrictMono step := strictMono_nat_of_lt_succ fun i ↦ (hstep_gt i).1
  have hm_strict : StrictMono (fun i ↦ m (step i)) :=
    strictMono_nat_of_lt_succ fun i ↦ (hstep_gt i).2
  classical
  let ε : ℕ → ℝ := fun j ↦
    if h : ∃ i, m (step i) + 1 = j then 1 / (2 * ((n (step (Classical.choose h)) : ℝ) + 1)) else 1
  have hεpos : ∀ j, 0 < ε j := fun j ↦ by
    dsimp only [ε]
    split_ifs <;> positivity
  have hbox_nhds : RealDirectSum.openBox 0 ε ∈ 𝓝 (0 : RealDirectSum) :=
    (RealDirectSum.isOpen_openBox 0 ε).mem_nhds (RealDirectSum.mem_openBox_self 0 hεpos)
  obtain ⟨K, hK⟩ := Filter.eventually_atTop.mp (hutend hbox_nhds)
  have hstepK : K ≤ step K := hstep_strict.id_le K
  have hin := hK (step K) hstepK (m (step K) + 1)
  rw [RealDirectSum.zero_apply, sub_zero, humn (step K)] at hin
  have hval : pt (m (step K)) (n (step K)) (m (step K) + 1) = 1 / ((n (step K) : ℝ) + 1) := by
    simp [pt]
  rw [hval, abs_of_pos (by positivity)] at hin
  have hex : ∃ i, m (step i) + 1 = m (step K) + 1 := ⟨K, rfl⟩
  have hchoose : Classical.choose hex = K :=
    hm_strict.injective (Nat.add_right_cancel (Classical.choose_spec hex))
  have hεval : ε (m (step K) + 1) = 1 / (2 * ((n (step K) : ℝ) + 1)) := by
    simp only [ε, dite_eq_left hex, hchoose]
  rw [hεval] at hin
  have hpos : (0 : ℝ) < (n (step K) : ℝ) + 1 := by positivity
  have : 1 / ((n (step K) : ℝ) + 1) < 1 / (2 * ((n (step K) : ℝ) + 1)) := hin
  have h1 : 2 * ((n (step K) : ℝ) + 1) < (n (step K) : ℝ) + 1 := by
    rwa [div_lt_div_iff₀ hpos (by positivity), one_mul, one_mul] at this
  linarith

/-- `TwoLimitLattice` is not locally compact: no compact neighbourhood of `lim false`
avoids `lim true`. -/
theorem twoLimitLattice_not_locallyCompactSpace : ¬LocallyCompactSpace TwoLimitLattice := by
  intro hlc
  have hUopen : IsOpen ({TwoLimitLattice.lim true}ᶜ : Set TwoLimitLattice) :=
    isClosed_singleton.isOpen_compl
  have hmemU : TwoLimitLattice.lim false ∈ ({TwoLimitLattice.lim true}ᶜ : Set TwoLimitLattice) := by
    simp
  obtain ⟨K, hKnhds, hKU, hKcomp⟩ :=
    hlc.local_compact_nhds (TwoLimitLattice.lim false) _ (hUopen.mem_nhds hmemU)
  obtain ⟨N, _, hNK⟩ := (TwoLimitLattice.hasBasis_nhds_lim false).mem_iff.mp hKnhds
  -- Open cover of K: `limNhd false (N + 1)` together with isolated singletons `{pt m n}`
  let Ucov : Option (ℕ × ℕ) → Set TwoLimitLattice
    | none => TwoLimitLattice.limNhd false (N + 1)
    | some (m, n) => {TwoLimitLattice.pt m n}
  have hUcov_open : ∀ i, IsOpen (Ucov i) := by
    rintro (_ | ⟨m, n⟩)
    · exact TwoLimitLattice.isOpen_limNhd false (N + 1)
    · exact TwoLimitLattice.isOpen_singleton_pt m n
  have hcov : K ⊆ ⋃ i, Ucov i := by
    intro x hx
    cases x with
    | pt m n => exact mem_iUnion.mpr ⟨some (m, n), rfl⟩
    | lim b =>
      cases b with
      | false =>
        exact mem_iUnion.mpr ⟨none, by simp [Ucov, TwoLimitLattice.limNhd]⟩
      | true => exact (hKU hx rfl).elim
  obtain ⟨F, hFcov⟩ := hKcomp.elim_finite_subcover Ucov hUcov_open hcov
  -- Pick `n` larger than all second coordinates appearing in `F`
  let n₀ : ℕ := (F.biUnion fun i ↦ match i with | none => ∅ | some (_, n) => {n}).sup id + 1
  have hptK : TwoLimitLattice.pt N n₀ ∈ K :=
    hNK (by simp [TwoLimitLattice.limNhd, TwoLimitLattice.coord])
  obtain ⟨i, hiF, hiMem⟩ := mem_iUnion₂.mp (hFcov hptK)
  cases i with
  | none =>
    simp [Ucov, TwoLimitLattice.limNhd, TwoLimitLattice.coord] at hiMem
  | some p =>
    rcases p with ⟨m, n⟩
    simp only [Ucov, mem_singleton_iff, TwoLimitLattice.pt.injEq] at hiMem
    have hn_le : n ≤ (F.biUnion fun i ↦ match i with | none => ∅ | some (_, n) => {n}).sup id :=
      Finset.le_sup (f := id)
        (Finset.mem_biUnion.mpr ⟨some (m, n), hiF, Finset.mem_singleton_self n⟩)
    omega

/-- `CofiniteLeftRayOmegaOne` is locally compact: every basic open neighbourhood `Iic x \ F`
is compact. -/
theorem cofiniteLeftRayOmegaOne_locallyCompactSpace :
    LocallyCompactSpace CofiniteLeftRayOmegaOne where
  local_compact_nhds x U hU := by
    obtain ⟨F, hFfin, hxF, hFU⟩ := CofiniteLeftRayOmegaOne.mem_nhds_iff.mp hU
    refine ⟨Iic x \ F,
      CofiniteLeftRayOmegaOne.mem_nhds_iff.mpr ⟨F, hFfin, hxF, subset_rfl⟩, hFU, ?_⟩
    refine isCompact_of_finite_subcover fun {ι} V hVo hcov ↦ ?_
    have hxmem : x ∈ Iic x \ F := ⟨Set.mem_Iic.mpr le_rfl, hxF⟩
    obtain ⟨i₀, hi₀⟩ := mem_iUnion.mp (hcov hxmem)
    obtain ⟨F', hF'fin, _, hsub⟩ :=
      CofiniteLeftRayOmegaOne.mem_nhds_iff.mp ((hVo i₀).mem_nhds hi₀)
    have hdiff_fin : ((Iic x \ F) \ V i₀).Finite :=
      hF'fin.subset fun y hy ↦ by
        by_contra hyF'
        exact hy.2 (hsub ⟨hy.1.1, hyF'⟩)
    classical
    have hpick : ∀ y : ↥((Iic x \ F) \ V i₀), ∃ i : ι, y.val ∈ V i :=
      fun y ↦ mem_iUnion.mp (hcov y.property.1)
    choose g hg using hpick
    let _ : Fintype ↥((Iic x \ F) \ V i₀) := hdiff_fin.fintype
    let t : Finset ι := insert i₀ (Finset.univ.image g)
    refine ⟨t, fun y hy ↦ ?_⟩
    by_cases hy0 : y ∈ V i₀
    · exact mem_iUnion₂.mpr ⟨i₀, Finset.mem_insert_self _ _, hy0⟩
    · refine mem_iUnion₂.mpr ⟨g ⟨y, hy, hy0⟩, Finset.mem_insert_of_mem ?_, hg ⟨y, hy, hy0⟩⟩
      exact Finset.mem_image_of_mem g (Finset.mem_univ _)

/-- `CofiniteLeftRayRat` is not biconnected: `(-∞, 0)` and `[0, ∞)` partition it into two
nondegenerate preconnected sets. -/
theorem cofiniteLeftRayRat_not_biconnectedSpace : ¬BiconnectedSpace CofiniteLeftRayRat := by
  intro hb
  let s : Set CofiniteLeftRayRat := Iio (0 : ℚ)
  let t : Set CofiniteLeftRayRat := Ici (0 : ℚ)
  have hs : IsPreconnected s := isPreconnected_of_inter_open fun U V hU hV ⟨x, hxs, hxU⟩
      ⟨y, hys, hyV⟩ ↦ by
    obtain ⟨a, ha, hFa⟩ := CofiniteLeftRayRat.isOpen_iff.mp hU x hxU
    obtain ⟨b, hb', hFb⟩ := CofiniteLeftRayRat.isOpen_iff.mp hV y hyV
    let m : ℚ := min (min a b) 0
    have hinf : (Iio m : Set ℚ).Infinite := Set.Iio_infinite m
    obtain ⟨z, hzI, hzF⟩ := (hinf.sdiff (hFa.union hFb)).nonempty
    have hzm : z < m := hzI
    have hza : z < a := lt_of_lt_of_le hzm (le_trans (min_le_left _ _) (min_le_left _ _))
    have hzb : z < b := lt_of_lt_of_le hzm (le_trans (min_le_left _ _) (min_le_right _ _))
    have hz0 : z < 0 := lt_of_lt_of_le hzm (min_le_right _ _)
    refine ⟨z, hz0, ?_, ?_⟩
    · by_contra h; exact hzF (Or.inl ⟨hza, h⟩)
    · by_contra h; exact hzF (Or.inr ⟨hzb, h⟩)
  have ht : IsPreconnected t := isPreconnected_of_inter_open fun U V hU hV ⟨x, hxt, hxU⟩
      ⟨y, hyt, hyV⟩ ↦ by
    obtain ⟨a, ha, hFa⟩ := CofiniteLeftRayRat.isOpen_iff.mp hU x hxU
    obtain ⟨b, hb', hFb⟩ := CofiniteLeftRayRat.isOpen_iff.mp hV y hyV
    have ha0 : (0 : ℚ) < a := lt_of_le_of_lt hxt ha
    have hb0 : (0 : ℚ) < b := lt_of_le_of_lt hyt hb'
    let m : ℚ := min a b
    have hm0 : (0 : ℚ) < m := lt_min ha0 hb0
    have hinf : (Ioo (0 : ℚ) m).Infinite := Set.Ioo_infinite hm0
    obtain ⟨z, hzI, hzF⟩ := (hinf.sdiff (hFa.union hFb)).nonempty
    have hza : z < a := lt_of_lt_of_le hzI.2 (min_le_left _ _)
    have hzb : z < b := lt_of_lt_of_le hzI.2 (min_le_right _ _)
    refine ⟨z, hzI.1.le, ?_, ?_⟩
    · by_contra h; exact hzF (Or.inl ⟨hza, h⟩)
    · by_contra h; exact hzF (Or.inr ⟨hzb, h⟩)
  have hdisj : Disjoint s t := Set.disjoint_left.mpr fun z h1 h2 ↦ by
    change z < (0 : ℚ) at h1
    change (0 : ℚ) ≤ z at h2
    exact not_lt.mpr h2 h1
  have hunion : s ∪ t = univ := Set.Iio_union_Ici
  rcases hb.partition_subsingleton s t hs ht hdisj hunion with hsub | hsub
  · have h : (-2 : ℚ) = -1 :=
      hsub (show (-2 : ℚ) < 0 by norm_num) (show (-1 : ℚ) < 0 by norm_num)
    norm_num at h
  · have h : (0 : ℚ) = 1 :=
      hsub (show (0 : ℚ) ≤ 0 by norm_num) (show (0 : ℚ) ≤ 1 by norm_num)
    norm_num at h

/-- `ConvergentRows.Point` is not biconnected: even and odd rows partition it into two
nondegenerate preconnected sets. -/
theorem convergentRows_not_biconnectedSpace : ¬BiconnectedSpace ConvergentRows.Point := by
  intro hb
  let isEven : ConvergentRows.Point → Prop
    | .cell i _ => i % 2 = 0
    | .tip i => i % 2 = 0
  let s : Set ConvergentRows.Point := {x | isEven x}
  let t : Set ConvergentRows.Point := {x | ¬isEven x}
  have hs : IsPreconnected s := isPreconnected_of_inter_open fun U V hU hV ⟨x, _, hxU⟩
      ⟨y, _, hyV⟩ ↦ by
    obtain ⟨n, hn⟩ := hU x hxU
    obtain ⟨m, hm⟩ := hV y hyV
    let k := 2 * (max n m)
    refine ⟨.cell k 0, by simp [s, isEven, k], ?_, ?_⟩
    · exact hn (Or.inr (Or.inl ⟨k, 0, by omega, rfl⟩))
    · exact hm (Or.inr (Or.inl ⟨k, 0, by omega, rfl⟩))
  have ht : IsPreconnected t := isPreconnected_of_inter_open fun U V hU hV ⟨x, _, hxU⟩
      ⟨y, _, hyV⟩ ↦ by
    obtain ⟨n, hn⟩ := hU x hxU
    obtain ⟨m, hm⟩ := hV y hyV
    let k := 2 * (max n m) + 1
    refine ⟨.cell k 0, by simp [t, isEven, k], ?_, ?_⟩
    · exact hn (Or.inr (Or.inl ⟨k, 0, by omega, rfl⟩))
    · exact hm (Or.inr (Or.inl ⟨k, 0, by omega, rfl⟩))
  have hdisj : Disjoint s t := Set.disjoint_left.mpr fun _ h1 h2 ↦ h2 h1
  have hunion : s ∪ t = univ := by ext x; simp [s, t, em]
  rcases hb.partition_subsingleton s t hs ht hdisj hunion with hsub | hsub
  · have := hsub (show ConvergentRows.Point.cell 0 0 ∈ s by simp [s, isEven])
      (show ConvergentRows.Point.cell 0 1 ∈ s by simp [s, isEven])
    simp at this
  · have := hsub (show ConvergentRows.Point.cell 1 0 ∈ t by simp [t, isEven])
      (show ConvergentRows.Point.cell 1 1 ∈ t by simp [t, isEven])
    simp at this

/-! ### Batch 2: AlexandroffPlank, AlteredLongRay, LongLexicographicProduct, RadialInterval,
RadialPlane, CompactComplement, OverlappingInterval, InterlockingInterval, ModifiedTelophase,
CountableComplementExtension -/

/-- `OmegaOne` is uncountable. -/
private theorem uncountable_omegaOne : Uncountable OmegaOne := by
  rw [← Cardinal.aleph0_lt_mk_iff]
  change Cardinal.aleph0 < Cardinal.mk ((Ordinal.omega 1 : Ordinal.{0}).ToType)
  rw [Cardinal.mk_toType, Ordinal.card_omega]
  exact Cardinal.aleph0_lt_aleph_one

/-- Every countable subset of `OmegaOne` has a strict upper bound. -/
private theorem omegaOne_exists_gt_of_countable {s : Set OmegaOne} (hs : s.Countable) :
    ∃ β : OmegaOne, ∀ α ∈ s, α < β := by
  obtain ⟨γ, hγ⟩ := OmegaOne.bddAbove_of_countable hs
  exact ⟨Order.succ γ, fun α hα ↦ lt_of_le_of_lt (hγ hα) (Order.lt_succ γ)⟩

/-- Every compact subset of `OmegaOne` has a strict upper bound. -/
private theorem omegaOne_exists_gt_of_isCompact {K : Set OmegaOne} (hK : IsCompact K) :
    ∃ β : OmegaOne, ∀ α ∈ K, α < β := by
  obtain ⟨F, hF⟩ := hK.elim_finite_subcover (fun α : OmegaOne ↦ Iio α) (fun _ ↦ isOpen_Iio)
    (fun α _ ↦ mem_iUnion.mpr ⟨Order.succ α, Order.lt_succ α⟩)
  obtain ⟨β, hβ⟩ := omegaOne_exists_gt_of_countable F.finite_toSet.countable
  refine ⟨β, fun α hα ↦ ?_⟩
  obtain ⟨γ, hγF, hαγ⟩ := mem_iUnion₂.mp (hF hα)
  exact lt_trans hαγ (hβ γ hγF)

/-- `AlexandroffPlank` has no countable dispersion set: the vertical segments `{α} × [-1, 1]`
for `α : ω₁` are uncountably many pairwise disjoint nondegenerate connected sets. -/
theorem alexandroffPlank_not_hasCountableDispersionSet :
    ¬HasCountableDispersionSet AlexandroffPlank := by
  have : Uncountable OmegaOne := uncountable_omegaOne
  refine not_hasCountableDispersionSet_of_disjoint_preconnected
    (fun α : OmegaOne ↦
      (fun y : Icc (-1 : ℝ) 1 ↦ AlexandroffPlank.ofP (OnePoint.some α, y)) '' univ)
    ?_ ?_ ?_
  · intro α β hne
    rw [Set.disjoint_left]
    rintro _ ⟨y₁, _, rfl⟩ ⟨y₂, _, heq⟩
    have h1 := congrArg (fun p : AlexandroffPlank ↦ (AlexandroffPlank.toP p).1) heq
    exact hne (OnePoint.coe_injective h1).symm
  · intro α
    have hcont : Continuous (fun y : Icc (-1 : ℝ) 1 ↦
        AlexandroffPlank.ofP (OnePoint.some α, y)) := by
      rw [continuous_iff_continuousAt]
      intro y
      rw [ContinuousAt, Filter.tendsto_def]
      intro t ht
      have hne : (OnePoint.some α, y) ≠ AlexandroffPlank.corner := by
        intro h
        exact OnePoint.coe_ne_infty α (congrArg Prod.fst h)
      rw [AlexandroffPlank.mem_nhds_ofP_iff hne] at ht
      exact (Continuous.prodMk_right (OnePoint.some α)).continuousAt.preimage_mem_nhds ht
    have hpre : IsPreconnected (univ : Set (Icc (-1 : ℝ) 1)) := by
      have h1 : IsPreconnected ((Subtype.val : Icc (-1 : ℝ) 1 → ℝ) '' univ) := by
        rw [Set.image_univ, Subtype.range_coe_subtype]
        exact (convex_Icc (-1 : ℝ) 1).isPreconnected
      exact Topology.IsEmbedding.subtypeVal.isPreconnected_image.mp h1
    exact hpre.image _ hcont.continuousOn
  · intro α hsub
    have h1 : AlexandroffPlank.ofP (OnePoint.some α, AlexandroffPlank.zero) ∈
        (fun y : Icc (-1 : ℝ) 1 ↦ AlexandroffPlank.ofP (OnePoint.some α, y)) '' univ :=
      ⟨AlexandroffPlank.zero, mem_univ _, rfl⟩
    have h2 : AlexandroffPlank.ofP (OnePoint.some α, AlexandroffPlank.one) ∈
        (fun y : Icc (-1 : ℝ) 1 ↦ AlexandroffPlank.ofP (OnePoint.some α, y)) '' univ :=
      ⟨AlexandroffPlank.one, mem_univ _, rfl⟩
    have heq := congrArg (fun p : AlexandroffPlank ↦ ((AlexandroffPlank.toP p).2 : ℝ)) (hsub h1 h2)
    change (0 : ℝ) = 1 at heq
    norm_num at heq

/-- `AlexandroffPlank` is not countably tight: `(ω₁, 1)` lies in the closure of `ω₁ × {1}`,
but not in the closure of any countable subset of it. -/
theorem alexandroffPlank_not_countablyTightSpace : ¬CountablyTightSpace AlexandroffPlank := by
  intro hct
  let p : AlexandroffPlank := AlexandroffPlank.ofP (OnePoint.infty, AlexandroffPlank.one)
  let A : Set AlexandroffPlank := range fun α : OmegaOne ↦
    AlexandroffPlank.ofP (OnePoint.some α, AlexandroffPlank.one)
  have hne : ((OnePoint.infty : OnePoint OmegaOne), AlexandroffPlank.one) ≠
      AlexandroffPlank.corner := by
    intro h
    have := congrArg (fun q : AlexandroffPlank.Base ↦ (q.2 : ℝ)) h
    change (1 : ℝ) = 0 at this
    norm_num at this
  have hpcl : p ∈ closure A := by
    rw [mem_closure_iff_nhds]
    intro t ht
    rw [AlexandroffPlank.mem_nhds_ofP_iff hne] at ht
    obtain ⟨U, hU, V, hV, hUV⟩ := mem_nhds_prod_iff.mp ht
    rw [OnePoint.nhds_infty_eq] at hU
    obtain ⟨K, ⟨_, hKcomp⟩, hKU⟩ := Filter.hasBasis_coclosedCompact.mem_iff.mp hU.1
    obtain ⟨α, hα⟩ := omegaOne_exists_gt_of_isCompact hKcomp
    refine ⟨AlexandroffPlank.ofP (OnePoint.some α, AlexandroffPlank.one), ?_, ⟨α, rfl⟩⟩
    exact hUV (Set.mk_mem_prod (hKU (fun hK ↦ (hα α hK).not_ge le_rfl)) (mem_of_mem_nhds hV))
  obtain ⟨C, hCA, hCcnt, hpC⟩ := hct.out A p hpcl
  have hS : ((fun α : OmegaOne ↦
      AlexandroffPlank.ofP (OnePoint.some α, AlexandroffPlank.one)) ⁻¹' C).Countable :=
    hCcnt.preimage fun α β h ↦ OnePoint.coe_injective
      (congrArg (fun q : AlexandroffPlank ↦ (AlexandroffPlank.toP q).1) h)
  obtain ⟨β, hβ⟩ := omegaOne_exists_gt_of_countable hS
  let W : Set AlexandroffPlank.Base := ((OnePoint.some '' Iic β)ᶜ : Set (OnePoint OmegaOne)) ×ˢ univ
  have hWnhds : W ∈ 𝓝 ((OnePoint.infty : OnePoint OmegaOne), AlexandroffPlank.one) := by
    refine prod_mem_nhds ?_ univ_mem
    rw [OnePoint.nhds_infty_eq]
    refine ⟨?_, ?_⟩
    · refine Filter.hasBasis_coclosedCompact.mem_iff.mpr
        ⟨Iic β, ⟨isClosed_Iic, OmegaOne.isCompact_Iic β⟩, ?_⟩
      intro α hα
      rintro ⟨γ, hγ, heq⟩
      exact hα (OnePoint.coe_injective heq ▸ hγ)
    · rintro ⟨γ, _, heq⟩
      exact OnePoint.coe_ne_infty γ heq
  have ht : AlexandroffPlank.ofP '' W ∈ 𝓝 p := by
    rw [AlexandroffPlank.mem_nhds_ofP_iff hne]
    exact mem_of_superset hWnhds (Set.subset_preimage_image _ _)
  obtain ⟨x, hxW, hxC⟩ := mem_closure_iff_nhds.mp hpC _ ht
  obtain ⟨α, rfl⟩ := hCA hxC
  have hαle : α ≤ β := (hβ α hxC).le
  rcases hxW with ⟨y, hyW, hy⟩
  have hy1 : y.1 = OnePoint.some α :=
    congrArg (fun q : AlexandroffPlank ↦ (AlexandroffPlank.toP q).1) hy
  exact hyW.1 ⟨α, hαle, hy1.symm⟩

/-- `AlteredLongRay` has no countable dispersion set: the open intervals `(α, 0) .. (α+1, 0)`
for `α : ω₁` are uncountably many pairwise disjoint nondegenerate connected sets. -/
theorem alteredLongRay_not_hasCountableDispersionSet :
    ¬HasCountableDispersionSet AlteredLongRay := by
  have : Uncountable OmegaOne := uncountable_omegaOne
  let seg (α : OmegaOne) : Set AlteredLongRay :=
    AlteredLongRay.ofLongRay ''
      Ioo (toLex (α, icoZero)) (toLex (Order.succ α, icoZero))
  refine not_hasCountableDispersionSet_of_disjoint_preconnected seg ?_ ?_ ?_
  · intro α β hne
    rw [Set.disjoint_left]
    rintro _ ⟨p, hp, rfl⟩ ⟨q, hq, heq⟩
    have hpq : q = p := AlteredLongRay.ofLongRay_injective heq
    subst hpq
    obtain ⟨⟨γ, t⟩, rfl⟩ := toLex.surjective q
    have hγa : γ = α := by
      have h1 := Prod.Lex.toLex_lt_toLex.mp hp.1
      have h2 := Prod.Lex.toLex_lt_toLex.mp hp.2
      have hle1 : α ≤ γ := by
        rcases h1 with h | ⟨h, _⟩
        · exact h.le
        · exact h.le
      have hle2 : γ ≤ α := by
        rcases h2 with h | ⟨_, h⟩
        · exact Order.lt_succ_iff.mp h
        · exact (not_lt.mpr (icoZero_le t) h).elim
      exact le_antisymm hle2 hle1
    have hγb : γ = β := by
      have h1 := Prod.Lex.toLex_lt_toLex.mp hq.1
      have h2 := Prod.Lex.toLex_lt_toLex.mp hq.2
      have hle1 : β ≤ γ := by
        rcases h1 with h | ⟨h, _⟩
        · exact h.le
        · exact h.le
      have hle2 : γ ≤ β := by
        rcases h2 with h | ⟨_, h⟩
        · exact Order.lt_succ_iff.mp h
        · exact (not_lt.mpr (icoZero_le t) h).elim
      exact le_antisymm hle2 hle1
    exact hne (hγa.symm.trans hγb)
  · intro α
    exact isPreconnected_Ioo.image _
      AlteredLongRay.isOpenEmbedding_ofLongRay.continuous.continuousOn
  · intro α hsub
    let t1 : Set.Ico (0 : ℝ) 1 := ⟨1 / 3, by norm_num, by norm_num⟩
    let t2 : Set.Ico (0 : ℝ) 1 := ⟨2 / 3, by norm_num, by norm_num⟩
    have h1 : AlteredLongRay.ofLongRay (toLex (α, t1)) ∈ seg α :=
      ⟨toLex (α, t1),
        ⟨Prod.Lex.toLex_lt_toLex.mpr (Or.inr ⟨rfl, show (0 : ℝ) < 1 / 3 by norm_num⟩),
         Prod.Lex.toLex_lt_toLex.mpr (Or.inl (Order.lt_succ α))⟩, rfl⟩
    have h2 : AlteredLongRay.ofLongRay (toLex (α, t2)) ∈ seg α :=
      ⟨toLex (α, t2),
        ⟨Prod.Lex.toLex_lt_toLex.mpr (Or.inr ⟨rfl, show (0 : ℝ) < 2 / 3 by norm_num⟩),
         Prod.Lex.toLex_lt_toLex.mpr (Or.inl (Order.lt_succ α))⟩, rfl⟩
    have heq := AlteredLongRay.ofLongRay_injective (hsub h1 h2)
    have hval : (1 / 3 : ℝ) = 2 / 3 :=
      congrArg (fun p : LongRay ↦ ((ofLex p).2 : ℝ)) heq
    norm_num at hval

/-- `AlteredLongRay` is not countably tight: `∞` lies in the closure of the open long ray,
but any countable subset of the long ray is bounded in `ω₁`. -/
theorem alteredLongRay_not_countablyTightSpace : ¬CountablyTightSpace AlteredLongRay := by
  intro hct
  let A : Set AlteredLongRay := range AlteredLongRay.ofLongRay
  have hcl : AlteredLongRay.infty ∈ closure A := by
    rw [mem_closure_iff]
    intro U hUo hinf
    obtain ⟨α, hα⟩ := (AlteredLongRay.isOpen_iff.mp hUo).2 hinf
    refine ⟨AlteredLongRay.ofLongRay (toLex (α, icoHalf)), ?_, ⟨_, rfl⟩⟩
    exact hα (AlteredLongRay.ofLongRay_mem_U.mpr (LongRay.toLex_half_mem_upper α))
  obtain ⟨C, hCA, hCcnt, hinfC⟩ := hct.out A AlteredLongRay.infty hcl
  let S : Set OmegaOne := (fun x : AlteredLongRay ↦
    match x with | none => ⊥ | some p => (ofLex p).1) '' C
  have hScnt : S.Countable := hCcnt.image _
  obtain ⟨β, hβ⟩ := omegaOne_exists_gt_of_countable hScnt
  obtain ⟨x, hxU, hxC⟩ := mem_closure_iff.mp hinfC (AlteredLongRay.U β)
    (AlteredLongRay.isOpen_U β) (mem_insert _ _)
  obtain ⟨p, rfl⟩ := hCA hxC
  have hpU := AlteredLongRay.ofLongRay_mem_U.mp hxU
  have hlt := hβ (ofLex p).1 ⟨AlteredLongRay.ofLongRay p, hxC, rfl⟩
  exact hlt.not_ge hpU.1

/-- `LongLexicographicProduct` has no countable dispersion set: its vertical slices are
uncountably many pairwise disjoint nondegenerate connected sets. -/
theorem longLexicographicProduct_not_hasCountableDispersionSet :
    ¬HasCountableDispersionSet LongLexicographicProduct := by
  have : Uncountable LongLexicographicRay := by
    rw [← Cardinal.aleph0_lt_mk_iff, LongLexicographicRay.cardinality_continuum]
    exact Cardinal.aleph0_lt_continuum
  refine not_hasCountableDispersionSet_of_disjoint_preconnected
    (fun x : LongLexicographicRay ↦ (fun y : LongLexicographicClosedRay ↦ (x, y)) '' univ)
    ?_ ?_ ?_
  · intro x₁ x₂ hne
    rw [Set.disjoint_left]
    rintro _ ⟨y₁, _, rfl⟩ ⟨y₂, _, heq⟩
    exact hne (congrArg Prod.fst heq).symm
  · intro x
    exact isPreconnected_univ.image _ (Continuous.prodMk_right x).continuousOn
  · intro x hsub
    obtain ⟨y₁, y₂, hy⟩ := exists_pair_ne LongLexicographicClosedRay
    exact hy (congrArg Prod.snd (hsub ⟨y₁, mem_univ _, rfl⟩ ⟨y₂, mem_univ _, rfl⟩))

/-- `LongLexicographicProduct` is not countably tight: `(⊥, ⊤)` lies in the closure of
`{⊥} × LongLexicographicRay`, but every countable subset of `LongLexicographicRay` is bounded. -/
theorem longLexicographicProduct_not_countablyTightSpace :
    ¬CountablyTightSpace LongLexicographicProduct := by
  intro hct
  let p : LongLexicographicProduct := (⊥, ⊤)
  let A : Set LongLexicographicProduct :=
    range fun x : LongLexicographicRay ↦
      ((⊥ : LongLexicographicRay), (WithTop.some x : LongLexicographicClosedRay))
  have hpcl : p ∈ closure A := by
    rw [mem_closure_iff_nhds]
    intro t ht
    obtain ⟨U, hU, V, hV, hUV⟩ := mem_nhds_prod_iff.mp ht
    have hV' : ∃ a : LongLexicographicRay,
        Ioi (WithTop.some a : LongLexicographicClosedRay) ⊆ V := by
      have hbas := nhds_top_basis (α := LongLexicographicClosedRay)
      obtain ⟨a, ha, haV⟩ := hbas.mem_iff.mp hV
      cases a with
      | none => exact (lt_irrefl _ ha).elim
      | some r => exact ⟨r, haV⟩
    obtain ⟨a, haV⟩ := hV'
    obtain ⟨b, hab⟩ := exists_gt a
    refine ⟨(⊥, (WithTop.some b : LongLexicographicClosedRay)), ?_, ⟨b, rfl⟩⟩
    exact hUV (Set.mk_mem_prod (mem_of_mem_nhds hU) (haV (WithTop.coe_lt_coe.mpr hab)))
  obtain ⟨C, hCA, hCcnt, hpC⟩ := hct.out A p hpcl
  let S : Set OmegaOne := (fun q : LongLexicographicProduct ↦
    match q.2 with | ⊤ => ⊥ | WithTop.some r => (ofLex r).1) '' C
  have hScnt : S.Countable := hCcnt.image _
  obtain ⟨β, hβ⟩ := omegaOne_exists_gt_of_countable hScnt
  let b : LongLexicographicRay := toLex (β, ⊥)
  let W : Set LongLexicographicProduct :=
    univ ×ˢ (Ioi (WithTop.some b : LongLexicographicClosedRay) : Set LongLexicographicClosedRay)
  have hWo : IsOpen W :=
    isOpen_univ.prod (isOpen_Ioi (a := (WithTop.some b : LongLexicographicClosedRay)))
  have hpW : p ∈ W := ⟨mem_univ _, WithTop.coe_lt_top b⟩
  obtain ⟨q, hqW, hqC⟩ := mem_closure_iff.mp hpC W hWo hpW
  obtain ⟨r, rfl⟩ := hCA hqC
  have hbr : b < r := WithTop.coe_lt_coe.mp hqW.2
  have hlt := hβ (ofLex r).1 ⟨(⊥, (WithTop.some r : LongLexicographicClosedRay)), hqC, rfl⟩
  rcases Prod.Lex.lt_iff.mp hbr with h | ⟨h, _⟩
  · exact hlt.not_ge h.le
  · exact hlt.ne h.symm

/-- `RadialInterval` has no countable dispersion set: the positive open rays along distinct
slopes are uncountably many pairwise disjoint nondegenerate connected sets. -/
theorem radialInterval_not_hasCountableDispersionSet :
    ¬HasCountableDispersionSet RadialInterval := by
  have : Uncountable ℝ := by
    rw [← Cardinal.aleph0_lt_mk_iff, Cardinal.mk_real]
    exact Cardinal.aleph0_lt_continuum
  let dir (s : ℝ) : ℂ := ⟨1, s⟩
  have hdir_ne : ∀ s : ℝ, dir s ≠ 0 := fun s h ↦ by
    have := congrArg Complex.re h
    simp [dir] at this
  refine not_hasCountableDispersionSet_of_disjoint_preconnected
    (fun s : ℝ ↦ RadialInterval.lineMap (dir s) '' Ioi (0 : ℝ)) ?_ ?_ ?_
  · intro s₁ s₂ hne
    rw [Set.disjoint_left]
    rintro _ ⟨t₁, ht₁, rfl⟩ ⟨t₂, ht₂, heq⟩
    have hre : t₂ = t₁ := by
      have := congrArg (fun z : RadialInterval ↦ (RadialInterval.toRI.symm z).re) heq
      simpa [RadialInterval.lineMap, dir] using this
    have him : t₂ * s₂ = t₁ * s₁ := by
      have := congrArg (fun z : RadialInterval ↦ (RadialInterval.toRI.symm z).im) heq
      simpa [RadialInterval.lineMap, dir] using this
    subst hre
    have ht2ne : t₂ ≠ 0 := ne_of_gt ht₂
    exact hne (mul_left_cancel₀ ht2ne him).symm
  · intro s
    exact (convex_Ioi (0 : ℝ)).isPreconnected.image _
      (RadialInterval.continuous_lineMap (hdir_ne s)).continuousOn
  · intro s hsub
    have h1 : RadialInterval.lineMap (dir s) 1 ∈ RadialInterval.lineMap (dir s) '' Ioi 0 :=
      ⟨1, by norm_num, rfl⟩
    have h2 : RadialInterval.lineMap (dir s) 2 ∈ RadialInterval.lineMap (dir s) '' Ioi 0 :=
      ⟨2, by norm_num, rfl⟩
    have hre := congrArg (fun z : RadialInterval ↦ (RadialInterval.toRI.symm z).re) (hsub h1 h2)
    simp [RadialInterval.lineMap, dir] at hre

/-- `RadialInterval` is Fréchet–Urysohn: at the origin every closure point is approached along
some single line through the origin, and away from the origin each punctured line is open and
first countable. -/
theorem radialInterval_frechetUrysohnSpace : FrechetUrysohnSpace RadialInterval where
  closure_subset_seqClosure A x hx := by
    by_cases hx0 : x = RadialInterval.toRI 0
    · subst hx0
      by_cases h0A : RadialInterval.toRI 0 ∈ A
      · exact ⟨fun _ ↦ RadialInterval.toRI 0, fun _ ↦ h0A, tendsto_const_nhds⟩
      · have hex : ∃ u : ℂ, u ≠ 0 ∧ (0 : ℝ) ∈ closure (RadialInterval.lineMap u ⁻¹' A) := by
          by_contra! hall
          have hU : ∃ V : Set RadialInterval,
              IsOpen V ∧ RadialInterval.toRI 0 ∈ V ∧ Disjoint V A := by
            choose ε hεpos hεdisj using fun u : {u : ℂ // u ≠ 0} ↦
              Metric.mem_nhds_iff.mp
                (isOpen_compl_iff.mpr isClosed_closure |>.mem_nhds (hall u.val u.property))
            let V : Set RadialInterval :=
              {z | z = RadialInterval.toRI 0 ∨
                ∃ u : {u : ℂ // u ≠ 0}, ∃ t : ℝ, |t| < ε u ∧ z = RadialInterval.lineMap u.val t}
            refine ⟨V, ?_, Or.inl rfl, ?_⟩
            · rw [RadialInterval.isOpen_iff]
              intro u hu
              rw [Metric.isOpen_iff]
              intro t ht
              by_cases ht0 : t = 0
              · subst ht0
                refine ⟨ε ⟨u, hu⟩, hεpos ⟨u, hu⟩, fun s hs ↦ ?_⟩
                rw [Metric.mem_ball, Real.dist_eq, sub_zero] at hs
                exact Or.inr ⟨⟨u, hu⟩, s, hs, rfl⟩
              · rcases ht with h0 | ⟨v, r, hr, hvr⟩
                · exfalso
                  have := congrArg RadialInterval.toRI.symm h0
                  simp [RadialInterval.lineMap] at this
                  exact this.elim ht0 hu
                · have hce : (t : ℂ) * u = (r : ℂ) * v.val := congrArg RadialInterval.toRI.symm hvr
                  have hr0 : r ≠ 0 := by
                    intro h; subst h; simp at hce; exact hce.elim ht0 hu
                  let c : ℝ := t / r
                  have hcne : c ≠ 0 := div_ne_zero ht0 hr0
                  have hvu : (r : ℂ) / (t : ℂ) * v.val = u := by
                    have htC : (t : ℂ) ≠ 0 := Complex.ofReal_ne_zero.mpr ht0
                    field_simp [htC]
                    exact hce.symm
                  refine ⟨|c| * (ε v - |r|), by positivity [sub_pos.mpr hr], fun s hs ↦ ?_⟩
                  rw [Metric.mem_ball, Real.dist_eq] at hs
                  refine Or.inr ⟨v, s / c, ?_, ?_⟩
                  · have hsc : |s / c - r| < ε v - |r| := by
                      have : s / c - r = (s - t) / c := by
                        dsimp only [c]; field_simp [ht0, hr0]
                      rw [this, abs_div]
                      exact (div_lt_iff₀ (abs_pos.mpr hcne)).mpr (by linarith)
                    calc |s / c| = |(s / c - r) + r| := by ring_nf
                      _ ≤ |s / c - r| + |r| := abs_add_le _ _
                      _ < ε v := by linarith
                  · change RadialInterval.toRI ((s : ℂ) * u) =
                      RadialInterval.toRI (((s / c : ℝ) : ℂ) * v.val)
                    congr 1
                    rw [← hvu]
                    push_cast [c]
                    have htC : (t : ℂ) ≠ 0 := Complex.ofReal_ne_zero.mpr ht0
                    have hrC : (r : ℂ) ≠ 0 := Complex.ofReal_ne_zero.mpr hr0
                    field_simp [htC, hrC]
            · rw [Set.disjoint_left]
              intro z hzV hzA
              rcases hzV with rfl | ⟨u, t, ht, rfl⟩
              · exact h0A hzA
              · exact hεdisj u (by simpa [Real.dist_eq] using ht) (subset_closure hzA)
          obtain ⟨V, hVo, h0V, hdisj⟩ := hU
          obtain ⟨y, hyV, hyA⟩ := mem_closure_iff.mp hx V hVo h0V
          exact Set.disjoint_left.mp hdisj hyV hyA
        obtain ⟨u, hu, h0cl⟩ := hex
        obtain ⟨s, hsA, hstend⟩ := mem_closure_iff_seq_limit.mp h0cl
        refine ⟨fun n ↦ RadialInterval.lineMap u (s n), fun n ↦ hsA n, ?_⟩
        have h0eq : RadialInterval.lineMap u 0 = RadialInterval.toRI 0 := by
          simp [RadialInterval.lineMap]
        rw [← h0eq]
        exact (RadialInterval.continuous_lineMap hu).tendsto 0 |>.comp hstend
    · -- Away from 0, `lineMap u '' {t | t ≠ 0}` is an open neighbourhood homeomorphic to `ℝ \ {0}`
      let u : ℂ := RadialInterval.toRI.symm x
      have hu : u ≠ 0 := fun h ↦ hx0 (RadialInterval.toRI.symm.injective (by simpa [u] using h))
      have h1cl : (1 : ℝ) ∈ closure (RadialInterval.lineMap u ⁻¹' A) := by
        rw [Metric.mem_closure_iff]
        intro ε hε
        let δ := min ε (1 / 2)
        have hδ : 0 < δ := lt_min hε (by norm_num)
        let U : Set RadialInterval := RadialInterval.lineMap u '' Metric.ball (1 : ℝ) δ
        have hUo : IsOpen U := by
          rw [RadialInterval.isOpen_iff]
          intro v hv
          rw [Metric.isOpen_iff]
          intro t ht
          rcases ht with ⟨s, hs, hsu⟩
          have hspos : 0 < s := by
            rw [Metric.mem_ball, Real.dist_eq] at hs
            have : |s - 1| < 1 / 2 := lt_of_lt_of_le hs (min_le_right _ _)
            linarith [(abs_lt.mp this).1]
          have hce : (s : ℂ) * u = (t : ℂ) * v := congrArg RadialInterval.toRI.symm hsu
          have htne : t ≠ 0 := by
            intro h; subst h; simp at hce; exact hce.elim (ne_of_gt hspos) hu
          let c : ℝ := t / s
          have hcne : c ≠ 0 := div_ne_zero htne (ne_of_gt hspos)
          have hvu : (s : ℂ) / (t : ℂ) * u = v := by
            have htC : (t : ℂ) ≠ 0 := Complex.ofReal_ne_zero.mpr htne
            field_simp [htC]
            exact hce
          have hball : δ - |s - 1| > 0 := sub_pos.mpr (by simpa [Real.dist_eq] using hs)
          refine ⟨|c| * (δ - |s - 1|), by positivity, fun r hr ↦ ?_⟩
          rw [Metric.mem_ball, Real.dist_eq] at hr
          refine ⟨r / c, ?_, ?_⟩
          · rw [Metric.mem_ball, Real.dist_eq]
            have hrc : |r / c - s| < δ - |s - 1| := by
              have : r / c - s = (r - t) / c := by
                dsimp only [c]; field_simp [htne, ne_of_gt hspos]
              rw [this, abs_div]
              exact (div_lt_iff₀ (abs_pos.mpr hcne)).mpr (by linarith)
            calc |r / c - 1| = |(r / c - s) + (s - 1)| := by ring_nf
              _ ≤ |r / c - s| + |s - 1| := abs_add_le _ _
              _ < δ := by linarith
          · change RadialInterval.toRI (((r / c : ℝ) : ℂ) * u) = RadialInterval.toRI ((r : ℂ) * v)
            congr 1
            rw [← hvu]
            push_cast [c]
            have htC : (t : ℂ) ≠ 0 := Complex.ofReal_ne_zero.mpr htne
            have hsC : (s : ℂ) ≠ 0 := Complex.ofReal_ne_zero.mpr (ne_of_gt hspos)
            field_simp [htC, hsC]
        have hxU : x ∈ U := ⟨1, Metric.mem_ball_self hδ, by simp [RadialInterval.lineMap, u]⟩
        obtain ⟨y, hyU, hyA⟩ := mem_closure_iff.mp hx U hUo hxU
        rcases hyU with ⟨s, hs, rfl⟩
        exact ⟨s, hyA, lt_of_lt_of_le (by rwa [dist_comm]) (min_le_left _ _)⟩
      obtain ⟨s, hsA, hstend⟩ := mem_closure_iff_seq_limit.mp h1cl
      refine ⟨fun n ↦ RadialInterval.lineMap u (s n), fun n ↦ hsA n, ?_⟩
      have h1eq : RadialInterval.lineMap u 1 = x := by simp [RadialInterval.lineMap, u]
      rw [← h1eq]
      exact (RadialInterval.continuous_lineMap hu).tendsto 1 |>.comp hstend

/-- `RadialPlane` has no countable dispersion set: the horizontal lines are uncountably many
pairwise disjoint nondegenerate connected sets. -/
theorem radialPlane_not_hasCountableDispersionSet :
    ¬HasCountableDispersionSet RadialPlane := by
  have : Uncountable ℝ := by
    rw [← Cardinal.aleph0_lt_mk_iff, Cardinal.mk_real]
    exact Cardinal.aleph0_lt_continuum
  refine not_hasCountableDispersionSet_of_disjoint_preconnected
    (fun y : ℝ ↦ (fun t : ℝ ↦ RadialPlane.ofPlane ((0, y) + t • (1, 0))) '' univ) ?_ ?_ ?_
  · intro y₁ y₂ hne
    rw [Set.disjoint_left]
    rintro _ ⟨t₁, _, rfl⟩ ⟨t₂, _, heq⟩
    have hy := congrArg (fun p : RadialPlane ↦ (RadialPlane.toPlane p).2) heq
    simp at hy
    exact hne hy.symm
  · intro y
    exact isPreconnected_univ.image _ (RadialPlane.continuous_line (0, y) (1, 0)).continuousOn
  · intro y hsub
    have h1 : RadialPlane.ofPlane ((0, y) + (0 : ℝ) • (1, 0)) ∈
        (fun t : ℝ ↦ RadialPlane.ofPlane ((0, y) + t • (1, 0))) '' univ := ⟨0, mem_univ _, rfl⟩
    have h2 : RadialPlane.ofPlane ((0, y) + (1 : ℝ) • (1, 0)) ∈
        (fun t : ℝ ↦ RadialPlane.ofPlane ((0, y) + t • (1, 0))) '' univ := ⟨1, mem_univ _, rfl⟩
    have hx := congrArg (fun p : RadialPlane ↦ (RadialPlane.toPlane p).1) (hsub h1 h2)
    simp at hx

/-- `RadialPlane` is sequential: its topology is coinduced by the real line maps. -/
theorem radialPlane_sequentialSpace : SequentialSpace RadialPlane where
  isClosed_of_seq F hF := by
    rw [← isOpen_compl_iff]
    change IsOpen[⨆ (p : ℝ × ℝ) (v : ℝ × ℝ),
      coinduced (fun t : ℝ ↦ RadialPlane.ofPlane (p + t • v)) inferInstance] Fᶜ
    rw [isOpen_iSup_iff]
    intro p
    rw [isOpen_iSup_iff]
    intro v
    rw [isOpen_coinduced, preimage_compl, isOpen_compl_iff]
    refine IsSeqClosed.isClosed fun s t hs hst ↦ ?_
    exact hF hs ((RadialPlane.continuous_line p v).tendsto t |>.comp hst)

/-- `CompactComplement` has no countable dispersion set: removing any countable set leaves an
uncountable hyperconnected (hence preconnected) subspace. -/
theorem compactComplement_not_hasCountableDispersionSet :
    ¬HasCountableDispersionSet CompactComplement := by
  rintro ⟨D, hDcnt, hDtd⟩
  have hconn : IsPreconnected Dᶜ := isPreconnected_of_inter_open fun U V hU hV ⟨x, _, hxU⟩
      ⟨y, _, hyV⟩ ↦ by
    have hUn : U ≠ ∅ := Set.Nonempty.ne_empty ⟨_, hxU⟩
    have hVn : V ≠ ∅ := Set.Nonempty.ne_empty ⟨_, hyV⟩
    have hUc : IsCompact (CompactComplement.ofReal ⁻¹' Uᶜ) := hU.resolve_left hUn
    have hVc : IsCompact (CompactComplement.ofReal ⁻¹' Vᶜ) := hV.resolve_left hVn
    obtain ⟨M₁, hM₁⟩ := hUc.isBounded.subset_closedBall (0 : ℝ)
    obtain ⟨M₂, hM₂⟩ := hVc.isBounded.subset_closedBall (0 : ℝ)
    let M := max (max M₁ M₂) 0 + 1
    have hIoi : (Ioi M : Set ℝ).Infinite := Set.Ioi_infinite M
    have hunc : ¬(Ioi M : Set ℝ).Countable := by
      intro hc
      have hle : Cardinal.mk (Ioi M : Set ℝ) ≤ Cardinal.aleph0 :=
        Cardinal.mk_le_aleph0_iff.mpr hc
      rw [Cardinal.mk_Ioi_real] at hle
      exact Cardinal.aleph0_lt_continuum.not_ge hle
    have hex : ∃ r ∈ Ioi M, CompactComplement.ofReal r ∉ D := by
      by_contra! hall
      exact hunc (hDcnt.preimage CompactComplement.toReal.symm.injective |>.mono hall)
    obtain ⟨r, hrM, hrD⟩ := hex
    refine ⟨CompactComplement.ofReal r, hrD, ?_, ?_⟩
    · by_contra hrU
      have h1 := hM₁ hrU
      rw [Metric.mem_closedBall, Real.dist_eq, sub_zero, abs_of_pos (lt_of_le_of_lt
        (by positivity : (0 : ℝ) ≤ max (max M₁ M₂) 0 + 1) hrM)] at h1
      have : M₁ ≤ max (max M₁ M₂) 0 := le_trans (le_max_left _ _) (le_max_left _ _)
      linarith [mem_Ioi.mp hrM]
    · by_contra hrV
      have h2 := hM₂ hrV
      rw [Metric.mem_closedBall, Real.dist_eq, sub_zero, abs_of_pos (lt_of_le_of_lt
        (by positivity : (0 : ℝ) ≤ max (max M₁ M₂) 0 + 1) hrM)] at h2
      have : M₂ ≤ max (max M₁ M₂) 0 := le_trans (le_max_right _ _) (le_max_left _ _)
      linarith [mem_Ioi.mp hrM]
  have hsub := hDtd Dᶜ subset_rfl hconn
  have hDc_unc : ¬Dᶜ.Countable := by
    intro hc
    have huniv : (univ : Set CompactComplement).Countable := by
      rw [← union_compl_self D]; exact hDcnt.union hc
    have hsub : CompactComplement.toReal '' (univ : Set CompactComplement) = univ :=
      Set.image_univ_of_surjective CompactComplement.toReal.surjective
    have : Countable ℝ := countable_univ_iff.mp (hsub ▸ huniv.image CompactComplement.toReal)
    exact not_countable_iff.mpr (by
      rw [← Cardinal.aleph0_lt_mk_iff, Cardinal.mk_real]; exact Cardinal.aleph0_lt_continuum) this
  exact hDc_unc hsub.countable

/-- In `CompactComplement`, a subset is compact if and only if its real coordinate image is
closed in the Euclidean topology. -/
theorem compactComplement_isCompact_iff (K : Set CompactComplement) :
    IsCompact K ↔ IsClosed (CompactComplement.ofReal ⁻¹' K) := by
  constructor
  · intro hK
    rw [← isOpen_compl_iff, Metric.isOpen_iff]
    intro r hr
    by_contra! hall
    -- Cover K by `ofReal '' (closedBall r (1/(n+1)))ᶜ`
    let U (n : ℕ) : Set CompactComplement :=
      (CompactComplement.ofReal '' Metric.closedBall r (1 / ((n : ℝ) + 1)))ᶜ
    have hUo : ∀ n, IsOpen (U n) := fun n ↦ Or.inr (by
      have heq : CompactComplement.ofReal ⁻¹' (U n)ᶜ =
          Metric.closedBall r (1 / ((n : ℝ) + 1)) := by
        ext x
        simp only [U, mem_preimage, compl_compl, mem_image]
        exact ⟨fun ⟨y, hy, hyx⟩ ↦ CompactComplement.toReal.symm.injective hyx ▸ hy,
          fun hx ↦ ⟨x, hx, rfl⟩⟩
      rw [heq]; exact isCompact_closedBall r _)
    have hcov : K ⊆ ⋃ n, U n := by
      intro x hx
      have hne : CompactComplement.toReal x ≠ r := fun h ↦ hr (by simpa [← h] using hx)
      obtain ⟨n, hn⟩ := exists_nat_one_div_lt (dist_pos.mpr hne)
      refine mem_iUnion.mpr ⟨n, fun hmem ↦ ?_⟩
      rcases hmem with ⟨y, hy, hyx⟩
      have hxy : CompactComplement.toReal x = y := by rw [← hyx]; rfl
      rw [Metric.mem_closedBall, ← hxy] at hy
      linarith
    obtain ⟨F, hF⟩ := hK.elim_finite_subcover U hUo hcov
    let N : ℕ := F.sup id + 1
    have hnot : ¬Metric.ball r (1 / ((N : ℝ) + 1)) ⊆ (CompactComplement.ofReal ⁻¹' K)ᶜ :=
      hall (1 / ((N : ℝ) + 1)) (by positivity)
    rw [Set.not_subset] at hnot
    obtain ⟨y, hyball, hyK⟩ := hnot
    have hyK' : CompactComplement.ofReal y ∈ K := by simpa using hyK
    obtain ⟨n, hnF, hnMem⟩ := mem_iUnion₂.mp (hF hyK')
    apply hnMem
    refine ⟨y, ?_, rfl⟩
    rw [Metric.mem_closedBall]
    have hnle : n ≤ N := le_trans (Finset.le_sup (f := id) hnF) (Nat.le_succ _)
    have h1 : 1 / ((N : ℝ) + 1) ≤ 1 / ((n : ℝ) + 1) :=
      one_div_le_one_div_of_le (by positivity) (by exact_mod_cast Nat.add_le_add_right hnle 1)
    exact le_trans (Metric.mem_ball.mp hyball).le h1
  · intro hKcl
    refine isCompact_of_finite_subcover fun {ι} U hUo hcov ↦ ?_
    by_cases hne : ∃ i, (K ∩ U i).Nonempty
    · obtain ⟨i₀, x₀, hx₀K, hx₀U⟩ := hne
      have hU0ne : U i₀ ≠ ∅ := Set.Nonempty.ne_empty ⟨_, hx₀U⟩
      have hcomp : IsCompact (CompactComplement.ofReal ⁻¹' (U i₀)ᶜ) := (hUo i₀).resolve_left hU0ne
      have hsubcomp : IsCompact (CompactComplement.ofReal ⁻¹' (K \ U i₀)) :=
        hcomp.of_isClosed_subset (hKcl.inter hcomp.isClosed) (fun r hr ↦ hr.2)
      have hsubcomp' : IsCompact (K \ U i₀) := by
        have heq : CompactComplement.ofReal '' (CompactComplement.ofReal ⁻¹' (K \ U i₀)) =
            K \ U i₀ := Set.image_preimage_eq _ CompactComplement.ofReal_surjective
        rw [← heq]
        exact hsubcomp.image CompactComplement.continuous_ofReal
      obtain ⟨F, hF⟩ := hsubcomp'.elim_finite_subcover U hUo (fun x hx ↦ hcov hx.1)
      classical
      refine ⟨insert i₀ F, fun x hx ↦ ?_⟩
      by_cases hx0 : x ∈ U i₀
      · exact mem_iUnion₂.mpr ⟨i₀, Finset.mem_insert_self _ _, hx0⟩
      · obtain ⟨i, hiF, hiMem⟩ := mem_iUnion₂.mp (hF ⟨hx, hx0⟩)
        exact mem_iUnion₂.mpr ⟨i, Finset.mem_insert_of_mem hiF, hiMem⟩
    · push Not at hne
      refine ⟨∅, fun x hx ↦ ?_⟩
      obtain ⟨i, hi⟩ := mem_iUnion.mp (hcov hx)
      exact (hne i).subset ⟨hx, hi⟩ |>.elim

/-- `CompactComplement` is coherent: compact subsets are precisely Euclidean-closed subsets,
which are closed under binary intersection. -/
theorem compactComplement_coherentSpace : CoherentSpace CompactComplement where
  isCompact_inter K₁ K₂ hK₁ _ hK₂ _ := by
    rw [compactComplement_isCompact_iff] at hK₁ hK₂ ⊢
    exact hK₁.inter hK₂

/-- `CompactComplement` is locally compact. -/
theorem compactComplement_locallyCompactSpace : LocallyCompactSpace CompactComplement where
  local_compact_nhds x U hU := by
    obtain ⟨V, hVU, hVo, hxV⟩ := mem_nhds_iff.mp hU
    have hVne : V ≠ ∅ := Set.Nonempty.ne_empty ⟨_, hxV⟩
    have hVc : IsCompact (CompactComplement.ofReal ⁻¹' Vᶜ) := hVo.resolve_left hVne
    let r : ℝ := CompactComplement.toReal x
    have hrnot : r ∉ CompactComplement.ofReal ⁻¹' Vᶜ := by simpa [r] using hxV
    obtain ⟨ε, hεpos, hball⟩ := Metric.isOpen_iff.mp hVc.isClosed.isOpen_compl r hrnot
    obtain ⟨M, hM⟩ := hVc.isBounded.subset_closedBall r
    let C : Set ℝ := Metric.closedBall r (M + 1) \ Metric.ball r (ε / 2)
    have hCcomp : IsCompact C := (isCompact_closedBall r (M + 1)).diff Metric.isOpen_ball
    let K : Set CompactComplement := (CompactComplement.ofReal '' (Metric.ball r (M + 1) \
      Metric.closedBall r (ε / 2)))ᶜ
    have hKcl : IsClosed (CompactComplement.ofReal ⁻¹' K) := by
      have heq : CompactComplement.ofReal ⁻¹' K = (Metric.ball r (M + 1) \
          Metric.closedBall r (ε / 2))ᶜ := by
        ext y
        simp only [K, mem_preimage, mem_compl_iff, mem_image]
        constructor
        · intro h hy; exact h ⟨y, hy, rfl⟩
        · rintro hy ⟨z, hz, hzy⟩; exact hy (CompactComplement.toReal.symm.injective hzy ▸ hz)
      rw [heq, isClosed_compl_iff]
      exact Metric.isOpen_ball.sdiff Metric.isClosed_closedBall
    have hKcomp : IsCompact K := (compactComplement_isCompact_iff K).mpr hKcl
    have hKV : K ⊆ V := by
      intro y hyK
      by_contra hyV
      apply hyK
      refine ⟨CompactComplement.toReal y, ⟨?_, ?_⟩, by simp⟩
      · have hdist : dist (CompactComplement.toReal y) r ≤ M := hM (by simpa using hyV)
        exact Metric.mem_ball.mpr (by linarith)
      · intro hcl
        have hlt : dist (CompactComplement.toReal y) r < ε := by
          have := Metric.mem_closedBall.mp hcl; linarith
        exact hball (Metric.mem_ball.mpr hlt) (by simpa using hyV)
    have hO : IsOpen (CompactComplement.ofReal '' C)ᶜ := Or.inr (by
      have heq : CompactComplement.ofReal ⁻¹' (CompactComplement.ofReal '' C)ᶜᶜ = C := by
        ext y
        simp only [mem_preimage, compl_compl, mem_image]
        exact ⟨fun ⟨z, hz, hzy⟩ ↦ CompactComplement.toReal.symm.injective hzy ▸ hz,
          fun hy ↦ ⟨y, hy, rfl⟩⟩
      rw [heq]; exact hCcomp)
    have hxO : x ∈ (CompactComplement.ofReal '' C)ᶜ := by
      rintro ⟨y, hyC, hyx⟩
      have hyr : y = r := by
        have := congrArg CompactComplement.toReal hyx
        simpa [r] using this
      subst hyr
      exact hyC.2 (Metric.mem_ball_self (by positivity))
    have hOK : (CompactComplement.ofReal '' C)ᶜ ⊆ K := by
      intro y hyO hyK
      rcases hyK with ⟨z, ⟨hz1, hz2⟩, rfl⟩
      apply hyO
      exact ⟨z, ⟨Metric.ball_subset_closedBall hz1,
        fun hzb ↦ hz2 (Metric.ball_subset_closedBall hzb)⟩, rfl⟩
    exact ⟨K, mem_of_superset (hO.mem_nhds hxO) hOK, hKV.trans hVU, hKcomp⟩

/-- `OverlappingInterval` has no countable dispersion set: removing any countable set leaves
`[-1, 0) \ D` uncountable and hyperconnected (hence preconnected). -/
theorem overlappingInterval_not_hasCountableDispersionSet :
    ¬HasCountableDispersionSet OverlappingInterval := by
  rintro ⟨D, hDcnt, hDtd⟩
  let S : Set OverlappingInterval := {x | OverlappingInterval.toReal x < 0} \ D
  have hSconn : IsPreconnected S := isPreconnected_of_inter_open fun U V hU hV ⟨x, hxS, hxU⟩
      ⟨y, hyS, hyV⟩ ↦ by
    let m : ℝ := max (OverlappingInterval.toReal x) (OverlappingInterval.toReal y)
    have hm0 : m < 0 := max_lt hxS.1 hyS.1
    have hunc : ¬(Ioo m 0 : Set ℝ).Countable := by
      intro hc
      have hle : Cardinal.mk (Ioo m 0 : Set ℝ) ≤ Cardinal.aleph0 :=
        Cardinal.mk_le_aleph0_iff.mpr hc
      rw [Cardinal.mk_Ioo_real hm0] at hle
      exact Cardinal.aleph0_lt_continuum.not_ge hle
    have hex : ∃ r ∈ Ioo m 0, r ∉ OverlappingInterval.toReal '' D := by
      by_contra! hall
      exact hunc ((hDcnt.image OverlappingInterval.toReal).mono hall)
    obtain ⟨r, hr, hrD⟩ := hex
    let z : OverlappingInterval := OverlappingInterval.toIcc.symm
      ⟨r, by linarith [(OverlappingInterval.toReal_mem x).1,
        le_max_left (OverlappingInterval.toReal x) (OverlappingInterval.toReal y), hr.1],
        by linarith [hr.2]⟩
    have hznotD : z ∉ D := fun hzD ↦ hrD ⟨z, hzD, rfl⟩
    have hzx : ∃ t : I, OverlappingInterval.scale t x = z := by
      have hxneg : OverlappingInterval.toReal x < 0 := hxS.1
      have hrx : OverlappingInterval.toReal x < r :=
        lt_of_le_of_lt (le_max_left _ _) hr.1
      let t : ℝ := r / OverlappingInterval.toReal x
      have ht0 : 0 ≤ t := div_nonneg_of_nonpos (le_of_lt hr.2) (le_of_lt hxneg)
      have ht1 : t ≤ 1 := by
        rw [div_le_iff_of_neg hxneg]; linarith
      refine ⟨⟨t, ht0, ht1⟩, OverlappingInterval.toReal_injective ?_⟩
      change t * OverlappingInterval.toReal x = r
      exact div_mul_cancel₀ r (ne_of_lt hxneg)
    have hzy : ∃ t : I, OverlappingInterval.scale t y = z := by
      have hyneg : OverlappingInterval.toReal y < 0 := hyS.1
      have hry : OverlappingInterval.toReal y < r :=
        lt_of_le_of_lt (le_max_right _ _) hr.1
      let t : ℝ := r / OverlappingInterval.toReal y
      have ht0 : 0 ≤ t := div_nonneg_of_nonpos (le_of_lt hr.2) (le_of_lt hyneg)
      have ht1 : t ≤ 1 := by
        rw [div_le_iff_of_neg hyneg]; linarith
      refine ⟨⟨t, ht0, ht1⟩, OverlappingInterval.toReal_injective ?_⟩
      change t * OverlappingInterval.toReal y = r
      exact div_mul_cancel₀ r (ne_of_lt hyneg)
    obtain ⟨tx, htx⟩ := hzx
    obtain ⟨ty, hty⟩ := hzy
    exact ⟨z, ⟨hr.2, hznotD⟩, htx ▸ OverlappingInterval.scale_mem hU hxU tx,
      hty ▸ OverlappingInterval.scale_mem hV hyV ty⟩
  have hSsub := hDtd S (fun _ hx ↦ hx.2) hSconn
  have hunc : ¬(Ioo (-1 : ℝ) 0).Countable := by
    intro hc
    have hle : Cardinal.mk (Ioo (-1 : ℝ) 0) ≤ Cardinal.aleph0 := Cardinal.mk_le_aleph0_iff.mpr hc
    rw [Cardinal.mk_Ioo_real (by norm_num)] at hle
    exact Cardinal.aleph0_lt_continuum.not_ge hle
  have hsub : Ioo (-1 : ℝ) 0 ⊆ OverlappingInterval.toReal '' (S ∪ D) := by
    intro r hr
    let z : OverlappingInterval := OverlappingInterval.toIcc.symm ⟨r, hr.1.le, by linarith [hr.2]⟩
    refine ⟨z, ?_, rfl⟩
    by_cases hzD : z ∈ D
    · exact Or.inr hzD
    · exact Or.inl ⟨hr.2, hzD⟩
  exact hunc (((hSsub.countable.union hDcnt).image OverlappingInterval.toReal).mono hsub)

/-- `OverlappingInterval` is locally compact: every open set around `x` contains a closed
interval `[a, b]` (which is Euclidean-compact, hence compact) containing a basic open
neighbourhood of `x`. -/
theorem overlappingInterval_locallyCompactSpace : LocallyCompactSpace OverlappingInterval where
  local_compact_nhds x U hU := by
    obtain ⟨V, hVU, hVo, hxV⟩ := mem_nhds_iff.mp hU
    have hb := isTopologicalBasis_of_subbasis (t := OverlappingInterval.instTopologicalSpace)
      (s := OverlappingInterval.subbasis) rfl
    obtain ⟨B, ⟨F, ⟨hFfin, hFsub⟩, rfl⟩, hxB, hBV⟩ := hb.isOpen_iff.mp hVo x hxV
    have hFbounds : ∀ G : Set (Set OverlappingInterval), G.Finite →
        G ⊆ OverlappingInterval.subbasis → x ∈ ⋂₀ G →
        ∃ a b : ℝ, a < 0 ∧ 0 < b ∧ a < OverlappingInterval.toReal x ∧
          OverlappingInterval.toReal x < b ∧
          {y : OverlappingInterval | a < OverlappingInterval.toReal y ∧
            OverlappingInterval.toReal y < b} ⊆ ⋂₀ G := by
      intro G hGfin
      induction G, hGfin using Set.Finite.induction_on with
      | empty =>
        intro _ _
        refine ⟨-2, 2, by norm_num, by norm_num, ?_, ?_, by simp⟩
        · linarith [(OverlappingInterval.toReal_mem x).1]
        · linarith [(OverlappingInterval.toReal_mem x).2]
      | @insert s G hsG _ ih =>
        intro hsub hxins
        have hxG : x ∈ ⋂₀ G := fun t ht ↦ hxins t (mem_insert_of_mem s ht)
        have hxs : x ∈ s := hxins s (mem_insert s G)
        obtain ⟨a, b, ha0, hb0, hax, hxb, hGsub⟩ :=
          ih (fun t ht ↦ hsub (mem_insert_of_mem s ht)) hxG
        rcases hsub (mem_insert s G) with ⟨b', hb'0, rfl⟩ | ⟨a', ha'0, rfl⟩
        · refine ⟨a, min b b', ha0, lt_min hb0 hb'0, hax, lt_min hxb hxs, fun y hy t ht ↦ ?_⟩
          rcases mem_insert_iff.mp ht with rfl | htG
          · exact lt_of_lt_of_le hy.2 (min_le_right _ _)
          · exact hGsub ⟨hy.1, lt_of_lt_of_le hy.2 (min_le_left _ _)⟩ t htG
        · refine ⟨max a a', b, max_lt ha0 ha'0, hb0, max_lt hax hxs, hxb, fun y hy t ht ↦ ?_⟩
          rcases mem_insert_iff.mp ht with rfl | htG
          · exact lt_of_le_of_lt (le_max_right _ _) hy.1
          · exact hGsub ⟨lt_of_le_of_lt (le_max_left _ _) hy.1, hy.2⟩ t htG
    obtain ⟨a, b, ha0, hb0, hax, hxb, hIsub⟩ := hFbounds F hFfin hFsub hxB
    let a' : ℝ := max (-1) ((a + min 0 (OverlappingInterval.toReal x)) / 2)
    let b' : ℝ := min 1 ((b + max 0 (OverlappingInterval.toReal x)) / 2)
    have ha'a : a < a' := lt_of_lt_of_le (by linarith [lt_min ha0 hax]) (le_max_right _ _)
    have hb'b : b' < b := lt_of_le_of_lt (min_le_right _ _) (by linarith [max_lt hb0 hxb])
    let K : Set OverlappingInterval :=
      OverlappingInterval.toIcc.symm '' {p : Icc (-1 : ℝ) 1 | a' ≤ (p : ℝ) ∧ (p : ℝ) ≤ b'}
    have hKcomp : IsCompact K := by
      have hcl : IsClosed {p : Icc (-1 : ℝ) 1 | a' ≤ (p : ℝ) ∧ (p : ℝ) ≤ b'} :=
        (isClosed_le continuous_const continuous_subtypeVal).inter
          (isClosed_le continuous_subtypeVal continuous_const)
      exact hcl.isCompact.image OverlappingInterval.continuous_ofIcc
    have hKU : K ⊆ U := by
      rintro _ ⟨p, ⟨hpa, hpb⟩, rfl⟩
      exact hVU (hBV (hIsub ⟨lt_of_lt_of_le ha'a hpa, lt_of_le_of_lt hpb hb'b⟩))
    let W : Set OverlappingInterval :=
      {y | (a + min 0 (OverlappingInterval.toReal x)) / 2 < OverlappingInterval.toReal y} ∩
      {y | OverlappingInterval.toReal y < (b + max 0 (OverlappingInterval.toReal x)) / 2}
    have hWo : IsOpen W := by
      refine IsOpen.inter ?_ ?_
      · exact isOpen_generateFrom_of_mem (Or.inr
          ⟨_, by linarith [min_le_left 0 (OverlappingInterval.toReal x)], rfl⟩)
      · exact isOpen_generateFrom_of_mem (Or.inl
          ⟨_, by linarith [le_max_left 0 (OverlappingInterval.toReal x)], rfl⟩)
    have hxW : x ∈ W :=
      ⟨by change (a + min 0 (OverlappingInterval.toReal x)) / 2 < OverlappingInterval.toReal x
          linarith [min_le_right 0 (OverlappingInterval.toReal x), hax],
       by change OverlappingInterval.toReal x < (b + max 0 (OverlappingInterval.toReal x)) / 2
          linarith [le_max_right 0 (OverlappingInterval.toReal x), hxb]⟩
    have hWK : W ⊆ K := by
      intro y hyW
      refine ⟨OverlappingInterval.toIcc y, ⟨?_, ?_⟩, rfl⟩
      · exact max_le (OverlappingInterval.toReal_mem y).1 hyW.1.le
      · exact le_min (OverlappingInterval.toReal_mem y).2 hyW.2.le
    exact ⟨K, mem_of_superset (hWo.mem_nhds hxW) hWK, hKU, hKcomp⟩

/-- `InterlockingInterval` has no countable dispersion set: `(1, 2)` is indiscrete, so
removing any countable set leaves an uncountable indiscrete (hence preconnected) subspace. -/
theorem interlockingInterval_not_hasCountableDispersionSet :
    ¬HasCountableDispersionSet InterlockingInterval := by
  rintro ⟨D, hDcnt, hDtd⟩
  let S : Set InterlockingInterval :=
    {x | (1 : ℝ) < InterlockingInterval.toReal x ∧ InterlockingInterval.toReal x < 2} \ D
  have hSconn : IsPreconnected S := isPreconnected_of_inter_open fun U V hU hV ⟨x, hxS, hxU⟩
      ⟨y, hyS, hyV⟩ ↦ by
    have hsep : Inseparable x y :=
      InterlockingInterval.inseparable_of_mem_Ioo (n := 1) one_pos (by simpa using hxS.1.1)
        (by norm_num; exact hxS.1.2) (by simpa using hyS.1.1) (by norm_num; exact hyS.1.2)
    have hxV : x ∈ V := by
      have hnhds : V ∈ 𝓝 x := hsep.nhds_eq ▸ hV.mem_nhds hyV
      exact mem_of_mem_nhds hnhds
    exact ⟨x, hxS, hxU, hxV⟩
  have hSsub := hDtd S (fun _ hx ↦ hx.2) hSconn
  have hunc : ¬(Ioo (1 : ℝ) 2).Countable := by
    intro hc
    have hle : Cardinal.mk (Ioo (1 : ℝ) 2) ≤ Cardinal.aleph0 := Cardinal.mk_le_aleph0_iff.mpr hc
    rw [Cardinal.mk_Ioo_real (by norm_num)] at hle
    exact Cardinal.aleph0_lt_continuum.not_ge hle
  have hsub : Ioo (1 : ℝ) 2 ⊆ InterlockingInterval.toReal '' (S ∪ D) := by
    intro r hr
    let z : InterlockingInterval := InterlockingInterval.mk r 1 (by simpa using hr.1)
      (by norm_num; exact hr.2)
    refine ⟨z, ?_, rfl⟩
    by_cases hzD : z ∈ D
    · exact Or.inr hzD
    · exact Or.inl ⟨hr, hzD⟩
  exact hunc (((hSsub.countable.union hDcnt).image InterlockingInterval.toReal).mono hsub)

/-- `ModifiedTelophase` has a countable dispersion set: removing the two points at infinity
and all nonnegative rational points leaves the nonnegative irrationals, which are totally
disconnected. -/
theorem modifiedTelophase_hasCountableDispersionSet :
    HasCountableDispersionSet ModifiedTelophase where
  exists_set := by
    let D : Set ModifiedTelophase :=
      {ModifiedTelophase.top false, ModifiedTelophase.top true} ∪
        (fun q : ℚ ↦ ModifiedTelophase.emb (Real.toNNReal q)) '' univ
    refine ⟨D, ?_, ?_⟩
    · exact ((countable_singleton _).union (countable_singleton _)).union
        ((countable_univ).image _)
    · intro s hsD hsconn x hx y hy
      by_contra hne
      have hxemb : ∃ a : NNReal, x = ModifiedTelophase.emb a := by
        rcases ModifiedTelophase.eq_top_or_eq_emb x with ⟨i, rfl⟩ | h
        · exfalso; apply hsD hx; cases i <;> simp [D]
        · exact h
      have hyemb : ∃ b : NNReal, y = ModifiedTelophase.emb b := by
        rcases ModifiedTelophase.eq_top_or_eq_emb y with ⟨i, rfl⟩ | h
        · exfalso; apply hsD hy; cases i <;> simp [D]
        · exact h
      obtain ⟨a, rfl⟩ := hxemb
      obtain ⟨b, rfl⟩ := hyemb
      have hab : (a : ℝ) ≠ (b : ℝ) := fun h ↦ hne (congrArg ModifiedTelophase.emb (NNReal.eq h))
      have hcontra : ∀ (a b : NNReal), ModifiedTelophase.emb a ∈ s →
          ModifiedTelophase.emb b ∈ s → (a : ℝ) < (b : ℝ) → False := fun a b hx hy hlt ↦ by
        obtain ⟨q, haq, hqb⟩ := exists_rat_btwn hlt
        have hqnn : (0 : ℝ) ≤ (q : ℝ) := le_trans a.coe_nonneg haq.le
        let q' : ENNReal := (Real.toNNReal q : ENNReal)
        let U : Set ModifiedTelophase := ModifiedTelophase.coord ⁻¹' Iio q'
        let V : Set ModifiedTelophase := ModifiedTelophase.coord ⁻¹' Ioi q'
        have hUo : IsOpen U := isOpen_Iio.preimage ModifiedTelophase.continuous_coord
        have hVo : IsOpen V := isOpen_Ioi.preimage ModifiedTelophase.continuous_coord
        have hcov : s ⊆ U ∪ V := by
          intro z hz
          have hzne : ModifiedTelophase.coord z ≠ q' := by
            intro hcz
            rcases ModifiedTelophase.eq_top_or_eq_emb z with ⟨i, rfl⟩ | ⟨c, rfl⟩
            · exact hsD hz (by cases i <;> simp [D])
            · apply hsD hz
              refine Or.inr ⟨q, mem_univ _, ?_⟩
              have hc : c = Real.toNNReal q := by
                have : (c : ENNReal) = (Real.toNNReal q : ENNReal) := hcz
                exact ENNReal.coe_inj.mp this
              exact congrArg ModifiedTelophase.emb hc.symm
          rcases lt_or_gt_of_ne hzne with h | h
          · exact Or.inl h
          · exact Or.inr h
        have hsu : (s ∩ U).Nonempty := ⟨ModifiedTelophase.emb a, hx, by
          change (a : ENNReal) < (Real.toNNReal q : ENNReal)
          rw [ENNReal.coe_lt_coe]
          exact_mod_cast (by rwa [Real.coe_toNNReal _ hqnn] : (a : ℝ) < (Real.toNNReal q : ℝ))⟩
        have hsv : (s ∩ V).Nonempty := ⟨ModifiedTelophase.emb b, hy, by
          change (Real.toNNReal q : ENNReal) < (b : ENNReal)
          rw [ENNReal.coe_lt_coe]
          exact_mod_cast (by rwa [Real.coe_toNNReal _ hqnn] : (Real.toNNReal q : ℝ) < (b : ℝ))⟩
        obtain ⟨z, _, hzU, hzV⟩ := hsconn U V hUo hVo hcov hsu hsv
        exact lt_asymm (show ModifiedTelophase.coord z < q' from hzU)
          (show q' < ModifiedTelophase.coord z from hzV)
      rcases lt_or_gt_of_ne hab with hlt | hlt
      · exact hcontra a b hx hy hlt
      · exact hcontra b a hy hx hlt

/-- `CountableComplementExtension` is not countably tight: `0` lies in the closure of
`ℝ \ {0}`, whereas every countable subset is closed. -/
theorem countableComplementExtension_not_countablyTightSpace :
    ¬CountablyTightSpace CountableComplementExtension := by
  intro hct
  let z0 : CountableComplementExtension := CountableComplementExtension.toReal.symm 0
  let A : Set CountableComplementExtension := {z0}ᶜ
  have hcl : z0 ∈ closure A := by
    rw [mem_closure_iff]
    intro U hUo hzU
    obtain ⟨V, hVo, C, hCcnt, rfl⟩ := CountableComplementExtension.isOpen_iff.mp hUo
    have hVne : V.Nonempty := ⟨0, hzU.1⟩
    have hunc : ¬V.Countable := fun hc ↦ by
      have hemp :=
        CountableComplementExtension.eq_empty_of_isOpen_of_subset_countable hVo hc subset_rfl
      exact hVne.ne_empty hemp
    have hex : ∃ r ∈ V, r ∉ C ∪ {0} := by
      by_contra! hall
      exact hunc ((hCcnt.union (countable_singleton 0)).mono hall)
    obtain ⟨r, hrV, hrnot⟩ := hex
    refine ⟨CountableComplementExtension.toReal.symm r, ⟨hrV, fun h ↦ hrnot (Or.inl h)⟩,
      fun h ↦ hrnot (Or.inr (congrArg CountableComplementExtension.toReal h))⟩
  obtain ⟨C, hCA, hCcnt, hzC⟩ := hct.out A z0 hcl
  have hopen : IsOpen Cᶜ := by
    rw [CountableComplementExtension.isOpen_iff]
    refine ⟨univ, isOpen_univ, CountableComplementExtension.toReal '' C, hCcnt.image _, ?_⟩
    ext x
    simp
  have hz0C : z0 ∈ Cᶜ := fun h ↦ hCA h rfl
  obtain ⟨y, hy1, hy2⟩ := mem_closure_iff.mp hzC Cᶜ hopen hz0C
  exact hy1 hy2

/-- `CountableComplementExtension` has a countable dispersion set: removing `ℚ` leaves the
irrationals, which are totally disconnected since the topology is finer than the Euclidean
topology. -/
theorem countableComplementExtension_hasCountableDispersionSet :
    HasCountableDispersionSet CountableComplementExtension where
  exists_set := by
    let D : Set CountableComplementExtension :=
      CountableComplementExtension.toReal.symm '' (range ((↑) : ℚ → ℝ))
    refine ⟨D, (countable_range _).image _, ?_⟩
    intro s hsD hsconn x hx y hy
    by_contra hne
    have hcont : Continuous CountableComplementExtension.toReal :=
      continuous_iff_le_induced.mpr (induced_mono inf_le_left)
    have hxy : CountableComplementExtension.toReal x ≠ CountableComplementExtension.toReal y :=
      fun h ↦ hne (CountableComplementExtension.toReal.injective h)
    wlog hlt : CountableComplementExtension.toReal x < CountableComplementExtension.toReal y
        generalizing x y
    · exact this hy hx (Ne.symm hne) (Ne.symm hxy)
        (lt_of_le_of_ne (not_lt.mp hlt) (Ne.symm hxy))
    obtain ⟨q, hxq, hqy⟩ := exists_rat_btwn hlt
    let U : Set CountableComplementExtension :=
      CountableComplementExtension.toReal ⁻¹' Iio (q : ℝ)
    let V : Set CountableComplementExtension :=
      CountableComplementExtension.toReal ⁻¹' Ioi (q : ℝ)
    have hUo : IsOpen U := isOpen_Iio.preimage hcont
    have hVo : IsOpen V := isOpen_Ioi.preimage hcont
    have hcov : s ⊆ U ∪ V := by
      intro z hz
      have hzne : CountableComplementExtension.toReal z ≠ (q : ℝ) := fun h ↦
        hsD hz ⟨q, ⟨q, rfl⟩, CountableComplementExtension.toReal.injective (by simpa using h.symm)⟩
      rcases lt_or_gt_of_ne hzne with h | h
      · exact Or.inl h
      · exact Or.inr h
    obtain ⟨z, _, hzU, hzV⟩ := hsconn U V hUo hVo hcov ⟨x, hx, hxq⟩ ⟨y, hy, hqy⟩
    exact lt_asymm hzU hzV

/-! ### Batch 3: WeakHilbert, FortissimoSierpinski, TopologistsSineCurveChain, TychonoffCorkscrew,
DeletedTychonoffCorkscrew, UniformConeCorkscrew, ThomasCorkscrew, DeletedOrdinalSquare,
DeletedDieudonnePlank, CohenModifiedPlank -/

/-- `OnePoint OmegaOne` is not countably tight: `∞` lies in the closure of `OmegaOne`,
but every countable subset of `OmegaOne` is bounded. -/
theorem not_countablyTightSpace_onePoint_omegaOne : ¬CountablyTightSpace (OnePoint OmegaOne) := by
  intro hct
  let A : Set (OnePoint OmegaOne) := range OnePoint.some
  have hcl : (OnePoint.infty : OnePoint OmegaOne) ∈ closure A := by
    rw [mem_closure_iff_nhds]
    intro U hU
    rw [OnePoint.nhds_infty_eq] at hU
    obtain ⟨K, ⟨_, hKcomp⟩, hKU⟩ := Filter.hasBasis_coclosedCompact.mem_iff.mp hU.1
    obtain ⟨α, hα⟩ := omegaOne_exists_gt_of_isCompact hKcomp
    exact ⟨OnePoint.some α, hKU (fun hK ↦ (hα α hK).not_ge le_rfl), ⟨α, rfl⟩⟩
  obtain ⟨C, hCA, hCcnt, hinfC⟩ := hct.out A OnePoint.infty hcl
  have hS : (OnePoint.some ⁻¹' C).Countable := hCcnt.preimage OnePoint.coe_injective
  obtain ⟨β, hβ⟩ := omegaOne_exists_gt_of_countable hS
  let W : Set (OnePoint OmegaOne) := (OnePoint.some '' Iic β)ᶜ
  have hWnhds : W ∈ 𝓝 (OnePoint.infty : OnePoint OmegaOne) := by
    rw [OnePoint.nhds_infty_eq]
    refine ⟨?_, ?_⟩
    · refine Filter.hasBasis_coclosedCompact.mem_iff.mpr
        ⟨Iic β, ⟨isClosed_Iic, OmegaOne.isCompact_Iic β⟩, ?_⟩
      intro α hα ⟨γ, hγ, heq⟩
      exact hα (OnePoint.coe_injective heq ▸ hγ)
    · rintro ⟨γ, _, heq⟩
      exact OnePoint.coe_ne_infty γ heq
  obtain ⟨x, hxW, hxC⟩ := mem_closure_iff_nhds.mp hinfC W hWnhds
  obtain ⟨α, rfl⟩ := hCA hxC
  exact hxW ⟨α, (hβ α hxC).le, rfl⟩

/-- `WeakHilbert.Space` has no countable dispersion set: parallel lines in a 2-dimensional
subspace are uncountably many pairwise disjoint nondegenerate connected sets. -/
theorem weakHilbert_not_hasCountableDispersionSet :
    ¬HasCountableDispersionSet WeakHilbert.Space := by
  have : Uncountable ℝ := by
    rw [← Cardinal.aleph0_lt_mk_iff, Cardinal.mk_real]
    exact Cardinal.aleph0_lt_continuum
  let line (r : ℝ) (t : ℝ) : WeakHilbert.Space :=
    toWeakSpace ℝ WeakHilbert.H (r • WeakHilbert.coords 0 + t • WeakHilbert.coords 1)
  have hcont : ∀ r : ℝ, Continuous (line r) := fun r ↦ by
    apply WeakSpace.continuous_of_continuous_eval
    intro f
    have heq : (fun t : ℝ ↦ f ((toWeakSpace ℝ WeakHilbert.H).symm (line r t))) =
        fun t : ℝ ↦ r * f (WeakHilbert.coords 0) + t * f (WeakHilbert.coords 1) := by
      ext t
      simp [line, map_add, map_smul]
    change Continuous (fun t : ℝ ↦ f ((toWeakSpace ℝ WeakHilbert.H).symm (line r t)))
    rw [heq]
    fun_prop
  refine not_hasCountableDispersionSet_of_disjoint_preconnected
    (fun r : ℝ ↦ line r '' univ) ?_ ?_ ?_
  · intro r₁ r₂ hne
    rw [Set.disjoint_left]
    rintro _ ⟨t₁, _, rfl⟩ ⟨t₂, _, heq⟩
    have h1 := congrArg (fun x : WeakHilbert.Space ↦
      @inner ℝ WeakHilbert.H _ ((toWeakSpace ℝ WeakHilbert.H).symm x) (WeakHilbert.coords 0)) heq
    have h00 : @inner ℝ WeakHilbert.H _ (WeakHilbert.coords 0) (WeakHilbert.coords 0) = 1 := by
      rw [real_inner_self_eq_norm_sq, WeakHilbert.coords.orthonormal.1 0]; norm_num
    have h10 : @inner ℝ WeakHilbert.H _ (WeakHilbert.coords 1) (WeakHilbert.coords 0) = 0 :=
      WeakHilbert.coords.orthonormal.2 (by decide)
    simp only [line, LinearEquiv.symm_apply_apply, inner_add_left,
      inner_smul_left, starRingEnd_apply, star_trivial, h00, h10, mul_one, mul_zero,
      add_zero] at h1
    exact hne h1.symm
  · intro r
    exact isPreconnected_univ.image _ (hcont r).continuousOn
  · intro r hsub
    have h1 : line r 0 ∈ line r '' univ := ⟨0, mem_univ _, rfl⟩
    have h2 : line r 1 ∈ line r '' univ := ⟨1, mem_univ _, rfl⟩
    have heq := congrArg (fun x : WeakHilbert.Space ↦
      @inner ℝ WeakHilbert.H _ ((toWeakSpace ℝ WeakHilbert.H).symm x) (WeakHilbert.coords 1))
      (hsub h1 h2)
    have h01 : @inner ℝ WeakHilbert.H _ (WeakHilbert.coords 0) (WeakHilbert.coords 1) = 0 :=
      WeakHilbert.coords.orthonormal.2 (by decide)
    have h11 : @inner ℝ WeakHilbert.H _ (WeakHilbert.coords 1) (WeakHilbert.coords 1) = 1 := by
      rw [real_inner_self_eq_norm_sq, WeakHilbert.coords.orthonormal.1 1]; norm_num
    simp only [line, LinearEquiv.symm_apply_apply, inner_add_left,
      inner_smul_left, starRingEnd_apply, star_trivial, h01, h11, mul_one, mul_zero,
      zero_add] at heq
    norm_num at heq

/-- `WeakHilbert.Space` is countably tight (Kaplansky's theorem for separable Hilbert space):
for each `n`, the norm-open sets `{(y₁, …, yₙ) ∈ Hⁿ | ∀ i, |⟨a - x, yᵢ⟩| < 1}` cover the
second-countable space `Hⁿ`, yielding a countable subcover. -/
theorem weakHilbert_countablyTightSpace : CountablyTightSpace WeakHilbert.Space where
  out A x hx := by
    have hsepH : SeparableSpace WeakHilbert.H := by
      -- Dense union of finite-dimensional blocks
      have hd : Dense (⋃ n, (WeakHilbert.block n : Set WeakHilbert.H)) := by
        intro v
        apply mem_closure_of_tendsto (WeakHilbert.coords.hasSum_repr v).tendsto_sum_nat
        refine Eventually.of_forall fun n ↦ mem_iUnion.mpr ⟨n, ?_⟩
        apply Submodule.sum_mem
        intro i hi
        exact (WeakHilbert.block n).smul_mem _
          (Submodule.subset_span ⟨⟨i, Finset.mem_range.mp hi⟩, rfl⟩)
      exact hd.isSeparable_iff.mp (isSeparable_iUnion.mpr fun n ↦ by
        have : SeparableSpace (WeakHilbert.block n : Set WeakHilbert.H) := by
          change SeparableSpace (WeakHilbert.block n)
          infer_instance
        exact IsSeparable.of_subtype _)
    have h2H : SecondCountableTopology WeakHilbert.H :=
      UniformSpace.secondCountable_of_separable WeakHilbert.H
    let x₀ : WeakHilbert.H := (toWeakSpace ℝ WeakHilbert.H).symm x
    have hcov : ∀ n : ℕ, ∃ C : Set WeakHilbert.Space, C ⊆ A ∧ C.Countable ∧
        ∀ y : Fin n → WeakHilbert.H, ∃ a ∈ C,
          ∀ i : Fin n,
            |@inner ℝ WeakHilbert.H _ ((toWeakSpace ℝ WeakHilbert.H).symm a - x₀) (y i)| < 1 := by
      intro n
      let U (a : A) : Set (Fin n → WeakHilbert.H) :=
        {y | ∀ i : Fin n,
          |@inner ℝ WeakHilbert.H _ ((toWeakSpace ℝ WeakHilbert.H).symm a.val - x₀) (y i)| < 1}
      have hUo : ∀ a : A, IsOpen (U a) := fun a ↦ by
        have heq : U a = ⋂ i : Fin n,
            {y : Fin n → WeakHilbert.H |
              |@inner ℝ WeakHilbert.H _
                ((toWeakSpace ℝ WeakHilbert.H).symm a.val - x₀) (y i)| < 1} := by
          ext y; simp [U]
        rw [heq]
        refine isOpen_iInter_of_finite fun i ↦ ?_
        have hcont : Continuous (fun y : Fin n → WeakHilbert.H ↦
            |@inner ℝ WeakHilbert.H _ ((toWeakSpace ℝ WeakHilbert.H).symm a.val - x₀) (y i)|) := by
          fun_prop
        exact isOpen_lt hcont continuous_const
      have hUcov : (univ : Set (Fin n → WeakHilbert.H)) ⊆ ⋃ a : A, U a := by
        intro y _
        let V : Set WeakHilbert.Space := ⋂ i : Fin n,
          {z : WeakHilbert.Space |
            |@inner ℝ WeakHilbert.H _ ((toWeakSpace ℝ WeakHilbert.H).symm z - x₀) (y i)| < 1}
        have hVo : IsOpen V := by
          refine isOpen_iInter_of_finite fun i ↦ ?_
          have hpair : Continuous (fun z : WeakHilbert.Space ↦
              @inner ℝ WeakHilbert.H _ ((toWeakSpace ℝ WeakHilbert.H).symm z) (y i)) := by
            have heq : (fun z : WeakHilbert.Space ↦
                @inner ℝ WeakHilbert.H _ ((toWeakSpace ℝ WeakHilbert.H).symm z) (y i)) =
                fun z ↦ WeakSpace.pairing ℝ WeakHilbert.H z
                  (InnerProductSpace.toDual ℝ WeakHilbert.H (y i)) := by
              ext z; exact real_inner_comm _ _
            rw [heq]
            exact LinearMap.IsWeak.continuous_eval (WeakSpace.pairing ℝ WeakHilbert.H)
              (InnerProductSpace.toDual ℝ WeakHilbert.H (y i))
          have hsub : Continuous (fun z : WeakHilbert.Space ↦
              |@inner ℝ WeakHilbert.H _ ((toWeakSpace ℝ WeakHilbert.H).symm z - x₀) (y i)|) := by
            have heq : (fun z : WeakHilbert.Space ↦
                |@inner ℝ WeakHilbert.H _ ((toWeakSpace ℝ WeakHilbert.H).symm z - x₀) (y i)|) =
                fun z ↦ |@inner ℝ WeakHilbert.H _ ((toWeakSpace ℝ WeakHilbert.H).symm z) (y i) -
                  @inner ℝ WeakHilbert.H _ x₀ (y i)| := by
              ext z; rw [inner_sub_left]
            rw [heq]
            fun_prop
          exact isOpen_lt hsub continuous_const
        have hxV : x ∈ V := by
          simp [V, x₀]
        obtain ⟨a, haV, haA⟩ := mem_closure_iff.mp hx V hVo hxV
        exact mem_iUnion.mpr ⟨⟨a, haA⟩, fun i ↦ mem_iInter.mp haV i⟩
      obtain ⟨t, htcnt, htcov⟩ := TopologicalSpace.isOpen_iUnion_countable U hUo
      refine ⟨Subtype.val '' t, ?_, htcnt.image _, fun y ↦ ?_⟩
      · rintro _ ⟨a, _, rfl⟩; exact a.property
      · have hy : y ∈ ⋃ a ∈ t, U a := by
          rw [htcov]; exact hUcov (mem_univ y)
        obtain ⟨a, hat, haU⟩ := mem_iUnion₂.mp hy
        exact ⟨a.val, ⟨a, hat, rfl⟩, haU⟩
    choose C hCA hCcnt hCcov using hcov
    refine ⟨⋃ n : ℕ, C n, iUnion_subset hCA, countable_iUnion hCcnt, ?_⟩
    -- Use `WeakDual` / `WeakSpace` neighbourhood characterization via `riesz`
    rw [mem_closure_iff_nhds]
    intro W hW
    change W ∈ @nhds WeakHilbert.Space
      (induced (fun z f ↦ WeakSpace.pairing ℝ WeakHilbert.H z f) inferInstance) x at hW
    rw [nhds_induced, Filter.mem_comap] at hW
    obtain ⟨U, hU, hUW⟩ := hW
    obtain ⟨U', hU'U, hU'o, hxU'⟩ := mem_nhds_iff.mp hU
    obtain ⟨F, V, hV, hFV⟩ := isOpen_pi_iff.mp hU'o _ hxU'
    classical
    let n := Fintype.card ↥F
    let e : Fin n ≃ F := (Fintype.equivFin F).symm
    have hε : ∀ i : Fin n, ∃ ε > 0,
        Metric.ball (WeakSpace.pairing ℝ WeakHilbert.H x (e i).val) ε ⊆ V (e i).val :=
      fun i ↦ Metric.mem_nhds_iff.mp
        ((hV (e i).val (e i).property).1.mem_nhds (hV (e i).val (e i).property).2)
    choose ε hεpos hεV using hε
    let y : Fin n → WeakHilbert.H :=
      fun i ↦ (ε i)⁻¹ • (InnerProductSpace.toDual ℝ WeakHilbert.H).symm (e i).val
    obtain ⟨a, haC, ha⟩ := hCcov n y
    refine ⟨a, hUW (hU'U (hFV fun f hf ↦ ?_)), mem_iUnion.mpr ⟨n, haC⟩⟩
    let i : Fin n := e.symm ⟨f, hf⟩
    have hei : (e i).val = f := by simp [i]
    rw [← hei]
    apply hεV i
    rw [Metric.mem_ball, Real.dist_eq]
    have hinner := ha i
    have hlin : @inner ℝ WeakHilbert.H _ ((toWeakSpace ℝ WeakHilbert.H).symm a - x₀) (y i) =
        (ε i)⁻¹ * (WeakSpace.pairing ℝ WeakHilbert.H a (e i).val -
          WeakSpace.pairing ℝ WeakHilbert.H x (e i).val) := by
      simp only [y, inner_smul_right, inner_sub_left]
      congr 1
      have h1 : @inner ℝ WeakHilbert.H _ ((toWeakSpace ℝ WeakHilbert.H).symm a)
          ((InnerProductSpace.toDual ℝ WeakHilbert.H).symm (e i).val) =
          WeakSpace.pairing ℝ WeakHilbert.H a (e i).val := by
        rw [real_inner_comm]
        exact InnerProductSpace.toDual_symm_apply
      have h2 : @inner ℝ WeakHilbert.H _ x₀
          ((InnerProductSpace.toDual ℝ WeakHilbert.H).symm (e i).val) =
          WeakSpace.pairing ℝ WeakHilbert.H x (e i).val := by
        rw [real_inner_comm]
        exact InnerProductSpace.toDual_symm_apply
      rw [h1, h2]
    rw [hlin, abs_mul, abs_of_pos (inv_pos.mpr (hεpos i))] at hinner
    exact (inv_mul_lt_iff₀ (hεpos i)).mp hinner |> fun h ↦ by linarith

/-- `FortissimoSierpinski` has a countable dispersion set: deleting `{p}` leaves a discrete
(hence totally disconnected) subspace. -/
theorem fortissimoSierpinski_hasCountableDispersionSet :
    HasCountableDispersionSet FortissimoSierpinski where
  exists_set := by
    refine ⟨{FortissimoSierpinski.p}, countable_singleton _, fun s hs hconn x hx y hy ↦ ?_⟩
    by_contra hne
    have hxnp : x ≠ FortissimoSierpinski.p := fun h ↦ hs hx (h ▸ rfl)
    have hynp : y ≠ FortissimoSierpinski.p := fun h ↦ hs hy (h ▸ rfl)
    have hsplit : ∀ z ∈ s, z ≠ FortissimoSierpinski.q → z ≠ FortissimoSierpinski.p →
        ∀ w ∈ s, w ≠ z → False := fun z hz hzq hzp w hw hwz ↦ by
      have hUo : IsOpen ({z} : Set FortissimoSierpinski) :=
        FortissimoSierpinski.isOpen_of_p_notMem (fun h ↦ hzp h.symm)
      have hVo : IsOpen ({z}ᶜ : Set FortissimoSierpinski) := by
        rw [FortissimoSierpinski.isOpen_iff]
        intro _
        refine ⟨fun h ↦ hzq h.symm, ?_⟩
        have hsub : {a : OmegaOne | FortissimoSierpinski.pt a ∉ ({z}ᶜ : Set FortissimoSierpinski)} ⊆
            FortissimoSierpinski.pt ⁻¹' {z} := fun a ha ↦ by simpa using ha
        exact ((countable_singleton z).preimage fun _ _ h ↦ FortissimoSierpinski.pt.inj h).mono hsub
      obtain ⟨u, _, hu1, hu2⟩ := hconn {z} {z}ᶜ hUo hVo (by simp) ⟨z, hz, rfl⟩ ⟨w, hw, hwz⟩
      exact hu2 hu1
    by_cases hxq : x = FortissimoSierpinski.q
    · exact hsplit y hy (fun h ↦ hne (hxq.trans h.symm)) hynp x hx hne
    · exact hsplit x hx hxq hxnp y hy (Ne.symm hne)

/-- `FortissimoSierpinski` is not countably tight: `p` lies in the closure of `{pt a | a : ω₁}`,
but every countable subset of `{pt a | a : ω₁}` is closed. -/
theorem fortissimoSierpinski_not_countablyTightSpace :
    ¬CountablyTightSpace FortissimoSierpinski := by
  intro hct
  let A : Set FortissimoSierpinski := range FortissimoSierpinski.pt
  have hcl : FortissimoSierpinski.p ∈ closure A := by
    rw [mem_closure_iff]
    intro U hUo hpU
    have hcnt : {a : OmegaOne | FortissimoSierpinski.pt a ∉ U}.Countable :=
      (FortissimoSierpinski.isOpen_iff.mp hUo hpU).2
    have hex : ∃ a : OmegaOne, FortissimoSierpinski.pt a ∈ U := by
      by_contra! hall
      have huniv : (univ : Set OmegaOne).Countable := hcnt.mono fun a _ ↦ hall a
      have : Countable OmegaOne := countable_univ_iff.mp huniv
      exact not_countable_iff.mpr uncountable_omegaOne this
    obtain ⟨a, haU⟩ := hex
    exact ⟨FortissimoSierpinski.pt a, haU, ⟨a, rfl⟩⟩
  obtain ⟨C, hCA, hCcnt, hpC⟩ := hct.out A FortissimoSierpinski.p hcl
  have hopen : IsOpen Cᶜ := by
    rw [FortissimoSierpinski.isOpen_iff]
    intro _
    refine ⟨fun hqC ↦ ?_, ?_⟩
    · obtain ⟨a, ha⟩ := hCA hqC
      cases ha
    · have heq : {a : OmegaOne | FortissimoSierpinski.pt a ∉ Cᶜ} =
          FortissimoSierpinski.pt ⁻¹' C := by ext a; simp
      rw [heq]
      exact hCcnt.preimage fun _ _ h ↦ FortissimoSierpinski.pt.inj h
  have hpnotC : FortissimoSierpinski.p ∈ Cᶜ := fun hp ↦ by
    obtain ⟨a, ha⟩ := hCA hp
    cases ha
  obtain ⟨y, hy1, hy2⟩ := mem_closure_iff.mp hpC Cᶜ hopen hpnotC
  exact hy1 hy2

/-- `TychonoffCorkscrew.Space` is not countably tight: it contains a closed copy of
`DeletedTychonoffPlank`, which contains `OnePoint OmegaOne` as row `0`. -/
theorem tychonoffCorkscrew_not_countablyTightSpace :
    ¬CountablyTightSpace TychonoffCorkscrew.Space := by
  let f : OnePoint OmegaOne → DeletedTychonoffPlank := fun a ↦ DeletedTychonoffPlank.mkNat a 0
  have hf : IsEmbedding f :=
    IsEmbedding.of_comp (DeletedTychonoffPlank.continuous_mkNat 0)
      (continuous_fst.comp continuous_subtypeVal) IsEmbedding.id
  exact not_countablyTightSpace_of_isInducing
    ((TychonoffCorkscrew.closedEmbedding_chart 0).isEmbedding.comp hf).isInducing
    not_countablyTightSpace_onePoint_omegaOne

/-- `TychonoffCorkscrew.Space` is not sequentially discrete: the column at `⊥` in quadrant `0`
is a non-eventually-constant convergent sequence. -/
theorem tychonoffCorkscrew_not_sequentiallyDiscreteSpace :
    ¬SequentiallyDiscreteSpace TychonoffCorkscrew.Space := by
  intro hsd
  let u : ℕ → TychonoffCorkscrew.Space :=
    fun k ↦ TychonoffCorkscrew.gluing.chart 0 (DeletedTychonoffPlank.mkCoe ⊥ (k : OnePoint ℕ))
  let lim : TychonoffCorkscrew.Space :=
    TychonoffCorkscrew.gluing.chart 0 (DeletedTychonoffPlank.mkCoe ⊥ OnePoint.infty)
  have htend : Tendsto u atTop (𝓝 lim) :=
    ((TychonoffCorkscrew.gluing.continuous_chart 0).comp
      (DeletedTychonoffPlank.continuous_mkCoe.comp
        (continuous_const.prodMk continuous_id))).tendsto OnePoint.infty |>.comp
      TychonoffPlank.tendsto_coe_nat_infty
  obtain ⟨N, hN⟩ := Filter.eventually_atTop.mp (hsd.eventually_eq_of_tendsto u lim htend)
  have heq := (TychonoffCorkscrew.closedEmbedding_chart 0).injective (hN N le_rfl)
  have h2 := congrArg (fun p : DeletedTychonoffPlank ↦ p.val.2) heq
  exact OnePoint.coe_ne_infty N h2

/-- `TychonoffCorkscrew.Space` is not anticompact: the compact column `OnePoint ℕ` in quadrant `0`
is infinite. -/
theorem tychonoffCorkscrew_not_anticompactSpace :
    ¬AnticompactSpace TychonoffCorkscrew.Space := by
  intro ha
  let g : OnePoint ℕ → TychonoffCorkscrew.Space :=
    fun k ↦ TychonoffCorkscrew.gluing.chart 0 (DeletedTychonoffPlank.mkCoe ⊥ k)
  have hcont : Continuous g :=
    (TychonoffCorkscrew.gluing.continuous_chart 0).comp
      (DeletedTychonoffPlank.continuous_mkCoe.comp (continuous_const.prodMk continuous_id))
  have hinj : Injective g := fun a b h ↦ by
    have h1 := (TychonoffCorkscrew.closedEmbedding_chart 0).injective h
    exact congrArg (fun p : DeletedTychonoffPlank ↦ p.val.2) h1
  have hfin : (range g).Finite := ha.finite_of_isCompact (range g) (isCompact_range hcont)
  have hinf : (range g).Infinite := Set.infinite_range_of_injective hinj
  exact hinf hfin

/-- `DeletedTychonoffCorkscrew.Space` is not countably tight. -/
theorem deletedTychonoffCorkscrew_not_countablyTightSpace :
    ¬CountablyTightSpace DeletedTychonoffCorkscrew.Space := by
  let f : OnePoint OmegaOne → DeletedTychonoffPlank := fun a ↦ DeletedTychonoffPlank.mkNat a 0
  have hf : IsEmbedding f :=
    IsEmbedding.of_comp (DeletedTychonoffPlank.continuous_mkNat 0)
      (continuous_fst.comp continuous_subtypeVal) IsEmbedding.id
  exact not_countablyTightSpace_of_isInducing
    ((DeletedTychonoffCorkscrew.closedEmbedding_chart 0).isEmbedding.comp hf).isInducing
    not_countablyTightSpace_onePoint_omegaOne

/-- `DeletedTychonoffCorkscrew.Space` is not sequentially discrete. -/
theorem deletedTychonoffCorkscrew_not_sequentiallyDiscreteSpace :
    ¬SequentiallyDiscreteSpace DeletedTychonoffCorkscrew.Space := by
  intro hsd
  let u : ℕ → DeletedTychonoffCorkscrew.Space :=
    fun k ↦ DeletedTychonoffCorkscrew.chart 0 (DeletedTychonoffPlank.mkCoe ⊥ (k : OnePoint ℕ))
  let lim : DeletedTychonoffCorkscrew.Space :=
    DeletedTychonoffCorkscrew.chart 0 (DeletedTychonoffPlank.mkCoe ⊥ OnePoint.infty)
  have htend : Tendsto u atTop (𝓝 lim) :=
    ((DeletedTychonoffCorkscrew.closedEmbedding_chart 0).continuous.comp
      (DeletedTychonoffPlank.continuous_mkCoe.comp
        (continuous_const.prodMk continuous_id))).tendsto OnePoint.infty |>.comp
      TychonoffPlank.tendsto_coe_nat_infty
  obtain ⟨N, hN⟩ := Filter.eventually_atTop.mp (hsd.eventually_eq_of_tendsto u lim htend)
  have heq := (DeletedTychonoffCorkscrew.closedEmbedding_chart 0).injective (hN N le_rfl)
  have h2 := congrArg (fun p : DeletedTychonoffPlank ↦ p.val.2) heq
  exact OnePoint.coe_ne_infty N h2

/-- `DeletedTychonoffCorkscrew.Space` is not anticompact. -/
theorem deletedTychonoffCorkscrew_not_anticompactSpace :
    ¬AnticompactSpace DeletedTychonoffCorkscrew.Space := by
  intro ha
  let g : OnePoint ℕ → DeletedTychonoffCorkscrew.Space :=
    fun k ↦ DeletedTychonoffCorkscrew.chart 0 (DeletedTychonoffPlank.mkCoe ⊥ k)
  have hcont : Continuous g :=
    (DeletedTychonoffCorkscrew.closedEmbedding_chart 0).continuous.comp
      (DeletedTychonoffPlank.continuous_mkCoe.comp (continuous_const.prodMk continuous_id))
  have hinj : Injective g := fun a b h ↦ by
    have h1 := (DeletedTychonoffCorkscrew.closedEmbedding_chart 0).injective h
    exact congrArg (fun p : DeletedTychonoffPlank ↦ p.val.2) h1
  have hfin : (range g).Finite := ha.finite_of_isCompact (range g) (isCompact_range hcont)
  have hinf : (range g).Infinite := Set.infinite_range_of_injective hinj
  exact hinf hfin

/-- `UniformConeCorkscrew.Space` is not countably tight. -/
theorem uniformConeCorkscrew_not_countablyTightSpace :
    ¬CountablyTightSpace UniformConeCorkscrew.Space :=
  not_countablyTightSpace_of_isInducing UniformCone.isEmbedding_base.isInducing
    tychonoffCorkscrew_not_countablyTightSpace

/-- `UniformConeCorkscrew.Space` has no countable dispersion set: the rays over the uncountably
many points of `TychonoffCorkscrew.Space` are pairwise disjoint nondegenerate connected sets. -/
theorem uniformConeCorkscrew_not_hasCountableDispersionSet :
    ¬HasCountableDispersionSet UniformConeCorkscrew.Space := by
  have : Uncountable OmegaOne := uncountable_omegaOne
  let ray (α : OmegaOne) : Set UniformConeCorkscrew.Space :=
    (fun t : Ioc (0 : ℝ) 1 ↦
      UniformCone.of (TychonoffCorkscrew.gluing.chart 0 (DeletedTychonoffPlank.mkNat α 0), t)) ''
      univ
  refine not_hasCountableDispersionSet_of_disjoint_preconnected ray ?_ ?_ ?_
  · intro α β hne
    rw [Set.disjoint_left]
    rintro _ ⟨t₁, _, rfl⟩ ⟨t₂, _, heq⟩
    have hp := UniformCone.of_injective heq
    have h1 := (TychonoffCorkscrew.closedEmbedding_chart 0).injective (congrArg Prod.fst hp)
    have h2 := congrArg (fun p : DeletedTychonoffPlank ↦ p.val.1) h1
    exact hne (OnePoint.coe_injective h2).symm
  · intro α
    have hpre : IsPreconnected (univ : Set (Ioc (0 : ℝ) 1)) := by
      have h1 : IsPreconnected ((Subtype.val : Ioc (0 : ℝ) 1 → ℝ) '' univ) := by
        rw [Set.image_univ, Subtype.range_coe_subtype]
        exact (convex_Ioc (0 : ℝ) 1).isPreconnected
      exact Topology.IsEmbedding.subtypeVal.isPreconnected_image.mp h1
    exact hpre.image _
      (UniformCone.isOpenEmbedding_of.continuous.comp (Continuous.prodMk_right _)).continuousOn
  · intro α hsub
    let t1 : Ioc (0 : ℝ) 1 := ⟨1 / 2, by norm_num, by norm_num⟩
    let t2 : Ioc (0 : ℝ) 1 := ⟨1, by norm_num, le_rfl⟩
    have heq := UniformCone.of_injective (hsub ⟨t1, mem_univ _, rfl⟩ ⟨t2, mem_univ _, rfl⟩)
    have hval : (1 / 2 : ℝ) = 1 := congrArg (fun p ↦ (p.2 : ℝ)) heq
    norm_num at hval

/-- `ThomasCorkscrew.Space` is not sequentially discrete. -/
theorem thomasCorkscrew_not_sequentiallyDiscreteSpace :
    ¬SequentiallyDiscreteSpace ThomasCorkscrew.Space := by
  intro hsd
  let r0 : WithDiscreteTopology ℝ := Classical.arbitrary (WithDiscreteTopology ℝ)
  let col (k : OnePoint ℕ) : ThomasPlank := ⟨(OnePoint.some r0, k), by simp⟩
  let u : ℕ → ThomasCorkscrew.Space :=
    fun k ↦ ThomasCorkscrew.gluing.chart 0 (col (k : OnePoint ℕ))
  let lim : ThomasCorkscrew.Space :=
    ThomasCorkscrew.gluing.chart 0 (col OnePoint.infty)
  have htend : Tendsto u atTop (𝓝 lim) :=
    ((ThomasCorkscrew.gluing.continuous_chart 0).comp
      (ThomasPlank.continuous_mkCoe r0)).tendsto OnePoint.infty |>.comp
      TychonoffPlank.tendsto_coe_nat_infty
  obtain ⟨N, hN⟩ := Filter.eventually_atTop.mp (hsd.eventually_eq_of_tendsto u lim htend)
  have heq := (ThomasCorkscrew.closedEmbedding_chart 0).injective (hN N le_rfl)
  have h2 := congrArg (fun p : ThomasPlank ↦ p.val.2) heq
  exact OnePoint.coe_ne_infty N h2

/-- `ThomasCorkscrew.Space` is not anticompact. -/
theorem thomasCorkscrew_not_anticompactSpace :
    ¬AnticompactSpace ThomasCorkscrew.Space := by
  intro ha
  let r0 : WithDiscreteTopology ℝ := Classical.arbitrary (WithDiscreteTopology ℝ)
  let col (k : OnePoint ℕ) : ThomasPlank := ⟨(OnePoint.some r0, k), by simp⟩
  let g : OnePoint ℕ → ThomasCorkscrew.Space :=
    fun k ↦ ThomasCorkscrew.gluing.chart 0 (col k)
  have hcont : Continuous g :=
    (ThomasCorkscrew.gluing.continuous_chart 0).comp (ThomasPlank.continuous_mkCoe r0)
  have hinj : Injective g := fun a b h ↦ by
    have h1 := (ThomasCorkscrew.closedEmbedding_chart 0).injective h
    exact congrArg (fun p : ThomasPlank ↦ p.val.2) h1
  have hfin : (range g).Finite := ha.finite_of_isCompact (range g) (isCompact_range hcont)
  have hinf : (range g).Infinite := Set.infinite_range_of_injective hinj
  exact hinf hfin

/-- `DeletedOrdinalSquare` is not countably tight: it contains a closed copy of
`OnePoint OmegaOne`. -/
theorem deletedOrdinalSquare_not_countablyTightSpace :
    ¬CountablyTightSpace DeletedOrdinalSquare :=
  not_countablyTightSpace_of_isInducing
    (DeletedOrdinalSquare.isClosedEmbedding_right_bot.isEmbedding.comp
      OmegaOnePlusOne.homeomorphWithTop.isEmbedding).isInducing
    not_countablyTightSpace_onePoint_omegaOne

/-- `DeletedDieudonnePlank` is not countably tight: row `0` is a copy of `Fortissimo OmegaOne`. -/
theorem deletedDieudonnePlank_not_countablyTightSpace :
    ¬CountablyTightSpace DeletedDieudonnePlank := by
  intro hct
  let p : DeletedDieudonnePlank := DeletedDieudonnePlank.mkNat Fortissimo.point 0
  let A : Set DeletedDieudonnePlank :=
    range fun a : OmegaOne ↦ DeletedDieudonnePlank.mkNat (a : Fortissimo OmegaOne) 0
  have hpcl : p ∈ closure A := by
    rw [mem_closure_iff_nhds]
    intro t ht
    rw [nhds_subtype_eq_comap] at ht
    obtain ⟨W, hW, hWt⟩ := Filter.mem_comap.mp ht
    obtain ⟨U, hU, V, hV, hUV⟩ := mem_nhds_prod_iff.mp hW
    obtain ⟨U', hU'U, hU'o, hpU'⟩ := mem_nhds_iff.mp hU
    have hcnt : {a : OmegaOne | (a : Fortissimo OmegaOne) ∉ U'}.Countable :=
      Fortissimo.isOpen_iff.mp hU'o hpU'
    have hex : ∃ a : OmegaOne, (a : Fortissimo OmegaOne) ∈ U' := by
      by_contra! hall
      have : Countable OmegaOne := countable_univ_iff.mp (hcnt.mono fun a _ ↦ hall a)
      exact not_countable_iff.mpr uncountable_omegaOne this
    obtain ⟨a, haU'⟩ := hex
    exact ⟨DeletedDieudonnePlank.mkNat (a : Fortissimo OmegaOne) 0,
      hWt (hUV (Set.mk_mem_prod (hU'U haU') (mem_of_mem_nhds hV))), ⟨a, rfl⟩⟩
  obtain ⟨C, hCA, hCcnt, hpC⟩ := hct.out A p hpcl
  let S : Set OmegaOne := (fun a : OmegaOne ↦
    DeletedDieudonnePlank.mkNat (a : Fortissimo OmegaOne) 0) ⁻¹' C
  have hScnt : S.Countable := hCcnt.preimage fun a b h ↦ by
    have h1 := congrArg (fun q : DeletedDieudonnePlank ↦ q.val.1) h
    exact Option.some.inj h1
  let U : Set (Fortissimo OmegaOne) := ((fun a : OmegaOne ↦ (a : Fortissimo OmegaOne)) '' S)ᶜ
  have hUo : IsOpen U := by
    rw [Fortissimo.isOpen_iff]
    intro _
    have heq : (Fortissimo.some ⁻¹' U)ᶜ = S := by
      ext a; simp [U]
    rw [heq]; exact hScnt
  have hpU : Fortissimo.point ∈ U := by rintro ⟨a, _, ha⟩; cases ha
  let W : Set DeletedDieudonnePlank := (fun q : DeletedDieudonnePlank ↦ q.val.1) ⁻¹' U
  have hWo : IsOpen W := hUo.preimage (continuous_fst.comp continuous_subtypeVal)
  obtain ⟨q, hqW, hqC⟩ := mem_closure_iff.mp hpC W hWo hpU
  obtain ⟨a, rfl⟩ := hCA hqC
  exact hqW ⟨a, hqC, rfl⟩

/-- `CohenModifiedPlank` is not countably tight: `(⊥, ⊤)` lies in the closure of `{⊥} × ω₁`,
but every countable subset of `ω₁` is bounded. -/
theorem cohenModifiedPlank_not_countablyTightSpace : ¬CountablyTightSpace CohenModifiedPlank := by
  intro hct
  let p : CohenModifiedPlank := CohenModifiedPlank.edge ⊥
  let A : Set CohenModifiedPlank :=
    range fun α : OmegaOne ↦ CohenModifiedPlank.toProd.symm (⊥, WithTop.some α)
  have hptop : (CohenModifiedPlank.toProd p).2 = ⊤ := rfl
  have hpcl : p ∈ closure A := by
    rw [mem_closure_iff_nhds]
    intro t ht
    rw [CohenModifiedPlank.nhds_of_top hptop, Filter.mem_comap] at ht
    obtain ⟨W, hW, hWt⟩ := ht
    obtain ⟨U, hU, V, hV, hUV⟩ := mem_nhds_prod_iff.mp hW
    obtain ⟨a, ha, haV⟩ := (nhds_top_basis (α := WithTop OmegaOne)).mem_iff.mp hV
    cases a with
    | top => exact (lt_irrefl _ ha).elim
    | coe α =>
      refine ⟨CohenModifiedPlank.toProd.symm (⊥, WithTop.some (Order.succ α)), ?_,
        ⟨Order.succ α, rfl⟩⟩
      exact hWt (hUV (Set.mk_mem_prod (mem_of_mem_nhds hU)
        (haV (WithTop.coe_lt_coe.mpr (Order.lt_succ α)))))
  obtain ⟨C, hCA, hCcnt, hpC⟩ := hct.out A p hpcl
  have hS : ((fun α : OmegaOne ↦
      CohenModifiedPlank.toProd.symm (⊥, WithTop.some α)) ⁻¹' C).Countable :=
    hCcnt.preimage fun α β h ↦ by
      have h2 := congrArg (fun q : CohenModifiedPlank ↦ (CohenModifiedPlank.toProd q).2) h
      exact Option.some.inj h2
  obtain ⟨β, hβ⟩ := omegaOne_exists_gt_of_countable hS
  let W : Set CohenModifiedPlank :=
    CohenModifiedPlank.toProd ⁻¹' (univ ×ˢ Ioi (WithTop.some β : WithTop OmegaOne))
  have hWo : IsOpen W :=
    (isOpen_univ.prod isOpen_Ioi).preimage CohenModifiedPlank.continuous_toProd
  have hpW : p ∈ W := ⟨mem_univ _, WithTop.coe_lt_top β⟩
  obtain ⟨q, hqW, hqC⟩ := mem_closure_iff.mp hpC W hWo hpW
  obtain ⟨α, rfl⟩ := hCA hqC
  exact (hβ α hqC).not_ge (WithTop.coe_lt_coe.mp hqW.2).le

/-! ### Batch 4: Mysior, ModifiedFort, CollapsedErdosInfinity, ConvergingSequenceNonHausdorff -/

/-- `Mysior` is not anticompact: the wedge at `0` is an infinite compact set. -/
theorem mysior_not_anticompactSpace : ¬AnticompactSpace Mysior := by
  intro ha
  have hfin : (Mysior.wedge 0).Finite := ha.finite_of_isCompact _ (Mysior.isCompact_wedge 0)
  let f : ℕ → Mysior := fun n ↦ Mysior.mk 0 ⟨1 / ((n : ℝ) + 1), by positivity⟩
  have hinj : Injective f := fun m n h ↦ by
    have h1 := Mysior.mk.inj h
    have h2 : (1 : ℝ) / ((m : ℝ) + 1) = 1 / ((n : ℝ) + 1) := congrArg Subtype.val h1.2
    simp only [one_div, inv_inj] at h2
    exact Nat.cast_injective (add_right_cancel h2)
  have hsub : range f ⊆ Mysior.wedge 0 := by
    rintro _ ⟨n, rfl⟩
    refine Mysior.mk_mem_wedge.mpr ⟨?_, Or.inl rfl⟩
    change (1 : ℝ) / ((n : ℝ) + 1) < 2
    have h1 : (1 : ℝ) / ((n : ℝ) + 1) ≤ 1 :=
      div_le_one_of_le₀ (by linarith [Nat.cast_nonneg (α := ℝ) n]) (by positivity)
    linarith
  exact (Set.infinite_range_of_injective hinj) (hfin.subset hsub)

/-- `Mysior` is not sequentially discrete: the points `(0, 1/(n+1))` in the wedge at `0`
converge to `(0, 0)`. -/
theorem mysior_not_sequentiallyDiscreteSpace : ¬SequentiallyDiscreteSpace Mysior := by
  intro hsd
  let u : ℕ → Mysior := fun n ↦ Mysior.mk 0 ⟨1 / ((n : ℝ) + 1), by positivity⟩
  have hinj : Injective u := fun m n h ↦ by
    have h1 := Mysior.mk.inj h
    have h2 : (1 : ℝ) / ((m : ℝ) + 1) = 1 / ((n : ℝ) + 1) := congrArg Subtype.val h1.2
    simp only [one_div, inv_inj] at h2
    exact Nat.cast_injective (add_right_cancel h2)
  have htend : Tendsto u atTop (𝓝 (Mysior.mk 0 0)) := by
    rw [tendsto_nhds]
    intro s hso hs0
    have hfin : (Mysior.wedge 0 \ s).Finite := (Mysior.mem_nhds_mk_zero_iff.mp (hso.mem_nhds hs0)).2
    have hpre : (u ⁻¹' (Mysior.wedge 0 \ s)).Finite := hfin.preimage hinj.injOn
    obtain ⟨N, hN⟩ := hpre.bddAbove
    refine Filter.eventually_atTop.mpr ⟨N + 1, fun n hn ↦ ?_⟩
    by_contra hns
    have hmem : n ∈ u ⁻¹' (Mysior.wedge 0 \ s) := ⟨Mysior.mk_mem_wedge.mpr ⟨by
      change (1 : ℝ) / ((n : ℝ) + 1) < 2
      have h1 : (1 : ℝ) / ((n : ℝ) + 1) ≤ 1 :=
        div_le_one_of_le₀ (by linarith [Nat.cast_nonneg (α := ℝ) n]) (by positivity)
      linarith, Or.inl rfl⟩, hns⟩
    have hle : n ≤ N := hN hmem
    omega
  obtain ⟨N, hN⟩ := Filter.eventually_atTop.mp (hsd.eventually_eq_of_tendsto u _ htend)
  have h1 := Mysior.mk.inj (hN N le_rfl)
  have h2 : (1 : ℝ) / ((N : ℝ) + 1) = 0 := congrArg Subtype.val h1.2
  have hpos : (0 : ℝ) < 1 / ((N : ℝ) + 1) := by positivity
  linarith

/-- `Mysior` is Fréchet–Urysohn: points with `y > 0` are isolated, `infty` has a countable
neighbourhood base, and points `(x, 0)` have cofinite-on-wedge neighbourhoods. -/
theorem mysior_frechetUrysohnSpace : FrechetUrysohnSpace Mysior where
  closure_subset_seqClosure A p hp := by
    cases p with
    | infty =>
      have hne : ∀ n : ℕ, (Mysior.tail (n : ℝ) ∩ A).Nonempty := fun n ↦
        mem_closure_iff_nhds.mp hp _ (Mysior.tail_mem_nhds (n : ℝ))
      choose u huTail huA using hne
      refine ⟨u, huA, Mysior.hasBasis_nhds_infty.tendsto_right_iff.mpr fun n _ ↦ ?_⟩
      refine Filter.eventually_atTop.mpr ⟨n, fun m hm ↦ ?_⟩
      have hsub : Mysior.tail (m : ℝ) ⊆ Mysior.tail (n : ℝ) := by
        intro z hz
        cases z with
        | infty => exact Mysior.infty_mem_tail _
        | mk a b =>
          rw [Mysior.mk_mem_tail] at hz ⊢
          have hnm : (n : ℝ) ≤ (m : ℝ) := by exact_mod_cast hm
          linarith
      exact hsub (huTail m)
    | mk x y =>
      by_cases hy : y = 0
      · subst hy
        by_cases hmem : Mysior.mk x 0 ∈ A
        · exact ⟨fun _ ↦ Mysior.mk x 0, fun _ ↦ hmem, tendsto_const_nhds⟩
        · have hinf : (Mysior.wedge x ∩ A).Infinite := by
            intro hfin
            let U : Set Mysior := (Mysior.wedge x ∩ A)ᶜ
            have hUnhds : U ∈ 𝓝 (Mysior.mk x 0) := by
              rw [Mysior.mem_nhds_mk_zero_iff]
              refine ⟨fun h ↦ hmem h.2, hfin.subset fun z hz ↦ ?_⟩
              exact not_not.mp hz.2
            have hWnhds : Mysior.wedge x ∩ U ∈ 𝓝 (Mysior.mk x 0) :=
              inter_mem (Mysior.mem_nhds_mk_zero_iff.mpr
                ⟨Mysior.mk_mem_wedge_self x, by simp⟩) hUnhds
            obtain ⟨w, ⟨hwW, hwU⟩, hwA⟩ := mem_closure_iff_nhds.mp hp _ hWnhds
            exact hwU ⟨hwW, hwA⟩
          have : Infinite ↥(Mysior.wedge x ∩ A) := Set.infinite_coe_iff.mpr hinf
          let u : ℕ ↪ ↥(Mysior.wedge x ∩ A) := Infinite.natEmbedding _
          refine ⟨fun n ↦ (u n).val, fun n ↦ (u n).property.2, ?_⟩
          rw [tendsto_nhds]
          intro s hso hs0
          have hfin : (Mysior.wedge x \ s).Finite :=
            (Mysior.mem_nhds_mk_zero_iff.mp (hso.mem_nhds hs0)).2
          have hinj : Injective (fun n ↦ (u n).val) := Subtype.val_injective.comp u.injective
          have hpre : ((fun n ↦ (u n).val) ⁻¹' (Mysior.wedge x \ s)).Finite :=
            hfin.preimage hinj.injOn
          obtain ⟨N, hN⟩ := hpre.bddAbove
          refine Filter.eventually_atTop.mpr ⟨N + 1, fun n hn ↦ ?_⟩
          by_contra hns
          have hle : n ≤ N := hN ⟨(u n).property.1, hns⟩
          omega
      · have hiso : IsOpen ({Mysior.mk x y} : Set Mysior) := by
          rw [Mysior.isOpen_iff]
          refine ⟨fun a ha ↦ ?_, fun h ↦ by cases h⟩
          have h1 := Mysior.mk.inj ha
          exact (hy h1.2.symm).elim
        obtain ⟨z, hz1, hzA⟩ := mem_closure_iff.mp hp {Mysior.mk x y} hiso rfl
        rw [mem_singleton_iff] at hz1
        subst hz1
        exact ⟨fun _ ↦ Mysior.mk x y, fun _ ↦ hzA, tendsto_const_nhds⟩

/-- `ModifiedFort ℝ` does not have unique sequential limits: any injective sequence of real
points converges to both `infty false` and `infty true`. -/
theorem modifiedFort_not_uniqueSequentialLimitsSpace :
    ¬UniqueSequentialLimitsSpace (ModifiedFort ℝ) := by
  intro hus
  have hinj : Injective (fun n : ℕ ↦ ModifiedFort.some (n : ℝ)) :=
    Sum.inl_injective.comp Nat.cast_injective
  have h0 : Tendsto (fun n : ℕ ↦ ModifiedFort.some (n : ℝ)) atTop
      (𝓝 (ModifiedFort.infty false)) :=
    ModifiedFort.tendsto_infty_of_injective hinj false
  have h1 : Tendsto (fun n : ℕ ↦ ModifiedFort.some (n : ℝ)) atTop
      (𝓝 (ModifiedFort.infty true)) :=
    ModifiedFort.tendsto_infty_of_injective hinj true
  have heq := hus.eq_of_tendsto h0 h1
  cases heq

/-- `ModifiedFort ℝ` is locally compact: every point has a basis of compact open
neighbourhoods. -/
theorem modifiedFort_locallyCompactSpace : LocallyCompactSpace (ModifiedFort ℝ) where
  local_compact_nhds x U hU := by
    cases x with
    | coe r =>
      refine ⟨{ModifiedFort.some r}, ?_, singleton_subset_iff.mpr (mem_of_mem_nhds hU),
        isCompact_singleton⟩
      exact (ModifiedFort.isOpen_singleton_some r).mem_nhds rfl
    | infty i =>
      obtain ⟨hiU, hFfin⟩ := ModifiedFort.mem_nhds_infty_iff.mp hU
      let F : Set ℝ := (ModifiedFort.some ⁻¹' U)ᶜ
      let K : Set (ModifiedFort ℝ) := {ModifiedFort.infty i} ∪ ModifiedFort.some '' Fᶜ
      have hKo : IsOpen K := by
        rw [ModifiedFort.isOpen_iff]
        intro j hj
        have hji : j = i := by
          rcases hj with h | ⟨_, _, h⟩
          · exact Sum.inr.inj h
          · cases h
        subst hji
        refine hFfin.subset fun r hr ↦ ?_
        by_contra hrF
        exact hr (Or.inr ⟨r, hrF, rfl⟩)
      have hKU : K ⊆ U := by
        rintro z (rfl | ⟨r, hrF, rfl⟩)
        · exact hiU
        · exact not_not.mp hrF
      have hKcomp : IsCompact K := by
        refine isCompact_of_finite_subcover fun {ι} V hVo hcov ↦ ?_
        obtain ⟨i₀, hi₀⟩ := mem_iUnion.mp (hcov (Or.inl rfl))
        obtain ⟨_, hF'fin⟩ := ModifiedFort.mem_nhds_infty_iff.mp ((hVo i₀).mem_nhds hi₀)
        have hdiff_fin : (K \ V i₀).Finite := by
          refine (hF'fin.image ModifiedFort.some).subset fun z hz ↦ ?_
          rcases hz.1 with rfl | ⟨r, _, rfl⟩
          · exact (hz.2 hi₀).elim
          · exact ⟨r, hz.2, rfl⟩
        classical
        have hpick : ∀ y : ↥(K \ V i₀), ∃ j : ι, y.val ∈ V j :=
          fun y ↦ mem_iUnion.mp (hcov y.property.1)
        choose g hg using hpick
        let _ : Fintype ↥(K \ V i₀) := hdiff_fin.fintype
        refine ⟨insert i₀ (Finset.univ.image g), fun z hz ↦ ?_⟩
        by_cases hz0 : z ∈ V i₀
        · exact mem_iUnion₂.mpr ⟨i₀, Finset.mem_insert_self _ _, hz0⟩
        · exact mem_iUnion₂.mpr ⟨g ⟨z, hz, hz0⟩,
            Finset.mem_insert_of_mem (Finset.mem_image_of_mem g (Finset.mem_univ _)),
            hg ⟨z, hz, hz0⟩⟩
      exact ⟨K, hKo.mem_nhds (Or.inl rfl), hKU, hKcomp⟩

/-- `ModifiedFort ℝ` is not coherent: `ℝ ∪ {∞₀}` and `ℝ ∪ {∞₁}` are compact saturated sets
whose intersection `ℝ` is infinite and discrete, hence not compact. -/
theorem modifiedFort_not_coherentSpace : ¬CoherentSpace (ModifiedFort ℝ) := by
  intro hcoh
  let K (i : Bool) : Set (ModifiedFort ℝ) := {ModifiedFort.infty i} ∪ range ModifiedFort.some
  have hKopen : ∀ i : Bool, IsOpen (K i) := fun i ↦ by
    rw [ModifiedFort.isOpen_iff]
    intro j _
    have heq : (ModifiedFort.some ⁻¹' K i)ᶜ = ∅ := by
      ext r; simp [K]
    rw [heq]; exact finite_empty
  have hKcomp : ∀ i : Bool, IsCompact (K i) := fun i ↦ by
    refine isCompact_of_finite_subcover fun {ι} V hVo hcov ↦ ?_
    obtain ⟨i₀, hi₀⟩ := mem_iUnion.mp (hcov (Or.inl rfl))
    obtain ⟨_, hF'fin⟩ := ModifiedFort.mem_nhds_infty_iff.mp ((hVo i₀).mem_nhds hi₀)
    have hdiff_fin : (K i \ V i₀).Finite := by
      refine (hF'fin.image ModifiedFort.some).subset fun z hz ↦ ?_
      rcases hz.1 with rfl | ⟨r, rfl⟩
      · exact (hz.2 hi₀).elim
      · exact ⟨r, hz.2, rfl⟩
    classical
    have hpick : ∀ y : ↥(K i \ V i₀), ∃ j : ι, y.val ∈ V j :=
      fun y ↦ mem_iUnion.mp (hcov y.property.1)
    choose g hg using hpick
    let _ : Fintype ↥(K i \ V i₀) := hdiff_fin.fintype
    refine ⟨insert i₀ (Finset.univ.image g), fun z hz ↦ ?_⟩
    by_cases hz0 : z ∈ V i₀
    · exact mem_iUnion₂.mpr ⟨i₀, Finset.mem_insert_self _ _, hz0⟩
    · exact mem_iUnion₂.mpr ⟨g ⟨z, hz, hz0⟩,
        Finset.mem_insert_of_mem (Finset.mem_image_of_mem g (Finset.mem_univ _)),
        hg ⟨z, hz, hz0⟩⟩
  have hKsat : ∀ i : Bool, IsSaturated (K i) := fun i ↦
    Subset.antisymm (fun x hx ↦ hx (K i) ⟨hKopen i, subset_rfl⟩) (subset_saturation (K i))
  have hinter : IsCompact (K false ∩ K true) :=
    hcoh.isCompact_inter _ _ (hKcomp false) (hKsat false) (hKcomp true) (hKsat true)
  have heq : K false ∩ K true = range ModifiedFort.some := by
    ext z
    cases z with
    | coe r => simp [K]
    | infty b => cases b <;> simp [K]
  rw [heq] at hinter
  obtain ⟨F, hF⟩ := hinter.elim_finite_subcover (fun r : ℝ ↦ {ModifiedFort.some r})
    (fun r ↦ ModifiedFort.isOpen_singleton_some r) (fun _ ⟨r, hr⟩ ↦ mem_iUnion.mpr ⟨r, hr.symm⟩)
  have hfin : (univ : Set ℝ).Finite := by
    refine F.finite_toSet.subset fun r _ ↦ ?_
    obtain ⟨s, hsF, hsr⟩ := mem_iUnion₂.mp (hF ⟨r, rfl⟩)
    have : r = s := Sum.inl.inj hsr
    exact this ▸ hsF
  exact Set.infinite_univ hfin

/-- `CollapsedErdosInfinity` is Fréchet–Urysohn: collapsing a closed subset of a first-countable
space preserves the Fréchet–Urysohn property. -/
theorem collapsedErdosInfinity_frechetUrysohnSpace :
    FrechetUrysohnSpace CollapsedErdosInfinity where
  closure_subset_seqClosure S y hy := by
    obtain ⟨x₀, rfl⟩ := Collapse.surjective_mk y
    let F := CollapsedErdosInfinity.collapsedSet
    have hFcl : IsClosed F := CollapsedErdosInfinity.collapsedSet_spec.2.2.2.1
    by_cases hx₀F : x₀ ∈ F
    · by_cases hyS : Collapse.mk F x₀ ∈ S
      · exact ⟨fun _ ↦ Collapse.mk F x₀, fun _ ↦ hyS, tendsto_const_nhds⟩
      · have hex : ∃ a ∈ F, a ∈ closure (Collapse.mk F ⁻¹' S) := by
          by_contra! hall
          let U : Set CompleteErdosInfinity := (closure (Collapse.mk F ⁻¹' S))ᶜ
          have hUo : IsOpen U := isClosed_closure.isOpen_compl
          have hFU : F ⊆ U := fun a ha ↦ hall a ha
          have hVopen : IsOpen (Collapse.mk F '' U) :=
            Collapse.isOpen_image_mk hUo fun _ _ _ ↦ hFU
          have hyV : Collapse.mk F x₀ ∈ Collapse.mk F '' U := ⟨x₀, hFU hx₀F, rfl⟩
          obtain ⟨z, ⟨w, hwU, rfl⟩, hzS⟩ := mem_closure_iff.mp hy _ hVopen hyV
          exact hwU (subset_closure hzS)
        obtain ⟨a, haF, hacl⟩ := hex
        obtain ⟨u, huS, hutend⟩ := mem_closure_iff_seq_limit.mp hacl
        refine ⟨fun n ↦ Collapse.mk F (u n), fun n ↦ huS n, ?_⟩
        rw [Collapse.mk_eq_mk_of_mem hx₀F haF]
        exact (Collapse.continuous_mk.tendsto a).comp hutend
    · have hcl : x₀ ∈ closure (Collapse.mk F ⁻¹' S) := by
        rw [mem_closure_iff]
        intro U hUo hx₀U
        let U' : Set CompleteErdosInfinity := U \ F
        have hU'o : IsOpen U' := hUo.sdiff hFcl
        have hU'disj : Disjoint U' F := disjoint_sdiff_self_left
        have hVopen : IsOpen (Collapse.mk F '' U') :=
          Collapse.isOpen_image_mk hU'o fun _ hx hxF ↦ (hx.2 hxF).elim
        obtain ⟨z, ⟨w, hwU', rfl⟩, hzS⟩ :=
          mem_closure_iff.mp hy _ hVopen ⟨x₀, ⟨hx₀U, hx₀F⟩, rfl⟩
        exact ⟨w, hwU'.1, hzS⟩
      obtain ⟨u, huS, hutend⟩ := mem_closure_iff_seq_limit.mp hcl
      exact ⟨fun n ↦ Collapse.mk F (u n), fun n ↦ huS n,
        (Collapse.continuous_mk.tendsto x₀).comp hutend⟩

/-- `CollapsedErdosInfinity` is not sequentially discrete: `CompleteErdosInfinity` has a
non-isolated point outside the collapsed set, yielding a non-eventually-constant convergent
sequence in the quotient. -/
theorem collapsedErdosInfinity_not_sequentiallyDiscreteSpace :
    ¬SequentiallyDiscreteSpace CollapsedErdosInfinity := by
  intro hsd
  let F := CollapsedErdosInfinity.collapsedSet
  have hFcl : IsClosed F := CollapsedErdosInfinity.collapsedSet_spec.2.2.2.1
  have hFint : interior F = ∅ := CollapsedErdosInfinity.interior_collapsedSet
  have hex : ∃ x : CompleteErdosInfinity, x ∉ F := by
    by_contra! hall
    have hFu : F = univ := eq_univ_of_forall hall
    rw [hFu, interior_univ] at hFint
    exact (Set.univ_nonempty (α := CompleteErdosInfinity)).ne_empty hFint
  obtain ⟨x, hxF⟩ := hex
  have hxcl : x ∈ closure (Fᶜ \ {x}) := by
    rw [mem_closure_iff]
    intro U hUo hxU
    let W := U \ F
    have hWo : IsOpen W := hUo.sdiff hFcl
    have hxW : x ∈ W := ⟨hxU, hxF⟩
    by_contra hsub
    rw [Set.not_nonempty_iff_eq_empty] at hsub
    have hWsub : W ⊆ {x} := fun y hy ↦ by
      by_contra hyx
      exact Set.notMem_empty y (hsub ▸ ⟨hy.1, hy.2, hyx⟩)
    have hsing : IsOpen ({x} : Set CompleteErdosInfinity) := by
      have heq : W = {x} := Subset.antisymm hWsub (singleton_subset_iff.mpr hxW)
      exact heq ▸ hWo
    have hcl_sing : IsClosed ({x} : Set CompleteErdosInfinity) := isClosed_singleton
    have hconn : ConnectedSpace CompleteErdosInfinity := ⟨inferInstance⟩
    have hclopen : IsClopen ({x} : Set CompleteErdosInfinity) := ⟨hcl_sing, hsing⟩
    rcases isClopen_iff.mp hclopen with hemp | huniv
    · exact (singleton_nonempty x).ne_empty hemp
    · have : CompleteErdosInfinity.point ∈ ({x} : Set CompleteErdosInfinity) := by
        rw [huniv]; trivial
      rw [mem_singleton_iff] at this
      exact hxF (this ▸ CollapsedErdosInfinity.collapsedSet_spec.1)
  obtain ⟨u, hu, hutend⟩ := mem_closure_iff_seq_limit.mp hxcl
  have hqtend : Tendsto (fun n ↦ Collapse.mk F (u n)) atTop (𝓝 (Collapse.mk F x)) :=
    (Collapse.continuous_mk.tendsto x).comp hutend
  obtain ⟨N, hN⟩ := Filter.eventually_atTop.mp (hsd.eventually_eq_of_tendsto _ _ hqtend)
  have heq := Collapse.mk_eq_mk_iff.mp (hN N le_rfl)
  rcases heq with h | ⟨_, hxF'⟩
  · exact (hu N).2 h
  · exact hxF hxF'

/-- `CollapsedErdosInfinity` is not anticompact: the image of a nontrivial convergent sequence
and its limit is an infinite compact set. -/
theorem collapsedErdosInfinity_not_anticompactSpace :
    ¬AnticompactSpace CollapsedErdosInfinity := by
  intro ha
  -- Any T1 anticompact space is sequentially discrete
  apply collapsedErdosInfinity_not_sequentiallyDiscreteSpace
  refine ⟨fun u x htend ↦ ?_⟩
  by_contra hnot
  have hinf : ∀ N, ∃ n ≥ N, u n ≠ x := by
    by_contra! h
    obtain ⟨N, hN⟩ := h
    exact hnot (Filter.eventually_atTop.mpr ⟨N, hN⟩)
  -- Since `range u ∪ {x}` is compact (continuous image of `OnePoint ℕ`), it must be finite!
  have hcomp : IsCompact (insert x (range u)) := htend.isCompact_insert_range
  have hfin : (insert x (range u)).Finite := ha.finite_of_isCompact _ hcomp
  -- A finite T1 space is discrete, so `{x}` is open in `insert x (range u)`,
  -- hence `u n = x` eventually
  have hFfin : (range u \ {x}).Finite := hfin.subset (fun z hz ↦ Or.inr hz.1)
  have hcl : IsClosed (range u \ {x}) := hFfin.isClosed
  have hopen : IsOpen (range u \ {x})ᶜ := hcl.isOpen_compl
  have hxmem : x ∈ (range u \ {x})ᶜ := fun h ↦ h.2 rfl
  obtain ⟨N, hN⟩ := Filter.eventually_atTop.mp (htend (hopen.mem_nhds hxmem))
  obtain ⟨n, hn, hne⟩ := hinf N
  exact hN n hn ⟨⟨n, rfl⟩, hne⟩

/-! ### Batch 5: StrongUltrafilter, KatetovSubspace, LeftRay, IntegerBroom -/

/-- `StrongUltrafilter` is countably tight: every non-isolated point `free F` has the open
neighbourhood `range nat ∪ {free F}`, whose intersection with any set not containing `free F`
is countable. -/
theorem strongUltrafilter_countablyTightSpace : CountablyTightSpace StrongUltrafilter where
  out A x hx := by
    by_cases hxA : x ∈ A
    · exact ⟨{x}, singleton_subset_iff.mpr hxA, countable_singleton x, subset_closure rfl⟩
    · rcases (show (∃ n, x = StrongUltrafilter.nat n) ∨ (∃ F, x = StrongUltrafilter.free F) by
          cases x with
          | inl n => exact Or.inl ⟨n, rfl⟩
          | inr F => exact Or.inr ⟨F, rfl⟩) with ⟨n, rfl⟩ | ⟨F, rfl⟩
      · have hiso : IsOpen ({StrongUltrafilter.nat n} : Set StrongUltrafilter) := by
          rw [StrongUltrafilter.isOpen_iff]
          intro F hF
          exact (StrongUltrafilter.nat_ne_free n F hF.symm).elim
        obtain ⟨y, hy1, hyA⟩ := mem_closure_iff.mp hx _ hiso rfl
        rw [mem_singleton_iff] at hy1
        exact (hxA (hy1 ▸ hyA)).elim
      · let C : Set StrongUltrafilter := A ∩ range StrongUltrafilter.nat
        refine ⟨C, inter_subset_left, (countable_range _).mono inter_subset_right, ?_⟩
        rw [mem_closure_iff]
        intro U hUo hFU
        let V : Set StrongUltrafilter :=
          U ∩ (insert (StrongUltrafilter.free F) (range StrongUltrafilter.nat))
        have hVo : IsOpen V := by
          rw [StrongUltrafilter.isOpen_iff]
          intro G hG
          have hGF : G = F := by
            rcases hG.2 with h | ⟨n, hn⟩
            · exact StrongUltrafilter.free_injective h
            · exact (StrongUltrafilter.nat_ne_free n G hn).elim
          subst hGF
          have hUmem : StrongUltrafilter.nat ⁻¹' U ∈ G.val :=
            StrongUltrafilter.isOpen_iff.mp hUo G hG.1
          exact Filter.mem_of_superset hUmem fun n hn ↦ ⟨hn, Or.inr ⟨n, rfl⟩⟩
        obtain ⟨y, hyV, hyA⟩ := mem_closure_iff.mp hx V hVo ⟨hFU, Or.inl rfl⟩
        rcases hyV.2 with rfl | hynat
        · exact (hxA hyA).elim
        · exact ⟨y, hyV.1, hyA, hynat⟩

/-- `StrongUltrafilter` is anticompact: every compact subset is finite. -/
theorem strongUltrafilter_anticompactSpace : AnticompactSpace StrongUltrafilter where
  finite_of_isCompact K hK := by
    classical
    -- First, `K` contains only finitely many free ultrafilters
    let Ufree (F : StrongUltrafilter.Free) : Set StrongUltrafilter :=
      insert (StrongUltrafilter.free F) (range StrongUltrafilter.nat)
    have hUfree_open : ∀ F, IsOpen (Ufree F) := fun F ↦ by
      rw [StrongUltrafilter.isOpen_iff]
      intro G hG
      have hGF : G = F := by
        rcases hG with h | ⟨n, hn⟩
        · exact StrongUltrafilter.free_injective h
        · exact (StrongUltrafilter.nat_ne_free n G hn).elim
      subst hGF
      have heq : StrongUltrafilter.nat ⁻¹' Ufree G = univ := by
        ext n; exact ⟨fun _ ↦ trivial, fun _ ↦ Or.inr ⟨n, rfl⟩⟩
      rw [heq]; exact univ_mem
    let cov : Option StrongUltrafilter.Free → Set StrongUltrafilter
      | none => range StrongUltrafilter.nat
      | some F => Ufree F
    have hcov_open : ∀ i, IsOpen (cov i) := by
      rintro (_ | F)
      · rw [StrongUltrafilter.isOpen_iff]
        intro G ⟨n, hn⟩
        exact (StrongUltrafilter.nat_ne_free n G hn).elim
      · exact hUfree_open F
    have hcov : K ⊆ ⋃ i, cov i := by
      intro x _
      cases x with
      | inl n => exact mem_iUnion.mpr ⟨none, ⟨n, rfl⟩⟩
      | inr F => exact mem_iUnion.mpr ⟨some F, Or.inl rfl⟩
    obtain ⟨t, ht⟩ := hK.elim_finite_subcover cov hcov_open hcov
    let Fset : Finset StrongUltrafilter.Free :=
      t.biUnion fun i ↦ match i with | none => ∅ | some F => {F}
    have hKfree : ∀ F : StrongUltrafilter.Free, StrongUltrafilter.free F ∈ K → F ∈ Fset := by
      intro F hFK
      obtain ⟨i, hi, himem⟩ := mem_iUnion₂.mp (ht hFK)
      cases i with
      | none =>
        rcases himem with ⟨n, hn⟩
        exact (StrongUltrafilter.nat_ne_free n F hn).elim
      | some G =>
        rcases himem with h | ⟨n, hn⟩
        · have hFG : F = G := StrongUltrafilter.free_injective h
          subst hFG
          exact Finset.mem_biUnion.mpr ⟨some F, hi, Finset.mem_singleton_self F⟩
        · exact (StrongUltrafilter.nat_ne_free n F hn).elim
    -- Now show `S = nat ⁻¹' K` is finite
    let S : Set ℕ := StrongUltrafilter.nat ⁻¹' K
    have hSfin : S.Finite := by
      by_contra hSinf
      have : Infinite S := Set.infinite_coe_iff.mpr hSinf
      let e : ℕ ↪ S := Infinite.natEmbedding S
      let m := Fset.card + 1
      let piece (j : Fin m) : Set ℕ :=
        {n | ∃ k : ℕ, (e (m * k + j.val)).val = n}
      have hdisj : Pairwise (fun j₁ j₂ : Fin m ↦ Disjoint (piece j₁) (piece j₂)) := by
        intro j₁ j₂ hne
        rw [Set.disjoint_left]
        rintro _ ⟨k₁, rfl⟩ ⟨k₂, heq⟩
        have hidx : m * k₁ + j₁.val = m * k₂ + j₂.val :=
          e.injective (Subtype.ext heq.symm)
        have hmod : (m * k₁ + j₁.val) % m = (m * k₂ + j₂.val) % m := congrArg (· % m) hidx
        rw [Nat.mul_add_mod, Nat.mul_add_mod, Nat.mod_eq_of_lt j₁.isLt,
          Nat.mod_eq_of_lt j₂.isLt] at hmod
        exact hne (Fin.ext hmod)
      -- Each `F ∈ Fset` can contain at most one `piece j`, so some `j₀` is in no `F ∈ Fset`
      have hex : ∃ j₀ : Fin m, ∀ F ∈ Fset, piece j₀ ∉ F.val := by
        by_contra! hall
        choose g hgF hgMem using hall
        have hinj : Injective g := fun j₁ j₂ heq ↦ by
          by_contra hne
          have h1 : piece j₁ ∈ (g j₁).val := hgMem j₁
          have h2 : piece j₂ ∈ (g j₁).val := heq ▸ hgMem j₂
          have h3 : piece j₁ ∩ piece j₂ ∈ (g j₁).val := inter_mem h1 h2
          rw [(hdisj hne).inter_eq] at h3
          exact (g j₁).val.empty_notMem h3
        have hcard : Fintype.card (Fin m) ≤ Fset.card := by
          have : (Finset.univ.image g) ⊆ Fset := by
            intro F hF
            obtain ⟨j, _, rfl⟩ := Finset.mem_image.mp hF
            exact hgF j
          calc Fintype.card (Fin m) = (Finset.univ : Finset (Fin m)).card := by simp
            _ = (Finset.univ.image g).card := (Finset.card_image_of_injective _ hinj).symm
            _ ≤ Fset.card := Finset.card_le_card this
        simp [m] at hcard
      obtain ⟨j₀, hj₀⟩ := hex
      -- `V₀` is open and covers `K \ nat '' piece j₀`
      let V₀ : Set StrongUltrafilter :=
        (StrongUltrafilter.nat '' piece j₀)ᶜ ∩
          (range StrongUltrafilter.nat ∪ StrongUltrafilter.free '' (Fset : Set _))
      have hV₀open : IsOpen V₀ := by
        rw [StrongUltrafilter.isOpen_iff]
        intro F hF
        have hFFset : F ∈ Fset := by
          rcases hF.2 with ⟨n, hn⟩ | ⟨G, hGFset, hGF⟩
          · exact (StrongUltrafilter.nat_ne_free n F hn).elim
          · exact (StrongUltrafilter.free_injective hGF) ▸ hGFset
        have hnot : piece j₀ ∉ F.val := hj₀ F hFFset
        have hcompl : (piece j₀)ᶜ ∈ F.val := Ultrafilter.compl_mem_iff_notMem.mpr hnot
        refine Filter.mem_of_superset hcompl fun n hn ↦ ⟨?_, Or.inl ⟨n, rfl⟩⟩
        rintro ⟨k, hk, hkn⟩
        exact hn (StrongUltrafilter.nat_injective hkn ▸ hk)
      let cov2 : Option ℕ → Set StrongUltrafilter
        | none => V₀
        | some n => {StrongUltrafilter.nat n}
      have hcov2_open : ∀ i, IsOpen (cov2 i) := by
        rintro (_ | n)
        · exact hV₀open
        · rw [StrongUltrafilter.isOpen_iff]
          intro F hF
          exact (StrongUltrafilter.nat_ne_free n F hF.symm).elim
      have hcov2 : K ⊆ ⋃ i, cov2 i := by
        intro x hx
        cases x with
        | inl n => exact mem_iUnion.mpr ⟨some n, rfl⟩
        | inr F =>
          refine mem_iUnion.mpr ⟨none, ⟨?_, Or.inr ⟨F, hKfree F hx, rfl⟩⟩⟩
          rintro ⟨n, _, hn⟩
          exact StrongUltrafilter.nat_ne_free n F hn
      obtain ⟨t2, ht2⟩ := hK.elim_finite_subcover cov2 hcov2_open hcov2
      let Nset : Finset ℕ := t2.biUnion fun i ↦ match i with | none => ∅ | some n => {n}
      have hpiece_sub : piece j₀ ⊆ (Nset : Set ℕ) := by
        rintro n ⟨k, rfl⟩
        have hmemK : StrongUltrafilter.nat (e (m * k + j₀.val)).val ∈ K :=
          (e (m * k + j₀.val)).property
        obtain ⟨i, hi, himem⟩ := mem_iUnion₂.mp (ht2 hmemK)
        cases i with
        | none => exact (himem.1 ⟨_, ⟨k, rfl⟩, rfl⟩).elim
        | some r =>
          have heq : (e (m * k + j₀.val)).val = r := StrongUltrafilter.nat_injective himem
          subst heq
          exact Finset.mem_biUnion.mpr ⟨some _, hi, Finset.mem_singleton_self _⟩
      have hpiece_inf : (piece j₀).Infinite := by
        have hinj : Injective (fun k : ℕ ↦ (e (m * k + j₀.val)).val) := fun k₁ k₂ h ↦ by
          have hidx : m * k₁ + j₀.val = m * k₂ + j₀.val := e.injective (Subtype.ext h)
          exact Nat.mul_left_cancel (Nat.succ_pos _) (Nat.add_right_cancel hidx)
        have hrange : range (fun k : ℕ ↦ (e (m * k + j₀.val)).val) = piece j₀ := by
          ext n; simp [piece]
        rw [← hrange]
        exact Set.infinite_range_of_injective hinj
      exact hpiece_inf (Nset.finite_toSet.subset hpiece_sub)
    have hKsub : K ⊆ (StrongUltrafilter.nat '' S) ∪ (StrongUltrafilter.free '' (Fset : Set _)) := by
      intro x hx
      cases x with
      | inl n => exact Or.inl ⟨n, hx, rfl⟩
      | inr F => exact Or.inr ⟨F, hKfree F hx, rfl⟩
    exact ((hSfin.image _).union (Fset.finite_toSet.image _)).subset hKsub

/-- `LeftRay` is locally compact: every open neighbourhood of `x` contains the compact open
initial segment `Iic x`. -/
theorem leftRay_locallyCompactSpace : LocallyCompactSpace LeftRay where
  local_compact_nhds x U hU := by
    obtain ⟨V, hVU, hVo, hxV⟩ := mem_nhds_iff.mp hU
    have hlow : IsLowerSet V := Topology.IsLowerSet.isOpen_iff_isLowerSet.mp hVo
    refine ⟨Iic x, ?_, (fun y hy ↦ hVU (hlow hy hxV)), ?_⟩
    · exact (Topology.IsLowerSet.isOpen_iff_isLowerSet.mpr (IsLowerSet.Iic x)).mem_nhds
        (Set.mem_Iic.mpr le_rfl)
    · refine isCompact_of_finite_subcover fun {ι} W hWo hcov ↦ ?_
      obtain ⟨i₀, hi₀⟩ := mem_iUnion.mp (hcov (Set.mem_Iic.mpr le_rfl))
      have hWlow : IsLowerSet (W i₀) := Topology.IsLowerSet.isOpen_iff_isLowerSet.mp (hWo i₀)
      exact ⟨{i₀}, fun y hy ↦ mem_iUnion₂.mpr ⟨i₀, Finset.mem_singleton_self _, hWlow hy hi₀⟩⟩

/-- `LeftRay` is coherent: every saturated subset is a lower set, and lower sets of a linear
order form a chain under inclusion, so the intersection of two compact saturated sets is one
of them. -/
theorem leftRay_coherentSpace : CoherentSpace LeftRay where
  isCompact_inter K₁ K₂ hK₁ hS₁ hK₂ hS₂ := by
    have hlow : ∀ K : Set LeftRay, IsSaturated K → IsLowerSet K := fun K hS x y hyx hxK ↦ by
      rw [← hS]
      intro U ⟨hUo, hKU⟩
      exact Topology.IsLowerSet.isOpen_iff_isLowerSet.mp hUo hyx (hKU hxK)
    have h1 := hlow K₁ hS₁
    have h2 := hlow K₂ hS₂
    by_cases hsub : K₁ ⊆ K₂
    · rwa [inter_eq_left.mpr hsub]
    · rw [Set.not_subset] at hsub
      obtain ⟨x, hx1, hx2⟩ := hsub
      have hsub2 : K₂ ⊆ K₁ := fun y hy2 ↦ by
        rcases le_or_gt y x with hle | hlt
        · exact h1 hle hx1
        · exact (hx2 (h2 hlt.le hy2)).elim
      rwa [inter_eq_right.mpr hsub2]

/-- `IntegerBroom` is locally compact: the origin has the compact whole space as its only
neighbourhood, and `Spokes = WithUpper ℕ × CombSpace.teeth` is an open locally compact
subspace. -/
theorem integerBroom_locallyCompactSpace : LocallyCompactSpace IntegerBroom where
  local_compact_nhds x U hU := by
    cases x using OpenExtension.rec with
    | point =>
      have hUuniv : U = univ := by
        obtain ⟨V, hVU, hVo, hnewV⟩ := mem_nhds_iff.mp hU
        have hVuniv : V = univ := (OpenExtension.isOpen_iff.mp hVo).2 hnewV
        exact eq_univ_of_univ_subset (hVuniv ▸ hVU)
      rw [hUuniv]
      exact ⟨univ, univ_mem, subset_rfl, isCompact_univ⟩
    | coe p =>
      rcases p with ⟨n, t⟩
      have hUspokes : OpenExtension.some ⁻¹' U ∈ 𝓝 ((n, t) : IntegerBroom.Spokes) :=
        OpenExtension.isOpenEmbedding_some.continuous.continuousAt.preimage_mem_nhds hU
      obtain ⟨A, hA, B, hB, hAB⟩ := mem_nhds_prod_iff.mp hUspokes
      have hIci : Ici n ⊆ A := by
        obtain ⟨W, hWA, hWo, hnW⟩ := mem_nhds_iff.mp hA
        intro m hm
        have hsp : m ⤳ n := Topology.IsUpper.specializes_iff.mpr hm
        exact hWA (hsp.mem_open hWo hnW)
      have hIci_open : IsOpen (Ici n : Set (WithUpper ℕ)) := by
        obtain ⟨k, rfl⟩ := WithUpper.toUpper.surjective n
        cases k with
        | zero =>
          have heq : Ici (WithUpper.toUpper (0 : ℕ)) = univ := by
            ext m
            obtain ⟨j, rfl⟩ := WithUpper.toUpper.surjective m
            simp
          rw [heq]; exact isOpen_univ
        | succ k =>
          have heq : Ici (WithUpper.toUpper (k + 1)) = Ioi (WithUpper.toUpper k) := by
            ext m
            obtain ⟨j, rfl⟩ := WithUpper.toUpper.surjective m
            change k + 1 ≤ j ↔ k < j
            omega
          rw [heq]; exact isOpen_Ioi
      have hIci_comp : IsCompact (Ici n : Set (WithUpper ℕ)) := by
        refine isCompact_of_finite_subcover fun {ι} W hWo hcov ↦ ?_
        obtain ⟨i₀, hi₀⟩ := mem_iUnion.mp (hcov (Set.mem_Ici.mpr le_rfl))
        refine ⟨{i₀}, fun m hm ↦ mem_iUnion₂.mpr ⟨i₀, Finset.mem_singleton_self _, ?_⟩⟩
        exact (Topology.IsUpper.specializes_iff.mpr hm).mem_open (hWo i₀) hi₀
      have hteeth_cl : IsClosed CombSpace.teeth := by
        rw [← isOpen_compl_iff, Metric.isOpen_iff]
        intro r hr
        by_cases hr0 : r ≤ 0
        · have hrneg : r < 0 := lt_of_le_of_ne hr0 (fun h ↦ hr (h ▸ CombSpace.zero_mem_teeth))
          refine ⟨-r, by linarith, fun s hs hsT ↦ ?_⟩
          rw [Metric.mem_ball, Real.dist_eq] at hs
          have hs0 : 0 ≤ s := by
            rcases hsT with rfl | ⟨n, rfl⟩
            · exact le_rfl
            · positivity
          linarith [(abs_lt.mp hs).2]
        · push Not at hr0
          obtain ⟨N, hN⟩ := exists_nat_one_div_lt hr0
          -- `r > 1/(N+1)` is separated from `{0} ∪ {1/(k+1) | k ≥ N}` and the finite set `k < N`
          let finset : Set ℝ :=
            insert (0 : ℝ) ((fun k : Fin N ↦ (1 : ℝ) / ((k.val : ℝ) + 1)) '' univ)
          have hfincl : IsClosed finset :=
            (finite_singleton (0 : ℝ) |>.union (finite_univ.image _)).isClosed
          have hrnot1 : r ∉ finset := by
            rintro (rfl | ⟨k, _, rfl⟩)
            · exact hr CombSpace.zero_mem_teeth
            · exact hr (CombSpace.one_div_succ_mem_teeth k.val)
          obtain ⟨ε, hεpos, hεball⟩ := Metric.isOpen_iff.mp hfincl.isOpen_compl r hrnot1
          refine ⟨min ε (r - 1 / ((N : ℝ) + 1)), lt_min hεpos (by linarith), fun s hs hsT ↦ ?_⟩
          rw [Metric.mem_ball, Real.dist_eq] at hs
          rcases hsT with rfl | ⟨k, rfl⟩
          · exact hεball (Metric.mem_ball.mpr (lt_of_lt_of_le hs (min_le_left _ _))) (Or.inl rfl)
          · by_cases hk : k < N
            · exact hεball (Metric.mem_ball.mpr (lt_of_lt_of_le hs (min_le_left _ _)))
                (Or.inr ⟨⟨k, hk⟩, mem_univ _, rfl⟩)
            · have hle : 1 / ((k : ℝ) + 1) ≤ 1 / ((N : ℝ) + 1) :=
                one_div_le_one_div_of_le (by positivity)
                  (by exact_mod_cast Nat.add_le_add_right (not_lt.mp hk) 1)
              have hlt2 : |1 / ((k : ℝ) + 1) - r| < r - 1 / ((N : ℝ) + 1) :=
                lt_of_lt_of_le hs (min_le_right _ _)
              linarith [(abs_lt.mp hlt2).1]
      have : LocallyCompactSpace CombSpace.teeth := hteeth_cl.locallyCompactSpace
      obtain ⟨K, hKnhds, hKB, hKcomp⟩ := LocallyCompactSpace.local_compact_nhds t B hB
      let L : Set IntegerBroom := OpenExtension.some '' (Ici n ×ˢ K)
      refine ⟨L, ?_, ?_,
        (hIci_comp.prod hKcomp).image OpenExtension.isOpenEmbedding_some.continuous⟩
      · have hprod : (Ici n ×ˢ K : Set IntegerBroom.Spokes) ∈ 𝓝 (n, t) :=
          prod_mem_nhds (hIci_open.mem_nhds (Set.mem_Ici.mpr le_rfl)) hKnhds
        exact OpenExtension.isOpenEmbedding_some.image_mem_nhds.mpr hprod
      · rintro _ ⟨⟨m, s⟩, ⟨hm, hs⟩, rfl⟩
        exact hAB ⟨hIci hm, hKB hs⟩

end TopologyByExample.TailCleanupMainClosures

end

end _Consolidated_004
