/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.ProperTreeAxiom.Souslin
public import TopologyByExample.Forcing.CompactPoints.Internal
public import TopologyByExample.Forcing.CompactPoints.Family
public import TopologyByExample.Forcing.ProperTreeAxiom.TreeGround
import TopologyByExample.Forcing.ConvergenceModels.LastStep
import TopologyByExample.Forcing.Internal.Selector
import TopologyByExample.Forcing.PartitionForcing.Definability
import TopologyByExample.Forcing.ProperTreeAxiom.FreeFilter
import TopologyByExample.Forcing.ProperTreeAxiom.NamedKeeping
import TopologyByExample.Forcing.ProperTreeAxiom.PointSequence
import TopologyByExample.Forcing.ProperTreeAxiom.Pseudointersection
import all TopologyByExample.Forcing.ProperTreeAxiom.FreeSequences

/-!
# Families of ultrafilters under the proper forcing axiom for a Souslin tree

Let the proper forcing axiom for posets which keep the Souslin tree `W` hold in a countable
transitive model. Then a sequentially compact family of ultrafilters gives all points of the compact
space described by a relation of being far, unless there is a free sequence of length `ω₁`: the
poset of countable sets of points with the omitted point in their closures, followed by the forcing
with finite chains of models, is proper, keeps `W` and adds a free sequence.

* `exists_pointFamily`: a sequentially compact family which omits a point, as a family of points
  with an arbitrary set of indices.
* `ProperTreeAxiomIn.seqCompactPointsFullIn`: the theorem.

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver.
-/

public section

universe u

namespace TopologyByExample.FiniteChains

open Forcing TransitiveModel CompactPoints TreePoset FarRelationRows

/-- **The family of points.** A sequentially compact family of ultrafilters which omits the point of
an ultrafilter `z` gives a countably compact family of points. Each point has a member which is far
from a member of `z`. The continuum hypothesis is not needed. -/
theorem exists_pointFamily {V : Set ZFSet.{u}} [TransitiveModel V] {R F z : ZFSet.{u}}
    (S : Omits V R F z) : ∃ k z', PointFamily V (reals V) R k ∧ z' ∈ V ∧ IsUltra V (· ∈ z') ∧
      ∀ j ∈ reals V, ∃ A ∈ reals V, ∃ a ∈ reals V, Far R A a ∧ In k j A ∧ a ∈ z' := by
  have hr := reals_mem (V := V)
  have hω := omega_mem (M := V)
  have hR := S.rel_mem
  have hF := S.fam_mem
  let k := ZFSet.pairSep (fun x A ↦ ZFSet.pair x A ∈ F) (reals V) (reals V)
  have hd : Definable2 V fun x A ↦ ZFSet.pair x A ∈ F := by zfdef
  have hk : k ∈ V := pairSep_mem hd hr hr
  have hik {x A} : In k x A ↔ x ∈ reals V ∧ A ∈ reals V ∧ ZFSet.pair x A ∈ F := pair_mem_sep
  have hpt (x) (hx : x ∈ reals V) : ∃ A ∈ reals V, ∃ a ∈ reals V,
      Far R A a ∧ In k x A ∧ a ∈ z ∩ reals V := by
    by_contra! hno
    refine S.not_point ⟨x, hx, fun A hA B hB hAB hAz hBF ↦ ?_⟩
    exact hno B hB A hA (S.symm hA hB hAB) (hik.mpr ⟨hx, hB, hBF⟩) (ZFSet.mem_inter.mpr ⟨hAz, hA⟩)
  obtain ⟨A₀, hA₀, a₀, ha₀, h₀, -⟩ := hpt _ omega_reals
  refine ⟨k, z ∩ reals V, { S.toFarRel with
    far_empty := far_empty_of_far S.toFarRel hA₀ ha₀ h₀
    idx_mem := hr
    filt_mem := hk
    filt_sub := fun x hx ↦ by
      obtain ⟨ξ, hξ, A, hA, rfl, -⟩ := ZFSet.mem_pairSep.mp hx
      exact ZFSet.pair_mem_prod.mpr ⟨hξ, hA⟩
    isUltra := fun {x} hx ↦ isUltra_of_isUltraOn (S.fam_ultra _ hx) fun A ↦
      hik.trans (and_iff_right hx)
    cluster := fun f hf hff ↦ ?_
    dense := ?_ }, inter_mem S.set_mem hr, isUltra_of_isUltraOn S.set_ultra fun A ↦
      ZFSet.mem_inter.trans and_comm, hpt⟩
  · -- the cluster point is the limit of a subsequence
    have hfm {n} (hn : n ∈ ZFSet.omega) : apply f n ∈ reals V := apply_mem_codomain hff hn
    have hs : Definable2 V fun n m ↦ m ∈ apply f n :=
      .mem' (.var 1) (defTerm_apply hf (.var 0))
    have hsm {n m} : ZFSet.pair n m ∈ ZFSet.pairSep (fun n m ↦ m ∈ apply f n) ZFSet.omega
        ZFSet.omega ↔ n ∈ ZFSet.omega ∧ m ∈ ZFSet.omega ∧ m ∈ apply f n := pair_mem_sep
    obtain ⟨b, hb, hbu, x, hx, h⟩ := S.compact.2 _ (pairSep_mem hs hω hω)
    refine ⟨x, hx, fun A hA a ha hAa hxa m hm ↦ ?_⟩
    obtain ⟨l, hl, h⟩ := h a ha A hA (S.symm hA ha hAa) (hik.mp hxa).2.2
    obtain ⟨i, hi, him⟩ := omega_max hm hl
    obtain ⟨n, hn, hin⟩ := hbu i hi
    have hnω := sub_omega hb hn
    obtain ⟨hmn, hln⟩ := him n hnω hin
    refine ⟨n, hnω, hmn, fun hA' ↦ h n hn hln _ (hfm hnω) (fun i hi ↦ ?_) (hik.mp hA').2.2⟩
    exact ⟨fun h ↦ hsm.mpr ⟨hnω, hi, h⟩, fun h ↦ (hsm.mp h).2.2⟩
  · -- the points of the natural numbers are dense
    have hD : Definable2 V fun n x ↦ ∀ A ∈ reals V, ∀ B ∈ reals V, ZFSet.pair A B ∈ R → n ∈ A →
        ZFSet.pair x B ∉ F := by zfdef
    obtain ⟨g, hg, hgf, h⟩ := exists_selector_of_definable hω hr hD S.compact.1
    have hT : Definable1 V fun x ↦ x = x := .eq' (.var 0) (.var 0)
    have hgd : Definable2 V fun y x ↦ y = apply g x := definable_apply hg
    obtain ⟨hE, hEc⟩ := image_countable hT hgd (fun x hx ↦ apply_mem hg hx) hω
      isCountableIn_omega hr
    refine ⟨_, hE, fun η hη ↦ (ZFSet.mem_sep.mp hη).1, hEc, fun A hA hEA a ha hAa ↦ ?_⟩
    refine (ZFSet.eq_empty a).mpr fun n hn ↦ ?_
    have hnω := sub_omega ha hn
    have hη := hEA _ (ZFSet.mem_sep.mpr ⟨apply_mem_codomain hgf hnω, n, hnω, rfl, rfl⟩)
    exact h n hnω a ha A hA (S.symm hA ha hAa) hn (hik.mp hη).2.2

end TopologyByExample.FiniteChains

namespace TopologyByExample.Forcing

open TransitiveModel ZFFormula CoherentTree FiniteChains CompactPoints FarRelationRows

variable {N : CTM.{u}} {W : ZFSet.{u}}

/-- **Families of ultrafilters.** The proper forcing axiom for posets which keep a Souslin tree
implies that a sequentially compact family of ultrafilters gives all points of the space of a
relation of being far, unless the relation has a free sequence of length `ω₁`. -/
theorem ProperTreeAxiomIn.seqCompactPointsFullIn (h : ProperTreeAxiomIn W N.carrier) :
    SeqCompactPointsFullIn N.carrier := by
  by_contra hno
  obtain ⟨R, F, z, hO, hfree⟩ := exists_omits hno
  have hR := hO.rel_mem
  obtain ⟨k, z', hfam, hz', hzu, hz⟩ := exists_pointFamily hO
  have S : TreeGround N.carrier (reals N.carrier) R k z' W :=
    { fam := hfam
      mem := hz'
      ultra := hzu
      noFree := hfree
      pseudo := fun T hT hTf hfin ↦
        CoherentTree.MartinAxiomFor.exists_pseudointersection
          (b3SouslinTreePoset_hasCCC W h.1 h.2.1) h.martinAxiomFor hT hTf hfin
      tree_mem := h.1
      tree := h.2.1 }
  have h1 := aleph1In_mem (M := N.carrier)
  have hω := omega_mem (M := N.carrier)
  have hp := powersetIn_mem hω
  obtain ⟨φ, hφ⟩ := exists_formula_free.{u}
  let P := clPoset S.fam S.mem S.ultra
  have hP : IsProperIn N.carrier P := isProperIn_of_isCountablyClosed _
    (clPoset_isCountablyClosed S.fam S.mem S.ultra S.noFree)
  have hsub {G} (hG : IsGeneric P G) : N.carrier ⊆ (N.extend P hG).carrier :=
    subset_genericExtension P hG.one_mem
  have hW := pair_mem h.1 (pair_mem (pair_mem h1 hp) (pair_mem hω hR))
  obtain ⟨Q, hQ⟩ := exists_forcedPosetData_keeping (φ := φ) hW P fun G hG ↦ by
    obtain ⟨Q, hQ, hk⟩ := S.exists_poset hz hG
    refine ⟨Q, hQ, fun K hK ↦ ?_⟩
    have hs : N.carrier ⊆ ((N.extend P hG).extend Q hK).carrier :=
      (hsub hG).trans (subset_genericExtension Q hK.one_mem)
    exact (hφ ((N.extend P hG).extend Q hK).carrier W (hs h.1) _ (hs h1) _ (hs hp) _ (hs hω) R
      (hs hR)).mpr (hk K hK)
  have hk := twoStep_keeps fun G hG ↦ (hQ G hG).2
  have hk' {K} (hK : IsGeneric (twoStepPoset N P Q) K) :=
    have hs : N.carrier ⊆ (N.extend _ hK).carrier := subset_genericExtension _ hK.one_mem
    (hφ (N.extend _ hK).carrier W (hs h.1) _ (hs h1) _ (hs hp) _ (hs hω) R (hs hR)).mp (hk K hK)
  obtain ⟨A, hA, B, hB, hAB⟩ := exists_freeSequence_of_hasFiltersIn hR (h.hasFiltersIn _
    (twoStep_isProper N P Q hP fun G hG ↦ (hQ G hG).1)
      fun K hK ↦ (hk' hK).1) fun K hK ↦ (hk' hK).2
  exact hfree A hA B hB hAB

end TopologyByExample.Forcing
