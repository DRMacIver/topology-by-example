/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.TwinPatchAnnuli
public import Mathlib.Topology.Sequences

/-!
# The two sequences of a branch

After thinning the labels to a convergent sequence, separate the
ascending row indices according to parity.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

@[expose] public noncomputable section

namespace TopologyByExample.TwinPatches

open Function Set Filter Topology

/-- Two sequences of children, with mutually disjoint clopen blocks
for the code of each child. -/
structure Branch where
  /-- One sequence of points for each twin. -/
  child : Bool × ℕ → Point
  /-- Neighbourhoods of the codes. -/
  block : Bool × ℕ → Set Code
  inside : ∀ i, (child i).1 ∈ block i
  clopen : ∀ i, IsClopen (block i)
  disjoint : Pairwise (Disjoint on block)

namespace Branch

/-- Both sequences of blocks converge to the same omitted code. -/
structure At (q : Branch) (a : Code) : Prop where
  avoid : ∀ i, a ∉ q.block i
  shrink : ∀ b : Bool, ∀ U ∈ 𝓝 a, ∀ᶠ n in atTop, q.block (b, n) ⊆ U

/-- The sequences come from sufficiently late rows of the request
and their labels have the same limit. -/
def Realises (q : Branch) (r : Request) : Prop :=
  ∃ t : Code, ∀ b : Bool, ∃ k i : ℕ → ℕ, (∀ n, n ≤ k n) ∧
    (∀ n, (r (k n) (i n)).1 = q.child (b, n)) ∧
    Tendsto (fun n ↦ (r (k n) (i n)).2) atTop (𝓝 t) ∧
    ((∀ n j, (r n j).2 = default) → ∀ n, k n = 2 * n + b.toNat)

theorem unique {q : Branch} {i j : Bool × ℕ} {c : Code}
    (hi : c ∈ q.block i) (hj : c ∈ q.block j) : i = j :=
  Classical.byContradiction fun h ↦ disjoint_left.mp (q.disjoint h) hi hj

theorem thin (r : Request) (i : ℕ → ℕ) :
    ∃ (t : Code) (φ : ℕ → ℕ), StrictMono φ ∧
      Tendsto ((fun n ↦ (r n (i n)).2) ∘ φ) atTop (𝓝 t) ∧
      ((∀ n j, (r n j).2 = default) → φ = id) := by
  by_cases h : ∀ n j, (r n j).2 = default
  · refine ⟨default, id, strictMono_id, ?_, fun _ ↦ rfl⟩
    simpa only [h, Function.comp_id] using
      (tendsto_const_nhds (x := (default : Code)) (f := (atTop : Filter ℕ)))
  obtain ⟨t, φ, hφ, ht⟩ := CompactSpace.tendsto_subseq (fun n ↦ (r n (i n)).2)
  exact ⟨t, φ, hφ, ht, fun e ↦ (h e).elim⟩

theorem exists_branch {r : Request} {a : Code} (ha : a ∈ r.target)
    (hn : ∀ n i, (r n i).1.1 ≠ a) :
    ∃ q : Branch, q.At a ∧ q.Realises r := by
  obtain ⟨i, V, hi, hv, ho, hd, hs⟩ := annuli ha hn
  obtain ⟨t, φ, hφ, ht, he⟩ := thin r i
  let f : Bool × ℕ → ℕ := fun z ↦ 2 * z.2 + z.1.toNat
  have hfi : Injective f := by
    rintro ⟨b, n⟩ ⟨b', n'⟩ h
    cases b <;> cases b' <;> simp [f] at h ⊢ <;> omega
  have hfm (b : Bool) : StrictMono (fun n ↦ f (b, n)) := by
    intro u v hu
    dsimp [f]
    omega
  let k := φ ∘ f
  let q : Branch :=
    { child := fun z ↦ (r (k z) (i (k z))).1
      block := V ∘ k
      inside := fun z ↦ hi (k z)
      clopen := fun z ↦ hv (k z)
      disjoint := fun _ _ h ↦ hd ((hφ.injective.comp hfi).ne h) }
  refine ⟨q, ⟨fun z ↦ ho (k z), fun b U hu ↦ ?_⟩, t, fun b ↦ ?_⟩
  · exact (hφ.comp (hfm b)).tendsto_atTop.eventually (hs U hu)
  refine ⟨fun n ↦ k (b, n), fun n ↦ i (k (b, n)), (hφ.comp (hfm b)).id_le,
    fun _ ↦ rfl, ht.comp (hfm b).tendsto_atTop, fun h n ↦ ?_⟩
  dsimp [k, f]
  rw [he h]
  rfl

end Branch

end TopologyByExample.TwinPatches
