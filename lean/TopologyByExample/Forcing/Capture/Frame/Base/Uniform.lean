/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Capture.Frame.Base.MoreVariables
public import TopologyByExample.Forcing.Capture.Frame.Base.SwapTests

/-!
# A uniform choice on all arguments of bounded arity

If the choices violate a finite constraint, take the last free vertex of
the entire constraint. Every affected question uses it as its last vertex.
Replace it by a constant while keeping the answers and preserving the
violation. Repetition reduces to the countable family on which the answers
were chosen initially.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing.Capture

open TransitiveModel

namespace Trace

variable {S B A x y : ZFSet.{u}}
variable {V : Set ZFSet.{u}} {X D C a b t z w p q d v : ZFSet.{u}}
variable {R : ZFSet.{u} → ZFSet.{u} → ZFSet.{u} → Prop}

namespace Frame

variable (F : Frame V S X B)
variable {v₀ : ZFSet.{u} → ZFSet.{u} → Prop} {k : ℕ}

/-- A finite set of answers at level `k` violating a constraint. -/
private structure Conflict (D : ZFSet.{u}) (R : ZFSet.{u} → ZFSet.{u} → ZFSet.{u} → Prop)
    (k : ℕ) (v₀ : ZFSet.{u} → ZFSet.{u} → Prop) (a p q : ZFSet.{u}) : Prop where
  param : a ∈ S
  pos : Small S p
  neg : Small S q
  yes : ∀ u ∈ p, F.Level D k a u ∧ v₀ a u
  no : ∀ u ∈ q, F.Level D k a u ∧ ¬ v₀ a u
  bad : ¬ R a p q

private theorem level_of_mem (ht : Small S t) (hx : x ∈ t) (hl : F.Level D k a t) :
    F.Level D k a x := by
  refine le_trans (Set.ncard_le_ncard ?_ (F.vars_finite (ht.mem F.alg.toDomain))) hl
  exact fun y hy ↦ ⟨(F.members ht y).mpr ⟨x, hx, hy.1⟩, hy.2⟩

private theorem conflict_reduce (hD : Constants V X B D) (hv : F.Ready D R k v₀)
    (hc : F.Conflict D R k v₀ a p q) {m : ℕ} (hm : F.Level D (m + 1) a (p ∪ q))
    (hy : F.Last D a (p ∪ q) y) :
    ∃ p' q', F.Conflict D R k v₀ a p' q' ∧ F.Level D m a (p' ∪ q') := by
  have hp := hc.pos.mem F.alg.toDomain
  have hq := hc.neg.mem F.alg.toDomain
  have hb : Bad S R a {ZFSet.pair p q} :=
    fun _ h ↦ ⟨p, hp, q, hq, ZFSet.mem_singleton.mp h, hc.bad⟩
  have hz := hc.pos.union hc.neg
  have hz' := hz.mem F.alg.toDomain
  obtain ⟨d, hd, hdz, hh, hsub⟩ := hv.keep _ hc.param _ hy.1.2 _
    (Small.empty.insert (F.alg.pair hp hq)) hb _ hz
  have hyX := hy.1.2.1
  have hdX := hD.sub hd
  have hs (u) (hu : u ∈ p ∪ q) (hl : F.Level D k a u) :
      F.Level D k a (F.swap y d u) ∧ (v₀ a u ↔ v₀ a (F.swap y d u)) := by
    have hud : d ∉ F.supp u := fun hd ↦ hdz ((F.members hz d).mpr ⟨u, hu, hd⟩)
    by_cases h : y ∈ F.supp u
    · refine ⟨F.level_swap hD ⟨h, hy.1.2⟩ hd (hz.2 hu) hud (le_trans hl k.le_succ),
        hsub u hu ⟨⟨h, hy.1.2⟩, fun x hx ↦ ?_⟩ hl⟩
      exact hy.2 x ⟨(F.members hz x).mpr ⟨u, hu, hx.1⟩, hx.2⟩
    rw [F.fixed hyX hdX (hz.2 hu) h hud]
    exact ⟨hl, Iff.rfl⟩
  have hunion : F.swap y d (p ∪ q) = F.swap y d p ∪ F.swap y d q := by
    have he : {x | x ∈ p ∪ q} = {x | x ∈ p} ∪ {x | x ∈ q} :=
      Set.ext fun _ ↦ ZFSet.mem_union
    have h := F.image hyX hdX hz
    rw [he, Set.image_union, ← F.image hyX hdX hc.pos, ← F.image hyX hdX hc.neg] at h
    exact ZFSet.ext fun x ↦ (Set.ext_iff.mp h x).trans ZFSet.mem_union.symm
  refine ⟨_, _, ⟨hc.param, F.swapped_small hyX hdX hc.pos, F.swapped_small hyX hdX hc.neg,
    ?_, ?_, hh p hp q hq (ZFSet.mem_singleton.mpr rfl)⟩, ?_⟩
  · intro u hu
    obtain ⟨x, hx, rfl⟩ := (Set.ext_iff.mp (F.image hyX hdX hc.pos) _).mp hu
    obtain ⟨hl, he⟩ := hc.yes x hx
    obtain ⟨hl', he'⟩ := hs x (ZFSet.mem_union.mpr (.inl hx)) hl
    exact ⟨hl', he'.mp he⟩
  · intro u hu
    obtain ⟨x, hx, rfl⟩ := (Set.ext_iff.mp (F.image hyX hdX hc.neg) _).mp hu
    obtain ⟨hl, he⟩ := hc.no x hx
    obtain ⟨hl', he'⟩ := hs x (ZFSet.mem_union.mpr (.inr hx)) hl
    exact ⟨hl', fun h ↦ he (he'.mpr h)⟩
  · rw [← hunion]
    exact F.level_swap hD hy.1 hd hz' hdz hm

private theorem no_conflict (hD : Constants V X B D) (hv : F.Ready D R k v₀) (m : ℕ)
    (hc : F.Conflict D R k v₀ a p q) (hm : F.Level D m a (p ∪ q)) : False := by
  have h0 {p q} (hc : F.Conflict D R k v₀ a p q) (h : F.Level D 0 a (p ∪ q)) : False := by
    have hz := hc.pos.union hc.neg
    exact hc.bad (hv.base a hc.param p q hc.pos hc.neg
      (fun u hu ↦ ⟨F.level_of_mem hz (ZFSet.mem_union.mpr (.inl hu)) h, (hc.yes u hu).2⟩)
      (fun u hu ↦ ⟨F.level_of_mem hz (ZFSet.mem_union.mpr (.inr hu)) h, (hc.no u hu).2⟩))
  induction m generalizing p q with
  | zero => exact h0 hc hm
  | succ m ih =>
    by_cases hne : (F.vars D a (p ∪ q)).Nonempty
    · obtain ⟨y, hy⟩ := F.exists_last ((hc.pos.union hc.neg).mem F.alg.toDomain) hne
      obtain ⟨p', q', hc', hm'⟩ := F.conflict_reduce hD hv hc hm hy
      exact ih hc' hm'
    exact h0 hc (by simp [Level, Set.not_nonempty_iff_eq_empty.mp hne])

/-- Keeping the substitution requirements implies consistency at the given level. -/
theorem ready_solves (hD : Constants V X B D) (hv : F.Ready D R k v₀) :
    Solves S R (F.Level D k) v₀ := by
  intro a ha p q hp hq h₁ h₂
  by_contra h
  exact F.no_conflict hD hv _ ⟨ha, hp, hq, h₁, h₂, h⟩ (le_refl _)

/-- **Uniform choice for all questions of bounded arity.** Any fixed countable set of
vertices and the vertices in the outer parameter may occur in addition to the bound. -/
theorem choose_bounded (m : ℕ) (hC : Constants V X B C) (hR : Rule S B R) :
    ∃ v₀, Binary S B v₀ ∧ Solves S R (F.Level C m) v₀ := by
  induction m using Nat.strong_induction_on generalizing R C with
  | ind m ih =>
    obtain ⟨D, hD, hCD, hp⟩ := F.prepare hC hR
    have hstep (k : ℕ) (hk : k ≤ m) : ∃ v₀, F.Ready D R k v₀ := by
      induction k with
      | zero => exact F.start_ready hD hR hp
      | succ k ihk =>
        obtain ⟨v₀, hv⟩ := ihk (k.le_succ.trans hk)
        have hr := F.aux_rule hv (F.aux_ternary hD hR hv.test)
        obtain ⟨v₁, hw, hs⟩ := ih k hk hD hr
        exact ⟨_, F.lift_ready hD hv hw hs⟩
    obtain ⟨v₀, hv⟩ := hstep m le_rfl
    refine ⟨v₀, hv.test, fun a ha p q hp hq h₁ h₂ ↦ ?_⟩
    exact F.ready_solves hD hv a ha p q hp hq
      (fun x hx ↦ ⟨F.level_mono hCD (hp.2 hx) (h₁ x hx).1, (h₁ x hx).2⟩)
      (fun x hx ↦ ⟨F.level_mono hCD (hq.2 hx) (h₂ x hx).1, (h₂ x hx).2⟩)

end Frame

end Trace

end TopologyByExample.Forcing.Capture
