/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.SplitPowerContraction

/-!
# Clopen copies converging to a point

At each step choose one copy in a punctured basic neighbourhood
which avoids all previous copies. Removing the new compact copy
leaves a neighbourhood for the next step.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

@[expose] public section

open Set Function Filter Topology TopologicalSpace

namespace TopologyByExample.SplitPower

variable {X : Type} [TopologicalSpace X] [T2Space X]

theorem HasCopies.punctured (h : HasCopies X) {p : X} (hp : ¬IsOpen ({p} : Set X))
    {U : Set X} (hu : U ∈ 𝓝 p) :
    ∃ f : X → X, IsOpenEmbedding f ∧ range f ⊆ U ∧ p ∉ range f := by
  have hn : (interior U \ {p}).Nonempty := by
    by_contra he
    have hs : interior U = {p} := by
      refine Subset.antisymm (fun x hx ↦ ?_)
        (singleton_subset_iff.mpr (mem_interior_iff_mem_nhds.mpr hu))
      by_contra hx'
      exact he ⟨x, hx, hx'⟩
    exact hp (hs ▸ isOpen_interior)
  obtain ⟨f, he, hs⟩ := h _ (isOpen_interior.sdiff isClosed_singleton) hn
  exact ⟨f, he, fun _ hm ↦ interior_subset (hs hm).1, fun hm ↦ (hs hm).2 rfl⟩

theorem HasCopies.sequence [CompactSpace X] [FirstCountableTopology X] (h : HasCopies X)
    {p : X} (hp : ¬IsOpen ({p} : Set X)) {U : Set X} (hu : U ∈ 𝓝 p) :
    ∃ D : Copies X X, D.Shrinks p ∧ ∀ n, range (D.f n) ⊆ U := by
  obtain ⟨B, hb⟩ := (𝓝 p).exists_antitone_basis
  choose f he hs hn using fun (n : ℕ) (V : {s : Set X // s ∈ 𝓝 p}) ↦
    h.punctured hp (inter_mem (hb.toHasBasis.mem_of_mem (i := n) trivial) V.property)
  let next (n : ℕ) (V : {s : Set X // s ∈ 𝓝 p}) : {s : Set X // s ∈ 𝓝 p} :=
    ⟨V.val \ range (f n V), inter_mem V.property
      ((isCompact_range (he n V).continuous).isClosed.isOpen_compl.mem_nhds (hn n V))⟩
  let V : ℕ → {s : Set X // s ∈ 𝓝 p} := Nat.rec ⟨U, hu⟩ next
  let g (n : ℕ) := f n (V n)
  have ha : Antitone (fun n ↦ (V n).val) :=
    antitone_nat_of_succ_le fun n ↦ fun _ hz ↦ hz.1
  have hl {i j : ℕ} {a b : X} (hij : i < j) (h : g i a = g j b) : False := by
    have hz : g j b ∈ (V (i + 1)).val :=
      ha hij (hs j (V j) (mem_range_self b)).2
    exact hz.2 ⟨a, h⟩
  have hd {i j : ℕ} {a b : X} (h : g i a = g j b) : i = j :=
    le_antisymm (le_of_not_gt fun h' ↦ hl h' h.symm) (le_of_not_gt fun h' ↦ hl h' h)
  refine ⟨⟨g, fun n ↦ he n (V n), hd⟩, ⟨?_, ?_⟩,
    fun n z hz ↦ ha (Nat.zero_le n) (hs n (V n) hz).2⟩
  · rintro ⟨⟨n, z⟩, h⟩
    exact hn n (V n) ⟨z, h⟩
  intro W hw
  obtain ⟨n, -, hsub⟩ := hb.toHasBasis.mem_iff.mp hw
  filter_upwards [eventually_ge_atTop n] with m hm
  exact fun z hz ↦ hsub (hb.antitone hm (hs m (V m) hz).1)

end TopologyByExample.SplitPower
