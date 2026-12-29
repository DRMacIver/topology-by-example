/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.SplittingLimit.Read
public import TopologyByExample.Forcing.SplittingLimit.Cut
public import TopologyByExample.Forcing.NoNewReals.TraceInduction
import TopologyByExample.Forcing.LadderRows.HeightModel

/-!
# From master conditions to good models in each extension

Fix an ambient set large enough for all the names and parameters. The master condition
argument gives arbitrarily large submodels whose traces pass every test. Cutting them
down to this ambient set leaves the height and the trace unchanged. The generic filter
then meets a definable dense set of such witnesses.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

public section

universe u

namespace TopologyByExample.Forcing.SplittingLimit

open TransitiveModel PPointLimit NoNewReals TreePoset

variable {M : CTM.{u}} {P : ForcingPoset M.carrier} {G : Set ZFSet.{u}}
  {H J X R A K θ g κ a o : ZFSet.{u}}

/-- Arbitrary parameters can be put into a submodel with a good trace below any condition. -/
def Many (P : ForcingPoset M.carrier) (H J : ZFSet.{u}) : Prop :=
  ∀ p ∈ P.P, ∀ l : List ZFSet.{u}, (∀ x ∈ l, x ∈ M.carrier) →
    ∃ θ K, Model M.carrier θ K ∧ (∀ x ∈ l, x ∈ K) ∧
      ∃ g ∈ M.carrier, g ⊆ K ∧ Good M.carrier H J K g ∧ MeetsDense P K g ∧
        ∃ q ∈ P.P, P.Le q p ∧ ∀ t ∈ g, P.Le q t

theorem meets_stage {S : CSIterSpec M κ} (ha : a ∈ insert κ κ) (hf : Filt S K a g) :
    MeetsDense (csIterPoset M S ha) K g := by
  intro D hD hs hd
  refine hf.meets D hD (fun _ h ↦ (mem_stage ha).mp (hs h)) fun t ht hta ↦ ?_
  obtain ⟨d, hd', hdt⟩ := hd t ((mem_stage ha).mpr ⟨ht, hta⟩)
  exact ⟨d, hd', (le_stage ha ((mem_stage ha).mp (hs hd')).2 hta).mp hdt⟩

theorem many_of_masters {S : CSIterSpec M κ} {B : ZFSet.{u} → ZFSet.{u} → Prop}
    (ha : a ∈ insert κ κ) (hm : TraceMasters S o (goodTraces M.carrier H J) B a) :
    Many (csIterPoset M S ha) H J := by
  intro p hp l hl
  obtain ⟨hpf, hpa⟩ := (mem_stage ha).mp hp
  obtain ⟨θ, K, hK, -, hkl, g, hg, hgt, hf, hpg, q, hq, hqa, hqg⟩ := hm p hpf hpa l hl
  exact ⟨θ, K, hK.model, hkl, g, hg, fun _ ht ↦ (hf.sub _ ht).1,
    ((mem_goodTraces hK.model.elem.1).mp hgt).2, meets_stage ha hf,
    q, (mem_stage ha).mpr ⟨hq, hqa⟩, (le_stage ha hqa hpa).mpr (hqg p hpg),
    fun t ht ↦ (le_stage ha hqa (hf.sub t ht).2.2).mpr (hqg t ht)⟩

private def Below (P : ForcingPoset M.carrier) (H J X A R q : ZFSet.{u}) : Prop :=
  ∃ K ∈ M.carrier, K = skolemHull A R K ∧ X ⊆ K ∧ IsCountableIn M.carrier K ∧
    ∃ g ∈ M.carrier, g ⊆ K ∧ Good M.carrier H J K g ∧ MeetsDense P K g ∧
      ∀ t ∈ g, P.Le q t

private theorem definable_below (hH : H ∈ M.carrier) (hJ : J ∈ M.carrier)
    (hx : X ∈ M.carrier) (ha : A ∈ M.carrier) (hr : R ∈ M.carrier) :
    Definable1 M.carrier (Below P H J X A R) := by
  have hp := P.P_mem
  have hl := P.le_mem
  unfold Below MeetsDense ForcingPoset.IsDense ForcingPoset.Le
  zfdef [definable2_skolemHull ha hr, definable1_isCountableIn (M := M.carrier),
    definable2_good hH hJ]

private theorem Many.below (h : Many P H J) (hG : IsGeneric P G)
    (hH : H ∈ M.carrier) (hJ : J ∈ M.carrier)
    (l : List ZFSet.{u}) (hl : ∀ x ∈ l, x ∈ M.carrier) :
    ∃ θ K, Base P P.P θ K ∧ readers M.carrier P.P ∈ K ∧ (∀ x ∈ l, x ∈ K) ∧ GenFor P K G ∧
      ∃ g ∈ M.carrier, Good M.carrier H J K g ∧ MeetsDense P K g ∧ ∀ p ∈ g, p ∈ G := by
  let l' := P.P :: P.le :: P.one :: binPairs M.carrier :: readers M.carrier P.P ::
    powersetIn M.carrier P.P :: l
  have hl' : ∀ x ∈ l', x ∈ M.carrier := by
    simp only [l', List.forall_mem_cons]
    exact ⟨P.P_mem, P.le_mem, P.one_mem, binPairs_mem, readers_mem P.P_mem,
      powersetIn_mem P.P_mem, hl⟩
  obtain ⟨X, hx, -, he⟩ := exists_isFiniteIn_of_finite (M := M.carrier) (K := {x | x ∈ l'})
    (List.finite_toSet l') hl'
  obtain ⟨θ, hθ, hθr, hθo, hxh⟩ := exists_regular_uncountable_cardinal_with hx
  let A := heredCardLtIn M.carrier θ
  have ha : A ∈ M.carrier := heredCardLtIn_mem hθ
  have hxa : X ⊆ A := heredCardLtIn_isTransitive hθ hθr.1 _ hxh
  have hpa : P.P ∈ A := hxa ((he P.P).mpr (List.mem_cons_self ..))
  have ho : aleph1In M.carrier ⊆ A := fun _ hi ↦
    ordinal_mem_heredCardLtIn hθ hθr.1 (hθr.1.1.isTransitive.mem_trans hi hθo)
  obtain ⟨R, hr, hw⟩ := exists_strictWellOrder_mem ha
  obtain ⟨F, hF, hf⟩ := hull_parameter ha hr hw
  have hd (p) (hp : p ∈ P.P) (_ : P.Le p P.one) :
      ∃ q ∈ P.P, P.Le q p ∧ Below P H J X A R q := by
    obtain ⟨θ', K, hK, hk, g, hg, hgK, hgood, hm, q, hq, hqp, hqg⟩ :=
      h p hp (F :: powersetIn M.carrier A :: l') (by
        simp only [List.forall_mem_cons]
        exact ⟨hF, powersetIn_mem ha, hl'⟩)
    simp only [List.forall_mem_cons] at hk
    have hka := inter_mem hK.elem.1 ha
    refine ⟨q, hq, hqp, _, hka, hf _ _ hK hk.1 hk.2.1, fun x h ↦
      ZFSet.mem_inter.mpr ⟨hk.2.2 x ((he x).mp h), hxa h⟩,
      isCountableIn_of_subset hka hK.elem.1 (fun _ h ↦ (ZFSet.mem_inter.mp h).1) hK.elem.2.1,
      g, hg, ?_, hgood.cut ho, fun D hD ↦ hm D (ZFSet.mem_inter.mp hD).1, hqg⟩
    exact fun t ht ↦ ZFSet.mem_inter.mpr ⟨hgK ht,
      heredCardLtIn_isTransitive hθ hθr.1 _ hpa (hqg t ht).mem_right⟩
  obtain ⟨q, hq, ⟨K, hK, hk, hxk, hc, g, hg, hgk, hgood, hm, hqg⟩, -⟩ :=
    hG.meets_definable_denseBelow hG.one_mem (definable_below hH hJ hx ha hr) hd
  have hka : K ⊆ A := fun x h ↦ skolemHull_subset_ambient (show x ∈ skolemHull A R K by rwa [← hk])
  have hmodel := model_hull hθ hθr hθo hr hw hK hka hc
  rw [← hk] at hmodel
  have hpar (x) (hxl : x ∈ l') := hxk ((he x).mpr hxl)
  simp only [l', List.forall_mem_cons] at hpar
  obtain ⟨hP, hle, hone, hb, hrK, hpw, hlK⟩ := hpar
  refine ⟨θ, K, ⟨hmodel, hP, hle, hone, hka hpw, hP, hb⟩, hrK, hlK,
    ⟨q, hq, hG.subset hq, ?_⟩, g, hg, hgood, hm,
    fun p hp ↦ hG.upward hq (hqg p hp).mem_right (hqg p hp)⟩
  intro D hD hs hd t ht
  obtain ⟨p, hp, hpg⟩ := hm D hD hs hd
  exact ⟨p, ZFSet.mem_inter.mpr ⟨hp, hgk hpg⟩, t, ht.mem_left, .refl ht.mem_left,
    ht.trans (hqg p hpg)⟩

private theorem name_list (hG : IsGeneric P G) (l : List ZFSet.{u})
    (hl : ∀ x ∈ l, x ∈ (M.extend P hG).carrier) :
    ∃ L : List ZFSet.{u}, (∀ x ∈ L, x ∈ M.carrier) ∧
      ∀ K, (∀ x ∈ L, x ∈ K) → ∀ x ∈ l, x ∈ genericSubmodel P K G := by
  induction l with
  | nil => exact ⟨[], by simp⟩
  | cons x l ih =>
    rw [List.forall_mem_cons] at hl
    obtain ⟨σ, hσ, hn, he⟩ := hl.1
    obtain ⟨L, hL, hk⟩ := ih hl.2
    refine ⟨σ :: L, List.forall_mem_cons.mpr ⟨hσ, hL⟩, fun K hK ↦ ?_⟩
    rw [List.forall_mem_cons] at hK ⊢
    exact ⟨(mem_genericSubmodel_iff P hG.one_mem).mpr ⟨σ, hK.1, hn, he⟩, hk K hK.2⟩

/-- Every generic extension with these master conditions has enough good submodels. -/
theorem Many.rich (h : Many P H J) (hG : IsGeneric P G)
    (e : Extension M.carrier (M.extend P hG).carrier)
    (hH : H ∈ M.carrier) (hJ : J ∈ M.carrier) :
    Rich (M.extend P hG).carrier H J := by
  intro l hl
  obtain ⟨L, hL, hk⟩ := name_list hG l hl
  obtain ⟨θ, K, hK, hw, hlK, hF, g, hg, hgood, hm, hs⟩ := h.below hG hH hJ L hL
  refine ⟨θ, genericSubmodel P K G, ?_, hk K hlK,
    hgood.extend hG hK hF e P.P_mem (fun _ h ↦ h) hw hJ hg hs hm⟩
  obtain ⟨q, hq, h⟩ := hF
  exact model_extend hG e.one hK.model hK.P_mem hK.le_mem hK.pow h hq

end TopologyByExample.Forcing.SplittingLimit
