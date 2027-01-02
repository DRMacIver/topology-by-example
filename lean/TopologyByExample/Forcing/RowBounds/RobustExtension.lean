/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Preservation.CCC
public import TopologyByExample.Forcing.RowBounds.Robust
import TopologyByExample.Forcing.Cardinals.CountableCovers
import TopologyByExample.Forcing.Cardinals.CountableSubsets
import TopologyByExample.Forcing.Definability.Choice
import TopologyByExample.Forcing.PartitionForcing.Definability

/-!
# Closed rows in ccc extensions

For ground sets `A` and `B`, a new relation on `A × B` with countable sections
is contained in an old relation whose sections are countable in the ground.
Apply this to the relation between inputs and labels. A row closed under the
old relation is closed under the new one, since finite sets of labels are
absolute.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

public section

universe u

namespace TopologyByExample.Forcing.RowBounds

open TransitiveModel

/-- A single table covers all countable sections of a definable relation.
Adding the empty set to the codomain permits empty sections. -/
theorem enumerate_countable_sections {V : Set ZFSet.{u}} [TransitiveModel V]
    {A B : ZFSet.{u}} (hA : A ∈ V) (hB : B ∈ V)
    {R : ZFSet.{u} → ZFSet.{u} → Prop} (hR : Definable2 V R)
    (hc : ∀ t ∈ A, IsCountableIn V (ZFSet.sep (R t) B)) :
    ∃ f ∈ V, ZFSet.IsFunc (ZFSet.prod A ZFSet.omega) (insert ∅ B) f ∧
      ∀ t ∈ A, ∀ x ∈ B, R t x → ∃ n ∈ ZFSet.omega, apply f (ZFSet.pair t n) = x := by
  let C := insert ∅ B
  have hC : C ∈ V := insert_mem (empty_mem V) hB
  let Q (t u : ZFSet.{u}) := ∀ x ∈ B, R t x → ∃ n ∈ ZFSet.omega, apply u n = x
  have hQ : Definable2 V Q := by unfold Q; zfdef [hR]
  have hw : ∀ t ∈ A, ∃ u ∈ funsIn V ZFSet.omega C, Q t u := by
    intro t ht
    have htV := trans hA ht
    let S := ZFSet.sep (R t) B
    have hS : S ∈ V := sep_mem_of_definable (by zfdef [hR]) hB
    have hsub : insert ∅ S ⊆ C := fun _ hx ↦ ZFSet.mem_insert_iff.mpr
      ((ZFSet.mem_insert_iff.mp hx).imp_right fun h ↦ (ZFSet.mem_sep.mp h).1)
    obtain ⟨u, hu, hr⟩ := exists_funsIn_ran_eq_of_isCountableIn (insert_mem (empty_mem V) hS)
      hC hsub (isCountableIn_insert (empty_mem V) hS (hc t ht)) (ZFSet.mem_insert _ _)
    refine ⟨u, hu, fun x hx hrx ↦ ?_⟩
    have hf := ((mem_funsIn omega_mem hC).mp hu).2
    have hxr : x ∈ ran u := hr.symm ▸ ZFSet.mem_insert_of_mem _ (ZFSet.mem_sep.mpr ⟨hx, hrx⟩)
    obtain ⟨n, hn, he⟩ := (mem_ran_iff (isFunction_of_isFunc hf)).mp hxr
    exact ⟨n, dom_eq_of_isFunc hf ▸ hn, he.symm⟩
  obtain ⟨L, hL, hl, hv⟩ := exists_selector_of_definable hA (funsIn_mem omega_mem hC) hQ hw
  let P (z y : ZFSet.{u}) := ∀ t ∈ A, ∀ n ∈ ZFSet.omega,
    z = ZFSet.pair t n → y = apply (apply L t) n
  have hP : Definable2 V P := by unfold P; zfdef
  obtain ⟨f, hf, hff, he⟩ := exists_selector_of_definable (prod_mem hA omega_mem) hC hP
    fun z hz ↦ by
      obtain ⟨t, ht, n, hn, rfl⟩ := ZFSet.mem_prod.mp hz
      have hu := ((mem_funsIn omega_mem hC).mp (apply_mem_codomain hl ht)).2
      refine ⟨_, apply_mem_codomain hu hn, ?_⟩
      intro t' _ n' _ heq
      obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp heq
      rfl
  refine ⟨f, hf, hff, fun t ht x hx hrx ↦ ?_⟩
  obtain ⟨n, hn, hn'⟩ := hv t ht x hx hrx
  exact ⟨n, hn, (he _ (ZFSet.pair_mem_prod.mpr ⟨ht, hn⟩) t ht n hn rfl).trans hn'⟩

/-- A relation between ground sets with countable sections in a ccc extension
has a single ground cover whose sections are countable in the ground. -/
theorem ccc_countable_section_cover (N : CTM.{u}) (P : ForcingPoset N.carrier)
    (hc : HasCCC N.carrier P) {G : Set ZFSet.{u}} (hG : IsGeneric P G)
    {A B : ZFSet.{u}} (hA : A ∈ N.carrier) (hB : B ∈ N.carrier)
    {R : ZFSet.{u} → ZFSet.{u} → Prop} (hR : Definable2 (N.extend P hG).carrier R)
    (hr : ∀ t ∈ A, IsCountableIn (N.extend P hG).carrier (ZFSet.sep (R t) B)) :
    ∃ S : ZFSet.{u} → ZFSet.{u} → Prop, Definable2 N.carrier S ∧
      (∀ t ∈ A, IsCountableIn N.carrier (ZFSet.sep (S t) B)) ∧
      ∀ t ∈ A, ∀ x ∈ B, R t x → S t x := by
  have sub : N.carrier ⊆ (N.extend P hG).carrier := subset_genericExtension P hG.one_mem
  obtain ⟨f, hf, hff, hcov⟩ := enumerate_countable_sections (sub hA) (sub hB) hR hr
  obtain ⟨F, hF, -, -, hcnt, hm⟩ := ccc_countable_approx N P hc hG (prod_mem hA omega_mem)
    (insert_mem (empty_mem _) hB) hf hff
  let S (t x : ZFSet.{u}) := ∃ n ∈ ZFSet.omega, x ∈ apply F (ZFSet.pair t n)
  refine ⟨S, by unfold S; zfdef, ?_, fun t ht x hx hrx ↦ ?_⟩
  · intro t ht
    have htV := trans hA ht
    refine isCountableIn_biUnion omega_mem hB isCountableIn_omega
      (R := fun n x ↦ x ∈ apply F (ZFSet.pair t n)) (by zfdef) fun n hn ↦ ?_
    have hz := ZFSet.pair_mem_prod.mpr ⟨ht, hn⟩
    have hY := apply_mem hF (trans (prod_mem hA omega_mem) hz)
    exact isCountableIn_of_subset (sep_mem_of_definable (by zfdef) hB) hY
      (fun _ hx ↦ (ZFSet.mem_sep.mp hx).2) (hcnt _ hz).2
  obtain ⟨n, hn, rfl⟩ := hcov t ht x hx hrx
  exact ⟨n, hn, hm _ (ZFSet.pair_mem_prod.mpr ⟨ht, hn⟩)⟩

/-- Closure under countable sections is preserved by ccc forcing. -/
theorem Robust.extension (N : CTM.{u}) (P : ForcingPoset N.carrier)
    (hc : HasCCC N.carrier P) {G : Set ZFSet.{u}} (hG : IsGeneric P G)
    {e : ZFSet.{u}} (h : Robust N.carrier e) :
    Robust (N.extend P hG).carrier e := by
  intro R hR hr
  have sub : N.carrier ⊆ (N.extend P hG).carrier := subset_genericExtension P hG.one_mem
  have hκ := aleph2In_mem (M := N.carrier)
  rw [ccc_aleph2In_eq N P hc hG] at hr ⊢
  rw [finSubsetsIn_eq_of_subset sub hκ] at hr
  obtain ⟨S, hS, hcnt, hcov⟩ := ccc_countable_section_cover N P hc hG
    (prod_mem omega_mem (finSubsetsIn_mem hκ)) hκ hR hr
  obtain ⟨i, hi, M, hM, hMκ, hω, him, he, hcl⟩ := h S hS hcnt
  refine ⟨i, hi, M, sub hM, hMκ, hω, him, he, ?_⟩
  rw [finSubsetsIn_eq_of_subset sub hM]
  intro n hn A hA x hx hrx
  obtain ⟨ha, hs, hf⟩ := (mem_finSubsetsIn hM).mp hA
  have hAκ := (mem_finSubsetsIn hκ).mpr ⟨ha, fun _ hy ↦ hMκ (hs hy), hf⟩
  exact hcl n hn A hA x hx (hcov _ (ZFSet.pair_mem_prod.mpr ⟨hn, hAκ⟩) x hx hrx)

/-- A ground enumeration with cofinal exact repetitions still supplies a closed
row for each countable-valued relation in a ccc extension. -/
theorem robust_extension (N : CTM.{u}) (P : ForcingPoset N.carrier)
    (hc : HasCCC N.carrier P) {G : Set ZFSet.{u}} (hG : IsGeneric P G)
    {e : ZFSet.{u}} (h : ExactIn N.carrier (aleph2In N.carrier) e) :
    Robust (N.extend P hG).carrier e :=
  Robust.extension N P hc hG h.robust

end TopologyByExample.Forcing.RowBounds
