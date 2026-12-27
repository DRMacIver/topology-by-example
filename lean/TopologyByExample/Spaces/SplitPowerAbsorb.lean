/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.SplitPowerSequence
public import TopologyByExample.Spaces.SplitPowerSmall

/-!
# Clopen subsets of split Cantor powers

Fix a clopen set and a nonisolated point in it. Shift its
complement into a sequence of copies converging to the point.
The resulting homeomorphism takes the whole space onto the
clopen set.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

@[expose] public section

open Set Function Filter Topology TopologicalSpace

namespace TopologyByExample.SplitPower

variable {X : Type} [TopologicalSpace X]

theorem Copies.drop_complement (D : Copies X X) {p : X} (hp : D.Shrinks p)
    {U : Set X} (ho : IsOpen Uᶜ) (hm : p ∈ U) (hs : ∀ n, range (D.f n) ⊆ U) :
    ∃ C : Copies X ↥(Uᶜ : Set X), C.Shrinks p ∧ range (C.f 0) = Uᶜ := by
  let f : ℕ → ↥(Uᶜ : Set X) → X
    | 0 => Subtype.val
    | n + 1 => D.f n ∘ Subtype.val
  have he (n : ℕ) : IsOpenEmbedding (f n) := by
    cases n with
    | zero => exact ho.isOpenEmbedding_subtypeVal
    | succ n => exact (D.embed n).comp ho.isOpenEmbedding_subtypeVal
  have hd {i j : ℕ} {a b : ↥(Uᶜ : Set X)} (h : f i a = f j b) : i = j := by
    cases i <;> cases j
    · rfl
    · exact (a.property (hs _ ⟨b.val, h.symm⟩)).elim
    · exact (b.property (hs _ ⟨a.val, h⟩)).elim
    exact congrArg Nat.succ (D.separate h)
  refine ⟨⟨f, he, hd⟩, ⟨?_, ?_⟩, Subtype.range_coe⟩
  · rintro ⟨⟨n, z⟩, h⟩
    cases n with
    | zero => exact z.property ((show z.val = p from h).symm ▸ hm)
    | succ n => exact hp.1 ⟨(n, z.val), h⟩
  intro W hw
  obtain ⟨N, hn⟩ := eventually_atTop.1 (hp.2 W hw)
  filter_upwards [eventually_ge_atTop (N + 1)] with m h
  cases m with
  | zero => exact (Nat.not_succ_le_zero N h).elim
  | succ m =>
    rintro _ ⟨z, rfl⟩
    exact hn m (Nat.le_of_succ_le_succ h) ⟨z.val, rfl⟩

/-- A clopen set containing a nonisolated point absorbs its complement. -/
theorem HasCopies.clopen [T2Space X] [CompactSpace X] [FirstCountableTopology X]
    (h : HasCopies X) {U : Set X} (hu : IsClopen U) {p : X} (hm : p ∈ U)
    (hp : ¬IsOpen ({p} : Set X)) : Nonempty (X ≃ₜ U) := by
  obtain ⟨D, hd, hs⟩ := h.sequence hp (hu.isOpen.mem_nhds hm)
  obtain ⟨C, hc, he⟩ := D.drop_complement hd hu.compl.isOpen hm hs
  have : CompactSpace ↥(Uᶜ : Set X) :=
    isCompact_iff_compactSpace.mp hu.compl.isClosed.isCompact
  obtain ⟨e⟩ := C.absorb hc
  exact ⟨e.trans (Homeomorph.setCongr (by rw [he, compl_compl]))⟩

theorem SplitSet.clopen (A : SplitSet) (I : Type) [Nonempty I] [Countable I]
    {U : Set (I → A.Point)} (hu : IsClopen U) (hn : U.Nonempty) :
    Nonempty ((I → A.Point) ≃ₜ U) := by
  have := A.first I
  obtain ⟨p, hp⟩ := hn
  exact (A.copies I).clopen hu hp (fun ho ↦ A.crowded I ⟨⟨p, ho⟩⟩)

end TopologyByExample.SplitPower
