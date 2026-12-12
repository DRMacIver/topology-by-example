/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.KannanHausdorff
public import Mathlib.Topology.Sequences
public import Mathlib.Order.Filter.Ultrafilter.Basic

/-!
# Local constancy on trees with incomparable ultrafilters

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public noncomputable section

open Set Filter Topology

namespace TopologyByExample.Kannan

open Space

/-- Only one child of y lies below a given proper descendant. -/
theorem unique_child {d e : D} {y z : Node} (h : d :: y <:+ z) (k : e :: y <:+ z) :
    d = e := by
  rcases List.suffix_or_suffix_of_suffix h k with h' | h'
  · exact (List.cons.inj (h'.eq_of_length rfl)).1
  exact (List.cons.inj (h'.eq_of_length rfl)).1.symm

/-- Read the first letter beyond a node in its layer. -/
def project (i : ℤ) (y : Node) (p : Space) : D :=
  Classical.epsilon fun d ↦ ∃ z, p = pt i z ∧ d :: y <:+ z

theorem project_eq {i : ℤ} {y z : Node} {d : D} (h : d :: y <:+ z) :
    project i y (pt i z) = d := by
  have hp : ∃ e : D, ∃ w, pt i z = pt i w ∧ e :: y <:+ w := ⟨d, z, rfl, h⟩
  obtain ⟨w, he, hw⟩ := Classical.epsilon_spec hp
  rw [← (pt.inj he).2] at hw
  exact unique_child hw h

/-- On its own layer every tree-open set is the trace of an open set. -/
theorem trace_open (i : ℤ) (A : Set Node) (ha : TreeOpen i A) :
    ∃ U : Set Space, IsOpen U ∧ ∀ x, pt i x ∈ U ↔ x ∈ A := by
  let U : Set Space := {p | match p with
    | pt j x => if j = i then x ∈ A else j % 2 = 1
    | _ => False}
  have hh (j : ℤ) (x : Node) : pt j x ∈ U ↔ if j = i then x ∈ A else j % 2 = 1 := Iff.rfl
  refine ⟨U, open_iff.mpr ⟨?_, ?_, False.elim, False.elim⟩, fun x ↦ by simp [hh]⟩
  · intro j x hx
    by_cases he : j = i
    · subst i
      simpa only [hh, ↓reduceIte] using ha x (by simpa only [hh, ↓reduceIte] using hx)
    exact Eventually.of_forall fun d ↦ by simpa [hh, he] using hx
  intro j hj x _ hx s
  have he : j = i := by
    by_contra hn
    simp [hh, hn, hj] at hx
  apply Eventually.of_forall
  intro b z _
  rw [hh]
  unfold adj
  split <;> split <;> omega

/-- Neighbourhoods in a layer may prescribe any large set of child letters. -/
theorem test_child (i : ℤ) (x : Node) {S : Set D} (hs : S ∈ u i x) :
    ∀ᶠ p in 𝓝 (pt i x), p ∈ layer i → p ≠ pt i x → project i x p ∈ S := by
  let A := insert x (flare x (· ∈ S))
  have ha : TreeOpen i A := by
    rintro y (hy | hy)
    · subst y
      exact (show ∀ᶠ d in (u i x : Filter D), d ∈ S from hs).mono
          fun d hd ↦ Or.inr ⟨d, hd, by rfl⟩
    exact ((flare_open i _ _ y hy)).mono fun _ h ↦ Or.inr h
  obtain ⟨U, ho, hU⟩ := trace_open _ _ ha
  filter_upwards [ho.mem_nhds ((hU x).mpr (mem_insert _ _))] with p hp
  rintro ⟨z, rfl⟩ hn
  rcases (hU _).mp hp with rfl | ⟨d, hd, h⟩
  · exact (hn rfl).elim
  rw [project_eq h]
  exact hd

/-- Along a tree's immediate children the assigned ultrafilter converges. -/
theorem child_tendsto (i : ℤ) (x : Node) :
    Tendsto (fun d ↦ pt i (d :: x)) (u i x : Filter D) (𝓝 (pt i x)) := by
  apply tendsto_nhds.mpr
  exact fun _ ho h ↦ (open_iff.mp ho).tree i x h

/-- A moved point whose nearby children map into the target layer has
ultrafilter-many children with exactly the same image. -/
theorem constant_children {f : Space → Space} (hf : Continuous f)
    {i j : ℤ} {x y : Node} (he : f (pt i x) = pt j y) (hn : pt i x ≠ pt j y)
    (h : ∀ᶠ d in (u i x : Filter D), f (pt i (d :: x)) ∈ layer j) :
    ∀ᶠ d in (u i x : Filter D), f (pt i (d :: x)) = pt j y := by
  by_contra ha
  have hb : ∀ᶠ d in (u i x : Filter D), f (pt i (d :: x)) ≠ pt j y :=
    Ultrafilter.compl_mem_iff_notMem.mpr ha
  apply u_ne hn (fun d ↦ project j y (f (pt i (d :: x))))
  apply Ultrafilter.eq_of_le
  intro S hs
  have ht := (hf.tendsto _).comp (child_tendsto i x)
  rw [he] at ht
  apply Ultrafilter.mem_map.mpr
  filter_upwards [h, hb, ht.eventually (test_child j y hs)] with d hd hd' h'
  exact h' hd hd'

/-- No sequence of letters converges along one of the free ultrafilters. -/
private theorem no_sequence (i : ℤ) (x : Node) (g : ℕ → D)
    (hg : Tendsto g atTop (u i x : Filter D)) : False := by
  have ht : Tendsto (fun n ↦ (g n).1) atTop atTop :=
    tendsto_atTop.2 fun n ↦ (hg.eventually (late i x n)).mono fun _ hn ↦ hn.le
  obtain ⟨φ, hφ, hm⟩ := strictMono_subseq_of_tendsto_atTop ht
  let B := range fun n : ℕ ↦ g (φ (2 * n))
  by_cases hb : B ∈ u i x
  · obtain ⟨n, hn⟩ := eventually_atTop.1 ((hg.comp hφ.tendsto_atTop).eventually
      (show ∀ᶠ a in (u i x : Filter D), a ∈ B from hb))
    obtain ⟨k, hk⟩ := hn (2 * n + 1) (by omega)
    have he : 2 * k = 2 * n + 1 := hm.injective (congrArg Prod.fst hk)
    omega
  obtain ⟨n, hn⟩ := eventually_atTop.1 ((hg.comp hφ.tendsto_atTop).eventually
    (show ∀ᶠ a in (u i x : Filter D), a ∉ B from Ultrafilter.compl_mem_iff_notMem.mpr hb))
  exact hn (2 * n) (by omega) (mem_range_self n)

/-- A sequence avoiding a point cannot converge to it from its own layer. -/
theorem no_layer_limit {i : ℤ} {x : Node} (g : ℕ → Space)
    (hg : Tendsto g atTop (𝓝 (pt i x))) (hs : ∀ n, g n ∈ layer i)
    (hn : ∀ n, g n ≠ pt i x) : False := by
  apply no_sequence i x (project i x ∘ g)
  intro S hS
  exact (hg.eventually (test_child i x hS)).mono fun n h ↦ h (hs n) (hn n)

end TopologyByExample.Kannan
