/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.SupportScott
public import TopologyByExample.Theorems.ScottSequenceProducts

/-!
# A universal sequence with finite upper bounds in the support trees

The positive atoms converge to every point, but no two of them
have a common upper bound. At step i choose a batch indistinguishable
from the ith positive atom to depth i, with all sufficiently late
positive atoms in its support. Every finite set of batches now has
a common upper bound, while convergence to every point is preserved.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public section

namespace TopologyByExample.SupportScott

open TopologyByExample.SupportScott.Tree Set Filter Topology ScottSequences

private def positive (j : ℕ) := atom (j + 1)

private theorem below_all {f : ℕ → Tree}
    (hf : ∀ n, ∀ᶠ j in atTop, code n (f j) = code n (atom 0)) (p : Tree) (n : ℕ) :
    ∀ᶠ j in atTop, Below n (f j) p :=
  (hf (n + 1)).mono fun _ h ↦
    Set.Subset.trans (below_of_eq h) (image_mono (supp_sub (zero_mem _)))

private theorem no_greatest : ¬ ∃ z : Point, ∀ y, SpecLE y z := by
  rintro ⟨z, hz⟩
  have he (j : ℕ) : z.val = atom (j + 1) := by
    have hm : z.val ∈ supp (atom (j + 1)) :=
      spec_iff.mp (specLE_iff_specializes.mp (hz ⟨atom (j + 1), trivial, by simp⟩))
    rw [supp, mem_insert_iff, mem_singleton_iff] at hm
    exact hm.resolve_left z.property.2
  exact Nat.zero_ne_one (Nat.succ.inj (Tree.atom.inj ((he 0).symm.trans (he 1))))

/-- A common predecessor and all finite upper bounds are possible
for an unbounded sequence in this second-countable Scott dcpo. -/
theorem unboundedWithFiniteBounds : UnboundedWithFiniteBounds Point := by
  have hpos (j : ℕ) : Good (positive j) ∧ positive j ≠ atom 0 :=
    ⟨trivial, by simp [positive]⟩
  have hz (p : Tree) (n : ℕ) : ∀ᶠ j in atTop, Below n (positive j) p :=
    below_all (f := positive) atom_limit p n
  choose k hk using fun i ↦ (batch_limit (hz (positive i)) i).exists
  let p (i : ℕ) : Point :=
    ⟨batch (positive i) positive (k i), by rw [Good]; exact ⟨hpos i, hpos, hz _⟩, by simp⟩
  have hc (n : ℕ) : ∀ᶠ i in atTop, code n (p i).val = code n (atom 0) := by
    filter_upwards [eventually_ge_atTop n, atom_limit n] with i hi he
    exact (code_mono hi (hk i)).trans he
  have hb (t : Tree) (n : ℕ) : ∀ᶠ i in atTop, Below n (p i).val t :=
    below_all (f := fun i ↦ (p i).val) hc t n
  have conv (x : Point) : Tendsto p atTop (𝓝 x) := by
    refine tendsto_nhds.mpr fun U hu hx ↦ ?_
    obtain ⟨n, hn⟩ := (isOpen_iff U).mp hu x hx
    exact (hb x.val n).mono fun i h ↦ hn (p i) h
  refine ⟨p, conv, ?_, ?_, ?_⟩
  · let z := batch (p 0).val (fun i ↦ (p i).val) 0
    have he : Good z := by
      unfold z
      rw [Good]
      exact ⟨(p 0).property, fun i ↦ (p i).property, hb _⟩
    refine ⟨⟨z, he, by simp [z]⟩, fun i ↦ specLE_iff_specializes.mpr (spec_iff.mpr ?_)⟩
    change (p i).val ∈ supp z
    unfold z
    rw [supp]
    exact .inl (.inr (mem_iUnion₂.mpr ⟨i, Nat.zero_le _, mem_supp _⟩))
  · rintro ⟨z, hu⟩
    exact infinite_univ ((finite_below conv (z := z) (fun h ↦ no_greatest ⟨z, h⟩)).subset
      fun i _ ↦ hu i)
  intro F hF
  obtain ⟨n, hn⟩ := (hF.image k).bddAbove
  refine ⟨⟨positive n, hpos n⟩, fun i hi ↦ specLE_iff_specializes.mpr (spec_iff.mpr ?_)⟩
  change positive n ∈ supp (batch (positive i) positive (k i))
  rw [supp]
  exact .inl (.inr (mem_iUnion₂.mpr ⟨n, hn (mem_image_of_mem k hi), mem_supp _⟩))

end TopologyByExample.SupportScott
