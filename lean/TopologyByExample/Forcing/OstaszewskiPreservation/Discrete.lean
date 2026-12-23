/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.OstaszewskiPreservation.FiniteSets
import Mathlib.Data.Set.Finite.Lattice
import TopologyByExample.Forcing.CanjarIteration.Definable
import TopologyByExample.Forcing.Internal.Selector
import TopologyByExample.Forcing.MixedIteration.Basic
import TopologyByExample.Forcing.MixedIteration.Posets
import TopologyByExample.Forcing.OstaszewskiModels.Ground
import TopologyByExample.Forcing.SouslinFree.Catch
import all TopologyByExample.Forcing.Examples.SigmaCentredModel7b

/-!
# Martin's axiom and dense systems of neighbourhoods

Under Martin's axiom for `ℵ₁` dense sets there is no dense system of neighbourhoods on `ω₁`. This is
the argument of Szentmiklóssy for compact S-spaces. The conditions are finite sets of points with
neighbourhoods which contain no other point of the set. The poset is ccc by the result on finite
sets and compact sets, and a sufficiently generic filter gives an uncountable discrete set.

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver.
-/

public section

universe u

namespace TopologyByExample.Forcing.SubOstaszewski

open TransitiveModel Runs CanjarIteration

variable {N : Set ZFSet.{u}} [TransitiveModel N] {T : ZFSet.{u}}

/-- The neighbourhoods listed in `F` contain no other points of `F`. -/
private def Disc (W w T F : ZFSet.{u}) : Prop :=
  ∀ x ∈ W, ∀ n ∈ w, ∀ y ∈ W, ∀ m ∈ w, ZFSet.pair x n ∈ F → ZFSet.pair y m ∈ F → x ≠ y →
    ¬ Nb T x n y

/-- The finite sets of points with neighbourhoods which contain no other points. -/
private noncomputable def discs (N : Set ZFSet.{u}) [TransitiveModel N] (T : ZFSet.{u}) :
    ZFSet.{u} :=
  ZFSet.sep (Disc (aleph1In N) ZFSet.omega T)
    (b3FinSubsetsIn N (ZFSet.prod (aleph1In N) ZFSet.omega))

private theorem mem_discs {F : ZFSet.{u}} : F ∈ discs N T ↔
    F ⊆ ZFSet.prod (aleph1In N) ZFSet.omega ∧ {p | p ∈ F}.Finite ∧
      Disc (aleph1In N) ZFSet.omega T F := by
  rw [discs, ZFSet.mem_sep, isFins_b3FinSubsetsIn (prod_mem aleph1In_mem omega_mem), and_assoc]

private theorem discs_mem (hT : T ∈ N) : discs N T ∈ N := by
  have hW := aleph1In_mem (M := N)
  have hw : ZFSet.omega.{u} ∈ N := omega_mem
  have hTr := ran_mem hT
  refine sep_mem' (b3FinSubsetsIn_mem (prod_mem hW hw)) ?_
  unfold Disc Nb
  definable_terms

private theorem empty_mem_discs : ∅ ∈ discs N T :=
  mem_discs.mpr ⟨ZFSet.empty_subset _, by simp,
    fun _ _ _ _ _ _ _ _ h ↦ (ZFSet.notMem_empty _ h).elim⟩

/-- The poset of finite discrete sets. -/
private noncomputable def discPoset (hT : T ∈ N) : ForcingPoset N where
  P := discs N T
  le := ZFSet.pairSep (fun a b ↦ b ⊆ a) (discs N T) (discs N T)
  one := ∅
  P_mem := discs_mem hT
  le_mem := pairSep_mem (by unfold Definable2; definable_terms) (discs_mem hT) (discs_mem hT)
  one_mem := empty_mem N
  one_mem_P := empty_mem_discs
  le_subset := Filling.pairSep_subset
  le_refl _ h := Filling.pair_mem_pairSep.mpr ⟨h, h, fun _ h ↦ h⟩
  le_trans _ _ _ h h' := by
    obtain ⟨h₁, -, h₂⟩ := Filling.pair_mem_pairSep.mp h
    obtain ⟨-, h₃, h₄⟩ := Filling.pair_mem_pairSep.mp h'
    exact Filling.pair_mem_pairSep.mpr ⟨h₁, h₃, h₄.trans h₂⟩
  le_one _ h := Filling.pair_mem_pairSep.mpr ⟨h, empty_mem_discs, ZFSet.empty_subset _⟩

private theorem le_iff (hT : T ∈ N) {a b : ZFSet.{u}} : (discPoset hT).Le a b ↔
    a ∈ discs N T ∧ b ∈ discs N T ∧ b ⊆ a := Filling.pair_mem_pairSep

private theorem compat (hT : T ∈ N) {F F' : ZFSet.{u}} (hF : F ∈ discs N T) (hF' : F' ∈ discs N T)
    (h : ∀ x ∈ aleph1In N, ∀ n ∈ ZFSet.omega.{u}, ∀ y ∈ aleph1In N, ∀ m ∈ ZFSet.omega.{u},
      ZFSet.pair x n ∈ F → ZFSet.pair y m ∈ F' → x ≠ y → ¬ Nb T x n y ∧ ¬ Nb T y m x) :
    (discPoset hT).Compat F F' := by
  obtain ⟨h₁, h₂, h₃⟩ := mem_discs.mp hF
  obtain ⟨h₁', h₂', h₃'⟩ := mem_discs.mp hF'
  have hc : F ∪ F' ∈ discs N T := by
    refine mem_discs.mpr ⟨fun x hx ↦ (ZFSet.mem_union.mp hx).elim (h₁ ·) (h₁' ·),
      (h₂.union h₂').subset fun x hx ↦ ZFSet.mem_union.mp hx,
      fun x hx n hn y hy m hm hxn hym hne ↦ ?_⟩
    rcases ZFSet.mem_union.mp hxn with hxn | hxn <;> rcases ZFSet.mem_union.mp hym with hym | hym
    exacts [h₃ x hx n hn y hy m hm hxn hym hne, (h x hx n hn y hy m hm hxn hym hne).1,
      (h y hy m hm x hx n hn hym hxn hne.symm).2, h₃' x hx n hn y hy m hm hxn hym hne]
  exact ⟨F ∪ F', hc, (le_iff hT).mpr ⟨hc, hF, fun x hx ↦ ZFSet.mem_union.mpr (.inl hx)⟩,
    (le_iff hT).mpr ⟨hc, hF', fun x hx ↦ ZFSet.mem_union.mpr (.inr hx)⟩⟩

/-- The points of a finite set of pairs form a finite set. -/
private theorem finite_points {F : ZFSet.{u}} (hF : {p | p ∈ F}.Finite) :
    {x | ∃ n, ZFSet.pair x n ∈ F}.Finite := by
  classical
  refine (hF.image fun p ↦ Classical.epsilon fun a ↦ ∃ n, p = ZFSet.pair a n).subset ?_
  rintro a ⟨n, ha⟩
  refine ⟨_, ha, ?_⟩
  obtain ⟨m, hm⟩ := Classical.epsilon_spec
    (p := fun a' ↦ ∃ m, ZFSet.pair a n = ZFSet.pair a' m) ⟨a, n, rfl⟩
  exact (ZFSet.pair_inj.mp hm).1.symm

/-- The poset is ccc. -/
private theorem hasCCC (hT : T ∈ N) (h : IsDenseSystemIn N T) : HasCCC N (discPoset hT) := by
  intro 𝒜 h𝒜 hAa
  by_contra hcount
  obtain ⟨i, hi, hif, hii⟩ := hasInjectionIn_aleph1_of_not_isCountableIn h𝒜 hcount
  have hw : ZFSet.omega.{u} ∈ N := omega_mem
  have hW := aleph1In_mem (M := N)
  have hWo := isOrdinal_aleph1In (M := N)
  have hP := discs_mem hT
  have hTr := ran_mem hT
  have hΦ := isFins_b3FinSubsetsIn hW
  have hΦN := b3FinSubsetsIn_mem hW
  have hE := isFins_b3FinSubsetsIn (prod_mem hw hW)
  have hEN := b3FinSubsetsIn_mem (prod_mem hw hW)
  have hin := isFunction_of_isFunc hif
  have hic {c : ZFSet.{u}} (hc : c ∈ aleph1In N) : apply i c ∈ discs N T :=
    hAa.1 (apply_mem_codomain hif hc)
  have hip {c : ZFSet.{u}} (hc : c ∈ aleph1In N) : ZFSet.pair c (apply i c) ∈ i :=
    pair_apply_mem hin ((dom_eq_of_isFunc hif).symm ▸ hc)
  let D := ZFSet.pairSep (fun c x ↦ ∃ F ∈ discs N T, ZFSet.pair c F ∈ i ∧ ∃ n ∈ ZFSet.omega.{u},
    ZFSet.pair x n ∈ F) (aleph1In N) (aleph1In N)
  have hD : D ∈ N := pairSep_mem (by unfold Definable2; definable_terms) hW hW
  have hDm {c x : ZFSet.{u}} (hc : c ∈ aleph1In N) :
      ZFSet.pair c x ∈ D ↔ ∃ n, ZFSet.pair x n ∈ apply i c := by
    refine Filling.pair_mem_pairSep.trans ⟨?_, fun ⟨n, hn⟩ ↦ ?_⟩
    · rintro ⟨-, -, F, -, hF, n, -, hx⟩
      exact ⟨n, by rwa [apply_eq_of_mem hin hF]⟩
    · obtain ⟨h₁, h₂⟩ := ZFSet.pair_mem_prod.mp ((mem_discs.mp (hic hc)).1 hn)
      exact ⟨hc, h₁, _, hic hc, hip hc, n, h₂, hn⟩
  have hDf {c : ZFSet.{u}} (hc : c ∈ aleph1In N) : ∃ G ∈ b3FinSubsetsIn N (aleph1In N),
      ∀ x, x ∈ G ↔ ZFSet.pair c x ∈ D := by
    obtain ⟨G, hG, hGm⟩ := hΦ.exists_eq (finite_points (mem_discs.mp (hic hc)).2.1) fun x ⟨n, hn⟩ ↦
      (ZFSet.pair_mem_prod.mp ((mem_discs.mp (hic hc)).1 hn)).1
    exact ⟨G, hG, fun x ↦ (hGm x).trans (hDm hc).symm⟩
  have hu : ∀ β ∈ aleph1In N, ∃ c ∈ aleph1In N, β ∈ c := fun β hβ ↦
    ⟨_, isLimitOrdinal_aleph1In.2.2 β hβ, ZFSet.mem_insert _ _⟩
  -- the number of points can be fixed, and the points form a Δ-system
  obtain ⟨k, hk, hku⟩ := exists_unbounded_piece (N := N) hw isCountableIn_omega hW
    (R := fun k c ↦ ∃ G ∈ b3FinSubsetsIn N (aleph1In N), (∀ x ∈ aleph1In N, ZFSet.pair c x ∈ D →
      x ∈ G) ∧ Fits (b3FinSubsetsIn N (ZFSet.prod ZFSet.omega (aleph1In N))) k G) (by
        unfold Definable2 Fits; definable_terms) hu subset_rfl fun c hc ↦ by
      obtain ⟨G, hG, hGm⟩ := hDf hc
      obtain ⟨k, hk⟩ := ((hΦ G).mp hG).2.exists_encard_eq_coe
      exact ⟨_, zfNat_mem_omega k, G, hG, fun x _ hx ↦ (hGm x).mpr hx,
        (fits_iff hE ((hΦ G).mp hG).1 ((hΦ G).mp hG).2).mpr hk.le⟩
  have hkN := trans hw hk
  obtain ⟨k, rfl⟩ := mem_omega_iff.mp hk
  let J₁ := ZFSet.sep (fun c ↦ ∃ G ∈ b3FinSubsetsIn N (aleph1In N), (∀ x ∈ aleph1In N,
    ZFSet.pair c x ∈ D → x ∈ G) ∧ Fits (b3FinSubsetsIn N (ZFSet.prod ZFSet.omega (aleph1In N)))
      (zfNat.{u} k) G) (aleph1In N)
  have hJ₁ : J₁ ∈ N := sep_mem' hW (by unfold Fits; definable_terms)
  obtain ⟨J, hJ, hJJ, hJu, r, hr, hrJ, hrt⟩ := exists_root hD hJ₁ ZFSet.sep_subset
    (fun β hβ ↦ by
      obtain ⟨c, hc, h, hβc⟩ := hku β hβ
      exact ⟨c, ZFSet.mem_sep.mpr ⟨hc, h⟩, hβc⟩) hΦ hΦN fun c hc ↦ by
        obtain ⟨-, G, hG, hGc, -⟩ := ZFSet.mem_sep.mp hc
        exact ⟨G, hG, hGc⟩
  have hJW : J ⊆ aleph1In N := hJJ.trans ZFSet.sep_subset
  obtain ⟨hrW, hrf⟩ := (hΦ r).mp hr
  have hrN := trans hΦN hr
  obtain ⟨j, hj, hjf, hjs⟩ := exists_selector_of_definable (M := N) (P := fun β c ↦ β ∈ c) hW hJ
    (by unfold Definable2; definable_terms) hJu
  have hjn := isFunction_of_isFunc hjf
  have hjJ {β : ZFSet.{u}} (hβ : β ∈ aleph1In N) : apply j β ∈ J := apply_mem_codomain hjf hβ
  have hjp {β : ZFSet.{u}} (hβ : β ∈ aleph1In N) : ZFSet.pair β (apply j β) ∈ j :=
    pair_apply_mem hjn ((dom_eq_of_isFunc hjf).symm ▸ hβ)
  let V := ZFSet.pairSep (fun β x ↦ ∃ c ∈ J, ZFSet.pair β c ∈ j ∧ ∃ F ∈ discs N T,
    ZFSet.pair c F ∈ i ∧ ∃ y ∈ aleph1In N, y ∉ r ∧ ∃ m ∈ ZFSet.omega.{u}, ZFSet.pair y m ∈ F ∧
      Nb T y m x) (aleph1In N) (aleph1In N)
  have hV : V ∈ N := pairSep_mem (by unfold Definable2 Nb; definable_terms) hW hW
  have hVm {β x : ZFSet.{u}} (hβ : β ∈ aleph1In N) : ZFSet.pair β x ∈ V ↔ ∃ y ∈ aleph1In N,
      y ∉ r ∧ ∃ m ∈ ZFSet.omega.{u}, ZFSet.pair y m ∈ apply i (apply j β) ∧ Nb T y m x := by
    refine Filling.pair_mem_pairSep.trans ⟨?_, fun ⟨y, hy, hyr, m, hm, hym, hx⟩ ↦ ?_⟩
    · rintro ⟨-, -, c, hc, hβc, F, -, hF, hx⟩
      rwa [apply_eq_of_mem hjn hβc, apply_eq_of_mem hin hF]
    · have hc := hJW (hjJ hβ)
      exact ⟨hβ, (h.nb_mem hx).2, _, hjJ hβ, hjp hβ, _, hic hc, hip hc, y, hy, hyr, m, hm, hym, hx⟩
  refine not_hits h hT hV (fun β hβ ↦ ?_) k fun γ hγ ↦ ?_
  · have hc := hJW (hjJ hβ)
    let s := ZFSet.sep (fun p ↦ ∀ y m, p = ZFSet.pair y m → y ∉ r) (apply i (apply j β))
    have hs := h.cpt_cov (s := s) ((mem_discs.mp (hic hc)).2.1.subset fun p hp ↦
      (ZFSet.mem_sep.mp hp).1)
    convert hs using 1
    ext x
    refine (hVm hβ).trans ⟨?_, ?_⟩
    · rintro ⟨y, hy, hyr, m, hm, hym, hx⟩
      exact ⟨y, hy, m, hm, ZFSet.mem_sep.mpr ⟨hym, fun y' m' he ↦
        (ZFSet.pair_inj.mp he).1 ▸ hyr⟩, hx⟩
    · rintro ⟨y, hy, m, hm, hym, hx⟩
      obtain ⟨h₁, h₂⟩ := ZFSet.mem_sep.mp hym
      exact ⟨y, hy, h₂ y m rfl, m, hm, h₁, hx⟩
  obtain ⟨γ₁, hγ₁, hγr⟩ := exists_finite_bound (N := N) (hrf.insert γ) (by
    rintro x (rfl | hx)
    exacts [hγ, hrW hx])
  obtain ⟨ε, hε, hεr⟩ := hrt γ₁ hγ₁
  obtain ⟨c, hcJ, hεc⟩ := hJu ε hε
  have hcW := hJW hcJ
  obtain ⟨Gc, hGc, hGcm⟩ := hDf hcW
  obtain ⟨hGcW, hGcf⟩ := (hΦ Gc).mp hGc
  obtain ⟨G, hG, hGm⟩ := hΦ.exists_eq (S := {x | ZFSet.pair c x ∈ D ∧ x ∉ r})
    (hGcf.subset fun x hx ↦ (hGcm x).mpr hx.1) fun x hx ↦ hGcW ((hGcm x).mpr hx.1)
  obtain ⟨b₀, hb₀, hb₀c⟩ := exists_finite_bound (N := N) hGcf fun x hx ↦ hGcW hx
  obtain ⟨ε', hε', hε'r⟩ := hrt b₀ hb₀
  obtain ⟨b, hb, hbm⟩ := exists_finite_bound (N := N) (F := {ε', c}) (by simp) (by
    rintro x (rfl | rfl)
    exacts [hε', hcW])
  refine ⟨G, hG, fun x hx hxγ ↦ ?_, ?_, b, hb, fun β hβ hβb ↦ ?_⟩
  · obtain ⟨h₁, h₂⟩ := (hGm x).mp hx
    exact h₂ (hεr c hcJ hεc x ((hWo.mem hγ₁).isTransitive.mem_trans hxγ (hγr γ (.inl rfl))) h₁)
  · obtain ⟨-, G', hG', h₁, h₂⟩ := ZFSet.mem_sep.mp (hJJ hcJ)
    obtain ⟨hGW', hGf'⟩ := (hΦ G').mp hG'
    refine (Set.encard_le_encard fun x hx ↦ ?_).trans ((fits_iff hE hGW' hGf').mp h₂)
    have := ((hGm x).mp hx).1
    exact h₁ x (hGcW ((hGcm x).mpr this)) this
  have hβj {z : ZFSet.{u}} (hz : z ∈ b) : z ∈ apply j β := by
    have hzβ : z ∈ β := by
      rcases (hWo.mem hβ).mem_trichotomous (hWo.mem hb) with h' | h' | h'
      exacts [(hβb h').elim, h' ▸ hz, (hWo.mem hβ).isTransitive.mem_trans hz h']
    exact (hWo.mem (hJW (hjJ hβ))).isTransitive.mem_trans hzβ (hjs β hβ)
  have hc'J := hjJ hβ
  have hc'W := hJW hc'J
  have hcc : c ≠ apply j β := fun he ↦ by
    have := hβj (hbm c (by simp))
    exact ZFSet.mem_irrefl _ (he ▸ this)
  have hno : ¬ (discPoset hT).Compat (apply i c) (apply i (apply j β)) := fun hcomp ↦ by
    refine hAa.2 _ (apply_mem_codomain hif hcW) _ (apply_mem_codomain hif hc'W) (fun he ↦ hcc ?_)
      hcomp
    exact hii c hcW _ hc'W _ (apply_mem_codomain hif hcW) (hip hcW) (he ▸ hip hc'W)
  by_contra! hGV
  refine hno (compat hT (hic hcW) (hic hc'W) fun x hx n hn y hy m hm hxn hym hne ↦ ?_)
  have hd := (mem_discs.mp (hic hcW)).2.2
  have hd' := (mem_discs.mp (hic hc'W)).2.2
  have hxD := (hDm hcW).mpr ⟨n, hxn⟩
  have hyD := (hDm hc'W).mpr ⟨m, hym⟩
  have hxr (hxr : x ∈ r) : ¬ Nb T y m x := by
    obtain ⟨n', hn'⟩ := (hDm hc'W).mp (hrJ _ hc'J x hxr)
    exact hd' y hy m hm x hx n' (ZFSet.pair_mem_prod.mp ((mem_discs.mp (hic hc'W)).1 hn')).2
      hym hn' hne.symm
  by_cases hyr : y ∈ r
  · obtain ⟨m', hm'⟩ := (hDm hcW).mp (hrJ c hcJ y hyr)
    refine ⟨hd x hx n hn y hy m' (ZFSet.pair_mem_prod.mp ((mem_discs.mp (hic hcW)).1 hm')).2
      hxn hm' hne, ?_⟩
    by_cases hx' : x ∈ r
    · exact hxr hx'
    intro hnb
    refine hx' (hεr c hcJ hεc x ?_ hxD)
    rcases h.nb_le hm hnb with he | he
    exacts [(hne he).elim, (hWo.mem hγ₁).isTransitive.mem_trans he (hγr y (.inr hyr))]
  · refine ⟨fun hnb ↦ hyr (hε'r _ hc'J (hβj (hbm ε' (by simp))) y ?_ hyD), fun hnb ↦ ?_⟩
    · have hxb := hb₀c x ((hGcm x).mpr hxD)
      rcases h.nb_le hn hnb with he | he
      exacts [(hne he.symm).elim, (hWo.mem hb₀).isTransitive.mem_trans he hxb]
    · by_cases hx' : x ∈ r
      · exact hxr hx' hnb
      · exact hGV x ((hGm x).mpr ⟨hxD, hx'⟩) ((hVm hβ).mpr ⟨y, hy, hyr, m, hm, hym, hnb⟩)

/-- An uncountable set has two disjoint uncountable subsets. -/
private theorem exists_disjoint {Z : ZFSet.{u}} (hZ : Z ∈ N) (hZu : ¬ IsCountableIn N Z) :
    ∃ Y ∈ N, ∃ Y' ∈ N, Y ⊆ Z ∧ Y' ⊆ Z ∧ ¬ IsCountableIn N Y ∧ ¬ IsCountableIn N Y' ∧
      ∀ y ∈ Y, y ∉ Y' := by
  have hw : ZFSet.omega.{u} ∈ N := omega_mem
  have hW := aleph1In_mem (M := N)
  obtain ⟨i, hi, hif, hii⟩ := hasInjectionIn_aleph1_of_not_isCountableIn hZ hZu
  obtain ⟨ι, hι, hιf, hιi⟩ := hasInjectionIn_prod_of_bounds hW isCardinalIn_aleph1In
    omega_subset_aleph1In hW hw (hasInjectionIn_refl hW)
      (hasInjectionIn_of_subset hw omega_subset_aleph1In)
  let Q (k : ℕ) := ZFSet.sep (fun z ↦ ∃ c ∈ aleph1In N, ∃ ξ ∈ aleph1In N,
    ZFSet.pair (ZFSet.pair c (zfNat.{u} k)) ξ ∈ ι ∧ ZFSet.pair ξ z ∈ i) Z
  have hQ (k : ℕ) : Q k ∈ N := by
    have hk : zfNat.{u} k ∈ N := trans hw (zfNat_mem_omega k)
    exact sep_mem' hZ (by definable_terms)
  have hQu (k : ℕ) : ¬ IsCountableIn N (Q k) := fun hc ↦ by
    have hk : zfNat.{u} k ∈ N := trans hw (zfNat_mem_omega k)
    obtain ⟨g, hg, hgf, hgs⟩ := exists_selector_of_definable (M := N) (P := fun c z ↦
      ∃ ξ ∈ aleph1In N, ZFSet.pair (ZFSet.pair c (zfNat.{u} k)) ξ ∈ ι ∧ ZFSet.pair ξ z ∈ i) hW
        (hQ k) (by unfold Definable2; definable_terms) fun c hc ↦ by
          have hck := ZFSet.pair_mem_prod.mpr ⟨hc, zfNat_mem_omega k⟩
          have h₁ := pair_apply_mem (isFunction_of_isFunc hιf) ((dom_eq_of_isFunc hιf).symm ▸ hck)
          have h₂ := apply_mem_codomain hιf hck
          have h₃ := pair_apply_mem (isFunction_of_isFunc hif) ((dom_eq_of_isFunc hif).symm ▸ h₂)
          exact ⟨_, ZFSet.mem_sep.mpr ⟨apply_mem_codomain hif h₂, c, hc, _, h₂, h₁, h₃⟩,
            _, h₂, h₁, h₃⟩
    refine not_isCountableIn_aleph1In (hasInjectionIn_trans hW (hQ k) hw
      ⟨g, hg, hgf, fun c hc c' hc' z hz h₁ h₂ ↦ ?_⟩ hc)
    obtain ⟨ξ, hξ, h₃, h₄⟩ := hgs c hc
    obtain ⟨ξ', hξ', h₅, h₆⟩ := hgs c' hc'
    rw [apply_eq_of_mem (isFunction_of_isFunc hgf) h₁] at h₄
    rw [apply_eq_of_mem (isFunction_of_isFunc hgf) h₂] at h₆
    obtain rfl := hii ξ hξ ξ' hξ' z (ZFSet.sep_subset hz) h₄ h₆
    exact (ZFSet.pair_inj.mp (hιi _ (ZFSet.pair_mem_prod.mpr ⟨hc, zfNat_mem_omega k⟩) _
      (ZFSet.pair_mem_prod.mpr ⟨hc', zfNat_mem_omega k⟩) ξ hξ h₃ h₅)).1
  refine ⟨Q 0, hQ 0, Q 1, hQ 1, ZFSet.sep_subset, ZFSet.sep_subset, hQu 0, hQu 1,
    fun z hz hz' ↦ ?_⟩
  obtain ⟨hzZ, c, hc, ξ, hξ, h₃, h₄⟩ := ZFSet.mem_sep.mp hz
  obtain ⟨-, c', hc', ξ', hξ', h₅, h₆⟩ := ZFSet.mem_sep.mp hz'
  obtain rfl := hii ξ hξ ξ' hξ' z hzZ h₄ h₆
  have := (ZFSet.pair_inj.mp (hιi _ (ZFSet.pair_mem_prod.mpr ⟨hc, zfNat_mem_omega 0⟩) _
    (ZFSet.pair_mem_prod.mpr ⟨hc', zfNat_mem_omega 1⟩) ξ hξ h₃ h₅)).2
  simpa using zfNat_injective this

/-- **Martin's axiom for `ℵ₁` dense sets refutes dense systems of neighbourhoods.** -/
theorem not_existsDenseSystemIn_of_martinAxiomAleph1In (hMA : MartinAxiomAleph1In N) :
    ¬ ExistsDenseSystemIn N := by
  rintro ⟨T, hT, h⟩
  have hw : ZFSet.omega.{u} ∈ N := omega_mem
  have hW := aleph1In_mem (M := N)
  have hWo := isOrdinal_aleph1In (M := N)
  have hP := discs_mem hT
  have hE := isFins_b3FinSubsetsIn (prod_mem hW hw)
  obtain ⟨𝒟, h𝒟, h𝒟i, h𝒟d, hm⟩ := Filling.exists_dense_family (discPoset hT)
    (R := fun γ F ↦ ∃ x ∈ aleph1In N, γ ∈ x ∧ ∃ n ∈ ZFSet.omega.{u}, ZFSet.pair x n ∈ F)
    (by unfold Definable2; definable_terms) fun γ hγ F hF ↦ by
      obtain ⟨hFs, hFf, hFd⟩ := mem_discs.mp hF
      have hK := finite_points hFf
      have hKW : ∀ x ∈ {x | ∃ n, ZFSet.pair x n ∈ F}, x ∈ aleph1In N := fun x ⟨n, hn⟩ ↦
        (ZFSet.pair_mem_prod.mp (hFs hn)).1
      obtain ⟨b, hb, hbK⟩ := exists_finite_bound (N := N) (hK.insert γ) (by
        rintro x (rfl | hx)
        exacts [hγ, hKW x hx])
      obtain ⟨n, hn⟩ := h.exists_nb_disjoint (K := {x | ∃ n, ZFSet.pair x n ∈ F})
        ⟨hKW, fun φ ↦ ⟨_, subset_rfl, hK, fun x hx ↦
          ⟨x, hx, h.2.1 x (hKW x hx) _ (zfNat_mem_omega _)⟩⟩⟩ hb
            fun hbF ↦ ZFSet.mem_irrefl _ (hbK b (.inr hbF))
      have hF' : insert (ZFSet.pair b (zfNat n)) F ∈ discs N T := by
        refine mem_discs.mpr ⟨fun p hp ↦ ?_, (hFf.insert (ZFSet.pair b (zfNat n))).subset
          fun p hp ↦ ZFSet.mem_insert_iff.mp hp, fun x hx k hk y hy m hm hxk hym hne hnb ↦ ?_⟩
        · rcases ZFSet.mem_insert_iff.mp hp with rfl | hp
          exacts [ZFSet.pair_mem_prod.mpr ⟨hb, zfNat_mem_omega n⟩, hFs hp]
        · rcases ZFSet.mem_insert_iff.mp hxk with he | hxk' <;>
            rcases ZFSet.mem_insert_iff.mp hym with he' | hym'
          · exact hne ((ZFSet.pair_inj.mp he).1.trans (ZFSet.pair_inj.mp he').1.symm)
          · obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp he
            exact hn y ⟨m, hym'⟩ hnb
          · obtain ⟨rfl, -⟩ := ZFSet.pair_inj.mp he'
            have hxy := hbK x (.inr ⟨k, hxk'⟩)
            rcases h.nb_le hk hnb with he | he
            exacts [hne he.symm, ZFSet.mem_asymm hxy he]
          · exact hFd x hx k hk y hy m hm hxk' hym' hne hnb
      exact ⟨_, ZFSet.mem_sep.mpr ⟨hF', b, hb, hbK γ (.inl rfl), _, zfNat_mem_omega n,
        ZFSet.mem_insert _ _⟩, (le_iff hT).mpr ⟨hF', hF, fun p hp ↦ ZFSet.mem_insert_of_mem _ hp⟩⟩
  obtain ⟨H, hH, hHP, -, -, hd, hHD⟩ := hMA (discPoset hT) (hasCCC hT h)
    (hasInjectionIn_trans hP (b3FinSubsetsIn_mem (prod_mem hW hw)) hW
      (hasInjectionIn_of_subset hP ZFSet.sep_subset) (b3_hasInjectionIn_finSubsetsIn
        (prod_mem hW hw) hW isCardinalIn_aleph1In omega_subset_aleph1In
          (hasInjectionIn_prod_of_bounds hW isCardinalIn_aleph1In omega_subset_aleph1In hW hw
            (hasInjectionIn_refl hW) (hasInjectionIn_of_subset hw omega_subset_aleph1In))))
    𝒟 h𝒟 h𝒟i h𝒟d
  let Z := ZFSet.sep (fun x ↦ ∃ F ∈ H, ∃ n ∈ ZFSet.omega.{u}, ZFSet.pair x n ∈ F) (aleph1In N)
  have hZ : Z ∈ N := sep_mem' hW (by definable_terms)
  have hZu : ¬ IsCountableIn N Z := fun hc ↦ by
    obtain ⟨b, hb, hZb⟩ := exists_bound_of_isCountableIn_aleph1 hZ ZFSet.sep_subset hc
    obtain ⟨F, hF, hFD⟩ := hHD _ (hm b hb)
    obtain ⟨-, x, hx, hbx, n, hn, hxn⟩ := ZFSet.mem_sep.mp hFD
    exact ZFSet.mem_asymm hbx (hZb _ (ZFSet.mem_sep.mpr ⟨hx, F, hF, n, hn, hxn⟩))
  obtain ⟨Y, hY, Y', hY', hYZ, hYZ', hYu, hYu', hdis⟩ := exists_disjoint hZ hZu
  obtain ⟨c, hc, hcY⟩ := h.2.2.2 Y hY (hYZ.trans ZFSet.sep_subset) hYu
  obtain ⟨a, ha, hca⟩ := unbounded_of_uncountable_aleph1 hY' (hYZ'.trans ZFSet.sep_subset)
    hYu' c hc
  obtain ⟨haW, F, hF, n, hn, han⟩ := ZFSet.mem_sep.mp (hYZ' ha)
  obtain ⟨y, hy, hay⟩ := hcY a haW hca n hn
  obtain ⟨hyW, F', hF', m, hm, hym⟩ := ZFSet.mem_sep.mp (hYZ hy)
  obtain ⟨F'', hF'', h₁, h₂⟩ := hd F hF F' hF'
  exact (mem_discs.mp (hHP hF'')).2.2 a haW n hn y hyW m hm (((le_iff hT).mp h₁).2.2 han)
    (((le_iff hT).mp h₂).2.2 hym) (fun he ↦ hdis y hy (he ▸ ha)) hay

end TopologyByExample.Forcing.SubOstaszewski
