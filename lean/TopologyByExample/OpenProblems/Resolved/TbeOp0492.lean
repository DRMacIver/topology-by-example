/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.OpenProblems.HoustonAndNadlerContinua
import Mathlib.Combinatorics.SimpleGraph.Acyclic
import Mathlib.Combinatorics.SimpleGraph.DegreeSum
import Mathlib.Analysis.Real.Pi.Bounds
import Mathlib.Analysis.SpecialFunctions.Trigonometric.Bounds
import Mathlib.Combinatorics.SimpleGraph.Connectivity.Connected
import Mathlib.Tactic

/-!
# The pseudo-arc is not the only invertible indecomposable tree-like continuum (TBE-OP-0492)

We construct an invertible, indecomposable, tree-like metric continuum which contains an arc. The
pseudo-arc contains no arc, so the catalogue statement
`BellamyPseudoArcOnlyInvertibleTreeLikeIndecomposable` is false.

* **Paths.** A discrete mountain climbing lemma, proved by the handshake lemma, amalgamates
  epimorphisms between finite paths. This gives a generic inverse sequence of paths.
* **The base.** The threads of this sequence, identified when adjacent at every level, form a
  chainable indecomposable metric continuum. Back-and-forth along the sequence lifts maps between
  finite stages to homeomorphisms, so that the complement of any nonempty open set can be pushed
  into that set.
* **Blow-up.** Take a countable dense set `D` of points of the base invariant under countably many
  such homeomorphisms. Let `Y` be the closure of the graph, over the complement of `D`, of the
  functions `x ↦ u (dist x p)` for `p ∈ D`, where `u : (0, ∞) → [0, 1]` oscillates slowly and has
  long plateaus at a dense sequence of values. Each point of `D` is replaced by an arc. The
  homeomorphisms of the base lift to `Y`, which is therefore invertible and remains
  indecomposable.
* **Tree-likeness.** Refine a given open cover by the links of a fine chain of the base, replacing
  each run of links near one of finitely many blown-up points by a tree of strips in the arc
  coordinate. The plateaus make the strips attach to the rest of the chain only at the middle
  strip, so the nerve is a tree.

The proof is self-contained and uses no literature results about inverse limits or homogeneity.

This file was written by Claude Sonnet 5.6 (Anthropic's AI model) working under the direction of
Deklan Webster.
-/

open Set Filter Function Topology TopologicalSpace
open TopologyByExample TopologyByExample.OpenProblems
open TopologyByExample.OpenProblems.HoustonAndNadlerContinua

namespace TopologyByExample.OpenProblems.Resolved.TbeOp0492

/-! ### Walks on finite paths -/

/-- Adjacent (possibly equal) vertices of a path. -/
def Adj (a b : ℕ) : Prop := a ≤ b + 1 ∧ b ≤ a + 1

/-- An epimorphism from the path with vertices `0, …, m` onto the one with `0, …, n`. -/
structure Epi (m n : ℕ) (f : ℕ → ℕ) : Prop where
  le : ∀ i ≤ m, f i ≤ n
  surj : ∀ v ≤ n, ∃ i ≤ m, f i = v
  adj : ∀ i ≤ m, ∀ j ≤ m, Adj i j → Adj (f i) (f j)

lemma Epi.comp {l m n : ℕ} {f g : ℕ → ℕ} (hg : Epi m n g) (hf : Epi l m f) :
    Epi l n (g ∘ f) where
  le i hi := hg.le _ (hf.le i hi)
  surj v hv := by
    obtain ⟨j, hj, rfl⟩ := hg.surj v hv
    obtain ⟨i, hi, rfl⟩ := hf.surj j hj
    exact ⟨i, hi, rfl⟩
  adj i hi j hj h := hg.adj _ (hf.le i hi) _ (hf.le j hj) (hf.adj i hi j hj h)

lemma Epi.id (m : ℕ) : Epi m m id :=
  ⟨fun _ h ↦ h, fun v hv ↦ ⟨v, hv, rfl⟩, fun _ _ _ _ h ↦ h⟩

/-- A step in the fibre product of `f` and `g`, inside the box `[0, m] × [0, n]`. -/
def Step (f g : ℕ → ℕ) (m n : ℕ) (u v : ℕ × ℕ) : Prop :=
  v.1 ≤ m ∧ v.2 ≤ n ∧ f v.1 = g v.2 ∧ Adj u.1 v.1 ∧ Adj u.2 v.2

/-- A vertex of the fibre product. -/
def Good (f g : ℕ → ℕ) (m n : ℕ) (u : ℕ × ℕ) : Prop := u.1 ≤ m ∧ u.2 ≤ n ∧ f u.1 = g u.2

/-- Connectivity in the fibre product. -/
abbrev Reach (f g : ℕ → ℕ) (m n : ℕ) : ℕ × ℕ → ℕ × ℕ → Prop :=
  Relation.ReflTransGen (Step f g m n)

lemma reach_good {f g m n u v} (h : Reach f g m n u v) (hu : Good f g m n u) :
    Good f g m n v := by
  induction h with
  | refl => exact hu
  | tail _ h _ => exact ⟨h.1, h.2.1, h.2.2.1⟩

lemma reach_symm {f g m n u v} (h : Reach f g m n u v) (hu : Good f g m n u) :
    Reach f g m n v u := by
  induction h with
  | refl => exact .refl
  | @tail b c hab hbc ih =>
    have hb := reach_good hab hu
    exact .head ⟨hb.1, hb.2.1, hb.2.2, ⟨hbc.2.2.2.1.2, hbc.2.2.2.1.1⟩,
      ⟨hbc.2.2.2.2.2, hbc.2.2.2.2.1⟩⟩ ih

/-! ### Discrete mountain climbing -/

/-- The neighbours of a vertex of the path with vertices `0, …, l`. -/
def nbr (l : ℕ) (i : Fin (l + 1)) : Finset (Fin (l + 1)) :=
  Finset.univ.filter fun j ↦ i.val + 1 = j.val ∨ j.val + 1 = i.val

/-- The neighbours at which `h` goes up. -/
def up (l : ℕ) (h : ℕ → ℕ) (i : Fin (l + 1)) : Finset (Fin (l + 1)) :=
  (nbr l i).filter fun j ↦ h j.val = h i.val + 1

/-- The neighbours at which `h` goes down. -/
def dn (l : ℕ) (h : ℕ → ℕ) (i : Fin (l + 1)) : Finset (Fin (l + 1)) :=
  (nbr l i).filter fun j ↦ h j.val + 1 = h i.val

lemma card_nbr (l : ℕ) (hl : 0 < l) (i : Fin (l + 1)) :
    (nbr l i).card = if i.val = 0 ∨ i.val = l then 1 else 2 := by
  have hi := i.isLt
  split_ifs with h
  · rw [Finset.card_eq_one]
    rcases h with h | h
    · refine ⟨⟨1, by omega⟩, ?_⟩
      ext j
      simp only [nbr, Finset.mem_filter, Finset.mem_univ, true_and, Finset.mem_singleton,
        Fin.ext_iff]
      omega
    · refine ⟨⟨l - 1, by omega⟩, ?_⟩
      ext j
      have := j.isLt
      simp only [nbr, Finset.mem_filter, Finset.mem_univ, true_and, Finset.mem_singleton,
        Fin.ext_iff]
      omega
  · rw [Finset.card_eq_two]
    refine ⟨⟨i.val - 1, by omega⟩, ⟨i.val + 1, by omega⟩, ?_, ?_⟩
    · simp only [ne_eq, Fin.ext_iff]; omega
    · ext j
      simp only [nbr, Finset.mem_filter, Finset.mem_univ, true_and, Finset.mem_insert,
        Finset.mem_singleton, Fin.ext_iff]
      omega

lemma card_up_add_card_dn (l : ℕ) (h : ℕ → ℕ)
    (hh : ∀ i < l, h (i + 1) = h i + 1 ∨ h i = h (i + 1) + 1) (i : Fin (l + 1)) :
    (up l h i).card + (dn l h i).card = (nbr l i).card := by
  have e : dn l h i = (nbr l i).filter fun j ↦ ¬ h j.val = h i.val + 1 := by
    apply Finset.filter_congr
    intro j hj
    simp only [nbr, Finset.mem_filter, Finset.mem_univ, true_and] at hj
    have hjl := j.isLt
    rcases hj with hj | hj
    · have := hh i.val (by omega)
      rw [hj] at this
      omega
    · have := hh j.val (by have := i.isLt; omega)
      rw [hj] at this
      omega
  rw [e]
  exact Finset.card_filter_add_card_filter_not _

lemma climb_strict (f g : ℕ → ℕ) (m n k : ℕ) (hk : 0 < k)
    (hf : ∀ i < m, f (i + 1) = f i + 1 ∨ f i = f (i + 1) + 1)
    (hg : ∀ i < n, g (i + 1) = g i + 1 ∨ g i = g (i + 1) + 1)
    (f0 : f 0 = 0) (fm : f m = k) (g0 : g 0 = 0) (gn : g n = k)
    (fk : ∀ i ≤ m, f i ≤ k) (gk : ∀ i ≤ n, g i ≤ k) :
    Reach f g m n (0, 0) (m, n) := by
  classical
  have hm : 0 < m := by
    rcases Nat.eq_zero_or_pos m with h | h
    · rw [h, f0] at fm; omega
    · exact h
  have hn : 0 < n := by
    rcases Nat.eq_zero_or_pos n with h | h
    · rw [h, g0] at gn; omega
    · exact h
  let H : SimpleGraph (Fin (m + 1) × Fin (n + 1)) :=
    { Adj := fun u v ↦ f u.1.val = g u.2.val ∧ f v.1.val = g v.2.val ∧
        (u.1.val + 1 = v.1.val ∨ v.1.val + 1 = u.1.val) ∧
        (u.2.val + 1 = v.2.val ∨ v.2.val + 1 = u.2.val)
      symm := ⟨fun u v h ↦ ⟨h.2.1, h.1, h.2.2.1.symm, h.2.2.2.symm⟩⟩
      loopless := ⟨fun u h ↦ by have := h.2.2.1; omega⟩ }
  have hdeg : ∀ u : Fin (m + 1) × Fin (n + 1), f u.1.val = g u.2.val →
      H.degree u = (up m f u.1).card * (up n g u.2).card +
        (dn m f u.1).card * (dn n g u.2).card := by
    intro u hu
    have e : H.neighborFinset u = (up m f u.1 ×ˢ up n g u.2) ∪ (dn m f u.1 ×ˢ dn n g u.2) := by
      ext v
      rw [SimpleGraph.mem_neighborFinset]
      simp only [H, up, dn, nbr, Finset.mem_union, Finset.mem_product, Finset.mem_filter,
        Finset.mem_univ, true_and]
      constructor
      · rintro ⟨_, h2, h3, h4⟩
        have : f v.1.val = f u.1.val + 1 ∨ f v.1.val + 1 = f u.1.val := by
          have hv := v.1.isLt
          rcases h3 with h3 | h3
          · have := hf u.1.val (by omega)
            rw [h3] at this
            omega
          · have := hf v.1.val (by have := u.1.isLt; omega)
            rw [h3] at this
            omega
        rcases this with h | h
        · exact Or.inl ⟨⟨h3, h⟩, h4, by omega⟩
        · exact Or.inr ⟨⟨h3, h⟩, h4, by omega⟩
      · rintro (⟨⟨h1, h2⟩, h3, h4⟩ | ⟨⟨h1, h2⟩, h3, h4⟩)
        · exact ⟨hu, by omega, h1, h3⟩
        · exact ⟨hu, by omega, h1, h3⟩
    rw [← SimpleGraph.card_neighborFinset_eq_degree, e, Finset.card_union_of_disjoint,
      Finset.card_product, Finset.card_product]
    rw [Finset.disjoint_left]
    intro v h1 h2
    simp only [up, dn, Finset.mem_product, Finset.mem_filter] at h1 h2
    have := h1.1.2
    have := h2.1.2
    omega
  have hodd : ∀ u : Fin (m + 1) × Fin (n + 1), Odd (H.degree u) →
      (u.1.val = 0 ∧ u.2.val = 0) ∨ (u.1.val = m ∧ u.2.val = n) := by
    intro u hu
    have hfg : f u.1.val = g u.2.val := by
      by_contra h
      have : H.degree u = 0 := by
        rw [← SimpleGraph.card_neighborFinset_eq_degree, Finset.card_eq_zero,
          Finset.eq_empty_iff_forall_notMem]
        intro v hv
        rw [SimpleGraph.mem_neighborFinset] at hv
        exact h hv.1
      rw [this] at hu
      exact Nat.not_odd_zero hu
    rw [hdeg u hfg] at hu
    have h1 := card_up_add_card_dn m f hf u.1
    have h2 := card_up_add_card_dn n g hg u.2
    rw [card_nbr m hm] at h1
    rw [card_nbr n hn] at h2
    have z1 : f u.1.val = 0 → (dn m f u.1).card = 0 := by
      intro h
      rw [Finset.card_eq_zero]
      exact Finset.filter_eq_empty_iff.2 fun j _ ↦ by omega
    have z2 : g u.2.val = 0 → (dn n g u.2).card = 0 := by
      intro h
      rw [Finset.card_eq_zero]
      exact Finset.filter_eq_empty_iff.2 fun j _ ↦ by omega
    have w1 : f u.1.val = k → (up m f u.1).card = 0 := by
      intro h
      rw [Finset.card_eq_zero]
      exact Finset.filter_eq_empty_iff.2 fun j _ ↦ by
        have := fk j.val (by omega)
        omega
    have w2 : g u.2.val = k → (up n g u.2).card = 0 := by
      intro h
      rw [Finset.card_eq_zero]
      exact Finset.filter_eq_empty_iff.2 fun j _ ↦ by
        have := gk j.val (by omega)
        omega
    have e1 : u.1.val = 0 ∨ u.1.val = m → f u.1.val = 0 ∨ f u.1.val = k := by
      rintro (h | h) <;> rw [h]
      · exact Or.inl f0
      · exact Or.inr fm
    have e2 : u.2.val = 0 ∨ u.2.val = n → g u.2.val = 0 ∨ g u.2.val = k := by
      rintro (h | h) <;> rw [h]
      · exact Or.inl g0
      · exact Or.inr gn
    by_cases c1 : u.1.val = 0 ∨ u.1.val = m
    · by_cases c2 : u.2.val = 0 ∨ u.2.val = n
      · rcases c1 with c1 | c1 <;> rcases c2 with c2 | c2
        · exact Or.inl ⟨c1, c2⟩
        · rw [c1, c2, f0, gn] at hfg; omega
        · rw [c1, c2, fm, g0] at hfg; omega
        · exact Or.inr ⟨c1, c2⟩
      · rw [ite_eq_right c2] at h2
        rw [ite_eq_left c1] at h1
        rcases e1 c1 with h | h
        · rw [z1 h] at hu
          rw [z2 (hfg ▸ h), add_zero] at h2
          rw [h2, Nat.zero_mul, add_zero] at hu
          exact absurd hu (by rw [Nat.not_odd_iff_even]; exact even_two.mul_left _)
        · rw [w1 h] at hu
          rw [w2 (hfg ▸ h), zero_add] at h2
          rw [h2, Nat.zero_mul, zero_add] at hu
          exact absurd hu (by rw [Nat.not_odd_iff_even]; exact even_two.mul_left _)
    · rw [ite_eq_right c1] at h1
      by_cases c2 : u.2.val = 0 ∨ u.2.val = n
      · rw [ite_eq_left c2] at h2
        rcases e2 c2 with h | h
        · rw [z2 h] at hu
          rw [z1 (hfg.trans h), add_zero] at h1
          rw [h1, Nat.mul_zero, add_zero] at hu
          exact absurd hu (by rw [Nat.not_odd_iff_even]; exact even_two.mul_right _)
        · rw [w2 h] at hu
          rw [w1 (hfg.trans h), zero_add] at h1
          rw [h1, Nat.mul_zero, zero_add] at hu
          exact absurd hu (by rw [Nat.not_odd_iff_even]; exact even_two.mul_right _)
      · rw [ite_eq_right c2] at h2
        have ha : (up m f u.1).card ≤ 2 := by omega
        have hb : (up n g u.2).card ≤ 2 := by omega
        have ha' : (dn m f u.1).card = 2 - (up m f u.1).card := by omega
        have hb' : (dn n g u.2).card = 2 - (up n g u.2).card := by omega
        rw [ha', hb'] at hu
        generalize (up m f u.1).card = a at ha hu
        generalize (up n g u.2).card = b at hb hu
        interval_cases a <;> interval_cases b <;> exact absurd hu (by decide)
  let u0 : Fin (m + 1) × Fin (n + 1) := (0, 0)
  let H' : SimpleGraph (Fin (m + 1) × Fin (n + 1)) :=
    { Adj := fun u v ↦ H.Adj u v ∧ H.Reachable u0 u
      symm := ⟨fun u v h ↦ ⟨h.1.symm, h.2.trans h.1.reachable⟩⟩
      loopless := ⟨fun u h ↦ H.irrefl h.1⟩ }
  have hd' : ∀ u, H.Reachable u0 u → H'.degree u = H.degree u := by
    intro u hu
    rw [← SimpleGraph.card_neighborFinset_eq_degree, ← SimpleGraph.card_neighborFinset_eq_degree]
    congr 1
    ext v
    rw [SimpleGraph.mem_neighborFinset, SimpleGraph.mem_neighborFinset]
    exact ⟨fun h ↦ h.1, fun h ↦ ⟨h, hu⟩⟩
  have h00 : Odd (H.degree u0) := by
    have hfg : f u0.1.val = g u0.2.val := f0.trans g0.symm
    have h1 := card_up_add_card_dn m f hf u0.1
    have h2 := card_up_add_card_dn n g hg u0.2
    rw [card_nbr m hm, ite_eq_left (Or.inl (by rfl))] at h1
    rw [card_nbr n hn, ite_eq_left (Or.inl (by rfl))] at h2
    have z1 : (dn m f u0.1).card = 0 := by
      rw [Finset.card_eq_zero]
      exact Finset.filter_eq_empty_iff.2 fun j _ ↦ by
        change ¬ f j.val + 1 = f 0
        omega
    have z2 : (dn n g u0.2).card = 0 := by
      rw [Finset.card_eq_zero]
      exact Finset.filter_eq_empty_iff.2 fun j _ ↦ by
        change ¬ g j.val + 1 = g 0
        omega
    have a1 : (up m f u0.1).card = 1 := by omega
    have a2 : (up n g u0.2).card = 1 := by omega
    rw [hdeg u0 hfg, a1, a2, z1, z2]
    exact odd_one
  obtain ⟨w, hwne, hw⟩ := H'.exists_ne_odd_degree_of_exists_odd_degree u0
    (by rwa [hd' u0 (.refl _)])
  have hwr : H.Reachable u0 w := by
    obtain ⟨v, hv⟩ := (H'.degree_pos_iff_exists_adj w).1 hw.pos
    exact hv.2
  rw [hd' w hwr] at hw
  have hwmn : w.1.val = m ∧ w.2.val = n := by
    rcases hodd w hw with h | h
    · exact absurd (Prod.ext (Fin.ext h.1) (Fin.ext h.2) : w = u0) hwne
    · exact h
  have key : ∀ v, H.Reachable u0 v → Reach f g m n (0, 0) (v.1.val, v.2.val) := by
    intro v hv
    rw [SimpleGraph.reachable_iff_reflTransGen] at hv
    induction hv with
    | refl => exact .refl
    | @tail b c _ h ih =>
      refine ih.tail ⟨by omega, by omega, h.2.1, ?_, ?_⟩
      · have := h.2.2.1
        constructor <;> dsimp only <;> omega
      · have := h.2.2.2
        constructor <;> dsimp only <;> omega
  have := key w hwr
  rwa [hwmn.1, hwmn.2] at this

/-- Deleting a repeated value from a walk. -/
def cut (f : ℕ → ℕ) (t i : ℕ) : ℕ := if i ≤ t then f i else f (i + 1)

lemma reach_of_cut (f g : ℕ → ℕ) (m n t : ℕ) (htm : t < m) (ht : f (t + 1) = f t)
    {u v : ℕ × ℕ} (h : Reach (cut f t) g (m - 1) n u v)
    (hu : Good (cut f t) g (m - 1) n u) :
    Reach f g m n (if u.1 ≤ t then u.1 else u.1 + 1, u.2)
      (if v.1 ≤ t then v.1 else v.1 + 1, v.2) := by
  induction h with
  | refl => exact .refl
  | @tail b c hab hbc ih =>
    have hb := reach_good hab hu
    obtain ⟨c1, c2, c3, c4, c5⟩ := hbc
    have hc : f (if c.1 ≤ t then c.1 else c.1 + 1) = g c.2 := by
      rw [← c3, cut]; split_ifs <;> rfl
    have hbg : f (if b.1 ≤ t then b.1 else b.1 + 1) = g b.2 := by
      rw [← hb.2.2, cut]; split_ifs <;> rfl
    have hcm : (if c.1 ≤ t then c.1 else c.1 + 1) ≤ m := by split_ifs <;> omega
    have c4' := c4
    unfold Adj at c4'
    by_cases h1 : b.1 ≤ t ∧ ¬ c.1 ≤ t
    · have hbt : b.1 = t := by omega
      have hct : c.1 = t + 1 := by omega
      have hmid : Step f g m n (if b.1 ≤ t then b.1 else b.1 + 1, b.2) (t + 1, b.2) := by
        rw [ite_eq_left h1.1] at hbg ⊢
        refine ⟨by omega, hb.2.1, ?_, ⟨by dsimp only; omega, by dsimp only; omega⟩,
          ⟨by dsimp only; omega, by dsimp only; omega⟩⟩
        dsimp only
        rw [ht, ← hbt]; exact hbg
      refine (ih.tail hmid).tail ⟨hcm, c2, hc, ?_, c5⟩
      rw [ite_eq_right h1.2]
      constructor <;> dsimp only <;> omega
    · by_cases h2 : ¬ b.1 ≤ t ∧ c.1 ≤ t
      · have hbt : b.1 = t + 1 := by omega
        have hct : c.1 = t := by omega
        have hmid : Step f g m n (if b.1 ≤ t then b.1 else b.1 + 1, b.2) (t + 1, c.2) := by
          rw [ite_eq_right h2.1]
          refine ⟨by omega, c2, ?_, ⟨by dsimp only; omega, by dsimp only; omega⟩, c5⟩
          dsimp only
          rw [ht, ← hct, ← c3, cut, ite_eq_left h2.2]
        refine (ih.tail hmid).tail ⟨hcm, c2, hc, ?_, ⟨Nat.le_succ _, Nat.le_succ _⟩⟩
        rw [ite_eq_left h2.2]
        constructor <;> dsimp only <;> omega
      · refine ih.tail ⟨hcm, c2, hc, ?_, c5⟩
        constructor <;> dsimp only <;> split_ifs <;> omega

lemma reach_swap {f g m n u v} (h : Reach f g m n u v) : Reach g f n m u.swap v.swap := by
  induction h with
  | refl => exact .refl
  | tail _ h ih =>
    exact ih.tail ⟨h.2.1, h.1, h.2.2.1.symm, h.2.2.2.2, h.2.2.2.1⟩

lemma climb_cut (f g : ℕ → ℕ) (m n k t : ℕ) (htm : t < m) (ht : f (t + 1) = f t)
    (hf : ∀ i < m, Adj (f i) (f (i + 1))) (f0 : f 0 = 0) (fm : f m = k) (g0 : g 0 = 0)
    (gn : g n = k) (fk : ∀ i ≤ m, f i ≤ k)
    (ih : (∀ i < m - 1, Adj (cut f t i) (cut f t (i + 1))) → cut f t 0 = 0 →
      cut f t (m - 1) = k → (∀ i ≤ m - 1, cut f t i ≤ k) →
      Reach (cut f t) g (m - 1) n (0, 0) (m - 1, n)) :
    Reach f g m n (0, 0) (m, n) := by
  have h := ih (by
      intro i hi
      unfold cut
      split_ifs with h1 h2 h2
      · exact hf i (by omega)
      · have e : i = t := by omega
        subst e
        rw [← ht]
        exact hf (i + 1) (by omega)
      · omega
      · exact hf (i + 1) (by omega))
    (by simp [cut, f0])
    (by
      unfold cut
      split_ifs with h
      · have e : m = t + 1 := by omega
        rw [← fm, e, ht]
        rfl
      · rw [← fm]; congr 1; omega)
    (by
      intro i hi
      unfold cut
      split_ifs
      · exact fk i (by omega)
      · exact fk (i + 1) (by omega))
  have h' := reach_of_cut f g m n t htm ht h ⟨Nat.zero_le _, Nat.zero_le _, by simp [cut, f0, g0]⟩
  simp only [Nat.zero_le, ite_eq_left] at h'
  split_ifs at h' with c
  · have e : m = t + 1 := by omega
    refine h'.tail ⟨le_rfl, le_rfl, fm.trans gn.symm, ?_, ⟨Nat.le_succ _, Nat.le_succ _⟩⟩
    constructor <;> dsimp only <;> omega
  · rwa [show m - 1 + 1 = m by omega] at h'

lemma climb (k s : ℕ) : ∀ (f g : ℕ → ℕ) (m n : ℕ), m + n = s →
    (∀ i < m, Adj (f i) (f (i + 1))) → (∀ i < n, Adj (g i) (g (i + 1))) →
    f 0 = 0 → f m = k → g 0 = 0 → g n = k → (∀ i ≤ m, f i ≤ k) → (∀ i ≤ n, g i ≤ k) →
    Reach f g m n (0, 0) (m, n) := by
  induction s using Nat.strong_induction_on with
  | _ s IH =>
    intro f g m n hs hf hg f0 fm g0 gn fk gk
    by_cases cf : ∃ t < m, f (t + 1) = f t
    · obtain ⟨t, htm, ht⟩ := cf
      exact climb_cut f g m n k t htm ht hf f0 fm g0 gn fk fun a b c d ↦
        IH (m - 1 + n) (by omega) _ _ _ _ rfl a hg b c g0 gn d gk
    by_cases cg : ∃ t < n, g (t + 1) = g t
    · obtain ⟨t, htn, ht⟩ := cg
      have := climb_cut g f n m k t htn ht hg g0 gn f0 fm gk fun a b c d ↦
        IH (n - 1 + m) (by omega) _ _ _ _ rfl a hf b c f0 fm d fk
      exact reach_swap this
    have sf : ∀ i < m, f (i + 1) = f i + 1 ∨ f i = f (i + 1) + 1 := by
      intro i hi
      have h1 := hf i hi
      have h2 : f (i + 1) ≠ f i := fun h ↦ cf ⟨i, hi, h⟩
      unfold Adj at h1
      omega
    have sg : ∀ i < n, g (i + 1) = g i + 1 ∨ g i = g (i + 1) + 1 := by
      intro i hi
      have h1 := hg i hi
      have h2 : g (i + 1) ≠ g i := fun h ↦ cg ⟨i, hi, h⟩
      unfold Adj at h1
      omega
    rcases Nat.eq_zero_or_pos k with hk | hk
    · have hm : m = 0 := by
        by_contra h
        have := sf 0 (by omega)
        have := fk 0 (by omega)
        have := fk (0 + 1) (by omega)
        omega
      have hn : n = 0 := by
        by_contra h
        have := sg 0 (by omega)
        have := gk 0 (by omega)
        have := gk (0 + 1) (by omega)
        omega
      subst hm hn
      exact .refl
    · exact climb_strict f g m n k hk sf sg f0 fm g0 gn fk gk

/-! ### Amalgamation -/

lemma reach_map {f g f' g' : ℕ → ℕ} {m n m' n' : ℕ} (φ ψ : ℕ → ℕ)
    (hφ : ∀ i j, Adj i j → Adj (φ i) (φ j)) (hψ : ∀ i j, Adj i j → Adj (ψ i) (ψ j))
    (bφ : ∀ i ≤ m', φ i ≤ m) (bψ : ∀ i ≤ n', ψ i ≤ n)
    (ef : ∀ i ≤ m', f' i = f (φ i)) (eg : ∀ i ≤ n', g' i = g (ψ i))
    {u v : ℕ × ℕ} (h : Reach f' g' m' n' u v) :
    Reach f g m n (φ u.1, ψ u.2) (φ v.1, ψ v.2) := by
  induction h with
  | refl => exact .refl
  | tail _ h ih =>
    obtain ⟨h1, h2, h3, h4, h5⟩ := h
    exact ih.tail ⟨bφ _ h1, bψ _ h2, by rwa [ef _ h1, eg _ h2] at h3, hφ _ _ h4, hψ _ _ h5⟩

/-- The unit-speed parametrisation of the segment from `a` to `b`. -/
def seg (a b i : ℕ) : ℕ := if a ≤ b then a + i else a - i

lemma seg_adj (a b i j : ℕ) (h : Adj i j) : Adj (seg a b i) (seg a b j) := by
  unfold seg Adj at *
  split_ifs <;> omega

lemma seg_le {a b m i : ℕ} (ha : a ≤ m) (hb : b ≤ m) (hi : i ≤ a - b + (b - a)) :
    seg a b i ≤ m := by
  unfold seg at *
  split_ifs <;> omega

lemma seg_zero (a b : ℕ) : seg a b 0 = a := by simp [seg]

lemma seg_end (a b : ℕ) : seg a b (a - b + (b - a)) = b := by
  unfold seg
  split_ifs <;> omega

lemma adj_succ (i : ℕ) : Adj i (i + 1) := ⟨by omega, le_rfl⟩

lemma climb_between {f g : ℕ → ℕ} {m n k : ℕ}
    (hf : ∀ i ≤ m, ∀ j ≤ m, Adj i j → Adj (f i) (f j))
    (hg : ∀ i ≤ n, ∀ j ≤ n, Adj i j → Adj (g i) (g j))
    (fk : ∀ i ≤ m, f i ≤ k) (gk : ∀ i ≤ n, g i ≤ k)
    {b0 b1 c0 c1 : ℕ} (hb0 : b0 ≤ m) (hb1 : b1 ≤ m) (hc0 : c0 ≤ n) (hc1 : c1 ≤ n)
    (f0 : f b0 = 0) (f1 : f b1 = k) (g0 : g c0 = 0) (g1 : g c1 = k) :
    Reach f g m n (b0, c0) (b1, c1) := by
  have h := climb k _ (f ∘ seg b0 b1) (g ∘ seg c0 c1) (b0 - b1 + (b1 - b0))
    (c0 - c1 + (c1 - c0)) rfl
    (fun i hi ↦ hf _ (seg_le hb0 hb1 hi.le) _ (seg_le hb0 hb1 hi) (seg_adj _ _ _ _ (adj_succ i)))
    (fun i hi ↦ hg _ (seg_le hc0 hc1 hi.le) _ (seg_le hc0 hc1 hi) (seg_adj _ _ _ _ (adj_succ i)))
    (by simp [seg_zero, f0]) (by simp [seg_end, f1]) (by simp [seg_zero, g0])
    (by simp [seg_end, g1]) (fun i hi ↦ fk _ (seg_le hb0 hb1 hi))
    (fun i hi ↦ gk _ (seg_le hc0 hc1 hi))
  have := reach_map (f := f) (g := g) (m := m) (n := n) (seg b0 b1) (seg c0 c1) (seg_adj _ _)
    (seg_adj _ _) (fun i hi ↦ seg_le hb0 hb1 hi) (fun i hi ↦ seg_le hc0 hc1 hi)
    (fun _ _ ↦ rfl) (fun _ _ ↦ rfl) h
  simpa only [seg_zero, seg_end] using this

lemma reach_exit {f g : ℕ → ℕ} {M n d : ℕ} {u v : ℕ × ℕ} (h : Reach f g M n u v)
    (hu : Good f g d n u) (hv : d ≤ v.1) : ∃ c, Reach f g d n u (d, c) := by
  induction h using Relation.ReflTransGen.head_induction_on with
  | refl =>
    have : v.1 = d := le_antisymm hu.1 hv
    exact ⟨v.2, by rw [← this]⟩
  | @head a b hab _ ih =>
    by_cases ha : a.1 = d
    · exact ⟨a.2, by rw [← ha]⟩
    have hs : Step f g d n a b := by
      refine ⟨?_, hab.2⟩
      have := hab.2.2.2.1.2
      have := hu.1
      omega
    obtain ⟨c, hc⟩ := ih ⟨hs.1, hs.2.1, hs.2.2.1⟩
    exact ⟨c, .head hs hc⟩

lemma climb_extend {f g : ℕ → ℕ} {m n k : ℕ}
    (hf : ∀ i ≤ m, ∀ j ≤ m, Adj i j → Adj (f i) (f j))
    (hg : ∀ i ≤ n, ∀ j ≤ n, Adj i j → Adj (g i) (g j))
    (fk : ∀ i ≤ m, f i ≤ k) (gk : ∀ i ≤ n, g i ≤ k)
    {b1 c0 c1 : ℕ} (hb1 : b1 ≤ m) (hc0 : c0 ≤ n) (hc1 : c1 ≤ n)
    (f1 : f b1 = k) (g0 : g c0 = 0) (g1 : g c1 = k) {b : ℕ} (hb : b ≤ m) :
    ∃ c, Reach f g m n (b1, c1) (b, c) := by
  obtain ⟨d, hd⟩ : ∃ d, d = (b1 - b + (b - b1)) := ⟨_, rfl⟩
  let w : ℕ → ℕ := fun i ↦ if i ≤ d then f (seg b1 b i) else f b - (i - d)
  have hsd : seg b1 b d = b := by rw [hd, seg_end]
  have sle : ∀ i ≤ d, seg b1 b i ≤ m := fun i hi ↦ seg_le hb1 hb (hd ▸ hi)
  have wadj : ∀ i, Adj i (i + 1) → i < d + f b → Adj (w i) (w (i + 1)) := by
    intro i _ _
    dsimp only [w]
    split_ifs with h1 h2 h2
    · exact hf _ (sle _ h1) _ (sle _ h2) (seg_adj _ _ _ _ (adj_succ i))
    · have e : i = d := by omega
      rw [e, hsd, show d + 1 - d = 1 by omega]
      unfold Adj; omega
    · omega
    · unfold Adj; omega
  have wk : ∀ i, i ≤ d + f b → w i ≤ k := by
    intro i _
    dsimp only [w]
    split_ifs with h
    · exact fk _ (sle _ h)
    · have := fk b hb; omega
  have wend : w (d + f b) = 0 := by
    dsimp only [w]
    split_ifs with h
    · have e : f b = 0 := by omega
      rw [e, add_zero, hsd, e]
    · omega
  have w0 : w 0 = k := by simp [w, seg_zero, f1]
  have wwalk : ∀ i ≤ d + f b, ∀ j ≤ d + f b, Adj i j → Adj (w i) (w j) := by
    intro i hi j hj hij
    have : j = i ∨ j = i + 1 ∨ i = j + 1 := by unfold Adj at hij; omega
    rcases this with rfl | rfl | rfl
    · exact ⟨Nat.le_succ _, Nat.le_succ _⟩
    · exact wadj i (adj_succ i) (by omega)
    · have := wadj j (adj_succ j) (by omega)
      exact ⟨this.2, this.1⟩
  have h := climb_between (f := w) (g := g) (m := d + f b) (n := n) (k := k) wwalk hg wk gk
    (b0 := d + f b) (b1 := 0) (c0 := c0) (c1 := c1) le_rfl (Nat.zero_le _) hc0 hc1 wend w0 g0 g1
  have h' := reach_symm h ⟨le_rfl, hc0, by rw [wend, g0]⟩
  obtain ⟨c, hc⟩ := reach_exit (d := d) h' ⟨Nat.zero_le _, hc1, by rw [w0, g1]⟩
    (Nat.le_add_right _ _)
  have := reach_map (f := f) (g := g) (m := m) (n := n) (seg b1 b) id (seg_adj _ _)
    (fun _ _ h ↦ h) sle (fun _ h ↦ h) (fun i hi ↦ by simp [w, hi]) (fun _ _ ↦ rfl) hc
  exact ⟨c, by simpa only [seg_zero, hsd, id_eq] using this⟩

/-- A walk in the fibre product from `u` to `v` which visits all of `S`. -/
def Tour (f g : ℕ → ℕ) (m n : ℕ) (u v : ℕ × ℕ) (S : List (ℕ × ℕ)) : Prop :=
  ∃ M : ℕ, ∃ w : ℕ → ℕ × ℕ, w 0 = u ∧ w M = v ∧ (∀ i < M, Step f g m n (w i) (w (i + 1))) ∧
    ∀ s ∈ S, ∃ i ≤ M, w i = s

lemma Tour.trans {f g m n u v x S T} (h : Tour f g m n u v S) (h' : Tour f g m n v x T) :
    Tour f g m n u x (S ++ T) := by
  obtain ⟨M, w, w0, wM, ws, wS⟩ := h
  obtain ⟨M', w', w0', wM', ws', wS'⟩ := h'
  let z : ℕ → ℕ × ℕ := fun i ↦ if i ≤ M then w i else w' (i - M)
  have zr : ∀ j, z (M + j) = w' j := by
    intro j
    dsimp only [z]
    split_ifs with h
    · have e : j = 0 := by omega
      rw [e, add_zero, wM, w0']
    · congr 1; omega
  refine ⟨M + M', z, by simp [z, w0], by rw [zr, wM'], ?_, ?_⟩
  · intro i hi
    by_cases h : i < M
    · have e1 : z i = w i := ite_eq_left h.le
      have e2 : z (i + 1) = w (i + 1) := ite_eq_left h
      rw [e1, e2]
      exact ws i h
    · obtain ⟨j, rfl⟩ : ∃ j, i = M + j := ⟨i - M, by omega⟩
      rw [zr, add_assoc, zr]
      exact ws' j (by omega)
  · intro s hs
    rcases List.mem_append.1 hs with hs | hs
    · obtain ⟨i, hi, rfl⟩ := wS s hs
      exact ⟨i, by omega, ite_eq_left hi⟩
    · obtain ⟨i, hi, rfl⟩ := wS' s hs
      exact ⟨M + i, by omega, zr i⟩

lemma tour_of_reach {f g m n u v} (h : Reach f g m n u v) : Tour f g m n u v [v] := by
  induction h with
  | refl => exact ⟨0, fun _ ↦ u, rfl, rfl, fun i hi ↦ absurd hi (Nat.not_lt_zero i), by simp⟩
  | @tail b c _ h ih =>
    have one : Tour f g m n b c [c] := by
      refine ⟨1, fun i ↦ if i = 0 then b else c, rfl, rfl, ?_, ?_⟩
      · intro i hi
        obtain rfl : i = 0 := by omega
        exact h
      · simp only [List.mem_singleton, forall_eq]
        exact ⟨1, le_rfl, rfl⟩
    obtain ⟨M, w, w0, wM, ws, wS⟩ := ih.trans one
    exact ⟨M, w, w0, wM, ws, fun s hs ↦ wS s (List.mem_append_right _ hs)⟩

lemma tour_list {f g m n u} (hu : Good f g m n u) (S : List (ℕ × ℕ))
    (hS : ∀ s ∈ S, Reach f g m n u s) : Tour f g m n u u S := by
  induction S with
  | nil =>
    exact ⟨0, fun _ ↦ u, rfl, rfl, fun i hi ↦ absurd hi (Nat.not_lt_zero i), by simp⟩
  | cons s S ih =>
    have h := hS s (by simp)
    obtain ⟨M, w, w0, wM, ws, wS⟩ := ((tour_of_reach h).trans
      (tour_of_reach (reach_symm h hu))).trans (ih fun t ht ↦ hS t (List.mem_cons_of_mem _ ht))
    refine ⟨M, w, w0, wM, ws, fun t ht ↦ wS t ?_⟩
    rcases List.mem_cons.1 ht with rfl | ht
    · simp
    · simp [ht]

/-- Epimorphisms of finite paths amalgamate. -/
lemma amalgam {m n k : ℕ} {f g : ℕ → ℕ} (hf : Epi m k f) (hg : Epi n k g) :
    ∃ l p q, Epi l m p ∧ Epi l n q ∧ ∀ i ≤ l, f (p i) = g (q i) := by
  obtain ⟨b0, hb0, f0⟩ := hf.surj 0 (Nat.zero_le _)
  obtain ⟨b1, hb1, f1⟩ := hf.surj k le_rfl
  obtain ⟨c0, hc0, g0⟩ := hg.surj 0 (Nat.zero_le _)
  obtain ⟨c1, hc1, g1⟩ := hg.surj k le_rfl
  have hu : Good f g m n (b0, c0) := ⟨hb0, hc0, f0.trans g0.symm⟩
  have h01 : Reach f g m n (b0, c0) (b1, c1) :=
    climb_between hf.adj hg.adj hf.le hg.le hb0 hb1 hc0 hc1 f0 f1 g0 g1
  have A : ∀ b, ∃ c, b ≤ m → Reach f g m n (b0, c0) (b, c) := by
    intro b
    by_cases hb : b ≤ m
    · obtain ⟨c, hc⟩ := climb_extend hf.adj hg.adj hf.le hg.le hb1 hc0 hc1 f1 g0 g1 hb
      exact ⟨c, fun _ ↦ h01.trans hc⟩
    · exact ⟨0, fun h ↦ absurd h hb⟩
  have B : ∀ c, ∃ b, c ≤ n → Reach f g m n (b0, c0) (b, c) := by
    intro c
    by_cases hc : c ≤ n
    · obtain ⟨b, hb⟩ := climb_extend hg.adj hf.adj hg.le hf.le hc1 hb0 hb1 g1 f0 f1 hc
      exact ⟨b, fun _ ↦ h01.trans (reach_swap hb)⟩
    · exact ⟨0, fun h ↦ absurd h hc⟩
  choose cb hcb using A
  choose bc hbc using B
  obtain ⟨M, w, w0, -, ws, wS⟩ := tour_list hu
    ((List.range (m + 1)).map (fun b ↦ (b, cb b)) ++
      (List.range (n + 1)).map (fun c ↦ (bc c, c))) (by
      intro s hs
      rcases List.mem_append.1 hs with hs | hs <;>
        obtain ⟨x, hx, rfl⟩ := List.mem_map.1 hs <;> rw [List.mem_range] at hx
      · exact hcb x (by omega)
      · exact hbc x (by omega))
  have good : ∀ i ≤ M, Good f g m n (w i) := by
    intro i hi
    cases i with
    | zero => rwa [w0]
    | succ i =>
      have := ws i (by omega)
      exact ⟨this.1, this.2.1, this.2.2.1⟩
  have adj : ∀ i ≤ M, ∀ j ≤ M, Adj i j →
      Adj (w i).1 (w j).1 ∧ Adj (w i).2 (w j).2 := by
    intro i hi j hj hij
    have : j = i ∨ j = i + 1 ∨ i = j + 1 := by unfold Adj at hij; omega
    rcases this with rfl | rfl | rfl
    · exact ⟨⟨Nat.le_succ _, Nat.le_succ _⟩, ⟨Nat.le_succ _, Nat.le_succ _⟩⟩
    · exact (ws i (by omega)).2.2.2
    · have := (ws j (by omega)).2.2.2
      exact ⟨⟨this.1.2, this.1.1⟩, ⟨this.2.2, this.2.1⟩⟩
  refine ⟨M, fun i ↦ (w i).1, fun i ↦ (w i).2,
    ⟨fun i hi ↦ (good i hi).1, ?_, fun i hi j hj h ↦ (adj i hi j hj h).1⟩,
    ⟨fun i hi ↦ (good i hi).2.1, ?_, fun i hi j hj h ↦ (adj i hi j hj h).2⟩,
    fun i hi ↦ (good i hi).2.2⟩
  · intro v hv
    obtain ⟨i, hi, e⟩ := wS (v, cb v) (List.mem_append_left _
      (List.mem_map.2 ⟨v, List.mem_range.2 (by omega), rfl⟩))
    exact ⟨i, hi, by rw [e]⟩
  · intro v hv
    obtain ⟨i, hi, e⟩ := wS (bc v, v) (List.mem_append_right _
      (List.mem_map.2 ⟨v, List.mem_range.2 (by omega), rfl⟩))
    exact ⟨i, hi, by rw [e]⟩

/-! ### A generic inverse sequence of paths -/

lemma Epi.congr {m n : ℕ} {f g : ℕ → ℕ} (h : Epi m n f) (e : ∀ i ≤ m, f i = g i) : Epi m n g where
  le i hi := e i hi ▸ h.le i hi
  surj v hv := by
    obtain ⟨i, hi, hiv⟩ := h.surj v hv
    exact ⟨i, hi, (e i hi).symm.trans hiv⟩
  adj i hi j hj hij := e i hi ▸ e j hj ▸ h.adj i hi j hj hij

/-- The first `t + 1` levels of the sequence, with the projections from the top level. -/
structure Tower (t : ℕ) where
  size : ℕ → ℕ
  proj : ℕ → ℕ → ℕ
  epi : ∀ n ≤ t, Epi (size t) (size n) (proj n)
  self : proj t = id

/-- The vertex map coded by a natural number. -/
def code (c : ℕ) : List ℕ := (Encodable.decode (α := List ℕ) c).getD []

lemma next_level (t : ℕ) (T : Tower t) : ∃ l q, Epi l (T.size t) q ∧
    (Epi ((code t.unpair.2).length - 1) (T.size t.unpair.1) (fun i ↦ (code t.unpair.2).getD i 0) →
      ∃ p, Epi l ((code t.unpair.2).length - 1) p ∧
        ∀ i ≤ l, (code t.unpair.2).getD (p i) 0 = T.proj t.unpair.1 (q i)) := by
  by_cases h : Epi ((code t.unpair.2).length - 1) (T.size t.unpair.1)
      (fun i ↦ (code t.unpair.2).getD i 0)
  · obtain ⟨l, p, q, hp, hq, e⟩ := amalgam h (T.epi _ (Nat.unpair_left_le t))
    exact ⟨l, q, hq, fun _ ↦ ⟨p, hp, e⟩⟩
  · exact ⟨T.size t, id, Epi.id _, fun h' ↦ absurd h' h⟩

/-- Extend a tower by one level. -/
noncomputable def Tower.next {t : ℕ} (T : Tower t) : Tower (t + 1) where
  size := Function.update T.size (t + 1) (next_level t T).choose
  proj n := if n ≤ t then T.proj n ∘ (next_level t T).choose_spec.choose else id
  epi n hn := by
    have hq := (next_level t T).choose_spec.choose_spec.1
    rw [Function.update_self]
    by_cases h : n ≤ t
    · rw [ite_eq_left h, Function.update_of_ne (by omega)]
      exact (T.epi n h).comp hq
    · obtain rfl : n = t + 1 := by omega
      rw [ite_eq_right h, Function.update_self]
      exact Epi.id _
  self := ite_eq_right (by omega)

/-- The generic sequence. -/
noncomputable def tower : (t : ℕ) → Tower t
  | 0 => ⟨fun _ ↦ 2, fun _ ↦ id, fun _ _ ↦ Epi.id 2, rfl⟩
  | t + 1 => (tower t).next

/-- The last vertex of the path at level `n`. -/
noncomputable def sz (n : ℕ) : ℕ := (tower n).size n

/-- The bonding map from level `m` to level `n`. -/
noncomputable def pr (n m : ℕ) : ℕ → ℕ := (tower m).proj n

lemma size_stable {n m : ℕ} (h : n ≤ m) : (tower m).size n = sz n := by
  induction m, h using Nat.le_induction with
  | base => rfl
  | succ m h ih =>
    rw [← ih]
    exact Function.update_of_ne (by omega) _ _

lemma pr_epi {n m : ℕ} (h : n ≤ m) : Epi (sz m) (sz n) (pr n m) := by
  have := (tower m).epi n h
  rwa [size_stable h] at this

lemma pr_self (n : ℕ) : pr n n = id := (tower n).self

lemma pr_succ {n m : ℕ} (h : n ≤ m) : pr n (m + 1) = pr n m ∘ pr m (m + 1) := by
  have e : ∀ n ≤ m, pr n (m + 1) = pr n m ∘ (next_level m (tower m)).choose_spec.choose :=
    fun n hn ↦ ite_eq_left hn
  have e' : pr m (m + 1) = (next_level m (tower m)).choose_spec.choose := by
    rw [e m le_rfl, pr_self]
    rfl
  rw [e n h, e']

lemma pr_comp {n l m : ℕ} (h : n ≤ l) (h' : l ≤ m) : pr n m = pr n l ∘ pr l m := by
  induction m, h' using Nat.le_induction with
  | base => rw [pr_self]; rfl
  | succ m h' ih =>
    rw [pr_succ (h.trans h'), pr_succ h', ih]
    rfl

/-- Every epimorphism onto a level is eventually factored through. -/
lemma extend {n L : ℕ} {φ : ℕ → ℕ} (hφ : Epi L (sz n) φ) :
    ∃ m, n ≤ m ∧ ∃ ψ, Epi (sz m) L ψ ∧ ∀ i ≤ sz m, φ (ψ i) = pr n m i := by
  let l := (List.range (L + 1)).map φ
  obtain ⟨t, ht⟩ : ∃ t, t = Nat.pair n (Encodable.encode l) := ⟨_, rfl⟩
  have h1 : t.unpair.1 = n := by rw [ht, Nat.unpair_pair]
  have h2 : code t.unpair.2 = l := by rw [ht, Nat.unpair_pair, code, Encodable.encodek]; rfl
  have hnt : n ≤ t := h1 ▸ Nat.unpair_left_le t
  have hlen : l.length - 1 = L := by simp [l]
  have hget : ∀ i ≤ L, l.getD i 0 = φ i := by
    intro i hi
    have : i < L + 1 := by omega
    simp [l, this]
  have hsize : (tower t).size t.unpair.1 = sz n := by rw [h1, size_stable hnt]
  have hcond : Epi ((code t.unpair.2).length - 1) ((tower t).size t.unpair.1)
      (fun i ↦ (code t.unpair.2).getD i 0) := by
    rw [h2, hlen, hsize]
    exact hφ.congr fun i hi ↦ (hget i hi).symm
  have spec := (next_level t (tower t)).choose_spec.choose_spec
  have hl : sz (t + 1) = (next_level t (tower t)).choose := Function.update_self _ _ _
  have hpr : pr n (t + 1) = pr n t ∘ (next_level t (tower t)).choose_spec.choose :=
    ite_eq_left hnt
  generalize (next_level t (tower t)).choose_spec.choose = q at spec hpr
  generalize (next_level t (tower t)).choose = l' at spec hl
  obtain ⟨p, hp, e⟩ := spec.2 hcond
  rw [h2, hlen] at hp
  rw [h2] at e
  refine ⟨t + 1, by omega, p, hl ▸ hp, fun i hi ↦ ?_⟩
  rw [hl] at hi
  rw [← hget _ (hp.le i hi), e i hi, h1, hpr]
  rfl

/-! ### Lifting along walks -/

lemma walk_ivt {f : ℕ → ℕ} {M : ℕ} (hf : ∀ i ≤ M, ∀ j ≤ M, Adj i j → Adj (f i) (f j))
    {i j v : ℕ} (hij : i ≤ j) (hj : j ≤ M) (h1 : min (f i) (f j) ≤ v)
    (h2 : v ≤ max (f i) (f j)) : ∃ t, i ≤ t ∧ t ≤ j ∧ f t = v := by
  induction j, hij using Nat.le_induction with
  | base => exact ⟨i, le_rfl, le_rfl, by omega⟩
  | succ j hij ih =>
    by_cases h : min (f i) (f j) ≤ v ∧ v ≤ max (f i) (f j)
    · obtain ⟨t, a, b, c⟩ := ih (by omega) h.1 h.2
      exact ⟨t, a, by omega, c⟩
    · have := hf j (by omega) (j + 1) hj (adj_succ j)
      unfold Adj at this
      exact ⟨j + 1, by omega, le_rfl, by omega⟩

lemma lift_edge {q : ℕ → ℕ} {l m v : ℕ} (hq : Epi l m q) (hv : v + 1 ≤ m) :
    ∃ a ≤ l, ∃ b ≤ l, Adj a b ∧ q a = v ∧ q b = v + 1 := by
  classical
  obtain ⟨i, hi, qi⟩ := hq.surj v (by omega)
  obtain ⟨j, hj, qj⟩ := hq.surj (v + 1) hv
  have ex : ∃ s, s ≤ j - i + (i - j) ∧ q (seg j i s) ≤ v :=
    ⟨_, le_of_eq (by omega : j - i + (i - j) = j - i + (i - j)), by rw [seg_end, qi]⟩
  obtain ⟨hs, hq0⟩ := Nat.find_spec ex
  have s0 : Nat.find ex ≠ 0 := by
    intro h
    rw [h, seg_zero, qj] at hq0
    omega
  obtain ⟨t, ht⟩ := Nat.exists_eq_succ_of_ne_zero s0
  have hprev : ¬ q (seg j i t) ≤ v := fun h ↦
    Nat.find_min ex (ht ▸ Nat.lt_succ_self t) ⟨by omega, h⟩
  have h1 : seg j i t ≤ l := seg_le hj hi (by omega)
  have h2 : seg j i (t + 1) ≤ l := seg_le hj hi (by omega)
  have ha := seg_adj j i _ _ (adj_succ t)
  have hb := hq.adj _ h1 _ h2 ha
  rw [ht] at hq0
  simp only [Nat.succ_eq_add_one] at hq0
  unfold Adj at hb
  exact ⟨_, h2, _, h1, ⟨ha.2, ha.1⟩, by omega, by omega⟩

lemma lift_adj {q : ℕ → ℕ} {l m a b : ℕ} (hq : Epi l m q) (ha : a ≤ m) (hb : b ≤ m)
    (h : Adj a b) : ∃ a' ≤ l, ∃ b' ≤ l, Adj a' b' ∧ q a' = a ∧ q b' = b := by
  unfold Adj at h
  rcases (show b = a ∨ b = a + 1 ∨ a = b + 1 by omega) with rfl | rfl | rfl
  · obtain ⟨i, hi, e⟩ := hq.surj b hb
    exact ⟨i, hi, i, hi, ⟨Nat.le_succ _, Nat.le_succ _⟩, e, e⟩
  · exact lift_edge hq hb
  · obtain ⟨x, hx, y, hy, hxy, e1, e2⟩ := lift_edge hq ha
    exact ⟨y, hy, x, hx, ⟨hxy.2, hxy.1⟩, e2, e1⟩

lemma dep_choice {α : Type*} (P : ℕ → α → Prop) (R : ℕ → α → α → Prop) (a : α) (ha : P 0 a)
    (h : ∀ j x, P j x → ∃ y, P (j + 1) y ∧ R j x y) :
    ∃ v : ℕ → α, v 0 = a ∧ ∀ j, P j (v j) ∧ R j (v j) (v (j + 1)) := by
  choose nxt h1 h2 using h
  let w : (j : ℕ) → {x // P j x} := fun j ↦
    Nat.rec ⟨a, ha⟩ (fun j x ↦ ⟨nxt j x.val x.property, h1 j x.val x.property⟩) j
  exact ⟨fun j ↦ (w j).val, rfl, fun j ↦ ⟨(w j).property, h2 j _ _⟩⟩

/-! ### The limit of the sequence -/

/-- The threads of the inverse sequence. -/
def K : Set (ℕ → ℕ) := {x | (∀ n, x n ≤ sz n) ∧ ∀ n, x n = pr n (n + 1) (x (n + 1))}

lemma coh (x : K) {n m : ℕ} (h : n ≤ m) : x.val n = pr n m (x.val m) := by
  induction m, h using Nat.le_induction with
  | base => rw [pr_self]; rfl
  | succ m h ih =>
    rw [pr_comp h (Nat.le_succ m), ih, x.property.2 m]
    rfl

instance : CompactSpace K := by
  apply isCompact_iff_compactSpace.1
  have hc : IsClosed K := by
    have e : K = (⋂ n, (fun x : ℕ → ℕ ↦ x n) ⁻¹' Iic (sz n)) ∩
        ⋂ n, {x : ℕ → ℕ | x n = pr n (n + 1) (x (n + 1))} := by
      ext x
      simp [K]
    rw [e]
    refine IsClosed.inter (isClosed_iInter fun n ↦ ?_) (isClosed_iInter fun n ↦ ?_)
    · exact (isClosed_discrete _).preimage (continuous_apply n)
    · exact isClosed_eq (continuous_apply n)
        ((continuous_of_discreteTopology (f := pr n (n + 1))).comp (continuous_apply (n + 1)))
  exact (isCompact_univ_pi fun n ↦ (finite_Iic (sz n)).isCompact).of_isClosed_subset hc
    fun x hx n _ ↦ hx.1 n

lemma thread (lv v : ℕ → ℕ) (hl : ∀ j, j ≤ lv j) (mono : ∀ j, lv j ≤ lv (j + 1))
    (hv : ∀ j, v j ≤ sz (lv j)) (hc : ∀ j, pr (lv j) (lv (j + 1)) (v (j + 1)) = v j) :
    ∃ x : K, (∀ j, x.val (lv j) = v j) ∧ ∀ n, x.val n = pr n (lv n) (v n) := by
  have mono' : Monotone lv := monotone_nat_of_le_succ mono
  have down : ∀ j k, j ≤ k → pr (lv j) (lv k) (v k) = v j := by
    intro j k h
    induction k, h using Nat.le_induction with
    | base => rw [pr_self]; rfl
    | succ k h ih =>
      rw [pr_comp (mono' h) (mono k), Function.comp_apply, hc, ih]
  have step : ∀ n, pr n (lv n) (v n) = pr n (n + 1) (pr (n + 1) (lv (n + 1)) (v (n + 1))) := by
    intro n
    have e1 : pr n (lv (n + 1)) = pr n (lv n) ∘ pr (lv n) (lv (n + 1)) :=
      pr_comp (hl n) (mono n)
    have e2 : pr n (lv (n + 1)) = pr n (n + 1) ∘ pr (n + 1) (lv (n + 1)) :=
      pr_comp (Nat.le_succ n) (hl _)
    rw [← Function.comp_apply (f := pr n (n + 1)), ← e2, e1, Function.comp_apply, hc]
  refine ⟨⟨fun n ↦ pr n (lv n) (v n), fun n ↦ (pr_epi (hl n)).le _ (hv n), step⟩, fun j ↦ ?_,
    fun n ↦ rfl⟩
  change pr (lv j) (lv (lv j)) (v (lv j)) = v j
  exact down j (lv j) (hl j)

lemma thread_pair (M a b : ℕ) (ha : a ≤ sz M) (hb : b ≤ sz M) (hab : Adj a b) :
    ∃ x y : K, x.val M = a ∧ y.val M = b ∧ ∀ n, Adj (x.val n) (y.val n) := by
  obtain ⟨v, v0, hv⟩ := dep_choice (α := ℕ × ℕ)
    (fun j p ↦ p.1 ≤ sz (M + j) ∧ p.2 ≤ sz (M + j) ∧ Adj p.1 p.2)
    (fun j p q ↦ pr (M + j) (M + j + 1) q.1 = p.1 ∧ pr (M + j) (M + j + 1) q.2 = p.2)
    (a, b) ⟨ha, hb, hab⟩ (by
      intro j p hp
      obtain ⟨x, hx, y, hy, hxy, e1, e2⟩ :=
        lift_adj (pr_epi (Nat.le_succ (M + j))) hp.1 hp.2.1 hp.2.2
      exact ⟨(x, y), ⟨hx, hy, hxy⟩, e1, e2⟩)
  obtain ⟨x, hx, ex⟩ := thread (M + ·) (fun j ↦ (v j).1) (fun j ↦ by omega)
    (fun j ↦ by omega) (fun j ↦ (hv j).1.1) (fun j ↦ (hv j).2.1)
  obtain ⟨y, hy, ey⟩ := thread (M + ·) (fun j ↦ (v j).2) (fun j ↦ by omega)
    (fun j ↦ by omega) (fun j ↦ (hv j).1.2.1) (fun j ↦ (hv j).2.2)
  refine ⟨x, y, ?_, ?_, fun n ↦ ?_⟩
  · have := hx 0
    rwa [v0] at this
  · have := hy 0
    rwa [v0] at this
  · rw [ex, ey]
    exact (pr_epi (Nat.le_add_left n M)).adj _ (hv n).1.1 _ (hv n).1.2.1 (hv n).1.2.2

lemma thread_vertex (M a : ℕ) (ha : a ≤ sz M) : ∃ x : K, x.val M = a := by
  obtain ⟨x, -, hx, -, -⟩ := thread_pair M a a ha ha ⟨Nat.le_succ _, Nat.le_succ _⟩
  exact ⟨x, hx⟩

lemma adj_down (x y : K) {n m : ℕ} (h : n ≤ m) (ha : Adj (x.val m) (y.val m)) :
    Adj (x.val n) (y.val n) := by
  rw [coh x h, coh y h]
  exact (pr_epi h).adj _ (x.property.1 m) _ (y.property.1 m) ha

/-- Deep levels shrink distances. -/
lemma fine (n C : ℕ) : ∃ m, n ≤ m ∧ ∀ i ≤ sz m, ∀ j ≤ sz m, i ≤ j + C → j ≤ i + C →
    Adj (pr n m i) (pr n m j) := by
  have hφ : Epi ((C + 1) * sz n + C) (sz n) (fun i ↦ i / (C + 1)) := by
    refine ⟨fun i hi ↦ ?_, fun v hv ↦ ⟨(C + 1) * v, ?_, ?_⟩, fun i _ j _ h ↦ ?_⟩
    · apply Nat.le_of_lt_succ
      rw [Nat.div_lt_iff_lt_mul (by omega)]
      nlinarith
    · have := Nat.mul_le_mul_left (C + 1) hv
      omega
    · exact Nat.mul_div_cancel_left v (by omega)
    · have key : ∀ a b : ℕ, a ≤ b + 1 → a / (C + 1) ≤ b / (C + 1) + 1 := by
        intro a b hab
        rw [← Nat.add_div_right b (by omega : 0 < C + 1)]
        exact Nat.div_le_div_right (by omega)
      exact ⟨key _ _ h.1, key _ _ h.2⟩
  obtain ⟨m, hm, ψ, hψ, e⟩ := extend hφ
  refine ⟨m, hm, fun i hi j hj h1 h2 ↦ ?_⟩
  have key : ∀ a b, a ≤ b → b ≤ sz m → ψ b ≤ ψ a + (b - a) ∧ ψ a ≤ ψ b + (b - a) := by
    intro a b hab
    induction b, hab using Nat.le_induction with
    | base => exact fun _ ↦ by omega
    | succ b hab ih =>
      intro hb
      have := ih (by omega)
      have h3 := hψ.adj b (by omega) (b + 1) hb (adj_succ b)
      unfold Adj at h3
      omega
  have d : ψ i ≤ ψ j + C ∧ ψ j ≤ ψ i + C := by
    rcases le_total i j with h | h
    · have := key i j h hj
      omega
    · have := key j i h hi
      omega
  have main : ∀ a b : ℕ, a ≤ b + C → a / (C + 1) ≤ b / (C + 1) + 1 := by
    intro a b hab
    rw [← Nat.add_div_right b (by omega : 0 < C + 1)]
    exact Nat.div_le_div_right (by omega)
  rw [← e i hi, ← e j hj]
  exact ⟨main _ _ d.1, main _ _ d.2⟩

/-- Two threads represent the same point when they stay adjacent at every level. -/
instance sd : Setoid K where
  r x y := ∀ n, Adj (x.val n) (y.val n)
  iseqv := by
    refine ⟨fun x n ↦ ⟨Nat.le_succ _, Nat.le_succ _⟩, fun h n ↦ ⟨(h n).2, (h n).1⟩, ?_⟩
    intro x y z hxy hyz n
    obtain ⟨m, hm, h⟩ := fine n 2
    have h1 := hxy m
    have h2 := hyz m
    unfold Adj at h1 h2
    rw [coh x hm, coh z hm]
    exact h _ (x.property.1 m) _ (z.property.1 m) (by omega) (by omega)

/-- The base continuum. -/
abbrev B : Type := Quotient sd

/-- The point represented by a thread. -/
def pt (x : K) : B := Quotient.mk sd x

lemma pt_surj : Surjective pt := Quotient.mk_surjective

lemma pt_cont : Continuous pt := continuous_quotient_mk'

lemma pt_eq {x y : K} : pt x = pt y ↔ ∀ n, Adj (x.val n) (y.val n) := Quotient.eq

instance : CompactSpace B := Quotient.compactSpace

lemma cont_level (n : ℕ) : Continuous fun x : K ↦ x.val n :=
  (continuous_apply n).comp continuous_subtypeVal

lemma pt_closedMap : IsClosedMap pt := by
  intro C hC
  have hq : IsQuotientMap pt := isQuotientMap_quotient_mk'
  rw [← hq.isClosed_preimage]
  have hR : IsClosed {p : K × K | ∀ n, Adj (p.1.val n) (p.2.val n)} := by
    rw [ofPred_forall]
    refine isClosed_iInter fun n ↦ ?_
    have : Continuous fun p : K × K ↦ (p.1.val n, p.2.val n) :=
      ((cont_level n).comp continuous_fst).prodMk ((cont_level n).comp continuous_snd)
    exact (isClosed_discrete {q : ℕ × ℕ | Adj q.1 q.2}).preimage this
  have e : pt ⁻¹' (pt '' C) =
      Prod.snd '' ({p : K × K | ∀ n, Adj (p.1.val n) (p.2.val n)} ∩ Prod.fst ⁻¹' C) := by
    ext y
    constructor
    · rintro ⟨x, hx, h⟩
      exact ⟨(x, y), ⟨pt_eq.1 h, hx⟩, rfl⟩
    · rintro ⟨⟨x, z⟩, ⟨h, hx⟩, rfl⟩
      exact ⟨x, hx, pt_eq.2 h⟩
  rw [e]
  exact ((hR.inter (hC.preimage continuous_fst)).isCompact.image continuous_snd).isClosed

instance : T2Space B := by
  have pc : ∀ b : B, IsClosed (pt ⁻¹' {b}) := by
    intro b
    obtain ⟨x, rfl⟩ := pt_surj b
    refine IsClosed.preimage pt_cont ?_
    simpa using pt_closedMap {x} isClosed_singleton
  refine ⟨fun a b hab ↦ ?_⟩
  obtain ⟨U, V, hU, hV, haU, hbV, hUV⟩ := SeparatedNhds.of_isCompact_isCompact
    (pc a).isCompact (pc b).isCompact ((disjoint_singleton.2 hab).preimage pt)
  refine ⟨(pt '' Uᶜ)ᶜ, (pt '' Vᶜ)ᶜ, (pt_closedMap _ hU.isClosed_compl).isOpen_compl,
    (pt_closedMap _ hV.isClosed_compl).isOpen_compl, ?_, ?_, ?_⟩
  · rintro ⟨x, hx, rfl⟩
    exact hx (haU rfl)
  · rintro ⟨x, hx, rfl⟩
    exact hx (hbV rfl)
  · rw [Set.disjoint_left]
    intro z h1 h2
    obtain ⟨x, rfl⟩ := pt_surj z
    have hxU : x ∈ U := by_contra fun h ↦ h1 ⟨x, h, rfl⟩
    have hxV : x ∈ V := by_contra fun h ↦ h2 ⟨x, h, rfl⟩
    exact Set.disjoint_left.1 hUV hxU hxV

instance : SecondCountableTopology B := by
  obtain ⟨b, bc, -, hb⟩ := exists_countable_basis K
  have : Countable b := bc.to_subtype
  let W : Finset b → Set B := fun S ↦ (pt '' (⋃ s ∈ S, s.val)ᶜ)ᶜ
  have wo : ∀ S, IsOpen (W S) := fun S ↦
    (pt_closedMap _ (isOpen_biUnion fun s _ ↦ hb.isOpen s.property).isClosed_compl).isOpen_compl
  have basis : IsTopologicalBasis (range W) := by
    refine isTopologicalBasis_of_isOpen_of_nhds (by rintro _ ⟨S, rfl⟩; exact wo S) ?_
    intro z O hz hO
    have hc : IsCompact (pt ⁻¹' {z}) := by
      obtain ⟨x, rfl⟩ := pt_surj z
      refine (IsClosed.preimage pt_cont ?_).isCompact
      simp
    have cover : pt ⁻¹' {z} ⊆ ⋃ s : {s : b // s.val ⊆ pt ⁻¹' O}, s.val.val := by
      intro x hx
      have hxO : x ∈ pt ⁻¹' O := by
        rw [mem_preimage, mem_singleton_iff.1 hx]; exact hz
      obtain ⟨s, hs, hxs, hsO⟩ := hb.exists_subset_of_mem_open hxO (hO.preimage pt_cont)
      exact mem_iUnion.2 ⟨⟨⟨s, hs⟩, hsO⟩, hxs⟩
    obtain ⟨T, hT⟩ := hc.elim_finite_subcover _ (fun s ↦ hb.isOpen s.val.property) cover
    classical
    refine ⟨W (T.image Subtype.val), mem_range_self _, ?_, ?_⟩
    · rintro ⟨x, hx, rfl⟩
      obtain ⟨s, hs, hxs⟩ := mem_iUnion₂.1 (hT (rfl : pt x ∈ ({pt x} : Set B)))
      exact hx (mem_iUnion₂.2 ⟨s.val, Finset.mem_image_of_mem _ hs, hxs⟩)
    · intro y hy
      obtain ⟨x, rfl⟩ := pt_surj y
      have hx : x ∈ ⋃ s ∈ T.image Subtype.val, s.val := by_contra fun h ↦ hy ⟨x, h, rfl⟩
      obtain ⟨s, hs, hxs⟩ := mem_iUnion₂.1 hx
      obtain ⟨t, -, rfl⟩ := Finset.mem_image.1 hs
      exact t.property hxs
  exact basis.secondCountableTopology (countable_range W)

noncomputable instance : MetricSpace B := TopologicalSpace.metrizableSpaceMetric B

lemma cylinder {U : Set K} (hU : IsOpen U) {x : K} (hx : x ∈ U) :
    ∃ n, ∀ y : K, y.val n = x.val n → y ∈ U := by
  obtain ⟨W, hW, rfl⟩ := isOpen_induced_iff.1 hU
  obtain ⟨I, u, hu, hsub⟩ := isOpen_pi_iff.1 hW x.val hx
  refine ⟨I.sup id, fun y hy ↦ hsub fun i hi ↦ ?_⟩
  have h : i ≤ I.sup id := Finset.le_sup (f := id) hi
  rw [coh y h, hy, ← coh x h]
  exact (hu i hi).2

lemma class_nhds {U : Set K} (hU : IsOpen U) (x : K) (hx : ∀ y : K, pt y = pt x → y ∈ U) :
    ∃ n, ∀ y : K, Adj (y.val n) (x.val n) → y ∈ U := by
  by_contra h
  push Not at h
  let F : ℕ → Set K := fun n ↦ {y | Adj (y.val n) (x.val n)} ∩ Uᶜ
  have hF : ∀ n, IsClosed (F n) := fun n ↦
    ((isClosed_discrete {v : ℕ | Adj v (x.val n)}).preimage (cont_level n)).inter
      hU.isClosed_compl
  obtain ⟨y, hy⟩ := IsCompact.nonempty_iInter_of_sequence_nonempty_isCompact_isClosed F
    (fun n y hy ↦ ⟨adj_down y x (Nat.le_succ n) hy.1, hy.2⟩) (fun n ↦ h n) (hF 0).isCompact hF
  rw [mem_iInter] at hy
  exact (hy 0).2 (hx y (pt_eq.2 fun n ↦ (hy n).1))

/-! ### Properties of the base continuum -/

instance : Nontrivial B := by
  have h2 : sz 0 = 2 := rfl
  obtain ⟨x, hx⟩ := thread_vertex 0 0 (Nat.zero_le _)
  obtain ⟨y, hy⟩ := thread_vertex 0 2 h2.ge
  refine ⟨pt x, pt y, fun h ↦ ?_⟩
  have := (pt_eq.1 h 0).2
  omega

instance : ConnectedSpace B := by
  have : PreconnectedSpace B := by
    refine preconnectedSpace_of_forall_constant fun f hf a b ↦ ?_
    have hg : Continuous (f ∘ pt) := hf.comp pt_cont
    have loc : ∀ x : K, ∃ n, ∀ y : K, y.val n = x.val n → f (pt y) = f (pt x) := fun x ↦
      cylinder (U := (f ∘ pt) ⁻¹' {f (pt x)}) ((isOpen_discrete _).preimage hg) rfl
    choose n hn using loc
    obtain ⟨T, hT⟩ := isCompact_univ.elim_finite_subcover
      (fun x : K ↦ {y : K | y.val (n x) = x.val (n x)})
      (fun x ↦ (isOpen_discrete {x.val (n x)}).preimage (cont_level (n x)))
      (fun x _ ↦ mem_iUnion.2 ⟨x, rfl⟩)
    obtain ⟨M, hM⟩ : ∃ M, ∀ x ∈ T, n x ≤ M := ⟨T.sup n, fun x hx ↦ Finset.le_sup hx⟩
    have dep : ∀ x y : K, x.val M = y.val M → f (pt x) = f (pt y) := by
      intro x y h
      obtain ⟨z, hz, hx⟩ := mem_iUnion₂.1 (hT (mem_univ x))
      have hy : y.val (n z) = z.val (n z) := by
        rw [coh y (hM z hz), ← h, ← coh x (hM z hz)]
        exact hx
      rw [hn z x hx, hn z y hy]
    have all : ∀ v ≤ sz M, ∀ x y : K, x.val M = 0 → y.val M = v → f (pt x) = f (pt y) := by
      intro v
      induction v with
      | zero => exact fun _ x y hx hy ↦ dep x y (hx.trans hy.symm)
      | succ v ih =>
        intro hv x y hx hy
        obtain ⟨p, q, hp, hq, hpq⟩ := thread_pair M v (v + 1) (by omega) hv (adj_succ v)
        rw [ih (by omega) x p hx hp, pt_eq.2 hpq]
        exact dep q y (hq.trans hy.symm)
    obtain ⟨x, rfl⟩ := pt_surj a
    obtain ⟨y, rfl⟩ := pt_surj b
    obtain ⟨o, ho⟩ := thread_vertex M 0 (Nat.zero_le _)
    exact (all _ (x.property.1 M) o x ho rfl).symm.trans (all _ (y.property.1 M) o y ho rfl)
  have : Nonempty B := by
    obtain ⟨x, -⟩ := thread_vertex 0 0 (Nat.zero_le _)
    exact ⟨pt x⟩
  exact ⟨this⟩

lemma levels_between {A : Set B} (hc : IsClosed A) (hA : IsPreconnected A) (m u v w : ℕ)
    (hu : ∃ y : K, pt y ∈ A ∧ y.val m = u) (hw : ∃ y : K, pt y ∈ A ∧ y.val m = w)
    (huv : u ≤ v) (hvw : v ≤ w) : ∃ y : K, pt y ∈ A ∧ y.val m = v := by
  by_contra h
  obtain ⟨y1, h1, e1⟩ := hu
  obtain ⟨y2, h2, e2⟩ := hw
  have ne1 : u ≠ v := fun e ↦ h ⟨y1, h1, e1.trans e⟩
  have ne2 : w ≠ v := fun e ↦ h ⟨y2, h2, e2.trans e⟩
  have closed : ∀ s : Set ℕ, IsClosed (pt '' (pt ⁻¹' A ∩ (fun y : K ↦ y.val m) ⁻¹' s)) :=
    fun s ↦ pt_closedMap _ ((hc.preimage pt_cont).inter
      ((isClosed_discrete s).preimage (cont_level m)))
  have cover : A ⊆ pt '' (pt ⁻¹' A ∩ (fun y : K ↦ y.val m) ⁻¹' Iio v) ∪
      pt '' (pt ⁻¹' A ∩ (fun y : K ↦ y.val m) ⁻¹' Ioi v) := by
    intro z hz
    obtain ⟨y, rfl⟩ := pt_surj z
    rcases lt_trichotomy (y.val m) v with c | c | c
    · exact Or.inl ⟨y, ⟨hz, c⟩, rfl⟩
    · exact absurd ⟨y, hz, c⟩ h
    · exact Or.inr ⟨y, ⟨hz, c⟩, rfl⟩
  obtain ⟨z, -, ⟨a, ⟨-, ha⟩, eza⟩, ⟨b, ⟨-, hb⟩, ezb⟩⟩ :=
    isPreconnected_closed_iff.1 hA _ _ (closed (Iio v)) (closed (Ioi v)) cover
      ⟨pt y1, h1, y1, ⟨h1, show y1.val m < v by omega⟩, rfl⟩
      ⟨pt y2, h2, y2, ⟨h2, show v < y2.val m by omega⟩, rfl⟩
  have := (pt_eq.1 (eza.trans ezb.symm) m).2
  have ha' : a.val m < v := ha
  have hb' : v < b.val m := hb
  omega

lemma indecomposable (A A' : Set B) (hc : IsClosed A) (hA : IsPreconnected A)
    (hc' : IsClosed A') (_hA' : IsPreconnected A') (hu : A ∪ A' = univ) :
    A = univ ∨ A' = univ := by
  by_contra h
  obtain ⟨hA1, hA2⟩ := not_or.1 h
  obtain ⟨z, hz⟩ := (ne_univ_iff_exists_notMem A).1 hA1
  obtain ⟨z', hz'⟩ := (ne_univ_iff_exists_notMem A').1 hA2
  obtain ⟨x, rfl⟩ := pt_surj z
  obtain ⟨x', rfl⟩ := pt_surj z'
  obtain ⟨n0, h0⟩ := cylinder (U := (pt ⁻¹' A)ᶜ) (hc.preimage pt_cont).isOpen_compl hz
  obtain ⟨n1, h1⟩ := cylinder (U := (pt ⁻¹' A')ᶜ) (hc'.preimage pt_cont).isOpen_compl hz'
  obtain ⟨n, hn0, hn1⟩ : ∃ n, n0 ≤ n ∧ n1 ≤ n := ⟨max n0 n1, le_max_left _ _, le_max_right _ _⟩
  obtain ⟨k, hk⟩ : ∃ k, k = sz n := ⟨_, rfl⟩
  obtain ⟨a, ha⟩ : ∃ a, a = x.val n := ⟨_, rfl⟩
  obtain ⟨b, hb⟩ : ∃ b, b = x'.val n := ⟨_, rfl⟩
  have hak : a ≤ k := by rw [ha, hk]; exact x.property.1 n
  have hbk : b ≤ k := by rw [hb, hk]; exact x'.property.1 n
  let φ : ℕ → ℕ := fun i ↦ if i ≤ k then i else if i ≤ 2 * k then 2 * k - i else i - 2 * k
  have hφ : Epi (3 * k) (sz n) φ := by
    rw [← hk]
    refine ⟨fun i hi ↦ ?_, fun v hv ↦ ⟨v, by omega, ite_eq_left hv⟩, fun i _ j _ h ↦ ?_⟩
    · dsimp only [φ]; split_ifs <;> omega
    · unfold Adj at h ⊢
      dsimp only [φ]
      split_ifs <;> omega
  obtain ⟨m, hm, ψ, hψ, e⟩ := extend hφ
  let I : Set B → ℕ → Prop := fun S v ↦ ∃ y : K, pt y ∈ S ∧ y.val m = v
  have nA : ∀ v, I A v → φ (ψ v) ≠ a := by
    rintro v ⟨y, hy, rfl⟩ he
    rw [e _ (y.property.1 m), ← coh y hm, ha] at he
    exact h0 y (by rw [coh y hn0, he, ← coh x hn0]) hy
  have nA' : ∀ v, I A' v → φ (ψ v) ≠ b := by
    rintro v ⟨y, hy, rfl⟩ he
    rw [e _ (y.property.1 m), ← coh y hm, hb] at he
    exact h1 y (by rw [coh y hn1, he, ← coh x' hn1]) hy
  have cov : ∀ v ≤ sz m, I A v ∨ I A' v := by
    intro v hv
    obtain ⟨y, hy⟩ := thread_vertex m v hv
    have : pt y ∈ A ∪ A' := hu ▸ mem_univ _
    exact this.imp (fun h ↦ ⟨y, h, hy⟩) (fun h ↦ ⟨y, h, hy⟩)
  have φ1 : φ b = b := ite_eq_left hbk
  have φ3 : φ (2 * k + b) = b := by dsimp only [φ]; split_ifs <;> omega
  have φ2 : φ (2 * k - a) = a := by dsimp only [φ]; split_ifs <;> omega
  have find : ∀ t ≤ 3 * k, φ t = b → ∃ v ≤ sz m, ψ v = t ∧ I A v := by
    intro t ht htb
    obtain ⟨v, hv, rfl⟩ := hψ.surj t ht
    exact ⟨v, hv, rfl, (cov v hv).resolve_right fun h ↦ nA' v h htb⟩
  obtain ⟨v1, hv1, e1, i1⟩ := find b (by omega) φ1
  obtain ⟨v3, hv3, e3, i3⟩ := find (2 * k + b) (by omega) φ3
  have key : ∃ t, min v1 v3 ≤ t ∧ t ≤ max v1 v3 ∧ ψ t = 2 * k - a := by
    rcases le_total v1 v3 with c | c
    · obtain ⟨t, p, q, r⟩ := walk_ivt hψ.adj (v := 2 * k - a) c hv3 (by omega) (by omega)
      exact ⟨t, by omega, by omega, r⟩
    · obtain ⟨t, p, q, r⟩ := walk_ivt hψ.adj (v := 2 * k - a) c hv1 (by omega) (by omega)
      exact ⟨t, by omega, by omega, r⟩
  obtain ⟨t, t1, t2, t3⟩ := key
  have it : I A t := by
    rcases le_total v1 v3 with c | c
    · exact levels_between hc hA m v1 t v3 i1 i3 (by omega) (by omega)
    · exact levels_between hc hA m v3 t v1 i3 i1 (by omega) (by omega)
  exact nA t it (by rw [t3, φ2])

/-! ### Homogeneity -/

/-- One half of a back-and-forth ladder. -/
lemma ladder_map (lv : ℕ → ℕ) (r : ℕ → ℕ → ℕ) (inc : ∀ j, lv j < lv (j + 1))
    (hr : ∀ j, Epi (sz (lv (j + 1))) (sz (lv j)) (r j))
    (hc : ∀ j, ∀ i ≤ sz (lv (j + 2)), r j (r (j + 1) i) = pr (lv j) (lv (j + 2)) i) :
    ∃ G : K → K, Continuous G ∧ (∀ x y : K, pt x = pt y → pt (G x) = pt (G y)) ∧
      ∀ x : K, ∀ j, (G x).val (lv (2 * j)) = r (2 * j) (x.val (lv (2 * j + 1))) := by
  have sm : StrictMono lv := strictMono_nat_of_lt_succ inc
  have le : ∀ j, j ≤ lv j := fun j ↦ sm.id_le j
  have H : ∀ x : K, ∃ y : K, (∀ j, y.val (lv (2 * j)) = r (2 * j) (x.val (lv (2 * j + 1)))) ∧
      ∀ n, y.val n = pr n (lv (2 * n)) (r (2 * n) (x.val (lv (2 * n + 1)))) := by
    intro x
    refine thread (fun j ↦ lv (2 * j)) (fun j ↦ r (2 * j) (x.val (lv (2 * j + 1))))
      (fun j ↦ le_trans (by omega) (le (2 * j))) (fun j ↦ sm.monotone (by omega))
      (fun j ↦ (hr _).le _ (x.property.1 _)) fun j ↦ ?_
    have e : x.val (lv (2 * j + 1)) = r (2 * j + 1) (r (2 * j + 2) (x.val (lv (2 * j + 3)))) := by
      rw [hc (2 * j + 1) _ (x.property.1 _)]
      exact coh x (sm.monotone (by omega))
    change pr (lv (2 * j)) (lv (2 * j + 2)) (r (2 * j + 2) (x.val (lv (2 * j + 3)))) = _
    rw [e, hc (2 * j) _ ((hr (2 * j + 2)).le _ (x.property.1 _))]
  choose G hG hGn using H
  refine ⟨G, ?_, fun x y h ↦ ?_, hG⟩
  · refine Continuous.subtype_mk (p := (· ∈ K)) (f := fun x n ↦ (G x).val n)
      (continuous_pi fun n ↦ ?_) (fun x ↦ (G x).property)
    simp only [hGn]
    exact (continuous_of_discreteTopology
      (f := fun v ↦ pr n (lv (2 * n)) (r (2 * n) v))).comp (cont_level _)
  · rw [pt_eq] at h ⊢
    intro n
    rw [hGn, hGn]
    have h1 := (hr (2 * n)).adj _ (x.property.1 _) _ (y.property.1 _) (h (lv (2 * n + 1)))
    exact (pr_epi (le_trans (by omega) (le (2 * n)))).adj _ ((hr _).le _ (x.property.1 _)) _
      ((hr _).le _ (y.property.1 _)) h1

lemma homogeneity (m k : ℕ) (a b : ℕ → ℕ) (ha : Epi (sz m) k a) (hb : Epi (sz m) k b) :
    ∃ h : B ≃ₜ B, ∀ x : K, ∃ y : K, h (pt x) = pt y ∧ b (y.val m) = a (x.val m) := by
  have extend' : ∀ n L φ M, Epi L (sz n) φ → ∃ m', n ≤ m' ∧ M < m' ∧ ∃ ψ, Epi (sz m') L ψ ∧
      ∀ i ≤ sz m', φ (ψ i) = pr n m' i := by
    intro n L φ M hφ
    obtain ⟨m1, h1, ψ, hψ, e⟩ := extend hφ
    obtain ⟨m', h2, h3⟩ : ∃ m', m1 ≤ m' ∧ M < m' :=
      ⟨max m1 (M + 1), le_max_left _ _, by omega⟩
    refine ⟨m', h1.trans h2, h3, ψ ∘ pr m1 m', hψ.comp (pr_epi h2), fun i hi ↦ ?_⟩
    rw [Function.comp_apply, e _ ((pr_epi h2).le i hi), pr_comp h1 h2]
    rfl
  obtain ⟨d, p, q, hp, hq, e⟩ := amalgam ha hb
  obtain ⟨m', -, hm', ψ, hψ, e'⟩ := extend' m d p m hp
  have h0 : Epi (sz m') (sz m) (q ∘ ψ) := hq.comp hψ
  have hb0 : ∀ i ≤ sz m', b ((q ∘ ψ) i) = a (pr m m' i) := by
    intro i hi
    rw [Function.comp_apply, ← e _ (hψ.le i hi), e' i hi]
  obtain ⟨v, v0, hv⟩ := dep_choice (α := ℕ × ℕ × (ℕ → ℕ))
    (fun _ s ↦ s.1 < s.2.1 ∧ Epi (sz s.2.1) (sz s.1) s.2.2)
    (fun _ s t ↦ t.1 = s.2.1 ∧ ∀ i ≤ sz t.2.1, s.2.2 (t.2.2 i) = pr s.1 t.2.1 i)
    (m, m', q ∘ ψ) ⟨hm', h0⟩ (by
      intro _ s hs
      obtain ⟨m2, -, h2, χ, hχ, ec⟩ := extend' s.1 (sz s.2.1) s.2.2 s.2.1 hs.2
      exact ⟨(s.2.1, m2, χ), ⟨h2, hχ⟩, rfl, ec⟩)
  let lv : ℕ → ℕ := fun j ↦ (v j).1
  let r : ℕ → ℕ → ℕ := fun j ↦ (v j).2.2
  have link : ∀ j, (v j).2.1 = lv (j + 1) := fun j ↦ (hv j).2.1.symm
  have inc : ∀ j, lv j < lv (j + 1) := fun j ↦ link j ▸ (hv j).1.1
  have hr : ∀ j, Epi (sz (lv (j + 1))) (sz (lv j)) (r j) := fun j ↦ link j ▸ (hv j).1.2
  have hc : ∀ j, ∀ i ≤ sz (lv (j + 2)), r j (r (j + 1) i) = pr (lv j) (lv (j + 2)) i := by
    intro j i hi
    have := (hv j).2.2 i (by rw [link (j + 1)]; exact hi)
    rwa [link (j + 1)] at this
  obtain ⟨G, Gc, Gr, hG⟩ := ladder_map lv r inc hr hc
  obtain ⟨H, Hc, Hr, hH⟩ := ladder_map (fun j ↦ lv (j + 1)) (fun j ↦ r (j + 1))
    (fun j ↦ inc (j + 1)) (fun j ↦ hr (j + 1)) (fun j ↦ hc (j + 1))
  have sm : StrictMono lv := strictMono_nat_of_lt_succ inc
  have le_lv : ∀ j, j ≤ lv j := fun j ↦ sm.id_le j
  have ext : ∀ (f : ℕ → ℕ) (x y : K), (∀ j, j ≤ f j) →
      (∀ j, x.val (f j) = y.val (f j)) → x = y := by
    intro f x y hf h
    refine Subtype.ext (funext fun n ↦ ?_)
    rw [coh x (hf n), coh y (hf n), h]
  have GH : ∀ y, G (H y) = y := by
    intro y
    refine ext (fun j ↦ lv (2 * j)) _ _ (fun j ↦ le_trans (by omega) (le_lv (2 * j)))
      fun j ↦ ?_
    rw [hG, hH y j, hc (2 * j) _ (y.property.1 _)]
    exact (coh y (sm.monotone (by omega))).symm
  have HG : ∀ y, H (G y) = y := by
    intro y
    refine ext (fun j ↦ lv (2 * j + 1)) _ _ (fun j ↦ le_trans (by omega) (le_lv (2 * j + 1)))
      fun j ↦ ?_
    rw [hH]
    change r (2 * j + 1) ((G y).val (lv (2 * (j + 1)))) = _
    rw [hG]
    exact (hc (2 * j + 1) _ (y.property.1 _)).trans (coh y (sm.monotone (by omega))).symm
  let G' : B → B := Quotient.lift (fun x ↦ pt (G x)) fun x y h ↦ Gr x y (Quotient.sound h)
  let H' : B → B := Quotient.lift (fun x ↦ pt (H x)) fun x y h ↦ Hr x y (Quotient.sound h)
  refine ⟨{ toFun := G', invFun := H', left_inv := ?_, right_inv := ?_,
            continuous_toFun := (pt_cont.comp Gc).quotient_lift _,
            continuous_invFun := (pt_cont.comp Hc).quotient_lift _ }, fun x ↦ ⟨G x, rfl, ?_⟩⟩
  · intro z
    obtain ⟨x, rfl⟩ := pt_surj z
    exact congrArg pt (HG x)
  · intro z
    obtain ⟨x, rfl⟩ := pt_surj z
    exact congrArg pt (GH x)
  · have e0 : lv 0 = m := by simp [lv, v0]
    have e1 : lv 1 = m' := by rw [← link 0, v0]
    have er : r 0 = q ∘ ψ := by simp [r, v0]
    have h1 := hG x 0
    rw [Nat.mul_zero, Nat.zero_add, e0, e1, er] at h1
    rw [h1, hb0 _ (x.property.1 m'), ← coh x hm'.le]

lemma compression (U : Set B) (hU : IsOpen U) (hne : U.Nonempty) :
    ∃ h : B ≃ₜ B, h '' Uᶜ ⊆ U := by
  obtain ⟨z, hz⟩ := hne
  obtain ⟨x, rfl⟩ := pt_surj z
  obtain ⟨n0, h0⟩ := class_nhds (U := pt ⁻¹' U) (hU.preimage pt_cont) x
    (fun y h ↦ by rw [mem_preimage, h]; exact hz)
  obtain ⟨m, hm, hf⟩ := fine n0 3
  obtain ⟨c, hcx⟩ : ∃ c, c = x.val m := ⟨_, rfl⟩
  have hc : c ≤ sz m := hcx ▸ x.property.1 m
  have near : ∀ y : K, y.val m ≤ c + 3 → c ≤ y.val m + 3 → pt y ∈ U := by
    intro y h1 h2
    apply h0
    rw [coh y hm, coh x hm, ← hcx]
    exact hf _ (y.property.1 m) _ hc h1 h2
  by_cases far : ∃ i ≤ sz m, ¬(i ≤ c + 1 ∧ c ≤ i + 1)
  · obtain ⟨i0, hi0, hfar⟩ := far
    let b : ℕ → ℕ := fun i ↦ if i ≤ c + 1 ∧ c ≤ i + 1 then 1 else 0
    let a : ℕ → ℕ := fun i ↦ 1 - b i
    have b1 : ∀ i, b i ≤ 1 := fun i ↦ by dsimp only [b]; split_ifs <;> omega
    have bc : b c = 1 := ite_eq_left ⟨by omega, by omega⟩
    have bi : b i0 = 0 := ite_eq_right hfar
    have hb : Epi (sz m) 1 b := by
      refine ⟨fun i _ ↦ b1 i, fun v hv ↦ ?_, fun i _ j _ _ ↦ ?_⟩
      · rcases (show v = 0 ∨ v = 1 by omega) with rfl | rfl
        · exact ⟨i0, hi0, bi⟩
        · exact ⟨c, hc, bc⟩
      · have := b1 i
        have := b1 j
        constructor <;> omega
    have ha : Epi (sz m) 1 a := by
      refine ⟨fun i _ ↦ by dsimp only [a]; omega, fun v hv ↦ ?_, fun i _ j _ _ ↦ ?_⟩
      · rcases (show v = 0 ∨ v = 1 by omega) with rfl | rfl
        · exact ⟨c, hc, by simp only [a, bc, Nat.sub_self]⟩
        · exact ⟨i0, hi0, by simp only [a, bi, Nat.sub_zero]⟩
      · dsimp only [a]
        constructor <;> omega
    obtain ⟨h, hh⟩ := homogeneity m 1 a b ha hb
    refine ⟨h, ?_⟩
    rintro _ ⟨w, hw, rfl⟩
    obtain ⟨y, rfl⟩ := pt_surj w
    obtain ⟨y', e, eb⟩ := hh y
    have hy : ¬(y.val m ≤ c + 1 ∧ c ≤ y.val m + 1) := fun hn ↦
      hw (near y (by omega) (by omega))
    have : b (y.val m) = 0 := ite_eq_right hy
    simp only [a, this, Nat.sub_zero] at eb
    have hy' : y'.val m ≤ c + 1 ∧ c ≤ y'.val m + 1 := by
      by_contra hn
      have : b (y'.val m) = 0 := ite_eq_right hn
      omega
    rw [e]
    exact near y' (by omega) (by omega)
  · push Not at far
    have all : ∀ w : B, w ∈ U := by
      intro w
      obtain ⟨y, rfl⟩ := pt_surj w
      have := far (y.val m) (y.property.1 m)
      exact near y (by omega) (by omega)
    exact ⟨Homeomorph.refl B, fun w _ ↦ all w⟩

/-- The base continuum has fine chains of open sets. -/
lemma chains (ε : ℝ) (hε : 0 < ε) : ∃ V : ℕ, ∃ L : ℕ → Set B, (∀ v, IsOpen (L v)) ∧
    (∀ z, ∃ v ≤ V, z ∈ L v) ∧ (∀ v, ∀ z ∈ L v, ∀ w ∈ L v, dist z w < ε) ∧
    ∀ v u, (L v ∩ L u).Nonempty → Adj v u := by
  let L : ℕ → ℕ → Set B := fun M v ↦
    (pt '' {x : K | ¬(3 * v - 2 ≤ x.val M ∧ x.val M ≤ 3 * v + 3)})ᶜ
  have inL : ∀ M v (x : K), pt x ∈ L M v → 3 * v - 2 ≤ x.val M ∧ x.val M ≤ 3 * v + 3 :=
    fun M v x h ↦ by_contra fun hn ↦ h ⟨x, hn, rfl⟩
  have small : ∃ M, ∀ v, ∀ z ∈ L M v, ∀ w ∈ L M v, dist z w < ε := by
    by_contra h
    push Not at h
    choose v z hz w hw hd using h
    choose x hx using fun M ↦ pt_surj (z M)
    choose y hy using fun M ↦ pt_surj (w M)
    obtain ⟨⟨a, b⟩, -, g, hg, hlim⟩ := (isCompact_univ (X := K × K)).tendsto_subseq
      (x := fun M ↦ (x M, y M)) fun _ ↦ mem_univ _
    have hx' : Tendsto (fun j ↦ x (g j)) atTop (𝓝 a) := (continuous_fst.tendsto _).comp hlim
    have hy' : Tendsto (fun j ↦ y (g j)) atTop (𝓝 b) := (continuous_snd.tendsto _).comp hlim
    have ab : pt a = pt b := by
      refine pt_eq.2 fun n ↦ ?_
      obtain ⟨m, hm, hf⟩ := fine n 5
      have ev : ∀ (u : ℕ → K) (c : K), Tendsto u atTop (𝓝 c) → ∀ᶠ j in atTop,
          (u j).val n = c.val n := fun u c hu ↦
        (((cont_level n).tendsto c).comp hu).eventually
          ((isOpen_discrete {c.val n}).mem_nhds rfl)
      obtain ⟨j, ⟨e1, e2⟩, hj⟩ :=
        (((ev _ _ hx').and (ev _ _ hy')).and (eventually_ge_atTop m)).exists
      have hmg : m ≤ g j := hj.trans (hg.id_le j)
      have i1 := inL (g j) (v (g j)) (x (g j)) (by rw [hx]; exact hz _)
      have i2 := inL (g j) (v (g j)) (y (g j)) (by rw [hy]; exact hw _)
      have key : ∀ p q : K, p.val (g j) ≤ q.val (g j) + 5 → q.val (g j) ≤ p.val (g j) + 5 →
          Adj (p.val n) (q.val n) := by
        intro p q h1 h2
        have d : ∀ s t, s ≤ t → t ≤ sz (g j) →
            pr m (g j) t ≤ pr m (g j) s + (t - s) ∧ pr m (g j) s ≤ pr m (g j) t + (t - s) := by
          intro s t hst
          induction t, hst using Nat.le_induction with
          | base => exact fun _ ↦ by omega
          | succ t hst ih =>
            intro ht
            have := ih (by omega)
            have h3 := (pr_epi hmg).adj t (by omega) (t + 1) ht (adj_succ t)
            unfold Adj at h3
            omega
        rw [coh p hm, coh q hm]
        refine hf _ (p.property.1 m) _ (q.property.1 m) ?_ ?_ <;> rw [coh p hmg, coh q hmg] <;>
        · rcases le_total (p.val (g j)) (q.val (g j)) with c | c
          · have := d _ _ c (q.property.1 _)
            omega
          · have := d _ _ c (p.property.1 _)
            omega
      rw [← e1, ← e2]
      exact key _ _ (by omega) (by omega)
    have t1 : Tendsto (fun j ↦ z (g j)) atTop (𝓝 (pt a)) := by
      simp only [← hx]
      exact (pt_cont.tendsto a).comp hx'
    have t2 : Tendsto (fun j ↦ w (g j)) atTop (𝓝 (pt b)) := by
      simp only [← hy]
      exact (pt_cont.tendsto b).comp hy'
    have := ge_of_tendsto' (t1.dist t2) fun j ↦ hd (g j)
    rw [ab, dist_self] at this
    linarith
  obtain ⟨M, hM⟩ := small
  refine ⟨sz M + 1, L M, fun v ↦ ?_, fun z ↦ ?_, hM, fun v u h ↦ ?_⟩
  · exact (pt_closedMap _ (((isClosed_discrete
      {t : ℕ | ¬(3 * v - 2 ≤ t ∧ t ≤ 3 * v + 3)}).preimage (cont_level M)))).isOpen_compl
  · obtain ⟨x, rfl⟩ := pt_surj z
    have := x.property.1 M
    refine ⟨(x.val M + 1) / 3, by omega, ?_⟩
    rintro ⟨y, hy, e⟩
    have h := pt_eq.1 e M
    unfold Adj at h
    exact hy (by omega)
  · obtain ⟨z, h1, h2⟩ := h
    obtain ⟨x, rfl⟩ := pt_surj z
    have a := inL M v x h1
    have b := inL M u x h2
    unfold Adj
    omega

/-! ### Covers with a tree nerve -/

lemma tree_cover {X : Type} [TopologicalSpace X] [ConnectedSpace X] {I : Type} [Finite I] {k : ℕ}
    (W : Fin k → Set X) (U : I → Set X) (hU : ∀ i, IsOpen (U i)) (hcov : ∀ x, ∃ i, x ∈ U i)
    (href : ∀ i, (U i).Nonempty → ∃ j, U i ⊆ W j) (rank : I → ℕ ×ₗ ℕ)
    (h1 : ∀ a b, a ≠ b → (U a ∩ U b).Nonempty → rank a ≠ rank b)
    (h2 : ∀ a b c, rank b < rank a → rank c < rank a → (U a ∩ U b).Nonempty →
      (U a ∩ U c).Nonempty → b = c) :
    ∃ (m : ℕ) (U : Fin m → Set X), 0 < m ∧
      (∀ j, IsOpen (U j) ∧ (U j).Nonempty ∧ ∃ i, U j ⊆ W i) ∧ (⋃ j, U j = univ) ∧
      (∀ a b c : Fin m, a ≠ b → b ≠ c → a ≠ c → U a ∩ U b ∩ U c = ∅) ∧
      (∀ a b : Fin m, ∃ (l : ℕ) (p : Fin (l + 1) → Fin m),
        p ⟨0, Nat.zero_lt_succ l⟩ = a ∧ p ⟨l, Nat.lt_succ_self l⟩ = b ∧
        ∀ r : Fin l, (U (p r.castSucc) ∩ U (p r.succ)).Nonempty) ∧
      {e : Fin m × Fin m | e.1 < e.2 ∧ (U e.1 ∩ U e.2).Nonempty}.ncard = m - 1 := by
  classical
  obtain ⟨m, ⟨σ⟩⟩ := Finite.exists_equiv_fin {i : I // (U i).Nonempty}
  let V : Fin m → Set X := fun j ↦ U (σ.symm j).val
  let R : Fin m → ℕ ×ₗ ℕ := fun j ↦ rank (σ.symm j).val
  have inj : ∀ a b : Fin m, (σ.symm a).val = (σ.symm b).val → a = b := fun a b h ↦
    σ.symm.injective (Subtype.ext h)
  have R1 : ∀ a b, a ≠ b → (V a ∩ V b).Nonempty → R a ≠ R b := fun a b hab h ↦
    h1 _ _ (fun e ↦ hab (inj _ _ e)) h
  have R2 : ∀ a b c, R b < R a → R c < R a → (V a ∩ V b).Nonempty → (V a ∩ V c).Nonempty →
      b = c := fun a b c x y z w ↦ inj _ _ (h2 _ _ _ x y z w)
  have vne : ∀ j, (V j).Nonempty := fun j ↦ (σ.symm j).property
  have cov : ∀ x, ∃ j, x ∈ V j := by
    intro x
    obtain ⟨i, hi⟩ := hcov x
    refine ⟨σ ⟨i, x, hi⟩, ?_⟩
    simpa only [V, Equiv.symm_apply_apply] using hi
  have mpos : 0 < m := by
    obtain ⟨x⟩ := (inferInstance : Nonempty X)
    obtain ⟨j, -⟩ := cov x
    exact j.pos
  let G : SimpleGraph (Fin m) :=
    { Adj := fun a b ↦ a ≠ b ∧ (V a ∩ V b).Nonempty
      symm := ⟨fun a b h ↦ ⟨h.1.symm, by rw [inter_comm]; exact h.2⟩⟩
      loopless := ⟨fun a h ↦ h.1 rfl⟩ }
  have reach : ∀ a b, G.Reachable a b := by
    intro a b
    let P : Set X := ⋃ j ∈ {j | G.Reachable a j}, V j
    let Q : Set X := ⋃ j ∈ {j | ¬ G.Reachable a j}, V j
    have hP : IsOpen P := isOpen_biUnion fun j _ ↦ hU _
    have hQ : IsOpen Q := isOpen_biUnion fun j _ ↦ hU _
    have disj : Disjoint P Q := by
      rw [Set.disjoint_left]
      intro x hx hy
      obtain ⟨i, hi, xi⟩ := mem_iUnion₂.1 hx
      obtain ⟨j, hj, xj⟩ := mem_iUnion₂.1 hy
      refine hj ?_
      by_cases e : i = j
      · exact e ▸ hi
      · exact hi.trans (SimpleGraph.Adj.reachable ⟨e, x, xi, xj⟩)
    have un : univ ⊆ P ∪ Q := by
      intro x _
      obtain ⟨j, hj⟩ := cov x
      by_cases h : G.Reachable a j
      · exact Or.inl (mem_iUnion₂.2 ⟨j, h, hj⟩)
      · exact Or.inr (mem_iUnion₂.2 ⟨j, h, hj⟩)
    have sub : univ ⊆ P := by
      refine isPreconnected_univ.subset_left_of_subset_union hP hQ disj un ?_
      obtain ⟨x, hx⟩ := vne a
      exact ⟨x, mem_univ _, mem_iUnion₂.2 ⟨a, SimpleGraph.Reachable.refl a, hx⟩⟩
    obtain ⟨x, hx⟩ := vne b
    obtain ⟨j, hj, xj⟩ := mem_iUnion₂.1 (sub (mem_univ x))
    by_cases e : j = b
    · exact e ▸ hj
    · exact hj.trans (SimpleGraph.Adj.reachable ⟨e, x, xj, hx⟩)
  have conn : G.Connected := { preconnected := reach, nonempty := ⟨⟨0, mpos⟩⟩ }
  refine ⟨m, V, mpos, fun j ↦ ⟨hU _, vne j, href _ (vne j)⟩, ?_, ?_, ?_, ?_⟩
  · refine eq_univ_of_forall fun x ↦ ?_
    obtain ⟨j, hj⟩ := cov x
    exact mem_iUnion.2 ⟨j, hj⟩
  · intro a b c hab hbc hac
    rw [eq_empty_iff_forall_notMem]
    rintro x ⟨⟨xa, xb⟩, xc⟩
    have key : ∀ a b c : Fin m, b ≠ c → x ∈ V a → x ∈ V b → x ∈ V c →
        R b < R a → R c < R a → False := fun a b c h xa xb xc y z ↦
      h (R2 a b c y z ⟨x, xa, xb⟩ ⟨x, xa, xc⟩)
    have n1 := R1 a b hab ⟨x, xa, xb⟩
    have n2 := R1 b c hbc ⟨x, xb, xc⟩
    have n3 := R1 a c hac ⟨x, xa, xc⟩
    rcases lt_or_gt_of_ne n1 with o1 | o1 <;> rcases lt_or_gt_of_ne n2 with o2 | o2 <;>
      rcases lt_or_gt_of_ne n3 with o3 | o3
    all_goals first
      | exact key a b c hbc xa xb xc o1 o3
      | exact key b a c hac xb xa xc o1 o2
      | exact key c a b hab xc xa xb o3 o2
      | exact absurd (o1.trans o2) (not_lt_of_gt o3)
      | exact absurd (o2.trans o1) (not_lt_of_gt o3)
  · intro a b
    have h := (SimpleGraph.reachable_iff_reflTransGen a b).1 (reach a b)
    induction h with
    | refl => exact ⟨0, fun _ ↦ a, rfl, rfl, fun r ↦ r.elim0⟩
    | @tail b c _ h ih =>
      obtain ⟨l, p, p0, pl, ps⟩ := ih
      refine ⟨l + 1, Fin.snoc p c, ?_, ?_, fun r ↦ ?_⟩
      · rw [show (⟨0, Nat.zero_lt_succ (l + 1)⟩ : Fin (l + 2)) =
          Fin.castSucc ⟨0, Nat.zero_lt_succ l⟩ from rfl, Fin.snoc_castSucc]
        exact p0
      · exact Fin.snoc_last _ _
      · induction r using Fin.lastCases with
        | last =>
          rw [Fin.succ_last, Fin.snoc_last, Fin.snoc_castSucc]
          have e : p (Fin.last l) = b := pl
          rw [e]
          exact h.2
        | cast r =>
          rw [Fin.succ_castSucc, Fin.snoc_castSucc, Fin.snoc_castSucc]
          exact ps r
  · have : Nonempty (Fin m) := ⟨⟨0, mpos⟩⟩
    obtain ⟨o, ho⟩ := Finite.exists_min R
    let E : Set (Fin m × Fin m) := {e | e.1 < e.2 ∧ (V e.1 ∩ V e.2).Nonempty}
    change E.ncard = m - 1
    have low : m ≤ E.ncard + 1 := by
      have h3 := conn.card_vert_le_card_edgeSet_add_one
      rw [Nat.card_fin] at h3
      have h4 : G.edgeSet ⊆ (fun e : Fin m × Fin m ↦ s(e.1, e.2)) '' E := by
        intro z
        induction z using Sym2.ind with
        | _ a b =>
          intro h
          rcases lt_or_gt_of_ne h.1 with c | c
          · exact ⟨(a, b), ⟨c, h.2⟩, rfl⟩
          · exact ⟨(b, a), ⟨c, by rw [inter_comm]; exact h.2⟩, Sym2.eq_swap⟩
      have h5 := (ncard_le_ncard h4 (toFinite _)).trans (ncard_image_le (toFinite E))
      rw [← Nat.card_coe_set_eq] at h5
      omega
    have up : E.ncard ≤ ({o}ᶜ : Set (Fin m)).ncard := by
      let top : Fin m × Fin m → Fin m := fun e ↦ if R e.1 < R e.2 then e.2 else e.1
      have spec : ∀ e ∈ E, ∃ low, R low < R (top e) ∧ (V (top e) ∩ V low).Nonempty ∧
          (e = (low, top e) ∨ e = (top e, low)) := by
        rintro ⟨a, b⟩ ⟨hab, h⟩
        by_cases c : R a < R b
        · have t : top (a, b) = b := ite_eq_left c
          rw [t]
          exact ⟨a, c, by rw [inter_comm]; exact h, Or.inl rfl⟩
        · have t : top (a, b) = a := ite_eq_right c
          rw [t]
          exact ⟨b, lt_of_le_of_ne (not_lt.1 c) (R1 a b (ne_of_lt hab) h).symm, h,
            Or.inr rfl⟩
      refine ncard_le_ncard_of_injOn top ?_ ?_ (toFinite _)
      · intro e he hc
        obtain ⟨low, l1, -, -⟩ := spec e he
        rw [mem_singleton_iff.1 hc] at l1
        exact absurd l1 (not_lt_of_ge (ho low))
      · intro e he f hf h
        obtain ⟨le, l1, l2, l3⟩ := spec e he
        obtain ⟨lf, k1, k2, k3⟩ := spec f hf
        rw [← h] at k1 k2 k3
        have := R2 _ _ _ l1 k1 l2 k2
        subst this
        rcases l3 with l3 | l3 <;> rcases k3 with k3 | k3
        · rw [l3, k3]
        · have a := he.1
          have b := hf.1
          rw [l3] at a
          rw [k3] at b
          exact absurd (lt_trans a b) (lt_irrefl _)
        · have a := he.1
          have b := hf.1
          rw [l3] at a
          rw [k3] at b
          exact absurd (lt_trans a b) (lt_irrefl _)
        · rw [l3, k3]
    rw [ncard_compl, ncard_singleton, Nat.card_fin] at up
    omega

/-! ### The oscillating function -/

/-- The slowly oscillating sequence of plateau values. -/
noncomputable def al (n : ℕ) : ℝ := (1 + Real.sin (Real.sqrt n)) / 2

lemma al_mem (n : ℕ) : al n ∈ Icc (0 : ℝ) 1 := by
  have h1 := Real.neg_one_le_sin (Real.sqrt n)
  have h2 := Real.sin_le_one (Real.sqrt n)
  constructor <;> unfold al <;> linarith

lemma al_step : Tendsto (fun n ↦ |al (n + 1) - al n|) atTop (𝓝 0) := by
  have lim : Tendsto (fun n : ℕ ↦ (Real.sqrt ((n + 1 : ℕ) : ℝ))⁻¹) atTop (𝓝 0) :=
    tendsto_inv_atTop_zero.comp (Real.tendsto_sqrt_atTop.comp
      (tendsto_natCast_atTop_atTop.comp (tendsto_add_atTop_nat 1)))
  refine squeeze_zero (fun _ ↦ abs_nonneg _) (fun n ↦ ?_) lim
  obtain ⟨a, ha⟩ : ∃ a, a = Real.sqrt ((n + 1 : ℕ) : ℝ) := ⟨_, rfl⟩
  obtain ⟨b, hb⟩ : ∃ b, b = Real.sqrt (n : ℝ) := ⟨_, rfl⟩
  have a0 : 0 < a := by rw [ha]; exact Real.sqrt_pos.2 (by positivity)
  have b0 : 0 ≤ b := hb ▸ Real.sqrt_nonneg _
  have ba : b ≤ a := by
    rw [ha, hb]
    exact Real.sqrt_le_sqrt (by exact_mod_cast Nat.le_succ n)
  have sq : a * a - b * b = 1 := by
    rw [ha, hb, Real.mul_self_sqrt (by positivity), Real.mul_self_sqrt (by positivity)]
    push_cast
    ring
  have d : a - b ≤ a⁻¹ := by
    rw [inv_eq_one_div, le_div_iff₀ a0]
    nlinarith
  have s := Real.lipschitzWith_sin.dist_le_mul a b
  rw [Real.dist_eq, Real.dist_eq, NNReal.coe_one, one_mul, abs_of_nonneg (sub_nonneg.2 ba)] at s
  unfold al
  rw [← ha, ← hb, show (1 + Real.sin a) / 2 - (1 + Real.sin b) / 2 =
    (Real.sin a - Real.sin b) / 2 by ring, abs_div, abs_two]
  have := abs_nonneg (Real.sin a - Real.sin b)
  linarith

lemma al_dense {s : ℝ} (hs : s ∈ Icc (0 : ℝ) 1) {ε : ℝ} (hε : 0 < ε) (N : ℕ) :
    ∃ n, N ≤ n ∧ |al n - s| < ε := by
  have hpi := Real.pi_gt_three
  obtain ⟨k, hk⟩ := exists_nat_gt (max (1 / ε) ((N : ℝ) + 7))
  have k1 : 1 / ε < k := lt_of_le_of_lt (le_max_left _ _) hk
  have k2 : (N : ℝ) + 7 < k := lt_of_le_of_lt (le_max_right _ _) hk
  obtain ⟨T, hT⟩ : ∃ T, T = Real.arcsin (2 * s - 1) + k * (2 * Real.pi) := ⟨_, rfl⟩
  have a1 := Real.neg_pi_div_two_le_arcsin (2 * s - 1)
  have a2 := Real.pi_le_four
  have N0 : (0 : ℝ) ≤ N := Nat.cast_nonneg N
  have Tk : (k : ℝ) ≤ T := by rw [hT]; nlinarith
  have T1 : 1 ≤ T := by linarith
  have sinT : Real.sin T = 2 * s - 1 := by
    rw [hT, Real.sin_add_nat_mul_two_pi, Real.sin_arcsin (by linarith [hs.1])
      (by linarith [hs.2])]
  obtain ⟨n, hn⟩ : ∃ n, n = ⌊T ^ 2⌋₊ := ⟨_, rfl⟩
  have n1 : (n : ℝ) ≤ T ^ 2 := hn ▸ Nat.floor_le (sq_nonneg _)
  have n2 : T ^ 2 < n + 1 := hn ▸ Nat.lt_floor_add_one _
  refine ⟨n, ?_, ?_⟩
  · rw [hn]
    refine Nat.le_floor ?_
    nlinarith
  obtain ⟨b, hb⟩ : ∃ b, b = Real.sqrt (n : ℝ) := ⟨_, rfl⟩
  have b0 : 0 ≤ b := hb ▸ Real.sqrt_nonneg _
  have bb : b * b = n := by rw [hb]; exact Real.mul_self_sqrt (Nat.cast_nonneg _)
  have bT : b ≤ T := by nlinarith
  have d : T - b < ε := by
    have h1 : (T - b) * T ≤ 1 := by nlinarith
    have h2 : 1 < ε * T := by
      rw [div_lt_iff₀ hε] at k1
      nlinarith
    nlinarith
  have l := Real.lipschitzWith_sin.dist_le_mul b T
  rw [Real.dist_eq, Real.dist_eq, NNReal.coe_one, one_mul, abs_sub_comm b,
    abs_of_nonneg (sub_nonneg.2 bT), sinT] at l
  unfold al
  rw [← hb, show (1 + Real.sin b) / 2 - s = (Real.sin b - (2 * s - 1)) / 2 by ring, abs_div,
    abs_two]
  have := abs_nonneg (Real.sin b - (2 * s - 1))
  linarith

/-- Rapidly decreasing radii. -/
structure Scale where
  r : ℕ → ℝ
  zero : r 0 = 1
  pos : ∀ n, 0 < r n
  le : ∀ n, r (n + 1) ≤ r n / 4

/-- The cut-off profile. -/
noncomputable def bump (s : ℝ) : ℝ := max 0 (min 1 (2 - 4 * s))

lemma bump_one {s : ℝ} (h : s ≤ 1 / 4) : bump s = 1 := by
  unfold bump
  rw [min_eq_left (by linarith), max_eq_right zero_le_one]

lemma bump_zero {s : ℝ} (h : 1 / 2 ≤ s) : bump s = 0 := by
  unfold bump
  rw [max_eq_left (le_trans (min_le_right _ _) (by linarith))]

lemma bump_mem (s : ℝ) : bump s ∈ Icc (0 : ℝ) 1 :=
  ⟨le_max_left _ _, max_le zero_le_one (min_le_left _ _)⟩

namespace Scale

variable (S : Scale)

lemma anti : Antitone S.r := antitone_nat_of_succ_le fun n ↦ by
  have := S.le n
  have := S.pos n
  linarith

lemma small (n : ℕ) : S.r n ≤ (1 / 4 : ℝ) ^ n := by
  induction n with
  | zero => simp [S.zero]
  | succ n ih =>
    have := S.le n
    rw [pow_succ]
    linarith

lemma exists_lt {t : ℝ} (ht : 0 < t) : ∃ n, S.r n < t := by
  obtain ⟨n, hn⟩ := exists_pow_lt_of_lt_one ht (by norm_num : (1 / 4 : ℝ) < 1)
  exact ⟨n, (S.small n).trans_lt hn⟩

lemma level {t : ℝ} (ht : 0 < t) (N : ℕ) (h : t < S.r N) :
    ∃ n, N ≤ n ∧ S.r (n + 1) ≤ t ∧ t ≤ S.r n := by
  classical
  have ex := S.exists_lt ht
  have hN : N < Nat.find ex := by
    by_contra hc
    have := S.anti (not_lt.1 hc)
    have := Nat.find_spec ex
    linarith
  obtain ⟨n, hn⟩ := Nat.exists_eq_succ_of_ne_zero (show Nat.find ex ≠ 0 by omega)
  refine ⟨n, by omega, ?_, not_lt.1 (Nat.find_min ex (by omega))⟩
  have := Nat.find_spec ex
  rw [hn] at this
  exact this.le

/-- The oscillating function of the radius. -/
noncomputable def u (t : ℝ) : ℝ :=
  if 0 < t then al 0 + ∑' n, (al (n + 1) - al n) * bump (t / S.r n) else 0

lemma term_zero {t : ℝ} {n : ℕ} (h : S.r n ≤ 2 * t) : bump (t / S.r n) = 0 := by
  refine bump_zero ?_
  rw [le_div_iff₀ (S.pos n)]
  linarith

lemma term_one {t : ℝ} {n : ℕ} (h : 4 * t ≤ S.r n) : bump (t / S.r n) = 1 := by
  refine bump_one ?_
  rw [div_le_iff₀ (S.pos n)]
  linarith

lemma u_sum {t : ℝ} (ht : 0 < t) (M : ℕ) (hM : S.r M ≤ 2 * t) :
    S.u t = al 0 + ∑ n ∈ Finset.range M, (al (n + 1) - al n) * bump (t / S.r n) := by
  rw [u, ite_eq_left ht, tsum_eq_sum]
  intro n hn
  rw [Finset.mem_range, not_lt] at hn
  rw [S.term_zero ((S.anti hn).trans hM), mul_zero]

lemma u_shell {t : ℝ} {n : ℕ} (h1 : S.r (n + 1) ≤ t) (h2 : t ≤ S.r n) :
    S.u t = al n + (al (n + 1) - al n) * bump (t / S.r n) +
      (al (n + 2) - al (n + 1)) * bump (t / S.r (n + 1)) := by
  have ht : 0 < t := (S.pos _).trans_le h1
  have low : ∀ k < n, bump (t / S.r k) = 1 := by
    intro k hk
    refine S.term_one ?_
    have h3 := S.le k
    have h4 := S.anti (show k + 1 ≤ n by omega)
    linarith
  rw [S.u_sum ht (n + 2) (by
    have h3 := S.le (n + 1)
    have h4 := S.pos (n + 1)
    linarith), Finset.sum_range_succ, Finset.sum_range_succ,
    Finset.sum_congr rfl fun k hk ↦ by rw [low k (Finset.mem_range.1 hk), mul_one],
    Finset.sum_range_sub al]
  ring

lemma u_plateau {t : ℝ} {n : ℕ} (h1 : S.r n / 2 ≤ t) (h2 : t ≤ S.r n) : S.u t = al n := by
  have h3 := S.le n
  have h4 := S.pos n
  rw [S.u_shell (n := n) (by linarith) h2, S.term_zero (by linarith),
    S.term_zero (by linarith), mul_zero, mul_zero, add_zero, add_zero]

lemma u_mem (t : ℝ) : S.u t ∈ Icc (0 : ℝ) 1 := by
  by_cases ht : 0 < t
  swap
  · rw [u, ite_eq_right ht]; simp
  by_cases h1 : t < S.r 0
  swap
  · rw [S.u_sum ht 0 (by linarith [S.pos 0, not_lt.1 h1])]
    simpa using al_mem 0
  obtain ⟨n, -, a, b⟩ := S.level ht 0 h1
  rw [S.u_shell a b]
  have conv : ∀ x y c : ℝ, x ∈ Icc (0 : ℝ) 1 → y ∈ Icc (0 : ℝ) 1 → c ∈ Icc (0 : ℝ) 1 →
      x + (y - x) * c ∈ Icc (0 : ℝ) 1 := by
    intro x y c hx hy hc
    constructor <;> nlinarith [hx.1, hx.2, hy.1, hy.2, hc.1, hc.2]
  by_cases h : t < S.r (n + 1) / 2
  · have : bump (t / S.r n) = 1 := S.term_one (by
      have := S.le n
      have := S.pos (n + 1)
      linarith)
    rw [this, mul_one, show al n + (al (n + 1) - al n) = al (n + 1) by ring]
    exact conv _ _ _ (al_mem _) (al_mem _) (bump_mem _)
  · rw [S.term_zero (n := n + 1) (by linarith [not_lt.1 h]), mul_zero, add_zero]
    exact conv _ _ _ (al_mem _) (al_mem _) (bump_mem _)

lemma u_cont : ContinuousOn S.u (Ioi 0) := by
  intro t ht
  have ht' : (0 : ℝ) < t := ht
  obtain ⟨M, hM⟩ := S.exists_lt ht'
  have c : Continuous fun s ↦
      al 0 + ∑ n ∈ Finset.range M, (al (n + 1) - al n) * bump (s / S.r n) := by
    unfold bump
    fun_prop
  refine (c.continuousAt.congr ?_).continuousWithinAt
  filter_upwards [Ioi_mem_nhds (show t / 2 < t by linarith)] with s hs
  have hs' : t / 2 < s := hs
  exact (S.u_sum (by linarith) M (by linarith)).symm

lemma u_near (ε : ℝ) (hε : 0 < ε) : ∃ N, ∀ n, N ≤ n → ∀ t t' : ℝ,
    S.r (n + 1) ≤ t → t ≤ S.r n → S.r (n + 3) ≤ t' → t' ≤ S.r (n - 1) → |S.u t' - S.u t| < ε := by
  obtain ⟨N, hN⟩ := Metric.tendsto_atTop.1 al_step (ε / 10) (by positivity)
  have step : ∀ k, N ≤ k → |al (k + 1) - al k| < ε / 10 := by
    intro k hk
    simpa [Real.dist_eq, abs_abs] using hN k hk
  refine ⟨N + 2, fun n hn t t' h1 h2 h3 h4 ↦ ?_⟩
  have near : ∀ m, N ≤ m → ∀ s, S.r (m + 1) ≤ s → s ≤ S.r m → |S.u s - al m| ≤ ε / 5 := by
    intro m hm s a b
    rw [S.u_shell a b]
    have key : ∀ d c : ℝ, |d| < ε / 10 → c ∈ Icc (0 : ℝ) 1 → |d * c| ≤ ε / 10 := by
      intro d c hd hc
      rw [abs_mul, abs_of_nonneg hc.1]
      exact (mul_le_of_le_one_right (abs_nonneg _) hc.2).trans hd.le
    have k1 := key _ _ (step m hm) (bump_mem (s / S.r m))
    have k2 := key _ _ (step (m + 1) (by omega)) (bump_mem (s / S.r (m + 1)))
    have := abs_add_le ((al (m + 1) - al m) * bump (s / S.r m))
      ((al (m + 2) - al (m + 1)) * bump (s / S.r (m + 1)))
    rw [show m + 1 + 1 = m + 2 from rfl] at k2
    rw [add_assoc, add_sub_cancel_left]
    linarith
  have pick : ∃ m, n - 1 ≤ m ∧ m ≤ n + 2 ∧ S.r (m + 1) ≤ t' ∧ t' ≤ S.r m := by
    have e : n - 1 + 1 = n := by omega
    rcases le_total (S.r n) t' with a | a
    · exact ⟨n - 1, le_rfl, by omega, by rwa [e], h4⟩
    rcases le_total (S.r (n + 1)) t' with b | b
    · exact ⟨n, by omega, by omega, b, a⟩
    rcases le_total (S.r (n + 2)) t' with c | c
    · exact ⟨n + 1, by omega, by omega, c, b⟩
    · exact ⟨n + 2, by omega, le_rfl, h3, c⟩
  obtain ⟨m, m1, m2, m3, m4⟩ := pick
  have d1 := near n (by omega) t h1 h2
  have d2 := near m (by omega) t' m3 m4
  have d3 : |al m - al n| ≤ ε / 5 := by
    have s1 := step (n - 1) (by omega)
    rw [show n - 1 + 1 = n by omega] at s1
    have s2 := step n (by omega)
    have s3 := step (n + 1) (by omega)
    rw [show n + 1 + 1 = n + 2 from rfl] at s3
    rw [abs_lt] at s1 s2 s3
    rw [abs_le]
    rcases (show m = n - 1 ∨ m = n ∨ m = n + 1 ∨ m = n + 2 by omega) with rfl | rfl | rfl | rfl
    all_goals constructor <;> linarith [s1.1, s1.2, s2.1, s2.2, s3.1, s3.2]
  have t1 := abs_sub_le (S.u t') (al m) (S.u t)
  have t2 := abs_sub_le (al m) (al n) (S.u t)
  rw [abs_sub_comm (al n)] at t2
  linarith

end Scale

/-! ### The group of base homeomorphisms -/

lemma exists_action : ∃ φ : FreeGroup ℕ →* Equiv.Perm B, (∀ w, Continuous (φ w)) ∧
    ∀ U : Set B, IsOpen U → U.Nonempty → ∃ w, φ w '' Uᶜ ⊆ U := by
  obtain ⟨b, bc, be, hb⟩ := exists_countable_basis B
  have bne : b.Nonempty := by
    obtain ⟨x⟩ := (inferInstance : Nonempty B)
    obtain ⟨s, hs, -, -⟩ := hb.exists_subset_of_mem_open (mem_univ x) isOpen_univ
    exact ⟨s, hs⟩
  obtain ⟨f, hf⟩ := bc.exists_eq_range bne
  have ne : ∀ n, (f n).Nonempty := by
    intro n
    have : f n ∈ b := hf ▸ mem_range_self n
    exact ne_empty_iff_nonempty.1 fun h ↦ be (h ▸ this)
  have op : ∀ n, IsOpen (f n) := fun n ↦ hb.isOpen (hf ▸ mem_range_self n)
  choose g hg using fun n ↦ compression (f n) (op n) (ne n)
  let φ : FreeGroup ℕ →* Equiv.Perm B := FreeGroup.lift fun n ↦ (g n).toEquiv
  have cont : ∀ w, Continuous (φ w) ∧ Continuous ⇑((φ w)⁻¹ : Equiv.Perm B) := by
    intro w
    induction w using FreeGroup.induction_on with
    | one =>
      rw [map_one, inv_one]
      exact ⟨continuous_id, continuous_id⟩
    | of n =>
      have e : φ (FreeGroup.of n) = (g n).toEquiv := FreeGroup.lift_apply_of
      change Continuous (φ (FreeGroup.of n)) ∧
        Continuous ⇑((φ (FreeGroup.of n))⁻¹ : Equiv.Perm B)
      rw [e]
      exact ⟨(g n).continuous, (g n).symm.continuous⟩
    | inv_of n ih =>
      rw [map_inv, inv_inv]
      exact ⟨ih.2, ih.1⟩
    | mul x y hx hy =>
      rw [map_mul, mul_inv_rev]
      exact ⟨hx.1.comp hy.1, hy.2.comp hx.2⟩
  refine ⟨φ, fun w ↦ (cont w).1, fun U hU hne ↦ ?_⟩
  obtain ⟨x, hx⟩ := hne
  obtain ⟨s, hs, hxs, hsU⟩ := hb.exists_subset_of_mem_open hx hU
  rw [hf] at hs
  obtain ⟨n, rfl⟩ := hs
  refine ⟨FreeGroup.of n, ?_⟩
  have e : φ (FreeGroup.of n) = (g n).toEquiv := FreeGroup.lift_apply_of
  rw [e]
  exact (image_mono (compl_subset_compl.2 hsU)).trans ((hg n).trans hsU)

/-- The countable group action used for the blow-up. -/
noncomputable def act : FreeGroup ℕ →* Equiv.Perm B := exists_action.choose

lemma act_cont (w : FreeGroup ℕ) : Continuous (act w) := exists_action.choose_spec.1 w

lemma act_compress (U : Set B) (hU : IsOpen U) (h : U.Nonempty) : ∃ w, act w '' Uᶜ ⊆ U :=
  exists_action.choose_spec.2 U hU h

lemma act_inv (w : FreeGroup ℕ) (x : B) : act w⁻¹ (act w x) = x := by
  rw [map_inv]; exact (act w).symm_apply_apply x

lemma act_inv' (w : FreeGroup ℕ) (x : B) : act w (act w⁻¹ x) = x := by
  rw [map_inv]; exact (act w).apply_symm_apply x

lemma act_mul (w v : FreeGroup ℕ) (x : B) : act (w * v) x = act w (act v x) := by
  rw [map_mul]; rfl

/-- The starting point of the orbit. -/
noncomputable def p0 : B := Classical.arbitrary B

/-- The orbit which is blown up. -/
noncomputable def D : Set B := range fun w ↦ act w p0

lemma D_inv (w : FreeGroup ℕ) {x : B} : act w x ∈ D ↔ x ∈ D := by
  constructor
  · rintro ⟨v, hv⟩
    exact ⟨w⁻¹ * v, by
      change act (w⁻¹ * v) p0 = x
      rw [act_mul, show act v p0 = act w x from hv, act_inv]⟩
  · rintro ⟨v, rfl⟩
    exact ⟨w * v, act_mul _ _ _⟩

instance : Countable D := (countable_range _).to_subtype

lemma p0_mem : p0 ∈ D := ⟨1, by simp⟩

lemma D_dense : Dense D := by
  rw [dense_iff_inter_open]
  intro U hU hne
  by_cases h : p0 ∈ U
  · exact ⟨p0, h, p0_mem⟩
  obtain ⟨w, hw⟩ := act_compress U hU hne
  exact ⟨act w p0, hw ⟨p0, h, rfl⟩, w, rfl⟩

lemma point_not_open (x : B) : ¬IsOpen ({x} : Set B) := by
  intro h
  have : ({x} : Set B) = univ := IsClopen.eq_univ ⟨isClosed_singleton, h⟩ (singleton_nonempty x)
  obtain ⟨y, hy⟩ := exists_ne x
  exact hy (by
    have : y ∈ ({x} : Set B) := this ▸ mem_univ y
    exact this)

lemma Dc_dense : Dense (Dᶜ : Set B) := by
  have e : (Dᶜ : Set B) = ⋂ p : D, {(p : B)}ᶜ := by
    ext x
    simp only [mem_compl_iff, mem_iInter, mem_singleton_iff]
    exact ⟨fun h p e ↦ h (e ▸ p.property), fun h hx ↦ h ⟨x, hx⟩ rfl⟩
  rw [e]
  refine dense_iInter_of_isOpen (fun p ↦ isClosed_singleton.isOpen_compl) fun p ↦ ?_
  rw [← interior_eq_empty_iff_dense_compl, eq_empty_iff_forall_notMem]
  intro x hx
  have h1 := interior_subset hx
  have h2 : interior ({(p : B)} : Set B) = {(p : B)} :=
    (subset_singleton_iff_eq.1 interior_subset).resolve_left
      (ne_empty_iff_nonempty.2 ⟨x, hx⟩)
  exact point_not_open (p : B) (h2 ▸ isOpen_interior)

/-! ### Choosing the radii -/

/-- An enumeration of the acting group. -/
noncomputable def en : ℕ → FreeGroup ℕ := (exists_surjective_nat (FreeGroup ℕ)).choose

lemma en_surj : Surjective en := (exists_surjective_nat (FreeGroup ℕ)).choose_spec

lemma unif (n : ℕ) (ε : ℝ) (hε : 0 < ε) : ∃ δ > 0, ∀ i ≤ n, ∀ x y : B, dist x y ≤ δ →
    dist (act (en i) x) (act (en i) y) < ε ∧ dist (act (en i)⁻¹ x) (act (en i)⁻¹ y) < ε := by
  have one : ∀ w, ∀ᶠ δ in 𝓝[>] (0 : ℝ), ∀ x y : B, dist x y ≤ δ →
      dist (act w x) (act w y) < ε := by
    intro w
    obtain ⟨d, hd, h⟩ := Metric.uniformContinuous_iff.1
      (CompactSpace.uniformContinuous_of_continuous (act_cont w)) ε hε
    filter_upwards [Ioo_mem_nhdsGT hd] with δ hδ x y hxy
    exact h (hxy.trans_lt hδ.2)
  have all : ∀ᶠ δ in 𝓝[>] (0 : ℝ), ∀ i ∈ Iic n, ∀ x y : B, dist x y ≤ δ →
      dist (act (en i) x) (act (en i) y) < ε ∧ dist (act (en i)⁻¹ x) (act (en i)⁻¹ y) < ε := by
    rw [(finite_Iic n).eventually_all]
    intro i _
    filter_upwards [one (en i), one (en i)⁻¹] with δ h1 h2 x y hxy
    exact ⟨h1 x y hxy, h2 x y hxy⟩
  obtain ⟨δ, h, hδ⟩ := (all.and self_mem_nhdsWithin).exists
  exact ⟨δ, hδ, h⟩

lemma exists_scale : ∃ S : Scale, ∀ n, ∀ i ≤ n, ∀ x y : B, dist x y ≤ S.r (n + 1) →
    dist (act (en i) x) (act (en i) y) < S.r n ∧
      dist (act (en i)⁻¹ x) (act (en i)⁻¹ y) < S.r n := by
  have step : ∀ n (ρ : ℝ), 0 < ρ → ∃ σ : ℝ, 0 < σ ∧ σ ≤ ρ / 4 ∧ ∀ i ≤ n, ∀ x y : B,
      dist x y ≤ σ → dist (act (en i) x) (act (en i) y) < ρ ∧
        dist (act (en i)⁻¹ x) (act (en i)⁻¹ y) < ρ := by
    intro n ρ hρ
    obtain ⟨δ, hδ, h⟩ := unif n ρ hρ
    refine ⟨min δ (ρ / 4), lt_min hδ (by positivity), min_le_right _ _, fun i hi x y hxy ↦ ?_⟩
    exact h i hi x y (hxy.trans (min_le_left _ _))
  obtain ⟨v, v0, hv⟩ := dep_choice (α := ℝ) (fun _ ρ ↦ 0 < ρ)
    (fun n ρ σ ↦ σ ≤ ρ / 4 ∧ ∀ i ≤ n, ∀ x y : B, dist x y ≤ σ →
      dist (act (en i) x) (act (en i) y) < ρ ∧ dist (act (en i)⁻¹ x) (act (en i)⁻¹ y) < ρ)
    1 one_pos (by
      intro n ρ hρ
      obtain ⟨σ, h1, h2, h3⟩ := step n ρ hρ
      exact ⟨σ, h1, h2, h3⟩)
  exact ⟨⟨v, v0, fun n ↦ (hv n).1, fun n ↦ (hv n).2.1⟩, fun n ↦ (hv n).2.2⟩

/-- The radii used for the blow-up. -/
noncomputable def sc : Scale := exists_scale.choose

/-- The oscillating coordinate attached to `p`. -/
noncomputable def th (p x : B) : ℝ := sc.u (dist x p)

lemma th_cont {p x : B} (h : x ≠ p) : ContinuousAt (th p) x := by
  have h1 : (0 : ℝ) < dist x p := dist_pos.2 h
  have h2 : ContinuousAt (fun y : B ↦ dist y p) x :=
    (Continuous.dist continuous_id continuous_const).continuousAt
  exact ContinuousAt.comp (g := sc.u) (f := fun y : B ↦ dist y p)
    (sc.u_cont.continuousAt (Ioi_mem_nhds h1)) h2

/-- The change of the coordinate under a homeomorphism. -/
noncomputable def dl (w : FreeGroup ℕ) (q x : B) : ℝ := th q (act w x) - th (act w⁻¹ q) x

lemma dl_cont (w : FreeGroup ℕ) (q : B) : Continuous (dl w q) := by
  rw [continuous_iff_continuousAt]
  intro x
  by_cases h : x = act w⁻¹ q
  swap
  · have h' : act w x ≠ q := fun e ↦ h (by rw [← e, act_inv])
    exact ((th_cont h').comp (act_cont w).continuousAt).sub (th_cont h)
  subst h
  have v0 : dl w q (act w⁻¹ q) = 0 := by
    simp only [dl, th, act_inv', dist_self, sub_self]
  rw [ContinuousAt, v0, Metric.tendsto_nhds_nhds]
  intro ε hε
  obtain ⟨N, hN⟩ := sc.u_near ε hε
  obtain ⟨i, hi⟩ := en_surj w
  obtain ⟨M, hM1, hM2⟩ : ∃ M, N ≤ M ∧ i + 1 ≤ M :=
    ⟨max N (i + 1), le_max_left _ _, le_max_right _ _⟩
  refine ⟨sc.r (M + 1), sc.pos _, fun x hx ↦ ?_⟩
  by_cases e : x = act w⁻¹ q
  · rw [e, v0, dist_self]; exact hε
  have t0 : 0 < dist x (act w⁻¹ q) := dist_pos.2 e
  obtain ⟨n, hn, a, b⟩ := sc.level t0 (M + 1) hx
  have hs := exists_scale.choose_spec
  have up : dist (act w x) q ≤ sc.r (n - 1) := by
    have h := (hs (n - 1) i (by omega) x (act w⁻¹ q)
      (by rwa [show n - 1 + 1 = n by omega])).1
    rw [hi, act_inv'] at h
    exact h.le
  have dn : sc.r (n + 3) ≤ dist (act w x) q := by
    by_contra hc
    have h1 := (hs (n + 2) i (by omega) (act w x) q (not_le.1 hc).le).2
    rw [hi, act_inv] at h1
    have h2 := sc.anti (show n + 1 ≤ n + 2 by omega)
    change dist x (act w⁻¹ q) < sc.r (n + 2) at h1
    have h3 := sc.le (n + 1)
    have h4 := sc.pos (n + 1)
    change sc.r (n + 2) ≤ sc.r (n + 1) / 4 at h3
    linarith
  rw [Real.dist_eq, sub_zero]
  exact hN n (by omega) _ _ a b dn up

/-! ### The blown-up continuum -/

/-- The graph of the oscillating coordinates off the orbit. -/
noncomputable def graph : Set (B × (D → ℝ)) := (fun x ↦ (x, fun p : D ↦ th p x)) '' Dᶜ

/-- The counterexample: the closure of the graph. -/
abbrev Y : Type := closure graph

/-- The projection to the base. -/
def base (y : Y) : B := y.val.1

/-- The coordinate of a point at `p`. -/
def co (y : Y) (p : D) : ℝ := y.val.2 p

lemma base_cont : Continuous base := continuous_fst.comp continuous_subtypeVal

lemma co_cont (p : D) : Continuous fun y ↦ co y p :=
  (continuous_apply p).comp (continuous_snd.comp continuous_subtypeVal)

lemma graph_box : closure graph ⊆ univ ×ˢ univ.pi fun _ ↦ Icc (0 : ℝ) 1 := by
  refine closure_minimal ?_ (isClosed_univ.prod (isClosed_set_pi fun _ _ ↦ isClosed_Icc))
  rintro _ ⟨x, -, rfl⟩
  exact ⟨mem_univ _, fun p _ ↦ sc.u_mem _⟩

instance : CompactSpace Y := by
  refine isCompact_iff_compactSpace.1 (IsCompact.of_isClosed_subset ?_ isClosed_closure graph_box)
  exact isCompact_univ.prod (isCompact_univ_pi fun _ ↦ isCompact_Icc)

lemma co_mem (y : Y) (p : D) : co y p ∈ Icc (0 : ℝ) 1 := (graph_box y.property).2 p (mem_univ _)

lemma co_eq (y : Y) (p : D) (h : base y ≠ p) : co y p = th p (base y) := by
  have key : ∀ z ∈ closure graph, z.1 ≠ (p : B) → z.2 p = th p z.1 := by
    intro z hz hne
    obtain ⟨f, hf, hlim⟩ := mem_closure_iff_seq_limit.1 hz
    have h1 : Tendsto (fun n ↦ (f n).1) atTop (𝓝 z.1) := (continuous_fst.tendsto _).comp hlim
    have h2 : Tendsto (fun n ↦ (f n).2 p) atTop (𝓝 (z.2 p)) :=
      (((continuous_apply p).comp continuous_snd).tendsto _).comp hlim
    have h3 : Tendsto (fun n ↦ th p (f n).1) atTop (𝓝 (th p z.1)) := (th_cont hne).tendsto.comp h1
    refine tendsto_nhds_unique h2 (h3.congr fun n ↦ ?_)
    obtain ⟨x, -, e⟩ := hf n
    rw [← e]
  exact key y.val y.property h

lemma base_surj : Surjective base := by
  intro x
  have c : IsClosed (range base) := (isCompact_range base_cont).isClosed
  have sub : (Dᶜ : Set B) ⊆ range base := fun z hz ↦
    ⟨⟨_, subset_closure ⟨z, hz, rfl⟩⟩, rfl⟩
  have : closure (Dᶜ : Set B) ⊆ range base := closure_minimal sub c
  exact this (Dc_dense x)

lemma Y_ext {y z : Y} (h1 : base y = base z) (h2 : ∀ p : D, co y p = co z p) : y = z :=
  Subtype.ext (Prod.ext h1 (funext h2))

/-- Every value of the free coordinate occurs over a point of the orbit. -/
lemma fibre (p : D) (s : ℝ) (hs : s ∈ Icc (0 : ℝ) 1) :
    ∃ y : Y, base y = p ∧ co y p = s ∧ ∀ q : D, q ≠ p → co y q = th q p := by
  classical
  obtain ⟨z, hz⟩ := exists_ne (p : B)
  have d0 : 0 < dist z p := dist_pos.2 hz
  obtain ⟨N0, hN0⟩ := sc.exists_lt d0
  have pick : ∀ k : ℕ, ∃ x : B, x ∈ Dᶜ ∧ dist x p ≤ sc.r k ∧ |th p x - s| < 1 / (k + 1) := by
    intro k
    obtain ⟨n, hn, h⟩ := al_dense hs (ε := 1 / (k + 1)) (by positivity) (max k N0)
    have rn := sc.pos n
    have rz : sc.r n ≤ dist z p :=
      (sc.anti (le_trans (le_max_right _ _) hn)).trans hN0.le
    obtain ⟨y, -, hy⟩ := isPreconnected_univ.intermediate_value (mem_univ (p : B)) (mem_univ z)
      (continuous_id.dist continuous_const : Continuous fun x : B ↦ dist x p).continuousOn
      (show 3 / 4 * sc.r n ∈ Icc (dist (p : B) p) (dist z p) from
        ⟨by rw [dist_self]; linarith, by linarith⟩)
    let O : Set B := (fun x ↦ dist x p) ⁻¹' Ioo (sc.r n / 2) (sc.r n)
    have Oo : IsOpen O := isOpen_Ioo.preimage (continuous_id.dist continuous_const)
    have yO : y ∈ O := by
      change dist y p ∈ Ioo (sc.r n / 2) (sc.r n)
      have : dist y p = 3 / 4 * sc.r n := hy
      rw [this]
      constructor <;> linarith
    obtain ⟨x, hxO, hxD⟩ := Dc_dense.inter_open_nonempty O Oo ⟨y, yO⟩
    refine ⟨x, hxD, hxO.2.le.trans (sc.anti (le_trans (le_max_left _ _) hn)), ?_⟩
    have : th p x = al n := sc.u_plateau hxO.1.le hxO.2.le
    rwa [this]
  choose x hxD hxd hxs using pick
  have xlim : Tendsto x atTop (𝓝 (p : B)) := by
    rw [tendsto_iff_dist_tendsto_zero]
    refine squeeze_zero (fun _ ↦ dist_nonneg) (fun k ↦ (hxd k).trans (sc.small k)) ?_
    exact tendsto_pow_atTop_nhds_zero_of_lt_one (by norm_num) (by norm_num)
  let w : D → ℝ := fun q ↦ if q = p then s else th q p
  have mem : ((p : B), w) ∈ closure graph := by
    refine mem_closure_of_tendsto (f := fun k ↦ (x k, fun q : D ↦ th q (x k))) (b := atTop)
      (xlim.prodMk_nhds (tendsto_pi_nhds.2 fun q ↦ ?_))
      (Eventually.of_forall fun k ↦ ⟨x k, hxD k, rfl⟩)
    by_cases hq : q = p
    · subst hq
      simp only [w, ite_eq_left]
      rw [tendsto_iff_dist_tendsto_zero]
      refine squeeze_zero (fun _ ↦ dist_nonneg) (fun k ↦ ?_) tendsto_one_div_add_atTop_nhds_zero_nat
      rw [Real.dist_eq]
      exact (hxs k).le
    · simp only [w, ite_eq_right hq]
      have : (p : B) ≠ q := fun e ↦ hq (Subtype.ext e).symm
      exact (th_cont this).tendsto.comp xlim
  exact ⟨⟨_, mem⟩, rfl, ite_eq_left rfl, fun q hq ↦ ite_eq_right hq⟩

/-- The arc over the starting point. -/
lemma arc : ∃ e : unitInterval → Y, Continuous e ∧ Injective e := by
  classical
  let p : D := ⟨p0, p0_mem⟩
  choose e hb hs ho using fun t : unitInterval ↦ fibre p t t.property
  refine ⟨e, ?_, fun a b h ↦ Subtype.ext (by rw [← hs a, ← hs b, h])⟩
  refine Continuous.subtype_mk (p := (· ∈ closure graph)) (f := fun t ↦ (e t).val) ?_
    (fun t ↦ (e t).property)
  refine Continuous.prodMk ?_ (continuous_pi fun q ↦ ?_)
  · have : (fun t ↦ (e t).val.1) = fun _ ↦ (p : B) := funext hb
    rw [this]; exact continuous_const
  · by_cases hq : q = p
    · have : (fun t ↦ (e t).val.2 q) = fun t : unitInterval ↦ (t : ℝ) :=
        funext fun t ↦ hq ▸ hs t
      rw [this]; exact continuous_subtypeVal
    · have : (fun t ↦ (e t).val.2 q) = fun _ ↦ th q p := funext fun t ↦ ho t q hq
      rw [this]; exact continuous_const

instance : Nontrivial Y := by
  obtain ⟨e, -, he⟩ := arc
  exact he.nontrivial

instance : ConnectedSpace Y := by
  classical
  have : PreconnectedSpace Y := by
    refine preconnectedSpace_of_forall_constant fun f hf a b ↦ ?_
    have fib : ∀ y z : Y, base y = base z → f y = f z := by
      intro y z h
      by_cases hD : base y ∈ D
      swap
      · refine congrArg f (Y_ext h fun p ↦ ?_)
        have h1 : base y ≠ p := fun e ↦ hD (e ▸ p.property)
        rw [co_eq y p h1, co_eq z p (h ▸ h1), h]
      let p : D := ⟨base y, hD⟩
      choose e hb hs ho using fun t : unitInterval ↦ fibre p t t.property
      have ec : Continuous e := by
        refine Continuous.subtype_mk (p := (· ∈ closure graph)) (f := fun t ↦ (e t).val) ?_
          (fun t ↦ (e t).property)
        refine Continuous.prodMk ?_ (continuous_pi fun q ↦ ?_)
        · have : (fun t ↦ (e t).val.1) = fun _ ↦ (p : B) := funext hb
          rw [this]; exact continuous_const
        · by_cases hq : q = p
          · have : (fun t ↦ (e t).val.2 q) = fun t : unitInterval ↦ (t : ℝ) :=
              funext fun t ↦ hq ▸ hs t
            rw [this]; exact continuous_subtypeVal
          · have : (fun t ↦ (e t).val.2 q) = fun _ ↦ th q p := funext fun t ↦ ho t q hq
            rw [this]; exact continuous_const
      have onf : ∀ v : Y, base v = p → v = e ⟨co v p, co_mem v p⟩ := by
        intro v hv
        refine Y_ext (hv.trans (hb _).symm) fun q ↦ ?_
        by_cases hq : q = p
        · rw [hq]; exact (hs ⟨co v p, co_mem v p⟩).symm
        · have h1 : base v ≠ q := fun e' ↦ hq (Subtype.ext (e'.symm.trans hv))
          rw [co_eq v q h1, hv]
          exact (ho _ q hq).symm
      rw [onf y rfl, onf z h.symm]
      exact (hf.comp ec).isConst_of_preconnectedSpace _ _
    let g : B → Bool := fun x ↦ f (base_surj x).choose
    have gf : ∀ y, g (base y) = f y := fun y ↦ fib _ _ (base_surj (base y)).choose_spec
    have gc : Continuous g := by
      have q : IsQuotientMap base := base_cont.isClosedMap.isQuotientMap base_cont base_surj
      rw [q.continuous_iff]
      have : g ∘ base = f := funext gf
      rwa [this]
    rw [← gf a, ← gf b]
    exact gc.isConst_of_preconnectedSpace _ _
  have : Nonempty Y := by
    obtain ⟨y, -⟩ := base_surj p0
    exact ⟨y⟩
  exact ⟨this⟩

lemma dense_graph (A : Set Y) (hA : IsClosed A) (h : ∀ y : Y, base y ∉ D → y ∈ A) : A = univ := by
  refine eq_univ_of_forall fun y ↦ ?_
  have : closure A = A := hA.closure_eq
  rw [← this, closure_subtype]
  refine closure_minimal ?_ isClosed_closure y.property
  intro z hz
  have zc : z ∈ closure graph := subset_closure hz
  obtain ⟨x, hx, e⟩ := hz
  refine subset_closure ⟨⟨z, zc⟩, h _ ?_, rfl⟩
  change z.1 ∉ D
  rw [← e]
  exact hx

lemma full (A : Set Y) (hA : IsClosed A) (h : base '' A = univ) : A = univ := by
  refine dense_graph A hA fun y hy ↦ ?_
  have : base y ∈ base '' A := h ▸ mem_univ _
  obtain ⟨z, hz, e⟩ := this
  have : z = y := by
    refine Y_ext e fun p ↦ ?_
    have h1 : base y ≠ p := fun e' ↦ hy (e' ▸ p.property)
    rw [co_eq y p h1, co_eq z p (e ▸ h1), e]
  exact this ▸ hz

lemma Y_indecomposable : IsIndecomposableContinuum Y := by
  have c : IsContinuum Y := ⟨inferInstance, inferInstance, inferInstance, inferInstance⟩
  refine ⟨c, ?_⟩
  rintro ⟨-, A, A', hc, hA, na, hc', hA', na', hu⟩
  have := indecomposable (base '' A) (base '' A') (hc.image base_cont).isClosed
    (hA.isPreconnected.image _ base_cont.continuousOn) (hc'.image base_cont).isClosed
    (hA'.isPreconnected.image _ base_cont.continuousOn)
    (by rw [← image_union, hu, image_univ, base_surj.range_eq])
  rcases this with h | h
  · exact na (full A hc.isClosed h)
  · exact na' (full A' hc'.isClosed h)

/-! ### Invertibility -/

/-- The lift of a base homeomorphism to the ambient product. -/
noncomputable def lft (w : FreeGroup ℕ) (z : B × (D → ℝ)) : B × (D → ℝ) :=
  (act w z.1, fun q ↦ z.2 ⟨act w⁻¹ q, (D_inv _).2 q.property⟩ + dl w q z.1)

lemma lft_cont (w : FreeGroup ℕ) : Continuous (lft w) := by
  refine ((act_cont w).comp continuous_fst).prodMk (continuous_pi fun q ↦ ?_)
  exact ((continuous_apply _).comp continuous_snd).add ((dl_cont w q).comp continuous_fst)

lemma lft_graph (w : FreeGroup ℕ) {x : B} (_hx : x ∈ Dᶜ) :
    lft w (x, fun p : D ↦ th p x) = (act w x, fun p : D ↦ th p (act w x)) := by
  refine Prod.ext rfl (funext fun q ↦ ?_)
  change th (act w⁻¹ q) x + dl w q x = th q (act w x)
  unfold dl
  ring

lemma lft_maps (w : FreeGroup ℕ) : MapsTo (lft w) (closure graph) (closure graph) := by
  refine MapsTo.closure ?_ (lft_cont w)
  rintro _ ⟨x, hx, rfl⟩
  exact ⟨act w x, fun h ↦ hx ((D_inv w).1 h), (lft_graph w hx).symm⟩

lemma lft_inv (w v : FreeGroup ℕ) (h : ∀ x, act v (act w x) = x) :
    ∀ z ∈ closure graph, lft v (lft w z) = z := by
  have : EqOn (lft v ∘ lft w) id graph := by
    rintro _ ⟨x, hx, rfl⟩
    rw [Function.comp_apply, lft_graph w hx, lft_graph v fun h' ↦ hx ((D_inv w).1 h'), h]
    rfl
  exact fun z hz ↦ this.closure ((lft_cont v).comp (lft_cont w)) continuous_id hz

lemma Y_invertible : IsInvertibleSpace Y := by
  intro U hU hne
  let V : Set B := (base '' Uᶜ)ᶜ
  have Vo : IsOpen V := (base_cont.isClosedMap _ hU.isClosed_compl).isOpen_compl
  have Vne : V.Nonempty := by
    by_contra h
    have all : base '' Uᶜ = univ := by
      rw [not_nonempty_iff_eq_empty] at h
      exact compl_empty_iff.1 h
    have := full _ hU.isClosed_compl all
    obtain ⟨y, hy⟩ := hne
    have : y ∈ Uᶜ := this ▸ mem_univ _
    exact this hy
  obtain ⟨w, hw⟩ := act_compress V Vo Vne
  let h : Y ≃ₜ Y :=
    { toFun := (lft_maps w).restrict
      invFun := (lft_maps w⁻¹).restrict
      left_inv := fun y ↦ Subtype.ext (lft_inv w w⁻¹ (act_inv w) _ y.property)
      right_inv := fun y ↦ Subtype.ext (lft_inv w⁻¹ w (act_inv' w) _ y.property)
      continuous_toFun := (lft_cont w).restrict _
      continuous_invFun := (lft_cont w⁻¹).restrict _ }
  refine ⟨h, ?_⟩
  rintro _ ⟨y, hy, rfl⟩
  have h1 : base y ∈ Vᶜ := not_not.2 ⟨y, hy, rfl⟩
  have h2 : base (h y) ∈ V := hw ⟨_, h1, rfl⟩
  by_contra hc
  exact h2 ⟨h y, hc, rfl⟩

/-! ### Tree-likeness -/

lemma lebesgue {k : ℕ} (W : Fin k → Set Y) (hW : ∀ i, IsOpen (W i)) (hcov : ⋃ i, W i = univ) :
    ∃ F : Finset D, ∃ η > 0, ∀ S : Set Y, S.Nonempty →
      (∀ a ∈ S, ∀ b ∈ S, dist (base a) (base b) < η ∧ ∀ p ∈ F, |co a p - co b p| < η) →
      ∃ i, S ⊆ W i := by
  classical
  have loc : ∀ y : Y, ∃ i, ∃ F : Finset D, ∃ η > 0, ∀ v : Y, dist (base v) (base y) < η →
      (∀ p ∈ F, |co v p - co y p| < η) → v ∈ W i := by
    intro y
    obtain ⟨i, hi⟩ := mem_iUnion.1 (hcov ▸ mem_univ y)
    obtain ⟨O, hO, e⟩ := isOpen_induced_iff.1 (hW i)
    have hy : y.val ∈ O := by
      have : y ∈ Subtype.val ⁻¹' O := e.symm ▸ hi
      exact this
    obtain ⟨O1, O2, h1, h2, m1, m2, sub⟩ := isOpen_prod_iff.1 hO _ _ hy
    obtain ⟨η1, hη1, b1⟩ := Metric.isOpen_iff.1 h1 _ m1
    obtain ⟨I, u, hu, hI⟩ := isOpen_pi_iff.1 h2 _ m2
    have : ∀ᶠ δ in 𝓝[>] (0 : ℝ), δ < η1 ∧ ∀ p ∈ I, Metric.ball (y.val.2 p) δ ⊆ u p := by
      refine Eventually.and ?_ ?_
      · filter_upwards [Ioo_mem_nhdsGT hη1] with δ hδ using hδ.2
      rw [I.eventually_all]
      intro p hp
      obtain ⟨ε, hε, b⟩ := Metric.isOpen_iff.1 (hu p hp).1 _ (hu p hp).2
      filter_upwards [Ioo_mem_nhdsGT hε] with δ hδ
      exact (Metric.ball_subset_ball hδ.2.le).trans b
    obtain ⟨δ, ⟨d1, d2⟩, d0⟩ := (this.and self_mem_nhdsWithin).exists
    refine ⟨i, I, δ, d0, fun v hv hp ↦ ?_⟩
    rw [← e]
    change v.val ∈ O
    refine sub ⟨b1 (lt_trans hv d1), hI fun p hpI ↦ d2 p hpI ?_⟩
    rw [Metric.mem_ball, Real.dist_eq]
    exact hp p hpI
  choose i F η hη hv using loc
  let N : Y → Set Y := fun y ↦
    {v | dist (base v) (base y) < η y / 2 ∧ ∀ p ∈ F y, |co v p - co y p| < η y / 2}
  have No : ∀ y, IsOpen (N y) := by
    intro y
    have e : N y = {v | dist (base v) (base y) < η y / 2} ∩
        ⋂ p ∈ F y, {v | |co v p - co y p| < η y / 2} := by
      ext v
      simp [N]
    rw [e]
    refine (isOpen_lt (base_cont.dist continuous_const) continuous_const).inter
      (isOpen_biInter_finset fun p _ ↦ ?_)
    exact isOpen_lt ((co_cont p).sub continuous_const).abs continuous_const
  have self : ∀ y, y ∈ N y := by
    intro y
    have := hη y
    exact ⟨by rw [dist_self]; positivity, fun p _ ↦ by rw [sub_self, abs_zero]; positivity⟩
  obtain ⟨T, hT⟩ := isCompact_univ.elim_finite_subcover N No
    (fun y _ ↦ mem_iUnion.2 ⟨y, self y⟩)
  have Tne : T.Nonempty := by
    obtain ⟨y⟩ := (inferInstance : Nonempty Y)
    obtain ⟨z, hz, -⟩ := mem_iUnion₂.1 (hT (mem_univ y))
    exact ⟨z, hz⟩
  refine ⟨T.biUnion F, T.inf' Tne fun y ↦ η y / 2,
    (Finset.lt_inf'_iff _).2 fun y _ ↦ half_pos (hη y), fun S ⟨a, ha⟩ hS ↦ ?_⟩
  obtain ⟨y, hy, hay⟩ := mem_iUnion₂.1 (hT (mem_univ a))
  refine ⟨i y, fun b hb ↦ ?_⟩
  have le : (T.inf' Tne fun y ↦ η y / 2) ≤ η y / 2 := Finset.inf'_le _ hy
  obtain ⟨h1, h2⟩ := hS b hb a ha
  refine hv y b ?_ fun p hp ↦ ?_
  · have := dist_triangle (base b) (base a) (base y)
    linarith [hay.1]
  · have h3 := h2 p (Finset.mem_biUnion.2 ⟨y, hy, hp⟩)
    have h4 := hay.2 p hp
    have := abs_sub_le (co b p) (co a p) (co y p)
    linarith

/-- At small enough scales the chosen centres are far apart, and the other coordinates are nearly
constant near each of them. -/
lemma eventually_radius (F : Finset D) (η : ℝ) (hη : 0 < η) :
    ∀ᶠ n in atTop, sc.r n < η / 8 ∧ ∀ p ∈ F, ∀ q ∈ F, q ≠ p →
      4 * sc.r n < dist (p : B) q ∧
        ∀ x : B, dist x p < sc.r n → |th q x - th q p| < η / 2 := by
  classical
  have rlim : Tendsto sc.r atTop (𝓝 0) :=
    squeeze_zero (fun n ↦ (sc.pos n).le) sc.small
      (tendsto_pow_atTop_nhds_zero_of_lt_one (by norm_num) (by norm_num))
  have small : ∀ c : ℝ, 0 < c → ∀ᶠ n in atTop, sc.r n < c := fun c hc ↦
    rlim.eventually (gt_mem_nhds hc)
  refine (small _ (by positivity)).and ?_
  rw [F.eventually_all]
  intro p _
  rw [F.eventually_all]
  intro q _
  by_cases h : q = p
  · exact Eventually.of_forall fun n hn ↦ absurd h hn
  have hpq : (p : B) ≠ q := fun e ↦ h (Subtype.ext e).symm
  obtain ⟨δ, hδ, hc⟩ := Metric.continuousAt_iff.1 (th_cont hpq) (η / 2) (by positivity)
  have d0 : 0 < dist (p : B) q := dist_pos.2 hpq
  filter_upwards [small _ hδ, small _ (show 0 < dist (p : B) q / 4 by positivity)] with n h1 h2 _
  refine ⟨by linarith, fun x hx ↦ ?_⟩
  have := hc (hx.trans h1)
  rwa [Real.dist_eq] at this

/-- The coordinates are equicontinuous away from their centres. -/
lemma eventually_uniform (F : Finset D) (r η : ℝ) (r0 : 0 < r) (hη : 0 < η) :
    ∀ᶠ δ in 𝓝[>] (0 : ℝ), ∀ p ∈ F, ∀ x y : B, r / 2 ≤ dist x p → r / 2 ≤ dist y p →
      dist x y < δ → |th p x - th p y| < η := by
  rw [F.eventually_all]
  intro p _
  have far : IsCompact {x : B | r / 2 ≤ dist x p} :=
    (isClosed_le continuous_const (continuous_id.dist continuous_const)).isCompact
  have co' : ContinuousOn (th p) {x : B | r / 2 ≤ dist x p} := by
    intro x hx
    have : x ≠ (p : B) := by
      intro e
      have : r / 2 ≤ dist x p := hx
      rw [e, dist_self] at this
      linarith
    exact (th_cont this).continuousWithinAt
  obtain ⟨d, hd, h⟩ := Metric.uniformContinuousOn_iff.1
    (far.uniformContinuousOn_of_continuous co') η hη
  filter_upwards [Ioo_mem_nhdsGT hd] with δ hδ x y hx hy hxy
  have := h x hx y hy (hxy.trans hδ.2)
  rwa [Real.dist_eq] at this

/-- The first index of the maximal run of indices not satisfying `far` which contains `v`. -/
noncomputable def runStart (far : ℕ → Prop) (v : ℕ) : ℕ :=
  sInf {s | s ≤ v ∧ ∀ u, s ≤ u → u ≤ v → ¬far u}

lemma runStart_spec (far : ℕ → Prop) (v : ℕ) (h : ¬far v) :
    runStart far v ≤ v ∧ ∀ u, runStart far v ≤ u → u ≤ v → ¬far u :=
  Nat.sInf_mem (s := {s | s ≤ v ∧ ∀ u, s ≤ u → u ≤ v → ¬far u})
    ⟨v, le_rfl, fun _ h1 h2 ↦ (le_antisymm h2 h1) ▸ h⟩

lemma runStart_start (far : ℕ → Prop) (v : ℕ) (h1 : far v) (h2 : ¬far (v + 1)) :
    runStart far (v + 1) = v + 1 := by
  obtain ⟨a, b⟩ := runStart_spec far _ h2
  by_contra h
  exact b v (by omega) (Nat.le_succ v) h1

lemma runStart_succ (far : ℕ → Prop) (v : ℕ) (h1 : ¬far v) (h2 : ¬far (v + 1)) :
    runStart far (v + 1) = runStart far v := by
  obtain ⟨a, b⟩ := runStart_spec far _ h1
  obtain ⟨c, d⟩ := runStart_spec far _ h2
  have up : ∀ u, runStart far v ≤ u → u ≤ v + 1 → ¬far u := by
    intro u x y
    rcases Nat.of_le_succ y with y | y
    · exact b u x y
    · rwa [y]
  have le : runStart far (v + 1) ≤ runStart far v := Nat.sInf_le ⟨by omega, up⟩
  refine le_antisymm le (Nat.sInf_le ?_)
  exact ⟨by omega, fun u x y ↦ d u x (by omega)⟩

/-- The ordering of the cover used for tree-likeness: chain links by position, and the strips
over a run of chain links by the position of the run and then by distance from the middle. -/
def nerveRank {V : ℕ} {P J : Type} (lv : J → ℤ) :
    Fin (V + 1) ⊕ (Fin (V + 1) × P × J) → ℕ ×ₗ ℕ :=
  Sum.elim (fun v ↦ toLex ((v : ℕ), 0)) fun t ↦ toLex ((t.1 : ℕ), (lv t.2.2).natAbs + 1)

/-- The nerve of the cover has at most one edge from each vertex to vertices of smaller rank. -/
lemma nerve_ranks {V : ℕ} {P J X : Type} (U : Fin (V + 1) ⊕ (Fin (V + 1) × P × J) → Set X)
    (lv : J → ℤ) (lv_inj : Injective lv) (far : ℕ → Prop) (st : ℕ → ℕ) (near : ℕ → P → Prop)
    (st_le : ∀ v, ¬far v → st v ≤ v)
    (st_start : ∀ v, far v → ¬far (v + 1) → st (v + 1) = v + 1)
    (near_uniq : ∀ v p q, near v p → near v q → p = q)
    (ll : ∀ v v' : Fin (V + 1), (U (.inl v) ∩ U (.inl v')).Nonempty →
      Adj v v' ∧ far v ∧ far v')
    (link : ∀ (v : ℕ) (s : Fin (V + 1)) (p : P) (l : J) (v' : Fin (V + 1)), v' = v →
      (U (.inl v') ∩ U (.inr (s, p, l))).Nonempty →
      lv l = 0 ∧ far v ∧ ∃ u : ℕ, ¬far u ∧ st u = s ∧ near u p ∧ (u = v + 1 ∨ u + 1 = v))
    (pp : ∀ (s s' : Fin (V + 1)) (p p' : P) (l l' : J),
      (U (.inr (s, p, l)) ∩ U (.inr (s', p', l'))).Nonempty →
      s = s' ∧ p = p' ∧ |lv l - lv l'| < 2) :
    (∀ a b, a ≠ b → (U a ∩ U b).Nonempty → nerveRank lv a ≠ nerveRank lv b) ∧
      ∀ a b c, nerveRank lv b < nerveRank lv a → nerveRank lv c < nerveRank lv a →
        (U a ∩ U b).Nonempty → (U a ∩ U c).Nonempty → b = c := by
  have rank1 : ∀ a b, a ≠ b → (U a ∩ U b).Nonempty → nerveRank lv a ≠ nerveRank lv b := by
    rintro (v | ⟨s, p, l⟩) (v' | ⟨s', p', l'⟩) ne meet e
    all_goals
      have e' := congrArg ofLex e
      simp only [nerveRank, Sum.elim_inl, Sum.elim_inr, ofLex_toLex, Prod.mk.injEq] at e'
    · exact ne (congrArg Sum.inl (Fin.ext e'.1))
    · omega
    · omega
    · obtain ⟨es, ep, el⟩ := pp _ _ _ _ _ _ meet
      have l0 : lv l ≠ lv l' := fun h ↦ ne (by rw [es, ep, lv_inj h])
      rw [abs_lt] at el
      omega
  have rank2 : ∀ a b c, nerveRank lv b < nerveRank lv a → nerveRank lv c < nerveRank lv a →
      (U a ∩ U b).Nonempty → (U a ∩ U c).Nonempty → b = c := by
    have lt_iff : ∀ a b c d : ℕ, toLex (a, b) < toLex (c, d) ↔ a < c ∨ a = c ∧ b < d :=
      fun a b c d ↦ Prod.Lex.toLex_lt_toLex
    rintro (v | ⟨s, p, l⟩) b c hb hc mb mc
    · have low : ∀ b : Fin (V + 1) ⊕ (Fin (V + 1) × P × J),
          nerveRank lv b < nerveRank lv (P := P) (.inl v) → (U (.inl v) ∩ U b).Nonempty →
          (∃ v' : Fin (V + 1), b = .inl v' ∧ (v' : ℕ) + 1 = v ∧ far v') ∨
          (∃ s p l, b = .inr (s, p, l) ∧ lv l = 0 ∧ ∃ u : ℕ, ¬far u ∧ st u = s ∧
            near u p ∧ u + 1 = v) := by
        rintro (v' | ⟨s, p, l⟩) h m
        · left
          simp only [nerveRank, Sum.elim_inl, lt_iff] at h
          obtain ⟨this, -, f2⟩ := ll _ _ m
          unfold Adj at this
          exact ⟨v', rfl, by omega, f2⟩
        · right
          simp only [nerveRank, Sum.elim_inl, Sum.elim_inr, lt_iff] at h
          obtain ⟨l0, fv, u, fu, su, nu, hu⟩ := link v s p l v rfl m
          refine ⟨s, p, l, rfl, l0, u, fu, su, nu, hu.resolve_left fun e ↦ ?_⟩
          rw [e, st_start v fv (e ▸ fu)] at su
          omega
      rcases low b hb mb with ⟨v1, rfl, h1, f1⟩ | ⟨s1, p1, l1, rfl, z1, u1, f1, t1, n1, h1⟩ <;>
        rcases low c hc mc with ⟨v2, rfl, h2, f2⟩ | ⟨s2, p2, l2, rfl, z2, u2, f2, t2, n2, h2⟩
      · exact congrArg Sum.inl (Fin.ext (by omega))
      · exact absurd ((show u2 = (v1 : ℕ) by omega) ▸ f1) f2
      · exact absurd ((show u1 = (v2 : ℕ) by omega) ▸ f2) f1
      · obtain rfl : u1 = u2 := by omega
        have es : s1 = s2 := Fin.ext (t1.symm.trans t2)
        have ep : p1 = p2 := near_uniq _ _ _ n1 n2
        have el : l1 = l2 := lv_inj (z1.trans z2.symm)
        rw [es, ep, el]
    · have low : ∀ b, nerveRank lv b < nerveRank lv (.inr (s, p, l)) →
          (U (.inr (s, p, l)) ∩ U b).Nonempty →
          (∃ v' : Fin (V + 1), b = .inl v' ∧ (v' : ℕ) + 1 = s ∧ lv l = 0) ∨
          (∃ l', b = .inr (s, p, l') ∧ (lv l').natAbs < (lv l).natAbs ∧
            |lv l - lv l'| < 2) := by
        rintro (v' | ⟨s', p', l'⟩) h m
        · left
          simp only [nerveRank, Sum.elim_inl, Sum.elim_inr, lt_iff] at h
          rw [inter_comm] at m
          obtain ⟨l0, fv, u, fu, su, -, hu⟩ := link v' s p l v' rfl m
          rcases hu with e | e
          · rw [e, st_start v' fv (e ▸ fu)] at su
            exact ⟨v', rfl, su, l0⟩
          · have := st_le u fu
            omega
        · right
          simp only [nerveRank, Sum.elim_inr, lt_iff] at h
          obtain ⟨es, ep, el⟩ := pp _ _ _ _ _ _ m
          subst es ep
          exact ⟨l', rfl, by omega, el⟩
      rcases low b hb mb with ⟨v1, rfl, h1, z1⟩ | ⟨l1, rfl, a1, d1⟩ <;>
        rcases low c hc mc with ⟨v2, rfl, h2, z2⟩ | ⟨l2, rfl, a2, d2⟩
      · exact congrArg Sum.inl (Fin.ext (by omega))
      · omega
      · omega
      · rw [abs_lt] at d1 d2
        have : l1 = l2 := lv_inj (by omega)
        rw [this]
  exact ⟨rank1, rank2⟩

lemma Y_treelike : IsTreeLikeContinuum Y := by
  classical
  refine ⟨⟨⟨inferInstance, inferInstance, inferInstance, inferInstance⟩, inferInstance⟩,
    fun k W hW hcov ↦ ?_⟩
  obtain ⟨F, η, hη, leb⟩ := lebesgue W hW hcov
  obtain ⟨j, hr8, sep⟩ := (eventually_radius F η hη).exists
  obtain ⟨r, hr⟩ : ∃ r, r = sc.r j := ⟨_, rfl⟩
  obtain ⟨α, hα⟩ : ∃ α, α = al j := ⟨_, rfl⟩
  rw [← hr] at hr8 sep
  have r0 : 0 < r := hr ▸ sc.pos j
  have αm : α ∈ Icc (0 : ℝ) 1 := hα ▸ al_mem j
  obtain ⟨δ, ⟨⟨hu, dr⟩, dη⟩, δ0⟩ := ((((eventually_uniform F r η r0 hη).and
    (show ∀ᶠ δ in 𝓝[>] (0 : ℝ), δ < r / 8 by
      filter_upwards [Ioo_mem_nhdsGT (show 0 < r / 8 by positivity)] with δ h using h.2)).and
    (show ∀ᶠ δ in 𝓝[>] (0 : ℝ), δ < η by
      filter_upwards [Ioo_mem_nhdsGT hη] with δ h using h.2)).and self_mem_nhdsWithin).exists
  obtain ⟨V, L, Lo, Lc, Ld, Ln⟩ := chains δ δ0
  obtain ⟨S, hS⟩ := exists_nat_gt (2 / η)
  have S0 : (0 : ℝ) < S := lt_trans (by positivity) hS
  have S2 : 2 / (S : ℝ) < η := by
    rw [div_lt_iff₀ S0]
    rw [div_lt_iff₀ hη] at hS
    linarith
  let near : ℕ → D → Prop := fun v p ↦ p ∈ F ∧ ∃ x ∈ L v, dist x (p : B) ≤ 3 * r / 4
  let far : ℕ → Prop := fun v ↦ ∀ p ∈ F, ∀ x ∈ L v, 3 * r / 4 < dist x (p : B)
  have notfar : ∀ v, ¬far v ↔ ∃ p, near v p := by
    intro v
    simp only [far, near, not_forall, not_lt, exists_prop]
  have ball : ∀ v p, near v p → ∀ x ∈ L v, dist x (p : B) < 7 * r / 8 := by
    rintro v p ⟨-, y, hy, h⟩ x hx
    have h1 := Ld v x hx y hy
    have := dist_triangle x y (p : B)
    linarith
  have one : ∀ p q : D, p ∈ F → q ∈ F → ∀ x : B, dist x p < 7 * r / 8 → dist x q < 7 * r / 8 →
      p = q := by
    intro p q hp hq x h1 h2
    by_contra h
    have h3 := (sep p hp q hq (Ne.symm h)).1
    have := dist_triangle_left (p : B) q x
    linarith
  have near_uniq : ∀ v p q, near v p → near v q → p = q := by
    intro v p q h1 h2
    obtain ⟨x, hx, -⟩ := h1.2
    exact one p q h1.1 h2.1 x (ball v p h1 x hx) (ball v q h2 x hx)
  let st : ℕ → ℕ := runStart far
  have st_mem : ∀ v, ¬far v → st v ≤ v ∧ ∀ u, st v ≤ u → u ≤ v → ¬far u := runStart_spec far
  have st_start : ∀ v, far v → ¬far (v + 1) → st (v + 1) = v + 1 := runStart_start far
  have st_succ : ∀ v, ¬far v → ¬far (v + 1) → st (v + 1) = st v := runStart_succ far
  have st_adj : ∀ u u', ¬far u → ¬far u' → Adj u u' → st u = st u' := by
    intro u u' h1 h2 h
    unfold Adj at h
    rcases (show u' = u ∨ u' = u + 1 ∨ u = u' + 1 by omega) with rfl | rfl | rfl
    · rfl
    · exact (st_succ u h1 h2).symm
    · exact st_succ u' h2 h1
  let I := Fin (V + 1) ⊕ (Fin (V + 1) × F × Finset.Icc (-(S : ℤ)) S)
  let strip : ℤ → Y → D → Prop := fun l w p ↦ |(S : ℝ) * (co w p - α) - l| < 1
  let U : I → Set Y := Sum.elim (fun v ↦ {w | far v ∧ base w ∈ L v})
    fun t ↦ {w | strip t.2.2 w t.2.1 ∧
      ∃ v : ℕ, ¬far v ∧ st v = t.1 ∧ near v t.2.1 ∧ base w ∈ L v}
  have Uo : ∀ i, IsOpen (U i) := by
    rintro (v | ⟨s, p, l⟩)
    · exact isOpen_const.and ((Lo v).preimage base_cont)
    · refine IsOpen.and (isOpen_lt ((continuous_const.mul
        ((co_cont p).sub continuous_const)).sub continuous_const).abs continuous_const) ?_
      simp only [ofPred_exists]
      exact isOpen_iUnion fun v ↦ isOpen_const.and (isOpen_const.and
        (isOpen_const.and ((Lo v).preimage base_cont)))
  have Ucov : ∀ w, ∃ i, w ∈ U i := by
    intro w
    obtain ⟨v, hv, h⟩ := Lc (base w)
    by_cases hf : far v
    · exact ⟨.inl ⟨v, by omega⟩, hf, h⟩
    obtain ⟨p, hp⟩ := (notfar v).1 hf
    have c := co_mem w p
    have l1 := Int.floor_le ((S : ℝ) * (co w p - α))
    have l2 := Int.lt_floor_add_one ((S : ℝ) * (co w p - α))
    have lm : ⌊(S : ℝ) * (co w p - α)⌋ ∈ Finset.Icc (-(S : ℤ)) S := by
      rw [Finset.mem_Icc, Int.le_floor]
      refine ⟨?_, Int.floor_le_iff.2 ?_⟩
      · push_cast
        nlinarith [c.1, αm.2]
      · push_cast
        nlinarith [c.2, αm.1]
    have sv := (st_mem v hf).1
    refine ⟨.inr (⟨st v, by omega⟩, ⟨p, hp.1⟩, ⟨_, lm⟩), ?_, v, hf, rfl, hp, h⟩
    change |(S : ℝ) * (co w p - α) - ⌊(S : ℝ) * (co w p - α)⌋| < 1
    rw [abs_lt]
    constructor <;> linarith
  have farco : ∀ v, far v → ∀ p ∈ F, ∀ w : Y, base w ∈ L v →
      co w p = th p (base w) ∧ r / 2 ≤ dist (base w) p := by
    intro v hv p hp w hw
    have h := hv p hp _ hw
    refine ⟨co_eq w p fun e ↦ ?_, by linarith⟩
    rw [e, dist_self] at h
    linarith
  have refine' : ∀ i, (U i).Nonempty → ∃ j, U i ⊆ W j := by
    intro i hi
    refine leb _ hi fun a ha b hb ↦ ?_
    rcases i with v | ⟨s, p, l⟩
    · have d := Ld v _ ha.2 _ hb.2
      refine ⟨d.trans dη, fun q hq ↦ ?_⟩
      obtain ⟨e1, f1⟩ := farco v ha.1 q hq a ha.2
      obtain ⟨e2, f2⟩ := farco v hb.1 q hq b hb.2
      rw [e1, e2]
      exact hu q hq _ _ f1 f2 d
    · obtain ⟨sa, va, -, -, na, xa⟩ := ha
      obtain ⟨sb, vb, -, -, nb, xb⟩ := hb
      have da := ball va p na _ xa
      have db := ball vb p nb _ xb
      have := dist_triangle_right (base a) (base b) (p : B)
      refine ⟨by linarith, fun q hq ↦ ?_⟩
      by_cases h : q = p
      · subst h
        change |(S : ℝ) * (co a p - α) - (l : ℤ)| < 1 at sa
        change |(S : ℝ) * (co b p - α) - (l : ℤ)| < 1 at sb
        rw [abs_lt] at sa sb
        refine lt_trans ?_ S2
        rw [abs_lt, ← neg_div, div_lt_iff₀ S0, lt_div_iff₀ S0]
        constructor <;> nlinarith [sa.1, sa.2, sb.1, sb.2]
      · obtain ⟨s4, near_q⟩ := sep p p.property q hq h
        have key : ∀ w : Y, dist (base w) (p : B) < 7 * r / 8 → |co w q - th q p| < η / 2 := by
          intro w hw
          have ne : base w ≠ q := by
            intro e
            rw [e, dist_comm] at hw
            linarith
          rw [co_eq w q ne]
          exact near_q _ (by linarith)
        have k1 := key a da
        have k2 := key b db
        rw [abs_sub_comm] at k2
        have := abs_sub_le (co a q) (th q p) (co b q)
        linarith
  have link : ∀ (v : ℕ) (s : Fin (V + 1)) (p : F) (l : Finset.Icc (-(S : ℤ)) S) (v' : Fin (V + 1)),
      v' = v → (U (.inl v') ∩ U (.inr (s, p, l))).Nonempty →
      (l : ℤ) = 0 ∧ far v ∧ ∃ u : ℕ, ¬far u ∧ st u = s ∧ near u p ∧
        (u = v + 1 ∨ u + 1 = v) := by
    rintro v s p l v' hv' ⟨w, ⟨fv, xv⟩, sw, u, fu, su, nu, xu⟩
    rw [hv'] at fv xv
    have d1 := ball u p nu _ xu
    have d2 := fv p p.property _ xv
    have e : co w p = α := by
      rw [(farco v fv p p.property w xv).1, hα]
      exact sc.u_plateau (by rw [← hr]; linarith) (by rw [← hr]; linarith)
    change |(S : ℝ) * (co w p - α) - (l : ℤ)| < 1 at sw
    rw [e, sub_self, mul_zero, zero_sub, abs_neg, ← Int.cast_abs] at sw
    have l0 : (l : ℤ) = 0 := by
      have : |(l : ℤ)| < 1 := by exact_mod_cast sw
      exact Int.abs_lt_one_iff.1 this
    have meet : (L v ∩ L u).Nonempty := ⟨_, xv, xu⟩
    have := Ln _ _ meet
    have ne : u ≠ v := fun e ↦ fu (e ▸ fv)
    unfold Adj at this
    exact ⟨l0, fv, u, fu, su, nu, by omega⟩
  have pp : ∀ (s s' : Fin (V + 1)) (p p' : F) (l l' : Finset.Icc (-(S : ℤ)) S),
      (U (.inr (s, p, l)) ∩ U (.inr (s', p', l'))).Nonempty →
      s = s' ∧ p = p' ∧ |(l : ℤ) - l'| < 2 := by
    rintro s s' p p' l l' ⟨w, ⟨sw, u, fu, su, nu, xu⟩, ⟨sw', u', fu', su', nu', xu'⟩⟩
    have e : p = p' := Subtype.ext
      (one p p' p.property p'.property _ (ball u p nu _ xu) (ball u' p' nu' _ xu'))
    have es := st_adj u u' fu fu' (Ln _ _ ⟨_, xu, xu'⟩)
    refine ⟨Fin.ext (su.symm.trans (es.trans su')), e, ?_⟩
    subst e
    change |(S : ℝ) * (co w p - α) - (l : ℤ)| < 1 at sw
    change |(S : ℝ) * (co w p - α) - (l' : ℤ)| < 1 at sw'
    rw [abs_lt] at sw sw'
    have : |((l : ℤ) : ℝ) - ((l' : ℤ) : ℝ)| < 2 := by
      rw [abs_lt]
      constructor <;> linarith [sw.1, sw.2, sw'.1, sw'.2]
    exact_mod_cast this
  have ll : ∀ v v' : Fin (V + 1), (U (.inl v) ∩ U (.inl v')).Nonempty →
      Adj v v' ∧ far v ∧ far v' := by
    rintro v v' ⟨w, ⟨f1, x1⟩, ⟨f2, x2⟩⟩
    exact ⟨Ln _ _ ⟨_, x1, x2⟩, f1, f2⟩
  obtain ⟨rank1, rank2⟩ := nerve_ranks U (fun l ↦ (l : ℤ)) Subtype.val_injective far st
    (fun v (p : F) ↦ near v p) (fun v h ↦ (st_mem v h).1) st_start
    (fun v p q h1 h2 ↦ Subtype.ext (near_uniq v p q h1 h2)) ll link pp
  exact tree_cover W U Uo Ucov refine' (nerveRank (fun l ↦ (l : ℤ))) rank1 rank2

/-- TBE-OP-0492 is false: there is an invertible tree-like indecomposable metric continuum which
contains an arc, and so is not the pseudo-arc.

The base is the limit of a generic inverse sequence of finite paths. Discrete mountain climbing
gives amalgamation, so that the base has many homeomorphisms. Blowing up a dense countable orbit
into arcs, with slowly oscillating coordinates, keeps these homeomorphisms. -/
public theorem disproved : ¬BellamyPseudoArcOnlyInvertibleTreeLikeIndecomposable := by
  intro h
  obtain ⟨g⟩ := h Y Y_treelike Y_indecomposable Y_invertible
  obtain ⟨e, ec, ei⟩ := arc
  have j : Joined (g (e 0)) (g (e 1)) :=
    ⟨⟨⟨fun t ↦ g (e t), g.continuous.comp ec⟩, rfl, rfl⟩⟩
  have := PseudoArcConstruction.totallyPathDisconnectedSpace.eq_of_joined _ _ j
  exact zero_ne_one (ei (g.injective this))

end TopologyByExample.OpenProblems.Resolved.TbeOp0492
