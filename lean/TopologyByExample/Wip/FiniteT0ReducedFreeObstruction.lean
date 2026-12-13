/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Slices.FiniteT0.Aspherical.BouquetHomology
public import TopologyByExample.Wip.FiniteT0FullHomologyCertValues

/-!
# Detecting higher homology in spaces with free fundamental group

An aspherical finite T₀ space with free fundamental group has no homology above degree one.
An integral homology certificate can exhibit a surviving class directly by giving a free
block or a pair with a nonunit coefficient at level three or higher.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public section

namespace TopologyByExample.GroupCert

theorem Pres.isFreeGroup_of_rels_eq_nil (P : Pres) (h : P.rels = []) : IsFreeGroup P.Group := by
  let f : P.Group →* FreeGroup (Fin P.gens) :=
    PresentedGroup.toGroup (f := FreeGroup.of) (by
      rintro _ ⟨r, hr, rfl⟩
      simp [h] at hr)
  have hz : ∀ u, f (PresentedGroup.mk P.relSet u) = u := fun u => by
    simp only [f, PresentedGroup.toGroup, PresentedGroup.mk]
    exact congrFun (congrArg DFunLike.coe (FreeGroup.lift_of_eq_id _)) u
  suffices Function.Bijective f from IsFreeGroup.ofMulEquiv (MulEquiv.ofBijective f this).symm
  refine ⟨?_, fun y ↦ ⟨_, hz y⟩⟩
  intro x y hxy
  induction x using PresentedGroup.induction_on with
  | H z =>
    induction y using PresentedGroup.induction_on with
    | H z' =>
      rw [hz, hz] at hxy
      rw [hxy]

end TopologyByExample.GroupCert

namespace TopologyByExample.FinitePoset.HomologyCert

open Code OrderHomologyR

theorem aspherical_iff_false_of_free_of_higher {c : Code} {C : Cert} {T : ℕ}
    {x : c.Space} {P : GroupCert.Pres} (hc : PathConnectedSpace c.Space)
    (e : FundamentalGroup c.Space x ≃* P.Group) (hr : P.rels = [])
    (h : C.Sound c T) {n : ℕ} (hb : C.blocks.any (Block.badAt (n + 3)) = true) :
    AsphericalSpace c.Space ↔ false = true := by
  refine iff_of_false (fun ha ↦ ?_) Bool.false_ne_true
  have := P.isFreeGroup_of_rels_eq_nil hr
  have free (y : c.Space) : IsFreeGroup (FundamentalGroup c.Space y) :=
    IsFreeGroup.ofMulEquiv (e.symm.trans
      (FundamentalGroup.fundamentalGroupMulEquivOfPathConnected x y))
  have hex := (subsingleton_singularHomology_succ_iff ℤ (P := c.Space) (n + 1)).mp
    ((homology_of_aspherical_free free).2 (n + 2) (by omega)).1
  rcases exists_bad hb with ⟨a, hB⟩ | ⟨v, a, b, hB, hv⟩
  · obtain ⟨hz, hnot⟩ := not_exact_of_free (R := ℤ) h hB
    exact hnot (hex hz)
  · obtain ⟨hz, -, hu⟩ := not_mem_range_of_pair (R := ℤ) h hB
    exact hv (Int.isUnit_iff.mp (hu (hex hz)))

end TopologyByExample.FinitePoset.HomologyCert
