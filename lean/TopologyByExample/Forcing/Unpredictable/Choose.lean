/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.PPoint.Limit
import TopologyByExample.Forcing.Internal.Selector
import TopologyByExample.Forcing.PartitionForcing.Definability

/-!
# Conditions of an iteration chosen coordinate by coordinate

Let `D` be a countable set of coordinates of a countable support iteration and let `R` be a relation
of the ground model. If for each `c ∈ D` some name for a condition of the `c`-th iterand is related
to `c`, then there is a condition of the iteration whose values at all `c ∈ D` are related to `c`,
and which has a given restriction to an earlier stage.

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver.
-/

public section

universe u

namespace TopologyByExample.Forcing.Unpredictable

open TransitiveModel PPointLimit

variable {M : CTM.{u}} {κ : ZFSet.{u}} {S : CSIterSpec M κ} {b c x : ZFSet.{u}}

/-- The union of two countable sets is countable. -/
theorem isCountableIn_union {V : Set ZFSet.{u}} [TransitiveModel V] {a b : ZFSet.{u}} (ha : a ∈ V)
    (hb : b ∈ V) (hac : IsCountableIn V a) (hbc : IsCountableIn V b) : IsCountableIn V (a ∪ b) := by
  have h : a ∪ b = ZFSet.sUnion ({a, b} : ZFSet.{u}) := by
    ext z
    simp only [ZFSet.mem_union, ZFSet.mem_sUnion, ZFSet.mem_pair, exists_eq_or_imp,
      exists_eq_left]
  have hs : ({b} : ZFSet.{u}) ∈ V := TransitiveModel.singleton_mem hb
  rw [h]
  refine isCountableIn_sUnion_of_isCountableIn (insert_mem ha hs)
    (isCountableIn_insert ha hs (isCountableIn_singleton hb)) fun s hs ↦ ?_
  rcases ZFSet.mem_pair.mp hs with rfl | rfl
  exacts [hac, hbc]

/-- A function whose restrictions force its values to be conditions is a condition. -/
theorem mem_of_coords (hb : b ∈ insert κ κ) {w : ZFSet.{u}} (hw : w ∈ M.carrier)
    (hf : IsFunction w) (hd : dom w ⊆ b) (hc : IsCountableIn M.carrier (dom w))
    (h : ∀ c (hcκ : c ∈ κ), c ∈ dom w → restrict w c ∈ (P S (ZFSet.mem_insert_of_mem κ hcκ)).P →
      apply w c ∈ (csIterStageQ M S hcκ).B ∧ ForcesMem (P S (ZFSet.mem_insert_of_mem κ hcκ))
        (restrict w c) (apply w c) (csIterStageQ M S hcκ).qP) : w ∈ (P S hb).P := by
  have key : ∀ c (hc : c ∈ insert κ κ), restrict w c ∈ (P S hc).P := by
    intro c
    induction hr : c.rank using WellFoundedLT.induction generalizing c with
    | ind r ih =>
      intro hcκ
      have hcM := csIter_mem_M S hcκ
      have hrM := restrict_mem hw hcM
      refine (mem_csIterP S hcκ).mpr ⟨hrM, isFunction_restrict hf, ?_, ?_, ?_⟩
      · rw [dom_restrict]
        exact fun _ h ↦ (ZFSet.mem_inter.mp h).2
      · refine isCountableIn_of_subset (dom_mem hrM) (dom_mem hw) ?_ hc
        rw [dom_restrict]
        exact fun _ h ↦ (ZFSet.mem_inter.mp h).1
      · intro d hdc hdd
        have hdw : d ∈ dom w := by
          rw [dom_restrict] at hdd
          exact (ZFSet.mem_inter.mp hdd).1
        have hdκ := csIter_subset_kappa S hcκ hdc
        rw [restrict_restrict_of_subset ((csIter_isOrdinal S hcκ).isTransitive d hdc),
          apply_restrict hf hdw hdc]
        exact h d hdκ hdw (ih d.rank (hr ▸ ZFSet.rank_lt_of_mem hdc) d rfl _)
  have he : restrict w b = w := by
    ext z
    refine ⟨fun hz ↦ (mem_restrict.mp hz).1, fun hz ↦ ?_⟩
    obtain ⟨i, v, rfl⟩ := hf.1 z hz
    exact pair_mem_restrict.mpr ⟨hz, hd (mem_dom.mpr ⟨v, hz⟩)⟩
  exact he ▸ key b hb

/-- A name for a condition of the iterand at `c` gives a condition with the one coordinate `c`. -/
theorem singleton_mem_iff (hb : b ∈ insert κ κ) (hc : c ∈ κ) (hcb : c ∈ b) {τ : ZFSet.{u}} :
    ({ZFSet.pair c τ} : ZFSet.{u}) ∈ (P S hb).P ↔ τ ∈ (csIterStageQ M S hc).B ∧
      ForcesMem (P S (ZFSet.mem_insert_of_mem κ hc)) ∅ τ (csIterStageQ M S hc).qP := by
  have hcM := csIter_mem_M S (ZFSet.mem_insert_of_mem κ hc)
  have hf : IsFunction ({ZFSet.pair c τ} : ZFSet.{u}) := by
    refine ⟨fun z hz ↦ ⟨c, τ, ZFSet.mem_singleton.mp hz⟩, fun a v v' h h' ↦ ?_⟩
    have h := ZFSet.pair_inj.mp (ZFSet.mem_singleton.mp h)
    have h' := ZFSet.pair_inj.mp (ZFSet.mem_singleton.mp h')
    exact h.2.trans h'.2.symm
  have hd : dom ({ZFSet.pair c τ} : ZFSet.{u}) = {c} := by
    ext a
    rw [mem_dom, ZFSet.mem_singleton]
    constructor
    · rintro ⟨v, h⟩
      exact (ZFSet.pair_inj.mp (ZFSet.mem_singleton.mp h)).1
    · rintro rfl
      exact ⟨τ, ZFSet.mem_singleton.mpr rfl⟩
  have ha : apply ({ZFSet.pair c τ} : ZFSet.{u}) c = τ :=
    apply_eq_of_mem hf (ZFSet.mem_singleton.mpr rfl)
  have hr : restrict ({ZFSet.pair c τ} : ZFSet.{u}) c = ∅ := by
    refine (ZFSet.eq_empty _).mpr fun z hz ↦ ?_
    obtain ⟨hz, a, hac, v, rfl⟩ := mem_restrict.mp hz
    rw [(ZFSet.pair_inj.mp (ZFSet.mem_singleton.mp hz)).1] at hac
    exact ZFSet.mem_irrefl c hac
  constructor
  · intro h
    have h := ((mem_csIterP S hb).mp h).2.2.2.2 c hcb (hd ▸ ZFSet.mem_singleton.mpr rfl)
    rwa [ha, hr] at h
  · rintro ⟨hτ, hF⟩
    have hτM := trans (csIterStageQ M S hc).B_mem hτ
    refine (mem_csIterP S hb).mpr ⟨TransitiveModel.singleton_mem (pair_mem hcM hτM), hf, ?_, ?_, ?_⟩
    · rw [hd]
      exact fun a h ↦ ZFSet.mem_singleton.mp h ▸ hcb
    · rw [hd]
      exact isCountableIn_singleton hcM
    · intro a hab had
      rw [hd] at had
      obtain rfl := ZFSet.mem_singleton.mp had
      rw [ha, hr]
      exact ⟨hτ, hF⟩

/-- **Conditions chosen coordinate by coordinate.** -/
theorem exists_condition (hx : x ∈ insert κ κ) (hb : b ∈ insert κ κ) (hxb : x ⊆ b)
    {t D R : ZFSet.{u}} (ht : t ∈ (P S hx).P) (hD : D ∈ M.carrier) (hDb : D ⊆ b)
    (hDx : ∀ c ∈ D, c ∉ x) (hDc : IsCountableIn M.carrier D) (hR : R ∈ M.carrier)
    (h : ∀ c (hc : c ∈ κ), c ∈ D → ∃ τ ∈ (csIterStageQ M S hc).B,
      ForcesMem (P S (ZFSet.mem_insert_of_mem κ hc)) ∅ τ (csIterStageQ M S hc).qP ∧
        ZFSet.pair c τ ∈ R) :
    ∃ w ∈ (P S hb).P, restrict w x = t ∧ ∀ c ∈ D, c ∈ dom w ∧ ZFSet.pair c (apply w c) ∈ R := by
  have hP := (P S hb).P_mem
  let U := ZFSet.sUnion (ZFSet.sUnion R)
  have hU : U ∈ M.carrier := sUnion_mem (sUnion_mem hR)
  let Q (c τ : ZFSet.{u}) := ZFSet.pair c τ ∈ R ∧ ∃ p ∈ (P S hb).P, ZFSet.pair c τ ∈ p ∧
    ∀ z ∈ p, z = ZFSet.pair c τ
  have hQ : Definable2 M.carrier Q := by zfdef
  have hQi {c τ : ZFSet.{u}} (hcκ : c ∈ κ) (hcD : c ∈ D) : Q c τ ↔ ZFSet.pair c τ ∈ R ∧
      τ ∈ (csIterStageQ M S hcκ).B ∧
      ForcesMem (P S (ZFSet.mem_insert_of_mem κ hcκ)) ∅ τ (csIterStageQ M S hcκ).qP := by
    refine and_congr_right fun _ ↦ Iff.trans ?_ (singleton_mem_iff hb hcκ (hDb hcD))
    constructor
    · rintro ⟨p, hp, h1, h2⟩
      have : p = {ZFSet.pair c τ} := by
        ext z
        rw [ZFSet.mem_singleton]
        exact ⟨h2 z, fun h ↦ h ▸ h1⟩
      exact this ▸ hp
    · exact fun hp ↦ ⟨_, hp, ZFSet.mem_singleton.mpr rfl, fun z hz ↦ ZFSet.mem_singleton.mp hz⟩
  have hDκ {c : ZFSet.{u}} (hc : c ∈ D) : c ∈ κ := csIter_subset_kappa S hb (hDb hc)
  obtain ⟨f, hf, hff, hfQ⟩ := exists_selector_of_definable hD hU hQ fun c hc ↦ by
    obtain ⟨τ, h1, h2, h3⟩ := h c (hDκ hc) hc
    refine ⟨τ, ?_, (hQi (hDκ hc) hc).mpr ⟨h3, h1, h2⟩⟩
    refine ZFSet.mem_sUnion.mpr ⟨{c, τ}, ZFSet.mem_sUnion.mpr ⟨_, h3, ?_⟩, ?_⟩
    · simp [ZFSet.pair]
    · simp
  have hfF := isFunction_of_isFunc hff
  have hfd := dom_eq_of_isFunc hff
  have htS := (mem_csIterP S hx).mp ht
  have hdis {i : ZFSet.{u}} (h1 : i ∈ dom t) (h2 : i ∈ dom f) : False :=
    hDx i (hfd ▸ h2) (htS.2.2.1 h1)
  let w := t ∪ f
  have hwF : IsFunction w := by
    refine ⟨fun z hz ↦ (ZFSet.mem_union.mp hz).elim (htS.2.1.1 z) (hfF.1 z), fun i v v' h1 h2 ↦ ?_⟩
    rcases ZFSet.mem_union.mp h1 with h1 | h1 <;> rcases ZFSet.mem_union.mp h2 with h2 | h2
    · exact htS.2.1.2 _ _ _ h1 h2
    · exact (hdis (mem_dom.mpr ⟨_, h1⟩) (mem_dom.mpr ⟨_, h2⟩)).elim
    · exact (hdis (mem_dom.mpr ⟨_, h2⟩) (mem_dom.mpr ⟨_, h1⟩)).elim
    · exact hfF.2 _ _ _ h1 h2
  have hwd : dom w = dom t ∪ D := by
    ext i
    rw [← hfd, ZFSet.mem_union, mem_dom, mem_dom, mem_dom, ← exists_or]
    exact exists_congr fun v ↦ ZFSet.mem_union
  have hwM : w ∈ M.carrier := union_mem htS.1 hf
  have hwf {c : ZFSet.{u}} (hc : c ∈ D) : apply w c = apply f c :=
    apply_eq_of_mem hwF (ZFSet.mem_union.mpr (.inr (pair_apply_mem hfF (hfd.symm ▸ hc))))
  have hwt {c : ZFSet.{u}} (hc : c ∈ dom t) : apply w c = apply t c :=
    apply_eq_of_mem hwF (ZFSet.mem_union.mpr (.inl (pair_apply_mem htS.2.1 hc)))
  have hres {c : ZFSet.{u}} (hc : c ⊆ x) : restrict w c = restrict t c := by
    ext z
    rw [mem_restrict, mem_restrict]
    refine and_congr_left fun ⟨i, hi, v, he⟩ ↦ ⟨fun hz ↦ ?_, fun hz ↦ ZFSet.mem_union.mpr (.inl hz)⟩
    subst he
    refine (ZFSet.mem_union.mp hz).resolve_right fun hz ↦ ?_
    exact hDx i (hfd ▸ mem_dom.mpr ⟨v, hz⟩) (hc hi)
  refine ⟨w, mem_of_coords hb hwM hwF ?_ ?_ fun c hcκ hcw hcP ↦ ?_,
    (hres fun _ h ↦ h).trans (res_self ht), fun c hc ↦ ⟨?_, ?_⟩⟩
  · rw [hwd]
    exact fun i hi ↦ (ZFSet.mem_union.mp hi).elim (fun h ↦ hxb (htS.2.2.1 h)) (fun h ↦ hDb h)
  · rw [hwd]
    exact isCountableIn_union (dom_mem htS.1) hD htS.2.2.2.1 hDc
  · rw [hwd] at hcw
    rcases ZFSet.mem_union.mp hcw with hc | hc
    · have hcx := htS.2.2.1 hc
      rw [hwt hc, hres ((csIter_isOrdinal S hx).isTransitive c hcx)]
      exact htS.2.2.2.2 c hcx hc
    · obtain ⟨-, h1, h2⟩ := (hQi hcκ hc).mp (hfQ c hc)
      rw [hwf hc]
      exact ⟨h1, h2.mono (ForcingPoset.le_one' hcP)⟩
  · rw [hwd]
    exact ZFSet.mem_union.mpr (.inr hc)
  · rw [hwf hc]
    exact ((hQi (hDκ hc) hc).mp (hfQ c hc)).1

/-- Conditions chosen coordinate by coordinate from a definable relation. -/
theorem exists_condition_of_definable (hx : x ∈ insert κ κ) (hb : b ∈ insert κ κ) (hxb : x ⊆ b)
    {t D : ZFSet.{u}} {R : ZFSet.{u} → ZFSet.{u} → Prop} (ht : t ∈ (P S hx).P)
    (hD : D ∈ M.carrier) (hDb : D ⊆ b) (hDx : ∀ c ∈ D, c ∉ x) (hDc : IsCountableIn M.carrier D)
    (hR : Definable2 M.carrier R)
    (h : ∀ c (hc : c ∈ κ), c ∈ D → ∃ τ ∈ (csIterStageQ M S hc).B,
      ForcesMem (P S (ZFSet.mem_insert_of_mem κ hc)) ∅ τ (csIterStageQ M S hc).qP ∧ R c τ) :
    ∃ w ∈ (P S hb).P, restrict w x = t ∧ ∀ c ∈ D, c ∈ dom w ∧ R c (apply w c) := by
  let U := ZFSet.sUnion (ZFSet.sUnion (ZFSet.sUnion (P S hb).P))
  have hU : U ∈ M.carrier := sUnion_mem (sUnion_mem (sUnion_mem (P S hb).P_mem))
  have hRM : ZFSet.pairSep R D U ∈ M.carrier := pairSep_mem hR hD hU
  obtain ⟨w, hw, h1, h2⟩ := exists_condition hx hb hxb ht hD hDb hDx hDc hRM fun c hc hcD ↦ by
    obtain ⟨τ, h1, h2, h3⟩ := h c hc hcD
    have h4 := (singleton_mem_iff hb hc (hDb hcD)).mpr ⟨h1, h2⟩
    refine ⟨τ, h1, h2, ZFSet.mem_pairSep.mpr ⟨c, hcD, τ, ?_, rfl, h3⟩⟩
    refine ZFSet.mem_sUnion.mpr ⟨{c, τ}, ZFSet.mem_sUnion.mpr ⟨_, ZFSet.mem_sUnion.mpr
      ⟨_, h4, ZFSet.mem_singleton.mpr rfl⟩, ?_⟩, ?_⟩
    · simp [ZFSet.pair]
    · simp
  refine ⟨w, hw, h1, fun c hc ↦ ⟨(h2 c hc).1, ?_⟩⟩
  obtain ⟨c', -, τ, -, he, h⟩ := ZFSet.mem_pairSep.mp (h2 c hc).2
  obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp he
  exact h

end TopologyByExample.Forcing.Unpredictable
