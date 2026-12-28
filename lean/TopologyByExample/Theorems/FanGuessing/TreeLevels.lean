/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.FanGuessing.Scheduling
import Mathlib.Order.SuccPred.Limit
import Mathlib.SetTheory.Cardinal.Aleph

/-!
# A tree which is built from guesses

Let `T` be a sequence of guesses, of length `ω₁`. We construct the levels of a tree of binary
sequences, which is closed under initial segments. At a successor level we take all extensions. At
a limit level `δ` we choose for each earlier node `s` a branch through `s`. It passes above a
member of every set of earlier nodes for which the guess at `δ` proposes chains in the sense of
`Scheduling`. The levels are countable, and each node has extensions at all higher levels.

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public section

open Set Filter Order
open scoped Finset

namespace TopologyByExample.Capturing

open OrdinalCombinatorics (OmegaOne)
open SplittingCompacta (countable_Iio exists_forall_lt)

/-- A node is a sequence of integers which is zero from its level on. -/
abbrev Seq : Type := OmegaOne → ℤ

/-- The initial segment of `t` of length `a`. -/
noncomputable def cut (t : Seq) (a : OmegaOne) : Seq := fun b ↦ if b < a then t b else 0

theorem cut_of_lt {t : Seq} {a b : OmegaOne} (h : b < a) : cut t a b = t b := ite_eq_left h

theorem cut_of_le {t : Seq} {a b : OmegaOne} (h : a ≤ b) : cut t a b = 0 := ite_eq_right h.not_gt

theorem cut_cut (t : Seq) {a b : OmegaOne} (h : a ≤ b) : cut (cut t b) a = cut t a := by
  funext c
  by_cases hc : c < a
  · rw [cut_of_lt hc, cut_of_lt hc, cut_of_lt (hc.trans_le h)]
  · rw [cut_of_le (not_lt.mp hc), cut_of_le (not_lt.mp hc)]

/-- The levels below `δ`. -/
noncomputable def below (L : OmegaOne → Set Seq) (δ : OmegaOne) : OmegaOne → Set Seq :=
  fun a ↦ if a < δ then L a else ∅

/-- The sequence `t` is a branch of length `δ` through the levels `L`. -/
structure IsCofinal (L : OmegaOne → Set Seq) (δ : OmegaOne) (t : Seq) : Prop where
  /-- The letters are binary. -/
  binary : ∀ b < δ, t b = -1 ∨ t b = 1
  /-- The sequence is zero from `δ` on. -/
  zero : ∀ b, δ ≤ b → t b = 0
  /-- The initial segments are nodes. -/
  cut_mem : ∀ a < δ, cut t a ∈ L a

open Classical in
/-- An enumeration of a countable set. -/
noncomputable def num (S : Set Seq) : ℕ → Seq :=
  if h : ∃ f : ℕ → Seq, range f = S then h.choose else fun _ ↦ 0

theorem range_num {S : Set Seq} (hS : S.Countable) (hne : S.Nonempty) : range (num S) = S := by
  have h : ∃ f : ℕ → Seq, range f = S := (hS.exists_eq_range hne).imp fun _ ↦ Eq.symm
  rw [num, dite_eq_left h]
  exact h.choose_spec

open Classical in
/-- An enumeration of the pairs of an ordinal below `δ` and a natural number. -/
noncomputable def pos (δ : OmegaOne) : ℕ → OmegaOne × ℕ :=
  if h : ∃ f : ℕ → OmegaOne × ℕ, range f = Iio δ ×ˢ univ then h.choose else fun _ ↦ (δ, 0)

theorem range_pos {δ : OmegaOne} (h : (Iio δ).Nonempty) : range (pos δ) = Iio δ ×ˢ univ := by
  have h : ∃ f : ℕ → OmegaOne × ℕ, range f = Iio δ ×ˢ univ :=
    (((countable_Iio δ).prod countable_univ).exists_eq_range (h.prod univ_nonempty)).imp
      fun _ ↦ Eq.symm
  rw [pos, dite_eq_left h]
  exact h.choose_spec

theorem pos_lt {δ : OmegaOne} (h : (Iio δ).Nonempty) (i : ℕ) : (pos δ i).1 < δ :=
  (range_pos h ▸ mem_range_self i : pos δ i ∈ Iio δ ×ˢ (univ : Set ℕ)).1

/-- The node with number `i` below `δ`. -/
noncomputable def node (L : OmegaOne → Set Seq) (δ : OmegaOne) (i : ℕ) : Seq :=
  num (L (pos δ i).1) (pos δ i).2

/-- The node with number `j` extends the node with number `i`. -/
def Extends (L : OmegaOne → Set Seq) (δ : OmegaOne) (i j : ℕ) : Prop :=
  (pos δ i).1 ≤ (pos δ j).1 ∧ cut (node L δ j) (pos δ i).1 = node L δ i

/-- The level of the node with number `v` is at least the level of the nodes below `n`. -/
def High (δ : OmegaOne) (n v : ℕ) : Prop := ∀ i < n, (pos δ i).1 ≤ (pos δ v).1

/-- The sequence of natural numbers with code `r`. -/
def chainOf (r : ℕ) : ℕ → ℕ := fun i ↦ ((Encodable.decode (α := List ℕ) r).getD []).getD i 0

/-- The branch `t` extends the node with number `i` and is above a member of every set for which
the guess `G` proposes chains. -/
structure IsGood (L : OmegaOne → Set Seq) (δ : OmegaOne) (G : Guess) (i : ℕ) (t : Seq) :
    Prop where
  /-- It is a branch. -/
  isCofinal : IsCofinal L δ t
  /-- It extends the given node. -/
  start : cut t (pos δ i).1 = node L δ i
  /-- It meets the sets which are guessed. -/
  meets : ∀ y : Set ℕ, (∀ n, part y n ∈ G.2 n) →
    (∃ᶠ k in atTop, IsChain (Extends L δ) (High δ) y k (chainOf (G.1 k).2) ∧
      #(G.2 (chainOf (G.1 k).2 k)) < k) → ∃ a ∈ y, cut t (pos δ a).1 = node L δ a

/-- The level `δ` which is determined by the earlier levels and the guess at `δ`. -/
def nextLevel (L : OmegaOne → Set Seq) (δ : OmegaOne) (G : Guess) : Set Seq :=
  {t | IsCofinal L δ t ∧ (IsSuccLimit δ → ∃ i, ∃ h : ∃ s, IsGood L δ G i s, h.choose = t)}

/-- The levels of the tree. -/
noncomputable def tower (T : OmegaOne → Guess) : OmegaOne → Set Seq :=
  wellFounded_lt.fix fun δ r ↦ nextLevel (fun a ↦ if h : a < δ then r a h else ∅) δ (T δ)

theorem tower_eq (T : OmegaOne → Guess) (δ : OmegaOne) :
    tower T δ = nextLevel (below (tower T) δ) δ (T δ) :=
  wellFounded_lt.fix_eq _ δ

theorem tower_congr {T T' : OmegaOne → Guess} (δ : OmegaOne) (h : ∀ a ≤ δ, T a = T' a) :
    tower T δ = tower T' δ := by
  induction δ using WellFoundedLT.induction with
  | _ δ ih =>
    rw [tower_eq, tower_eq, h δ le_rfl]
    congr 1
    funext a
    simp only [below]
    split_ifs with ha
    · exact ih a ha fun b hb ↦ h b (hb.trans ha.le)
    · rfl

theorem below_tower_congr {T T' : OmegaOne → Guess} (δ : OmegaOne) (h : ∀ a < δ, T a = T' a) :
    below (tower T) δ = below (tower T') δ := by
  funext a
  simp only [below]
  split_ifs with ha
  · exact tower_congr a fun b hb ↦ h b (hb.trans_lt ha)
  · rfl

section Limit

variable {L : OmegaOne → Set Seq} {δ : OmegaOne}

theorem Extends.trans {i j k : ℕ} (h : Extends L δ i j) (h' : Extends L δ j k) :
    Extends L δ i k :=
  ⟨h.1.trans h'.1, by rw [← h.2, ← h'.2, cut_cut _ h.1]⟩

/-- The properties of the levels below `δ` which are used at `δ`. -/
structure IsTree (L : OmegaOne → Set Seq) (δ : OmegaOne) : Prop where
  /-- The levels are countable. -/
  countable : ∀ a < δ, (L a).Countable
  /-- The levels are not empty. -/
  nonempty : ∀ a < δ, (L a).Nonempty
  /-- The nodes are branches through the smaller levels. -/
  isCofinal : ∀ a < δ, ∀ t ∈ L a, IsCofinal L a t
  /-- Each node extends to all higher levels. -/
  normal : ∀ b < δ, ∀ a ≤ b, ∀ s ∈ L a, ∃ t ∈ L b, cut t a = s

theorem IsCofinal.cut_self {t : Seq} (h : IsCofinal L δ t) : cut t δ = t := by
  funext b
  by_cases hb : b < δ
  · exact cut_of_lt hb
  · rw [cut_of_le (not_lt.mp hb), h.zero b (not_lt.mp hb)]

namespace IsTree

variable (hL : IsTree L δ)
include hL

theorem node_mem (hδ : (Iio δ).Nonempty) (i : ℕ) : node L δ i ∈ L (pos δ i).1 := by
  have h := range_num (hL.countable _ (pos_lt hδ i)) (hL.nonempty _ (pos_lt hδ i))
  exact h ▸ mem_range_self _

theorem exists_node {a : OmegaOne} (ha : a < δ) {t : Seq} (ht : t ∈ L a) :
    ∃ i, (pos δ i).1 = a ∧ node L δ i = t := by
  rw [← range_num (hL.countable _ ha) (hL.nonempty _ ha)] at ht
  obtain ⟨n, rfl⟩ := ht
  obtain ⟨i, hi⟩ : (a, n) ∈ range (pos δ) := by
    rw [range_pos ⟨a, ha⟩]
    exact ⟨ha, mem_univ n⟩
  exact ⟨i, by rw [hi], by rw [node, hi]⟩

theorem extends_refl (hδ : (Iio δ).Nonempty) (i : ℕ) : Extends L δ i i :=
  ⟨le_rfl, (hL.isCofinal _ (pos_lt hδ i) _ (hL.node_mem hδ i)).cut_self⟩

/-- A node of a level below `δ` has high extensions. -/
theorem exists_high (hδ : (Iio δ).Nonempty) (n : ℕ) {a : OmegaOne} (ha : a < δ) {t : Seq}
    (ht : t ∈ L a) : ∃ v, a ≤ (pos δ v).1 ∧ cut (node L δ v) a = t ∧ High δ n v := by
  have hb : ∃ b < δ, a ≤ b ∧ ∀ i < n, (pos δ i).1 ≤ b := by
    induction n with
    | zero => exact ⟨a, ha, le_rfl, by simp⟩
    | succ n ih =>
      obtain ⟨b, hb, hab, h⟩ := ih
      refine ⟨max b (pos δ n).1, max_lt hb (pos_lt hδ n), hab.trans (le_max_left _ _),
        fun i hi ↦ ?_⟩
      rcases Nat.lt_succ_iff_lt_or_eq.mp hi with hi | rfl
      exacts [(h i hi).trans (le_max_left _ _), le_max_right _ _]
  obtain ⟨b, hb, hab, h⟩ := hb
  obtain ⟨s, hs, hst⟩ := hL.normal b hb a hab t ht
  obtain ⟨v, rfl, rfl⟩ := hL.exists_node hb hs
  exact ⟨v, hab, hst, h⟩

/-- An increasing sequence of nodes with unbounded levels gives a branch. -/
theorem exists_branch (hlim : IsSuccLimit δ) {b : ℕ → ℕ} (hb : ∀ j, Extends L δ (b j) (b (j + 1)))
    (hh : ∀ n, ∃ j, ∃ n' ≥ n, High δ n' (b j)) :
    ∃ t, IsCofinal L δ t ∧ ∀ j, cut t (pos δ (b j)).1 = node L δ (b j) := by
  have hδ : (Iio δ).Nonempty := by
    obtain ⟨a, ha⟩ := not_isMin_iff.mp hlim.not_isMin
    exact ⟨a, ha⟩
  have hm {i j : ℕ} (hij : i ≤ j) : Extends L δ (b i) (b j) := by
    induction j, hij using Nat.le_induction with
    | base => exact hL.extends_refl hδ _
    | succ j _ ih => exact ih.trans (hb j)
  have hag {i j : ℕ} {x : OmegaOne} (hi : x < (pos δ (b i)).1) (hj : x < (pos δ (b j)).1) :
      node L δ (b i) x = node L δ (b j) x := by
    have key {i j : ℕ} (hij : i ≤ j) (hi : x < (pos δ (b i)).1) :
        node L δ (b i) x = node L δ (b j) x := by rw [← (hm hij).2, cut_of_lt hi]
    rcases le_total i j with h | h
    exacts [key h hi, (key h hj).symm]
  have hu (x : OmegaOne) : ∃ j, x < δ → x < (pos δ (b j)).1 := by
    by_cases hx : x < δ
    · have hs := hlim.succ_lt hx
      obtain ⟨t, ht⟩ := hL.nonempty _ hs
      obtain ⟨i, hi, -⟩ := hL.exists_node hs ht
      obtain ⟨j, n, hn, h⟩ := hh (i + 1)
      exact ⟨j, fun _ ↦ (lt_succ x).trans_le (hi ▸ h i (by omega))⟩
    · exact ⟨0, fun h ↦ (hx h).elim⟩
  choose J hJ using hu
  let t : Seq := fun x ↦ if x < δ then node L δ (b (J x)) x else 0
  have ht (j : ℕ) : cut t (pos δ (b j)).1 = node L δ (b j) := by
    funext x
    by_cases hx : x < (pos δ (b j)).1
    · have hxδ := hx.trans (pos_lt hδ _)
      rw [cut_of_lt hx, show t x = _ from ite_eq_left hxδ, hag (hJ x hxδ) hx]
    · rw [cut_of_le (not_lt.mp hx), (hL.isCofinal _ (pos_lt hδ _) _ (hL.node_mem hδ _)).zero x
        (not_lt.mp hx)]
  refine ⟨t, ⟨fun x hx ↦ ?_, fun x hx ↦ ite_eq_right hx.not_gt, fun a ha ↦ ?_⟩, ht⟩
  · rw [show t x = _ from ite_eq_left hx]
    exact (hL.isCofinal _ (pos_lt hδ _) _ (hL.node_mem hδ _)).binary x (hJ x hx)
  · rw [← cut_cut t (hJ a ha).le, ht]
    exact (hL.isCofinal _ (pos_lt hδ _) _ (hL.node_mem hδ _)).cut_mem a (hJ a ha)

/-- There is a good branch through each node below a limit level. -/
theorem exists_isGood (hlim : IsSuccLimit δ) (G : Guess) (i : ℕ) : ∃ t, IsGood L δ G i t := by
  have hδ : (Iio δ).Nonempty := by
    obtain ⟨a, ha⟩ := not_isMin_iff.mp hlim.not_isMin
    exact ⟨a, ha⟩
  obtain ⟨b, h0, hb, hh, hm⟩ := exists_schedule (R := Extends L δ) (H := High δ)
    (fun h h' ↦ h.trans h') (fun n u ↦ by
      obtain ⟨v, h₁, h₂, h₃⟩ := hL.exists_high hδ n (pos_lt hδ u) (hL.node_mem hδ u)
      exact ⟨v, ⟨h₁, h₂⟩, h₃⟩) G.2 (fun k ↦ chainOf (G.1 k).2) i
  obtain ⟨t, ht, htb⟩ := hL.exists_branch hlim hb hh
  refine ⟨t, ht, h0 ▸ htb 0, fun y hy hfr ↦ ?_⟩
  obtain ⟨j, a, ha, hab⟩ := hm y hy hfr
  exact ⟨a, ha, by rw [← cut_cut t hab.1, htb, hab.2]⟩

end IsTree

end Limit

/-! ### The levels of the tower -/

section Tower

variable (T : OmegaOne → Guess)

theorem IsCofinal.of_below {L : OmegaOne → Set Seq} {a : OmegaOne} {t : Seq}
    (h : IsCofinal (below L a) a t) : IsCofinal L a t :=
  ⟨h.binary, h.zero, fun b hb ↦ by simpa [below, hb] using h.cut_mem b hb⟩

theorem IsCofinal.below {L : OmegaOne → Set Seq} {a δ : OmegaOne} {t : Seq} (hδ : a ≤ δ)
    (h : IsCofinal L a t) : IsCofinal (below L δ) a t :=
  ⟨h.binary, h.zero, fun b hb ↦ by
    simpa [Capturing.below, hb.trans_le hδ] using h.cut_mem b hb⟩

theorem isCofinal_of_mem_tower {a : OmegaOne} {t : Seq} (h : t ∈ tower T a) :
    IsCofinal (tower T) a t := by
  rw [tower_eq] at h
  exact h.1.of_below

theorem mem_tower_succ {γ : OmegaOne} {t : Seq} (h : IsCofinal (tower T) (succ γ) t) :
    t ∈ tower T (succ γ) := by
  rw [tower_eq]
  exact ⟨h.below le_rfl, fun hl ↦ (not_isSuccLimit_succ γ hl).elim⟩

/-- Each node has both immediate successors. -/
theorem update_mem {γ : OmegaOne} {t : Seq} (ht : t ∈ tower T γ) {e : ℤ} (he : e = -1 ∨ e = 1) :
    Function.update t γ e ∈ tower T (succ γ) ∧ cut (Function.update t γ e) γ = t := by
  have h := isCofinal_of_mem_tower T ht
  have hc : cut (Function.update t γ e) γ = t := by
    conv_rhs => rw [← h.cut_self]
    funext b
    by_cases hb : b < γ
    · rw [cut_of_lt hb, cut_of_lt hb, Function.update_of_ne hb.ne]
    · rw [cut_of_le (not_lt.mp hb), cut_of_le (not_lt.mp hb)]
  refine ⟨mem_tower_succ T ⟨fun b hb ↦ ?_, fun b hb ↦ ?_, fun a ha ↦ ?_⟩, hc⟩
  · rcases (lt_succ_iff.mp hb).lt_or_eq with hb | rfl
    · rw [Function.update_of_ne hb.ne]
      exact h.binary b hb
    · rwa [Function.update_self]
  · have hb := succ_le_iff.mp hb
    rw [Function.update_of_ne hb.ne']
    exact h.zero b hb.le
  · rcases (lt_succ_iff.mp ha).lt_or_eq with ha | rfl
    · rw [← cut_cut _ ha.le, hc]
      exact h.cut_mem a ha
    · rwa [hc]

/-- The levels are countable, and each node extends to all higher levels. -/
theorem tower_spec (δ : OmegaOne) : (tower T δ).Countable ∧ (tower T δ).Nonempty ∧
    ∀ a ≤ δ, ∀ s ∈ tower T a, ∃ t ∈ tower T δ, cut t a = s := by
  induction δ using WellFoundedLT.induction with
  | _ δ ih =>
    have hself : ∀ s ∈ tower T δ, ∃ t ∈ tower T δ, cut t δ = s := fun s hs ↦
      ⟨s, hs, (isCofinal_of_mem_tower T hs).cut_self⟩
    by_cases hlim : IsSuccLimit δ
    · have hL : IsTree (below (tower T) δ) δ :=
        ⟨fun a ha ↦ by simpa [below, ha] using (ih a ha).1,
          fun a ha ↦ by simpa [below, ha] using (ih a ha).2.1,
          fun a ha t ht ↦ by
            simp only [below, ha, ite_true] at ht
            exact (isCofinal_of_mem_tower T ht).below ha.le,
          fun b hb a hab s hs ↦ by
            simp only [below, hab.trans_lt hb, ite_true] at hs
            simpa [below, hb] using (ih b hb).2.2 a hab s hs⟩
      have hg := hL.exists_isGood hlim (T δ)
      have hmem (i : ℕ) : (hg i).choose ∈ tower T δ := by
        rw [tower_eq]
        exact ⟨(hg i).choose_spec.isCofinal, fun _ ↦ ⟨i, hg i, rfl⟩⟩
      refine ⟨(countable_range fun i ↦ (hg i).choose).mono fun t ht ↦ ?_, ⟨_, hmem 0⟩,
        fun a ha s hs ↦ ?_⟩
      · rw [tower_eq] at ht
        obtain ⟨i, _, h⟩ := ht.2 hlim
        exact ⟨i, h⟩
      · rcases ha.lt_or_eq with ha | rfl
        · obtain ⟨i, rfl, rfl⟩ := hL.exists_node ha (t := s) (by simpa [below, ha] using hs)
          exact ⟨_, hmem i, (hg i).choose_spec.start⟩
        · exact hself s hs
    · by_cases hmin : IsMin δ
      · have h0 : (0 : Seq) ∈ tower T δ := by
          rw [tower_eq]
          exact ⟨⟨fun b hb ↦ (hmin.not_lt hb).elim, fun _ _ ↦ rfl,
            fun b hb ↦ (hmin.not_lt hb).elim⟩, fun h ↦ (hlim h).elim⟩
        refine ⟨(countable_singleton (0 : Seq)).mono fun t ht ↦ ?_, ⟨0, h0⟩, fun a ha s hs ↦ ?_⟩
        · funext b
          exact (isCofinal_of_mem_tower T ht).zero b (not_lt.mp hmin.not_lt)
        · obtain rfl := hmin.eq_of_le ha
          exact hself s hs
      · obtain ⟨γ, hγ⟩ : ∃ γ, succ γ = δ := by
          have : ¬ IsSuccPrelimit δ := fun h ↦ hlim ⟨hmin, h⟩
          simp only [IsSuccPrelimit, not_forall, not_not] at this
          exact this.imp fun γ h ↦ h.succ_eq
        subst hγ
        obtain ⟨hc, ⟨t₀, ht₀⟩, hn⟩ := ih γ (lt_succ γ)
        refine ⟨((hc.image2 (countable_singleton (1 : ℤ) |>.insert (-1))
          fun t e ↦ Function.update t γ e)).mono fun t ht ↦ ?_,
          ⟨_, (update_mem T ht₀ (.inr rfl)).1⟩, fun a ha s hs ↦ ?_⟩
        · have h := isCofinal_of_mem_tower T ht
          refine ⟨cut t γ, h.cut_mem γ (lt_succ γ), t γ, h.binary γ (lt_succ γ), ?_⟩
          funext b
          rcases lt_trichotomy b γ with hb | rfl | hb
          · simp only [Function.update_of_ne hb.ne, cut_of_lt hb]
          · simp only [Function.update_self]
          · simp only [Function.update_of_ne hb.ne', cut_of_le hb.le, h.zero b (succ_le_of_lt hb)]
        · rcases ha.lt_or_eq with ha | rfl
          · obtain ⟨t, ht, hts⟩ := hn a (lt_succ_iff.mp ha) s hs
            obtain ⟨h₁, h₂⟩ := update_mem T ht (e := 1) (.inr rfl)
            exact ⟨_, h₁, by rw [← cut_cut _ (lt_succ_iff.mp ha), h₂, hts]⟩
          · exact hself s hs

/-- The levels below any ordinal form a tree. -/
theorem isTree_below (δ : OmegaOne) : IsTree (below (tower T) δ) δ :=
  ⟨fun a ha ↦ by simpa [below, ha] using (tower_spec T a).1,
    fun a ha ↦ by simpa [below, ha] using (tower_spec T a).2.1,
    fun a ha t ht ↦ by
      simp only [below, ha, ite_true] at ht
      exact (isCofinal_of_mem_tower T ht).below ha.le,
    fun b hb a hab s hs ↦ by
      simp only [below, hab.trans_lt hb, ite_true] at hs
      simpa [below, hb] using (tower_spec T b).2.2 a hab s hs⟩

/-- The level of a node is unique. -/
theorem level_unique {a b : OmegaOne} {t : Seq} (ha : t ∈ tower T a) (hb : t ∈ tower T b) :
    a = b := by
  have key {a b : OmegaOne} (ha : t ∈ tower T a) (hb : t ∈ tower T b) : a ≤ b := by
    by_contra! h
    have h₀ := (isCofinal_of_mem_tower T hb).zero b le_rfl
    rcases (isCofinal_of_mem_tower T ha).binary b h with h | h <;> rw [h₀] at h <;> simp at h
  exact (key ha hb).antisymm (key hb ha)

end Tower

end TopologyByExample.Capturing
