/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.CoherentTree.Poset
public import TopologyByExample.Forcing.HechlerSouslin.Colour
public import TopologyByExample.Forcing.CompactLSpaces.CommonPoints
public import TopologyByExample.Forcing.CompactLSpaces.SouslinThin
public import TopologyByExample.Forcing.GenericLSpace.KeepingOrder
import TopologyByExample.Forcing.CohenSymmetry.Finite
import TopologyByExample.Forcing.Examples.MartinAxiomConsequences
import TopologyByExample.Forcing.PartitionForcing.Slalom
import TopologyByExample.Forcing.TreeIteration.SouslinDistributive
import TopologyByExample.Forcing.TreePoset.Params
import TopologyByExample.Forcing.TreePoset.Promise
import all TopologyByExample.Forcing.CoherentTree.Poset
import all TopologyByExample.Forcing.HechlerSouslin.Trees

/-!
# The specialising poset of a Souslin tree keeps the systems of sequences of nodes

The specialising poset of a Souslin tree `T` consists of the finite partial colourings of `T` by
natural numbers in which different comparable elements have different colours. Let `S` be a set of
nodes which split, such that the systems of finite sequences of nodes are tight. Then the poset
keeps these systems. For let `K` be a countable elementary submodel of height `δ`, and let `r` be a
condition which is paired with an object through `(δ, t)`. The elements of `T` coloured by `r` which
are not in `K` form a finite set `ρ`. The submodel has a condition which contains the part of `r`
in `K`, is paired with an object approximating `(δ, t)`, and colours only elements outside this part
which are incomparable with the elements of `ρ`. This condition is compatible with `r`.

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver.
-/

public section

universe u

namespace TopologyByExample.Forcing

open TransitiveModel Runs Approximation CoherentTree PPointLimit
open TopologyByExample.Forcing.CompactLSpaces

variable {V : Set ZFSet.{u}} [TransitiveModel V] {S T b x y : ZFSet.{u}}

/-- The pairs of different elements of `T` of which the first is contained in the second. -/
@[expose] noncomputable def strictIncl (T : ZFSet.{u}) : ZFSet.{u} :=
  ZFSet.pairSep (fun x y ↦ x ⊆ y ∧ x ≠ y) T T

theorem mem_strictIncl : ZFSet.pair x y ∈ strictIncl T ↔ x ∈ T ∧ y ∈ T ∧ x ⊆ y ∧ x ≠ y := by
  refine ZFSet.mem_pairSep.trans ⟨?_, fun ⟨ha, hb, h⟩ ↦ ⟨x, ha, y, hb, rfl, h⟩⟩
  rintro ⟨_, ha, _, hb, he, h⟩
  obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp he
  exact ⟨ha, hb, h⟩

theorem strictIncl_mem (hT : T ∈ V) : strictIncl T ∈ V :=
  pairSep_mem (((PureDelta0.subset 0 1).and (PureDelta0.eq 0 1).not).toDefinablePred.of_iff
    fun _ _ ↦ Iff.rfl) hT hT

/-- A Souslin tree with strict inclusion is a thin order. -/
theorem thinOrder_strictIncl (hT : T ∈ V) (h : IsBinarySouslinTreeIn V T) :
    ThinOrder V T (strictIncl T) := by
  have ht := isThinTree_of_souslin hT h hT fun _ h ↦ h
  have hi {x y : ZFSet.{u}} (h : ZFSet.pair x y ∈ strictIncl T) : ZFSet.pair x y ∈ incl T :=
    mem_incl.mpr ⟨(mem_strictIncl.mp h).1, (mem_strictIncl.mp h).2.1, (mem_strictIncl.mp h).2.2.1⟩
  have hs {x y : ZFSet.{u}} (h : ZFSet.pair x y ∈ incl T) (hne : x ≠ y) :
      ZFSet.pair x y ∈ strictIncl T :=
    mem_strictIncl.mpr ⟨(mem_incl.mp h).1, (mem_incl.mp h).2.1, (mem_incl.mp h).2.2, hne⟩
  refine ⟨fun x h ↦ (mem_strictIncl.mp h).2.2.2 rfl, fun x y z hxy hyz ↦ ?_,
    fun x y z hxz hyz ↦ ?_, fun y hy ↦ ?_, fun C hC hCT hc ↦ ht.chain C hC hCT fun x hx y hy ↦ ?_⟩
  · obtain ⟨hx, hy, hxy, hne⟩ := mem_strictIncl.mp hxy
    obtain ⟨-, hz, hyz, -⟩ := mem_strictIncl.mp hyz
    exact mem_strictIncl.mpr ⟨hx, hz, fun _ h ↦ hyz (hxy h), fun he ↦
      hne (ZFSet.ext fun w ↦ ⟨fun h ↦ hxy h, fun h ↦ he ▸ hyz h⟩)⟩
  · by_cases hne : x = y
    · exact .inl hne
    · obtain ⟨hx, hz, -⟩ := mem_strictIncl.mp hxz
      exact .inr ((ht.tree x hx y (mem_strictIncl.mp hyz).1 z hz (hi hxz) (hi hyz)).imp (hs · hne)
        (hs · (Ne.symm hne)))
  · have hyV := trans hT hy
    have hm : ZFSet.sep (fun x ↦ ZFSet.pair x y ∈ strictIncl T) T ∈ V := sep_mem_of_definable
      (((PureDelta0.pair_mem 0 1 2).toDefinable1 (M := V) [y, strictIncl T]
        (by simp [hyV, strictIncl_mem hT])).of_iff fun _ _ ↦ Iff.rfl) hT
    have hm' : ZFSet.sep (fun x ↦ ZFSet.pair x y ∈ incl T) T ∈ V := sep_mem_of_definable
      (((PureDelta0.pair_mem 0 1 2).toDefinable1 (M := V) [y, incl T]
        (by simp [hyV, incl_mem hT])).of_iff fun _ _ ↦ Iff.rfl) hT
    exact hasInjectionIn_trans hm hm' omega_mem (hasInjectionIn_of_subset hm fun x hx ↦
      ZFSet.mem_sep.mpr ⟨(ZFSet.mem_sep.mp hx).1, hi (ZFSet.mem_sep.mp hx).2⟩) (ht.below y hy)
  · by_cases hne : x = y
    · exact .inl (hne ▸ ht.refl x (hCT hx))
    · exact (hc x hx y hy hne).imp hi hi

/-- The specialising poset of a Souslin tree. -/
noncomputable abbrev specialisingPoset (V : Set ZFSet.{u}) [TransitiveModel V] {T : ZFSet.{u}}
    (hT : T ∈ V) : ForcingPoset V :=
  colourPoset V T (strictIncl T) hT (strictIncl_mem hT)

section Souslin

variable (hT : T ∈ V) (h : IsBinarySouslinTreeIn V T)
include h

/-- The specialising poset of a Souslin tree is ccc. -/
theorem hasCCC_specialisingPoset : HasCCC V (specialisingPoset V hT) := fun A hA hAa ↦
  (thinOrder_strictIncl hT h).thinIn (hX := hT) (hD := strictIncl_mem hT) (fun _ h ↦ h) A hA hAa.1
    fun p hp q hq hne ↦ hAa.2 p hp q hq hne

/-- Sets of pairwise incomparable elements of a Souslin tree are countable. -/
private theorem countable_antichain {A : ZFSet.{u}} (hA : A ∈ V) (hAT : A ⊆ T)
    (hi : ∀ x ∈ A, ∀ y ∈ A, ZFSet.pair x y ∉ strictIncl T) : IsCountableIn V A :=
  h.2.2.2.2.2 A hA hAT fun x hx y hy hne hxy ↦
    hi x hx y hy (mem_strictIncl.mpr ⟨hAT hx, hAT hy, hxy, hne⟩)

/-- The specialising poset of a Souslin tree has countable traces. -/
theorem hasCountableTraces_specialisingPoset : HasCountableTraces V (specialisingPoset V hT) :=
  have ht := thinOrder_strictIncl hT h
  HechlerSouslin.hasCountableTraces_colourPoset (souslinTree_empty_and_inj hT h).2 ht.irrefl
    ht.trans ht.tree ht.preds fun _ hA hAT hi ↦ countable_antichain h hA hAT hi

/-- A Souslin tree is uncountable. -/
theorem not_isCountableIn_of_souslin (hT : T ∈ V) : ¬ IsCountableIn V T := fun hc ↦ by
  obtain ⟨α, hα, hb⟩ := exists_countable_bound hT hc (R := fun t α ↦ dom t = α) (by zfdef)
    fun t ht ↦ ⟨_, h.isOrdinal_dom ht, rfl⟩
  obtain ⟨s, hs, hd, -⟩ := h.2.2.2.2.1 ∅ (souslinTree_empty_and_inj hT h).1 α hα fun x hx ↦ by
    obtain ⟨y, hy⟩ := mem_dom.mp hx
    exact (ZFSet.notMem_empty _ hy).elim
  obtain ⟨γ, hγ, he⟩ := hb s hs
  exact ZFSet.mem_irrefl α (by rwa [← he, hd] at hγ)

end Souslin

/-- **The specialising poset keeps the systems of sequences of nodes.** -/
theorem keepsSystem_specialisingPoset (hT : T ∈ V) (h : IsCopyData V S T (incl T))
    (hb : b ∈ aleph1In V) : KeepsSystem (specialisingPoset V hT) (finSeqs ZFSet.omega)
      (objects V S b) (lefts V S b) (rights V S b) := by
  intro D hD
  have hO := objects_mem h.nodes.mem (trans aleph1In_mem hb)
  have hP := (specialisingPoset V hT).P_mem
  let P := (specialisingPoset V hT).P
  obtain ⟨l, hl, hcop⟩ := h.exists_copies hb
  obtain ⟨θ, K, hK, hKl⟩ := PartitionForcing.exists_model (V := V)
    (xs := P :: D :: T :: objects V S b :: l) (by
      simp only [List.mem_cons, forall_eq_or_imp]
      exact ⟨hP, hD, hT, hO, hl⟩)
  simp only [List.mem_cons, forall_eq_or_imp] at hKl
  obtain ⟨hPK, hDK, hTK, hOK, hlK⟩ := hKl
  refine ⟨_, hK.height_mem, fun r hr o ho t ht hro hoR ↦ ?_⟩
  have hwK := hK.omega_mem hTK
  have hωK : ZFSet.omega.{u} ⊆ K := hK.countable_subset hwK isCountableIn_omega
  obtain ⟨hrV, hrT, hrf, hrc⟩ := (mem_colourConditions hT).mp hr
  have hrfin := CohenSymmetry.finite_out hrf
  -- the part of the condition in the submodel
  let r₀ := ZFSet.sep (· ∈ K) r
  have hr₀ : r₀ ∈ K := hK.finite_mem hTK (hrfin.subset fun _ h ↦ (ZFSet.mem_sep.mp h).1)
    fun _ h ↦ (ZFSet.mem_sep.mp h).2
  -- the set `ρ` contains the elements of the tree which `s` colours outside this part
  let New (s ρ : ZFSet.{u}) : Prop := ∀ x ∈ T, ∀ n ∈ ZFSet.omega, ZFSet.pair x n ∈ s →
    ZFSet.pair x n ∈ r₀ ∨ x ∈ ρ
  let Fin := b3FinSubsetsIn V T
  have hFin : Fin ∈ K := TreePoset.model_finSubsets_mem hK hTK
  have hFinP : Fin ⊆ powersetIn V T := fun a ha ↦ by
    obtain ⟨haV, haT, -⟩ := (mem_b3FinSubsetsIn hT).mp ha
    exact (mem_powersetIn hT).mpr ⟨haV, haT⟩
  let F := ZFSet.sep (fun z ↦ ∃ s ∈ P, r₀ ⊆ s ∧ ∃ o ∈ objects V S b, ∃ ρ ∈ Fin,
    z = ZFSet.pair o ρ ∧ ZFSet.pair s o ∈ D ∧ New s ρ) (ZFSet.prod (objects V S b) Fin)
  have hF : F ∈ K := hK.sep (TreePoset.model_prod_mem hK hOK hFin) (.bex 1
    ((PureDelta0.subset 3 0).and (.bex 4 (.bex 6 ((PureDelta0.isPair 1 0 3).and
      ((PureDelta0.pair_mem 2 1 8).and (.ball 9 (.ball 11 ((PureDelta0.pair_mem 1 0 4).imp
        ((PureDelta0.pair_mem 1 0 7).or (PureDelta0.mem 1 2)))))))))))
    [P, r₀, objects V S b, Fin, D, T, ZFSet.omega] (by
      simp only [List.mem_cons, List.not_mem_nil, or_false]
      rintro _ (rfl | rfl | rfl | rfl | rfl | rfl | rfl)
      exacts [hPK, hr₀, hOK, hFin, hDK, hTK, hwK]) fun _ _ ↦ Iff.rfl
  have hFm {o ρ : ZFSet.{u}} (hz : ZFSet.pair o ρ ∈ F) : o ∈ objects V S b ∧ ρ ∈ Fin ∧
      ∃ s ∈ P, r₀ ⊆ s ∧ ZFSet.pair s o ∈ D ∧ New s ρ := by
    obtain ⟨-, s, hs, hrs, o', ho', ρ', hρ', he, h1, h2⟩ := ZFSet.mem_sep.mp hz
    obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp he
    exact ⟨ho', hρ', s, hs, hrs, h1, h2⟩
  let ρ := ZFSet.sep (fun x ↦ ∃ n ∈ ZFSet.omega, ZFSet.pair x n ∈ r ∧ ZFSet.pair x n ∉ r₀) T
  have hρV : ρ ∈ V := sep_mem_of_definable (((PureDelta0.bex 1 ((PureDelta0.pair_mem 1 0 3).and
    (PureDelta0.pair_mem 1 0 4).not)).toDefinable1 (M := V) [ZFSet.omega, r, r₀]
      (by simp [omega_mem, hrV, hK.trans hr₀])).of_iff fun _ _ ↦ Iff.rfl) hT
  have hρf : {x | x ∈ ρ}.Finite := by
    refine (hrfin.preimage (f := fun p : ZFSet.{u} × ℕ ↦ ZFSet.pair p.1 (zfNat p.2))
      fun p _ q _ he ↦ ?_).image Prod.fst |>.subset fun x hx ↦ ?_
    · obtain ⟨h1, h2⟩ := ZFSet.pair_inj.mp he
      exact Prod.ext h1 (zfNat_injective h2)
    · obtain ⟨-, n, hn, hxn, -⟩ := ZFSet.mem_sep.mp hx
      obtain ⟨n, rfl⟩ := mem_omega_iff.mp hn
      exact ⟨(x, n), hxn, rfl⟩
  have hρF : ρ ∈ Fin := (mem_b3FinSubsetsIn hT).mpr
    ⟨hρV, ZFSet.sep_subset, CohenSymmetry.finite_in hρV hρf⟩
  have hoF : ZFSet.pair o ρ ∈ F := ZFSet.mem_sep.mpr ⟨ZFSet.pair_mem_prod.mpr ⟨ho, hρF⟩, r, hr,
    fun _ h ↦ (ZFSet.mem_sep.mp h).1, o, ho, ρ, hρF, rfl, hro, fun x hx n hn hxn ↦
      or_iff_not_imp_left.mpr fun h ↦ ZFSet.mem_sep.mpr ⟨hx, n, hn, hxn, h⟩⟩
  obtain ⟨o', ρ', hcF, -, hfree⟩ := hcop θ K hK hlK F hF (fun z hz ↦ by
      obtain ⟨a, ha, c, hc, rfl⟩ := ZFSet.mem_prod.mp (ZFSet.sep_subset hz)
      exact ZFSet.pair_mem_prod.mpr ⟨ha, hFinP hc⟩)
    (fun o ρ hz ↦ CohenSymmetry.finite_out ((mem_b3FinSubsetsIn hT).mp (hFm hz).2.1).2.2) o ρ hoF
    (fun x hx hxK ↦ by
      obtain ⟨-, n, hn, hxn, hxn'⟩ := ZFSet.mem_sep.mp hx
      exact hxn' (ZFSet.mem_sep.mpr ⟨hxn, hK.pair hxK (hωK hn)⟩)) t hoR (hρf.toFinset.card + 1)
  obtain ⟨j, hj⟩ := hfree (by
    rw [hρf.encard_eq_coe_toFinset_card]
    exact_mod_cast Nat.lt_succ_self _)
  obtain ⟨ho', -, s, hs, hrs, hsD, hsN⟩ := hFm (hcF j).1
  obtain ⟨hsV, hsT, hsf, hsc⟩ := (mem_colourConditions hT).mp hs
  -- comparable elements with the same colour do not occur in both conditions
  have key {x y n : ZFSet.{u}} (hx : x ∈ T) (hy : y ∈ T) (hn : n ∈ ZFSet.omega)
      (hxr : ZFSet.pair x n ∈ r) (hys : ZFSet.pair y n ∈ s) :
      ZFSet.pair x y ∉ strictIncl T ∧ ZFSet.pair y x ∉ strictIncl T := by
    have ho {x y : ZFSet.{u}} (hx : x ∈ T) (hy : y ∈ T) (hxy : ZFSet.pair x y ∈ strictIncl T) :
        ZFSet.pair (ZFSet.pair x n) (ZFSet.pair y n) ∈ colourOrder T (strictIncl T) :=
      mem_colourOrder.mpr ⟨x, hx, y, hy, n, hn, rfl, rfl, hxy⟩
    rcases hsN y hy n hn hys with h' | hyρ
    · have h' := (ZFSet.mem_sep.mp h').1
      exact ⟨fun h ↦ hrc _ hxr _ h' (ho hx hy h), fun h ↦ hrc _ h' _ hxr (ho hy hx h)⟩
    by_cases hxr₀ : ZFSet.pair x n ∈ r₀
    · exact ⟨fun h ↦ hsc _ (hrs hxr₀) _ hys (ho hx hy h),
        fun h ↦ hsc _ hys _ (hrs hxr₀) (ho hy hx h)⟩
    have hf := hj y hyρ x (ZFSet.mem_sep.mpr ⟨hx, n, hn, hxr, hxr₀⟩)
    have hi {x y : ZFSet.{u}} (h : ZFSet.pair x y ∈ strictIncl T) : ZFSet.pair x y ∈ incl T :=
      mem_incl.mpr ⟨(mem_strictIncl.mp h).1, (mem_strictIncl.mp h).2.1, (mem_strictIncl.mp h).2.2.1⟩
    exact ⟨fun h ↦ hf.2 (hi h), fun h ↦ hf.1 (hi h)⟩
  have hu : r ∪ s ∈ colourConditions V T (strictIncl T) := by
    refine (mem_colourConditions hT).mpr ⟨union_mem hrV hsV, fun z hz ↦
      (ZFSet.mem_union.mp hz).elim (hrT ·) (hsT ·), isFiniteIn_union hrV hsV hrf hsf,
        fun a ha c hc hac ↦ ?_⟩
    obtain ⟨x, hx, y, hy, n, hn, rfl, rfl, hxy⟩ := mem_colourOrder.mp hac
    rcases ZFSet.mem_union.mp ha with ha | ha <;> rcases ZFSet.mem_union.mp hc with hc | hc
    exacts [hrc _ ha _ hc hac, (key hx hy hn ha hc).1 hxy, (key hy hx hn hc ha).2 hxy,
      hsc _ ha _ hc hac]
  exact ⟨s, hs, o' j, ho', hsD, (hcF j).2.2, r ∪ s, hu,
    colourPoset_le_iff.mpr ⟨hu, hr, fun _ h ↦ ZFSet.mem_union.mpr (.inl h)⟩,
    colourPoset_le_iff.mpr ⟨hu, hs, fun _ h ↦ ZFSet.mem_union.mpr (.inr h)⟩⟩

/-- **Souslin trees and filters.** For a Souslin tree there are `ℵ₁` dense sets of the specialising
poset which no filter meets. -/
theorem exists_not_filter_specialisingPoset (hT : T ∈ V) (h : IsBinarySouslinTreeIn V T) :
    ∃ 𝒟 ∈ V, HasInjectionIn V 𝒟 (aleph1In V) ∧ (∀ D ∈ 𝒟, (specialisingPoset V hT).IsDense D) ∧
      ∀ H ∈ V, H ⊆ (specialisingPoset V hT).P →
        (∀ p ∈ H, ∀ q ∈ H, ∃ r ∈ H, (specialisingPoset V hT).Le r p ∧
          (specialisingPoset V hT).Le r q) → ¬ ∀ D ∈ 𝒟, ∃ p ∈ H, p ∈ D := by
  have ht := thinOrder_strictIncl hT h
  obtain ⟨F, hF, hFi, hFx, hFm⟩ := HechlerSouslin.exists_family hT (strictIncl_mem hT)
    (souslinTree_empty_and_inj hT h).2
  refine ⟨F, hF, hFi, fun A hA ↦ ?_, fun H hH hHP hdir hmeet ↦ ?_⟩
  · obtain ⟨x, hx, rfl⟩ := hFm A hA
    exact coloured_dense hx (ht.irrefl x)
  have hU := sUnion_mem hH
  obtain ⟨n, hn, hnu⟩ := exists_uncountable_class hT omega_mem isCountableIn_omega
    (not_isCountableIn_of_souslin h hT) (R := fun x n ↦ ZFSet.pair x n ∈ ZFSet.sUnion H)
    ((Delta0Pred.pair_mem_const trans nonempty hU 0 1).toDefinable.of_iff fun _ _ ↦ Iff.rfl)
      fun x hx ↦ by
        obtain ⟨p, hp, h⟩ := hmeet _ (hFx x hx)
        obtain ⟨-, n, hn, h⟩ := ZFSet.mem_sep.mp h
        exact ⟨n, hn, ZFSet.mem_sUnion.mpr ⟨p, hp, h⟩⟩
  refine hnu (countable_antichain h (sep_mem_of_definable (((PureDelta0.pair_mem 0 1 2).toDefinable1
    (M := V) [n, ZFSet.sUnion H] (by simp [trans omega_mem hn, hU])).of_iff
      fun _ _ ↦ Iff.rfl) hT) ZFSet.sep_subset fun x hx y hy hxy ↦ ?_)
  obtain ⟨hx, hxn⟩ := ZFSet.mem_sep.mp hx
  obtain ⟨hy, hyn⟩ := ZFSet.mem_sep.mp hy
  obtain ⟨p, hp, hxp⟩ := ZFSet.mem_sUnion.mp hxn
  obtain ⟨q, hq, hyq⟩ := ZFSet.mem_sUnion.mp hyn
  obtain ⟨r, hr, hrp, hrq⟩ := hdir p hp q hq
  exact ((mem_colourConditions hT).mp (hHP hr)).2.2.2 _ ((colourPoset_le_iff.mp hrp).2.2 hxp) _
    ((colourPoset_le_iff.mp hrq).2.2 hyq) (mem_colourOrder.mpr ⟨x, hx, y, hy, n, hn, rfl, rfl, hxy⟩)

end TopologyByExample.Forcing
