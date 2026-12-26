/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.HechlerQSet.Separate
public import TopologyByExample.Forcing.TowerQSet.Book
import TopologyByExample.Forcing.MixedIteration.Basic
import TopologyByExample.Forcing.MixedIteration.Book
import TopologyByExample.Forcing.Examples.SigmaCentredModel7a
import TopologyByExample.Forcing.Examples.SigmaCentredModel7b
import TopologyByExample.Forcing.Examples.SigmaCentredPart2Base
import TopologyByExample.Forcing.HechlerIteration.Poset
import TopologyByExample.Forcing.Iteration.Listing
import TopologyByExample.Forcing.FSRandom.Cichon

/-!
# The splitting number after Laver-Prikry forcing

The values of a generic function for the Laver-Prikry poset of an ultrafilter form an infinite set
which is almost contained in each member of the ultrafilter. Hence no set of the previous model
splits it. If such posets are used cofinally often in an iteration of length `ω₂` then the splitting
number is greater than `ℵ₁`.

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver.
-/

public section

universe u

namespace TopologyByExample.Forcing.Tower

open TransitiveModel Hechler Avoid

variable {N : Set ZFSet.{u}} [TransitiveModel N] {A O U R e H X : ZFSet.{u}}

/-- The generic values are infinitely many. -/
theorem often_values (h : IsCopy (dual N U) R O e) (hUN : U ∈ N) (hU : Good N A O U)
    (hO : O ∈ N) (he : e ∈ N)
    (hgen : ∀ D ∈ N, (∀ ξ ∈ O, ∃ η ∈ D, η ∈ O ∧ ZFSet.pair η ξ ∈ R) → ∃ ξ ∈ H, ξ ∈ D) :
    Often (· ∈ values (dual N U) e H) := by
  have hw : ZFSet.omega.{u} ∈ N := omega_mem
  intro m hm
  let D := ZFSet.sep (fun ζ ↦ ∃ s ∈ FS.{u}, ∃ φ ∈ dual N U,
    ZFSet.pair ζ (ZFSet.pair s φ) ∈ e ∧ ∃ k ∈ ZFSet.omega.{u}, m ∈ k ∧ k ∈ ran s) O
  have hD : D ∈ N := by
    refine sep_mem_of_definable (((PureDelta0.bex.{u} 1 (PureDelta0.bex 3
      ((pair_pair_mem 2 1 0 5).and (PureDelta0.bex 6 ((PureDelta0.mem 8 0).and
        (PureDelta0.mem_ran 0 2)))))).toDefinable1 (M := N)
        [FS, dual N U, e, ZFSet.omega, m] fun z hz ↦ ?_).of_iff fun _ _ ↦ Iff.rfl) hO
    simp only [List.mem_cons, List.not_mem_nil, or_false] at hz
    rcases hz with rfl | rfl | rfl | rfl | rfl
    exacts [FS_mem, dual_mem hUN, he, hw, trans hw hm]
  obtain ⟨ζ, hζ, hζD⟩ := hgen D hD fun η hη ↦ by
    obtain ⟨s, hs, φ, hφ, hc⟩ := h.total η hη
    obtain ⟨E, hE, hEφ⟩ := (mem_dual.mp hφ).2.2 s hs
    obtain ⟨k, hk, hmk, hkE⟩ := (hU.infinite E hE).2 m hm
    have hsk := snoc_mem_finSeqs hs hk
    obtain ⟨ζ, hζ, hc'⟩ := h.surj _ hsk φ hφ
    exact ⟨ζ, ZFSet.mem_sep.mpr ⟨hζ, _, hsk, φ, hφ, hc', k, hk, hmk,
      mem_ran.mpr ⟨_, mem_snoc.mpr (.inl rfl)⟩⟩, hζ,
        (h.le_iff ζ hζ η hη _ hsk s hs φ hφ φ hφ hc' hc).mpr (.step hs hk (hEφ k hkE))⟩
  obtain ⟨-, s, hs, φ, hφ, hc, k, hk, hmk, hks⟩ := ZFSet.mem_sep.mp hζD
  exact ⟨k, hk, hmk, ZFSet.mem_sep.mpr ⟨hk, ζ, hζ, s, hs, φ, hφ, hc, hks⟩⟩

/-- The generic values are almost contained in each member of the ultrafilter. -/
theorem values_almost_subset (h : IsCopy (dual N U) R O e) (hUN : U ∈ N)
    (hU : Good N A O U) (hO : O ∈ N) (he : e ∈ N) (hHO : H ⊆ O)
    (hdir : ∀ ξ ∈ H, ∀ η ∈ H, ∃ ζ ∈ H, ZFSet.pair ζ ξ ∈ R ∧ ZFSet.pair ζ η ∈ R)
    (hgen : ∀ D ∈ N, (∀ ξ ∈ O, ∃ η ∈ D, η ∈ O ∧ ZFSet.pair η ξ ∈ R) → ∃ ξ ∈ H, ξ ∈ D)
    (hX : X ∈ U) : ∃ c ∈ ZFSet.omega.{u}, ∀ k ∈ values (dual N U) e H, k ∉ X → k ∈ c := by
  have hw : ZFSet.omega.{u} ∈ N := omega_mem
  have hF := dual_mem hUN
  let ψ := ZFSet.pairSep (fun _ k ↦ k ∉ X) FS ZFSet.omega
  have hψN : ψ ∈ N := pairSep_mem (((PureDelta0.mem 1 2).not.toDefinable2 (M := N) [X]
    (by simp [trans hUN hX])).of_iff fun _ _ ↦ Iff.rfl) FS_mem hw
  have hψ : ψ ∈ dual N U := mem_dual.mpr ⟨hψN, Filling.pairSep_subset, fun u _ ↦
    ⟨X, hX, fun k hk hp ↦ (pair_mem_pairSep.mp hp).2.2 hk⟩⟩
  let D := ZFSet.sep (fun ζ ↦ ∃ s ∈ FS.{u}, ∃ φ ∈ dual N U,
    ZFSet.pair ζ (ZFSet.pair s φ) ∈ e ∧ ψ ⊆ φ) O
  have hD : D ∈ N := by
    refine sep_mem_of_definable (((PureDelta0.bex.{u} 1 (PureDelta0.bex 3
      ((pair_pair_mem 2 1 0 5).and (PureDelta0.subset 6 0)))).toDefinable1 (M := N)
        [FS, dual N U, e, ψ] fun z hz ↦ ?_).of_iff fun _ _ ↦ Iff.rfl) hO
    simp only [List.mem_cons, List.not_mem_nil, or_false] at hz
    rcases hz with rfl | rfl | rfl | rfl
    exacts [FS_mem, hF, he, hψN]
  obtain ⟨ζ, hζ, hζD⟩ := hgen D hD fun η hη ↦ by
    obtain ⟨s, hs, φ, hφ, hc⟩ := h.total η hη
    have hu := union_dual hU.directed hφ hψ
    obtain ⟨ζ, hζ, hc'⟩ := h.surj s hs _ hu
    exact ⟨ζ, ZFSet.mem_sep.mpr ⟨hζ, s, hs, _, hu, hc', fun _ h ↦ ZFSet.mem_union.mpr (.inr h)⟩,
      hζ, (h.le_iff ζ hζ η hη s hs s hs _ hu φ hφ hc' hc).mpr
        (.of_subset fun _ h ↦ ZFSet.mem_union.mpr (.inl h))⟩
  obtain ⟨hζO, s, hs, φ, hφ, hc, hψφ⟩ := ZFSet.mem_sep.mp hζD
  obtain ⟨c, hcw, hb⟩ := exists_bound_ran hs
  refine ⟨c, hcw, fun k hkL hkX ↦ ?_⟩
  obtain ⟨hk, η, hη, t, ht, χ, hχ, hc', hkt⟩ := ZFSet.mem_sep.mp hkL
  obtain ⟨θ, hθ, h1, h2⟩ := hdir ζ hζ η hη
  obtain ⟨r, hr, ρ, hρ, hc''⟩ := h.total θ (hHO hθ)
  have h1 := (h.le_iff θ (hHO hθ) ζ hζO r hr s hs ρ hρ φ hφ hc'' hc).mp h1
  have h2 := (h.le_iff θ (hHO hθ) η (hHO hη) r hr t ht ρ hρ χ hχ hc'' hc').mp h2
  have hkr : k ∈ ran r := let ⟨i, hi⟩ := mem_ran.mp hkt; mem_ran.mpr ⟨i, h2.1 hi⟩
  rcases value_cases hs hr h1.1 hkr with hks | ⟨v, hv, hsv, hvr⟩
  · exact hb k hks
  · exact (h1.2.2 v hv k hk hsv hvr
      (hψφ (pair_mem_pairSep.mpr ⟨hv, hk, hkX⟩))).elim

/-- If copies of the Laver-Prikry posets are used cofinally often, and the sequence `A` is narrow at
every stage, then the splitting number is not `ℵ₁`. -/
theorem not_splittingNumberEqAleph1In (M : CTM.{u}) (hCH : CHIn M.carrier) {book A : ZFSet.{u}}
    (hb : book ∈ M.carrier)
    (hbf : ZFSet.IsFunc (aleph2In M.carrier) (fsNicePreorders M.carrier) book)
    (hA : A ∈ M.carrier)
    (hs : ∀ (α : ZFSet.{u}) (hα : α ∈ aleph2In M.carrier) (K : Set ZFSet.{u})
      (hK : IsGeneric (FSBook.before M hb hbf hα) K),
        Narrow (M.extend _ hK).carrier A (aleph1In M.carrier))
    (hcof : ∀ α₀ ∈ aleph2In M.carrier, ∃ (α : ZFSet.{u}) (hα : α ∈ aleph2In M.carrier), α₀ ∈ α ∧
      AlwaysPrikry M hb hbf A (apply book α) hα)
    {G : Set ZFSet.{u}} (hG : IsGeneric (fsIterPoset M.carrier book hb hbf (aleph2In M.carrier)
      (ZFSet.mem_insert _ _)) G) :
    ¬ SplittingNumberEqAleph1In (M.extend _ hG).carrier := by
  have hw : ZFSet.omega.{u} ∈ M.carrier := omega_mem
  have hsub : M.carrier ⊆ (M.extend _ hG).carrier := subset_genericExtension _ hG.one_mem
  rintro ⟨F, hF, hFs, hFi, hFu⟩
  obtain ⟨β, hβ, hFβ⟩ := fsIter_aleph1_subset_stage M hb hbf hw (hasInjectionIn_trans hw hw
    aleph1In_mem isCountableIn_omega (hasInjectionIn_of_subset hw omega_subset_aleph1In)) hG
    hF (fun A hA ↦ (mem_powersetIn (hsub hw)).mpr ⟨trans hF hA, (hFs A hA).1⟩) hFi
  obtain ⟨α, hα, hβα, hc⟩ := hcof β hβ
  have hss := (isOrdinal_aleph2In.mem hα).isTransitive _ hβα
  have hKβ := FilteredBook.isGeneric_stage M hb hbf hβ hG
  have hK := FilteredBook.isGeneric_stage M hb hbf hα hG
  have hle : (M.extend _ hKβ).carrier ⊆ (M.extend _ hK).carrier :=
    fsIter_extend_subset hb hbf (ZFSet.mem_insert_of_mem _ hα) (ZFSet.mem_insert_of_mem _ hβ) hss
      hKβ hK (Set.ext fun p ↦ ⟨fun h ↦ ⟨h.1.1, h.2⟩, fun h ↦ ⟨⟨h.1,
        fsDomain_mono (trans aleph2In_mem hβ) (trans aleph2In_mem hα) hss h.2⟩, h.2⟩⟩)
  have hbα := apply_mem_codomain hbf hα
  obtain ⟨U, hUN, hU, e, he, h⟩ := hc.exists_good M hb hbf hCH hA hK (hs α hα _ hK)
  obtain ⟨H, hH, hHO, -, -, hdir, hgen⟩ := fsIter_stage_generic_filter M hb hbf hα
    (hc.stageGood M hb hbf hbα).1 hG
  have hsK : M.carrier ⊆ (M.extend _ hK).carrier := subset_genericExtension _ hK.one_mem
  have hNK : (M.extend _ hK).carrier ⊆ (M.extend _ hG).carrier :=
    fsIter_extend_subset hb hbf (ZFSet.mem_insert _ _) (ZFSet.mem_insert_of_mem _ hα)
      (fun _ h ↦ isOrdinal_aleph2In.isTransitive _ hα h) hK hG rfl
  have hO := hsK (aleph1In_mem (M := M.carrier))
  let x := values (dual (M.extend _ hK).carrier U) e H
  have hx : x ∈ (M.extend _ hG).carrier := values_mem (hNK (dual_mem hUN)) (hNK he) hH
  have hxs : x ⊆ ZFSet.omega := ZFSet.sep_subset
  have hxo := often_values h hUN hU hO he hgen
  obtain ⟨S, hS, h1, h2⟩ := hFu x ((mem_powersetIn omega_mem).mpr ⟨hx, hxs⟩)
    ⟨hxs, fun m hm ↦ let ⟨j, _, hmj, hj⟩ := hxo m hm; ⟨j, hj, hmj⟩⟩
  obtain ⟨X, hX, hXS⟩ := hU.decides S (hle (hFβ S hS))
  obtain ⟨c, hcw, hcX⟩ := values_almost_subset h hUN hU hO he hHO hdir hgen hX
  rcases hXS with hXS | hXS
  · obtain ⟨j, hj, hcj⟩ := h2.2 c hcw
    obtain ⟨hj, hjS⟩ := ZFSet.mem_sdiff.mp hj
    exact ZFSet.mem_asymm hcj (hcX j hj fun h ↦ hjS (hXS j h))
  · obtain ⟨j, hj, hcj⟩ := h1.2 c hcw
    obtain ⟨hj, hjS⟩ := ZFSet.mem_inter.mp hj
    exact ZFSet.mem_asymm hcj (hcX j hj fun h ↦ hXS j h hjS)

end TopologyByExample.Forcing.Tower
