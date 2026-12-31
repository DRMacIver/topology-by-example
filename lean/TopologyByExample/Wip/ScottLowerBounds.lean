/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.CoherentLocalScottBaire
public import TopologyByExample.Theorems.IrreducibleBaire
import all TopologyByExample.Theorems.CoherentLocalScottBaire

/-!
# Incompatible lower bounds in a Scott dcpo

For a descending sequence, consider its lower bounds above a given point.
Two such bounds are incompatible if no lower bound dominates both.
The proof using infima asks for a greatest bound. Here we ask instead for
a finite bound on the size of pairwise incompatible families, allowed to
depend on the given point. This suffices for the Baire property on closed
subspaces of a core-compact Scott dcpo, hence for sobriety in the
first-countable case of Zhengmao He's Problem 4.6.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public section

open Set Topology Filter
open TopologyByExample.CoherentScott

namespace TopologyByExample.ScottLowerBounds

variable {X : Type*} [TopologicalSpace X] {A : Set X}

/-- The common lower bounds of the terms of a sequence. -/
@[expose] def bounds (a : ℕ → X) : Set X := {x | ∀ k, SpecLE x (a k)}

/-- In each principal upper set there is a finite bound on the size of a family
of pairwise incompatible lower bounds of any one decreasing sequence. -/
@[expose] def LocallyBoundedWidth (X : Type*) [TopologicalSpace X] : Prop :=
  ∀ x : X, ∃ n : ℕ, ∀ a : ℕ → X, (∀ k, SpecLE (a (k + 1)) (a k)) →
    ∀ p : ℕ → X, (∀ i ≤ n, SpecLE x (p i) ∧ p i ∈ bounds a) →
      ∃ i j : ℕ, i < j ∧ j ≤ n ∧ ∃ z ∈ bounds a, SpecLE (p i) z ∧ SpecLE (p j) z

/-- If bounded decreasing sequences have infima, width one works everywhere. -/
theorem of_infs (h : HasDescendingInfs X) : LocallyBoundedWidth X := by
  refine fun _ ↦ ⟨1, fun a ha p hp ↦ ?_⟩
  obtain ⟨d, hd, he⟩ := h a ha ⟨p 0, (hp 0 (Nat.zero_le _)).2⟩
  exact ⟨0, 1, Nat.zero_lt_one, le_rfl, d, hd,
    he _ (hp 0 (Nat.zero_le _)).2, he _ (hp 1 le_rfl).2⟩

variable [DSpace X]

/-- If there is no common point, at every depth there is a point of D whose
extensions in D miss a later open set. Otherwise continue indefinitely. -/
private theorem blocked (ha : IsClosed A) (U : ℕ → Set X) (hu : ∀ i, IsOpen (U i))
    (hm : Antitone U) (he : ¬ ∃ x ∈ A, ∀ i, x ∈ U i)
    (D : Set X) (hd : D ⊆ A) (hn : ∀ i, (D ∩ U i).Nonempty) (n : ℕ) :
    ∃ x ∈ D ∩ U n, ∃ j, ∀ y ∈ D ∩ U j, ¬ SpecLE x y := by
  by_contra! h
  let T := ↥(D ∩ U n)
  have step (i : ℕ) (x : T) : ∃ y : T, SpecLE x.val y.val ∧ y.val ∈ U i := by
    obtain ⟨y, ⟨hy, hy'⟩, hxy⟩ := h x.val x.property (max n i)
    exact ⟨⟨y, hy, hm (le_max_left _ _) hy'⟩, hxy, hm (le_max_right _ _) hy'⟩
  choose nextP hs hv using step
  obtain ⟨x, hx⟩ := hn n
  let d : ℕ → T := Nat.rec ⟨x, hx⟩ nextP
  let f (i : ℕ) := (d i).val
  have hle (i j : ℕ) (hij : i ≤ j) : SpecLE (f i) (f j) := by
    induction hij with
    | refl => exact specLE_refl _
    | step _ ih => exact ih.trans (hs _ _)
  have hdir : DirectedOn SpecLE (range f) :=
    directedOn_range.mpr fun i j ↦
      ⟨max i j, hle i _ (le_max_left _ _), hle j _ (le_max_right _ _)⟩
  obtain ⟨p, hp, hc⟩ := DSpace.exists_lub_and_mem_closure _ (range_nonempty f) hdir
  have hsub : range f ⊆ A := range_subset_iff.mpr fun i ↦ hd (d i).property.1
  exact he ⟨p, closure_minimal hsub ha hc, fun i ↦
    specLE_iff_forall_isOpen.mp (hp.1 _ (mem_range_self (i + 1))) _ (hu i) (hv i (d i))⟩

private theorem incompatible (ha : IsClosed A) (U : ℕ → Set X) (hu : ∀ i, IsOpen (U i))
    (hm : Antitone U) (he : ¬ ∃ x ∈ A, ∀ i, x ∈ U i)
    (D : Set X) (hd : D ⊆ A) (hn : ∀ i, (D ∩ U i).Nonempty) :
    ∃ p : ℕ → X, (∀ i, p i ∈ D ∩ U (i + 1)) ∧
      ∀ i j, i < j → ∀ z ∈ D, SpecLE (p i) z → ¬ SpecLE (p j) z := by
  choose y hy b hb using blocked ha U hu hm he D hd hn
  let k : ℕ → ℕ := Nat.rec 1 fun _ m ↦ max (m + 1) (b m)
  have inc : StrictMono k := strictMono_nat_of_lt_succ fun i ↦
    lt_of_lt_of_le (Nat.lt_succ_self _) (le_max_left _ _)
  have ge (i : ℕ) : i + 1 ≤ k i := by
    induction i with
    | zero => exact le_rfl
    | succ i ih => exact (Nat.succ_le_succ ih).trans (le_max_left _ _)
  refine ⟨fun i ↦ y (k i), fun i ↦ ⟨(hy _).1, hm (ge i) (hy _).2⟩, ?_⟩
  intro i j hij z hz hi hj
  have h : b (k i) ≤ k j := (show b (k i) ≤ k (i + 1) from le_max_right _ _).trans
    (inc.monotone hij)
  exact hb _ z ⟨hz, hm h (specLE_iff_forall_isOpen.mp hj _ (hu _) (hy _).2)⟩ hi

variable [CoreCompactSpace X] [ScottTopologySpace X]

omit [DSpace X] in
/-- Keep the whole lower-bound set of each decreasing column in the grid.
These sets increase even if none has a greatest element. -/
private theorem columns (hl : ∀ x ∈ A, ∀ y, SpecLE y x → y ∈ A)
    (U : ℕ → Set X) (hu : ∀ i, IsOpen (U i)) (hn : ∀ i, (A ∩ U i).Nonempty)
    (hw : ∀ i, WayBelowOpen (U (i + 1)) (U i)) :
    ∃ a : ℕ → ℕ → X, (∀ i k, a i k ∈ A ∩ U i) ∧
      (∀ i k, SpecLE (a i (k + 1)) (a i k)) ∧ Monotone (fun i ↦ bounds (a i)) ∧
      ∀ i, (bounds (a i) ∩ U i).Nonempty := by
  choose W hwu S hs₀ ho hsub hs using fun i ↦ widen (hu i) (hu (i + 1)) (hw i)
  let V (i k : ℕ) := A ∩ S i k
  have hv (i : ℕ) : (V i 0).Nonempty := by
    unfold V
    rw [hs₀ i]
    exact hn (i + 1)
  have hinc (i k : ℕ) : V i k ⊆ V i (k + 1) := fun _ h ↦ ⟨h.1, (hs i k).1 h.2⟩
  have hvsub (i k : ℕ) : V (i + 1) k ⊆ V i 0 := fun _ h ↦
    ⟨h.1, (hs₀ i).symm ▸ (hwu (i + 1)).1 (hsub _ k h.2)⟩
  obtain ⟨a, hmem, hgrid⟩ := exists_grid (V := V) specLE_refl
    (fun h h' ↦ h.trans h') hv hinc hvsub
    (fun i k ↦ finiteLowerCovers hl (ho i (k + 1)) (hs i k))
  refine ⟨a, fun i k ↦ ⟨(hmem i k).1, (hwu i).1 (hsub _ k (hmem i k).2)⟩,
    fun i k ↦ (hgrid i k).1, monotone_nat_of_le_succ ?_, ?_⟩
  · intro i x hx k
    exact (hx (k + 1)).trans (hgrid i k).2
  intro i
  obtain ⟨x, hx, hl'⟩ := exists_lower_bound (hu i) (hwu i) (a i)
    (fun k ↦ hsub i k (hmem i k).2)
  refine ⟨x, fun k ↦ ?_, hx⟩
  obtain ⟨j, hj, hxj⟩ := hl' k
  induction hj with
  | refl => exact hxj
  | step _ ih => exact ih (hxj.trans (hgrid i _).1)

/-- An empty intersection forces an infinite sequence above a single point.
Every finite prefix consists of incompatible lower bounds of one decreasing
sequence. This works inside any lower set that still meets all the opens. -/
theorem obstruction (ha : IsClosed A) (U : ℕ → Set X) (hu : ∀ i, IsOpen (U i))
    (hw : ∀ i, WayBelowOpen (U (i + 1)) (U i)) (he : ¬ ∃ x ∈ A, ∀ i, x ∈ U i)
    {B : Set X} (hb : B ⊆ A) (hl : ∀ x ∈ B, ∀ y, SpecLE y x → y ∈ B)
    (hn : ∀ i, (B ∩ U i).Nonempty) :
    ∃ x ∈ B ∩ U 0, ∃ p : ℕ → X, (∀ i, p i ∈ B ∩ U i ∧ SpecLE x (p i)) ∧
      ∀ n, ∃ a : ℕ → X, (∀ k, a k ∈ B ∩ U n) ∧ (∀ k, SpecLE (a (k + 1)) (a k)) ∧
        (∀ i ≤ n, p i ∈ bounds a) ∧
        ∀ i j, i < j → ∀ z ∈ bounds a, SpecLE (p i) z → ¬ SpecLE (p j) z := by
  obtain ⟨a, ha', hdec, hmono, hmeet⟩ := columns hl U hu hn hw
  let D := ⋃ i, bounds (a i)
  have hd : D ⊆ B := by
    intro y hy
    obtain ⟨i, hi⟩ := mem_iUnion.mp hy
    exact hl _ (ha' i 0).1 y (hi 0)
  have hd' (i : ℕ) : (D ∩ U i).Nonempty := by
    obtain ⟨y, hy, hU⟩ := hmeet i
    exact ⟨y, mem_iUnion.mpr ⟨i, hy⟩, hU⟩
  have hm : Antitone U := antitone_nat_of_succ_le fun i ↦ (hw i).1
  obtain ⟨q, hq, hbad⟩ := incompatible ha U hu hm he D (hd.trans hb) hd'
  obtain ⟨x, hx, hfreq⟩ := exists_lower_bound (hu 0) (hw 0) q
    (fun i ↦ hm (Nat.succ_le_succ (Nat.zero_le i)) (hq i).2)
  obtain ⟨f, hf, hxf⟩ := extraction_of_frequently_atTop
    (show ∃ᶠ i in atTop, SpecLE x (q i) from frequently_atTop.mpr hfreq)
  choose t ht using fun i ↦ mem_iUnion.mp (hq (f i)).1
  refine ⟨x, ⟨hl _ (hd (hq (f 0)).1) _ (hxf 0), hx⟩, q ∘ f, fun i ↦
    ⟨⟨hd (hq _).1, hm ((hf.id_le i).trans (Nat.le_succ _)) (hq _).2⟩, hxf i⟩, ?_⟩
  intro n
  let m := max n ((Finset.Iic n).sup t)
  refine ⟨a m, fun k ↦ ⟨(ha' m k).1, hm (le_max_left _ _) (ha' m k).2⟩, hdec m,
    fun i hi ↦ hmono (show t i ≤ m from ?_) (ht i), fun i j hij z hz ↦
    hbad _ _ (hf hij) z (mem_iUnion.mpr ⟨m, hz⟩)⟩
  exact le_trans (Finset.le_sup (f := t) (Finset.mem_Iic.mpr hi)) (le_max_right _ _)

/-- The local finite bound forces the nested intersection property. -/
theorem LocallyBoundedWidth.nonempty_inter (h : LocallyBoundedWidth X)
    (ha : IsClosed A) (U : ℕ → Set X) (hu : ∀ i, IsOpen (U i))
    (hn : ∀ i, (A ∩ U i).Nonempty) (hw : ∀ i, WayBelowOpen (U (i + 1)) (U i)) :
    ∃ x ∈ A, ∀ i, x ∈ U i := by
  by_contra he
  obtain ⟨x, -, p, hp, hf⟩ := obstruction ha U hu hw he Subset.rfl
    (fun _ hx _ hy ↦ closure_minimal (singleton_subset_iff.mpr hx) ha hy) hn
  obtain ⟨n, hlim⟩ := h x
  obtain ⟨a, -, ha', hl, hi⟩ := hf n
  obtain ⟨i, j, hij, -, z, hz, hx, hy⟩ := hlim a ha' p (fun i h ↦ ⟨(hp i).2, hl i h⟩)
  exact hi i j hij z hz hx hy

/-- Under the local finite bound every closed subspace is Baire. -/
theorem LocallyBoundedWidth.baireSpace_of_isClosed (h : LocallyBoundedWidth X)
    (ha : IsClosed A) : BaireSpace A where
  baire_property f ho hd := by
    rw [dense_iff_inter_open]
    intro O hO hne
    obtain ⟨W, hw, rfl⟩ := isOpen_induced_iff.mp hO
    choose U hu he using fun i ↦ isOpen_induced_iff.mp (ho i)
    have hd' (i : ℕ) (V : Set X) (hv : IsOpen V) (hn : (A ∩ V).Nonempty) :
        (A ∩ (V ∩ U i)).Nonempty := by
      obtain ⟨x, hx, hxv⟩ := hn
      obtain ⟨y, hy, hyf⟩ := dense_iff_inter_open.mp (hd i) _
        (hv.preimage continuous_subtypeVal) ⟨⟨x, hx⟩, hxv⟩
      exact ⟨y.val, y.property, hy, show y ∈ Subtype.val ⁻¹' U i from (he i).symm ▸ hyf⟩
    obtain ⟨x, hx⟩ := hne
    obtain ⟨S, hs, hos, hn, hway, hsub⟩ := exists_refinement U hu hd' W hw ⟨x.val, x.property, hx⟩
    obtain ⟨p, hp, hv⟩ := h.nonempty_inter ha S hos hn hway
    refine ⟨⟨p, hp⟩, hs ▸ hv 0, mem_iInter.mpr fun i ↦ ?_⟩
    rw [← he i]
    exact hsub i (hv (i + 1))

/-- A first-countable core-compact Scott dcpo is sober if within every
principal upper set the widths of lower-bound sets are uniformly finite. -/
theorem LocallyBoundedWidth.soberSpace [FirstCountableTopology X]
    (h : LocallyBoundedWidth X) : SoberSpace X :=
  soberSpace_iff_baireSpace_of_irreducible_closed.mpr fun _ _ ha ↦ h.baireSpace_of_isClosed ha

end TopologyByExample.ScottLowerBounds
