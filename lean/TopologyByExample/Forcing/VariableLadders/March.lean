/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.VariableLadders.States
import TopologyByExample.Forcing.TreePoset.Fusion

/-!
# A run through a limit stage

Visit each task infinitely often. This allows every strip introduced
during the run to be filled to arbitrarily large heights below the
height of the outer model.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing.VariableLadders

open TransitiveModel LadderPoset

open PPointLimit

namespace Run

variable {M : CTM.{u}} {D : Edges.{u}} {B a b q r K H θ η : ZFSet.{u}}
variable (h : Run M D B)

/-- A run of the limit construction. -/
structure March (K H b a q r U : ZFSet.{u}) (g f l : ℕ → ZFSet.{u}) : Prop where
  mem : U ∈ M.carrier
  ran : ∀ p, p ∈ U ↔ ∃ n, p = f n
  states : ∀ n, h.State K H b (g n) (f n) (l n)
  start : g 0 = a ∧ f 0 = q ∧ l 0 = r
  steps : ∀ n, f n ⊆ f (n+1) ∧ l n ⊆ l (n+1)
  meets : ∀ T ∈ h.tests, T ∈ K → ∀ n ∈ ZFSet.omega, ∀ x ∈ b, x ∈ K →
    ∀ β ∈ Model.height M.carrier H, ∀ N, ∃ i > N,
      h.Progress K b T n x β (g i) (f i) (l i) (g (i+1)) (f (i+1)) (l (i+1))

variable {h}

theorem Prepared.march (hc : h.Prepared θ K) (ho : h.Outer K η H)
    (hb : b ∈ stages M.carrier) (hbK : b ∈ K) (hl : IsLimitOrdinal b)
    (ih : ∀ c ∈ b, c ∈ K → h.Lifts K c) (hs : h.State K H b a q r) :
    ∃ U g f l, h.March K H b a q r U g f l := by
  have hK := hc.model
  have hH := ho.model
  have hb' := hK.trans hbK
  have hd := trans aleph1In_mem hH.height_mem
  have hI := inter_mem hb' hK.elem.1
  have hIc := isCountableIn_of_subset hI hK.elem.1 (fun _ hx ↦ (ZFSet.mem_inter.mp hx).2)
    hK.elem.2.1
  have hY := prod_mem hI hd
  have hYc := isCountableIn_prod hI hd hIc (isCountableIn_of_mem_aleph1In hH.height_mem)
  have hx := ZFSet.mem_inter.mpr ⟨hs.earlier, hs.index⟩
  have h0 := (ZFSet.mem_inter.mp (height_positive hK hbK)).1
  have hz := h.task h.empty_test h0 ZFSet.omega_zero
    (ZFSet.pair_mem_prod.mpr ⟨hx, height_positive hH hs.outer⟩)
  obtain ⟨F, hF, _, w, v, hU, ha, hw, hd, ht⟩ :=
    TreePoset.exists_run (h.states_mem hK hH hb') (hs.mem hb)
      (h.tasks_mem hK hY) (h.tasks_count hK hY hYc) hz
      (h.moves_def hK hH hb') fun z hz y hy ↦ by
        obtain ⟨T, ht, hk, n, hn, _, hy', rfl⟩ := h.task_cases hz
        obtain ⟨x, hxi, β, hβ, rfl⟩ := ZFSet.mem_prod.mp hy'
        obtain ⟨hx, hxK⟩ := ZFSet.mem_inter.mp hxi
        obtain ⟨i, s, t, rfl, hs⟩ := h.state_cases hb hy
        obtain ⟨c, p, u, hu, he⟩ := hc.progress ho hb hbK hl ih hs ht hk hn hx hxK hβ
        exact ⟨_, hu.mem hb, T, ht, n, hn, x, hx, β, hβ, rfl, i, hs.earlier, s, hs.outer,
          t, hs.inner, c, hu.earlier, p, hu.outer, u, hu.inner, rfl, rfl, he⟩
  choose g f l he st using fun n ↦ h.state_cases hb (ha n)
  refine ⟨_, g, f, l, ran_mem (dom_mem (ran_mem hF)), fun p ↦ ?_, st,
    tri_inj.mp ((he 0).symm.trans hw), fun i ↦ ?_, ?_⟩
  · constructor
    · intro h
      obtain ⟨x, hx⟩ := mem_ran.mp h
      obtain ⟨y, hy⟩ := mem_dom.mp hx
      obtain ⟨n, hn⟩ := (hU _).mp hy
      exact ⟨n, (tri_inj.mp (hn.trans (he n))).2.1⟩
    · rintro ⟨n, rfl⟩
      exact mem_ran.mpr ⟨g n, mem_dom.mpr ⟨l n, (hU _).mpr ⟨n, (he n).symm⟩⟩⟩
  · obtain ⟨_, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, hx, hy, hpr⟩ := hd i
    obtain ⟨rfl, rfl, rfl⟩ := tri_inj.mp (hx.symm.trans (he i))
    obtain ⟨rfl, rfl, rfl⟩ := tri_inj.mp (hy.symm.trans (he (i+1)))
    exact ⟨hpr.2.2.1, hpr.2.2.2.1⟩
  intro T hT hk n hn x hx hxK β hβ N
  obtain ⟨i, hi, hv⟩ := ht _ (h.task hT hk hn
    (ZFSet.pair_mem_prod.mpr ⟨ZFSet.mem_inter.mpr ⟨hx, hxK⟩, hβ⟩)) N
  obtain ⟨_, _, _, _, _, _, _, _, hz, _, _, _, _, _, _, _, _, _, _, _, _, hy, hu, hpr⟩ := hd i
  obtain ⟨rfl, rfl, hz'⟩ := tri_inj.mp (hz.symm.trans hv)
  obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hz'
  obtain ⟨rfl, rfl, rfl⟩ := tri_inj.mp (hy.symm.trans (he i))
  obtain ⟨rfl, rfl, rfl⟩ := tri_inj.mp (hu.symm.trans (he (i+1)))
  exact ⟨i, hi, hpr⟩

end Run

end TopologyByExample.Forcing.VariableLadders
