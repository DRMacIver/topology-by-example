/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.PointwisePermOrigins
public import Mathlib.SetTheory.Cardinal.Continuum

/-!
# Discreteness for small symmetric groups

On a set of cardinality at most the continuum, the full symmetric
group contains two permutations with trivial common centralizer.
Use blocks with distinct real codes.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

@[expose] public noncomputable section

open Set Filter Topology TopologicalSpace

namespace TopologyByExample.PointwisePerm

open Cardinal Coding

namespace Data

variable (d : Data)

theorem rigid_pair (h : d.Full) (hi : #d.I ≤ 𝔠) :
    ∃ s t : d.Space, d.Rigid {s, t} := by
  obtain ⟨e⟩ : Nonempty (d.I × ℤ ≃ d.I) := by
    rw [← Cardinal.eq, mk_prod, lift_id, lift_id, mk_int, mk_mul_aleph0_eq]
  obtain ⟨c⟩ := (show Nonempty (d.I ↪ Set ℕ) from hi.trans mk_set_nat.ge)
  let lift (v : Equiv.Perm (d.I × ℤ)) : d.Space :=
    d.ofPerm _ (h (e.symm.trans (v.trans e)))
  refine ⟨lift (shift d.I), lift (marker c), ?_⟩
  intro g hg
  let f (p : d.I × ℤ) := e.symm (d.act g (e p))
  have aux (v : Equiv.Perm (d.I × ℤ)) (hv : lift v ∈ ({lift (shift d.I), lift (marker c)} :
      Set d.Space)) (p : d.I × ℤ) : f (v p) = v (f p) := by
    have he := congrArg (fun a ↦ e.symm (d.act a (e p))) (hg _ hv)
    simpa only [act_mul, lift, act_ofPerm, Equiv.Perm.mul_apply, Equiv.trans_apply,
      Equiv.symm_apply_apply] using he
  apply d.act_injective
  ext x
  obtain ⟨p, rfl⟩ := e.surjective x
  exact e.symm.injective ((fixed f c c.injective (aux _ (by simp)) (aux _ (by simp)) p).trans
    (e.symm_apply_apply p).symm)

theorem centralizer_small (h : d.Full) (hi : #d.I ≤ 𝔠) :
    @DiscreteTopology d.Space d.centralizerTopology := by
  obtain ⟨s, t, hr⟩ := d.rigid_pair h hi
  exact d.discrete_of_rigid ((finite_singleton t).insert s) hr

end Data

end TopologyByExample.PointwisePerm
