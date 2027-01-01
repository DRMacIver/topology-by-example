/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.CompactLSpaces.Approximation
public import TopologyByExample.Forcing.OstaszewskiFull.Meets

/-!
# Posets which meet dense sets keep approximation systems tight

Let `N` be a countable elementary submodel of height `δ` which contains a tight approximation
system and the name of a set of objects. For each label `t` the conditions of `N` which decide
`(δ, t)` are dense in `N`. If all these sets are predense below one condition, then this condition
settles `δ`. So a poset which meets countably many dense sets of a countable elementary submodel
keeps tight systems tight. This applies to Miller forcing and to all finitely decisive posets.

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver.
-/

public section

universe u

namespace TopologyByExample.Forcing.Approximation

open TransitiveModel PPointLimit PartitionForcing TreePoset Runs SubOstaszewski

variable {V : Set ZFSet.{u}} [TransitiveModel V] {J O C L R D K θ r t : ZFSet.{u}}

/-- **Decisions in a submodel.** Each condition of a countable elementary submodel of height `δ` has
an extension in the submodel which decides `(δ, t)`. -/
theorem IsApprox.exists_decides (h : IsApprox V J O C L R) (hf : IsTight V J O L R)
    {Q : ForcingPoset V} (hK : Model V θ K)
    (hs : ∀ x ∈ [Q.P, Q.le, D, J, O, C, L, R], x ∈ K) (hr : r ∈ K) (hrP : r ∈ Q.P) (ht : t ∈ J) :
    ∃ s ∈ K, Q.Le s r ∧ Decides Q O L R D (Model.height V K) t s := by
  simp only [List.mem_cons, List.not_mem_nil, or_false, forall_eq_or_imp, forall_eq] at hs
  obtain ⟨hP, hle, hDK, hJ, hO, hC, hL, hR⟩ := hs
  let E := ZFSet.sep (fun o ↦ ∃ s ∈ Q.P, ZFSet.pair s r ∈ Q.le ∧ ZFSet.pair s o ∈ D) O
  have hE : E ∈ K := hK.sep hO (.bex 1 ((PureDelta0.pair_mem 0 3 4).and
    (PureDelta0.pair_mem 0 1 5))) [Q.P, r, Q.le, D] (by simp [hP, hr, hle, hDK])
    fun _ _ ↦ Iff.rfl
  by_cases hp : ∃ o ∈ E, Tr R o (Model.height V K) t
  · obtain ⟨o, ho, hoK, hoL⟩ := h.reflect hK hJ hO hC hL hR hE ZFSet.sep_subset
      (hf E (hK.trans hE) ZFSet.sep_subset) ht hp
    obtain ⟨hoO, ho⟩ := ZFSet.mem_sep.mp ho
    obtain ⟨s, hsK, -, hsr, hso⟩ := hK.witness hP (P := fun s ↦ ZFSet.pair s r ∈ Q.le ∧
        ZFSet.pair s o ∈ D) ((PureDelta0.pair_mem 0 1 2).and (PureDelta0.pair_mem 0 3 4))
      [r, Q.le, o, D] (by simp [hr, hle, hoK, hDK]) (fun _ _ ↦ Iff.rfl) ho
    exact ⟨s, hsK, hsr, .inl ⟨o, hoO, hoL, hso⟩⟩
  · exact ⟨r, hr, .refl hrP, .inr fun s hs o ho hoR hso ↦ hp ⟨o,
      ZFSet.mem_sep.mpr ⟨ho, s, hs.mem_left, hs, hso⟩, hoR⟩⟩

/-- If each finite list of sets of the model belongs to a countable elementary submodel at which
the poset meets countably many dense sets, then the poset keeps systems tight. -/
theorem isTight_of_meeting {M : CTM.{u}} {P : ForcingPoset M.carrier} {G : Set ZFSet.{u}}
    (hP : ∀ xs : List ZFSet.{u}, (∀ x ∈ xs, x ∈ M.carrier) →
      ∃ θ K, Model M.carrier θ K ∧ (∀ x ∈ xs, x ∈ K) ∧
        (P.P ∈ K → P.le ∈ K → MeetingAt M.carrier P K))
    (h : IsApprox M.carrier J O C L R)
    (hf : IsTight M.carrier J O L R) (hG : IsGeneric P G)
    (h1 : aleph1In (M.extend P hG).carrier = aleph1In M.carrier) :
    IsTight (M.extend P hG).carrier J O L R := by
  refine isTight_extend h hG h1 fun D hD p hp ↦ ?_
  have hDV := hD.mem
  have hpV := TransitiveModel.trans P.P_mem hp
  obtain ⟨θ, K, hK, hk, hm⟩ := hP [P.P, P.le, D, J, O, C, L, R, p]
    (by simp [P.P_mem, P.le_mem, hDV, h.label_mem, h.obj_mem, h.list_mem, h.left_mem, h.right_mem,
      hpV])
  have hk' : ∀ x ∈ [P.P, P.le, D, J, O, C, L, R], x ∈ K := fun x hx ↦ hk x (by
    simp only [List.mem_cons, List.not_mem_nil, or_false] at hx ⊢
    tauto)
  have hpK := hk p (by simp)
  have hPK := hk P.P (by simp)
  have hKV := hK.elem.1
  have hδ := hK.height_mem
  set δ := Model.height M.carrier K with hδdef
  have hδV := TransitiveModel.trans aleph1In_mem hδ
  obtain ⟨i, hi, hin⟩ := h.label_countable
  have hle := definable_le P
  have hL := definable_tr h.left_mem
  have hR := definable_tr h.right_mem
  have hJ := h.label_mem
  have hO := h.obj_mem
  have hP' := P.P_mem
  have hω := omega_mem (M := M.carrier)
  -- the condition `s` decides the label with number `n`
  let E := ZFSet.sep (fun z ↦ ∃ n ∈ ZFSet.omega.{u}, ∃ s ∈ P.P, z = ZFSet.pair n s ∧ s ∈ K ∧
    ∀ t ∈ J, ZFSet.pair t n ∈ i → ((∃ o ∈ O, Tr L o δ t ∧ ZFSet.pair s o ∈ D) ∨
      ∀ r ∈ P.P, P.Le r s → ∀ o ∈ O, Tr R o δ t → ZFSet.pair r o ∉ D))
    (ZFSet.prod ZFSet.omega P.P)
  have hE : E ∈ M.carrier := sep_mem_of_definable (by zfdef [hle, hL, hR]) (prod_mem hω hP')
  have hmE {n s : ZFSet.{u}} : ZFSet.pair n s ∈ E ↔ n ∈ ZFSet.omega ∧ s ∈ P.P ∧ s ∈ K ∧
      ∀ t ∈ J, ZFSet.pair t n ∈ i → Decides P O L R D δ t s := by
    have hd {t} : Decides P O L R D δ t s ↔ ((∃ o ∈ O, Tr L o δ t ∧ ZFSet.pair s o ∈ D) ∨
        ∀ r ∈ P.P, P.Le r s → ∀ o ∈ O, Tr R o δ t → ZFSet.pair r o ∉ D) :=
      or_congr_right ⟨fun h r _ ↦ h r, fun h r hr ↦ h r hr.mem_left hr⟩
    simp only [hd]
    refine ZFSet.mem_sep.trans ⟨?_, fun ⟨hn, hs, h⟩ ↦
      ⟨ZFSet.pair_mem_prod.mpr ⟨hn, hs⟩, n, hn, s, hs, rfl, h⟩⟩
    rintro ⟨-, _, hn, _, hs, he, h⟩
    obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp he
    exact ⟨hn, hs, h⟩
  obtain ⟨q, hq, hB⟩ := hm hPK (hk _ (by simp)) E hE
    (fun n a hz ↦ ⟨(hmE.mp hz).2.2.1, (hmE.mp hz).2.1⟩) (fun n hn r hrK hr ↦ by
      by_cases ht : ∃ t ∈ J, ZFSet.pair t n ∈ i
      · obtain ⟨t, ht, htn⟩ := ht
        obtain ⟨s, hsK, hsr, hs⟩ := h.exists_decides hf hK hk' hrK hr ht
        refine ⟨s, hmE.mpr ⟨hn, hsr.mem_left, hsK, fun t' ht' htn' ↦ ?_⟩, hsr⟩
        exact hin.2 t ht t' ht' n hn htn htn' ▸ hs
      · exact ⟨r, hmE.mpr ⟨hn, hr, hrK, fun t ht' htn ↦ (ht ⟨t, ht', htn⟩).elim⟩, .refl hr⟩)
    p hpK hp
  refine ⟨q, hq, δ, hδ, fun t ht r hr ↦ ?_⟩
  obtain ⟨n, hn, -⟩ := hin.1.2 t ht
  obtain ⟨n, rfl⟩ := mem_omega_iff.mp (ZFSet.pair_mem_prod.mp (hin.1.1 hn)).2
  obtain ⟨a, ha, s, -, hsr, hsa⟩ := hB n r hr
  exact ⟨s, hsr, ((hmE.mp ha).2.2.2 t ht hn).mono hD hsa⟩

/-- **Posets which meet dense sets keep systems tight.** -/
theorem isTight_of_meetsDense {M : CTM.{u}} {P : ForcingPoset M.carrier} {G : Set ZFSet.{u}}
    (hP : Meeting M.carrier P) (h : IsApprox M.carrier J O C L R)
    (hf : IsTight M.carrier J O L R) (hG : IsGeneric P G)
    (h1 : aleph1In (M.extend P hG).carrier = aleph1In M.carrier) :
    IsTight (M.extend P hG).carrier J O L R :=
  isTight_of_meeting (fun xs hs ↦ by
    obtain ⟨θ, K, hK, hk⟩ := exists_model_list (V := M.carrier) xs hs
    exact ⟨θ, K, hK, hk, hP θ K hK⟩) h hf hG h1

/-- The poset `Q` keeps tight approximation systems tight. -/
@[expose] def KeepsTight (N : CTM.{u}) (Q : ForcingPoset N.carrier) : Prop :=
  ∀ J O C L R, IsApprox N.carrier J O C L R → IsTight N.carrier J O L R →
    ∀ H (hH : IsGeneric Q H), IsTight (N.extend Q hH).carrier J O L R

/-- Posets which meet dense sets keep tight systems tight. -/
theorem keepsTight_of_meetsDense {N : CTM.{u}} {Q : ForcingPoset N.carrier}
    (hQ : Meeting N.carrier Q) : KeepsTight N Q :=
  fun _ _ _ _ _ h hf _ hH ↦
    isTight_of_meetsDense hQ h hf hH (proper_preserves_aleph1 N Q hQ.isProper hH)

/-- Finitely decisive posets keep tight systems tight. -/
theorem keepsTight_of_finitelyDecisive {N : CTM.{u}} {Q : ForcingPoset N.carrier}
    (hQ : PartitionForcing.FinitelyDecisive N.carrier Q) : KeepsTight N Q :=
  keepsTight_of_meetsDense hQ.meeting

end TopologyByExample.Forcing.Approximation
