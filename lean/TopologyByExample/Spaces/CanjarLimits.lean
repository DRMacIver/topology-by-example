/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.CanjarNear
import all TopologyByExample.Theorems.ReznichenkoUltrafilter

/-!
# Keeping limits in an ultrafilter power

Prefix agreement ensures that each bit stabilizes. Agreement along
a common member of the ultrafilter then keeps the limit in the space.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

@[expose] public section

open Set Function Filter Topology TopologicalSpace

namespace TopologyByExample.Canjar

variable {p : Ultrafilter ℕ} {J : Type} [Countable J]

/-- In the first active rows the two points agree throughout a given set of columns. -/
def Keep (n : ℕ) (L : Set ℕ) (x y : Power p J) : Prop :=
  ∀ j, row j ≤ n → ∀ k ∈ L, (x j).val k = (y j).val k

variable {x y z : Power p J} {n : ℕ} {L M : Set ℕ}

theorem Keep.refl (n : ℕ) (L : Set ℕ) (x : Power p J) : Keep n L x x := fun _ _ _ _ ↦ rfl

theorem Keep.symm (h : Keep n L x y) : Keep n L y x :=
  fun j hj k hk ↦ (h j hj k hk).symm

theorem Keep.trans (h : Keep n L x y) (h' : Keep n L y z) : Keep n L x z :=
  fun j hj k hk ↦ (h j hj k hk).trans (h' j hj k hk)

theorem Keep.mono (h : Keep n L x y) (hs : M ⊆ L) : Keep n M x y :=
  fun j hj k hk ↦ h j hj k (hs hk)

/-- Equality propagates through any finite number of steps. -/
theorem propagate {α : Type} {f : ℕ → α} {a b : ℕ} (h : ∀ i ≥ a, f i = f (i + 1))
    (hab : a ≤ b) : f a = f b := by
  induction b, hab using Nat.le_induction with
  | base => rfl
  | succ k hk ih => exact ih.trans (h k hk)

/-- A sequence with successive prefix agreement converges inside the power
if a large set of columns stays fixed in each row from activation on. -/
theorem converge_rows {u : ℕ → Power p J} {S : J → Set ℕ} (hL : ∀ j, S j ∈ p)
    (h : ∀ n, Near n (u n) (u (n + 1)) ∧ ∀ j, row j ≤ n → ∀ k ∈ S j,
      (u n j).val k = (u (n + 1) j).val k) :
    ∃ x : Power p J, ∀ n, Near n (u n) x := by
  let y (j : J) (k : ℕ) := (u (max (row j) k) j).val k
  have hm (j) : ones (y j) ∈ p.toFilter := by
    have ha : ones (u (row j) j).val ∈ p.toFilter := (u (row j) j).property
    apply mem_of_superset (inter_mem (f := p.toFilter) ha (hL j))
    rintro k ⟨hk, hk'⟩
    have he := propagate (f := fun i ↦ (u i j).val k)
      (fun i hi ↦ (h i).2 j hi k hk') (le_max_left (row j) k)
    exact he.symm.trans hk
  refine ⟨fun j ↦ ⟨y j, hm j⟩, fun n j hj k hk ↦ ?_⟩
  symm
  exact propagate (f := fun i ↦ (u i j).val k)
    (fun i hi ↦ (h i).1 j (le_max_left _ _ |>.trans hi) k (le_max_right _ _ |>.trans hi))
    (max_le hj hk)

/-- A common set of protected columns suffices in particular. -/
theorem converge {u : ℕ → Power p J} (hL : L ∈ p)
    (h : ∀ n, Near n (u n) (u (n + 1)) ∧ Keep n L (u n) (u (n + 1))) :
    ∃ x : Power p J, ∀ n, Near n (u n) x :=
  converge_rows (S := fun _ ↦ L) (fun _ ↦ hL) h

/-- Agreement at growing depths gives convergence in the product topology. -/
theorem tendsto_of_near {u : ℕ → Power p J} (h : ∀ n, Near n (u n) x) :
    Tendsto u atTop (𝓝 x) := by
  refine tendsto_def.mpr fun U hu ↦ ?_
  obtain ⟨V, hv, ho, hx⟩ := mem_nhds_iff.mp hu
  obtain ⟨n, hn⟩ := box_inside ho hx
  exact mem_atTop_sets.mpr ⟨n, fun m hm ↦ hv (hn ((h m).symm.lower hm))⟩

end TopologyByExample.Canjar
