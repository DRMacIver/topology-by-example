/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.PointChains.Formula.Coding
public import TopologyByExample.Forcing.PointChains.Formula.Ideal
public import TopologyByExample.Forcing.PointChains.Formula.Raw
public import TopologyByExample.Forcing.PointChains.Copies
public import TopologyByExample.Forcing.PointChains.Formula.Coded

/-!
# A choice formula for the single-family forcing

The extra argument is the set of points. A cover need only exist at
the stage where the name for this set is considered. The selected order
is a coded copy, allowing any listing of its transitive closure.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public noncomputable section

universe u

namespace TopologyByExample.Forcing.PointProduct.Single.Formula

open TransitiveModel TreePoset NamedOrder

variable {V : Set ZFSet.{u}} [TransitiveModel V]
variable {T X r : ZFSet.{u}}

/-- The order is the coded forcing for a single family with section `T`. -/
@[expose] def Selected (V : Set ZFSet.{u}) [TransitiveModel V] (r T : ZFSet.{u}) : Prop :=
  ∃ τ ∈ V, ∃ φ ∈ V, ∃ J ∈ V, ∃ κ ∈ V, ∃ s ∈ V, sec V natPairs τ ∅ = T ∧
    ∃ S : Single V {∅} τ φ J ∅, Lists κ s (code S.poset) ∧ r = codedOrder S.poset s κ

theorem selected : Uniform.{u} fun V _ ρ ↦ Selected V (ρ 0) (ρ 1) := by
  have h : Uniform.{u} fun V _ ρ ↦
      ∃ τ ∈ V, ∃ φ ∈ V, ∃ J ∈ V, ∃ κ ∈ V, ∃ s ∈ V, sec V natPairs τ ∅ = ρ 1 ∧
        Single V {∅} τ φ J ∅ ∧ ∃ P ∈ V, ∃ L ∈ V, ∃ o ∈ V,
          Raw V τ φ J P L o ∧ Encoded V P L o κ s (ρ 0) := by
    unfold natPairs
    uform_auto [term_sec, single, raw, encoded]
  refine h.of_iff fun V _ ρ hρ ↦ ?_
  constructor
  · rintro ⟨τ, hτ, φ, hφ, J, hJ, κ, hκ, s, hs, he, S, P, hP, L, hL, o, _, hp, h⟩
    obtain ⟨rfl, rfl, rfl⟩ := (raw_iff S hP hL).mp hp
    exact ⟨τ, hτ, φ, hφ, J, hJ, κ, hκ, s, hs, he, S, (encoded_iff hκ hs (hρ 0)).mp h⟩
  · rintro ⟨τ, hτ, φ, hφ, J, hJ, κ, hκ, s, hs, he, S, h⟩
    exact ⟨τ, hτ, φ, hφ, J, hJ, κ, hκ, s, hs, he, S, _, S.poset.P_mem, _, S.poset.le_mem,
      _, S.poset.one_mem, (raw_iff S S.poset.P_mem S.poset.le_mem).mpr ⟨rfl, rfl, rfl⟩,
      (encoded_iff hκ hs (hρ 0)).mpr h⟩

/-- The predicate to use when choosing a name for the stage order. -/
def form (V : Set ZFSet.{u}) (ρ : ℕ → ZFSet.{u}) : Prop :=
  Realize V selected.{u}.choose ρ

theorem pure_form : PureFormula form.{u} :=
  ⟨selected.{u}.choose, fun _ _ _ _ ↦ Iff.rfl⟩

theorem form_iff (hr : r ∈ V) (hT : T ∈ V) :
    form V (vars r T fun _ ↦ ∅) ↔ Selected V r T := by
  refine selected.{u}.choose_spec V (vars r T fun _ ↦ ∅) ?_
  rintro (_ | _ | i)
  exacts [hr, hT, empty_mem V]

theorem selected_iff (hX : X ∈ V) (hr : r ∈ V) (ho : IsOrderOn X r) :
    Selected V r T ↔ ∃ A : Diagram (orderPoset hX hr ho), A.points = T := by
  constructor
  · rintro ⟨τ, _, φ, _, J, _, κ, hκ, s, hs, he, S, h, rfl⟩
    let A := NoNewReals.Coding.of_lists hX hr ho hκ hs h rfl
    exact ⟨⟨τ, φ, J, A.κ, A.s, S, A.κ_mem, A.s_mem, A.lists, A.carrier, A.copy⟩, he⟩
  · rintro ⟨A, he⟩
    exact ⟨A.τ, A.single.fams.points_mem, A.φ, A.single.fams.cover_mem,
      A.J, A.single.ideal.mem, A.κ, A.κ_mem, A.s, A.s_mem, he, A.single, A.lists,
      A.coding.eq_codedOrder⟩

end TopologyByExample.Forcing.PointProduct.Single.Formula
