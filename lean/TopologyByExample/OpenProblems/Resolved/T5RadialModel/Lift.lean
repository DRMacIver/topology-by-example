/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.OpenProblems.Resolved.T5RadialModel.Reindex
import TopologyByExample.Forcing.CohenSymmetry.Sequence

/-!
# Lifting the isolated witnesses to the final model

The proof only uses preservation of the first uncountable ordinal and
agreement on basic membership. It does not require a preservation theorem
for the topology.

This file was written by GPT-6.3 Astra (OpenAI's AI model) working under the direction of
Deklan Webster.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing.IncidenceTable

open TransitiveModel

open StageReflection

variable {V W : Set ZFSet.{u}} [TransitiveModel V] [TransitiveModel W]
  {κ K X Y T U A B f w c m x y δ γ : ZFSet.{u}}

/-- An isolated unbounded set yields an uncountable discrete selection in
the original space, in any later model with the same first uncountable ordinal. -/
theorem View.discrete (s : View V Y U) (hs : Slice (aleph1In V) X T Y U)
    (hv : V ⊆ W) (he : aleph1In V = aleph1In W)
    (hb : B ∈ W) (hi : ENS.Isolated (aleph1In V) s.D B) :
    Discrete W (aleph1In V) X T := by
  let F := restrict s.e B
  have hf : F ∈ W := restrict_mem (hv s.em) hb
  have hm := ran_mem hf
  have hff : ZFSet.IsFunc B (ran F) F :=
    retarget (CohenSymmetry.restrict_func s.bij.1.1 hi.1) (fun _ h ↦ h)
  have hinj : HasInjectionIn W B (ran F) :=
    ⟨F, hf, hff, fun _ hx _ hy _ _ hx' hy' ↦ s.bij.1.2 _ (hi.1 hx) _ (hi.1 hy) _
      (ZFSet.pair_mem_prod.mp (s.bij.1.1.1 (pair_mem_restrict.mp hx').1)).2
      (pair_mem_restrict.mp hx').1 (pair_mem_restrict.mp hy').1⟩
  have lift {x} (hx : x ∈ ran F) : ∃ a ∈ B, x = apply s.e a := by
    obtain ⟨a, ha⟩ := mem_ran.mp hx
    obtain ⟨ht, hu⟩ := pair_mem_restrict.mp ha
    exact ⟨a, hu, (apply_eq_of_mem (isFunction_of_isFunc s.bij.1.1) ht).symm⟩
  refine ⟨_, hm, ?_, ?_, ?_⟩
  · intro x hx
    obtain ⟨a, ha, rfl⟩ := lift hx
    exact hs.subset (s.point (hi.1 ha))
  · intro hc
    have hc' := isCountableIn_of_hasInjectionIn hb hm hinj hc
    have hsub : B ⊆ aleph1In W := he ▸ hi.1
    obtain ⟨γ, hg, hu⟩ := exists_bound_of_isCountableIn_aleph1 hb hsub hc'
    obtain ⟨x, hx, hγ⟩ := hi.2.1 γ (he.symm ▸ hg)
    exact (lt_irrefl _) ((ZFSet.rank_lt_of_mem hγ).trans (ZFSet.rank_lt_of_mem (hu x hx)))
  intro x hx
  obtain ⟨a, ha, rfl⟩ := lift hx
  obtain ⟨D, hd, hD, hu⟩ := hi.2.2 a ha
  obtain ⟨i, hii, rfl⟩ := s.index hd
  have hmem (z) (hz : z ∈ B) : z ∈ apply s.d i ↔ At T (apply s.e z) i :=
    (s.read i hii z (hi.1 hz)).trans (hs.at_iff _ (s.point (hi.1 hz)) i hii)
  refine ⟨i, hii, (hmem a ha).mp hD, fun y hy ht ↦ ?_⟩
  obtain ⟨b, hbb, rfl⟩ := lift hy
  exact congrArg (apply s.e) (hu _ hbb ((hmem b hbb).mpr ht))

/-- Apply a space iterand at a reflected stage. -/
theorem from_step {M : CTM.{u}} {Q : ForcingPoset M.carrier} {G : Set ZFSet.{u}}
    (hc : CHIn M.carrier) (hq : ENS.SpaceStep M Q) (hg : IsGeneric Q G)
    (hs : (M.extend Q hg).carrier ⊆ W) (he : aleph1In M.carrier = aleph1In W)
    (hy : Y ∈ M.carrier) (hu : U ∈ M.carrier)
    (hi : HasInjectionIn M.carrier Y (aleph1In M.carrier))
    (hsl : Slice (aleph1In M.carrier) X T Y U)
    (hb : Base (aleph1In M.carrier) X T) (hsel : Selection M.carrier (aleph1In M.carrier) Y U) :
    Discrete W (aleph1In M.carrier) X T := by
  obtain ⟨s⟩ := exists_view hy hu hsl.initial hi
  obtain ⟨B, hm, hd⟩ := hq hc s.D s.mem (s.basic hsl.initial (hsl.base hb) hsel) G hg
  exact s.discrete hsl (Set.Subset.trans (subset_genericExtension _ hg.one_mem) hs) he (hs hm) hd

end TopologyByExample.Forcing.IncidenceTable
