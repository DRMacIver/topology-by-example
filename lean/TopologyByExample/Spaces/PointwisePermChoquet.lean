/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.PointwisePermLimit
public import TopologyByExample.Spaces.PointwisePermFresh
public import TopologyByExample.Theorems.PointGames

/-!
# The strong Choquet game for large permutation groups

A response secures each old question, its forward image and its
preimage. Consequently the union of the finite sets of questions
carries a complete permutation.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

@[expose] public noncomputable section

open Set Filter Topology TopologicalSpace

namespace TopologyByExample.PointwisePerm

namespace Data

variable (d : Data)

/-- Extend the questions in both directions. -/
def expand (g : d.Space) (F : Finset d.I) : Finset d.I := by
  classical
  exact F ∪ (F.image (d.act g) ∪ F.image (d.act g).symm)

theorem expand_mem {x : d.I} {F : Finset d.I} (hx : x ∈ F) (g : d.Space) :
    x ∈ d.expand g F ∧ d.act g x ∈ d.expand g F ∧ (d.act g).symm x ∈ d.expand g F := by
  classical
  simp only [expand, Finset.mem_union]
  exact ⟨Or.inl hx, Or.inr (Or.inl (Finset.mem_image_of_mem _ hx)),
    Or.inr (Or.inr (Finset.mem_image_of_mem _ hx))⟩

theorem expansion_limit (hc : d.ContainsCountable) (g : ℕ → d.Space) (F : ℕ → Finset d.I)
    (h : ∀ n, d.cyl (g (n + 1)) (F (n + 1)) ⊆ d.cyl (g n) (d.expand (g n) (F n))) :
    ∃ p : d.Space, ∀ n, p ∈ d.cyl (g n) (F n) := by
  have ht (n : ℕ) {x} (hx : x ∈ d.expand (g n) (F n)) : x ∈ F (n + 1) :=
    d.prescribed (y := d.act (g n) x) fun _ hy ↦ h n hy x hx
  have ha : Antitone (fun n ↦ d.cyl (g n) (F n)) :=
    antitone_nat_of_succ_le fun n _ hp x hx ↦ h n hp x (d.expand_mem hx _).1
  have he (n : ℕ) {x} (hx : x ∈ d.expand (g n) (F n)) :
      ∀ᶠ m in atTop, d.act (g m) x = d.act (g n) x := by
    filter_upwards [eventually_ge_atTop (n + 1)] with m hm
    exact h n (ha hm (d.mem_cyl _ _)) x hx
  let S := ⋃ n, (F n : Set d.I)
  have hs (n : ℕ) {x} (hx : x ∈ d.expand (g n) (F n)) : x ∈ S :=
    mem_iUnion.mpr ⟨n + 1, ht n hx⟩
  obtain ⟨p, -, hp⟩ := d.complete_on hc S
    (countable_iUnion fun _ ↦ Finset.countable_toSet _) g
    (fun x hx ↦ by
      obtain ⟨n, hn⟩ := mem_iUnion.mp hx
      obtain ⟨h₁, h₂, -⟩ := d.expand_mem (F := F n) hn (g n)
      exact ⟨_, hs n h₂, he n h₁⟩)
    (fun y hy ↦ by
      obtain ⟨n, hn⟩ := mem_iUnion.mp hy
      have hm := (d.expand_mem (F := F n) hn (g n)).2.2
      exact ⟨_, hs n hm, by simpa using he n hm⟩)
  refine ⟨p, fun n x hx ↦ ?_⟩
  obtain ⟨m, hm, hm'⟩ := ((hp x (mem_iUnion.mpr ⟨n, hx⟩)).and
    (he n (d.expand_mem hx _).1)).exists
  exact hm.symm.trans hm'

theorem strong (hc : d.ContainsCountable) : StronglyChoquetSpace d.Space := by
  refine StronglyChoquetSpace.tactic
    (fun _ g U V ↦ ∃ F, d.cyl g F ⊆ U ∧ V = d.cyl g (d.expand g F)) ?_ ?_
  · intro n g U hu
    obtain ⟨F, hf⟩ := d.refine hu
    exact ⟨_, d.cyl_mem g (d.expand g F), fun _ h ↦ hf fun _ hx ↦ h _ (d.expand_mem hx _).1,
      F, hf, rfl⟩
  intro g U _ _ hr
  have hx (n) : ∃ F, d.cyl (g n) F ⊆ U n ∧ U (n + 1) ⊆ d.cyl (g n) (d.expand (g n) F) := by
    obtain ⟨_, -, -, ⟨F, hf, rfl⟩, hs⟩ := hr n
    exact ⟨F, hf, hs⟩
  choose F hf hs using hx
  obtain ⟨p, hp⟩ := d.expansion_limit hc g F fun n ↦ (hf _).trans (hs n)
  exact ⟨p, fun n ↦ hf n (hp n)⟩

end Data

end TopologyByExample.PointwisePerm
