/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.OpenProblems.QagtPartQ3
public import Mathlib.Order.KrullDimension
public import Mathlib.Topology.Order.UpperLowerSetTopology

/-!
# Dimensions of Alexandroff `T₀`-spaces

An Alexandroff `T₀`-space is a partially ordered set whose open sets are the upper sets. Its small
inductive dimension is at most `k` if and only if every chain has at most `k + 1` elements, and the
dimension at a point `x` is governed by the chains in the boundary of `{y | x ≤ y}`. If there is a
least element, the covering dimension and the large inductive dimension are zero.

This file was written by Claude Opus 5.6 (Anthropic's AI model) working under the direction of
Deklan Webster.
-/

public section

open Set Topology TopologicalSpace
open scoped Cardinal

namespace TopologyByExample.OpenProblems.Resolved.AlexandroffDim

open OpenProblems.QagtPartQ3

section Basic

variable {X : Type} [TopologicalSpace X] [PartialOrder X] [Topology.IsUpperSet X]

theorem isAlexandroffSpace : IsAlexandroffSpace X := fun _ h ↦
  IsUpperSet.isOpen_iff_isUpperSet.2
    (isUpperSet_sInter fun U hU ↦ IsUpperSet.isOpen_iff_isUpperSet.1 (h U hU))

theorem t0Space : T0Space X := by
  refine ⟨fun x y h ↦ ?_⟩
  have h1 := h.specializes
  have h2 := h.symm.specializes
  rw [IsUpperSet.specializes_iff_le] at h1 h2
  exact h2.antisymm h1

theorem isOpen_Ici (x : X) : IsOpen (Ici x) :=
  IsUpperSet.isOpen_iff_isUpperSet.2 (IsUpperSet.Ici x)

theorem Ici_subset {x : X} {V : Set X} (hV : IsOpen V) (hx : x ∈ V) : Ici x ⊆ V := fun _ hy ↦
  IsUpperSet.isOpen_iff_isUpperSet.1 hV hy hx

theorem mem_frontier {x y : X} : y ∈ frontier (Ici x) ↔ ¬ x ≤ y ∧ ∃ z, x ≤ z ∧ y ≤ z := by
  rw [(isOpen_Ici x).frontier_eq, IsUpperSet.closure_eq_lowerClosure]
  constructor
  · rintro ⟨⟨z, hz, hyz⟩, hy⟩
    exact ⟨hy, z, hz, hyz⟩
  · rintro ⟨hy, z, hz, hyz⟩
    exact ⟨⟨z, hz, hyz⟩, hy⟩

instance (s : Set X) : Topology.IsUpperSet s where
  topology_eq_upperSetTopology := by
    ext U
    change IsOpen U ↔ IsUpperSet U
    constructor
    · rintro ⟨V, hV, rfl⟩ a b hab ha
      exact IsUpperSet.isOpen_iff_isUpperSet.1 hV hab ha
    · intro hU
      refine ⟨upperClosure (Subtype.val '' U),
        IsUpperSet.isOpen_iff_isUpperSet.2 (upperClosure _).upper, ?_⟩
      ext a
      constructor
      · rintro ⟨_, ⟨b, hb, rfl⟩, hab⟩
        exact hU (show b ≤ a from hab) hb
      · exact fun ha ↦ ⟨a, ⟨a, ha, rfl⟩, le_rfl⟩

theorem small_of_rank : ∀ (k : ℕ) (X : Type) [TopologicalSpace X] [PartialOrder X]
    [Topology.IsUpperSet X] (r : X → ℕ), (∀ x y, x < y → r x < r y) → (∀ x, r x ≤ k) →
    SmallInductiveDimLe k X
  | 0, X, _, _, _, r, hr, hk => by
    intro x U hU hx
    refine ⟨Ici x, isOpen_Ici x, self_mem_Ici, Ici_subset hU hx, eq_empty_of_forall_notMem ?_⟩
    intro y hy
    obtain ⟨h1, z, hz, hyz⟩ := mem_frontier.1 hy
    have key : ∀ {a b : X}, a ≤ b → a = b := fun {a b} hab ↦ by
      by_contra hne
      have := hr a b (lt_of_le_of_ne hab hne)
      have := hk b
      omega
    exact h1 ((key hz).trans (key hyz).symm).le
  | k + 1, X, _, _, _, r, hr, hk => by
    intro x U hU hx
    refine ⟨Ici x, isOpen_Ici x, self_mem_Ici, Ici_subset hU hx,
      small_of_rank k _ (fun y ↦ r y) (fun a b hab ↦ hr a b hab) fun y ↦ ?_⟩
    obtain ⟨h1, z, hz, hyz⟩ := mem_frontier.1 y.property
    have := hr y z (lt_of_le_of_ne hyz fun h ↦ h1 (h ▸ hz))
    have := hk z
    omega

theorem le_of_strictMono : ∀ (k : ℕ) (X : Type) [TopologicalSpace X] [PartialOrder X]
    [Topology.IsUpperSet X], SmallInductiveDimLe k X → ∀ (m : ℕ) (f : Fin (m + 1) → X),
    StrictMono f → m ≤ k
  | _, _, _, _, _, _, 0, _, _ => Nat.zero_le _
  | k, X, _, _, _, h, m + 1, f, hf => by
    let x := f (Fin.last (m + 1))
    have hfr : ∀ i : Fin (m + 1), f i.castSucc ∈ frontier (Ici x) := fun i ↦ by
      have hlt : f i.castSucc < x := hf (Fin.castSucc_lt_last i)
      exact mem_frontier.2 ⟨hlt.not_ge, x, le_rfl, hlt.le⟩
    cases k with
    | zero =>
      obtain ⟨V, hV, hxV, hVU, he⟩ := h x (Ici x) (isOpen_Ici x) self_mem_Ici
      obtain rfl := hVU.antisymm (Ici_subset hV hxV)
      exact (he ▸ hfr 0 : f _ ∈ (∅ : Set X)).elim
    | succ k =>
      obtain ⟨V, hV, hxV, hVU, he⟩ := h x (Ici x) (isOpen_Ici x) self_mem_Ici
      obtain rfl := hVU.antisymm (Ici_subset hV hxV)
      have := le_of_strictMono k _ he m (fun i ↦ ⟨f i.castSucc, hfr i⟩)
        fun i j hij ↦ hf (Fin.castSucc_lt_castSucc_iff.2 hij)
      omega

/-- The dimension at a point is at least the number of elements of any chain in the boundary of its
smallest neighbourhood. -/
theorem le_of_smallIndAtLe {n m : ℕ} {x : X} (h : SmallIndAtLe n X x) {f : Fin m → X}
    (hf : StrictMono f) (hfr : ∀ i, f i ∈ frontier (Ici x)) : m ≤ n := by
  obtain ⟨V, hV, hxV, hVU, he⟩ := h (Ici x) (isOpen_Ici x) self_mem_Ici
  obtain rfl := hVU.antisymm (Ici_subset hV hxV)
  cases m with
  | zero => exact Nat.zero_le _
  | succ m =>
    rcases he with ⟨-, he⟩ | ⟨hn, he⟩
    · exact (he ▸ hfr 0 : f 0 ∈ (∅ : Set X)).elim
    · have := le_of_strictMono _ _ he m (fun i ↦ ⟨f i, hfr i⟩) fun i j hij ↦ hf hij
      omega

omit [TopologicalSpace X] [Topology.IsUpperSet X] in
/-- A bound for the length of chains gives a height function. -/
theorem exists_height {k : ℕ} (h : ∀ (m : ℕ) (f : Fin (m + 1) → X), StrictMono f → m ≤ k) :
    ∃ r : X → ℕ, (∀ x y, x < y → r x < r y) ∧ (∀ x, r x ≤ k) ∧
      ∀ x, ∃ f : Fin (r x + 1) → X, StrictMono f ∧ f (Fin.last _) = x := by
  have h1 : ∀ x : X, Order.height x ≤ k := fun x ↦ Order.height_le fun p _ ↦ by
    exact_mod_cast h p.length p p.strictMono
  have h2 : ∀ x : X, Order.height x < ⊤ := fun x ↦ (h1 x).trans_lt (ENat.natCast_lt_top k)
  have h3 : ∀ x : X, ((Order.height x).toNat : ℕ∞) = Order.height x := fun x ↦
    ENat.natCast_toNat (h2 x).ne
  refine ⟨fun x ↦ (Order.height x).toNat, fun x y hxy ↦ ?_, fun x ↦ ?_, fun x ↦ ?_⟩
  · have := Order.height_strictMono hxy (h2 x)
    rw [← h3 x, ← h3 y] at this
    exact_mod_cast this
  · have := h1 x
    rw [← h3 x] at this
    exact_mod_cast this
  · obtain ⟨p, hp, hl⟩ := Order.exists_series_of_height_eq_coe x (h3 x).symm
    have key : ∀ n, p.length = n → ∃ f : Fin (n + 1) → X, StrictMono f ∧ f (Fin.last n) = x := by
      rintro _ rfl
      exact ⟨p, p.strictMono, hp⟩
    exact key _ hl

/-- Small inductive dimension at most `k` gives a height function with values at most `k`. -/
theorem exists_height_of_small {k : ℕ} (h : SmallInductiveDimLe k X) :
    ∃ r : X → ℕ, (∀ x y, x < y → r x < r y) ∧ (∀ x, r x ≤ k) ∧
      ∀ x, ∃ f : Fin (r x + 1) → X, StrictMono f ∧ f (Fin.last _) = x :=
  exists_height (le_of_strictMono k X h)

theorem topWeight_le {τ : Cardinal.{0}} (h : #X ≤ τ) : topWeight X ≤ τ := by
  have hb : IsTopologicalBasis (range fun x : X ↦ Ici x) :=
    isTopologicalBasis_of_isOpen_of_nhds (by rintro _ ⟨x, rfl⟩; exact isOpen_Ici x)
      fun x U hx hU ↦ ⟨_, ⟨x, rfl⟩, self_mem_Ici, Ici_subset hU hx⟩
  have hm : #(range fun x : X ↦ Ici x) ∈ {κ : Cardinal.{0} | ∃ B : Set (Set X),
      IsTopologicalBasis B ∧ #B = κ} := ⟨_, hb, rfl⟩
  exact (csInf_le' hm).trans (Cardinal.mk_range_le.trans h)

theorem mk_le_of_topWeight {τ : Cardinal.{0}} (h : topWeight X ≤ τ) : #X ≤ τ := by
  obtain ⟨B, hB, hc⟩ := csInf_mem (s := {κ : Cardinal.{0} | ∃ B : Set (Set X),
    IsTopologicalBasis B ∧ #B = κ}) ⟨_, _, isTopologicalBasis_opens, rfl⟩
  refine le_trans ?_ h
  change _ ≤ sInf _
  rw [← hc]
  have hmem : ∀ x : X, Ici x ∈ B := fun x ↦ by
    obtain ⟨V, hV, hxV, hVU⟩ := hB.exists_subset_of_mem_open self_mem_Ici (isOpen_Ici x)
    rwa [← hVU.antisymm (Ici_subset (hB.isOpen hV) hxV)]
  exact Cardinal.mk_le_of_injective (f := fun x : X ↦ (⟨Ici x, hmem x⟩ : B)) fun x y hxy ↦
    Ici_injective (congrArg Subtype.val hxy)

variable {Y : Type} [TopologicalSpace Y] [PartialOrder Y] [Topology.IsUpperSet Y]

theorem isEmbedding_iff {e : X → Y} : IsEmbedding e ↔ ∀ x y, e x ≤ e y ↔ x ≤ y := by
  constructor
  · intro h x y
    rw [← IsUpperSet.specializes_iff_le, ← IsUpperSet.specializes_iff_le,
      h.isInducing.specializes_iff]
  · intro h
    refine ⟨isInducing_iff_nhds.2 fun x ↦ ?_, fun x y hxy ↦
      ((h x y).1 hxy.le).antisymm ((h y x).1 hxy.ge)⟩
    rw [IsUpperSet.nhds_eq_principal_Ici, IsUpperSet.nhds_eq_principal_Ici,
      Filter.comap_principal]
    congr 1
    ext y
    exact (h x y).symm

theorem eq_univ_of_isOpen {b : X} (hb : ∀ x, b ≤ x) {U : Set X} (hU : IsOpen U) (h : b ∈ U) :
    U = univ :=
  eq_univ_of_forall fun x ↦ Ici_subset hU h (hb x)

theorem coveringDimLe {b : X} (hb : ∀ x, b ≤ x) (k : ℕ) : CoveringDimLe k X := by
  intro n U hU hc
  obtain ⟨i, hi⟩ := mem_iUnion.1 (hc.symm ▸ mem_univ b)
  refine ⟨1, fun _ ↦ univ, fun _ ↦ ⟨isOpen_univ, i, (eq_univ_of_isOpen hb (hU i) hi).ge⟩,
    iUnion_const _, fun x ↦ ?_⟩
  refine (ncard_le_ncard (subset_univ _)).trans ?_
  rw [ncard_univ, Nat.card_eq_fintype_card, Fintype.card_fin]
  exact Nat.le_add_left 1 k

theorem relRDimLe {b : X} (hb : ∀ x, b ≤ x) (k : ℕ) : RelRDimLe k (univ : Set X) := by
  intro n U hU hc
  obtain ⟨m, V, hV, hc', ho⟩ := coveringDimLe hb k n U hU (univ_subset_iff.1 hc)
  exact ⟨m, V, hV, hc'.ge, ho⟩

omit [PartialOrder X] [Topology.IsUpperSet X] in
theorem relRDimLe_empty (k : ℕ) : RelRDimLe k (∅ : Set X) := fun _ _ _ _ ↦
  ⟨0, fun _ ↦ ∅, fun j ↦ j.elim0, empty_subset _, fun x ↦ by simp⟩

end Basic

theorem large_of_isEmpty : ∀ (k : ℕ) (Y : Type) [TopologicalSpace Y] [IsEmpty Y],
    LargeInductiveDimLe k Y
  | 0, _, _, _ => fun _ _ _ _ _ ↦
    ⟨∅, isOpen_empty, fun y ↦ isEmptyElim y, empty_subset _, frontier_empty⟩
  | k + 1, _, _, _ => fun _ _ _ _ _ ↦
    ⟨∅, isOpen_empty, fun y ↦ isEmptyElim y, empty_subset _, large_of_isEmpty k _⟩

theorem largeInductiveDimLe {X : Type} [TopologicalSpace X] [PartialOrder X]
    [Topology.IsUpperSet X] {b : X} (hb : ∀ x, b ≤ x) (k : ℕ) : LargeInductiveDimLe k X := by
  have key : ∀ F U : Set X, IsClosed F → IsOpen U → F ⊆ U →
      ∃ V : Set X, IsOpen V ∧ F ⊆ V ∧ V ⊆ U ∧ frontier V = ∅ := by
    intro F U hF hU hFU
    rcases F.eq_empty_or_nonempty with rfl | ⟨x, hx⟩
    · exact ⟨∅, isOpen_empty, subset_rfl, empty_subset _, frontier_empty⟩
    · have hbF : b ∈ F := IsUpperSet.isClosed_iff_isLower.1 hF (hb x) hx
      exact ⟨univ, isOpen_univ, subset_univ _, (eq_univ_of_isOpen hb hU (hFU hbF)).ge,
        frontier_univ⟩
  cases k with
  | zero => exact key
  | succ k =>
    intro F U hF hU hFU
    obtain ⟨V, hV, h1, h2, h3⟩ := key F U hF hU hFU
    have : IsEmpty (frontier V) := isEmpty_coe_sort.2 h3
    exact ⟨V, hV, h1, h2, large_of_isEmpty k _⟩

/-- An Alexandroff `T₀`-space is a partially ordered set with the topology of upper sets. -/
theorem exists_order {X : Type} [TopologicalSpace X] (h : IsAlexandroffSpace X) (h0 : T0Space X) :
    ∃ _ : PartialOrder X, Topology.IsUpperSet X := by
  let o : PartialOrder X :=
    { le := fun x y ↦ y ⤳ x
      le_refl := fun _ ↦ specializes_rfl
      le_trans := fun _ _ _ h h' ↦ h'.trans h
      le_antisymm := fun _ _ h h' ↦ (h'.antisymm h).eq }
  refine ⟨o, ⟨?_⟩⟩
  ext U
  change IsOpen U ↔ IsUpperSet U
  refine ⟨fun hU x y hxy hx ↦ (show y ⤳ x from hxy).mem_open hU hx, fun hU ↦ ?_⟩
  have h1 : ∀ x ∈ U, ⋂₀ {V | IsOpen V ∧ x ∈ V} ⊆ U := fun x hx y hy ↦
    hU (show y ⤳ x from specializes_iff_forall_open.2 fun V hV hxV ↦ hy V ⟨hV, hxV⟩) hx
  have h2 : U = ⋃ x ∈ U, ⋂₀ {V | IsOpen V ∧ x ∈ V} :=
    Subset.antisymm (fun x hx ↦ mem_biUnion hx fun V hV ↦ hV.2) (iUnion₂_subset h1)
  rw [h2]
  exact isOpen_biUnion fun x _ ↦ h _ fun V hV ↦ hV.1

end TopologyByExample.OpenProblems.Resolved.AlexandroffDim
