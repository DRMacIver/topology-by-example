/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.Transversal.Symmetric.Binary
import all TopologyByExample.Theorems.AlphaBreaks
import all TopologyByExample.Theorems.AlphaProperties
import all TopologyByExample.Theorems.AlphaInjection
import Mathlib.Data.Nat.Nth

/-!
# The five local α-properties on two pieces

For α₁ and α₂ apply the requirement to each piece separately wherever
the rows have infinite trace on that piece. For α₄ one piece containing
infinitely many infinite traces suffices. The two other properties
follow from the binary results for the transversal dichotomies.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

public section

open Set Function

namespace TopologyByExample.Alpha

variable {X Y Z : Type*} [TopologicalSpace X] [TopologicalSpace Y] [TopologicalSpace Z]
    {x : X} {y : Y} {z : Z} {f : X → Z} {g : Y → Z} {s : ℕ → Set Z}

/-- The requirements on traces, ignoring finite traces where appropriate. -/
private def OnTraces (t : ℕ → Set X) (A : Set X) : Kind → Prop
  | .one => ∀ i, (t i \ A).Finite
  | .two => ∀ i, (t i).Infinite → (t i ∩ A).Infinite
  | .four => {i | (t i).Infinite}.Infinite → Captures t A .four
  | _ => True

private theorem capture_traces {k : Kind} (h : Selects k x) (hi : Injective f)
    (hc : ∀ A, Converges z (f '' A) ↔ Converges x A)
    (hs : Rows z s) (hd : Pairwise (Disjoint on s)) :
    ∃ A, Converges x A ∧ OnTraces (fun i ↦ f ⁻¹' s i) A k := by
  let t i := f ⁻¹' s i
  let J := {i | (t i).Infinite}
  rcases J.finite_or_infinite with hJ | hJ
  · let A := f ⁻¹' (⋃ i ∈ J, s i)
    have ha : Converges x A :=
      (hc _).mp ((hs.finite_union hJ).subset (image_preimage_subset _ _))
    have hsub (i) (hin : (t i).Infinite) : t i ⊆ A :=
      fun _ hz ↦ mem_iUnion₂.mpr ⟨i, hin, hz⟩
    refine ⟨A, ha, ?_⟩
    cases k
    · intro i
      rcases (t i).finite_or_infinite with h' | h'
      · exact h'.sdiff
      exact finite_empty.subset fun _ hz ↦ (hz.2 (hsub i h' hz.1)).elim
    · trivial
    · exact fun i hin ↦ hin.mono (subset_inter Subset.rfl (hsub i hin))
    · trivial
    exact fun hin ↦ (hin hJ).elim
  let e := Nat.nth (fun i ↦ (t i).Infinite)
  have he : Injective e := Nat.nth_injective hJ
  have hr : Rows x (t ∘ e) := fun i ↦ ⟨(hs _).1.preimage hi, Nat.nth_mem_of_infinite hJ i,
    (hc _).mp ((hs _).2.2.subset (image_preimage_subset _ _))⟩
  obtain ⟨A, ha, hm⟩ := selects_iff_disjoint.mp h _ hr (fun _ _ hij ↦
    disjoint_left.mpr fun _ ha hb ↦ disjoint_left.mp (hd (he.ne hij)) ha hb)
  refine ⟨A, ha, ?_⟩
  cases k
  · intro i
    rcases (t i).finite_or_infinite with h' | h'
    · exact h'.sdiff
    obtain ⟨n, rfl⟩ : i ∈ range e := Nat.subset_range_nth h'
    exact hm n
  · trivial
  · intro i hin
    obtain ⟨n, rfl⟩ : i ∈ range e := Nat.subset_range_nth hin
    exact hm n
  · trivial
  intro _
  refine (hm.image he.injOn).mono ?_
  rintro _ ⟨_, ha, rfl⟩
  exact ha

private theorem selects_binary_core {k : Kind} (hh : k ≠ .half) (ht : k ≠ .three)
    (hi : Injective f) (hj : Injective g)
    (hf : ∀ A, Converges z (f '' A) ↔ Converges x A)
    (hg : ∀ B, Converges z (g '' B) ↔ Converges y B)
    (cover : ∀ p, p ∈ range f ∨ p ∈ range g) :
    Selects k z ↔ Selects k x ∧ Selects k y := by
  refine ⟨fun h ↦ ⟨h.restrict hi hf, h.restrict hj hg⟩, ?_⟩
  rintro ⟨hx, hy⟩
  apply selects_iff_disjoint.mpr
  intro s hs hd
  obtain ⟨A, ha, hA⟩ := capture_traces hx hi hf hs hd
  obtain ⟨B, hb, hB⟩ := capture_traces hy hj hg hs hd
  let C := f '' A ∪ g '' B
  have hsub (i) : f '' (f ⁻¹' s i ∩ A) ⊆ s i ∩ C := by
    rintro _ ⟨a, h, rfl⟩
    exact ⟨h.1, .inl (mem_image_of_mem f h.2)⟩
  have hsub' (i) : g '' (g ⁻¹' s i ∩ B) ⊆ s i ∩ C := by
    rintro _ ⟨b, h, rfl⟩
    exact ⟨h.1, .inr (mem_image_of_mem g h.2)⟩
  have hin (i) := infinite_trace_of_cover cover (hs i).2.1
  refine ⟨C, ((hf _).mpr ha).union ((hg _).mpr hb), ?_⟩
  cases k <;> simp only [OnTraces] at hA hB
  · intro i
    refine (((hA i).image f).union ((hB i).image g)).subset ?_
    intro p hp
    rcases cover p with ⟨a, rfl⟩ | ⟨b, rfl⟩
    · exact .inl ⟨a, ⟨hp.1, fun h ↦ hp.2 (.inl (mem_image_of_mem f h))⟩, rfl⟩
    exact .inr ⟨b, ⟨hp.1, fun h ↦ hp.2 (.inr (mem_image_of_mem g h))⟩, rfl⟩
  · exact (hh rfl).elim
  · intro i
    rcases hin i with h | h
    · exact ((hA i h).image hi.injOn).mono (hsub i)
    exact ((hB i h).image hj.injOn).mono (hsub' i)
  · exact (ht rfl).elim
  have hm : ({i | (f ⁻¹' s i).Infinite} ∪ {i | (g ⁻¹' s i).Infinite}).Infinite :=
    infinite_univ.mono fun i _ ↦ hin i
  rcases infinite_union.mp hm with h | h
  · exact (hA h).mono fun i h' ↦ (Set.Nonempty.image f h').mono (hsub i)
  exact (hB h).mono fun i h' ↦ (Set.Nonempty.image g h').mono (hsub' i)

/-- At two jointly covering injections that preserve and reflect convergence,
each local α-property holds precisely when it holds on both pieces. -/
theorem selects_iff_binary (hi : Injective f) (hj : Injective g)
    (hf : ∀ A, Converges z (f '' A) ↔ Converges x A)
    (hg : ∀ B, Converges z (g '' B) ↔ Converges y B)
    (cover : ∀ p, p ∈ range f ∨ p ∈ range g) (k : Kind) :
    Selects k z ↔ Selects k x ∧ Selects k y := by
  have h (k : Kind) (hh : k ≠ .half) (ht : k ≠ .three) :=
    selects_binary_core hh ht hi hj hf hg cover
  cases k
  · exact h .one (by nofun) (by nofun)
  · rw [half_iff_two_full, h .two (by nofun) (by nofun), fullAt_iff_binary hi hj hf hg cover,
      half_iff_two_full, half_iff_two_full]
    exact and_and_and_comm
  · exact h .two (by nofun) (by nofun)
  · rw [three_iff_four_partial, h .four (by nofun) (by nofun),
      partialAt_iff_binary hi hj hf hg cover, three_iff_four_partial, three_iff_four_partial]
    exact and_and_and_comm
  exact h .four (by nofun) (by nofun)

end TopologyByExample.Alpha
