/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Cichon.Maximum.Systems

/-!
# One master forcing for a countable list of targets

Fix the list before choosing the countable ground. The continuum
bounds and the supplies of separating names are bounded simultaneously.
There are countably many finite orders on finite ordinals, and countably
many ways to label any one of them. Thus the collapse can be arranged
once for every finite diagram from the list.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

namespace TopologyByExample.Forcing.Cichon

universe u

open Filter

open Cardinal Thinning Reflection Preparation

variable {T : Type} {M : CTM.{u}} {I : Type} [PartialOrder I]

/-- A prescribed family of values can be obtained using the given ambient forcing. -/
def Supports (P : ForcingPoset M.carrier) (v : I → Fin 10 → ZFSet.{u}) : Prop :=
  ∃ D : ForcingDiagram M I, D.full = P ∧ Presents D v

theorem Supports.reindex {P : ForcingPoset M.carrier} {v : I → Fin 10 → ZFSet.{u}}
    (h : Supports P v) {J : Type} [PartialOrder J] (f : J ↪o I) : Supports P (v ∘ f) := by
  obtain ⟨D, he, hv⟩ := h
  exact ⟨D.reindex f.toOrderHom, he, hv.reindex f⟩

theorem Supports.boolean {P : ForcingPoset M.carrier} {v : I → Fin 10 → ZFSet.{u}}
    (h : Supports P v) : Supports P.booleanPoset v := by
  obtain ⟨D, rfl, hv⟩ := h
  exact ⟨D.boolean, rfl, hv.boolean⟩

private theorem enough_names (p : T → Targets.{u} 4) :
    ∃ (B : Type u) (_ : CompleteBooleanAlgebra B), Nontrivial B ∧ BooleanCCC B ∧
      ∀ (J : Type) [PartialOrder J] [Finite J] (r : J → T),
        Monotone (fun j => (p (r j)).c) →
        ∃ (F : J → CompleteSubalgebra B) (z : ∀ j, RealName (F j)), Marked (p ∘ r) F z := by
  obtain ⟨ρ, hρ⟩ := bddAbove_of_small (s := Set.range (fun t => (p t).c))
  let κ := max ℵ₀ ρ
  obtain ⟨μ, hμ⟩ := bddAbove_of_small (s := Set.range (Avoidance.supply κ))
  let D := μ.ord.ToType
  obtain ⟨B, _, hb, hc, hu, x, hx⟩ := universal_with_reals κ D
  refine ⟨B, inferInstance, hb, hc, fun J _ _ r hm => ?_⟩
  let _ := Fintype.ofFinite J
  have ha : Avoidance.supply κ (Fintype.card J) ≤ #D :=
    (hμ (Set.mem_range_self _)).trans (mk_ord_toType μ).ge
  have hp (j : J) : ((p ∘ r) j).c ≤ κ :=
    (hρ (Set.mem_range_self (r j))).trans (le_max_right _ _)
  obtain ⟨F, z, hs, -⟩ := hu.marked hc (le_max_left _ _) ha x hx hp hm (fun _ => ∅) (by simp)
  exact ⟨F, z, hs⟩

private theorem orders_countable (n : ℕ) : Countable (PartialOrder (Fin n)) := by
  classical
  let f (o : PartialOrder (Fin n)) : Fin n → Fin n → Prop := o.le
  have hf : Function.Injective f := by
    intro a b hab
    exact PartialOrder.ext fun x y => iff_of_eq (congrFun (congrFun hab x) y)
  exact hf.countable

private def Accepts (p : T → Targets.{u} 4) (s : Hull.{u}) (P : ForcingPoset s.model.carrier)
    {J : Type} (o : PartialOrder J) (r : J → T) : Prop :=
  Monotone (fun j => (p (r j)).c) → Supports P (entries s ∘ p ∘ r)

private theorem accepts_of_equiv {p : T → Targets.{u} 4} {s : Hull.{u}}
    {P : ForcingPoset s.model.carrier} {J : Type} (e : J ≃ I)
    (h : ∀ o : PartialOrder J, ∀ r : J → T, Accepts p s P o r)
    (r : I → T) (hm : Monotone fun i => (p (r i)).c) :
    Supports P (entries s ∘ p ∘ r) := by
  let o := e.partialOrder
  let f : J ≃o I := { e with map_rel_iff' := Iff.rfl }
  have ha := h o (r ∘ f) (hm.comp f.monotone)
  have hb := ha.reindex f.symm.toOrderEmbedding
  simpa only [Function.comp_def, OrderIso.coe_toOrderEmbedding, OrderIso.apply_symm_apply] using hb

private theorem accepts_all {p : T → Targets.{u} 4} {s : Hull.{u}}
    {P : ForcingPoset s.model.carrier}
    (h : ∀ n : ℕ, ∀ o : PartialOrder (Fin n), ∀ r : Fin n → T, Accepts p s P o r)
    [Finite I] (r : I → T) (hm : Monotone fun i => (p (r i)).c) :
    Supports P (entries s ∘ p ∘ r) := by
  let _ := Fintype.ofFinite I
  exact accepts_of_equiv (Fintype.equivFin I).symm (h _) r hm

/-- The ground and the ambient ccc forcing may be fixed before choosing a finite diagram.
All vertices of each such diagram occur in every generic extension by that forcing. -/
theorem countable_list [Countable T] (p : T → Targets.{u} 4) :
    ∀ᶠ s in hulls, ∃ P : ForcingPoset s.model.carrier, HasCCC s.model.carrier P ∧
      ∀ (J : Type) [PartialOrder J] [Finite J] (r : J → T), Monotone (fun j => (p (r j)).c) →
        Supports P (entries s ∘ p ∘ r) := by
  obtain ⟨B, _, hb, hc, hu⟩ := enough_names p
  let A := BooleanForcing.poset B
  have ht {J : Type} [Finite J] (o : PartialOrder J) (r : J → T) :
      ∀ᶠ s in hulls, ∀ P : ForcingPoset s.model.carrier, Restriction s A P →
        Accepts p s P o r := by
    by_cases hm : Monotone (fun i => (p (r i)).c)
    · obtain ⟨F, z, hf⟩ := hu _ r hm
      filter_upwards [hf.systems hc] with s hs P hp _ using hs P hp
    exact Eventually.of_forall fun _ _ _ h => (hm h).elim
  have he (n : ℕ) : ∀ᶠ s in hulls, ∀ o : PartialOrder (Fin n), ∀ r : Fin n → T,
      ∀ P : ForcingPoset s.model.carrier, Restriction s A P → Accepts p s P o r := by
    let _ := orders_countable n
    exact eventually_countable_forall.mpr fun o => eventually_countable_forall.mpr (ht o)
  filter_upwards [eventually_restrict A (BooleanForcing.hasCCC hc),
    eventually_countable_forall.mpr he] with s hs hv
  obtain ⟨P, hp, hccc⟩ := hs
  exact ⟨P, hccc, fun _ _ _ => accepts_all (p := p) (fun n o r => hv n o r P hp)⟩

end TopologyByExample.Forcing.Cichon
