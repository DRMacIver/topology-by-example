/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.PnRows.Kinds
public import TopologyByExample.Forcing.CanjarQSet.Iteration
import TopologyByExample.Forcing.LindelofCones.Syntax
import all TopologyByExample.Forcing.QSetIteration.Class
import all TopologyByExample.Forcing.PnRows.RowBook

/-!
# An iteration for a Q-set and the Canjar family

Use a listed order if it has the required linked colouring. Destroy a
listed Souslin order. In all other cases use a labelled Canjar stage if
the family is still unbounded with labels.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

public section

universe u

namespace TopologyByExample.Forcing.CanjarQSet

open TransitiveModel PnRows

variable {M : CTM.{u}} {d : EscapeData.{u}} {B : ZFSet.{u}}

/-- The requirements on the stage for a listed relation. -/
structure Task (M : CTM.{u}) (d : EscapeData.{u}) (B : ZFSet.{u})
    (N : Set ZFSet.{u}) [TransitiveModel N] (R S : ZFSet.{u}) : Prop where
  /-- The new order is on `ω₁`. -/
  subset : R ⊆ ZFSet.prod (aleph1In M.carrier) (aleph1In M.carrier)
  /-- The new order satisfies the countable chain condition. -/
  ccc : Book.IsCccOrder N (aleph1In M.carrier) R
  /-- A proposed Souslin order must be destroyed. -/
  destroy : IsSouslinOrder N (aleph1In M.carrier) S →
    Destroys N (Avoid.env R S (aleph1In M.carrier) ∅)
  /-- A proposal with a linked colouring must be used. -/
  use : Nice d (b3FinSubsetsIn M.carrier (aleph1In M.carrier)) ∅ False N S → R = S
  /-- Otherwise add an unsplit real if the family is still unbounded. -/
  add : ¬ IsSouslinOrder N (aleph1In M.carrier) S →
    ¬ Nice d (b3FinSubsetsIn M.carrier (aleph1In M.carrier)) ∅ False N S →
    LabelledUnbounded N (aleph1In M.carrier) B d.Z d.F →
    LabelledStage N (aleph1In M.carrier)
      (ZFSet.prod (aleph1In M.carrier) (ZFSet.prod ZFSet.omega ZFSet.omega)) B d.Z d.F R

private def GoodList (N : Set ZFSet.{u}) (S W Z F Fn w z : ZFSet.{u}) : Prop :=
  ∃ c ∈ N, ∃ e ∈ N, NiceRaw False N S c e W Z F Fn z w z z

private theorem goodList_iff {N : Set ZFSet.{u}} {S Fn : ZFSet.{u}}
    (hW : d.W = aleph1In M.carrier) :
    GoodList N S (aleph1In M.carrier) d.Z d.F Fn ZFSet.omega ∅ ↔
      Nice d Fn ∅ False N S := by
  have he : ZFSet.prod d.W ∅ = ∅ := (ZFSet.eq_empty _).mpr fun _ h ↦ by
    obtain ⟨_, _, y, hy, -⟩ := ZFSet.mem_prod.mp h
    exact ZFSet.notMem_empty y hy
  rw [← hW]
  refine exists_congr fun c ↦ and_congr_right fun _ ↦ exists_congr fun e ↦ and_congr_right
    fun _ ↦ ?_
  rw [niceBy_iff, he]

private theorem pure_goodList : PureFormula.{u} fun N ρ ↦
    GoodList N (ρ 11) (ρ 12) (ρ 7) (ρ 5) (ρ 3) (ρ 1) (ρ 0) := by
  have h := (pureFormula_niceRaw.{u} False).reindex fun
    | 0 => 13 | 1 => 1 | 2 => 0 | 3 => 14 | 4 => 9 | 5 => 7 | 6 => 5 | 8 => 3 | _ => 2
  exact h.ex.ex

/-- Parameters for the stage test. -/
@[expose] noncomputable def taskParams (M : CTM.{u}) (d : EscapeData.{u}) (B : ZFSet.{u}) :=
  ZFSet.pair (params (ZFSet.prod (aleph1In M.carrier) (ZFSet.prod ZFSet.omega ZFSet.omega))
    B d.Z d.F) (ZFSet.pair d.Z (ZFSet.pair d.F (ZFSet.pair
      (b3FinSubsetsIn M.carrier (aleph1In M.carrier)) (ZFSet.pair ZFSet.omega ∅))))

/-- All the parameters can be packaged in a single set of the ground model. -/
theorem taskParams_mem (hd : d.In M.carrier) (hB : B ∈ M.carrier) :
    taskParams M d B ∈ M.carrier :=
  have hω := omega_mem (M := M.carrier)
  have hw := aleph1In_mem (M := M.carrier)
  have h0 := empty_mem M.carrier
  pair_mem (pair_mem hω (pair_mem (singleton_mem h0) (pair_mem
    (prod_mem hw (prod_mem hω hω)) (pair_mem hB (pair_mem hd.Z hd.F)))))
      (pair_mem hd.Z (pair_mem hd.F (pair_mem (b3FinSubsetsIn_mem hw) (pair_mem hω h0))))

/-- The stage requirements are first-order in a transitive model. -/
theorem exists_task_formula (hd : d.In M.carrier) (hW : d.W = aleph1In M.carrier)
    (hB : B ∈ M.carrier) :
    ∃ Ψ : Set ZFSet.{u} → (ℕ → ZFSet.{u}) → Prop, PureFormula Ψ ∧
      ∀ (T : Set ZFSet.{u}) [TransitiveModel T], M.carrier ⊆ T → ∀ R S,
        (Ψ T (Avoid.env R S (aleph1In M.carrier) (taskParams M d B)) ↔ Task M d B T R S) := by
  obtain ⟨Φ, hΦ, he⟩ := exists_property.{u}
  have h₁ : PureFormula fun T (ρ : ℕ → ZFSet.{u}) ↦
      Destroys T (Avoid.env (ρ 10) (ρ 11) (ρ 12) (ρ 0)) := by
    have eq (ρ : ℕ → ZFSet.{u}) :
        (ρ ∘ fun | 0 => 10 | 1 => 11 | 2 => 12 | _ => 0 : ℕ → ZFSet.{u}) =
          Avoid.env (ρ 10) (ρ 11) (ρ 12) (ρ 0) := by
      funext n
      match n with
      | 0 | 1 | 2 | _ + 3 => rfl
    refine (pureFormula_destroys.reindex fun | 0 => 10 | 1 => 11 | 2 => 12 | _ => 0).of_iff
      fun T _ ρ _ ↦ ?_
    rw [← eq]
  have h₂ : PureFormula fun T (ρ : ℕ → ZFSet.{u}) ↦ Φ T (FSBook.env (ρ 10) (ρ 12) (ρ 9)) := by
    have eq (ρ : ℕ → ZFSet.{u}) :
        (ρ ∘ fun | 0 => 10 | 1 => 12 | _ => 9 : ℕ → ZFSet.{u}) =
          FSBook.env (ρ 10) (ρ 12) (ρ 9) := by
      funext n
      match n with
      | 0 | 1 | _ + 2 => rfl
    simpa only [eq] using hΦ.reindex fun | 0 => 10 | 1 => 12 | _ => 9
  have h₃ := pureFormula_isSouslinOrder.{u} 12 11
  have h₄ := pure_goodList.{u}
  have h := (cccForm_def.{u} 12 10 1).and ((h₃.imp h₁).and
    ((h₄.imp (PureDelta0.eq 10 11).toPureFormula).and (h₃.not.imp (h₄.not.imp h₂))))
  refine ⟨_, .bex_pair 3 (.bex_pair 0 (.bex_pair 0 (.bex_pair 0 (.bex_pair 0 h)))),
    fun T _ hs R S ↦ ?_⟩
  have hω := omega_mem (M := M.carrier)
  have hp := he T R (aleph1In M.carrier) _ B d.Z d.F
    (hs (prod_mem aleph1In_mem (prod_mem hω hω))) (hs hB) (hs hd.Z) (hs hd.F)
  have hn := goodList_iff (N := T) (S := S)
    (Fn := b3FinSubsetsIn M.carrier (aleph1In M.carrier)) hW
  constructor
  · rintro ⟨_, _, e1, _, _, e2, _, _, e3, _, _, e4, _, _, e5, ha, hb, hc, hd⟩
    obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp (show taskParams M d B = _ from e1)
    obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp e2
    obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp e3
    obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp e4
    obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp e5
    obtain ⟨ha, ha'⟩ := cccForm_iff.mp ha
    exact ⟨ha, ha', hb, fun h ↦ hc (hn.mpr h), fun h h' ↦ hp.mp (hd h (mt hn.mp h'))⟩
  · intro h
    exact ⟨_, _, rfl, _, _, rfl, _, _, rfl, _, _, rfl, _, _, rfl,
      cccForm_iff.mpr ⟨h.subset, h.ccc⟩, h.destroy, fun h' ↦ h.use (hn.mp h'),
      fun hs' hn' ↦ hp.mpr (h.add hs' (mt hn.mpr hn'))⟩

end TopologyByExample.Forcing.CanjarQSet
