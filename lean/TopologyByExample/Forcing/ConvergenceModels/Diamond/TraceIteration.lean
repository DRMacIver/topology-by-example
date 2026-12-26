/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.ConvergenceModels.Diamond.TraceLimit
import TopologyByExample.Forcing.PartitionForcing.Definability
import TopologyByExample.Forcing.PartitionForcing.Iterate
import TopologyByExample.Forcing.PartitionForcing.LabelFusion
import TopologyByExample.Forcing.PartitionTight.Closure
import TopologyByExample.Forcing.RandomGuess.TablesInModel
import TopologyByExample.Forcing.TreePoset.Promise
import all TopologyByExample.Forcing.Iteration.CountableSupport

/-!
# Good conditions in countable support iterations

If from the stage `x` on all iterands of a proper countable support iteration have conditions which
meet countably many traces, then good conditions of the stage `x` extend to good conditions of all
later stages.

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver.
-/

public section

universe u

namespace TopologyByExample.Forcing.TraceIteration

open TransitiveModel PPointLimit PPointLimit.Setup PartitionTight RandomGuess
open LaverHitting.Successor (stage)

variable {M : CTM.{u}} {κ β η : ZFSet.{u}} {S : CSIterSpec M κ}
  {F N θ x q p s l c v w w' i a : ZFSet.{u}}

/-- A submodel has a sequence of its stages, cofinal in its elements below `β`, which starts
with the empty stage. -/
private theorem exists_route (hp : CSIterAllProper M S) {hβ : β ∈ insert κ κ} (hne : β ≠ ∅)
    (hl : ∀ k ∈ β, insert k k ∈ β) (hm : Model M.carrier θ N)
    (hpow : powersetIn M.carrier (P S hβ).P ∈ heredCardLtIn M.carrier θ)
    (hP : (P S hβ).P ∈ N) (hL : (P S hβ).le ∈ N) :
    ∃ w, LabelFusion.Route S hβ θ N w ∧ Setup.stage w 0 = ∅ := by
  have ho := csIter_isOrdinal S hβ
  have h0 : (∅ : ZFSet.{u}) ∈ β := by
    rcases ho.mem_trichotomous ZFSet.isOrdinal_empty with h | h | h
    · exact (ZFSet.notMem_empty _ h).elim
    · exact (hne h).elim
    · exact h
  have h0N := elemSubmodel_empty_mem hm.mem hm.regular hm.omega hm.elem.2.2 ⟨_, hP⟩
  obtain ⟨w, hw, hwf, h, hi, hc⟩ := csIter_limit_cofinal_seq hm.mem hm.regular hm.omega hm.elem
    (csIter_mem_M S hβ) ho hl h0 h0N
  exact ⟨w, ⟨hp, hm, hpow, hP, hL, hw, hwf, hi, hc⟩, h⟩

/-- Below a condition of the submodel with generic restriction there is a condition of the
submodel in a given set, if this set is dense in the sense of restrictions. -/
theorem exists_mem_of_dense {η k D : ZFSet.{u}} {hη : η ∈ insert κ κ} {hk : k ∈ insert κ κ}
    (hm : Model M.carrier θ N) (hN : Has N (P S hη)) (hNk : Has N (P S hk)) (hkη : k ⊆ η)
    (hkN : k ∈ N) {G : Set ZFSet.{u}} (hG : IsGeneric (P S hk) G)
    (hq : IsNGenericIn M.carrier (P S hk) N q) (hqG : q ∈ G) (hD : D ∈ N) (hDP : D ⊆ (P S hη).P)
    (hsG : restrict s k ∈ G)
    (hd : ∀ v, (P S hk).Le v (restrict s k) → ∃ t ∈ D, (P S hk).Le (restrict t k) v) :
    ∃ t ∈ N, t ∈ D ∧ restrict t k ∈ G := by
  have hpr : Proj (P S hk) (P S hη) k := proj_stage S hk hη hkη
  have hRS := resSet_in (P := P S hk) hm hNk hN hkN
  have hne : ∃ a, a ∈ N := ⟨_, hD⟩
  have hc := hNk.carrier
  have ho := hNk.order
  let E := ZFSet.sep (fun e ↦ (∃ t ∈ D, ZFSet.pair t e ∈ resSet (P S hk) (P S hη) k) ∨
    ∀ e' ∈ (P S hk).P, ZFSet.pair e' e ∈ (P S hk).le → ∀ t ∈ D,
      ZFSet.pair t e' ∉ resSet (P S hk) (P S hη) k) (P S hk).P
  have hE : E ∈ N := sep_mem_model hm hc (by bdef hne)
  have hEd : (P S hk).IsDense E := fun e he ↦ by
    by_cases h : ∃ e', (P S hk).Le e' e ∧ ∃ t ∈ D, ZFSet.pair t e' ∈ resSet (P S hk) (P S hη) k
    · obtain ⟨e', h1, h2⟩ := h
      exact ⟨e', ZFSet.mem_sep.mpr ⟨h1.mem_left, .inl h2⟩, h1⟩
    · push Not at h
      exact ⟨e, ZFSet.mem_sep.mpr ⟨he, .inr fun e' _ h1 ↦ h e' h1⟩, .refl he⟩
  obtain ⟨e, heG, he⟩ := LaverHitting.generic_meets hG hqG
    (inter_mem (hm.trans hE) hm.elem.1)
    (fun z hz ↦ (ZFSet.mem_sep.mp (ZFSet.mem_inter.mp hz).1).1) (hq.2 E hE ZFSet.sep_subset hEd)
  obtain ⟨heE, heN⟩ := ZFSet.mem_inter.mp he
  obtain ⟨-, h | h⟩ := ZFSet.mem_sep.mp heE
  · have hne' : ZFSet.sep (fun t ↦ ZFSet.pair t e ∈ resSet (P S hk) (P S hη) k) D ∈ N :=
      sep_mem_model hm hD (by bdef hne)
    obtain ⟨t, htN, ht⟩ := hm.pick hne' (h.imp fun t ht ↦ ZFSet.mem_sep.mpr ht)
    obtain ⟨htD, ht⟩ := ZFSet.mem_sep.mp ht
    exact ⟨t, htN, htD, ((mem_resSet hpr).mp ht).2 ▸ heG⟩
  · obtain ⟨v, -, h1, h2⟩ := hG.directed heG hsG
    obtain ⟨t, ht, h3⟩ := hd v h2
    exact (h _ h3.mem_left (h3.trans h1) t ht ((mem_resSet hpr).mpr ⟨hDP ht, rfl⟩)).elim

/-- **Good conditions at limit stages.** -/
theorem exists_good_limit (hB : Base S θ N) (hF : Demands S x N F) (hxN : x ∈ N)
    (hβ : β ∈ insert κ κ) (hlim : ∀ k ∈ β, insert k k ∈ β) (hβN : β ∈ N)
    (ih : ∀ k ∈ β, ∀ hk : k ∈ insert κ κ, Extendible S F N x k hk)
    (hl : l ∈ insert κ κ) (hlN : l ∈ N) (hxl : x ⊆ l) (hlβ : l ∈ β) (hq : Good S F N l q)
    (hpN : p ∈ N) (hp : p ∈ (top S).P) (hqp : (P S hl).Le q (restrict p l)) :
    ∃ r, Good S F N β r ∧ (P S hβ).Le r (restrict p β) ∧ (P S hl).Le (restrict r l) q := by
  have hm := hB.model
  have hNM := hm.elem.1
  have hβM := hm.trans hβN
  have hβo := csIter_isOrdinal S hβ
  have htop := ZFSet.mem_insert κ κ
  have hωN := omega_in hm hB.has
  have hsuc {k : ZFSet.{u}} (hkN : k ∈ N) (hk : k ∈ β) : insert k k ∈ N := by
    have hne : ∃ a, a ∈ N := ⟨_, hkN⟩
    obtain ⟨z, hz, h⟩ := hm.pick (sep_mem_model hm hβN (R := fun z ↦ k ∈ z ∧ (∀ y ∈ k, y ∈ z) ∧
      ∀ y ∈ z, y ∈ k ∨ y = k) (by bdef hne)) ⟨insert k k, ZFSet.mem_sep.mpr ⟨hlim k hk,
        ZFSet.mem_insert _ _, fun y hy ↦ ZFSet.mem_insert_of_mem _ hy, fun y hy ↦
          (ZFSet.mem_insert_iff.mp hy).symm⟩⟩
    obtain ⟨-, h1, h2, h3⟩ := ZFSet.mem_sep.mp h
    obtain rfl : z = insert k k := ZFSet.ext fun y ↦ ⟨fun hy ↦ ZFSet.mem_insert_iff.mpr
      (h3 y hy).symm, fun hy ↦ (ZFSet.mem_insert_iff.mp hy).elim (fun h ↦ h ▸ h1) (h2 y)⟩
    exact hz
  -- The supremum of the elements of the submodel.
  let η : ZFSet.{u} := ZFSet.sUnion (N ∩ β)
  have mη {z : ZFSet.{u}} : z ∈ η ↔ ∃ k ∈ N, k ∈ β ∧ z ∈ k := by
    rw [ZFSet.mem_sUnion]
    exact ⟨fun ⟨k, h, hz⟩ ↦ ⟨k, (ZFSet.mem_inter.mp h).1, (ZFSet.mem_inter.mp h).2, hz⟩,
      fun ⟨k, h1, h2, hz⟩ ↦ ⟨k, ZFSet.mem_inter.mpr ⟨h1, h2⟩, hz⟩⟩
  have hηM : η ∈ M.carrier := sUnion_mem (inter_mem hNM hβM)
  have hηo : ZFSet.IsOrdinal η := isOrdinal_sUnion fun k hk ↦ hβo.mem (ZFSet.mem_inter.mp hk).2
  have hηβ : η ⊆ β := fun z hz ↦ by
    obtain ⟨k, -, hk, hz⟩ := mη.mp hz
    exact hβo.isTransitive _ hk hz
  have hη : η ∈ insert κ κ := by
    have hκo := S.κ_ord
    rcases (hηo.eq_or_mem_of_subset hκo (hηβ.trans (sub_top S hβ))) with h | h
    · exact h ▸ htop
    · exact ZFSet.mem_insert_of_mem _ h
  have hc : Cut κ β η N := ⟨hη, hηβ, fun z hz hzβ ↦
    mη.mpr ⟨_, hsuc hz hzβ, hlim z hzβ, ZFSet.mem_insert _ _⟩, fun w hw ↦ by
      obtain ⟨k, hkN, hk, hwk⟩ := mη.mp hw
      exact ⟨k, hkN, hk, (hβo.mem hk).isTransitive _ hwk⟩⟩
  have hlη := hc.mem l hlN hlβ
  have hηne : η ≠ ∅ := fun h ↦ ZFSet.notMem_empty l (h ▸ hlη)
  have hηl : ∀ k ∈ η, insert k k ∈ η := fun k hk ↦ by
    obtain ⟨z, hzN, hz, hkz⟩ := mη.mp hk
    refine mη.mpr ⟨_, hsuc hzN hz, hlim z hz, ZFSet.mem_insert_iff.mpr ?_⟩
    have h1 := hβo.mem hz
    exact ((hβo.mem (hlim k (hβo.isTransitive _ hz hkz))).eq_or_mem_of_subset h1 fun y hy ↦
      (ZFSet.mem_insert_iff.mp hy).elim (fun h ↦ h ▸ hkz) (h1.isTransitive _ hkz ·))
  have hηκ := sub_top S hη
  obtain ⟨s₀, hs₀, hs₀l, hs₀p⟩ := exists_shape (w := ∅) hc hl hlN hlβ hxl
    (fun z hz ↦ (ZFSet.notMem_empty z hz).elim) hq hpN hp hqp
  -- An enumeration of the demands.
  have hC : ZFSet.prod ZFSet.omega N ∈ M.carrier := prod_mem omega_mem hNM
  obtain ⟨e, heM, hef, hes⟩ : HasSurjectionIn M.carrier ZFSet.omega (ZFSet.prod ZFSet.omega N) := by
    refine ((isCountableIn_iff_empty_or_surj hC).mp (isCountableIn_prod omega_mem hNM
      isCountableIn_omega hm.elem.2.1)).resolve_left fun h ↦ ?_
    exact ZFSet.notMem_empty _ (h ▸ ZFSet.pair_mem_prod.mpr ⟨zfNat_mem_omega 0, hlN⟩)
  -- The table of the possible steps.
  have hPη := (P S hη).P_mem
  have hTP := (top S).P_mem
  have hFM := hF.mem
  have hsh := definable_shape (S := S) hF.mem hNM hβM hηM (hm.trans hxN)
  have hse := definable_settled (S := S) hF.mem hηM
  let T := ZFSet.pairSep (fun z s ↦ ∃ w ∈ η, ∃ i ∈ ZFSet.omega, ∃ a ∈ N,
    (∃ j ∈ ZFSet.prod ZFSet.omega N, j = ZFSet.pair i a ∧ z = ZFSet.pair w j) ∧
      Shape S F N β η x w s ∧ (a ∈ (top S).P → Settled S F η i a s))
        (ZFSet.prod η (ZFSet.prod ZFSet.omega N)) (P S hη).P
  have hT : T ∈ M.carrier := pairSep_mem (by zfdef [hsh, hse]) (prod_mem hηM hC) hPη
  have mT {w i a s : ZFSet.{u}} : ZFSet.pair (ZFSet.pair w (ZFSet.pair i a)) s ∈ T ↔
      w ∈ η ∧ i ∈ ZFSet.omega ∧ a ∈ N ∧ s ∈ (P S hη).P ∧ Shape S F N β η x w s ∧
        (a ∈ (top S).P → Settled S F η i a s) := by
    constructor
    · intro h
      obtain ⟨_, -, _, hs, he, w', hw, i', hi, a', ha, ⟨_, -, rfl, he'⟩, h1, h2⟩ :=
        ZFSet.mem_pairSep.mp h
      obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp he
      obtain ⟨rfl, he₁⟩ := ZFSet.pair_inj.mp he'
      obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp he₁
      exact ⟨hw, hi, ha, hs, h1, h2⟩
    · rintro ⟨hw, hi, ha, hs, h⟩
      have hj := ZFSet.pair_mem_prod.mpr ⟨hi, ha⟩
      exact ZFSet.mem_pairSep.mpr ⟨_, ZFSet.pair_mem_prod.mpr ⟨hw, hj⟩, s, hs, rfl, w, hw, i, hi,
        a, ha, ⟨_, hj, rfl, rfl⟩, h⟩
  -- A second submodel.
  obtain ⟨θ', N', hm', hN'⟩ := TreePoset.exists_model_list (V := M.carrier) [(P S hη).P,
    (P S hη).le, powersetIn M.carrier (P S hη).P, T, e, s₀] (by
      simp [hPη, hT, heM, trans hPη hs₀p.mem_left, (P S hη).le_mem, powersetIn_mem hPη])
  have hPN' := hN' (P S hη).P (by simp)
  have hLN' := hN' (P S hη).le (by simp)
  have hTN' := hN' T (by simp)
  have hpow' := hm'.elem.2.2.1 (hN' (powersetIn M.carrier (P S hη).P) (by simp))
  obtain ⟨w, H, hw0⟩ := exists_route (hβ := hη) hB.proper hηne hηl hm' hpow' hPN' hLN'
  have hwM := H.mem
  have hle := definable_le (P S hη)
  let J (n s : ZFSet.{u}) : Prop := (∃ w' ∈ η, ZFSet.pair n w' ∈ w ∧ Shape S F N β η x w' s) ∧
    s ∈ (P S hη).P ∧ ∀ m ∈ n, ∀ i ∈ ZFSet.omega, ∀ a ∈ N, ZFSet.pair m (ZFSet.pair i a) ∈ e →
      a ∈ (top S).P → Settled S F η i a s
  have hωN' := omega_in hm' ⟨hPN', hLN'⟩
  have hne' : ∃ a, a ∈ N' := ⟨_, hPN'⟩
  have hext : LabelFusion.Extends H J := by
    rintro n G hG q' hq'G hq' s hsN hsP hsG ⟨⟨w', -, hw'e, hshape⟩, -, hset⟩
    obtain rfl : Setup.stage w n = w' := apply_eq_of_mem (isFunction_of_isFunc H.func) hw'e
    have hnN' := elemSubmodel_omega_subset hm'.mem hm'.regular hm'.omega hm'.elem.2.2 hne'
      (zfNat_mem_omega n)
    have hen := pair_apply_mem (isFunction_of_isFunc hef)
      ((dom_eq_of_isFunc hef).symm ▸ zfNat_mem_omega n)
    have henN' : apply e (zfNat n) ∈ N' := elemSubmodel_apply_mem hm'.mem hm'.regular
      hm'.elem.2.2 (hN' e (by simp)) hnN' (isFunction_of_isFunc hef)
      ((dom_eq_of_isFunc hef).symm ▸ zfNat_mem_omega n)
    obtain ⟨i, hi, a, haN, hea⟩ := ZFSet.mem_prod.mp (apply_mem_codomain hef (zfNat_mem_omega n))
    rw [hea] at hen henN'
    obtain ⟨hwN', hwη⟩ := H.info (n + 1)
    let z := ZFSet.pair (Setup.stage w (n + 1)) (ZFSet.pair i a)
    have hz : z ∈ N' := elemSubmodel_pair_mem hm'.mem hm'.regular hm'.omega hm'.elem.2.2 hwN' henN'
    have hD : ZFSet.sep (fun s' ↦ ZFSet.pair s' s ∈ (P S hη).le ∧ ZFSet.pair z s' ∈ T)
        (P S hη).P ∈ N' := by
      generalize z = z at hz
      exact sep_mem_model hm' hPN' (by bdef hne')
    obtain ⟨hPw, hLw, -⟩ := csIter_reflect_stage S hm'.mem hm'.regular hη hpow' hm'.elem hPN' hLN'
      (H.index n) (H.sub n) (H.info n).1
    obtain ⟨t, htN, htD, htG⟩ := exists_mem_of_dense (hη := hη) (hk := H.index n) hm' ⟨hPN', hLN'⟩
      ⟨hPw, hLw⟩ (H.sub n) (H.info n).1 hG hq' hq'G hD ZFSet.sep_subset hsG fun v hv ↦ by
        by_cases haP : a ∈ (top S).P
        · obtain ⟨t, h1, h2, h3, h4⟩ := exists_shape_step hB hF hβ hβN hc ih (H.index n) hshape hv
            hwη hi haN haP
          exact ⟨t, ZFSet.mem_sep.mpr ⟨h1.mem_left, h1, mT.mpr ⟨hwη, hi, haN, h1.mem_left, h3,
            fun _ ↦ h4⟩⟩, h2⟩
        · obtain ⟨t, h1, h2, h3, -⟩ := exists_shape_step hB hF hβ hβN hc ih (H.index n) hshape hv
            hwη hi (elemSubmodel_empty_mem hm.mem hm.regular hm.omega hm.elem.2.2 ⟨_, hlN⟩)
            (top S).one_mem_P
          exact ⟨t, ZFSet.mem_sep.mpr ⟨h1.mem_left, h1, mT.mpr ⟨hwη, hi, haN, h1.mem_left, h3,
            fun h ↦ (haP h).elim⟩⟩, h2⟩
    obtain ⟨-, hts, htT⟩ := ZFSet.mem_sep.mp htD
    obtain ⟨-, -, -, htP, h1, h2⟩ := mT.mp htT
    refine ⟨t, htN, hts, htG, ⟨_, hwη, H.entry (n + 1), h1⟩, htP,
      fun m hm₁ i' hi' a' ha' he' haP ↦ ?_⟩
    obtain ⟨m, hmn, rfl⟩ := mem_zfNat_nat_iff.mp hm₁
    rcases (Nat.lt_succ_iff.mp hmn).lt_or_eq with hlt | rfl
    · exact (hset _ (mem_zfNat_nat_iff.mpr ⟨m, hlt, rfl⟩) i' hi' a' ha' he' haP).mono
        (lift_le _ hηκ hts)
    · obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp ((isFunction_of_isFunc hef).2 _ _ _ he' hen)
      exact h2 haP
  obtain ⟨r, hr, hrJ⟩ := LabelFusion.exists_fusion H (J := J) (by unfold J; zfdef [hsh, hse]) hext
    hs₀p.mem_left (hN' s₀ (by simp)) ⟨⟨_, (H.info 0).2, H.entry 0, hw0.symm ▸ hs₀⟩, hs₀p.mem_left,
      fun m hm₁ ↦ (ZFSet.notMem_empty m hm₁).elim⟩
  have hrβ := lift_le hβ hηβ hr
  refine ⟨r, good_of_forall hβ hrβ.mem_left fun K hK hrK i hi a haN haP haK ↦ ?_, ?_, ?_⟩
  · have hK' := Unpredictable.upTo_generic (S := S) hη hηβ hK
    have hrK' : r ∈ Unpredictable.upTo S hη K := ⟨hr.mem_left, hrK⟩
    obtain ⟨j, hj, hje⟩ := hes _ (ZFSet.pair_mem_prod.mpr ⟨hi, haN⟩)
    obtain ⟨m, rfl⟩ := mem_omega_iff.mp hj
    have hm1 : zfNat.{u} (m + 1) ∈ M.carrier := trans omega_mem (zfNat_mem_omega (m + 1))
    have hJd : Definable2 M.carrier J := by unfold J; zfdef [hsh, hse]
    have hN'M := hm'.elem.1
    obtain ⟨s, hsK, ⟨s', -, hss, -, -, hset⟩, -⟩ := hK'.meets_definable_denseBelow hrK'
      (Q := fun u ↦ ∃ s ∈ N', (P S hη).Le u s ∧ J (zfNat (m + 1)) s)
      (by generalize zfNat (m + 1) = n at hm1; zfdef [hle, hJd]) fun v _ hv ↦ by
        obtain ⟨u, h1, h2⟩ := hrJ (m + 1) v hv
        exact ⟨u, h1.mem_left, h1, h2⟩
    have haK' : restrict a η ∈ Unpredictable.upTo S hη K := by
      have := Unpredictable.restrict_mem_generic (S := S) hη hηβ hK haK
      rwa [restrict_restrict_of_subset hηβ] at this
    obtain h | ⟨t, ht, u, hu, h1, h2, h3, h4⟩ :=
        hset _ (mem_zfNat_nat_iff.mpr ⟨m, by omega, rfl⟩) i hi a haN hje haP
    · obtain ⟨y, hy, h1, h2⟩ := hK'.directed hsK haK'
      exact (h y ((mem_stage_iff hη).mp (hK'.subset hy)).1 (lift_le _ hηκ (h1.trans hss))
        (lift_le _ hηκ h2)).elim
    · have hup {b : ZFSet.{u}} (hb : b ∈ (top S).P) (hs'b : (top S).Le s' (restrict b η)) :
          restrict b η ∈ K := by
        have h5 := (le_stage_iff hη hss.mem_right (res_mem hη hb)).mp hs'b
        exact (hK'.upward hsK h5.mem_right (hss.trans h5)).2
      refine ⟨t, ht, u, hu, h1, h2, ?_, ?_⟩
      · rw [← hc.restrict_eq hm (hF.entry i t u h1).2.1 ht]
        exact hup ht h3
      · have h5 := (hF.entry i t u h1).2.2.2.2
        have hxη := hxl.trans (hηo.isTransitive _ hlη)
        rw [restrict_eq_self h5 (hxη.trans hηβ), ← restrict_eq_self h5 hxη]
        exact hup hu h4
  · rw [← hc.restrict_eq hm hpN hp]
    exact lift_le _ hηβ (hr.trans hs₀p)
  · have := csIter_le_restrict S hl hη hr
    rwa [hs₀l] at this

/-- **Good conditions extend to later stages**, if from the stage `x` on the iterands have
conditions which meet countably many traces. -/
theorem extendible (hB : Base S θ N) (hF : Demands S x N F) (hxN : x ∈ N)
    (hTr : ∀ γ (hγ : γ ∈ κ), x ⊆ γ → ∀ K (hK : IsGeneric (stage S hγ) K),
      RowHitting.MeetsTraces (M.extend _ hK).carrier ((csIterStageQ M S hγ).eval hK)) :
    ∀ β (hβ : β ∈ insert κ κ), Extendible S F N x β hβ := by
  have hm := hB.model
  have hself {β : ZFSet.{u}} (hβ hβ' : β ∈ insert κ κ) {q p : ZFSet.{u}} (hq : Good S F N β q)
      (h : (P S hβ).Le q (restrict p β)) : ∃ r, Good S F N β r ∧
        (P S hβ').Le r (restrict p β) ∧ (P S hβ).Le (restrict r β) q :=
    ⟨q, hq, h, hq.2.1.symm ▸ .refl h.mem_left⟩
  refine PartitionForcing.stage_induction (fun h _ l hl _ _ hle q p hq _ _ hqp ↦ ?_)
    (fun γ hγ hs ih hsN l hl hlN hxl hle q p hq hpN hp hqp ↦ ?_)
    (fun β hβ hne hlim ih hβN l hl hlN hxl hle q p hq hpN hp hqp ↦ ?_) S
  · obtain rfl : l = ∅ := (ZFSet.eq_empty _).mpr fun z hz ↦ ZFSet.notMem_empty z (hle hz)
    exact hself _ _ hq hqp
  · by_cases hγl : γ ∈ l
    · obtain rfl : l = insert γ γ := ZFSet.ext fun z ↦ ⟨(hle ·), fun hz ↦
        (ZFSet.mem_insert_iff.mp hz).elim (fun h ↦ h ▸ hγl)
          ((csIter_isOrdinal S hl).isTransitive _ hγl ·)⟩
      exact hself _ _ hq hqp
    have hlγ : l ⊆ γ := fun z hz ↦ (ZFSet.mem_insert_iff.mp (hle hz)).resolve_left
      fun h ↦ hγl (h ▸ hz)
    have hγN : γ ∈ N := by
      have hne : ∃ a, a ∈ N := ⟨_, hlN⟩
      obtain ⟨z, hz, h⟩ := hm.pick (sep_mem_model hm hsN (R := fun z ↦ ∀ y ∈ insert γ γ, y ∉ z →
        y = z) (by generalize insert γ γ = b at hsN ⊢; bdef hne)) ⟨γ, ZFSet.mem_sep.mpr
          ⟨ZFSet.mem_insert _ _, fun y hy h ↦ (ZFSet.mem_insert_iff.mp hy).resolve_right h⟩⟩
      obtain ⟨h1, h2⟩ := ZFSet.mem_sep.mp h
      by_cases h3 : γ ∈ z
      · rcases ZFSet.mem_insert_iff.mp h1 with rfl | h4
        · exact hz
        · exact (ZFSet.mem_asymm h3 h4).elim
      · exact (h2 γ (ZFSet.mem_insert _ _) h3).symm ▸ hz
    obtain ⟨r, hr, hrp, hrq⟩ := ih hγN l hl hlN hxl hlγ q p hq hpN hp hqp
    obtain ⟨r', h1, h2, h3⟩ := exists_good_succ hB hF hγN hsN hs (hxl.trans hlγ)
      (hTr γ hγ (hxl.trans hlγ)) hr hpN hp hrp
    refine ⟨r', h1, h2, ?_⟩
    have := csIter_le_restrict S hl (ZFSet.mem_insert_of_mem κ hγ) h3
    rw [restrict_restrict_of_subset hlγ] at this
    exact this.trans hrq
  · rcases (csIter_isOrdinal S hl).eq_or_mem_of_subset (csIter_isOrdinal S hβ) hle with rfl | hlβ
    · exact hself _ _ hq hqp
    · exact exists_good_limit hB hF hxN hβ hlim hβN ih hl hlN hxl hlβ hq hpN hp hqp

end TopologyByExample.Forcing.TraceIteration
