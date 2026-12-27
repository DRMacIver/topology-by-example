/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.CanjarFlip
public import TopologyByExample.Theorems.HomeomorphismGroupProperties
public import TopologyByExample.Theorems.PolishSpacesProperties
import all TopologyByExample.Theorems.ReznichenkoUltrafilter

/-!
# Boolean group structure and strong local homogeneity

The group operation takes equality of bits in each position. The
corresponding translations can also be supported inside cylinders.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

@[expose] public section

open Set Function Filter Topology TopologicalSpace

namespace TopologyByExample.Canjar

variable (p : Ultrafilter ℕ) (J : Type)

/-- Equality of bits is a group law with the all-one array as its identity. -/
theorem topological_group : AdmitsTopologicalGroupStructure (Power p J) := by
  let e : Power p J := fun _ ↦
    ⟨fun _ ↦ true, show {_k : ℕ | true = true} ∈ p.toFilter by simp⟩
  let op (x y : Bool) := if true = y then x else !x
  have hassoc : ∀ x y z, op (op x y) z = op x (op y z) := by
    intro x y z
    cases x <;> cases y <;> cases z <;> rfl
  let G : Group (Power p J) :=
    { one := e
      mul := fun x y ↦ flip e y x
      inv := id
      one_mul := fun x ↦ flip_self e x
      mul_one := fun x ↦ by
        change flip e e x = x
        refine funext fun j ↦ Subtype.ext (funext fun k ↦ ?_)
        simp [flip]
      inv_mul_cancel := fun x ↦ by
        change flip e x x = e
        refine funext fun j ↦ Subtype.ext (funext fun k ↦ ?_)
        simp only [flip, e]
        cases (x j).val k <;> rfl
      mul_assoc := fun x y z ↦ by
        change flip e z (flip e y x) = flip e (flip e z y) x
        refine funext fun j ↦ Subtype.ext (funext fun k ↦ ?_)
        exact hassoc ((x j).val k) ((y j).val k) ((z j).val k) }
  refine ⟨⟨G, { continuous_inv := continuous_id, continuous_mul := ?_ }⟩⟩
  have hc : Continuous (fun b : Bool × Bool ↦ if true = b.2 then b.1 else !b.1) :=
    continuous_of_discreteTopology
  change Continuous (fun u : Power p J × Power p J ↦ flip e u.2 u.1)
  apply continuous_pi
  intro j
  apply Continuous.subtype_mk
  apply continuous_pi
  intro k
  have h : Continuous (fun x : Power p J ↦ (x j).val k) :=
    (continuous_apply k).comp (continuous_subtypeVal.comp (continuous_apply j))
  exact hc.comp ((h.comp continuous_fst).prodMk (h.comp continuous_snd))

/-- A flip inside a cylinder moves any chosen point to any other. -/
theorem strongly_locally_homogeneous [Countable J] :
    StronglyLocallyHomogeneousSpace (Power p J) := by
  refine ⟨fun x U hu hx ↦ ?_⟩
  obtain ⟨n, hn⟩ := box_inside hu hx
  refine ⟨_, isOpen_box n x, Near.refl n x, hn, fun a ha b hb ↦ ?_⟩
  have ha' : Near n x a := ha
  have h : Near n a b := ha'.symm.trans hb
  have ht := localFlip_involutive h
  have hc : Continuous (localFlip n a b) :=
    continuous_of_near fun _ _ _ ↦ localFlip_respects h
  refine ⟨⟨⟨_, _, ht, ht⟩, hc, hc⟩, localFlip_self _ _ _, fun z hz ↦ ?_⟩
  change localFlip n a b z = z
  exact ite_eq_right fun he ↦ hz (ha'.trans he)

end TopologyByExample.Canjar
