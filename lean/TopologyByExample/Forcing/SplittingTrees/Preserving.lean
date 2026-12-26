/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.PartitionForcing.SouslinIterate
public import TopologyByExample.Forcing.PartitionPromise.Rows
public import TopologyByExample.Forcing.SplittingTrees.ModelFusion
import TopologyByExample.Forcing.Internal.ElementarySeparation
import TopologyByExample.Forcing.PartitionForcing.Definability
import TopologyByExample.Forcing.PPoint.LimitDense
import all TopologyByExample.Forcing.LaverHitting.Master
import all TopologyByExample.Forcing.SouslinFree.Countable.Requirements

/-!
# Preservation by posets meeting countably many dense sets

Suppose that countably many sets which are dense in a countable elementary submodel, but which need
not belong to it, are predense below some condition. We prove that the poset is then row preserving,
so it keeps the ground model reals nonmeagre and escaping pairs escaping. If the poset is also
reflecting, then it preserves Souslin trees. Both apply to forcing with splitting trees.

* `rowPreserving_of_meeting`: such posets are row preserving.
* `FinitelyMeeting.souslin`: preservation of Souslin trees.
* `rowPreserving_split`, `preservesSouslin_split` and the versions for the iteration.

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver.
-/

public section

universe u

namespace TopologyByExample.SplittingTrees

open Forcing Forcing.TransitiveModel Forcing.FilterMiller Forcing.ProperIteration
open Forcing.PPointLimit Forcing.PartitionForcing Forcing.PartitionForcing.Different
open Forcing.PartitionPromise Forcing.RowHitting
open TrivialGluing (Meeting)

section Rows

variable {V : Set ZFSet.{u}} [TransitiveModel V] {Q : ForcingPoset V} {θ N A p : ZFSet.{u}}

/-- Countably many sets which are dense in a countable elementary submodel are predense below some
condition. -/
theorem exists_predense (hQ : Meeting V Q) (hm : Model V θ N) (hP : Q.P ∈ N) (hl : Q.le ∈ N)
    (hA : A ∈ V) (hc : IsCountableIn V A)
    (hd : ∀ E ∈ A, ∀ W ∈ N, W ∈ Q.P → ∃ X ∈ N, X ∈ E ∧ Q.Le X W) (hp : p ∈ N) (hpP : p ∈ Q.P) :
    ∃ q, Q.Le q p ∧ ∀ E ∈ A, IsPredenseBelow Q E q := by
  rcases (isCountableIn_iff_empty_or_surj hA).mp hc with rfl | ⟨g, hg, hgf, hgs⟩
  · exact ⟨p, .refl hpP, fun E hE ↦ (ZFSet.notMem_empty E hE).elim⟩
  have hPV := Q.P_mem
  have hNV := hm.elem.1
  have hgF := isFunction_of_isFunc hgf
  let D := ZFSet.pairSep (fun n a ↦ a ∈ N ∧ ∃ E ∈ A, ZFSet.pair n E ∈ g ∧ a ∈ E) ZFSet.omega Q.P
  have hD : D ∈ V := pairSep_mem (by zfdef) omega_mem hPV
  have hi {n a} : ZFSet.pair n a ∈ D ↔ n ∈ ZFSet.omega ∧ a ∈ Q.P ∧ a ∈ N ∧
      ∃ E ∈ A, ZFSet.pair n E ∈ g ∧ a ∈ E := by
    constructor
    · intro h
      obtain ⟨_, hn, _, ha, he, h⟩ := ZFSet.mem_pairSep.mp h
      obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp he
      exact ⟨hn, ha, h⟩
    · exact fun ⟨hn, ha, h⟩ ↦ ZFSet.mem_pairSep.mpr ⟨_, hn, _, ha, rfl, h⟩
  obtain ⟨q, hq, hB⟩ := hQ θ N hm hP hl D hD
    (fun n a h ↦ ⟨(hi.mp h).2.2.1, (hi.mp h).2.1⟩) (fun n hn r hrN hr ↦ by
      obtain ⟨E, hE, -⟩ := hgf.2 n hn
      have hEA := (ZFSet.pair_mem_prod.mp (hgf.1 hE)).2
      obtain ⟨X, hX, hXE, hXr⟩ := hd E hEA r hrN hr
      exact ⟨X, hi.mpr ⟨hn, hXr.mem_left, hX, E, hEA, hE, hXE⟩, hXr⟩) p hp hpP
  refine ⟨q, hq, fun E hE r hr ↦ ?_⟩
  obtain ⟨n, -, hn⟩ := hgs E hE
  obtain ⟨n, rfl⟩ := mem_omega_iff.mp (ZFSet.pair_mem_prod.mp (hgf.1 hn)).1
  obtain ⟨a, ha, hra⟩ := hB n r hr
  obtain ⟨-, -, -, E', -, hE', haE⟩ := hi.mp ha
  obtain rfl := hgF.2 _ _ _ hn hE'
  exact ⟨a, haE, hra⟩

/-- **Posets meeting countably many dense sets are row preserving.** -/
theorem rowPreserving_of_meeting (hQ : Meeting V Q) : RowPreserving V Q := by
  intro e θ N H T hθ hr h1 _ hn hP hl he _ hH hit hT hTP
  have hw := hr.1.1.isTransitive.mem_trans omega_mem_aleph1In h1
  have heV := trans hn.1 he
  obtain ⟨A, ha, hca, hA⟩ := LaverHitting.collect_dense Q hn.1 hn.2.1
  obtain ⟨B, hb, hcb, hB⟩ := collect_setTables (Q := Q) hn.1 hn.2.1 heV hH
  obtain ⟨S, hs, hp⟩ := exists_predense hQ ⟨hθ, hr, h1, hn⟩ hP hl (union_mem ha hb)
    (isCountableIn_union ha hb hca hcb) (fun E hE W hW hWP ↦ by
      rcases ZFSet.mem_union.mp hE with hE | hE
      · obtain ⟨D, hd, ⟨-, hden⟩, rfl⟩ := (hA _).mp hE
        obtain ⟨X, hX, hXN, hXW⟩ := elemSubmodel_dense_witness hθ hr hn.2.2 Q hP hl hd hden hWP hW
        exact ⟨X, hXN, ZFSet.mem_inter.mpr ⟨hX, hXN⟩, hXW⟩
      obtain ⟨D, hd, ht, rfl⟩ := (hB _).mp hE
      obtain ⟨X, hX, i, -, hi, hXD, hXW⟩ := choice_below hθ hr hw hn hP hl hit hd ht hW hWP
      exact ⟨X, hX, ZFSet.mem_sep.mpr ⟨hXW.mem_left, i, hi, hXD⟩, hXW⟩) hT hTP
  exact ⟨S, hs, ⟨hs.mem_left, fun D hd hsub hden ↦ hp _
    (ZFSet.mem_union.mpr (.inl ((hA _).mpr ⟨D, hd, ⟨hsub, hden⟩, rfl⟩)))⟩,
    fun D hd hu ↦ hp _ (ZFSet.mem_union.mpr (.inr ((hB _).mpr ⟨D, hd, hu, rfl⟩)))⟩

end Rows

section Souslin

variable {T E p : ZFSet.{u}}

/-- A named dense upward closed set can be decided on a whole level by a poset meeting
countably many dense sets. -/
theorem exists_bounded_of_meeting (M : CTM.{u}) {Q : ForcingPoset M.carrier}
    (hQ : Meeting M.carrier Q) (hT : T ∈ M.carrier)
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
  obtain ⟨q, hqp, hA'⟩ := hQ θ N hm hPN (hN Q.le (by simp)) D hD
    (fun n a h ↦ ⟨(hDi.mp h).2.2.1, (hDi.mp h).2.1⟩) (fun n hn r hrN hr ↦ by
      obtain ⟨i, rfl⟩ := mem_omega_iff.mp hn
      by_cases h : ∃ t ∈ Q.P, Q.Le t r ∧ Q.Le t p
      · obtain ⟨t, ht, htr, htp⟩ := h
        obtain ⟨t, htN, ht⟩ := hm.pick (hcF [r] (.cons ⟨hrN, hr⟩ .nil))
          ⟨t, ZFSet.mem_sep.mpr ⟨ht, htr, htp⟩⟩
        obtain ⟨-, htr, htp⟩ := ZFSet.mem_sep.mp ht
        obtain ⟨a, haN, hat, h⟩ := key i t htN htp
        exact ⟨a, hDi.mpr ⟨hn, hat.mem_left, haN, .inr ⟨_, (hE.sub _ _ h).2, hent i, h⟩⟩,
          hat.trans htr⟩
      · exact ⟨r, hDi.mpr ⟨hn, hr, hrN, .inl h⟩, .refl hr⟩) p hpN hp
  refine ⟨q, hqp, δ, hL.level, hL.bounded hE fun i s hs ↦ ?_⟩
  obtain ⟨a, ha, v, hv, hvs, hva⟩ := hA' i s hs
  obtain ⟨-, -, -, h | ⟨x, -, hx, h⟩⟩ := hDi.mp ha
  · exact (h ⟨v, hv, hva, hvs.trans (hs.trans hqp)⟩).elim
  · obtain rfl := apply_eq_of_mem (isFunction_of_isFunc hL.func) hx
    exact ⟨v, hvs, hE.down _ _ _ h hva⟩

/-- Posets with the property `FinitelyMeeting` preserve Souslin trees. -/
theorem FinitelyMeeting.souslin (M : CTM.{u}) {Q : ForcingPoset M.carrier}
    (hQ : FinitelyMeeting M.carrier Q) (hT : T ∈ M.carrier)
    (hTS : IsBinarySouslinTreeIn M.carrier T) {G : Set ZFSet.{u}} (hG : IsGeneric Q G) :
    IsBinarySouslinTreeIn (M.extend Q hG).carrier T :=
  souslin_of_bounded M hG hT hTS (proper_preserves_aleph1 M Q hQ.reflecting.isProper hG)
    fun _ _ hE hp ↦ exists_bounded_of_meeting M hQ.meeting hT hTS hE hp

end Souslin

section Split

variable {M : CTM.{u}}

/-- Forcing with splitting trees is row preserving. -/
theorem rowPreserving_split {V : Set ZFSet.{u}} [TransitiveModel V] (hV : M.carrier ⊆ V) :
    RowPreserving V (split hV) :=
  rowPreserving_of_meeting (split_finitelyMeeting hV).meeting

/-- Forcing with splitting trees preserves Souslin trees. -/
theorem preservesSouslin_split {W : CTM.{u}} (h : M.carrier ⊆ W.carrier) :
    PreservesSouslin W (split h) :=
  fun _ hH _ hT hTS ↦ (split_finitelyMeeting h).souslin W hT hTS hH

/-- The iterand is row preserving. -/
theorem supplies_split_rowPreserving :
    Supplies (splitSpec M) fun N Q ↦ RowPreserving N.carrier Q :=
  supplies_split.mono fun _ _ ⟨h, he⟩ ↦ he ▸ rowPreserving_split h

/-- The iterand preserves Souslin trees. -/
theorem supplies_split_preservesSouslin : Supplies (splitSpec M) PreservesSouslin :=
  supplies_split.mono fun _ _ ⟨h, he⟩ ↦ he ▸ preservesSouslin_split h

end Split

end TopologyByExample.SplittingTrees
