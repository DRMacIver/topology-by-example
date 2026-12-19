/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Laver.LocalBasic
import all TopologyByExample.Forcing.Proper.Laver

/-!
# Definability of preserving a stage of Laver fusion

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing.LaverIterLocal

variable {M : CTM.{u}} {ξ : ZFSet.{u}} {hξ : ξ ∈ aleph2In M.carrier}
  {τ σ r : ZFSet.{u}}

/-- The semantic comparison of two names at a stage, whether or not they arise
as entries of the same iteration condition. -/
def keep (M : CTM.{u}) {ξ : ZFSet.{u}} (hξ : ξ ∈ aleph2In M.carrier)
    (n τ r σ : ZFSet.{u}) : Prop :=
  ∀ G (hG : IsGeneric (prev M hξ) G), r ∈ G →
    LaverLeAt (M.extend _ hG).carrier n (val G σ) (val G τ)

/-- The comparison of two allowed names is definable as a relation between
the initial segment condition and the stronger name. It holds on a neighbourhood
of every generic where the corresponding comparison is true. -/
theorem keep_formula (n : ZFSet.{u}) (hn : n ∈ M.carrier) (hτ : τ ∈ (stage M hξ).B) :
    (∃ Φ, Definable2 M.carrier Φ ∧
      ∀ r ∈ (prev M hξ).P, ∀ σ ∈ (stage M hξ).B, Φ r σ ↔ keep M hξ n τ r σ) ∧
    ∀ σ ∈ (stage M hξ).B, ∀ G (hG : IsGeneric (prev M hξ) G),
      LaverLeAt (M.extend _ hG).carrier n (val G σ) (val G τ) →
        ∃ r ∈ G, keep M hξ n τ r σ := by
  let P := prev M hξ
  let Q := stage M hξ
  have hw : ZFSet.omega.{u} ∈ M.carrier := TransitiveModel.omega_mem
  have hf := finSeqs_mem_of_mem hw
  have hτM := M.model.trans Q.B_mem hτ
  let ρ (σ : ZFSet.{u}) : ℕ → ZFSet.{u} := fun
    | 0 => σ
    | 1 => τ
    | 2 => Q.qP
    | 3 => check P.one ZFSet.omega
    | 4 => check P.one (finSeqs ZFSet.omega)
    | _ => check P.one n
  have hm (σ) (hσ : σ ∈ Q.B) (i) : ρ σ i ∈ M.carrier := by
    rcases i with _ | _ | _ | _ | _ | _ <;>
      [exact M.model.trans Q.B_mem hσ; exact hτM; exact Q.Q_P_mem;
       exact check_mem P.one_mem hw; exact check_mem P.one_mem hf; exact check_mem P.one_mem hn]
  have hN (σ) (hσ : σ ∈ Q.B) (i) : IsName P.P (ρ σ i) := by
    rcases i with _ | _ | _ | _ | _ | _ <;>
      [exact Q.B_names _ hσ; exact Q.B_names _ hτ; exact Q.Q_P_name;
       exact isName_check P.one_mem_P _; exact isName_check P.one_mem_P _;
       exact isName_check P.one_mem_P _]
  have hraw := (PureDelta0.mem.{u} 0 2).and ((PureDelta0.mem 1 2).and
    ((PureDelta0.subset 0 1).and
      (PureDelta0.bex 1 ((pureDelta0_isLaverStem 4 2 0).and
        ((pureDelta0_isLaverStem 4 1 0).and
          (PureDelta0.ball 2 ((pureDelta0_mem_keepNodes 6 5 3 1 7 0).imp
            (PureDelta0.mem 0 2))))))))
  obtain ⟨φ, _, hφ⟩ := hraw.exists_formula
  have hreal (G) (hG : IsGeneric P G) (σ) (hσ : σ ∈ Q.B) :
      Realize (M.extend P hG).carrier φ (val G ∘ ρ σ) ↔
        LaverLeAt (M.extend P hG).carrier n (val G σ) (val G τ) := by
    let N := (M.extend P hG).carrier
    have : TransitiveModel N := (M.extend P hG).model
    rw [hφ _ (M.extend P hG).model.trans (val G ∘ ρ σ) fun i ↦
      ⟨ρ σ i, hm σ hσ i, hN σ hσ i, rfl⟩]
    have hQ : val G Q.qP = laverP N :=
      (Q.eval_P hG).symm.trans (laverIterStageQ_eval M hξ hG).1
    simp only [envCons_zero, envCons_succ, Function.comp_apply, ρ, hQ, val_check hG.one_mem]
    exact ⟨fun ⟨ha, hb, hc⟩ ↦ (laverLeAt_iff_pureDelta0 ha hb).mp hc, fun h ↦
      ⟨mem_laverP.mpr h.1, mem_laverP.mpr h.2.1,
        (laverLeAt_iff_pureDelta0 (mem_laverP.mpr h.1) (mem_laverP.mpr h.2.1)).mpr h⟩⟩
  let Φ (r σ : ZFSet.{u}) := Forces P φ r (ρ σ)
  have hdef : Definable2 M.carrier Φ := by
    have h := ((((((definable_forces P φ).reindex
      (fun | 0 => 5 | 1 => 6 | 2 => 0 | 3 => 1 | 4 => 2 | 5 => 3 | _ => 4)).spec hτM).spec
        Q.Q_P_mem).spec (check_mem P.one_mem hw)).spec (check_mem P.one_mem hf)).spec
          (check_mem P.one_mem hn)
    refine h.of_iff fun ζ _ ↦ ?_
    change Forces P φ (ζ 0) _ ↔ Forces P φ (ζ 0) (ρ (ζ 1))
    exact iff_of_eq (congrArg (Forces P φ (ζ 0)) (by
      funext i
      rcases i with _ | _ | _ | _ | _ | _ <;> rfl))
  have he (r) (hr : r ∈ P.P) (σ) (hσ : σ ∈ Q.B) :
      Φ r σ ↔ keep M hξ n τ r σ := by
    rw [show Φ r σ = Forces P φ r (ρ σ) from rfl,
      forces_iff_forall_generic M P φ hr (hm σ hσ) (hN σ hσ)]
    exact forall_congr' fun G ↦ forall_congr' fun hG ↦ forall_congr' fun _ ↦ hreal G hG σ hσ
  refine ⟨⟨Φ, hdef, he⟩, fun σ hσ G hG h ↦ ?_⟩
  obtain ⟨r, hr, hφr⟩ := (truth_lemma hG φ (hm σ hσ) (hN σ hσ)).mp
    ((hreal G hG σ hσ).mpr h)
  exact ⟨r, hr, (he r (hG.subset hr) σ hσ).mp hφr⟩

end TopologyByExample.Forcing.LaverIterLocal
