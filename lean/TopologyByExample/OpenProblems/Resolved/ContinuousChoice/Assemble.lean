/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.OpenProblems.Resolved.ContinuousChoice.OrdinalPieces
public import TopologyByExample.OpenProblems.Resolved.ContinuousChoice.Single

/-!
# Assembling the marked pieces below a single point

At each mark group all points whose rank reaches that mark before any
other. A nonlimit piece is clopen and bounded earlier than the endpoint.
A limiting piece contains at most the unique selected point that remains
in the region at its rank.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/


@[expose] public noncomputable section

open Set Filter Topology Function
open Cardinal hiding univ

namespace TopologyByExample.OpenProblems.Resolved.ContinuousChoice

open RecentProgress3Part2


namespace Run

variable {X I : Type} [TopologicalSpace X] [T2Space X] [CompactSpace X]
    [LinearOrder I] [WellFoundedLT I] {p : Choice X} (a : Run p I)
    {V : Set X} {i : I}

/-- The step for a clopen region with one point of limit rank. -/
theorem limit_step (hv : IsClopen V) (hle : V ⊆ a.L i)
    (hs : (V ∩ a.F i).Subsingleton) (hn : (a.B i ∩ V).Nonempty) (hi : ∃ j, j < i)
    (hstep : ∀ j < i, ∃ k, j < k ∧ k < i)
    (ih : ∀ j < i, ∀ W, IsClopen W → W ⊆ a.L j → Good W) : Good V := by
  obtain ⟨t, ht⟩ := a.singleton_marks hv hs hn hi hstep
  obtain ⟨f, hf⟩ := t.labels
  let l (x : X) := f (a.rank x)
  have hm (x : X) (hx : x ∈ V) : t.Mark (l x) := (hf _ (hle hx)).1
  have he (x : X) (hx : x ∈ V) : a.rank x ≤ l x := (hf _ (hle hx)).2.1
  have init (d : I) (hd : t.Mark d) :
      {y | y ∈ V ∧ l y ≤ d} = V ∩ a.L d := by
    ext y
    exact and_congr_right fun hy =>
      ⟨fun hy' => (he y hy).trans hy', (hf _ (hle hy)).2.2 d hd⟩
  refine Good.assemble l (fun x hx => ?_) ?_
  · rw [init _ (hm x hx)]
    exact hv.inter (a.clopen_L _)
  intro d
  by_cases hd : t.Mark d
  swap
  · exact Or.inl fun x hx => (hd (hx.2 ▸ hm x hx.1)).elim
  by_cases ha : t.Acc d
  · have sub : {y | y ∈ V ∧ l y = d} ⊆ V ∩ a.B d := by
      rintro y ⟨hy, ey⟩
      refine ⟨hy, le_antisymm ((he y hy).trans ey.le) (le_of_not_gt fun h => ?_)⟩
      obtain ⟨k, hk, hmk, hyk⟩ := t.cofinal hd ha _ h
      exact hk.not_ge (ey.ge.trans ((hf _ (hle hy)).2.2 k hmk hyk.le))
    exact Or.inl fun _ hx _ hy => ht d hd ha (sub hx) (sub hy)
  have hdi : d < i := hd.1.lt_of_ne fun e => ha (e.symm ▸ t.acc_last hi)
  have hlo : IsClopen {x | x ∈ V ∧ l x < d} := by
    by_cases hne : ∃ j, j < d
    · obtain ⟨b, hb⟩ := not_forall.mp (show ¬ ∀ b < d, t.Mark b → ∃ c < d, t.Mark c ∧ b < c
        from fun h => ha ⟨hne, h⟩)
      rw [Classical.not_imp, Classical.not_imp] at hb
      have eq : {x | x ∈ V ∧ l x < d} = {x | x ∈ V ∧ l x ≤ b} := by
        ext x
        refine and_congr_right fun hx => ⟨?_, fun he => he.trans_lt hb.1⟩
        exact fun h => le_of_not_gt fun hl => hb.2.2 ⟨l x, h, hm _ hx, hl⟩
      rw [eq, init _ hb.2.1]
      exact hv.inter (a.clopen_L _)
    have eq : {x | x ∈ V ∧ l x < d} = ∅ := eq_empty_iff_forall_notMem.mpr
      fun x hx => hne ⟨l x, hx.2⟩
    rw [eq]
    exact isClopen_empty
  have eq : {x | x ∈ V ∧ l x = d} =
      (V ∩ a.L d) \ {x | x ∈ V ∧ l x < d} := by
    rw [← init d hd]
    ext x
    simp only [mem_ofPred, Set.mem_sdiff]
    exact ⟨fun h => ⟨⟨h.1, h.2.le⟩, fun hn => hn.2.ne h.2⟩,
      fun h => ⟨h.1.1, h.1.2.eq_of_not_lt fun hn => h.2 ⟨h.1.1, hn⟩⟩⟩
  refine Or.inr ⟨hlo, ?_⟩
  rw [eq]
  exact ih d hdi _ ((hv.inter (a.clopen_L d)).diff hlo) fun _ h => h.1.2

/-- The step for any clopen region with at most one point at its highest
possible rank. -/
theorem single_step (hv : IsClopen V) (hle : V ⊆ a.L i)
    (hs : (V ∩ a.F i).Subsingleton)
    (ih : ∀ j < i, ∀ W, IsClopen W → W ⊆ a.L j → Good W) : Good V := by
  by_cases hi : ∃ j, j < i
  swap
  · exact Good.of_subsingleton hv fun x hx y hy =>
      hs ⟨hx, le_of_not_gt fun h => hi ⟨_, h⟩⟩ ⟨hy, le_of_not_gt fun h => hi ⟨_, h⟩⟩
  by_cases hn : (a.B i ∩ V).Nonempty
  swap
  · obtain ⟨j, hj, he⟩ := a.bound_L hv.1.isCompact hi
      (fun x hx => (show a.rank x ≤ i from hle hx).lt_of_ne fun e => hn ⟨x, e, hx⟩)
    exact ih j hj V hv he
  by_cases hstep : ∀ j < i, ∃ k, j < k ∧ k < i
  · exact a.limit_step hv hle hs hn hi hstep ih
  obtain ⟨j, hj⟩ := not_forall.mp hstep
  rw [Classical.not_imp] at hj
  let A := V ∩ a.L j
  have hc : IsClopen A := hv.inter (a.clopen_L j)
  have hA : Good A := ih j hj.1 A hc inter_subset_right
  have hsub : V \ A ⊆ V ∩ a.F i := fun x hx =>
    ⟨hx.1, le_of_not_gt fun h => hj.2 ⟨a.rank x, lt_of_not_ge fun he => hx.2 ⟨hx.1, he⟩, h⟩⟩
  have hB : Good (V \ A) := Good.of_subsingleton (hv.diff hc) fun _ hx _ hy =>
    hs (hsub hx) (hsub hy)
  have eq : A ∪ (V \ A) = V := union_sdiff_cancel inter_subset_left
  exact eq ▸ hA.concat hB disjoint_sdiff_right hc

end Run

end TopologyByExample.OpenProblems.Resolved.ContinuousChoice
