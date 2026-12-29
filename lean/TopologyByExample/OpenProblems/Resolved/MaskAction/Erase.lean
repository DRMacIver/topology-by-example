/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module


public import TopologyByExample.OpenProblems.Resolved.MaskAction.Limits
import Mathlib.Tactic

/-!
# Erasing a patch from a leaf

In a crowded countable group each nonempty open set contains nonempty
clopen patches that eventually miss a neighborhood of every given point.

This file was written by Codex (OpenAI's AI model) working under the
direction of David R. MacIver.
-/

open Set Filter Topology Function

namespace TopologyByExample.OpenProblems.Resolved.MaskAction

open TopologicalSpace

@[expose] public section

variable {G : Type} [Group G] [TopologicalSpace G]


open Classical in
/-- Turn off the bits of one node on the prescribed patch. -/
noncomputable def erase (p : State G) (i : Node G) (A : Set G) : State G :=
  fun j t => if j = i ∧ t ∈ A then false else p j t

/-- All children of this node have the zero mask. -/
def Leaf (p : State G) (i : Node G) : Prop := ∀ j t, p (j :: i) t = false

theorem erase_of_ne {i j : Node G} (h : j ≠ i) (p : State G) (A : Set G) :
    erase p i A j = p j := by
  ext
  simp [erase, h]

theorem erase_valid {p : State G} (hp : Valid p) {i : Node G} (hi : Leaf p i)
    {A : Set G} (ha : IsClopen A) : Valid (erase p i A) := by
  constructor
  · intro j hj
    by_cases h : j = i
    · subst j
      apply continuous_iff_continuousAt.mpr
      intro t
      by_cases ht : t ∈ A
      · apply tendsto_nhds_of_eventually_eq
        filter_upwards [ha.isOpen.mem_nhds ht] with s hs
        simp [erase, ht, hs]
      · apply (hp.1 i hj).continuousAt.congr
        filter_upwards [ha.isClosed.isOpen_compl.mem_nhds ht] with s hs
        simp [erase, show s ∉ A from hs]
    rw [erase_of_ne h]
    exact hp.1 j hj
  · intro k j hk t ht
    have h : p (j :: k) t = true := by
      unfold erase at ht
      split at ht
      · contradiction
      · exact ht
    have hne : k ≠ i := by
      rintro rfl
      exact Bool.false_ne_true ((hi j t).symm.trans h)
    rw [erase_of_ne hne]
    exact hp.2 k j hk t h

theorem erased_leaf {p : State G} {i : Node G} (hi : Leaf p i) (A : Set G) :
    Leaf (erase p i A) i := by
  intro j t
  simp [erase, hi j t]

variable [Countable G] [T1Space G] [ZeroDimensionalSpace G]

private theorem patches (crowded : ∀ t : G, ¬IsOpen ({t} : Set G))
    {O : Set G} (ho : IsOpen O) (hne : O.Nonempty) :
    ∃ A : ℕ → Set G, (∀ n, IsClopen (A n) ∧ (A n).Nonempty ∧ A n ⊆ O) ∧
      ∀ t, ∃ V ∈ 𝓝 t, ∀ᶠ n in atTop, ∀ s ∈ V, s ∉ A n := by
  obtain ⟨e, he⟩ := exists_surjective_nat G
  let P := {V : Set G // IsOpen V ∧ V.Nonempty}
  have step (n : ℕ) (V : P) :
      ∃ W : P, W.val ⊆ V.val ∧ e n ∉ W.val ∧ IsClopen W.val := by
    have hn : (V.val \ {e n}).Nonempty := by
      by_contra h
      have hs : V.val ⊆ {e n} :=
        fun s hs => by_contra fun hn => h ⟨s, hs, hn⟩
      exact crowded (e n) ((eq_singleton_iff_nonempty_unique_mem.mpr
        ⟨V.property.2, fun s hs' => hs hs'⟩) ▸ V.property.1)
    obtain ⟨t, ht⟩ := hn
    obtain ⟨A, ha, ht', hs⟩ :=
      refine_clopen ((V.property.1.sdiff isClosed_singleton).mem_nhds ht)
    exact ⟨⟨A, ha.isOpen, t, ht'⟩, hs.trans sdiff_subset, fun h => (hs h).2 rfl, ha⟩
  choose next hnext using step
  let V : ℕ → P := Nat.rec ⟨O, ho, hne⟩ next
  have hm : Antitone (fun n => (V n).val) :=
    antitone_nat_of_succ_le fun n => (hnext n (V n)).1
  refine ⟨fun n => (V (n + 1)).val, fun n => ⟨(hnext n (V n)).2.2,
    (V (n + 1)).property.2, hm (Nat.zero_le (n + 1))⟩, ?_⟩
  intro t
  obtain ⟨m, rfl⟩ := he t
  refine ⟨_, (hnext m (V m)).2.2.isClosed.isOpen_compl.mem_nhds (hnext m (V m)).2.1, ?_⟩
  filter_upwards [eventually_ge_atTop m] with n hn s hs h
  exact hs (hm (Nat.succ_le_succ hn) h)

variable [IsTopologicalGroup G]

/-- Within any nonempty open set one can erase a nonempty clopen patch with
arbitrarily small effect on the value. -/
theorem small_patch (crowded : ∀ t : G, ¬IsOpen ({t} : Set G))
    {p : State G} (hp : Valid p) {i : Node G} (hi : Leaf p i)
    {O : Set G} (ho : IsOpen O) (hne : O.Nonempty)
    {f : Board G → ℝ} (hf : Continuous f) {ε : ℝ} (he : 0 < ε) :
    ∃ A : Set G, IsClopen A ∧ A.Nonempty ∧ A ⊆ O ∧
      dist (readValue hf (erase p i A)) (readValue hf p) < ε := by
  obtain ⟨A, ha, hs⟩ := patches crowded ho hne
  have ht : Stabilizes (fun n => erase p i (A n)) p := by
    intro j t
    obtain ⟨V, hv, he⟩ := hs t
    have hw : {s | p j s = p j t} ∈ 𝓝 t :=
      (hp.1 j (mem_univ _)).continuousAt.preimage_mem_nhds
        ((isOpen_discrete _).mem_nhds (mem_singleton _))
    refine ⟨_, inter_mem hv hw, ?_⟩
    filter_upwards [he] with n hn s h
    simpa [erase, hn s h.1] using (show p j s = p j t from h.2)
  obtain ⟨n, hn⟩ := (Metric.tendsto_nhds.mp
    (ht.tendsto (fun n => erase_valid hp hi (ha n).1) hf) ε he).exists
  exact ⟨A n, (ha n).1, (ha n).2.1, (ha n).2.2, hn⟩

end

end TopologyByExample.OpenProblems.Resolved.MaskAction
