/-
Copyright (c) 2026 Lucas Wiman. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Lucas Wiman
-/
module

public import TopologyByExample.OpenProblems.Solutions.FreeBoolean.Linear
public import Mathlib.Order.PiLex

/-!
# Retractions of free Boolean groups onto spaces with a coarser Cantor tree

Let `X` be a space with an injective map `a : X → ℕ → Bool` (a "coarser Cantor tree"): the
*cell* `cell a n x` is the set of points whose first `n` digits agree with those of `x`. Points
are ordered lexicographically by their digits. For a finite set `S ⊆ X` let `oddPart a S` be the
set of `x ∈ S` all of whose cells meet `S` in an odd number of points. It is nonempty exactly when
`S` has odd size, and the retraction `treeRetraction a x₀ : FreeBoolean X → X` sends `g` to the
lexicographically least point of `oddPart a (support g)` (and to `x₀` if there is none). It
fixes every generator `ι x`.

A set `F` is *tree-closed* if every point outside `F` has a cell disjoint from `F`. For such `F`,
`gammaSetoid a F` is the partition of `X` into `F` and the maximal cells disjoint from `F`. The
main theorem `continuous_treeRetraction` says: if the cells are open, the tree-closed sets in a
family `𝓑` form a neighbourhood base of `X`, and every subgroup `H(γ_F)`, `F ∈ 𝓑`, and the
subgroup of even elements are neighbourhoods of `1` in a group topology on `FreeBoolean X`, then
`treeRetraction a x₀` is continuous for that topology.

The key step: let `x` be the retraction of an odd `g`, let `W` be a cell of `x` meeting the
support of `g` only in `x`, and let `x ∈ F ⊆ W` be tree-closed. Multiplying `g` by an element of
`H(γ_F)` does not change the parity of the support on any union of classes of `γ_F`. This keeps
the cells of `x` odd, prevents odd points from appearing to the left of `W`, and forbids odd points
in `W ∖ F`; so the new retraction lies in `F`.

* `continuous_treeRetraction_linTopology`: if `a` has open cells and `X` has a base of open
  tree-closed sets, then `X` is a retract of the free Boolean group with the linear topology.

This follows the retraction of Gartside, Reznichenko and Sipacheva (Mal'tsev and retral spaces,
Topology Appl. 80 (1997), Theorem 7, version 2), specialised to binary trees, with a direct proof
of continuity.

This file was written by Claude (Anthropic's AI model) working under the direction of
Lucas Wiman (lucaswiman).
-/

@[expose] public section

open Set Filter Topology TopologyByExample.FreeBoolean
noncomputable section

namespace TopologyByExample.Dimension

universe u

variable {X : Type u} (a : X → ℕ → Bool)

/-! ### Cells -/

/-- The cell of level `n` of `x`: the points whose first `n` digits agree with those of `x`. -/
def cell (n : ℕ) (x : X) : Set X := {y | ∀ i < n, a y i = a x i}

instance (n : ℕ) (x : X) : DecidablePred (· ∈ cell a n x) := fun y =>
  inferInstanceAs (Decidable (∀ i < n, a y i = a x i))

variable {a}

theorem mem_cell_self (n : ℕ) (x : X) : x ∈ cell a n x := fun _ _ => rfl

theorem cell_zero (x : X) : cell a 0 x = univ :=
  eq_univ_of_forall fun _ i hi => absurd hi (Nat.not_lt_zero i)

theorem cell_mono {m n : ℕ} (h : m ≤ n) (x : X) : cell a n x ⊆ cell a m x :=
  fun _ hy i hi => hy i (lt_of_lt_of_le hi h)

theorem cell_eq_of_mem {n : ℕ} {x y : X} (hy : y ∈ cell a n x) : cell a n y = cell a n x := by
  ext z
  exact ⟨fun hz i hi => (hz i hi).trans (hy i hi), fun hz i hi => (hz i hi).trans (hy i hi).symm⟩

theorem mem_cell_comm {n : ℕ} {x y : X} : y ∈ cell a n x ↔ x ∈ cell a n y :=
  ⟨fun h i hi => (h i hi).symm, fun h i hi => (h i hi).symm⟩

theorem cell_succ (n : ℕ) (x : X) : cell a (n + 1) x = cell a n x ∩ {y | a y n = a x n} := by
  ext y
  simp only [cell, mem_inter_iff, mem_ofPred_eq]
  constructor
  · intro h
    exact ⟨fun i hi => h i (Nat.lt_succ_of_lt hi), h n (Nat.lt_succ_self n)⟩
  · rintro ⟨h, hn⟩ i hi
    rcases Nat.lt_succ_iff_lt_or_eq.1 hi with hi | rfl
    · exact h i hi
    · exact hn

/-- Two cells of the same level are equal or disjoint. -/
theorem cell_eq_or_disjoint (n : ℕ) (x y : X) :
    cell a n x = cell a n y ∨ Disjoint (cell a n x) (cell a n y) := by
  by_cases h : y ∈ cell a n x
  · exact Or.inl (cell_eq_of_mem h).symm
  · refine Or.inr (Set.disjoint_left.2 fun z hzx hzy => h ?_)
    rw [← cell_eq_of_mem hzx]
    exact mem_cell_comm.1 hzy

/-- Distinct points of a finite set are separated at some common level. -/
theorem exists_sep_level (ha : Function.Injective a) (S : Finset X) :
    ∃ N, ∀ p ∈ S, ∀ q ∈ S, q ∈ cell a N p → q = p := by
  have hdiff : ∀ p q : X, p ≠ q → ∃ i, a q i ≠ a p i := by
    intro p q hpq
    by_contra h
    push Not at h
    exact hpq (ha (funext h).symm)
  choose! idx hidx using hdiff
  refine ⟨(S ×ˢ S).sup (fun pq => idx pq.fst pq.snd) + 1, fun p hp q hq hqp => ?_⟩
  by_contra hne
  have hle : idx p q ≤ (S ×ˢ S).sup (fun pq => idx pq.fst pq.snd) :=
    Finset.le_sup (f := fun pq => idx pq.fst pq.snd) (Finset.mk_mem_product hp hq)
  exact hidx p q (Ne.symm hne) (hqp _ (Nat.lt_succ_of_le hle))

/-! ### The odd part of a finite set -/

variable (a) in
open Classical in
/-- The points of `S` all of whose cells meet `S` in an odd number of points. -/
def oddPart (S : Finset X) : Finset X :=
  S.filter fun x => ∀ n, Odd (S.filter (· ∈ cell a n x)).card

theorem mem_oddPart {S : Finset X} {x : X} :
    x ∈ oddPart a S ↔ x ∈ S ∧ ∀ n, Odd (S.filter (· ∈ cell a n x)).card := by
  classical
  simp only [oddPart, Finset.mem_filter]

theorem filter_cell_eq {S : Finset X} {n : ℕ} {x y : X} (hy : y ∈ cell a n x) :
    S.filter (· ∈ cell a n y) = S.filter (· ∈ cell a n x) :=
  Finset.filter_congr fun q _ => by rw [cell_eq_of_mem hy]

/-- If the cells of `z` up to level `k` all meet `S` oddly, some point of the odd part of `S`
lies in the cell of level `k` of `z`. -/
theorem exists_mem_oddPart (ha : Function.Injective a) (S : Finset X) {k : ℕ} {z : X}
    (hodd : ∀ j ≤ k, Odd (S.filter (· ∈ cell a j z)).card) :
    ∃ y ∈ oddPart a S, y ∈ cell a k z := by
  obtain ⟨N, hN⟩ := exists_sep_level ha S
  -- the case of a level at least `N`
  have base : ∀ k z, N ≤ k → (∀ j ≤ k, Odd (S.filter (· ∈ cell a j z)).card) →
      ∃ y ∈ oddPart a S, y ∈ cell a k z := by
    intro k z hk hodd
    obtain ⟨y, hy⟩ := Finset.card_pos.1 (hodd k le_rfl).pos
    rw [Finset.mem_filter] at hy
    refine ⟨y, mem_oddPart.2 ⟨hy.1, fun n => ?_⟩, hy.2⟩
    rcases le_or_gt n k with hnk | hnk
    · rw [filter_cell_eq (cell_mono hnk z hy.2)]
      exact hodd n hnk
    · have : S.filter (· ∈ cell a n y) = {y} := by
        ext q
        simp only [Finset.mem_filter, Finset.mem_singleton]
        constructor
        · rintro ⟨hq, hqy⟩
          exact hN y hy.1 q hq (cell_mono (hk.trans hnk.le) y hqy)
        · rintro rfl
          exact ⟨hy.1, mem_cell_self n q⟩
      rw [this, Finset.card_singleton]
      exact odd_one
  suffices h : ∀ d k z, N ≤ k + d → (∀ j ≤ k, Odd (S.filter (· ∈ cell a j z)).card) →
      ∃ y ∈ oddPart a S, y ∈ cell a k z from h N k z (Nat.le_add_left N k) hodd
  intro d
  induction d with
  | zero => exact fun k z hk => base k z hk
  | succ d ih =>
    intro k z hk hodd
    by_cases hNk : N ≤ k
    · exact base k z hNk hodd
    -- split the cell of level `k` according to the digit `k`
    have hsplit := Finset.card_filter_add_card_filter_not
      (s := S.filter (· ∈ cell a k z)) (fun q => a q k = true)
    have hodd' : Odd ((S.filter (· ∈ cell a k z)).filter (fun q => a q k = true)).card ∨
        Odd ((S.filter (· ∈ cell a k z)).filter (fun q => ¬ a q k = true)).card := by
      have h := hodd k le_rfl
      rw [← hsplit, Nat.odd_add] at h
      by_cases h1 : Odd ((S.filter (· ∈ cell a k z)).filter (fun q => a q k = true)).card
      · exact Or.inl h1
      · exact Or.inr (Nat.not_even_iff_odd.1 fun he => h1 (h.2 he))
    -- the odd half, as a cell of level `k + 1`
    have key : ∀ b : Bool,
        Odd ((S.filter (· ∈ cell a k z)).filter (fun q => a q k = b)).card →
        ∃ y ∈ oddPart a S, y ∈ cell a k z := by
      intro b hb
      obtain ⟨w, hw⟩ := Finset.card_pos.1 hb.pos
      simp only [Finset.mem_filter] at hw
      obtain ⟨⟨hwS, hwz⟩, hwb⟩ := hw
      have hfil : S.filter (· ∈ cell a (k + 1) w) =
          (S.filter (· ∈ cell a k z)).filter (fun q => a q k = b) := by
        ext q
        simp only [Finset.mem_filter, cell_succ, mem_inter_iff, mem_ofPred_eq,
          cell_eq_of_mem hwz, hwb]
        tauto
      obtain ⟨y, hy, hyw⟩ := ih (k + 1) w (by omega) (fun j hj => by
        rcases Nat.lt_succ_iff_lt_or_eq.1 (Nat.lt_succ_of_le hj) with hj' | rfl
        · rw [filter_cell_eq (cell_mono (Nat.le_of_lt_succ hj') z hwz)]
          exact hodd j (Nat.le_of_lt_succ hj')
        · rw [hfil]
          exact hb)
      exact ⟨y, hy, by
        have := cell_mono (Nat.le_succ k) w hyw
        rwa [cell_eq_of_mem hwz] at this⟩
    rcases hodd' with h | h
    · exact key true h
    · exact key false (by simpa using h)

theorem oddPart_nonempty_iff (ha : Function.Injective a) (S : Finset X) :
    (oddPart a S).Nonempty ↔ Odd S.card := by
  constructor
  · rintro ⟨x, hx⟩
    have := (mem_oddPart.1 hx).2 0
    simpa [cell_zero] using this
  · intro h
    obtain ⟨w, -⟩ := Finset.card_pos.1 h.pos
    obtain ⟨y, hy, -⟩ := exists_mem_oddPart (k := 0) (z := w) ha S
      (fun j hj => by
        rw [Nat.le_zero.1 hj]
        simpa [cell_zero] using h)
    exact ⟨y, hy⟩

/-! ### The retraction -/

variable (a) in
/-- The lexicographically least point of a nonempty odd part. -/
def treeMin (S : Finset X) (h : (oddPart a S).Nonempty) : X :=
  Classical.choose (Finset.exists_min_image (oddPart a S) (fun x => toLex (a x)) h)

theorem treeMin_mem (S : Finset X) (h : (oddPart a S).Nonempty) : treeMin a S h ∈ oddPart a S :=
  (Classical.choose_spec (Finset.exists_min_image (oddPart a S) (fun x => toLex (a x)) h)).1

theorem treeMin_le (S : Finset X) (h : (oddPart a S).Nonempty) {y : X} (hy : y ∈ oddPart a S) :
    toLex (a (treeMin a S h)) ≤ toLex (a y) :=
  (Classical.choose_spec (Finset.exists_min_image (oddPart a S) (fun x => toLex (a x)) h)).2 y hy

variable (a) in
/-- The retraction of `FreeBoolean X` onto `X`: the least point of the odd part of the support,
or `x₀` if the support has even size. -/
def treeRetraction (x₀ : X) (g : FreeBoolean X) : X :=
  if h : (oddPart a (support g)).Nonempty then treeMin a _ h else x₀

theorem treeRetraction_ι (x₀ x : X) : treeRetraction a x₀ (ι x) = x := by
  have hx : x ∈ oddPart a (support (ι x)) := by
    rw [support_ι, mem_oddPart]
    refine ⟨Finset.mem_singleton_self x, fun n => ?_⟩
    have : ({x} : Finset X).filter (· ∈ cell a n x) = {x} :=
      Finset.filter_true_of_mem fun q hq => by
        rw [Finset.mem_singleton.1 hq]; exact mem_cell_self n x
    rw [this, Finset.card_singleton]
    exact odd_one
  have hne : (oddPart a (support (ι x))).Nonempty := ⟨x, hx⟩
  rw [treeRetraction, dite_eq_left hne]
  have := (mem_oddPart.1 (treeMin_mem _ hne)).1
  generalize treeMin a _ hne = y at this ⊢
  rw [support_ι] at this
  exact Finset.mem_singleton.1 this

/-- The retraction maps every element into its support, or to `x₀`. -/
theorem treeRetraction_mem_support (x₀ : X) (g : FreeBoolean X) :
    treeRetraction a x₀ g ∈ support g ∨ treeRetraction a x₀ g = x₀ := by
  unfold treeRetraction
  split_ifs with h
  · exact Or.inl (mem_oddPart.1 (treeMin_mem _ h)).1
  · exact Or.inr rfl

/-! ### Parities on subsets -/

open Classical in
/-- The parity of the number of points of the support of `g` in `V`. -/
def parOn (V : Set X) (g : FreeBoolean X) : ZMod 2 := ((support g).filter (· ∈ V)).card

open Classical in
theorem parOn_eq_toFinsupp (V : Set X) (g : FreeBoolean X) :
    parOn V g = toFinsupp (FreeBoolean.map (fun x => decide (x ∈ V)) g) true := by
  classical
  rw [toFinsupp_map_apply, parOn]
  congr 2

theorem parOn_mul (V : Set X) (g h : FreeBoolean X) :
    parOn V (g * h) = parOn V g + parOn V h := by
  classical
  simp only [parOn_eq_toFinsupp, map_mul, toFinsupp_mul, Finsupp.coe_add, Pi.add_apply]

theorem odd_iff_parOn_ne_zero (V : Set X) [DecidablePred (· ∈ V)] (g : FreeBoolean X) :
    Odd ((support g).filter (· ∈ V)).card ↔ parOn V g ≠ 0 := by
  rw [parOn, Ne, ZMod.natCast_eq_zero_iff_even, Nat.not_even_iff_odd]
  convert Iff.rfl using 4

/-- On a union of classes of `s`, the elements of `H(s)` have even support. -/
theorem parOn_eq_zero_of_mem_partitionSubgroup {s : Setoid X} {V : Set X}
    (hV : ∀ y z, s z y → (z ∈ V ↔ y ∈ V)) {p : FreeBoolean X}
    (hp : p ∈ partitionSubgroup s) : parOn V p = 0 := by
  classical
  let f' : Quotient s → Bool :=
    Quotient.lift (fun x => decide (x ∈ V)) fun z y h => by
      simp only [decide_eq_decide]; exact hV y z h
  have hcomp : FreeBoolean.map (fun x => decide (x ∈ V)) =
      (FreeBoolean.map f').comp (FreeBoolean.map (Quotient.mk s)) :=
    map_comp (Quotient.mk s) f'
  rw [parOn_eq_toFinsupp, hcomp, MonoidHom.comp_apply]
  rw [partitionSubgroup, MonoidHom.mem_ker] at hp
  rw [hp, map_one, toFinsupp_one, Finsupp.coe_zero, Pi.zero_apply]

/-! ### The partition `γ_F` -/

/-- `F` is closed for the tree: every point outside `F` has a cell disjoint from `F`. -/
def TreeClosed (a : X → ℕ → Bool) (F : Set X) : Prop :=
  ∀ y ∉ F, ∃ n, ∀ z ∈ cell a n y, z ∉ F

variable {F : Set X}

open Classical in
/-- The level of the maximal cell of `y ∉ F` disjoint from `F` (`0` on `F`). -/
def gammaLevel (hF : TreeClosed a F) (y : X) : ℕ :=
  if h : y ∈ F then 0 else Nat.find (hF y h)

theorem gammaLevel_spec (hF : TreeClosed a F) {y : X} (hy : y ∉ F) :
    ∀ z ∈ cell a (gammaLevel hF y) y, z ∉ F := by
  classical
  rw [gammaLevel, dite_eq_right hy]
  exact Nat.find_spec (hF y hy)

theorem gammaLevel_min (hF : TreeClosed a F) {y : X} (hy : y ∉ F) {n : ℕ}
    (hn : n < gammaLevel hF y) : ∃ z ∈ cell a n y, z ∈ F := by
  classical
  rw [gammaLevel, dite_eq_right hy] at hn
  have := Nat.find_min (hF y hy) hn
  push Not at this
  exact this

/-- The level is determined by the cell: points of the maximal cell have the same level. -/
theorem gammaLevel_eq (hF : TreeClosed a F) {y z : X} (hy : y ∉ F)
    (hz : z ∈ cell a (gammaLevel hF y) y) : gammaLevel hF z = gammaLevel hF y := by
  classical
  have hzF : z ∉ F := gammaLevel_spec hF hy z hz
  have hcell : ∀ n ≤ gammaLevel hF y, cell a n z = cell a n y := fun n hn =>
    cell_eq_of_mem (cell_mono hn y hz)
  apply le_antisymm
  · rw [gammaLevel, dite_eq_right hzF]
    refine Nat.find_min' (hF z hzF) fun w hw => ?_
    rw [hcell _ le_rfl] at hw
    exact gammaLevel_spec hF hy w hw
  · by_contra hlt
    push Not at hlt
    obtain ⟨w, hw, hwF⟩ := gammaLevel_min hF hy hlt
    rw [← hcell _ hlt.le] at hw
    exact gammaLevel_spec hF hzF w hw hwF

open Classical in
/-- The key of a point for `γ_F`: `none` on `F`, else its maximal cell disjoint from `F`. -/
def gammaKey (hF : TreeClosed a F) (y : X) : Option (ℕ × (ℕ → Bool)) :=
  if y ∈ F then none
  else some (gammaLevel hF y, fun i => if i < gammaLevel hF y then a y i else false)

variable (a) in
/-- The partition `γ_F` of `X` into `F` and the maximal cells disjoint from `F`. -/
def gammaSetoid (hF : TreeClosed a F) : Setoid X := Setoid.ker (gammaKey hF)

theorem gammaSetoid_rel_iff (hF : TreeClosed a F) {y z : X} :
    gammaSetoid a hF z y ↔ (y ∈ F ∧ z ∈ F) ∨ (y ∉ F ∧ z ∈ cell a (gammaLevel hF y) y) := by
  change gammaKey hF z = gammaKey hF y ↔ _
  by_cases hy : y ∈ F
  · by_cases hz : z ∈ F
    · simp [gammaKey, hy, hz]
    · simp [gammaKey, hy, hz]
  · simp only [gammaKey, hy, ite_false, false_and, not_false_eq_true, true_and, false_or]
    by_cases hz : z ∈ F
    · simp only [hz, ite_true, reduceCtorEq, false_iff]
      intro hzc
      exact gammaLevel_spec hF hy z hzc hz
    · simp only [hz, ite_false, Option.some.injEq, Prod.mk.injEq]
      constructor
      · rintro ⟨hl, hseq⟩ i hi
        have := congrFun hseq i
        rw [hl] at this
        simpa [hi] using this
      · intro hzc
        have hl := gammaLevel_eq hF hy hzc
        refine ⟨hl, funext fun i => ?_⟩
        rw [hl]
        by_cases hi : i < gammaLevel hF y
        · simp [hi, hzc i hi]
        · simp [hi]

/-- A class of `γ_F` is saturated. -/
theorem gamma_sat_class (hF : TreeClosed a F) (w : X) :
    ∀ y z, gammaSetoid a hF z y →
      (z ∈ {v | gammaSetoid a hF v w} ↔ y ∈ {v | gammaSetoid a hF v w}) := by
  intro y z h
  exact ⟨fun hz => (gammaSetoid a hF).trans ((gammaSetoid a hF).symm h) hz,
    fun hy => (gammaSetoid a hF).trans h hy⟩

/-- The class of `y ∉ F` is its maximal cell disjoint from `F`. -/
theorem gamma_class_eq (hF : TreeClosed a F) {y : X} (hy : y ∉ F) :
    {v | gammaSetoid a hF v y} = cell a (gammaLevel hF y) y := by
  ext v
  simp [gammaSetoid_rel_iff, hy]

/-- A cell containing a nonempty `F` is a union of classes of `γ_F`. -/
theorem gamma_sat_cell_of_subset (hF : TreeClosed a F) {j : ℕ} {w x : X} (hxF : x ∈ F)
    (hFw : F ⊆ cell a j w) :
    ∀ y z, gammaSetoid a hF z y → (z ∈ cell a j w ↔ y ∈ cell a j w) := by
  -- a point of the cell outside `F` has level at least `j`
  have hlev : ∀ v ∉ F, v ∈ cell a j w → j ≤ gammaLevel hF v := by
    intro v hv hvw
    by_contra hlt
    push Not at hlt
    have : x ∈ cell a (gammaLevel hF v) v := by
      apply cell_mono hlt.le v
      rw [cell_eq_of_mem hvw]
      exact hFw hxF
    exact gammaLevel_spec hF hv x this hxF
  intro y z h
  rcases (gammaSetoid_rel_iff hF).1 h with ⟨hy, hz⟩ | ⟨hy, hzc⟩
  · exact ⟨fun _ => hFw hy, fun _ => hFw hz⟩
  · have hzF : z ∉ F := gammaLevel_spec hF hy z hzc
    have hl := gammaLevel_eq hF hy hzc
    constructor
    · intro hzw
      have hj : j ≤ gammaLevel hF y := hl ▸ hlev z hzF hzw
      have := cell_mono hj y hzc
      rw [← cell_eq_of_mem hzw]
      exact mem_cell_comm.1 this
    · intro hyw
      have hj := hlev y hy hyw
      have := cell_mono hj y hzc
      rw [← cell_eq_of_mem hyw]
      exact this

/-- A cell disjoint from `F` all of whose proper ancestors meet `F` is a class of `γ_F`. -/
theorem gamma_sat_cell_of_disjoint (hF : TreeClosed a F) {k : ℕ} {w : X}
    (hdisj : ∀ v ∈ cell a k w, v ∉ F) (hanc : ∀ i < k, ∃ v ∈ cell a i w, v ∈ F) :
    ∀ y z, gammaSetoid a hF z y → (z ∈ cell a k w ↔ y ∈ cell a k w) := by
  classical
  -- every point of the cell has level exactly `k`
  have hlev : ∀ v ∈ cell a k w, gammaLevel hF v = k := by
    intro v hv
    have hvF := hdisj v hv
    apply le_antisymm
    · rw [gammaLevel, dite_eq_right hvF]
      exact Nat.find_min' (hF v hvF) fun u hu => hdisj u (by rwa [cell_eq_of_mem hv] at hu)
    · by_contra hlt
      push Not at hlt
      obtain ⟨u, hu, huF⟩ := hanc _ hlt
      have : u ∈ cell a (gammaLevel hF v) v := by
        rw [cell_eq_of_mem (cell_mono hlt.le w hv)]
        exact hu
      exact gammaLevel_spec hF hvF u this huF
  intro y z h
  constructor
  · intro hz
    have hzF := hdisj z hz
    have h' := (gammaSetoid a hF).symm h
    rcases (gammaSetoid_rel_iff hF).1 h' with ⟨hzF', -⟩ | ⟨-, hyc⟩
    · exact absurd hzF' hzF
    · rw [hlev z hz, cell_eq_of_mem hz] at hyc
      exact hyc
  · intro hy
    have hyF := hdisj y hy
    rcases (gammaSetoid_rel_iff hF).1 h with ⟨hyF', -⟩ | ⟨-, hzc⟩
    · exact absurd hyF' hyF
    · rw [hlev y hy, cell_eq_of_mem hy] at hzc
      exact hzc

/-! ### Continuity -/

/-- A map out of a topological group is continuous if at every point, every neighbourhood of the
value contains the image of a translate of a subgroup that is a neighbourhood of `1`. -/
theorem continuous_of_forall_subgroup {G Y : Type*} [Group G] [TopologicalSpace G]
    [IsTopologicalGroup G] [TopologicalSpace Y] (f : G → Y)
    (h : ∀ g, ∀ U ∈ 𝓝 (f g), ∃ P : Subgroup G, (P : Set G) ∈ 𝓝 1 ∧ ∀ p ∈ P, f (g * p) ∈ U) :
    Continuous f := by
  refine continuous_iff_continuousAt.2 fun g U hU => ?_
  obtain ⟨P, hP, hPU⟩ := h g U hU
  have hc : Filter.Tendsto (fun x => g⁻¹ * x) (𝓝 g) (𝓝 1) :=
    (show Continuous (fun x : G => g⁻¹ * x) from continuous_const.mul continuous_id).tendsto'
      g 1 (by simp)
  change f ⁻¹' U ∈ 𝓝 g
  refine Filter.mem_of_superset (hc hP : (fun x => g⁻¹ * x) ⁻¹' P ∈ 𝓝 g) fun x hx => ?_
  have := hPU _ hx
  simpa using this

theorem lex_lt_of_digit {u v : ℕ → Bool} {j : ℕ} (h : ∀ i < j, u i = v i) (hu : u j = false)
    (hv : v j = true) : toLex u < toLex v :=
  ⟨j, fun i hi => h i hi, by simp [hu, hv]⟩

/-- **Continuity of the tree retraction.** -/
theorem continuous_treeRetraction (ha : Function.Injective a) (x₀ : X) [TopologicalSpace X]
    (hcell : ∀ n x, IsOpen (cell a n x)) (𝓑 : Set (Set X)) (h𝓑 : ∀ F ∈ 𝓑, TreeClosed a F)
    (hbase : ∀ x, ∀ U ∈ 𝓝 x, ∃ F ∈ 𝓑, x ∈ F ∧ F ⊆ U)
    (t : TopologicalSpace (FreeBoolean X)) (ht : @IsTopologicalGroup _ t _)
    (hγ : ∀ (F : Set X) (hF : F ∈ 𝓑),
      (partitionSubgroup (gammaSetoid a (h𝓑 F hF)) : Set (FreeBoolean X)) ∈ @nhds _ t 1)
    (htop : (partitionSubgroup (⊤ : Setoid X) : Set (FreeBoolean X)) ∈ @nhds _ t 1) :
    Continuous[t, _] (treeRetraction a x₀) := by
  refine @continuous_of_forall_subgroup (FreeBoolean X) X _ t ht _ _ fun g U hU => ?_
  by_cases hg : (oddPart a (support g)).Nonempty
  swap
  · -- even support: the retraction is constant on a coset of the even subgroup
    refine ⟨_, htop, fun p hp => ?_⟩
    have hval : treeRetraction a x₀ g = x₀ := by rw [treeRetraction, dite_eq_right hg]
    rw [hval] at hU
    have hp0 : parOn univ p = 0 :=
      parOn_eq_zero_of_mem_partitionSubgroup (fun _ _ _ => by simp) hp
    have hg0 : parOn univ g = 0 := by
      rw [← not_ne_iff, ← odd_iff_parOn_ne_zero]
      simpa [← oddPart_nonempty_iff ha] using hg
    have hgp : ¬ (oddPart a (support (g * p))).Nonempty := by
      rw [oddPart_nonempty_iff ha]
      have : parOn univ (g * p) = 0 := by rw [parOn_mul, hp0, hg0, add_zero]
      rw [← not_ne_iff, ← odd_iff_parOn_ne_zero] at this
      simpa using this
    rw [treeRetraction, dite_eq_right hgp]
    exact mem_of_mem_nhds hU
  -- odd support
  set S := support g with hS
  set x := treeMin a S hg with hx
  have hxS : x ∈ oddPart a S := treeMin_mem S hg
  have hval : treeRetraction a x₀ g = x := by rw [treeRetraction, dite_eq_left hg]
  rw [hval] at hU
  obtain ⟨N, hN⟩ := exists_sep_level ha S
  have hSW : ∀ q ∈ S, q ∈ cell a N x → q = x := fun q hq hqx =>
    hN x (mem_oddPart.1 hxS).1 q hq hqx
  obtain ⟨F, hF𝓑, hxF, hFU⟩ := hbase x (U ∩ cell a N x)
    (Filter.inter_mem hU ((hcell N x).mem_nhds (mem_cell_self N x)))
  have hFc := h𝓑 F hF𝓑
  refine ⟨_, hγ F hF𝓑, fun p hp => ?_⟩
  -- parities of `g * p` agree with those of `g` on unions of classes
  have hpar : ∀ V : Set X, (∀ y z, gammaSetoid a hFc z y → (z ∈ V ↔ y ∈ V)) →
      parOn V (g * p) = parOn V g := fun V hV => by
    rw [parOn_mul, parOn_eq_zero_of_mem_partitionSubgroup hV hp, add_zero]
  have hFW : F ⊆ cell a N x := fun v hv => (hFU hv).2
  -- the cells of `x` up to level `N` stay odd
  have hoddx : ∀ j ≤ N, Odd ((support (g * p)).filter (· ∈ cell a j x)).card := by
    intro j hj
    rw [odd_iff_parOn_ne_zero, hpar _ (gamma_sat_cell_of_subset hFc hxF
      (hFW.trans (cell_mono hj x))), ← odd_iff_parOn_ne_zero]
    exact (mem_oddPart.1 hxS).2 j
  obtain ⟨y, hy, hyW⟩ := exists_mem_oddPart ha (support (g * p)) hoddx
  have hne : (oddPart a (support (g * p))).Nonempty := ⟨y, hy⟩
  set z := treeMin a (support (g * p)) hne with hz
  have hzodd : z ∈ oddPart a (support (g * p)) := treeMin_mem _ hne
  have hzy : toLex (a z) ≤ toLex (a y) := treeMin_le _ hne hy
  have hgoal : treeRetraction a x₀ (g * p) = z := by rw [treeRetraction, dite_eq_left hne]
  rw [hgoal]
  -- `z` lies in the cell `W` of level `N` of `x`
  have hzW : z ∈ cell a N x := by
    by_contra hzW
    have hex : ∃ j, j < N ∧ a z j ≠ a x j := by
      by_contra h
      push Not at h
      exact hzW fun i hi => h i hi
    let j := Nat.find hex
    have hjN : j < N := (Nat.find_spec hex).1
    have hjne : a z j ≠ a x j := (Nat.find_spec hex).2
    have hbelow : ∀ i < j, a z i = a x i := fun i hi => by
      by_contra hne'
      exact Nat.find_min hex hi ⟨hi.trans hjN, hne'⟩
    cases hzj : a z j with
    | true =>
      -- then `y < z`, contradicting minimality
      have hxj : a x j = false := by
        rw [hzj] at hjne
        simpa using hjne.symm
      have : toLex (a y) < toLex (a z) := lex_lt_of_digit
        (fun i hi => (hyW i (hi.trans hjN)).trans (hbelow i hi).symm)
        (by rw [hyW j hjN, hxj]) hzj
      exact absurd hzy (not_le.2 this)
    | false =>
      -- then the cell of level `j + 1` of `z` produces an odd point of `S` left of `x`
      have hxj : a x j = true := by
        rw [hzj] at hjne
        simpa using hjne.symm
      have hdisj : ∀ v ∈ cell a (j + 1) z, v ∉ F := by
        intro v hv hvF
        have h1 : a v j = false := (hv j (Nat.lt_succ_self j)).trans hzj
        have h2 : a v j = true := (hFW hvF j hjN).trans hxj
        rw [h1] at h2
        exact Bool.false_ne_true h2
      have hanc : ∀ i < j + 1, ∃ v ∈ cell a i z, v ∈ F := by
        intro i hi
        refine ⟨x, fun l hl => ?_, hxF⟩
        exact (hbelow l (lt_of_lt_of_le hl (Nat.le_of_lt_succ hi))).symm
      have hsat := gamma_sat_cell_of_disjoint hFc hdisj hanc
      have hoddz : ∀ i ≤ j + 1, Odd (S.filter (· ∈ cell a i z)).card := by
        intro i hi
        rcases Nat.lt_succ_iff_lt_or_eq.1 (Nat.lt_succ_of_le hi) with hi' | rfl
        · have hcz : z ∈ cell a i x := fun l hl =>
            hbelow l (lt_of_lt_of_le hl (Nat.le_of_lt_succ hi'))
          rw [filter_cell_eq hcz]
          exact (mem_oddPart.1 hxS).2 i
        · rw [odd_iff_parOn_ne_zero, ← hpar _ hsat, ← odd_iff_parOn_ne_zero]
          exact (mem_oddPart.1 hzodd).2 (j + 1)
      obtain ⟨y', hy', hy'z⟩ := exists_mem_oddPart ha S hoddz
      have hlt : toLex (a y') < toLex (a x) := lex_lt_of_digit
        (fun i hi => (hy'z i (Nat.lt_succ_of_lt hi)).trans (hbelow i hi))
        ((hy'z j (Nat.lt_succ_self j)).trans hzj) hxj
      exact absurd (treeMin_le S hg hy') (not_le.2 hlt)
  -- `z` lies in `F`
  refine (hFU ?_).1
  by_contra hzF
  obtain ⟨V, hV⟩ : ∃ V, V = cell a (gammaLevel hFc z) z := ⟨_, rfl⟩
  have hlevN : N ≤ gammaLevel hFc z := by
    by_contra hlt
    push Not at hlt
    have : x ∈ cell a (gammaLevel hFc z) z := by
      apply cell_mono hlt.le z
      rw [cell_eq_of_mem hzW]
      exact mem_cell_self N x
    exact gammaLevel_spec hFc hzF x this hxF
  have hVW : V ⊆ cell a N x := fun v hv => by
    rw [hV] at hv
    rw [← cell_eq_of_mem hzW]
    exact cell_mono hlevN z hv
  have hsatV : ∀ y z', gammaSetoid a hFc z' y → (z' ∈ V ↔ y ∈ V) := by
    rw [hV, ← gamma_class_eq hFc hzF]
    exact gamma_sat_class hFc z
  have hgV : parOn V g = 0 := by
    classical
    unfold parOn
    rw [Finset.card_eq_zero.2, Nat.cast_zero]
    refine Finset.filter_false_of_mem fun q hq hqV => ?_
    have hqx := hSW q hq (hVW hqV)
    rw [hqx, hV] at hqV
    exact gammaLevel_spec hFc hzF x hqV hxF
  have := (mem_oddPart.1 hzodd).2 (gammaLevel hFc z)
  rw [odd_iff_parOn_ne_zero, ← hV, hpar V hsatV, hgV] at this
  exact this rfl

/-! ### The linear topology -/

/-- If the cells are open and `X` has a base of open tree-closed sets, the tree retraction is
continuous on the free Boolean group with the linear topology. -/
theorem continuous_treeRetraction_linTopology [TopologicalSpace X] (ha : Function.Injective a)
    (x₀ : X) (hcell : ∀ n x, IsOpen (cell a n x))
    (hbase : ∀ x, ∀ U ∈ 𝓝 x, ∃ F, IsOpen F ∧ TreeClosed a F ∧ x ∈ F ∧ F ⊆ U) :
    Continuous[linTopology X, _] (treeRetraction a x₀) := by
  refine continuous_treeRetraction ha x₀ hcell {F | IsOpen F ∧ TreeClosed a F}
    (fun F hF => hF.2) (fun x U hU => ?_) (linTopology X) isTopologicalGroup_linTopology
    (fun F hF => ?_) ?_
  · obtain ⟨F, hFo, hFc, hxF, hFU⟩ := hbase x U hU
    exact ⟨F, ⟨hFo, hFc⟩, hxF, hFU⟩
  · refine (@IsOpen.mem_nhds _ (linTopology X) _ _
      (isOpen_linTopology_partitionSubgroup ?_) (Subgroup.one_mem _))
    intro y
    by_cases hy : y ∈ F
    · have : {v | gammaSetoid a hF.2 v y} = F := by
        ext v
        simp [gammaSetoid_rel_iff, hy]
      rw [this]
      exact hF.1
    · rw [gamma_class_eq hF.2 hy]
      exact hcell _ _
  · refine (@IsOpen.mem_nhds _ (linTopology X) _ _
      (isOpen_linTopology_partitionSubgroup ?_) (Subgroup.one_mem _))
    intro y
    have : {v | (⊤ : Setoid X) v y} = univ := eq_univ_of_forall fun v => trivial
    rw [this]
    exact isOpen_univ

end TopologyByExample.Dimension
