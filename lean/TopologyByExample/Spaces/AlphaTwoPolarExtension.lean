/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.AlphaTwoPolarPair

/-!
# An extension splitting the scheduled set

Split an infinite reserve into three pieces. Give one to each side of
the gap, leave one unused, and follow a separator of all earlier layers
outside the reserve.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

@[expose] public noncomputable section

open Set Filter Function Topology

namespace TopologyByExample.Alpha.PolarGap

open TwoSidedGap

namespace Recursion

theorem split {P : Set ℕ} (h : P.Infinite) :
    ∃ R : Pair, (∀ s, R s ⊆ P) ∧ (∀ s, (R s).Infinite) ∧
      Disjoint (R false) (R true) ∧ (P \ used R).Infinite := by
  let e := h.natEmbedding P
  let r (i : ℕ) := range fun n ↦ (e (3*n+i)).val
  have hs (i) : r i ⊆ P := by
    rintro _ ⟨n,rfl⟩
    exact (e _).property
  have hi (i) : (r i).Infinite := by
    refine infinite_range_of_injective ?_
    intro m n he
    have : 3*m+i = 3*n+i := e.injective (Subtype.ext he)
    omega
  have hd (i j : ℕ) (hij : i < j) (hj : j < 3) : Disjoint (r i) (r j) := by
    rw [disjoint_left]
    rintro _ ⟨n,rfl⟩ ⟨m,he⟩
    have : 3*m+j = 3*n+i := e.injective (Subtype.ext he)
    omega
  let R : Pair := fun s ↦ r (if s then 1 else 0)
  refine ⟨R,fun _ ↦ hs _,fun _ ↦ hi _,hd 0 1 (by decide) (by decide),?_⟩
  refine (hi 2).mono fun n hn ↦ ⟨hs _ hn,?_⟩
  rintro (h | h)
  · exact disjoint_left.mp (hd 0 2 (by decide) (by decide)) h hn
  · exact disjoint_left.mp (hd 1 2 (by decide) (by decide)) h hn

/-- Conditions on a new pair given the earlier layers and one test set. -/
structure Step {ι : Type} (f : ι → Pair) (D : Set ℕ) (p : Pair) : Prop where
  mono : ∀ i s, (f i s \ p s).Finite
  strict : ∀ i s, (p s \ f i s).Infinite
  sep : Disjoint (p false) (p true)
  room : (used p)ᶜ.Infinite
  hits : Available f D → ∀ s, (D ∩ p s).Infinite

theorem step {ι : Type} [LinearOrder ι] [Countable ι] {f : ι → Pair} (h : Chain f)
    (D : Set ℕ) : ∃ p, Step f D p := by
  obtain ⟨P,hP,hu,hD⟩ := h.reserve D
  obtain ⟨R,hr,hi,hd,ho⟩ := split hP
  obtain ⟨V,hv,he⟩ := h.separate
  let p : Pair := fun s ↦ (V s \ P) ∪ R s
  have hs (s) (q : Pair) : q s ⊆ used q := by
    cases s
    · exact subset_union_left
    · exact subset_union_right
  refine ⟨p,?_,?_,?_,?_,?_⟩
  · intro i s
    refine ((he i s).union (hu i)).subset ?_
    intro n hn
    by_cases hx : n ∈ P
    · exact .inr ⟨hx,hs _ _ hn.1⟩
    · exact .inl ⟨hn.1,fun hv ↦ hn.2 (.inl ⟨hv,hx⟩)⟩
  · intro i s
    refine ((hi s).sdiff (hu i)).mono ?_
    intro n hn
    exact ⟨.inr hn.1,fun hu ↦ hn.2 ⟨hr s hn.1,hs _ _ hu⟩⟩
  · rw [disjoint_left]
    rintro n (hx | hx) (hy | hy)
    · exact disjoint_left.mp hv hx.1 hy.1
    · exact hx.2 (hr _ hy)
    · exact hy.2 (hr _ hx)
    · exact disjoint_left.mp hd hx hy
  · refine ho.mono ?_
    rintro n ⟨hn,hh⟩ ((hx | hx) | (hx | hx))
    · exact hx.2 hn
    · exact hh (.inl hx)
    · exact hx.2 hn
    · exact hh (.inr hx)
  · exact fun ha s ↦ (hi s).mono fun _ hx ↦ ⟨hD ha (hr _ hx),.inr hx⟩

end Recursion

end TopologyByExample.Alpha.PolarGap
