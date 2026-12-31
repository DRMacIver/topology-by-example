/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.SplittingLimit.Trace

/-!
# The ground levels when there are no new countable sets

An extension with the same first uncountable ordinal and no new countable subsets of old sets
cannot add a new closed subset on a countable level. Such a subset is recovered from the
countable set of basic neighbourhoods it meets. This keeps the register complete even if the
extension has new branches.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

public section

universe u

namespace TopologyByExample.Forcing.SplittingLimit

open TransitiveModel FarRelationRows

/-- An inclusion preserving the first uncountable ordinal and adding no countable subsets. -/
structure Extension (V W : Set ZFSet.{u}) [TransitiveModel V] [TransitiveModel W] : Prop where
  sub : V ⊆ W
  one : aleph1In W = aleph1In V
  old : ∀ A ∈ V, ∀ x ∈ W, x ⊆ A → IsCountableIn W x → x ∈ V

namespace Extension

variable {V W : Set ZFSet.{u}} [TransitiveModel V] [TransitiveModel W] (e : Extension V W)
  {a A D H J : ZFSet.{u}}

include e

theorem finite (ha : a ∈ V) : finSubsetsIn W a = finSubsetsIn V a :=
  ZFSet.ext fun _ ↦ (mem_finSubsetsIn_iff (e.sub ha)).trans (mem_finSubsetsIn_iff ha).symm

theorem basic_eq (ha : a ∈ V) : basic W a = basic V a := by
  unfold basic
  rw [e.finite ha]

theorem countable (h : IsCountableIn V a) : IsCountableIn W a :=
  HasInjectionIn.in_larger_model h e.sub

theorem power (ha : a ∈ V) (hc : IsCountableIn V a) : powersetIn W a = powersetIn V a := by
  ext x
  rw [mem_powersetIn (e.sub ha), mem_powersetIn ha]
  exact and_congr_left fun hs ↦ ⟨fun hx ↦ e.old a ha x hx hs
    (isCountableIn_of_subset hx (e.sub ha) hs (e.countable hc)), fun hx ↦ e.sub hx⟩

theorem sequences (ha : a ∈ V) : funsIn W ZFSet.omega a = funsIn V ZFSet.omega a := by
  ext f
  rw [mem_funsIn omega_mem (e.sub ha), mem_funsIn omega_mem ha]
  refine and_congr_left fun hf ↦
    ⟨fun h ↦ e.old _ (prod_mem omega_mem ha) f h hf.1 ?_, fun h ↦ e.sub h⟩
  have h₁ := prod_mem omega_mem (ran_mem h)
  have h₂ := isCountableIn_prod omega_mem (ran_mem h) isCountableIn_omega
    (isCountableIn_ran_of_isFunc_omega h hf)
  refine isCountableIn_of_subset h h₁ ?_ h₂
  intro z hz
  obtain ⟨x, hx, y, _, rfl⟩ := ZFSet.mem_prod.mp (hf.1 hz)
  exact ZFSet.pair_mem_prod.mpr ⟨hx, mem_ran.mpr ⟨_, hz⟩⟩

theorem closed (ha : a ∈ aleph1In V) : Closed W a D ↔ Closed V a D := by
  have hav := trans aleph1In_mem ha
  unfold Closed Adh
  rw [e.power hav (isCountableIn_of_mem_aleph1In ha), e.basic_eq hav]

theorem perfect (ha : a ∈ aleph1In V) : Perfect W a D ↔ Perfect V a D := by
  unfold Perfect Derived
  rw [e.closed ha, e.basic_eq (trans aleph1In_mem ha)]

/-- The closed sets on a countable level are unchanged. -/
theorem closed_mem (ha : a ∈ aleph1In V) (hd : D ∈ W) (hc : Closed W a D) : D ∈ V := by
  have hav := trans aleph1In_mem ha
  have hb := basic_mem hav
  let C := ZFSet.sep (fun U ↦ ∃ x ∈ D, Hits x U) (basic V a)
  have hcw : C ∈ W := sep_mem_of_definable (by zfdef) (e.sub hb)
  have hcv := e.old _ hb C hcw ZFSet.sep_subset (isCountableIn_of_subset hcw (e.sub hb)
    ZFSet.sep_subset (e.countable (basic_countable hav (isCountableIn_of_mem_aleph1In ha))))
  have hdv := (e.closed ha).mp hc
  have he : D = ZFSet.sep (fun x ↦ ∀ U ∈ basic V a, Hits x U → U ∈ C) (powersetIn V a) := by
    ext x
    rw [ZFSet.mem_sep]
    exact ⟨fun hx ↦ ⟨hdv.1 hx, fun _ hU hu ↦ ZFSet.mem_sep.mpr ⟨hU, x, hx, hu⟩⟩,
      fun ⟨hx, h⟩ ↦ hdv.2 _ hx fun _ hU hu ↦ (ZFSet.mem_sep.mp (h _ hU hu)).2⟩
  rw [he]
  exact sep_mem_of_definable (by zfdef) (powersetIn_mem hav)

theorem system (h : System V H J) : System W H J where
  mem := e.sub h.mem
  subset := by rw [e.one]; exact h.subset
  zero := h.zero
  closed := by
    rw [e.one]
    exact fun a ha ↦ (e.closed ha).mpr (h.closed a ha)
  down := by rw [e.one]; exact h.down
  onto := by rw [e.one]; exact h.onto
  split := by rw [e.one]; exact h.split
  reg := e.sub h.reg
  plate := by
    rw [e.one]
    intro j hj
    obtain ⟨he, ha, hs, hp⟩ := h.plate j hj
    exact ⟨he, ha, hs, (e.perfect ha).mpr hp⟩
  unique := h.unique
  lifted := by
    rw [e.one]
    exact fun j hj b hb hs ↦ (e.perfect hb).mpr (h.lifted j hj b hb hs)
  register := by
    rw [e.one]
    intro a ha F hF hs hp
    obtain ⟨j, hj, he, hr⟩ := h.register a ha F (e.closed_mem ha hF hp.1) hs
      ((e.perfect ha).mp hp)
    refine ⟨j, hj, he, ?_⟩
    intro b hb hba
    rw [e.basic_eq (trans aleph1In_mem hb)]
    exact hr b hb hba

theorem contacts_eq (h : System V H J) : contacts W H J = contacts V H J := by
  unfold contacts
  rw [e.one, e.basic_eq aleph1In_mem]
  ext z
  rw [ZFSet.mem_pairSep, ZFSet.mem_pairSep]
  refine exists_congr fun j ↦ and_congr_right fun hj ↦ exists_congr fun U ↦
    and_congr_right fun hU ↦ and_congr_right fun _ ↦ ?_
  obtain ⟨b, hb, hs, hu⟩ := exists_basic_level hU (h.rank_mem hj)
  have hb' : b ∈ aleph1In W := e.one ▸ hb
  have hu' : U ∈ basic W b := e.basic_eq (trans aleph1In_mem hb) ▸ hu
  exact ((e.system h).meets_iff hb' hs hu').trans (h.meets_iff hb hs hu).symm

end Extension

end TopologyByExample.Forcing.SplittingLimit
