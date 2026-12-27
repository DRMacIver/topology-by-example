/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Model.Elements
public import TopologyByExample.Forcing.PartitionTight.Sets
public import TopologyByExample.Forcing.PartitionTight.Uniform
import TopologyByExample.Forcing.ProperModels.TraceReflect

/-!
# Positive tables for positive trees

Let `X` be a table which decides the nodes of a tree in a generic extension. If the tree is
positive, then it is also given by a table which is positive below all conditions. We change the
given table at the conditions below which it is nowhere positive.

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public section

universe u

namespace TopologyByExample.Forcing.PartitionTight

open TransitiveModel PPointLimit CreatureQSet Encodable ProperIteration PartitionForcing

/-- The table `T` is positive below all conditions, and the conditions which attach the empty node
are dense. -/
structure FullTable {V : Set ZFSet.{u}} [TransitiveModel V] (Q : ForcingPoset V)
    (C Ω T : ZFSet.{u}) : Prop where
  table : PosTable C Ω Q.P Q.le T Q.one []
  root : ∀ r ∈ Q.P, ∃ r', Q.Le r' r ∧ ZFSet.pair r' (nd []) ∈ T

/-- Each condition decides the nodes in the table `X`. -/
structure Decides {V : Set ZFSet.{u}} [TransitiveModel V] (Q : ForcingPoset V) (X : ZFSet.{u}) :
    Prop where
  down : ∀ r r' w, Q.Le r' r → ZFSet.pair r (nd w) ∈ X → ZFSet.pair r' (nd w) ∈ X
  dec : ∀ r ∈ Q.P, ∀ w, ZFSet.pair r (nd w) ∉ X → ∃ r', Q.Le r' r ∧ ∀ r'', Q.Le r'' r' →
    ZFSet.pair r'' (nd w) ∉ X

variable {V : Set ZFSet.{u}} [TransitiveModel V] {Q : ForcingPoset V}
  {C Ω X θ N p r u : ZFSet.{u}} {G : Set ZFSet.{u}} {w : Node}

/-- The conditions below which `X` is a positive table. -/
def posSet (Q : ForcingPoset V) (C Ω X : ZFSet.{u}) : ZFSet.{u} :=
  ZFSet.sep (fun r ↦ PosTable C Ω Q.P Q.le X r [] ∧ ZFSet.pair r (nd []) ∈ X) Q.P

/-- No stronger condition belongs to the set. -/
def Avoid (Q : ForcingPoset V) (A r : ZFSet.{u}) : Prop := ∀ r' ∈ Q.P, Q.Le r' r → r' ∉ A

/-- The table `X`, changed at the conditions below which it is nowhere positive. -/
def filled (Q : ForcingPoset V) (C Ω X : ZFSet.{u}) : ZFSet.{u} :=
  ZFSet.sep (fun z ↦ ∃ r ∈ Q.P, ∃ w ∈ ZFSet.omega.{u}, z = ZFSet.pair r w ∧
    ((r ∈ posSet Q C Ω X ∧ ZFSet.pair r w ∈ X) ∨ Avoid Q (posSet Q C Ω X) r))
    (ZFSet.prod Q.P ZFSet.omega)

/-- The pairs in the changed table. -/
theorem mem_filled : ZFSet.pair r (nd w) ∈ filled Q C Ω X ↔ r ∈ Q.P ∧
    ((r ∈ posSet Q C Ω X ∧ ZFSet.pair r (nd w) ∈ X) ∨ Avoid Q (posSet Q C Ω X) r) := by
  rw [filled, ZFSet.mem_sep, ZFSet.pair_mem_prod, and_iff_left (nd_mem_omega w)]
  refine and_congr_right fun hr ↦ ⟨?_, fun h ↦ ⟨r, hr, _, nd_mem_omega w, rfl, h⟩⟩
  rintro ⟨r₁, -, w₁, -, he, h⟩
  obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp he
  exact h

/-- The changed table belongs to the submodel. -/
theorem filled_mem (h : ArithModel V θ N) (hP : Q.P ∈ N) (hl : Q.le ∈ N) (hC : C ∈ N)
    (hΩ : Ω ∈ N) (hX : X ∈ N) : filled Q C Ω X ∈ N := by
  have hne := h.nonempty
  have hω := h.omega
  have h1 := h.stepSet_mem hC hΩ
  have h2 := h.oneStep_mem
  have h3 := h.initial_mem
  have h4 := prod_mem_submodel h.model hΩ hω
  have h5 : nd [] ∈ N := h.nat _
  have h6 : posSet Q C Ω X ∈ N := by
    have := sep_mem_model h.model hP (R := fun r ↦ PosF (stepSet C Ω) oneStep initial
      (ZFSet.prod Ω ZFSet.omega) Q.P Q.le X r (nd []) ∧ ZFSet.pair r (nd []) ∈ X)
      (by unfold PosF; bdef hne)
    convert this using 1
    unfold posSet
    simp only [posF_iff]
  exact sep_mem_model h.model (prod_mem_submodel h.model hP hω) (by
    unfold Avoid ForcingPoset.Le
    bdef hne)

private theorem posSet_down (hd : Decides Q X) (hr : r ∈ posSet Q C Ω X) (h : Q.Le u r) :
    u ∈ posSet Q C Ω X := by
  obtain ⟨hrP, h1, h2⟩ := ZFSet.mem_sep.mp hr
  have hQ : Preord Q.P Q.le := ⟨Q.le_refl, fun _ _ _ _ _ _ h h' ↦
    ForcingPoset.Le.trans (poset := Q) h h'⟩
  exact ZFSet.mem_sep.mpr ⟨h.mem_left, h1.mono hQ hrP h.mem_left h List.prefix_rfl,
    hd.down _ _ _ h h2⟩

/-- The changed table is positive below all conditions. -/
theorem fullTable_filled (hd : Decides Q X) : FullTable Q C Ω (filled Q C Ω X) := by
  have hdown {r r' : ZFSet.{u}} {w : Node} (h : Q.Le r' r)
      (hr : ZFSet.pair r (nd w) ∈ filled Q C Ω X) : ZFSet.pair r' (nd w) ∈ filled Q C Ω X := by
    obtain ⟨-, h1 | h1⟩ := mem_filled.mp hr
    · exact mem_filled.mpr ⟨h.mem_left, .inl ⟨posSet_down hd h1.1 h, hd.down _ _ _ h h1.2⟩⟩
    · exact mem_filled.mpr ⟨h.mem_left, .inr fun r'' hr'' hle ↦ h1 r'' hr'' (hle.trans h)⟩
  refine ⟨⟨fun r _ r' _ w _ h ↦ hdown h, fun r hr w x _ hw h ↦ ?_, fun r hr w _ hw h b hb m ↦ ?_⟩,
    fun r hr ↦ ?_⟩
  · obtain ⟨-, h1 | h1⟩ := mem_filled.mp h
    · exact mem_filled.mpr ⟨hr, .inl ⟨h1.1, (ZFSet.mem_sep.mp h1.1).2.1.closed r hr w x
        (Q.le_refl r hr) hw h1.2⟩⟩
    · exact mem_filled.mpr ⟨hr, .inr h1⟩
  · obtain ⟨-, h1 | h1⟩ := mem_filled.mp h
    · obtain ⟨r', hr', hle, x, hx, h2⟩ := (ZFSet.mem_sep.mp h1.1).2.1.ext r hr w
        (Q.le_refl r hr) hw h1.2 b hb m
      exact ⟨r', hr', hle, x, hx, mem_filled.mpr ⟨hr', .inl ⟨posSet_down hd h1.1 hle, h2⟩⟩⟩
    · obtain ⟨x, hx⟩ := exists_good C b m
      exact ⟨r, hr, Q.le_refl r hr, x, hx, mem_filled.mpr ⟨hr, .inr h1⟩⟩
  · by_cases h : Avoid Q (posSet Q C Ω X) r
    · exact ⟨r, Q.le_refl r hr, mem_filled.mpr ⟨hr, .inr h⟩⟩
    · unfold Avoid at h
      push Not at h
      obtain ⟨r', hr', hle, h1⟩ := h
      exact ⟨r', hle, mem_filled.mpr ⟨hr', .inl ⟨h1, (ZFSet.mem_sep.mp h1).2.2⟩⟩⟩

/-- If the tree is positive in the generic extension, then a condition in the generic set belongs
to the set of positive conditions. -/
theorem exists_mem_posSet (hd : Decides Q X) (hG : IsGeneric Q G) (hs : stepSet C Ω ∈ V)
    (hΩ : Ω ∈ V) (hX : X ∈ V)
    (hS : Positive C Ω {w | ∃ r ∈ G, ZFSet.pair r (nd w) ∈ X} []) :
    ∃ r ∈ G, r ∈ posSet Q C Ω X := by
  by_contra! hno
  have hne : nd [] ∈ V := zfNat_mem _
  have hP := Q.P_mem
  have hL := definable_le Q
  have h1 : oneStep ∈ V := by
    have h𝒩 := arithClosed_reals (V := V)
    exact nodeRel_mem (by arith h𝒩)
  have hZ : ZFSet.prod Ω ZFSet.omega ∈ V := prod_mem hΩ omega_mem
  -- Each condition outside the set has an extension which forces a failure of positivity.
  let W (r : ZFSet.{u}) := (∀ r' ∈ Q.P, Q.Le r' r → ZFSet.pair r' (nd []) ∉ X) ∨
    (∃ w ∈ ZFSet.omega.{u}, ∃ u ∈ ZFSet.omega.{u}, ZFSet.pair w u ∈ oneStep ∧ ZFSet.pair r u ∈ X ∧
      ∀ r' ∈ Q.P, Q.Le r' r → ZFSet.pair r' w ∉ X) ∨
    ∃ w ∈ ZFSet.omega.{u}, ZFSet.pair r w ∈ X ∧ ∃ z ∈ ZFSet.prod Ω ZFSet.omega,
      ∀ r' ∈ Q.P, Q.Le r' r → ∀ u ∈ ZFSet.omega.{u}, ZFSet.pair z (ZFSet.pair w u) ∈ stepSet C Ω →
        ZFSet.pair r' u ∉ X
  have hW : Definable1 V W := by
    unfold W
    zfdef [hL]
  have hfail : ∀ r ∈ Q.P, r ∉ posSet Q C Ω X → ∃ r', Q.Le r' r ∧ W r' := by
    intro r hr hrA
    by_contra! hc
    have h0 : ZFSet.pair r (nd []) ∈ X := by
      by_contra h
      obtain ⟨r', h1, h2⟩ := hd.dec r hr [] h
      exact hc r' h1 (.inl fun r'' _ ↦ h2 r'')
    refine hrA (ZFSet.mem_sep.mpr ⟨hr, ⟨fun a _ a' _ w _ h ↦ hd.down _ _ _ h,
      fun a ha w x har _ h ↦ ?_, fun a ha w har _ h b hb m ↦ ?_⟩, h0⟩)
    · by_contra h'
      obtain ⟨a', h1, h2⟩ := hd.dec a ha w h'
      exact hc a' (ForcingPoset.Le.trans (poset := Q) h1 har) (.inr (.inl ⟨_, nd_mem_omega w, _,
        nd_mem_omega (w ++ [x]), mem_nodeRel.mpr ⟨x, rfl⟩, hd.down _ _ _ h1 h,
        fun r'' _ ↦ h2 r''⟩))
    · by_contra! h'
      refine hc a har (.inr (.inr ⟨_, nd_mem_omega w, h, _,
        ZFSet.pair_mem_prod.mpr ⟨hb, zfNat_mem_omega m⟩, fun a' ha' hle ↦ ?_⟩))
      refine forall_node.mpr fun u hu ↦ ?_
      obtain ⟨-, x, hx, rfl⟩ := mem_stepSet.mp hu
      exact h' a' ha' hle x hx
  obtain ⟨p, hp⟩ : ∃ p, p ∈ G := ⟨_, hG.one_mem⟩
  -- Below a condition in the generic set no condition is positive.
  obtain ⟨r, hr, hWr, -⟩ := hG.meets_definable_denseBelow hp
    (Q := fun r ↦ W r ∨ r ∈ posSet Q C Ω X) (by
      have : posSet Q C Ω X ∈ V := by
        have h2 : initial ∈ V := by
          have h𝒩 := arithClosed_reals (V := V)
          exact nodeRel_mem (by arith h𝒩)
        have hdf := definable_posF hs h1 h2 hZ hP Q.le_mem
        refine sep_mem_of_definable (?_ : Definable1 V _) hP
        have := (show Definable1 V fun r ↦ PosF (stepSet C Ω) oneStep initial
          (ZFSet.prod Ω ZFSet.omega) Q.P Q.le X r (nd []) ∧ ZFSet.pair r (nd []) ∈ X by
            zfdef [hdf])
        simpa only [posF_iff] using this
      zfdef [hW]) fun r hr _ ↦ by
      by_cases h : r ∈ posSet Q C Ω X
      · exact ⟨r, hr, Q.le_refl r hr, .inr h⟩
      · obtain ⟨r', h1, h2⟩ := hfail r hr h
        exact ⟨r', h1.mem_left, h1, .inl h2⟩
  have key {r' : ZFSet.{u}} (hr' : r' ∈ G) : ∃ a ∈ Q.P, Q.Le a r ∧ Q.Le a r' := by
    obtain ⟨a, ha, h1, h2⟩ := hG.directed hr hr'
    exact ⟨a, hG.subset ha, h1, h2⟩
  rcases hWr with (h | ⟨w, hw, u, hu, h1, h2, h3⟩ | ⟨w, hw, h1, z, hz, h2⟩) | h
  · obtain ⟨r', hr', h0⟩ := hS.root
    obtain ⟨a, ha, h1, h2⟩ := key hr'
    exact h a ha h1 (hd.down _ _ _ h2 h0)
  · obtain ⟨w, rfl⟩ := exists_node.mp ⟨w, hw, rfl⟩
    obtain ⟨u, rfl⟩ := exists_node.mp ⟨u, hu, rfl⟩
    obtain ⟨x, rfl⟩ := mem_nodeRel.mp h1
    obtain ⟨r', hr', h0⟩ := hS.closed w x List.nil_prefix ⟨r, hr, h2⟩
    obtain ⟨a, ha, h4, h5⟩ := key hr'
    exact h3 a ha h4 (hd.down _ _ _ h5 h0)
  · obtain ⟨w, rfl⟩ := exists_node.mp ⟨w, hw, rfl⟩
    obtain ⟨b, hb, m, hm, rfl⟩ := ZFSet.mem_prod.mp hz
    obtain ⟨m, rfl⟩ := mem_omega_iff.mp hm
    obtain ⟨x, hx, r', hr', h0⟩ := hS.ext w ⟨r, hr, h1⟩ List.nil_prefix b hb m
    obtain ⟨a, ha, h4, h5⟩ := key hr'
    exact h2 a ha h4 _ (nd_mem_omega (w ++ [x])) (mem_stepSet.mpr ⟨hb, x, hx, rfl⟩)
      (hd.down _ _ _ h5 h0)
  · exact hno r hr h

/-- The changed table gives the same tree. -/
theorem genTree_filled (hd : Decides Q X) (hG : IsGeneric Q G) (hp : p ∈ G)
    (hpA : p ∈ posSet Q C Ω X) :
    (∃ r ∈ G, ZFSet.pair r (nd w) ∈ filled Q C Ω X) ↔ ∃ r ∈ G, ZFSet.pair r (nd w) ∈ X := by
  constructor
  · rintro ⟨r, hr, h⟩
    obtain ⟨-, h | h⟩ := mem_filled.mp h
    · exact ⟨r, hr, h.2⟩
    · obtain ⟨a, ha, h1, h2⟩ := hG.directed hr hp
      exact (h a (hG.subset ha) h1 (posSet_down hd hpA h2)).elim
  · rintro ⟨r, hr, h⟩
    obtain ⟨a, ha, h1, h2⟩ := hG.directed hr hp
    exact ⟨a, ha, mem_filled.mpr ⟨hG.subset ha, .inl ⟨posSet_down hd hpA h2,
      hd.down _ _ _ h1 h⟩⟩⟩

end TopologyByExample.Forcing.PartitionTight
