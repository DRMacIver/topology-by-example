/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.OpenProblems.Resolved.Arrows
public import TopologyByExample.Theorems.Metacompactness
import Mathlib.Data.Finsupp.Interval
import Mathlib.Data.Int.Interval

/-!
# Bipartite relations and a metacompact neighbourhood

For a free abelian group with a topology given by relations we record the topology of the space of
generators. If all the relations lead from a set `A` to a disjoint set `D`, there is no cancellation
in the submonoids, and the basic neighbourhoods of zero are metacompact.

This file was written by Claude Opus 5.6 (Anthropic's AI model) working under the direction of
Deklan Webster.
-/

public section

open Set Function Topology TopologicalSpace Relation

namespace TopologyByExample.OpenProblems.Resolved.Arrows

variable {X ι : Type*} {R : ι → X → X → Prop}

/-- The topology on the set of generators. -/
@[expose, reducible] def space (R : ι → X → X → Prop) (hne : Nonempty ι)
    (hd : ∀ i j, ∃ k, ∀ x y, R k x y → R i x y ∧ R j x y) : TopologicalSpace X where
  IsOpen s := ∀ x ∈ s, ∃ i, ∀ y, R i x y → y ∈ s
  isOpen_univ _ _ := ⟨hne.some, fun _ _ ↦ mem_univ _⟩
  isOpen_inter s t hs ht x hx := by
    obtain ⟨i, hi⟩ := hs x hx.1
    obtain ⟨j, hj⟩ := ht x hx.2
    obtain ⟨k, hk⟩ := hd i j
    exact ⟨k, fun y hy ↦ ⟨hi y (hk _ _ hy).1, hj y (hk _ _ hy).2⟩⟩
  isOpen_sUnion s hs x := by
    rintro ⟨t, ht, hx⟩
    obtain ⟨i, hi⟩ := hs t ht x hx
    exact ⟨i, fun y hy ↦ ⟨t, ht, hi y hy⟩⟩

theorem mem_nhds_space {hne : Nonempty ι} {hd : ∀ i j, ∃ k, ∀ x y, R k x y → R i x y ∧ R j x y}
    (hr : ∀ i x, R i x x) (ht : ∀ i x y z, R i x y → R i y z → R i x z) (x : X) (s : Set X) :
    s ∈ @nhds X (space R hne hd) x ↔ ∃ i, ∀ y, R i x y → y ∈ s := by
  let := space R hne hd
  rw [_root_.mem_nhds_iff]
  constructor
  · rintro ⟨t, hts, ho, hx⟩
    obtain ⟨i, hi⟩ := ho x hx
    exact ⟨i, fun y hy ↦ hts (hi y hy)⟩
  · rintro ⟨i, hi⟩
    exact ⟨{y | R i x y}, hi, fun y hy ↦ ⟨i, fun z hz ↦ ht i _ _ _ hy hz⟩, hr i x⟩

section Bipartite

variable {D A : Type*} {R : ι → D ⊕ A → D ⊕ A → Prop}

/-- All non-trivial pairs of the relation lead from `A` to `D`. -/
@[expose] def Bip (r : D ⊕ A → D ⊕ A → Prop) : Prop :=
  ∀ x y, r x y → x = y ∨ ∃ a d, x = Sum.inr a ∧ y = Sum.inl d

theorem mon_sign {r : D ⊕ A → D ⊕ A → Prop} (h : Bip r) {p : D ⊕ A →₀ ℤ} (hp : p ∈ mon r) :
    (∀ d, 0 ≤ p (Sum.inl d)) ∧ ∀ a, p (Sum.inr a) ≤ 0 := by
  classical
  induction hp using AddSubmonoid.closure_induction with
  | mem z hz =>
    obtain ⟨x, y, hxy, rfl⟩ := hz
    rcases h x y hxy with rfl | ⟨a, d, rfl, rfl⟩
    · simp
    · refine ⟨fun e ↦ ?_, fun b ↦ ?_⟩
      · rw [Finsupp.sub_apply, Finsupp.single_apply, Finsupp.single_apply]
        simp only [reduceCtorEq, ite_false, sub_zero]
        split_ifs <;> norm_num
      · rw [Finsupp.sub_apply, Finsupp.single_apply, Finsupp.single_apply]
        simp only [reduceCtorEq, ite_false, zero_sub]
        split_ifs <;> norm_num
  | zero => simp
  | add a b _ _ ha hb =>
    exact ⟨fun d ↦ add_nonneg (ha.1 d) (hb.1 d), fun d ↦ add_nonpos (ha.2 d) (hb.2 d)⟩

/-- An element has only finitely many decompositions into two elements of the submonoid. -/
theorem finite_summands {r : D ⊕ A → D ⊕ A → Prop} (h : Bip r) (f : D ⊕ A →₀ ℤ) :
    {p | p ∈ mon r ∧ f - p ∈ mon r}.Finite := by
  classical
  let m : D ⊕ A →₀ ℤ := f.mapRange (fun n ↦ |n|) abs_zero
  refine (Set.finite_Icc (-m) m).subset fun p ⟨h1, h2⟩ ↦ ?_
  have key (x : D ⊕ A) : -|f x| ≤ p x ∧ p x ≤ |f x| := by
    have e : (f - p) x = f x - p x := rfl
    rcases x with d | a
    · have h3 := (mon_sign h h1).1 d
      have h4 := (mon_sign h h2).1 d
      rw [e] at h4
      have := le_abs_self (f (Sum.inl d))
      constructor <;> linarith
    · have h3 := (mon_sign h h1).2 a
      have h4 := (mon_sign h h2).2 a
      rw [e] at h4
      have := neg_abs_le (f (Sum.inr a))
      constructor <;> linarith
  exact ⟨fun x ↦ by simpa [m] using (key x).1, fun x ↦ by simpa [m] using (key x).2⟩

/-- The basic neighbourhoods are metacompact. -/
theorem metacompact {hne : Nonempty ι} {hd : ∀ i j, ∃ k, ∀ x y, R k x y → R i x y ∧ R j x y}
    (hb : ∀ i, Bip (R i)) (i₀ : ι) (x : D ⊕ A →₀ ℤ) :
    letI := (sys R hne hd).top
    MetacompactSpace {y | y - x ∈ (sys R hne hd).U i₀} := by
  let := (sys R hne hd).top
  set Y := {y | y - x ∈ (sys R hne hd).U i₀} with hY
  refine ⟨fun 𝒰 ho hc ↦ ?_⟩
  have hk (g : Y) : ∃ i, (∀ u v, R i u v → R i₀ u v) ∧
      ∃ W ∈ 𝒰, ∀ y : Y, y.val - g.val ∈ mon (R i) → y ∈ W := by
    obtain ⟨W, hW, hg⟩ := hc.symm ▸ mem_univ g
    obtain ⟨t, htW, hto⟩ := isOpen_induced_iff.1 (ho W hW)
    have hgt : g.val ∈ t := by rw [← hto] at hg; exact hg
    obtain ⟨i, hi⟩ := htW g.val hgt
    obtain ⟨k, hk⟩ := hd i i₀
    refine ⟨k, fun u v h ↦ (hk _ _ h).2, W, hW, fun y hy ↦ ?_⟩
    have := hi _ (mon_mono (fun _ _ h ↦ (hk _ _ h).1) hy)
    rw [add_sub_cancel] at this
    rw [← hto]
    exact this
  choose k hk W hW hkW using hk
  refine ⟨range fun g : Y ↦ {y : Y | y.val - g.val ∈ mon (R (k g))}, ?_, ?_, fun f ↦ ?_, ?_⟩
  · rintro _ ⟨g, rfl⟩
    exact ((sys R hne hd).isOpen_translate g.val (k g)).preimage continuous_subtypeVal
  · refine eq_univ_of_forall fun g ↦ ⟨_, ⟨g, rfl⟩, ?_⟩
    change g.val - g.val ∈ mon (R (k g))
    rw [sub_self]
    exact zero_mem _
  · have hfin : {g : Y | f.val - g.val ∈ mon (R (k g))}.Finite := by
      refine Set.Finite.of_finite_image (f := fun g : Y ↦ g.val - x)
        ((finite_summands (hb i₀) (f.val - x)).subset ?_)
        (fun a _ b _ h ↦ Subtype.ext (sub_left_injective h))
      rintro _ ⟨g, hg, rfl⟩
      refine ⟨g.property, ?_⟩
      rw [sub_sub_sub_cancel_right]
      exact mon_mono (hk g) hg
    refine Set.Finite.of_finite_image (f := Subtype.val) ((hfin.image fun g : Y ↦
      {y : Y | y.val - g.val ∈ mon (R (k g))}).subset ?_) Subtype.val_injective.injOn
    rintro _ ⟨⟨_, g, rfl⟩, hf, rfl⟩
    exact ⟨g, hf, rfl⟩
  · rintro _ ⟨g, rfl⟩
    exact ⟨W g, hW g, fun y hy ↦ hkW g y hy⟩

end Bipartite

end TopologyByExample.OpenProblems.Resolved.Arrows
