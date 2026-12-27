/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.Subspaces.DiamondStar
import all TopologyByExample.Theorems.Subspaces.DiamondStar

/-!
# Countable closed refinements in products indexed by ω₁

For each open set, consider the basic boxes with closed enlargements
contained in the set and missing some term of a fixed decreasing
sequence of closed sets. On a club, acquiring a witness between two
cuts requires an active coordinate between the same two cuts.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

public section

open Set Order Topology TopologicalSpace
open scoped Cardinal Ordinal

namespace TopologyByExample.Subspaces

open OrdinalCombinatorics LindelofPieces

local notation "Ω" => OrdinalCombinatorics.OmegaOne

variable {Y : Type*} [TopologicalSpace Y]

namespace SupportBounds

variable {F : ℕ → Set Y} {S : Y → Set Ω}

private def initialBoxes (B : Ω → Set Y) (L : Set Ω) (a : Ω) :=
  ⋃ i ∈ L ∩ Iio a, B i

-- A box is eligible for W if its closed enlargement lies in W and misses
-- a term of F. On a club, acquiring a witness between two cuts requires
-- an active coordinate between the same two cuts.
private structure Presentation (F : ℕ → Set Y) (S : Y → Set Ω) where
  box : Ω → Set Y
  codes : Set Y → Set Ω
  isOpen : ∀ i, IsOpen (box i)
  eligible : ∀ W i, i ∈ codes W → box i ⊆ W ∧ ∃ n, closure (box i) ⊆ (F n)ᶜ
  covers : ∀ W, IsOpen W → ∀ x ∈ W, ∃ i ∈ codes W, x ∈ box i
  occupied : ∀ W, ∃ D : Set Ω, IsClub D ∧ ∀ a ∈ D, ∀ b ∈ D, ∀ x,
    x ∈ initialBoxes box (codes W) b → x ∉ initialBoxes box (codes W) a →
      ∃ j ∈ S x, a ≤ j ∧ j < b

private abbrev Tests := Finset (Ω × ℕ)

private theorem tests_equiv : Nonempty (Ω ≃ Tests) := by
  have h : ℵ₀ ≤ Cardinal.mk Ω := by
    rw [RudinDowker.cardinal_index]
    exact Cardinal.aleph0_le_aleph _
  apply Cardinal.eq.mp
  unfold Tests
  rw [Cardinal.mk_finset_of_infinite, Cardinal.mk_prod, Cardinal.lift_id,
    Cardinal.lift_id, Cardinal.mk_nat, Cardinal.mul_aleph0_eq h]

-- Close the club under both coding and decoding finite tests.
private theorem coding_club (p : Ω ≃ Tests) :
    ∃ D : Set Ω, IsClub D ∧ ∀ a ∈ D, ∀ i, i < a ↔ ∀ t ∈ p i, t.1 < a := by
  let A (b : Ω) := {i | ∀ t ∈ p i, t.1 ≤ b}
  have hA (b) : (A b).Countable := by
    obtain ⟨c, hc⟩ := exists_gt b
    have h : (Iic b).Countable := (to_countable (Iio c)).mono fun _ hi ↦
      lt_of_le_of_lt hi hc
    refine ((countable_ofPred_finite_subset (h.prod (countable_univ (α := ℕ)))).preimage
      (Finset.coe_injective.comp p.injective)).mono ?_
    exact fun i hi ↦ ⟨(p i).finite_toSet, fun t ht ↦ ⟨hi t ht, mem_univ _⟩⟩
  let L (b : Ω) := Prod.fst '' (p b : Set (Ω × ℕ))
  have hL (b) : (L b).Countable := (p b).countable_toSet.image _
  refine ⟨_, ((club_of_bounds A hA).inter uncountable_cof
    (club_of_bounds L hL)).inter_Ioi (p.symm ∅), fun a ha i ↦ ⟨?_, ?_⟩⟩
  · exact fun hi t ht ↦ ha.1.2 i hi (mem_image_of_mem _ ht)
  · intro hi
    rcases (p i).eq_empty_or_nonempty with he | hn
    · have e : i = p.symm ∅ := p.eq_symm_apply.mpr he
      exact e.symm ▸ (show p.symm ∅ < a from ha.2)
    obtain ⟨t, ht, hmax⟩ := (p i).exists_max_image Prod.fst hn
    exact ha.1.1 t.1 (hi _ ht) (show i ∈ A t.1 from hmax)

section Coordinates

variable {X : Ω → Type*} [∀ i, TopologicalSpace (X i)]
  {e : Y → ∀ i, X i} {z : ∀ i, X i}

private def support (e : Y → ∀ i, X i) (z : ∀ i, X i) (x : Y) : Set Ω :=
  {i | e x i ≠ z i}

private def boxAt (e : Y → ∀ i, X i) (U : ∀ i, ℕ → Set (X i)) (T : Tests) :=
  ⋂ t ∈ T, {y | e y t.1 ∈ U t.1 t.2}

private theorem coordinate_basis [∀ i, SecondCountableTopology (X i)] (z : ∀ i, X i) :
    ∃ U : ∀ i, ℕ → Set (X i), ∀ i, IsTopologicalBasis (range (U i)) := by
  have ex (i : Ω) : ∃ U : ℕ → Set (X i), IsTopologicalBasis (range U) := by
    obtain ⟨b, hb, -, h⟩ := exists_countable_basis (X i)
    obtain ⟨V, hv, -⟩ := h.isOpen_iff.mp isOpen_univ (z i) (mem_univ _)
    obtain ⟨U, rfl⟩ := hb.exists_eq_range ⟨V, hv⟩
    exact ⟨U, h⟩
  choose U hu using ex
  exact ⟨U, hu⟩

private theorem box_basis [∀ i, RegularSpace (X i)] (he : IsInducing e)
    {U : ∀ i, ℕ → Set (X i)} (hU : ∀ i, IsTopologicalBasis (range (U i)))
    {W : Set Y} (hw : IsOpen W) {x : Y} (hx : x ∈ W) :
    ∃ T : Tests, x ∈ boxAt e U T ∧ boxAt e (fun i n ↦ closure (U i n)) T ⊆ W := by
  classical
  obtain ⟨V, hv, rfl⟩ := he.isOpen_iff.mp hw
  obtain ⟨I, v, hi, hsub⟩ := isOpen_pi_iff.mp hv (e x) hx
  have ex (i) (h : i ∈ I) : ∃ n, e x i ∈ U i n ∧ closure (U i n) ⊆ v i := by
    obtain ⟨K, hK, hcl, hkv⟩ :=
      exists_mem_nhds_isClosed_subset ((hi i h).1.mem_nhds (hi i h).2)
    obtain ⟨_, ⟨n, rfl⟩, hn, hnk⟩ := (hU i).mem_nhds_iff.mp hK
    exact ⟨n, hn, (closure_minimal hnk hcl).trans hkv⟩
  choose! n hn hcl using ex
  refine ⟨I.image fun i ↦ (i, n i), mem_iInter₂.mpr fun t ht ↦ ?_, fun y hy ↦ ?_⟩
  · obtain ⟨i, h, rfl⟩ := Finset.mem_image.mp ht
    exact hn i h
  · exact hsub fun i h ↦ hcl i h (mem_iInter₂.mp hy (i, n i)
      (Finset.mem_image.mpr ⟨i, h, rfl⟩))

/-- For a set of points with countable support, the projections obtained
by resetting all coordinates above a cut to the distinguished values
belong to its closure on a club of cuts. -/
theorem exists_club_projection_mem_closure [∀ i, SecondCountableTopology (X i)]
    [∀ i, RegularSpace (X i)] (z : ∀ i, X i) {A : Set (∀ i, X i)}
    (hs : ∀ x ∈ A, {i | x i ≠ z i}.Countable) :
    ∃ C : Set Ω, IsClub C ∧ ∀ a ∈ C, ∀ x ∈ A,
      (fun i ↦ if i < a then x i else z i) ∈ closure A := by
  classical
  obtain ⟨U, hu⟩ := coordinate_basis z
  obtain ⟨p⟩ := tests_equiv
  obtain ⟨E, hE, hp⟩ := coding_club p
  let B (i) := A ∩ boxAt id U (p i)
  let L (i) := ⋃ h : (B i).Nonempty, {j | h.choose j ≠ z j}
  have hL (i) : (L i).Countable := countable_iUnion fun h ↦ hs _ h.choose_spec.1
  refine ⟨_, hE.inter uncountable_cof (club_of_bounds L hL), fun a ha x hx ↦ ?_⟩
  refine mem_closure_iff.mpr fun V hv hxv ↦ ?_
  obtain ⟨T, ht, hT⟩ := box_basis IsInducing.id hu hv hxv
  let i := p.symm (T.filter fun t ↦ t.1 < a)
  have hi (t) : t ∈ p i ↔ t ∈ T ∧ t.1 < a := by
    rw [show p i = _ from p.apply_symm_apply _, Finset.mem_filter]
  have hia : i < a := (hp a ha.1 i).mpr fun t ht ↦ ((hi t).mp ht).2
  have hB : (B i).Nonempty := by
    refine ⟨x, hx, mem_iInter₂.mpr fun t hti ↦ ?_⟩
    obtain ⟨htT, hta⟩ := (hi t).mp hti
    have h := mem_iInter₂.mp ht t htT
    change (if t.1 < a then x t.1 else z t.1) ∈ U t.1 t.2 at h
    rwa [ite_eq_left hta] at h
  refine ⟨hB.choose, hT (mem_iInter₂.mpr fun t htT ↦ ?_), hB.choose_spec.1⟩
  apply subset_closure
  by_cases hta : t.1 < a
  · exact mem_iInter₂.mp hB.choose_spec.2 t ((hi t).mpr ⟨htT, hta⟩)
  have h0 : hB.choose t.1 = z t.1 := of_not_not fun hh ↦
    hta (ha.2 i hia (mem_iUnion.mpr ⟨hB, hh⟩))
  have h := mem_iInter₂.mp ht t htT
  change (if t.1 < a then x t.1 else z t.1) ∈ U t.1 t.2 at h
  change hB.choose t.1 ∈ U t.1 t.2
  rw [h0]
  rwa [ite_eq_right hta] at h

private def eligibleCodes (K : Ω → Set Y) (F : ℕ → Set Y) (W : Set Y) :=
  {i | ∃ n, K i ⊆ W ∩ (F n)ᶜ}

-- Each failed inclusion has a counterexample with countable support.
-- After closing under those supports, negative tests above the cut
-- may be dropped when the point has no active coordinate in that interval.
omit [TopologicalSpace Y] in
private theorem occupied_boxes (hs : ∀ x, (support e z x).Countable)
    (p : Ω ≃ Tests) (U : ∀ i, ℕ → Set (X i)) (F : ℕ → Set Y) (W : Set Y) :
    let B := fun i ↦ boxAt e U (p i)
    let K := fun i ↦ boxAt e (fun j n ↦ closure (U j n)) (p i)
    ∃ D : Set Ω, IsClub D ∧ ∀ a ∈ D, ∀ b ∈ D, ∀ x,
      x ∈ initialBoxes B (eligibleCodes K F W) b →
      x ∉ initialBoxes B (eligibleCodes K F W) a →
        ∃ j ∈ support e z x, a ≤ j ∧ j < b := by
  classical
  intro B K
  let bad (i : Ω) (n : ℕ) := K i \ (W ∩ (F n)ᶜ)
  let R (i : Ω) := ⋃ n, ⋃ h : (bad i n).Nonempty, support e z h.choose
  have hr (i) : (R i).Countable := countable_iUnion fun n ↦ countable_iUnion fun h ↦ hs _
  obtain ⟨C, hc, hp⟩ := coding_club p
  refine ⟨_, hc.inter uncountable_cof (club_of_bounds R hr), fun a ha b hb x hxb hxa ↦ ?_⟩
  obtain ⟨j, ⟨⟨n, hj⟩, hjb⟩, hxj⟩ := mem_iUnion₂.mp hxb
  by_contra h
  let i := p.symm ((p j).filter fun t ↦ t.1 < a)
  have hi (t) : t ∈ p i ↔ t ∈ p j ∧ t.1 < a := by
    rw [show p i = _ from p.apply_symm_apply _, Finset.mem_filter]
  have hia : i < a := (hp a ha.1 i).mpr fun t ht ↦ ((hi t).mp ht).2
  apply hxa
  refine mem_iUnion₂.mpr ⟨i, ⟨⟨n, ?_⟩, hia⟩,
    mem_iInter₂.mpr fun t ht ↦ mem_iInter₂.mp hxj t ((hi t).mp ht).1⟩
  by_contra hbad
  have hne : (bad i n).Nonempty := not_subset.mp hbad
  obtain ⟨hy, hymiss⟩ := hne.choose_spec
  apply hymiss
  apply hj
  refine mem_iInter₂.mpr fun t ht ↦ ?_
  by_cases hta : t.1 < a
  · exact mem_iInter₂.mp hy t ((hi t).mpr ⟨ht, hta⟩)
  have hx0 : e x t.1 = z t.1 := of_not_not fun hx0 ↦
    h ⟨t.1, hx0, le_of_not_gt hta, (hp b hb.1 j).mp hjb t ht⟩
  have hy0 : e hne.choose t.1 = z t.1 := of_not_not fun hy0 ↦
    hta (ha.2 i hia (mem_iUnion.mpr ⟨n, mem_iUnion.mpr ⟨hne, hy0⟩⟩))
  change e hne.choose t.1 ∈ closure (U t.1 t.2)
  rw [hy0, ← hx0]
  exact subset_closure (mem_iInter₂.mp hxj t ht)

private theorem presentation [∀ i, SecondCountableTopology (X i)]
    [∀ i, RegularSpace (X i)] (he : IsInducing e) (hs : ∀ x, (support e z x).Countable)
    (hc : ∀ n, IsClosed (F n)) (hF : ⋂ n, F n = ∅) :
    Nonempty (Presentation F (support e z)) := by
  classical
  obtain ⟨U, hu⟩ := coordinate_basis z
  obtain ⟨p⟩ := tests_equiv
  let B := fun i ↦ boxAt e U (p i)
  let K := fun i ↦ boxAt e (fun j n ↦ closure (U j n)) (p i)
  have hK (i) : closure (B i) ⊆ K i :=
    closure_minimal (iInter₂_mono fun _ _ ↦ fun _ hx ↦ subset_closure hx)
      (isClosed_iInter fun t ↦ isClosed_iInter fun _ ↦
        isClosed_closure.preimage ((continuous_apply t.1).comp he.continuous))
  refine ⟨B, eligibleCodes K F, fun i ↦ (p i).finite_toSet.isOpen_biInter fun t _ ↦
    ((hu t.1).isOpen (mem_range_self t.2)).preimage ((continuous_apply t.1).comp he.continuous),
    ?_, ?_, occupied_boxes hs p U F⟩
  · rintro W i ⟨n, hn⟩
    exact ⟨subset_closure.trans ((hK i).trans (hn.trans inter_subset_left)),
      n, (hK i).trans (hn.trans inter_subset_right)⟩
  · intro W hw x hx
    obtain ⟨n, hn⟩ := not_forall.mp fun h ↦ notMem_empty x (hF.subset (mem_iInter.mpr h))
    obtain ⟨T, ht, hT⟩ := box_basis he hu (hw.inter (hc n).isOpen_compl) (x := x) ⟨hx, hn⟩
    exact ⟨p.symm T, ⟨n, by unfold K; rw [p.apply_symm_apply]; exact hT⟩,
      by unfold B; rw [p.apply_symm_apply]; exact ht⟩

end Coordinates

section Shrinking

private theorem smaller {A B : Set Y} (hb : Shrinks F B) (hab : A ⊆ B) : Shrinks F A := by
  obtain ⟨K, hK, hsub, hcov⟩ := hb
  exact ⟨K, hK, hsub, hab.trans hcov⟩

private theorem shrink_countable (ha : Antitone F) {I : Type*} [Countable I] (A : I → Set Y)
    (hc : ∀ i, IsClosed (A i)) (hs : ∀ i, ∃ n, A i ⊆ (F n)ᶜ) :
    Shrinks F (⋃ i, A i) := by
  choose n hn using hs
  obtain ⟨e, he⟩ := exists_injective_nat I
  let D (m : ℕ) := {i | e i ≤ m ∧ n i ≤ m}
  have hd (m) : (D m).Finite := ((finite_Iic m).preimage he.injOn).subset fun _ h ↦ h.1
  refine ⟨fun m ↦ ⋃ i ∈ D m, A i, fun m ↦ (hd m).isClosed_biUnion fun i _ ↦ hc i,
    fun m ↦ iUnion₂_subset fun i hi ↦ (hn i).trans (compl_subset_compl.mpr (ha hi.2)),
    iUnion_subset fun i ↦ subset_iUnion_of_subset (max (e i) (n i)) ?_⟩
  exact subset_iUnion₂_of_subset i ⟨le_max_left _ _, le_max_right _ _⟩ (Subset.refl _)

private theorem shrink_union (ha : Antitone F) {I : Type*} [Countable I] {A : I → Set Y}
    (h : ∀ i, Shrinks F (A i)) : Shrinks F (⋃ i, A i) := by
  choose K hk hs hcov using h
  refine smaller (shrink_countable ha (fun p : I × ℕ ↦ K p.1 p.2)
    (fun p ↦ hk _ _) fun p ↦ ⟨_, hs p.1 p.2⟩) ?_
  exact iUnion_subset fun i ↦ (hcov i).trans (iUnion_subset fun n ↦
    subset_iUnion_of_subset (i, n) (Subset.refl _))

-- Local finiteness is needed only at a single term of F. All later
-- terms lie there, so the closures of the diagonal unions still miss them.
private theorem shrink_local (ha : Antitone F) {I : Type*} {A : I → Set Y}
    (h : ∀ i, Shrinks F (A i)) (n : ℕ)
    (hl : ∀ y ∈ F n, ∃ U, IsOpen U ∧ y ∈ U ∧ {i | (A i ∩ U).Nonempty}.Finite) :
    Shrinks F (⋃ i, A i) := by
  choose K hk hs hcov using h
  let L (m) := ⋃ i, A i ∩ K i m
  have hL (m) : closure (L m) ⊆ (F (max n m))ᶜ := by
    intro y hy hF
    obtain ⟨U, hu, hyu, hf⟩ := hl y (ha (le_max_left n m) hF)
    let J := {i | (A i ∩ U).Nonempty}
    have hv : IsOpen (U \ ⋃ i ∈ J, K i m) :=
      hu.sdiff (hf.isClosed_biUnion fun i _ ↦ hk i m)
    have hyv : y ∈ U \ ⋃ i ∈ J, K i m := by
      refine ⟨hyu, fun h ↦ ?_⟩
      obtain ⟨i, -, hi⟩ := mem_iUnion₂.mp h
      exact hs i m hi (ha (le_max_right n m) hF)
    obtain ⟨x, ⟨hx, hxm⟩, hxL⟩ := mem_closure_iff.mp hy _ hv hyv
    obtain ⟨i, hi, hk'⟩ := mem_iUnion.mp hxL
    exact hxm (mem_iUnion₂.mpr ⟨i, ⟨x, hi, hx⟩, hk'⟩)
  refine smaller (shrink_countable ha (fun m ↦ closure (L m))
    (fun _ ↦ isClosed_closure) fun m ↦ ⟨_, hL m⟩) ?_
  intro x hx
  obtain ⟨i, hi⟩ := mem_iUnion.mp hx
  obtain ⟨m, hm⟩ := mem_iUnion.mp (hcov i hi)
  exact mem_iUnion.mpr ⟨m, subset_closure (mem_iUnion.mpr ⟨i, hi, hm⟩)⟩

private structure Region (F : ℕ → Set Y) where
  core : Set Y
  outer : Set Y
  closed : IsClosed core
  op : IsOpen outer
  sub : core ⊆ outer
  large : Shrinks F coreᶜ

private theorem open_envelope [NormalSpace Y] (hc : ∀ n, IsClosed (F n))
    {D : Set Y} (hs : Shrinks F D) : ∃ V, IsOpen V ∧ D ⊆ V ∧ Shrinks F V := by
  obtain ⟨K, hk, hkF, hkD⟩ := hs
  choose V hv hvK hvF using fun n ↦
    normal_exists_closure_subset (hk n) (hc n).isOpen_compl (hkF n)
  exact ⟨_, isOpen_iUnion hv, hkD.trans (iUnion_mono hvK),
    fun n ↦ closure (V n), fun _ ↦ isClosed_closure, hvF, iUnion_mono fun _ ↦ subset_closure⟩

private theorem region_avoiding [NormalSpace Y] (hc : ∀ n, IsClosed (F n))
    {D : Set Y} (hd : IsClosed D) (hs : Shrinks F D) :
    ∃ R : Region F, closure R.outer ⊆ Dᶜ := by
  obtain ⟨V, hv, hD, hlarge⟩ := open_envelope hc hs
  obtain ⟨W, hw, hwH, hwD⟩ := normal_exists_closure_subset hv.isClosed_compl
    hd.isOpen_compl (compl_subset_compl.mpr hD)
  exact ⟨⟨Vᶜ, W, hv.isClosed_compl, hw, hwH, by rwa [compl_compl]⟩, hwD⟩

end Shrinking

namespace Presentation

private def cut (Q : Presentation F S) (W : Set Y) (a : Ω) : Set Y :=
  initialBoxes (Presentation.box Q) (Presentation.codes Q W) a

private theorem cut_open (P : Presentation F S) (W : Set Y) (a : Ω) : IsOpen (P.cut W a) :=
  isOpen_biUnion fun i _ ↦ P.isOpen i

private theorem cut_mono (P : Presentation F S) (W : Set Y) : Monotone (P.cut W) :=
  fun _ _ hab ↦ iUnion₂_subset fun i hi ↦
    subset_iUnion₂_of_subset i ⟨hi.1, lt_of_lt_of_le hi.2 hab⟩ (Subset.refl _)

private theorem cut_small (P : Presentation F S) (ha : Antitone F) (W : Set Y) (a : Ω) :
    Shrinks F (P.cut W a) := by
  let I := P.codes W ∩ Iio a
  have : Countable I := ((to_countable (Iio a)).mono
    (show I ⊆ Iio a from inter_subset_right)).to_subtype
  refine smaller (shrink_countable ha (fun i : I ↦ closure (P.box i))
    (fun _ ↦ isClosed_closure) fun i ↦ (P.eligible W i i.property.1).2) ?_
  exact iUnion₂_subset fun i hi ↦ subset_iUnion_of_subset ⟨i, hi⟩ subset_closure

private theorem first_cut (P : Presentation F S) {C : Set Ω} (hC : IsClub C)
    {W : Set Y} (hw : IsOpen W)
    {x : Y} (hx : x ∈ W) :
    ∃ b ∈ C, x ∈ P.cut W b ∧ ∀ a ∈ C, x ∈ P.cut W a → b ≤ a := by
  obtain ⟨i, hi, hxi⟩ := P.covers W hw x hx
  obtain ⟨j, hj⟩ := exists_gt i
  obtain ⟨b, hb, hjb⟩ := hC.isCofinal j
  let A := {a ∈ C | x ∈ P.cut W a}
  have hn : A.Nonempty := ⟨b, hb, mem_iUnion₂.mpr ⟨i, ⟨hi, hj.trans_le hjb⟩, hxi⟩⟩
  have hm := wellFounded_lt.min_mem A hn
  exact ⟨_, hm.1, hm.2, fun a ha h ↦
    le_of_not_gt (wellFounded_lt.not_lt_min A (show a ∈ A from ⟨ha, h⟩))⟩

private theorem shrink_pair {A B : Set Y} (hA : Shrinks F A) (hB : Shrinks F B) :
    Shrinks F (A ∪ B) := by
  obtain ⟨K, hk, hK, hKA⟩ := hA
  obtain ⟨L, hl, hL, hLB⟩ := hB
  refine ⟨fun n ↦ K n ∪ L n, fun n ↦ (hk n).union (hl n),
    fun n ↦ union_subset (hK n) (hL n), union_subset ?_ ?_⟩
  · exact hKA.trans (iUnion_mono fun _ ↦ subset_union_left)
  · exact hLB.trans (iUnion_mono fun _ ↦ subset_union_right)

end Presentation

private theorem countable_of_type {o : Ordinal.{0}} (hcnt : o.card ≤ ℵ₀)
    {s : Set Ω} (ht : typeLT ↥s < o) : s.Countable := by
  apply Cardinal.le_aleph0_iff_set_countable.mp
  rw [← Ordinal.card_type (α := s) (· < ·)]
  exact (Ordinal.card_le_card ht.le).trans hcnt

private theorem paracompact_of_shrinks [NormalSpace Y]
    (h : ∀ F : ℕ → Set Y, (∀ n, IsClosed (F n)) → Antitone F →
      ⋂ n, F n = ∅ → Shrinks F univ) : CountablyParacompactSpace Y := by
  apply countablyParacompactSpace_of_exists_open_iInter_closure_eq_empty
  intro F hc ha he
  obtain ⟨K, hk, hK, hcov⟩ := h F hc ha he
  choose V hv hVF hmiss using fun n ↦ normal_exists_closure_subset (hc n)
    (hk n).isOpen_compl (show F n ⊆ (K n)ᶜ from fun _ hx h ↦ hK n h hx)
  refine ⟨V, hv, hVF, eq_empty_of_forall_notMem fun x hx ↦ ?_⟩
  obtain ⟨n, hn⟩ := mem_iUnion.mp (hcov (mem_univ x))
  exact hmiss n (mem_iInter.mp hx n) hn

end SupportBounds

end TopologyByExample.Subspaces
