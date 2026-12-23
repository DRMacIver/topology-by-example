/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.OpenProblems.Resolved.UniverseProperties.AutomorphismModels.Splitting.StageCohen
public import TopologyByExample.OpenProblems.Resolved.UniverseProperties.AutomorphismModels.Splitting.Tower
import TopologyByExample.Forcing.IndependentSplitting.StageBook

/-!
# Stages at which the tower can be built

Consider an iteration with finite supports of length `ω₂` over a model `M` of GCH and the diamond
principle for stationary systems, such that in the last model `ℵ₁` nowhere dense sets do not cover
Cantor space. Let `F` in the last model lift an automorphism of `P(ω)/Fin` which is not induced by a
relation. Then there is a stage `α < ω₂` which is filtered by earlier stages, at which `F` is
computed from the guess, and such that `F` reflects to the stage `α` and to the filtration
(`exists_filtered_guess`). These are the hypotheses of `exists_codedRun` apart from `Splits`.

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver.
-/

public section

universe u

open Set

namespace TopologyByExample.TrivialAutomorphisms

open OpenProblems.Solutions.OcaTrivial Forcing Forcing.TransitiveModel Forcing.Book
  Forcing.MillerReflect Forcing.OCAZFC Forcing.PartitionForcing Forcing.FilterMiller
  IndependentSplitting

section Below

variable {N W V : Set ZFSet.{u}} [TransitiveModel N] [TransitiveModel W]
  {F : ZFSet.{u}}

theorem below_below (hN : N ⊆ W) : below N (below W F) = below N F := by
  ext z
  rw [below, below, below, ZFSet.mem_sep, ZFSet.mem_sep, ZFSet.mem_sep]
  refine and_congr_right fun hz ↦ and_iff_right ?_
  obtain ⟨x, hx, y, hy, rfl⟩ := ZFSet.mem_prod.mp hz
  exact ZFSet.pair_mem_prod.mpr ⟨powersetIn_mono hN hx, powersetIn_mono hN hy⟩

/-- A function which reflects to `N` also reflects to `N` as a function of a larger model. -/
theorem ReflectsTo.below (hN : N ⊆ W) (h : ReflectsTo N F) :
    ReflectsTo N (TrivialAutomorphisms.below W F) := by
  have he := below_below (F := F) hN
  exact ⟨he.symm ▸ h.mem, he.symm ▸ h.func, he.symm ▸ h.lifts⟩

omit [TransitiveModel N] in
theorem ReflectsTo.inducedOn_below (hN : N ⊆ W) (h : ReflectsTo W F) (hF : Forcing.IsFunction F)
    {a : Set ℕ} {g : Set (ℕ × ℕ)} :
    InducedOn N (ofFun (TrivialAutomorphisms.below W F)) a g ↔ InducedOn N (ofFun F) a g :=
  and_congr_right fun _ ↦ forall_congr' fun Δ ↦ forall_congr' fun hΔ ↦ by
    rw [h.ofFun_below hF (hN hΔ)]

omit [TransitiveModel N] in
/-- If the induced parts of `F` are the same in the last model and in the models `N ⊆ W`, then they
are the same in `N` and in `W`. -/
theorem LocalTo.below (hNW : N ⊆ W) (hWV : W ⊆ V) (h : ReflectsTo W F) (hF : Forcing.IsFunction F)
    (h1 : LocalTo N V (ofFun F)) (h2 : LocalTo W V (ofFun F)) :
    LocalTo N W (ofFun (TrivialAutomorphisms.below W F)) := by
  refine ⟨fun a g ha hg hi ↦ ?_, fun a ha ⟨g, hg, hi⟩ ↦ ?_⟩
  · rw [h.inducedOn_below hNW hF] at hi
    rw [h.inducedOn_below (fun _ h ↦ h) hF]
    exact (h1.extend a g ha hg hi).mono hWV Subset.rfl
  · rw [h.inducedOn_below (fun _ h ↦ h) hF] at hi
    obtain ⟨g', hg', hi'⟩ := h1.exists_mem a ha ⟨g, hWV hg, h2.extend a g (hNW ha) hg hi⟩
    exact ⟨g', hg', (h.inducedOn_below (fun _ h ↦ h) hF).mpr (hi'.mono hWV Subset.rfl)⟩

/-- A function which is not induced in the last model is not induced in `W`. -/
theorem LocalTo.not_ind_below (h : ReflectsTo W F) (hF : Forcing.IsFunction F)
    (h2 : LocalTo W V (ofFun F)) (hWV : W ⊆ V) {a : Set ℕ} (ha : FilterMiller.Real W a)
    (hn : ¬ Ind V (ofFun F) a) : ¬ Ind W (ofFun (TrivialAutomorphisms.below W F)) a :=
  fun ⟨g, hg, hi⟩ ↦ hn ⟨g, hWV hg,
    h2.extend a g ha hg ((h.inducedOn_below (fun _ h ↦ h) hF).mp hi)⟩

end Below

variable {M : CTM.{u}} {B : Book M} {G : Set ZFSet.{u}} {E F : ZFSet.{u}}
  (hG : IsGeneric (B.poset B.index_top) G)

/-- **Good stages.** For a lifted automorphism in the last model, each stage of uncountable
cofinality which passes a closure test in the ground model has a filtration by earlier stages to
which the automorphism reflects. -/
theorem exists_stageTest (hE : RealNames M.carrier E) (hCH : CHIn M.carrier)
    (hcov : ¬ MeagreCoveringEqAleph1In (St hG B.index_top)) (hFm : F ∈ St hG B.index_top)
    (hF : ZFSet.IsFunc (powersetIn (St hG B.index_top) ZFSet.omega)
      (powersetIn (St hG B.index_top) ZFSet.omega) F)
    (hL : LiftsAut (powersetIn (St hG B.index_top) ZFSet.omega) ZFSet.omega F) :
    ∃ P, ClosureTest M.carrier P ∧ ∀ α, ∀ hα : α ∈ aleph2In M.carrier,
      CountablyBounded M.carrier α → ClosedFor P α →
        LocalTo (St hG (B.index_lt hα)) (St hG B.index_top) (ofFun F) ∧
        ∃ m, CofinalSeq M.carrier α m ∧
          Filtration (St hG (B.index_lt hα)) (fun ε ↦ stage hG (apply m ε)) ∧
          Reflecting (St hG (B.index_lt hα)) (fun ε ↦ stage hG (apply m ε))
            (below (St hG (B.index_lt hα)) F) := by
  have hFf := isFunction_of_isFunc hF
  obtain ⟨f, f', hc⟩ := exists_coding hG hE hFm hF hL
  obtain ⟨P₁, hP₁, h1⟩ := exists_localTest hG hE hCH hFm hF
  obtain ⟨P₂, hP₂, h2⟩ := exists_cohenTest hG hE hCH hcov
  have hP := ((hc.closureTest hE hCH).and hP₁).and hP₂
  refine ⟨_, hP.and hP.limit, fun α hα hb hcl ↦ ?_⟩
  have href {μ : ZFSet.{u}} (hμ : μ ∈ aleph2In M.carrier) (hb : CountablyBounded M.carrier μ)
      (hcl : ClosedFor (fun x y ↦ (CodeClosed M.carrier E f f' x y ∧ P₁ x y) ∧ P₂ x y) μ) :
      ReflectsTo (St hG (B.index_lt hμ)) F ∧
        LocalTo (St hG (B.index_lt hμ)) (St hG B.index_top) (ofFun F) :=
    ⟨(hc.reflectsTo hG hE hF hL hμ hb (hcl.mono fun _ _ h ↦ h.1.1)).1,
      h1 μ hμ hb (hcl.mono fun _ _ h ↦ h.1.2)⟩
  obtain ⟨h3, h4⟩ := href hα hb (hcl.mono fun _ _ h ↦ h.1)
  have hd : Definable1 M.carrier (fun μ ↦ CountablyBounded M.carrier μ ∧
      ClosedFor (fun x y ↦ (CodeClosed M.carrier E f f' x y ∧ P₁ x y) ∧ P₂ x y) μ) := by
    have h5 := hP.definable
    have h6 := definable1_countablyBounded (M := M.carrier)
    unfold ClosedFor
    zfdef [h5, h6]
  obtain ⟨m, hm, hmP⟩ := exists_cofinal_stages hα hb hd fun β hβ ↦ by
    obtain ⟨γ, -, hβγ, -, μ, hμ, hγμ, h⟩ := hcl β hβ
    have hμo := isOrdinal_aleph2In.mem (isOrdinal_aleph2In.isTransitive _ hα hμ)
    exact ⟨μ, hμ, hμo.isTransitive _ hγμ hβγ, h⟩
  have htop := st_mono hG B.index_top (B.index_lt hα) (B.index_subset (B.index_lt hα))
  have hfil := filtration_stage hG hα hm fun ε hε ↦
    h2 α hα (hcl.mono fun _ _ h ↦ h.1.2) _ (apply_mem_codomain hm.func hε)
  have he := aleph1_st hG (B.index_lt hα)
  have hst (ε : ZFSet.{u}) (hε : ε ∈ aleph1In (St hG (B.index_lt hα))) :
      ReflectsTo (stage hG (apply m ε)) F ∧
        LocalTo (stage hG (apply m ε)) (St hG B.index_top) (ofFun F) := by
    rw [he] at hε
    have hμ := hm.apply_mem hα hε
    obtain ⟨hb', hcl'⟩ := hmP ε hε
    obtain ⟨h5, h6⟩ := href hμ hb' hcl'
    have key (N N' : Set ZFSet.{u}) [i : TransitiveModel N] [i' : TransitiveModel N']
        (h : N = N') (h5 : ReflectsTo N' F) : ReflectsTo N F := by
      subst h
      exact h5
    exact ⟨key _ _ (stage_eq hG hμ) h5, by rw [stage_eq hG hμ]; exact h6⟩
  refine ⟨h4, m, hm, hfil, h3.mem, h3.func, h3.lifts, fun ε hε ↦ ?_, fun ε hε ↦ ?_⟩
  · exact (hst ε hε).1.below (hfil.sub ε hε)
  · exact (hst ε hε).2.below (hfil.sub ε hε) htop h3 hFf h4

/-- **Guessing with a filtration.** Let `M` satisfy GCH and the diamond principle for stationary
systems. There are in `M` an enumeration `E` of names for reals and a sequence `g` with the
following property. Take a finite support iteration of length `ω₂` in whose last model `ℵ₁` nowhere
dense sets do not cover Cantor space, and a lifted automorphism `F` of the last model which is not
induced by a relation. Then for each closure test `P` there is a closed stage `α < ω₂` of
uncountable cofinality to which `F` reflects, with restriction computed from the guess `g α`, which
satisfies the continuum hypothesis and is filtered by earlier stages to which `F` reflects, and
in which the restriction of `F` is not induced. -/
theorem exists_filtered_guess (hGCH : GCHIn M.carrier) (hD : DiamondStatIn M.carrier) :
    ∃ E g, RealNames M.carrier E ∧ g ∈ M.carrier ∧
      ZFSet.IsFunc (aleph2In M.carrier)
        (powersetIn M.carrier (ZFSet.prod (aleph2In M.carrier) (aleph2In M.carrier))) g ∧
      ∀ (B : Book M) (G : Set ZFSet.{u}) (hG : IsGeneric (B.poset B.index_top) G),
        ¬ MeagreCoveringEqAleph1In (St hG B.index_top) → ∀ F ∈ St hG B.index_top,
          ZFSet.IsFunc (powersetIn (St hG B.index_top) ZFSet.omega)
            (powersetIn (St hG B.index_top) ZFSet.omega) F →
          LiftsAut (powersetIn (St hG B.index_top) ZFSet.omega) ZFSet.omega F →
          ¬ Ind (St hG B.index_top) (ofFun F) univ → ∀ P, ClosureTest M.carrier P →
            ∃ α, ∃ hα : α ∈ aleph2In M.carrier, CountablyBounded M.carrier α ∧ ClosedFor P α ∧
              CHIn (St hG (B.index_lt hα)) ∧ ReflectsTo (St hG (B.index_lt hα)) F ∧
              LocalTo (St hG (B.index_lt hα)) (St hG B.index_top) (ofFun F) ∧
              below (St hG (B.index_lt hα)) F = decode (St hG (B.index_lt hα)) E
                (gs (G := G) (B.index_lt hα)) α (apply g α) ∧
              ¬ Ind (St hG (B.index_lt hα)) (ofFun (below (St hG (B.index_lt hα)) F)) univ ∧
              ∃ m, CofinalSeq M.carrier α m ∧
                Filtration (St hG (B.index_lt hα)) (fun ε ↦ stage hG (apply m ε)) ∧
                Reflecting (St hG (B.index_lt hα)) (fun ε ↦ stage hG (apply m ε))
                  (below (St hG (B.index_lt hα)) F) := by
  obtain ⟨E, g, hE, hg, hgf, h⟩ := exists_guess hGCH hD
  have hCH := gchIn_implies_chIn hGCH
  refine ⟨E, g, hE, hg, hgf, fun B G hG hcov F hFm hF hL hn P hP ↦ ?_⟩
  obtain ⟨Q, hQ, hQs⟩ := exists_stageTest hG hE hCH hcov hFm hF hL
  obtain ⟨α, hα, hb, hcl, hr, hgα, -⟩ := h B G hG F hFm hF hL _ (hP.and hQ)
  obtain ⟨hl, h1⟩ := hQs α hα hb (hcl.mono fun _ _ h ↦ h.2)
  refine ⟨α, hα, hb, hcl.mono fun _ _ h ↦ h.1, chIn_stage hCH B hα (res_gen hG (B.index_lt hα)),
    hr, hl, hgα, ?_, h1⟩
  exact hl.not_ind_below hr (isFunction_of_isFunc hF)
    (st_mono hG B.index_top (B.index_lt hα) (B.index_subset (B.index_lt hα)))
      (STerm.real (STerm.setOf (P := fun (_ : ℕ) _ ↦ True) (Term.eq (.const 0) (.const 0) |>.of_iff
        fun _ _ ↦ by simp))) hn

end TopologyByExample.TrivialAutomorphisms
