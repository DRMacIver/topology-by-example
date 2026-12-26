/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.OpenProblems.Resolved.T5RadialModel.Encode
public import TopologyByExample.OpenProblems.Resolved.T5RadialModel.Incidence

/-!
# Reflection of countable expansion witnesses

One test takes the code of a limit ordinal and a function on a cofinal
subset to the code of a point and a neighbourhood assignment. The domain
of that assignment recovers the chosen cofinal subset.

This file was written by GPT-6.3 Astra (OpenAI's AI model) working under the direction of
Deklan Webster.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing.IncidenceTable

open TransitiveModel

open StageReflection

variable {V W : Set ZFSet.{u}} [TransitiveModel V] [TransitiveModel W]
  {κ K X Y T U A B f w c m x y δ γ : ZFSet.{u}}

/-- A nonzero limit ordinal has a member. -/
theorem nonempty_limit (hl : IsLimitOrdinal δ) : ∃ i, i ∈ δ :=
  (ZFSet.eq_empty_or_nonempty δ).resolve_left hl.2.1

/-- A cofinal domain of the given kind is nonempty. -/
theorem Cofinal.ne (h : Cofinal δ A) (hl : IsLimitOrdinal δ) : A ≠ ∅ := by
  obtain ⟨i, hi⟩ := nonempty_limit hl
  obtain ⟨j, hj, _⟩ := h.2 i hi
  exact fun he ↦ ZFSet.notMem_empty _ (he ▸ hj)

/-- The property of escaping every point persists when the range space grows. -/
theorem Escapes.widen (h : Escapes X δ A f) (hf : ZFSet.IsFunc A X f)
    (hl : IsLimitOrdinal δ) : Escapes Y δ A f := by
  intro y _
  by_cases hy : y ∈ X
  · exact h _ hy
  obtain ⟨i, hi⟩ := nonempty_limit hl
  exact ⟨_, hi, fun _ _ _ he ↦ hy (ZFSet.pair_mem_prod.mp (hf.1 he)).2⟩

/-- Increasing the ambient bound does not change the decoded graph. -/
theorem Packed.widen (h : Packed m γ x δ f) (hf : ZFSet.IsFunc ZFSet.omega γ x)
    (hs : γ ⊆ K) : Packed m K x δ f := by
  refine ⟨h.1, fun z hz ↦ ?_, fun i _ b _ he ↦ ?_⟩
  · obtain ⟨_, hi, _, hb, ht⟩ := h.2.1 z hz
    exact ⟨_, hs hi, _, hs hb, ht⟩
  obtain ⟨n, hn, hi, hb⟩ := he
  exact h.2.2 _ (hi.bound hf) _ (hb.bound hf) ⟨n, hn, hi, hb⟩

/-- An encoded neighbourhood assignment for the given list. -/
def Test (V : Set ZFSet.{u}) (m K κ X T x y : ZFSet.{u}) : Prop :=
  ∃ δ ∈ κ, ∃ f ∈ V, Packed m K x δ f ∧ ∃ B ∈ V, Cofinal δ B ∧ B ⊆ dom f ∧
    ∃ w ∈ X, ∃ c ∈ V, Packed m K y w c ∧ Expansion κ X T δ B f w c

/-- The test is first order in the last model. -/
theorem def_test (hm : m ∈ V) (hK : K ∈ V) (hk : κ ∈ V) (hx : X ∈ V) (ht : T ∈ V) :
    Definable2 V (Test V m K κ X T) := by
  unfold Test Cofinal Expansion Sub At
  zfdef [def_packed hm hK]

/-- Any encoded request from an escaping sequence has an encoded answer. -/
theorem answer (hm : m ∈ W) (hs : Slots m) (hK : K ∈ W) (hk : κ = aleph1In W)
    (hX : X ⊆ K) (hk' : κ ⊆ K) (hsel : Selection W κ X T)
    (hd : δ ∈ κ) (hl : IsLimitOrdinal δ) (ha : A ∈ W) (hc : Cofinal δ A)
    (hfm : f ∈ W) (hf : ZFSet.IsFunc A X f) (he : Escapes X δ A f)
    (hx : Packed m K x δ f) :
    ∃ y ∈ W, ZFSet.IsFunc ZFSet.omega K y ∧ Test W m K κ X T x y := by
  obtain ⟨B, hb, hbc, hba, w, hw, c, hcm, hu⟩ := hsel _ hd hl _ ha hc _ hfm hf he
  subst κ
  have hc' := isCountableIn_of_subset hb (trans aleph1In_mem hd) hbc.1
    (isCountableIn_of_mem_aleph1In hd)
  obtain ⟨y, hy, hyf, hpy⟩ := encode hm hs hK (hX hw)
    (fun _ h ↦ hk' (isOrdinal_aleph1In.isTransitive _ hd (hbc.1 h)))
    hb hc' (hbc.ne hl) hcm (widen hu.1 hk')
  exact ⟨_, hy, hyf, _, hd, _, hfm, hx, _, hb, hbc, (dom_eq_of_isFunc hf).symm ▸ hba,
    _, hw, _, hcm, hpy, hu⟩

/-- At a closed stage the decoded expansion and its limit are available there. -/
theorem pull (hv : V ⊆ W) (hm : m ∈ V) (hs : Slots m) (hK : K ∈ W)
    (h1 : κ = aleph1In V) (h1' : κ = aleph1In W)
    (hX : X ⊆ K) (hγ : γ ∈ V) (hsub : γ ⊆ K) (hle : κ ⊆ γ)
    (hsel : Selection W κ X T)
    (hr : ∀ x ∈ V, ZFSet.IsFunc ZFSet.omega γ x →
      (∃ y ∈ W, ZFSet.IsFunc ZFSet.omega K y ∧ Test W m K κ X T x y) →
      ∃ y ∈ V, ZFSet.IsFunc ZFSet.omega γ y ∧ Test W m K κ X T x y)
    (hd : δ ∈ κ) (hl : IsLimitOrdinal δ) (ha : A ∈ V) (hc : Cofinal δ A)
    (hfm : f ∈ V) (hf : ZFSet.IsFunc A (X ∩ γ) f) (he : Escapes (X ∩ γ) δ A f) :
    ∃ B ∈ V, Cofinal δ B ∧ B ⊆ A ∧ ∃ w ∈ X ∩ γ, ∃ c ∈ V, Expansion κ X T δ B f w c := by
  subst κ
  have ha' := isCountableIn_of_subset ha (trans aleph1In_mem hd) hc.1
    (isCountableIn_of_mem_aleph1In hd)
  obtain ⟨x, hx, hxf, hp⟩ := encode hm hs hγ (hle hd)
    (fun _ hi ↦ hle (isOrdinal_aleph1In.isTransitive _ hd (hc.1 hi))) ha ha' (hc.ne hl)
    hfm (widen hf (fun _ h ↦ (ZFSet.mem_inter.mp h).2))
  obtain ⟨y, hy, hyf, d, _, g, _, hg, B, _, hb, hba, w, hw, c, _, hc', hu⟩ :=
    hr x hx hxf (answer (hv hm) hs hK h1' hX (fun _ h ↦ hsub (hle h)) hsel
      hd hl (hv ha) hc (hv hfm) (widen hf (fun _ h ↦ (ZFSet.mem_inter.mp h).1))
      (he.widen hf hl) (hp.widen hxf hsub))
  obtain ⟨rfl, rfl⟩ := hp.unique hg hs hxf hsub
  obtain ⟨hw', hm'⟩ := hc'.mem hm hγ hy hyf hsub
  rw [dom_eq_of_isFunc hf] at hba
  have hb' := dom_mem hm'
  rw [dom_eq_of_isFunc hu.1] at hb'
  exact ⟨_, hb', hb, hba, _, ZFSet.mem_inter.mpr ⟨hw, hw'⟩, _, hm', hu⟩

end TopologyByExample.Forcing.IncidenceTable
