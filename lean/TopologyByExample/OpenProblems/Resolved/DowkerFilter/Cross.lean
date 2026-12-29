/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.OpenProblems.Resolved.DowkerFilter.Local
public import TopologyByExample.OpenProblems.Resolved.DowkerFilter.Trim

/-!
# Finding a pair meeting both lists

Close a small set of labels under the exceptional labels attached to
blocks for its finite subsets. Pick the second vertex outside all the
exceptional sets of vertices for these blocks. The old part of its finite
list determines which block supplies the first vertex.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

namespace TopologyByExample.Forcing.DowkerFilter

open Set Function Cardinal

open Filter

variable {I S T : Type} {R : I × S → S → Prop}

private theorem small_choices {A : Set T} (ha : #A ≤ ℵ₁) :
    #{Q : Finset T | (Q : Set T) ⊆ A} ≤ ℵ₁ := by
  classical
  have hf : #(Finset A) ≤ ℵ₁ := by
    cases finite_or_infinite A with
    | inl h => exact Cardinal.mk_le_aleph0.trans (aleph0_le_aleph _)
    | inr h => rwa [mk_finset_of_infinite]
  let g (P : Finset A) := P.image Subtype.val
  refine (Cardinal.mk_le_mk_of_subset (t := range g) ?_).trans (mk_range_le.trans hf)
  intro Q hQ
  refine ⟨Q.subtype (· ∈ A), ?_⟩
  ext x
  simp only [g, Finset.mem_image]
  exact ⟨fun ⟨_, h, he⟩ ↦ he ▸ (Finset.mem_subtype.mp h), fun h ↦
    ⟨⟨x, hQ h⟩, Finset.mem_subtype.mpr h, rfl⟩⟩

private theorem close (L : Finset T → Set T) (hL : ∀ Q, #(L Q) ≤ ℵ₁) :
    ∃ A : Set T, #A ≤ ℵ₁ ∧ ∀ Q : Finset T, (Q : Set T) ⊆ A → L Q ⊆ A := by
  let step (B : Set T) := B ∪ ⋃ Q ∈ {Q : Finset T | (Q : Set T) ⊆ B}, L Q
  let A (n : ℕ) := step^[n] ∅
  have hs (n) : A (n + 1) = step (A n) := iterate_succ_apply' ..
  have hm : Monotone A :=
    monotone_nat_of_le_succ fun n ↦ by rw [hs]; exact subset_union_left
  have hb (n) : #(A n) ≤ ℵ₁ := by
    induction n with
    | zero => exact small_countable countable_empty
    | succ n ih =>
      rw [hs]
      exact small_union ih (small_biUnion (small_choices ih) fun _ _ ↦ hL _)
  refine ⟨⋃ n, A n, small_iUnion (mk_le_aleph0.trans (aleph0_le_aleph _)) hb, ?_⟩
  intro Q hQ
  have hev : ∀ᶠ n in atTop, ∀ i ∈ Q, i ∈ A n := by
    refine (eventually_all_finset Q).mpr fun i hi ↦ ?_
    obtain ⟨k, hk⟩ := mem_iUnion.mp (hQ hi)
    exact (eventually_ge_atTop k).mono fun _ hle ↦ hm hle hk
  obtain ⟨n, hn⟩ := hev.exists
  refine Set.Subset.trans ?_ (subset_iUnion A (n + 1))
  rw [hs]
  exact fun _ h ↦ .inr (mem_biUnion (show Q ∈ {Q : Finset T | (Q : Set T) ⊆ A n}
    from fun _ hi ↦ hn _ hi) h)

theorem Rich.pair (hr : Rich R) (c : I → Set S) (f : S → Finset (I × S)) :
    ∃ x y : S, x ≠ y ∧ (∀ l ∈ f x, Accept R c l y) ∧ ∀ l ∈ f y, Accept R c l x := by
  classical
  obtain ⟨A, ha, H, hf, hn, hok⟩ := trim hr.positive c f
  choose L Z hL hZ hp using fun Q : Finset (I × S) ↦ hr.block ha hf hn Q.finite_toSet
  obtain ⟨D, hd, hD⟩ := close L hL
  obtain ⟨y, hy, hy', -⟩ := ha ∅ countable_empty _
    (small_biUnion (small_choices hd) (f := Z) fun Q _ ↦ hZ Q)
  let Q := ((hf y).subset (inter_subset_left (t := D))).toFinset
  have he : (Q : Set (I × S)) = H y ∩ D := Set.Finite.coe_toFinset _
  have hQ : (Q : Set (I × S)) ⊆ D := he ▸ inter_subset_right
  have hyz : y ∉ Z Q := fun hz ↦ hy' (mem_biUnion hQ hz)
  have hsub : H y ∩ L Q ⊆ (Q : Set (I × S)) := by
    rw [he]
    exact inter_subset_inter_right _ (hD Q hQ)
  obtain ⟨x, hx, hxy, hm, hm'⟩ := hp Q y hyz hsub
  exact ⟨x, y, hxy, hok x hx y hy hm, hok y hy x hx hm'⟩

end TopologyByExample.Forcing.DowkerFilter
