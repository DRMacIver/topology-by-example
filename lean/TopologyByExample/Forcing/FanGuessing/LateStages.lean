/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.DiamondModels.Iteration
import all TopologyByExample.Forcing.ConvergenceModels.StageReflect
import TopologyByExample.Forcing.Examples.OCADefs
import TopologyByExample.Forcing.PartitionForcing.Definability
import TopologyByExample.Forcing.QSetIteration.Truth

/-!
# A sequence of late stages

Consider a countable support iteration of length `ω₂` over a model of CH whose iterands satisfy the
isomorphism condition. If each stage has a later stage with an increasing property which is
definable in the last model, then the ground model contains a sequence of `ω₁` stages which grows so
fast that each of its members is later than the stage which belongs to the supremum of the earlier
members. The proof uses the chain condition: the ground model knows `ℵ₁` candidates for each stage.

We apply this to families of countable subsets of a ground set with `ℵ₁` elements. For the sequence
`e` and each `δ`, if a member `x` of the family belongs to the stage of the supremum of the
coordinates before `e(δ)`, then a condition with support in `e(δ)` puts `x` into the family. Thus
`x` remains in the family if we change the generic filter only from `e(δ)` on.

The arguments for these conditions are adapted from `StageReflect`, which follows the arguments for
the Laver iteration written by Codex (OpenAI's AI model) under the direction of David R. MacIver.

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver.
-/

public section

universe u

namespace TopologyByExample.Forcing.Capturing

open TransitiveModel StageReflect ProperIteration MillerReflect DiamondModels PureDelta0

variable {M : CTM.{u}} {S : CSIterSpec M (aleph2In M.carrier)} {G : Set ZFSet.{u}}

/-- The set `z` is a pair `(ρ, β)` in `σ` for the least possible `β`. -/
private def Least (z σ : ZFSet.{u}) : Prop :=
  z ∈ σ ∧ ∃ t ∈ z, ∃ ρ ∈ t, ∃ s ∈ z, ∃ β ∈ s, z = ZFSet.pair ρ β ∧
    ∀ β' ∈ β, ¬ ZFSet.pair ρ β' ∈ σ

private theorem least_def (z σ : ℕ) :
    PureDelta0 (fun ρ : ℕ → ZFSet.{u} ↦ Least (ρ z) (ρ σ)) :=
  (mem z σ).and (bex z (bex 0 (bex (z + 2) (bex 0 ((isPair 2 0 (z + 4)).and
    (ball 0 (pair_mem 3 0 (σ + 5)).not))))))

private theorem least_iff {ρ β σ : ZFSet.{u}} : Least (ZFSet.pair ρ β) σ ↔
    ZFSet.pair ρ β ∈ σ ∧ ∀ β' ∈ β, ¬ ZFSet.pair ρ β' ∈ σ := by
  refine and_congr_right fun _ ↦ ⟨?_, fun h ↦ ?_⟩
  · rintro ⟨-, -, ρ', -, -, -, β', -, he, h⟩
    obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp he
    exact h
  · refine ⟨{ρ}, by simp [ZFSet.pair], ρ, by simp, {ρ, β}, by simp [ZFSet.pair], β, by simp,
      rfl, h⟩

/-- **A fast sequence of stages in the ground model.** -/
theorem exists_fast (hG : IsGeneric (full S) G) (hAll : AllPic S) (hCH : CHIn M.carrier)
    {H : ZFSet.{u} → ZFSet.{u} → Prop} (hH : Definable2 (finalModel hG).carrier H)
    (hex : ∀ ρ ∈ aleph2In M.carrier, ∃ β ∈ aleph2In M.carrier, H ρ β) :
    ∃ e ∈ M.carrier, IsInjection (aleph1In M.carrier) (aleph2In M.carrier) e ∧
      ∀ δ γ, ZFSet.pair δ γ ∈ e → ∃ ρ ∈ γ, (∀ d ∈ δ, ∀ c, ZFSet.pair d c ∈ e → c ∈ ρ) ∧
        ∃ β ∈ γ, H ρ β := by
  let κ := aleph2In M.carrier
  have hκ : κ ∈ M.carrier := aleph2In_mem
  have h1 : aleph1In M.carrier ∈ M.carrier := aleph1In_mem
  have hκo : ZFSet.IsOrdinal κ := isOrdinal_aleph2In
  have hκκ := prod_mem hκ hκ
  have hPM := (full S).P_mem
  have hsub := ground_subset hG
  have hreg : IsRegularCardinalIn M.carrier κ :=
    (isRegularCardinalIn_cardSuccIn aleph1In_mem isCardinalIn_aleph1In
      (omega_subset_alephNatIn 1)).1
  have h12 : aleph1In M.carrier ∈ κ := aleph1In_mem_aleph2In
  -- A name for the relation.
  obtain ⟨σ, hσ, hσn, hσv⟩ : ZFSet.pairSep H κ κ ∈ (finalModel hG).carrier :=
    pairSep_mem hH (hsub hκ) (hsub hκ)
  obtain ⟨E, hE, hEf, hEt⟩ := exists_forcing_relation M (full S) (names := [σ]) (consts := [])
    (least_def 0 2).toPureFormula hκκ (by simpa using ⟨hσ, hσn⟩) (by simp)
  have hEf' {p ρ β : ZFSet.{u}} (h : ZFSet.pair p (ZFSet.pair ρ β) ∈ E) :
      p ∈ (full S).P ∧ ρ ∈ κ ∧ β ∈ κ ∧ ∀ A, IsGeneric (full S) A → p ∈ A →
        Least (ZFSet.pair ρ β) (val A σ) := by
    obtain ⟨hp, hz, h⟩ := (hEf _ _).mp h
    exact ⟨hp, (ZFSet.pair_mem_prod.mp hz).1, (ZFSet.pair_mem_prod.mp hz).2, h⟩
  -- The candidates for a stage are bounded.
  let R (ρ β : ZFSet.{u}) := ∃ p ∈ (full S).P, ZFSet.pair p (ZFSet.pair ρ β) ∈ E
  have hbound (ρ : ZFSet.{u}) (hρ : ρ ∈ κ) : ∃ b ∈ κ, ∀ β ∈ κ, R ρ β → β ∈ b := by
    have hρM := trans hκ hρ
    let X := ZFSet.sep (R ρ) κ
    have hX : X ∈ M.carrier := sep_mem_of_definable (by unfold R; zfdef) hκ
    have hXi : HasInjectionIn M.carrier X (aleph1In M.carrier) := by
      refine Singular.bound_by_cc (full S) (hAll.aleph2CC hCH) hX
        (R := fun β p ↦ ZFSet.pair p (ZFSet.pair ρ β) ∈ E) (by zfdef)
        (fun β hβ ↦ (ZFSet.mem_sep.mp hβ).2) fun β hβ β' hβ' p _ q _ h h' ⟨r, hr, hrp, hrq⟩ ↦ ?_
      obtain ⟨A, hA, hrA⟩ := exists_generic M (full S) hr
      obtain ⟨hp, -, hb, h⟩ := hEf' h
      obtain ⟨hq, -, hb', h'⟩ := hEf' h'
      obtain ⟨h2, h3⟩ := least_iff.mp (h A hA (hA.upward hrA hp hrp))
      obtain ⟨h4, h5⟩ := least_iff.mp (h' A hA (hA.upward hrA hq hrq))
      rcases (hκo.mem hb).mem_trichotomous (hκo.mem hb') with hl | hl | hl
      exacts [(h5 _ hl h2).elim, hl, (h3 _ hl h4).elim]
    obtain ⟨b, hb, h⟩ := regular_bound hκ hreg h12 hX hXi (P := fun x y ↦ x = y) (by zfdef)
      fun x hx ↦ ⟨x, (ZFSet.mem_sep.mp hx).1, rfl⟩
    refine ⟨b, hb, fun β hβ hR ↦ ?_⟩
    obtain ⟨y, hy, rfl⟩ := h β (ZFSet.mem_sep.mpr ⟨hβ, hR⟩)
    exact hy
  -- The recursion.
  let Step (δ r y : ZFSet.{u}) := ∃ ρ ∈ y, (∀ d ∈ δ, ∀ c ∈ κ, ZFSet.pair d c ∈ r → c ∈ ρ) ∧
    ∀ β ∈ κ, R ρ β → β ∈ y
  have h0 : (∅ : ZFSet.{u}) ∈ κ := hκo.isTransitive _ h12 (isOrdinal_aleph1In.isTransitive _
    omega_mem_aleph1In ZFSet.omega_zero)
  obtain ⟨e, he, hs⟩ := exists_ord_seq_of_step h1 isOrdinal_aleph1In hκ h0
    (Step := Step) (by unfold Step R; zfdef) fun δ hδ r hr hrf _ ↦ by
      have hδM := trans h1 hδ
      obtain ⟨ρ, hρ, h⟩ := regular_bound hκ hreg h12 hδM
        (hasInjectionIn_of_subset hδM (isOrdinal_aleph1In.isTransitive _ hδ))
        (P := fun d c ↦ ZFSet.pair d c ∈ r) (by zfdef) fun d hd ↦ by
          obtain ⟨c, hc, -⟩ := hrf.2 d hd
          exact ⟨c, (ZFSet.pair_mem_prod.mp (hrf.1 hc)).2, hc⟩
      obtain ⟨b, hb, hbR⟩ := hbound ρ hρ
      have hr' : ∀ d ∈ δ, ∀ c ∈ κ, ZFSet.pair d c ∈ r → c ∈ ρ := fun d hd c _ hc ↦ by
        obtain ⟨c', hc', h'⟩ := h d hd
        obtain rfl := (hrf.2 d hd).unique hc h'
        exact hc'
      have hbo := hκo.mem hb
      rcases hbo.mem_trichotomous (hκo.mem hρ) with hl | hl | hl
      · exact ⟨insert ρ ρ, isLimitOrdinal_aleph2In.2.2 ρ hρ, ρ, ZFSet.mem_insert _ _, hr',
          fun β hβ hR ↦ ZFSet.mem_insert_of_mem _
            ((hκo.mem hρ).isTransitive _ hl (hbR β hβ hR))⟩
      · exact ⟨insert ρ ρ, isLimitOrdinal_aleph2In.2.2 ρ hρ, ρ, ZFSet.mem_insert _ _, hr',
          fun β hβ hR ↦ ZFSet.mem_insert_of_mem _ (hl ▸ hbR β hβ hR)⟩
      · exact ⟨b, hb, ρ, hl, hr', hbR⟩
  obtain ⟨heM, hef⟩ := (mem_funsIn h1 hκ).mp he
  have hefn := isFunction_of_isFunc hef
  have hval {δ γ : ZFSet.{u}} (h : ZFSet.pair δ γ ∈ e) : ∃ ρ ∈ γ,
      (∀ d ∈ δ, ∀ c, ZFSet.pair d c ∈ e → c ∈ ρ) ∧ ∀ β ∈ κ, R ρ β → β ∈ γ := by
    obtain ⟨hδ, hγ⟩ := ZFSet.pair_mem_prod.mp (hef.1 h)
    obtain ⟨ρ, hρ, h2, h3⟩ := hs δ hδ
    rw [apply_eq_of_mem hefn h] at hρ h3
    exact ⟨ρ, hρ, fun d hd c hc ↦ h2 d hd c (ZFSet.pair_mem_prod.mp (hef.1 hc)).2
      (pair_mem_restrict.mpr ⟨hc, hd⟩), h3⟩
  refine ⟨e, heM, ⟨hef, fun δ hδ δ' hδ' γ hγ h h' ↦ ?_⟩, fun δ γ h ↦ ?_⟩
  · have key {d d' : ZFSet.{u}} (hd : ZFSet.pair d γ ∈ e) (hd' : ZFSet.pair d' γ ∈ e) :
        d ∉ d' := fun hdd ↦ by
      obtain ⟨ρ, hρ, h2, -⟩ := hval hd'
      exact ZFSet.mem_asymm (h2 d hdd γ hd) hρ
    rcases (isOrdinal_aleph1In.mem hδ).mem_trichotomous (isOrdinal_aleph1In.mem hδ') with
      hl | hl | hl
    exacts [(key h h' hl).elim, hl, (key h' h hl).elim]
  · obtain ⟨ρ, hρ, h2, h3⟩ := hval h
    have hγ := (ZFSet.pair_mem_prod.mp (hef.1 h)).2
    have hρκ := hκo.isTransitive _ hγ hρ
    refine ⟨ρ, hρ, h2, ?_⟩
    -- The least stage with the property.
    obtain ⟨β, hβ, hβm⟩ := ZFSet.regularity (ZFSet.sep (H ρ) κ) (by
      obtain ⟨β, hβ, h⟩ := hex ρ hρκ
      exact fun h' ↦ ZFSet.notMem_empty β (h' ▸ ZFSet.mem_sep.mpr ⟨hβ, h⟩))
    obtain ⟨hβκ, hβH⟩ := ZFSet.mem_sep.mp hβ
    have hpair {ρ β : ZFSet.{u}} : ZFSet.pair ρ β ∈ val G σ ↔ ρ ∈ κ ∧ β ∈ κ ∧ H ρ β := by
      rw [hσv, ZFSet.mem_pairSep]
      constructor
      · rintro ⟨a, ha, b, hb, h, hH⟩
        obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp h
        exact ⟨ha, hb, hH⟩
      · exact fun ⟨ha, hb, hH⟩ ↦ ⟨ρ, ha, β, hb, rfl, hH⟩
    obtain ⟨p, hp, hpE⟩ := (hEt G hG (ZFSet.pair ρ β) (ZFSet.pair_mem_prod.mpr ⟨hρκ, hβκ⟩)).mp
      (least_iff.mpr ⟨hpair.mpr ⟨hρκ, hβκ, hβH⟩, fun β' hβ' h ↦ by
        obtain ⟨-, h4, h5⟩ := hpair.mp h
        exact ZFSet.notMem_empty β' (hβm ▸
          ZFSet.mem_inter.mpr ⟨ZFSet.mem_sep.mpr ⟨h4, h5⟩, hβ'⟩)⟩)
    exact ⟨β, h3 β hβκ ⟨p, hG.subset hp, hpE⟩, hβH⟩

/-! ### Members of a family which are kept by an early part of the filter -/

/-- The conditions and codes for which membership in the family is forced. -/
private noncomputable def certificates (S : CSIterSpec M (aleph2In M.carrier))
    (Z σ : ZFSet.{u}) : ZFSet.{u} :=
  ZFSet.pairSep (fun p τ ↦ ForcesMem (full S) p τ σ) (full S).P (codes (full S) Z)

private theorem certificates_mem {Z σ : ZFSet.{u}} (hZ : Z ∈ M.carrier) (hσ : σ ∈ M.carrier) :
    certificates S Z σ ∈ M.carrier := by
  have hd : Definable2 M.carrier (fun p τ ↦ ForcesMem (full S) p τ σ) :=
    ((definable3_forcesMem (full S)).reindex (fun | 0 => 1 | 1 => 2 | _ => 0)).spec hσ
  exact pairSep_mem hd (full S).P_mem (codes_mem _ hZ)

/-- The set `x` has a code with support in `β`, and a condition with support in `β` puts it into
the family with the name `σ`. -/
def Kept (S : CSIterSpec M (aleph2In M.carrier)) (G : Set ZFSet.{u}) (Z σ x β : ZFSet.{u}) : Prop :=
  ∃ τ ∈ codes (full S) Z, val G τ = x ∧ Early S Z τ β ∧
    ∃ p ∈ G, dom p ⊆ β ∧ ForcesMem (full S) p τ σ

variable {Z σ x α β : ZFSet.{u}}

private theorem Kept.mono (h : Kept S G Z σ x β) (hs : β ⊆ α) : Kept S G Z σ x α := by
  obtain ⟨τ, hτ, he, hn, p, hp, hd, hw⟩ := h
  exact ⟨τ, hτ, he, Early.mono hn hs, p, hp, fun _ h ↦ hs (hd h), hw⟩

private theorem kept_def (hG : IsGeneric (full S) G) (hZ : Z ∈ M.carrier) (hσ : σ ∈ M.carrier) :
    Definable2 (finalModel hG).carrier (Kept S G Z σ) := by
  have he := code_eval_def (full S) hG
    (N := (finalModel hG).carrier) (fun _ h ↦ h) hZ
  have hw := ground_subset hG (certificates_mem (S := S) hZ hσ)
  have hK : genericSet (full S) G ∈ (finalModel hG).carrier :=
    genericSet_mem_genericExtension _ hG.toIsFilter
  refine (DefinablePred.bex_const trans
    (ground_subset hG (codes_mem (full S) hZ))
    (he.and (((early_def hG hZ).reindex (fun | 0 => 0 | _ => 2)).and
      (DefinablePred.bex_const trans hK
        ((PureDelta0.ball_dom 0 (PureDelta0.mem 0 4)).toDefinablePred.and
          (Delta0Pred.pair_mem_const trans nonempty hw 0 1).toDefinable))))).of_iff fun _ _ ↦ ?_
  constructor
  · rintro ⟨τ, hτ, ⟨_, he⟩, hn, p, hp, hd, hw⟩
    obtain ⟨p', -, τ', -, heq, hw⟩ := ZFSet.mem_pairSep.mp hw
    obtain ⟨h1, h2⟩ := ZFSet.pair_inj.mp heq
    exact ⟨τ, hτ, he, hn, p, (mem_genericSet hG.subset).mp hp, fun _ h ↦ hd _ h, by
      rwa [← h1, ← h2] at hw⟩
  · rintro ⟨τ, hτ, he, hn, p, hp, hd, hw⟩
    exact ⟨τ, hτ, ⟨hτ, he⟩, hn, p, (mem_genericSet hG.subset).mpr hp, fun _ h ↦ hd h,
      ZFSet.mem_pairSep.mpr ⟨p, hG.subset hp, τ, hτ, rfl, hw⟩⟩

/-- **Kept members belong to the family for each filter with the same early part.** -/
theorem Kept.mem {G' : Set ZFSet.{u}} (h : Kept S G Z σ x β) (hG : IsGeneric (full S) G)
    (hG' : IsGeneric (full S) G') (hZ : Z ∈ M.carrier) (hσ : σ ∈ M.carrier)
    (hσn : IsName (full S).P σ) (hs : ∀ p ∈ (full S).P, dom p ⊆ β → (p ∈ G ↔ p ∈ G')) :
    x ∈ val G' σ := by
  obtain ⟨τ, hτ, rfl, he, p, hp, hd, hw⟩ := h
  have hτs := ((mem_codes _ hZ).mp hτ).2
  have hval : val G' τ = val G τ := by
    ext z
    rw [bit _ hG'.one_mem hZ hτ, bit _ hG.one_mem hZ hτ]
    refine exists_congr fun q ↦ and_congr_left fun hq ↦ ?_
    obtain ⟨h1, h2⟩ := ZFSet.pair_mem_prod.mp (hτs hq)
    exact (hs q h2 fun i hi ↦ he _ h1 q h2 hq i hi).symm
  rw [← hval]
  exact (truth_mem hG' (trans (codes_mem _ hZ) hτ) hσ (code_name _ hZ hτ) hσn).mpr
    ⟨p, (hs p (hG.subset hp) hd).mp hp, hw⟩

private theorem exists_kept (hG : IsGeneric (full S) G) (hAll : AllPic S) (hCH : CHIn M.carrier)
    (hZ : Z ∈ M.carrier) (hσ : σ ∈ M.carrier) (hσn : IsName (full S).P σ) (hx : x ∈ val G σ)
    (hβ : β ∈ aleph2In M.carrier) (ha : Appears S G Z x β) :
    ∃ α ∈ aleph2In M.carrier, Kept S G Z σ x α := by
  obtain ⟨τ, ht, he, hearly⟩ := ha
  rw [← he] at hx
  obtain ⟨p, hp, hw⟩ := (truth_mem hG (trans (codes_mem _ hZ) ht) hσ
    (code_name _ hZ ht) hσn).mp hx
  have hc := countablyBounded_of_regular (ground_subset hG aleph2In_mem) (regular hG hAll hCH)
    (isOrdinal_aleph2In.isTransitive _ aleph1In_mem_aleph2In omega_mem_aleph1In)
  obtain ⟨γ, hg, hd⟩ := bounded_support hG hc (hG.subset hp)
    ((mem_csIterP S (ZFSet.mem_insert _ _)).mp (hG.subset hp)).2.2.1
  rcases ZFSet.IsOrdinal.subset_total (isOrdinal_aleph2In.mem hβ) (isOrdinal_aleph2In.mem hg)
    with hl | hl
  · exact ⟨γ, hg, τ, ht, he, Early.mono hearly hl, p, hp, hd, hw⟩
  · exact ⟨β, hβ, τ, ht, he, hearly, p, hp, fun _ h ↦ hl (hd h), hw⟩

/-- **Late coordinates which keep two families.** -/
theorem exists_fast_kept (hG : IsGeneric (full S) G) (hAll : AllPic S) (hCH : CHIn M.carrier)
    (hZ : Z ∈ M.carrier) (hZi : HasInjectionIn M.carrier Z (aleph1In M.carrier))
    {σ₁ σ₂ : ZFSet.{u}} (h₁ : σ₁ ∈ M.carrier) (hn₁ : IsName (full S).P σ₁) (h₂ : σ₂ ∈ M.carrier)
    (hn₂ : IsName (full S).P σ₂) :
    ∃ e ∈ M.carrier, IsInjection (aleph1In M.carrier) (aleph2In M.carrier) e ∧
      ∀ δ γ, ZFSet.pair δ γ ∈ e → ∃ ρ ∈ γ,
        (∀ d ∈ δ, ∀ c, ZFSet.pair d c ∈ e → c ∈ ρ) ∧ ∀ hρ : ρ ∈ aleph2In M.carrier,
          ∀ x ∈ (stage hG hρ).carrier, x ⊆ Z → IsCountableIn (finalModel hG).carrier x →
            (x ∈ val G σ₁ → Kept S G Z σ₁ x γ) ∧ (x ∈ val G σ₂ → Kept S G Z σ₂ x γ) := by
  let W := finalModel hG
  have hZW := ground_subset hG hZ
  have hC : cntSubsetsIn W.carrier Z ∈ W.carrier := cntSubsetsIn_mem hZW
  have h1W : aleph1In W.carrier = aleph1In M.carrier :=
    proper_preserves_aleph1 M _ (hAll.isProper_stage (ZFSet.mem_insert _ _)) hG
  have hv₁ : val G σ₁ ∈ W.carrier := ⟨σ₁, h₁, hn₁, rfl⟩
  have hv₂ : val G σ₂ ∈ W.carrier := ⟨σ₂, h₂, hn₂, rfl⟩
  let T (x β : ZFSet.{u}) := (x ∈ val G σ₁ → Kept S G Z σ₁ x β) ∧
    (x ∈ val G σ₂ → Kept S G Z σ₂ x β)
  have hTd : Definable2 W.carrier T := by
    have h : Definable2 W.carrier (Kept S G Z σ₁) := kept_def hG hZ h₁
    have h' : Definable2 W.carrier (Kept S G Z σ₂) := kept_def hG hZ h₂
    zfdef [h, h']
  have hmono {x β γ : ZFSet.{u}} (h : β ⊆ γ) (ht : T x β) : T x γ :=
    ⟨fun hx ↦ (ht.1 hx).mono h, fun hx ↦ (ht.2 hx).mono h⟩
  let H (ρ β : ZFSet.{u}) := ∀ x ∈ cntSubsetsIn W.carrier Z, Appears S G Z x ρ → T x β
  have hHd : Definable2 W.carrier H := by
    have h := appears_def hG hZ (S := S)
    unfold H
    zfdef [h, hTd]
  have hTex {x ρ : ZFSet.{u}} (hρ : ρ ∈ aleph2In M.carrier) (ha : Appears S G Z x ρ) :
      ∃ β ∈ aleph2In M.carrier, T x β := by
    have key {σ : ZFSet.{u}} (hσ : σ ∈ M.carrier) (hσn : IsName (full S).P σ) :
        ∃ β ∈ aleph2In M.carrier, x ∈ val G σ → Kept S G Z σ x β := by
      by_cases h : x ∈ val G σ
      · obtain ⟨β, hβ, h'⟩ := exists_kept hG hAll hCH hZ hσ hσn h hρ ha
        exact ⟨β, hβ, fun _ ↦ h'⟩
      · exact ⟨ρ, hρ, fun h' ↦ (h h').elim⟩
    obtain ⟨β, hβ, h⟩ := key h₁ hn₁
    obtain ⟨β', hβ', h'⟩ := key h₂ hn₂
    rcases ZFSet.IsOrdinal.subset_total (isOrdinal_aleph2In.mem hβ) (isOrdinal_aleph2In.mem hβ')
      with hl | hl
    · exact ⟨β', hβ', fun hx ↦ (h hx).mono hl, h'⟩
    · exact ⟨β, hβ, h, fun hx ↦ (h' hx).mono hl⟩
  obtain ⟨e, he, hei, h⟩ := exists_fast hG hAll hCH hHd fun ρ hρ ↦ by
    let V := stage hG hρ
    have hVW : V.carrier ⊆ W.carrier := stage_subset hG hρ
    have hZV := ground_stage hG hρ hZ
    have h1V : aleph1In V.carrier = aleph1In M.carrier := proper_preserves_aleph1 M _
      (hAll.isProper_stage (ZFSet.mem_insert_of_mem _ hρ)) (stageGeneric hG hρ)
    have hAi : HasInjectionIn V.carrier (cntSubsetsIn V.carrier Z) (aleph1In V.carrier) := by
      obtain ⟨i, hi, hii⟩ := hZi
      exact oca_ch_cntSubsets_inj (ProperIteration.csIter_ch S hCH hAll hρ (stageGeneric hG hρ))
        hZV ⟨i, ground_stage hG hρ hi, h1V.symm ▸ hii⟩
    have hAW : HasInjectionIn W.carrier (cntSubsetsIn V.carrier Z) (aleph1In W.carrier) := by
      obtain ⟨i, hi, hii⟩ := hAi
      exact ⟨i, hVW hi, (h1V.trans h1W.symm) ▸ hii⟩
    obtain ⟨β, hβ, h⟩ := uniform hG hAll hCH (hVW (cntSubsetsIn_mem hZV)) hAW hTd
      (fun x hx ↦ by
        obtain ⟨hxV, hxZ, -⟩ := (mem_cntSubsetsIn hZV).mp hx
        exact hTex hρ ((appears_iff hG hρ hZ hxZ).mpr hxV))
      fun _ _ _ _ hs ht ↦ hmono hs ht
    refine ⟨β, hβ, fun x hx hxa ↦ ?_⟩
    obtain ⟨-, hxZ, hxc⟩ := (mem_cntSubsetsIn hZW).mp hx
    have hxV := (appears_iff hG hρ hZ hxZ).mp hxa
    refine h x ((mem_cntSubsetsIn hZV).mpr ⟨hxV, hxZ, ?_⟩)
    by_contra hc
    obtain ⟨i, hi, hii⟩ := hasInjectionIn_aleph1_of_not_isCountableIn hxV hc
    exact not_isCountableIn_aleph1In (hasInjectionIn_trans aleph1In_mem (hVW hxV) omega_mem
      ⟨i, hVW hi, (h1V.trans h1W.symm) ▸ hii⟩ hxc)
  refine ⟨e, he, hei, fun δ γ hδγ ↦ ?_⟩
  obtain ⟨ρ, hργ, h2, β, hβ, hH⟩ := h δ γ hδγ
  have hγ := (ZFSet.pair_mem_prod.mp (hei.1.1 hδγ)).2
  refine ⟨ρ, hργ, h2, fun hρ x hx hxZ hxc ↦ ?_⟩
  exact hmono ((isOrdinal_aleph2In.mem hγ).isTransitive _ hβ)
    (hH x ((mem_cntSubsetsIn hZW).mpr ⟨stage_subset hG hρ hx, hxZ, hxc⟩)
      ((appears_iff hG hρ hZ hxZ).mpr hx))

end TopologyByExample.Forcing.Capturing
