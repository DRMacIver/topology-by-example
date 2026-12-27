/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.CanjarMotions
import all TopologyByExample.Theorems.ReznichenkoUltrafilter

/-!
# Uniform limits of controlled permutations

Successive permutations agree on increasing prefixes. In each row, the
positions already moved upon activation form a finite set of additional
exceptions. This gives a limit in the power for both directions.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

@[expose] public section

open Set Function Filter Topology TopologicalSpace

namespace TopologyByExample.Canjar

variable {p : Ultrafilter ℕ} {J : Type} [Countable J] {A L : Set ℕ}
  {u : ℕ → Motion p J A}

namespace Motion

private theorem point_limit (hp : p.toFilter ≤ cofinite) (ha : A ∈ p) (hl : L ∈ p)
    (hu : ∀ n, Update n L (u n) (u (n + 1))) (x : Power p J) :
    ∃ y, ∀ n, Near n ((u n).bij x) y := by
  let W (j : J) := {k ∈ A | ¬ Fixed (u (row j)).bij j k}
  let S (j : J) := L \ W j
  have hs (j) : S j ∈ p := inter_mem (f := p.toFilter) hl
    (hp ((u (row j)).control j).compl_mem_cofinite)
  have fixed (j : J) (k : ℕ) (hk : k ∈ S j) (ha : k ∈ A) (n) (hn : row j ≤ n) :
      Fixed (u n).bij j k := by
    induction n, hn using Nat.le_induction with
    | base => exact not_not.mp fun he ↦ hk.2 ⟨ha, he⟩
    | succ n hn ih => exact (hu n).2 j hn k hk.1 ih
  refine converge_rows (u := fun n ↦ (u n).bij x) (S := fun j ↦ S j ∩ A)
    (fun j ↦ inter_mem (f := p.toFilter) (hs j) ha) fun n ↦
      ⟨(hu n).1 x, fun j hj k hk ↦ ?_⟩
  have h := fixed j k hk.1 hk.2
  exact (h n hj x).trans (h _ (hj.trans n.le_succ) x).symm

private theorem inverse_limit {f g : Power p J → Power p J}
    (hf : ∀ x n, Near n ((u n).bij x) (f x))
    (hg : ∀ x n, Near n ((u n).bij.symm x) (g x)) : LeftInverse g f := by
  intro x
  apply eq_of_near
  intro n
  have h : Near n ((u n).bij.symm (f x)) x :=
    ((u n).respects n _ _).mp (by simpa using (hf x n).symm)
  exact (hg _ n).symm.trans h

private theorem continuous_limit {f : Power p J → Power p J}
    (hf : ∀ x n, Near n ((u n).bij x) (f x)) : Continuous f :=
  continuous_of_near fun n x y h ↦
    (hf x n).symm.trans ((((u n).respects n x y).mpr h).trans (hf y n))

/-- A limiting autohomeomorphism, with uniform agreement on every initial rectangle. -/
theorem limit (hp : p.toFilter ≤ cofinite) (ha : A ∈ p) (hl : L ∈ p)
    (hu : ∀ n, Update n L (u n) (u (n + 1))) :
    ∃ e : Power p J ≃ₜ Power p J, ∀ x n, Near n ((u n).bij x) (e x) := by
  let v n := (u n).rev
  have hv (n) : Update n L (v n) (v (n + 1)) := (hu n).rev
  choose f hf using point_limit hp ha hl hu
  choose g hg using point_limit hp ha hl hv
  exact ⟨⟨⟨f, g, inverse_limit (u := u) hf hg, inverse_limit (u := v) hg hf⟩,
    continuous_limit (u := u) hf, continuous_limit (u := v) hg⟩, hf⟩

end Motion

end TopologyByExample.Canjar
