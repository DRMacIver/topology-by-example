/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.OpenProblems.Resolved.ContinuousChoice.Approach
import TopologyByExample.OpenProblems.Resolved.Helpers.GeneralLayer016

/-!
# Uniform bounds below a single top point

Suppose a clopen set has at most one point left by a limit stage. A closed
set hitting all its levels on a final interval below that stage cannot
select the top point, since such a point would not be isolated. Compactness
of the hyperspace makes the bound on selected ranks uniform.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/


@[expose] public noncomputable section

open Set Filter Topology Function
open Cardinal hiding univ

namespace TopologyByExample.OpenProblems.Resolved.ContinuousChoice

open RecentProgress3Part2


variable {X I : Type} [TopologicalSpace X] [LinearOrder I]

/-- Bounds for earlier levels, increasing strictly below the endpoint. -/
structure Advance (i : I) where
  /-- The bound attached to a given earlier level. -/
  f : I → I
  /-- Later bounds are no smaller. -/
  mono : Monotone f
  /-- The bounds make progress without passing the endpoint. -/
  step : ∀ j < i, j < f j ∧ f j < i
  /-- Stop at the endpoint. -/
  stop : f i = i

namespace Run

variable {p : Choice X} (a : Run p I)

private theorem compact_hyperspace (X : Type) [TopologicalSpace X] [T2Space X]
    [CompactSpace X] : CompactSpace (VietorisHyperspace X) :=
  (Solutions.TbeOp0508.vietoris X).symm.compactSpace

/-- Closed sets hitting all levels inside V strictly between j and i. -/
def hits (V : Set X) (i j : I) : Set (VietorisHyperspace X) :=
  {G | ∀ k, j < k → k < i → (G.val ∩ (a.B k ∩ V)).Nonempty}

theorem hits_mono (V : Set X) (i : I) : Monotone (a.hits V i) :=
  fun _ _ h _ hG k hk => hG k (h.trans_lt hk)

variable [T2Space X] [CompactSpace X] {V : Set X} {i j : I}

theorem compact_hits (hv : IsClosed V) (i j : I) : IsCompact (a.hits V i j) := by
  have : CompactSpace (VietorisHyperspace X) := compact_hyperspace X
  apply IsClosed.isCompact
  rw [← isOpen_compl_iff]
  apply isOpen_iff_mem_nhds.mpr
  intro G hG
  change ¬ ∀ k, j < k → k < i → (G.val ∩ (a.B k ∩ V)).Nonempty at hG
  rw [not_forall] at hG
  obtain ⟨k, hk⟩ := hG
  rw [Classical.not_imp, Classical.not_imp] at hk
  have ho : IsOpen {H : VietorisHyperspace X | H.val ⊆ (a.B k ∩ V)ᶜ} :=
    .basic _ (Or.inl ⟨_, ((a.finite_B k).isClosed.inter hv).isOpen_compl, rfl⟩)
  have hs : G.val ⊆ (a.B k ∩ V)ᶜ := fun x hx hn => hk.2.2 ⟨x, hx, hn⟩
  filter_upwards [ho.mem_nhds hs] with H hh
  intro hm
  obtain ⟨x, hx, hy⟩ := hm k hk.1 hk.2.1
  exact hh hx hy

omit [T2Space X] in
/-- An isolated selected point of a set hitting a tail of levels inside V
must fall below the endpoint, provided V contains at most one point there. -/
theorem before (hv : IsClosed V) (hs : (V ∩ a.F i).Subsingleton)
    (hi : ∀ b < i, ∃ k, b < k ∧ k < i) (hj : j < i)
    {G : VietorisHyperspace X} (hG : G ∈ a.hits V i j) :
    ∀ x ∈ (p.Φ G).val ∩ V, a.rank x < i := by
  intro x hx
  apply lt_of_not_ge
  intro hn
  obtain ⟨U, hu, he⟩ := (p.sel G).2 x hx.1
  have hb : ∀ y ∈ V \ U, a.rank y < i := by
    intro y hy
    apply lt_of_not_ge
    intro h
    have ey := hs (show y ∈ V ∩ a.F i from ⟨hy.1, h⟩) ⟨hx.2, hn⟩
    exact hy.2 (ey.symm ▸ (show x ∈ G.val ∩ U from he ▸ rfl).2)
  obtain ⟨b, hb, hsub⟩ := a.bound_L (hv.sdiff hu).isCompact ⟨_, hj⟩ hb
  obtain ⟨k, hk, hk'⟩ := hi (max j b) (max_lt hj hb)
  obtain ⟨z, hz, hez, hzv⟩ := hG k (lt_of_le_of_lt (le_max_left _ _) hk) hk'
  have hzu : z ∈ U := by
    by_contra h
    exact (lt_of_le_of_lt (le_max_right _ _) hk).not_ge
      ((show a.rank z = k from hez).ge.trans (hsub ⟨hzv, h⟩))
  have ez : z ∈ ({x} : Set X) := he ▸ (show z ∈ G.val ∩ U from ⟨hz, hzu⟩)
  rw [mem_singleton_iff.mp ez] at hez
  exact hk'.not_ge (hn.trans (show a.rank x = k from hez).le)

/-- Uniform bound for the ranks chosen in V on the compact hitting family. -/
theorem uniform (hv : IsClopen V) (hs : (V ∩ a.F i).Subsingleton)
    (hi : ∀ b < i, ∃ k, b < k ∧ k < i) (hj : j < i) :
    ∃ b < i, j < b ∧ ∀ G ∈ a.hits V i j, (p.Φ G).val ∩ V ⊆ a.L b := by
  let W (b : I) := {G : VietorisHyperspace X | (p.Φ G).val ⊆ Vᶜ ∪ a.L b}
  have ho (b) : IsOpen (W b) :=
    p.upper _ (hv.1.isOpen_compl.union (a.open_L b))
  have hm : Monotone W :=
    fun _ _ h _ hG _ hx => (hG hx).imp_right (fun hz => a.mono_L h hz)
  have hc (G) (hG : G ∈ a.hits V i j) : ∃ b < i, G ∈ W b := by
    obtain ⟨b, hb, he⟩ := a.bound_L ((p.Φ G).property.1.inter hv.1).isCompact
      ⟨_, hj⟩ (a.before hv.1 hs hi hj hG)
    exact ⟨b, hb, fun x hx => or_iff_not_imp_left.mpr fun h =>
      he ⟨hx, Classical.byContradiction h⟩⟩
  obtain ⟨b, hb, he⟩ := bounded (a.compact_hits hv.1 i j) ⟨j, hj⟩ W ho hm hc
  obtain ⟨k, hk, hk'⟩ := hi (max j b) (max_lt hj hb)
  refine ⟨k, hk', lt_of_le_of_lt (le_max_left _ _) hk, fun G hG x hx => ?_⟩
  exact a.mono_L ((le_max_right _ _).trans hk.le)
    ((he hG hx.1).resolve_left (fun hn => hn hx.2))

/-- Take the least available bound to obtain monotonicity. -/
theorem control [WellFoundedLT I] (hv : IsClopen V) (hs : (V ∩ a.F i).Subsingleton)
    (hi : ∀ b < i, ∃ k, b < k ∧ k < i) :
    ∃ t : Advance i, ∀ j < i, ∀ G ∈ a.hits V i j, (p.Φ G).val ∩ V ⊆ a.L (t.f j) := by
  let A (j : I) := {b | b < i ∧ j < b ∧ ∀ G ∈ a.hits V i j, (p.Φ G).val ∩ V ⊆ a.L b}
  have ha (j : I) : ∃ b, (j < i → IsLeast (A j) b) ∧ (i ≤ j → b = j) := by
    by_cases h : j < i
    · obtain ⟨b, hb, hm⟩ := wellFounded_lt.has_min (A j) (a.uniform hv hs hi h)
      exact ⟨b, fun _ => ⟨hb, fun c hc => le_of_not_gt (hm c hc)⟩,
        fun he => (h.not_ge he).elim⟩
    exact ⟨j, fun h' => (h h').elim, fun _ => rfl⟩
  choose f hf hg using ha
  have hm : Monotone f := by
    intro j k hjk
    by_cases hk : k < i
    · have h := (hf k hk).1
      exact (hf j (hjk.trans_lt hk)).2
        ⟨h.1, hjk.trans_lt h.2.1, fun G hG => h.2.2 G (a.hits_mono V i hjk hG)⟩
    rw [hg k (le_of_not_gt hk)]
    by_cases hj : j < i
    · exact (hf j hj).1.1.le.trans (le_of_not_gt hk)
    rw [hg j (le_of_not_gt hj)]
    exact hjk
  exact ⟨⟨f, hm, fun j hj => ⟨(hf j hj).1.2.1, (hf j hj).1.1⟩, hg _ le_rfl⟩,
    fun j hj => (hf j hj).1.2.2⟩

end Run

end TopologyByExample.OpenProblems.Resolved.ContinuousChoice
