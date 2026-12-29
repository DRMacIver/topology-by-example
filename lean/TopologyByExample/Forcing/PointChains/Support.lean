/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.FreePoints.Generic
import TopologyByExample.Forcing.NoNewReals.Chain
import TopologyByExample.Forcing.Model.ChoiceRecursion

/-!
# Approximating a point outside the ideal

Take just one point family and suppose it has no uncountable free subset.
Outside any member of the ideal there is a countable set of points such
that the boxes missing them form a member of the ideal. Otherwise one
can choose a sequence of length `ω₁`, at each step avoiding the closure
of all earlier points and also reserving a box disjoint from all later
points. This gives an uncountable free set.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing.PointProduct

open TransitiveModel
open FarRelationRows (fst snd fst_pair snd_pair fst_mem snd_mem definable_fst definable_snd)

variable {V : Set ZFSet.{u}} [TransitiveModel V]
variable {X τ φ J ξ t s b W C A : ZFSet.{u}}

/-- A single family, still presented using the tables of the product forcing. -/
structure Single (V : Set ZFSet.{u}) [TransitiveModel V] (X τ φ J ξ : ZFSet.{u}) : Prop
    extends Setting V X τ φ J where
  index : X = {ξ}
  no_free : ∀ D ∈ V, D ⊆ sec V natPairs τ ξ → IsFreeIn D → IsCountableIn V D

namespace Single

/-- Membership in a box evaluated on the one coordinate. -/
def Inside (V : Set ZFSet.{u}) [TransitiveModel V] (ξ t b : ZFSet.{u}) : Prop :=
  ∀ A ∈ realsIn V, ZFSet.pair ξ A ∈ b → NearIn t (· ∈ A)

theorem definable_inside (hξ : ξ ∈ V) : Definable2 V (Inside V ξ) := by
  have hr := realsIn_mem (V := V)
  unfold Inside NearIn
  zfdef

variable (S : Single V X τ φ J ξ)

include S

theorem mem : ξ ∈ X := S.index.symm ▸ ZFSet.mem_singleton.mpr rfl

theorem eq {η} (hη : η ∈ X) : η = ξ := ZFSet.mem_singleton.mp (S.index ▸ hη)

theorem points_mem : sec V natPairs τ ξ ∈ V := by
  have hξ := trans S.fams.index_mem S.mem
  have hp := S.fams.points_mem
  exact sep_mem_of_definable (by zfdef) rlsq_mem

theorem boxes_iff {x} (h : Picks x ξ t) : InBox V X x b ↔ Inside V ξ t b := by
  refine ⟨fun hi A hA hp ↦ h.near_iff.mp (hi _ S.mem _ hA hp), fun hi η hη A hA hp ↦ ?_⟩
  obtain rfl := S.eq hη
  exact h.near_iff.mpr (hi A hA hp)

theorem family : IsPointFamilyIn V (sec V natPairs τ ξ) (sec V ZFSet.omega φ ξ) :=
  S.fams.family ξ S.mem

/-- A sufficiently far row refines a given box. -/
theorem refines (ht : t ∈ sec V natPairs τ ξ) (hb : b ∈ bxs V X)
    (hi : Inside V ξ t b) : ∃ m ∈ ZFSet.omega, ∀ s,
      NearIn s (fun j ↦ ZFSet.pair m j ∈ t) → Inside V ξ s b := by
  have hf := ((mem_bxs S.fams.index_mem).mp hb).2
  have h : {A | A ∈ realsIn V ∧ ZFSet.pair ξ A ∈ b}.Finite :=
    (hf.image snd).subset fun A h ↦ ⟨_, h.2, snd_pair⟩
  suffices ∀ U : Set ZFSet.{u}, U.Finite → (∀ A ∈ U, NearIn t (· ∈ A)) →
      ∃ m ∈ ZFSet.omega, ∀ s, NearIn s (fun j ↦ ZFSet.pair m j ∈ t) →
        ∀ A ∈ U, NearIn s (· ∈ A) by
    obtain ⟨m, hm, hr⟩ := this _ h fun A h ↦ hi A h.1 h.2
    exact ⟨m, hm, fun s hs A hA hp ↦ hr s hs A ⟨hA, hp⟩⟩
  intro U hU
  induction U, hU using Set.Finite.induction_on with
  | empty => exact fun _ ↦ ⟨∅, ZFSet.omega_zero, fun _ _ _ h ↦ h.elim⟩
  | @insert A U _ _ ih =>
    intro hU
    obtain ⟨n, hn, hr⟩ := ih fun A h ↦ hU A (.inr h)
    obtain ⟨k, hk, hA⟩ := hU A (.inl rfl)
    obtain ⟨m, hm, hn', hk'⟩ := Fams.max_omega hn hk
    refine ⟨m, hm, fun s hs B hB ↦ ?_⟩
    rcases hB with rfl | hB
    · obtain ⟨l, hl, hh⟩ := near_row_mono S.family ht hm hk' hs
      exact ⟨l, hl, fun j hj h ↦ hA j hj (hh j hj h)⟩
    · exact hr s (near_row_mono S.family ht hm hn' hs) B hB

/-- Each point belongs to some member of the ideal. -/
theorem covered (ht : t ∈ sec V natPairs τ ξ) : ∃ O ∈ J, ∃ b ∈ O, Inside V ξ t b := by
  obtain ⟨n, hn, A, hA, hs⟩ := S.family.separated t ht
  obtain ⟨hAr, hAφ⟩ := ZFSet.mem_sep.mp hA
  have ha := (hs t ht).resolve_right fun h ↦ not_near_of_disjoint S.family ht
    ⟨n, hn, fun _ _ h ↦ h⟩ h
  refine ⟨_, S.ideal.cover ξ S.mem A hAr hAφ, _, ZFSet.mem_singleton.mpr rfl, fun B _ hp ↦ ?_⟩
  obtain ⟨-, rfl⟩ := ZFSet.pair_inj.mp (ZFSet.mem_singleton.mp hp)
  exact ha

/-- The boxes disjoint from a given set of points have countable support. -/
theorem missing_mem (hC : C ∈ V) :
    ZFSet.sep (fun b ↦ ∀ t ∈ C, ¬ Inside V ξ t b) (bxs V X) ∈ fms V X := by
  have hX := S.fams.index_mem
  have hi := definable_inside (trans hX S.mem)
  refine (mem_fms hX).mpr ⟨sep_mem_of_definable (by zfdef [hi]) (bxs_mem hX), ZFSet.sep_subset,
    X, hX, fun _ h ↦ h, isCountableIn_of_finite hX ?_, fun _ _ _ h _ _ _ ↦ h⟩
  exact (Set.finite_singleton ξ).subset fun _ h ↦ S.eq h

/-- Any set of points escaping every test has a countable subset sampling all
boxes except those in a test. -/
theorem exists_sample_of_large (hA : A ∈ V)
    (hL : ∀ O ∈ J, ∃ x ∈ pts V X τ, ¬ InSome V X x O ∧
      ∃ t ∈ sec V natPairs τ ξ, t ∈ A ∧ Picks x ξ t) :
    ∃ C ∈ V, C ⊆ sec V natPairs τ ξ ∧ IsCountableIn V C ∧ C ⊆ A ∧
    ZFSet.sep (fun b ↦ ∀ t ∈ C, ¬ Inside V ξ t b) (bxs V X) ∈ J := by
  by_contra! hno
  let T := sec V natPairs τ ξ
  let Z := ZFSet.prod T J
  have hX := S.fams.index_mem
  have hJ := S.ideal.mem
  have hT : T ∈ V := S.points_mem
  have hZ : Z ∈ V := prod_mem hT hJ
  have hb := bxs_mem hX
  have hi := definable_inside (trans hX S.mem)
  have h1 := aleph1In_mem (M := V)
  have hO := isOrdinal_aleph1In (M := V)
  have hz {z} (h : z ∈ Z) : fst z ∈ T ∧ snd z ∈ J := by
    obtain ⟨t, ht, O, hO, rfl⟩ := ZFSet.mem_prod.mp h
    rw [fst_pair, snd_pair]
    exact ⟨ht, hO⟩
  let St (α r y : ZFSet.{u}) : Prop :=
    fst y ∈ A ∧ (∃ b ∈ snd y, Inside V ξ (fst y) b) ∧
    (∃ b ∈ bxs V X, Inside V ξ (fst y) b ∧ ∀ v ∈ α, ∀ z ∈ Z,
      ZFSet.pair v z ∈ r → ¬ Inside V ξ (fst z) b) ∧
    ∀ v ∈ α, ∀ z ∈ Z, ZFSet.pair v z ∈ r → ∀ b ∈ snd z, ¬ Inside V ξ (fst y) b
  have hSt : Definable3 V St := by
    unfold St
    zfdef [hi, definable_fst, definable_snd] <;>
      first | exact fun _ ↦ fst_mem | exact fun _ ↦ snd_mem
  obtain ⟨t₀, ht₀⟩ := S.family.nonempty
  have h0 : ZFSet.pair t₀ ∅ ∈ Z := ZFSet.pair_mem_prod.mpr ⟨ht₀, S.ideal.empty_mem' S.fams⟩
  obtain ⟨f, hf, hstep⟩ := exists_ord_seq_of_step h1 hO hZ h0 hSt fun α hα r hr hrf hprev ↦ by
    have hrF := isFunction_of_isFunc hrf
    have hαV := trans h1 hα
    have hαc := isCountableIn_of_mem_aleph1In hα
    have hrZ {v} (hv : v ∈ α) := apply_mem_codomain hrf hv
    obtain ⟨C, hC, hCc, hCm⟩ := NoNewReals.exists_countable_image
      (P := fun v t ↦ t = fst (apply r v))
      (by zfdef [definable_fst]) hαV hαc fun v hv ↦
        ⟨_, ⟨fst_mem (trans hZ (hrZ hv)), rfl⟩, fun _ h ↦ h.2⟩
    obtain ⟨E, hE, hEc, hEm⟩ := NoNewReals.exists_countable_image
      (P := fun v U ↦ U = snd (apply r v))
      (by zfdef [definable_snd]) hαV hαc fun v hv ↦
        ⟨_, ⟨snd_mem (trans hZ (hrZ hv)), rfl⟩, fun _ h ↦ h.2⟩
    have hU := S.ideal.sUnion S.fams hE hEc fun U hU ↦ by
      obtain ⟨-, v, hv, rfl⟩ := (hEm U).mp hU
      exact (hz (hrZ hv)).2
    have hCj := hno C hC (fun t ht ↦ by
      obtain ⟨-, v, hv, rfl⟩ := (hCm t).mp ht
      exact (hz (hrZ hv)).1) hCc fun t ht ↦ by
        obtain ⟨-, v, hv, rfl⟩ := (hCm t).mp ht
        exact (hprev v hv).1
    obtain ⟨W', hW', hcov⟩ := S.ideal.exists_compl S.fams (S.missing_mem hC) hCj
    obtain ⟨x, hx, hxn, t, ht, htA, hxt⟩ := hL _ (S.ideal.union S.fams hW' hU)
    obtain ⟨b, hb, hbx⟩ := (hcov x hx).resolve_right fun ⟨b, h, h'⟩ ↦
      hxn ⟨b, ZFSet.mem_union.mpr (.inl h), h'⟩
    obtain ⟨hb, hmiss⟩ := ZFSet.mem_sep.mp hb
    obtain ⟨U, hU, htU⟩ := S.covered ht
    refine ⟨ZFSet.pair t U, ZFSet.pair_mem_prod.mpr ⟨ht, hU⟩, ?_⟩
    simp only [St, fst_pair, snd_pair]
    refine ⟨htA, htU, ⟨b, hb, (S.boxes_iff hxt).mp hbx, ?_⟩, ?_⟩
    · intro v hv z hz hp
      obtain rfl := apply_eq_of_mem hrF hp
      exact hmiss _ ((hCm _).mpr ⟨fst_mem (trans hZ hz), v, hv, rfl⟩)
    · intro v hv z hz hp b hb hi
      obtain rfl := apply_eq_of_mem hrF hp
      have hh := ZFSet.mem_sUnion.mpr ⟨_, (hEm _).mpr ⟨snd_mem (trans hZ hz), v, hv, rfl⟩, hb⟩
      exact hxn ⟨b, ZFSet.mem_union.mpr (.inr hh), (S.boxes_iff hxt).mpr hi⟩
  obtain ⟨hfV, hff⟩ := (mem_funsIn h1 hZ).mp hf
  have hfF := isFunction_of_isFunc hff
  set κ := aleph1In V
  have hfZ {v} (hv : v ∈ κ) : apply f v ∈ Z := apply_mem_codomain hff hv
  have hfr {v w} (hw : w ∈ κ) (hv : v ∈ w) : ZFSet.pair v (apply f v) ∈ restrict f w :=
    pair_mem_restrict.mpr ⟨pair_apply_mem hfF ((dom_eq_of_isFunc hff).symm ▸
      hO.isTransitive.mem_trans hv hw), hv⟩
  have hne {v w} (hw : w ∈ κ) (hv : v ∈ w) : fst (apply f v) ≠ fst (apply f w) := by
    obtain ⟨b, hb, h⟩ := (hstep v (hO.isTransitive.mem_trans hv hw)).2.1
    exact fun he ↦ (hstep w hw).2.2.2 v hv _ (hfZ (hO.isTransitive.mem_trans hv hw))
      (hfr hw hv) b hb (he ▸ h)
  let D := ZFSet.sep (fun t ↦ ∃ v ∈ κ, t = fst (apply f v)) T
  have hd : Definable2 V fun t v ↦ t = fst (apply f v) := by zfdef [definable_fst]
  have hD : D ∈ V := sep_mem_of_definable (by zfdef [hd]) hT
  have hfree : IsFreeIn D := by
    intro t ht
    obtain ⟨ht, v, hv, rfl⟩ := ZFSet.mem_sep.mp ht
    obtain ⟨b, hb, hbi, hbef⟩ := (hstep v hv).2.2.1
    obtain ⟨b', hb', hb'i⟩ := (hstep v hv).2.1
    obtain ⟨i, hi, hi'⟩ := S.refines ht hb hbi
    obtain ⟨j, hj, hj'⟩ := S.refines ht
      (((mem_fms hX).mp (S.ideal.sub (hz (hfZ hv)).2)).2.1 hb') hb'i
    obtain ⟨m, hm, him, hjm⟩ := Fams.max_omega hi hj
    refine ⟨m, hm, fun s hs h ↦ ?_⟩
    obtain ⟨-, w, hw, rfl⟩ := ZFSet.mem_sep.mp hs
    rcases (hO.mem hw).mem_trichotomous (hO.mem hv) with hwv | rfl | hvw
    · exact (hbef w hwv _ (hfZ hw) (hfr hv hwv) (hi' _ (near_row_mono S.family ht hm him h))).elim
    · rfl
    · exact ((hstep w hw).2.2.2 v hvw _ (hfZ hv) (hfr hw hvw) b' hb'
        (hj' _ (near_row_mono S.family ht hm hjm h))).elim
  refine not_isCountableIn_aleph1In (hasInjectionIn_trans h1 hD omega_mem
    (hasInjectionIn_of_selector h1 hD (P := fun v t ↦ t = fst (apply f v))
      (by zfdef [definable_fst]) (fun v hv ↦ ?_) fun v hv w hw t _ h h' ↦ ?_)
        (S.no_free D hD ZFSet.sep_subset hfree))
  · exact ⟨_, ZFSet.mem_sep.mpr ⟨(hz (hfZ hv)).1, v, hv, rfl⟩, rfl⟩
  · rcases (hO.mem hv).mem_trichotomous (hO.mem hw) with e | e | e
    exacts [(hne hw e (h.symm.trans h')).elim, e, (hne hv e (h'.symm.trans h)).elim]

/-- Outside a given test there are countably many points sampling every box
except those in another test. -/
theorem exists_sample (hW : W ∈ J) : ∃ C ∈ V, C ⊆ sec V natPairs τ ξ ∧ IsCountableIn V C ∧
    (∀ t ∈ C, ∀ b ∈ W, ¬ Inside V ξ t b) ∧
    ZFSet.sep (fun b ↦ ∀ t ∈ C, ¬ Inside V ξ t b) (bxs V X) ∈ J := by
  let A := ZFSet.sep (fun t ↦ ∀ b ∈ W, ¬ Inside V ξ t b) (sec V natPairs τ ξ)
  have hA : A ∈ V := by
    have := trans S.ideal.mem hW
    have hi := definable_inside (trans S.fams.index_mem S.mem)
    exact sep_mem_of_definable (by zfdef [hi]) S.points_mem
  obtain ⟨C, hc, hs, hcc, hCA, hj⟩ := S.exists_sample_of_large hA fun O hO ↦ by
    obtain ⟨x, hx, hxn⟩ := S.ideal.exists_avoid (S.ideal.union S.fams hW hO)
    obtain ⟨t, ht, hxt⟩ := S.fams.exists_pick hx S.mem
    exact ⟨x, hx, fun ⟨b, hb, h⟩ ↦ hxn ⟨b, ZFSet.mem_union.mpr (.inr hb), h⟩,
      t, ht, ZFSet.mem_sep.mpr ⟨ht, fun b hb h ↦ hxn
        ⟨b, ZFSet.mem_union.mpr (.inl hb), (S.boxes_iff hxt).mpr h⟩⟩, hxt⟩
  exact ⟨C, hc, hs, hcc, fun _ ht ↦ (ZFSet.mem_sep.mp (hCA ht)).2, hj⟩

end Single

end TopologyByExample.Forcing.PointProduct
