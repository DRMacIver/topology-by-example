/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Wip.EightModels.Iteration.Concrete
import TopologyByExample.Forcing.Internal.HTheta
import TopologyByExample.Forcing.Internal.Selector
import TopologyByExample.Forcing.Layer018
import TopologyByExample.Forcing.Proper.Laver
import TopologyByExample.Wip.EightModels.Iteration.Mixing

/-!
# Hereditarily countable conditions

A condition is *thin* if the names in its entries are countable, the conditions in these names have
the same property, and so on, with countably many conditions in total. We show that every condition
of the iteration of tree posets is equivalent to a thin condition with the same support: each of the
two is stronger than the other. So the thin conditions are dense.

The construction follows the notes on eight models with a small category cover in pull request 1717
of this repository, written by Codex (OpenAI's AI model) under the direction of David R. MacIver.

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver.
-/

public section

universe u

namespace TopologyByExample.Forcing.EightModels

open TransitiveModel TopologyByExample.EightModels.Trees Hechler

/-! ### Countable sets -/

section Countable

variable {M : Set ZFSet.{u}} [TransitiveModel M] {s : ZFSet.{u}}

theorem countable_ran (hs : s ∈ M) (hc : IsCountableIn M s) : IsCountableIn M (ran s) := by
  refine countable_of_rel hs (ran_mem hs) hc (R := fun z y ↦ ∃ x ∈ M, z = ZFSet.pair x y)
    (by zfdef) (fun y hy ↦ ?_) ?_
  · obtain ⟨x, hx⟩ := mem_ran.mp hy
    exact ⟨_, hx, x, (of_pair_mem (trans hs hx)).1, rfl⟩
  · rintro z - y - y' - ⟨x, -, rfl⟩ ⟨x', -, h⟩
    exact (ZFSet.pair_inj.mp h).2

theorem countable_function (hs : s ∈ M) (hf : IsFunction s) (hc : IsCountableIn M (dom s)) :
    IsCountableIn M s := by
  refine countable_of_rel (dom_mem hs) hs hc (R := fun x z ↦ ∃ y ∈ M, z = ZFSet.pair x y)
    (by zfdef) (fun z hz ↦ ?_) ?_
  · obtain ⟨x, y, rfl⟩ := hf.1 z hz
    exact ⟨x, mem_dom.mpr ⟨y, hz⟩, y, (of_pair_mem (trans hs hz)).2, rfl⟩
  · rintro x - z hz z' hz' ⟨y, -, rfl⟩ ⟨y', -, rfl⟩
    rw [hf.2 x y y' hz hz']

end Countable

/-! ### Countable names for entries -/

/-- Every name for a subset of a countable set `W` is equivalent to a countable name which uses only
conditions from a given dense set. -/
theorem exists_countable_name {M : Set ZFSet.{u}} [TransitiveModel M] {Q : ForcingPoset M}
    {W E x : ZFSet.{u}} (hQ : HasCCC M Q) (hW : W ∈ M) (hWc : IsCountableIn M W) (hE : E ∈ M)
    (hEQ : E ⊆ Q.P) (hEd : ∀ p ∈ Q.P, ∃ r ∈ E, Q.Le r p) (hx : x ∈ M) :
    ∃ x' ∈ M, IsCountableIn M x' ∧ (∀ z ∈ x', ∃ w ∈ W, ∃ r ∈ E, z = ZFSet.pair w r) ∧
      (∀ w r, ZFSet.pair w r ∈ x' → r ∈ E ∧ ∃ s ∈ Q.P, ZFSet.pair w s ∈ x ∧ Q.Le r s) ∧
      ∀ w ∈ W, ∀ r ∈ Q.P, ZFSet.pair w r ∈ x → ∀ q, Q.Le q r → ∃ t ∈ Q.P, Q.Le t q ∧
        ∃ r' ∈ E, Q.Le t r' ∧ ZFSet.pair w r' ∈ x' := by
  have hQM := Q.P_mem
  have hle := definable_le Q
  let P (w A : ZFSet.{u}) : Prop := (∀ r ∈ A, r ∈ E ∧ ∃ s ∈ Q.P, ZFSet.pair w s ∈ x ∧ Q.Le r s) ∧
    ∀ r ∈ E, (∃ s ∈ Q.P, ZFSet.pair w s ∈ x ∧ Q.Le r s) → ∃ q ∈ A, ∃ t ∈ Q.P,
      Q.Le t r ∧ Q.Le t q
  have hP : Definable2 M P := by
    unfold P
    zfdef [hle]
  obtain ⟨f, hf, hff, hfP⟩ := exists_selector_of_definable hW (antichainsIn_mem Q) hP
    fun w hw ↦ by
      have hwM := trans hW hw
      have hD : ZFSet.sep (fun r ↦ ∃ s ∈ Q.P, ZFSet.pair w s ∈ x ∧ Q.Le r s) E ∈ M :=
        sep_mem_of_definable (by zfdef [hle]) hE
      obtain ⟨A, hA, hAD, hAm⟩ := exists_max_antichain_in_subset Q hD
        (ZFSet.sep_subset.trans hEQ)
      exact ⟨A, hA, fun r hr ↦ ZFSet.mem_sep.mp (hAD hr),
        fun r hr hs ↦ hAm r (ZFSet.mem_sep.mpr ⟨hr, hs⟩)⟩
  have hfn := isFunction_of_isFunc hff
  have hfd := dom_eq_of_isFunc hff
  have hfa {w : ZFSet.{u}} (hw : w ∈ W) :
      ZFSet.pair w (apply f w) ∈ f := pair_apply_mem hfn (hfd.symm ▸ hw)
  -- the countable set of conditions which occur in the antichains
  let U := ZFSet.sUnion (ran f)
  have hU : U ∈ M := sUnion_mem (ran_mem hf)
  have hUc : IsCountableIn M U := by
    refine isCountableIn_sUnion_of_isCountableIn (ran_mem hf) (countable_ran hf
      (countable_function hf hfn (hfd.symm ▸ hWc))) fun A hA ↦ ?_
    obtain ⟨w, hw⟩ := mem_ran.mp hA
    obtain ⟨hAM, hA⟩ := (mem_antichainsIn Q).mp (ZFSet.pair_mem_prod.mp (hff.1 hw)).2
    exact hQ A hAM hA
  let x' := ZFSet.pairSep (fun w r ↦ ∃ A ∈ M, ZFSet.pair w A ∈ f ∧ r ∈ A)
    W U
  have hx'M : x' ∈ M := pairSep_mem (by zfdef) hW hU
  have hmem {w r : ZFSet.{u}} : ZFSet.pair w r ∈ x' ↔
      w ∈ W ∧ r ∈ apply f w := by
    refine pair_mem_pairSep_iff.trans ⟨?_, fun ⟨hw, hr⟩ ↦ ?_⟩
    · rintro ⟨hw, -, A, -, hA, hr⟩
      exact ⟨hw, apply_eq_of_mem hfn hA ▸ hr⟩
    · exact ⟨hw, ZFSet.mem_sUnion.mpr ⟨_, mem_ran.mpr ⟨w, hfa hw⟩, hr⟩, _,
        (of_pair_mem (trans hf (hfa hw))).2, hfa hw, hr⟩
  have hin {w r : ZFSet.{u}} (h : ZFSet.pair w r ∈ x') : r ∈ E ∧ ∃ s ∈ Q.P,
      ZFSet.pair w s ∈ x ∧ Q.Le r s := (hfP w (hmem.mp h).1).1 r (hmem.mp h).2
  refine ⟨x', hx'M, isCountableIn_of_subset hx'M (prod_mem hW hU) pairSep_subset
    (isCountableIn_prod hW hU hWc hUc), fun z hz ↦ ?_, fun _ _ ↦ hin, fun w hw r hr hwr q hqr ↦ ?_⟩
  · obtain ⟨w, hw, r, -, rfl, -⟩ := ZFSet.mem_pairSep.mp hz
    exact ⟨w, hw, r, (hin hz).1, rfl⟩
  · obtain ⟨r₁, hr₁, h1⟩ := hEd q hqr.mem_left
    obtain ⟨r₂, hr₂, t, ht, h2, h3⟩ := (hfP w hw).2 r₁ hr₁ ⟨r, hr, hwr, h1.trans hqr⟩
    exact ⟨t, ht, h2.trans h1, r₂, (hin (hmem.mpr ⟨hw, hr₂⟩)).1, h3, hmem.mpr ⟨hw, hr₂⟩⟩

/-- Every entry is equivalent to an entry whose name is countable and uses only conditions from a
given dense set. -/
theorem exists_countable_entry {M : CTM.{u}} {Q : ForcingPoset M.carrier} {K E g x : ZFSet.{u}}
    (hQ : HasCCC M.carrier Q) (hK : NamesUltrafilter Q K) (hE : E ∈ M.carrier) (hEQ : E ⊆ Q.P)
    (hEd : ∀ p ∈ Q.P, ∃ r ∈ E, Q.Le r p) (h : Entry M.carrier Q.P Q.le K (ZFSet.pair g x)) :
    ∃ x' ∈ M.carrier, IsCountableIn M.carrier x' ∧
      (∀ z ∈ x', ∃ w ∈ ZFSet.prod FS ZFSet.omega.{u}, ∃ r ∈ E, z = ZFSet.pair w r) ∧
      Entry M.carrier Q.P Q.le K (ZFSet.pair g x') ∧ ∀ p ∈ Q.P,
        EntryLe M.carrier Q.P Q.le K p (ZFSet.pair g x') (ZFSet.pair g x) ∧
        EntryLe M.carrier Q.P Q.le K p (ZFSet.pair g x) (ZFSet.pair g x') := by
  have hF : FS.{u} ∈ M.carrier := FS_mem
  have hW : ZFSet.prod FS ZFSet.omega.{u} ∈ M.carrier := prod_mem hF omega_mem
  have hWc : IsCountableIn M.carrier (ZFSet.prod FS ZFSet.omega.{u}) :=
    isCountableIn_prod hF omega_mem isCountableIn_finSeqs_omega isCountableIn_omega
  obtain ⟨hg, hx, hxs, hx'⟩ := entry_iff.mp h
  obtain ⟨x', hx'M, hx'c, hx'E, hin, hex⟩ := exists_countable_name hQ hW hWc hE hEQ hEd hx
  have hent : Entry M.carrier Q.P Q.le K (ZFSet.pair g x') := by
    refine entry_iff.mpr ⟨hg, hx'M, fun z hz ↦ ?_, fun u hu p hp ↦ ?_⟩
    · obtain ⟨w, hw, r, hr, rfl⟩ := hx'E z hz
      exact ZFSet.pair_mem_prod.mpr ⟨hw, hEQ hr⟩
    · obtain ⟨q, hq, hqp, a, ha, h1, h2⟩ := hx' u hu p hp
      refine ⟨q, hq, hqp, a, ha, h1, fun k hk r hr r' hr' h3 h4 q' hq' h5 ⟨h6, h7⟩ ↦ ?_⟩
      obtain ⟨-, s, hs, h8, h9⟩ := hin _ _ h4
      exact h2 k hk r hr s hs h3 h8 q' hq' h5 ⟨h6, h7.trans h9⟩
  have hsub (p : ZFSet.{u}) : ForcesSub Q.P Q.le p x' x := by
    intro w hw r hr hwr q hq _ hqr
    obtain ⟨t, ht, h1, r', hr', h2, h3⟩ := hex w hw r hr hwr q hqr
    exact ⟨t, ht, h1, r', hEQ hr', h2, h3⟩
  have hsub' (p : ZFSet.{u}) : ForcesSub Q.P Q.le p x x' := by
    intro w hw r hr hwr q hq _ hqr
    obtain ⟨-, s, hs, h1, h2⟩ := hin _ _ hwr
    exact ⟨q, hq, Q.le_refl q hq, s, hs, ForcingPoset.Le.trans hqr h2, h1⟩
  refine ⟨x', hx'M, hx'c, hx'E, hent, fun p hp ↦ ?_⟩
  · have hall := (entryLe_iff.mp ((isIterand_treePoset hK).refl p hp _ h)).2.2.2.2.2
    refine ⟨entryLe_iff.mpr ⟨hp, hent, h, fun _ h ↦ h, hsub p, hall⟩,
      entryLe_iff.mpr ⟨hp, h, hent, fun _ h ↦ h, hsub' p, fun u hu k hk h1 h2 r hr h3 q hq h4 h5 ↦
        ?_⟩⟩
    obtain ⟨-, s, hs, h6, h7⟩ := hin _ _ h3
    exact hall u hu k hk h1 h2 s hs h6 q hq h4 (ForcingPoset.Le.trans h5 h7)

namespace GuideData

/-! ### Thin conditions -/

section Thin

variable {M : Set ZFSet.{u}} [TransitiveModel M] (D : GuideData M) {c p q r : ZFSet.{u}}

/-- The names in the entries of the elements of `c` are countable, and the conditions in them belong
to `c`. -/
@[expose] def IsClosed (c : ZFSet.{u}) : Prop :=
  ∀ q ∈ c, D.Cond q ∧ ∀ z ∈ q, ∃ i ∈ M, ∃ e ∈ M, z = ZFSet.pair i e ∧ (i ∈ D.b ∨ ∃ g ∈ M, ∃ x ∈ M,
    e = ZFSet.pair g x ∧ IsCountableIn M x ∧ ∀ y ∈ x, ∃ w ∈ ZFSet.prod FS ZFSet.omega.{u},
      ∃ r ∈ c, y = ZFSet.pair w r)

/-- The condition `p` is hereditarily countable. -/
@[expose] def IsThin (p : ZFSet.{u}) : Prop := ∃ c ∈ M, IsCountableIn M c ∧ p ∈ c ∧ D.IsClosed c

theorem definable_isClosed : Definable1 M D.IsClosed := by
  have hF : FS.{u} ∈ M := FS_mem
  have hW : ZFSet.prod FS ZFSet.omega.{u} ∈ M := prod_mem hF omega_mem
  have hb := D.b_mem
  unfold IsClosed
  zfdef [D.definable_cond, definable1_isCountableIn]

theorem definable_isThin : Definable1 M D.IsThin := by
  unfold IsThin
  zfdef [D.definable_isClosed, definable1_isCountableIn]

/-- The thin conditions below `k`. -/
@[expose] noncomputable def thin (k : ZFSet.{u}) : ZFSet.{u} := ZFSet.sep D.IsThin (D.conds k)

theorem mem_thin {k : ZFSet.{u}} : p ∈ D.thin k ↔ p ∈ D.conds k ∧ D.IsThin p := ZFSet.mem_sep

theorem thin_mem {k : ZFSet.{u}} (hk : k ∈ M) : D.thin k ∈ M :=
  sep_mem_of_definable D.definable_isThin (D.conds_mem hk)

variable {D}

/-- Countably many thin conditions belong to one countable closed set. -/
theorem exists_isClosed {C : ZFSet.{u}} (hC : C ∈ M) (hc : IsCountableIn M C)
    (h : ∀ p ∈ C, D.IsThin p) : ∃ c ∈ M, IsCountableIn M c ∧ C ⊆ c ∧ D.IsClosed c := by
  have hP := D.conds_mem D.κ_mem
  have hB : ZFSet.sep (fun c ↦ IsCountableIn M c ∧ D.IsClosed c) (powersetIn M (D.conds D.κ)) ∈ M :=
    sep_mem_of_definable (by zfdef [D.definable_isClosed, definable1_isCountableIn])
      (powersetIn_mem hP)
  obtain ⟨F, hF, hFf, hFp⟩ := exists_selector_of_definable hC hB (P := fun p c ↦ p ∈ c)
    (by zfdef) fun p hp ↦ by
      obtain ⟨c, hc, hcc, hpc, hcl⟩ := h p hp
      exact ⟨c, ZFSet.mem_sep.mpr ⟨(mem_powersetIn hP).mpr ⟨hc, fun q hq ↦
        D.mem_conds.mpr ⟨(hcl q hq).1, (hcl q hq).1.dom_subset⟩⟩, hcc, hcl⟩, hpc⟩
  have hFn := isFunction_of_isFunc hFf
  have hFd := dom_eq_of_isFunc hFf
  have hr {c : ZFSet.{u}} (h : c ∈ ran F) : IsCountableIn M c ∧ D.IsClosed c := by
    obtain ⟨p, hp⟩ := mem_ran.mp h
    exact (ZFSet.mem_sep.mp (ZFSet.pair_mem_prod.mp (hFf.1 hp)).2).2
  refine ⟨ZFSet.sUnion (ran F), sUnion_mem (ran_mem hF), isCountableIn_sUnion_of_isCountableIn
    (ran_mem hF) (countable_ran hF (countable_function hF hFn (hFd.symm ▸ hc))) fun c h ↦ (hr h).1,
      fun p hp ↦ ZFSet.mem_sUnion.mpr ⟨_, mem_ran.mpr ⟨p, pair_apply_mem hFn (hFd.symm ▸ hp)⟩,
        hFp p hp⟩, fun q hq ↦ ?_⟩
  obtain ⟨c, hc, hqc⟩ := ZFSet.mem_sUnion.mp hq
  obtain ⟨h1, h2⟩ := (hr hc).2 q hqc
  refine ⟨h1, fun z hz ↦ ?_⟩
  obtain ⟨i, hi, e, he, rfl, h | ⟨g, hg, x, hx, rfl, hxc, h⟩⟩ := h2 z hz
  · exact ⟨i, hi, e, he, rfl, .inl h⟩
  · refine ⟨i, hi, _, he, rfl, .inr ⟨g, hg, x, hx, rfl, hxc, fun y hy ↦ ?_⟩⟩
    obtain ⟨w, hw, r, hr, rfl⟩ := h y hy
    exact ⟨w, hw, r, ZFSet.mem_sUnion.mpr ⟨c, hc, hr⟩, rfl⟩

end Thin

/-! ### Every condition is equivalent to a thin condition -/

variable {M : CTM.{u}} {D : GuideData M.carrier} {F : Frame M.carrier}
  {R : ZFSet.{u} → ZFSet.{u} → ZFSet.{u} → Prop} {i k p : ZFSet.{u}}

/-- Every entry of a stage with guides is equivalent to one with a countable name, whose conditions
belong to a given dense set. -/
private theorem exists_entry (hD : D.IsIteration) (hF : Follows D F R) (hi : D.Cut i)
    (hiκ : i ∈ D.κ) (hib : i ∉ D.b) {E : ZFSet.{u}} (hE : E ∈ M.carrier) (hEi : E ⊆ D.conds i)
    (hEd : ∀ p ∈ D.conds i, ∃ r ∈ E, D.Le r p) {e : ZFSet.{u}} (he : D.Ent i e) :
    ∃ g ∈ M.carrier, ∃ y ∈ M.carrier, ∃ x ∈ M.carrier, e = ZFSet.pair g y ∧
      IsCountableIn M.carrier x ∧
      (∀ z ∈ x, ∃ w ∈ ZFSet.prod FS ZFSet.omega.{u}, ∃ r ∈ E, z = ZFSet.pair w r) ∧
      D.Ent i (ZFSet.pair g x) ∧ ∀ q ∈ D.conds i, D.Rel i q (ZFSet.pair g x) e ∧
        D.Rel i q e (ZFSet.pair g x) := by
  have hgood := hD.good hi
  obtain ⟨Q, hQ, -⟩ := hgood.exists_stage hi
  have hccc := (hgood.tailCCC hi (base_subset hi.ord hib) hD.chain).hasCCC hQ
  rcases hF.high i hiκ hib Q hQ with ⟨K, hK, h₁, h₂⟩ | ⟨-, h₁, h₂⟩
  · obtain ⟨g, hg, y, hy, rfl, -⟩ := (h₁ e).mp he
    obtain ⟨x, hx, hxc, hxE, hx', h⟩ := exists_countable_entry hccc hK.names hE
      (hQ.P_eq ▸ hEi) (fun p hp ↦ by
        rw [hQ.P_eq] at hp
        obtain ⟨r, hr, h⟩ := hEd p hp
        exact ⟨r, hr, (hQ.le_iff _ _).mpr ⟨hEi hr, hp, h⟩⟩) ((h₁ _).mp he)
    exact ⟨g, trans (M := M.carrier) FS_mem hg, y, hy, x, hx, rfl, hxc, hxE, (h₁ _).mpr hx',
      fun q hq ↦ ⟨(h₂ _ _ _).mpr (h q (hQ.P_eq ▸ hq)).1, (h₂ _ _ _).mpr (h q (hQ.P_eq ▸ hq)).2⟩⟩
  · obtain ⟨g, hg, rfl⟩ := (h₁ e).mp he
    have hr (q : ZFSet.{u}) (hq : q ∈ D.conds i) :
        D.Rel i q (ZFSet.pair g ∅) (ZFSet.pair g ∅) :=
      (h₂ _ _ _).mpr ⟨hQ.P_eq ▸ hq, ⟨g, hg, rfl⟩, rfl⟩
    exact ⟨g, trans (M := M.carrier) FS_mem hg, ∅, empty_mem _, ∅, empty_mem _, rfl,
      isCountableIn_empty, fun z hz ↦ (ZFSet.notMem_empty _ hz).elim, he,
      fun q hq ↦ ⟨hr q hq, hr q hq⟩⟩

/-- **Thin conditions are dense.** Every condition is equivalent to a hereditarily countable
condition with the same domain. -/
theorem IsIteration.exists_thin (hD : D.IsIteration) (hF : Follows D F R) (hk : D.Cut k)
    (hp : p ∈ D.conds k) : ∃ q ∈ D.thin k, D.Le q p ∧ D.Le p q ∧ dom q = dom p := by
  induction k using ZFSet.inductionOn generalizing p with
  | h k ih =>
    obtain ⟨hpc, hpk⟩ := D.mem_conds.mp hp
    have hpM := hpc.mem
    have hE := D.E_mem
    have hb := D.b_mem
    have hκ := D.κ_mem
    have hP := D.conds_mem hκ
    have hT := D.thin_mem hκ
    have hW : ZFSet.prod FS ZFSet.omega.{u} ∈ M.carrier := prod_mem FS_mem omega_mem
    have hrel : Definable3 M.carrier fun i a b ↦ ∀ q ∈ D.conds D.κ, dom q ⊆ i → D.Rel i q a b := by
      have hL := D.L_mem
      unfold Rel
      zfdef
    -- the entries which replace the entries of `p`
    let S (i e' : ZFSet.{u}) : Prop := ∃ e ∈ M.carrier, ZFSet.pair i e ∈ p ∧
      ((i ∈ D.b ∧ e' = e) ∨ (i ∉ D.b ∧ ZFSet.pair i e' ∈ D.E ∧ ∃ g ∈ M.carrier, ∃ y ∈ M.carrier,
        ∃ x ∈ M.carrier, e = ZFSet.pair g y ∧ e' = ZFSet.pair g x ∧ IsCountableIn M.carrier x ∧
          (∀ z ∈ x, ∃ w ∈ ZFSet.prod FS ZFSet.omega.{u}, ∃ r ∈ D.thin D.κ, z = ZFSet.pair w r) ∧
          (∀ q ∈ D.conds D.κ, dom q ⊆ i → D.Rel i q e' e) ∧
          ∀ q ∈ D.conds D.κ, dom q ⊆ i → D.Rel i q e e'))
    have hS : Definable2 M.carrier S := by
      unfold S
      zfdef [definable1_isCountableIn, hrel]
    obtain ⟨f, hf, hff, hfS⟩ := exists_selector_of_definable (dom_mem hpM) (ran_mem hE) hS
      fun i hi ↦ by
        obtain ⟨e, he⟩ := mem_dom.mp hi
        have heM := (of_pair_mem (trans hpM he)).2
        by_cases hib : i ∈ D.b
        · exact ⟨e, mem_ran.mpr ⟨i, hpc.subset he⟩, e, heM, he, .inl ⟨hib, rfl⟩⟩
        · have hik := hpk hi
          have hic := hk.of_mem hik
          obtain ⟨g, hg, y, hy, x, hx, rfl, hxc, hxE, hxe, h⟩ := exists_entry hD hF hic
            (hk.subset hik) hib (D.thin_mem hic.mem) (fun r hr ↦ (D.mem_thin.mp hr).1)
            (fun q hq ↦ let ⟨r, hr, h, _⟩ := ih i hik hic hq; ⟨r, hr, h⟩) (hpc.subset he)
          refine ⟨_, mem_ran.mpr ⟨i, hxe⟩, _, heM, he, .inr ⟨hib, hxe, g, hg, y, hy, x, hx, rfl,
            rfl, hxc, fun z hz ↦ ?_, fun q hq hqi ↦ (h q ?_).1, fun q hq hqi ↦ (h q ?_).2⟩⟩
          · obtain ⟨w, hw, r, hr, rfl⟩ := hxE z hz
            obtain ⟨hr, hr'⟩ := D.mem_thin.mp hr
            exact ⟨w, hw, r, D.mem_thin.mpr ⟨conds_mono hic.subset hr, hr'⟩, rfl⟩
          · exact D.mem_conds.mpr ⟨(D.mem_conds.mp hq).1, hqi⟩
          · exact D.mem_conds.mpr ⟨(D.mem_conds.mp hq).1, hqi⟩
    have hfn := isFunction_of_isFunc hff
    have hfd := dom_eq_of_isFunc hff
    have hfS' {i e' : ZFSet.{u}} (h : ZFSet.pair i e' ∈ f) : S i e' := by
      have hi := (ZFSet.pair_mem_prod.mp (hff.1 h)).1
      exact apply_eq_of_mem hfn h ▸ hfS i hi
    have hfc : D.Cond f := by
      obtain ⟨t, ht, hpt⟩ := hpc.fits
      refine ⟨hf, fun z hz ↦ ?_, hfn, hfd ▸ hpc.dom_subset, hfd ▸ hpc.countable, t, ht,
        fun i g ↦ (hpt i g).trans (and_congr_right fun hib ↦ ⟨?_, ?_⟩)⟩
      · obtain ⟨i, e', rfl⟩ := hfn.1 z hz
        obtain ⟨e, -, he, ⟨-, rfl⟩ | ⟨-, h, -⟩⟩ := hfS' hz
        · exact hpc.subset he
        · exact h
      · rintro ⟨y, hy⟩
        have h := pair_apply_mem hfn (hfd.symm ▸ dom_of_mem hy)
        obtain ⟨e, -, he, ⟨h', -⟩ | ⟨-, -, g', -, y', -, x, -, rfl, he', -⟩⟩ := hfS' h
        · exact (hib h').elim
        · obtain ⟨rfl, -⟩ := ZFSet.pair_inj.mp (hpc.isFunction.2 _ _ _ hy he)
          exact ⟨x, he' ▸ h⟩
      · rintro ⟨x, hx⟩
        obtain ⟨e, -, he, ⟨h', -⟩ | ⟨-, -, g', -, y', -, x', -, rfl, he', -⟩⟩ := hfS' hx
        · exact (hib h').elim
        · obtain ⟨rfl, -⟩ := ZFSet.pair_inj.mp he'
          exact ⟨y', he⟩
    have hfk : f ∈ D.conds k := D.mem_conds.mpr ⟨hfc, hfd ▸ hpk⟩
    have hres {q i : ZFSet.{u}} (hq : D.Cond q) (hi : i ∈ M.carrier) :
        restrict q i ∈ D.conds D.κ ∧ dom (restrict q i) ⊆ i := by
      have h := D.mem_conds.mp (restrict_mem_conds hq hi)
      exact ⟨D.mem_conds.mpr ⟨h.1, h.1.dom_subset⟩, h.2⟩
    have hbase {q i e : ZFSet.{u}} (hq : D.Cond q) (he : ZFSet.pair i e ∈ q) (hi : i ∈ k) :
        D.Rel i (restrict q i) e e := by
      have h := (hD.good hk).refl hk (D.mem_conds.mpr ⟨hq.restrict hk.mem,
        (D.mem_conds.mp (restrict_mem_conds hq hk.mem)).2⟩) i e (pair_mem_restrict.mpr ⟨he, hi⟩)
      obtain ⟨e', he', h⟩ := h
      rw [restrict_restrict' (hk.ord.isTransitive _ hi)] at h
      rwa [hq.isFunction.2 _ _ _ (pair_mem_restrict.mp he').1 he] at h
    refine ⟨f, D.mem_thin.mpr ⟨hfk, ?_⟩, fun i e he ↦ ?_, fun i e' he' ↦ ?_, hfd⟩
    · -- the conditions which occur in the names form a countable set
      let X := ran (ran (above f D.b))
      have hX : X ∈ M.carrier := ran_mem (ran_mem (above_mem hf hb))
      have hXc : IsCountableIn M.carrier X :=
        countable_ran (ran_mem (above_mem hf hb)) (countable_ran (above_mem hf hb)
          (isCountableIn_of_subset (above_mem hf hb) hf above_subset
            (countable_function hf hfn hfc.countable)))
      have hXx {x : ZFSet.{u}} (h : x ∈ X) : IsCountableIn M.carrier x ∧
          ∀ z ∈ x, ∃ w ∈ ZFSet.prod FS ZFSet.omega.{u}, ∃ r ∈ D.thin D.κ, z = ZFSet.pair w r := by
        obtain ⟨g, hg⟩ := mem_ran.mp h
        obtain ⟨i, hi⟩ := mem_ran.mp hg
        obtain ⟨hi, hib⟩ := pair_mem_above.mp hi
        obtain ⟨e, -, -, ⟨h, -⟩ | ⟨-, -, g', -, y', -, x', -, -, he', h1, h2, -⟩⟩ := hfS' hi
        · exact (hib h).elim
        · obtain ⟨-, rfl⟩ := ZFSet.pair_inj.mp he'
          exact ⟨h1, h2⟩
      have hU := sUnion_mem hX
      have hUc : IsCountableIn M.carrier (ZFSet.sUnion X) :=
        isCountableIn_sUnion_of_isCountableIn hX hXc fun x hx ↦ (hXx hx).1
      obtain ⟨c, hc, hcc, hsub, hcl⟩ := exists_isClosed (D := D) (ran_mem hU)
        (countable_ran hU hUc) fun r hr ↦ by
          obtain ⟨w, hw⟩ := mem_ran.mp hr
          obtain ⟨x, hx, hwx⟩ := ZFSet.mem_sUnion.mp hw
          obtain ⟨w', -, r', hr', h⟩ := (hXx hx).2 _ hwx
          obtain ⟨-, rfl⟩ := ZFSet.pair_inj.mp h
          exact (D.mem_thin.mp hr').2
      refine ⟨insert f c, insert_mem hf hc, isCountableIn_insert hf hc hcc,
        ZFSet.mem_insert _ _, fun q hq ↦ ?_⟩
      rcases ZFSet.mem_insert_iff.mp hq with rfl | hq
      · refine ⟨hfc, fun z hz ↦ ?_⟩
        obtain ⟨i, e', rfl⟩ := hfn.1 z hz
        have hm := of_pair_mem (trans hf hz)
        refine ⟨i, hm.1, e', hm.2, rfl, ?_⟩
        obtain ⟨e, -, -, ⟨h, -⟩ | ⟨hib, -, g', hg', y', -, x', hx', -, rfl, h1, h2, -⟩⟩ := hfS' hz
        · exact .inl h
        · refine .inr ⟨g', hg', x', hx', rfl, h1, fun z hz' ↦ ?_⟩
          obtain ⟨w, hw, r, hr, rfl⟩ := h2 z hz'
          exact ⟨w, hw, r, ZFSet.mem_insert_of_mem _ (hsub (mem_ran.mpr ⟨w, ZFSet.mem_sUnion.mpr
            ⟨x', mem_ran.mpr ⟨g', mem_ran.mpr ⟨i, pair_mem_above.mpr ⟨hz, hib⟩⟩⟩, hz'⟩⟩)), rfl⟩
      · obtain ⟨h1, h2⟩ := hcl q hq
        refine ⟨h1, fun z hz ↦ ?_⟩
        obtain ⟨i, hi, e, he, rfl, h | ⟨g, hg, x, hx, rfl, hxc, h⟩⟩ := h2 z hz
        · exact ⟨i, hi, e, he, rfl, .inl h⟩
        · refine ⟨i, hi, _, he, rfl, .inr ⟨g, hg, x, hx, rfl, hxc, fun y hy ↦ ?_⟩⟩
          obtain ⟨w, hw, r, hr, rfl⟩ := h y hy
          exact ⟨w, hw, r, ZFSet.mem_insert_of_mem _ hr, rfl⟩
    · have hi := hpk (dom_of_mem he)
      have h := pair_apply_mem hfn (hfd.symm ▸ dom_of_mem he)
      refine ⟨_, h, ?_⟩
      have hr := hres hfc (trans hk.mem hi)
      obtain ⟨e₁, -, he₁, ⟨-, h1⟩ | ⟨-, -, _, -, _, -, _, -, -, -, -, -, h1, -⟩⟩ := hfS' h
      · obtain rfl := hpc.isFunction.2 _ _ _ he he₁
        rw [h1] at h ⊢
        exact hbase hfc h hi
      · obtain rfl := hpc.isFunction.2 _ _ _ he he₁
        exact h1 _ hr.1 hr.2
    · have hi := hpk (hfd ▸ dom_of_mem he')
      have hr := hres hpc (trans hk.mem hi)
      obtain ⟨e₁, -, he₁, ⟨-, rfl⟩ | ⟨-, -, _, -, _, -, _, -, -, -, -, -, -, h1⟩⟩ := hfS' he'
      · exact ⟨_, he₁, hbase hpc he₁ hi⟩
      · exact ⟨_, he₁, h1 _ hr.1 hr.2⟩

end GuideData

end TopologyByExample.Forcing.EightModels

end
