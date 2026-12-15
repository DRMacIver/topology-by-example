/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Cardinals.LargePowerSingularGeneric
public import TopologyByExample.Cardinals.LargePowerSingularVec
import TopologyByExample.Crosswalk.AssertDecl

/-!
# Lindelöf degree in the countable power of the layered space

Test ordinary points by the layer tag and a prefix of their branch. Test
special points by singletons. Along a sequence of growing tests excluding
each previous approximation, the union of the initial segments of the
original branch gives a special node. It belongs to the chosen anchors
because it is an actual prefix and the approximations approach it.
Fixing each approximation through the next test keeps the witnessed
split inside this node, so all sequences with these prefixes converge
to the same special point.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public noncomputable section

open Set Cardinal Filter Topology

namespace TopologyByExample.Cardinals.SingularTests

open Layers
open NodeTree (Node Near)

variable {μ : Cardinal.{0}} {h : aleph 1 ≤ μ} {f : Family μ}

local instance : Infinite I :=
  aleph0_le_mk_iff.mp ((aleph0_le_aleph _).trans_eq (mk_ord_toType _).symm)

private abbrev X (h : aleph 1 ≤ μ) (f : Family μ) := Layers.Point (scheme h f)

private def checkAt (x : X h f) (i : I) : Set (X h f) :=
  match x.label with
  | .inr _ => {x}
  | .inl a => {y | ∃ b : f.B, y = ⟨x.tag, .inl b⟩ ∧ ∀ j ≤ i, b.val j = a.val j}

private theorem self_checkAt (x : X h f) (i : I) : x ∈ checkAt x i := by
  rcases x with ⟨t, a | s⟩
  · exact ⟨a, rfl, fun _ _ ↦ rfl⟩
  exact rfl

private theorem checkAt_separate (x y : X h f) (hne : x ≠ y) :
    ∃ i, ∀ j ≥ i, y ∉ checkAt x j := by
  rcases x with ⟨t, a | s⟩
  · rcases y with ⟨u, b | v⟩
    · by_cases he : a = b
      · refine ⟨Classical.arbitrary I, fun j _ hy ↦ ?_⟩
        obtain ⟨c, hc, _⟩ := hy
        exact hne (Layers.Point.ext (congrArg Layers.Point.tag hc).symm (congrArg Sum.inl he))
      obtain ⟨i, hi⟩ := Function.ne_iff.mp
        (show (a : f.B).val ≠ (b : f.B).val from fun h ↦ he (Subtype.ext h))
      refine ⟨i, fun j hj hy ↦ ?_⟩
      obtain ⟨c, hc, hcb⟩ := hy
      have hbc : b = c := Sum.inl.inj (congrArg Layers.Point.label hc)
      subst c
      exact hi (hcb i hj).symm
    · refine ⟨Classical.arbitrary I, fun j _ hy ↦ ?_⟩
      obtain ⟨c, hc, _⟩ := hy
      cases hc
  exact ⟨Classical.arbitrary I, fun _ _ hy ↦ hne hy.symm⟩

private theorem small_tests (h : aleph 1 ≤ μ) (f : Family μ) :
    ∃ T : Set (Set (X h f)), #T ≤ aleph 1 ∧ ∀ x i, checkAt x i ∈ T := by
  let Code := Σ i : I, range (fun b : f.B ↦ fun j : Iic i ↦ b.val j.val)
  have hk := aleph0_le_aleph (1 : Ordinal.{0})
  have hc : #Code ≤ aleph 1 := by
    rw [mk_sigma]
    exact (sum_le_mk_mul_iSup _).trans ((mul_le_mul' (mk_ord_toType _).le
      (ciSup_le' f.prefixes)).trans_eq (mul_eq_self hk))
  let g (p : List ℕ × (Code ⊕ f.anchors)) : Set (X h f) :=
    match p.2 with
    | .inr s => {⟨p.1, .inr s⟩}
    | .inl z => {y | ∃ b : f.B, y = ⟨p.1, .inl b⟩ ∧ ∀ j, ∀ hj : j ≤ z.1,
        b.val j = z.2.val ⟨j, hj⟩}
  refine ⟨range g, mk_range_le.trans ?_, fun x i ↦ ?_⟩
  · rw [mk_prod, mk_sum, lift_id, lift_id, lift_id, lift_id]
    exact (mul_le_mul' (mk_le_aleph0.trans hk)
      ((add_le_add hc (mk_anchors_le f)).trans_eq (add_eq_self hk))).trans_eq (mul_eq_self hk)
  rcases x with ⟨t, a | s⟩
  · refine ⟨(t, .inl ⟨i, _, mem_range_self (a : f.B)⟩), ?_⟩
    ext y
    simp [g, checkAt]
  exact ⟨(t, .inr s), rfl⟩

private theorem node_basic (t : List ℕ) (b : f.anchors) (n : ℕ) :
    ∃ i ∈ b.val.dom, ∀ c : f.B, Near b.val i c.val →
      (⟨t, .inl c⟩ : X h f) ∈ Layers.Point.basic (⟨t, .inr b⟩ : X h f) n := by
  obtain ⟨i, hi, he⟩ := Layers.Branches.realizes_node (f := input h f) b.property n
  refine ⟨i, hi, fun c hc ↦ ?_⟩
  obtain ⟨m, hm⟩ := he c hc
  apply Layers.Point.captured (m := m)
  change Layers.Branches.test (f := input h f) (.inr b) n ≤
    Layers.Branches.test (f := input h f) (.inl c) m
  intro d hd
  obtain rfl := Finset.mem_singleton.mp hd
  refine ⟨_, Finset.mem_singleton_self _, ?_⟩
  rintro ⟨a, l⟩ ⟨hl, rfl⟩
  obtain ⟨j, hj, hsplit, hlt⟩ := hm.2.2
  exact ⟨hm.1.trans hl, hm.2.1, j, hj, hsplit, hlt.trans_le hl⟩

private theorem stable_limit (x : X h f) (s : ℕ → I) (y : ℕ → X h f) (hs : Monotone s)
    (hy : ∀ᶠ n in atTop, y n ∈ checkAt x (s n) ∧ y n ∉ checkAt x (s (n + 1))) :
    ∃ z : X h f, ∀ u : ℕ → X h f, (∀ᶠ n in atTop, u n ∈ checkAt (y n) (s (n + 1))) →
      Tendsto u atTop (𝓝 z) := by
  classical
  rcases x with ⟨t, a | v⟩
  case inr =>
    obtain ⟨n, h₁, h₂⟩ := hy.exists
    exact (h₂ h₁).elim
  let R := {i : I | ∃ n, i ≤ s n}
  let p : Node I := ⟨R, fun i ↦ if i ∈ R then a.val i else false,
    ⟨s, fun _ ↦ Iff.rfl⟩, fun _ hi ↦ ite_eq_right hi⟩
  have he (i : I) (hi : i ∈ p.dom) : p.bits i = a.val i := ite_eq_left hi
  have hall (i : I) (hi : i ∈ p.dom) : ∀ᶠ n in atTop,
      ∀ w ∈ checkAt (y n) (s (n + 1)), ∃ c : f.B, w = ⟨t, .inl c⟩ ∧ Near p i c.val := by
    obtain ⟨k, hk⟩ := hi
    filter_upwards [hy, eventually_ge_atTop k] with n hn hkn
    obtain ⟨b, hb, ha⟩ := hn.1
    have hd : ∃ j ≤ s (n + 1), b.val j ≠ a.val j := by
      by_contra! ho
      exact hn.2 ⟨b, hb, ho⟩
    obtain ⟨j, hj, hd⟩ := hd
    rw [hb]
    intro w hw
    obtain ⟨c, hc, he'⟩ := hw
    refine ⟨c, hc, fun l hl ↦ ?_, j, ⟨n + 1, hj⟩, ?_⟩
    · have hle := hl.trans (hk.trans (hs hkn))
      exact (he' l (hle.trans (hs (Nat.le_succ _)))).trans
        ((ha l hle).trans (he l (p.mem_of_le ⟨k, hk⟩ hl)).symm)
    · rw [he' j hj, he j ⟨n + 1, hj⟩]
      exact hd
  have hp : p ∈ f.anchors := by
    refine ⟨⟨a, fun i hi ↦ (he i hi).symm⟩, fun i hi ↦ ?_⟩
    obtain ⟨n, hn⟩ := (hall i hi).exists
    obtain ⟨c, _, hc⟩ := hn _ (self_checkAt _ _)
    exact ⟨c, hc⟩
  let b : f.anchors := ⟨p, hp⟩
  refine ⟨⟨t, .inr b⟩, fun u hu ↦ tendsto_nhds.mpr ?_⟩
  intro V ho hv
  obtain ⟨n, hn⟩ := Layers.Point.open_iff.mp ho _ hv
  obtain ⟨i, hi, h'⟩ := node_basic (h := h) t b n
  filter_upwards [hu, hall i hi] with k hk h
  obtain ⟨c, heq, hc⟩ := h _ hk
  change u k ∈ V
  rw [heq]
  exact hn (h' c hc)

/-- Countable powers of the layered branch space still have small Lindelöf degree. -/
theorem power_lindelof (h : aleph 1 ≤ μ) (f : Family μ) :
    lindelofDegree (ℕ → Layers.Point (scheme h f)) ≤ aleph 1 := by
  obtain ⟨T, ht, hp⟩ := small_tests h f
  exact power_lindelof_of_tests (aleph0_le_aleph _) checkAt self_checkAt checkAt_separate
    ht hp stable_limit

assert_standard_axioms power_lindelof

end TopologyByExample.Cardinals.SingularTests
