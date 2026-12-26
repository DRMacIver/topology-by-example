/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Wip.EightModels.Trees.Rank
import TopologyByExample.Forcing.SouslinExtension.Basic

/-!
# Names for trees guided by an ultrafilter

Let `P` be a poset in a countable transitive model. A set `x` of pairs `(w, p)`, where `p` is a
condition, names the set `ev G X x` of all `w` in `X` which are paired in `x` with a member of the
generic filter `G`. Every subset of `X` in the extension has such a name. A set `K` of pairs
`(a, p)` names the family `family M P G K` of the sets of natural numbers named by those `a` which
are paired in `K` with a member of `G`.

Let `K` name an ultrafilter. We describe the names for conditions of the poset of trees guided by
this ultrafilter, and the relation that a condition of `P` forces one of them to be stronger than
another one. Both are given by formulas about the model, so they are definable there with `P`, its
order and `K` as parameters.

The poset is taken from notes in this repository written by Codex (OpenAI's AI model) under the
direction of David R. MacIver.

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver.
-/

public section

universe u

namespace TopologyByExample.EightModels.Trees

open Forcing TransitiveModel Hechler Avoid Tower IndependentSplitting

/-! ### Names for subsets -/

section Eval

variable {M : CTM.{u}} {P : ForcingPoset M.carrier} {G : Set ZFSet.{u}}
  {K X Y a p q r s s' t w x x' y e e' : ZFSet.{u}}

/-- The subset of `X` named by `x`. -/
@[expose] noncomputable def ev (G : Set ZFSet.{u}) (X x : ZFSet.{u}) : ZFSet.{u} :=
  open Classical in ZFSet.sep (fun w ↦ ∃ r ∈ G, ZFSet.pair w r ∈ x) X

theorem mem_ev : w ∈ ev G X x ↔ w ∈ X ∧ ∃ r ∈ G, ZFSet.pair w r ∈ x := ZFSet.mem_sep

theorem ev_subset : ev G X x ⊆ X := ZFSet.sep_subset

/-- The union of two names is a name for the union. -/
theorem ev_union : ev G X (x ∪ y) = ev G X x ∪ ev G X y := by
  ext w
  simp only [mem_ev, ZFSet.mem_union]
  constructor
  · rintro ⟨hw, r, hr, h | h⟩
    exacts [.inl ⟨hw, r, hr, h⟩, .inr ⟨hw, r, hr, h⟩]
  · rintro (⟨hw, r, hr, h⟩ | ⟨hw, r, hr, h⟩)
    exacts [⟨hw, r, hr, .inl h⟩, ⟨hw, r, hr, .inr h⟩]

/-- Named sets belong to the extension. -/
theorem ev_mem (hG : IsGeneric P G) (hX : X ∈ M.carrier) (hx : x ∈ M.carrier) :
    ev G X x ∈ (M.extend P hG).carrier := by
  have hsub : M.carrier ⊆ (M.extend P hG).carrier := subset_genericExtension _ hG.one_mem
  have hK : genericSet P G ∈ (M.extend P hG).carrier :=
    genericSet_mem_genericExtension _ hG.toIsFilter
  have hx' := hsub hx
  have h : ZFSet.sep (fun w ↦ ∃ r ∈ genericSet P G, ZFSet.pair w r ∈ x) X ∈
      (M.extend P hG).carrier := sep_mem_of_definable (by zfdef) (hsub hX)
  convert h using 1
  ext w
  rw [mem_ev, ZFSet.mem_sep]
  exact and_congr_right fun _ ↦ exists_congr fun r ↦
    and_congr_left fun _ ↦ (mem_genericSet hG.subset).symm

/-- Every subset of `X` in the extension has a name. -/
theorem exists_ev_eq (hG : IsGeneric P G) (hX : X ∈ M.carrier) (hY : Y ∈ (M.extend P hG).carrier)
    (hYX : Y ⊆ X) : ∃ x ∈ M.carrier, x ⊆ ZFSet.prod X P.P ∧ ev G X x = Y := by
  obtain ⟨E, hE, -, h⟩ := exists_decisions M P hG hY hX
  have hPM := P.P_mem
  refine ⟨ZFSet.pairSep (fun w p ↦ ZFSet.pair p w ∈ E) X P.P, pairSep_mem (by zfdef) hX hPM,
    pairSep_subset, ZFSet.ext fun w ↦ ?_⟩
  rw [mem_ev]
  constructor
  · rintro ⟨hw, r, hr, hwr⟩
    exact (h w hw).mpr ⟨r, hr, (pair_mem_pairSep.mp hwr).2.2⟩
  · intro hw
    obtain ⟨r, hr, hrw⟩ := (h w (hYX hw)).mp hw
    exact ⟨hYX hw, r, hr, pair_mem_pairSep.mpr ⟨hYX hw, hG.subset hr, hrw⟩⟩

/-- The generic filter contains a condition with a definable property, or it contains a condition
below which no condition has the property. -/
theorem generic_dichotomy (hG : IsGeneric P G) {R : ZFSet.{u} → Prop}
    (hR : Definable1 M.carrier R) :
    (∃ q ∈ G, R q) ∨ ∃ q ∈ G, ∀ q', P.Le q' q → ¬ R q' := by
  have hPM := P.P_mem
  have hle := definable_le P
  obtain ⟨q, hq, h⟩ := hG.meets_dense (ZFSet.sep (fun q ↦ R q ∨ ∀ q' ∈ P.P, P.Le q' q → ¬ R q')
    P.P) (sep_mem_of_definable (by zfdef [hle, hR]) hPM) fun p hp ↦ by
      by_cases h : ∃ q ∈ P.P, P.Le q p ∧ R q
      · obtain ⟨q, hq, hqp, h⟩ := h
        exact ⟨q, ZFSet.mem_sep.mpr ⟨hq, .inl h⟩, hqp⟩
      · exact ⟨p, ZFSet.mem_sep.mpr ⟨hp, .inr fun q hq hqp h' ↦ h ⟨q, hq, hqp, h'⟩⟩, .refl hp⟩
  obtain ⟨-, h | h⟩ := ZFSet.mem_sep.mp h
  exacts [.inl ⟨q, hq, h⟩, .inr ⟨q, hq, fun q' hq' ↦ h q' hq'.mem_left hq'⟩]

variable (M P) in
/-- The family of sets of natural numbers named by `K`. -/
@[expose] noncomputable def family (hG : IsGeneric P G) (K : ZFSet.{u}) : ZFSet.{u} :=
  open Classical in ZFSet.sep (fun D ↦ ∃ a r, r ∈ G ∧ ZFSet.pair a r ∈ K ∧
    D = ev G ZFSet.omega a) (powersetIn (M.extend P hG).carrier ZFSet.omega)

theorem mem_family (hG : IsGeneric P G) (hK : K ∈ M.carrier) {D : ZFSet.{u}} :
    D ∈ family M P hG K ↔ ∃ a r, r ∈ G ∧ ZFSet.pair a r ∈ K ∧ D = ev G ZFSet.omega a := by
  refine ZFSet.mem_sep.trans (and_iff_right_of_imp ?_)
  rintro ⟨a, r, -, h, rfl⟩
  have ha : a ∈ M.carrier := trans (dom_mem hK) (mem_dom.mpr ⟨r, h⟩)
  exact (mem_powersetIn omega_mem).mpr ⟨ev_mem hG omega_mem ha, ev_subset⟩

end Eval

/-! ### Entries and their order -/

/-- The set `e` is a pair of a stem and a name for an assignment such that its sections are disjoint
from members of the family named by `K`. The poset is given by its set `P` of conditions and its
order `le`. -/
@[expose] def Entry (M : Set ZFSet.{u}) (P le K e : ZFSet.{u}) : Prop :=
  ∃ s ∈ FS.{u}, ∃ x ∈ M, e = ZFSet.pair s x ∧
    (∀ z ∈ x, ∃ w ∈ ZFSet.prod FS ZFSet.omega.{u}, ∃ p ∈ P, z = ZFSet.pair w p) ∧
    ∀ u ∈ FS.{u}, ∀ p ∈ P, ∃ q ∈ P, ZFSet.pair q p ∈ le ∧ ∃ a ∈ M,
      (∃ r ∈ P, ZFSet.pair q r ∈ le ∧ ZFSet.pair a r ∈ K) ∧ ∀ k ∈ ZFSet.omega.{u}, ∀ r ∈ P,
        ∀ r' ∈ P, ZFSet.pair k r ∈ a → ZFSet.pair (ZFSet.pair u k) r' ∈ x → ∀ q' ∈ P,
          ZFSet.pair q' q ∈ le → ¬ (ZFSet.pair q' r ∈ le ∧ ZFSet.pair q' r' ∈ le)

/-- The condition `p` forces that the assignment named by `x` is contained in the one named by
`x'`. -/
@[expose] def ForcesSub (P le p x' x : ZFSet.{u}) : Prop :=
  ∀ w ∈ ZFSet.prod FS ZFSet.omega.{u}, ∀ r ∈ P, ZFSet.pair w r ∈ x → ∀ q ∈ P,
    ZFSet.pair q p ∈ le → ZFSet.pair q r ∈ le → ∃ q' ∈ P, ZFSet.pair q' q ∈ le ∧
      ∃ r' ∈ P, ZFSet.pair q' r' ∈ le ∧ ZFSet.pair w r' ∈ x'

/-- The condition `p` forces that the values of `s'` after the stem `s` are allowed by the
assignment named by `x`. -/
@[expose] def ForcesAllowed (P le p s' s x : ZFSet.{u}) : Prop :=
  ∀ u ∈ FS.{u}, ∀ k ∈ ZFSet.omega.{u}, s ⊆ u → snoc u k ⊆ s' → ∀ r ∈ P,
    ZFSet.pair (ZFSet.pair u k) r ∈ x → ∀ q ∈ P, ZFSet.pair q p ∈ le → ZFSet.pair q r ∉ le

/-- The condition `p` forces the entry `e'` to be stronger than the entry `e`. -/
@[expose] def EntryLe (M : Set ZFSet.{u}) (P le K p e' e : ZFSet.{u}) : Prop :=
  p ∈ P ∧ Entry M P le K e' ∧ Entry M P le K e ∧ ∃ s' ∈ FS.{u}, ∃ x' ∈ M, ∃ s ∈ FS.{u}, ∃ x ∈ M,
    e' = ZFSet.pair s' x' ∧ e = ZFSet.pair s x ∧ s ⊆ s' ∧ ForcesSub P le p x' x ∧
      ForcesAllowed P le p s' s x

section Definable

variable {M : Set ZFSet.{u}} [TransitiveModel M]

/-- Being an entry is definable, uniformly in the poset. -/
theorem definable_entry (P le K e : ℕ) :
    DefinablePred M fun ρ ↦ Entry M (ρ P) (ρ le) (ρ K) (ρ e) := by
  have hF : FS.{u} ∈ M := FS_mem
  have hp : ZFSet.prod FS ZFSet.omega.{u} ∈ M := prod_mem hF omega_mem
  unfold Entry
  zfdef

/-- The order of entries is definable, uniformly in the poset. -/
theorem definable_entryLe (P le K p e' e : ℕ) :
    DefinablePred M fun ρ ↦ EntryLe M (ρ P) (ρ le) (ρ K) (ρ p) (ρ e') (ρ e) := by
  have hF : FS.{u} ∈ M := FS_mem
  have hp : ZFSet.prod FS ZFSet.omega.{u} ∈ M := prod_mem hF omega_mem
  have hsn := definable_snoc (N := M)
  unfold EntryLe Entry ForcesSub ForcesAllowed
  zfdef [hsn]
  exact fun a ha b hb ↦ snoc_mem ha hb

/-- Being an entry over a fixed poset is definable. -/
theorem definable1_entry {P le K : ZFSet.{u}} (hP : P ∈ M) (hle : le ∈ M) (hK : K ∈ M) :
    Definable1 M (Entry M P le K) := by
  have hF : FS.{u} ∈ M := FS_mem
  have hp : ZFSet.prod FS ZFSet.omega.{u} ∈ M := prod_mem hF omega_mem
  unfold Entry
  zfdef

/-- The order of entries over a fixed poset is definable. -/
theorem definable3_entryLe {P le K : ZFSet.{u}} (hP : P ∈ M) (hle : le ∈ M) (hK : K ∈ M) :
    Definable3 M (EntryLe M P le K) := by
  have hF : FS.{u} ∈ M := FS_mem
  have hp : ZFSet.prod FS ZFSet.omega.{u} ∈ M := prod_mem hF omega_mem
  have hsn := definable_snoc (N := M)
  unfold EntryLe Entry ForcesSub ForcesAllowed
  zfdef [hsn]
  exact fun a ha b hb ↦ snoc_mem ha hb

end Definable

/-! ### Evaluation of entries -/

section Semantics

variable {M : CTM.{u}} {P : ForcingPoset M.carrier} {G : Set ZFSet.{u}}
  {K p q s s' x x' y e e' : ZFSet.{u}}

/-- The assignment named by `x`. -/
@[expose] noncomputable def evA (G : Set ZFSet.{u}) (x : ZFSet.{u}) : ZFSet.{u} :=
  ev G (ZFSet.prod FS ZFSet.omega) x

variable (P K) in
/-- The set `K` names an ultrafilter in all generic extensions. -/
@[expose] def NamesUltrafilter : Prop := K ∈ M.carrier ∧ ∀ (G : Set ZFSet.{u}) (hG : IsGeneric P G),
  IsUltrafilterIn (M.extend P hG).carrier (family M P hG K)

/-- If a set of numbers and a section are disjoint in the extension then this is forced. -/
theorem exists_forces_disjoint (hG : IsGeneric P G) {a u : ZFSet.{u}} (ha : a ∈ M.carrier)
    (hx : x ∈ M.carrier) (hu : u ∈ FS.{u})
    (h : ∀ k ∈ ev G ZFSet.omega a, ZFSet.pair u k ∉ evA G x) :
    ∃ q ∈ G, ∀ k ∈ ZFSet.omega.{u}, ∀ r ∈ P.P, ∀ r' ∈ P.P, ZFSet.pair k r ∈ a →
      ZFSet.pair (ZFSet.pair u k) r' ∈ x → ∀ q' ∈ P.P, P.Le q' q → ¬ (P.Le q' r ∧ P.Le q' r') := by
  have hPM := P.P_mem
  have hle := definable_le P
  have huM : u ∈ M.carrier := trans (M := M.carrier) FS_mem hu
  rcases generic_dichotomy hG (R := fun q ↦ ∃ k ∈ ZFSet.omega.{u}, ∃ r ∈ P.P, ∃ r' ∈ P.P,
    ZFSet.pair k r ∈ a ∧ ZFSet.pair (ZFSet.pair u k) r' ∈ x ∧ P.Le q r ∧ P.Le q r')
      (by zfdef [hle]) with ⟨q, hq, k, hk, r, hr, r', hr', h1, h2, h3, h4⟩ | ⟨q, hq, h'⟩
  · exact (h k (mem_ev.mpr ⟨hk, r, hG.upward hq hr h3, h1⟩)
      (mem_ev.mpr ⟨ZFSet.pair_mem_prod.mpr ⟨hu, hk⟩, r', hG.upward hq hr' h4, h2⟩)).elim
  · exact ⟨q, hq, fun k hk r hr r' hr' h1 h2 q' _ hq' h3 ↦
      h' q' hq' ⟨k, hk, r, hr, r', hr', h1, h2, h3⟩⟩

theorem entry_iff : Entry M.carrier P.P P.le K (ZFSet.pair s x) ↔ s ∈ FS.{u} ∧ x ∈ M.carrier ∧
    x ⊆ ZFSet.prod (ZFSet.prod FS ZFSet.omega) P.P ∧
    ∀ u ∈ FS.{u}, ∀ p ∈ P.P, ∃ q ∈ P.P, P.Le q p ∧ ∃ a ∈ M.carrier,
      (∃ r ∈ P.P, P.Le q r ∧ ZFSet.pair a r ∈ K) ∧ ∀ k ∈ ZFSet.omega.{u}, ∀ r ∈ P.P,
        ∀ r' ∈ P.P, ZFSet.pair k r ∈ a → ZFSet.pair (ZFSet.pair u k) r' ∈ x → ∀ q' ∈ P.P,
          P.Le q' q → ¬ (P.Le q' r ∧ P.Le q' r') := by
  constructor
  · rintro ⟨s', hs, x', hx, he, h1, h2⟩
    obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp he
    exact ⟨hs, hx, fun z hz ↦ ZFSet.mem_prod.mpr (h1 z hz), h2⟩
  · rintro ⟨hs, hx, h1, h2⟩
    exact ⟨s, hs, x, hx, rfl, fun z hz ↦ ZFSet.mem_prod.mp (h1 hz), h2⟩

/-- **Entries are names for conditions.** A pair of a stem and a name is an entry if and only if the
name gives an assignment for the ultrafilter in all generic extensions. -/
theorem entry_iff_forall (hK : NamesUltrafilter P K) :
    Entry M.carrier P.P P.le K (ZFSet.pair s x) ↔ s ∈ FS.{u} ∧ x ∈ M.carrier ∧
      x ⊆ ZFSet.prod (ZFSet.prod FS ZFSet.omega) P.P ∧ ∀ (G : Set ZFSet.{u}) (hG : IsGeneric P G),
        evA G x ∈ dual (M.extend P hG).carrier (family M P hG K) := by
  have hF : FS.{u} ∈ M.carrier := FS_mem
  have hw : ZFSet.omega.{u} ∈ M.carrier := omega_mem
  have hPM := P.P_mem
  have hle := definable_le P
  have hKM := hK.1
  refine entry_iff.trans (and_congr_right fun hs ↦ and_congr_right fun hx ↦ and_congr_right
    fun hxs ↦ ⟨fun h G hG ↦ mem_dual.mpr ⟨ev_mem hG (prod_mem hF hw) hx, ev_subset,
      fun u hu ↦ ?_⟩, fun h u hu p hp ↦ ?_⟩)
  · have huM : u ∈ M.carrier := trans hF hu
    obtain ⟨q, hq, h'⟩ := hG.meets_dense (ZFSet.sep (fun q ↦ ∃ a ∈ M.carrier,
      (∃ r ∈ P.P, P.Le q r ∧ ZFSet.pair a r ∈ K) ∧ ∀ k ∈ ZFSet.omega.{u}, ∀ r ∈ P.P,
        ∀ r' ∈ P.P, ZFSet.pair k r ∈ a → ZFSet.pair (ZFSet.pair u k) r' ∈ x → ∀ q' ∈ P.P,
          P.Le q' q → ¬ (P.Le q' r ∧ P.Le q' r')) P.P) (sep_mem_of_definable (by zfdef [hle]) hPM)
      fun p hp ↦ by
        obtain ⟨q, hq, hqp, h⟩ := h u hu p hp
        exact ⟨q, ZFSet.mem_sep.mpr ⟨hq, h⟩, hqp⟩
    obtain ⟨-, a, -, ⟨r, hr, hqr, har⟩, h'⟩ := ZFSet.mem_sep.mp h'
    refine ⟨_, (mem_family hG hKM).mpr ⟨a, r, hG.upward hq hr hqr, har, rfl⟩, fun k hk hkx ↦ ?_⟩
    obtain ⟨hk, r₁, hr₁, h1⟩ := mem_ev.mp hk
    obtain ⟨-, r₂, hr₂, h2⟩ := mem_ev.mp hkx
    obtain ⟨q₁, hq₁, h3, h4⟩ := hG.directed hr₁ hr₂
    obtain ⟨q₂, hq₂, h5, h6⟩ := hG.directed hq₁ hq
    exact h' k hk r₁ (hG.subset hr₁) r₂ (hG.subset hr₂) h1 h2 q₂ (hG.subset hq₂) h6
      ⟨h5.trans h3, h5.trans h4⟩
  · obtain ⟨G, hG, hpG⟩ := exists_generic M P hp
    obtain ⟨D, hD, hDx⟩ := (mem_dual.mp (h G hG)).2.2 u hu
    obtain ⟨a, r, hr, har, rfl⟩ := (mem_family hG hKM).mp hD
    have ha : a ∈ M.carrier := trans (dom_mem hKM) (mem_dom.mpr ⟨r, har⟩)
    obtain ⟨q, hq, h'⟩ := exists_forces_disjoint hG ha hx hu hDx
    obtain ⟨q₁, hq₁, h1, h2⟩ := hG.directed hq hr
    obtain ⟨q₂, hq₂, h3, h4⟩ := hG.directed hq₁ hpG
    exact ⟨q₂, hG.subset hq₂, h4, a, ha, ⟨r, hG.subset hr, h3.trans h2, har⟩,
      fun k hk r hr r' hr' h5 h6 q' hq' h7 ↦ h' k hk r hr r' hr' h5 h6 q' hq' (h7.trans
        (h3.trans h1))⟩

theorem entryLe_iff : EntryLe M.carrier P.P P.le K p (ZFSet.pair s' x') (ZFSet.pair s x) ↔
    p ∈ P.P ∧ Entry M.carrier P.P P.le K (ZFSet.pair s' x') ∧
      Entry M.carrier P.P P.le K (ZFSet.pair s x) ∧ s ⊆ s' ∧ ForcesSub P.P P.le p x' x ∧
        ForcesAllowed P.P P.le p s' s x := by
  refine and_congr_right fun _ ↦ and_congr_right fun h' ↦ and_congr_right fun h ↦ ⟨?_, fun h1 ↦ ?_⟩
  · rintro ⟨s₁, -, x₁, -, s₂, -, x₂, -, he, he', h⟩
    obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp he
    obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp he'
    exact h
  · obtain ⟨hs', hx', -⟩ := entry_iff.mp h'
    obtain ⟨hs, hx, -⟩ := entry_iff.mp h
    exact ⟨s', hs', x', hx', s, hs, x, hx, rfl, rfl, h1⟩

/-- Stronger conditions force the same order of entries. -/
theorem EntryLe.mono (h : EntryLe M.carrier P.P P.le K p e' e) (hq : P.Le q p) :
    EntryLe M.carrier P.P P.le K q e' e := by
  obtain ⟨-, h1, h2, s', hs', x', hx', s, hs, x, hx, he', he, hss, h3, h4⟩ := h
  exact ⟨hq.mem_left, h1, h2, s', hs', x', hx', s, hs, x, hx, he', he, hss,
    fun w hw r hr hwr q' hq' hle ↦ h3 w hw r hr hwr q' hq' (P.le_trans hle hq),
    fun u hu k hk h5 h6 r hr h7 q' hq' hle ↦ h4 u hu k hk h5 h6 r hr h7 q' hq'
      (P.le_trans hle hq)⟩

/-- **The forced order of entries holds in the extension.** -/
theorem EntryLe.ale (h : EntryLe M.carrier P.P P.le K p (ZFSet.pair s' x') (ZFSet.pair s x))
    (hG : IsGeneric P G) (hp : p ∈ G) : ALe s' (evA G x') s (evA G x) := by
  have hF : FS.{u} ∈ M.carrier := FS_mem
  have hw : ZFSet.omega.{u} ∈ M.carrier := omega_mem
  have hPM := P.P_mem
  have hle := definable_le P
  obtain ⟨-, h', h'', hss, h1, h2⟩ := entryLe_iff.mp h
  have hx' := (entry_iff.mp h').2.1
  refine ⟨hss, fun w hwx ↦ ?_, fun u hu k hk hsu hus hkx ↦ ?_⟩
  · obtain ⟨hwF, r, hr, hwr⟩ := mem_ev.mp hwx
    have hwM := trans (prod_mem hF hw) hwF
    rcases generic_dichotomy hG (R := fun q ↦ ∃ r' ∈ P.P, P.Le q r' ∧ ZFSet.pair w r' ∈ x')
      (by zfdef [hle]) with ⟨q, hq, r', hr', hqr, h3⟩ | ⟨q, hq, h3⟩
    · exact mem_ev.mpr ⟨hwF, r', hG.upward hq hr' hqr, h3⟩
    · obtain ⟨q₁, hq₁, h4, h5⟩ := hG.directed hq hr
      obtain ⟨q₂, hq₂, h6, h7⟩ := hG.directed hq₁ hp
      obtain ⟨q₃, -, h8, r', hr', h9, h10⟩ := h1 w hwF r (hG.subset hr) hwr q₂ (hG.subset hq₂) h7
        (P.le_trans h6 h5)
      exact (h3 q₃ (P.le_trans h8 (P.le_trans h6 h4)) ⟨r', hr', h9, h10⟩).elim
  · obtain ⟨-, r, hr, hkr⟩ := mem_ev.mp hkx
    obtain ⟨q, hq, h3, h4⟩ := hG.directed hp hr
    exact h2 u hu k hk hsu hus r (hG.subset hr) hkr q (hG.subset hq) h3 h4

/-- **An order of entries which holds in the extension is forced.** -/
theorem exists_entryLe (hG : IsGeneric P G)
    (h' : Entry M.carrier P.P P.le K (ZFSet.pair s' x'))
    (h : Entry M.carrier P.P P.le K (ZFSet.pair s x)) (hle' : ALe s' (evA G x') s (evA G x)) :
    ∃ p ∈ G, EntryLe M.carrier P.P P.le K p (ZFSet.pair s' x') (ZFSet.pair s x) := by
  have hF : FS.{u} ∈ M.carrier := FS_mem
  have hw : ZFSet.omega.{u} ∈ M.carrier := omega_mem
  have hFw := prod_mem hF hw
  have hPM := P.P_mem
  have hle := definable_le P
  obtain ⟨hs', hx', -⟩ := entry_iff.mp h'
  obtain ⟨hs, hx, -⟩ := entry_iff.mp h
  have hsM : s ∈ M.carrier := trans hF hs
  have hsM' : s' ∈ M.carrier := trans hF hs'
  have hsn := definable_snoc (N := M.carrier)
  obtain ⟨q₁, hq₁, h1⟩ : ∃ q ∈ G, ForcesSub P.P P.le q x' x := by
    rcases generic_dichotomy hG (R := fun q ↦ ∃ w ∈ ZFSet.prod FS ZFSet.omega.{u}, ∃ r ∈ P.P,
      ZFSet.pair w r ∈ x ∧ P.Le q r ∧ ∀ q' ∈ P.P, P.Le q' q → ∀ r' ∈ P.P, P.Le q' r' →
        ZFSet.pair w r' ∉ x') (by zfdef [hle]) with ⟨q, hq, w, hwF, r, hr, h1, h2, h3⟩ | ⟨q, hq, h1⟩
    · obtain ⟨-, r', hr', h4⟩ := mem_ev.mp (hle'.2.1 (mem_ev.mpr ⟨hwF, r, hG.upward hq hr h2, h1⟩))
      obtain ⟨q', hq', h5, h6⟩ := hG.directed hq hr'
      exact (h3 q' (hG.subset hq') h5 r' (hG.subset hr') h6 h4).elim
    · refine ⟨q, hq, fun w hwF r hr h2 q' hq' h3 h4 ↦ ?_⟩
      by_contra h5
      exact h1 q' h3 ⟨w, hwF, r, hr, h2, h4, fun q'' hq'' h6 r' hr' h7 h8 ↦
        h5 ⟨q'', hq'', h6, r', hr', h7, h8⟩⟩
  obtain ⟨q₂, hq₂, h2⟩ : ∃ q ∈ G, ForcesAllowed P.P P.le q s' s x := by
    rcases generic_dichotomy hG (R := fun q ↦ ∃ u ∈ FS.{u}, ∃ k ∈ ZFSet.omega.{u}, s ⊆ u ∧
      snoc u k ⊆ s' ∧ ∃ r ∈ P.P, ZFSet.pair (ZFSet.pair u k) r ∈ x ∧ P.Le q r)
        (by zfdef [hle, hsn]; exact fun a ha b hb ↦ snoc_mem ha hb) with
      ⟨q, hq, u, hu, k, hk, h1, h2, r, hr, h3, h4⟩ | ⟨q, hq, h1⟩
    · exact (hle'.2.2 u hu k hk h1 h2 (mem_ev.mpr ⟨ZFSet.pair_mem_prod.mpr ⟨hu, hk⟩, r,
        hG.upward hq hr h4, h3⟩)).elim
    · exact ⟨q, hq, fun u hu k hk h2 h3 r hr h4 q' _ h5 h6 ↦
        h1 q' h5 ⟨u, hu, k, hk, h2, h3, r, hr, h4, h6⟩⟩
  obtain ⟨p, hp, h3, h4⟩ := hG.directed hq₁ hq₂
  exact ⟨p, hp, entryLe_iff.mpr ⟨hG.subset hp, h', h, hle'.1,
    fun w hwF r hr hwr q hq h5 ↦ h1 w hwF r hr hwr q hq (P.le_trans h5 h3),
    fun u hu k hk h5 h6 r hr h7 q hq h8 ↦ h2 u hu k hk h5 h6 r hr h7 q hq (P.le_trans h8 h4)⟩⟩

/-- **The order of entries is the forced order.** -/
theorem entryLe_of_forall (hp : p ∈ P.P) (h' : Entry M.carrier P.P P.le K (ZFSet.pair s' x'))
    (h : Entry M.carrier P.P P.le K (ZFSet.pair s x))
    (hall : ∀ G : Set ZFSet.{u}, IsGeneric P G → p ∈ G → ALe s' (evA G x') s (evA G x)) :
    EntryLe M.carrier P.P P.le K p (ZFSet.pair s' x') (ZFSet.pair s x) := by
  have key (q : ZFSet.{u}) (hq : P.Le q p) : ∃ q', P.Le q' q ∧
      EntryLe M.carrier P.P P.le K q' (ZFSet.pair s' x') (ZFSet.pair s x) := by
    obtain ⟨G, hG, hqG⟩ := exists_generic M P hq.mem_left
    obtain ⟨r, hr, hle⟩ := exists_entryLe hG h' h (hall G hG (hG.upward hqG hp hq))
    obtain ⟨q', -, h1, h2⟩ := hG.directed hqG hr
    exact ⟨q', h1, hle.mono h2⟩
  obtain ⟨G, hG, hpG⟩ := exists_generic M P hp
  refine entryLe_iff.mpr ⟨hp, h', h, (hall G hG hpG).1, fun w hwF r hr hwr q hq h1 h2 ↦ ?_,
    fun u hu k hk h1 h2 r hr h3 q hq h4 h5 ↦ ?_⟩
  · obtain ⟨q', h3, h4⟩ := key q h1
    obtain ⟨-, -, -, -, h4, -⟩ := entryLe_iff.mp h4
    obtain ⟨q'', hq'', h5, h6⟩ := h4 w hwF r hr hwr q' h3.mem_left (P.le_refl _ h3.mem_left)
      (P.le_trans h3 h2)
    exact ⟨q'', hq'', P.le_trans h5 h3, h6⟩
  · obtain ⟨q', h6, h7⟩ := key q h4
    obtain ⟨-, -, -, -, -, h7⟩ := entryLe_iff.mp h7
    exact h7 u hu k hk h1 h2 r hr h3 q' h6.mem_left (P.le_refl _ h6.mem_left) (P.le_trans h6 h5)

end Semantics

end TopologyByExample.EightModels.Trees
