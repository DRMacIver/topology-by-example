/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.FanGuides.Join
import TopologyByExample.Forcing.FanGuides.Divide
import TopologyByExample.Forcing.LadderRows.OffIteration
import all TopologyByExample.Forcing.PartitionTight.Tail
import all TopologyByExample.Forcing.LaverHitting.Successor
import TopologyByExample.Forcing.TestSystems.LastValue
import TopologyByExample.Forcing.NoNewReals.NameChain
import TopologyByExample.Forcing.PartitionForcing.Definability
import TopologyByExample.Forcing.PPoint.LimitOrder

/-!
# Successor stages for guides

If the iterand at a stage keeps guides, then the extension property of good conditions passes to the
next stage. Together with the limit step this gives the extension property at all stages.

This file was written by Claude (Anthropic's AI model) and Codex (OpenAI's AI model) working
under the direction of David R. MacIver.
-/

public section

universe u

namespace TopologyByExample.Forcing.FanIteration

open TransitiveModel PartitionForcing PPointLimit PartitionTight
open LaverHitting (predecessor prescribed)
open LaverHitting.Successor (stage steps)
open RandomGuess (Table Proj Has IsLast join join_isGeneric exists_active mem_quot quot_table
  exists_eval exists_last sub_extend exists_last_name exists_common proj_stage)
open PartitionPromise (Widths Guide NameOver Interprets KeepsAt)

variable {M : CTM.{u}} {κ γ : ZFSet.{u}} {S : CSIterSpec M κ} {hγ : γ ∈ κ}
  {hs : insert γ γ ∈ insert κ κ} {K H : Set ZFSet.{u}} {b v : ℕ → ZFSet.{u}}
  {A B Bd D E F J Mk N W e p u θ : ZFSet.{u}}

/-- The function with all values empty interprets the trivial name. -/
private theorem interprets_empty {V : Set ZFSet.{u}} [TransitiveModel V] {Q : ForcingPoset V}
    {y : ZFSet.{u}} (hy : y ∈ Q.P) :
    Interprets Q A (emptyTable Q.P A) y (ZFSet.prod (finSeqs A) {∅}) := by
  have key {t X : ZFSet.{u}} : ZFSet.pair t X ∈ ZFSet.prod (finSeqs A) {∅} ↔
      t ∈ finSeqs A ∧ X = ∅ := by rw [ZFSet.pair_mem_prod, ZFSet.mem_singleton]
  refine ⟨fun h h' ↦ (key.mp h).2.trans (key.mp h').2.symm, fun w hw ↦ ?_, fun t _ ↦
    ⟨y, Q.le_refl y hy, fun s hs _ ↦ ⟨∅, key.mpr ⟨hs, rfl⟩, mem_emptyTable.mpr ⟨hy, hs, rfl⟩⟩⟩⟩
  obtain ⟨t, ht, X, -, h⟩ := ZFSet.mem_prod.mp hw
  exact ⟨t, ht, X, h⟩

/-- **An iterand which keeps guides gives a generic set at the successor stage** which works for the
submodel, contains the condition `p` if possible, and covers the values of a table. -/
theorem exists_good_join (C : Ctx S hs A B Mk W θ N b v) (hprop : CSIterAllProper M S)
    (hγN : γ ∈ N) (hK : IsGeneric (stage S hγ) K)
    (he : IsNGenericIn M.carrier (stage S hγ) N e) (heK : e ∈ K)
    (hgood : GoodAt (stage S hγ) A B W N b v e)
    (hstep : Model (M.extend _ hK).carrier θ (genericSubmodel (stage S hγ) N K) →
      Model.height (M.extend _ hK).carrier (genericSubmodel (stage S hγ) N K) =
        Model.height M.carrier N →
      KeepsFor ((csIterStageQ M S hγ).eval hK) A W (genericSubmodel (stage S hγ) N K))
    {m : ℕ} (hp : p ∈ (P S hs).P) (hpN : p ∈ N) (hD : Tab A B W (P S hs) (zfNat m) D) (hDN : D ∈ N)
    (hE : Tab A B W (stage S hγ) (zfNat m) E) (hEN : E ∈ N)
    (hr : Reads A B (stage S hγ) (P S hs) γ E D (restrict p γ) p) :
    ∃ H, IsGeneric ((csIterStageQ M S hγ).eval hK) H ∧
      Works (P S hs) A B W N b v (join S hs K H) ∧ (restrict p γ ∈ K → p ∈ join S hs K H) ∧
      (restrict p γ ∈ K → ∀ u ∈ K, Free (stage S hγ) b v E u →
        ∀ w ∈ join S hs K H, ∀ n X, ZFSet.pair w (ZFSet.pair (b n) X) ∈ D → X ⊆ v n) := by
  classical
  let Q := csIterStageQ M S hγ
  let N₁ := genericSubmodel (stage S hγ) N K
  have hm := C.model
  have hi := ZFSet.mem_insert_of_mem κ hγ
  have hγs : γ ⊆ insert γ γ := fun _ h ↦ ZFSet.mem_insert_of_mem _ h
  have Cγ := C.stage hi hγs hγN
  have g := C.guide
  have hW := C.widths
  have hPγ := Cγ.has.carrier
  have hLγ := Cγ.has.order
  have h0 : (stage S hγ).one ∈ N := nat_in hm hγN 0
  have hal : aleph1In (M.extend _ hK).carrier = aleph1In M.carrier := aleph1_stage hprop hi K hK
  have m₁ : Model (M.extend _ hK).carrier θ N₁ :=
    NoNewReals.model_extend hK hal hm hPγ hLγ Cγ.power he heK
  have hstep := hstep m₁
    (ProperIteration.height_genericSubmodel hm Cγ.power hPγ hLγ h0 he hK heK hal)
  have up {x : ZFSet.{u}} (hx : x ∈ N) : x ∈ N₁ := sub_extend hm h0 hK.one_mem hK hx
  obtain ⟨hb, hcN, -⟩ := csIter_reflect_twoStep S hm.mem hm.regular hm.omega hs C.power hm.elem
    C.has.carrier C.has.order (ZFSet.mem_insert γ γ) hγN
  obtain ⟨A', -, han, -, -, haN, hmem, hav⟩ :=
    twoStep_canonical_QP_name M (stage S hγ) Q hm.mem hm.regular hm.omega hm.elem hb
  obtain ⟨L, -, -, hln, hl, hlv⟩ :=
    twoStep_canonical_Qle_name M (stage S hγ) Q hm.mem hm.regular hm.omega hm.elem hcN h0
      (stage S hγ).one_mem_P (stage S hγ).le_one hmem hav
  have hQ : Has N₁ (Q.eval hK) :=
    ⟨(mem_genericSubmodel_iff _ hK.one_mem).mpr ⟨A', haN, han, hav K hK⟩,
      (mem_genericSubmodel_iff _ hK.one_mem).mpr ⟨L, hl, hln, hlv K hK⟩⟩
  have hne : ∃ a, a ∈ N₁ := ⟨_, hQ.carrier⟩
  have hQc := hQ.carrier
  have hQo := hQ.order
  obtain ⟨o, hoN, ho⟩ := m₁.pick (sep_mem_model m₁ hQ.carrier
    (R := fun o ↦ ∀ q ∈ (Q.eval hK).P, ZFSet.pair q o ∈ (Q.eval hK).le) (by bdef hne))
    ⟨(Q.eval hK).one, ZFSet.mem_sep.mpr ⟨(Q.eval hK).one_mem_P, (Q.eval hK).le_one⟩⟩
  obtain ⟨hoQ, ho⟩ := ZFSet.mem_sep.mp ho
  obtain ⟨Λ, hΛN, hΛ⟩ := exists_last (hs := hs) hm hγN hb C.has.carrier h0
  have hΛ₁ : val K Λ ∈ N₁ := (mem_genericSubmodel_iff _ hK.one_mem).mpr ⟨Λ, hΛN, hΛ.name, rfl⟩
  have hS := up C.params.seqs
  have hB := up C.params.values
  have hSM := hm.trans C.params.seqs
  have hBM := hm.trans C.params.values
  have g₁ : Guide (M.extend _ hK).carrier N₁ A W b v :=
    guide_of_works hW hm Cγ.power Cγ.has h0 C.params g hK m₁ (hgood K hK heK)
  let D' := RandomGuess.quot (Q.eval hK).P (finSeqs A) B (val K Λ) D
  have hDt : Tab A B W (Q.eval hK) (zfNat m) D' := quot_table hK hΛ hD (hm.trans hDN) hBM hSM
  have hD' : D' ∈ N₁ := quot_in m₁ hQ.carrier (up C.has.carrier) hS hB hΛ₁ (up hDN) hD
  obtain ⟨Ψ, hΨ, hΨf, hΨm⟩ :=
    exists_eval hm Cγ.has h0 hK m₁ C.params.seqs C.params.values hEN hE
  -- The starting point.
  obtain ⟨y₀, hy₀, hy₀Q, hyp, hyt⟩ : ∃ y₀ ∈ N₁, y₀ ∈ (Q.eval hK).P ∧
      (restrict p γ ∈ K → γ ∈ dom p → y₀ = val K (apply p γ)) ∧
      (γ ∉ dom p → ∀ q ∈ (Q.eval hK).P, (Q.eval hK).Le q y₀) := by
    by_cases hd : restrict p γ ∈ K ∧ γ ∈ dom p
    · obtain ⟨t, ht, htn, hte⟩ := prescribed S hγ hs hm hγN hpN hp
      refine ⟨val K t, (mem_genericSubmodel_iff _ hK.one_mem).mpr ⟨t, ht, htn, rfl⟩, ?_,
        fun _ h ↦ by rw [hte h], fun h ↦ (h hd.2).elim⟩
      rw [hte hd.2]
      exact (last_le hK ((P S hs).le_refl p hp) hd.2 hd.1).2.mem_left
    · exact ⟨o, hoN, hoQ, fun h1 h2 ↦ (hd ⟨h1, h2⟩).elim, fun _ ↦ ho⟩
  let Fr := restrict p γ ∈ K ∧ ∃ u ∈ K, Free (stage S hγ) b v E u
  -- Suitable conditions for the last coordinate.
  obtain ⟨y, hy, hyk⟩ : ∃ y, (Q.eval hK).Le y y₀ ∧ ∀ H, IsGeneric (Q.eval hK) H → y ∈ H →
      ∃ Y', KeepsAt (Q.eval hK) A W N₁ b v Y' H ∧ (Fr → Y' = D') := by
    by_cases hF : Fr
    · have hint : Interprets (Q.eval hK) A D' y₀ Ψ := by
        refine ⟨fun {t X X'} h h' ↦ (isFunction_of_isFunc hΨf).2 _ _ _ h h', fun w hw ↦ ?_,
          fun t ht ↦ ?_⟩
        · obtain ⟨t, ht, X, -, h⟩ := ZFSet.mem_prod.mp (hΨf.1 hw)
          exact ⟨t, ht, X, h⟩
        obtain ⟨r', hr', hrp, hu, hag⟩ := hr.follows hSM hBM (hm.trans hEN) (hm.trans hDN)
          (hm.trans hγN) hp hK hF.1 ht
        have hv : ∃ s, (P S hs).Le s r' ∧ γ ∈ dom s ∧ restrict s γ ∈ K ∧
            (Q.eval hK).Le (val K (apply s γ)) y₀ := by
          by_cases hd : γ ∈ dom p
          · obtain ⟨h1, h2⟩ := last_le hK hrp hd hu
            exact ⟨r', (P S hs).le_refl r' hr', h1, hu, by rw [hyp hF.1 hd]; exact h2⟩
          have h1 : ∃ s, (P S hs).Le s r' ∧ γ ∈ dom s ∧ restrict s γ ∈ K := by
            by_cases hd' : γ ∈ dom r'
            · exact ⟨r', (P S hs).le_refl r' hr', hd', hu⟩
            obtain ⟨H, hH, -⟩ := exists_generic (M.extend _ hK) (Q.eval hK) hy₀Q
            obtain ⟨s, h1, h2, h3⟩ := exists_active (r := r') hK hH
              ⟨hr', hu, fun h ↦ (hd' h).elim⟩
            exact ⟨s, h2, h3, h1.2.1⟩
          obtain ⟨s, h1, h2, h3⟩ := h1
          exact ⟨s, h1, h2, h3,
            hyt hd _ (last_le hK ((P S hs).le_refl s h1.mem_left) h2 h3).2.mem_left⟩
        obtain ⟨s, h1, h2, h3, h4⟩ := hv
        refine ⟨_, h4, fun t' ht' htt ↦ ?_⟩
        obtain ⟨X, -, h5, h6⟩ := hag t' ht' htt
        exact ⟨X, (hΨm _ _).mpr h5, (mem_quot hK hΛ hD).mpr ⟨s, h2, h3, rfl, hD.down h1 h6⟩⟩
      obtain ⟨y, hy, h⟩ := hstep b v g₁ y₀ hy₀Q hy₀ _ (zfNat_mem_omega m) D' hD'
        (Tab.nameOver hDt) Ψ hΨ hint fun n X hX ↦ by
          obtain ⟨-, u, hu, hf⟩ := hF
          obtain ⟨w, hw, hwE⟩ := (hΨm _ _).mp hX
          obtain ⟨w', -, h1, h2⟩ := hK.directed hu hw
          exact hf w' h1 n X (hE.down h2 hwE)
      exact ⟨y, hy, fun H hH hyH ↦ ⟨D', h H hH hyH, fun _ ↦ rfl⟩⟩
    · have hIn₁ : InN N₁ A B Mk W :=
        ⟨up C.params.base, up C.params.seqs, up C.params.values, up C.params.marks,
          up C.params.widths⟩
      have h1 : ({∅} : ZFSet.{u}) ∈ N₁ := by
        have h2 : zfNat.{u} 1 = {∅} := by
          ext x
          simp [zfNat]
        exact h2 ▸ up (nat_in hm hγN 1)
      have hW₁ : ∀ t ∈ finSeqs A, ZFSet.pair (zfNat 0) (ZFSet.pair t ∅) ∈ W := C.start
      have hname : NameOver (Q.eval hK) A W (zfNat 0) (emptyTable (Q.eval hK).P A) := by
        refine ⟨fun w hw ↦ ?_, fun h ↦ ?_, fun r hr t ht ↦ ?_, fun h hr' _ ↦ ?_, fun h h' ↦ ?_⟩
        · obtain ⟨r, hr, z, hz, rfl⟩ := ZFSet.mem_prod.mp hw
          obtain ⟨t, ht, X, -, rfl⟩ := ZFSet.mem_prod.mp hz
          exact ⟨r, hr, t, ht, X, rfl⟩
        · obtain ⟨-, ht, rfl⟩ := mem_emptyTable.mp h
          exact hW₁ _ ht
        · exact ⟨r, hr, (Q.eval hK).le_refl r hr, ∅, mem_emptyTable.mpr ⟨hr, ht, rfl⟩⟩
        · obtain ⟨-, ht, he⟩ := mem_emptyTable.mp h
          exact mem_emptyTable.mpr ⟨hr', ht, he⟩
        · exact (mem_emptyTable.mp h).2.2.trans (mem_emptyTable.mp h').2.2.symm
      obtain ⟨y, hy, h⟩ := hstep b v g₁ y₀ hy₀Q hy₀ _ (zfNat_mem_omega 0) _
        (emptyTable_in m₁ hQ hIn₁) hname _ (Model.prod_mem m₁ hS h1) (interprets_empty hy₀Q)
        fun n X hX ↦ by
          rw [ZFSet.mem_singleton.mp (ZFSet.pair_mem_prod.mp hX).2]
          exact ZFSet.empty_subset _
      exact ⟨y, hy, fun H hH hyH ↦ ⟨_, h H hH hyH, fun h ↦ (hF h).elim⟩⟩
  obtain ⟨H, hH, hyH⟩ := exists_generic (M.extend _ hK) (Q.eval hK) hy.mem_left
  obtain ⟨Y', hkeep, hY'⟩ := hyk H hH hyH
  refine ⟨H, hH, works_join C hγN hK hH hΛN hΛ he heK m₁ hQ hkeep,
    fun hpK ↦ ⟨hp, hpK, fun hd ↦ hyp hpK hd ▸ hH.upward hyH hy₀Q hy⟩,
    fun hpK u hu hf w hw n X hX ↦ ?_⟩
  obtain ⟨r, hr, -, X', h1, h2⟩ := hkeep.keeps n
  rw [hY' ⟨hpK, u, hu, hf⟩] at h2
  exact covered_of_quot C hK hH hΛN hΛ hD hr h1 h2 hw hX

/-- Below `s` the conditions respect `p` and the demands. -/
private def Resp (S : CSIterSpec M κ) (hγ : γ ∈ κ) (hs : insert γ γ ∈ insert κ κ)
    (Bd p p' E D s : ZFSet.{u}) : Prop :=
  ∀ v ∈ (P S hs).P, (P S hs).Le v s → ∀ v' ∈ (stage S hγ).P, v' = restrict v γ →
    (stage S hγ).Le v' p' → (P S hs).Le v p ∧
      (FreeV (stage S hγ) Bd E v' → FreeV (P S hs) Bd D v)

/-- Members of the first generic set belong to the joint one. -/
private theorem mem_join (hu : u ∈ K) (hK : IsGeneric (stage S hγ) K) : u ∈ join S hs K H := by
  have hi := ZFSet.mem_insert_of_mem κ hγ
  have hP := hK.subset hu
  have h1 := lift_le hs (fun _ h ↦ ZFSet.mem_insert_of_mem γ h) ((stage S hγ).le_refl u hP)
  refine ⟨h1.mem_left, (congrArg (· ∈ K) (res_self hP)).mpr hu, fun h ↦ ?_⟩
  exact (ZFSet.mem_irrefl γ (((mem_csIterP S hi).mp hP).2.2.1 h)).elim

/-- **The successor step.** -/
theorem extendsAt_succ (hprop : CSIterAllProper M S) (hγ : γ ∈ κ) (hs : insert γ γ ∈ insert κ κ)
    (hstep : ∀ {θ : ZFSet.{u}} {b v : ℕ → ZFSet.{u}} K (hK : IsGeneric (stage S hγ) K),
      Ctx S hs A B Mk W θ N b v → γ ∈ N →
        Model (M.extend _ hK).carrier θ (genericSubmodel (stage S hγ) N K) →
          Model.height (M.extend _ hK).carrier (genericSubmodel (stage S hγ) N K) =
            Model.height M.carrier N →
          KeepsFor ((csIterStageQ M S hγ).eval hK) A W (genericSubmodel (stage S hγ) N K))
    (ih : ExtendsAt S A B Mk W N (ZFSet.mem_insert_of_mem _ hγ)) : ExtendsAt S A B Mk W N hs := by
  intro θ k q p J D E b v C hk hkb hkN hq hG Pr
  have hm := C.model
  have hW := C.widths
  have g := C.guide
  have hi := ZFSet.mem_insert_of_mem κ hγ
  by_cases hks : k = insert γ γ
  · subst k
    refine ⟨q, ⟨res_self hq.1, hq, fun v _ _ hv ↦ ?_⟩, hG, fun v hvr hvp hf ↦ ?_⟩
    · rwa [res_self Pr.cond] at hv
    · have hr := Pr.reads
      rw [res_self Pr.cond] at hr hvp
      rw [res_self hvr.mem_left] at hvp hf
      exact hr.free (fun r hr ↦ res_self hr) g Pr.table hvp hf
  have hkg : k ⊆ γ := by
    intro x hx
    rcases ZFSet.mem_insert_iff.mp (hkb hx) with rfl | hxg
    · refine (hks (ZFSet.ext fun z ↦ ⟨fun hz ↦ hkb hz, fun hz ↦ ?_⟩)).elim
      rcases ZFSet.mem_insert_iff.mp hz with rfl | hz'
      · exact hx
      · exact (csIter_isOrdinal S hk).isTransitive _ hx hz'
    · exact hxg
  have hsN := csIter_reflect_ord S hm.mem hm.regular hm.omega hm.elem hs C.has.carrier
  have hγN := predecessor hm hsN
  have hγs : γ ⊆ insert γ γ := fun _ h ↦ ZFSet.mem_insert_of_mem _ h
  have Cγ := C.stage hi hγs hγN
  have Ck := C.stage hk hkb hkN
  obtain ⟨hpP, hpN, ⟨m, rfl⟩, hDt, hDN, hEt, hEN, hread⟩ := Pr
  have hpγN := hm.restrict_mem hpN hγN
  have hpγ : restrict p γ ∈ (stage S hγ).P := res_mem hi hpP
  -- Divide the problem at the stage `γ`.
  obtain ⟨F, hFN, hF, hFr, hFk⟩ := exists_divide_mem hW hm C.params Ck.has Cγ.has C.has
    (nat_in hm hkN m) hkN hγN hkg (proj_stage S hk hi hkg) (proj_stage S hi hs hγs) hDt hDN hEt hEN
    hpP hpN (hm.restrict_mem hpN hkN) hpγN hread
  obtain ⟨e, he, hGe, hfree⟩ := ih Cγ hk hkg hkN hq hG (p := restrict p γ) (D := F) (E := E)
    ⟨hpγ, hpγN, ⟨m, rfl⟩, hF, hFN, hEt, hEN, by rwa [restrict_restrict_of_subset hkg]⟩
  have heP := he.2.1.1
  -- The conditions for the choice of the last value.
  obtain ⟨X, hX, hXP, hXd, hXG⟩ := exists_works_set (P := P S hs) hW hm.elem.1 g
  obtain ⟨O, Y₀, Bd, hC⟩ := exists_codes hW g
  have hBd := hC.bad_mem
  let p' := restrict p γ
  have hγM := csIter_mem_M S hi
  have hP := (P S hs).P_mem
  have hPγ := (stage S hγ).P_mem
  have hle := definable_le (P S hs)
  have hleγ := definable_le (stage S hγ)
  have hpM := hm.trans hpN
  have hp'M : p' ∈ M.carrier := hm.trans hpγN
  have hFM := hm.trans hFN
  have hDM := hm.trans hDN
  have fF {u : ZFSet.{u}} : FreeV (P S hi) Bd F u ↔
      Free (stage S hγ) b v F u :=
    freeV_iff hC hF
  have fD {u : ZFSet.{u}} : FreeV (P S hs) Bd D u ↔
      Free (P S hs) b v D u :=
    freeV_iff hC hDt
  let X' := ZFSet.sep (fun s ↦ γ ∈ dom s ∧ Resp S hγ hs Bd p p' F D s) X
  have hX' : X' ∈ M.carrier :=
    sep_mem_of_definable (by unfold Resp FreeV; zfdef [hle, hleγ]) hX
  have hresp {s s' : ZFSet.{u}} (h : Resp S hγ hs Bd p p' F D s)
      (hs' : (P S hs).Le s' s) :
      Resp S hγ hs Bd p p' F D s' := fun v hv hvs ↦ h v hv (hvs.trans hs')
  have hdense (K) (hK : IsGeneric (stage S hγ) K) (heK : e ∈ K) :
      ∃ s ∈ X', γ ∈ dom s ∧ restrict s γ ∈ K := by
    obtain ⟨Y, hYN, hY⟩ := exists_last (hs := hs) hm hγN
      (csIter_reflect_twoStep S hm.mem hm.regular hm.omega hs C.power hm.elem
        C.has.carrier C.has.order (ZFSet.mem_insert γ γ) hγN).1 C.has.carrier (nat_in hm hγN 0)
    obtain ⟨H, hH, hW', hpG, hfr⟩ := exists_good_join C hprop hγN hK he.2.1 heK hGe
      (hstep K hK C hγN) hpP hpN hDt hDN hF hFN hFr
    have hJG := join_isGeneric hK hH hY (hm.trans hYN)
    obtain ⟨s₀, h0, h0X⟩ := (hXG _ hJG).mp hW'
    -- It suffices to find a condition respecting the demands.
    have key : ∃ s ∈ join S hs K H, Resp S hγ hs Bd p p' F D s := by
      by_cases hpK : p' ∈ K
      · obtain ⟨s₁, h1, h1p, -⟩ := hJG.directed (hpG hpK) (hpG hpK)
        by_cases hu : ∃ u ∈ K, Free (stage S hγ) b v F u
        · obtain ⟨u, hu, huf⟩ := hu
          obtain ⟨s₂, h2, h3, -⟩ := hJG.meets_definable_denseBelow hJG.one_mem
            (Q := fun s ↦ FreeV (P S hs) Bd D s ∨ ∃ x ∈ Bd, ZFSet.pair s x ∈ D)
            (by unfold FreeV; zfdef [hle]) fun v hv _ ↦ by
              by_cases h : FreeV (P S hs) Bd D v
              · exact ⟨v, hv, (P S hs).le_refl v hv, .inl h⟩
              unfold FreeV at h
              push Not at h
              obtain ⟨w, hw, hwv, x, hx, hwx⟩ := h
              exact ⟨w, hw, hwv, .inr ⟨x, hx, hwx⟩⟩
          have h3 := fD.mp (h3.resolve_right fun ⟨x, hx, hwx⟩ ↦ by
            obtain ⟨-, h4⟩ := ZFSet.pair_mem_prod.mp (hDt.sub hwx)
            obtain ⟨t', -, X, -, rfl⟩ := ZFSet.mem_prod.mp h4
            obtain ⟨-, n, rfl, h5⟩ := (hC.bad _ _).mp hx
            exact h5 (hfr hpK u hu huf s₂ h2 n X hwx))
          obtain ⟨s, h4, h5, h6⟩ := hJG.directed h1 h2
          exact ⟨s, h4, fun v _ hvs v' _ _ _ ↦ ⟨hvs.trans (h5.trans h1p), fun _ ↦
            fD.mpr (h3.mono (hvs.trans h6))⟩⟩
        · obtain ⟨u, hu', h2, -⟩ := hK.meets_definable_denseBelow hK.one_mem
            (Q := fun u ↦ FreeV (P S hi) Bd F u ∨
              ∀ u' ∈ (stage S hγ).P, (stage S hγ).Le u' u → ¬ FreeV (P S hi) Bd F u')
            (by unfold FreeV; zfdef [hleγ]) fun v hv _ ↦ by
              by_cases h : ∃ u' ∈ (stage S hγ).P, (stage S hγ).Le u' v ∧
                  FreeV (P S hi) Bd F u'
              · obtain ⟨u', h1, h2, h3⟩ := h
                exact ⟨u', h1, h2, .inl h3⟩
              · exact ⟨v, hv, (stage S hγ).le_refl v hv, .inr fun u' h1 h2 h3 ↦ h ⟨u', h1, h2, h3⟩⟩
          have h2 := h2.resolve_left fun h ↦ hu ⟨u, hu', fF.mp h⟩
          obtain ⟨s, h4, h5, h6⟩ := hJG.directed h1 (mem_join hu' hK)
          refine ⟨s, h4, fun v _ hvs v' hv' he' _ ↦ ⟨hvs.trans (h5.trans h1p), fun hf ↦ ?_⟩⟩
          subst he'
          exact (h2 _ hv' (proj_le hi (hvs.trans h6) (hK.subset hu')) hf).elim
      · obtain ⟨u, hu, h2, -⟩ := hK.meets_definable_denseBelow hK.one_mem
          (Q := fun u ↦ (stage S hγ).Le u p' ∨ ∀ u' ∈ (stage S hγ).P, (stage S hγ).Le u' u →
            ¬ (stage S hγ).Le u' p') (by zfdef [hleγ]) fun v hv _ ↦ by
            by_cases h : ∃ u' ∈ (stage S hγ).P, (stage S hγ).Le u' v ∧ (stage S hγ).Le u' p'
            · obtain ⟨u', h1, h2, h3⟩ := h
              exact ⟨u', h1, h2, .inl h3⟩
            · exact ⟨v, hv, (stage S hγ).le_refl v hv, .inr fun u' h1 h2 h3 ↦ h ⟨u', h1, h2, h3⟩⟩
        have h2 := h2.resolve_left fun h ↦ hpK (hK.upward hu hpγ h)
        refine ⟨u, mem_join hu hK, fun v _ hvs v' hv' he' hvp ↦ ?_⟩
        subst he'
        exact (h2 _ hv' (proj_le hi hvs (hK.subset hu)) hvp).elim
    obtain ⟨s₁, h1, h1r⟩ := key
    obtain ⟨s₂, h2, h3, h4⟩ := hJG.directed h0 h1
    obtain ⟨s, h5, h6, h7⟩ := exists_active hK hH h2
    exact ⟨s, ZFSet.mem_sep.mpr ⟨hXd _ h0X _ (h6.trans h3), h7, hresp h1r (h6.trans h4)⟩, h7,
      h5.2.1⟩
  obtain ⟨σ, hσ, hσK⟩ := exists_last_name heP hX' (fun s h ↦ hXP s (ZFSet.mem_sep.mp h).1) hdense
  obtain ⟨hr, hre, hra⟩ := csIter_succ_insert S hγ hs hσ
  have hrd : γ ∈ dom (insert (ZFSet.pair γ σ) e) := mem_dom.mpr ⟨σ, ZFSet.mem_insert _ _⟩
  set r := insert (ZFSet.pair γ σ) e with hrdef
  have hmeet (G) (hG : IsGeneric (P S hs) G) (hrG : r ∈ G) : ∃ s ∈ G, s ∈ X' := by
    let s : CSIterSucc.Stage.{u} := ⟨M, κ, S, γ, hγ, hs, G, hG⟩
    have hrG' : r ∈ s.J := hrG
    have heK : e ∈ s.K := hre ▸ s.restrict_mem hrG'
    have hσH : val s.K σ ∈ s.H := hra ▸ s.coord_mem hrG' hrd
    obtain ⟨t, ht, -, htK, hv⟩ := hσK s.K s.hK heK
    exact ⟨t, (s.mem_J_iff (hXP t (ZFSet.mem_sep.mp ht).1)).mpr ⟨htK, fun _ ↦ hv ▸ hσH⟩, ht⟩
  have hworks (G) (hG : IsGeneric (P S hs) G) (hrG : r ∈ G) :
      Works (P S hs) A B W N b v G := by
    obtain ⟨s, hs', h⟩ := hmeet G hG hrG
    exact (hXG G hG).mpr ⟨s, hs', (ZFSet.mem_sep.mp h).1⟩
  have hbelow {v : ZFSet.{u}} (hv : (P S hs).Le v r) (hvp : (P S hk).Le (restrict v k)
      (restrict p k)) : (stage S hγ).Le (restrict v γ) e ∧
        (stage S hγ).Le (restrict v γ) (restrict p γ) := by
    have h1 := csIter_le_restrict S hi hs hv
    rw [hre] at h1
    refine ⟨h1, he.2.2 _ h1.mem_left h1 ?_⟩
    rw [restrict_restrict_of_subset hkg]
    have h2 := csIter_le_restrict_self S hk hi hkg h1.mem_left
    rw [restrict_restrict_of_subset hkg] at h2
    exact h2.trans (lift_le hi hkg hvp)
  refine ⟨r, ⟨?_, ?_, fun v hv hve hvp ↦ ?_⟩, ?_, fun v hvr hvp hf ↦ ?_⟩
  · rw [← restrict_restrict_of_subset hkg, hre, he.1]
  · exact RandomGuess.isNGeneric_of_generic hm C.has hr fun G hG hrG Z hZ hZd ↦
      (hworks G hG hrG).meets_dense hm C.has C.params.seqs hZ hZd
  · obtain ⟨-, hvc⟩ := hbelow hve (proj_le hk hvp (res_mem hk hpP))
    refine le_of_tail hv hpP hvc ?_
    intro δ hd hn hδ _ K hK hvK
    have heq : δ = γ := (ZFSet.mem_insert_iff.mp hd).resolve_right hn
    subst δ
    obtain ⟨hdv, hlev⟩ := eval_le hve hd hrd hK hvK
    rw [hra] at hlev
    refine ⟨hdv, hlev.trans ?_⟩
    have h1 := csIter_le_restrict S hi hs hve
    rw [hre] at h1
    obtain ⟨s, hsX, hsd, hsK, hsv⟩ := hσK K hK (hK.upward hvK heP h1)
    obtain ⟨hsX, -, hsr⟩ := ZFSet.mem_sep.mp hsX
    have hsP := hXP s hsX
    have hsl := (last_le (hγ := hγ) hK ((P S hs).le_refl s hsP) hsd hsK).2
    obtain ⟨t, ht, -, htd, htK, htv, hta⟩ :=
      exists_common (hγ := hγ) hK hsP hsd hsK hsP hsd hsK hvK hsl
    have htp := (hsr t ht.mem_left ht _ htv.mem_left rfl (htv.trans hvc)).1
    have h2 := (last_le (hγ := hγ) hK htp hδ htK).2
    rwa [hta, hsv] at h2
  · exact hworks
  · obtain ⟨h1, h2⟩ := hbelow hvr hvp
    have hfγ := hfree (restrict v γ) h1
      (by rwa [restrict_restrict_of_subset hkg, restrict_restrict_of_subset hkg])
      (by rwa [restrict_restrict_of_subset hkg])
    intro w hw n X hwX
    obtain ⟨G, hG, hwG⟩ := exists_generic M (P S hs) hw.mem_left
    obtain ⟨s, hsG, hsX⟩ := hmeet G hG (hG.upward hwG hr (hw.trans hvr))
    obtain ⟨t, -, htw, hts⟩ := hG.directed hwG hsG
    have h3 := csIter_le_restrict S hi hs (htw.trans hw)
    have h4 := ((ZFSet.mem_sep.mp hsX).2.2 t htw.mem_left hts _ h3.mem_left rfl (h3.trans h2)).2
      (fF.mpr (hfγ.mono h3))
    exact fD.mp h4 t ((P S hs).le_refl t htw.mem_left) n X (hDt.down htw hwX)

/-- **Extension of good conditions at all stages**, for an iteration of limit length whose iterands
keep guides. -/
theorem extendsAt_all (hprop : CSIterAllProper M S) (hlim : ∀ γ ∈ κ, insert γ γ ∈ κ)
    (hstep : ∀ {γ θ : ZFSet.{u}} {b v : ℕ → ZFSet.{u}} (hγ : γ ∈ κ) (hs : insert γ γ ∈ insert κ κ)
      K (hK : IsGeneric (stage S hγ) K), Ctx S hs A B Mk W θ N b v → γ ∈ N →
        Model (M.extend _ hK).carrier θ (genericSubmodel (stage S hγ) N K) →
          Model.height (M.extend _ hK).carrier (genericSubmodel (stage S hγ) N K) =
            Model.height M.carrier N →
          KeepsFor ((csIterStageQ M S hγ).eval hK) A W (genericSubmodel (stage S hγ) N K))
    {α : ZFSet.{u}} (hα : α ∈ insert κ κ) : ExtendsAt S A B Mk W N hα :=
  extendsAt_of_succ hprop hlim (fun γ hγ ih ↦ extendsAt_succ hprop hγ
    (ZFSet.mem_insert_of_mem _ (hlim γ hγ)) (hstep hγ _) ih) hα

end TopologyByExample.Forcing.FanIteration
