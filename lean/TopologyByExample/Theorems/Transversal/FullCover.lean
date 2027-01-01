/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.Transversal.Submatrix
public import TopologyByExample.Theorems.Transversal.Embedding
import all TopologyByExample.Theorems.Transversal.Tests
import all TopologyByExample.Theorems.AlphaBreaks
import all TopologyByExample.Theorems.AlphaRowIdeals
import all TopologyByExample.Theorems.AlphaProperties

/-!
# Passing the full dichotomy through countable covers

Suppose every converging subset of the support is almost contained in
some piece. One piece must contain a tail of almost every row under
the full selection hypothesis. Otherwise a single convergent set
escapes all pieces simultaneously.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

public section

open Set Function Topology

namespace TopologyByExample.Alpha

open Transversal

variable {X : Type*} [TopologicalSpace X] {x : X} {s : ℕ → Set X}

variable {D : Set X} {K : ℕ → Set X}

/-- A countable family absorbing convergent subsets, modulo finite sets. -/
def Transversal.AbsorbsOn (x : X) (D : Set X) (K : ℕ → Set X) : Prop :=
  ∀ A ⊆ D, Converges x A → ∃ n, (A \ K n).Finite

/-- A countable cover captures almost every row cofinitely in one piece. -/
theorem Transversal.HasFull.capture (ht : HasFull x s) (hs : Rows x s)
    (hd : Pairwise (Disjoint on s)) (her : ∀ i, s i ⊆ D) (hc : AbsorbsOn x D K) :
    ∃ n, {i | (s i \ K n).Infinite}.Finite := by
  by_contra! hn
  obtain ⟨A, ha, hl, he⟩ := ht.simultaneous hs hd (fun n ↦ (K n)ᶜ) fun n ↦ hn n
  obtain ⟨n, hfin⟩ := hc A (ha.trans (iUnion_subset her)) hl
  exact he n hfin

/-- Transfer to the space at x, with a cover adapted to each countable
support. Only the full dichotomy at x in each piece is needed. -/
theorem fullAt_of_cover
    (h : ∀ D : Set X, D.Countable → x ∈ D → ∃ K : ℕ → Set X, AbsorbsOn x D K ∧
      ∀ n, ∃ hx : x ∈ K n, FullAt (⟨x, hx⟩ : K n)) :
    FullAt x := by
  intro s hs hd ht
  obtain ⟨K, hc, hk⟩ := h _ ((countable_iUnion fun i ↦ (hs i).1).insert x) (mem_insert _ _)
  obtain ⟨n, hf⟩ := HasFull.capture ht hs hd
    (fun i ↦ (subset_iUnion s i).trans (subset_insert _ _)) hc
  obtain ⟨hx, hp⟩ := hk n
  let e := (infinite_univ.sdiff hf).natEmbedding _
  let f : ℕ → ℕ := fun i ↦ e i
  have hin : Injective f := Subtype.val_injective.comp e.injective
  have ht' (i) : (s (f i) \ K n).Finite := not_infinite.mp (e i).property.2
  let r i := s (f i) ∩ K n
  have hr (i) : r i ⊆ s (f i) := inter_subset_left
  have hrows : Rows x r := fun i ↦ ⟨(hs _).1.mono (hr i),
    (hs _).2.1.inter_of_finite_sdiff (ht' i), (hs _).2.2.subset (hr i)⟩
  obtain ⟨A, ha, hm⟩ := hp.on_matrix hrows
    (fun i j hij ↦ (hd (hin.ne hij)).mono (hr i) (hr j)) IsEmbedding.subtypeVal rfl
    (fun _ z hz ↦ ⟨⟨z, hz.2⟩, rfl⟩) (HasFull.reindex ht hs hin hr)
  simp only [Captures] at hm
  refine ⟨A, ha, (hm.image hin.injOn).mono ?_⟩
  rintro _ ⟨i, hi, rfl⟩
  refine ((ht' i).union hi).subset ?_
  intro z hz
  by_cases h : z ∈ K n
  · exact .inr ⟨⟨hz.1, h⟩, hz.2⟩
  exact .inl ⟨hz.1, h⟩

end TopologyByExample.Alpha
