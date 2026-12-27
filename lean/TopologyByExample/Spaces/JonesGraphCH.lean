/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.JonesGraphDenseRequests
public import Mathlib.SetTheory.Cardinal.Aleph

/-!
# The transfinite part of the matching construction

Under CH all proper initial segments are countable. At each stage
one can impose a closed test, exclude an order reversal and decide
a pair of dense sets, provided the countable matching problem can
always be solved.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

@[expose] public section

open Set Function Filter Topology TopologicalSpace

namespace TopologyByExample.JonesGraph

open Cardinal CDHBernstein BernsteinRecursion

/-- All self-homeomorphisms respect the horizontal order. -/
def Oriented (A : Example) : Prop :=
  ∀ e : A.graph ≃ₜ A.graph, ∀ x y, A.axis x < A.axis y → A.axis (e x) < A.axis (e y)

namespace Stage

private def request (x : ℝ) (C : Closed Plane) (R : Closed (Plane × Plane))
    (T : Test Plane × Test Plane) (p : Stage) : Prop :=
  x ∈ domain p.graph ∧
    (¬(Prod.fst '' C.val).Countable → (p.graph ∩ C.val).Nonempty) ∧
    (Opposes R.val → Sealed p.graph R.val) ∧ Decided T.1.val T.2.val p

private theorem monotone (x : ℝ) (C : Closed Plane) (R : Closed (Plane × Plane))
    (T : Test Plane × Test Plane) : Monotone (request x C R T) := by
  intro p q h
  rintro ⟨hx, hc, hr, ht⟩
  exact ⟨domain_mono h.2 hx, fun hu ↦ (hc hu).mono (inter_subset_inter h.2 Subset.rfl),
    fun ho ↦ (hr ho).mono h.2, decided_mono _ _ h ht⟩

private theorem step (h : CanMatch) {p : Stage} (hp : p.size ≤ ℵ₀) (x : ℝ)
    (C : Closed Plane) (R : Closed (Plane × Plane)) (T : Test Plane × Test Plane) :
    ∃ q : Stage, p ≤ q ∧ q.size ≤ ℵ₀ ∧ request x C R T q := by
  obtain ⟨q, hq, hq', hx⟩ := total hp x
  obtain ⟨r, hr, hr', hc⟩ := hit hq' C.val
  obtain ⟨s, hs, hs', ho⟩ := oppose hr' R.val
  obtain ⟨t, ht, ht', hd⟩ := decide_dense h hs' T.1 T.2
  have hrt := hs.trans ht
  have hqt := hr.trans hrt
  exact ⟨t, hq.trans hqt, ht', domain_mono hqt.2 hx,
    fun hu ↦ (hc hu).mono (inter_subset_inter hrt.2 Subset.rfl),
    fun he ↦ (ho he).mono ht.2, hd⟩

/-- The countable matching lemma suffices for the CH construction. -/
theorem construct (ch : continuum.{0} = ℵ₁) (h : CanMatch) :
    ∃ A : Example, CountableDenseHomogeneousSpace A.graph ∧ Oriented A := by
  obtain ⟨x, hx⟩ := listing mk_real.le
  obtain ⟨C, hc⟩ := list_closed (V := Plane)
  obtain ⟨R, hr⟩ := list_closed (V := Plane × Plane)
  obtain ⟨T, ht⟩ := list_tests (V := Plane)
  have hs (i : Index) (q : Stage) (κ : Cardinal.{0}) (hk : ℵ₀ ≤ κ) (hl : κ < 𝔠) (hq : q.size ≤ κ) :
      ∃ r, q ≤ r ∧ r.size ≤ κ ∧ request (x i) (C i) (R i) (T i) r := by
    have he := hk.antisymm (lt_aleph_one_iff.mp (hl.trans_eq ch))
    subst κ
    exact step h hq _ _ _ _
  obtain ⟨p, hp⟩ := realize upper _ start_size
    (fun i ↦ request (x i) (C i) (R i) (T i)) (fun _ ↦ monotone _ _ _ _) hs
  have htotal (u : ℝ) : ∃ a ∈ p.graph, a.1 = u := by
    obtain ⟨i, rfl⟩ := hx u
    exact (hp i).1
  have hits : Hits p.graph := by
    intro F hf
    obtain ⟨i, hi⟩ := hc ⟨F, hf⟩
    rw [← show (C i).val = F from congrArg Subtype.val hi]
    exact (hp i).2.1
  let A : Example := ⟨_, p.stable.single, htotal, hits⟩
  refine ⟨A, (matched (p := p) ?_).cdh A.dense, A.increasing ?_⟩
  · intro D E
    obtain ⟨i, hi⟩ := ht (D, E)
    have hh := (hp i).2.2.2
    rw [hi] at hh
    exact hh
  intro F hf
  obtain ⟨i, hi⟩ := hr ⟨F, hf⟩
  rw [← show (R i).val = F from congrArg Subtype.val hi]
  exact (hp i).2.2.1

end Stage

end TopologyByExample.JonesGraph
