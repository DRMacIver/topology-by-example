/-
Copyright (c) 2026 Evgenii Pavlov. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Evgenii Pavlov
-/
module

import Mathlib.Algebra.EuclideanDomain.Basic
import Mathlib.Algebra.EuclideanDomain.Field
import Mathlib.Analysis.Normed.Field.Basic
import Mathlib.Analysis.Normed.Order.Lattice
public import TopologyByExample.Theorems.ArcConnectedness
public import TopologyByExample.Theorems.LinesWithOrigins
import Mathlib.Tactic.TypeStar

/-!
# Arc connectedness of the countable power of the line with two origins

The line with two origins admits no injective path between the origins. In the product,
a coordinate with distinct real projections can serve as an interval parameter. If all
projections agree, let two auxiliary coordinates trace a simple plane loop. On a third
coordinate where the endpoints differ, keep their values constant near the respective
ends. This separates the two ends even within the image of the path.

This file was written by Codex (OpenAI, GPT-6) under the direction of Evgenii Pavlov.
-/

public section

namespace TopologyByExample.SpaceProperties.LineTwoOriginsPowerArc

open Set Topology Function WithOrigins
open scoped unitInterval

noncomputable section

private abbrev X := LineWithOrigins Bool
private abbrev P := ℕ → X
private abbrev pr : X → ℝ := proj

private theorem sheets (x : X) : ∃ s : Bool, mk (pr x) s = x := by
  obtain ⟨a, s, rfl⟩ := exists_mk x
  exact ⟨s, rfl⟩

private theorem common_sheet {x y : X} (hd : pr x ≠ pr y) :
    ∃ s : Bool, mk (pr x) s = x ∧ mk (pr y) s = y := by
  obtain ⟨s, hs⟩ := sheets x
  obtain ⟨t, ht⟩ := sheets y
  by_cases hx : pr x = 0
  · exact ⟨s, hs, (mk_eq_mk_of_ne (fun h ↦ hd (hx.trans h.symm)) _ _).trans ht⟩
  · exact ⟨t, (mk_eq_mk_of_ne hx _ _).trans hs, ht⟩

private theorem distinct_projections (p q : P) (i : ℕ) (h : pr (p i) ≠ pr (q i)) :
    ∃ γ : Path p q, IsEmbedding γ := by
  classical
  obtain ⟨s, ha, hb⟩ := common_sheet h
  have : Nonempty X := ⟨p i⟩
  let : PathConnectedSpace X := pathPreconnectedSpace_iff_pathConnectedSpace.mp
    LineWithOrigins.pathPreconnectedSpace
  let f (t : I) (j : ℕ) : X := if j = i then
    mk ((1 - (t : ℝ)) * pr (p i) + t * pr (q i)) s else (PathConnectedSpace.somePath (p j) (q j)) t
  have hf : Continuous f := continuous_pi fun j ↦ by
    by_cases hj : j = i
    · simp only [f, hj, ite_true]
      exact (continuous_chart s).comp (by fun_prop)
    · simpa only [f, hj, ite_false] using (PathConnectedSpace.somePath (p j) (q j)).continuous
  have hzero : f 0 = p := by ext j; by_cases e : j = i <;> simp [f, e, ha]
  have hone : f 1 = q := by ext j; by_cases e : j = i <;> simp [f, e, hb]
  refine ⟨⟨⟨f, hf⟩, hzero, hone⟩, ?_⟩
  let read (y : P) : ℝ := pr (y i)
  have hr : Continuous read := continuous_proj.comp (continuous_apply i)
  have hinj : Injective (read ∘ f) := by
    intro t u e
    change pr (f t i) = pr (f u i) at e
    simp only [f, ite_true, proj_mk] at e
    apply Subtype.ext
    exact (mul_eq_zero.mp (show ((t : ℝ) - u) * (pr (q i) - pr (p i)) = 0 by
      linarith)).resolve_right
      (sub_ne_zero.mpr h.symm) |> sub_eq_zero.mp
  exact IsEmbedding.of_comp hf hr ((hr.comp hf).isClosedEmbedding hinj).isEmbedding

private def bump (t : I) : ℝ := t * (1 - (t : ℝ))
private def middle (t : I) : ℝ := max 0 (1 - 4 * |(t : ℝ) - 1 / 2|)
private def height (k i : ℕ) (t : I) : ℝ :=
  if i = k + 1 then bump t else if i = k + 2 then t * bump t else middle t
private def sign (a : ℝ) : ℝ := if a < 0 then -1 else 1

private theorem cont_height (k i : ℕ) : Continuous (height k i) := by
  unfold height
  split_ifs <;> simp only [bump, middle] <;> fun_prop

private theorem height_mid (k i : ℕ) (t : I) (ht : (t : ℝ) = 1 / 2) : 0 < height k i t := by
  unfold height bump middle
  split_ifs <;> norm_num [ht]

private theorem sign_ne (a : ℝ) : sign a ≠ 0 := by unfold sign; split_ifs <;> norm_num

private def liftPath (a : ℝ) (s₀ s₁ : Bool) (k i : ℕ) (t : I) : X :=
  if (t : ℝ) ≤ 1 / 2 then mk (a + sign a * height k i t) s₀
  else mk (a + sign a * height k i t) s₁

private theorem cont_liftPath (a : ℝ) (s₀ s₁ : Bool) (k i : ℕ) :
    Continuous (liftPath a s₀ s₁ k i) := by
  have hr : Continuous fun t : I ↦ a + sign a * height k i t :=
    continuous_const.add (continuous_const.mul (cont_height k i))
  apply ((continuous_chart s₀).comp hr).if_le ((continuous_chart s₁).comp hr)
    continuous_subtypeVal continuous_const
  intro t ht
  apply mk_eq_mk_of_ne
  have hh := height_mid k i t ht
  unfold sign
  split_ifs <;> linarith

private theorem proj_liftPath (a : ℝ) (s₀ s₁ : Bool) (k i : ℕ) (t : I) :
    pr (liftPath a s₀ s₁ k i t) = a + sign a * height k i t := by
  unfold liftPath
  split_ifs <;> rfl

private theorem bump_pair {t u : I} (h : bump t = bump u)
    (h' : (t : ℝ) * bump t = u * bump u) :
    t = u ∨ t = 0 ∧ u = 1 ∨ t = 1 ∧ u = 0 := by
  rw [← h] at h'
  by_cases ht : bump t = 0
  · have hu : bump u = 0 := h.symm.trans ht
    have ends (v : I) (hv : bump v = 0) : v = 0 ∨ v = 1 := by
      rcases mul_eq_zero.mp hv with hv | hv
      · exact Or.inl (Subtype.ext hv)
      · exact Or.inr (Subtype.ext (by change (v : ℝ) = 1; linarith))
    rcases ends t ht with rfl | rfl <;> rcases ends u hu with rfl | rfl <;> simp
  · exact Or.inl (Subtype.ext (mul_right_cancel₀ ht h'))

private theorem middle_zero {t : I} (ht : bump t < 3 / 16) : middle t = 0 := by
  unfold middle
  apply max_eq_left
  by_cases he : (t : ℝ) ≤ 1 / 4
  · rw [abs_of_nonpos (by linarith : (t : ℝ) - 1 / 2 ≤ 0)]
    linarith
  · have hh : 3 / 4 < (t : ℝ) := by
      by_contra! hn
      unfold bump at ht
      nlinarith [mul_nonneg (show 0 ≤ (t : ℝ) - 1 / 4 by linarith)
        (show 0 ≤ 3 / 4 - (t : ℝ) by linarith)]
    rw [abs_of_nonneg (by linarith : 0 ≤ (t : ℝ) - 1 / 2)]
    linarith

private abbrev Sep {Z : Type*} [TopologicalSpace Z] (x y : Z) :=
  ∃ u v : Set Z, IsOpen u ∧ IsOpen v ∧ x ∈ u ∧ y ∈ v ∧ Disjoint u v

private theorem embedded_loop (f : I → P) (hf : Continuous f) (k : ℕ)
    (read : P → ℝ × ℝ) (hr : Continuous read)
    (heval : ∀ t : I, read (f t) = (bump t, t * bump t))
    (hne : f 0 k ≠ f 1 k)
    (htail : ∀ t, bump t < 3 / 16 → f t k = f 0 k ∨ f t k = f 1 k) :
    IsEmbedding f := by
  let g := rangeFactorization f
  have hg : Continuous g := hf.subtype_mk _
  have pair {t u : I} (e : read (f t) = read (f u)) := by
    rw [heval, heval, Prod.mk.injEq] at e
    exact bump_pair e.1 e.2
  have hinj : Injective g := by
    intro t u e
    have e' : f t = f u := congrArg Subtype.val e
    rcases pair (congrArg read e') with h | ⟨rfl, rfl⟩ | ⟨rfl, rfl⟩
    · exact h
    · exact (hne (congrFun e' k)).elim
    · exact (hne (congrFun e'.symm k)).elim
  have hrs : Continuous fun x : range f ↦ read x.val := hr.comp continuous_subtypeVal
  have hks : Continuous fun x : range f ↦ x.val k := (continuous_apply k).comp continuous_subtypeVal
  have ends : Sep (g 0) (g 1) := by
    let W : Set (range f) := {z | (read z.val).1 < 3 / 16}
    let U (a : X) : Set (range f) := W ∩ {z | z.val k ≠ a}
    have ho (a : X) : IsOpen (U a) :=
      (isOpen_lt hrs.fst continuous_const).inter
        ((isClosed_singleton (X := X) (x := a)).isOpen_compl.preimage hks)
    refine ⟨U (f 1 k), U (f 0 k), ho _, ho _, ⟨?_, hne⟩, ⟨?_, hne.symm⟩, ?_⟩
    · change (read (f 0)).1 < 3 / 16
      norm_num [heval, bump]
    · change (read (f 1)).1 < 3 / 16
      norm_num [heval, bump]
    · apply Set.disjoint_left.mpr
      rintro ⟨_, t, rfl⟩ h₁ h₂
      have hlt := h₁.1
      change (read (f t)).1 < 3 / 16 at hlt
      rw [heval] at hlt
      exact (htail t hlt).elim h₂.2 h₁.2
  have : T2Space (range f) := by
    constructor
    rintro ⟨_, t, rfl⟩ ⟨_, u, rfl⟩ h
    change g t ≠ g u at h
    by_cases e : read (f t) = read (f u)
    · rcases pair e with rfl | ⟨rfl, rfl⟩ | ⟨rfl, rfl⟩
      · exact (h rfl).elim
      · exact ends
      · obtain ⟨U,V,hU,hV,hx,hy,hd⟩ := ends
        exact ⟨V,U,hV,hU,hy,hx,hd.symm⟩
    · obtain ⟨U,V,hU,hV,hx,hy,hd⟩ := t2_separation e
      exact ⟨_, _, hU.preimage hrs, hV.preimage hrs, hx, hy, hd.preimage _⟩
  exact IsEmbedding.subtypeVal.comp (hg.isClosedEmbedding hinj).isEmbedding

private theorem same_projections (p q : P) (h : ∀ i, pr (p i) = pr (q i))
    (k : ℕ) (hk : p k ≠ q k) : ∃ γ : Path p q, IsEmbedding γ := by
  classical
  let a (i : ℕ) := pr (p i)
  choose s hs using fun i ↦ sheets (p i)
  choose v hv using fun i ↦ sheets (q i)
  have hv' (i) : mk (a i) (v i) = q i := by
    change mk (pr (p i)) _ = _
    rw [h i]
    exact hv i
  let f (t : I) (i : ℕ) : X := liftPath (a i) (s i) (v i) k i t
  have hf : Continuous f := continuous_pi fun i ↦ cont_liftPath ..
  have h₀ (i) : height k i 0 = 0 := by
    unfold height
    split_ifs <;> norm_num [bump, middle]
  have h₁ (i) : height k i 1 = 0 := by
    unfold height
    split_ifs <;> norm_num [bump, middle]
  have hp : f 0 = p := by funext i; simpa [f, liftPath, h₀] using hs i
  have hq : f 1 = q := by
    funext i
    have he : ¬ ((1 : I) : ℝ) ≤ 1 / 2 := by norm_num
    simp only [f, liftPath, he, ite_false, h₁, mul_zero, add_zero]
    exact hv' i
  let r (i : ℕ) (z : P) := (pr (z i) - a i) / sign (a i)
  have hr (i) : Continuous (r i) :=
    ((continuous_proj.comp (continuous_apply i)).sub continuous_const).div_const _
  have re (i) (t : I) : r i (f t) = height k i t := by
    simp [r, f, proj_liftPath, sign_ne]
  refine ⟨⟨⟨f, hf⟩, hp, hq⟩, embedded_loop f hf k
    (fun z ↦ (r (k+1) z, r (k+2) z)) ((hr _).prodMk (hr _)) ?_ ?_ ?_⟩
  · intro t
    simp [re, height]
  · simpa only [hp, hq] using hk
  · intro t ht
    rw [hp, hq]
    have hz : height k k t = 0 := by simp [height, middle_zero ht]
    by_cases e : (t : ℝ) ≤ 1 / 2
    · left
      simpa only [f, liftPath, e, ite_true, hz, mul_zero, add_zero] using hs k
    · right
      simpa only [f, liftPath, e, ite_false, hz, mul_zero, add_zero] using hv' k

/-- Distinct points in the power are joined by a topological embedding of the interval. -/
theorem exists_embedded_path (p q : ℕ → LineWithOrigins Bool) (hpq : p ≠ q) :
    ∃ γ : Path p q, IsEmbedding γ := by
  by_cases h : ∃ i, pr (p i) ≠ pr (q i)
  · obtain ⟨i, hi⟩ := h
    exact distinct_projections p q i hi
  · push Not at h
    obtain ⟨k, hk⟩ : ∃ k, p k ≠ q k := by simpa only [Function.ne_iff] using hpq
    exact same_projections p q h k hk

/-- The countable power of the line with two origins is arc connected. -/
theorem arcConnectedSpace : ArcConnectedSpace (ℕ → LineWithOrigins Bool) :=
  ⟨exists_embedded_path⟩

/-- The countable power of the line with two origins is injectively path connected. -/
theorem injectivelyPathConnectedSpace : InjectivelyPathConnectedSpace (ℕ → LineWithOrigins Bool)
    := by
  constructor
  intro p q hpq
  obtain ⟨γ, hγ⟩ := exists_embedded_path p q hpq
  exact ⟨γ, hγ.injective⟩

end

end TopologyByExample.SpaceProperties.LineTwoOriginsPowerArc
