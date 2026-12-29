/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.CompactPoints.Descend
public import TopologyByExample.Forcing.CompactPoints.Promise
public import TopologyByExample.Forcing.FarRelationRows.TotallyProper
public import TopologyByExample.Forcing.Sequence.NaturalNumbers
import TopologyByExample.Forcing.Cardinals.CountablePowers
import TopologyByExample.Forcing.CompactPoints.ClosedTower
import TopologyByExample.Forcing.FarRelationRows.InfStage
import TopologyByExample.Forcing.OpenColouring.Statement

/-!
# The model after adding a generic sequence of closed sets of points

Let `R` be a relation of being far with a countably compact list of points in a model of the
continuum hypothesis, let `z` be an ultrafilter whose place is not that of a point of the list, and
suppose that `R` has no free sequence of length `ω₁`.

* `descend_totallyProper`, `descend_isPicIn`: the poset of countable sets of points with `z` in
  their closures is totally proper and satisfies the isomorphism condition.
* `exists_closed_pointSetting`: in this extension there is a decreasing sequence of length
  `ω₁` of closed sets of points which satisfies all hypotheses of the second step.

This file was written by Claude (Anthropic's AI model) and Codex (OpenAI's AI model)
working under the direction of David R. MacIver.
-/

public section

universe u

namespace TopologyByExample.Forcing.CompactPoints

open TransitiveModel TreePoset FarRelationRows ProperIteration

/-! ### The poset -/

section Poset

variable {V : Set ZFSet.{u}} [TransitiveModel V] {R k z c : ZFSet.{u}}
variable (S : PointList V R k) (hz : z ∈ V) (hzu : IsUltra V (· ∈ z))

/-- The conditions are hereditarily countable. -/
theorem closers_subset : closers V (aleph1In V) R k z ⊆ heredCardLtIn V (aleph1In V) :=
    fun c hc ↦ by
  have h1 := aleph1In_mem (M := V)
  obtain ⟨h2, h3, h4, -⟩ := (mem_closers aleph1In_mem).mp hc
  exact mem_heredCardLtIn_of_subset h1 isRegularCardinalIn_aleph1In omega_mem_aleph1In h2
    (fun ξ hξ ↦ ordinal_mem_heredCardLtIn h1 isRegularCardinalIn_aleph1In.1 (h3 hξ))
    ⟨_, omega_mem_aleph1In, h4⟩

/-- Under the continuum hypothesis there are at most `ℵ₁` conditions. -/
theorem closers_small (hCH : CHIn V) (hz : z ∈ V) (S : PointList V R k) :
    HasInjectionIn V (closers V (aleph1In V) R k z) (aleph1In V) := by
  have h1 := aleph1In_mem (M := V)
  exact hasInjectionIn_trans (S.closers_mem hz) (ctbl_mem h1) h1
    (hasInjectionIn_of_subset (S.closers_mem hz) ZFSet.sep_subset)
    (oca_ch_cntSubsets_aleph1_inj hCH)

/-- The poset is totally proper if there is no free sequence. -/
theorem descend_totallyProper (hF : NoFree V R) :
    RowHitting.TotallyProper V (descend S hz hzu) :=
  totallyProper_of_isCountablyClosedIn (descend_isCountablyClosed S hz hzu hF)

/-- The poset satisfies the isomorphism condition if there is no free sequence. -/
theorem descend_isPicIn (hF : NoFree V R) : IsPicIn V (descend S hz hzu) :=
  isPicIn_of_countable (isProperIn_of_isCountablyClosed _ (descend_isCountablyClosed S hz hzu hF))
    closers_subset

/-- Closures are the same in two models with the same sets of natural numbers. -/
theorem adh_iff {W : Set ZFSet.{u}} [TransitiveModel W] (hr : realsIn W = realsIn V)
    {P : ZFSet.{u} → Prop} : Adh W R k c P ↔ Adh V R k c P := by
  unfold Adh
  rw [hr]

theorem isUltra_iff {W : Set ZFSet.{u}} [TransitiveModel W] (hr : realsIn W = realsIn V)
    {P : ZFSet.{u} → Prop} (h : IsUltra V P) : IsUltra W P :=
  ⟨h.nonempty, h.inter, fun h1 h2 ↦ h.up h1 (hr ▸ h2), fun h1 ↦ h.ultra (hr ▸ h1)⟩

end Poset

variable {M : CTM.{u}} {R k z : ZFSet.{u}} {G : Set ZFSet.{u}}

/-- A countably closed poset keeps a list of points. -/
theorem PointList.extend (S : PointList M.carrier R k) {P : ForcingPoset M.carrier}
    (hP : IsCountablyClosedIn M.carrier P) (hG : IsGeneric P G) :
    PointList (M.extend P hG).carrier R k := by
  have hsub : M.carrier ⊆ (M.extend P hG).carrier := subset_genericExtension _ hG.one_mem
  have h1 : aleph1In (M.extend P hG).carrier = aleph1In M.carrier :=
    countablyClosed_aleph1In_eq M _ hP hG
  have hr : realsIn (M.extend P hG).carrier = realsIn M.carrier :=
    countablyClosed_powersetIn_omega_eq M _ hP hG
  refine { S.toFarRel.mono_model hsub hr with
    far_empty := S.far_empty
    idx_mem := aleph1In_mem
    filt_mem := hsub S.filt_mem
    filt_sub := by rw [h1, hr]; exact S.filt_sub
    isUltra := fun hξ ↦ isUltra_iff hr (S.isUltra (h1 ▸ hξ))
    cluster := fun f hf hff ↦ ?_
    dense := ?_ }
  · rw [h1] at hff ⊢
    rw [hr]
    exact S.cluster f (countablyClosed_no_new_funs_omega M P hP hG aleph1In_mem f
      ((mem_funsIn omega_mem (hsub aleph1In_mem)).mpr ⟨hf, hff⟩)) hff
  · obtain ⟨E, hE, hEs, hEc, h⟩ := S.dense
    rw [h1, hr]
    exact ⟨E, hsub hE, hEs, hEc.in_larger_model hsub, h⟩

/-- Each level contains every listed point in its closure. -/
@[expose] def LevelClosed (V : Set ZFSet.{u}) [TransitiveModel V] (R k I : ZFSet.{u}) : Prop :=
  ∀ α ∈ aleph1In V, ∀ x ∈ aleph1In V,
    Adh V R k (ZFSet.sep (fun ξ ↦ At I ξ α) (aleph1In V)) (In k x) → At I x α

/-- **The model after the first step.** Let `R` be a relation of being far with a countably compact
list of points in a model of the continuum hypothesis, and let `z` be an ultrafilter such that each
point of the list has a member far from a member of `z`. If there is no free sequence, then the
extension by the poset of countable sets of points with `z` in their closures has a decreasing
sequence of closed sets of points as in the definition of `PointSetting`, and all hypotheses of the
second step on this sequence are satisfied. The levels form a base in the sense that
the closure of each member of the generic filter contains a level. -/
theorem exists_closed_pointSetting_base (hCH : CHIn M.carrier) (S : PointList M.carrier R k)
    (hz : z ∈ M.carrier) (hzu : IsUltra M.carrier (· ∈ z))
    (haway : ∀ ξ ∈ aleph1In M.carrier, ∃ A ∈ realsIn M.carrier, In k ξ A ∧
      ∃ a ∈ realsIn M.carrier, a ∈ z ∧ Far R A a) (hF : NoFree M.carrier R)
    (hG : IsGeneric (descend S hz hzu) G) :
    ∃ I, PointList (M.extend _ hG).carrier R k ∧ LevelClosed (M.extend _ hG).carrier R k I ∧
      PointSetting (M.extend _ hG).carrier R k I ∧ CHIn (M.extend _ hG).carrier ∧
      Close (M.extend _ hG).carrier R k I ∧ Pointed (M.extend _ hG).carrier R k I ∧
        Supplied (M.extend _ hG).carrier R k I ∧
      ∀ b ∈ G, ∃ γ ∈ aleph1In M.carrier, ∀ ξ, At I ξ γ → Adh M.carrier R k b (In k ξ) := by
  have hP := descend_isCountablyClosed S hz hzu hF
  have S' := S.extend hP hG
  have hsub : M.carrier ⊆ (M.extend _ hG).carrier := subset_genericExtension _ hG.one_mem
  have h1 : aleph1In (M.extend _ hG).carrier = aleph1In M.carrier :=
    countablyClosed_aleph1In_eq M _ hP hG
  have hr : realsIn (M.extend _ hG).carrier = realsIn M.carrier :=
    countablyClosed_powersetIn_omega_eq M _ hP hG
  have hO := isOrdinal_aleph1In (M := M.carrier)
  have h1M := aleph1In_mem (M := M.carrier)
  obtain ⟨T, hT, hTf, hT0, hTG, hTa, hTb⟩ := closed_exists_tower hP hG (closers_small hCH hz S)
  have hTm {α} (hα : α ∈ aleph1In M.carrier) :
      apply T α ∈ closers M.carrier (aleph1In M.carrier) R k z := apply_mem_codomain hTf hα
  have hTs {α} (hα : α ∈ aleph1In M.carrier) : apply T α ⊆ aleph1In M.carrier :=
    ((mem_closers aleph1In_mem).mp (hTm hα)).2.1
  let I := ZFSet.pairSep (fun ξ α ↦ Adh (M.extend _ hG).carrier R k (apply T α) (In k ξ))
    (aleph1In M.carrier) (aleph1In M.carrier)
  have hId : Definable2 (M.extend _ hG).carrier fun ξ α ↦
      Adh (M.extend _ hG).carrier R k (apply T α) (In k ξ) :=
    S'.definable_adh.app (.apply (.const hT) (.var 1)) (.var 0)
  have hI : I ∈ (M.extend _ hG).carrier := pairSep_mem hId (hsub h1M) (hsub h1M)
  have hat {ξ α} : At I ξ α ↔ ξ ∈ aleph1In M.carrier ∧ α ∈ aleph1In M.carrier ∧
      Adh M.carrier R k (apply T α) (In k ξ) := by
    rw [← adh_iff hr]
    exact pair_mem_pairSep
  have hanti {ξ α β} (hα : α ∈ β) (h : At I ξ β) : At I ξ α := by
    obtain ⟨hξ, hβ, h⟩ := hat.mp h
    exact hat.mpr ⟨hξ, hO.isTransitive.mem_trans hα hβ,
      S.adh_trans (hTs hβ) ((descend_le S hz hzu).mp (hTa β hβ α hα)).2.2 h⟩
  -- the sets of the sequence are not empty
  have hne {β} (hβ : β ∈ aleph1In M.carrier) : ∃ ξ ∈ aleph1In M.carrier, At I ξ β := by
    by_contra! hno
    refine S.not_adh_empty hzu (((mem_closers aleph1In_mem).mp (hTm hβ)).2.2.2.mono fun ξ hξ ↦ ?_)
    exact (hno ξ (hTs hβ hξ) (hat.mpr ⟨hTs hβ hξ, hβ, S.adh_self (hTs hβ hξ) hξ⟩)).elim
  have hS : PointSetting (M.extend _ hG).carrier R k I :=
    { S'.toFarRel with
      far_empty := S'.far_empty
      filt_mem := S'.filt_mem
      filt_sub := S'.filt_sub
      nonempty := fun h ↦ (S'.isUltra (S'.in_reals h).1).nonempty h
      inter := fun h h' ↦ (S'.isUltra (S'.in_reals h).1).inter h h'
      up := fun h ↦ (S'.isUltra (S'.in_reals h).1).up h
      ultra := fun h ↦ (S'.isUltra h).ultra
      seq_mem := hI
      seq_sub := fun x hx ↦ by
        obtain ⟨ξ, hξ, α, hα, rfl, -⟩ := ZFSet.mem_pairSep.mp hx
        exact h1.symm ▸ ZFSet.pair_mem_prod.mpr ⟨hξ, hα⟩
      at_zero := fun hξ ↦ hat.mpr ⟨h1 ▸ hξ, omega_subset_aleph1In ZFSet.omega_zero, by
        rw [hT0]
        exact S.adh_top (S.isUltra (h1 ▸ hξ))⟩
      at_anti := hanti
      exists_at := fun hβ ↦ h1.symm ▸ hne (h1 ▸ hβ)
      common := fun {δ K} hδ h0 hK hm ↦ ?_ }
  swap
  · have hKV := (mem_reals.mp hK).1
    have hδ' : δ ∈ aleph1In M.carrier := h1 ▸ hδ
    have hδs {v} (hv : v ∈ δ) := hO.isTransitive.mem_trans hv hδ'
    obtain ⟨ξ, hξ, h, hd⟩ := S'.exists_common hδ ⟨_, h0⟩
      (Y := fun v ξ ↦ Adh (M.extend _ hG).carrier R k (apply T v) (In k ξ))
      (S'.definable_adh.app (.apply (.const hT) (.var 0)) (.var 1))
      (fun w hw v hv ξ hξ h ↦ (adh_iff hr).mpr (hat.mp (hanti hv
        (hat.mpr ⟨h1 ▸ hξ, hδs hw, (adh_iff hr).mp h⟩))).2.2)
      (fun v _ c _ hc _ h ξ _ h' ↦ S'.adh_trans hc h h') (Z := (· = K))
      (fun W _ W' _ h h' ↦ by
        subst h h'
        exact ZFSet.ext fun x ↦ by rw [ZFSet.mem_inter, and_self])
      (fun v hv W _ hW ↦ by
        obtain ⟨ξ, hξ, h, hξK⟩ := hm v hv
        exact ⟨ξ, hξ, (adh_iff hr).mpr (hat.mp h).2.2, hW ▸ hξK⟩) (N := {K})
      (singleton_mem hKV) (fun W hW ↦ ZFSet.mem_singleton.mp hW ▸ hK)
      (isCountableIn_singleton hKV) ⟨K, ZFSet.mem_singleton.mpr rfl⟩
      fun W hW ↦ ZFSet.mem_singleton.mp hW
    exact ⟨ξ, hξ, fun v hv ↦ hat.mpr ⟨h1 ▸ hξ, hδs hv, (adh_iff hr).mp (h v hv)⟩,
      hd K (ZFSet.mem_singleton.mpr rfl)⟩
  -- members of the filter contain sets of the sequence
  have hbase {b} (hb : b ∈ G) : ∃ γ ∈ aleph1In M.carrier, ∀ ξ, At I ξ γ →
      Adh M.carrier R k b (In k ξ) := by
    obtain ⟨γ, hγ, h⟩ := hTb b hb
    exact ⟨γ, hγ, fun ξ hξ ↦ S.adh_trans (hTs hγ) ((descend_le S hz hzu).mp h).2.2
      (hat.mp hξ).2.2⟩
  have hpt : Pointed (M.extend _ hG).carrier R k I := fun ξ hξ ↦ by
    rw [h1] at hξ
    obtain ⟨A, hA, hξA, a, ha, haz, hAa⟩ := haway ξ hξ
    obtain ⟨W, hW, hW1, hW2⟩ := S.between hA ha hAa
    obtain ⟨b, hb, hb1, hb2⟩ := S.between (co_mem hW) ha hW2
    obtain ⟨E, hE, hE1, hE2⟩ := S.between (co_mem hb) ha hb2
    have hEV := (mem_reals.mp hE).1
    have hbV := (mem_reals.mp hb).1
    have hd : Definable1 M.carrier fun d ↦ ∀ η ∈ aleph1In M.carrier,
        Adh M.carrier R k d (In k η) → ZFSet.pair η b ∈ k :=
      .ball' (.const h1M) (.imp (S.definable_adh.app (.var 1) (.var 0))
        (.mem' (.pair (.var 0) (.const hbV)) (.const S.filt_mem)))
    obtain ⟨d, hdG, hdb, -⟩ := hG.meets_definable_denseBelow hG.one_mem hd fun c hc _ ↦ by
      obtain ⟨d, hd, hdc, h⟩ := S.exists_below hF hz hzu hc (N := {E}) (singleton_mem hEV)
        (fun W hW ↦ ZFSet.mem_singleton.mp hW ▸ hE) (isCountableIn_singleton hEV)
        fun W hW ↦ ZFSet.mem_singleton.mp hW ▸ ⟨a, ha, haz, hE2⟩
      exact ⟨d, hd, (descend_le S hz hzu).mpr ⟨hd, hc, hdc⟩, fun η hη hηd ↦
        ((S.isUltra hη).ultra hb).resolve_right
          (h η hη hηd E (ZFSet.mem_singleton.mpr rfl) _ (co_mem hb) hE1)⟩
    obtain ⟨γ, hγ, h⟩ := hbase hdG
    rw [hr, h1]
    refine ⟨co W, co_mem hW, ⟨A, hr ▸ hA, hξA, ?_⟩, b, hb, hb1, γ, hγ, fun η hη hηγ ↦ ?_⟩
    · rw [co_co (sub_omega hW)]
      exact S.symm hA hW hW1
    · exact hdb η (h1 ▸ hη) (h η hηγ)
  have hlevel : LevelClosed (M.extend _ hG).carrier R k I := by
    intro α hα ξ hξ h
    refine hat.mpr ⟨h1 ▸ hξ, h1 ▸ hα, (adh_iff hr).mp (S'.adh_trans ZFSet.sep_subset ?_ h)⟩
    exact fun η hη ↦ (adh_iff hr).mpr (hat.mp (ZFSet.mem_sep.mp hη).2).2.2
  refine ⟨I, S', hlevel, hS, countablyClosed_preserves_chIn M _ hP hG hCH,
    fun H hH hHs hHI ↦ ?_, hpt, hS.supplied hpt, fun _ hb ↦ hbase hb⟩
  · -- a set of points which meets all sets of the sequence
    rw [h1] at hHs hHI
    obtain ⟨D, hD, hDm, hDH⟩ := exists_monotone_relation M _ hG h1M hH
    obtain ⟨b, hb, hbD, -⟩ := hG.meets_definable_denseBelow hG.one_mem
      (definable_settles S hz hD) fun c hc _ ↦ by
        obtain ⟨q, hq, hqc, h⟩ := exists_settles S hz hzu hF (fun ξ hξ h ↦ by
          obtain ⟨A, hA, hξA, a, ha, haz, hf⟩ := haway ξ hξ
          exact h A hA (fun η hη ↦ ZFSet.mem_singleton.mp hη ▸ hξA) a ha haz hf) hD
          (fun ξ q hq q' hq' h hle ↦ hDm ξ q q' h ((descend_le S hz hzu).mpr ⟨hq', hq, hle⟩)) hc
        exact ⟨q, hq, (descend_le S hz hzu).mpr ⟨hq, hc, hqc⟩, h⟩
    obtain ⟨β, hβ, hβb⟩ := hbase hb
    rcases hbD with h | ⟨c, hc, hcD, hcb⟩
    · obtain ⟨ξ, hξ, hξβ⟩ := hHI β hβ
      have hξ1 := hHs hξ
      obtain ⟨q, hq, hqD⟩ := (hDH ξ hξ1).mp hξ
      obtain ⟨r, hr', hrb, hrq⟩ := hG.directed hb hq
      exact (h r (hG.subset hr') ((descend_le S hz hzu).mp hrb).2.2 ξ hξ1 (hDm ξ q r hqD hrq)
        (hβb ξ hξβ)).elim
    · obtain ⟨hcM, hcs, hcc⟩ := (mem_ctbl h1M).mp hc
      rw [h1, hr]
      exact ⟨c, hsub hcM, fun ξ hξ ↦ (hDH ξ (hcs hξ)).mpr ⟨b, hb, hcD ξ hξ⟩,
        hcc.in_larger_model hsub, β, hβ, fun ξ _ hξβ ↦
          S.adh_trans ((mem_closers aleph1In_mem).mp (hG.subset hb)).2.1 hcb (hβb ξ hξβ)⟩

/-- The closed levels with the hypotheses for the second forcing. -/
theorem exists_closed_pointSetting (hCH : CHIn M.carrier) (S : PointList M.carrier R k)
    (hz : z ∈ M.carrier) (hzu : IsUltra M.carrier (· ∈ z))
    (haway : ∀ ξ ∈ aleph1In M.carrier, ∃ A ∈ realsIn M.carrier, In k ξ A ∧
      ∃ a ∈ realsIn M.carrier, a ∈ z ∧ Far R A a) (hF : NoFree M.carrier R)
    (hG : IsGeneric (descend S hz hzu) G) :
    ∃ I, PointList (M.extend _ hG).carrier R k ∧ LevelClosed (M.extend _ hG).carrier R k I ∧
      PointSetting (M.extend _ hG).carrier R k I ∧ CHIn (M.extend _ hG).carrier ∧
      Close (M.extend _ hG).carrier R k I ∧ Pointed (M.extend _ hG).carrier R k I ∧
        Supplied (M.extend _ hG).carrier R k I := by
  obtain ⟨I, hl, hc, hs, hCH', hC, hp, hu, -⟩ :=
    exists_closed_pointSetting_base hCH S hz hzu haway hF hG
  exact ⟨I, hl, hc, hs, hCH', hC, hp, hu⟩

/-- The point setting with the hypotheses for the second forcing. -/
theorem exists_pointSetting (hCH : CHIn M.carrier) (S : PointList M.carrier R k)
    (hz : z ∈ M.carrier) (hzu : IsUltra M.carrier (· ∈ z))
    (haway : ∀ ξ ∈ aleph1In M.carrier, ∃ A ∈ realsIn M.carrier, In k ξ A ∧
      ∃ a ∈ realsIn M.carrier, a ∈ z ∧ Far R A a) (hF : NoFree M.carrier R)
    (hG : IsGeneric (descend S hz hzu) G) :
    ∃ I, PointSetting (M.extend _ hG).carrier R k I ∧ CHIn (M.extend _ hG).carrier ∧
      Close (M.extend _ hG).carrier R k I ∧ Pointed (M.extend _ hG).carrier R k I ∧
        Supplied (M.extend _ hG).carrier R k I := by
  obtain ⟨I, -, -, h⟩ := exists_closed_pointSetting hCH S hz hzu haway hF hG
  exact ⟨I, h⟩

end TopologyByExample.Forcing.CompactPoints
