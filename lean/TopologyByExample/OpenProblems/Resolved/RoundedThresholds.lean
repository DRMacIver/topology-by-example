/-
Copyright (c) 2026 Evgenii Pavlov. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Evgenii Pavlov
-/
module

public import Mathlib.Topology.Separation.Regular
public import Mathlib.Topology.LocallyFinite
public import Mathlib.Data.Rat.Encodable
import Mathlib.Order.ConditionallyCompleteLattice.Finset
import Mathlib.Data.Set.Finite.Lattice
import Mathlib.Order.Interval.Finset.Nat
public import Mathlib.Algebra.Order.Field.Rat
import Mathlib.Order.Preorder.Finite

/-!
# Interpolating between discrete families without introducing finite intersections

We insert one rational threshold into one layer at each stage. To insert a new
open set, start with the union of its closed core and the closures of the
stronger cuts already constructed. Local finiteness allows us to enlarge this
union without introducing any new intersection with old closed sets.

The point of this extra requirement is to control limits of thresholds. A
finite list of simultaneous demands at late stages can be moved back to an
earlier stage, rounding each threshold up. For a family using only finitely
many indices, we can freeze the construction once all its indices are present.
There are then only finitely many possible rounded thresholds per index.

This file was written by Codex (OpenAI's GPT-6 model) working under the direction
of Evgenii Pavlov.
-/

open Set Filter Topology

namespace TopologyByExample.OpenProblems.Resolved.SorgenfreyCuts

variable {X I : Type} [TopologicalSpace X]

private def preserves (t : I × ℚ → ℕ) (K : I → Set X) (B : I × ℚ → Set X)
    (n : ℕ) (x y : X) : Prop :=
  ∀ p, t p < n → (x ∈ K p.1 → y ∈ K p.1) ∧ (x ∈ closure (B p) → y ∈ closure (B p))

private def core (t : I × ℚ → ℕ) (K : I → Set X) (B : I × ℚ → Set X)
    (p : I × ℚ) : Set X :=
  K p.1 ∪ ⋃ q ∈ {q | t (p.1, q) < t p ∧ p.2 < q}, closure (B (p.1, q))

private def fits (t : I × ℚ → ℕ) (K O : I → Set X) (p : I × ℚ)
    (B : I × ℚ → Set X) (U : Set X) : Prop :=
  (IsOpen U ∧ K p.1 ⊆ U ∧ closure U ⊆ O p.1) ∧
  (∀ q, t (p.1, q) < t p →
    (q < p.2 → closure U ⊆ B (p.1, q)) ∧ (p.2 < q → closure (B (p.1, q)) ⊆ U)) ∧
  ∀ x ∈ closure U, ∃ y ∈ core t K B p, preserves t K B (t p) x y

private theorem fits_congr {t : I × ℚ → ℕ} {K O : I → Set X} {p : I × ℚ}
    {B C : I × ℚ → Set X} {U : Set X} (h : fits t K O p B U)
    (e : ∀ q, t q < t p → B q = C q) : fits t K O p C U := by
  refine ⟨h.1, fun q hq ↦ ?_, fun x hx ↦ ?_⟩
  · rw [← e _ hq]
    exact h.2.1 q hq
  obtain ⟨y, hy, hs⟩ := h.2.2 x hx
  refine ⟨y, ?_, fun q hq ↦ ?_⟩
  · rcases hy with hy | hy
    · exact Or.inl hy
    obtain ⟨q, hq, hy⟩ := mem_iUnion₂.mp hy
    exact Or.inr (mem_iUnion₂.mpr ⟨q, hq, by rwa [← e _ hq.1]⟩)
  · rw [← e q hq]
    exact hs q hq

private theorem nested {t : I × ℚ → ℕ} {K O : I → Set X} {B : I × ℚ → Set X}
    (same : ∀ p q, t p = t q → p.2 = q.2)
    {i : I} {q r : ℚ} (hq : fits t K O (i, q) B (B (i, q)))
    (hr : fits t K O (i, r) B (B (i, r))) (h : q < r) : closure (B (i, r)) ⊆ B (i, q) := by
  rcases lt_trichotomy (t (i, q)) (t (i, r)) with hl | he | hg
  · exact (hr.2.1 q hl).1 h
  · exact (h.ne (same _ _ he)).elim
  · exact (hq.2.1 r hg).2 h

private theorem eventually_preserves (level : I → ℕ) (t : I × ℚ → ℕ)
    (same : ∀ p q, t p = t q ↔ level p.1 = level q.1 ∧ p.2 = q.2)
    (K O : I → Set X) (hc : ∀ i, IsClosed (K i)) (hko : ∀ i, K i ⊆ O i)
    (hl : ∀ n, LocallyFinite (fun i : {i // level i = n} ↦ O i.val))
    (B : I × ℚ → Set X) (n : ℕ) (hb : ∀ q, t q < n → closure (B q) ⊆ O q.1)
    (x : X) : ∀ᶠ y in 𝓝 x, preserves t K B n y x := by
  induction n with
  | zero => exact Eventually.of_forall fun _ _ h ↦ False.elim (Nat.not_lt_zero _ h)
  | succ n ih =>
    specialize ih (fun q h ↦ hb q (Nat.lt_succ_of_lt h))
    by_cases h : ∃ p, t p = n
    · obtain ⟨⟨i, r⟩, rfl⟩ := h
      let J := {j // level j = level i}
      have hk : LocallyFinite (fun j : J ↦ K j.val) := (hl _).subset fun j ↦ hko _
      have hd : LocallyFinite (fun j : J ↦ closure (B (j.val, r))) := by
        refine (hl _).subset fun j ↦ hb (j.val, r) ?_
        exact Nat.lt_succ_of_le ((same (j.val, r) (i, r)).mpr ⟨j.property, rfl⟩).le
      filter_upwards [ih, hk.eventually_subset (fun _ ↦ hc _) x,
        hd.eventually_subset (fun _ ↦ isClosed_closure) x] with y hy hyK hyD
      rintro ⟨j, s⟩ hj
      rcases Nat.lt_succ_iff.mp hj |>.lt_or_eq with hlt | he
      · exact hy _ hlt
      obtain ⟨hji, hrs⟩ := (same _ _).mp he
      change s = r at hrs
      subst s
      exact ⟨fun h ↦ @hyK ⟨j, hji⟩ h, fun h ↦ @hyD ⟨j, hji⟩ h⟩
    · filter_upwards [ih] with y hy p hp
      exact hy p ((Nat.lt_succ_iff.mp hp).lt_of_ne fun he ↦ h ⟨p, he⟩)

private theorem finite_old {t : I × ℚ → ℕ} (same : ∀ p q, t p = t q → p.2 = q.2)
    (i : I) (n : ℕ) : {q : ℚ | t (i, q) < n}.Finite := by
  have inj : Function.Injective (fun q ↦ t (i, q)) := fun _ _ h ↦ same _ _ h
  exact (finite_Iio n).preimage inj.injOn

private theorem new_cut [NormalSpace X] (level : I → ℕ) (t : I × ℚ → ℕ)
    (same : ∀ p q, t p = t q ↔ level p.1 = level q.1 ∧ p.2 = q.2)
    (K O : I → Set X) (hc : ∀ i, IsClosed (K i)) (ho : ∀ i, IsOpen (O i))
    (hko : ∀ i, K i ⊆ O i)
    (hl : ∀ n, LocallyFinite (fun i : {i // level i = n} ↦ O i.val))
    (p : I × ℚ) (B : I × ℚ → Set X)
    (hb : ∀ q, t q < t p → fits t K O q B (B q)) :
    ∃ U, fits t K O p B U := by
  have eq : ∀ u v, t u = t v → u.2 = v.2 := fun u v h ↦ ((same u v).mp h).2
  let C := core t K B p
  have hf := finite_old eq p.1 (t p)
  have hA : {q | t (p.1, q) < t p ∧ p.2 < q}.Finite := hf.subset fun _ h ↦ h.1
  have hC : IsClosed C :=
    (hc p.1).union (hA.isClosed_biUnion fun _ _ ↦ isClosed_closure)
  let L := {q | t (p.1, q) < t p ∧ q < p.2}
  let V := O p.1 ∩ ⋂ q ∈ L, B (p.1, q)
  have hV : IsOpen V := (ho _).inter
    ((hf.subset (t := L) fun _ h ↦ h.1).isOpen_biInter fun _ h ↦ (hb _ h.1).1.1)
  have hCV : C ⊆ V := by
    intro x hx
    rcases hx with h | h
    · exact ⟨hko _ h, mem_iInter₂.mpr fun _ hq ↦ (hb _ hq.1).1.2.1 h⟩
    obtain ⟨r, hr, hxr⟩ := mem_iUnion₂.mp h
    refine ⟨(hb _ hr.1).1.2.2 hxr, mem_iInter₂.mpr fun q hq ↦ ?_⟩
    exact nested eq (hb _ hq.1) (hb _ hr.1) (hq.2.trans hr.2) hxr
  let W := {x | ∃ y ∈ C, preserves t K B (t p) x y}
  have hW : IsOpen W := by
    refine isOpen_iff_mem_nhds.mpr ?_
    rintro x ⟨y, hy, hxy⟩
    filter_upwards [eventually_preserves level t same K O hc hko hl B (t p)
      (fun q h ↦ (hb q h).1.2.2) x] with z hz
    exact ⟨y, hy, fun q h ↦ ⟨(hxy q h).1 ∘ (hz q h).1, (hxy q h).2 ∘ (hz q h).2⟩⟩
  have hCW : C ⊆ W := fun x hx ↦ ⟨x, hx, fun _ _ ↦ ⟨id, id⟩⟩
  obtain ⟨U, hu, hcu, huw⟩ := normal_exists_closure_subset hC (hV.inter hW) (subset_inter hCV hCW)
  refine ⟨U, ⟨hu, fun _ h ↦ hcu (.inl h), fun _ h ↦ (huw h).1.1⟩, ?_,
    fun _ h ↦ (huw h).2⟩
  intro q hq
  exact ⟨fun h _ hx ↦ mem_iInter₂.mp (huw hx).1.2 q ⟨hq, h⟩,
    fun h _ hx ↦ hcu (.inr (mem_iUnion₂.mpr ⟨q, ⟨hq, h⟩, hx⟩))⟩

private theorem all_cuts [NormalSpace X] (level : I → ℕ) (t : I × ℚ → ℕ)
    (same : ∀ p q, t p = t q ↔ level p.1 = level q.1 ∧ p.2 = q.2)
    (K O : I → Set X) (hc : ∀ i, IsClosed (K i)) (ho : ∀ i, IsOpen (O i))
    (hko : ∀ i, K i ⊆ O i)
    (hl : ∀ n, LocallyFinite (fun i : {i // level i = n} ↦ O i.val)) :
    ∃ B : I × ℚ → Set X, ∀ p, fits t K O p B (B p) := by
  classical
  let old (p : I × ℚ) (g : ∀ q, t q < t p → Set X) (q : I × ℚ) :=
    if h : t q < t p then g q h else ∅
  let step (p : I × ℚ) (g : ∀ q, t q < t p → Set X) :=
    if h : ∃ U, fits t K O p (old p g) U then h.choose else ∅
  let wf : WellFounded (fun p q ↦ t p < t q) := (measure t).wf
  let B := wf.fix (C := fun _ ↦ Set X) step
  refine ⟨B, fun p ↦ ?_⟩
  induction p using wf.induction with
  | h p ih =>
    let g (q : I × ℚ) (_ : t q < t p) := B q
    have he (q) (hq : t q < t p) : old p g q = B q := by simp [old, g, hq]
    have hb (q) (hq : t q < t p) : fits t K O q (old p g) (old p g q) := by
      rw [he q hq]
      exact fits_congr (ih q hq) fun r hr ↦ (he r (hr.trans hq)).symm
    have hu := new_cut level t same K O hc ho hko hl p (old p g) hb
    have hb' : B p = step p g := WellFounded.fix_eq _ _ _
    rw [hb']
    refine fits_congr (B := old p g) ?_ he
    unfold step
    rw [dite_eq_left hu]
    exact hu.choose_spec


/-- At stage n the demand p is certified by the core or by a cut at least as strong. -/
private def metAt (t : I × ℚ → ℕ) (K : I → Set X) (B : I × ℚ → Set X)
    (n : ℕ) (x : X) (p : I × ℚ) : Prop :=
  x ∈ K p.1 ∨ ∃ q : ℚ, t (p.1, q) < n ∧ p.2 ≤ q ∧ x ∈ closure (B (p.1, q))

/-- Remove the last stage from all certificates simultaneously. -/
private theorem back (level : I → ℕ) (t : I × ℚ → ℕ)
    (same : ∀ p q, t p = t q ↔ level p.1 = level q.1 ∧ p.2 = q.2)
    (K O : I → Set X) (hd : ∀ i j, level i = level j → i ≠ j → Disjoint (O i) (O j))
    (B : I × ℚ → Set X) (hb : ∀ p, fits t K O p B (B p))
    (S : Set (I × ℚ)) (n : ℕ) (hn : ∀ p ∈ S, t (p.1, 0) < n)
    (x : X) (hx : ∀ p ∈ S, metAt t K B (n + 1) x p) :
    ∃ y, ∀ p ∈ S, metAt t K B n y p := by
  by_cases h : ∃ a, t a = n ∧ x ∈ closure (B a)
  · obtain ⟨a, ha, hxa⟩ := h
    obtain ⟨y, hy, hyx⟩ := (hb a).2.2 x hxa
    rw [ha] at hyx
    refine ⟨y, fun p hp ↦ ?_⟩
    rcases hx p hp with hk | ⟨r, hr, hpr, hxr⟩
    · exact Or.inl ((hyx (p.1, 0) (hn p hp)).1 hk)
    rcases (Nat.lt_succ_iff.mp hr).lt_or_eq with hl | he
    · exact Or.inr ⟨r, hl, hpr, (hyx _ hl).2 hxr⟩
    have heq : a = (p.1, r) := by
      obtain ⟨hlevel, heq⟩ := (same a (p.1, r)).mp (ha.trans he.symm)
      refine Prod.ext ?_ heq
      by_contra hne
      exact disjoint_left.mp (hd _ _ hlevel hne) ((hb a).1.2.2 hxa) ((hb _).1.2.2 hxr)
    subst a
    rcases hy with hk | hu
    · exact Or.inl hk
    obtain ⟨q, hq, hyq⟩ := mem_iUnion₂.mp hu
    exact Or.inr ⟨q, hq.1.trans_eq he, hpr.trans hq.2.le, hyq⟩
  · refine ⟨x, fun p hp ↦ ?_⟩
    rcases hx p hp with hk | ⟨r, hr, hpr, hxr⟩
    · exact Or.inl hk
    have hl : t (p.1, r) < n :=
      (Nat.lt_succ_iff.mp hr).lt_of_ne fun he ↦ h ⟨_, he, hxr⟩
    exact Or.inr ⟨r, hl, hpr, hxr⟩

private theorem rewind (level : I → ℕ) (t : I × ℚ → ℕ)
    (same : ∀ p q, t p = t q ↔ level p.1 = level q.1 ∧ p.2 = q.2)
    (K O : I → Set X) (hd : ∀ i j, level i = level j → i ≠ j → Disjoint (O i) (O j))
    (B : I × ℚ → Set X) (hb : ∀ p, fits t K O p B (B p))
    (S : Set (I × ℚ)) (hf : S.Finite) (n : ℕ) (hn : ∀ p ∈ S, t (p.1, 0) < n)
    (x : X) (hx : ∀ p ∈ S, x ∈ B p) :
    ∃ y, ∀ p ∈ S, metAt t K B n y p := by
  have go (m : ℕ) (hm : n ≤ m) (h : ∃ y, ∀ p ∈ S, metAt t K B m y p) :
      ∃ y, ∀ p ∈ S, metAt t K B n y p := by
    induction m, hm using Nat.le_induction with
    | base => exact h
    | succ m hm ih =>
      obtain ⟨y, hy⟩ := h
      exact ih (back level t same K O hd B hb S m
        (fun p hp ↦ (hn p hp).trans_le hm) y hy)
  obtain ⟨m, hm⟩ := (hf.image t).bddAbove
  refine go (max n (m + 1)) (le_max_left _ _) ⟨x, fun p hp ↦ Or.inr ⟨p.2, ?_, le_rfl, ?_⟩⟩
  · exact (Nat.lt_succ_of_le (hm (mem_image_of_mem _ hp))).trans_le (le_max_right _ _)
  · exact subset_closure (hx p hp)

/-- Choose one demand beyond every early cut that still lies below some demand. -/
private theorem representative (t : I × ℚ → ℕ)
    (same : ∀ p q, t p = t q → p.2 = q.2)
    (s : Set (I × ℚ)) (hr : ∀ p ∈ s, ∃ q ∈ s, q.1 = p.1 ∧ p.2 < q.2)
    (n : ℕ) (i : I) (hi : i ∈ Prod.fst '' s) :
    ∃ r : ℚ, (i, r) ∈ s ∧
      ∀ q, t (i, q) < n → r ≤ q → ∀ z : ℚ, (i, z) ∈ s → z < q := by
  classical
  let A := {q : ℚ | t (i, q) < n ∧ ∃ z : ℚ, (i, z) ∈ s ∧ q ≤ z}
  have hf : A.Finite := (finite_old same i n).subset fun _ h ↦ h.1
  by_cases ha : A.Nonempty
  · obtain ⟨q, hq, hmax⟩ := hf.exists_maximal ha
    obtain ⟨z, hz, hqz⟩ := hq.2
    obtain ⟨⟨j, r⟩, h, hj, hzr⟩ := hr (i, z) hz
    change j = i at hj
    subst j
    refine ⟨r, h, fun u hu hru v hv ↦ ?_⟩
    have hqu := (hqz.trans_lt hzr).trans_le hru
    by_contra! huv
    exact hqu.not_ge (hmax ⟨hu, v, hv, huv⟩ hqu.le)
  · obtain ⟨⟨j, r⟩, h, he⟩ := hi
    change j = i at he
    subst j
    exact ⟨r, h, fun q hq _ z hz ↦ lt_of_not_ge fun hqz ↦ ha ⟨q, hq, z, hz, hqz⟩⟩

/-- Simultaneous rational interpolations in discrete layers, with an intersection
property for rounded centered families supported on finitely many indices. -/
public theorem interpolate {X I : Type} [TopologicalSpace X] [NormalSpace X]
    (level : I → ℕ) (K O : I → Set X)
    (hc : ∀ i, IsClosed (K i)) (ho : ∀ i, IsOpen (O i)) (hko : ∀ i, K i ⊆ O i)
    (hd : ∀ i j, level i = level j → i ≠ j → Disjoint (O i) (O j))
    (hl : ∀ n, LocallyFinite (fun i : {i // level i = n} ↦ O i.val)) :
    ∃ B : I × ℚ → Set X,
      (∀ p, IsOpen (B p) ∧ K p.1 ⊆ B p ∧ closure (B p) ⊆ O p.1) ∧
      (∀ i (q r : ℚ), q < r → closure (B (i, r)) ⊆ B (i, q)) ∧
      ∀ s : Set (I × ℚ), s.Nonempty → (Prod.fst '' s).Finite →
        (∀ p ∈ s, ∃ q ∈ s, q.1 = p.1 ∧ p.2 < q.2) →
        (∀ u : Set (I × ℚ), u.Finite → u ⊆ s → ∃ x, ∀ p ∈ u, x ∈ B p) →
        ∃ x, ∀ p ∈ s, x ∈ B p := by
  classical
  obtain ⟨e, he⟩ := Countable.exists_injective_nat (ℕ × ℚ)
  let t (p : I × ℚ) := e (level p.1, p.2)
  have same (p q) : t p = t q ↔ level p.1 = level q.1 ∧ p.2 = q.2 := by
    unfold t
    rw [he.eq_iff, Prod.mk.injEq]
  have eq : ∀ u v, t u = t v → u.2 = v.2 := fun u v h ↦ ((same u v).mp h).2
  obtain ⟨B, hb⟩ := all_cuts level t same K O hc ho hko hl
  refine ⟨B, fun p ↦ (hb p).1, fun i q r ↦ nested eq (hb (i, q)) (hb (i, r)), ?_⟩
  intro s _ hf hr hfin
  let J := Prod.fst '' s
  obtain ⟨m, hm⟩ := (hf.image (fun i ↦ t (i, 0))).bddAbove
  let n := m + 1
  choose r hs hu using fun i : J ↦ representative t eq s hr n i i.property
  let u : J → I × ℚ := fun i ↦ (i.val, r i)
  have : Finite J := hf.to_subtype
  have hsub : range u ⊆ s := by
    rintro _ ⟨i, rfl⟩
    exact hs i
  have hn : ∀ p ∈ range u, t (p.1, 0) < n := by
    rintro _ ⟨i, rfl⟩
    exact Nat.lt_succ_of_le (hm (mem_image_of_mem _ i.property))
  obtain ⟨x, hx⟩ := hfin _ (finite_range u) hsub
  obtain ⟨y, hy⟩ := rewind level t same K O hd B hb _ (finite_range u) n hn x hx
  refine ⟨y, ?_⟩
  rintro ⟨i, z⟩ hz
  let j : J := ⟨i, ⟨(i, z), hz, rfl⟩⟩
  rcases hy (u j) (mem_range_self j) with hk | ⟨q, hq, hle, hyq⟩
  · exact (hb _).1.2.1 hk
  · exact nested eq (hb (i, z)) (hb (i, q)) (hu j q hq hle z hz) hyq

end TopologyByExample.OpenProblems.Resolved.SorgenfreyCuts
