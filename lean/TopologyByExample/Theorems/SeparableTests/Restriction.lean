/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.AlphaDichotomy.Generic
public import TopologyByExample.Theorems.HereditaryCovering

/-!
# Countable tests in hereditarily separable spaces under PFA

If countably many small closed sets cannot cover a set, a countable
family of tests detects neighbourhoods on a still uncovered subset.
Otherwise a proper forcing produces a set contradicting hereditary
separability.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public section

namespace TopologyByExample.SeparableTests

open Set Topology

universe u

variable {X : Type u} [TopologicalSpace X]

open AlphaDichotomy

/-- A neighbourhood cannot meet just finitely many points of every
countable sample at a point outside that sample. -/
theorem frequent [HereditarilySeparableSpace X] (Y : Set X) :
    ∃ T ⊆ Y, T.Countable ∧ ∀ x ∈ Y \ T, ∀ V : Set X, IsOpen V → x ∈ V →
      (T ∩ V).Infinite := by
  choose S hs hc he using fun A : Set X ↦
    HereditarilySeparableSpace.exists_countable_subset_closure (Y \ A)
  let f : ℕ → Set X := Nat.rec ∅ fun _ T ↦ T ∪ S T
  have hm : Monotone f := monotone_nat_of_le_succ fun _ ↦ subset_union_left
  let T := ⋃ n, S (f n)
  refine ⟨T, iUnion_subset fun n ↦ (hs _).trans sdiff_subset,
    countable_iUnion fun n ↦ hc (f n), ?_⟩
  intro x hx V hv hxv
  have ho (n : ℕ) : x ∉ f n := by
    induction n with
    | zero => exact notMem_empty _
    | succ n ih => exact fun h ↦ h.elim ih (fun h ↦ hx.2 (mem_iUnion.mpr ⟨n, h⟩))
  choose b hb hv' using fun n ↦ mem_closure_iff.mp
    (he (f n) ⟨hx.1, ho n⟩) V hv hxv
  have hne {m n} (h : m < n) : b m ≠ b n := by
    intro e
    have H : b m ∈ f (m + 1) := Or.inr (hv' m)
    exact (hs _ (hv' n)).2 (e ▸ hm h H)
  have hi : Function.Injective b := fun i j h ↦
    (lt_trichotomy i j).resolve_left (fun e ↦ hne e h) |>.resolve_right fun e ↦ hne e h.symm
  exact (infinite_range_of_injective hi).mono (range_subset_iff.mpr fun n ↦
    ⟨mem_iUnion.mpr ⟨n, hv' n⟩, hb n⟩)

/-- The set cannot be covered by countably many sets with small closure. -/
def Large (J : Set X → Prop) (T : Set X) : Prop :=
  ∀ F : Set (Set X), F.Countable → ∃ x ∈ T, ∀ A ∈ F, J (closure A) → x ∉ A

variable [HereditarilySeparableSpace X] {J : Set X → Prop} {T : Set X}

/-- Some countably many tests are almost contained in arbitrary neighbourhoods
on a large set, where the test chosen can depend on the neighbourhood. -/
theorem restrict (hp : SetTheory.PFAFor.{u}) (hone : ∀ x, J (closure {x}))
    (hmono : Antitone J) (ht : Large J T) :
    ∃ F : Set (Set X), F.Countable ∧ (∀ A ∈ F, A ⊆ T ∧ ¬ J (closure A)) ∧
      Large J {x ∈ T | ∀ V : Set X, IsOpen V → x ∈ V → ∃ A ∈ F, J (closure (A \ V))} := by
  classical
  by_contra! h
  let small (A : Set X) := J (closure (A ∩ T))
  let good (A : Set X) := A ⊆ T ∧ ¬ J (closure A)
  let valid (x : X) (B : Set X) := ∃ V : Set X, IsOpen V ∧ x ∈ V ∧ B = Vᶜ
  have solve (F : Set (Set X)) (hf : F.Countable) :
      ∃ x B, valid x B ∧ (∀ A ∈ F, small A → x ∉ A) ∧
        (∀ A ∈ F, good A → good (A ∩ B)) := by
    let E := {A ∈ F | good A}
    have he : E.Countable := hf.mono fun _ ha ↦ ha.1
    have hn : ¬ Large J {x ∈ T | ∀ V : Set X, IsOpen V → x ∈ V →
        ∃ A ∈ E, J (closure (A \ V))} := h E he fun _ ha ↦ ha.2
    unfold Large at hn
    push Not at hn
    obtain ⟨G, hg, hg'⟩ := hn
    obtain ⟨x, hx, hxf⟩ := ht (G ∪ (fun A ↦ A ∩ T) '' F) (hg.union (hf.image _))
    have hnv : ¬ ∀ V : Set X, IsOpen V → x ∈ V → ∃ A ∈ E, J (closure (A \ V)) := by
      intro hv
      obtain ⟨A, ha, hj, hm⟩ := hg' x ⟨hx, hv⟩
      exact hxf A (Or.inl ha) hj hm
    push Not at hnv
    obtain ⟨V, hv, hxv, ha⟩ := hnv
    refine ⟨x, Vᶜ, ⟨V, hv, hxv, rfl⟩, fun A hA hs hxA ↦
      hxf _ (Or.inr (mem_image_of_mem _ hA)) hs ⟨hxA, hx⟩, ?_⟩
    exact fun A hfA hgA ↦ ⟨inter_subset_left.trans hgA.1, ha A ⟨hfA, hgA⟩⟩
  let D : System X := {
    small, good, valid, solve
    one := fun x ↦ hmono (closure_mono inter_subset_left) (hone x)
    nonempty := by
      intro A ha
      obtain ⟨x, -, -⟩ := ht ∅ countable_empty
      by_contra! he
      exact ha.2 (hmono (closure_mono (he ▸ empty_subset _)) (hone x))
    pick := by
      intro A ha
      obtain ⟨B, hb, hc, hd⟩ :=
        HereditarilySeparableSpace.exists_countable_subset_closure (A ∩ T)
      exact ⟨B, hb.trans inter_subset_left, hc, hb.trans inter_subset_right,
        fun hB ↦ ha (hmono (closure_minimal hd isClosed_closure) hB)⟩
  }
  obtain ⟨G, hg⟩ := D.generic hp
  obtain ⟨S, hs, hc, he⟩ := frequent (System.points G)
  obtain ⟨x, hx, hn, B, ⟨V, hv, hxv, rfl⟩, hf⟩ := System.bound hg _ hs hc
  exact he x ⟨hx, hn⟩ V hv hxv (hf.subset fun _ h ↦ ⟨h.1, fun hn ↦ hn h.2⟩)

end TopologyByExample.SeparableTests
