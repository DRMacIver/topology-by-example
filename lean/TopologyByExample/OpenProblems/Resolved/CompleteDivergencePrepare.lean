/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.OpenProblems.Resolved.CompleteDivergenceFinite

/-!
# Preparing the old condition

In the iteration following A. Dow's *Compact C-closed spaces need not be sequential*,
every condition in the generic can be strengthened there so that all cited labels
and bits are fixed by the earlier restrictions, with all those labels in the support.

This file was written by GPT-6.3 Astra (OpenAI's AI model) working under the direction of
Deklan Webster.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.OpenProblems.Resolved.Dow.Run

open TopologyByExample.Forcing TransitiveModel Iteration Slots Vote

variable (W : Run.{u}) {a i j β p q v : ZFSet.{u}}

open Classical in
private def need (a j v : ZFSet.{u}) : Set ZFSet.{u} :=
  if j = W.O then (parts (W.codes a) v).2.toSet
  else {i | ∃ c, (Sum.inr i, c) ∈ stem W.O W.D.A j (apply W.D.e v)}

private theorem need_spec (a : ZFSet.{u}) (hj : j ∈ insert W.O W.O) (hv : v ∈ W.O) :
    (W.need a j v).Finite ∧ ∀ i ∈ W.need a j v, i ∈ j ∧ i ∈ W.O := by
  rcases ZFSet.mem_insert_iff.mp hj with rfl | hj
  · have h := ((mem_finSubsetsIn_iff aleph1In_mem).mp
      ((W.codes_spec a).parts (W.decode a hv)).2)
    rw [need, ite_eq_left rfl]
    exact ⟨h.2, fun _ hi ↦ ⟨h.1 hi, h.1 hi⟩⟩
  · have hn : j ≠ W.O := fun he ↦ ZFSet.mem_irrefl _ (he ▸ hj)
    rw [need, ite_eq_right hn]
    let l := stem W.O W.D.A j (apply W.D.e v)
    refine ⟨((l.finite_toSet.image Prod.fst).preimage
      (show Function.Injective (Sum.inr : ZFSet.{u} → ℕ ⊕ ZFSet.{u}) from
        fun _ _ he ↦ Sum.inr.inj he).injOn).subset ?_, ?_⟩
    · rintro i ⟨c, hc⟩
      exact ⟨_, hc, rfl⟩
    · rintro i ⟨c, hc⟩
      have hi : i ∈ j := legal W.decoder hj hc
      exact ⟨hi, isOrdinal_aleph1In.isTransitive _ hj hi⟩

private def job (β v p : ZFSet.{u}) :=
  ∀ a ∈ W.κ, ∀ j ∈ insert W.O W.O, β = slot W.O a j →
    ∀ H : W.Alternative, p ∈ H.val →
      (W.change H).bound a = W.bound a ∧ ∀ i ∈ W.need a j v, W.Fixed p H a i

private theorem stable_job : Stable W.B W.job := by
  intro β hβ v p q hqp h a ha j hj he H hq
  have hle := W.le_full hβ hqp
  obtain ⟨hb, hh⟩ := h a ha j hj he H (H.property.upward hq hle.mem_right hle)
  exact ⟨hb, fun i hi ↦ (hh i hi).enlarge (W.supports hle)⟩

private theorem one_job (hp : p ∈ W.G) (hm : β ∈ dom p) :
    ∃ q ∈ W.G, W.Q.Le q p ∧ W.job β (apply p β) (restrict q β) := by
  have hβ := stage hp hm
  by_cases h : ∃ a ∈ W.κ, ∃ j ∈ insert W.O W.O, β = slot W.O a j
  · obtain ⟨a, ha, j, hj, rfl⟩ := h
    have ho := (ZFSet.isOrdinal_succ isOrdinal_aleph1In).mem hj
    have hs := W.B.subset_of_mem (W.B.index_lt hβ) (Slots.after ha ho)
    obtain ⟨t, ht, -, htp, hb⟩ := (W.fix_bound ha).below W.full hp trivial
    obtain ⟨hf, hh⟩ := W.need_spec a hj (W.code_mem hp hm)
    obtain ⟨q, hq, hqt, hfix⟩ := fix_levels ht ha hf (fun _ hi ↦ (hh _ hi).2)
    refine ⟨q, hq, hqt.trans htp, ?_⟩
    intro b hb' l hl he H hr
    obtain ⟨rfl, rfl⟩ := Slots.unique ha hb' hj hl he
    obtain ⟨K, hk, he'⟩ := lift hq hβ hr
    refine ⟨(same_bound (H := H) (K := K) ha hβ hs he').trans
      (hb K (K.property.upward hk (W.generic.subset ht) hqt)), ?_⟩
    intro i hi
    exact restrict_fixed ha hβ hs hq (fun F hx ↦ hfix F hx i hi)
      (W.prior ha ho (hh i hi).2 (hh i hi).1) hr
  · exact ⟨_, hp, W.Q.le_refl _ (W.generic.subset hp), fun a ha j hj he ↦
      (h ⟨a, ha, j, hj, he⟩).elim⟩

/-- Prepare the original condition without leaving the actual filter. -/
theorem prepare (hp : p ∈ W.G) : ∃ q ∈ W.G, W.Q.Le q p ∧ W.Prepared q := by
  obtain ⟨q, hq, hle, -, hd⟩ := describe W.generic (E := Set.univ) W.stable_job (by
    intro t ht _ β hm
    obtain ⟨u, hu, hle, hh⟩ := W.one_job ht hm
    exact ⟨u, hu, hle, fun _ _ ↦ trivial, hh⟩) hp (fun _ _ ↦ trivial)
  have hs (β) : dom (restrict q β) ⊆ dom q := by
    rw [dom_restrict]
    exact fun _ hx ↦ (ZFSet.mem_inter.mp hx).1
  refine ⟨q, hq, hle, ?_, ?_⟩
  · intro a ha j hj hm H hr i c hc
    have hh := (hd _ hm a ha j (ZFSet.mem_insert_of_mem _ hj) rfl H hr).2
    have hn : j ≠ W.O := fun he ↦ ZFSet.mem_irrefl _ (he ▸ hj)
    rw [need, ite_eq_right hn] at hh
    exact (hh i ⟨c, hc⟩).enlarge (hs _)
  · intro a ha hm H hr
    obtain ⟨hb, hh⟩ := hd _ hm a ha _ (ZFSet.mem_insert _ _) rfl H hr
    rw [need, ite_eq_left rfl] at hh
    exact ⟨hb, fun i hi ↦ (hh i hi).enlarge (hs _)⟩

end TopologyByExample.OpenProblems.Resolved.Dow.Run
