/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.OpenProblems.Resolved.NormalRanks.NarrowDensity
public import TopologyByExample.Forcing.Constructible.Consequences

/-!
# The small-set principle in a forcing extension

Start in a constructible model. Distributivity leaves all the relevant
cardinals unchanged, and leaves the power set of ℵω unchanged as well.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing.Narrow

open ZFSet TransitiveModel

variable {M : Set ZFSet.{u}} [TransitiveModel M]

variable {N : Set ZFSet.{u}} [TransitiveModel N]

theorem width_eq (h : ShortSequences M N (height M)) : width N = width M := by
  apply alephOmegaIn_eq_of_alephNatIn
  intro n
  induction n with
  | zero => rfl
  | succ n ih =>
    rw [alephNatIn, ih]
    exact h.successor (height_ord.subset_of_mem width_lt (alephNatIn_mem_alephOmegaIn n))

theorem height_eq (h : ShortSequences M N (height M)) : height N = height M := by
  unfold height
  rw [width_eq h]
  exact h.successor width_lt

theorem of_sequences (h : ShortSequences M N (height M)) (hgch : GCHIn M)
    {p : ZFSet.{u}} (hp : p ∈ N) (hu : IsFunction p) (hd : dom p = height M)
    (he : ∀ δ ∈ height M, GoodAt M p δ) : InModel N := by
  unfold InModel
  rw [width_eq h, height_eq h, h.powersetIn_eq width_lt width_mem
    (hasInjectionIn_refl width_mem)]
  refine ⟨h.up (hgch _ width_mem isCardinalIn_alephOmegaIn width_inf), p, hp, ?_, ?_⟩
  · refine isFunc_of_apply_mem hu hd fun δ hδ ↦ (mem_powersetIn (h.subset height_mem)).mpr ?_
    exact ⟨apply_mem hp (h.subset (trans height_mem hδ)),
      (he δ hδ).1.trans (height_ord.subset_of_mem hδ)⟩
  intro δ hδ
  obtain ⟨_, ⟨i, hi, hinj⟩, A, ha, hs, hc, hA⟩ := he δ hδ
  exact ⟨⟨i, (width_eq h).symm ▸ hi, h.up hinj⟩, A, h.subset ha, hs, hc, hA⟩

theorem inModel_extend (X : CTM.{u}) (hgch : GCHIn X.carrier) {G : Set ZFSet.{u}}
    (hG : IsGeneric (poset X.carrier) G) : InModel (X.extend (poset X.carrier) hG).carrier := by
  let P := poset X.carrier
  let Y := X.extend P hG
  have h : ShortSequences X.carrier Y.carrier (height X.carrier) :=
    ShortSequences.of_functions width_mem isOrdinal_alephOmegaIn
      (subset_genericExtension P hG.one_mem)
      fun _ hZ _ hf hu ↦ distributive.mem width_mem hG hZ hf hu
  have : TransitiveModel (genericExtension X.carrier P.P G) := Y.model
  obtain ⟨p, hp, hu, hd, he⟩ := generic_function hG
  exact of_sequences h hgch hp hu hd he

/-- A countable transitive model satisfying the small-set principle. -/
theorem exists_ctm_narrow : ∃ X : CTM.{u}, InModel X.carrier := by
  obtain ⟨X, _, hgch, _⟩ := exists_ctm_constructible.{u}
  obtain ⟨G, hG, _⟩ := exists_generic X (poset X.carrier) (poset X.carrier).one_mem_P
  exact ⟨_, inModel_extend X hgch hG⟩

end TopologyByExample.Forcing.Narrow
