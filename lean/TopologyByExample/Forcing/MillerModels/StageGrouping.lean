/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.ConvergenceModels.StageReflect
public import TopologyByExample.Forcing.Miller.Grouping

/-!
# Reflecting families of sets with late intervals to a stage of an iteration

Consider a countable support iteration of length `ω₂` over a model of CH whose iterands satisfy
the isomorphism condition. Let `D` be a set of at most `ℵ₁` families of sets of naturals in the
last model such that, for every function `f`, each family has a member which contains intervals
`[n, f n)` for arbitrarily large `n`. Then at some stage of uncountable cofinality each member of
`D` has a subfamily which belongs to the model of the stage and has this property for the functions
of the stage.

The arguments are those for the Miller iteration written by Codex (OpenAI's AI model) under the
direction of David R. MacIver, stated for all iterations of this kind.

This file was written by Claude (Anthropic's AI model) and Codex (OpenAI's AI model) working
under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing.StageReflect

open TransitiveModel MillerReflect ProperIteration MillerGrouping

variable {M : CTM.{u}} {S : CSIterSpec M (aleph2In M.carrier)} {G : Set ZFSet.{u}}
  (hG : IsGeneric (full S) G) {C D U σ a f α β p : ZFSet.{u}}

variable (S) in
/-- A code for a set of naturals forced to be in a member of a
fixed ground set of names. -/
def Witness (C p τ σ : ZFSet.{u}) :=
  p ∈ (full S).P ∧ τ ∈ codes (full S) ZFSet.omega ∧
    σ ∈ C ∧ ForcesMem (full S) p τ σ

theorem witness_def {N : Set ZFSet.{u}} [TransitiveModel N] (h : M.carrier ⊆ N)
    (hc : C ∈ M.carrier) : Definable3 N (Witness S C) :=
  lift_def h (full S).P_mem (codes_mem _ omega_mem) hc
    (definable3_forcesMem (full S))

variable (S) in
/-- In the full extension, τ reads a and the early portion of the generic
has already forced the membership of τ in σ. -/
def FamilyTrace (G : Set ZFSet.{u}) (C σ a β : ZFSet.{u}) :=
  ∃ τ ∈ codes (full S) ZFSet.omega, val G τ = a ∧ Early S ZFSet.omega τ β ∧
    ∃ p ∈ G, dom p ⊆ β ∧ Witness S C p τ σ

/-- Monotonicity of witnessed membership. -/
theorem FamilyTrace.mono (ht : FamilyTrace S G C σ a β) (hs : β ⊆ α) : FamilyTrace S G C σ a α := by
  obtain ⟨τ, hτ, he, hn, p, hp, hd, hw⟩ := ht
  exact ⟨τ, hτ, he, Early.mono hn hs, p, hp, fun _ h ↦ hs (hd h), hw⟩

/-- Witnessed membership is definable inside the full extension. -/
theorem familyTrace_def (hc : C ∈ M.carrier) :
    Definable3 (finalModel hG).carrier (FamilyTrace S G C) := by
  have he := code_eval_def (full S) hG
    (N := (finalModel hG).carrier) (fun _ h ↦ h) omega_mem
  have hm := witness_def (S := S) (ground_subset hG) hc
  have hK : genericSet (full S) G ∈ (finalModel hG).carrier :=
    genericSet_mem_genericExtension _ hG.toIsFilter
  refine (DefinablePred.bex_const trans
    (ground_subset hG (codes_mem (full S) omega_mem))
    ((he.reindex (fun | 0 => 0 | _ => 2)).and
      (((early_def hG omega_mem).reindex (fun | 0 => 0 | _ => 3)).and
        (DefinablePred.bex_const trans hK
          ((PureDelta0.ball_dom 0 (PureDelta0.mem 0 5)).toDefinablePred.and
            (hm.reindex (fun | 0 => 0 | 1 => 1 | _ => 2))))))).of_iff fun _ _ ↦ ?_
  exact ⟨fun ⟨τ, hτ, ⟨_, he⟩, hn, p, hp, hd, hw⟩ ↦
    ⟨τ, hτ, he, hn, p, (mem_genericSet hG.subset).mp hp, fun _ h ↦ hd _ h, hw⟩,
    fun ⟨τ, hτ, he, hn, p, hp, hd, hw⟩ ↦
      ⟨τ, hτ, ⟨hτ, he⟩, hn, p, (mem_genericSet hG.subset).mpr hp, fun _ h ↦ hd h, hw⟩⟩


/-- Every actual membership has a witness by some stage. -/
theorem familyTrace_eventually_of_chStages (hAll : CHStages S) (hc : C ∈ M.carrier)
    (hs : σ ∈ C)
    (hn : IsName (full S).P σ) (ha : a ∈ val G σ)
    (has : a ∈ powersetIn (finalModel hG).carrier ZFSet.omega) :
    ∃ α ∈ aleph2In M.carrier, FamilyTrace S G C σ a α := by
  obtain ⟨ham, hsub⟩ := (mem_powersetIn omega_mem).mp has
  obtain ⟨β, hb, τ, ht, he, hearly⟩ := appears_of_chStages hG hAll omega_mem
    (hasInjectionIn_refl omega_mem) ham hsub
  rw [← he] at ha
  obtain ⟨p, hp, hw⟩ := (truth_mem hG (trans (codes_mem _ omega_mem) ht) (trans hc hs)
    (code_name _ omega_mem ht) hn).mp ha
  have hc' := countablyBounded_of_regular (ground_subset hG aleph2In_mem)
    (regular_of_chStages hG hAll)
    (isOrdinal_aleph2In.isTransitive _ aleph1In_mem_aleph2In omega_mem_aleph1In)
  obtain ⟨γ, hg, hd⟩ := bounded_support hG hc' (hG.subset hp)
    ((mem_csIterP S (ZFSet.mem_insert _ _)).mp (hG.subset hp)).2.2.1
  have hh : Witness S C p τ σ := ⟨hG.subset hp, ht, hs, hw⟩
  rcases (isOrdinal_aleph2In.mem hb).mem_trichotomous (isOrdinal_aleph2In.mem hg) with
    hl | rfl | hl
  · exact ⟨γ, hg, τ, ht, he, Early.mono hearly ((isOrdinal_aleph2In.mem hg).isTransitive _ hl),
      p, hp, hd, hh⟩
  · exact ⟨β, hb, τ, ht, he, hearly, p, hp, hd, hh⟩
  · exact ⟨β, hb, τ, ht, he, hearly, p, hp,
      fun _ h ↦ (isOrdinal_aleph2In.mem hb).isTransitive _ hl (hd h), hh⟩

@[inherit_doc familyTrace_eventually_of_chStages]
theorem familyTrace_eventually (hAll : AllPic S) (hCH : CHIn M.carrier) (hc : C ∈ M.carrier)
    (hs : σ ∈ C) (hn : IsName (full S).P σ) (ha : a ∈ val G σ)
    (has : a ∈ powersetIn (finalModel hG).carrier ZFSet.omega) :
    ∃ α ∈ aleph2In M.carrier, FamilyTrace S G C σ a α :=
  familyTrace_eventually_of_chStages hG (hAll.chStages hCH) hc hs hn ha has

/-- Each witnessed set is in the family and belongs to the early stage. -/
theorem familyTrace_sound (hβ : β ∈ aleph2In M.carrier) (hc : C ∈ M.carrier) (hs : σ ∈ C)
    (hn : IsName (full S).P σ) (ht : FamilyTrace S G C σ a β) (has : a ⊆ ZFSet.omega) :
    a ∈ val G σ ∧ a ∈ (stage hG hβ).carrier := by
  obtain ⟨τ, hτ, rfl, he, p, hp, _, hw⟩ := ht
  exact ⟨(truth_mem hG (trans (codes_mem _ omega_mem) hτ) (trans hc hs)
    (code_name _ omega_mem hτ) hn).mpr ⟨p, hp, hw.2.2.2⟩,
    (appears_iff hG hβ omega_mem has).mp ⟨τ, hτ, rfl, he⟩⟩

/-- For a fixed ground name, witnessed membership is also definable
inside the indicated early extension. -/
theorem familyTrace_early_def (hβ : β ∈ aleph2In M.carrier) (hc : C ∈ M.carrier) (hs : σ ∈ C) :
    Definable1 (stage hG hβ).carrier (fun a ↦ FamilyTrace S G C σ a β) := by
  let N := (stage hG hβ).carrier
  have : TransitiveModel N := (stage hG hβ).model
  have hk := stageGeneric hG hβ
  have hK : genericSet (poset (S := S) hβ) {p | p ∈ (poset (S := S) hβ).P ∧ p ∈ G} ∈ N :=
    genericSet_mem_genericExtension _ hk.toIsFilter
  have he := code_eval_def (poset (S := S) hβ) hk (N := N) (fun _ h ↦ h) omega_mem
  have hm := witness_def (S := S) (ground_stage hG hβ) hc
  have hw : Definable2 N (fun p τ ↦ Witness S C p τ σ) :=
    (hm.reindex (fun | 0 => 1 | 1 => 2 | _ => 0)).spec (ground_stage hG hβ (trans hc hs))
  refine (DefinablePred.bex_const trans
    (ground_stage hG hβ (codes_mem (poset (S := S) hβ) omega_mem))
    (he.and (DefinablePred.bex_const trans hK hw))).of_iff fun ρ _ ↦ ?_
  constructor
  · rintro ⟨τ, ht, ⟨_, he⟩, p, hp, hw⟩
    obtain ⟨ht', hearly⟩ := (code_iff (S := S) hβ omega_mem).mp ht
    obtain ⟨hp', hpG⟩ := (mem_genericSet hk.subset).mp hp
    exact ⟨τ, ht', (early_val hG hβ omega_mem ht).symm.trans he, hearly, p, hpG,
      ((poset_iff (S := S) hβ).mp hp').2, hw⟩
  · rintro ⟨τ, ht, he, hearly, p, hp, hd, hw⟩
    have ht' := (code_iff (S := S) hβ omega_mem).mpr ⟨ht, hearly⟩
    exact ⟨τ, ht', ⟨ht', (early_val hG hβ omega_mem ht').trans he⟩,
      p, (mem_genericSet hk.subset).mpr ⟨(poset_iff (S := S) hβ).mpr ⟨hw.1, hd⟩, hp⟩, hw⟩


/-- The bounded version of the interval test. -/
private def Hits (f a : ZFSet.{u}) : Prop :=
  ∀ k ∈ ZFSet.omega, ∃ n ∈ ZFSet.omega, k ⊆ n ∧ ∀ v ∈ ZFSet.omega,
    ZFSet.pair n v ∈ f → ∀ i ∈ ZFSet.omega, n ⊆ i → i ⊆ v → i ∈ a

/-- The two tests agree on functions. -/
private theorem hits_iff {f a : ZFSet.{u}} (hf : ZFSet.IsFunc ZFSet.omega ZFSet.omega f) :
    Hits f a ↔ Intervals f a := by
  constructor
  · intro h k hk
    obtain ⟨n, hn, hkn, hh⟩ := h k hk
    exact ⟨n, hn, hkn, hh _ (apply_mem_codomain hf hn)
      (pair_apply_mem (isFunction_of_isFunc hf) ((dom_eq_of_isFunc hf).symm ▸ hn))⟩
  · intro h k hk
    obtain ⟨n, hn, hkn, hh⟩ := h k hk
    exact ⟨n, hn, hkn, fun _ _ hmem ↦ apply_eq_of_mem (isFunction_of_isFunc hf) hmem ▸ hh⟩

private theorem hits_def {N : Set ZFSet.{u}} [TransitiveModel N] : Definable2 N Hits := by
  open PureDelta0 in
    exact ((ball 0 (bex 1 ((subset 1 0).and (ball 2
      ((pair_mem 1 0 4).imp (ball 3
        ((subset 2 0).imp ((subset 0 1).imp (mem 0 6))))))))).toDefinablePred.spec omega_mem)

variable (S) in
/-- A small family of names to which the interval hypothesis applies. -/
def GoodNames (N : Set ZFSet.{u}) [TransitiveModel N] (G : Set ZFSet.{u}) (C U : ZFSet.{u}) :=
  ∀ σ ∈ U, σ ∈ C ∧ IsName (full S).P σ ∧
    val G σ ⊆ powersetIn N ZFSet.omega ∧
    ∀ f ∈ omegaFunsIn N, ∃ a ∈ val G σ, Intervals f a

variable (S) in
private def Good (N : Set ZFSet.{u}) [TransitiveModel N] (G : Set ZFSet.{u})
    (C f σ α : ZFSet.{u}) :=
  ∃ a ∈ powersetIn N ZFSet.omega, Hits f a ∧ FamilyTrace S G C σ a α


private theorem good_def (hc : C ∈ M.carrier) :
    Definable3 (finalModel hG).carrier (Good S (finalModel hG).carrier G C) :=
  DefinablePred.bex_const trans (powersetIn_mem omega_mem)
    (((hits_def (N := (finalModel hG).carrier)).reindex (fun | 0 => 1 | _ => 0)).and
      ((familyTrace_def hG hc).reindex (fun | 0 => 2 | 1 => 0 | _ => 3)))

/-- All the interval tests on functions in one initial extension have
witnesses whose membership in the family is forced by the early generic. -/
theorem reflect_names (hAll : CHStages S) (hc : C ∈ M.carrier)
    (hs : U ∈ (finalModel hG).carrier)
    (hsmall : HasInjectionIn (finalModel hG).carrier U (aleph1In (finalModel hG).carrier))
    (hgood : GoodNames S (finalModel hG).carrier G C U) :
    ∃ α, ∃ hα : α ∈ aleph2In M.carrier, CountablyBounded (finalModel hG).carrier α ∧ ∀ σ ∈ U,
      ∀ f ∈ omegaFunsIn (stage hG hα).carrier,
        ∃ a ∈ powersetIn (stage hG hα).carrier ZFSet.omega,
          Intervals f a ∧ FamilyTrace S G C σ a α := by
  let N := (finalModel hG).carrier
  have : TransitiveModel N := (finalModel hG).model
  let T f α := f ∈ omegaFunsIn N → ∀ σ ∈ U, Good S N G C f σ α
  have hd : Definable2 N T := (DefinablePred.mem_const omegaFunsIn_mem 0).imp
    (DefinablePred.ball_const trans hs ((good_def hG hc).reindex
      (fun | 0 => 1 | 1 => 0 | _ => 2)))
  have hh (f : ZFSet.{u}) (_ : f ∈ powersetIn N (ZFSet.prod ZFSet.omega ZFSet.omega)) :
      ∃ α ∈ aleph2In M.carrier, T f α := by
    by_cases hf : f ∈ omegaFunsIn N
    · have hex (σ) (hσ : σ ∈ U) : ∃ α ∈ aleph2In M.carrier, Good S N G C f σ α := by
        obtain ⟨hσc, hn, hsub, hint⟩ := hgood σ hσ
        obtain ⟨a, ha, hi⟩ := hint f hf
        obtain ⟨α, hα, ht⟩ := familyTrace_eventually_of_chStages hG hAll hc hσc hn ha (hsub ha)
        exact ⟨α, hα, a, hsub ha, (hits_iff (mem_omegaFunsIn.mp hf).2).mpr hi, ht⟩
      have hdf : Definable2 N (Good S N G C f) :=
        (good_def hG hc).spec (mem_omegaFunsIn.mp hf).1
      obtain ⟨α, hα, h⟩ := uniform_of_chStages hG hAll hs hsmall hdf hex
        (fun _ _ _ _ h ⟨a, ha, hi, ht⟩ ↦ ⟨a, ha, hi, FamilyTrace.mono ht h⟩)
      exact ⟨α, hα, fun _ ↦ h⟩
    · exact ⟨_, aleph1In_mem_aleph2In, fun h ↦ (hf h).elim⟩
  obtain ⟨α, hα, hcb, ht⟩ := reflect_of_chStages hG hAll (prod_mem omega_mem omega_mem)
    hasInjectionIn_omega_prod_omega hd hh (by
      intro f _ β γ hsub hb hf σ hσ
      obtain ⟨a, ha, hi, h⟩ := hb hf σ hσ
      exact ⟨a, ha, hi, FamilyTrace.mono h hsub⟩)
  refine ⟨α, hα, hcb, fun σ hσ f hf ↦ ?_⟩
  obtain ⟨hfm, hff⟩ := mem_omegaFunsIn.mp hf
  obtain ⟨a, ha, hi, he⟩ := ht f
    ((mem_powersetIn (prod_mem omega_mem omega_mem)).mpr ⟨hfm, hff.1⟩)
    (mem_omegaFunsIn.mpr ⟨stage_subset hG hα hfm, hff⟩) σ hσ
  have hs := ((mem_powersetIn omega_mem).mp ha).2
  have ham := (familyTrace_sound hG hα hc (hgood σ hσ).1 (hgood σ hσ).2.1 he hs).2
  exact ⟨a, (mem_powersetIn omega_mem).mpr ⟨ham, hs⟩, (hits_iff hff).mp hi, he⟩


/-- At some stage of uncountable cofinality, each member of D contains a family in
that stage satisfying the interval condition for all its functions. -/
theorem reflect_grouping (hAll : CHStages S) {D : ZFSet.{u}}
    (hd : D ∈ (M.extend (full S) hG).carrier)
    (hsmall : HasInjectionIn (M.extend (full S) hG).carrier D
      (aleph1In (M.extend (full S) hG).carrier))
    (h : ∀ d ∈ D, d ⊆ powersetIn (M.extend (full S) hG).carrier ZFSet.omega ∧
      ∀ f ∈ omegaFunsIn (M.extend (full S) hG).carrier, ∃ a ∈ d, Intervals f a) :
    ∃ α, ∃ hα : α ∈ aleph2In M.carrier, CountablyBounded (finalModel hG).carrier α ∧ ∀ d ∈ D,
      ∃ E ∈ (stage hG hα).carrier, E ⊆ d ∧
        E ⊆ powersetIn (stage hG hα).carrier ZFSet.omega ∧
        ∀ f ∈ omegaFunsIn (stage hG hα).carrier, ∃ a ∈ E, Intervals f a := by
  obtain ⟨C, hc, U, hs, hss, hh, hcover⟩ := representatives (N := (M.extend (full S) hG).carrier)
    _ hG hd rfl hsmall
  have hgood : GoodNames S (M.extend (full S) hG).carrier G C U := fun σ hσ ↦
    ⟨(hh σ hσ).1, (hh σ hσ).2.1, h _ (hh σ hσ).2.2⟩
  obtain ⟨α, hα, hcb, ht⟩ := reflect_names hG hAll hc hs hss hgood
  refine ⟨α, hα, hcb, fun d hd ↦ ?_⟩
  obtain ⟨σ, hσ, rfl⟩ := hcover d hd
  have hdef := familyTrace_early_def hG hα hc (hh σ hσ).1
  refine ⟨_, sep_mem_of_definable hdef (powersetIn_mem omega_mem), fun a ha ↦ ?_,
    ZFSet.sep_subset, fun f hf ↦ ?_⟩
  · obtain ⟨has, he⟩ := ZFSet.mem_sep.mp ha
    exact (familyTrace_sound hG hα hc (hh σ hσ).1 (hh σ hσ).2.1 he
      ((mem_powersetIn omega_mem).mp has).2).1
  · obtain ⟨a, ha, hi, he⟩ := ht σ hσ f hf
    exact ⟨a, ZFSet.mem_sep.mpr ⟨ha, he⟩, hi⟩

end TopologyByExample.Forcing.StageReflect
