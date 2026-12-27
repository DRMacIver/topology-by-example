/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.ConvergenceModels.StageReflect
public import TopologyByExample.Forcing.JointProfiles.TowerMathias
public import TopologyByExample.Forcing.ProperIteration.Alternate
public import TopologyByExample.Forcing.SouslinFree.Countable.ProperStep
import TopologyByExample.Forcing.PPoint.Chain
import TopologyByExample.Forcing.PartitionForcing.Definability

/-!
# Posets which keep towers

A tower of length `ω₁` without infinite pseudointersection gets none from a countable poset, and
none from a totally proper poset, since the latter adds no reals. If all iterands of a countable
support iteration of length `ω₂` are proper and keep towers, then a tower without infinite
pseudointersection in an intermediate model has none in the last model.

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver.
-/

public section

universe u

namespace TopologyByExample.Forcing

open _root_.TopologyByExample.Forcing.TransitiveModel ProperIteration RowHitting MillerReflect

variable {T : ZFSet.{u}}

/-- The poset adds no infinite pseudointersection to a tower of length `ω₁` which has none. -/
@[expose] def KeepsTowers (N : CTM.{u}) (Q : ForcingPoset N.carrier) : Prop :=
  ∀ T ∈ N.carrier, IsTowerOn (aleph1In N.carrier) T → FreeIn N.carrier T →
    ∀ H (hH : IsGeneric Q H), FreeIn (N.extend Q hH).carrier T

/-- Mathias forcing keeps towers. -/
theorem keepsTowers_mathias (N : CTM.{u}) : KeepsTowers N (mathiasPoset N.carrier) :=
  fun _ hT h hf _ hH ↦ freeIn_mathias hH hT h hf

/-- Totally proper posets keep towers. -/
theorem _root_.TopologyByExample.Forcing.RowHitting.TotallyProper.keepsTowers {N : CTM.{u}}
    {Q : ForcingPoset N.carrier} (h : TotallyProper N.carrier Q) : KeepsTowers N Q := by
  intro T _ _ hf H hH A hA hi
  refine hf A ?_ hi
  obtain ⟨E, hE, hmono, hAE⟩ := exists_decisions N Q hH hA omega_mem
  have hQ := Q.P_mem
  have hle := Q.le_mem
  obtain ⟨S, hSH, hS, -⟩ := hH.meets_definable_denseBelow hH.one_mem (Q := RowHitting.Settles Q E)
    (by unfold RowHitting.Settles; unfold ForcingPoset.Le; zfdef) fun q hq _ ↦ by
      obtain ⟨S, hS, hs⟩ := h.exists_settles hE hq
      exact ⟨S, hS.mem_left, hS, hs⟩
  have hSN : S ∈ N.carrier := trans hQ (hH.subset hSH)
  have he : A = ZFSet.sep (fun j ↦ ∃ a ∈ Q.P, ZFSet.pair S a ∈ Q.le ∧ ZFSet.pair a j ∈ E)
      ZFSet.omega := by
    ext j
    refine ⟨fun hj ↦ ?_, fun hj ↦ ?_⟩
    · have hjω := hi.1 hj
      obtain ⟨p, hp, hpj⟩ := (hAE j hjω).mp hj
      refine ZFSet.mem_sep.mpr ⟨hjω, (hS j hjω).resolve_right fun hno ↦ ?_⟩
      obtain ⟨r, hr, hrS, hrp⟩ := hH.directed hSH hp
      exact hno r hrS.mem_left hrS (hmono p r j hrp hpj)
    · obtain ⟨hjω, a, ha, hSa, haj⟩ := ZFSet.mem_sep.mp hj
      exact (hAE j hjω).mpr ⟨a, hH.upward hSH ha hSa, haj⟩
  rw [he]
  exact sep_mem_of_definable (by zfdef) omega_mem

/-- Countable posets keep towers. -/
theorem keepsTowers_of_countable {N : CTM.{u}} {Q : ForcingPoset N.carrier}
    (hc : IsCountableIn N.carrier Q.P) : KeepsTowers N Q := by
  intro T hT ht hf H hH A hA hi
  by_contra! hno
  obtain ⟨E, hE, hmono, hAE⟩ := exists_decisions N Q hH hA omega_mem
  have hω : ZFSet.omega.{u} ∈ N.carrier := omega_mem
  have hQ := Q.P_mem
  have hle := Q.le_mem
  have hκ : aleph1In N.carrier ∈ N.carrier := aleph1In_mem
  -- Some condition forces the new set to be infinite.
  obtain ⟨q₀, hq₀, hq₀i, -⟩ := hH.meets_definable_denseBelow hH.one_mem
    (Q := fun q ↦ (∀ m ∈ ZFSet.omega, ∀ r ∈ Q.P, ZFSet.pair r q ∈ Q.le → ∃ s ∈ Q.P,
        ZFSet.pair s r ∈ Q.le ∧ ∃ j ∈ ZFSet.omega, m ∈ j ∧ ZFSet.pair s j ∈ E) ∨
      ∃ m ∈ ZFSet.omega, ∀ s ∈ Q.P, ZFSet.pair s q ∈ Q.le → ∀ j ∈ ZFSet.omega, m ∈ j →
        ZFSet.pair s j ∉ E) (by zfdef) fun q hq _ ↦ by
      by_cases h : ∀ m ∈ ZFSet.omega, ∀ r ∈ Q.P, ZFSet.pair r q ∈ Q.le → ∃ s ∈ Q.P,
        ZFSet.pair s r ∈ Q.le ∧ ∃ j ∈ ZFSet.omega, m ∈ j ∧ ZFSet.pair s j ∈ E
      · exact ⟨q, hq, Q.le_refl q hq, .inl h⟩
      · push Not at h
        obtain ⟨m, hm, r, hr, hrq, h⟩ := h
        exact ⟨r, hr, hrq, .inr ⟨m, hm, h⟩⟩
  have hq₀i := hq₀i.resolve_right fun ⟨m, hm, h⟩ ↦ by
    obtain ⟨j, hj, hmj⟩ := hi.2 m hm
    obtain ⟨p, hp, hpj⟩ := (hAE j (hi.1 hj)).mp hj
    obtain ⟨r, -, hrq, hrp⟩ := hH.directed hq₀ hp
    exact h r hrq.mem_left hrq j (hi.1 hj) hmj (hmono p r j hrp hpj)
  -- The members of the tower which a condition puts above the new set from some point on.
  let Φ (z ξ : ZFSet.{u}) := ∃ q ∈ Q.P, ∃ m ∈ ZFSet.omega, z = ZFSet.pair q m ∧
    ∃ x ∈ ran T, ZFSet.pair ξ x ∈ T ∧ ∀ r ∈ Q.P, ZFSet.pair r q ∈ Q.le → ∀ j ∈ ZFSet.omega,
      m ∈ j → ZFSet.pair r j ∈ E → j ∈ x
  have hrT := ran_mem hT
  have hbd (q) (hq : Q.Le q q₀) (m) (hm : m ∈ ZFSet.omega) :
      ∃ β ∈ aleph1In N.carrier, ∀ ξ, Φ (ZFSet.pair q m) ξ → ξ ∈ β := by
    have hqP := hq.mem_left
    have hqN := trans hQ hqP
    have hmN : m ∈ N.carrier := trans hω hm
    let J := ZFSet.sep (fun j ↦ m ∈ j ∧ ∃ r ∈ Q.P, ZFSet.pair r q ∈ Q.le ∧ ZFSet.pair r j ∈ E)
      ZFSet.omega
    have hJ : J ∈ N.carrier := sep_mem_of_definable (by zfdef) hω
    obtain ⟨β, y, hy, hJy⟩ := hf J hJ ⟨ZFSet.sep_subset, fun n hn ↦ by
      obtain ⟨k, hk, hmk, hnk⟩ : ∃ k ∈ ZFSet.omega, m ⊆ k ∧ n ⊆ k := by
        rcases (isOrdinal_omega.mem hm).mem_trichotomous (isOrdinal_omega.mem hn) with h | rfl | h
        · exact ⟨n, hn, (isOrdinal_omega.mem hn).isTransitive _ h, fun _ h ↦ h⟩
        · exact ⟨m, hm, fun _ h ↦ h, fun _ h ↦ h⟩
        · exact ⟨m, hm, fun _ h ↦ h, (isOrdinal_omega.mem hm).isTransitive _ h⟩
      obtain ⟨s, hs, hsq, j, hj, hkj, hsj⟩ := hq₀i _ (ZFSet.omega_succ hk) q hqP hq
      have hjo := isOrdinal_omega.mem hj
      have hlt {a : ZFSet.{u}} (ha : a ∈ ZFSet.omega) (hak : a ⊆ k) : a ∈ j := by
        rcases ((isOrdinal_omega.mem ha).subset_iff_eq_or_mem (isOrdinal_omega.mem hk)).mp hak
          with rfl | h
        · exact hjo.isTransitive _ hkj (ZFSet.mem_insert _ _)
        · exact hjo.isTransitive _ hkj (ZFSet.mem_insert_of_mem _ h)
      exact ⟨j, ZFSet.mem_sep.mpr ⟨hj, hlt hm hmk, s, hs, hsq, hsj⟩, hlt hn hnk⟩⟩
    have hβ := (ht.mem _ _ hy).1
    refine ⟨β, hβ, ?_⟩
    rintro ξ ⟨q', -, m', -, he, x, -, hx, h⟩
    obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp he
    by_contra hξ
    have hJx : J ⊆ x := fun j hj ↦ by
      obtain ⟨hjω, hmj, r, hr, hrq, hrj⟩ := ZFSet.mem_sep.mp hj
      exact h r hr hrq j hjω hmj hrj
    have hle : β ∈ ξ ∨ β = ξ := by
      have ho := isOrdinal_aleph1In (M := N.carrier)
      rcases (ho.mem hβ).mem_trichotomous (ho.mem (ht.mem _ _ hx).1) with h | h | h
      exacts [.inl h, .inr h, (hξ h).elim]
    exact hJy ((AlmostSubset.of_subset hJx).trans (ht.anti _ _ _ _ hy hx hle) ZFSet.sep_subset)
  -- Countably many bounds have a common bound.
  let I := ZFSet.sep (fun z ↦ ∃ q ∈ Q.P, ∃ m ∈ ZFSet.omega, z = ZFSet.pair q m ∧
    ZFSet.pair q q₀ ∈ Q.le) (ZFSet.prod Q.P ZFSet.omega)
  have hq₀N := trans hQ (hH.subset hq₀)
  have hPω := prod_mem hQ hω
  have hI : I ∈ N.carrier := sep_mem_of_definable (by zfdef) hPω
  obtain ⟨g, hg, hgf, hgs⟩ := Singular.select_rel hI hκ
    (R := fun z β ↦ ∀ ξ ∈ aleph1In N.carrier, Φ z ξ → ξ ∈ β) (by unfold Φ; zfdef) fun z hz ↦ by
      obtain ⟨-, q, -, m, hm, rfl, hq⟩ := ZFSet.mem_sep.mp hz
      obtain ⟨β, hβ, h⟩ := hbd q hq m hm
      exact ⟨β, hβ, fun ξ _ ↦ h ξ⟩
  have hIc : IsCountableIn N.carrier I :=
    hasInjectionIn_trans hI hPω hω (hasInjectionIn_of_subset hI ZFSet.sep_subset)
      (isCountableIn_prod hQ hω hc (isCountableIn_omega))
  obtain ⟨β, hβ, hb⟩ := exists_bound_of_isCountableIn_aleph1 (ran_mem hg) (fun ξ hξ ↦ by
    obtain ⟨x, hx⟩ := mem_ran.mp hξ
    exact (ZFSet.pair_mem_prod.mp (hgf.1 hx)).2)
    (hasInjectionIn_trans (ran_mem hg) hI hω (hasInjectionIn_ran_of_func hI hg hgf) hIc)
  obtain ⟨y, hy⟩ := ht.total β hβ
  obtain ⟨m, hm, hAy⟩ := hno β y hy
  have hyN : y ∈ N.carrier := trans hrT (mem_ran.mpr ⟨β, hy⟩)
  have hmN : m ∈ N.carrier := trans hω hm
  -- Some condition below `q₀` forces the inclusion in the member with this index.
  obtain ⟨q, hq, hqy, hqq⟩ := hH.meets_definable_denseBelow hq₀
    (Q := fun q ↦ (∀ r ∈ Q.P, ZFSet.pair r q ∈ Q.le → ∀ j ∈ ZFSet.omega, m ∈ j →
        ZFSet.pair r j ∈ E → j ∈ y) ∨
      ∃ j ∈ ZFSet.omega, m ∈ j ∧ ZFSet.pair q j ∈ E ∧ j ∉ y) (by zfdef) fun q hq _ ↦ by
      by_cases h : ∀ r ∈ Q.P, ZFSet.pair r q ∈ Q.le → ∀ j ∈ ZFSet.omega, m ∈ j →
        ZFSet.pair r j ∈ E → j ∈ y
      · exact ⟨q, hq, Q.le_refl q hq, .inl h⟩
      · push Not at h
        obtain ⟨r, hr, hrq, j, hj, hmj, hrj, hjy⟩ := h
        exact ⟨r, hr, hrq, .inr ⟨j, hj, hmj, hrj, hjy⟩⟩
  have hqy := hqy.resolve_right fun ⟨j, hj, hmj, hqj, hjy⟩ ↦
    hjy (hAy j ((hAE j hj).mpr ⟨q, hq, hqj⟩) hmj)
  have hqP := hH.subset hq
  have hz : ZFSet.pair q m ∈ I := ZFSet.mem_sep.mpr
    ⟨ZFSet.pair_mem_prod.mpr ⟨hqP, hm⟩, q, hqP, m, hm, rfl, hqq⟩
  have hp := pair_apply_mem (isFunction_of_isFunc hgf) ((dom_eq_of_isFunc hgf).symm ▸ hz)
  have h1 := hgs _ _ hp β hβ ⟨q, hqP, m, hm, rfl, y, mem_ran.mpr ⟨β, hy⟩, hy, hqy⟩
  exact ZFSet.mem_asymm h1 (hb _ (mem_ran.mpr ⟨_, hp⟩))

/-- **Iterations keep towers.** If all iterands are proper and keep towers, then a free tower of an
intermediate model stays free. -/
theorem freeIn_csIter {M : CTM.{u}} {S : CSIterSpec M (aleph2In M.carrier)} {G : Set ZFSet.{u}}
    (hprop : CSIterAllProper M S)
    (hS : ∀ γ (hγ : γ ∈ aleph2In M.carrier) K
      (hK : IsGeneric (csIterPoset M S (ZFSet.mem_insert_of_mem _ hγ)) K),
      KeepsTowers (M.extend _ hK) ((csIterStageQ M S hγ).eval hK))
    (hG : IsGeneric (csIterPoset M S (ZFSet.mem_insert _ _)) G) {α : ZFSet.{u}}
    (hα : α ∈ aleph2In M.carrier) (hT : T ∈ (StageReflect.stage hG hα).carrier)
    (h : IsTowerOn (aleph1In (StageReflect.stage hG hα).carrier) T)
    (hf : FreeIn (StageReflect.stage hG hα).carrier T) : FreeIn (M.extend _ hG).carrier T := by
  have hs := isLimitOrdinal_aleph2In.2.2 _ hα
  have hi := ZFSet.mem_insert_of_mem (aleph2In M.carrier) hs
  have hJ := generic_upTo hG hs
  have hK := generic_upTo hG hα
  let s : CSIterSucc.Stage := ⟨M, _, S, α, hα, hi, _, hJ⟩
  have hk : s.K = {p | p ∈ s.pre.P ∧ p ∈ G} := by
    refine Set.ext fun _ ↦ ⟨fun h ↦ ⟨h.1, h.2.2⟩, fun h ↦ ⟨h.1, ?_, h.2⟩⟩
    exact csIterP_mono S s.index_mem (csIter_mem_M S hi) s.lo_subset h.1
  obtain ⟨H, hH, he, -⟩ := s.split hK hk rfl
  have he : (M.extend _ hJ).carrier = ((StageReflect.stage hG hα).extend _ hH).carrier := he
  have h1 := iter_aleph1 hprop (ZFSet.mem_insert_of_mem _ hα) hK
  have hf' := hS α hα _ hK T hT h hf H hH
  exact freeIn_iterate (S := S) hprop (fun γ hγ ↦ isLimitOrdinal_aleph2In.2.2 _ hγ)
    (fun γ hγ K hK T hT h hf ↦ hS γ hγ K hK T hT h hf) hα hi (ZFSet.mem_insert _ _)
    (csIter_subset_kappa S hi) hG (T := T)
    (he.symm.subset (subset_genericExtension _ hH.one_mem hT)) (h1 ▸ h) (hf'.mono he.subset)

end TopologyByExample.Forcing
