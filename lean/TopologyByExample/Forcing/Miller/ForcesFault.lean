/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Miller.ForcesFaultBasic
public import TopologyByExample.Forcing.Miller.ForcesFaultSubname

/-!
# Definability of the forced failure test

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing.MillerApprox

open TransitiveModel

variable (M : CTM.{u}) (P : ForcingPoset M.carrier)

/-- The mixed environment of names and canonical names can be substituted
in the definable forcing relation. -/
private theorem forced_test_def (φ : ZFFormula) :
    DefinablePred M.carrier (fun ρ ↦ Forces P φ (ρ 6)
      (faultNames P.one (ρ 0) (ρ 1) (ρ 2) (ρ 3) (ρ 4) (ρ 5))) := by
  -- With five checked names prefixed, r is in slot 11 and U,V in slots 5,6.
  have hd := (definable_forces P φ).reindex
    (fun | 0 => 11 | 1 => 5 | 2 => 6 | 3 => 4 | 4 => 3 | 5 => 2 | 6 => 1 | _ => 0)
  have h₁ := hd.spec (check_mem P.one_mem omega_mem)
  have h₂ := insert_check h₁ P.one_mem 8
  have h₃ := insert_check h₂ P.one_mem 6
  have h₄ := insert_check h₃ P.one_mem 4
  refine (insert_check h₄ P.one_mem 2).of_iff fun ρ _ ↦ ?_
  apply iff_of_eq
  apply congrArg (Forces P φ (ρ 6))
  funext j
  match j with
  | 0 | 1 | 2 | 3 | 4 | 5 | _ + 6 => rfl

/-- Semantic forcing of a fault is definable jointly in the two names,
the four ground parameters and the condition. -/
theorem forcesFault_def : DefinablePred M.carrier (fun ρ ↦
    ForcesFault P (ρ 0) (ρ 1) (ρ 2) (ρ 3) (ρ 4) (ρ 5) (ρ 6)) := by
  obtain ⟨φ, -, hφ⟩ := faultTest_bounded.{u}.exists_formula
  have hn := definable1_isName P.P_mem
  refine ((DefinablePred.mem_const P.P_mem 6).and (hn.and
    ((hn.reindex (fun _ ↦ 1)).and (forced_test_def M P φ)))).of_iff fun ρ hρ ↦ ?_
  refine and_congr_right fun hp ↦ and_congr_right fun hU ↦ and_congr_right fun hV ↦ ?_
  have hm := faultNames_mem M P (hρ 0) (hρ 1) (hρ 2) (hρ 3) (hρ 4) (hρ 5)
  have hnames := faultNames_name M P hU hV (ρ 2) (ρ 3) (ρ 4) (ρ 5)
  rw [forces_iff_forall_generic M P φ hp hm hnames]
  refine forall_congr' fun G ↦ forall_congr' fun hG ↦ forall_congr' fun _ ↦ ?_
  exact (hφ _ (M.extend P hG).model.trans _ (fun j ↦ ⟨_, hm j, hnames j, rfl⟩)).trans
    (faultNames_val M P _ _ _ _ _ _ hG)

end TopologyByExample.Forcing.MillerApprox
