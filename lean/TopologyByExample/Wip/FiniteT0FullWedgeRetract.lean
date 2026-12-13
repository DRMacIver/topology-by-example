/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.CWComplexProperties

/-!
# Wedges along an open point

A space `W` is an *open wedge* of `A` and `B` at `p` when `A` and `B` are open, cover `W` and meet
exactly in `p` (so `p` is an open point). For finite T₀ spaces with the upper-set topology this is
the one-point union of two spaces glued at a maximal point of each.

Collapsing `B` to `p` is a continuous retraction of `W` onto `A`. Hence `A` and `B` are retracts of
`W`: maps into them that become homotopic in `W` are already homotopic in them, and asphericity of
`W` passes to `A` and `B`.

## Main results

* `TopologyByExample.Wedge.IsOpenWedge`: the open wedge decomposition.
* `TopologyByExample.Wedge.IsOpenWedge.retraction`: the retraction of `W` onto `A`.
* `TopologyByExample.Wedge.homotopic_of_mapGenLoop_homotopic`: a map with a left inverse is
  injective on homotopy classes of generalized loops.
* `TopologyByExample.Wedge.IsOpenWedge.asphericalSpace_left`,
  `TopologyByExample.Wedge.IsOpenWedge.asphericalSpace_right`: the pieces of an aspherical open
  wedge are aspherical.

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public section

open Set Topology

namespace TopologyByExample.Wedge

universe u v

section GenLoop

variable {A : Type u} {X : Type v} [TopologicalSpace A] [TopologicalSpace X]

/-- The image of a generalized loop under a continuous map. -/
def mapGenLoop (f : C(A, X)) {n : ℕ} {a : A} (p : GenLoop (Fin n) A a) :
    GenLoop (Fin n) X (f a) :=
  ⟨f.comp p.val, fun t ht ↦ congrArg f (p.property t ht)⟩

@[simp]
theorem mapGenLoop_apply (f : C(A, X)) {n : ℕ} {a : A} (p : GenLoop (Fin n) A a)
    (t : Fin n → unitInterval) : mapGenLoop f p t = f (p t) :=
  rfl

/-- Homotopic generalized loops have homotopic images. -/
theorem mapGenLoop_homotopic (f : C(A, X)) {n : ℕ} {a : A} {p q : GenLoop (Fin n) A a}
    (h : GenLoop.Homotopic p q) : GenLoop.Homotopic (mapGenLoop f p) (mapGenLoop f q) := by
  obtain ⟨H⟩ := h
  exact ⟨H.compContinuousMap f⟩

/-- A map with a continuous left inverse is injective on homotopy classes of generalized loops. -/
theorem homotopic_of_mapGenLoop_homotopic (s : C(A, X)) (r : C(X, A)) (hrs : ∀ a, r (s a) = a)
    {n : ℕ} {a : A} {p q : GenLoop (Fin n) A a}
    (h : GenLoop.Homotopic (mapGenLoop s p) (mapGenLoop s q)) : GenLoop.Homotopic p q := by
  obtain ⟨H⟩ := h
  have hp : r.comp (mapGenLoop s p).val = p.val := ContinuousMap.ext fun t ↦ hrs (p t)
  have hq : r.comp (mapGenLoop s q).val = q.val := ContinuousMap.ext fun t ↦ hrs (q t)
  exact ⟨(H.compContinuousMap r).cast hp hq⟩

/-- A retract of a space with trivial `n`-th homotopy group has trivial `n`-th homotopy group. -/
theorem subsingleton_homotopyGroup_of_leftInverse (s : C(A, X)) (r : C(X, A))
    (hrs : ∀ a, r (s a) = a) {n : ℕ} {a : A} (h : Subsingleton (HomotopyGroup.Pi n X (s a))) :
    Subsingleton (HomotopyGroup.Pi n A a) := by
  refine ⟨fun x y ↦ ?_⟩
  obtain ⟨p, rfl⟩ := Quotient.exists_rep x
  obtain ⟨q, rfl⟩ := Quotient.exists_rep y
  exact Quotient.sound (homotopic_of_mapGenLoop_homotopic s r hrs
    (Quotient.exact (h.elim (Quotient.mk _ (mapGenLoop s p)) (Quotient.mk _ (mapGenLoop s q)))))

end GenLoop

/-- `W` is the union of the open sets `A` and `B`, which meet exactly in `p`. -/
structure IsOpenWedge {W : Type u} [TopologicalSpace W] (A B : Set W) (p : W) : Prop where
  isOpen_left : IsOpen A
  isOpen_right : IsOpen B
  union_eq : A ∪ B = univ
  inter_eq : A ∩ B = {p}

namespace IsOpenWedge

variable {W : Type u} [TopologicalSpace W] {A B : Set W} {p : W}

theorem symm (h : IsOpenWedge A B p) : IsOpenWedge B A p :=
  ⟨h.isOpen_right, h.isOpen_left, by rw [union_comm, h.union_eq], by rw [inter_comm, h.inter_eq]⟩

theorem mem_inter (h : IsOpenWedge A B p) : p ∈ A ∩ B := by
  rw [h.inter_eq]
  exact mem_singleton p

theorem mem_left (h : IsOpenWedge A B p) : p ∈ A := h.mem_inter.1

theorem mem_right (h : IsOpenWedge A B p) : p ∈ B := h.mem_inter.2

theorem eq_of_mem_of_mem (h : IsOpenWedge A B p) {w : W} (hA : w ∈ A) (hB : w ∈ B) : w = p := by
  have hw : w ∈ A ∩ B := ⟨hA, hB⟩
  rwa [h.inter_eq] at hw

theorem mem_right_of_notMem_left (h : IsOpenWedge A B p) {w : W} (hw : w ∉ A) : w ∈ B := by
  have hw' : w ∈ A ∪ B := by
    rw [h.union_eq]
    exact mem_univ w
  exact hw'.resolve_left hw

/-- The wedge point is open. -/
theorem isOpen_singleton (h : IsOpenWedge A B p) : IsOpen ({p} : Set W) :=
  h.inter_eq ▸ h.isOpen_left.inter h.isOpen_right

open Classical in
/-- The map collapsing `B` to the wedge point, as a self-map of `W`. -/
noncomputable def retractFun (A : Set W) (p : W) (w : W) : W := if w ∈ A then w else p

omit [TopologicalSpace W] in
theorem retractFun_of_mem {w : W} (hw : w ∈ A) : retractFun A p w = w := by
  simp [retractFun, hw]

omit [TopologicalSpace W] in
theorem retractFun_of_notMem {w : W} (hw : w ∉ A) : retractFun A p w = p := by
  simp [retractFun, hw]

theorem retractFun_of_mem_right (h : IsOpenWedge A B p) {w : W} (hw : w ∈ B) :
    retractFun A p w = p := by
  by_cases hA : w ∈ A
  · rw [retractFun_of_mem hA]
    exact h.eq_of_mem_of_mem hA hw
  · exact retractFun_of_notMem hA

theorem retractFun_mem (h : IsOpenWedge A B p) (w : W) : retractFun A p w ∈ A := by
  by_cases hA : w ∈ A
  · rw [retractFun_of_mem hA]
    exact hA
  · rw [retractFun_of_notMem hA]
    exact h.mem_left

theorem continuous_retractFun (h : IsOpenWedge A B p) : Continuous (retractFun A p) := by
  rw [← continuousOn_univ, ← h.union_eq]
  refine ContinuousOn.union_of_isOpen ?_ ?_ h.isOpen_left h.isOpen_right
  · exact continuousOn_id.congr fun w hw ↦ retractFun_of_mem hw
  · exact continuousOn_const.congr fun w hw ↦ h.retractFun_of_mem_right hw

/-- The retraction of an open wedge onto its first piece, collapsing the second piece to the
wedge point. -/
noncomputable def retraction (h : IsOpenWedge A B p) : C(W, A) :=
  ⟨fun w ↦ ⟨retractFun A p w, h.retractFun_mem w⟩,
    h.continuous_retractFun.subtype_mk _⟩

/-- The inclusion of a subspace. -/
def incl (A : Set W) : C(A, W) := ⟨Subtype.val, continuous_subtypeVal⟩

theorem retraction_incl (h : IsOpenWedge A B p) (a : A) : h.retraction (incl A a) = a :=
  Subtype.ext (retractFun_of_mem a.property)

theorem retraction_of_mem_right (h : IsOpenWedge A B p) {w : W} (hw : w ∈ B) :
    (h.retraction w : W) = p :=
  h.retractFun_of_mem_right hw

/-- Generalized loops in `A` that become homotopic in `W` are homotopic in `A`. -/
theorem homotopic_of_incl (h : IsOpenWedge A B p) {n : ℕ} {a : A} {f g : GenLoop (Fin n) A a}
    (hfg : GenLoop.Homotopic (mapGenLoop (incl A) f) (mapGenLoop (incl A) g)) :
    GenLoop.Homotopic f g :=
  homotopic_of_mapGenLoop_homotopic (incl A) h.retraction h.retraction_incl hfg

/-- The first piece of an aspherical open wedge is aspherical. -/
theorem asphericalSpace_left (h : IsOpenWedge A B p) [hW : AsphericalSpace W] :
    AsphericalSpace A :=
  ⟨fun a n hn ↦ subsingleton_homotopyGroup_of_leftInverse (incl A) h.retraction h.retraction_incl
    (hW.out a n hn)⟩

/-- The second piece of an aspherical open wedge is aspherical. -/
theorem asphericalSpace_right (h : IsOpenWedge A B p) [AsphericalSpace W] :
    AsphericalSpace B :=
  h.symm.asphericalSpace_left

end IsOpenWedge

end TopologyByExample.Wedge
