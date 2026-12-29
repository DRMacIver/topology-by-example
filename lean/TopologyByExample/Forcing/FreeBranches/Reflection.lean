/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.HereditaryRows.FreePoset
public import TopologyByExample.Forcing.Preservation.Closed
import TopologyByExample.Forcing.Cardinals.FiniteSubsetOperations
import TopologyByExample.Forcing.Model.FunctionValues
import TopologyByExample.Forcing.PartitionForcing.Definability

/-!
# Reflecting finite requirements across countably closed forcing

A family has to meet one request per countable ordinal. The
individual witnesses are old, and there is a test for each finite
set of points contributed by them. A descending sequence of
conditions produces such a family in the ground model.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public noncomputable section

universe u

namespace TopologyByExample.Forcing.FreeBranches

open TransitiveModel

variable {M : CTM.{u}} {P : ForcingPoset M.carrier}

local notation "W" => aleph1In M.carrier

/-- A descending sequence deciding a witness for each countable ordinal. -/
private theorem sequence (hc : IsCountablyClosedIn M.carrier P)
    {D E p : ZFSet.{u}} (hD : D ∈ M.carrier) (hE : E ∈ M.carrier)
    {R : ZFSet.{u} → ZFSet.{u} → Prop} (hR : Definable2 M.carrier R) (hp : p ∈ P.P)
    (hu : ∀ q ∈ P.P, P.Le q p → ∀ α ∈ aleph1In M.carrier,
      ∃ r ∈ P.P, P.Le r q ∧ ∃ a ∈ D, R α a ∧ ZFSet.pair r a ∈ E) :
    ∃ f ∈ funsIn M.carrier (aleph1In M.carrier) P.P,
      ∀ α ∈ aleph1In M.carrier, P.Le (apply f α) p ∧
        (∀ β ∈ α, P.Le (apply f α) (apply f β)) ∧
        ∃ a ∈ D, R α a ∧ ZFSet.pair (apply f α) a ∈ E := by
  have hw := aleph1In_mem (M := M.carrier)
  have ho := isOrdinal_aleph1In (M := M.carrier)
  have hP := P.P_mem
  have hl := P.le_mem
  have hpm := trans hP hp
  let Step (α f q : ZFSet.{u}) := ZFSet.pair q p ∈ P.le ∧
    (∀ β ∈ α, ∀ r ∈ P.P, ZFSet.pair β r ∈ f → ZFSet.pair q r ∈ P.le) ∧
    ∃ a ∈ D, R α a ∧ ZFSet.pair q a ∈ E
  have desc {δ f : ZFSet.{u}} (hd : δ.IsOrdinal) (hf : ZFSet.IsFunc δ P.P f)
      (hs : ∀ α ∈ δ, Step α (restrict f α) (apply f α)) (α) (ha : α ∈ δ) (β)
      (hb : β ∈ α) : P.Le (apply f α) (apply f β) := by
    have hbd := hd.isTransitive.mem_trans hb ha
    exact (hs _ ha).2.1 β hb _ (apply_mem_codomain hf hbd)
      (pair_mem_restrict.mpr ⟨pair_apply_mem_of_isFunc hf hbd, hb⟩)
  obtain ⟨f, hf, hs⟩ := exists_ord_seq_of_step hw ho hP hp (Step := Step) (by zfdef [hR])
    fun α ha f hm hf hs ↦ by
      obtain ⟨q, hq, hqp, hqf⟩ : ∃ q ∈ P.P, P.Le q p ∧ ∀ β ∈ α, P.Le q (apply f β) := by
        rcases ZFSet.eq_empty_or_nonempty α with h | ⟨β, hb⟩
        · exact ⟨p, hp, .refl hp, fun i hi ↦ (ZFSet.notMem_empty i (h ▸ hi)).elim⟩
        obtain ⟨q, hq, hqf⟩ := ((isCountablyClosedIn_iff_isSigmaClosed _).mp hc).closedBelow
          _ ha _ hm hf (desc (ho.mem ha) hf hs)
        exact ⟨q, hq, (hqf _ hb).trans (hs _ hb).1, hqf⟩
      obtain ⟨r, hr, hrq, he⟩ := hu q hq hqp α ha
      refine ⟨r, hr, hrq.trans hqp, fun β hb t _ ht ↦ ?_, he⟩
      rw [← apply_eq_of_mem (isFunction_of_isFunc hf) ht]
      exact hrq.trans (hqf β hb)
  exact ⟨f, hf, fun α ha ↦ ⟨(hs α ha).1,
    desc ho ((mem_funsIn hw hP).mp hf).2 hs α ha, (hs α ha).2.2⟩⟩

/-- Reflect a family from a countably closed extension. At request α we
choose an object d satisfying R α d. It contributes all points z with T d z.
Every finite set of contributed points has to satisfy the given test. -/
theorem reflect_family (hc : IsCountablyClosedIn M.carrier P) {G : Set ZFSet.{u}}
    (hg : IsGeneric P G) {D Z A : ZFSet.{u}} (hD : D ∈ M.carrier) (hZ : Z ∈ M.carrier)
    {R T : ZFSet.{u} → ZFSet.{u} → Prop} {L : ZFSet.{u} → Prop}
    (hR : Definable2 M.carrier R) (hT : Definable2 M.carrier T) (hL : Definable1 M.carrier L)
    (hA : A ∈ (M.extend _ hg).carrier) (hu : ∀ α ∈ W, ∃ d ∈ D, R α d ∧ d ∈ A)
    (hl : ∀ c ∈ finSubsetsIn M.carrier Z, (∀ z ∈ c, ∃ d ∈ D, d ∈ A ∧ T d z) → L c) :
    ∃ Y ∈ M.carrier, Y ⊆ Z ∧ (∀ α ∈ W, ∃ d ∈ D, R α d ∧ ∀ z ∈ Z, T d z → z ∈ Y) ∧
      ∀ c ∈ finSubsetsIn M.carrier Z, c ⊆ Y → L c := by
  have hw := aleph1In_mem (M := M.carrier)
  have hP := P.P_mem
  have hle := P.le_mem
  have hF := finSubsetsIn_mem hZ
  obtain ⟨E, hE, hlE, hEA⟩ := exists_decisions M P hg hA hD
  let B (q z : ZFSet.{u}) := ∃ d ∈ D, ZFSet.pair q d ∈ E ∧ T d z
  have hB : Definable2 M.carrier B := by unfold B; zfdef [hT]
  obtain ⟨p₁, hp₁, -, h₁⟩ := hg.exists_decides hg.one_mem (Q := fun q ↦
    ∃ c ∈ finSubsetsIn M.carrier Z, (∀ z ∈ c, B q z) ∧ ¬ L c) (by zfdef [hB, hL])
  replace h₁ := h₁.resolve_left fun ⟨c, hf, hd, hn⟩ ↦ hn (hl c hf fun z hz ↦ by
    obtain ⟨d, h, he, ht⟩ := hd z hz
    exact ⟨d, h, (hEA d h).mpr ⟨_, hp₁, he⟩, ht⟩)
  obtain ⟨p₀, hp₀, hp₀₁, h₀⟩ := hg.exists_decides hp₁ (Q := fun q ↦
    ∃ α ∈ W, ¬ ∃ r ∈ P.P, ZFSet.pair r q ∈ P.le ∧
      ∃ d ∈ D, R α d ∧ ZFSet.pair r d ∈ E) (by zfdef [hR])
  replace h₀ := h₀.resolve_left fun ⟨α, ha, hn⟩ ↦ by
    obtain ⟨d, h, hd, hda⟩ := hu α ha
    obtain ⟨p, hp, hpa⟩ := (hEA d h).mp hda
    obtain ⟨r, hr, h₁, h₂⟩ := hg.directed hp₀ hp
    exact hn ⟨r, hg.subset hr, h₁, d, h, hd, hlE _ _ _ h₂ hpa⟩
  obtain ⟨f, hf, hseq⟩ := sequence hc hD hE hR (hg.subset hp₀) (fun q hq hqp α ha ↦
    Classical.byContradiction fun hn ↦ h₀ q hq hqp ⟨α, ha, hn⟩)
  obtain ⟨hm, hff⟩ := (mem_funsIn hw hP).mp hf
  let U (z α : ZFSet.{u}) := ∃ q ∈ P.P, ZFSet.pair α q ∈ f ∧ B q z
  let Y := ZFSet.sep (fun z ↦ ∃ α ∈ W, U z α) Z
  have hY : Y ∈ M.carrier := sep_mem_of_definable (by zfdef [hB]) hZ
  refine ⟨_, hY, ZFSet.sep_subset, fun α ha ↦ ?_, fun c hfc hs ↦ ?_⟩
  · obtain ⟨d, hd, hr, he⟩ := (hseq α ha).2.2
    exact ⟨_, hd, hr, fun z hz ht ↦ ZFSet.mem_sep.mpr ⟨hz, α, ha, _, apply_mem_codomain hff ha,
      pair_apply_mem_of_isFunc hff ha, d, hd, he, ht⟩⟩
  obtain ⟨hcm, -, hfin⟩ := (mem_finSubsetsIn hZ).mp hfc
  obtain ⟨δ, hδ, hb⟩ := exists_countable_bound hcm (isCountableIn_of_finite hcm hfin.finite)
    (R := U) (by zfdef [hB]) fun _ h ↦ (ZFSet.mem_sep.mp (hs h)).2
  by_contra hn
  refine h₁ _ (apply_mem_codomain hff hδ) ((hseq δ hδ).1.trans hp₀₁)
    ⟨c, hfc, fun z hz ↦ ?_, hn⟩
  obtain ⟨α, hα, q, -, hq, d, hd, he, ht⟩ := hb z hz
  rw [← apply_eq_of_mem (isFunction_of_isFunc hff) hq] at he
  exact ⟨d, hd, hlE _ _ _ ((hseq δ hδ).2.1 α hα) he, ht⟩

end TopologyByExample.Forcing.FreeBranches
