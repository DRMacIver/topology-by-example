/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.CaptureTheta.Quotient

/-!
# Generic restriction and Case 2 tree destruction

We prove the forcing-restriction bridge and the exact Case 2
tree-destruction theorem:

1. `restrictBelow_to_generic`: any generic filter `G` for
   `restrictBelow hx hm hB` generates a generic filter `G'` for
   `positiveOrder hx hm hp` with `B ∈ G'` and identical generic
   extension `(M.extend _ hG).carrier = (M.extend _ hG').carrier`.
2. `not_ccc_kills_tree`: if an intermediate model `U` between `V` and `W`
   (with `aleph1In W = aleph1In U = aleph1In V`) witnesses failure of
   `HasCCC U` for `order` of the decoded projection table of `X`, then
   no binary Souslin tree `S` in `W` can have `Numbered W S L (decode V (aleph1In W) X)`
   (contradicting `CaptureBranch.Numbered.tall` and `Tall.descend` in 4 lines).
3. `case2_kills_tree`: combining `dichotomy_tree_or_borel` Case 2 with
   `restrictBelow_to_generic` and `not_ccc_kills_tree` kills the target
   tree in every `ω₁`-preserving extension of `M[G]`.

This file was written by Gemini (Google's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing.CaptureBorelStep

open TransitiveModel CaptureVertices CaptureTraces CaptureStart CaptureBranch CaptureTheta
open CaptureWideModels

variable {V U W : Set ZFSet.{u}} [TransitiveModel V] [TransitiveModel U] [TransitiveModel W]
  {M : CTM.{u}} {G : Set ZFSet.{u}} {X m B Ω π S L : ZFSet.{u}}

/-- The upward closure of a `restrictBelow` generic inside `positiveOrder`. -/
def upwardFilter (P : ForcingPoset M.carrier) (G : Set ZFSet.{u}) : Set ZFSet.{u} :=
  { A ∈ P.P | ∃ C ∈ G, P.Le C A }

/-- A generic filter for `restrictBelow B` generates a generic filter for
`positiveOrder` containing `B`, with the exact same generic extension. -/
theorem restrictBelow_to_generic {hx : X ∈ M.carrier} {hm : m ∈ M.carrier}
    {hp : Positive M.carrier X m (tuples M.carrier X m)}
    {hB : B ∈ positives M.carrier X m}
    (hG : IsGeneric (restrictBelow hx hm hB) G) :
    ∃ hG' : IsGeneric (positiveOrder hx hm hp) (upwardFilter (positiveOrder hx hm hp) G),
      B ∈ upwardFilter (positiveOrder hx hm hp) G ∧
      (M.extend _ hG).carrier = (M.extend _ hG').carrier := by
  let R := restrictBelow hx hm hB
  let P := positiveOrder hx hm hp
  have hle_R {C D : ZFSet.{u}} : R.Le C D → P.Le C D := by
    intro h
    obtain ⟨hCp, -, hDp, -, hsub⟩ := restrictBelow_le.mp h
    exact Filling.pair_mem_pairSep.mpr ⟨hCp, hDp, hsub⟩
  have hsub_P : R.P ⊆ P.P := restrictBelow_sub_positiveOrder
  have hmem_G' {C : ZFSet.{u}} (hC : C ∈ G) : C ∈ upwardFilter P G :=
    ⟨hsub_P (hG.subset hC), C, hC, P.le_refl C (hsub_P (hG.subset hC))⟩
  have hG'_filter : IsFilter P (upwardFilter P G) := by
    refine ⟨fun _ h ↦ h.1,
      ⟨P.one_mem_P, R.one, hG.one_mem, P.le_one R.one (hsub_P R.one_mem_P)⟩, ?_, ?_⟩
    · intro A B hA hBP hAB
      obtain ⟨_, C, hC, hCA⟩ := hA
      exact ⟨hBP, C, hC, hCA.trans hAB⟩
    · intro A B hA hB'
      obtain ⟨_, C₁, hC₁, hC₁A⟩ := hA
      obtain ⟨_, C₂, hC₂, hC₂B⟩ := hB'
      obtain ⟨C, hC, hCC₁, hCC₂⟩ := hG.directed hC₁ hC₂
      exact ⟨C, hmem_G' hC, (hle_R hCC₁).trans hC₁A, (hle_R hCC₂).trans hC₂B⟩
  have hG'_gen : IsGeneric P (upwardFilter P G) := by
    refine ⟨hG'_filter, fun D hDM hDD ↦ ?_⟩
    let D' := ZFSet.sep (fun A ↦ ∃ C ∈ D, C ∈ P.P ∧ A ⊆ C) R.P
    have hPm : P.P ∈ M.carrier := P.P_mem
    have hD'M : D' ∈ M.carrier := sep_mem_of_definable (by zfdef) R.P_mem
    have hD'_dense : R.IsDense D' := by
      intro A hAR
      obtain ⟨C, hCD, hCA⟩ := hDD A (hsub_P hAR)
      have hCP : C ∈ P.P := hCA.mem_left
      have hCsubB : C ⊆ B := (Filling.pair_mem_pairSep.mp hCA).2.2.trans
        (mem_restrictBelow.mp hAR).2
      have hCR : C ∈ R.P := mem_restrictBelow.mpr ⟨hCP, hCsubB⟩
      have hCD' : C ∈ D' := ZFSet.mem_sep.mpr ⟨hCR, C, hCD, hCP, fun _ h ↦ h⟩
      have hle : R.Le C A := restrictBelow_le.mpr
        ⟨hCP, hCsubB, (mem_restrictBelow.mp hAR).1, (mem_restrictBelow.mp hAR).2,
          (Filling.pair_mem_pairSep.mp hCA).2.2⟩
      exact ⟨C, hCD', hle⟩
    obtain ⟨A, hAG, hAD'⟩ := hG.meets_dense D' hD'M hD'_dense
    obtain ⟨-, C, hCD, hCP, hAC⟩ := ZFSet.mem_sep.mp hAD'
    exact ⟨C, ⟨hCP, A, hAG, Filling.pair_mem_pairSep.mpr
      ⟨hsub_P (hG.subset hAG), hCP, hAC⟩⟩, hCD⟩
  refine ⟨hG'_gen, hmem_G' hG.one_mem, ?_⟩
  have h1 : (M.extend R hG).carrier ⊆ (M.extend P hG'_gen).carrier := by
    refine genericExtension_subset_of_mem _ hG.subset
      (subset_genericExtension P hG'_gen.one_mem) ?_
    have heq : genericSet R G =
        ZFSet.sep (fun A ↦ A ∈ R.P) (genericSet P (upwardFilter P G)) := by
      ext A
      rw [mem_genericSet hG.subset, ZFSet.mem_sep, mem_genericSet hG'_gen.subset]
      constructor
      · intro hA; exact ⟨hmem_G' hA, hG.subset hA⟩
      · rintro ⟨⟨_, C, hC, hCA⟩, hAR⟩
        have hle : R.Le C A := restrictBelow_le.mpr
          ⟨(mem_restrictBelow.mp (hG.subset hC)).1, (mem_restrictBelow.mp (hG.subset hC)).2,
            (mem_restrictBelow.mp hAR).1, (mem_restrictBelow.mp hAR).2,
            (Filling.pair_mem_pairSep.mp hCA).2.2⟩
        exact hG.upward hC hAR hle
    rw [heq]
    have hRM : R.P ∈ (M.extend P hG'_gen).carrier :=
      subset_genericExtension P hG'_gen.one_mem R.P_mem
    have hGPm : genericSet P (upwardFilter P G) ∈ (M.extend P hG'_gen).carrier :=
      genericSet_mem_genericExtension P hG'_gen.toIsFilter
    exact sep_mem_of_definable (by zfdef) hGPm
  have h2 : (M.extend P hG'_gen).carrier ⊆ (M.extend R hG).carrier := by
    refine genericExtension_subset_of_mem _ hG'_gen.subset
      (subset_genericExtension R hG.one_mem) ?_
    have heq : genericSet P (upwardFilter P G) =
        ZFSet.sep (fun A ↦ ∃ C ∈ genericSet R G, P.Le C A) P.P := by
      ext A
      rw [mem_genericSet hG'_gen.subset, ZFSet.mem_sep]
      constructor
      · rintro ⟨hAP, C, hC, hCA⟩
        exact ⟨hAP, C, (mem_genericSet hG.subset).mpr hC, hCA⟩
      · rintro ⟨hAP, C, hC, hCA⟩
        exact ⟨hAP, C, (mem_genericSet hG.subset).mp hC, hCA⟩
    rw [heq]
    have hPM : P.P ∈ (M.extend R hG).carrier := subset_genericExtension R hG.one_mem P.P_mem
    have hlem : P.le ∈ (M.extend R hG).carrier := subset_genericExtension R hG.one_mem P.le_mem
    have hGm : genericSet R G ∈ (M.extend R hG).carrier :=
      genericSet_mem_genericExtension R hG.toIsFilter
    exact sep_mem_of_definable (by
      unfold ForcingPoset.Le; zfdef) hPM
  exact Set.Subset.antisymm h1 h2

/-- If an intermediate model `U` between `V` and `W` (preserving `ω₁`) witnesses
that `CaptureBranch.order` of the decoded projection table of `X` fails ccc, then
no binary Souslin tree `S` in `W` can admit a numbering by that decoded table. -/
theorem not_ccc_kills_tree (hVU : V ⊆ U) (hUW : U ⊆ W)
    (hoU : aleph1In W = aleph1In U) (hoV : aleph1In U = aleph1In V)
    (hXV : X ∈ V) (hS : IsBinarySouslinTreeIn W S)
    (hd : Numbered W S L (decode V (aleph1In W) X))
    (hnot : ∀ J : CaptureGuides.Levels U (aleph1In U) (decode V (aleph1In U) X),
      ¬ HasCCC U (CaptureBranch.order J)) : False := by
  have _ := hS
  have _ := hVU
  have hΩ : aleph1In W ∈ V := (hoU.trans hoV).symm ▸ aleph1In_mem
  have hTallU : Tall U (aleph1In U) (decode V (aleph1In U) X) := by
    have h := hd.tall.descend hUW hoU (hVU (decode_mem hΩ hXV))
    have heq : aleph1In W = aleph1In U := hoU
    rwa [heq] at h
  exact hnot hTallU.levels hTallU.ccc

/-- Case 2 tree-destruction theorem: if a positive trace `B` forces `H.poset` to
fail ccc in every `positiveOrder`-generic containing `B`, then forcing with
`restrictBelow B` kills the decoded tree in every `ω₁`-preserving extension `W`
of `M[G]`. -/
theorem case2_kills_tree {hx : X ∈ M.carrier} {hm : m ∈ M.carrier}
    {hp : Positive M.carrier X m (tuples M.carrier X m)}
    {hB : B ∈ positives M.carrier X m}
    (H : Tall M.carrier Ω π)
    (hforce : ∀ G', ∀ hG' : IsGeneric (positiveOrder hx hm hp) G', B ∈ G' →
      ¬ HasCCC (M.extend _ hG').carrier (H.poset.lift (subset_genericExtension _ hG'.one_mem)))
    (hG : IsGeneric (restrictBelow hx hm hB) G)
    (hW : (M.extend _ hG).carrier ⊆ W)
    (hoW : aleph1In W = aleph1In (M.extend _ hG).carrier)
    (hoM : aleph1In (M.extend _ hG).carrier = aleph1In M.carrier)
    (hΩeq : Ω = aleph1In M.carrier) (hπeq : π = decode M.carrier Ω X)
    (hd : Numbered W S L (decode M.carrier (aleph1In W) X)) : False := by
  obtain ⟨hG', hBG', hext⟩ := restrictBelow_to_generic (hp := hp) hG
  have hnot' := hforce _ hG' hBG'
  have hnot : ¬ HasCCC (M.extend _ hG).carrier
      (H.poset.lift (subset_genericExtension _ hG.one_mem)) := by
    have hcast : ∀ (N₁ N₂ : CTM.{u})
        (h₁ : M.carrier ⊆ N₁.carrier) (h₂ : M.carrier ⊆ N₂.carrier),
        N₁ = N₂ → (¬ HasCCC N₂.carrier (H.poset.lift h₂)) →
        ¬ HasCCC N₁.carrier (H.poset.lift h₁) := by
      rintro _ _ _ _ rfl h; exact h
    exact hcast _ _ _ _ (CaptureWide.model_eq hext) hnot'
  have hMU : M.carrier ⊆ (M.extend _ hG).carrier := subset_genericExtension _ hG.one_mem
  have hΩW : aleph1In W = Ω := (hoW.trans hoM).trans hΩeq.symm
  have hd_eq : decode M.carrier (aleph1In W) X = π := by rw [hΩW, hπeq]
  rw [hd_eq] at hd
  have hTallU : Tall (M.extend _ hG).carrier Ω π := by
    have h := hd.tall.descend hW hoW (hMU H.levels.mem)
    rwa [hΩW] at h
  have hsub : ∀ p ∈ H.poset.P, p ∈ (CaptureBranch.order hTallU.levels).P := by
    intro p hp
    obtain ⟨hm, hh⟩ := (mem_order H.levels).mp hp
    exact (mem_order hTallU.levels).mpr ⟨hMU hm, hh⟩
  exact hnot fun A hA hanti ↦ hTallU.ccc A hA ⟨fun _ hp ↦ hsub _ (hanti.1 hp),
    fun p hp q hq hne hc ↦ hanti.2 p hp q hq hne (by
      have hp' := hanti.1 hp
      have hq' := hanti.1 hq
      exact (compatible H.levels hp' hq').mpr
        ((compatible hTallU.levels (hsub _ hp') (hsub _ hq')).mp hc))⟩

end TopologyByExample.Forcing.CaptureBorelStep
