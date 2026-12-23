/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Iteration.FiniteSupport
import all TopologyByExample.Forcing.Examples.SigmaCentredPart2Base

/-!
# Conditions of a finite support iteration

This file collects facts about restrictions of conditions, common extensions and the last
coordinate at a successor stage.

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver.
-/

public section

universe u

namespace TopologyByExample.Forcing

open TransitiveModel

namespace FSCond

variable {M : Set ZFSet.{u}} [TransitiveModel M]

/-- A condition is extended at the last coordinate of a successor stage by a value that is forced
to be strong enough. -/
private theorem insert_spec {book β u ζ : ZFSet.{u}} (hBookM : book ∈ M)
    (hBookFunc : ZFSet.IsFunc (aleph2In M) (fsNicePreorders M) book)
    (hβ2 : β ∈ aleph2In M)
    (hβIns : insert β β ∈ insert (aleph2In M) (aleph2In M))
    (hu : u ∈ fsDomain M β) (hζ1 : ζ ∈ aleph1In M) :
    let w := insert (ZFSet.pair β ζ) u
    w ∈ fsDomain M (insert β β) ∧ restrict w β = u ∧ ∀ p ∈ fsDomain M (insert β β),
      (fsIterPoset M book hBookM hBookFunc β (ZFSet.mem_insert_of_mem _ hβ2)).Le u (restrict p β) →
      (FSStageGood M β (fsIterLe M book β) (apply book β) → β ∈ dom p →
        FSNameMem (fsDomain M β) (fsIterLe M book β) (apply book β) u ζ (apply p β)) →
      (fsIterPoset M book hBookM hBookFunc (insert β β) hβIns).Le w p := by
  intro w
  have hβM : β ∈ M := TransitiveModel.trans aleph2In_mem hβ2
  have hInsM : insert β β ∈ M := TransitiveModel.insert_mem hβM hβM
  have hβSubIns : β ⊆ insert β β := fun γ hγ => ZFSet.mem_insert_of_mem _ hγ
  have h1M : aleph1In M ∈ M := aleph1In_mem
  obtain ⟨huM, huSub, huFn, huFin⟩ := (mem_fsDomain hβM).mp hu
  have hβNotDomU : β ∉ dom u := fun h =>
    ZFSet.mem_irrefl β ((ZFSet.pair_mem_prod.mp (huSub (mem_dom.mp h).choose_spec)).1)
  have hwM : w ∈ M := TransitiveModel.insert_mem
    (TransitiveModel.pair_mem hβM (TransitiveModel.trans h1M hζ1)) huM
  have hwP : w ∈ fsDomain M (insert β β) := by
    refine (mem_fsDomain hInsM).mpr ⟨hwM, fun z hz => ?_, ⟨fun z hz => ?_, fun γ ξ₁ ξ₂ h1 h2 => ?_⟩,
      ?_⟩
    · rcases ZFSet.mem_insert_iff.mp hz with rfl | hzu
      · exact ZFSet.pair_mem_prod.mpr ⟨ZFSet.mem_insert _ _, hζ1⟩
      · obtain ⟨γ, hγ, ξ, hξ, rfl⟩ := ZFSet.mem_prod.mp (huSub hzu)
        exact ZFSet.pair_mem_prod.mpr ⟨ZFSet.mem_insert_of_mem _ hγ, hξ⟩
    · rcases ZFSet.mem_insert_iff.mp hz with rfl | hzu
      · exact ⟨β, ζ, rfl⟩
      · exact huFn.1 z hzu
    · rcases ZFSet.mem_insert_iff.mp h1 with h1' | h1u <;>
        rcases ZFSet.mem_insert_iff.mp h2 with h2' | h2u
      · exact (ZFSet.pair_inj.mp (h1'.trans h2'.symm)).2
      · obtain ⟨rfl, _⟩ := ZFSet.pair_inj.mp h1'; exact (hβNotDomU (mem_dom.mpr ⟨ξ₂, h2u⟩)).elim
      · obtain ⟨rfl, _⟩ := ZFSet.pair_inj.mp h2'; exact (hβNotDomU (mem_dom.mpr ⟨ξ₁, h1u⟩)).elim
      · exact huFn.2 γ ξ₁ ξ₂ h1u h2u
    · have hDomW : dom w = insert β (dom u) := by
        ext γ; simp only [w, mem_dom, ZFSet.mem_insert_iff, ZFSet.pair_inj]
        constructor
        · rintro ⟨ξ, ⟨rfl, _⟩ | hzu⟩
          · exact Or.inl rfl
          · exact Or.inr ⟨ξ, hzu⟩
        · rintro (rfl | ⟨ξ, hzu⟩)
          · exact ⟨ζ, Or.inl ⟨rfl, rfl⟩⟩
          · exact ⟨ξ, Or.inr hzu⟩
      rw [hDomW]; exact isFiniteIn_insert hβM (dom_mem huM) huFin
  have hwRes : restrict w β = u := by
    ext z; rw [mem_restrict]; constructor
    · rintro ⟨hzw, γ, hγβ, ξ, rfl⟩
      rcases ZFSet.mem_insert_iff.mp hzw with hEq | hzu
      · obtain ⟨rfl, _⟩ := ZFSet.pair_inj.mp hEq; exact (ZFSet.mem_irrefl _ hγβ).elim
      · exact hzu
    · intro hzu
      obtain ⟨γ, hγβ, ξ, _, rfl⟩ := ZFSet.mem_prod.mp (huSub hzu)
      exact ⟨ZFSet.mem_insert_of_mem _ hzu, γ, hγβ, ξ, rfl⟩
  have hwAppβ : apply w β = ζ :=
    apply_eq_of_mem ((mem_fsDomain hInsM).mp hwP).2.2.1 (ZFSet.mem_insert _ _)
  have hβSub : β ⊆ aleph2In M := isOrdinal_aleph2In.isTransitive _ hβ2
  have hInsSub : insert β β ⊆ aleph2In M := fun x hx =>
    (ZFSet.mem_insert_iff.mp hx).elim (· ▸ hβ2) (fun h => hβSub h)
  have hwLe : ∀ p ∈ fsDomain M (insert β β),
      (fsIterPoset M book hBookM hBookFunc β (ZFSet.mem_insert_of_mem _ hβ2)).Le u (restrict p β) →
      (FSStageGood M β (fsIterLe M book β) (apply book β) → β ∈ dom p →
        FSNameMem (fsDomain M β) (fsIterLe M book β) (apply book β) u ζ (apply p β)) →
      (fsIterPoset M book hBookM hBookFunc (insert β β) hβIns).Le w p := by
    intro p hpP hup hGoodβ
    change ZFSet.pair w p ∈ fsIterLe M book (insert β β)
    rw [mem_fsIterLe_iff hInsSub hInsM]
    refine ⟨hwP, hpP, fun γ hγp => ?_, fun γ hγp hGoodγ => ?_⟩
    · have hγIns : γ ∈ insert β β :=
        (ZFSet.pair_mem_prod.mp (((mem_fsDomain hInsM).mp hpP).2.1 (mem_dom.mp hγp).choose_spec)).1
      rcases ZFSet.mem_insert_iff.mp hγIns with rfl | hγβ
      · exact mem_dom.mpr ⟨ζ, ZFSet.mem_insert _ _⟩
      · have hγRes : γ ∈ dom (restrict p β) := by
          obtain ⟨ξ, hγξ⟩ := mem_dom.mp hγp
          exact mem_dom.mpr ⟨ξ, mem_restrict.mpr ⟨hγξ, γ, hγβ, ξ, rfl⟩⟩
        have hγU := ((mem_fsIterLe_iff hβSub hβM).mp hup).2.2.1 hγRes
        obtain ⟨ξ, hγξ⟩ := mem_dom.mp hγU
        exact mem_dom.mpr ⟨ξ, ZFSet.mem_insert_of_mem _ hγξ⟩
    · have hγIns : γ ∈ insert β β :=
        (ZFSet.pair_mem_prod.mp (((mem_fsDomain hInsM).mp hpP).2.1 (mem_dom.mp hγp).choose_spec)).1
      rcases ZFSet.mem_insert_iff.mp hγIns with rfl | hγβ
      · rw [hwRes, hwAppβ]; exact hGoodβ hGoodγ hγp
      · have hγSubβ : γ ⊆ β := (isOrdinal_aleph2In.mem hβ2).isTransitive _ hγβ
        have hResW : restrict w γ = restrict u γ := by
          rw [← restrict_restrict_of_subset hγSubβ, hwRes]
        have hResP : restrict p γ = restrict (restrict p β) γ :=
          (restrict_restrict_of_subset hγSubβ).symm
        have hAppW : apply w γ = apply u γ := by
          have hγRes : γ ∈ dom (restrict p β) := by
            obtain ⟨ξ, hγξ⟩ := mem_dom.mp hγp
            exact mem_dom.mpr ⟨ξ, mem_restrict.mpr ⟨hγξ, γ, hγβ, ξ, rfl⟩⟩
          have hγU := ((mem_fsIterLe_iff hβSub hβM).mp hup).2.2.1 hγRes
          obtain ⟨ξ, hγξ⟩ := mem_dom.mp hγU
          rw [apply_eq_of_mem ((mem_fsDomain hInsM).mp hwP).2.2.1 (ZFSet.mem_insert_of_mem _ hγξ),
            apply_eq_of_mem huFn hγξ]
        have hAppP : apply p γ = apply (restrict p β) γ := by
          obtain ⟨ξ, hγξ⟩ := mem_dom.mp hγp
          have hpFn := ((mem_fsDomain hInsM).mp hpP).2.2.1
          rw [apply_eq_of_mem hpFn hγξ, apply_eq_of_mem
            ((mem_fsDomain hβM).mp (restrict_mem_fsDomain hInsM hβM hβSubIns hpP)).2.2.1
            (mem_restrict.mpr ⟨hγξ, γ, hγβ, ξ, rfl⟩)]
        have hγRes : γ ∈ dom (restrict p β) := by
          obtain ⟨ξ, hγξ⟩ := mem_dom.mp hγp
          exact mem_dom.mpr ⟨ξ, mem_restrict.mpr ⟨hγξ, γ, hγβ, ξ, rfl⟩⟩
        rw [hResW, hAppW, hAppP]
        exact ((mem_fsIterLe_iff hβSub hβM).mp hup).2.2.2 γ hγRes hGoodγ
  exact ⟨hwP, hwRes, hwLe⟩

section

variable {book α β : ZFSet.{u}} {hb : book ∈ M}
  {hbf : ZFSet.IsFunc (aleph2In M) (fsNicePreorders M) book}
  {hα : α ∈ insert (aleph2In M) (aleph2In M)} {hβ : β ∈ insert (aleph2In M) (aleph2In M)}

/-- Every stage is an ordinal. -/
theorem ordinal (hα : α ∈ insert (aleph2In M) (aleph2In M)) : ZFSet.IsOrdinal α := by
  rcases ZFSet.mem_insert_iff.mp hα with rfl | h
  · exact isOrdinal_aleph2In
  · exact isOrdinal_aleph2In.mem h

/-- Every stage belongs to the model. -/
theorem stage_mem (hα : α ∈ insert (aleph2In M) (aleph2In M)) : α ∈ M := by
  rcases ZFSet.mem_insert_iff.mp hα with rfl | h
  · exact aleph2In_mem
  · exact trans aleph2In_mem h

/-- Every stage is a subset of `ω₂`. -/
theorem stage_sub (hα : α ∈ insert (aleph2In M) (aleph2In M)) : α ⊆ aleph2In M := by
  rcases ZFSet.mem_insert_iff.mp hα with rfl | h
  · exact fun _ h ↦ h
  · exact isOrdinal_aleph2In.isTransitive _ h

/-- The successor of a member of an ordinal is at most that ordinal. -/
theorem succ_mem_insert {γ : ZFSet.{u}} (ho : ZFSet.IsOrdinal α) (hγ : γ ∈ α) :
    insert γ γ ∈ insert α α := by
  have hs : ZFSet.IsOrdinal (insert γ γ) := ZFSet.isOrdinal_succ (ho.mem hγ)
  rcases hs.mem_trichotomous ho with h | h | h
  · exact ZFSet.mem_insert_of_mem _ h
  · exact h ▸ ZFSet.mem_insert _ _
  · rcases ZFSet.mem_insert_iff.mp h with rfl | h
    · exact (ZFSet.mem_irrefl _ hγ).elim
    · exact (ZFSet.mem_asymm h hγ).elim

/-- The successor of a member of a stage is a stage. -/
theorem succ_stage {γ : ZFSet.{u}} (hα : α ∈ insert (aleph2In M) (aleph2In M)) (hγ : γ ∈ α) :
    insert γ γ ∈ insert (aleph2In M) (aleph2In M) := by
  rcases ZFSet.mem_insert_iff.mp (succ_mem_insert (ordinal hα) hγ) with h | h
  · exact h ▸ hα
  · exact ZFSet.mem_insert_of_mem _ (stage_sub hα h)

/-- The part of a filter below a stage. -/
@[expose] def res (M : Set ZFSet.{u}) [TransitiveModel M] (G : Set ZFSet.{u}) (β : ZFSet.{u}) :
    Set ZFSet.{u} :=
  {p | p ∈ G ∧ p ∈ fsDomain M β}

/-- A condition is stronger than each of its restrictions. -/
theorem le_restrict (hs : β ⊆ α) (hβ : β ∈ insert (aleph2In M) (aleph2In M)) {p : ZFSet.{u}}
    (hp : p ∈ fsDomain M α) : (fsIterPoset M book hb hbf α hα).Le p (restrict p β) := by
  have hr := restrict_mem_fsDomain (stage_mem hα) (stage_mem hβ) hs hp
  have h := (fsIter_compat_of_le_restrict hα hβ hs hp hr
    ((fsIterPoset M book hb hbf β hβ).le_refl _ hr)).2.2.1
  have he : restrict p β ∪ (p \ restrict p β) = p := by
    ext z
    by_cases hz : z ∈ restrict p β
    · simp [hz, (mem_restrict.mp hz).1]
    · simp [hz]
  rwa [he] at h

/-- Restrictions of members of a generic filter belong to its part below the stage. -/
theorem restrict_mem_res {G : Set ZFSet.{u}} (hG : IsGeneric (fsIterPoset M book hb hbf α hα) G)
    (hs : β ⊆ α) (hβ : β ∈ insert (aleph2In M) (aleph2In M)) {p : ZFSet.{u}} (hp : p ∈ G) :
    restrict p β ∈ res M G β := by
  have hpα := hG.subset hp
  have hr := restrict_mem_fsDomain (stage_mem hα) (stage_mem hβ) hs hpα
  exact ⟨hG.upward hp (fsDomain_mono (stage_mem hβ) (stage_mem hα) hs hr)
    (le_restrict hs hβ hpα), hr⟩

/-- Two conditions are compatible when their restrictions have a common extension and their
domains are disjoint above. -/
theorem compat_of_restrict (hs : β ⊆ α) (hβ : β ∈ insert (aleph2In M) (aleph2In M))
    {p q r : ZFSet.{u}} (hp : p ∈ fsDomain M α) (hq : q ∈ fsDomain M α)
    (hd : dom p ∩ dom q ⊆ β) (hr : r ∈ fsDomain M β)
    (h1 : (fsIterPoset M book hb hbf β hβ).Le r (restrict p β))
    (h2 : (fsIterPoset M book hb hbf β hβ).Le r (restrict q β)) :
    (fsIterPoset M book hb hbf α hα).Compat p q := by
  by_cases he : β = α
  · subst he
    rw [restrict_eq_self_of_mem_fsDomain (stage_mem hβ) hp] at h1
    rw [restrict_eq_self_of_mem_fsDomain (stage_mem hβ) hq] at h2
    exact ⟨r, hr, h1, h2⟩
  · have hβα : β ∈ α := by
      rcases (ordinal hβ).mem_trichotomous (ordinal hα) with h | h | h
      · exact h
      · exact (he h).elim
      · exact (ZFSet.mem_irrefl _ (hs h)).elim
    exact b3_fsIter_limit_amalgamate hb hbf hα hβα hp hq hd hr hβ h1 h2

/-- The domain of a condition is a subset of its stage. -/
theorem mem_dom_or_lt {p γ : ZFSet.{u}} (hα : α ∈ insert (aleph2In M) (aleph2In M))
    (hp : p ∈ fsDomain M α) (h : γ ∈ dom p) : γ ∈ α := by
  obtain ⟨ξ, h⟩ := mem_dom.mp h
  exact (ZFSet.pair_mem_prod.mp (((mem_fsDomain (stage_mem hα)).mp hp).2.1 h)).1

end

section Succ

variable {M : CTM.{u}} {book β : ZFSet.{u}} {hb : book ∈ M.carrier}
  {hbf : ZFSet.IsFunc (aleph2In M.carrier) (fsNicePreorders M.carrier) book}
  {hβ : β ∈ aleph2In M.carrier}
  {hα : insert β β ∈ insert (aleph2In M.carrier) (aleph2In M.carrier)}

/-- The relation at the last coordinate is decided by the filter below. -/
theorem mem_rel_iff {K : Set ZFSet.{u}}
    (hK : IsGeneric (fsIterPoset M.carrier book hb hbf β (ZFSet.mem_insert_of_mem _ hβ)) K)
    {ξ η : ZFSet.{u}} (hξ : ξ ∈ aleph1In M.carrier) (hη : η ∈ aleph1In M.carrier) :
    ZFSet.pair ξ η ∈ fsEvalRel M.carrier (apply book β)
      (genericSet (fsIterPoset M.carrier book hb hbf β (ZFSet.mem_insert_of_mem _ hβ)) K) ↔
    ∃ r ∈ K, FSNameMem (fsDomain M.carrier β) (fsIterLe M.carrier book β) (apply book β) r ξ η := by
  constructor
  · intro h
    obtain ⟨-, -, t, ht, htK⟩ := mem_fsEvalRel.mp h
    have htK := (mem_genericSet hK.subset).mp htK
    exact ⟨t, htK, fun q hq hqt ↦ ⟨q, hq, (fsIterPoset M.carrier book hb hbf β
      (ZFSet.mem_insert_of_mem _ hβ)).le_refl q hq, t, ht, hK.subset htK, hqt⟩⟩
  · rintro ⟨r, hr, h⟩
    exact (fsNameMem_iff_forall_generic M hb hbf (ZFSet.mem_insert_of_mem _ hβ)
      (apply_mem_codomain hbf hβ) (hK.subset hr) hξ hη).mp h K hK hr

/-- The last value of a condition is a countable ordinal. -/
theorem apply_mem_aleph1 (hα : insert β β ∈ insert (aleph2In M.carrier) (aleph2In M.carrier))
    {p : ZFSet.{u}} (hp : p ∈ fsDomain M.carrier (insert β β))
    (h : β ∈ dom p) : apply p β ∈ aleph1In M.carrier := by
  have hp := (mem_fsDomain (stage_mem hα)).mp hp
  exact (ZFSet.pair_mem_prod.mp (hp.2.1 (pair_apply_mem hp.2.2.1 h))).2

/-- Two conditions whose restrictions are in the filter have a common extension with a
prescribed last value below both last values. -/
theorem exists_ext {K : Set ZFSet.{u}}
    (hK : IsGeneric (fsIterPoset M.carrier book hb hbf β (ZFSet.mem_insert_of_mem _ hβ)) K)
    {p q ζ : ZFSet.{u}} (hp : p ∈ fsDomain M.carrier (insert β β))
    (hq : q ∈ fsDomain M.carrier (insert β β)) (hpK : restrict p β ∈ K) (hqK : restrict q β ∈ K)
    (hζ : ζ ∈ aleph1In M.carrier)
    (h1 : β ∈ dom p → ZFSet.pair ζ (apply p β) ∈ fsEvalRel M.carrier (apply book β)
      (genericSet (fsIterPoset M.carrier book hb hbf β (ZFSet.mem_insert_of_mem _ hβ)) K))
    (h2 : β ∈ dom q → ZFSet.pair ζ (apply q β) ∈ fsEvalRel M.carrier (apply book β)
      (genericSet (fsIterPoset M.carrier book hb hbf β (ZFSet.mem_insert_of_mem _ hβ)) K)) :
    ∃ w ∈ fsDomain M.carrier (insert β β), restrict w β ∈ K ∧ ZFSet.pair β ζ ∈ w ∧
      (fsIterPoset M.carrier book hb hbf (insert β β) hα).Le w p ∧
      (fsIterPoset M.carrier book hb hbf (insert β β) hα).Le w q := by
  let P := fsIterPoset M.carrier book hb hbf β (ZFSet.mem_insert_of_mem _ hβ)
  have key {p : ZFSet.{u}} (hp : p ∈ fsDomain M.carrier (insert β β))
      (h : β ∈ dom p → ZFSet.pair ζ (apply p β) ∈ fsEvalRel M.carrier (apply book β)
        (genericSet P K)) : ∃ r ∈ K, β ∈ dom p → FSNameMem (fsDomain M.carrier β)
          (fsIterLe M.carrier book β) (apply book β) r ζ (apply p β) := by
    by_cases hd : β ∈ dom p
    · obtain ⟨r, hr, h⟩ := (mem_rel_iff (hβ := hβ) hK hζ (apply_mem_aleph1 hα hp hd)).mp (h hd)
      exact ⟨r, hr, fun _ ↦ h⟩
    · exact ⟨∅, hK.one_mem, fun h ↦ (hd h).elim⟩
  obtain ⟨r, hr, hr'⟩ := key hp h1
  obtain ⟨s, hs, hs'⟩ := key hq h2
  obtain ⟨a, ha, ha1, ha2⟩ := hK.directed hpK hqK
  obtain ⟨b, hb', hb1, hb2⟩ := hK.directed hr hs
  obtain ⟨c, hc, hca, hcb⟩ := hK.directed ha hb'
  have hmono {x r ξ η : ZFSet.{u}} (hcr : P.Le c r) (h : FSNameMem (fsDomain M.carrier β)
      (fsIterLe M.carrier book β) x r ξ η) : FSNameMem (fsDomain M.carrier β)
      (fsIterLe M.carrier book β) x c ξ η := fun q hq hqc ↦ h q hq (P.le_trans hqc hcr)
  obtain ⟨hw, hwr, hle⟩ := insert_spec hb hbf hβ hα (hK.subset hc) hζ
  refine ⟨_, hw, by rwa [hwr], ZFSet.mem_insert _ _, hle p hp (P.le_trans hca ha1) fun _ h ↦ ?_,
    hle q hq (P.le_trans hca ha2) fun _ h ↦ ?_⟩
  · exact hmono (P.le_trans hcb hb1) (hr' h)
  · exact hmono (P.le_trans hcb hb2) (hs' h)

/-- A stronger condition has a stronger last value. -/
theorem last_rel {K : Set ZFSet.{u}}
    (hK : IsGeneric (fsIterPoset M.carrier book hb hbf β (ZFSet.mem_insert_of_mem _ hβ)) K)
    (hgood : FSStageGood M.carrier β (fsIterLe M.carrier book β) (apply book β))
    {p q η : ZFSet.{u}} (hle : (fsIterPoset M.carrier book hb hbf (insert β β) hα).Le p q)
    (hpK : restrict p β ∈ K) (hq : ZFSet.pair β η ∈ q) :
    ∃ ξ, ZFSet.pair β ξ ∈ p ∧ ZFSet.pair ξ η ∈ fsEvalRel M.carrier (apply book β)
      (genericSet (fsIterPoset M.carrier book hb hbf β (ZFSet.mem_insert_of_mem _ hβ)) K) := by
  have hM := stage_mem hα
  have h := (mem_fsIterLe_iff (stage_sub hα) hM).mp hle
  have hqd : β ∈ dom q := mem_dom.mpr ⟨_, hq⟩
  have hpd := h.2.2.1 hqd
  have hqa := apply_eq_of_mem ((mem_fsDomain hM).mp h.2.1).2.2.1 hq
  refine ⟨apply p β, pair_apply_mem ((mem_fsDomain hM).mp h.1).2.2.1 hpd, ?_⟩
  refine (mem_rel_iff (hβ := hβ) hK (apply_mem_aleph1 hα h.1 hpd)
    (hqa ▸ apply_mem_aleph1 hα h.2.1 hqd)).mpr ⟨_, hpK, ?_⟩
  exact hqa ▸ h.2.2.2 β hqd hgood

end Succ

end FSCond

end TopologyByExample.Forcing
