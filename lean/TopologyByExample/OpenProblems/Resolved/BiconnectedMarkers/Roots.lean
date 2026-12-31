/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.OpenProblems.Resolved.BiconnectedMarkers.Fresh
import TopologyByExample.Theorems.TinyBundle004

/-!
# Extracting dense families of finite coordinate conditions

An open neighborhood of a marker level contains uncountably many
basic boxes approximating any prescribed pattern on the vertical
rays. Thin their supports to a Δ-system. On its root all but finitely
many markers are on the rays. Thin once more to a common basic
restriction there. Outside the root we can now avoid any countable
set of coordinates.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

open Set Filter Topology Function

namespace TopologyByExample.OpenProblems.Resolved.BiconnectedMarkers

open TopologicalSpace
open Cardinal hiding univ


open BiconnectedGroups

variable {u : I → I → Plane} {U : Set (I → Plane)}

/-- Each code supplies markers in the set with only finitely many exceptions per coordinate. -/
def Plenty (u : I → I → Plane) (U : Set (I → Plane)) :=
  ∀ n, ∃ (x : ℝ → I → Plane) (t : ℝ → I → ℝ),
    (∀ a, x a ∈ U) ∧ (∀ a i, t a i ∈ entry ℝ n i) ∧
      ∀ i, {a | x a i ≠ above u i (t a i)}.Finite

/-- The first box prescribes marker values inside the second at this coordinate. -/
def Matches (u : I → I → Plane) (b c : Box) (i : I) :=
  i ∈ b.1 ∧ ∀ r ∈ entry ℝ b.2 i, above u i r ∈ entry Plane c.2 i

/-- Cylinders in the open set can match this box on any countable set of coordinates. -/
def Good (u : I → I → Plane) (U : Set (I → Plane)) (b : Box) :=
  ∀ D : Set I, D.Countable → ∃ c : Box, cyl Plane c ⊆ U ∧
    ∀ i ∈ c.1, i ∈ D → Matches u b c i

private theorem plentiful {T : Set ℝ} (ht : ℵ₁ ≤ #T) {B : Set ℝ} (hb : B.Countable) :
    ℵ₁ ≤ #(↥(T \ B)) := by
  rw [aleph_one_le_iff,← not_le,le_aleph0_iff_set_countable]
  intro h
  exact (aleph_one_le_iff.mp ht).not_ge (le_aleph0_iff_set_countable.mpr
    ((h.union hb).mono fun x hx ↦ or_iff_not_imp_right.mpr fun hn ↦ ⟨hx,hn⟩))

private theorem find_root (hu : IsOpen U) (hp : Plenty u U)
    {P : Set (I → ℝ)} (ho : IsOpen P) (hne : P.Nonempty) :
    ∃ b, Good u U b ∧ (P ∩ cyl ℝ b).Nonempty := by
  classical
  obtain ⟨z,hz⟩ := hne
  obtain ⟨b,-,hb⟩ := cylinder ℝ ho hz
  obtain ⟨x,t,hx,ht,hf⟩ := hp b.2
  choose C hc hs using fun a ↦ cylinder Plane hu (hx a)
  have hcard : ℵ₁ ≤ #(univ : Set ℝ) := by
    rw [mk_univ,mk_real,aleph_one_le_iff]
    exact aleph0_lt_continuum
  obtain ⟨T,-,hT,R,hR,hd⟩ :=
    Morita.exists_deltaSystem isRegular_aleph_one aleph0_lt_aleph_one hcard fun a ↦ (C a).1
  let E := ⋃ i ∈ R, {a | x a i ≠ above u i (t a i)}
  have he : E.Countable := R.countable_toSet.biUnion fun i _ ↦ (hf i).countable
  have hm (a) (ha : a ∈ T \ E) : ∃ m, ∀ i ∈ R,
      t a i ∈ entry ℝ m i ∧ ∀ r ∈ entry ℝ m i, above u i r ∈ entry Plane (C a).2 i := by
    let W (i : I) := above u i ⁻¹' entry Plane (C a).2 i
    refine choose_entry ℝ R (t a) W ?_
    intro i hi
    have h : x a i = above u i (t a i) :=
      by_contra fun hn ↦ ha.2 (mem_biUnion hi hn)
    refine ⟨(entry_open Plane _ _).preimage (above_cont u i),?_⟩
    change above u i (t a i) ∈ entry Plane (C a).2 i
    rw [← h]
    exact hc a i (hR a ha.1 hi)
  choose! m hm using hm
  obtain ⟨l,hl⟩ := Morita.exists_fiber_card_le isRegular_aleph_one (plentiful hT he) m
    (by rw [mk_nat]; exact aleph0_lt_aleph_one)
  let S := (T \ E) ∩ m ⁻¹' {l}
  have avoid (D : Set I) (hD : D.Countable) :
      ∃ a ∈ S, ∀ i ∈ (C a).1, i ∈ D → i ∈ R := by
    let bad (i : I) := {a ∈ T | i ∈ (C a).1 \ R}
    have hbad (i) : (bad i).Subsingleton := by
      intro a ha a' ha'
      exact by_contra fun h ↦ Finset.disjoint_left.mp (hd ha.1 ha'.1 h) ha.2 ha'.2
    have hsmall := hD.biUnion fun i _ ↦ (hbad i).countable
    obtain ⟨a,ha,ha'⟩ := not_subset.mp (show ¬ S ⊆ _ from
      fun h ↦ (aleph_one_le_iff.mp hl).not_ge (le_aleph0_iff_set_countable.mpr (hsmall.mono h)))
    exact ⟨a,ha,fun i hi hi' ↦ by_contra fun hn ↦ ha'
      (mem_biUnion hi' ⟨ha.1.1,Finset.mem_sdiff.mpr ⟨hi,hn⟩⟩)⟩
  refine ⟨(R,l),?_,?_⟩
  · intro D hD
    obtain ⟨a,ha,h⟩ := avoid D hD
    refine ⟨C a,hs a,fun i hi hi' ↦ ?_⟩
    have he : m a = l := ha.2
    exact ⟨h i hi hi',he ▸ (hm a ha.1 i (h i hi hi')).2⟩
  obtain ⟨a,ha,-⟩ := avoid ∅ countable_empty
  refine ⟨t a,hb (fun i _ ↦ ht a i),fun i hi ↦ ?_⟩
  have he : m a = l := ha.2
  exact he ▸ (hm a ha.1 i hi).1

theorem dense_roots (hu : IsOpen U) (hp : Plenty u U) :
    ∃ b : ℕ → Box, (∀ m, Good u U (b m)) ∧ Dense (⋃ m, cyl ℝ (b m)) := by
  have := pi_separable ℝ
  obtain ⟨d,hd⟩ := exists_dense_seq (I → ℝ)
  obtain ⟨b₀,hb₀,-⟩ := find_root hu hp isOpen_univ univ_nonempty
  have choose_root (n : ℕ) : ∃ b, Good u U b ∧
      ((∃ c, Good u U c ∧ d n ∈ cyl ℝ c) → d n ∈ cyl ℝ b) := by
    by_cases h : ∃ c, Good u U c ∧ d n ∈ cyl ℝ c
    · obtain ⟨c,hc,hn⟩ := h
      exact ⟨c,hc,fun _ ↦ hn⟩
    exact ⟨b₀,hb₀,fun h' ↦ (h h').elim⟩
  choose b hb hb' using choose_root
  refine ⟨b,hb,dense_iff_inter_open.mpr fun P ho hn ↦ ?_⟩
  obtain ⟨c,hc,h⟩ := find_root hu hp ho hn
  obtain ⟨n,hn,hn'⟩ := hd.exists_mem_open (ho.inter (cyl_open ℝ c)) h
  exact ⟨d n,hn,mem_iUnion.mpr ⟨n,hb' n ⟨c,hc,hn'⟩⟩⟩

end TopologyByExample.OpenProblems.Resolved.BiconnectedMarkers
