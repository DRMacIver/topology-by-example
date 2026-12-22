/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.Envelope
import Mathlib.Topology.Sequences

/-!
# Paths in the compact envelope

A sequence of original points converging to an added point would escape
every compact subset of the original space. After choosing distinct terms,
the even and odd ranges would give disjoint closed sets that both belong
to the same ultrafilter.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public section

open Set Filter Topology TopologicalSpace
open scoped unitInterval

namespace TopologyByExample.Envelope

variable {X : Type} [TopologicalSpace X] {z : Envelope X} {u : ℕ → X}

private theorem subbasic_open {U : Set (Envelope X)} (h : Subbasic U) : IsOpen U :=
  isOpen_generateFrom_of_mem h

private theorem escape (hz : z ∉ range old) (h : Tendsto (old ∘ u) atTop (𝓝 z))
    (K : Set X) (hk : IsCompact K) : ∀ᶠ n in atTop, u n ∉ K := by
  have hn : z ∈ (old '' K)ᶜ := fun he ↦ hz (image_subset_range _ _ he)
  exact (h.eventually ((subbasic_open (.avoid K hk)).eventually_mem hn)).mono
    fun n hm hn ↦ hm (mem_image_of_mem _ hn)

variable [T2Space X] [FirstCountableTopology X]

private theorem misses_test (hz : z ∉ range old) (h : Tendsto (old ∘ u) atTop (𝓝 z)) :
    z ∉ test (range u)ᶜ := by
  have hc : IsClosed (range u) := by
    apply isClosed_range_of_not_tendsto
    intro x φ hφ ht
    obtain ⟨n, hn⟩ := (hφ.tendsto_atTop.eventually
      (escape hz h _ ht.isCompact_insert_range)).exists
    exact hn (Or.inr (mem_range_self n))
  intro hm
  obtain ⟨n, hn⟩ :=
    (h.eventually ((subbasic_open (.check _ hc.isOpen_compl)).eventually_mem hm)).exists
  exact (show u n ∉ range u from hn) (mem_range_self n)

private theorem limit_old (h : Tendsto (old ∘ u) atTop (𝓝 z)) : z ∈ range old := by
  by_contra hz
  have hi : (range u).Infinite := by
    intro hf
    obtain ⟨n, hn⟩ := (escape hz h _ hf.isCompact).exists
    exact hn (mem_range_self n)
  let g := hi.natEmbedding
  choose φ hφ using fun n ↦ (g n).property
  have inj : Function.Injective φ := by
    intro i j he
    exact g.injective (Subtype.ext ((hφ i).symm.trans ((congrArg u he).trans (hφ j))))
  let r (n : ℕ) := (g n).val
  have ht : Tendsto (old ∘ r) atTop (𝓝 z) :=
    (h.comp inj.nat_tendsto_atTop).congr fun n ↦ congrArg old (hφ n)
  let a (n : ℕ) := 2 * n
  let b (n : ℕ) := 2 * n + 1
  have ha : StrictMono a := fun _ _ h ↦ by unfold a; omega
  have hb : StrictMono b := fun _ _ h ↦ by unfold b; omega
  have hA := misses_test (u := r ∘ a) hz (ht.comp ha.tendsto_atTop)
  have hB := misses_test (u := r ∘ b) hz (ht.comp hb.tendsto_atTop)
  cases z with
  | old x => exact hz (mem_range_self x)
  | tip => exact hA trivial
  | added p =>
    have hp : range (r ∘ a) ∈ p :=
      not_not.mp (fun hn ↦ hA (Ultrafilter.compl_mem_iff_notMem.mpr hn))
    apply hB
    change (range (r ∘ b))ᶜ ∈ p
    refine mem_of_superset hp ?_
    rintro _ ⟨i, rfl⟩ ⟨j, hj⟩
    have he : b j = a i := g.injective (Subtype.ext hj)
    unfold a b at he
    omega

/-- A path lies entirely among the original points or entirely in the remainder. -/
theorem path_mem {a b : Envelope X} (h : Joined a b) : a ∈ range old ↔ b ∈ range old := by
  obtain ⟨p⟩ := h
  have ho : IsOpen (range (old : X → Envelope X)) := by
    rw [← image_univ]
    exact subbasic_open (.orig _ isOpen_univ)
  have hc : IsClosed (p ⁻¹' range old) := by
    refine IsSeqClosed.isClosed fun t x ht hx ↦ ?_
    choose u hu using fun n ↦ (show p (t n) ∈ range old from ht n)
    exact limit_old (u := u) (((p.continuous.tendsto x).comp hx).congr fun n ↦ (hu n).symm)
  have he : IsClopen (p ⁻¹' range old) := ⟨hc, ho.preimage p.continuous⟩
  have : (0 : I) ∈ p ⁻¹' range old ↔ (1 : I) ∈ p ⁻¹' range old := by
    rcases isClopen_iff.mp he with hz | hz <;> simp [hz]
  simpa using this

end TopologyByExample.Envelope
