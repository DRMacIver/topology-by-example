/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.CompactHausdorffProperties
public import Mathlib.Topology.Separation.GDelta
import Mathlib.Topology.Constructions

/-!
# A fan with prescribed levels

Adjoin one point to a countable sum of copies of X. Along each column
indexed by a member of D the points converge to the new point. If D is
discrete in X, a diagonal choice of one omission per column rules out a
base of cardinality at most that of D.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

@[expose] public section

open Set Filter Topology TopologicalSpace Cardinal

namespace TopologyByExample.LevelFan

variable {X : Type*}

/-- A tip and countably many copies of X. -/
inductive Space (D : Set X) where
  /-- The limit of all the designated columns. -/
  | tip
  /-- A point of level n. -/
  | level (n : ℕ) (x : X)

open Space

variable {D : Set X} [TopologicalSpace X]

instance : TopologicalSpace (Space D) where
  IsOpen U := (∀ n, IsOpen (level n ⁻¹' U)) ∧
    (tip ∈ U → ∀ x ∈ D, ∀ᶠ n in atTop, level n x ∈ U)
  isOpen_univ := ⟨fun _ ↦ isOpen_univ, fun _ _ _ ↦ .of_forall fun _ ↦ trivial⟩
  isOpen_inter _ _ h k := ⟨fun n ↦ (h.1 n).inter (k.1 n),
    fun ht x hx ↦ (h.2 ht.1 x hx).and (k.2 ht.2 x hx)⟩
  isOpen_sUnion S hS := by
    constructor
    · intro n
      rw [preimage_sUnion]
      exact isOpen_biUnion fun U hu ↦ (hS _ hu).1 n
    intro ht x hx
    obtain ⟨U, hu, ht⟩ := mem_sUnion.mp ht
    exact ((hS _ hu).2 ht x hx).mono fun _ h ↦ mem_sUnion.mpr ⟨U, hu, h⟩

/-- The inclusion of a level is continuous. -/
theorem continuous_level (n : ℕ) : Continuous (level (D := D) n) :=
  continuous_def.mpr fun _ h ↦ h.1 n

/-- The inclusion of a level is open. -/
theorem isOpenMap_level (n : ℕ) : IsOpenMap (level (D := D) n) := by
  intro U hU
  constructor
  · intro k
    by_cases h : n = k
    · subst k
      have hi : Function.Injective (level (D := D) n) := fun _ _ e ↦ (level.inj e).2
      rwa [hi.preimage_image]
    have he : level (D := D) k ⁻¹' (level n '' U) = ∅ := by
      refine eq_empty_iff_forall_notMem.mpr fun x hx ↦ ?_
      obtain ⟨y, _, e⟩ := hx
      exact h (level.inj e).1
    rw [he]
    exact isOpen_empty
  rintro ⟨_, _, h⟩
  cases h

private def tail (k : ℕ) : Set (Space D) :=
  {p | match p with
    | tip => True
    | level n _ => k < n}

private theorem tail_open (k : ℕ) : IsOpen (tail (D := D) k) := by
  constructor
  · intro n
    by_cases h : k < n <;> simp [tail, h]
  exact fun _ _ _ ↦ eventually_gt_atTop k

private def squares (V : Set (X × X)) : Set (Space D × Space D) :=
  ⋃ n, Prod.map (level n) (level n) '' V

omit [TopologicalSpace X] in
private theorem mem_squares {V : Set (X × X)} {n m : ℕ} {x y : X} :
    (level n x, level m y) ∈ squares (D := D) V ↔ n = m ∧ (x, y) ∈ V := by
  constructor
  · intro h
    obtain ⟨i, ⟨a, b⟩, hab, e⟩ := mem_iUnion.mp h
    simp only [Prod.map_apply, Prod.mk.injEq, level.injEq] at e
    rcases e with ⟨⟨rfl, rfl⟩, ⟨rfl, rfl⟩⟩
    exact ⟨rfl, hab⟩
  rintro ⟨rfl, h⟩
  exact mem_iUnion.mpr ⟨n, (x, y), h, rfl⟩

/-- A Gδ diagonal is preserved, regardless of the designated subset. -/
theorem isGδ_diagonal (D : Set X) (hd : IsGδ (diagonal X)) : IsGδ (diagonal (Space D)) := by
  obtain ⟨V, hv, e⟩ := hd.eq_iInter_nat
  let W (k i : ℕ) := (tail (D := D) k ×ˢ tail k) ∪ squares (V i)
  have he : diagonal (Space D) = ⋂ k, ⋂ i, W k i := by
    ext ⟨a, b⟩
    simp only [mem_diagonal_iff, mem_iInter]
    constructor
    · rintro rfl k i
      cases a with
      | tip => exact Or.inl ⟨trivial, trivial⟩
      | level n x =>
        have h : (x, x) ∈ diagonal X := rfl
        rw [e] at h
        exact Or.inr (mem_squares.mpr ⟨rfl, mem_iInter.mp h i⟩)
    intro h
    cases a <;> cases b
    · rfl
    · rename_i n x
      obtain ⟨_, ⟨a, b⟩, _, h⟩ := mem_iUnion.mp
        ((h n 0).resolve_left fun h ↦ lt_irrefl n h.2)
      cases h
    · rename_i n x
      obtain ⟨_, ⟨a, b⟩, _, h⟩ := mem_iUnion.mp
        ((h n 0).resolve_left fun h ↦ lt_irrefl n h.1)
      cases h
    rename_i n x m y
    have hs (i : ℕ) := mem_squares.mp ((h n i).resolve_left fun h ↦ lt_irrefl n h.1)
    have hxy : (x, y) ∈ diagonal X := by
      rw [e]
      exact mem_iInter.mpr fun i ↦ (hs i).2
    exact congrArg₂ level (hs 0).1 (show x = y from hxy)
  rw [he]
  refine IsGδ.iInter fun k ↦ IsGδ.iInter_of_isOpen fun i ↦
    ((tail_open k).prod (tail_open k)).union ?_
  exact isOpen_iUnion fun n ↦ ((isOpenMap_level n).prodMap (isOpenMap_level n)) _ (hv i)

/-- Any base has cardinality strictly larger than that of the discrete set. -/
theorem card_lt_basis (hd : IsDiscrete D) {B : Set (Set (Space D))}
    (hb : IsTopologicalBasis B) : #D < #B := by
  classical
  by_contra! h
  let A := {U ∈ B | tip ∈ U}
  have hA : A ⊆ B := fun _ hu ↦ hu.1
  obtain ⟨d⟩ := (Cardinal.le_def A D).mp ((mk_le_mk_of_subset hA).trans h)
  have pick (a : A) : ∃ n, level n (d a).val ∈ a.val :=
    ((hb.isOpen a.property.1).2 a.property.2 _ (d a).property).exists
  choose m hm using pick
  let E (n : ℕ) := D \ {x | ∃ a, m a = n ∧ (d a).val = x}
  choose U hu he using fun n ↦ isDiscrete_iff_forall_subset_exists_isOpen.mp hd
    (E n) sdiff_subset
  let W : Set (Space D) := {p | match p with
    | tip => True
    | level n x => x ∈ U n}
  have hw : IsOpen W := by
    refine ⟨hu, fun _ x hx ↦ ?_⟩
    suffices ∀ᶠ n in atTop, x ∈ E n from this.mono fun n hn ↦
      (show x ∈ U n ∩ D from (he n).symm ▸ hn).1
    by_cases hex : ∃ a, (d a).val = x
    · obtain ⟨a, ha⟩ := hex
      filter_upwards [eventually_gt_atTop (m a)] with n hn
      refine ⟨hx, ?_⟩
      rintro ⟨b, rfl, hb⟩
      exact hn.ne (congrArg m (d.injective (Subtype.ext (ha.trans hb.symm))))
    exact .of_forall fun _ ↦ ⟨hx, fun ⟨a, _, ha⟩ ↦ hex ⟨a, ha⟩⟩
  obtain ⟨V, hv, ht, hsub⟩ := hb.exists_subset_of_mem_open (show tip ∈ W from trivial) hw
  let a : A := ⟨V, hv, ht⟩
  have ha : (d a).val ∈ U (m a) ∩ D := ⟨hsub (hm a), (d a).property⟩
  rw [he] at ha
  exact ha.2 ⟨a, rfl, rfl⟩

/-- A discrete set of size continuum precludes weight at most continuum. -/
theorem not_weightAtMostContinuum (hd : IsDiscrete D) (hc : 𝔠 ≤ #D) :
    ¬WeightAtMostContinuum (Space D) := by
  rintro ⟨B, hb, h⟩
  exact (card_lt_basis hd hb).not_ge (h.trans hc)

end TopologyByExample.LevelFan
