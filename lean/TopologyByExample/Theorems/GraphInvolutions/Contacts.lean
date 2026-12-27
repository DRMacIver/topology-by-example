/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.GraphInvolutions.Covers
public import TopologyByExample.Theorems.GraphInvolutions.Contractions

/-!
# Assigning contacts for a cell split

Assign each old contact in full to its unique prescribed side if there is one. For a
contact needed on both sides reserve two distinct points. The absence of triple points
ensures that different neighbours do not give conflicting requirements.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

open Set Function

namespace TopologyByExample.GraphInvolutions

variable {X : Type} [TopologicalSpace X] {G H : Graph}

/-- A region admits disjoint bridges from its boundary if two disjoint closed subsets
of the boundary can be enlarged to disjoint nonempty closed connected sets in the region. -/
def Bridges (v boundary : Set X) : Prop :=
  ∀ s t : Set X, IsClosed s → IsClosed t → s ⊆ boundary → t ⊆ boundary → Disjoint s t →
    ∃ u w : Set X, IsClosed u ∧ IsClosed w ∧ IsConnected u ∧ IsConnected w ∧
      s ⊆ u ∧ t ⊆ w ∧ u ⊆ v ∧ w ⊆ v ∧ Disjoint u w

namespace Cover

variable (D : Cover X H) (q : G.Proj H) (p : H.V) (a b : G.V)

/-- Where a cell meets the other cells. -/
def rim : Set X := D.cell p ∩ D.region {j | j ≠ p}

/-- A subset for the side labelled by `a` meets each required contact and contains
the whole contact whenever the opposite side must miss it. -/
def Requests (u : Set X) : Prop :=
  ∀ x, q x ≠ p → (G.edge a x → (u ∩ D.cell (q x)).Nonempty) ∧
    (¬G.edge b x → D.cell p ∩ D.cell (q x) ⊆ u)

variable {q a b}

private theorem assign_contact [T1Space X] (hc : q.Contracts a b) (x : G.V) :
    ∃ u w : Set X, IsClosed u ∧ IsClosed w ∧ Disjoint u w ∧
      u ∪ w ⊆ D.cell (q a) ∩ D.cell (q x) ∧
      (q x = q a → u ∪ w = ∅) ∧
      (q x ≠ q a →
        (G.edge a x → u.Nonempty) ∧ (¬G.edge b x → D.cell (q a) ∩ D.cell (q x) ⊆ u) ∧
        (G.edge b x → w.Nonempty) ∧ (¬G.edge a x → D.cell (q a) ∩ D.cell (q x) ⊆ w)) := by
  by_cases hx : q x = q a
  · exact ⟨∅, ∅, isClosed_empty, isClosed_empty, by simp, by simp,
      fun _ ↦ by simp, fun h ↦ (h hx).elim⟩
  let r := D.cell (q a) ∩ D.cell (q x)
  have hcl : IsClosed r := (D.closed _).inter (D.closed _)
  by_cases ha : G.edge a x
  · by_cases hb : G.edge b x
    · obtain ⟨y, hy, z, hz, hne⟩ := D.contact (q.map ha) (Ne.symm hx)
      exact ⟨{y}, {z}, isClosed_singleton, isClosed_singleton, disjoint_singleton.mpr hne,
        union_subset (singleton_subset_iff.mpr hy) (singleton_subset_iff.mpr hz),
        fun h ↦ (hx h).elim, fun _ ↦ ⟨fun _ ↦ singleton_nonempty _, fun h ↦ (h hb).elim,
          fun _ ↦ singleton_nonempty _, fun h ↦ (h ha).elim⟩⟩
    · exact ⟨r, ∅, hcl, isClosed_empty, by simp, by simp [r],
        fun h ↦ (hx h).elim, fun _ ↦ ⟨fun _ ↦ D.nerve.mp (q.map ha), fun _ ↦ Subset.rfl,
          fun h ↦ (hb h).elim, fun h ↦ (h ha).elim⟩⟩
  by_cases hb : G.edge b x
  · have he : H.edge (q a) (q x) := hc.eq.symm ▸ q.map hb
    exact ⟨∅, r, isClosed_empty, hcl, by simp, by simp [r],
      fun h ↦ (hx h).elim, fun _ ↦ ⟨fun h ↦ (ha h).elim, fun h ↦ (h hb).elim,
        fun _ ↦ D.nerve.mp he, fun _ ↦ Subset.rfl⟩⟩
  have hsub : D.cell (q a) ∩ D.cell (q x) ⊆ ∅ := by
    intro y hy
    obtain ⟨i, j, hi, hj, he⟩ := q.lift (D.nerve.mpr ⟨y, hy⟩)
    have hj' := hc.unique hx hj.symm
    subst j
    rcases hc.pair hi with rfl | rfl
    · exact (ha he).elim
    · exact (hb he).elim
  exact ⟨∅, ∅, isClosed_empty, isClosed_empty, by simp, by simp,
    fun _ ↦ by simp, fun _ ↦ ⟨fun h ↦ (ha h).elim, fun _ ↦ hsub,
      fun h ↦ (hb h).elim, fun _ ↦ hsub⟩⟩

/-- A cell with the bridge property has disjoint connected cores witnessing all
external adjacency requirements of any prescribed split. -/
theorem split_cores [T1Space X] (hc : q.Contracts a b)
    (hr : Bridges (D.cell (q a)) (D.rim (q a))) :
    ∃ u w : Set X, IsClosed u ∧ IsClosed w ∧ IsConnected u ∧ IsConnected w ∧
      u ⊆ D.cell (q a) ∧ w ⊆ D.cell (q a) ∧ Disjoint u w ∧
      D.Requests q (q a) a b u ∧ D.Requests q (q a) b a w := by
  choose U W hU hW hd hsub heq hreq using D.assign_contact hc
  have outside {x : G.V} {y : X} (h : y ∈ U x ∪ W x) : q x ≠ q a :=
    fun he ↦ (show y ∉ (∅ : Set X) from id) ((heq x he) ▸ h)
  have hbd {x : G.V} {y : X} (h : y ∈ U x ∪ W x) : y ∈ D.rim (q a) :=
    ⟨(hsub x h).1, D.mem_region.mpr ⟨q x, outside h, (hsub x h).2⟩⟩
  have hdi : Disjoint (⋃ x, U x) (⋃ x, W x) := by
    rw [disjoint_left]
    intro y hu hw
    obtain ⟨x, hx⟩ := mem_iUnion.mp hu
    obtain ⟨z, hz⟩ := mem_iUnion.mp hw
    have hx' : y ∈ U x ∪ W x := Or.inl hx
    have hz' : y ∈ U z ∪ W z := Or.inr hz
    have hxx := outside hx'
    have hzz := outside hz'
    have hzx := D.orderTwo (hsub x hx').2 (hsub x hx').1 (hsub z hz').2 hxx
    have he := hc.unique hzz (hzx.resolve_right hzz)
    subst z
    exact disjoint_left.mp (hd x) hx hz
  obtain ⟨u, w, hu, hw, hcu, hcw, hsu, hsw, hpu, hpw, hd'⟩ :=
    hr (⋃ x, U x) (⋃ x, W x) (isClosed_iUnion_of_finite hU) (isClosed_iUnion_of_finite hW)
      (iUnion_subset fun _ _ h ↦ hbd (Or.inl h))
      (iUnion_subset fun _ _ h ↦ hbd (Or.inr h)) hdi
  refine ⟨u, w, hu, hw, hcu, hcw, hpu, hpw, hd', ?_, ?_⟩
  · intro x hx
    have hs : U x ⊆ u := (subset_iUnion _ x).trans hsu
    refine ⟨fun he ↦ ?_, fun he ↦ ((hreq x hx).2.1 he).trans hs⟩
    obtain ⟨y, hy⟩ := (hreq x hx).1 he
    exact ⟨y, hs hy, (hsub x (Or.inl hy)).2⟩
  · intro x hx
    have hs : W x ⊆ w := (subset_iUnion _ x).trans hsw
    refine ⟨fun he ↦ ?_, fun he ↦ ((hreq x hx).2.2.2 he).trans hs⟩
    obtain ⟨y, hy⟩ := (hreq x hx).2.2.1 he
    exact ⟨y, hs hy, (hsub x (Or.inr hy)).2⟩

end Cover

end TopologyByExample.GraphInvolutions
