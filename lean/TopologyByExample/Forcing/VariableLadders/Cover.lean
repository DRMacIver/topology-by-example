/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.VariableLadders.High

/-!
# Filling countable rectangles of arguments

Any countable family of coordinates can be filled up to any countable
height. Fill the missing points with the same function in each strip.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing.VariableLadders

open TransitiveModel LadderPoset

open Filter

/-- All the values at a fixed strip below a given height are present. -/
def Filled (p c β : ZFSet.{u}) : Prop :=
  ∀ y ∈ β, ∃ k ∈ ZFSet.omega, mark c y k ∈ p

namespace Edges

variable {V : Set ZFSet.{u}} [TransitiveModel V] {D : Edges.{u}}
variable {β b I c B p : ZFSet.{u}}

theorem Legal.cover_near (hp : D.Legal V B b p) (h : D.Valid V) (hI : I ∈ V)
    (hcnt : IsCountableIn V I) (hIb : I ⊆ b) (hβ : β ∈ aleph1In V) :
    ∃ q, D.Legal V B b q ∧ p ⊆ q ∧
      (∀ z ∈ q, z ∈ p ∨ z ∈ ZFSet.prod (ZFSet.prod I β) ZFSet.omega) ∧
      ∀ c ∈ I, Filled q c β := by
  have hpm := hp.mem
  have hm := trans aleph1In_mem hβ
  let A := ZFSet.sep (fun z ↦ z ∉ dom p) (ZFSet.prod I β)
  have hA : A ∈ V := sep_mem_of_definable (by zfdef) (prod_mem hI hm)
  have hc := isCountableIn_of_subset hA (prod_mem hI hm) ZFSet.sep_subset
    (isCountableIn_prod hI hm hcnt (isCountableIn_of_mem_aleph1In hβ))
  obtain ⟨g, hg, hgf, hhigh⟩ := h.high hβ
  obtain ⟨r, hr, hrf, hs⟩ := exists_selector_of_definable hA omega_mem
    (P := fun z k ↦ ∀ c ∈ I, ∀ y ∈ β, z = ZFSet.pair c y → k = apply g y)
    (by zfdef) fun z hz ↦ by
      obtain ⟨c, -, y, hy, rfl⟩ := ZFSet.mem_prod.mp (ZFSet.mem_sep.mp hz).1
      refine ⟨_, apply_mem_codomain hgf hy, fun _ _ _ _ he ↦ ?_⟩
      rw [(ZFSet.pair_inj.mp he).2]
  have hrcnt := isCountableIn_of_subset hr (prod_mem hA omega_mem) hrf.1
    (isCountableIn_prod hA omega_mem hc isCountableIn_omega)
  have hrfn := isFunction_of_isFunc hrf
  have hrleg : D.Legal V B b r := by
    refine ⟨hr, ?_, hrcnt, hrfn, fun c _ e he ↦ ?_⟩
    · intro z hz
      obtain ⟨u, hu, k, hk, rfl⟩ := ZFSet.mem_prod.mp (hrf.1 hz)
      obtain ⟨c, hci, y, hy, rfl⟩ := ZFSet.mem_prod.mp (ZFSet.mem_sep.mp hu).1
      exact mem_entries.mpr ⟨⟨hIb hci, isOrdinal_aleph1In.subset_of_mem hβ hy⟩, hk⟩
    · apply eventually_nat.mpr
      filter_upwards [hhigh _ he] with i hi k _ hk
      have hu := (ZFSet.pair_mem_prod.mp (hrf.1 hk)).1
      obtain ⟨hci, hy⟩ := ZFSet.pair_mem_prod.mp (ZFSet.mem_sep.mp hu).1
      left
      rw [← apply_eq_of_mem hrfn hk, hs _ hu c hci _ hy rfl]
      exact hi hy
  have hf : IsFunction (p ∪ r) := by
    refine function_union hp.fn hrfn fun _ _ _ h₁ h₂ ↦ ?_
    exact ((ZFSet.mem_sep.mp (ZFSet.pair_mem_prod.mp (hrf.1 h₂)).1).2
      (mem_dom.mpr ⟨_, h₁⟩)).elim
  refine ⟨_, hp.union hrleg hf, left_union _ _, ?_, fun c hci y hy ↦ ?_⟩
  · intro z hz
    refine (ZFSet.mem_union.mp hz).imp_right fun hzr ↦ ?_
    obtain ⟨w, hw, k, hk, rfl⟩ := ZFSet.mem_prod.mp (hrf.1 hzr)
    exact ZFSet.pair_mem_prod.mpr ⟨(ZFSet.mem_sep.mp hw).1, hk⟩
  by_cases hz : ZFSet.pair c y ∈ dom p
  · obtain ⟨k, hk⟩ := mem_dom.mp hz
    exact ⟨k, (hp.mark hk).2.2, left_union _ _ hk⟩
  · have hu : ZFSet.pair c y ∈ A := ZFSet.mem_sep.mpr ⟨ZFSet.pair_mem_prod.mpr ⟨hci, hy⟩, hz⟩
    exact ⟨_, apply_mem_codomain hrf hu, right_union _ _ (pair_apply_mem_of_isFunc hrf hu)⟩

theorem Legal.cover (hp : D.Legal V B b p) (h : D.Valid V) (hI : I ∈ V)
    (hcnt : IsCountableIn V I) (hIb : I ⊆ b) (hβ : β ∈ aleph1In V) :
    ∃ q, D.Legal V B b q ∧ p ⊆ q ∧ ∀ c ∈ I, Filled q c β := by
  obtain ⟨q, hq, hs, -, hu⟩ := hp.cover_near h hI hcnt hIb hβ
  exact ⟨q, hq, hs, hu⟩

theorem Legal.fill (hp : D.Legal V B b p) (h : D.Valid V) (hcM : c ∈ V)
    (hc : c ∈ b) (hβ : β ∈ aleph1In V) :
    ∃ q, D.Legal V B b q ∧ p ⊆ q ∧ Filled q c β := by
  obtain ⟨q, hq, hs, hu⟩ := hp.cover h (singleton_mem hcM) (isCountableIn_singleton hcM)
    (fun _ hx ↦ ZFSet.mem_singleton.mp hx ▸ hc) hβ
  exact ⟨q, hq, hs, hu c (ZFSet.mem_singleton.mpr rfl)⟩

end Edges

end TopologyByExample.Forcing.VariableLadders
