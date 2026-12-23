/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.ConvergenceModels.Diamond.TraceGood
import TopologyByExample.Forcing.Iteration.Splice
import TopologyByExample.Forcing.PartitionForcing.Definability
import TopologyByExample.Forcing.PartitionTight.Closure
import TopologyByExample.Forcing.NoNewReals.NameChain
import TopologyByExample.Forcing.RandomGuess.LastValue
import all TopologyByExample.Forcing.HechlerIteration.Ground
import all TopologyByExample.Forcing.PartitionTight.Tail

/-!
# Good conditions at successor stages

If the iterand at `γ` has conditions which meet countably many traces, then a good condition of the
stage `γ` extends to a good condition of the next stage, below any given condition of the submodel
which is compatible with it in the obvious way. In the extension by the stage `γ` the given sets
become countably many subsets of the iterand which are dense in the extended submodel.

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver.
-/

public section

universe u

namespace TopologyByExample.Forcing.TraceIteration

open TransitiveModel PPointLimit PartitionTight RandomGuess
open LaverHitting.Successor (stage steps)

variable {M : CTM.{u}} {κ γ : ZFSet.{u}} {S : CSIterSpec M κ} {F N θ x q p : ZFSet.{u}}
  {hγ : γ ∈ κ} {hs : insert γ γ ∈ insert κ κ} {K : Set ZFSet.{u}}

/-- The submodel contains the iteration, and every iterand is proper. -/
structure Base (S : CSIterSpec M κ) (θ N : ZFSet.{u}) : Prop where
  proper : CSIterAllProper M S
  model : Model M.carrier θ N
  power : powersetIn M.carrier (top S).P ∈ heredCardLtIn M.carrier θ
  has : Has N (top S)

/-- Good conditions are generic for the submodel. -/
theorem Good.isNGeneric {k : ZFSet.{u}} (h : Good S F N k q) (hk : k ∈ insert κ κ)
    (hF : Demands S x N F) (hB : Base S θ N) (hkN : k ∈ N) :
    IsNGenericIn M.carrier (P S hk) N q := by
  refine ⟨h.mem hk, fun D hD hDP hDd r hr ↦ ?_⟩
  have hm := hB.model
  obtain ⟨hkP, hkL, -⟩ := csIter_reflect_stage S hm.mem hm.regular (ZFSet.mem_insert κ κ) hB.power
    hm.elem hB.has.carrier hB.has.order hk (sub_top S hk) hkN
  have hne : ∃ a, a ∈ N := ⟨_, hD⟩
  have hTP := hB.has.carrier
  have hpr : Proj (P S hk) (top S) k := proj_stage S hk (ZFSet.mem_insert κ κ) (sub_top S hk)
  have hRS := resSet_in (P := P S hk) hm ⟨hkP, hkL⟩ hB.has hkN
  let D' := ZFSet.sep (fun t ↦ ∃ d ∈ D, ∃ c ∈ csIterP M S k,
    ZFSet.pair t c ∈ resSet (P S hk) (top S) k ∧ ZFSet.pair c d ∈ csIterLe M S k) (top S).P
  have hD' : D' ∈ N := sep_mem_model hm hTP (by bdef hne)
  have hdense : (top S).IsDense D' := fun t ht ↦ by
    obtain ⟨d, hd, hdt⟩ := hDd _ (res_mem hk ht)
    obtain ⟨h1, h2, h3, -⟩ := csIterConcat_props S hk (ZFSet.mem_insert κ κ) (sub_top S hk)
      hdt.mem_left ht hdt
    exact ⟨_, ZFSet.mem_sep.mpr ⟨h1, d, hd, d, hdt.mem_left,
      (mem_resSet hpr).mpr ⟨h1, h2.symm⟩, (P S hk).le_refl d hdt.mem_left⟩, h3⟩
  obtain ⟨K, hK, hrK⟩ := exists_generic M _ hr.mem_left
  obtain ⟨t, htN, htD, -, htK⟩ := h.exists_dense hk hF hK (hK.upward hrK hr.mem_right hr)
    hD' ZFSet.sep_subset hdense (a := (top S).one)
    (elemSubmodel_empty_mem hm.mem hm.regular hm.omega hm.elem.2.2 hne) (top S).one_mem_P
    (by
      have h : restrict (top S).one k = (P S hk).one :=
        (ZFSet.eq_empty _).mpr fun z hz ↦ ZFSet.notMem_empty z (mem_restrict.mp hz).1
      exact h.symm ▸ hK.one_mem)
  obtain ⟨ht, d, hd, c, -, hc, htd⟩ := ZFSet.mem_sep.mp htD
  obtain rfl := ((mem_resSet hpr).mp hc).2
  have htk := hm.restrict_mem htN hkN
  have hne' : ZFSet.sep (fun d ↦ ZFSet.pair (restrict t k) d ∈ csIterLe M S k) D ∈ N := by
    generalize restrict t k = c at htk
    exact sep_mem_model hm hD (by bdef hne)
  obtain ⟨d, hdN, hd'⟩ := hm.pick hne' ⟨d, ZFSet.mem_sep.mpr ⟨hd, htd⟩⟩
  obtain ⟨hd, htd⟩ := ZFSet.mem_sep.mp hd'
  have htd' : (P S hk).Le (restrict t k) d := htd
  obtain ⟨v, -, h1, h2⟩ := hK.directed hrK (hK.upward htK htd'.mem_right htd')
  exact ⟨d, ZFSet.mem_inter.mpr ⟨hd, hdN⟩, v, h1.mem_left, h1, h2⟩

/-- The submodel in the extension by the stage `γ`. -/
theorem exists_frame (hB : Base S θ N) (hF : Demands S x N F) (hγN : γ ∈ N)
    (hsN : insert γ γ ∈ N) (hK : IsGeneric (stage S hγ) K) (hq : Good S F N γ q) (hqK : q ∈ K) :
    Model (M.extend _ hK).carrier θ (genericSubmodel (stage S hγ) N K) ∧
      Has (genericSubmodel (stage S hγ) N K) ((csIterStageQ M S hγ).eval hK) ∧
      (∀ x ∈ N, x ∈ genericSubmodel (stage S hγ) N K) ∧
      (∀ A ∈ N, ∀ r ∈ genericSubmodel (stage S hγ) N K, r ∈ A → r ∈ N) ∧
      genericSet (stage S hγ) K ∈ genericSubmodel (stage S hγ) N K ∧
      (P S hs).P ∈ N ∧ (P S hs).le ∈ N ∧
      ∃ Y ∈ M.carrier, IsLast S hγ hs Y ∧ val K Y ∈ genericSubmodel (stage S hγ) N K := by
  let Q := csIterStageQ M S hγ
  let N₁ := genericSubmodel (stage S hγ) N K
  have hm := hB.model
  have hi := ZFSet.mem_insert_of_mem κ hγ
  have htop := ZFSet.mem_insert κ κ
  have hsκ := sub_top S hs
  obtain ⟨hPγ, hLγ, hpowγ⟩ := csIter_reflect_stage S hm.mem hm.regular htop hB.power
    hm.elem hB.has.carrier hB.has.order hi (sub_top S hi) hγN
  obtain ⟨hPs, hLs, hpows⟩ := csIter_reflect_stage S hm.mem hm.regular htop hB.power
    hm.elem hB.has.carrier hB.has.order hs hsκ hsN
  have h0 : (stage S hγ).one ∈ N := elemSubmodel_empty_mem hm.mem hm.regular hm.omega
    hm.elem.2.2 ⟨_, hγN⟩
  have hqg := hq.isNGeneric hi hF hB hγN
  have hal : aleph1In (M.extend _ hK).carrier = aleph1In M.carrier := proper_preserves_aleph1 M _
    (csIter_isProper_of_shelahIH S hi (csIter_shelah_extension S hB.proper hi)) hK
  have m₁ : Model (M.extend _ hK).carrier θ N₁ :=
    NoNewReals.model_extend hK hal hm hPγ hLγ hpowγ hqg hqK
  have up (x) (hx : x ∈ N) : x ∈ N₁ := sub_extend hm h0 hK.one_mem hK hx
  have down (A) (hA : A ∈ N) (r) (hr : r ∈ N₁) (hrA : r ∈ A) : r ∈ N := by
    obtain ⟨τ, h1, h2, rfl⟩ := (mem_genericSubmodel_iff _ hK.one_mem).mp hr
    exact genericSubmodel_val_mem_ground M (stage S hγ) hm.mem hm.regular hm.omega hpowγ hm.elem
      hPγ hLγ h0 hA h1 h2 hqg hK hqK hrA
  obtain ⟨hb, hcN, hpow⟩ := csIter_reflect_twoStep S hm.mem hm.regular hm.omega hs hpows hm.elem
    hPs hLs (ZFSet.mem_insert γ γ) hγN
  obtain ⟨A₀, haM, han, hinj, -, haN, hmem, hav⟩ :=
    twoStep_canonical_QP_name M (stage S hγ) Q hm.mem hm.regular hm.omega hm.elem hb
  obtain ⟨L, -, -, hln, hl, hlv⟩ :=
    twoStep_canonical_Qle_name M (stage S hγ) Q hm.mem hm.regular hm.omega hm.elem hcN h0
      (stage S hγ).one_mem_P (stage S hγ).le_one hmem hav
  have hQ : Has N₁ (Q.eval hK) :=
    ⟨(mem_genericSubmodel_iff _ hK.one_mem).mpr ⟨A₀, haN, han, hav K hK⟩,
      (mem_genericSubmodel_iff _ hK.one_mem).mpr ⟨L, hl, hln, hlv K hK⟩⟩
  obtain ⟨Y, hYN, hY⟩ := exists_last (hs := hs) hm hγN hb hPs h0
  have hΛ : val K Y ∈ N₁ := (mem_genericSubmodel_iff _ hK.one_mem).mpr ⟨Y, hYN, hY.name, rfl⟩
  exact ⟨m₁, hQ, up, down, genericSet_extend hm h0 hK.one_mem hPγ hK, hPs, hLs, Y, hm.trans hYN,
    hY, hΛ⟩

/-- Below the restriction of a condition with generic restriction there is one with a given last
value. -/
theorem exists_below (hK : IsGeneric (stage S hγ) K) (hs : insert γ γ ∈ insert κ κ)
    {a e w : ZFSet.{u}} (ha : a ∈ (top S).P)
    (haK : restrict a γ ∈ K) (he : e ∈ K) (hw : w ∈ ((csIterStageQ M S hγ).eval hK).P)
    (hwa : γ ∈ dom a → ((csIterStageQ M S hγ).eval hK).Le w (val K (apply a γ))) :
    ∃ r, (P S hs).Le r (restrict a (insert γ γ)) ∧ γ ∈ dom r ∧ restrict r γ ∈ K ∧
      (stage S hγ).Le (restrict r γ) e ∧ val K (apply r γ) = w := by
  have hγs : γ ⊆ insert γ γ := fun _ h ↦ ZFSet.mem_insert_of_mem _ h
  obtain ⟨e', heK, hep, heq⟩ := hK.directed haK he
  obtain ⟨r', h1, h2, h3, h4, h5⟩ := exists_realize hs hK heK hw
  by_cases hd : γ ∈ dom a
  · obtain ⟨v, h6, -, h7, h8, h9, h10⟩ := exists_common hK (res_mem hs ha)
      (by rw [dom_restrict]; exact ZFSet.mem_inter.mpr ⟨hd, ZFSet.mem_insert _ _⟩)
      ((restrict_restrict_of_subset hγs).symm ▸ haK) h1 h2 h3 he (by
        rw [h5, apply_restrict ((mem_csIterP S (ZFSet.mem_insert κ κ)).mp ha).2.1 hd
          (ZFSet.mem_insert _ _)]
        exact hwa hd)
    exact ⟨v, h6, h7, h8, h9, by rw [h10, h5]⟩
  · refine ⟨r', le_of_tail (hk := ZFSet.mem_insert_of_mem κ hγ) h1 (res_mem hs ha) ?_ ?_, h2, h3,
      h4.trans heq, h5⟩
    · rw [restrict_restrict_of_subset hγs]
      exact h4.trans hep
    · intro δ hδ hn hδd
      obtain rfl := (ZFSet.mem_insert_iff.mp hδ).resolve_right hn
      rw [dom_restrict] at hδd
      exact (hd (ZFSet.mem_inter.mp hδd).1).elim

/-- **One step.** In the extension by the stage `γ` there is a last value below which every
condition meets the demands. -/
theorem exists_last_value (hB : Base S θ N) (hF : Demands S x N F) (hγN : γ ∈ N)
    (hsN : insert γ γ ∈ N) (hK : IsGeneric (stage S hγ) K)
    (hTr : RowHitting.MeetsTraces (M.extend _ hK).carrier ((csIterStageQ M S hγ).eval hK))
    (hq : Good S F N γ q) (hqK : q ∈ K) (hpN : p ∈ N) (hp : p ∈ (top S).P)
    (hpK : restrict p γ ∈ K) :
    ∃ r, (P S hs).Le r (restrict p (insert γ γ)) ∧ γ ∈ dom r ∧ restrict r γ ∈ K ∧
      (stage S hγ).Le (restrict r γ) q ∧
      ∀ i ∈ ZFSet.omega, ∀ a ∈ N, a ∈ (top S).P → restrict a γ ∈ K → ∀ y,
        ((csIterStageQ M S hγ).eval hK).Le y (val K (apply r γ)) →
        (γ ∈ dom a → ((csIterStageQ M S hγ).eval hK).Le y (val K (apply a γ))) →
        ∃ t ∈ (top S).P, ∃ u ∈ (top S).P, ZFSet.pair i (ZFSet.pair t u) ∈ F ∧ (top S).Le t a ∧
          restrict t γ ∈ K ∧ restrict u γ ∈ K ∧
          ∃ y', ((csIterStageQ M S hγ).eval hK).Le y' y ∧
            (γ ∈ dom t → ((csIterStageQ M S hγ).eval hK).Le y' (val K (apply t γ))) := by
  classical
  let Q := csIterStageQ M S hγ
  let N₁ := genericSubmodel (stage S hγ) N K
  have hm := hB.model
  have hi := ZFSet.mem_insert_of_mem κ hγ
  have htop := ZFSet.mem_insert κ κ
  have hγs : γ ⊆ insert γ γ := fun _ h ↦ ZFSet.mem_insert_of_mem _ h
  have hsκ := sub_top S hs
  obtain ⟨m₁, hQ, up, down, hVK, hPs, hLs, Y, -, hY, hΛ⟩ :=
    exists_frame (hs := hs) hB hF hγN hsN hK hq hqK
  have hne : ∃ a, a ∈ N₁ := ⟨_, hQ.carrier⟩
  have hQc := hQ.carrier
  have hQo := hQ.order
  have mΛ {y r : ZFSet.{u}} := hY.mem_iff (y := y) (r := r) hK
  -- Last values of restrictions.
  have hlast {t : ZFSet.{u}} (ht : t ∈ (top S).P) (hd : γ ∈ dom t) :
      γ ∈ dom (restrict t (insert γ γ)) ∧
        apply (restrict t (insert γ γ)) γ = apply t γ ∧
        restrict (restrict t (insert γ γ)) γ = restrict t γ :=
    ⟨by rw [dom_restrict]; exact ZFSet.mem_inter.mpr ⟨hd, ZFSet.mem_insert _ _⟩,
      apply_restrict ((mem_csIterP S htop).mp ht).2.1 hd (ZFSet.mem_insert _ _),
      restrict_restrict_of_subset hγs⟩
  have hΛt {t : ZFSet.{u}} (ht : t ∈ (top S).P) (hd : γ ∈ dom t) (htK : restrict t γ ∈ K) :
      ZFSet.pair (val K (apply t γ)) (restrict t (insert γ γ)) ∈ val K Y := by
    obtain ⟨h1, h2, h3⟩ := hlast ht hd
    exact mΛ.mpr ⟨res_mem hs ht, h1, h3.symm ▸ htK, by rw [h2]⟩
  have hvQ {t : ZFSet.{u}} (ht : t ∈ (top S).P) (hd : γ ∈ dom t) (htK : restrict t γ ∈ K) :
      val K (apply t γ) ∈ (Q.eval hK).P := by
    obtain ⟨h1, h2, h3⟩ := hlast ht hd
    have := (last_le hK ((P S hs).le_refl _ (res_mem hs ht)) h1 (h3.symm ▸ htK)).2.mem_left
    rwa [h2] at this
  have hvN {t : ZFSet.{u}} (htN : t ∈ N) (ht : t ∈ (top S).P) (hd : γ ∈ dom t)
      (htK : restrict t γ ∈ K) : val K (apply t γ) ∈ N₁ := by
    have h1 := up _ (hm.restrict_mem htN hsN)
    obtain ⟨y, hy, hyΛ⟩ := m₁.pick (sep_mem_model m₁ hQc
      (R := fun y ↦ ZFSet.pair y (restrict t (insert γ γ)) ∈ val K Y)
      (by generalize restrict t (insert γ γ) = z at h1 ⊢; bdef hne))
      ⟨_, ZFSet.mem_sep.mpr ⟨hvQ ht hd htK, hΛt ht hd htK⟩⟩
    obtain ⟨-, hyΛ⟩ := ZFSet.mem_sep.mp hyΛ
    have h2 := (mΛ.mp hyΛ).2.2.2
    rw [(hlast ht hd).2.1] at h2
    exact h2 ▸ hy
  -- The countable family of subsets of the iterand.
  have hVF : F ∈ (M.extend _ hK).carrier := subset_genericExtension _ hK.one_mem hF.mem
  have hVN : N ∈ (M.extend _ hK).carrier := subset_genericExtension _ hK.one_mem hm.elem.1
  have hVP : (top S).P ∈ (M.extend _ hK).carrier :=
    subset_genericExtension _ hK.one_mem (top S).P_mem
  have hVL : (top S).le ∈ (M.extend _ hK).carrier :=
    subset_genericExtension _ hK.one_mem (top S).le_mem
  have hVγ := m₁.trans (up _ hγN)
  have hVs := m₁.trans (up _ hsN)
  have mK {z : ZFSet.{u}} : z ∈ genericSet (stage S hγ) K ↔ z ∈ K := mem_genericSet hK.subset
  have hVK' := m₁.trans hVK; have hVΛ := m₁.trans hΛ
  have hVω : ZFSet.omega ∈ (M.extend _ hK).carrier := omega_mem
  have hVQ := (Q.eval hK).P_mem
  have hVo := (Q.eval hK).le_mem
  let I := ZFSet.sep (fun z ↦ ∃ i ∈ ZFSet.omega, ∃ a ∈ N, z = ZFSet.pair i a ∧ a ∈ (top S).P ∧
    restrict a γ ∈ genericSet (stage S hγ) K) (ZFSet.prod ZFSet.omega N)
  have hI : I ∈ (M.extend _ hK).carrier := sep_mem_of_definable (by zfdef) (prod_mem hVω hVN)
  have mI {i a : ZFSet.{u}} : ZFSet.pair i a ∈ I ↔ i ∈ ZFSet.omega ∧ a ∈ N ∧ a ∈ (top S).P ∧
      restrict a γ ∈ K := by
    constructor
    · intro h
      obtain ⟨-, i', h1, a', h2, he, h3, h4⟩ := ZFSet.mem_sep.mp h
      obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp he
      exact ⟨h1, h2, h3, mK.mp h4⟩
    · rintro ⟨h1, h2, h3, h4⟩
      exact ZFSet.mem_sep.mpr ⟨ZFSet.pair_mem_prod.mpr ⟨h1, h2⟩, i, h1, a, h2, rfl, h3, mK.mpr h4⟩
  let R (i a X : ZFSet.{u}) : Prop :=
    (∃ t ∈ (top S).P, ∃ u ∈ (top S).P, ZFSet.pair i (ZFSet.pair t u) ∈ F ∧
      ZFSet.pair t a ∈ (top S).le ∧ restrict u γ ∈ genericSet (stage S hγ) K ∧
      ZFSet.pair X (restrict t (insert γ γ)) ∈ val K Y) ∨
    ∃ z ∈ (Q.eval hK).P, ZFSet.pair z (restrict a (insert γ γ)) ∈ val K Y ∧
      ∀ w ∈ (Q.eval hK).P, ZFSet.pair w X ∈ (Q.eval hK).le → ZFSet.pair w z ∉ (Q.eval hK).le
  let W := ZFSet.pairSep (fun j X ↦ ∃ i ∈ ZFSet.omega, ∃ a ∈ N, j = ZFSet.pair i a ∧ R i a X) I
    (Q.eval hK).P
  have hW : W ∈ (M.extend _ hK).carrier := pairSep_mem (by unfold R; zfdef) hI hVQ
  have mW {i a X : ZFSet.{u}} : ZFSet.pair (ZFSet.pair i a) X ∈ W ↔ ZFSet.pair i a ∈ I ∧
      X ∈ (Q.eval hK).P ∧ R i a X := by
    constructor
    · intro h
      obtain ⟨_, h1, _, h2, he, i', -, a', -, he', h3⟩ := ZFSet.mem_pairSep.mp h
      obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp he
      obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp he'
      exact ⟨h1, h2, h3⟩
    · rintro ⟨h1, h2, h3⟩
      exact ZFSet.mem_pairSep.mpr ⟨_, h1, _, h2, rfl, i, (mI.mp h1).1, a, (mI.mp h1).2.1, rfl, h3⟩
  obtain ⟨A, hA, hAi, hAs, hAc⟩ := Hechler.exists_family hW hI hVQ
  have hNc : IsCountableIn (M.extend _ hK).carrier N :=
    let ⟨f, hf, h⟩ := hm.elem.2.1
    ⟨f, subset_genericExtension _ hK.one_mem hf, h⟩
  have hAct : IsCountableIn (M.extend _ hK).carrier A := by
    have h1 := prod_mem hVω hVN
    exact isCountableIn_of_hasInjectionIn hA hI hAi (isCountableIn_of_subset hI h1 ZFSet.sep_subset
      (isCountableIn_prod hVω hVN isCountableIn_omega hNc))
  have hPs' := up _ hPs
  have hLs' := up _ hLs
  -- Each set of the family is dense in the submodel.
  have hdense : ∀ E ∈ A, ∀ w ∈ N₁, w ∈ (Q.eval hK).P → ∃ X ∈ N₁, X ∈ E ∧ (Q.eval hK).Le X w := by
    intro E hE w hw hwQ
    obtain ⟨j, hj, rfl⟩ := hAc E hE
    obtain ⟨i, hiω, a, haN, rfl⟩ := ZFSet.mem_prod.mp (ZFSet.sep_subset hj)
    obtain ⟨-, -, haP, haK⟩ := mI.mp hj
    have ha₁ := up _ (hm.restrict_mem haN hsN)
    -- A condition of the submodel below `a` with last value below `w`.
    have hstep (w' : ZFSet.{u}) (hw' : w' ∈ N₁) (hle : (Q.eval hK).Le w' w)
        (ha' : γ ∈ dom a → (Q.eval hK).Le w' (val K (apply a γ))) :
        ∃ X ∈ N₁, X ∈ Hechler.sec W (Q.eval hK).P (ZFSet.pair i a) ∧ (Q.eval hK).Le X w := by
      have hex : ∃ r, (P S hs).Le r (restrict a (insert γ γ)) ∧ ZFSet.pair w' r ∈ val K Y := by
        obtain ⟨r, h1, h2, h3, -, h4⟩ := exists_below hK hs haP haK haK hle.mem_left ha'
        exact ⟨r, h1, mΛ.mpr ⟨h1.mem_left, h2, h3, h4⟩⟩
      obtain ⟨r₀, hr₀N, hr₀⟩ := m₁.pick (sep_mem_model m₁ hPs'
        (R := fun r ↦ ZFSet.pair r (restrict a (insert γ γ)) ∈ (P S hs).le ∧
          ZFSet.pair w' r ∈ val K Y)
        (by generalize restrict a (insert γ γ) = z at ha₁ ⊢; bdef hne))
        (hex.imp fun r h ↦ ZFSet.mem_sep.mpr
          ⟨(show (P S hs).Le _ _ from h.1).mem_left, h⟩)
      obtain ⟨hr₀P, hr₀a, hr₀Λ⟩ := ZFSet.mem_sep.mp hr₀
      have hr₀a : (P S hs).Le r₀ (restrict a (insert γ γ)) := hr₀a
      have hr₀N := down _ hPs _ hr₀N hr₀P
      obtain ⟨-, hr₀d, hr₀K, hr₀v⟩ := mΛ.mp hr₀Λ
      obtain ⟨b, hbN, hb⟩ : ∃ b ∈ N, (top S).Le b a ∧ restrict b (insert γ γ) = r₀ := by
        have hpr : Proj (P S hs) (top S) (insert γ γ) := proj_stage S hs htop hsκ
        have hRS := resSet_in (P := P S hs) hm ⟨hPs, hLs⟩ hB.has hsN
        have hne' : ∃ a, a ∈ N := ⟨_, haN⟩
        have hTP := hB.has.carrier
        have hTL := hB.has.order
        obtain ⟨h1, h2, h3, -⟩ := csIterConcat_props S hs htop hsκ hr₀P haP hr₀a
        obtain ⟨b, hb, h⟩ := hm.pick (sep_mem_model hm hTP (R := fun b ↦
          ZFSet.pair b a ∈ (top S).le ∧
            ZFSet.pair b r₀ ∈ resSet (P S hs) (top S) (insert γ γ)) (by bdef hne'))
          ⟨_, ZFSet.mem_sep.mpr ⟨h1, h3, (mem_resSet hpr).mpr ⟨h1, h2.symm⟩⟩⟩
        obtain ⟨-, h4, h5⟩ := ZFSet.mem_sep.mp h
        exact ⟨b, hb, h4, ((mem_resSet hpr).mp h5).2.symm⟩
      have hbd : γ ∈ dom b := by
        have h := hr₀d
        rw [← hb.2, dom_restrict] at h
        exact (ZFSet.mem_inter.mp h).1
      obtain ⟨-, g2, g3⟩ := hlast hb.1.mem_left hbd
      have hbK : restrict b γ ∈ K := by rw [← g3, hb.2]; exact hr₀K
      have hbv : val K (apply b γ) = w' := by rw [← g2, hb.2, hr₀v]
      obtain ⟨t, ht, u, hu, htu, htb, htK, huK⟩ := hq.exists_hit hi hF.mem hK hqK hiω hbN
        hb.1.mem_left hbK
      have htN := (hF.entry i t u htu).2.1
      have h1 := eval_le htb hγ hbd hK htK
      rw [hbv] at h1
      refine ⟨_, hvN htN ht h1.1 htK, ZFSet.mem_sep.mpr ⟨h1.2.mem_left, mW.mpr ⟨hj, h1.2.mem_left,
        .inl ⟨t, ht, u, hu, htu, htb.trans hb.1, mK.mpr huK, hΛt ht h1.1 htK⟩⟩⟩, h1.2.trans hle⟩
    by_cases hd : γ ∈ dom a
    · by_cases hc : ∃ w', (Q.eval hK).Le w' w ∧ (Q.eval hK).Le w' (val K (apply a γ))
      · have hz := hvN haN haP hd haK
        obtain ⟨w', hw', h1⟩ := m₁.pick (sep_mem_model m₁ hQc (R := fun w' ↦
          ZFSet.pair w' w ∈ (Q.eval hK).le ∧ ZFSet.pair w' (val K (apply a γ)) ∈ (Q.eval hK).le)
          (by generalize val K (apply a γ) = z at hz ⊢; bdef hne))
          (hc.imp fun _ h ↦ ZFSet.mem_sep.mpr
            ⟨(show (Q.eval hK).Le _ _ from h.1).mem_left, h⟩)
        obtain ⟨-, h2, h3⟩ := ZFSet.mem_sep.mp h1
        exact hstep w' hw' h2 fun _ ↦ h3
      · push Not at hc
        exact ⟨w, hw, ZFSet.mem_sep.mpr ⟨hwQ, mW.mpr ⟨hj, hwQ, .inr ⟨_, hvQ haP hd haK,
          hΛt haP hd haK, fun v _ h1 h2 ↦ hc v h1 h2⟩⟩⟩, .refl hwQ⟩
    · exact hstep w hw (.refl hwQ) fun h ↦ (hd h).elim
  -- The condition of the iterand.
  obtain ⟨T, hTN, hTQ, hT⟩ : ∃ T ∈ N₁, T ∈ (Q.eval hK).P ∧
      (γ ∈ dom p → T = val K (apply p γ)) := by
    by_cases hd : γ ∈ dom p
    · exact ⟨_, hvN hpN hp hd hpK, hvQ hp hd hpK, fun _ ↦ rfl⟩
    · obtain ⟨T, h1, h2⟩ := m₁.pick hQc ⟨_, (Q.eval hK).one_mem_P⟩
      exact ⟨T, h1, h2, fun h ↦ (hd h).elim⟩
  obtain ⟨X₀, hX₀T, hX₀⟩ := hTr m₁.mem m₁.regular m₁.omega m₁.elem hQc hQo hA hAct hdense hTN hTQ
  obtain ⟨r, hrp, hrd, hrK, hrq, hrv⟩ := exists_below hK hs hp hpK hqK hX₀T.mem_left
    fun hd ↦ hT hd ▸ hX₀T
  refine ⟨r, hrp, hrd, hrK, hrq, fun i hiω a haN haP haK y hy hya ↦ ?_⟩
  rw [hrv] at hy
  have hj := mI.mpr ⟨hiω, haN, haP, haK⟩
  obtain ⟨X, hX, y', -, h1, h2⟩ := hX₀ _ (hAs _ hj) y hy
  obtain ⟨-, hX⟩ := ZFSet.mem_sep.mp hX
  obtain ⟨-, -, hR | hR⟩ := mW.mp hX
  · obtain ⟨t, ht, u, hu, htu, hta, huK, hXt⟩ := hR
    obtain ⟨-, h3, h4, h5⟩ := mΛ.mp hXt
    rw [restrict_restrict_of_subset hγs] at h4
    refine ⟨t, ht, u, hu, htu, hta, h4, mK.mp huK, y', h1, fun hd ↦ ?_⟩
    rw [(hlast ht hd).2.1] at h5
    rwa [h5]
  · obtain ⟨z, -, hz, hinc⟩ := hR
    obtain ⟨-, h3, -, h5⟩ := mΛ.mp hz
    have hd : γ ∈ dom a := by
      rw [dom_restrict] at h3
      exact (ZFSet.mem_inter.mp h3).1
    rw [(hlast haP hd).2.1] at h5
    exact (hinc y' h1.mem_left h2 (h5 ▸ h1.trans (hya hd))).elim

/-- **Good conditions at successor stages.** -/
theorem exists_good_succ (hB : Base S θ N) (hF : Demands S x N F) (hγN : γ ∈ N)
    (hsN : insert γ γ ∈ N) (hs : insert γ γ ∈ insert κ κ) (hxγ : x ⊆ γ)
    (hTr : ∀ K (hK : IsGeneric (stage S hγ) K),
      RowHitting.MeetsTraces (M.extend _ hK).carrier ((csIterStageQ M S hγ).eval hK))
    (hq : Good S F N γ q) (hpN : p ∈ N) (hp : p ∈ (top S).P)
    (hqp : (stage S hγ).Le q (restrict p γ)) :
    ∃ r, Good S F N (insert γ γ) r ∧ (P S hs).Le r (restrict p (insert γ γ)) ∧
      (stage S hγ).Le (restrict r γ) q := by
  have hi := ZFSet.mem_insert_of_mem κ hγ
  have htop := ZFSet.mem_insert κ κ
  have hγs : γ ⊆ insert γ γ := fun _ h ↦ ZFSet.mem_insert_of_mem _ h
  obtain ⟨K, hK, hqK⟩ := exists_generic M _ hqp.mem_left
  obtain ⟨r₁, h1, hd₁, h2, h3, h4⟩ := exists_last_value (hs := hs) hB hF hγN hsN hK (hTr K hK) hq
    hqK hpN hp (hK.upward hqK hqp.mem_right hqp)
  by_contra hno
  have hPM := (P S hs).P_mem
  have hNM := hB.model.elem.1
  have hr₁M := trans hPM h1.mem_left
  have hbad := definable_bad (S := S) hF.mem (csIter_mem_M S hs)
  have hle := definable_le (P S hs)
  have hTM := (top S).P_mem
  have hsM := csIter_mem_M S hs
  have hγM := csIter_mem_M S hi
  have hFM := hF.mem
  have hL := definable_le (top S)
  obtain ⟨_, hv, ⟨v, hvP, hvr, i, hiω, a, haN, haP, hvB, rfl⟩, -⟩ :=
    hK.meets_definable_denseBelow h2 (Q := fun e ↦ ∃ v ∈ (P S hs).P, (P S hs).Le v r₁ ∧
      ∃ i ∈ ZFSet.omega, ∃ a ∈ N, a ∈ (top S).P ∧ Bad S F (insert γ γ) i a v ∧ e = restrict v γ)
      (by unfold Bad; zfdef [hle, hL]) fun e _ he ↦ by
        obtain ⟨g1, g2, g3, -⟩ := csIterConcat_props S hi hs hγs he.mem_left h1.mem_left he
        have hng : ¬ Good S F N (insert γ γ) (csIterConcat e γ r₁) := fun hg ↦
          hno ⟨_, hg, g3.trans h1, by rw [g2]; exact he.trans h3⟩
        obtain ⟨g4, g5⟩ := (mem_stage_iff hs).mp g1
        unfold Good at hng
        push Not at hng
        obtain ⟨i, hi', a, haN, ha, v, hv, hvc, hvb⟩ := hng g4 g5
        have hvP := (mem_stage_iff hs).mpr ⟨hv, hvb.2.1⟩
        have hvc := (le_stage_iff hs hvP g1).mp hvc
        have g6 := csIter_le_restrict S hi hs hvc
        rw [g2] at g6
        exact ⟨_, g6.mem_left, g6, v, hvP, hvc.trans g3, i, hi', a, haN, ha, hvb, rfl⟩
  obtain ⟨-, -, hva, hvb⟩ := hvB
  have hva := (le_stage_iff hs hvP (res_mem hs haP)).mp hva
  obtain ⟨hvd, hvv⟩ := last_le hK hvr hd₁ hv
  have haK : restrict a γ ∈ K := by
    have := csIter_le_restrict S hi hs hva
    rw [restrict_restrict_of_subset hγs] at this
    exact hK.upward hv this.mem_right this
  have hap {t : ZFSet.{u}} (ht : t ∈ (top S).P) (hd : γ ∈ dom t) :
      γ ∈ dom (restrict t (insert γ γ)) ∧
        apply (restrict t (insert γ γ)) γ = apply t γ :=
    ⟨by rw [dom_restrict]; exact ZFSet.mem_inter.mpr ⟨hd, ZFSet.mem_insert _ _⟩,
      apply_restrict ((mem_csIterP S htop).mp ht).2.1 hd (ZFSet.mem_insert _ _)⟩
  obtain ⟨t, ht, u, hu, htu, hta, htK, huK, y', hy', hyt⟩ := h4 i hiω a haN haP haK _ hvv
    fun hd ↦ by
      have := (last_le hK hva (hap haP hd).1 hv).2
      rwa [(hap haP hd).2] at this
  obtain ⟨H, hH, hyH⟩ := exists_generic (M.extend _ hK) _ hy'.mem_left
  obtain ⟨-, -, -, -, -, -, -, Y, hY, hYl, -⟩ :=
    exists_frame (hs := hs) hB hF hγN hsN hK hq hqK
  have hG := join_isGeneric (hs := hs) hK hH hYl hY
  have hvG : v ∈ join S hs K H := ⟨hvP, hv, fun _ ↦ hH.upward hyH hy'.mem_right hy'⟩
  have htG : restrict t (insert γ γ) ∈ join S hs K H := by
    refine ⟨res_mem hs ht, by rwa [restrict_restrict_of_subset hγs], fun hd ↦ ?_⟩
    have hd' : γ ∈ dom t := by
      rw [dom_restrict] at hd
      exact (ZFSet.mem_inter.mp hd).1
    rw [(hap ht hd').2]
    exact hH.upward hyH (hyt hd').mem_right (hyt hd')
  have huG : restrict u (insert γ γ) ∈ join S hs K H := by
    refine ⟨res_mem hs hu, by rwa [restrict_restrict_of_subset hγs], fun hd ↦ ?_⟩
    rw [dom_restrict, ← (hF.entry i t u htu).2.2.2.2, dom_restrict] at hd
    exact (ZFSet.mem_irrefl _ (hxγ (ZFSet.mem_inter.mp (ZFSet.mem_inter.mp hd).1).2)).elim
  obtain ⟨w₁, hw₁, h5, h6⟩ := hG.directed hvG htG
  obtain ⟨w, hw, h7, h8⟩ := hG.directed hw₁ huG
  obtain ⟨h9, h10⟩ := (mem_stage_iff hs).mp hw.1
  have hsκ := sub_top S hs
  exact hvb t ht u hu htu hta w h9 h10 (lift_le _ hsκ (h7.trans h5)) (lift_le _ hsκ (h7.trans h6))
    (lift_le _ hsκ h8)

end TopologyByExample.Forcing.TraceIteration
