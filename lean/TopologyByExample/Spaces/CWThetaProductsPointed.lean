/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.CWCompactLandmarks
public import TopologyByExample.Theorems.CWCompactTheorems

/-!
# H-spaces and retractions with path-connected fibers

The homotopy extension property allows a section to be deformed to pass through the unit.
This yields a pointed homotopy retraction, enough to transport the H-space structure.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public noncomputable section

open Set Topology
open scoped unitInterval

namespace TopologyByExample.CWComplexes

variable {X Y : Type*} [TopologicalSpace X] [TopologicalSpace Y]

/-- Pointed homotopy domination transports H-space structures. -/
theorem hSpace_of_pointed_domination (m : HSpace Y) (r : C(Y, X)) (j : C(X, Y)) (e : X)
    (hr : r m.e = e) (hj : j e = m.e)
    (L : (ContinuousMap.id X).HomotopyRel (r.comp j) {e}) : AdmitsHSpaceStructure X := by
  let transport {f : C(Y, Y)} (K : f.HomotopyRel (ContinuousMap.id Y) {m.e}) :
      ((r.comp f).comp j).HomotopyRel (ContinuousMap.id X) {e} :=
    ContinuousMap.HomotopyRel.trans (f₀ := (r.comp f).comp j) (f₁ := r.comp j)
      { toFun := fun q ↦ r (K (q.1, j q.2))
        continuous_toFun := by fun_prop
        map_zero_left := fun x ↦ congrArg r (K.map_zero_left (j x))
        map_one_left := fun x ↦ congrArg r (K.map_one_left (j x))
        prop' := fun t x hx ↦ congrArg r (K.prop' t (j x) (by rw [show x = e from hx, hj]; rfl)) }
      L.symm
  exact ⟨⟨{
    hmul := ⟨fun q ↦ r (m.hmul (j q.1, j q.2)), by fun_prop⟩
    e := e
    hmul_e_e := by
      change r (m.hmul (j e, j e)) = e
      rw [hj, m.hmul_e_e, hr]
    eHmul := (transport m.eHmul).cast (ContinuousMap.ext fun x ↦ by
      change r (m.hmul (m.e, j x)) = r (m.hmul (j e, j x))
      rw [hj]) rfl
    hmulE := (transport m.hmulE).cast (ContinuousMap.ext fun x ↦ by
      change r (m.hmul (j x, m.e)) = r (m.hmul (j x, j e))
      rw [hj]) rfl }⟩⟩

variable [hX : CWComplexSpace X] [CompactSpace X] [HomogeneousSpace X]

/-- An H-space retract with a path to the section in each fiber inherits multiplication
when the retract is a compact homogeneous CW-complex. -/
theorem hSpace_of_fiber_paths (r₀ : C(Y, X)) (i : C(X, Y)) (hi : ∀ x, r₀ (i x) = x)
    (hpaths : ∀ y, ∃ γ : C(I, Y), γ 0 = i (r₀ y) ∧ γ 1 = y ∧ ∀ t, r₀ (γ t) = r₀ y)
    (h : AdmitsHSpaceStructure Y) : AdmitsHSpaceStructure X := by
  classical
  obtain ⟨m⟩ := h.out
  have : Nonempty X := ⟨r₀ m.e⟩
  have : T2Space X := hX.t2
  obtain ⟨e, R, himg, hzero, he⟩ := cw_compact_zeroCell_hepRetraction (X := X)
  obtain ⟨φ, hφ⟩ := HomogeneousSpace.out e (r₀ m.e)
  obtain ⟨γ, hγ₀, hγ₁, hγr⟩ := hpaths m.e
  let r : C(Y, X) := ⟨fun y ↦ φ.symm (r₀ y), by fun_prop⟩
  have hr : r m.e = e := φ.symm_apply_eq.mpr hφ.symm
  let p : C(X, X) := ⟨fun x ↦ (R (x, 1)).1, by fun_prop⟩
  let s : C(X, I) := ⟨fun x ↦ (R (x, 1)).2, by fun_prop⟩
  have hs : s e = 1 := by simp [s, he]
  have hps (x : X) : s x = 0 ∨ p x = e := himg (x, 1)
  let j : C(X, Y) := ⟨fun x ↦ if s x = 0 then i (φ (p x)) else γ (s x), by
    have hcover : {x | s x = 0} ∪ {x | p x = e} = univ := eq_univ_of_forall hps
    rw [← continuousOn_univ, ← hcover]
    refine ContinuousOn.union_of_isClosed ?_ ?_ (isClosed_eq s.continuous continuous_const)
      (isClosed_eq p.continuous continuous_const)
    · exact (i.continuous.comp (φ.continuous.comp p.continuous)).continuousOn.congr
        fun _ hx ↦ ite_eq_left hx
    · refine (γ.continuous.comp s.continuous).continuousOn.congr ?_
      intro x hx
      change p x = e at hx
      change (if s x = 0 then i (φ (p x)) else γ (s x)) = γ (s x)
      split_ifs with h
      · rw [hx, hφ, h, hγ₀]
      · rfl⟩
  have hj : j e = m.e := by simp [j, hs, hγ₁]
  have hrj : r.comp j = p := by
    ext x
    change φ.symm (r₀ (if s x = 0 then i (φ (p x)) else γ (s x))) = p x
    split_ifs with k
    · rw [hi, φ.symm_apply_apply]
    · rw [hγr, (hps x).resolve_left k]
      exact hr
  refine hSpace_of_pointed_domination m r j e hr hj ?_
  rw [hrj]
  exact
    { toFun := fun z ↦ (R (z.2, z.1)).1
      continuous_toFun := by fun_prop
      map_zero_left := fun x ↦ by simp [hzero]
      map_one_left := fun _ ↦ rfl
      prop' := by
        intro t x hx
        have hx' : x = e := hx
        subst x
        simp [he] }

/-- A stick attachment to a compact homogeneous CW-complex reflects being an H-space. -/
theorem cwStick_hSpace_imp {x₀ : X} (h : AdmitsHSpaceStructure (CWStick X x₀)) :
    AdmitsHSpaceStructure X := by
  have : T2Space X := hX.t2
  refine hSpace_of_fiber_paths ⟨WedgeAt.retractLeft, WedgeAt.continuous_retractLeft⟩
    ⟨WedgeAt.inl, WedgeAt.continuous_inl⟩ WedgeAt.retractLeft_inl ?_ h
  intro y
  let H := cwStickRetractHomotopy (X := X) (x₀ := x₀)
  refine ⟨⟨fun t ↦ H (t, y), by fun_prop⟩, H.map_zero_left y, H.map_one_left y, ?_⟩
  intro t
  change WedgeAt.retractLeft (WedgeAt.paste WedgeAt.inl (fun s : I ↦ WedgeAt.inr (t * s)) y) =
    WedgeAt.retractLeft y
  cases y <;> simp [WedgeAt.paste] <;> rfl

end TopologyByExample.CWComplexes
