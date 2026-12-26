/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Capture.Frame.Base.Reach

/-!
# Simultaneous decisions on countably many inputs

A rule is a family of downward closed constraints on finite sets of positive
and negative decisions. If one of the two decisions is always possible, choose
the positive one whenever possible. Finite reachability gives a single test
describing the answers, uniformly in the outer parameter.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing.Capture

open TransitiveModel

namespace Trace

variable {S B A x y : ZFSet.{u}}

variable {a p q : ZFSet.{u}} {R E : ZFSet.{u} → ZFSet.{u} → ZFSet.{u} → Prop}

/-- Consistency of finite positive and negative assignments, with a parameter. -/
structure Rule (S B : ZFSet.{u}) (R : ZFSet.{u} → ZFSet.{u} → ZFSet.{u} → Prop) : Prop where
  /-- Testing finite consistency is allowed. -/
  test : Ternary S B R
  /-- The initial assignment is consistent. -/
  start : ∀ a ∈ S, R a ∅ ∅
  /-- Decisions on a given argument cannot conflict. -/
  separate : ∀ ⦃a p q⦄, a ∈ S → Small S p → Small S q → R a p q → ∀ x ∈ p, x ∉ q
  /-- Fewer requirements are still consistent. -/
  weaken : ∀ ⦃a p q s t⦄, a ∈ S → Small S p → Small S q → R a p q → s ⊆ p → t ⊆ q → R a s t
  /-- At least one answer to the next question is consistent. -/
  extend : ∀ ⦃a p q⦄, a ∈ S → Small S p → Small S q → R a p q → ∀ x ∈ S,
    R a (insert x p) q ∨ R a p (insert x q)

/-- The answers on the indicated inputs respect all finite constraints. -/
def Solves (S : ZFSet.{u}) (R : ZFSet.{u} → ZFSet.{u} → ZFSet.{u} → Prop)
    (I v : ZFSet.{u} → ZFSet.{u} → Prop) : Prop :=
  ∀ a ∈ S, ∀ p q, Small S p → Small S q → (∀ x ∈ p, I a x ∧ v a x) →
    (∀ x ∈ q, I a x ∧ ¬ v a x) → R a p q

/-- A list of arguments depending on the outer parameter. Repetitions are allowed. -/
structure Listing (S B : ZFSet.{u}) (E : ZFSet.{u} → ZFSet.{u} → ZFSet.{u} → Prop) : Prop where
  /-- The list is described by one test. -/
  test : Ternary S B E
  /-- Each index supplies exactly one argument. -/
  unique : ∀ a ∈ S, ∀ i ∈ ZFSet.omega, ∃! u, u ∈ S ∧ E a i u

namespace Rule

/-- One greedy step, with the old and new states packed as an ordered pair. -/
private def Step (S : ZFSet.{u}) (R E : ZFSet.{u} → ZFSet.{u} → ZFSet.{u} → Prop)
    (a i z : ZFSet.{u}) : Prop :=
  ∃ p ∈ S, ∃ q ∈ S, ∃ p' ∈ S, ∃ q' ∈ S, ∃ u ∈ S, E a i u ∧
    z = ZFSet.pair (ZFSet.pair p q) (ZFSet.pair p' q') ∧
    ((insert u p = p' ∧ q' = q ∧ R a p' q) ∨
      (p' = p ∧ insert u q = q' ∧ ¬ ∃ b ∈ S, insert u p = b ∧ R a b q))

private theorem step_ternary (h : Algebra S B) (hR : Rule S B R) (hE : Listing S B E) :
    Ternary S B (Step S R E) := by
  have hi := insert_ternary h
  have hr := hR.test
  have he := hE.test
  unfold Step
  trace_def h [hi, hr, he]

private theorem step_iff (h : Domain S) (ha : a ∈ S) (hE : Listing S B E)
    {i u t : ZFSet.{u}} (hi : i ∈ ZFSet.omega) (hu : u ∈ S) (he : E a i u)
    (hp : Small S p) (hq : Small S q) :
    Step S R E a i (ZFSet.pair (ZFSet.pair p q) t) ↔
      (R a (insert u p) q ∧ t = ZFSet.pair (insert u p) q) ∨
      (¬ R a (insert u p) q ∧ t = ZFSet.pair p (insert u q)) := by
  obtain ⟨w, hw, hun⟩ := hE.unique a ha i hi
  constructor
  · rintro ⟨x, _, y, _, p', _, q', _, v, hv, hv', hh, hst⟩
    obtain ⟨hxy, rfl⟩ := ZFSet.pair_inj.mp hh
    obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hxy
    obtain rfl := (hun v ⟨hv, hv'⟩).trans (hun u ⟨hu, he⟩).symm
    rcases hst with ⟨rfl, rfl, hr⟩ | ⟨rfl, rfl, hr⟩
    · exact .inl ⟨hr, rfl⟩
    · exact .inr ⟨fun hr' ↦ hr ⟨_, (hp.insert hv).mem h, rfl, hr'⟩, rfl⟩
  · rintro (⟨hr, rfl⟩ | ⟨hr, rfl⟩)
    · exact ⟨p, hp.mem h, q, hq.mem h, _, (hp.insert hu).mem h, q, hq.mem h, u, hu, he, rfl,
        .inl ⟨rfl, rfl, hr⟩⟩
    · exact ⟨p, hp.mem h, q, hq.mem h, p, hp.mem h, _, (hq.insert hu).mem h, u, hu, he, rfl,
        .inr ⟨rfl, rfl, fun ⟨_, _, eq, hq'⟩ ↦ hr (eq.symm ▸ hq')⟩⟩

/-- The finite states of a run. -/
private def states (R : ZFSet.{u} → ZFSet.{u} → ZFSet.{u} → Prop)
    (a : ZFSet.{u}) (g : ℕ → ZFSet.{u}) : ℕ → ZFSet.{u} × ZFSet.{u}
  | 0 => (∅, ∅)
  | i + 1 => by
    classical
    let s := states R a g i
    exact if R a (insert (g i) s.1) s.2 then (insert (g i) s.1, s.2)
      else (s.1, insert (g i) s.2)

private theorem states_ok (hR : Rule S B R) (ha : a ∈ S)
    {g : ℕ → ZFSet.{u}} (hg : ∀ i, g i ∈ S) (i : ℕ) :
    Small S (states R a g i).1 ∧ Small S (states R a g i).2 ∧
      R a (states R a g i).1 (states R a g i).2 := by
  induction i with
  | zero => exact ⟨.empty, .empty, hR.start _ ha⟩
  | succ i ih =>
    obtain ⟨hp, hq, hr⟩ := ih
    rw [states]
    dsimp only
    split
    · exact ⟨hp.insert (hg _), hq, by assumption⟩
    · exact ⟨hp, hq.insert (hg _), (hR.extend ha hp hq hr _ (hg i)).resolve_left ‹_›⟩

private theorem states_add (R : ZFSet.{u} → ZFSet.{u} → ZFSet.{u} → Prop)
    (a : ZFSet.{u}) (g : ℕ → ZFSet.{u}) (i : ℕ) :
    (states R a g i).1 ⊆ (states R a g (i + 1)).1 ∧
    (states R a g i).2 ⊆ (states R a g (i + 1)).2 ∧
    (g i ∈ (states R a g (i + 1)).1 ∨ g i ∈ (states R a g (i + 1)).2) := by
  rw [states]
  dsimp only
  split
  · exact ⟨fun _ h ↦ ZFSet.mem_insert_of_mem _ h, fun _ h ↦ h, .inl (ZFSet.mem_insert _ _)⟩
  · exact ⟨fun _ h ↦ h, fun _ h ↦ ZFSet.mem_insert_of_mem _ h, .inr (ZFSet.mem_insert _ _)⟩

private theorem states_mono (R : ZFSet.{u} → ZFSet.{u} → ZFSet.{u} → Prop)
    (a : ZFSet.{u}) (g : ℕ → ZFSet.{u}) {i j : ℕ} (h : i ≤ j) :
    (states R a g i).1 ⊆ (states R a g j).1 ∧ (states R a g i).2 ⊆ (states R a g j).2 := by
  induction j, h using Nat.le_induction with
  | base => exact ⟨fun _ h ↦ h, fun _ h ↦ h⟩
  | succ j _ ih =>
    obtain ⟨h₁, h₂, -⟩ := states_add R a g j
    exact ⟨fun _ h ↦ h₁ (ih.1 h), fun _ h ↦ h₂ (ih.2 h)⟩

private theorem states_reached (h : Domain S) (hR : Rule S B R) (hE : Listing S B E) (ha : a ∈ S)
    {g : ℕ → ZFSet.{u}} (hg : ∀ i, g i ∈ S) (he : ∀ i, E a (zfNat i) (g i)) (i : ℕ)
    {z : ZFSet.{u}} (hz : z ∈ S) :
    Reached S (ZFSet.pair ∅ ∅) (Step S R E) a (zfNat i) z ↔
      z = ZFSet.pair (states R a g i).1 (states R a g i).2 := by
  let f (i : ℕ) := ZFSet.pair (states R a g i).1 (states R a g i).2
  have hs := states_ok hR ha hg
  have hf (i) : f i ∈ S := h.pair ((hs i).1.mem h) ((hs i).2.1.mem h)
  refine reached_iff h hf rfl ?_ ?_ hz i
  · intro j
    rw [step_iff h ha hE (zfNat_mem_omega _) (hg j) (he j) (hs j).1 (hs j).2.1]
    unfold f
    rw [states]
    dsimp only
    split
    · exact .inl ⟨by assumption, rfl⟩
    · exact .inr ⟨by assumption, rfl⟩
  · intro j y _ hy
    rw [step_iff h ha hE (zfNat_mem_omega _) (hg j) (he j) (hs j).1 (hs j).2.1] at hy
    unfold f
    rw [states]
    dsimp only
    split
    · exact (hy.resolve_right (fun h ↦ h.1 ‹_›)).2
    · exact (hy.resolve_left (fun h ↦ ‹¬ _› h.1)).2

private theorem all_at_stage {p : ZFSet.{u}} (hp : Small S p) {f : ℕ → ZFSet.{u}}
    (h : ∀ x ∈ p, ∃ i, x ∈ f i) (hm : ∀ i j, i ≤ j → f i ⊆ f j) :
    ∃ i, p ⊆ f i := by
  classical
  choose! n hn using h
  exact ⟨hp.1.toFinset.sup n, fun x hx ↦ hm (n x) _
    (Finset.le_sup (f := n) (hp.1.mem_toFinset.mpr hx)) (hn x hx)⟩

/-- Decide a countable family of questions, simultaneously for every parameter. -/
theorem choose_list (h : Algebra S B) (hw : ZFSet.omega ∈ B) (hR : Rule S B R)
    (hE : Listing S B E) :
    ∃ v, Binary S B v ∧ Solves S R (fun a x ↦ ∃ i ∈ ZFSet.omega, E a i x) v := by
  let r := ZFSet.pair (∅ : ZFSet.{u}) ∅
  let v (a x : ZFSet.{u}) :=
    ∃ i ∈ ZFSet.omega, ∃ z ∈ S, Reached S r (Step S R E) a i z ∧ x ∈ (unpack z).1
  have hd : Binary S B v := by
    have hh := reached_ternary h hw (h.pair h.empty h.empty) (step_ternary h hR hE)
    unfold v r
    trace_def h [hh]
  refine ⟨v, hd, fun a ha p q hp hq hpos hneg ↦ ?_⟩
  choose g hg huniq using fun i ↦ hE.unique a ha _ (zfNat_mem_omega i)
  have hgS (i) := (hg i).1
  have hs := states_ok hR ha hgS
  have hev (x) : v a x ↔ ∃ i, x ∈ (states R a g i).1 := by
    constructor
    · rintro ⟨k, hk, z, hz, hr, hx⟩
      obtain ⟨i, rfl⟩ := mem_omega_iff.mp hk
      rw [(states_reached h.toDomain hR hE ha hgS (fun i ↦ (hg i).2) i hz).mp hr,
        unpack_pair] at hx
      exact ⟨i, hx⟩
    · rintro ⟨i, hx⟩
      have hz := h.pair ((hs i).1.mem h.toDomain) ((hs i).2.1.mem h.toDomain)
      exact ⟨_, zfNat_mem_omega i, _, hz,
        (states_reached h.toDomain hR hE ha hgS (fun i ↦ (hg i).2) i hz).mpr rfl,
        by rwa [unpack_pair]⟩
  obtain ⟨i, hi⟩ := all_at_stage (f := fun n ↦ (states R a g n).1) hp
    (fun x hx ↦ (hev x).mp (hpos x hx).2) (fun _ _ hij ↦ (states_mono _ _ _ hij).1)
  have hn (x) (hx : x ∈ q) : ∃ j, x ∈ (states R a g j).2 := by
    obtain ⟨⟨k, hk, he⟩, hno⟩ := hneg x hx
    obtain ⟨j, rfl⟩ := mem_omega_iff.mp hk
    obtain rfl := huniq j x ⟨hq.2 hx, he⟩
    exact ⟨j + 1, (states_add R a g j).2.2.resolve_left
      (fun h' ↦ hno ((hev _).mpr ⟨_, h'⟩))⟩
  obtain ⟨j, hj⟩ := all_at_stage (f := fun n ↦ (states R a g n).2) hq hn
    (fun _ _ hij ↦ (states_mono _ _ _ hij).2)
  obtain ⟨h₁, h₂, h₃⟩ := hs (max i j)
  exact hR.weaken ha h₁ h₂ h₃
    (fun _ hx ↦ (states_mono _ _ _ (le_max_left i j)).1 (hi hx))
    (fun _ hx ↦ (states_mono _ _ _ (le_max_right i j)).2 (hj hx))

end Rule

end Trace

end TopologyByExample.Forcing.Capture
