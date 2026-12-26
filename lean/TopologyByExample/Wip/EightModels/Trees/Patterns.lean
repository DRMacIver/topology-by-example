/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Wip.EightModels.Trees.Preparation
public import TopologyByExample.Wip.EightModels.Iteration.Iterand
import TopologyByExample.Forcing.CohenSymmetry.Finite

/-!
# The generic family of patterns

Let `H` be a generic filter for the preparation over a countable transitive model `M`, and let `W`
be the extension. The members of `H` are countable partial functions from `κ` to `S`. Two of them
differ at only finitely many common arguments. The filter is closed under finite changes, under
restrictions which belong to `W`, and under unions which are functions, and each member extends
over each countable set of arguments. So `H` is a coherent family of patterns in `W`.

* `countable_mem`: a countable subset in `W` of a set of `M` belongs to `M` and is countable there.
* `isPatternsIn_genericSet`: the generic filter is a family of patterns.
* `singleton_mem_genericSet`: it contains all functions with one argument.

The family is taken from notes in this repository written by Codex (OpenAI's AI model) under the
direction of David R. MacIver.

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver.
-/

public section

universe u

namespace TopologyByExample.EightModels.Trees

open Forcing TransitiveModel Forcing.EightModels

/-! ### Countable sets of the extension -/

/-- **A countably closed forcing adds no countable subsets of sets of the model.** -/
theorem countable_mem {M : CTM.{u}} {Q : ForcingPoset M.carrier}
    (hQ : IsCountablyClosedIn M.carrier Q) {H : Set ZFSet.{u}} (hH : IsGeneric Q H)
    {B C : ZFSet.{u}} (hB : B ∈ M.carrier) (hC : C ∈ (M.extend Q hH).carrier) (hCB : C ⊆ B)
    (hc : IsCountableIn (M.extend Q hH).carrier C) :
    C ∈ M.carrier ∧ IsCountableIn M.carrier C := by
  have hw : ZFSet.omega.{u} ∈ M.carrier := omega_mem
  have hw' : ZFSet.omega.{u} ∈ (M.extend Q hH).carrier := omega_mem
  have hsub : M.carrier ⊆ (M.extend Q hH).carrier := subset_genericExtension Q hH.one_mem
  rcases (isCountableIn_iff_empty_or_surj hC).mp hc with rfl | ⟨f, hf, hff, hfs⟩
  · exact ⟨empty_mem _, isCountableIn_empty⟩
  have hfM : f ∈ M.carrier := countablyClosed_no_new_funs_omega M Q hQ hH hB f
    ((mem_funsIn hw' (hsub hB)).mpr ⟨hf, fun z hz ↦ ?_, hff.2⟩)
  · have hC' : C = ran f := by
      ext y
      refine ⟨fun hy ↦ ?_, fun hy ↦ ?_⟩
      · obtain ⟨n, -, h⟩ := hfs y hy
        exact mem_ran.mpr ⟨n, h⟩
      · obtain ⟨n, h⟩ := mem_ran.mp hy
        exact (ZFSet.pair_mem_prod.mp (hff.1 h)).2
    have hCM : C ∈ M.carrier := hC' ▸ ran_mem hfM
    exact ⟨hCM, isCountableIn_of_hasSurjectionIn hCM hw ⟨f, hfM, hff, hfs⟩
      isCountableIn_omega⟩
  · obtain ⟨n, hn, y, hy, rfl⟩ := ZFSet.mem_prod.mp (hff.1 hz)
    exact ZFSet.pair_mem_prod.mpr ⟨hn, hCB hy⟩

/-! ### The family -/

section Family

variable {M : CTM.{u}} {κ S : ZFSet.{u}} {hκ : κ ∈ M.carrier} {hS : S ∈ M.carrier}
  {H : Set ZFSet.{u}} {s t C ξ g : ZFSet.{u}}

theorem mem_partials_of_mem (hH : IsGeneric (patternForcing M.carrier κ S hκ hS) H) (h : t ∈ H) :
    t ∈ cntPartialFunsIn M.carrier κ S := patternForcing_P hκ hS ▸ hH.subset h

theorem exists_almost (hH : IsGeneric (patternForcing M.carrier κ S hκ hS) H) (hs : s ∈ H)
    (ht : t ∈ H) : ∃ r ∈ H, Almost r s ∧ Almost r t := by
  obtain ⟨r, hr, h1, h2⟩ := hH.directed hs ht
  exact ⟨r, hr, ((patternForcing_le_iff hκ hS).mp h1).2.2,
    ((patternForcing_le_iff hκ hS).mp h2).2.2⟩

/-- Partial functions which are extended by a member of the filter up to finitely many changes are
members. -/
theorem mem_of_almost (hH : IsGeneric (patternForcing M.carrier κ S hκ hS) H) (hs : s ∈ H)
    (ht : t ∈ cntPartialFunsIn M.carrier κ S) (h : Almost s t) : t ∈ H :=
  hH.upward hs ((patternForcing_P hκ hS).symm ▸ ht)
    ((patternForcing_le_iff hκ hS).mpr ⟨mem_partials_of_mem hH hs, ht, h⟩)

theorem empty_mem_genericSet (hH : IsGeneric (patternForcing M.carrier κ S hκ hS) H) :
    ∅ ∈ genericSet (patternForcing M.carrier κ S hκ hS) H :=
  (mem_genericSet hH.subset).mpr (mem_of_almost hH hH.one_mem (empty_mem_partials hκ hS)
    (.of_subset ((mem_partials hκ hS).mp (mem_partials_of_mem hH hH.one_mem)).2.2.1
      (ZFSet.empty_subset _)))

/-- Every countable set is contained in the domain of a member. -/
theorem exists_dom_supset (hH : IsGeneric (patternForcing M.carrier κ S hκ hS) H)
    (hne : S.Nonempty) (hC : C ∈ M.carrier) (hCκ : C ⊆ κ) (hc : IsCountableIn M.carrier C) :
    ∃ t ∈ H, C ⊆ dom t := by
  have hP := cntPartialFunsIn_mem hκ hS
  obtain ⟨g, hg⟩ := hne
  have hgM : ({g} : ZFSet.{u}) ∈ M.carrier := singleton_mem (trans hS hg)
  have hd : dom (ZFSet.prod C {g}) = C := by
    ext ξ
    refine ⟨fun h ↦ ?_, fun h ↦ mem_dom.mpr ⟨g, ZFSet.pair_mem_prod.mpr
      ⟨h, ZFSet.mem_singleton.mpr rfl⟩⟩⟩
    obtain ⟨x, hx⟩ := mem_dom.mp h
    exact (ZFSet.pair_mem_prod.mp hx).1
  have hq : ZFSet.prod C {g} ∈ cntPartialFunsIn M.carrier κ S := by
    refine (mem_partials hκ hS).mpr ⟨prod_mem hC hgM, fun z hz ↦ ?_, ⟨fun z hz ↦ ?_,
      fun ξ x y hx hy ↦ ?_⟩, hd.symm ▸ hc⟩
    · obtain ⟨ξ, hξ, x, hx, rfl⟩ := ZFSet.mem_prod.mp hz
      exact ZFSet.pair_mem_prod.mpr ⟨hCκ hξ, ZFSet.mem_singleton.mp hx ▸ hg⟩
    · obtain ⟨ξ, -, x, -, h⟩ := ZFSet.mem_prod.mp hz
      exact ⟨ξ, x, h⟩
    · exact (ZFSet.mem_singleton.mp (ZFSet.pair_mem_prod.mp hx).2).trans
        (ZFSet.mem_singleton.mp (ZFSet.pair_mem_prod.mp hy).2).symm
  obtain ⟨t, ht, h⟩ := hH.meets_dense
    (ZFSet.sep (fun t ↦ C ⊆ dom t) (cntPartialFunsIn M.carrier κ S))
    (sep_mem_of_definable (by zfdef) hP) fun p hp ↦ by
      rw [patternForcing_P] at hp
      have ho := over_mem_partials hκ hS hp hq
      refine ⟨over p (ZFSet.prod C {g}), ZFSet.mem_sep.mpr ⟨ho, fun ξ hξ ↦ ?_⟩,
        (patternForcing_le_iff hκ hS).mpr ⟨ho, hp,
          .of_subset ((mem_partials hκ hS).mp ho).2.2.1 subset_over⟩⟩
      rw [dom_over, hd]
      exact ZFSet.mem_union.mpr (.inr hξ)
  exact ⟨t, ht, (ZFSet.mem_sep.mp h).2⟩

/-- Every function with one argument is a member. -/
theorem singleton_mem_genericSet (hH : IsGeneric (patternForcing M.carrier κ S hκ hS) H)
    (hξ : ξ ∈ κ) (hg : g ∈ S) :
    ({ZFSet.pair ξ g} : ZFSet.{u}) ∈ genericSet (patternForcing M.carrier κ S hκ hS) H := by
  refine (mem_genericSet hH.subset).mpr ?_
  have hξM : ξ ∈ M.carrier := trans hκ hξ
  have hd : dom {ZFSet.pair ξ g} = {ξ} := by
    ext η
    rw [mem_dom, ZFSet.mem_singleton]
    refine ⟨fun ⟨x, h⟩ ↦ (ZFSet.pair_inj.mp (ZFSet.mem_singleton.mp h)).1, ?_⟩
    rintro rfl
    exact ⟨g, ZFSet.mem_singleton.mpr rfl⟩
  have hc : IsCountableIn M.carrier ({ξ} : ZFSet.{u}) := isCountableIn_singleton hξM
  obtain ⟨t, ht, hξt⟩ := exists_dom_supset hH ⟨g, hg⟩ (singleton_mem hξM)
    (fun η h ↦ ZFSet.mem_singleton.mp h ▸ hξ) hc
  refine mem_of_almost hH ht ((mem_partials hκ hS).mpr ⟨singleton_mem (pair_mem hξM (trans hS hg)),
    fun z hz ↦ ?_, ⟨fun z hz ↦ ⟨ξ, g, ZFSet.mem_singleton.mp hz⟩, fun η x y hx hy ↦ ?_⟩,
      hd.symm ▸ hc⟩) ⟨hd.symm ▸ hξt, (Set.finite_singleton ξ).subset ?_⟩
  · exact ZFSet.mem_singleton.mp hz ▸ ZFSet.pair_mem_prod.mpr ⟨hξ, hg⟩
  · exact (ZFSet.pair_inj.mp (ZFSet.mem_singleton.mp hx)).2.trans
      (ZFSet.pair_inj.mp (ZFSet.mem_singleton.mp hy)).2.symm
  · rintro η ⟨x, y, hx, -⟩
    exact (ZFSet.pair_inj.mp (ZFSet.mem_singleton.mp hx)).1

/-- **The generic filter is a coherent family of patterns in the extension.** -/
theorem isPatternsIn_genericSet (hH : IsGeneric (patternForcing M.carrier κ S hκ hS) H)
    (hne : S.Nonempty) : IsPatternsIn (M.extend _ hH).carrier κ
      (genericSet (patternForcing M.carrier κ S hκ hS) H) := by
  have hsub : M.carrier ⊆ (M.extend _ hH).carrier := subset_genericExtension _ hH.one_mem
  have hm {t : ZFSet.{u}} : t ∈ genericSet (patternForcing M.carrier κ S hκ hS) H ↔ t ∈ H :=
    mem_genericSet hH.subset
  have hP {t : ZFSet.{u}} (h : t ∈ H) := (mem_partials hκ hS).mp (mem_partials_of_mem hH h)
  have hcl := isCountablyClosedIn_patternForcing hκ hS
  have hup {C : ZFSet.{u}} (h : IsCountableIn M.carrier C) :
      IsCountableIn (M.extend _ hH).carrier C := h.imp fun f hf ↦ ⟨hsub hf.1, hf.2⟩
  have hd {t : ZFSet.{u}} (ht : t ∈ H) : dom t ⊆ κ := fun ξ hξ ↦ by
    obtain ⟨x, hx⟩ := mem_dom.mp hξ
    exact (ZFSet.pair_mem_prod.mp ((hP ht).2.1 hx)).1
  refine
  { mem := genericSet_mem_genericExtension _ hH.toIsFilter
    isFunction := fun t ht ↦ (hP (hm.mp ht)).2.2.1
    dom_subset := fun t ht ↦ hd (hm.mp ht)
    countable := fun t ht ↦ hup (hP (hm.mp ht)).2.2.2
    nonempty := ⟨_, hm.mpr hH.one_mem⟩
    subset := fun t ht s hs hst ↦ ?_
    union := fun s hs t ht hu ↦ ?_
    cover := fun t ht C hC hCκ hc ↦ ?_
    coherent := fun s hs t ht ↦ ?_ }
  · rw [hm] at ht ⊢
    -- the restriction is determined by its domain, which belongs to the model
    have hsc : IsCountableIn (M.extend _ hH).carrier (dom s) :=
      isCountableIn_of_subset (dom_mem hs) (hsub (dom_mem (hP ht).1)) (dom_mono hst)
        (hup (hP ht).2.2.2)
    obtain ⟨hdM, -⟩ := countable_mem hcl hH hκ (dom_mem hs) ((dom_mono hst).trans (hd ht)) hsc
    have hs' : s = Forcing.restrict t (dom s) := by
      refine ext_pairs (fun z hz ↦ (hP ht).2.2.1.1 z (hst hz))
        (fun z hz ↦ (hP ht).2.2.1.1 z (restrict_subset hz)) fun a b ↦ ?_
      rw [pair_mem_restrict]
      refine ⟨fun h ↦ ⟨hst h, mem_dom.mpr ⟨b, h⟩⟩, fun ⟨h, h'⟩ ↦ ?_⟩
      obtain ⟨c, hc⟩ := mem_dom.mp h'
      exact (hP ht).2.2.1.2 a b c h (hst hc) ▸ hc
    have hsM : s ∈ M.carrier := hs'.symm ▸ restrict_mem (hP ht).1 hdM
    exact mem_of_almost hH ht (subset_mem_partials hκ hS (mem_partials_of_mem hH ht) hsM hst)
      (.of_subset (hP ht).2.2.1 hst)
  · rw [hm] at hs ht ⊢
    obtain ⟨r, hr, h1, h2⟩ := exists_almost hH hs ht
    exact mem_of_almost hH hr (union_mem_partials hκ hS (mem_partials_of_mem hH hs)
      (mem_partials_of_mem hH ht) hu) (h1.union h2)
  · rw [hm] at ht
    obtain ⟨hCM, hcM⟩ := countable_mem hcl hH hκ hC hCκ hc
    obtain ⟨q, hq, hCq⟩ := exists_dom_supset hH hne hCM hCκ hcM
    obtain ⟨r, hr, h1, h2⟩ := exists_almost hH ht hq
    refine ⟨over t q, hm.mpr (mem_of_almost hH hr (over_mem_partials hκ hS
      (mem_partials_of_mem hH ht) (mem_partials_of_mem hH hq)) (h1.over_of h2)), subset_over,
        fun ξ hξ ↦ ?_⟩
    rw [dom_over]
    exact ZFSet.mem_union.mpr (.inr (hCq hξ))
  · obtain ⟨r, hr, h1, h2⟩ := exists_almost hH (hm.mp hs) (hm.mp ht)
    have h3 : (diff r t).Finite := diff_comm (s := t) ▸ h2.2
    exact (h1.2.union h3).subset (diff_subset_union (.inl h1.1))

end Family

end TopologyByExample.EightModels.Trees
