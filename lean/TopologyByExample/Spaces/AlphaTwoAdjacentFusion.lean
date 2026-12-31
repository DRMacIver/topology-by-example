/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.AlphaTwoAdjacentStep
import TopologyByExample.Spaces.AlphaTwoGroupPick

/-!
# Simultaneous selection for every row

Enumerate the finite old unions, rows and lower bounds together. Every frozen
mask kills all selected values, so adjoining the image of a strip preserves the
availability condition. Strips also give the single sequence selection.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

@[expose] public noncomputable section

open Set Filter Function Topology TopologicalSpace

namespace TopologyByExample.Alpha.CompactRamsey

open RamseyGroup (D F)


open Columns

variable {A : Set (Set K)} {X : Type} [TopologicalSpace X] [FirstCountableTopology X]
  {z : X} {a : D → X} {g : X → K}

/-- Select a null strip preserving all the tests of the old finite unions. -/
theorem fuse_strip (hA : A.Countable) (ht : Tall A)
    (ha : ∀ i, Tendsto (fun j ↦ a (i, j)) atTop (𝓝 z)) (hg : Continuous g) (hz : g z = 0) :
    ∃ b : ℕ → ℕ, StrictMono b ∧ Tendsto a (strips b) (𝓝 z) ∧
      Tall (insert ((g ∘ a) '' strip b) A) := by
  obtain ⟨H, hh⟩ := RamseyGroup.lists hA
  obtain ⟨U, hu⟩ := (𝓝 z).exists_antitone_basis
  obtain ⟨r, hr⟩ := exists_surjective_nat (ℕ × ℕ × ℕ)
  obtain ⟨c, s, -, h⟩ := RamseyGroup.steps start
    (fun n ↦ Next a g (U n) (⋃₀ H (r n).1) (r n).2.1 (r n).2.2)
    (fun n ↦ Columns.next ha hg hz (hu.mem n) _ _ _)
  let b (n : ℕ) := (s n).last
  have hm : Monotone (fun n ↦ (s n).masks) :=
    monotone_nat_of_le_succ fun n ↦ (h n).retain
  have hv : Monotone (fun n ↦ (s n).values) :=
    monotone_nat_of_le_succ fun n ↦ (h n).keep
  have hkill (n : ℕ) : ∀ x ∈ (g ∘ a) '' strip b, c n x = 0 := by
    rintro _ ⟨p, ⟨l, hi, hj⟩, rfl⟩
    have hp : p = (p.1, b (l + 1)) := Prod.ext rfl hj
    have hx : (g ∘ a) p ∈ (s (l + 1)).values := by
      exact hp.symm ▸ (h l).add p.1 hi
    exact (s (max (n + 1) (l + 1))).kill _ (hm (le_max_left _ _) (h n).freeze)
      _ (hv (le_max_right _ _) hx)
  refine ⟨b, strictMono_nat_of_lt_succ fun n ↦ (h n).lt,
    tendsto_strip hu (fun n ↦ (h n).close), ?_⟩
  intro B hB hf
  obtain ⟨k, hk⟩ := hh.fin_cover (s := B \ {(g ∘ a) '' strip b}) hf.sdiff
    fun _ hx ↦ (hB hx.1).resolve_left hx.2
  filter_upwards [ht (H k) (hh.sub k) (hh.fin k)] with i hi
  intro m
  obtain ⟨n, hn⟩ := hr (k, i, m)
  have hd := (h n).test
  rw [hn] at hd
  obtain ⟨he, j, hj, hn'⟩ := hd hi
  refine ⟨j, hj, c n, (s (n + 1)).cont _ (h n).freeze, ?_, hn'⟩
  rintro x ⟨F, hF, hx⟩
  by_cases eq : F = (g ∘ a) '' strip b
  · exact hkill n x (eq ▸ hx)
  exact he x (mem_sUnion.mpr ⟨F, hk ⟨hF, eq⟩, hx⟩)

/-- A one-row specialization used for sequential compactness. -/
theorem fuse_tall_sequence (hA : A.Countable) (ht : Tall A)
    {v : ℕ → K} (hv : Tendsto v atTop (𝓝 0)) :
    ∃ f : ℕ → ℕ, StrictMono f ∧ Tall (insert (range (v ∘ f)) A) := by
  obtain ⟨b, hb, -, hh⟩ := fuse_strip (a := fun p ↦ v p.2) hA ht
    (fun _ ↦ hv) continuous_id rfl
  refine ⟨fun n ↦ b (n + 1), fun i j h ↦ hb (Nat.succ_lt_succ h), ?_⟩
  have he : range (fun n ↦ v (b (n + 1))) = (id ∘ fun p : D ↦ v p.2) '' strip b := by
    ext x
    constructor
    · rintro ⟨n, rfl⟩
      exact ⟨(0, b (n + 1)), ⟨n, Nat.zero_le _, rfl⟩, rfl⟩
    rintro ⟨p, ⟨n, -, he⟩, rfl⟩
    exact ⟨n, congrArg v he.symm⟩
  rw [← he] at hh
  exact hh

end TopologyByExample.Alpha.CompactRamsey
