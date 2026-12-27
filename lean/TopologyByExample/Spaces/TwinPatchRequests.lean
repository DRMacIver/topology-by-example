/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.TwinPatchLocal

/-!
# Countable tests for paired limits

A request consists of countably many lists of labelled points. If
there are uncountably many common code limits, two selections should
converge to different twins with a common limit of their labels.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

@[expose] public noncomputable section

namespace TopologyByExample.TwinPatches

open Set Topology Filter TopologicalSpace

/-- In each row the entries are points and binary labels. -/
abbrev Request := ℕ → ℕ → Point × Code

namespace Request

/-- The Cantor points in the closure of every row projection. -/
def target (r : Request) : Set Code :=
  ⋂ n : ℕ, closure (range (fun i ↦ (r n i).1.1))

theorem closed (r : Request) : IsClosed (target r) := isClosed_iInter fun _ ↦ isClosed_closure

end Request

namespace System

variable (M : System)

/-- Both twins are approached by entries from successively later rows,
and the corresponding labels converge to the same point. -/
def Matches (r : Request) (a : Code) : Prop :=
  ∃ t : Code, ∀ b : Bool, ∃ k i : ℕ → ℕ,
    (∀ n, n ≤ k n) ∧ (∀ n, (r (k n) (i n)).1.1 ≠ a) ∧
    Tendsto (fun n ↦ M.point (r (k n) (i n)).1) atTop (𝓝 (M.point (a, b))) ∧
    Tendsto (fun n ↦ (r (k n) (i n)).2) atTop (𝓝 t)

/-- Every request having uncountably many common code limits is fulfilled. -/
def Rich : Prop := ∀ r : Request, ¬r.target.Countable → ∃ a, M.Matches r a

theorem sample {A : Set M.Space} (h : A.Nonempty) :
    ∃ f : ℕ → M.Space, (∀ i, f i ∈ A) ∧ M.code '' A ⊆ closure (range (M.code ∘ f)) := by
  let B := M.code '' A
  have : Nonempty B := (h.image M.code).to_subtype
  obtain ⟨u, hu⟩ := exists_dense_seq B
  choose f hf he using fun i ↦ show ∃ x ∈ A, M.code x = (u i).val from (u i).property
  refine ⟨f, hf, ?_⟩
  intro y hy
  have ht : (⟨y, hy⟩ : B) ∈ closure (range u) := hu _
  refine map_mem_closure continuous_subtypeVal ht ?_
  rintro _ ⟨i, rfl⟩
  exact ⟨i, he i⟩

theorem small_preimage {B : Set Code} (h : B.Countable) : (M.code ⁻¹' B).Countable := by
  refine ((h.prod (countable_univ : (univ : Set Bool).Countable)).image M.point).mono ?_
  intro p hp
  exact ⟨p.val, ⟨hp, mem_univ _⟩, rfl⟩

end System

namespace System

variable {M : System}

theorem Rich.sequences (h : M.Rich) {A : ℕ → Set M.Space} (ha : Antitone A)
    (hu : ¬(⋂ n, closure (M.code '' A n)).Countable) (c : M.Space → Code) :
    ∃ a t : Code, ∀ b : Bool, ∃ x : ℕ → M.Space,
      (∀ n, x n ∈ A n) ∧ (∀ n, M.code (x n) ≠ a) ∧
      Tendsto x atTop (𝓝 (M.point (a, b))) ∧ Tendsto (c ∘ x) atTop (𝓝 t) := by
  have hne (n : ℕ) : (A n).Nonempty := by
    by_contra hn
    apply hu
    apply Countable.mono (iInter_subset _ n)
    simp [not_nonempty_iff_eq_empty.mp hn]
  choose f hf hd using fun n ↦ M.sample (hne n)
  let r : Request := fun n i ↦ ((f n i).val, c (f n i))
  have hh : ¬r.target.Countable := by
    refine fun he ↦ hu (he.mono (iInter_mono fun n ↦ ?_))
    exact closure_minimal (hd n) isClosed_closure
  obtain ⟨a, t, hq⟩ := h r hh
  refine ⟨a, t, fun b ↦ ?_⟩
  obtain ⟨k, i, hk, hn, he, hl⟩ := hq b
  exact ⟨fun n ↦ f (k n) (i n), fun n ↦ ha (hk n) (hf _ _), hn, he, hl⟩

end System

end TopologyByExample.TwinPatches
