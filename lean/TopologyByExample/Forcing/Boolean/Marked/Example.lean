/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Boolean.ChangeGround.Example
public import TopologyByExample.Forcing.Boolean.Joint.Observe
public import TopologyByExample.Forcing.Boolean.Marked.Power
public import TopologyByExample.Forcing.Boolean.Marked.Product
public import TopologyByExample.Forcing.Boolean.Marked.Push
public import TopologyByExample.Forcing.Boolean.Marked.Question

/-!
# A retained pair of names whose answer changes

The first stage marks a set and its entire power set. The product
embedding retains both marks. The extra generic witnesses a change
in an existential property of these same two objects.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing.Marked

open ZFSet

open TransitiveModel ForcingPoset

variable {M : CTM.{u}} (P : ForcingPoset M.carrier) {Q : ForcingPoset M.carrier}

/-- Ask whether some subset of the first mark is missing from the second. -/
def missing {L : Type} (a b : L) : Question L :=
  ⟨true, missingSubset, fun | 0 => some a | _ + 1 => some b⟩

theorem point_missing (X : Marked M) {G} (hg : IsGeneric X.poset G) (a b : X.Label) :
    hg.point (X.certificate [missing a b]) ↔
      ∃ x ∈ (M.extend _ hg).carrier, x ⊆ val G (X.name a) ∧ x ∉ val G (X.name b) := by
  rw [certificate, List.map_singleton, Joint.value_singleton, Joint.Request.point_value _ hg]
  exact realize_missingSubset (M := (M.extend _ hg).carrier)
    (val G ∘ (X.request (missing a b)).env)

theorem withPowerOf_complete (σ : P.Name) :
    (withPowerOf σ).certificate [missing false true] = ⊥ := by
  forcing_ext G hg [point_missing (withPowerOf σ) hg false true]
  rintro ⟨x, hx, hs, hn⟩
  change IsGeneric P G at hg
  change x ⊆ σ.eval hg at hs
  change x ∉ σ.powerset.eval hg at hn
  rw [ForcingPoset.Name.eval_powerset] at hn
  exact hn ((mem_powersetIn (σ.mem_extend hg)).mpr ⟨hx, hs⟩)

theorem withPower_complete {A} (ha : A ∈ M.carrier) :
    (withPower P ha).certificate [missing false true] = ⊥ :=
  withPowerOf_complete P (P.checkName ha)

/-- After adjoining a generic second coordinate the old power set
is still the same object, but the same test now has top value. -/
theorem product_changes_answer (hs : Q.Splits) :
    let X := withPower P Q.P_mem
    let i := prodInl P Q
    let f := X.retain i
    X.certificate [missing false true] = ⊥ ∧
      (X.push i).certificate [missing (f.labels false) (f.labels true)] = ⊤ := by
  refine ⟨withPower_complete P Q.P_mem, ?_⟩
  forcing_ext G hg [point_missing]
  change IsGeneric (prodPoset P Q) G at hg
  obtain ⟨hl, hr, _⟩ := prod_generic_split hg
  refine ⟨genericSet Q ((prodInr P Q).preimage G),
    (prodInr P Q).genericExtension_subset G (genericSet_mem_genericExtension Q hr.toIsFilter),
    ?_, ?_⟩
  · change _ ⊆ val G ((prodInl P Q).mapName (check P.one Q.P))
    rw [CompleteEmbedding.val_mapName _ (isName_check P.one_mem_P Q.P), val_check hl.one_mem]
    exact fun _ he => hr.subset ((mem_genericSet hr.subset).mp he)
  · change _ ∉ ((P.checkName Q.P_mem).powerset.map (prodInl P Q)).eval hg
    simp only [forcing_simps]
    exact fun he ↦ right_generic_new P hs hg ((mem_powersetIn (hl.base_subset Q.P_mem)).mp he).1

/-- Two Cohen factors distinguish asking what happened at the first
stage from asking the same question now, on the retained pair. -/
theorem cohen_answers (M : CTM.{u}) :
    let P := cohenPoset M.carrier omega omega_mem
    let X := withPower P P.P_mem
    let i := prodInl P P
    let f := X.retain i
    (Joint.observe f.base [X.request (missing false true)]).value = ⊥ ∧
      (X.push i).certificate [missing (f.labels false) (f.labels true)] = ⊤ := by
  let P := cohenPoset M.carrier omega omega_mem
  obtain ⟨hn, ht⟩ := product_changes_answer P (Q := P)
    (cohenPoset_splits omega_mem (zfNat_mem_omega 0))
  refine ⟨?_, ht⟩
  rw [Joint.observe_value]
  exact (congrArg (prodInl P P).internalHom hn).trans (map_bot _)

end TopologyByExample.Forcing.Marked
