/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import Mathlib.Topology.Connected.LocallyConnected
public import TopologyByExample.Theorems.ArcConnectedness
public import TopologyByExample.Theorems.PolishSpacesProperties
public import TopologyByExample.Spaces.PrajsCurve.Generic
public import TopologyByExample.Spaces.PrajsCurve.Homogeneous
public import TopologyByExample.Spaces.PrajsCurve.Paths
import TopologyByExample.Theorems.MarkedSheetsTransfer
import TopologyByExample.Theorems.PathToArc

/-!
# An arcwise connected homogeneous curve without local connectedness

Prajs proved the existence of such a curve in the American Journal
of Mathematics (2002). Here we use mod-two edge charges over an
inverse sequence of finite graphs. The coordinate parities obstruct
local connectedness while the dimension is controlled by stars
projecting inside single edges.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

namespace TopologyByExample.PrajsCurve

/-! ## Order-two open shrinkings

Use one extra stage after selecting an open cover by cylinders. Every
closed star at this new stage can involve only two old cylinders, which
controls the multiplicity after passing to open neighborhoods.
-/

section

open Set Function Filter TopologicalSpace Topology

namespace Tower

/-- Each covering realization has covering dimension at most one. -/
theorem dim_le (T : Tower) : CoveringDimLe T.Space 1 := by
  intro m U ho hc
  obtain ⟨n, h⟩ := T.uniform_stage U ho hc
  choose c h using h
  let ind (s : State (T.G (n + 1))) := c (s.map (T.down n))
  let V (i : Fin m) := U i ∩ ⋃ s, ⋃ _ : ind s = i, T.inside (n + 1) (State.Adj s)
  refine ⟨V, fun i ↦ (ho i).inter (isOpen_iUnion fun s ↦
    isOpen_iUnion fun _ ↦ T.open_inside _ (State.Adj s)), fun _ ↦ inter_subset_left, ?_, ?_⟩
  · apply eq_univ_of_forall
    intro x
    obtain ⟨z, rfl⟩ := T.point_surj x
    refine mem_iUnion.mpr ⟨ind (T.read (n + 1) z), ?_,
      mem_iUnion₂.mpr ⟨_, rfl, ?_⟩⟩
    · exact h _ _ (T.read_down n z).symm
    exact fun w e ↦ T.point_eq.mp e.symm _
  intro x
  obtain ⟨z, rfl⟩ := T.point_surj x
  obtain ⟨v, -, hv⟩ := State.star (T.tight n) (T.epi n) (T.read (n + 1) z)
  let i := ind (T.read (n + 1) z)
  have hs : {j : Fin m | T.point z ∈ V j} ⊆ {i, c v} := by
    intro j hj
    obtain ⟨s, hsj, h⟩ := mem_iUnion₂.mp hj.2
    rcases hv s (h z rfl).symm with e | e
    · exact Or.inl (hsj.symm.trans (congrArg c e))
    exact Or.inr (hsj.symm.trans (congrArg c e))
  have hn := ncard_insert_le i ({c v} : Set (Fin m))
  rw [ncard_singleton] at hn
  exact (ncard_le_ncard hs).trans hn

end Tower

end

/-! ## Independently variable parities over a remote vertex

Take a triangle on three copies of one remote vertex. Its charge can be
changed above any prescribed finite stage without altering the state at
that stage. The bit remains locally constant over an open neighborhood
which avoids this vertex.
-/

section

open Set Function Filter TopologicalSpace Topology

variable {G : Graph}

namespace Graph

/-- The bit assigned to transitions between copies zero and one. -/
def switch (i j : Fin 3) : ZMod 2 :=
  if (i = 0 ∧ j = 1) ∨ (i = 1 ∧ j = 0) then 1 else 0

theorem switch_symm : ∀ i j, switch i j = switch j i := by decide

theorem switch_loop : ∀ i, switch i i = 0 := by decide

open Classical in
/-- Observe just the indicated transition at one vertex. -/
def marker (a : G) : Test G.triple where
  val x y := if x.1 = a ∧ y.1 = a then switch x.2 y.2 else 0
  symm x y := ite_congr (propext and_comm) (fun _ ↦ switch_symm _ _) (fun _ ↦ rfl)
  loop x := by rw [switch_loop, ite_self]

theorem marker_off {a : G} {x y : G.triple} (h : forget x ≠ a) : (marker a).val x y = 0 :=
  ite_eq_right (fun he ↦ h he.1)

/-- Walk once around the triangle of copies over a vertex. -/
def triangle (a : G) : Walk (G := G.triple) (a, 0) (a, 0) :=
  let e (i j) : G.triple.edge (a, i) (a, j) := G.loop a
  ((Walk.step (e 0 1)).join (.step (e 1 2))).join (.step (e 2 0))

theorem triangle_charge (a : G) : (triangle a).charge (marker a) = 1 := by
  have he (i j : Fin 3) : (marker a).val (a, i) (a, j) = switch i j :=
    ite_eq_left ⟨rfl, rfl⟩
  change (marker a).val (a, 0) (a, 1) + (marker a).val (a, 1) (a, 2) +
    (marker a).val (a, 2) (a, 0) = 1
  rw [he, he, he]
  decide

theorem triangle_down (a : G) : push forget (triangle a).charge = 0 := by
  have h : (triangle a).Inside {x | forget x = a} :=
    ⟨⟨⟨rfl, rfl⟩, rfl, rfl⟩, rfl, rfl⟩
  exact h.charge_const

end Graph

namespace Tower

variable (T : Tower)

/-- All points having no representative over the remote vertex. -/
def near := T.inside 0 (fun s ↦ s.pos ≠ T.far)

theorem near_open : IsOpen T.near := T.open_inside _ _

theorem near_base : T.point T.base ∈ T.near := by
  intro x e hx
  have he := (T.point_eq.mp e.symm 0).1
  rw [hx] at he
  exact T.apart he

variable {T}

/-- At every stage there is a later bit, constant on equivalence classes
near the root and distinguishing a thread in the root cylinder. -/
theorem Generic.marker (h : T.Generic) (n : ℕ) :
    ∃ (m : ℕ) (f : Test (T.G m)) (y : T.Raw), T.read n y = T.read n T.base ∧
      (T.read m y).charge f = 1 ∧
      ∀ u v, T.point u ∈ T.near → T.point v = T.point u →
        (T.read m v).charge f = (T.read m u).charge f := by
  let D := T.G n
  obtain ⟨a, ha⟩ := (T.proj_epi (Nat.zero_le n)).surj T.far
  obtain ⟨m, e, q, hq, eq⟩ := h.above D.epi_forget
  obtain ⟨r, hr⟩ := hq.surj (a, 0)
  obtain ⟨u, hu⟩ := hq.lift_charge (Graph.triangle a) hr hr
  obtain ⟨v⟩ := (T.conn m).walk (T.root m) r
  let w := (v.join u).join v.rev
  have hw : push q w.charge = (Graph.triangle a).charge := by
    rw [show w.charge = u.charge from v.conjugate u, hu]
  obtain ⟨y, hy⟩ := T.realizes (n := m) (s := ⟨T.root m, w.charge⟩) ⟨w, rfl⟩
  change T.read m y = _ at hy
  refine ⟨m, (Graph.marker a).pull q, y, ?_, ?_, ?_⟩
  · rw [← T.read_proj e y, hy]
    refine State.ext (T.proj_root e) ?_
    change push (T.proj e) w.charge = 0
    rw [← eq, push_comp, hw, Graph.triangle_down]
  · rw [hy]
    exact (congrFun hw (Graph.marker a)).trans (Graph.triangle_charge a)
  intro s t hs ht
  have ho : Graph.forget (q (T.read m s).pos) ≠ a := by
    intro he
    have eh : T.proj e (T.read m s).pos = a := (congrFun eq _).symm.trans he
    rw [T.read_pos] at eh
    exact hs s rfl (by rw [← T.read_pos (Nat.zero_le n) s, eh, ha])
  have he := (T.point_eq.mp ht.symm m).2
  rw [he, Pi.add_apply]
  exact add_eq_left.mpr (Graph.marker_off ho)

/-- Arbitrarily close threads can be distinguished by a bit that cannot
change on any connected set within the chosen open neighborhood. -/
theorem Generic.not_locallyConnected (h : T.Generic) : ¬ LocallyConnectedSpace T.Space := by
  intro hl
  obtain ⟨U, hu, ho, hx, hc⟩ := locallyConnectedSpace_iff_subsets_isOpen_isConnected.mp hl
    _ _ (T.near_open.mem_nhds T.near_base)
  obtain ⟨n, hn⟩ := T.cylinder (ho.preimage T.point_cont)
    (show T.base ∈ T.point ⁻¹' U from hx)
  obtain ⟨m, f, y, hy, he, eq⟩ := h.marker n
  have hy' : T.point y ∈ U := hn y hy
  let V := T.inside m (fun s ↦ s.charge f = 0)
  let W := T.inside m (fun s ↦ s.charge f ≠ 0)
  have hv : T.point T.base ∈ V := fun z hz ↦ eq _ _ (hu hx) hz
  have hw : T.point y ∈ W := fun z hz h' ↦
    one_ne_zero (he.symm.trans ((eq _ _ (hu hy') hz).symm.trans h'))
  have hs : U ⊆ V ∪ W := by
    intro a ha
    obtain ⟨u, rfl⟩ := T.point_surj a
    by_cases h : (T.read m u).charge f = 0
    · exact .inl fun _ e ↦ (eq _ _ (hu ha) e).trans h
    exact .inr fun _ e h' ↦ h ((eq _ _ (hu ha) e).symm.trans h')
  obtain ⟨z, -, hz, hz'⟩ := hc.isPreconnected _ _ (T.open_inside m _) (T.open_inside m _)
    hs ⟨_, hx, hv⟩ ⟨_, hy', hw⟩
  obtain ⟨t, ht⟩ := T.point_surj z
  exact hz' t ht (hz t ht)

end Tower

end

/-! ## A homogeneous arcwise connected curve without local connectedness

Prajs proved the existence of such a curve in the American Journal
of Mathematics (2002). We give a construction using mod-two edge
charges over an inverse sequence of finite graphs.
-/

section

open Set Function Filter TopologicalSpace Topology

/-- Arcwise connected homogeneous curves need not be locally connected. -/
theorem exists_curve :
    ∃ (X : Type) (_ : TopologicalSpace X), Nontrivial X ∧ CompactSpace X ∧
      ConnectedSpace X ∧ T2Space X ∧ MetrizableSpace X ∧ HomogeneousSpace X ∧
      ArcConnectedSpace X ∧ CoveringDimLe X 1 ∧ ¬ CoveringDimLe X 0 ∧
      ¬ LocallyConnectedSpace X := by
  obtain ⟨T, h⟩ := Tower.exists_generic
  let : PathPreconnectedSpace T.Space := ⟨PathConnectedSpace.joined⟩
  let : InjectivelyPathConnectedSpace T.Space :=
    injectivelyPathConnectedSpace_of_t2_pathPreconnected
  exact ⟨T.Space, inferInstance, inferInstance, inferInstance, inferInstance, inferInstance,
    inferInstance, ⟨h.homogeneous⟩, ArcConnectedSpace.of_injectivelyPathConnectedSpace,
    T.dim_le, MarkedSheets.not_coveringDimLe_zero, h.not_locallyConnected⟩

end

end TopologyByExample.PrajsCurve
