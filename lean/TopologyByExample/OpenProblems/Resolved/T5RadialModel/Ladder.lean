/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.Forcing.Cardinals.CountableFunctions
public import TopologyByExample.OpenProblems.Resolved.T5RadialModel.FamilyBound
import TopologyByExample.Forcing.Cardinals.CountablePowers
import TopologyByExample.Forcing.CohenSymmetry.Sequence
import TopologyByExample.Forcing.OpenColouring.Statement

/-!
# Generating a ladder in the orthogonal ideal

Under CH the countable subsets of the first uncountable ordinal admit
distinct ordinal codes. At each stage include, modulo finite sets, the
traces of all earlier terms and of every orthogonal set coded so far.
This implements the ladder construction for the positive forcing of
Eisworth, Nyikos and Shelah, *Gently killing S-spaces*.

This file was written by GPT-6.3 Astra (OpenAI's AI model) working under the direction of
Deklan Webster.
-/

@[expose] public section

universe u

namespace TopologyByExample.Forcing.Columns

open TransitiveModel StageReflection CohenSymmetry

variable {V : Set ZFSet.{u}} [TransitiveModel V] {κ T : ZFSet.{u}}

/-- A ladder of subsets of the index, increasing modulo finite sets. -/
def Increasing (κ R : ZFSet.{u}) : Prop :=
  (∀ α ∈ κ, ∀ x ∈ κ, ZFSet.pair α x ∈ R → x ∈ α) ∧
    ∀ α ∈ κ, ∀ β ∈ κ, α ∈ β →
      Set.Finite {x | x ∈ κ ∧ ZFSet.pair α x ∈ R ∧ ZFSet.pair β x ∉ R}

/-- No unbounded set in the model is almost disjoint from the entire ladder. -/
def Hits (V : Set ZFSet.{u}) (κ R : ZFSet.{u}) : Prop :=
  ∀ B ∈ V, Large κ B → ∃ α ∈ κ, Set.Infinite {x | x ∈ B ∧ ZFSet.pair α x ∈ R}

/-- Each ladder term meets each column only finitely. -/
def Orthogonal (κ R T : ZFSet.{u}) : Prop :=
  ∀ α ∈ κ, ∀ i ∈ κ, Set.Finite {x | x ∈ κ ∧ ZFSet.pair α x ∈ R ∧ ZFSet.pair i x ∈ T}

private theorem recursive_family (hc : CHIn V) (ht : T ∈ V)
    (hd : Diagonal V (aleph1In V) T) :
    ∃ f ∈ V, (∀ α ∈ aleph1In V, ∃ U ∈ V, ZFSet.pair α U ∈ f) ∧
      IsFunction f ∧ (∀ α ∈ aleph1In V, apply f α ⊆ α ∧ Avoid (aleph1In V) T (apply f α)) ∧
      (∀ α ∈ aleph1In V, ∀ β ∈ aleph1In V, α ∈ β → Covers β (apply f α) (apply f β)) ∧
      ∀ U ∈ cntSubsetsIn V (aleph1In V), Avoid (aleph1In V) T U →
        ∃ β ∈ aleph1In V, Set.Finite {x | x ∈ U ∧ x ∉ apply f β} := by
  have h1 : aleph1In V ∈ V := aleph1In_mem
  let H := ZFSet.sep (Avoid (aleph1In V) T) (cntSubsetsIn V (aleph1In V))
  have hh : H ∈ V := sep_mem_of_definable (definable_avoid h1 ht) (cntSubsetsIn_mem h1)
  have hm (U) : U ∈ H ↔ U ∈ V ∧ U ⊆ aleph1In V ∧ IsCountableIn V U ∧ Avoid (aleph1In V) T U := by
    simp only [H, ZFSet.mem_sep, mem_cntSubsetsIn h1, and_assoc]
  have h0 : ∅ ∈ H := (hm _).mpr ⟨empty_mem V, ZFSet.empty_subset _, isCountableIn_empty,
    fun _ _ ↦ Set.finite_empty.subset fun x hx ↦ (ZFSet.notMem_empty x hx.1).elim⟩
  obtain ⟨e, he, hi⟩ := oca_ch_cntSubsets_aleph1_inj hc
  obtain ⟨f, hf, hff, hs⟩ := exists_recursion_of_definable h1 isOrdinal_aleph1In hh h0
    (definable_requirement hh he)
  have step {γ} (hg : γ ∈ aleph1In V) : Requirement H e γ (restrict f γ) (apply f γ) :=
    hs γ hg (exists_term hd hh hm he hi hg (restrict_mem hf (trans h1 hg))
      (CohenSymmetry.restrict_func hff (isOrdinal_aleph1In.isTransitive _ hg)))
  refine ⟨f, hf, fun α ha ↦ ⟨_, trans hh (apply_mem_codomain hff ha), edge hff ha⟩,
    isFunction_of_isFunc hff, fun α ha ↦ ⟨fun _ hx ↦ (step ha).1 _ hx,
      ((hm _).mp (apply_mem_codomain hff ha)).2.2.2⟩, fun α ha β hb hab ↦ ?_,
      fun U hu hav ↦ ?_⟩
  · exact (step hb).2 _ (apply_mem_codomain hff ha)
      (.inl ⟨α, hab, pair_mem_restrict.mpr ⟨edge hff ha, hab⟩⟩)
  obtain ⟨huv, hus, huc⟩ := (mem_cntSubsetsIn h1).mp hu
  obtain ⟨γ, hg, hbg⟩ := exists_bound_of_isCountableIn_aleph1 huv hus huc
  have hcode := apply_mem_codomain hi.1 hu
  have hb := union_mem_aleph1In hg (isLimitOrdinal_aleph1In.2.2 _ hcode)
  have hcov := (step hb).2 U (ZFSet.mem_sep.mpr ⟨hu, hav⟩)
    (.inr ⟨_, ZFSet.mem_union.mpr (.inr (ZFSet.mem_insert _ _)), edge hi.1 hu⟩)
  exact ⟨_, hb, hcov.subset fun x hx ↦
    ⟨hx.1, ZFSet.mem_union.mpr (.inl (hbg x hx.1)), hx.2⟩⟩

/-- A tall column ideal admitting diagonal bounds has a generating ladder whose
terms remain orthogonal to the columns. -/
theorem exists_ladder (hc : CHIn V) (ht : T ∈ V)
    (hd : Diagonal V (aleph1In V) T) (htall : Tall V (aleph1In V) T) :
    ∃ R ∈ V, R ⊆ ZFSet.prod (aleph1In V) (aleph1In V) ∧ Increasing (aleph1In V) R ∧
      Hits V (aleph1In V) R ∧ Orthogonal (aleph1In V) R T := by
  have h1 : aleph1In V ∈ V := aleph1In_mem
  obtain ⟨f, hf, hex, hfun, hs, hinc, hcof⟩ := recursive_family hc ht hd
  have hrf := ran_mem hf
  let R := ZFSet.pairSep (fun α x ↦ ∃ U ∈ ran f, ZFSet.pair α U ∈ f ∧ x ∈ U)
    (aleph1In V) (aleph1In V)
  have hr : R ∈ V := pairSep_mem (by zfdef) h1 h1
  have he {α x} (ha : α ∈ aleph1In V) : ZFSet.pair α x ∈ R ↔ x ∈ apply f α := by
    constructor
    · intro h
      obtain ⟨a, _, y, _, eq, U, _, hu, hy⟩ := ZFSet.mem_pairSep.mp h
      obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp eq
      rwa [apply_eq_of_mem hfun hu]
    intro hx
    obtain ⟨U, -, hu⟩ := hex α ha
    exact ZFSet.mem_pairSep.mpr ⟨α, ha, x, isOrdinal_aleph1In.isTransitive _ ha ((hs α ha).1 hx),
      rfl, U, mem_ran.mpr ⟨α, hu⟩, hu, apply_eq_of_mem hfun hu ▸ hx⟩
  refine ⟨R, hr, fun z hz ↦ ?_, ⟨fun α ha _ _ hx ↦ (hs α ha).1 ((he ha).mp hx),
    fun α ha β hb hab ↦ ?_⟩, fun B hB hlarge ↦ ?_, fun α ha i hi ↦ ?_⟩
  · obtain ⟨a, ha, x, hx, rfl, -⟩ := ZFSet.mem_pairSep.mp hz
    exact ZFSet.pair_mem_prod.mpr ⟨ha, hx⟩
  · refine (hinc α ha β hb hab).subset fun x hx ↦ ?_
    have hx' := (he ha).mp hx.2.1
    exact ⟨hx', (isOrdinal_aleph1In.mem hb).isTransitive _ hab ((hs α ha).1 hx'),
      fun h ↦ hx.2.2 ((he hb).mpr h)⟩
  · obtain ⟨U, hu, hub, huc, hinf, hav⟩ := htall B hB hlarge
    have hu' := (mem_cntSubsetsIn h1).mpr ⟨hu, fun _ h ↦ hlarge.1 (hub h), huc⟩
    obtain ⟨β, hb, hfin⟩ := hcof U hu' hav
    refine ⟨β, hb, fun h ↦ hinf ((hfin.union h).subset fun x hx ↦ ?_)⟩
    by_cases hmem : x ∈ apply f β
    · exact .inr ⟨hub hx, (he hb).mpr hmem⟩
    exact .inl ⟨hx, hmem⟩
  exact ((hs α ha).2 i hi).subset fun _ hx ↦ ⟨(he ha).mp hx.2.1, hx.2.2⟩

end TopologyByExample.Forcing.Columns
