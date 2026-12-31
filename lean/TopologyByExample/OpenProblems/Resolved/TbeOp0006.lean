/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster, David R. MacIver
-/
module

public import TopologyByExample.Forcing.FilterLaver.CoidealFusion
public import TopologyByExample.Forcing.FilterMiller.Param
public import TopologyByExample.Forcing.ProperIteration.Pic
import TopologyByExample.Forcing.LaverHitting.Fusion
public import TopologyByExample.OpenProblems.SetTheoreticFlagship
public import TopologyByExample.Forcing.ConvergenceModels.StageReflect
public import TopologyByExample.Forcing.ProperModels.ReachingMix
public import TopologyByExample.Forcing.ProperPreservation.Model
public import TopologyByExample.Forcing.Combinatorics.Scales
import TopologyByExample.Forcing.CompactnessFails.Levels
import TopologyByExample.Forcing.CompactnessFails.LongFamily
import TopologyByExample.Forcing.Definability.Operations
import TopologyByExample.Forcing.Iteration.SmallFamilies
import TopologyByExample.Forcing.ProperModels.TreeReals
import TopologyByExample.Forcing.Constructible.DiamondStat.Model
import TopologyByExample.Forcing.Constructible.GCH
import TopologyByExample.Forcing.FormulaMeta.Lib
import TopologyByExample.Forcing.FormulaMeta.SmallSubsets
public import TopologyByExample.Forcing.Iteration.Iterand.Uniform
public import TopologyByExample.Forcing.Mathias.CoidealLaver
import TopologyByExample.Forcing.FormulaMeta.Tactic
public import TopologyByExample.Forcing.Principles.Sentences
public import TopologyByExample.Forcing.Principles.Coding
public import TopologyByExample.Forcing.ProperPreservation.BoundedReals
public import TopologyByExample.Forcing.ProperPreservation.Category
public import TopologyByExample.Forcing.Cardinals.FiniteSubsetOperations
public import TopologyByExample.Forcing.Cardinals.CountableCovers
public import TopologyByExample.Forcing.Cardinals.FiniteSubsets
public import TopologyByExample.Forcing.FarRelationRows.Components
public import TopologyByExample.Forcing.Model.Basic
public import TopologyByExample.Forcing.Model.ChoiceRecursion
public import TopologyByExample.Forcing.PartitionForcing.NullSets
public import TopologyByExample.Forcing.PartitionForcing.Slalom
public import TopologyByExample.Forcing.ProperPreservation.OneStep
import TopologyByExample.Forcing.CreatureQSet.Fusion
import TopologyByExample.Forcing.FormulaMeta.Apply
import TopologyByExample.Forcing.Model.FunctionValues
import Mathlib.Data.Set.Finite.Lattice
import Mathlib.Data.Set.Finite.Range
import TopologyByExample.Forcing.Definability.Choice
public import TopologyByExample.Spaces.PLots
import TopologyByExample.Theorems.Consolidated.Dimension
import TopologyByExample.Theorems.OrdinalCardinalities
import Mathlib.Topology.MetricSpace.PiNat

/-!
# Consistency of the nonexistence of Michael spaces

In the argument of Fernandes and Mezabarba, *The existence of Michael spaces is
independent of ZFC*, §1.5, one can replace the lottery sum by fixing in advance
two disjoint stationary sets of stages of cofinality ω₁. The choice is made by
testing the common interval bound in the final model and reflecting its truth or
failure on the appropriate set. This also allows an arbitrary dominating scale.

The final topological argument is from the earlier formalisation of §§1.3–1.5 of
the same paper by Codex under the direction of Deklan Webster, as are the block
prediction and nowhere dense tree arguments. The scale and stage factorisation
arguments adapt code from `Forcing.CompactnessFails.LongFamily` and
`Forcing.ProperIteration.Stages`, written by Claude (Anthropic's AI model) under the
direction of David R. MacIver. The second forcing uses the ideal of §3
inside a transitive model using lower sets of finite strings.
It adapts the tree poset, pure decision, fusion, properness and generic real
from the four `Forcing.FilterLaver.Coideal*` modules Tree, Fusion, Proper and Real
by Claude under the direction of David R. MacIver. Those arguments work without
selectivity, which is removed from the hypotheses here.
The finite pure decisions also use `Forcing.FilterLaver.CoidealLaver` by the
same authors. The iteration uses the name-pool method of `Forcing.TreePoset.Iterand`
by Claude under the direction of David R. MacIver.

The first forcing uses the method of §2 of the same paper. Its conditions
are closed families of labelings of the binary tree. They allow iterated
unbounded changes of labels on finitely many disjoint rays. A binary tree
of finite approximations controls both the sizes of slaloms and the spacing
of jumps. The properness argument also adapts the countable submodel method
of `Forcing.FilterMiller.Param` by Claude under the direction of David R. MacIver.

This file was written by Codex (OpenAI's AI model) working under the direction of Deklan Webster.
-/

public section

universe u

namespace TopologyByExample.OpenProblems.Resolved.TbeOp0006

open Forcing Forcing.TransitiveModel Forcing.ProperIteration Forcing.StageReflect
  Forcing.MillerReflect Forcing.ProperPreservation TrivialGluing TrivialAutomorphisms

variable {M : CTM.{u}} {S : CSIterSpec M (aleph2In M.carrier)} {G : Set ZFSet.{u}}
  (hG : IsGeneric (full S) G) (hS : CHStages S)

local notation "κ" => aleph2In M.carrier
local notation "W" => CTM.carrier (finalModel hG)

private theorem read_rows {V : Set ZFSet.{u}} [TransitiveModel V] {δ X f : ZFSet.{u}}
    {R : ZFSet.{u} → ZFSet.{u} → Prop} (hδ : δ ∈ V) (hX : X ∈ V)
    (hR : Definable2 V R) (hs : ∀ i ∈ δ, apply f i ⊆ X)
    (he : ∀ i ∈ δ, ∀ z ∈ X, z ∈ apply f i ↔ R i z) :
    ∃ F ∈ V, ZFSet.IsFunc δ (powersetIn V X) F ∧ ∀ i ∈ δ, apply F i = apply f i := by
  let T (i y : ZFSet.{u}) := ∀ z ∈ X, z ∈ y ↔ R i z
  have hT : Definable2 V T := by unfold T; zfdef [hR]
  obtain ⟨F,hF,hf,hr⟩ := exists_selector_of_definable hδ (powersetIn_mem hX) hT
    fun i hi ↦ by
      have hiV := trans hδ hi
      refine ⟨ZFSet.sep (R i) X, (mem_powersetIn hX).mpr
        ⟨sep_mem_of_definable (by zfdef [hR]) hX, ZFSet.sep_subset⟩, fun z hz ↦ ?_⟩
      rw [ZFSet.mem_sep, and_iff_right hz]
  refine ⟨F,hF,hf,fun i hi ↦ ZFSet.ext fun z ↦ ?_⟩
  by_cases hz : z ∈ X
  · exact (hr i hi z hz).trans (he i hi z hz).symm
  exact iff_of_false (fun h ↦ hz (((mem_powersetIn hX).mp
    (apply_mem_codomain hf hi)).2 h)) fun h ↦ hz (hs i hi h)

include hS in
/-- Reflect an entire sequence of subsets, restricted to the stage. The closure test
lives in the final model, where it need only bound supports of positive decisions
actually used by the generic filter. -/
theorem sequence_test {X f : ZFSet.{u}} (hX : X ∈ M.carrier)
    (hc : IsCountableIn M.carrier X) (hf : f ∈ W) (hs : ∀ i ∈ κ, apply f i ⊆ X) :
    ∃ P, ClosureTest W P ∧ ∀ δ, ∀ hδ : δ ∈ κ, ClosedFor P δ →
      ∃ F ∈ (stage hG hδ).carrier, ZFSet.IsFunc δ (powersetIn (stage hG hδ).carrier X) F ∧
        ∀ i ∈ δ, apply F i = apply f i := by
  have hκ := aleph2In_mem (M := M.carrier)
  let E := ZFSet.pairSep (fun i z ↦ z ∈ apply f i) κ X
  have hE : E ∈ W := pairSep_mem (by zfdef) (ground_subset hG hκ) (ground_subset hG hX)
  obtain ⟨τ,hτ,hn,he⟩ := hE
  obtain ⟨A,hA,-,hv⟩ := ccc_nice_antichain_map M (full S) (prod_mem hκ hX) hτ hn
  have ha := (mem_funsIn (prod_mem hκ hX) (antichainsIn_mem (full S))).mp hA
  have hm (i) (hi : i ∈ κ) (z) (hz : z ∈ X) :
      z ∈ apply f i ↔ ∃ p ∈ apply A (ZFSet.pair i z), p ∈ G := by
    have h := hv _ (ZFSet.pair_mem_prod.mpr ⟨hi,hz⟩) G hG
    rw [he] at h
    simpa only [E, pair_mem_pairSep, and_iff_right hi, and_iff_right hz] using h
  let K := genericSet (full S) G
  have hK : K ∈ W := genericSet_mem_genericExtension _ hG.toIsFilter
  have hAW := ground_subset hG ha.1
  have hXW := ground_subset hG hX
  let D (i z β : ZFSet.{u}) := z ∈ apply f i →
    ∃ p ∈ apply A (ZFSet.pair i z), p ∈ K ∧ dom p ⊆ β
  let R (i β : ZFSet.{u}) := ∀ z ∈ X, D i z β
  have hR : Definable2 W R := by unfold R D; zfdef
  have heq := length_eq_of_chStages hG hS
  have hreg := regular_of_chStages hG hS
  have hcb := countablyBounded_of_regular (ground_subset hG hκ) hreg
    (isOrdinal_aleph2In.isTransitive _ aleph1In_mem_aleph2In omega_mem_aleph1In)
  have hXc : IsCountableIn W X := by
    obtain ⟨e,hem,hef⟩ := hc
    exact ⟨e,ground_subset hG hem,hef⟩
  have hex (i) (hi : i ∈ κ) : ∃ β ∈ κ, R i β := by
    have hiW := ground_subset hG (trans hκ hi)
    have hd : Definable2 W (D i) := by unfold D; zfdef
    obtain ⟨β,hβ,hb⟩ := hcb.bound (ground_subset hG hκ) hXW hXc hd fun z hz ↦ by
      by_cases h : z ∈ apply f i
      · obtain ⟨p,hp,hpg⟩ := (hm i hi z hz).mp h
        have hpp := hG.subset hpg
        obtain ⟨γ,hγ,hb⟩ := bounded_support hG hcb hpp
          ((mem_csIterP S (ZFSet.mem_insert _ _)).mp hpp).2.2.1
        exact ⟨γ,hγ,fun _ ↦ ⟨p,hp,(mem_genericSet hG.subset).mpr hpg,hb⟩⟩
      exact ⟨i,hi,fun hz ↦ (h hz).elim⟩
    refine ⟨β,hβ,fun z hz h ↦ ?_⟩
    obtain ⟨γ,hγ,ht⟩ := hb z hz
    obtain ⟨p,hp,hpk,hps⟩ := ht h
    exact ⟨p,hp,hpk,hps.trans ((isOrdinal_aleph2In.mem hβ).isTransitive _ hγ)⟩
  have ht := ClosureTest.of_bound hR (by rw [heq]; exact hex)
  refine ⟨_,ht,fun δ hδ hcl ↦ ?_⟩
  have hδκ := isOrdinal_aleph2In.isTransitive _ hδ
  have hk := stageGeneric hG hδ
  have hk' : genericSet _ _ ∈ (stage hG hδ).carrier :=
    genericSet_mem_genericExtension _ hk.toIsFilter
  have hA' := ground_stage hG hδ ha.1
  refine read_rows (R := fun i z ↦ ∃ p ∈ apply A (ZFSet.pair i z),
    p ∈ genericSet (poset (S := S) hδ) (upTo (S := S) δ G)) (ground_stage hG hδ (trans hκ hδ))
    (ground_stage hG hδ hX) (by zfdef) (fun i hi ↦ hs i (hδκ hi)) ?_
  intro i hi z hz
  constructor
  · intro h
    obtain ⟨γ,-,hiγ,hγ⟩ := hcl i hi
    obtain ⟨β,hβ,hb⟩ := hγ i hiγ
    obtain ⟨p,hp,hpk,hps⟩ := hb z hz h
    have hpg := (mem_genericSet hG.subset).mp hpk
    exact ⟨p,hp,(mem_genericSet hk.subset).mpr
      ⟨(poset_iff (S := S) hδ).mpr ⟨hG.subset hpg,
        hps.trans ((isOrdinal_aleph2In.mem hδ).isTransitive _ hβ)⟩,hpg⟩⟩
  rintro ⟨p,hp,hpk⟩
  exact (hm i (hδκ hi) z hz).mpr ⟨p,hp,((mem_genericSet hk.subset).mp hpk).2⟩

/-- A nondecreasing real above the identity. -/
@[expose] def Tall (f : ZFSet.{u}) : Prop :=
  ∀ n ∈ ZFSet.omega, n ⊆ apply f n ∧ ∀ i ∈ n, apply f i ⊆ apply f n

/-- The interval bound, in the language of transitive models. -/
@[expose] def Intervals (x a q : ZFSet.{u}) : Prop :=
  ∀ m ∈ ZFSet.omega, ∃ n ∈ ZFSet.omega, m ⊆ n ∧
    ∀ k ∈ ZFSet.omega, n ⊆ k → k ⊆ apply q n → apply x k ⊆ apply a k

private theorem shorten {x a q b r : ZFSet.{u}}
    (h : Intervals x a q) (hab : EventuallyLe a b) (hrq : EventuallyLe r q) :
    Intervals x b r := by
  obtain ⟨j,hj,hj'⟩ := hab
  obtain ⟨i,hi,hi'⟩ := hrq
  obtain ⟨j,rfl⟩ := mem_omega_iff.mp hj
  obtain ⟨i,rfl⟩ := mem_omega_iff.mp hi
  intro m hm
  obtain ⟨m,rfl⟩ := mem_omega_iff.mp hm
  obtain ⟨n,hn,hn',ht⟩ := h _ (zfNat_mem_omega (max m (max i j)))
  have him := (zfNat_subset_iff.mpr (show i ≤ max m (max i j) by omega)).trans hn'
  have hjm := (zfNat_subset_iff.mpr (show j ≤ max m (max i j) by omega)).trans hn'
  exact ⟨n,hn,(zfNat_subset_iff.mpr (le_max_left _ _)).trans hn', fun k hk hnk hkr ↦
    (ht k hk hnk (hkr.trans (hi' n hn him))).trans (hj' k hk (hjm.trans hnk))⟩

private theorem erefl (x : ZFSet.{u}) : EventuallyLe x x :=
  ⟨∅,ZFSet.omega_zero,fun _ _ _ ↦ subset_rfl⟩

variable {N : Set ZFSet.{u}} [TransitiveModel N]

private theorem tall_above {f : ZFSet.{u}} (hf : f ∈ omegaFunsIn N) :
    ∃ h ∈ omegaFunsIn N, Tall h ∧ ∀ n ∈ ZFSet.omega, apply f n ∈ apply h n := by
  obtain ⟨hfN,hf⟩ := mem_omegaFunsIn.mp hf
  let R (n a : ZFSet.{u}) := n ⊆ a ∧ ∀ i ∈ ZFSet.omega, i ⊆ n → apply f i ∈ a
  have he (n : ℕ) : ∃ a : ℕ, R (zfNat n) (zfNat a) := by
    induction n with
    | zero =>
      obtain ⟨v,hv⟩ := mem_omega_iff.mp (apply_mem_codomain hf (zfNat_mem_omega 0))
      refine ⟨v+1,zfNat_subset_iff.mpr (Nat.zero_le _),fun i hi h ↦ ?_⟩
      obtain ⟨i,rfl⟩ := mem_omega_iff.mp hi
      have := zfNat_subset_iff.mp h
      obtain rfl : i = 0 := by omega
      rw [hv,zfNat_mem_iff]
      omega
    | succ n ih =>
      obtain ⟨a,_,ha⟩ := ih
      obtain ⟨v,hv⟩ := mem_omega_iff.mp (apply_mem_codomain hf (zfNat_mem_omega (n+1)))
      refine ⟨max (n+1) (max a (v+1)),zfNat_subset_iff.mpr (le_max_left _ _),fun i hi h ↦ ?_⟩
      obtain ⟨i,rfl⟩ := mem_omega_iff.mp hi
      have := zfNat_subset_iff.mp h
      by_cases hi' : i = n+1
      · rw [hi',hv,zfNat_mem_iff]
        omega
      exact zfNat_subset_iff.mpr (show a ≤ max (n+1) (max a (v+1)) by omega)
        (ha _ hi (zfNat_subset_iff.mpr (by omega)))
  let T (n a : ZFSet.{u}) := R n a ∧ ∀ b ∈ ZFSet.omega, R n b → a ⊆ b
  have ht : Definable2 N T := by unfold T R; zfdef
  obtain ⟨g,hg,hgf,hs⟩ := exists_selector_of_definable omega_mem omega_mem ht fun n hn ↦ by
    obtain ⟨n,rfl⟩ := mem_omega_iff.mp hn
    classical
    refine ⟨_,zfNat_mem_omega (Nat.find (he n)),Nat.find_spec (he n),fun b hb hr ↦ ?_⟩
    obtain ⟨b,rfl⟩ := mem_omega_iff.mp hb
    exact zfNat_subset_iff.mpr (Nat.find_min' (he n) hr)
  have hm (n) (hn : n ∈ ZFSet.omega.{u}) := hs n hn
  refine ⟨g,mem_omegaFunsIn.mpr ⟨hg,hgf⟩,fun n hn ↦
    ⟨(hm n hn).1.1,fun i hi ↦ ?_⟩,fun n hn ↦ (hm n hn).1.2 n hn subset_rfl⟩
  obtain ⟨n,rfl⟩ := mem_omega_iff.mp hn
  have hiω := isOrdinal_omega.isTransitive _ hn hi
  obtain ⟨i,rfl⟩ := mem_omega_iff.mp hiω
  have hin := zfNat_subset_iff.mpr (zfNat_mem_iff.mp hi).le
  exact (hm _ hiω).2 _ (apply_mem_codomain hgf hn) ⟨hin.trans (hm _ hn).1.1,
    fun k hk hki ↦ (hm _ hn).1.2 k hk (hki.trans hin)⟩

private theorem below_le {f g : ZFSet.{u}} (hf : f ∈ omegaFunsIn N)
    (hg : g ∈ omegaFunsIn N) (h : Scale.Below f g) : EventuallyLe f g := by
  have hgf := (mem_omegaFunsIn.mp hg).2
  obtain ⟨m,hm,hb⟩ := h.apply_mem (mem_omegaFunsIn.mp hf).2 hgf
  refine ⟨m,hm,fun n hn hmn ↦ ?_⟩
  exact (isOrdinal_omega.mem (apply_mem_codomain hgf hn)).isTransitive _ (hb n hn hmn)

/-- A scale suitable for the two alternatives. -/
@[expose] def LongScale (N : Set ZFSet.{u}) [TransitiveModel N] (d : ZFSet.{u}) :=
  ZFSet.IsFunc (aleph2In N) (omegaFunsIn N) d ∧ (∀ i ∈ aleph2In N, Tall (apply d i)) ∧
  (∀ i ∈ aleph2In N, ∀ j ∈ i, EventuallyLe (apply d j) (apply d i)) ∧
    ∀ x ∈ omegaFunsIn N, ∃ i ∈ aleph2In N, EventuallyLe x (apply d i)

/-- Make an arbitrary scale inside the final model, independently of the allocation of
the two kinds of stages. -/
theorem long_scale (hb : ¬ BoundingNumberEqAleph1In N)
    (hi : HasInjectionIn N (powersetIn N ZFSet.omega) (aleph2In N)) :
    ∃ d ∈ N, LongScale N d := by
  have h2 := aleph2In_mem (M := N)
  have hF := omegaFunsIn_mem (M := N)
  obtain ⟨z,hz⟩ := Scale.exists_mem_omegaFunsIn (N := N)
  obtain ⟨f,hf,hff,hfs⟩ := hasSurjectionIn_of_hasInjectionIn hF h2 hz
    (hasInjectionIn_trans hF (powersetIn_mem omega_mem) h2
      rnd_hasInjectionIn_omegaFunsIn_powerset hi)
  have hTall : Definable1 N Tall := by unfold Tall; zfdef
  obtain ⟨d,hd,hdf,hdi,hdb⟩ := Scale.exists_increasing_above h2 isOrdinal_aleph2In
    (omega_subset_alephNatIn 2 ZFSet.omega_zero) hf hff hTall fun η hη t ht htf ↦ by
      have hh := isLimitOrdinal_aleph2In.2.2 _ hη
      have hm := trans h2 hh
      have hr := ran_mem ht
      have hri := hasInjectionIn_trans hr hm aleph1In_mem
        (hasInjectionIn_ran_of_func hm ht htf) (hasInjectionIn_of_mem_cardSuccIn aleph1In_mem hh)
      have hrs : ran t ⊆ omegaFunsIn N := by
        intro y hy
        obtain ⟨i,hiy⟩ := mem_ran.mp hy
        exact (ZFSet.pair_mem_prod.mp (htf.1 hiy)).2
      obtain ⟨g,hg,hbg⟩ : ∃ g ∈ omegaFunsIn N, ∀ y ∈ ran t, EventuallyLe y g := by
        by_contra! hn
        exact hb ⟨_,hr,hri,hrs,hn⟩
      obtain ⟨h,hh,htall,hgt⟩ := tall_above hg
      refine ⟨h,hh,htall,fun i hi ↦ ?_⟩
      obtain ⟨m,hm,hmg⟩ := hbg _ (mem_ran.mpr
        ⟨i,(pair_mem_iff_eq_apply htf hi).mpr rfl⟩)
      refine ⟨m,hm,fun n hn hmn a _ ha b _ hb ↦ ?_⟩
      have haf := (mem_omegaFunsIn.mp (apply_mem_codomain htf hi)).2
      rw [(pair_mem_iff_eq_apply haf hn).mp ha,
        (pair_mem_iff_eq_apply (mem_omegaFunsIn.mp hh).2 hn).mp hb]
      have hsub := hmg n hn hmn
      have hga := apply_mem_codomain (mem_omegaFunsIn.mp hg).2 hn
      have hha := apply_mem_codomain (mem_omegaFunsIn.mp hh).2 hn
      have hfa := apply_mem_codomain haf hn
      obtain ⟨u,hu⟩ := mem_omega_iff.mp hga
      obtain ⟨v,hv⟩ := mem_omega_iff.mp hha
      obtain ⟨w,hw⟩ := mem_omega_iff.mp hfa
      have hgt' := hgt n hn
      rw [hu,hv,zfNat_mem_iff] at hgt'
      rw [hw,hu,zfNat_subset_iff] at hsub
      rw [hw,hv,zfNat_mem_iff]
      exact hsub.trans_lt hgt'
  refine ⟨d,hd,hdf,fun i hi ↦ (hdb i hi).2,fun i hi j hj ↦
    below_le (apply_mem_codomain hdf (isOrdinal_aleph2In.isTransitive _ hi hj))
      (apply_mem_codomain hdf hi) (hdi i hi j hj),fun x hx ↦ ?_⟩
  obtain ⟨i,hi,hix⟩ := hfs x hx
  rw [(pair_mem_iff_eq_apply hff hi).mp hix] at hx ⊢
  exact ⟨i,hi,below_le hx (apply_mem_codomain hdf hi) (hdb i hi).1⟩

/-- The common interval bound at length δ. -/
@[expose] def HasBound (δ x d : ZFSet.{u}) : Prop :=
  ∃ μ ∈ δ, ∀ i ∈ δ, Intervals (apply x i) (apply d μ) (apply d i)

private theorem bound_test {d x : ZFSet.{u}} (hd : d ∈ N) (hx : x ∈ N) :
    ∃ P, ClosureTest N P ∧ ∀ δ ∈ aleph2In N, (∃ i, i ∈ δ) → ClosedFor P δ →
      (HasBound δ x d ↔ HasBound (aleph2In N) x d) := by
  by_cases h : HasBound (aleph2In N) x d
  · obtain ⟨μ,hμ,hb⟩ := h
    let R (_i j : ZFSet.{u}) := j = μ
    have ht := trans aleph2In_mem hμ
    have hr : Definable2 N R := by unfold R; zfdef
    refine ⟨_,ClosureTest.of_bound hr (fun _ _ ↦ ⟨μ,hμ,rfl⟩),fun δ hδ hn hc ↦ ?_⟩
    obtain ⟨i,hi⟩ := hn
    obtain ⟨γ,-,hiγ,hγ⟩ := hc i hi
    obtain ⟨j,hj,he⟩ := hγ i hiγ
    exact iff_of_true ⟨μ,(show j = μ from he) ▸ hj,fun i hi ↦ hb i
      (isOrdinal_aleph2In.isTransitive _ hδ hi)⟩ ⟨μ,hμ,hb⟩
  · let R (μ i : ZFSet.{u}) := ¬ Intervals (apply x i) (apply d μ) (apply d i)
    have hr : Definable2 N R := by unfold R Intervals; zfdef
    have hb : ∀ μ ∈ aleph2In N, ∃ i ∈ aleph2In N, R μ i := by
      intro μ hμ
      by_contra! hn
      exact h ⟨μ,hμ,fun i hi ↦ Classical.byContradiction (hn i hi)⟩
    refine ⟨_,ClosureTest.of_bound hr hb,fun δ _ _ hc ↦ iff_of_false ?_ h⟩
    rintro ⟨μ,hμ,ha⟩
    obtain ⟨γ,-,hμγ,hγ⟩ := hc μ hμ
    obtain ⟨i,hi,hr⟩ := hγ μ hμγ
    exact hr (ha i hi)

private theorem restrict_reaching {P : ZFSet.{u} → ZFSet.{u} → Prop} {T : ZFSet.{u}}
    (hT : Reaching N T) (hP : ClosureTest N P) :
    Reaching N (ZFSet.sep (ClosedFor P) T) := by
  intro Q hQ
  obtain ⟨δ,hδ,ht,hb,hc⟩ := hT _ (hP.and hQ)
  exact ⟨δ,hδ,ZFSet.mem_sep.mpr ⟨ht,hc.mono fun _ _ h ↦ h.1⟩,hb,
    hc.mono fun _ _ h ↦ h.2⟩

include hS in
/-- At a suitable stage in any prescribed reaching set, the smaller model contains the
initial segments of both sequences, the scale segment is cofinal there, and the truth
value of the common interval bound is the same as in the final model. -/
theorem reflect_data {d x T : ZFSet.{u}} (hT : Reaching M.carrier T)
    (hd : d ∈ W) (hd' : LongScale W d) (hx : x ∈ W)
    (hx' : ZFSet.IsFunc (aleph2In W) (omegaFunsIn W) x) :
    ∃ δ, ∃ hδ : δ ∈ κ, δ ∈ T ∧ CountablyBounded W δ ∧
      (HasBound δ x d ↔ HasBound (aleph2In W) x d) ∧
      (∀ f ∈ omegaFunsIn (stage hG hδ).carrier, ∃ i ∈ δ, EventuallyLe f (apply d i)) ∧
      (∃ F ∈ (stage hG hδ).carrier, ∀ i ∈ δ, apply F i = apply x i) ∧
      (∃ D ∈ (stage hG hδ).carrier, ∀ i ∈ δ, apply D i = apply d i) := by
  have heq := length_eq_of_chStages hG hS
  have hw : ZFSet.omega.{u} ∈ M.carrier := omega_mem
  have hX := prod_mem hw hw
  have hXc := CompactnessFails.isCountableIn_prod_omega (N₀ := M.carrier)
  obtain ⟨P,hP,hPc⟩ := sequence_test hG hS hX hXc hx fun i hi ↦
    (mem_omegaFunsIn.mp (apply_mem_codomain hx' (heq.symm ▸ hi))).2.1
  obtain ⟨Q,hQ,hQc⟩ := sequence_test hG hS hX hXc hd fun i hi ↦
    (mem_omegaFunsIn.mp (apply_mem_codomain hd'.1 (heq.symm ▸ hi))).2.1
  obtain ⟨R,hR,hRc⟩ := bound_test hd hx
  have hTR := restrict_reaching (hT.extend_of_chStages hS hG) ((hP.and hQ).and hR)
  let B (z β : ZFSet.{u}) := z ∈ omegaFunsIn W → ∃ i ∈ β, EventuallyLe z (apply d i)
  have hF := omegaFunsIn_mem (M := W)
  have hB : Definable2 W B := by unfold B EventuallyLe; zfdef
  have hb (z) (_ : z ∈ powersetIn W (ZFSet.prod ZFSet.omega ZFSet.omega)) :
      ∃ β ∈ κ, B z β := by
    by_cases h : z ∈ omegaFunsIn W
    · obtain ⟨i,hi,hl⟩ := hd'.2.2.2 z h
      rw [heq] at hi
      exact ⟨_,isLimitOrdinal_aleph2In.2.2 _ hi,fun _ ↦ ⟨_,ZFSet.mem_insert _ _,hl⟩⟩
    exact ⟨_,aleph1In_mem_aleph2In,fun hz ↦ (h hz).elim⟩
  obtain ⟨δ,hδ,ht,hcb,hcof⟩ := reflect_on hG hS hTR hX hXc hB hb
    fun _ _ _ _ hsub h hz ↦ by
      obtain ⟨i,hi,hb⟩ := h hz
      exact ⟨i,hsub hi,hb⟩
  obtain ⟨ht,hc⟩ := ZFSet.mem_sep.mp ht
  obtain ⟨F,hF,-,hFx⟩ := hPc δ hδ (hc.mono fun _ _ h ↦ h.1.1)
  obtain ⟨D,hD,-,hDd⟩ := hQc δ hδ (hc.mono fun _ _ h ↦ h.1.2)
  refine ⟨δ,hδ,ht,hcb,hRc δ (heq.symm ▸ hδ) (OCAZFC.countablyBounded_nonempty hcb)
    (hc.mono fun _ _ h ↦ h.2),fun f hf ↦ ?_,⟨F,hF,hFx⟩,⟨D,hD,hDd⟩⟩
  obtain ⟨hf,hff⟩ := mem_omegaFunsIn.mp hf
  exact hcof f ((mem_powersetIn (ground_stage hG hδ hX)).mpr ⟨hf,hff.1⟩)
    (mem_omegaFunsIn.mpr ⟨stage_subset hG hδ hf,hff⟩)

/-- A compact set of Baire space, expressed using bounds on each coordinate and
closure under limits of successively longer initial segments. -/
@[expose] def Box (N : Set ZFSet.{u}) [TransitiveModel N] (C : ZFSet.{u}) : Prop :=
  C ⊆ omegaFunsIn N ∧ (∀ n ∈ ZFSet.omega, ∃ b ∈ ZFSet.omega, ∀ x ∈ C, apply x n ⊆ b) ∧
    ∀ y ∈ omegaFunsIn N, (∀ n ∈ ZFSet.omega, ∃ x ∈ C, ∀ i ∈ n, apply y i = apply x i) → y ∈ C

/-- Monotonicity of a function on the natural numbers. -/
@[expose] def IncreasingReal (f : ZFSet.{u}) : Prop :=
  ∀ n ∈ ZFSet.omega, ∀ i ∈ n, apply f i ⊆ apply f n

/-- Eventually bounded by one of the members of a compact set. -/
@[expose] def Captured (f C : ZFSet.{u}) : Prop :=
  ∃ y ∈ C, EventuallyLe f y

/-- The first one-step assertion needed in the iteration. The last model may add
points to the compact set. The indexing ordinal and sequence belong to the earlier model. -/
@[expose] def First (V N : Set ZFSet.{u}) [TransitiveModel V] [TransitiveModel N] : Prop :=
  ∀ a ∈ omegaFunsIn V, Tall a → ∀ δ ∈ V, δ.IsOrdinal → ∀ F ∈ V,
    (∀ i ∈ δ, apply F i ∈ omegaFunsIn V ∧ IncreasingReal (apply F i)) →
    (∀ j ∈ δ, ∀ q ∈ omegaFunsIn V, ∃ i ∈ δ, j ⊆ i ∧ Intervals (apply F i) a q) →
    ∃ C ∈ N, Box N C ∧ (∀ y ∈ C, ∃ f ∈ omegaFunsIn V, EventuallyLe y f) ∧
      ∀ j ∈ δ, ∃ i ∈ δ, j ⊆ i ∧ Captured (apply F i) C

/-- The second one-step assertion needed in the iteration. -/
@[expose] def Second (V N : Set ZFSet.{u}) [TransitiveModel V] [TransitiveModel N] : Prop :=
  ∃ K ∈ N, Box N K ∧ (∀ f ∈ omegaFunsIn V, Captured f K) ∧
    ∀ y ∈ K, IncreasingReal y ∧ ∃ a ∈ omegaFunsIn V, ∀ q ∈ omegaFunsIn V, Intervals y a q

/-- A one-step assertion which continues to hold after a tail with the Laver property. -/
@[expose] def Step (R : ∀ (V N : Set ZFSet.{u}) [TransitiveModel V] [TransitiveModel N], Prop)
    (V : CTM.{u}) (Q : ForcingPoset V.carrier) : Prop :=
  ∀ H (hH : IsGeneric Q H) (L N : CTM.{u}), L.carrier ⊆ V.carrier →
    (V.extend Q hH).carrier ⊆ N.carrier → Localizes L.carrier V.carrier N.carrier →
    Localizes L.carrier (V.extend Q hH).carrier N.carrier → R V.carrier N.carrier

/-- The compact alternatives in a transitive model. -/
@[expose] def AlternativesIn (N : Set ZFSet.{u}) [TransitiveModel N] : Prop :=
  ∃ d ∈ N, LongScale N d ∧ ∀ x ∈ N, ZFSet.IsFunc (aleph2In N) (omegaFunsIn N) x →
    (∀ i ∈ aleph2In N, IncreasingReal (apply x i)) →
    ∃ δ ∈ aleph2In N, CountablyBounded N δ ∧
      ((∃ C ∈ N, Box N C ∧ (∀ y ∈ C, ∃ j ∈ δ, EventuallyLe y (apply d j)) ∧
        ∀ j ∈ δ, ∃ i ∈ δ, j ⊆ i ∧ Captured (apply x i) C) ∨
      (¬ HasBound δ x d ∧ ∃ K ∈ N, Box N K ∧ (∀ i ∈ δ, Captured (apply x i) K) ∧
        ∀ y ∈ K, IncreasingReal y ∧ ∃ μ ∈ δ, ∀ i ∈ δ, Intervals y (apply d μ) (apply d i)))

include hS in
private theorem step_at (hl : AllLaver S)
    {R : ∀ (V N : Set ZFSet.{u}) [TransitiveModel V] [TransitiveModel N], Prop}
    {δ : ZFSet.{u}} (hδ : δ ∈ κ)
    (h : Step R (stage hG hδ) ((csIterStageQ M S hδ).eval (stageGeneric hG hδ))) :
    R (stage hG hδ).carrier W := by
  have hs := isLimitOrdinal_aleph2In.2.2 _ hδ
  let s : CSIterSucc.Stage := ⟨M,_,S,δ,hδ,ZFSet.mem_insert_of_mem _ hs,_,stageGeneric hG hs⟩
  have hk : s.K = upTo (S := S) δ G := by
    refine Set.ext fun _ ↦ ⟨fun a ↦ ⟨a.1,a.2.2⟩,fun a ↦ ⟨a.1,?_,a.2⟩⟩
    exact csIterP_mono S s.index_mem (csIter_mem_M S (ZFSet.mem_insert_of_mem _ hs))
      s.lo_subset a.1
  obtain ⟨H,hH,he,-⟩ := PartitionForcing.split_full s (stageGeneric hG hδ) hk rfl
  have ht {i : ZFSet.{u}} (hi : i ∈ κ) : Localizes M.carrier (stage hG hi).carrier W :=
    laver_iteration hS.proper hl _ (ZFSet.mem_insert _ _) _ (ZFSet.mem_insert_of_mem _ hi)
      (isOrdinal_aleph2In.isTransitive _ hi) G hG
  refine h H hH M (finalModel hG) (ground_stage hG hδ) ?_ (ht hδ) ?_ <;> rw [← he]
  · exact stage_subset hG hs
  exact ht hs

private theorem stage_real {δ : ZFSet.{u}} (hδ : δ ∈ κ)
    {x F : ZFSet.{u}} (hx : ZFSet.IsFunc κ (omegaFunsIn W) x)
    (hf : F ∈ (stage hG hδ).carrier) (he : ∀ i ∈ δ, apply F i = apply x i)
    {i : ZFSet.{u}} (hi : i ∈ δ) : apply x i ∈ omegaFunsIn (stage hG hδ).carrier := by
  have hik := isOrdinal_aleph2In.isTransitive _ hδ hi
  refine mem_omegaFunsIn.mpr ⟨?_,(mem_omegaFunsIn.mp (apply_mem_codomain hx hik)).2⟩
  rw [← he _ hi]
  exact apply_mem hf (ground_stage hG hδ (trans aleph2In_mem hik))

include hS in
/-- Prove both alternatives in the final model. The first type of stage occurs
on one reaching set, the second on another. -/
theorem alternatives_of_steps {T U : ZFSet.{u}} (hT : Reaching M.carrier T)
    (hU : Reaching M.carrier U) (hl : AllLaver S) (hd : Cofinally S AddsDominating)
    (hA : ∀ δ, ∀ hδ : δ ∈ κ, IsLimitOrdinal δ → δ ∈ T →
      Step First (stage hG hδ) ((csIterStageQ M S hδ).eval (stageGeneric hG hδ)))
    (hB : ∀ δ, ∀ hδ : δ ∈ κ, IsLimitOrdinal δ → δ ∈ U →
      Step Second (stage hG hδ) ((csIterStageQ M S hδ).eval (stageGeneric hG hδ))) :
    AlternativesIn W := by
  obtain ⟨d,hdW,hds⟩ := long_scale (hS.not_bounding hG hd) (hS.continuum_le hG)
  refine ⟨d,hdW,hds,fun x hx hxf hxm ↦ ?_⟩
  have heq := length_eq_of_chStages hG hS
  obtain ⟨hdf,hdt,hdi,-⟩ := id hds
  have hxκ := hxf
  rw [heq] at hdf hdt hdi hxκ hxm
  by_cases hb : HasBound (aleph2In W) x d
  · obtain ⟨δ,hδ,hδT,hcb,he,hcof,⟨F,hF,hFx⟩,⟨D,hD,hDd⟩⟩ :=
      reflect_data hG hS hT hdW hds hx hxf
    have hδo := isOrdinal_aleph2In.mem hδ
    have hlδ := isLimitOrdinal_of_countablyBounded hδo
      (ground_subset hG (trans aleph2In_mem hδ)) hcb
    obtain ⟨μ,hμ,hb⟩ := he.mpr hb
    have hδV := ground_stage hG hδ (trans aleph2In_mem hδ)
    have hδκ := isOrdinal_aleph2In.isTransitive _ hδ
    have hfirst := step_at hG hS hl hδ (hA δ hδ hlδ hδT)
    obtain ⟨C,hC,hCc,hCs,hCt⟩ := hfirst _
      (stage_real hG hδ hdf hD hDd hμ) (hdt _ (hδκ hμ)) δ hδV hδo F hF
      (fun i hi ↦ by
        rw [hFx _ hi]
        exact ⟨stage_real hG hδ hxκ hF hFx hi,hxm _ (hδκ hi)⟩)
      fun j hj q hq ↦ by
        obtain ⟨i,hi,hqi⟩ := hcof q hq
        rcases (hδo.mem hj).mem_trichotomous (hδo.mem hi) with h | h | h
        · refine ⟨i,hi,(hδo.mem hi).isTransitive _ h,?_⟩
          rw [hFx _ hi]
          exact shorten (hb i hi) (erefl _) hqi
        · refine ⟨i,hi,h.subset,?_⟩
          rw [hFx _ hi]
          exact shorten (hb i hi) (erefl _) hqi
        refine ⟨j,hj,subset_rfl,?_⟩
        rw [hFx _ hj]
        exact shorten (hb j hj) (erefl _) (hqi.trans_of (hdi _ (hδκ hj) i h))
    refine ⟨δ,heq.symm ▸ hδ,hcb,.inl ⟨C,hC,hCc,fun y hy ↦ ?_,fun j hj ↦ ?_⟩⟩
    · obtain ⟨f,hf,hyf⟩ := hCs y hy
      obtain ⟨i,hi,hfi⟩ := hcof f hf
      exact ⟨i,hi,hyf.trans_of hfi⟩
    obtain ⟨i,hi,hji,h⟩ := hCt j hj
    exact ⟨i,hi,hji,by rwa [← hFx i hi]⟩
  obtain ⟨δ,hδ,hδU,hcb,he,hcof,⟨F,hF,hFx⟩,⟨D,hD,hDd⟩⟩ :=
    reflect_data hG hS hU hdW hds hx hxf
  have hlδ := isLimitOrdinal_of_countablyBounded (isOrdinal_aleph2In.mem hδ)
    (ground_subset hG (trans aleph2In_mem hδ)) hcb
  obtain ⟨K,hK,hKc,hKf,hKy⟩ := step_at hG hS hl hδ (hB δ hδ hlδ hδU)
  refine ⟨δ,heq.symm ▸ hδ,hcb,.inr ⟨fun h ↦ hb (he.mp h),K,hK,hKc,
    fun i hi ↦ hKf _ (stage_real hG hδ hxκ hF hFx hi),fun y hy ↦ ?_⟩⟩
  obtain ⟨hym,a,ha,hag⟩ := hKy y hy
  obtain ⟨μ,hμ,hμa⟩ := hcof a ha
  exact ⟨hym,μ,hμ,fun i hi ↦ shorten (hag _ (stage_real hG hδ hdf hD hDd hi)) hμa (erefl _)⟩

/-- Requirements on each of the two forcing constructions. These
conditions suffices over a single constructible ground model. -/
@[expose] def Available (M : CTM.{u})
    (R : ∀ (V N : Set ZFSet.{u}) [TransitiveModel V] [TransitiveModel N], Prop) : Prop :=
  ∃ A : CSIterSpec M (aleph2In M.carrier), (Supplies A fun V Q ↦ IsPicIn V.carrier Q) ∧
    (Supplies A fun _ Q ↦ HasLaverProperty Q) ∧ Supplies A (Step R)

/-- Build the iteration using a fixed allocation of the limit stages and ordinary
Laver forcing at odd stages to guarantee the existence of a long scale. -/
theorem model_of_available
    (ha : ∀ V : CTM.{u}, Available V First)
    (hb : ∀ V : CTM.{u}, Available V Second) :
    ∃ N : CTM.{u}, AlternativesIn N.carrier := by
  obtain ⟨V,hL,hD,-⟩ := exists_ctm_diamondStat.{u}
  have hCH := gchIn_implies_chIn (gchIn_of_satisfies_axL hL)
  obtain ⟨A,hAp,hAl,hAs⟩ := ha V
  obtain ⟨B,hBp,hBl,hBs⟩ := hb V
  obtain ⟨T,hT,hT₁,hT₂⟩ := exists_reaching_split hD
  let S := alternate (mix A B hT) (laverIterSpec V)
  have hpic : AllPic S := allPic_alternate (supplies_mix hT hAp hBp)
    (supplies_laver.mono fun _ _ h ↦ h ▸ isPicIn_laver)
  have hl : AllLaver S := allLaver_alternate (supplies_mix hT hAl hBl)
    supplies_laver_hasLaverProperty
  obtain ⟨G,hG,-⟩ := exists_generic V (full S) (full S).one_mem_P
  refine ⟨finalModel hG,alternatives_of_steps hG (hpic.chStages hCH) hT₁ hT₂ hl
    supplies_laver_addsDominating.cofinally_right ?_ ?_⟩
  · intro δ hδ hlim ht
    have hs : SameStage S A δ := (SameStage.mix_left _
      (mem_evens_of_isLimitOrdinal hδ hlim)).trans (SameStage.mix_left hT ht)
    exact hs.stage hAs hδ (stageGeneric hG hδ)
  intro δ hδ hlim ht
  have hs : SameStage S B δ := (SameStage.mix_left _
    (mem_evens_of_isLimitOrdinal hδ hlim)).trans (SameStage.mix_right hT (ZFSet.mem_sdiff.mp ht).2)
  exact hs.stage hBs hδ (stageGeneric hG hδ)

open TreePoset FormulaMeta

/-- A single sentence interprets the compact alternatives in all transitive models. -/
theorem alternatives_sentence : ∃ φ : ZFFormula, φ.IsSentence ∧
    ∀ (V : Set ZFSet.{u}) [TransitiveModel V], Satisfies V φ ↔ AlternativesIn V := by
  refine HasSentence.of_uniform (P := AlternativesIn) ?_
  unfold AlternativesIn LongScale CountablyBounded Box HasBound Tall Captured
    IncreasingReal Intervals
  uform_auto

end TopologyByExample.OpenProblems.Resolved.TbeOp0006
end
open Set Filter Cardinal

namespace TopologyByExample.OpenProblems.Resolved.TbeOp0006

open PLotsSpace

local notation "B" => ℕ → ℕ

/-- Downward closure under eventual domination. -/
@[expose] public def down (C : Set B) : Set B := {z | ∃ t ∈ C, z ≤ᶠ[atTop] t}

/-- Arbitrarily late intervals prescribed by `q` throughout which `a` dominates `x`. -/
@[expose] public def good (x a q : B) : Prop :=
  ∀ m, ∃ n ≥ m, ∀ k ∈ Icc n (q n), x k ≤ a k

/-- Two compact-set alternatives along a dominating scale. The first alternative does
not need a separate assumption about the intervals. -/
@[expose] public def CompactAlternatives : Prop :=
  ∃ d : OmegaTwo → B, (∀ i j, i ≤ j → d i ≤ᶠ[atTop] d j) ∧
    (∀ z : B, ∃ i, z ≤ᶠ[atTop] d i) ∧
    ∀ x : OmegaTwo → B, (∀ i, Monotone (x i)) →
      ∃ δ : OmegaTwo, δ.IsOmegaOneLimit ∧
      ((∃ C, IsCompact C ∧ (∀ y ∈ C, ∃ j < δ, y ≤ᶠ[atTop] d j) ∧
        ∀ j < δ, ∃ i < δ, j ≤ i ∧ x i ∈ down C) ∨
      ((¬ ∃ μ < δ, ∀ i < δ, good (x i) (d μ) (d i)) ∧
        ∃ K, IsCompact K ∧ (∀ i < δ, x i ∈ down K) ∧
          ∀ y ∈ K, Monotone y ∧ ∃ μ < δ, ∀ i < δ, good y (d μ) (d i)))

variable {X : Type} [TopologicalSpace X] [LindelofSpace X]

private theorem lindelof_down {C : Set B} (hc : IsCompact C) :
    IsLindelof (univ (α := X) ×ˢ down C) := by
  choose f hf using fun n : ℕ ↦ hc.bddAbove_image (continuous_apply n).continuousOn
  let T (m : ℕ) := Icc (0 : B) (fun n ↦ max m (f n))
  let F (m : ℕ) (p : (B) × (B)) (n : ℕ) := if n < m then p.2 n else min (p.2 n) (p.1 n)
  have hF (m : ℕ) : Continuous (F m) := by
    refine continuous_pi fun n ↦ ?_
    by_cases h : n < m
    · simpa [F, h, Function.comp_def] using
        (continuous_apply n).comp (continuous_snd (X := B) (Y := B))
    simpa [F, h, Function.comp_def] using
      ((continuous_apply n).comp (continuous_snd (X := B) (Y := B))).min
      ((continuous_apply n).comp continuous_fst)
  have he : down C = ⋃ m, F m '' (C ×ˢ T m) := by
    ext z
    constructor
    · rintro ⟨t, ht, h⟩
      obtain ⟨N, hN⟩ := eventually_atTop.mp h
      obtain ⟨M, hM⟩ := ((finite_Iio N).image z).bddAbove
      refine mem_iUnion.mpr ⟨max M N, (t,z), ⟨ht, ?_⟩, ?_⟩
      · refine ⟨fun _ ↦ Nat.zero_le _, fun n ↦ ?_⟩
        by_cases h : n < N
        · exact (hM (mem_image_of_mem z h)).trans ((le_max_left _ _).trans (le_max_left _ _))
        exact (hN _ (le_of_not_gt h)).trans
          ((hf n (mem_image_of_mem _ ht)).trans (le_max_right _ _))
      funext n
      by_cases hn : n < max M N
      · simp [F, hn]
      simp [F, hn, min_eq_left (hN n ((le_max_right _ _).trans (le_of_not_gt hn)))]
    · intro hz
      obtain ⟨m, ⟨t,z⟩, ⟨ht, -⟩, rfl⟩ := mem_iUnion.mp hz
      refine ⟨t, ht, ?_⟩
      filter_upwards [eventually_ge_atTop m] with n hn
      simp [F, hn.not_gt]
  rw [he, prod_iUnion]
  exact isLindelof_iUnion fun m ↦ Dimension.IsLindelof.prod_isCompact isLindelof_univ
    ((hc.prod (show IsCompact (T m) from isCompact_Icc)).image (hF m))

private theorem small (i : OmegaTwo) : Nonempty (↥(Iic i) ↪ OmegaOne) := by
  let f (x : Iic i) : i.succ.toOrd.ToType := Ordinal.ToType.mk
    ⟨x.val.toOrd, OmegaTwo.toOrd_lt_iff.mpr (x.property.trans_lt i.lt_succ)⟩
  have hf : Function.Injective f := by
    intro x y h
    unfold f at h
    have he₀ := Ordinal.ToType.mk.injective h
    have he : x.val.toOrd = y.val.toOrd :=
      congrArg (fun a : Iio i.succ.toOrd ↦ a.val) he₀
    exact Subtype.ext (OmegaTwo.mkIso.symm.injective (Subtype.ext he))
  refine (Cardinal.le_def _ _).mp ((mk_le_of_injective hf).trans ?_)
  rw [mk_toType, OrdinalCardinalities.omegaOne]
  exact Order.le_of_lt_succ (lt_ord.mp i.succ.toOrd_lt)

private theorem one_stage {Z I : Type} [TopologicalSpace Z] [LinearOrder I]
    (hb : ∀ s : Set I, s.Countable → BddAbove s) {D : Set Z} (hd : IsLindelof D)
    {U : I → Set Z} (ho : ∀ i, IsOpen (U i)) (hm : Monotone U) (hc : D ⊆ ⋃ i, U i) :
    ∃ i, D ⊆ U i := by
  obtain ⟨s, hs, h⟩ := hd.elim_countable_subcover U ho hc
  obtain ⟨i, hi⟩ := hb s hs
  exact ⟨i, h.trans (iUnion₂_subset fun j hj ↦ hm (hi hj))⟩

private theorem below {δ : OmegaTwo} (hδ : δ.IsOmegaOneLimit)
    (s : Set (Iio δ)) (hc : s.Countable) : BddAbove s := by
  rcases s.eq_empty_or_nonempty with rfl | hs
  · obtain ⟨j, hj⟩ := hδ.1
    exact ⟨⟨j,hj⟩, by simp⟩
  obtain ⟨f, rfl⟩ := hc.exists_eq_range hs
  obtain ⟨b, hb, h⟩ := hδ.2.2 (fun n ↦ (f n).val) fun n ↦ (f n).property
  exact ⟨⟨b,hb⟩, by rintro _ ⟨n, rfl⟩; exact (h n).le⟩

private theorem omits {d : OmegaTwo → B} (hm : ∀ i j, i ≤ j → d i ≤ᶠ[atTop] d j)
    (hd : ∀ z : B, ∃ i, z ≤ᶠ[atTop] d i) {ι : Type} (V : ι → Set (X × (B)))
    (ho : ∀ i, IsOpen (V i)) (hn : ∀ t : Set ι, t.Countable → ∃ p, p ∉ ⋃ i ∈ t, V i)
    (S : OmegaTwo → Set ι) (hS : ∀ i, (S i).Countable) (i : OmegaTwo) :
    ∃ p, p ∉ ⋃ j ∈ Iic i, ⋃ k ∈ S j, V k := by
  obtain ⟨e⟩ := small i
  let T (a : OmegaOne) := ⋃ j ∈ e ⁻¹' Iic a, S j.val
  have ht (a : OmegaOne) : (T a).Countable :=
    ((OmegaOne.countable_Iic a).preimage e.injective).biUnion fun _ _ ↦ hS _
  choose p hp using fun a ↦ hn _ (ht a)
  choose j hj using fun a ↦ hd (p a).2
  obtain ⟨b, hb⟩ := OmegaTwo.exists_gt_of_omegaOne j
  let U (a : OmegaOne) := ⋃ k ∈ T a, V k
  have hu (a : OmegaOne) : IsOpen (U a) := isOpen_biUnion fun k _ ↦ ho k
  have hu' : Monotone U := by
    intro a b hab
    have hT : T a ⊆ T b := iUnion₂_subset fun j hj ↦
      subset_iUnion₂_of_subset j (show j ∈ e ⁻¹' Iic b from (show e j ≤ a from hj).trans hab)
        Subset.rfl
    exact iUnion₂_subset fun k hk ↦ subset_iUnion₂_of_subset k (hT hk) Subset.rfl
  by_contra! hc
  have hcov : Set.univ ×ˢ down {d b} ⊆ ⋃ a, U a := by
    intro q _
    obtain ⟨j, hji, hq⟩ := mem_iUnion₂.mp (hc q)
    obtain ⟨k, hk, hq⟩ := mem_iUnion₂.mp hq
    exact mem_iUnion.mpr ⟨e ⟨j,hji⟩, mem_iUnion₂.mpr
      ⟨k, mem_iUnion₂.mpr ⟨⟨j,hji⟩, mem_preimage.mpr (mem_Iic.mpr le_rfl), hk⟩, hq⟩⟩
  obtain ⟨a, ha⟩ := one_stage (fun _ ↦ OmegaOne.bddAbove_of_countable)
    (lindelof_down isCompact_singleton) hu hu' hcov
  exact hp a (ha ⟨trivial, _, rfl, (hj a).trans (hm _ _ (hb a).le)⟩)

private theorem good_of_le {x a q : B} (h : x ≤ᶠ[atTop] a) : good x a q := by
  obtain ⟨N, hN⟩ := eventually_atTop.mp h
  exact fun m ↦ ⟨max m N, le_max_left _ _, fun _ hk ↦ hN _ ((le_max_right _ _).trans hk.1)⟩

private theorem good_mono {x a b q : B} (h : good x a q) (h' : a ≤ᶠ[atTop] b) :
    good x b q := by
  obtain ⟨N, hN⟩ := eventually_atTop.mp h'
  intro m
  obtain ⟨n, hn, h⟩ := h (max m N)
  exact ⟨n, (le_max_left _ _).trans hn, fun k hk ↦
    (h k hk).trans (hN k (((le_max_right _ _).trans hn).trans hk.1))⟩

omit [TopologicalSpace X] [LindelofSpace X] in
private theorem witnesses {d : OmegaTwo → B} (hm : ∀ i j, i ≤ j → d i ≤ᶠ[atTop] d j)
    (hd : ∀ z : B, ∃ i, z ≤ᶠ[atTop] d i) (U : Set (X × (B)))
    (hu : ∃ p, p ∉ U) (q : B) :
    ∃ x : B, Monotone x ∧ (∃ p ∉ U, p.2 ≤ᶠ[atTop] x) ∧
      ∀ y : B, Monotone y → (∃ p ∉ U, p.2 ≤ᶠ[atTop] y) →
        ∀ μ, good y (d μ) q → good x (d μ) q := by
  let A : Set OmegaTwo := {μ | ∃ y : B, Monotone y ∧ (∃ p ∉ U, p.2 ≤ᶠ[atTop] y) ∧
    good y (d μ) q}
  have ha : A.Nonempty := by
    obtain ⟨p, hp⟩ := hu
    let y (n : ℕ) := (Finset.range (n + 1)).sup p.2
    have hy : Monotone y := fun _ _ h ↦ Finset.sup_mono
      (Finset.range_mono (Nat.succ_le_succ h))
    obtain ⟨μ, hμ⟩ := hd y
    exact ⟨μ, y, hy, ⟨p, hp, Eventually.of_forall fun n ↦
      Finset.le_sup (f := p.2) (Finset.mem_range.mpr (Nat.lt_succ_self n))⟩, good_of_le hμ⟩
  obtain ⟨x, hx, h, hg⟩ := wellFounded_lt.min_mem A ha
  refine ⟨x, hx, h, fun y hy h μ hμ ↦ good_mono hg (hm _ _ ?_)⟩
  exact WellFoundedLT.min_le (show μ ∈ A from ⟨y, hy, h, hμ⟩)

/-- The compact alternatives suffice for every Lindelöf factor, without any
separation hypothesis. -/
public theorem product_lindelof (h : CompactAlternatives) : LindelofSpace (X × (B)) := by
  obtain ⟨d, hm, hd, ha⟩ := h
  refine isLindelof_univ_iff.mp (isLindelof_of_countable_subcover fun {ι} V ho hc ↦ ?_)
  by_contra! hn
  have hn' (t : Set ι) (ht : t.Countable) : ∃ p, p ∉ ⋃ k ∈ t, V k := by
    by_contra! h
    exact hn t ht (fun p _ ↦ h p)
  choose S hS hcov using fun i ↦
    (lindelof_down (X := X) (isCompact_singleton (x := d i))).elim_countable_subcover V ho
      ((subset_univ _).trans hc)
  let U (i : OmegaTwo) := ⋃ j ∈ Iic i, ⋃ k ∈ S j, V k
  have hu (i : OmegaTwo) : IsOpen (U i) :=
    isOpen_biUnion fun _ _ ↦ isOpen_biUnion fun k _ ↦ ho k
  have hu' : Monotone U := fun _ _ h ↦ iUnion₂_subset fun j hj ↦
    subset_iUnion₂_of_subset j ((mem_Iic.mp hj).trans h) Subset.rfl
  choose x hx hp hg using fun i ↦ witnesses hm hd (U i) (omits hm hd V ho hn' S hS i) (d i)
  obtain ⟨δ, hδ, halt⟩ := ha x hx
  have stage {K : Set B} (hk : IsCompact K)
      (hc : Set.univ ×ˢ down K ⊆ ⋃ i : Iio δ, U i.val) :
      ∃ i < δ, Set.univ ×ˢ down K ⊆ U i := by
    obtain ⟨j, hj⟩ := one_stage (below hδ) (lindelof_down hk) (fun i ↦ hu i.val)
      (fun _ _ h ↦ hu' h) hc
    exact ⟨j.val, j.property, hj⟩
  rcases halt with ⟨C, hC, hs, hcof⟩ | ⟨hbad, K, hk, hdom, hall⟩
  · have hc' : Set.univ ×ˢ down C ⊆ ⋃ i : Iio δ, U i.val := by
      rintro p ⟨-, y, hy, hpy⟩
      obtain ⟨j, hj, hle⟩ := hs y hy
      exact mem_iUnion.mpr ⟨⟨j,hj⟩, mem_iUnion₂.mpr
        ⟨j, mem_Iic.mpr le_rfl, hcov j ⟨trivial, _, rfl, hpy.trans hle⟩⟩⟩
    obtain ⟨j, hj, he⟩ := stage hC hc'
    obtain ⟨i, -, hji, y, hy, hxy⟩ := hcof j hj
    obtain ⟨p, hpu, hpx⟩ := hp i
    exact hpu (hu' hji (he ⟨trivial, y, hy, hpx.trans hxy⟩))
  · have hmiss : ¬ Set.univ ×ˢ down K ⊆ ⋃ i : Iio δ, U i.val := by
      intro h
      obtain ⟨i, hi, he⟩ := stage hk h
      obtain ⟨p, hpu, hpx⟩ := hp i
      obtain ⟨y, hy, hxy⟩ := hdom i hi
      exact hpu (he ⟨trivial, y, hy, hpx.trans hxy⟩)
    obtain ⟨p, ⟨-, y, hy, hpy⟩, hpu⟩ := not_subset.mp hmiss
    obtain ⟨hym, μ, hμ, hg'⟩ := hall y hy
    exact hbad ⟨μ, hμ, fun i hi ↦ hg i y hym
      ⟨p, fun h ↦ hpu (mem_iUnion.mpr ⟨⟨i,hi⟩, h⟩), hpy⟩ μ (hg' i hi)⟩

/-- Reduction of the negative direction of Michael's problem to the compact alternatives. -/
public theorem disproved_of_compact (h : CompactAlternatives) :
    ¬ SetTheoreticFlagship.MichaelLindelofProductProblem := by
  rintro ⟨X, t, -, -, hX, hn⟩
  exact hn (product_lindelof h)

end TopologyByExample.OpenProblems.Resolved.TbeOp0006

namespace TopologyByExample.OpenProblems.Resolved.TbeOp0006

open Forcing Forcing.TransitiveModel Forcing.MillerReflect UniverseCode PLotsSpace

local notation "B" => ℕ → ℕ
private abbrev U := (Set.univ : Set ZFSet.{0})

private theorem ord_two_eq : aleph2In U = ordTwo.toZFSet := by
  rw [aleph2In_univ,ordTwo,Cardinal.succ_aleph,Cardinal.ord_aleph,one_add_one_eq_two]

private noncomputable abbrev OrdCode : UniverseCode OmegaTwo (aleph2In U) := ord ord_two_eq

private noncomputable abbrev RealCode : UniverseCode (B) (omegaFunsIn U) := nat.maps nat

private theorem ord_enc {i j : OmegaTwo} : OrdCode.enc i ∈ OrdCode.enc j ↔ i < j :=
  ord_mem_ord

private theorem ord_sub {i j : OmegaTwo} : OrdCode.enc i ⊆ OrdCode.enc j ↔ i ≤ j :=
  ord_subset_ord

private theorem ord_exists {x : ZFSet.{0}} {δ : OmegaTwo} (hx : x ∈ OrdCode.enc δ) :
    ∃ i < δ, OrdCode.enc i = x := mem_ord.mp hx

private theorem omega_limit {δ : OmegaTwo} (hc : CountablyBounded U (OrdCode.enc δ)) :
    δ.IsOmegaOneLimit := by
  have bound (u : ℕ → OmegaTwo) (h : ∀ n, u n < δ) : ∃ γ < δ, ∀ n, u n < γ := by
    have hs : OrdCode.subsetCode (range u) ⊆ OrdCode.enc δ := by
      intro x hx
      obtain ⟨_,⟨n,rfl⟩,rfl⟩ := OrdCode.mem_subsetCode.mp hx
      exact ord_enc.mpr (h n)
    obtain ⟨b,hb,hle⟩ := hc _ (mem_univ _) hs
      (OrdCode.countable_iff.mpr (countable_range u))
    obtain ⟨γ,hγ,rfl⟩ := ord_exists hb
    exact ⟨γ,hγ,fun n ↦ ord_enc.mp (hle (OrdCode.enc_mem.mpr (mem_range_self n)))⟩
  obtain ⟨b,hb⟩ := OCAZFC.countablyBounded_nonempty hc
  obtain ⟨β,hβ,-⟩ := ord_exists hb
  refine ⟨⟨β,hβ⟩,fun i hi ↦ ?_,bound⟩
  obtain ⟨γ,hγ,h⟩ := bound (fun _ ↦ i) fun _ ↦ hi
  exact ⟨γ,hγ,h 0⟩

private theorem real_apply (x : B) (n : ℕ) : apply (RealCode.enc x) (zfNat n) = zfNat (x n) :=
  nat.apply_graph nat x n

private theorem real_le {x y : B} :
    EventuallyLe (RealCode.enc x) (RealCode.enc y) ↔ x ≤ᶠ[atTop] y := by
  rw [EventuallyLe,Filter.EventuallyLE,Filter.eventually_atTop]
  simp only [mem_omega_iff]
  constructor
  · rintro ⟨_,⟨n,rfl⟩,h⟩
    refine ⟨n,fun k hk ↦ ?_⟩
    simpa only [real_apply,zfNat_subset_iff] using h _ ⟨k,rfl⟩ (zfNat_subset_iff.mpr hk)
  rintro ⟨n,h⟩
  refine ⟨_,⟨n,rfl⟩,?_⟩
  rintro _ ⟨k,rfl⟩ hk
  rw [real_apply,real_apply,zfNat_subset_iff]
  exact h k (zfNat_subset_iff.mp hk)

private theorem increasing_iff {x : B} : IncreasingReal (RealCode.enc x) ↔ Monotone x := by
  constructor
  · intro h
    refine monotone_iff_forall_lt.mpr fun i j hij ↦ ?_
    simpa only [real_apply,zfNat_subset_iff] using h _ (zfNat_mem_omega j) _
      (zfNat_mem_iff.mpr hij)
  intro h n hn i hi
  obtain ⟨n,rfl⟩ := mem_omega_iff.mp hn
  obtain ⟨i,rfl⟩ := mem_omega_iff.mp (isOrdinal_omega.isTransitive _ hn hi)
  rw [real_apply,real_apply,zfNat_subset_iff]
  exact h (zfNat_mem_iff.mp hi).le

private theorem intervals_iff {x a q : B} :
    Intervals (RealCode.enc x) (RealCode.enc a) (RealCode.enc q) ↔ good x a q := by
  constructor
  · intro h m
    obtain ⟨n,hn,hm,hb⟩ := h _ (zfNat_mem_omega m)
    obtain ⟨n,rfl⟩ := mem_omega_iff.mp hn
    refine ⟨n,zfNat_subset_iff.mp hm,fun k hk ↦ ?_⟩
    have ht := hb _ (zfNat_mem_omega k) (zfNat_subset_iff.mpr hk.1)
    rw [real_apply,real_apply,real_apply,zfNat_subset_iff,zfNat_subset_iff] at ht
    exact ht hk.2
  intro h m hm
  obtain ⟨m,rfl⟩ := mem_omega_iff.mp hm
  obtain ⟨n,hn,hb⟩ := h m
  refine ⟨_,zfNat_mem_omega n,zfNat_subset_iff.mpr hn,fun k hk ↦ ?_⟩
  obtain ⟨k,rfl⟩ := mem_omega_iff.mp hk
  rw [real_apply,real_apply,real_apply,zfNat_subset_iff,zfNat_subset_iff,zfNat_subset_iff]
  exact fun h₁ h₂ ↦ hb k ⟨h₁,h₂⟩

private theorem compact_preim {C : ZFSet.{0}} (hc : Box U C) :
    IsCompact (RealCode.preim C) := by
  have hb (n : ℕ) : ∃ k : ℕ, ∀ x ∈ RealCode.preim C, x n ≤ k := by
    obtain ⟨b,hb,h⟩ := hc.2.1 _ (zfNat_mem_omega n)
    obtain ⟨k,rfl⟩ := mem_omega_iff.mp hb
    refine ⟨k,fun x hx ↦ ?_⟩
    simpa only [real_apply,zfNat_subset_iff] using h (RealCode.enc x) hx
  choose b hb using hb
  have hs : RealCode.preim C ⊆ Icc (0 : B) b :=
    fun x hx ↦ ⟨fun _ ↦ Nat.zero_le _,fun n ↦ hb n x hx⟩
  refine isCompact_Icc.of_isClosed_subset (isClosed_of_closure_subset ?_) hs
  intro y hy
  refine hc.2.2 _ (RealCode.mem y) fun n hn ↦ ?_
  obtain ⟨n,rfl⟩ := mem_omega_iff.mp hn
  obtain ⟨x,hx,hxc⟩ := mem_closure_iff.mp hy _
    (PiNat.isOpen_cylinder (fun _ ↦ ℕ) y n) (PiNat.self_mem_cylinder _ _)
  refine ⟨RealCode.enc x,hxc,fun i hi ↦ ?_⟩
  obtain ⟨i,rfl⟩ := mem_omega_iff.mp (isOrdinal_omega.isTransitive _ hn hi)
  rw [real_apply,real_apply,PiNat.mem_cylinder_iff.mp hx _ (zfNat_mem_iff.mp hi)]

private theorem down_of_captured {x : B} {C : ZFSet.{0}} (hc : Box U C)
    (h : Captured (RealCode.enc x) C) : x ∈ down (RealCode.preim C) := by
  obtain ⟨y,hy,hle⟩ := h
  obtain ⟨y,rfl⟩ := (RealCode.mem_iff _).mp (hc.1 hy)
  exact ⟨y,hy,real_le.mp hle⟩

private noncomputable abbrev coded (f : OmegaTwo → B) := OrdCode.graph RealCode f

private theorem lookup (f : OmegaTwo → B) (i : OmegaTwo) :
    apply (coded f) (OrdCode.enc i) = RealCode.enc (f i) := OrdCode.apply_graph RealCode f i

/-- Read the set theoretic compact alternatives in the universe of sets. -/
public theorem compact_alternatives_of_univ
    (h : AlternativesIn (Set.univ : Set ZFSet.{0})) : CompactAlternatives := by
  obtain ⟨D,-,⟨hD,-,hm,hd⟩,ha⟩ := h
  obtain ⟨d,he⟩ := ((OrdCode.maps RealCode).mem_iff D).mp
    ((mem_funsIn (mem_univ _) (mem_univ _)).mpr ⟨mem_univ _,hD⟩)
  change coded d = D at he
  subst D
  refine ⟨d,fun i j hij ↦ ?_,fun z ↦ ?_,fun x hx ↦ ?_⟩
  · rcases hij.eq_or_lt with rfl | h
    · exact Filter.EventuallyLE.rfl
    have h' := hm _ (OrdCode.mem j) _ (ord_enc.mpr h)
    rwa [lookup,lookup,real_le] at h'
  · obtain ⟨i,hi,h⟩ := hd _ (RealCode.mem z)
    obtain ⟨i,rfl⟩ := (OrdCode.mem_iff _).mp hi
    exact ⟨i,by rwa [lookup,real_le] at h⟩
  have hxm : ∀ i ∈ aleph2In U, IncreasingReal (apply (coded x) i) := by
    intro i hi
    obtain ⟨i,rfl⟩ := (OrdCode.mem_iff _).mp hi
    rw [lookup,increasing_iff]
    exact hx i
  obtain ⟨δ,hδ,hcb,ht⟩ := ha _ (mem_univ _) (OrdCode.isFunc_graph RealCode x) hxm
  obtain ⟨δ,rfl⟩ := (OrdCode.mem_iff _).mp hδ
  refine ⟨δ,omega_limit hcb,?_⟩
  rcases ht with ⟨C,-,hC,hC₁,hC₂⟩ | ⟨hn,K,-,hK,hK₁,hK₂⟩
  · refine .inl ⟨_,compact_preim hC,fun y hy ↦ ?_,fun j hj ↦ ?_⟩
    · obtain ⟨i,hi,h⟩ := hC₁ (RealCode.enc y) hy
      obtain ⟨i,hi,rfl⟩ := ord_exists hi
      exact ⟨i,ord_enc.mp hi,by rwa [lookup,real_le] at h⟩
    obtain ⟨i,hi,hji,h⟩ := hC₂ _ (ord_enc.mpr hj)
    obtain ⟨i,hi,rfl⟩ := ord_exists hi
    rw [lookup] at h
    exact ⟨i,ord_enc.mp hi,ord_sub.mp hji,down_of_captured hC h⟩
  refine .inr ⟨?_,_,compact_preim hK,fun i hi ↦ ?_,fun y hy ↦ ?_⟩
  · rintro ⟨μ,hμ,hb⟩
    refine hn ⟨_,ord_enc.mpr hμ,fun i hi ↦ ?_⟩
    obtain ⟨i,hi,rfl⟩ := ord_exists hi
    rw [lookup,lookup,lookup,intervals_iff]
    exact hb i (ord_enc.mp hi)
  · have h' := hK₁ _ (ord_enc.mpr hi)
    rw [lookup] at h'
    exact down_of_captured hK h'
  obtain ⟨hym,μ,hμ,h⟩ := hK₂ (RealCode.enc y) hy
  obtain ⟨μ,hμ,rfl⟩ := ord_exists hμ
  refine ⟨increasing_iff.mp hym,μ,ord_enc.mp hμ,fun i hi ↦ ?_⟩
  have h' := h _ (ord_enc.mpr hi)
  rwa [lookup,lookup,intervals_iff] at h'

/-- The closed sentence of the forcing argument implies that there is no Michael space. -/
public theorem disproved (h : AlternativesIn (Set.univ : Set ZFSet.{0})) :
    ¬ SetTheoreticFlagship.MichaelLindelofProductProblem :=
  disproved_of_compact (compact_alternatives_of_univ h)

/-- A certificate of the hypothesis of `disproved` from the two iterands. -/
public theorem consistent_of_available (ha : ∀ V : CTM.{0}, Available V First)
    (hb : ∀ V : CTM.{0}, Available V Second) :
    Nonempty (ConsistentWithZFC (AlternativesIn (Set.univ : Set ZFSet.{0}))) :=
  HasSentence.consistent (Q := AlternativesIn) alternatives_sentence Iff.rfl
    (model_of_available ha hb)

end TopologyByExample.OpenProblems.Resolved.TbeOp0006
namespace TopologyByExample.OpenProblems.Resolved.TbeOp0006

open Forcing Forcing.TransitiveModel Forcing.ProperPreservation Forcing.PartitionForcing

universe u

variable {L : Set ZFSet.{u}} [TransitiveModel L]
  {V W : Set ZFSet.{u}} [TransitiveModel V] [TransitiveModel W]
  {X F f : ZFSet.{u}}

private def block (δ ε n i : ZFSet.{u}) : Prop :=
  apply δ n ⊆ i ∧ i ∈ apply ε n

omit [TransitiveModel V] in
private theorem bounds {δ ε : ZFSet.{u}} (hδ : Width V (fun n ↦ n * n) δ)
    (hε : Width V (fun n ↦ (n + 1) * (n + 1)) ε) {n i : ℕ} :
    block δ ε (zfNat n) (zfNat i) ↔ n * n ≤ i ∧ i < (n + 1) * (n + 1) := by
  rw [block, hδ.apply_eq, hε.apply_eq, zfNat_subset_iff, zfNat_mem_iff]

omit [TransitiveModel V] in
private theorem unique {δ ε : ZFSet.{u}} (hδ : Width V (fun n ↦ n * n) δ)
    (hε : Width V (fun n ↦ (n + 1) * (n + 1)) ε) {n m i}
    (hn : n ∈ ZFSet.omega) (hm : m ∈ ZFSet.omega) (hi : i ∈ ZFSet.omega)
    (hb : block δ ε n i) (hc : block δ ε m i) : n = m := by
  obtain ⟨n,rfl⟩ := mem_omega_iff.mp hn
  obtain ⟨m,rfl⟩ := mem_omega_iff.mp hm
  obtain ⟨i,rfl⟩ := mem_omega_iff.mp hi
  obtain ⟨hn,hn'⟩ := (bounds hδ hε).mp hb
  obtain ⟨hm,hm'⟩ := (bounds hδ hε).mp hc
  rcases lt_trichotomy n m with h | rfl | h
  · exact (hn'.not_ge ((Nat.mul_le_mul h h).trans hm)).elim
  · rfl
  exact (hm'.not_ge ((Nat.mul_le_mul h h).trans hn)).elim

private def tuple (δ ε X n t : ZFSet.{u}) : Prop :=
  (∀ z ∈ t, ∃ i ∈ ZFSet.omega, ∃ x ∈ X, z = ZFSet.pair i x ∧ block δ ε n i) ∧
    ∀ i ∈ ZFSet.omega, block δ ε n i → ∃ x ∈ X, ZFSet.pair i x ∈ t

omit [TransitiveModel V] in
private theorem tuples_finite {δ ε : ZFSet.{u}} (hε : Width V (fun n ↦ (n + 1) * (n + 1)) ε)
    (hc : ∀ n, (slice F n).Finite) (n : ℕ) :
    {t | t ⊆ F ∧ tuple δ ε X (zfNat n) t}.Finite := by
  let B := ⋃ i ∈ Set.Iio ((n + 1) * (n + 1)),
    (fun x ↦ ZFSet.pair (zfNat i) x) '' slice F i
  have hB : B.Finite := (Set.finite_Iio _).biUnion fun i _ ↦ (hc i).image _
  have ht : Set.InjOn (fun t : ZFSet.{u} ↦ {z | z ∈ t}) {t | t ⊆ F ∧ tuple δ ε X (zfNat n) t} :=
    fun _ _ _ _ h ↦ ZFSet.ext fun z ↦ Set.ext_iff.mp h z
  refine Set.Finite.of_injOn (f := fun t : ZFSet.{u} ↦ {z | z ∈ t}) ?_ ht hB.powerset
  intro t ht z hz
  obtain ⟨i,hi,x,_,rfl,hb⟩ := ht.2.1 z hz
  obtain ⟨i,rfl⟩ := mem_omega_iff.mp hi
  exact Set.mem_iUnion₂.mpr ⟨i,zfNat_mem_iff.mp (hε.apply_eq n ▸ hb.2),x,ht.1 hz,rfl⟩

private theorem packed {δ ε : ZFSet.{u}} (hVW : V ⊆ W) (h : Localizes L V W)
    (hδ : Width V (fun n ↦ n * n) δ) (hε : Width V (fun n ↦ (n + 1) * (n + 1)) ε)
    (hLV : L ⊆ V) (hXL : X ∈ L) (hFs : F ⊆ ZFSet.prod ZFSet.omega X)
    (hF : F ∈ V) (hc : ∀ n, (slice F n).Finite)
    (hf : f ∈ W) (hff : ZFSet.IsFunc ZFSet.omega X f) (hsub : f ⊆ F) :
    ∃ S, Slim V (finSubsetsIn V F) (fun n ↦ n + 1) S ∧
      ∀ n ∈ ZFSet.omega, ∃ t ∈ finSubsetsIn V F,
        tuple δ ε X n t ∧ ZFSet.pair n t ∈ S ∧ t ⊆ f := by
  have hX := hLV hXL
  let T := finSubsetsIn V F
  have hT : T ∈ V := finSubsetsIn_mem hF
  let U := ZFSet.pairSep (tuple δ ε X) ZFSet.omega T
  have hd := hδ.mem
  have he := hε.mem
  have hU : U ∈ V := pairSep_mem (by unfold tuple block; zfdef) omega_mem hT
  have hUs : U ⊆ ZFSet.prod ZFSet.omega T := by
    intro z hz
    obtain ⟨n,hn,t,ht,rfl,-⟩ := ZFSet.mem_pairSep.mp hz
    exact ZFSet.pair_mem_prod.mpr ⟨hn,ht⟩
  have htup {n t} (ht : ZFSet.pair n t ∈ U) : tuple δ ε X n t := by
    obtain ⟨_,_,_,_,h,ht⟩ := ZFSet.mem_pairSep.mp ht
    obtain ⟨rfl,rfl⟩ := ZFSet.pair_inj.mp h
    exact ht
  have hTW := hVW hT
  have hUW := hVW hU
  let g := ZFSet.pairSep (fun n t ↦ ZFSet.pair n t ∈ U ∧ t ⊆ f) ZFSet.omega T
  have hg : g ∈ W := pairSep_mem (by zfdef) omega_mem hTW
  have hgs : g ⊆ U := by
    intro z hz
    obtain ⟨_,_,_,_,rfl,h,-⟩ := ZFSet.mem_pairSep.mp hz
    exact h
  have hgsub {n t} (h : ZFSet.pair n t ∈ g) : t ⊆ f := by
    obtain ⟨_,_,_,_,he,_,h⟩ := ZFSet.mem_pairSep.mp h
    obtain ⟨rfl,rfl⟩ := ZFSet.pair_inj.mp he
    exact h
  have hgf : ZFSet.IsFunc ZFSet.omega T g := by
    refine ⟨fun _ hz ↦ hUs (hgs hz), fun n hn ↦ ?_⟩
    obtain ⟨n,rfl⟩ := mem_omega_iff.mp hn
    let t := ZFSet.sep (fun z ↦ ∃ i ∈ ZFSet.omega, ∃ x ∈ X,
      z = ZFSet.pair i x ∧ block δ ε (zfNat n) i) f
    have hft : t ⊆ F := fun _ hz ↦ hsub (ZFSet.mem_sep.mp hz).1
    have ht : tuple δ ε X (zfNat n) t := by
      refine ⟨fun _ hz ↦ (ZFSet.mem_sep.mp hz).2,fun i hi hb ↦ ?_⟩
      obtain ⟨x,hx,-⟩ := hff.2 _ hi
      have hm := (ZFSet.pair_mem_prod.mp (hff.1 hx)).2
      exact ⟨x,hm,ZFSet.mem_sep.mpr ⟨hx,i,hi,x,hm,rfl,hb⟩⟩
    have hfin : {z | z ∈ t}.Finite := by
      have hs : {z | z ∈ t} ⊆ Set.range (fun i : Fin ((n + 1) * (n + 1)) ↦
          ZFSet.pair (zfNat i.val) (apply f (zfNat i.val))) := by
        intro z hz
        obtain ⟨i,hi,x,_,rfl,hb⟩ := ht.1 z hz
        obtain ⟨i,rfl⟩ := mem_omega_iff.mp hi
        refine ⟨⟨i,((bounds hδ hε).mp hb).2⟩,?_⟩
        exact congrArg _ (apply_eq_of_mem (isFunction_of_isFunc hff) (ZFSet.mem_sep.mp hz).1)
      exact (Set.finite_range _).subset hs
    have htT : t ∈ T := mem_finSubsetsIn_of_finite hF hfin hft
    have htU : ZFSet.pair (zfNat n) t ∈ U :=
      ZFSet.mem_pairSep.mpr ⟨_,hn,_,htT,rfl,ht⟩
    refine ⟨t,ZFSet.mem_pairSep.mpr ⟨_,hn,_,htT,rfl,htU,ZFSet.sep_subset⟩,fun u hu ↦ ?_⟩
    have hut := htup (hgs hu)
    exact ZFSet.ext fun z ↦ ⟨fun hz ↦ ZFSet.mem_sep.mpr ⟨hgsub hu hz,hut.1 _ hz⟩,fun hz ↦ by
      obtain ⟨i,hi,x,_,rfl,hb⟩ := ht.1 z hz
      obtain ⟨y,_,hy⟩ := hut.2 i hi hb
      have hxy := (isFunction_of_isFunc hff).2 _ _ _ (hgsub hu hy) (ZFSet.mem_sep.mp hz).1
      rwa [← hxy]⟩
  obtain ⟨γ,hγ⟩ := exists_width_succ (L := L)
  have hp := prod_mem omega_mem hXL
  have hpT := finSubsetsIn_mem hp
  have hemb : T ⊆ finSubsetsIn L (ZFSet.prod ZFSet.omega X) := fun t ht ↦
    mem_finSubsetsIn_of_finite hp (finite_of_mem_finSubsetsIn hF ht)
      (fun _ hz ↦ hFs (subset_of_mem_finSubsetsIn hF ht hz))
  have hprod : ZFSet.prod ZFSet.omega T ⊆
      ZFSet.prod ZFSet.omega (finSubsetsIn L (ZFSet.prod ZFSet.omega X)) := by
    intro z hz
    obtain ⟨i,hi,t,ht,rfl⟩ := ZFSet.mem_prod.mp hz
    exact ZFSet.pair_mem_prod.mpr ⟨hi,hemb ht⟩
  obtain ⟨S,hS,hgS⟩ := h _ γ hγ (fun k ↦ ⟨k,fun _ _ ↦ by omega⟩) (fun _ ↦ by omega)
    _ hpT _ hU (fun _ hz ↦ hprod (hUs hz))
    (fun n ↦ (tuples_finite hε hc (δ := δ) (X := X) n).subset fun t ht ↦
      ⟨subset_of_mem_finSubsetsIn hF (ZFSet.pair_mem_prod.mp (hUs ht)).2,htup ht⟩)
    _ hg ⟨fun _ hz ↦ hprod (hgf.1 hz),hgf.2⟩ hgs
  have hs : Slim V T (fun n ↦ n + 1) (S ∩ U) :=
    ⟨inter_mem hS.mem hU,fun _ hz ↦ hUs (ZFSet.mem_inter.mp hz).2,
      fun n ↦ (Set.encard_le_encard (slice_mono (fun _ hz ↦ (ZFSet.mem_inter.mp hz).1) n)).trans
        (hS.bound n)⟩
  refine ⟨S ∩ U,hs,fun n hn ↦ ?_⟩
  obtain ⟨t,ht,-⟩ := hgf.2 n hn
  exact ⟨t,(ZFSet.pair_mem_prod.mp (hgf.1 ht)).2,htup (hgs ht),
    ZFSet.mem_inter.mpr ⟨hgS ht,hgs ht⟩,hgsub ht⟩

private def hits (δ ε X S T n a : ZFSet.{u}) : Prop :=
  (∀ i ∈ ZFSet.omega, ∀ x ∈ X, ∀ y ∈ X,
    ZFSet.pair i x ∈ a → ZFSet.pair i y ∈ a → x = y) ∧
  ∀ t ∈ T, ZFSet.pair n t ∈ S → tuple δ ε X n t →
    ∃ i ∈ ZFSet.omega, block δ ε n i ∧ ∃ x ∈ X, ZFSet.pair i x ∈ a ∧ ZFSet.pair i x ∈ t

private theorem guess {δ ε S : ZFSet.{u}} (hδ : Width V (fun n ↦ n * n) δ)
    (hε : Width V (fun n ↦ (n + 1) * (n + 1)) ε) (hF : F ∈ V)
    (hS : Slim V (finSubsetsIn V F) (fun n ↦ n + 1) S) (n : ℕ) :
    ∃ a ∈ finSubsetsIn V F, hits δ ε X S (finSubsetsIn V F) (zfNat n) a := by
  classical
  let K := {t | t ∈ finSubsetsIn V F ∧ ZFSet.pair (zfNat n) t ∈ S ∧ tuple δ ε X (zfNat n) t}
  have hb : K.encard ≤ (↑(n + 1) : ℕ∞) :=
    (Set.encard_le_encard (s := K) (t := slice S n) fun _ ht ↦ ht.2.1).trans (hS.bound n)
  have hk := Set.finite_of_encard_le_coe hb
  obtain ⟨L,hL⟩ := hk.exists_finset_coe
  have hcard : L.card ≤ n + 1 := by
    rw [← hL,Set.encard_coe_eq_coe_finsetCard] at hb
    exact_mod_cast hb
  let j (t : ↥L) := n * n + (L.equivFin t).val
  have hj (t) : block δ ε (zfNat n) (zfNat (j t)) := by
    refine (bounds hδ hε).mpr ⟨Nat.le_add_right _ _,?_⟩
    have ht := (L.equivFin t).isLt
    dsimp [j]
    nlinarith
  have ht (t : ↥L) : t.val ∈ K := hL ▸ t.property
  choose x hx hxt using fun t ↦ (ht t).2.2.2 _ (zfNat_mem_omega _) (hj t)
  let p (t : ↥L) := ZFSet.pair (zfNat (j t)) (x t)
  have hp (t) : p t ∈ F := subset_of_mem_finSubsetsIn hF (ht t).1 (hxt t)
  obtain ⟨a,_,ha⟩ := finite_mem (V := V) (Set.finite_range p) (by
    rintro _ ⟨t,rfl⟩
    exact trans hF (hp t))
  have haf : {z | z ∈ a}.Finite := (Set.finite_range p).subset fun z hz ↦ (ha z).mp hz
  have has : a ⊆ F := by
    intro z hz
    obtain ⟨t,rfl⟩ := (ha z).mp hz
    exact hp t
  refine ⟨a,mem_finSubsetsIn_of_finite hF haf has,?_,?_⟩
  · intro i _ y _ z _ hy hz
    obtain ⟨s,hs⟩ := (ha _).mp hy
    obtain ⟨t,ht⟩ := (ha _).mp hz
    obtain ⟨h₁,h₂⟩ := ZFSet.pair_inj.mp hs
    obtain ⟨h₃,h₄⟩ := ZFSet.pair_inj.mp ht
    have hst : s = t := L.equivFin.injective (Fin.ext (Nat.add_left_cancel
      (zfNat_injective (h₁.trans h₃.symm))))
    exact h₂.symm.trans (hst ▸ h₄)
  intro t ht hs h
  have hm : t ∈ (L : Set _) := by rw [hL]; exact ⟨ht,hs,h⟩
  let z : ↥L := ⟨t,hm⟩
  exact ⟨_,zfNat_mem_omega _,hj z,x z,hx z,(ha _).mpr (Set.mem_range_self z),hxt z⟩

/-- If a new sequence chooses from finite sections of an old relation, an old
sequence of choices agrees with it at some point of every square block. -/
public theorem exists_prediction (hVW : V ⊆ W) (h : Localizes L V W)
    (hLV : L ⊆ V) (hXL : X ∈ L) (hFs : F ⊆ ZFSet.prod ZFSet.omega X)
    (hF : F ∈ V) (hc : ∀ n, (slice F n).Finite)
    (hf : f ∈ W) (hff : ZFSet.IsFunc ZFSet.omega X f) (hsub : f ⊆ F) :
    ∃ g ∈ V, ZFSet.IsFunc ZFSet.omega X g ∧ g ⊆ F ∧
      ∀ n : ℕ, ∃ i : ℕ, n * n ≤ i ∧ i < (n + 1) * (n + 1) ∧
        apply g (zfNat i) = apply f (zfNat i) := by
  have hX := hLV hXL
  have hω : ZFSet.omega.{u} ∈ V := omega_mem
  obtain ⟨γ,hγ⟩ : ∃ γ, Width V (fun n ↦ n) γ := exists_width
    (R := fun i j ↦ j = i) (by zfdef) fun _ _ ↦ zfNat_injective.eq_iff
  obtain ⟨ζ,hζ⟩ := exists_width_succ (L := V)
  obtain ⟨δ,hδ⟩ := hγ.mul hγ
  obtain ⟨ε,hε⟩ := hζ.mul hζ
  obtain ⟨S,hS,hs⟩ := packed hVW h hδ hε hLV hXL hFs hF hc hf hff hsub
  have hT := finSubsetsIn_mem hF
  have hd := hδ.mem
  have he := hε.mem
  have hm := hS.mem
  obtain ⟨A,hA,hAf,hAt⟩ := exists_selector_of_definable
    (P := hits δ ε X S (finSubsetsIn V F)) hω hT
    (by unfold hits tuple block; zfdef) (by
      intro n hn
      obtain ⟨n,rfl⟩ := mem_omega_iff.mp hn
      exact guess hδ hε hF hS n)
  let R (i x : ZFSet.{u}) := ZFSet.pair i x ∈ F ∧
    ∀ n ∈ ZFSet.omega, block δ ε n i → ∀ y ∈ X, ZFSet.pair i y ∈ apply A n → x = y
  have hr (i) (hi : i ∈ ZFSet.omega.{u}) : ∃ x ∈ X, R i x := by
    by_cases h : ∃ n ∈ ZFSet.omega, block δ ε n i ∧ ∃ x ∈ X, ZFSet.pair i x ∈ apply A n
    · obtain ⟨n,hn,hb,x,hx,hp⟩ := h
      refine ⟨x,hx,subset_of_mem_finSubsetsIn hF (apply_mem_codomain hAf hn) hp,?_⟩
      intro m hm hc y hy hq
      obtain rfl := unique hδ hε hn hm hi hb hc
      exact (hAt n hn).1 i hi x hx y hy hp hq
    obtain ⟨x,hx,-⟩ := hff.2 _ hi
    exact ⟨x,(ZFSet.pair_mem_prod.mp (hff.1 hx)).2,hsub hx,
      fun n hn hb y hy hq ↦ (h ⟨n,hn,hb,y,hy,hq⟩).elim⟩
  obtain ⟨g,hg,hgf,hgr⟩ := exists_selector_of_definable (P := R) hω hX
    (by unfold R block; zfdef) hr
  refine ⟨g,hg,hgf,?_,fun n ↦ ?_⟩
  · intro z hz
    obtain ⟨i,hi,x,_,rfl⟩ := ZFSet.mem_prod.mp (hgf.1 hz)
    rw [← apply_eq_of_mem (isFunction_of_isFunc hgf) hz]
    exact (hgr i hi).1
  obtain ⟨t,ht,htt,htS,htf⟩ := hs _ (zfNat_mem_omega n)
  obtain ⟨i,hi,hb,x,hx,hp,hq⟩ := (hAt _ (zfNat_mem_omega n)).2 _ ht htS htt
  obtain ⟨i,rfl⟩ := mem_omega_iff.mp hi
  obtain ⟨hl,hu⟩ := (bounds hδ hε).mp hb
  exact ⟨i,hl,hu,(hgr _ hi).2 _ (zfNat_mem_omega n) hb _ hx hp |>.trans
    (apply_eq_of_mem (isFunction_of_isFunc hff) (htf hq)).symm⟩

open Forcing.BinarySequence

/-- A tree with uniformly bounded lengths of witnesses to nowhere denseness. -/
@[expose] public def ThinTree (T : ZFSet.{u}) : Prop :=
  T ⊆ rndBinSeqs ∧ ∀ m : ℕ, ∀ s ∈ rndBinSeqs, dom s = zfNat m →
    ∃ t ∈ rndBinSeqs, dom t = zfNat ((m+2)*(m+2)) ∧ s ⊆ t ∧ ∀ r ∈ T, ¬ t ⊆ r

/-- A new binary sequence belongs to the body of an old nowhere dense tree.
The widths and the ambient sets for localization may be restricted to the
original ground model of a countable support iteration. -/
public theorem tree_capture (hVW : V ⊆ W) (h : Localizes L V W) (hLV : L ⊆ V)
    (hf : f ∈ cantorRealsIn W) :
    ∃ T ∈ V, ThinTree T ∧ InTreeBody f T := by
  classical
  obtain ⟨hf,hff⟩ := mem_cantorRealsIn.mp hf
  have h₂ : zfNat.{u} 2 ∈ L := trans omega_mem (zfNat_mem_omega 2)
  have hF := prod_mem omega_mem (hLV h₂)
  have hc (n) : (slice (ZFSet.prod ZFSet.omega (zfNat.{u} 2)) n).Finite := by
    refine ((Set.finite_Iio 2).image zfNat).subset fun x hx ↦ ?_
    obtain ⟨i,hi,rfl⟩ := mem_zfNat_nat_iff.mp (ZFSet.pair_mem_prod.mp hx).2
    exact ⟨i,hi,rfl⟩
  obtain ⟨g,hg,_,_,hguess⟩ := exists_prediction hVW h hLV h₂ (fun _ hz ↦ hz)
    hF hc hf hff hff.1
  obtain ⟨γ,hγ⟩ : ∃ γ, Width V (fun n ↦ n) γ := exists_width
    (R := fun i j ↦ j = i) (by zfdef) fun _ _ ↦ zfNat_injective.eq_iff
  obtain ⟨ζ,hζ⟩ := exists_width_succ (L := V)
  obtain ⟨δ,hδ⟩ := hγ.mul hγ
  obtain ⟨ε,hε⟩ := hζ.mul hζ
  have hd := hδ.mem
  have he := hε.mem
  let R (s : ZFSet.{u}) := ∀ n ∈ ZFSet.omega, apply ε n ⊆ dom s →
    ∃ i ∈ ZFSet.omega, block δ ε n i ∧ apply s i = apply g i
  let T := ZFSet.sep R rndBinSeqs
  refine ⟨T,sep_mem_of_definable (by unfold R block; zfdef) rndBinSeqs_mem,
    ⟨ZFSet.sep_subset,?_⟩,?_⟩
  · intro m s hs hm
    let n := m + 1
    let b (i : ℕ) := if i < m then
        (if apply s (zfNat i) = zfNat 0 then 0 else 1)
      else if apply g (zfNat i) = zfNat 0 then 1 else 0
    obtain ⟨t,ht,htd,htb⟩ := exists_seq.{u} ((n + 1) * (n + 1)) b
      (by intro i; unfold b; split_ifs <;> omega)
    refine ⟨t,ht,htd,?_,?_⟩
    · intro z hz
      have hsf := seq_isFunc hs
      obtain ⟨i,hi,x,hx,rfl⟩ := ZFSet.mem_prod.mp (hsf.1 hz)
      obtain ⟨i,him,rfl⟩ := mem_zfNat_nat_iff.mp (hm ▸ hi)
      obtain ⟨x,hx,rfl⟩ := mem_zfNat_nat_iff.mp hx
      have he := apply_eq_of_mem (isFunction_of_isFunc hsf) hz
      refine (htb _).mpr ⟨i,by dsimp [n]; nlinarith,?_⟩
      interval_cases x <;> simp [b,him,he,zfNat_injective.eq_iff]
    intro r htT htr
    obtain ⟨i,hi,hb,hg'⟩ := (ZFSet.mem_sep.mp htT).2 _ (zfNat_mem_omega n)
      (by rw [hε.apply_eq,← htd]; exact finSeqs_subset_dom_of_subset htr)
    obtain ⟨i,rfl⟩ := mem_omega_iff.mp hi
    obtain ⟨hl,hu⟩ := (bounds hδ hε).mp hb
    have hmi : ¬ i < m := by dsimp [n] at hl; nlinarith
    have hh := apply_eq_of_mem (isFunction_of_isFunc (seq_isFunc (ZFSet.sep_subset htT)))
      (htr ((htb _).mpr ⟨i,hu,rfl⟩))
    rw [hg'] at hh
    by_cases he : apply g (zfNat i) = zfNat 0
    · simp [b,hmi,he,zfNat_injective.eq_iff] at hh
    simp [b,hmi,he] at hh
  intro s hs hsf
  refine ZFSet.mem_sep.mpr ⟨hs,fun n hn hd ↦ ?_⟩
  obtain ⟨n,rfl⟩ := mem_omega_iff.mp hn
  obtain ⟨i,hl,hu,hg'⟩ := hguess n
  have hb := (bounds hδ hε).mpr ⟨hl,hu⟩
  obtain ⟨x,hx⟩ := mem_dom.mp (hd hb.2)
  exact ⟨_,zfNat_mem_omega i,hb,(apply_eq_of_mem (isFunction_of_isFunc (seq_isFunc hs)) hx).trans
    (hg'.trans (apply_eq_of_mem (isFunction_of_isFunc hff) (hsf hx))).symm⟩


open Filter

private theorem finite_bound {A : Set ZFSet.{u}} (hc : A.Finite)
    (f : ZFSet.{u} → ZFSet.{u}) (h : ∀ x ∈ A, f x ∈ ZFSet.omega) :
    ∃ b ∈ ZFSet.omega.{u}, ∀ x ∈ A, f x ⊆ b := by
  induction A, hc using Set.Finite.induction_on with
  | empty => exact ⟨∅,ZFSet.omega_zero,by simp⟩
  | @insert x A _ _ ih =>
    obtain ⟨b,hb,hs⟩ := ih fun z hz ↦ h z (Set.mem_insert_of_mem _ hz)
    have hx := h x (Set.mem_insert _ _)
    obtain ⟨i,hi⟩ := mem_omega_iff.mp hx
    obtain ⟨j,rfl⟩ := mem_omega_iff.mp hb
    refine ⟨_,zfNat_mem_omega (max i j),fun z hz ↦ ?_⟩
    rcases Set.mem_insert_iff.mp hz with rfl | hz
    · rw [hi,zfNat_subset_iff]
      exact le_max_left _ _
    exact (hs z hz).trans (zfNat_subset_iff.mpr (le_max_right _ _))

/-- A real lies in the clopen lower set of a finite string. -/
@[expose] public def Fits (y t : ZFSet.{u}) : Prop :=
  ∀ i ∈ dom t, apply y i ⊆ apply t i

/-- A generic sequence of finite families of strings, as a relation on the natural
numbers. The last clause concerns choices in the one-step extension alone. -/
public structure FiniteFamilies (V W : Set ZFSet.{u}) [TransitiveModel V] [TransitiveModel W]
    (F : ZFSet.{u}) : Prop where
  /-- The generic sequence belongs to the extension. -/
  mem : F ∈ W
  /-- The members are strings. -/
  strings : F ⊆ ZFSet.prod ZFSet.omega (finSeqs ZFSet.omega)
  /-- Each family is finite. -/
  finite : ∀ i, (slice F i).Finite
  /-- Each family is inhabited. -/
  inhabited : ∀ i, (slice F i).Nonempty
  /-- There is a family bounding each prescribed coordinate. -/
  lengths : ∀ n ∈ ZFSet.omega.{u}, ∃ i, ∀ t ∈ slice F i, n ∈ dom t
  /-- Each old monotone function lies in almost all the lower sets. -/
  cover : ∀ f ∈ omegaFunsIn V, Tall f → ∀ᶠ i in atTop, ∃ t ∈ slice F i, Fits f t
  /-- An old real gives interval bounds for the choice sequence, eventually for
  each prescribed old function. -/
  predict : ∀ g ∈ W, ZFSet.IsFunc ZFSet.omega (finSeqs ZFSet.omega) g → g ⊆ F →
    ∃ a ∈ omegaFunsIn V, ∀ q ∈ omegaFunsIn V, ∀ᶠ i : ℕ in atTop,
      ∃ r ∈ ZFSet.omega, zfNat i ⊆ r ∧
        ∀ j ∈ ZFSet.omega, r ⊆ j → j ⊆ apply q r →
          j ∈ dom (apply g (zfNat i)) ∧ apply (apply g (zfNat i)) j ⊆ apply a j

private def inside (F y : ZFSet.{u}) : Prop :=
  IncreasingReal y ∧ ∀ i ∈ ZFSet.omega, ∃ t ∈ finSeqs ZFSet.omega, ZFSet.pair i t ∈ F ∧ Fits y t

variable {N : Set ZFSet.{u}} [TransitiveModel N]

private theorem inside_box (h : FiniteFamilies V W F)
    : Box N (ZFSet.sep (inside F) (omegaFunsIn N)) := by
  refine ⟨ZFSet.sep_subset,fun n hn ↦ ?_,fun y hy hcl ↦ ?_⟩
  · obtain ⟨i,hi⟩ := h.lengths n hn
    obtain ⟨b,hb,hmax⟩ := finite_bound (h.finite i) (fun t ↦ apply t n)
      fun t ht ↦ finSeqs_apply_mem_omega (ZFSet.pair_mem_prod.mp (h.strings ht)).2 (hi t ht)
    refine ⟨b,hb,fun x hx ↦ ?_⟩
    obtain ⟨t,-,ht,hxt⟩ := (ZFSet.mem_sep.mp hx).2.2 _ (zfNat_mem_omega i)
    exact (hxt n (hi t ht)).trans (hmax t ht)
  refine ZFSet.mem_sep.mpr ⟨hy,fun n hn i hi ↦ ?_,fun i hi ↦ ?_⟩
  · obtain ⟨x,hx,he⟩ := hcl _ (ZFSet.omega_succ hn)
    rw [he _ (ZFSet.mem_insert_of_mem _ hi),he _ (ZFSet.mem_insert _ _)]
    exact (ZFSet.mem_sep.mp hx).2.1 n hn i hi
  obtain ⟨i,rfl⟩ := mem_omega_iff.mp hi
  obtain ⟨b,hb,hb'⟩ := finite_bound (h.finite i) dom fun t ht ↦
    finSeqs_dom_mem_omega (ZFSet.pair_mem_prod.mp (h.strings ht)).2
  obtain ⟨x,hx,he⟩ := hcl b hb
  obtain ⟨t,ht,htF,hxt⟩ := (ZFSet.mem_sep.mp hx).2.2 _ hi
  exact ⟨t,ht,htF,fun j hj ↦ by rw [he j (hb' t htF hj)]; exact hxt j hj⟩

private theorem captured_inside (h : FiniteFamilies V W F) (hVN : V ⊆ N)
    (hf : f ∈ omegaFunsIn V) :
    Captured f (ZFSet.sep (inside F) (omegaFunsIn N)) := by
  obtain ⟨g,hg,hgm,hfg⟩ := tall_above hf
  obtain ⟨m,hm⟩ := eventually_atTop.mp (h.cover _ hg hgm)
  let E := ⋃ i ∈ Set.Iio m, slice F i
  have hE : E.Finite := (Set.finite_Iio _).biUnion fun i _ ↦ h.finite i
  obtain ⟨b,hb,hbt⟩ := finite_bound hE dom fun t ht ↦ by
    obtain ⟨i,-,hi⟩ := Set.mem_iUnion₂.mp ht
    exact finSeqs_dom_mem_omega (ZFSet.pair_mem_prod.mp (h.strings hi)).2
  have hbN := trans (omega_mem (M := N)) hb
  have hgN := hVN (mem_omegaFunsIn.mp hg).1
  have hgf := (mem_omegaFunsIn.mp hg).2
  let R (i y : ZFSet.{u}) := (i ∈ b → y = ∅) ∧ (i ∉ b → y = apply g i)
  have hR : Definable2 N R := by unfold R; zfdef
  obtain ⟨y,hy,hyf,hy'⟩ := exists_selector_of_definable omega_mem omega_mem hR fun i hi ↦ by
    by_cases h : i ∈ b
    · exact ⟨_,ZFSet.omega_zero,fun _ ↦ rfl,fun hn ↦ (hn h).elim⟩
    exact ⟨_,apply_mem_codomain hgf hi,fun hn ↦ (h hn).elim,fun _ ↦ rfl⟩
  refine ⟨y,ZFSet.mem_sep.mpr ⟨mem_omegaFunsIn.mpr ⟨hy,hyf⟩,fun n hn j hj ↦ ?_,
    fun i hi ↦ ?_⟩,b,hb,fun n hn hbn ↦ ?_⟩
  · have hjω := isOrdinal_omega.isTransitive _ hn hj
    by_cases hjb : j ∈ b
    · rw [(hy' j hjω).1 hjb]
      exact ZFSet.empty_subset _
    have hnb : n ∉ b := fun hnb ↦ hjb ((isOrdinal_omega.mem hb).isTransitive _ hnb hj)
    rw [(hy' n hn).2 hnb,(hy' j hjω).2 hjb]
    exact (hgm n hn).2 j hj
  · obtain ⟨i,rfl⟩ := mem_omega_iff.mp hi
    rcases lt_or_ge i m with hi | hi
    · obtain ⟨t,ht⟩ := h.inhabited i
      have htE : t ∈ E := Set.mem_iUnion₂.mpr ⟨i,hi,ht⟩
      refine ⟨t,(ZFSet.pair_mem_prod.mp (h.strings ht)).2,ht,fun j hj ↦ ?_⟩
      have hjb := hbt t htE hj
      rw [(hy' j (isOrdinal_omega.isTransitive _ hb hjb)).1 hjb]
      exact ZFSet.empty_subset _
    obtain ⟨t,ht,hgt⟩ := hm i hi
    have hts := (ZFSet.pair_mem_prod.mp (h.strings ht)).2
    refine ⟨t,hts,ht,fun j hj ↦ ?_⟩
    have hjω := isOrdinal_omega.isTransitive _ (finSeqs_dom_mem_omega hts) hj
    by_cases hjb : j ∈ b
    · rw [(hy' j hjω).1 hjb]
      exact ZFSet.empty_subset _
    rw [(hy' j hjω).2 hjb]
    exact hgt j hj
  rw [(hy' n hn).2 (fun hnb ↦ ZFSet.mem_irrefl _ (hbn hnb))]
  exact (isOrdinal_omega.mem (apply_mem_codomain hgf hn)).isTransitive _ (hfg n hn)

/-- Form the compact intersection of the lower sets of the finite families, and
transfer the interval estimates from the one-step extension through the tail. -/
public theorem FiniteFamilies.second (h : FiniteFamilies V W F)
    (hLV : L ⊆ V) (hVW : V ⊆ W) (hWN : W ⊆ N) (hl : Localizes L W N) :
    Second V N := by
  have hFN := hWN h.mem
  have hs := finSeqs_mem_of_mem (omega_mem (M := N))
  have hd : Definable1 N (inside F) := by unfold inside IncreasingReal Fits; zfdef
  refine ⟨_,sep_mem_of_definable hd omegaFunsIn_mem,inside_box h,
    fun _ hf ↦ captured_inside h (hVW.trans hWN) hf,fun y hy ↦ ?_⟩
  obtain ⟨hy,hym,hf⟩ := ZFSet.mem_sep.mp hy
  have hyN := (mem_omegaFunsIn.mp hy).1
  let R (i t : ZFSet.{u}) := ZFSet.pair i t ∈ F ∧ Fits y t
  have hr : Definable2 N R := by unfold R Fits; zfdef
  obtain ⟨f,hf,hff,hfit⟩ := exists_selector_of_definable omega_mem hs hr hf
  have hsub : f ⊆ F := by
    intro z hz
    obtain ⟨i,hi,t,-,rfl⟩ := ZFSet.mem_prod.mp (hff.1 hz)
    rw [(pair_mem_iff_eq_apply hff hi).mp hz]
    exact (hfit i hi).1
  obtain ⟨g,hg,hgf,hgs,hp⟩ := exists_prediction hWN hl (hLV.trans hVW)
    (finSeqs_mem_of_mem omega_mem) h.strings h.mem h.finite hf hff hsub
  obtain ⟨a,ha,hq⟩ := h.predict g hg hgf hgs
  refine ⟨hym,a,ha,fun q hq' k hk ↦ ?_⟩
  obtain ⟨k,rfl⟩ := mem_omega_iff.mp hk
  obtain ⟨m,hm⟩ := eventually_atTop.mp (hq q hq')
  obtain ⟨i,hi,-,he⟩ := hp (max k m)
  have hi' := (Nat.le_mul_self (max k m)).trans hi
  obtain ⟨r,hr,hir,hr'⟩ := hm i ((le_max_right _ _).trans hi')
  rw [he] at hr'
  refine ⟨r,hr,(zfNat_subset_iff.mpr ((le_max_left _ _).trans hi')).trans hir,
    fun j hj hrj hjq ↦ ?_⟩
  obtain ⟨hjs,hja⟩ := hr' j hj hrj hjq
  exact ((hfit _ (zfNat_mem_omega i)).2 j hjs).trans hja

/-- The image of a branch under the map that reads a value from each nonempty prefix. -/
@[expose] public def Reads (P u y : ZFSet.{u}) : Prop :=
  ∀ n ∈ ZFSet.omega, apply y n = apply P (restrict u (insert n n))

/-- A code for the continuous map added at stages of the first kind.
The sequence in the last clause is taken from the ground model. -/
public structure BinaryMap (V W : Set ZFSet.{u}) [TransitiveModel V] [TransitiveModel W]
    (a P : ZFSet.{u}) : Prop where
  /-- The code is in the one-step extension. -/
  mem : P ∈ W
  /-- The map takes natural number values. -/
  isFunc : ZFSet.IsFunc rndBinSeqs ZFSet.omega P
  /-- On every old nowhere dense tree the values have an old bound. -/
  bounds : ∀ T ∈ V, ThinTree T → ∃ g ∈ omegaFunsIn V,
    ∀ n ∈ ZFSet.omega, ∀ s ∈ T, dom s = insert n n → apply P s ⊆ apply g n
  /-- For sequences whose tails meet every indicated interval test, the image
  captures terms arbitrarily far along the sequence. -/
  cofinal : ∀ δ ∈ V, δ.IsOrdinal → ∀ F ∈ V,
    (∀ i ∈ δ, apply F i ∈ omegaFunsIn V ∧ IncreasingReal (apply F i)) →
    (∀ j ∈ δ, ∀ q ∈ omegaFunsIn V, ∃ i ∈ δ, j ⊆ i ∧ Intervals (apply F i) a q) →
    ∀ j ∈ δ, ∃ i ∈ δ, j ⊆ i ∧ ∃ u ∈ cantorRealsIn W,
      ∃ y ∈ omegaFunsIn W, Reads P u y ∧ EventuallyLe (apply F i) y

private def rangeTest (N : Set ZFSet.{u}) [TransitiveModel N] (P y : ZFSet.{u}) : Prop :=
  ∃ u ∈ cantorRealsIn N, Reads P u y

private theorem restrict_len {u : ZFSet.{u}} (hu : ZFSet.IsFunc ZFSet.omega (zfNat 2) u)
    (m : ℕ) : dom (restrict u (zfNat m)) = zfNat m :=
  dom_eq_of_isFunc (isFunc_restrict_of_subset hu
    (isOrdinal_omega.isTransitive _ (zfNat_mem_omega m)))

private theorem binary_compact {A : ZFSet.{u} → ZFSet.{u} → Prop} (hA : Definable2 N A)
    (hcl : ∀ m ∈ ZFSet.omega, ∃ u ∈ cantorRealsIn N,
      ∀ i ∈ m, A i (restrict u (insert i i))) :
    ∃ u ∈ cantorRealsIn N, ∀ i ∈ ZFSet.omega, A i (restrict u (insert i i)) := by
  let R (s m : ZFSet.{u}) := ∃ u ∈ cantorRealsIn N, s ⊆ u ∧
    ∀ i ∈ m, A i (restrict u (insert i i))
  let T := ZFSet.sep (fun s ↦ ∀ m ∈ ZFSet.omega, R s m) rndBinSeqs
  have hC := cantorRealsIn_mem (M := N)
  have hT : T ∈ N := sep_mem_of_definable (by unfold R; zfdef [hA]) rndBinSeqs_mem
  have hp : rndIsPrunedTree T := by
    refine ⟨⟨ZFSet.sep_subset,fun s hs m hm hms ↦ ?_⟩,?_,fun s hs ↦ ?_⟩
    · obtain ⟨hs,hs'⟩ := ZFSet.mem_sep.mp hs
      refine ZFSet.mem_sep.mpr ⟨mem_finSeqs.mpr
        ⟨m,hm,isFunc_restrict_of_subset (seq_isFunc hs) hms⟩,fun k hk ↦ ?_⟩
      obtain ⟨u,hu,hsu,hr⟩ := hs' k hk
      exact ⟨u,hu,fun _ h ↦ hsu (mem_restrict.mp h).1,hr⟩
    · refine ZFSet.mem_sep.mpr ⟨empty_mem_rndBinSeqs,fun m hm ↦ ?_⟩
      obtain ⟨u,hu,hr⟩ := hcl m hm
      exact ⟨u,hu,ZFSet.empty_subset _,hr⟩
    obtain ⟨hs,hs'⟩ := ZFSet.mem_sep.mp hs
    let t (b : ZFSet.{u}) := insert (ZFSet.pair (dom s) b) s
    by_cases h : ∀ m ∈ ZFSet.omega, R (t ∅) m
    · exact ⟨_,zero_mem_two,ZFSet.mem_sep.mpr ⟨snoc_mem_rndBinSeqs hs zero_mem_two,h⟩⟩
    obtain ⟨m,hm⟩ := not_forall.mp h
    obtain ⟨hm,h⟩ := Classical.not_imp.mp hm
    have h1 := (zfNat_mem_iff (m := 1) (n := 2)).mpr (by decide)
    refine ⟨_,h1,ZFSet.mem_sep.mpr ⟨snoc_mem_rndBinSeqs hs h1,fun k hk ↦ ?_⟩⟩
    obtain ⟨u,hu,hsu,hr⟩ := hs' _ (union_mem_of_isOrdinal isOrdinal_omega hm hk)
    have huf := (mem_cantorRealsIn.mp hu).2
    obtain ⟨b,hb,-⟩ := huf.2 _ (mem_omega_iff.mpr (seq_dom hs))
    have ht : t b ⊆ u := fun _ hz ↦ (ZFSet.mem_insert_iff.mp hz).elim
      (fun he ↦ he.symm ▸ hb) (fun hz ↦ hsu hz)
    rcases eq_zero_or_one_of_mem_two (ZFSet.pair_mem_prod.mp (huf.1 hb)).2 with rfl | rfl
    · exact (h ⟨u,hu,ht,fun i hi ↦ hr i (ZFSet.mem_union.mpr (Or.inl hi))⟩).elim
    exact ⟨u,hu,ht,fun i hi ↦ hr i (ZFSet.mem_union.mpr (Or.inr hi))⟩
  obtain ⟨u,hu,ht⟩ := exists_branch_of_rndIsPrunedTree hT hp
  have huf := (mem_cantorRealsIn.mp hu).2
  refine ⟨u,hu,fun n hn ↦ ?_⟩
  obtain ⟨n,rfl⟩ := mem_omega_iff.mp hn
  obtain ⟨hs,hr⟩ := ZFSet.mem_sep.mp ((inTreeBody_iff_restrict huf).mp ht (n+1))
  obtain ⟨v,hv,hsv,hv'⟩ := hr _ (zfNat_mem_omega (n+1))
  have he := eq_restrict_of_subset_cantor (mem_cantorRealsIn.mp hv).2 hs hsv
  rw [restrict_len huf] at he
  change A (zfNat n) (restrict u (zfNat (n+1)))
  rw [he]
  exact hv' _ (zfNat_mem_iff.mpr (Nat.lt_succ_self n))

private theorem image_box {P : ZFSet.{u}} (hP : P ∈ N)
    (hPf : ZFSet.IsFunc rndBinSeqs ZFSet.omega P) :
    Box N (ZFSet.sep (rangeTest N P) (omegaFunsIn N)) := by
  refine ⟨ZFSet.sep_subset,fun n hn ↦ ?_,fun y hy hcl ↦ ZFSet.mem_sep.mpr ⟨hy,?_⟩⟩
  · obtain ⟨n,rfl⟩ := mem_omega_iff.mp hn
    obtain ⟨b,hb,hb'⟩ := finite_bound (finite_level (n+1)) (apply P)
      fun _ hs ↦ apply_mem_codomain hPf hs.1
    refine ⟨b,hb,fun y hy ↦ ?_⟩
    obtain ⟨_,u,hu,hr⟩ := ZFSet.mem_sep.mp hy
    have huf := (mem_cantorRealsIn.mp hu).2
    rw [hr _ (zfNat_mem_omega n)]
    exact hb' _ ⟨restrict_mem_rndBinSeqs_of_cantor huf (n+1),
      (restrict_len huf (n+1)).subset⟩
  have hyN := (mem_omegaFunsIn.mp hy).1
  refine binary_compact (A := fun i s ↦ apply y i = apply P s) (by zfdef) fun m hm ↦ ?_
  obtain ⟨x,hx,he⟩ := hcl m hm
  obtain ⟨_,u,hu,hr⟩ := ZFSet.mem_sep.mp hx
  exact ⟨u,hu,fun i hi ↦ (he i hi).trans (hr i (isOrdinal_omega.isTransitive _ hm hi))⟩

/-- No extra preservation requirement is needed on the codes in the first
one-step construction. Localization for the complete tail at that stage suffices. -/
public theorem first_of_binary (h : ∀ a ∈ omegaFunsIn V, Tall a → ∃ P, BinaryMap V W a P)
    (hLV : L ⊆ V) (hVW : V ⊆ W) (hWN : W ⊆ N) (hl : Localizes L V N) :
    First V N := by
  intro a ha hat δ hδ hδo F hF hf ht
  obtain ⟨P,hP⟩ := h a ha hat
  have hpN := hWN hP.mem
  have hc := cantorRealsIn_mem (M := N)
  have hd : Definable1 N (rangeTest N P) := by unfold rangeTest Reads; zfdef
  refine ⟨_,sep_mem_of_definable hd omegaFunsIn_mem,image_box hpN hP.isFunc,
    fun y hy ↦ ?_,fun j hj ↦ ?_⟩
  · obtain ⟨-,u,hu,hr⟩ := ZFSet.mem_sep.mp hy
    have huf := (mem_cantorRealsIn.mp hu).2
    obtain ⟨T,hT,hTd,hTu⟩ := tree_capture (hVW.trans hWN) hl hLV hu
    obtain ⟨g,hg,hb⟩ := hP.bounds T hT hTd
    refine ⟨g,hg,_,ZFSet.omega_zero,fun n hn _ ↦ ?_⟩
    rw [hr _ hn]
    obtain ⟨n,rfl⟩ := mem_omega_iff.mp hn
    exact hb _ (zfNat_mem_omega n) _ ((inTreeBody_iff_restrict huf).mp hTu (n+1))
      (restrict_len huf (n+1))
  obtain ⟨i,hi,hij,u,hu,y,hy,hr,hiy⟩ := hP.cofinal δ hδ hδo F hF hf ht j hj
  obtain ⟨hu,huf⟩ := mem_cantorRealsIn.mp hu
  obtain ⟨hy,hyf⟩ := mem_omegaFunsIn.mp hy
  exact ⟨i,hi,hij,y,ZFSet.mem_sep.mpr ⟨mem_omegaFunsIn.mpr ⟨hWN hy,hyf⟩,u,
    mem_cantorRealsIn.mpr ⟨hWN hu,huf⟩,hr⟩,hiy⟩

open Forcing.ProperIteration

/-- One-step requirements for a proper iteration. -/
@[expose] public def SuppliesObject (M : CTM.{u})
    (R : ∀ (V W : Set ZFSet.{u}) [TransitiveModel V] [TransitiveModel W], Prop) : Prop :=
  ∃ A : CSIterSpec M (aleph2In M.carrier), (Supplies A fun V Q ↦ IsPicIn V.carrier Q) ∧
    (Supplies A fun _ Q ↦ HasLaverProperty Q) ∧
    Supplies A fun V Q ↦ ∀ H (hH : IsGeneric Q H), R V.carrier (V.extend Q hH).carrier

/-- It suffices to supply two iterands whose generic objects satisfy their
respective estimates in the immediate extensions. -/
public theorem consistent_of_objects
    (ha : ∀ M : CTM.{0}, SuppliesObject M fun V W ↦
      ∀ a ∈ omegaFunsIn V, Tall a → ∃ P, BinaryMap V W a P)
    (hb : ∀ M : CTM.{0}, SuppliesObject M fun V W ↦ ∃ F, FiniteFamilies V W F) :
    Nonempty (ConsistentWithZFC (AlternativesIn (Set.univ : Set ZFSet.{0}))) := by
  apply consistent_of_available
  · intro M
    obtain ⟨A,hp,hl,h⟩ := ha M
    refine ⟨A,hp,hl,h.mono ?_⟩
    intro V Q h H hH L N hLV hWN hl₀ _
    exact first_of_binary (h H hH) hLV (subset_genericExtension Q hH.one_mem) hWN hl₀
  intro M
  obtain ⟨A,hp,hl,h⟩ := hb M
  refine ⟨A,hp,hl,h.mono ?_⟩
  intro V Q h H hH L N hLV hWN _ hl₁
  obtain ⟨F,hF⟩ := h H hH
  exact hF.second hLV (subset_genericExtension Q hH.one_mem) hWN hl₁

/-- Ground model requirements for a first-kind iterand. At a condition `p`,
`apply B p` is the nonempty set of possible binary maps, including the
post-composition by `a`. The last two fields are density estimates. -/
public structure MapConditions {V : Set ZFSet.{u}} [TransitiveModel V]
    (Q : ForcingPoset V) (a B : ZFSet.{u}) : Prop where
  /-- The assignment belongs to the ground model. -/
  mem : B ∈ V
  /-- Each condition admits a possible map. -/
  possible : ∀ p ∈ Q.P, (apply B p).Nonempty
  /-- Each possible map is defined on all finite binary strings. -/
  map : ∀ p ∈ Q.P, ∀ b ∈ apply B p, ZFSet.IsFunc rndBinSeqs ZFSet.omega b
  /-- Strengthening only removes possibilities. -/
  mono : ∀ p q, Q.Le q p → apply B q ⊆ apply B p
  /-- Any finite number of levels can be decided. -/
  decide : ∀ p ∈ Q.P, ∀ n ∈ ZFSet.omega, ∃ q ∈ Q.P, Q.Le q p ∧
    ∀ b ∈ apply B q, ∀ c ∈ apply B q, ∀ s ∈ rndBinSeqs, dom s ⊆ n → apply b s = apply c s
  /-- A bound can be placed on a nowhere dense tree. -/
  bound : ∀ p ∈ Q.P, ∀ T ∈ V, ThinTree T → ∃ q ∈ Q.P, Q.Le q p ∧
    ∃ g ∈ omegaFunsIn V, ∀ b ∈ apply B q, ∀ n ∈ ZFSet.omega, ∀ s ∈ T,
      dom s = insert n n → apply b s ⊆ apply g n
  /-- Each increasing real passing a single interval test can be captured on
  some stronger condition, uniformly in the possible maps there. -/
  capture : ∀ p ∈ Q.P, ∃ q ∈ omegaFunsIn V, ∀ z ∈ omegaFunsIn V, IncreasingReal z →
    Intervals z a q → ∃ r ∈ Q.P, Q.Le r p ∧ ∃ m ∈ ZFSet.omega,
      ∀ b ∈ apply B r, ∃ u ∈ cantorRealsIn V, ∀ i ∈ ZFSet.omega, m ⊆ i →
        apply z i ⊆ apply b (restrict u (insert i i))

variable {Q : ForcingPoset V} {B a : ZFSet.{u}} {G : Set ZFSet.{u}}

private theorem MapConditions.generic_map (h : MapConditions Q a B)
    (hG : IsGeneric Q G) (hVW : V ⊆ W) (hGW : genericSet Q G ∈ W) :
    ∃ P ∈ W, ZFSet.IsFunc rndBinSeqs ZFSet.omega P ∧
      ∀ p ∈ G, ∀ n ∈ ZFSet.omega, ∃ b ∈ apply B p,
        ∀ s ∈ rndBinSeqs, dom s ⊆ n → apply P s = apply b s := by
  have hB := h.mem
  have hBW := hVW hB
  have hd (n) (hn : n ∈ ZFSet.omega.{u}) :
      ∃ p ∈ G, ∀ b ∈ apply B p, ∀ c ∈ apply B p, ∀ s ∈ rndBinSeqs,
        dom s ⊆ n → apply b s = apply c s := by
    have hnV := trans (omega_mem (M := V)) hn
    have hR := rndBinSeqs_mem (M := V)
    obtain ⟨p,hp,hd,-⟩ := hG.meets_definable_denseBelow hG.one_mem
      (Q := fun p ↦ ∀ b ∈ apply B p, ∀ c ∈ apply B p, ∀ s ∈ rndBinSeqs,
        dom s ⊆ n → apply b s = apply c s) (by zfdef) fun p hp _ ↦ h.decide p hp n hn
    exact ⟨p,hp,hd⟩
  let R (s y : ZFSet.{u}) := ∃ p ∈ genericSet Q G, ∀ b ∈ apply B p, y = apply b s
  have hR : Definable2 W R := by unfold R; zfdef
  obtain ⟨P,hP,hPf,hP'⟩ := exists_selector_of_definable rndBinSeqs_mem omega_mem hR
    fun s hs ↦ by
      obtain ⟨p,hp,hdec⟩ := hd _ (mem_omega_iff.mpr (seq_dom hs))
      obtain ⟨b,hb⟩ := h.possible _ (hG.subset hp)
      exact ⟨_,apply_mem_codomain (h.map _ (hG.subset hp) b hb) hs,p,
        (mem_genericSet hG.subset).mpr hp,fun c hc ↦ hdec b hb c hc s hs subset_rfl⟩
  refine ⟨P,hP,hPf,fun p hp n hn ↦ ?_⟩
  obtain ⟨q,hq,hdec⟩ := hd n hn
  obtain ⟨r,hr,hrp,hrq⟩ := hG.directed hp hq
  obtain ⟨b,hb⟩ := h.possible _ (hG.subset hr)
  refine ⟨b,h.mono _ _ hrp hb,fun s hs hsn ↦ ?_⟩
  obtain ⟨t,ht,ht'⟩ := hP' s hs
  obtain ⟨w,hw,hwt,hwq⟩ := hG.directed ((mem_genericSet hG.subset).mp ht) hq
  obtain ⟨c,hc⟩ := h.possible _ (hG.subset hw)
  exact (ht' c (h.mono _ _ hwt hc)).trans
    (hdec c (h.mono _ _ hwq hc) b (h.mono _ _ hrq hb) s hs hsn)

/-- A generic filter supplies the binary map, with capture in the extension
obtained by internal compactness of the binary tree. The witnessing branch may
depend on the generic filter. -/
public theorem MapConditions.binary (h : MapConditions Q a B)
    (hG : IsGeneric Q G) (hVW : V ⊆ W) (hGW : genericSet Q G ∈ W) :
    ∃ P, BinaryMap V W a P := by
  obtain ⟨P,hP,hPf,hP'⟩ := h.generic_map hG hVW hGW
  have hB := h.mem
  refine ⟨P,hP,hPf,fun T hT hTd ↦ ?_,fun δ hδ _ F hF hf ht j hj ↦ ?_⟩
  · have hΩ := omegaFunsIn_mem (M := V)
    let R (p : ZFSet.{u}) := ∃ g ∈ omegaFunsIn V, ∀ b ∈ apply B p,
      ∀ n ∈ ZFSet.omega, ∀ s ∈ T, dom s = insert n n → apply b s ⊆ apply g n
    have hR : Definable1 V R := by unfold R; zfdef
    obtain ⟨p,hp,⟨g,hg,hg'⟩,-⟩ := hG.meets_definable_denseBelow hG.one_mem hR
      fun p hp _ ↦ h.bound p hp T hT hTd
    refine ⟨g,hg,fun n hn s hs he ↦ ?_⟩
    obtain ⟨b,hb,hb'⟩ := hP' p hp (dom s) (mem_omega_iff.mpr (seq_dom (hTd.1 hs)))
    rw [hb' s (hTd.1 hs) subset_rfl]
    exact hg' b hb n hn s hs he
  have hjV := trans hδ hj
  have hC := cantorRealsIn_mem (M := V)
  let R (p : ZFSet.{u}) := ∃ i ∈ δ, j ⊆ i ∧ ∃ m ∈ ZFSet.omega,
    ∀ b ∈ apply B p, ∃ u ∈ cantorRealsIn V, ∀ k ∈ ZFSet.omega, m ⊆ k →
      apply (apply F i) k ⊆ apply b (restrict u (insert k k))
  have hR : Definable1 V R := by unfold R; zfdef
  obtain ⟨p,hp,⟨i,hi,hji,m,hm,hb⟩,-⟩ := hG.meets_definable_denseBelow hG.one_mem hR
    fun p hp _ ↦ by
      obtain ⟨q,hq,hcap⟩ := h.capture p hp
      obtain ⟨i,hi,hji,hg⟩ := ht j hj q hq
      obtain ⟨r,hr,hrp,hm⟩ := hcap _ (hf i hi).1 (hf i hi).2 hg
      exact ⟨r,hr,hrp,i,hi,hji,hm⟩
  have hmW := trans (omega_mem (M := W)) hm
  have hfiW := hVW (mem_omegaFunsIn.mp (hf i hi).1).1
  let A (k s : ZFSet.{u}) := m ⊆ k → apply (apply F i) k ⊆ apply P s
  have hA : Definable2 W A := by unfold A; zfdef
  obtain ⟨u,hu,hg⟩ := binary_compact hA fun n hn ↦ by
    obtain ⟨b,hbp,hb'⟩ := hP' p hp n hn
    obtain ⟨u,hu,hu'⟩ := hb b hbp
    obtain ⟨hu,huf⟩ := mem_cantorRealsIn.mp hu
    refine ⟨u,mem_cantorRealsIn.mpr ⟨hVW hu,huf⟩,fun k hk hmk ↦ ?_⟩
    have hkω := isOrdinal_omega.isTransitive _ hn hk
    obtain ⟨k,rfl⟩ := mem_omega_iff.mp hkω
    have hsub : dom (restrict u (zfNat (k+1))) ⊆ n := by
      rw [restrict_len huf]
      obtain ⟨n,rfl⟩ := mem_omega_iff.mp hn
      exact zfNat_subset_iff.mpr (zfNat_mem_iff.mp hk)
    change apply (apply F i) (zfNat k) ⊆ apply P (restrict u (zfNat (k+1)))
    rw [hb' _ (restrict_mem_rndBinSeqs_of_cantor huf (k+1)) hsub]
    exact hu' _ (zfNat_mem_omega k) hmk
  obtain ⟨huW,huf⟩ := mem_cantorRealsIn.mp hu
  let S (k v : ZFSet.{u}) := v = apply P (restrict u (insert k k))
  have hS : Definable2 W S := by unfold S; zfdef
  obtain ⟨y,hy,hyf,hyr⟩ := exists_selector_of_definable omega_mem omega_mem hS
    fun k hk ↦ by
      obtain ⟨k,rfl⟩ := mem_omega_iff.mp hk
      exact ⟨_,apply_mem_codomain hPf (restrict_mem_rndBinSeqs_of_cantor huf (k+1)),rfl⟩
  refine ⟨i,hi,hji,u,hu,y,mem_omegaFunsIn.mpr ⟨hy,hyf⟩,hyr,m,hm,fun k hk hmk ↦ ?_⟩
  have he : apply y k = apply P (restrict u (insert k k)) := hyr k hk
  rw [he]
  exact hg k hk hmk

namespace MichaelIdeal

/-- Finite nondecreasing strings, representing elements that go to infinity after
a finite prefix in the compactification. -/
@[expose] public noncomputable def strings : ZFSet.{u} :=
  ZFSet.sep (fun t ↦ ∀ n ∈ dom t, ∀ i ∈ n, apply t i ⊆ apply t n) (finSeqs ZFSet.omega)

/-- The nondecreasing functions of the model. -/
@[expose] public noncomputable def reals (V : Set ZFSet.{u}) [TransitiveModel V] :=
  ZFSet.sep IncreasingReal (omegaFunsIn V)

/-- Possible successors in the second forcing, before coding by natural numbers. -/
@[expose] public noncomputable def letters (V : Set ZFSet.{u}) [TransitiveModel V] :=
  ZFSet.sep (fun e ↦ e ≠ ∅) (finSubsetsIn V strings)

/-- A lower set of strings codes an open lower set of the compactification.
Shorter strings use the value infinity sooner. -/
@[expose] public def Lower (U : ZFSet.{u}) : Prop :=
  ∀ s ∈ U, ∀ t ∈ strings, dom s ⊆ dom t → Fits t s → t ∈ U

/-- Every real in the family lies in one of the indicated cylinders. -/
@[expose] public def Covers (U X : ZFSet.{u}) : Prop :=
  ∀ x ∈ X, ∃ s ∈ U, Fits x s

/-- A countable witness to positivity. -/
@[expose] public def Witness (V : Set ZFSet.{u}) [TransitiveModel V] (A F : ZFSet.{u}) : Prop :=
  ∀ X ∈ finSubsetsIn V (reals V), X ≠ ∅ → ∀ U ∈ powersetIn V strings, Lower U →
    Covers U F → Covers U X → ∃ e ∈ A, Covers e X ∧ e ⊆ U

/-- Positivity of a set of possible successors, using only quantifiers bounded
by sets in the ground model. -/
@[expose] public def Positive (V : Set ZFSet.{u}) [TransitiveModel V] (A : ZFSet.{u}) : Prop :=
  ∃ F ∈ powersetIn V (reals V), IsCountableIn V F ∧ Witness V A F

variable {A X Y U T : ZFSet.{u}}

public theorem strings_mem : strings ∈ V :=
  sep_mem_of_definable (by zfdef) (finSeqs_mem_of_mem omega_mem)

public theorem reals_mem : reals V ∈ V :=
  sep_mem_of_definable (by unfold IncreasingReal; zfdef) omegaFunsIn_mem

public theorem letters_mem : letters V ∈ V :=
  sep_mem_of_definable (by zfdef) (finSubsetsIn_mem strings_mem)

public theorem letters_countable : IsCountableIn V (letters V) :=
  isCountableIn_of_subset letters_mem (finSubsetsIn_mem strings_mem) ZFSet.sep_subset
    (isCountableIn_finSubsetsIn strings_mem (isCountableIn_of_subset strings_mem
      (finSeqs_mem_of_mem omega_mem) ZFSet.sep_subset isCountableIn_finSeqs_omega))

public theorem positive_def : Definable1 V (Positive V) := by
  have hF := powersetIn_mem (reals_mem (V := V))
  have hX := finSubsetsIn_mem (reals_mem (V := V))
  have hU := powersetIn_mem (strings_mem (V := V))
  have hS := strings_mem (V := V)
  unfold Positive Witness Lower Covers Fits
  zfdef [definable1_isCountableIn (M := V)]

private theorem subletter (hX : X ∈ finSubsetsIn V (reals V)) (hne : X ≠ ∅)
    (hU : U ⊆ strings) (h : Covers U X) :
    ∃ e ∈ letters V, Covers e X ∧ e ⊆ U := by
  classical
  choose! f hf hf' using h
  have hfin := (finite_of_mem_finSubsetsIn reals_mem hX).image f
  obtain ⟨e,he,he'⟩ := exists_mem_finSubsetsIn (strings_mem (V := V)) hfin fun t ht ↦ by
    obtain ⟨x,hx,rfl⟩ := ht
    exact hU (hf x hx)
  have hc : Covers e X := fun x hx ↦
    ⟨_,(he' _).mpr ⟨x,hx,rfl⟩,hf' x hx⟩
  refine ⟨_,ZFSet.mem_sep.mpr ⟨he,fun he0 ↦ hne ((ZFSet.eq_empty _).mpr fun x hx ↦ ?_)⟩,
    hc,fun t ht ↦ ?_⟩
  · obtain ⟨t,ht,-⟩ := hc x hx
    exact ZFSet.notMem_empty _ (he0 ▸ ht)
  obtain ⟨x,hx,rfl⟩ := (he' _).mp ht
  exact hf x hx

public theorem positive_top : Positive V (letters V) :=
  ⟨_,(mem_powersetIn reals_mem).mpr ⟨empty_mem V,ZFSet.empty_subset _⟩,isCountableIn_empty,
    fun _ hX hne _ hU _ _ h ↦ subletter hX hne ((mem_powersetIn strings_mem).mp hU).2 h⟩

private theorem inter_covers (hF : F ⊆ reals V) (hU : U ⊆ strings) (hT : T ⊆ strings)
    (hu : Lower U) (ht : Lower T) (hUF : Covers U F) (hTF : Covers T F) :
    Covers (U ∩ T) F := by
  intro x hx
  obtain ⟨hx',hm⟩ := ZFSet.mem_sep.mp (hF hx)
  have hxf := (mem_omegaFunsIn.mp hx').2
  have hxd := dom_eq_of_isFunc hxf
  obtain ⟨s,hs,hxs⟩ := hUF x hx
  obtain ⟨t,ht',hxt⟩ := hTF x hx
  let n := dom s ∪ dom t
  have hn : n ∈ ZFSet.omega := union_mem_of_isOrdinal isOrdinal_omega
    (finSeqs_dom_mem_omega (ZFSet.sep_subset (hU hs)))
    (finSeqs_dom_mem_omega (ZFSet.sep_subset (hT ht')))
  have hnf := isFunc_restrict_of_subset hxf (isOrdinal_omega.isTransitive _ hn)
  have hnd := dom_eq_of_isFunc hnf
  have he (i) (hi : i ∈ n) : apply (restrict x n) i = apply x i :=
    apply_restrict (isFunction_of_isFunc hxf)
      (hxd.symm ▸ isOrdinal_omega.isTransitive _ hn hi) hi
  have hz : restrict x n ∈ strings := by
    refine ZFSet.mem_sep.mpr ⟨mem_finSeqs.mpr ⟨n,hn,hnf⟩,?_⟩
    rw [hnd]
    intro j hj i hi
    rw [he j hj,he i ((isOrdinal_omega.mem hn).isTransitive _ hj hi)]
    exact hm j (isOrdinal_omega.isTransitive _ hn hj) i hi
  have hsn : dom s ⊆ n := fun _ h ↦ ZFSet.mem_union.mpr (.inl h)
  have htn : dom t ⊆ n := fun _ h ↦ ZFSet.mem_union.mpr (.inr h)
  refine ⟨restrict x n,ZFSet.mem_inter.mpr ⟨hu s hs _ hz (hnd.symm ▸ hsn) ?_,
    ht t ht' _ hz (hnd.symm ▸ htn) ?_⟩,?_⟩
  · intro i hi
    rw [he i (hsn hi)]
    exact hxs i hi
  · intro i hi
    rw [he i (htn hi)]
    exact hxt i hi
  intro i hi
  rw [he i (hnd ▸ hi)]

private theorem Covers.mono {A B : ZFSet.{u}} (h : Covers U A) (hs : B ⊆ A) :
    Covers U B := fun _ hx ↦ h _ (hs hx)

private theorem Covers.extend {T : ZFSet.{u}} (h : Covers U X) (hs : U ⊆ T) :
    Covers T X := by
  intro x hx
  obtain ⟨t,ht,he⟩ := h x hx
  exact ⟨t,hs ht,he⟩

private theorem Covers.union (hx : Covers U X) (hy : Covers U Y) :
    Covers U (X ∪ Y) := fun x h ↦ (ZFSet.mem_union.mp h).elim (hx x) (hy x)

/-- The union of two sets which fail positivity still fails positivity. A
countable family of bad tests suffices. Index it by finite sets of strings,
using that each finite test of reals is covered by one such finite set. -/
public theorem positive_union (h : Positive V (A ∪ B)) (hA : A ∈ V) :
    Positive V A ∨ Positive V B := by
  by_cases ha : Positive V A
  · exact .inl ha
  right
  obtain ⟨F,hF,hFc,h⟩ := h
  obtain ⟨hFV,hFs⟩ := (mem_powersetIn reals_mem).mp hF
  let R (e X : ZFSet.{u}) := X ≠ ∅ ∧ ∃ U ∈ powersetIn V strings, Lower U ∧
    Covers U F ∧ Covers U X ∧ (¬ ∃ b ∈ A, Covers b X ∧ b ⊆ U) ∧ e ⊆ U
  have hU := powersetIn_mem (strings_mem (V := V))
  have hS := strings_mem (V := V)
  have hX := finSubsetsIn_mem (reals_mem (V := V))
  have hR : Definable2 V R := by unfold R Lower Covers Fits; zfdef
  let D := ZFSet.sep (fun e ↦ ∃ X ∈ finSubsetsIn V (reals V), R e X) (letters V)
  have hD : D ∈ V := sep_mem_of_definable (by zfdef [hR]) letters_mem
  have hDc := isCountableIn_of_subset hD letters_mem ZFSet.sep_subset letters_countable
  obtain ⟨f,hf,hff,hfr⟩ := exists_selector_of_definable hD hX hR
    fun _ he ↦ (ZFSet.mem_sep.mp he).2
  have hfU := sUnion_mem (ran_mem hf)
  have hY {Y} (hY : Y ∈ ran f) : Y ∈ finSubsetsIn V (reals V) := by
    obtain ⟨e,he⟩ := mem_ran.mp hY
    exact (ZFSet.pair_mem_prod.mp (hff.1 he)).2
  have hfs : ZFSet.sUnion (ran f) ⊆ reals V := by
    intro x hx
    obtain ⟨Y,hY',hx⟩ := ZFSet.mem_sUnion.mp hx
    exact subset_of_mem_finSubsetsIn reals_mem (hY hY') hx
  have hfc := isCountableIn_sUnion_of_isCountableIn (ran_mem hf)
    (isCountableIn_ran hD hDc hf hff) fun _ hy ↦ isCountableIn_of_finite
      (trans (ran_mem hf) hy) (finite_of_mem_finSubsetsIn reals_mem (hY hy))
  have hun {E} (hs : E ⊆ reals V) : F ∪ E ⊆ reals V :=
    fun _ h ↦ (ZFSet.mem_union.mp h).elim (fun hx ↦ hFs hx) (fun hx ↦ hs hx)
  refine ⟨_,(mem_powersetIn reals_mem).mpr ⟨union_mem hFV hfU,hun hfs⟩,
    isCountableIn_union hFV hfU hFc hfc,fun X hx hne U hu hlow hUF hUX ↦ ?_⟩
  have hxV := trans hX hx
  have hxs := subset_of_mem_finSubsetsIn reals_mem hx
  have hxc := isCountableIn_of_finite hxV (finite_of_mem_finSubsetsIn reals_mem hx)
  have hbad : ¬ Witness V A (F ∪ X) := fun hw ↦ ha
    ⟨_,(mem_powersetIn reals_mem).mpr ⟨union_mem hFV hxV,hun hxs⟩,
      isCountableIn_union hFV hxV hFc hxc,hw⟩
  unfold Witness at hbad
  push Not at hbad
  obtain ⟨Z,hZ,hZne,T,hT,hl,hTFX,hTZ,hn⟩ := hbad
  obtain ⟨e,he,hEX,het⟩ := subletter hx hne ((mem_powersetIn strings_mem).mp hT).2
    (hTFX.mono fun _ hx ↦ ZFSet.mem_union.mpr (.inr hx))
  have heD : e ∈ D := ZFSet.mem_sep.mpr ⟨he,Z,hZ,hZne,T,hT,hl,
    hTFX.mono (fun _ hx ↦ ZFSet.mem_union.mpr (.inl hx)),hTZ,
    fun ⟨b,hb,hc,hs⟩ ↦ hn b hb hc hs,het⟩
  obtain ⟨-,T,ht,htl,hTF,hTY,hn,heT⟩ := hfr e heD
  have hY' := apply_mem_codomain hff heD
  have hey : apply f e ∈ ran f := mem_ran.mpr ⟨e,pair_apply_mem
    (isFunction_of_isFunc hff) ((dom_eq_of_isFunc hff).symm ▸ heD)⟩
  have hUY : Covers U (apply f e) := hUF.mono fun _ hy ↦
    ZFSet.mem_union.mpr (.inr (ZFSet.mem_sUnion.mpr ⟨_,hey,hy⟩))
  obtain ⟨huV,hus⟩ := (mem_powersetIn strings_mem).mp hu
  obtain ⟨htV,hts⟩ := (mem_powersetIn strings_mem).mp ht
  have huc : Covers U F := hUF.mono fun _ hx ↦ ZFSet.mem_union.mpr (.inl hx)
  have hi : Lower (U ∩ T) := fun s hs t ht hst hts ↦ ZFSet.mem_inter.mpr
    ⟨hlow s (ZFSet.mem_inter.mp hs).1 t ht hst hts,
      htl s (ZFSet.mem_inter.mp hs).2 t ht hst hts⟩
  have hw := union_mem_finSubsetsIn reals_mem hx hY'
  have hwne : X ∪ apply f e ≠ ∅ := fun h ↦ hne ((ZFSet.eq_empty _).mpr fun x hx ↦
    ZFSet.notMem_empty x (h ▸ (ZFSet.mem_union.mpr (.inl hx) : x ∈ X ∪ apply f e)))
  obtain ⟨b,hb,hc,hs⟩ := h _ hw hwne _
    ((mem_powersetIn strings_mem).mpr ⟨inter_mem huV htV,fun _ h ↦ hus (ZFSet.mem_inter.mp h).1⟩)
    hi (inter_covers hFs hus hts hlow htl huc hTF)
    (inter_covers (subset_of_mem_finSubsetsIn reals_mem hw) hus hts hlow htl
      (hUX.union hUY) ((hEX.extend heT).union hTY))
  rcases ZFSet.mem_union.mp hb with hb | hb
  · exact (hn ⟨b,hb,hc.mono (fun _ h ↦ ZFSet.mem_union.mpr (.inr h)),
      fun _ h ↦ (ZFSet.mem_inter.mp (hs h)).2⟩).elim
  exact ⟨b,hb,hc.mono (fun _ h ↦ ZFSet.mem_union.mpr (.inl h)),
    fun _ h ↦ (ZFSet.mem_inter.mp (hs h)).1⟩

/-- Requiring that one more real be covered by the letter and that the letter
be contained in a given lower neighbourhood of all reals preserves positivity. -/
public theorem Positive.shrink {x : ZFSet.{u}} (h : Positive V A) (hx : x ∈ reals V)
    (hU : U ∈ powersetIn V strings) (hl : Lower U) (hc : Covers U (reals V)) :
    Positive V (ZFSet.sep (fun e ↦ (∃ s ∈ e, Fits x s) ∧ e ⊆ U) A) := by
  obtain ⟨F,hF,hFc,h⟩ := h
  obtain ⟨huV,hus⟩ := (mem_powersetIn strings_mem).mp hU
  obtain ⟨hFV,hFs⟩ := (mem_powersetIn reals_mem).mp hF
  have hxV := trans reals_mem hx
  have hf' : (insert x F : ZFSet.{u}) ⊆ reals V := fun _ hy ↦
    (ZFSet.mem_insert_iff.mp hy).elim (fun h ↦ h.symm ▸ hx) fun h ↦ hFs h
  refine ⟨_,(mem_powersetIn reals_mem).mpr ⟨insert_mem hxV hFV,hf'⟩,
    isCountableIn_insert hxV hFV hFc,fun X hX _ T hT ht htF htX ↦ ?_⟩
  obtain ⟨htV,hts⟩ := (mem_powersetIn strings_mem).mp hT
  have hTU : T ∩ U ∈ powersetIn V strings :=
    (mem_powersetIn strings_mem).mpr ⟨inter_mem htV huV,fun _ ht ↦ hts (ZFSet.mem_inter.mp ht).1⟩
  have hL : Lower (T ∩ U) := fun s hs t ht' hst hts ↦ ZFSet.mem_inter.mpr
    ⟨ht s (ZFSet.mem_inter.mp hs).1 t ht' hst hts,hl s (ZFSet.mem_inter.mp hs).2 t ht' hst hts⟩
  have htx := htF x (ZFSet.mem_insert _ _)
  have hix := insert_mem_finSubsetsIn reals_mem hx hX
  have hi : Covers T (insert x X) := by
    intro y hy
    rcases ZFSet.mem_insert_iff.mp hy with rfl | hy
    · exact htx
    exact htX y hy
  have hsub := subset_of_mem_finSubsetsIn reals_mem hix
  have hne' : (insert x X : ZFSet.{u}) ≠ ∅ := fun he ↦
    ZFSet.notMem_empty x (he ▸ (ZFSet.mem_insert x X : x ∈ (insert x X : ZFSet.{u})))
  obtain ⟨e,he,hc',hs⟩ := h _ hix hne' _ hTU hL
    (inter_covers hFs hts hus ht hl (htF.mono fun _ h ↦ ZFSet.mem_insert_of_mem _ h)
      (hc.mono hFs))
    (inter_covers hsub hts hus ht hl hi (hc.mono hsub))
  exact ⟨e,ZFSet.mem_sep.mpr ⟨he,hc' _ (ZFSet.mem_insert _ _),
    fun _ h ↦ (ZFSet.mem_inter.mp (hs h)).2⟩,
    hc'.mono (fun _ h ↦ ZFSet.mem_insert_of_mem _ h),fun _ h ↦ (ZFSet.mem_inter.mp (hs h)).1⟩

private theorem has_real : ∃ x, x ∈ reals V := by
  obtain ⟨f,hf⟩ := Scale.exists_mem_omegaFunsIn (N := V)
  obtain ⟨x,hx,hm,-⟩ := tall_above hf
  exact ⟨x,ZFSet.mem_sep.mpr ⟨hx,fun i hi ↦ (hm i hi).2⟩⟩

private theorem long_prefix {x n : ZFSet.{u}} (hx : x ∈ reals V) (hn : n ∈ ZFSet.omega) :
    ∃ t ∈ strings, n ∈ dom t ∧ Fits x t ∧ ∀ i ∈ dom t, apply t i ⊆ apply x i := by
  obtain ⟨hx,hm⟩ := ZFSet.mem_sep.mp hx
  have hxf := (mem_omegaFunsIn.mp hx).2
  obtain ⟨n,rfl⟩ := mem_omega_iff.mp hn
  have hn' := zfNat_mem_omega.{u} (n+1)
  have hnf := isFunc_restrict_of_subset hxf (isOrdinal_omega.isTransitive _ hn')
  have he (i) (hi : i ∈ zfNat.{u} (n+1)) :
      apply (restrict x (zfNat (n+1))) i = apply x i :=
    apply_restrict (isFunction_of_isFunc hxf)
      ((dom_eq_of_isFunc hxf).symm ▸ isOrdinal_omega.isTransitive _ hn' hi) hi
  refine ⟨_,ZFSet.mem_sep.mpr ⟨mem_finSeqs.mpr ⟨_,hn',hnf⟩,?_⟩,?_,?_⟩
  · rw [dom_eq_of_isFunc hnf]
    intro j hj i hi
    rw [he j hj,he i ((isOrdinal_omega.mem hn').isTransitive _ hj hi)]
    exact hm j (isOrdinal_omega.isTransitive _ hn' hj) i hi
  · rw [dom_eq_of_isFunc hnf]
    exact zfNat_mem_iff.mpr (Nat.lt_succ_self _)
  constructor <;> intro i hi <;>
    rw [he i ((dom_eq_of_isFunc hnf) ▸ hi)]

private theorem positive_nonempty (h : Positive V A) : A.Nonempty := by
  obtain ⟨F,hF,-,hw⟩ := h
  obtain ⟨x,hx⟩ := has_real (V := V)
  have ha : Covers strings (reals V) := by
    intro y hy
    obtain ⟨t,ht,-,hf,-⟩ := long_prefix hy ZFSet.omega_zero
    exact ⟨_,ht,hf⟩
  have hs := singleton_mem_finSubsetsIn reals_mem hx
  obtain ⟨e,he,-⟩ := hw _ hs (fun h ↦ ZFSet.notMem_empty x
    (h ▸ (ZFSet.mem_singleton.mpr rfl : x ∈ ({x} : ZFSet.{u}))))
    _ ((mem_powersetIn strings_mem).mpr ⟨strings_mem,subset_rfl⟩) (fun _ _ _ h _ _ ↦ h)
    (ha.mono ((mem_powersetIn reals_mem).mp hF).2)
    (ha.mono (subset_of_mem_finSubsetsIn reals_mem hs))
  exact ⟨e,he⟩

/-- There are letters consisting entirely of arbitrarily long strings. -/
public theorem Positive.long (h : Positive V A) (n : ZFSet.{u}) (hn : n ∈ ZFSet.omega) :
    ∃ e ∈ A, ∀ t ∈ e, n ∈ dom t := by
  obtain ⟨x,hx⟩ := has_real (V := V)
  let U := ZFSet.sep (fun t ↦ n ∈ dom t) strings
  have hnV := trans (omega_mem (M := V)) hn
  have hu : U ∈ powersetIn V strings :=
    (mem_powersetIn strings_mem).mpr ⟨sep_mem_of_definable (by zfdef) strings_mem,ZFSet.sep_subset⟩
  have hl : Lower U := fun _ hs _ ht hd _ ↦ ZFSet.mem_sep.mpr ⟨ht,hd (ZFSet.mem_sep.mp hs).2⟩
  have hc : Covers U (reals V) := by
    intro y hy
    obtain ⟨t,ht,hd,hf,-⟩ := long_prefix hy hn
    exact ⟨_,ZFSet.mem_sep.mpr ⟨ht,hd⟩,hf⟩
  obtain ⟨e,he⟩ := positive_nonempty (h.shrink hx hu hl hc)
  obtain ⟨he,-,hs⟩ := ZFSet.mem_sep.mp he
  exact ⟨e,he,fun _ ht ↦ (ZFSet.mem_sep.mp (hs ht)).2⟩

/-- All positive subsets of the alphabet are infinite. -/
public theorem Positive.infinite (h : Positive V A) (ha : A ⊆ letters V) :
    {e | e ∈ A}.Infinite := by
  intro hfin
  have hs {e} (he : e ∈ A) := (mem_finSubsetsIn_iff (strings_mem (V := V))).mp
    (ZFSet.mem_sep.mp (ha he)).1
  have hu := hfin.biUnion (t := fun e ↦ {t | t ∈ e}) (fun _ he ↦ (hs he).2)
  obtain ⟨n,hn,hb⟩ := finite_bound hu dom fun t ht ↦ by
    obtain ⟨e,he,ht⟩ := Set.mem_iUnion₂.mp ht
    exact finSeqs_dom_mem_omega (ZFSet.sep_subset ((hs he).1 ht))
  obtain ⟨e,he,hg⟩ := h.long n hn
  apply (ZFSet.mem_sep.mp (ha he)).2
  refine (ZFSet.eq_empty _).mpr fun t ht ↦ ZFSet.mem_irrefl n ?_
  exact hb _ (Set.mem_iUnion₂.mpr ⟨_,he,ht⟩) (hg t ht)

namespace Tree

open Forcing.Mathias Forcing.PPointLimit
open Forcing.CoidealTree (seq_mem sub_antisymm snoc_subset_snoc not_snoc_subset
  exists_next seq_induction app4 exists_recursion)

/-- Conditions on splitting sets sufficient for the pure decision, properness
and generic real arguments from the library. -/
public structure Splitting (N : Set ZFSet.{u}) (H : ZFSet.{u}) : Prop where
  /-- Every permitted set belongs to the model. -/
  trans_mem : ∀ {A}, A ∈ H → A ∈ N
  /-- Every permitted set is infinite. -/
  inf : ∀ A ∈ H, IsInfiniteSubOmega A
  /-- All numbers are initially permitted. -/
  top : ZFSet.omega ∈ H
  /-- One cell of every binary partition is permitted. -/
  split : ∀ A ∈ H, ∀ B ∈ N, A ∩ B ∈ H ∨ A \ B ∈ H

@[expose] public section
section Conditions
variable {N : Set ZFSet.{u}} [TransitiveModel N] {C F G R X Y s t u v x y k l p q : ZFSet.{u}}
/-- A coideal is attached to every finite sequence of natural numbers. -/
structure Family (N : Set ZFSet.{u}) (C : ZFSet.{u}) : Prop where
  /-- The family belongs to the model. -/
  mem : C ∈ N
  /-- Its sections are coideals. -/
  coideal : ∀ t ∈ finSeqs ZFSet.omega, Splitting N (sectionOf C t)

/-- A set of permitted terms: for each finite sequence a member of the coideal is given. -/
structure Body (N : Set ZFSet.{u}) (C F : ZFSet.{u}) : Prop where
  /-- The set belongs to the model. -/
  mem : F ∈ N
  /-- It is a set of pairs of a sequence and a number. -/
  sub : F ⊆ ZFSet.prod (finSeqs ZFSet.omega) ZFSet.omega
  /-- The terms permitted at a sequence form a member of the coideal. -/
  part : ∀ t ∈ finSeqs ZFSet.omega, sectionOf F t ∈ sectionOf C t

/-- The set `G` permits fewer terms than `F` at the sequences extending `t`. -/
def Thin (t G F : ZFSet.{u}) : Prop :=
  ∀ u ∈ finSeqs ZFSet.omega, t ⊆ u → sectionOf G u ⊆ sectionOf F u

/-- The sequence `t` extends `s` by terms permitted by `F`. -/
def Reach (s F t : ZFSet.{u}) : Prop :=
  s ⊆ t ∧ ∀ u ∈ finSeqs ZFSet.omega, ∀ k ∈ ZFSet.omega, s ⊆ u → snoc u k ⊆ t → k ∈ sectionOf F u

/-- The relation `Thin` is definable. -/
theorem definable_thin : Definable3 N Thin := by
  have hF : finSeqs ZFSet.omega.{u} ∈ N := finSeqs_mem_of_mem omega_mem
  unfold Thin
  zfdef [DefTerm.sectionOf (N := N) (.var 1) (.var 0), DefTerm.sectionOf (N := N) (.var 2) (.var 0),
    DefTerm.sectionOf (N := N) (.var 3) (.var 0)]

/-- The relation `Reach` is definable. -/
theorem definable_reach : Definable3 N Reach := by
  have hF : finSeqs ZFSet.omega.{u} ∈ N := finSeqs_mem_of_mem omega_mem
  unfold Reach
  zfdef [DefTerm.sectionOf (N := N) (.var 3) (.var 1), DefTerm.snoc (V := N) (.var 1) (.var 0)]

omit [TransitiveModel N] in
/-- The relation `Thin` is reflexive. -/
theorem Thin.refl : Thin t F F := fun _ _ _ _ h ↦ h

omit [TransitiveModel N] in
/-- The relation `Thin` is transitive. -/
theorem Thin.trans (h : Thin t X G) (h' : Thin t G F) : Thin t X F :=
  fun u hu htu _ hk ↦ h' u hu htu (h u hu htu hk)

omit [TransitiveModel N] in
/-- The relation `Thin` passes to longer sequences. -/
theorem Thin.mono (h : Thin s G F) (hst : s ⊆ t) : Thin t G F :=
  fun u hu htu ↦ h u hu fun _ hx ↦ htu (hst hx)

omit [TransitiveModel N] in
/-- The stem is reached. -/
theorem Reach.refl : Reach s F s :=
  ⟨fun _ h ↦ h, fun _ _ _ _ h h' ↦ (not_snoc_subset fun _ hx ↦ h (h' hx)).elim⟩

/-- A permitted term may be added. -/
theorem Reach.step (h : Reach s F t) (ht : t ∈ finSeqs ZFSet.omega) (hk : k ∈ ZFSet.omega)
    (hkF : k ∈ sectionOf F t) : Reach s F (snoc t k) :=
  ⟨fun _ hx ↦ subset_snoc _ _ (h.1 hx), fun u hu l hl hsu hul ↦
    (snoc_subset_snoc ht hu hk hl hul).elim (fun h ↦ h.1 ▸ h.2 ▸ hkF) fun h' ↦ h.2 u hu l hl hsu h'⟩

omit [TransitiveModel N] in
/-- Reaching is preserved if more terms are permitted. -/
theorem Reach.mono (h : Reach s G t) (hGF : Thin s G F) : Reach s F t :=
  ⟨h.1, fun u hu k hk hsu hut ↦ hGF u hu hsu (h.2 u hu k hk hsu hut)⟩

/-- Reaching is transitive. -/
theorem Reach.trans (h : Reach s F t) (h' : Reach t F u) (ht : t ∈ finSeqs ZFSet.omega)
    (hu : u ∈ finSeqs ZFSet.omega) : Reach s F u := by
  refine ⟨fun _ hx ↦ h'.1 (h.1 hx), fun w hw k hk hsw hwu ↦ ?_⟩
  have hws := snoc_mem_finSeqs hw hk
  rcases finSeqs_prefix_linear ht hws hu h'.1 hwu with h1 | h1
  · rcases (subset_snoc_iff ht hw hk).mp h1 with rfl | h1
    · exact h.2 w hw k hk hsw fun _ h ↦ h
    · exact h'.2 w hw k hk h1 hwu
  · exact h.2 w hw k hk hsw h1

omit [TransitiveModel N] in
/-- A sequence which is reached is also reached from the sequences in between. -/
theorem Reach.of_le (h : Reach s F u) (hst : s ⊆ t) (htu : t ⊆ u) : Reach t F u :=
  ⟨htu, fun w hw k hk htw hwu ↦ h.2 w hw k hk (fun _ hx ↦ htw (hst hx)) hwu⟩

omit [TransitiveModel N] in
/-- The initial segments of a sequence which is reached are reached. -/
theorem Reach.initial (h : Reach s F u) (hst : s ⊆ t) (htu : t ⊆ u) : Reach s F t :=
  ⟨hst, fun w hw k hk hsw hwt ↦ h.2 w hw k hk hsw fun _ hx ↦ htu (hwt hx)⟩

/-- A sequence which is reached is the stem, or a permitted first term leads to it. -/
theorem Reach.eq_or_first (h : Reach s F t) (hs : s ∈ finSeqs ZFSet.omega)
    (ht : t ∈ finSeqs ZFSet.omega) :
    s = t ∨ ∃ k ∈ ZFSet.omega, k ∈ sectionOf F s ∧ snoc s k ⊆ t := by
  refine or_iff_not_imp_left.mpr fun hne ↦ ?_
  obtain ⟨k, hk, hkt⟩ := exists_next hs ht h.1 hne
  exact ⟨k, hk, h.2 s hs k hk (fun _ h ↦ h) hkt, hkt⟩

/-- Induction on the sequences which are reached. -/
theorem Reach.rec_on {P : ZFSet.{u} → Prop} (h : Reach s F t) (hs : s ∈ finSeqs ZFSet.omega)
    (ht : t ∈ finSeqs ZFSet.omega) (h0 : P s)
    (h1 : ∀ t ∈ finSeqs ZFSet.omega, Reach s F t → ∀ k ∈ ZFSet.omega, k ∈ sectionOf F t →
      P t → P (snoc t k)) : P t := by
  refine seq_induction hs (P := fun t ↦ Reach s F t → P t) (fun _ ↦ h0)
    (fun t ht hst k hk ih h ↦ ?_) ht h.1 h
  have h' := h.initial hst (subset_snoc t k)
  exact h1 t ht h' k hk (h.2 t ht k hk hst fun _ h ↦ h) (ih h')

/-- The set of the sets of permitted terms. -/
noncomputable def bodies (N : Set ZFSet.{u}) [TransitiveModel N] (C : ZFSet.{u}) : ZFSet.{u} :=
  ZFSet.sep (fun F ↦ ∀ t ∈ finSeqs ZFSet.omega, sectionOf F t ∈ sectionOf C t)
    (powersetIn N (ZFSet.prod (finSeqs ZFSet.omega) ZFSet.omega))

/-- The members of `bodies`. -/
theorem mem_bodies : F ∈ bodies N C ↔ Body N C F := by
  refine ZFSet.mem_sep.trans ?_
  rw [mem_powersetIn (prod_mem (finSeqs_mem_of_mem omega_mem) omega_mem)]
  exact ⟨fun ⟨⟨h1, h2⟩, h3⟩ ↦ ⟨h1, h2, h3⟩, fun ⟨h1, h2, h3⟩ ↦ ⟨⟨h1, h2⟩, h3⟩⟩

/-- The set of the sets of permitted terms belongs to the model. -/
theorem bodies_mem (hC : C ∈ N) : bodies N C ∈ N := by
  have hF : finSeqs ZFSet.omega.{u} ∈ N := finSeqs_mem_of_mem omega_mem
  have h : Definable1 N (fun F ↦ ∀ t ∈ finSeqs ZFSet.omega, sectionOf F t ∈ sectionOf C t) := by
    zfdef [DefTerm.sectionOf (N := N) (.var 1) (.var 0), DefTerm.sectionOf (N :=
      N) (.const hC) (.var 0)]
  exact sep_mem_of_definable h (powersetIn_mem (prod_mem hF omega_mem))

/-- The order: the new stem is reached, and fewer terms are permitted above it. -/
def Stronger (q p : ZFSet.{u}) : Prop :=
  ∃ t G s F, q = ZFSet.pair t G ∧ p = ZFSet.pair s F ∧ Reach s F t ∧ Thin t G F

omit [TransitiveModel N] in
/-- The order on pairs. -/
theorem stronger_iff : Stronger (ZFSet.pair t G) (ZFSet.pair s F) ↔ Reach s F t ∧ Thin t G F := by
  refine ⟨?_, fun h ↦ ⟨t, G, s, F, rfl, rfl, h⟩⟩
  rintro ⟨t, G, s, F, h1, h2, h⟩
  obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp h1
  obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp h2
  exact h

/-- The order is definable. -/
theorem definable_stronger : Definable2 N Stronger := by
  have h1 := definable_thin (N := N)
  have h2 := definable_reach (N := N)
  have h : Definable2 N (fun q p ↦ ∃ t ∈ N, ∃ G ∈ N, ∃ s ∈ N, ∃ F ∈ N,
      q = ZFSet.pair t G ∧ p = ZFSet.pair s F ∧ Reach s F t ∧ Thin t G F) := by zfdef [h1, h2]
  refine h.of_iff fun ρ hρ ↦ ⟨fun ⟨t, _, G, _, s, _, F, _, h⟩ ↦ ⟨t, G, s, F, h⟩,
    fun ⟨t, G, s, F, hq, hp, h⟩ ↦ ?_⟩
  obtain ⟨ht, hG⟩ := of_pair_mem (hq ▸ hρ 0)
  obtain ⟨hs, hF⟩ := of_pair_mem (hp ▸ hρ 1)
  exact ⟨t, ht, G, hG, s, hs, F, hF, hq, hp, h⟩

variable (hC : Family N C)

/-- All terms are permitted. -/
theorem body_top (hC : Family N C) :
    Body N C (ZFSet.prod (finSeqs ZFSet.omega) ZFSet.omega) := by
  refine ⟨prod_mem (finSeqs_mem_of_mem omega_mem) omega_mem, fun _ h ↦ h, fun t ht ↦ ?_⟩
  have : sectionOf (ZFSet.prod (finSeqs ZFSet.omega) ZFSet.omega) t = ZFSet.omega :=
    ZFSet.ext fun k ↦ mem_sectionOf.trans (ZFSet.pair_mem_prod.trans (and_iff_right ht))
  rw [this]
  exact (hC.coideal t ht).top

/-- Laver forcing relative to a family of coideals. -/
noncomputable def poset (hC : Family N C) : ForcingPoset N :=
  .ofRelation (A := ZFSet.prod (finSeqs ZFSet.omega) (bodies N C)) (R := Stronger)
    (o := ZFSet.pair ∅ (ZFSet.prod (finSeqs ZFSet.omega) ZFSet.omega))
    (prod_mem (finSeqs_mem_of_mem omega_mem) (bodies_mem hC.mem))
    (ZFSet.pair_mem_prod.mpr ⟨empty_mem_finSeqs_omega, mem_bodies.mpr (body_top hC)⟩)
    definable_stronger
    (fun p hp ↦ by
      obtain ⟨s, -, F, -, rfl⟩ := ZFSet.mem_prod.mp hp
      exact stronger_iff.mpr ⟨.refl, .refl⟩)
    (fun p q r hp hq hr h h' ↦ by
      obtain ⟨u, hu, X, -, rfl⟩ := ZFSet.mem_prod.mp hp
      obtain ⟨t, ht, G, -, rfl⟩ := ZFSet.mem_prod.mp hq
      obtain ⟨s, -, F, -, rfl⟩ := ZFSet.mem_prod.mp hr
      obtain ⟨h1, h1'⟩ := stronger_iff.mp h
      obtain ⟨h2, h2'⟩ := stronger_iff.mp h'
      exact stronger_iff.mpr ⟨h2.trans (h1.mono h2') ht hu, h1'.trans (h2'.mono h1.1)⟩)
    fun p hp ↦ by
      obtain ⟨s, hs, F, hF, rfl⟩ := ZFSet.mem_prod.mp hp
      have h1 {u k : ZFSet.{u}} (hu : u ∈ finSeqs ZFSet.omega) (hk : k ∈ ZFSet.omega) :
          k ∈ sectionOf (ZFSet.prod (finSeqs ZFSet.omega) ZFSet.omega) u :=
        mem_sectionOf.mpr (ZFSet.pair_mem_prod.mpr ⟨hu, hk⟩)
      exact stronger_iff.mpr ⟨⟨fun _ h ↦ (ZFSet.notMem_empty _ h).elim, fun u hu k hk _ _ ↦
        h1 hu hk⟩, fun u hu _ k hk ↦ h1 hu (ZFSet.pair_mem_prod.mp
          ((mem_bodies.mp hF).sub (mem_sectionOf.mp hk))).2⟩

/-- The conditions are the pairs of a finite sequence and a set of permitted terms. -/
theorem mem_poset : p ∈ (poset hC).P ↔
    ∃ s ∈ finSeqs ZFSet.omega, ∃ F, Body N C F ∧ p = ZFSet.pair s F := by
  refine ZFSet.mem_prod.trans ⟨fun ⟨s, hs, F, hF, h⟩ ↦ ⟨s, hs, F, mem_bodies.mp hF, h⟩,
    fun ⟨s, hs, F, hF, h⟩ ↦ ⟨s, hs, F, mem_bodies.mpr hF, h⟩⟩

/-- A finite sequence and a set of permitted terms form a condition. -/
theorem Body.mem_P (hF : Body N C F) (hs : s ∈ finSeqs ZFSet.omega) :
    ZFSet.pair s F ∈ (poset hC).P := (mem_poset hC).mpr ⟨s, hs, F, hF, rfl⟩

/-- The order between two conditions. -/
theorem Body.le (hF : Body N C F) (hs : s ∈ finSeqs ZFSet.omega) (hG : Body N C G)
    (ht : t ∈ finSeqs ZFSet.omega) (h : Reach s F t) (h' : Thin t G F) :
    (poset hC).Le (ZFSet.pair t G) (ZFSet.pair s F) :=
  ZFSet.mem_pairSep.mpr ⟨_, hG.mem_P hC ht, _, hF.mem_P hC hs, rfl, stronger_iff.mpr ⟨h, h'⟩⟩

/-- Permitting fewer terms gives a stronger condition. -/
theorem Body.thin_le (hF : Body N C F) (hs : s ∈ finSeqs ZFSet.omega) (hG : Body N C G)
    (h : Thin s G F) : (poset hC).Le (ZFSet.pair s G) (ZFSet.pair s F) :=
  hF.le hC hs hG hs .refl h

/-- The conditions below a given condition. -/
theorem of_le (h : (poset hC).Le q (ZFSet.pair s F)) : ∃ t ∈ finSeqs ZFSet.omega, ∃ G,
    Body N C G ∧ q = ZFSet.pair t G ∧ Reach s F t ∧ Thin t G F := by
  obtain ⟨_, hq, _, -, he, h⟩ := ZFSet.mem_pairSep.mp h
  obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp he
  obtain ⟨t, ht, G, hG, rfl⟩ := (mem_poset hC).mp hq
  exact ⟨t, ht, G, hG, rfl, stronger_iff.mp h⟩

omit [TransitiveModel N] in
/-- Permitted terms are natural numbers. -/
theorem Body.omega (hF : Body N C F) (hk : k ∈ sectionOf F t) : k ∈ ZFSet.omega :=
  (ZFSet.pair_mem_prod.mp (hF.sub (mem_sectionOf.mp hk))).2

omit [TransitiveModel N] in
include hC in
/-- Some term is permitted beyond any bound. -/
theorem Body.exists_large (hF : Body N C F) (ht : t ∈ finSeqs ZFSet.omega) (hl : l ∈ ZFSet.omega) :
    ∃ k ∈ ZFSet.omega, k ∈ sectionOf F t ∧ l ∈ k := by
  obtain ⟨k, hk, h⟩ := ((hC.coideal t ht).inf _ (hF.part t ht)).2 l hl
  exact ⟨k, hF.omega hk, hk, h⟩

omit [TransitiveModel N] in
include hC in
/-- Arbitrarily long sequences are reached. -/
theorem Body.exists_long (hF : Body N C F) (hs : s ∈ finSeqs ZFSet.omega) (n : ℕ) :
    ∃ t ∈ finSeqs ZFSet.omega, Reach s F t ∧ zfNat n ∈ dom t := by
  induction n with
  | zero =>
    obtain ⟨k, hk, hkF, -⟩ := hF.exists_large hC hs ZFSet.omega_zero
    refine ⟨_, snoc_mem_finSeqs hs hk, .step .refl hs hk hkF, ?_⟩
    rw [dom_snoc hs hk]
    obtain ⟨m, hm⟩ := mem_omega_iff.mp (finSeqs_dom_mem_omega hs)
    rw [hm]
    exact zfNat_mem_iff.mpr m.succ_pos
  | succ n ih =>
    obtain ⟨t, ht, hst, hn⟩ := ih
    obtain ⟨k, hk, hkF, -⟩ := hF.exists_large hC ht ZFSet.omega_zero
    refine ⟨_, snoc_mem_finSeqs ht hk, hst.step ht hk hkF, ?_⟩
    rw [dom_snoc ht hk]
    obtain ⟨m, hm⟩ := mem_omega_iff.mp (finSeqs_dom_mem_omega ht)
    rw [hm] at hn ⊢
    exact zfNat_mem_iff.mpr (Nat.succ_lt_succ (zfNat_mem_iff.mp hn))

end Conditions
section Fusion
variable {N : Set ZFSet.{u}} [TransitiveModel N]
  {A C D F G R S X Y s t u v x y k l p q x₀ : ZFSet.{u}}
/-! ### Changing a condition above one sequence -/

variable (hC : Family N C)

include hC in
/-- Fewer terms may be permitted at one sequence, and above each of its extensions by one of the
terms remaining any stronger condition may be used. -/
theorem Body.exists_glue (hF : Body N C F) (ht : t ∈ finSeqs ZFSet.omega) (hA : A ∈ sectionOf C t)
    (hAF : A ⊆ sectionOf F t) {Q : ZFSet.{u} → ZFSet.{u} → Prop} (hQ : Definable2 N Q)
    (hd : ∀ k ∈ A, ∃ G, Body N C G ∧ Thin (snoc t k) G F ∧ Q k G) :
    ∃ G, Body N C G ∧ Thin t G F ∧ sectionOf G t = A ∧
      ∀ k ∈ A, ∃ X, Body N C X ∧ Q k X ∧ Thin (snoc t k) G X := by
  have hFS : finSeqs ZFSet.omega.{u} ∈ N := finSeqs_mem_of_mem omega_mem
  have htN := seq_mem (N := N) ht
  have hFN := hF.mem
  have hAN : A ∈ N := (hC.coideal t ht).trans_mem hA
  have hAo : A ⊆ ZFSet.omega := fun k hk ↦ hF.omega (hAF hk)
  have hth := definable_thin (N := N)
  obtain ⟨g, hg, hgf, hgQ⟩ := Singular.select_rel hAN (bodies_mem hC.mem)
    (R := fun k G ↦ Thin (snoc t k) G F ∧ Q k G)
    (by zfdef [hth, hQ, DefTerm.snoc (V := N) (.const htN) (.var 0)]) fun k hk ↦ by
      obtain ⟨G, hG, h⟩ := hd k hk
      exact ⟨G, mem_bodies.mpr hG, h⟩
  let B := bodies N C
  have hBN : B ∈ N := bodies_mem hC.mem
  let G := ZFSet.pairSep (fun u l ↦ (u = t ∧ l ∈ A) ∨
    (∃ k ∈ A, snoc t k ⊆ u ∧ ∃ X ∈ B, ZFSet.pair k X ∈ g ∧ l ∈ sectionOf X u) ∨
      (u ≠ t ∧ (∀ k ∈ A, ¬ snoc t k ⊆ u) ∧ l ∈ sectionOf F u)) (finSeqs ZFSet.omega) ZFSet.omega
  have hG : G ∈ N := pairSep_mem (by
    zfdef [DefTerm.snoc (V := N) (.const htN) (.var 0), DefTerm.sectionOf (N :=
      N) (.var 0) (.var 2),
      DefTerm.sectionOf (N := N) (.const hFN) (.var 0)]) hFS omega_mem
  have hGi {u l} : l ∈ sectionOf G u ↔ u ∈ finSeqs ZFSet.omega ∧ l ∈ ZFSet.omega ∧
      ((u = t ∧ l ∈ A) ∨ (∃ k ∈ A, snoc t k ⊆ u ∧ ∃ X ∈ B, ZFSet.pair k X ∈ g ∧ l ∈ sectionOf X u) ∨
        (u ≠ t ∧ (∀ k ∈ A, ¬ snoc t k ⊆ u) ∧ l ∈ sectionOf F u)) := by
    refine mem_sectionOf.trans (ZFSet.mem_pairSep.trans ⟨?_, fun ⟨h1, h2, h⟩ ↦
      ⟨_, h1, _, h2, rfl, h⟩⟩)
    rintro ⟨_, h1, _, h2, he, h⟩
    obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp he
    exact ⟨h1, h2, h⟩
  have hGt : sectionOf G t = A := ZFSet.ext fun l ↦ by
    refine hGi.trans ⟨fun ⟨_, _, h⟩ ↦ ?_, fun h ↦ ⟨ht, hAo h, .inl ⟨rfl, h⟩⟩⟩
    rcases h with h | ⟨k, _, h, _⟩ | h
    · exact h.2
    · exact (not_snoc_subset h).elim
    · exact (h.1 rfl).elim
  have hGk {u k X} (hu : u ∈ finSeqs ZFSet.omega) (hk : k ∈ A) (hku : snoc t k ⊆ u)
      (hX : ZFSet.pair k X ∈ g) : sectionOf G u = sectionOf X u := ZFSet.ext fun l ↦ by
    have hXB := (ZFSet.pair_mem_prod.mp (hgf.1 hX)).2
    refine hGi.trans ⟨fun ⟨_, _, h⟩ ↦ ?_, fun h ↦ ⟨hu, (mem_bodies.mp hXB).omega h, .inr (.inl
      ⟨k, hk, hku, X, hXB, hX, h⟩)⟩⟩
    rcases h with ⟨rfl, _⟩ | ⟨k', _, h, X', _, hX', hl⟩ | h
    · exact (not_snoc_subset hku).elim
    · obtain rfl := snoc_index_eq_of_subset hu hku h
      obtain rfl := (isFunction_of_isFunc hgf).2 _ _ _ hX hX'
      exact hl
    · exact (h.2.1 k hk hku).elim
  have hGF {u} (hu : u ∈ finSeqs ZFSet.omega) (hne : u ≠ t) (h : ∀ k ∈ A, ¬ snoc t k ⊆ u) :
      sectionOf G u = sectionOf F u := ZFSet.ext fun l ↦ by
    refine hGi.trans ⟨fun ⟨_, _, h'⟩ ↦ ?_, fun h' ↦ ⟨hu, hF.omega h', .inr (.inr ⟨hne, h, h'⟩)⟩⟩
    rcases h' with h' | ⟨k, hk, h', _⟩ | h'
    · exact (hne h'.1).elim
    · exact (h k hk h').elim
    · exact h'.2.2
  have hgk {k} (hk : k ∈ A) : ∃ X, ZFSet.pair k X ∈ g ∧ Body N C X := by
    obtain ⟨X, hX, -⟩ := hgf.2 k hk
    exact ⟨X, hX, mem_bodies.mp (ZFSet.pair_mem_prod.mp (hgf.1 hX)).2⟩
  refine ⟨G, ⟨hG, fun z hz ↦ ?_, fun u hu ↦ ?_⟩, fun u hu htu ↦ ?_, hGt, fun k hk ↦ ?_⟩
  · obtain ⟨a, ha, b, hb, rfl, -⟩ := ZFSet.mem_pairSep.mp hz
    exact ZFSet.pair_mem_prod.mpr ⟨ha, hb⟩
  · by_cases hut : u = t
    · rw [hut, hGt]
      exact hA
    by_cases h : ∃ k ∈ A, snoc t k ⊆ u
    · obtain ⟨k, hk, hku⟩ := h
      obtain ⟨X, hX, hXb⟩ := hgk hk
      rw [hGk hu hk hku hX]
      exact hXb.part u hu
    · push Not at h
      rw [hGF hu hut h]
      exact hF.part u hu
  · by_cases hut : u = t
    · rw [hut, hGt]
      exact hAF
    by_cases h : ∃ k ∈ A, snoc t k ⊆ u
    · obtain ⟨k, hk, hku⟩ := h
      obtain ⟨X, hX, -⟩ := hgk hk
      rw [hGk hu hk hku hX]
      exact (hgQ _ _ hX).1 u hu hku
    · push Not at h
      rw [hGF hu hut h]
  · obtain ⟨X, hX, hXb⟩ := hgk hk
    refine ⟨X, hXb, (hgQ _ _ hX).2, fun u hu hku ↦ ?_⟩
    rw [hGk hu hk hku hX]

/-- A property of conditions which passes to stronger conditions with the same stem. -/
def Hereditary (N : Set ZFSet.{u}) (C : ZFSet.{u}) (Q : ZFSet.{u} → ZFSet.{u} → Prop) : Prop :=
  ∀ t ∈ finSeqs ZFSet.omega, ∀ F G, Body N C F → Body N C G → Thin t G F → Q t F → Q t G

/-- A property of conditions which passes from the conditions with one more term to a
condition. -/
def Joinable (N : Set ZFSet.{u}) (C : ZFSet.{u}) (Q : ZFSet.{u} → ZFSet.{u} → Prop) : Prop :=
  ∀ t ∈ finSeqs ZFSet.omega, ∀ F, Body N C F → (∀ k ∈ sectionOf F t, Q (snoc t k) F) → Q t F

include hC in
/-- **Pure decision.** A hereditary and joinable property holds for some condition with the given
stem, or some condition with this stem has no stronger condition with the property. -/
theorem Body.pure_decision {Q : ZFSet.{u} → ZFSet.{u} → Prop} (hQ : Definable2 N Q)
    (hh : Hereditary N C Q) (hj : Joinable N C Q) (hF : Body N C F)
    (hs : s ∈ finSeqs ZFSet.omega) :
    (∃ G, Body N C G ∧ Thin s G F ∧ Q s G) ∨ ∃ G, Body N C G ∧ Thin s G F ∧
      ∀ t ∈ finSeqs ZFSet.omega, Reach s G t → ∀ X, Body N C X → Thin t X F → ¬ Q t X := by
  have hFS : finSeqs ZFSet.omega.{u} ∈ N := finSeqs_mem_of_mem omega_mem
  have hFN := hF.mem
  have hBN : bodies N C ∈ N := bodies_mem hC.mem
  have hth := definable_thin (N := N)
  let Good (t : ZFSet.{u}) := ∃ G ∈ bodies N C, Thin t G F ∧ Q t G
  have hgd : Definable1 N Good := by
    unfold Good
    zfdef [hth, hQ]
  by_cases hgs : Good s
  · obtain ⟨G, hG, h⟩ := hgs
    exact .inl ⟨G, mem_bodies.mp hG, h⟩
  refine .inr ?_
  let G := ZFSet.pairSep (fun u l ↦ l ∈ sectionOf F u ∧ (Good u ∨ ¬ Good (snoc u l)))
    (finSeqs ZFSet.omega) ZFSet.omega
  have hG : G ∈ N := pairSep_mem (by
    zfdef [hgd, DefTerm.snoc (V := N) (.var 0) (.var 1), DefTerm.sectionOf (N :=
      N) (.const hFN) (.var 0)])
    hFS omega_mem
  have hGi {u l} (hu : u ∈ finSeqs ZFSet.omega) :
      l ∈ sectionOf G u ↔ l ∈ sectionOf F u ∧ (Good u ∨ ¬ Good (snoc u l)) := by
    refine mem_sectionOf.trans (ZFSet.mem_pairSep.trans ⟨?_, fun h ↦
      ⟨_, hu, _, hF.omega h.1, rfl, h⟩⟩)
    rintro ⟨_, h1, _, h2, he, h⟩
    obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp he
    exact h
  have hGb : Body N C G := by
    refine ⟨hG, fun z hz ↦ ?_, fun u hu ↦ ?_⟩
    · obtain ⟨a, ha, b, hb, rfl, -⟩ := ZFSet.mem_pairSep.mp hz
      exact ZFSet.pair_mem_prod.mpr ⟨ha, hb⟩
    by_cases hg : Good u
    · have : sectionOf G u = sectionOf F u :=
        ZFSet.ext fun l ↦ (hGi hu).trans (and_iff_left (.inl hg))
      rw [this]
      exact hF.part u hu
    have huN := seq_mem (N := N) hu
    let Y := ZFSet.sep (fun k ↦ Good (snoc u k)) ZFSet.omega
    have hY : Y ∈ N := sep_mem_of_definable
      (by zfdef [hgd, DefTerm.snoc (V := N) (.const huN) (.var 0)]) omega_mem
    rcases (hC.coideal u hu).split _ (hF.part u hu) Y hY with h | h
    · refine (hg ?_).elim
      obtain ⟨X, hX, hXF, hXu, hXk⟩ := hF.exists_glue hC hu h
        (fun _ h ↦ (ZFSet.mem_inter.mp h).1) (Q := fun k X ↦ Q (snoc u k) X)
        (by zfdef [hQ, DefTerm.snoc (V := N) (.const huN) (.var 0)]) fun k hk ↦ by
          obtain ⟨X, hX, h⟩ := (ZFSet.mem_sep.mp (ZFSet.mem_inter.mp hk).2).2
          exact ⟨X, mem_bodies.mp hX, h⟩
      refine ⟨X, mem_bodies.mpr hX, hXF, hj u hu X hX fun k hk ↦ ?_⟩
      rw [hXu] at hk
      obtain ⟨Z, hZ, hZQ, hXZ⟩ := hXk k hk
      exact hh _ (snoc_mem_finSeqs hu (hF.omega (ZFSet.mem_inter.mp hk).1)) Z X hZ hX hXZ hZQ
    · have : sectionOf G u = sectionOf F u \ Y := ZFSet.ext fun l ↦ by
        refine (hGi hu).trans (Iff.trans ?_ ZFSet.mem_sdiff.symm)
        refine and_congr_right fun hl ↦ (or_iff_right hg).trans (not_congr ?_)
        exact ⟨fun h ↦ ZFSet.mem_sep.mpr ⟨hF.omega hl, h⟩, fun h ↦ (ZFSet.mem_sep.mp h).2⟩
      rw [this]
      exact h
  refine ⟨G, hGb, fun u hu _ l hl ↦ ((hGi hu).mp hl).1, fun t ht hst X hX hXF hQX ↦ ?_⟩
  refine hst.rec_on hs ht (P := fun t ↦ ¬ Good t) hgs (fun t ht _ k _ hk ih ↦
    (((hGi ht).mp hk).2).resolve_left ih) ⟨X, mem_bodies.mpr hX, hXF, hQX⟩

/-! ### Fusion -/

/-- **Diagonal of a tree of conditions.** If a set of permitted terms is given for each sequence,
inside those of its initial segments, one takes at each sequence the terms which its own set
permits. -/
theorem Body.exists_diagonal (hF : Body N C F) (hs : s ∈ finSeqs ZFSet.omega) (hS : S ∈ N)
    (hSb : ∀ X ∈ S, Body N C X) {f : ZFSet.{u}} (hf : f ∈ N)
    (hff : ZFSet.IsFunc (finSeqs ZFSet.omega) S f)
    (h1 : ∀ t ∈ finSeqs ZFSet.omega, s ⊆ t → ∀ k ∈ ZFSet.omega,
      Thin (snoc t k) (apply f (snoc t k)) (apply f t)) :
    ∃ G, Body N C G ∧ ∀ t ∈ finSeqs ZFSet.omega, s ⊆ t →
      sectionOf G t = sectionOf (apply f t) t ∧ Thin t G (apply f t) := by
  have hFq : finSeqs ZFSet.omega.{u} ∈ N := finSeqs_mem_of_mem omega_mem
  have hFN := hF.mem
  have hsN := seq_mem (N := N) hs
  have hfS {t} (ht : t ∈ finSeqs ZFSet.omega) : apply f t ∈ S := apply_mem_codomain hff ht
  have h2 : ∀ t ∈ finSeqs ZFSet.omega, s ⊆ t → ∀ u ∈ finSeqs ZFSet.omega, t ⊆ u →
      Thin u (apply f u) (apply f t) := by
    intro t ht hst u hu htu
    refine seq_induction ht (P := fun u ↦ Thin u (apply f u) (apply f t)) .refl
      (fun u hu htu k hk ih ↦ ?_) hu htu
    exact (h1 u hu (fun _ h ↦ htu (hst h)) k hk).trans (ih.mono (subset_snoc _ _))
  let G := ZFSet.pairSep (fun u l ↦ (s ⊆ u ∧ ∃ X ∈ S, ZFSet.pair u X ∈ f ∧ l ∈ sectionOf X u) ∨
    (¬ s ⊆ u ∧ l ∈ sectionOf F u)) (finSeqs ZFSet.omega) ZFSet.omega
  have hG : G ∈ N := pairSep_mem (by
    zfdef [DefTerm.sectionOf (N := N) (.var 0) (.var 1), DefTerm.sectionOf (N :=
      N) (.const hFN) (.var 0)])
    hFq omega_mem
  have hGi {u l} (hu : u ∈ finSeqs ZFSet.omega) : l ∈ sectionOf G u ↔ l ∈ ZFSet.omega ∧
      ((s ⊆ u ∧ ∃ X ∈ S, ZFSet.pair u X ∈ f ∧ l ∈ sectionOf X u) ∨
      (¬ s ⊆ u ∧ l ∈ sectionOf F u)) := by
    refine mem_sectionOf.trans (ZFSet.mem_pairSep.trans ⟨?_, fun h ↦ ⟨_, hu, _, h.1, rfl, h.2⟩⟩)
    rintro ⟨_, h1, _, h2, he, h⟩
    obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp he
    exact ⟨h2, h⟩
  have hfi := isFunction_of_isFunc hff
  have hGs {u} (hu : u ∈ finSeqs ZFSet.omega) (hsu : s ⊆ u) : sectionOf G u =
    sectionOf (apply f u) u :=
    ZFSet.ext fun l ↦ by
      refine (hGi hu).trans ⟨fun ⟨_, h⟩ ↦ ?_, fun h ↦ ⟨(hSb _ (hfS hu)).omega h, .inl
        ⟨hsu, _, hfS hu, pair_apply_mem hfi ((dom_eq_of_isFunc hff).symm ▸ hu), h⟩⟩⟩
      obtain ⟨-, X, -, hX, hl⟩ := h.resolve_right fun h ↦ h.1 hsu
      rwa [apply_eq_of_mem hfi hX]
  have hGb : Body N C G := by
    refine ⟨hG, fun z hz ↦ ?_, fun u hu ↦ ?_⟩
    · obtain ⟨a, ha, b, hb, rfl, -⟩ := ZFSet.mem_pairSep.mp hz
      exact ZFSet.pair_mem_prod.mpr ⟨ha, hb⟩
    by_cases hsu : s ⊆ u
    · rw [hGs hu hsu]
      exact (hSb _ (hfS hu)).part u hu
    · have : sectionOf G u = sectionOf F u := ZFSet.ext fun l ↦ (hGi hu).trans
        ⟨fun ⟨_, h⟩ ↦ (h.resolve_left fun h ↦ hsu h.1).2, fun h ↦ ⟨hF.omega h, .inr ⟨hsu, h⟩⟩⟩
      rw [this]
      exact hF.part u hu
  refine ⟨G, hGb, fun t ht hst ↦ ⟨hGs ht hst, fun u hu htu ↦ ?_⟩⟩
  rw [hGs hu fun _ h ↦ htu (hst h)]
  exact h2 t ht hst u hu htu u hu fun _ h ↦ h

/-- **Fusion.** A hereditary property which can be reached by permitting fewer terms, inside a set
of sets of permitted terms, holds for one condition at all sequences which are reached. -/
theorem Body.fusion (hF : Body N C F) (hs : s ∈ finSeqs ZFSet.omega)
    {Q : ZFSet.{u} → ZFSet.{u} → Prop} (hQ : Definable2 N Q) (hh : Hereditary N C Q)
    (hS : S ∈ N) (hSb : ∀ X ∈ S, Body N C X) (hFS : F ∈ S)
    (hd : ∀ t ∈ finSeqs ZFSet.omega, Reach s F t → ∀ X ∈ S, Thin t X F →
      ∃ Y ∈ S, Thin t Y X ∧ Q t Y) :
    ∃ G, Body N C G ∧ Thin s G F ∧ ∀ t ∈ finSeqs ZFSet.omega, Reach s G t → Q t G := by
  have hFq : finSeqs ZFSet.omega.{u} ∈ N := finSeqs_mem_of_mem omega_mem
  have hFN := hF.mem
  have hsN := seq_mem (N := N) hs
  have hth := definable_thin (N := N)
  have hre := definable_reach (N := N)
  obtain ⟨X₀, hX₀, hX₀F, hX₀Q⟩ := hd s hs .refl F hFS .refl
  obtain ⟨f, hf, hff, hfs, hfE⟩ := exists_recursion hs hS hX₀
    (E := fun t x k y ↦ Thin t x F → Thin (snoc t k) y x ∧
      (Reach s F (snoc t k) → Q (snoc t k) y))
    (by zfdef [hth, hre, hQ, DefTerm.snoc (V := N) (.var 0) (.var 2)]) fun t ht hst X hX k hk ↦ by
      by_cases h : Thin t X F ∧ Reach s F (snoc t k)
      · obtain ⟨Y, hY, h1, h2⟩ := hd _ (snoc_mem_finSeqs ht hk) h.2 X hX
          (h.1.mono (subset_snoc _ _))
        exact ⟨Y, hY, fun _ ↦ ⟨h1, fun _ ↦ h2⟩⟩
      · exact ⟨X, hX, fun h' ↦ ⟨.refl, fun h'' ↦ (h ⟨h', h''⟩).elim⟩⟩
  have hfS {t} (ht : t ∈ finSeqs ZFSet.omega) : apply f t ∈ S := apply_mem_codomain hff ht
  have h1 : ∀ t ∈ finSeqs ZFSet.omega, s ⊆ t →
      Thin t (apply f t) F ∧ (Reach s F t → Q t (apply f t)) := by
    intro t ht hst
    refine seq_induction hs (P := fun t ↦ Thin t (apply f t) F ∧
        (Reach s F t → Q t (apply f t)))
      (hfs ▸ ⟨hX₀F, fun _ ↦ hX₀Q⟩) (fun t ht hst k hk ih ↦ ?_) ht hst
    obtain ⟨h, h'⟩ := hfE t ht hst k hk ih.1
    exact ⟨h.trans (ih.1.mono (subset_snoc _ _)), h'⟩
  obtain ⟨G, hG, hGf⟩ := hF.exists_diagonal hs hS hSb hf hff fun t ht hst k hk ↦
    (hfE t ht hst k hk (h1 t ht hst).1).1
  have hGF : Thin s G F := (hGf s hs fun _ h ↦ h).2.trans (h1 s hs fun _ h ↦ h).1
  exact ⟨G, hG, hGF, fun t ht hst ↦ hh t ht _ G (hSb _ (hfS ht)) hG (hGf t ht hst.1).2
    ((h1 t ht hst.1).2 (hst.mono hGF))⟩

include hC in
/-- Fusion for countably many properties: densely below one condition each of them holds. -/
theorem Body.fusion_dense (hF : Body N C F) (hs : s ∈ finSeqs ZFSet.omega)
    {Q : ZFSet.{u} → ZFSet.{u} → ZFSet.{u} → Prop} (hQ : Definable3 N Q)
    (hh : ∀ n, Hereditary N C (Q n)) (hS : S ∈ N) (hSb : ∀ X ∈ S, Body N C X) (hFS : F ∈ S)
    (hd : ∀ n : ℕ, ∀ t ∈ finSeqs ZFSet.omega, Reach s F t → ∀ X ∈ S, Thin t X F →
      ∃ Y ∈ S, Thin t Y X ∧ Q (zfNat n) t Y) :
    ∃ G, Body N C G ∧ Thin s G F ∧ ∀ (n : ℕ) r, (poset hC).Le r (ZFSet.pair s G) →
      ∃ t ∈ finSeqs ZFSet.omega, ∃ X, Body N C X ∧ (poset hC).Le (ZFSet.pair t X) r ∧
        Reach s G t ∧ Thin t X G ∧ Q (zfNat n) t X := by
  obtain ⟨G, hG, hGF, hGQ⟩ := hF.fusion hs (Q := fun t X ↦ ∀ i ∈ dom t, Q i t X)
    (by zfdef [hQ]) (fun t ht X Y hX hY hYX h i hi ↦ hh i t ht X Y hX hY hYX (h i hi)) hS hSb hFS
    fun t ht hst X hX hXF ↦ by
      obtain ⟨m, hm⟩ := mem_omega_iff.mp (finSeqs_dom_mem_omega ht)
      have key (j : ℕ) : ∃ Y ∈ S, Thin t Y X ∧ ∀ i < j, Q (zfNat i) t Y := by
        induction j with
        | zero => exact ⟨X, hX, .refl, by simp⟩
        | succ j ih =>
          obtain ⟨Y, hY, hYX, hYQ⟩ := ih
          obtain ⟨Z, hZ, hZY, hZQ⟩ := hd j t ht hst Y hY (hYX.trans hXF)
          refine ⟨Z, hZ, hZY.trans hYX, fun i hi ↦ ?_⟩
          rcases Nat.lt_succ_iff_lt_or_eq.mp hi with hi | rfl
          · exact hh _ t ht Y Z (hSb _ hY) (hSb _ hZ) hZY (hYQ i hi)
          · exact hZQ
      obtain ⟨Y, hY, hYX, hYQ⟩ := key m
      refine ⟨Y, hY, hYX, fun i hi ↦ ?_⟩
      obtain ⟨i, hi', rfl⟩ := mem_zfNat_nat_iff.mp (hm ▸ hi)
      exact hYQ i hi'
  refine ⟨G, hG, hGF, fun n r hr ↦ ?_⟩
  obtain ⟨t, ht, X, hX, rfl, hst, hXG⟩ := of_le hC hr
  obtain ⟨u, hu, htu, hnu⟩ := hX.exists_long hC ht n
  have hXG' := hXG.mono htu.1
  have hsu := hst.trans (htu.mono hXG) ht hu
  refine ⟨u, hu, X, hX, hX.le hC ht hX hu htu .refl, hsu, hXG', ?_⟩
  exact hh _ u hu G X hG hX hXG' (hGQ u hu hsu _ hnu)

end Fusion
section Properness
open LaverHitting (definable2_predense)

variable {V : Set ZFSet.{u}} [TransitiveModel V]
  {A C D F G K R S X Y s t u v x y k l p q r θ : ZFSet.{u}}

section Decide

variable (hC : Family V C)

/-- A set is predense below a condition if it is predense below all conditions with one more
term. -/
theorem Body.predense_join (hF : Body V C F) (hs : s ∈ finSeqs ZFSet.omega)
    (h : ∀ k ∈ sectionOf F s, IsPredenseBelow (poset hC) D (ZFSet.pair (snoc s k) F)) :
    IsPredenseBelow (poset hC) D (ZFSet.pair s F) := by
  intro r hr
  obtain ⟨t, ht, X, hX, rfl, hst, hXF⟩ := of_le hC hr
  rcases hst.eq_or_first hs ht with rfl | ⟨k, hk, hkF, hkt⟩
  · obtain ⟨k, hk, hkX, -⟩ := hX.exists_large hC hs ZFSet.omega_zero
    have hsk := snoc_mem_finSeqs hs hk
    obtain ⟨a, ha, w, hw, h1, h2⟩ := h k (hXF s hs (fun _ h ↦ h) hkX) _
      (hF.thin_le hC hsk hX (hXF.mono (subset_snoc _ _)))
    exact ⟨a, ha, w, hw, h1.trans (hX.le hC hs hX hsk (.step .refl hs hk hkX) .refl), h2⟩
  · exact h k hkF _ (hF.le hC (snoc_mem_finSeqs hs hk) hX ht
      (hst.of_le (subset_snoc _ _) hkt) hXF)

/-- Predensity passes to stronger conditions with the same stem. -/
theorem hereditary_predense : Hereditary V C fun t F ↦
    IsPredenseBelow (poset hC) D (ZFSet.pair t F) :=
  fun _ ht _ _ hF hG hGF h ↦ predense_mono _ h (hF.thin_le hC ht hG hGF)

include hC in
/-- A condition with the same stem decides whether a set is predense below some stronger
condition. -/
theorem Body.decide_predense (hF : Body V C F) (hs : s ∈ finSeqs ZFSet.omega) (hD : D ∈ V) :
    ∃ G, Body V C G ∧ Thin s G F ∧ (IsPredenseBelow (poset hC) D (ZFSet.pair s G) ∨
      ∀ q, (poset hC).Le q (ZFSet.pair s G) → ¬ IsPredenseBelow (poset hC) D q) := by
  have hd := definable1_isPredenseBelow (poset hC) hD
  rcases hF.pure_decision hC (Q := fun t F ↦ IsPredenseBelow (poset hC) D (ZFSet.pair t F))
    (hd.app (.pair (.var 0) (.var 1))) (hereditary_predense hC)
    (fun t ht F hF h ↦ hF.predense_join hC ht h) hs with ⟨G, hG, hGF, h⟩ | ⟨G, hG, hGF, h⟩
  · exact ⟨G, hG, hGF, .inl h⟩
  · refine ⟨G, hG, hGF, .inr fun q hq ↦ ?_⟩
    obtain ⟨t, ht, X, hX, rfl, hst, hXG⟩ := of_le hC hq
    exact h t ht hst X hX (hXG.trans (hGF.mono hst.1))

/-- If finitely many sets together are dense below a condition, one of them is predense below a
condition with the same stem. -/
theorem Body.exists_colour (hF : Body V C F) (hs : s ∈ finSeqs ZFSet.omega) {ι : Type*} [Finite ι]
    (E : ι → ZFSet.{u}) (hE : ∀ i, E i ∈ V) (hcov : ∀ r, (poset hC).Le r (ZFSet.pair s F) →
      ∃ i, ∃ a ∈ E i, (poset hC).Le a r) :
    ∃ G, Body V C G ∧ Thin s G F ∧ ∃ i, IsPredenseBelow (poset hC) (E i) (ZFSet.pair s G) := by
  let P := poset hC
  have key (U : Set ι) (hU : U.Finite) : ∃ G, Body V C G ∧ Thin s G F ∧
      ((∃ i, IsPredenseBelow P (E i) (ZFSet.pair s G)) ∨
        ∀ i ∈ U, ∀ q, P.Le q (ZFSet.pair s G) → ¬ IsPredenseBelow P (E i) q) := by
    induction U, hU using Set.Finite.induction_on with
    | empty => exact ⟨F, hF, .refl, .inr fun _ h ↦ h.elim⟩
    | @insert i U _ _ ih =>
      obtain ⟨G, hG, hGF, h⟩ := ih
      rcases h with h | h
      · exact ⟨G, hG, hGF, .inl h⟩
      obtain ⟨X, hX, hXG, h'⟩ := hG.decide_predense hC hs (hE i)
      refine ⟨X, hX, hXG.trans hGF, ?_⟩
      rcases h' with h' | h'
      · exact .inl ⟨i, h'⟩
      refine .inr fun j hj q hq ↦ ?_
      rcases hj with rfl | hj
      · exact h' q hq
      · exact h j hj q (hq.trans (hG.thin_le hC hs hX hXG))
  obtain ⟨G, hG, hGF, h⟩ := key Set.univ Set.finite_univ
  rcases h with h | h
  · exact ⟨G, hG, hGF, h⟩
  · obtain ⟨i, a, ha, har⟩ := hcov _ (hF.thin_le hC hs hG hGF)
    exact (h i trivial a har fun w hw ↦ ⟨a, ha, w, hw.mem_left, .refl hw.mem_left, hw⟩).elim

/-- A dense set has a countable subset which is predense below a condition with the same stem. -/
theorem Body.exists_countable (hF : Body V C F) (hs : s ∈ finSeqs ZFSet.omega) (hD : D ∈ V)
    (hd : ∀ r, (poset hC).Le r (ZFSet.pair s F) → ∃ a ∈ D, (poset hC).Le a r) :
    ∃ G, Body V C G ∧ Thin s G F ∧ ∃ E ∈ V, E ⊆ D ∧ IsCountableIn V E ∧
      IsPredenseBelow (poset hC) E (ZFSet.pair s G) := by
  let P := poset hC
  have hBV : bodies V C ∈ V := bodies_mem hC.mem
  have hle := definable_le P
  have hth := definable_thin (N := V)
  have hR0 : Definable2 V (fun t X ↦ ∃ a ∈ D, P.Le (ZFSet.pair t X) a) := by zfdef [hle]
  obtain ⟨G, hG, hGF, h⟩ := hF.fusion hs (S := bodies V C)
    (Q := fun t X ↦ (∃ a ∈ D, P.Le (ZFSet.pair t X) a) ∨
      ∀ Y ∈ bodies V C, Thin t Y X → ¬ ∃ a ∈ D, P.Le (ZFSet.pair t Y) a)
    (by zfdef [hR0, hth]) (fun t ht X Y hX hY hYX h ↦ h.imp
      (fun ⟨a, ha, hl⟩ ↦ ⟨a, ha, (hX.thin_le hC ht hY hYX).trans hl⟩)
      fun h Z hZ hZY ↦ h Z hZ (hZY.trans hYX)) hBV (fun X hX ↦ mem_bodies.mp hX)
    (mem_bodies.mpr hF) fun t ht _ X hX _ ↦ by
      by_cases he : ∃ Y ∈ bodies V C, Thin t Y X ∧ ∃ a ∈ D, P.Le (ZFSet.pair t Y) a
      · obtain ⟨Y, hY, hYX, h⟩ := he
        exact ⟨Y, hY, hYX, .inl h⟩
      · exact ⟨X, hX, .refl, .inr fun Y hY hYX h ↦ he ⟨Y, hY, hYX, h⟩⟩
  refine ⟨G, hG, hGF, ?_⟩
  have hGV := hG.mem
  have hFS : finSeqs ZFSet.omega.{u} ∈ V := finSeqs_mem_of_mem omega_mem
  let I := ZFSet.sep (fun t ↦ ∃ a ∈ D, P.Le (ZFSet.pair t G) a) (finSeqs ZFSet.omega)
  have hI : I ∈ V := sep_mem_of_definable (by zfdef [hle]) hFS
  obtain ⟨f, hf, hff, hfR⟩ := Singular.select_rel hI hD (R := fun t a ↦ P.Le (ZFSet.pair t G) a)
    (by zfdef [hle]) fun t ht ↦ (ZFSet.mem_sep.mp ht).2
  have hfi := isFunction_of_isFunc hff
  have hIc : IsCountableIn V (dom f) := by
    rw [dom_eq_of_isFunc hff]
    exact isCountableIn_of_subset hI hFS ZFSet.sep_subset isCountableIn_finSeqs_omega
  refine ⟨ran f, ran_mem hf, fun a ha ↦ ?_, countable_ran_of_isFunction hf hfi hIc,
    fun r hr ↦ ?_⟩
  · obtain ⟨t, ht⟩ := mem_ran.mp ha
    exact (ZFSet.pair_mem_prod.mp (hff.1 ht)).2
  obtain ⟨a, haD, har⟩ := hd r (hr.trans (hF.thin_le hC hs hG hGF))
  obtain ⟨t, ht, X, hX, rfl, hst, hXG⟩ := of_le hC (har.trans hr)
  obtain ⟨b, hbD, hb⟩ := (h t ht hst).resolve_right fun h ↦ h X (mem_bodies.mpr hX) hXG
    ⟨_, haD, .refl har.mem_left⟩
  have htI : t ∈ I := ZFSet.mem_sep.mpr ⟨ht, b, hbD, hb⟩
  have hp := pair_apply_mem hfi ((dom_eq_of_isFunc hff).symm ▸ htI)
  exact ⟨_, mem_ran.mpr ⟨t, hp⟩, _, har.mem_left, har,
    (hG.thin_le hC ht hX hXG).trans (hfR _ _ hp)⟩

end Decide

section Proper

variable (hC : Family V C)

include hC in
/-- Countably many requirements, each of which can be met inside a submodel, are met densely below
one condition. -/
theorem Body.fusion_model (hK : K ∈ V) (hsK : finSeqs ZFSet.omega ⊆ K) (hF : Body V C F)
    (hs : s ∈ finSeqs ZFSet.omega) (hFK : F ∈ K)
    {Q : ZFSet.{u} → ZFSet.{u} → ZFSet.{u} → Prop} (hQ : Definable3 V Q)
    (hh : ∀ n, Hereditary V C (Q n))
    (hd : ∀ n : ℕ, ∀ t ∈ finSeqs ZFSet.omega, t ∈ K → Reach s F t → ∀ X ∈ K, Body V C X →
      Thin t X F → ∃ Y ∈ K, Body V C Y ∧ Thin t Y X ∧ Q (zfNat n) t Y) :
    ∃ G, Body V C G ∧ Thin s G F ∧ ∀ (n : ℕ) r, (poset hC).Le r (ZFSet.pair s G) →
      ∃ t ∈ finSeqs ZFSet.omega, ∃ X, Body V C X ∧ (poset hC).Le (ZFSet.pair t X) r ∧
        Reach s G t ∧ Thin t X G ∧ Q (zfNat n) t X := by
  refine hF.fusion_dense hC hs hQ hh (S := bodies V C ∩ K) (inter_mem (bodies_mem hC.mem) hK)
    (fun X hX ↦ mem_bodies.mp (ZFSet.mem_inter.mp hX).1)
    (ZFSet.mem_inter.mpr ⟨mem_bodies.mpr hF, hFK⟩) fun n t ht hst X hX hXF ↦ ?_
  obtain ⟨hX, hXK⟩ := ZFSet.mem_inter.mp hX
  obtain ⟨Y, hYK, hY, h⟩ := hd n t ht (hsK ht) hst X hXK (mem_bodies.mp hX) hXF
  exact ⟨Y, ZFSet.mem_inter.mpr ⟨mem_bodies.mpr hY, hYK⟩, h⟩

/-- **Laver forcing relative to a family of coideals is proper.** -/
theorem poset_isProper : IsProperIn V (poset hC) := by
  let P := poset hC
  have hP := P.P_mem
  have hF : finSeqs ZFSet.omega.{u} ∈ V := finSeqs_mem_of_mem omega_mem
  have hB : bodies V C ∈ V := bodies_mem hC.mem
  have hW : powersetIn V P.P ∈ V := powersetIn_mem hP
  have hpre := definable2_predense P
  have hth := definable_thin (N := V)
  have hco := definable1_isCountableIn (M := V)
  obtain ⟨T₁, h₁, hT₁⟩ := code_sections (V := V) (domains := [powersetIn V P.P, bodies V C,
    finSeqs ZFSet.omega]) hB (by simp [hB, hF, hW]) (R := fun ν ↦ Thin (ν 3) (ν 0) (ν 2) ∧
      ∃ E ∈ powersetIn V P.P, E ⊆ ν 1 ∧ IsCountableIn V E ∧
        IsPredenseBelow P E (ZFSet.pair (ν 3) (ν 0)))
    (by zfdef [hpre, hco, hth])
  obtain ⟨T₂, h₂, hT₂⟩ := code_sections (V := V) (domains := [powersetIn V P.P, bodies V C,
    finSeqs ZFSet.omega]) hW (by simp [hB, hF, hW]) (R := fun ν ↦ ν 0 ⊆ ν 1 ∧
      IsCountableIn V (ν 0) ∧ IsPredenseBelow P (ν 0) (ZFSet.pair (ν 3) (ν 2)))
    (by zfdef [hpre, hco])
  refine FilterMiller.isProperIn_of_param (pair_mem hF (pair_mem h₁ h₂))
    fun θ K hm hPK _ hcK x hx hxK ↦ ?_
  obtain ⟨hcK, hK⟩ := elemSubmodel_pair_proj_mem hm.mem hm.regular hm.elem.2.2 hcK
  obtain ⟨n₁, n₂⟩ := elemSubmodel_pair_proj_mem hm.mem hm.regular hm.elem.2.2 hK
  have hsK : finSeqs ZFSet.omega ⊆ K := elemSubmodel_countable_subset hm.mem hm.regular
    hm.omega hm.elem.2.2 hcK isCountableIn_finSeqs_omega
  have hKV := hm.elem.1
  obtain ⟨s, hs, A, hA, rfl⟩ := (mem_poset hC).mp hx
  obtain ⟨-, hAK⟩ := elemSubmodel_pair_proj_mem hm.mem hm.regular hm.elem.2.2 hxK
  obtain ⟨e, he, hen⟩ := hasSurjectionIn_of_hasInjectionIn hKV omega_mem hxK hm.elem.2.1
  let Good (D : ZFSet.{u}) := D ⊆ P.P ∧ ∀ x ∈ P.P, ∃ y ∈ D, P.Le y x
  let R (n t X : ZFSet.{u}) := ∀ D ∈ K, ZFSet.pair n D ∈ e → Good D →
    IsPredenseBelow P (D ∩ K) (ZFSet.pair t X)
  have hle := definable_le P
  have hint : Definable3 V (fun D t X ↦ IsPredenseBelow P (D ∩ K) (ZFSet.pair t X)) := by
    have : Definable2 V (fun D q ↦ ∀ r ∈ P.P, P.Le r q →
        ∃ a ∈ D, a ∈ K ∧ ∃ w ∈ P.P, P.Le w r ∧ P.Le w a) := by zfdef [hle]
    have h2 : Definable2 V (fun D q ↦ IsPredenseBelow P (D ∩ K) q) := this.of_iff fun ρ _ ↦
      ⟨fun h r hr ↦ let ⟨a, h1, h2, h3⟩ := h r hr.mem_left hr
        ⟨a, ZFSet.mem_inter.mpr ⟨h1, h2⟩, h3⟩, fun h r _ hr ↦ let ⟨a, h1, h3⟩ := h r hr
          ⟨a, (ZFSet.mem_inter.mp h1).1, (ZFSet.mem_inter.mp h1).2, h3⟩⟩
    zfdef [h2]
  have hR : Definable3 V R := by unfold R Good; zfdef [hint, hle]
  obtain ⟨G, hG, hGA, hall⟩ := hA.fusion_model hC hKV hsK hs hAK hR
    (fun n t ht X Y hX hY hYX h D hD hn hg ↦
      predense_mono _ (h D hD hn hg) (hX.thin_le hC ht hY hYX)) fun n t ht htK _ X hXK hX _ ↦ by
      by_cases hex : ∃ D ∈ K, ZFSet.pair (zfNat n) D ∈ e ∧ Good D
      · obtain ⟨D, hD, hnD, hDP, hDd⟩ := hex
        have hDV := hm.trans hD
        have hDW : D ∈ powersetIn V P.P := (mem_powersetIn hP).mpr ⟨hDV, hDP⟩
        obtain ⟨Y, hYK, hY⟩ := hm.pick (hT₁ θ K hm n₁ [D, X, t] (.cons ⟨hD, hDW⟩
          (.cons ⟨hXK, mem_bodies.mpr hX⟩ (.cons ⟨htK, ht⟩ .nil)))) (by
            obtain ⟨Y, hY, hYX, E, hE, hED, hEc, hEp⟩ := hX.exists_countable hC ht hDV
              fun r hr ↦ hDd r hr.mem_left
            exact ⟨Y, ZFSet.mem_sep.mpr ⟨mem_bodies.mpr hY, hYX, E, (mem_powersetIn hP).mpr
              ⟨hE, fun _ h ↦ hDP (hED h)⟩, hED, hEc, hEp⟩⟩)
        obtain ⟨hYB, hYX, hE⟩ := ZFSet.mem_sep.mp hY
        obtain ⟨E, hEK, hE⟩ := hm.pick (hT₂ θ K hm n₂ [D, Y, t] (.cons ⟨hD, hDW⟩
          (.cons ⟨hYK, hYB⟩ (.cons ⟨htK, ht⟩ .nil)))) (by
            obtain ⟨E, hE, h'⟩ := hE
            exact ⟨E, ZFSet.mem_sep.mpr ⟨hE, h'⟩⟩)
        obtain ⟨-, hED, hEc, hEp⟩ := ZFSet.mem_sep.mp hE
        have hEK' := elemSubmodel_countable_subset hm.mem hm.regular hm.omega hm.elem.2.2 hEK hEc
        refine ⟨Y, hYK, mem_bodies.mp hYB, hYX, fun D' _ hnD' _ r hr ↦ ?_⟩
        obtain rfl := (isFunction_of_isFunc hen.1).2 _ _ _ hnD hnD'
        obtain ⟨a, ha, h'⟩ := hEp r hr
        exact ⟨a, ZFSet.mem_inter.mpr ⟨hED ha, hEK' ha⟩, h'⟩
      · exact ⟨X, hXK, hX, .refl, fun D hD hn hg ↦ (hex ⟨D, hD, hn, hg⟩).elim⟩
  refine ⟨_, hG.mem_P hC hs, hA.thin_le hC hs hG hGA, hG.mem_P hC hs, fun D hD hDP hDd r hr ↦ ?_⟩
  obtain ⟨n, hn, hnD⟩ := hen.2 D hD
  obtain ⟨n, rfl⟩ := mem_omega_iff.mp hn
  obtain ⟨t, -, X, -, hXr, -, -, hXR⟩ := hall n r hr
  obtain ⟨a, ha, w, hw, hwX, hwa⟩ := hXR D hD hnD ⟨hDP, hDd⟩ _ (.refl hXr.mem_left)
  exact ⟨a, ha, w, hw, hwX.trans hXr, hwa⟩

end Proper

end Properness
section Filter

variable {N : Set ZFSet.{u}} [TransitiveModel N] {G : Set ZFSet.{u}}
  {C D F J X Y Z s t v n k p q g : ZFSet.{u}} {hC : Family N C}

/-- The union of the stems of the conditions in `G`. -/
noncomputable def real (G : Set ZFSet.{u}) : ZFSet.{u} :=
  ZFSet.sep (fun x ↦ ∃ s F, ZFSet.pair s F ∈ G ∧ x ∈ s) (ZFSet.prod ZFSet.omega ZFSet.omega)

/-- The members of the generic real. -/
theorem mem_real (hG : IsGeneric (poset hC) G) {x : ZFSet.{u}} :
    x ∈ real G ↔ ∃ s F, ZFSet.pair s F ∈ G ∧ x ∈ s := by
  refine ZFSet.mem_sep.trans (and_iff_right_of_imp ?_)
  rintro ⟨s, F, h, hx⟩
  obtain ⟨t, ht, X, -, he⟩ := (mem_poset hC).mp (hG.subset h)
  obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp he
  obtain ⟨a, ha, b, hb, rfl⟩ := ZFSet.mem_prod.mp ((finSeqs_isFunc_dom ht).1 hx)
  exact ZFSet.pair_mem_prod.mpr ⟨(isOrdinal_omega.isTransitive _ (finSeqs_dom_mem_omega ht)) ha, hb⟩

/-- The components of a condition in the filter. -/
theorem parts_of_mem (hG : IsGeneric (poset hC) G) (h : ZFSet.pair s F ∈ G) :
    s ∈ finSeqs ZFSet.omega ∧ Body N C F := by
  obtain ⟨t, ht, X, hX, he⟩ := (mem_poset hC).mp (hG.subset h)
  obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp he
  exact ⟨ht, hX⟩

/-- The filter contains conditions with arbitrarily long stems below each of its members. -/
theorem exists_long_mem (hG : IsGeneric (poset hC) G) (h : ZFSet.pair s F ∈ G)
    (hn : n ∈ ZFSet.omega) :
    ∃ t X, ZFSet.pair t X ∈ G ∧ n ∈ dom t ∧ Reach s F t ∧ Thin t X F := by
  have hFS : finSeqs ZFSet.omega.{u} ∈ N := finSeqs_mem_of_mem omega_mem
  have hB : bodies N C ∈ N := bodies_mem hC.mem
  obtain ⟨m, rfl⟩ := mem_omega_iff.mp hn
  have hmN : zfNat.{u} m ∈ N := trans omega_mem hn
  obtain ⟨q, hq, ⟨t, ht, X, hX, rfl, hnt⟩, -⟩ := hG.meets_definable_denseBelow hG.one_mem
    (Q := fun q ↦ ∃ t ∈ finSeqs ZFSet.omega, ∃ X ∈ bodies N C, q = ZFSet.pair t X ∧
      zfNat m ∈ dom t) (by zfdef) fun q hq _ ↦ by
      obtain ⟨s, hs, F, hF, rfl⟩ := (mem_poset hC).mp hq
      obtain ⟨t, ht, hst, hmt⟩ := hF.exists_long hC hs m
      exact ⟨_, hF.mem_P hC ht, hF.le hC hs hF ht hst .refl, t, ht, F, mem_bodies.mpr hF, rfl, hmt⟩
  obtain ⟨r, hr, h1, h2⟩ := hG.directed h hq
  obtain ⟨v, hv, Y, hY, rfl, hsv, hYF⟩ := of_le hC h1
  obtain ⟨v', hv', Y', hY', he, htv, -⟩ := of_le hC h2
  obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp he
  exact ⟨v, Y, hr, finSeqs_subset_dom_of_subset htv.1 hnt, hsv, hYF⟩

/-- The filter contains a condition. -/
theorem exists_mem (hG : IsGeneric (poset hC) G) : ∃ s F, ZFSet.pair s F ∈ G :=
  ⟨_, _, hG.one_mem⟩

/-- The generic real is a function on the natural numbers. -/
theorem isFunc_real (hG : IsGeneric (poset hC) G) :
    ZFSet.IsFunc ZFSet.omega ZFSet.omega (real G) := by
  refine ⟨ZFSet.sep_subset, fun n hn ↦ ?_⟩
  obtain ⟨s, F, h⟩ := exists_mem hG
  obtain ⟨t, X, ht, hnt, -, -⟩ := exists_long_mem hG h hn
  obtain ⟨k, hk⟩ := mem_dom.mp hnt
  refine ⟨k, (mem_real hG).mpr ⟨t, X, ht, hk⟩, fun l hl ↦ ?_⟩
  obtain ⟨u, Y, hu, hl⟩ := (mem_real hG).mp hl
  obtain ⟨r, -, h1, h2⟩ := hG.directed ht hu
  obtain ⟨v, hv, Z, -, rfl, h1, -⟩ := of_le hC h1
  obtain ⟨v', -, Z', -, he, h2, -⟩ := of_le hC h2
  obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp he
  exact (finSeqs_isFunction hv).2 _ _ _ (h2.1 hl) (h1.1 hk)

/-- The stems of the conditions in the filter are initial segments of the generic real. -/
theorem restrict_real (hG : IsGeneric (poset hC) G) (h : ZFSet.pair s F ∈ G) (hn : n ∈ dom s) :
    restrict (real G) n = restrict s n ∧ apply (real G) n = apply s n := by
  obtain ⟨hs, -⟩ := parts_of_mem hG h
  have hsub : s ⊆ real G := fun x hx ↦ (mem_real hG).mpr ⟨s, F, h, hx⟩
  have hrf := isFunction_of_isFunc (isFunc_real hG)
  have hsf := finSeqs_isFunction hs
  refine ⟨ZFSet.ext fun x ↦ ?_, apply_eq_of_mem hrf (hsub (pair_apply_mem hsf hn))⟩
  constructor
  · intro hx
    obtain ⟨hx, a, ha, b, rfl⟩ := mem_restrict.mp hx
    have had : a ∈ dom s := (isOrdinal_omega.mem
      (finSeqs_dom_mem_omega hs)).isTransitive _ hn ha
    have := pair_apply_mem hsf had
    rw [hrf.2 _ _ _ hx (hsub this)]
    exact pair_mem_restrict.mpr ⟨this, ha⟩
  · intro hx
    obtain ⟨hx, a, ha, b, rfl⟩ := mem_restrict.mp hx
    exact pair_mem_restrict.mpr ⟨hsub hx, ha⟩

/-- If a set of the ground model meets the members of each coideal in members, almost all values
of the generic real are permitted by it. -/
theorem real_follows (hG : IsGeneric (poset hC) G) (hD : D ∈ N)
    (h : ∀ t ∈ finSeqs ZFSet.omega, ∀ A ∈ sectionOf C t, A ∩ sectionOf D t ∈ sectionOf C t) :
    ∃ m ∈ ZFSet.omega, ∀ n ∈ ZFSet.omega, m ⊆ n →
      apply (real G) n ∈ sectionOf D (restrict (real G) n) := by
  have hFS : finSeqs ZFSet.omega.{u} ∈ N := finSeqs_mem_of_mem omega_mem
  have hB : bodies N C ∈ N := bodies_mem hC.mem
  have hDt : Definable1 N (fun X ↦ ∀ t ∈ finSeqs ZFSet.omega, sectionOf X t ⊆ sectionOf D t) := by
    zfdef [DefTerm.sectionOf (N := N) (.var 1) (.var 0), DefTerm.sectionOf (N :=
      N) (.const hD) (.var 0)]
  obtain ⟨q, hq, ⟨s, hs, X, hX, rfl, hXD⟩, -⟩ := hG.meets_definable_denseBelow hG.one_mem
    (Q := fun q ↦ ∃ t ∈ finSeqs ZFSet.omega, ∃ X ∈ bodies N C, q = ZFSet.pair t X ∧
      ∀ t ∈ finSeqs ZFSet.omega, sectionOf X t ⊆ sectionOf D t) (by zfdef [hDt]) fun q hq _ ↦ by
      obtain ⟨s, hs, F, hF, rfl⟩ := (mem_poset hC).mp hq
      have hsec {t} : sectionOf (F ∩ D) t = sectionOf F t ∩ sectionOf D t := ZFSet.ext fun k ↦ by
        rw [mem_sectionOf, ZFSet.mem_inter, ZFSet.mem_inter, mem_sectionOf, mem_sectionOf]
      have hY : Body N C (F ∩ D) := ⟨inter_mem hF.mem hD,
        fun _ hx ↦ hF.sub (ZFSet.mem_inter.mp hx).1, fun t ht ↦ hsec ▸ h t ht _ (hF.part t ht)⟩
      refine ⟨_, hY.mem_P hC hs, hF.thin_le hC hs hY fun t _ _ k hk ↦ ?_, s, hs, _,
        mem_bodies.mpr hY, rfl, fun t _ k hk ↦ ?_⟩ <;> rw [hsec] at hk
      · exact (ZFSet.mem_inter.mp hk).1
      · exact (ZFSet.mem_inter.mp hk).2
  refine ⟨dom s, finSeqs_dom_mem_omega hs, fun n hn hsn ↦ ?_⟩
  obtain ⟨t, Y, ht, hnt, hst, -⟩ := exists_long_mem hG hq hn
  obtain ⟨htF, -⟩ := parts_of_mem hG ht
  obtain ⟨h1, h2⟩ := restrict_real hG ht hnt
  rw [h1, h2]
  have hnd := (isOrdinal_omega.mem (finSeqs_dom_mem_omega htF)).isTransitive _ hnt
  have hr := restrict_mem_finSeqs htF hnd hn
  refine hXD _ hr (hst.2 _ hr _ (finSeqs_apply_mem_omega htF hnt) (fun x hx ↦ ?_) ?_)
  · obtain ⟨a, ha, b, hb, rfl⟩ := ZFSet.mem_prod.mp ((finSeqs_isFunc_dom hs).1 hx)
    exact pair_mem_restrict.mpr ⟨hst.1 hx, hsn ha⟩
  · rw [← restrict_succ_eq_snoc htF hnt]
    exact fun x hx ↦ (mem_restrict.mp hx).1

end Filter

section Extension

variable (M : CTM.{u}) {C J o v : ZFSet.{u}} {hC : Family M.carrier C} {G : Set ZFSet.{u}}

/-- The generic real belongs to the extension. -/
theorem real_mem (hG : IsGeneric (poset hC) G) :
    real G ∈ (M.extend (poset hC) hG).carrier := by
  have : TransitiveModel (genericExtension M.carrier (poset hC).P G) := (M.extend _ hG).model
  have hGs := genericSet_mem_genericExtension (poset hC) hG.toIsFilter
  have hFS : finSeqs ZFSet.omega.{u} ∈ genericExtension M.carrier (poset hC).P G :=
    finSeqs_mem_of_mem omega_mem
  have hB := subset_genericExtension (poset hC) hG.one_mem (bodies_mem hC.mem)
  have he : real G = ZFSet.sep (fun x ↦ ∃ p ∈ genericSet (poset hC) G,
      ∃ s ∈ finSeqs ZFSet.omega, ∃ F ∈ bodies M.carrier C,
        p = ZFSet.pair s F ∧ x ∈ s) (ZFSet.prod ZFSet.omega ZFSet.omega) := by
    ext x
    rw [real, ZFSet.mem_sep, ZFSet.mem_sep]
    refine and_congr_right fun _ ↦ ⟨fun ⟨s, F, h, hx⟩ ↦ ?_, fun ⟨p, hp, s, _, F, _, he, hx⟩ ↦
      ⟨s, F, he ▸ (mem_genericSet hG.subset).mp hp, hx⟩⟩
    have hp := (mem_genericSet hG.subset).mpr h
    exact ⟨_, hp, s, (parts_of_mem hG h).1, F, mem_bodies.mpr (parts_of_mem hG h).2, rfl, hx⟩
  rw [he]
  exact sep_mem_of_definable (M := genericExtension M.carrier (poset hC).P G) (by zfdef)
    (prod_mem omega_mem omega_mem)

/-- The poset satisfies the isomorphism condition. -/
theorem poset_isPicIn {V : Set ZFSet.{u}} [TransitiveModel V] {C : ZFSet.{u}} (hC : Family V C) :
    IsPicIn V (poset hC) := by
  have h1 : aleph1In V ∈ V := aleph1In_mem
  have hr : IsRegularCardinalIn V (aleph1In V) := isRegularCardinalIn_aleph1In
  have hw := omega_mem_heredCardLtIn h1 hr.1 omega_mem_aleph1In
  have hF := finSeqs_mem_heredCardLtIn h1 hr omega_mem_aleph1In hw
  refine isPicIn_of_countable (poset_isProper hC) fun p hp ↦ ?_
  obtain ⟨s, hs, F, hF', rfl⟩ := (mem_poset hC).mp hp
  exact pair_mem_heredCardLtIn h1 hr omega_mem_aleph1In (heredCardLtIn_isTransitive h1 hr.1 _ hF hs)
    (subset_mem_heredCardLtIn_of_mem h1 hr.1 hF'.mem
      (prod_mem_heredCardLtIn h1 hr omega_mem_aleph1In hF hw) hF'.sub)

end Extension

end
end Tree

/-- An enumeration of the alphabet. No injectivity is required. -/
@[expose] public def Enumeration (V : Set ZFSet.{u}) [TransitiveModel V] (E : ZFSet.{u}) : Prop :=
  E ∈ V ∧ IsSurjection ZFSet.omega (letters V) E

public theorem exists_enumeration : ∃ E, Enumeration V E := by
  obtain ⟨e,he⟩ := positive_nonempty (positive_top (V := V))
  exact hasSurjectionIn_of_hasInjectionIn letters_mem omega_mem he letters_countable

/-- The image of a set of successors in the alphabet. -/
@[expose] public noncomputable def decode (V : Set ZFSet.{u}) [TransitiveModel V]
    (E A : ZFSet.{u}) :=
  ZFSet.sep (fun e ↦ ∃ k ∈ A, e = apply E k) (letters V)

/-- The coideal on the natural numbers obtained by coding the alphabet. -/
@[expose] public noncomputable def successors (V : Set ZFSet.{u}) [TransitiveModel V]
    (E : ZFSet.{u}) :=
  ZFSet.sep (fun A ↦ ∃ B ∈ powersetIn V (letters V), Positive V B ∧
    (∀ e ∈ letters V, e ∈ B ↔ ∃ k ∈ A, e = apply E k)) (powersetIn V ZFSet.omega)

variable {E : ZFSet.{u}}

private theorem decode_mem (he : Enumeration V E) (ha : A ∈ V) : decode V E A ∈ V := by
  have hE := he.1
  exact sep_mem_of_definable (by zfdef) letters_mem

private theorem successors_mem (he : Enumeration V E) : successors V E ∈ V := by
  have hE := he.1
  have hL := letters_mem (V := V)
  have hP := powersetIn_mem hL
  exact sep_mem_of_definable (by zfdef [positive_def (V := V)]) (powersetIn_mem omega_mem)

private theorem mem_successors (he : Enumeration V E) :
    A ∈ successors V E ↔ A ∈ V ∧ A ⊆ ZFSet.omega ∧ Positive V (decode V E A) := by
  constructor
  · intro h
    obtain ⟨ha,B,hb,hp,h⟩ := ZFSet.mem_sep.mp h
    obtain ⟨ha,hs⟩ := (mem_powersetIn omega_mem).mp ha
    have hb' := ((mem_powersetIn letters_mem).mp hb).2
    have heq : B = decode V E A := ZFSet.ext fun e ↦ by
      rw [decode,ZFSet.mem_sep]
      exact ⟨fun he ↦ ⟨hb' he,(h e (hb' he)).mp he⟩,fun ⟨he,hm⟩ ↦ (h e he).mpr hm⟩
    exact ⟨ha,hs,heq ▸ hp⟩
  rintro ⟨ha,hs,h⟩
  exact ZFSet.mem_sep.mpr ⟨(mem_powersetIn omega_mem).mpr ⟨ha,hs⟩,_,
    (mem_powersetIn letters_mem).mpr ⟨decode_mem he ha,ZFSet.sep_subset⟩,h,fun _ hx ↦
      ZFSet.mem_sep.trans (and_iff_right hx)⟩

public theorem Positive.mono (h : Positive V A) (hs : A ⊆ B) : Positive V B := by
  obtain ⟨F,hF,hfc,hw⟩ := h
  refine ⟨F,hF,hfc,fun X hX hn U hU hl hf hx ↦ ?_⟩
  obtain ⟨e,he,h⟩ := hw _ hX hn _ hU hl hf hx
  exact ⟨e,hs he,h⟩

/-- The coideal of §3 gives the splitting family needed for pure decision. -/
public theorem splitting (he : Enumeration V E) : Tree.Splitting V (successors V E) where
  trans_mem h := trans (successors_mem he) h
  inf A h := by
    obtain ⟨-,hs,h⟩ := (mem_successors he).mp h
    refine ⟨hs,fun n hn ↦ ?_⟩
    by_contra! ht
    obtain ⟨n,rfl⟩ := mem_omega_iff.mp hn
    apply h.infinite ZFSet.sep_subset
    refine ((finite_of_mem_omega (zfNat_mem_omega (n+1))).image (apply E)).subset fun e he' ↦ ?_
    obtain ⟨-,k,hk,hke⟩ := ZFSet.mem_sep.mp he'
    obtain ⟨k,rfl⟩ := mem_omega_iff.mp (hs hk)
    have := mt zfNat_mem_iff.mpr (ht _ hk)
    exact ⟨_,zfNat_mem_iff.mpr (Nat.lt_succ_of_le (not_lt.mp this)),hke.symm⟩
  top := by
    refine (mem_successors he).mpr ⟨omega_mem,subset_rfl,positive_top.mono ?_⟩
    intro e he'
    obtain ⟨k,hk,hke⟩ := he.2.2 e he'
    exact ZFSet.mem_sep.mpr ⟨he',k,hk,(pair_mem_iff_eq_apply he.2.1 hk).mp hke⟩
  split A h B hb := by
    obtain ⟨ha,hs,h⟩ := (mem_successors he).mp h
    have hd : decode V E A ⊆ decode V E (A ∩ B) ∪ decode V E (A \ B) := by
      intro e he'
      obtain ⟨he',k,hk,hke⟩ := ZFSet.mem_sep.mp he'
      by_cases hkb : k ∈ B
      · exact ZFSet.mem_union.mpr (.inl (ZFSet.mem_sep.mpr
          ⟨he',k,ZFSet.mem_inter.mpr ⟨hk,hkb⟩,hke⟩))
      exact ZFSet.mem_union.mpr (.inr (ZFSet.mem_sep.mpr
        ⟨he',k,ZFSet.mem_sdiff.mpr ⟨hk,hkb⟩,hke⟩))
    rcases positive_union (h.mono hd) (decode_mem he (inter_mem ha hb)) with hi | hi
    · exact .inl ((mem_successors he).mpr ⟨inter_mem ha hb,
        fun _ h ↦ hs (ZFSet.mem_inter.mp h).1,hi⟩)
    exact .inr ((mem_successors he).mpr ⟨sdiff_mem ha hb,
      fun _ h ↦ hs (ZFSet.mem_sdiff.mp h).1,hi⟩)

/-- The same positivity test at every vertex. -/
@[expose] public noncomputable def family (V : Set ZFSet.{u}) [TransitiveModel V] (E : ZFSet.{u}) :=
  ZFSet.prod (finSeqs ZFSet.omega) (successors V E)

private theorem family_section {s : ZFSet.{u}} (hs : s ∈ finSeqs ZFSet.omega) :
    sectionOf (family V E) s = successors V E := ZFSet.ext fun _ ↦
  mem_sectionOf.trans (ZFSet.pair_mem_prod.trans (and_iff_right hs))

public theorem family_valid (he : Enumeration V E) : Tree.Family V (family V E) :=
  ⟨prod_mem (finSeqs_mem_of_mem omega_mem) (successors_mem he),
    fun _ hs ↦ by rw [family_section hs]; exact splitting he⟩

/-- Laver forcing for the family of positive sets of finite letters. -/
@[expose] public noncomputable def poset (he : Enumeration V E) : ForcingPoset V :=
  Tree.poset (family_valid he)

/-- This forcing is proper and satisfies the isomorphism condition. -/
public theorem poset_pic (he : Enumeration V E) : IsPicIn V (poset he) :=
  Tree.poset_isPicIn (family_valid he)


/-- The sequence of letters along a generic branch. -/
@[expose] public noncomputable def letter (E : ZFSet.{u}) (G : Set ZFSet.{u}) (n : ℕ) :=
  apply E (apply (Tree.real G) (zfNat n))

private theorem letter_mem (he : Enumeration V E) (hg : IsGeneric (poset he) G) (n : ℕ) :
    letter E G n ∈ letters V :=
  apply_mem_codomain he.2.1 (apply_mem_codomain (Tree.isFunc_real hg) (zfNat_mem_omega n))

/-- Every old rule on vertices requiring that one real be included and a lower
neighbourhood of all reals be respected holds eventually along the generic branch. -/
public theorem follows (he : Enumeration V E) (hg : IsGeneric (poset he) G)
    {R : ZFSet.{u} → ZFSet.{u} → Prop} (hR : Definable2 V R)
    (h : ∀ t ∈ finSeqs ZFSet.omega, ∃ x ∈ reals V, ∃ U ∈ powersetIn V strings,
      Lower U ∧ Covers U (reals V) ∧ ∀ e ∈ letters V, (∃ s ∈ e, Fits x s) → e ⊆ U → R t e) :
    ∀ᶠ n : ℕ in atTop, R (restrict (Tree.real G) (zfNat n)) (letter E G n) := by
  have hS := finSeqs_mem_of_mem (omega_mem (M := V))
  have hE := he.1
  let D := ZFSet.sep (fun z ↦ ∃ t ∈ finSeqs ZFSet.omega, ∃ k ∈ ZFSet.omega,
    z = ZFSet.pair t k ∧ R t (apply E k)) (ZFSet.prod (finSeqs ZFSet.omega) ZFSet.omega)
  have hd : D ∈ V := sep_mem_of_definable (by zfdef [hR]) (prod_mem hS omega_mem)
  obtain ⟨m,hm,hm'⟩ := Tree.real_follows hg hd fun t ht A hA ↦ by
    rw [family_section ht] at hA ⊢
    obtain ⟨ha,hs,hp⟩ := (mem_successors he).mp hA
    obtain ⟨x,hx,U,hU,hl,hc,hr⟩ := h t ht
    refine (mem_successors he).mpr ⟨inter_mem ha (sectionOf_mem hd (trans hS ht)),
      fun _ h ↦ hs (ZFSet.mem_inter.mp h).1,(hp.shrink hx hU hl hc).mono ?_⟩
    intro e he'
    obtain ⟨he',hx,hu⟩ := ZFSet.mem_sep.mp he'
    obtain ⟨he',k,hk,rfl⟩ := ZFSet.mem_sep.mp he'
    have hkD : k ∈ sectionOf D t := mem_sectionOf.mpr
      (ZFSet.mem_sep.mpr ⟨ZFSet.pair_mem_prod.mpr ⟨ht,hs hk⟩,t,ht,k,hs hk,rfl,
        hr _ he' hx hu⟩)
    exact ZFSet.mem_sep.mpr ⟨he',k,ZFSet.mem_inter.mpr ⟨hk,hkD⟩,rfl⟩
  obtain ⟨m,rfl⟩ := mem_omega_iff.mp hm
  refine eventually_atTop.mpr ⟨m,fun n hn ↦ ?_⟩
  obtain ⟨-,t,-,k,-,heq,hr⟩ := ZFSet.mem_sep.mp (mem_sectionOf.mp
    (hm' _ (zfNat_mem_omega n) (zfNat_subset_iff.mpr hn)))
  obtain ⟨rfl,rfl⟩ := ZFSet.pair_inj.mp heq
  exact hr

private theorem generic_cover (he : Enumeration V E) (hg : IsGeneric (poset he) G)
    {x : ZFSet.{u}} (hx : x ∈ reals V) :
    ∀ᶠ n : ℕ in atTop, ∃ s ∈ letter E G n, Fits x s := by
  have hxV := trans reals_mem hx
  refine follows he hg (R := fun _ e ↦ ∃ s ∈ e, Fits x s) (by unfold Fits; zfdef)
    fun _ _ ↦ ⟨x,hx,_,(mem_powersetIn strings_mem).mpr ⟨strings_mem,subset_rfl⟩,
      fun _ _ _ h _ _ ↦ h,?_,fun _ _ h _ ↦ h⟩
  intro y hy
  obtain ⟨t,ht,-,hf,-⟩ := long_prefix hy ZFSet.omega_zero
  exact ⟨_,ht,hf⟩

private theorem generic_lengths (he : Enumeration V E) (hg : IsGeneric (poset he) G)
    {n : ZFSet.{u}} (hn : n ∈ ZFSet.omega) :
    ∀ᶠ i : ℕ in atTop, ∀ t ∈ letter E G i, n ∈ dom t := by
  have hnV := trans (omega_mem (M := V)) hn
  obtain ⟨x,hx⟩ := has_real (V := V)
  let U := ZFSet.sep (fun t ↦ n ∈ dom t) strings
  have hu : U ∈ powersetIn V strings :=
    (mem_powersetIn strings_mem).mpr ⟨sep_mem_of_definable (by zfdef) strings_mem,ZFSet.sep_subset⟩
  refine follows he hg (R := fun _ e ↦ ∀ t ∈ e, n ∈ dom t) (by zfdef)
    fun _ _ ↦ ⟨x,hx,U,hu,fun _ hs _ ht hd _ ↦ ZFSet.mem_sep.mpr
      ⟨ht,hd (ZFSet.mem_sep.mp hs).2⟩,?_,fun _ _ _ hs _ ht ↦ (ZFSet.mem_sep.mp (hs ht)).2⟩
  intro y hy
  obtain ⟨t,ht,hd,hf,-⟩ := long_prefix hy hn
  exact ⟨_,ZFSet.mem_sep.mpr ⟨ht,hd⟩,hf⟩

/-- Every countable family of nondecreasing reals in the model has a common
eventual bound in the same model. -/
private theorem countable_above (hy : Y ∈ V) (hs : Y ⊆ reals V) (hc : IsCountableIn V Y) :
    ∃ a ∈ omegaFunsIn V, ∀ y ∈ Y, EventuallyLe y a := by
  rcases (isCountableIn_iff_empty_or_surj hy).mp hc with he | ⟨g,hg,hgf,hgo⟩
  · obtain ⟨z,hz⟩ := Scale.exists_mem_omegaFunsIn (N := V)
    exact ⟨z,hz,fun y h ↦ (ZFSet.notMem_empty y (he ▸ h)).elim⟩
  let R (n b : ZFSet.{u}) := ∀ i ∈ insert n n, apply (apply g i) n ⊆ b
  have hr : Definable2 V R := by unfold R; zfdef
  obtain ⟨a,ha,haf,hb⟩ := exists_selector_of_definable omega_mem omega_mem hr fun n hn ↦ by
    obtain ⟨n,rfl⟩ := mem_omega_iff.mp hn
    refine finite_bound (finite_of_mem_omega (zfNat_mem_omega (n+1)))
      (fun i ↦ apply (apply g i) (zfNat n)) fun i hi ↦ ?_
    have hiω := isOrdinal_omega.isTransitive _ (zfNat_mem_omega (n+1)) hi
    have hy := ZFSet.sep_subset (hs (apply_mem_codomain hgf hiω))
    exact apply_mem_codomain (mem_omegaFunsIn.mp hy).2 hn
  refine ⟨a,mem_omegaFunsIn.mpr ⟨ha,haf⟩,fun y hm ↦ ?_⟩
  obtain ⟨i,hi,hi'⟩ := hgo _ hm
  rw [(pair_mem_iff_eq_apply hgf hi).mp hi']
  refine ⟨i,hi,fun n hn hin ↦ hb n hn i ?_⟩
  obtain ⟨i,rfl⟩ := mem_omega_iff.mp hi
  obtain ⟨n,rfl⟩ := mem_omega_iff.mp hn
  exact zfNat_mem_iff.mpr (Nat.lt_succ_of_le (zfNat_subset_iff.mp hin))

/-- Strings in `T` lie below arbitrarily long prefixes of `x`. -/
@[expose] public def Approaches (T x : ZFSet.{u}) : Prop :=
  ∀ k ∈ ZFSet.omega, ∃ t ∈ T, k ⊆ dom t ∧ ∀ j ∈ k, apply t j ⊆ apply x j

/-- The part of countable compact closure used in the prediction argument.
One countable family `Y` of reals suffices for the string sets at every node.
Whenever a subset of the string set is bounded on longer and longer prefixes,
some member of the family suffices as a bound on arbitrarily long prefixes. -/
@[expose] public def Controls (V : Set ZFSet.{u}) [TransitiveModel V] (Z Y : ZFSet.{u}) : Prop :=
  ∀ s ∈ finSeqs ZFSet.omega, ∀ T ∈ powersetIn V strings, T ⊆ apply Z s →
    (∃ x ∈ reals V, Approaches T x) → ∃ y ∈ Y, Approaches T y

private def passes (a q i t : ZFSet.{u}) : Prop :=
  ∃ r ∈ ZFSet.omega, i ⊆ r ∧ ∀ j ∈ ZFSet.omega, r ⊆ j → j ⊆ apply q r →
    j ∈ dom t ∧ apply t j ⊆ apply a j

private theorem lower_avoid (hT : T ∈ V) (ha : ∀ x ∈ reals V, ¬ Approaches T x) :
    ∃ U ∈ powersetIn V strings, Lower U ∧ Covers U (reals V) ∧ ∀ t ∈ U, t ∉ T := by
  let U := ZFSet.sep (fun s ↦ ∀ t ∈ T, dom s ⊆ dom t → ¬ Fits t s) strings
  have hU : U ∈ V := sep_mem_of_definable (by unfold Fits; zfdef) strings_mem
  refine ⟨U,(mem_powersetIn strings_mem).mpr ⟨hU,ZFSet.sep_subset⟩,?_,?_,?_⟩
  · intro s hs t ht hd hfit
    exact ZFSet.mem_sep.mpr ⟨ht,fun z hz htz hzt ↦ (ZFSet.mem_sep.mp hs).2 z hz
      (hd.trans htz) fun i hi ↦ (hzt i (hd hi)).trans (hfit i hi)⟩
  · intro x hx
    by_contra h
    apply ha x hx
    intro k hk
    obtain ⟨s,hs,hk',hxs,hsx⟩ := long_prefix hx hk
    have hn : ¬ ∀ t ∈ T, dom s ⊆ dom t → ¬ Fits t s := fun ha ↦
      h ⟨s,ZFSet.mem_sep.mpr ⟨hs,ha⟩,hxs⟩
    push Not at hn
    obtain ⟨t,ht,hd,hfit⟩ := hn
    have hks := (isOrdinal_omega.mem (finSeqs_dom_mem_omega (ZFSet.sep_subset hs))).isTransitive
      _ hk'
    exact ⟨t,ht,hks.trans hd,fun i hi ↦ (hfit i (hks hi)).trans (hsx i (hks hi))⟩
  intro t ht ht'
  exact (ZFSet.mem_sep.mp ht).2 t ht' subset_rfl (fun _ _ ↦ subset_rfl)

private theorem passes_eventually {Z g : ZFSet.{u}} (he : Enumeration V E)
    (hg : IsGeneric (poset he) G) (hZ : Z ∈ V) (hctrl : Controls V Z Y)
    (hbound : ∀ y ∈ Y, EventuallyLe y a) (ha : a ∈ omegaFunsIn V)
    (hc : ∀ᶠ i : ℕ in atTop, apply g (zfNat i) ∈ apply Z (restrict (Tree.real G) (zfNat i)))
    (hmem : ∀ i : ℕ, apply g (zfNat i) ∈ letter E G i)
    {q : ZFSet.{u}} (hq : q ∈ omegaFunsIn V) :
    ∀ᶠ i : ℕ in atTop, passes a q (zfNat i) (apply g (zfNat i)) := by
  have haV := (mem_omegaFunsIn.mp ha).1
  obtain ⟨hqV,hqf⟩ := mem_omegaFunsIn.mp hq
  let R (s e : ZFSet.{u}) := ∀ t ∈ e, t ∈ apply Z s → passes a q (dom s) t
  have hr : Definable2 V R := by unfold R passes; zfdef
  have h' : ∀ᶠ i : ℕ in atTop, R (restrict (Tree.real G) (zfNat i)) (letter E G i) := by
    apply follows he hg hr
    intro s hs
    let T := ZFSet.sep (fun t ↦ t ∈ apply Z s ∧ ¬ passes a q (dom s) t) strings
    have hsV := trans (finSeqs_mem_of_mem (omega_mem (M := V))) hs
    have ht : T ∈ V := sep_mem_of_definable (by unfold passes; zfdef) strings_mem
    have hn : ∀ x ∈ reals V, ¬ Approaches T x := by
      intro x hx hx'
      obtain ⟨y,hy,hy'⟩ := hctrl s hs T
        ((mem_powersetIn strings_mem).mpr ⟨ht,ZFSet.sep_subset⟩)
        (fun _ h ↦ (ZFSet.mem_sep.mp h).2.1) ⟨x,hx,hx'⟩
      obtain ⟨m,hm,hm'⟩ := hbound y hy
      let n := dom s ∪ m
      have hn : n ∈ ZFSet.omega := union_mem_of_isOrdinal isOrdinal_omega
        (finSeqs_dom_mem_omega hs) hm
      obtain ⟨l,hl⟩ := mem_omega_iff.mp (apply_mem_codomain hqf hn)
      obtain ⟨t,ht,hd,hfit⟩ := hy' _ (zfNat_mem_omega (l+1))
      refine (ZFSet.mem_sep.mp ht).2.2 ⟨n,hn,fun _ h ↦ ZFSet.mem_union.mpr (.inl h),
        fun j hj hnj hjq ↦ ?_⟩
      have hjl : j ∈ zfNat (l+1) := by
        rw [hl] at hjq
        obtain ⟨j,rfl⟩ := mem_omega_iff.mp hj
        exact zfNat_mem_iff.mpr (Nat.lt_succ_of_le (zfNat_subset_iff.mp hjq))
      exact ⟨hd hjl,(hfit j hjl).trans (hm' j hj fun _ h ↦ hnj (ZFSet.mem_union.mpr (.inr h)))⟩
    obtain ⟨x,hx⟩ := has_real (V := V)
    obtain ⟨U,hu,hl,hc',ht'⟩ := lower_avoid ht hn
    refine ⟨x,hx,U,hu,hl,hc',fun e _ _ he t ht hz ↦ ?_⟩
    have htu := he ht
    have hts := ((mem_powersetIn strings_mem).mp hu).2 htu
    exact Classical.byContradiction fun h ↦ ht' _ htu (ZFSet.mem_sep.mpr ⟨hts,hz,h⟩)
  filter_upwards [h',hc] with i hr hc
  have hdom := dom_eq_of_isFunc (isFunc_restrict_of_subset (Tree.isFunc_real hg)
    (isOrdinal_omega.isTransitive _ (zfNat_mem_omega i)))
  have hpass := hr _ (hmem i) hc
  rw [hdom] at hpass
  exact hpass

/-- The remaining requirement on a generic branch of this particular proper
poset. It suffices to bound the closure of selected strings at each node in
the weak sense of `Controls`. -/
@[expose] public def ReadsChoices (V W : Set ZFSet.{u}) [TransitiveModel V]
    (E : ZFSet.{u}) (G : Set ZFSet.{u}) : Prop :=
  ∀ g ∈ W, ZFSet.IsFunc ZFSet.omega (finSeqs ZFSet.omega) g →
    (∀ i : ℕ, apply g (zfNat i) ∈ letter E G i) →
    ∃ Z ∈ V, ∃ Y ∈ V, Y ⊆ reals V ∧ IsCountableIn V Y ∧ Controls V Z Y ∧
      ∀ᶠ i : ℕ in atTop, apply g (zfNat i) ∈ apply Z (restrict (Tree.real G) (zfNat i))

/-- The generic sequence gives the second compact family as soon as the
choices of its strings can be read in countable sets with controlled closure. -/
public theorem generic_families (M : CTM.{u}) (he : Enumeration M.carrier E)
    (hg : IsGeneric (poset he) G)
    (h : ReadsChoices M.carrier (M.extend (poset he) hg).carrier E G) :
    ∃ F, FiniteFamilies M.carrier (M.extend (poset he) hg).carrier F := by
  let V := M.carrier
  let W := (M.extend (poset he) hg).carrier
  have hE : E ∈ W := subset_genericExtension (poset he) hg.one_mem he.1
  have hr : Tree.real G ∈ W := Tree.real_mem M hg
  let F := ZFSet.sep (fun p ↦ ∃ i ∈ ZFSet.omega, ∃ t ∈ apply E (apply (Tree.real G) i),
    p = ZFSet.pair i t) (ZFSet.prod ZFSet.omega (finSeqs ZFSet.omega))
  have hF : F ∈ W := sep_mem_of_definable (by zfdef)
    (prod_mem omega_mem (finSeqs_mem_of_mem omega_mem))
  have hsl (i : ℕ) : slice F i = {t | t ∈ letter E G i} := by
    ext t
    constructor
    · intro ht
      obtain ⟨-,k,-,s,hs,hks⟩ := ZFSet.mem_sep.mp ht
      obtain ⟨rfl,rfl⟩ := ZFSet.pair_inj.mp hks
      exact hs
    intro ht
    have hts := subset_of_mem_finSubsetsIn (strings_mem (V := V))
      (ZFSet.mem_sep.mp (letter_mem he hg i)).1 ht
    exact ZFSet.mem_sep.mpr ⟨ZFSet.pair_mem_prod.mpr ⟨zfNat_mem_omega i,ZFSet.sep_subset hts⟩,
      _,zfNat_mem_omega i,t,ht,rfl⟩
  refine ⟨F,hF,ZFSet.sep_subset,fun i ↦ ?_,fun i ↦ ?_,fun n hn ↦ ?_,
    fun x hx hxt ↦ ?_,fun g hgW hgf hgs ↦ ?_⟩
  · rw [hsl]
    exact finite_of_mem_finSubsetsIn (strings_mem (V := V))
      (ZFSet.mem_sep.mp (letter_mem he hg i)).1
  · rw [hsl]
    rcases ZFSet.eq_empty_or_nonempty (letter E G i) with he' | ⟨t,ht⟩
    · exact ((ZFSet.mem_sep.mp (letter_mem he hg i)).2 he').elim
    exact ⟨t,ht⟩
  · obtain ⟨i,hi⟩ := (generic_lengths he hg hn).exists
    exact ⟨i,by rw [hsl]; exact hi⟩
  · filter_upwards [generic_cover he hg (ZFSet.mem_sep.mpr ⟨hx,fun _ h ↦ (hxt _ h).2⟩)]
      with i hi
    rw [hsl]
    exact hi
  have hmem (i : ℕ) : apply g (zfNat i) ∈ letter E G i := by
    have hi : apply g (zfNat i) ∈ slice F i :=
      hgs ((pair_mem_iff_eq_apply hgf (zfNat_mem_omega i)).mpr rfl)
    rw [hsl] at hi
    exact hi
  obtain ⟨Z,hZ,Y,hY,hs,hc,hctrl,hr⟩ := h g hgW hgf hmem
  obtain ⟨a,ha,hb⟩ := countable_above hY hs hc
  exact ⟨a,ha,fun _ hq ↦ passes_eventually he hg hZ hctrl hb ha hr hmem hq⟩

section Uniform

open Forcing.TreePoset Forcing.CaptureFormula Forcing.FormulaMeta

private theorem words_term : Term.{u} fun _ _ _ ↦ finSeqs ZFSet.omega := by
  refine Term.of_mem (fun _ _ _ _ ↦ finSeqs_mem_of_mem omega_mem) ?_
  simp only [mem_finSeqs]
  uform_auto

private theorem strings_term : Term.{u} fun _ _ _ ↦ strings := by
  refine Term.of_mem (fun _ _ _ _ ↦ strings_mem) ?_
  simp only [strings,ZFSet.mem_sep]
  uform_auto [words_term]

private theorem reals_term : Term.{u} fun V _ _ ↦ reals V := by
  refine Term.of_mem (fun _ _ _ _ ↦ reals_mem) ?_
  simp only [reals,ZFSet.mem_sep,IncreasingReal]
  uform_auto

private theorem letters_term : Term.{u} fun V _ _ ↦ letters V := by
  refine Term.of_mem (fun _ _ _ _ ↦ letters_mem) ?_
  simp only [letters,ZFSet.mem_sep]
  uform_auto [strings_term]

private theorem section_term : Term.{u} fun _ _ ρ ↦ sectionOf (ρ 0) (ρ 1) := by
  refine Term.of_mem (fun _ _ _ h ↦ sectionOf_mem (h 0) (h 1)) ?_
  simp only [mem_sectionOf]
  uform_auto

private theorem positive_uniform : Uniform.{u} fun V _ ρ ↦ Positive V (ρ 0) := by
  unfold Positive Witness Lower Covers Fits
  uform_auto [reals_term,strings_term]

private theorem successors_term : Term.{u} fun V _ ρ ↦ successors V (ρ 0) := by
  refine Term.of_mem (fun V _ ρ h ↦ ?_) ?_
  · have hE := h 0
    have hL := letters_mem (V := V)
    have hP := powersetIn_mem hL
    exact sep_mem_of_definable (by zfdef [positive_def (V := V)]) (powersetIn_mem omega_mem)
  simp only [successors,ZFSet.mem_sep]
  uform_auto [letters_term,positive_uniform]

private theorem bodies_term : Term.{u} fun V _ ρ ↦ Tree.bodies V (ρ 0) := by
  refine Term.of_mem (fun _ _ _ h ↦ Tree.bodies_mem (h 0)) ?_
  simp only [Tree.bodies,ZFSet.mem_sep]
  uform_auto [words_term,section_term]

private theorem family_term : Term.{u} fun V _ ρ ↦ family V (ρ 0) := by
  unfold family
  uform_auto [words_term,successors_term]

private def OrderAt (V : Set ZFSet.{u}) [TransitiveModel V] (E q p : ZFSet.{u}) : Prop :=
  ∃ t ∈ finSeqs ZFSet.omega, ∃ H ∈ Tree.bodies V (family V E),
    ∃ s ∈ finSeqs ZFSet.omega, ∃ F ∈ Tree.bodies V (family V E),
      q = ZFSet.pair t H ∧ p = ZFSet.pair s F ∧ Tree.Reach s F t ∧ Tree.Thin t H F

private theorem u_snoc : Term.{u} fun _ _ ρ ↦ snoc (ρ 0) (ρ 1) := by
  unfold snoc
  uform_auto

private theorem u_reach : Uniform.{u} fun _ _ ρ ↦ Tree.Reach (ρ 0) (ρ 1) (ρ 2) := by
  unfold Tree.Reach
  uform_auto [words_term,section_term,u_snoc]

private theorem u_thin : Uniform.{u} fun _ _ ρ ↦ Tree.Thin (ρ 0) (ρ 1) (ρ 2) := by
  unfold Tree.Thin
  uform_auto [words_term,section_term]

private theorem order_uniform : Uniform.{u} fun V _ ρ ↦ OrderAt V (ρ 2) (ρ 0) (ρ 1) := by
  unfold OrderAt
  uform_auto [words_term,bodies_term,family_term,u_reach,u_thin]

private theorem order_iff (he : Enumeration V E) {p q : ZFSet.{u}} :
    OrderAt V E q p ↔ (poset he).Le q p := by
  constructor
  · rintro ⟨t,ht,H,hH,s,hs,F,hF,rfl,rfl,hr,hf⟩
    exact (Tree.mem_bodies.mp hF).le (family_valid he) hs (Tree.mem_bodies.mp hH) ht hr hf
  intro h
  obtain ⟨s,hs,F,hF,rfl⟩ := (Tree.mem_poset (family_valid he)).mp h.mem_right
  obtain ⟨t,ht,H,hH,rfl,hr,hf⟩ := Tree.of_le (family_valid he) h
  exact ⟨t,ht,H,Tree.mem_bodies.mpr hH,s,hs,F,Tree.mem_bodies.mpr hF,rfl,rfl,hr,hf⟩


open Forcing.Iterand

private theorem enum_mono (he : Enumeration V E) (h : V ⊆ W) : Enumeration W E := by
  refine ⟨h he.1,?_⟩
  unfold letters
  rw [finSubsetsIn_eq_of_subset h strings_mem]
  exact he.2

private abbrev baseStem : ZFSet.{u} := ZFSet.prod ZFSet.omega ZFSet.omega

private abbrev baseTree : ZFSet.{u} :=
  ZFSet.prod (finSeqs ZFSet.omega) ZFSet.omega

private theorem stem_mem : baseStem ∈ V := prod_mem omega_mem omega_mem

private theorem tree_mem : baseTree ∈ V := prod_mem (finSeqs_mem_of_mem omega_mem) omega_mem

private noncomputable def names (V : Set ZFSet.{u}) [TransitiveModel V] (P : ZFSet.{u}) :=
  pairN (powN V P (checkN baseStem)) (powN V P (checkN baseTree))

private theorem names_mem {P : ZFSet.{u}} (hp : P ∈ V) : names V P ∈ V :=
  pairN_mem (powN_mem hp (checkN_mem stem_mem)) (powN_mem hp (checkN_mem tree_mem))

private theorem names_def : Definable2 V (fun P y ↦ y = names V P) := by
  have hp : DefTerm V (fun ρ ↦ ρ 0) := .var 0
  have h := defTerm_pairN (defTerm_powN hp (.const (checkN_mem stem_mem)))
    (defTerm_powN hp (.const (checkN_mem tree_mem)))
  exact (h.graph.reindex (fun | 0 => 1 | _ => 0)).of_iff fun _ _ ↦ Iff.rfl

private theorem names_isName {P τ : ZFSet.{u}} (hp : P ∈ V) (h0 : ∅ ∈ P)
    (hτ : τ ∈ names V P) : IsName P τ :=
  isName_pairN h0
    (fun _ ↦ isName_powN hp (checkN_mem stem_mem) fun _ ↦ isName_checkN h0)
    (fun _ ↦ isName_powN hp (checkN_mem tree_mem) fun _ ↦ isName_checkN h0) hτ

private noncomputable def topName : ZFSet.{u} :=
  opairName ∅ ∅ (check ∅ baseTree)

private theorem topName_mem {P : ZFSet.{u}} (hp : P ∈ V) (h0 : ∅ ∈ P) : topName ∈ names V P := by
  refine mem_pairN.mpr ⟨∅,(mem_powN hp (checkN_mem stem_mem)).mpr
    ⟨empty_mem _,ZFSet.empty_subset _⟩,check ∅ baseTree,
    (mem_powN hp (checkN_mem tree_mem)).mpr ⟨check_mem (empty_mem _) tree_mem,?_⟩,rfl⟩
  intro z hz
  obtain ⟨t,ht,rfl⟩ := mem_check.mp hz
  exact ZFSet.pair_mem_prod.mpr ⟨mem_checkN.mpr ⟨t,ht,rfl⟩,h0⟩

private noncomputable def chooseEnum (V : Set ZFSet.{u}) [TransitiveModel V] (E : ZFSet.{u}) :=
  open Classical in if Enumeration V E then E else Classical.choose (exists_enumeration (V := V))

private theorem chosen (V : Set ZFSet.{u}) [TransitiveModel V] (E : ZFSet.{u}) :
    Enumeration V (chooseEnum V E) := by
  unfold chooseEnum
  split
  · assumption
  exact Classical.choose_spec exists_enumeration

private noncomputable def orderFormula (he : Enumeration V E) : OrderFormula V where
  form V _ ρ := OrderAt V (ρ 2) (ρ 0) (ρ 1)
  par _ := E
  uniform := order_uniform
  par_mem _ := he.1

private noncomputable def iterand (M : CTM.{u}) (he : Enumeration M.carrier E) : Iterand M :=
  (orderFormula he).iterand (one := topName) (fun N _ ↦ poset (chosen N E))
    (fun N _ _ _ _ _ σ _ τ _ h ↦ by
      change OrderAt N E σ τ ↔ (poset (chosen N E)).Le σ τ
      rw [← order_iff,chooseEnum,ite_eq_left (enum_mono he h)])
    names_mem names_def names_isName topName_mem
    (fun N _ G h0 ↦ by
      rw [topName,val_opairName h0,val_empty,val_check h0]
      rfl)
    fun P ho σ hs hsn ↦ by
      have h0 : (∅ : ZFSet.{u}) ∈ P.P := ho ▸ P.one_mem_P
      obtain ⟨τ,hτ,hv⟩ := exists_pairN M ho (checkN_mem stem_mem) (fun _ ↦ isName_checkN h0)
        (checkN_mem tree_mem) (fun _ ↦ isName_checkN h0) hs hsn
      refine ⟨τ,hτ,fun {G} hG hm ↦ ?_⟩
      obtain ⟨s,hs,F,hF,h⟩ := (Tree.mem_poset (family_valid (chosen _ E))).mp hm
      refine hv G hG s F h (fun x hx ↦ covers_checkN M ho hG baseStem x ?_)
        (fun x hx ↦ covers_checkN M ho hG baseTree x (hF.sub hx))
      obtain ⟨i,hi,k,hk,rfl⟩ := ZFSet.mem_prod.mp ((finSeqs_isFunc_dom hs).1 hx)
      exact ZFSet.pair_mem_prod.mpr ⟨isOrdinal_omega.isTransitive _
        (finSeqs_dom_mem_omega hs) hi,hk⟩

/-- A countable support iteration specification supplying this proper poset in
each successive extension, with a fixed ground-model enumeration. -/
public theorem supplies_poset (M : CTM.{u}) :
    ∃ A : CSIterSpec M (aleph2In M.carrier),
      Supplies A fun V Q ↦ ∃ E, ∃ he : Enumeration V.carrier E, Q = poset he := by
  obtain ⟨E,he⟩ := exists_enumeration (V := M.carrier)
  let I := iterand M he
  exact ⟨I.spec aleph2In_mem isOrdinal_aleph2In,
    I.supplies_spec aleph2In_mem isOrdinal_aleph2In fun _ _ _ _ _ ↦ ⟨_,chosen _ E,rfl⟩⟩

end Uniform

/-- The two consequences of thinning give a uniform iterand for the second case. -/
public theorem supplies_families
    (hl : ∀ (M : CTM.{u}) {E} (he : Enumeration M.carrier E), HasLaverProperty (poset he))
    (hc : ∀ (M : CTM.{u}) {E} (he : Enumeration M.carrier E) {G}
      (hg : IsGeneric (poset he) G),
      ReadsChoices M.carrier (M.extend (poset he) hg).carrier E G)
    (M : CTM.{u}) : SuppliesObject M fun V W ↦ ∃ F, FiniteFamilies V W F := by
  obtain ⟨A,h⟩ := supplies_poset M
  refine ⟨A,h.mono ?_,h.mono ?_,h.mono ?_⟩
  · rintro V _ ⟨_,he,rfl⟩
    exact poset_pic he
  · rintro V _ ⟨_,he,rfl⟩
    exact hl V he
  rintro V _ ⟨_,he,rfl⟩ G hg
  exact generic_families V he hg (hc V he hg)

end MichaelIdeal

open MichaelIdeal

namespace MichaelIdeal

open Forcing.PPointLimit

variable {D p s t k Z E : ZFSet.{u}}

/-- A single-node version of `Controls`. -/
@[expose] public def Controlled (V : Set ZFSet.{u}) [TransitiveModel V] (Z Y : ZFSet.{u}) :=
  ∀ T ∈ powersetIn V strings, T ⊆ Z →
    (∃ x ∈ reals V, Approaches T x) → ∃ y ∈ Y, Approaches T y

/-- Combinatorial thinning for the selected strings at one splitting node. -/
@[expose] public def ChoiceThin (V : Set ZFSet.{u}) [TransitiveModel V] (E : ZFSet.{u}) :=
  ∀ A ∈ successors V E, ∀ f ∈ V, ZFSet.IsFunc A strings f → (∀ k ∈ A, apply f k ∈ apply E k) →
    ∃ B ∈ successors V E, B ⊆ A ∧ ∃ Y ∈ powersetIn V (reals V), IsCountableIn V Y ∧
      ∃ Z ∈ powersetIn V strings, Controlled V Z Y ∧ ∀ k ∈ B, apply f k ∈ Z

private def guardValue (Q : ForcingPoset V) (D E t k X z : ZFSet.{u}) :=
  ∀ r ∈ Q.P, Q.Le r (ZFSet.pair (snoc t k) X) →
    ∀ x ∈ apply E k, ZFSet.pair r (ZFSet.pair (dom t) x) ∈ D → x = z


private theorem child_decide (he : Enumeration V E)
    (hd : Table (poset he) p (finSeqs ZFSet.omega) D)
    (ht : t ∈ finSeqs ZFSet.omega) (hX : Tree.Body V (family V E) X)
    (hp : (poset he).Le (ZFSet.pair t X) p) (hk : k ∈ sectionOf X t) :
    ∃ z ∈ apply E k, ∃ Y ∈ Tree.bodies V (family V E), Tree.Thin (snoc t k) Y X ∧
      guardValue (poset he) D E t k Y z := by
  have hC := family_valid he
  have hko := hX.omega hk
  have htk := snoc_mem_finSeqs ht hko
  have hle := (hX.le hC ht hX htk (.step .refl ht hko hk) .refl).trans hp
  obtain ⟨hl,hne⟩ := ZFSet.mem_sep.mp (apply_mem_codomain he.2.1 hko)
  have hfin := finite_of_mem_finSubsetsIn (strings_mem (V := V)) hl
  have htV := trans (finSeqs_mem_of_mem (omega_mem (M := V))) ht
  have heV := trans (letters_mem (V := V)) (apply_mem_codomain he.2.1 hko)
  have hdV := hd.mem
  have hS := finSeqs_mem_of_mem (omega_mem (M := V))
  let I := {z : ZFSet.{u} | z ∈ apply E k}
  let R (z r : ZFSet.{u}) := ∃ x ∈ finSeqs ZFSet.omega, ZFSet.pair r (ZFSet.pair (dom t) x) ∈ D ∧
    (x ∈ apply E k → x = z)
  let H (z : I) := ZFSet.sep (R z.val) (poset he).P
  have := hfin.to_subtype
  have hH (z : I) : H z ∈ V := by
    have hzV := trans heV z.property
    exact sep_mem_of_definable (by unfold R; zfdef) (poset he).P_mem
  obtain ⟨Y,hY,hYX,z,hz⟩ := hX.exists_colour hC htk H hH fun r hr ↦ by
    obtain ⟨q,hq,x,hx⟩ := hd.dense _ (finSeqs_dom_mem_omega ht) _ (hr.trans hle)
    have hxs := (hd.sub _ _ _ hx).2.2
    by_cases h : x ∈ apply E k
    · exact ⟨⟨x,h⟩,q,ZFSet.mem_sep.mpr ⟨hq.mem_left,x,hxs,hx,fun _ ↦ rfl⟩,hq⟩
    rcases ZFSet.eq_empty_or_nonempty (apply E k) with h0 | ⟨z,hz⟩
    · exact (hne h0).elim
    exact ⟨⟨z,hz⟩,q,ZFSet.mem_sep.mpr ⟨hq.mem_left,x,hxs,hx,fun hx ↦ (h hx).elim⟩,hq⟩
  refine ⟨z.val,z.property,Y,Tree.mem_bodies.mpr hY,hYX,fun r _ hr x hx hxr ↦ ?_⟩
  obtain ⟨q,hq,w,-,hwr,hwq⟩ := hz r hr
  obtain ⟨-,y,-,hy,heq⟩ := ZFSet.mem_sep.mp hq
  obtain rfl := hd.uniq w _ x y (hd.down _ _ _ _ hxr hwr) (hd.down _ _ _ _ hy hwq)
  exact heq hx

private def guards (Q : ForcingPoset V) (D E t X Z : ZFSet.{u}) :=
  ∀ k ∈ sectionOf X t, ∀ r ∈ Q.P, Q.Le r (ZFSet.pair (snoc t k) X) →
    ∀ x ∈ apply E k, ZFSet.pair r (ZFSet.pair (dom t) x) ∈ D → x ∈ Z

private def node (Q : ForcingPoset V) (D E t X : ZFSet.{u}) :=
  ∃ Y ∈ powersetIn V (reals V), IsCountableIn V Y ∧
    ∃ Z ∈ powersetIn V strings, Controlled V Z Y ∧ guards Q D E t X Z

private theorem guards_def (Q : ForcingPoset V) (hd : D ∈ V) (he : E ∈ V) :
    Definable3 V (guards Q D E) := by
  have hp := Q.P_mem
  unfold guards
  zfdef [definable_le Q,DefTerm.sectionOf (N := V) (.var 1) (.var 0),
    DefTerm.snoc (V := V) (.var 2) (.var 1)]

private theorem controlled_def : Definable2 V (Controlled V) := by
  have hS := powersetIn_mem (strings_mem (V := V))
  have hR := reals_mem (V := V)
  unfold Controlled Approaches
  zfdef

private theorem node_def (Q : ForcingPoset V) (hd : D ∈ V) (he : E ∈ V) :
    Definable2 V (node Q D E) := by
  have hS := powersetIn_mem (strings_mem (V := V))
  have hR := powersetIn_mem (reals_mem (V := V))
  unfold node
  zfdef [guards_def Q hd he,controlled_def (V := V),definable1_isCountableIn (M := V)]

private theorem node_hereditary (he : Enumeration V E) :
    Tree.Hereditary V (family V E) (node (poset he) D E) := by
  rintro t ht X Y hX hY hy ⟨A,hA,hc,Z,hZ,hc',hg⟩
  refine ⟨A,hA,hc,Z,hZ,hc',fun k hk r hr hle ↦ hg k (hy t ht subset_rfl hk) r hr ?_⟩
  exact hle.trans (hX.thin_le (family_valid he) (snoc_mem_finSeqs ht (hY.omega hk)) hY
    (hy.mono (subset_snoc _ _)))


private theorem thin_node (he : Enumeration V E) (hc : ChoiceThin V E)
    (hd : Table (poset he) p (finSeqs ZFSet.omega) D)
    (ht : t ∈ finSeqs ZFSet.omega) (hX : Tree.Body V (family V E) X)
    (hp : (poset he).Le (ZFSet.pair t X) p) :
    ∃ Y ∈ Tree.bodies V (family V E), Tree.Thin t Y X ∧ node (poset he) D E t Y := by
  have hC := family_valid he
  have hE := he.1
  have htV := trans (finSeqs_mem_of_mem (omega_mem (M := V))) ht
  have hxV := hX.mem
  have hdV := hd.mem
  have hpV := (poset he).P_mem
  have hbV := Tree.bodies_mem hC.mem
  have hl := definable_le (poset he)
  have hA := hX.part t ht
  rw [family_section ht] at hA
  let R (k z : ZFSet.{u}) := z ∈ apply E k ∧ ∃ Y ∈ Tree.bodies V (family V E),
    Tree.Thin (snoc t k) Y X ∧ guardValue (poset he) D E t k Y z
  have hr : Definable2 V R := by
    unfold R guardValue
    zfdef [hl, Tree.definable_thin (N := V), DefTerm.snoc (V := V) (.const htV) (.var 1),
      DefTerm.snoc (V := V) (.const htV) (.var 2)]
  obtain ⟨f,hf,hff,hfr⟩ := exists_selector_of_definable (sectionOf_mem hxV htV) strings_mem hr
    fun k hk ↦ by
      obtain ⟨z,hz,hy⟩ := child_decide he hd ht hX hp hk
      have hl := ZFSet.mem_sep.mp (apply_mem_codomain he.2.1 (hX.omega hk))
      exact ⟨z,subset_of_mem_finSubsetsIn (strings_mem (V := V)) hl.1 hz,hz,hy⟩
  obtain ⟨B,hB,hbs,A,ha,hac,Z,hZ,hctrl,hZf⟩ := hc _ hA f hf hff fun k hk ↦ (hfr k hk).1
  let S (k Y : ZFSet.{u}) := guardValue (poset he) D E t k Y (apply f k)
  have hs : Definable2 V S := by
    unfold S guardValue
    zfdef [hl,DefTerm.snoc (V := V) (.const htV) (.var 1)]
  have hb : B ∈ sectionOf (family V E) t := by rwa [family_section ht]
  obtain ⟨Y,hY,hy,hYB,hg⟩ := hX.exists_glue hC ht hb hbs hs fun k hk ↦ by
    obtain ⟨Y,hY,h⟩ := (hfr k (hbs hk)).2
    exact ⟨Y,Tree.mem_bodies.mp hY,h⟩
  refine ⟨Y,Tree.mem_bodies.mpr hY,hy,A,ha,hac,Z,hZ,hctrl,fun k hk r hr hle x hx hxr ↦ ?_⟩
  rw [hYB] at hk
  obtain ⟨W,hW,hg,hw⟩ := hg k hk
  have hrw := hle.trans (hW.thin_le hC (snoc_mem_finSeqs ht (hX.omega (hbs hk))) hY hw)
  rw [hg r hr hrw x hx hxr]
  exact hZf k hk


private theorem generic_node (he : Enumeration V E) (hc : ChoiceThin V E)
    (hd : Table (poset he) p (finSeqs ZFSet.omega) D) (hg : IsGeneric (poset he) G)
    (hp : p ∈ G) :
    ∃ s ∈ finSeqs ZFSet.omega, ∃ X, Tree.Body V (family V E) X ∧ ZFSet.pair s X ∈ G ∧
      (poset he).Le (ZFSet.pair s X) p ∧
      ∀ t ∈ finSeqs ZFSet.omega, Tree.Reach s X t → node (poset he) D E t X := by
  have hC := family_valid he
  have hb := Tree.bodies_mem hC.mem
  have hs := finSeqs_mem_of_mem (omega_mem (M := V))
  have hn := node_def (poset he) hd.mem he.1
  let R (q : ZFSet.{u}) := ∃ s ∈ finSeqs ZFSet.omega, ∃ X ∈ Tree.bodies V (family V E),
    q = ZFSet.pair s X ∧ ∀ t ∈ finSeqs ZFSet.omega,
      Tree.Reach s X t → node (poset he) D E t X
  have hr : Definable1 V R := by unfold R; zfdef [hn,Tree.definable_reach (N := V)]
  obtain ⟨q,hq,⟨s,hs,X,hX,rfl,hn⟩,hqp⟩ := hg.meets_definable_denseBelow hp hr fun q hq hqp ↦ by
    obtain ⟨s,hs,F,hF,rfl⟩ := (Tree.mem_poset hC).mp hq
    obtain ⟨X,hX,hxf,hn⟩ := hF.fusion hs hn (node_hereditary he) hb
      (fun _ h ↦ Tree.mem_bodies.mp h) (Tree.mem_bodies.mpr hF)
      fun t ht hst X hX hxf ↦ thin_node he hc hd ht (Tree.mem_bodies.mp hX)
        ((hF.le hC hs (Tree.mem_bodies.mp hX) ht hst hxf).trans hqp)
    exact ⟨_,hX.mem_P hC hs,hF.thin_le hC hs hX hxf,s,hs,X,Tree.mem_bodies.mpr hX,rfl,hn⟩
  exact ⟨s,hs,X,Tree.mem_bodies.mp hX,hq,hqp,hn⟩


private theorem collect_guards (he : Enumeration V E) (hd : D ∈ V)
    (hs : s ∈ finSeqs ZFSet.omega) (hX : Tree.Body V (family V E) X)
    (hn : ∀ t ∈ finSeqs ZFSet.omega, Tree.Reach s X t → node (poset he) D E t X) :
    ∃ Z ∈ V, ∃ Y ∈ V, Y ⊆ reals V ∧ IsCountableIn V Y ∧ Controls V Z Y ∧
      ∀ t ∈ finSeqs ZFSet.omega, Tree.Reach s X t → guards (poset he) D E t X (apply Z t) := by
  have hS := powersetIn_mem (strings_mem (V := V))
  have hR := powersetIn_mem (reals_mem (V := V))
  have hT := finSeqs_mem_of_mem (omega_mem (M := V))
  have hsV := trans hT hs
  have hxV := hX.mem
  have hgu := guards_def (poset he) hd he.1
  let R (t Y Z : ZFSet.{u}) := Controlled V Z Y ∧
    (Tree.Reach s X t → guards (poset he) D E t X Z)
  have hr : Definable3 V R := by
    unfold R
    zfdef [hgu,Tree.definable_reach (N := V),controlled_def (V := V)]
  let S (t Y : ZFSet.{u}) := IsCountableIn V Y ∧ ∃ Z ∈ powersetIn V strings, R t Y Z
  have hsd : Definable2 V S := by unfold S; zfdef [hr,definable1_isCountableIn (M := V)]
  obtain ⟨f,hf,hff,hfr⟩ := exists_selector_of_definable hT hR hsd fun t ht ↦ by
    by_cases h : Tree.Reach s X t
    · obtain ⟨Y,hY,hyc,Z,hZ,hc,hg⟩ := hn t ht h
      exact ⟨Y,hY,hyc,Z,hZ,hc,fun _ ↦ hg⟩
    refine ⟨_,(mem_powersetIn reals_mem).mpr ⟨empty_mem _,ZFSet.empty_subset _⟩,
      isCountableIn_empty,_,(mem_powersetIn strings_mem).mpr ⟨empty_mem _,ZFSet.empty_subset _⟩,
      ?_,fun ht ↦ (h ht).elim⟩
    rintro T _ hT ⟨x,-,hx⟩
    obtain ⟨t,ht,-⟩ := hx ∅ ZFSet.omega_zero
    exact (ZFSet.notMem_empty t (hT ht)).elim
  obtain ⟨Z,hZ,-,hgf⟩ := exists_selector_of_definable hT hS
    (P := fun t u ↦ R t (apply f t) u) (by zfdef [hr]) fun t ht ↦ (hfr _ ht).2
  refine ⟨Z,hZ,_,sUnion_mem (ran_mem hf),?_,?_,?_,fun _ ht ↦ (hgf _ ht).2⟩
  · intro y hy
    obtain ⟨Y,hY,hy⟩ := ZFSet.mem_sUnion.mp hy
    obtain ⟨t,ht⟩ := mem_ran.mp hY
    exact ((mem_powersetIn reals_mem).mp (ZFSet.pair_mem_prod.mp (hff.1 ht)).2).2 hy
  · refine isCountableIn_sUnion_of_isCountableIn (ran_mem hf)
      (isCountableIn_ran hT isCountableIn_finSeqs_omega hf hff) fun Y hY ↦ ?_
    obtain ⟨t,ht⟩ := mem_ran.mp hY
    have hts := (ZFSet.pair_mem_prod.mp (hff.1 ht)).1
    rw [(pair_mem_iff_eq_apply hff hts).mp ht]
    exact (hfr _ hts).1
  intro t ht T hT hs hx
  obtain ⟨y,hy,h⟩ := (hgf t ht).1 T hT hs hx
  exact ⟨y,ZFSet.mem_sUnion.mpr ⟨_,mem_ran.mpr ⟨t,(pair_mem_iff_eq_apply hff ht).mpr rfl⟩,
    hy⟩,h⟩


/-- Thinning the selected string at each immediate successor suffices to get
simultaneous control at all nodes. A pure decision may allow values outside
the letter. Such outcomes cannot occur along the actual generic branch. -/
public theorem readsChoices_of_thin (M : CTM.{u}) (he : Enumeration M.carrier E)
    (hc : ChoiceThin M.carrier E) (hg : IsGeneric (poset he) G) :
    ReadsChoices M.carrier (M.extend (poset he) hg).carrier E G := by
  intro g hgw hgf hm
  have hC := family_valid he
  have hS := finSeqs_mem_of_mem (omega_mem (M := M.carrier))
  obtain ⟨p,hp,D,hd,htrue⟩ := exists_table hg hS hgw hgf
  obtain ⟨s,hs,X,hX,hxg,hxp,hn⟩ := generic_node he hc hd hg hp
  obtain ⟨Z,hZ,Y,hY,hys,hyc,hctrl,hguard⟩ := collect_guards he hd.mem hs hX hn
  refine ⟨Z,hZ,Y,hY,hys,hyc,hctrl,?_⟩
  obtain ⟨m,heq⟩ := mem_omega_iff.mp (finSeqs_dom_mem_omega hs)
  refine eventually_atTop.mpr ⟨m,fun i hi ↦ ?_⟩
  have hsn : dom s ⊆ zfNat i := heq.symm ▸ zfNat_subset_iff.mpr hi
  obtain ⟨v,H,hv,hiv,hsv,hhx⟩ := Tree.exists_long_mem hg hxg (zfNat_mem_omega i)
  obtain ⟨hvs,hH⟩ := Tree.parts_of_mem hg hv
  obtain ⟨hr,hrk⟩ := Tree.restrict_real hg hv hiv
  let t := restrict v (zfNat i)
  let k := apply v (zfNat i)
  have ht := restrict_mem_finSeqs hvs
    ((isOrdinal_omega.mem (finSeqs_dom_mem_omega hvs)).isTransitive _ hiv) (zfNat_mem_omega i)
  have hk := finSeqs_apply_mem_omega hvs hiv
  have hst : s ⊆ t := by
    intro z hz
    obtain ⟨a,ha,b,-,rfl⟩ := ZFSet.mem_prod.mp ((finSeqs_isFunc_dom hs).1 hz)
    exact pair_mem_restrict.mpr ⟨hsv.1 hz,hsn ha⟩
  have htv : snoc t k ⊆ v := by
    unfold t k
    rw [← restrict_succ_eq_snoc hvs hiv]
    exact fun _ h ↦ (mem_restrict.mp h).1
  have hkt := hsv.2 t ht k hk hst htv
  have hgr := hguard t ht (hsv.initial hst (fun _ h ↦ (mem_restrict.mp h).1))
  have htk := snoc_mem_finSeqs ht hk
  have hvp := (hX.le hC hs hH hvs hsv hhx).trans hxp
  have hdV := hd.mem
  have hiV := trans (omega_mem (M := M.carrier)) (zfNat_mem_omega i)
  obtain ⟨r,hgr',⟨x,-,hx⟩,hrv⟩ := hg.meets_definable_denseBelow hv
    (Q := fun r ↦ ∃ x ∈ finSeqs ZFSet.omega, ZFSet.pair r (ZFSet.pair (zfNat i) x) ∈ D)
    (by zfdef) fun q _ hq ↦ by
      obtain ⟨r,hr,x,hx⟩ := hd.dense _ (zfNat_mem_omega i) _ (hq.trans hvp)
      exact ⟨r,hr.mem_left,hr,x,(hd.sub _ _ _ hx).2.2,hx⟩
  have hrv' := hrv.trans (hX.le hC htk hH hvs (hsv.of_le (hst.trans (subset_snoc t k)) htv) hhx)
  have hmem := hm i
  unfold letter at hmem
  rw [hrk] at hmem
  rw [(pair_mem_iff_eq_apply hgf (zfNat_mem_omega i)).mp (htrue _ hgr' _ hx)] at hx
  rw [hr]
  refine hgr k hkt _ (hg.subset hgr') hrv' _ hmem ?_
  rw [show dom t = zfNat i from dom_restrict_of_subset
    ((isOrdinal_omega.mem (finSeqs_dom_mem_omega hvs)).isTransitive _ hiv)]
  exact hx

namespace Tree

open Forcing.Mathias
open Forcing.CoidealTree (seq_mem)

section DecideSeveral
variable {V : Set ZFSet.{u}} [TransitiveModel V]
  {B C D F G R₀ X Y Z s t v f p q r i x y k l n μ : ZFSet.{u}}

/-! ### Deciding values -/

variable (hC : Family V C)

/-- One value is decided by a condition with the same stem. -/
private theorem exists_settles (hFin : ∀ n, (slice F n).Finite) (hD : Table (poset hC) p Z D)
    (hDF : ∀ s n x, ZFSet.pair s (ZFSet.pair n x) ∈ D → ZFSet.pair n x ∈ F)
    (hX : Body V C X) (hs : s ∈ finSeqs ZFSet.omega) (hp : (poset hC).Le (ZFSet.pair s X) p)
    (i : ℕ) :
    ∃ Y, Body V C Y ∧ Thin s Y X ∧ ∃ x ∈ Z, Settles (poset hC) D (zfNat i) x (ZFSet.pair s Y) := by
  let P := poset hC
  have hDV := hD.mem
  have hiV : zfNat.{u} i ∈ V := trans omega_mem (zfNat_mem_omega i)
  have := (hFin i).to_subtype
  let E (x : slice F i) := ZFSet.sep (fun w ↦ ZFSet.pair w (ZFSet.pair (zfNat i) x.val) ∈ D) P.P
  obtain ⟨Y, hY, hYX, x, hx⟩ := hX.exists_colour hC hs E (fun x ↦ by
      by_cases hxV : x.val ∈ V
      · exact sep_mem_of_definable (by zfdef) P.P_mem
      · refine Eq.mp (congrArg (· ∈ V) ?_) (empty_mem V)
        exact ((ZFSet.eq_empty _).mpr fun w hw ↦
          hxV (hD.pair_mem (ZFSet.mem_sep.mp hw).2).2.2).symm)
    fun r hr ↦ by
      obtain ⟨w, hw, x, hx⟩ := hD.dense _ (zfNat_mem_omega i) r (hr.trans hp)
      exact ⟨⟨x, hDF _ _ _ hx⟩, w, ZFSet.mem_sep.mpr ⟨hw.mem_left, hx⟩, hw⟩
  have hset : Settles P D (zfNat i) x (ZFSet.pair s Y) := fun r hr ↦ by
    obtain ⟨a, ha, w, -, hwr, hwa⟩ := hx r hr
    exact ⟨w, hwr, hD.down _ _ _ _ (ZFSet.mem_sep.mp ha).2 hwa⟩
  obtain ⟨w, -, hw⟩ := hset _ (.refl (hY.mem_P hC hs))
  exact ⟨Y, hY, hYX, x, (hD.sub _ _ _ hw).2.2, hset⟩

/-- A decreasing sequence of conditions with the same stem which decide longer and longer
parts of the function. -/
private theorem exists_chain (hFin : ∀ n, (slice F n).Finite) (hD : Table (poset hC) p Z D)
    (hDF : ∀ s n x, ZFSet.pair s (ZFSet.pair n x) ∈ D → ZFSet.pair n x ∈ F)
    {ρ : ℕ → ℕ} (hρ : Width V ρ R₀) (hρg : Grows ρ)
    (hX : Body V C X) (ht : t ∈ finSeqs ZFSet.omega) (hp : (poset hC).Le (ZFSet.pair t X) p) :
    ∃ f ∈ V, (∀ j : ℕ, Body V C (apply f (zfNat j)) ∧ Thin t (apply f (zfNat j)) X) ∧
      ZFSet.IsFunc ZFSet.omega (bodies V C) f ∧
      (∀ j : ℕ, Thin t (apply f (zfNat (j + 1))) (apply f (zfNat j))) ∧
      ∀ i j : ℕ, ρ i ≤ j → ∃ x ∈ Z,
        Settles (poset hC) D (zfNat i) x (ZFSet.pair t (apply f (zfNat (j + 1)))) := by
  let P := poset hC
  have hB : bodies V C ∈ V := bodies_mem hC.mem
  have hXV := hX.mem
  have htV := seq_mem (N := V) ht
  have hZ := hD.set
  have hR := hρ.mem
  have hth := definable_thin (N := V)
  have hset := definable_settles P hD.mem
  let S := ZFSet.sep (fun Y ↦ Thin t Y X) (bodies V C)
  have hS : S ∈ V := sep_mem_of_definable (by zfdef [hth]) hB
  have hSi {Y} : Y ∈ S ↔ Body V C Y ∧ Thin t Y X :=
    ZFSet.mem_sep.trans (and_congr_left' mem_bodies)
  obtain ⟨f, hf, hff, -, hfs⟩ := exists_sequence_of_definable hS (hSi.mpr ⟨hX, .refl⟩)
    (R := fun j Y W ↦ Thin t W Y ∧ ∀ i ∈ ZFSet.omega, ∀ a ∈ ZFSet.omega, ZFSet.pair i a ∈ R₀ →
      a ⊆ j → ∃ x ∈ Z, Settles P D i x (ZFSet.pair t W)) (by zfdef [hth, hset])
    fun j hj Y hY ↦ by
      obtain ⟨j, rfl⟩ := mem_omega_iff.mp hj
      obtain ⟨hY, hYX⟩ := hSi.mp hY
      obtain ⟨m, hm⟩ := hρg (j + 1)
      have key (m : ℕ) : ∃ W, Body V C W ∧ Thin t W Y ∧ ∀ i < m, ∃ x ∈ Z,
          Settles P D (zfNat i) x (ZFSet.pair t W) := by
        induction m with
        | zero => exact ⟨Y, hY, .refl, by simp⟩
        | succ m ih =>
          obtain ⟨W, hW, hWY, hWs⟩ := ih
          obtain ⟨W', hW', hWW, x, hx, hs⟩ := exists_settles hC hFin hD hDF hW ht
            ((hX.thin_le hC ht hW (hWY.trans hYX)).trans hp) m
          refine ⟨W', hW', hWW.trans hWY, fun i hi ↦ ?_⟩
          rcases Nat.lt_succ_iff_lt_or_eq.mp hi with hi | rfl
          · obtain ⟨x, hx, hs⟩ := hWs i hi
            exact ⟨x, hx, hs.below (hW.thin_le hC ht hW' hWW)⟩
          · exact ⟨x, hx, hs⟩
      obtain ⟨W, hW, hWY, hWs⟩ := key m
      refine ⟨W, hSi.mpr ⟨hW, hWY.trans hYX⟩, hWY, fun i hi a _ hia haj ↦ ?_⟩
      obtain ⟨i, rfl⟩ := mem_omega_iff.mp hi
      obtain rfl := hρ.eq hia
      refine hWs i (not_le.mp fun hmi ↦ ?_)
      have := zfNat_subset_iff.mp haj
      have := hm i hmi
      omega
  have hfS (j : ℕ) := hSi.mp (apply_mem_codomain hff (zfNat_mem_omega j))
  refine ⟨f, hf, hfS, ⟨fun z hz ↦ ?_, hff.2⟩, fun j ↦ (hfs _ (zfNat_mem_omega j)).1,
    fun i j hij ↦ (hfs _ (zfNat_mem_omega j)).2 _ (zfNat_mem_omega i) _ (zfNat_mem_omega _)
      (hρ.val i) (zfNat_subset_iff.mpr hij)⟩
  obtain ⟨a, ha, b, hb, rfl⟩ := ZFSet.mem_prod.mp (hff.1 hz)
  exact ZFSet.pair_mem_prod.mpr ⟨ha, (ZFSet.mem_sep.mp hb).1⟩

end DecideSeveral

end Tree


open Forcing.Mathias

variable {J R₀ : ZFSet.{u}}

/-- A thinning property for lists of finite decisions on one positive set. -/
@[expose] public def MatrixThin (V : Set ZFSet.{u}) [TransitiveModel V] (E : ZFSet.{u}) :=
  ∀ A ∈ successors V E, ∀ F ∈ V, (∀ n, (slice F n).Finite) →
    ∀ f ∈ V, ZFSet.IsFunc A (powersetIn V F) f →
      (∀ k ∈ A, ∀ i ∈ ZFSet.omega, ∀ x y, ZFSet.pair i x ∈ apply f k →
        ZFSet.pair i y ∈ apply f k → x = y) →
      ∀ (ρ : ℕ → ℕ) R₀, Width V ρ R₀ → Grows ρ →
        ∃ B ∈ successors V E, B ⊆ A ∧ ∃ U ∈ powersetIn V F,
          (∀ i ∈ ZFSet.omega, HasInjectionIn V (sectionOf U i) (insert (apply R₀ i) (apply R₀ i))) ∧
          ∀ k ∈ B, apply f k ⊆ U

private def restricts (Q : ForcingPoset V) (D J R₀ Z t X U : ZFSet.{u}) :=
  ∀ k ∈ sectionOf X t, ∀ i ∈ ZFSet.omega, apply R₀ i ⊆ apply J (snoc t k) →
    ∃ x ∈ Z, ZFSet.pair i x ∈ U ∧ Settles Q D i x (ZFSet.pair (snoc t k) X)

private def narrow (V : Set ZFSet.{u}) (R₀ U : ZFSet.{u}) :=
  ∀ i ∈ ZFSet.omega, HasInjectionIn V (sectionOf U i) (insert (apply R₀ i) (apply R₀ i))

private def rule (Q : ForcingPoset V) (D J R₀ Z F t X : ZFSet.{u}) :=
  ∃ U ∈ powersetIn V F, narrow V R₀ U ∧ restricts Q D J R₀ Z t X U

private theorem restricts_def (Q : ForcingPoset V) (hd : D ∈ V) (hj : J ∈ V)
    (hr : R₀ ∈ V) (hz : Z ∈ V) : Definable3 V (restricts Q D J R₀ Z) := by
  have hset := definable_settles Q hd
  have hs : DefinablePred V (fun σ : ℕ → ZFSet.{u} ↦
      Settles Q D (σ 1) (σ 0) (ZFSet.pair (snoc (σ 3) (σ 2)) (σ 4))) :=
    hset.app (.var 1) (.var 0) (.pair (DefTerm.snoc (.var 3) (.var 2)) (.var 4))
  unfold restricts
  zfdef [hs,DefTerm.sectionOf (N := V) (.var 1) (.var 0),
    DefTerm.snoc (V := V) (.var 2) (.var 1)]

private theorem narrow_def (hr : R₀ ∈ V) : Definable1 V (narrow V R₀) := by
  unfold narrow
  zfdef [definable_hasInjectionIn (V := V),DefTerm.sectionOf (N := V) (.var 1) (.var 0)]

private theorem rule_hereditary (he : Enumeration V E) :
    Tree.Hereditary V (family V E) (rule (poset he) D J R₀ Z F) := by
  rintro t ht X Y hX hY hy ⟨U,hu,hn,hs⟩
  refine ⟨U,hu,hn,fun k hk i hi hle ↦ ?_⟩
  obtain ⟨x,hx,hxu,hx'⟩ := hs k (hy t ht subset_rfl hk) i hi hle
  exact ⟨x,hx,hxu,hx'.below (hX.thin_le (family_valid he)
    (snoc_mem_finSeqs ht (hY.omega hk)) hY (hy.mono (subset_snoc _ _)))⟩


private def ready (Q : ForcingPoset V) (D J R₀ Z t k H U : ZFSet.{u}) :=
  ∀ i ∈ ZFSet.omega, apply R₀ i ⊆ apply J (snoc t k) →
    ∃ x ∈ Z, ZFSet.pair i x ∈ U ∧ Settles Q D i x (ZFSet.pair (snoc t k) H)

private theorem ready_def (Q : ForcingPoset V) (hd : D ∈ V) (hj : J ∈ V)
    (hr : R₀ ∈ V) (hz : Z ∈ V) (ht : t ∈ V) : Definable3 V (ready Q D J R₀ Z t) := by
  have hset := definable_settles Q hd
  have hs : DefinablePred V (fun σ : ℕ → ZFSet.{u} ↦
      Settles Q D (σ 1) (σ 0) (ZFSet.pair (snoc t (σ 2)) (σ 3))) :=
    hset.app (.var 1) (.var 0) (.pair (DefTerm.snoc (.const ht) (.var 2)) (.var 3))
  unfold ready
  zfdef [hs,DefTerm.snoc (V := V) (.const ht) (.var 1)]

private def options (Q : ForcingPoset V) (D J R₀ Z F t X k U : ZFSet.{u}) :=
  U ⊆ ZFSet.prod ZFSet.omega Z ∧
  (∀ i ∈ ZFSet.omega, ∀ x ∈ Z, ∀ y ∈ Z, ZFSet.pair i x ∈ U → ZFSet.pair i y ∈ U → x = y) ∧
    ∃ H ∈ Tree.bodies V F, Tree.Thin (snoc t k) H X ∧ ready Q D J R₀ Z t k H U

private theorem options_exist (he : Enumeration V E) (hF : F ∈ V)
    (hfin : ∀ n, (slice F n).Finite) (hd : Table (poset he) p Z D)
    (hdf : ∀ q i x, ZFSet.pair q (ZFSet.pair i x) ∈ D → ZFSet.pair i x ∈ F)
    {ρ : ℕ → ℕ} (hρ : Width V ρ R₀) (hg : Grows ρ)
    (hj : IsInjection (finSeqs ZFSet.omega) ZFSet.omega J)
    (ht : t ∈ finSeqs ZFSet.omega) (hX : Tree.Body V (family V E) X)
    (hp : (poset he).Le (ZFSet.pair t X) p) (hk : k ∈ sectionOf X t) :
    ∃ U ∈ powersetIn V F, options (poset he) D J R₀ Z (family V E) t X k U := by
  have hC := family_valid he
  have htk := snoc_mem_finSeqs ht (hX.omega hk)
  have hle := (hX.le hC ht hX htk (.step .refl ht (hX.omega hk) hk) .refl).trans hp
  obtain ⟨m,hm⟩ := mem_omega_iff.mp (apply_mem_codomain hj.1 htk)
  obtain ⟨f,-,hfb,-,-,hfd⟩ := Tree.exists_chain hC hfin hd hdf hρ hg hX htk hle
  let H := apply f (zfNat (m+1))
  obtain ⟨hH,hx⟩ := hfb (m+1)
  let q := ZFSet.pair (snoc t k) H
  have hq : q ∈ (poset he).P := hH.mem_P hC htk
  have hqV := trans (poset he).P_mem hq
  have hZ := hd.set
  let U := ZFSet.pairSep (fun i x ↦ Settles (poset he) D i x q) ZFSet.omega Z
  have hu : U ∈ V := pairSep_mem (by zfdef [definable_settles (poset he) hd.mem]) omega_mem hZ
  have hsub : U ⊆ F := by
    intro z hz
    obtain ⟨i,-,x,-,rfl,hs⟩ := ZFSet.mem_pairSep.mp hz
    obtain ⟨w,-,hw⟩ := hs q (.refl hq)
    exact hdf _ _ _ hw
  have hsettle {i x} (h : ZFSet.pair i x ∈ U) : Settles (poset he) D i x q := by
    obtain ⟨j,-,y,-,heq,h⟩ := ZFSet.mem_pairSep.mp h
    obtain ⟨rfl,rfl⟩ := ZFSet.pair_inj.mp heq
    exact h
  refine ⟨U,(mem_powersetIn hF).mpr ⟨hu,hsub⟩,fun z hz ↦ ?_,
    fun _ _ _ _ _ _ h1 h2 ↦ Settles.unique hd (hsettle h1) (hsettle h2) hq,
    H,Tree.mem_bodies.mpr hH,hx,fun i hi hi' ↦ ?_⟩
  · obtain ⟨i,hi,x,hx,rfl,-⟩ := ZFSet.mem_pairSep.mp hz
    exact ZFSet.pair_mem_prod.mpr ⟨hi,hx⟩
  obtain ⟨i,rfl⟩ := mem_omega_iff.mp hi
  rw [hm,hρ.apply_eq] at hi'
  obtain ⟨x,hx,h⟩ := hfd i m (zfNat_subset_iff.mp hi')
  exact ⟨x,hx,ZFSet.mem_pairSep.mpr ⟨_,hi,_,hx,rfl,h⟩,h⟩


private theorem thin_matrix (he : Enumeration V E) (hc : MatrixThin V E)
    (hF : F ∈ V) (hfin : ∀ n, (slice F n).Finite) (hd : Table (poset he) p Z D)
    (hdf : ∀ q i x, ZFSet.pair q (ZFSet.pair i x) ∈ D → ZFSet.pair i x ∈ F)
    {ρ : ℕ → ℕ} (hρ : Width V ρ R₀) (hg : Grows ρ)
    (hJ : J ∈ V) (hj : IsInjection (finSeqs ZFSet.omega) ZFSet.omega J)
    (ht : t ∈ finSeqs ZFSet.omega) (hX : Tree.Body V (family V E) X)
    (hp : (poset he).Le (ZFSet.pair t X) p) :
    ∃ Y ∈ Tree.bodies V (family V E), Tree.Thin t Y X ∧ rule (poset he) D J R₀ Z F t Y := by
  have hC := family_valid he
  have htV := trans (finSeqs_mem_of_mem (omega_mem (M := V))) ht
  have hxV := hX.mem
  have hZ := hd.set
  have hbV := Tree.bodies_mem hC.mem
  have hr := ready_def (poset he) hd.mem hJ hρ.mem hZ htV
  have hA := hX.part t ht
  rw [family_section ht] at hA
  have ho : Definable2 V (options (poset he) D J R₀ Z (family V E) t X) := by
    unfold options
    zfdef [hr,Tree.definable_thin (N := V),DefTerm.snoc (V := V) (.const htV) (.var 1)]
  obtain ⟨f,hf,hff,hfr⟩ := exists_selector_of_definable (sectionOf_mem hxV htV)
    (powersetIn_mem hF) ho fun _ hk ↦ options_exist he hF hfin hd hdf hρ hg hj ht hX hp hk
  obtain ⟨B,hB,hbs,U,hu,hn,hfu⟩ := hc _ hA F hF hfin f hf hff (fun k hk i hi x y hx hy ↦
    (hfr k hk).2.1 i hi x (ZFSet.pair_mem_prod.mp ((hfr k hk).1 hx)).2
      y (ZFSet.pair_mem_prod.mp ((hfr k hk).1 hy)).2 hx hy) ρ R₀ hρ hg
  have hb : B ∈ sectionOf (family V E) t := by rwa [family_section ht]
  obtain ⟨Y,hY,hy,hYB,hg'⟩ := hX.exists_glue hC ht hb hbs
    (Q := fun k H ↦ ready (poset he) D J R₀ Z t k H (apply f k)) (by zfdef [hr]) fun k hk ↦ by
      obtain ⟨H,hH,h⟩ := (hfr k (hbs hk)).2.2
      exact ⟨H,Tree.mem_bodies.mp hH,h⟩
  refine ⟨Y,Tree.mem_bodies.mpr hY,hy,U,hu,hn,fun k hk i hi hij ↦ ?_⟩
  rw [hYB] at hk
  obtain ⟨H,hH,hr,hth⟩ := hg' k hk
  obtain ⟨x,hx,hx',hxs⟩ := hr i hi hij
  exact ⟨x,hx,hfu k hk hx',
    hxs.below (hH.thin_le hC (snoc_mem_finSeqs ht (hX.omega (hbs hk))) hY hth)⟩


private theorem fused_matrix (he : Enumeration V E) (hc : MatrixThin V E)
    (hF : F ∈ V) (hfin : ∀ n, (slice F n).Finite) (hd : Table (poset he) p Z D)
    (hdf : ∀ q i x, ZFSet.pair q (ZFSet.pair i x) ∈ D → ZFSet.pair i x ∈ F)
    {ρ : ℕ → ℕ} (hρ : Width V ρ R₀) (hg : Grows ρ)
    (hJ : J ∈ V) (hj : IsInjection (finSeqs ZFSet.omega) ZFSet.omega J)
    (hs : s ∈ finSeqs ZFSet.omega) (hX : Tree.Body V (family V E) X)
    (hp : (poset he).Le (ZFSet.pair s X) p) :
    ∃ Y, Tree.Body V (family V E) Y ∧ Tree.Thin s Y X ∧ ∃ f ∈ V,
      ∀ t ∈ finSeqs ZFSet.omega, narrow V R₀ (apply f t) ∧
        (Tree.Reach s Y t → restricts (poset he) D J R₀ Z t Y (apply f t)) := by
  have hC := family_valid he
  have hb := Tree.bodies_mem hC.mem
  have hT := finSeqs_mem_of_mem (omega_mem (M := V))
  have hsV := trans hT hs
  have hP := powersetIn_mem hF
  have hr := restricts_def (poset he) hd.mem hJ hρ.mem hd.set
  have hn := narrow_def hρ.mem
  have hR : Definable2 V (rule (poset he) D J R₀ Z F) := by unfold rule; zfdef [hr,hn]
  obtain ⟨Y,hY,hy,hf⟩ := hX.fusion hs hR (rule_hereditary he) hb
    (fun _ h ↦ Tree.mem_bodies.mp h) (Tree.mem_bodies.mpr hX) fun t ht hst H hH hx ↦
      thin_matrix he hc hF hfin hd hdf hρ hg hJ hj ht (Tree.mem_bodies.mp hH)
        ((hX.le hC hs (Tree.mem_bodies.mp hH) ht hst hx).trans hp)
  have hyV := hY.mem
  obtain ⟨f,hfV,-,hf'⟩ := exists_selector_of_definable hT hP
    (P := fun t U ↦ narrow V R₀ U ∧ (Tree.Reach s Y t → restricts (poset he) D J R₀ Z t Y U))
    (by zfdef [hn,hr,Tree.definable_reach (N := V)]) fun t ht ↦ by
      by_cases h : Tree.Reach s Y t
      · obtain ⟨U,hu,hn,hr⟩ := hf t ht h
        exact ⟨U,hu,hn,fun _ ↦ hr⟩
      obtain ⟨U,hu,hn,-⟩ := hf s hs .refl
      exact ⟨U,hu,hn,fun ht ↦ (h ht).elim⟩
  exact ⟨Y,hY,hy,f,hfV,hf'⟩

private def low (J s : ZFSet.{u}) (n : ℕ) : Set ZFSet.{u} :=
  {t | t ∈ finSeqs ZFSet.omega ∧ (t = s ∨ apply J t ∈ zfNat n)}

private theorem low_card (hj : IsInjection (finSeqs ZFSet.omega) ZFSet.omega J) (s : ZFSet.{u})
    (n : ℕ) : (low J s n).encard ≤ (n : ℕ∞) + 1 := by
  let L := {t | t ∈ finSeqs ZFSet.omega ∧ apply J t ∈ zfNat n}
  have hin : L.encard ≤ size (zfNat.{u} n) := by
    refine Set.encard_le_encard_of_injOn (f := apply J) (fun _ h ↦ h.2) ?_
    intro x hx y hy h
    exact hj.2 x hx.1 y hy.1 _ (apply_mem_codomain hj.1 hx.1)
      ((pair_mem_iff_eq_apply hj.1 hx.1).mpr rfl) ((pair_mem_iff_eq_apply hj.1 hy.1).mpr h)
  rw [size_zfNat] at hin
  have hs : low J s n ⊆ insert s L := fun _ h ↦ h.2.imp_right fun h' ↦ ⟨h.1,h'⟩
  exact (Set.encard_le_encard hs).trans ((Set.encard_insert_le _ _).trans
    (add_le_add_left hin _))


private theorem high_child (he : Enumeration V E)
    (hj : IsInjection (finSeqs ZFSet.omega) ZFSet.omega J)
    (ht : t ∈ finSeqs ZFSet.omega) (hX : Tree.Body V (family V E) X) (n : ℕ) :
    ∃ k ∈ sectionOf X t, zfNat n ⊆ apply J (snoc t k) := by
  by_contra! hn
  have hk {k} (h : k ∈ sectionOf X t) := snoc_mem_finSeqs ht (hX.omega h)
  have hle : size (sectionOf X t) ≤ size (zfNat.{u} n) := by
    refine Set.encard_le_encard_of_injOn (f := fun k ↦ apply J (snoc t k)) ?_ ?_
    · intro k h
      have := hn k h
      obtain ⟨a,ha⟩ := mem_omega_iff.mp (apply_mem_codomain hj.1 (hk h))
      rw [ha,zfNat_subset_iff] at this
      change apply J (snoc t k) ∈ zfNat n
      rw [ha,zfNat_mem_iff]
      exact not_le.mp this
    intro x hx y hy h
    exact snoc_inj ht (hX.omega hx) (hX.omega hy)
      (hj.2 _ (hk hx) _ (hk hy) _ (apply_mem_codomain hj.1 (hk hx))
        ((pair_mem_iff_eq_apply hj.1 (hk hx)).mpr rfl)
        ((pair_mem_iff_eq_apply hj.1 (hk hy)).mpr h))
  rw [size_zfNat] at hle
  have hfin := Set.encard_ne_top_iff.mp (ne_top_of_le_ne_top (ENat.natCast_ne_top n) hle)
  obtain ⟨m,hm,hb⟩ := finite_bound hfin id (fun _ h ↦ hX.omega h)
  obtain ⟨k,-,hk,hmk⟩ := hX.exists_large (family_valid he) ht hm
  exact ZFSet.mem_irrefl m (hb k hk hmk)


private theorem first_crossing {Y v : ZFSet.{u}}
    (hj : IsInjection (finSeqs ZFSet.omega) ZFSet.omega J)
    (hs : s ∈ finSeqs ZFSet.omega) (hv : v ∈ finSeqs ZFSet.omega)
    (hsv : Tree.Reach s Y v) (hvs : s ≠ v) (n : ℕ) (hn : zfNat n ⊆ apply J v) :
    ∃ t ∈ low J s n, Tree.Reach s Y t ∧ ∃ k ∈ sectionOf Y t,
      zfNat n ⊆ apply J (snoc t k) ∧ snoc t k ⊆ v := by
  have h : v ∈ low J s n ∨ ∃ t ∈ low J s n, Tree.Reach s Y t ∧
      ∃ k ∈ sectionOf Y t, zfNat n ⊆ apply J (snoc t k) ∧ snoc t k ⊆ v := by
    refine hsv.rec_on (P := fun v ↦ v ∈ low J s n ∨ ∃ t ∈ low J s n, Tree.Reach s Y t ∧
      ∃ k ∈ sectionOf Y t, zfNat n ⊆ apply J (snoc t k) ∧ snoc t k ⊆ v) hs hv
      (.inl ⟨hs,.inl rfl⟩) ?_
    intro v hv hsv k hk hky ih
    rcases ih with ih | ⟨t,ht,hst,l,hl,hjl,hlv⟩
    · have hvk := snoc_mem_finSeqs hv hk
      obtain ⟨m,hm⟩ := mem_omega_iff.mp (apply_mem_codomain hj.1 hvk)
      rcases lt_or_ge m n with h | h
      · exact .inl ⟨hvk,.inr (by rwa [hm,zfNat_mem_iff])⟩
      exact .inr ⟨v,ih,hsv,k,hky,by rwa [hm,zfNat_subset_iff],subset_rfl⟩
    exact .inr ⟨t,ht,hst,l,hl,hjl,hlv.trans (subset_snoc _ _)⟩
  exact h.resolve_left fun h ↦ ZFSet.mem_irrefl _ (hn (h.2.resolve_left (Ne.symm hvs)))

private theorem square_exp (n : ℕ) (h : 6 ≤ n) : (n+1)*(n+1) ≤ 2^n := by
  induction n, h using Nat.le_induction with
  | base => decide
  | succ n hn ih =>
    rw [pow_succ]
    nlinarith

omit [TransitiveModel V] in
private theorem slim_count {f : ZFSet.{u}}
    (hj : IsInjection (finSeqs ZFSet.omega) ZFSet.omega J)
    {ρ : ℕ → ℕ} (hr : Width V ρ R₀)
    (hf : ∀ t ∈ finSeqs ZFSet.omega, narrow V R₀ (apply f t)) (s : ZFSet.{u}) (i : ℕ) :
    (⋃ t ∈ low J s (ρ i), slice (apply f t) i).encard ≤
      (↑(ρ i) + 1 : ℕ∞) * (↑(ρ i) + 1) := by
  classical
  have hlo := low_card hj s (ρ i)
  have hfin : (low J s (ρ i)).Finite :=
    Set.encard_ne_top_iff.mp (ne_top_of_le_ne_top (by simp) hlo)
  have hlow : (hfin.toFinset.card : ℕ∞) ≤ (ρ i : ℕ∞) + 1 := by
    simpa only [Set.Finite.encard_eq_coe_toFinset_card hfin] using hlo
  have he : (⋃ t ∈ low J s (ρ i), slice (apply f t) i) =
      ⋃ t ∈ hfin.toFinset, slice (apply f t) i := by simp
  rw [he]
  refine (encard_biUnion_le _ _ ?_).trans (mul_le_mul_left hlow _)
  intro t ht
  have h := size_le_of_injection (hf t (hfin.mem_toFinset.mp ht).1 _ (zfNat_mem_omega i))
  rw [hr.apply_eq] at h
  have he' : slice (apply f t) i = {x | x ∈ sectionOf (apply f t) (zfNat i)} :=
    Set.ext fun _ ↦ mem_sectionOf.symm
  rw [he']
  exact h.trans (by rw [show insert (zfNat.{u} (ρ i)) (zfNat (ρ i)) =
    zfNat (ρ i + 1) from rfl,size_zfNat]; simp)


/-- The numbering of the nodes need not respect the tree order. At a coordinate of
logarithmic width `r`, the first crossing of `r` along a branch is preceded by
the stem or one of at most `r` nodes, each responsible for at most `r+1` values. -/
public theorem laver_of_matrix (he : Enumeration V E) (hc : MatrixThin V E) :
    HasLaverProperty (poset he) := by
  refine .of_hit fun c γ hγ hg h₁ Z p₀ D F hF hfin hd hdf hp₀ ↦ ?_
  have hC := family_valid he
  obtain ⟨J,hJ,hj⟩ := isCountableIn_finSeqs_omega (M := V)
  obtain ⟨ρ,R₀,hr,hrg,hrc⟩ := hγ.exists_log hg h₁
  obtain ⟨M,hM⟩ := hrg 6
  obtain ⟨p,hp,hpd⟩ := hd.decide_many (.refl hp₀) M
  obtain ⟨s,hs,X,hX,rfl⟩ := (Tree.mem_poset hC).mp hp.mem_left
  obtain ⟨Y,hY,hy,f,hf,hfn⟩ := fused_matrix he hc hF hfin hd hdf hr hrg hJ hj hs hX hp
  have hR := hr.mem
  have hD := hd.mem
  have hZ := hd.set
  have hS := finSeqs_mem_of_mem (omega_mem (M := V))
  have hsV := trans hS hs
  have hXv := hX.mem
  have hM' := trans (omega_mem (M := V)) (zfNat_mem_omega M)
  let S := ZFSet.pairSep (fun i x ↦
    (i ∈ zfNat M ∧ ZFSet.pair (ZFSet.pair s X) (ZFSet.pair i x) ∈ D) ∨
    (i ∉ zfNat M ∧ ∃ t ∈ finSeqs ZFSet.omega, (t = s ∨ apply J t ∈ apply R₀ i) ∧
      ZFSet.pair i x ∈ apply f t)) ZFSet.omega Z
  have hSV : S ∈ V := pairSep_mem (by zfdef) omega_mem hZ
  have hSi {i x} : ZFSet.pair i x ∈ S ↔ i ∈ ZFSet.omega ∧ x ∈ Z ∧
      ((i ∈ zfNat M ∧ ZFSet.pair (ZFSet.pair s X) (ZFSet.pair i x) ∈ D) ∨
        (i ∉ zfNat M ∧ ∃ t ∈ finSeqs ZFSet.omega, (t = s ∨ apply J t ∈ apply R₀ i) ∧
          ZFSet.pair i x ∈ apply f t)) := by
    refine ZFSet.mem_pairSep.trans ⟨?_,fun ⟨hi,hx,h⟩ ↦ ⟨_,hi,_,hx,rfl,h⟩⟩
    rintro ⟨_,hi,_,hx,heq,h⟩
    obtain ⟨rfl,rfl⟩ := ZFSet.pair_inj.mp heq
    exact ⟨hi,hx,h⟩
  have hle := hX.thin_le hC hs hY hy
  refine ⟨_,hle.trans hp,S,⟨hSV,fun z hz ↦ ?_,fun i ↦ ?_⟩,fun i hi ↦ ?_⟩
  · obtain ⟨i,hi,x,hx,rfl,-⟩ := ZFSet.mem_pairSep.mp hz
    exact ZFSet.pair_mem_prod.mpr ⟨hi,hx⟩
  · rcases lt_or_ge i M with h | h
    · have key {x} (hx : x ∈ slice S i) :
          ZFSet.pair (ZFSet.pair s X) (ZFSet.pair (zfNat i) x) ∈ D :=
        (hSi.mp hx).2.2.elim And.right fun he ↦ (he.1 (zfNat_mem_iff.mpr h)).elim
      have hsub : (slice S i).Subsingleton := fun _ hx _ hy ↦ hd.uniq _ _ _ _ (key hx) (key hy)
      exact (Set.encard_le_one_iff_subsingleton.mpr hsub).trans (by exact_mod_cast h₁ i)
    have hsub : slice S i ⊆ ⋃ t ∈ low J s (ρ i), slice (apply f t) i := by
      intro x hx
      obtain ⟨-,t,ht,ht',hxt⟩ := (hSi.mp hx).2.2.resolve_left
        (fun h' ↦ not_lt.mpr h (zfNat_mem_iff.mp h'.1))
      rw [hr.apply_eq] at ht'
      exact Set.mem_iUnion₂.mpr ⟨t,⟨ht,ht'⟩,hxt⟩
    refine (Set.encard_le_encard hsub).trans
      ((slim_count hj hr (fun _ h ↦ (hfn _ h).1) s i).trans ?_)
    exact_mod_cast (square_exp _ (hM i h)).trans (hrc i)
  obtain ⟨i,rfl⟩ := mem_omega_iff.mp hi
  intro r hr'
  rcases lt_or_ge i M with h | h
  · obtain ⟨x,hx⟩ := hpd i h
    exact ⟨r,.refl hr'.mem_left,x,hd.down _ _ _ _ hx (hr'.trans hle),
      hSi.mpr ⟨hi,(hd.sub _ _ _ hx).2.2,.inl ⟨zfNat_mem_iff.mpr h,hx⟩⟩⟩
  obtain ⟨v,hv,H,hH,rfl,hsv,hh⟩ := Tree.of_le hC hr'
  obtain ⟨k,hk,hjk⟩ := high_child he hj hv hH (ρ i)
  have hvk := snoc_mem_finSeqs hv (hH.omega hk)
  have hsw := hsv.step hv (hH.omega hk) (hh v hv subset_rfl hk)
  have hne : s ≠ snoc v k := fun h ↦ Forcing.CoidealTree.not_snoc_subset (h ▸ hsv.1)
  obtain ⟨t,ht,hst,l,hl,hlj,hlw⟩ := first_crossing hj hs hvk hsw hne _ hjk
  have htl := snoc_mem_finSeqs ht.1 (hY.omega hl)
  have htw := hst.1.trans (subset_snoc t l)
  have hw := hY.le hC htl hH hvk (hsw.of_le htw hlw) (hh.mono (subset_snoc v k))
  obtain ⟨x,hx,hxf,hx'⟩ := (hfn t ht.1).2 hst l hl _ hi (by rwa [hr.apply_eq])
  obtain ⟨w,hw',hwd⟩ := hx' _ hw
  refine ⟨w,hw'.trans (hH.le hC hv hH hvk (.step .refl hv (hH.omega hk) hk) .refl),x,hwd,
    hSi.mpr ⟨hi,hx,.inr ⟨fun h' ↦ not_lt.mpr h (zfNat_mem_iff.mp h'),t,ht.1,?_,hxf⟩⟩⟩
  rw [hr.apply_eq]
  exact ht.2


/-! ### Finite tests and thinning

A test records a finite family of reals and a lower neighbourhood. A string
bounds the first few values of each real and the lengths of neighbourhoods
needed at the first few members of a fixed countable family. -/

namespace Test

variable {A B n m b U g x y e : ZFSet.{u}}

/-- The test at a string. -/
@[expose] public def Challenge (g b s X U : ZFSet.{u}) :=
  Lower U ∧ Covers b X ∧ b ⊆ U ∧
    (∀ i ∈ ZFSet.omega, ∃ t ∈ U, Fits (apply g i) t) ∧
    ∀ i ∈ dom s, (∀ x ∈ X, apply x i ⊆ apply s i) ∧
      ∃ t ∈ U, Fits (apply g i) t ∧ dom t ⊆ apply s i

/-- A set of codes supplies letters meeting every test at the string. -/
@[expose] public def Serves (V : Set ZFSet.{u}) [TransitiveModel V] (E g b s A : ZFSet.{u}) :=
  ∀ X ∈ finSubsetsIn V (reals V), ∀ U ∈ powersetIn V strings, Challenge g b s X U →
    ∃ k ∈ A, Covers (apply E k) X ∧ apply E k ⊆ U

private theorem serves_def (he : E ∈ V) (hg : g ∈ V) (hb : b ∈ V) :
    Definable2 V (Serves V E g b) := by
  have hs := strings_mem (V := V)
  have hu := powersetIn_mem hs
  have hx := finSubsetsIn_mem (reals_mem (V := V))
  unfold Serves Challenge Lower Covers Fits
  zfdef

private theorem child_challenge (hs : s ∈ finSeqs ZFSet.omega)
    (hx : X ∈ finSubsetsIn V (reals V)) (hu : U ∈ powersetIn V strings)
    (h : Challenge g b s X U) :
    ∃ m ∈ ZFSet.omega, ∀ n ∈ ZFSet.omega, m ⊆ n → Challenge g b (snoc s n) X U := by
  obtain ⟨hl,hb,hsu,hg,h⟩ := h
  have ho := finSeqs_dom_mem_omega hs
  obtain ⟨t,ht,hft⟩ := hg _ ho
  have ht' := finSeqs_dom_mem_omega (ZFSet.sep_subset (((mem_powersetIn strings_mem).mp hu).2 ht))
  obtain ⟨a,ha,ha'⟩ := finite_bound (finite_of_mem_finSubsetsIn reals_mem hx)
    (fun x ↦ apply x (dom s)) fun _ h ↦ apply_mem_codomain
      (mem_omegaFunsIn.mp (ZFSet.sep_subset (subset_of_mem_finSubsetsIn reals_mem hx h))).2 ho
  refine ⟨_,union_mem_of_isOrdinal isOrdinal_omega ha ht',fun n hn hle ↦ ⟨hl,hb,hsu,hg,?_⟩⟩
  rw [dom_snoc hs hn]
  intro i hi
  rcases ZFSet.mem_insert_iff.mp hi with rfl | hi
  · have he := apply_eq_of_mem (finSeqs_isFunction (snoc_mem_finSeqs hs hn))
      (mem_snoc.mpr (.inl rfl))
    rw [he]
    exact ⟨fun x hx ↦ (ha' x hx).trans (fun _ h ↦ hle (ZFSet.mem_union.mpr (.inl h))),
      t,ht,hft,fun _ h ↦ hle (ZFSet.mem_union.mpr (.inr h))⟩
  have he := apply_eq_of_mem (finSeqs_isFunction (snoc_mem_finSeqs hs hn))
    (subset_snoc s n (pair_apply_mem (finSeqs_isFunction hs) hi))
  rw [he]
  exact h i hi

private theorem serving_union {B : ZFSet.{u}} (hs : s ∈ finSeqs ZFSet.omega)
    (h : ∀ m ∈ ZFSet.omega, ∃ n ∈ ZFSet.omega, m ⊆ n ∧ ∃ A, A ⊆ B ∧
      Serves V E g b (snoc s n) A) : Serves V E g b s B := by
  intro X hx U hu hc
  obtain ⟨m,hm,hm'⟩ := child_challenge hs hx hu hc
  obtain ⟨n,hn,hb,A,ha,hs⟩ := h m hm
  obtain ⟨k,hk,h⟩ := hs X hx U hu (hm' n hn hb)
  exact ⟨k,ha hk,h⟩

private def finite_drop (b g y t : ZFSet.{u}) :=
  (∃ w ∈ b, dom w ⊆ dom t ∧ Fits t w) ∨
    ∃ i ∈ ZFSet.omega, apply y i ⊆ dom t ∧ ∀ j ∈ apply y i, apply t j ⊆ apply (apply g i) j

private theorem covers_drop (hb : b ∈ letters V) (hg : g ∈ V)
    (hgf : ZFSet.IsFunc ZFSet.omega (reals V) g) (hy : y ∈ omegaFunsIn V) :
    let U := ZFSet.sep (finite_drop b g y) strings
    U ∈ powersetIn V strings ∧ Lower U ∧ b ⊆ U ∧
      ∀ i ∈ ZFSet.omega, ∃ t ∈ U, Fits (apply g i) t := by
  have hbV := trans letters_mem hb
  have hyV := (mem_omegaFunsIn.mp hy).1
  have hbs := subset_of_mem_finSubsetsIn (strings_mem (V := V)) (ZFSet.mem_sep.mp hb).1
  refine ⟨(mem_powersetIn strings_mem).mpr
    ⟨sep_mem_of_definable (by unfold finite_drop Fits; zfdef) strings_mem,ZFSet.sep_subset⟩,
    fun t ht u hu hd hf ↦ ZFSet.mem_sep.mpr ⟨hu,?_⟩,fun t ht ↦
      ZFSet.mem_sep.mpr ⟨hbs ht,.inl ⟨t,ht,subset_rfl,fun _ _ ↦ subset_rfl⟩⟩,fun i hi ↦ ?_⟩
  · rcases (ZFSet.mem_sep.mp ht).2 with ⟨w,hw,hwt,hf'⟩ | ⟨i,hi,hjt,hf'⟩
    · exact .inl ⟨w,hw,hwt.trans hd,fun j hj ↦ (hf _ (hwt hj)).trans (hf' _ hj)⟩
    exact .inr ⟨i,hi,hjt.trans hd,fun j hj ↦ (hf _ (hjt hj)).trans (hf' _ hj)⟩
  obtain ⟨t,ht,hd,hf,hf'⟩ := long_prefix (apply_mem_codomain hgf hi)
    (apply_mem_codomain (mem_omegaFunsIn.mp hy).2 hi)
  have hs := (isOrdinal_omega.mem (finSeqs_dom_mem_omega (ZFSet.sep_subset ht))).isTransitive _ hd
  exact ⟨_,ZFSet.mem_sep.mpr ⟨ht,.inr ⟨_,hi,hs,fun j hj ↦ hf' j (hs hj)⟩⟩,hf⟩



private theorem extend_real (hy : y ∈ omegaFunsIn V) (ht : t ∈ strings) :
    ∃ x ∈ reals V, Fits x t ∧ (∀ i ∈ dom t, apply t i ⊆ apply x i) ∧
      ∀ i ∈ ZFSet.omega, i ∉ dom t → apply y i ⊆ apply x i := by
  obtain ⟨h,hh,hhm,hyh⟩ := tall_above hy
  obtain ⟨hhV,hhf⟩ := mem_omegaFunsIn.mp hh
  have htV := trans (strings_mem (V := V)) ht
  obtain ⟨ht,htm⟩ := ZFSet.mem_sep.mp ht
  have hd := finSeqs_dom_mem_omega ht
  have htf := finSeqs_isFunc_dom ht
  obtain ⟨a,ha,hb⟩ := finite_bound (finite_of_mem_omega hd) (apply t)
    fun i hi ↦ apply_mem_codomain htf hi
  have haV := trans (omega_mem (M := V)) ha
  let R (i u : ZFSet.{u}) :=
    (i ∈ dom t → u = apply t i) ∧ (i ∉ dom t → u = a ∪ apply h i)
  obtain ⟨x,hx,hxf,hxr⟩ := exists_selector_of_definable
    (omega_mem (M := V)) omega_mem (P := R) (by unfold R; zfdef) fun i hi ↦ by
      by_cases hit : i ∈ dom t
      · exact ⟨_,apply_mem_codomain htf hit,fun _ ↦ rfl,fun h ↦ (h hit).elim⟩
      exact ⟨_,union_mem_of_isOrdinal isOrdinal_omega ha (apply_mem_codomain hhf hi),
        fun h ↦ (hit h).elim,fun _ ↦ rfl⟩
  have he (i) (hi : i ∈ dom t) := (hxr i (isOrdinal_omega.isTransitive _ hd hi)).1 hi
  refine ⟨x,ZFSet.mem_sep.mpr ⟨mem_omegaFunsIn.mpr ⟨hx,hxf⟩,?_⟩,
    fun i hi ↦ by rw [he i hi],fun i hi ↦ by rw [he i hi],fun i hi h ↦ ?_⟩
  · intro n hn i hi
    by_cases hnt : n ∈ dom t
    · rw [he n hnt,he i ((isOrdinal_omega.mem hd).isTransitive _ hnt hi)]
      exact htm n hnt i hi
    rw [(hxr n hn).2 hnt]
    by_cases hit : i ∈ dom t
    · rw [he i hit]
      exact fun _ h ↦ ZFSet.mem_union.mpr (.inl (hb _ hit h))
    rw [(hxr i (isOrdinal_omega.isTransitive _ hn hi)).2 hit]
    exact fun _ h ↦ ZFSet.mem_union.mpr
      ((ZFSet.mem_union.mp h).imp id (fun v ↦ (hhm n hn).2 i hi v))
  rw [(hxr i hi).2 h]
  exact fun _ h ↦ ZFSet.mem_union.mpr (.inr
    ((isOrdinal_omega.mem (apply_mem_codomain hhf hi)).isTransitive _ (hyh i hi) h))

private theorem test_family (hb : b ∈ letters V) (hy : y ∈ omegaFunsIn V) :
    ∃ X ∈ finSubsetsIn V (reals V), X ≠ ∅ ∧ Covers b X ∧
      ∀ w ∈ b, ∃ x ∈ X, ∀ i ∈ ZFSet.omega,
        (i ∈ dom w → apply w i ⊆ apply x i) ∧ (i ∉ dom w → apply y i ⊆ apply x i) := by
  classical
  obtain ⟨hb,hne⟩ := ZFSet.mem_sep.mp hb
  choose! f hf hft htf hfy using fun w (hw : w ∈ b) ↦
    extend_real hy (subset_of_mem_finSubsetsIn strings_mem hb hw)
  obtain ⟨X,hX,hX'⟩ := exists_mem_finSubsetsIn (reals_mem (V := V))
    ((finite_of_mem_finSubsetsIn strings_mem hb).image f) fun x hx ↦ by
      obtain ⟨w,hw,rfl⟩ := hx
      exact hf w hw
  refine ⟨X,hX,fun h ↦ hne ((ZFSet.eq_empty _).mpr fun w hw ↦ ZFSet.notMem_empty (f w)
    (h ▸ (hX' _).mpr ⟨w,hw,rfl⟩)),fun x hx ↦ ?_,fun w hw ↦
      ⟨_,(hX' _).mpr ⟨w,hw,rfl⟩,fun i hi ↦ ⟨htf w hw i,hfy w hw i hi⟩⟩⟩
  obtain ⟨w,hw,rfl⟩ := (hX' _).mp hx
  exact ⟨w,hw,hft w hw⟩

private theorem drop_bound (he : e ∈ letters V)
    (hs : ∀ t ∈ e, finite_drop b g y t) :
    ∃ n ∈ ZFSet.omega, ∀ t ∈ e, dom t ⊆ n ∧
      ((∃ w ∈ b, dom w ⊆ dom t ∧ Fits t w) ∨
        ∃ i ∈ n, apply y i ⊆ dom t ∧ ∀ j ∈ apply y i, apply t j ⊆ apply (apply g i) j) := by
  classical
  have hf := (ZFSet.mem_sep.mp he).1
  have h (t) (ht : t ∈ e) : ∃ i ∈ ZFSet.omega,
      (∃ w ∈ b, dom w ⊆ dom t ∧ Fits t w) ∨
        (apply y i ⊆ dom t ∧ ∀ j ∈ apply y i, apply t j ⊆ apply (apply g i) j) := by
    rcases hs t ht with hw | ⟨i,hi,hh⟩
    · exact ⟨_,ZFSet.omega_zero,.inl hw⟩
    exact ⟨i,hi,.inr hh⟩
  choose! f hfo hfi using h
  obtain ⟨n,hn,hb⟩ := finite_bound (finite_of_mem_finSubsetsIn strings_mem hf)
    (fun t ↦ dom t ∪ insert (f t) (f t)) fun t ht ↦ union_mem_of_isOrdinal isOrdinal_omega
      (finSeqs_dom_mem_omega (ZFSet.sep_subset (subset_of_mem_finSubsetsIn strings_mem hf ht)))
      (ZFSet.omega_succ (hfo t ht))
  exact ⟨n,hn,fun t ht ↦ ⟨fun _ h ↦ hb _ ht (ZFSet.mem_union.mpr (.inl h)),
    (hfi t ht).imp id fun h ↦ ⟨_,hb _ ht (ZFSet.mem_union.mpr (.inr (ZFSet.mem_insert _ _))),h⟩⟩⟩

private theorem terminal (hb : b ∈ letters V) (hg : g ∈ V)
    (hgf : ZFSet.IsFunc ZFSet.omega (reals V) g) (hy : y ∈ omegaFunsIn V)
    (hw : Witness V (decode V E A) F) (hfg : ∀ x ∈ F, ∃ i ∈ ZFSet.omega, x = apply g i) :
    ∃ n ∈ ZFSet.omega, ∃ k ∈ A, Serves V E g b (restrict y n) {k} := by
  obtain ⟨X,hX,hne,hc,hX'⟩ := test_family hb hy
  obtain ⟨hU,hl,hs,hgu⟩ := covers_drop hb hg hgf hy
  obtain ⟨e,he,heX,heU⟩ := hw _ hX hne _ hU hl (fun x hx ↦ by
    obtain ⟨i,hi,rfl⟩ := hfg x hx
    exact hgu i hi) fun x hx ↦ by
      obtain ⟨w,hw,hf⟩ := hc x hx
      exact ⟨w,hs hw,hf⟩
  obtain ⟨he,k,hk,rfl⟩ := ZFSet.mem_sep.mp he
  obtain ⟨n,hn,hb'⟩ := drop_bound (b := b) (g := g) (y := y) he fun _ ht ↦
    (ZFSet.mem_sep.mp (heU ht)).2
  have hyf := (mem_omegaFunsIn.mp hy).2
  refine ⟨n,hn,k,hk,fun Z _ U _ h ↦ ?_⟩
  obtain ⟨hl,hb,hbU,-,hz⟩ := h
  rw [dom_eq_of_isFunc (isFunc_restrict_of_subset hyf (isOrdinal_omega.isTransitive _ hn))] at hz
  have heq (i) (hi : i ∈ n) : apply (restrict y n) i = apply y i :=
    apply_restrict (isFunction_of_isFunc hyf)
      ((dom_eq_of_isFunc hyf).symm ▸ isOrdinal_omega.isTransitive _ hn hi) hi
  refine ⟨k,ZFSet.mem_singleton.mpr rfl,fun z hz' ↦ ?_,fun t ht ↦ ?_⟩
  · obtain ⟨w,hw,hzw⟩ := hb z hz'
    obtain ⟨x,hx,hm⟩ := hX' w hw
    obtain ⟨t,ht,htx⟩ := heX x hx
    refine ⟨t,ht,fun i hi ↦ (show apply z i ⊆ apply x i from ?_).trans (htx i hi)⟩
    have hin := (hb' _ ht).1 hi
    have hmi := hm i (isOrdinal_omega.isTransitive _ hn hin)
    by_cases hit : i ∈ dom w
    · exact (hzw i hit).trans (hmi.1 hit)
    exact ((hz i hin).1 _ hz').trans ((heq _ hin).symm ▸ hmi.2 hit)
  have ht' := ZFSet.sep_subset (heU ht)
  rcases (hb' _ ht).2 with ⟨w,hw,hwt,htw⟩ | ⟨i,hi,hyt,hty⟩
  · exact hl w (hbU hw) t ht' hwt htw
  obtain ⟨w,hw,hgw,hd⟩ := (hz i hi).2
  rw [heq i hi] at hd
  exact hl w hw t ht' (hd.trans hyt) fun j hj ↦ (hty j (hd hj)).trans (hgw j hj)

variable {H Q : ZFSet.{u} → ZFSet.{u} → Prop} {f C : ZFSet.{u}}

/-- Homogeneity can be expressed by containment in one of finitely many cells. -/
private def Cells (V : Set ZFSet.{u}) (A : ZFSet.{u}) (P : ZFSet.{u} → Prop) :=
  ∃ 𝒞 : Set ZFSet.{u}, 𝒞.Finite ∧ (∀ c ∈ 𝒞, c ∈ V) ∧
    ∀ B, B ⊆ A → (P B ↔ ∃ c ∈ 𝒞, B ⊆ c)

omit [TransitiveModel V] in
private theorem Cells.mono {P : ZFSet.{u} → Prop} (hc : Cells V A P)
    (ha : B ⊆ A) (hb : D ⊆ B) (h : P B) : P D := by
  obtain ⟨𝒞,-,-,ht⟩ := hc
  obtain ⟨c,hw,hs⟩ := (ht B ha).mp h
  exact (ht D (hb.trans ha)).mpr ⟨c,hw,hb.trans hs⟩

private theorem Cells.all {ι : Type*} {I : Set ι} (hI : I.Finite)
    (ha : A ∈ V) {P : ι → ZFSet.{u} → Prop} (hc : ∀ i ∈ I, Cells V A (P i)) :
    Cells V A (fun B ↦ ∀ i ∈ I, P i B) := by
  induction I,hI using Set.Finite.induction_on with
  | empty =>
    exact ⟨{A},Set.finite_singleton _,by simpa,fun B hs ↦
      ⟨fun _ ↦ ⟨_,Set.mem_singleton _,hs⟩,by simp⟩⟩
  | @insert i I _ _ ih =>
    obtain ⟨𝒞,hc₁,hc₂,hc₃⟩ := hc i (Set.mem_insert _ _)
    obtain ⟨ℰ,he₁,he₂,he₃⟩ := ih fun j hj ↦ hc _ (Set.mem_insert_of_mem _ hj)
    refine ⟨_,(hc₁.prod he₁).image (fun w ↦ w.1 ∩ w.2),fun c h ↦ ?_,fun B hs ↦ ?_⟩
    · obtain ⟨⟨a,b⟩,⟨ha,hb⟩,rfl⟩ := h
      exact inter_mem (hc₂ _ ha) (he₂ _ hb)
    constructor
    · intro h
      obtain ⟨a,ha,hs₁⟩ := (hc₃ B hs).mp (h i (Set.mem_insert _ _))
      obtain ⟨b,hb,hs₂⟩ := (he₃ B hs).mp fun j hj ↦ h _ (Set.mem_insert_of_mem _ hj)
      exact ⟨_,⟨(a,b),⟨ha,hb⟩,rfl⟩,fun _ hk ↦ ZFSet.mem_inter.mpr ⟨hs₁ hk,hs₂ hk⟩⟩
    rintro ⟨_,⟨⟨a,b⟩,⟨ha,hb⟩,rfl⟩,h⟩ j hj
    rcases Set.mem_insert_iff.mp hj with rfl | hj
    · exact (hc₃ B hs).mpr ⟨a,ha,fun _ hk ↦ (ZFSet.mem_inter.mp (h hk)).1⟩
    exact (he₃ B hs).mpr ⟨b,hb,fun _ hk ↦ (ZFSet.mem_inter.mp (h hk)).2⟩ j hj

private def Chain (V : Set ZFSet.{u}) [TransitiveModel V] (A : ZFSet.{u})
    (H : ZFSet.{u} → ZFSet.{u} → Prop)
    (C : ZFSet.{u}) :=
  C ∈ V ∧ ZFSet.IsFunc ZFSet.omega (powersetIn V A) C ∧
    (∀ i ∈ ZFSet.omega, i ≠ ∅ → H i (apply C i)) ∧
    ∀ i ∈ ZFSet.omega, ∀ j ∈ ZFSet.omega, i ⊆ j → apply C j ⊆ apply C i

private def Blocks (V : Set ZFSet.{u}) [TransitiveModel V] (A : ZFSet.{u})
    (Q : ZFSet.{u} → ZFSet.{u} → Prop)
    (m C f : ZFSet.{u}) :=
  f ∈ V ∧ ZFSet.IsFunc ZFSet.omega (powersetIn V A) f ∧
    ∀ i ∈ ZFSet.omega, (m ∈ i → apply f i ⊆ apply C i ∧ Q i (apply f i)) ∧
      (m ∉ i → apply f i = ∅)

/-- A property of sets of codes is required to pass to unions of blocks with
progressively stronger bounds, in nested homogeneous cells. -/
private structure Scheme (V : Set ZFSet.{u}) [TransitiveModel V] (A : ZFSet.{u})
    (H Q : ZFSet.{u} → ZFSet.{u} → Prop) : Prop where
  mem : A ∈ V
  hom : Definable2 V H
  good : Definable2 V Q
  cells : ∀ n ∈ ZFSet.omega, Cells V A (H n)
  single : ∀ n ∈ ZFSet.omega, ∀ i ∈ A, Q n {i}
  uniform : ∀ n ∈ ZFSet.omega, ∀ D, D ⊆ A → Q n D → H n D
  down : ∀ i ∈ ZFSet.omega, ∀ j ∈ ZFSet.omega, i ⊆ j → ∀ D, D ⊆ A → Q j D → Q i D
  glue : ∀ m ∈ ZFSet.omega, ∀ C, Chain V A H C →
    ∀ f, Blocks V A Q m C f → Q m (ZFSet.sUnion (ran f))

private theorem chain_exists (ha : A ∈ V) (hh : Definable2 V H)
    {R : ZFSet.{u} → Prop} (hr : Definable1 V R) (hra : R D) (hd : D ∈ powersetIn V A)
    (step : ∀ B ∈ powersetIn V A, R B → ∀ i ∈ ZFSet.omega,
      ∃ W ∈ powersetIn V A, W ⊆ B ∧ R W ∧ H i W) :
    ∃ C, Chain V A H C ∧ ∀ i ∈ ZFSet.omega, R (apply C i) := by
  let S := ZFSet.sep R (powersetIn V A)
  have hs : S ∈ V := sep_mem_of_definable hr (powersetIn_mem ha)
  obtain ⟨C,hC,hCf,-,hCs⟩ := exists_sequence_of_definable hs (ZFSet.mem_sep.mpr ⟨hd,hra⟩)
    (R := fun n X Y ↦ Y ⊆ X ∧ H (insert n n) Y) (by zfdef [hh])
    fun n hn X hx ↦ by
      obtain ⟨hb,hr⟩ := ZFSet.mem_sep.mp hx
      obtain ⟨W,hw,hwb,hr,hh⟩ := step X hb hr _ (ZFSet.omega_succ hn)
      exact ⟨W,ZFSet.mem_sep.mpr ⟨hw,hr⟩,hwb,hh⟩
  refine ⟨C,⟨hC,⟨fun z hz ↦ ?_,hCf.2⟩,?_,?_⟩,fun i hi ↦
    (ZFSet.mem_sep.mp (apply_mem_codomain hCf hi)).2⟩
  · obtain ⟨a,ha,b,hb,rfl⟩ := ZFSet.mem_prod.mp (hCf.1 hz)
    exact ZFSet.pair_mem_prod.mpr ⟨ha,ZFSet.sep_subset hb⟩
  · intro i hi hn
    obtain ⟨i,rfl⟩ := mem_omega_iff.mp hi
    cases i with
    | zero => exact (hn rfl).elim
    | succ i => exact (hCs _ (zfNat_mem_omega i)).2
  intro i hi j hj hj'
  obtain ⟨i,rfl⟩ := mem_omega_iff.mp hi
  obtain ⟨j,rfl⟩ := mem_omega_iff.mp hj
  have hij := zfNat_subset_iff.mp hj'
  clear hj hj'
  induction j,hij using Nat.le_induction with
  | base => exact subset_rfl
  | succ j _ ih => exact (hCs _ (zfNat_mem_omega j)).1.trans ih


private theorem mem_blocks (hf : Blocks V A Q m C f) :
    k ∈ ZFSet.sUnion (ran f) ↔ ∃ i ∈ ZFSet.omega, m ∈ i ∧ k ∈ apply f i := by
  constructor
  · intro hk
    obtain ⟨B,hB,hk⟩ := ZFSet.mem_sUnion.mp hk
    obtain ⟨i,hi⟩ := mem_ran.mp hB
    have hiω := (ZFSet.pair_mem_prod.mp (hf.2.1.1 hi)).1
    rw [(pair_mem_iff_eq_apply hf.2.1 hiω).mp hi] at hk
    refine ⟨i,hiω,Classical.byContradiction fun h ↦ ZFSet.notMem_empty k ?_,hk⟩
    rwa [← (hf.2.2 i hiω).2 h]
  rintro ⟨i,hi,-,hk⟩
  exact ZFSet.mem_sUnion.mpr ⟨_,mem_ran.mpr ⟨i,(pair_mem_iff_eq_apply hf.2.1 hi).mpr rfl⟩,hk⟩

private theorem assemble (h : Scheme V A H Q) (hm : m ∈ ZFSet.omega) (hc : Chain V A H C)
    (R : ZFSet.{u} → ZFSet.{u} → Prop) (hr : Definable2 V R)
    (step : ∀ i ∈ ZFSet.omega, m ∈ i → ∃ B ∈ powersetIn V A,
      B ⊆ apply C i ∧ Q i B ∧ R i B) :
    ∃ D ∈ powersetIn V A, Q m D ∧ ∀ i ∈ ZFSet.omega, m ∈ i → ∃ B, B ⊆ D ∧ R i B := by
  have hmV := trans (omega_mem (M := V)) hm
  have hcV := hc.1
  obtain ⟨f,hf,hff,hf'⟩ := exists_selector_of_definable omega_mem (powersetIn_mem h.mem)
    (P := fun i B ↦ (m ∈ i → B ⊆ apply C i ∧ Q i B ∧ R i B) ∧ (m ∉ i → B = ∅))
    (by zfdef [hr,h.good]) fun i hi ↦ by
      by_cases hmi : m ∈ i
      · obtain ⟨B,hB,hr⟩ := step i hi hmi
        exact ⟨B,hB,fun _ ↦ hr,fun hn ↦ (hn hmi).elim⟩
      exact ⟨_,(mem_powersetIn h.mem).mpr ⟨empty_mem V,ZFSet.empty_subset _⟩,
        fun hn ↦ (hmi hn).elim,fun _ ↦ rfl⟩
  have hb : Blocks V A Q m C f := ⟨hf,hff,fun i hi ↦
    ⟨fun hmi ↦ ⟨((hf' _ hi).1 hmi).1,((hf' _ hi).1 hmi).2.1⟩,(hf' _ hi).2⟩⟩
  refine ⟨_,(mem_powersetIn h.mem).mpr ⟨sUnion_mem (ran_mem hf),?_⟩,
    h.glue _ hm C hc f hb,fun i hi hmi ↦
      ⟨apply f i,fun _ hk ↦ (mem_blocks hb).mpr ⟨i,hi,hmi,hk⟩,((hf' i hi).1 hmi).2.2⟩⟩
  intro k hk
  obtain ⟨i,hi,-,hk⟩ := (mem_blocks hb).mp hk
  exact ((mem_powersetIn h.mem).mp (apply_mem_codomain hff hi)).2 hk

private def GoodAt (V : Set ZFSet.{u}) [TransitiveModel V] (A E g b : ZFSet.{u})
    (Q : ZFSet.{u} → ZFSet.{u} → Prop) (s : ZFSet.{u}) :=
  ∀ m ∈ ZFSet.omega, ∃ D ∈ powersetIn V A, Q m D ∧ Serves V E g b s D

private def Strong (V : Set ZFSet.{u}) [TransitiveModel V] (A E g b s : ZFSet.{u})
    (Q : ZFSet.{u} → ZFSet.{u} → Prop) (D : ZFSet.{u}) :=
  ∀ n ∈ ZFSet.omega, ∃ m ∈ ZFSet.omega, n ⊆ m ∧ ∃ k ∈ ZFSet.omega, n ⊆ k ∧
    ∃ B ∈ powersetIn V A, B ⊆ D ∧ Q m B ∧ Serves V E g b (snoc s k) B

private theorem strong_step (h : Scheme V A H Q)
    (hd : D ∈ powersetIn V A) (hs : Strong V A E g b s Q D) (hi : n ∈ ZFSet.omega) :
    ∃ W ∈ powersetIn V A, W ⊆ D ∧ Strong V A E g b s Q W ∧ H n W := by
  classical
  obtain ⟨𝒞,hfin,hv,hc⟩ := h.cells n hi
  obtain ⟨hdV,hda⟩ := (mem_powersetIn h.mem).mp hd
  suffices ∃ c ∈ 𝒞, Strong V A E g b s Q (D ∩ c) by
    obtain ⟨c,hc',hr⟩ := this
    have hsub : D ∩ c ⊆ D := fun _ hx ↦ (ZFSet.mem_inter.mp hx).1
    exact ⟨_,(mem_powersetIn h.mem).mpr ⟨inter_mem hdV (hv c hc'),hsub.trans hda⟩,hsub,hr,
      (hc _ (hsub.trans hda)).mpr ⟨c,hc',fun _ hx ↦ (ZFSet.mem_inter.mp hx).2⟩⟩
  by_contra! hbad
  unfold Strong at hbad
  push Not at hbad
  choose! f hf hno using hbad
  obtain ⟨a,ha,hf'⟩ := finite_bound hfin f hf
  obtain ⟨m,hm,hm',k,hk,hk',B,hB,hBD,hQ,hr⟩ :=
    hs _ (union_mem_of_isOrdinal isOrdinal_omega ha hi)
  have hba := hBD.trans hda
  obtain ⟨c,hc',hbc⟩ := (hc _ hba).mp (h.uniform _ hi _ hba
    (h.down _ hi _ hm (fun _ hx ↦ hm' (ZFSet.mem_union.mpr (.inr hx))) _ hba hQ))
  have hfs : f c ⊆ a ∪ n := fun _ hx ↦ ZFSet.mem_union.mpr (.inl (hf' _ hc' hx))
  exact hno c hc' m hm (hfs.trans hm') k hk (hfs.trans hk') B hB
    (fun _ hx ↦ ZFSet.mem_inter.mpr ⟨hBD hx,hbc hx⟩) hQ hr

private theorem parent_good (h : Scheme V A H Q) (he : E ∈ V) (hg : g ∈ V) (hb : b ∈ V)
    (hs : s ∈ finSeqs ZFSet.omega)
    (hc : ∀ k ∈ ZFSet.omega, GoodAt V A E g b Q (snoc s k)) :
    GoodAt V A E g b Q s := by
  have hsV := Forcing.CoidealTree.seq_mem (N := V) hs
  have hps := powersetIn_mem h.mem
  have ht := serves_def he hg hb
  have hr : Definable1 V (Strong V A E g b s Q) := by
    unfold Strong
    zfdef [ht,h.good,DefTerm.snoc (V := V) (.const hsV) (.var 1)]
  have hsa : Strong V A E g b s Q A := by
    intro n hn
    obtain ⟨B,hB,hq,hc⟩ := hc n hn n hn
    exact ⟨n,hn,subset_rfl,n,hn,subset_rfl,B,hB,((mem_powersetIn h.mem).mp hB).2,hq,hc⟩
  obtain ⟨C,hC,hC'⟩ := chain_exists h.mem h.hom hr hsa
    ((mem_powersetIn h.mem).mpr ⟨h.mem,subset_rfl⟩) fun _ hd hs _ hi ↦ strong_step h hd hs hi
  intro m hm
  let R (i B : ZFSet.{u}) := ∃ k ∈ ZFSet.omega, i ⊆ k ∧ Serves V E g b (snoc s k) B
  have hr' : Definable2 V R := by
    unfold R
    zfdef [ht,DefTerm.snoc (V := V) (.const hsV) (.var 0)]
  obtain ⟨D,hd,hq,hD⟩ := assemble h hm hC R hr' fun i hi _ ↦ by
    obtain ⟨n,hn,hin,k,hk,hik,B,hB,hbc,hq,hb⟩ := hC' i hi i hi
    exact ⟨B,hB,hbc,h.down i hi n hn hin B ((mem_powersetIn h.mem).mp hB).2 hq,k,hk,hik,hb⟩
  refine ⟨D,hd,hq,serving_union hs fun n hn ↦ ?_⟩
  have hi := union_mem_of_isOrdinal isOrdinal_omega hn (ZFSet.omega_succ hm)
  obtain ⟨B,hB,k,hk,hik,hb⟩ := hD _ hi (ZFSet.mem_union.mpr (.inr (ZFSet.mem_insert _ _)))
  exact ⟨k,hk,fun _ hx ↦ hik (ZFSet.mem_union.mpr (.inl hx)),B,hB,hb⟩

private theorem good_empty (h : Scheme V A H Q) (he : E ∈ V) (hb : b ∈ letters V) (hg : g ∈ V)
    (hgf : ZFSet.IsFunc ZFSet.omega (reals V) g)
    (hw : Witness V (decode V E A) F) (hfg : ∀ x ∈ F, ∃ i ∈ ZFSet.omega, x = apply g i) :
    GoodAt V A E g b Q ∅ := by
  have hbV := trans letters_mem hb
  have hp := powersetIn_mem h.mem
  let S := ZFSet.sep (fun s ↦ ¬ GoodAt V A E g b Q s) (finSeqs ZFSet.omega)
  have hS : S ∈ V := sep_mem_of_definable
    (by unfold GoodAt; zfdef [h.good,serves_def he hg hbV]) (finSeqs_mem_of_mem omega_mem)
  by_contra hbad
  have h0 : ∅ ∈ S := ZFSet.mem_sep.mpr ⟨empty_mem_finSeqs_omega,hbad⟩
  obtain ⟨f,hf,hff,hf0,hfs⟩ := exists_sequence_of_definable hS h0
    (R := fun _ s t ↦ ∃ k ∈ ZFSet.omega, t = snoc s k)
    (by unfold snoc; zfdef) fun _ _ s hs ↦ by
      obtain ⟨hs,hb⟩ := ZFSet.mem_sep.mp hs
      have hno := mt (parent_good h he hg hbV hs) hb
      push Not at hno
      obtain ⟨k,hk,hk'⟩ := hno
      exact ⟨_,ZFSet.mem_sep.mpr ⟨snoc_mem_finSeqs hs hk,hk'⟩,k,hk,rfl⟩
  obtain ⟨y,hy,hyf,hye⟩ := exists_selector_of_definable
    (omega_mem (M := V)) omega_mem
    (P := fun i k ↦ apply f (insert i i) = snoc (apply f i) k)
    (by unfold snoc; zfdef) hfs
  obtain ⟨n,hn,k,hk,hk'⟩ := terminal hb hg hgf (mem_omegaFunsIn.mpr ⟨hy,hyf⟩) hw hfg
  have heq (i : ℕ) : apply f (zfNat i) = restrict y (zfNat i) := by
    induction i with
    | zero => exact hf0.trans (restrict_empty_right _).symm
    | succ i ih =>
      have hi := zfNat_mem_omega.{u} i
      have hd := dom_eq_of_isFunc (isFunc_restrict_of_subset hyf
        (isOrdinal_omega.isTransitive _ hi))
      rw [show zfNat.{u} (i+1) = insert (zfNat i) (zfNat i) from rfl,hye _ hi,ih]
      ext p
      rw [mem_snoc,hd,mem_restrict,mem_restrict]
      constructor
      · rintro (rfl | ⟨hp,a,ha,b,rfl⟩)
        · exact ⟨pair_apply_mem_of_isFunc hyf hi,_,ZFSet.mem_insert _ _,_,rfl⟩
        exact ⟨hp,_,ZFSet.mem_insert_of_mem _ ha,_,rfl⟩
      rintro ⟨hp,a,ha,b,rfl⟩
      rcases ZFSet.mem_insert_iff.mp ha with rfl | ha
      · rw [(pair_mem_iff_eq_apply hyf hi).mp hp]
        exact .inl rfl
      exact .inr ⟨hp,_,ha,_,rfl⟩
  obtain ⟨n,rfl⟩ := mem_omega_iff.mp hn
  have hn' := (ZFSet.mem_sep.mp (apply_mem_codomain hff hn)).2
  rw [heq] at hn'
  exact hn' fun m hm ↦ ⟨_,(mem_powersetIn h.mem).mpr
    ⟨singleton_mem (trans h.mem hk),fun _ hx ↦ (ZFSet.mem_singleton.mp hx).symm ▸ hk⟩,
      h.single _ hm k hk,hk'⟩

private theorem Scheme.restrict (h : Scheme V A H Q) (hd : D ∈ powersetIn V A) :
    Scheme V D H Q := by
  obtain ⟨hd,hda⟩ := (mem_powersetIn h.mem).mp hd
  have hs : powersetIn V D ⊆ powersetIn V A := fun _ hx ↦ by
    obtain ⟨hx,hxs⟩ := (mem_powersetIn hd).mp hx
    exact (mem_powersetIn h.mem).mpr ⟨hx,hxs.trans hda⟩
  refine ⟨hd,h.hom,h.good,fun n hn ↦ ?_,fun n hn _ hi ↦ h.single _ hn _ (hda hi),
    fun n hn _ hb ↦ h.uniform _ hn _ (hb.trans hda),
    fun i hi j hj hij _ hb ↦ h.down _ hi _ hj hij _ (hb.trans hda),?_⟩
  · obtain ⟨𝒞,hc,hv,hc'⟩ := h.cells n hn
    exact ⟨𝒞,hc,hv,fun B hb ↦ hc' B (hb.trans hda)⟩
  rintro m hm C ⟨hc,hcf,hch⟩ f ⟨hf,hff,hfh⟩
  exact h.glue _ hm C ⟨hc,isFunc_mono_right hcf hs,hch⟩ f ⟨hf,isFunc_mono_right hff hs,hfh⟩

private theorem collect (R : ZFSet.{u} → ZFSet.{u} → Prop) (hr : Definable2 V R)
    (hs : ∀ i ∈ ZFSet.omega, ∃ Y ∈ powersetIn V (reals V), IsCountableIn V Y ∧ R i Y)
    (hx : x ∈ reals V) :
    ∃ Z ∈ powersetIn V (reals V), IsCountableIn V Z ∧ x ∈ Z ∧
      ∀ i ∈ ZFSet.omega, ∃ Y, Y ⊆ Z ∧ R i Y := by
  obtain ⟨f,hf,hff,hfr⟩ := exists_selector_of_definable omega_mem (powersetIn_mem reals_mem)
    (P := fun i Y ↦ IsCountableIn V Y ∧ R i Y)
    (by zfdef [hr,definable1_isCountableIn (M := V)]) hs
  have hxV := trans reals_mem hx
  have hu := sUnion_mem (ran_mem hf)
  refine ⟨_,(mem_powersetIn reals_mem).mpr ⟨insert_mem hxV hu,?_⟩,
    isCountableIn_insert hxV hu ?_,ZFSet.mem_insert _ _,fun i hi ↦
      ⟨apply f i,fun _ h ↦ ZFSet.mem_insert_of_mem _ (ZFSet.mem_sUnion.mpr
        ⟨_,apply_mem_ran_of_isFunc hff hi,h⟩),(hfr _ hi).2⟩⟩
  · intro z hz
    rcases ZFSet.mem_insert_iff.mp hz with rfl | hz
    · exact hx
    obtain ⟨Y,hY,hy⟩ := ZFSet.mem_sUnion.mp hz
    exact ((mem_powersetIn reals_mem).mp (ran_subset_of_isFunc hff hY)).2 hy
  refine isCountableIn_sUnion_of_isCountableIn (ran_mem hf)
    (isCountableIn_ran omega_mem isCountableIn_omega hf hff) fun Y hY ↦ ?_
  obtain ⟨i,hi⟩ := mem_ran.mp hY
  have hiω := (ZFSet.pair_mem_prod.mp (hff.1 hi)).1
  rw [(pair_mem_iff_eq_apply hff hiω).mp hi]
  exact (hfr _ hiω).1

private theorem positive_step (h : Scheme V A H Q) (he : Enumeration V E)
    (hd : D ∈ powersetIn V A) (hs : D ∈ successors V E) (hi : n ∈ ZFSet.omega) :
    ∃ W ∈ powersetIn V A, W ⊆ D ∧ W ∈ successors V E ∧ H n W := by
  obtain ⟨𝒞,hfin,hv,hc⟩ := h.cells n hi
  have hsplit := splitting he
  have hsub := ((mem_powersetIn h.mem).mp hd).2
  have hcover (k) (hk : k ∈ D) : ∃ c ∈ 𝒞, k ∈ c := by
    have hk' : ({k} : ZFSet.{u}) ⊆ A := fun _ hx ↦ (ZFSet.mem_singleton.mp hx).symm ▸ hsub hk
    obtain ⟨c,hc',hs⟩ := (hc _ hk').mp (h.uniform n hi _ hk' (h.single n hi k (hsub hk)))
    exact ⟨c,hc',hs (ZFSet.mem_singleton.mpr rfl)⟩
  suffices ∃ W, W ⊆ D ∧ W ∈ successors V E ∧ ∃ c ∈ 𝒞, W ⊆ c by
    obtain ⟨W,hwd,hw,hc'⟩ := this
    exact ⟨W,(mem_powersetIn h.mem).mpr ⟨hsplit.trans_mem hw,hwd.trans hsub⟩,hwd,hw,
      (hc W (hwd.trans hsub)).mpr hc'⟩
  clear hc hd hsub
  induction 𝒞,hfin using Set.Finite.induction_on generalizing D with
  | empty =>
    obtain ⟨i,hi,-⟩ := (hsplit.inf _ hs).2 _ ZFSet.omega_zero
    obtain ⟨c,hc,-⟩ := hcover i hi
    exact (Set.notMem_empty c hc).elim
  | @insert c 𝒞 _ _ ih =>
    rcases hsplit.split _ hs c (hv _ (Set.mem_insert _ _)) with hw | hw
    · exact ⟨_,fun _ h ↦ (ZFSet.mem_inter.mp h).1,hw,c,Set.mem_insert _ _,
        fun _ h ↦ (ZFSet.mem_inter.mp h).2⟩
    obtain ⟨W,hW,hw,d,hd,hwd⟩ := ih hw (fun _ hh ↦ hv _ (Set.mem_insert_of_mem _ hh))
      fun k hk ↦ by
        obtain ⟨hk,hkc⟩ := ZFSet.mem_sdiff.mp hk
        obtain ⟨d,hd,hkd⟩ := hcover k hk
        rcases Set.mem_insert_iff.mp hd with rfl | hd
        · exact (hkc hkd).elim
        exact ⟨d,hd,hkd⟩
    exact ⟨W,fun _ hk ↦ (ZFSet.mem_sdiff.mp (hW hk)).1,hw,d,Set.mem_insert_of_mem _ hd,hwd⟩

private theorem common_witness (he : Enumeration V E) (hc : C ∈ V)
    (hs : ∀ i ∈ ZFSet.omega, apply C i ∈ successors V E) :
    ∃ F ∈ powersetIn V (reals V), IsCountableIn V F ∧ F ≠ ∅ ∧
      ∀ i ∈ ZFSet.omega, Witness V (decode V E (apply C i)) F := by
  let R (i Y : ZFSet.{u}) := ∃ B ∈ powersetIn V (letters V),
    (∀ e ∈ letters V, e ∈ B ↔ ∃ k ∈ apply C i, e = apply E k) ∧ Witness V B Y
  have hr : Definable2 V R := by
    have hE := he.1
    have hL := letters_mem (V := V)
    have hp := powersetIn_mem hL
    have hX := finSubsetsIn_mem (reals_mem (V := V))
    have hU := powersetIn_mem (strings_mem (V := V))
    have hS := strings_mem (V := V)
    unfold R Witness Lower Covers Fits
    zfdef
  obtain ⟨x,hx⟩ := has_real (V := V)
  obtain ⟨F,hF,hFc,hxF,h⟩ := collect R hr (fun i hi ↦ by
    obtain ⟨hd,-,Y,hy,hyc,hw⟩ := (mem_successors he).mp (hs _ hi)
    exact ⟨Y,hy,hyc,_,(mem_powersetIn letters_mem).mpr
      ⟨decode_mem he hd,ZFSet.sep_subset⟩,fun _ he' ↦
        ⟨fun h ↦ (ZFSet.mem_sep.mp h).2,fun h ↦ ZFSet.mem_sep.mpr ⟨he',h⟩⟩,hw⟩) hx
  refine ⟨F,hF,hFc,fun h ↦ ZFSet.notMem_empty x (h ▸ hxF),fun i hi ↦ ?_⟩
  obtain ⟨Y,hY,B,hB,heq,hw⟩ := h _ hi
  have heq' : decode V E (apply C i) = B := ZFSet.ext fun e ↦ by
    rw [decode,ZFSet.mem_sep]
    have hs := ((mem_powersetIn letters_mem).mp hB).2
    exact ⟨fun h ↦ (heq e h.1).mpr h.2,fun h ↦ ⟨hs h,(heq e (hs h)).mp h⟩⟩
  rw [heq']
  exact fun X hX hne U hU hl hc ↦ hw X hX hne U hU hl (hc.mono hY)

private theorem thin (h : Scheme V A H Q) (he : Enumeration V E) (ha : A ∈ successors V E) :
    ∃ B ∈ successors V E, B ⊆ A ∧ Q ∅ B := by
  have hsu := successors_mem he
  obtain ⟨C,hC,hpos⟩ := chain_exists h.mem h.hom
    (R := fun B ↦ B ∈ successors V E) (by zfdef) ha
    ((mem_powersetIn h.mem).mpr ⟨h.mem,subset_rfl⟩) fun _ hd hs _ hi ↦ positive_step h he hd hs hi
  obtain ⟨F,hF,hFc,hne,hw⟩ := common_witness he hC.1 hpos
  obtain ⟨hFV,hFs⟩ := (mem_powersetIn reals_mem).mp hF
  obtain ⟨g,hg,hgf,hgo⟩ := ((isCountableIn_iff_empty_or_surj hFV).mp hFc).resolve_left hne
  have hfg (x) (hx : x ∈ F) : ∃ i ∈ ZFSet.omega, x = apply g i := by
    obtain ⟨i,hi,hix⟩ := hgo x hx
    exact ⟨i,hi,(pair_mem_iff_eq_apply hgf hi).mp hix⟩
  let R (i B : ZFSet.{u}) := ∃ j ∈ ZFSet.omega, i = insert j j ∧ Serves V E g (apply E j) ∅ B
  have hr : Definable2 V R := by
    have hE := he.1
    have hX := finSubsetsIn_mem (reals_mem (V := V))
    have hU := powersetIn_mem (strings_mem (V := V))
    have hS := strings_mem (V := V)
    unfold R Serves Challenge Lower Covers Fits
    zfdef
  obtain ⟨B,hB,hq,hr'⟩ := assemble h ZFSet.omega_zero hC R hr fun i hi hne ↦ by
    obtain ⟨i,rfl⟩ := mem_omega_iff.mp hi
    cases i with
    | zero => exact (ZFSet.notMem_empty _ hne).elim
    | succ i =>
      have hj := zfNat_mem_omega.{u} i
      have hd := apply_mem_codomain hC.2.1 hi
      have h' := h.restrict hd
      obtain ⟨D,hd',hq,hs⟩ := good_empty h' he.1 (apply_mem_codomain he.2.1 hj) hg
        (isFunc_mono_right hgf hFs) (hw _ hi) hfg _ hi
      obtain ⟨hdV,hds⟩ := (mem_powersetIn h'.mem).mp hd'
      exact ⟨D,(mem_powersetIn h.mem).mpr
        ⟨hdV,hds.trans ((mem_powersetIn h.mem).mp hd).2⟩,hds,hq,_,hj,rfl,hs⟩
  obtain ⟨hBV,hba⟩ := (mem_powersetIn h.mem).mp hB
  refine ⟨B,(mem_successors he).mpr ⟨hBV,hba.trans ((mem_successors he).mp ha).2.1,F,hF,hFc,?_⟩,
    hba,hq⟩
  intro X hx hne U hu hl hUF hUX
  obtain ⟨b,hb,hbx,hbu⟩ := subletter hx hne ((mem_powersetIn strings_mem).mp hu).2 hUX
  obtain ⟨j,hj,hjb⟩ := he.2.2 b hb
  obtain ⟨j,rfl⟩ := mem_omega_iff.mp hj
  obtain ⟨D,hd,i,hi,heq,hs⟩ := hr' _ (zfNat_mem_omega (j+1))
    (zfNat_mem_iff.mpr (Nat.zero_lt_succ j))
  obtain ⟨i,rfl⟩ := mem_omega_iff.mp hi
  have hij : j = i := by
    have heq' : zfNat.{u} (j+1) ⊆ zfNat (i+1) := heq ▸ subset_rfl
    have heq'' : zfNat.{u} (i+1) ⊆ zfNat (j+1) := heq ▸ subset_rfl
    exact Nat.succ.inj (le_antisymm (zfNat_subset_iff.mp heq') (zfNat_subset_iff.mp heq''))
  subst i
  rw [← (pair_mem_iff_eq_apply he.2.1 hj).mp hjb] at hs
  obtain ⟨k,hk,h⟩ := hs X hx U hu ⟨hl,hbx,hbu,
    fun _ hi ↦ hUF _ (apply_mem_codomain hgf hi),by rw [dom_empty]; simp⟩
  exact ⟨_,ZFSet.mem_sep.mpr
    ⟨apply_mem_codomain he.2.1 (((mem_successors he).mp ha).2.1 (hba (hd hk))),k,hd hk,rfl⟩,h⟩

/-! ### Thinning chosen strings

Homogeneity tests whether a string has a value at most a given integer in
a given coordinate. In a nested chain passing more and more of these tests,
at most one extra real is needed to control the union. -/

variable {W T i j p : ZFSet.{u}}

private def agree (P : ZFSet.{u} → Prop) (B : ZFSet.{u}) :=
  ∀ k ∈ B, ∀ l ∈ B, P k → P l

private theorem cells_agree (ha : A ∈ V) {P : ZFSet.{u} → Prop} (hp : Definable1 V P) :
    Cells V A (agree P) := by
  let c := ZFSet.sep P A
  have hc : c ∈ V := sep_mem_of_definable hp ha
  refine ⟨{c,A \ c},Set.finite_insert.mpr (Set.finite_singleton _),fun d hd ↦ ?_,
    fun B hs ↦ ⟨fun h ↦ ?_,?_⟩⟩
  · simp only [Set.mem_insert_iff,Set.mem_singleton_iff] at hd
    rcases hd with rfl | rfl
    · exact hc
    exact sdiff_mem ha hc
  · by_cases hb : ∃ k ∈ B, P k
    · obtain ⟨k,hk,hp⟩ := hb
      exact ⟨c,Set.mem_insert _ _,fun l hl ↦ ZFSet.mem_sep.mpr ⟨hs hl,h _ hk l hl hp⟩⟩
    exact ⟨A \ c,by simp,fun k hk ↦ ZFSet.mem_sdiff.mpr ⟨hs hk,fun h ↦
      hb ⟨k,hk,(ZFSet.mem_sep.mp h).2⟩⟩⟩
  rintro ⟨d,hd,h⟩ k hk l hl hp
  simp only [Set.mem_insert_iff,Set.mem_singleton_iff] at hd
  rcases hd with rfl | rfl
  · exact (ZFSet.mem_sep.mp (h hl)).2
  exact ((ZFSet.mem_sdiff.mp (h hk)).2 (ZFSet.mem_sep.mpr ⟨hs hk,hp⟩)).elim

private def Fixed (W m B : ZFSet.{u}) :=
  ∀ i ∈ m, ∀ j ∈ m, agree
    (fun k ↦ i ∈ dom (apply W k) ∧ apply (apply W k) i ⊆ j) B

private def Supports (V : Set ZFSet.{u}) [TransitiveModel V] (W B Y : ZFSet.{u}) :=
  ∀ T ∈ powersetIn V strings, (∀ t ∈ T, ∃ k ∈ B, t = apply W k) →
    (∃ x ∈ reals V, Approaches T x) → ∃ y ∈ Y, Approaches T y

private def CompactPart (V : Set ZFSet.{u}) [TransitiveModel V] (W m B : ZFSet.{u}) :=
  Fixed W m B ∧ ∃ Y ∈ powersetIn V (reals V), IsCountableIn V Y ∧ Supports V W B Y

private theorem supports_def (hw : W ∈ V) : Definable2 V (Supports V W) := by
  have hS := powersetIn_mem (strings_mem (V := V))
  have hR := reals_mem (V := V)
  unfold Supports Approaches
  zfdef

private theorem support_empty {B : ZFSet.{u}} (h : B = ∅) : Supports V W B ∅ := by
  rintro T _ ht ⟨x,_,hx⟩
  obtain ⟨t,ht',-⟩ := hx _ ZFSet.omega_zero
  obtain ⟨k,hk,-⟩ := ht _ ht'
  exact (ZFSet.notMem_empty k (h ▸ hk)).elim

private theorem fixed_cells (ha : A ∈ V) (hw : W ∈ V) (hm : m ∈ ZFSet.omega) :
    Cells V A (Fixed W m) := by
  have hω := isOrdinal_omega.isTransitive _ hm
  have hfin := finite_of_mem_omega hm
  unfold Fixed
  refine Cells.all hfin ha fun i hi ↦ Cells.all hfin ha fun j hj ↦ cells_agree ha ?_
  have hiV := trans (omega_mem (M := V)) (hω hi)
  have hjV := trans (omega_mem (M := V)) (hω hj)
  zfdef

private noncomputable def chosen (W B T : ZFSet.{u}) :=
  ZFSet.sep (fun t ↦ ∃ k ∈ B, t = apply W k) T

private theorem on_tails (hc : Chain V A H C) (hf : Blocks V A Q m C f)
    (ht : ∀ t ∈ T, ∃ k ∈ ZFSet.sUnion (ran f), t = apply W k) (hx : Approaches T x)
    (hno : ∀ j ∈ ZFSet.omega, ¬ Approaches (chosen W (apply f j) T) x)
    (hi : i ∈ ZFSet.omega) : Approaches (chosen W (apply C i) T) x := by
  classical
  unfold Approaches at hno
  push Not at hno
  choose! l hl hl' using hno
  obtain ⟨a,ha,ha'⟩ := finite_bound (finite_of_mem_omega hi) l fun j hj ↦
    hl j (isOrdinal_omega.isTransitive _ hi hj)
  intro n hn
  obtain ⟨t,ht',hd,hxt⟩ := hx _ (union_mem_of_isOrdinal isOrdinal_omega hn ha)
  obtain ⟨k,hk,rfl⟩ := ht _ ht'
  obtain ⟨j,hj,hmj,hk⟩ := (mem_blocks hf).mp hk
  have hij : i ⊆ j := by
    obtain ⟨i,rfl⟩ := mem_omega_iff.mp hi
    obtain ⟨j,rfl⟩ := mem_omega_iff.mp hj
    apply zfNat_subset_iff.mpr
    by_contra! hlt
    have hle : l (zfNat j) ⊆ n ∪ a := fun _ h ↦
      ZFSet.mem_union.mpr (.inr (ha' _ (zfNat_mem_iff.mpr hlt) h))
    obtain ⟨p,hp,hp'⟩ := hl' _ hj _
      (ZFSet.mem_sep.mpr ⟨ht',k,hk,rfl⟩) (hle.trans hd)
    exact hp' (hxt _ (hle hp))
  have hk' := hc.2.2.2 _ hi _ hj hij (((hf.2.2 _ hj).1 hmj).1 hk)
  exact ⟨_,ZFSet.mem_sep.mpr ⟨ht',k,hk',rfl⟩,
    fun _ hn ↦ hd (ZFSet.mem_union.mpr (.inl hn)),
    fun _ hn ↦ hxt _ (ZFSet.mem_union.mpr (.inl hn))⟩

private theorem tail_bound (hc : Chain V A (Fixed W) C)
    (hy : y ∈ reals V) (hy' : ∀ i ∈ ZFSet.omega, Approaches (chosen W (apply C i) strings) y)
    (hx : ∀ i ∈ ZFSet.omega, Approaches (chosen W (apply C i) T) x) :
    Approaches T y := by
  intro n hn
  obtain ⟨hyf,hym⟩ := ZFSet.mem_sep.mp hy
  have hi := union_mem_of_isOrdinal isOrdinal_omega (ZFSet.omega_succ hn)
    (ZFSet.omega_succ (apply_mem_codomain (mem_omegaFunsIn.mp hyf).2 hn))
  have hni : n ∈ insert n n ∪ insert (apply y n) (apply y n) :=
    ZFSet.mem_union.mpr (.inl (ZFSet.mem_insert _ _))
  have hh := hc.2.2.1 _ hi fun h ↦ ZFSet.notMem_empty n (h ▸ hni)
  obtain ⟨t,ht,hd,-⟩ := hx _ hi n hn
  obtain ⟨s,hs,hsd,hsy⟩ := hy' _ hi n hn
  obtain ⟨ht,k,hk,rfl⟩ := ZFSet.mem_sep.mp ht
  obtain ⟨-,l,hl,rfl⟩ := ZFSet.mem_sep.mp hs
  refine ⟨_,ht,hd,fun j hj ↦ ?_⟩
  have hji := (isOrdinal_omega.mem hi).isTransitive _ hni hj
  have hyi : apply y j ∈ insert n n ∪ insert (apply y n) (apply y n) := by
    apply ZFSet.mem_union.mpr
    right
    obtain ⟨a,ha⟩ := mem_omega_iff.mp (apply_mem_codomain (mem_omegaFunsIn.mp hyf).2
      (isOrdinal_omega.isTransitive _ hn hj))
    obtain ⟨b,hb⟩ := mem_omega_iff.mp (apply_mem_codomain (mem_omegaFunsIn.mp hyf).2 hn)
    have hs := hym n hn j hj
    rw [ha,hb,zfNat_subset_iff] at hs
    rw [ha,hb]
    exact zfNat_mem_iff.mpr (Nat.lt_succ_of_le hs)
  exact (hh j hji _ hyi l hl k hk ⟨hsd hj,hsy j hj⟩).2

private theorem compact_glue (ha : A ∈ V) (hw : W ∈ V) (hm : m ∈ ZFSet.omega)
    (hc : Chain V A (Fixed W) C) (hf : Blocks V A (CompactPart V W) m C f) :
    CompactPart V W m (ZFSet.sUnion (ran f)) := by
  have hfa (j) (hj : j ∈ ZFSet.omega) :=
    ((mem_powersetIn ha).mp (apply_mem_codomain hf.2.1 hj)).1
  have hr : ∃ y ∈ reals V, (∃ z ∈ reals V,
      ∀ i ∈ ZFSet.omega, Approaches (chosen W (apply C i) strings) z) →
      ∀ i ∈ ZFSet.omega, Approaches (chosen W (apply C i) strings) y := by
    by_cases h : ∃ z ∈ reals V, ∀ i ∈ ZFSet.omega, Approaches (chosen W (apply C i) strings) z
    · obtain ⟨z,hz,h⟩ := h
      exact ⟨z,hz,fun _ ↦ h⟩
    obtain ⟨z,hz⟩ := has_real (V := V)
    exact ⟨z,hz,fun h' ↦ (h h').elim⟩
  obtain ⟨y,hy,hy'⟩ := hr
  have hfV := hf.1
  obtain ⟨Z,hZ,hZc,hyZ,hZ'⟩ := collect (fun i Y ↦ Supports V W (apply f i) Y)
    (by zfdef [supports_def hw]) (fun i hi ↦ by
      by_cases h : m ∈ i
      · exact ((hf.2.2 i hi).1 h).2.2
      exact ⟨_,(mem_powersetIn reals_mem).mpr ⟨empty_mem _,ZFSet.empty_subset _⟩,
        isCountableIn_empty,support_empty ((hf.2.2 i hi).2 h)⟩) hy
  constructor
  · have hs : ZFSet.sUnion (ran f) ⊆ apply C (insert m m) := by
      intro k hk
      obtain ⟨j,hj,hmj,hk⟩ := (mem_blocks hf).mp hk
      have hsub : insert m m ⊆ j := fun _ h ↦ (ZFSet.mem_insert_iff.mp h).elim
        (fun he ↦ he.symm ▸ hmj) (fun h ↦ (isOrdinal_omega.mem hj).isTransitive _ hmj h)
      exact hc.2.2.2 _ (ZFSet.omega_succ hm) j hj hsub (((hf.2.2 j hj).1 hmj).1 hk)
    have hh := hc.2.2.1 _ (ZFSet.omega_succ hm)
      (fun h ↦ ZFSet.notMem_empty m (h ▸ ZFSet.mem_insert m m))
    exact fun i hi j hj _ hk _ hl ↦ hh i (ZFSet.mem_insert_of_mem _ hi) j
      (ZFSet.mem_insert_of_mem _ hj) _ (hs hk) _ (hs hl)
  refine ⟨Z,hZ,hZc,?_⟩
  rintro T ht hs ⟨x,hx,hxt⟩
  obtain ⟨htV,hts⟩ := (mem_powersetIn strings_mem).mp ht
  by_cases h : ∃ i ∈ ZFSet.omega, Approaches (chosen W (apply f i) T) x
  · obtain ⟨i,hi,hi'⟩ := h
    obtain ⟨Y,hY,hY'⟩ := hZ' _ hi
    have hiV := hfa i hi
    have hT : chosen W (apply f i) T ∈ powersetIn V strings :=
      (mem_powersetIn strings_mem).mpr ⟨sep_mem_of_definable (by zfdef) htV,
        ZFSet.sep_subset.trans hts⟩
    obtain ⟨z,hz,hz'⟩ := hY' _ hT (fun _ h ↦ (ZFSet.mem_sep.mp h).2) ⟨x,hx,hi'⟩
    refine ⟨z,hY hz,fun k hk ↦ ?_⟩
    obtain ⟨t,ht,h⟩ := hz' k hk
    exact ⟨t,ZFSet.sep_subset ht,h⟩
  push Not at h
  have ht' (i) (hi : i ∈ ZFSet.omega) := on_tails hc hf hs hxt h hi
  refine ⟨y,hyZ,tail_bound hc hy (hy' ⟨x,hx,fun i hi k hk ↦ ?_⟩) ht'⟩
  obtain ⟨t,ht,ht'⟩ := ht' _ hi _ hk
  obtain ⟨ht,hs⟩ := ZFSet.mem_sep.mp ht
  exact ⟨t,ZFSet.mem_sep.mpr ⟨hts ht,hs⟩,ht'⟩

private theorem compact_scheme (ha : A ∈ V) (hw : W ∈ V) (hwf : ZFSet.IsFunc A strings W) :
    Scheme V A (Fixed W) (CompactPart V W) where
  mem := ha
  hom := by unfold Fixed agree; zfdef
  good := by
    have hr := powersetIn_mem (reals_mem (V := V))
    unfold CompactPart Fixed agree
    zfdef [supports_def hw,definable1_isCountableIn (M := V)]
  cells := fun _ hm ↦ fixed_cells ha hw hm
  single := by
    intro n _ i hi
    refine ⟨fun _ _ _ _ k hk l hl ↦ ?_,_,(mem_powersetIn reals_mem).mpr
      ⟨empty_mem _,ZFSet.empty_subset _⟩,isCountableIn_empty,?_⟩
    · rw [ZFSet.mem_singleton.mp hk,ZFSet.mem_singleton.mp hl]
      exact id
    rintro T _ hT ⟨x,_,hx⟩
    have hd := finSeqs_dom_mem_omega (ZFSet.sep_subset (apply_mem_codomain hwf hi))
    obtain ⟨t,ht,hs,-⟩ := hx _ (ZFSet.omega_succ hd)
    obtain ⟨k,hk,rfl⟩ := hT _ ht
    rw [ZFSet.mem_singleton.mp hk] at hs
    exact (ZFSet.mem_irrefl _ (hs (ZFSet.mem_insert _ _))).elim
  uniform := fun _ _ _ _ h ↦ h.1
  down := fun _ _ _ _ hij _ _ h ↦ ⟨fun _ hi _ hj ↦ h.1 _ (hij hi) _ (hij hj),h.2⟩
  glue := fun _ hm _ hc _ hf ↦ compact_glue ha hw hm hc hf

/-- Every selection of strings on a positive set restricts to a positive set
where countably many old bounds witness all occurrences of approximation. -/
public theorem choice_thin (he : Enumeration V E) : ChoiceThin V E := by
  intro A ha W hw hwf _
  obtain ⟨B,hb,hba,-,Y,hy,hyc,hs⟩ :=
    thin (compact_scheme ((splitting he).trans_mem ha) hw hwf) he ha
  have hbV := (splitting he).trans_mem hb
  have hZ : chosen W B strings ∈ powersetIn V strings :=
    (mem_powersetIn strings_mem).mpr ⟨sep_mem_of_definable (by zfdef) strings_mem,ZFSet.sep_subset⟩
  exact ⟨B,hb,hba,Y,hy,hyc,_,hZ,fun T ht h ↦ hs T ht
    (fun _ hm ↦ (ZFSet.mem_sep.mp (h hm)).2),fun k hk ↦ ZFSet.mem_sep.mpr
      ⟨apply_mem_codomain hwf (hba hk),k,hk,rfl⟩⟩

/-! ### Thinning partial matrices

At depth `d` each row of logarithmic width `r` can use at most
`2 ^ (r - d)` values. Beyond depth `r` all blocks in the tail agree on
that row. At each earlier depth the bound doubles, allowing the first
block and the rest of the tail. -/

variable {R : ZFSet.{u}} {w : ℕ → ℕ}

private structure Matrix (V : Set ZFSet.{u}) [TransitiveModel V]
    (A F W R : ZFSet.{u}) (w : ℕ → ℕ) : Prop where
  base : A ∈ V
  mem : F ∈ V
  fin : ∀ n, (slice F n).Finite
  old : W ∈ V
  vals : ZFSet.IsFunc A (powersetIn V F) W
  single : ∀ k ∈ A, ∀ i ∈ ZFSet.omega, ∀ x y, ZFSet.pair i x ∈ apply W k →
    ZFSet.pair i y ∈ apply W k → x = y
  width : Width V w R
  grows : Grows w

private def row (W B i : ZFSet.{u}) : Set ZFSet.{u} :=
  {x | ∃ k ∈ B, ZFSet.pair i x ∈ apply W k}

private def SameRow (F W i B : ZFSet.{u}) :=
  ∀ x ∈ ran F, ∀ y ∈ ran F, x ∈ row W B i → y ∈ row W B i → x = y

private def Aligned (F W R m B : ZFSet.{u}) :=
  ∀ i ∈ ZFSet.omega, apply R i ⊆ m → SameRow F W i B

private def Capacity (V : Set ZFSet.{u}) [TransitiveModel V] (F W R m B : ZFSet.{u}) :=
  ∀ i ∈ ZFSet.omega, ∃ S ∈ V, S ⊆ ran F ∧ (∀ x ∈ ran F, x ∈ S ↔ x ∈ row W B i) ∧
    HasInjectionIn V (ZFSet.prod S (powersetIn V (m ∩ apply R i))) (powersetIn V (apply R i))

private theorem Matrix.sub (h : Matrix V A F W R w) (hk : k ∈ A) : apply W k ⊆ F :=
  ((mem_powersetIn h.mem).mp (apply_mem_codomain h.vals hk)).2

private theorem Matrix.pair (h : Matrix V A F W R w) (hb : B ⊆ A)
    (hx : x ∈ row W B i) : ZFSet.pair i x ∈ F := by
  obtain ⟨k,hk,hkx⟩ := hx
  exact h.sub (hb hk) hkx

private theorem Matrix.in_ran (h : Matrix V A F W R w) (hb : B ⊆ A)
    (hx : x ∈ row W B i) : x ∈ ran F := mem_ran.mpr ⟨_,h.pair hb hx⟩

private theorem Matrix.fin_row (h : Matrix V A F W R w) (hb : B ⊆ A) (n : ℕ) :
    (row W B (zfNat n)).Finite :=
  (h.fin n).subset fun _ hx ↦ h.pair hb hx

private theorem Matrix.one (h : Matrix V A F W R w) (hb : B ⊆ A) :
    SameRow F W i B ↔ (row W B i).encard ≤ 1 :=
  Iff.trans (show SameRow F W i B ↔
      ∀ a b, a ∈ row W B i → b ∈ row W B i → a = b from
    ⟨fun hh x y hx hy ↦ hh x (h.in_ran hb hx) y (h.in_ran hb hy) hx hy,
      fun hh x _ y _ ↦ hh x y⟩) Set.encard_le_one_iff.symm

private theorem Matrix.cells_row (h : Matrix V A F W R w) (n : ℕ) :
    Cells V A (SameRow F W (zfNat n)) := by
  let cell (x : ZFSet.{u}) := ZFSet.sep (fun k ↦
    ∀ y ∈ ran F, ZFSet.pair (zfNat n) y ∈ apply W k → x = y) A
  let I := insert (∅ : ZFSet.{u}) (slice F n)
  have hfin : I.Finite := (h.fin n).insert _
  have hr := ran_mem h.mem
  have hw := h.old
  have hn := trans (omega_mem (M := V)) (zfNat_mem_omega n)
  refine ⟨_,hfin.image cell,fun c hc ↦ ?_,fun B hb ↦ ?_⟩
  · obtain ⟨x,hx,rfl⟩ := hc
    have hxV : x ∈ V := by
      rcases Set.mem_insert_iff.mp hx with rfl | hx
      · exact empty_mem V
      exact trans hr (mem_ran.mpr ⟨_,hx⟩)
    exact sep_mem_of_definable (by zfdef) h.base
  constructor
  · intro hh
    by_cases he : (row W B (zfNat n)).Nonempty
    · obtain ⟨x,hx⟩ := he
      exact ⟨cell x,⟨x,Set.mem_insert_of_mem _ (h.pair hb hx),rfl⟩,
        fun k hk ↦ ZFSet.mem_sep.mpr ⟨hb hk,fun y hy hky ↦
          hh _ (h.in_ran hb hx) _ hy hx ⟨k,hk,hky⟩⟩⟩
    exact ⟨cell ∅,⟨_,Set.mem_insert _ _,rfl⟩,fun k hk ↦ ZFSet.mem_sep.mpr
      ⟨hb hk,fun y _ hky ↦ (he ⟨y,k,hk,hky⟩).elim⟩⟩
  rintro ⟨_,⟨x,-,rfl⟩,hs⟩ a ha b hb ⟨k,hk,hka⟩ ⟨l,hl,hlb⟩
  exact ((ZFSet.mem_sep.mp (hs hk)).2 a ha hka).symm.trans ((ZFSet.mem_sep.mp (hs hl)).2 b hb hlb)

private theorem Matrix.cells (h : Matrix V A F W R w) (d : ℕ) :
    Cells V A (Aligned F W R (zfNat d)) := by
  let I := {i | i ∈ ZFSet.omega ∧ apply R i ⊆ zfNat d}
  obtain ⟨n,hn⟩ := h.grows (d+1)
  have hfin : I.Finite := (finite_of_mem_omega (zfNat_mem_omega n)).subset fun i hi ↦ by
    obtain ⟨hi,hle⟩ := hi
    obtain ⟨i,rfl⟩ := mem_omega_iff.mp hi
    rw [h.width.apply_eq,zfNat_subset_iff] at hle
    exact zfNat_mem_iff.mpr (lt_of_not_ge fun h ↦ (Nat.not_succ_le_self d) ((hn i h).trans hle))
  obtain ⟨𝒞,hc,hv,hc'⟩ := Cells.all hfin h.base (P := SameRow F W) fun i hi ↦ by
    obtain ⟨i,rfl⟩ := mem_omega_iff.mp hi.1
    exact h.cells_row i
  exact ⟨𝒞,hc,hv,fun B hb ↦ Iff.trans
    ⟨fun hh _ hi ↦ hh _ hi.1 hi.2,fun hh _ hi hle ↦ hh _ ⟨hi,hle⟩⟩ (hc' _ hb)⟩

private theorem injection_bound {S : ZFSet.{u}} (hs : S ∈ V) (hsf : {x | x ∈ S}.Finite)
    (d r : ℕ) : HasInjectionIn V
      (ZFSet.prod S (powersetIn V (zfNat d ∩ zfNat r))) (powersetIn V (zfNat r)) ↔
        size S ≤ (2 : ℕ∞) ^ (r-d) := by
  have hm : zfNat.{u} d ∩ zfNat r = zfNat (min d r) := by
    ext x
    rw [ZFSet.mem_inter]
    constructor
    · rintro ⟨hx,hy⟩
      rcases le_total d r with h | h
      · rwa [min_eq_left h]
      rwa [min_eq_right h]
    exact fun h ↦ ⟨zfNat_subset_iff.mpr (min_le_left _ _) h,
      zfNat_subset_iff.mpr (min_le_right _ _) h⟩
  have hV (n : ℕ) := powersetIn_mem (trans (omega_mem (M := V)) (zfNat_mem_omega n))
  have hfin : size (powersetIn V (zfNat r)) ≠ ⊤ := by
    rw [size_powersetIn]
    exact_mod_cast ENat.natCast_ne_top (2 ^ r)
  rw [hm,hasInjectionIn_iff_size (prod_mem hs (hV _)) (hV _) hfin,size_prod,
    size_powersetIn,size_powersetIn]
  obtain ⟨a,ha⟩ := hsf.exists_encard_eq_coe
  change size S = a at ha
  rw [ha]
  suffices a * 2 ^ min d r ≤ 2 ^ r ↔ a ≤ 2 ^ (r-d) by exact_mod_cast this
  have he : 2 ^ r = 2 ^ (r-d) * (2 : ℕ) ^ min d r := by
    rw [← pow_add,show r-d + min d r = r by omega]
  rw [he]
  exact Nat.mul_le_mul_right_iff (by positivity)

private theorem Matrix.cap (h : Matrix V A F W R w) (hb : B ⊆ A) (d : ℕ) :
    Capacity V F W R (zfNat d) B ↔
      ∀ n : ℕ, (row W B (zfNat n)).encard ≤ (2 : ℕ∞) ^ (w n-d) := by
  constructor
  · intro hc n
    obtain ⟨S,hS,hs,he,hi⟩ := hc _ (zfNat_mem_omega n)
    have heq : {x | x ∈ S} = row W B (zfNat n) :=
      Set.ext fun _ ↦ ⟨fun hx ↦ (he _ (hs hx)).mp hx,
        fun hx ↦ (he _ (h.in_ran hb hx)).mpr hx⟩
    have hfin := h.fin_row hb n
    rw [← heq] at hfin ⊢
    rw [h.width.apply_eq] at hi
    exact (injection_bound hS hfin _ _).mp hi
  intro hc i hi
  obtain ⟨n,rfl⟩ := mem_omega_iff.mp hi
  obtain ⟨S,hS,hs⟩ := PartitionForcing.finite_mem (h.fin_row hb n)
    fun _ hx ↦ trans (ran_mem h.mem) (h.in_ran hb hx)
  refine ⟨S,hS,fun _ hx ↦ h.in_ran hb ((hs _).mp hx),fun _ _ ↦ hs _,?_⟩
  have heq : {x | x ∈ S} = row W B (zfNat n) := Set.ext hs
  have hfin := h.fin_row hb n
  rw [← heq] at hfin
  rw [h.width.apply_eq,injection_bound hS hfin,size,heq]
  exact hc n

private theorem Matrix.cap_def (h : Matrix V A F W R w) :
    Definable2 V (Capacity V F W R) := by
  have hf := ran_mem h.mem
  have hw := h.old
  have hr := h.width.mem
  unfold Capacity row
  simp only [Set.mem_ofPred_eq]
  zfdef [definable_hasInjectionIn (V := V)]

private theorem Matrix.aligned_def (h : Matrix V A F W R w) : Definable2 V (Aligned F W R) := by
  have hf := ran_mem h.mem
  have hw := h.old
  have hr := h.width.mem
  unfold Aligned SameRow row
  simp only [Set.mem_ofPred_eq]
  zfdef

private def tailRow (W f : ZFSet.{u}) (n d : ℕ) : Set ZFSet.{u} :=
  {x | ∃ j : ℕ, d < j ∧ x ∈ row W (apply f (zfNat j)) (zfNat n)}

private theorem Matrix.tail (h : Matrix V A F W R w) (d : ℕ)
    (hc : Chain V A (Aligned F W R) C) (hf : Blocks V A (Capacity V F W R) (zfNat d) C f)
    (n l : ℕ) (hdl : d ≤ l) : (tailRow W f n l).encard ≤ (2 : ℕ∞) ^ (w n-l) := by
  by_cases hl : w n ≤ l
  · rw [Nat.sub_eq_zero_of_le hl,pow_zero]
    have hi := zfNat_mem_omega.{u} (l+1)
    have hsub : tailRow W f n l ⊆ row W (apply C (zfNat (l+1))) (zfNat n) := by
      rintro x ⟨j,hj,k,hk,hx⟩
      have hjω := zfNat_mem_omega.{u} j
      have hfj := ((hf.2.2 _ hjω).1 (zfNat_mem_iff.mpr (lt_of_le_of_lt hdl hj))).1
      exact ⟨k,hc.2.2.2 _ hi _ hjω (zfNat_subset_iff.mpr hj) (hfj hk),hx⟩
    have hh := hc.2.2.1 _ hi fun he ↦
      ZFSet.notMem_empty (zfNat l) (he ▸ zfNat_mem_iff.mpr (Nat.lt_succ_self l))
    have hca := ((mem_powersetIn h.base).mp (apply_mem_codomain hc.2.1 hi)).2
    refine (Set.encard_le_encard hsub).trans ((h.one hca).mp (hh _ (zfNat_mem_omega n) ?_))
    rw [h.width.apply_eq]
    exact zfNat_subset_iff.mpr (Nat.le_succ_of_le hl)
  have hlt := lt_of_not_ge hl
  have hs : tailRow W f n l ⊆
      row W (apply f (zfNat (l+1))) (zfNat n) ∪ tailRow W f n (l+1) := by
    rintro x ⟨j,hj,hx⟩
    rcases Nat.eq_or_lt_of_le hj with he | h
    · subst j
      exact .inl hx
    exact .inr ⟨j,h,hx⟩
  have hi := zfNat_mem_omega.{u} (l+1)
  have hfa := ((mem_powersetIn h.base).mp (apply_mem_codomain hf.2.1 hi)).2
  have hrow := (h.cap hfa (l+1)).mp
    (((hf.2.2 _ hi).1 (zfNat_mem_iff.mpr (Nat.lt_succ_of_le hdl))).2) n
  have htail := h.tail d hc hf n (l+1) (Nat.le_succ_of_le hdl)
  refine (Set.encard_le_encard hs).trans ((Set.encard_union_le _ _).trans
    ((add_le_add hrow htail).trans ?_))
  rw [← mul_two,← pow_succ,show w n - (l+1) + 1 = w n - l by omega]
termination_by w n - l
decreasing_by omega

private theorem Matrix.scheme (h : Matrix V A F W R w) :
    Scheme V A (Aligned F W R) (Capacity V F W R) where
  mem := h.base
  hom := h.aligned_def
  good := h.cap_def
  cells := by
    intro m hm
    obtain ⟨d,rfl⟩ := mem_omega_iff.mp hm
    exact h.cells d
  single := by
    intro m hm k hk
    obtain ⟨d,rfl⟩ := mem_omega_iff.mp hm
    have hs : ({k} : ZFSet.{u}) ⊆ A := fun _ hx ↦ (ZFSet.mem_singleton.mp hx).symm ▸ hk
    refine (h.cap hs d).mpr fun n ↦ le_trans ?_ (one_le_pow₀ (by norm_num : (1 : ℕ∞) ≤ 2))
    apply Set.encard_le_one_iff.mpr
    rintro x y ⟨k',hk',hx⟩ ⟨l,hl,hy⟩
    rw [ZFSet.mem_singleton.mp hk'] at hx
    rw [ZFSet.mem_singleton.mp hl] at hy
    exact h.single _ hk _ (zfNat_mem_omega n) _ _ hx hy
  uniform := by
    intro m hm D hd hq i hi hle
    obtain ⟨d,rfl⟩ := mem_omega_iff.mp hm
    obtain ⟨n,rfl⟩ := mem_omega_iff.mp hi
    rw [h.width.apply_eq,zfNat_subset_iff] at hle
    have hq' := (h.cap hd d).mp hq n
    rw [Nat.sub_eq_zero_of_le hle,pow_zero] at hq'
    exact (h.one hd).mpr hq'
  down := by
    intro i hi j hj hij D hd hq
    obtain ⟨i,rfl⟩ := mem_omega_iff.mp hi
    obtain ⟨j,rfl⟩ := mem_omega_iff.mp hj
    refine (h.cap hd i).mpr fun n ↦ ((h.cap hd j).mp hq n).trans ?_
    exact pow_le_pow_right₀ (by norm_num) (Nat.sub_le_sub_left (zfNat_subset_iff.mp hij) _)
  glue := by
    intro m hm C hc f hf
    obtain ⟨d,rfl⟩ := mem_omega_iff.mp hm
    have hs : ZFSet.sUnion (ran f) ⊆ A := fun _ hx ↦ by
      obtain ⟨i,hi,-,hx⟩ := (mem_blocks hf).mp hx
      exact ((mem_powersetIn h.base).mp (apply_mem_codomain hf.2.1 hi)).2 hx
    refine (h.cap hs d).mpr fun n ↦ le_trans (Set.encard_le_encard ?_) (h.tail d hc hf n d le_rfl)
    rintro x ⟨k,hk,hx⟩
    obtain ⟨i,hi,hd,hk⟩ := (mem_blocks hf).mp hk
    obtain ⟨j,rfl⟩ := mem_omega_iff.mp hi
    exact ⟨j,zfNat_mem_iff.mp hd,k,hk,hx⟩

/-- A partial matrix of choices on a positive set can be confined to a
ground-model slalom of any prescribed growing positive width. -/
public theorem matrix_thin (he : Enumeration V E) : MatrixThin V E := by
  intro A ha F hF hfin W hw hwf hs ρ R₀ hρ hρg
  have hR := hρ.mem
  obtain ⟨R₁,h₁⟩ := exists_width (V := V) (c := fun n ↦ ρ n + 1)
    (R := fun i m ↦ m = insert (apply R₀ i) (apply R₀ i)) (by zfdef) fun n m ↦ by
      rw [hρ.apply_eq]
      change zfNat.{u} m = zfNat (ρ n + 1) ↔ _
      exact zfNat_injective.eq_iff
  have hg : Grows (fun n ↦ ρ n + 1) := fun k ↦ by
    obtain ⟨n,hn⟩ := hρg k
    exact ⟨n,fun i hi ↦ Nat.le_succ_of_le (hn i hi)⟩
  obtain ⟨w,R,hr,hrg,hrw⟩ := h₁.exists_log hg (fun _ ↦ Nat.succ_pos _)
  have h : Matrix V A F W R w :=
    ⟨(splitting he).trans_mem ha,hF,hfin,hw,hwf,hs,hr,hrg⟩
  obtain ⟨B,hb,hba,hq⟩ := thin h.scheme he ha
  let U := ZFSet.sep (fun p ↦ ∃ k ∈ B, p ∈ apply W k) F
  have hbV := (splitting he).trans_mem hb
  have hu : U ∈ V := sep_mem_of_definable (by zfdef) hF
  refine ⟨B,hb,hba,U,(mem_powersetIn hF).mpr ⟨hu,ZFSet.sep_subset⟩,fun i hi ↦ ?_,
    fun k hk _ hp ↦ ZFSet.mem_sep.mpr ⟨h.sub (hba hk) hp,k,hk,hp⟩⟩
  have hiV := trans (omega_mem (M := V)) hi
  obtain ⟨n,rfl⟩ := mem_omega_iff.mp hi
  rw [hρ.apply_eq,show insert (zfNat.{u} (ρ n)) (zfNat (ρ n)) = zfNat (ρ n + 1) from rfl,
    hasInjectionIn_iff_size (sectionOf_mem hu hiV) (trans (omega_mem (M := V))
      (zfNat_mem_omega _)) (by rw [size_zfNat]; exact ENat.natCast_ne_top _),size_zfNat]
  have hrow : {x | x ∈ sectionOf U (zfNat n)} ⊆ row W B (zfNat n) :=
    fun _ hx ↦ (ZFSet.mem_sep.mp (mem_sectionOf.mp hx)).2
  refine (Set.encard_le_encard hrow).trans (((h.cap hba 0).mp hq n).trans ?_)
  rw [Nat.sub_zero]
  exact_mod_cast hrw n

end Test

/-- The second forcing supplies the finite sets of partial functions used in
the failure of the interval alternative. -/
public theorem supplies_second (M : CTM.{u}) :
    SuppliesObject M fun V W ↦ ∃ F, FiniteFamilies V W F :=
  supplies_families (fun _ {_} he ↦ laver_of_matrix he (Test.matrix_thin he))
    (fun M {_} he {_} hg ↦ readsChoices_of_thin M he (Test.choice_thin he) hg) M
end MichaelIdeal


/-- Combine the binary map estimates with the second forcing. -/
private theorem consistent_of_density
    (hA : ∀ M : CTM.{0}, ∃ A : CSIterSpec M (aleph2In M.carrier),
      (Supplies A fun V Q ↦ IsPicIn V.carrier Q) ∧
      (Supplies A fun _ Q ↦ HasLaverProperty Q) ∧
      Supplies A fun V Q ↦ ∀ a ∈ omegaFunsIn V.carrier, Tall a → ∃ B, MapConditions Q a B) :
    Nonempty (ConsistentWithZFC (AlternativesIn (Set.univ : Set ZFSet.{0}))) := by
  refine consistent_of_objects (fun M ↦ ?_) MichaelIdeal.supplies_second
  obtain ⟨A,hp,hl,h⟩ := hA M
  refine ⟨A,hp,hl,h.mono ?_⟩
  intro V Q h G hg a ha ht
  obtain ⟨B,hB⟩ := h a ha ht
  exact hB.binary hg (subset_genericExtension Q hg.one_mem)
    (genericSet_mem_genericExtension Q hg.toIsFilter)

end TopologyByExample.OpenProblems.Resolved.TbeOp0006

/-! ## The first forcing -/

universe u

namespace TopologyByExample.OpenProblems.Resolved.TbeOp0006

open Forcing Forcing.TransitiveModel Forcing.ProperPreservation Forcing.PartitionForcing
  Forcing.ProperIteration Forcing.BinarySequence

namespace MichaelZero

variable {V W : Set ZFSet.{u}} [TransitiveModel V] [TransitiveModel W]
  {a b c x y z e f g h i j k l m n p q r s t u v A B C D P R X Y T : ZFSet.{u}}

private abbrev Bin : ZFSet.{u} := rndBinSeqs
private abbrev NatSet : ZFSet.{u} := ZFSet.omega
private abbrev graph : ZFSet.{u} := ZFSet.prod Bin NatSet
private noncomputable abbrev cells (V : Set ZFSet.{u}) [TransitiveModel V] :=
  finSubsetsIn V graph
private noncomputable abbrev maps (V : Set ZFSet.{u}) [TransitiveModel V] :=
  funsIn V Bin NatSet

private theorem bin_mem : Bin ∈ V := rndBinSeqs_mem
private theorem graph_mem : graph ∈ V := prod_mem bin_mem omega_mem
private theorem cells_mem : cells V ∈ V := finSubsetsIn_mem graph_mem
private theorem maps_mem : maps V ∈ V := funsIn_mem bin_mem omega_mem
private theorem mem_maps : x ∈ maps V ↔ x ∈ V ∧ ZFSet.IsFunc Bin NatSet x :=
  mem_funsIn bin_mem omega_mem

private def Live (V : Set ZFSet.{u}) [TransitiveModel V] (P x : ZFSet.{u}) : Prop :=
  x ∈ maps V ∧ ∀ c ∈ cells V, c ⊆ x → c ∈ P

private def Ray (t s : ZFSet.{u}) : Prop :=
  t ⊆ s ∧ ∀ i ∈ dom s, i ∉ dom t → apply s i = ∅

private def Off (t x y : ZFSet.{u}) : Prop :=
  ∀ s ∈ Bin, ¬ Ray t s → apply x s = apply y s

private def Rising (t x : ZFSet.{u}) : Prop :=
  ∀ s ∈ Bin, ∀ r ∈ Bin, Ray t s → Ray t r → dom s ⊆ dom r → apply x s ⊆ apply x r

private def EventuallyLeCone (t x g : ZFSet.{u}) : Prop :=
  ∃ m ∈ NatSet, ∀ s ∈ Bin, Ray t s → m ⊆ dom s → apply x s ⊆ apply g (dom s)

private theorem live_def : Definable2 V (Live V) := by
  have hM := maps_mem (V := V)
  have hC := cells_mem (V := V)
  unfold Live
  zfdef

private theorem longer (hs : s ∈ Bin) {n : ℕ} (hd : dom s ⊆ zfNat n)
    (v : ℕ) (hv : v < 2) :
    ∃ t ∈ Bin, dom t = zfNat n ∧ s ⊆ t ∧
      ∀ i ∈ zfNat n, i ∉ dom s → apply t i = zfNat v := by
  classical
  let b (i : ℕ) := if zfNat i ∈ dom s then
    if apply s (zfNat i) = zfNat 0 then 0 else 1 else v
  obtain ⟨t,ht,htd,h⟩ := exists_seq.{u} n b (by intro i; unfold b; split_ifs <;> omega)
  refine ⟨t,ht,htd,fun z hz ↦ ?_,fun i hi hn ↦ ?_⟩
  · obtain ⟨i,hi,x,hx,rfl⟩ := seq_pair hs hz
    obtain ⟨i,hin,rfl⟩ := mem_zfNat_nat_iff.mp (hd hi)
    obtain ⟨x,hx,rfl⟩ := mem_zfNat_nat_iff.mp hx
    have he := apply_eq_of_mem (isFunction_of_isFunc (seq_isFunc hs)) hz
    refine (h _).mpr ⟨i,hin,?_⟩
    simp only [b,ite_eq_left hi]
    interval_cases x <;> simp [he,zfNat_injective.eq_iff]
  obtain ⟨i,hin,rfl⟩ := mem_zfNat_nat_iff.mp hi
  exact apply_eq_of_mem (isFunction_of_isFunc (seq_isFunc ht))
    ((h _).mpr ⟨i,hin,by simp only [b,ite_eq_right hn]⟩)

private theorem empty_bin : (∅ : ZFSet.{u}) ∈ Bin :=
  mem_finSeqs.mpr ⟨∅,ZFSet.omega_zero,
    fun z hz ↦ (ZFSet.notMem_empty z hz).elim,fun z hz ↦ (ZFSet.notMem_empty z hz).elim⟩

private theorem cell_bound (hc : c ∈ cells V) :
    ∃ m : ℕ, ∀ s y, ZFSet.pair s y ∈ c → dom s ∈ zfNat m := by
  obtain ⟨hc,hfin⟩ := (mem_finSubsetsIn_iff graph_mem).mp hc
  let K := {n : ℕ | ∃ s y, ZFSet.pair s y ∈ c ∧ dom s = zfNat n}
  have hK : K.Finite := by
    have hK : (zfNat.{u} '' K).Finite := by
      refine ((finite_dom hfin).image dom).subset ?_
      rintro _ ⟨n,⟨s,y,hc,hd⟩,rfl⟩
      exact ⟨_,mem_dom.mpr ⟨y,hc⟩,hd⟩
    exact Set.Finite.of_finite_image hK zfNat_injective.injOn
  obtain ⟨m,hm⟩ := hK.bddAbove
  refine ⟨m+1,fun s y h ↦ ?_⟩
  obtain ⟨n,hd⟩ := seq_dom (ZFSet.pair_mem_prod.mp (hc h)).1
  rw [hd,zfNat_mem_iff]
  exact Nat.lt_succ_of_le (hm (show n ∈ K from ⟨s,y,h,hd⟩))

private theorem Live.func (hx : Live V P x) : ZFSet.IsFunc Bin NatSet x :=
  (mem_maps.mp hx.1).2

private theorem cell_exists (hx : x ∈ maps V) (hn : n ∈ NatSet) :
    ∃ c ∈ cells V, c ⊆ x ∧ ∀ y ∈ maps V, c ⊆ y →
      ∀ s ∈ Bin, dom s ⊆ n → apply x s = apply y s := by
  obtain ⟨n,rfl⟩ := mem_omega_iff.mp hn
  have hf := (mem_maps.mp hx).2
  obtain ⟨c,hc,hc'⟩ := exists_mem_finSubsetsIn (graph_mem (V := V))
    ((finite_level n).image fun s ↦ ZFSet.pair s (apply x s)) (by
      rintro _ ⟨s,hs,rfl⟩
      exact ZFSet.pair_mem_prod.mpr ⟨hs.1,apply_mem_codomain hf hs.1⟩)
  refine ⟨c,hc,fun z hz ↦ ?_,fun y hy hcy s hs hd ↦
    (pair_mem_iff_eq_apply (mem_maps.mp hy).2 hs).mp (hcy ((hc' _).mpr ⟨s,⟨hs,hd⟩,rfl⟩))⟩
  obtain ⟨s,hs,rfl⟩ := (hc' z).mp hz
  exact (pair_mem_iff_eq_apply hf hs.1).mpr rfl

private theorem cells_countable : IsCountableIn V (cells V) :=
  isCountableIn_finSubsetsIn graph_mem
    (isCountableIn_prod bin_mem omega_mem isCountableIn_rndBinSeqs isCountableIn_omega)

private theorem cells_hered : cells V ∈ heredCardLtIn V (aleph1In V) := by
  have h1 : aleph1In V ∈ V := aleph1In_mem
  have hr : IsRegularCardinalIn V (aleph1In V) := isRegularCardinalIn_aleph1In
  have hw := omega_mem_heredCardLtIn h1 hr.1 omega_mem_aleph1In
  have hB : Bin ∈ heredCardLtIn V (aleph1In V) :=
    finSeqs_mem_heredCardLtIn h1 hr omega_mem_aleph1In
      (heredCardLtIn_isTransitive h1 hr.1 _ hw (zfNat_mem_omega 2))
  have hG := prod_mem_heredCardLtIn h1 hr omega_mem_aleph1In hB hw
  exact mem_heredCardLtIn_of_subset h1 hr omega_mem_aleph1In cells_mem
    (fun c hc ↦ subset_mem_heredCardLtIn_of_mem h1 hr.1 (trans cells_mem hc)
      hG (subset_of_mem_finSubsetsIn graph_mem hc)) ⟨_,omega_mem_aleph1In,cells_countable⟩

private def Agree (n x y : ZFSet.{u}) : Prop :=
  ∀ s ∈ Bin, dom s ⊆ n → apply x s = apply y s

private theorem Agree.symm (h : Agree n x y) : Agree n y x :=
  fun s hs hd ↦ (h s hs hd).symm

private theorem Agree.trans (h : Agree n x y) (h' : Agree n y z) : Agree n x z :=
  fun _ hs hd ↦ (h _ hs hd).trans (h' _ hs hd)

private theorem Agree.mono (h : Agree n x y) (h' : m ⊆ n) : Agree m x y :=
  fun s hs hd ↦ h s hs (hd.trans h')

private theorem Agree.cell (h : Agree n x y) (hx : x ∈ maps V) (hy : y ∈ maps V)
    (hc : c ⊆ x) (hb : ∀ s v, ZFSet.pair s v ∈ c → dom s ⊆ n) : c ⊆ y := by
  intro p hp
  obtain ⟨s,hs,v,_,rfl⟩ := ZFSet.mem_prod.mp ((mem_maps.mp hx).2.1 (hc hp))
  exact (pair_mem_iff_eq_apply (mem_maps.mp hy).2 hs).mpr
    (((pair_mem_iff_eq_apply (mem_maps.mp hx).2 hs).mp (hc hp)).trans (h s hs (hb s v hp)))

private theorem Live.close (hx : x ∈ maps V) (h : ∀ m : ℕ, ∃ y, Live V P y ∧
    Agree (zfNat m) x y) : Live V P x := by
  refine ⟨hx,fun c hc hcx ↦ ?_⟩
  obtain ⟨m,hm⟩ := cell_bound hc
  obtain ⟨y,hy,h⟩ := h m
  exact hy.2 _ hc (h.cell hx hy.1 hcx fun s v hv ↦
    (isOrdinal_omega.mem (zfNat_mem_omega m)).isTransitive _ (hm s v hv))

private theorem finite_choice {I : Type*} {S : Set I} (hs : S.Finite) (hA : A ∈ V)
    (R : I → ZFSet.{u} → Prop) (h : ∀ i ∈ S, ∃ y ∈ A, R i y) :
    ∃ F ∈ finSubsetsIn V A, ∀ i ∈ S, ∃ y ∈ F, R i y := by
  choose y hy hr using fun i : S ↦ h i i.property
  have := hs.to_subtype
  obtain ⟨F,hf,hf'⟩ := exists_mem_finSubsetsIn hA (Set.finite_range y) (by
    rintro _ ⟨i,rfl⟩; exact hy i)
  exact ⟨F,hf,fun i hi ↦ ⟨_,(hf' _).mpr ⟨⟨i,hi⟩,rfl⟩,hr ⟨i,hi⟩⟩⟩

private theorem nle {m n : ZFSet.{u}} (hn : n ∈ NatSet) (hm : m ∈ n) : m ⊆ n :=
  (isOrdinal_omega.mem hn).isTransitive _ hm

private theorem succ_le (hn : n ∈ NatSet) (hi : i ∈ n) : insert i i ⊆ n :=
  fun _ h ↦ (ZFSet.mem_insert_iff.mp h).elim (fun he ↦ he.symm ▸ hi) (fun h ↦ nle hn hi h)

section Iteration

open Forcing.Iterand Forcing.TreePoset Forcing.CaptureFormula Forcing.FormulaMeta

private theorem bin_term : Term.{u} fun _ _ _ ↦ Bin := by
  refine Term.of_mem (fun _ _ _ _ ↦ bin_mem) ?_
  simp only [Bin,rndBinSeqs,mem_finSeqs]
  uform_auto

private theorem maps_term : Term.{u} fun V _ _ ↦ maps V := by
  unfold maps NatSet
  uform_auto [bin_term]

private theorem cells_term : Term.{u} fun V _ _ ↦ cells V := by
  unfold cells graph NatSet
  uform_auto [bin_term]

private theorem live_uniform : Uniform.{u} fun V _ ρ ↦ Live V (ρ 0) (ρ 1) := by
  unfold Live
  uform_auto [cells_term,maps_term]

end Iteration
end MichaelZero
end TopologyByExample.OpenProblems.Resolved.TbeOp0006

namespace TopologyByExample.OpenProblems.Resolved.TbeOp0006.MichaelZero

open Forcing Forcing.TransitiveModel Forcing.ProperPreservation Forcing.PartitionForcing
  Forcing.ProperIteration Forcing.BinarySequence
open Forcing.Iterand Forcing.TreePoset Forcing.CaptureFormula Forcing.FormulaMeta

variable {V : Set ZFSet.{u}} [TransitiveModel V] {k A B r s x : ZFSet.{u}}

private def OffMany (k r x y : ZFSet.{u}) :=
  ∀ s ∈ Bin, (∀ i ∈ insert k k, ¬ Ray (apply r i) s) → apply x s = apply y s

private def canRaise (V : Set ZFSet.{u}) [TransitiveModel V] (k r A x : ZFSet.{u}) :=
  ∀ g ∈ omegaFunsIn V, ∃ y ∈ A, OffMany k r x y ∧ Rising (apply r k) y ∧
    ¬ EventuallyLeCone (apply r k) y g

private noncomputable def layers (V : Set ZFSet.{u}) [TransitiveModel V]
    (A r : ZFSet.{u}) : ℕ → ZFSet.{u}
  | 0 => A
  | n+1 => ZFSet.sep (canRaise V (zfNat n) r (layers V A r n)) (layers V A r n)

/-- After `k` tests, labelings in the surviving set allow unbounded variation
on the last designated ray within the previous set. -/
private noncomputable def L (V : Set ZFSet.{u}) [TransitiveModel V] (k A r : ZFSet.{u}) := by
  classical
  exact if hk : k ∈ NatSet then layers V A r (mem_omega_iff.mp hk).choose else ∅

private theorem L_nat (n : ℕ) : L V (zfNat n) A r = layers V A r n := by
  rw [L,dite_eq_left (zfNat_mem_omega n),zfNat_injective
    (mem_omega_iff.mp (zfNat_mem_omega.{u} n)).choose_spec.symm]

private theorem L_zero : L V ∅ A r = A := by
  rw [show (∅ : ZFSet.{u}) = zfNat 0 from rfl,L_nat,layers]

private theorem L_succ (hk : k ∈ NatSet) :
    x ∈ L V (insert k k) A r ↔ x ∈ L V k A r ∧ ∀ g ∈ omegaFunsIn V, ∃ y ∈ L V k A r,
      OffMany k r x y ∧ Rising (apply r k) y ∧ ¬ EventuallyLeCone (apply r k) y g := by
  obtain ⟨i,rfl⟩ := mem_omega_iff.mp hk
  rw [show insert (zfNat.{u} i) (zfNat i) = zfNat (i+1) from rfl,L_nat,layers,L_nat,
    ZFSet.mem_sep]
  rfl

private theorem L_mono (hk : k ∈ NatSet) (h : A ⊆ B) : L V k A r ⊆ L V k B r := by
  obtain ⟨i,rfl⟩ := mem_omega_iff.mp hk
  clear hk
  induction i with
  | zero => rw [L_nat,L_nat,layers,layers]; exact h
  | succ i ih =>
    intro x hx
    have hi := zfNat_mem_omega.{u} i
    obtain ⟨hx,hx'⟩ := (L_succ hi).mp hx
    refine (L_succ hi).mpr ⟨ih hx,fun g hg ↦ ?_⟩
    obtain ⟨y,hy,h⟩ := hx' _ hg
    exact ⟨y,ih hy,h⟩

private theorem L_subset (hk : k ∈ NatSet) : L V k A r ⊆ A := by
  obtain ⟨i,rfl⟩ := mem_omega_iff.mp hk
  clear hk
  induction i with
  | zero => rw [L_nat,layers]
  | succ i ih => exact fun _ hx ↦ ih ((L_succ (zfNat_mem_omega i)).mp hx).1

private theorem L_restrict (hk : k ∈ NatSet) (h : ∀ i ∈ k, apply r i = apply s i) :
    L V k A r = L V k A s := by
  obtain ⟨i,rfl⟩ := mem_omega_iff.mp hk
  clear hk
  induction i with
  | zero => rw [L_nat,L_nat,layers,layers]
  | succ i ih =>
    ext x
    have he : ∀ y, OffMany (zfNat i) r x y ↔ OffMany (zfNat i) s x y := by
      intro y
      unfold OffMany
      exact forall_congr' fun t ↦ forall_congr' fun _ ↦ imp_congr (forall_congr' fun j ↦
        forall_congr' fun hj ↦ by rw [h _ hj]) Iff.rfl
    rw [show zfNat.{u} (i+1) = insert (zfNat i) (zfNat i) from rfl]
    rw [L_succ (zfNat_mem_omega i),L_succ (zfNat_mem_omega i),
      ih (fun _ hi ↦ h _ (ZFSet.mem_insert_of_mem _ hi)),h _ (ZFSet.mem_insert _ _)]
    simp only [he]

private theorem L_mem (hk : k ∈ V) (ha : A ∈ V) (hr : r ∈ V) : L V k A r ∈ V := by
  by_cases hn : k ∈ NatSet
  · obtain ⟨i,rfl⟩ := mem_omega_iff.mp hn
    rw [L_nat]
    clear hn hk
    induction i with
    | zero => rw [layers]; exact ha
    | succ i ih =>
      have hi := trans (omega_mem (M := V)) (zfNat_mem_omega i)
      have hb := bin_mem (V := V)
      have hf := omegaFunsIn_mem (M := V)
      rw [layers]
      exact sep_mem_of_definable
        (by unfold canRaise OffMany Rising EventuallyLeCone NatSet Ray; zfdef) ih
  rw [L,dite_eq_right hn]
  exact empty_mem V

private def follows (V : Set ZFSet.{u}) [TransitiveModel V] (A r f : ZFSet.{u}) :=
  apply f ∅ = A ∧ ∀ i ∈ NatSet, ∀ x ∈ A, x ∈ apply f (insert i i) ↔
    x ∈ apply f i ∧ canRaise V i r (apply f i) x

private theorem exists_layers (ha : A ∈ V) (hr : r ∈ V) :
    ∃ f ∈ funsIn V NatSet (powersetIn V A), follows V A r f := by
  have hb := bin_mem (V := V)
  have hf := omegaFunsIn_mem (M := V)
  let R (i X Y : ZFSet.{u}) := ∀ x ∈ A, x ∈ Y ↔ x ∈ X ∧ canRaise V i r X x
  have hd : Definable3 V R := by
    unfold R canRaise OffMany Rising EventuallyLeCone NatSet Ray
    zfdef
  obtain ⟨f,hf',hff,hf0,hfs⟩ := exists_sequence_of_definable (powersetIn_mem ha)
    ((mem_powersetIn ha).mpr ⟨ha,subset_rfl⟩) hd fun i hi X hX ↦ by
      obtain ⟨hX,hXa⟩ := (mem_powersetIn ha).mp hX
      have hiV := trans (omega_mem (M := V)) hi
      refine ⟨ZFSet.sep (canRaise V i r X) X,(mem_powersetIn ha).mpr
        ⟨sep_mem_of_definable ?_ hX,ZFSet.sep_subset.trans hXa⟩,fun _ _ ↦ ZFSet.mem_sep⟩
      unfold canRaise OffMany Rising EventuallyLeCone NatSet Ray
      zfdef
  exact ⟨_,(mem_funsIn omega_mem (powersetIn_mem ha)).mpr ⟨hf',hff⟩,hf0,hfs⟩

private theorem follows_eq {f : ZFSet.{u}} (ha : A ∈ V)
    (hf : f ∈ funsIn V NatSet (powersetIn V A)) (h : follows V A r f) (hk : k ∈ NatSet) :
    apply f k = L V k A r := by
  have hff := ((mem_funsIn omega_mem (powersetIn_mem ha)).mp hf).2
  obtain ⟨i,rfl⟩ := mem_omega_iff.mp hk
  clear hk
  induction i with
  | zero => exact h.1.trans L_zero.symm
  | succ i ih =>
    have hi := zfNat_mem_omega.{u} i
    have hj := ZFSet.omega_succ hi
    have hsa := ((mem_powersetIn ha).mp (apply_mem_codomain hff hj)).2
    rw [show zfNat.{u} (i+1) = insert (zfNat i) (zfNat i) from rfl]
    ext x
    by_cases hx : x ∈ A
    · rw [h.2 _ hi _ hx,ih]
      exact (L_succ hi).symm
    exact iff_of_false (fun h ↦ hx (hsa h)) (fun h ↦ hx (L_subset hj h))

private theorem L_uniform : Term.{u} fun V _ ρ ↦ L V (ρ 0) (ρ 1) (ρ 2) := by
  refine Term.of_mem (fun _ _ _ h ↦ L_mem (h 0) (h 1) (h 2)) ?_
  have h : Uniform.{u} fun V _ ρ ↦ ρ 1 ∈ NatSet ∧
      ∃ f ∈ funsIn V NatSet (powersetIn V (ρ 2)), follows V (ρ 2) (ρ 3) f ∧
        ρ 0 ∈ apply f (ρ 1) := by
    unfold follows canRaise OffMany Rising EventuallyLeCone NatSet Ray
    uform_auto [bin_term]
  refine h.of_iff fun V _ ρ hρ ↦ ⟨?_,?_⟩
  · rintro ⟨hk,f,hf,hs,hx⟩
    rwa [follows_eq (hρ 2) hf hs hk] at hx
  intro hx
  have hk : ρ 1 ∈ NatSet := by
    by_contra hn
    change ρ 0 ∈ L V (ρ 1) (ρ 2) (ρ 3) at hx
    rw [L,dite_eq_right hn] at hx
    exact ZFSet.notMem_empty _ hx
  obtain ⟨f,hf,hs⟩ := exists_layers (hρ 2) (hρ 3)
  exact ⟨hk,f,hf,hs,by rw [follows_eq (hρ 2) hf hs hk]; exact hx⟩

private theorem L_def : DefTerm V (fun ρ ↦ L V (ρ 0) (ρ 1) (ρ 2)) :=
  L_uniform.defTerm V

end TopologyByExample.OpenProblems.Resolved.TbeOp0006.MichaelZero

namespace TopologyByExample.OpenProblems.Resolved.TbeOp0006.MichaelZero

open Forcing Forcing.TransitiveModel Forcing.ProperPreservation Forcing.PartitionForcing
  Forcing.ProperIteration Forcing.BinarySequence
variable {V W : Set ZFSet.{u}} [TransitiveModel V] [TransitiveModel W]
  {a b c d x y z e f g h i j k l m n p q r s t u v A B C D P Q R X Y T : ZFSet.{u}}

/-- A choice of disjoint rays through a finite family of cylinders. -/
private def Spread (t r : ZFSet.{u}) : Prop :=
  ZFSet.IsFunc (dom t) Bin r ∧ (∀ i ∈ dom t, apply t i ⊆ apply r i) ∧
  ∀ i ∈ dom t, ∀ j ∈ dom t, ∀ s ∈ Bin, Ray (apply r i) s → Ray (apply r j) s → i = j

private def Patch (V : Set ZFSet.{u}) [TransitiveModel V] (P c t A : ZFSet.{u}) : Prop :=
  A ∈ powersetIn V (maps V) ∧ dom t ∈ NatSet ∧ (∀ x ∈ A, Live V P x ∧ c ⊆ x) ∧
  ∃ r ∈ finSeqs Bin, Spread t r ∧
    (∃ x ∈ maps V, x ∈ L V (dom t) A r) ∧
    ∀ s ∈ Bin, (∀ i ∈ dom t, ¬ Ray (apply r i) s) →
      ∀ x ∈ A, ∀ y ∈ A, apply x s = apply y s

private def Rich (V : Set ZFSet.{u}) [TransitiveModel V] (P c t : ZFSet.{u}) : Prop :=
  ∃ A ∈ powersetIn V (maps V), Patch V P c t A

private def Valid (V : Set ZFSet.{u}) [TransitiveModel V] (P : ZFSet.{u}) : Prop :=
  (∃ x ∈ maps V, Live V P x) ∧
  ∀ x ∈ maps V, Live V P x → ∀ c ∈ cells V, c ⊆ x → ∀ t ∈ finSeqs Bin, Rich V P c t

private noncomputable def carrier (V : Set ZFSet.{u}) [TransitiveModel V] :=
  ZFSet.sep (Valid V) (powersetIn V (cells V))

private theorem mem_carrier : P ∈ carrier V ↔ P ∈ V ∧ P ⊆ cells V ∧ Valid V P := by
  rw [carrier,ZFSet.mem_sep,mem_powersetIn cells_mem,and_assoc]

private theorem words_mem : finSeqs Bin ∈ V := finSeqs_mem_of_mem bin_mem

private theorem word_dom (ht : t ∈ finSeqs Bin) : dom t ∈ NatSet := by
  obtain ⟨k,hk,hf⟩ := mem_finSeqs.mp ht
  rwa [dom_eq_of_isFunc hf]

private theorem word_func (ht : t ∈ finSeqs Bin) : ZFSet.IsFunc (dom t) Bin t := by
  obtain ⟨k,hk,hf⟩ := mem_finSeqs.mp ht
  rwa [dom_eq_of_isFunc hf]

private theorem Patch.live (h : Patch V P c t A) (hx : x ∈ A) : Live V P x ∧ c ⊆ x :=
  h.2.2.1 x hx

private theorem Patch.exists (h : Patch V P c t A) : ∃ x, x ∈ A := by
  obtain ⟨_,hk,_,_,_,_,⟨x,_,hx⟩,_⟩ := h
  exact ⟨x,L_subset hk hx⟩

private theorem Patch.mono (h : Patch V P c t A)
    (hm : ∀ x ∈ A, Live V Q x ∧ d ⊆ x) : Patch V Q d t A :=
  ⟨h.1,h.2.1,hm,h.2.2.2⟩

private theorem Patch.rich (h : Patch V P c t A) : Rich V P c t := ⟨_,h.1,h⟩

private theorem Rich.mono (hp : Rich V P c t)
    (hl : ∀ x, Live V P x → c ⊆ x → Live V R x ∧ d ⊆ x) : Rich V R d t := by
  obtain ⟨A,_,ha⟩ := hp
  exact (ha.mono fun x hx ↦ hl x (ha.live hx).1 (ha.live hx).2).rich

private def Sub (V : Set ZFSet.{u}) [TransitiveModel V] (P Q : ZFSet.{u}) : Prop :=
  ∀ x ∈ maps V, Live V P x → Live V Q x

private theorem Live.sub (hx : Live V P x) (h : Sub V P R) : Live V R x :=
  h x hx.1 hx

private noncomputable def M (V : Set ZFSet.{u}) [TransitiveModel V] (C z : ZFSet.{u}) :=
  ZFSet.sep (fun x ↦ ZFSet.pair z x ∈ C) (maps V)

open Forcing.Iterand Forcing.TreePoset Forcing.CaptureFormula Forcing.FormulaMeta

private theorem words_term : Term.{u} fun _ _ _ ↦ finSeqs Bin := by
  refine Term.of_mem (fun _ _ _ _ ↦ words_mem) ?_
  simp only [mem_finSeqs]
  uform_auto [bin_term]

private theorem patch_uniform : Uniform.{u} fun V _ ρ ↦ Patch V (ρ 0) (ρ 1) (ρ 2) (ρ 3) := by
  unfold Patch Spread Ray NatSet
  uform_auto [words_term,bin_term,maps_term,live_uniform,L_uniform]

private theorem valid_uniform : Uniform.{u} fun V _ ρ ↦ Valid V (ρ 0) := by
  unfold Valid Rich
  uform_auto [cells_term,words_term,maps_term,live_uniform,patch_uniform]

private theorem patch_def : Definable3 V (fun P t A ↦ Patch V P ∅ t A) := by
  have h : Uniform.{u} fun V _ ρ ↦ Patch V (ρ 0) ∅ (ρ 1) (ρ 2) := by
    uform_auto [patch_uniform]
  exact uniform_toDefinablePred h V

private theorem carrier_mem : carrier V ∈ V :=
  sep_mem_of_definable (uniform_toDefinablePred valid_uniform V) (powersetIn_mem cells_mem)

private theorem carrier_term : Term.{u} fun V _ _ ↦ carrier V := by
  refine Term.of_mem (fun _ _ _ _ ↦ carrier_mem) ?_
  simp only [carrier,ZFSet.mem_sep]
  uform_auto [cells_term,valid_uniform]

end TopologyByExample.OpenProblems.Resolved.TbeOp0006.MichaelZero

namespace TopologyByExample.OpenProblems.Resolved.TbeOp0006.MichaelZero

open Forcing Forcing.TransitiveModel Forcing.ProperPreservation Forcing.PartitionForcing
  Forcing.ProperIteration Forcing.BinarySequence

variable {V W : Set ZFSet.{u}} [TransitiveModel V] [TransitiveModel W]
  {a b c d x y z e f g h i j k l m n p q r s t u v A B C D P Q R X Y T : ZFSet.{u}}

/-! ### The order and restrictions to cylinders -/

private noncomputable def poset (V : Set ZFSet.{u}) [TransitiveModel V]
    (he : Valid V (cells V)) : ForcingPoset V :=
  .ofRelation (R := Sub V) carrier_mem
    (mem_carrier.mpr ⟨cells_mem,subset_rfl,he⟩)
    (by have h := maps_mem (V := V); unfold Sub; zfdef [live_def (V := V)])
    (fun _ _ _ _ h ↦ h)
    (fun _ _ _ _ _ _ h k x hx hx' ↦ k x hx (h x hx hx'))
    (fun _ _ _ hx _ ↦ ⟨hx,fun _ h _ ↦ h⟩)

private theorem le_iff (he : Valid V (cells V)) :
    (poset V he).Le P R ↔ P ∈ carrier V ∧ R ∈ carrier V ∧ Sub V P R := by
  constructor
  · intro h
    obtain ⟨p,hp,r,hr,hpr,hl⟩ := ZFSet.mem_pairSep.mp h
    obtain ⟨rfl,rfl⟩ := ZFSet.pair_inj.mp hpr
    exact ⟨hp,hr,hl⟩
  exact fun ⟨hp,hr,hl⟩ ↦ ZFSet.mem_pairSep.mpr ⟨_,hp,_,hr,rfl,hl⟩

private theorem shrink (he : Valid V (cells V)) (hp : P ∈ carrier V) (hx : Live V P x)
    (hc : c ∈ cells V) (hcx : c ⊆ x) :
    ∃ R, (poset V he).Le R P ∧ ∀ y, Live V R y ↔ Live V P y ∧ c ⊆ y := by
  obtain ⟨hpV,_,hp'⟩ := mem_carrier.mp hp
  have hcV := trans cells_mem hc
  have hM := maps_mem (V := V)
  let R := ZFSet.sep (fun t ↦ t ∈ P ∧ ∃ z ∈ maps V, t ⊆ z ∧ c ⊆ z) (cells V)
  have hm : ∀ y, Live V R y ↔ Live V P y ∧ c ⊆ y := by
    intro y
    constructor
    · intro hy
      refine ⟨⟨hy.1,fun t ht hty ↦ (ZFSet.mem_sep.mp (hy.2 _ ht hty)).2.1⟩,fun w hw ↦ ?_⟩
      obtain ⟨s,hs,v,_,rfl⟩ := ZFSet.mem_prod.mp (hx.func.1 (hcx hw))
      have ht := (pair_mem_iff_eq_apply hy.func hs).mpr rfl
      obtain ⟨_,_,z,hz,htz,hcz⟩ := ZFSet.mem_sep.mp (hy.2 _
        (singleton_mem_finSubsetsIn graph_mem (hy.func.1 ht))
        (fun _ h ↦ (ZFSet.mem_singleton.mp h).symm ▸ ht))
      exact (pair_mem_iff_eq_apply hy.func hs).mpr
        ((isFunction_of_isFunc (mem_maps.mp hz).2).2 _ _ _ (hcz hw)
          (htz (ZFSet.mem_singleton.mpr rfl)))
    exact fun ⟨hy,hcy⟩ ↦ ⟨hy.1,fun t ht hty ↦ ZFSet.mem_sep.mpr
      ⟨ht,hy.2 _ ht hty,y,hy.1,hty,hcy⟩⟩
  refine ⟨R,(le_iff he).mpr ⟨mem_carrier.mpr ⟨sep_mem_of_definable (by zfdef) cells_mem,
    ZFSet.sep_subset,⟨x,hx.1,(hm x).mpr ⟨hx,hcx⟩⟩,?_⟩,hp,fun y _ hy ↦ ((hm y).mp hy).1⟩,hm⟩
  intro y hy hy' t ht hty h hh
  obtain ⟨hpy,hcy⟩ := (hm y).mp hy'
  refine (hp'.2 y hy hpy _ (union_mem_finSubsetsIn graph_mem ht hc)
    (fun _ h ↦ (ZFSet.mem_union.mp h).elim (fun h ↦ hty h) (fun h ↦ hcy h)) h hh).mono ?_
  intro z hz htz
  exact ⟨(hm z).mpr ⟨hz,fun _ h ↦ htz (ZFSet.mem_union.mpr (.inr h))⟩,
    fun _ h ↦ htz (ZFSet.mem_union.mpr (.inl h))⟩

private def Image (a x b : ZFSet.{u}) : Prop :=
  ∀ s ∈ Bin, apply b s = apply a (dom s ∪ apply x s)

private theorem image_exists (ha : a ∈ omegaFunsIn V) (hx : x ∈ maps V) :
    ∃ b ∈ maps V, Image a x b := by
  obtain ⟨ha,haf⟩ := mem_omegaFunsIn.mp ha
  obtain ⟨hx,hxf⟩ := mem_maps.mp hx
  obtain ⟨b,hb,hbf,hh⟩ := exists_selector_of_definable (M := V) bin_mem omega_mem
    (P := fun s v ↦ v = apply a (dom s ∪ apply x s)) (by zfdef) fun s hs ↦
      ⟨_,apply_mem_codomain haf (union_mem_of_isOrdinal isOrdinal_omega
        (mem_omega_iff.mpr (seq_dom hs)) (apply_mem_codomain hxf hs)),rfl⟩
  exact ⟨b,mem_maps.mpr ⟨hb,hbf⟩,hh⟩

private theorem table (ha : a ∈ omegaFunsIn V) :
    ∃ B ∈ V, ∀ P ∈ carrier V, ∀ b, b ∈ apply B P ↔
      b ∈ maps V ∧ ∃ x ∈ maps V, Live V P x ∧ Image a x b := by
  have haV := (mem_omegaFunsIn.mp ha).1
  have hM := maps_mem (V := V)
  have hB := bin_mem (V := V)
  let K (P b : ZFSet.{u}) := ∃ x ∈ maps V, Live V P x ∧ Image a x b
  have hk : Definable2 V K := by unfold K Image; zfdef [live_def (V := V)]
  obtain ⟨B,hB,ht,ht'⟩ := exists_selector_of_definable carrier_mem (powersetIn_mem hM)
    (P := fun P Y ↦ ∀ b ∈ maps V, b ∈ Y ↔ K P b) (by zfdef [hk]) fun P hp ↦ by
      have hpV := trans carrier_mem hp
      exact ⟨ZFSet.sep (K P) (maps V),(mem_powersetIn hM).mpr
        ⟨sep_mem_of_definable (by zfdef [hk]) hM,ZFSet.sep_subset⟩,fun b hb ↦
          ZFSet.mem_sep.trans (and_iff_right hb)⟩
  refine ⟨B,hB,fun P hp b ↦ ?_⟩
  have hs := ((mem_powersetIn hM).mp (apply_mem_codomain ht hp)).2
  exact ⟨fun h ↦ ⟨hs h,(ht' _ hp b (hs h)).mp h⟩,fun ⟨h,h'⟩ ↦ (ht' _ hp b h).mpr h'⟩

private theorem pic (he : Valid V (cells V)) (hp : IsProperIn V (poset V he)) :
    IsPicIn V (poset V he) := by
  refine isPicIn_of_countable hp fun p hp ↦ ?_
  obtain ⟨hp,hs,-⟩ := mem_carrier.mp hp
  exact subset_mem_heredCardLtIn_of_mem aleph1In_mem isRegularCardinalIn_aleph1In.1
    hp cells_hered hs

section Iteration

open Forcing.Iterand Forcing.TreePoset Forcing.CaptureFormula Forcing.FormulaMeta

private noncomputable def formula (V : Set ZFSet.{u}) [TransitiveModel V] : OrderFormula V where
  form V _ ρ := ρ 0 ∈ carrier V ∧ ρ 1 ∈ carrier V ∧ Sub V (ρ 0) (ρ 1)
  uniform := by unfold Sub; uform_auto [carrier_term,live_uniform,maps_term]
  par _ := ∅
  par_mem _ := empty_mem _

private theorem cells_eq : cells V = cells W := by
  ext x
  exact (mem_finSubsetsIn_iff graph_mem).trans (mem_finSubsetsIn_iff graph_mem).symm

private noncomputable def iterand (M : CTM.{u})
    (top : ∀ V : Set ZFSet.{u}, ∀ [TransitiveModel V], Valid V (cells V)) : Iterand M :=
  (formula M.carrier).iterand (one := check ∅ (cells M.carrier))
    (names := fun P ↦ powN M.carrier P (checkN (cells M.carrier)))
    (fun N _ ↦ poset N (top N))
    (fun N _ _ _ _ _ σ _ τ _ _ ↦ (le_iff (top N)).symm)
    (fun hp ↦ powN_mem hp (checkN_mem cells_mem))
    (by
      have h := defTerm_powN (DefTerm.var (V := M.carrier) 0) (.const (checkN_mem cells_mem))
      exact (h.graph.reindex (fun | 0 => 1 | _ => 0)).of_iff fun _ _ ↦ Iff.rfl)
    (fun hp h0 ↦ isName_powN hp (checkN_mem cells_mem) fun _ ↦ isName_checkN h0)
    (fun hp h0 ↦ by
      refine (mem_powN hp (checkN_mem cells_mem)).mpr ⟨check_mem (empty_mem _) cells_mem,?_⟩
      intro z hz
      obtain ⟨t,ht,rfl⟩ := mem_check.mp hz
      exact ZFSet.pair_mem_prod.mpr ⟨mem_checkN.mpr ⟨t,ht,rfl⟩,h0⟩)
    (fun N _ G h0 ↦ by rw [val_check h0]; exact cells_eq)
    fun P ho σ hs hn ↦ by
      have h0 : (∅ : ZFSet.{u}) ∈ P.P := ho ▸ P.one_mem_P
      obtain ⟨τ,hτ,hv⟩ := exists_powN M P (.mem 0 1) (checkN_mem cells_mem)
        (fun _ ↦ isName_checkN h0) hs hn
      refine ⟨τ,hτ,fun {G} hG hm ↦ ZFSet.ext fun x ↦ (hv G hG x).trans
        ⟨fun ⟨_,_,_,h⟩ ↦ h,fun hx ↦ ?_⟩⟩
      have hx' := (mem_carrier.mp hm).2.1 hx
      rw [cells_eq (W := M.carrier)] at hx'
      obtain ⟨ρ,hρ,hv⟩ := covers_checkN M ho hG (cells M.carrier) x hx'
      exact ⟨ρ,hρ,hv,hx⟩

private theorem supplies_poset (M : CTM.{u})
    (top : ∀ V : Set ZFSet.{u}, ∀ [TransitiveModel V], Valid V (cells V)) :
    ∃ A : CSIterSpec M (aleph2In M.carrier),
      Supplies A fun V Q ↦ Q = poset V.carrier (top V.carrier) := by
  let I := iterand M top
  exact ⟨I.spec aleph2In_mem isOrdinal_aleph2In,
    I.supplies_spec aleph2In_mem isOrdinal_aleph2In fun _ _ _ _ _ ↦ rfl⟩

end Iteration

private def Wins (a z N m u x : ZFSet.{u}) : Prop :=
  ∀ i ∈ m, N ⊆ i → apply z i ⊆ apply a (insert i i ∪ apply x (restrict u (insert i i)))

private def CoversZ (V : Set ZFSet.{u}) [TransitiveModel V] (a z N x : ZFSet.{u}) : Prop :=
  ∃ u ∈ cantorRealsIn V, Wins a z N NatSet u x

private def BoundedOn (V : Set ZFSet.{u}) [TransitiveModel V] (P T : ZFSet.{u}) : Prop :=
  ∀ s ∈ T, ∃ b ∈ NatSet, ∀ x ∈ maps V, Live V P x → apply x s ⊆ b

private def Bounds (he : Valid V (cells V)) : Prop :=
  ∀ P ∈ carrier V, ∀ T ∈ V, ThinTree T → ∃ R, (poset V he).Le R P ∧ BoundedOn V R T

private theorem map_tall_mono (ht : Tall a) (hn : n ∈ NatSet) (hm : m ∈ NatSet) (hle : m ⊆ n) :
    apply a m ⊆ apply a n := by
  obtain ⟨n,rfl⟩ := mem_omega_iff.mp hn
  obtain ⟨m,rfl⟩ := mem_omega_iff.mp hm
  rcases (zfNat_subset_iff.mp hle).eq_or_lt with rfl | h
  · exact subset_rfl
  exact (ht _ hn).2 _ (zfNat_mem_iff.mpr h)

private theorem map_pref (hu : u ∈ cantorRealsIn V) (hi : i ∈ NatSet) :
    restrict u (insert i i) ∈ Bin ∧ dom (restrict u (insert i i)) = insert i i := by
  have h := isFunc_restrict_of_subset (mem_cantorRealsIn.mp hu).2
    (isOrdinal_omega.isTransitive _ (ZFSet.omega_succ hi))
  exact ⟨mem_finSeqs.mpr ⟨_,ZFSet.omega_succ hi,h⟩,dom_eq_of_isFunc h⟩

private theorem map_finite_bound {A : Set ZFSet.{u}} (hc : A.Finite)
    (f : ZFSet.{u} → ZFSet.{u}) (h : ∀ x ∈ A, f x ∈ ZFSet.omega) :
    ∃ b ∈ ZFSet.omega.{u}, ∀ x ∈ A, f x ⊆ b := by
  induction A, hc using Set.Finite.induction_on with
  | empty => exact ⟨∅,ZFSet.omega_zero,by simp⟩
  | @insert x A _ _ ih =>
    obtain ⟨b,hb,hs⟩ := ih fun z hz ↦ h z (Set.mem_insert_of_mem _ hz)
    have hx := h x (Set.mem_insert _ _)
    obtain ⟨i,hi⟩ := mem_omega_iff.mp hx
    obtain ⟨j,rfl⟩ := mem_omega_iff.mp hb
    refine ⟨_,zfNat_mem_omega (max i j),fun z hz ↦ ?_⟩
    rcases Set.mem_insert_iff.mp hz with rfl | hz
    · rw [hi,zfNat_subset_iff]
      exact le_max_left _ _
    exact (hs z hz).trans (zfNat_subset_iff.mpr (le_max_right _ _))

private def Capturing (V : Set ZFSet.{u}) [TransitiveModel V] :=
  ∀ P ∈ carrier V, ∀ a ∈ omegaFunsIn V, Tall a → ∃ q ∈ omegaFunsIn V,
    ∀ z ∈ omegaFunsIn V, IncreasingReal z → Intervals z a q →
      ∃ R ∈ carrier V, Sub V R P ∧ ∃ N ∈ NatSet, ∀ y, Live V R y → CoversZ V a z N y

private theorem maps_supply (he : Valid V (cells V)) (hb : Bounds he) (hcap : Capturing V)
    (ha : a ∈ omegaFunsIn V) (hat : Tall a) : ∃ B, MapConditions (poset V he) a B := by
  obtain ⟨B,hB,ht⟩ := table ha
  refine ⟨B,hB,fun P hp ↦ ?_,fun P hp b h ↦ (mem_maps.mp ((ht P hp b).mp h).1).2,
    fun P R h b h' ↦ ?_,fun P hp n hn ↦ ?_,fun P hp T hT hthin ↦ ?_,fun P hp ↦ ?_⟩
  · obtain ⟨x,hx,hxp⟩ := (mem_carrier.mp hp).2.2.1
    obtain ⟨b,hb,hi⟩ := image_exists ha hx
    exact ⟨b,(ht P hp b).mpr ⟨hb,x,hx,hxp,hi⟩⟩
  · obtain ⟨hr,hp,hs⟩ := (le_iff he).mp h
    obtain ⟨hb,x,hx,hxr,hi⟩ := (ht R hr b).mp h'
    exact (ht P hp b).mpr ⟨hb,x,hx,hs x hx hxr,hi⟩
  · obtain ⟨x,hx,hxp⟩ := (mem_carrier.mp hp).2.2.1
    obtain ⟨d,hd,hdx,h⟩ := cell_exists hx hn
    obtain ⟨R,hr,hl⟩ := shrink he hp hxp hd hdx
    refine ⟨R,hr.mem_left,hr,fun b hb c hc s hs hd ↦ ?_⟩
    obtain ⟨_,y,hy,hyr,hi⟩ := (ht R hr.mem_left b).mp hb
    obtain ⟨_,z,hz,hzr,hj⟩ := (ht R hr.mem_left c).mp hc
    rw [hi s hs,hj s hs,← h _ hy ((hl y).mp hyr).2 s hs hd,← h _ hz ((hl z).mp hzr).2 s hs hd]
  · obtain ⟨R,hr,hl⟩ := hb P hp T hT hthin
    have hrV := trans carrier_mem hr.mem_left
    have hM := maps_mem (V := V)
    let K (n d : ZFSet.{u}) := ∀ s ∈ T, dom s = insert n n →
      ∀ x ∈ maps V, Live V R x → dom s ∪ apply x s ⊆ d
    obtain ⟨g,hg,hgf,hh⟩ := exists_selector_of_definable (M := V) omega_mem omega_mem
      (P := K) (by unfold K; zfdef [live_def (V := V)]) fun n hn ↦ by
        obtain ⟨n,rfl⟩ := mem_omega_iff.mp hn
        let S := {s | s ∈ T ∧ dom s = zfNat (n+1)}
        have hs : S.Finite := (finite_level (n+1)).subset fun _ h ↦ ⟨hthin.1 h.1,h.2.subset⟩
        choose d hd hd' using fun s : S ↦ hl _ s.property.1
        have := hs.to_subtype
        obtain ⟨l,hl,hb'⟩ := map_finite_bound (Set.finite_range d) id (by
          rintro _ ⟨s,rfl⟩; exact hd s)
        refine ⟨_,union_mem_of_isOrdinal isOrdinal_omega (zfNat_mem_omega (n+1)) hl,
          fun s hs he x hx hxr w hw ↦ ?_⟩
        rw [he] at hw
        exact ZFSet.mem_union.mpr ((ZFSet.mem_union.mp hw).imp_right fun h ↦
          hb' _ ⟨⟨s,hs,he⟩,rfl⟩ (hd' _ x hx hxr h))
    obtain ⟨haV,haf⟩ := mem_omegaFunsIn.mp ha
    obtain ⟨f,hf,hff,hf'⟩ := exists_selector_of_definable (M := V) omega_mem omega_mem
      (P := fun n d ↦ d = apply a (apply g n)) (by zfdef) fun n hn ↦
        ⟨_,apply_mem_codomain haf (apply_mem_codomain hgf hn),rfl⟩
    refine ⟨R,hr.mem_left,hr,f,mem_omegaFunsIn.mpr ⟨hf,hff⟩,fun b hb n hn s hs hd ↦ ?_⟩
    obtain ⟨_,x,hx,hxr,hi⟩ := (ht R hr.mem_left b).mp hb
    rw [hi s (hthin.1 hs),hf' n hn]
    exact map_tall_mono hat (apply_mem_codomain hgf hn) (union_mem_of_isOrdinal isOrdinal_omega
      (mem_omega_iff.mpr (seq_dom (hthin.1 hs))) (apply_mem_codomain hxr.func (hthin.1 hs)))
        (hh n hn s hs hd x hx hxr)
  obtain ⟨q,hq,h⟩ := hcap _ hp _ ha hat
  refine ⟨q,hq,fun z hz hi hint ↦ ?_⟩
  obtain ⟨R,hR,hsub,N,hN,hw⟩ := h z hz hi hint
  have hr := (le_iff he).mpr ⟨hR,hp,hsub⟩
  refine ⟨R,hr.mem_left,hr,N,hN,fun b hb ↦ ?_⟩
  obtain ⟨_,x,_,hxr,hx'⟩ := (ht R hr.mem_left b).mp hb
  obtain ⟨u,hu,hwin⟩ := hw x hxr
  refine ⟨u,hu,fun i hi hni ↦ ?_⟩
  obtain ⟨hs,hd⟩ := map_pref hu hi
  rw [hx' _ hs,hd]
  exact hwin i hi hni

/-- The two estimates on labelings and the fusion results give the first iterand. -/
private theorem supplies_first
    (top : ∀ V : Set ZFSet.{u}, ∀ [TransitiveModel V], Valid V (cells V))
    (good : ∀ M : CTM.{u}, IsProperIn M.carrier (poset M.carrier (top M.carrier)) ∧
      HasLaverProperty (poset M.carrier (top M.carrier)) ∧ Bounds (top M.carrier))
    (cap : ∀ V : Set ZFSet.{u}, ∀ [TransitiveModel V], Capturing V) (M : CTM.{u}) :
    ∃ A : CSIterSpec M (aleph2In M.carrier),
      (Supplies A fun V Q ↦ IsPicIn V.carrier Q) ∧
      (Supplies A fun _ Q ↦ HasLaverProperty Q) ∧
      Supplies A fun V Q ↦ ∀ a ∈ omegaFunsIn V.carrier, Tall a → ∃ B, MapConditions Q a B := by
  obtain ⟨A,h⟩ := supplies_poset M top
  refine ⟨A,h.mono ?_,h.mono ?_,h.mono ?_⟩
  · rintro V _ rfl
    exact pic _ (good V).1
  · rintro V _ rfl
    exact (good V).2.1
  rintro V _ rfl a ha ht
  exact maps_supply _ (good V).2.2 (cap _) ha ht

end TopologyByExample.OpenProblems.Resolved.TbeOp0006.MichaelZero

namespace TopologyByExample.OpenProblems.Resolved.TbeOp0006.MichaelZero

open Forcing Forcing.TransitiveModel Forcing.ProperPreservation Forcing.PartitionForcing
  Forcing.ProperIteration Forcing.BinarySequence

variable {V : Set ZFSet.{u}} [TransitiveModel V]
  {a b c d x y z e f g h i j k l m n p q r s t u v A B C D P Q R X Y T : ZFSet.{u}}

private theorem patch_exists_thin (hp : P ∈ carrier V) (ht : t ∈ finSeqs Bin)
    (hT : T ∈ V) (hthin : ThinTree T) :
    ∃ A ∈ powersetIn V (maps V), Patch V P ∅ t A ∧
      ∀ s ∈ T, ∀ x ∈ A, ∀ y ∈ A, apply x s = apply y s := by
  have htV := trans (words_mem (V := V)) ht
  obtain ⟨u,_,hu,he⟩ := exists_selector_of_definable (M := V)
    (trans omega_mem (word_dom ht)) bin_mem
    (P := fun i a ↦ apply t i ⊆ a ∧ ∀ s ∈ T, ¬ a ⊆ s) (by zfdef) fun i hi ↦ by
      have h := apply_mem_codomain (word_func ht) hi
      obtain ⟨j,hj⟩ := seq_dom h
      obtain ⟨a,ha,_,hst,hav⟩ := hthin.2 _ _ h hj
      exact ⟨a,ha,hst,hav⟩
  have hv := (mem_carrier.mp hp).2.2
  obtain ⟨x,hx,hxp⟩ := hv.1
  obtain ⟨A,hA,ha,_,hb,r,hr,⟨hf,hr',hd⟩,hl,hoff⟩ := hv.2 x hx hxp _
    (empty_mem_finSubsetsIn graph_mem) (ZFSet.empty_subset _) _
    (mem_finSeqs.mpr ⟨_,word_dom ht,hu⟩)
  rw [dom_eq_of_isFunc hu] at hf hr' hd hl hoff
  refine ⟨A,hA,⟨ha,word_dom ht,hb,r,hr,⟨hf,fun i hi ↦ (he i hi).1.trans (hr' i hi),hd⟩,
    hl,hoff⟩,?_⟩
  exact fun s hs ↦ hoff _ (hthin.1 hs) fun i hi h ↦ (he _ hi).2 _ hs ((hr' i hi).trans h.1)

private theorem word_bound (ht : t ∈ finSeqs Bin) :
    ∃ m ∈ NatSet, ∀ i ∈ dom t, dom (apply t i) ∈ m := by
  obtain ⟨m,hm,hb⟩ := exists_omega_bound_finite
    ((finite_of_mem_omega (word_dom ht)).image fun i ↦ dom (apply t i)) (by
      rintro _ ⟨i,hi,rfl⟩
      exact mem_omega_iff.mpr (seq_dom (apply_mem_codomain (word_func ht) hi)))
  exact ⟨m,hm,fun i hi ↦ hb _ ⟨i,hi,rfl⟩⟩

private theorem patch_apply (hs : s ∈ Bin) (ht : t ∈ Bin) (hst : s ⊆ t)
    (hi : i ∈ dom s) : apply t i = apply s i :=
  apply_eq_of_mem (isFunction_of_isFunc (seq_isFunc ht))
    (hst ((pair_mem_iff_eq_apply (seq_isFunc hs) hi).mpr rfl))

private theorem Patch.agree (h : Patch V P c t A) (hs : s ∈ Bin) :
    ∃ r ∈ Bin, s ⊆ r ∧ ∀ v ∈ Bin, r ⊆ v → ∀ x ∈ A, ∀ y ∈ A, apply x v = apply y v := by
  obtain ⟨r,hr,hsp,_,hoff⟩ := h.2.2.2
  obtain ⟨m,hm,hb⟩ := word_bound hr
  rw [dom_eq_of_isFunc hsp.1] at hb
  obtain ⟨m,rfl⟩ := mem_omega_iff.mp hm
  obtain ⟨l,hl⟩ := seq_dom hs
  let n := max m l
  obtain ⟨w,hw,hd,hsw,hh⟩ := longer hs (n := n+1)
    (by rw [hl,zfNat_subset_iff]; dsimp [n]; omega) 1 (by decide)
  refine ⟨w,hw,hsw,fun v hv hwv ↦ hoff v hv fun i hi hra ↦ ?_⟩
  have hn : zfNat n ∈ dom w := by rw [hd,zfNat_mem_iff]; omega
  have hnv := finSeqs_subset_dom_of_subset hwv hn
  have hna : zfNat n ∉ dom (apply r i) := by
    intro h
    have hh := nle hm (hb i hi) h
    rw [zfNat_mem_iff] at hh
    exact (Nat.not_lt.mpr (le_max_left m l)) hh
  have hone := hh _ (zfNat_mem_iff.mpr (Nat.lt_succ_self n)) (by
    rw [hl,zfNat_mem_iff]; exact Nat.not_lt.mpr (le_max_right m l))
  have he := (hone.symm.trans (patch_apply hw hv hwv hn).symm).trans (hra.2 _ hnv hna)
  exact one_ne_zero (zfNat_injective he)

private theorem patch_levels (hy : y ∈ maps V) :
    ∃ g ∈ omegaFunsIn V, ∀ t ∈ Bin, apply y t ⊆ apply g (dom t) := by
  obtain ⟨hyV,hf⟩ := mem_maps.mp hy
  have hB := bin_mem (V := V)
  obtain ⟨g,hg,hgf,h⟩ := exists_selector_of_definable (M := V) omega_mem omega_mem
    (P := fun i b ↦ ∀ s ∈ Bin, dom s ⊆ i → apply y s ⊆ b) (by zfdef) fun i hi ↦ by
      obtain ⟨n,rfl⟩ := mem_omega_iff.mp hi
      obtain ⟨b,hb,hh⟩ := exists_omega_bound_finite ((finite_level n).image (apply y)) (by
        rintro _ ⟨s,hs,rfl⟩; exact apply_mem_codomain hf hs.1)
      exact ⟨b,hb,fun s hs hd ↦ nle hb (hh _ ⟨s,⟨hs,hd⟩,rfl⟩)⟩
  exact ⟨g,mem_omegaFunsIn.mpr ⟨hg,hgf⟩,fun t ht ↦
    h _ (mem_omega_iff.mpr (seq_dom ht)) t ht subset_rfl⟩

private theorem escape (hp : P ∈ carrier V) (hc : c ∈ cells V) (hx : Live V P x)
    (hcx : c ⊆ x) (hs : s ∈ Bin) (hy : y ∈ maps V) :
    ∃ z, Live V P z ∧ c ⊆ z ∧ ∃ t ∈ Bin, s ⊆ t ∧ apply z t ≠ apply y t := by
  have hsV := trans (bin_mem (V := V)) hs
  obtain ⟨t,_,ht,ht'⟩ := exists_selector_of_definable (M := V)
    (trans omega_mem (zfNat_mem_omega 1)) bin_mem (P := fun _ a ↦ a = s)
    (by zfdef) (fun _ _ ↦ ⟨s,hs,rfl⟩)
  obtain ⟨A,_,_,_,ha,r,_,⟨_,hr,_⟩,⟨_,_,hl⟩,_⟩ :=
    (mem_carrier.mp hp).2.2.2 x hx.1 hx c hc hcx _
      (mem_finSeqs.mpr ⟨_,zfNat_mem_omega 1,ht⟩)
  rw [dom_eq_of_isFunc ht] at hl hr
  obtain ⟨g,hg,hb⟩ := patch_levels hy
  obtain ⟨z,hz,_,_,hesc⟩ := ((L_succ ZFSet.omega_zero).mp hl).2 _ hg
  rw [L_zero] at hz
  obtain ⟨hz,hcz⟩ := ha z hz
  refine ⟨z,hz,hcz,?_⟩
  by_contra! he
  apply hesc
  refine ⟨∅,ZFSet.omega_zero,fun t ht hrt _ ↦ ?_⟩
  have h0 : (∅ : ZFSet.{u}) ∈ zfNat 1 := ZFSet.mem_insert _ _
  have hs' := hr ∅ h0
  rw [ht' _ h0] at hs'
  rw [he _ ht (hs'.trans hrt.1)]
  exact hb t ht

private theorem patch_roots (ht : t ∈ finSeqs Bin) (m : ℕ) :
    ∃ r ∈ finSeqs Bin, Spread t r ∧ ∀ i ∈ dom t, zfNat m ⊆ dom (apply r i) := by
  obtain ⟨n,hn,hb⟩ := word_bound ht
  obtain ⟨n,rfl⟩ := mem_omega_iff.mp hn
  let a (i : ZFSet.{u}) (hi : i ∈ dom t) :=
    (mem_omega_iff.mp (isOrdinal_omega.isTransitive _ (word_dom ht) hi)).choose
  have ha (i) (hi : i ∈ dom t) : i = zfNat (a i hi) :=
    (mem_omega_iff.mp (isOrdinal_omega.isTransitive _ (word_dom ht) hi)).choose_spec
  let b (i) (hi : i ∈ dom t) := m + n + a i hi
  have h (i) (hi : i ∈ dom t) :
      ∃ s ∈ Bin, apply t i ⊆ s ∧ dom s = zfNat (b i hi + 1) ∧
        apply s (zfNat (b i hi)) = zfNat 1 := by
    have hle : n ≤ b i hi := by unfold b; omega
    have hd := nle hn (hb _ hi)
    obtain ⟨s,hs,hds,hss,hh⟩ := longer (apply_mem_codomain (word_func ht) hi)
      (hd.trans (zfNat_subset_iff.mpr (Nat.le_succ_of_le hle))) 1 (by decide)
    exact ⟨s,hs,hss,hds,hh _ (zfNat_mem_iff.mpr (Nat.lt_succ_self _))
      fun h ↦ Nat.not_lt.mpr hle (zfNat_mem_iff.mp (hd h))⟩
  choose f hf hsub he hl using h
  let r := ZFSet.pairSep (fun i s ↦ ∃ hi : i ∈ dom t, s = f i hi) (dom t) Bin
  have hp (i) (hi : i ∈ dom t) : ZFSet.pair i (f i hi) ∈ r :=
    pair_mem_pairSep.mpr ⟨hi,hf i hi,hi,rfl⟩
  have hr : ZFSet.IsFunc (dom t) Bin r := by
    refine ⟨fun _ hx ↦ ?_,fun i hi ↦ ⟨_,hp i hi,fun s hs ↦ ?_⟩⟩
    · obtain ⟨i,hi,s,hs,rfl,_⟩ := ZFSet.mem_pairSep.mp hx
      exact ZFSet.pair_mem_prod.mpr ⟨hi,hs⟩
    obtain ⟨_,_,_,heq⟩ := pair_mem_pairSep.mp hs
    exact heq
  have hr' (i) (hi : i ∈ dom t) : apply r i = f i hi :=
    apply_eq_of_mem (isFunction_of_isFunc hr) (hp i hi)
  have hle (i) (hi : i ∈ dom t) (j) (hj : j ∈ dom t) (s) (hs : s ∈ Bin)
      (hri : Ray (apply r i) s) (hrj : Ray (apply r j) s) : b i hi ≤ b j hj := by
    rw [hr' i hi] at hri
    rw [hr' j hj] at hrj
    have him : zfNat (b i hi) ∈ dom (f i hi) := by rw [he,zfNat_mem_iff]; omega
    by_contra! hn
    have hni : zfNat (b i hi) ∉ dom (f j hj) := by rw [he,zfNat_mem_iff]; omega
    have heq := hrj.2 _ (finSeqs_subset_dom_of_subset hri.1 him) hni
    rw [patch_apply (hf i hi) hs hri.1 him,hl] at heq
    exact one_ne_zero (zfNat_injective heq)
  refine ⟨r,mem_finSeqs.mpr ⟨_,word_dom ht,hr⟩,⟨hr,fun i hi ↦ ?_,fun i hi j hj s hs x y ↦ ?_⟩,
    fun i hi ↦ ?_⟩
  · rw [hr' i hi]; exact hsub i hi
  · have heq := le_antisymm (hle i hi j hj s hs x y) (hle j hj i hi s hs y x)
    exact (ha i hi).trans ((congrArg zfNat (Nat.add_left_cancel heq)).trans (ha j hj).symm)
  rw [hr' i hi,he,zfNat_subset_iff]
  unfold b
  omega

private theorem patch_higher (hg : g ∈ omegaFunsIn V) :
    ∃ f ∈ omegaFunsIn V, (∀ n ∈ NatSet, apply g n ∈ apply f n) ∧
      ∀ i ∈ NatSet, ∀ j ∈ NatSet, i ⊆ j → apply f i ⊆ apply f j := by
  classical
  obtain ⟨hgV,hgf⟩ := mem_omegaFunsIn.mp hg
  let R (n b : ZFSet.{u}) := ∀ i ∈ insert n n, apply g i ∈ b
  let S (n b : ZFSet.{u}) := R n b ∧ ∀ a ∈ NatSet, R n a → b ⊆ a
  obtain ⟨f,hf,hff,hh⟩ := exists_selector_of_definable (M := V) omega_mem omega_mem
    (P := S) (by unfold S R; zfdef) fun n hn ↦ by
      have hex : ∃ a : ℕ, R n (zfNat a) := by
        obtain ⟨b,hb,hh⟩ := exists_omega_bound_finite
          ((finite_of_mem_omega (ZFSet.omega_succ hn)).image (apply g)) (by
            rintro _ ⟨i,hi,rfl⟩
            exact apply_mem_codomain hgf (isOrdinal_omega.isTransitive _ (ZFSet.omega_succ hn) hi))
        obtain ⟨b,rfl⟩ := mem_omega_iff.mp hb
        exact ⟨b,fun i hi ↦ hh _ ⟨i,hi,rfl⟩⟩
      refine ⟨_,zfNat_mem_omega (Nat.find hex),Nat.find_spec hex,fun a ha h ↦ ?_⟩
      obtain ⟨a,rfl⟩ := mem_omega_iff.mp ha
      exact zfNat_subset_iff.mpr (Nat.find_min' hex h)
  refine ⟨f,mem_omegaFunsIn.mpr ⟨hf,hff⟩,fun n hn ↦ (hh _ hn).1 _ (ZFSet.mem_insert _ _),
    fun i hi j hj hij ↦ (hh _ hi).2 _ (apply_mem_codomain hff hj) fun k hk ↦ (hh _ hj).1 k ?_⟩
  obtain ⟨i,rfl⟩ := mem_omega_iff.mp hi
  obtain ⟨j,rfl⟩ := mem_omega_iff.mp hj
  exact zfNat_subset_iff.mpr (Nat.succ_le_succ (zfNat_subset_iff.mp hij)) hk

private theorem patch_modify (hx : x ∈ maps V) (ht : t ∈ Bin) (hg : g ∈ omegaFunsIn V) :
    ∃ y ∈ maps V, Off t x y ∧ Rising t y ∧ ¬ EventuallyLeCone t y g := by
  obtain ⟨f,hf,hh,hm⟩ := patch_higher hg
  obtain ⟨hfV,hff⟩ := mem_omegaFunsIn.mp hf
  obtain ⟨hxV,hxf⟩ := mem_maps.mp hx
  have htV := trans (bin_mem (V := V)) ht
  let R (s a : ZFSet.{u}) := (Ray t s → a = apply f (dom s)) ∧ (¬ Ray t s → a = apply x s)
  obtain ⟨y,hy,hfy,he⟩ := exists_selector_of_definable (M := V) bin_mem omega_mem
    (P := R) (by unfold R Ray; zfdef) fun s hs ↦ by
      by_cases h : Ray t s
      · exact ⟨_,apply_mem_codomain hff (mem_omega_iff.mpr (seq_dom hs)),
          fun _ ↦ rfl,fun hn ↦ (hn h).elim⟩
      exact ⟨_,apply_mem_codomain hxf hs,fun hh ↦ (h hh).elim,fun _ ↦ rfl⟩
  refine ⟨y,mem_maps.mpr ⟨hy,hfy⟩,fun s hs h ↦ ((he s hs).2 h).symm,
    fun s hs r hr hts htr hsr ↦ ?_,?_⟩
  · rw [(he _ hs).1 hts,(he _ hr).1 htr]
    exact hm _ (mem_omega_iff.mpr (seq_dom hs)) _ (mem_omega_iff.mpr (seq_dom hr)) hsr
  rintro ⟨m,hmo,h⟩
  obtain ⟨m,rfl⟩ := mem_omega_iff.mp hmo
  obtain ⟨j,hj⟩ := seq_dom ht
  obtain ⟨s,hs,hd,hts,hz⟩ := longer ht (n := max j m)
    (by rw [hj,zfNat_subset_iff]; exact le_max_left _ _) 0 (by decide)
  have hr : Ray t s := ⟨hts,by rw [hd]; exact hz⟩
  have hle := h s hs hr (by rw [hd,zfNat_subset_iff]; exact le_max_right _ _)
  rw [(he _ hs).1 hr] at hle
  exact ZFSet.mem_irrefl _ (hle (hh _ (mem_omega_iff.mpr (seq_dom hs))))

private theorem top_valid : Valid V (cells V) := by
  obtain ⟨w,hw,hwf,_⟩ := exists_selector_of_definable (M := V) bin_mem omega_mem
    (P := fun _ b ↦ b = ∅) (by zfdef) fun _ _ ↦ ⟨_,ZFSet.omega_zero,rfl⟩
  have hw' := mem_maps.mpr ⟨hw,hwf⟩
  refine ⟨⟨w,hw',hw',fun _ h _ ↦ h⟩,fun x hx _ c hc hcx t ht ↦ ?_⟩
  obtain ⟨m,hm⟩ := cell_bound hc
  obtain ⟨r,hr,hsp,hle⟩ := patch_roots ht m
  let K (y : ZFSet.{u}) := ∀ s ∈ Bin, (∀ i ∈ dom t, ¬ Ray (apply r i) s) → apply x s = apply y s
  let A := ZFSet.sep K (maps V)
  have hB := bin_mem (V := V)
  have htV := trans (words_mem (V := V)) ht
  have hrV := trans (words_mem (V := V)) hr
  have hxV := (mem_maps.mp hx).1
  have hA : A ∈ powersetIn V (maps V) := (mem_powersetIn maps_mem).mpr
    ⟨sep_mem_of_definable (by unfold K Ray; zfdef) maps_mem,ZFSet.sep_subset⟩
  refine ⟨A,hA,hA,word_dom ht,fun y hy ↦ ?_,r,hr,hsp,⟨x,hx,?_⟩,fun s hs h y hy z hz ↦
    ((ZFSet.mem_sep.mp hy).2 s hs h).symm.trans ((ZFSet.mem_sep.mp hz).2 s hs h)⟩
  · obtain ⟨hy,h⟩ := ZFSet.mem_sep.mp hy
    refine ⟨⟨hy,fun _ h _ ↦ h⟩,fun p hp ↦ ?_⟩
    obtain ⟨s,hs,b,_,rfl⟩ := ZFSet.mem_prod.mp ((mem_maps.mp hx).2.1 (hcx hp))
    refine (pair_mem_iff_eq_apply (mem_maps.mp hy).2 hs).mpr
      (((pair_mem_iff_eq_apply (mem_maps.mp hx).2 hs).mp (hcx hp)).trans (h _ hs ?_))
    intro i hi h
    exact ZFSet.mem_irrefl _ (finSeqs_subset_dom_of_subset h.1 (hle _ hi (hm _ _ hp)))
  have hL (n : ℕ) (hn : zfNat n ⊆ dom t) : A ⊆ L V (zfNat n) A r := by
    induction n with
    | zero => rw [show zfNat.{u} 0 = ∅ from rfl,L_zero]
    | succ n ih =>
      have hi := hn (zfNat_mem_iff.mpr (Nat.lt_succ_self n))
      have h₀ := ih (nle (word_dom ht) hi)
      intro y hy
      refine (L_succ (zfNat_mem_omega n)).mpr ⟨h₀ hy,fun g hg ↦ ?_⟩
      obtain ⟨hy,h⟩ := ZFSet.mem_sep.mp hy
      obtain ⟨z,hz,hoff,hrise,hesc⟩ := patch_modify hy (apply_mem_codomain hsp.1 hi) hg
      refine ⟨z,h₀ (ZFSet.mem_sep.mpr ⟨hz,fun s hs h' ↦
        (h s hs h').trans (hoff s hs (h' _ hi))⟩),fun s hs h' ↦
          hoff s hs (h' _ (ZFSet.mem_insert _ _)),hrise,hesc⟩
  obtain ⟨n,hn⟩ := mem_omega_iff.mp (word_dom ht)
  rw [hn]
  exact hL n hn.symm.subset (ZFSet.mem_sep.mpr ⟨hx,fun _ _ _ ↦ rfl⟩)

end TopologyByExample.OpenProblems.Resolved.TbeOp0006.MichaelZero

namespace TopologyByExample.OpenProblems.Resolved.TbeOp0006.MichaelZero

open Forcing Forcing.TransitiveModel Forcing.ProperPreservation Forcing.PartitionForcing
  Forcing.ProperIteration Forcing.BinarySequence

variable {V W : Set ZFSet.{u}} [TransitiveModel V] [TransitiveModel W]
  {N a b c d w x y z e f g h i j k l m n p q r s t u v A B C D P Q R X Y T : ZFSet.{u}}

open Forcing.Iterand Forcing.TreePoset Forcing.CaptureFormula Forcing.FormulaMeta

/-! ### Capturing an interval-bounded real -/

private def Jumps (t q B y : ZFSet.{u}) :=
  ∀ i ∈ B, ∀ j ∈ B, i ∈ j → (∀ l ∈ B, i ∈ l → l ∉ j) →
    ∀ s ∈ Bin, Ray t s → apply q i ⊆ dom s → j ⊆ apply y s

private def RayJump (V : Set ZFSet.{u}) [TransitiveModel V] :=
  ∀ k ∈ NatSet, ∀ r ∈ finSeqs Bin, k ∈ dom r → ∀ x ∈ maps V, ∀ A ∈ V,
    (∀ y ∈ maps V, y ∉ A → ∃ p ∈ finSubsetsIn V y, ∀ z ∈ maps V, p ⊆ z → z ∉ A) →
    A ⊆ maps V → x ∈ L V (insert k k) A r →
    ∃ q ∈ omegaFunsIn V, ∀ B ∈ V, B ⊆ NatSet → (∀ n ∈ NatSet, ∃ m ∈ B, n ∈ m) →
      ∃ y ∈ L V k A r, Rising (apply r k) y ∧ Jumps (apply r k) q B y

private def Good (a z q n : ZFSet.{u}) : Prop :=
  ∀ i ∈ NatSet, n ⊆ i → i ⊆ apply q n → apply z i ⊆ apply a i

private theorem Wins.change (h : Wins a z N m u x) (hm : m ∈ NatSet)
    (hu : u ∈ cantorRealsIn V) (hxy : Agree m x y) : Wins a z N m u y := by
  intro i hi hni
  obtain ⟨hs,hd⟩ := map_pref hu (isOrdinal_omega.isTransitive _ hm hi)
  rw [← hxy _ hs (by rw [hd]; exact succ_le hm hi)]
  exact h i hi hni

private def Above (q f m : ZFSet.{u}) : Prop :=
  ∀ n ∈ NatSet, m ⊆ n → apply f n ⊆ apply q n

private theorem diag (hX : X ∈ V) {S : ZFSet.{u} → ZFSet.{u} → Prop}
    (hs : Definable2 V S) (hfin : ∀ m ∈ NatSet, {p | p ∈ X ∧ S m p}.Finite)
    {R : ZFSet.{u} → ZFSet.{u} → ZFSet.{u} → Prop}
    (hr : Definable3 V R) (h : ∀ m ∈ NatSet, ∀ p ∈ X, S m p → ∃ f ∈ omegaFunsIn V, R m p f) :
    ∃ q ∈ omegaFunsIn V, (∀ i ∈ NatSet, i ⊆ apply q i) ∧
      ∀ m ∈ NatSet, ∀ p ∈ X, S m p → ∃ f ∈ omegaFunsIn V, R m p f ∧ Above q f m := by
  let Y := ZFSet.pairSep S NatSet X
  have hY : Y ∈ V := pairSep_mem hs omega_mem hX
  obtain ⟨F,hF,hf,hf'⟩ := exists_selector_of_definable hY omegaFunsIn_mem
    (P := fun y f ↦ ∀ m ∈ NatSet, ∀ p ∈ X, y = ZFSet.pair m p → R m p f)
    (by zfdef [hr]) fun y hy ↦ by
      obtain ⟨m,hm,p,hp,rfl,hsp⟩ := ZFSet.mem_pairSep.mp hy
      obtain ⟨f,hf,hf'⟩ := h _ hm p hp hsp
      refine ⟨f,hf,fun m _ p _ he ↦ ?_⟩
      obtain ⟨rfl,rfl⟩ := ZFSet.pair_inj.mp he
      exact hf'
  let K (n b : ZFSet.{u}) := n ⊆ b ∧ ∀ m ∈ insert n n, ∀ p ∈ X, S m p →
    apply (apply F (ZFSet.pair m p)) n ⊆ b
  have hk : Definable2 V K := by unfold K; zfdef [hs]
  obtain ⟨q,hq,hqf,hb⟩ := exists_selector_of_definable omega_mem omega_mem hk fun n hn ↦ by
    let Z := ⋃ m ∈ {m | m ∈ insert n n}, ZFSet.pair m '' {p | p ∈ X ∧ S m p}
    have hz : Z.Finite := (finite_of_mem_omega (ZFSet.omega_succ hn)).biUnion fun m hm ↦
      (hfin _ (isOrdinal_omega.isTransitive _ (ZFSet.omega_succ hn) hm)).image _
    have hz' : ∀ y ∈ Z, apply (apply F y) n ∈ NatSet := by
      intro y hy
      obtain ⟨m,hm,p,⟨hp,hs⟩,rfl⟩ := Set.mem_iUnion₂.mp hy
      have hm' := isOrdinal_omega.isTransitive _ (ZFSet.omega_succ hn) hm
      have hy' := apply_mem_codomain hf (ZFSet.mem_pairSep.mpr ⟨_,hm',_,hp,rfl,hs⟩)
      exact apply_mem_codomain (mem_omegaFunsIn.mp hy').2 hn
    let I := {i : ℕ | zfNat i ∈ (fun y ↦ apply (apply F y) n) '' Z}
    have hi : I.Finite := (hz.image _).preimage zfNat_injective.injOn
    obtain ⟨i,hi⟩ := hi.bddAbove
    refine ⟨_,union_mem_of_isOrdinal isOrdinal_omega hn (zfNat_mem_omega i),
      fun _ h ↦ ZFSet.mem_union.mpr (.inl h),fun m hm p hp hsp ↦ ?_⟩
    have hmem : ZFSet.pair m p ∈ Z := Set.mem_iUnion₂.mpr ⟨m,hm,p,⟨hp,hsp⟩,rfl⟩
    obtain ⟨j,hj⟩ := mem_omega_iff.mp (hz' _ hmem)
    have hji := hi (show j ∈ I from ⟨_,hmem,hj⟩)
    rw [hj]
    exact fun _ h ↦ ZFSet.mem_union.mpr (.inr (zfNat_subset_iff.mpr hji h))
  refine ⟨q,mem_omegaFunsIn.mpr ⟨hq,hqf⟩,fun i hi ↦ (hb i hi).1,fun m hm p hp hsp ↦ ?_⟩
  have hy : ZFSet.pair m p ∈ Y := ZFSet.mem_pairSep.mpr ⟨_,hm,_,hp,rfl,hsp⟩
  refine ⟨_,apply_mem_codomain hf hy,hf' _ hy m hm p hp rfl,fun n hn hmn ↦ ?_⟩
  refine (hb n hn).2 m ?_ p hp hsp
  obtain ⟨m,rfl⟩ := mem_omega_iff.mp hm
  obtain ⟨n,rfl⟩ := mem_omega_iff.mp hn
  exact zfNat_mem_iff.mpr (Nat.lt_succ_of_le (zfNat_subset_iff.mp hmn))

private def SmallCell (m c : ZFSet.{u}) : Prop :=
  ∀ p ∈ c, ∃ s ∈ Bin, dom s ⊆ m ∧ ∃ b ∈ insert m m, p = ZFSet.pair s b

private def Meets (t x : ZFSet.{u}) : Prop :=
  ∀ s ∈ Bin, ∀ b ∈ NatSet, ZFSet.pair s b ∈ t → b ⊆ apply x s

private theorem small_finite (hm : m ∈ NatSet) : {c | SmallCell m c}.Finite := by
  obtain ⟨m,rfl⟩ := mem_omega_iff.mp hm
  refine Set.Finite.of_injOn (f := fun c : ZFSet.{u} ↦ {p | p ∈ c})
    (t := 𝒫 (Set.image2 ZFSet.pair {s | s ∈ Bin ∧ dom s ⊆ zfNat m}
      {b | b ∈ zfNat (m+1)})) ?_ ?_ ((finite_level m).image2 _ (finite_zfNat (m+1))).powerset
  · intro c hc p hp
    obtain ⟨s,hs,hd,b,hb,rfl⟩ := hc _ hp
    exact ⟨s,⟨hs,hd⟩,b,hb,rfl⟩
  exact fun _ _ _ _ h ↦ ZFSet.ext fun p ↦ Set.ext_iff.mp h p

private theorem small_eventually (hc : c ∈ cells V) :
    ∃ k ∈ NatSet, ∀ m ∈ NatSet, k ⊆ m → SmallCell m c := by
  obtain ⟨i,hi⟩ := cell_bound hc
  have hv : {j : ℕ | ∃ s, ZFSet.pair s (zfNat j) ∈ c}.Finite := by
    have hf : {b | ∃ s, ZFSet.pair s b ∈ c}.Finite := by
      refine finite_of_relation (finite_of_mem_finSubsetsIn graph_mem hc)
        (fun z b ↦ ∃ s, z = ZFSet.pair s b) ?_ ?_
      · rintro z _ x y ⟨s,hs⟩ ⟨t,ht⟩
        exact (ZFSet.pair_inj.mp (hs.symm.trans ht)).2
      rintro b ⟨s,h⟩
      exact ⟨_,h,s,rfl⟩
    exact hf.preimage zfNat_injective.injOn
  obtain ⟨j,hj⟩ := hv.bddAbove
  refine ⟨_,zfNat_mem_omega (max i j),fun m hm hle p hp ↦ ?_⟩
  obtain ⟨m,rfl⟩ := mem_omega_iff.mp hm
  obtain ⟨s,hs,b,hb,rfl⟩ := ZFSet.mem_prod.mp (subset_of_mem_finSubsetsIn graph_mem hc hp)
  obtain ⟨k,rfl⟩ := mem_omega_iff.mp hb
  have hkj : k ≤ j := hj (show ∃ s, ZFSet.pair s (zfNat k) ∈ c from ⟨s,hp⟩)
  have hmm := zfNat_subset_iff.mp hle
  exact ⟨s,hs,(nle (zfNat_mem_omega i) (hi s _ hp)).trans (zfNat_subset_iff.mpr (by omega)),
    _,zfNat_mem_iff.mpr (show k < m+1 by omega),rfl⟩

private theorem cant_extend (hs : s ∈ Bin) :
    ∃ u ∈ cantorRealsIn V, s ⊆ u := by
  have hsV := trans (bin_mem (V := V)) hs
  have h2 := trans (omega_mem (M := V)) (zfNat_mem_omega 2)
  obtain ⟨u,hu,huf,h⟩ := exists_selector_of_definable omega_mem h2
    (P := fun i v ↦ i ∈ dom s → v = apply s i) (by zfdef) fun i _ ↦ by
      by_cases hi : i ∈ dom s
      · exact ⟨_,apply_mem_codomain (seq_isFunc hs) hi,fun _ ↦ rfl⟩
      exact ⟨_,zero_mem_two,fun h ↦ (hi h).elim⟩
  refine ⟨u,mem_cantorRealsIn.mpr ⟨hu,huf⟩,fun p hp ↦ ?_⟩
  obtain ⟨i,hi,v,_,rfl⟩ := seq_pair hs hp
  have hi' := isOrdinal_omega.isTransitive _ (mem_omega_iff.mpr (seq_dom hs)) hi
  exact (pair_mem_iff_eq_apply huf hi').mpr
    (((pair_mem_iff_eq_apply (seq_isFunc hs) hi).mp hp).trans
    (h i hi' hi).symm)

private theorem prefix_requirements (ht : Tall a) (hu : u ∈ cantorRealsIn V) (hx : x ∈ maps V)
    (hm : m ∈ NatSet) (hz : IncreasingReal z) (hzm : apply z m ⊆ apply a m)
    (hw : Wins a z N m u x) :
    ∃ t ∈ cells V, SmallCell m t ∧ Meets t x ∧
      ∀ y ∈ maps V, Meets t y → Wins a z N m u y := by
  classical
  let s (i : ZFSet.{u}) := restrict u (insert i i)
  let b (i : ZFSet.{u}) := if apply x (s i) ⊆ m then apply x (s i) else m
  have hs (i) (hi : i ∈ m) := map_pref hu (isOrdinal_omega.isTransitive _ hm hi)
  have hb (i) (hi : i ∈ m) : b i ∈ insert m m ∧ b i ⊆ apply x (s i) := by
    have hv := apply_mem_codomain (mem_maps.mp hx).2 (hs i hi).1
    unfold b
    split
    · rename_i h
      refine ⟨?_,subset_rfl⟩
      obtain ⟨j,hj⟩ := mem_omega_iff.mp hv
      obtain ⟨l,hl⟩ := mem_omega_iff.mp hm
      rw [show apply x (s i) = zfNat j from hj,hl]
      rw [show apply x (s i) = zfNat j from hj,hl,zfNat_subset_iff] at h
      exact zfNat_mem_iff.mpr (Nat.lt_succ_of_le h)
    rename_i h
    refine ⟨ZFSet.mem_insert _ _,?_⟩
    obtain ⟨j,hj⟩ := mem_omega_iff.mp hv
    obtain ⟨l,hl⟩ := mem_omega_iff.mp hm
    rw [show apply x (s i) = zfNat j from hj,hl,zfNat_subset_iff] at h ⊢
    omega
  obtain ⟨t,htt,htt'⟩ := exists_mem_finSubsetsIn (graph_mem (V := V))
    ((finite_of_mem_omega hm).image fun i ↦ ZFSet.pair (s i) (b i)) (by
      rintro _ ⟨i,hi,rfl⟩
      exact ZFSet.pair_mem_prod.mpr ⟨(hs i hi).1,
        isOrdinal_omega.isTransitive _ (ZFSet.omega_succ hm) (hb i hi).1⟩)
  refine ⟨t,htt,fun p hp ↦ ?_,fun r _ v _ hp ↦ ?_,fun y hy hmt i hi hni ↦ ?_⟩
  · obtain ⟨i,hi,rfl⟩ := (htt' _).mp hp
    exact ⟨_,(hs i hi).1,by rw [(hs i hi).2]; exact succ_le hm hi,_,(hb i hi).1,rfl⟩
  · obtain ⟨i,hi,hp⟩ := (htt' _).mp hp
    obtain ⟨rfl,rfl⟩ := ZFSet.pair_inj.mp hp
    exact (hb i hi).2
  have hi' := isOrdinal_omega.isTransitive _ hm hi
  have hb' := hmt _ (hs i hi).1 _ (isOrdinal_omega.isTransitive _
    (ZFSet.omega_succ hm) (hb i hi).1) ((htt' _).mpr ⟨i,hi,rfl⟩)
  have hv := union_mem_of_isOrdinal isOrdinal_omega (ZFSet.omega_succ hi')
    (apply_mem_codomain (mem_maps.mp hy).2 (hs i hi).1)
  by_cases h : apply x (s i) ⊆ m
  · rw [show b i = apply x (s i) from ite_eq_left h] at hb'
    refine (hw i hi hni).trans (map_tall_mono ht hv (union_mem_of_isOrdinal isOrdinal_omega
      (ZFSet.omega_succ hi') (apply_mem_codomain (mem_maps.mp hx).2 (hs i hi).1)) ?_)
    exact fun _ h ↦ ZFSet.mem_union.mpr ((ZFSet.mem_union.mp h).imp_right fun h ↦ hb' h)
  rw [show b i = m from ite_eq_right h] at hb'
  exact (hz m hm i hi).trans (hzm.trans (map_tall_mono ht hv hm fun _ h ↦
    ZFSet.mem_union.mpr (.inr (hb' h))))

private theorem map_restrict_len {u : ZFSet.{u}} (hu : ZFSet.IsFunc ZFSet.omega (zfNat 2) u)
    (m : ℕ) : dom (restrict u (zfNat m)) = zfNat m :=
  dom_eq_of_isFunc (isFunc_restrict_of_subset hu
    (isOrdinal_omega.isTransitive _ (zfNat_mem_omega m)))

private theorem map_binary_compact {A : ZFSet.{u} → ZFSet.{u} → Prop} (hA : Definable2 V A)
    (hcl : ∀ m ∈ ZFSet.omega, ∃ u ∈ cantorRealsIn V,
      ∀ i ∈ m, A i (restrict u (insert i i))) :
    ∃ u ∈ cantorRealsIn V, ∀ i ∈ ZFSet.omega, A i (restrict u (insert i i)) := by
  let R (s m : ZFSet.{u}) := ∃ u ∈ cantorRealsIn V, s ⊆ u ∧
    ∀ i ∈ m, A i (restrict u (insert i i))
  let T := ZFSet.sep (fun s ↦ ∀ m ∈ ZFSet.omega, R s m) rndBinSeqs
  have hC := cantorRealsIn_mem (M := V)
  have hT : T ∈ V := sep_mem_of_definable (by unfold R; zfdef [hA]) rndBinSeqs_mem
  have hp : rndIsPrunedTree T := by
    refine ⟨⟨ZFSet.sep_subset,fun s hs m hm hms ↦ ?_⟩,?_,fun s hs ↦ ?_⟩
    · obtain ⟨hs,hs'⟩ := ZFSet.mem_sep.mp hs
      refine ZFSet.mem_sep.mpr ⟨mem_finSeqs.mpr
        ⟨m,hm,isFunc_restrict_of_subset (seq_isFunc hs) hms⟩,fun k hk ↦ ?_⟩
      obtain ⟨u,hu,hsu,hr⟩ := hs' k hk
      exact ⟨u,hu,fun _ h ↦ hsu (mem_restrict.mp h).1,hr⟩
    · refine ZFSet.mem_sep.mpr ⟨empty_mem_rndBinSeqs,fun m hm ↦ ?_⟩
      obtain ⟨u,hu,hr⟩ := hcl m hm
      exact ⟨u,hu,ZFSet.empty_subset _,hr⟩
    obtain ⟨hs,hs'⟩ := ZFSet.mem_sep.mp hs
    let t (b : ZFSet.{u}) := insert (ZFSet.pair (dom s) b) s
    by_cases h : ∀ m ∈ ZFSet.omega, R (t ∅) m
    · exact ⟨_,zero_mem_two,ZFSet.mem_sep.mpr ⟨snoc_mem_rndBinSeqs hs zero_mem_two,h⟩⟩
    obtain ⟨m,hm⟩ := not_forall.mp h
    obtain ⟨hm,h⟩ := Classical.not_imp.mp hm
    have h1 := (zfNat_mem_iff (m := 1) (n := 2)).mpr (by decide)
    refine ⟨_,h1,ZFSet.mem_sep.mpr ⟨snoc_mem_rndBinSeqs hs h1,fun k hk ↦ ?_⟩⟩
    obtain ⟨u,hu,hsu,hr⟩ := hs' _ (union_mem_of_isOrdinal isOrdinal_omega hm hk)
    have huf := (mem_cantorRealsIn.mp hu).2
    obtain ⟨b,hb,-⟩ := huf.2 _ (mem_omega_iff.mpr (seq_dom hs))
    have ht : t b ⊆ u := fun _ hz ↦ (ZFSet.mem_insert_iff.mp hz).elim
      (fun he ↦ he.symm ▸ hb) (fun hz ↦ hsu hz)
    rcases eq_zero_or_one_of_mem_two (ZFSet.pair_mem_prod.mp (huf.1 hb)).2 with rfl | rfl
    · exact (h ⟨u,hu,ht,fun i hi ↦ hr i (ZFSet.mem_union.mpr (Or.inl hi))⟩).elim
    exact ⟨u,hu,ht,fun i hi ↦ hr i (ZFSet.mem_union.mpr (Or.inr hi))⟩
  obtain ⟨u,hu,ht⟩ := exists_branch_of_rndIsPrunedTree hT hp
  have huf := (mem_cantorRealsIn.mp hu).2
  refine ⟨u,hu,fun n hn ↦ ?_⟩
  obtain ⟨n,rfl⟩ := mem_omega_iff.mp hn
  obtain ⟨hs,hr⟩ := ZFSet.mem_sep.mp ((inTreeBody_iff_restrict huf).mp ht (n+1))
  obtain ⟨v,hv,hsv,hv'⟩ := hr _ (zfNat_mem_omega (n+1))
  have he := eq_restrict_of_subset_cantor (mem_cantorRealsIn.mp hv).2 hs hsv
  rw [map_restrict_len huf] at he
  change A (zfNat n) (restrict u (zfNat (n+1)))
  rw [he]
  exact hv' _ (zfNat_mem_iff.mpr (Nat.lt_succ_self n))

private theorem closed (ha : a ∈ omegaFunsIn V) (hz : z ∈ omegaFunsIn V)
    (hN : N ∈ NatSet) (hp : P ∈ V) : ∃ R ∈ V, R ⊆ cells V ∧
      ∀ x, Live V R x ↔ Live V P x ∧ CoversZ V a z N x := by
  have hM := maps_mem (V := V)
  have hC := cantorRealsIn_mem (M := V)
  have haV := (mem_omegaFunsIn.mp ha).1
  have hzV := (mem_omegaFunsIn.mp hz).1
  have hNV := trans (omega_mem (M := V)) hN
  let K (c : ZFSet.{u}) := c ∈ P ∧ ∃ x ∈ maps V, c ⊆ x ∧ CoversZ V a z N x
  let R := ZFSet.sep K (cells V)
  have hR : R ∈ V := sep_mem_of_definable (by unfold K CoversZ Wins; zfdef) cells_mem
  refine ⟨R,hR,ZFSet.sep_subset,fun x ↦ ⟨fun hx ↦ ⟨⟨hx.1,fun c hc hcx ↦
    (ZFSet.mem_sep.mp (hx.2 _ hc hcx)).2.1⟩,?_⟩,fun ⟨hx,h⟩ ↦
      ⟨hx.1,fun c hc hcx ↦ ZFSet.mem_sep.mpr ⟨hc,hx.2 _ hc hcx,x,hx.1,hcx,h⟩⟩⟩⟩
  have hxV := (mem_maps.mp hx.1).1
  refine map_binary_compact (A := fun i s ↦ N ⊆ i →
    apply z i ⊆ apply a (insert i i ∪ apply x s)) (by zfdef) fun m hm ↦ ?_
  obtain ⟨c,hc,hcx,hh⟩ := cell_exists hx.1 hm
  obtain ⟨_,_,y,hy,hcy,u,hu,hwin⟩ := ZFSet.mem_sep.mp (hx.2 c hc hcx)
  exact ⟨u,hu,Wins.change (fun i hi ↦ hwin i (isOrdinal_omega.isTransitive _ hm hi))
    hm hu (Agree.symm (hh y hy hcy))⟩

private theorem wins_eq (hw : Wins a z N m u x) (hm : m ∈ NatSet)
    (h : restrict u m = restrict v m) : Wins a z N m v x := by
  intro i hi hni
  have he := congrArg (fun x ↦ restrict x (insert i i)) h
  rw [restrict_restrict_of_subset (succ_le hm hi),restrict_restrict_of_subset (succ_le hm hi)] at he
  rw [← he]
  exact hw _ hi hni


private theorem add_word (ht : t ∈ finSeqs Bin) (hs : s ∈ Bin) :
    snoc t s ∈ finSeqs Bin ∧ dom (snoc t s) = insert (dom t) (dom t) ∧
      apply (snoc t s) (dom t) = s ∧ ∀ i ∈ dom t, apply (snoc t s) i = apply t i := by
  have hf := word_func ht
  have h : ZFSet.IsFunc (insert (dom t) (dom t)) Bin (snoc t s) := by
    constructor
    · intro z hz
      rcases mem_snoc.mp hz with rfl | hz
      · exact ZFSet.pair_mem_prod.mpr ⟨ZFSet.mem_insert _ _,hs⟩
      obtain ⟨i,hi,y,hy,rfl⟩ := ZFSet.mem_prod.mp (hf.1 hz)
      exact ZFSet.pair_mem_prod.mpr ⟨ZFSet.mem_insert_of_mem _ hi,hy⟩
    intro i hi
    rcases ZFSet.mem_insert_iff.mp hi with rfl | hi
    · refine ⟨s,mem_snoc.mpr (.inl rfl),fun z hz ↦ ?_⟩
      rcases mem_snoc.mp hz with h | h
      · exact (ZFSet.pair_inj.mp h).2
      exact (ZFSet.mem_irrefl _ (mem_dom.mpr ⟨_,h⟩)).elim
    obtain ⟨z,hz,hu⟩ := hf.2 i hi
    refine ⟨z,subset_snoc t s hz,fun y hy ↦ ?_⟩
    rcases mem_snoc.mp hy with h | h
    · exact (ZFSet.mem_irrefl _ ((ZFSet.pair_inj.mp h).1 ▸ hi)).elim
    exact hu _ h
  exact ⟨mem_finSeqs.mpr ⟨_,ZFSet.omega_succ (word_dom ht),h⟩,dom_eq_of_isFunc h,
    (pair_mem_iff_apply_eq h (ZFSet.mem_insert _ _)).mp (mem_snoc.mpr (.inl rfl)),
    fun _ hi ↦ (pair_mem_iff_apply_eq h (ZFSet.mem_insert_of_mem _ hi)).mp
      (subset_snoc t s (pair_apply_mem_of_isFunc hf hi))⟩

private def Short (m w : ZFSet.{u}) :=
  dom w ⊆ m ∧ ∀ i ∈ dom w, dom (apply w i) ⊆ m

private theorem short_eventually (hw : w ∈ finSeqs Bin) :
    ∃ k ∈ NatSet, ∀ m ∈ NatSet, k ⊆ m → Short m w := by
  obtain ⟨b,hb,h⟩ := map_finite_bound (finite_of_mem_omega (word_dom hw))
    (fun i ↦ dom (apply w i)) fun _ hi ↦ mem_omega_iff.mpr (seq_dom
      (apply_mem_codomain (word_func hw) hi))
  exact ⟨_,union_mem_of_isOrdinal isOrdinal_omega (word_dom hw) hb,fun _ _ hle ↦
    ⟨fun _ hx ↦ hle (ZFSet.mem_union.mpr (.inl hx)),fun _ hi _ hx ↦
      hle (ZFSet.mem_union.mpr (.inr (h _ hi hx)))⟩⟩

private theorem short_finite (hm : m ∈ NatSet) : {w | w ∈ finSeqs Bin ∧ Short m w}.Finite := by
  obtain ⟨m,rfl⟩ := mem_omega_iff.mp hm
  refine Set.Finite.of_injOn (f := fun w : ZFSet.{u} ↦ {p | p ∈ w})
    (t := 𝒫 (Set.image2 ZFSet.pair {i | i ∈ zfNat m} {s | s ∈ Bin ∧ dom s ⊆ zfNat m}))
    ?_ ?_ ((finite_zfNat m).image2 _ (finite_level m)).powerset
  · rintro w ⟨hw,hd,h⟩ p hp
    have hf := word_func hw
    obtain ⟨i,hi,s,hs,rfl⟩ := ZFSet.mem_prod.mp (hf.1 hp)
    exact ⟨i,hd hi,s,⟨hs,by rw [(pair_mem_iff_eq_apply hf hi).mp hp]; exact h i hi⟩,rfl⟩
  exact fun _ _ _ _ h ↦ ZFSet.ext fun p ↦ Set.ext_iff.mp h p

private theorem closed_part (hp : P ∈ V) (hc : c ∈ cells V) :
    ∃ A ∈ V, A ⊆ maps V ∧ (∀ x, x ∈ A ↔ Live V P x ∧ c ⊆ x) ∧
      ∀ y ∈ maps V, y ∉ A → ∃ p ∈ finSubsetsIn V y, ∀ z ∈ maps V, p ⊆ z → z ∉ A := by
  let A := ZFSet.sep (fun x ↦ Live V P x ∧ c ⊆ x) (maps V)
  have hcV := trans cells_mem hc
  have ha : A ∈ V := sep_mem_of_definable (by zfdef [live_def (V := V)]) maps_mem
  have hi (x) : x ∈ A ↔ Live V P x ∧ c ⊆ x :=
    ZFSet.mem_sep.trans ⟨And.right,fun h ↦ ⟨h.1.1,h⟩⟩
  refine ⟨_,ha,ZFSet.sep_subset,hi,fun y hy hn ↦ ?_⟩
  by_contra! hh
  have hyV := (mem_maps.mp hy).1
  have hr (i : ℕ) : ∃ z ∈ A, Agree (zfNat i) y z := by
    obtain ⟨d,hd,hdy,h⟩ := cell_exists hy (zfNat_mem_omega i)
    have hd' : d ∈ finSubsetsIn V y := (mem_finSubsetsIn_iff hyV).mpr
      ⟨hdy,finite_of_mem_finSubsetsIn graph_mem hd⟩
    obtain ⟨z,hz,hdz,hza⟩ := hh _ hd'
    exact ⟨z,hza,h z hz hdz⟩
  obtain ⟨m,hm⟩ := cell_bound hc
  obtain ⟨z,hz,hyz⟩ := hr m
  obtain ⟨hz,hcz⟩ := (hi _).mp hz
  refine hn ((hi _).mpr ⟨Live.close hy fun i ↦ ?_,hyz.symm.cell hz.1 hy hcz
    (fun _ _ h ↦ nle (zfNat_mem_omega m) (hm _ _ h))⟩)
  obtain ⟨z,hz,h⟩ := hr i
  exact ⟨z,((hi _).mp hz).1,h⟩

private def Planned (V : Set ZFSet.{u}) [TransitiveModel V] (P c t w s m q : ZFSet.{u}) :=
  ∃ A ∈ powersetIn V (maps V), (∀ x ∈ A, Live V P x ∧ c ⊆ x ∧ Meets t x) ∧
    ∃ r ∈ finSeqs Bin, Spread (snoc w s) r ∧ ∃ f ∈ omegaFunsIn V,
      (∀ i ∈ NatSet, m ⊆ i → dom (apply r (dom w)) ⊆ apply q i ∧ apply f i ⊆ apply q i) ∧
      ∀ B ∈ powersetIn V NatSet, (∀ n ∈ NatSet, ∃ i ∈ B, n ∈ i) →
        ∃ y ∈ L V (dom w) A r, Jumps (apply r (dom w)) f B y

private theorem plan_mono (h : Planned V P c t w s m f) (hab : Above q f m) :
    Planned V P c t w s m q := by
  obtain ⟨A,hA,hA',r,hr,hsp,g,hg,h,h'⟩ := h
  exact ⟨A,hA,hA',r,hr,hsp,g,hg,fun i hi hmi ↦
    ⟨(h i hi hmi).1.trans (hab i hi hmi),(h i hi hmi).2.trans (hab i hi hmi)⟩,h'⟩

private theorem prepare (hj : RayJump V) (hp : P ∈ carrier V) (hc : c ∈ cells V)
    (hx : Live V P x) (hcx : c ⊆ x) (hm : m ∈ NatSet) (hshort : SmallCell m t)
    (hxt : Meets t x) (hw : w ∈ finSeqs Bin) (hs : s ∈ Bin) :
    ∃ q ∈ omegaFunsIn V, Planned V P c t w s m q := by
  obtain ⟨hpV,_,hp⟩ := mem_carrier.mp hp
  obtain ⟨d,hd,hdx,h⟩ := cell_exists hx.1 hm
  have hd' := union_mem_finSubsetsIn graph_mem hc hd
  have hdx' : c ∪ d ⊆ x := fun _ h ↦ (ZFSet.mem_union.mp h).elim (fun h ↦ hcx h) (fun h ↦ hdx h)
  obtain ⟨hw',he,-⟩ := add_word hw hs
  obtain ⟨B,_,hB⟩ := hp.2 x hx.1 hx _ hd' hdx' _ hw'
  obtain ⟨_,_,hb',r,hr,hsp,⟨y,hy,hy'⟩,_⟩ := hB
  obtain ⟨A,ha,hsa,ha',hcl⟩ := closed_part hpV hd'
  have hsub : B ⊆ A := fun _ h ↦ (ha' _).mpr (hb' _ h)
  rw [he] at hy'
  have hf : dom r = insert (dom w) (dom w) := (dom_eq_of_isFunc hsp.1).trans he
  have hkr : dom w ∈ dom r := by rw [hf]; exact ZFSet.mem_insert _ _
  obtain ⟨f,hf,hjump⟩ := hj _ (word_dom hw) _ hr hkr _ hy A ha hcl hsa
    (L_mono (ZFSet.omega_succ (word_dom hw)) hsub hy')
  have hrV := trans (words_mem (V := V)) hr
  have hwV := trans (words_mem (V := V)) hw
  have hfv := (mem_omegaFunsIn.mp hf).1
  obtain ⟨q,hq,hqf,hq'⟩ := exists_selector_of_definable (omega_mem (M := V)) omega_mem
    (P := fun i b ↦ b = dom (apply r (dom w)) ∪ apply f i) (by zfdef) fun _ hi ↦
      ⟨_,union_mem_of_isOrdinal isOrdinal_omega
        (mem_omega_iff.mpr (seq_dom (apply_mem_codomain (word_func hr) hkr)))
        (apply_mem_codomain (mem_omegaFunsIn.mp hf).2 hi),rfl⟩
  refine ⟨q,mem_omegaFunsIn.mpr ⟨hq,hqf⟩,A,(mem_powersetIn maps_mem).mpr ⟨ha,hsa⟩,?_,
    r,hr,hsp,f,hf,fun i hi _ ↦ ?_,fun D hD h ↦ ?_⟩
  · intro y hy
    obtain ⟨hy,hcy⟩ := (ha' _).mp hy
    refine ⟨hy,fun _ h ↦ hcy (ZFSet.mem_union.mpr (.inl h)),fun s hs b hb ht ↦ ?_⟩
    obtain ⟨r,_,hdr,v,_,heq⟩ := hshort _ ht
    obtain ⟨rfl,rfl⟩ := ZFSet.pair_inj.mp heq
    rw [← h y hy.1 (fun _ h ↦ hcy (ZFSet.mem_union.mpr (.inr h))) s hs hdr]
    exact hxt _ hs _ hb ht
  · rw [hq' _ hi]
    exact ⟨fun _ h ↦ ZFSet.mem_union.mpr (.inl h),fun _ h ↦ ZFSet.mem_union.mpr (.inr h)⟩
  obtain ⟨hD,hd⟩ := (mem_powersetIn omega_mem).mp hD
  obtain ⟨y,hy,-,h⟩ := hjump _ hD hd h
  exact ⟨y,hy,h⟩

private def TestPlan (V : Set ZFSet.{u}) [TransitiveModel V] (P m p f : ZFSet.{u}) :=
  ∀ c ∈ cells V, ∀ t ∈ cells V, ∀ w ∈ finSeqs Bin, ∀ s ∈ Bin,
    p = ZFSet.pair (ZFSet.pair c t) (ZFSet.pair w s) → Planned V P c t w s m f

private theorem test_def (hp : P ∈ V) : Definable3 V (TestPlan V P) := by
  have hu : Uniform.{u} fun V _ ρ ↦ TestPlan V (ρ 0) (ρ 1) (ρ 2) (ρ 3) := by
    unfold TestPlan Planned Meets Spread snoc Jumps NatSet Ray
    uform_auto [maps_term,cells_term,words_term,bin_term,live_uniform,L_uniform]
  exact ((uniform_toDefinablePred hu V).spec hp).of_iff fun _ _ ↦ Iff.rfl

private def Tested (V : Set ZFSet.{u}) [TransitiveModel V] (P q : ZFSet.{u}) :=
  ∀ m ∈ NatSet, ∀ c ∈ cells V, ∀ t ∈ cells V, SmallCell m c → SmallCell m t →
    ∀ x ∈ maps V, Live V P x → c ⊆ x → Meets t x →
      ∀ w ∈ finSeqs Bin, Short m w → ∀ s ∈ Bin, dom s = m → Planned V P c t w s m q

private theorem tested (hj : RayJump V) (hp : P ∈ carrier V) :
    ∃ q ∈ omegaFunsIn V, (∀ i ∈ NatSet, i ⊆ apply q i) ∧ Tested V P q := by
  have hpV := (mem_carrier.mp hp).1
  have hM := maps_mem (V := V)
  have hC := cells_mem (V := V)
  have hB := bin_mem (V := V)
  have hW := words_mem (V := V)
  let S (m p : ZFSet.{u}) := ∃ c ∈ cells V, ∃ t ∈ cells V, ∃ w ∈ finSeqs Bin, ∃ s ∈ Bin,
    p = ZFSet.pair (ZFSet.pair c t) (ZFSet.pair w s) ∧ SmallCell m c ∧ SmallCell m t ∧
    Short m w ∧ dom s = m ∧ ∃ x ∈ maps V, Live V P x ∧ c ⊆ x ∧ Meets t x
  have hs : Definable2 V S := by unfold S SmallCell Short Meets; zfdef [live_def (V := V)]
  obtain ⟨q,hq,hqt,hh⟩ := diag (prod_mem (prod_mem hC hC) (prod_mem hW hB)) hs (by
    intro m hm
    obtain ⟨m,rfl⟩ := mem_omega_iff.mp hm
    refine (((small_finite hm).image2 ZFSet.pair (small_finite hm)).image2 ZFSet.pair
      ((short_finite hm).image2 ZFSet.pair (finite_level m))).subset ?_
    rintro _ ⟨_,c,_,t,_,w,hw,s,hs,rfl,hc,ht,hw',hd,_⟩
    exact ⟨_,⟨c,hc,t,ht,rfl⟩,_,⟨w,⟨hw,hw'⟩,s,⟨hs,hd.subset⟩,rfl⟩,rfl⟩)
    (test_def hpV) (by
      rintro m hm _ _ ⟨c,hc,t,_,w,hw,s,hs,rfl,_,ht,_,_,x,_,hx,hcx,hxt⟩
      obtain ⟨f,hf,hf'⟩ := prepare hj hp hc hx hcx hm ht hxt hw hs
      refine ⟨f,hf,fun c' _ t' _ w' _ s' _ heq ↦ ?_⟩
      obtain ⟨h1,h2⟩ := ZFSet.pair_inj.mp heq
      obtain ⟨rfl,rfl⟩ := ZFSet.pair_inj.mp h1
      obtain ⟨rfl,rfl⟩ := ZFSet.pair_inj.mp h2
      exact hf')
  refine ⟨q,hq,hqt,fun m hm c hc t ht hsc hst x hx hp hcx hxt w hw hsw s hs hd ↦ ?_⟩
  obtain ⟨f,_,hr,hab⟩ := hh m hm _ (ZFSet.pair_mem_prod.mpr
    ⟨ZFSet.pair_mem_prod.mpr ⟨hc,ht⟩,ZFSet.pair_mem_prod.mpr ⟨hw,hs⟩⟩)
    ⟨c,hc,t,ht,w,hw,s,hs,rfl,hsc,hst,hsw,hd,x,hx,hp,hcx,hxt⟩
  exact plan_mono (hr c hc t ht w hw s hs rfl) hab

private def Outside (r k x y : ZFSet.{u}) :=
  ∀ s ∈ Bin, (∀ i ∈ k, ¬ Ray (apply r i) s) → apply x s = apply y s

private theorem L_local (hk : k ∈ NatSet) (hx : x ∈ L V k A r)
    (h : ∀ y ∈ A, Outside r k y x → y ∈ B) : x ∈ L V k B r := by
  obtain ⟨i,rfl⟩ := mem_omega_iff.mp hk
  clear hk
  induction i generalizing x with
  | zero =>
    rw [L_nat,layers] at hx ⊢
    exact h x hx fun _ _ _ ↦ rfl
  | succ i ih =>
    have hi := zfNat_mem_omega.{u} i
    obtain ⟨hx,h⟩ := (L_succ hi).mp hx
    rename_i hsub
    refine (L_succ hi).mpr ⟨ih hx (fun y hy h ↦ hsub y hy fun s hs ht ↦
      h s hs fun _ hm ↦ ht _ (ZFSet.mem_insert_of_mem _ hm)),fun g hg ↦ ?_⟩
    obtain ⟨y,hy,hoff,hr⟩ := h g hg
    exact ⟨y,ih hy fun z hz h ↦ hsub z hz fun s hs ht ↦
      (h s hs fun _ hm ↦ ht _ (ZFSet.mem_insert_of_mem _ hm)).trans (hoff s hs ht).symm,hoff,hr⟩

private theorem local_patch (hw : w ∈ finSeqs Bin) (hs : s ∈ Bin)
    (hr : r ∈ finSeqs Bin) (hsp : Spread (snoc w s) r)
    (ha : A ∈ powersetIn V (maps V)) (hy : y ∈ L V (dom w) A r)
    (h : ∀ x ∈ A, Outside r (dom w) x y → Live V R x ∧ c ⊆ x) : Rich V R c w := by
  have hk := word_dom hw
  obtain ⟨-,hd,-,hws⟩ := add_word hw hs
  have hrd : dom w ⊆ dom r := by
    rw [dom_eq_of_isFunc hsp.1,hd]
    exact fun _ h ↦ ZFSet.mem_insert_of_mem _ h
  have hrf := isFunc_restrict_of_subset (word_func hr) hrd
  have heq (i) (hi : i ∈ dom w) := apply_restrict
    (isFunction_of_isFunc (word_func hr)) (show i ∈ dom r from hrd hi) hi
  have hin (i) (hi : i ∈ dom w) : i ∈ dom (snoc w s) := by
    rw [hd]; exact ZFSet.mem_insert_of_mem _ hi
  have hsp' : Spread w (restrict r (dom w)) := by
    refine ⟨hrf,fun i hi ↦ ?_,fun i hi j hj t ht hit hjt ↦ ?_⟩
    · rw [heq i hi,← hws i hi]
      exact hsp.2.1 i (hin _ hi)
    rw [heq i hi] at hit
    rw [heq j hj] at hjt
    exact hsp.2.2 _ (hin _ hi) _ (hin _ hj) _ ht hit hjt
  let B := ZFSet.sep (fun x ↦ Outside r (dom w) x y) A
  obtain ⟨ha,hsa⟩ := (mem_powersetIn maps_mem).mp ha
  have hyM := hsa (L_subset hk hy)
  have hyV := (mem_maps.mp hyM).1
  have hrV := trans (words_mem (V := V)) hr
  have hwV := trans (words_mem (V := V)) hw
  have hb := bin_mem (V := V)
  have hB : B ∈ powersetIn V (maps V) := (mem_powersetIn maps_mem).mpr
    ⟨sep_mem_of_definable (by unfold Outside Ray; zfdef) ha,ZFSet.sep_subset.trans hsa⟩
  refine ⟨B,hB,hB,hk,fun _ hx ↦ (ZFSet.mem_sep.mp hx).elim (h _),
    _,mem_finSeqs.mpr ⟨_,hk,hrf⟩,hsp',⟨y,hyM,?_⟩,fun t ht ho x hx z hz ↦ ?_⟩
  · rw [L_restrict hk heq]
    exact L_local hk hy fun _ h h' ↦ ZFSet.mem_sep.mpr ⟨h,h'⟩
  have ho' (i) (hi : i ∈ dom w) : ¬ Ray (apply r i) t := by
    rw [← heq i hi]
    exact ho i hi
  exact ((ZFSet.mem_sep.mp hx).2 t ht ho').trans ((ZFSet.mem_sep.mp hz).2 t ht ho').symm

private theorem cant_ray (hs : s ∈ Bin) :
    ∃ u ∈ cantorRealsIn V, s ⊆ u ∧ ∀ i ∈ NatSet, dom s ⊆ insert i i →
      Ray s (restrict u (insert i i)) := by
  have hsV := trans (bin_mem (V := V)) hs
  have h2 := trans (omega_mem (M := V)) (zfNat_mem_omega 2)
  obtain ⟨u,hu,huf,h⟩ := exists_selector_of_definable omega_mem h2
    (P := fun i v ↦ (i ∈ dom s → v = apply s i) ∧ (i ∉ dom s → v = ∅)) (by zfdef) fun i _ ↦ by
      by_cases hi : i ∈ dom s
      · exact ⟨_,apply_mem_codomain (seq_isFunc hs) hi,fun _ ↦ rfl,fun h ↦ (h hi).elim⟩
      exact ⟨_,zero_mem_two,fun h ↦ (hi h).elim,fun _ ↦ rfl⟩
  have hsu : s ⊆ u := by
    intro p hp
    obtain ⟨i,hi,v,_,rfl⟩ := seq_pair hs hp
    have hi' := isOrdinal_omega.isTransitive _ (mem_omega_iff.mpr (seq_dom hs)) hi
    exact (pair_mem_iff_eq_apply huf hi').mpr
      (((pair_mem_iff_eq_apply (seq_isFunc hs) hi).mp hp).trans ((h i hi').1 hi).symm)
  have hu' := mem_cantorRealsIn.mpr ⟨hu,huf⟩
  refine ⟨u,hu',hsu,fun i hi hd ↦ ⟨fun p hp ↦ ?_,?_⟩⟩
  · obtain ⟨j,hj,v,_,rfl⟩ := seq_pair hs hp
    exact pair_mem_restrict.mpr ⟨hsu hp,hd hj⟩
  rw [(map_pref hu' hi).2]
  intro j hj hjs
  have hjω := isOrdinal_omega.isTransitive _ (ZFSet.omega_succ hi) hj
  rw [apply_restrict (isFunction_of_isFunc huf) ((dom_eq_of_isFunc huf).symm ▸ hjω) hj]
  exact (h j hjω).2 hjs

private theorem bracket (hs : B ⊆ NatSet) (hb : ∀ n ∈ NatSet, ∃ m ∈ B, n ∈ m)
    (hm : m ∈ B) (hi : i ∈ NatSet) (hmi : m ⊆ i) :
    ∃ k ∈ B, ∃ j ∈ B, m ⊆ k ∧ k ⊆ i ∧ i ∈ j ∧ k ∈ j ∧ ∀ l ∈ B, k ∈ l → l ∉ j := by
  classical
  obtain ⟨i,rfl⟩ := mem_omega_iff.mp hi
  obtain ⟨m,rfl⟩ := mem_omega_iff.mp (hs hm)
  let P (i : ℕ) := zfNat i ∈ B
  let k := Nat.findGreatest P i
  have hmi' := zfNat_subset_iff.mp hmi
  have hk : P k := Nat.findGreatest_spec hmi' (show P m from hm)
  have hmk : m ≤ k := Nat.le_findGreatest hmi' (show P m from hm)
  have hki : k ≤ i := Nat.findGreatest_le _
  have hj : ∃ j : ℕ, i < j ∧ P j := by
    obtain ⟨j,hj,hij⟩ := hb _ hi
    obtain ⟨j,rfl⟩ := mem_omega_iff.mp (hs hj)
    exact ⟨j,zfNat_mem_iff.mp hij,hj⟩
  have hj' := Nat.find_spec hj
  refine ⟨_,hk,_,hj'.2,zfNat_subset_iff.mpr hmk,zfNat_subset_iff.mpr hki,
    zfNat_mem_iff.mpr hj'.1,zfNat_mem_iff.mpr (lt_of_le_of_lt hki hj'.1),fun l hl hkl hlj ↦ ?_⟩
  obtain ⟨l,rfl⟩ := mem_omega_iff.mp (hs hl)
  rcases le_or_gt l i with h | h
  · exact Nat.findGreatest_is_greatest (P := P) (zfNat_mem_iff.mp hkl) h hl
  exact Nat.find_min hj (zfNat_mem_iff.mp hlj) ⟨h,hl⟩

private theorem rich_capture (ha : a ∈ omegaFunsIn V) (hat : Tall a)
    (hz : z ∈ omegaFunsIn V) (hzi : IncreasingReal z)
    (hq : q ∈ omegaFunsIn V) (hqt : ∀ i ∈ NatSet, i ⊆ apply q i) (htest : Tested V P q)
    (hint : Intervals z a q)
    (hR : ∀ x, Live V R x ↔ Live V P x ∧ CoversZ V a z N x)
    (hw : w ∈ finSeqs Bin) (hsw : Short m w) (hm : m ∈ NatSet) (hgood : Good a z q m)
    (hx : Live V P x) (hu : u ∈ cantorRealsIn V) (hwin : Wins a z N m u x)
    (hc : c ∈ cells V) (hcx : c ⊆ x) (hsc : SmallCell m c) : Rich V R c w := by
  obtain ⟨t,ht,hst,hxt,hreq⟩ := prefix_requirements hat hu hx.1 hm hzi
    (hgood m hm subset_rfl (hqt _ hm)) hwin
  have hum := isFunc_restrict_of_subset (mem_cantorRealsIn.mp hu).2
    (isOrdinal_omega.isTransitive _ hm)
  have hs : restrict u m ∈ Bin := mem_finSeqs.mpr ⟨_,hm,hum⟩
  have hd := dom_eq_of_isFunc hum
  obtain ⟨A,hA,hA',r,hr,hsp,f,_,hf,hr'⟩ :=
    htest m hm c hc t ht hsc hst x hx.1 hx hcx hxt w hw hsw _ hs hd
  let B := ZFSet.sep (Good a z q) NatSet
  have haV := (mem_omegaFunsIn.mp ha).1
  have hzV := (mem_omegaFunsIn.mp hz).1
  obtain ⟨hqV,hqf⟩ := mem_omegaFunsIn.mp hq
  have hb : B ∈ powersetIn V NatSet := (mem_powersetIn omega_mem).mpr
    ⟨sep_mem_of_definable (by unfold Good; zfdef) omega_mem,ZFSet.sep_subset⟩
  have hub (n) (hn : n ∈ NatSet) : ∃ i ∈ B, n ∈ i := by
    obtain ⟨i,hi,hni,hg⟩ := hint _ (ZFSet.omega_succ hn)
    exact ⟨i,ZFSet.mem_sep.mpr ⟨hi,hg⟩,hni (ZFSet.mem_insert _ _)⟩
  obtain ⟨y,hy,hj⟩ := hr' B hb hub
  obtain ⟨-,hlen,heq,-⟩ := add_word hw hs
  have hlast : dom w ∈ dom (snoc w (restrict u m)) := by rw [hlen]; exact ZFSet.mem_insert _ _
  have hlast' := apply_mem_codomain hsp.1 hlast
  have hs' := hsp.2.1 _ hlast
  rw [heq] at hs'
  obtain ⟨v,hv,hsv,hv'⟩ := cant_ray (V := V) hlast'
  have huv := eq_restrict_of_subset_cantor (mem_cantorRealsIn.mp hv).2 hs (hs'.trans hsv)
  rw [hd] at huv
  refine local_patch hw hs hr hsp hA hy fun b hb ho ↦ ?_
  obtain ⟨hb,hcb,hbt⟩ := hA' _ hb
  refine ⟨(hR b).mpr ⟨hb,v,hv,fun i hi hni ↦ ?_⟩,hcb⟩
  by_cases him : i ∈ m
  · exact wins_eq (hreq b hb.1 hbt) hm huv _ him hni
  have hmi : m ⊆ i := by
    obtain ⟨m,rfl⟩ := mem_omega_iff.mp hm
    obtain ⟨i,rfl⟩ := mem_omega_iff.mp hi
    exact zfNat_subset_iff.mpr (le_of_not_gt (mt zfNat_mem_iff.mpr him))
  obtain ⟨k,hk,j,hj',hmk,hki,hij,hkj,hnext⟩ := bracket (B := B) ZFSet.sep_subset hub
    (ZFSet.mem_sep.mpr ⟨hm,hgood⟩) hi hmi
  obtain ⟨hkω,hgk⟩ := ZFSet.mem_sep.mp hk
  obtain ⟨hjω,hgj⟩ := ZFSet.mem_sep.mp hj'
  obtain ⟨hs,hd⟩ := map_pref hv hi
  have hu := union_mem_of_isOrdinal isOrdinal_omega (ZFSet.omega_succ hi)
    (apply_mem_codomain hb.func hs)
  by_cases hiq : i ⊆ apply q k
  · exact (hgk i hi hki hiq).trans (map_tall_mono hat hu hi fun _ h ↦
      ZFSet.mem_union.mpr (.inl (ZFSet.mem_insert_of_mem _ h)))
  have hqi := ((isOrdinal_omega.mem hi).subset_total
    (isOrdinal_omega.mem (apply_mem_codomain hqf hkω))).resolve_left hiq
  obtain ⟨hdom,hf⟩ := hf _ hkω hmk
  have hle : apply q k ⊆ insert i i := fun _ h ↦ ZFSet.mem_insert_of_mem _ (hqi h)
  have hray := hv' _ hi (hdom.trans hle)
  have heq' := ho _ hs fun l hl hray' ↦ by
    have hle : l ∈ dom (snoc w (restrict u m)) := by rw [hlen]; exact ZFSet.mem_insert_of_mem _ hl
    exact ZFSet.mem_irrefl _ ((hsp.2.2 _ hle _ hlast _ hs hray' hray) ▸ hl)
  have hbig := hj k hk j hj' hkj hnext _ hs hray (by rw [hd]; exact hf.trans hle)
  rw [heq']
  exact (hzi j hjω i hij).trans ((hgj j hjω subset_rfl (hqt _ hjω)).trans
    (map_tall_mono hat (heq' ▸ hu) hjω fun _ h ↦ ZFSet.mem_union.mpr (.inr (hbig h))))

private theorem capture (hj : RayJump V) : Capturing V := by
  intro P hp a ha hat
  obtain ⟨q,hq,hqt,htest⟩ := tested hj hp
  refine ⟨q,hq,fun z hz hzi hint ↦ ?_⟩
  obtain ⟨N,hN,_,hgood⟩ := hint _ ZFSet.omega_zero
  obtain ⟨hpV,_,hp'⟩ := mem_carrier.mp hp
  obtain ⟨R,hRV,hs,hR⟩ := closed ha hz hN hpV
  refine ⟨R,mem_carrier.mpr ⟨hRV,hs,?_⟩,
    fun y _ hy ↦ ((hR y).mp hy).1,N,hN,fun y hy ↦ ((hR y).mp hy).2⟩
  constructor
  · obtain ⟨x,hx,hxp⟩ := hp'.1
    obtain ⟨u,hu,-⟩ := cant_extend (V := V) empty_bin
    have hw : ∅ ∈ finSeqs Bin.{u} := mem_finSeqs.mpr
      ⟨∅,ZFSet.omega_zero,fun _ h ↦ (ZFSet.notMem_empty _ h).elim,
        fun _ h ↦ (ZFSet.notMem_empty _ h).elim⟩
    have hw' : Short N ∅ := by
      unfold Short
      rw [dom_empty]
      exact ⟨ZFSet.empty_subset _,fun _ h ↦ (ZFSet.notMem_empty _ h).elim⟩
    obtain ⟨A,_,hA⟩ := rich_capture ha hat hz hzi hq hqt htest hint hR hw hw' hN
      hgood hxp hu (fun i hi hni ↦ (ZFSet.mem_irrefl _ (hni hi)).elim)
      (empty_mem_finSubsetsIn graph_mem) (ZFSet.empty_subset _)
      (fun p hp ↦ (ZFSet.notMem_empty p hp).elim)
    obtain ⟨y,hy⟩ := hA.exists
    exact ⟨y,(hA.live hy).1.1,(hA.live hy).1⟩
  intro x _ hx c hc hcx w hw
  obtain ⟨hxp,u,hu,hwin⟩ := (hR x).mp hx
  obtain ⟨k,hk,hhk⟩ := small_eventually hc
  obtain ⟨l,hl,hhl⟩ := short_eventually hw
  obtain ⟨m,hm,hle,hgood⟩ := hint _ (union_mem_of_isOrdinal isOrdinal_omega hk hl)
  exact rich_capture ha hat hz hzi hq hqt htest hint hR hw
    (hhl _ hm fun _ h ↦ hle (ZFSet.mem_union.mpr (.inr h))) hm hgood hxp hu
    (fun _ hi ↦ hwin _ (isOrdinal_omega.isTransitive _ hm hi)) hc hcx
    (hhk _ hm fun _ h ↦ hle (ZFSet.mem_union.mpr (.inl h)))
end TopologyByExample.OpenProblems.Resolved.TbeOp0006.MichaelZero

namespace TopologyByExample.OpenProblems.Resolved.TbeOp0006.MichaelZero

namespace Fusion

open Forcing Forcing.TransitiveModel Forcing.ProperPreservation Forcing.PartitionForcing
  Forcing.ProperIteration Forcing.BinarySequence Forcing.PPointLimit Forcing.Mathias
open Forcing.FarRelationRows (fst snd fst_pair snd_pair definable_fst definable_snd fst_mem snd_mem)

variable {V : Set ZFSet.{u}} [TransitiveModel V]
  {a b c d x y z e f g h i j k l m n p q r s t v A B C D P Q R X Y T U Z : ZFSet.{u}}

private structure Frame (V : Set ZFSet.{u}) [TransitiveModel V] where
  pos : ForcingPoset V
  patch : ZFSet.{u} → ZFSet.{u} → ZFSet.{u} → Prop
  patch_def : Definable3 V patch
  starts : ∀ {P}, P ∈ pos.P → ∃ x, Live V P x
  sub : ∀ {R P}, pos.Le R P → ∀ {x}, Live V R x → Live V P x
  le : ∀ {R P}, R ∈ pos.P → P ∈ pos.P → (∀ x, Live V R x → Live V P x) → pos.Le R P
  shrink : ∀ {P x c}, P ∈ pos.P → Live V P x → c ∈ cells V → c ⊆ x →
    ∃ R, pos.Le R P ∧ ∀ y, Live V R y ↔ Live V P y ∧ c ⊆ y
  has : ∀ {P t A}, patch P t A → ∃ x, x ∈ A
  live : ∀ {P t A x}, patch P t A → x ∈ A → Live V P x
  avoid : ∀ {P t A R x c}, patch P t A → R ∈ pos.P → Live V R x → c ∈ cells V → c ⊆ x →
    ∃ y, Live V R y ∧ c ⊆ y ∧ ∃ d ∈ cells V, d ⊆ y ∧ ∀ z ∈ A, ¬d ⊆ z
  valid : ∀ {R}, R ∈ V → R ⊆ cells V → (∃ x, Live V R x) →
    (∀ x, Live V R x → ∀ c ∈ cells V, c ⊆ x → ∀ t ∈ finSeqs Bin,
      ∃ P A, patch P t A ∧ ∀ y ∈ A, Live V R y ∧ c ⊆ y) → R ∈ pos.P
  any : ∀ {P t}, P ∈ pos.P → t ∈ finSeqs Bin → ∃ A ∈ powersetIn V (maps V), patch P t A
  thin : ∀ {P t T}, P ∈ pos.P → t ∈ finSeqs Bin → T ∈ V → ThinTree T →
    ∃ A ∈ powersetIn V (maps V), patch P t A ∧
      ∀ s ∈ T, ∀ x ∈ A, ∀ y ∈ A, apply x s = apply y s

private def Decider (L : Frame V) : Prop :=
  ∀ P ∈ L.pos.P, ∀ t ∈ finSeqs Bin, ∀ F ∈ V, (∀ n, (slice F n).Finite) →
    ∀ Z D, Table L.pos P Z D →
    (∀ s n x, ZFSet.pair s (ZFSet.pair n x) ∈ D → ZFSet.pair n x ∈ F) →
    ∀ (ρ : ℕ → ℕ) R₀, Width V ρ R₀ → Grows ρ →
      ∃ A ∈ powersetIn V (maps V), L.patch P t A ∧
        ∃ U ∈ powersetIn V (ZFSet.prod NatSet Z),
          (∀ i ∈ NatSet, HasInjectionIn V (sectionOf U i) (insert (apply R₀ i) (apply R₀ i))) ∧
          ∀ y ∈ A, ∀ b ∈ cells V, b ⊆ y → ∀ m ∈ NatSet,
            ∃ Q ∈ L.pos.P, L.pos.Le Q P ∧ (∀ z ∈ maps V, Live V Q z → b ⊆ z) ∧
              ∀ i ∈ m, ∃ z ∈ Z, ZFSet.pair i z ∈ U ∧ ZFSet.pair Q (ZFSet.pair i z) ∈ D


variable {L : Frame V}

private structure Rules (L : Frame V) where
  G : ZFSet.{u}
  Gm : G ∈ V
  Gs : G ⊆ L.pos.P
  X : ZFSet.{u}
  Xm : X ∈ V
  label : ZFSet.{u} → ZFSet.{u} → Prop
  ld : Definable2 V label
  test : ZFSet.{u} → ZFSet.{u} → ZFSet.{u} → Prop
  td : Definable3 V test

variable {J : Rules L}

private def Ready (J : Rules L) (P A U : ZFSet.{u}) :=
  ∀ y ∈ A, ∀ b ∈ cells V, b ⊆ y → ∀ m ∈ NatSet,
    ∃ Q ∈ J.G, L.pos.Le Q P ∧ (∀ z ∈ maps V, Live V Q z → b ⊆ z) ∧ J.test U m Q

private def Supply (J : Rules L) :=
  ∀ P ∈ J.G, ∀ t ∈ finSeqs Bin, ∃ A ∈ powersetIn V (maps V), L.patch P t A ∧
    ∃ U ∈ J.X, J.label A U ∧ Ready J P A U

private noncomputable abbrev cond (z : ZFSet.{u}) := fst z
private noncomputable abbrev req (z : ZFSet.{u}) := fst (snd z)
private noncomputable abbrev part (z : ZFSet.{u}) := fst (snd (snd z))
private noncomputable abbrev tag (z : ZFSet.{u}) := snd (snd (snd z))

private def Good (J : Rules L) (z : ZFSet.{u}) :=
  L.patch (cond z) (req z) (part z) ∧ J.label (part z) (tag z) ∧
    Ready J (cond z) (part z) (tag z)

private noncomputable def pool (J : Rules L) :=
  ZFSet.sep (Good J) (ZFSet.prod J.G (ZFSet.prod (finSeqs Bin)
    (ZFSet.prod (powersetIn V (maps V)) J.X)))

private theorem pool_mem (J : Rules L) : pool J ∈ V := by
  have hG := J.Gm
  have hX := J.Xm
  have hM := maps_mem (V := V)
  have hC := cells_mem (V := V)
  have hr : Definable3 V (Ready J) := by
    unfold Ready
    zfdef [live_def (V := V),definable_le L.pos,J.td]
  refine sep_mem_of_definable ?_ (prod_mem hG (prod_mem (finSeqs_mem_of_mem bin_mem)
    (prod_mem (powersetIn_mem hM) hX)))
  unfold Good cond req part tag
  zfdef [L.patch_def,J.ld,hr,definable_fst (V := V),definable_snd (V := V)] <;>
    first | exact fun _ h ↦ fst_mem h | exact fun _ h ↦ snd_mem h

private theorem member (hz : z ∈ pool J) :
    cond z ∈ J.G ∧ req z ∈ finSeqs Bin ∧ tag z ∈ J.X ∧ Good J z := by
  obtain ⟨hm,hg⟩ := ZFSet.mem_sep.mp hz
  obtain ⟨_,h,_,ha,rfl⟩ := ZFSet.mem_prod.mp hm
  obtain ⟨_,ht,_,hb,rfl⟩ := ZFSet.mem_prod.mp ha
  obtain ⟨_,-,_,hu,rfl⟩ := ZFSet.mem_prod.mp hb
  exact ⟨by simpa only [cond,fst_pair] using h,by simpa only [req,snd_pair,fst_pair] using ht,
    by simpa only [tag,snd_pair] using hu,hg⟩

private theorem node (hs : Supply J) (hp : P ∈ J.G) (ht : t ∈ finSeqs Bin) :
    ∃ z ∈ pool J, cond z = P ∧ req z = t := by
  obtain ⟨A,hA,ha,U,hU,hl,hr⟩ := hs _ hp _ ht
  refine ⟨_,ZFSet.mem_sep.mpr ⟨ZFSet.pair_mem_prod.mpr
    ⟨hp,ZFSet.pair_mem_prod.mpr ⟨ht,ZFSet.pair_mem_prod.mpr ⟨hA,hU⟩⟩⟩,?_⟩,?_⟩
  · simpa only [Good,cond,req,part,tag,snd_pair,fst_pair] using And.intro ha (And.intro hl hr)
  simp [cond,req]


private theorem empty_seq : (∅ : ZFSet.{u}) ∈ finSeqs Bin :=
  mem_finSeqs.mpr ⟨∅, ZFSet.omega_zero, fun _ h ↦ (ZFSet.notMem_empty _ h).elim,
    fun _ h ↦ (ZFSet.notMem_empty _ h).elim⟩

private def Link (J : Rules L) (m w z : ZFSet.{u}) :=
  L.pos.Le (cond z) (cond w) ∧ J.test (tag w) m (cond z) ∧
    ∃ y ∈ part w, ∀ x ∈ maps V, Live V (cond z) x → Agree m y x

private def Step (J : Rules L) (e a m f z : ZFSet.{u}) :=
  (m = ∅ ∧ z = a) ∨ (∃ i ∈ m, Link J m (apply f i) z) ∧
  req z = snd (apply e m) ∧
  ∀ i ∈ m, ∀ y ∈ part (apply f i), fst (apply e m) ⊆ y →
    ∀ x ∈ part z, fst (apply e m) ⊆ x

private theorem step_def (J : Rules L) (he : e ∈ V) (ha : a ∈ V) :
    Definable3 V (Step J e a) := by
  have hM := maps_mem (V := V)
  have hB := bin_mem (V := V)
  have hl : Definable3 V (Link J) := by
    unfold Link cond part tag Agree
    zfdef [live_def (V := V),definable_le L.pos,J.td,definable_fst (V := V),
      definable_snd (V := V)] <;> first | exact fun _ h ↦ fst_mem h | exact fun _ h ↦ snd_mem h
  unfold Step req part
  zfdef [hl,definable_fst (V := V),definable_snd (V := V)] <;>
    first | exact fun _ h ↦ fst_mem h | exact fun _ h ↦ snd_mem h

private theorem advance (hs : Supply J) (hm : m ∈ NatSet) (hw : z ∈ pool J)
    (hy : y ∈ part z) (hc : c ∈ cells V) (hcy : c ⊆ y) (ht : t ∈ finSeqs Bin) :
    ∃ v ∈ pool J, Link J m z v ∧ req v = t ∧ ∀ x ∈ part v, c ⊆ x := by
  have hgood := (member hw).2.2.2
  obtain ⟨d,hd,hdy,hh⟩ := cell_exists (L.live hgood.1 hy).1 hm
  obtain ⟨Q,hQ,hQP,hx,hq⟩ := hgood.2.2 _ hy _ (union_mem_finSubsetsIn graph_mem hc hd)
    (fun _ h ↦ (ZFSet.mem_union.mp h).elim (fun h ↦ hcy h) (fun h ↦ hdy h)) m hm
  obtain ⟨v,hv,rfl,htv⟩ := node hs hQ ht
  refine ⟨v,hv,⟨hQP,hq,y,hy,fun x hx' hl ↦ hh x hx'
    (fun _ h ↦ hx x hx' hl (ZFSet.mem_union.mpr (.inr h)))⟩,htv,fun x hx' ↦ ?_⟩
  have hl := L.live (member hv).2.2.2.1 hx'
  exact fun _ h ↦ hx x hl.1 hl (ZFSet.mem_union.mpr (.inl h))

private theorem step (hs : Supply J) (ha : a ∈ pool J)
    (he : ZFSet.IsFunc NatSet (ZFSet.prod (cells V) (finSeqs Bin)) e)
    (hm : m ∈ NatSet) (hf : ZFSet.IsFunc m (pool J) f) :
    ∃ z ∈ pool J, Step J e a m f z := by
  obtain ⟨m,rfl⟩ := mem_omega_iff.mp hm
  cases m with
  | zero => exact ⟨_,ha,.inl ⟨rfl,rfl⟩⟩
  | succ m =>
    obtain ⟨c,hc,t,ht,h⟩ := ZFSet.mem_prod.mp (apply_mem_codomain he hm)
    simp only [Step,h,fst_pair,snd_pair]
    by_cases h : ∃ i ∈ zfNat (m+1), ∃ y ∈ part (apply f i), c ⊆ y
    · obtain ⟨i,hi,y,hy,hcy⟩ := h
      obtain ⟨v,hv,hl,hr,hv'⟩ := advance hs hm (apply_mem_codomain hf hi) hy hc hcy ht
      exact ⟨_,hv,.inr ⟨⟨_,hi,hl⟩,hr,fun _ _ _ _ _ ↦ hv'⟩⟩
    have hi : zfNat.{u} m ∈ zfNat (m+1) := zfNat_mem_iff.mpr (Nat.lt_succ_self m)
    have hi' := apply_mem_codomain hf hi
    obtain ⟨y,hy⟩ := L.has (member hi').2.2.2.1
    obtain ⟨v,hv,hl,hr,-⟩ := advance hs hm hi' hy (empty_mem_finSubsetsIn graph_mem)
      (ZFSet.empty_subset _) ht
    exact ⟨v,hv,.inr ⟨⟨_,hi,hl⟩,hr,fun i hi y hy hcy ↦ (h ⟨i,hi,y,hy,hcy⟩).elim⟩⟩


private noncomputable abbrev atN (f : ZFSet.{u}) (n : ℕ) := apply f (zfNat n)

private structure Run (J : Rules L) (P f : ZFSet.{u}) : Prop where
  mem : f ∈ V
  pool : ∀ n, atN f n ∈ pool J
  start : cond (atN f 0) = P
  up : ∀ m : ℕ, 0 < m → ∃ i < m, Link J (zfNat m) (atN f i) (atN f m)
  cover : ∀ c ∈ cells V, ∀ i, ∀ y ∈ part (atN f i), c ⊆ y → ∀ t ∈ finSeqs Bin,
    ∃ m, req (atN f m) = t ∧ ∀ x ∈ part (atN f m), c ⊆ x

private theorem run (hs : Supply J) (hp : P ∈ J.G) : ∃ f, Run J P f := by
  have hB := bin_mem (V := V)
  have hW := omega_mem (M := V)
  have hS := finSeqs_mem_of_mem hB
  have hc : IsCountableIn V (finSeqs Bin) :=
    hasInjectionIn_trans hS (finSeqs_mem_of_mem hW) hW
      (hasInjectionIn_finSeqs_map hB hW isCountableIn_rndBinSeqs) isCountableIn_finSeqs_omega
  obtain ⟨e,he,hef,hr⟩ := CreatureQSet.exists_repeating (prod_mem cells_mem hS)
    (isCountableIn_prod cells_mem hS cells_countable hc)
    (ZFSet.pair_mem_prod.mpr ⟨empty_mem_finSubsetsIn graph_mem,empty_seq⟩)
  obtain ⟨a,ha,ha',-⟩ := node hs hp empty_seq
  obtain ⟨f,hf,hh⟩ := exists_ord_seq_of_step hW isOrdinal_omega (pool_mem J) ha
    (step_def J he (trans (pool_mem J) ha)) fun _ hm _ _ hf _ ↦ step hs ha hef hm hf
  obtain ⟨hf,hfn⟩ := (mem_funsIn hW (pool_mem J)).mp hf
  have hfr {i m : ℕ} (hi : i < m) : apply (restrict f (zfNat m)) (zfNat i) = atN f i :=
    apply_restrict (isFunction_of_isFunc hfn)
      ((dom_eq_of_isFunc hfn).symm ▸ zfNat_mem_omega i) (zfNat_mem_iff.mpr hi)
  have hn {m : ℕ} (hm : 0 < m) : zfNat.{u} m ≠ ∅ :=
    fun h ↦ (Nat.ne_of_gt hm) (zfNat_injective (show zfNat.{u} m = zfNat 0 from h))
  refine ⟨f,hf,fun n ↦ apply_mem_codomain hfn (zfNat_mem_omega n),?_,?_,?_⟩
  · rcases hh _ ZFSet.omega_zero with ⟨-,h⟩ | ⟨⟨_,hi,-⟩,-⟩
    · exact (congrArg cond h).trans ha'
    exact (ZFSet.notMem_empty _ hi).elim
  · intro m hm
    obtain ⟨⟨i,hi,h⟩,-⟩ := (hh _ (zfNat_mem_omega m)).resolve_left fun h ↦ hn hm h.1
    obtain ⟨i,hij,rfl⟩ := mem_zfNat_nat_iff.mp hi
    rw [hfr hij] at h
    exact ⟨i,hij,h⟩
  intro c hcell i y hy hcy t ht
  obtain ⟨m,hm,h⟩ := hr _ (ZFSet.pair_mem_prod.mpr ⟨hcell,ht⟩) (i+1)
  obtain ⟨-,ht',h'⟩ := (hh _ (zfNat_mem_omega m)).resolve_left fun h ↦ hn (by omega) h.1
  have hi : i < m := hm
  rw [← hfr hi] at hy
  rw [apply_eq_of_mem (isFunction_of_isFunc hef) h,snd_pair] at ht'
  simp only [apply_eq_of_mem (isFunction_of_isFunc hef) h,fst_pair] at h'
  exact ⟨m,ht',h' _ (zfNat_mem_iff.mpr hi) _ hy hcy⟩


private theorem Run.patch (H : Run J P f) (i : ℕ) :
    L.patch (cond (atN f i)) (req (atN f i)) (part (atN f i)) :=
  (member (H.pool i)).2.2.2.1

private theorem Run.le (H : Run J P f) (i : ℕ) : L.pos.Le (cond (atN f i)) P := by
  induction i using Nat.strong_induction_on with
  | ind i ih =>
    by_cases hi : 0 < i
    · obtain ⟨j,hj,h⟩ := H.up i hi
      exact h.1.trans (ih _ hj)
    have hi : i = 0 := by omega
    subst i
    rw [← H.start]
    exact .refl (J.Gs (member (H.pool 0)).1)

private noncomputable def closure (V : Set ZFSet.{u}) [TransitiveModel V] (f : ZFSet.{u}) :=
  ZFSet.sep (fun c ↦ ∃ i ∈ NatSet, ∃ y ∈ part (apply f i), c ⊆ y) (cells V)

private theorem Run.incl (H : Run J P f) {i : ℕ} (hy : y ∈ part (atN f i)) :
    Live V (closure V f) y :=
  ⟨(L.live (H.patch i) hy).1,fun _ hc hcy ↦ ZFSet.mem_sep.mpr
    ⟨hc,_,zfNat_mem_omega i,y,hy,hcy⟩⟩

private theorem Run.closed (H : Run J P f) : L.pos.Le (closure V f) P := by
  have hf := H.mem
  have hc : closure V f ∈ V := by
    refine sep_mem_of_definable ?_ cells_mem
    unfold part
    zfdef [definable_fst (V := V),definable_snd (V := V)] <;>
      first | exact fun _ h ↦ fst_mem h | exact fun _ h ↦ snd_mem h
  obtain ⟨z,hz⟩ := L.has (H.patch 0)
  refine L.le (L.valid hc ZFSet.sep_subset ⟨z,H.incl hz⟩ ?_) (H.le 0).mem_right
    fun x hx ↦ ⟨hx.1,fun c hc hcx ↦ ?_⟩
  · intro x hx c hc hcx t ht
    obtain ⟨_,i,hi,y,hy,hcy⟩ := ZFSet.mem_sep.mp (hx.2 c hc hcx)
    obtain ⟨i,rfl⟩ := mem_omega_iff.mp hi
    obtain ⟨m,rfl,hm⟩ := H.cover c hc i y hy hcy t ht
    exact ⟨_,_,H.patch m,fun y hy ↦ ⟨H.incl hy,hm y hy⟩⟩
  obtain ⟨_,i,hi,y,hy,hcy⟩ := ZFSet.mem_sep.mp (hx.2 c hc hcx)
  obtain ⟨i,rfl⟩ := mem_omega_iff.mp hi
  exact (L.sub (H.le i) (L.live (H.patch i) hy)).2 c hc hcy


private theorem Run.exclude (H : Run J P f) (hr : R ∈ L.pos.P) (n : ℕ) :
    ∃ x, Live V R x ∧ ∃ c ∈ cells V, c ⊆ x ∧
      ∀ i < n, ∀ y ∈ part (atN f i), ¬c ⊆ y := by
  induction n with
  | zero =>
    obtain ⟨x,hx⟩ := L.starts hr
    exact ⟨x,hx,_,empty_mem_finSubsetsIn graph_mem,ZFSet.empty_subset _,by simp⟩
  | succ n ih =>
    obtain ⟨x,hx,c,hc,hcx,ho⟩ := ih
    obtain ⟨y,hy,hcy,d,hd,hdy,h⟩ := L.avoid (H.patch n) hr hx hc hcx
    refine ⟨y,hy,_,union_mem_finSubsetsIn graph_mem hc hd,fun _ h ↦
      (ZFSet.mem_union.mp h).elim (fun h ↦ hcy h) (fun h ↦ hdy h),fun i hi z hz hcz ↦ ?_⟩
    rcases Nat.lt_or_eq_of_le (Nat.le_of_lt_succ hi) with hi | rfl
    · exact ho i hi z hz fun _ h ↦ hcz (ZFSet.mem_union.mpr (.inl h))
    exact h z hz fun _ h ↦ hcz (ZFSet.mem_union.mpr (.inr h))

private def Cross (J : Rules L) (f : ZFSet.{u}) (n m : ℕ) :=
  n < m ∧ ∃ i ≤ n, Link J (zfNat m) (atN f i) (atN f m)

private theorem Run.refine (H : Run J P f) (hr : R ∈ L.pos.P) (n : ℕ)
    (h : ∀ m, Cross J f n m → ∀ w, L.pos.Le w R → ¬L.pos.Le w (cond (atN f m)))
    (hc : c ∈ cells V) (hx : Live V R x) (hcx : c ⊆ x) (k : ℕ) :
    ∃ d ∈ cells V, c ⊆ d ∧ (∃ y, Live V R y ∧ d ⊆ y) ∧
      ∀ m < k, Cross J f n m → ∀ z, Live V (cond (atN f m)) z → ¬d ⊆ z := by
  induction k with
  | zero => exact ⟨c,hc,subset_rfl,⟨x,hx,hcx⟩,by simp⟩
  | succ k ih =>
    obtain ⟨d,hd,hcd,⟨y,hy,hdy⟩,ho⟩ := ih
    by_cases hk : Cross J f n k
    · obtain ⟨Q,hq,hq'⟩ := L.shrink hr hy hd hdy
      have he : ∃ z, Live V Q z ∧ ¬Live V (cond (atN f k)) z := by
        by_contra! he
        exact h k hk Q hq (L.le hq.mem_left (H.le k).mem_left he)
      obtain ⟨z,hz,hz'⟩ := he
      have hb : ∃ b ∈ cells V, b ⊆ z ∧ b ∉ cond (atN f k) := by
        by_contra! hb
        exact hz' ⟨hz.1,hb⟩
      obtain ⟨b,hb,hbz,hb'⟩ := hb
      obtain ⟨hz,hz'⟩ := (hq' z).mp hz
      have he : d ⊆ d ∪ b := fun _ h ↦ ZFSet.mem_union.mpr (.inl h)
      refine ⟨_,union_mem_finSubsetsIn graph_mem hd hb,hcd.trans he,⟨z,hz,fun _ h ↦
        (ZFSet.mem_union.mp h).elim (fun h ↦ hz' h) (fun h ↦ hbz h)⟩,fun m hm h w hw hw' ↦ ?_⟩
      rcases Nat.lt_or_eq_of_le (Nat.le_of_lt_succ hm) with hm | rfl
      · exact ho m hm h w hw (he.trans hw')
      exact hb' (hw.2 b hb fun _ h ↦ hw' (ZFSet.mem_union.mpr (.inr h)))
    refine ⟨d,hd,hcd,⟨y,hy,hdy⟩,fun m hm h ↦ ho m ?_ h⟩
    exact lt_of_le_of_ne (Nat.le_of_lt_succ hm) (fun e ↦ hk (e ▸ h))


private theorem Run.predense (H : Run J P f) (n : ℕ) (hr : L.pos.Le R (closure V f)) :
    ∃ m, Cross J f n m ∧ ∃ w, L.pos.Le w R ∧ L.pos.Le w (cond (atN f m)) := by
  classical
  by_contra! hn
  obtain ⟨x,hx,c,hc,hcx,ho⟩ := H.exclude hr.mem_left (n+1)
  obtain ⟨k,hk⟩ := cell_bound hc
  obtain ⟨d,hd,hcd,⟨y,hy,hdy⟩,ha⟩ := H.refine hr.mem_left n hn hc hx hcx k
  obtain ⟨_,j,hj,v,hv,hdv⟩ := ZFSet.mem_sep.mp ((L.sub hr hy).2 d hd hdy)
  obtain ⟨j,rfl⟩ := mem_omega_iff.mp hj
  have hex : ∃ m, n < m ∧ ∃ z, Live V (cond (atN f m)) z ∧ d ⊆ z :=
    ⟨j,lt_of_not_ge fun h ↦ ho j (Nat.lt_succ_of_le h) v hv (hcd.trans hdv),
      v,L.live (H.patch j) hv,hdv⟩
  let m := Nat.find hex
  obtain ⟨hm,z,hz,hdz⟩ := Nat.find_spec hex
  obtain ⟨i,hi,hl⟩ := H.up m (by exact Nat.zero_lt_of_lt hm)
  have hin : i ≤ n := le_of_not_gt fun hi' ↦
    Nat.find_min hex hi ⟨hi',z,L.sub hl.1 hz,hdz⟩
  have hkm : k ≤ m := le_of_not_gt fun h ↦ ha m h ⟨hm,i,hin,hl⟩ z hz hdz
  obtain ⟨u,hu,hu'⟩ := hl.2.2
  exact ho i (Nat.lt_succ_of_le hin) u hu ((hu' z hz.1 hz).symm.cell hz.1
    (L.live (H.patch i) hu).1 (hcd.trans hdz) fun s v hv ↦
      (nle (zfNat_mem_omega k) (hk s v hv)).trans (zfNat_subset_iff.mpr hkm))


private noncomputable def frame (he : Valid V (cells V)) : Frame V where
  pos := poset V he
  patch P t A := Patch V P ∅ t A
  patch_def := patch_def
  starts := by
    intro P hp
    obtain ⟨x,-,hx⟩ := (mem_carrier.mp hp).2.2.1
    exact ⟨x,hx⟩
  sub := fun {_ _} h {_} hx ↦ ((le_iff he).mp h).2.2 _ hx.1 hx
  le := fun {_ _} hr hp h ↦ (le_iff he).mpr ⟨hr,hp,fun x _ ↦ h x⟩
  shrink := shrink he
  has := Patch.exists
  live := fun {_ _ _ _} h hx ↦ (h.live hx).1
  avoid := by
    intro P t A R x c h hr hx hc hcx
    obtain ⟨y,hy⟩ := h.exists
    obtain ⟨r,hr',-,hfix⟩ := h.agree empty_bin
    obtain ⟨z,hz,hcz,s,hs,hrs,hne⟩ := escape hr hc hx hcx hr' (h.live hy).1.1
    have hzs := (pair_mem_iff_eq_apply hz.func hs).mpr rfl
    refine ⟨z,hz,hcz,_,singleton_mem_finSubsetsIn graph_mem (hz.func.1 hzs),
      fun _ h ↦ (ZFSet.mem_singleton.mp h).symm ▸ hzs,fun u hu hu' ↦ ?_⟩
    exact hne (((pair_mem_iff_eq_apply (h.live hu).1.func hs).mp
      (hu' (ZFSet.mem_singleton.mpr rfl))).trans (hfix s hs hrs u hu y hy))
  valid := by
    rintro R hR hs ⟨y,hy⟩ h
    refine mem_carrier.mpr ⟨hR,hs,⟨y,hy.1,hy⟩,fun x _ hx c hc hcx t ht ↦ ?_⟩
    obtain ⟨_,_,hp,hl⟩ := h x hx c hc hcx t ht
    exact (hp.mono hl).rich
  any := by
    intro P t hp ht
    obtain ⟨⟨x,hx,hxp⟩,h⟩ := (mem_carrier.mp hp).2.2
    exact h x hx hxp _ (empty_mem_finSubsetsIn graph_mem) (ZFSet.empty_subset _) t ht
  thin := patch_exists_thin

private theorem bounded (L : Frame V) (hp : P ∈ L.pos.P) (hT : T ∈ V) (ht : ThinTree T) :
    ∃ R, L.pos.Le R P ∧ BoundedOn V R T := by
  let J : Rules L :=
    ⟨L.pos.P,L.pos.P_mem,subset_rfl,NatSet,omega_mem,
      fun A _ ↦ ∀ s ∈ T, ∀ x ∈ A, ∀ y ∈ A, apply x s = apply y s,by zfdef,
      fun _ _ _ ↦ True,by zfdef⟩
  have hs : Supply J := by
    intro Q hQ t htt
    obtain ⟨A,hA,h,hl⟩ := L.thin hQ htt hT ht
    refine ⟨A,hA,h,_,ZFSet.omega_zero,hl,fun y hy b hb hby _ _ ↦ ?_⟩
    obtain ⟨R,hr,h'⟩ := L.shrink hQ (L.live h hy) hb hby
    exact ⟨R,hr.mem_left,hr,fun z _ hz ↦ ((h' z).mp hz).2,trivial⟩
  obtain ⟨f,H⟩ := run hs hp
  refine ⟨_,H.closed,fun s hs ↦ ?_⟩
  obtain ⟨n,hn⟩ := seq_dom (ht.1 hs)
  choose v hv using fun i : Fin (n+1) ↦ L.has (H.patch i.val)
  obtain ⟨b,hb,hb'⟩ := map_finite_bound (Set.finite_range v) (fun y ↦ apply y s) (by
    rintro _ ⟨i,rfl⟩
    exact apply_mem_codomain (L.live (H.patch i.val) (hv i)).func (ht.1 hs))
  refine ⟨b,hb,fun x hx hxp ↦ ?_⟩
  obtain ⟨c,hc,hcx,h⟩ := cell_exists hx (zfNat_mem_omega n)
  obtain ⟨R,hr,hr'⟩ := L.shrink H.closed.mem_left hxp hc hcx
  obtain ⟨m,⟨hnm,i,hi,_,_,y,hy,hy'⟩,W,hw,hw'⟩ := H.predense n hr
  obtain ⟨z,hz⟩ := L.starts hw.mem_left
  have heq := (h z hz.1 ((hr' z).mp (L.sub hw hz)).2 s (ht.1 hs) hn.subset).trans
    (hy' z hz.1 (L.sub hw' hz) s (ht.1 hs) (hn.subset.trans (zfNat_subset_iff.mpr hnm.le))).symm
  let j : Fin (n+1) := ⟨i,Nat.lt_succ_of_le hi⟩
  have hfix : ∀ t ∈ T, ∀ y ∈ part (atN f i), ∀ z ∈ part (atN f i), apply y t = apply z t :=
    (member (H.pool i)).2.2.2.2.1
  rw [heq,hfix s hs y hy _ (hv j)]
  exact hb' _ ⟨j,rfl⟩


private def MeetsDense (L : Frame V) (K e m Q : ZFSet.{u}) :=
  ∀ i ∈ m, ∀ D ∈ K, ZFSet.pair i D ∈ e → D ⊆ L.pos.P → L.pos.IsDense D →
    ∃ R ∈ D, R ∈ K ∧ L.pos.Le Q R

private theorem proper (L : Frame V) : IsProperIn V L.pos := by
  have hP := L.pos.P_mem
  have hC := cells_mem (V := V)
  have hW := powersetIn_mem hP
  have hM := maps_mem (V := V)
  have hle := definable_le L.pos
  obtain ⟨T,hT,hsec⟩ := code_sections (V := V)
    (domains := [L.pos.P,cells V,powersetIn V L.pos.P]) hP
    (by simp [hP,hC,hW]) (R := fun ν ↦ L.pos.Le (ν 0) (ν 1) ∧ ν 0 ∈ ν 3 ∧
      ∀ z ∈ maps V, Live V (ν 0) z → ν 2 ⊆ z) (by zfdef [hle,live_def (V := V)])
  refine FilterMiller.isProperIn_of_param (pair_mem hT hC)
    fun θ K hm hPK _ hpar P hp hpK ↦ ?_
  obtain ⟨hTK,hCK⟩ := elemSubmodel_pair_proj_mem hm.mem hm.regular hm.elem.2.2 hpar
  have hcs : cells V ⊆ K := elemSubmodel_countable_subset hm.mem hm.regular hm.omega
    hm.elem.2.2 hCK cells_countable
  have hK := hm.elem.1
  obtain ⟨e,he,hef,hes⟩ := hasSurjectionIn_of_hasInjectionIn hK omega_mem hpK hm.elem.2.1
  have hmeet : Definable3 V (fun _ m Q ↦ MeetsDense L K e m Q) := by
    unfold MeetsDense ForcingPoset.IsDense
    zfdef [hle]
  let J : Rules L :=
    ⟨L.pos.P ∩ K,inter_mem hP hK,fun _ h ↦ (ZFSet.mem_inter.mp h).1,NatSet,omega_mem,
      fun _ _ ↦ True,by zfdef,fun _ m Q ↦ MeetsDense L K e m Q,hmeet⟩
  have hs : Supply J := by
    intro R hr t ht
    obtain ⟨hrp,hrK⟩ := ZFSet.mem_inter.mp hr
    obtain ⟨A,hA,ha⟩ := L.any hrp ht
    refine ⟨A,hA,ha,_,ZFSet.omega_zero,trivial,fun y hy b hb hby m hm' ↦ ?_⟩
    have take (Q : ZFSet.{u}) (hQ : Q ∈ J.G) (D : ZFSet.{u}) (hDK : D ∈ K)
        (hDs : D ⊆ L.pos.P) (hd : L.pos.IsDense D)
        (h' : ∃ w, L.pos.Le w Q ∧ ∀ z ∈ maps V, Live V w z → b ⊆ z) :
        ∃ v ∈ J.G, v ∈ D ∧ L.pos.Le v Q ∧ ∀ z ∈ maps V, Live V v z → b ⊆ z := by
      obtain ⟨hw,hwK⟩ := ZFSet.mem_inter.mp hQ
      have hDw := (mem_powersetIn hP).mpr ⟨hm.trans hDK,hDs⟩
      obtain ⟨v,hv,hv'⟩ := hm.pick (hsec θ K hm hTK [Q,b,D]
        (.cons ⟨hwK,hw⟩ (.cons ⟨hcs hb,hb⟩ (.cons ⟨hDK,hDw⟩ .nil)))) (by
          obtain ⟨w,hw,hw'⟩ := h'
          obtain ⟨u,hu,huw⟩ := hd w hw.mem_left
          exact ⟨_,ZFSet.mem_sep.mpr ⟨huw.mem_left,huw.trans hw,hu,
            fun z hz hzu ↦ hw' z hz (L.sub huw hzu)⟩⟩)
      obtain ⟨hvP,hvQ,hvD,hvz⟩ := ZFSet.mem_sep.mp hv'
      exact ⟨v,ZFSet.mem_inter.mpr ⟨hvP,hv⟩,hvD,hvQ,hvz⟩
    change ∃ Q ∈ J.G, L.pos.Le Q R ∧ (∀ z ∈ maps V, Live V Q z → b ⊆ z) ∧ MeetsDense L K e m Q
    obtain ⟨m,rfl⟩ := mem_omega_iff.mp hm'
    clear hm'
    induction m with
    | zero =>
      obtain ⟨w,hw,hw'⟩ := L.shrink hrp (L.live ha hy) hb hby
      obtain ⟨v,hv,-,hvl,h⟩ := take R hr _ hPK subset_rfl
        (fun u hu ↦ ⟨u,hu,.refl hu⟩) ⟨w,hw,fun z _ hz ↦ ((hw' z).mp hz).2⟩
      exact ⟨v,hv,hvl,h,fun i hi ↦ (ZFSet.notMem_empty i hi).elim⟩
    | succ m ih =>
      obtain ⟨Q,hQ,hqr,hq,hmeet⟩ := ih
      by_cases hd : ∃ D ∈ K, ZFSet.pair (zfNat m) D ∈ e ∧ D ⊆ L.pos.P ∧ L.pos.IsDense D
      · obtain ⟨D,hDK,hd,hds,hdd⟩ := hd
        obtain ⟨v,hv,hvd,hvl,h⟩ := take Q hQ D hDK hds hdd ⟨Q,.refl (J.Gs hQ),hq⟩
        refine ⟨v,hv,hvl.trans hqr,h,fun i hi E hEK he' hes hed ↦ ?_⟩
        rcases ZFSet.mem_insert_iff.mp hi with rfl | hi
        · obtain rfl := (isFunction_of_isFunc hef).2 _ _ _ hd he'
          exact ⟨v,hvd,(ZFSet.mem_inter.mp hv).2,.refl hvl.mem_left⟩
        obtain ⟨u,hu,huk,hqu⟩ := hmeet i hi E hEK he' hes hed
        exact ⟨u,hu,huk,hvl.trans hqu⟩
      refine ⟨Q,hQ,hqr,hq,fun i hi E hEK he' hes hed ↦ ?_⟩
      rcases ZFSet.mem_insert_iff.mp hi with rfl | hi
      · exact (hd ⟨E,hEK,he',hes,hed⟩).elim
      exact hmeet i hi E hEK he' hes hed
  obtain ⟨f,H⟩ := run hs (ZFSet.mem_inter.mpr ⟨hp,hpK⟩)
  refine ⟨_,H.closed.mem_left,H.closed,H.closed.mem_left,fun D hDK hd hdd R hr ↦ ?_⟩
  obtain ⟨n,hn,hnD⟩ := hes D hDK
  obtain ⟨n,rfl⟩ := mem_omega_iff.mp hn
  obtain ⟨m,⟨hnm,_,_,_,ht,_⟩,w,hw,hwm⟩ := H.predense n hr
  obtain ⟨v,hvd,hvK,hv⟩ := ht _ (zfNat_mem_iff.mpr hnm) D hDK hnD hd hdd
  exact ⟨v,ZFSet.mem_inter.mpr ⟨hvd,hvK⟩,w,hw.mem_left,hw,hwm.trans hv⟩


private def Narrow (V : Set ZFSet.{u}) (R U : ZFSet.{u}) :=
  ∀ i ∈ NatSet, HasInjectionIn V (sectionOf U i) (insert (apply R i) (apply R i))

private def Solves (D Z R U m Q : ZFSet.{u}) :=
  ∀ i ∈ NatSet, apply R i ∈ m →
    ∃ z ∈ Z, ZFSet.pair i z ∈ U ∧ ZFSet.pair Q (ZFSet.pair i z) ∈ D

private theorem slalom_rules (hd : Table L.pos P Z D) (hP : P ∈ L.pos.P)
    (hF : A ∈ V) (hfin : ∀ n, (slice A n).Finite)
    (hdf : ∀ s n x, ZFSet.pair s (ZFSet.pair n x) ∈ D → ZFSet.pair n x ∈ A)
    (hdc : Decider L) {ρ : ℕ → ℕ} (hr : Width V ρ R) (hg : Grows ρ) :
    ∃ J : Rules L, P ∈ J.G ∧ Supply J ∧ (∀ A U, J.label A U → Narrow V R U) ∧
      ∀ U m Q, J.test U m Q → Solves D Z R U m Q := by
  have hD := hd.mem
  have hZ := hd.set
  have hR := hr.mem
  have hle := definable_le L.pos
  have hp := trans L.pos.P_mem hP
  let G := ZFSet.sep (fun Q ↦ L.pos.Le Q P) L.pos.P
  have hG : G ∈ V := sep_mem_of_definable (by zfdef [hle]) L.pos.P_mem
  have h₁ : Definable2 V (fun _ U ↦ Narrow V R U) := by
    unfold Narrow
    zfdef [definable_hasInjectionIn (V := V),DefTerm.sectionOf (N := V) (.var 2) (.var 0)]
  have h₂ : Definable3 V (Solves D Z R) := by unfold Solves; zfdef
  let J : Rules L :=
    ⟨G,hG,ZFSet.sep_subset,powersetIn V (ZFSet.prod NatSet Z),
      powersetIn_mem (prod_mem omega_mem hZ),
      fun _ U ↦ Narrow V R U,h₁,Solves D Z R,h₂⟩
  have hGiff {Q} : Q ∈ J.G ↔ Q ∈ L.pos.P ∧ L.pos.Le Q P := by
    change Q ∈ ZFSet.sep (fun Q ↦ L.pos.Le Q P) L.pos.P ↔ _
    rw [ZFSet.mem_sep]
  refine ⟨J,hGiff.mpr ⟨hP,.refl hP⟩,?_,fun _ _ h ↦ h,fun _ _ _ h ↦ h⟩
  intro Q hQ t ht
  obtain ⟨hQ,hQP⟩ := hGiff.mp hQ
  obtain ⟨B,hB,hb,U,hU,hu,h⟩ := hdc Q hQ t ht A hF hfin Z D (hd.below hQP) hdf ρ R hr hg
  refine ⟨B,hB,hb,U,hU,hu,fun y hy b hbc hby m hm ↦ ?_⟩
  obtain ⟨m,rfl⟩ := mem_omega_iff.mp hm
  obtain ⟨k,hk⟩ := hg m
  obtain ⟨W,hW,hw,hl,h'⟩ := h y hy b hbc hby _ (zfNat_mem_omega k)
  refine ⟨W,hGiff.mpr ⟨hW,hw.trans hQP⟩,hw,hl,?_⟩
  change Solves D Z R U (zfNat m) W
  intro i hi hri
  obtain ⟨i,rfl⟩ := mem_omega_iff.mp hi
  rw [hr.apply_eq,zfNat_mem_iff] at hri
  exact h' _ (zfNat_mem_iff.mpr (lt_of_not_ge fun h ↦ hri.not_ge (hk i h)))

private theorem square_exp (n : ℕ) (h : 6 ≤ n) : (n+1)*(n+1) ≤ 2^n := by
  induction n, h using Nat.le_induction with
  | base => decide
  | succ n hn ih =>
    rw [pow_succ]
    nlinarith


private theorem laver (hdc : Decider L) : HasLaverProperty L.pos := by
  refine .of_hit fun c γ hγ hg h₁ Z P D A hA hfin hd hdf hp ↦ ?_
  obtain ⟨ρ,R,hr,hrg,hrc⟩ := hγ.exists_log hg h₁
  obtain ⟨M,hM⟩ := hrg 6
  obtain ⟨Q,hq,hqd⟩ := hd.decide_many (.refl hp) M
  obtain ⟨J,hQ,hs,hn,ht⟩ := slalom_rules (hd.below hq) hq.mem_left hA hfin hdf hdc hr hrg
  obtain ⟨f,H⟩ := run hs hQ
  have hR := hr.mem
  have hD := hd.mem
  have hZ := hd.set
  have hf := H.mem
  have hQv := trans L.pos.P_mem hq.mem_left
  have hm := trans (omega_mem (M := V)) (zfNat_mem_omega M)
  let S := ZFSet.pairSep (fun i x ↦
    (i ∈ zfNat M ∧ ZFSet.pair Q (ZFSet.pair i x) ∈ D) ∨
    (i ∉ zfNat M ∧ ∃ j ∈ insert (apply R i) (apply R i), ZFSet.pair i x ∈ tag (apply f j)))
    NatSet Z
  have hSV : S ∈ V := by
    refine pairSep_mem ?_ omega_mem hZ
    unfold tag
    zfdef [definable_snd (V := V)] <;> exact fun _ h ↦ snd_mem h
  have hSi {i x} : ZFSet.pair i x ∈ S ↔ i ∈ NatSet ∧ x ∈ Z ∧
      ((i ∈ zfNat M ∧ ZFSet.pair Q (ZFSet.pair i x) ∈ D) ∨
        (i ∉ zfNat M ∧ ∃ j ∈ insert (apply R i) (apply R i),
          ZFSet.pair i x ∈ tag (apply f j))) := by
    refine ZFSet.mem_pairSep.trans ⟨?_,fun ⟨hi,hx,h⟩ ↦ ⟨_,hi,_,hx,rfl,h⟩⟩
    rintro ⟨_,hi,_,hx,heq,h⟩
    obtain ⟨rfl,rfl⟩ := ZFSet.pair_inj.mp heq
    exact ⟨hi,hx,h⟩
  refine ⟨_,H.closed.trans hq,S,⟨hSV,fun z hz ↦ ?_,fun i ↦ ?_⟩,fun i hi ↦ ?_⟩
  · obtain ⟨i,hi,x,hx,rfl,-⟩ := ZFSet.mem_pairSep.mp hz
    exact ZFSet.pair_mem_prod.mpr ⟨hi,hx⟩
  · rcases lt_or_ge i M with h | h
    · have key {x} (hx : x ∈ slice S i) : ZFSet.pair Q (ZFSet.pair (zfNat i) x) ∈ D :=
        (hSi.mp hx).2.2.elim And.right fun he ↦ (he.1 (zfNat_mem_iff.mpr h)).elim
      have hsub : (slice S i).Subsingleton := fun _ hx _ hy ↦ hd.uniq _ _ _ _ (key hx) (key hy)
      exact (Set.encard_le_one_iff_subsingleton.mpr hsub).trans (by exact_mod_cast h₁ i)
    have hsub : slice S i ⊆ ⋃ j ∈ Finset.range (ρ i+1), slice (tag (atN f j)) i := by
      intro x hx
      obtain ⟨-,j,hj,hjx⟩ := (hSi.mp hx).2.2.resolve_left
        (fun h' ↦ not_lt.mpr h (zfNat_mem_iff.mp h'.1))
      rw [hr.apply_eq] at hj
      obtain ⟨j,hj',rfl⟩ := mem_zfNat_nat_iff.mp (show j ∈ zfNat (ρ i+1) from hj)
      exact Set.mem_iUnion₂.mpr ⟨j,Finset.mem_range.mpr hj',hjx⟩
    have hb (j : ℕ) (_ : j ∈ Finset.range (ρ i+1)) :
        (slice (tag (atN f j)) i).encard ≤ (↑(ρ i+1) : ℕ∞) := by
      have hh := size_le_of_injection
        (hn _ _ (member (H.pool j)).2.2.2.2.1 _ (zfNat_mem_omega i))
      rw [hr.apply_eq] at hh
      have he : slice (tag (atN f j)) i =
          {x | x ∈ sectionOf (tag (atN f j)) (zfNat i)} := Set.ext fun _ ↦ mem_sectionOf.symm
      rw [he]
      exact hh.trans (by rw [show insert (zfNat.{u} (ρ i)) (zfNat (ρ i)) =
        zfNat (ρ i + 1) from rfl,size_zfNat])
    refine (Set.encard_le_encard hsub).trans ((encard_biUnion_le _ _ hb).trans ?_)
    rw [Finset.card_range]
    exact_mod_cast (square_exp _ (hM i h)).trans (hrc i)
  obtain ⟨i,rfl⟩ := mem_omega_iff.mp hi
  intro W hw
  rcases lt_or_ge i M with h | h
  · obtain ⟨x,hx⟩ := hqd i h
    exact ⟨W,.refl hw.mem_left,x,hd.down _ _ _ _ hx (hw.trans H.closed),
      hSi.mpr ⟨hi,(hd.sub _ _ _ hx).2.2,.inl ⟨zfNat_mem_iff.mpr h,hx⟩⟩⟩
  obtain ⟨m,⟨hi',j,hj,_,ht',_⟩,w,hw',hwm⟩ := H.predense (ρ i) hw
  obtain ⟨x,hx,hxt,hxd⟩ := ht _ _ _ ht' _ hi (by rw [hr.apply_eq]; exact zfNat_mem_iff.mpr hi')
  refine ⟨w,hw',x,hd.down _ _ _ _ hxd hwm,hSi.mpr ⟨hi,hx,
    .inr ⟨fun h' ↦ not_lt.mpr h (zfNat_mem_iff.mp h'),zfNat j,?_,hxt⟩⟩⟩
  rw [hr.apply_eq]
  exact zfNat_mem_iff.mpr (Nat.lt_succ_of_le hj)


end Fusion

open Forcing Forcing.TransitiveModel Forcing.ProperPreservation

private def Decider {V : Set ZFSet.{u}} [TransitiveModel V] (he : Valid V (cells V)) :=
  Fusion.Decider (Fusion.frame he)

private theorem good (M : CTM.{u}) (he : Valid M.carrier (cells M.carrier)) (hd : Decider he) :
    IsProperIn M.carrier (poset M.carrier he) ∧ HasLaverProperty (poset M.carrier he) ∧ Bounds he :=
  ⟨Fusion.proper (Fusion.frame he), Fusion.laver hd,
    fun _ hp _ hT ht ↦ Fusion.bounded (Fusion.frame he) hp hT ht⟩

end TopologyByExample.OpenProblems.Resolved.TbeOp0006.MichaelZero

/-! ### Closed presentations of unbounded projections -/

public section
namespace TopologyByExample.OpenProblems.Resolved.TbeOp0006.MichaelZero

open Forcing Forcing.TransitiveModel

variable {V : Set ZFSet.{u}} [TransitiveModel V]
  {I J Y C c S : ZFSet.{u}}

/-- Relative closedness, tested on cylinders specified by two finite graphs. -/
def BiClosed (V : Set ZFSet.{u}) [TransitiveModel V] (I Y J C : ZFSet.{u}) : Prop :=
  ∀ z ∈ funsIn V I Y, ∀ x ∈ funsIn V J ZFSet.omega, ZFSet.pair z x ∉ C →
    ∃ p ∈ finSubsetsIn V z, ∃ q ∈ finSubsetsIn V x,
      ∀ z' ∈ funsIn V I Y, ∀ x' ∈ funsIn V J ZFSet.omega,
        p ⊆ z' → q ⊆ x' → ZFSet.pair z' x' ∉ C

namespace FanProjection

private abbrev N : ZFSet.{u} := ZFSet.omega

private def Esc (c g x : ZFSet.{u}) : Prop :=
  ∀ n ∈ N, ∃ m ∈ N, n ⊆ m ∧ apply g m ∈ apply x (apply c m)

private theorem keep {g f x : ZFSet.{u}} (hf : f ∈ omegaFunsIn V)
    (hg : g ∈ omegaFunsIn V) (hj : J ∈ V) (hc : c ∈ funsIn V N J) (hx : x ∈ funsIn V J N)
    (h : EventuallyLe f g) (he : Esc c g x) : Esc c f x := by
  obtain ⟨a,ha,hh⟩ := h
  intro n hn
  obtain ⟨m,hm,hl,he⟩ := he _ (union_mem_of_isOrdinal isOrdinal_omega ha hn)
  have hl' := hh m hm (fun _ hz ↦ hl (ZFSet.mem_union.mpr (.inl hz)))
  refine ⟨m,hm,fun _ hz ↦ hl (ZFSet.mem_union.mpr (.inr hz)),?_⟩
  obtain ⟨i,hi⟩ := mem_omega_iff.mp (apply_mem_codomain (mem_omegaFunsIn.mp hf).2 hm)
  obtain ⟨j,hj'⟩ := mem_omega_iff.mp (apply_mem_codomain (mem_omegaFunsIn.mp hg).2 hm)
  obtain ⟨k,hk⟩ := mem_omega_iff.mp (apply_mem_codomain ((mem_funsIn hj omega_mem).mp hx).2
    (apply_mem_codomain ((mem_funsIn omega_mem hj).mp hc).2 hm))
  rw [hi,hj',zfNat_subset_iff] at hl'
  rw [hj',hk,zfNat_mem_iff] at he
  rw [hi,hk,zfNat_mem_iff]
  exact hl'.trans_lt he

private theorem common {T : ZFSet.{u}} {R : ZFSet.{u} → ZFSet.{u} → Prop}
    (hj : J ∈ V) (hc : c ∈ funsIn V N J) (ht : T ∈ V) (htc : IsCountableIn V T)
    (hr : Definable2 V R) :
    ∃ g ∈ omegaFunsIn V, ∀ t ∈ T, ∀ x ∈ funsIn V J N, R t x → Esc c g x →
      ∀ n ∈ N, ∃ m ∈ N, n ⊆ m ∧
        ∀ b ∈ N, ∃ y ∈ funsIn V J N, R t y ∧ Esc c g y ∧ b ∈ apply y (apply c m) := by
  have hX := funsIn_mem hj omega_mem
  have hcV := ((mem_funsIn omega_mem hj).mp hc).1
  have hF := omegaFunsIn_mem (M := V)
  let B (t f : ZFSet.{u}) := ∀ x ∈ funsIn V J N, R t x → ¬ Esc c f x
  have hB : Definable2 V B := by unfold B Esc; zfdef [hr]
  obtain ⟨d,hd,hdf,hds⟩ := exists_selector_of_definable ht hF
    (P := fun t f ↦ (∃ f' ∈ omegaFunsIn V, B t f') → B t f) (by zfdef [hB]) fun t _ ↦ by
      by_cases h : ∃ f ∈ omegaFunsIn V, B t f
      · obtain ⟨f,hf,hb⟩ := h
        exact ⟨f,hf,fun _ ↦ hb⟩
      obtain ⟨f,hf⟩ := Scale.exists_mem_omegaFunsIn (N := V)
      exact ⟨f,hf,fun h' ↦ (h h').elim⟩
  obtain ⟨g,hg,hgd⟩ := Scale.exists_below_of_isCountableIn ht htc hd hdf
  refine ⟨g,hg,fun t ht' x hx hrx he n hn ↦ ?_⟩
  have hd' := apply_mem_codomain hdf ht'
  obtain ⟨hgV,hgf⟩ := mem_omegaFunsIn.mp hg
  obtain ⟨m,hm,hl⟩ := (hgd t ht').apply_mem (mem_omegaFunsIn.mp hd').2 hgf
  have hdg : EventuallyLe (apply d t) g :=
    ⟨m,hm,fun i hi hmi ↦ (isOrdinal_omega.mem (apply_mem_codomain hgf hi)).isTransitive _
      (hl _ hi hmi)⟩
  by_contra! h
  apply hds t ht' _ x hx hrx (keep hd' hg hj hc hx hdg he)
  have htV := trans ht ht'
  have hnV := trans (omega_mem (M := V)) hn
  let P (m b : ZFSet.{u}) := n ⊆ m →
    ∀ y ∈ funsIn V J N, R t y → Esc c g y → b ∉ apply y (apply c m)
  obtain ⟨r,hrV,hrf,hrs⟩ := exists_selector_of_definable (M := V) omega_mem omega_mem
    (P := P) (by unfold P Esc; zfdef [hr]) fun m hm ↦ by
      by_cases hl : n ⊆ m
      · obtain ⟨b,hb,hb'⟩ := h m hm hl
        exact ⟨b,hb,fun _ ↦ hb'⟩
      exact ⟨_,ZFSet.omega_zero,fun h ↦ (hl h).elim⟩
  obtain ⟨v,hv,hvf,hvs⟩ := exists_selector_of_definable (M := V) omega_mem omega_mem
    (P := fun m a ↦ a = apply r m ∪ apply g m) (by zfdef) fun m hm ↦
      ⟨_,union_mem_of_isOrdinal isOrdinal_omega (apply_mem_codomain hrf hm)
        (apply_mem_codomain hgf hm),rfl⟩
  have hv' : v ∈ omegaFunsIn V := mem_omegaFunsIn.mpr ⟨hv,hvf⟩
  have hgv : EventuallyLe g v := ⟨_,ZFSet.omega_zero,fun m hm _ ↦ by
    rw [hvs _ hm]; exact fun _ h ↦ ZFSet.mem_union.mpr (.inr h)⟩
  have hrv : EventuallyLe r v := ⟨_,ZFSet.omega_zero,fun m hm _ ↦ by
    rw [hvs _ hm]; exact fun _ h ↦ ZFSet.mem_union.mpr (.inl h)⟩
  refine ⟨v,hv',fun y hy hry hey ↦ ?_⟩
  obtain ⟨i,hi,hni,hi'⟩ := keep (mem_omegaFunsIn.mpr ⟨hrV,hrf⟩) hv' hj hc hy hrv hey n hn
  exact hrs i hi hni y hy hry (keep hg hv' hj hc hy hgv hey) hi'

end FanProjection

open FanProjection

/-- In an unbounded family, even with finitely many possible colours per coordinate, one
can keep a nonempty part where some arbitrarily late coordinate has unbounded values in
each cylinder. -/
theorem bifan_of_unbounded (hj : J ∈ V) (hjc : IsCountableIn V J)
    (hc : c ∈ funsIn V ZFSet.omega J) (hy : Y ∈ V) (hC : C ∈ V)
    (hu : ∀ g ∈ omegaFunsIn V, ∃ z ∈ funsIn V ZFSet.omega Y, ∃ x ∈ funsIn V J ZFSet.omega,
      ZFSet.pair z x ∈ C ∧ ∀ n ∈ ZFSet.omega, ∃ m ∈ ZFSet.omega, n ⊆ m ∧
        apply g m ∈ apply x (apply c m))
    (hF : ∀ n ∈ ZFSet.omega, {y | ∃ z ∈ funsIn V ZFSet.omega Y, ∃ x ∈ funsIn V J ZFSet.omega,
      ZFSet.pair z x ∈ C ∧ apply z n = y}.Finite) :
    ∃ A ∈ V, A ⊆ C ∧
      (∃ z ∈ funsIn V ZFSet.omega Y, ∃ x ∈ funsIn V J ZFSet.omega, ZFSet.pair z x ∈ A) ∧
      ∀ z ∈ funsIn V ZFSet.omega Y, ∀ x ∈ funsIn V J ZFSet.omega, ZFSet.pair z x ∈ A →
        ∀ p ∈ finSubsetsIn V z, ∀ q ∈ finSubsetsIn V x, ∀ n ∈ ZFSet.omega,
          ∃ m ∈ ZFSet.omega, n ⊆ m ∧ ∀ b ∈ ZFSet.omega,
            ∃ z' ∈ funsIn V ZFSet.omega Y, ∃ x' ∈ funsIn V J ZFSet.omega,
              ZFSet.pair z' x' ∈ A ∧ p ⊆ z' ∧ q ⊆ x' ∧ b ∈ apply x' (apply c m) := by
  have hN : N ∈ V := omega_mem
  have hZ := funsIn_mem hN hy
  have hX := funsIn_mem hj hN
  have hcV := ((mem_funsIn hN hj).mp hc).1
  let R (n y : ZFSet.{u}) := ∃ z ∈ funsIn V N Y, ∃ x ∈ funsIn V J N,
    ZFSet.pair z x ∈ C ∧ apply z n = y
  have hR : Definable2 V R := by unfold R; zfdef
  let E := ZFSet.sep (fun y ↦ ∃ n ∈ N, R n y) Y
  have he : E ∈ V := sep_mem_of_definable (by zfdef [hR]) hy
  have hec : IsCountableIn V E := by
    apply isCountableIn_biUnion hN hy isCountableIn_omega hR
    intro n hn
    have hnV := trans hN hn
    exact isCountableIn_of_finite (sep_mem_of_definable (by zfdef [hR]) hy)
      ((hF n hn).subset fun _ h ↦ (ZFSet.mem_sep.mp h).2)
  let P := finSubsetsIn V (ZFSet.prod N E)
  let Q := finSubsetsIn V (ZFSet.prod J N)
  have hp : P ∈ V := finSubsetsIn_mem (prod_mem hN he)
  have hq : Q ∈ V := finSubsetsIn_mem (prod_mem hj hN)
  have hpc := isCountableIn_finSubsetsIn (prod_mem hN he)
    (isCountableIn_prod hN he isCountableIn_omega hec)
  have hqc := isCountableIn_finSubsetsIn (prod_mem hj hN)
    (isCountableIn_prod hj hN hjc isCountableIn_omega)
  let U (t x : ZFSet.{u}) := ∃ p ∈ P, ∃ q ∈ Q, t = ZFSet.pair p q ∧
    ∃ z ∈ funsIn V N Y, ZFSet.pair z x ∈ C ∧ p ⊆ z ∧ q ⊆ x
  have hU : Definable2 V U := by unfold U; zfdef
  obtain ⟨g,hg,hg'⟩ := common hj hc (prod_mem hp hq) (isCountableIn_prod hp hq hpc hqc) hU
  have hgV := (mem_omegaFunsIn.mp hg).1
  let A := ZFSet.sep (fun w ↦ ∃ z ∈ funsIn V N Y, ∃ x ∈ funsIn V J N,
    w = ZFSet.pair z x ∧ Esc c g x) C
  have ha : A ∈ V := sep_mem_of_definable (by unfold Esc; zfdef) hC
  obtain ⟨z,hz,x,hx,hc',he'⟩ := hu g hg
  refine ⟨A,ha,ZFSet.sep_subset,⟨z,hz,x,hx,ZFSet.mem_sep.mpr ⟨hc',z,hz,x,hx,rfl,he'⟩⟩,
    fun z hz x hx hzx p hp' q hq' n hn ↦ ?_⟩
  obtain ⟨hzx,z',-,x',-,heq,he'⟩ := ZFSet.mem_sep.mp hzx
  obtain ⟨rfl,rfl⟩ := ZFSet.pair_inj.mp heq
  obtain ⟨hzV,hzf⟩ := (mem_funsIn hN hy).mp hz
  obtain ⟨hxV,hxf⟩ := (mem_funsIn hj hN).mp hx
  have hp'' : p ∈ P := by
    obtain ⟨hs,hf⟩ := (mem_finSubsetsIn_iff hzV).mp hp'
    refine mem_finSubsetsIn_of_finite (prod_mem hN he) hf fun w hw ↦ ?_
    obtain ⟨m,hm,y,hy,rfl⟩ := ZFSet.mem_prod.mp (hzf.1 (hs hw))
    exact ZFSet.pair_mem_prod.mpr ⟨hm,ZFSet.mem_sep.mpr ⟨hy,m,hm,z,hz,x,hx,hzx,
      apply_eq_of_mem (isFunction_of_isFunc hzf) (hs hw)⟩⟩
  have hq'' : q ∈ Q := mem_finSubsetsIn_of_finite (prod_mem hj hN)
    (finite_of_mem_finSubsetsIn hxV hq') ((subset_of_mem_finSubsetsIn hxV hq').trans hxf.1)
  obtain ⟨m,hm,hl,hh⟩ := hg' _ (ZFSet.pair_mem_prod.mpr ⟨hp'',hq''⟩) x hx
    ⟨p,hp'',q,hq'',rfl,z,hz,hzx,subset_of_mem_finSubsetsIn hzV hp',
      subset_of_mem_finSubsetsIn hxV hq'⟩ he' n hn
  refine ⟨m,hm,hl,fun b hb ↦ ?_⟩
  obtain ⟨x',hx',⟨p',-,q',-,heq,z',hz',hzx',h1,h2⟩,he'',hh'⟩ := hh b hb
  obtain ⟨rfl,rfl⟩ := ZFSet.pair_inj.mp heq
  exact ⟨z',hz',x',hx',ZFSet.mem_sep.mpr ⟨hzx',z',hz',x',hx',rfl,he''⟩,h1,h2,hh'⟩

namespace FanProjection

variable {T z w K A : ZFSet.{u}}

private abbrev key (t j n b : ZFSet.{u}) :=
  ZFSet.pair t (ZFSet.pair j (ZFSet.pair n b))

private abbrev addr (T J : ZFSet.{u}) :=
  ZFSet.prod T (ZFSet.prod J (ZFSet.prod N N))

private theorem key_mem {t j n b : ZFSet.{u}} (ht : t ∈ T) (hj : j ∈ J)
    (hn : n ∈ N) (hb : b ∈ N) : key t j n b ∈ addr T J :=
  ZFSet.pair_mem_prod.mpr ⟨ht,ZFSet.pair_mem_prod.mpr ⟨hj,ZFSet.pair_mem_prod.mpr ⟨hn,hb⟩⟩⟩

private abbrev flag (c w t : ZFSet.{u}) :=
  apply w (key t (apply c ∅) ∅ ∅) = ∅

private abbrev one : ZFSet.{u} := insert ∅ ∅

private theorem one_mem : one ∈ N := ZFSet.omega_succ ZFSet.omega_zero

private theorem succ_ne (n : ZFSet.{u}) : insert n n ≠ ∅ :=
  fun h ↦ ZFSet.notMem_empty n (h ▸ ZFSet.mem_insert n n)

private abbrev add (t j a : ZFSet.{u}) := insert (ZFSet.pair j a) t

private abbrev level (c w t n : ZFSet.{u}) :=
  apply w (key t (apply c ∅) (insert n n) ∅)

private abbrev large (c w t n b : ZFSet.{u}) :=
  apply w (key t (apply c ∅) (insert n n) (insert b b))

private def Good (V : Set ZFSet.{u}) [TransitiveModel V] (I Y J C c T z w : ZFSet.{u}) :=
  flag c w ∅ ∧ ∀ t ∈ T, flag c w t →
    (∀ p ∈ finSubsetsIn V (ZFSet.prod I Y), p ⊆ z →
      ∃ z' ∈ funsIn V I Y, ∃ x' ∈ funsIn V J N, p ⊆ z' ∧ t ⊆ x' ∧ ZFSet.pair z' x' ∈ C) ∧
    (∀ j ∈ J, flag c w (add t j (apply w (key t j ∅ one)))) ∧
    ∀ n ∈ N, n ⊆ level c w t n ∧ ∀ b ∈ N, b ∈ large c w t n b ∧
      flag c w (add t (apply c (level c w t n)) (large c w t n b))

private theorem good_def (hi : I ∈ V) (hy : Y ∈ V) (hj : J ∈ V)
    (hC : C ∈ V) (hc : c ∈ V) (ht : T ∈ V) :
    Definable2 V (Good V I Y J C c T) := by
  have hp := finSubsetsIn_mem (prod_mem hi hy)
  have hz := funsIn_mem hi hy
  have hx := funsIn_mem hj omega_mem
  unfold Good flag add level large key one
  zfdef

private def Tree (J c T A : ZFSet.{u}) :=
  ∅ ∈ A ∧ A ⊆ T ∧ ∀ t ∈ A,
    (∀ j ∈ J, ∃ a ∈ N, add t j a ∈ A) ∧ ∀ n ∈ N, ∃ m ∈ N, n ⊆ m ∧
      ∀ b ∈ N, ∃ a ∈ N, b ∈ a ∧ add t (apply c m) a ∈ A

private noncomputable abbrev nodes (V : Set ZFSet.{u}) [TransitiveModel V] (J : ZFSet.{u}) :=
  finSubsetsIn V (ZFSet.prod J N)

private theorem fan_tree (hj : J ∈ V) (hjc : IsCountableIn V J)
    (hc : c ∈ funsIn V N J) (hz : z ∈ V) (hC : C ∈ V)
    (hu : ∀ g ∈ omegaFunsIn V, ∃ x ∈ funsIn V J N, ZFSet.pair z x ∈ C ∧ Esc c g x) :
    ∃ A ∈ V, Tree J c (nodes V J) A ∧
      ∀ t ∈ A, ∃ x ∈ funsIn V J N, t ⊆ x ∧ ZFSet.pair z x ∈ C := by
  have hN : N ∈ V := omega_mem
  have hjn := prod_mem hj hN
  have ht := finSubsetsIn_mem hjn
  have hX := funsIn_mem hj hN
  have htc := isCountableIn_finSubsetsIn hjn (isCountableIn_prod hj hN hjc isCountableIn_omega)
  obtain ⟨hcV,hcf⟩ := (mem_funsIn hN hj).mp hc
  obtain ⟨g,hg,h⟩ := common hj hc ht htc
    (R := fun t x ↦ t ⊆ x ∧ ZFSet.pair z x ∈ C) (by zfdef)
  have hgV := (mem_omegaFunsIn.mp hg).1
  let A := ZFSet.sep (fun t ↦ ∃ x ∈ funsIn V J N,
    (t ⊆ x ∧ ZFSet.pair z x ∈ C) ∧ Esc c g x) (nodes V J)
  have ha : A ∈ V := sep_mem_of_definable (by unfold Esc; zfdef) ht
  obtain ⟨x,hx,hzx,he⟩ := hu g hg
  refine ⟨A,ha,⟨ZFSet.mem_sep.mpr ⟨empty_mem_finSubsetsIn hjn,x,hx,
    ⟨ZFSet.empty_subset _,hzx⟩,he⟩,ZFSet.sep_subset,fun t ht' ↦ ?_⟩,fun t ht' ↦ ?_⟩
  · obtain ⟨ht',x,hx,hx',he⟩ := ZFSet.mem_sep.mp ht'
    have en (j) (hj' : j ∈ J) (x) (hx : x ∈ funsIn V J N)
        (hr : t ⊆ x ∧ ZFSet.pair z x ∈ C) (he : Esc c g x) :
        apply x j ∈ N ∧ add t j (apply x j) ∈ A := by
      have hf := ((mem_funsIn hj hN).mp hx).2
      have hval := apply_mem_codomain hf hj'
      have hp := (pair_mem_iff_eq_apply hf hj').mpr rfl
      refine ⟨hval,ZFSet.mem_sep.mpr ⟨insert_mem_finSubsetsIn hjn
        (ZFSet.pair_mem_prod.mpr ⟨hj',hval⟩) ht',x,hx,⟨?_,hr.2⟩,he⟩⟩
      exact fun _ h ↦ (ZFSet.mem_insert_iff.mp h).elim (· ▸ hp) (hr.1 ·)
    refine ⟨fun j hj' ↦ ⟨_,en j hj' x hx hx' he⟩,fun n hn ↦ ?_⟩
    obtain ⟨m,hm,hl,hh⟩ := h _ ht' x hx hx' he n hn
    refine ⟨m,hm,hl,fun b hb ↦ ?_⟩
    obtain ⟨y,hy,hy',he',hb'⟩ := hh b hb
    obtain ⟨hv,ha⟩ := en _ (apply_mem_codomain hcf hm) y hy hy' he'
    exact ⟨_,hv,hb',ha⟩
  obtain ⟨-,x,hx,hx',-⟩ := ZFSet.mem_sep.mp ht'
  exact ⟨x,hx,hx'⟩

private theorem encode (hj : J ∈ V)
    (hc : c ∈ funsIn V N J) (hz : z ∈ funsIn V I Y)
    (hT : T ∈ V) (ha : A ∈ V) (ht : Tree J c T A)
    (hw : ∀ t ∈ A, ∃ x ∈ funsIn V J N, t ⊆ x ∧ ZFSet.pair z x ∈ C) :
    ∃ w ∈ funsIn V (addr T J) N, Good V I Y J C c T z w := by
  have hN : N ∈ V := omega_mem
  have hk := prod_mem hT (prod_mem hj (prod_mem hN hN))
  obtain ⟨hcV,hcf⟩ := (mem_funsIn hN hj).mp hc
  let P (k m : ZFSet.{u}) := ∀ t ∈ A, ∀ n ∈ N, k = ZFSet.pair t n → n ⊆ m ∧
    ∀ b ∈ N, ∃ a ∈ N, b ∈ a ∧ add t (apply c m) a ∈ A
  obtain ⟨d,hd,hdf,hds⟩ := exists_selector_of_definable (prod_mem ha hN) hN
    (P := P) (by unfold P add; zfdef) fun k hk ↦ by
      obtain ⟨t,ht',n,hn,rfl⟩ := ZFSet.mem_prod.mp hk
      obtain ⟨m,hm,hh⟩ := (ht.2.2 t ht').2 n hn
      refine ⟨m,hm,fun t' _ n' _ he ↦ ?_⟩
      obtain ⟨rfl,rfl⟩ := ZFSet.pair_inj.mp he
      exact hh
  let Q (t j n b a : ZFSet.{u}) :=
    (n = ∅ → b = ∅ → (a = ∅ ↔ t ∈ A)) ∧
    (t ∈ A → n = ∅ → b ≠ ∅ → add t j a ∈ A) ∧
    (t ∈ A → n ≠ ∅ → b = ∅ → a = apply d (ZFSet.pair t n)) ∧
    (t ∈ A → n ≠ ∅ → b ≠ ∅ → b ∈ a ∧ add t (apply c (apply d (ZFSet.pair t n))) a ∈ A)
  let U (k a : ZFSet.{u}) := ∀ t ∈ T, ∀ j ∈ J, ∀ n ∈ N, ∀ b ∈ N,
    k = key t j n b → Q t j n b a
  have ex (t j n b : ZFSet.{u}) (hj' : j ∈ J) (hn : n ∈ N) (hb : b ∈ N) :
      ∃ a ∈ N, Q t j n b a := by
    by_cases ht' : t ∈ A
    · by_cases h0 : n = ∅
      · by_cases h1 : b = ∅
        · exact ⟨_,ZFSet.omega_zero,by simp [Q,ht',h0,h1]⟩
        obtain ⟨a,ha',hv⟩ := (ht.2.2 t ht').1 j hj'
        exact ⟨_,ha',by simp [Q,ht',h0,h1,hv]⟩
      have hp := ZFSet.pair_mem_prod.mpr ⟨ht',hn⟩
      by_cases h1 : b = ∅
      · exact ⟨_,apply_mem_codomain hdf hp,by simp [Q,ht',h0,h1]⟩
      obtain ⟨a,ha',h1',h2'⟩ := (hds _ hp _ ht' _ hn rfl).2 _ hb
      exact ⟨a,ha',by simp [Q,ht',h0,h1,h1',h2']⟩
    exact ⟨one,one_mem,fun _ _ ↦ ⟨fun h ↦ (succ_ne ∅ h).elim,fun h ↦ (ht' h).elim⟩,
      fun h ↦ (ht' h).elim,fun h ↦ (ht' h).elim,fun h ↦ (ht' h).elim⟩
  obtain ⟨w,hwV,hwf,hws⟩ := exists_selector_of_definable hk hN
    (P := U) (by unfold U Q add key; zfdef) fun k hk ↦ by
      obtain ⟨t,_,r,hr,rfl⟩ := ZFSet.mem_prod.mp hk
      obtain ⟨j,hj',s,hs,rfl⟩ := ZFSet.mem_prod.mp hr
      obtain ⟨n,hn,b,hb,rfl⟩ := ZFSet.mem_prod.mp hs
      obtain ⟨a,ha',ha''⟩ := ex t j n b hj' hn hb
      refine ⟨a,ha',fun t' _ j' _ n' _ b' _ he ↦ ?_⟩
      obtain ⟨rfl,he1⟩ := ZFSet.pair_inj.mp he
      obtain ⟨rfl,he2⟩ := ZFSet.pair_inj.mp he1
      obtain ⟨rfl,rfl⟩ := ZFSet.pair_inj.mp he2
      exact ha''
  have h0 := ZFSet.omega_zero.{u}
  have hJ := apply_mem_codomain hcf h0
  have hf (t) (ht' : t ∈ T) : flag c w t ↔ t ∈ A :=
    (hws _ (key_mem ht' hJ h0 h0) _ ht' _ hJ _ h0 _ h0 rfl).1 rfl rfl
  have hfa (t) (ht' : t ∈ A) : flag c w t := (hf t (ht.2.1 ht')).mpr ht'
  refine ⟨w,(mem_funsIn hk hN).mpr ⟨hwV,hwf⟩,hfa _ ht.1,fun t ht' hf' ↦ ?_⟩
  have htA := (hf _ ht').mp hf'
  obtain ⟨x,hx,hx',hx''⟩ := hw _ htA
  refine ⟨fun _ _ hp ↦ ⟨z,hz,x,hx,hp,hx',hx''⟩,fun j hj' ↦ ?_,fun n hn ↦ ?_⟩
  · exact hfa _ ((hws _ (key_mem ht' hj' h0 one_mem)
      _ ht' _ hj' _ h0 _ one_mem rfl).2.1 htA rfl (succ_ne ∅))
  have hs := ZFSet.omega_succ hn
  have he : level c w t n = apply d (ZFSet.pair t (insert n n)) :=
    (hws _ (key_mem ht' hJ hs h0) _ ht' _ hJ _ hs _ h0 rfl).2.2.1 htA (succ_ne n) rfl
  rw [he]
  refine ⟨fun _ h ↦ (hds _ (ZFSet.pair_mem_prod.mpr ⟨htA,hs⟩)
    _ htA _ hs rfl).1 (ZFSet.mem_insert_iff.mpr (.inr h)),fun b hb ↦ ?_⟩
  have hb' := ZFSet.omega_succ hb
  obtain ⟨h1,h2⟩ := (hws _ (key_mem ht' hJ hs hb')
    _ ht' _ hJ _ hs _ hb' rfl).2.2.2 htA (succ_ne n) (succ_ne b)
  exact ⟨(isOrdinal_omega.mem (apply_mem_codomain hwf (key_mem ht' hJ hs hb'))).isTransitive
    _ h1 (ZFSet.mem_insert _ _),hfa _ h2⟩

private theorem branch (hj : J ∈ V) (hjc : IsCountableIn V J) (hc : c ∈ funsIn V N J)
    (ha : A ∈ V) (ht : Tree J c (nodes V J) A)
    (hw : ∀ t ∈ A, ∃ x ∈ funsIn V J N, t ⊆ x)
    {g : ZFSet.{u}} (hg : g ∈ omegaFunsIn V) :
    ∃ x ∈ funsIn V J N, Esc c g x ∧ ∀ q ∈ finSubsetsIn V x, ∃ t ∈ A, q ⊆ t := by
  have hN : N ∈ V := omega_mem
  obtain ⟨hcV,hcf⟩ := (mem_funsIn hN hj).mp hc
  obtain ⟨hgV,hgf⟩ := mem_omegaFunsIn.mp hg
  obtain ⟨e,he,hef,hes⟩ := hasSurjectionIn_of_hasInjectionIn hj hN
    (apply_mem_codomain hcf ZFSet.omega_zero) hjc
  let Step (n t r : ZFSet.{u}) := t ⊆ r ∧
    (∃ a ∈ N, ZFSet.pair (apply e n) a ∈ r) ∧
    ∃ m ∈ N, n ⊆ m ∧ ∃ b ∈ N, apply g m ∈ b ∧ ZFSet.pair (apply c m) b ∈ r
  obtain ⟨f,hf,-,hs⟩ := exists_omega_chain_of_step ha ht.1
    (Step := Step) (by unfold Step; zfdef) fun n hn t ht' ↦ by
      obtain ⟨a,ha,hr⟩ := (ht.2.2 t ht').1 _ (apply_mem_codomain hef hn)
      obtain ⟨m,hm,hl,hh⟩ := (ht.2.2 _ hr).2 n hn
      obtain ⟨b,hb,hb',hb''⟩ := hh _ (apply_mem_codomain hgf hm)
      refine ⟨_,hb'',fun _ h ↦ ZFSet.mem_insert_iff.mpr (.inr
        (ZFSet.mem_insert_iff.mpr (.inr h))),⟨a,ha,ZFSet.mem_insert_iff.mpr
        (.inr (ZFSet.mem_insert _ _))⟩,m,hm,hl,b,hb,hb',ZFSet.mem_insert _ _⟩
  obtain ⟨hfV,hff⟩ := (mem_funsIn hN ha).mp hf
  let t (i : ℕ) := apply f (zfNat i)
  have htA (i : ℕ) : t i ∈ A := apply_mem_codomain hff (zfNat_mem_omega i)
  have hm (i j : ℕ) (hij : i ≤ j) : t i ⊆ t j := by
    induction hij with
    | refl => exact subset_rfl
    | step _ ih => exact ih.trans (hs _).1
  let x := ZFSet.sUnion (ran f)
  have hxV : x ∈ V := sUnion_mem (ran_mem hfV)
  have hx (a : ZFSet.{u}) : a ∈ x ↔ ∃ i : ℕ, a ∈ t i := by
    constructor
    · intro h
      obtain ⟨r,hr,hr'⟩ := ZFSet.mem_sUnion.mp h
      obtain ⟨n,hn⟩ := mem_ran.mp hr
      obtain ⟨i,rfl⟩ := mem_omega_iff.mp (ZFSet.pair_mem_prod.mp (hff.1 hn)).1
      exact ⟨i,by unfold t; rw [apply_eq_of_mem (isFunction_of_isFunc hff) hn]; exact hr'⟩
    rintro ⟨i,hi⟩
    exact ZFSet.mem_sUnion.mpr ⟨_,mem_ran.mpr
      ⟨_,(pair_mem_iff_eq_apply hff (zfNat_mem_omega i)).mpr rfl⟩,hi⟩
  have hxf : ZFSet.IsFunc J N x := by
    refine ⟨fun a ha ↦ ?_,fun j hj' ↦ ?_⟩
    · obtain ⟨i,hi⟩ := (hx a).mp ha
      exact subset_of_mem_finSubsetsIn (prod_mem hj hN) (ht.2.1 (htA i)) hi
    obtain ⟨n,hn,hn'⟩ := hes j hj'
    obtain ⟨i,rfl⟩ := mem_omega_iff.mp hn
    obtain ⟨a,_,hia⟩ := (hs i).2.1
    rw [apply_eq_of_mem (isFunction_of_isFunc hef) hn'] at hia
    refine ⟨a,(hx _).mpr ⟨i+1,hia⟩,fun b hb ↦ ?_⟩
    obtain ⟨k,hk⟩ := (hx _).mp hb
    obtain ⟨y,hy,hy'⟩ := hw _ (htA (max k (i+1)))
    exact (isFunction_of_isFunc ((mem_funsIn hj hN).mp hy).2).2 j b a
      (hy' (hm _ _ (le_max_left _ _) hk)) (hy' (hm _ _ (le_max_right _ _) hia))
  refine ⟨x,(mem_funsIn hj hN).mpr ⟨hxV,hxf⟩,fun n hn ↦ ?_,fun q hq ↦ ?_⟩
  · obtain ⟨i,rfl⟩ := mem_omega_iff.mp hn
    obtain ⟨m,hm,hl,b,_,hb,hb'⟩ := (hs i).2.2
    refine ⟨m,hm,hl,?_⟩
    rw [apply_eq_of_mem (isFunction_of_isFunc hxf) ((hx _).mpr ⟨i+1,hb'⟩)]
    exact hb
  obtain ⟨hqx,hqf⟩ := (mem_finSubsetsIn_iff hxV).mp hq
  choose l hl using fun a : {a | a ∈ q} ↦ (hx _).mp (hqx a.property)
  have := hqf.to_subtype
  obtain ⟨k,hk⟩ := (Set.finite_range l).bddAbove
  exact ⟨_,htA k,fun a ha ↦ hm _ _ (hk ⟨⟨a,ha⟩,rfl⟩) (hl ⟨a,ha⟩)⟩

private theorem decode (hi : I ∈ V) (hy : Y ∈ V) (hj : J ∈ V)
    (hjc : IsCountableIn V J) (hc : c ∈ funsIn V N J) (hcl : BiClosed V I Y J C)
    (hz : z ∈ funsIn V I Y) (hw : w ∈ funsIn V (addr (nodes V J) J) N)
    (h : Good V I Y J C c (nodes V J) z w) :
    ∀ g ∈ omegaFunsIn V, ∃ x ∈ funsIn V J N, ZFSet.pair z x ∈ C ∧ Esc c g x := by
  have hN : N ∈ V := omega_mem
  have hJN := prod_mem hj hN
  have ht := finSubsetsIn_mem hJN
  have hk := prod_mem ht (prod_mem hj (prod_mem hN hN))
  obtain ⟨hcV,hcf⟩ := (mem_funsIn hN hj).mp hc
  obtain ⟨hwV,hwf⟩ := (mem_funsIn hk hN).mp hw
  obtain ⟨hzV,hzf⟩ := (mem_funsIn hi hy).mp hz
  let A := ZFSet.sep (flag c w) (nodes V J)
  have ha : A ∈ V := sep_mem_of_definable (by unfold flag key; zfdef) ht
  have h0 := ZFSet.omega_zero.{u}
  have hJ := apply_mem_codomain hcf h0
  have hs : Tree J c (nodes V J) A := by
    refine ⟨ZFSet.mem_sep.mpr ⟨empty_mem_finSubsetsIn hJN,h.1⟩,ZFSet.sep_subset,fun t ht ↦ ?_⟩
    obtain ⟨ht,hf⟩ := ZFSet.mem_sep.mp ht
    obtain ⟨-,he,hl⟩ := h.2 t ht hf
    refine ⟨fun j hj' ↦ ?_,fun n hn ↦ ?_⟩
    · have hv := apply_mem_codomain hwf (key_mem ht hj' h0 one_mem)
      exact ⟨_,hv,ZFSet.mem_sep.mpr ⟨insert_mem_finSubsetsIn hJN
        (ZFSet.pair_mem_prod.mpr ⟨hj',hv⟩) ht,he j hj'⟩⟩
    have hm := apply_mem_codomain hwf (key_mem ht hJ (ZFSet.omega_succ hn) h0)
    refine ⟨_,hm,(hl _ hn).1,fun b hb ↦ ?_⟩
    have hv := apply_mem_codomain hwf
      (key_mem ht hJ (ZFSet.omega_succ hn) (ZFSet.omega_succ hb))
    obtain ⟨hb',hf'⟩ := (hl _ hn).2 b hb
    exact ⟨_,hv,hb',ZFSet.mem_sep.mpr ⟨insert_mem_finSubsetsIn hJN
      (ZFSet.pair_mem_prod.mpr ⟨apply_mem_codomain hcf hm,hv⟩) ht,hf'⟩⟩
  intro g hg
  have hp (t) (ht : t ∈ A) : ∃ x ∈ funsIn V J N, t ⊆ x := by
    obtain ⟨ht,hf⟩ := ZFSet.mem_sep.mp ht
    obtain ⟨-,-,x,hx,-,hs,-⟩ := (h.2 _ ht hf).1 _ (empty_mem_finSubsetsIn (prod_mem hi hy))
      (ZFSet.empty_subset _)
    exact ⟨x,hx,hs⟩
  obtain ⟨x,hx,he,hx'⟩ := branch hj hjc hc ha hs hp hg
  refine ⟨x,hx,?_,he⟩
  by_contra hn
  obtain ⟨p,hp,q,hq,hn'⟩ := hcl z hz x hx hn
  obtain ⟨t,ht,hqt⟩ := hx' q hq
  obtain ⟨ht,hf⟩ := ZFSet.mem_sep.mp ht
  obtain ⟨hp,hpf⟩ := (mem_finSubsetsIn_iff hzV).mp hp
  obtain ⟨z',hz',x',hx',hp',ht',hh⟩ := (h.2 _ ht hf).1 _
    (mem_finSubsetsIn_of_finite (prod_mem hi hy) hpf (hp.trans hzf.1)) hp
  exact hn' z' hz' x' hx' hp' (hqt.trans ht') hh

private theorem finite_agree {p : ZFSet.{u}} {R : ZFSet.{u} → ZFSet.{u} → Prop}
    (hk : K ∈ V) (hw : w ∈ funsIn V K N)
    (h : ∀ q ∈ finSubsetsIn V w, ∃ z' ∈ funsIn V I Y, ∃ w' ∈ funsIn V K N,
      p ⊆ z' ∧ q ⊆ w' ∧ R z' w')
    ⦃a b d e : ZFSet.{u}⦄ (ha : a ∈ K) (hb : b ∈ K) (hd : d ∈ K) (he : e ∈ K) :
    ∃ z' w', p ⊆ z' ∧ R z' w' ∧ apply w' a = apply w a ∧ apply w' b = apply w b ∧
      apply w' d = apply w d ∧ apply w' e = apply w e := by
  obtain ⟨hwV,hwf⟩ := (mem_funsIn hk omega_mem).mp hw
  have hp (i) (hi : i ∈ K) := (pair_mem_iff_eq_apply hwf hi (y := apply w i)).mpr rfl
  obtain ⟨z',-,w',hw',hp',hq,hr⟩ := h _ (insert_mem_finSubsetsIn hwV (hp _ ha)
    (insert_mem_finSubsetsIn hwV (hp _ hb) (insert_mem_finSubsetsIn hwV (hp _ hd)
      (singleton_mem_finSubsetsIn hwV (hp _ he)))))
  have hf := isFunction_of_isFunc ((mem_funsIn hk omega_mem).mp hw').2
  refine ⟨z',w',hp',hr,apply_eq_of_mem hf (hq ?_),apply_eq_of_mem hf (hq ?_),
    apply_eq_of_mem hf (hq ?_),apply_eq_of_mem hf (hq ?_)⟩ <;>
    simp only [ZFSet.mem_insert_iff,ZFSet.mem_singleton] <;> tauto

private theorem closed_code (hi : I ∈ V) (hy : Y ∈ V) (hj : J ∈ V)
    (hc : c ∈ funsIn V N J) {D : ZFSet.{u}}
    (hd : ∀ z ∈ funsIn V I Y, ∀ w ∈ funsIn V (addr (nodes V J) J) N,
      ZFSet.pair z w ∈ D ↔ Good V I Y J C c (nodes V J) z w) :
    BiClosed V I Y (addr (nodes V J) J) D := by
  have hN : N ∈ V := omega_mem
  have hJN := prod_mem hj hN
  have ht := finSubsetsIn_mem hJN
  have hk := prod_mem ht (prod_mem hj (prod_mem hN hN))
  have h0 := ZFSet.omega_zero.{u}
  have hcf := ((mem_funsIn hN hj).mp hc).2
  have hJ := apply_mem_codomain hcf h0
  intro z hz w hw hn
  have hzV := ((mem_funsIn hi hy).mp hz).1
  have hwf := ((mem_funsIn hk hN).mp hw).2
  by_contra! h
  have agree (p) (hp : p ∈ finSubsetsIn V z) :=
    finite_agree (R := Good V I Y J C c (nodes V J)) hk hw (p := p) fun q hq ↦ by
      obtain ⟨z',hz',w',hw',h1,h2,hh⟩ := h _ hp q hq
      exact ⟨z',hz',w',hw',h1,h2,(hd _ hz' _ hw').mp hh⟩
  have ag := agree _ (empty_mem_finSubsetsIn hzV)
  apply hn
  apply (hd z hz w hw).mpr
  constructor
  · have hkey := key_mem (empty_mem_finSubsetsIn hJN) hJ h0 h0
    obtain ⟨_,w',-,hh,he,-⟩ := ag hkey hkey hkey hkey
    exact he.symm.trans hh.1
  intro t ht' hflag
  have hkey := key_mem ht' hJ h0 h0
  refine ⟨fun p hp hpz ↦ ?_,fun j hj' ↦ ?_,fun n hn ↦ ?_⟩
  · have hp' := mem_finSubsetsIn_of_finite hzV
      (finite_of_mem_finSubsetsIn (prod_mem hi hy) hp) hpz
    obtain ⟨_,w',hpz',hh,he,-⟩ := agree p hp' hkey hkey hkey hkey
    exact (hh.2 _ ht' (he.trans hflag)).1 _ hp hpz'
  · have hjk := key_mem ht' hj' h0 one_mem
    have hr := insert_mem_finSubsetsIn hJN
      (ZFSet.pair_mem_prod.mpr ⟨hj',apply_mem_codomain hwf hjk⟩) ht'
    obtain ⟨_,w',-,hh,he,hv,hr',-⟩ := ag hkey hjk (key_mem hr hJ h0 h0) hkey
    have he' := (hh.2 _ ht' (he.trans hflag)).2.1 _ hj'
    rw [hv] at he'
    exact hr'.symm.trans he'
  have hl := key_mem ht' hJ (ZFSet.omega_succ hn) h0
  constructor
  · obtain ⟨_,w',-,hh,he,hl',-⟩ := ag hkey hl hkey hkey
    unfold level; rw [← hl']; exact ((hh.2 _ ht' (he.trans hflag)).2.2 n hn).1
  intro b hb
  have hb' := key_mem ht' hJ (ZFSet.omega_succ hn) (ZFSet.omega_succ hb)
  have hr := insert_mem_finSubsetsIn hJN (ZFSet.pair_mem_prod.mpr
    ⟨apply_mem_codomain hcf (apply_mem_codomain hwf hl),apply_mem_codomain hwf hb'⟩) ht'
  obtain ⟨_,w',-,hh,he,hl',hb'',hr'⟩ := ag hkey hl hb' (key_mem hr hJ h0 h0)
  have he' := ((hh.2 _ ht' (he.trans hflag)).2.2 n hn).2 b hb
  unfold level large at he'
  rw [hl',hb''] at he'
  exact ⟨he'.1,hr'.symm.trans he'.2⟩

end FanProjection

/-- The parameters for which the projection of a closed relation along a countable
sequence of coordinates is unbounded form another projection of a closed relation.
The code marks finite subgraphs and records choices of extensions and jumps. -/
theorem unbounded_projection (hi : I ∈ V) (hy : Y ∈ V) (hj : J ∈ V)
    (hjc : IsCountableIn V J) (hc : c ∈ funsIn V ZFSet.omega J) (hC : C ∈ V)
    (hcl : BiClosed V I Y J C) :
    ∃ J' ∈ V, IsCountableIn V J' ∧ ∃ C' ∈ V, BiClosed V I Y J' C' ∧
      ∀ z ∈ funsIn V I Y, (∃ x' ∈ funsIn V J' ZFSet.omega, ZFSet.pair z x' ∈ C') ↔
        ∀ g ∈ omegaFunsIn V, ∃ x ∈ funsIn V J ZFSet.omega, ZFSet.pair z x ∈ C ∧
          ∀ n ∈ ZFSet.omega, ∃ m ∈ ZFSet.omega, n ⊆ m ∧ apply g m ∈ apply x (apply c m) := by
  have hN : N ∈ V := omega_mem
  have ht := finSubsetsIn_mem (prod_mem hj hN)
  have htc := isCountableIn_finSubsetsIn (prod_mem hj hN)
    (isCountableIn_prod hj hN hjc isCountableIn_omega)
  let K := addr (nodes V J) J
  have hk : K ∈ V := prod_mem ht (prod_mem hj (prod_mem hN hN))
  have hkc : IsCountableIn V K := isCountableIn_prod ht (prod_mem hj (prod_mem hN hN)) htc
    (isCountableIn_prod hj (prod_mem hN hN) hjc
      (isCountableIn_prod hN hN isCountableIn_omega isCountableIn_omega))
  let R := FanProjection.Good V I Y J C c (nodes V J)
  let D := ZFSet.pairSep R (funsIn V I Y) (funsIn V K N)
  have hd : D ∈ V := pairSep_mem (good_def hi hy hj hC ((mem_funsIn hN hj).mp hc).1 ht)
    (funsIn_mem hi hy) (funsIn_mem hk hN)
  have hde (z) (hz : z ∈ funsIn V I Y) (w) (hw : w ∈ funsIn V K N) :
      ZFSet.pair z w ∈ D ↔ R z w := by
    refine ⟨fun h ↦ ?_,fun h ↦ ZFSet.mem_pairSep.mpr ⟨z,hz,w,hw,rfl,h⟩⟩
    obtain ⟨z',-,w',-,he,hh⟩ := ZFSet.mem_pairSep.mp h
    obtain ⟨rfl,rfl⟩ := ZFSet.pair_inj.mp he
    exact hh
  refine ⟨K,hk,hkc,D,hd,closed_code hi hy hj hc hde,fun z hz ↦ ⟨?_,?_⟩⟩
  · rintro ⟨w,hw,hh⟩
    exact decode hi hy hj hjc hc hcl hz hw ((hde z hz w hw).mp hh)
  intro hu
  obtain ⟨A,ha,ht',hh⟩ := fan_tree hj hjc hc ((mem_funsIn hi hy).mp hz).1 hC hu
  obtain ⟨w,hw,hg⟩ := encode hj hc hz ht ha ht' hh
  exact ⟨w,hw,(hde z hz w hw).mpr hg⟩

end TopologyByExample.OpenProblems.Resolved.TbeOp0006.MichaelZero
end

/-! ### A binary tree of finite approximations -/
namespace TopologyByExample.OpenProblems.Resolved.TbeOp0006.MichaelZero

open Forcing Forcing.TransitiveModel

variable {V : Set ZFSet.{u}} [TransitiveModel V]

open Forcing.PartitionForcing
namespace Jump

open Forcing.FarRelationRows (fst snd fst_pair snd_pair definable_fst definable_snd fst_mem snd_mem)

private abbrev N : ZFSet.{u} := ZFSet.omega

private structure Data (V : Set ZFSet.{u}) [TransitiveModel V] where
  J : ZFSet.{u}
  Y : ZFSet.{u}
  A : ZFSet.{u}
  c : ZFSet.{u}
  e : ZFSet.{u}
  jV : J ∈ V
  yV : Y ∈ V
  aV : A ∈ V
  cV : c ∈ V
  cf : ZFSet.IsFunc N J c
  eV : e ∈ V
  es : IsSurjection N J e
  ne : ∃ z ∈ funsIn V N Y, ∃ x ∈ funsIn V J N, ZFSet.pair z x ∈ A
  fin : ∀ n ∈ N, {y | ∃ z ∈ funsIn V N Y, ∃ x ∈ funsIn V J N, ZFSet.pair z x ∈ A ∧
    apply z n = y}.Finite
  fan : ∀ z ∈ funsIn V N Y, ∀ x ∈ funsIn V J N, ZFSet.pair z x ∈ A →
    ∀ p ∈ finSubsetsIn V z, ∀ q ∈ finSubsetsIn V x, ∀ n ∈ N,
      ∃ m ∈ N, n ⊆ m ∧ ∀ b ∈ N, ∃ z' ∈ funsIn V N Y, ∃ x' ∈ funsIn V J N,
        ZFSet.pair z' x' ∈ A ∧ p ⊆ z' ∧ q ⊆ x' ∧ b ∈ apply x' (apply c m)

variable {p q d x z t s i k n m b f g l r C S : ZFSet.{u}} (D : Data V)

private noncomputable abbrev P (t : ZFSet.{u}) := fst (snd t)
private noncomputable abbrev Q (t : ZFSet.{u}) := snd (snd t)
private noncomputable abbrev Z := funsIn V N D.Y
private noncomputable abbrev X := funsIn V D.J N

private theorem zV : Z D ∈ V := funsIn_mem omega_mem D.yV
private theorem xV : X D ∈ V := funsIn_mem D.jV omega_mem

private def High (p q d : ZFSet.{u}) : Prop :=
  ∀ b ∈ N, ∃ z ∈ Z D, ∃ x ∈ X D,
    ZFSet.pair z x ∈ D.A ∧ p ⊆ z ∧ q ⊆ x ∧ b ∈ apply x (apply D.c d)

private noncomputable def nodes :=
  ZFSet.sep (fun t ↦ High D (P t) (Q t) (fst t))
    (ZFSet.prod N (ZFSet.prod (finSubsetsIn V (ZFSet.prod N D.Y))
      (finSubsetsIn V (ZFSet.prod D.J N))))

private theorem nodes_mem : nodes D ∈ V := by
  have ha := D.aV
  have hc := D.cV
  have hz := zV D
  have hx := xV D
  refine sep_mem_of_definable ?_ (prod_mem omega_mem (prod_mem
    (finSubsetsIn_mem (prod_mem omega_mem D.yV)) (finSubsetsIn_mem (prod_mem D.jV omega_mem))))
  unfold High P Q
  zfdef [definable_fst (V := V), definable_snd (V := V)] <;>
    first | exact fun _ ↦ fst_mem | exact fun _ ↦ snd_mem

private theorem valid (ht : t ∈ nodes D) :
    fst t ∈ N ∧ {a | a ∈ P t}.Finite ∧ {a | a ∈ Q t}.Finite ∧ High D (P t) (Q t) (fst t) := by
  obtain ⟨ht,h⟩ := ZFSet.mem_sep.mp ht
  obtain ⟨d,hd,u,hu,rfl⟩ := ZFSet.mem_prod.mp ht
  obtain ⟨p,hp,q,hq,rfl⟩ := ZFSet.mem_prod.mp hu
  simp only [P,Q,fst_pair,snd_pair] at h ⊢
  exact ⟨hd,finite_of_mem_finSubsetsIn (prod_mem omega_mem D.yV) hp,
    finite_of_mem_finSubsetsIn (prod_mem D.jV omega_mem) hq,h⟩

private theorem make (hd : d ∈ N) (hp : {a | a ∈ p}.Finite) (hq : {a | a ∈ q}.Finite)
    (h : High D p q d) : ∃ t ∈ nodes D, P t = p ∧ Q t = q ∧ fst t = d := by
  obtain ⟨z,hz,x,hx,_,hpz,hqx,_⟩ := h _ ZFSet.omega_zero
  refine ⟨ZFSet.pair d (ZFSet.pair p q), ZFSet.mem_sep.mpr
    ⟨ZFSet.pair_mem_prod.mpr ⟨hd,ZFSet.pair_mem_prod.mpr ⟨?_,?_⟩⟩,?_⟩,?_⟩
  · exact mem_finSubsetsIn_of_finite (prod_mem omega_mem D.yV) hp
      (hpz.trans ((mem_funsIn omega_mem D.yV).mp hz).2.1)
  · exact mem_finSubsetsIn_of_finite (prod_mem D.jV omega_mem) hq
      (hqx.trans ((mem_funsIn D.jV omega_mem).mp hx).2.1)
  · simpa only [P,Q,fst_pair,snd_pair] using h
  · simp only [P,Q,fst_pair,snd_pair,and_self]

private theorem start : ∃ t ∈ nodes D, t = t := by
  obtain ⟨z,hz,x,hx,h⟩ := D.ne
  obtain ⟨d,hd,_,hh⟩ := D.fan z hz x hx h
    _ (empty_mem_finSubsetsIn (trans (zV D) hz)) _ (empty_mem_finSubsetsIn (trans (xV D) hx))
    _ ZFSet.omega_zero
  have hf : {a | a ∈ (∅ : ZFSet.{u})}.Finite := Set.finite_empty.subset
    fun a h ↦ (ZFSet.notMem_empty a h).elim
  obtain ⟨t,ht,-⟩ := make D hd hf hf hh
  exact ⟨_,ht,rfl⟩

private theorem pigeon (T : Set ZFSet.{u}) (hf : T.Finite)
    (R : ZFSet.{u} → ZFSet.{u} → Prop)
    (hr : ∀ y a b, a ∈ N → a ⊆ b → R y b → R y a)
    (he : ∀ b ∈ N, ∃ y ∈ T, R y b) : ∃ y ∈ T, ∀ b ∈ N, R y b := by
  induction T, hf using Set.Finite.induction_on with
  | empty =>
    obtain ⟨y,hy,-⟩ := he _ ZFSet.omega_zero
    exact hy.elim
  | @insert y T _ _ ih =>
    by_cases h : ∀ b ∈ N, R y b
    · exact ⟨y,.inl rfl,h⟩
    obtain ⟨b,hb0⟩ := not_forall.mp h
    obtain ⟨hb,hn⟩ := Classical.not_imp.mp hb0
    obtain ⟨z,hz,ha⟩ := ih (fun a ha ↦ by
      obtain ⟨z,hz,hrz⟩ := he _ (union_mem_of_isOrdinal isOrdinal_omega ha hb)
      rcases Set.mem_insert_iff.mp hz with rfl | hz
      · exact (hn (hr _ _ _ hb (fun _ h ↦ ZFSet.mem_union.mpr (.inr h)) hrz)).elim
      exact ⟨z,hz,hr _ _ _ ha (fun _ h ↦ ZFSet.mem_union.mpr (.inl h)) hrz⟩)
    exact ⟨z,.inr hz,ha⟩

private theorem add_color (hd : d ∈ N) (hh : High D p q d) (hn : n ∈ N) :
    ∃ y, High D (insert (ZFSet.pair n y) p) q d := by
  let R (y b : ZFSet.{u}) := ∃ z ∈ Z D, ∃ x ∈ X D, ZFSet.pair z x ∈ D.A ∧
    insert (ZFSet.pair n y) p ⊆ z ∧ q ⊆ x ∧ b ∈ apply x (apply D.c d)
  obtain ⟨y,_,hy⟩ := pigeon _ (D.fin n hn) R (fun y a b han hab h ↦ by
    obtain ⟨z,hz,x,hx,ha,hp,hq,h⟩ := h
    have hu := apply_mem_codomain ((mem_funsIn D.jV omega_mem).mp hx).2
      (apply_mem_codomain D.cf hd)
    exact ⟨z,hz,x,hx,ha,hp,hq,(isOrdinal_omega.mem han).mem_of_subset_of_mem
      (isOrdinal_omega.mem hu) hab h⟩) (fun b hb ↦ by
      obtain ⟨z,hz,x,hx,ha,hp,hq,h⟩ := hh b hb
      exact ⟨_,⟨z,hz,x,hx,ha,rfl⟩,z,hz,x,hx,ha,
        fun _ hv ↦ (ZFSet.mem_insert_iff.mp hv).elim
          (fun he ↦ he.symm ▸ (pair_mem_iff_eq_apply
            ((mem_funsIn omega_mem D.yV).mp hz).2 hn).mpr rfl) (fun h ↦ hp h),hq,h⟩)
  exact ⟨y,hy⟩

private theorem left (ht : t ∈ nodes D) (hm : m ∈ N) :
    ∃ s ∈ nodes D, P t ⊆ P s ∧ Q t ⊆ Q s ∧ fst s = fst t ∧ m ⊆ dom (P s) := by
  obtain ⟨m,rfl⟩ := mem_omega_iff.mp hm
  induction m with
  | zero => exact ⟨_,ht,subset_rfl,subset_rfl,rfl,ZFSet.empty_subset _⟩
  | succ m ih =>
    obtain ⟨s,hs,hp,hq,hd,hm⟩ := ih (zfNat_mem_omega m)
    obtain ⟨hd',hp',hq',hh⟩ := valid D hs
    obtain ⟨y,hy⟩ := add_color D hd' hh (zfNat_mem_omega m)
    obtain ⟨u,hu,hpu,hqu,hdu⟩ := make D hd'
      (p := insert (ZFSet.pair (zfNat m) y) (P s))
      ((hp'.insert _).subset fun _ hv ↦ ZFSet.mem_insert_iff.mp hv) hq' hy
    refine ⟨u,hu,?_,hqu.symm ▸ hq,hdu.trans hd,?_⟩
    · rw [hpu]
      exact fun _ h ↦ ZFSet.mem_insert_of_mem _ (hp h)
    rw [hpu]
    intro a ha
    rcases ZFSet.mem_insert_iff.mp ha with rfl | ha
    · exact mem_dom.mpr ⟨_,ZFSet.mem_insert _ _⟩
    obtain ⟨b,hb⟩ := mem_dom.mp (hm ha)
    exact mem_dom.mpr ⟨_,ZFSet.mem_insert_of_mem _ hb⟩

private theorem right (ht : t ∈ nodes D) (hk : k ∈ N) :
    ∃ s ∈ nodes D, P t ⊆ P s ∧ Q t ⊆ Q s ∧ k ⊆ fst s ∧
      (∀ i ∈ k, apply D.e i ∈ dom (Q s)) ∧
      ∃ y ∈ N, ZFSet.pair (apply D.c (fst t)) y ∈ Q s ∧ k ∈ y := by
  obtain ⟨hd,hp,hq,hh⟩ := valid D ht
  obtain ⟨z,hz,x,hx,ha,hpz,hqx,hk'⟩ := hh k hk
  have hxV := trans (xV D) hx
  have hf := ((mem_funsIn D.jV omega_mem).mp hx).2
  let a := apply D.c (fst t)
  have haj : a ∈ D.J := apply_mem_codomain D.cf hd
  let T := (fun i ↦ ZFSet.pair (apply D.e i) (apply x (apply D.e i))) '' {i | i ∈ k}
  obtain ⟨r,hr,hr'⟩ := exists_mem_finSubsetsIn hxV
    (show T.Finite from (finite_of_mem_omega hk).image _) (by
      rintro _ ⟨i,hi,rfl⟩
      exact (pair_mem_iff_eq_apply hf
        (apply_mem_codomain D.es.1 (isOrdinal_omega.isTransitive _ hk hi))).mpr rfl)
  have hu := insert_mem_finSubsetsIn hxV ((pair_mem_iff_eq_apply hf haj).mpr rfl)
    (union_mem_finSubsetsIn hxV (mem_finSubsetsIn_of_finite hxV hq hqx) hr)
  obtain ⟨d,hd,hkd,hh⟩ := D.fan z hz x hx ha _
    (mem_finSubsetsIn_of_finite (trans (zV D) hz) hp hpz) _ hu k hk
  obtain ⟨s,hs,hps,hqs,hds⟩ := make D hd hp (finite_of_mem_finSubsetsIn hxV hu) hh
  refine ⟨_,hs,?_,?_,?_,?_,?_⟩
  · rw [hps]
  · rw [hqs]
    exact fun _ h ↦ ZFSet.mem_insert_of_mem _ (ZFSet.mem_union.mpr (.inl h))
  · rw [hds]; exact hkd
  · rw [hqs]
    exact fun i hi ↦ mem_dom.mpr ⟨_,ZFSet.mem_insert_of_mem _
      (ZFSet.mem_union.mpr (.inr ((hr' _).mpr ⟨i,hi,rfl⟩)))⟩
  rw [hqs]
  exact ⟨_,apply_mem_codomain hf haj,ZFSet.mem_insert _ _,hk'⟩

private noncomputable abbrev nextAt (l k t : ZFSet.{u}) := apply l (ZFSet.pair k t)

private structure Tree (γ δ : ZFSet.{u}) where
  l : ZFSet.{u}
  r : ZFSet.{u}
  f : ZFSet.{u}
  root : ZFSet.{u}
  lV : l ∈ V
  rV : r ∈ V
  fV : f ∈ V
  at_zero : apply f ∅ = {root}
  in_nodes : ∀ k ∈ N, apply f k ⊆ nodes D
  level : ∀ k ∈ N, ∀ s ∈ nodes D, s ∈ apply f (insert k k) ↔
    ∃ t ∈ apply f k, s = nextAt l k t ∨ s = nextAt r k t
  wait : ∀ k ∈ N, ∀ t ∈ nodes D,
    nextAt l k t ∈ nodes D ∧ P t ⊆ P (nextAt l k t) ∧ Q t ⊆ Q (nextAt l k t) ∧
      fst (nextAt l k t) = fst t ∧
      ∀ n ∈ N, n ⊆ k ∨ apply γ n ∈ apply δ k → n ∈ dom (P (nextAt l k t))
  jump : ∀ k ∈ N, ∀ t ∈ nodes D,
    nextAt r k t ∈ nodes D ∧ P (nextAt l k t) ⊆ P (nextAt r k t) ∧
      Q (nextAt l k t) ⊆ Q (nextAt r k t) ∧ insert k k ⊆ fst (nextAt r k t) ∧
      (∀ i ∈ insert k k, apply D.e i ∈ dom (Q (nextAt r k t))) ∧
      ∃ y ∈ N, ZFSet.pair (apply D.c (fst t)) y ∈ Q (nextAt r k t) ∧ insert k k ∈ y

variable {γ δ : ZFSet.{u}} {w : ℕ → ℕ}

private theorem build (hw : Width V w γ) (hg : Grows w)
    (hd : Width V (fun n ↦ 2 ^ (n + 1)) δ) : Nonempty (Tree D γ δ) := by
  have hn := nodes_mem D
  have hγ := hw.mem
  have hδ := hd.mem
  have he := D.eV
  have hc := D.cV
  obtain ⟨l,hl,hlf,hl'⟩ := exists_selector_of_definable (prod_mem omega_mem hn) hn
    (P := fun p s ↦ ∀ k ∈ N, ∀ t ∈ nodes D, p = ZFSet.pair k t →
      P t ⊆ P s ∧ Q t ⊆ Q s ∧ fst s = fst t ∧
      ∀ n ∈ N, n ⊆ k ∨ apply γ n ∈ apply δ k → n ∈ dom (P s))
    (by unfold P Q; zfdef [definable_fst (V := V), definable_snd (V := V)] <;>
      first | exact fun _ ↦ fst_mem | exact fun _ ↦ snd_mem) fun p hp ↦ by
      obtain ⟨k,hk,t,ht,rfl⟩ := ZFSet.mem_prod.mp hp
      obtain ⟨k,rfl⟩ := mem_omega_iff.mp hk
      obtain ⟨m,hm⟩ := hg (2 ^ (k+1))
      obtain ⟨s,hs,hp,hq,hd',hm'⟩ := left D ht (zfNat_mem_omega (m+k+1))
      refine ⟨_,hs,fun i _ u _ he ↦ ?_⟩
      obtain ⟨rfl,rfl⟩ := ZFSet.pair_inj.mp he
      refine ⟨hp,hq,hd',fun n hn h ↦ hm' ?_⟩
      obtain ⟨n,rfl⟩ := mem_omega_iff.mp hn
      rw [zfNat_subset_iff,hw.apply_eq,hd.apply_eq,zfNat_mem_iff] at h
      rw [zfNat_mem_iff]
      by_contra! h'
      have := hm n (by omega)
      omega
  obtain ⟨r,hr,hrf,hr'⟩ := exists_selector_of_definable (prod_mem omega_mem hn) hn
    (P := fun p s ↦ ∀ k ∈ N, ∀ t ∈ nodes D, p = ZFSet.pair k t →
      P (apply l p) ⊆ P s ∧ Q (apply l p) ⊆ Q s ∧ insert k k ⊆ fst s ∧
      (∀ i ∈ insert k k, apply D.e i ∈ dom (Q s)) ∧
      ∃ y ∈ N, ZFSet.pair (apply D.c (fst t)) y ∈ Q s ∧ insert k k ∈ y)
    (by unfold P Q; zfdef [definable_fst (V := V), definable_snd (V := V)] <;>
      first | exact fun _ ↦ fst_mem | exact fun _ ↦ snd_mem) fun p hp ↦ by
      obtain ⟨k,hk,t,ht,rfl⟩ := ZFSet.mem_prod.mp hp
      obtain ⟨s,hs,h⟩ := right D (apply_mem_codomain hlf hp) (ZFSet.omega_succ hk)
      rw [(hl' _ hp _ hk _ ht rfl).2.2.1] at h
      refine ⟨_,hs,fun i _ u _ he ↦ ?_⟩
      obtain ⟨rfl,rfl⟩ := ZFSet.pair_inj.mp he
      exact h
  obtain ⟨t,ht,-⟩ := start D
  have hP := powersetIn_mem hn
  have h0 : ({t} : ZFSet.{u}) ∈ powersetIn V (nodes D) :=
    (mem_powersetIn hn).mpr ⟨singleton_mem (trans hn ht),fun _ h ↦ ZFSet.mem_singleton.mp h ▸ ht⟩
  let R (k U s : ZFSet.{u}) := ∃ t ∈ U, s = nextAt l k t ∨ s = nextAt r k t
  obtain ⟨f,hf,hff,h0',hf'⟩ := exists_sequence_of_definable hP h0
    (R := fun k U W ↦ ∀ s ∈ nodes D, s ∈ W ↔ R k U s)
    (by unfold R nextAt; zfdef) fun k hk U hU ↦ by
      have hkV := trans (omega_mem (M := V)) hk
      have hUV := trans hP hU
      refine ⟨ZFSet.sep (R k U) (nodes D),
        (mem_powersetIn hn).mpr ⟨sep_mem_of_definable (by unfold R nextAt; zfdef) hn,
          ZFSet.sep_subset⟩,fun s hs ↦ ?_⟩
      exact ZFSet.mem_sep.trans (and_iff_right hs)
  exact ⟨⟨l,r,f,t,hl,hr,hf,h0',fun _ hk ↦
    ((mem_powersetIn hn).mp (apply_mem_codomain hff hk)).2,hf',
    fun _ hk _ ht ↦ ⟨apply_mem_codomain hlf (ZFSet.pair_mem_prod.mpr ⟨hk,ht⟩),
      hl' _ (ZFSet.pair_mem_prod.mpr ⟨hk,ht⟩) _ hk _ ht rfl⟩,
    fun _ hk _ ht ↦ ⟨apply_mem_codomain hrf (ZFSet.pair_mem_prod.mpr ⟨hk,ht⟩),
      hr' _ (ZFSet.pair_mem_prod.mpr ⟨hk,ht⟩) _ hk _ ht rfl⟩⟩⟩

variable {D} (T : Tree D γ δ)

private theorem Tree.bound (k : ℕ) : size (apply T.f (zfNat k)) ≤ (↑(2 ^ k : ℕ)) := by
  induction k with
  | zero =>
    change size (apply T.f ∅) ≤ _
    rw [T.at_zero]
    simp [size]
  | succ k ih =>
    let A := {t | t ∈ apply T.f (zfNat k)}
    have hu : {s | s ∈ apply T.f (zfNat (k+1))} ⊆
        (nextAt T.l (zfNat k) '' A) ∪ (nextAt T.r (zfNat k) '' A) := by
      intro s hs
      obtain ⟨t,ht,h⟩ := (T.level _ (zfNat_mem_omega k) _
        (T.in_nodes _ (zfNat_mem_omega (k+1)) hs)).mp hs
      exact h.elim (fun h ↦ .inl ⟨_,ht,h.symm⟩) (fun h ↦ .inr ⟨_,ht,h.symm⟩)
    rw [pow_succ,mul_two,Nat.cast_add]
    exact (Set.encard_le_encard hu).trans ((Set.encard_union_le _ _).trans
      (add_le_add ((Set.encard_image_le _ _).trans ih) ((Set.encard_image_le _ _).trans ih)))

private theorem Tree.cap :
    ∃ q ∈ omegaFunsIn V, ∀ i ∈ N, ∀ t ∈ apply T.f i, fst t ∈ apply q i := by
  have hf := T.fV
  obtain ⟨q,hq,hqf,hq'⟩ := exists_selector_of_definable (M := V) omega_mem omega_mem
    (P := fun i j ↦ ∀ t ∈ apply T.f i, fst t ∈ j)
    (by zfdef [definable_fst (V := V)]; exact fun _ ↦ fst_mem) fun i hi ↦ by
      obtain ⟨k,rfl⟩ := mem_omega_iff.mp hi
      have hfin := Set.encard_ne_top_iff.mp (ne_top_of_le_ne_top (by simp) (T.bound k))
      obtain ⟨j,hj,h⟩ := exists_omega_bound_finite (hfin.image fst) (by
        rintro _ ⟨t,ht,rfl⟩
        exact (valid D (T.in_nodes _ hi ht)).1)
      exact ⟨_,hj,fun t ht ↦ h _ ⟨_,ht,rfl⟩⟩
  exact ⟨_,mem_omegaFunsIn.mpr ⟨hq,hqf⟩,hq'⟩

private def Allowed (z : ZFSet.{u}) : Prop :=
  ∀ i ∈ N, ∀ n ∈ N, apply γ n ∈ apply δ i →
    ∃ t ∈ apply T.f i, apply (P (nextAt T.l i t)) n = apply z n

private theorem Tree.limitWidth (hw : Width V w γ) (hp : ∀ n, 1 ≤ w n)
    (hd : Width V (fun n ↦ 2 ^ (n + 1)) δ) :
    ∃ S, Slim V D.Y w S ∧ ∀ z ∈ Z D, Allowed T z → z ⊆ S := by
  have hf := T.fV
  have hl := T.lV
  have hγ := hw.mem
  have hδ := hd.mem
  let R (n y : ZFSet.{u}) := ∀ i ∈ N, apply γ n ∈ apply δ i →
    ∃ t ∈ apply T.f i, apply (P (nextAt T.l i t)) n = y
  let S := ZFSet.pairSep R N D.Y
  have hs : S ∈ V := by
    refine pairSep_mem ?_ omega_mem D.yV
    unfold R P nextAt
    zfdef [definable_fst (V := V),definable_snd (V := V)] <;>
      first | exact fun _ ↦ fst_mem | exact fun _ ↦ snd_mem
  refine ⟨S,⟨hs,?_,fun n ↦ ?_⟩,fun z hz ha t ht ↦ ?_⟩
  · intro t ht
    obtain ⟨n,hn,y,hy,rfl,-⟩ := ZFSet.mem_pairSep.mp ht
    exact ZFSet.pair_mem_prod.mpr ⟨hn,hy⟩
  · let k := Nat.log 2 (w n)
    have hk : 2 ^ k ≤ w n := Nat.pow_log_le_self 2 (by have := hp n; omega)
    let a (t) := apply (P (nextAt T.l (zfNat k) t)) (zfNat n)
    have hs' : slice S n ⊆ a '' {t | t ∈ apply T.f (zfNat k)} := by
      intro y hy
      obtain ⟨m,_,b,_,he,h⟩ := ZFSet.mem_pairSep.mp hy
      obtain ⟨rfl,rfl⟩ := ZFSet.pair_inj.mp he
      exact h _ (zfNat_mem_omega k) (by
        rw [hw.apply_eq,hd.apply_eq,zfNat_mem_iff]
        exact Nat.lt_pow_succ_log_self (by decide : 1 < 2) (w n))
    exact (Set.encard_le_encard hs').trans ((Set.encard_image_le _ _).trans
      ((T.bound k).trans (Nat.cast_le.mpr hk)))
  have hzf := ((mem_funsIn omega_mem D.yV).mp hz).2
  obtain ⟨n,hn,y,hy,rfl⟩ := ZFSet.mem_prod.mp (hzf.1 ht)
  refine ZFSet.mem_pairSep.mpr ⟨n,hn,y,hy,rfl,fun i hi h ↦ ?_⟩
  rw [← apply_eq_of_mem (isFunction_of_isFunc hzf) ht]
  exact ha i hi n hn h

private theorem unionGraph {I Y : ZFSet.{u}} (hi : I ∈ V) (hy : Y ∈ V)
    (R : ZFSet.{u} → ZFSet.{u}) (hdef : Definable2 V (fun i t ↦ t ∈ R i))
    (hs : ∀ i ∈ N, ∃ x, ZFSet.IsFunc I Y x ∧ R i ⊆ x)
    (hm : ∀ i : ℕ, R (zfNat i) ⊆ R (zfNat (i+1)))
    (hd : ∀ a ∈ I, ∃ i ∈ N, a ∈ dom (R i)) :
    ∃ x ∈ funsIn V I Y, (∀ i ∈ N, R i ⊆ x) ∧
      ∀ p ∈ finSubsetsIn V x, ∃ k : ℕ, ∀ i ≥ k, p ⊆ R (zfNat i) := by
  let x := ZFSet.sep (fun t ↦ ∃ i ∈ N, t ∈ R i) (ZFSet.prod I Y)
  have hx : x ∈ V := sep_mem_of_definable (by zfdef [hdef]) (prod_mem hi hy)
  have hmono {i j : ℕ} (h : i ≤ j) : R (zfNat i) ⊆ R (zfNat j) := by
    induction h with
    | refl => exact subset_rfl
    | step _ ih => exact ih.trans (hm _)
  have hsub (i) (hi : i ∈ N) : R i ⊆ x := by
    obtain ⟨_,hf,h⟩ := hs i hi
    exact fun _ hu ↦ ZFSet.mem_sep.mpr ⟨hf.1 (h hu),_,hi,hu⟩
  have hf : ZFSet.IsFunc I Y x := by
    refine ⟨ZFSet.sep_subset,fun a ha ↦ ?_⟩
    obtain ⟨i,hi,hi'⟩ := hd a ha
    obtain ⟨b,hb⟩ := mem_dom.mp hi'
    refine ⟨_,hsub _ hi hb,fun y h ↦ ?_⟩
    obtain ⟨_,j,hj,hj'⟩ := ZFSet.mem_sep.mp h
    obtain ⟨i,rfl⟩ := mem_omega_iff.mp hi
    obtain ⟨j,rfl⟩ := mem_omega_iff.mp hj
    obtain ⟨z,hz,h⟩ := hs _ (zfNat_mem_omega (max i j))
    exact (apply_eq_of_mem (isFunction_of_isFunc hz) (h (hmono (le_max_right i j) hj'))).symm.trans
      (apply_eq_of_mem (isFunction_of_isFunc hz) (h (hmono (le_max_left i j) hb)))
  refine ⟨_,(mem_funsIn hi hy).mpr ⟨hx,hf⟩,hsub,fun p hp ↦ ?_⟩
  have aux (S : Set ZFSet.{u}) (hS : S.Finite) (h : ∀ a ∈ S, a ∈ x) :
      ∃ k : ℕ, ∀ i ≥ k, ∀ a ∈ S, a ∈ R (zfNat i) := by
    induction S,hS using Set.Finite.induction_on with
    | empty => exact ⟨0,by simp⟩
    | @insert a S _ _ ih =>
      obtain ⟨k,hk⟩ := ih (fun b hb ↦ h b (.inr hb))
      obtain ⟨_,j,hj,hj'⟩ := ZFSet.mem_sep.mp (h _ (.inl rfl))
      obtain ⟨j,rfl⟩ := mem_omega_iff.mp hj
      refine ⟨max j k,fun i hi b hb ↦ ?_⟩
      rcases Set.mem_insert_iff.mp hb with rfl | hb
      · exact hmono ((le_max_left j k).trans hi) hj'
      exact hk _ ((le_max_right j k).trans hi) _ hb
  obtain ⟨k,hk⟩ := aux _ (finite_of_mem_finSubsetsIn hx hp)
    fun _ h ↦ subset_of_mem_finSubsetsIn hx hp h
  exact ⟨k,fun i hi _ h ↦ hk i hi _ h⟩

private theorem Tree.branch (hcl : BiClosed V N D.Y D.J C) (hAC : D.A ⊆ C)
    {R : ZFSet.{u} → ZFSet.{u} → Prop} (hr : Definable2 V R)
    (hfreq : ∀ d ∈ N, ∀ n : ℕ, ∃ i ≥ n, R (zfNat i) d) :
    ∃ z ∈ Z D, ∃ x ∈ X D, ZFSet.pair z x ∈ C ∧ Allowed T z ∧
      ∃ a : ℕ → ZFSet.{u}, (∀ k, a k ∈ apply T.f (zfNat k)) ∧
      (∀ n : ℕ, ∃ k ≥ n, R (zfNat k) (fst (a k))) ∧
      (∀ k, ¬ R (zfNat k) (fst (a k)) → fst (a (k+1)) = fst (a k)) ∧
      ∀ k, R (zfNat k) (fst (a k)) →
        zfNat (k+1) ⊆ fst (a (k+1)) ∧ zfNat (k+1) ∈ apply x (apply D.c (fst (a k))) := by
  have hrV := T.rV
  have hlV := T.lV
  have hroot : T.root ∈ nodes D := T.in_nodes _ ZFSet.omega_zero (by
    rw [T.at_zero]; exact ZFSet.mem_singleton.mpr rfl)
  obtain ⟨g,hg,hgf,h0,hg'⟩ := exists_sequence_of_definable (nodes_mem D) hroot
    (R := fun k t s ↦ (R k (fst t) → s = nextAt T.r k t) ∧
      (¬ R k (fst t) → s = nextAt T.l k t))
    (by unfold nextAt; zfdef [hr,definable_fst (V := V)] <;> exact fun _ ↦ fst_mem)
      fun k hk t ht ↦ by
        by_cases h : R k (fst t)
        · exact ⟨_,(T.jump k hk t ht).1,fun _ ↦ rfl,fun hn ↦ (hn h).elim⟩
        exact ⟨_,(T.wait k hk t ht).1,fun hn ↦ (h hn).elim,fun _ ↦ rfl⟩
  let a (k : ℕ) := apply g (zfNat k)
  have ha (k : ℕ) : a k ∈ nodes D := apply_mem_codomain hgf (zfNat_mem_omega k)
  have hlev (k : ℕ) : a k ∈ apply T.f (zfNat k) := by
    induction k with
    | zero =>
      change apply g ∅ ∈ apply T.f ∅
      rw [T.at_zero,h0]
      exact ZFSet.mem_singleton.mpr rfl
    | succ k ih =>
      refine (T.level _ (zfNat_mem_omega k) _ (ha _)).mpr ⟨_,ih,?_⟩
      exact (Classical.em (R (zfNat k) (fst (a k)))).elim
        (fun h ↦ .inr ((hg' _ (zfNat_mem_omega k)).1 h))
        (fun h ↦ .inl ((hg' _ (zfNat_mem_omega k)).2 h))
  have hwait (k : ℕ) (h : ¬ R (zfNat k) (fst (a k))) : fst (a (k+1)) = fst (a k) :=
    (congrArg fst ((hg' _ (zfNat_mem_omega k)).2 h)).trans
      (T.wait _ (zfNat_mem_omega k) _ (ha k)).2.2.2.1
  have hmany (n : ℕ) : ∃ k ≥ n, R (zfNat k) (fst (a k)) := by
    by_contra! h
    have he (k : ℕ) (hk : n ≤ k) : fst (a k) = fst (a n) := by
      induction hk with
      | refl => rfl
      | @step k hk ih => exact (hwait k (h k hk)).trans ih
    obtain ⟨i,hi,hr'⟩ := hfreq _ (valid D (ha n)).1 n
    exact h i hi ((he i hi).symm ▸ hr')
  have hext (k : ℕ) : P (nextAt T.l (zfNat k) (a k)) ⊆ P (a (k+1)) ∧
      Q (nextAt T.l (zfNat k) (a k)) ⊆ Q (a (k+1)) := by
    by_cases h : R (zfNat k) (fst (a k))
    · have he : a (k+1) = nextAt T.r (zfNat k) (a k) := (hg' _ (zfNat_mem_omega k)).1 h
      rw [he]
      have hh := T.jump _ (zfNat_mem_omega k) _ (ha k)
      exact ⟨hh.2.1,hh.2.2.1⟩
    have he : a (k+1) = nextAt T.l (zfNat k) (a k) := (hg' _ (zfNat_mem_omega k)).2 h
    rw [he]
    exact ⟨subset_rfl,subset_rfl⟩
  obtain ⟨z,hz,hpz,hpz'⟩ := unionGraph omega_mem D.yV (fun i ↦ P (apply g i))
    (by unfold P; zfdef [definable_fst (V := V),definable_snd (V := V)] <;>
      first | exact fun _ ↦ fst_mem | exact fun _ ↦ snd_mem)
    (fun i hi ↦ by
      obtain ⟨z,hz,_,_,_,h,-⟩ := (valid D (apply_mem_codomain hgf hi)).2.2.2 _ ZFSet.omega_zero
      exact ⟨z,((mem_funsIn omega_mem D.yV).mp hz).2,h⟩)
    (fun k ↦ (T.wait _ (zfNat_mem_omega k) _ (ha k)).2.1.trans (hext k).1)
    (fun i hi ↦ by
      obtain ⟨i,rfl⟩ := mem_omega_iff.mp hi
      obtain ⟨y,hy⟩ := mem_dom.mp ((T.wait _ hi _ (ha i)).2.2.2.2 _ hi (.inl subset_rfl))
      exact ⟨_,zfNat_mem_omega (i+1),mem_dom.mpr ⟨_,(hext i).1 hy⟩⟩)
  obtain ⟨x,hx,hqx,hqx'⟩ := unionGraph D.jV omega_mem (fun i ↦ Q (apply g i))
    (by unfold Q; zfdef [definable_snd (V := V)] <;> exact fun _ ↦ snd_mem)
    (fun i hi ↦ by
      obtain ⟨_,_,x,hx,_,_,h,-⟩ := (valid D (apply_mem_codomain hgf hi)).2.2.2 _ ZFSet.omega_zero
      exact ⟨x,((mem_funsIn D.jV omega_mem).mp hx).2,h⟩)
    (fun k ↦ (T.wait _ (zfNat_mem_omega k) _ (ha k)).2.2.1.trans (hext k).2)
    (fun j hj ↦ by
      obtain ⟨i,hi,he⟩ := D.es.2 j hj
      obtain ⟨i,rfl⟩ := mem_omega_iff.mp hi
      obtain ⟨k,hk,h⟩ := hmany i
      refine ⟨_,zfNat_mem_omega (k+1),?_⟩
      change j ∈ dom (Q (a (k+1)))
      have he' : a (k+1) = nextAt T.r (zfNat k) (a k) := (hg' _ (zfNat_mem_omega k)).1 h
      rw [he',← apply_eq_of_mem (isFunction_of_isFunc D.es.1) he]
      exact (T.jump _ (zfNat_mem_omega k) _ (ha k)).2.2.2.2.1 _
        (zfNat_mem_iff.mpr (Nat.lt_succ_of_le hk)))
  refine ⟨_,hz,_,hx,?_,?_,a,hlev,hmany,hwait,fun k h ↦ ?_⟩
  · by_contra hn
    obtain ⟨p,hp,q,hq,h⟩ := hcl z hz x hx hn
    obtain ⟨i,hi⟩ := hpz' p hp
    obtain ⟨j,hj⟩ := hqx' q hq
    obtain ⟨v,hv,y,hy,ha',hp',hq',_⟩ := (valid D (ha (max i j))).2.2.2 _ ZFSet.omega_zero
    exact h v hv y hy ((hi _ (le_max_left i j)).trans hp')
      ((hj _ (le_max_right i j)).trans hq') (hAC ha')
  · intro i hi n hn h
    obtain ⟨i,rfl⟩ := mem_omega_iff.mp hi
    obtain ⟨y,hy⟩ := mem_dom.mp ((T.wait _ hi _ (ha i)).2.2.2.2 n hn (.inr h))
    have hs := (hext i).1.trans (hpz _ (zfNat_mem_omega (i+1)))
    have hzf := isFunction_of_isFunc ((mem_funsIn omega_mem D.yV).mp hz).2
    have hpf : IsFunction (P (nextAt T.l (zfNat i) (a i))) :=
      ⟨fun _ hu ↦ hzf.1 _ (hs hu), fun _ _ _ h1 h2 ↦ hzf.2 _ _ _ (hs h1) (hs h2)⟩
    exact ⟨_,hlev i,(apply_eq_of_mem hpf hy).trans (apply_eq_of_mem hzf (hs hy)).symm⟩
  have he : a (k+1) = nextAt T.r (zfNat k) (a k) := (hg' _ (zfNat_mem_omega k)).1 h
  obtain ⟨hd,_,y,_,hy,hk⟩ := (T.jump _ (zfNat_mem_omega k) _ (ha k)).2.2.2
  rw [he]
  have hs : Q (a (k+1)) ⊆ x := hqx _ (zfNat_mem_omega (k+1))
  rw [he] at hs
  rw [apply_eq_of_mem (isFunction_of_isFunc ((mem_funsIn D.jV omega_mem).mp hx).2) (hs hy)]
  exact ⟨hd,hk⟩


open Forcing.FarRelationRows (fst)

private theorem data_exists {J c Y C : ZFSet.{u}} (hj : J ∈ V) (hjc : IsCountableIn V J)
    (hc : c ∈ funsIn V ZFSet.omega J) (hy : Y ∈ V) (hC : C ∈ V)
    (hu : ∀ g ∈ omegaFunsIn V, ∃ z ∈ funsIn V ZFSet.omega Y, ∃ x ∈ funsIn V J ZFSet.omega,
      ZFSet.pair z x ∈ C ∧ ∀ n ∈ ZFSet.omega, ∃ m ∈ ZFSet.omega, n ⊆ m ∧
        apply g m ∈ apply x (apply c m))
    (hfin : ∀ n ∈ ZFSet.omega, {y | ∃ z ∈ funsIn V ZFSet.omega Y, ∃ x ∈ funsIn V J ZFSet.omega,
      ZFSet.pair z x ∈ C ∧ apply z n = y}.Finite) :
    ∃ D : Data V, D.J = J ∧ D.Y = Y ∧ D.c = c ∧ D.A ⊆ C := by
  obtain ⟨A,hA,hAC,hne,hfan⟩ := bifan_of_unbounded hj hjc hc hy hC hu hfin
  obtain ⟨hcV,hcf⟩ := (mem_funsIn omega_mem hj).mp hc
  obtain ⟨e,he,hes⟩ := hasSurjectionIn_of_hasInjectionIn hj omega_mem
    (apply_mem_codomain hcf ZFSet.omega_zero) hjc
  refine ⟨⟨J,Y,A,c,e,hj,hy,hA,hcV,hcf,he,hes,hne,?_,hfan⟩,rfl,rfl,rfl,hAC⟩
  intro n hn
  refine (hfin n hn).subset ?_
  rintro _ ⟨z,hz,x,hx,ha,h⟩
  exact ⟨z,hz,x,hx,hAC ha,h⟩

end Jump

/-- Thinning the first coordinate by a slalom preserves unboundedness of the
projection onto the distinguished sequence of natural numbers. -/
public theorem slalom_project {J c Y C F γ : ZFSet.{u}} {w : ℕ → ℕ}
    (hj : J ∈ V) (hjc : IsCountableIn V J)
    (hc : c ∈ funsIn V ZFSet.omega J) (hy : Y ∈ V) (hC : C ∈ V)
    (hcl : BiClosed V ZFSet.omega Y J C)
    (hu : ∀ g ∈ omegaFunsIn V, ∃ z ∈ funsIn V ZFSet.omega Y, ∃ x ∈ funsIn V J ZFSet.omega,
      ZFSet.pair z x ∈ C ∧ ∀ n ∈ ZFSet.omega, ∃ m ∈ ZFSet.omega, n ⊆ m ∧
        apply g m ∈ apply x (apply c m))
    (hF : F ∈ V) (hfin : ∀ n, (slice F n).Finite)
    (hsub : ∀ z ∈ funsIn V ZFSet.omega Y, ∀ x ∈ funsIn V J ZFSet.omega, ZFSet.pair z x ∈ C →
      z ⊆ F) (hw : Width V w γ) (hg : Grows w) (hp : ∀ n, 1 ≤ w n) :
    ∃ S, Slim V Y w S ∧ S ⊆ F ∧ ∀ g ∈ omegaFunsIn V,
      ∃ z ∈ funsIn V ZFSet.omega Y, ∃ x ∈ funsIn V J ZFSet.omega, ZFSet.pair z x ∈ C ∧ z ⊆ S ∧
        ∀ n ∈ ZFSet.omega, ∃ m ∈ ZFSet.omega, n ⊆ m ∧ apply g m ∈ apply x (apply c m) := by
  obtain ⟨D,rfl,rfl,rfl,hAC⟩ := Jump.data_exists hj hjc hc hy hC hu (by
    intro n hn
    obtain ⟨n,rfl⟩ := mem_omega_iff.mp hn
    refine (hfin n).subset ?_
    rintro _ ⟨z,hz,x,hx,ha,rfl⟩
    exact hsub z hz x hx ha
      ((pair_mem_iff_eq_apply ((mem_funsIn omega_mem hy).mp hz).2 hn).mpr rfl))
  obtain ⟨δ,hd⟩ := exists_pow_width (V := V) 2
  obtain ⟨T⟩ := Jump.build D hw hg hd
  obtain ⟨S,hs,hs'⟩ := T.limitWidth hw hp hd
  refine ⟨S ∩ F,⟨inter_mem hs.mem hF, zfInter_subset_left.trans hs.sub,
    fun n ↦ (Set.encard_le_encard (slice_mono zfInter_subset_left n)).trans (hs.bound n)⟩,
    zfInter_subset_right,fun g hg ↦ ?_⟩
  obtain ⟨hg,hgf⟩ := mem_omegaFunsIn.mp hg
  obtain ⟨z,hz,x,hx,hzx,ha,a,hl,hm,hw,hj⟩ := T.branch hcl hAC
    (R := fun k d ↦ apply g d ⊆ k) (by zfdef) fun d hd n ↦ by
      obtain ⟨i,hi⟩ := mem_omega_iff.mp (apply_mem_codomain hgf hd)
      exact ⟨max n i,le_max_left _ _,by rw [hi,zfNat_subset_iff]; exact le_max_right _ _⟩
  refine ⟨z,hz,x,hx,hzx,fun _ h ↦ ZFSet.mem_inter.mpr ⟨hs' _ hz ha h,hsub z hz x hx hzx h⟩,
    fun n hn ↦ ?_⟩
  obtain ⟨n,rfl⟩ := mem_omega_iff.mp hn
  obtain ⟨k,hk,hk'⟩ := hm n
  obtain ⟨j,hj',hj''⟩ := hm (k+1)
  have hle (i : ℕ) (hi : k+1 ≤ i) : zfNat (k+1) ⊆ Forcing.FarRelationRows.fst (a i) := by
    induction hi with
    | refl => exact (hj k hk').1
    | @step i hi ih =>
      by_cases h : apply g (Forcing.FarRelationRows.fst (a i)) ⊆ zfNat i
      · exact (zfNat_subset_iff.mpr (Nat.le_succ_of_le hi)).trans (hj i h).1
      rw [hw i h]
      exact ih
  have hmem := (Jump.valid D (T.in_nodes _ (zfNat_mem_omega j) (hl j))).1
  refine ⟨_,hmem,(zfNat_subset_iff.mpr (Nat.le_succ_of_le hk)).trans (hle _ hj'),?_⟩
  have hu := apply_mem_codomain ((mem_funsIn D.jV omega_mem).mp hx).2 (apply_mem_codomain D.cf hmem)
  exact (isOrdinal_omega.mem (apply_mem_codomain hgf hmem)).mem_of_subset_of_mem
    (isOrdinal_omega.mem hu) (hj''.trans (zfNat_subset_iff.mpr (Nat.le_succ j))) (hj j hj'').2

/-- A single schedule of coordinates works for all infinite sets of jump times. -/
public theorem jump_project {J c Y C : ZFSet.{u}} (hj : J ∈ V) (hjc : IsCountableIn V J)
    (hc : c ∈ funsIn V ZFSet.omega J) (hy : Y ∈ V) (hC : C ∈ V)
    (hcl : BiClosed V ZFSet.omega Y J C)
    (hu : ∀ g ∈ omegaFunsIn V, ∃ z ∈ funsIn V ZFSet.omega Y, ∃ x ∈ funsIn V J ZFSet.omega,
      ZFSet.pair z x ∈ C ∧ ∀ n ∈ ZFSet.omega, ∃ m ∈ ZFSet.omega, n ⊆ m ∧
        apply g m ∈ apply x (apply c m))
    (hfin : ∀ n ∈ ZFSet.omega, {y | ∃ z ∈ funsIn V ZFSet.omega Y, ∃ x ∈ funsIn V J ZFSet.omega,
      ZFSet.pair z x ∈ C ∧ apply z n = y}.Finite)
    (hmono : ∀ z ∈ funsIn V ZFSet.omega Y, ∀ x ∈ funsIn V J ZFSet.omega, ZFSet.pair z x ∈ C →
      ∀ i ∈ ZFSet.omega, ∀ j ∈ ZFSet.omega, i ∈ j → apply x (apply c i) ⊆ apply x (apply c j)) :
    ∃ q ∈ omegaFunsIn V, ∀ B ∈ V, B ⊆ ZFSet.omega →
      (∀ n ∈ ZFSet.omega, ∃ m ∈ B, n ∈ m) →
      ∃ z ∈ funsIn V ZFSet.omega Y, ∃ x ∈ funsIn V J ZFSet.omega, ZFSet.pair z x ∈ C ∧
        ∀ i ∈ B, ∀ j ∈ B, i ∈ j → (∀ k ∈ B, i ∈ k → k ∉ j) → j ∈ apply x (apply c (apply q i)) := by
  obtain ⟨D,rfl,rfl,rfl,hAC⟩ := Jump.data_exists hj hjc hc hy hC hu hfin
  obtain ⟨δ,hd⟩ := exists_pow_width (V := V) 2
  have hg : Grows (fun n ↦ 2 ^ (n + 1)) := fun k ↦
    ⟨k,fun n hn ↦ hn.trans ((Nat.le_succ n).trans Nat.lt_two_pow_self.le)⟩
  obtain ⟨T⟩ := Jump.build D hd hg hd
  obtain ⟨q,hq,hq'⟩ := T.cap
  refine ⟨_,hq,fun B hB hs hb ↦ ?_⟩
  obtain ⟨z,hz,x,hx,hzx,_,a,hl,_,hw,hj⟩ := T.branch hcl hAC
    (R := fun k _ ↦ insert k k ∈ B) (by zfdef) fun _ _ n ↦ by
      obtain ⟨j,hj,hn⟩ := hb _ (zfNat_mem_omega n)
      obtain ⟨j,rfl⟩ := mem_omega_iff.mp (hs hj)
      rw [zfNat_mem_iff] at hn
      cases j with
      | zero => omega
      | succ j => exact ⟨j,by omega,hj⟩
  refine ⟨z,hz,x,hx,hzx,fun i hi j hj' hij h ↦ ?_⟩
  obtain ⟨i,rfl⟩ := mem_omega_iff.mp (hs hi)
  obtain ⟨j,rfl⟩ := mem_omega_iff.mp (hs hj')
  rw [zfNat_mem_iff] at hij
  cases j with
  | zero => omega
  | succ j =>
    have he (m : ℕ) (hm : i ≤ m) (hm' : m ≤ j) :
        Forcing.FarRelationRows.fst (a m) = Forcing.FarRelationRows.fst (a i) := by
      induction hm with
      | refl => rfl
      | @step k hk ih =>
        have hn : zfNat (k+1) ∉ B := fun hk' ↦ h _ hk'
          (zfNat_mem_iff.mpr (Nat.lt_succ_of_le hk)) (zfNat_mem_iff.mpr (Nat.lt_succ_of_le hm'))
        exact (hw k hn).trans (ih (by omega))
    have hhit := (hj j hj').2
    rw [he j (by omega) le_rfl] at hhit
    exact hmono _ hz _ hx hzx _
      (Jump.valid D (T.in_nodes _ (zfNat_mem_omega i) (hl i))).1 _
      (apply_mem_codomain (mem_omegaFunsIn.mp hq).2 (zfNat_mem_omega i))
      (hq' _ (zfNat_mem_omega i) _ (hl i)) hhit

end TopologyByExample.OpenProblems.Resolved.TbeOp0006.MichaelZero

/-! ### Closed presentations of the iterated unboundedness test -/

namespace TopologyByExample.OpenProblems.Resolved.TbeOp0006.MichaelZero

open Forcing Forcing.TransitiveModel Forcing.ProperPreservation Forcing.PartitionForcing
  Forcing.ProperIteration Forcing.BinarySequence Filter

variable {V : Set ZFSet.{u}} [TransitiveModel V]
  {I J K X Y Z W A B C D F a b c d x y z w i j k m n s t r p q : ZFSet.{u}}

private def ReadsRay (t c w y : ZFSet.{u}) :=
  ∀ m ∈ NatSet, ∀ s ∈ Bin, Ray t s → dom s = m ∪ dom t → apply w (apply c m) = apply y s

namespace Presentation

private abbrev Net := Finset ZFSet.{u} → ZFSet.{u}

private def Lim (I : ZFSet.{u}) (f : Net.{u}) (x : ZFSet.{u}) : Prop :=
  ∀ i ∈ I, ∀ᶠ a in atTop, apply (f a) i = apply x i

private theorem Lim.finite {f : Net.{u}} (h : Lim I f x) (hi : I ∈ V) (hy : Y ∈ V)
    (hx : x ∈ funsIn V I Y) (hf : ∀ a, f a ∈ funsIn V I Y) (hp : p ∈ finSubsetsIn V x) :
    ∀ᶠ a in atTop, p ⊆ f a := by
  obtain ⟨hx,hxf⟩ := (mem_funsIn hi hy).mp hx
  rw [mem_finSubsetsIn_iff hx] at hp
  refine (eventually_all_finite hp.2).mpr ?_
  intro z hz
  obtain ⟨i,hi',v,_,rfl⟩ := ZFSet.mem_prod.mp (hxf.1 (hp.1 hz))
  filter_upwards [h _ hi'] with a ha
  rw [pair_mem_iff_eq_apply ((mem_funsIn hi hy).mp (hf a)).2 hi',ha]
  exact (pair_mem_iff_eq_apply hxf hi').mp (hp.1 hz)

private theorem limit_closed (hi : I ∈ V) (hy : Y ∈ V) (hj : J ∈ V) (h : BiClosed V I Y J C)
    {f g : Net.{u}} (hf : ∀ a, f a ∈ funsIn V I Y) (hg : ∀ a, g a ∈ funsIn V J NatSet)
    (hx : x ∈ funsIn V I Y) (hz : z ∈ funsIn V J NatSet)
    (hfx : Lim I f x) (hgz : Lim J g z) (hh : ∀ a, ZFSet.pair (f a) (g a) ∈ C) :
    ZFSet.pair x z ∈ C := by
  by_contra hn
  obtain ⟨p,hp,q,hq,h⟩ := h _ hx _ hz hn
  obtain ⟨a,ha,ha'⟩ := ((hfx.finite hi hy hx hf hp).and (hgz.finite hj omega_mem hz hg hq)).exists
  exact h _ (hf a) _ (hg a) ha ha' (hh a)

private theorem closed_of_limit (hi : I ∈ V) (hy : Y ∈ V) (hj : J ∈ V)
    (h : ∀ x ∈ funsIn V I Y, ∀ z ∈ funsIn V J NatSet, ∀ f g : Net.{u},
      (∀ a, f a ∈ funsIn V I Y) → (∀ a, g a ∈ funsIn V J NatSet) →
      Lim I f x → Lim J g z → (∀ a, ZFSet.pair (f a) (g a) ∈ C) → ZFSet.pair x z ∈ C) :
    BiClosed V I Y J C := by
  classical
  intro x hx z hz hn
  by_contra! h'
  have aux (w) (hw : w ∈ V) (a : Finset ZFSet.{u}) :
      ∃ p ∈ finSubsetsIn V w, ∀ b ∈ a, b ∈ w → b ∈ p := by
    obtain ⟨p,hp,he⟩ := exists_mem_finSubsetsIn hw
      ((Set.finite_coe_iff.mp a.finite_toSet).inter_of_left {b | b ∈ w})
      (fun _ h ↦ h.2)
    exact ⟨p,hp,fun _ hb h ↦ (he _).mpr ⟨hb,h⟩⟩
  obtain ⟨hxV,hxf⟩ := (mem_funsIn hi hy).mp hx
  obtain ⟨hzV,hzf⟩ := (mem_funsIn hj omega_mem).mp hz
  choose p hp hp' using aux _ hxV
  choose q hq hq' using aux _ hzV
  choose f hf g hg hpf hqg hh using fun a ↦ h' _ (hp a) _ (hq a)
  refine hn (h x hx z hz f g hf hg (fun i hi' ↦ ?_) (fun j hj' ↦ ?_) hh)
  · let v := ZFSet.pair i (apply x i)
    filter_upwards [eventually_ge_atTop ({v} : Finset ZFSet.{u})] with a ha
    exact apply_eq_of_mem (isFunction_of_isFunc ((mem_funsIn hi hy).mp (hf a)).2)
      (hpf a (hp' a v (ha (Finset.mem_singleton_self _)) ((pair_mem_iff_eq_apply hxf hi').mpr rfl)))
  let v := ZFSet.pair j (apply z j)
  filter_upwards [eventually_ge_atTop ({v} : Finset ZFSet.{u})] with a ha
  exact apply_eq_of_mem (isFunction_of_isFunc ((mem_funsIn hj omega_mem).mp (hg a)).2)
    (hqg a (hq' a v (ha (Finset.mem_singleton_self _)) ((pair_mem_iff_eq_apply hzf hj').mpr rfl)))

private noncomputable def idx (I J : ZFSet.{u}) :=
  ZFSet.prod {∅} I ∪ ZFSet.prod {zfNat 1} J

private def Part (I t f p : ZFSet.{u}) : Prop :=
  ∀ i ∈ I, apply p (ZFSet.pair t i) = apply f i

private def Pack (I J f g p : ZFSet.{u}) : Prop :=
  Part I ∅ f p ∧ Part J (zfNat 1) g p

private theorem one_mem : zfNat.{u} 1 ∈ V := trans omega_mem (zfNat_mem_omega 1)

private theorem idx_mem (hi : I ∈ V) (hj : J ∈ V) : idx I J ∈ V :=
  union_mem (prod_mem (singleton_mem (empty_mem V)) hi) (prod_mem (singleton_mem one_mem) hj)

private theorem left (hi : i ∈ I) : ZFSet.pair ∅ i ∈ idx I J :=
  ZFSet.mem_union.mpr (.inl (ZFSet.pair_mem_prod.mpr ⟨ZFSet.mem_singleton.mpr rfl,hi⟩))

private theorem right (hj : j ∈ J) : ZFSet.pair (zfNat 1) j ∈ idx I J :=
  ZFSet.mem_union.mpr (.inr (ZFSet.pair_mem_prod.mpr ⟨ZFSet.mem_singleton.mpr rfl,hj⟩))

private theorem count (hi : I ∈ V) (hj : J ∈ V) (hI : IsCountableIn V I)
    (hJ : IsCountableIn V J) : IsCountableIn V (idx I J) :=
  isCountableIn_union (prod_mem (singleton_mem (empty_mem V)) hi)
    (prod_mem (singleton_mem one_mem) hj)
    (isCountableIn_prod (singleton_mem (empty_mem V)) hi (isCountableIn_singleton (empty_mem V)) hI)
    (isCountableIn_prod (singleton_mem one_mem) hj (isCountableIn_singleton one_mem) hJ)

private theorem exists_pack (hi : I ∈ V) (hj : J ∈ V) (hx : X ∈ V) (hy : Y ∈ V) (hz : Z ∈ V)
    (hxz : X ⊆ Z) (hyz : Y ⊆ Z) (ha : a ∈ funsIn V I X) (hb : b ∈ funsIn V J Y) :
    ∃ p ∈ funsIn V (idx I J) Z, Pack I J a b p := by
  obtain ⟨ha,haf⟩ := (mem_funsIn hi hx).mp ha
  obtain ⟨hb,hbf⟩ := (mem_funsIn hj hy).mp hb
  let K (w v : ZFSet.{u}) := (∀ i ∈ I, w = ZFSet.pair ∅ i → v = apply a i) ∧
    (∀ j ∈ J, w = ZFSet.pair (zfNat 1) j → v = apply b j)
  have h1 := one_mem (V := V)
  have ne : (∅ : ZFSet.{u}) ≠ zfNat 1 := fun h ↦ zero_ne_one (zfNat_injective h)
  obtain ⟨p,hp,hpf,he⟩ := exists_selector_of_definable (idx_mem hi hj) hz
    (P := K) (by unfold K; zfdef) fun w hw ↦ by
      rcases ZFSet.mem_union.mp hw with hw|hw
      · obtain ⟨i,hi,j,hj,rfl⟩ := ZFSet.mem_prod.mp hw
        obtain rfl := ZFSet.mem_singleton.mp hi
        exact ⟨_,hxz (apply_mem_codomain haf hj),fun _ _ h ↦ congrArg _ (ZFSet.pair_inj.mp h).2,
          fun _ _ h ↦ (ne (ZFSet.pair_inj.mp h).1).elim⟩
      obtain ⟨i,hi,j,hj,rfl⟩ := ZFSet.mem_prod.mp hw
      obtain rfl := ZFSet.mem_singleton.mp hi
      exact ⟨_,hyz (apply_mem_codomain hbf hj),fun _ _ h ↦ (ne (ZFSet.pair_inj.mp h).1.symm).elim,
        fun _ _ h ↦ congrArg _ (ZFSet.pair_inj.mp h).2⟩
  exact ⟨p,(mem_funsIn (idx_mem hi hj) hz).mpr ⟨hp,hpf⟩,
    fun i h ↦ (he _ (left h)).1 _ h rfl,fun j h ↦ (he _ (right h)).2 _ h rfl⟩

private theorem Lim.part {f g : Net.{u}} (h : Lim I f p) (hp : p ∈ V) (ht : t ∈ V)
    (hj : J ∈ V) (hx : X ∈ V) (hji : ∀ j ∈ J, ZFSet.pair t j ∈ I)
    (hg : ∀ a, g a ∈ funsIn V J X) (hpart : ∀ a, Part J t (g a) (f a)) :
    ∃ z ∈ funsIn V J X, Part J t z p ∧ Lim J g z := by
  have hv (i) (hi : i ∈ J) : ∀ᶠ a in atTop, apply (g a) i = apply p (ZFSet.pair t i) := by
    filter_upwards [h _ (hji _ hi)] with a ha
    exact ((hpart a) _ hi).symm.trans ha
  obtain ⟨z,hz,hzf,hz'⟩ := exists_selector_of_definable hj hx
    (P := fun i v ↦ v = apply p (ZFSet.pair t i)) (by zfdef) fun i hi ↦ by
      obtain ⟨a,ha⟩ := (hv _ hi).exists
      exact ⟨_,apply_mem_codomain ((mem_funsIn hj hx).mp (hg a)).2 hi,ha⟩
  refine ⟨z,(mem_funsIn hj hx).mpr ⟨hz,hzf⟩,fun _ hi ↦ (hz' _ hi).symm,fun i hi ↦ ?_⟩
  rw [hz' _ hi]
  exact hv i hi

private theorem Lim.unpack {f g h : Net.{u}} (hlim : Lim (idx I J) f p) (hp : p ∈ V)
    (hi : I ∈ V) (hj : J ∈ V) (hx : X ∈ V) (hy : Y ∈ V)
    (hg : ∀ a, g a ∈ funsIn V I X) (hh : ∀ a, h a ∈ funsIn V J Y)
    (hpack : ∀ a, Pack I J (g a) (h a) (f a)) :
    ∃ x ∈ funsIn V I X, ∃ y ∈ funsIn V J Y, Pack I J x y p ∧ Lim I g x ∧ Lim J h y := by
  obtain ⟨x,hx,h1,h2⟩ := hlim.part hp (empty_mem V) hi hx (fun _ h ↦ left h) hg
    (fun a ↦ (hpack a).1)
  obtain ⟨y,hy,h3,h4⟩ := hlim.part hp one_mem hj hy (fun _ h ↦ right h) hh
    (fun a ↦ (hpack a).2)
  exact ⟨x,hx,y,hy,⟨h1,h3⟩,h2,h4⟩

private theorem Part.unique (hi : I ∈ V) (hx : X ∈ V)
    (ha : a ∈ funsIn V I X) (hb : b ∈ funsIn V I X) (hp : Part I t a p) (hq : Part I t b p) :
    a = b := by
  have ha' := ((mem_funsIn hi hx).mp ha).2
  have hb' := ((mem_funsIn hi hx).mp hb).2
  refine eq_of_subset_of_dom_eq ha' hb' (fun z hz ↦ ?_) (by rw [dom_eq_of_isFunc ha',
    dom_eq_of_isFunc hb'])
  obtain ⟨i,hi,v,_,rfl⟩ := ZFSet.mem_prod.mp (ha'.1 hz)
  rw [pair_mem_iff_eq_apply hb' hi,← hq i hi,hp i hi]
  exact (pair_mem_iff_eq_apply ha' hi).mp hz

private theorem Pack.unique (hi : I ∈ V) (hj : J ∈ V) (hx : X ∈ V)
    (ha : a ∈ funsIn V (idx I J) X) (hb : b ∈ funsIn V (idx I J) X)
    (hp : Pack I J x y a) (hq : Pack I J x y b) : a = b := by
  have ha' := ((mem_funsIn (idx_mem hi hj) hx).mp ha).2
  have hb' := ((mem_funsIn (idx_mem hi hj) hx).mp hb).2
  refine eq_of_subset_of_dom_eq ha' hb' (fun z hz ↦ ?_) (by rw [dom_eq_of_isFunc ha',
    dom_eq_of_isFunc hb'])
  obtain ⟨i,hi,v,_,rfl⟩ := ZFSet.mem_prod.mp (ha'.1 hz)
  rw [pair_mem_iff_eq_apply hb' hi, (pair_mem_iff_eq_apply ha' hi).mp hz]
  rcases ZFSet.mem_union.mp hi with hi|hi
  · obtain ⟨t,ht,j,hj,rfl⟩ := ZFSet.mem_prod.mp hi
    obtain rfl := ZFSet.mem_singleton.mp ht
    rw [hp.1 _ hj,hq.1 _ hj]
  obtain ⟨t,ht,j,hj,rfl⟩ := ZFSet.mem_prod.mp hi
  obtain rfl := ZFSet.mem_singleton.mp ht
  rw [hp.2 _ hj,hq.2 _ hj]

private theorem Pack.lim {f g h : Net.{u}} (hp : Pack I J x y p)
    (hf : Lim I f x) (hg : Lim J g y) (hh : ∀ a, Pack I J (f a) (g a) (h a)) :
    Lim (idx I J) h p := by
  intro i hi
  rcases ZFSet.mem_union.mp hi with hi|hi
  · obtain ⟨t,ht,j,hj,rfl⟩ := ZFSet.mem_prod.mp hi
    obtain rfl := ZFSet.mem_singleton.mp ht
    filter_upwards [hf j hj] with a ha
    rw [(hh a).1 _ hj,hp.1 _ hj,ha]
  obtain ⟨t,ht,j,hj,rfl⟩ := ZFSet.mem_prod.mp hi
  obtain rfl := ZFSet.mem_singleton.mp ht
  filter_upwards [hg j hj] with a ha
  rw [(hh a).2 _ hj,hp.2 _ hj,ha]

private noncomputable abbrev Base := idx NatSet.{u} Bin
private noncomputable abbrev Params (V : Set ZFSet.{u}) [TransitiveModel V] (Y : ZFSet.{u}) :=
  funsIn V Base (Y ∪ NatSet)
private noncomputable abbrev Par (V : Set ZFSet.{u}) [TransitiveModel V] (Y : ZFSet.{u}) :=
  funsIn V NatSet Y
private noncomputable abbrev Wit (V : Set ZFSet.{u}) [TransitiveModel V] (J : ZFSet.{u}) :=
  funsIn V J NatSet

private theorem base_mem : Base ∈ V := idx_mem omega_mem bin_mem
private theorem params_mem (hy : Y ∈ V) : Params V Y ∈ V :=
  funsIn_mem base_mem (union_mem hy omega_mem)

private theorem pack_param (hy : Y ∈ V) (hz : z ∈ Par V Y) (hx : x ∈ maps V) :
    ∃ p ∈ Params V Y, Pack NatSet Bin z x p :=
  exists_pack omega_mem bin_mem hy omega_mem (union_mem hy omega_mem)
    (fun _ h ↦ ZFSet.mem_union.mpr (.inl h)) (fun _ h ↦ ZFSet.mem_union.mpr (.inr h)) hz hx

private def Present (V : Set ZFSet.{u}) [TransitiveModel V] (Y C k r J D : ZFSet.{u}) :=
  D ∈ V ∧ BiClosed V Base (Y ∪ NatSet) J D ∧
    ∀ z ∈ Par V Y, ∀ x ∈ maps V, ∀ p ∈ Params V Y, Pack NatSet Bin z x p →
      ((∃ w ∈ Wit V J, ZFSet.pair p w ∈ D) ↔ x ∈ L V k (M V C z) r)

private theorem start (hy : Y ∈ V) (hc : C ∈ V) (hcl : BiClosed V NatSet Y Bin C) :
    ∃ J ∈ V, IsCountableIn V J ∧ ∃ D, Present V Y C ∅ r J D := by
  let R (p _ : ZFSet.{u}) := ∃ z ∈ Par V Y, ∃ x ∈ maps V, Pack NatSet Bin z x p ∧
    ZFSet.pair z x ∈ C
  have hb := bin_mem (V := V)
  have hm := maps_mem (V := V)
  have hz := funsIn_mem omega_mem hy
  have h1 := one_mem (V := V)
  have hp := params_mem hy
  have hr : Definable2 V R := by unfold R Par Pack Part; zfdef
  let D := ZFSet.pairSep R (Params V Y) (Wit V Bin)
  refine ⟨Bin,hb,isCountableIn_rndBinSeqs,D,pairSep_mem hr hp hm,
    closed_of_limit base_mem (union_mem hy omega_mem) hb ?_,?_⟩
  · intro p hp w hw f g _ _ hf _ h
    choose z hz x hx hpack hh using fun a ↦ (pair_mem_pairSep.mp (h a)).2.2
    obtain ⟨z',hz',x',hx',hp',h₁,h₂⟩ := hf.unpack
      ((mem_funsIn base_mem (union_mem hy omega_mem)).mp hp).1 omega_mem hb hy omega_mem
      hz hx hpack
    exact pair_mem_pairSep.mpr ⟨hp,hw,z',hz',x',hx',hp',
      limit_closed omega_mem hy hb hcl hz hx hz' hx' h₁ h₂ hh⟩
  intro z hz x hx p hp hpack
  rw [L_zero,M,ZFSet.mem_sep,and_iff_right hx]
  constructor
  · rintro ⟨w,hw,h⟩
    obtain ⟨_,_,z',hz',x',hx',hp',hh⟩ := pair_mem_pairSep.mp h
    rwa [Part.unique omega_mem hy hz hz' hpack.1 hp'.1,
      Part.unique hb omega_mem hx hx' hpack.2 hp'.2]
  exact fun h ↦ ⟨x,hx,pair_mem_pairSep.mpr ⟨hp,hx,z,hz,x,hx,hpack,h⟩⟩

private theorem both (hi : I ∈ V) (hy : Y ∈ V) (hj : J ∈ V) (hk : K ∈ V)
    (ha : A ∈ V) (hb : B ∈ V) (hA : BiClosed V I Y J A) (hB : BiClosed V I Y K B) :
    ∃ D ∈ V, BiClosed V I Y (idx J K) D ∧ ∀ p ∈ funsIn V I Y,
      (∃ w ∈ Wit V (idx J K), ZFSet.pair p w ∈ D) ↔
      (∃ w ∈ Wit V J, ZFSet.pair p w ∈ A) ∧ (∃ w ∈ Wit V K, ZFSet.pair p w ∈ B) := by
  let R (p w : ZFSet.{u}) := ∃ u ∈ Wit V J, ∃ v ∈ Wit V K, Pack J K u v w ∧
    ZFSet.pair p u ∈ A ∧ ZFSet.pair p v ∈ B
  have h1 := one_mem (V := V)
  have hJ := funsIn_mem hj omega_mem
  have hK := funsIn_mem hk omega_mem
  have hW := funsIn_mem (idx_mem hj hk) omega_mem
  have hP := funsIn_mem hi hy
  have hr : Definable2 V R := by unfold R Wit Pack Part; zfdef
  let D := ZFSet.pairSep R (funsIn V I Y) (Wit V (idx J K))
  refine ⟨D,pairSep_mem hr hP hW,closed_of_limit hi hy (idx_mem hj hk) ?_,?_⟩
  · intro p hp w hw f g hff _ hf hg h
    choose u hu v hv hpack ha hb using fun a ↦ (pair_mem_pairSep.mp (h a)).2.2
    obtain ⟨x,hx,y,hy',hxy,hl,hr⟩ := hg.unpack
      ((mem_funsIn (idx_mem hj hk) omega_mem).mp hw).1 hj hk omega_mem omega_mem hu hv hpack
    exact pair_mem_pairSep.mpr ⟨hp,hw,x,hx,y,hy',hxy,
      limit_closed hi hy hj hA hff hu hp hx hf hl ha,
      limit_closed hi hy hk hB hff hv hp hy' hf hr hb⟩
  intro p hp
  constructor
  · rintro ⟨w,_,h⟩
    obtain ⟨_,_,x,hx,y,hy,_,ha,hb⟩ := pair_mem_pairSep.mp h
    exact ⟨⟨x,hx,ha⟩,y,hy,hb⟩
  rintro ⟨⟨x,hx,ha⟩,y,hy,hb⟩
  obtain ⟨w,hw,hxy⟩ := exists_pack hj hk omega_mem omega_mem omega_mem subset_rfl subset_rfl hx hy
  exact ⟨w,hw,pair_mem_pairSep.mpr ⟨hp,hw,x,hx,y,hy,hxy,ha,hb⟩⟩

private theorem ray_exists (ht : t ∈ Bin) (hm : m ∈ NatSet) :
    ∃ s ∈ Bin, Ray t s ∧ dom s = m ∪ dom t := by
  obtain ⟨l,hl⟩ := mem_omega_iff.mp
    (union_mem_of_isOrdinal isOrdinal_omega hm (mem_omega_iff.mpr (seq_dom ht)))
  obtain ⟨s,hs,hd,hts,hh⟩ := longer ht (n := l)
    (by rw [← hl]; exact fun _ h ↦ ZFSet.mem_union.mpr (.inr h)) 0 (by decide)
  exact ⟨s,hs,⟨hts,by rw [hd]; exact hh⟩,hd.trans hl.symm⟩

private theorem ray_eq (ht : t ∈ Bin) (hs : s ∈ Bin) (hr : r ∈ Bin)
    (h : Ray t s) (h' : Ray t r) (hd : dom s = dom r) : s = r := by
  refine eq_of_subset_of_dom_eq (seq_isFunc hs) (seq_isFunc hr) (fun z hz ↦ ?_) hd
  obtain ⟨i,hi,v,_,rfl⟩ := seq_pair hs hz
  have hi' : i ∈ dom r := hd ▸ hi
  rw [pair_mem_iff_eq_apply (seq_isFunc hr) hi',
    (pair_mem_iff_eq_apply (seq_isFunc hs) hi).mp hz]
  by_cases he : i ∈ dom t
  · have hm := (pair_mem_iff_eq_apply (seq_isFunc ht) he).mpr rfl
    rw [apply_eq_of_mem (isFunction_of_isFunc (seq_isFunc hs)) (h.1 hm),
      apply_eq_of_mem (isFunction_of_isFunc (seq_isFunc hr)) (h'.1 hm)]
  rw [h.2 _ hi he,h'.2 _ hi' he]

private theorem selector (ht : t ∈ Bin) (hj : J ∈ V) :
    ∃ c ∈ funsIn V NatSet (idx Bin J), ∀ y v w, Pack Bin J y v w → ReadsRay t c w y := by
  have hb := bin_mem (V := V)
  have ht' := trans hb ht
  let R (m i : ZFSet.{u}) := ∃ s ∈ Bin, Ray t s ∧ dom s = m ∪ dom t ∧ i = ZFSet.pair ∅ s
  obtain ⟨c,hc,hf,h⟩ := exists_selector_of_definable omega_mem (idx_mem hb hj)
    (P := R) (by unfold R Ray; zfdef) fun m hm ↦ by
      obtain ⟨s,hs,hh,hd⟩ := ray_exists ht hm
      exact ⟨_,left hs,s,hs,hh,hd,rfl⟩
  refine ⟨c,(mem_funsIn omega_mem (idx_mem hb hj)).mpr ⟨hc,hf⟩,?_⟩
  intro y v w hp m hm s hs hr hd
  obtain ⟨r,hr',h',hd',he⟩ := h _ hm
  rw [he,ray_eq ht hr' hs h' hr (hd'.trans hd.symm),hp.1 _ hs]

private theorem escapes {g : ZFSet.{u}} (ht : t ∈ Bin) (hy : y ∈ maps V)
    (hg : g ∈ omegaFunsIn V) (h : ReadsRay t c w y) :
    (∀ n ∈ NatSet, ∃ m ∈ NatSet, n ⊆ m ∧ apply g m ∈ apply w (apply c m)) ↔
      ¬ EventuallyLeCone t y g := by
  constructor
  · rintro he ⟨n,hn,hb⟩
    obtain ⟨m,hm,hle,hgt⟩ := he _ (union_mem_of_isOrdinal isOrdinal_omega hn
      (mem_omega_iff.mpr (seq_dom ht)))
    obtain ⟨s,hs,hst,hd⟩ := ray_exists ht hm
    rw [h _ hm _ hs hst hd] at hgt
    have he : dom s = m := by
      rw [hd]
      ext i
      rw [ZFSet.mem_union]
      exact ⟨fun h ↦ h.elim id fun h' ↦ hle (ZFSet.mem_union.mpr (.inr h')),Or.inl⟩
    have hu := hb _ hs hst (by rw [he]; exact fun _ h ↦ hle (ZFSet.mem_union.mpr (.inl h)))
    rw [he] at hu
    have hbad := hu hgt
    obtain ⟨i,hi⟩ := mem_omega_iff.mp (apply_mem_codomain (mem_omegaFunsIn.mp hg).2 hm)
    rw [hi,zfNat_mem_iff] at hbad
    exact Nat.lt_irrefl _ hbad
  intro hu n hn
  by_contra! hb
  apply hu
  refine ⟨n,hn,fun s hs hts hle ↦ ?_⟩
  have hd := mem_omega_iff.mpr (seq_dom hs)
  have he : dom s = dom s ∪ dom t := by
    ext i
    rw [ZFSet.mem_union]
    exact ⟨Or.inl,fun h ↦ h.elim id fun h' ↦ finSeqs_subset_dom_of_subset hts.1 h'⟩
  have hh := hb _ hd hle
  rw [h _ hd s hs hts he] at hh
  obtain ⟨i,hi⟩ := mem_omega_iff.mp (apply_mem_codomain (mem_omegaFunsIn.mp hg).2 hd)
  obtain ⟨j,hj⟩ := mem_omega_iff.mp (apply_mem_codomain (mem_maps.mp hy).2 hs)
  rw [hi,hj,zfNat_mem_iff] at hh
  rw [hi,hj,zfNat_subset_iff]
  exact Nat.le_of_not_gt hh

private def Reads (V : Set ZFSet.{u}) [TransitiveModel V] (J c C k r x z p E : ZFSet.{u}) :=
  (∀ w ∈ Wit V J, ZFSet.pair p w ∈ E → ∃ y ∈ L V k (M V C z) r,
    OffMany k r x y ∧ Rising (apply r k) y ∧ ReadsRay (apply r k) c w y) ∧
  (∀ y ∈ L V k (M V C z) r, OffMany k r x y → Rising (apply r k) y →
    ∃ w ∈ Wit V J, ZFSet.pair p w ∈ E ∧ ReadsRay (apply r k) c w y)

private theorem member_map (hk : k ∈ NatSet) (h : y ∈ L V k (M V C z) r) : y ∈ maps V :=
  (ZFSet.mem_sep.mp (L_subset hk h)).1

private theorem advance (hy : Y ∈ V) (hk : k ∈ NatSet) (hr : r ∈ finSeqs Bin) (hf : k ∈ dom r)
    (hj : J ∈ V) (hd : Present V Y C k r J D) :
    ∃ c ∈ funsIn V NatSet (idx Bin J), ∃ E ∈ V, BiClosed V Base (Y ∪ NatSet) (idx Bin J) E ∧
      ∀ z ∈ Par V Y, ∀ x ∈ maps V, ∀ p ∈ Params V Y, Pack NatSet Bin z x p →
        Reads V (idx Bin J) c C k r x z p E := by
  obtain ⟨c,hc,hread⟩ := selector (apply_mem_codomain (word_func hr) hf) hj
  let R (p w : ZFSet.{u}) := ∃ z ∈ Par V Y, ∃ x ∈ maps V, Pack NatSet Bin z x p ∧
    ∃ y ∈ maps V, ∃ v ∈ Wit V J, Pack Bin J y v w ∧ OffMany k r x y ∧ Rising (apply r k) y ∧
      ∃ p' ∈ Params V Y, Pack NatSet Bin z y p' ∧ ZFSet.pair p' v ∈ D
  have h1 := one_mem (V := V)
  have hN := omega_mem (M := V)
  have hb := bin_mem (V := V)
  have hJ := funsIn_mem hj hN
  have hW := funsIn_mem (idx_mem hb hj) hN
  have hP := params_mem hy
  have hM := maps_mem (V := V)
  have hZ := funsIn_mem hN hy
  have hK := trans hN hk
  have hR := trans (words_mem (V := V)) hr
  have hD := hd.1
  let E := ZFSet.pairSep R (Params V Y) (Wit V (idx Bin J))
  have hr' : Definable2 V R := by unfold R Wit Par Pack Part OffMany Rising Ray; zfdef
  refine ⟨c,hc,E,pairSep_mem hr' hP hW,
    closed_of_limit base_mem (union_mem hy hN) (idx_mem hb hj) ?_,?_⟩
  · intro p hp w hw f g _ _ hf hg h
    choose z hz x hx hpx y hym v hv hpv ho hrise q hq hpy hh using
      fun a ↦ (pair_mem_pairSep.mp (h a)).2.2
    obtain ⟨z',hz',x',hx',hp',hlz,hlx⟩ := hf.unpack
      ((mem_funsIn base_mem (union_mem hy hN)).mp hp).1 hN hb hy hN hz hx hpx
    obtain ⟨y',hy',v',hv',hw',hly,hlv⟩ := hg.unpack
      ((mem_funsIn (idx_mem hb hj) hN).mp hw).1 hb hj hN hN hym hv hpv
    obtain ⟨q',hq',hpq⟩ := pack_param hy hz' hy'
    refine pair_mem_pairSep.mpr ⟨hp,hw,z',hz',x',hx',hp',y',hy',v',hv',hw',?_,?_,q',hq',hpq,
      limit_closed base_mem (union_mem hy hN) hj hd.2.1 hq hv hq' hv'
        (hpq.lim hlz hly hpy) hlv hh⟩
    · intro s hs hs'
      obtain ⟨a,h₁,h₂⟩ := ((hlx _ hs).and (hly _ hs)).exists
      rw [← h₁,← h₂]
      exact ho a _ hs hs'
    intro s hs t ht hs' ht' hle
    obtain ⟨a,h₁,h₂⟩ := ((hly _ hs).and (hly _ ht)).exists
    rw [← h₁,← h₂]
    exact hrise a _ hs _ ht hs' ht' hle
  intro z hz x hx p hp hpack
  constructor
  · intro w hw he
    obtain ⟨_,_,z',hz',x',hx',hp',y,hym,v,hv,hpv,ho,hrise,q,hq,hpy,hh⟩ :=
      pair_mem_pairSep.mp he
    obtain rfl := Part.unique hN hy hz hz' hpack.1 hp'.1
    obtain rfl := Part.unique hb hN hx hx' hpack.2 hp'.2
    exact ⟨y,(hd.2.2 _ hz _ hym _ hq hpy).mp ⟨v,hv,hh⟩,ho,hrise,hread _ _ _ hpv⟩
  intro y hh ho hrise
  have hym := member_map hk hh
  obtain ⟨q,hq,hpy⟩ := pack_param hy hz hym
  obtain ⟨v,hv,hh'⟩ := (hd.2.2 _ hz _ hym _ hq hpy).mpr hh
  obtain ⟨w,hw,hpv⟩ := exists_pack hb hj hN hN hN subset_rfl subset_rfl hym hv
  exact ⟨w,hw,pair_mem_pairSep.mpr ⟨hp,hw,z,hz,x,hx,hpack,y,hym,v,hv,hpv,ho,hrise,
    q,hq,hpy,hh'⟩,hread _ _ _ hpv⟩

private theorem successor (hy : Y ∈ V) (hk : k ∈ NatSet) (hr : r ∈ finSeqs Bin)
    (hf : k ∈ dom r) (hj : J ∈ V) (hcj : IsCountableIn V J) (hd : Present V Y C k r J D) :
    ∃ I ∈ V, IsCountableIn V I ∧ ∃ A, Present V Y C (insert k k) r I A := by
  obtain ⟨c,hc,E,hE,hcl,hread⟩ := advance hy hk hr hf hj hd
  have hb := base_mem (V := V)
  have hY := union_mem hy omega_mem
  have hw := idx_mem bin_mem hj
  have hwc := count bin_mem hj isCountableIn_rndBinSeqs hcj
  obtain ⟨K,hK,hKc,A,hA,ha,hproj⟩ := unbounded_projection hb hY hw hwc hc hE hcl
  obtain ⟨B,hB,hb',he⟩ := both hb hY hj hK hd.1 hA hd.2.1 ha
  refine ⟨_,idx_mem hj hK,count hj hK hcj hKc,B,hB,hb',?_⟩
  intro z hz x hx p hp hpack
  rw [he _ hp,hd.2.2 _ hz _ hx _ hp hpack,hproj _ hp,L_succ hk]
  have ht := apply_mem_codomain (word_func hr) hf
  have h := hread _ hz _ hx _ hp hpack
  refine and_congr_right fun _ ↦ forall_congr' fun g ↦ forall_congr' fun hg ↦ ?_
  constructor
  · rintro ⟨w,hw,hpw,hu⟩
    obtain ⟨y,hy,ho,hr,he⟩ := h.1 _ hw hpw
    exact ⟨y,hy,ho,hr,(escapes ht (member_map hk hy) hg he).mp hu⟩
  rintro ⟨y,hy,ho,hr,hu⟩
  obtain ⟨w,hw,hpw,he⟩ := h.2 _ hy ho hr
  exact ⟨w,hw,hpw,(escapes ht (member_map hk hy) hg he).mpr hu⟩

private theorem present (hy : Y ∈ V) (hc : C ∈ V) (hcl : BiClosed V NatSet Y Bin C)
    (hk : k ∈ NatSet) (hr : r ∈ finSeqs Bin) (hf : k ⊆ dom r) :
    ∃ J ∈ V, IsCountableIn V J ∧ ∃ D, Present V Y C k r J D := by
  obtain ⟨n,rfl⟩ := mem_omega_iff.mp hk
  clear hk
  induction n with
  | zero => exact start hy hc hcl
  | succ n ih =>
    have hn := zfNat_mem_omega.{u} n
    obtain ⟨J,hj,hjc,D,hd⟩ := ih (fun _ h ↦ hf (ZFSet.mem_insert_of_mem _ h))
    exact successor hy hn hr (hf (ZFSet.mem_insert _ _)) hj hjc hd

private theorem pullback (hy : Y ∈ V) (hj : J ∈ V) (hx : x ∈ maps V) (ha : A ∈ V)
    (hcl : BiClosed V Base (Y ∪ NatSet) J A) :
    ∃ D ∈ V, BiClosed V NatSet Y J D ∧
      ∀ z ∈ Par V Y, ∀ p ∈ Params V Y, Pack NatSet Bin z x p →
        ∀ w ∈ Wit V J, (ZFSet.pair z w ∈ D ↔ ZFSet.pair p w ∈ A) := by
  let R (z w : ZFSet.{u}) := ∃ p ∈ Params V Y, Pack NatSet Bin z x p ∧ ZFSet.pair p w ∈ A
  have h1 := one_mem (V := V)
  have hX := (mem_maps.mp hx).1
  have hN := omega_mem (M := V)
  have hb := bin_mem (V := V)
  have hP := params_mem hy
  have hR : Definable2 V R := by unfold R Pack Part; zfdef
  let D := ZFSet.pairSep R (Par V Y) (Wit V J)
  refine ⟨D,pairSep_mem hR (funsIn_mem hN hy) (funsIn_mem hj hN),
    closed_of_limit hN hy hj ?_,?_⟩
  · intro z hz w hw f g _ hgg hf hg h
    choose p hp hpack hh using fun a ↦ (pair_mem_pairSep.mp (h a)).2.2
    obtain ⟨q,hq,hq'⟩ := pack_param hy hz hx
    have hl : Lim Bin (fun _ ↦ x) x := fun _ _ ↦ Eventually.of_forall fun _ ↦ rfl
    exact pair_mem_pairSep.mpr ⟨hz,hw,q,hq,hq',limit_closed base_mem (union_mem hy hN) hj
      hcl hp hgg hq hw (hq'.lim hf hl hpack) hg hh⟩
  intro z hz p hp hpack w hw
  constructor
  · intro h
    obtain ⟨_,_,q,hq,hq',hh⟩ := pair_mem_pairSep.mp h
    rwa [Pack.unique hN hb (union_mem hy hN) hp hq hpack hq']
  exact fun h ↦ pair_mem_pairSep.mpr ⟨hz,hw,p,hp,hpack,h⟩

end Presentation

/-- Closed presentation of the alternatives on the last ray, with its
coordinate selector. The relation has a countable witness domain. -/
private theorem analytic_read :
  ∀ {k r x Y C : ZFSet.{u}}, k ∈ NatSet → r ∈ finSeqs Bin → k ∈ dom r → x ∈ maps V →
    Y ∈ V → C ∈ V → BiClosed V NatSet Y Bin C →
    ∃ J ∈ V, IsCountableIn V J ∧ ∃ c ∈ funsIn V NatSet J, ∃ C' ∈ V, BiClosed V NatSet Y J C' ∧
      ∀ z ∈ funsIn V NatSet Y,
        (∀ w ∈ funsIn V J NatSet, ZFSet.pair z w ∈ C' → ∃ y ∈ L V k (M V C z) r,
          OffMany k r x y ∧ Rising (apply r k) y ∧ ReadsRay (apply r k) c w y) ∧
        (∀ y ∈ L V k (M V C z) r, OffMany k r x y → Rising (apply r k) y →
          ∃ w ∈ funsIn V J NatSet, ZFSet.pair z w ∈ C' ∧ ReadsRay (apply r k) c w y) := by
  intro k r x Y C hk hr hf hx hy hC hcl
  have hf' : k ⊆ dom r := by
    obtain ⟨i,hi⟩ := mem_omega_iff.mp hk
    obtain ⟨j,hj⟩ := mem_omega_iff.mp (word_dom hr)
    rw [hi,hj,zfNat_mem_iff] at hf
    rw [hi,hj,zfNat_subset_iff]
    exact hf.le
  obtain ⟨J,hj,hjc,D,hd⟩ := Presentation.present hy hC hcl hk hr hf'
  obtain ⟨c,hc,E,hE,hcl',hread⟩ := Presentation.advance hy hk hr hf hj hd
  have hw := Presentation.idx_mem bin_mem hj
  obtain ⟨A,hA,ha,he⟩ := Presentation.pullback hy hw hx hE hcl'
  refine ⟨_,hw,Presentation.count bin_mem hj isCountableIn_rndBinSeqs hjc,c,hc,A,hA,ha,?_⟩
  intro z hz
  obtain ⟨p,hp,hpack⟩ := Presentation.pack_param hy hz hx
  have h := hread _ hz _ hx _ hp hpack
  refine ⟨fun w hw hh ↦ h.1 _ hw ((he _ hz _ hp hpack _ hw).mp hh),?_⟩
  intro y hy ho hr
  obtain ⟨w,hw,hh,hr⟩ := h.2 _ hy ho hr
  exact ⟨w,hw,(he _ hz _ hp hpack _ hw).mpr hh,hr⟩

end TopologyByExample.OpenProblems.Resolved.TbeOp0006.MichaelZero

/-! ### Reading labels along a ray -/
namespace TopologyByExample.OpenProblems.Resolved.TbeOp0006.MichaelZero

open Forcing Forcing.TransitiveModel Forcing.ProperPreservation Forcing.PartitionForcing
  Forcing.ProperIteration Forcing.BinarySequence

variable {V : Set ZFSet.{u}} [TransitiveModel V]
  {x y z w g c j m s t A k r : ZFSet.{u}}

private theorem ray_unbounded (hy : y ∈ maps V) (hg : g ∈ omegaFunsIn V)
    (h : ReadsRay t c w y) (hu : ¬ EventuallyLeCone t y g) :
    ∀ n ∈ NatSet, ∃ m ∈ NatSet, n ⊆ m ∧ apply g m ∈ apply w (apply c m) := by
  intro n hn
  by_contra! hb
  apply hu
  refine ⟨n,hn,fun s hs hts hle ↦ ?_⟩
  have hd := mem_omega_iff.mpr (seq_dom hs)
  have he : dom s = dom s ∪ dom t := by
    ext i
    rw [ZFSet.mem_union]
    exact ⟨Or.inl,fun h ↦ h.elim id fun h' ↦ finSeqs_subset_dom_of_subset hts.1 h'⟩
  have hh := hb _ hd hle
  rw [h _ hd s hs hts he] at hh
  obtain ⟨i,hi⟩ := mem_omega_iff.mp (apply_mem_codomain (mem_omegaFunsIn.mp hg).2 hd)
  obtain ⟨j,hj⟩ := mem_omega_iff.mp (apply_mem_codomain (mem_maps.mp hy).2 hs)
  rw [hi,hj,zfNat_mem_iff] at hh
  rw [hi,hj,zfNat_subset_iff]
  exact Nat.le_of_not_gt hh

private theorem ray_reading (ht : t ∈ Bin) (h : ReadsRay t c w y) (hm : m ∈ NatSet) :
    ∃ s ∈ Bin, Ray t s ∧ dom s = m ∪ dom t ∧ apply w (apply c m) = apply y s := by
  obtain ⟨l,hl⟩ := mem_omega_iff.mp
    (union_mem_of_isOrdinal isOrdinal_omega hm (mem_omega_iff.mpr (seq_dom ht)))
  obtain ⟨r,hr,hd,htr,hh⟩ := longer ht (n := l)
    (by rw [← hl]; exact fun _ h ↦ ZFSet.mem_union.mpr (.inr h)) 0 (by decide)
  have hray : Ray t r := ⟨htr,by rw [hd]; exact hh⟩
  exact ⟨r,hr,hray,hd.trans hl.symm,h _ hm _ hr hray (hd.trans hl.symm)⟩

private theorem ray_higher (ht : t ∈ Bin) (h : ReadsRay t c w y) (hr : Rising t y)
    (hm : m ∈ NatSet) (hs : s ∈ Bin) (hrs : Ray t s) (hle : m ⊆ dom s) :
    apply w (apply c m) ⊆ apply y s := by
  obtain ⟨r,hr',hray,hd,he⟩ := ray_reading ht h hm
  rw [he]
  refine hr _ hr' _ hs hray hrs ?_
  rw [hd]
  exact fun _ he ↦ (ZFSet.mem_union.mp he).elim (fun hu ↦ hle hu)
    (fun hu ↦ finSeqs_subset_dom_of_subset hrs.1 hu)

private def ReadInterface (V : Set ZFSet.{u}) [TransitiveModel V] : Prop :=
  ∀ {k r x Y C : ZFSet.{u}}, k ∈ NatSet → r ∈ finSeqs Bin → k ∈ dom r → x ∈ maps V →
    Y ∈ V → C ∈ V → BiClosed V NatSet Y Bin C →
    ∃ J ∈ V, IsCountableIn V J ∧ ∃ c ∈ funsIn V NatSet J, ∃ C' ∈ V, BiClosed V NatSet Y J C' ∧
      ∀ z ∈ funsIn V NatSet Y,
        (∀ w ∈ funsIn V J NatSet, ZFSet.pair z w ∈ C' → ∃ y ∈ L V k (M V C z) r,
          OffMany k r x y ∧ Rising (apply r k) y ∧ ReadsRay (apply r k) c w y) ∧
        (∀ y ∈ L V k (M V C z) r, OffMany k r x y → Rising (apply r k) y →
          ∃ w ∈ funsIn V J NatSet, ZFSet.pair z w ∈ C' ∧ ReadsRay (apply r k) c w y)

private def JumpInterface (V : Set ZFSet.{u}) [TransitiveModel V] : Prop :=
  ∀ {J c Y C : ZFSet.{u}}, J ∈ V → IsCountableIn V J →
    c ∈ funsIn V ZFSet.omega J → Y ∈ V → C ∈ V → BiClosed V ZFSet.omega Y J C →
    (∀ g ∈ omegaFunsIn V, ∃ z ∈ funsIn V ZFSet.omega Y, ∃ x ∈ funsIn V J ZFSet.omega,
      ZFSet.pair z x ∈ C ∧ ∀ n ∈ ZFSet.omega, ∃ m ∈ ZFSet.omega, n ⊆ m ∧
        apply g m ∈ apply x (apply c m)) →
    (∀ n ∈ ZFSet.omega, {y | ∃ z ∈ funsIn V ZFSet.omega Y, ∃ x ∈ funsIn V J ZFSet.omega,
      ZFSet.pair z x ∈ C ∧ apply z n = y}.Finite) →
    (∀ z ∈ funsIn V ZFSet.omega Y, ∀ x ∈ funsIn V J ZFSet.omega, ZFSet.pair z x ∈ C →
      ∀ i ∈ ZFSet.omega, ∀ j ∈ ZFSet.omega, i ∈ j → apply x (apply c i) ⊆ apply x (apply c j)) →
    ∃ q ∈ omegaFunsIn V, ∀ B ∈ V, B ⊆ ZFSet.omega →
      (∀ n ∈ ZFSet.omega, ∃ m ∈ B, n ∈ m) →
      ∃ z ∈ funsIn V ZFSet.omega Y, ∃ x ∈ funsIn V J ZFSet.omega, ZFSet.pair z x ∈ C ∧
        ∀ i ∈ B, ∀ j ∈ B, i ∈ j → (∀ k ∈ B, i ∈ k → k ∉ j) → j ∈ apply x (apply c (apply q i))

private theorem ray_jump (hread : ReadInterface V) (hjump : JumpInterface V)
    (hk : k ∈ NatSet) (hr : r ∈ finSeqs Bin) (hf : k ∈ dom r) (hx : x ∈ maps V) (hA : A ∈ V)
    (hcl : ∀ y ∈ maps V, y ∉ A → ∃ p ∈ finSubsetsIn V y, ∀ z ∈ maps V, p ⊆ z → z ∉ A)
    (hs : A ⊆ maps V) (hx' : x ∈ L V (insert k k) A r) :
    ∃ q ∈ omegaFunsIn V, ∀ B ∈ V, B ⊆ NatSet → (∀ n ∈ NatSet, ∃ m ∈ B, n ∈ m) →
      ∃ y ∈ L V k A r, Rising (apply r k) y ∧
        ∀ i ∈ B, ∀ j ∈ B, i ∈ j → (∀ l ∈ B, i ∈ l → l ∉ j) →
          ∀ s ∈ Bin, Ray (apply r k) s → apply q i ⊆ dom s → j ⊆ apply y s := by
  let Y := zfNat.{u} 1
  have hY : Y ∈ V := trans omega_mem (zfNat_mem_omega 1)
  let Z := funsIn V NatSet Y
  let C := ZFSet.prod Z A
  have hZ : Z ∈ V := funsIn_mem omega_mem hY
  have hC : C ∈ V := prod_mem hZ hA
  have hm (z) (hz : z ∈ Z) : M V C z = A := by
    ext y
    exact ZFSet.mem_sep.trans ⟨fun h ↦ (ZFSet.pair_mem_prod.mp h.2).2,
      fun h ↦ ⟨hs h,ZFSet.pair_mem_prod.mpr ⟨hz,h⟩⟩⟩
  have hclosed : BiClosed V NatSet Y Bin C := by
    intro z hz y hy h
    obtain ⟨p,hp,hh⟩ := hcl y hy (fun h' ↦ h (ZFSet.pair_mem_prod.mpr ⟨hz,h'⟩))
    exact ⟨∅,empty_mem_finSubsetsIn (trans hZ hz),p,hp,fun _ _ y' hy' _ hpy' h' ↦
      hh _ hy' hpy' (ZFSet.pair_mem_prod.mp h').2⟩
  obtain ⟨J,hJ,hJc,c,hc,D,hD,hd,he⟩ := hread hk hr hf hx hY hC hclosed
  have ht := apply_mem_codomain (word_func hr) hf
  obtain ⟨q,hq,hh⟩ := hjump hJ hJc hc hY hD hd (by
    intro g hg
    obtain ⟨z,hz,hzf,_⟩ := exists_selector_of_definable omega_mem hY
      (P := fun _ a ↦ a = ∅) (by zfdef) fun _ _ ↦ ⟨_,ZFSet.mem_insert _ _,rfl⟩
    have hz' := (mem_funsIn omega_mem hY).mpr ⟨hz,hzf⟩
    obtain ⟨y,hy,ho,hrise,hu⟩ := ((L_succ hk).mp hx').2 _ hg
    obtain ⟨w,hw,hp,hw'⟩ := (he _ hz').2 y (by rw [hm z hz']; exact hy) ho hrise
    exact ⟨z,hz',w,hw,hp,ray_unbounded (hs (L_subset hk hy)) hg hw' hu⟩)
    (by
      intro n hn
      refine (finite_zfNat 1).subset ?_
      rintro _ ⟨z,hz,_,_,_,rfl⟩
      exact apply_mem_codomain ((mem_funsIn omega_mem hY).mp hz).2 hn)
    (by
      intro z hz w hw h i hi j hj hij
      obtain ⟨y,_,_,hrise,hread⟩ := (he _ hz).1 _ hw h
      obtain ⟨s,hs,hrs,hd,he⟩ := ray_reading ht hread hj
      rw [he]
      exact ray_higher ht hread hrise hi hs hrs
        (by rw [hd]; exact fun _ h ↦ ZFSet.mem_union.mpr (.inl (nle hj hij h))))
  refine ⟨q,hq,fun B hB hBN hun ↦ ?_⟩
  obtain ⟨z,hz,w,hw,hp,hj⟩ := hh _ hB hBN hun
  obtain ⟨y,hy,_,hrise,hread⟩ := (he _ hz).1 _ hw hp
  rw [hm z hz] at hy
  refine ⟨y,hy,hrise,fun i hi j hj' hij hsucc s hs hrs hle ↦ ?_⟩
  have hi' := apply_mem_codomain (mem_omegaFunsIn.mp hq).2 (hBN hi)
  have hn := apply_mem_codomain ((mem_funsIn hJ omega_mem).mp hw).2
    (apply_mem_codomain ((mem_funsIn omega_mem hJ).mp hc).2 hi')
  exact (nle hn (hj i hi j hj' hij hsucc)).trans (ray_higher ht hread hrise hi' hs hrs hle)

end TopologyByExample.OpenProblems.Resolved.TbeOp0006.MichaelZero

/-! ### Slaloms on successive rays

At a successor step, use a smaller width for the earlier rays. The values of
the resulting slalom lie in a finite power set in each coordinate. A second
slalom captures these sets while preserving unboundedness along the last ray.
-/

namespace TopologyByExample.OpenProblems.Resolved.TbeOp0006.MichaelZero.Selection

open Forcing Forcing.TransitiveModel Forcing.ProperPreservation Forcing.PartitionForcing
  Forcing.ProperIteration Forcing.BinarySequence Forcing.PPointLimit Forcing.Mathias

variable {V : Set ZFSet.{u}} [TransitiveModel V]
  {a b c d x y z e f g h i j k l m n p q r s t v A B C D P Q R X Y T U Z F γ : ZFSet.{u}}
  {w : ℕ → ℕ}

private structure Data (V : Set ZFSet.{u}) [TransitiveModel V] where
  top : Valid V (cells V)
  P : ZFSet.{u}
  A : ZFSet.{u}
  Z : ZFSet.{u}
  D : ZFSet.{u}
  F : ZFSet.{u}
  pV : P ∈ carrier V
  aV : A ∈ V
  live : ∀ x ∈ A, Live V P x
  tab : Table (poset V top) P Z D
  fV : F ∈ V
  fin : ∀ n, (slice F n).Finite
  bounds : ∀ s n x, ZFSet.pair s (ZFSet.pair n x) ∈ D → ZFSet.pair n x ∈ F

variable (H : Data V)

private noncomputable abbrev sets := powersetIn V H.Z
private noncomputable abbrev lists := funsIn V NatSet (sets H)

private theorem sets_mem : sets H ∈ V := powersetIn_mem H.tab.set
private theorem lists_mem : lists H ∈ V := funsIn_mem omega_mem (sets_mem H)

private def Allowed (γ i v : ZFSet.{u}) :=
  Narrow V γ i v ∧ ∀ x ∈ v, ZFSet.pair i x ∈ H.F

private def Can (b z m : ZFSet.{u}) :=
  ∃ q ∈ (poset V H.top).P, (poset V H.top).Le q H.P ∧
    (∀ y ∈ maps V, Live V q y → b ⊆ y) ∧
    ∀ i ∈ m, ∃ v ∈ H.Z, v ∈ apply z i ∧ ZFSet.pair q (ZFSet.pair i v) ∈ H.D

private def Ready (x m z : ZFSet.{u}) :=
  ∀ b ∈ cells V, b ⊆ x → Can H b z m

private theorem allowed_def (hγ : γ ∈ V) : Definable2 V (Allowed H γ) := by
  have hf := H.fV
  unfold Allowed
  zfdef [definable_narrow hγ]

private theorem can_def : Definable3 V (Can H) := by
  have hp := (poset V H.top).P_mem
  have hp' := (mem_carrier.mp H.pV).1
  have hm := maps_mem (V := V)
  have hz := H.tab.set
  have hd := H.tab.mem
  unfold Can
  zfdef [definable_le (poset V H.top),live_def (V := V)]

private theorem ready_def (hx : x ∈ V) : Definable2 V (Ready H x) := by
  have hc := cells_mem (V := V)
  unfold Ready
  zfdef [can_def H]

private theorem Can.mono {H : Data V} (h : Can H b z m)
    (hl : ∀ i ∈ m, apply z i ⊆ apply y i) : Can H b y m := by
  obtain ⟨q,hq,hq',hs,hd⟩ := h
  refine ⟨q,hq,hq',hs,fun i hi ↦ ?_⟩
  obtain ⟨v,hv,hv',hh⟩ := hd i hi
  exact ⟨v,hv,hl _ hi hv',hh⟩

private theorem stabilize {S : Set ZFSet.{u}} {R : ZFSet.{u} → ZFSet.{u} → Prop}
    (hS : S.Finite) (he : ∀ b ∈ cells V, b ⊆ x → ∃ y ∈ S, R b y)
    (hm : ∀ b b' y, b ⊆ b' → R b' y → R b y) :
    ∃ y ∈ S, ∀ b ∈ cells V, b ⊆ x → R b y := by
  classical
  by_contra! hn
  suffices ∃ b ∈ cells V, b ⊆ x ∧ ∀ y ∈ S, ¬ R b y by
    obtain ⟨b,hb,hbx,h⟩ := this
    obtain ⟨y,hy,hr⟩ := he b hb hbx
    exact h y hy hr
  clear he
  induction S, hS using Set.Finite.induction_on with
  | empty => exact ⟨∅,empty_mem_finSubsetsIn graph_mem,ZFSet.empty_subset _,by simp⟩
  | @insert y S _ _ ih =>
    obtain ⟨b,hb,hbx,h⟩ := ih fun z hz ↦ hn z (Set.mem_insert_of_mem _ hz)
    obtain ⟨c,hc,hcx,hn⟩ := hn y (Set.mem_insert _ _)
    refine ⟨b ∪ c,union_mem_finSubsetsIn graph_mem hb hc,
      fun _ hz ↦ (ZFSet.mem_union.mp hz).elim (fun h ↦ hbx h) (fun h ↦ hcx h),?_⟩
    rintro z (rfl|hz) hr
    · exact hn (hm _ _ _ (fun _ h ↦ ZFSet.mem_union.mpr (.inr h)) hr)
    exact h z hz (hm _ _ _ (fun _ h ↦ ZFSet.mem_union.mpr (.inl h)) hr)

private theorem next (hn : n ∈ NatSet) (hz : z ∈ lists H) (hr : Ready H x n z)
    (hw : Width V w γ) (hp : ∀ n, 1 ≤ w n) :
    ∃ y ∈ lists H, Ready H x (insert n n) y ∧ Allowed H γ n (apply y n) ∧
      ∀ i ∈ n, apply y i = apply z i := by
  obtain ⟨n,rfl⟩ := mem_omega_iff.mp hn
  let R (b v : ZFSet.{u}) := ∃ q ∈ (poset V H.top).P, (poset V H.top).Le q H.P ∧
    (∀ y ∈ maps V, Live V q y → b ⊆ y) ∧
    (∀ i ∈ zfNat n, ∃ u ∈ H.Z, u ∈ apply z i ∧ ZFSet.pair q (ZFSet.pair i u) ∈ H.D) ∧
    ZFSet.pair q (ZFSet.pair (zfNat n) v) ∈ H.D
  have he : ∀ b ∈ cells V, b ⊆ x → ∃ v ∈ slice H.F n, R b v := by
    intro b hb hbx
    obtain ⟨q,_,hq,hs,hd⟩ := hr _ hb hbx
    obtain ⟨p,hp,v,hv⟩ := H.tab.dense _ hn q hq
    refine ⟨v,H.bounds _ _ _ hv,p,hp.mem_left,hp.trans hq,
      fun y hy h ↦ hs _ hy (((le_iff H.top).mp hp).2.2 y hy h),fun i hi ↦ ?_,hv⟩
    obtain ⟨u,hu,hu',hh⟩ := hd i hi
    exact ⟨u,hu,hu',H.tab.down _ _ _ _ hh hp⟩
  obtain ⟨v,hv,hh⟩ := stabilize (H.fin n) he (by
    rintro b c v hbc ⟨q,hq,hq',hs,hd⟩
    exact ⟨q,hq,hq',fun y hy h ↦ hbc.trans (hs y hy h),hd⟩)
  obtain ⟨_,_,_,_,_,hv'⟩ := hh ∅ (empty_mem_finSubsetsIn graph_mem) (ZFSet.empty_subset _)
  have hvZ := (H.tab.sub _ _ _ hv').2.2
  have hvV := trans H.tab.set hvZ
  have hvS : ({v} : ZFSet.{u}) ∈ sets H := (mem_powersetIn H.tab.set).mpr
    ⟨singleton_mem hvV,fun _ h ↦ (ZFSet.mem_singleton.mp h).symm ▸ hvZ⟩
  obtain ⟨hz,hzf⟩ := (mem_funsIn omega_mem (sets_mem H)).mp hz
  have hnV := trans (omega_mem (M := V)) hn
  obtain ⟨y,hy,hyf,he⟩ := exists_selector_of_definable omega_mem (sets_mem H)
    (P := fun i u ↦ (i = zfNat n → u = {v}) ∧ (i ≠ zfNat n → u = apply z i))
    (by zfdef) fun i hi ↦ by
      by_cases h : i = zfNat n
      · exact ⟨_,hvS,fun _ ↦ rfl,fun h' ↦ (h' h).elim⟩
      exact ⟨_,apply_mem_codomain hzf hi,fun h' ↦ (h h').elim,fun _ ↦ rfl⟩
  have h₀ := (he _ hn).1 rfl
  have h₁ : ∀ i ∈ zfNat n, apply y i = apply z i := fun i hi ↦
    (he _ (isOrdinal_omega.isTransitive _ hn hi)).2 (fun h ↦ ZFSet.mem_irrefl _ (h ▸ hi))
  refine ⟨y,(mem_funsIn omega_mem (sets_mem H)).mpr ⟨hy,hyf⟩,?_,?_,h₁⟩
  · intro b hb hbx
    obtain ⟨q,hq,hq',hs,hd,hv'⟩ := hh _ hb hbx
    refine ⟨q,hq,hq',hs,fun i hi ↦ ?_⟩
    rcases ZFSet.mem_insert_iff.mp hi with rfl|hi
    · exact ⟨v,hvZ,by rw [h₀]; exact ZFSet.mem_singleton.mpr rfl,hv'⟩
    rw [h₁ _ hi]
    exact hd _ hi
  rw [h₀]
  refine ⟨(narrow_iff hw (singleton_mem hvV) n).mpr ?_,fun u hu ↦ ?_⟩
  · exact le_trans (b := (1 : ℕ∞))
      (Set.encard_le_one_iff_subsingleton.mpr (fun _ ha _ hb ↦
        (ZFSet.mem_singleton.mp ha).trans (ZFSet.mem_singleton.mp hb).symm))
      (by exact_mod_cast hp n)
  rw [ZFSet.mem_singleton.mp hu]
  exact hv

private noncomputable def options (γ : ZFSet.{u}) :=
  ZFSet.pairSep (Allowed H γ) NatSet (sets H)

private theorem options_mem (hγ : γ ∈ V) : options H γ ∈ V :=
  pairSep_mem (allowed_def H hγ) omega_mem (sets_mem H)

private theorem options_fin (γ : ZFSet.{u}) (n : ℕ) : (slice (options H γ) n).Finite := by
  let f (v : ZFSet.{u}) := {x | x ∈ v}
  have he : Function.Injective f := fun _ _ h ↦ ZFSet.ext fun x ↦ Set.ext_iff.mp h x
  refine Set.Finite.of_finite_image ((H.fin n).powerset.subset ?_) he.injOn
  rintro _ ⟨v,hv,rfl⟩
  exact fun _ h ↦ (pair_mem_pairSep.mp hv).2.2.2 _ h

private noncomputable def rel (γ : ZFSet.{u}) :=
  ZFSet.pairSep (fun z x ↦ z ⊆ options H γ ∧
    ∀ b ∈ cells V, b ⊆ x → (∃ y ∈ H.A, b ⊆ y) ∧ ∀ m ∈ NatSet, Can H b z m)
    (lists H) (maps V)

private theorem rel_mem (hγ : γ ∈ V) : rel H γ ∈ V := by
  have hc := cells_mem (V := V)
  have ha := H.aV
  have ho := options_mem H hγ
  exact pairSep_mem (by zfdef [can_def H]) (lists_mem H) maps_mem

private theorem base (hx : x ∈ H.A) (hw : Width V w γ) (hp : ∀ n, 1 ≤ w n) :
    ∃ z ∈ lists H, x ∈ M V (rel H γ) z := by
  have hxV := trans H.aV hx
  obtain ⟨z,hz,hzf,-⟩ := exists_selector_of_definable omega_mem (sets_mem H)
    (P := fun _ v ↦ v = ∅) (by zfdef) fun _ _ ↦
      ⟨_,(mem_powersetIn H.tab.set).mpr ⟨empty_mem V,ZFSet.empty_subset _⟩,rfl⟩
  obtain ⟨f,hf,hff,hf₀,hf'⟩ := exists_sequence_of_definable (lists_mem H)
    ((mem_funsIn omega_mem (sets_mem H)).mpr ⟨hz,hzf⟩)
    (R := fun n z y ↦ Ready H x n z → Ready H x (insert n n) y ∧ Allowed H γ n (apply y n) ∧
      ∀ i ∈ n, apply y i = apply z i)
    (by zfdef [ready_def H hxV,allowed_def H hw.mem]) fun n hn z hz ↦ by
      by_cases hr : Ready H x n z
      · obtain ⟨y,hy,h⟩ := next H hn hz hr hw hp
        exact ⟨y,hy,fun _ ↦ h⟩
      exact ⟨z,hz,fun h ↦ (hr h).elim⟩
  have hr : ∀ n ∈ NatSet, Ready H x n (apply f n) := by
    intro n hn
    obtain ⟨n,rfl⟩ := mem_omega_iff.mp hn
    clear hn
    induction n with
    | zero =>
      intro b hb hbx
      obtain ⟨q,hq,hs⟩ := shrink H.top H.pV (H.live x hx) hb hbx
      exact ⟨q,hq.mem_left,hq,fun _ _ h ↦ ((hs _).mp h).2,fun _ h ↦ (ZFSet.notMem_empty _ h).elim⟩
    | succ n ih => exact (hf' _ (zfNat_mem_omega n) ih).1
  have hval (n) (hn : n ∈ NatSet) :=
    ((mem_funsIn omega_mem (sets_mem H)).mp (apply_mem_codomain hff hn)).2
  obtain ⟨y,hy,hyf,he⟩ := exists_selector_of_definable omega_mem (sets_mem H)
    (P := fun i u ↦ u = apply (apply f (insert i i)) i) (by zfdef) fun i hi ↦
      ⟨_,apply_mem_codomain (hval _ (ZFSet.omega_succ hi)) hi,rfl⟩
  have he' : ∀ n ∈ NatSet, ∀ i ∈ n, apply y i = apply (apply f n) i := by
    intro n hn
    obtain ⟨n,rfl⟩ := mem_omega_iff.mp hn
    clear hn
    induction n with
    | zero => exact fun i hi ↦ (ZFSet.notMem_empty i hi).elim
    | succ n ih =>
      intro i hi
      have hn := zfNat_mem_omega.{u} n
      rcases ZFSet.mem_insert_iff.mp hi with rfl|hi
      · exact he _ hn
      exact (ih i hi).trans ((hf' _ hn (hr _ hn)).2.2 i hi).symm
  have hy' := (mem_funsIn omega_mem (sets_mem H)).mpr ⟨hy,hyf⟩
  exact ⟨y,hy',ZFSet.mem_sep.mpr ⟨(H.live x hx).1,pair_mem_pairSep.mpr
    ⟨hy',(H.live x hx).1,fun u hu ↦ by
      obtain ⟨i,hi,v,hv,rfl⟩ := ZFSet.mem_prod.mp (hyf.1 hu)
      refine pair_mem_pairSep.mpr ⟨hi,hv,?_⟩
      rw [(pair_mem_iff_eq_apply hyf hi).mp hu,he i hi]
      exact (hf' _ hi (hr _ hi)).2.1,
      fun b hb hbx ↦ ⟨⟨x,hx,hbx⟩,fun m hm ↦ (hr m hm b hb hbx).mono
        fun i hi ↦ by rw [he' m hm i hi]⟩⟩⟩⟩


private theorem closed (γ : ZFSet.{u}) : BiClosed V NatSet (sets H) Bin (rel H γ) := by
  intro z hz x hx h
  have hxV := (mem_maps.mp hx).1
  obtain ⟨hzV,hzf⟩ := (mem_funsIn omega_mem (sets_mem H)).mp hz
  by_contra! hh
  refine h (pair_mem_pairSep.mpr ⟨hz,hx,fun v hv ↦ ?_,fun b hb hbx ↦ ?_⟩)
  · obtain ⟨_,_,_,_,hs,_,he⟩ := hh _ (singleton_mem_finSubsetsIn hzV hv) _
      (empty_mem_finSubsetsIn hxV)
    exact (pair_mem_pairSep.mp he).2.2.1 (hs (ZFSet.mem_singleton.mpr rfl))
  have hb' := (mem_finSubsetsIn_iff hxV).mpr ⟨hbx,finite_of_mem_finSubsetsIn graph_mem hb⟩
  constructor
  · obtain ⟨_,_,_,_,_,hs,he⟩ := hh _ (empty_mem_finSubsetsIn hzV) _ hb'
    exact ((pair_mem_pairSep.mp he).2.2.2 _ hb hs).1
  intro m hm
  obtain ⟨p,hp,hp'⟩ := exists_mem_finSubsetsIn hzV
    ((finite_of_mem_omega hm).image fun i ↦ ZFSet.pair i (apply z i)) (by
      rintro _ ⟨i,hi,rfl⟩
      exact (pair_mem_iff_eq_apply hzf (isOrdinal_omega.isTransitive _ hm hi)).mpr rfl)
  obtain ⟨z',hz',_,_,hs,hs',he⟩ := hh _ hp _ hb'
  refine (((pair_mem_pairSep.mp he).2.2.2 _ hb hs').2 m hm).mono fun i hi ↦ ?_
  rw [apply_eq_of_mem (isFunction_of_isFunc ((mem_funsIn omega_mem (sets_mem H)).mp hz').2)
    (hs ((hp' _).mpr ⟨i,hi,rfl⟩))]

private theorem combine {w' : ℕ → ℕ} {γ' : ZFSet.{u}}
    (hw : Width V w γ) (hw' : Width V w' γ') (hb : ∀ n, w' n * w' n ≤ w n)
    (ht : Slim V (sets H) w' T) (hs : T ⊆ options H γ') :
    ∃ y ∈ lists H, y ⊆ options H γ ∧
      ∀ z ∈ lists H, z ⊆ T → M V (rel H γ') z ⊆ M V (rel H γ) y := by
  classical
  have hT := ht.mem
  have hS := sets_mem H
  have hZ := H.tab.set
  let K (i u : ZFSet.{u}) := ∀ v ∈ H.Z,
    v ∈ u ↔ ∃ a ∈ sets H, ZFSet.pair i a ∈ T ∧ v ∈ a
  obtain ⟨y,hy,hyf,he⟩ := exists_selector_of_definable omega_mem hS
    (P := K) (by unfold K; zfdef) fun i hi ↦ by
      have hiV := trans (omega_mem (M := V)) hi
      let u := ZFSet.sep (fun v ↦ ∃ a ∈ sets H, ZFSet.pair i a ∈ T ∧ v ∈ a) H.Z
      exact ⟨u,(mem_powersetIn hZ).mpr ⟨sep_mem_of_definable (by zfdef) hZ,ZFSet.sep_subset⟩,
        fun v hv ↦ ZFSet.mem_sep.trans (and_iff_right hv)⟩
  have hy' := (mem_funsIn omega_mem hS).mpr ⟨hy,hyf⟩
  have ho : y ⊆ options H γ := by
    intro p hp
    obtain ⟨i,hi,a,ha,rfl⟩ := ZFSet.mem_prod.mp (hyf.1 hp)
    obtain ⟨n,rfl⟩ := mem_omega_iff.mp hi
    have hall (v) (hv : v ∈ a) : ∃ b ∈ slice T n, v ∈ b := by
      obtain ⟨b,-,hb,hv'⟩ := (he _ hi v (((mem_powersetIn hZ).mp ha).2 hv)).mp
        (by rwa [← (pair_mem_iff_eq_apply hyf hi).mp hp])
      exact ⟨b,hb,hv'⟩
    refine pair_mem_pairSep.mpr ⟨hi,ha,(narrow_iff hw ((mem_powersetIn hZ).mp ha).1 n).mpr ?_,
      fun v hv ↦ ?_⟩
    · have hfin := Set.encard_ne_top_iff.mp (ne_top_of_le_ne_top
        (ENat.natCast_ne_top _) (ht.bound n))
      have hle := encard_biUnion_le hfin.toFinset (fun b ↦ {x | x ∈ b})
        (d := w' n) fun b hb ↦ by
          have h := pair_mem_pairSep.mp (hs (hfin.mem_toFinset.mp hb))
          exact (narrow_iff hw' (trans hS h.2.1) n).mp h.2.2.1
      refine (Set.encard_le_encard (s := {x | x ∈ a}) ?_).trans (hle.trans ?_)
      · intro v hv
        obtain ⟨b,hb,hv⟩ := hall v hv
        exact Set.mem_iUnion₂.mpr ⟨b,hfin.mem_toFinset.mpr hb,hv⟩
      rw [← Set.encard_coe_eq_coe_finsetCard,Set.Finite.coe_toFinset]
      exact (mul_le_mul_left (ht.bound n) _).trans (by exact_mod_cast hb n)
    obtain ⟨b,hb,hv⟩ := hall v hv
    exact (pair_mem_pairSep.mp (hs hb)).2.2.2 _ hv
  refine ⟨y,hy',ho,fun z hz hzt x hx ↦ ?_⟩
  obtain ⟨hx,hxz⟩ := ZFSet.mem_sep.mp hx
  refine ZFSet.mem_sep.mpr ⟨hx,pair_mem_pairSep.mpr ⟨hy',hx,ho,fun b hb hbx ↦ ?_⟩⟩
  obtain ⟨h₁,h₂⟩ := (pair_mem_pairSep.mp hxz).2.2.2 b hb hbx
  refine ⟨h₁,fun m hm ↦ (h₂ m hm).mono fun i hi v hv ↦ ?_⟩
  have hi' := isOrdinal_omega.isTransitive _ hm hi
  have hzf := ((mem_funsIn omega_mem hS).mp hz).2
  have ha := apply_mem_codomain hzf hi'
  exact (he _ hi' v (((mem_powersetIn hZ).mp ha).2 hv)).mpr
    ⟨_,ha,hzt ((pair_mem_iff_eq_apply hzf hi').mpr rfl),hv⟩

private def Beats (c g x : ZFSet.{u}) :=
  ∀ n ∈ NatSet, ∃ m ∈ NatSet, n ⊆ m ∧ apply g m ∈ apply x (apply c m)

private def Same (k r x y : ZFSet.{u}) :=
  ∀ s ∈ Bin, (∀ i ∈ k, ¬ Ray (apply r i) s) → apply x s = apply y s

private theorem promote (ht : dom t ∈ NatSet) (hk : k ∈ dom t) (hd : Spread t r)
    (he : Same k r y z) (ho : OffMany k r x y) (hr : Rising (apply r k) y)
    (hn : ¬ EventuallyLeCone (apply r k) y g) :
    OffMany k r x z ∧ Rising (apply r k) z ∧ ¬ EventuallyLeCone (apply r k) z g := by
  have ha : ∀ s ∈ Bin, Ray (apply r k) s → apply y s = apply z s := by
    intro s hs hr
    refine he s hs fun j hj hr' ↦ ZFSet.mem_irrefl k ?_
    exact hd.2.2 j (nle ht hk hj) k hk s hs hr' hr ▸ hj
  refine ⟨fun s hs hs' ↦ (ho s hs hs').trans
    (he s hs fun i hi ↦ hs' i (ZFSet.mem_insert_of_mem _ hi)),?_,?_⟩
  · intro s hs t ht hr' ht' hst
    rw [← ha _ hs hr',← ha _ ht ht']
    exact hr _ hs _ ht hr' ht' hst
  rintro ⟨m,hm,h⟩
  exact hn ⟨m,hm,fun s hs hr' hl ↦ by rw [ha _ hs hr']; exact h _ hs hr' hl⟩

private theorem select (ha : ReadInterface V)
    (ht : t ∈ finSeqs Bin) (hr : r ∈ finSeqs Bin) (hd : Spread t r)
    (hk : k ∈ NatSet) (hl : k ⊆ dom t) (hx : x ∈ L V k H.A r)
    (hw : Width V w γ) (hg : Grows w) (hp : ∀ n, 1 ≤ w n) :
    ∃ z ∈ lists H, ∃ y ∈ L V k (M V (rel H γ) z) r, Same k r x y := by
  obtain ⟨k,rfl⟩ := mem_omega_iff.mp hk
  clear hk
  induction k generalizing x w γ with
  | zero =>
    obtain ⟨z,hz,hxz⟩ := base H (L_subset ZFSet.omega_zero hx) hw hp
    exact ⟨z,hz,x,by rw [show (zfNat 0 : ZFSet.{u}) = ∅ from rfl,L_zero]; exact hxz,
      fun _ _ _ ↦ rfl⟩
  | succ k ih =>
    have hk := zfNat_mem_omega.{u} k
    have hk' := zfNat_mem_omega.{u} (k+1)
    have hkt : zfNat k ∈ dom t := hl (ZFSet.mem_insert _ _)
    have hkr : zfNat k ∈ dom r := by rwa [dom_eq_of_isFunc hd.1]
    obtain ⟨w',γ',hw',hg',hp',hb⟩ := hw.exists_root hg hp
    have hxV := (H.live _ (L_subset hk' hx)).1
    obtain ⟨J,hJ,hjc,c,hc,C,hC,hcl,hc'⟩ := ha hk hr hkr hxV (sets_mem H)
      (rel_mem H hw'.mem) (closed H γ')
    let F := options H γ'
    have hF : F ∈ V := options_mem H hw'.mem
    have hu : ∀ g ∈ omegaFunsIn V, ∃ z ∈ lists H, ∃ y ∈ funsIn V J NatSet,
        ZFSet.pair z y ∈ C ∧ Beats c g y := by
      intro g hg
      obtain ⟨y,hy,ho,hry,hn⟩ := ((L_succ hk).mp hx).2 _ hg
      obtain ⟨z,hz,y',hy',he⟩ := ih hw' hg' hp' (nle (word_dom ht) hkt) hy
      obtain ⟨ho',hry',hn'⟩ := promote (word_dom ht) hkt hd he ho hry hn
      obtain ⟨u,hu,h,hread⟩ := (hc' z hz).2 y' hy' ho' hry'
      exact ⟨z,hz,u,hu,h,ray_unbounded (ZFSet.mem_sep.mp (L_subset hk hy')).1 hg hread hn'⟩
    have hsub : ∀ z ∈ lists H, ∀ y ∈ funsIn V J NatSet, ZFSet.pair z y ∈ C → z ⊆ F := by
      intro z hz y hy h
      obtain ⟨v,hv,-⟩ := (hc' z hz).1 y hy h
      exact (pair_mem_pairSep.mp (ZFSet.mem_sep.mp (L_subset hk hv)).2).2.2.1
    obtain ⟨T,hT,hTF,hcap⟩ := slalom_project hJ hjc hc (sets_mem H) hC hcl hu hF
      (options_fin H γ') hsub hw' hg' hp'
    obtain ⟨z,hz,_,hinc⟩ := combine H hw hw' (fun n ↦ by
      rw [← pow_two]
      exact (Nat.pow_le_pow_right (hp' n) (by decide : 2 ≤ 4)).trans (hb n)) hT hTF
    have hall : ∀ g ∈ omegaFunsIn V, ∃ y ∈ L V (zfNat k) (M V (rel H γ) z) r,
        OffMany (zfNat k) r x y ∧ Rising (apply r (zfNat k)) y ∧
          ¬ EventuallyLeCone (apply r (zfNat k)) y g := by
      intro g hg
      obtain ⟨u,hu,v,hv,h,hut,hb⟩ := hcap g hg
      obtain ⟨y,hy,ho,hry,hread⟩ := (hc' u hu).1 v hv h
      refine ⟨y,L_mono hk (hinc _ hu hut) hy,ho,hry,?_⟩
      rintro ⟨m,hm,he⟩
      have hrt := apply_mem_codomain hd.1 hkt
      obtain ⟨i,hi,hle,hi'⟩ := hb _ (union_mem_of_isOrdinal isOrdinal_omega hm
        (mem_omega_iff.mpr (seq_dom hrt)))
      obtain ⟨s,hs,hrs,hds,hrv⟩ := ray_reading hrt hread hi
      have heq : dom s = i := by
        rw [hds]
        exact ZFSet.ext fun j ↦ ZFSet.mem_union.trans
          ⟨fun h ↦ h.elim id (fun h' ↦ hle (ZFSet.mem_union.mpr (.inr h'))),Or.inl⟩
      rw [hrv] at hi'
      have hle' := he s hs hrs (by rw [heq]; exact fun _ h ↦ hle (ZFSet.mem_union.mpr (.inl h)))
      rw [heq] at hle'
      exact ZFSet.mem_irrefl _ (hle' hi')
    obtain ⟨y,hy,ho,-⟩ := hall _ (mem_omegaFunsIn.mpr ⟨hw.mem,hw.func⟩)
    refine ⟨z,hz,y,(L_succ hk).mpr ⟨hy,fun g hg ↦ ?_⟩,ho⟩
    obtain ⟨u,hu,hoe,h⟩ := hall _ hg
    exact ⟨u,hu,fun s hs hs' ↦ (ho _ hs hs').symm.trans (hoe _ hs hs'),h⟩

private theorem approximates (hy : y ∈ M V (rel H γ) z) :
    Live V H.P y ∧ ∀ s ∈ Bin, ∃ x ∈ H.A, apply y s = apply x s := by
  obtain ⟨hy,hr⟩ := ZFSet.mem_sep.mp hy
  have hc := (pair_mem_pairSep.mp hr).2.2.2
  refine ⟨⟨hy,fun b hb hby ↦ ?_⟩,fun s hs ↦ ?_⟩
  · obtain ⟨x,hx,hbx⟩ := (hc b hb hby).1
    exact (H.live _ hx).2 b hb hbx
  have hh := (pair_mem_iff_eq_apply (mem_maps.mp hy).2 hs).mpr rfl
  obtain ⟨x,hx,h⟩ := (hc _ (singleton_mem_finSubsetsIn graph_mem
    ((mem_maps.mp hy).2.1 hh)) (fun _ h ↦ (ZFSet.mem_singleton.mp h).symm ▸ hh)).1
  exact ⟨x,hx,(pair_mem_iff_eq_apply (H.live _ hx).func hs).mp
    (h (ZFSet.mem_singleton.mpr rfl))⟩

private theorem new_patch (ht : t ∈ finSeqs Bin) (ha : Patch V H.P ∅ t H.A)
    (hw : Width V w γ) (hg : Grows w) (hp : ∀ n, 1 ≤ w n)
    (hana : ReadInterface V) :
    ∃ z ∈ lists H, z ⊆ options H γ ∧ Patch V H.P ∅ t (M V (rel H γ) z) := by
  obtain ⟨_,hk,_,r,hr,hd,⟨x,_,hx⟩,hoff⟩ := ha
  obtain ⟨z,hz,y,hy,-⟩ := select H hana ht hr hd hk subset_rfl hx hw hg hp
  obtain ⟨hy',h⟩ := ZFSet.mem_sep.mp (L_subset hk hy)
  have hzV := trans (lists_mem H) hz
  have hc := rel_mem H hw.mem
  refine ⟨z,hz,(pair_mem_pairSep.mp h).2.2.1,(mem_powersetIn maps_mem).mpr
    ⟨sep_mem_of_definable (by zfdef) maps_mem,ZFSet.sep_subset⟩,hk,
    fun y hy ↦ ⟨(approximates H hy).1,ZFSet.empty_subset _⟩,r,hr,hd,⟨y,hy',hy⟩,?_⟩
  intro s hs ho a ha b hb
  obtain ⟨u,hu,hua⟩ := (approximates H ha).2 s hs
  obtain ⟨v,hv,hvb⟩ := (approximates H hb).2 s hs
  exact hua.trans ((hoff s hs ho u hu v hv).trans hvb.symm)

private theorem decider (hana : ReadInterface V)
    (he : Valid V (cells V)) : Decider he := by
  intro P hP t ht F hF hf Z D hd hdf w γ hw hg
  obtain ⟨A,hA,ha⟩ := (Fusion.frame he).any hP ht
  change Patch V P ∅ t A at ha
  let H : Data V := ⟨he,P,A,Z,D,F,hP,((mem_powersetIn maps_mem).mp hA).1,
    fun _ hx ↦ (ha.live hx).1,hd,hF,hf,hdf⟩
  have hγ := hw.mem
  obtain ⟨δ,hδ⟩ := exists_width (V := V) (c := fun n ↦ w n + 1)
    (R := fun i j ↦ j = insert (apply γ i) (apply γ i)) (by zfdef) fun i j ↦ by
      rw [hw.apply_eq]
      exact (show zfNat.{u} j = zfNat (w i + 1) ↔ _ from zfNat_injective.eq_iff)
  obtain ⟨z,hz,hzo,hpatch⟩ := new_patch H ht ha hδ (fun k ↦ by
    obtain ⟨m,hm⟩ := hg k
    exact ⟨m,fun n hn ↦ Nat.le_succ_of_le (hm n hn)⟩) (fun _ ↦ Nat.succ_pos _) hana
  obtain ⟨hzV,hzf⟩ := (mem_funsIn omega_mem (sets_mem H)).mp hz
  have hZ := H.tab.set
  let U := ZFSet.pairSep (fun i u ↦ u ∈ apply z i) NatSet H.Z
  have hU : U ∈ V := pairSep_mem (by zfdef) omega_mem hZ
  have hsub : U ⊆ ZFSet.prod NatSet H.Z := by
    intro u hu
    obtain ⟨i,hi,v,hv,rfl,-⟩ := ZFSet.mem_pairSep.mp hu
    exact ZFSet.pair_mem_prod.mpr ⟨hi,hv⟩
  refine ⟨_,hpatch.1,hpatch,U,(mem_powersetIn (prod_mem omega_mem hZ)).mpr ⟨hU,hsub⟩,
    fun i hi ↦ ?_,fun y hy b hb hby m hm ↦ ?_⟩
  · have hv := ((mem_powersetIn hZ).mp (apply_mem_codomain hzf hi)).2
    have hsec : sectionOf U i = apply z i := ZFSet.ext fun v ↦
      mem_sectionOf.trans (pair_mem_pairSep.trans
        ⟨fun h ↦ h.2.2,fun h ↦ ⟨hi,hv h,h⟩⟩)
    rw [hsec]
    obtain ⟨i,rfl⟩ := mem_omega_iff.mp hi
    obtain ⟨n,-,hn,hinj⟩ := (pair_mem_pairSep.mp
      (hzo ((pair_mem_iff_eq_apply hzf hi).mpr rfl))).2.2.1
    rw [hw.apply_eq]
    rwa [hδ.eq hn] at hinj
  obtain ⟨q,hq,hl,hh,hd'⟩ :=
    ((pair_mem_pairSep.mp (ZFSet.mem_sep.mp hy).2).2.2.2 b hb hby).2 m hm
  refine ⟨q,hq,hl,hh,fun i hi ↦ ?_⟩
  obtain ⟨u,hu,hu',h⟩ := hd' _ hi
  exact ⟨u,hu,pair_mem_pairSep.mpr ⟨isOrdinal_omega.isTransitive _ hm hi,hu,hu'⟩,h⟩

end TopologyByExample.OpenProblems.Resolved.TbeOp0006.MichaelZero.Selection

namespace TopologyByExample.OpenProblems.Resolved.TbeOp0006

open Forcing Forcing.TransitiveModel MichaelZero

private theorem consistency_of_reading
    (read : ∀ V : Set ZFSet.{0}, ∀ [TransitiveModel V], ReadInterface V) :
    Nonempty (ConsistentWithZFC (AlternativesIn (Set.univ : Set ZFSet.{0}))) := by
  refine consistent_of_density (supplies_first (fun _ _ ↦ top_valid)
    (fun M ↦ MichaelZero.good M _ (Selection.decider (read _) _)) ?_)
  intro V _
  refine capture ?_
  intro k hk r hr hf x hx A ha hcl hs hx'
  exact ray_jump (read V) (@jump_project V _) hk hr hf hx ha hcl hs hx'

/-- The hypothesis of `disproved` holds in a countable transitive model of ZFC. -/
public noncomputable def consistent :
    ConsistentWithZFC (AlternativesIn (Set.univ : Set ZFSet.{0})) :=
  Classical.choice (consistency_of_reading fun V _ ↦ @MichaelZero.analytic_read V _)

end TopologyByExample.OpenProblems.Resolved.TbeOp0006
