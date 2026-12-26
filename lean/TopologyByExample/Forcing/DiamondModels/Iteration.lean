/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.JointProfiles.Profiles
public import TopologyByExample.Forcing.DiamondModels.Core
public import TopologyByExample.Forcing.ConvergenceModels.StageReflect
import all TopologyByExample.Forcing.ConvergenceModels.StageReflect
import TopologyByExample.Forcing.Examples.SigmaCentredPart2Base
import TopologyByExample.Forcing.Layer025

/-!
# The splitting diamond after an iteration of length `ω₂`

In a countable support iteration of length `ω₂` over a model of CH, whose iterands satisfy the
isomorphism condition, each subset of size at most `ℵ₁` of a ground set belongs to an earlier
stage. Hence the splitting diamond holds in the last model if the coordinates of the generic
filter read numbers and can be moved to split each infinite set.

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver.
-/

public section

universe u

namespace TopologyByExample.Forcing.DiamondModels

open TransitiveModel StageReflect ProperIteration MillerReflect Runs

variable {M : CTM.{u}} {S : CSIterSpec M (aleph2In M.carrier)} {G : Set ZFSet.{u}}

/-- **Subsets of ground sets of size `ℵ₁` belong to an earlier stage.** -/
theorem exists_stage_of_small (hG : IsGeneric (full S) G) (hAll : AllPic S)
    (hCH : CHIn M.carrier) {Z x : ZFSet.{u}} (hz : Z ∈ M.carrier)
    (hZ : HasInjectionIn M.carrier Z (aleph1In M.carrier)) (hx : x ∈ (finalModel hG).carrier)
    (hsub : x ⊆ Z) : ∃ β, ∃ hβ : β ∈ aleph2In M.carrier, x ∈ (stage hG hβ).carrier := by
  obtain ⟨σ, hs, rfl⟩ := exists_code _ hG hz hx hsub
  have hc := countablyBounded_of_regular (ground_subset hG aleph2In_mem) (regular hG hAll hCH)
    (isOrdinal_aleph2In.isTransitive _ aleph1In_mem_aleph2In omega_mem_aleph1In)
  have h1 : aleph1In (finalModel hG).carrier = aleph1In M.carrier :=
    proper_preserves_aleph1 M _ (hAll.isProper_stage (ZFSet.mem_insert _ _)) hG
  have hinj : HasInjectionIn (finalModel hG).carrier (val G σ)
      (aleph1In (finalModel hG).carrier) := by
    obtain ⟨i, hi, hii⟩ := hZ
    exact hasInjectionIn_trans hx (ground_subset hG hz) aleph1In_mem
      (hasInjectionIn_of_subset hx hsub) ⟨i, ground_subset hG hi, h1.symm ▸ hii⟩
  obtain ⟨β, hβ, h⟩ := uniform hG hAll hCH hx hinj (bitBy_def hG (trans (codes_mem _ hz) hs))
    (fun z hy ↦ by
      obtain ⟨p, hp, hj⟩ := (bit _ hG.one_mem hz hs).mp hy
      obtain ⟨β, hb, hi⟩ := bounded_support hG hc (hG.subset hp)
        ((mem_csIterP S (ZFSet.mem_insert _ _)).mp (hG.subset hp)).2.2.1
      exact ⟨β, hb, p, hp, hj, hi⟩)
    (fun _ _ _ _ h ⟨p, hp, hj, hd⟩ ↦ ⟨p, hp, hj, fun _ hi ↦ h (hd hi)⟩)
  exact ⟨β, hβ, (appears_iff hG hβ hz hsub).mp (cut_down hG hβ hz hs h)⟩

/-- There is an injection of `ω₁` into the set of the ordinals between `α` and `ω₂`. -/
theorem exists_late_coordinates {V : Set ZFSet.{u}} [TransitiveModel V] {α : ZFSet.{u}}
    (hα : α ∈ aleph2In V) : ∃ e ∈ V, IsInjection (aleph1In V) (aleph2In V) e ∧
      ∀ δ d, ZFSet.pair δ d ∈ e → α ⊆ d := by
  have h1 : aleph1In V ∈ V := aleph1In_mem
  have h2 : aleph2In V ∈ V := aleph2In_mem
  have hαV := trans h2 hα
  have hαo := isOrdinal_aleph2In.mem hα
  have hreg : IsRegularCardinalIn V (aleph2In V) :=
    (isRegularCardinalIn_cardSuccIn aleph1In_mem isCardinalIn_aleph1In
      (omega_subset_alephNatIn 1)).1
  have hd3 := definable3_ordAdd (M := V)
  have hd : Definable2 V fun ξ z ↦ z = ordAdd α ξ :=
    (hd3.reindex (fun | 0 => 0 | 1 => 1 | _ => 2)).spec hαV
  have key : ∀ ξ : ZFSet.{u}, ξ ∈ aleph1In V → ordAdd α ξ ∈ aleph2In V := by
    intro ξ
    induction ξ using ZFSet.inductionOn with | _ ξ ih
    intro hξ
    have hξo := isOrdinal_aleph1In.mem hξ
    have hξW := isOrdinal_aleph1In.isTransitive ξ hξ
    obtain ⟨β, hβ, h⟩ := regular_bound h2 hreg aleph1In_mem_aleph2In (trans h1 hξ)
      (hasInjectionIn_of_subset (trans h1 hξ) hξW) hd fun x hx ↦ ⟨_, ih x hx (hξW hx), rfl⟩
    have hle : ordAdd α ξ ⊆ α ∪ β := fun z hz ↦ by
      rw [ordAdd_eq_toZFSet hαo hξo] at hz
      obtain ⟨c, hc, rfl⟩ := Ordinal.mem_toZFSet_iff.mp hz
      by_cases hca : c < α.rank
      · refine ZFSet.mem_union.mpr (.inl ?_)
        rw [← hαo.toZFSet_rank_eq]
        exact Ordinal.mem_toZFSet_iff.mpr ⟨c, hca, rfl⟩
      · obtain ⟨d, rfl⟩ := le_iff_exists_add.mp (not_lt.mp hca)
        have hdξ : d.toZFSet ∈ ξ := by
          rw [← hξo.toZFSet_rank_eq]
          exact Ordinal.mem_toZFSet_iff.mpr ⟨d, (add_lt_add_iff_left _).mp hc, rfl⟩
        obtain ⟨_, hy, rfl⟩ := h _ hdξ
        rw [ordAdd_eq_toZFSet hαo (hξo.mem hdξ), Ordinal.rank_toZFSet] at hy
        exact ZFSet.mem_union.mpr (.inr hy)
    have hβo := isOrdinal_aleph2In.mem hβ
    obtain ⟨μ, hμ, hμs⟩ : ∃ μ ∈ aleph2In V, ordAdd α ξ ⊆ μ := by
      rcases ZFSet.IsOrdinal.subset_total hαo hβo with h' | h'
      · exact ⟨β, hβ, fun z hz ↦ (ZFSet.mem_union.mp (hle hz)).elim (fun h ↦ h' h) id⟩
      · exact ⟨α, hα, fun z hz ↦ (ZFSet.mem_union.mp (hle hz)).elim id fun h ↦ h' h⟩
    exact (isOrdinal_ordAdd hαo hξo).mem_of_subset_of_mem isOrdinal_aleph2In hμs hμ
  have hsub {ξ : ZFSet.{u}} (hξ : ZFSet.IsOrdinal ξ) : α ⊆ ordAdd α ξ := by
    rw [ordAdd_eq_toZFSet hαo hξ]
    intro z hz
    rw [← hαo.toZFSet_rank_eq, Ordinal.mem_toZFSet_iff] at hz
    obtain ⟨c, hc, rfl⟩ := hz
    exact Ordinal.mem_toZFSet_iff.mpr ⟨c, hc.trans_le le_self_add, rfl⟩
  have ho {ξ : ZFSet.{u}} (hξ : ξ ∈ aleph1In V) := isOrdinal_aleph1In.mem hξ
  have hm {ξ d : ZFSet.{u}} : ZFSet.pair ξ d ∈ ZFSet.pairSep (fun ξ z ↦ z = ordAdd α ξ)
      (aleph1In V) (aleph2In V) ↔ ξ ∈ aleph1In V ∧ d = ordAdd α ξ := by
    rw [ZFSet.mem_pairSep]
    constructor
    · rintro ⟨ξ', hξ, d', -, he, h⟩
      obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp he
      exact ⟨hξ, h⟩
    · rintro ⟨hξ, rfl⟩
      exact ⟨ξ, hξ, _, key ξ hξ, rfl, rfl⟩
  refine ⟨_, pairSep_mem hd h1 h2, ⟨⟨fun z hz ↦ ?_, fun ξ hξ ↦ ⟨_, hm.mpr ⟨hξ, rfl⟩, fun d h ↦
    (hm.mp h).2⟩⟩, fun ξ hξ ξ' hξ' d _ h h' ↦ ordAdd_right_inj hαo (ho hξ) (ho hξ')
      ((hm.mp h).2.symm.trans (hm.mp h').2)⟩, fun δ d h ↦ ?_⟩
  · obtain ⟨ξ, hξ, d, hd, rfl, -⟩ := ZFSet.mem_pairSep.mp hz
    exact ZFSet.pair_mem_prod.mpr ⟨hξ, hd⟩
  · obtain ⟨h3, rfl⟩ := hm.mp h
    exact hsub (ho h3)

/-- **The splitting diamond after an iteration.** -/
theorem splittingDiamondIn_iteration (hG : IsGeneric (full S) G) (hAll : AllPic S)
    (hCH : CHIn M.carrier) (hI : Unpredictable.Invariant S ∅) {B Sh : ZFSet.{u}}
    (hS : SubsetsOf S B) (hB : B ∈ M.carrier) (hBc : IsCountableIn M.carrier B)
    (hSh : Sh ∈ M.carrier)
    (hread : ∀ γ ∈ aleph2In M.carrier, ∀ n ∈ ZFSet.omega, ∃ l ∈ ZFSet.omega,
      Reads Sh (Unpredictable.coord G γ) n l ∧
        ∀ l' ∈ ZFSet.omega, Reads Sh (Unpredictable.coord G γ) n l' → l' = l)
    (hsplit : CanSplit S B Sh G) : SplittingDiamondIn (finalModel hG).carrier := by
  have hproper := hAll.isProper_stage (ZFSet.mem_insert (aleph2In M.carrier) _)
  have h1 : aleph1In (finalModel hG).carrier = aleph1In M.carrier :=
    proper_preserves_aleph1 M _ hproper hG
  have hsub := ground_subset hG
  have hw : ZFSet.omega.{u} ∈ M.carrier := omega_mem
  have hW : aleph1In M.carrier ∈ M.carrier := aleph1In_mem
  have hΦ : b3FinSubsetsIn (finalModel hG).carrier (aleph1In (finalModel hG).carrier) =
      b3FinSubsetsIn M.carrier (aleph1In M.carrier) := by
    rw [h1]
    exact ZFSet.ext fun y ↦ (isFins_b3FinSubsetsIn (hsub hW) y).trans
      (isFins_b3FinSubsetsIn hW y).symm
  have hΦM := b3FinSubsetsIn_mem (M := M.carrier) hW
  intro C hC
  rw [hΦ, h1]
  let Φ := b3FinSubsetsIn M.carrier (aleph1In M.carrier)
  let Z := ZFSet.prod (aleph1In M.carrier) (ZFSet.prod ZFSet.omega Φ)
  have hZ : Z ∈ M.carrier := prod_mem hW (prod_mem hw hΦM)
  have hWc : IsCardinalIn M.carrier (aleph1In M.carrier) := isCardinalIn_aleph1In
  have hwW : ZFSet.omega.{u} ⊆ aleph1In M.carrier := omega_subset_alephNatIn 1
  have hWW := hasInjectionIn_of_subset hW fun _ h ↦ h
  have hZi : HasInjectionIn M.carrier Z (aleph1In M.carrier) :=
    hasInjectionIn_prod_of_bounds hW hWc hwW hW (prod_mem hw hΦM) hWW
      (hasInjectionIn_prod_of_bounds hW hWc hwW hw hΦM (hasInjectionIn_of_subset hw hwW)
        (b3_hasInjectionIn_finSubsetsIn hW hW hWc hwW hWW))
  obtain ⟨α, hα, hCα⟩ := exists_stage_of_small hG hAll hCH hZ hZi
    (inter_mem hC (hsub hZ)) (fun _ h ↦ (ZFSet.mem_inter.mp h).2)
  obtain ⟨e, he, hei, heα⟩ := exists_late_coordinates hα
  obtain ⟨g, hg, hgc, h⟩ := exists_splitting hI isLimitOrdinal_aleph2In.2.2 hproper hS hB hBc hSh
    hΦM he hei hα heα hG hread hsplit hCα
  refine ⟨g, hg, hgc, fun A hA hAW E hE hEc ↦ ?_⟩
  unfold IsClubIn at hEc
  rw [h1] at hEc
  obtain ⟨δ, hδ, hs⟩ := h A hA hAW E hE hEc
  have hch {n : ZFSet.{u}} (hn : n ∈ ZFSet.omega) : ChosenAt Φ (C ∩ Z) A δ n ↔
      ChosenAt Φ C A δ n := by
    refine exists_congr fun s ↦ and_congr_right fun hs ↦ and_congr_left fun _ ↦ ?_
    refine ⟨fun h ↦ (ZFSet.mem_inter.mp h).1, fun h ↦ ZFSet.mem_inter.mpr ⟨h, ?_⟩⟩
    exact ZFSet.pair_mem_prod.mpr ⟨hEc.1 hδ, ZFSet.pair_mem_prod.mpr ⟨hn, hs⟩⟩
  refine ⟨δ, hδ, fun hinf l hl m hm ↦ ?_⟩
  obtain ⟨n, hn, hmn, h2, h3⟩ := hs (fun m hm ↦ by
    obtain ⟨n, hn, hmn, h⟩ := hinf m hm
    exact ⟨n, hn, hmn, (hch hn).mpr h⟩) l hl m hm
  exact ⟨n, hn, hmn, h2, (hch hn).mp h3⟩

end TopologyByExample.Forcing.DiamondModels
