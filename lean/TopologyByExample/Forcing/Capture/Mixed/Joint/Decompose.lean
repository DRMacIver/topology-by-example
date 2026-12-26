/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Capture.Mixed.Joint.Pair
public import TopologyByExample.Forcing.Capture.Frame.Patterns.Joint

/-!
# Generics of a normalized product

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing.CaptureJoint

open TransitiveModel CapturePatterns CaptureCuts CaptureIteration

variable {V : Set ZFSet.{u}} [TransitiveModel V] {W : Set ZFSet.{u}} [TransitiveModel W]
  {M : CTM.{u}}
  {P Q R S : ForcingPoset V} {G J H' : Set ZFSet.{u}}
  {A B C D E F H I K L N T X Y Z a b c d e f i j k l m n p q r t u v w x y z
    α β γ δ κ θ σ τ : ZFSet.{u}}

/-- Normalization gives an internal order isomorphism. -/
theorem matching (P Q : ForcingPoset V) :
    OrderMatch (prodPoset P Q) (product P Q)
      (fun x y ↦ ∃ p ∈ P.P, ∃ q ∈ Q.P, x = ZFSet.pair p q ∧ y = pack p q) := by
  refine ⟨?_, ?_, ?_, ⟨_, P.one_mem_P, _, Q.one_mem_P, rfl, rfl⟩, ?_⟩
  · have hp := P.P_mem
    have hq := Q.P_mem
    zfdef [pack_def (V := V), pack_internal (V := V)]
  · intro x hx
    obtain ⟨p, hp, q, hq, rfl⟩ := ZFSet.mem_prod.mp hx
    refine ⟨_, ⟨mem_product.mpr ⟨hp, hq⟩, _, hp, _, hq, rfl, rfl⟩, ?_⟩
    rintro _ ⟨-, _, -, _, -, he, rfl⟩
    obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp he
    rfl
  · intro x hx
    obtain ⟨p, hp, q, hq, rfl⟩ := mem_points.mp hx
    refine ⟨_, ⟨ZFSet.pair_mem_prod.mpr ⟨hp, hq⟩, _, hp, _, hq, rfl, rfl⟩, ?_⟩
    rintro _ ⟨-, _, -, _, -, rfl, he⟩
    obtain ⟨rfl, rfl⟩ := pack_eq.mp he
    rfl
  rintro _ _ _ _ _ _ _ _ ⟨_, -, _, -, rfl, rfl⟩ ⟨_, -, _, -, rfl, rfl⟩
  rw [prodPoset_le_iff, product_le]

/-- A generic filter on the ordinary product is the product of its projections. -/
theorem ordinary (hg : IsGeneric (prodPoset P Q) G) :
    ∃ I J, IsGeneric P I ∧ IsGeneric Q J ∧ G = joint I J := by
  obtain ⟨hi, hj, he⟩ := prod_generic_split hg
  refine ⟨_, _, hi, hj, Set.ext fun x ↦ ⟨fun hx ↦ ?_, ?_⟩⟩
  · obtain ⟨p, _, q, _, rfl⟩ := ZFSet.mem_prod.mp (hg.subset hx)
    exact mem_joint.mpr ((he p q).mp hx)
  rintro ⟨p, hp, q, hq, rfl⟩
  exact (he p q).mpr ⟨hp, hq⟩

/-- Each generic splits, and the projections generate the same universe. -/
theorem split_generic (hg : IsGeneric (product P Q) G) :
    ∃ I J, IsGeneric P I ∧ IsGeneric Q J ∧ IsGeneric (prodPoset P Q) (joint I J) ∧
      genericExtension V (prodPoset P Q).P (joint I J) = genericExtension V (product P Q).P G ∧
      ∀ p ∈ P.P, ∀ q ∈ Q.P, pack p q ∈ G ↔ p ∈ I ∧ q ∈ J := by
  let e := matching P Q
  have h := e.embedding.preimage_isGeneric hg
  obtain ⟨I, J, hi, hj, he⟩ := ordinary h
  rw [he] at h
  refine ⟨I, J, hi, hj, h, e.extension_eq h hg ?_, ?_⟩
  · intro x hx y hy hxy
    rw [← he]
    exact e.preimage_iff hx hy hxy
  intro p hp q hq
  have ht := e.preimage_iff (H := G) (ZFSet.pair_mem_prod.mpr ⟨hp, hq⟩)
    (mem_product.mpr ⟨hp, hq⟩) ⟨_, hp, _, hq, rfl, rfl⟩
  rw [he, mem_joint] at ht
  exact ht.symm

/-- Start with a generic for either factor and complete it to a
generic of the normalized product. -/
theorem assemble {P Q : ForcingPoset M.carrier} (hg : IsGeneric P G)
    (hj : IsGeneric (later Q (subset_genericExtension _ hg.one_mem) :
      ForcingPoset (M.extend _ hg).carrier) J) :
    ∃ H, ∃ hh : IsGeneric (product P Q) H,
      (M.extend _ hh).carrier = ((M.extend _ hg).extend _ hj).carrier := by
  have ht := joint_generic (Q := Q) hg hj
  let e := (matching P Q).symm
  have hh := e.embedding.preimage_isGeneric ht
  exact ⟨_, hh, (e.extension_eq hh ht (fun _ hp _ hq h ↦ e.preimage_iff hp hq h)).trans
    (joint_extension (Q := Q) hg hj)⟩

end TopologyByExample.Forcing.CaptureJoint
