/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.PiBases
import TopologyByExample.Theorems.TriageBatch4Theorems
import Mathlib.Tactic.TypeStar

/-!
# Attaching finite chains of distinct odd sizes

At term `n` of a sequence in a space attach a chain of `2 * n + 1` points. The isolated
points of the extension are the tops of the chains. The points below a given top whose
least open neighbourhood is a chain are the points of its own chain, and possibly the
attachment point. Their number therefore determines `n`, and every self-homeomorphism
fixes all the chains.

The extension is rigid if the sequence is dense in a Hausdorff space, and also if the
sequence exhausts a countable `T₀` space.

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

open Set Topology TopologicalSpace Function

namespace TopologyByExample

universe u

namespace ChainExtension

/-- The original space together with a chain of `2 * n + 1` points for each term `d n`. -/
inductive Space {X : Type u} (d : ℕ → X) : Type u
  /-- A point of the original space. -/
  | base (x : X)
  /-- A point of the chain attached at `d n`. -/
  | node (n : ℕ) (i : Fin (2 * n + 1))

open Space

variable {X : Type u} {d : ℕ → X}

/-- Collapse the chain with index `n` to `d n`. -/
def retract : Space d → X
  | base x => x
  | node n _ => d n

theorem node_injective (n : ℕ) : Injective (node n : Fin (2 * n + 1) → Space d) := by
  intro _ _ h
  cases h
  rfl

variable [TopologicalSpace X]

/-- Open sets have an open trace on the original space, are upward closed on each chain, and
contain the whole chain at `d n` whenever they contain `d n`. -/
instance : TopologicalSpace (Space d) where
  IsOpen U := IsOpen (base ⁻¹' U) ∧
    (∀ n (i j : Fin (2 * n + 1)), i ≤ j → node n i ∈ U → node n j ∈ U) ∧
    (∀ n, base (d n) ∈ U → ∀ i, node n i ∈ U)
  isOpen_univ := ⟨isOpen_univ, fun _ _ _ _ _ ↦ trivial, fun _ _ _ ↦ trivial⟩
  isOpen_inter _ _ hs ht :=
    ⟨hs.1.inter ht.1, fun n i j hij h ↦ ⟨hs.2.1 n i j hij h.1, ht.2.1 n i j hij h.2⟩,
      fun n h i ↦ ⟨hs.2.2 n h.1 i, ht.2.2 n h.2 i⟩⟩
  isOpen_sUnion S hS := by
    refine ⟨?_, ?_, ?_⟩
    · rw [preimage_sUnion]
      exact isOpen_biUnion fun s hs ↦ (hS s hs).1
    · intro n i j hij h
      obtain ⟨s, hs, hi⟩ := mem_sUnion.mp h
      exact mem_sUnion.mpr ⟨s, hs, (hS s hs).2.1 n i j hij hi⟩
    · intro n h i
      obtain ⟨s, hs, hx⟩ := mem_sUnion.mp h
      exact mem_sUnion.mpr ⟨s, hs, (hS s hs).2.2 n hx i⟩

theorem continuous_base : Continuous (base : X → Space d) :=
  continuous_def.mpr fun _ h ↦ h.1

theorem continuous_retract : Continuous (retract : Space d → X) :=
  continuous_def.mpr fun _ h ↦ ⟨h, fun _ _ _ _ hi ↦ hi, fun _ hx _ ↦ hx⟩

/-- The original space is a closed subspace. -/
theorem isClosedEmbedding_base : IsClosedEmbedding (base : X → Space d) := by
  refine ⟨IsEmbedding.of_comp continuous_base continuous_retract IsEmbedding.id, ?_⟩
  apply isOpen_compl_iff.mp
  refine ⟨?_, ?_, ?_⟩
  · simp
  · intro n i j _ _
    simp
  · intro n h
    exact (h (mem_range_self (d n))).elim

/-- Each final segment of a chain is open. -/
theorem open_tail (n : ℕ) (i : Fin (2 * n + 1)) :
    IsOpen ((node n : Fin (2 * n + 1) → Space d) '' Ici i) := by
  refine ⟨?_, ?_, ?_⟩
  · convert (isOpen_empty : IsOpen (∅ : Set X)) using 1
    ext
    simp
  · rintro m j k hjk ⟨l, hl, he⟩
    cases he
    exact ⟨k, le_trans hl hjk, rfl⟩
  · intro m h
    simp at h

/-- The least neighbourhood of a chain point is the final segment starting there. -/
theorem specializes_node {p : Space d} {n : ℕ} {i : Fin (2 * n + 1)} :
    p ⤳ node n i ↔ p ∈ node n '' Ici i := by
  constructor
  · exact fun h ↦ specializes_iff_forall_open.mp h _ (open_tail n i)
      ⟨i, mem_Ici.mpr le_rfl, rfl⟩
  · rintro ⟨j, hj, rfl⟩
    exact specializes_iff_forall_open.mpr fun _ ho hi ↦ ho.2.1 n i j hj hi

/-- Every point specialises to its image under the collapse. -/
theorem specializes_retract (z : Space d) : z ⤳ base (retract z) := by
  cases z with
  | base _ => exact specializes_refl _
  | node n i => exact specializes_iff_forall_open.mpr fun _ ho hx ↦ ho.2.2 n hx i

/-- An open set containing the image of a point in the original space contains the point. -/
theorem mem_of_retract {U : Set (Space d)} (ho : IsOpen U) {z : Space d}
    (h : base (retract z) ∈ U) : z ∈ U :=
  (specializes_retract z).mem_open ho h

theorem isOpen_top (n : ℕ) : IsOpen ({node n ⊤} : Set (Space d)) := by
  simpa only [Ici_top, image_singleton] using open_tail (d := d) n ⊤

/-- Every nonempty open set contains the top of a chain if the sequence is dense. -/
theorem exists_top_mem (hd : DenseRange d) {U : Set (Space d)} (ho : IsOpen U)
    (hu : U.Nonempty) : ∃ n, node n ⊤ ∈ U := by
  obtain ⟨p, hp⟩ := hu
  cases p with
  | base x =>
    obtain ⟨n, hn⟩ := hd.exists_mem_open ho.1 ⟨x, hp⟩
    exact ⟨n, ho.2.2 n hn _⟩
  | node n i => exact ⟨n, ho.2.1 n i ⊤ le_top hp⟩

/-! ### Rigidity -/

/-- The points below `p` whose generalisations form a chain. -/
private def lane (p : Space d) : Set (Space d) :=
  {y | p ⤳ y ∧ ∀ a b, a ⤳ y → b ⤳ y → a ⤳ b ∨ b ⤳ a}

private theorem map_specializes (e : Space d ≃ₜ Space d) {p q : Space d} :
    e p ⤳ e q ↔ p ⤳ q := e.isInducing.specializes_iff

private theorem lane_map (e : Space d ≃ₜ Space d) (p : Space d) : lane (e p) = e '' lane p := by
  ext y
  obtain ⟨y, rfl⟩ := e.surjective y
  rw [e.injective.mem_set_image]
  refine and_congr (map_specializes e) ⟨fun h a b ha hb ↦ ?_, fun h a b ha hb ↦ ?_⟩
  · simpa only [map_specializes] using
      h (e a) (e b) ((map_specializes e).mpr ha) ((map_specializes e).mpr hb)
  · obtain ⟨a, rfl⟩ := e.surjective a
    obtain ⟨b, rfl⟩ := e.surjective b
    simpa only [map_specializes] using
      h a b ((map_specializes e).mp ha) ((map_specializes e).mp hb)

private theorem range_subset_lane (n : ℕ) :
    range (node n : Fin (2 * n + 1) → Space d) ⊆ lane (node n ⊤) := by
  rintro _ ⟨i, rfl⟩
  refine ⟨specializes_node.mpr ⟨⊤, mem_Ici.mpr le_top, rfl⟩, fun a b ha hb ↦ ?_⟩
  obtain ⟨j, -, rfl⟩ := specializes_node.mp ha
  obtain ⟨k, -, rfl⟩ := specializes_node.mp hb
  rcases le_total k j with h | h
  · exact .inl (specializes_node.mpr ⟨j, h, rfl⟩)
  · exact .inr (specializes_node.mpr ⟨k, h, rfl⟩)

private theorem not_comparable {n m : ℕ} (h : n ≠ m) (i : Fin (2 * n + 1))
    (j : Fin (2 * m + 1)) : ¬(node n i : Space d) ⤳ node m j := by
  intro hs
  obtain ⟨k, -, hk⟩ := specializes_node.mp hs
  cases hk
  exact h rfl

/-- Closure points of the terms of the sequence are again terms of the sequence. -/
private def Closed (d : ℕ → X) : Prop := ∀ n y, d n ⤳ y → y ∈ range d

private theorem lane_subset (hc : Closed d) (n : ℕ) :
    lane (node n ⊤ : Space d) ⊆ insert (base (d n)) (range (node n)) := by
  rintro (y | ⟨m, i⟩) ⟨hy, hl⟩
  · left
    have hs : d n ⤳ y := hy.map continuous_retract
    obtain ⟨m, rfl⟩ := hc n y hs
    by_cases h : n = m
    · rw [h]
    · have hm : (node m ⊤ : Space d) ⤳ base (d m) := specializes_retract (node m ⊤)
      rcases hl _ _ hy hm with h' | h'
      · exact (not_comparable h _ _ h').elim
      · exact (not_comparable (Ne.symm h) _ _ h').elim
  · right
    obtain ⟨j, -, hj⟩ := specializes_node.mp hy
    cases hj
    exact mem_range_self i

omit [TopologicalSpace X] in
private theorem ncard_range_node (n : ℕ) :
    (range (node n : Fin (2 * n + 1) → Space d)).ncard = 2 * n + 1 := by
  rw [← image_univ, ncard_image_of_injective _ (node_injective n), ncard_univ,
    Nat.card_eq_fintype_card, Fintype.card_fin]

private theorem lane_size (hc : Closed d) (n : ℕ) :
    2 * n + 1 ≤ (lane (node n ⊤ : Space d)).ncard ∧
      (lane (node n ⊤ : Space d)).ncard ≤ 2 * n + 2 := by
  have hf : (insert (base (d n)) (range (node n : Fin (2 * n + 1) → Space d))).Finite :=
    (finite_range _).insert _
  constructor
  · exact (ncard_range_node (d := d) n).symm.le.trans
      (ncard_le_ncard (range_subset_lane n) (hf.subset (lane_subset hc n)))
  · refine (ncard_le_ncard (lane_subset hc n) hf).trans ((ncard_insert_le _ _).trans ?_)
    rw [ncard_range_node]

private theorem top_of_isolated (hd : DenseRange d) {p : Space d} (h : IsOpen {p}) :
    ∃ n, p = node n ⊤ := by
  obtain ⟨n, hn⟩ := exists_top_mem hd h ⟨p, rfl⟩
  exact ⟨n, (mem_singleton_iff.mp hn).symm⟩

private theorem fixed_top (hd : DenseRange d) (hc : Closed d) (e : Space d ≃ₜ Space d) (n : ℕ) :
    e (node n ⊤) = node n ⊤ := by
  have ho : IsOpen ({e (node n ⊤)} : Set (Space d)) := by
    rw [← image_singleton, e.isOpen_image]
    exact isOpen_top n
  obtain ⟨m, hm⟩ := top_of_isolated hd ho
  have hs : (lane (e (node n ⊤))).ncard = (lane (node n ⊤ : Space d)).ncard := by
    rw [lane_map, ncard_image_of_injective _ e.injective]
  rw [hm] at hs
  have h₁ := lane_size hc n
  have h₂ := lane_size hc m
  have : m = n := by omega
  rw [hm, this]

private theorem generalisations_map (e : Space d ≃ₜ Space d) (p : Space d) :
    {q | q ⤳ e p} = e '' {q | q ⤳ p} := by
  ext q
  obtain ⟨q, rfl⟩ := e.surjective q
  rw [e.injective.mem_set_image]
  exact map_specializes e

private theorem generalisations_node (n : ℕ) (i : Fin (2 * n + 1)) :
    {q : Space d | q ⤳ node n i} = node n '' Ici i := Set.ext fun _ ↦ specializes_node

private theorem ncard_generalisations (n : ℕ) (i : Fin (2 * n + 1)) :
    {q : Space d | q ⤳ node n i}.ncard = 2 * n + 1 - i.val := by
  rw [generalisations_node, ncard_image_of_injective _ (node_injective n),
    ncard_eq_toFinset_card']
  simp

/-- A self-homeomorphism fixes every point of every chain. -/
private theorem fixed_node (hd : DenseRange d) (hc : Closed d) (e : Space d ≃ₜ Space d) (n : ℕ)
    (i : Fin (2 * n + 1)) : e (node n i) = node n i := by
  have hl : e (node n i) ∈ lane (node n ⊤ : Space d) := by
    rw [← fixed_top hd hc e n, lane_map]
    exact mem_image_of_mem e (range_subset_lane n (mem_range_self i))
  have hs : {q | q ⤳ e (node n i)}.ncard = 2 * n + 1 - i.val := by
    rw [generalisations_map, ncard_image_of_injective _ e.injective, ncard_generalisations]
  have hf : {q | q ⤳ e (node n i)}.Finite := by
    rw [generalisations_map, generalisations_node]
    exact ((toFinite (Ici i)).image _).image _
  rcases lane_subset hc n hl with h | ⟨j, hj⟩
  · rw [h] at hs hf
    have hsub : insert (base (d n)) (range (node n : Fin (2 * n + 1) → Space d)) ⊆
        {q | q ⤳ base (d n)} := by
      rintro _ (rfl | ⟨j, rfl⟩)
      · exact specializes_refl _
      · exact specializes_retract (node n j)
    have hle := ncard_le_ncard hsub hf
    rw [ncard_insert_of_notMem (by simp), ncard_range_node] at hle
    omega
  · rw [← hj, ncard_generalisations] at hs
    rw [← hj]
    exact congrArg (node n) (Fin.ext (by omega))

/-- A self-homeomorphism maps the original space to itself. -/
private theorem maps_base (hd : DenseRange d) (hc : Closed d) (e : Space d ≃ₜ Space d) (x : X) :
    ∃ y, e (base x) = base y := by
  cases h : e (base x) with
  | base y => exact ⟨y, rfl⟩
  | node n i => cases e.injective (h.trans (fixed_node hd hc e n i).symm)

private theorem specializes_image (hd : DenseRange d) (hc : Closed d) (e : Space d ≃ₜ Space d)
    {n : ℕ} {y : X} (h : e (base (d n)) = base y) : d n ⤳ y := by
  have hs := ((specializes_retract (d := d) (node n 0)).map e.continuous).map continuous_retract
  rwa [fixed_node hd hc, show base (retract (node n 0 : Space d)) = base (d n) from rfl, h] at hs

/-- The extension along a dense sequence in a Hausdorff space is rigid. -/
theorem rigid_of_t2 [T2Space X] (hd : DenseRange d) : RigidSpace (Space d) := by
  have hc : Closed d := fun n y h ↦ ⟨n, h.eq⟩
  refine ⟨fun e ↦ ?_⟩
  have heq : retract ∘ e ∘ (base : X → Space d) = id := by
    refine hd.equalizer (continuous_retract.comp (e.continuous.comp continuous_base))
      continuous_id (funext fun n ↦ ?_)
    obtain ⟨y, hy⟩ := maps_base hd hc e (d n)
    change retract (e (base (d n))) = d n
    rw [hy]
    exact (specializes_image hd hc e hy).eq.symm
  ext p
  cases p with
  | base x =>
    obtain ⟨y, hy⟩ := maps_base hd hc e x
    have hx : retract (e (base x)) = x := congrFun heq x
    rw [hy] at hx
    exact hy.trans (congrArg base hx)
  | node n i => exact fixed_node hd hc e n i

/-- The extension along an enumeration of a countable `T₀` space is rigid. -/
theorem rigid_of_surjective [T0Space X] (hd : Surjective d) : RigidSpace (Space d) := by
  have hr := hd.denseRange
  have hc : Closed d := fun _ y _ ↦ hd y
  refine ⟨fun e ↦ ?_⟩
  ext p
  cases p with
  | base x =>
    obtain ⟨y, hy⟩ := maps_base hr hc e x
    obtain ⟨n, rfl⟩ := hd x
    obtain ⟨m, rfl⟩ := hd y
    have h₂ : e.symm (base (d m)) = base (d n) := by rw [← hy, e.symm_apply_apply]
    exact hy.trans (congrArg base
      ((specializes_image hr hc e.symm h₂).antisymm (specializes_image hr hc e hy)).eq)
  | node n i => exact fixed_node hr hc e n i

end ChainExtension

/-! ### The operator -/

/-- A dense sequence which exhausts the space whenever the space is countable. -/
def ChainExtension.Exhausting {X : Type u} [TopologicalSpace X] (d : ℕ → X) : Prop :=
  DenseRange d ∧ (Countable X → Surjective d)

theorem ChainExtension.exists_exhausting (X : Type u) [TopologicalSpace X] [Nonempty X]
    [SeparableSpace X] : ∃ d : ℕ → X, Exhausting d := by
  by_cases h : Countable X
  · obtain ⟨d, hd⟩ := exists_surjective_nat X
    exact ⟨d, hd.denseRange, fun _ ↦ hd⟩
  · exact ⟨denseSeq X, denseRange_denseSeq X, fun h' ↦ (h h').elim⟩

open Classical in
/-- The carrier and topology of the chain extension. -/
def ChainExtension.bundled (X : Type u) [TopologicalSpace X] : Σ T : Type u, TopologicalSpace T :=
  if h : ∃ d : ℕ → X, Exhausting d then ⟨Space h.choose, inferInstance⟩ else ⟨X, inferInstance⟩

/-- Attach a chain of `2 * n + 1` points at term `n` of a dense sequence, exhausting `X` if `X` is
countable. A space with no dense sequence is left unchanged. -/
def ChainExtension (X : Type u) [TopologicalSpace X] : Type u := (ChainExtension.bundled X).1

instance (X : Type u) [TopologicalSpace X] : TopologicalSpace (ChainExtension X) :=
  (ChainExtension.bundled X).2

namespace ChainExtension

variable {X : Type u} [TopologicalSpace X]

/-- To prove a statement about the chain extension, prove it for each suitable sequence
and, if there is none, for the original space. -/
theorem induction {P : ∀ (T : Type u) [TopologicalSpace T], Prop}
    (h : ∀ d : ℕ → X, Exhausting d → P (Space d))
    (h' : (¬∃ d : ℕ → X, Exhausting d) → P X) : P (ChainExtension X) := by
  change @P (bundled X).1 (bundled X).2
  by_cases hd : ∃ d : ℕ → X, Exhausting d
  · rw [show bundled X = ⟨Space hd.choose, inferInstance⟩ from dite_eq_left hd]
    exact h _ hd.choose_spec
  · rw [show bundled X = ⟨X, inferInstance⟩ from dite_eq_right hd]
    exact h' hd

/-- An equivalence valid for every extension along a sequence holds for the chain extension. -/
theorem iff_of_sequences {P : ∀ (T : Type u) [TopologicalSpace T], Prop}
    (h : ∀ d : ℕ → X, P (Space d) ↔ P X) : P (ChainExtension X) ↔ P X :=
  induction (P := fun T _ ↦ P T ↔ P X) (fun d _ ↦ h d) fun _ ↦ Iff.rfl

/-- The chain extension of a separable Hausdorff space is rigid. -/
theorem rigid_of_separable [SeparableSpace X] [T2Space X] : RigidSpace (ChainExtension X) := by
  refine induction (fun d hd ↦ rigid_of_t2 hd.1) fun h ↦ ?_
  have : IsEmpty X := not_nonempty_iff.mp fun _ ↦ h (exists_exhausting X)
  exact ⟨fun e ↦ Homeomorph.ext isEmptyElim⟩

/-- The chain extension of a countable `T₀` space is rigid. -/
theorem rigid_of_countable [Countable X] [T0Space X] : RigidSpace (ChainExtension X) := by
  refine induction (fun d hd ↦ rigid_of_surjective (hd.2 ‹_›)) fun h ↦ ?_
  have : IsEmpty X := not_nonempty_iff.mp fun _ ↦ h (exists_exhausting X)
  exact ⟨fun e ↦ Homeomorph.ext isEmptyElim⟩

end ChainExtension

end TopologyByExample
