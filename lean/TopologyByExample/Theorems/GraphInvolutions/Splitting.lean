/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.GraphInvolutions.Bisection
public import TopologyByExample.Theorems.GraphInvolutions.Contacts

/-!
# Splitting one cell by a prescribed pair of connected cores

At a level fine enough to separate two prescribed connected cores, the vertices meeting
each core induce connected subgraphs. We extend these two subgraphs to a partition and
use the contact requirements to check its nerve.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

open Set Function

namespace TopologyByExample.GraphInvolutions

namespace Cover

variable {G H K : Graph} {X : Type} [TopologicalSpace X]
  {C : Cover X K} {D : Cover X H} {π : K.Proj H} {q : G.Proj H} {a b : G.V}

/-- If a projection factors through another, an exact refinement descends to a refinement
by the intermediate grouping. -/
theorem Refines.grouped (h : C.Refines D π) (f : K.Proj G) (he : ∀ i, q (f i) = π i) :
    (C.group f).Refines D q := by
  intro x y
  rw [h x y]
  constructor
  · rintro ⟨i, rfl, hy⟩
    exact ⟨f i, he i, (C.refines_group f).subset i hy⟩
  · rintro ⟨j, rfl, hy⟩
    obtain ⟨i, rfl, hi⟩ := (C.refines_group f j y).mp hy
    exact ⟨i, (he i).symm, hi⟩

private def coreCells (C : Cover X K) (π : K.Proj H) (p : H.V) (u : Set X) :=
  {i | π i = p ∧ (C.cell i ∩ u).Nonempty}

private theorem coreCells_nonempty (h : C.Refines D π) {p : H.V} {u : Set X}
    (hu : u.Nonempty) (hs : u ⊆ D.cell p) : (C.coreCells π p u).Nonempty := by
  obtain ⟨x, hx⟩ := hu
  obtain ⟨i, hi, hxi⟩ := (h p x).mp (hs hx)
  exact ⟨i, hi, x, hxi, hx⟩

private theorem coreCells_linked (h : C.Refines D π) {p : H.V} {u : Set X}
    (hu : IsPreconnected u) (hs : u ⊆ D.cell p) : K.Linked (C.coreCells π p u) := by
  rw [h.cell] at hs
  exact C.linked_touching _ hu hs

private theorem core_adjacency (h : C.Refines D π) {p : H.V} {u w : Set X}
    {s t : Set K.V} (hr : D.Requests q p a b u) (hr' : D.Requests q p b a w)
    (hpu : u ⊆ D.cell p) (hsub : s ⊆ {i | π i = p}) (hs : C.coreCells π p u ⊆ s)
    (ht : C.coreCells π p w ⊆ t) (hd : Disjoint s t) (x : G.V) (hx : q x ≠ p) :
    G.edge a x ↔ K.Touch s {i | π i = q x} := by
  constructor
  · intro he
    obtain ⟨y, hy, hy'⟩ := (hr x hx).1 he
    obtain ⟨i, hi, hyi⟩ := (h p y).mp (hpu hy)
    obtain ⟨j, hj, hyj⟩ := (h _ y).mp hy'
    exact ⟨i, hs ⟨hi, y, hyi, hy⟩, j, hj, C.nerve.mpr ⟨y, hyi, hyj⟩⟩
  · rintro ⟨i, hi, j, hj, he⟩
    by_contra hn
    obtain ⟨y, hyi, hyj⟩ := C.nerve.mp he
    have hy := (hr' x hx).2 hn ⟨(h _ _).mpr ⟨i, hsub hi, hyi⟩, (h _ _).mpr ⟨j, hj, hyj⟩⟩
    exact disjoint_left.mp hd hi (ht ⟨hsub hi, y, hyi, hy⟩)

/-- If no fine cell meets both connected cores witnessing the required external contacts,
the desired elementary split can be obtained by grouping fine cells. -/
theorem split (h : C.Refines D π) (hc : q.Contracts a b) {u w : Set X}
    (hu : IsConnected u) (hw : IsConnected w) (hpu : u ⊆ D.cell (q a))
    (hpw : w ⊆ D.cell (q a)) (hr : D.Requests q (q a) a b u)
    (hr' : D.Requests q (q a) b a w)
    (hd : ∀ i, (C.cell i ∩ u).Nonempty → ¬(C.cell i ∩ w).Nonempty) :
    ∃ f : K.Proj G, (C.group f).Refines D q := by
  have hs := coreCells_nonempty h hu.nonempty hpu
  have ht := coreCells_nonempty h hw.nonempty hpw
  have hl := coreCells_linked h hu.isPreconnected hpu
  have hl' := coreCells_linked h hw.isPreconnected hpw
  obtain ⟨s, t, hs', ht', ls, lt, hd', hu'⟩ :=
    (π.fibre (q a)).bisect hl hl' hs (fun _ ↦ And.left) (fun _ ↦ And.left)
      (disjoint_left.mpr fun i hi hi' ↦ hd i hi.2 hi'.2)
  have hss : s ⊆ {i | π i = q a} := hu' ▸ subset_union_left
  have htt : t ⊆ {i | π i = q a} := hu' ▸ subset_union_right
  obtain ⟨f, hf⟩ := hc.split π ls lt (hs.mono hs') (ht.mono ht') hd' hu'
    (core_adjacency h hr hr' hpu hss hs' ht' hd')
    (core_adjacency h hr' hr hpw htt ht' hs' hd'.symm)
  exact ⟨f, h.grouped f hf⟩

end Cover

end TopologyByExample.GraphInvolutions
