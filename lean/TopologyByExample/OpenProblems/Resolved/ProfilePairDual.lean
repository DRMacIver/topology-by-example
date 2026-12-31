/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.OpenProblems.Resolved.ProfilePairCompact
import Mathlib.Tactic

/-!
# Every character of the word group comes from the pairing

Since all values are signs, the kernel of every character is open and
therefore contains the simultaneous kernel of finitely many coordinates.
We remove one of these coordinates at a time by multiplying by its
character when necessary. Finiteness of compact sets also gives continuity
of the identification of the group with its dual.

This file was written by Codex (OpenAI's AI model) working under the
direction of David R. MacIver.
-/

open Set Filter Topology Function

namespace TopologyByExample.OpenProblems.Resolved.SparsePairing


@[expose] public noncomputable section

theorem pairOne (x) : pair x 1 = 1 := by simp [pair]

theorem pairLeft (x y z) : pair (x * y) z = pair x z * pair y z := by
  rw [pairSymm,pairMul,pairSymm z x,pairSymm z y]

theorem pairCoordinate (i x) : pair (gen i) x = x.val i := by rw [pairSymm,pairGen]

theorem pairId (x) : pair 1 x = 1 := by rw [pairSymm,pairOne]

theorem pairSquare (x y) : pair x y * pair x y = 1 := by rw [← pairMul,bool,pairOne]

theorem charOne {f : G → Circle} (hm : ∀ x y, f (x * y) = f x * f y) : f 1 = 1 := by
  apply mul_left_cancel (a := f 1)
  rw [← hm,mul_one,mul_one]

theorem charSign {f : G → Circle} (hm : ∀ x y, f (x * y) = f x * f y) (x) :
    f x = 1 ∨ f x = -1 := circleSign (by rw [← hm,bool,charOne hm])

theorem unitRow {i : Index} {s : Finset Index} (hi : i ∉ s) :
    ∃ b : G, b.val i = -1 ∧ ∀ j ∈ s, b.val j = 1 := by
  obtain ⟨a,ha⟩ := rich (s.finite_toSet.insert i).countable (sparseFinite (finite_singleton i))
  refine ⟨gen a,(ha i (mem_insert _ _)).1 (mem_singleton _),
    fun j hj => (ha j (.inr hj)).2 ?_⟩
  rintro (rfl : j = i)
  exact hi hj

theorem represent (s : Finset Index) (f : G → Circle) (hm : ∀ x y, f (x * y) = f x * f y)
    (hk : ∀ x : G, (∀ i ∈ s, x.val i = 1) → f x = 1) :
    ∃ y, f = pair y := by
  induction s using Finset.induction_on generalizing f with
  | empty =>
    exact ⟨1,funext fun x => (hk x (by simp)).trans (pairId x).symm⟩
  | @insert i s hi ih =>
    obtain ⟨b,hb,hb'⟩ := unitRow hi
    obtain ⟨u,hu,hu'⟩ : ∃ u, pair u b = f b ∧
        ∀ x : G, x.val i = 1 → pair u x = 1 := by
      rcases charSign hm b with h | h
      · exact ⟨1,(pairId _).trans h.symm,fun _ _ => pairId _⟩
      exact ⟨gen i,(pairCoordinate _ _).trans (hb.trans h.symm),
        fun _ h => (pairCoordinate _ _).trans h⟩
    let d x := f x * pair u x
    have hd (x y) : d (x * y) = d x * d y := by
      unfold d
      rw [hm,pairMul,mul_mul_mul_comm]
    have hb₁ : d b = 1 := by
      rw [show d b = f b * pair u b from rfl, ← hu,pairSquare]
    have ht (x : G) (hx : ∀ j ∈ insert i s, x.val j = 1) : d x = 1 := by
      unfold d
      rw [hk _ hx,hu' _ (hx _ (Finset.mem_insert_self _ _)),one_mul]
    have hk' (x : G) (hx : ∀ j ∈ s, x.val j = 1) : d x = 1 := by
      rcases valueSign x i with h | h
      · apply ht
        intro j hj
        rcases Finset.mem_insert.mp hj with rfl | hj
        · exact h
        exact hx _ hj
      rw [← mul_one (d x),← hb₁,← hd,hb₁]
      apply ht
      intro j hj
      rcases Finset.mem_insert.mp hj with rfl | hj
      · change x.val j * b.val j = 1
        rw [h,hb,neg_mul_neg,one_mul]
      change x.val j * b.val j = 1
      rw [hx _ hj,hb' _ hj,one_mul]
    obtain ⟨y,hy⟩ := ih d hd hk'
    refine ⟨y * u,funext fun x => ?_⟩
    rw [pairLeft,← hy]
    exact (show f x * pair u x * pair u x = f x by rw [mul_assoc,pairSquare,mul_one]).symm

/-- The character group as a subspace of the continuous maps. -/
abbrev Dual := {χ : C(G, Circle) // ∀ x y : G, χ (x * y) = χ x * χ y}

/-- The character given by pairing with a fixed element. -/
def toDual (x : G) : Dual := ⟨⟨pair x,pairContinuous x⟩,pairMul x⟩

theorem toDualSurj : Surjective toDual := by
  intro χ
  have h : ∀ᶠ x in 𝓝 (1 : G), χ.val x ≠ -1 :=
    (χ.val.continuous.tendsto _).eventually (isOpen_ne.mem_nhds
      (show χ.val 1 ≠ -1 by rw [charOne χ.property]; exact minusNe.symm))
  obtain ⟨s,hs⟩ := cylinder h
  obtain ⟨x,hx⟩ := represent s χ.val χ.property
    (fun y hy => (charSign χ.property y).resolve_right (hs y hy))
  exact ⟨x,Subtype.ext (ContinuousMap.ext fun y => congrFun hx.symm y)⟩

theorem toDualInj : Injective toDual := by
  intro x y h
  apply Subtype.ext
  funext i
  exact (pairGen x i).symm.trans ((congrArg (fun χ : Dual => χ.val (gen i)) h).trans
    (pairGen y i))

theorem continuousCompact {X Y : Type} [TopologicalSpace X] [TopologicalSpace Y]
    (hk : ∀ K : Set Y, IsCompact K → K.Finite) (f : X → C(Y, Circle))
    (hf : ∀ y, Continuous (fun x => f x y)) : Continuous f := by
  apply ContinuousMap.continuous_compactOpen.mpr
  intro K hK U hU
  rw [show {x | MapsTo (f x) K U} = ⋂ y ∈ K, (fun x => f x y) ⁻¹' U by
    ext x
    rw [mem_iInter₂]
    exact ⟨fun h _ h' => h h', fun h _ h' => h _ h'⟩]
  exact (hk K hK).isOpen_biInter (fun y _ => hU.preimage (hf y))

theorem continuousDual : Continuous toDual := by
  apply Continuous.subtype_mk
  apply continuousCompact (fun _ h => compactFinite h)
  intro y
  change Continuous (fun x => pair x y)
  simp_rw [pairSymm _ y]
  exact pairContinuous y

/-- Identify the row group with its character group by the symmetric pairing. -/
def dualEquiv : G ≃ Dual := Equiv.ofBijective toDual ⟨toDualInj,toDualSurj⟩

theorem continuousDualInv : Continuous dualEquiv.symm := by
  apply Continuous.subtype_mk
  apply continuous_pi
  intro i
  have h : (fun χ : Dual => (dualEquiv.symm χ).val i) = (fun χ : Dual => χ.val (gen i)) := by
    funext χ
    obtain ⟨x,rfl⟩ := dualEquiv.surjective χ
    rw [dualEquiv.symm_apply_apply]
    exact (pairGen _ _).symm
  change Continuous (fun χ : Dual => (dualEquiv.symm χ).val i)
  rw [h]
  exact (continuous_eval_const (gen i)).comp continuous_subtypeVal

theorem dualFinite {K : Set Dual} (hk : IsCompact K) : K.Finite :=
  (compactFinite (hk.image continuousDualInv)).of_finite_image dualEquiv.symm.injective.injOn

end

end TopologyByExample.OpenProblems.Resolved.SparsePairing
