/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.ForestSystems.Limits
public import TopologyByExample.Forcing.ForestSystems.Operations
import TopologyByExample.Forcing.QSetIteration.SeparatingPoset

/-!
# Model operations for fusion

Grafting, thinning and forming a limit of systems inside the transitive model.

This module is from David R. MacIver's earlier work on compact L-spaces. It was restored by
Codex (OpenAI's AI model) under the direction of Vinicius de Oliveira Rodrigues.
-/

public section

universe u

namespace TopologyByExample.Forcing.CompactLSpaces

open TransitiveModel PPointLimit CccPrecaliber FilterMiller

variable {V : Set ZFSet.{u}} [TransitiveModel V]
  {T R F C P p q r E E₀ E' X a a₀ a' b e₀ ρ x y : ZFSet.{u}} {h i j k n : ℕ}

/-- **Grafting in the model.** -/
theorem exists_graft {D : ZFSet.{u} → Prop} (hT : T ∈ V) (hFV : F ∈ V) (hC : C ∈ V)
    (hF : Grafts T R F h C D) : ∃ G ∈ V, IsGraft F h C G := by
  obtain ⟨G, hG, hGs, hGn⟩ := exists_sys (V := V) hT (φ := fun j E a ↦ (j ≤ h ∧ Nd F j E a) ∨
    ∃ i, j = h + 1 + i ∧ ∃ q ∈ C, Nd q i E a) (by nddef) fun j E a h' ↦ by
      rcases h' with ⟨-, h'⟩ | ⟨i, -, q, hq, h'⟩
      · exact ⟨⟨hF.base.sub h', hF.base.fin h'⟩, hF.base.mem h'⟩
      · exact ⟨⟨(hF.sys q hq).sub h', (hF.sys q hq).fin h'⟩, (hF.sys q hq).mem h'⟩
  exact ⟨G, hG, hGs, fun {j E a} ↦ hGn j E a⟩

/-- **Limits in the model.** -/
theorem exists_limit {s : ℕ → ZFSet.{u}} (hT : T ∈ V) (hP : P ∈ V)
    (hs : ∀ j q, ZFSet.pair (zfNat j) q ∈ P ↔ q = s j) (hsys : ∀ j, IsSys T R (s j)) :
    ∃ L ∈ V, IsLimitSys s L := by
  have hV (j) : s j ∈ V := (mem_of_pair (TransitiveModel.trans hP ((hs j _).mpr rfl))).2
  obtain ⟨L, hL, hLs, hLn⟩ := exists_sys (V := V) hT (φ := fun j E a ↦ ∃ q ∈ V,
    ZFSet.pair (zfNat j) q ∈ P ∧ Nd q j E a) (by nddef) fun j E a h' ↦ by
      obtain ⟨q, -, hq, h'⟩ := h'
      obtain rfl := (hs j q).mp hq
      exact ⟨⟨(hsys j).sub h', (hsys j).fin h'⟩, (hsys j).mem h'⟩
  refine ⟨L, hL, hLs, fun {j E a} ↦ (hLn j E a).trans ⟨?_, fun h ↦ ⟨_, hV j, (hs j _).mpr rfl, h⟩⟩⟩
  rintro ⟨q, -, hq, h⟩
  exact (hs j q).mp hq ▸ h

/-- **Thin parts in the model.** -/
theorem exists_thinned (hT : T ∈ V) (hqV : q ∈ V) (hq : IsSys T R q)
    {φ : ℕ → ZFSet.{u} → ZFSet.{u} → Prop}
    (hφ : DefinablePred V (fun ρ : ℕ → ZFSet.{u} ↦ φ (de ℕ (ρ 0)) (ρ 1) (ρ 2))) :
    ∃ q' ∈ V, (∀ z ∈ q', ∃ j E a, z = ZFSet.pair (zfNat j) (ZFSet.pair E a)) ∧
      ∀ j E a, Nd q' j E a ↔ Nd q j E a ∧ φ j E a :=
  exists_sys (V := V) hT (φ := fun j E a ↦ Nd q j E a ∧ φ j E a)
    (.and (def_nd (.const hqV) (.ofDef (.var 0)) (.var 1) (.var 2)) hφ)
      fun _ _ _ h ↦ ⟨⟨hq.sub h.1, hq.fin h.1⟩, hq.mem h.1⟩

end TopologyByExample.Forcing.CompactLSpaces
