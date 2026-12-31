/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.CanjarIteration.Definable
public import TopologyByExample.Forcing.Constructible.Hierarchy
public import TopologyByExample.Forcing.ProperIteration.Coordinate
import TopologyByExample.Forcing.Definability.PureNotions

/-!
# A formula for Shelah's isomorphism condition

There is a formula of set theory which says in every transitive model that a given poset satisfies
the isomorphism condition. The only difficulty is that the condition speaks about elementary
submodels, whose definition quantifies over all formulas. We use the satisfaction relation of a set,
which belongs to each transitive model.

This file was written by Claude (Anthropic's AI model) and Codex (OpenAI's AI model) working
under the direction of David R. MacIver.
-/

@[expose] public section

universe u

namespace TopologyByExample.Forcing.NamedOrder

open TransitiveModel ProperIteration CanjarIteration

/-! ### Elementary submodels -/

/-- The set `S` is the satisfaction relation for the finite sequences `F` of elements of `A`. -/
def SatF (T : Set ZFSet.{u}) (A F S : ZFSet.{u}) : Prop :=
  ∃ w ∈ T, w = ZFSet.omega ∧ IsFinSeqs w A F ∧ ∃ C ∈ T, IsCodedFormulas T w C ∧ IsSatRel w A F C S

/-- The formula for elementary submodels. -/
def ElemF (T : Set ZFSet.{u}) (H K : ZFSet.{u}) : Prop :=
  K ⊆ H ∧ ∃ F ∈ T, ∃ S ∈ T, ∃ F' ∈ T, ∃ S' ∈ T, SatF T K F S ∧ SatF T H F' S' ∧
    ∀ z ∈ S', ∀ s ∈ F, ∀ c ∈ T, z = ZFSet.pair c s → z ∈ S

/-- The formula for the satisfaction relation describes it. -/
theorem satF_iff {T : Set ZFSet.{u}} [TransitiveModel T] {A F S : ZFSet.{u}} :
    SatF T A F S ↔ F = finSeqs A ∧ S = satRel A := by
  have hw : ZFSet.omega.{u} ∈ T := omega_mem
  have hC {C : ZFSet.{u}} : IsCodedFormulas T ZFSet.omega C ↔ C = codedFormulas :=
    isCodedFormulas_iff trans hw (fun _ hx _ hy ↦ upair_mem hx hy) fun _ hx ↦ sUnion_mem hx
  constructor
  · rintro ⟨_, -, rfl, hF, C, -, h, hS⟩
    obtain rfl := hC.mp h
    obtain rfl := isFinSeqs_iff.mp hF
    exact ⟨rfl, isSatRel_iff.mp hS⟩
  · rintro ⟨rfl, rfl⟩
    exact ⟨_, hw, rfl, isFinSeqs_iff.mpr rfl, _, codedFormulas_mem, hC.mpr rfl,
      isSatRel_iff.mpr rfl⟩

/-- The formula for elementary submodels describes them. -/
theorem elemF_iff {T : Set ZFSet.{u}} [TransitiveModel T] {H K : ZFSet.{u}} (hH : H ∈ T)
    (hK : K ∈ T) (h0 : ∅ ∈ K) : ElemF T H K ↔ IsElemSubmodel H K := by
  have hfs {s : ZFSet.{u}} (hKH : K ⊆ H) (hs : s ∈ finSeqs K) : s ∈ finSeqs H := by
    obtain ⟨n, hn, h⟩ := mem_finSeqs.mp hs
    exact mem_finSeqs.mpr ⟨n, hn, fun p hp ↦ by
      obtain ⟨a, ha, b, hb, rfl⟩ := ZFSet.mem_prod.mp (h.1 hp)
      exact ZFSet.pair_mem_prod.mpr ⟨ha, hKH hb⟩, h.2⟩
  constructor
  · rintro ⟨hKH, F, -, S, -, F', -, S', -, h, h', he⟩
    obtain ⟨rfl, rfl⟩ := satF_iff.mp h
    obtain ⟨rfl, rfl⟩ := satF_iff.mp h'
    have hd (φ : ZFFormula) (ρ : ℕ → ZFSet.{u}) (hρ : ∀ i, ρ i ∈ K)
        (hr : Realize {z | z ∈ H} φ ρ) : Realize {z | z ∈ K} φ ρ := by
      obtain ⟨s, hs, hsρ⟩ := exists_finSeq_of_list ((List.range φ.freeBound).map ρ)
        (fun x hx ↦ by obtain ⟨i, -, rfl⟩ := List.mem_map.mp hx; exact hρ i)
      have hag (i) (hi : i < φ.freeBound) : envOfFinSeq s i = ρ i := by
        rw [hsρ]
        simp [hi]
      have h1 := (pair_mem_satRel (φ := φ) (hfs hKH hs)).mpr
        ((realize_congr hag).mpr hr)
      have h2 := he _ h1 s hs _ (trans (codedFormulas_mem (M := T))
        (codeFormula_mem_codedFormulas φ)) rfl
      exact (realize_congr hag).mp ((pair_mem_satRel hs).mp h2)
    refine ⟨hKH, fun φ ρ hρ ↦ ⟨fun h ↦ ?_, hd φ ρ hρ⟩⟩
    by_contra hn
    exact hd (.not φ) ρ hρ hn h
  · rintro ⟨hKH, h⟩
    refine ⟨hKH, _, finSeqs_mem_of_mem hK, _, satRel_mem hK, _, finSeqs_mem_of_mem hH, _,
      satRel_mem hH, satF_iff.mpr ⟨rfl, rfl⟩, satF_iff.mpr ⟨rfl, rfl⟩, ?_⟩
    rintro z hz s hs c - rfl
    obtain ⟨c', -, s', hs', hp, φ, rfl, hr⟩ := ZFSet.mem_pairSep.mp hz
    obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hp
    have hρ (i) : envOfFinSeq s i ∈ K := by
      obtain ⟨n, hn, hf⟩ := mem_finSeqs.mp hs
      unfold envOfFinSeq
      split_ifs with hi
      · exact apply_mem_codomain hf (dom_eq_of_isFunc hf ▸ hi)
      · exact h0
    exact (pair_mem_satRel hs).mpr ((h φ _ hρ).mpr hr)

/-- The formula for the satisfaction relation is uniform. -/
theorem pure_satF (A F S : ℕ) :
    PureFormula fun T (ρ : ℕ → ZFSet.{u}) ↦ SatF T (ρ A) (ρ F) (ρ S) := by
  unfold SatF
  refine pure_ex (.and (PureDelta0.isOmega 0).toPureFormula (.and
    (pureDelta0_isFinSeqs 0 (A + 1) (F + 1)).toPureFormula (pure_ex (.and
      (pureFormula_isCodedFormulas 1 0)
        (pureDelta0_isSatRel 1 (A + 2) (F + 2) 0 (S + 2)).toPureFormula))))

/-- The formula for elementary submodels is uniform. -/
theorem pure_elemF (H K : ℕ) : PureFormula fun T (ρ : ℕ → ZFSet.{u}) ↦ ElemF T (ρ H) (ρ K) := by
  unfold ElemF
  refine .and (PureDelta0.subset K H).toPureFormula (pure_ex (pure_ex (pure_ex (pure_ex
    (.and (pure_satF (K + 4) 3 2) (.and (pure_satF (H + 4) 1 0) (pure_ball 0 (pure_ball 4
      (pure_all (.imp (PureDelta0.isPair 0 1 2).toPureFormula
        (PureDelta0.mem 2 5).toPureFormula))))))))))

/-! ### Cardinals and hereditarily small sets -/

/-- The formula for regular cardinals above `ω₁`. The variable `w` is `ω`. -/
def RegularF (T : Set ZFSet.{u}) (w θ : ZFSet.{u}) : Prop :=
  (ZFSet.IsOrdinal θ ∧ ∀ α ∈ θ, ¬HasInjectionIn T θ α) ∧ w ⊆ θ ∧
    (∀ α ∈ θ, ∀ f ∈ T, ZFSet.IsFunc α θ f → ∃ β ∈ θ, ∀ ξ ∈ α, ∃ y ∈ β, ZFSet.pair ξ y ∈ f) ∧
      ∃ o ∈ θ, ¬HasInjectionIn T o w

theorem regularF_iff {T : Set ZFSet.{u}} [TransitiveModel T] {θ : ZFSet.{u}} :
    RegularF T ZFSet.omega θ ↔ IsRegularCardinalIn T θ ∧ aleph1In T ∈ θ := by
  have hf {α f β : ZFSet.{u}} (hf : ZFSet.IsFunc α θ f) :
      (∀ ξ ∈ α, ∃ y ∈ β, ZFSet.pair ξ y ∈ f) ↔ ∀ ξ ∈ α, apply f ξ ∈ β := by
    refine forall₂_congr fun ξ hξ ↦ ⟨fun ⟨y, hy, h⟩ ↦ ?_, fun h ↦ ⟨_, h, ?_⟩⟩
    · rwa [apply_eq_of_mem (isFunction_of_isFunc hf) h]
    · exact pair_apply_mem (isFunction_of_isFunc hf) ((dom_eq_of_isFunc hf).symm ▸ hξ)
  constructor
  · rintro ⟨h1, h2, h3, o, ho, h4⟩
    refine ⟨⟨h1, h2, fun α hα f hfT h ↦ ?_⟩, ?_⟩
    · obtain ⟨β, hβ, h'⟩ := h3 α hα f hfT h
      exact ⟨β, hβ, (hf h).mp h'⟩
    · have hoo := h1.1.mem ho
      rcases hoo.mem_trichotomous (isOrdinal_aleph1In (M := T)) with h | h | h
      · exact (h4 (isCountableIn_of_mem_aleph1In h)).elim
      · exact h ▸ ho
      · exact h1.1.isTransitive.mem_trans h ho
  · rintro ⟨⟨h1, h2, h3⟩, h4⟩
    refine ⟨h1, h2, fun α hα f hfT h ↦ ?_, _, h4, not_isCountableIn_aleph1In⟩
    obtain ⟨β, hβ, h'⟩ := h3 α hα f hfT h
    exact ⟨β, hβ, (hf h).mpr h'⟩

/-- The formula for regular cardinals is uniform. -/
theorem pure_regularF (w θ : ℕ) :
    PureFormula fun T (ρ : ℕ → ZFSet.{u}) ↦ RegularF T (ρ w) (ρ θ) := by
  unfold RegularF
  refine .and (.and (PureDelta0.isOrdinal θ).toPureFormula (pure_ball θ
    (PureFormula.hasInjectionIn (θ + 1) 0).not)) (.and (PureDelta0.subset w θ).toPureFormula
      (.and (pure_ball θ (pure_all (.imp (PureDelta0.isFunc 1 (θ + 2) 0).toPureFormula ?_)))
        (pure_bex θ (PureFormula.hasInjectionIn 0 (w + 1)).not)))
  pure_terms

/-- The formula for the set of all sets which are hereditarily smaller than `θ`. -/
def HeredF (T : Set ZFSet.{u}) (θ H : ZFSet.{u}) : Prop :=
  ∀ x ∈ T, x ∈ H ↔ ∃ t ∈ T, (∀ y ∈ t, y ⊆ t) ∧ x ⊆ t ∧ ∃ κ ∈ θ, HasInjectionIn T t κ

theorem heredF_iff {T : Set ZFSet.{u}} [TransitiveModel T] {θ H : ZFSet.{u}} (hθ : θ ∈ T)
    (hr : IsRegularCardinalIn T θ) (hH : H ∈ T) : HeredF T θ H ↔ H = heredCardLtIn T θ := by
  have hm {x : ZFSet.{u}} (hx : x ∈ T) : x ∈ heredCardLtIn T θ ↔
      ∃ t ∈ T, (∀ y ∈ t, y ⊆ t) ∧ x ⊆ t ∧ ∃ κ ∈ θ, HasInjectionIn T t κ := by
    rw [mem_heredCardLtIn hθ hr.1]
    constructor
    · rintro ⟨-, κ, hκ, h⟩
      exact ⟨tc x, tc_mem hx, fun y hy ↦ isTransitive_tc x y hy, subset_tc x, κ, hκ, h⟩
    · rintro ⟨t, ht, htt, hxt, κ, hκ, h⟩
      exact ⟨hx, κ, hκ, hasInjectionIn_trans (tc_mem hx) ht (trans hθ hκ)
        (hasInjectionIn_of_subset (tc_mem hx) (tc_subset_of_isTransitive hxt htt)) h⟩
  constructor
  · intro h
    ext x
    exact ⟨fun hx ↦ (hm (trans hH hx)).mpr ((h x (trans hH hx)).mp hx), fun hx ↦
      have hx' := trans (heredCardLtIn_mem hθ) hx
      (h x hx').mpr ((hm hx').mp hx)⟩
  · rintro rfl x hx
    exact hm hx

theorem pure_heredF (θ H : ℕ) :
    PureFormula fun T (ρ : ℕ → ZFSet.{u}) ↦ HeredF T (ρ θ) (ρ H) := by
  unfold HeredF
  refine pure_all ((PureDelta0.mem 0 (H + 1)).toPureFormula.iff (pure_ex (.and ?_ (.and ?_
    (pure_bex (θ + 2) (PureFormula.hasInjectionIn 1 0))))))
  · pure_terms
  · pure_terms

/-! ### The isomorphism condition -/

/-- The formula for isomorphisms of the membership relation. -/
def IsoF (K₁ K₂ h : ZFSet.{u}) : Prop :=
  IsInjection K₁ K₂ h ∧ (∀ y ∈ K₂, ∃ x ∈ K₁, ZFSet.pair x y ∈ h) ∧
    ∀ x ∈ K₁, ∀ y ∈ K₁, ∀ x' ∈ K₂, ∀ y' ∈ K₂, ZFSet.pair x x' ∈ h → ZFSet.pair y y' ∈ h →
      (x ∈ y ↔ x' ∈ y')

/-- The formula for the existence of generic conditions which move the generic filter. -/
def MovesF (P le K₁ K₂ h : ZFSet.{u}) : Prop :=
  ∀ p ∈ P, p ∈ K₁ → ∃ q ∈ P, ZFSet.pair q p ∈ le ∧
    (∀ D ∈ K₁, D ⊆ P → (∀ r ∈ P, ∃ d ∈ D, ZFSet.pair d r ∈ le) → ∀ r ∈ P, ZFSet.pair r q ∈ le →
      ∃ d ∈ D, d ∈ K₁ ∧ ∃ v ∈ P, ZFSet.pair v r ∈ le ∧ ZFSet.pair v d ∈ le) ∧
    ∀ a ∈ K₁, a ∈ P → ∀ b ∈ K₂, ZFSet.pair a b ∈ h → ∀ v ∈ P, ZFSet.pair v q ∈ le →
      ZFSet.pair v a ∈ le → ZFSet.pair v b ∈ le

/-- Quantification over isomorphisms of nonempty countable elementary submodels. -/
def ForIsoF (T : Set ZFSet.{u}) (R : ZFSet.{u} → ZFSet.{u} → ZFSet.{u} → ZFSet.{u} → Prop) :
    Prop :=
  ∀ w ∈ T, w = ZFSet.omega → ∀ θ ∈ T, ∀ H ∈ T, ∀ K₁ ∈ T, ∀ K₂ ∈ T, ∀ h ∈ T,
    RegularF T w θ → HeredF T θ H → ((∃ e ∈ K₁, e = ∅) ∧ ∃ e ∈ K₂, e = ∅) →
      (ElemF T H K₁ ∧ HasInjectionIn T K₁ w) → (ElemF T H K₂ ∧ HasInjectionIn T K₂ w) →
        IsoF K₁ K₂ h → R H K₁ K₂ h

/-- The formula at a single isomorphism. -/
def PicForF (T : Set ZFSet.{u}) (P le H K₁ K₂ h : ZFSet.{u}) : Prop :=
  (∃ s ∈ H, ∀ z ∈ T, z ∈ s ↔ z ⊆ P) → (P ∈ K₁ ∧ le ∈ K₁) →
    (ZFSet.pair P P ∈ h ∧ ZFSet.pair le le ∈ h) → MovesF P le K₁ K₂ h

/-- **The formula for the isomorphism condition.** -/
def PicF (T : Set ZFSet.{u}) (P le : ZFSet.{u}) : Prop :=
  ForIsoF T (PicForF T P le)

/-- Quantifying over isomorphisms preserves uniformity. -/
theorem pure_forIsoF
    {R : Set ZFSet.{u} → (ℕ → ZFSet.{u}) → ZFSet.{u} → ZFSet.{u} → ZFSet.{u} → ZFSet.{u} → Prop}
    (hR : PureFormula fun T ρ ↦ R T (fun i ↦ ρ (i + 6)) (ρ 3) (ρ 2) (ρ 1) (ρ 0)) :
    PureFormula fun T ρ ↦ ForIsoF T (R T ρ) := by
  unfold ForIsoF
  refine pure_all (.imp (PureDelta0.isOmega 0).toPureFormula ?_)
  refine pure_all (pure_all (pure_all (pure_all (pure_all ?_))))
  refine .imp (pure_regularF 5 4) (.imp (pure_heredF 4 3) (.imp ?_ ?_))
  · pure_terms
  refine .imp (.and (pure_elemF 3 2) (PureFormula.hasInjectionIn 2 5)) ?_
  refine .imp (.and (pure_elemF 3 1) (PureFormula.hasInjectionIn 1 5)) (.imp ?_ hR)
  unfold IsoF
  refine .and (PureDelta0.isInjection 2 1 0).toPureFormula (.and ?_ ?_)
  · pure_terms
  · exact pure_ball 2 (pure_ball 3 (pure_ball 3 (pure_ball 4 (.imp
      (PureDelta0.pair_mem 3 1 4).toPureFormula (.imp (PureDelta0.pair_mem 2 0 4).toPureFormula
        ((PureDelta0.mem 3 2).toPureFormula.iff (PureDelta0.mem 1 0).toPureFormula))))))

/-- The formula for a fixed isomorphism is uniform. -/
theorem pure_picForF (P le : ℕ) :
    PureFormula fun T (ρ : ℕ → ZFSet.{u}) ↦ PicForF T (ρ P) (ρ le) (ρ 3) (ρ 2) (ρ 1) (ρ 0) := by
  unfold PicForF
  refine .imp ?_ (.imp ?_ (.imp ?_ ?_))
  · exact pure_bex 3 (pure_all ((PureDelta0.mem 0 1).toPureFormula.iff
      (PureDelta0.subset 0 (P + 2)).toPureFormula))
  · pure_terms
  · pure_terms
  · unfold MovesF
    pure_terms

/-- The formula for the isomorphism condition is uniform. -/
theorem pure_picF (P le : ℕ) : PureFormula fun T (ρ : ℕ → ZFSet.{u}) ↦ PicF T (ρ P) (ρ le) :=
  pure_forIsoF (R := fun T ρ ↦ PicForF T (ρ P) (ρ le)) (pure_picForF (P + 6) (le + 6))

/-- The formula for isomorphisms describes them. -/
theorem isoF_iff {K₁ K₂ h : ZFSet.{u}} : IsoF K₁ K₂ h ↔ IsMemIso K₁ K₂ h := by
  unfold IsoF IsMemIso IsBijection IsSurjection
  constructor
  · rintro ⟨h1, h2, h3⟩
    have hp {x : ZFSet.{u}} (hx : x ∈ K₁) : ZFSet.pair x (apply h x) ∈ h :=
      pair_apply_mem (isFunction_of_isFunc h1.1) ((dom_eq_of_isFunc h1.1).symm ▸ hx)
    exact ⟨⟨h1, h1.1, h2⟩, fun x hx y hy ↦ h3 x hx y hy _ (apply_mem_codomain h1.1 hx) _
      (apply_mem_codomain h1.1 hy) (hp hx) (hp hy)⟩
  · rintro ⟨⟨h1, -, h2⟩, h3⟩
    refine ⟨h1, h2, fun x hx y hy x' _ y' _ hxx hyy ↦ ?_⟩
    have := h3 x hx y hy
    rwa [apply_eq_of_mem (isFunction_of_isFunc h1.1) hxx,
      apply_eq_of_mem (isFunction_of_isFunc h1.1) hyy] at this

/-- The meaning of the last formula. -/
theorem movesF_iff {T : Set ZFSet.{u}} [TransitiveModel T] (Q : ForcingPoset T)
    {K₁ K₂ h : ZFSet.{u}} (hi : IsMemIso K₁ K₂ h) : MovesF Q.P Q.le K₁ K₂ h ↔
      ∀ p ∈ Q.P, p ∈ K₁ → ∃ q, Q.Le q p ∧ IsNGenericIn T Q K₁ q ∧ Moves Q K₁ h q := by
  have hf := isFunction_of_isFunc hi.1.1.1
  refine forall₂_congr fun p _ ↦ imp_congr_right fun _ ↦ exists_congr fun q ↦ ?_
  constructor
  · rintro ⟨hq, hqp, h1, h2⟩
    refine ⟨hqp, ⟨hq, fun D hD hs hd r hr ↦ ?_⟩, fun a ha haP v hvq hva ↦ ?_⟩
    · obtain ⟨d, hdD, hdK, v, -, hvr, hvd⟩ := h1 D hD hs hd r hr.mem_left hr
      exact ⟨d, ZFSet.mem_inter.mpr ⟨hdD, hdK⟩, v, ForcingPoset.Le.mem_left hvr, hvr, hvd⟩
    · exact h2 a ha haP _ (apply_mem_codomain hi.1.1.1 ha)
        (pair_apply_mem hf ((dom_eq_of_isFunc hi.1.1.1).symm ▸ ha)) v hvq.mem_left hvq hva
  · rintro ⟨hqp, ⟨hq, h1⟩, h2⟩
    refine ⟨hq, hqp, fun D hD hs hd r _ hr ↦ ?_, fun a ha haP b _ hab v _ hvq hva ↦ ?_⟩
    · obtain ⟨d, hd, v, -, hvr, hvd⟩ := h1 D hD hs hd r hr
      obtain ⟨hdD, hdK⟩ := ZFSet.mem_inter.mp hd
      exact ⟨d, hdD, hdK, v, hvr.mem_left, hvr, hvd⟩
    · rw [← apply_eq_of_mem hf hab]
      exact h2 a ha haP v hvq hva

variable {T : Set ZFSet.{u}} [TransitiveModel T]
  {R : ZFSet.{u} → ZFSet.{u} → ZFSet.{u} → ZFSet.{u} → Prop}

/-- Apply a uniform assertion to any isomorphism with nonempty domain. -/
theorem ForIsoF.apply (h : ForIsoF T R) {θ K₁ K₂ i x : ZFSet.{u}} (hi : IsoPair T θ K₁ K₂ i)
    (hx : x ∈ K₁) : R (heredCardLtIn T θ) K₁ K₂ i := by
  have hHT := heredCardLtIn_mem hi.mem
  have h1 := elemSubmodel_empty_mem hi.mem hi.regular hi.omega hi.left.2.2 ⟨_, hx⟩
  have h2 := elemSubmodel_empty_mem hi.mem hi.regular hi.omega hi.right.2.2 ⟨_, hi.image hx⟩
  exact h _ omega_mem rfl θ hi.mem _ hHT K₁ hi.left.1 K₂ hi.right.1 i hi.map_mem
    (regularF_iff.mpr ⟨hi.regular, hi.large⟩) ((heredF_iff hi.mem hi.regular hHT).mpr rfl)
    ⟨⟨_, h1, rfl⟩, _, h2, rfl⟩ ⟨(elemF_iff hHT hi.left.1 h1).mpr hi.left.2.2, hi.left.2.1⟩
    ⟨(elemF_iff hHT hi.right.1 h2).mpr hi.right.2.2, hi.right.2.1⟩ (isoF_iff.mpr hi.iso)

/-- Prove a uniform assertion by considering an arbitrary isomorphic pair. -/
theorem ForIsoF.of_iso (h : ∀ θ K₁ K₂ i, IsoPair T θ K₁ K₂ i →
    R (heredCardLtIn T θ) K₁ K₂ i) : ForIsoF T R := by
  rintro _ - rfl θ hθ H hH K₁ hK₁ K₂ hK₂ i hi hr hH' ⟨⟨_, h1, rfl⟩, _, h2, rfl⟩ ⟨h3, h3'⟩
    ⟨h4, h4'⟩ h5
  obtain ⟨hr, hl⟩ := regularF_iff.mp hr
  obtain rfl := (heredF_iff hθ hr hH).mp hH'
  exact h θ K₁ K₂ i ⟨hθ, hr, hl, ⟨hK₁, h3', (elemF_iff hH hK₁ h1).mp h3⟩,
    ⟨hK₂, h4', (elemF_iff hH hK₂ h2).mp h4⟩, hi, isoF_iff.mp h5⟩

/-- The formula at a fixed pair is exactly `PicFor`. -/
theorem picForF_iff (Q : ForcingPoset T) {θ K₁ K₂ i : ZFSet.{u}} (hi : IsoPair T θ K₁ K₂ i) :
    PicForF T Q.P Q.le (heredCardLtIn T θ) K₁ K₂ i ↔ PicFor Q θ K₁ i := by
  have hpow {s : ZFSet.{u}} (hs : s ∈ T) :
      (∀ z ∈ T, z ∈ s ↔ z ⊆ Q.P) ↔ s = powersetIn T Q.P := by
    constructor
    · intro h
      ext z
      rw [mem_powersetIn Q.P_mem]
      exact ⟨fun hz ↦ ⟨trans hs hz, (h z (trans hs hz)).mp hz⟩, fun hz ↦ (h z hz.1).mpr hz.2⟩
    · rintro rfl z hz
      rw [mem_powersetIn Q.P_mem]
      exact ⟨fun h ↦ h.2, fun h ↦ ⟨hz, h⟩⟩
  constructor
  · intro h hs hP hl hiP hil
    have hdom {x : ZFSet.{u}} (hx : x ∈ K₁) : ZFSet.pair x (apply i x) ∈ i :=
      pair_apply_mem (isFunction_of_isFunc hi.iso.1.1.1)
        ((dom_eq_of_isFunc hi.iso.1.1.1).symm ▸ hx)
    refine (movesF_iff Q hi.iso).mp (h ⟨_, hs, (hpow (powersetIn_mem Q.P_mem)).mpr rfl⟩
      ⟨hP, hl⟩ ⟨?_, ?_⟩)
    · exact hiP ▸ hiP.symm ▸ hdom hP
    · exact hil ▸ hil.symm ▸ hdom hl
  · rintro h ⟨s, hs, hsP⟩ ⟨h6, h6'⟩ ⟨h7, h7'⟩
    have hf := isFunction_of_isFunc hi.iso.1.1.1
    exact (movesF_iff Q hi.iso).mpr (h ((hpow (trans (heredCardLtIn_mem hi.mem) hs)).mp hsP ▸ hs)
      h6 h6' (apply_eq_of_mem hf h7) (apply_eq_of_mem hf h7'))

/-- **The formula for the isomorphism condition describes it.** -/
theorem picF_iff (Q : ForcingPoset T) : PicF T Q.P Q.le ↔ IsPicIn T Q :=
  ⟨fun h _ _ _ _ hi hs hP ↦ (picForF_iff Q hi).mp (ForIsoF.apply h hi hP) hs hP,
    fun h ↦ ForIsoF.of_iso fun θ K₁ K₂ i hi ↦ (picForF_iff Q hi).mpr (h θ K₁ K₂ i hi)⟩

end TopologyByExample.Forcing.NamedOrder
