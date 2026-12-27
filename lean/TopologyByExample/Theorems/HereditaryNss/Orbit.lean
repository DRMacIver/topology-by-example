/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.HereditaryNss.SetLimit
public import Mathlib.Topology.Algebra.Group.Basic
public import Mathlib.Topology.Connected.Clopen

/-!
# Initial segments of cyclic orbits

For powers stopped at first exit from a set, the step between neighbours
is multiplication by the generator. Commutativity passes to the limit
because any two prescribed neighbourhoods are hit by the same orbit.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public section

namespace TopologyByExample.HereditaryNss

open Set Topology Filter Function

variable {G : Type} [Group G] [TopologicalSpace G] [IsTopologicalGroup G]

/-- The powers up to but excluding the first exit from a set. -/
def segment (V : Set G) (g : G) : Set G :=
  {y | ∃ n : ℕ, (∀ m ≤ n, g ^ m ∈ V) ∧ y = g ^ n}

variable {V : Set G} {g : G} {F : Ultrafilter G}

omit [IsTopologicalGroup G] [TopologicalSpace G] in
/-- Each initial segment is a subset of the stopping set. -/
theorem segment_sub (g : G) : segment V g ⊆ V := by
  rintro _ ⟨n, h, rfl⟩
  exact h n le_rfl

omit [IsTopologicalGroup G] in
/-- The identity stays in the limit if it belongs to the stopping set. -/
theorem one_limit (hv : 1 ∈ V) : (1 : G) ∈ setLimit F (segment V) := by
  apply fixed_mem
  exact Eventually.of_forall fun g ↦ ⟨0, by simpa, (pow_zero g).symm⟩

/-- Any two points of the limiting set of initial segments commute. -/
theorem commute_limit [T2Space G] : (setLimit F (segment V)).Pairwise Commute := by
  intro x hx y hy _
  by_contra hn
  have hcl : IsClosed {z : G × G | z.1 * z.2 = z.2 * z.1} :=
    isClosed_eq continuous_mul (continuous_snd.mul continuous_fst)
  obtain ⟨U, hu, W, hw, hh⟩ := mem_nhds_prod_iff.mp
    (hcl.isOpen_compl.mem_nhds (show (x, y) ∈ _ from hn))
  obtain ⟨g, ⟨_, ⟨m, -, rfl⟩, h₁⟩, _, ⟨n, -, rfl⟩, h₂⟩ :=
    ((hits hx hu).and (hits hy hw)).exists
  exact hh (mk_mem_prod h₁ h₂) (pow_mul_comm g m n)

omit [IsTopologicalGroup G] [TopologicalSpace G] in
/-- A segment cannot cross a separation if a single step cannot cross it. -/
theorem stays_inside {U W : Set G} (h₁ : (1 : G) ∈ U)
    (hd : segment V g ⊆ U ∪ W) (hs : ∀ x ∈ U, x * g ∉ W) : segment V g ⊆ U := by
  rintro _ ⟨n, h, rfl⟩
  induction n with
  | zero => simpa using h₁
  | succ n ih =>
    refine (hd ⟨n + 1, h, rfl⟩).resolve_right ?_
    rw [pow_succ]
    exact hs _ (ih fun m hm ↦ h m (hm.trans (Nat.le_succ n)))

end TopologyByExample.HereditaryNss
