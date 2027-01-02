/-
Copyright (c) 2027 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Cardinals.CountableGeneration
public import TopologyByExample.Forcing.Definability.CountableChoice
import TopologyByExample.Forcing.PartitionForcing.Definability

/-!
# Countable unions in a weak model

There are two selections in the usual proof of the cardinal bound on a
union. Choose injections for the individual sets, then assign each point
a code. When the index set and the bound are countable the second step
uses a well-order, and the first uses just countable choice.

The covering argument is adapted from `Cardinals.Unions` by Gemini (Google’s AI model)
and Claude (Anthropic’s AI model) under the direction of David R. MacIver.
This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public section

universe u

namespace TopologyByExample.Forcing

open TransitiveModel

variable {M : Set ZFSet.{u}} [TransitiveZF M]

/-- Suppose that every member of `X` is related to a member of `I`, and that for every `i ∈ I` the
members of `X` related to `i` form a set which injects into `μ`. Then `X` injects into `I × μ`. -/
theorem ChoiceOn.prod_of_cover {X I μ : ZFSet.{u}} {R : ZFSet.{u} → ZFSet.{u} → Prop}
    (hc : ChoiceOn M I (powersetIn M (ZFSet.prod X μ)))
    (hw : WellOrderableIn M (ZFSet.prod I μ))
    (hX : X ∈ M) (hI : I ∈ M) (hμ : μ ∈ M) (hR : Definable2 M R) (h : ∀ x ∈ X, ∃ i ∈ I, R i x)
    (hs : ∀ i ∈ I, HasInjectionIn M (ZFSet.sep (R i) X) μ) :
    HasInjectionIn M X (ZFSet.prod I μ) := by
  have hF := powersetIn_mem (prod_mem hX hμ)
  have hi : Definable2 M fun i f ↦ IsInjection (ZFSet.sep (R i) X) μ f := by
    unfold IsInjection; zfdef [hR]
  obtain ⟨e, he, hen, hei⟩ := hc.select hI hF hi fun i hi ↦ by
    obtain ⟨f, hf, hfi⟩ := hs i hi
    refine ⟨f, (mem_powersetIn (prod_mem hX hμ)).mpr ⟨hf, fun z hz ↦ ?_⟩, hfi⟩
    obtain ⟨y, hy, m, hm, rfl⟩ := ZFSet.mem_prod.mp (hfi.1.1 hz)
    exact ZFSet.pair_mem_prod.mpr ⟨(ZFSet.mem_sep.mp hy).1, hm⟩
  refine hw.injection (P := fun x z ↦ ∃ i ∈ I, ∃ m ∈ μ, R i x ∧
    z = ZFSet.pair i m ∧ ZFSet.pair x m ∈ apply e i) hX (prod_mem hI hμ) (by zfdef [hR]) ?_ ?_
  · intro x hx
    obtain ⟨i, hi, hix⟩ := h x hx
    obtain ⟨m, hm, -⟩ := (hei i hi).1.2 x (ZFSet.mem_sep.mpr ⟨hx, hix⟩)
    have hm' := (ZFSet.pair_mem_prod.mp ((hei i hi).1.1 hm)).2
    exact ⟨_, ZFSet.pair_mem_prod.mpr ⟨hi, hm'⟩, i, hi, m, hm', hix, rfl, hm⟩
  · rintro x hx x' hx' _ - ⟨i, hi, m, hm, hy, rfl, h⟩ ⟨i', -, m', -, hy', he, h'⟩
    obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp he
    exact (hei i hi).2 x (ZFSet.mem_sep.mpr ⟨hx, hy⟩) x' (ZFSet.mem_sep.mpr ⟨hx', hy'⟩) m hm h h'

/-- If every member of a set `A` injects into `μ`, then the union of `A` injects into `A × μ`. -/
theorem ChoiceOn.sUnion_prod {A μ : ZFSet.{u}}
    (hc : ChoiceOn M A (powersetIn M (ZFSet.prod (ZFSet.sUnion A) μ)))
    (hw : WellOrderableIn M (ZFSet.prod A μ)) (hA : A ∈ M) (hμ : μ ∈ M)
    (h : ∀ x ∈ A, HasInjectionIn M x μ) :
    HasInjectionIn M (ZFSet.sUnion A) (ZFSet.prod A μ) := by
  refine hc.prod_of_cover hw (R := fun x y ↦ y ∈ x) (sUnion_mem hA) hA hμ (by zfdef)
    (fun _ ↦ ZFSet.mem_sUnion.mp) fun x hx ↦ ?_
  rw [show ZFSet.sep (· ∈ x) (ZFSet.sUnion A) = x from ZFSet.ext fun y ↦ ZFSet.mem_sep.trans
    (and_iff_right_of_imp fun hy ↦ ZFSet.mem_sUnion.mpr ⟨x, hx, hy⟩)]
  exact h x hx

/-- Countable unions of countable sets are countable. -/
@[expose] def CountableUnionsIn (M : Set ZFSet.{u}) : Prop :=
  ∀ F ∈ M, IsCountableIn M F → (∀ s ∈ F, IsCountableIn M s) → IsCountableIn M (ZFSet.sUnion F)

theorem CountableChoiceIn.unions (hc : CountableChoiceIn M) : CountableUnionsIn M := by
  intro F hf hi h
  have hw := omega_mem (M := M)
  have hp := prod_mem hf hw
  have hb := isCountableIn_prod hf hw hi isCountableIn_omega
  have ha := hc _ hf hi _ (powersetIn_mem (prod_mem (sUnion_mem hf) hw))
  exact isCountableIn_of_hasInjectionIn (sUnion_mem hf) hp
    (ha.sUnion_prod (hb.wellOrderable hp) hf hw h) hb

/-- The hypothesis on the model is the union principle itself. -/
instance ModelOf.withCountableUnions {M : Set ZFSet.{u}} [h : ModelOf CountableChoiceIn M] :
    ModelOf CountableUnionsIn M where
  holds := h.holds.unions

theorem isCountableIn_sUnion_of_isCountableIn {M : Set ZFSet.{u}}
    [h : ModelOf CountableUnionsIn M]
    {F : ZFSet.{u}} (hFM : F ∈ M) (hFc : IsCountableIn M F)
    (hmem : ∀ s ∈ F, IsCountableIn M s) : IsCountableIn M (ZFSet.sUnion F) :=
  h.holds _ hFM hFc hmem

end TopologyByExample.Forcing
