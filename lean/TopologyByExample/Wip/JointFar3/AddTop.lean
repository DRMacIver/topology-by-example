/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.ProperIteration.Pic
public import TopologyByExample.Forcing.SouslinFree.Countable.ProperStep
import TopologyByExample.Forcing.Examples.SuslinNSVModel
import TopologyByExample.Forcing.Internal.ElementarySeparation
import TopologyByExample.Forcing.PPoint.LimitReflect

/-!
# Adding a largest condition

Some constructions need posets whose largest condition is the empty set. We add the empty set as a
new largest condition to a poset of which it is not a condition.

* `isPicIn_addTop`, `totallyProper_addTop`: this keeps Shelah's isomorphism condition and total
  properness.
* `exists_generic_of_addTop`: it does not change the generic extensions.

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public section

universe u

namespace TopologyByExample.Forcing.FarRelationRows.Joint

open TransitiveModel ProperIteration RowHitting

variable {V : Set ZFSet.{u}} [TransitiveModel V] {Q : ForcingPoset V} {a b : ZFSet.{u}}

/-- A set defined by a bounded formula from a fixed element of the submodel is fixed. -/
theorem _root_.TopologyByExample.Forcing.ProperIteration.IsoPair.fixed
    {θ K₁ K₂ h c x : ZFSet.{u}} (H : IsoPair V θ K₁ K₂ h)
    {R : (ℕ → ZFSet.{u}) → Prop} (hR : PureDelta0 R) (hc : c ∈ K₁) (hhc : apply h c = c)
    (hx : x ∈ heredCardLtIn V θ) (hxR : R fun | 0 => x | _ => c)
    (hu : ∀ y, R (fun | 0 => y | _ => c) → y = x) : x ∈ K₁ ∧ apply h x = x := by
  have hxK : x ∈ K₁ := by
    obtain ⟨φ, -, hφ⟩ := hR
    have he (y : ZFSet.{u}) : envCons y (fun _ ↦ c) = (fun | 0 => y | _ => c) := by
      funext i; cases i <;> rfl
    have hφ' {y} (hy : y ∈ heredCardLtIn V θ) := hφ _ H.trans_hered (envCons y fun _ ↦ c) fun i ↦ by
      cases i <;> [exact hy; exact H.left.2.2.1 hc]
    obtain ⟨y, hy, hyR⟩ := elemSubmodel_witness H.left.2.2 (fun _ ↦ hc) (φ := φ)
      ⟨x, hx, (hφ' hx).mpr (he x ▸ hxR)⟩
    rwa [← hu y (he y ▸ (hφ' (H.left.2.2.1 hy)).mp hyR)]
  refine ⟨hxK, hu _ ?_⟩
  have := (H.transfer hR (ρ := fun | 0 => x | _ => c) (by rintro (_ | _) <;> assumption)).mp hxR
  convert this using 1
  funext i
  cases i <;> [rfl; exact hhc.symm]

/-- The poset with the new largest condition `∅`. -/
def addTop (Q : ForcingPoset V) (h0 : ∅ ∉ Q.P) : ForcingPoset V where
  P := insert ∅ Q.P
  le := Q.le ∪ ZFSet.prod (insert ∅ Q.P) {∅}
  one := ∅
  P_mem := insert_mem (empty_mem V) Q.P_mem
  le_mem := union_mem Q.le_mem
    (prod_mem (insert_mem (empty_mem V) Q.P_mem) (singleton_mem (empty_mem V)))
  one_mem := empty_mem V
  one_mem_P := ZFSet.mem_insert _ _
  le_subset z hz := by
    rcases ZFSet.mem_union.mp hz with h | h
    · obtain ⟨a, ha, b, hb, rfl⟩ := ZFSet.mem_prod.mp (Q.le_subset h)
      exact ZFSet.pair_mem_prod.mpr ⟨ZFSet.mem_insert_of_mem _ ha, ZFSet.mem_insert_of_mem _ hb⟩
    · obtain ⟨a, ha, b, hb, rfl⟩ := ZFSet.mem_prod.mp h
      exact ZFSet.pair_mem_prod.mpr ⟨ha, ZFSet.mem_singleton.mp hb ▸ ZFSet.mem_insert _ _⟩
  le_refl a ha := by
    rcases ZFSet.mem_insert_iff.mp ha with rfl | h
    · exact ZFSet.mem_union.mpr (.inr (ZFSet.pair_mem_prod.mpr ⟨ha, ZFSet.mem_singleton.mpr rfl⟩))
    · exact ZFSet.mem_union.mpr (.inl (Q.le_refl a h))
  le_trans a b c h h' := by
    rcases ZFSet.mem_union.mp h' with h₂ | h₂
    · rcases ZFSet.mem_union.mp h with h₁ | h₁
      · exact ZFSet.mem_union.mpr (.inl (Q.le_trans h₁ h₂))
      · obtain rfl := ZFSet.mem_singleton.mp (ZFSet.pair_mem_prod.mp h₁).2
        exact (h0 (ZFSet.pair_mem_prod.mp (Q.le_subset h₂)).1).elim
    · refine ZFSet.mem_union.mpr (.inr (ZFSet.pair_mem_prod.mpr
        ⟨?_, (ZFSet.pair_mem_prod.mp h₂).2⟩))
      rcases ZFSet.mem_union.mp h with h₁ | h₁
      · exact ZFSet.mem_insert_of_mem _ (ZFSet.pair_mem_prod.mp (Q.le_subset h₁)).1
      · exact (ZFSet.pair_mem_prod.mp h₁).1
  le_one a ha := ZFSet.mem_union.mpr
    (.inr (ZFSet.pair_mem_prod.mpr ⟨ha, ZFSet.mem_singleton.mpr rfl⟩))

variable {h0 : ∅ ∉ Q.P}

theorem addTop_le : (addTop Q h0).Le a b ↔ Q.Le a b ∨ b = ∅ ∧ a ∈ insert ∅ Q.P := by
  refine ZFSet.mem_union.trans (or_congr Iff.rfl ?_)
  rw [ZFSet.pair_mem_prod, ZFSet.mem_singleton, and_comm]

/-- On the old conditions the order does not change. -/
theorem addTop_le_iff (hb : b ∈ Q.P) : (addTop Q h0).Le a b ↔ Q.Le a b :=
  addTop_le.trans (or_iff_left fun h ↦ h0 (h.1 ▸ hb))

theorem mem_addTop (ha : a ∈ Q.P) : a ∈ (addTop Q h0).P := ZFSet.mem_insert_of_mem _ ha

/-- A dense set of the new poset gives one of the old poset. -/
private theorem dense_old {D : ZFSet.{u}} (hD : (addTop Q h0).IsDense D) :
    Q.IsDense (ZFSet.sep (· ∈ D) Q.P) := fun x hx ↦
  let ⟨d, hd, hdx⟩ := hD x (mem_addTop hx)
  have h := (addTop_le_iff hx).mp hdx
  ⟨d, ZFSet.mem_sep.mpr ⟨h.mem_left, hd⟩, h⟩

/-- The old poset belongs to each submodel containing the new one, and it is fixed. -/
private theorem old_mem {θ K₁ K₂ h : ZFSet.{u}} (H : IsoPair V θ K₁ K₂ h)
    (hP : (addTop Q h0).P ∈ K₁) (hL : (addTop Q h0).le ∈ K₁)
    (hhP : apply h (addTop Q h0).P = (addTop Q h0).P)
    (hhL : apply h (addTop Q h0).le = (addTop Q h0).le) :
    (Q.P ∈ K₁ ∧ apply h Q.P = Q.P) ∧ Q.le ∈ K₁ ∧ apply h Q.le = Q.le := by
  have hne {x : ZFSet.{u}} (hx : x ∈ Q.P) : ∃ e, e ∈ x :=
    (ZFSet.eq_empty_or_nonempty x).resolve_left fun h ↦ h0 (h ▸ hx)
  constructor
  · refine H.fixed (R := fun ρ ↦ (∀ a ∈ ρ 0, a ∈ ρ 1 ∧ ∃ e ∈ a, e = e) ∧
      ∀ a ∈ ρ 1, (∃ e ∈ a, e = e) → a ∈ ρ 0) ((PureDelta0.ball 0 ((PureDelta0.mem 0 2).and
        (PureDelta0.bex 0 (PureDelta0.eq 0 0)))).and (PureDelta0.ball 1 ((PureDelta0.bex 0
          (PureDelta0.eq 0 0)).imp (PureDelta0.mem 0 1)))) hP hhP
      (subset_mem_heredCardLtIn_of_mem H.mem H.regular.1 Q.P_mem (H.left.2.2.1 hP)
        fun _ h ↦ mem_addTop h) ⟨fun a ha ↦ ?_, fun a ha he ↦ ?_⟩ fun y hy ↦ ?_
    · obtain ⟨e, he⟩ := hne ha
      exact ⟨mem_addTop ha, e, he, rfl⟩
    · obtain ⟨e, he, -⟩ := he
      exact (ZFSet.mem_insert_iff.mp ha).resolve_left fun h ↦ ZFSet.notMem_empty e (h ▸ he)
    · ext a
      constructor
      · intro ha
        obtain ⟨h, e, he, -⟩ := hy.1 a ha
        exact (ZFSet.mem_insert_iff.mp h).resolve_left fun h ↦ ZFSet.notMem_empty e (h ▸ he)
      · intro ha
        obtain ⟨e, he⟩ := hne ha
        exact hy.2 a (mem_addTop ha) ⟨e, he, rfl⟩
  · have hl {z : ZFSet.{u}} : z ∈ Q.le ↔ z ∈ (addTop Q h0).le ∧ ∃ a b, z = ZFSet.pair a b ∧
        ∃ e ∈ b, e = e := by
      constructor
      · intro hz
        obtain ⟨a, -, b, hb, rfl⟩ := ZFSet.mem_prod.mp (Q.le_subset hz)
        obtain ⟨e, he⟩ := hne hb
        exact ⟨ZFSet.mem_union.mpr (.inl hz), a, b, rfl, e, he, rfl⟩
      · rintro ⟨hz, a, b, rfl, e, he, -⟩
        exact (addTop_le.mp hz).resolve_right fun h ↦ ZFSet.notMem_empty e (h.1 ▸ he)
    refine H.fixed (R := fun ρ ↦ (∀ z ∈ ρ 0, z ∈ ρ 1 ∧ ∃ a b, z = ZFSet.pair a b ∧
      ∃ e ∈ b, e = e) ∧ ∀ z ∈ ρ 1, (∃ a b, z = ZFSet.pair a b ∧ ∃ e ∈ b, e = e) → z ∈ ρ 0)
      ((PureDelta0.ball 0 ((PureDelta0.mem 0 2).and (PureDelta0.bex_pair 0 (PureDelta0.bex 0
        (PureDelta0.eq 0 0))))).and (PureDelta0.ball 1 ((PureDelta0.bex_pair 0 (PureDelta0.bex 0
          (PureDelta0.eq 0 0))).imp (PureDelta0.mem 0 1)))) hL hhL
      (subset_mem_heredCardLtIn_of_mem H.mem H.regular.1 Q.le_mem (H.left.2.2.1 hL)
        fun _ h ↦ ZFSet.mem_union.mpr (.inl h)) ⟨fun z hz ↦ hl.mp hz, fun z hz he ↦ hl.mpr ⟨hz, he⟩⟩
          fun y hy ↦ ?_
    ext z
    exact ⟨fun hz ↦ hl.mpr (hy.1 z hz), fun hz ↦ hy.2 z (hl.mp hz).1 (hl.mp hz).2⟩

/-- Each condition of the submodel has an old one below it. -/
private theorem exists_old {θ K p : ZFSet.{u}} (hθ : θ ∈ V) (hr : IsRegularCardinalIn V θ)
    (h1 : aleph1In V ∈ θ) (hK : IsCountableElemSubmodel V K (heredCardLtIn V θ)) (hP : Q.P ∈ K)
    (hp : p ∈ (addTop Q h0).P) (hpK : p ∈ K) :
    ∃ p' ∈ Q.P, p' ∈ K ∧ (addTop Q h0).Le p' p := by
  rcases ZFSet.mem_insert_iff.mp hp with rfl | hp
  · obtain ⟨x, hx, hxP⟩ := PPointLimit.Model.pick ⟨hθ, hr, h1, hK⟩ hP ⟨_, Q.one_mem_P⟩
    exact ⟨x, hxP, hx, addTop_le.mpr (.inr ⟨rfl, ZFSet.mem_insert_of_mem _ hxP⟩)⟩
  · exact ⟨p, hp, hpK, (addTop_le_iff hp).mpr (Q.le_refl _ hp)⟩

/-- **The isomorphism condition with a new largest condition.** -/
theorem isPicIn_addTop (hQ : IsPicIn V Q) : IsPicIn V (addTop Q h0) := by
  intro θ K₁ K₂ h H hpow hP hL hhP hhL p hp hpK
  obtain ⟨⟨hPK, hhP'⟩, hLK, hhL'⟩ := old_mem H hP hL hhP hhL
  obtain ⟨p', hp', hpK', hpp⟩ := exists_old H.mem H.regular H.large H.left hPK hp hpK
  have hpow' : powersetIn V Q.P ∈ heredCardLtIn V θ :=
    subset_mem_heredCardLtIn_of_mem H.mem H.regular.1 (powersetIn_mem Q.P_mem) hpow fun s hs ↦ by
      obtain ⟨h1, h2⟩ := (mem_powersetIn Q.P_mem).mp hs
      exact (mem_powersetIn (addTop Q h0).P_mem).mpr ⟨h1, fun _ h ↦ mem_addTop (h2 h)⟩
  obtain ⟨q, hq, hqg, hqm⟩ := hQ θ K₁ K₂ h H hpow' hPK hLK hhP' hhL' p' hp' hpK'
  have hqP := hq.mem_left
  refine ⟨q, ((addTop_le_iff hp').mpr hq).trans hpp, ⟨mem_addTop hqP, fun D hD hDP hd v hvq ↦ ?_⟩,
    fun a haK ha v hv hva ↦ ?_⟩
  · have hvq' := (addTop_le_iff hqP).mp hvq
    obtain ⟨d, hdD, w, hw, hwv, hwd⟩ := hqg.2 (ZFSet.sep (· ∈ D) Q.P)
      (elemSubmodel_sep_mem_of_pureDelta0 H.mem H.regular H.omega H.left hPK (PureDelta0.mem 0 1)
        [D] (by simpa using hD) fun _ _ ↦ Iff.rfl) ZFSet.sep_subset (dense_old hd) v hvq'
    obtain ⟨h1, h2⟩ := ZFSet.mem_inter.mp hdD
    obtain ⟨h3, h4⟩ := ZFSet.mem_sep.mp h1
    exact ⟨d, ZFSet.mem_inter.mpr ⟨h4, h2⟩, w, mem_addTop hw,
      (addTop_le_iff hvq'.mem_left).mpr hwv, (addTop_le_iff h3).mpr hwd⟩
  · rcases ZFSet.mem_insert_iff.mp ha with rfl | ha
    · rw [H.fix haK (empty_mem_heredCardLtIn aleph1In_mem isCardinalIn_aleph1In
        omega_mem_aleph1In)]
      exact hva
    · exact ZFSet.mem_union.mpr (.inl (hqm a haK ha v ((addTop_le_iff hqP).mp hv)
        ((addTop_le_iff ha).mp hva)))

/-- **Total properness with a new largest condition.** -/
theorem totallyProper_addTop (hQ : TotallyProper V Q) : TotallyProper V (addTop Q h0) := by
  intro θ hθ hr h1 hpow K hK hP hL p hp hpK
  obtain ⟨i, hi, ha⟩ := IsoPair.refl hθ hr h1 hK
  obtain ⟨⟨hPK, -⟩, hLK, -⟩ := old_mem hi hP hL (ha _ hP) (ha _ hL)
  obtain ⟨p', hp', hpK', hpp⟩ := exists_old hθ hr h1 hK hPK hp hpK
  have hpow' : powersetIn V Q.P ∈ heredCardLtIn V θ :=
    subset_mem_heredCardLtIn_of_mem hθ hr.1 (powersetIn_mem Q.P_mem) hpow fun s hs ↦ by
      obtain ⟨h1, h2⟩ := (mem_powersetIn Q.P_mem).mp hs
      exact (mem_powersetIn (addTop Q h0).P_mem).mpr ⟨h1, fun _ h ↦ mem_addTop (h2 h)⟩
  obtain ⟨q, hq, h⟩ := hQ θ hθ hr h1 hpow' K hK hPK hLK p' hp' hpK'
  refine ⟨q, ((addTop_le_iff hp').mpr hq).trans hpp, fun D hD hDP hd ↦ ?_⟩
  obtain ⟨d, hdD, hdK, hqd⟩ := h (ZFSet.sep (· ∈ D) Q.P)
    (elemSubmodel_sep_mem_of_pureDelta0 hθ hr hi.omega hK hPK (PureDelta0.mem 0 1)
      [D] (by simpa using hD) fun _ _ ↦ Iff.rfl) ZFSet.sep_subset (dense_old hd)
  obtain ⟨h3, h4⟩ := ZFSet.mem_sep.mp hdD
  exact ⟨d, h4, hdK, (addTop_le_iff h3).mpr hqd⟩

/-- Two countable models with the same elements are equal. -/
private theorem ctm_ext {M N : CTM.{u}} (h : M.carrier = N.carrier) : M = N := by
  cases M
  cases N
  subst h
  rfl

/-- **The generic extensions are the same.** -/
theorem exists_generic_of_addTop {N : CTM.{u}} {Q : ForcingPoset N.carrier} {h0 : ∅ ∉ Q.P}
    {G : Set ZFSet.{u}} (hG : IsGeneric (addTop Q h0) G) :
    ∃ G', ∃ hG' : IsGeneric Q G', N.extend _ hG = N.extend _ hG' := by
  have hm {x} (hx : x ∈ G) (hxQ : x ≠ ∅) : x ∈ Q.P :=
    (ZFSet.mem_insert_iff.mp (hG.subset hx)).resolve_left hxQ
  have hne {x} (hx : x ∈ Q.P) : x ≠ ∅ := fun h ↦ h0 (h ▸ hx)
  have hmeet {D : ZFSet.{u}} (hD : D ∈ N.carrier) (hd : Q.IsDense D) :
      ∃ p ∈ G, p ∈ D ∧ p ∈ Q.P := by
    obtain ⟨p, hp, hpD⟩ := hG.meets_dense (D ∩ Q.P) (inter_mem hD Q.P_mem) fun x hx ↦ by
      rcases ZFSet.mem_insert_iff.mp hx with rfl | hx'
      · obtain ⟨d, hd, hd'⟩ := hd _ Q.one_mem_P
        exact ⟨d, ZFSet.mem_inter.mpr ⟨hd, hd'.mem_left⟩,
          addTop_le.mpr (.inr ⟨rfl, ZFSet.mem_insert_of_mem _ hd'.mem_left⟩)⟩
      · obtain ⟨d, hd, hd'⟩ := hd x hx'
        exact ⟨d, ZFSet.mem_inter.mpr ⟨hd, hd'.mem_left⟩, (addTop_le_iff hx').mpr hd'⟩
    exact ⟨p, hp, ZFSet.mem_inter.mp hpD⟩
  have hG' : IsGeneric Q {x | x ∈ G ∧ x ≠ ∅} := by
    refine ⟨⟨fun x hx ↦ hm hx.1 hx.2, ?_, fun p q hp hq hpq ↦ ⟨hG.upward hp.1 (mem_addTop hq)
      ((addTop_le_iff hq).mpr hpq), hne hq⟩, fun p q hp hq ↦ ?_⟩, fun D hD hd ↦ ?_⟩
    · obtain ⟨p, hp, -, hpQ⟩ := hmeet Q.P_mem fun x hx ↦ ⟨x, hx, Q.le_refl x hx⟩
      exact ⟨hG.upward hp (mem_addTop Q.one_mem_P) ((addTop_le_iff Q.one_mem_P).mpr
        (Q.le_one p hpQ)), hne Q.one_mem_P⟩
    · obtain ⟨r, hr, hrp, hrq⟩ := hG.directed hp.1 hq.1
      have hrp' := (addTop_le_iff (hm hp.1 hp.2)).mp hrp
      exact ⟨r, ⟨hr, hne hrp'.mem_left⟩, hrp', (addTop_le_iff (hm hq.1 hq.2)).mp hrq⟩
    · obtain ⟨p, hp, hpD, hpQ⟩ := hmeet hD hd
      exact ⟨p, ⟨hp, hne hpQ⟩, hpD⟩
  refine ⟨_, hG', ctm_ext (Set.Subset.antisymm ?_ ?_)⟩
  · refine genericExtension_subset_of_mem _ hG.subset
      (subset_genericExtension _ hG'.one_mem) ?_
    have h := insert_mem (M := (N.extend _ hG').carrier) (empty_mem (N.extend _ hG').carrier)
      (genericSet_mem_genericExtension _ hG'.toIsFilter)
    convert h using 1
    ext x
    rw [mem_genericSet hG.subset, ZFSet.mem_insert_iff, mem_genericSet hG'.subset]
    constructor
    · intro hx
      by_cases h : x = ∅ <;> [exact .inl h; exact .inr ⟨hx, h⟩]
    · rintro (rfl | h) <;> [exact hG.one_mem; exact h.1]
  · refine genericExtension_subset_of_mem _ hG'.subset
      (subset_genericExtension _ hG.one_mem) ?_
    have h := sdiff_mem (M := (N.extend _ hG).carrier)
      (genericSet_mem_genericExtension _ hG.toIsFilter)
      (singleton_mem (empty_mem (N.extend _ hG).carrier))
    convert h using 1
    ext x
    rw [mem_genericSet hG'.subset, ZFSet.mem_sdiff, mem_genericSet hG.subset,
      ZFSet.mem_singleton]
    rfl

end TopologyByExample.Forcing.FarRelationRows.Joint
