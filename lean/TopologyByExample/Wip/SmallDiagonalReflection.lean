/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.OpenProblems.Solutions.TbeOp1090.ConvergentFreeSequence
public import TopologyByExample.Spaces.CompactHausdorffBatch4Independence
public import TopologyByExample.Theorems.HausdorffPathImage
public import TopologyByExample.OpenProblems.Definitions
public import TopologyByExample.Spaces.OmegaOne
public import Mathlib.Topology.UrysohnsLemma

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

/-- A chain of countable closed tests suffices if each final cell is Lindelöf inside A. -/
theorem Captures.lindelof (h : Captures A) (F : OmegaOne → Set (Set X)) (hm : Monotone F)
    (hf : ∀ a, (F a).Countable) (hc : ∀ a, ∀ D ∈ F a, IsClosed D)
    (hl : ∀ x ∈ A, IsLindelof (A ∩ cell (⋃ a, F a) x)) : IsLindelof A := by
  classical
  refine isLindelof_iff_countable_subcover.mpr ?_
  intro ι U ho hU
  let B (a : OmegaOne) := {x ∈ A | ∃ t : Set ι, t.Countable ∧
    A ∩ cell (F a) x ⊆ ⋃ i ∈ t, U i}
  have cov : A ⊆ ⋃ a, B a := by
    intro x hx
    obtain ⟨t, ht, hs⟩ := (hl x hx).elim_countable_subcover U ho (inter_subset_left.trans hU)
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
  have hv : A ⊆ ⋃ a, V a := by
    intro x hx
    obtain ⟨a, ha⟩ := mem_iUnion.mp (cov hx)
    obtain ⟨i, hi, hu⟩ := mem_iUnion₂.mp (hs a ha)
    exact mem_iUnion.mpr ⟨a, mem_iUnion₂.mpr ⟨i, mem_iUnion₂.mpr ⟨a, mem_Iic.mpr le_rfl, hi⟩, hu⟩⟩
  have mono : Monotone V := by
    intro a b hab x hx
    obtain ⟨i, hi, hu⟩ := mem_iUnion₂.mp hx
    obtain ⟨c, hc', hj'⟩ := mem_iUnion₂.mp hi
    exact mem_iUnion₂.mpr ⟨i, mem_iUnion₂.mpr ⟨c, le_trans hc' hab, hj'⟩, hu⟩
  obtain ⟨a, ha⟩ := bounded_cover h V (fun _ ↦ isOpen_biUnion fun i _ ↦ ho i) mono hv
  exact ⟨I a, (OmegaOne.countable_Iic a).biUnion fun b _ ↦ hj b, ha⟩

private theorem metrizable_of_offDiag [CompactSpace X] [T2Space X]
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
    Solutions.TbeOp1090.exists_tendsto_freeSequence_of_not_countablyTight hn nc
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

private theorem restrict_small (h : HasSmallDiagonal X) (Y : Set X) : HasSmallDiagonal Y := by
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
  have he : cell (⋃ a, F a) x = q ⁻¹' {q x} := by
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
  rw [he]
  exact hm _

end TopologyByExample.SmallDiagonalReflection
