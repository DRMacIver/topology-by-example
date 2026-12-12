/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.OpenProblems.Solutions.TbeOp0172.Double
public import TopologyByExample.OpenProblems.Solutions.TbeOp0172.Quotient
public import TopologyByExample.OpenProblems.Definitions

/-!
# Indecomposability of the limit of a cofinal tower of covers

A proper subcontinuum with interior misses a vertex cylinder and contains
another. The double cover that changes sheets only above the missed cylinder
induces a separation of this subcontinuum.

This file was written by Codex (OpenAI's AI model) working under the direction of Deklan Webster.
-/

@[expose] public noncomputable section

open Set Function Filter Topology TopologicalSpace

namespace TopologyByExample.OpenProblems.Solutions.TbeOp0172

namespace CoverTower

variable {T : Tower} (hT : T.Generic) {C : CoverTower T} (hc : C.Cofinal)
    (ht : ∀ {x y z : C.seq.Point}, C.seq.Adj x y → C.seq.Adj y z → C.seq.Adj x z)

include hT hc

theorem nontrivial_space : Nontrivial (C.seq.Space ht) := by
  let a : (C.r 0).E.V := Classical.arbitrary _
  obtain ⟨m, _, _, _, _, u, v, h⟩ := sheet_stage hT hc a
  obtain ⟨x,hx⟩ := C.seq.proj_onto m u
  obtain ⟨y,hy⟩ := C.seq.proj_onto m v
  refine ⟨C.seq.q ht x, C.seq.q ht y, fun e => h ?_⟩
  have h' := (C.seq.q_eq_iff ht).mp e m
  change x.val m = u at hx
  change y.val m = v at hy
  rw [hx, hy] at h'
  exact h'

/-- A cylinder outside a connected subset prevents it from containing any
other cylinder in full. -/
theorem no_cylinders {B : Set (C.seq.Space ht)} (hb : IsPreconnected B)
    {n : ℕ} (a b : (C.r n).E.V)
    (ha : ∀ x : C.seq.Point, x.val n = a → C.seq.q ht x ∉ B)
    (hi : ∀ x : C.seq.Point, x.val n = b → C.seq.q ht x ∈ B) : False := by
  obtain ⟨m, h, f, hs, hf, _⟩ := sheet_stage hT hc a
  let V (z : Bool) := C.seq.q ht '' {x : C.seq.Point | f (x.val m) = z}
  have hv (z : Bool) : IsClosed (V z) :=
    C.seq.isClosedMap_q ht _ ((isClosed_discrete {v : (C.seq.obj m).V | f v = z}).preimage
      (C.seq.continuous_proj m))
  have both (z : Bool) : (B ∩ V z).Nonempty := by
    obtain ⟨v,hv,he⟩ := hf b z
    obtain ⟨x,hx⟩ := C.seq.proj_onto m v
    refine ⟨C.seq.q ht x, hi x ?_, x, ?_, rfl⟩
    · exact (x.property h).symm.trans ((congrArg (C.π h) hx).trans hv)
    · exact (congrArg f hx).trans he
  have cov : B ⊆ V false ∪ V true := by
    intro p _
    obtain ⟨x, rfl⟩ := C.seq.surjective_q ht p
    cases e : f (x.val m) with
    | false => exact Or.inl ⟨x,e,rfl⟩
    | true => exact Or.inr ⟨x,e,rfl⟩
  obtain ⟨_,hp,⟨x,hx,rfl⟩,y,hy,e⟩ := isPreconnected_closed_iff.mp hb
    _ _ (hv false) (hv true) cov (both false) (both true)
  have hxy := (C.seq.q_eq_iff ht).mp e.symm m
  have hne : C.π h (x.val m) ≠ a := fun he => ha x ((x.property h).symm.trans he) hp
  have eq : false = true := hx.symm.trans ((hs _ _ hxy hne).trans hy)
  contradiction

theorem no_interior {B U : Set (C.seq.Space ht)}
    (hb : IsClosed B) (hconn : IsPreconnected B) (hp : B ≠ univ)
    (hu : IsOpen U) (hnu : U.Nonempty) (hsub : U ⊆ B) : False := by
  obtain ⟨p,hp⟩ := nonempty_compl.mpr hp
  obtain ⟨q,hq⟩ := hnu
  obtain ⟨x,rfl⟩ := C.seq.surjective_q ht p
  obtain ⟨y,rfl⟩ := C.seq.surjective_q ht q
  obtain ⟨k, _, hk⟩ := C.seq.cylinder_inside
    (hb.isOpen_compl.preimage (C.seq.continuous_q ht)) (x := x) hp 0
  obtain ⟨n, hkn, hn⟩ := C.seq.cylinder_inside
    (hu.preimage (C.seq.continuous_q ht)) (x := y) hq k
  refine no_cylinders hT hc ht hconn (x.val n) (y.val n) ?_ ?_
  · intro z hz
    exact hk z ((x.property hkn).symm.trans
      ((congrArg (C.seq.π hkn) hz.symm).trans (z.property hkn)))
  · exact fun z hz => hsub (hn z hz.symm)

/-- The adjacency quotient of a pointed-cofinal cover sequence over a generic
base is an indecomposable continuum. -/
theorem indecomp : IsIndecomposableContinuum (C.seq.Space ht) := by
  refine ⟨⟨nontrivial_space hT hc ht, inferInstance, inferInstance, inferInstance⟩, ?_⟩
  rintro ⟨_, A, B, ha, _, hpa, hb, hconn, hpb, he⟩
  refine no_interior hT hc ht hb.isClosed hconn.isPreconnected hpb
    ha.isClosed.isOpen_compl (nonempty_compl.mpr hpa) ?_
  intro x hx
  exact (show x ∈ A ∪ B by rw [he]; exact mem_univ x).resolve_left hx

end CoverTower

end TopologyByExample.OpenProblems.Solutions.TbeOp0172
