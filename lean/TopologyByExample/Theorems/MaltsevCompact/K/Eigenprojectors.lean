/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.MaltsevCompact.K.Invariants

/-!
# Character summands of a fibre action

If the twisting character is trivial on the group retained at the end,
the invariant summands of twists all sit in one ambient representation.
Distinct characters give disjoint projections.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

open Set Function Filter Topology TopologicalSpace

namespace TopologyByExample.MaltsevCompact.K

variable {G : Type} [Group G] {X Y Z : Base G}

variable {D H : Type} [Group D] [Group H] [Fintype D]

namespace FibreAction

variable {u : D →* G} {s : H →* G} (A : FibreAction X u s)
  {χ ψ : G →* Circle}

/-- A character summand presented inside the untwisted ambient space. -/
def eigen (E : Bundle X) (h : ∀ g, χ (s g) = 1) :
    Projector (X.change s) (E.V.change s) where
  p := (A.part (E.twist χ)).p
  cont := (A.part (E.twist χ)).cont
  idem := (A.part (E.twist χ)).idem
  equiv g x v := by
    have e := (A.part (E.twist χ)).equiv g x v
    change (A.part (E.twist χ)).p _ ((χ (s g) : ℂ) • E.V.act (s g) v) =
      (χ (s g) : ℂ) • E.V.act (s g) _ at e
    rw [h, Circle.coe_one, one_smul, one_smul] at e
    exact e

theorem eigen_k (E : Bundle X) (h : ∀ g, χ (s g) = 1) :
    k (A.eigen E h).bundle = A.invariant (twist χ (k E)) := by
  rw [twist_k, invariant_k]
  apply Bundle.Iso.eq
  refine Bundle.iso_conj (ContinuousLinearEquiv.refl ℂ E.V) (fun _ _ ↦ rfl) (fun g v ↦ ?_)
  change E.V.act (s g) v = (χ (s g) : ℂ) • E.V.act (s g) v
  rw [h, Circle.coe_one, one_smul]

theorem eigen_apply (E : Bundle X) (h : ∀ g, χ (s g) = 1) (x : X) (v : E.V) :
    (A.eigen E h).p x v =
      (Fintype.card D : ℂ)⁻¹ • ∑ d : D, (χ (u d) : ℂ) • E.V.act (u d) (E.p x v) :=
  mean_apply (E.V.twist χ) _

theorem mean_right (V : Rep G) (v : V) (d : D) :
    mean u V (V.act (u d) v) = mean u V v := by
  rw [mean_apply, mean_apply]
  apply congrArg ((Fintype.card D : ℂ)⁻¹ • ·)
  refine Fintype.sum_equiv (Equiv.mulRight d) _ _ fun e ↦ ?_
  rw [Equiv.coe_mulRight, map_mul, V.mul]

theorem eigen_zero (E : Bundle X) (h : ∀ g, χ (s g) = 1) (k : ∀ g, ψ (s g) = 1)
    (d : D) (hd : χ (u d) ≠ ψ (u d)) (x : X) (v : E.V) :
    (A.eigen E h).p x ((A.eigen E k).p x v) = 0 := by
  let w : E.V := (A.eigen E k).p x v
  have hm : (A.part (E.twist ψ)).p x w = w := (A.eigen E k).idem x v
  obtain ⟨hw,hu⟩ := A.part_iff.mp hm
  have hu' : (ψ (u d) : ℂ) • E.V.act (u d) w = w := hu d
  change mean u (E.V.twist χ) (E.p x w) = 0
  change E.p x w = w at hw
  rw [hw]
  let q : E.V := mean u (E.V.twist χ) (E.V.act (u d) w)
  have he : (χ (u d) : ℂ) • q = mean u (E.V.twist χ) w :=
    (map_smul (mean u (E.V.twist χ)) (χ (u d) : ℂ) (E.V.act (u d) w)).symm.trans
      (mean_right _ _ d)
  have hf : (ψ (u d) : ℂ) • q = mean u (E.V.twist χ) w := by
    unfold q
    rw [← map_smul, hu']
  have hz : ((χ (u d) : ℂ) - (ψ (u d) : ℂ)) • q = 0 := by
    rw [sub_smul, he, hf, sub_self]
  have hq : q = 0 := (smul_eq_zero.mp hz).resolve_left (sub_ne_zero.mpr fun e ↦
    hd (Subtype.ext e))
  rw [← he, hq, smul_zero]

theorem eigen_apart (E : Bundle X) (h : ∀ g, χ (s g) = 1) (k : ∀ g, ψ (s g) = 1)
    (d : D) (hd : χ (u d) ≠ ψ (u d)) :
    (A.eigen E h).Apart (A.eigen E k) := fun x v ↦
  ⟨A.eigen_zero E h k d hd x v, A.eigen_zero E k h d hd.symm x v⟩

end FibreAction

end TopologyByExample.MaltsevCompact.K
