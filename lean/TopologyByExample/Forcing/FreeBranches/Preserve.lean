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
# Preservation of thin relations by countably closed forcing

If a condition forces an uncountable bounded set, choose a descending
sequence of conditions deciding arbitrarily high members of that set.
All these positive decisions together give an uncountable set in the
ground model. Every finite subset has a common strict upper bound for
the relation, since one condition decides all its elements positively.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public section

universe u

namespace TopologyByExample.Forcing.FreeBranches

open TransitiveModel

variable {M : CTM.{u}} {P : ForcingPoset M.carrier}

/-- Choose a descending sequence deciding arbitrarily high members. -/
private theorem sequence (hc : IsCountablyClosedIn M.carrier P)
    {E p : ZFSet.{u}} (hE : E ∈ M.carrier) (hp : p ∈ P.P)
    (hu : ∀ q ∈ P.P, P.Le q p → ∀ α ∈ aleph1In M.carrier,
      ∃ r ∈ P.P, P.Le r q ∧ ∃ a ∈ aleph1In M.carrier, α ∈ a ∧ ZFSet.pair r a ∈ E) :
    ∃ f ∈ funsIn M.carrier (aleph1In M.carrier) P.P,
      ∀ α ∈ aleph1In M.carrier, P.Le (apply f α) p ∧
        (∀ β ∈ α, P.Le (apply f α) (apply f β)) ∧
        ∃ a ∈ aleph1In M.carrier, α ∈ a ∧ ZFSet.pair (apply f α) a ∈ E := by
  have hw := aleph1In_mem (M := M.carrier)
  have ho := isOrdinal_aleph1In (M := M.carrier)
  have hP := P.P_mem
  have hl := P.le_mem
  have hpm := trans hP hp
  let Step (α f q : ZFSet.{u}) := ZFSet.pair q p ∈ P.le ∧
    (∀ β ∈ α, ∀ r ∈ P.P, ZFSet.pair β r ∈ f → ZFSet.pair q r ∈ P.le) ∧
    ∃ a ∈ aleph1In M.carrier, α ∈ a ∧ ZFSet.pair q a ∈ E
  have desc {δ f : ZFSet.{u}} (hd : δ.IsOrdinal) (hf : ZFSet.IsFunc δ P.P f)
      (hs : ∀ α ∈ δ, Step α (restrict f α) (apply f α)) (α) (ha : α ∈ δ) (β)
      (hb : β ∈ α) : P.Le (apply f α) (apply f β) := by
    have hbd := hd.isTransitive.mem_trans hb ha
    exact (hs _ ha).2.1 β hb _ (apply_mem_codomain hf hbd)
      (pair_mem_restrict.mpr ⟨pair_apply_mem_of_isFunc hf hbd, hb⟩)
  obtain ⟨f, hf, hs⟩ := exists_ord_seq_of_step hw ho hP hp (Step := Step) (by zfdef)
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

/-- A countably closed forcing preserves thinness of a ground model relation. -/
theorem thin_preserved (hc : IsCountablyClosedIn M.carrier P) {G : Set ZFSet.{u}}
    (hg : IsGeneric P G) {S : ZFSet.{u}} (hs : FreePoset.Thin M.carrier S) :
    FreePoset.Thin (M.extend P hg).carrier S := by
  have hsub : M.carrier ⊆ (M.extend P hg).carrier := subset_genericExtension P hg.one_mem
  have hw := aleph1In_mem (M := M.carrier)
  have he := countablyClosed_aleph1In_eq M P hc hg
  refine ⟨hsub hs.mem, he.symm ▸ hs.sub, ?_, fun c hm hf ↦ ?above⟩
  case above =>
    rw [he] at hf ⊢
    obtain ⟨hsu, hfi⟩ := (finitePartIn_iff hm).mp hf
    have hcm := mem_of_mem_finSubsetsIn hw (mem_finSubsetsIn_of_finite hw hfi hsu)
    exact hs.above c hcm ((finitePartIn_iff hcm).mpr ⟨hsu, hfi⟩)
  intro A hA hAw hb
  by_contra hnc
  have hu := unbounded_of_uncountable_aleph1 hA hAw hnc
  rw [he] at hu hAw hb
  have hS := hs.mem
  have hP := P.P_mem
  have hl := P.le_mem
  have hF := finSubsetsIn_mem hw
  obtain ⟨E, hE, hlE, hEA⟩ := exists_decisions M P hg hA hw
  -- No stronger condition decides a finite set with no strict upper bound.
  obtain ⟨p₁, hp₁, -, h₁⟩ := hg.exists_decides hg.one_mem (Q := fun q ↦
      ∃ c ∈ finSubsetsIn M.carrier (aleph1In M.carrier), (∀ a ∈ c, ZFSet.pair q a ∈ E) ∧
        ¬ ∃ b ∈ aleph1In M.carrier, ∀ a ∈ c, a ∈ b ∧ ZFSet.pair a b ∈ S) (by zfdef)
  replace h₁ := h₁.resolve_left fun ⟨c, hf, hd, hn⟩ ↦ by
    obtain ⟨hm, hcw, hcf⟩ := (mem_finSubsetsIn hw).mp hf
    exact hn (hb c (hsub hm) ((finitePartIn_iff (hsub hm)).mpr
      ⟨fun a ha ↦ (hEA a (hcw ha)).mpr ⟨_, hp₁, hd a ha⟩, hcf.finite⟩))
  -- No stronger condition bounds the possible positive decisions.
  obtain ⟨p₀, hp₀, hp₀₁, h₀⟩ := hg.exists_decides hp₁ (Q := fun q ↦
      ∃ α ∈ aleph1In M.carrier, ¬ ∃ r ∈ P.P, ZFSet.pair r q ∈ P.le ∧
        ∃ a ∈ aleph1In M.carrier, α ∈ a ∧ ZFSet.pair r a ∈ E) (by zfdef)
  replace h₀ := h₀.resolve_left fun ⟨α, ha, hn⟩ ↦ by
    obtain ⟨a, h, hα⟩ := hu α ha
    obtain ⟨p, hp, hpa⟩ := (hEA a (hAw h)).mp h
    obtain ⟨r, hr, h₁, h₂⟩ := hg.directed hp₀ hp
    exact hn ⟨r, hg.subset hr, h₁, a, hAw h, hα, hlE _ _ _ h₂ hpa⟩
  obtain ⟨f, hf, hseq⟩ := sequence hc hE (hg.subset hp₀) (fun q hq hqp α ha ↦
    Classical.byContradiction fun hn ↦ h₀ q hq hqp ⟨α, ha, hn⟩)
  obtain ⟨hm, hff⟩ := (mem_funsIn hw hP).mp hf
  let R (a α : ZFSet.{u}) := ∃ p ∈ P.P, ZFSet.pair α p ∈ f ∧ ZFSet.pair p a ∈ E
  let D := ZFSet.sep (fun a ↦ ∃ α ∈ aleph1In M.carrier, R a α) (aleph1In M.carrier)
  have hD : D ∈ M.carrier := sep_mem_of_definable (by zfdef) hw
  have hDc := hs.bounded D hD ZFSet.sep_subset fun c hcm hcf ↦ by
    obtain ⟨hcd, hfin⟩ := (finitePartIn_iff hcm).mp hcf
    obtain ⟨δ, hd, hδ⟩ := exists_countable_bound hcm (isCountableIn_of_finite hcm hfin)
      (R := R) (by zfdef) fun _ h ↦ (ZFSet.mem_sep.mp (hcd h)).2
    have hcw : c ⊆ aleph1In M.carrier := fun _ ha ↦ (ZFSet.mem_sep.mp (hcd ha)).1
    by_contra hn
    refine h₁ _ (apply_mem_codomain hff hd) ((hseq δ hd).1.trans hp₀₁)
      ⟨c, mem_finSubsetsIn_of_finite hw hfin hcw, fun a ha ↦ ?_, hn⟩
    obtain ⟨α, hα, p, -, hfp, hpa⟩ := hδ a ha
    rw [← apply_eq_of_mem (isFunction_of_isFunc hff) hfp] at hpa
    exact hlE _ _ _ ((hseq δ hd).2.1 α hα) hpa
  obtain ⟨δ, hd, hδ⟩ := exists_bound_of_isCountableIn_aleph1 hD ZFSet.sep_subset hDc
  obtain ⟨a, ha, hda, hpa⟩ := (hseq δ hd).2.2
  exact ZFSet.mem_asymm hda (hδ a (ZFSet.mem_sep.mpr
    ⟨ha, δ, hd, _, apply_mem_codomain hff hd, pair_apply_mem_of_isFunc hff hd, hpa⟩))

end TopologyByExample.Forcing.FreeBranches
