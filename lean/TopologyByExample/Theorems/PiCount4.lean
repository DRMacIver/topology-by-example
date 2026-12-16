/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.CountableEndomorphisms
public import TopologyByExample.Theorems.FewerThanContinuum
public import TopologyByExample.Theorems.Paracompactness
public import TopologyByExample.Theorems.PointGames
import all TopologyByExample.Theorems.PointGames
public import TopologyByExample.Theorems.Develop
public import TopologyByExample.Theorems.CountableSpread
public import TopologyByExample.Theorems.SuccessorCardinalStages
import Mathlib.Order.OrderIsoNat

/-!
# Countability and finiteness from maps, games and covers

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

public section

open Topology TopologicalSpace Set Function Filter

namespace TopologyByExample

variable {X : Type*} [TopologicalSpace X]

namespace CountableEndomorphisms

private theorem no_choices [h : CountableEndomorphisms X] {ι : Type*} [Infinite ι]
    (f : Set ι → X → X) (hf : ∀ s, Continuous (f s)) (hi : Injective f) : False := by
  have := h.out
  have h' : Injective (fun s ↦ (⟨f s, hf s⟩ : C(X, X))) :=
    fun _ _ e ↦ hi (congrArg DFunLike.coe e)
  have := h'.countable
  have hc : Cardinal.mk (Set ι) ≤ Cardinal.aleph0 := Cardinal.mk_le_aleph0
  rw [Cardinal.mk_set] at hc
  exact (Cardinal.cantor _).not_ge (hc.trans (Cardinal.aleph0_le_mk ι))

private theorem two_values [CountableEndomorphisms X] [Infinite X] {a b : X}
    (hne : a ≠ b) (hc : ∀ f : X → X, (∀ x, f x = a ∨ f x = b) → Continuous f) : False := by
  classical
  apply no_choices (ι := X) (fun s x ↦ if x ∈ s then a else b)
  · exact fun s ↦ hc _ fun x ↦ by split <;> simp
  · intro s t e
    ext x
    simpa [hne.symm] using congrArg (fun f : X → X ↦ f x = a) e

private theorem separated [CountableEndomorphisms X] [Infinite X] : T0Space X := by
  apply (t0Space_iff_inseparable X).mpr
  intro a b hab
  by_contra hn
  apply two_values hn
  intro f hf
  apply continuous_def.mpr
  intro U hu
  have he (x : X) : f x ∈ U ↔ a ∈ U := by
    rcases hf x with h | h <;> rw [h]
    exact (hab.mem_open_iff hu).symm
  by_cases ha : a ∈ U
  · rw [eq_univ_of_forall (show ∀ x, x ∈ f ⁻¹' U from fun x ↦ (he x).mpr ha)]
    exact isOpen_univ
  · rw [eq_empty_of_forall_notMem (show ∀ x, x ∉ f ⁻¹' U from fun x h ↦ ha ((he x).mp h))]
    exact isOpen_empty

private theorem not_discrete [CountableEndomorphisms X] [Infinite X] (h : DiscreteTopology X) :
    False := by
  obtain ⟨a, b, hn⟩ := exists_pair_ne X
  exact two_values hn fun _ _ ↦ continuous_of_discreteTopology

/-- A countable clopen partition of the complement of a nonisolated point
gives uncountably many independent choices of collapsing maps. -/
theorem regular [CountableEndomorphisms X] [RegularSpace X] : Finite X := by
  classical
  by_contra hn
  have : Infinite X := ⟨hn⟩
  have : T0Space X := separated
  have : Countable X := countable_of_countableEndomorphisms
  have : NormalSpace X := normalSpace_of_paracompactSpace_of_regularSpace
  have : T4Space X := ⟨⟩
  have : TotallySeparatedSpace X := totallySeparatedSpace_of_countable
  obtain ⟨p, hp⟩ := not_forall.mp (show ¬ ∀ p : X, IsOpen ({p} : Set X) from
    fun h ↦ not_discrete (discreteTopology_iff_isOpen_singleton.mpr h))
  obtain ⟨e, he⟩ := exists_surjective_nat X
  have hex (n : ℕ) : ∃ U : Set X, IsClopen U ∧ p ∉ U ∧ (e n ≠ p → e n ∈ U) := by
    by_cases h : e n = p
    · exact ⟨∅, isClopen_empty, notMem_empty _, fun h' ↦ (h' h).elim⟩
    obtain ⟨U, hu, hx, hy⟩ := exists_isClopen_of_totally_separated h
    exact ⟨U, hu, hy, fun _ ↦ hx⟩
  choose U hu hpU heU using hex
  let V (n : ℕ) := U n \ ⋃ k ∈ Iio n, U k
  have hv (n : ℕ) : IsClopen (V n) :=
    (hu n).inter ((finite_Iio n).isClopen_biUnion fun k _ ↦ hu k).compl
  have unique {x : X} {i j : ℕ} (hi : x ∈ V i) (hj : x ∈ V j) : i = j :=
    le_antisymm (le_of_not_gt fun h ↦ hi.2 (mem_iUnion₂.mpr ⟨j, h, hj.1⟩))
      (le_of_not_gt fun h ↦ hj.2 (mem_iUnion₂.mpr ⟨i, h, hi.1⟩))
  let I := {n | (V n).Nonempty}
  have cover (x : X) (hx : x ≠ p) : ∃ i : I, x ∈ V i := by
    have hex : ∃ n, x ∈ U n := by
      obtain ⟨n, rfl⟩ := he x
      exact ⟨n, heU n hx⟩
    have hm : x ∈ V (Nat.find hex) := by
      refine ⟨Nat.find_spec hex, ?_⟩
      intro h
      obtain ⟨k, hk, h'⟩ := mem_iUnion₂.mp h
      exact Nat.find_min hex hk h'
    exact ⟨⟨_, x, hm⟩, hm⟩
  have : Infinite I := by
    constructor
    intro h
    have hc := (finite_coe_iff.mp h).isClopen_biUnion (fun i _ ↦ hv i)
    have heq : (⋃ i ∈ I, V i)ᶜ = {p} := by
      ext x
      constructor
      · intro hx
        by_contra h
        obtain ⟨i, hi⟩ := cover x h
        exact hx (mem_iUnion₂.mpr ⟨i, i.property, hi⟩)
      · rintro rfl h
        obtain ⟨i, -, hi⟩ := mem_iUnion₂.mp h
        exact hpU i hi.1
    exact hp (heq ▸ hc.compl.isOpen)
  let f (s : Set I) (x : X) := if ∃ i ∈ s, x ∈ V i then p else x
  have heq (s : Set I) (i : I) {x : X} (hx : x ∈ V i) :
      f s x = if i ∈ s then p else x := by
    have h : (∃ j ∈ s, x ∈ V j) ↔ i ∈ s := by
      refine ⟨?_, fun hi ↦ ⟨i, hi, hx⟩⟩
      rintro ⟨j, hj, hxj⟩
      exact (show j = i from Subtype.ext (unique hxj hx)) ▸ hj
    simp only [f, h]
  apply no_choices f
  · intro s
    apply continuous_iff_continuousAt.mpr
    intro x
    by_cases h : x = p
    · subst x
      have hf : f s p = p := by simp [f]
      rw [ContinuousAt, hf]
      exact fun W hw ↦ mem_map.mpr (mem_of_superset hw fun y hy ↦ by
        change f s y ∈ W
        unfold f
        split
        · exact mem_of_mem_nhds hw
        · exact hy)
    obtain ⟨i, hi⟩ := cover x h
    have ht := (hv i).isOpen.mem_nhds hi
    by_cases e : i ∈ s
    · exact (continuousAt_const (y := p)).congr_of_eventuallyEq
        (Filter.eventually_of_mem ht fun y hy ↦ (heq s i hy).trans (ite_eq_left e))
    · exact continuousAt_id.congr_of_eventuallyEq
        (Filter.eventually_of_mem ht fun y hy ↦ (heq s i hy).trans (ite_eq_right e))
  · intro s t h
    ext i
    obtain ⟨x, hx⟩ := i.property
    have hne : x ≠ p := fun he ↦ hpU i (he ▸ hx.1)
    simpa [heq s i hx, heq t i hx, hne] using congrArg (fun g : X → X ↦ g x = p) h

private theorem chain [CountableEndomorphisms X] (r : X → X → Prop)
    (tr : ∀ {x y z}, r x y → r y z → r x z)
    (hc : ∀ f : X → X, (∀ x y, r x y → r (f x) (f y)) → Continuous f)
    (a : ℕ → X) (ha : ∀ i j, r (a i) (a j) ↔ i ≤ j) : False := by
  classical
  have hi : Injective a := fun i j he ↦ le_antisymm
    ((ha i j).mp (he ▸ (ha i i).mpr le_rfl)) ((ha j i).mp (he ▸ (ha i i).mpr le_rfl))
  let P (x : X) := ∃ n, ¬r (a n) x
  let k (s : Set ℕ) (n : ℕ) := 2*n + if n - 1 ∈ s then 1 else 0
  have hm (s : Set ℕ) : Monotone (k s) := by
    intro n m h
    rcases h.eq_or_lt with rfl | e
    · exact le_rfl
    unfold k
    split <;> split <;> omega
  let f (s : Set ℕ) (x : X) := if h : P x then a (k s (Nat.find h)) else x
  apply no_choices f
  · intro s
    apply hc
    intro x y h
    unfold f
    split
    next hx =>
      split
      next hy =>
        refine (ha _ _).mpr (hm s (Nat.find_min' hx ?_))
        exact fun e ↦ Nat.find_spec hy (tr e h)
      next hy => exact of_not_not fun e ↦ hy ⟨_, e⟩
    next hx =>
      split
      next hy =>
        obtain ⟨n, hn⟩ := hy
        exact (hx ⟨n, fun he ↦ hn (tr he h)⟩).elim
      next => exact h
  · intro s t e
    ext n
    have hp : P (a n) := ⟨n+1, fun h ↦ (Nat.not_succ_le_self n) ((ha _ _).mp h)⟩
    have he : Nat.find hp = n+1 := by
      apply le_antisymm (Nat.find_min' hp (fun h ↦ (Nat.not_succ_le_self n) ((ha _ _).mp h)))
      exact Nat.succ_le_of_lt (lt_of_not_ge fun h ↦ Nat.find_spec hp ((ha _ _).mpr h))
    have heq := congrFun e (a n)
    simp only [f, dite_eq_left hp, he] at heq
    have h := hi heq
    by_cases es : n ∈ s <;> by_cases et : n ∈ t <;> simp [es, et, k] at h ⊢

private theorem continuous_of_rel [AlexandrovDiscrete X] (f : X → X)
    (h : ∀ x y, x ⤳ y → f x ⤳ f y) : Continuous f :=
  continuous_def.mpr fun _ hu ↦ isOpen_iff_forall_specializes.mpr fun x y he hy ↦
    isOpen_iff_forall_specializes.mp hu _ _ (h x y he) hy

/-- An infinite specialization order gives independent choices along a chain
or on an antichain. -/
theorem alexandrov [CountableEndomorphisms X] [AlexandrovDiscrete X] : Finite X := by
  classical
  by_contra hn
  have : Infinite X := ⟨hn⟩
  have : T0Space X := separated
  let u := Infinite.natEmbedding X
  let r (x y : X) := x ⤳ y
  have : IsTrans X r := ⟨fun _ _ _ h h' ↦ Specializes.trans h h'⟩
  have : IsTrans X (flip r) := ⟨fun _ _ _ h h' ↦ Specializes.trans h' h⟩
  have key (a : ℕ ↪ X) (i j : ℕ) (h : a i ⤳ a j) (h' : a j ⤳ a i) : i = j :=
    a.injective (h.antisymm h').eq
  obtain ⟨g, hg | hg⟩ := exists_increasing_or_nonincreasing_subseq r u
  · let a := g.toEmbedding.trans u
    apply chain r (fun h h' ↦ Specializes.trans h h') continuous_of_rel a
    intro i j
    refine ⟨fun h ↦ le_of_not_gt fun e ↦ e.ne' (key a i j h (hg _ _ e)), ?_⟩
    intro h
    rcases h.eq_or_lt with rfl | hh
    · exact specializes_rfl
    exact hg _ _ hh
  let b := g.toEmbedding.trans u
  obtain ⟨k, hk | hk⟩ := exists_increasing_or_nonincreasing_subseq (flip r) b
  · let a := k.toEmbedding.trans b
    apply chain (flip r) (fun h h' ↦ Specializes.trans h' h)
      (fun f h ↦ continuous_of_rel f (fun x y ↦ h y x)) a
    intro i j
    refine ⟨fun h ↦ le_of_not_gt fun e ↦ e.ne' (key a i j (hk _ _ e) h), ?_⟩
    intro h
    rcases h.eq_or_lt with rfl | hn
    · exact specializes_rfl
    exact hk _ _ hn
  let a := k.toEmbedding.trans b
  have he (i j : ℕ) (h : a i ⤳ a j) : i = j := by
    rcases lt_trichotomy i j with e | e | e
    · exact (hg _ _ (k.strictMono e) h).elim
    · exact e
    · exact (hk _ _ e h).elim
  by_cases h : ∃ x y : X, x ⤳ y ∧ x ≠ y
  · obtain ⟨p, q, hp, hne⟩ := h
    let f (s : Set ℕ) (x : X) := if ∃ i ∈ s, x ⤳ a i then p else q
    apply no_choices f
    · intro s
      apply continuous_of_rel
      intro x y hxy
      unfold f
      split <;> split <;> try first | exact specializes_rfl | exact hp
      next hx hy =>
        obtain ⟨i, hi, h⟩ := hy
        exact (hx ⟨i, hi, hxy.trans h⟩).elim
    · have hf (s : Set ℕ) (i : ℕ) : f s (a i) = p ↔ i ∈ s := by
        have H : (∃ j ∈ s, a i ⤳ a j) ↔ i ∈ s := by
          refine ⟨?_, fun hi ↦ ⟨i, hi, specializes_rfl⟩⟩
          rintro ⟨j, hj, hij⟩
          exact (he _ _ hij).symm ▸ hj
        simp [f, H, hne.symm]
      intro s t e
      ext i
      rw [← hf s i, ← hf t i, e]
  · apply not_discrete (X := X)
    apply discreteTopology_iff_isOpen_singleton.mpr
    exact fun x ↦ isOpen_iff_forall_specializes.mpr fun y z hy hz ↦
      (show y = z by by_contra he; exact h ⟨_, _, hy, he⟩).symm ▸ hz

end CountableEndomorphisms

/-- At each fixed scale, only countably many members of a well-ordered cover
can first cover a point together with its ball at that scale. -/
theorem Develop.hereditary_of_symm_extent [Develop.Symmetrizable X]
    (h : ∀ s : Set X, ¬s.Countable → ∃ x, AccPt x (𝓟 s)) : HereditarilyLindelofSpace X := by
  classical
  obtain ⟨B, _, hsym, ha, hd, ho⟩ := Develop.Symmetrizable.out (X := X)
  constructor
  intro S _
  apply isLindelof_iff_countable_subcover.mpr
  intro ι U hu hc
  let first (x : X) (i : ι) := x ∈ U i ∧ ∀ j, x ∈ U j → ¬WellOrderingRel j i
  have hfirst (x : X) (hx : x ∈ ⋃ i, U i) : ∃ i, first x i :=
    (WellOrderingRel.isWellOrder (α := ι)).wf.has_min {i | x ∈ U i} (mem_iUnion.mp hx)
  let A (n : ℕ) := {i | ∃ x, first x i ∧ B n x ⊆ U i}
  have count (n : ℕ) : (A n).Countable := by
    choose x hx hb using fun i : A n ↦ show ∃ x, first x i ∧ B n x ⊆ U i from i.property
    have key {i j : A n} (h : x i = x j) : i = j := by
      apply Subtype.ext
      rcases trichotomous_of WellOrderingRel i.val j.val with e | e | e
      · exact ((hx j).2 _ (h ▸ (hx i).1) e).elim
      · exact e
      · exact ((hx i).2 _ (h.symm ▸ (hx j).1) e).elim
    have thin (y : X) : ∃ k, ∀ i j, x i ∈ B k y → x j ∈ B k y → x i = x j := by
      by_cases hy : y ∈ ⋃ i, U i
      · obtain ⟨j, hj⟩ := hfirst y hy
        obtain ⟨m, hm⟩ := (ho _).mp (hu j) y hj.1
        have single (i : A n) (hi : x i ∈ B (max n m) y) : i.val = j := by
          rcases trichotomous_of WellOrderingRel i.val j with e | e | e
          · exact (hj.2 _ (hb i (hsym _ _ _ (ha y (le_max_left _ _) hi))) e).elim
          · exact e
          · exact ((hx i).2 _ (hm (ha y (le_max_right _ _) hi)) e).elim
        exact ⟨max n m, fun i l hi hl ↦ congrArg x
          (Subtype.ext ((single i hi).trans (single l hl).symm))⟩
      · exact ⟨n, fun i _ hi _ ↦ (hy (mem_iUnion.mpr ⟨i, hb i (hsym _ _ _ hi)⟩)).elim⟩
    have hcount : (range x).Countable := by
      by_contra hn
      obtain ⟨y, hy⟩ := h _ hn
      let W := (range x \ {y})ᶜ
      have hw : IsOpen W := by
        apply (ho W).mpr
        intro z hz
        obtain ⟨k, hk⟩ := thin z
        by_cases he : ∃ i, x i ∈ B k z ∧ x i ≠ y
        · obtain ⟨i, hi, hne⟩ := he
          have hzi : z ≠ x i := fun e ↦ hz ⟨⟨i, e.symm⟩, e.symm ▸ hne⟩
          obtain ⟨l, hl⟩ := not_forall.mp (mt (hd z (x i)) hzi)
          refine ⟨max k l, fun w hw hbad ↦ ?_⟩
          obtain ⟨⟨j, rfl⟩, -⟩ := hbad
          exact hl ((hk j i (ha z (le_max_left _ _) hw) hi) ▸ (ha z (le_max_right _ _) hw))
        · refine ⟨k, fun w hw hbad ↦ ?_⟩
          obtain ⟨⟨j, rfl⟩, hne⟩ := hbad
          exact he ⟨j, hw, hne⟩
      obtain ⟨w, ⟨hw, hxw⟩, hne⟩ := accPt_iff_nhds.mp hy W
        (hw.mem_nhds (fun e ↦ e.2 rfl))
      exact hw ⟨hxw, hne⟩
    have := hcount.to_subtype
    exact countable_coe_iff.mp (Equiv.ofInjective x (fun _ _ e ↦ key e)).injective.countable
  refine ⟨⋃ n, A n, countable_iUnion count, fun x hx ↦ ?_⟩
  obtain ⟨i, hi⟩ := hfirst x (hc hx)
  obtain ⟨n, hn⟩ := (ho _).mp (hu i) x hi.1
  exact mem_iUnion₂.mpr ⟨i, mem_iUnion.mpr ⟨n, x, hi, hn⟩, hi.1⟩

open CardinalFunctions.SuccessorStages Cardinal

/-- At a point which is not Gδ, the neighbourhood strategy would produce
an uncountable discrete family converging along every increasing sequence. -/
theorem WSpace.gdelta_of_spread {Y : Type*} [TopologicalSpace Y] [WSpace Y] [T2Space Y]
    [CountableSpread Y] (x : Y) : IsGδ ({x} : Set Y) := by
  classical
  by_contra hn
  obtain ⟨U, hu, hw⟩ := WSpace.out x
  let I := Stage (ℵ₀ : Cardinal.{0})
  let D := {y : Y // y ≠ x}
  have step (a : I) (p : Iio a → D) : ∃ y : D, (∀ i, (p i).val ≠ y.val) ∧
      ∀ n (t : Fin n → Iio a), y.val ∈ U n (fun k ↦ (p (t k)).val) := by
    have : Countable (Iio a) := (le_aleph0_iff_set_countable.mp (cardinal_Iio_le a)).to_subtype
    let V (i : Iio a) := ({(p i).val} : Set Y)ᶜ
    let W (t : Σ n, Fin n → Iio a) := interior (U t.1 (fun k ↦ (p (t.2 k)).val))
    have hg : IsGδ ((⋂ i, V i) ∩ ⋂ t, W t) :=
      (IsGδ.iInter (s := V) fun _ ↦ isClosed_singleton.isOpen_compl.isGδ).inter
        (IsGδ.iInter (s := W) fun _ ↦ isOpen_interior.isGδ)
    have hx : x ∈ ((⋂ i, V i) ∩ ⋂ t, W t) :=
      ⟨mem_iInter.mpr fun i ↦ (p i).property.symm,
        mem_iInter.mpr fun t ↦ mem_interior_iff_mem_nhds.mpr (hu _ _)⟩
    obtain ⟨y, hy, hy'⟩ := not_subset.mp (show ¬ ((⋂ i, V i) ∩ ⋂ t, W t) ⊆ {x} from
      fun hs ↦ hn ((subset_antisymm hs (singleton_subset_iff.mpr hx)) ▸ hg))
    exact ⟨⟨y, hy'⟩, fun i ↦ Ne.symm (mem_iInter.mp hy.1 i),
      fun n t ↦ interior_subset (mem_iInter.mp hy.2 ⟨n, t⟩)⟩
  choose pick hne hp using step
  let y : I → D := wellFounded_lt.fix fun a old ↦ pick a (fun b ↦ old b.val b.property)
  have he (j : I) : y j = pick j (fun b ↦ y b.val) := by
    unfold y
    rw [WellFounded.fix_eq]
  have ne {i j : I} (h : i < j) : (y i).val ≠ (y j).val := by
    rw [he j]
    exact hne _ (fun b ↦ y b.val) ⟨i, h⟩
  have inj : Injective (fun i ↦ (y i).val) := by
    intro i j e
    exact (lt_trichotomy i j).elim (fun h ↦ (ne h e).elim)
      (fun h ↦ h.elim id fun h ↦ (ne h e.symm).elim)
  have fin (V : Set Y) (hv : V ∈ 𝓝 x) : {i : I | (y i).val ∉ V}.Finite := by
    let A := {i : I | (y i).val ∉ V}
    by_contra hn
    have : Infinite A := ⟨fun h ↦ hn (finite_coe_iff.mp h)⟩
    obtain ⟨f, hf | hf⟩ := Infinite.exists_strictMono_or_strictAnti A
    · let s (n : ℕ) := (y (f n)).val
      have hs (n : ℕ) : s n ∈ U n (past s n) := by
        change (y (f n)).val ∈ _
        rw [he (f n)]
        exact hp _ (fun b ↦ y b.val) n (fun k ↦ ⟨f k, hf k.isLt⟩)
      obtain ⟨n, hn⟩ := (hw s hs).eventually hv |>.exists
      exact (f n).property hn
    · exact not_strictAnti_of_wellFoundedLT f hf
  have sep (i : I) : ∃ V : Set Y, IsOpen V ∧ ∀ j, (y j).val ∈ V ↔ i = j := by
    obtain ⟨u, v, hu, hv, hi, hx, hd⟩ := t2_separation (y i).property
    let Z := (fun j ↦ (y j).val) '' {j | (y j).val ∉ v}
    have hz : Z.Finite := (fin v (hv.mem_nhds hx)).image _
    refine ⟨u \ (Z \ {(y i).val}), hu.sdiff hz.sdiff.isClosed, fun j ↦ ?_⟩
    refine ⟨fun h ↦ ?_, by rintro rfl; exact ⟨hi, fun h ↦ h.2 rfl⟩⟩
    by_contra hne
    exact h.2 ⟨⟨j, disjoint_left.mp hd h.1, rfl⟩, fun e ↦ hne (inj e.symm)⟩
  choose V hv hmem using sep
  have := CountableSpread.countable_index (fun i ↦ (y i).val) V hv hmem
  have hl : #I ≤ ℵ₀ := mk_le_aleph0
  rw [cardinal_stage] at hl
  exact (Order.lt_succ _).not_ge hl

end TopologyByExample
