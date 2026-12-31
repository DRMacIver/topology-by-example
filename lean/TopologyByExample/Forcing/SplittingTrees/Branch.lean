/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.SplittingTrees.Catching
public import TopologyByExample.Forcing.SplittingTrees.ModelFusion
import TopologyByExample.Forcing.Unpredictable.Values

/-!
# The generic branch of a splitting tree

Forcing with splitting trees adds a branch through all trees in the generic filter, and so a real.
This real is new. No condition ties two different late values of it to each other, so the poset
catches the partial functions which copy the real.

The argument applies to any definable family of splitting trees closed under taking cones.

* `Presents.branch`: the branch is an untied name for a subset of the integers.
* `exists_untied_split`, `catching_split`: the real has no tied late values.
* `addsReal_split`: the real is new.
* `supplies_split_catching`, `supplies_split_addsReal`: the versions for the iteration.

This file was written by Claude (Anthropic’s AI model) and Codex (OpenAI’s AI model) working under
the direction of David R. MacIver.
-/

public section

universe u

open Set

namespace TopologyByExample.SplittingTrees

open Forcing Forcing.TransitiveModel Forcing.FilterMiller Forcing.ProperIteration
open TrivialGluing (Catching Untied)

variable {M : CTM.{u}}

section Conditions

variable {V : Set ZFSet.{u}} [TransitiveModel V] (hV : M.carrier ⊆ V) {c d : ZFSet.{u}}
  {w : List Bool} {b : Bool} {l : ℕ}

/-- The cone of a node of a condition is a stronger condition. -/
theorem cone_le (hc : c ∈ (split hV).P) (hw : w ∈ tree c) :
    (split hV).Le (co (cone (tree c) w)) c := by
  obtain ⟨hcV, hcc⟩ := (mem_split hV).mp hc
  have h1 : pre.{u} ∈ V := pre_mem
  have h2 : en.{u} w ∈ V := trans omega_mem (en_mem_omega w)
  have h3 : co.{u} (cone (tree c) w) = ZFSet.sep (fun t ↦ t ∈ c ∨
      (ZFSet.pair t (en w) ∉ pre ∧ ZFSet.pair (en w) t ∉ pre)) ZFSet.omega := by
    refine ZFSet.ext fun t ↦ ?_
    rw [ZFSet.mem_sep]
    by_cases ht : t ∈ ZFSet.omega
    · obtain ⟨t, rfl⟩ : ∃ s : List Bool, en s = t := ⟨_, en_de ht⟩
      simp only [en_mem_co, cone, mem_ofPred_eq, mem_tree, pair_mem_pre, ht, true_and]
      tauto
    · exact iff_of_false (fun h ↦ ht (co_subset h)) fun h ↦ ht h.1
  refine (split_le hV).mpr ⟨(mem_split hV).mpr ⟨?_, isCode_co (hcc.2.cone hw)⟩, hc,
    (subset_iff hcc.1).mpr (by rw [tree_co]; exact fun _ h ↦ h.1)⟩
  rw [h3]
  exact sep_mem_of_definable (by zfdef) omega_mem

end Conditions

variable {W : CTM.{u}} {Q : ForcingPoset W.carrier} {S : ZFSet.{u} → Set (List Bool)}

/-- A definable family of splitting trees, smaller for stronger conditions. Above every
node there is a stronger condition whose tree lies in the cone of that node. -/
structure Presents (Q : ForcingPoset W.carrier) (S : ZFSet.{u} → Set (List Bool)) : Prop where
  splits : ∀ ⦃p⦄, p ∈ Q.P → IsSplitting (S p)
  mono : ∀ ⦃p q⦄, Q.Le q p → S q ⊆ S p
  above : ∀ ⦃p⦄, p ∈ Q.P → ∀ ⦃w⦄, w ∈ S p → ∃ q, Q.Le q p ∧ S q ⊆ cone (S p) w
  coded : ∃ R, Definable2 W.carrier R ∧ ∀ p ∈ Q.P, ∀ s, R p (en s) ↔ s ∈ S p

/-- **The branch through the trees in the generic filter is untied.** -/
theorem Presents.branch (h : Presents Q S) :
    ∃ x F, Untied Q x F ∧ ∀ G, IsGeneric Q G → val G x ⊆ ZFSet.omega := by
  obtain ⟨R, hR, hmem⟩ := h.coded
  have hω : ZFSet.omega.{u} ∈ W.carrier := omega_mem
  have hp := Q.P_mem
  let A := ZFSet.pairSep (fun l c ↦ ∀ t ∈ ZFSet.omega.{u}, ZFSet.pair t l ∈ dig false → ¬ R c t)
    ZFSet.omega Q.P
  have hA : A ∈ W.carrier := by
    have hd : dig.{u} false ∈ W.carrier := dig_mem _
    exact pairSep_mem (by zfdef [hR]) hω hp
  have hsub : A ⊆ ZFSet.prod ZFSet.omega Q.P := by
    intro z hz
    obtain ⟨l, hl, c, hc, rfl, -⟩ := ZFSet.mem_pairSep.mp hz
    exact ZFSet.pair_mem_prod.mpr ⟨hl, hc⟩
  have hbit {l : ℕ} {p} (hp : p ∈ Q.P) : ZFSet.pair (zfNat l) p ∈ A ↔
      ∀ t ∈ S p, t[l]? ≠ some false := by
    simp only [A, pair_mem_pairSep, zfNat_mem_omega, hp, true_and, forall_omega,
      pair_mem_dig, hmem p hp]
    exact forall_congr' fun t ↦ ⟨fun h h1 h2 ↦ h h2 h1, fun h h1 h2 ↦ h h2 h1⟩
  obtain ⟨x, hx, hxn, hxv⟩ := Unpredictable.exists_set_name Q hω hA hsub
  have hcone {w : List Bool} {p q} (hle : Q.Le q p) (hs : S q ⊆ cone (S p) w)
      {G} (hG : IsGeneric Q G) (hq : q ∈ G) {l : ℕ} {b : Bool} (hb : w[l]? = some b) :
      zfNat l ∈ val G x ↔ b := by
    have hsame (t : List Bool) (ht : t ∈ S q) {a} (ha : t[l]? = some a) : a = b := by
      apply Option.some.inj
      rcases (hs ht).2 with ⟨r, rfl⟩ | ⟨r, rfl⟩
      · rw [← ha, ← hb, List.getElem?_append_left (List.getElem?_eq_some_iff.mp ha).1]
      · rw [← ha, ← hb, List.getElem?_append_left (List.getElem?_eq_some_iff.mp hb).1]
    rw [hxv G hG]
    constructor
    · rintro ⟨d, hd, hdA⟩
      obtain ⟨u, hu, huq, hud⟩ := hG.directed hq hd
      have huS := h.splits (hG.subset hu)
      obtain ⟨t, ht, -, htl⟩ := huS.exists_extension huS.nil_mem (n := l + 1) (by simp)
      have h1 := (hbit (hG.subset hd)).mp hdA t (h.mono hud ht)
      have h2 := hsame t (h.mono huq ht) (List.getElem?_eq_getElem (by omega : l < t.length))
      rw [List.getElem?_eq_getElem (by omega), h2] at h1
      cases b
      · exact (h1 rfl).elim
      · rfl
    · rintro rfl
      exact ⟨q, hq, (hbit hle.mem_left).mpr fun t ht hfalse ↦
        Bool.false_ne_true (hsame t ht hfalse)⟩
  have he : ext.{u} ∈ W.carrier := ext_mem
  have hl : len.{u} ∈ W.carrier := len_mem
  let F := ZFSet.pairSep (fun c n ↦ ∀ k ∈ ZFSet.omega.{u}, n ⊆ k →
    ∃ t ∈ ZFSet.omega.{u}, ZFSet.pair t k ∈ len ∧ ∀ v ∈ ZFSet.omega.{u},
      ZFSet.pair t v ∈ ext → R c v) Q.P ZFSet.omega
  have hF : F ∈ W.carrier := pairSep_mem (by zfdef [hR]) hp hω
  have hFi {p} (hp : p ∈ Q.P) {n : ℕ} : ZFSet.pair p (en n) ∈ F ↔
      ∀ k ≥ n, Serves (S p) [] k := by
    change ZFSet.pair p (zfNat n) ∈ F ↔ _
    unfold F
    rw [pair_mem_pairSep, and_iff_right hp,
      and_iff_right (zfNat_mem_omega n), forall_mem_omega]
    refine forall_congr' fun k ↦ imp_congr zfNat_subset_iff ?_
    simp only [exists_omega, forall_omega, pair_mem_len,
      pair_mem_ext, hmem p hp, Serves, List.nil_prefix, true_and]
    exact exists_congr fun t ↦ and_congr_right fun _ ↦
      ⟨fun h b ↦ h _ ⟨b, rfl⟩, fun h v ⟨b, hv⟩ ↦ hv ▸ h b⟩
  refine ⟨x, F, ⟨hx, hxn, hF, fun p hp ↦ ?_, fun n p hp hpn l l' hl hl' hne ↦ ?_⟩,
    fun G hG e he ↦ ?_⟩
  · obtain ⟨K, hK⟩ := (h.splits hp).serves [] (h.splits hp).nil_mem
    exact ⟨p, hp, .refl hp, K, (hFi hp).mpr hK⟩
  · obtain ⟨t, ht, b, h5, h6⟩ := IsSplitting.exists_ne ((hFi hp).mp hpn) hl hl' hne
    obtain ⟨q, hq, hs⟩ := h.above hp ht
    obtain ⟨G, hG, hqG⟩ := exists_generic W Q hq.mem_left
    refine ⟨G, hG, hG.upward hqG hp hq, ?_⟩
    change ¬ (zfNat l ∈ val G x ↔ zfNat l' ∈ val G x)
    rw [hcone hq hs hG hqG h5, hcone hq hs hG hqG h6]
    cases b <;> simp
  · obtain ⟨p, -, h⟩ := (hxv G hG _).mp he
    exact (ZFSet.pair_mem_prod.mp (hsub h)).1

/-- An untied name for a subset of the natural numbers must be new. -/
theorem Presents.addsReal (h : Presents Q S) : AddsReal W Q := by
  intro G hG
  obtain ⟨x, F, hx, hs⟩ := h.branch
  refine ⟨val G x, ⟨x, hx.name_mem, hx.isName, rfl⟩, fun e he ↦ hs G hG he, fun hX ↦ ?_⟩
  have htr {H} (hH : IsGeneric Q H) := truth_eq hH hx.name_mem (check_mem Q.one_mem hX)
    hx.isName (isName_check Q.one_mem_P _)
  obtain ⟨p, hp, he⟩ := (htr hG).mp (val_check hG.one_mem _).symm
  obtain ⟨q, hq, hqp, n, hn⟩ := hx.dense p (hG.subset hp)
  have hdiff (i j : ℕ) (hi : n ≤ i) (hj : n ≤ j) (hne : i ≠ j) :
      ¬ (i ∈ rd ℕ (val G x) ↔ j ∈ rd ℕ (val G x)) := by
    obtain ⟨H, hH, hqH, hd⟩ := hx.split n q hq hn i j hi hj hne
    have h1 := (htr hH).mpr ⟨p, hH.upward hqH (hG.subset hp) hqp, he⟩
    rw [val_check hH.one_mem] at h1
    rwa [h1] at hd
  have h1 := hdiff n (n + 1) le_rfl (by omega) (by omega)
  have h2 := hdiff n (n + 2) le_rfl (by omega) (by omega)
  have h3 := hdiff (n + 1) (n + 2) (by omega) (by omega) (by omega)
  tauto

variable (h : M.carrier ⊆ W.carrier)

theorem presents_split : Presents (split h) tree where
  splits _ hp := ((mem_split h).mp hp).2.2
  mono _ _ hle := (subset_iff ((mem_split h).mp hle.mem_right).2.1).mp ((split_le h).mp hle).2.2
  above _ hp _ hw := ⟨_, cone_le h hp hw, by rw [tree_co]⟩
  coded := ⟨fun c t ↦ t ∉ c, by zfdef, fun _ _ _ ↦ Iff.rfl⟩

/-- **No condition ties two late values of the generic real.** -/
theorem exists_untied_split : ∃ x F, Untied (split h) x F :=
  let ⟨x, F, hx, _⟩ := (presents_split h).branch
  ⟨x, F, hx⟩

/-- **Forcing with splitting trees catches the partial functions copying its generic real.** -/
theorem catching_split : Catching W (split h) :=
  let ⟨_, _, hU⟩ := exists_untied_split h
  hU.catching (split_finitelyMeeting h).meeting

/-- **The generic real is new.** -/
theorem addsReal_split : AddsReal W (split h) := (presents_split h).addsReal

/-- The iterand catches the partial functions copying its generic real. -/
theorem supplies_split_catching : Supplies (splitSpec M) Catching :=
  supplies_split.mono fun _ _ ⟨h, he⟩ ↦ he ▸ catching_split h

/-- The iterand adds a real. -/
theorem supplies_split_addsReal : Supplies (splitSpec M) AddsReal :=
  supplies_split.mono fun _ _ ⟨h, he⟩ ↦ he ▸ addsReal_split h

end TopologyByExample.SplittingTrees
