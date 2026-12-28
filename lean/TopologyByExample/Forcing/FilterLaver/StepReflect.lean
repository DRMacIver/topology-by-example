/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.ConvergenceModels.StageReflect
public import TopologyByExample.Forcing.FilterLaver.Reflect
public import TopologyByExample.Forcing.Model.FunctionValues
public import TopologyByExample.Forcing.SequentialModels.GroundBound
import TopologyByExample.Forcing.Square.Density

/-!
# Sequential families at closed stages of countable support iterations

Consider a countable support iteration of length `ω₂` over a model of CH whose iterands satisfy
the isomorphism condition. Let a definable relation in the last model assign to each subset of a
countable set of the ground model some subset of another countable set. There is a test in the
ground model such that each closed stage of uncountable cofinality is closed under this relation.
So a family of sets of natural numbers which is sequential in the last model is sequential in the
models of these stages.

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver.
-/

public section

universe u

namespace TopologyByExample.Forcing.FilterLaver.Iteration

open TransitiveModel MillerReflect ProperIteration StageReflect TrivialAutomorphisms OCAZFC
open PartitionForcing

variable {M : CTM.{u}} {S : CSIterSpec M (aleph2In M.carrier)} {G : Set ZFSet.{u}}
  (hG : IsGeneric (full S) G)

/-- **Closed stages for relations between subsets of countable sets.** -/
theorem exists_closureTest (hAll : AllPic S) (hCH : CHIn M.carrier) {J J' : ZFSet.{u}}
    (hJ : J ∈ M.carrier) (hJc : IsCountableIn M.carrier J) (hJ' : J' ∈ M.carrier)
    (hJc' : IsCountableIn M.carrier J') {R : ZFSet.{u} → ZFSet.{u} → Prop}
    (hR : Definable2 (finalModel hG).carrier R)
    (h : ∀ x ∈ (finalModel hG).carrier, x ⊆ J → ∃ y ∈ (finalModel hG).carrier, y ⊆ J' ∧ R x y) :
    ∃ P, ClosureTest M.carrier P ∧ ∀ α, ∀ hα : α ∈ aleph2In M.carrier,
      CountablyBounded M.carrier α → ClosedFor P α → ∀ x ∈ (stage hG hα).carrier, x ⊆ J →
        ∃ y ∈ (stage hG hα).carrier, y ⊆ J' ∧ R x y := by
  let N := (finalModel hG).carrier
  have ho : ZFSet.IsOrdinal (aleph2In M.carrier) := isOrdinal_aleph2In
  have hJN := ground_subset hG hJ
  have hJN' := ground_subset hG hJ'
  let U := powersetIn N J
  have hU : U ∈ N := powersetIn_mem hJN
  have hU' : powersetIn N J' ∈ N := powersetIn_mem hJN'
  have hA := appears_def (S := S) hG hJ
  have hA' := appears_def (S := S) hG hJ'
  let T (x γ : ZFSet.{u}) : Prop := ∃ y ∈ powersetIn N J', Appears S G J' y γ ∧ R x y
  have hT : Definable2 N T := by
    unfold T
    zfdef [hA', hR]
  let H (β γ : ZFSet.{u}) : Prop := β ∈ γ ∧ ∀ x ∈ U, Appears S G J x β → T x γ
  have hH : Definable2 N H := by
    unfold H
    zfdef [hA, hT]
  have hTm {x β γ : ZFSet.{u}} (hs : β ⊆ γ) : T x β → T x γ :=
    fun ⟨y, hy, hya, hxy⟩ ↦ ⟨y, hy, hya.mono hs, hxy⟩
  have hTe (x) (hx : x ∈ U) : ∃ β ∈ aleph2In M.carrier, T x β := by
    obtain ⟨hxN, hxJ⟩ := (mem_powersetIn hJN).mp hx
    obtain ⟨y, hy, hyJ, hxy⟩ := h x hxN hxJ
    obtain ⟨β, hβ, hya⟩ := appears hG hAll hCH hJ' hJc' hy hyJ
    exact ⟨β, hβ, y, (mem_powersetIn hJN').mpr ⟨hy, hyJ⟩, hya, hxy⟩
  have hex (β) (hb : β ∈ aleph2In M.carrier) : ∃ γ ∈ aleph2In M.carrier, H β γ := by
    let A := powersetIn (stage hG hb).carrier J
    have ha : A ∈ N := stage_subset hG hb (powersetIn_mem (ground_stage hG hb hJ))
    have hsub : A ⊆ U := fun x hx ↦ by
      obtain ⟨hx', hs⟩ := (mem_powersetIn (ground_stage hG hb hJ)).mp hx
      exact (mem_powersetIn hJN).mpr ⟨stage_subset hG hb hx', hs⟩
    obtain ⟨γ, hg, hγ⟩ := uniform hG hAll hCH ha (small hG hAll hCH hb hJ hJc) hT
      (fun x hx ↦ hTe x (hsub hx)) fun x _ _ _ hs ↦ hTm hs
    have hu := union_mem_of_isOrdinal ho hb hg
    have huo := ho.mem hu
    refine ⟨_, isLimitOrdinal_aleph2In.2.2 _ hu, ord_mem_zfSucc_of_subset (ho.mem hb) huo
      fun _ h ↦ ZFSet.mem_union.mpr (.inl h), fun x hx he ↦ ?_⟩
    have hs := ((mem_powersetIn hJN).mp hx).2
    exact hTm (fun _ h ↦ ZFSet.mem_insert_of_mem _ (ZFSet.mem_union.mpr (.inr h)))
      (hγ x ((mem_powersetIn (ground_stage hG hb hJ)).mpr ⟨(appears_iff hG hb hJ hs).mp he, hs⟩))
  obtain ⟨g, hg, hgf, hgH⟩ := exists_ground_bound (full S) (hAll.aleph2CC hCH) hG hH hex
  refine ⟨_, ClosureTest.of_bound (R := fun i j ↦ ZFSet.pair i j ∈ g) (by zfdef) fun i hi ↦
    ⟨_, apply_mem_codomain hgf hi, (pair_mem_iff_eq_apply hgf hi).mpr rfl⟩,
      fun α hα hb hcl x hx hxJ ↦ ?_⟩
  have hαs := ho.isTransitive _ hα
  have hαo := ho.mem hα
  have hxN := stage_subset hG hα hx
  obtain ⟨β, hβ, hxβ⟩ := earlier hG hαs hαo (trans aleph2In_mem hα)
    (CountablyBounded.extend (full S) (hAll.isProper_stage (ZFSet.mem_insert _ _)) hG
      (trans aleph2In_mem hα) hb) hJ hJc hxN hxJ ((appears_iff hG hα hJ hxJ).mpr hx)
  obtain ⟨δ, -, hβδ, hδ⟩ := hcl β hβ
  obtain ⟨j, hj, hjg⟩ := hδ β hβδ
  obtain rfl := (pair_mem_iff_eq_apply hgf (hαs hβ)).mp hjg
  obtain ⟨γ, hγ, -, hγH⟩ := hgH β (hαs hβ)
  obtain ⟨y, hy, hya, hxy⟩ := hγH x ((mem_powersetIn hJN).mpr ⟨hxN, hxJ⟩) hxβ
  have hyJ := ((mem_powersetIn hJN').mp hy).2
  exact ⟨y, (appears_iff hG hα hJ' hyJ).mp (hya.mono
    ((hαo.mem hj).isTransitive _ hγ |>.trans (hαo.isTransitive _ hj))), hyJ, hxy⟩

/-- **Reflection of sequential families.** -/
theorem exists_closureTest_sequential (hAll : AllPic S) (hCH : CHIn M.carrier) {o v : ZFSet.{u}}
    (ho : o ∈ (finalModel hG).carrier) (hv : v ∈ (finalModel hG).carrier)
    (h : IsSequentialIn (finalModel hG).carrier o v) :
    ∃ P, ClosureTest M.carrier P ∧ ∀ α, ∀ hα : α ∈ aleph2In M.carrier,
      CountablyBounded M.carrier α → ClosedFor P α →
        IsSequentialIn (stage hG hα).carrier o v := by
  have hw := omega_mem (M := M.carrier)
  have hww := prod_mem hw hw
  have hwc : IsCountableIn M.carrier ZFSet.omega := hasInjectionIn_refl hw
  have h0 := empty_mem (finalModel hG).carrier
  have hwN := omega_mem (M := (finalModel hG).carrier)
  obtain ⟨P, hP, hPs⟩ := exists_closureTest hG hAll hCH hww hasInjectionIn_omega_prod_omega hw hwc
    (FilterLaver.dec_def ho hv) fun A hA _ ↦ by
      by_cases h' : (∀ i ∈ ZFSet.omega.{u}, ∀ j ∈ i, ∀ n ∈ ZFSet.omega.{u},
          ZFSet.pair i n ∈ A → ZFSet.pair j n ∈ A) ∧
          ∀ i ∈ ZFSet.omega.{u}, PositiveOn o v fun n ↦ ZFSet.pair i n ∈ A
      · obtain ⟨B, hB, h1, h2⟩ := h.decreasing A hA h'.1 h'.2
        refine ⟨_, FilterLaver.trace_mem hB hwN, ZFSet.sep_subset, fun _ _ ↦
          ⟨(FilterLaver.positiveOn_congr fun n hn ↦ FilterLaver.mem_trace hn).mpr h1,
            fun i hi ↦ ?_⟩⟩
        obtain ⟨k, hk, h3⟩ := h2 i hi
        exact ⟨k, hk, fun n hn hkn hnB ↦ h3 n hn hkn ((FilterLaver.mem_trace hn).mp hnB)⟩
      · exact ⟨∅, h0, ZFSet.empty_subset _, fun h1 h2 ↦ (h' ⟨h1, h2⟩).elim⟩
  obtain ⟨Q, hQ, hQs⟩ := exists_closureTest hG hAll hCH hw hwc hww hasInjectionIn_omega_prod_omega
    (FilterLaver.seq_def ho hv) fun D hD _ ↦ by
      by_cases h' : PositiveOn o v (· ∈ D)
      · obtain ⟨E, hE, h1, h2⟩ := h.sequences D hD h'
        refine ⟨_, FilterLaver.trace_mem hE (prod_mem hwN hwN), ZFSet.sep_subset, fun _ ↦
          ⟨fun i hi ↦ ⟨fun n hn hin ↦ (h1 i hi).1 n hn
            ((FilterLaver.mem_trace_pair hi hn).mp hin), fun k hk ↦ ?_⟩,
              fun C hC hCB hCE ↦ h2 C hC hCB fun i hi k hk ↦ ?_⟩⟩
        · obtain ⟨n, hn, hkn, hin⟩ := (h1 i hi).2 k hk
          exact ⟨n, hn, hkn, (FilterLaver.mem_trace_pair hi hn).mpr hin⟩
        · obtain ⟨n, hn, hkn, hnC, hin⟩ := hCE i hi k hk
          exact ⟨n, hn, hkn, hnC, (FilterLaver.mem_trace_pair hi hn).mp hin⟩
      · exact ⟨∅, h0, ZFSet.empty_subset _, fun h1 ↦ (h' h1).elim⟩
  exact ⟨_, hP.and hQ, fun α hα hb hcl ↦ FilterLaver.IsSequentialIn.of_closed
    (stage_subset hG hα) h (hPs α hα hb (hcl.mono fun _ _ h ↦ h.1))
      (hQs α hα hb (hcl.mono fun _ _ h ↦ h.2))⟩

end TopologyByExample.Forcing.FilterLaver.Iteration
