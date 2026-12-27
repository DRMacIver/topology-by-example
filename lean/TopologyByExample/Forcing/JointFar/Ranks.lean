/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Cardinals.AlephOneBounds
public import TopologyByExample.Forcing.Submodels.CountableModel
import TopologyByExample.Forcing.Combinatorics.PressingDown
import TopologyByExample.Forcing.PartitionTight.Closure
import TopologyByExample.Forcing.TreePoset.Params

/-!
# Ranks of countable ordinals

Let `E` be a set of relations. A task is a set `d` of triples `(R, (γ, β))` with `R` in `E` and
countable ordinals `γ` and `β`, such that for all `R` and `γ` some `(R, (γ, β))` belongs to `d`. Let
`e` be a countable set of tasks. A set `X` of pairs `(r, γ)` of a natural number and a countable
ordinal is coherent for `e` and `R` if the following holds for `(r, γ)` in `X`. For each `r' < r`
and each `α < γ` there is `(r', γ')` in `X` with `α < γ' < γ` such that every task in `e` contains
some `(R, (γ', β))` with `β < γ`. So `r` is a lower bound for the rank of `γ` as a limit of ordinals
which are closed under the tasks. For every `r` some coherent set contains `(r, γ)` for arbitrarily
large `γ`.

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public section

universe u

namespace TopologyByExample.Forcing.FarRelationRows.Joint

open TransitiveModel TreePoset PPointLimit PartitionTight

variable {V : Set ZFSet.{u}} [TransitiveModel V] {E K R X e d r α β γ θ : ZFSet.{u}}

/-- For each relation in `E` and each countable ordinal the task `d` gives a countable ordinal. -/
def IsTask (V : Set ZFSet.{u}) [TransitiveModel V] (E d : ZFSet.{u}) : Prop :=
  ∀ R ∈ E, ∀ γ ∈ aleph1In V, ∃ β ∈ aleph1In V, ZFSet.pair R (ZFSet.pair γ β) ∈ d

/-- The set `X` of pairs of a natural number and an ordinal is coherent for the tasks in `e`. -/
def Coherent (V : Set ZFSet.{u}) [TransitiveModel V] (e R X : ZFSet.{u}) : Prop :=
  ∀ r ∈ ZFSet.omega.{u}, ∀ γ ∈ aleph1In V, ZFSet.pair r γ ∈ X → ∀ r' ∈ r, ∀ α ∈ γ, ∃ γ' ∈ γ,
    α ∈ γ' ∧ ZFSet.pair r' γ' ∈ X ∧ ∀ d ∈ e, ∃ β ∈ γ, ZFSet.pair R (ZFSet.pair γ' β) ∈ d

/-- For each natural number `r` some coherent set contains pairs `(r, γ)` for late `γ`. -/
theorem exists_coherent (heV : e ∈ V) (hec : IsCountableIn V e) (he : ∀ d ∈ e, IsTask V E d)
    (hR : R ∈ E) (hRV : R ∈ V) (hr : r ∈ ZFSet.omega.{u}) (hα : α ∈ aleph1In V) :
    ∃ X ∈ V, X ⊆ ZFSet.prod ZFSet.omega (aleph1In V) ∧ Coherent V e R X ∧
      ∃ γ ∈ aleph1In V, α ∈ γ ∧ ZFSet.pair r γ ∈ X := by
  have h1 := aleph1In_mem (M := V)
  have hω : ZFSet.omega.{u} ∈ V := omega_mem
  have ho := isOrdinal_aleph1In (M := V)
  have hA := prod_mem hω h1
  have hPA := powersetIn_mem hA
  -- the union of all coherent sets
  let U := ZFSet.sep (fun z ↦ ∃ X ∈ powersetIn V (ZFSet.prod ZFSet.omega (aleph1In V)),
    Coherent V e R X ∧ z ∈ X) (ZFSet.prod ZFSet.omega (aleph1In V))
  have hU : U ∈ V := sep_mem_of_definable (by unfold Coherent; zfdef) hA
  have hUs : U ⊆ ZFSet.prod ZFSet.omega (aleph1In V) := ZFSet.sep_subset
  have hUX {X} (hX : X ∈ V) (hXs : X ⊆ ZFSet.prod ZFSet.omega (aleph1In V))
      (hc : Coherent V e R X) : X ⊆ U := fun z hz ↦
    ZFSet.mem_sep.mpr ⟨hXs hz, X, (mem_powersetIn hA).mpr ⟨hX, hXs⟩, hc, hz⟩
  have hUc : Coherent V e R U := fun r hr γ hγ h r' hr' α hα ↦ by
    obtain ⟨-, X, hX, hc, h⟩ := ZFSet.mem_sep.mp h
    obtain ⟨hXV, hXs⟩ := (mem_powersetIn hA).mp hX
    obtain ⟨γ', h2, h3, h4, h5⟩ := hc r hr γ hγ h r' hr' α hα
    exact ⟨γ', h2, h3, hUX hXV hXs hc h4, h5⟩
  suffices h : ∀ r : ZFSet.{u}, r ∈ ZFSet.omega.{u} → ∀ α ∈ aleph1In V, ∃ γ ∈ aleph1In V, α ∈ γ ∧
      ZFSet.pair r γ ∈ U from ⟨U, hU, hUs, hUc, h r hr α hα⟩
  intro r
  induction r using ZFSet.inductionOn with
  | _ r ih =>
    intro hr α hα
    have hrω {r'} (h : r' ∈ r) : r' ∈ ZFSet.omega.{u} := isOrdinal_omega.isTransitive _ hr h
    have hrV := trans hω hr
    have hrc : IsCountableIn V r := isCountableIn_of_mem_aleph1In (omega_subset_aleph1In hr)
    -- the ordinals closed under one step
    obtain ⟨C, -, hCc, hC⟩ := exists_club_closed (M := V)
      (R := fun a c ↦ ∀ r' ∈ r, ∃ γ' ∈ c, a ∈ γ' ∧ ZFSet.pair r' γ' ∈ U ∧
        ∀ d ∈ e, ∃ β ∈ c, ZFSet.pair R (ZFSet.pair γ' β) ∈ d) (by zfdef) fun a ha ↦ by
      obtain ⟨c, hc, h⟩ := exists_countable_bound hrV hrc (R := fun r' c ↦ ∃ γ' ∈ c,
        a ∈ γ' ∧ ZFSet.pair r' γ' ∈ U ∧ ∀ d ∈ e, ∃ β ∈ c, ZFSet.pair R (ZFSet.pair γ' β) ∈ d)
        (by have := trans h1 ha; zfdef) fun r' hr' ↦ by
          obtain ⟨γ', hγ', h2, h3⟩ := ih r' hr' (hrω hr') a ha
          obtain ⟨c, hc, h⟩ := exists_countable_bound heV hec
            (R := fun d β ↦ ZFSet.pair R (ZFSet.pair γ' β) ∈ d)
            (by have := trans h1 hγ'; zfdef) fun d hd ↦ he d hd R hR γ' hγ'
          obtain ⟨m, hm, h4, h5⟩ := exists_aleph1In_upper hc (isLimitOrdinal_aleph1In.2.2 γ' hγ')
          exact ⟨m, hm, γ', h5 (ZFSet.mem_insert _ _), h2, h3, fun d hd ↦
            let ⟨β, hβ, h⟩ := h d hd
            ⟨β, h4 hβ, h⟩⟩
      refine ⟨c, hc, fun r' hr' ↦ ?_⟩
      obtain ⟨c', hc', γ', h2, h3, h4, h5⟩ := h r' hr'
      have ht := (ho.mem hc).isTransitive _ hc'
      exact ⟨γ', ht h2, h3, h4, fun d hd ↦ let ⟨β, hβ, h⟩ := h5 d hd; ⟨β, ht hβ, h⟩⟩
    obtain ⟨γ, hγC, hαγ⟩ := hCc.2.1 α hα
    have hγ := hCc.1 hγC
    have hp : ZFSet.pair r γ ∈ ZFSet.prod ZFSet.omega (aleph1In V) :=
      ZFSet.pair_mem_prod.mpr ⟨hr, hγ⟩
    -- the pair can be added to the coherent set
    refine ⟨γ, hγ, hαγ, hUX (X := insert (ZFSet.pair r γ) U) (insert_mem (trans hA hp) hU)
      (fun z hz ↦ (ZFSet.mem_insert_iff.mp hz).elim (· ▸ hp) (hUs ·)) ?_
        (ZFSet.mem_insert _ _)⟩
    intro r₁ hr₁ γ₁ hγ₁ h r' hr' a ha
    rcases ZFSet.mem_insert_iff.mp h with h | h
    · obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp h
      obtain ⟨c, hc, -, c', hc', h⟩ := (hC γ₁ hγC).2 a ha
      obtain ⟨γ', h2, h3, h4, h5⟩ := h r' hr'
      have ht {x} (h : x ∈ c') : x ∈ γ₁ :=
        (ho.mem hγ).isTransitive _ hc (((ho.mem (ho.isTransitive _ hγ hc)).isTransitive _ hc') h)
      exact ⟨γ', ht h2, h3, ZFSet.mem_insert_of_mem _ h4, fun d hd ↦
        let ⟨β, hβ, h⟩ := h5 d hd
        ⟨β, ht hβ, h⟩⟩
    · obtain ⟨γ', h2, h3, h4, h5⟩ := hUc r₁ hr₁ γ₁ hγ₁ h r' hr' a ha
      exact ⟨γ', h2, h3, ZFSet.mem_insert_of_mem _ h4, h5⟩

/-- The coherent set can be found in an elementary submodel. -/
theorem exists_coherent_model (hK : Model V θ K) (heK : e ∈ K) (hec : IsCountableIn V e)
    (he : ∀ d ∈ e, IsTask V E d) (hR : R ∈ E) (hRK : R ∈ K) (hr : r ∈ ZFSet.omega.{u}) :
    ∃ X ∈ K, Coherent V e R X ∧ ∃ γ ∈ Model.height V K, ∅ ∈ γ ∧ ZFSet.pair r γ ∈ X := by
  have h1 := hK.aleph1 heK
  have hω := hK.omega_mem heK
  have hne : ∃ x, x ∈ K := ⟨e, heK⟩
  have hrK := hK.countable_subset hω isCountableIn_omega hr
  have h0 := hK.countable_subset hω isCountableIn_omega ZFSet.omega_zero
  obtain ⟨X, hX, hXs, h⟩ := exists_coherent (hK.trans heK) hec he hR (hK.trans hRK) hr
    (omega_subset_aleph1In ZFSet.omega_zero)
  obtain ⟨X, hXK, hXc, h⟩ := exists_mem_model hK (Model.prod_mem hK hω h1)
    (R := fun X ↦ Coherent V e R X ∧ ∃ γ ∈ aleph1In V, ∅ ∈ γ ∧ ZFSet.pair r γ ∈ X)
    (by unfold Coherent; bdef hne) hX hXs h
  obtain ⟨γ, hγK, h⟩ := hK.pick (sep_mem_model hK h1
    (R := fun γ ↦ ∅ ∈ γ ∧ ZFSet.pair r γ ∈ X) (by bdef hne))
    (let ⟨γ, hγ, h⟩ := h; ⟨γ, ZFSet.mem_sep.mpr ⟨hγ, h⟩⟩)
  obtain ⟨hγ, h⟩ := ZFSet.mem_sep.mp h
  exact ⟨X, hXK, hXc, γ, ZFSet.mem_inter.mpr ⟨hγK, hγ⟩, h⟩

end TopologyByExample.Forcing.FarRelationRows.Joint
