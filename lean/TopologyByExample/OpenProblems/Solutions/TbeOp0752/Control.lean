/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.OpenProblems.Solutions.TbeOp0752.Recursion

/-!
# Matrix estimates on unions of branches

If the union of any two branches outside a countable set is good, then the diagonal has
a common limit there. Estimates on the off-diagonal entries combine across finite unions.
Both statements survive passing to subsets of the unions.

This file was written by Codex (OpenAI's AI model) working under the direction of Deklan Webster.
-/

@[expose] public noncomputable section

namespace TopologyByExample.OpenProblems.Solutions.TbeOp0752

open Set Filter Topology Function

variable {M : ℕ → ℕ → ℝ} {R S U V : Set ℕ}

private theorem tails_mono (h : Tails M R S) (hr : U ⊆ R) (hs : V ⊆ S) : Tails M U V := by
  intro ε hε
  obtain ⟨N, hN⟩ := h ε hε
  exact ⟨N, fun k hk s H ↦ hN k (hr hk) s fun n hn ↦ ⟨hs (H n hn).1, (H n hn).2⟩⟩

private theorem tails_rows (h : Tails M R S) (g : Tails M U S) : Tails M (R ∪ U) S := by
  intro ε hε
  obtain ⟨m, hm⟩ := h ε hε
  obtain ⟨n, hn⟩ := g ε hε
  refine ⟨max m n, fun k hk t H ↦ ?_⟩
  rcases hk with hk | hk
  · exact hm k hk t fun i hi ↦ ⟨(H i hi).1, le_trans (le_max_left _ _) (H i hi).2.1, (H i hi).2.2⟩
  · exact hn k hk t fun i hi ↦ ⟨(H i hi).1, le_trans (le_max_right _ _) (H i hi).2.1, (H i hi).2.2⟩

private theorem tails_cols (h : Tails M R S) (g : Tails M R V) : Tails M R (S ∪ V) := by
  classical
  intro ε hε
  obtain ⟨m, hm⟩ := h _ (half_pos hε)
  obtain ⟨n, hn⟩ := g _ (half_pos hε)
  refine ⟨max m n, fun k hk t H ↦ ?_⟩
  rw [← Finset.sum_filter_add_sum_filter_not t (fun i ↦ i ∈ S)]
  refine (add_le_add (hm k hk _ ?_) (hn k hk _ ?_)).trans (le_of_eq (add_halves ε))
  · intro i hi
    obtain ⟨hi, hiS⟩ := Finset.mem_filter.mp hi
    exact ⟨hiS, le_trans (le_max_left _ _) (H i hi).2.1, (H i hi).2.2⟩
  · intro i hi
    obtain ⟨hi, hiS⟩ := Finset.mem_filter.mp hi
    exact ⟨(H i hi).1.resolve_left hiS, le_trans (le_max_right _ _) (H i hi).2.1, (H i hi).2.2⟩

private theorem diag_eq {c d : ℝ} (hr : R.Infinite)
    (h : Tendsto (fun k ↦ M k k) (atTop ⊓ 𝓟 R) (𝓝 c))
    (g : Tendsto (fun k ↦ M k k) (atTop ⊓ 𝓟 R) (𝓝 d)) : c = d := by
  have hn : ∃ᶠ k in atTop, k ∈ R := by
    refine frequently_atTop.mpr fun i ↦ ?_
    obtain ⟨n, hn, hi⟩ := not_bddAbove_iff.mp hr.not_bddAbove i
    exact ⟨n, hi.le, hn⟩
  have : NeBot (atTop ⊓ 𝓟 R) := frequently_iff_neBot.mp hn
  exact tendsto_nhds_unique h g

private theorem diag_join {c : ℝ}
    (h : Tendsto (fun k ↦ M k k) (atTop ⊓ 𝓟 R) (𝓝 c))
    (g : Tendsto (fun k ↦ M k k) (atTop ⊓ 𝓟 S) (𝓝 c)) :
    Tendsto (fun k ↦ M k k) (atTop ⊓ 𝓟 (R ∪ S)) (𝓝 c) := by
  rw [← sup_principal, inf_sup_left]
  exact h.sup g

private theorem diag_sub {c : ℝ}
    (h : Tendsto (fun k ↦ M k k) (atTop ⊓ 𝓟 S) (𝓝 c)) (hr : R ⊆ S) :
    Tendsto (fun k ↦ M k k) (atTop ⊓ 𝓟 R) (𝓝 c) :=
  h.mono_left (inf_le_inf_left _ (principal_mono.mpr hr))

/-- Thin out the selected pairs that touch countably many exceptional branches. -/
theorem control_of_pairs {X : Type} (B : X → Set ℕ) (hB : ∀ x, (B x).Infinite)
    {A : Set (Set ℕ)} (p : A → X × X)
    (hd : Pairwise fun a b ↦ Disjoint (vertices (p a)) (vertices (p b)))
    (hb : ∀ a : A, a.val ⊆ B (p a).1 ∪ B (p a).2)
    (s : Set X) (hs : s.Countable) (x : X) (hx : x ∉ s)
    (hg : ∀ u ∉ s, ∀ v ∉ s, Good M (B u ∪ B v)) : Controls A M := by
  have h1 : Injective (fun a ↦ (p a).1) := by
    intro a b e
    exact Classical.byContradiction fun hn ↦ disjoint_iff_forall_ne.mp (hd hn)
      (show (p a).1 ∈ vertices (p a) by simp [vertices])
      (show (p b).1 ∈ vertices (p b) by simp [vertices]) e
  have h2 : Injective (fun a ↦ (p a).2) := by
    intro a b e
    exact Classical.byContradiction fun hn ↦ disjoint_iff_forall_ne.mp (hd hn)
      (show (p a).2 ∈ vertices (p a) by simp [vertices])
      (show (p b).2 ∈ vertices (p b) by simp [vertices]) e
  obtain ⟨c, hc⟩ := (hg x hx x hx).1
  have hv (v : X) (hv : v ∉ s) :
      Tendsto (fun k ↦ M k k) (atTop ⊓ 𝓟 (B v)) (𝓝 c) := by
    obtain ⟨d, hd⟩ := (hg x hx v hv).1
    have he : c = d := diag_eq (hB x) (diag_sub hc subset_union_left)
      (diag_sub hd subset_union_left)
    exact he.symm ▸ diag_sub hd subset_union_right
  have ht (u : X) (hu : u ∉ s) (v : X) (hv : v ∉ s) : Tails M (B u) (B v) :=
    tails_mono (hg u hu v hv).2 subset_union_left subset_union_right
  refine ⟨c, _, (hs.preimage h1).union (hs.preimage h2), fun a ha ↦ ?_⟩
  have ha₁ : (p a).1 ∉ s := fun h ↦ ha (Or.inl h)
  have ha₂ : (p a).2 ∉ s := fun h ↦ ha (Or.inr h)
  refine ⟨diag_sub (diag_join (hv _ ha₁) (hv _ ha₂)) (hb a), fun b h ↦ ?_⟩
  have hb₁ : (p b).1 ∉ s := fun e ↦ h (Or.inl e)
  have hb₂ : (p b).2 ∉ s := fun e ↦ h (Or.inr e)
  exact tails_mono (tails_rows (tails_cols (ht _ ha₁ _ hb₁) (ht _ ha₁ _ hb₂))
    (tails_cols (ht _ ha₂ _ hb₁) (ht _ ha₂ _ hb₂))) (hb a) (hb b)

end TopologyByExample.OpenProblems.Solutions.TbeOp0752
