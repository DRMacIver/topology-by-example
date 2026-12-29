/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.PnRows.SouslinOrder
public import TopologyByExample.Forcing.QSetIteration.Class
import TopologyByExample.Forcing.PnRows.RowBook

/-!
# An iteration for a Q-set with covered nodes

Use a listed order if it has the required linked colouring. Destroy a
listed Souslin order. In all other cases use the given first-order
requirement on the new order, for instance to add an unsplit real.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

public section

universe u

namespace TopologyByExample.Forcing.CanjarQSet

open TransitiveModel PnRows

variable {M : CTM.{u}} {d : EscapeData.{u}} {p : ZFSet.{u}}

/-- The requirements on the stage for a listed relation. -/
structure Task (M : CTM.{u}) (d : EscapeData.{u}) (A : Set ZFSet.{u} → ZFSet.{u} → Prop)
    (N : Set ZFSet.{u}) [TransitiveModel N] (R S : ZFSet.{u}) : Prop where
  /-- The new order is on `ω₁`. -/
  subset : R ⊆ ZFSet.prod (aleph1In M.carrier) (aleph1In M.carrier)
  /-- The new order satisfies the countable chain condition. -/
  ccc : Book.IsCccOrder N (aleph1In M.carrier) R
  /-- A proposed Souslin order must be destroyed. -/
  destroy : IsSouslinOrder N (aleph1In M.carrier) S →
    Destroys N (Avoid.env R S (aleph1In M.carrier) ∅)
  /-- A proposal with a linked colouring must be used. -/
  use : Nice d (finSubsetsIn M.carrier (aleph1In M.carrier)) ∅ False N S → R = S
  /-- Otherwise meet the prescribed requirement. -/
  add : ¬ IsSouslinOrder N (aleph1In M.carrier) S →
    ¬ Nice d (finSubsetsIn M.carrier (aleph1In M.carrier)) ∅ False N S →
    A N R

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
@[expose] noncomputable def taskParams (M : CTM.{u}) (d : EscapeData.{u}) (p : ZFSet.{u}) :=
  ZFSet.pair p (ZFSet.pair d.Z (ZFSet.pair d.F (ZFSet.pair
      (finSubsetsIn M.carrier (aleph1In M.carrier)) (ZFSet.pair ZFSet.omega ∅))))

/-- All the parameters can be packaged in a single set of the ground model. -/
theorem taskParams_mem (hd : d.In M.carrier) (hp : p ∈ M.carrier) :
    taskParams M d p ∈ M.carrier :=
  have hω := omega_mem (M := M.carrier)
  have hw := aleph1In_mem (M := M.carrier)
  have h0 := empty_mem M.carrier
  pair_mem hp (pair_mem hd.Z (pair_mem hd.F (pair_mem (finSubsetsIn_mem hw) (pair_mem hω h0))))

/-- The stage requirements are first-order in a transitive model. -/
theorem exists_task_formula (hW : d.W = aleph1In M.carrier)
    {A : Set ZFSet.{u} → ZFSet.{u} → Prop} {Φ : Set ZFSet.{u} → (ℕ → ZFSet.{u}) → Prop}
    (hΦ : PureFormula Φ) (he : ∀ (T : Set ZFSet.{u}) [TransitiveModel T], M.carrier ⊆ T →
      ∀ R, Φ T (FSBook.env R (aleph1In M.carrier) p) ↔ A T R) :
    ∃ Ψ : Set ZFSet.{u} → (ℕ → ZFSet.{u}) → Prop, PureFormula Ψ ∧
      ∀ (T : Set ZFSet.{u}) [TransitiveModel T], M.carrier ⊆ T → ∀ R S,
        (Ψ T (Avoid.env R S (aleph1In M.carrier) (taskParams M d p)) ↔ Task M d A T R S) := by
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
  have h := (Book.cccForm_def.{u} 12 10 1).and ((h₃.imp h₁).and
    ((h₄.imp (PureDelta0.eq 10 11).toPureFormula).and (h₃.not.imp (h₄.not.imp h₂))))
  refine ⟨_, .bex_pair 3 (.bex_pair 0 (.bex_pair 0 (.bex_pair 0 (.bex_pair 0 h)))),
    fun T _ hs R S ↦ ?_⟩
  have hp := he T hs R
  have hn := goodList_iff (N := T) (S := S)
    (Fn := finSubsetsIn M.carrier (aleph1In M.carrier)) hW
  constructor
  · rintro ⟨_, _, e1, _, _, e2, _, _, e3, _, _, e4, _, _, e5, ha, hb, hc, hd⟩
    obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp (show taskParams M d p = _ from e1)
    obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp e2
    obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp e3
    obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp e4
    obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp e5
    obtain ⟨ha, ha'⟩ := Book.cccForm_iff.mp ha
    exact ⟨ha, ha', hb, fun h ↦ hc (hn.mpr h), fun h h' ↦ hp.mp (hd h (mt hn.mp h'))⟩
  · intro h
    exact ⟨_, _, rfl, _, _, rfl, _, _, rfl, _, _, rfl, _, _, rfl,
      Book.cccForm_iff.mpr ⟨h.subset, h.ccc⟩, h.destroy, fun h' ↦ h.use (hn.mp h'),
      fun hs' hn' ↦ hp.mpr (h.add hs' (mt hn.mpr hn'))⟩

end TopologyByExample.Forcing.CanjarQSet
