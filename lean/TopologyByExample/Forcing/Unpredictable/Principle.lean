/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.ProperIteration.Stages
public import TopologyByExample.Forcing.TreeNormality.UnpredictableModel
public import TopologyByExample.Forcing.Unpredictable.Crossing
import all TopologyByExample.Forcing.TreeNormality.UnpredictableModel
import TopologyByExample.Forcing.Layer025
import TopologyByExample.Forcing.MeasuredModel.EarlyNames
import TopologyByExample.Forcing.PartitionForcing.Definability
import TopologyByExample.Forcing.PPoint.LimitMaster
import TopologyByExample.Forcing.Unpredictable.GoodModel
import TopologyByExample.Forcing.Unpredictable.Sequence
import TopologyByExample.Forcing.Unpredictable.Trace
import TopologyByExample.Forcing.Unpredictable.Values

/-!
# The unpredictability principle after countable support iterations

Consider a countable support iteration of length `ω₂` over a model of CH whose iterands satisfy
Shelah's isomorphism condition and are determined by the models over which they are taken. Suppose
that at each limit stage some condition is moved off itself by an involution of the generic filters
which fixes the earlier coordinates. Then the unpredictability principle holds in the last model:
for each stationary set `E` of countable ordinals and each coding of answers `Q` there is a set `A`
of countable ordinals which no function predicts at club many members of `E`.

The set `A` consists of the `e` such that the chosen condition at the stage `v e` belongs to the
generic filter, where `v` is a continuous sequence of stages above a stage whose model contains `E`
and `Q`. If a function `r` predicted `A`, this would be forced by some condition `p`. We take a
countable elementary submodel `N` containing `p` and names for the functions, with `e = N ∩ ω₁` in
`E`, and two generic filters which contain `p`, agree up to the stage `v e` and contain the same
conditions of `N`, while exactly one of them puts `e` into `A`. The two values of `r` agree below
`e`, so that they give the same prediction at `e`, which is a contradiction.

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver.
-/

public section

universe u

namespace TopologyByExample.Forcing.Unpredictable

open TransitiveModel PPointLimit ProperIteration CoherentNormality

variable {M : CTM.{u}} {S : CSIterSpec M (aleph2In M.carrier)} {T : ZFSet.{u}}
  {G : Set ZFSet.{u}}

/-- The part of a coding which matters for the answers at countable ordinals. -/
private theorem failsBelow_congr {W E Q Q' A r h : ZFSet.{u}}
    (hQ : ∀ e ∈ W, ∀ m ∈ ZFSet.omega, ∀ a ∈ W, ∀ i ∈ W, Rel₄ Q e m a i ↔ Rel₄ Q' e m a i)
    (hr : ZFSet.IsFunc W W r) (h' : FailsBelow W ZFSet.omega E Q' A r h) :
    FailsBelow W ZFSet.omega E Q A r h := by
  obtain ⟨e, he, heE, hc, hm⟩ := h'
  have hA (m) (hm : m ∈ ZFSet.omega) : Answers W Q r e m ↔ Answers W Q' r e m := by
    refine exists_congr fun a ↦ and_congr_right fun _ ↦ exists_congr fun i ↦
      and_congr_right fun hi ↦ and_congr_right fun hai ↦ hQ e he m hm a ?_ i hi
    exact (ZFSet.pair_mem_prod.mp (hr.1 hai)).1
  refine ⟨e, he, heE, hc, hm.imp (fun ⟨h1, h2⟩ ↦ ⟨h1, fun n hn ↦ ?_⟩)
    fun ⟨h1, h2⟩ ↦ ⟨h1, fun n hn ↦ ?_⟩⟩
  · obtain ⟨m, hm, hnm, h3⟩ := h2 n hn
    exact ⟨m, hm, hnm, fun h ↦ h3 ((hA m hm).mp h)⟩
  · obtain ⟨m, hm, hnm, h3⟩ := h2 n hn
    exact ⟨m, hm, hnm, (hA m hm).mpr h3⟩

/-- The statement that `r` and `h` are functions and `r` predicts `A` at the members of `E` closed
under `h`. -/
private def Predicts (W w E Q A r h : ZFSet.{u}) : Prop :=
  ZFSet.IsFunc W W r ∧ ZFSet.IsFunc W W h ∧ ¬ FailsBelow W w E Q A r h

private theorem predicts_def (r h E Q A W w : ℕ) : PureDelta0 (fun ρ : ℕ → ZFSet.{u} ↦
    Predicts (ρ W) (ρ w) (ρ E) (ρ Q) (ρ A) (ρ r) (ρ h)) :=
  (PureDelta0.isFunc W W r).and ((PureDelta0.isFunc W W h).and (failsBelow_def W w E Q A r h).not)

/-- Two functions which agree below `e` cannot both predict, when the predicted sets differ at
`e`. -/
private theorem false_of_predicts {W E Q A A' r r' h h' e : ZFSet.{u}} (he : e ∈ W) (heE : e ∈ E)
    (hp : Predicts W ZFSet.omega E Q A r h) (hp' : Predicts W ZFSet.omega E Q A' r' h')
    (hc : ClosedUnder W h e) (hc' : ClosedUnder W h' e) (heA : e ∈ A) (heA' : e ∉ A')
    (hr : ∀ a ∈ e, ∀ i ∈ W, ZFSet.pair a i ∈ r ↔ ZFSet.pair a i ∈ r') : False := by
  have hAn (m) : Answers W Q r e m ↔ Answers W Q r' e m :=
    exists_congr fun a ↦ and_congr_right fun ha ↦ exists_congr fun i ↦ and_congr_right fun hi ↦
      and_congr_left fun _ ↦ hr a ha i hi
  have h1 : ¬ ∀ n ∈ ZFSet.omega, ∃ m ∈ ZFSet.omega, n ∈ m ∧ ¬ Answers W Q r e m :=
    fun h ↦ hp.2.2 ⟨e, he, heE, hc, .inl ⟨heA, h⟩⟩
  have h2 : ¬ ∀ n ∈ ZFSet.omega, ∃ m ∈ ZFSet.omega, n ∈ m ∧ Answers W Q r' e m :=
    fun h ↦ hp'.2.2 ⟨e, he, heE, hc', .inr ⟨heA', h⟩⟩
  push Not at h1 h2
  obtain ⟨n, hn, h1⟩ := h1
  obtain ⟨k, hk, h2⟩ := h2
  obtain ⟨m, hm, hnm, hkm⟩ : ∃ m ∈ ZFSet.omega.{u}, n ∈ m ∧ k ∈ m := by
    obtain ⟨i, rfl⟩ := mem_omega_iff.mp hn
    obtain ⟨j, rfl⟩ := mem_omega_iff.mp hk
    exact ⟨zfNat (i + j + 1), zfNat_mem_omega _, (zfNat_mem_zfNat_iff _ _).mpr (by omega),
      (zfNat_mem_zfNat_iff _ _).mpr (by omega)⟩
  exact h2 m hm hkm ((hAn m).mp (h1 m hm hnm))

/-- A name for the set of the `e` such that the condition which `T` assigns to the stage `v e`
belongs to the generic filter. -/
private theorem exists_chosen_name (hT : SwapSystem S T) {x v : ZFSet.{u}}
    (hx : x ∈ aleph2In M.carrier) (hxl : ∀ c ∈ x, insert c c ∈ x) (hv : v ∈ M.carrier)
    (hvf : ZFSet.IsFunc (aleph1In M.carrier) x v) :
    ∃ a ∈ M.carrier, IsName (P S (ZFSet.mem_insert_of_mem _ hx)).P a ∧
      ∀ B, IsGeneric (P S (ZFSet.mem_insert_of_mem _ hx)) B → ∀ e, e ∈ val B a ↔
        e ∈ aleph1In M.carrier ∧ ∃ t ∈ B, ZFSet.pair (apply v e) t ∈ T := by
  have := M.model
  have hxi := ZFSet.mem_insert_of_mem (aleph2In M.carrier) hx
  have hWM : aleph1In M.carrier ∈ M.carrier := aleph1In_mem
  have hvp {e d : ZFSet.{u}} (h : ZFSet.pair e d ∈ v) : apply v e = d :=
    apply_eq_of_mem (isFunction_of_isFunc hvf) h
  have hTM := hT.mem
  have hxM := csIter_mem_M S hxi
  have hPxM := (P S hxi).P_mem
  let R (e t : ZFSet.{u}) := ∃ d ∈ x, ZFSet.pair e d ∈ v ∧ ZFSet.pair d t ∈ T
  have hR : Definable2 M.carrier R := by zfdef
  let Z := ZFSet.pairSep R (aleph1In M.carrier) (P S hxi).P
  have hZ : Z ∈ M.carrier := pairSep_mem hR hWM hPxM
  have hZm {e t : ZFSet.{u}} : ZFSet.pair e t ∈ Z ↔
      e ∈ aleph1In M.carrier ∧ ZFSet.pair (apply v e) t ∈ T := by
    constructor
    · intro h
      obtain ⟨e', he, t', -, hp, d, -, hd, ht⟩ := ZFSet.mem_pairSep.mp h
      obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hp
      exact ⟨he, (hvp hd).symm ▸ ht⟩
    · rintro ⟨he, ht⟩
      have hd := apply_mem_codomain hvf he
      refine ZFSet.mem_pairSep.mpr ⟨e, he, t, ?_, rfl, _, hd,
        pair_apply_mem (isFunction_of_isFunc hvf) ((dom_eq_of_isFunc hvf).symm ▸ he), ht⟩
      exact csIterP_mono S (trans hxM (hxl _ hd)) hxM
        ((isOrdinal_aleph2In.mem hx).isTransitive _ (hxl _ hd)) (hT.stage _ _ ht).2
  obtain ⟨a, ha, han, hav⟩ := exists_set_name (P S hxi) hWM hZ fun z hz ↦ by
    obtain ⟨e, he, t, ht, rfl, -⟩ := ZFSet.mem_pairSep.mp hz
    exact ZFSet.pair_mem_prod.mpr ⟨he, ht⟩
  refine ⟨a, ha, han, fun B hB e ↦ (hav B hB e).trans ⟨?_, ?_⟩⟩
  · exact fun ⟨t, ht, h⟩ ↦ ⟨(hZm.mp h).1, t, ht, (hZm.mp h).2⟩
  · exact fun ⟨he, t, ht, h⟩ ↦ ⟨t, ht, hZm.mpr ⟨he, h⟩⟩

/-- **The unpredictability principle holds in the last model.** -/
theorem unpredictabilityPrinciple (hAll : AllPic S) (hCH : CHIn M.carrier) (hI : Invariant S ∅)
    (hT : SwapSystem S T) (hG : IsGeneric (P S (ZFSet.mem_insert _ _)) G) :
    letI := (M.extend _ hG).model
    UnpredictabilityPrincipleIn (M.extend _ hG).carrier := by
  have := M.model
  let V := (M.extend _ hG).carrier
  have hV : TransitiveModel V := (M.extend _ hG).model
  have hcc := hAll.aleph2CC hCH
  have hκ := ZFSet.mem_insert (aleph2In M.carrier) (aleph2In M.carrier)
  have hκo := isOrdinal_aleph2In (M := M.carrier)
  have h1 : aleph1In V = aleph1In M.carrier := iter_aleph1 hAll.proper hκ hG
  set W := aleph1In M.carrier with hWdef
  have hWM : W ∈ M.carrier := aleph1In_mem
  have hWo : W.IsOrdinal := isOrdinal_aleph1In
  have hwM : ZFSet.omega.{u} ∈ M.carrier := omega_mem
  have hMV : M.carrier ⊆ V := subset_genericExtension _ hG.one_mem
  have hsm {a b : ZFSet.{u}} (ha : a ∈ M.carrier) (hb : b ∈ M.carrier)
      (h : HasInjectionIn M.carrier a W) (h' : HasInjectionIn M.carrier b W) :
      HasInjectionIn M.carrier (ZFSet.prod a b) W :=
    hasInjectionIn_prod_of_bounds hWM isCardinalIn_aleph1In omega_subset_aleph1In ha hb h h'
  have hW1 : HasInjectionIn M.carrier W W := hasInjectionIn_refl hWM
  have hw1 : HasInjectionIn M.carrier ZFSet.omega W :=
    hasInjectionIn_of_subset hwM omega_subset_aleph1In
  have hWw := prod_mem hWM hwM
  have hWW := prod_mem hWM hWM
  have hun {a b : ZFSet.{u}} (ha : a ∈ aleph2In M.carrier) (hb : b ∈ aleph2In M.carrier) :
      ∃ c ∈ aleph2In M.carrier, a ⊆ c ∧ b ⊆ c := by
    rcases ZFSet.IsOrdinal.subset_total (hκo.mem ha) (hκo.mem hb) with h | h
    · exact ⟨b, hb, h, fun _ h ↦ h⟩
    · exact ⟨a, ha, fun _ h ↦ h, h⟩
  change UnpredictabilityPrincipleIn V
  intro E hE hEs hst Q hQ
  rw [h1] at hEs hst ⊢
  -- A stage whose model contains `E` and the relevant part of `Q`.
  let Q' := Q ∩ ZFSet.prod (ZFSet.prod W ZFSet.omega) (ZFSet.prod W W)
  have hQ' : Q' ∈ V := inter_mem hQ (hMV (prod_mem hWw hWW))
  have hQQ : ∀ e ∈ W, ∀ m ∈ ZFSet.omega, ∀ a ∈ W, ∀ i ∈ W,
      Rel₄ Q e m a i ↔ Rel₄ Q' e m a i := fun e he m hm a ha i hi ↦
    ⟨fun h ↦ ZFSet.mem_inter.mpr ⟨h, ZFSet.pair_mem_prod.mpr ⟨ZFSet.pair_mem_prod.mpr ⟨he, hm⟩,
      ZFSet.pair_mem_prod.mpr ⟨ha, hi⟩⟩⟩, fun h ↦ (ZFSet.mem_inter.mp h).1⟩
  obtain ⟨g₁, hg₁, hg₁'⟩ := exists_stage_of_subset hcc hG hWM hW1 hE hEs
  obtain ⟨g₂, hg₂, hg₂'⟩ := exists_stage_of_subset hcc hG (prod_mem hWw hWW)
    (hsm hWw hWW (hsm hWM hwM hW1 hw1) (hsm hWM hWM hW1 hW1)) hQ'
    fun _ h ↦ (ZFSet.mem_inter.mp h).2
  obtain ⟨g, hg, hgg₁, hgg₂⟩ := hun hg₁ hg₂
  have hgi := ZFSet.mem_insert_of_mem (aleph2In M.carrier) hg
  obtain ⟨Ed, hEd, hEdn, hEv⟩ := hg₁' g hg hgg₁
  obtain ⟨Qd, hQd, hQdn, hQv⟩ := hg₂' g hg hgg₂
  -- The set of the `e` such that the chosen condition at the stage `v e` is in the filter.
  obtain ⟨x, hx, hxl, v, hv, hvf, hvg, hvl, hvN⟩ := exists_stage_sequence hg
  have hxi := ZFSet.mem_insert_of_mem (aleph2In M.carrier) hx
  have hxκ := hκo.isTransitive x hx
  have hvx {e : ZFSet.{u}} (he : e ∈ W) : apply v e ∈ x := apply_mem_codomain hvf he
  obtain ⟨Ad, hAd, hAdn, hAv⟩ := exists_chosen_name hT hx hxl hv hvf
  have hxM := csIter_mem_M S hxi
  have hGx := upTo_generic hxi hxκ hG
  refine ⟨val (upTo S hxi G) Ad, carrier_upTo hxκ hG ⟨Ad, hAd, hAdn, rfl⟩, fun e he ↦ ?_,
    fun r hr hrf h hh hhf ↦ ?_⟩
  · exact ((hAv _ hGx e).mp he).1
  refine failsBelow_congr hQQ hrf ?_
  by_contra hno
  -- A stage whose model contains the functions.
  obtain ⟨b₁, hb₁, hb₁'⟩ := exists_stage_of_subset hcc hG hWW (hsm hWM hWM hW1 hW1) hr hrf.1
  obtain ⟨b₂, hb₂, hb₂'⟩ := exists_stage_of_subset hcc hG hWW (hsm hWM hWM hW1 hW1) hh hhf.1
  obtain ⟨b₃, hb₃, h31, h32⟩ := hun hb₁ hb₂
  obtain ⟨α, hα, hxα, h3α⟩ := hun hx hb₃
  have hαi := ZFSet.mem_insert_of_mem (aleph2In M.carrier) hα
  have hακ := hκo.isTransitive α hα
  obtain ⟨rd, hrd, hrdn, hrv⟩ := hb₁' α hα (h31.trans h3α)
  obtain ⟨hd, hhd, hhdn, hhv⟩ := hb₂' α hα (h32.trans h3α)
  change val (upTo S hαi G) rd = r at hrv
  change val (upTo S hαi G) hd = h at hhv
  change val (upTo S hgi G) Ed = E at hEv
  change val (upTo S hgi G) Qd = Q' at hQv
  have hGα := upTo_generic hαi hακ hG
  -- Names at earlier stages are names at the stage `α`.
  have hgx {e : ZFSet.{u}} (he : e ∈ W) : g ⊆ apply v e := hvg e he
  have h0W : (∅ : ZFSet.{u}) ∈ W := omega_subset_aleph1In ZFSet.omega_zero
  have hgxs : g ⊆ x := (hgx h0W).trans ((hκo.mem hx).isTransitive _ (hvx h0W))
  have hgα := hgxs.trans hxα
  have hup {c : ZFSet.{u}} (hc : c ∈ insert (aleph2In M.carrier) (aleph2In M.carrier))
      (hcα : c ⊆ α) {τ : ZFSet.{u}} (hτ : IsName (P S hc).P τ) : IsName (P S hαi).P τ :=
    MeasuredModel.isName_of_subset (fun p hp ↦ mem_mono hαi hcα hp) hτ
  have hres {c : ZFSet.{u}} (hc : c ∈ insert (aleph2In M.carrier) (aleph2In M.carrier))
      {τ : ZFSet.{u}} (hτ : IsName (P S hc).P τ) (A : Set ZFSet.{u}) :
      val (upTo S hc A) τ = val A τ := val_upTo A hτ
  have hEα := hup hgi hgα hEdn
  have hQα := hup hgi hgα hQdn
  have hAα := hup hxi hxα hAdn
  have hpre : Predicts W ZFSet.omega (val (upTo S hαi G) Ed) (val (upTo S hαi G) Qd)
      (val (upTo S hαi G) Ad) (val (upTo S hαi G) rd) (val (upTo S hαi G) hd) := by
    have he {c : ZFSet.{u}} (hc : c ∈ insert (aleph2In M.carrier) (aleph2In M.carrier))
        (hcα : c ⊆ α) {τ : ZFSet.{u}} (hτ : IsName (P S hc).P τ) :
        val (upTo S hαi G) τ = val (upTo S hc G) τ := by
      rw [hres hc hτ, hres hαi (hup hc hcα hτ)]
    rw [he hgi hgα hEdn, he hgi hgα hQdn, he hxi hxα hAdn, hrv, hhv, hEv, hQv]
    exact ⟨hrf, hhf, hno⟩
  obtain ⟨p, hpG, hpf⟩ := exists_forcing_condition (P := P S hαi)
    (predicts_def.{u} 0 1 2 3 4 5 6) (names := [rd, hd, Ed, Qd, Ad]) (consts := [W, ZFSet.omega])
    (fun σ hσ ↦ by
      simp only [List.mem_cons, List.not_mem_nil, or_false] at hσ
      rcases hσ with rfl | rfl | rfl | rfl | rfl
      exacts [⟨hrd, hrdn⟩, ⟨hhd, hhdn⟩, ⟨hEd, hEα⟩, ⟨hQd, hQα⟩, ⟨hAd, hAα⟩])
    (fun c hc ↦ by
      simp only [List.mem_cons, List.not_mem_nil, or_false] at hc
      rcases hc with rfl | rfl
      exacts [hWM, hwM]) hGα hpre
  have hpP := hGα.subset hpG
  have hPα := (P S hαi).P_mem
  -- A good submodel whose height belongs to `E`.
  obtain ⟨h₀, hh₀, hh₀f, hgood⟩ := exists_good_heights hcc hG h1
    (xs := [x, v, α, p, rd, hd, W]) (by
      simp only [List.mem_cons, List.not_mem_nil, or_false]
      rintro _ (rfl | rfl | rfl | rfl | rfl | rfl | rfl)
      exacts [hxM, hv, csIter_mem_M S hαi, trans hPα hpP, hrd, hhd, hWM])
  obtain ⟨e, he, heE, hec⟩ := hst h₀ hh₀ hh₀f
  obtain ⟨θ, N, H, hxsN, hPN, hLN, hpow, heN, q₀, hq₀, hq₀g⟩ := hgood e he hec
  have hxN := hxsN x (by simp)
  have hvNm := hxsN v (by simp)
  have hαN := hxsN α (by simp)
  have hpN := hxsN p (by simp)
  have hrN := hxsN rd (by simp)
  have hhN := hxsN hd (by simp)
  have hWN := hxsN W (by simp)
  have h0N := elemSubmodel_empty_mem H.mem H.regular H.omega H.elem.2.2 ⟨_, hPN⟩
  have h0e : ∅ ∈ e := (heN ∅ h0W).mp h0N
  have hesub := hWo.isTransitive e he
  have hel : ∀ b ∈ e, insert b b ∈ e := fun b hb ↦ by
    have hbW := hesub hb
    have hbN := (heN b hbW).mpr hb
    exact (heN _ (isLimitOrdinal_aleph1In.2.2 b hbW)).mp
      (elemSubmodel_insert_mem H.mem H.regular H.omega H.elem.2.2 hbN hbN)
  obtain ⟨q, hqG, hqq, hqp⟩ := hG.directed hq₀ hpG.2
  have hqg : IsNGenericIn M.carrier (P S hκ) N q := ⟨hG.subset hqG, fun D hD hs hd w hw ↦
    hq₀g.2 D hD hs hd w (hw.trans hqq)⟩
  -- The stage at which the two filters differ.
  let d := apply v e
  have hdx : d ∈ x := hvx he
  have hdκ := hxκ hdx
  have hdi := ZFSet.mem_insert_of_mem (aleph2In M.carrier) hdκ
  have hds := ZFSet.mem_insert_of_mem (aleph2In M.carrier) (hxκ (hxl d hdx))
  obtain ⟨hd0, hdl⟩ := hvl e he h0e hel
  obtain ⟨t, htT, ht⟩ := hT.swap d hdκ hds hd0 hdl
  have hdN : ∀ y ∈ N, y ∈ x → y ∈ d := hvN θ N e H he heN hvNm
  have hdκ' := hκo.isTransitive d hdκ
  obtain ⟨A, A', hA, hA', hAc, hAd1, hAd2, hpA, htA, htA', htr, s, hsA, hsg⟩ :=
    exists_separated hAll hI H hpow hPN hLN hdκ hds hx hdx hxl hxN hdN hα hxα hαN ht hqg hpN hpP
      hqp (upTo_generic hdi hdκ' hG) (restrict_mem_generic hdi hdκ' hG hqG)
  obtain ⟨hPαN, hLαN, hpowα⟩ :=
    csIter_reflect_stage S H.mem H.regular hκ hpow H.elem hPN hLN hαi hακ hαN
  obtain ⟨s', hs'A, hs'g⟩ := exists_condition_of_meets H.elem.1 hA' fun D hD hs hd ↦ by
    obtain ⟨a, haD, haN, haA⟩ := meets_of_condition H hA hsA hsg hD hs hd
    exact ⟨a, haD, haN, (htr a haN (hs haD)).mp haA⟩
  have hgd := hgx he
  -- The two filters give the same values to the names for `E` and `Q`.
  have hvalg {B : Set ZFSet.{u}} (hB : upTo S hdi B = upTo S hdi G) {τ : ZFSet.{u}}
      (hτ : IsName (P S hgi).P τ) : val B τ = val (upTo S hgi G) τ := by
    rw [← val_upTo B hτ, ← upTo_upTo (hb := hdi) hgd, hB, upTo_upTo hgd]
  have hpred {B : Set ZFSet.{u}} (hB : IsGeneric (P S hαi) B)
      (hBd : upTo S hdi B = upTo S hdi G) (hpB : p ∈ B) :
      Predicts W ZFSet.omega E Q' (val B Ad) (val B rd) (val B hd) := by
    have h := hpf B hB hpB
    change Predicts W ZFSet.omega (val B Ed) (val B Qd) (val B Ad) (val B rd) (val B hd) at h
    rwa [hvalg hBd hEdn, hvalg hBd hQdn, hEv, hQv] at h
  have hoN : (P S hαi).one ∈ N := h0N
  have hclos {B : Set ZFSet.{u}} {s : ZFSet.{u}} (hB : IsGeneric (P S hαi) B) (hs : s ∈ B)
      (hsg : IsNGenericIn M.carrier (P S hαi) N s) {f : ZFSet.{u}} (hf : f ∈ N)
      (hfn : IsName (P S hαi).P f) (hff : ZFSet.IsFunc W W (val B f)) {b c : ZFSet.{u}}
      (hb : b ∈ e) (hbc : ZFSet.pair b c ∈ val B f) : c ∈ e :=
    closed_of_condition H hpowα hPαN hLαN hoN hB hs hsg hWN heN hf hfn hff hb (hesub hb) hbc
  have hAA {B : Set ZFSet.{u}} (hB : IsGeneric (P S hαi) B) : e ∈ val B Ad ↔ t ∈ B := by
    rw [← val_upTo B hAdn, hAv _ (upTo_generic hxi hxα hB)]
    have htx : t ∈ (P S hxi).P :=
      mem_mono hxi ((hκo.mem hx).isTransitive _ (hxl d hdx)) ht.1
    constructor
    · rintro ⟨-, t', ht', h⟩
      exact hT.unique _ _ _ htT h ▸ ht'.2
    · exact fun h ↦ ⟨he, t, ⟨htx, h⟩, htT⟩
  have hp1 := hpred hA hAd1 hpA
  have hp2 := hpred hA' hAd2 ((htr p hpN hpP).mp hpA)
  refine false_of_predicts he heE hp1 hp2
    ⟨hec.1, fun b hb c _ hbc ↦ hclos hA hsA hsg hhN hhdn hp1.2.1 hb hbc⟩
    ⟨hec.1, fun b hb c _ hbc ↦ hclos hA' hs'A hs'g hhN hhdn hp2.2.1 hb hbc⟩
    ((hAA hA).mpr htA) (fun h ↦ htA' ((hAA hA').mp h)) fun a ha i hi ↦ ?_
  have haN := (heN a (hesub ha)).mpr ha
  have h1A : aleph1In (M.extend _ hA).carrier ∈ θ := by
    rw [iter_aleph1 hAll.proper hαi hA]
    exact H.large
  have hkey (hie : i ∈ e) : ZFSet.pair a i ∈ val A rd ↔ ZFSet.pair a i ∈ val A' rd :=
    mem_val_iff H hpowα hPαN hLαN hoN hA hA' hAc.symm htr hsA hsg h1A hrN hrdn
      (elemSubmodel_pair_mem H.mem H.regular H.omega H.elem.2.2 haN
        ((heN i hi).mpr hie))
  exact ⟨fun h ↦ (hkey (hclos hA hsA hsg hrN hrdn hp1.1 ha h)).mp h,
    fun h ↦ (hkey (hclos hA' hs'A hs'g hrN hrdn hp2.1 ha h)).mpr h⟩

end TopologyByExample.Forcing.Unpredictable
