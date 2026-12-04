/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.CompleteBiconnectedCompactGraphFusion
public import TopologyByExample.Theorems.MillerStripGraphs

/-!
# Dense-trace graphs with finite obstacle intersections

A countable basis turns the sequence of interpolation requirements into
density. Singleton obstacles additionally avoid a disjoint countable set.
The graphs can be confined to any open strip where the prescribed set is dense.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public section
noncomputable section

open Set Topology TopologicalSpace

namespace TopologyByExample.MillerGraphs

variable {X : Type*} [MetricSpace X] [CompactSpace X] [ZeroDimensionalSpace X]
    [SecondCountableTopology X] [Nonempty X]

/-- A continuous graph with dense prescribed trace meets each thin closed obstacle finitely. -/
theorem exists_dense_compact_graph (T : Set (X × ℝ)) (hT : Dense T)
    (E : ℕ → Set (X × ℝ)) (hE : ∀ j, IsClosed (E j))
    (hthin : ∀ j (x : X), IsNowhereDense {y : ℝ | (x, y) ∈ E j})
    (f : C(X, ℝ)) {ε : ℝ} (hε : 0 < ε) :
    ∃ g : C(X, ℝ), dist g f < ε ∧
      (∀ j, ∃ F : Finset (X × ℝ), (∀ p ∈ F, p ∈ T) ∧
        ∀ x, (x, g x) ∈ E j → (x, g x) ∈ F) ∧
      Dense {x | (x, g x) ∈ T} := by
  classical
  obtain ⟨B, hBc, hBempty, hBbasis⟩ := exists_countable_basis X
  have hBne : B.Nonempty := by
    obtain ⟨x⟩ := ‹Nonempty X›
    obtain ⟨V, hVB, _, _⟩ := hBbasis.exists_subset_of_mem_open (mem_univ x) isOpen_univ
    exact ⟨V, hVB⟩
  obtain ⟨U, hU⟩ := hBc.exists_eq_range hBne
  have hUB (n : ℕ) : U n ∈ B := hU ▸ mem_range_self n
  obtain ⟨g, hg, hfinite, hhit⟩ := exists_compact_graph_of_sequences T hT E hE hthin U
    (fun n ↦ hBbasis.isOpen (hUB n))
    (fun n ↦ Set.ne_empty_iff_nonempty.mp (fun he ↦ hBempty (he ▸ hUB n))) f hε
  refine ⟨g, hg, hfinite, hBbasis.dense_iff.mpr ?_⟩
  intro V hVB _
  obtain ⟨n, rfl⟩ := hU ▸ hVB
  obtain ⟨x, hxU, hxT⟩ := hhit n
  exact ⟨x, hxU, hxT⟩

/-- Singleton obstacles add avoidance of a nonempty disjoint countable set. -/
theorem exists_dense_compact_graph_avoiding (T H : Set (X × ℝ)) (hT : Dense T)
    (hH : H.Countable) (hHne : H.Nonempty) (hdis : Disjoint H T)
    (E : ℕ → Set (X × ℝ)) (hE : ∀ j, IsClosed (E j))
    (hthin : ∀ j (x : X), IsNowhereDense {y : ℝ | (x, y) ∈ E j})
    (f : C(X, ℝ)) {ε : ℝ} (hε : 0 < ε) :
    ∃ g : C(X, ℝ), dist g f < ε ∧ (∀ p ∈ H, g p.1 ≠ p.2) ∧
      (∀ j, ∃ F : Finset (X × ℝ), (∀ p ∈ F, p ∈ T) ∧
        ∀ x, (x, g x) ∈ E j → (x, g x) ∈ F) ∧
      Dense {x | (x, g x) ∈ T} := by
  classical
  obtain ⟨q, hq⟩ := hH.exists_eq_range hHne
  let A (n : ℕ) := E (Nat.unpair n).1 ∪ {q (Nat.unpair n).2}
  have hAc (n : ℕ) : IsClosed (A n) := (hE _).union isClosed_singleton
  have hAt (n : ℕ) (x : X) : IsNowhereDense {y : ℝ | (x, y) ∈ A n} := by
    have hs : IsNowhereDense ({(q (Nat.unpair n).2).2} : Set ℝ) := by
      simp [IsNowhereDense]
    have hh : IsNowhereDense {y : ℝ | (x, y) ∈ ({q (Nat.unpair n).2} : Set (X × ℝ))} :=
      hs.mono fun y hy ↦ congrArg Prod.snd hy
    exact (hthin _ x).union hh
  obtain ⟨g, hgf, hfinite, hdense⟩ := exists_dense_compact_graph T hT A hAc hAt f hε
  refine ⟨g, hgf, ?_, ?_, hdense⟩
  · intro p hp he
    obtain ⟨n, rfl⟩ := hq ▸ hp
    obtain ⟨F, hFT, hFG⟩ := hfinite (Nat.pair 0 n)
    have hm : ((q n).1, g (q n).1) ∈ A (Nat.pair 0 n) := by
      simp only [A, Nat.unpair_pair, he, Prod.eta, mem_union, mem_singleton_iff]
      exact Or.inr trivial
    have hqt := hFT _ (hFG _ hm)
    rw [he] at hqt
    exact hdis.notMem_of_mem_left (hq ▸ mem_range_self n) hqt
  · intro j
    obtain ⟨F, hFT, hFG⟩ := hfinite (Nat.pair j 0)
    refine ⟨F, hFT, fun x hx ↦ hFG x ?_⟩
    exact Or.inl (by simpa only [Nat.unpair_pair] using hx)

/-- A graph inside an open strip avoids a countable set and has finite obstacle intersections. -/
theorem exists_compact_graph_in_strip (T H : Set (X × ℝ)) (hTc : T.Countable)
    (hH : H.Countable) (hdis : Disjoint H T)
    (E : ℕ → Set (X × ℝ)) (hE : ∀ j, IsClosed (E j))
    (hthin : ∀ j (x : X), IsNowhereDense {y : ℝ | (x, y) ∈ E j})
    {a b : ℝ} (hab : a < b)
    (hT : {p : X × ℝ | p.2 ∈ Ioo a b} ⊆ closure T) :
    ∃ g : C(X, ℝ), (∀ x, g x ∈ Ioo a b) ∧ (∀ p ∈ H, g p.1 ≠ p.2) ∧
      (∀ j, (E j ∩ range (fun x ↦ (x, g x))).Finite ∧
        E j ∩ range (fun x ↦ (x, g x)) ⊆ T) ∧ Dense {x | (x, g x) ∈ T} := by
  classical
  let S : Set (X × ℝ) := {p | p.2 ∈ Ioo a b}
  let D : Set (X × ℝ) := T ∪ Sᶜ
  have hD : Dense D := by
    intro p
    by_cases hp : p ∈ S
    · exact closure_mono subset_union_left (hT hp)
    · exact subset_closure (Or.inr hp)
  obtain ⟨p, hpS, hpT⟩ := exists_strip_point_notMem hTc hab
  let K : Set (X × ℝ) := insert p (H ∩ S)
  have hKc : K.Countable := (hH.mono inter_subset_left).insert p
  have hKD : Disjoint K D := by
    apply disjoint_left.mpr
    intro z hz hzD
    have hzS : z ∈ S := by
      rcases hz with rfl | hz
      · exact hpS
      · exact hz.2
    have hzT : z ∉ T := by
      rcases hz with rfl | hz
      · exact hpT
      · exact hdis.notMem_of_mem_left hz.1
    exact hzD.elim hzT (fun h ↦ h hzS)
  let f : C(X, ℝ) := ContinuousMap.const X ((a + b) / 2)
  obtain ⟨g, hgf, havoid, hfinite, hdense⟩ := exists_dense_compact_graph_avoiding D K hD
    hKc (insert_nonempty _ _) hKD E hE hthin f (show 0 < (b - a) / 4 by linarith)
  have hgS (x : X) : g x ∈ Ioo a b := by
    have hx := (ContinuousMap.dist_apply_le_dist x).trans_lt hgf
    change dist (g x) ((a + b) / 2) < (b - a) / 4 at hx
    rw [Real.dist_eq, abs_lt] at hx
    constructor <;> linarith [hx.1, hx.2]
  refine ⟨g, hgS, ?_, ?_, ?_⟩
  · intro z hz he
    have hzS : z ∈ S := by change z.2 ∈ Ioo a b; rw [← he]; exact hgS z.1
    exact havoid z (mem_insert_of_mem _ ⟨hz, hzS⟩) he
  · intro j
    obtain ⟨F, hFD, hFG⟩ := hfinite j
    have hsub : E j ∩ range (fun x ↦ (x, g x)) ⊆ (F : Set (X × ℝ)) := by
      rintro _ ⟨hx, x, rfl⟩
      exact hFG x hx
    refine ⟨F.finite_toSet.subset hsub, ?_⟩
    rintro z ⟨hz, x, rfl⟩
    exact (hFD _ (hFG x hz)).resolve_right (fun h ↦ h (hgS x))
  · apply hdense.mono
    intro x hx
    exact hx.resolve_right (fun h ↦ h (hgS x))

end TopologyByExample.MillerGraphs
