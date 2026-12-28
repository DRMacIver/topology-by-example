/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.LCEmbedding.Compact
public import TopologyByExample.Theorems.LCEmbedding.TrivialOnCycles

/-!
# No embedding into a compactly generated locally compact group

We use the almost height-preserving permutation example from §5 of Caprace and Cornulier,
*On embeddings into compactly generated groups*, with block sizes tending to infinity.
The argument uses compactness bounds on the images of three-cycles. Once the images of
transpositions are trivial, correcting a permutation on a finite initial segment shows
that the whole homomorphism is trivial.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public section

open Equiv Set

namespace TopologyByExample.LCEmbedding

open Topology

variable {H : Type*} [Group H]

private theorem correct {m : ℕ} (p : S) (hp : Stable m p.val) (f : S →* H)
    (ht : ∀ x y, f (flip x y) = 1) {A : Set X} (ha : A.Finite) :
    ∃ q : S, Stable m q.val ∧ f q = f p ∧ ∀ x ∈ A, q.val x = x := by
  induction A, ha using Set.Finite.induction_on with
  | empty => exact ⟨p, hp, rfl, fun _ h ↦ h.elim⟩
  | @insert x B hx _ ih =>
    obtain ⟨q, hq, he, hb⟩ := ih
    let t := flip x (q.val x)
    have hs (y : X) : level m (t.val y) = level m y := by
      change level m (swap x (q.val x) y) = level m y
      by_cases hy : y = x
      · rw [hy, swap_apply_left, hq x]
      by_cases hy' : y = q.val x
      · rw [hy', swap_apply_right, hq x]
      rw [swap_apply_of_ne_of_ne hy hy']
    refine ⟨t * q, fun y ↦ (hs (q.val y)).trans (hq y), ?_, ?_⟩
    · rw [map_mul, show f t = 1 from ht _ _, one_mul, he]
    intro y hy
    change swap x (q.val x) (q.val y) = y
    rcases hy with rfl | hy
    · exact swap_apply_right _ _
    have hyx : y ≠ x := ne_of_mem_of_not_mem hy hx
    exact (swap_apply_of_ne_of_ne ((hb y hy).symm ▸ hyx) (q.val.injective.ne hyx)).trans
      (hb y hy)

instance : Nontrivial S := by
  let x : X := ⟨2, ⟨0, by decide⟩⟩
  let y : X := ⟨2, ⟨1, by decide⟩⟩
  refine ⟨flip x y, 1, fun h ↦ ?_⟩
  have he : swap x y x = x := congrArg (fun p : S ↦ p.val x) h
  rw [swap_apply_left] at he
  exact (show y ≠ x by decide) he

variable [TopologicalSpace H] [IsTopologicalGroup H] [T2Space H] [LocallyCompactSpace H]

/-- Every continuous homomorphism from the almost height-preserving permutation group
to a compactly generated locally compact Hausdorff group is trivial. -/
theorem trivial {K : Set H} (hK : IsCompact K) (hgen : Subgroup.closure K = ⊤)
    (f : S →* H) (hf : Continuous f) (p : S) : f p = 1 := by
  by_contra hn
  have hU : {f p}ᶜ ∈ 𝓝 (1 : H) := isClosed_singleton.isOpen_compl.mem_nhds (Ne.symm hn)
  obtain ⟨n, h⟩ := exists_tail (hf.continuousAt (x := 1)
    (show {f p}ᶜ ∈ 𝓝 (f 1) by simpa only [map_one] using hU))
  obtain ⟨k, hk⟩ := p.property
  let m := max n k
  obtain ⟨q, hq, he, ha⟩ := correct p (hk.mono (le_max_right n k)) f
    (trivial_flip hK hgen f hf) (finite_initial m)
  have ht : q ∈ tail m := by
    intro x
    refine ⟨?_, ha x⟩
    rcases hq.cases x with h | h
    · rw [ha x h.2]
    exact h
  exact h (tail_mono (le_max_left n k) ht) he

/-- Even an injective continuous homomorphism into such a group is impossible. -/
theorem not_injective {K : Set H} (hK : IsCompact K) (hgen : Subgroup.closure K = ⊤)
    (f : S →* H) (hf : Continuous f) : ¬ Function.Injective f := by
  obtain ⟨p, q, hpq⟩ := exists_pair_ne S
  exact fun hi ↦ hpq (hi ((trivial hK hgen f hf p).trans (trivial hK hgen f hf q).symm))

end TopologyByExample.LCEmbedding
