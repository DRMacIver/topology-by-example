/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import Mathlib.Data.Set.Card
public import TopologyByExample.Forcing.Cardinals.Countable
public import TopologyByExample.Forcing.PPoint.LimitReflect
import Mathlib.Algebra.CharP.Defs
import Mathlib.Algebra.Order.Algebra
import Mathlib.Algebra.Order.Field.Power
import Mathlib.Analysis.Normed.Group.Basic
import Mathlib.Analysis.Real.Sqrt
import Mathlib.Data.ENat.Lattice
import Mathlib.Data.EReal.Inv
import Mathlib.Geometry.Convex.ConvexSpace.Defs
import TopologyByExample.Forcing.CoveredNodes.Decision
import TopologyByExample.Forcing.OstaszewskiTrees.Tasks
import TopologyByExample.Forcing.PartitionForcing.Definability
import TopologyByExample.Forcing.PartitionForcing.Width
import TopologyByExample.Forcing.Precaliber.Toolkit
import TopologyByExample.Forcing.TreePoset.Promise

/-!
# Incomparable finite sets in trees without uncountable branches

Let `T` be a tree in a model of set theory which has no uncountable chains. A family of finite
subsets of `T` is wide if for each countable set `Q` it has a member disjoint from `Q`. Given
finitely many wide families whose members have a bounded number of elements, we can choose a member
of each of them such that elements of different members are incomparable. For a wide family `Y` we
decide for each `s` in the tree whether the members with an element comparable with `s` or the other
ones are to be kept, such that any finitely many decisions are obeyed by a wide subfamily. The
elements of the first kind have no large antichains, so that there are only countably many of them.

This argument also works for relations with countable predecessor sets, provided that a second
relation has arbitrarily large antichains in each uncountable set, and these antichains meet the
predecessors of any one point in a bounded number of places. For trees the bound is one.

This file was written by Claude (Anthropic's AI model) and Codex (OpenAI's AI model)
working under the direction of David R. MacIver.
-/

public section

universe u

namespace TopologyByExample.Forcing.CompactLSpaces

open TransitiveModel PPointLimit TreePoset

/-- The set `R` of pairs orders `T` as a tree in the model `V`: the elements below a given one are
countably many and pairwise comparable, and there are no uncountable chains. -/
structure IsThinTree (V : Set ZFSet.{u}) [TransitiveModel V] (T R : ZFSet.{u}) : Prop where
  mem : T ∈ V
  rel_mem : R ∈ V
  refl : ∀ x ∈ T, ZFSet.pair x x ∈ R
  trans : ∀ x ∈ T, ∀ y ∈ T, ∀ z ∈ T, ZFSet.pair x y ∈ R → ZFSet.pair y z ∈ R → ZFSet.pair x z ∈ R
  tree : ∀ x ∈ T, ∀ y ∈ T, ∀ z ∈ T, ZFSet.pair x z ∈ R → ZFSet.pair y z ∈ R →
    ZFSet.pair x y ∈ R ∨ ZFSet.pair y x ∈ R
  below : ∀ y ∈ T, IsCountableIn V (ZFSet.sep (fun x ↦ ZFSet.pair x y ∈ R) T)
  chain : ∀ C ∈ V, C ⊆ T → (∀ x ∈ C, ∀ y ∈ C, ZFSet.pair x y ∈ R ∨ ZFSet.pair y x ∈ R) →
    IsCountableIn V C

/-- No element of `a` is comparable with an element of `b`. -/
@[expose] def Free (R a b : ZFSet.{u}) : Prop :=
  ∀ x ∈ a, ∀ y ∈ b, ZFSet.pair x y ∉ R ∧ ZFSet.pair y x ∉ R

/-- The family `Y` has a member disjoint from each countable set. -/
@[expose] def Wide (V : Set ZFSet.{u}) (Y : ZFSet.{u}) : Prop :=
  ∀ Q ∈ V, IsCountableIn V Q → ∃ a ∈ Y, ∀ x ∈ a, x ∉ Q

variable {V : Set ZFSet.{u}} [TransitiveModel V] {T R Y Y' a b c s t θ K : ZFSet.{u}} {n : ℕ}

theorem Free.symm (h : Free R a b) : Free R b a := fun x hx y hy ↦ (h y hy x hx).symm

omit [TransitiveModel V] in
theorem Wide.mono (h : Wide V Y) (hY : Y ⊆ Y') : Wide V Y' := fun Q hQ hc ↦ by
  obtain ⟨a, ha, h⟩ := h Q hQ hc
  exact ⟨a, hY ha, h⟩

/-- A finite union of countable sets. -/
private theorem countable_biUnion {Z : ZFSet.{u}} (hZ : Z ∈ V) {P : ZFSet.{u} → ZFSet.{u} → Prop}
    (hP : Definable2 V P) {A : Set ZFSet.{u}} (hA : A.Finite) (hAV : A ⊆ V)
    (h : ∀ a ∈ A, IsCountableIn V (ZFSet.sep (P a) Z)) :
    ∃ B ∈ V, IsCountableIn V B ∧ ∀ z ∈ Z, (∃ a ∈ A, P a z) → z ∈ B := by
  obtain ⟨a, ha, haf, haA⟩ := exists_isFiniteIn_of_finite hA hAV
  refine ⟨_, sep_mem_of_definable (by zfdef [hP]) hZ, isCountableIn_biUnion ha hZ
    (isCountableIn_of_isFiniteIn ha haf) hP fun x hx ↦ h x ((haA x).mp hx), fun z hz ⟨x, hx, hxz⟩ ↦
      ZFSet.mem_sep.mpr ⟨hz, x, (haA x).mpr hx, hxz⟩⟩

/-- No `R'`-antichain of length `n * d + 1` is covered by the `R`-predecessors of `n` points. -/
@[expose] def BoundsPredecessors (T R R' : ZFSet.{u}) (d : ℕ) : Prop :=
  ∀ ⦃n : ℕ⦄ ⦃a⦄, a ⊆ T → {x | x ∈ a}.encard ≤ n → ∀ x : Fin (n * d + 1) → ZFSet.{u},
    (∀ i, x i ∈ T) → (∀ i j, i ≠ j → ZFSet.pair (x i) (x j) ∉ R') →
      ∃ i, ∀ y ∈ a, ZFSet.pair (x i) y ∉ R

/-- An auxiliary relation has large finite antichains and bounds predecessor sets. -/
structure IsThinRelation (V : Set ZFSet.{u}) [TransitiveModel V] (T R : ZFSet.{u}) : Prop where
  mem : T ∈ V
  rel_mem : R ∈ V
  below : ∀ y ∈ T, IsCountableIn V (ZFSet.sep (fun x ↦ ZFSet.pair x y ∈ R) T)
  bound : ∃ R' d, BoundsPredecessors T R R' d ∧ ∀ Z ∈ V, Z ⊆ T → ¬ IsCountableIn V Z →
    ∀ k : ℕ, ∃ x : Fin (k + 1) → ZFSet.{u}, (∀ i, x i ∈ Z) ∧
      ∀ i j, i ≠ j → ZFSet.pair (x i) (x j) ∉ R'

/-- Among enough sets free for the auxiliary relation, one is free from a given `a` for the
original relation, as long as none of the points of `a` is below any of their members. -/
theorem BoundsPredecessors.exists_free_of_card {R' : ZFSet.{u}} {d : ℕ}
    (h : BoundsPredecessors T R R' d) (haT : a ⊆ T) (han : {x | x ∈ a}.encard ≤ n)
    (c : Fin (n * d + 1) → ZFSet.{u}) (hc : ∀ j, c j ⊆ T)
    (hf : ∀ i j, i ≠ j → Free R' (c i) (c j))
    (hac : ∀ j, ∀ x ∈ c j, ∀ y ∈ a, ZFSet.pair y x ∉ R) : ∃ j, Free R (c j) a := by
  by_contra hno
  simp only [not_exists, Free, not_forall] at hno
  choose x hx y hy hxy using hno
  obtain ⟨i, hi⟩ := h haT han x (fun i ↦ hc i (hx i)) fun i j hij ↦
    (hf i j hij _ (hx i) _ (hx j)).1
  exact hxy i ⟨hi _ (hy i), hac i _ (hx i) _ (hy i)⟩

namespace IsThinTree

/-- Sets whose antichains have a bounded number of elements are countable. -/
theorem countable_of_antichains (h : IsThinTree V T R) {Z : ZFSet.{u}} (hZ : Z ∈ V) (hZT : Z ⊆ T)
    (hn : ∀ A : Set ZFSet.{u}, A.Finite → (∀ s ∈ A, s ∈ Z) →
      (∀ s ∈ A, ∀ t ∈ A, s ≠ t → ZFSet.pair s t ∉ R) → A.encard ≤ n) : IsCountableIn V Z := by
  have hR := h.rel_mem
  -- an antichain with as many elements as possible
  let p (k : ℕ) : Prop := ∃ A : Set ZFSet.{u}, A.Finite ∧ (∀ s ∈ A, s ∈ Z) ∧
    (∀ s ∈ A, ∀ t ∈ A, s ≠ t → ZFSet.pair s t ∉ R) ∧ A.encard = k
  have hp0 : p 0 := ⟨∅, Set.finite_empty, fun _ h ↦ h.elim, fun _ h ↦ h.elim, by simp⟩
  have hpn {k} (hk : p k) : k ≤ n := by
    obtain ⟨A, hA, h1, h2, h3⟩ := hk
    exact_mod_cast h3 ▸ hn A hA h1 h2
  classical
  let k := Nat.findGreatest p n
  have hk : p k := Nat.findGreatest_spec (Nat.zero_le n) hp0
  have hmax {l} (hl : p l) : l ≤ k := Nat.le_findGreatest (hpn hl) hl
  obtain ⟨A, hA, hAb, hAi, hAk⟩ := hk
  have hAV : A ⊆ V := fun s hs ↦ TransitiveModel.trans hZ (hAb s hs)
  have hpos s (hs : s ∈ A) : IsCountableIn V (ZFSet.sep (fun z ↦ ZFSet.pair s z ∈ R) Z) := by
    have hsV := hAV hs
    refine h.chain _ (sep_mem_of_definable (by zfdef) hZ) (fun _ hz ↦ hZT (ZFSet.mem_sep.mp hz).1)
      fun x hx y hy ↦ ?_
    by_contra hc
    push Not at hc
    obtain ⟨hxZ, hsx⟩ := ZFSet.mem_sep.mp hx
    obtain ⟨hyZ, hsy⟩ := ZFSet.mem_sep.mp hy
    have hsT := hZT (hAb s hs)
    have hxT := hZT hxZ
    have hyT := hZT hyZ
    -- an element above `s` is incomparable with the other members of the antichain
    have hinc {x} (hxT : x ∈ T) (hsx : ZFSet.pair s x ∈ R) t (ht : t ∈ A) (hts : t ≠ s) :
        ZFSet.pair x t ∉ R ∧ ZFSet.pair t x ∉ R := by
      have htT := hZT (hAb t ht)
      refine ⟨fun h' ↦ hAi s hs t ht hts.symm (h.trans _ hsT _ hxT _ htT hsx h'), fun h' ↦ ?_⟩
      rcases h.tree s hsT t htT x hxT hsx h' with h' | h'
      exacts [hAi s hs t ht hts.symm h', hAi t ht s hs hts h']
    have hxy : x ≠ y := fun he ↦ hc.1 (he ▸ h.refl x hxT)
    have hxA : x ∉ A \ {s} := fun hx ↦ (hinc hxT hsx x hx.1 hx.2).1 (h.refl x hxT)
    have hyA : y ∉ A \ {s} := fun hy ↦ (hinc hyT hsy y hy.1 hy.2).1 (h.refl y hyT)
    have hle := hmax (l := k + 1) ⟨insert x (insert y (A \ {s})), (hA.sdiff.insert _).insert _, ?_,
      ?_, ?_⟩
    · omega
    · rintro t (rfl | rfl | ht)
      exacts [hxZ, hyZ, hAb t ht.1]
    · rintro t (rfl | rfl | ht) v (rfl | rfl | hv) htv
      exacts [(htv rfl).elim, hc.1, (hinc hxT hsx v hv.1 hv.2).1, hc.2, (htv rfl).elim,
        (hinc hyT hsy v hv.1 hv.2).1, (hinc hxT hsx t ht.1 ht.2).2, (hinc hyT hsy t ht.1 ht.2).2,
        hAi t ht.1 v hv.1 htv]
    · have h1 := Set.encard_sdiff_singleton_add_one hs
      rw [Set.encard_insert_of_notMem (by rintro (rfl | h); exacts [hxy rfl, hxA h]),
        Set.encard_insert_of_notMem hyA, h1, hAk]
      rfl
  obtain ⟨B₁, hB₁, hc₁, h₁⟩ := countable_biUnion hZ (P := fun s z ↦ ZFSet.pair s z ∈ R)
    (by zfdef) hA hAV hpos
  obtain ⟨B₂, hB₂, hc₂, h₂⟩ := countable_biUnion hZ (P := fun s z ↦ ZFSet.pair z s ∈ R)
    (by zfdef) hA hAV fun s hs ↦ by
      have hsV := hAV hs
      exact isCountableIn_of_subset (sep_mem_of_definable (by zfdef) hZ)
        (sep_mem_of_definable (by zfdef) h.mem) (fun z hz ↦ ZFSet.mem_sep.mpr
          ⟨hZT (ZFSet.mem_sep.mp hz).1, (ZFSet.mem_sep.mp hz).2⟩) (h.below s (hZT (hAb s hs)))
  refine isCountableIn_of_subset hZ (union_mem hB₁ hB₂) (fun z hz ↦ ?_)
    (isCountableIn_union hB₁ hB₂ hc₁ hc₂)
  by_contra hzB
  rw [ZFSet.mem_union, not_or] at hzB
  have hz₁ s (hs : s ∈ A) : ZFSet.pair s z ∉ R := fun h ↦ hzB.1 (h₁ z hz ⟨s, hs, h⟩)
  have hz₂ s (hs : s ∈ A) : ZFSet.pair z s ∉ R := fun h ↦ hzB.2 (h₂ z hz ⟨s, hs, h⟩)
  have hle := hmax (l := k + 1) ⟨insert z A, hA.insert z, ?_, ?_, ?_⟩
  · omega
  · rintro t (rfl | ht)
    exacts [hz, hAb t ht]
  · rintro t (rfl | ht) v (rfl | hv) htv
    exacts [(htv rfl).elim, hz₂ v hv, hz₁ t ht, hAi t ht v hv htv]
  · rw [Set.encard_insert_of_notMem fun h' ↦ hz₁ z h' (h.refl z (hZT hz)), hAk]
    rfl

/-- Each point of a tree has at most one predecessor from an antichain. -/
theorem boundsPredecessors (h : IsThinTree V T R) : BoundsPredecessors T R R 1 := by
  intro n a ha han x hx hf
  by_contra! hno
  choose y hy hxy using hno
  have hinj : Function.Injective y := fun i j hij ↦ by
    by_contra hne
    rcases h.tree _ (hx i) _ (hx j) _ (ha (hy i)) (hxy i) (hij ▸ hxy j) with h' | h'
    exacts [hf i j hne h', hf j i (Ne.symm hne) h']
  have h1 : (Set.range y).encard ≤ n := (Set.encard_le_encard (by
    rintro _ ⟨j, rfl⟩
    exact hy j)).trans han
  rw [← Set.image_univ, hinj.injOn.encard_image, Set.encard_univ, ENat.card_eq_coe_fintype_card,
    Fintype.card_fin] at h1
  have h2 : n * 1 + 1 ≤ n := by exact_mod_cast h1
  omega

/-- A tree without uncountable branches is a thin relation. -/
theorem thinRelation (h : IsThinTree V T R) : IsThinRelation V T R := by
  refine ⟨h.mem, h.rel_mem, h.below, R, 1, h.boundsPredecessors, fun Z hZ hZT hu k ↦ ?_⟩
  by_contra hn
  refine hu (h.countable_of_antichains (n := k) hZ hZT fun A hA hAZ hi ↦ ?_)
  by_contra! hlt
  obtain ⟨x, hx, hxi⟩ := (Set.finite_univ (α := Fin (k + 1))).exists_injOn_of_encard_le
    (t := A) (by
      rw [Set.encard_univ, ENat.card_eq_coe_fintype_card, Fintype.card_fin]
      rw [hA.encard_eq_coe_toFinset_card] at hlt ⊢
      exact_mod_cast Nat.succ_le_of_lt (show k < hA.toFinset.card by exact_mod_cast hlt))
  exact hn ⟨x, fun i ↦ hAZ _ (hx (Set.mem_univ i)), fun i j hij ↦
    hi _ (hx (Set.mem_univ i)) _ (hx (Set.mem_univ j)) fun he ↦
      hij (hxi (Set.mem_univ i) (Set.mem_univ j) he)⟩

end IsThinTree

namespace IsThinRelation

/-- No element of `a` is comparable with `s`. -/
private def Off (R a s : ZFSet.{u}) : Prop := ∀ x ∈ a, ZFSet.pair x s ∉ R ∧ ZFSet.pair s x ∉ R

/-- **Families off finite sets.** For each wide family `Y` of sets with a bounded number of elements
there is a countable set `Q` such that for each finite set `b` of elements outside `Q` the members
of `Y` with no element comparable with an element of `b` contain a wide family. -/
theorem exists_off (h : IsThinRelation V T R) (hY : Y ∈ V) (hw : Wide V Y)
    (hn : ∀ a ∈ Y, a ⊆ T ∧ {x | x ∈ a}.encard ≤ n) :
    ∃ Q ∈ V, IsCountableIn V Q ∧ ∀ b : Set ZFSet.{u}, b.Finite → (∀ x ∈ b, x ∈ T ∧ x ∉ Q) →
      ∃ Y' ∈ V, Y' ⊆ Y ∧ Wide V Y' ∧
        ∀ a ∈ Y', ∀ x ∈ a, ∀ y ∈ b, ZFSet.pair x y ∉ R ∧ ZFSet.pair y x ∉ R := by
  have hT := h.mem
  have hR := h.rel_mem
  have hc := definable1_isCountableIn (M := V)
  have hPY := powersetIn_mem hY
  -- the conditions are the wide subfamilies
  let P := ZFSet.sep (Wide V) (powersetIn V Y)
  have hP : P ∈ V := sep_mem_of_definable (by unfold Wide; zfdef [hc]) hPY
  have hmP {p} : p ∈ P ↔ (p ∈ V ∧ p ⊆ Y) ∧ Wide V p :=
    ZFSet.mem_sep.trans (and_congr_left fun _ ↦ mem_powersetIn hY)
  let le := ZFSet.pairSep (fun p q ↦ p ⊆ q) P P
  let A := ZFSet.pairSep (fun p z ↦ ∀ a ∈ p, ¬ Off R a z) P T
  let B := ZFSet.pairSep (fun p z ↦ ∀ a ∈ p, Off R a z) P T
  have hle : le ∈ V := pairSep_mem (by zfdef) hP hP
  have hA : A ∈ V := pairSep_mem (by unfold Off; zfdef) hP hT
  have hB : B ∈ V := pairSep_mem (by unfold Off; zfdef) hP hT
  have hml {p q} : ZFSet.pair p q ∈ le ↔ p ∈ P ∧ q ∈ P ∧ p ⊆ q := pair_mem_pairSep
  have hmA {p z} : ZFSet.pair p z ∈ A ↔ p ∈ P ∧ z ∈ T ∧ ∀ a ∈ p, ¬ Off R a z :=
    pair_mem_pairSep
  have hmB {p z} : ZFSet.pair p z ∈ B ↔ p ∈ P ∧ z ∈ T ∧ ∀ a ∈ p, Off R a z :=
    pair_mem_pairSep
  have hYP : Y ∈ P := hmP.mpr ⟨⟨hY, fun _ h ↦ h⟩, hw⟩
  obtain ⟨Z, hZ, hZT, hdec⟩ := PnRows.exists_decision hP hle hT hA hB (singleton_mem hY)
    (fun p q r h₁ h₂ ↦ by
      obtain ⟨hp, -, h₁⟩ := hml.mp h₁
      obtain ⟨-, hr, h₂⟩ := hml.mp h₂
      exact hml.mpr ⟨hp, hr, fun _ h ↦ h₂ (h₁ h)⟩)
    (fun p q z h₁ h₂ ↦ by
      obtain ⟨hq, -, h₁⟩ := hml.mp h₁
      obtain ⟨-, hz, h₂⟩ := hmA.mp h₂
      exact hmA.mpr ⟨hq, hz, fun a ha ↦ h₂ a (h₁ ha)⟩)
    (fun p q z h₁ h₂ ↦ by
      obtain ⟨hq, -, h₁⟩ := hml.mp h₁
      obtain ⟨-, hz, h₂⟩ := hmB.mp h₂
      exact hmB.mpr ⟨hq, hz, fun a ha ↦ h₂ a (h₁ ha)⟩)
    (fun p hp z hz ↦ by
      -- one of two parts of a wide family is wide
      obtain ⟨⟨hpV, hpY⟩, hpw⟩ := hmP.mp hp
      have hzV := TransitiveModel.trans hT hz
      have hA' : ZFSet.sep (fun a ↦ ¬ Off R a z) p ∈ V :=
        sep_mem_of_definable (by unfold Off; zfdef) hpV
      have hB' : ZFSet.sep (fun a ↦ Off R a z) p ∈ V :=
        sep_mem_of_definable (by unfold Off; zfdef) hpV
      have hs {φ : ZFSet.{u} → Prop} : ZFSet.sep φ p ⊆ p := ZFSet.sep_subset
      by_cases hwA : Wide V (ZFSet.sep (fun a ↦ ¬ Off R a z) p)
      · have hq := hmP.mpr ⟨⟨hA', fun _ h ↦ hpY (hs h)⟩, hwA⟩
        exact ⟨_, hq, hml.mpr ⟨hq, hp, hs⟩,
          .inl (hmA.mpr ⟨hq, hz, fun a ha ↦ (ZFSet.mem_sep.mp ha).2⟩)⟩
      · have hwB : Wide V (ZFSet.sep (fun a ↦ Off R a z) p) := by
          simp only [Wide, not_forall, not_exists, not_and] at hwA
          obtain ⟨Q, hQ, hQc, hwA⟩ := hwA
          intro Q' hQ' hQc'
          obtain ⟨a, ha, haQ⟩ := hpw _ (union_mem hQ hQ') (isCountableIn_union hQ hQ' hQc hQc')
          refine ⟨a, ZFSet.mem_sep.mpr ⟨ha, ?_⟩, fun x hx h ↦
            haQ x hx (ZFSet.mem_union.mpr (.inr h))⟩
          by_contra hoff
          obtain ⟨x, hx, h⟩ := hwA a (ZFSet.mem_sep.mpr ⟨ha, hoff⟩)
          exact haQ x hx (ZFSet.mem_union.mpr (.inl (not_not.mp h)))
        have hq := hmP.mpr ⟨⟨hB', fun _ h ↦ hpY (hs h)⟩, hwB⟩
        exact ⟨_, hq, hml.mpr ⟨hq, hp, hs⟩,
          .inr (hmB.mpr ⟨hq, hz, fun a ha ↦ (ZFSet.mem_sep.mp ha).2⟩)⟩)
    (fun F hF ↦ ⟨Y, hYP, fun c hc ↦ by
      obtain rfl := ZFSet.mem_singleton.mp (hF c hc)
      exact hml.mpr ⟨hYP, hYP, fun _ h ↦ h⟩⟩)
  refine ⟨Z, hZ, ?_, fun b hb hbZ ↦ ?_⟩
  · by_contra hu
    obtain ⟨R', d, hd, ha⟩ := h.bound
    obtain ⟨x, hx, hxi⟩ := ha Z hZ hZT hu (n * d)
    have hA := Set.finite_range x
    have hAz z (hz : z ∈ Set.range x) : z ∈ Z := by obtain ⟨i, rfl⟩ := hz; exact hx i
    obtain ⟨p, hp, -, hpA⟩ := hdec ∅ (by simp) hA.toFinset fun z hz ↦
      hZT (hAz z (hA.mem_toFinset.mp hz))
    obtain ⟨⟨-, hpY⟩, hpw⟩ := hmP.mp hp
    obtain ⟨Q, hQ, hQc, hQA⟩ := countable_biUnion hT (P := fun s y ↦ ZFSet.pair y s ∈ R)
      (by zfdef) hA (fun s hs ↦ TransitiveModel.trans hZ (hAz s hs)) fun s hs ↦
        h.below s (hZT (hAz s hs))
    obtain ⟨a, ha, haQ⟩ := hpw Q hQ hQc
    obtain ⟨haT, han⟩ := hn a (hpY ha)
    obtain ⟨i, hi⟩ := hd haT han x (fun i ↦ hZT (hx i)) hxi
    have hix := Set.mem_range_self (f := x) i
    exact (hmA.mp ((hpA _ (hA.mem_toFinset.mpr hix)).1 (hx i))).2.2 a ha fun y hy ↦
      ⟨fun h' ↦ haQ y hy (hQA y (haT hy) ⟨_, hix, h'⟩), hi y hy⟩
  · obtain ⟨p, hp, -, hpB⟩ := hdec ∅ (by simp) hb.toFinset fun z hz ↦
      (hbZ z (hb.mem_toFinset.mp hz)).1
    obtain ⟨⟨hpV, hpY⟩, hpw⟩ := hmP.mp hp
    exact ⟨p, hpV, hpY, hpw, fun a ha x hx y hy ↦
      (hmB.mp ((hpB y (hb.mem_toFinset.mpr hy)).2 (hbZ y hy).2)).2.2 a ha x hx⟩

/-- **Incomparable members of wide families.** From finitely many wide families of sets with a
bounded number of elements we can choose members such that elements of different members are
incomparable. -/
theorem exists_free (h : IsThinRelation V T R) {k : ℕ} (Y : Fin k → ZFSet.{u}) (hY : ∀ i, Y i ∈ V)
    (hw : ∀ i, Wide V (Y i)) (hn : ∀ i, ∀ a ∈ Y i, a ⊆ T ∧ {x | x ∈ a}.encard ≤ n) :
    ∃ a : Fin k → ZFSet.{u}, (∀ i, a i ∈ Y i) ∧ ∀ i j, i ≠ j → Free R (a i) (a j) := by
  induction k with
  | zero => exact ⟨fun i ↦ i.elim0, fun i ↦ i.elim0, fun i ↦ i.elim0⟩
  | succ k ih =>
    choose Q hQ hQc hoff using fun i : Fin k ↦ h.exists_off (hY i.succ) (hw i.succ) (hn i.succ)
    -- one countable set for all families
    obtain ⟨Q', hQ', hQc', hQQ⟩ : ∃ Q' ∈ V, IsCountableIn V Q' ∧ ∀ i, Q i ⊆ Q' := by
      clear ih hoff hY hw hn
      induction k with
      | zero => exact ⟨∅, empty_mem V, isCountableIn_empty, fun i ↦ i.elim0⟩
      | succ k ih =>
        obtain ⟨Q', hQ', hQc', hs⟩ := ih (Fin.init Y) (fun i ↦ Q i.castSucc)
          (fun i ↦ hQ _) fun i ↦ hQc _
        refine ⟨Q' ∪ Q (Fin.last k), union_mem hQ' (hQ _), isCountableIn_union hQ' (hQ _) hQc'
          (hQc _), fun i ↦ ?_⟩
        refine Fin.lastCases (fun x hx ↦ ZFSet.mem_union.mpr (.inr hx)) (fun i x hx ↦
          ZFSet.mem_union.mpr (.inl (hs i hx))) i
    obtain ⟨a, ha, haQ⟩ := hw 0 Q' hQ' hQc'
    obtain ⟨haT, han⟩ := hn 0 a ha
    have haf : {x | x ∈ a}.Finite := Set.finite_of_encard_le_coe han
    choose Y' hY' hYY' hYw' hYa using fun i ↦ hoff i _ haf fun x hx ↦
      ⟨haT hx, fun h ↦ haQ x hx (hQQ i h)⟩
    obtain ⟨c, hc, hcf⟩ := ih Y' hY' hYw' fun i a ha ↦ hn i.succ a (hYY' i ha)
    refine ⟨Fin.cons a c, fun i ↦ ?_, fun i j hij ↦ ?_⟩
    · refine Fin.cases ha (fun i ↦ ?_) i
      exact hYY' i (hc i)
    · have h0 (i : Fin k) : Free R (c i) a := fun x hx y hy ↦ hYa i (c i) (hc i) x hx y hy
      revert hij
      refine Fin.cases ?_ (fun i ↦ ?_) i <;> refine Fin.cases ?_ (fun j ↦ ?_) j
      · exact fun h ↦ (h rfl).elim
      · exact fun _ ↦ (h0 j).symm
      · exact fun _ ↦ h0 i
      · exact fun h ↦ hcf i j fun he ↦ h (he ▸ rfl)

end IsThinRelation

namespace IsThinTree

/-- Find a wide subfamily avoiding finitely many tree nodes outside a countable set. -/
theorem exists_off (h : IsThinTree V T R) (hY : Y ∈ V) (hw : Wide V Y)
    (hn : ∀ a ∈ Y, a ⊆ T ∧ {x | x ∈ a}.encard ≤ n) :
    ∃ Q ∈ V, IsCountableIn V Q ∧ ∀ b : Set ZFSet.{u}, b.Finite → (∀ x ∈ b, x ∈ T ∧ x ∉ Q) →
      ∃ Y' ∈ V, Y' ⊆ Y ∧ Wide V Y' ∧
        ∀ a ∈ Y', ∀ x ∈ a, ∀ y ∈ b, ZFSet.pair x y ∉ R ∧ ZFSet.pair y x ∉ R :=
  h.thinRelation.exists_off hY hw hn

/-- Choose pairwise incomparable members from finitely many wide families in a tree. -/
theorem exists_free (h : IsThinTree V T R) {k : ℕ} (Y : Fin k → ZFSet.{u}) (hY : ∀ i, Y i ∈ V)
    (hw : ∀ i, Wide V (Y i)) (hn : ∀ i, ∀ a ∈ Y i, a ⊆ T ∧ {x | x ∈ a}.encard ≤ n) :
    ∃ a : Fin k → ZFSet.{u}, (∀ i, a i ∈ Y i) ∧ ∀ i j, i ≠ j → Free R (a i) (a j) :=
  h.thinRelation.exists_free Y hY hw hn

/-- Let `a` have at most `n` elements, none of which is below an element of one of `n + 1` pairwise
incomparable sets. Then one of these sets is incomparable with `a`. -/
theorem exists_free_of_card (h : IsThinTree V T R) (haT : a ⊆ T) (han : {x | x ∈ a}.encard ≤ n)
    (c : Fin (n + 1) → ZFSet.{u}) (hc : ∀ j, c j ⊆ T) (hf : ∀ i j, i ≠ j → Free R (c i) (c j))
    (hac : ∀ j, ∀ x ∈ c j, ∀ y ∈ a, ZFSet.pair y x ∉ R) : ∃ j, Free R (c j) a := by
  have h' := h.boundsPredecessors.exists_free_of_card haT han
  rw [Nat.mul_one] at h'
  exact h' c hc hf hac

end IsThinTree

end TopologyByExample.Forcing.CompactLSpaces
