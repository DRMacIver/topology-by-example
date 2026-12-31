/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.AutomorphismModels.GluingNames
public import TopologyByExample.Forcing.AutomorphismModels.LocalRows
public import TopologyByExample.Forcing.AutomorphismModels.Reaching.Reflected
import TopologyByExample.Forcing.Unpredictable.Relation

/-!
# Automorphisms in the last model are induced

Consider a countable support iteration of length `ω₂` over a model of CH whose iterands satisfy the
isomorphism condition and preserve the rows used for escaping pairs. Let `U` and `U'` be reaching
sets of stages. Suppose that

* at the reflecting stages in `U`, the restriction of each lifted automorphism is locally induced,
* the iterands at the stages in `U'` add a real which catches the partial functions copying it.

Then in the last model each automorphism of the subsets of `ω` modulo finite sets is induced by a
relation with finite rows. The two sets may be disjoint, so the two hypotheses may be satisfied by
different iterands.

For, the partial functions which induce the automorphism on their domains keep this property in the
last model, so they are dense there. If each sequence in the last model missed one of them, then
this would also hold in the model of some stage in `U'`, but there a sequence contains them all. So
the gluing theorem applies in the last model.

* `exists_cover`: a sequence containing all partial functions which induce the automorphism.
* `exists_dense`: density in the last model.
* `automorphismsInducedIn_of_stages`: the theorem.
* `exists_mix_automorphismsInducedIn`: the theorem for a mixture of two iterands.
* `exists_cohen_automorphismsInducedIn`: the case in which the catching iterand is Cohen forcing.

This file was written by Claude (Anthropic's AI model) and Codex (OpenAI's AI model) working
under the direction of David R. MacIver.
-/

public section

universe u

open Set

namespace TopologyByExample.TrivialGluing

open OpenProblems.Solutions.OcaTrivial Forcing Forcing.TransitiveModel Forcing.FilterMiller
open Forcing.TrivialInPowerRows Forcing.MillerReflect Forcing.ProperIteration
open Forcing.LaverHitting.Successor (stage)
open TrivialAutomorphisms (ReflectsTo below)

section Stages

variable {M : CTM.{u}} {S : CSIterSpec M (aleph2In M.carrier)} {G : Set ZFSet.{u}}
  {f U U' : ZFSet.{u}}

/-- **One sequence contains all partial functions which induce the automorphism.** This holds in
the last model if the iterands at the stages in a reaching set are catching. -/
theorem exists_cover_of_chStages (hAll : CHStages S)
    (hrow : ∀ γ (hγ : γ ∈ aleph2In M.carrier) K (hK : IsGeneric (stage S hγ) K),
      KeepsEscape (M.extend _ hK).carrier ((csIterStageQ M S hγ).eval hK))
    (hG : IsGeneric (last S) G) (hU : letI := (M.extend _ hG).model
      Reaching (M.extend _ hG).carrier U)
    (hS : ∀ ξ (hξ : ξ ∈ aleph2In M.carrier), ξ ∈ U →
      CountablyBounded (M.extend _ hG).carrier ξ →
        Catching (At hξ hG) ((csIterStageQ M S hξ).eval (part_generic hξ hG)))
    (hf : f ∈ M.carrier) (hfn : IsName (last S).P f)
    (hF : ZFSet.IsFunc (powersetIn (M.extend _ hG).carrier ZFSet.omega)
      (powersetIn (M.extend _ hG).carrier ZFSet.omega) (val G f))
    (hL : LiftsAut (powersetIn (M.extend _ hG).carrier ZFSet.omega) ZFSet.omega (val G f)) :
    ∃ h : ℕ → Set (ℕ × ℕ), Real (M.extend _ hG).carrier {q : ℕ × ℕ × ℕ | q.2 ∈ h q.1} ∧
      (∀ k, PartialInj (h k)) ∧ ∀ X, Real (M.extend _ hG).carrier X →
        InducesOn (M.extend _ hG).carrier (val G f) X → ∃ k, (X \ h k).Finite := by
  obtain ⟨ξ, hξ, hξU, -, hb, hR, hmiss⟩ := exists_stageReflects_of_chStages hAll hG hU
    hf hfn hF hL aleph1In_mem_aleph2In
  have hξs := isOrdinal_aleph2In.isTransitive _ hξ
  obtain ⟨h, h1, h2, h3⟩ := exists_candidates_of_name (α := aleph2In M.carrier) (f := f)
    (F := {X | Real (At hξ hG).carrier X ∧
      InducesOn (At hξ hG).carrier (below (At hξ hG).carrier (val G f)) X})
    hAll.proper isLimitOrdinal_aleph2In.2.2 hrow
    (fun x hx ↦ (ZFSet.mem_insert_iff.mp hx).elim (fun h ↦ h ▸ hξ) fun h ↦ hξs h)
    (part_generic hξ hG) (hS ξ hξ hξU hb) hG rfl hG.one_mem hf hfn (fun X hX ↦ hX.1)
    fun H hH _ hHK ↦ ⟨hR.func H hH hHK, hR.lifts H hH hHK, fun X hX ↦
      hR.induces X hX.1 hX.2 H hH hHK⟩
  refine ⟨h, Unpredictable.carrier_upTo hξs hG h1, h2, ?_⟩
  by_contra! hno
  obtain ⟨X, hX, hXi, hXh⟩ := hno
  obtain ⟨Y, hY, hYi, hYh⟩ := hmiss h h1 ⟨X, hX, hXi, hXh⟩
  obtain ⟨k, hk⟩ := h3 Y ⟨hY, hYi⟩
  exact hYh k hk

@[inherit_doc exists_cover_of_chStages]
theorem exists_cover (hAll : AllPic S) (hCH : CHIn M.carrier)
    (hrow : ∀ γ (hγ : γ ∈ aleph2In M.carrier) K (hK : IsGeneric (stage S hγ) K),
      KeepsEscape (M.extend _ hK).carrier ((csIterStageQ M S hγ).eval hK))
    (hG : IsGeneric (last S) G) (hU : letI := (M.extend _ hG).model
      Reaching (M.extend _ hG).carrier U)
    (hS : ∀ ξ (hξ : ξ ∈ aleph2In M.carrier), ξ ∈ U →
      CountablyBounded (M.extend _ hG).carrier ξ →
        Catching (At hξ hG) ((csIterStageQ M S hξ).eval (part_generic hξ hG)))
    (hf : f ∈ M.carrier) (hfn : IsName (last S).P f)
    (hF : ZFSet.IsFunc (powersetIn (M.extend _ hG).carrier ZFSet.omega)
      (powersetIn (M.extend _ hG).carrier ZFSet.omega) (val G f))
    (hL : LiftsAut (powersetIn (M.extend _ hG).carrier ZFSet.omega) ZFSet.omega (val G f)) :
    ∃ h : ℕ → Set (ℕ × ℕ), Real (M.extend _ hG).carrier {q : ℕ × ℕ × ℕ | q.2 ∈ h q.1} ∧
      (∀ k, PartialInj (h k)) ∧ ∀ X, Real (M.extend _ hG).carrier X →
        InducesOn (M.extend _ hG).carrier (val G f) X → ∃ k, (X \ h k).Finite :=
  exists_cover_of_chStages (hAll.chStages hCH) hrow hG hU hS hf hfn hF hL

/-- **The partial functions which induce the automorphism are dense in the last model**, if the
automorphism is locally induced at the reflecting stages in a reaching set. -/
theorem exists_dense (hAll : AllPic S) (hCH : CHIn M.carrier)
    (hG : IsGeneric (last S) G) (hU : letI := (M.extend _ hG).model
      Reaching (M.extend _ hG).carrier U)
    (hf : f ∈ M.carrier) (hfn : IsName (last S).P f)
    (hF : ZFSet.IsFunc (powersetIn (M.extend _ hG).carrier ZFSet.omega)
      (powersetIn (M.extend _ hG).carrier ZFSet.omega) (val G f))
    (hL : LiftsAut (powersetIn (M.extend _ hG).carrier ZFSet.omega) ZFSet.omega (val G f))
    (hloc : ∀ ξ (hξ : ξ ∈ aleph2In M.carrier), ξ ∈ U →
      CountablyBounded (M.extend _ hG).carrier ξ → StageReflects S hξ hG f →
        LocallyInduced (At hξ hG).carrier (val G f))
    {c : Set ℕ} (hc : Real (M.extend _ hG).carrier c) (hci : c.Infinite) :
    ∃ X, Real (M.extend _ hG).carrier X ∧ InducesOn (M.extend _ hG).carrier (val G f) X ∧
      {q ∈ X | q.1 ∈ c}.Infinite := by
  have := M.model
  obtain ⟨β, hβ, hβc⟩ := exists_stage_of_subset (hAll.aleph2CC hCH) hG omega_mem
    (hasInjectionIn_of_subset omega_mem omega_subset_aleph1In) hc (st_subset c)
  obtain ⟨ξ, hξ, hξU, hβξ, hb, hR, -⟩ := exists_stageReflects hAll hCH hG hU hf hfn hF hL hβ
  have hcξ : Real (At hξ hG).carrier c :=
    hβc ξ hξ ((isOrdinal_aleph2In.mem hξ).isTransitive _ hβξ)
  obtain ⟨b, g, h1, h2, h3, h4, h5, h6⟩ := hloc ξ hξ hξU hb hR c hcξ hci
  obtain ⟨X, h7, h8, -, h9⟩ := exists_inducesOn_of_rows hR.reflects.func hR.reflects.lifts h1 h3 h4
    h5 h6
  have hsub : {q ∈ X | q.1 ∈ b} ⊆ {q ∈ X | q.1 ∈ c} := fun q hq ↦ ⟨hq.1, h2 hq.2⟩
  exact ⟨X, Unpredictable.carrier_upTo (isOrdinal_aleph2In.isTransitive _ hξ) hG h7,
    hR.induces X h7 h8 G hG rfl, h9.mono hsub⟩

/-- **Automorphisms in the last model are induced.** Suppose that the restrictions of lifted
automorphisms are locally induced at the reflecting stages in the reaching set `U`, and that the
iterands at the stages in the reaching set `U'` are catching. Then in the last model each
automorphism of the subsets of `ω` modulo finite sets is induced by a relation with finite rows. -/
theorem automorphismsInducedIn_of_stages (hAll : AllPic S) (hCH : CHIn M.carrier)
    (hrow : ∀ γ (hγ : γ ∈ aleph2In M.carrier) K (hK : IsGeneric (stage S hγ) K),
      KeepsEscape (M.extend _ hK).carrier ((csIterStageQ M S hγ).eval hK))
    (hG : IsGeneric (last S) G)
    (hU : Reaching M.carrier U) (hU' : Reaching M.carrier U')
    (hloc : ∀ f ∈ M.carrier, IsName (last S).P f → ∀ ξ (hξ : ξ ∈ aleph2In M.carrier), ξ ∈ U →
      CountablyBounded (M.extend _ hG).carrier ξ → StageReflects S hξ hG f →
        LocallyInduced (At hξ hG).carrier (val G f))
    (hS : ∀ ξ (hξ : ξ ∈ aleph2In M.carrier), ξ ∈ U' →
      CountablyBounded (M.extend _ hG).carrier ξ →
        Catching (At hξ hG) ((csIterStageQ M S hξ).eval (part_generic hξ hG))) :
    letI := (M.extend _ hG).model
    AutomorphismsInducedIn (M.extend _ hG).carrier := by
  have := (M.extend _ hG).model
  intro Φ hΦ hF hL
  obtain ⟨f, hf, hfn, rfl⟩ := id hΦ
  obtain ⟨h, h1, h2, h3⟩ := exists_cover hAll hCH hrow hG (hU'.extend hAll hCH hG) hS hf hfn hF hL
  exact exists_inducesMap hΦ hF hL h1 h2 h3 fun c hc hci ↦
    exists_dense hAll hCH hG (hU.extend hAll hCH hG) hf hfn hF hL (hloc f hf hfn) hc hci

end Stages

section Mix

variable {M : CTM.{u}} {A B : CSIterSpec M (aleph2In M.carrier)}

/-- **Mixtures of two iterands.** Let the iterands of `A` be catching. Over a model of CH and of
the diamond principle for stationary systems, there is a set `T` of stages with the following
property for the iteration which uses `A` at the stages in `T` and `B` at the others. If the
restrictions of lifted automorphisms are locally induced at the reflecting stages outside `T`, then
in the last model each automorphism of the subsets of `ω` modulo finite sets is induced by a
relation with finite rows. -/
theorem exists_mix_automorphismsInducedIn (hCH : CHIn M.carrier) (hD : DiamondStatIn M.carrier)
    (hA : Supplies A fun N Q ↦ IsPicIn N.carrier Q)
    (hAk : Supplies A fun N Q ↦ KeepsEscape N.carrier Q) (hAs : Supplies A Catching)
    (hB : Supplies B fun N Q ↦ IsPicIn N.carrier Q)
    (hBk : Supplies B fun N Q ↦ KeepsEscape N.carrier Q) :
    ∃ T, ∃ hT : T ∈ M.carrier, ∀ G, ∀ hG : IsGeneric (last (mix A B hT)) G,
      (∀ f ∈ M.carrier, IsName (last (mix A B hT)).P f → ∀ ξ (hξ : ξ ∈ aleph2In M.carrier),
        ξ ∉ T → CountablyBounded (M.extend _ hG).carrier ξ →
          StageReflects (mix A B hT) hξ hG f → LocallyInduced (At hξ hG).carrier (val G f)) →
      letI := (M.extend _ hG).model
      AutomorphismsInducedIn (M.extend _ hG).carrier := by
  have := M.model
  obtain ⟨T, hT, h1, h2⟩ := exists_reaching_split hD
  refine ⟨T, hT, fun G hG hloc ↦ automorphismsInducedIn_of_stages (allPic_mix hT hA hB) hCH
    (fun γ hγ K hK ↦ ?_) hG h2 h1
    (fun f hf hfn ξ hξ hξT ↦ hloc f hf hfn ξ hξ (ZFSet.mem_sdiff.mp hξT).2)
    fun ξ hξ hξT _ ↦ mix_of_mem hT hAs hξ hξT _⟩
  by_cases h : γ ∈ T
  exacts [mix_of_mem hT hAk hγ h hK, mix_of_notMem hT hBk hγ h hK]

/-- The preceding theorem for Cohen forcing at the stages in `T`. -/
theorem exists_cohen_automorphismsInducedIn (hCH : CHIn M.carrier) (hD : DiamondStatIn M.carrier)
    (hB : Supplies B fun N Q ↦ IsPicIn N.carrier Q)
    (hBk : Supplies B fun N Q ↦ KeepsEscape N.carrier Q) :
    let A := cohenSpec M aleph2In_mem isOrdinal_aleph2In
    ∃ T, ∃ hT : T ∈ M.carrier, ∀ G, ∀ hG : IsGeneric (last (mix A B hT)) G,
      (∀ f ∈ M.carrier, IsName (last (mix A B hT)).P f → ∀ ξ (hξ : ξ ∈ aleph2In M.carrier),
        ξ ∉ T → CountablyBounded (M.extend _ hG).carrier ξ →
          StageReflects (mix A B hT) hξ hG f → LocallyInduced (At hξ hG).carrier (val G f)) →
      letI := (M.extend _ hG).model
      AutomorphismsInducedIn (M.extend _ hG).carrier :=
  exists_mix_automorphismsInducedIn hCH hD (supplies_cohen_isPicIn M _ _)
    ((supplies_cohen_rowPreserving M _ _).mono fun _ _ h ↦ h.keepsEscape)
    (supplies_cohen_catching M _ _) hB hBk

end Mix

end TopologyByExample.TrivialGluing
