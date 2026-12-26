/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.EfimovTree.Refine
import TopologyByExample.Forcing.MixedIteration.Basic
import TopologyByExample.Forcing.SouslinExtension.Basic
import TopologyByExample.Forcing.RandomSouslin.Unbounded

/-!
# Families with levels which are cofinal in a limit

Suppose that the levels of a family are cofinal in a limit `κ`, and that the family has been
replaced by a set `F` of the stage `κ`. For almost all `x` the part of `F` below `x` belongs to each
stage which contains the levels of all members with indices below `x`. So a new real of such a stage
splits the drops from this part, and the family has a refinement.

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public section

universe u

namespace TopologyByExample.Forcing.EfimovTree

open TransitiveModel Book CccPrecaliber IndependentSplitting Runs

variable {M : CTM.{u}} {B : Book M} {G : Set ZFSet.{u}}
  {I d c γ δ κ a b s D e i n q x φ ρ F A X : ZFSet.{u}}

variable (hG : IsGeneric (B.poset B.index_top) G)

/-- The levels of the family are cofinal in `κ`. -/
def Cofinal (φ κ : ZFSet.{u}) : Prop :=
  ∀ β ∈ κ, ∃ x s a D, Member φ x s a D ∧ ∃ ρ ∈ κ, HasLevel hG ρ s ∧ β ⊆ ρ

/-- The part below `x` of a set of the stage `κ` belongs to each stage above the levels of the
members with indices below `x`, for almost all `x`. -/
theorem exists_club_initial (hφ : IsFamily (St hG B.index_top) δ γ φ)
    (hκ : κ ∈ aleph2In M.carrier) (hl : IsLim κ) (hne : ∃ ζ, ζ ∈ κ) (hcof : Cofinal hG φ κ)
    (hX : X ∈ St hG (B.index_lt hκ)) :
    ∃ C ∈ St hG B.index_top, IsClubIn (St hG B.index_top) C ∧ ∀ x ∈ C, ∀ (ρ : ZFSet.{u})
      (hρ : B.Index ρ), ρ ⊆ κ → (∀ w ∈ x, ∀ s a D, Member φ w s a D → ∀ ρ' ∈ κ,
        HasLevel hG ρ' s → ρ' ⊆ ρ) →
          ZFSet.sep (· ∈ X) (ZFSet.prod x (ZFSet.prod x x)) ∈ St hG hρ := by
  have hT := aleph1_st hG B.index_top
  have hN := ground_subset hG B.index_top
  have hOM := aleph1In_mem (M := M.carrier)
  have hOT := hN hOM
  have hκi := B.index_lt hκ
  have hφT := hφ.mem
  have hPT := powersetIn_mem hOT
  obtain ⟨Y, hY, hmono, hYm⟩ := exists_decisions M _ (res_gen hG hκi) hX
    (prod_mem hOM (prod_mem hOM hOM))
  have hYT := hN hY
  have hκT := hN (B.index_mem hκi)
  have hgT := st_mono hG B.index_top hκi (B.index_subset hκi) (gs_mem hG hκi)
  have hXT := st_mono hG B.index_top hκi (B.index_subset hκi) hX
  have hlev := definable_hasLevel hG
  obtain ⟨C, hC, hCc, hCm⟩ := exists_club_triples (N := St hG B.index_top) (Q := fun p v ↦
    p ∈ X → ∃ s ∈ powersetIn (St hG B.index_top) (aleph1In M.carrier), ∃ a ∈ aleph1In M.carrier,
      ∃ D ∈ aleph1In M.carrier, Member φ v s a D ∧ ∃ ρ' ∈ κ, HasLevel hG ρ' s ∧
        ∃ q ∈ gs (G := G) hκi, ZFSet.pair q p ∈ Y ∧ ∀ β ∈ κ, ∀ ξ ∈ aleph1In M.carrier,
          ZFSet.pair β ξ ∈ q → β ∈ ρ') (by
      unfold Member
      generalize powersetIn (St hG B.index_top) (aleph1In M.carrier) = P, aleph1In M.carrier = O,
        gs (G := G) hκi = g at *
      tvdef [hlev]) fun w hw t ht z hz ↦ by
    by_cases hp : ZFSet.pair w (ZFSet.pair t z) ∈ X
    · rw [hT] at hw ht hz
      obtain ⟨q, hq, hqY⟩ := (hYm _ (ZFSet.pair_mem_prod.mpr ⟨hw, ZFSet.pair_mem_prod.mpr
        ⟨ht, hz⟩⟩)).mp hp
      have hqd := hq.2
      obtain ⟨ζ, hζ⟩ := hne
      obtain ⟨β, hβ, -, hb⟩ := exists_bound_lim hκi hl hζ (dom_finite hκi hqd)
        fun β h ↦ dom_subset hκi hqd h
      obtain ⟨v, s, a, D, hm, ρ', hρ', hlv, hβρ⟩ := hcof β hβ
      obtain ⟨h₁, h₂, h₃, h₄, h₅, -⟩ := hφ.member hm
      rw [hT] at h₃ h₄
      exact ⟨v, h₁, fun _ ↦ ⟨s, (mem_powersetIn hOT).mpr ⟨h₂, fun z hz ↦
        mem_aleph1_trans (h₅ hz) h₃⟩, a, h₃, D, h₄, hm, ρ', hρ', hlv, q, (mem_gs hG hκi).mpr hq,
          hqY, fun β' _ ξ _ h ↦ hβρ (hb β' (mem_dom.mpr ⟨ξ, h⟩))⟩⟩
    · exact ⟨∅, zero_mem_aleph1, fun h ↦ (hp h).elim⟩
  refine ⟨C, hC, hCc, fun x hx ρ hρ hρκ hlow ↦ ?_⟩
  have hxO : x ∈ aleph1In M.carrier := hT ▸ hCc.1 hx
  have hNρ := ground_subset hG hρ
  have hxρ := hNρ (TransitiveModel.trans hOM hxO)
  have hYρ := hNρ hY
  have hgρ := gs_mem hG hρ
  have he : ZFSet.sep (· ∈ X) (ZFSet.prod x (ZFSet.prod x x)) =
      ZFSet.sep (fun p ↦ ∃ q ∈ gs (G := G) hρ, ZFSet.pair q p ∈ Y)
        (ZFSet.prod x (ZFSet.prod x x)) := by
    ext p
    refine ZFSet.mem_sep.trans (Iff.trans (and_congr_right fun hp ↦ ?_) ZFSet.mem_sep.symm)
    obtain ⟨w, hw, p', hp', rfl⟩ := ZFSet.mem_prod.mp hp
    obtain ⟨t, ht, z, hz, rfl⟩ := ZFSet.mem_prod.mp hp'
    constructor
    · intro h
      obtain ⟨v, hv, h'⟩ := hCm x hx w hw t ht z hz
      obtain ⟨s, -, a, -, D, -, hm, ρ', hρ', hlv, q, hq, hqY, hd⟩ := h' h
      obtain ⟨hqG, hqd⟩ := (mem_gs hG hκi).mp hq
      refine ⟨q, (mem_gs hG hρ).mpr ⟨hqG, mem_domain_of_dom hκi hρ hρκ hqd fun β ξ h ↦ ?_⟩, hqY⟩
      have h₁ := dom_subset hκi hqd (mem_dom.mpr ⟨ξ, h⟩)
      have h₂ := (dom_apply hκi hqd (mem_dom.mpr ⟨ξ, h⟩)).1
      rw [apply_eq hκi hqd h] at h₂
      exact hlow v hv s a D hm ρ' hρ' hlv (hd β h₁ ξ h₂ h)
    · rintro ⟨q, hq, hqY⟩
      obtain ⟨hqG, hqd⟩ := (mem_gs hG hρ).mp hq
      exact (hYm _ (ZFSet.pair_mem_prod.mpr ⟨mem_aleph1_trans hw hxO, ZFSet.pair_mem_prod.mpr
        ⟨mem_aleph1_trans ht hxO, mem_aleph1_trans hz hxO⟩⟩)).mpr
          ⟨q, ⟨hqG, domain_mono hκi hρ hρκ hqd⟩, hqY⟩
  rw [he]
  exact sep_mem_of_definable (by tvdef) (prod_mem hxρ (prod_mem hxρ hxρ))

/-- The triples of a member `(w, t)` of `F` and an ordinal `z` with a property `R` of the node with
code `t`. -/
noncomputable def triplesOf (P O e F : ZFSet.{u}) (R : ZFSet.{u} → ZFSet.{u} → ZFSet.{u} → Prop) :
    ZFSet.{u} :=
  ZFSet.sep (fun p ↦ ∃ w ∈ O, ∃ t ∈ O, ∃ z ∈ O, p = ZFSet.pair w (ZFSet.pair t z) ∧
    ZFSet.pair w t ∈ F ∧ ∃ s ∈ P, ∃ a ∈ O, ∃ D ∈ O, CodeOf e s a D t ∧ (∀ z ∈ s, z ∈ a) ∧ R s D z)
      (ZFSet.prod O (ZFSet.prod O O))

theorem triplesOf_mem {N : Set ZFSet.{u}} [TransitiveModel N] {P O : ZFSet.{u}} (hP : P ∈ N)
    (hO : O ∈ N) (he : e ∈ N) (hF : F ∈ N) {R : ZFSet.{u} → ZFSet.{u} → ZFSet.{u} → Prop}
    (hR : Definable3 N R) : triplesOf P O e F R ∈ N := by
  refine sep_mem_of_definable ?_ (prod_mem hO (prod_mem hO hO))
  unfold CodeOf
  tvdef [hR]

theorem mem_triplesOf {P O w t z : ZFSet.{u}} {R : ZFSet.{u} → ZFSet.{u} → ZFSet.{u} → Prop}
    (hw : w ∈ O) (ht : t ∈ O) (hz : z ∈ O) :
    ZFSet.pair w (ZFSet.pair t z) ∈ triplesOf P O e F R ↔ ZFSet.pair w t ∈ F ∧ ∃ s ∈ P, ∃ a ∈ O,
      ∃ D ∈ O, CodeOf e s a D t ∧ (∀ z ∈ s, z ∈ a) ∧ R s D z := by
  refine ZFSet.mem_sep.trans ⟨fun ⟨_, w', _, t', _, z', _, h, h'⟩ ↦ ?_, fun h ↦
    ⟨ZFSet.pair_mem_prod.mpr ⟨hw, ZFSet.pair_mem_prod.mpr ⟨ht, hz⟩⟩, w, hw, t, ht, z, hz, rfl, h⟩⟩
  obtain ⟨rfl, h₂⟩ := ZFSet.pair_inj.mp h
  obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp h₂
  exact h'

/-- **Refinements at a limit.** -/
theorem Reduct.exists_isRefinement_limit (hM : IsNodeModel hG I d c)
    {hκ : κ ∈ aleph2In M.carrier} (hR : Reduct hG I d c δ γ n i φ e F A κ hκ) (hl : IsLim κ)
    (hne : ∃ ζ, ζ ∈ κ) (hcof : Cofinal hG φ κ) (he : e ∈ St hG (B.index_lt hκ)) :
    ∃ A₁ H, A₁ ⊆ A ∧ IsRefinement hG I d c δ n i φ A₁ H := by
  classical
  have hT := aleph1_st hG B.index_top
  have hOM := aleph1In_mem (M := M.carrier)
  have hκi := B.index_lt hκ
  have hO := ground_subset hG hκi hOM
  have hP := powersetIn_mem hO
  have hφ := hR.family
  have hsO {x s a D : ZFSet.{u}} (hm : Member φ x s a D) : s ⊆ aleph1In M.carrier := fun z hz ↦
    hT ▸ mem_aleph1_trans ((hφ.member hm).2.2.2.2.1 hz) (hφ.member hm).2.2.1
  have hsm (x) (hx : x ∈ A) (s a D) (hm : Member φ x s a D) : s ∈ St hG hκi := by
    obtain ⟨ρ, hρ, h⟩ := hR.level x hx s a D hm
    exact st_mono hG hκi (B.index_of_mem hκi hρ) (B.subset_of_mem hκi hρ)
      (h.mem hG (hsO hm) (B.index_of_mem hκi hρ)).2
  generalize hPe : powersetIn (St hG hκi) (aleph1In M.carrier) = P at *
  obtain ⟨C₁, hC₁, hCc₁, h₁⟩ := exists_club_initial hG hφ hκ hl hne hcof
    (triplesOf_mem hP hO he hR.mem (R := fun s _ z ↦ z ∈ s) (by tvdef))
  obtain ⟨C₂, hC₂, hCc₂, h₂⟩ := exists_club_initial hG hφ hκ hl hne hcof
    (triplesOf_mem hP hO he hR.mem (R := fun _ D z ↦ z = D) (by tvdef))
  obtain ⟨C₃, hC₃, hCc₃, h₃⟩ := exists_club_initial hG hφ hκ hl hne hcof
    (triplesOf_mem hP hO he hR.mem (R := fun _ _ z ↦ z = z) (by tvdef))
  have hst := ((hR.stationary.inter_club hC₁ hCc₁).inter_club hC₂ hCc₂).inter_club hC₃ hCc₃
  have hA := inter_mem (inter_mem (inter_mem hR.index_mem hC₁) hC₂) hC₃
  have hmem {x : ZFSet.{u}} (hx : x ∈ A ∩ C₁ ∩ C₂ ∩ C₃) : x ∈ A ∧ x ∈ C₁ ∧ x ∈ C₂ ∧ x ∈ C₃ := by
    simpa only [ZFSet.mem_inter, and_assoc] using hx
  obtain ⟨A₁, H, hA₁, h⟩ := hR.exists_isRefinement hG hκ (fun _ h ↦ h) he
    (st_mono hG B.index_top hκi (B.index_subset hκi) hR.mem) (fun _ h ↦ h) hA
      (fun x hx ↦ (hmem hx).1) hst hsm (fun x hx ↦ hR.follows x (hmem hx).1)
        fun x hx s a D hm b hb hab ↦ by
    by_cases hcov : Covered hG φ x s b
    · exact .inl hcov
    right
    rw [hPe]
    obtain ⟨hxA, hx₁, hx₂, hx₃⟩ := hmem hx
    obtain ⟨hxT, -, haT, -, hsa, -, -⟩ := hφ.member hm
    have hxO : x ∈ aleph1In M.carrier := hT ▸ hxT
    have haO : a ∈ aleph1In M.carrier := hT ▸ haT
    have hbO : b ∈ aleph1In M.carrier := (ZFSet.mem_insert_iff.mp hb).elim (· ▸ haO)
      (mem_aleph1_trans · haO)
    -- the level of the node
    obtain ⟨ρs, hρs, hls⟩ := hR.level x hxA s a D hm
    have hρsi := B.index_of_mem hκi hρs
    obtain ⟨hlρs, hsρs⟩ := hls.mem hG (hsO hm) hρsi
    obtain ⟨ρ, hρi, hρ, hlρ⟩ := exists_hasLevel hG (inter_sub (hsO hm)) hρsi hlρs
      (inter_mem hsρs (ground_subset hG hρsi (TransitiveModel.trans hOM hbO)))
    have hρκ : ρ ∈ κ := hρ.elim ((B.index_ordinal hκi).isTransitive _ hρs ·) (· ▸ hρs)
    have hρ2 := B.index_subset hκi hρκ
    have hρsub := B.subset_of_mem hκi hρκ
    have hlow (w) (hw : w ∈ x) (s' a' D') (hm' : Member φ w s' a' D') (ρ') (hρ' : ρ' ∈ κ)
        (hl' : HasLevel hG ρ' s') : ρ' ⊆ ρ := by
      rcases (B.index_ordinal (B.index_of_mem hκi hρ')).mem_trichotomous (B.index_ordinal hρi) with
        h | h | h
      · exact (B.index_ordinal hρi).isTransitive _ h
      · exact h ▸ fun _ h ↦ h
      · exact (hcov ⟨w, hw, s', a', D', hm', ρ, hρ2, ρ', B.index_subset hκi hρ', hlρ, hl', h⟩).elim
    have hi := B.index_lt hρ2
    have h₁ := h₁ x hx₁ ρ hi hρsub hlow
    have h₂ := h₂ x hx₂ ρ hi hρsub hlow
    have h₃ := h₃ x hx₃ ρ hi hρsub hlow
    have key {R : ZFSet.{u} → ZFSet.{u} → ZFSet.{u} → Prop} {w t z : ZFSet.{u}} (hw : w ∈ x)
        (ht : t ∈ x) (hz : z ∈ x) : ZFSet.pair w (ZFSet.pair t z) ∈
          ZFSet.sep (· ∈ triplesOf P (aleph1In M.carrier) e F R) (ZFSet.prod x (ZFSet.prod x x)) ↔
            ZFSet.pair w t ∈ F ∧ ∃ s ∈ P, ∃ a ∈ aleph1In M.carrier, ∃ D ∈ aleph1In M.carrier,
              CodeOf e s a D t ∧ (∀ z ∈ s, z ∈ a) ∧ R s D z :=
      ZFSet.mem_sep.trans ((and_iff_right (ZFSet.pair_mem_prod.mpr ⟨hw, ZFSet.pair_mem_prod.mpr
        ⟨ht, hz⟩⟩)).trans (mem_triplesOf (mem_aleph1_trans hw hxO) (mem_aleph1_trans ht hxO)
          (mem_aleph1_trans hz hxO)))
    have key₁ {w t z : ZFSet.{u}} := key (R := fun s _ z ↦ z ∈ s) (w := w) (t := t) (z := z)
    have key₂ {w t z : ZFSet.{u}} := key (R := fun _ D z ↦ z = D) (w := w) (t := t) (z := z)
    have key₃ {w t z : ZFSet.{u}} := key (R := fun _ _ z ↦ z = z) (w := w) (t := t) (z := z)
    generalize ZFSet.sep (· ∈ triplesOf P (aleph1In M.carrier) e F fun s _ z ↦ z ∈ s)
      (ZFSet.prod x (ZFSet.prod x x)) = X₁ at h₁ key₁
    generalize ZFSet.sep (· ∈ triplesOf P (aleph1In M.carrier) e F fun _ D z ↦ z = D)
      (ZFSet.prod x (ZFSet.prod x x)) = X₂ at h₂ key₂
    generalize ZFSet.sep (· ∈ triplesOf P (aleph1In M.carrier) e F fun _ _ z ↦ z = z)
      (ZFSet.prod x (ZFSet.prod x x)) = X₃ at h₃ key₃
    clear key
    have hNρ := ground_subset hG hi
    have hxρ := hNρ (TransitiveModel.trans hOM hxO)
    have hbρ := hNρ (TransitiveModel.trans hOM hbO)
    have hδρ : δ ∈ St hG hi := by
      rcases ZFSet.mem_insert_iff.mp hφ.bound with h | h
      · exact h ▸ hT ▸ hNρ hOM
      · exact hNρ (TransitiveModel.trans hOM (hT ▸ h))
    have hsρ := (hlρ.mem hG (inter_sub (hsO hm)) hi).2
    have hsb {z : ZFSet.{u}} (hz : z ∈ b) : z ∈ s ∩ b ↔ z ∈ s :=
      ZFSet.mem_inter.trans (and_iff_left hz)
    let R (q : ZFSet.{u}) : Prop := q ∈ x ∧ q ∈ δ ∧ ∃ w ∈ x, ∃ t ∈ x,
      ZFSet.pair w (ZFSet.pair t w) ∈ X₃ ∧
        ((q ∈ w ∧ (q ∈ s ∩ b ↔ ZFSet.pair w (ZFSet.pair t q) ∉ X₁) ∧
          ∀ z ∈ q, z ∈ s ∩ b ↔ ZFSet.pair w (ZFSet.pair t z) ∈ X₁) ∨
        (ZFSet.pair w (ZFSet.pair t q) ∈ X₂ ∧ (∀ z ∈ w, z ∈ q) ∧
          ∀ z ∈ w, z ∈ s ∩ b ↔ ZFSet.pair w (ZFSet.pair t z) ∈ X₁))
    have hdec {s a D s' a' D' t : ZFSet.{u}} (h : CodeOf e s a D t) (h' : CodeOf e s' a' D' t) :
        s = s' ∧ a = a' ∧ D = D' :=
      let ⟨h₁, h₂⟩ := ZFSet.pair_inj.mp (hR.code_injective _ _ _ h h')
      ⟨h₁, ZFSet.pair_inj.mp h₂⟩
    have hRiff (q : ZFSet.{u}) : Dropping P (aleph1In M.carrier) e F δ x s q ↔ R q := by
      constructor
      · rintro ⟨w, hw, t, ht, hwt, s', hs', a', ha', D', hD', hc', hsa', hqx, hqδ, h⟩
        have hX₁ {z : ZFSet.{u}} (hz : z ∈ x) : ZFSet.pair w (ZFSet.pair t z) ∈ X₁ ↔ z ∈ s' :=
          (key₁ hw ht hz).trans ⟨fun ⟨_, s₂, _, a₂, _, D₂, _, h, _, h'⟩ ↦ (hdec hc' h).1 ▸ h',
            fun h ↦ ⟨hwt, s', hs', a', ha', D', hD', hc', hsa', h⟩⟩
        have hqb := hab q hqx hqδ
        refine ⟨hqx, hqδ, w, hw, t, ht, (key₃ hw ht hw).mpr ⟨hwt, s', hs', a', ha', D', hD', hc',
          hsa', rfl⟩, h.imp (fun ⟨h₁, h₂, h₃⟩ ↦ ⟨h₁, ?_, fun z hz ↦ ?_⟩) fun ⟨h₁, h₂, h₃⟩ ↦
            ⟨(key₂ hw ht hqx).mpr ⟨hwt, s', hs', a', ha', D', hD', hc', hsa', h₁⟩,
              fun z hz ↦ h₁ ▸ h₂ z hz, fun z hz ↦ ?_⟩⟩
        · rw [hsb hqb, hX₁ hqx, h₂]
        · rw [hsb (mem_aleph1In_trans hbO hz hqb), hX₁ (mem_aleph1In_trans hxO hz hqx), h₃ z hz]
        · rw [hsb (mem_aleph1In_trans hbO (h₁ ▸ h₂ z hz) hqb), hX₁ (mem_aleph1In_trans hxO hz hw),
            h₃ z hz]
      · rintro ⟨hqx, hqδ, w, hw, t, ht, h, h'⟩
        obtain ⟨hwt, s', hs', a', ha', D', hD', hc', hsa', -⟩ := (key₃ hw ht hw).mp h
        have hX₁ {z : ZFSet.{u}} (hz : z ∈ x) : ZFSet.pair w (ZFSet.pair t z) ∈ X₁ ↔ z ∈ s' :=
          (key₁ hw ht hz).trans ⟨fun ⟨_, s₂, _, a₂, _, D₂, _, h, _, h'⟩ ↦ (hdec hc' h).1 ▸ h',
            fun h ↦ ⟨hwt, s', hs', a', ha', D', hD', hc', hsa', h⟩⟩
        have hqb := hab q hqx hqδ
        refine ⟨w, hw, t, ht, hwt, s', hs', a', ha', D', hD', hc', hsa', hqx, hqδ,
          h'.imp (fun ⟨h₁, h₂, h₃⟩ ↦ ⟨h₁, ?_, fun z hz ↦ ?_⟩) fun ⟨h₁, h₂, h₃⟩ ↦ ?_⟩
        · rwa [hsb hqb, hX₁ hqx] at h₂
        · have := h₃ z hz
          rwa [hsb (mem_aleph1In_trans hbO hz hqb), hX₁ (mem_aleph1In_trans hxO hz hqx)] at this
        · obtain ⟨-, s₂, -, a₂, -, D₂, -, hc₂, -, rfl⟩ := (key₂ hw ht hqx).mp h₁
          obtain ⟨-, -, rfl⟩ := hdec hc' hc₂
          refine ⟨rfl, h₂, fun z hz ↦ ?_⟩
          have := h₃ z hz
          rwa [hsb (mem_aleph1In_trans hbO (h₂ z hz) hqb), hX₁ (mem_aleph1In_trans hxO hz hw)] at
            this
    obtain ⟨H, hX, -, hbit⟩ := hM.cohen ρ hρ2 (hlρ.mem hG (inter_sub (hsO hm)) hi).1
    have h0 : (∅ : ZFSet.{u}) ∈ cohen (St hG hi) := mem_cohen.mpr ⟨by simp, ZFSet.empty_subset _,
      fun _ h ↦ (ZFSet.notMem_empty _ h).elim⟩
    have h0H : (∅ : ZFSet.{u}) ∈ H := by
      obtain ⟨p, hp⟩ := hX.nonempty
      exact hX.upward p hp ∅ h0 (Filling.pair_mem_pairSep.mpr ⟨hX.subset p hp, h0,
        ZFSet.empty_subset _⟩)
    have hKm {p q : ZFSet.{u}} := Filling.pair_mem_pairSep (a := p) (b := q)
      (A := ({∅} : ZFSet.{u})) (B := b) (R := fun _ q ↦ R q)
    refine splits_of_table hG hM hρ2 hX hbit hbO (fun z hz ↦ (ZFSet.mem_inter.mp hz).2) hlρ
      (K := ZFSet.pairSep (fun _ q ↦ R q) {∅} b) (pairSep_mem (by
        have := hsρ
        unfold R
        generalize s ∩ b = s₀ at *
        tvdef) (singleton_mem (empty_mem _)) hbρ) (fun p q h ↦ ?_) fun q ↦ ?_
    · obtain ⟨hp, hq, -⟩ := hKm.mp h
      obtain rfl := ZFSet.mem_singleton.mp hp
      exact ⟨cohen_eq (M := M) (aleph1_st hG hi) ▸ h0, hq, fun _ _ _ ↦ ZFSet.notMem_empty _⟩
    · rw [hRiff q]
      constructor
      · intro h
        exact ⟨∅, h0H, hKm.mpr ⟨ZFSet.mem_singleton.mpr rfl, hab q h.1 h.2.1, h⟩⟩
      · rintro ⟨p, -, h⟩
        exact (hKm.mp h).2.2
  exact ⟨A₁, H, fun x hx ↦ (hmem (hA₁ hx)).1, h⟩

end TopologyByExample.Forcing.EfimovTree
