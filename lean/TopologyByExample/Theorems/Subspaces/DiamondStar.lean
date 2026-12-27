/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Axioms.Diamond
public import TopologyByExample.Theorems.Subspaces.Compacta
import TopologyByExample.Theorems.SparseTwin059

/-!
# Locally Lindelöf subspaces under diamond-star

Assuming diamond-star, a normal Hausdorff meta-Lindelöf space of weight
at most ℵ₁ which is locally Lindelöf is countably paracompact. In
particular this rules out locally compact Dowker subspaces of Corson
compacta of weight at most ℵ₁ under that hypothesis.

Fix a point-countable open cover with Lindelöf closures. At each countable
ordinal, guess unions of earlier basic open sets. For each guess keep
one point of its closure missed by the earlier cover members, if possible.
On a club the groups of chosen points are locally finite. After shrinking
the countable cover around their closures, the remainder splits into
clopen Lindelöf pieces along a club of correct guesses.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

public section

open Set Order Topology TopologicalSpace
open scoped Cardinal

namespace TopologyByExample

namespace OrdinalCombinatorics

/-- Diamond-star on ω₁. At each countable ordinal one has a countable
list of guesses. For any set of ordinals, its initial segments are guessed
on a club. -/
def DiamondStar : Prop :=
  ∃ G : OmegaOne → Set (Set OmegaOne), (∀ a, (G a).Countable) ∧
    ∀ A : Set OmegaOne, ∃ C : Set OmegaOne, IsClub C ∧ ∀ a ∈ C, A ∩ Iio a ∈ G a

end OrdinalCombinatorics

namespace Subspaces

open OrdinalCombinatorics

local notation "Ω" => OrdinalCombinatorics.OmegaOne

variable {Y : Type*} [TopologicalSpace Y]

namespace LindelofPieces

private theorem uncountable_cof : cof Ω ≠ ℵ₀ := by
  simpa only [RudinDowker.cof_index, Nat.cast_zero, zero_add] using
    Cardinal.aleph0_lt_aleph_one.ne'

private theorem club_of_bounds (f : Ω → Set Ω) (hf : ∀ a, (f a).Countable) :
    IsClub {a : Ω | ∀ b < a, f b ⊆ Iio a} := by
  refine IsClub.diag (f := fun b ↦ {a | f b ⊆ Iio a}) uncountable_cof fun b ↦ ?_
  refine ⟨?_, fun c ↦ ?_⟩
  · intro s hs hn _ a ha
    obtain ⟨d, hd⟩ := hn
    exact fun i hi ↦ (show i < d from hs hd hi).trans_le (ha.1 hd)
  · obtain ⟨d, hd⟩ := exists_bound_of_countable (hf b)
    exact ⟨max d c, fun i hi ↦ (show i < d from hd hi).trans_le (le_max_left _ _),
      le_max_right _ _⟩

-- The complement of a countable closed shrinking can be left untreated
-- until the end of the construction.
private def Shrinks (F : ℕ → Set Y) (S : Set Y) : Prop :=
  ∃ K : ℕ → Set Y, (∀ n, IsClosed (K n)) ∧ (∀ n, K n ⊆ (F n)ᶜ) ∧ S ⊆ ⋃ n, K n

variable {F : ℕ → Set Y}

private theorem shrinks_lindelof [RegularSpace Y] (hc : ∀ n, IsClosed (F n))
    (ha : Antitone F) (he : ⋂ n, F n = ∅) {S : Set Y} (hs : IsLindelof S) : Shrinks F S := by
  have ex (x : Y) : ∃ n, x ∉ F n :=
    not_forall.mp fun h ↦ notMem_empty x (he.subset (mem_iInter.mpr h))
  choose n hn using ex
  choose V hv hvc hsub using fun x ↦
    exists_mem_nhds_isClosed_subset ((hc (n x)).isOpen_compl.mem_nhds (hn x))
  obtain ⟨T, hT, -, ht⟩ := hs.elim_nhds_subcover V fun x _ ↦ hv x
  obtain ⟨e, hinj⟩ := countable_iff_exists_injOn.mp hT
  let A (m : ℕ) := {x ∈ T | e x ≤ m ∧ n x ≤ m}
  have hf (m) : (A m).Finite := Set.Finite.of_finite_image
    ((finite_Iic m).subset (image_subset_iff.mpr fun _ h ↦ h.2.1))
    (hinj.mono fun _ h ↦ h.1)
  refine ⟨fun m ↦ ⋃ x ∈ A m, V x, fun m ↦
    (hf m).isClosed_biUnion fun x _ ↦ hvc x, fun m ↦ iUnion₂_subset fun x hx ↦
      (hsub x).trans (compl_subset_compl.mpr (ha hx.2.2)), ht.trans ?_⟩
  refine iUnion₂_subset fun x hx ↦ subset_iUnion_of_subset (max (e x) (n x)) ?_
  exact subset_iUnion₂_of_subset x ⟨hx, le_max_left _ _, le_max_right _ _⟩ (Subset.refl _)

private theorem shrinks_pieces [RegularSpace Y] (hc : ∀ n, IsClosed (F n))
    (ha : Antitone F) (he : ⋂ n, F n = ∅)
    {I : Type*} {A : I → Set Y} (hl : LocallyFinite A)
    (hcl : ∀ i, IsClosed (A i)) (haL : ∀ i, IsLindelof (A i)) : Shrinks F (⋃ i, A i) := by
  choose K hk hsub hcov using fun i ↦ shrinks_lindelof hc ha he (haL i)
  refine ⟨fun n ↦ ⋃ i, A i ∩ K i n, fun n ↦
    (hl.subset fun _ ↦ inter_subset_left).isClosed_iUnion fun i ↦ (hcl i).inter (hk i n),
    fun n ↦ iUnion_subset fun i ↦ inter_subset_right.trans (hsub i n), ?_⟩
  intro x hx
  obtain ⟨i, hi⟩ := mem_iUnion.mp hx
  obtain ⟨n, hn⟩ := mem_iUnion.mp (hcov i hi)
  exact mem_iUnion.mpr ⟨n, mem_iUnion.mpr ⟨i, hi, hn⟩⟩

variable {B U : Ω → Set Y}

-- Repetitions in the indexed cover are harmless. Only distinct sets
-- containing a given point have to be counted.
private theorem indexed_cover [hm : MetaLindelofSpace Y]
    (hb : IsTopologicalBasis (range B))
    (hl : ∀ y : Y, ∃ V, IsOpen V ∧ y ∈ V ∧ IsLindelof (closure V)) :
    ∃ U : Ω → Set Y, (∀ i, IsOpen (U i)) ∧ (∀ i, IsLindelof (closure (U i))) ∧
      (∀ y, ∃ i, y ∈ U i) ∧ ∀ y, {V ∈ range U | y ∈ V}.Countable := by
  classical
  let A := {V : Set Y | IsOpen V ∧ IsLindelof (closure V)}
  have hc : ⋃₀ A = univ := by
    refine eq_univ_of_forall fun y ↦ ?_
    obtain ⟨V, hv, hy, hvL⟩ := hl y
    exact mem_sUnion.mpr ⟨V, ⟨hv, hvL⟩, hy⟩
  obtain ⟨R, hr, hp⟩ := hm.refineCover A (fun _ h ↦ h.1) hc
  have ex (i) : ∃ V : Set Y, (V ∈ R 0 ∨ V = ∅) ∧
      ((∃ T ∈ R 0, B i ⊆ T) → B i ⊆ V) := by
    by_cases h : ∃ T ∈ R 0, B i ⊆ T
    · obtain ⟨T, ht, hsub⟩ := h
      exact ⟨T, .inl ht, fun _ ↦ hsub⟩
    · exact ⟨∅, .inr rfl, fun h' ↦ (h h').elim⟩
  choose U hu hs using ex
  refine ⟨U, fun i ↦ ?_, fun i ↦ ?_, fun y ↦ ?_, fun y ↦ (hp y).mono ?_⟩
  · rcases hu i with h | h
    · exact (hr 0).isOpen _ h
    · rw [h]; exact isOpen_empty
  · rcases hu i with h | h
    · obtain ⟨T, ht, hi⟩ := (hr 0).refines _ h
      exact ht.2.of_isClosed_subset isClosed_closure (closure_mono hi)
    · rw [h, closure_empty]; exact isLindelof_empty
  · obtain ⟨T, ht, hy⟩ := Refinements.member (hr 0).cover y
    obtain ⟨_, ⟨i, rfl⟩, h, hi⟩ := hb.isOpen_iff.mp ((hr 0).isOpen T ht) y hy
    exact ⟨i, hs i ⟨T, ht, hi⟩ h⟩
  · rintro _ ⟨⟨i, rfl⟩, hi⟩
    exact ⟨(hu i).resolve_right (ne_empty_iff_nonempty.mpr ⟨y, hi⟩), hi⟩

private def initial (U : Ω → Set Y) (a : Ω) := ⋃ i ∈ Iio a, U i

-- Each cover member meets at most one of the retained groups. The
-- closure of each group is Lindelöf, even in a nonseparable space.
private theorem thin (ho : ∀ i, IsOpen (U i)) (hl : ∀ i, IsLindelof (closure (U i)))
    (hcov : ∀ y, ∃ i, y ∈ U i) (hp : ∀ y, {V ∈ range U | y ∈ V}.Countable)
    (R : Ω → Set Y) (hr : ∀ a, (R a).Countable) (he : ∀ a, R a ⊆ (initial U a)ᶜ) :
    ∃ C : Set Ω, IsClub C ∧ LocallyFinite (fun a : C ↦ R a) ∧
      ∀ a, IsLindelof (closure (R a)) := by
  classical
  let L (a) := ⋃ y ∈ R a, Function.invFun U '' {V ∈ range U | y ∈ V}
  have hL (a) : (L a).Countable := (hr a).biUnion fun y _ ↦ (hp y).image _
  have hit (i a) (h : (R a ∩ U i).Nonempty) : ∃ j ∈ L a, U j = U i := by
    obtain ⟨y, hy, hi⟩ := h
    exact ⟨_, mem_iUnion₂.mpr ⟨y, hy, mem_image_of_mem _ ⟨mem_range_self i, hi⟩⟩,
      Function.invFun_eq ⟨i, rfl⟩⟩
  let C := {a : Ω | ∀ b < a, L b ⊆ Iio a}
  refine ⟨C, club_of_bounds L hL, fun x ↦ ?_, fun a ↦ ?_⟩
  · obtain ⟨i, hi⟩ := hcov x
    refine ⟨U i, (ho i).mem_nhds hi, Set.Subsingleton.finite ?_⟩
    have aux (a b : C) (ha : (R a ∩ U i).Nonempty) (hb : (R b ∩ U i).Nonempty) :
        ¬a < b := by
      intro hab
      obtain ⟨j, hj, hji⟩ := hit i a ha
      obtain ⟨y, hy, hyi⟩ := hb
      exact he b hy (mem_iUnion₂.mpr ⟨j, b.property a hab hj, hji.symm ▸ hyi⟩)
    exact fun a ha b hb ↦ le_antisymm (not_lt.mp (aux b a hb ha)) (not_lt.mp (aux a b ha hb))
  · apply ((hL a).isLindelof_biUnion (f := fun i ↦ closure (U i))
      fun i _ ↦ hl i).of_isClosed_subset isClosed_closure
    intro x hx
    obtain ⟨i, hi⟩ := hcov x
    obtain ⟨y, hy, hy'⟩ := mem_closure_iff.mp hx _ (ho i) hi
    obtain ⟨j, hj, eq⟩ := hit i a ⟨y, hy', hy⟩
    exact mem_iUnion₂.mpr ⟨j, hj, subset_closure (eq.symm ▸ hi)⟩

-- A guess that would give a counterexample puts a representative in
-- the closure of the open set we are trying to keep away from them.
private theorem representatives [RegularSpace Y] (hd : DiamondStar)
    (hc : ∀ n, IsClosed (F n)) (ha : Antitone F) (he : ⋂ n, F n = ∅)
    (B : Ω → Set Y) (ho : ∀ i, IsOpen (U i)) (hl : ∀ i, IsLindelof (closure (U i)))
    (hcov : ∀ y, ∃ i, y ∈ U i) (hp : ∀ y, {V ∈ range U | y ∈ V}.Countable) :
    ∃ D : Set Y, IsClosed D ∧ Shrinks F D ∧ ∀ W : Set Y, closure W ⊆ Dᶜ →
      ∃ E : Set Ω, IsClub E ∧ ∀ a ∈ E,
        closure (⋃ i ∈ {j | B j ⊆ W} ∩ Iio a, B i) ⊆ initial U a := by
  classical
  obtain ⟨G, hg, guess⟩ := hd
  let bad (a : Ω) (P : Set Ω) := closure (⋃ i ∈ P, B i) \ initial U a
  let T (a) := {P ∈ G a | (bad a P).Nonempty}
  let p (a) (P : T a) := P.property.2.choose
  let R (a) := range (p a)
  have hr (a) : (R a).Countable := by
    have := ((hg a).mono (show T a ⊆ G a from fun _ h ↦ h.1)).to_subtype
    exact countable_range _
  have hR (a) : R a ⊆ (initial U a)ᶜ :=
    range_subset_iff.mpr fun P ↦ P.property.2.choose_spec.2
  obtain ⟨C, hC, hf, hL⟩ := thin ho hl hcov hp R hr hR
  let D := ⋃ a : C, closure (R a)
  refine ⟨D, hf.closure.isClosed_iUnion fun _ ↦ isClosed_closure,
    shrinks_pieces hc ha he hf.closure (fun _ ↦ isClosed_closure) (fun a ↦ hL a),
    fun W hw ↦ ?_⟩
  obtain ⟨E, hE, hguess⟩ := guess {i | B i ⊆ W}
  refine ⟨C ∩ E, hC.inter uncountable_cof hE, fun a h x hx ↦ ?_⟩
  by_contra hmiss
  let P : T a := ⟨_, hguess a h.2, x, hx, hmiss⟩
  have hW : p a P ∈ closure W :=
    closure_mono (iUnion₂_subset fun i hi ↦ hi.1) P.property.2.choose_spec.1
  exact hw hW (mem_iUnion.mpr ⟨⟨a, h.1⟩, subset_closure (mem_range_self P)⟩)

-- The Lindelöf hypothesis lets the guesses control an entire initial
-- segment of the original cover on the closed remainder.
private theorem clopen_cuts (hb : IsTopologicalBasis (range B))
    (hl : ∀ i, IsLindelof (closure (U i))) {H W : Set Y} (hc : IsClosed H)
    (hw : IsOpen W) (hs : H ⊆ W) {E : Set Ω} (hE : IsClub E)
    (h : ∀ a ∈ E, closure (⋃ i ∈ {j | B j ⊆ W} ∩ Iio a, B i) ⊆ initial U a) :
    ∃ C : Set Ω, IsClub C ∧ ∀ a ∈ C, IsClosed (H ∩ initial U a) := by
  let A := {j | B j ⊆ W}
  have cov : H ⊆ ⋃ j ∈ A, B j := by
    intro x hx
    obtain ⟨_, ⟨i, rfl⟩, hi, hsub⟩ := hb.isOpen_iff.mp hw x (hs hx)
    exact mem_iUnion₂.mpr ⟨i, hsub, hi⟩
  choose L hL hcnt hcov using fun i ↦
    ((hl i).inter_left hc).elim_countable_subcover_image
      (fun j _ ↦ hb.isOpen (mem_range_self j)) (inter_subset_left.trans cov)
  refine ⟨_, hE.inter uncountable_cof (club_of_bounds L hcnt), fun a ha ↦ ?_⟩
  have sub : H ∩ initial U a ⊆ ⋃ i ∈ A ∩ Iio a, B i := by
    rintro x ⟨hx, hy⟩
    obtain ⟨i, hi, hi'⟩ := mem_iUnion₂.mp hy
    obtain ⟨j, hj, hj'⟩ := mem_iUnion₂.mp (hcov i ⟨hx, subset_closure hi'⟩)
    exact mem_iUnion₂.mpr ⟨j, ⟨hL i hj, ha.2 i hi hj⟩, hj'⟩
  exact isClosed_of_closure_subset (subset_inter (closure_minimal inter_subset_left hc)
    ((closure_mono sub).trans (h a ha.1)))

private theorem shrinks_remainder [RegularSpace Y] (hc : ∀ n, IsClosed (F n))
    (ha : Antitone F) (he : ⋂ n, F n = ∅) (ho : ∀ i, IsOpen (U i))
    (hl : ∀ i, IsLindelof (closure (U i))) (hcov : ∀ y, ∃ i, y ∈ U i)
    {H : Set Y} (hH : IsClosed H) {C : Set Ω} (hC : IsClub C)
    (hcl : ∀ a ∈ C, IsClosed (H ∩ initial U a)) : Shrinks F H := by
  classical
  let before (a : Ω) := ⋃ b ∈ C ∩ Iio a, initial U b
  have hi (a : Ω) : IsOpen (initial U a) := isOpen_biUnion fun i _ ↦ ho i
  -- The union before a club stage is the cut at the supremum of the earlier stages.
  have hprev (a : Ω) : IsClosed (H ∩ before a) := by
    let S := C ∩ Iio a
    rcases S.eq_empty_or_nonempty with h | h
    · change IsClosed (H ∩ ⋃ b ∈ S, initial U b)
      rw [h]
      simp
    have hb : (upperBounds S).Nonempty := ⟨a, fun _ h ↦ le_of_lt h.2⟩
    let d := wellFounded_lt.min (upperBounds S) hb
    have hd : IsLUB S d :=
      ⟨wellFounded_lt.min_mem _ hb, fun _ hy ↦ le_of_not_gt (wellFounded_lt.not_lt_min _ hy)⟩
    have eq : before a = initial U d := by
      apply Subset.antisymm
      · refine iUnion₂_subset fun b hb ↦ iUnion₂_subset fun i hi ↦ ?_
        exact subset_iUnion₂_of_subset i ((show i < b from hi).trans_le (hd.1 hb)) (Subset.refl _)
      · refine iUnion₂_subset fun i hid ↦ ?_
        obtain ⟨b, hb, hib, -⟩ := hd.exists_between hid
        exact subset_iUnion₂_of_subset b hb (subset_iUnion₂_of_subset i hib (Subset.refl _))
    rw [eq]
    exact hcl d (hC.isLUB_mem inter_subset_left h hd)
  let A (a : C) := (H ∩ initial U a) \ before a
  have hclosed (a : C) : IsClosed (A a) :=
    (hcl a a.property).sdiff (isOpen_biUnion fun b _ ↦ hi b)
  have hL (a : C) : IsLindelof (A a) := by
    apply ((to_countable (Iio a.val)).isLindelof_biUnion
      (f := fun i ↦ closure (U i)) fun i _ ↦ hl i).of_isClosed_subset (hclosed a)
    exact fun x hx ↦ (iUnion₂_mono fun _ _ ↦ subset_closure) hx.1.2
  have disj (a b : C) (h : a < b) : Disjoint (A a) (A b) := by
    exact disjoint_left.mpr fun x ha hb ↦ hb.2 (mem_iUnion₂.mpr ⟨a, ⟨a.property, h⟩, ha.1.2⟩)
  have cov : H = ⋃ a : C, A a := by
    refine Subset.antisymm (fun x hx ↦ ?_) (iUnion_subset fun _ ↦ fun _ h ↦ h.1.1)
    obtain ⟨i, hi⟩ := hcov x
    obtain ⟨j, hj⟩ := exists_gt i
    obtain ⟨b, hb, hjb⟩ := hC.isCofinal j
    let S := {a ∈ C | x ∈ initial U a}
    have hs : S.Nonempty := ⟨b, hb, mem_iUnion₂.mpr ⟨i, hj.trans_le hjb, hi⟩⟩
    have hm := wellFounded_lt.min_mem S hs
    refine mem_iUnion.mpr ⟨⟨_, hm.1⟩, ⟨hx, hm.2⟩, fun h ↦ ?_⟩
    obtain ⟨a, ha, ha'⟩ := mem_iUnion₂.mp h
    exact wellFounded_lt.not_lt_min S (show a ∈ S from ⟨ha.1, ha'⟩) ha.2
  have hf : LocallyFinite A := by
    intro x
    by_cases hx : x ∈ H
    · obtain ⟨a, ha⟩ := mem_iUnion.mp (cov.subset hx)
      refine ⟨initial U a \ (H ∩ before a), ((hi a).sdiff (hprev a)).mem_nhds
        ⟨ha.1.2, fun h ↦ ha.2 h.2⟩, (finite_singleton a).subset ?_⟩
      rintro b ⟨y, hy, hy', h⟩
      have ha' : y ∈ A a := ⟨⟨hy.1.1, hy'⟩, fun h' ↦ h ⟨hy.1.1, h'⟩⟩
      exact le_antisymm (le_of_not_gt fun h ↦ disjoint_left.mp (disj a b h) ha' hy)
        (le_of_not_gt fun h ↦ disjoint_left.mp (disj b a h) hy ha')
    · exact ⟨Hᶜ, hH.isOpen_compl.mem_nhds hx, finite_empty.subset fun _ ⟨_, h, hn⟩ ↦
        (hn h.1.1).elim⟩
  rw [cov]
  exact shrinks_pieces hc ha he hf hclosed hL

end LindelofPieces

open LindelofPieces

/-- Under diamond-star, normal meta-Lindelöf spaces with a base indexed by
ω₁ and a cover by open sets with Lindelöf closures are countably paracompact. -/
theorem countablyParacompact_of_diamondStar [T4Space Y] [MetaLindelofSpace Y]
    (hd : DiamondStar) {B : Ω → Set Y} (hb : IsTopologicalBasis (range B))
    (hl : ∀ y : Y, ∃ V, IsOpen V ∧ y ∈ V ∧ IsLindelof (closure V)) :
    CountablyParacompactSpace Y := by
  obtain ⟨U, ho, hu, hcov, hp⟩ := indexed_cover hb hl
  apply countablyParacompactSpace_of_exists_open_iInter_closure_eq_empty
  intro F hc ha he
  obtain ⟨D, hD, ⟨K, hk, hsub, hDK⟩, hrep⟩ := representatives hd hc ha he B ho hu hcov hp
  choose V hv hV ht using fun n ↦
    normal_exists_closure_subset (hk n) (hc n).isOpen_compl (hsub n)
  let H := (⋃ n, V n)ᶜ
  have hH : IsClosed H := (isOpen_iUnion hv).isClosed_compl
  have hdH : H ⊆ Dᶜ := compl_subset_compl.mpr (hDK.trans (iUnion_mono hV))
  obtain ⟨W, hw, hs, hwD⟩ := normal_exists_closure_subset hH hD.isOpen_compl hdH
  obtain ⟨E, hE, hcut⟩ := hrep W hwD
  obtain ⟨C, hC, hcl⟩ := clopen_cuts hb hu hH hw hs hE hcut
  obtain ⟨L, hL, hLF, hHL⟩ := shrinks_remainder hc ha he ho hu hcov hH hC hcl
  have sub (n) : F n ⊆ (closure (V n) ∪ L n)ᶜ := by
    intro x hx h
    exact h.elim (fun h' ↦ ht n h' hx) (fun h' ↦ hLF n h' hx)
  choose G hg hG hmiss using fun n ↦ normal_exists_closure_subset (hc n)
    (isClosed_closure.union (hL n)).isOpen_compl (sub n)
  refine ⟨G, hg, hG, eq_empty_of_forall_notMem fun x hx ↦ ?_⟩
  have hxH : x ∈ H := by
    intro h
    obtain ⟨n, hn⟩ := mem_iUnion.mp h
    exact hmiss n (mem_iInter.mp hx n) (.inl (subset_closure hn))
  obtain ⟨n, hn⟩ := mem_iUnion.mp (hHL hxH)
  exact hmiss n (mem_iInter.mp hx n) (.inr hn)

/-- In particular, assuming diamond-star, a locally compact Dowker space
with a base of size at most ℵ₁ cannot embed in any Corson compactum. -/
theorem countablyParacompact_of_diamondStar_corson {X : Type*} [TopologicalSpace X]
    [CorsonCompactSpace X] [T4Space Y] [LocallyCompactSpace Y]
    (hd : DiamondStar) {B : Ω → Set Y} (hb : IsTopologicalBasis (range B))
    {f : Y → X} (hf : IsEmbedding f) : CountablyParacompactSpace Y := by
  have := metaLindelof_of_corson hf
  refine countablyParacompact_of_diamondStar hd hb fun y ↦ ?_
  obtain ⟨K, hk, hy⟩ := exists_compact_mem_nhds y
  exact ⟨interior K, isOpen_interior, mem_interior_iff_mem_nhds.mpr hy,
    hk.isLindelof.of_isClosed_subset isClosed_closure
      (closure_minimal interior_subset hk.isClosed)⟩

end Subspaces

end TopologyByExample
