/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.AlphaTwoDiamondPredict
public import TopologyByExample.Spaces.AlphaTwoDiamondTags

/-!
# The two tables of guesses

The positive table also schedules the obstruction to unbounded compact
sets. Its values at empty supports can predict any ordinary sequence
by considering a table constant in its support variable.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

@[expose] public noncomputable section

open Set Filter Function Topology

namespace TopologyByExample.Alpha.DiamondGroup

open OrdinalCombinatorics

/-- One cylinder for every finite block and cover index. -/
abbrev CoverTable := ℕ → Finset R → Cyl

/-- One point code for every finite neighbourhood test and sequence index. -/
abbrev PointTable := ℕ → Finset J → Code

/-- Two sets of guesses with old outputs on all old inputs. -/
structure Agenda where
  /-- Guesses of cover tables. -/
  cover : I → CoverTable
  /-- Guesses of point tables. -/
  point : I → PointTable
  covers : Predicts oldR (fun a ↦ {o : Cyl | ↑o.1 ⊆ oldJ a}) cover
  points : Predicts oldJ (fun a ↦ {c | Lives c (oldR a)}) point

theorem allR (r : R) : ∃ a, r ∈ oldR a := by
  rcases r with i | b
  · exact ⟨Classical.arbitrary I,.inl ⟨i,rfl⟩⟩
  · obtain ⟨a,h⟩ := exists_gt b
    exact ⟨a,.inr ⟨b,h,rfl⟩⟩

theorem allJ (j : J) : ∃ a, j ∈ oldJ a := by
  rcases j with i | ⟨b,n⟩
  · exact ⟨Classical.arbitrary I,.inl ⟨i,rfl⟩⟩
  · obtain ⟨a,h⟩ := exists_gt b
    exact ⟨a,.inr (mem_iUnion₂.mpr ⟨b,h,n,rfl⟩)⟩

theorem agenda (h : Diamond) : Nonempty Agenda := by
  have hcm : Monotone fun a ↦ {o : Cyl | ↑o.1 ⊆ oldJ a} :=
    fun _ _ h _ hy ↦ Subset.trans hy (oldJ_mono h)
  have hpm : Monotone fun a ↦ {c : Code | Lives c (oldR a)} :=
    fun _ _ h _ hy ↦ Lives.mono hy (oldR_mono h)
  obtain ⟨c,hc⟩ := predict h (mk_cyl h) countable_oldR oldR_mono beforeR_limit hcm
    (fun o ↦ finite_time oldJ_mono allJ o.1)
  obtain ⟨p,hp⟩ := predict h (mk_code h) countable_oldJ oldJ_mono beforeJ_limit hpm
    (fun c ↦ by
      obtain ⟨i,hi⟩ := finite_time oldR_mono allR (tags c)
      exact ⟨i,lives_iff.mpr hi⟩)
  exact ⟨⟨c,p,hc,hp⟩⟩

/-- The sequence to test for compact containment. -/
def test (T : PointTable) (n : ℕ) := T n ∅

theorem Agenda.tests (G : Agenda) (v : ℕ → Code) :
    ∃ a, test (G.point a) = v ∧ ∀ n, Lives (v n) (oldR a) := by
  obtain ⟨a,ha⟩ := G.points fun n _ ↦ v n
  exact ⟨a,funext fun n ↦ (ha n ∅ (by simp)).1,fun n ↦ (ha n ∅ (by simp)).2⟩

end TopologyByExample.Alpha.DiamondGroup
