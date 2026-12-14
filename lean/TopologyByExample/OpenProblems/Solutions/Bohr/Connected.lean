/-
Copyright (c) 2026 Evgenii Pavlov. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Evgenii Pavlov
-/
module

public import TopologyByExample.OpenProblems.Solutions.Bohr.Layers
import Mathlib.Data.Set.Card
import Mathlib.Algebra.BigOperators.Group.Finset.Basic

/-!
# Counting connected sets by the supports of walks

For the union bound in Section 6.3 of *A Bohr recurrent set of integers
with a finitely colorable distance graph*, Hexagon 2612.01885v1 (Ryan
Alweiss, submitting contributor). Grow a connected set one vertex at a
time. Each new vertex can be visited by inserting an out-and-back detour
at an existing vertex of a walk. Thus twice the number of vertices bounds
the necessary walk length, and we can count walks by successive choices.

This proof was written by Codex (OpenAI GPT-6) under the direction of Evgenii Pavlov.
-/

namespace TopologyByExample.OpenProblems.Solutions.Bohr
noncomputable section

open Finset

variable {X : Type} {R r : X → X → Prop} {x y u : X} {s : Finset X} {m D T : ℕ}

private theorem crossing (hs : ∀ x y, R x y → R y x) (P : X → Prop)
    (hr : ∀ x y, r x y → P x ∧ P y ∧ R x y)
    (hu : u ∈ s) (h : Reach r m u y) (hy : y ∉ s) :
    ∃ a ∈ s, ∃ b ∉ s, R a b ∧ P a ∧ P b := by
  induction m generalizing y with
  | zero => exact (hy ((show u = y from h) ▸ hu)).elim
  | succ m ih =>
    obtain ⟨z,hz,he⟩ := h
    by_cases a : z ∈ s
    · rcases he with rfl | e | e
      · contradiction
      · obtain ⟨ha,hb,hab⟩ := hr _ _ e
        exact ⟨z,a,y,hy,hab,ha,hb⟩
      · obtain ⟨hb,ha,hba⟩ := hr _ _ e
        exact ⟨z,a,y,hy,hs _ _ hba,ha,hb⟩
    exact ih hz a

private theorem outside (h : T < Nat.card {v // ∃ t, Reach r t u v})
    (hs : s.card ≤ T) : ∃ y ∉ s, ∃ m, Reach r m u y := by
  by_contra! he
  have sub : {v | ∃ t, Reach r t u v} ⊆ (s : Set X) := by
    rintro y ⟨m,hm⟩
    by_contra hy
    exact he y hy m hm
  exact h.not_ge ((Set.ncard_le_ncard sub (Finset.finite_toSet _)).trans (by simpa))

section Walk

variable [Fintype X] [DecidableEq X] [DecidableRel R]

private def walks (R : X → X → Prop) [DecidableRel R] : ℕ → X → Finset (Finset X)
  | 0, x => {({x} : Finset X)}
  | m + 1, x => (univ.filter fun y ↦ x = y ∨ R x y).biUnion
    fun y ↦ (walks R m y).image (insert x)

private theorem walk_count (hd : ∀ x, Nat.card {y // x = y ∨ R x y} ≤ D) (x : X) :
    (walks R m x).card ≤ D ^ m := by
  induction m generalizing x with
  | zero => simp [walks]
  | succ m ih =>
    rw [walks]
    refine card_biUnion_le.trans ((sum_le_sum (g := fun _ ↦ D ^ m)
      (fun y _ ↦ card_image_le.trans (ih y))).trans ?_)
    have h : (univ.filter fun y ↦ x = y ∨ R x y).card ≤ D := by
      simpa only [Nat.card_eq_fintype_card, Fintype.card_subtype] using hd x
    rw [sum_const, smul_eq_mul, pow_succ']
    exact Nat.mul_le_mul_right _ h

private theorem visited (hw : s ∈ walks R m x) (hy : y ∈ s) : Reach R m x y := by
  induction m generalizing s x with
  | zero =>
    rw [walks, mem_singleton] at hw
    subst s
    exact (mem_singleton.mp hy).symm
  | succ m ih =>
    rw [walks] at hw
    obtain ⟨z,hz,ht⟩ := mem_biUnion.mp hw
    obtain ⟨t,hwit,rfl⟩ := mem_image.mp ht
    rcases mem_insert.mp hy with rfl | h
    · exact reach_self _ _ _
    have h1 : Reach R 1 x z := ⟨x,rfl,((mem_filter.mp hz).2.imp_right Or.inl)⟩
    exact (h1.trans (ih hwit h)).mono (by omega)

private theorem detour (hs : ∀ x y, R x y → R y x)
    (hw : s ∈ walks R m x) {a b : X} (ha : a ∈ s) (he : R a b) :
    insert b s ∈ walks R (m + 2) x := by
  induction m generalizing x s with
  | zero =>
    rw [walks, mem_singleton] at hw
    subst s
    obtain rfl := mem_singleton.mp ha
    rw [walks, show insert b ({a} : Finset X) = insert a (insert b {a}) by ext; simp]
    apply mem_biUnion.mpr
    refine ⟨b, mem_filter.mpr ⟨mem_univ _,Or.inr he⟩, mem_image.mpr ⟨insert b {a},?_,rfl⟩⟩
    rw [walks]
    exact mem_biUnion.mpr ⟨a,mem_filter.mpr ⟨mem_univ _,Or.inr (hs _ _ he)⟩,
      mem_image.mpr ⟨{a},by simp [walks],rfl⟩⟩
  | succ m ih =>
    have hx : x ∈ s := by
      rw [walks] at hw
      obtain ⟨_,_,ht⟩ := mem_biUnion.mp hw
      obtain ⟨_,_,rfl⟩ := mem_image.mp ht
      exact mem_insert_self _ _
    rcases eq_or_ne a x with rfl | hne
    · rw [walks, show insert b s = insert a (insert b s) by simp [hx]]
      refine mem_biUnion.mpr ⟨b,mem_filter.mpr ⟨mem_univ _,Or.inr he⟩,
        mem_image.mpr ⟨insert b s,?_,rfl⟩⟩
      rw [walks]
      exact mem_biUnion.mpr ⟨a,mem_filter.mpr ⟨mem_univ _,Or.inr (hs _ _ he)⟩,
        mem_image.mpr ⟨s,hw,rfl⟩⟩
    rw [walks] at hw
    obtain ⟨z,hz,ht⟩ := mem_biUnion.mp hw
    obtain ⟨t,hwit,rfl⟩ := mem_image.mp ht
    rw [walks]
    exact mem_biUnion.mpr ⟨z,hz,mem_image.mpr
      ⟨insert b t,ih hwit ((mem_insert.mp ha).resolve_left hne),insert_comm _ _ _⟩⟩
end Walk


/-- A fixed list of possible connected obstructions works for every subset P. -/
public theorem connected_sets {X : Type} [Fintype X] (R : X → X → Prop) {D T : ℕ}
    (hs : ∀ x y, R x y → R y x) (hd : ∀ x, Nat.card {y // x = y ∨ R x y} ≤ D)
    (ht : 0 < T) :
    ∃ U : Finset (Finset X), U.card ≤ Fintype.card X * D ^ (2 * T) ∧
      (∀ s ∈ U, s.card = T ∧ ∀ x ∈ s, ∀ y ∈ s, ∃ r, Reach R r x y) ∧
      ∀ (P : X → Prop) (r : X → X → Prop), (∀ x y, r x y → P x ∧ P y ∧ R x y) →
        (∀ s ∈ U, ¬ ∀ x ∈ s, P x) → ∀ u, Nat.card {v // ∃ t, Reach r t u v} ≤ T := by
  classical
  let U := (univ.biUnion (walks R (2 * T))).filter (fun s ↦ s.card = T)
  refine ⟨U, ?_, ?_, ?_⟩
  · refine (card_filter_le ..).trans (card_biUnion_le.trans ?_)
    refine (sum_le_sum (g := fun _ ↦ D ^ (2 * T)) (fun x _ ↦ walk_count hd x)).trans ?_
    simp
  · intro s h
    obtain ⟨hw,he⟩ := mem_filter.mp h
    obtain ⟨x,_,hx⟩ := mem_biUnion.mp hw
    exact ⟨he,fun _ ha _ hb ↦ ⟨_, (visited hx ha).symm.trans (visited hx hb)⟩⟩
  intro P r hr hU u
  by_contra! h
  have one : ({u} : Finset X).card ≤ T := by simpa
  obtain ⟨y,hy,m,hm⟩ := outside h one
  obtain ⟨a,ha,_,_,_,hp,_⟩ := crossing hs P hr (mem_singleton_self u) hm hy
  obtain rfl := mem_singleton.mp ha
  have grow (k : ℕ) (hk : k ≤ T) (hk' : 0 < k) :
      ∃ s ∈ walks R (2 * k) a, s.card = k ∧ a ∈ s ∧ ∀ x ∈ s, P x := by
    induction k, hk' using Nat.le_induction with
    | base =>
      refine ⟨{a},?_,by simp,by simp,by simpa⟩
      change {a} ∈ walks R (1 + 1) a
      have loop (j : ℕ) : ({a} : Finset X) ∈ walks R j a := by
        induction j with
        | zero => simp [walks]
        | succ j ih =>
          rw [walks]
          exact mem_biUnion.mpr ⟨a,mem_filter.mpr ⟨mem_univ _,Or.inl rfl⟩,
            mem_image.mpr ⟨_,ih,by simp⟩⟩
      exact loop _
    | succ j _ ih =>
      obtain ⟨s,hw,hc,ha,hh⟩ := ih (by omega)
      obtain ⟨z,hz,m,hm⟩ := outside h (show s.card ≤ T by omega)
      obtain ⟨x,hx,b,hb,he,_,hpb⟩ := crossing hs P hr ha hm hz
      refine ⟨insert b s,?_,by rw [card_insert_of_notMem hb,hc],mem_insert_of_mem ha,?_⟩
      · rw [Nat.mul_succ]
        exact detour hs hw hx he
      · intro v hv
        rcases mem_insert.mp hv with rfl | hv
        · exact hpb
        exact hh v hv
  obtain ⟨s,hw,hc,_,hh⟩ := grow T le_rfl ht
  exact hU s (mem_filter.mpr ⟨mem_biUnion.mpr ⟨a,mem_univ _,hw⟩,hc⟩) hh

end
end TopologyByExample.OpenProblems.Solutions.Bohr
