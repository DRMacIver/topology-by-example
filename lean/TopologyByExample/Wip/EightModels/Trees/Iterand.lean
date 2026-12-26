/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Wip.EightModels.Trees.Names
public import TopologyByExample.Wip.EightModels.Iteration.Iterand

/-!
# Trees guided by a named ultrafilter form an iterand

Let `P` be a poset of a countable transitive model `M` and let `K` name an ultrafilter. The names
for conditions of the poset of trees guided by this ultrafilter, with their forced order, form an
iterand over `P`. The guide of a name is its stem. Names with one stem have a common refinement by
the union of the assignments, and names can be mixed along antichains.

The main point is pure decision. In the extension by a generic filter `G`, a set `U` of pairs of
conditions and names gives a set of conditions of the poset of trees. By the dichotomy for this
poset, there is an assignment for a given stem below which the set is predense, or which is
incompatible with all of its elements. This assignment has a name, and what we have said of it is
forced by a condition. We mix the names obtained in this way.

* `exists_entry_eq`: every assignment of the extension has a name which is an entry.
* `exists_mix`: names can be mixed along an antichain.
* `isIterand_treePoset`: the names form an iterand.

The iteration is taken from notes in this repository written by Codex (OpenAI's AI model) under the
direction of David R. MacIver.

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver.
-/

public section

universe u

namespace TopologyByExample.EightModels.Trees

open Forcing TransitiveModel Hechler Avoid Tower IndependentSplitting

variable {M : CTM.{u}} {P : ForcingPoset M.carrier} {G : Set ZFSet.{u}}
  {A K U Y a e e' f p q r s s' x x' y : ZFSet.{u}}

theorem Entry.mem (h : Entry M.carrier P.P P.le K e) : e ∈ M.carrier := by
  obtain ⟨s, hs, x, hx, rfl, -⟩ := h
  exact pair_mem (trans (M := M.carrier) FS_mem hs) hx

theorem Entry.exists_eq (h : Entry M.carrier P.P P.le K e) : ∃ s ∈ FS.{u}, ∃ x ∈ M.carrier,
    x ⊆ ZFSet.prod (ZFSet.prod FS ZFSet.omega) P.P ∧ e = ZFSet.pair s x := by
  obtain ⟨s, hs, x, hx, rfl, h, -⟩ := h
  exact ⟨s, hs, x, hx, fun z hz ↦ ZFSet.mem_prod.mpr (h z hz), rfl⟩

/-- The value of an entry is an assignment. -/
theorem Entry.evA_mem (hK : NamesUltrafilter P K) (hG : IsGeneric P G)
    (h : Entry M.carrier P.P P.le K (ZFSet.pair s x)) :
    evA G x ∈ dual (M.extend P hG).carrier (family M P hG K) :=
  ((entry_iff_forall hK).mp h).2.2.2 G hG

theorem empty_mem_dual {N : Set ZFSet.{u}} [TransitiveModel N] {V : ZFSet.{u}}
    (hV : IsUltrafilterIn N V) : ∅ ∈ dual N V := by
  refine mem_dual.mpr ⟨empty_mem N, ZFSet.empty_subset _, fun u _ ↦ ?_⟩
  obtain ⟨D, hD⟩ := exists_mem_ultrafilter hV
  exact ⟨D, hD, fun _ _ ↦ ZFSet.notMem_empty _⟩

theorem evA_empty : evA G ∅ = ∅ :=
  (ZFSet.eq_empty _).mpr fun _ h ↦
    let ⟨_, _, _, h⟩ := mem_ev.mp h
    ZFSet.notMem_empty _ h

/-! ### Mixing -/

/-- **Names can be mixed along an antichain.** Below each member of the antichain the new name has
the same value as the name chosen there. -/
theorem exists_mix (hK : NamesUltrafilter P K) (hs : s ∈ FS.{u}) (hA : A ∈ M.carrier)
    (hanti : P.IsAntichain A) (hf : f ∈ M.carrier) (hff : IsFunction f) (hfA : dom f = A)
    (h : ∀ a e, ZFSet.pair a e ∈ f → ∃ y, e = ZFSet.pair s y ∧ Entry M.carrier P.P P.le K e) :
    ∃ x, Entry M.carrier P.P P.le K (ZFSet.pair s x) ∧ ∀ a e, ZFSet.pair a e ∈ f →
      EntryLe M.carrier P.P P.le K a (ZFSet.pair s x) e ∧
        EntryLe M.carrier P.P P.le K a e (ZFSet.pair s x) := by
  have hF : FS.{u} ∈ M.carrier := FS_mem
  have hw : ZFSet.omega.{u} ∈ M.carrier := omega_mem
  have hFw := prod_mem hF hw
  have hPM := P.P_mem
  have hle := definable_le P
  have hsM : s ∈ M.carrier := trans hF hs
  set x := ZFSet.pairSep (fun w r ↦ ∃ a ∈ A, ∃ y ∈ M.carrier, ZFSet.pair a (ZFSet.pair s y) ∈ f ∧
    P.Le r a ∧ ∃ r₀ ∈ P.P, ZFSet.pair w r₀ ∈ y ∧ P.Le r r₀) (ZFSet.prod FS ZFSet.omega) P.P with hx
  have hxM : x ∈ M.carrier := pairSep_mem (by zfdef [hle]) hFw hPM
  have hval {G : Set ZFSet.{u}} (hG : IsGeneric P G) {a y : ZFSet.{u}} (haG : a ∈ G)
      (hay : ZFSet.pair a (ZFSet.pair s y) ∈ f) : evA G x = evA G y := by
    have haA : a ∈ A := hfA ▸ mem_dom.mpr ⟨_, hay⟩
    ext w
    refine mem_ev.trans (Iff.trans (and_congr_right fun hwF ↦ ⟨?_, ?_⟩) mem_ev.symm)
    · rintro ⟨r, hr, hwr⟩
      obtain ⟨-, -, a', ha', y', -, hay', hra, r₀, hr₀, hwr₀, hrr⟩ := pair_mem_pairSep.mp hwr
      obtain rfl : a' = a := by
        by_contra hne
        obtain ⟨q, hq, h1, h2⟩ := hG.directed (hG.upward hr (hanti.1 ha') hra) haG
        exact hanti.2 a' ha' a haA hne ⟨q, hG.subset hq, h1, h2⟩
      obtain ⟨-, rfl⟩ := ZFSet.pair_inj.mp (hff.2 _ _ _ hay' hay)
      exact ⟨r₀, hG.upward hr hr₀ hrr, hwr₀⟩
    · rintro ⟨r, hr, hwr⟩
      obtain ⟨q, hq, h1, h2⟩ := hG.directed hr haG
      obtain ⟨y', he, hy⟩ := h a _ hay
      exact ⟨q, hq, pair_mem_pairSep.mpr ⟨hwF, hG.subset hq, a, haA, y, (entry_iff.mp hy).2.1,
        hay, h2, r, hG.subset hr, hwr, h1⟩⟩
  have hent : Entry M.carrier P.P P.le K (ZFSet.pair s x) := by
    refine (entry_iff_forall hK).mpr ⟨hs, hxM, pairSep_subset, fun G hG ↦ ?_⟩
    by_cases hAG : ∃ a ∈ A, a ∈ G
    · obtain ⟨a, haA, haG⟩ := hAG
      obtain ⟨e, hae⟩ := mem_dom.mp (hfA.symm ▸ haA : a ∈ dom f)
      obtain ⟨y, rfl, hy⟩ := h a e hae
      rw [hval hG haG hae]
      exact hy.evA_mem hK hG
    · have h0 : evA G x = ∅ := (ZFSet.eq_empty _).mpr fun w hwx ↦ by
        obtain ⟨-, r, hr, hwr⟩ := mem_ev.mp hwx
        obtain ⟨-, -, a, ha, -, -, -, hra, -⟩ := pair_mem_pairSep.mp hwr
        exact hAG ⟨a, ha, hG.upward hr (hanti.1 ha) hra⟩
      rw [h0]
      exact empty_mem_dual (hK.2 G hG)
  refine ⟨x, hent, fun a e hae ↦ ?_⟩
  have haP : a ∈ P.P := hanti.1 (hfA ▸ mem_dom.mpr ⟨_, hae⟩)
  obtain ⟨y, rfl, hy⟩ := h a e hae
  exact ⟨entryLe_of_forall haP hent hy fun G hG haG ↦ hval hG haG hae ▸ .refl,
    entryLe_of_forall haP hy hent fun G hG haG ↦ hval hG haG hae ▸ .refl⟩

/-! ### Assignments of the extension -/

/-- **Every assignment of the extension has a name which is an entry.** -/
theorem exists_entry_eq (hK : NamesUltrafilter P K) (hG : IsGeneric P G) (hs : s ∈ FS.{u})
    (hY : Y ∈ dual (M.extend P hG).carrier (family M P hG K)) :
    ∃ x, Entry M.carrier P.P P.le K (ZFSet.pair s x) ∧ evA G x = Y := by
  have hF : FS.{u} ∈ M.carrier := FS_mem
  have hw : ZFSet.omega.{u} ∈ M.carrier := omega_mem
  have hFw := prod_mem hF hw
  have hPM := P.P_mem
  have hle := definable_le P
  have hKM := hK.1
  obtain ⟨hYM, hYs, hYU⟩ := mem_dual.mp hY
  obtain ⟨x₀, hx₀, -, rfl⟩ := exists_ev_eq hG hFw hYM hYs
  let Good (u q : ZFSet.{u}) : Prop := ∃ a ∈ M.carrier, (∃ r ∈ P.P, P.Le q r ∧
    ZFSet.pair a r ∈ K) ∧ ∀ k ∈ ZFSet.omega.{u}, ∀ r ∈ P.P, ∀ r' ∈ P.P, ZFSet.pair k r ∈ a →
      ZFSet.pair (ZFSet.pair u k) r' ∈ x₀ → ∀ q' ∈ P.P, P.Le q' q → ¬ (P.Le q' r ∧ P.Le q' r')
  have hgood : ∀ u ∈ FS.{u}, ∃ q ∈ G, Good u q := fun u hu ↦ by
    have huM : u ∈ M.carrier := trans hF hu
    obtain ⟨D, hD, hDx⟩ := hYU u hu
    obtain ⟨a, r, hr, har, rfl⟩ := (mem_family hG hKM).mp hD
    have ha : a ∈ M.carrier := trans (dom_mem hKM) (mem_dom.mpr ⟨r, har⟩)
    obtain ⟨q, hq, h⟩ := exists_forces_disjoint hG ha hx₀ hu hDx
    obtain ⟨q₁, hq₁, h1, h2⟩ := hG.directed hq hr
    exact ⟨q₁, hq₁, a, ha, ⟨r, hG.subset hr, h2, har⟩, fun k hk r hr r' hr' h5 h6 q' hq' h7 ↦
      h k hk r hr r' hr' h5 h6 q' hq' (h7.trans h1)⟩
  obtain ⟨q, hq, hqg⟩ : ∃ q ∈ G, ∀ u ∈ FS.{u}, ∀ p, P.Le p q → ∃ q', P.Le q' p ∧ Good u q' := by
    rcases generic_dichotomy hG (R := fun q ↦ ∃ u ∈ FS.{u}, ∀ q' ∈ P.P, P.Le q' q →
      ¬ ∃ a ∈ M.carrier, (∃ r ∈ P.P, P.Le q' r ∧ ZFSet.pair a r ∈ K) ∧ ∀ k ∈ ZFSet.omega.{u},
        ∀ r ∈ P.P, ∀ r' ∈ P.P, ZFSet.pair k r ∈ a → ZFSet.pair (ZFSet.pair u k) r' ∈ x₀ →
          ∀ q'' ∈ P.P, P.Le q'' q' → ¬ (P.Le q'' r ∧ P.Le q'' r')) (by zfdef [hle]) with
      ⟨q, hq, u, hu, h⟩ | ⟨q, hq, h⟩
    · obtain ⟨q₁, hq₁, a, ha, ⟨r, hr, h1, h2⟩, h3⟩ := hgood u hu
      obtain ⟨q₂, hq₂, h4, h5⟩ := hG.directed hq hq₁
      exact (h q₂ (hG.subset hq₂) h4 ⟨a, ha, ⟨r, hr, h5.trans h1, h2⟩,
        fun k hk r hr r' hr' h6 h7 q' hq' h8 ↦ h3 k hk r hr r' hr' h6 h7 q' hq' (h8.trans h5)⟩).elim
    · refine ⟨q, hq, fun u hu p hp ↦ ?_⟩
      by_contra h1
      exact h p hp ⟨u, hu, fun q' _ h2 h3 ↦ h1 ⟨q', h2, h3⟩⟩
  set x := ZFSet.pairSep (fun w r ↦ P.Le r q ∧ ∃ r₀ ∈ P.P, ZFSet.pair w r₀ ∈ x₀ ∧ P.Le r r₀)
    (ZFSet.prod FS ZFSet.omega) P.P with hx
  have hqM : q ∈ M.carrier := trans hPM (hG.subset hq)
  have hxM : x ∈ M.carrier := pairSep_mem (by zfdef [hle]) hFw hPM
  have h0 : Entry M.carrier P.P P.le K (ZFSet.pair s ∅) :=
    (entry_iff_forall hK).mpr ⟨hs, empty_mem M.carrier, ZFSet.empty_subset _, fun G hG ↦ by
      rw [evA_empty]
      exact empty_mem_dual (hK.2 G hG)⟩
  refine ⟨x, entry_iff.mpr ⟨hs, hxM, pairSep_subset, fun u hu p hp ↦ ?_⟩, ?_⟩
  · by_cases hc : ∃ p', P.Le p' p ∧ P.Le p' q
    · obtain ⟨p', h1, h2⟩ := hc
      obtain ⟨q', h3, a, ha, h4, h5⟩ := hqg u hu p' h2
      refine ⟨q', h3.mem_left, h3.trans h1, a, ha, h4,
        fun k hk r hr r' hr' h6 h7 q'' hq'' h8 h9 ↦ ?_⟩
      obtain ⟨-, -, -, r₀, hr₀, h10, h11⟩ := pair_mem_pairSep.mp h7
      exact h5 k hk r hr r₀ hr₀ h6 h10 q'' hq'' h8 ⟨h9.1, h9.2.trans h11⟩
    · obtain ⟨q', hq', h1, a, ha, h2, -⟩ := (entry_iff.mp h0).2.2.2 u hu p hp
      refine ⟨q', hq', h1, a, ha, h2, fun k hk r hr r' hr' h6 h7 q'' hq'' h8 h9 ↦ hc ⟨q'', ?_, ?_⟩⟩
      · exact h8.trans h1
      · exact h9.2.trans (pair_mem_pairSep.mp h7).2.2.1
  · ext w
    refine mem_ev.trans (Iff.trans (and_congr_right fun hwF ↦ ⟨?_, ?_⟩) mem_ev.symm)
    · rintro ⟨r, hr, hwr⟩
      obtain ⟨-, -, -, r₀, hr₀, h1, h2⟩ := pair_mem_pairSep.mp hwr
      exact ⟨r₀, hG.upward hr hr₀ h2, h1⟩
    · rintro ⟨r, hr, hwr⟩
      obtain ⟨q', hq', h1, h2⟩ := hG.directed hr hq
      exact ⟨q', hq', pair_mem_pairSep.mpr ⟨hwF, hG.subset hq', h2, r, hG.subset hr, hwr, h1⟩⟩

/-! ### Pure decision -/

/-- The condition `q` decides whether the set named by `U` is predense below the entry `e`, or is
incompatible with it. -/
private def PureAt (M : Set ZFSet.{u}) (P le K U q e : ZFSet.{u}) : Prop :=
  (∀ q' ∈ P, ∀ e' ∈ M, ZFSet.pair q' q ∈ le → EntryLe M P le K q' e' e → ∃ q'' ∈ P, ∃ e'' ∈ M,
    ∃ r ∈ P, ∃ e₁ ∈ M, ZFSet.pair q'' q' ∈ le ∧ EntryLe M P le K q'' e'' e' ∧
      ZFSet.pair r e₁ ∈ U ∧ ZFSet.pair q'' r ∈ le ∧ EntryLe M P le K q'' e'' e₁) ∨
  ∀ q' ∈ P, ∀ e' ∈ M, ∀ r ∈ P, ∀ e₁ ∈ M, ZFSet.pair q' q ∈ le → EntryLe M P le K q' e' e →
    ZFSet.pair r e₁ ∈ U → ZFSet.pair q' r ∈ le → ¬ EntryLe M P le K q' e' e₁

theorem EntryLe.trans' {e₁ e₂ e₃ : ZFSet.{u}} (hp : p ∈ P.P)
    (h : EntryLe M.carrier P.P P.le K p e₁ e₂) (h' : EntryLe M.carrier P.P P.le K p e₂ e₃) :
    EntryLe M.carrier P.P P.le K p e₁ e₃ := by
  obtain ⟨s₁, hs₁, x₁, -, -, rfl⟩ := h.2.1.exists_eq
  obtain ⟨s₂, hs₂, x₂, -, -, rfl⟩ := h.2.2.1.exists_eq
  obtain ⟨s₃, hs₃, x₃, -, -, rfl⟩ := h'.2.2.1.exists_eq
  exact entryLe_of_forall hp h.2.1 h'.2.2.1 fun G hG hpG ↦
    (h.ale hG hpG).trans (h'.ale hG hpG) hs₁ hs₂

theorem entryLe_refl (hp : p ∈ P.P) (h : Entry M.carrier P.P P.le K e) :
    EntryLe M.carrier P.P P.le K p e e := by
  obtain ⟨s, hs, x, -, -, rfl⟩ := h.exists_eq
  exact entryLe_of_forall hp h h fun G hG hpG ↦ .refl

/-- Below each condition there is one with an entry decided purely. -/
private theorem exists_pureAt (hK : NamesUltrafilter P K) (hU : U ∈ M.carrier) (hs : s ∈ FS.{u})
    (hp : p ∈ P.P) : ∃ q, P.Le q p ∧ ∃ x, Entry M.carrier P.P P.le K (ZFSet.pair s x) ∧
      PureAt M.carrier P.P P.le K U q (ZFSet.pair s x) := by
  obtain ⟨G, hG, hpG⟩ := exists_generic M P hp
  have hPM := P.P_mem
  have hleM := P.le_mem
  have hKM := hK.1
  have hent := definable1_entry hPM hleM hKM
  have hrel := definable3_entryLe hPM hleM hKM
  have hF : FS.{u} ∈ M.carrier := FS_mem
  have hsM : s ∈ M.carrier := trans hF hs
  have hsub : M.carrier ⊆ (M.extend P hG).carrier := subset_genericExtension _ hG.one_mem
  have hGN : genericSet P G ∈ (M.extend P hG).carrier :=
    genericSet_mem_genericExtension _ hG.toIsFilter
  have hV := hK.2 G hG
  set N := (M.extend P hG).carrier
  set V := family M P hG K
  -- The elements of `U` whose second components are entries.
  set U' := ZFSet.sep (fun z ↦ ∃ r ∈ M.carrier, ∃ e ∈ M.carrier, z = ZFSet.pair r e ∧
    Entry M.carrier P.P P.le K e) U
  have hU' : U' ∈ M.carrier := sep_mem_of_definable (by zfdef [hent]) hU
  have hmU' {r e : ZFSet.{u}} : ZFSet.pair r e ∈ U' ↔
      ZFSet.pair r e ∈ U ∧ Entry M.carrier P.P P.le K e := by
    refine ZFSet.mem_sep.trans (and_congr_right fun h ↦ ⟨?_, fun he ↦ ?_⟩)
    · rintro ⟨r', -, e', -, h, he⟩
      exact (ZFSet.pair_inj.mp h).2 ▸ he
    · exact ⟨r, trans (dom_mem hU) (mem_dom.mpr ⟨e, h⟩), e, he.mem, rfl, he⟩
  -- The set of conditions named by `U`.
  set A := ZFSet.sep (fun c ↦ ∃ s₁ ∈ N, ∃ y ∈ N, c = ZFSet.pair s₁ y ∧ ∃ r ∈ genericSet P G,
    ∃ x ∈ N, ZFSet.pair r (ZFSet.pair s₁ x) ∈ U' ∧ (∀ w ∈ y, ∃ r ∈ genericSet P G,
      ZFSet.pair w r ∈ x) ∧ ∀ w ∈ ZFSet.prod FS ZFSet.omega, ∀ r ∈ genericSet P G,
        ZFSet.pair w r ∈ x → w ∈ y) (treePoset N hV).P
  have hA : A ∈ N := by
    have h1 := hsub hU'
    have h2 : ZFSet.prod FS ZFSet.omega.{u} ∈ N := hsub (prod_mem hF omega_mem)
    exact sep_mem_of_definable (by zfdef) (treePoset N hV).P_mem
  have hmem {G' : ZFSet.{u}} : G' ∈ genericSet P G ↔ G' ∈ G := mem_genericSet hG.subset
  have hAi {r s₁ x : ZFSet.{u}} (hr : r ∈ G) (hrU : ZFSet.pair r (ZFSet.pair s₁ x) ∈ U)
      (he : Entry M.carrier P.P P.le K (ZFSet.pair s₁ x)) : ZFSet.pair s₁ (evA G x) ∈ A := by
    have hs₁ := (entry_iff.mp he).1
    have hy := he.evA_mem hK hG
    refine ZFSet.mem_sep.mpr ⟨pair_mem_treePoset.mpr ⟨hs₁, hy⟩, s₁, hsub (trans hF hs₁), _,
      (mem_dual.mp hy).1, rfl, r, hmem.mpr hr, x, hsub (entry_iff.mp he).2.1,
      hmU'.mpr ⟨hrU, he⟩, fun w hw ↦ ?_, fun w hw r hr h ↦ mem_ev.mpr ⟨hw, r, hmem.mp hr, h⟩⟩
    obtain ⟨-, r, hr, h⟩ := mem_ev.mp hw
    exact ⟨r, hmem.mpr hr, h⟩
  have hAe {c : ZFSet.{u}} (hc : c ∈ A) : ∃ r ∈ G, ∃ s₁ x, ZFSet.pair r (ZFSet.pair s₁ x) ∈ U ∧
      Entry M.carrier P.P P.le K (ZFSet.pair s₁ x) ∧ c = ZFSet.pair s₁ (evA G x) := by
    obtain ⟨hcP, s₁, -, y, -, rfl, r, hr, x, -, hrU, h1, h2⟩ := ZFSet.mem_sep.mp hc
    obtain ⟨hrU, he⟩ := hmU'.mp hrU
    refine ⟨r, hmem.mp hr, s₁, x, hrU, he,
      congrArg _ (ZFSet.ext fun w ↦ ⟨fun hw ↦ ?_, fun hw ↦ ?_⟩)⟩
    · obtain ⟨r, hr, h⟩ := h1 w hw
      exact mem_ev.mpr ⟨(mem_dual.mp (pair_mem_treePoset.mp hcP).2).2.1 hw, r, hmem.mp hr, h⟩
    · obtain ⟨hwF, r, hr, h⟩ := mem_ev.mp hw
      exact h2 w hwF r (hmem.mpr hr) h
  obtain ⟨φ, hφ, hcase⟩ := exists_pure_dichotomy hV hA hs
  obtain ⟨x, hx, rfl⟩ := exists_entry_eq hK hG hs hφ
  have heM := hx.mem
  -- It suffices that a condition of the generic filter decides purely.
  suffices h : ∃ q ∈ G, PureAt M.carrier P.P P.le K U q (ZFSet.pair s x) by
    obtain ⟨q, hq, h⟩ := h
    obtain ⟨q₁, hq₁, h1, h2⟩ := hG.directed hq hpG
    refine ⟨q₁, h2, x, hx, h.imp (fun h q' hq' e' he' h3 ↦ h q' hq' e' he' (P.le_trans h3 h1))
      fun h q' hq' e' he' r hr e₁ he₁ h3 ↦ h q' hq' e' he' r hr e₁ he₁ (P.le_trans h3 h1)⟩
  have hle := definable_le P
  -- Entries below `x` give conditions below its value.
  have hbelow {q e' : ZFSet.{u}} (hq : q ∈ G) (h : EntryLe M.carrier P.P P.le K q e'
      (ZFSet.pair s x)) : ∃ s' x', e' = ZFSet.pair s' x' ∧ s' ∈ FS.{u} ∧
        (treePoset N hV).Le (ZFSet.pair s' (evA G x')) (ZFSet.pair s (evA G x)) := by
    obtain ⟨s', hs', x', -, -, rfl⟩ := h.2.1.exists_eq
    exact ⟨s', x', rfl, hs', treePoset_le_iff.mpr ⟨⟨hs', h.2.1.evA_mem hK hG⟩, ⟨hs, hφ⟩,
      h.ale hG hq⟩⟩
  rcases hcase with hcase | hcase
  · rcases generic_dichotomy hG (R := fun q ↦ ∃ e' ∈ M.carrier,
      EntryLe M.carrier P.P P.le K q e' (ZFSet.pair s x) ∧ ∀ q'' ∈ P.P, ∀ e'' ∈ M.carrier,
        ∀ r ∈ P.P, ∀ e₁ ∈ M.carrier, P.Le q'' q → EntryLe M.carrier P.P P.le K q'' e'' e' →
          ZFSet.pair r e₁ ∈ U → P.Le q'' r → ¬ EntryLe M.carrier P.P P.le K q'' e'' e₁)
      (by zfdef [hle, hrel]) with ⟨q, hq, e', he', h1, h2⟩ | ⟨q, hq, h⟩
    · obtain ⟨s', x', rfl, hs', h3⟩ := hbelow hq h1
      obtain ⟨c, h4, a, ha, h5⟩ := hcase _ h3
      obtain ⟨r, hr, s₁, x₁, hrU, he₁, rfl⟩ := hAe ha
      obtain ⟨t, ht, χ, hχ, rfl, h6⟩ := exists_of_le h4
      obtain ⟨y, hy, rfl⟩ := exists_entry_eq hK hG ht hχ
      obtain ⟨q₁, hq₁, h7⟩ := exists_entryLe hG hy h1.2.1 h6
      obtain ⟨q₂, hq₂, h8⟩ := exists_entryLe hG hy he₁ (treePoset_le_iff.mp h5).2.2
      obtain ⟨q₃, hq₃, h9, h10⟩ := hG.directed hq₁ hq₂
      obtain ⟨q₄, hq₄, h11, h12⟩ := hG.directed hq hr
      obtain ⟨q₅, hq₅, h13, h14⟩ := hG.directed hq₃ hq₄
      exact (h2 q₅ (hG.subset hq₅) _ hy.mem r (hG.subset hr) _ he₁.mem (h14.trans h11)
        (h7.mono (h13.trans h9)) hrU (h14.trans h12) (h8.mono (h13.trans h10))).elim
    · refine ⟨q, hq, .inl fun q' hq' e' he' h1 h2 ↦ ?_⟩
      by_contra h3
      exact h q' h1 ⟨e', he', h2, fun q'' hq'' e'' he'' r hr e₁ he₁ h4 h5 h6 h7 h8 ↦
        h3 ⟨q'', hq'', e'', he'', r, hr, e₁, he₁, h4, h5, h6, h7, h8⟩⟩
  · rcases generic_dichotomy hG (R := fun q ↦ ∃ e' ∈ M.carrier, ∃ r ∈ P.P, ∃ e₁ ∈ M.carrier,
      EntryLe M.carrier P.P P.le K q e' (ZFSet.pair s x) ∧ ZFSet.pair r e₁ ∈ U ∧ P.Le q r ∧
        EntryLe M.carrier P.P P.le K q e' e₁)
      (by zfdef [hle, hrel]) with ⟨q, hq, e', he', r, hr, e₁, he₁, h1, h2, h3, h4⟩ | ⟨q, hq, h⟩
    · obtain ⟨s', x', rfl, hs', h5⟩ := hbelow hq h1
      obtain ⟨s₁, hs₁, x₁, -, -, rfl⟩ := h4.2.2.1.exists_eq
      exact (hcase _ h5 _ (hAi (hG.upward hq hr h3) h2 h4.2.2.1) (treePoset_le_iff.mpr
        ⟨⟨hs', h4.2.1.evA_mem hK hG⟩, ⟨hs₁, h4.2.2.1.evA_mem hK hG⟩, h4.ale hG hq⟩)).elim
    · exact ⟨q, hq, .inr fun q' _ e' he' r hr e₁ he₁ h1 h2 h3 h4 h5 ↦
        h q' h1 ⟨e', he', r, hr, e₁, he₁, h2, h3, h4, h5⟩⟩

/-- **The names for trees guided by a named ultrafilter form an iterand.** The guide of a name is
its stem. -/
theorem isIterand_treePoset (hK : NamesUltrafilter P K) :
    EightModels.IsIterand P (Entry M.carrier P.P P.le K) (EntryLe M.carrier P.P P.le K) where
  refl p hp e he := entryLe_refl hp he
  trans p hp e₁ e₂ e₃ h h' := h.trans' hp h'
  mono p q e' e hq h := h.mono hq
  entry e he := let ⟨s, _, x, _, _, h⟩ := he.exists_eq; ⟨s, x, h⟩
  inter s x y hx hy := by
    obtain ⟨hs, hxM, hxs, h1⟩ := (entry_iff_forall hK).mp hx
    obtain ⟨-, hyM, hys, h2⟩ := (entry_iff_forall hK).mp hy
    have h : Entry M.carrier P.P P.le K (ZFSet.pair s (x ∪ y)) :=
      (entry_iff_forall hK).mpr ⟨hs, union_mem hxM hyM,
        fun z hz ↦ (ZFSet.mem_union.mp hz).elim (fun h ↦ hxs h) fun h ↦ hys h, fun G hG ↦ by
          rw [evA, ev_union]
          exact union_mem_dual (hK.2 G hG) (h1 G hG) (h2 G hG)⟩
    refine ⟨x ∪ y, h, fun p hp ↦ ⟨entryLe_of_forall hp h hx fun G hG _ ↦ .of_subset ?_,
      entryLe_of_forall hp h hy fun G hG _ ↦ .of_subset ?_⟩⟩
    · exact fun z hz ↦ (ZFSet.ext_iff.mp ev_union z).mpr (ZFSet.mem_union.mpr (.inl hz))
    · exact fun z hz ↦ (ZFSet.ext_iff.mp ev_union z).mpr (ZFSet.mem_union.mpr (.inr hz))
  mix s A hA hne hanti f hf hff hfA h := by
    obtain ⟨a, ha⟩ := hne
    obtain ⟨e, hae⟩ := mem_dom.mp (hfA.symm ▸ ha : a ∈ dom f)
    obtain ⟨y, rfl, hy⟩ := h a e hae
    exact exists_mix hK (entry_iff.mp hy).1 hA hanti hf hff hfA h
  pure s := by
    rintro ⟨x₀, hx₀⟩ U hU
    have hs := (entry_iff.mp hx₀).1
    have hF : FS.{u} ∈ M.carrier := FS_mem
    have hsM : s ∈ M.carrier := trans hF hs
    have hPM := P.P_mem
    have hleM := P.le_mem
    have hKM := hK.1
    have hent := definable1_entry hPM hleM hKM
    have hrel := definable3_entryLe hPM hleM hKM
    set B := ZFSet.prod FS (powersetIn M.carrier (ZFSet.prod (ZFSet.prod FS ZFSet.omega) P.P))
    have hp1 := prod_mem (prod_mem hF (omega_mem (M := M.carrier))) hPM
    have hB : B ∈ M.carrier := prod_mem hF (powersetIn_mem hp1)
    have hR : Definable2 M.carrier fun q e ↦ (∃ x ∈ M.carrier, e = ZFSet.pair s x) ∧
        Entry M.carrier P.P P.le K e ∧ PureAt M.carrier P.P P.le K U q e := by
      unfold PureAt
      zfdef [hent, hrel]
    have hRB {q e : ZFSet.{u}} (h : Entry M.carrier P.P P.le K e) : e ∈ B := by
      obtain ⟨s, hs, x, hx, hxs, rfl⟩ := h.exists_eq
      exact ZFSet.pair_mem_prod.mpr ⟨hs, (mem_powersetIn hp1).mpr ⟨hx, hxs⟩⟩
    obtain ⟨A, hA, hAD, hAm⟩ := exists_max_antichain_in_subset P (S := ZFSet.sep (fun q ↦
      ∃ e ∈ B, (∃ x ∈ M.carrier, e = ZFSet.pair s x) ∧ Entry M.carrier P.P P.le K e ∧
        PureAt M.carrier P.P P.le K U q e) P.P) (sep_mem_of_definable (by zfdef [hR]) hPM)
      ZFSet.sep_subset
    obtain ⟨hAM, hanti⟩ := (mem_antichainsIn P).mp hA
    obtain ⟨f, hf, hff, hfP⟩ := exists_selector_of_definable hAM hB hR fun a ha ↦
      (ZFSet.mem_sep.mp (hAD ha)).2
    obtain ⟨x, hx, hxf⟩ := exists_mix hK hs hAM hanti hf (isFunction_of_isFunc hff)
      (dom_eq_of_isFunc hff) fun a e hae ↦ by
        have ha : a ∈ A := (ZFSet.pair_mem_prod.mp (hff.1 hae)).1
        obtain ⟨⟨y, -, h1⟩, h2, -⟩ := hfP a ha
        rw [apply_eq_of_mem (isFunction_of_isFunc hff) hae] at h1 h2
        exact ⟨y, h1, h2⟩
    refine ⟨x, hx, fun p hp ↦ ?_⟩
    obtain ⟨q, hq, y, hy, hyq⟩ := exists_pureAt hK hU hs hp
    obtain ⟨a, ha, c, hc, hcq, hca⟩ := hAm q (ZFSet.mem_sep.mpr ⟨hq.mem_left, _, hRB (q := q) hy,
      ⟨y, (entry_iff.mp hy).2.1, rfl⟩, hy, hyq⟩)
    obtain ⟨-, -, hpa⟩ := hfP a ha
    obtain ⟨hxy, hyx⟩ := hxf a _ (pair_apply_mem (isFunction_of_isFunc hff)
      ((dom_eq_of_isFunc hff).symm ▸ ha))
    have tr {q' e' : ZFSet.{u}} (h1 : P.Le q' c) (h2 : EntryLe M.carrier P.P P.le K q' e'
        (ZFSet.pair s x)) : EntryLe M.carrier P.P P.le K q' e' (apply f a) :=
      h2.trans' h1.mem_left (hxy.mono (h1.trans hca))
    refine ⟨c, hcq.trans hq, hpa.imp (fun h q' e' h1 he' h2 ↦ ?_) fun h q' e' r e₁ h1 he' h2 h3 h4
      h5 ↦ h q' h1.mem_left e' he'.mem r h4.mem_right e₁ h5.2.2.1.mem (h1.trans hca) (tr h1 h2)
        h3 h4 h5⟩
    obtain ⟨q'', -, e'', -, r, -, e₁, -, h3, h4, h5, h6, h7⟩ := h q' h1.mem_left e' he'.mem
      (h1.trans hca) (tr h1 h2)
    exact ⟨q'', e'', r, e₁, h3, h4.2.1, h4, h5, h6, h7⟩

end TopologyByExample.EightModels.Trees
