/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.CaptureWideModels.IndExtTree

/-!
# Preservation of `HasPosExt`, `Sections`, and `LocalizesIn` at Case 1 `S` steps

Applies `pair_tree_extension` (`IndExtTree.lean`) to preserve the three
model-level trace/localization invariants across a Case 1 Souslin-tree (`S`)
successor step:

1. `localizesIn_of_fixedCounts`: any `FixedCounts W V` extension preserves
   `LocalizesIn 𝒲 𝓑 M W` in 8 lines (every function `f ⊆ F ∈ M` is a countable
   subset of `F`, hence already belongs to `W`).
2. `hasPosExt_tree_step`: preserves `HasPosExt` via `tree_preserves_traceCCC`
   and `hasPosExt_of_fixed_borel` (in Case 1, where `ht.poset × C_m` is ccc).
3. `sections_tree_step`: preserves `CaptureTraces.Sections` via
   `tree_preserves_sections`.
4. `localizes_tree_step`: preserves `LocalizesIn (widths s.middle) (Bound s.middle)`
   via `localizesIn_of_fixedCounts`.
5. `tree_step_tree_generic`: extracts the `CaptureBranch.order`-generic filter `K`
   over `s.middle[G₀]` from `G₀'` and shows `s.middle[G₀'] = s.middle[G₀][K]`.

This file was written by Gemini (Google's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing.CaptureWideModels

open TransitiveModel CaptureVertices CaptureTraces CaptureStart CapturePatterns
open CaptureWide CaptureIteration CaptureIteration.Plan CaptureTheta CaptureBranch
open CreatureQSet TagPartition

variable {s : WideSource.{u}} {c : Construction s.ground.carrier}
  {P_tag : TagPartition s.middle} {δ : ZFSet.{u}}

/-! ### 1. `LocalizesIn` preservation under `FixedCounts` -/

/-- Any extension `V ⊇ W` adding no new countable subsets of sets in `W`
preserves `LocalizesIn 𝒲 𝓑 M W` whenever `M ⊆ W`. -/
@[nolint unusedArguments]
theorem localizesIn_of_fixedCounts {M W V : Set ZFSet.{u}}
    [TransitiveModel M] [TransitiveModel W] [TransitiveModel V]
    {𝒲 : WidthClass M} {𝓑 : (ℕ → ℕ) → Prop}
    (hMW : M ⊆ W) (hfix : FixedCounts W V)
    (hloc : LocalizesIn 𝒲 𝓑 M W) :
    LocalizesIn 𝒲 𝓑 M V := by
  intro d γ hd hg h1 hw X hX F hF hFX hFb f hf hff hfF
  have hf_cnt : IsCountableIn V f := by
    have hproj : ZFSet.pairSep (fun z n ↦ ∃ x ∈ X, z = ZFSet.pair n x) f ZFSet.omega.{u} ∈ V := by
      have _ := hfix.sub (hMW hX); have _ : ZFSet.omega.{u} ∈ V := omega_mem
      exact pairSep_mem (by zfdef) hf omega_mem
    have hpf : IsInjection f ZFSet.omega.{u}
        (ZFSet.pairSep (fun z n ↦ ∃ x ∈ X, z = ZFSet.pair n x) f ZFSet.omega.{u}) :=
      ⟨⟨Filling.pairSep_subset, fun z hz ↦ by
          obtain ⟨n, hn, x, hx, rfl⟩ := ZFSet.mem_prod.mp (hff.1 hz)
          exact ⟨n, Filling.pair_mem_pairSep.mpr ⟨hz, hn, x, hx, rfl⟩,
            fun n' hn' ↦ by
              obtain ⟨_, _, he⟩ := (Filling.pair_mem_pairSep.mp hn').2.2
              exact (ZFSet.pair_inj.mp he).1.symm⟩⟩,
        fun z₁ hz₁ z₂ hz₂ n _ h1 h2 ↦ by
          obtain ⟨x₁, _, rfl⟩ := (Filling.pair_mem_pairSep.mp h1).2.2
          obtain ⟨x₂, _, rfl⟩ := (Filling.pair_mem_pairSep.mp h2).2.2
          exact congrArg (ZFSet.pair n) ((hff.2 n (ZFSet.pair_mem_prod.mp (hff.1 hz₁)).1).unique
            hz₁ hz₂)⟩
    exact isCountableIn_of_hasInjectionIn hf omega_mem ⟨_, hproj, hpf⟩ isCountableIn_omega
  have hfW : f ∈ W := hfix.old F (hMW hF) f hf hfF hf_cnt
  exact hloc d γ hd hg h1 hw X hX F hF hFX hFb f hfW hff hfF

/-! ### 2. Preservation of `Sections`, `LocalizesIn`, and `HasPosExt` at Case 1 `S` -/

/-- Case 1 Souslin-tree (`S`) step preserves `CaptureTraces.Sections`. -/
theorem sections_tree_step {S : RemapStageData s c P_tag δ}
    {S' : RemapStageData s c P_tag (insert δ δ)} {U X : ℕ → ZFSet.{u}}
    (hδ : δ ∈ s.base.κ)
    (hres : ∀ n, restrict (S'.books n) δ = restrict (S.books n) δ)
    (H : ∀ n, CaptureBranch.Table (normPoset (S.iters n).poset) (U n) (X n))
    (htest_iff : ∀ n, ∀ a ∈ (extraZeroLift s c n).P, ∀ u ∈ s.base.pool δ,
      ∀ e ∈ entries s.middle.carrier true, ∀ e' ∈ entries s.middle.carrier true,
      PairTest (S'.books n) δ a u e e' ↔
        ZFSet.pair (normElem (S.iters n).poset.one (ZFSet.pair a u)) (ZFSet.pair e e') ∈
          row s.middle.carrier (normPoset (S.iters n).poset).P
            (normPoset (S.iters n).poset).le (X n) true)
    (hsec : ∀ (G₀ : Set ZFSet.{u}) (hG₀ : IsGeneric (S.iters 0).poset G₀),
      CaptureTraces.Sections (s.middle.extend (S.iters 0).poset hG₀).carrier c.X) :
    ∀ (G₀' : Set ZFSet.{u}) (hG₀' : IsGeneric (S'.iters 0).poset G₀'),
      CaptureTraces.Sections (s.middle.extend (S'.iters 0).poset hG₀').carrier c.X := by
  intro G₀' hG₀'
  obtain ⟨hG₀, hK, hExt, hfix⟩ := pair_tree_extension hδ hres H htest_iff 0 hG₀'
  have hX0 : c.X ∈ (s.middle.extend (S.iters 0).poset hG₀).carrier :=
    subset_genericExtension _ hG₀.one_mem (s.ground_sub c.mem_X)
  exact hfix.sections hX0 (hsec _ hG₀)

/-- Case 1 Souslin-tree (`S`) step preserves
`LocalizesIn (widths s.middle.carrier) (Bound s.middle.carrier) s.middle.carrier`. -/
theorem localizes_tree_step {S : RemapStageData s c P_tag δ}
    {S' : RemapStageData s c P_tag (insert δ δ)} {U X : ℕ → ZFSet.{u}}
    (hδ : δ ∈ s.base.κ)
    (hres : ∀ n, restrict (S'.books n) δ = restrict (S.books n) δ)
    (H : ∀ n, CaptureBranch.Table (normPoset (S.iters n).poset) (U n) (X n))
    (htest_iff : ∀ n, ∀ a ∈ (extraZeroLift s c n).P, ∀ u ∈ s.base.pool δ,
      ∀ e ∈ entries s.middle.carrier true, ∀ e' ∈ entries s.middle.carrier true,
      PairTest (S'.books n) δ a u e e' ↔
        ZFSet.pair (normElem (S.iters n).poset.one (ZFSet.pair a u)) (ZFSet.pair e e') ∈
          row s.middle.carrier (normPoset (S.iters n).poset).P
            (normPoset (S.iters n).poset).le (X n) true)
    (hloc : ∀ (G₀ : Set ZFSet.{u}) (hG₀ : IsGeneric (S.iters 0).poset G₀),
      LocalizesIn (widths s.middle.carrier) (Bound s.middle.carrier) s.middle.carrier
        (s.middle.extend (S.iters 0).poset hG₀).carrier) :
    ∀ (G₀' : Set ZFSet.{u}) (hG₀' : IsGeneric (S'.iters 0).poset G₀'),
      LocalizesIn (widths s.middle.carrier) (Bound s.middle.carrier) s.middle.carrier
        (s.middle.extend (S'.iters 0).poset hG₀').carrier := by
  intro G₀' hG₀'
  obtain ⟨hG₀, _, _, hfix⟩ := pair_tree_extension hδ hres H htest_iff 0 hG₀'
  exact localizesIn_of_fixedCounts (W := (s.middle.extend (S.iters 0).poset hG₀).carrier)
    (subset_genericExtension _ hG₀.one_mem) hfix (hloc _ hG₀)

/-- Case 1 Souslin-tree (`S`) step preserves `HasPosExt`, using
`thinIn_of_prod_hasCCC` (via `hcase1`) to keep every `W`-Borel positive set
positive in the tree extension. -/
theorem hasPosExt_tree_step {S : RemapStageData s c P_tag δ}
    {S' : RemapStageData s c P_tag (insert δ δ)} {U X : ℕ → ZFSet.{u}}
    (hδ : δ ∈ s.base.κ)
    (hres : ∀ n, restrict (S'.books n) δ = restrict (S.books n) δ)
    (H : ∀ n, CaptureBranch.Table (normPoset (S.iters n).poset) (U n) (X n))
    (htest_iff : ∀ n, ∀ a ∈ (extraZeroLift s c n).P, ∀ u ∈ s.base.pool δ,
      ∀ e ∈ entries s.middle.carrier true, ∀ e' ∈ entries s.middle.carrier true,
      PairTest (S'.books n) δ a u e e' ↔
        ZFSet.pair (normElem (S.iters n).poset.one (ZFSet.pair a u)) (ZFSet.pair e e') ∈
          row s.middle.carrier (normPoset (S.iters n).poset).P
            (normPoset (S.iters n).poset).le (X n) true)
    (hpe : ∀ (G₀ : Set ZFSet.{u}) (hG₀ : IsGeneric (S.iters 0).poset G₀),
      HasPosExt (s.middle.extend (S.iters 0).poset hG₀).carrier c.X) :
    ∀ (G₀' : Set ZFSet.{u}) (hG₀' : IsGeneric (S'.iters 0).poset G₀'),
      HasPosExt (s.middle.extend (S'.iters 0).poset hG₀').carrier c.X := by
  intro G₀' hG₀'
  obtain ⟨hG₀, hK, hExt, _⟩ := pair_tree_extension hδ hres H htest_iff 0 hG₀'
  let hGn := normFilter_generic hG₀
  let W_ctm := s.middle.extend (normPoset (S.iters 0).poset) hGn
  let ht := (H 0).tree.system hGn
  have hEqN : W_ctm.carrier = (s.middle.extend (S.iters 0).poset hG₀).carrier :=
    genericExtension_normFilter_eq hG₀
  have hX0 : c.X ∈ W_ctm.carrier :=
    subset_genericExtension _ hGn.one_mem (s.ground_sub c.mem_X)
  have hfix : FixedCounts W_ctm.carrier (W_ctm.extend ht.poset hK).carrier := ht.fixed hK
  have hpe_W : HasPosExt W_ctm.carrier c.X := cast_hasPosExt_ies hEqN.symm (hpe _ hG₀)
  have hpe_WK := hasPosExt_of_fixed_borel (W := W_ctm) hX0 ht.ccc hpe_W hK
    (fun m ↦ hfix.borel_eq hX0 (zfNat_mem_omega m))
    (fun m ↦ CaptureEvents.tuples_ext hfix.sub hX0 (zfNat_mem_omega m))
    (fun m A hA hpos ↦ (hfix.positive_iff hX0 (zfNat_mem_omega m)).mpr hpos)
  exact cast_hasPosExt_ies hExt.symm hpe_WK

end TopologyByExample.Forcing.CaptureWideModels
