/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.HechlerSouslin.Colour
public import TopologyByExample.Forcing.MixedIteration.Souslin
public import TopologyByExample.Forcing.OstaszewskiPreservation.Cut
public import TopologyByExample.Forcing.OstaszewskiPreservation.Keep
import Mathlib.Data.Set.Finite.Lattice
import TopologyByExample.Forcing.CanjarIteration.Definable
import TopologyByExample.Forcing.Internal.Selector
import TopologyByExample.Forcing.Layer028
import TopologyByExample.Forcing.MixedIteration.Basic
import TopologyByExample.Forcing.MixedIteration.Posets
import TopologyByExample.Forcing.OstaszewskiModels.Ground
import TopologyByExample.Forcing.OstaszewskiModels.SouslinOrder
import TopologyByExample.Forcing.OstaszewskiPreservation.Escape
import TopologyByExample.Forcing.RandomSouslin.Unbounded
import TopologyByExample.Forcing.SouslinFree.Catch
import all TopologyByExample.Forcing.Examples.SigmaCentredModel7b
import all TopologyByExample.Forcing.Examples.SigmaCentredPart2Base
import all TopologyByExample.Forcing.HechlerIteration.Poset

/-!
# Finite antichains of a Souslin tree

The poset of finite antichains of a Souslin tree keeps every dense system of neighbourhoods. For
this let `ω₁` conditions be given. We may assume that they form a Δ-system of finite sets of at most
`k` elements. For a uniform ultrafilter the set of nodes which are below an element of almost every
condition has finite width, so it is bounded. Take a bounded maximal antichain `L` of the tree above
this bound. Uncountably many conditions have the same finite set `w` of predecessors in `L`, and no
member of `w` is below an element of almost every condition. So the conditions with set `w` are
compatible with almost all conditions.

The poset has countable traces. Let a countable set `δ` of nodes be given, and take a bounded
antichain which contains a predecessor of each late node and has no member below a node in `δ`. A
late node is comparable with the same members of `δ` as its predecessor in the antichain. So the
trace of a condition is given by a finite subset of a countable set.

A filter which meets `ℵ₁` suitable dense sets gives an uncountable antichain, so there is no such
filter in a model in which the tree is a Souslin tree.

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver.
-/

public section

universe u

namespace TopologyByExample.Forcing.Runs

open TransitiveModel CanjarIteration

variable {N : Set ZFSet.{u}} [TransitiveModel N] {S : ZFSet.{u}}

/-- The set `a` consists of pairwise unrelated elements which are not maximal. -/
private def Free (W S a : ZFSet.{u}) : Prop :=
  (∀ x ∈ a, ∃ y ∈ W, ZFSet.pair x y ∈ S) ∧ ∀ x ∈ a, ∀ y ∈ a, ZFSet.pair x y ∉ S

/-- The conditions are finite sets of pairwise unrelated elements which are not maximal. -/
private noncomputable def conds (N : Set ZFSet.{u}) [TransitiveModel N] (S : ZFSet.{u}) :
    ZFSet.{u} :=
  ZFSet.sep (Free (aleph1In N) S) (b3FinSubsetsIn N (aleph1In N))

private theorem mem_conds {a : ZFSet.{u}} : a ∈ conds N S ↔ a ⊆ aleph1In N ∧
    {x | x ∈ a}.Finite ∧ Free (aleph1In N) S a := by
  rw [conds, ZFSet.mem_sep, isFins_b3FinSubsetsIn aleph1In_mem, and_assoc]

private theorem conds_mem (hS : S ∈ N) : conds N S ∈ N := by
  have hW := aleph1In_mem (M := N)
  refine sep_mem' (b3FinSubsetsIn_mem hW) ?_
  unfold Free
  definable_terms

private theorem empty_mem_conds : ∅ ∈ conds N S :=
  mem_conds.mpr ⟨ZFSet.empty_subset _, by simp, fun _ h ↦ (ZFSet.notMem_empty _ h).elim,
    fun _ h ↦ (ZFSet.notMem_empty _ h).elim⟩

/-- The poset of finite antichains. -/
private noncomputable def antichainPoset (hS : S ∈ N) : ForcingPoset N where
  P := conds N S
  le := ZFSet.pairSep (fun a b ↦ b ⊆ a) (conds N S) (conds N S)
  one := ∅
  P_mem := conds_mem hS
  le_mem := pairSep_mem (by unfold Definable2; definable_terms) (conds_mem hS) (conds_mem hS)
  one_mem := empty_mem N
  one_mem_P := empty_mem_conds
  le_subset := Filling.pairSep_subset
  le_refl _ h := Filling.pair_mem_pairSep.mpr ⟨h, h, fun _ h ↦ h⟩
  le_trans _ _ _ h h' := by
    obtain ⟨h₁, -, h₂⟩ := Filling.pair_mem_pairSep.mp h
    obtain ⟨-, h₃, h₄⟩ := Filling.pair_mem_pairSep.mp h'
    exact Filling.pair_mem_pairSep.mpr ⟨h₁, h₃, h₄.trans h₂⟩
  le_one _ h := Filling.pair_mem_pairSep.mpr ⟨h, empty_mem_conds, ZFSet.empty_subset _⟩

private theorem le_iff (hS : S ∈ N) {a b : ZFSet.{u}} : (antichainPoset hS).Le a b ↔
    a ∈ conds N S ∧ b ∈ conds N S ∧ b ⊆ a := Filling.pair_mem_pairSep

/-- Two conditions without related elements are compatible. -/
private theorem compat (hS : S ∈ N) {a b : ZFSet.{u}} (ha : a ∈ conds N S) (hb : b ∈ conds N S)
    (h : ∀ x ∈ a, ∀ y ∈ b, ZFSet.pair x y ∉ S ∧ ZFSet.pair y x ∉ S) :
    (antichainPoset hS).Compat a b := by
  obtain ⟨h₁, h₂, h₃, h₄⟩ := mem_conds.mp ha
  obtain ⟨h₁', h₂', h₃', h₄'⟩ := mem_conds.mp hb
  have hc : a ∪ b ∈ conds N S := by
    refine mem_conds.mpr ⟨fun x hx ↦ (ZFSet.mem_union.mp hx).elim (h₁ ·) (h₁' ·),
      (h₂.union h₂').subset fun x hx ↦ ZFSet.mem_union.mp hx,
      fun x hx ↦ (ZFSet.mem_union.mp hx).elim (h₃ x) (h₃' x), fun x hx y hy ↦ ?_⟩
    rcases ZFSet.mem_union.mp hx with hx | hx <;> rcases ZFSet.mem_union.mp hy with hy | hy
    exacts [h₄ x hx y hy, (h x hx y hy).1, (h y hy x hx).2, h₄' x hx y hy]
  exact ⟨a ∪ b, hc, (le_iff hS).mpr ⟨hc, ha, fun x hx ↦ ZFSet.mem_union.mpr (.inl hx)⟩,
    (le_iff hS).mpr ⟨hc, hb, fun x hx ↦ ZFSet.mem_union.mpr (.inr hx)⟩⟩

/-- The nodes below an element of the condition with index `c` for almost all `c`. -/
private noncomputable def large (N : Set ZFSet.{u}) [TransitiveModel N] (S A 𝒱 : ZFSet.{u}) :
    ZFSet.{u} :=
  ZFSet.sep (fun t ↦ ∃ X ∈ 𝒱, ∀ c ∈ X, ∃ x ∈ aleph1In N, ZFSet.pair c x ∈ A ∧ ZFSet.pair t x ∈ S)
    (aleph1In N)

/-- The nodes below an element of almost every condition are bounded. -/
private theorem exists_large_bound (hS : S ∈ N) (hT : IsTree N (aleph1In N) S) {A 𝒱 J : ZFSet.{u}}
    (hA : A ∈ N) (h𝒱 : IsUniformUltrafilterIn N 𝒱) (hJ : J ∈ 𝒱) {k : ℕ}
    (hk : ∀ c ∈ J, {x | x ∈ aleph1In N ∧ ZFSet.pair c x ∈ A}.encard ≤ k) :
    ∃ β ∈ aleph1In N, large N S A 𝒱 ⊆ β := by
  classical
  have hW := aleph1In_mem (M := N)
  have h𝒱N := h𝒱.mem
  have hΦ := isFins_b3FinSubsetsIn hW
  have hE := isFins_b3FinSubsetsIn (prod_mem (omega_mem (M := N)) hW)
  refine hT.exists_bound hS hE hΦ k _ (sep_mem' hW (by definable_terms)) ZFSet.sep_subset ?_
  intro y hy hyL hyf
  obtain ⟨hyW, hyF⟩ := (hΦ y).mp hy
  rw [fits_iff hE hyW hyF]
  have hX (t : ZFSet.{u}) : ∃ X ∈ 𝒱, t ∈ y → ∀ c ∈ X, ∃ x ∈ aleph1In N,
      ZFSet.pair c x ∈ A ∧ ZFSet.pair t x ∈ S := by
    by_cases ht : t ∈ y
    · obtain ⟨-, X, hX, h⟩ := ZFSet.mem_sep.mp (hyL ht)
      exact ⟨X, hX, fun _ ↦ h⟩
    · exact ⟨J, hJ, fun h ↦ (ht h).elim⟩
  choose X hX hXt using hX
  obtain ⟨c, hc, -, hcX⟩ := h𝒱.exists_common (insert none (hyF.toFinset.image some))
    (fun o ↦ o.elim J X) (fun o _ ↦ by cases o; exacts [hJ, hX _])
    (omega_subset_aleph1In ZFSet.omega_zero)
  have hcJ : c ∈ J := hcX none (Finset.mem_insert_self _ _)
  have hct {t : ZFSet.{u}} (ht : t ∈ y) : ∃ x ∈ aleph1In N, ZFSet.pair c x ∈ A ∧
      ZFSet.pair t x ∈ S := hXt t ht c (hcX (some t) (Finset.mem_insert_of_mem
        (Finset.mem_image_of_mem _ (hyF.mem_toFinset.mpr ht))))
  choose! f hf using fun t (ht : t ∈ y) ↦ hct ht
  refine le_trans ?_ (hk c hcJ)
  refine Set.encard_le_encard_of_injOn (f := f) (fun t ht ↦ ⟨(hf t ht).1, (hf t ht).2.1⟩)
    fun t ht t' ht' he ↦ hyf t ht t' ht' ?_
  exact hT.conn t (hyW ht) t' (hyW ht') _ (hf t ht).1 (hf t ht).2.2 (he ▸ (hf t' ht').2.2)

/-- For a set `L` of pairwise incomparable nodes which are not below an element of almost every
condition, uncountably many conditions have the same predecessors in `L`, and almost all conditions
have none of these predecessors. -/
private theorem exists_split (hS : S ∈ N) (hT : IsTree N (aleph1In N) S) {A 𝒱 J L δ : ZFSet.{u}}
    (hA : A ∈ N) (h𝒱 : IsUniformUltrafilterIn N 𝒱) (hJ : J ∈ 𝒱)
    (hJf : ∀ c ∈ J, {x | x ∈ aleph1In N ∧ ZFSet.pair c x ∈ A}.Finite) (hL : L ∈ N)
    (hδ : δ ∈ aleph1In N) (hLδ : L ⊆ δ) (hLa : ∀ t ∈ L, ∀ t' ∈ L, Comp S t t' → t = t')
    (hLl : ∀ t ∈ L, t ∉ large N S A 𝒱) :
    ∃ E, E ⊆ J ∧ (∀ β ∈ aleph1In N, ∃ c ∈ E, β ∈ c) ∧ ∃ E' ∈ 𝒱, E' ⊆ J ∧
      ∀ c ∈ E, ∀ c' ∈ E', ∀ t ∈ L, ∀ x ∈ aleph1In N, ∀ x' ∈ aleph1In N, ZFSet.pair c x ∈ A →
        ZFSet.pair c' x' ∈ A → ZFSet.pair t x ∈ S → ZFSet.pair t x' ∉ S := by
  classical
  have hW := aleph1In_mem (M := N)
  have hWo := isOrdinal_aleph1In (M := N)
  have hLW : L ⊆ aleph1In N := hLδ.trans (hWo.isTransitive _ hδ)
  have hJN := trans h𝒱.mem hJ
  have hLc : IsCountableIn N L := isCountableIn_of_subset hL (trans hW hδ) hLδ
    (isCountableIn_of_mem_aleph1In hδ)
  have hF := isFins_b3FinSubsetsIn hL
  obtain ⟨w, hw, hwu⟩ := exists_unbounded_piece (N := N) (b3FinSubsetsIn_mem hL)
    (b3_hasInjectionIn_finSubsetsIn hL omega_mem (isCardinalIn_alephNatIn 0) (fun _ h ↦ h) hLc) hJN
    (R := fun w c ↦ ∀ t ∈ L, (∃ x ∈ aleph1In N, ZFSet.pair c x ∈ A ∧ ZFSet.pair t x ∈ S) → t ∈ w ∧
      ∃ x ∈ aleph1In N, ZFSet.pair c x ∈ A) (by unfold Definable2; definable_terms)
    (h𝒱.unbounded J hJ) (h𝒱.subset J hJ) fun c hc ↦ by
      obtain ⟨w, hw, h⟩ := hF.exists_eq
        (S := {t | t ∈ L ∧ ∃ x ∈ aleph1In N, ZFSet.pair c x ∈ A ∧ ZFSet.pair t x ∈ S}) (by
          refine ((hJf c hc).biUnion (t := fun x ↦ {t | t ∈ L ∧ ZFSet.pair t x ∈ S})
            fun x hx ↦ ?_).subset ?_
          · refine Set.Subsingleton.finite fun t ht t' ht' ↦ hLa t ht.1 t' ht'.1 ?_
            exact hT.conn t (hLW ht.1) t' (hLW ht'.1) x hx.1 ht.2 ht'.2
          · rintro t ⟨ht, x, hx, h₁, h₂⟩
            exact Set.mem_iUnion₂.mpr ⟨x, ⟨hx, h₁⟩, ht, h₂⟩) fun t ht ↦ ht.1
      refine ⟨w, hw, fun t ht hx ↦ ⟨(h t).mpr ⟨ht, hx⟩, ?_⟩⟩
      obtain ⟨x, hx, h, -⟩ := hx
      exact ⟨x, hx, h⟩
  obtain ⟨hwL, hwf⟩ := (hF w).mp hw
  let Z (t : ZFSet.{u}) := aleph1In N \
    ZFSet.sep (fun c ↦ ∃ x ∈ aleph1In N, ZFSet.pair c x ∈ A ∧ ZFSet.pair t x ∈ S) (aleph1In N)
  have hZ {t : ZFSet.{u}} (ht : t ∈ L) : Z t ∈ 𝒱 := by
    have htN := trans hL ht
    refine (h𝒱.ultra _ (sep_mem' hW (by definable_terms)) ZFSet.sep_subset).resolve_left
      fun h ↦ hLl t ht (ZFSet.mem_sep.mpr ⟨hLW ht, _, h, fun c hc ↦ (ZFSet.mem_sep.mp hc).2⟩)
  have hE' : ∃ E' ∈ 𝒱, E' ⊆ J ∧ ∀ t ∈ w, E' ⊆ Z t := by
    have key (F : Set ZFSet.{u}) (hF : F.Finite) (hFw : ∀ t ∈ F, t ∈ w) :
        ∃ E' ∈ 𝒱, E' ⊆ J ∧ ∀ t ∈ F, E' ⊆ Z t := by
      induction F, hF using Set.Finite.induction_on with
      | empty => exact ⟨J, hJ, fun _ h ↦ h, fun _ h ↦ h.elim⟩
      | @insert a F _ _ ih =>
        obtain ⟨X, hX, hXJ, h⟩ := ih fun t ht ↦ hFw t (.inr ht)
        refine ⟨_, h𝒱.inter X hX _ (hZ (hwL (hFw a (.inl rfl)))),
          fun x hx ↦ hXJ (ZFSet.mem_inter.mp hx).1, fun t ht x hx ↦ ?_⟩
        obtain ⟨h₁, h₂⟩ := ZFSet.mem_inter.mp hx
        rcases ht with rfl | ht
        exacts [h₂, h t ht h₁]
    exact key _ hwf fun _ h ↦ h
  obtain ⟨E', hE', hE'J, hE'Z⟩ := hE'
  refine ⟨ZFSet.sep (fun c ↦ ∀ t ∈ L, (∃ x ∈ aleph1In N, ZFSet.pair c x ∈ A ∧
    ZFSet.pair t x ∈ S) → t ∈ w) J, ZFSet.sep_subset, fun β hβ ↦ ?_, E', hE', hE'J,
    fun c hc c' hc' t ht x hx x' hx' h₁ h₂ h₃ h₄ ↦ ?_⟩
  · obtain ⟨c, hc, h, hβc⟩ := hwu β hβ
    exact ⟨c, ZFSet.mem_sep.mpr ⟨hc, fun t ht hx ↦ (h t ht hx).1⟩, hβc⟩
  · have htw := (ZFSet.mem_sep.mp hc).2 t ht ⟨x, hx, h₁, h₃⟩
    obtain ⟨h₅, h₆⟩ := ZFSet.mem_sdiff.mp (hE'Z t htw hc')
    exact h₆ (ZFSet.mem_sep.mpr ⟨h₅, x', hx', h₂, h₄⟩)

/-- Finite antichains of a tree without uncountable antichains keep dense systems. -/
private theorem keeps (hS : S ∈ N) (hT : IsTree N (aleph1In N) S) (hSi : ∀ x, ZFSet.pair x x ∉ S)
    (hSa : ∀ X ∈ N, X ⊆ aleph1In N → (∀ x ∈ X, ∃ y ∈ aleph1In N, ZFSet.pair x y ∈ S) →
      (∀ x ∈ X, ∀ y ∈ X, ZFSet.pair x y ∉ S) → ∃ β ∈ aleph1In N, X ⊆ β)
    {T : ZFSet.{u}} (hTd : SubOstaszewski.IsDenseIn N T) :
    SubOstaszewski.Keeps N T (antichainPoset hS).P (antichainPoset hS).le := by
  refine SubOstaszewski.keeps_of_rectangles hTd fun ρ hρ hρf ↦ ?_
  have hw : ZFSet.omega.{u} ∈ N := omega_mem
  have hW := aleph1In_mem (M := N)
  have hWo := isOrdinal_aleph1In (M := N)
  have hP := conds_mem hS
  have hΦ := isFins_b3FinSubsetsIn hW
  have hΦN := b3FinSubsetsIn_mem hW
  have hE := isFins_b3FinSubsetsIn (prod_mem hw hW)
  have hEN := b3FinSubsetsIn_mem (prod_mem hw hW)
  have hρi := isFunction_of_isFunc hρf
  have hρc {c : ZFSet.{u}} (hc : c ∈ aleph1In N) : apply ρ c ∈ conds N S :=
    apply_mem_codomain hρf hc
  have hρp {c : ZFSet.{u}} (hc : c ∈ aleph1In N) : ZFSet.pair c (apply ρ c) ∈ ρ :=
    pair_apply_mem hρi ((dom_eq_of_isFunc hρf).symm ▸ hc)
  let A := ZFSet.pairSep (fun c x ↦ ∃ a ∈ conds N S, ZFSet.pair c a ∈ ρ ∧ x ∈ a)
    (aleph1In N) (aleph1In N)
  have hA : A ∈ N := pairSep_mem (by unfold Definable2; definable_terms) hW hW
  have hAm {c x : ZFSet.{u}} (hc : c ∈ aleph1In N) : ZFSet.pair c x ∈ A ↔ x ∈ apply ρ c := by
    refine Filling.pair_mem_pairSep.trans ⟨?_, fun hx ↦
      ⟨hc, (mem_conds.mp (hρc hc)).1 hx, _, hρc hc, hρp hc, hx⟩⟩
    rintro ⟨-, -, a, -, h, hx⟩
    rwa [apply_eq_of_mem hρi h]
  have hu : ∀ β ∈ aleph1In N, ∃ c ∈ aleph1In N, β ∈ c := fun β hβ ↦
    ⟨_, isLimitOrdinal_aleph1In.2.2 β hβ, ZFSet.mem_insert _ _⟩
  -- the size can be fixed
  obtain ⟨k, hk, hku⟩ := exists_unbounded_piece (N := N) hw isCountableIn_omega hW
    (R := fun k c ↦ ∃ a ∈ conds N S, ZFSet.pair c a ∈ ρ ∧
      Fits (b3FinSubsetsIn N (ZFSet.prod ZFSet.omega (aleph1In N))) k a) (by
        unfold Definable2 Fits; definable_terms) hu subset_rfl fun c hc ↦ by
      obtain ⟨h₁, h₂, -⟩ := mem_conds.mp (hρc hc)
      obtain ⟨k, hk⟩ := h₂.exists_encard_eq_coe
      exact ⟨_, zfNat_mem_omega k, _, hρc hc, hρp hc, (fits_iff hE h₁ h₂).mpr hk.le⟩
  have hkN := trans hw hk
  obtain ⟨k, rfl⟩ := mem_omega_iff.mp hk
  let J₁ := ZFSet.sep (fun c ↦ ∃ a ∈ conds N S, ZFSet.pair c a ∈ ρ ∧
    Fits (b3FinSubsetsIn N (ZFSet.prod ZFSet.omega (aleph1In N))) (zfNat.{u} k) a) (aleph1In N)
  have hJ₁ : J₁ ∈ N := sep_mem' hW (by unfold Fits; definable_terms)
  obtain ⟨J, hJ, hJJ, hJu, y, hy, hyJ, hyt⟩ := exists_root hA hJ₁ ZFSet.sep_subset
    (fun β hβ ↦ by
      obtain ⟨c, hc, h, hβc⟩ := hku β hβ
      exact ⟨c, ZFSet.mem_sep.mpr ⟨hc, h⟩, hβc⟩) hΦ hΦN fun c hc ↦ by
        have hcW := ZFSet.sep_subset hc
        exact ⟨_, ZFSet.sep_subset (hρc hcW), fun x _ h ↦ (hAm hcW).mp h⟩
  have hJW : J ⊆ aleph1In N := hJJ.trans ZFSet.sep_subset
  have hJk (c : ZFSet.{u}) (hc : c ∈ J) :
      {x | x ∈ aleph1In N ∧ ZFSet.pair c x ∈ A}.encard ≤ k := by
    obtain ⟨hcW, a, ha, hca, h⟩ := ZFSet.mem_sep.mp (hJJ hc)
    obtain ⟨h₁, h₂, -⟩ := mem_conds.mp ha
    refine (Set.encard_le_encard fun x hx ↦ ?_).trans ((fits_iff hE h₁ h₂).mp h)
    exact apply_eq_of_mem hρi hca ▸ (hAm hcW).mp hx.2
  obtain ⟨𝒱, h𝒱, hJ𝒱⟩ := exists_isUniformUltrafilterIn hJu hJ hJW
  obtain ⟨β, hβ, hβl⟩ := exists_large_bound hS hT hA h𝒱 hJ𝒱 hJk
  obtain ⟨L, hL, δ, hδ, hLδ, hLβ, hLa, hLp, hLm⟩ := exists_cut hS hT hSi hSa hβ
  obtain ⟨E, hEJ, hEu, E', hE', hE'J, hEE⟩ := exists_split hS hT hA h𝒱 hJ𝒱
    (fun c hc ↦ Set.finite_of_encard_le_coe (hJk c hc)) hL hδ hLδ hLa fun t ht h ↦
      hLβ t ht (hβl h)
  obtain ⟨ε, hε, hεy⟩ := hyt δ hδ
  have hlate {F : ZFSet.{u}} (hF : F ⊆ J) (hu : ∀ β ∈ aleph1In N, ∃ c ∈ F, β ∈ c) :
      ZFSet.sep (ε ∈ ·) F ⊆ aleph1In N ∧
        ∀ β ∈ aleph1In N, ∃ c ∈ ZFSet.sep (ε ∈ ·) F, β ∈ c := by
    refine ⟨ZFSet.sep_subset.trans (hF.trans hJW), fun β hβ ↦ ?_⟩
    rcases (hWo.mem hβ).mem_trichotomous (hWo.mem hε) with h | rfl | h
    · obtain ⟨c, hc, h'⟩ := hu ε hε
      exact ⟨c, ZFSet.mem_sep.mpr ⟨hc, h'⟩,
        (hWo.mem (hJW (hF hc))).isTransitive.mem_trans h h'⟩
    · obtain ⟨c, hc, h'⟩ := hu β hβ
      exact ⟨c, ZFSet.mem_sep.mpr ⟨hc, h'⟩, h'⟩
    · obtain ⟨c, hc, h'⟩ := hu β hβ
      exact ⟨c, ZFSet.mem_sep.mpr ⟨hc, (hWo.mem (hJW (hF hc))).isTransitive.mem_trans h h'⟩, h'⟩
  have hE'N := trans h𝒱.mem hE'
  have hεN := trans hW hε
  obtain ⟨h₁, h₂⟩ := hlate hEJ hEu
  obtain ⟨h₃, h₄⟩ := hlate hE'J (h𝒱.unbounded E' hE')
  refine ⟨_, h₁, h₂, _, sep_mem' hE'N (by definable_terms), h₃, h₄, fun c hc c' hc' ↦ ?_⟩
  have hcW := h₁ hc
  have hcW' := h₃ hc'
  obtain ⟨hcE, hεc⟩ := ZFSet.mem_sep.mp hc
  obtain ⟨hcE', hεc'⟩ := ZFSet.mem_sep.mp hc'
  obtain ⟨haW, -, haS, haa⟩ := mem_conds.mp (hρc hcW)
  obtain ⟨hbW, -, hbS, hbb⟩ := mem_conds.mp (hρc hcW')
  -- an element of one of the conditions is in the root or has a predecessor in the antichain
  have hlow {c : ZFSet.{u}} (hcJ : c ∈ J) (hεc : ε ∈ c) {x : ZFSet.{u}} (hx : x ∈ apply ρ c) :
      x ∈ y ∨ x ∉ δ ∧ ∃ t ∈ L, ZFSet.pair t x ∈ S := by
    have hcW := hJW hcJ
    obtain ⟨h₁, -, h₂, -⟩ := mem_conds.mp (hρc hcW)
    by_cases hxδ : x ∈ δ
    · exact .inl (hεy c hcJ hεc x hxδ ((hAm hcW).mpr hx))
    · exact .inr ⟨hxδ, hLm x (h₁ hx) hxδ (h₂ x hx)⟩
  have hroot {c : ZFSet.{u}} (hcJ : c ∈ J) {x : ZFSet.{u}} (hx : x ∈ y) : x ∈ apply ρ c :=
    (hAm (hJW hcJ)).mp (hyJ c hcJ x hx)
  -- a predecessor of the smaller of two related elements is a predecessor of the larger one
  have hup {t t' x x' : ZFSet.{u}} (ht : t ∈ L) (ht' : t' ∈ L) (hx : x ∈ aleph1In N)
      (hx' : x' ∈ aleph1In N) (hxδ : x ∉ δ) (h : ZFSet.pair t x ∈ S) (h' : ZFSet.pair t' x' ∈ S)
      (hxx : ZFSet.pair x x' ∈ S) : t = t' := by
    have hLW := hLδ.trans (hWo.isTransitive _ hδ)
    rcases hT.conn x hx t' (hLW ht') x' hx' hxx h' with h₁ | h₁ | h₁
    exacts [(hxδ (h₁ ▸ hLδ ht')).elim, (hxδ (hLp t' ht' x hx h₁)).elim,
      hLa t ht t' ht' (hT.conn t (hLW ht) t' (hLW ht') x hx h h₁)]
  refine compat hS (hρc hcW) (hρc hcW') fun x hx x' hx' ↦ ?_
  rcases hlow (hEJ hcE) hεc hx with hxy | ⟨hxδ, t, ht, htx⟩
  · have := hroot (hE'J hcE') hxy
    exact ⟨hbb x this x' hx', hbb x' hx' x this⟩
  rcases hlow (hE'J hcE') hεc' hx' with hxy | ⟨hxδ', t', ht', htx'⟩
  · have := hroot (hEJ hcE) hxy
    exact ⟨haa x hx x' this, haa x' this x hx⟩
  have hno := hEE c hcE c' hcE' t ht x (haW hx) x' (hbW hx') ((hAm hcW).mpr hx)
    ((hAm hcW').mpr hx') htx
  exact ⟨fun h ↦ hno (hup ht ht' (haW hx) (hbW hx') hxδ htx htx' h ▸ htx'),
    fun h ↦ hno (hup ht' ht (hbW hx') (haW hx) hxδ' htx' htx h ▸ htx')⟩

/-- The node `x` is comparable with some different member of `a`. -/
private def Hit (S x a : ZFSet.{u}) : Prop :=
  ∃ y ∈ a, ZFSet.pair x y ∈ S ∨ ZFSet.pair y x ∈ S

private theorem compat_iff (hS : S ∈ N) {a b : ZFSet.{u}} (ha : a ∈ conds N S)
    (hb : b ∈ conds N S) : (antichainPoset hS).Compat a b ↔ ∀ x ∈ a, ¬ Hit S x b := by
  constructor
  · rintro ⟨r, -, h₁, h₂⟩ x hx ⟨y, hy, h⟩
    obtain ⟨hr, -, h₁⟩ := (le_iff hS).mp h₁
    obtain ⟨-, -, h₂⟩ := (le_iff hS).mp h₂
    have h' := (mem_conds.mp hr).2.2.2
    exact h.elim (h' x (h₁ hx) y (h₂ hy)) (h' y (h₂ hy) x (h₁ hx))
  · exact fun h ↦ compat hS ha hb fun x hx y hy ↦
      ⟨fun h' ↦ h x hx ⟨y, hy, .inl h'⟩, fun h' ↦ h x hx ⟨y, hy, .inr h'⟩⟩

/-- The nodes below `δ` that are comparable with a condition are given by a subset of a countable
set. -/
private theorem exists_code (hS : S ∈ N) (hT : IsTree N (aleph1In N) S)
    (hSt : ∀ x y z, ZFSet.pair x y ∈ S → ZFSet.pair y z ∈ S → ZFSet.pair x z ∈ S)
    (hSi : ∀ x, ZFSet.pair x x ∉ S)
    (hSa : ∀ X ∈ N, X ⊆ aleph1In N → (∀ x ∈ X, ∃ y ∈ aleph1In N, ZFSet.pair x y ∈ S) →
      (∀ x ∈ X, ∀ y ∈ X, ZFSet.pair x y ∉ S) → ∃ β ∈ aleph1In N, X ⊆ β)
    {δ : ZFSet.{u}} (hδ : δ ∈ aleph1In N) :
    ∃ γ ∈ aleph1In N, ∀ a ∈ conds N S, ∃ c ∈ b3FinSubsetsIn N γ,
      ∀ x ∈ δ, Hit S x a ↔ Hit S x c := by
  classical
  have hW := aleph1In_mem (M := N)
  have hWo := isOrdinal_aleph1In (M := N)
  have hδW := hWo.isTransitive _ hδ
  have hmax {a b : ZFSet.{u}} (ha : a ∈ aleph1In N) (hb : b ∈ aleph1In N) :
      ∃ c ∈ aleph1In N, a ⊆ c ∧ b ⊆ c := by
    rcases (hWo.mem ha).mem_trichotomous (hWo.mem hb) with h | rfl | h
    exacts [⟨b, hb, (hWo.mem hb).isTransitive _ h, fun _ h ↦ h⟩, ⟨a, ha, fun _ h ↦ h, fun _ h ↦ h⟩,
      ⟨a, ha, fun _ h ↦ h, (hWo.mem ha).isTransitive _ h⟩]
  -- no node outside `β` is below a node in `δ`
  obtain ⟨β₀, hβ₀, h⟩ := exists_countable_bound (trans hW hδ) (isCountableIn_of_mem_aleph1In hδ)
      (R := fun t γ ↦ ∀ x ∈ aleph1In N, ZFSet.pair x t ∈ S → x ∈ γ) (by
        unfold Definable2; definable_terms) fun t ht ↦ hT.bdd t (hδW ht)
  obtain ⟨β, hβ, hβ₀β, hδβ⟩ := hmax hβ₀ hδ
  have hβm {x t : ZFSet.{u}} (ht : t ∈ δ) (hx : x ∈ aleph1In N) (hxt : ZFSet.pair x t ∈ S) :
      x ∈ β := by
    obtain ⟨η, hη, h⟩ := h t ht
    exact hβ₀β ((hWo.mem hβ₀).isTransitive.mem_trans (h x hx hxt) hη)
  obtain ⟨L, hL, γ, hγ, hLγ, hLβ, -, -, hLm⟩ := exists_cut hS hT hSi hSa hβ
  have hγW := hWo.isTransitive _ hγ
  obtain ⟨γ', hγ', hγγ', hβγ'⟩ := hmax hγ hβ
  refine ⟨γ', hγ', fun a ha ↦ ?_⟩
  obtain ⟨haW, haf, haS, -⟩ := mem_conds.mp ha
  have hpred (y : ZFSet.{u}) : ∃ t, y ∈ a → t ∈ γ' ∧ ∀ x ∈ δ,
      (ZFSet.pair x y ∈ S ∨ ZFSet.pair y x ∈ S) ↔ (ZFSet.pair x t ∈ S ∨ ZFSet.pair t x ∈ S) := by
    by_cases hy : y ∈ a
    swap
    · exact ⟨∅, fun h ↦ (hy h).elim⟩
    by_cases hyγ : y ∈ γ'
    · exact ⟨y, fun _ ↦ ⟨hyγ, fun _ _ ↦ Iff.rfl⟩⟩
    obtain ⟨t, ht, hty⟩ := hLm y (haW hy) (fun h ↦ hyγ (hγγ' h)) (haS y hy)
    have htW := hγW (hLγ ht)
    refine ⟨t, fun _ ↦ ⟨hγγ' (hLγ ht), fun x hx ↦ ?_⟩⟩
    have h₁ : ZFSet.pair y x ∉ S := fun h ↦ hyγ (hβγ' (hβm hx (haW hy) h))
    have h₂ : ZFSet.pair t x ∉ S := fun h ↦ hLβ t ht (hβm hx htW h)
    rw [or_iff_left h₁, or_iff_left h₂]
    refine ⟨fun h ↦ ?_, fun h ↦ hSt _ _ _ h hty⟩
    rcases hT.conn x (hδW hx) t htW y (haW hy) h hty with h | h | h
    exacts [(hLβ t ht (h ▸ hδβ hx)).elim, h, (h₂ h).elim]
  choose g hg using hpred
  obtain ⟨c, hc⟩ : ∃ c : ZFSet.{u}, ∀ z, z ∈ c ↔ ∃ y ∈ a, g y = z := by
    refine ⟨ZFSet.sep (fun z ↦ ∃ y ∈ a, g y = z) γ', fun z ↦ ZFSet.mem_sep.trans
      (and_iff_right_of_imp ?_)⟩
    rintro ⟨y, hy, rfl⟩
    exact (hg y hy).1
  refine ⟨c, (isFins_b3FinSubsetsIn (trans hW hγ') c).mpr ⟨fun z hz ↦ ?_, ?_⟩, fun x hx ↦ ?_⟩
  · obtain ⟨y, hy, rfl⟩ := (hc z).mp hz
    exact (hg y hy).1
  · refine (haf.image g).subset fun z hz ↦ ?_
    obtain ⟨y, hy, rfl⟩ := (hc z).mp hz
    exact ⟨y, hy, rfl⟩
  · constructor
    · rintro ⟨y, hy, h⟩
      exact ⟨g y, (hc _).mpr ⟨y, hy, rfl⟩, ((hg y hy).2 x hx).mp h⟩
    · rintro ⟨z, hz, h⟩
      obtain ⟨y, hy, rfl⟩ := (hc z).mp hz
      exact ⟨y, hy, ((hg y hy).2 x hx).mpr h⟩

/-- The poset of finite antichains has countable traces. -/
private theorem hasCountableTraces (hS : S ∈ N) (hT : IsTree N (aleph1In N) S)
    (hSt : ∀ x y z, ZFSet.pair x y ∈ S → ZFSet.pair y z ∈ S → ZFSet.pair x z ∈ S)
    (hSi : ∀ x, ZFSet.pair x x ∉ S)
    (hSa : ∀ X ∈ N, X ⊆ aleph1In N → (∀ x ∈ X, ∃ y ∈ aleph1In N, ZFSet.pair x y ∈ S) →
      (∀ x ∈ X, ∀ y ∈ X, ZFSet.pair x y ∉ S) → ∃ β ∈ aleph1In N, X ⊆ β) :
    HasCountableTraces N (antichainPoset hS) := by
  intro A hA hAP hAc
  replace hAP : A ⊆ conds N S := hAP
  have hW := aleph1In_mem (M := N)
  have hWo := isOrdinal_aleph1In (M := N)
  have hP := conds_mem hS
  obtain ⟨δ, hδ, hb⟩ := exists_countable_bound hA hAc (R := fun a γ ↦ a ⊆ γ)
    (by unfold Definable2; definable_terms) fun a ha ↦ by
      obtain ⟨haW, haf, -⟩ := mem_conds.mp (hAP ha)
      exact SubOstaszewski.exists_finite_bound haf fun x hx ↦ haW hx
  have hbδ {a x : ZFSet.{u}} (ha : a ∈ A) (hx : x ∈ a) : x ∈ δ := by
    obtain ⟨β, hβ, h⟩ := hb a ha
    exact (hWo.mem hδ).isTransitive.mem_trans (h hx) hβ
  have hδN := trans hW hδ
  obtain ⟨γ, hγ, hcode⟩ := exists_code hS hT hSt hSi hSa hδ
  have hγN := trans hW hγ
  let F := ZFSet.sep (fun c ↦ ∃ a ∈ conds N S, ∀ x ∈ δ, Hit S x a ↔ Hit S x c)
    (b3FinSubsetsIn N γ)
  have hF : F ∈ N := sep_mem' (b3FinSubsetsIn_mem hγN) (by unfold Hit; definable_terms)
  have hFc : IsCountableIn N F := isCountableIn_of_subset hF (b3FinSubsetsIn_mem hγN)
    ZFSet.sep_subset (b3_hasInjectionIn_finSubsetsIn hγN omega_mem (isCardinalIn_alephNatIn 0)
      (fun _ h ↦ h) (isCountableIn_of_mem_aleph1In hγ))
  obtain ⟨f, hf, hff, hfs⟩ := exists_selector_of_definable (M := N)
    (P := fun c a ↦ ∀ x ∈ δ, Hit S x a ↔ Hit S x c) hF hP
      (by unfold Definable2 Hit; definable_terms) fun c hc ↦ (ZFSet.mem_sep.mp hc).2
  have hfi := isFunction_of_isFunc hff
  refine ⟨ran f, ran_mem hf, fun a ha ↦ ?_, isCountableIn_of_hasInjectionIn (ran_mem hf) hF
    (hasInjectionIn_ran_of_func hF hf hff) hFc, fun p hp ↦ ?_⟩
  · obtain ⟨c, hc⟩ := mem_ran.mp ha
    exact (ZFSet.pair_mem_prod.mp (hff.1 hc)).2
  obtain ⟨c, hc, h⟩ := hcode p hp
  have hcF : c ∈ F := ZFSet.mem_sep.mpr ⟨hc, p, hp, h⟩
  have hfP : apply f c ∈ conds N S := apply_mem_codomain hff hcF
  refine ⟨apply f c, mem_ran.mpr ⟨c, pair_apply_mem hfi ((dom_eq_of_isFunc hff).symm ▸ hcF)⟩,
    fun a ha ↦ ?_⟩
  rw [compat_iff hS (hAP ha) hp, compat_iff hS (hAP ha) hfP]
  exact forall₂_congr fun x hx ↦ not_congr
    ((h x (hbδ ha hx)).trans (hfs c hcF x (hbδ ha hx)).symm)

/-- **Finite antichains.** For each Souslin tree of a model there is a poset of size at most `ℵ₁`
which keeps every dense system of neighbourhoods, has countable traces, and has a family of `ℵ₁`
dense sets which no filter in the model meets. -/
theorem exists_antichain_poset {T : ZFSet.{u}} (hTN : T ∈ N)
    (hT : IsBinarySouslinTreeIn N T) :
    ∃ P : ForcingPoset N, HasInjectionIn N P.P (aleph1In N) ∧
      (∀ T', SubOstaszewski.IsDenseIn N T' → SubOstaszewski.Keeps N T' P.P P.le) ∧
      HasCountableTraces N P ∧ ∃ 𝒟 ∈ N, HasInjectionIn N 𝒟 (aleph1In N) ∧ (∀ D ∈ 𝒟, P.IsDense D) ∧
        ∀ H ∈ N, H ⊆ P.P → (∀ p ∈ H, ∀ q ∈ H, ∃ r ∈ H, P.Le r p ∧ P.Le r q) →
          ¬ ∀ D ∈ 𝒟, ∃ p ∈ H, p ∈ D := by
  obtain ⟨S, hS, -, hST, hSt, hSi, hSc, hSa⟩ := exists_order_of_souslinTree hTN hT
  have hW := aleph1In_mem (M := N)
  have hP := conds_mem hS
  obtain ⟨𝒟, h𝒟, h𝒟i, h𝒟d, hm⟩ := Filling.exists_dense_family (antichainPoset hS)
    (R := fun γ a ↦ ∃ x ∈ a, γ ∈ x) (by unfold Definable2; definable_terms) fun γ hγ a ha ↦ by
      obtain ⟨haW, haf, haS, haa⟩ := mem_conds.mp ha
      obtain ⟨c, hc₁, hc₂, hc₃⟩ := hSc γ hγ
      have hf : {j | ∃ t ∈ a, Comp S t (c j)}.Finite := by
        have : {j | ∃ t ∈ a, Comp S t (c j)} ⊆ ⋃ t ∈ {t | t ∈ a}, ({j | t = c j} ∪
            {j | ZFSet.pair t (c j) ∈ S} ∪ {j | ZFSet.pair (c j) t ∈ S}) := fun j ⟨t, ht, h⟩ ↦ by
          refine Set.mem_iUnion₂.mpr ⟨t, ht, ?_⟩
          rcases h with h | h | h
          exacts [.inl (.inl h), .inl (.inr h), .inr h]
        refine (haf.biUnion fun t ht ↦ .union (.union ?_ ?_) ?_).subset this
        · exact Set.Subsingleton.finite fun j hj j' hj' ↦
            hc₂ j j' (.inl ((show t = c j from hj).symm.trans hj'))
        · exact Set.Subsingleton.finite fun j hj j' hj' ↦ hc₃ t j j' hj hj'
        · exact Set.Subsingleton.finite fun j hj j' hj' ↦
            hc₂ j j' (hST.conn _ (hc₁ j).1 _ (hc₁ j').1 t (haW ht) hj hj')
      obtain ⟨j, hj⟩ := hf.exists_notMem
      obtain ⟨hcW, hγc, hcS⟩ := hc₁ j
      have hb : {c j} ∈ conds N S := mem_conds.mpr ⟨fun x hx ↦ ZFSet.mem_singleton.mp hx ▸ hcW,
        by simp, fun x hx ↦ ZFSet.mem_singleton.mp hx ▸ hcS, fun x hx y hy ↦ by
          rw [ZFSet.mem_singleton.mp hx, ZFSet.mem_singleton.mp hy]
          exact hSi _⟩
      obtain ⟨r, hr, h₁, h₂⟩ := compat hS ha hb fun x hx y hy ↦ by
        rw [ZFSet.mem_singleton.mp hy]
        exact ⟨fun h ↦ hj ⟨x, hx, .inr (.inl h)⟩, fun h ↦ hj ⟨x, hx, .inr (.inr h)⟩⟩
      exact ⟨r, ZFSet.mem_sep.mpr ⟨hr, c j, ((le_iff hS).mp h₂).2.2 (ZFSet.mem_singleton.mpr rfl),
        hγc⟩, h₁⟩
  refine ⟨antichainPoset hS, ?_, fun T' hT' ↦ keeps hS hST hSi hSa hT',
    hasCountableTraces hS hST hSt hSi hSa, 𝒟, h𝒟, h𝒟i, h𝒟d,
    fun H hH hHP hd hD ↦ ?_⟩
  · exact hasInjectionIn_trans hP (b3FinSubsetsIn_mem hW) hW
      (hasInjectionIn_of_subset hP ZFSet.sep_subset) (b3_hasInjectionIn_finSubsetsIn hW hW
        isCardinalIn_aleph1In omega_subset_aleph1In (hasInjectionIn_refl hW))
  have hX {x : ZFSet.{u}} (hx : x ∈ ZFSet.sUnion H) : ∃ a ∈ H, x ∈ a ∧ a ⊆ aleph1In N ∧
      Free (aleph1In N) S a := by
    obtain ⟨a, ha, hx⟩ := ZFSet.mem_sUnion.mp hx
    obtain ⟨h₁, -, h₂⟩ := mem_conds.mp (hHP ha)
    exact ⟨a, ha, hx, h₁, h₂⟩
  obtain ⟨β, hβ, h⟩ := hSa (ZFSet.sUnion H) (sUnion_mem hH) (fun x hx ↦ by
    obtain ⟨a, -, hx, h, -⟩ := hX hx
    exact h hx) (fun x hx ↦ by
      obtain ⟨a, -, hx, -, h, -⟩ := hX hx
      exact h x hx) fun x hx y hy ↦ by
        obtain ⟨a, ha, hx, -⟩ := hX hx
        obtain ⟨b, hb, hy, -⟩ := hX hy
        obtain ⟨r, hr, h₁, h₂⟩ := hd a ha b hb
        exact (mem_conds.mp (hHP hr)).2.2.2 x (((le_iff hS).mp h₁).2.2 hx) y
          (((le_iff hS).mp h₂).2.2 hy)
  obtain ⟨a, ha, haD⟩ := hD _ (hm β hβ)
  obtain ⟨-, x, hx, hβx⟩ := ZFSet.mem_sep.mp haD
  exact ZFSet.mem_asymm hβx (h (ZFSet.mem_sUnion.mpr ⟨a, ha, hx⟩))

end TopologyByExample.Forcing.Runs
