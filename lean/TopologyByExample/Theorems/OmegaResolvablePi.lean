/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.OmegaResolvableLocal
public import TopologyByExample.Theorems.DenseSplitting
public import Mathlib.Data.Nat.Pairing
import all TopologyByExample.Theorems.Resolvability
import Mathlib.Tactic.TypeStar

/-!
# ω-resolvability at countable π-character

A space of countable π-character is ω-resolvable exactly when every
nonempty open set is infinite. No separation hypothesis is needed.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

open Set Filter Topology TopologicalSpace

namespace TopologyByExample.OmegaResolvableSpace

variable {X : Type*} [TopologicalSpace X]

omit [TopologicalSpace X] in
private theorem sequence {U : Set X} (hu : U.Infinite) {B : X → ℕ → Set X}
    (hb : ∀ x j, B x j ⊆ U ∧ (B x j).Infinite) :
    ∃ f : ℕ → X, Function.Injective f ∧ (∀ n, f n ∈ U) ∧
      ∀ i j k, f (Nat.pair (Nat.pair i j) k + 1) ∈ B (f i) j := by
  let p (n : ℕ) := Nat.unpair (Nat.unpair (n - 1)).1
  let V (n : ℕ) (g : ∀ m < n, X) :=
    if h : (p n).1 < n then B (g _ h) (p n).2 else U
  have hv (n) (g : ∀ m < n, X) : V n g ⊆ U ∧ (V n g).Infinite := by
    unfold V
    split
    · exact hb _ _
    exact ⟨Subset.rfl, hu⟩
  have step (n) (g : ∀ m < n, X) : ∃ x ∈ V n g, ∀ m, ∀ h : m < n, x ≠ g m h := by
    obtain ⟨x, hx, hf⟩ := (hv n g).2.exists_notMem_finite
      (finite_range fun m : Fin n ↦ g m.val m.isLt)
    exact ⟨x, hx, fun m hm he ↦ hf ⟨⟨m, hm⟩, he.symm⟩⟩
  choose F hF hne using step
  let f := Nat.strongRec (motive := fun _ ↦ X) F
  have hf (n : ℕ) : f n = F n fun m _ ↦ f m := Nat.strongRec_eq ..
  have hlt (m n : ℕ) (hmn : m < n) : f n ≠ f m := by
    rw [hf n]
    exact hne n _ m hmn
  have hmem (n : ℕ) : f n ∈ V n (fun m _ ↦ f m) := by
    rw [hf n]
    exact hF n (fun m _ ↦ f m)
  refine ⟨f, fun m n he ↦ ?_, fun n ↦ (hv n (fun m _ ↦ f m)).1 (hmem n), fun i j k ↦ ?_⟩
  · exact (lt_trichotomy m n).elim (fun h ↦ (hlt m n h he.symm).elim)
      fun h ↦ h.resolve_right fun h ↦ hlt n m h he
  let n := Nat.pair (Nat.pair i j) k + 1
  have he : p n = (i, j) := by simp [p, n]
  have hl : (p n).1 < n := by
    rw [he]
    exact Nat.lt_succ_of_le ((Nat.left_le_pair i j).trans (Nat.left_le_pair _ k))
  have hm := hmem n
  unfold V at hm
  rw [dite_eq_left hl] at hm
  simpa only [he] using hm

/-- At countable π-character, a nonempty finite open set is the only obstruction. -/
theorem iff_infinite_open [CountablePiCharacter X] :
    OmegaResolvableSpace X ↔ ∀ U : Set X, IsOpen U → U.Nonempty → U.Infinite := by
  refine ⟨fun h _ ↦ h.infinite_open, fun h ↦ of_local fun U ho hn ↦ ?_⟩
  obtain ⟨B, hb, hr⟩ := ResolvableSpace.choose_bases ho hn fun V _ ↦ h V
  obtain ⟨f, hf, hu, hd⟩ := sequence (h U ho hn) hb
  let D (k : ℕ) := range fun m ↦ f (Nat.pair m k + 1)
  refine ⟨D, range_nonempty _, fun _ ↦ range_subset_iff.mpr fun _ ↦ hu _,
    fun i j hij ↦ disjoint_left.mpr ?_, fun i k ↦ ?_⟩
  · rintro _ ⟨m, rfl⟩ ⟨l, he⟩
    exact hij (Nat.pair_eq_pair.mp (Nat.succ.inj (hf he))).2.symm
  rintro _ ⟨m, rfl⟩
  let l := Nat.pair m i + 1
  refine mem_closure_iff.mpr fun V hv hx ↦ ?_
  obtain ⟨j, hj⟩ := hr _ (hu l) V hv hx
  exact ⟨_, hj (hd l j k), Nat.pair l j, rfl⟩

/-- A crowded T_D space of countable π-character is ω-resolvable. -/
theorem of_countablePiCharacter [TDSpace X] [CountablePiCharacter X]
    (hi : ¬ HasIsolatedPoint X) : OmegaResolvableSpace X :=
  exists_disjoint_dense_sequence hi

end TopologyByExample.OmegaResolvableSpace
