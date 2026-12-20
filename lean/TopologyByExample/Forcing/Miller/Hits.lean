/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Miller.Coordinate

/-!
# A prescribed child in the tree at a coordinate

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing

namespace MillerApprox

open TransitiveModel

attribute [local instance] millerTreeIteration

namespace Site

variable (a : Site.{u})

/-- A condition forces the tree at the chosen coordinate to contain
the child with index i of the node s. -/
def Hits (s i t : ZFSet.{u}) : Prop :=
  ∃ τ ∈ a.B.B, ZFSet.pair a.α τ ∈ t ∧
    ForcesMem a.P (restrict t a.α) (check a.P.one (snoc s i)) τ

theorem hits_def : Definable3 a.M.carrier a.Hits := by
  have ht := a.M.model.trans
  have hn := nonempty (M := a.M.carrier)
  have hm := a.hm
  have hc := (definable2_check a.P.one_mem).reindex (fun | 0 => 1 | _ => 0)
  have hr := (Delta0Pred.isRestrict ht hn 5 0 1).spec hm
  have he := (Delta0Pred.pair_mem ht hn 0 1 4).spec hm
  have hf := (definable3_forcesMem a.P).reindex (fun | 0 => 2 | 1 => 0 | _ => 3)
  have hd := DefinablePred.bex_const ht a.B.B_mem (he.toDefinable.and
    (DefinablePred.ex (hr.toDefinable.and
      (DefinablePred.ex ((AgreementNode.definable_snoc 3 4 0).and
        (DefinablePred.ex (hc.and hf)))))))
  refine hd.of_iff fun ρ hρ ↦ ?_
  simp only [Function.comp_apply, envCons_zero, envCons_succ]
  constructor
  · rintro ⟨τ, hτ, hp, _, _, rfl, _, _, rfl, _, _, rfl, hf⟩
    exact ⟨τ, hτ, hp, hf⟩
  · have hu : snoc (ρ 0) (ρ 1) ∈ a.M.carrier :=
      insert_mem (pair_mem (dom_mem (hρ 0)) (hρ 1)) (hρ 0)
    rintro ⟨τ, hτ, hp, hf⟩
    exact ⟨τ, hτ, hp, _, restrict_mem (hρ 2) hm, rfl, _, hu, rfl, _,
      check_mem a.P.one_mem hu, rfl, hf⟩

variable {a} {s i t : ZFSet.{u}} {K : Set ZFSet.{u}}

/-- In the initial extension the specified child actually lies in the tree. -/
theorem Hits.mem (h : a.Hits s i t) (hK : IsGeneric a.P K) (ht : t ∈ a.Q.P)
    (hg : restrict t a.α ∈ K) (hs : s ∈ finSeqs ZFSet.omega) (hi : i ∈ ZFSet.omega) :
    snoc s i ∈ val K (apply t a.α) := by
  obtain ⟨τ, hτ, hp, hf⟩ := h
  rw [apply_eq_of_mem ((mem_csIterP a.S a.hi).mp ht).2.1 hp]
  have hm := a.M.model.trans (finSeqs_mem_of_mem omega_mem) (snoc_mem_finSeqs hs hi)
  have he := (truth_mem hK (check_mem a.P.one_mem hm) (a.M.model.trans a.B.B_mem hτ)
    (isName_check a.P.one_mem_P _) (a.B.B_names _ hτ)).mpr ⟨_, hg, hf⟩
  rwa [val_check hK.one_mem] at he

end Site

end MillerApprox

end TopologyByExample.Forcing
