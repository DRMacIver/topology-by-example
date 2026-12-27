/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.Subspaces.DiamondStar
import all TopologyByExample.Theorems.Subspaces.DiamondStar
import all TopologyByExample.Theorems.Subspaces.BoundedSupportBasis

/-!
# Normal subspaces of products with bounded support order

Assume diamond-star on ω₁. Let a normal Hausdorff space embed in a product
of ω₁ second-countable regular pointed spaces. If the order types of the
supports are bounded by a single countable ordinal, the space is countably
paracompact.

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

namespace Presentation

-- If the first witnessing cut has any earlier club member, it has a
-- predecessor there. A single code bounds every earlier club member.
private theorem previous_cut (P : Presentation F S) {C : Set Ω} (hC : IsClub C)
    {W : Set Y} {x : Y} {b : Ω}
    (hxb : x ∈ P.cut W b) (hmin : ∀ a ∈ C, x ∈ P.cut W a → b ≤ a)
    (hne : (C ∩ Iio b).Nonempty) :
    ∃ d ∈ C, x ∉ P.cut W d ∧ ∀ a ∈ C, a < b → a ≤ d := by
  obtain ⟨i, ⟨hi, hib⟩, hxi⟩ := mem_iUnion₂.mp hxb
  let A := C ∩ Iio b
  have hbound : i ∈ upperBounds A := by
    intro a ha
    exact le_of_not_gt fun hia ↦ (not_le_of_gt ha.2) (hmin a ha.1
      (mem_iUnion₂.mpr ⟨i, ⟨hi, hia⟩, hxi⟩))
  have hn : (upperBounds A).Nonempty := ⟨i, hbound⟩
  let d := wellFounded_lt.min (upperBounds A) hn
  have hd : IsLUB A d :=
    ⟨wellFounded_lt.min_mem _ hn, fun _ h ↦ le_of_not_gt (wellFounded_lt.not_lt_min _ h)⟩
  have hdc := hC.isLUB_mem inter_subset_left hne hd
  exact ⟨d, hdc, fun h ↦ not_le_of_gt (lt_of_le_of_lt (hd.2 hbound) hib) (hmin d hdc h),
    fun _ ha hab ↦ hd.1 ⟨ha, hab⟩⟩

-- At club many cuts the portion of an open set seen in the closure
-- of the earlier supports is already covered by earlier boxes.
private def Reflects (P : Presentation F S) : Prop :=
  ∀ W, IsOpen W → ∃ D : Set Ω, IsClub D ∧ ∀ a ∈ D, ∀ x ∈ W,
    x ∈ closure {y | S y ⊆ Iio a} → x ∈ P.cut W a

private theorem reflects_open (P : Presentation F S) (ho : ∀ j, IsOpen {x | j ∈ S x}) :
    P.Reflects := by
  intro W hw
  obtain ⟨E, hE, he⟩ := P.occupied W
  refine ⟨E, hE, fun a ha x hx h ↦ ?_⟩
  obtain ⟨b, hb, hxb, -⟩ := P.first_cut hE hw hx
  by_contra hn
  obtain ⟨j, hj, haj, -⟩ := he a ha b hb x hxb hn
  obtain ⟨y, hy, hs⟩ := mem_closure_iff.mp h _ (ho j) hj
  exact haj.not_gt (hs hy)

-- Each retained group R a has all its active coordinates below the next
-- cut. Reflection excludes groups earlier than the first witnessing
-- block, and the witness itself excludes later groups.
private theorem groups (P : Presentation F S) (ha : Antitone F) (hs : ∀ x, (S x).Countable)
    (ho : P.Reflects) (V : Region F)
    (R : Ω → Set Y) (hr : ∀ a, (R a).Countable)
    (hR : ∀ a, R a ⊆ V.core \ P.cut V.outer a) :
    ∃ C : Set Ω, IsClub C ∧ LocallyFinite (fun a : C ↦ R a) ∧
      ∀ a : C, Shrinks F (closure (R a)) := by
  let L (a) := ⋃ x ∈ R a, S x
  have hL (a) : (L a).Countable := (hr a).biUnion fun x _ ↦ hs x
  obtain ⟨E, hE, he⟩ := ho V.outer V.op
  let C := E ∩ {a : Ω | ∀ b < a, L b ⊆ Iio a}
  have hc : IsClub C := hE.inter uncountable_cof (club_of_bounds L hL)
  have below (a b : Ω) (hb : b ∈ C) (hab : a < b) (y) (hy : y ∈ R a) :
      S y ⊆ Iio b :=
    fun j hj ↦ hb.2 a hab (mem_iUnion₂.mpr ⟨y, hy, hj⟩)
  refine ⟨C, hc, fun x ↦ ?_, fun a ↦ ?_⟩
  · by_cases hx : x ∈ V.core
    · obtain ⟨b, -, hxb, hmin⟩ := P.first_cut hc V.op (V.sub hx)
      have hlt (a : C) (y) (hy : y ∈ R a) (hby : y ∈ P.cut V.outer b) : a.val < b :=
        lt_of_not_ge fun h ↦ (hR a hy).2 (P.cut_mono _ h hby)
      by_cases hn : (C ∩ Iio b).Nonempty
      · obtain ⟨d, hd, hxd, hlast⟩ := P.previous_cut hc hxb hmin hn
        refine ⟨P.cut V.outer b ∩ (closure {y | S y ⊆ Iio d})ᶜ,
          ((P.cut_open _ _).inter isClosed_closure.isOpen_compl).mem_nhds
            ⟨hxb, fun hx' ↦ hxd (he d hd.1 x (V.sub hx) hx')⟩,
          (finite_singleton (⟨d, hd⟩ : C)).subset ?_⟩
        rintro a ⟨y, hy, hby, hmiss⟩
        apply Subtype.ext
        exact le_antisymm (hlast a a.property (hlt a y hy hby)) (le_of_not_gt fun had ↦
          hmiss (subset_closure (below a d hd had y hy)))
      · refine ⟨P.cut V.outer b, (P.cut_open _ _).mem_nhds hxb, finite_empty.subset ?_⟩
        exact fun a ⟨y, hy, hby⟩ ↦ (hn ⟨a, a.property, hlt a y hy hby⟩).elim
    · exact ⟨V.coreᶜ, V.closed.isOpen_compl.mem_nhds hx,
        finite_empty.subset fun a ⟨_, hy, h⟩ ↦ (h (hR a hy).1).elim⟩
  · obtain ⟨b, hab⟩ := exists_gt a.val
    obtain ⟨c, hcc, hbc⟩ := hc.isCofinal b
    refine smaller (P.cut_small ha V.outer c) ?_
    intro x hx
    have hxc : x ∈ V.core :=
      closure_minimal (fun _ hy ↦ (hR a hy).1) V.closed hx
    exact he c hcc.1 x (V.sub hxc)
      (closure_mono (fun y hy ↦ below a c hcc (hab.trans_le hbc) y hy) hx)

private def controls (P : Presentation F S) (V W : Region F) (n : ℕ) (a : Ω) : Prop :=
  ∀ y ∈ V.core, y ∈ F n → y ∈ closure (P.cut W.outer a) → y ∈ P.cut V.outer a

-- Guesses are made before W is chosen. Its closure will avoid all the
-- representatives, so a correct guess cannot leave a counterexample.
private theorem representatives (P : Presentation F S) (hd : DiamondStar)
    (hc : ∀ n, IsClosed (F n)) (ha : Antitone F)
    (hs : ∀ x, (S x).Countable) (ho : P.Reflects) (V : Region F) (n : ℕ) :
    ∃ D : Set Y, IsClosed D ∧ D ⊆ F n ∧ Shrinks F D ∧ ∀ W : Region F,
      closure W.outer ⊆ Dᶜ → ∃ C : Set Ω, IsClub C ∧ ∀ a ∈ C, P.controls V W n a := by
  classical
  obtain ⟨G, hg, guess⟩ := hd
  let bad (a : Ω) (L : Set Ω) :=
    (V.core ∩ F n ∩ closure (⋃ i ∈ L, P.box i)) \ P.cut V.outer a
  let T (a) := {L ∈ G a | (bad a L).Nonempty}
  let p (a) (L : T a) := L.property.2.choose
  let R (a) := range (p a)
  have hr (a) : (R a).Countable := by
    have := ((hg a).mono (show T a ⊆ G a from fun _ h ↦ h.1)).to_subtype
    exact countable_range _
  have hR (a) : R a ⊆ V.core \ P.cut V.outer a :=
    range_subset_iff.mpr fun L ↦ ⟨L.property.2.choose_spec.1.1.1, L.property.2.choose_spec.2⟩
  obtain ⟨C, hC, hf, hshr⟩ := P.groups ha hs ho V R hr hR
  let D := ⋃ a : C, closure (R a)
  have hDF : D ⊆ F n := iUnion_subset fun _ ↦ closure_minimal
    (range_subset_iff.mpr fun L ↦ L.property.2.choose_spec.1.1.2) (hc n)
  have hD : Shrinks F D := by
    apply shrink_local ha hshr n
    intro y _
    obtain ⟨U, hu, hf'⟩ := hf.closure y
    obtain ⟨A, haU, hA, hy⟩ := mem_nhds_iff.mp hu
    refine ⟨A, hA, hy, hf'.subset ?_⟩
    exact fun _ ⟨x, hx, hxa⟩ ↦ ⟨x, hx, haU hxa⟩
  refine ⟨D, hf.closure.isClosed_iUnion fun _ ↦ isClosed_closure, hDF, hD, fun W hw ↦ ?_⟩
  obtain ⟨E, hE, hguess⟩ := guess (P.codes W.outer)
  refine ⟨C ∩ E, hC.inter uncountable_cof hE, fun a h y hy hyn hcl ↦ ?_⟩
  by_contra hmiss
  let L : T a := ⟨_, hguess a h.2, y, ⟨⟨hy, hyn⟩, hcl⟩, hmiss⟩
  have hW : p a L ∈ closure W.outer :=
    closure_mono (iUnion₂_subset fun i hi ↦ (P.eligible _ _ hi.1).1) L.property.2.choose_spec.1.2
  exact hw hW (mem_iUnion.mpr ⟨⟨a, h.1⟩, subset_closure (mem_range_self L)⟩)

-- At a limit stage there are countably many old regions. Their respective
-- representatives are chosen in successively smaller terms of F, so their
-- closed unions form a locally finite family.
private theorem iterate [NormalSpace Y] (P : Presentation F S) (hd : DiamondStar)
    (hc : ∀ n, IsClosed (F n)) (ha : Antitone F) (hF : ⋂ n, F n = ∅)
    (hs : ∀ x, (S x).Countable) (ho : P.Reflects)
    (I : Type*) [LinearOrder I] [WellFoundedLT I] [Countable I] :
    ∃ R : I → Region F, ∃ C : Set Ω, IsClub C ∧
      (∀ i j, i < j → ∃ n, ∀ a ∈ C, P.controls (R i) (R j) n a) ∧
      ∀ i, ∀ a ∈ C, ∀ b ∈ C, ∀ x, x ∈ P.cut (R i).outer b → x ∉ P.cut (R i).outer a →
        ∃ k ∈ S x, a ≤ k ∧ k < b := by
  classical
  obtain ⟨n, hn⟩ := exists_injective_nat I
  have step (j : I) (g : ∀ i, i < j → Region F) :
      ∃ W : Region F, ∀ i (h : i < j), ∃ D : Set Ω, IsClub D ∧
        ∀ a ∈ D, P.controls (g i h) W (n i) a := by
    choose A hA hsub hshr hrep using fun i : Iio j ↦
      P.representatives hd hc ha hs ho (g i i.property) (n i)
    have hl : LocallyFinite A := by
      intro x
      obtain ⟨m, hm⟩ := not_forall.mp fun h ↦ notMem_empty x (hF.subset (mem_iInter.mpr h))
      have hfin : {i : Iio j | n i < m}.Finite :=
        (finite_Iio m).preimage (hn.comp Subtype.val_injective).injOn
      refine ⟨(F m)ᶜ, (hc m).isOpen_compl.mem_nhds hm, hfin.subset ?_⟩
      exact fun i ⟨_, hi, h⟩ ↦ lt_of_not_ge fun hmi ↦ h (ha hmi (hsub i hi))
    obtain ⟨W, hw⟩ := region_avoiding hc (hl.isClosed_iUnion hA) (shrink_union ha hshr)
    exact ⟨W, fun i h ↦ hrep ⟨i, h⟩ W
      (hw.trans (compl_subset_compl.mpr (subset_iUnion A ⟨i, h⟩)))⟩
  let f (j : I) (g : ∀ i, i < j → Region F) := (step j g).choose
  let R := wellFounded_lt.fix (C := fun _ : I ↦ Region F) f
  let J := {p : I × I // p.1 < p.2}
  have ctl (p : J) : ∃ D : Set Ω, IsClub D ∧
      ∀ a ∈ D, P.controls (R p.val.1) (R p.val.2) (n p.val.1) a := by
    have eq (j : I) : R j = f j (fun i _ ↦ R i) := wellFounded_lt.fix_eq f j
    rw [eq p.val.2]
    exact (step p.val.2 (fun i _ ↦ R i)).choose_spec p.val.1 p.property
  choose D hd' hD using ctl
  choose E he hE using fun i ↦ P.occupied (R i).outer
  refine ⟨R, _, (IsClub.iInter_of_countable uncountable_cof hd').inter uncountable_cof
    (IsClub.iInter_of_countable uncountable_cof he), ?_, ?_⟩
  · exact fun i j h ↦ ⟨n i, fun a ha ↦ hD ⟨(i, j), h⟩ a (mem_iInter.mp ha.1 _)⟩
  · exact fun i a ha b hb ↦ hE i a (mem_iInter.mp ha.2 i) b (mem_iInter.mp hb.2 i)

-- The exceptional points where the later region has a witness as early
-- as the first witness for the former region form a shrinkable set.
private def exceptional (P : Presentation F S) (C : Set Ω) (V W : Region F) :=
  {x ∈ V.core | ∀ a ∈ C, x ∈ P.cut V.outer a → x ∈ P.cut W.outer a}

private theorem shrink_exceptional (P : Presentation F S) (ha : Antitone F)
    {C : Set Ω} (hc : IsClub C) {V W : Region F} {n : ℕ}
    (h : ∀ a ∈ C, P.controls V W n a) : Shrinks F (P.exceptional C V W) := by
  let A (a : C) := {x ∈ V.core | x ∈ P.cut W.outer a ∧
    ∀ b ∈ C, x ∈ P.cut V.outer b → a.val ≤ b}
  have hs (a) : Shrinks F (A a) :=
    smaller (P.cut_small ha _ _) fun _ hx ↦ hx.2.1
  have cov : P.exceptional C V W ⊆ ⋃ a, A a := by
    intro x hx
    obtain ⟨b, hb, hxb, hmin⟩ := P.first_cut hc V.op (V.sub hx.1)
    exact mem_iUnion.mpr ⟨⟨b, hb⟩, hx.1, hx.2 b hb hxb, hmin⟩
  refine smaller (shrink_local ha hs n ?_) cov
  intro y hyn
  by_cases hy : y ∈ V.core
  · obtain ⟨b, hb, hyb, hmin⟩ := P.first_cut hc V.op (V.sub hy)
    have ex : ∃ U, IsOpen U ∧ y ∈ U ∧ ∀ a ∈ C, a < b → Disjoint U (P.cut W.outer a) := by
      by_cases hn : (C ∩ Iio b).Nonempty
      · obtain ⟨d, hd, hyd, hlast⟩ := P.previous_cut hc hyb hmin hn
        refine ⟨(closure (P.cut W.outer d))ᶜ, isClosed_closure.isOpen_compl,
          fun hcl ↦ hyd (h d hd y hy hyn hcl), fun a ha hab ↦ ?_⟩
        exact disjoint_left.mpr fun _ hx ha' ↦
          hx (subset_closure (P.cut_mono _ (hlast a ha hab) ha'))
      · exact ⟨univ, isOpen_univ, mem_univ _, fun a ha hab ↦ (hn ⟨a, ha, hab⟩).elim⟩
    obtain ⟨U, hu, hyu, hd⟩ := ex
    refine ⟨P.cut V.outer b ∩ U, (P.cut_open _ _).inter hu, ⟨hyb, hyu⟩,
      (finite_singleton (⟨b, hb⟩ : C)).subset ?_⟩
    rintro a ⟨x, hx, hxb, hxu⟩
    exact Subtype.ext (le_antisymm (hx.2.2 b hb hxb) (le_of_not_gt fun hab ↦
      disjoint_left.mp (hd a a.property hab) hxu hx.2.1))
  · exact ⟨V.coreᶜ, V.closed.isOpen_compl, hy, finite_empty.subset
      fun _ ⟨_, hx, h'⟩ ↦ (h' hx.1).elim⟩

private theorem shrink_bounded [NormalSpace Y] (P : Presentation F S) (hd : DiamondStar)
    (hc : ∀ n, IsClosed (F n)) (ha : Antitone F) (hF : ⋂ n, F n = ∅)
    (hs : ∀ x, (S x).Countable) (ho : P.Reflects)
    {o : Ordinal.{0}} (hcnt : o.card ≤ ℵ₀) {A : Set Y} (ht : ∀ x ∈ A, typeLT ↥(S x) < o) :
    Shrinks F A := by
  classical
  have : Countable o.ToType := Cardinal.mk_le_aleph0_iff.mp (by
    rw [Cardinal.mk_toType]
    exact hcnt)
  obtain ⟨R, C, hC, hctl, hocc⟩ := P.iterate hd hc ha hF hs ho o.ToType
  obtain ⟨a, haC⟩ := hC.nonempty
  let J := {p : o.ToType × o.ToType // p.1 < p.2}
  have hex (p : J) : Shrinks F (P.exceptional C (R p.val.1) (R p.val.2)) := by
    obtain ⟨_, h⟩ := hctl p.val.1 p.val.2 p.property
    exact P.shrink_exceptional ha hC h
  have hsmall (i) : Shrinks F ((R i).coreᶜ ∪ P.cut (R i).outer a) :=
    shrink_pair (R i).large (P.cut_small ha _ _)
  refine smaller (shrink_pair (shrink_union ha hsmall) (shrink_union ha hex)) ?_
  intro x hxA
  by_contra hx
  have hcore (i) : x ∈ (R i).core :=
    of_not_not fun h ↦ hx (.inl (mem_iUnion.mpr ⟨i, .inl h⟩))
  have hmiss (i) : x ∉ P.cut (R i).outer a :=
    fun h ↦ hx (.inl (mem_iUnion.mpr ⟨i, .inr h⟩))
  choose r hr hxr hmin using fun i ↦ P.first_cut hC (R i).op ((R i).sub (hcore i))
  have hm : StrictMono r := by
    intro i j hij
    by_contra! hle
    refine hx (.inr (mem_iUnion.mpr ⟨⟨(i, j), hij⟩, hcore i, fun b hb hxb ↦ ?_⟩))
    exact P.cut_mono _ (hle.trans (hmin i b hb hxb)) (hxr j)
  -- Each first witness uses an active coordinate above every earlier
  -- club cut. The selected coordinates therefore increase strictly.
  have ex (i) : ∃ k ∈ S x, k < r i ∧ ∀ b ∈ C, b < r i → b ≤ k := by
    have hi : a < r i := lt_of_not_ge fun h ↦ hmiss i (P.cut_mono _ h (hxr i))
    obtain ⟨d, hd, hxd, hlast⟩ := P.previous_cut hC (hxr i) (hmin i) ⟨a, haC, hi⟩
    obtain ⟨k, hk, hdk, hkr⟩ := hocc i d hd (r i) (hr i) x (hxr i) hxd
    exact ⟨k, hk, hkr, fun b hb hbi ↦ (hlast b hb hbi).trans hdk⟩
  choose k hk hkr hlast using ex
  apply (ht x hxA).not_ge
  rw [← Ordinal.type_toType o]
  exact (RelEmbedding.ofMonotone (fun i ↦ (⟨k i, hk i⟩ : S x)) fun i j hij ↦
    (hkr i).trans_le (hlast j (r i) (hr i) (hm hij))).ordinal_type_le

end Presentation

end SupportBounds

open SupportBounds

/-- Under diamond-star, a normal subspace of a product of ω₁ second-countable
regular Hausdorff spaces is countably paracompact whenever the supports in
this representation have order type below one fixed countable ordinal. -/
theorem countablyParacompact_of_diamondStar_boundedSupport [NormalSpace Y] (hd : DiamondStar)
    {X : Ω → Type*} [∀ i, TopologicalSpace (X i)] [∀ i, SecondCountableTopology (X i)]
    [∀ i, T3Space (X i)] {e : Y → ∀ i, X i} (he : IsEmbedding e) (z : ∀ i, X i)
    {o : Ordinal.{0}} (hcnt : o.card ≤ ℵ₀)
    (ht : ∀ x, typeLT ↥{i | e x i ≠ z i} < o) : CountablyParacompactSpace Y := by
  have hs (x) : (support e z x).Countable := countable_of_type hcnt (ht x)
  have ho (i) : IsOpen {x | i ∈ support e z x} :=
    isOpen_ne_fun ((continuous_apply i).comp he.continuous) continuous_const
  refine paracompact_of_shrinks fun F hc ha he' ↦ ?_
  obtain ⟨P⟩ := presentation he.isInducing hs hc he'
  exact P.shrink_bounded hd hc ha he' hs (P.reflects_open ho) hcnt fun x _ ↦ ht x

end TopologyByExample.Subspaces
