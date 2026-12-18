/-
Copyright (c) 2026 Lucas Wiman, Evgenii Pavlov. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Lucas Wiman, Evgenii Pavlov
-/
module

import Mathlib.Topology.Instances.CantorSet
import Mathlib.Topology.Sets.Closeds
public import Mathlib.Data.Set.Card
public import Mathlib.Order.CompletePartialOrder
public import Mathlib.Topology.Algebra.Ring.Real
import Mathlib.Algebra.Order.Ring.Star
import TopologyByExample.Spaces.NonUrysohn
import TopologyByExample.OpenProblems.Resolved.Helpers.GeneralLayer016
public import TopologyByExample.OpenProblems.Resolved.Helpers.GeneralLayer009
import TopologyByExample.OpenProblems.Resolved.Helpers.JonesTContinuous
public import TopologyByExample.OpenProblems.Resolved.Opit2Ch01To17

/-!
# Consolidated module `TopologyByExample.OpenProblems.Resolved.Opit2Ch01To17Part02`

Consolidated from 6 open-problem solution module(s).

This file was consolidated by Antigravity (Google's AI model) working under the direction
of David R. MacIver, who reviews it and is responsible for it.
-/

-- Source: TbeOp2482.lean
section _Consolidated_001

/-!
# A selection for `F_{2n+1}(X)` gives a selection for `F_{2n+2}(X)`

We prove the problem `Opit2Ch01To17.GutevNoguraOddSymmetricProductSelectionImpliesNextEven`
(Gutev–Nogura, *Open Problems in Topology II*, Chapter 17, Question 6): if a Hausdorff space `X`
has a continuous Vietoris selection on the hyperspace `F_{2n+1}(X)` of nonempty subsets with at
most `2n + 1` points, then it has one on `F_{2n+2}(X)`.

This was proved, for every `n ≥ 1`, by V. Gutev, *Selections and hyperspaces of finite sets*,
Topology Appl. 157 (2010), 83–89, as recorded in his survey *Extension of hyperspace selections*
(arXiv:2310.19085, Theorem 6.4 and Proposition 6.12, read). The 2010 paper itself was not read.
We follow the outline given in the survey (a selection on `[X]^{2n+2}` obtained from the
positive part of the flow defined by the selection on pairs); the precise choice of the
selection on `[X]^{2n+2}` below and the continuity argument are our own reconstruction.

## Proof

Let `s` be the given selection. By the solution of Question 5 (`TbeOp2893.proved`, applied with
`2n + 1 ≥ 3` in place of `n`) it suffices to give a continuous selection on the hyperspace
`[X]^{2n+2}` of sets with exactly `2n + 2` points.

For a finite set `S`, the restriction of `s` to pairs is a *flow* on `S`: `flow a b = 1` if
`s {a, b} = a` and `-1` if `s {a, b} = b` (and `0` if `a = b`). The total flow `φ a` through a
point `a ∈ S` is the sum of `flow a b` over `b ∈ S`. Since the flow is antisymmetric the total
flows sum to zero (`sum_phi`); when `S` has `2n + 2` points each `φ a` is a sum of `2n + 1`
terms equal to `± 1`, hence odd and nonzero (`phi_ne_zero`). So the set `plus S` of points with
positive total flow is nonempty and is not all of `S` (`plus_nonempty`, `plus_card_le`), and
`s (plus S)` is a point of `S`.

Continuity at a `(2n + 2)`-point set `A`: choose disjoint open neighbourhoods of the points of
`A` on which `s` respects all subsets of `A` with at most `2n + 1` points. A nearby
`(2n + 2)`-point set `F` meets each neighbourhood in exactly one point, and the resulting bijection
`F → A` respects `s` on pairs, hence carries `plus F` onto `plus A` (`plus_image`); it also maps
`s (plus F)` to `s (plus A)`, so the new selection at `F` lies in the chosen neighbourhood of
its value at `A`.

This file was written by Claude (Anthropic's AI model) working under the direction of
Lucas Wiman (lucaswiman).
-/

@[expose] public noncomputable section

open Set Topology
open TopologyByExample.OpenProblems
open TopologyByExample.OpenProblems.Opit2Ch01To17 (HasSymProdSelection HasExactNSelection
  ExactNSubsetSpace GutevNoguraOddSymmetricProductSelectionImpliesNextEven)
open TopologyByExample.OpenProblems.Solutions.TbeOp2893 (selF selF_mem selF_local)

namespace TopologyByExample.OpenProblems.Solutions.TbeOp2482

variable {X : Type}

section Flow

variable [DecidableEq X] (sel : Finset X → X)

/-- The flow on pairs defined by a selection `sel`: `1` from `a` to `b` when `sel {a, b} = a`,
`-1` otherwise, and `0` when `a = b`. -/
def flow (a b : X) : ℤ := if a = b then 0 else if sel {a, b} = a then 1 else -1

/-- The total flow through `a` within the finite set `A`. -/
def phi (A : Finset X) (a : X) : ℤ := ∑ b ∈ A, flow sel a b

/-- The points of `A` with positive total flow. -/
def plus (A : Finset X) : Finset X := A.filter fun a => 0 < phi sel A a

variable {sel}

theorem flow_antisymm {a b : X} (h : a ≠ b → sel {a, b} ∈ ({a, b} : Finset X)) :
    flow sel b a = -flow sel a b := by
  by_cases hab : a = b
  · subst hab; simp only [flow, ↓reduceIte, neg_zero]
  have hba : b ≠ a := Ne.symm hab
  have hp : ({b, a} : Finset X) = {a, b} := Finset.pair_comm b a
  rcases Finset.mem_insert.1 (h hab) with h1 | h1
  · simp only [flow, hba, ↓reduceIte, hp, h1, hab, Int.reduceNeg]
  · rw [Finset.mem_singleton] at h1
    simp only [flow, hba, ↓reduceIte, hp, h1, hab, Int.reduceNeg, neg_neg]

theorem sum_phi {A : Finset X}
    (hsel : ∀ a ∈ A, ∀ b ∈ A, a ≠ b → sel {a, b} ∈ ({a, b} : Finset X)) :
    ∑ a ∈ A, phi sel A a = 0 := by
  have h1 : ∑ a ∈ A, phi sel A a = ∑ a ∈ A, ∑ b ∈ A, flow sel b a := by
    simp only [phi]; exact Finset.sum_comm
  have h2 : ∑ a ∈ A, ∑ b ∈ A, flow sel b a = -∑ a ∈ A, phi sel A a := by
    rw [← Finset.sum_neg_distrib]
    refine Finset.sum_congr rfl fun a ha => ?_
    rw [phi, ← Finset.sum_neg_distrib]
    exact Finset.sum_congr rfl fun b hb => flow_antisymm (hsel a ha b hb)
  linarith

theorem phi_ne_zero {n : ℕ} {A : Finset X} (hA : A.card = 2 * n + 2) {a : X} (ha : a ∈ A) :
    phi sel A a ≠ 0 := by
  have hterm : ∀ b ∈ A.erase a,
      flow sel a b = 2 * (if sel {a, b} = a then (1 : ℤ) else 0) - 1 := by
    intro b hb
    have hne : a ≠ b := (Finset.ne_of_mem_erase hb).symm
    unfold flow
    rw [ite_eq_right hne]
    split_ifs <;> norm_num
  have h : phi sel A a =
      2 * ∑ b ∈ A.erase a, (if sel {a, b} = a then (1 : ℤ) else 0) - ((A.erase a).card : ℤ) := by
    rw [phi, ← Finset.add_sum_erase A _ ha, Finset.sum_congr rfl hterm, Finset.sum_sub_distrib,
      ← Finset.mul_sum, Finset.sum_const, nsmul_eq_mul, mul_one]
    simp only [flow, ↓reduceIte, Finset.sum_boole, zero_add]
  rw [h, Finset.card_erase_of_mem ha, hA]
  omega

theorem exists_pos {n : ℕ} {A : Finset X} (hA : A.card = 2 * n + 2)
    (hsel : ∀ a ∈ A, ∀ b ∈ A, a ≠ b → sel {a, b} ∈ ({a, b} : Finset X)) :
    ∃ a ∈ A, 0 < phi sel A a := by
  by_contra hc
  simp only [not_exists, not_and, not_lt] at hc
  obtain ⟨a, ha⟩ : A.Nonempty := Finset.card_pos.1 (by omega)
  exact phi_ne_zero hA ha ((Finset.sum_eq_zero_iff_of_nonpos hc).1 (sum_phi hsel) a ha)

theorem exists_neg {n : ℕ} {A : Finset X} (hA : A.card = 2 * n + 2)
    (hsel : ∀ a ∈ A, ∀ b ∈ A, a ≠ b → sel {a, b} ∈ ({a, b} : Finset X)) :
    ∃ a ∈ A, phi sel A a < 0 := by
  by_contra hc
  simp only [not_exists, not_and, not_lt] at hc
  obtain ⟨a, ha⟩ : A.Nonempty := Finset.card_pos.1 (by omega)
  exact phi_ne_zero hA ha ((Finset.sum_eq_zero_iff_of_nonneg hc).1 (sum_phi hsel) a ha)

theorem plus_nonempty {n : ℕ} {A : Finset X} (hA : A.card = 2 * n + 2)
    (hsel : ∀ a ∈ A, ∀ b ∈ A, a ≠ b → sel {a, b} ∈ ({a, b} : Finset X)) :
    (plus sel A).Nonempty := by
  obtain ⟨a, ha, hpos⟩ := exists_pos hA hsel
  exact ⟨a, Finset.mem_filter.2 ⟨ha, hpos⟩⟩

theorem plus_card_le {n : ℕ} {A : Finset X} (hA : A.card = 2 * n + 2)
    (hsel : ∀ a ∈ A, ∀ b ∈ A, a ≠ b → sel {a, b} ∈ ({a, b} : Finset X)) :
    (plus sel A).card ≤ 2 * n + 1 := by
  obtain ⟨b, hb, hneg⟩ := exists_neg hA hsel
  have hss : plus sel A ⊂ A :=
    Finset.filter_ssubset.2 ⟨b, hb, fun h => lt_irrefl _ (h.trans hneg)⟩
  have h := Finset.card_lt_card hss
  rw [hA] at h
  exact Nat.le_of_lt_succ h

/-- A bijection respecting the selection on pairs carries the points of positive total flow
onto the points of positive total flow. -/
theorem plus_image {F : Finset X} {ρ : X → X} (hinj : Set.InjOn ρ F)
    (hselF : ∀ x ∈ F, ∀ y ∈ F, x ≠ y → sel {x, y} ∈ ({x, y} : Finset X))
    (hom : ∀ x ∈ F, ∀ y ∈ F, x ≠ y → ρ (sel {x, y}) = sel {ρ x, ρ y}) :
    (plus sel F).image ρ = plus sel (F.image ρ) := by
  have hflow : ∀ x ∈ F, ∀ y ∈ F, flow sel (ρ x) (ρ y) = flow sel x y := by
    intro x hx y hy
    by_cases hxy : x = y
    · subst hxy; simp only [flow, ↓reduceIte]
    have hρ : ρ x ≠ ρ y := hinj.ne hx hy hxy
    have hmem : sel {x, y} ∈ F := by
      rcases Finset.mem_insert.1 (hselF x hx y hy hxy) with h | h
      · rw [h]; exact hx
      · rw [Finset.mem_singleton.1 h]; exact hy
    unfold flow
    rw [ite_eq_right hxy, ite_eq_right hρ, ← hom x hx y hy hxy]
    simp only [hinj.eq_iff hmem hx]
  have hphi : ∀ x ∈ F, phi sel (F.image ρ) (ρ x) = phi sel F x := by
    intro x hx
    rw [phi, phi, Finset.sum_image fun y hy z hz h => hinj hy hz h]
    exact Finset.sum_congr rfl fun y hy => hflow x hx y hy
  ext b
  simp only [plus, Finset.mem_image, Finset.mem_filter]
  constructor
  · rintro ⟨x, ⟨hx, hp⟩, rfl⟩
    exact ⟨⟨x, hx, rfl⟩, by rwa [hphi x hx]⟩
  · rintro ⟨⟨x, hx, rfl⟩, hq⟩
    exact ⟨x, ⟨hx, by rwa [← hphi x hx]⟩, rfl⟩

end Flow

section Finsets

variable [TopologicalSpace X] [T2Space X] [Nonempty X] [DecidableEq X] {n : ℕ}
  {s : SymmetricProductSpace X (2 * n + 1) → X}

/-- The new selection on `(2n + 2)`-point sets, read on finite sets: `s` of the set of points of
positive total flow. -/
def gfin (s : SymmetricProductSpace X (2 * n + 1) → X) (A : Finset X) : X :=
  selF s (plus (selF s) A)

theorem selF_pair (hn : 1 ≤ n) (hsm : ∀ F, s F ∈ F.val.val) {a b : X} (hab : a ≠ b) :
    selF s {a, b} ∈ ({a, b} : Finset X) :=
  selF_mem hsm (Finset.insert_nonempty a {b}) (by rw [Finset.card_pair hab]; omega)

theorem gfin_mem (hn : 1 ≤ n) (hsm : ∀ F, s F ∈ F.val.val) {A : Finset X}
    (hA : A.card = 2 * n + 2) : gfin s A ∈ A :=
  Finset.filter_subset _ _ (selF_mem hsm
    (plus_nonempty hA fun _ _ _ _ hab => selF_pair hn hsm hab)
    (plus_card_le hA fun _ _ _ _ hab => selF_pair hn hsm hab))

/-- The local form of continuity of the new selection at a `(2n + 2)`-point set. -/
theorem gfin_local (hn : 1 ≤ n) (hs : Continuous s) (hsm : ∀ F, s F ∈ F.val.val)
    {A : Finset X} (hAc : A.card = 2 * n + 2) {W : Set X} (hW : IsOpen W)
    (hAW : gfin s A ∈ W) :
    ∃ U : X → Set X, (∀ a ∈ A, IsOpen (U a) ∧ a ∈ U a) ∧
      ∀ F : Finset X, F.card = 2 * n + 2 → ↑F ⊆ ⋃ a ∈ A, U a →
        (∀ a ∈ A, ∃ x ∈ F, x ∈ U a) → gfin s F ∈ W := by
  classical
  set HA := gfin s A with hHA_def
  have hHA : HA ∈ A := gfin_mem hn hsm hAc
  obtain ⟨D, hD, hDdisj⟩ := (A.finite_toSet).t2_separation
  -- shrink the neighbourhood of the chosen point into `W`
  set D' : X → Set X := fun a => if a = HA then D a ∩ W else D a with hD'_def
  have hD'o : ∀ a, IsOpen (D' a) := fun a => by
    by_cases h : a = HA
    · simp only [hD'_def, ite_eq_left h]; exact (hD a).2.inter hW
    · simp only [hD'_def, ite_eq_right h]; exact (hD a).2
  have hD'm : ∀ a, a ∈ D' a := fun a => by
    by_cases h : a = HA
    · simp only [hD'_def, ite_eq_left h]; exact ⟨(hD a).1, h ▸ hAW⟩
    · simp only [hD'_def, ite_eq_right h]; exact (hD a).1
  have hD'D : ∀ a, D' a ⊆ D a := fun a => by
    by_cases h : a = HA
    · simp only [hD'_def, ite_eq_left h]; exact inter_subset_left
    · simp only [hD'_def, ite_eq_right h]; exact subset_rfl
  have hD'W : D' HA ⊆ W := by simp only [hD'_def, ite_eq_left rfl]; exact inter_subset_right
  -- neighbourhoods from the continuity of `s` at the proper subsets of `A`
  choose! V hV using fun B (hB : B ⊆ A ∧ B.Nonempty ∧ B.card ≤ 2 * n + 1) =>
    selF_local hs hB.2.1 hB.2.2 (hD'o (selF s B)) (hD'm (selF s B))
  set 𝔅 : X → Finset (Finset X) := fun a =>
    A.powerset.filter fun B => B.Nonempty ∧ B.card ≤ 2 * n + 1 ∧ a ∈ B with h𝔅
  have h𝔅mem : ∀ a B, B ∈ 𝔅 a ↔ (B ⊆ A ∧ B.Nonempty ∧ B.card ≤ 2 * n + 1) ∧ a ∈ B := by
    intro a B
    simp only [h𝔅, Finset.mem_filter, Finset.mem_powerset]
    tauto
  set U : X → Set X := fun a => D' a ∩ ⋂ B ∈ 𝔅 a, V B a with hU_def
  have hUD' : ∀ a, U a ⊆ D' a := fun a => inter_subset_left
  have hUD : ∀ a, U a ⊆ D a := fun a => (hUD' a).trans (hD'D a)
  have hUV : ∀ a B, B ⊆ A → B.Nonempty → B.card ≤ 2 * n + 1 → a ∈ B → U a ⊆ V B a :=
    fun a B h1 h2 h3 h4 => inter_subset_right.trans
      (biInter_subset_of_mem ((h𝔅mem a B).2 ⟨⟨h1, h2, h3⟩, h4⟩))
  refine ⟨U, fun a _ => ⟨?_, ?_⟩, ?_⟩
  · refine (hD'o a).inter (isOpen_biInter_finset fun B hB => ?_)
    obtain ⟨hB, haB⟩ := (h𝔅mem a B).1 hB
    exact ((hV B hB).1 a haB).1
  · refine ⟨hD'm a, mem_iInter₂.2 fun B hB => ?_⟩
    obtain ⟨hB, haB⟩ := (h𝔅mem a B).1 hB
    exact ((hV B hB).1 a haB).2
  intro F hFc hcov hmeet
  -- the map sending each point of `F` to the point of `A` it is close to
  set ρ : X → X := fun x => if h : ∃ a ∈ A, x ∈ D a then h.choose else x with hρ_def
  have hρ : ∀ a ∈ A, ∀ x ∈ D a, ρ x = a := by
    intro a ha x hx
    have h : ∃ a ∈ A, x ∈ D a := ⟨a, ha, hx⟩
    simp only [hρ_def, dite_eq_left h]
    obtain ⟨hcA, hxc⟩ := h.choose_spec
    by_contra hne
    exact Set.disjoint_left.1 (hDdisj (Finset.mem_coe.2 hcA) (Finset.mem_coe.2 ha) hne) hxc hx
  have hρF : ∀ x ∈ F, ρ x ∈ A ∧ x ∈ U (ρ x) := by
    intro x hx
    obtain ⟨a, ha, hxa⟩ := mem_iUnion₂.1 (hcov (Finset.mem_coe.2 hx))
    rw [hρ a ha x (hUD a hxa)]
    exact ⟨ha, hxa⟩
  have himg : F.image ρ = A := by
    apply Finset.Subset.antisymm
    · intro v hv
      obtain ⟨x, hx, rfl⟩ := Finset.mem_image.1 hv
      exact (hρF x hx).1
    · intro a ha
      obtain ⟨x, hx, hxU⟩ := hmeet a ha
      exact Finset.mem_image.2 ⟨x, hx, hρ a ha x (hUD a hxU)⟩
  have hinj : Set.InjOn ρ F := Finset.card_image_iff.1 (by rw [himg, hAc, hFc])
  have hom : ∀ G ⊆ F, G.Nonempty → G.card ≤ 2 * n + 1 →
      ρ (selF s G) = selF s (G.image ρ) := by
    intro G hGF hG hGc
    set B := G.image ρ with hB_def
    have hBA : B ⊆ A := himg ▸ Finset.image_subset_image hGF
    have hBne : B.Nonempty := hG.image ρ
    have hBc : B.card ≤ 2 * n + 1 := Finset.card_image_le.trans hGc
    have hBmem : selF s B ∈ B := selF_mem hsm hBne hBc
    have hin : selF s G ∈ D' (selF s B) := by
      refine (hV B ⟨hBA, hBne, hBc⟩).2 G hG hGc ?_ ?_
      · intro x hx
        have hxF := hGF (Finset.mem_coe.1 hx)
        have hxB : ρ x ∈ B := Finset.mem_image_of_mem ρ (Finset.mem_coe.1 hx)
        exact mem_iUnion₂.2 ⟨ρ x, hxB,
          hUV (ρ x) B hBA hBne hBc hxB (hρF x hxF).2⟩
      · intro b hb
        obtain ⟨x, hx, rfl⟩ := Finset.mem_image.1 hb
        exact ⟨x, hx, hUV (ρ x) B hBA hBne hBc hb (hρF x (hGF hx)).2⟩
    exact hρ _ (hBA hBmem) _ (hD'D _ hin)
  have hpair : ∀ x ∈ F, ∀ y ∈ F, x ≠ y → ρ (selF s {x, y}) = selF s {ρ x, ρ y} := by
    intro x hx y hy hxy
    have hsub : ({x, y} : Finset X) ⊆ F :=
      Finset.insert_subset hx (Finset.singleton_subset_iff.2 hy)
    rw [hom _ hsub (Finset.insert_nonempty x {y}) (by rw [Finset.card_pair hxy]; omega),
      Finset.image_insert, Finset.image_singleton]
  have hselF : ∀ x ∈ F, ∀ y ∈ F, x ≠ y → selF s {x, y} ∈ ({x, y} : Finset X) :=
    fun _ _ _ _ hxy => selF_pair hn hsm hxy
  have hplus : (plus (selF s) F).image ρ = plus (selF s) A := by
    rw [plus_image hinj hselF hpair, himg]
  have hkey : ρ (gfin s F) = HA := by
    rw [hHA_def, gfin, gfin, ← hplus]
    exact hom _ (Finset.filter_subset _ _) (plus_nonempty hFc hselF) (plus_card_le hFc hselF)
  have hFmem : gfin s F ∈ F := gfin_mem hn hsm hFc
  have := hUD' _ (hρF _ hFmem).2
  rw [hkey] at this
  exact hD'W this

end Finsets

section Selection

variable [TopologicalSpace X] {m : ℕ}

/-- The finite set underlying a point of `[X]^m`. -/
def toFinE (K : ExactNSubsetSpace X m) : Finset X := K.prop.1.toFinset

theorem coe_toFinE (K : ExactNSubsetSpace X m) : (↑(toFinE K) : Set X) = K.val.val :=
  K.prop.1.coe_toFinset

theorem toFinE_card (K : ExactNSubsetSpace X m) : (toFinE K).card = m := by
  have h := K.prop.2
  rw [Set.ncard_eq_toFinset_card _ K.prop.1] at h
  exact h

variable [T2Space X] [Nonempty X] [DecidableEq X] {n : ℕ}
  {s : SymmetricProductSpace X (2 * n + 1) → X}

/-- The new selection on `[X]^{2n+2}`. -/
def G (s : SymmetricProductSpace X (2 * n + 1) → X) (K : ExactNSubsetSpace X (2 * n + 2)) : X :=
  gfin s (toFinE K)

theorem G_mem (hn : 1 ≤ n) (hsm : ∀ F, s F ∈ F.val.val) (K : ExactNSubsetSpace X (2 * n + 2)) :
    G s K ∈ K.val.val := by
  rw [← coe_toFinE]
  exact Finset.mem_coe.2 (gfin_mem hn hsm (toFinE_card K))

theorem continuous_G (hn : 1 ≤ n) (hs : Continuous s) (hsm : ∀ F, s F ∈ F.val.val) :
    Continuous (G s) := by
  classical
  refine continuous_iff_continuousAt.2 fun K => ?_
  rw [ContinuousAt, (nhds_basis_opens _).tendsto_right_iff]
  rintro W ⟨hKW, hW⟩
  obtain ⟨U, hU, h⟩ := gfin_local hn hs hsm (toFinE_card K) hW hKW
  set A := toFinE K with hA_def
  set 𝒪 : Set (VietorisHyperspace X) :=
    {F | F.val ⊆ ⋃ a ∈ A, U a} ∩ ⋂ a ∈ A, {F | (F.val ∩ U a).Nonempty} with h𝒪_def
  have h𝒪 : IsOpen 𝒪 := by
    refine IsOpen.inter ?_ (isOpen_biInter_finset fun a ha => ?_)
    · exact TopologicalSpace.isOpen_generateFrom_of_mem
        (Or.inl ⟨_, isOpen_biUnion fun a ha => (hU a ha).1, rfl⟩)
    · exact TopologicalSpace.isOpen_generateFrom_of_mem (Or.inr ⟨_, (hU a ha).1, rfl⟩)
  have hK𝒪 : K.val ∈ 𝒪 := by
    refine ⟨fun x hx => ?_, mem_iInter₂.2 fun a ha => ?_⟩
    · have hxA : x ∈ A := by rw [← Finset.mem_coe, hA_def, coe_toFinE]; exact hx
      exact mem_iUnion₂.2 ⟨x, hxA, (hU x hxA).2⟩
    · have haK : a ∈ K.val.val := by rw [← coe_toFinE, ← hA_def]; exact ha
      exact ⟨a, haK, (hU a ha).2⟩
  refine Filter.mem_of_superset ((h𝒪.preimage continuous_subtypeVal).mem_nhds hK𝒪) ?_
  intro F hF
  obtain ⟨hFcov, hFmeet⟩ := hF
  refine h (toFinE F) (toFinE_card F) ?_ fun a ha => ?_
  · rw [coe_toFinE]; exact hFcov
  · obtain ⟨x, hxF, hxU⟩ := mem_iInter₂.1 hFmeet a ha
    exact ⟨x, by rw [← Finset.mem_coe, coe_toFinE]; exact hxF, hxU⟩

end Selection

/-- **Gutev–Nogura, Question 6, answered.** If an infinite Hausdorff space has a continuous
selection on `F_{2n+1}(X)` for some `n ≥ 2`, then it has one on `F_{2n+2}(X)`. -/
theorem proved : GutevNoguraOddSymmetricProductSelectionImpliesNextEven := by
  intro X _ n hinf hT2 hn ⟨s, hs, hsm⟩
  have : Nonempty X := hinf.nonempty
  classical
  exact TbeOp2893.proved X (2 * n + 1) hinf hT2 (by omega) ⟨s, hs, hsm⟩
    ⟨G s, continuous_G (by omega) hs hsm, G_mem (by omega) hsm⟩

end TopologyByExample.OpenProblems.Solutions.TbeOp2482

end
end _Consolidated_001

-- Source: TbeOp1612.lean
section _Consolidated_002

/-!
# Compact-hyperspace selections and total separation

Gutev and Nogura's Question 17 in *Open Problems in Topology II* uses total separation
by clopen sets. V. Gutev, *Weak orderability of second countable spaces*, Fund. Math.
196 (2007), 275–287, establishes that this hypothesis suffices. Cover the off-diagonal by products
of complementary clopens and pass to a countable subcover. The associated continuous
injection into Cantor space gives a continuous injection into the line. Choose the
unique minimizer of this real coordinate on each nonempty compact set.

The previous catalogue encoding only required connected components to be singletons.
We record the failure of this weaker variant as well.

This file was written by Codex (OpenAI, GPT-6) under the direction of Evgenii Pavlov.
-/

open Set Filter Topology
open TopologyByExample.OpenProblems TopologyByExample.OpenProblems.Opit2Ch01To17

namespace TopologyByExample.OpenProblems.Solutions.TbeOp1612

variable {X : Type*} [TopologicalSpace X]

/-- Countably many clopen tests separate the points of a second-countable totally
separated space and hence give a continuous injective real-valued function. -/
public theorem exists_continuous_real_injection [SecondCountableTopology X]
    [TotallySeparatedSpace X] : ∃ g : X → ℝ, Continuous g ∧ Function.Injective g := by
  classical
  let D : Set (X × X) := {p | p.1 ≠ p.2}
  let U (C : TopologicalSpace.Clopens X) : Set (X × X) := (C : Set X) ×ˢ (C : Set X)ᶜ
  have hcov : D ⊆ ⋃ C, U C := by
    rintro ⟨x,y⟩ hxy
    obtain ⟨V, hV, hx, hy⟩ := exists_isClopen_of_totally_separated hxy
    exact mem_iUnion.mpr ⟨⟨V, hV⟩, hx, hy⟩
  obtain ⟨c, hc⟩ := (HereditarilyLindelofSpace.isLindelof D).indexed_countable_subcover U
    (fun C => C.isClopen.isOpen.prod C.isClopen.compl.isOpen) hcov
  let g (x : X) (n : ℕ) : Bool := ((c n : Set X).boolIndicator x)
  have hg : Continuous g := continuous_pi fun n =>
    (continuous_boolIndicator_iff_isClopen _).mpr (c n).isClopen
  have hi : Function.Injective g := by
    intro x y h
    by_contra hxy
    obtain ⟨n, hn⟩ := mem_iUnion.mp (hc (show (x,y) ∈ D from hxy))
    apply hn.2
    exact ((c n : Set X).mem_iff_boolIndicator y).mpr
      ((congrFun h n).symm.trans (((c n : Set X).mem_iff_boolIndicator x).mp hn.1))
  exact ⟨fun x => (cantorSetHomeomorphNatToBool.symm (g x)).val,
    continuous_subtypeVal.comp (cantorSetHomeomorphNatToBool.symm.continuous.comp hg),
    Subtype.val_injective.comp (cantorSetHomeomorphNatToBool.symm.injective.comp hi)⟩

/-- A continuous real-valued injection gives a continuous selection of nonempty
compact sets, even when the inverse on its entire image is discontinuous. -/
public theorem selector_of_injection (g : X → ℝ) (hg : Continuous g)
    (hi : Function.Injective g) :
    ∃ s : CompactSubsetHyperspace X → X, Continuous s ∧ ∀ K, s K ∈ K.val.val := by
  classical
  choose s hs hmin using fun K : CompactSubsetHyperspace X =>
    K.property.exists_isMinOn K.val.property.2 hg.continuousOn
  refine ⟨s, ?_, hs⟩
  have hsub {U : Set X} (hU : IsOpen U) :
      IsOpen {K : CompactSubsetHyperspace X | K.val.val ⊆ U} :=
    (WijsmanBaire.isOpen_upper hU).preimage continuous_subtypeVal
  have hhit {U : Set X} (hU : IsOpen U) :
      IsOpen {K : CompactSubsetHyperspace X | (K.val.val ∩ U).Nonempty} :=
    (WijsmanBaire.isOpen_lower hU).preimage continuous_subtypeVal
  rw [continuous_def]
  intro U hU
  rw [isOpen_iff_mem_nhds]
  intro K hK
  change s K ∈ U at hK
  by_cases hem : (K.val.val ∩ Uᶜ).Nonempty
  · obtain ⟨z, hz, hzmin⟩ := (K.property.inter_right hU.isClosed_compl).exists_isMinOn hem
      hg.continuousOn
    have hlt : g (s K) < g z := lt_of_le_of_ne (isMinOn_iff.mp (hmin K) _ hz.1)
      (fun h => hz.2 (hi h ▸ hK))
    obtain ⟨v, hsv, hvz⟩ := exists_between hlt
    have h1 : K.val.val ⊆ U ∪ g ⁻¹' Ioi v := by
      intro x hx
      by_cases hxU : x ∈ U
      · exact Or.inl hxU
      · exact Or.inr (hvz.trans_le (isMinOn_iff.mp hzmin _ ⟨hx, hxU⟩))
    have h2 : (K.val.val ∩ g ⁻¹' Iio v).Nonempty := ⟨s K, hs K, hsv⟩
    filter_upwards [(hsub (hU.union (isOpen_Ioi.preimage hg))).mem_nhds h1,
      (hhit (isOpen_Iio.preimage hg)).mem_nhds h2] with T hT ht
    obtain ⟨w, hw, hwv⟩ := ht
    rcases hT (hs T) with h | h
    · exact h
    · exact ((isMinOn_iff.mp (hmin T) _ hw).trans_lt hwv).not_ge h.le |>.elim
  · have hKU : K.val.val ⊆ U := by
      intro x hx
      by_contra hxU
      exact hem ⟨x, hx, hxU⟩
    filter_upwards [(hsub hU).mem_nhds hKU] with T hT using hT (hs T)

/-- The affirmative answer with the source's clopen separation hypothesis. -/
public theorem selector [SecondCountableTopology X] [TotallySeparatedSpace X] :
    ∃ s : CompactSubsetHyperspace X → X, Continuous s ∧ ∀ K, s K ∈ K.val.val := by
  obtain ⟨g, hg, hi⟩ := exists_continuous_real_injection (X := X)
  exact selector_of_injection g hg hi

private theorem no_weak_selection : ¬ HasWeakSelection NonUrysohn := by
  rintro ⟨w, hw, hsym, hsel⟩
  let R (x y : NonUrysohn) := w (x,y) = x
  have hR : WeakSelections.IsTourn R := WeakSelections.isTourn_of_selection hsym hsel
  have hS : WeakSelections.Sep R := WeakSelections.sep_of_selection hw hsel
  have impossible (i j : Bool) (hne : i ≠ j)
      (hr : R (.pole i) (.pole j)) : False := by
    obtain ⟨U, hU, V, hV, hUV⟩ := hS _ _ hr (fun h => hne (NonUrysohn.pole.inj h))
    obtain ⟨N, _, hN⟩ := (NonUrysohn.hasBasis_nhds_pole i).mem_iff.mp hU
    obtain ⟨M, _, hM⟩ := (NonUrysohn.hasBasis_nhds_pole j).mem_iff.mp hV
    let b := max N M
    have hc (n : ℕ) (hn : b ≤ n) :
        NonUrysohn.mid n ∈ closure U ∧ NonUrysohn.mid n ∈ closure V :=
      ⟨closure_mono hN (NonUrysohn.mid_mem_closure_poleNhd ((le_max_left ..).trans hn)),
       closure_mono hM (NonUrysohn.mid_mem_closure_poleNhd ((le_max_right ..).trans hn))⟩
    have hclosed : closure U ×ˢ closure V ⊆ {p : NonUrysohn × NonUrysohn | R p.1 p.2} := by
      rw [← closure_prod_eq]
      exact closure_minimal (fun p hp => (hUV p.1 hp.1 p.2 hp.2).1) (hS.isClosed_graph hR)
    have h0 := hc b le_rfl
    have h1 := hc (b+1) (Nat.le_succ _)
    have h := hR.antisymm (.mid b) (.mid (b+1))
      (hclosed (a := (.mid b, .mid (b+1))) ⟨h0.1, h1.2⟩)
      (hclosed (a := (.mid (b+1), .mid b)) ⟨h1.1, h0.2⟩)
    exact (Nat.lt_succ_self b).ne (NonUrysohn.mid.inj h)
  rcases hR.total (.pole false) (.pole true) with h | h
  · exact impossible false true (by decide) h
  · exact impossible true false (by decide) h

/-- Replacing total separation by Mathlib's total disconnectedness makes the assertion false. -/
public theorem not_component_variant :
    ¬ ∀ (X : Type) [TopologicalSpace X], Infinite X → T2Space X → SecondCountableTopology X →
      TotallyDisconnectedSpace X →
      ∃ s : CompactSubsetHyperspace X → X, Continuous s ∧ ∀ K, s K ∈ K.val.val := by
  intro h
  have hinf : Infinite NonUrysohn := Infinite.of_injective NonUrysohn.mid
    (fun _ _ => NonUrysohn.mid.inj)
  obtain ⟨s, hs, hsel⟩ := h NonUrysohn hinf inferInstance inferInstance inferInstance
  let pair (p : NonUrysohn × NonUrysohn) : CompactSubsetHyperspace NonUrysohn :=
    ⟨JonesTContinuous.vpair p, ((Set.finite_singleton p.2).insert p.1).isCompact⟩
  apply no_weak_selection
  refine ⟨s ∘ pair, hs.comp (JonesTContinuous.continuous_vpair.subtype_mk _), ?_, ?_⟩
  · intro x y
    apply congrArg s
    apply Subtype.ext
    apply Subtype.ext
    exact Set.pair_comm x y
  · intro x y
    exact hsel (pair (x,y))

/-- Gutev and Nogura's Question 17, with clopen separation as defined in their chapter. -/
public theorem proved : GutevNoguraSecondCountableTotallyDisconnectedCompactSelection := by
  intro X _ _ _ _ _
  exact selector

end TopologyByExample.OpenProblems.Solutions.TbeOp1612

end _Consolidated_002

-- Source: TbeOp2607.lean
section _Consolidated_003

/-!
# `S₁(Γ, Ω)` is hereditary for `F_σ` subsets

Problem TBE-OP-2607 (Tsaban's Problem 6.2, `S₁` part) asks whether the selection property
`S₁(Γ, Ω)` of a set of reals passes to its relatively `F_σ` subsets. Orenshtein and Tsaban
answered this positively (Trans. Amer. Math. Soc. 363 (2011), Corollary 2.4): the property is
hereditary for closed subsets and preserved by increasing countable unions, and an `F_σ` subset
is the increasing union of finitely many of its closed pieces at a time.

The general results, for arbitrary topological spaces, are in
`TopologyByExample.OpenProblems.Solutions.SelectionAdditivity.IncreasingUnion`; this file only
specializes them. Section 2 of the paper of Orenshtein and Tsaban was read directly in writing
these files; the statement of Tsaban's problem was checked only through an OpenAI Codex literature
search.

## Main results

* `proved`: the problem's statement.

This file was written by Claude (Anthropic's AI model) working under the direction of
Lucas Wiman (lucaswiman).
-/

@[expose] public section

open TopologyByExample.SelectionPrinciples

namespace TopologyByExample.OpenProblems.Solutions.TbeOp2607

/-- `S₁(Γ, Ω)` is hereditary for `F_σ` subsets of sets of reals. -/
theorem proved : Opit2Ch01To17.TsabanS1GammaOmegaFsigmaHereditary :=
  fun _ hX _ hF => selectionS1_gamma_omega_iUnion_isClosed hF hX

end TopologyByExample.OpenProblems.Solutions.TbeOp2607

end
end _Consolidated_003

-- Source: TbeOp0773/Template.lean
section _Consolidated_004

/-!
# Meagre-additive sets of reals and periodic bands

For `a : ℕ`, `c ε : ℝ`, the *band* `band a c ε` is the periodic set of reals lying within `ε` to
the right of a point of the lattice `c + 2^{-a} ℤ`. We say that `X ⊆ ℝ` has the *Weiss property*
if for every strictly increasing `f : ℕ → ℕ` there are a strictly increasing `G` (grouping the
indices into the finite intervals `[G n, G (n + 1))`) and offsets `c k` such that every `x ∈ X`
lies, for all large `n`, in a band `band (f k) (c k) 2^{-f (k + 1)}` with `k` in the `n`-th group.

The main result, `weissProp_of_meagreAdditive`, says that every meagre-additive subset of `ℝ` has
the Weiss property. It is a real-line form of one direction of the Bartoszyński–Judah–Shelah
characterization of meagre-additive sets (Bartoszyński–Judah, *Set Theory*, Theorem 2.7.17), as it
is used by T. Weiss (*On meager additive and null additive sets in the Cantor space `2^ω` and in
`ℝ`*, Bull. Pol. Acad. Sci. Math. 57 (2009), 91–99, proofs of Theorems 1 and 10; read directly).
The proof reduces to `[0, 1)` by fractional parts, transfers to binary expansions with Weiss's
transfer theorem (`TbeOp1756.transfer`), applies the combinatorial template
`TbeOp1756.exists_template` (the needed direction of the characterization, proved for
TBE-OP-1756 without consulting Bartoszyński and Judah's book), and reads the agreeing binary block
as membership in a band. The band formulation `WeissProp` is our own packaging of the sets
`X_n^f` in Weiss's proof of Theorem 1.

This file was written by Claude (Anthropic's AI model) working under the direction of
Lucas Wiman (lucaswiman).
-/

@[expose] public section

open Set Filter Topology

namespace TopologyByExample.OpenProblems.Solutions.TbeOp0773

open TbeOp1756

/-- The periodic band of reals lying at most `ε` to the right of a point of `c + 2^{-a} ℤ`. -/
def band (a : ℕ) (c ε : ℝ) : Set ℝ :=
  {x | ∃ j : ℤ, c + j / 2 ^ a ≤ x ∧ x ≤ c + j / 2 ^ a + ε}

/-- The *Weiss property* of a set of reals: for every strictly increasing `f` there are groups
`[G n, G (n + 1))` and offsets `c k` such that each point of `X` eventually lies, in every group,
in one of the bands `band (f k) (c k) 2^{-f (k + 1)}`. -/
def WeissProp (X : Set ℝ) : Prop :=
  ∀ f : ℕ → ℕ, StrictMono f → ∃ G : ℕ → ℕ, StrictMono G ∧ ∃ c : ℕ → ℝ, ∀ x ∈ X,
    ∀ᶠ n in atTop, ∃ k, G n ≤ k ∧ k < G (n + 1) ∧ x ∈ band (f k) (c k) ((1 / 2) ^ f (k + 1))

/-- Bands are invariant under integer translations. -/
lemma add_int_mem_band {a : ℕ} {c ε x : ℝ} (hx : x ∈ band a c ε) (m : ℤ) :
    x + m ∈ band a c ε := by
  obtain ⟨j, h₁, h₂⟩ := hx
  have h2 : (0 : ℝ) < 2 ^ a := by positivity
  have hm : ((j + m * 2 ^ a : ℤ) : ℝ) / 2 ^ a = j / 2 ^ a + m := by
    push_cast; field_simp
  exact ⟨j + m * 2 ^ a, by rw [hm]; linarith, by rw [hm]; linarith⟩

/-- An expansion agreeing with `h` on the block `[a, a + len)` places its value in the band with
offset `blk h a len / 2 ^ (a + len)`. -/
lemma mem_band_of_block {w h : ℕ → Bool} {r : ℝ} (hw : IsExp w r) (a len : ℕ)
    (hag : ∀ i, a ≤ i → i < a + len → w i = h i) :
    r ∈ band a ((blk h a len : ℝ) / 2 ^ (a + len)) ((1 / 2) ^ (a + len)) := by
  have hblk : blk w a len = blk h a len :=
    blk_eq_iff.2 fun i hi => hag (a + i) (by omega) (by omega)
  have hsplit : blk w 0 (a + len) = 2 ^ len * blk w 0 a + blk h a len := by
    rw [blk_add, zero_add, hblk]
  obtain ⟨h₁, h₂⟩ := hw (a + len)
  rw [hsplit] at h₁ h₂
  push_cast at h₁ h₂
  have ha : (0 : ℝ) < 2 ^ a := by positivity
  have hl : (0 : ℝ) < 2 ^ len := by positivity
  set N : ℝ := (blk w 0 a : ℝ)
  set H : ℝ := (blk h a len : ℝ)
  rw [pow_add] at h₁ h₂
  have e1 : H / 2 ^ (a + len) + ((blk w 0 a : ℤ) : ℝ) / 2 ^ a =
      (2 ^ len * N + H) / (2 ^ a * 2 ^ len) := by
    rw [pow_add]; push_cast; field_simp; ring
  have e2 : H / 2 ^ (a + len) + ((blk w 0 a : ℤ) : ℝ) / 2 ^ a + (1 / 2) ^ (a + len) =
      (2 ^ len * N + H + 1) / (2 ^ a * 2 ^ len) := by
    rw [pow_add, div_pow, one_pow]; push_cast; field_simp; ring
  refine ⟨(blk w 0 a : ℤ), ?_, ?_⟩
  · rw [e1, div_le_iff₀ (by positivity)]; linarith
  · rw [e2, le_div_iff₀ (by positivity)]; linarith

/-- Fractional parts of a meagre-additive set form a meagre-additive set. -/
lemma meagreAdditive_fract {X : Set ℝ}
    (hadd : ∀ M : Set ℝ, IsMeagre M → IsMeagre (addSet X M)) {M : Set ℝ} (hM : IsMeagre M) :
    IsMeagre (addSet (Int.fract '' X) M) := by
  have hsub : addSet (Int.fract '' X) M ⊆
      ⋃ n : ℤ, addSet X ((Homeomorph.addRight (n : ℝ)) ⁻¹' M) := by
    rintro z ⟨_, ⟨x, hx, rfl⟩, m, hm, rfl⟩
    refine mem_iUnion.2 ⟨⌊x⌋, x, hx, m - ⌊x⌋, ?_, ?_⟩
    · change m - ⌊x⌋ + (⌊x⌋ : ℝ) ∈ M
      simpa only [sub_add_cancel] using hm
    · rw [← Int.self_sub_floor]; ring
  exact IsMeagre.mono hsub (isMeagre_iUnion fun n => hadd _
    (isMeagre_preimage_homeomorph hM _))

/-- **Meagre-additive sets of reals have the Weiss property.** -/
theorem weissProp_of_meagreAdditive {X : Set ℝ}
    (hadd : ∀ M : Set ℝ, IsMeagre M → IsMeagre (addSet X M)) : WeissProp X := by
  intro f hf
  set X' : Set ℝ := Int.fract '' X with hX'
  have hX'01 : X' ⊆ Icc 0 1 := by
    rintro _ ⟨x, -, rfl⟩
    exact ⟨Int.fract_nonneg x, (Int.fract_lt_one x).le⟩
  have hmeag : IsMeagre (xorSet {w | ∃ r ∈ X', IsExp w r} (B f zeroSeq)) :=
    transfer hX'01 (fun M hM => meagreAdditive_fract hadd hM) (isMeagre_B hf zeroSeq)
  obtain ⟨G, hG, h, hT⟩ := exists_template hf hmeag
  refine ⟨G, hG, fun k => (blk h (f k) (f (k + 1) - f k) : ℝ) / 2 ^ f (k + 1), fun x hx => ?_⟩
  have hw : greedy (Int.fract x) ∈ {w | ∃ r ∈ X', IsExp w r} :=
    ⟨Int.fract x, ⟨x, hx, rfl⟩, isExp_greedy (Int.fract_nonneg x) (Int.fract_lt_one x)⟩
  filter_upwards [hT _ hw] with n ⟨k, hk₁, hk₂, hag⟩
  refine ⟨k, hk₁, hk₂, ?_⟩
  have hlt : f k < f (k + 1) := hf (Nat.lt_succ_self k)
  have hsum : f k + (f (k + 1) - f k) = f (k + 1) := by omega
  have hmem := mem_band_of_block
    (isExp_greedy (Int.fract_nonneg x) (Int.fract_lt_one x)) (f k) (f (k + 1) - f k)
    (fun i hi₁ hi₂ => hag i hi₁ (by omega))
  rw [hsum] at hmem
  have := add_int_mem_band hmem ⌊x⌋
  rwa [Int.fract_add_floor] at this

end TopologyByExample.OpenProblems.Solutions.TbeOp0773

end
end _Consolidated_004

-- Source: TbeOp0773/Avoid.lean
section _Consolidated_005

/-!
# Avoiding horizontal translates of a nowhere dense compact set, uniformly

For a compact nowhere dense set `K` in the plane, the *obstruction* `obst a K c ε` is the set of
points `(x + p₁, p₂)` with `x ∈ band a c ε` and `p ∈ K`: the union of the horizontal translates of
`K` by the points of the band. The main result, `exists_avoid`, says that for every open ball `B`
and every `a` there are `ε > 0` and finitely many open balls inside `B` such that, whatever the
offset `c`, one of these balls misses `obst a K c ε`.

This is our arrangement of the compactness argument in Claim 2 of T. Weiss, *On meager additive
and null additive sets in the Cantor space `2^ω` and in `ℝ`*, Bull. Pol. Acad. Sci. Math. 57
(2009), 91–99 (read directly): Weiss obtains uniform interval sizes on the line; here, in the
plane, we keep a finite list of candidate balls instead, which is what the later recursion needs.
The offset ranges over a compact interval because bands are periodic.

This file was written by Claude (Anthropic's AI model) working under the direction of
Lucas Wiman (lucaswiman).
-/

@[expose] public section

open Set Filter Topology Metric

namespace TopologyByExample.OpenProblems.Solutions.TbeOp0773

/-- The union of the horizontal translates of `K` by the points of `band a c ε`. -/
def obst (a : ℕ) (K : Set (ℝ × ℝ)) (c ε : ℝ) : Set (ℝ × ℝ) :=
  {q | ∃ x ∈ band a c ε, ∃ p ∈ K, q = (x + p.1, p.2)}

/-- The obstruction grows with the width of the band. -/
lemma obst_mono {a : ℕ} {K : Set (ℝ × ℝ)} {c ε ε' : ℝ} (h : ε ≤ ε') :
    obst a K c ε ⊆ obst a K c ε' := by
  rintro q ⟨x, ⟨j, hj₁, hj₂⟩, p, hp, rfl⟩
  exact ⟨x, ⟨j, hj₁, by linarith⟩, p, hp, rfl⟩

/-- Shifting the offset by a lattice step does not change the band. -/
lemma band_add_lattice (a : ℕ) (c ε : ℝ) (m : ℤ) :
    band a (c + m / 2 ^ a) ε = band a c ε := by
  have h2 : (0 : ℝ) < 2 ^ a := by positivity
  ext x
  constructor
  · rintro ⟨j, h₁, h₂⟩
    refine ⟨j + m, ?_, ?_⟩ <;> push_cast <;> rw [add_div] <;> linarith
  · rintro ⟨j, h₁, h₂⟩
    refine ⟨j - m, ?_, ?_⟩ <;> push_cast <;> rw [sub_div] <;> linarith

/-- A finite family of positive reals has a positive lower bound. -/
lemma exists_pos_le_finset {ι : Type*} (t : Finset ι) (r : ι → ℝ) (hr : ∀ i ∈ t, 0 < r i) :
    ∃ ε > 0, ∀ i ∈ t, ε ≤ r i := by
  classical
  induction t using Finset.induction_on with
  | empty => exact ⟨1, one_pos, by simp⟩
  | insert i t hi ih =>
    obtain ⟨ε, hε, hle⟩ := ih fun j hj => hr j (Finset.mem_insert_of_mem hj)
    refine ⟨min ε (r i), lt_min hε (hr i (Finset.mem_insert_self i t)), fun j hj => ?_⟩
    rcases Finset.mem_insert.1 hj with rfl | hj
    · exact min_le_right _ _
    · exact (min_le_left _ _).trans (hle j hj)

/-- The horizontal translate of `K` by `v`. -/
def htrans (K : Set (ℝ × ℝ)) (v : ℝ) : Set (ℝ × ℝ) := {q | ∃ p ∈ K, q = (v + p.1, p.2)}

/-- A horizontal translate is the preimage under a translation of the plane. -/
lemma htrans_eq_preimage (K : Set (ℝ × ℝ)) (v : ℝ) :
    htrans K v = (Homeomorph.addRight ((-v, 0) : ℝ × ℝ)) ⁻¹' K := by
  ext q
  simp only [htrans, mem_preimage, Homeomorph.coe_addRight]
  constructor
  · rintro ⟨p, hp, rfl⟩
    convert hp using 1
    ext <;> simp
  · intro hq
    refine ⟨_, hq, ?_⟩
    ext <;> simp

/-- Horizontal translates of closed sets are closed. -/
lemma isClosed_htrans {K : Set (ℝ × ℝ)} (hK : IsClosed K) (v : ℝ) : IsClosed (htrans K v) := by
  rw [htrans_eq_preimage]; exact hK.preimage (Homeomorph.continuous _)

/-- Horizontal translates of nowhere dense sets are nowhere dense. -/
lemma isNowhereDense_htrans {K : Set (ℝ × ℝ)} (hK : IsNowhereDense K) (v : ℝ) :
    IsNowhereDense (htrans K v) := by
  rw [htrans_eq_preimage]
  have := (Homeomorph.addRight ((-v, 0) : ℝ × ℝ)).symm.isInducing.isNowhereDense_image hK
  rwa [Homeomorph.image_symm] at this

/-- One offset: a ball inside `B` whose triple lies off all translates of `K` by `c + 2^{-a} ℤ`
that can meet `B`. -/
lemma exists_ball_one {a : ℕ} {K : Set (ℝ × ℝ)} (hK : IsCompact K) (hKn : IsNowhereDense K)
    (z : ℝ × ℝ) {ρ : ℝ} (hρ : 0 < ρ) (c : ℝ) :
    ∃ w : ℝ × ℝ, ∃ r > 0, ball w (3 * r) ⊆ ball z ρ ∧
      ∀ q ∈ ball w (3 * r), ∀ j : ℤ, q ∉ htrans K (c + j / 2 ^ a) := by
  classical
  obtain ⟨R, hR⟩ := hK.isBounded.subset_closedBall 0
  have h2 : (0 : ℝ) < 2 ^ a := by positivity
  set M : ℕ := ⌈(2 : ℝ) ^ a * (|z.1| + ρ + R + |c| + 1)⌉₊ with hM
  set F : Set (ℝ × ℝ) :=
    ⋃ j ∈ (Finset.Icc (-(M : ℤ)) M), htrans K (c + j / 2 ^ a) with hF
  have hFc : IsClosed F :=
    (Finset.Icc (-(M : ℤ)) M).finite_toSet.isClosed_biUnion fun j _ =>
      isClosed_htrans hK.isClosed _
  have hFn : IsNowhereDense F := IsNowhereDense.biUnion fun j _ => isNowhereDense_htrans hKn _
  -- every translate meeting `ball z ρ` is in `F`
  have hin : ∀ q ∈ ball z ρ, ∀ j : ℤ, q ∈ htrans K (c + j / 2 ^ a) → q ∈ F := by
    rintro q hq j ⟨p, hp, rfl⟩
    have hpR : dist p 0 ≤ R := hR hp
    have hp1 : |p.1| ≤ R := by
      rw [Prod.dist_eq] at hpR
      have h1 : dist p.1 (0 : ℝ × ℝ).1 ≤ R := (le_max_left _ _).trans hpR
      simpa only [ge_iff_le, Prod.fst_zero, dist_zero_right, Real.norm_eq_abs] using h1
    have hq1 : |c + j / 2 ^ a + p.1 - z.1| < ρ := by
      have h := mem_ball.1 hq
      rw [Prod.dist_eq] at h
      have h1 : dist (c + j / 2 ^ a + p.1) z.1 < ρ := (le_max_left _ _).trans_lt h
      simpa only [gt_iff_lt, Real.dist_eq] using h1
    have hj : |(j : ℝ)| ≤ (2 : ℝ) ^ a * (|z.1| + ρ + R + |c| + 1) := by
      have e : (j : ℝ) = 2 ^ a * (j / 2 ^ a) := by field_simp
      rw [e, abs_mul, abs_of_pos h2]
      refine mul_le_mul_of_nonneg_left ?_ h2.le
      have := abs_sub_abs_le_abs_sub (c + j / 2 ^ a + p.1) z.1
      have h4 := abs_add_le (c + j / 2 ^ a + p.1) (-(c + p.1))
      have h3 : |-(c + p.1)| ≤ |c| + R := by rw [abs_neg]; linarith [abs_add_le c p.1]
      have h5 : c + j / 2 ^ a + p.1 + -(c + p.1) = j / 2 ^ a := by ring
      rw [h5] at h4
      linarith
    have hjM : |(j : ℝ)| ≤ M := hj.trans (Nat.le_ceil _)
    rw [abs_le] at hjM
    refine mem_iUnion₂.2 ⟨j, Finset.mem_Icc.2 ⟨?_, ?_⟩, p, hp, rfl⟩
    · have : (-(M : ℝ)) ≤ j := hjM.1
      exact_mod_cast this
    · exact_mod_cast hjM.2
  -- a point of `ball z ρ` off `F`
  have hint : interior F = ∅ := (hFc.isNowhereDense_iff).1 hFn
  obtain ⟨w, hwB, hwF⟩ : ∃ w ∈ ball z ρ, w ∉ F := by
    by_contra hcon
    push Not at hcon
    have : ball z ρ ⊆ interior F := interior_maximal hcon isOpen_ball
    rw [hint] at this
    exact this (mem_ball_self hρ)
  have hopen : IsOpen (ball z ρ ∩ Fᶜ) := isOpen_ball.inter hFc.isOpen_compl
  obtain ⟨s, hs, hsub⟩ := Metric.isOpen_iff.1 hopen w ⟨hwB, hwF⟩
  refine ⟨w, s / 3, by positivity, ?_, ?_⟩
  · rw [show 3 * (s / 3) = s by ring]
    exact fun q hq => (hsub hq).1
  · intro q hq j hqj
    rw [show 3 * (s / 3) = s by ring] at hq
    exact (hsub hq).2 (hin q (hsub hq).1 j hqj)

/-- **Uniform avoidance.** For a compact nowhere dense `K`, a level `a` and a ball `ball z ρ`, there
are `ε > 0` and finitely many balls inside `ball z ρ` such that for every offset `c` one of them
misses `obst a K c ε`. -/
theorem exists_avoid (a : ℕ) {K : Set (ℝ × ℝ)} (hK : IsCompact K) (hKn : IsNowhereDense K)
    (z : ℝ × ℝ) {ρ : ℝ} (hρ : 0 < ρ) :
    ∃ ε > 0, ∃ T : Finset ((ℝ × ℝ) × ℝ), (∀ b ∈ T, 0 < b.2 ∧ ball b.1 b.2 ⊆ ball z ρ) ∧
      ∀ c : ℝ, ∃ b ∈ T, Disjoint (ball b.1 b.2) (obst a K c ε) := by
  classical
  choose w r hr hsub hoff using fun c : ℝ => exists_ball_one (a := a) hK hKn z hρ c
  have h2 : (0 : ℝ) < 2 ^ a := by positivity
  set s : Set ℝ := Icc 0 (1 / 2 ^ a)
  obtain ⟨t, -, hst⟩ := (isCompact_Icc : IsCompact s).elim_nhds_subcover
    (fun c => ball c (r c)) (fun c _ => ball_mem_nhds c (hr c))
  obtain ⟨ε, hε, hεle⟩ := exists_pos_le_finset t r fun c _ => hr c
  refine ⟨ε, hε, t.image fun c => (w c, r c), ?_, ?_⟩
  · intro b hb
    obtain ⟨c, -, rfl⟩ := Finset.mem_image.1 hb
    refine ⟨hr c, (ball_subset_ball ?_).trans (hsub c)⟩
    linarith [hr c]
  · intro c''
    -- reduce the offset to `[0, 2^{-a})`
    set m : ℤ := ⌊c'' * 2 ^ a⌋
    set c' : ℝ := c'' - m / 2 ^ a
    have hc'' : c'' = c' + m / 2 ^ a := by ring
    have hc's : c' ∈ s := by
      have h₁ := Int.floor_le (c'' * 2 ^ a)
      have h₂ := Int.lt_floor_add_one (c'' * 2 ^ a)
      constructor
      · change 0 ≤ c'' - m / 2 ^ a
        rw [sub_nonneg, div_le_iff₀ h2]; linarith
      · change c'' - m / 2 ^ a ≤ 1 / 2 ^ a
        rw [sub_le_iff_le_add, ← add_div, le_div_iff₀ h2]; linarith
    obtain ⟨c, hct, hcc⟩ := mem_iUnion₂.1 (hst hc's)
    refine ⟨(w c, r c), Finset.mem_image.2 ⟨c, hct, rfl⟩, ?_⟩
    rw [Set.disjoint_left]
    rintro q hq ⟨x, hx, p, hp, rfl⟩
    have hx' : x ∈ band a c' ε := by
      have := band_add_lattice a c' ε m
      rw [← hc''] at this
      rwa [this] at hx
    obtain ⟨j, hj₁, hj₂⟩ := hx'
    have hcc' : |c' - c| < r c := by
      have := mem_ball.1 hcc; rwa [Real.dist_eq] at this
    -- the corresponding point of the translate by `c + j / 2 ^ a`
    have hq' : (c + j / 2 ^ a + p.1, p.2) ∈ ball (w c) (3 * r c) := by
      have hd : dist (c + j / 2 ^ a + p.1, p.2) (x + p.1, p.2) < 2 * r c := by
        rw [Prod.dist_eq, Real.dist_eq, Real.dist_eq, sub_self, abs_zero]
        refine max_lt ?_ (by linarith [hr c])
        have hεc := hεle c hct
        rw [abs_lt]; constructor <;>
          · have := abs_lt.1 hcc'; linarith
      have hq2 := mem_ball.1 hq
      rw [mem_ball]
      linarith [dist_triangle (c + j / 2 ^ a + p.1, p.2) (x + p.1, p.2) (w c)]
    exact hoff c _ hq' j ⟨p, hp, rfl⟩

end TopologyByExample.OpenProblems.Solutions.TbeOp0773

end
end _Consolidated_005

-- Source: TbeOp0773/Plane.lean
section _Consolidated_006

/-!
# Horizontal sums with sets having the Weiss property are meagre in the plane

For `X ⊆ ℝ` and `M ⊆ ℝ × ℝ` let `hsum X M` be the set of points `(x + m₁, m₂)` with `x ∈ X` and
`m ∈ M`, that is, the sum `X × {0} + M`. The main result, `isMeagre_hsum`, says that if `X` has
the Weiss property (`WeissProp`) and `M` is meagre, then `hsum X M` is meagre.

The argument follows the scheme of the proof of Theorem 1 of T. Weiss, *On meager additive and
null additive sets in the Cantor space `2^ω` and in `ℝ`*, Bull. Pol. Acad. Sci. Math. 57 (2009),
91–99 (read directly), transplanted from the line to the horizontal direction of the plane as
Weiss indicates in the proof of his Corollary 3. The bookkeeping is ours: for a compact nowhere
dense `K` we choose the levels `f k` together with finite families of balls (containing the first
balls of a countable base) so that each ball of the `k`-th family contains, for every offset, a
ball of the next family missing the `k`-th obstruction (`exists_avoid`). Running through one
group of indices given by the Weiss property then produces, inside any basic ball, a ball missing
the set of points that lie in the obstructions of all later groups; hence each such set is nowhere
dense.

This file was written by Claude (Anthropic's AI model) working under the direction of
Lucas Wiman (lucaswiman).
-/

@[expose] public section

open Set Filter Topology Metric

namespace TopologyByExample.OpenProblems.Solutions.TbeOp0773

/-- The horizontal sum `X × {0} + M`. -/
def hsum (X : Set ℝ) (M : Set (ℝ × ℝ)) : Set (ℝ × ℝ) :=
  {q | ∃ x ∈ X, ∃ m ∈ M, q = (x + m.1, m.2)}

/-- The horizontal sum is monotone in the second set. -/
lemma hsum_mono {X : Set ℝ} {M M' : Set (ℝ × ℝ)} (h : M ⊆ M') : hsum X M ⊆ hsum X M' := by
  rintro q ⟨x, hx, m, hm, rfl⟩
  exact ⟨x, hx, m, h hm, rfl⟩

/-! ### A countable family of balls -/

/-- A countable family of balls (centre, radius) such that every nonempty open set contains one
of them. -/
lemma exists_ball_base :
    ∃ U : ℕ → (ℝ × ℝ) × ℝ, (∀ i, 0 < (U i).2) ∧
      ∀ V : Set (ℝ × ℝ), IsOpen V → V.Nonempty → ∃ i, ball (U i).1 (U i).2 ⊆ V := by
  obtain ⟨u, hu⟩ := TopologicalSpace.exists_dense_seq (ℝ × ℝ)
  refine ⟨fun i => (u i.unpair.1, 1 / ((i.unpair.2 : ℝ) + 1)), fun i => by positivity, ?_⟩
  rintro V hV ⟨y, hy⟩
  obtain ⟨δ, hδ, hsub⟩ := Metric.isOpen_iff.1 hV y hy
  obtain ⟨r, hr⟩ := exists_nat_one_div_lt (half_pos hδ)
  obtain ⟨p, hp⟩ := hu.exists_dist_lt y (Nat.one_div_pos_of_nat (n := r))
  refine ⟨Nat.pair p r, ?_⟩
  simp only [Nat.unpair_pair]
  intro q hq
  apply hsub
  rw [mem_ball] at hq ⊢
  have := dist_triangle q (u p) y
  rw [dist_comm] at hp
  linarith

/-- A set is nowhere dense if every ball of a family as in `exists_ball_base` contains a ball of
positive radius disjoint from it. -/
lemma isNowhereDense_of_balls {U : ℕ → (ℝ × ℝ) × ℝ}
    (hU : ∀ V : Set (ℝ × ℝ), IsOpen V → V.Nonempty → ∃ i, ball (U i).1 (U i).2 ⊆ V)
    {s : Set (ℝ × ℝ)}
    (h : ∀ i, ∃ w : ℝ × ℝ, ∃ r > 0, ball w r ⊆ ball (U i).1 (U i).2 ∧ Disjoint (ball w r) s) :
    IsNowhereDense s := by
  rw [IsNowhereDense, eq_empty_iff_forall_notMem]
  intro y hy
  obtain ⟨i, hi⟩ := hU _ isOpen_interior ⟨y, hy⟩
  obtain ⟨w, r, hr, hsub, hdis⟩ := h i
  have hcl : Disjoint (ball w r) (closure s) := hdis.closure_right isOpen_ball
  have hw : w ∈ closure s := interior_subset (hi (hsub (mem_ball_self hr)))
  exact Set.disjoint_left.1 hcl (mem_ball_self hr) hw

/-! ### The recursion -/

section Recursion

variable {K : Set (ℝ × ℝ)}

/-- One step of the recursion: from a level `a` and finitely many balls to a higher level and
finitely many smaller balls, one inside each old ball for each offset, missing the obstruction. -/
lemma exists_step (hK : IsCompact K) (hKn : IsNowhereDense K) (a : ℕ)
    (𝓑 : Finset ((ℝ × ℝ) × ℝ)) :
    ∃ a' > a, ∃ 𝓑' : Finset ((ℝ × ℝ) × ℝ), (∀ b ∈ 𝓑', 0 < b.2) ∧
      ∀ b ∈ 𝓑, 0 < b.2 → ∀ c : ℝ, ∃ b' ∈ 𝓑', ball b'.1 b'.2 ⊆ ball b.1 b.2 ∧
        Disjoint (ball b'.1 b'.2) (obst a K c ((1 / 2) ^ a')) := by
  classical
  have hone : ∀ b : (ℝ × ℝ) × ℝ, ∃ ε > 0, ∃ T : Finset ((ℝ × ℝ) × ℝ),
      (∀ b' ∈ T, 0 < b'.2 ∧ ball b'.1 b'.2 ⊆ ball b.1 b.2) ∧
      (0 < b.2 → ∀ c : ℝ, ∃ b' ∈ T, Disjoint (ball b'.1 b'.2) (obst a K c ε)) := by
    intro b
    by_cases hb : 0 < b.2
    · obtain ⟨ε, hε, T, hT, hc⟩ := exists_avoid a hK hKn b.1 hb
      exact ⟨ε, hε, T, hT, fun _ => hc⟩
    · exact ⟨1, one_pos, ∅, by simp, fun h => absurd h hb⟩
  choose ε hε T hT hc using hone
  obtain ⟨ε₀, hε₀, hle⟩ := exists_pos_le_finset 𝓑 ε fun b _ => hε b
  obtain ⟨n, hn⟩ := exists_pow_lt_of_lt_one hε₀ (by norm_num : (1 / 2 : ℝ) < 1)
  refine ⟨max n a + 1, by omega, 𝓑.biUnion T, ?_, ?_⟩
  · intro b' hb'
    obtain ⟨b, -, hb'T⟩ := Finset.mem_biUnion.1 hb'
    exact (hT b b' hb'T).1
  · intro b hb hbpos c
    obtain ⟨b', hb'T, hdis⟩ := hc b hbpos c
    refine ⟨b', Finset.mem_biUnion.2 ⟨b, hb, hb'T⟩, (hT b b' hb'T).2, ?_⟩
    refine hdis.mono_right (obst_mono ?_)
    calc (1 / 2 : ℝ) ^ (max n a + 1) ≤ (1 / 2) ^ n :=
          pow_le_pow_of_le_one (by norm_num) (by norm_num) (by omega)
      _ ≤ ε₀ := hn.le
      _ ≤ ε b := hle b hb

end Recursion

/-- **Horizontal sums with a compact nowhere dense set.** If `X` has the Weiss property and `K` is
compact and nowhere dense, then `hsum X K` is meagre. -/
theorem isMeagre_hsum_of_isCompact {X : Set ℝ} (hX : WeissProp X) {K : Set (ℝ × ℝ)}
    (hK : IsCompact K) (hKn : IsNowhereDense K) : IsMeagre (hsum X K) := by
  classical
  obtain ⟨U, hUpos, hU⟩ := exists_ball_base
  choose a' ha' 𝓑' h𝓑'pos h𝓑' using exists_step hK hKn
  -- the recursion on (level, finite family of balls)
  let seq : ℕ → ℕ × Finset ((ℝ × ℝ) × ℝ) := fun k =>
    Nat.rec (motive := fun _ => ℕ × Finset ((ℝ × ℝ) × ℝ)) (0, {U 0})
      (fun k s => (a' s.1 s.2, 𝓑' s.1 s.2 ∪ (Finset.range (k + 2)).image U)) k
  have hseq : ∀ k, seq (k + 1) =
      (a' (seq k).1 (seq k).2, 𝓑' (seq k).1 (seq k).2 ∪ (Finset.range (k + 2)).image U) :=
    fun k => rfl
  set f : ℕ → ℕ := fun k => (seq k).1 with hf_def
  set 𝓑 : ℕ → Finset ((ℝ × ℝ) × ℝ) := fun k => (seq k).2 with h𝓑_def
  have hf : StrictMono f := strictMono_nat_of_lt_succ fun k => by
    change (seq k).1 < (seq (k + 1)).1
    rw [hseq]; exact ha' _ _
  have hpos : ∀ k, ∀ b ∈ 𝓑 k, 0 < b.2 := by
    intro k
    cases k with
    | zero =>
      intro b hb
      change b ∈ ({U 0} : Finset _) at hb
      rw [Finset.mem_singleton.1 hb]; exact hUpos 0
    | succ k =>
      intro b hb
      change b ∈ (seq (k + 1)).2 at hb
      rw [hseq] at hb
      rcases Finset.mem_union.1 hb with hb | hb
      · exact h𝓑'pos _ _ b hb
      · obtain ⟨i, -, rfl⟩ := Finset.mem_image.1 hb; exact hUpos i
  have hbase : ∀ k, ∀ i ≤ k, U i ∈ 𝓑 k := by
    intro k
    cases k with
    | zero =>
      intro i hi
      rw [Nat.le_zero.1 hi]
      exact Finset.mem_singleton_self _
    | succ k =>
      intro i hi
      change U i ∈ (seq (k + 1)).2
      rw [hseq]
      exact Finset.mem_union_right _ (Finset.mem_image.2 ⟨i, Finset.mem_range.2 (by omega), rfl⟩)
  have hnext : ∀ k, ∀ b ∈ 𝓑 k, ∀ c : ℝ, ∃ b' ∈ 𝓑 (k + 1), ball b'.1 b'.2 ⊆ ball b.1 b.2 ∧
      Disjoint (ball b'.1 b'.2) (obst (f k) K c ((1 / 2) ^ f (k + 1))) := by
    intro k b hb c
    obtain ⟨b', hb', hsub, hdis⟩ := h𝓑' (seq k).1 (seq k).2 b hb (hpos k b hb) c
    refine ⟨b', ?_, hsub, ?_⟩
    · change b' ∈ (seq (k + 1)).2
      rw [hseq]; exact Finset.mem_union_left _ hb'
    · change Disjoint _ (obst (seq k).1 K c ((1 / 2) ^ (seq (k + 1)).1))
      rw [hseq]; exact hdis
  -- the Weiss property for `f`
  obtain ⟨G, hG, c, hXc⟩ := hX f hf
  -- chains of balls through consecutive levels
  have hchain : ∀ L k, ∀ b ∈ 𝓑 k, ∃ b' ∈ 𝓑 (k + L), ball b'.1 b'.2 ⊆ ball b.1 b.2 ∧
      ∀ i, k ≤ i → i < k + L →
        Disjoint (ball b'.1 b'.2) (obst (f i) K (c i) ((1 / 2) ^ f (i + 1))) := by
    intro L
    induction L with
    | zero => exact fun k b hb => ⟨b, hb, subset_rfl, fun i h₁ h₂ => by omega⟩
    | succ L ih =>
      intro k b hb
      obtain ⟨b₁, hb₁, hsub₁, hdis₁⟩ := ih k b hb
      obtain ⟨b₂, hb₂, hsub₂, hdis₂⟩ := hnext (k + L) b₁ hb₁ (c (k + L))
      refine ⟨b₂, hb₂, hsub₂.trans hsub₁, fun i h₁ h₂ => ?_⟩
      rcases Nat.lt_succ_iff_lt_or_eq.1 (show i < k + L + 1 by omega) with h | h
      · exact (hdis₁ i h₁ h).mono_left hsub₂
      · rw [h]; exact hdis₂
  -- the sets `C m`
  let C : ℕ → Set (ℝ × ℝ) := fun m =>
    {q | ∀ n ≥ m, ∃ k, G n ≤ k ∧ k < G (n + 1) ∧ q ∈ obst (f k) K (c k) ((1 / 2) ^ f (k + 1))}
  have hcover : hsum X K ⊆ ⋃ m, C m := by
    rintro q ⟨x, hx, p, hp, rfl⟩
    obtain ⟨N, hN⟩ := eventually_atTop.1 (hXc x hx)
    refine mem_iUnion.2 ⟨N, fun n hn => ?_⟩
    obtain ⟨k, hk₁, hk₂, hband⟩ := hN n hn
    exact ⟨k, hk₁, hk₂, x, hband, p, hp, rfl⟩
  refine IsMeagre.mono hcover (isMeagre_iUnion fun m => IsNowhereDense.isMeagre ?_)
  refine isNowhereDense_of_balls hU fun i => ?_
  set n := max m i
  have hGn : i ≤ G n := le_trans (le_max_right m i) (hG.id_le n)
  have hlt : G n < G (n + 1) := hG (Nat.lt_succ_self n)
  obtain ⟨b', hb', hsub, hdis⟩ := hchain (G (n + 1) - G n) (G n) (U i) (hbase _ i hGn)
  refine ⟨b'.1, b'.2, hpos _ b' hb', hsub, Set.disjoint_left.2 fun q hq hqC => ?_⟩
  obtain ⟨k, hk₁, hk₂, hqk⟩ := hqC n (le_max_left m i)
  exact Set.disjoint_left.1 (hdis k hk₁ (by omega)) hq hqk

/-- **Horizontal sums with meagre sets.** If `X ⊆ ℝ` has the Weiss property and `M ⊆ ℝ × ℝ` is
meagre, then `X × {0} + M` is meagre. -/
theorem isMeagre_hsum {X : Set ℝ} (hX : WeissProp X) {M : Set (ℝ × ℝ)} (hM : IsMeagre M) :
    IsMeagre (hsum X M) := by
  obtain ⟨F, hFc, hFn, hMF⟩ := TbeOp1756.exists_seq_of_isMeagre hM
  have hsub : hsum X M ⊆ ⋃ n : ℕ, ⋃ R : ℕ, hsum X (F n ∩ closedBall 0 R) := by
    rintro q ⟨x, hx, m, hm, rfl⟩
    obtain ⟨n, hn⟩ := mem_iUnion.1 (hMF hm)
    obtain ⟨R, hR⟩ := exists_nat_ge (dist m 0)
    exact mem_iUnion₂.2 ⟨n, R, x, hx, m, ⟨hn, mem_closedBall.2 hR⟩, rfl⟩
  refine IsMeagre.mono hsub (isMeagre_iUnion fun n => isMeagre_iUnion fun R => ?_)
  exact isMeagre_hsum_of_isCompact hX ((isCompact_closedBall 0 _).inter_left (hFc n))
    ((hFn n).mono inter_subset_left)

end TopologyByExample.OpenProblems.Solutions.TbeOp0773

end
end _Consolidated_006
