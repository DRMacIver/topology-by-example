/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.VariableLadders.Finite

/-!
# Protecting the initial part of a ladder

Below any proper cut of a ladder only finitely many positions need
attention. Assign a value above the corresponding threshold at each
of these positions where the condition is still undefined.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing.VariableLadders

open TransitiveModel LadderPoset

namespace Edges

open Filter

variable {V : Set ZFSet.{u}} [TransitiveModel V] {D : Edges.{u}} {J e p β : ZFSet.{u}}

/-- On each active strip every newly assigned ladder value is high. -/
def Protected (D : Edges.{u}) (e J p q : ZFSet.{u}) : Prop :=
  ∀ c ∈ J, ∀ i ∈ ZFSet.omega, ∀ v ∈ ZFSet.omega,
    VariableLadders.mark c (D.tip e i) v ∈ q →
      VariableLadders.mark c (D.tip e i) v ∈ p ∨ D.cut e i ∈ v

theorem Valid.paint (h : D.Valid V) (he : e ∈ D.E) (hβ : β ∈ e)
    (hp : IsFunction p) (hJ : {z | z ∈ J}.Finite) :
    ∃ s, {z | z ∈ s}.Finite ∧ s ⊆ ZFSet.prod (ZFSet.prod J β) ZFSet.omega ∧
      IsFunction (p ∪ s) ∧ ∀ q, IsFunction q → p ∪ s ⊆ q →
        (∀ c ∈ J, ∀ y v, VariableLadders.mark c y v ∈ q → y ∈ β) → D.Protected e J p q := by
  have ha (n : ℕ) : ∃ v ∈ ZFSet.omega, D.cut e (zfNat n) ∈ v := by
    obtain ⟨m, hm⟩ := mem_omega_iff.mp (h.cut_nat he (zfNat_mem_omega n))
    exact ⟨_, zfNat_mem_omega (m + 1), hm ▸ zfNat_mem_iff.mpr m.lt_succ_self⟩
  choose g hg hg' using ha
  obtain ⟨N, hN⟩ := eventually_atTop.1 (h.cofinal he hβ)
  let f (z : ZFSet.{u} × ℕ) := VariableLadders.mark z.1 (D.tip e (zfNat z.2)) (g z.2)
  let s := ZFSet.sep (fun z ↦ ∃ c ∈ J, ∃ i : ℕ, D.tip e (zfNat i) ∈ β ∧
    ZFSet.pair c (D.tip e (zfNat i)) ∉ dom p ∧ z = f (c, i))
      (ZFSet.prod (ZFSet.prod J β) ZFSet.omega)
  have hs : {z | z ∈ s}.Finite := by
    refine ((hJ.prod ((Finset.range N).finite_toSet)).image f).subset fun z hz ↦ ?_
    obtain ⟨_, c, hc, i, hi, _, rfl⟩ := ZFSet.mem_sep.mp hz
    exact ⟨(c, i), ⟨hc,
      Finset.mem_range.mpr (lt_of_not_ge fun h ↦ ZFSet.mem_asymm (hN i h) hi)⟩, rfl⟩
  have mem {x v} (hv : ZFSet.pair x v ∈ s) :
      ∃ c, ∃ i : ℕ, x = ZFSet.pair c (D.tip e (zfNat i)) ∧ v = g i ∧ x ∉ dom p := by
    obtain ⟨_, c, _, i, _, hn, ht⟩ := ZFSet.mem_sep.mp hv
    obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp ht
    exact ⟨c, i, rfl, rfl, hn⟩
  have hf : IsFunction s := by
    refine ⟨fun z hz ↦ ?_, fun x v w hv hw ↦ ?_⟩
    · obtain ⟨x, _, v, _, ht⟩ := ZFSet.mem_prod.mp (ZFSet.mem_sep.mp hz).1
      exact ⟨_, _, ht⟩
    · obtain ⟨c, i, hx, rfl, -⟩ := mem hv
      obtain ⟨d, j, hy, rfl, -⟩ := mem hw
      have ht := (ZFSet.pair_inj.mp (hx.symm.trans hy)).2
      exact congrArg g (h.inj _ he i j _ (h.tip_pair he (zfNat_mem_omega i))
        (ht.symm ▸ h.tip_pair he (zfNat_mem_omega j)))
  refine ⟨s, hs, fun _ hz ↦ (ZFSet.mem_sep.mp hz).1, function_union hp hf ?_, ?_⟩
  · intro x v w hv hw
    obtain ⟨_, _, _, _, hn⟩ := mem hw
    exact (hn (mem_dom.mpr ⟨_, hv⟩)).elim
  intro q hq hsub hb c hc i hi v _ hv
  by_cases hx : ZFSet.pair c (D.tip e i) ∈ dom p
  · obtain ⟨w, hw⟩ := mem_dom.mp hx
    exact Or.inl ((hq.2 _ _ _ (hsub (left_union _ _ hw)) hv) ▸ hw)
  obtain ⟨n, rfl⟩ := mem_omega_iff.mp hi
  have hy := hb _ hc _ _ hv
  have hm : f (c, n) ∈ s := ZFSet.mem_sep.mpr
    ⟨ZFSet.pair_mem_prod.mpr ⟨ZFSet.pair_mem_prod.mpr ⟨hc, hy⟩, hg n⟩, c, hc, n, hy, hx, rfl⟩
  exact Or.inr ((hq.2 _ _ _ (hsub (right_union _ _ hm)) hv) ▸ hg' n)

end Edges

end TopologyByExample.Forcing.VariableLadders
