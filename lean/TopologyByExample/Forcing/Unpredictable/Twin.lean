/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Boolean.Dense
public import TopologyByExample.Forcing.Unpredictable.LimitMembership
import TopologyByExample.Forcing.Iteration.SuccRecover
import TopologyByExample.Forcing.PartitionForcing.Iterate

/-!
# Twin generic filters

Let `x` be a stage of a countable support iteration, with a definable involution of the generic
filters for this stage, for example the exchange of two halves of a tree. Two generic filters for a
later stage are *twins* if their restrictions to stage `x` are exchanged by the involution, they
have the same generic filters at all coordinates from `x` on, and they give the same model.

A generic filter has at most one twin. If every iterand from `x` on is determined by the model
over which it is taken, then twins extend to twins at a successor stage.

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver.
-/

public section

universe u

namespace TopologyByExample.Forcing.Unpredictable

open TransitiveModel PPointLimit LaverHitting.Successor

/-- A definable involution of the generic filters for a poset. -/
structure Flip {M : CTM.{u}} (Q : ForcingPoset M.carrier) where
  /-- The name for the image of the generic filter. -/
  ν : ZFSet.{u}
  mem : ν ∈ M.carrier
  name : IsName Q.P ν
  generic : ∀ A, IsGeneric Q A → IsGeneric Q {p | p ∈ val A ν}
  invol : ∀ A, IsGeneric Q A → {p | p ∈ val {p | p ∈ val A ν} ν} = A

/-- The image of a filter under the involution. -/
@[expose] def Flip.map {M : CTM.{u}} {Q : ForcingPoset M.carrier} (F : Flip Q)
    (A : Set ZFSet.{u}) : Set ZFSet.{u} := {p | p ∈ val A F.ν}

variable {M : CTM.{u}} {κ : ZFSet.{u}} {S : CSIterSpec M κ} {b c d x γ : ZFSet.{u}}
  {hb : b ∈ insert κ κ} {hc : c ∈ insert κ κ} {hx : x ∈ insert κ κ} {A A' K G : Set ZFSet.{u}}

/-- The model given by a filter for the stage `c`. -/
noncomputable abbrev carrier (S : CSIterSpec M κ) (hc : c ∈ insert κ κ) (A : Set ZFSet.{u}) :
    Set ZFSet.{u} :=
  genericExtension M.carrier (P S hc).P A

/-- The filter at the coordinate `d` given by a filter for a later stage. -/
@[expose] def coord (A : Set ZFSet.{u}) (d : ZFSet.{u}) : Set ZFSet.{u} :=
  {T | ∃ r ∈ A, d ∈ dom r ∧ val A (apply r d) = T}

/-- The iterands from `x` on are determined by the models over which they are taken. -/
@[expose] def Invariant (S : CSIterSpec M κ) (x : ZFSet.{u}) : Prop :=
  ∀ c (hc : c ∈ κ), c ∉ x → ∀ K K' (hK : IsGeneric (stage S hc) K)
    (hK' : IsGeneric (stage S hc) K'),
    carrier S (ZFSet.mem_insert_of_mem κ hc) K = carrier S (ZFSet.mem_insert_of_mem κ hc) K' →
      ((csIterStageQ M S hc).eval hK).P = ((csIterStageQ M S hc).eval hK').P ∧
      ((csIterStageQ M S hc).eval hK).le = ((csIterStageQ M S hc).eval hK').le

/-- Two generic filters for the stage `c` are twins over the involution `F` for the stage `x`. -/
structure Twin (S : CSIterSpec M κ) (hx : x ∈ insert κ κ) (F : Flip (P S hx))
    (hc : c ∈ insert κ κ) (A A' : Set ZFSet.{u}) : Prop where
  left : IsGeneric (P S hc) A
  right : IsGeneric (P S hc) A'
  base : upTo S hx A' = F.map (upTo S hx A)
  coord : ∀ d ∈ c, d ∉ x → coord A d = coord A' d
  carrier : carrier S hc A = carrier S hc A'

/-! ### Coordinates -/

/-- The value of a condition at a coordinate is a name over the earlier stage. -/
theorem coord_name (hb : b ∈ insert κ κ) (hdb : d ∈ b) {r : ZFSet.{u}} (hr : r ∈ (P S hb).P)
    (hd : d ∈ dom r) (hdi : d ∈ insert κ κ) :
    apply r d ∈ M.carrier ∧ IsName (P S hdi).P (apply r d) := by
  have h := ((mem_csIterP S hb).mp hr).2.2.2.2 d hdb hd
  exact ⟨trans (csIterStageQ M S _).B_mem h.1, (csIterStageQ M S _).B_names _ h.1⟩

theorem val_upTo (G : Set ZFSet.{u}) {τ : ZFSet.{u}}
    (hτ : IsName (P S hc).P τ) : val (upTo S hc G) τ = val G τ :=
  val_congr (A := (P S hc).P) (G := upTo S hc G) (H := G)
    (fun _ hp ↦ ⟨fun h ↦ h.2, fun h ↦ ⟨hp, h⟩⟩) hτ

theorem coord_upTo (hcb : c ⊆ b) (hG : IsGeneric (P S hb) G) (hd : d ∈ c) :
    coord (upTo S hc G) d = coord G d := by
  have hdκ := csIter_subset_kappa S hc hd
  have hdi := ZFSet.mem_insert_of_mem κ hdκ
  have hv {r : ZFSet.{u}} (hr : r ∈ (P S hb).P) (hdr : d ∈ dom r) :
      val (upTo S hc G) (apply r d) = val G (apply r d) :=
    val_congr (A := (P S hdi).P) (G := upTo S hc G) (H := G) (fun p hp ↦ ⟨fun h ↦ h.2, fun h ↦
      ⟨mem_mono hc ((csIter_isOrdinal S hc).isTransitive d hd) hp, h⟩⟩)
      (coord_name hb (hcb hd) hr hdr hdi).2
  ext T
  constructor
  · rintro ⟨r, hr, hdr, rfl⟩
    exact ⟨r, hr.2, hdr, (hv (hG.subset hr.2) hdr).symm⟩
  · rintro ⟨r, hr, hdr, rfl⟩
    have hrP := hG.subset hr
    have hdr' : d ∈ dom (restrict r c) := by
      rw [dom_restrict]
      exact ZFSet.mem_inter.mpr ⟨hdr, hd⟩
    refine ⟨_, restrict_mem_generic hc hcb hG hr, hdr', ?_⟩
    rw [apply_restrict ((mem_csIterP S hb).mp hrP).2.1 hdr hd]
    exact hv hrP hdr

section Succ

variable {hγ : γ ∈ κ} {hs : insert γ γ ∈ insert κ κ}

private abbrev toStage (hγ : γ ∈ κ) (hK : IsGeneric (P S hs) K) : CSIterSucc.Stage.{u} :=
  ⟨M, κ, S, γ, hγ, hs, K, hK⟩

theorem subset_succ : γ ⊆ insert γ γ := fun _ h ↦ ZFSet.mem_insert_of_mem _ h

private theorem toStage_H (hK : IsGeneric (P S hs) K) : (toStage hγ hK).H = coord K γ := by
  ext T
  refine exists_congr fun p ↦ and_congr_right fun hp ↦ and_congr_right fun hd ↦ ?_
  have h := val_upTo (hc := ZFSet.mem_insert_of_mem κ hγ) K
    (coord_name hs (ZFSet.mem_insert γ γ) (hK.subset hp) hd (ZFSet.mem_insert_of_mem κ hγ)).2
  exact Eq.congr h rfl

/-- The last coordinate of a generic filter is generic for the iterand. -/
theorem coord_generic (hγ : γ ∈ κ) (hK : IsGeneric (P S hs) K) :
    IsGeneric ((csIterStageQ M S hγ).eval
      (upTo_generic (ZFSet.mem_insert_of_mem κ hγ) subset_succ hK)) (coord K γ) :=
  toStage_H (hγ := hγ) hK ▸ (toStage hγ hK).hH

/-- Membership at a successor stage. -/
theorem mem_succ_iff (hγ : γ ∈ κ) (hK : IsGeneric (P S hs) K) {p : ZFSet.{u}}
    (hp : p ∈ (P S hs).P) : p ∈ K ↔ restrict p γ ∈ upTo S (ZFSet.mem_insert_of_mem κ hγ) K ∧
      (γ ∈ dom p → val K (apply p γ) ∈ coord K γ) := by
  refine ((toStage hγ hK).mem_J_iff hp).trans (and_congr_right fun _ ↦
    forall_congr' fun hd ↦ ?_)
  have h := val_upTo (hc := ZFSet.mem_insert_of_mem κ hγ) K
    (coord_name hs (ZFSet.mem_insert γ γ) hp hd (ZFSet.mem_insert_of_mem κ hγ)).2
  rw [toStage_H]
  exact iff_of_eq (congrArg (· ∈ coord K γ) h)

/-- The model at a successor stage. -/
theorem carrier_succ (hγ : γ ∈ κ) (hK : IsGeneric (P S hs) K) : carrier S hs K =
    genericExtension (carrier S (ZFSet.mem_insert_of_mem κ hγ)
      (upTo S (ZFSet.mem_insert_of_mem κ hγ) K))
      ((csIterStageQ M S hγ).eval
        (upTo_generic (ZFSet.mem_insert_of_mem κ hγ) subset_succ hK)).P (coord K γ) :=
  toStage_H (hγ := hγ) hK ▸ (toStage hγ hK).after_eq_step

end Succ

/-! ### Uniqueness -/

/-- **A generic filter is determined by its restriction to a stage and its later coordinates.** -/
theorem generic_unique (hx : x ∈ insert κ κ) : ∀ c (hc : c ∈ insert κ κ), x ⊆ c → ∀ K K',
    IsGeneric (P S hc) K → IsGeneric (P S hc) K' → upTo S hx K = upTo S hx K' →
      (∀ d ∈ c, d ∉ x → coord K d = coord K' d) → K = K' := by
  have hsub : ∀ c (hc : c ∈ insert κ κ), x ⊆ c → ∀ K K',
      IsGeneric (P S hc) K → IsGeneric (P S hc) K' → upTo S hx K = upTo S hx K' →
      (∀ d ∈ c, d ∉ x → coord K d = coord K' d) → K ⊆ K' := by
    have hred {c e : ZFSet.{u}} {hc : c ∈ insert κ κ} (he : e ∈ insert κ κ) (hec : e ⊆ c)
        (hxe : x ⊆ e) {K K' : Set ZFSet.{u}} (hK : IsGeneric (P S hc) K)
        (hK' : IsGeneric (P S hc) K') (h0 : upTo S hx K = upTo S hx K')
        (h : ∀ d ∈ c, d ∉ x → coord K d = coord K' d)
        (ih : ∀ K K', IsGeneric (P S he) K → IsGeneric (P S he) K' →
          upTo S hx K = upTo S hx K' → (∀ d ∈ e, d ∉ x → coord K d = coord K' d) → K ⊆ K') :
        upTo S he K ⊆ upTo S he K' :=
      ih _ _ (upTo_generic he hec hK) (upTo_generic he hec hK')
        (by rw [upTo_upTo hxe, upTo_upTo hxe, h0]) fun d hd hdx ↦ by
          rw [coord_upTo hec hK hd, coord_upTo hec hK' hd, h d (hec hd) hdx]
    have hself {c : ZFSet.{u}} {hc : c ∈ insert κ κ} {K K' : Set ZFSet.{u}}
        (hK : IsGeneric (P S hc) K) (he : x = c) (h0 : upTo S hx K = upTo S hx K') : K ⊆ K' := by
      subst he
      exact fun p hp ↦ (h0 ▸ (⟨hK.subset hp, hp⟩ : p ∈ upTo S hx K) : p ∈ upTo S hx K').2
    refine PartitionForcing.stage_induction ?_ ?_ ?_ S
    · intro h hxc K K' hK _ h0 _
      exact hself hK ((ZFSet.eq_empty x).mpr fun z hz ↦ ZFSet.notMem_empty z (hxc hz)) h0
    · intro γ hγ hs ih hxc K K' hK hK' h0 h
      have hγi := ZFSet.mem_insert_of_mem κ hγ
      by_cases hγx : γ ∈ x
      · refine hself hK (ZFSet.ext fun z ↦ ⟨fun hz ↦ hxc hz, fun hz ↦ ?_⟩) h0
        rcases ZFSet.mem_insert_iff.mp hz with rfl | hz
        · exact hγx
        · exact (csIter_isOrdinal S hx).isTransitive γ hγx hz
      have hxγ : x ⊆ γ := fun z hz ↦ (ZFSet.mem_insert_iff.mp (hxc hz)).resolve_left
        fun he ↦ hγx (he ▸ hz)
      have hi := ZFSet.mem_insert γ γ
      have h1 := hred (hc := hs) hγi subset_succ hxγ hK hK' h0 h (ih hxγ)
      have h2 : upTo S hγi K = upTo S hγi K' :=
        IsGeneric.eq_of_subset_filter (upTo_generic hγi subset_succ hK)
          (upTo_generic hγi subset_succ hK').toIsFilter h1
      intro p hp
      have hpP := hK.subset hp
      obtain ⟨h3, h4⟩ := (mem_succ_iff hγ hK hpP).mp hp
      refine (mem_succ_iff hγ hK' hpP).mpr ⟨h1 h3, fun hd ↦ ?_⟩
      have hn := (coord_name hs hi hpP hd hγi).2
      rw [← h γ hi hγx, ← val_upTo (hc := hγi) K' hn, ← h2,
        val_upTo K hn]
      exact h4 hd
    · intro c hc _ hlim ih hxc K K' hK hK' h0 h p hp
      by_cases he : x = c
      · exact hself hK he h0 hp
      refine mem_of_restrict hc hlim hK' (hK.subset hp) fun e hec ↦ ?_
      have hec' := (csIter_isOrdinal S hc).isTransitive e hec
      have hei := ZFSet.mem_insert_of_mem κ (csIter_subset_kappa S hc hec)
      have hr := restrict_mem_generic hei hec' hK hp
      rcases ZFSet.IsOrdinal.subset_total (csIter_isOrdinal S hx) (csIter_isOrdinal S hei)
        with hxe | hex
      · exact (hred hei hec' hxe hK hK' h0 h (ih e hec hei hxe) hr).2
      · have h1 : restrict p e ∈ upTo S hx K := ⟨mem_mono hx hex hr.1, hr.2⟩
        rw [h0] at h1
        exact h1.2
  intro c hc hxc K K' hK hK' h0 h
  exact (hsub c hc hxc K K' hK hK' h0 h).antisymm
    (hsub c hc hxc K' K hK' hK h0.symm fun d hd hdx ↦ (h d hd hdx).symm)

/-! ### Twins -/

variable {F : Flip (P S hx)}

theorem Twin.symm (hxc : x ⊆ c) (h : Twin S hx F hc A A') : Twin S hx F hc A' A where
  left := h.right
  right := h.left
  base := by rw [h.base]; exact (F.invol _ (upTo_generic hx hxc h.left)).symm
  coord d hd hdx := (h.coord d hd hdx).symm
  carrier := h.carrier.symm

/-- A generic filter has at most one twin. -/
theorem Twin.unique {A'' : Set ZFSet.{u}} (hxc : x ⊆ c) (h : Twin S hx F hc A A')
    (h' : Twin S hx F hc A A'') : A' = A'' :=
  generic_unique hx c hc hxc _ _ h.right h'.right (h.base.trans h'.base.symm)
    fun d hd hdx ↦ (h.coord d hd hdx).symm.trans (h'.coord d hd hdx)

/-- The image of a generic filter under the involution is its twin at the stage `x`. -/
theorem twin_base (hx : x ∈ insert κ κ) (F : Flip (P S hx)) (hA : IsGeneric (P S hx) A) :
    Twin S hx F hx A (F.map A) := by
  have key {A : Set ZFSet.{u}} (hA : IsGeneric (P S hx) A) :
      Unpredictable.carrier S hx (F.map A) ⊆ Unpredictable.carrier S hx A := by
    have hg := F.generic A hA
    have := transitiveModel_genericExtension hA
    refine genericExtension_subset_of_mem _ hg.subset (subset_genericExtension _ hA.one_mem) ?_
    have : genericSet (P S hx) (F.map A) = val A F.ν := by
      ext p
      exact mem_genericSet hg.subset
    exact this ▸ ⟨F.ν, F.mem, F.name, rfl⟩
  refine ⟨hA, F.generic A hA, ?_, fun d hd hdx ↦ (hdx hd).elim, ?_⟩
  · rw [upTo_self hA]
    exact upTo_self (F.generic A hA)
  · have h := key (F.generic A hA)
    have h' : F.map (F.map A) = A := F.invol A hA
    change Unpredictable.carrier S hx (F.map (F.map A)) ⊆ _ at h
    rw [h'] at h
    exact h.antisymm (key hA)

/-- **Twins at successor stages.** -/
theorem twin_succ (hI : Invariant S x) (hγ : γ ∈ κ) (hs : insert γ γ ∈ insert κ κ)
    (hxγ : x ⊆ γ) (hK : IsGeneric (P S hs) K)
    (h : Twin S hx F (ZFSet.mem_insert_of_mem κ hγ)
      (upTo S (ZFSet.mem_insert_of_mem κ hγ) K) A') : ∃ K', Twin S hx F hs K K' := by
  have hγx : γ ∉ x := fun h ↦ ZFSet.mem_irrefl γ (hxγ h)
  have hγi := ZFSet.mem_insert_of_mem κ hγ
  obtain ⟨hP, hL⟩ := hI γ hγ hγx _ _ h.left h.right h.carrier
  have hH := coord_generic hγ hK
  have hLe {p q : ZFSet.{u}} : ((csIterStageQ M S hγ).eval h.left).Le p q ↔
      ((csIterStageQ M S hγ).eval h.right).Le p q :=
    iff_of_eq (congrArg (ZFSet.pair p q ∈ ·) hL)
  have hH' : IsGeneric ((csIterStageQ M S hγ).eval h.right) (coord K γ) := by
    refine ⟨⟨fun p hp ↦ hP ▸ hH.subset hp, ?_, fun p q hp hq hle ↦
      hH.upward hp (hP ▸ hq) (hLe.mpr hle), fun p q hp hq ↦ ?_⟩, fun D hD hd ↦ ?_⟩
    · have h1 := ((csIterStageQ M S hγ).eval h.right).one_mem_P
      rw [← hP] at h1
      exact hH.upward hH.one_mem h1
        (hLe.mpr (((csIterStageQ M S hγ).eval h.right).le_one _ (hP ▸ hH.subset hH.one_mem)))
    · obtain ⟨r, hr, h1, h2⟩ := hH.directed hp hq
      exact ⟨r, hr, hLe.mp h1, hLe.mp h2⟩
    · refine hH.meets_dense D (Set.ext_iff.mp h.carrier D |>.mpr hD) fun p hp ↦ ?_
      obtain ⟨r, hr, h1⟩ := hd p (hP ▸ hp)
      exact ⟨r, hr, hLe.mpr h1⟩
  let K' := RandomGuess.join S hs A' (coord K γ)
  have hK' : IsGeneric (P S hs) K' := join_generic hs h.right hH'
  have hup : upTo S hγi K' = A' := upTo_join hs h.right hH'
  have hval {r : ZFSet.{u}} (hr : r ∈ (P S hs).P) (hd : γ ∈ dom r) :
      val K' (apply r γ) = val A' (apply r γ) := by
    rw [← val_upTo (hc := hγi) K' (coord_name hs (ZFSet.mem_insert _ _) hr hd hγi).2,
      hup]
  have hco : coord K' γ = coord K γ := by
    ext T
    constructor
    · rintro ⟨r, hr, hd, rfl⟩
      rw [hval hr.1 hd]
      exact hr.2.2 hd
    · intro hT
      obtain ⟨r, h1, h2, h3, -, h4⟩ :=
        RandomGuess.exists_realize hs h.right h.right.one_mem (hH'.subset hT)
      exact ⟨r, ⟨h1, h3, fun _ ↦ h4.symm ▸ hT⟩, h2, (hval h1 h2).trans h4⟩
  refine ⟨K', hK, hK', ?_, fun d hd hdx ↦ ?_, ?_⟩
  · rw [← upTo_upTo (hb := hγi) hxγ, hup, h.base, upTo_upTo hxγ]
  · rcases ZFSet.mem_insert_iff.mp hd with rfl | hd
    · exact hco.symm
    · rw [← coord_upTo (hc := hγi) subset_succ hK hd, h.coord d hd hdx, ← hup,
        coord_upTo subset_succ hK' hd]
  · rw [carrier_succ hγ hK, carrier_succ hγ hK', hco]
    have h1 : (csIterStageQ M S hγ).eval h.left = (csIterStageQ M S hγ).eval h.left := rfl
    have h2 : ∀ B (hB : IsGeneric (stage S hγ) B), B = A' →
        ((csIterStageQ M S hγ).eval hB).P = ((csIterStageQ M S hγ).eval h.right).P := by
      rintro B hB rfl
      rfl
    rw [h2 _ _ hup, hup, ← hP, h.carrier]

end TopologyByExample.Forcing.Unpredictable
