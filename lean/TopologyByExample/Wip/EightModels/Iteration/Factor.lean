/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Wip.EightModels.Iteration.Recipe
public import TopologyByExample.Wip.EightModels.Trees.GenericReal
import TopologyByExample.Forcing.Examples.SuslinNSVModel
import TopologyByExample.Wip.EightModels.Iteration.Steps

/-!
# Intermediate extensions of the iteration

Let `G` be generic for a stage `k` of the iteration. For `j ∈ k` above the base the conditions of
`G` with stages in `j` form a generic filter for the stage `j`. If the iterand at `j` consists of
trees guided by an ultrafilter of the extension by the stage `j`, then `G` gives a generic filter
for the poset of these trees.

* `isGeneric_cutGen`: the generic filter of an earlier stage.
* `treeGen`, `isGeneric_treeGen`: the generic filter for the poset of trees at a stage.
* `extend_cut_subset`, `extend_tree_subset`: these extensions are contained in the last one.

The construction follows the notes on eight models with a small category cover in pull request 1717
of this repository, written by Codex (OpenAI's AI model) under the direction of David R. MacIver.

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver.
-/

public section

universe u

namespace TopologyByExample.Forcing.EightModels

open TransitiveModel TopologyByExample.EightModels.Trees Hechler IndependentSplitting
  Avoid Tower

variable {N : CTM.{u}} {D : GuideData N.carrier} {P Q : ForcingPoset N.carrier}
  {G : Set ZFSet.{u}} {j k p K : ZFSet.{u}}

/-- The conditions in `G` with stages in `j`. -/
@[expose] def cutGen (G : Set ZFSet.{u}) (j : ZFSet.{u}) : Set ZFSet.{u} := {p ∈ G | dom p ⊆ j}

theorem restrict_mem_cutGen (hk : D.Cut k) (hj : j ∈ k) (hP : D.IsStage k P)
    (hG : IsGeneric P G) (hg : D.Good k) (hp : p ∈ G) : restrict p j ∈ cutGen G j := by
  have hjc := hk.of_mem hj
  have hp' := hP.P_eq ▸ hG.subset hp
  have hr := D.restrict_mem_conds (D.mem_conds.mp hp').1 hjc.mem
  have hrk := D.conds_mono (hk.ord.isTransitive _ hj) hr
  exact ⟨hG.upward hp (hP.P_eq ▸ hrk) ((hP.le_iff _ _).mpr ⟨hp', hrk,
    (hg.refl hk hp').of_subset restrict_subset⟩), (D.mem_conds.mp hr).2⟩

/-- **The generic filter of an earlier stage.** -/
theorem isGeneric_cutGen (hk : D.Cut k) (hj : j ∈ k) (hb : D.b ⊆ j) (hg : D.Good k)
    (hP : D.IsStage k P) (hQ : D.IsStage j Q) (hG : IsGeneric P G) :
    IsGeneric Q (cutGen G j) := by
  have hjc := hk.of_mem hj
  have hjk := hk.ord.isTransitive _ hj
  have hGk {p : ZFSet.{u}} (hp : p ∈ G) : p ∈ D.conds k := hP.P_eq ▸ hG.subset hp
  have hsub {p : ZFSet.{u}} (hp : p ∈ cutGen G j) : p ∈ D.conds j :=
    D.mem_conds.mpr ⟨(D.mem_conds.mp (hGk hp.1)).1, hp.2⟩
  have hres {p : ZFSet.{u}} (hp : p ∈ G) := restrict_mem_cutGen hk hj hP hG hg hp
  have hup {p q : ZFSet.{u}} (hp : p ∈ cutGen G j) (hq : q ∈ Q.P) (h : Q.Le p q) :
      q ∈ cutGen G j := by
    rw [hQ.P_eq] at hq
    have hqk := D.conds_mono hjk hq
    exact ⟨hG.upward hp.1 (hP.P_eq ▸ hqk) ((hP.le_iff _ _).mpr ⟨hGk hp.1, hqk,
      ((hQ.le_iff _ _).mp h).2.2⟩), (D.mem_conds.mp hq).2⟩
  refine ⟨⟨fun p hp ↦ hQ.P_eq ▸ hsub hp, ?_, fun p q hp hq h ↦ hup hp hq h, ?_⟩, ?_⟩
  · have h := hres hG.one_mem
    exact hup h Q.one_mem_P (Q.le_one _ (hQ.P_eq ▸ hsub h))
  · intro p q hp hq
    obtain ⟨r, hr, h1, h2⟩ := hG.directed hp.1 hq.1
    have h {p : ZFSet.{u}} (hp : p ∈ cutGen G j) (h : P.Le r p) : Q.Le (restrict r j) p := by
      have h3 := ((hP.le_iff _ _).mp h).2.2.restrict hjc.ord
      rw [restrict_eq_self' (D.mem_conds.mp (hsub hp)).1.isFunction hp.2] at h3
      exact (hQ.le_iff _ _).mpr ⟨hsub (hres hr), hsub hp, h3⟩
    exact ⟨_, hres hr, h hp h1, h hq h2⟩
  · intro Δ hΔ hd
    have hCM := D.conds_mem hk.mem
    have hjM := hjc.mem
    obtain ⟨q, hq, h⟩ := hG.meets_dense (ZFSet.sep (fun q ↦ restrict q j ∈ Δ) (D.conds k))
      (sep_mem_of_definable (by zfdef) hCM) (fun q hq ↦ by
        rw [hP.P_eq] at hq
        obtain ⟨d, hdΔ, hdq⟩ := hd (restrict q j)
          (hQ.P_eq ▸ D.restrict_mem_conds (D.mem_conds.mp hq).1 hjM)
        obtain ⟨hdj, -, h3⟩ := (hQ.le_iff _ _).mp hdq
        obtain ⟨h4, h5, -, h6⟩ := hg.attach hk hb hjk hjM hjc.ord hq hdj h3
        exact ⟨_, ZFSet.mem_sep.mpr ⟨h4, h5.symm ▸ hdΔ⟩, (hP.le_iff _ _).mpr ⟨h4, hq, h6⟩⟩)
    exact ⟨_, hres hq, (ZFSet.mem_sep.mp h).2⟩

/-- The extension by an earlier stage is contained in the extension by a later one. -/
theorem extend_cut_subset (hk : D.Cut k) (hj : j ∈ k) (hG : IsGeneric P G)
    (hQG : IsGeneric Q (cutGen G j)) :
    (N.extend Q hQG).carrier ⊆ (N.extend P hG).carrier := by
  have hsub : N.carrier ⊆ (N.extend P hG).carrier := subset_genericExtension _ hG.one_mem
  have hS : genericSet P G ∈ (N.extend P hG).carrier :=
    genericSet_mem_genericExtension _ hG.toIsFilter
  have hQM := hsub Q.P_mem
  have hjM := hsub (hk.of_mem hj).mem
  refine genericExtension_subset_of_mem _ hQG.subset hsub ?_
  have h : ZFSet.sep (fun p ↦ p ∈ genericSet P G ∧ dom p ⊆ j) Q.P ∈ (N.extend P hG).carrier :=
    sep_mem_of_definable (by zfdef) hQM
  convert h using 1
  ext p
  rw [mem_genericSet hQG.subset, ZFSet.mem_sep, mem_genericSet hG.subset]
  exact ⟨fun h ↦ ⟨hQG.subset h, h⟩, fun h ↦ h.2⟩

/-- The conditions of the poset of trees which are weaker than the value at `j` of a condition
in `G`. Here `W` is the extension by the stage `j`, and `U` is the ultrafilter. -/
@[expose] def treeGen (W : Set ZFSet.{u}) [TransitiveModel W] (U : ZFSet.{u})
    (G : Set ZFSet.{u}) (j : ZFSet.{u}) : Set ZFSet.{u} :=
  {z | ∃ s ∈ FS.{u}, ∃ φ ∈ dual W U, z = ZFSet.pair s φ ∧ ∃ p ∈ G, ∃ s' x',
    ZFSet.pair j (ZFSet.pair s' x') ∈ p ∧ ALe s' (evA (cutGen G j) x') s φ}

section Tree

variable (hk : D.Cut k) (hj : j ∈ k) (hb : D.b ⊆ j) (hg : D.Good k) (hP : D.IsStage k P)
  (hQ : D.IsStage j Q) (hK : NamesUltrafilter Q K)
  (hE : ∀ x, D.Ent j x ↔ Entry N.carrier Q.P Q.le K x)
  (hR : ∀ p x' x, D.Rel j p x' x ↔ EntryLe N.carrier Q.P Q.le K p x' x)
  (hguide : ∀ g x, D.Ent j (ZFSet.pair g x) → {ZFSet.pair j g} ∈ D.T)
  (hG : IsGeneric P G) (hQG : IsGeneric Q (cutGen G j))

include hk hj hb hg hP hQ hK hE hR hguide hG in
/-- **The generic filter for the poset of trees at a stage.** -/
theorem isGeneric_treeGen : IsGeneric (treePoset (N.extend Q hQG).carrier (hK.2 _ hQG))
    (treeGen (N.extend Q hQG).carrier (family N Q hQG K) G j) := by
  have hU := hK.2 _ hQG
  have hjc := hk.of_mem hj
  have hjκ := hk.subset hj
  have hGk {p : ZFSet.{u}} (hp : p ∈ G) : p ∈ D.conds k := hP.P_eq ▸ hG.subset hp
  have hent {p s x : ZFSet.{u}} (hp : p ∈ D.conds k) (h : ZFSet.pair j (ZFSet.pair s x) ∈ p) :
      Entry N.carrier Q.P Q.le K (ZFSet.pair s x) :=
    (hE _).mp ((D.mem_conds.mp hp).1.pair_entry h)
  have hS {s x : ZFSet.{u}} (h : Entry N.carrier Q.P Q.le K (ZFSet.pair s x)) :
      s ∈ FS.{u} ∧ evA (cutGen G j) x ∈ dual (N.extend Q hQG).carrier (family N Q hQG K) :=
    ⟨(entry_iff.mp h).1, h.evA_mem hK hQG⟩
  -- The value of a stronger condition is stronger.
  have hval {p r s x : ZFSet.{u}} (hr : r ∈ G) (hp : p ∈ G) (h : P.Le r p)
      (hx : ZFSet.pair j (ZFSet.pair s x) ∈ p) : ∃ s' x', ZFSet.pair j (ZFSet.pair s' x') ∈ r ∧
        ALe s' (evA (cutGen G j) x') s (evA (cutGen G j) x) := by
    obtain ⟨e, he, h1⟩ := ((hP.le_iff _ _).mp h).2.2 j _ hx
    have he' := (hE _).mp ((D.mem_conds.mp (hGk hr)).1.pair_entry he)
    obtain ⟨s', -, x', -, -, rfl⟩ := he'.exists_eq
    exact ⟨s', x', he, ((hR _ _ _).mp h1).ale hQG (restrict_mem_cutGen hk hj hP hG hg hr)⟩
  have hmeet : ∀ Δ ∈ (N.extend Q hQG).carrier,
      (treePoset (N.extend Q hQG).carrier hU).IsDense Δ →
        ∃ p ∈ G, ∃ s x, ZFSet.pair j (ZFSet.pair s x) ∈ p ∧
          ZFSet.pair s (evA (cutGen G j) x) ∈ Δ := by
    intro Δ hΔ hd
    have hsub : N.carrier ⊆ (N.extend Q hQG).carrier := subset_genericExtension _ hQG.one_mem
    have hγ : genericSet Q (cutGen G j) ∈ (N.extend Q hQG).carrier :=
      genericSet_mem_genericExtension _ hQG.toIsFilter
    have hEN := D.E_mem
    have hjN := hjc.mem
    have hRE := ran_mem hEN
    have hRE' := hsub hRE
    have hF : FS.{u} ∈ (N.extend Q hQG).carrier := FS_mem
    have hw : ZFSet.omega.{u} ∈ (N.extend Q hQG).carrier := omega_mem
    have hFw := prod_mem hF hw
    have hX : ZFSet.sep (fun e ↦ ∃ z ∈ Δ, ∃ s ∈ FS.{u}, ∃ φ ∈ (N.extend Q hQG).carrier,
        z = ZFSet.pair s φ ∧ ∃ x ∈ (N.extend Q hQG).carrier, e = ZFSet.pair s x ∧
          (∀ w ∈ φ, w ∈ ZFSet.prod FS ZFSet.omega.{u} ∧
            ∃ r ∈ genericSet Q (cutGen G j), ZFSet.pair w r ∈ x) ∧
          ∀ w ∈ ZFSet.prod FS ZFSet.omega.{u}, ∀ r ∈ genericSet Q (cutGen G j),
            ZFSet.pair w r ∈ x → w ∈ φ) (ran D.E) ∈ (N.extend Q hQG).carrier :=
      sep_mem_of_definable (by zfdef) hRE'
    have hXm {s x : ZFSet.{u}} (h : Entry N.carrier Q.P Q.le K (ZFSet.pair s x)) :
        ZFSet.pair s x ∈ ZFSet.sep (fun e ↦ ∃ z ∈ Δ, ∃ s ∈ FS.{u},
          ∃ φ ∈ (N.extend Q hQG).carrier, z = ZFSet.pair s φ ∧
          ∃ x ∈ (N.extend Q hQG).carrier, e = ZFSet.pair s x ∧
          (∀ w ∈ φ, w ∈ ZFSet.prod FS ZFSet.omega.{u} ∧
            ∃ r ∈ genericSet Q (cutGen G j), ZFSet.pair w r ∈ x) ∧
          ∀ w ∈ ZFSet.prod FS ZFSet.omega.{u}, ∀ r ∈ genericSet Q (cutGen G j),
            ZFSet.pair w r ∈ x → w ∈ φ) (ran D.E) ↔
          ZFSet.pair s (evA (cutGen G j) x) ∈ Δ := by
      rw [ZFSet.mem_sep]
      constructor
      · rintro ⟨-, z, hz, s', -, φ, -, rfl, x', -, he, h1, h2⟩
        obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp he
        have : evA (cutGen G j) x = φ := by
          ext w
          refine mem_ev.trans ⟨fun ⟨hw, r, hr, h3⟩ ↦
            h2 w hw r ((mem_genericSet hQG.subset).mpr hr) h3, fun hw ↦ ?_⟩
          obtain ⟨h3, r, hr, h4⟩ := h1 w hw
          exact ⟨h3, r, (mem_genericSet hQG.subset).mp hr, h4⟩
        exact this ▸ hz
      · intro hz
        have hx := (entry_iff.mp h).2.1
        refine ⟨mem_ran.mpr ⟨j, (hE _).mpr h⟩, _, hz, s, (hS h).1, _, (mem_dual.mp (hS h).2).1,
          rfl, x, hsub hx, rfl, fun w hw ↦ ?_, fun w hw r hr h3 ↦
            mem_ev.mpr ⟨hw, r, (mem_genericSet hQG.subset).mp hr, h3⟩⟩
        obtain ⟨h3, r, hr, h4⟩ := mem_ev.mp hw
        exact ⟨h3, r, (mem_genericSet hQG.subset).mpr hr, h4⟩
    obtain ⟨a, ha, -, hae⟩ := exists_ev_eq hQG hRE hX ZFSet.sep_subset
    have haX {s x : ZFSet.{u}} (h : Entry N.carrier Q.P Q.le K (ZFSet.pair s x)) :
        (∃ r ∈ cutGen G j, ZFSet.pair (ZFSet.pair s x) r ∈ a) ↔
          ZFSet.pair s (evA (cutGen G j) x) ∈ Δ := by
      rw [← hXm h, ← hae, mem_ev]
      exact ⟨fun h' ↦ ⟨mem_ran.mpr ⟨j, (hE _).mpr h⟩, h'⟩, fun h' ↦ h'.2⟩
    have hle := definable_le Q
    rcases generic_dichotomy hG (R := fun p ↦ ∃ e ∈ ran D.E, ZFSet.pair j e ∈ p ∧ ∃ r ∈ Q.P,
        ZFSet.pair e r ∈ a ∧ Q.Le (restrict p j) r) (by
          have := Q.P_mem
          zfdef [hle]) with ⟨p, hp, e, -, hep, r, hr, h1, h2⟩ | ⟨q, hq, h1⟩
    · have he := (hE _).mp ((D.mem_conds.mp (hGk hp)).1.pair_entry hep)
      obtain ⟨s, -, x, -, -, rfl⟩ := he.exists_eq
      exact ⟨p, hp, s, x, hep, (haX he).mp
        ⟨r, hQG.upward (restrict_mem_cutGen hk hj hP hG hg hp) hr h2, h1⟩⟩
    · exfalso
      have hqk := hGk hq
      have hq' := D.mem_conds.mp hqk
      have hqj := restrict_mem_cutGen hk hj hP hG hg hq
      -- An entry with value in the dense set, below the value of `q`.
      obtain ⟨t, x', p₀, hp₀, he, h2, h3⟩ : ∃ t x', ∃ p₀ ∈ cutGen G j,
          Entry N.carrier Q.P Q.le K (ZFSet.pair t x') ∧
          ZFSet.pair t (evA (cutGen G j) x') ∈ Δ ∧ ∀ e, ZFSet.pair j e ∈ q →
            EntryLe N.carrier Q.P Q.le K p₀ (ZFSet.pair t x') e := by
        by_cases hd' : ∃ e, ZFSet.pair j e ∈ q
        · obtain ⟨e, he⟩ := hd'
          have he' := (hE _).mp (hq'.1.pair_entry he)
          obtain ⟨s, hs, x, -, -, rfl⟩ := he'.exists_eq
          obtain ⟨d, hdΔ, hds⟩ := hd (ZFSet.pair s (evA (cutGen G j) x))
            (pair_mem_treePoset.mpr (hS he'))
          obtain ⟨t, ht, χ, hχ, rfl, hle'⟩ := exists_of_le hds
          obtain ⟨x', hx', rfl⟩ := exists_entry_eq hK hQG ht hχ
          obtain ⟨p₀, hp₀, h2⟩ := exists_entryLe hQG hx' he' hle'
          exact ⟨t, x', p₀, hp₀, hx', hdΔ, fun e₁ he₁ ↦
            hq'.1.isFunction.2 _ _ _ he he₁ ▸ h2⟩
        · obtain ⟨d, hdΔ, hd₁⟩ := hd _ (treePoset (N.extend Q hQG).carrier hU).one_mem_P
          obtain ⟨t, ht, χ, hχ, rfl, -⟩ := exists_of_le (s := ∅) (φ := ∅) hd₁
          obtain ⟨x', hx', rfl⟩ := exists_entry_eq hK hQG ht hχ
          exact ⟨t, x', _, hQG.one_mem, hx', hdΔ, fun e he ↦ (hd' ⟨e, he⟩).elim⟩
      obtain ⟨r, hr, hra⟩ := (haX he).mpr h2
      obtain ⟨p₁, hp₁, h4, h5⟩ := hQG.directed hp₀ hr
      obtain ⟨p₂, hp₂, h6, h7⟩ := hQG.directed hp₁ hqj
      have hp₂j : p₂ ∈ D.conds j := hQ.P_eq ▸ hQG.subset hp₂
      have hEj := (hE _).mpr he
      obtain ⟨c, hc, hcr, hcj, -⟩ := GuideData.glue_single hb hjκ hp₂j hEj (hguide _ _ hEj)
        (ZFSet.mem_singleton.mpr rfl)
      have hsk : insert j j ⊆ k := fun a ha ↦
        (ZFSet.mem_insert_iff.mp ha).elim (· ▸ hj) (hk.ord.isTransitive _ hj ·)
      have hsM : insert j j ∈ N.carrier := insert_mem hjN hjN
      have hso : ZFSet.IsOrdinal (insert j j) := ZFSet.isOrdinal_succ hjc.ord
      have hcq : D.Le c (restrict q (insert j j)) := by
        intro i e hie
        obtain ⟨hie, hi⟩ := pair_mem_restrict.mp hie
        rcases ZFSet.mem_insert_iff.mp hi with hi | hi
        · rw [hi] at hie ⊢
          refine ⟨_, hcj, (hR _ _ _).mpr ?_⟩
          rw [hcr]
          exact (h3 e hie).mono (Q.le_trans h6 h4)
        · obtain ⟨e', he', h8⟩ := ((hQ.le_iff _ _).mp h7).2.2 i e
            (pair_mem_restrict.mpr ⟨hie, hi⟩)
          rw [← hcr] at he' h8
          rw [restrict_restrict' (hjc.ord.isTransitive _ hi)] at h8
          exact ⟨e', (pair_mem_restrict.mp he').1, h8⟩
      obtain ⟨h8, h9, -, h10⟩ := hg.attach hk
        (hb.trans fun _ h ↦ ZFSet.mem_insert_of_mem _ h) hsk hsM hso hqk hc hcq
      refine h1 _ ((hP.le_iff _ _).mpr ⟨h8, hqk, h10⟩) ⟨_, mem_ran.mpr ⟨j, hEj⟩,
        restrict_subset (h9.symm ▸ hcj), r, hQG.subset hr, hra, ?_⟩
      rw [← restrict_restrict' (fun _ h ↦ ZFSet.mem_insert_of_mem _ h : j ⊆ insert j j), h9, hcr]
      exact Q.le_trans h6 h5
  refine ⟨⟨?_, ?_, ?_, ?_⟩, ?_⟩
  · rintro z ⟨s, hs, φ, hφ, rfl, -⟩
    exact pair_mem_treePoset.mpr ⟨hs, hφ⟩
  · obtain ⟨p, hp, s, x, h1, -⟩ := hmeet _ (treePoset (N.extend Q hQG).carrier hU).P_mem
      (fun q hq ↦ ⟨q, hq, (treePoset (N.extend Q hQG).carrier hU).le_refl q hq⟩)
    have h2 := hS (hent (hGk hp) h1)
    exact ⟨∅, empty_mem_finSeqs_omega, ∅, empty_mem_dual hU, rfl, p, hp, s, x, h1,
      ZFSet.empty_subset _, ZFSet.empty_subset _, fun _ _ _ _ _ _ ↦ ZFSet.notMem_empty _⟩
  · rintro z w ⟨s, hs, φ, hφ, rfl, p, hp, s', x', h1, h2⟩ hw h3
    obtain ⟨t, ht, ψ, hψ, rfl⟩ := exists_of_mem_treePoset hw
    exact ⟨t, ht, ψ, hψ, rfl, p, hp, s', x', h1,
      h2.trans (treePoset_le_iff.mp h3).2.2 (hS (hent (hGk hp) h1)).1 hs⟩
  · rintro z w ⟨s, hs, φ, hφ, rfl, p, hp, s₁, x₁, h1, h2⟩ ⟨t, ht, ψ, hψ, rfl, q, hq, s₂, x₂, h3, h4⟩
    obtain ⟨r, hr, h5, h6⟩ := hG.directed hp hq
    obtain ⟨s', x', h7, h8⟩ := hval hr hp h5 h1
    obtain ⟨s'', x'', h7', h9⟩ := hval hr hq h6 h3
    obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp ((D.mem_conds.mp (hGk hr)).1.isFunction.2 _ _ _ h7' h7)
    have h10 := hS (hent (hGk hr) h7)
    exact ⟨_, ⟨_, h10.1, _, h10.2, rfl, r, hr, _, _, h7, .refl⟩,
      treePoset_le_iff.mpr ⟨h10, ⟨hs, hφ⟩, h8.trans h2 h10.1 (hS (hent (hGk hp) h1)).1⟩,
      treePoset_le_iff.mpr ⟨h10, ⟨ht, hψ⟩, h9.trans h4 h10.1 (hS (hent (hGk hq) h3)).1⟩⟩
  · intro Δ hΔ hd
    obtain ⟨p, hp, s, x, h1, h2⟩ := hmeet Δ hΔ hd
    have h3 := hS (hent (hGk hp) h1)
    exact ⟨_, ⟨s, h3.1, _, h3.2, rfl, p, hp, s, x, h1, .refl⟩, h2⟩

include hk hj in
/-- The extension by the trees at the stage `j` is contained in the extension by a later stage. -/
theorem extend_tree_subset
    (hT : IsGeneric (treePoset (N.extend Q hQG).carrier (hK.2 _ hQG))
      (treeGen (N.extend Q hQG).carrier (family N Q hQG K) G j)) :
    ((N.extend Q hQG).extend _ hT).carrier ⊆ (N.extend P hG).carrier := by
  have hsub := extend_cut_subset hk hj hG hQG
  have hsub₀ : N.carrier ⊆ (N.extend P hG).carrier := subset_genericExtension _ hG.one_mem
  have hS : genericSet P G ∈ (N.extend P hG).carrier :=
    genericSet_mem_genericExtension _ hG.toIsFilter
  have hPM' := P.P_mem
  have hjM := hsub₀ (hk.of_mem hj).mem
  have hPM := hsub (dual_mem (N := (N.extend Q hQG).carrier) (hK.2 _ hQG).mem)
  have hF : FS.{u} ∈ (N.extend P hG).carrier := FS_mem
  have hw : ZFSet.omega.{u} ∈ (N.extend P hG).carrier := omega_mem
  have hFw := prod_mem hF hw
  refine genericExtension_subset_of_mem _ hT.subset hsub ?_
  have hγ := hsub (genericSet_mem_genericExtension Q hQG.toIsFilter)
  have hsn := definable_snoc (N := (N.extend P hG).carrier)
  have h : ZFSet.sep (fun z ↦ ∃ s ∈ FS.{u},
      ∃ φ ∈ dual (N.extend Q hQG).carrier (family N Q hQG K), z = ZFSet.pair s φ ∧
        ∃ p ∈ genericSet P G, ∃ s' ∈ (N.extend P hG).carrier, ∃ x' ∈ (N.extend P hG).carrier,
          ZFSet.pair j (ZFSet.pair s' x') ∈ p ∧ ∃ A ∈ (N.extend P hG).carrier,
            ((∀ w ∈ A, w ∈ ZFSet.prod FS ZFSet.omega.{u} ∧
              ∃ r ∈ genericSet Q (cutGen G j), ZFSet.pair w r ∈ x') ∧
            ∀ w ∈ ZFSet.prod FS ZFSet.omega.{u}, ∀ r ∈ genericSet Q (cutGen G j),
              ZFSet.pair w r ∈ x' → w ∈ A) ∧ s ⊆ s' ∧ φ ⊆ A ∧ ∀ u ∈ FS.{u},
                ∀ k ∈ ZFSet.omega.{u}, s ⊆ u → snoc u k ⊆ s' → ZFSet.pair u k ∉ φ)
      (ZFSet.prod FS (dual (N.extend Q hQG).carrier (family N Q hQG K))) ∈
        (N.extend P hG).carrier := by
    refine sep_mem_of_definable ?_ (prod_mem hF hPM)
    zfdef [hsn]
    exact fun a ha b hb ↦ snoc_mem ha hb
  convert h using 1
  ext z
  rw [mem_genericSet hT.subset, ZFSet.mem_sep]
  constructor
  · rintro ⟨s, hs, φ, hφ, rfl, p, hp, s', x', h1, h2⟩
    have hm := of_pair_mem (of_pair_mem (trans (trans hPM' (hG.subset hp)) h1)).2
    refine ⟨ZFSet.pair_mem_prod.mpr ⟨hs, hφ⟩, s, hs, φ, hφ, rfl, p,
      (mem_genericSet hG.subset).mpr hp, s', hsub₀ hm.1, x', hsub₀ hm.2, h1,
      evA (cutGen G j) x', hsub (ev_mem hQG (prod_mem FS_mem omega_mem) hm.2),
      ⟨fun w hw ↦ ?_, fun w hw r hr h3 ↦
        mem_ev.mpr ⟨hw, r, (mem_genericSet hQG.subset).mp hr, h3⟩⟩, h2⟩
    obtain ⟨h3, r, hr, h4⟩ := mem_ev.mp hw
    exact ⟨h3, r, (mem_genericSet hQG.subset).mpr hr, h4⟩
  · rintro ⟨-, s, hs, φ, hφ, rfl, p, hp, s', -, x', -, h1, A, -, ⟨h2, h3⟩, h4⟩
    refine ⟨s, hs, φ, hφ, rfl, p, (mem_genericSet hG.subset).mp hp, s', x', h1, ?_⟩
    have : evA (cutGen G j) x' = A := by
      ext w
      refine mem_ev.trans ⟨fun ⟨hw, r, hr, h5⟩ ↦
        h3 w hw r ((mem_genericSet hQG.subset).mpr hr) h5, fun hw ↦ ?_⟩
      obtain ⟨h5, r, hr, h6⟩ := h2 w hw
      exact ⟨h5, r, (mem_genericSet hQG.subset).mp hr, h6⟩
    exact this ▸ h4

end Tree

end TopologyByExample.Forcing.EightModels

end
