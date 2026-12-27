/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Cichon.Easton.Sequences
public import TopologyByExample.Forcing.Cichon.Maximum.Systems

/-!
# Changing the ground of a whole diagram

Move a countably closed forcing in front of a ccc diagram.
The restriction of a filter to an old order does not change. The
commuting square and Easton's lemma show that the intermediate
models have the same reals as before, including all the markers.
It remains to determine each individual cardinal value.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

namespace TopologyByExample.Forcing.Cichon

universe u

open Reflection

variable {I : Type} [PartialOrder I] {M M' : CTM.{u}} {N N' : I → CTM.{u}}
  {v v' : I → Fin 10 → ZFSet.{u}}

theorem Configuration.sameReals (h : Configuration M N v)
    (hM : SameReals M.carrier M'.carrier)
    (hN : ∀ i, SameReals (N i).carrier (N' i).carrier)
    (hbase : ∀ i, M'.carrier ⊆ (N' i).carrier)
    (hm : Monotone fun i => (N' i).carrier) (hv : ∀ i, ExactIn (N' i).carrier (v' i)) :
    Configuration M' N' v' := by
  refine ⟨hbase, hm, hv, fun i => ?_⟩
  obtain ⟨f, hf, hmf, htest⟩ := h.marker i
  have hfun := (mem_omegaFunsIn.mp hf).2
  refine ⟨f, (hN i).space ▸ hf, fun hf' => hmf (hM.old f
    (mem_omegaFunsIn.mpr ⟨hf', hfun⟩)), fun j => ?_⟩
  exact ⟨fun hm => (htest j).mp ((hN j).old f (mem_omegaFunsIn.mpr ⟨hm, hfun⟩)),
    fun hij => (hN j).subset ((htest j).mpr hij)⟩

variable {D : ForcingDiagram M I} {Q : ForcingPoset M.carrier} {H : Set ZFSet.{u}}

/-- To change grounds it is enough to compute the new values one vertex at a time. -/
theorem Presents.over (h : Presents D v) (hq : IsSigmaClosed M.carrier Q)
    (hh : IsGeneric Q H)
    (hv : ∀ i, ∀ G, ∀ hg : IsGeneric (D.obj i) G, ExactIn (M.extend _ hg).carrier (v i) →
      ∀ hk : IsGeneric (Q.over hg.base_subset) H,
        ExactIn ((M.extend _ hg).extend _ hk).carrier (v' i)) :
    Presents (D.over hh.base_subset) v' := by
  refine ⟨hh.over_ccc hq h.1, fun G hg => ?_⟩
  have h₀ : IsGeneric D.full G := IsGeneric.ground (P := D.full) (h := hh.base_subset) hg
  have old := h.2 G h₀
  let E := D.over hh.base_subset
  refine old.sameReals (SameReals.of_sigma_closed M hq hh) ?_
    (E.ground_subset hg) (E.mono hg) ?_
  · intro i
    have hi : IsGeneric ((D.obj i).over hh.base_subset) (D.part G i) :=
      (E.incl i).preimage_isGeneric hg
    change SameReals (D.model h₀ i).carrier ((M.extend _ hh).extend _ hi).carrier
    rw [hh.extend_swap hi]
    exact hi.ground.easton (hh.swap hi) (h.1.vertex i) hq
  · intro i
    have hi : IsGeneric ((D.obj i).over hh.base_subset) (D.part G i) :=
      (E.incl i).preimage_isGeneric hg
    change ExactIn ((M.extend _ hh).extend _ hi).carrier _
    rw [hh.extend_swap hi]
    exact hv i _ hi.ground (old.exactIn i) (hh.swap hi)

end TopologyByExample.Forcing.Cichon
