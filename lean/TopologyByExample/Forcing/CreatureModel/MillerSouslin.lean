/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.PartitionForcing.Different.Wide
public import TopologyByExample.Forcing.SouslinFree.Countable.MillerStep
import TopologyByExample.Forcing.Miller.Proper
import TopologyByExample.Forcing.MixedIteration.Basic
import TopologyByExample.Forcing.PartitionForcing.Definability
import TopologyByExample.Forcing.PartitionForcing.SouslinIterate
import TopologyByExample.Forcing.PPoint.LimitDense
import TopologyByExample.Forcing.ProperPreservation.Decided

/-!
# Miller forcing preserves Souslin trees

Suppose that below each condition of a countable elementary submodel `N` there is one below which
countably many given sets are predense, if each of these sets is dense in `N`. Then the poset
preserves Souslin trees: list the nodes at the level `N ∩ ω₁`, and take, for each of them, the
conditions which put it into a named dense upward closed set.

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver.
-/

public section

universe u

namespace TopologyByExample.Forcing.CreatureModel

open TransitiveModel PPointLimit PartitionForcing PartitionForcing.Different RowHitting
open ProperPreservation

variable {T p E : ZFSet.{u}}

private theorem exists_bounded (M : CTM.{u}) {Q : ForcingPoset M.carrier}
    (hQ : MeetsTraces M.carrier Q) (hT : T ∈ M.carrier)
    (hTS : IsBinarySouslinTreeIn M.carrier T) (hE : Marks Q p T E) (hp : p ∈ Q.P) :
    ∃ q, Q.Le q p ∧ ∃ γ ∈ aleph1In M.carrier, Bounded Q T E q γ := by
  have hP := Q.P_mem
  have hEm := hE.mem
  have hpV : p ∈ M.carrier := trans hP hp
  have h1M := aleph1In_mem (M := M.carrier)
  have hle := definable_le Q
  obtain ⟨C, hC, hnodes⟩ := exists_nodeList M hT hTS
  obtain ⟨A, hA, hcA⟩ := code_sections (V := M.carrier) (domains := [Q.P]) h1M
    (by simp [hP]) (R := fun ν ↦ ∀ x ∈ T, ν 0 ⊆ dom x → ∃ r ∈ Q.P, Q.Le r (ν 1) ∧
      ZFSet.pair r x ∈ E) (by zfdef [hle])
  obtain ⟨B, hB, hcB⟩ := code_sections (V := M.carrier) (domains := [Q.P, T]) hP
    (by simp [hP, hT]) (R := fun ν ↦ Q.Le (ν 0) (ν 1) ∧ ZFSet.pair (ν 0) (ν 2) ∈ E)
    (by zfdef [hle])
  obtain ⟨F, hF, hcF⟩ := code_sections (V := M.carrier) (domains := [Q.P]) hP
    (by simp [hP]) (R := fun ν ↦ Q.Le (ν 0) (ν 1) ∧ Q.Le (ν 0) p) (by zfdef [hle])
  obtain ⟨θ, N, hm, hN⟩ := exists_model (V := M.carrier) (xs := [Q.P, Q.le, p, C, A, B, F]) (by
    simp [hP, Q.le_mem, hpV, hC, hA, hB, hF])
  have hPN := hN Q.P (by simp)
  have hpN := hN p (by simp)
  obtain ⟨δ, e, hL⟩ := hnodes θ N hm (hN C (by simp))
  replace hcA := hcA θ N hm (hN A (by simp))
  replace hcB := hcB θ N hm (hN B (by simp))
  replace hcF := hcF θ N hm (hN F (by simp))
  have hNV := hm.elem.1
  have he := hL.mem
  let D := ZFSet.pairSep (fun i s ↦ s ∈ N ∧ ((¬ ∃ t ∈ Q.P, Q.Le t s ∧ Q.Le t p) ∨
    ∃ x ∈ T, ZFSet.pair i x ∈ e ∧ ZFSet.pair s x ∈ E)) ZFSet.omega Q.P
  have hD : D ∈ M.carrier := pairSep_mem (by zfdef [hle]) omega_mem hP
  have hDi {i s} : ZFSet.pair i s ∈ D ↔ i ∈ ZFSet.omega ∧ s ∈ Q.P ∧ s ∈ N ∧
      ((¬ ∃ t ∈ Q.P, Q.Le t s ∧ Q.Le t p) ∨ ∃ x ∈ T, ZFSet.pair i x ∈ e ∧ ZFSet.pair s x ∈ E) := by
    constructor
    · intro h
      obtain ⟨_, h₁, _, h₂, he, h⟩ := ZFSet.mem_pairSep.mp h
      obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp he
      exact ⟨h₁, h₂, h⟩
    · exact fun ⟨h₁, h₂, h⟩ ↦ ZFSet.mem_pairSep.mpr ⟨_, h₁, _, h₂, rfl, h⟩
  have hent (i : ℕ) : ZFSet.pair (zfNat i) (apply e (zfNat i)) ∈ e :=
    pair_apply_mem (isFunction_of_isFunc hL.func)
      ((dom_eq_of_isFunc hL.func).symm ▸ zfNat_mem_omega i)
  -- extending conditions of the submodel below `p`
  have key (i : ℕ) (r) (hrN : r ∈ N) (hr : Q.Le r p) :
      ∃ a ∈ N, Q.Le a r ∧ ZFSet.pair a (apply e (zfNat i)) ∈ E := by
    have hrV := hm.trans hrN
    obtain ⟨γ, hγN, hγ⟩ := hm.pick (hcA [r] (.cons ⟨hrN, hr.mem_left⟩ .nil)) (by
      obtain ⟨γ, hγ, h⟩ := hTS.exists_level hT
        (P := fun x ↦ ∃ s ∈ Q.P, Q.Le s r ∧ ZFSet.pair s x ∈ E) (by zfdef [hle])
        (fun y _ z hz hyz ⟨s, hs, hsr, h⟩ ↦ ⟨s, hs, hsr, hE.up _ _ _ hz h hyz⟩) (fun x hx ↦ by
          obtain ⟨t, ht, y, hy, hxy, h⟩ := hE.dense r hr x hx
          exact ⟨y, hy, hxy, t, ht.mem_left, ht, h⟩)
      exact ⟨γ, ZFSet.mem_sep.mpr ⟨hγ, h⟩⟩)
    obtain ⟨hγ1, hγ⟩ := ZFSet.mem_sep.mp hγ
    obtain ⟨a, haN, haT, hae, hγa⟩ := hL.low γ hγN hγ1 i
    obtain ⟨s, hs, hsr, h⟩ := hγ a haT hγa
    obtain ⟨s, hsN, hs⟩ := hm.pick (hcB [r, a] (.cons ⟨hrN, hr.mem_left⟩ (.cons ⟨haN, haT⟩ .nil)))
      ⟨s, ZFSet.mem_sep.mpr ⟨hs, hsr, h⟩⟩
    obtain ⟨-, hsr, h⟩ := ZFSet.mem_sep.mp hs
    exact ⟨s, hsN, hsr, hE.up _ _ _ (apply_mem_codomain hL.func (zfNat_mem_omega i)) h hae⟩
  let F' := ZFSet.sep (fun E ↦ ∃ i ∈ ZFSet.omega.{u}, ∀ s ∈ Q.P, (s ∈ E → ZFSet.pair i s ∈ D) ∧
    (ZFSet.pair i s ∈ D → s ∈ E)) (powersetIn M.carrier Q.P)
  have hPP := powersetIn_mem hP
  have hF' : F' ∈ M.carrier := sep_mem_of_definable (by zfdef) hPP
  have hsec (i : ZFSet.{u}) (hi : i ∈ ZFSet.omega) :
      ZFSet.sep (fun s ↦ ZFSet.pair i s ∈ D) Q.P ∈ F' := by
    have hiM := trans (M := M.carrier) omega_mem hi
    exact ZFSet.mem_sep.mpr ⟨(mem_powersetIn hP).mpr ⟨sep_mem_of_definable (by zfdef) hP,
      ZFSet.sep_subset⟩, i, hi, fun s hs ↦ ⟨fun h ↦ (ZFSet.mem_sep.mp h).2,
        fun h ↦ ZFSet.mem_sep.mpr ⟨hs, h⟩⟩⟩
  have hc : IsCountableIn M.carrier F' := by
    refine hasInjectionIn_of_determined hF' omega_mem (R := fun E i ↦ ∀ s ∈ Q.P,
      (s ∈ E → ZFSet.pair i s ∈ D) ∧ (ZFSet.pair i s ∈ D → s ∈ E)) (by zfdef)
      (fun E hE ↦ (ZFSet.mem_sep.mp hE).2) fun E hE E' hE' i _ h h' ↦ ?_
    have hs {E} (hE : E ∈ F') : E ⊆ Q.P := ((mem_powersetIn hP).mp (ZFSet.mem_sep.mp hE).1).2
    exact ZFSet.ext fun s ↦ ⟨fun hsE ↦ (h' s (hs hE hsE)).2 ((h s (hs hE hsE)).1 hsE),
      fun hsE ↦ (h s (hs hE' hsE)).2 ((h' s (hs hE' hsE)).1 hsE)⟩
  obtain ⟨q, hqp, hq⟩ := hQ hm.mem hm.regular hm.omega hm.elem hPN (hN Q.le (by simp)) hF' hc
    (fun E' hE' r hrN hr ↦ by
      obtain ⟨-, i, hi, hEi⟩ := ZFSet.mem_sep.mp hE'
      obtain ⟨i, rfl⟩ := mem_omega_iff.mp hi
      by_cases h : ∃ t ∈ Q.P, Q.Le t r ∧ Q.Le t p
      · obtain ⟨t, ht, htr, htp⟩ := h
        obtain ⟨t, htN, ht⟩ := hm.pick (hcF [r] (.cons ⟨hrN, hr⟩ .nil))
          ⟨t, ZFSet.mem_sep.mpr ⟨ht, htr, htp⟩⟩
        obtain ⟨-, htr, htp⟩ := ZFSet.mem_sep.mp ht
        obtain ⟨a, haN, hat, h⟩ := key i t htN htp
        exact ⟨a, haN, (hEi a hat.mem_left).2 (hDi.mpr ⟨hi, hat.mem_left, haN,
          .inr ⟨_, (hE.sub _ _ h).2, hent i, h⟩⟩), hat.trans htr⟩
      · exact ⟨r, hrN, (hEi r hr).2 (hDi.mpr ⟨hi, hr, hrN, .inl h⟩), .refl hr⟩) hpN hp
  refine ⟨q, hqp, δ, hL.level, hL.bounded hE fun i s hs ↦ ?_⟩
  obtain ⟨a, ha, v, hv, hvs, hva⟩ := hq _ (hsec _ (zfNat_mem_omega i)) s hs
  obtain ⟨-, -, -, h | ⟨x, -, hx, h⟩⟩ := hDi.mp (ZFSet.mem_sep.mp ha).2
  · exact (h ⟨v, hv, hva, hvs.trans (hs.trans hqp)⟩).elim
  · obtain rfl := apply_eq_of_mem (isFunction_of_isFunc hL.func) hx
    exact ⟨v, hvs, hE.down _ _ _ h hva⟩

/-- A proper poset which meets countably many traces preserves Souslin trees. -/
theorem preservesSouslin_of_meetsTraces {N : CTM.{u}} {Q : ForcingPoset N.carrier}
    (hQ : IsProperIn N.carrier Q) (h : MeetsTraces N.carrier Q) : PreservesSouslin N Q :=
  fun _ hH _ hT hTS ↦ souslin_of_bounded N hH hT hTS (proper_preserves_aleph1 N Q hQ hH)
    fun _ _ hE hp ↦ exists_bounded N h hT hTS hE hp

/-- Miller forcing preserves Souslin trees. -/
theorem preservesSouslin_miller (N : CTM.{u}) : PreservesSouslin N (millerPoset N.carrier) :=
  preservesSouslin_of_meetsTraces millerPoset_isProper meetsTraces_miller

end TopologyByExample.Forcing.CreatureModel
