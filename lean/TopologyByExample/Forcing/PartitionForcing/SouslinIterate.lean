/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.PartitionForcing.Meeting
public import TopologyByExample.Forcing.PartitionForcing.Slalom
public import TopologyByExample.Forcing.PartitionForcing.Souslin
public import TopologyByExample.Forcing.Souslin.Levels
import TopologyByExample.Forcing.Souslin.Submodel

/-!
# Posets meeting dense sets of a submodel preserve Souslin trees

Let `N` be a countable elementary submodel, `δ` its first uncountable ordinal level, and list the
nodes of a Souslin tree at level `δ`. Every condition of `N` has an extension in `N` which puts
a given node of the list into a named dense upward closed set. If countably many sets which are
dense in `N` are predense below some condition, then this condition puts all nodes at level `δ`
into the set.

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public section

universe u

namespace TopologyByExample.Forcing.PartitionForcing

open TransitiveModel PPointLimit

/-- A list, in the model, of nodes such that each node of large height is above one of them, and
each of them has in `N` a predecessor of any height belonging to `N`. -/
structure NodeList (V : Set ZFSet.{u}) [TransitiveModel V] (T N δ e : ZFSet.{u}) : Prop where
  mem : e ∈ V
  level : δ ∈ aleph1In V
  func : ZFSet.IsFunc ZFSet.omega T e
  cover : ∀ x ∈ T, δ ⊆ dom x → ∃ i : ℕ, apply e (zfNat i) ⊆ x
  low : ∀ γ ∈ N, γ ∈ aleph1In V → ∀ i : ℕ, ∃ a ∈ N, a ∈ T ∧ a ⊆ apply e (zfNat i) ∧ γ ⊆ dom a

/-- A single parameter ensures that a submodel has a list of nodes. -/
theorem exists_nodeList (M : CTM.{u}) {T : ZFSet.{u}} (hT : T ∈ M.carrier)
    (hTS : IsBinarySouslinTreeIn M.carrier T) :
    ∃ C ∈ M.carrier, ∀ θ N, Model M.carrier θ N → C ∈ N → ∃ δ e, NodeList M.carrier T N δ e := by
  have h1M := aleph1In_mem (M := M.carrier)
  obtain ⟨C, hC, hcl⟩ := code_sections (V := M.carrier) (domains := [aleph1In M.carrier]) hT
    (by simp [h1M]) (R := fun ν ↦ dom (ν 0) = ν 1) (by zfdef)
  refine ⟨C, hC, fun θ N hm hN ↦ ?_⟩
  obtain ⟨-, -, hδ, -, e, he, hef, hes⟩ := exists_enumeration_souslin_level M hT hTS hm
  have hei (i : ℕ) := ZFSet.mem_sep.mp (apply_mem_codomain hef (zfNat_mem_omega i))
  refine ⟨_, e, he, hδ, ⟨fun z hz ↦ ?_, hef.2⟩, fun x hx hδx ↦ ?_, fun γ hγN hγ i ↦ ?_⟩
  · obtain ⟨n, hn, x, hx, rfl⟩ := ZFSet.mem_prod.mp (hef.1 hz)
    exact ZFSet.pair_mem_prod.mpr ⟨hn, (ZFSet.mem_sep.mp hx).1⟩
  · obtain ⟨b, hb, hbx, hbd⟩ : ∃ b ∈ T, b ⊆ x ∧
        dom b = ZFSet.sep (fun α ↦ α ∈ N) (aleph1In M.carrier) := by
      obtain ⟨α, hα, hf⟩ := hTS.1 x hx
      have hd := dom_eq_of_isFunc hf
      have ho1 := isOrdinal_aleph1In (M := M.carrier)
      rcases (ho1.mem hδ).mem_trichotomous (ho1.mem hα) with h | h | h
      · exact exists_restriction hTS hx (hd ▸ h)
      · exact ⟨x, hx, fun _ h ↦ h, hd.trans h.symm⟩
      · exact (ZFSet.mem_irrefl α (hd ▸ hδx (hd ▸ h))).elim
    obtain ⟨n, hn, h⟩ := hes b (ZFSet.mem_sep.mpr ⟨hb, hbd⟩)
    obtain ⟨n, rfl⟩ := mem_omega_iff.mp hn
    exact ⟨n, apply_eq_of_mem (isFunction_of_isFunc hef) h ▸ hbx⟩
  · obtain ⟨hiT, hid⟩ := hei i
    obtain ⟨a, haT, hae, had⟩ := exists_restriction hTS hiT
      (hid.symm ▸ ZFSet.mem_sep.mpr ⟨hγ, hγN⟩ : γ ∈ dom (apply e (zfNat i)))
    refine ⟨a, ?_, haT, hae, had ▸ fun _ h ↦ h⟩
    have hL := hcl θ N hm hN [γ] (.cons ⟨hγN, hγ⟩ .nil)
    exact elemSubmodel_countable_subset hm.mem hm.regular hm.omega hm.elem.2.2 hL
      (isCountableIn_treeLevel hT hTS hγ) (ZFSet.mem_sep.mpr ⟨haT, had⟩)

variable {V : Set ZFSet.{u}} [TransitiveModel V] {Q : ForcingPoset V}
  {T E N δ e p q : ZFSet.{u}}

/-- Deciding the listed nodes bounds the level. -/
theorem NodeList.bounded (h : NodeList V T N δ e) (hE : Marks Q p T E)
    (hq : ∀ (i : ℕ) s, Q.Le s q → ∃ t, Q.Le t s ∧ ZFSet.pair t (apply e (zfNat i)) ∈ E) :
    Bounded Q T E q δ := fun x hx hδx s hs ↦ by
  obtain ⟨i, hi⟩ := h.cover x hx hδx
  obtain ⟨t, ht, htE⟩ := hq i s hs
  exact ⟨t, ht, hE.up _ _ _ hx htE hi⟩

/-- To decide a whole level it suffices to find a submodel with the meeting property
containing any prescribed finite list of parameters. In particular one may restrict the
height of the submodel to a suitable stationary set. -/
theorem exists_bounded_of_meeting (M : CTM.{u}) {Q : ForcingPoset M.carrier}
    (hQ : ∀ xs : List ZFSet.{u}, (∀ x ∈ xs, x ∈ M.carrier) →
      ∃ θ N, Model M.carrier θ N ∧ (∀ x ∈ xs, x ∈ N) ∧
        (Q.P ∈ N → Q.le ∈ N → MeetingAt M.carrier Q N))
    (hT : T ∈ M.carrier)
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
  obtain ⟨θ, N, hm, hN, hmeet⟩ := hQ [Q.P, Q.le, p, C, A, B, F] (by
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
  obtain ⟨q, hqp, hA'⟩ := hmeet hPN (hN Q.le (by simp)) D hD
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

/-- A named dense upward closed set can be decided on a whole level by a meeting poset. -/
theorem Meeting.exists_bounded (M : CTM.{u}) {Q : ForcingPoset M.carrier}
    (hQ : Meeting M.carrier Q) (hT : T ∈ M.carrier)
    (hTS : IsBinarySouslinTreeIn M.carrier T) (hE : Marks Q p T E) (hp : p ∈ Q.P) :
    ∃ q, Q.Le q p ∧ ∃ γ ∈ aleph1In M.carrier, Bounded Q T E q γ := by
  refine exists_bounded_of_meeting M (fun xs hxs ↦ ?_) hT hTS hE hp
  obtain ⟨θ, N, hm, hN⟩ := exists_model hxs
  exact ⟨θ, N, hm, hN, hQ θ N hm⟩

/-- A named dense upward closed set can be decided on a whole level by a finitely decisive
poset. -/
theorem FinitelyDecisive.exists_bounded (M : CTM.{u}) {Q : ForcingPoset M.carrier}
    (hQ : FinitelyDecisive M.carrier Q) (hT : T ∈ M.carrier)
    (hTS : IsBinarySouslinTreeIn M.carrier T) (hE : Marks Q p T E) (hp : p ∈ Q.P) :
    ∃ q, Q.Le q p ∧ ∃ γ ∈ aleph1In M.carrier, Bounded Q T E q γ :=
  hQ.meeting.exists_bounded M hT hTS hE hp

/-- Meeting posets preserve Souslin trees. -/
theorem Meeting.souslin (M : CTM.{u}) {Q : ForcingPoset M.carrier}
    (hQ : Meeting M.carrier Q) (hT : T ∈ M.carrier)
    (hTS : IsBinarySouslinTreeIn M.carrier T) {G : Set ZFSet.{u}} (hG : IsGeneric Q G) :
    IsBinarySouslinTreeIn (M.extend Q hG).carrier T :=
  souslin_of_bounded M hG hT hTS (proper_preserves_aleph1 M Q hQ.isProper hG)
    fun _ _ hE hp ↦ hQ.exists_bounded M hT hTS hE hp

/-- Finitely meeting posets preserve Souslin trees. -/
theorem FinitelyMeeting.souslin (M : CTM.{u}) {Q : ForcingPoset M.carrier}
    (hQ : FinitelyMeeting M.carrier Q) (hT : T ∈ M.carrier)
    (hTS : IsBinarySouslinTreeIn M.carrier T) {G : Set ZFSet.{u}} (hG : IsGeneric Q G) :
    IsBinarySouslinTreeIn (M.extend Q hG).carrier T :=
  hQ.meeting.souslin M hT hTS hG

/-- Finitely decisive posets preserve Souslin trees. -/
theorem FinitelyDecisive.souslin (M : CTM.{u}) {Q : ForcingPoset M.carrier}
    (hQ : FinitelyDecisive M.carrier Q) (hT : T ∈ M.carrier)
    (hTS : IsBinarySouslinTreeIn M.carrier T) {G : Set ZFSet.{u}} (hG : IsGeneric Q G) :
    IsBinarySouslinTreeIn (M.extend Q hG).carrier T :=
  hQ.meeting.souslin M hT hTS hG

end TopologyByExample.Forcing.PartitionForcing
