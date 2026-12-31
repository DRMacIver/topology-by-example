/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.MarkedTree.Basic
public import TopologyByExample.Forcing.TestSystems.Names
public import TopologyByExample.Forcing.TestSystems.Submodels

/-!
# Reflection to marked ancestors

For a countable elementary submodel, every set in the submodel containing its height
should contain an ancestor of that height. We use a fixed set of possible ancestors
and express the reflection requirement on the generic extension by a bounded
condition on tables in the ground model.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing.MarkedTree

open TransitiveModel

open PPointLimit PartitionTight RandomGuess

variable {V : Set ZFSet.{u}} [TransitiveModel V] {P : ForcingPoset V}
  {θ N T δ A r v D : ZFSet.{u}}

/-- The possible ancestors at a height. -/
def ancestors (T δ : ZFSet.{u}) : ZFSet.{u} :=
  ZFSet.sep (fun a ↦ apply T a ⊆ apply T δ) δ

@[simp] theorem mem_ancestors {a : ZFSet.{u}} : a ∈ ancestors T δ ↔ Below T a δ :=
  ZFSet.mem_sep

theorem ancestors_mem (hT : T ∈ V) (hδ : δ ∈ V) : ancestors T δ ∈ V := by
  exact sep_mem_of_definable (by zfdef) hδ

/-- Reflection from `δ` to `A` for all sets of the submodel. -/
def Reflects (N δ A : ZFSet.{u}) : Prop :=
  ∀ D ∈ N, δ ∈ D → ∃ a ∈ A, a ∈ D

/-- Table version of reflection. -/
def Keeps (P : ForcingPoset V) (N δ A r : ZFSet.{u}) : Prop :=
  ∀ D ∈ N, ∀ p ∈ P.P, ZFSet.pair p δ ∈ D → ∀ v ∈ P.P, P.Le v r → P.Le v p →
    ∃ a ∈ A, ∃ q ∈ P.P, ZFSet.pair q a ∈ D ∧ P.Compat v q

/-- A bounded formulation, suitable also under the forcing relation. -/
def KeepsRaw (X L N δ A r : ZFSet.{u}) : Prop :=
  ∀ D ∈ N, ∀ p ∈ X, ZFSet.pair p δ ∈ D → ∀ v ∈ X,
    ZFSet.pair v r ∈ L → ZFSet.pair v p ∈ L →
    ∃ a ∈ A, ∃ q ∈ X, ZFSet.pair q a ∈ D ∧
      ∃ w ∈ X, ZFSet.pair w v ∈ L ∧ ZFSet.pair w q ∈ L

theorem keepsRaw_def (x l n d a r : ℕ) :
    PureDelta0 (fun ρ : ℕ → ZFSet.{u} ↦ KeepsRaw (ρ x) (ρ l) (ρ n) (ρ d) (ρ a) (ρ r)) := by
  open PureDelta0 in
    exact ball n (ball (x + 1) ((pair_mem 0 (d + 2) 1).imp (ball (x + 2)
      ((pair_mem 0 (r + 3) (l + 3)).imp ((pair_mem 0 1 (l + 3)).imp (bex (a + 3)
        (bex (x + 4) ((pair_mem 0 1 4).and (bex (x + 5)
          ((pair_mem 0 3 (l + 6)).and (pair_mem 0 1 (l + 6))))))))))))

theorem keeps_iff : Keeps P N δ A r ↔ KeepsRaw P.P P.le N δ A r := Iff.rfl

theorem Keeps.mono (h : Keeps P N δ A r) (hv : P.Le v r) : Keeps P N δ A v :=
  fun D hD p hp hd w hw hwv ↦ h D hD p hp hd w hw (hwv.trans hv)

section Generic

variable {M : CTM.{u}} {Q : ForcingPoset M.carrier} {G : Set ZFSet.{u}}

/-- If a pair in the table appears over the generic, a reflected pair does too. -/
theorem Keeps.meets (h : Keeps Q N δ A r) (hm : Model M.carrier θ N)
    (hA : A ∈ M.carrier) (hG : IsGeneric Q G) (hr : r ∈ G) (hD : D ∈ N)
    {p : ZFSet.{u}} (hp : p ∈ G) (hd : ZFSet.pair p δ ∈ D) :
    ∃ a ∈ A, ∃ q ∈ G, ZFSet.pair q a ∈ D := by
  obtain ⟨v, hv, hvr, hvp⟩ := hG.directed hr hp
  have hP := Q.P_mem
  have hL := Q.le_mem
  have hDM := hm.trans hD
  obtain ⟨w, hw, ⟨a, ha, q, hq, hdq, hwq⟩, -⟩ := hG.meets_definable_denseBelow hv
    (Q := fun w ↦ ∃ a ∈ A, ∃ q ∈ Q.P, ZFSet.pair q a ∈ D ∧ ZFSet.pair w q ∈ Q.le)
    (by zfdef) fun u hu huv ↦ by
      obtain ⟨a, ha, q, hq, hdq, w, hw, hwu, hwq⟩ :=
        h D hD p (hG.subset hp) hd u hu (huv.trans hvr) (huv.trans hvp)
      exact ⟨w, hw, hwu, a, ha, q, hq, hdq, hwq⟩
  exact ⟨a, ha, q, hG.upward hw hq hwq, hdq⟩

theorem Keeps.reflects (h : Keeps Q N δ A r) (hm : Model M.carrier θ N)
    (hpow : powersetIn M.carrier Q.P ∈ heredCardLtIn M.carrier θ) (hQ : Has N Q)
    (ho : Q.one ∈ N) (hω : aleph1In M.carrier ∈ N) (hδ : δ ∈ aleph1In M.carrier)
    (hA : A ∈ M.carrier) (hG : IsGeneric Q G) (hr : r ∈ G) :
    Reflects (genericSubmodel Q N G) δ A := by
  intro X hX hδX
  obtain ⟨σ, hσ, hn, rfl⟩ := (mem_genericSubmodel_iff Q hG.one_mem).mp hX
  obtain ⟨D, hD, -, hE⟩ := exists_forced hm hpow hQ ho hω hσ
  obtain ⟨p, hp, hd⟩ := (truth_mem hG (check_mem Q.one_mem (trans aleph1In_mem hδ))
    (hm.trans hσ) (isName_check Q.one_mem_P δ) hn).mp (by rw [val_check hG.one_mem]; exact hδX)
  obtain ⟨a, ha, q, hq, he⟩ := h.meets hm hA hG hr hD hp ((hE p δ).mpr ⟨hG.subset hp, hδ, hd⟩)
  have h₁ := (hE q a).mp he
  refine ⟨a, ha, ?_⟩
  have hx := (truth_mem hG (check_mem Q.one_mem (trans aleph1In_mem h₁.2.1))
    (hm.trans hσ) (isName_check Q.one_mem_P a) hn).mpr ⟨q, hq, h₁.2.2⟩
  rwa [val_check hG.one_mem] at hx

end Generic

end TopologyByExample.Forcing.MarkedTree
