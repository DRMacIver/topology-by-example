/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.PartitionForcing.Poset
import TopologyByExample.Forcing.Internal.ElementarySeparation

/-!
# Meeting dense sets of a submodel by finite sets

A forcing poset is reflecting if countably many open dense sets, each of which belongs to a
countable elementary submodel `N`, are met below a single condition by finite subsets of `N`. This
implies properness, and it is the property behind the proof that forcing with trees whose
splitting grows adds no unbounded function. Finitely decisive posets are reflecting.

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public section

universe u

namespace TopologyByExample.Forcing.PartitionForcing.Different

open TransitiveModel PPointLimit

variable {V : Set ZFSet.{u}} [TransitiveModel V] {Q : ForcingPoset V}

/-- The set of second members of the pairs in `D` with first member `n`. -/
noncomputable def sec (D n : ZFSet.{u}) : ZFSet.{u} :=
  ZFSet.sep (fun a ↦ ZFSet.pair n a ∈ D) (ran D)

/-- Membership in a section. -/
theorem mem_sec {D a n : ZFSet.{u}} : a ∈ sec D n ↔ ZFSet.pair n a ∈ D :=
  ZFSet.mem_sep.trans ⟨And.right, fun h ↦ ⟨mem_ran.mpr ⟨n, h⟩, h⟩⟩

/-- Sections belong to the model. -/
theorem sec_mem {D n : ZFSet.{u}} (hD : D ∈ V) (hn : n ∈ V) : sec D n ∈ V :=
  sep_mem_of_definable (by zfdef) (ran_mem hD)

/-- Countably many open dense sets belonging to a countable elementary submodel `N` are met below
some condition by finite subsets of `N`. -/
def Reflecting (V : Set ZFSet.{u}) [TransitiveModel V] (Q : ForcingPoset V) : Prop :=
  ∀ θ N, Model V θ N → Q.P ∈ N → Q.le ∈ N → ∀ D ∈ V, (∀ n : ℕ, sec D (zfNat n) ∈ N) →
    (∀ n a, ZFSet.pair n a ∈ D → a ∈ Q.P) →
    (∀ n a b, ZFSet.pair n a ∈ D → Q.Le b a → ZFSet.pair n b ∈ D) →
    (∀ (n : ℕ), ∀ r ∈ Q.P, ∃ a, ZFSet.pair (zfNat n) a ∈ D ∧ Q.Le a r) →
    ∀ p ∈ N, p ∈ Q.P → ∃ q, Q.Le q p ∧ ∃ A ∈ V, A ⊆ D ∧ (∀ n a, ZFSet.pair n a ∈ A → a ∈ N) ∧
      ∀ n : ℕ, {a | ZFSet.pair (zfNat n) a ∈ A}.Finite ∧
        ∀ r, Q.Le r q → ∃ a, ZFSet.pair (zfNat n) a ∈ A ∧ Q.Compat r a

/-- Finitely meeting posets are reflecting. -/
theorem _root_.TopologyByExample.Forcing.PartitionForcing.FinitelyMeeting.reflecting
    (hQ : FinitelyMeeting V Q) : Reflecting V Q := by
  intro θ N hm hP hL D hD hDN hDP _ hdense p hpN hp
  have hNV := hm.elem.1
  let D' := ZFSet.sep (fun z ↦ ∃ n ∈ ZFSet.omega.{u}, ∃ a ∈ N, z = ZFSet.pair n a) D
  have hDi {n a} (h : ZFSet.pair n a ∈ D') : a ∈ N := by
    obtain ⟨-, m, -, b, hb, he⟩ := ZFSet.mem_sep.mp h
    exact (ZFSet.pair_inj.mp he).2 ▸ hb
  obtain ⟨q, hqp, A, hA, hAD, h⟩ := hQ θ N hm hP hL D' (sep_mem_of_definable (by zfdef) hD)
    (fun n a h ↦ ⟨hDi h, hDP n a (ZFSet.mem_sep.mp h).1⟩) (fun n hn r hrN hr ↦ by
      obtain ⟨n, rfl⟩ := mem_omega_iff.mp hn
      obtain ⟨a, ha, haN, har⟩ := elemSubmodel_dense_witness hm.mem hm.regular hm.elem.2.2 Q hP hL
        (hDN n) (fun r hr ↦ by
          obtain ⟨a, ha, h⟩ := hdense n r hr
          exact ⟨a, mem_sec.mpr ha, h⟩) hr hrN
      exact ⟨a, ZFSet.mem_sep.mpr ⟨mem_sec.mp ha, _, hn, a, haN, rfl⟩, har⟩) p hpN hp
  exact ⟨q, hqp, A, hA, fun _ h ↦ (ZFSet.mem_sep.mp (hAD h)).1, fun n a h ↦ hDi (hAD h), h⟩

/-- Finitely decisive posets are reflecting. -/
theorem _root_.TopologyByExample.Forcing.PartitionForcing.FinitelyDecisive.reflecting
    (hQ : FinitelyDecisive V Q) : Reflecting V Q := hQ.finitelyMeeting.reflecting

/-- Reflecting posets are proper. -/
theorem Reflecting.isProper (hQ : Reflecting V Q) : IsProperIn V Q := by
  intro θ hθ hr h1 hpow N hel hP hL p hp hpN
  have hm : Model V θ N := ⟨hθ, hr, h1, hel⟩
  have hNV := hel.1
  have hPV := Q.P_mem
  have hle := definable_le Q
  obtain ⟨e, he, hen⟩ := hasSurjectionIn_of_hasInjectionIn hel.1 omega_mem hpN hel.2.1
  let Dense d := d ⊆ Q.P ∧ ∀ x ∈ Q.P, ∃ y ∈ d, Q.Le y x
  let D := ZFSet.pairSep (fun n a ↦ ∀ d ∈ N, ZFSet.pair n d ∈ e → Dense d → ∃ x ∈ d, Q.Le a x)
    ZFSet.omega Q.P
  have hD : D ∈ V := pairSep_mem (by unfold Dense; zfdef [hle]) omega_mem hPV
  have hDi {n a} : ZFSet.pair n a ∈ D ↔ n ∈ ZFSet.omega ∧ a ∈ Q.P ∧
      ∀ d ∈ N, ZFSet.pair n d ∈ e → Dense d → ∃ x ∈ d, Q.Le a x := by
    constructor
    · intro h
      obtain ⟨_, h₁, _, h₂, he, h⟩ := ZFSet.mem_pairSep.mp h
      obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp he
      exact ⟨h₁, h₂, h⟩
    · exact fun ⟨h₁, h₂, h⟩ ↦ ZFSet.mem_pairSep.mpr ⟨_, h₁, _, h₂, rfl, h⟩
  have hent (n : ℕ) : ∃ d ∈ N, ZFSet.pair (zfNat n) d ∈ e ∧
      ∀ d', ZFSet.pair (zfNat n) d' ∈ e → d' = d := by
    obtain ⟨d, hd⟩ := mem_dom.mp ((dom_eq_of_isFunc hen.1).symm ▸ zfNat_mem_omega n)
    exact ⟨d, (ZFSet.pair_mem_prod.mp (hen.1.1 hd)).2, hd,
      fun d' h ↦ (isFunction_of_isFunc hen.1).2 _ _ _ h hd⟩
  obtain ⟨q, hqp, A, -, hAD, hAN, hA⟩ := hQ θ N hm hP hL D hD (fun n ↦ by
      obtain ⟨d, hdN, hd, huniq⟩ := hent n
      by_cases hden : Dense d
      · have : sec D (zfNat n) = ZFSet.sep (fun a ↦ ∃ x ∈ d, Q.Le a x) Q.P := by
          ext a
          rw [mem_sec, hDi, ZFSet.mem_sep]
          exact ⟨fun h ↦ ⟨h.2.1, h.2.2 d hdN hd hden⟩, fun h ↦ ⟨zfNat_mem_omega n, h.1,
            fun d' _ h' _ ↦ huniq d' h' ▸ h.2⟩⟩
        rw [this]
        exact elemSubmodel_sep_mem_of_pureDelta0 hθ hr hm.omega hel hP
          (PureDelta0.bex 1 (PureDelta0.pair_mem 1 0 3)) [d, Q.le] (by simp [hdN, hL])
          fun _ _ ↦ Iff.rfl
      · have : sec D (zfNat n) = Q.P := by
          ext a
          rw [mem_sec, hDi]
          exact ⟨fun h ↦ h.2.1, fun h ↦ ⟨zfNat_mem_omega n, h,
            fun d' _ h' h'' ↦ (hden (huniq d' h' ▸ h'')).elim⟩⟩
        exact this ▸ hP)
    (fun n a h ↦ (hDi.mp h).2.1) (fun n a b h hb ↦ by
      obtain ⟨hn, -, h⟩ := hDi.mp h
      refine hDi.mpr ⟨hn, hb.mem_left, fun d hd hnd hden ↦ ?_⟩
      obtain ⟨x, hx, hax⟩ := h d hd hnd hden
      exact ⟨x, hx, hb.trans hax⟩) (fun n r hr ↦ by
      obtain ⟨d, hdN, hd, huniq⟩ := hent n
      by_cases hden : Dense d
      · obtain ⟨a, ha, har⟩ := hden.2 r hr
        exact ⟨a, hDi.mpr ⟨zfNat_mem_omega n, har.mem_left, fun d' _ h' _ ↦
          ⟨a, huniq d' h' ▸ ha, .refl har.mem_left⟩⟩, har⟩
      · exact ⟨r, hDi.mpr ⟨zfNat_mem_omega n, hr,
          fun d' _ h' h'' ↦ (hden (huniq d' h' ▸ h'')).elim⟩, .refl hr⟩) p hpN hp
  refine ⟨q, hqp.mem_left, hqp, hqp.mem_left, fun d hdN hds hdd v hv ↦ ?_⟩
  obtain ⟨n, hn, hnd⟩ := hen.2 d hdN
  obtain ⟨n, rfl⟩ := mem_omega_iff.mp hn
  obtain ⟨a, ha, w, hw, hwv, hwa⟩ := (hA n).2 v hv
  obtain ⟨x, hx, hax⟩ := (hDi.mp (hAD ha)).2.2 d hdN hnd ⟨hds, hdd⟩
  obtain ⟨x, hxN, hx⟩ := hm.pick (hm.section_mem hdN hL (hAN _ _ ha))
    ⟨x, ZFSet.mem_sep.mpr ⟨hx, hax⟩⟩
  obtain ⟨hx, hax⟩ := ZFSet.mem_sep.mp hx
  exact ⟨x, ZFSet.mem_inter.mpr ⟨hx, hxN⟩, w, hw, hwv, hwa.trans hax⟩

end TopologyByExample.Forcing.PartitionForcing.Different
