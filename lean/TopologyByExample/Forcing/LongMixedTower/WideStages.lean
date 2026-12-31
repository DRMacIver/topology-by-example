/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.CompactnessFails.WideHechler
public import TopologyByExample.Forcing.CompactnessFails.WideLevels

/-!
# Iterations of length `ω₂` with a large continuum

Consider ccc iterations with finite supports of length `ω₂` whose iterands are posets on `ω₂`. The
continuum of the first model may be `ℵ₂`.

* `FSFrame.exists_stage`: a family of `ℵ₁` subsets of a set of size `ℵ₁` belongs to an earlier
  extension.
* `FSFrame.not_bounding_and_not_meagreCovering`: if copies of Hechler forcing are used cofinally
  often, then neither the bounding number nor the covering number of the meagre ideal is `ℵ₁`.

The proofs are adapted from `TopologyByExample.Forcing.FSRandom.Cichon` and
`TopologyByExample.Forcing.HechlerSouslin.Model`.

This file was written by Claude (Anthropic's AI model) and Codex (OpenAI's AI model)
working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing

open TransitiveModel CompactnessFails

namespace FSFrame

/-- The frame of an iteration of length `ω₂` whose iterands are posets on `ω₂`. -/
def wide (M : Set ZFSet.{u}) [TransitiveModel M] : FSFrame M :=
  .allPreorders (W := aleph2In M) (L := aleph2In M) aleph2In_mem aleph2In_mem isOrdinal_aleph2In
    (omega_subset_alephNatIn 2 ZFSet.omega_zero)

instance (N : Set ZFSet.{u}) [TransitiveModel N] : (wide N).AllPreorders :=
  ⟨id⟩

/-- The stages have size at most `ℵ₂`. -/
theorem hasInjectionIn_conds_wide {M : Set ZFSet.{u}} [TransitiveModel M] {α : ZFSet.{u}}
    (hα : α ∈ insert (wide M).L (wide M).L) :
    HasInjectionIn M ((wide M).conds α) (aleph2In M) := by
  have hαM := (wide M).stage_mem hα
  exact hasInjectionIn_finPartialFunsIn hαM aleph2In_mem aleph2In_mem isCardinalIn_aleph2In
    (omega_subset_alephNatIn 2) (hasInjectionIn_of_subset hαM ((wide M).stage_subset hα))
    (hasInjectionIn_refl aleph2In_mem)

variable {M : CTM.{u}} (I : FSFrame M.carrier) {book : ZFSet.{u}} (hb : book ∈ M.carrier)
  (hbf : ZFSet.IsFunc I.L I.names book)

/-- The generic filter below an earlier stage. -/
theorem isGeneric_stage {β : ZFSet.{u}} (hβ : β ∈ I.L) {G : Set ZFSet.{u}}
    (hG : IsGeneric (I.poset book hb hbf I.L (ZFSet.mem_insert _ _)) G) :
    IsGeneric (I.before hb hbf hβ) (I.res G β) :=
  I.iter_generic_restrict hb hbf (ZFSet.mem_insert _ _) (ZFSet.mem_insert_of_mem _ hβ)
    (I.L_ord.isTransitive _ hβ) hG

include hb hbf in
/-- The value of a name in a sequence of names belongs to the extension of its stage. -/
theorem eval_apply_mem {raw : ZFSet.{u}} (hrf : ZFSet.IsFunc I.L I.names raw) {β : ZFSet.{u}}
    (hβ : β ∈ I.L) {K : Set ZFSet.{u}} (hK : IsGeneric (I.before hb hbf hβ) K) :
    I.eval (apply raw β) (genericSet (I.before hb hbf hβ) K) ∈ (M.extend _ hK).carrier :=
  I.eval_mem_ext (N := (M.extend _ hK).carrier) (subset_genericExtension _ hK.one_mem)
    (apply_mem_codomain hrf hβ) (genericSet_mem_genericExtension _ hK.toIsFilter)

/-- The first uncountable cardinal is contained in the set of labels. -/
theorem aleph1In_subset_wide : aleph1In M.carrier ⊆ (wide M.carrier).W :=
  isOrdinal_aleph2In.isTransitive _ aleph1In_mem_aleph2In

private theorem family_mem {N : Set ZFSet.{u}} [TransitiveModel N] {O X F f : ZFSet.{u}}
    (hO : O ∈ N) (hX : X ∈ N) (hF : F ∈ N) (hf : f ∈ N) :
    ZFSet.sep (fun z ↦ ∃ ξ ∈ O, ∃ b ∈ X, z = ZFSet.pair ξ b ∧
      ∃ x ∈ F, ZFSet.pair ξ x ∈ f ∧ b ∈ x) (ZFSet.prod O X) ∈ N :=
  sep_mem_of_definable (by zfdef) (prod_mem hO hX)

theorem row_mem {N : Set ZFSet.{u}} [TransitiveModel N] {X C ξ : ZFSet.{u}}
    (hX : X ∈ N) (hC : C ∈ N) (hξ : ξ ∈ N) :
    ZFSet.sep (fun b ↦ ZFSet.pair ξ b ∈ C) X ∈ N :=
  sep_mem_of_definable (by zfdef) hX

/-- A family of at most `κ` subsets of a ground set of size at most `κ` is contained in a
single earlier extension if the length has cofinality above `κ`. -/
theorem exists_stage_of_bound {κ : ZFSet.{u}} (hO : κ ∈ M.carrier)
    (hc : IsCardinalIn M.carrier κ) (hw : ZFSet.omega ⊆ κ)
    (hlim : IsLimitOrdinal I.L)
    (hbound : ∀ K ∈ M.carrier, HasInjectionIn M.carrier K κ → K ⊆ I.L → ∃ γ ∈ I.L, K ⊆ γ)
    (hccc : HasCCC M.carrier (I.poset book hb hbf I.L (ZFSet.mem_insert _ _))) {G : Set ZFSet.{u}}
    (hG : IsGeneric (I.poset book hb hbf I.L (ZFSet.mem_insert _ _)) G) {X F : ZFSet.{u}}
    (hX : X ∈ M.carrier) (hXi : HasInjectionIn M.carrier X κ)
    (hF : F ∈ (M.extend _ hG).carrier) (hFX : ∀ x ∈ F, x ⊆ X)
    (hFi : HasInjectionIn (M.extend _ hG).carrier F κ) :
    ∃ β, ∃ hβ : β ∈ I.L, ∀ x ∈ F, x ∈ (M.extend _ (I.isGeneric_stage hb hbf hβ hG)).carrier := by
  have hsub : M.carrier ⊆ (M.extend _ hG).carrier := subset_genericExtension _ hG.one_mem
  by_cases hne : ∃ x₀, x₀ ∈ F
  swap
  · by_contra hn
    exact hlim.2.1 ((ZFSet.eq_empty _).mpr fun β hβ ↦
      hn ⟨β, hβ, fun x hx ↦ (hne ⟨x, hx⟩).elim⟩)
  obtain ⟨x₀, hx₀⟩ := hne
  obtain ⟨f, hf, hff, hfs⟩ := hasSurjectionIn_of_hasInjectionIn hF (hsub hO) hx₀ hFi
  let C := ZFSet.sep (fun z ↦ ∃ ξ ∈ κ, ∃ b ∈ X, z = ZFSet.pair ξ b ∧
    ∃ x ∈ F, ZFSet.pair ξ x ∈ f ∧ b ∈ x) (ZFSet.prod κ X)
  have hC : C ∈ (M.extend _ hG).carrier := family_mem (hsub hO) (hsub hX) hF hf
  obtain ⟨β, hβ, hK, h⟩ := I.no_new_limit (hb := hb) (hbf := hbf) (ZFSet.mem_insert _ _) hccc
    hlim.2.1 hlim.2.2 hO hw hbound hG (prod_mem hO hX)
    (hasInjectionIn_trans (prod_mem hO hX) (prod_mem hO hO) hO
      (hasInjectionIn_prod_map hO hX hO hO (hasInjectionIn_refl hO) hXi)
      (hasInjectionIn_card_prod_self hO hc hw))
    hC ZFSet.sep_subset
  refine ⟨β, hβ, fun x hx ↦ ?_⟩
  obtain ⟨ξ, hξ, hξx⟩ := hfs x hx
  have hsubK : M.carrier ⊆ (M.extend _ hK).carrier := subset_genericExtension _ hK.one_mem
  have hr := row_mem (hsubK hX) h (hsubK (trans hO hξ))
  convert hr using 1
  ext b
  rw [ZFSet.mem_sep]
  constructor
  · intro hbx
    have hbX := hFX x hx hbx
    exact ⟨hbX, ZFSet.mem_sep.mpr ⟨ZFSet.pair_mem_prod.mpr ⟨hξ, hbX⟩, ξ, hξ, b, hbX, rfl, x, hx,
      hξx, hbx⟩⟩
  · rintro ⟨-, hbC⟩
    obtain ⟨-, ξ', -, b', -, he, x', -, hx', hbx⟩ := ZFSet.mem_sep.mp hbC
    obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp he
    rwa [(isFunction_of_isFunc hff).2 _ _ _ hx' hξx] at hbx

/-- A family of at most `ℵ₁` subsets of a set of size at most `ℵ₁` of the first model belongs to an
extension by an earlier stage. -/
theorem exists_stage (hL : I.L = aleph2In M.carrier)
    (hccc : HasCCC M.carrier (I.poset book hb hbf I.L (ZFSet.mem_insert _ _))) {G : Set ZFSet.{u}}
    (hG : IsGeneric (I.poset book hb hbf I.L (ZFSet.mem_insert _ _)) G) {X F : ZFSet.{u}}
    (hX : X ∈ M.carrier) (hXi : HasInjectionIn M.carrier X (aleph1In M.carrier))
    (hF : F ∈ (M.extend _ hG).carrier) (hFX : ∀ x ∈ F, x ⊆ X)
    (hFi : HasInjectionIn (M.extend _ hG).carrier F (aleph1In (M.extend _ hG).carrier)) :
    ∃ β, ∃ hβ : β ∈ I.L, ∀ x ∈ F, x ∈ (M.extend _ (I.isGeneric_stage hb hbf hβ hG)).carrier := by
  rw [ccc_aleph1In_eq M _ hccc hG] at hFi
  refine I.exists_stage_of_bound hb hbf aleph1In_mem isCardinalIn_aleph1In omega_subset_aleph1In
    (hL ▸ isLimitOrdinal_aleph2In) ?_ hccc hG hX hXi hF hFX hFi
  intro K hK hKi hKs
  obtain ⟨γ, hγ, h⟩ := exists_bound_of_hasInjectionIn_aleph1_aleph2 hK (hL ▸ hKs) hKi
  exact ⟨γ, hL ▸ hγ, h⟩

/-- The iterand at the stage `β` is always a copy of Hechler forcing. -/
def IsHechlerStage {β : ZFSet.{u}} (hβ : β ∈ I.L) : Prop :=
  I.Good β (I.le book β) (apply book β) ∧
    ∀ (K : Set ZFSet.{u}) (hK : IsGeneric (I.before hb hbf hβ) K),
      ∃ e ∈ (M.extend _ hK).carrier, Hechler.IsCopy (M.extend _ hK).carrier
        (I.eval (apply book β) (genericSet (I.before hb hbf hβ) K)) I.W e

variable {I hb hbf}

/-- At the given stage a new function dominates the old ones and a new real avoids every
old nowhere dense tree. -/
def AddsDominatingAndCohen (I : FSFrame M.carrier) (hb : book ∈ M.carrier)
    (hbf : ZFSet.IsFunc I.L I.names book) {α : ZFSet.{u}} (hα : α ∈ I.L) : Prop :=
  ∀ (hα' : insert α α ∈ insert I.L I.L) {G : Set ZFSet.{u}}
    (hG : IsGeneric (I.poset book hb hbf (insert α α) hα') G)
    (hK : IsGeneric (I.before hb hbf hα) (I.res G α)),
      (∃ h ∈ omegaFunsIn (M.extend _ hG).carrier, ∀ f ∈ omegaFunsIn (M.extend _ hK).carrier,
        EventuallyLe f h) ∧
      ∃ c ∈ cantorRealsIn (M.extend _ hG).carrier, ∀ T ∈ (M.extend _ hK).carrier,
        IsNowhereDenseTree T → ¬ InTreeBody c T

/-- Generic stems of the same type as those for Hechler forcing give both kinds of reals.
This applies also when the iterand avoids finite sets of values at each node. -/
theorem addsReals_of_stems {β : ZFSet.{u}} {hβ : β ∈ I.L}
    (hgood : I.Good β (I.le book β) (apply book β))
    (hst : ∀ (K : Set ZFSet.{u}) (hK : IsGeneric (I.before hb hbf hβ) K),
      let R := I.eval (apply book β) (genericSet (I.before hb hbf hβ) K)
      let N := (M.extend _ hK).carrier
      ∀ (X : Set ZFSet.{u}) [TransitiveModel X], N ⊆ X → ∀ H ∈ X, H ⊆ I.W →
      (∀ ξ ∈ H, ∀ η ∈ H, ∃ ζ ∈ H, ZFSet.pair ζ ξ ∈ R ∧ ZFSet.pair ζ η ∈ R) →
      (∀ D ∈ N, (∀ ξ ∈ I.W, ∃ η ∈ D, η ∈ I.W ∧ ZFSet.pair η ξ ∈ R) → ∃ ξ ∈ H, ξ ∈ D) →
      ∃ S ∈ X, Hechler.IsStems N S) : I.AddsDominatingAndCohen hb hbf hβ := by
  intro hβ' G hG hK
  obtain ⟨H, hH, hHO, hdir, hgen⟩ := I.stage_generic (hβ := hβ) (hα := hβ') hgood hG hK
  have hsub : M.carrier ⊆ (M.extend _ hK).carrier := subset_genericExtension _ hK.one_mem
  have hNK : (M.extend _ hK).carrier ⊆ (M.extend _ hG).carrier :=
    I.extend_subset hb hbf hβ' (ZFSet.mem_insert_of_mem _ hβ)
      (fun _ h ↦ ZFSet.mem_insert_of_mem _ h) hK hG rfl
  obtain ⟨S, hS, h⟩ := hst _ hK _ hNK H hH hHO hdir hgen
  obtain ⟨E, hEM, hE, hE'⟩ := Hechler.exists_often (N := M.carrier)
  exact ⟨⟨_, mem_omegaFunsIn.mpr ⟨sUnion_mem hS, h.isFunc hE hE'⟩, fun f hf ↦
    h.dominates hE hE' hf⟩, h.exists_cohen (hsub hEM) hE hE' hNK hS⟩

/-- The real added by a copy of Hechler forcing dominates the functions of the earlier stage, and
its parities avoid the nowhere dense trees of the earlier stage. -/
theorem IsHechlerStage.exists_reals {β : ZFSet.{u}} {hβ : β ∈ I.L}
    (h : I.IsHechlerStage hb hbf hβ) (hβ' : insert β β ∈ insert I.L I.L) {G : Set ZFSet.{u}}
    (hG : IsGeneric (I.poset book hb hbf (insert β β) hβ') G)
    (hK : IsGeneric (I.before hb hbf hβ) (I.res G β)) :
    (∃ h ∈ omegaFunsIn (M.extend _ hG).carrier, ∀ f ∈ omegaFunsIn (M.extend _ hK).carrier,
      EventuallyLe f h) ∧
    ∃ c ∈ cantorRealsIn (M.extend _ hG).carrier, ∀ T ∈ (M.extend _ hK).carrier,
      IsNowhereDenseTree T → ¬ InTreeBody c T := by
  refine addsReals_of_stems h.1 ?_ hβ' hG hK
  intro K hK' R N X _ hNK H hH
  obtain ⟨e, he, hc⟩ := h.2 _ hK'
  have hsub : M.carrier ⊆ (M.extend _ hK').carrier := subset_genericExtension _ hK'.one_mem
  have hR := I.eval_mem_ext (N := (M.extend _ hK').carrier) hsub (apply_mem_codomain hbf hβ)
    (genericSet_mem_genericExtension _ hK'.toIsFilter)
  exact Hechler.exists_stems hc hR (hsub I.W_mem) he hNK hH

/-- No family of at most `κ` functions is unbounded, and no family of at most `κ` nowhere
dense trees covers Cantor space, if sufficiently many stages add both kinds of reals. -/
theorem no_small_unbounded_or_cover {κ : ZFSet.{u}} (hκ : κ ∈ M.carrier)
    (hc : IsCardinalIn M.carrier κ) (hwκ : ZFSet.omega ⊆ κ)
    (hlim : IsLimitOrdinal I.L)
    (hbound : ∀ K ∈ M.carrier, HasInjectionIn M.carrier K κ → K ⊆ I.L → ∃ γ ∈ I.L, K ⊆ γ)
    (hccc : HasCCC M.carrier (I.poset book hb hbf I.L (ZFSet.mem_insert _ _)))
    (hcof : ∀ α₀ ∈ I.L, ∃ (α : ZFSet.{u}) (hα : α ∈ I.L), α₀ ∈ α ∧
      I.AddsDominatingAndCohen hb hbf hα)
    {G : Set ZFSet.{u}} (hG : IsGeneric (I.poset book hb hbf I.L (ZFSet.mem_insert _ _)) G) :
    (∀ F ∈ (M.extend _ hG).carrier, HasInjectionIn (M.extend _ hG).carrier F κ →
      ¬ IsUnboundedIn (M.extend _ hG).carrier F) ∧
    (∀ F ∈ (M.extend _ hG).carrier, HasInjectionIn (M.extend _ hG).carrier F κ →
      (∀ T ∈ F, IsNowhereDenseTree T) →
      ¬ ∀ c ∈ cantorRealsIn (M.extend _ hG).carrier, ∃ T ∈ F, InTreeBody c T) := by
  have hw : ZFSet.omega.{u} ∈ M.carrier := omega_mem
  have hwi {B : ZFSet.{u}} (hB : B ∈ M.carrier) (hc : IsCountableIn M.carrier B) :
      HasInjectionIn M.carrier B κ :=
    hasInjectionIn_trans hB hw hκ hc (hasInjectionIn_of_subset hw hwκ)
  -- the reals of a stage after the one which contains a given family
  have hlate (β : ZFSet.{u}) (hβ : β ∈ I.L) :
      (∃ h ∈ omegaFunsIn (M.extend _ hG).carrier, ∀ f ∈ omegaFunsIn
        (M.extend _ (I.isGeneric_stage hb hbf hβ hG)).carrier, EventuallyLe f h) ∧
      ∃ c ∈ cantorRealsIn (M.extend _ hG).carrier, ∀ T ∈
        (M.extend _ (I.isGeneric_stage hb hbf hβ hG)).carrier,
          IsNowhereDenseTree T → ¬ InTreeBody c T := by
    obtain ⟨α, hα, hβα, hc⟩ := hcof β hβ
    have hs := (I.L_ord.mem hα).isTransitive _ hβα
    have hα' := hlim.2.2 α hα
    have hαi := ZFSet.mem_insert_of_mem I.L hα'
    have hK := I.isGeneric_stage hb hbf hα' hG
    have hr : I.res (I.res G (insert α α)) α = I.res G α := by
      ext p
      exact ⟨fun h ↦ ⟨h.1.1, h.2⟩, fun h ↦ ⟨⟨h.1, I.conds_mono (trans I.L_mem hα)
        (trans I.L_mem hα') (fun _ h ↦ ZFSet.mem_insert_of_mem _ h) h.2⟩, h.2⟩⟩
    have hK' : IsGeneric (I.before hb hbf hα) (I.res (I.res G (insert α α)) α) :=
      hr ▸ I.isGeneric_stage hb hbf hα hG
    have hs1 : (M.extend _ (I.isGeneric_stage hb hbf hβ hG)).carrier ⊆ (M.extend _ hK').carrier :=
      I.extend_subset hb hbf (ZFSet.mem_insert_of_mem _ hα) (ZFSet.mem_insert_of_mem _ hβ) hs
        (I.isGeneric_stage hb hbf hβ hG) hK' (by
          rw [hr]
          ext p
          exact ⟨fun h ↦ ⟨h.1.1, h.2⟩, fun h ↦ ⟨⟨h.1, I.conds_mono (trans I.L_mem hβ)
            (trans I.L_mem hα) hs h.2⟩, h.2⟩⟩)
    have hs2 : (M.extend _ hK).carrier ⊆ (M.extend _ hG).carrier :=
      I.extend_subset hb hbf (ZFSet.mem_insert _ _) hαi (I.stage_subset hαi) hK hG rfl
    obtain ⟨⟨g, hg, h1⟩, c, hc, h2⟩ := hc hαi hK hK'
    obtain ⟨hgN, hgf⟩ := mem_omegaFunsIn.mp hg
    obtain ⟨hcN, hcf⟩ := mem_cantorRealsIn.mp hc
    exact ⟨⟨g, mem_omegaFunsIn.mpr ⟨hs2 hgN, hgf⟩, fun f hf ↦ h1 f (mem_omegaFunsIn.mpr
      ⟨hs1 (mem_omegaFunsIn.mp hf).1, (mem_omegaFunsIn.mp hf).2⟩)⟩,
      c, mem_cantorRealsIn.mpr ⟨hs2 hcN, hcf⟩, fun T hT ↦ h2 T (hs1 hT)⟩
  constructor
  · rintro F hF hFi ⟨hFs, hFu⟩
    have hww := prod_mem hw hw
    obtain ⟨β, hβ, hFβ⟩ := I.exists_stage_of_bound hb hbf hκ hc hwκ hlim hbound hccc hG
      hww (hwi hww
      (hasInjectionIn_card_prod_self hw (isCardinalIn_alephNatIn 0) fun _ h ↦ h)) hF
      (fun f hf ↦ (mem_omegaFunsIn.mp (hFs hf)).2.1) hFi
    obtain ⟨⟨h, hh, hd⟩, -⟩ := hlate β hβ
    obtain ⟨f, hf, hn⟩ := hFu h hh
    exact hn (hd f (mem_omegaFunsIn.mpr ⟨hFβ f hf, (mem_omegaFunsIn.mp (hFs hf)).2⟩))
  · intro F hF hFi hFn hFc
    obtain ⟨β, hβ, hFβ⟩ := I.exists_stage_of_bound hb hbf hκ hc hwκ hlim hbound hccc hG
      rndBinSeqs_mem
      (hwi rndBinSeqs_mem isCountableIn_rndBinSeqs) hF (fun T hT ↦ (hFn T hT).1) hFi
    obtain ⟨-, c, hcr, hd⟩ := hlate β hβ
    obtain ⟨T, hT, hcT⟩ := hFc c hcr
    exact hd T (hFβ T hT) (hFn T hT) hcT

/-- Cofinally adding dominating functions and Cohen reals raises both cardinal characteristics. -/
theorem not_bounding_and_not_meagreCovering_of_reals (hL : I.L = aleph2In M.carrier)
    (hccc : HasCCC M.carrier (I.poset book hb hbf I.L (ZFSet.mem_insert _ _)))
    (hcof : ∀ α₀ ∈ I.L, ∃ (α : ZFSet.{u}) (hα : α ∈ I.L), α₀ ∈ α ∧
      I.AddsDominatingAndCohen hb hbf hα)
    {G : Set ZFSet.{u}} (hG : IsGeneric (I.poset book hb hbf I.L (ZFSet.mem_insert _ _)) G) :
    ¬ BoundingNumberEqAleph1In (M.extend _ hG).carrier ∧
      ¬ MeagreCoveringEqAleph1In (M.extend _ hG).carrier := by
  have h1 := ccc_aleph1In_eq M _ hccc hG
  have hbound (K) (hK : K ∈ M.carrier) (hKi : HasInjectionIn M.carrier K (aleph1In M.carrier))
      (hKs : K ⊆ I.L) : ∃ γ ∈ I.L, K ⊆ γ := by
    obtain ⟨γ, hγ, h⟩ := exists_bound_of_hasInjectionIn_aleph1_aleph2 hK (hL ▸ hKs) hKi
    exact ⟨γ, hL ▸ hγ, h⟩
  obtain ⟨hb, hc⟩ := no_small_unbounded_or_cover aleph1In_mem isCardinalIn_aleph1In
    omega_subset_aleph1In (hL ▸ isLimitOrdinal_aleph2In) hbound hccc hcof hG
  constructor
  · rintro ⟨F, hF, hi, h⟩
    exact hb F hF (h1 ▸ hi) h
  · rintro ⟨F, hF, hi, h, hs⟩
    exact hc F hF (h1 ▸ hi) h hs

/-- If copies of Hechler forcing are used cofinally often in an iteration of length `ω₂`, then
neither the bounding number nor the covering number of the meagre ideal is `ℵ₁`. -/
theorem not_bounding_and_not_meagreCovering (hL : I.L = aleph2In M.carrier)
    (hccc : HasCCC M.carrier (I.poset book hb hbf I.L (ZFSet.mem_insert _ _)))
    (hcof : ∀ α₀ ∈ I.L, ∃ (α : ZFSet.{u}) (hα : α ∈ I.L), α₀ ∈ α ∧ I.IsHechlerStage hb hbf hα)
    {G : Set ZFSet.{u}} (hG : IsGeneric (I.poset book hb hbf I.L (ZFSet.mem_insert _ _)) G) :
    ¬ BoundingNumberEqAleph1In (M.extend _ hG).carrier ∧
      ¬ MeagreCoveringEqAleph1In (M.extend _ hG).carrier :=
  not_bounding_and_not_meagreCovering_of_reals hL hccc (fun β hβ ↦
    let ⟨α, hα, hβα, h⟩ := hcof β hβ
    ⟨α, hα, hβα, fun hα' _ hG hK ↦ h.exists_reals hα' hG hK⟩) hG

end FSFrame

end TopologyByExample.Forcing
