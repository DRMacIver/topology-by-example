/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.TreeIteration.LocalBasic

/-!
# Definability of preserving a stage of tree fusion

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing.TreeIterLocal

variable [TreeIteration.{u}]

variable {M : CTM.{u}} {ξ : ZFSet.{u}} {hξ : ξ ∈ aleph2In M.carrier}
  {τ σ r : ZFSet.{u}}

/-- The semantic comparison of two names at a stage, whether or not they arise
as entries of the same iteration condition. -/
def keep (M : CTM.{u}) {ξ : ZFSet.{u}} (hξ : ξ ∈ aleph2In M.carrier)
    (n τ r σ : ZFSet.{u}) : Prop :=
  ∀ G (hG : IsGeneric (prev M hξ) G), r ∈ G →
    TreeIteration.leAt (M.extend _ hG).carrier n (val G σ) (val G τ)

/-- The comparison of two allowed names is definable as a relation between
the initial segment condition and the stronger name. It holds on a neighbourhood
of every generic where the corresponding comparison is true. -/
theorem keep_formula (n : ZFSet.{u}) (hn : n ∈ M.carrier) (hτ : τ ∈ (stage M hξ).B) :
    (∃ Φ, Definable2 M.carrier Φ ∧
      ∀ r ∈ (prev M hξ).P, ∀ σ ∈ (stage M hξ).B, Φ r σ ↔ keep M hξ n τ r σ) ∧
    ∀ σ ∈ (stage M hξ).B, ∀ G (hG : IsGeneric (prev M hξ) G),
      TreeIteration.leAt (M.extend _ hG).carrier n (val G σ) (val G τ) →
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
  let shift : ℕ → ℕ := fun | 0 => 0 | 1 => 1 | i+2 => i+3
  have hraw := (PureDelta0.mem.{u} 0 2).and ((PureDelta0.mem 1 2).and
    (TreeIteration.pure.{u}.reindex shift))
  obtain ⟨φ, _, hφ⟩ := hraw.exists_formula
  have hreal (G) (hG : IsGeneric P G) (σ) (hσ : σ ∈ Q.B) :
      Realize (M.extend P hG).carrier φ (val G ∘ ρ σ) ↔
        TreeIteration.leAt (M.extend P hG).carrier n (val G σ) (val G τ) := by
    let N := (M.extend P hG).carrier
    have : TransitiveModel N := (M.extend P hG).model
    rw [hφ _ (M.extend P hG).model.trans (val G ∘ ρ σ) fun i ↦
      ⟨ρ σ i, hm σ hσ i, hN σ hσ i, rfl⟩]
    have hQ : val G Q.qP = (TreeIteration.poset N).P :=
      (Q.eval_P hG).symm.trans (congrArg ForcingPoset.P (TreeIteration.eval M hξ hG))
    have hd : (val G ∘ ρ σ) ∘ shift = treeParams n (val G σ) (val G τ) := by
      funext i
      rcases i with _ | _ | _ | _ | i <;>
        simp [shift, ρ, treeParams, val_check hG.one_mem]
    rw [hd]
    change val G σ ∈ val G Q.qP ∧ val G τ ∈ val G Q.qP ∧ _ ↔ _
    rw [hQ]
    refine ⟨fun ⟨ha, hb, hc⟩ ↦ (TreeIteration.test_iff ha hb).mp hc, fun h ↦ ?_⟩
    have hl := TreeIteration.le h
    exact ⟨hl.mem_left, hl.mem_right, (TreeIteration.test_iff hl.mem_left hl.mem_right).mpr h⟩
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

end TopologyByExample.Forcing.TreeIterLocal
