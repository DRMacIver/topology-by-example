/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module


public import TopologyByExample.OpenProblems.Resolved.ConeCompacta
public import TopologyByExample.OpenProblems.Resolved.SouslinSuccessors

/-!
# A Souslin tree with fans

Let `T` be a normal Souslin tree with the tree topology. To each node `t` on a successor level we
attach `ω₁` isolated points which converge to `t`, and we add one point at infinity. The result is
a compact Hausdorff scattered space, by `ConeCompacta`. This file describes neighbourhoods of
its points.

This file was written by Claude Opus 5.6 (Anthropic's AI model) working under the direction of
Deklan Webster.
-/


public section

open Set Filter Topology TopologicalSpace

namespace TopologyByExample.OpenProblems.Resolved.SouslinFans

open SuslinLine BranchSums SouslinSuccessors ConeSystem

variable {T : BinarySouslinTree}

variable (T) in
/-- The points: the point at infinity, the nodes, and the points of the fans. -/
inductive Pt where
  /-- The point at infinity. -/
  | top : Pt
  /-- The nodes. -/
  | node (t : T.Node) : Pt
  /-- The points attached to a node on a successor level. -/
  | fan (t : T.Node) (h : IsSucc t) (ξ : OmegaOne) : Pt

/-- The cones of the points. -/
@[expose] def Rel : Pt T → Pt T → Prop
  | _, .top => True
  | .node s, .node t => T.Prefix s t
  | .fan s _ _, .node t => T.Prefix s t
  | .fan s _ ξ, .fan t _ η => s = t ∧ ξ = η
  | _, _ => False

/-- The node below which a point lies. -/
@[expose] def proj : Pt T → Option T.Node
  | .top => none
  | .node t => some t
  | .fan t _ _ => some t

theorem rel_node {y : Pt T} {t : T.Node} :
    Rel y (.node t) ↔ ∃ u, proj y = some u ∧ T.Prefix u t := by
  cases y <;> simp [Rel, proj]

theorem rel_fan {y : Pt T} {t : T.Node} {h : IsSucc t} {ξ : OmegaOne} :
    Rel y (.fan t h ξ) ↔ y = .fan t h ξ := by
  cases y <;> simp [Rel]

theorem rel_top (y : Pt T) : Rel y .top := by cases y <;> trivial

theorem top_rel {y : Pt T} : Rel .top y ↔ y = .top := by cases y <;> simp [Rel]

/-- The rank which shows that the order is well founded. -/
private def rank : Pt T → WithTop (WithBot OmegaOne)
  | .top => ⊤
  | .node t => ((T.height t : WithBot OmegaOne) : WithTop (WithBot OmegaOne))
  | .fan _ _ _ => ((⊥ : WithBot OmegaOne) : WithTop (WithBot OmegaOne))

private theorem rank_lt {y p : Pt T} (h : Rel y p) (hne : y ≠ p) : rank y < rank p := by
  cases p with
  | top =>
    cases y with
    | top => exact (hne rfl).elim
    | _ => exact WithTop.coe_lt_top _
  | node t =>
    cases y with
    | top => exact h.elim
    | node s =>
      exact WithTop.coe_lt_coe.2 (WithBot.coe_lt_coe.2 (height_lt h fun h1 ↦ hne (h1 ▸ rfl)))
    | fan s _ _ => exact WithTop.coe_lt_coe.2 (WithBot.bot_lt_coe _)
  | fan t _ _ => exact (hne (rel_fan.1 h)).elim

theorem coneOrder (T : BinarySouslinTree) : ConeOrder (Rel (T := T)) where
  refl p := by
    cases p with
    | top => trivial
    | node t => exact T.prefix_refl t
    | fan t _ ξ => exact ⟨rfl, rfl⟩
  trans p q r h1 h2 := by
    cases r with
    | top => exact rel_top _
    | fan t h ξ => rwa [rel_fan.1 h2] at h1
    | node t =>
      obtain ⟨u, hu, hut⟩ := rel_node.1 h2
      cases q with
      | top => cases hu
      | node s =>
        cases hu
        obtain ⟨v, hv, hvs⟩ := rel_node.1 h1
        exact rel_node.2 ⟨v, hv, T.prefix_trans hvs hut⟩
      | fan s h ξ => rwa [rel_fan.1 h1]
  wf := Subrelation.wf (fun h ↦ rank_lt h.1 h.2) (InvImage.wf rank wellFounded_lt)
  meet p q hpq hqp := by
    cases p with
    | top => exact (hqp (rel_top _)).elim
    | fan t h ξ =>
      exact ⟨∅, finite_empty, by simp, fun y hy hyq ↦ (hpq (rel_fan.1 hy ▸ hyq)).elim⟩
    | node s =>
      cases q with
      | top => exact (hpq (rel_top _)).elim
      | fan t h ξ =>
        exact ⟨∅, finite_empty, by simp, fun y hy hyq ↦ (hqp (rel_fan.1 hyq ▸ hy)).elim⟩
      | node t =>
        obtain ⟨a, ha, hb⟩ := exists_bound hpq
        obtain ⟨m, hm, hms⟩ := T.initial s a ha.le
        refine ⟨{.node m}, finite_singleton _, ?_, fun y hy hyq ↦ ⟨_, rfl, ?_⟩⟩
        · rintro _ rfl
          refine ⟨hms, fun h1 ↦ ?_⟩
          cases h1
          exact ha.ne' hm
        · obtain ⟨u, hu, hus⟩ := rel_node.1 hy
          obtain ⟨v, hv, hvt⟩ := rel_node.1 hyq
          obtain rfl : u = v := Option.some_injective _ (hu.symm.trans hv)
          exact rel_node.2 ⟨u, hu, prefix_of_height_le hus hms (hm ▸ hb u hus hvt)⟩
  top := ⟨.top, rel_top⟩

variable (T) in
/-- The space. -/
abbrev X : Type := Sp (Rel (T := T))

instance : CompactSpace (X T) := (coneOrder T).compactSpace
instance : T2Space (X T) := (coneOrder T).t2Space
instance : ScatteredSpace (X T) := (coneOrder T).scatteredSpace

/-! ### Neighbourhoods -/

theorem isOpen_fan (t : T.Node) (h : IsSucc t) (ξ : OmegaOne) :
    IsOpen ({Pt.fan t h ξ} : Set (X T)) := by
  have h1 : ({Pt.fan t h ξ} : Set (X T)) = Sp.cone Rel (.fan t h ξ) :=
    Set.ext fun y ↦ rel_fan.symm
  rw [h1]
  exact (Sp.isClopen_cone _).isOpen

/-- Every neighbourhood of `t` contains almost all points attached to `t`. -/
theorem finite_fan {t : T.Node} (h : IsSucc t) {U : Set (X T)} (hU : IsOpen U)
    (ht : (Pt.node t : X T) ∈ U) : {ξ | (Pt.fan t h ξ : X T) ∉ U}.Finite := by
  obtain ⟨Q, hQ, hQt, hQU⟩ := (coneOrder T).exists_finite hU ht
  refine (hQ.biUnion (t := fun q ↦ {ξ | Rel (Pt.fan t h ξ) q}) fun q hq ↦ ?_).subset
    fun ξ hξ ↦ ?_
  · cases q with
    | top => exact (hQt _ hq (rel_top _)).elim
    | node u => exact (finite_empty).subset fun ξ hξ ↦ hQt _ hq hξ
    | fan u hu η => exact (finite_singleton η).subset fun ξ hξ ↦ And.right hξ
  · by_contra h1
    exact hξ (hQU _ (T.prefix_refl t) fun q hq h2 ↦ h1 (mem_iUnion₂.2 ⟨q, hq, h2⟩))

/-- Every neighbourhood of `t` contains an interval below `t`, except for points attached to `t`. -/
theorem exists_interval {t : T.Node} (h0 : ∃ β, β < T.height t) {U : Set (X T)} (hU : IsOpen U)
    (ht : (Pt.node t : X T) ∈ U) : ∃ β < T.height t, ∀ y : Pt T, ∀ v, proj y = some v →
      T.Prefix v t → β < T.height v → (v = t → y = .node t) → (y : X T) ∈ U := by
  obtain ⟨Q, hQ, hQt, hQU⟩ := (coneOrder T).exists_finite hU ht
  suffices h : ∀ Q : Set (Pt T), Q.Finite → (∀ q ∈ Q, ¬ Rel (.node t) q) →
      ∃ β < T.height t, ∀ y : Pt T, ∀ v, proj y = some v → T.Prefix v t → β < T.height v →
        (v = t → y = .node t) → ∀ q ∈ Q, ¬ Rel y q by
    obtain ⟨β, hβ, hy⟩ := h Q hQ hQt
    exact ⟨β, hβ, fun y v hv hvt hβv hyt ↦
      hQU y (rel_node.2 ⟨v, hv, hvt⟩) (hy y v hv hvt hβv hyt)⟩
  intro Q hQ
  induction Q, hQ using Set.Finite.induction_on with
  | empty =>
    obtain ⟨β, hβ⟩ := h0
    exact fun _ ↦ ⟨β, hβ, by simp⟩
  | @insert q Q _ _ ih =>
    intro hq
    obtain ⟨β, hβ, h1⟩ := ih fun r hr ↦ hq r (mem_insert_of_mem _ hr)
    have h2 : ∃ β < T.height t, ∀ y : Pt T, ∀ v, proj y = some v → T.Prefix v t →
        β < T.height v → (v = t → y = .node t) → ¬ Rel y q := by
      have h3 := hq q (mem_insert _ _)
      cases q with
      | top => exact (h3 (rel_top _)).elim
      | node u =>
        obtain ⟨γ, hγ, h4⟩ := exists_bound h3
        refine ⟨γ, hγ, fun y v hv hvt hγv _ hy ↦ ?_⟩
        obtain ⟨w, hw, hwu⟩ := rel_node.1 hy
        obtain rfl : v = w := Option.some_injective _ (hv.symm.trans hw)
        exact not_le.2 hγv (h4 v hvt hwu)
      | fan u hu η =>
        by_cases hut : T.height u < T.height t
        · refine ⟨_, hut, fun y v hv hvt hγv _ hy ↦ ?_⟩
          rw [rel_fan.1 hy] at hv
          cases hv
          exact lt_irrefl _ hγv
        · refine ⟨β, hβ, fun y v hv hvt _ hyt hy ↦ ?_⟩
          rw [rel_fan.1 hy] at hv
          cases hv
          have h5 := hyt (eq_of_prefix hvt (not_lt.1 hut))
          rw [rel_fan.1 hy] at h5
          cases h5
    obtain ⟨γ, hγ, h4⟩ := h2
    refine ⟨max β γ, max_lt hβ hγ, fun y v hv hvt hm hyt r hr ↦ ?_⟩
    rcases hr with rfl | hr
    · exact h4 y v hv hvt ((le_max_right _ _).trans_lt hm) hyt
    · exact h1 y v hv hvt ((le_max_left _ _).trans_lt hm) hyt r hr

end TopologyByExample.OpenProblems.Resolved.SouslinFans
