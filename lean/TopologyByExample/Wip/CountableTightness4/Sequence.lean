/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Wip.CountableTightness4.Raw
import TopologyByExample.Forcing.CohenSymmetry.Bounds
import TopologyByExample.Forcing.IndependentSplitting.Stationary
import TopologyByExample.Wip.GoodnessModels3.Maximal

/-!
# Sequences of closed sets which generate maximal filters

Let `J` be an open cover without countable subcover of a countably compact, hereditarily separable
space on `ω₁`, and assume the continuum hypothesis. The closed sets are the closures of the
countable sets, so they can be listed in type `ω₁`. We take a maximal set `G` of closed sets such
that finitely many members of `G` have a common point outside each countable part of the cover. The
intersections of the initial segments of `G`, without the initial segments of `J`, form a decreasing
sequence of nonempty closed sets with empty intersection. A closed set which meets all members of
the sequence contains one of them.

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing.SpacePromise

open TransitiveModel TreePoset PPointLimit PartitionTight CohenSymmetry
open IndependentSplitting (succ_mem_aleph1)
open GoodnessModels (fins mem_fins fins_mem exists_maximal_finite)

variable {V : Set ZFSet.{u}} [TransitiveModel V] {X Y U A : ZFSet.{u}}
variable {C I J a c e i s x y z β γ : ZFSet.{u}}

/-- The set `C` is closed in the space with index `i`. -/
def ClosedAt (V : Set ZFSet.{u}) [TransitiveModel V] (U i C : ZFSet.{u}) : Prop :=
  ∀ x ∈ aleph1In V, x ∉ C → ∃ γ ∈ aleph1In V, At U i γ x ∧ ∀ y ∈ C, ¬ At U i γ y

/-- The set `a` of pairs `(z, x)` describes a decreasing sequence of nonempty closed sets with empty
intersection. It starts with the whole space, it is continuous at limit ordinals, and each closed
set which meets all its members contains one of them. -/
def IsBase (V : Set ZFSet.{u}) [TransitiveModel V] (U i a : ZFSet.{u}) : Prop :=
  ((∀ z ∈ aleph1In V, ∀ y ∈ z, ∀ x ∈ aleph1In V, ZFSet.pair z x ∈ a → ZFSet.pair y x ∈ a) ∧
  (∀ z ∈ aleph1In V, ∀ x ∈ aleph1In V, ZFSet.pair z x ∉ a →
    ∃ γ ∈ aleph1In V, At U i γ x ∧ ∀ y ∈ aleph1In V, At U i γ y → ZFSet.pair z y ∉ a) ∧
  (∀ z ∈ aleph1In V, ∃ x ∈ aleph1In V, ZFSet.pair z x ∈ a) ∧
  ∀ x ∈ aleph1In V, ∃ z ∈ aleph1In V, ZFSet.pair z x ∉ a) ∧
  (∀ x ∈ aleph1In V, ZFSet.pair ∅ x ∈ a) ∧
  (∀ z ∈ aleph1In V, Lim z → ∀ x ∈ aleph1In V,
    (∀ y ∈ z, ZFSet.pair y x ∈ a) → ZFSet.pair z x ∈ a) ∧
  ∀ C ∈ powersetIn V (aleph1In V), ClosedAt V U i C →
    (∀ z ∈ aleph1In V, ∃ x ∈ C, ZFSet.pair z x ∈ a) →
      ∃ z ∈ aleph1In V, ∀ x ∈ aleph1In V, ZFSet.pair z x ∈ a → x ∈ C

/-- Under the continuum hypothesis the countable sets of countable ordinals are the rows of a
table. -/
theorem exists_countable_table (hCH : CHIn V) :
    ∃ T ∈ V, ∀ D ∈ ctbl V (aleph1In V), ∃ α ∈ aleph1In V, ∀ x, ZFSet.pair α x ∈ T ↔ x ∈ D := by
  have h1 := aleph1In_mem (M := V)
  have hC := ctbl_mem h1
  obtain ⟨g, hg, hgf, hgs⟩ := hasSurjectionIn_of_hasInjectionIn hC h1 (empty_mem_ctbl h1)
    (Small.countable_subsets (M := V) (hasInjectionIn_of_subset h1 fun _ h ↦ h) h1 hCH)
  refine ⟨ZFSet.sep (fun e ↦ ∃ α ∈ aleph1In V, ∃ D ∈ ctbl V (aleph1In V), ∃ x ∈ D,
    e = ZFSet.pair α x ∧ ZFSet.pair α D ∈ g) (ZFSet.prod (aleph1In V) (aleph1In V)),
    sep_mem_of_definable (by zfdef) (prod_mem h1 h1), fun D hD ↦ ?_⟩
  obtain ⟨α, hα, h⟩ := hgs D hD
  refine ⟨α, hα, fun x ↦ ⟨fun hx ↦ ?_, fun hx ↦ ZFSet.mem_sep.mpr ⟨ZFSet.pair_mem_prod.mpr
    ⟨hα, ((mem_ctbl h1).mp hD).2.1 hx⟩, α, hα, D, hD, x, hx, rfl, h⟩⟩⟩
  obtain ⟨-, α', -, D', -, x', hx', he, h'⟩ := ZFSet.mem_sep.mp hx
  obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp he
  rwa [((pair_mem_func hgf).mp h).2, ← ((pair_mem_func hgf).mp h').2]

namespace Raw

variable (R : Raw V X U I)

include R

/-- **A maximal filter of closed sets in one space.** -/
theorem exists_isBase (hCH : CHIn V) (hi : i ∈ X) :
    ∃ a ∈ powersetIn V (ZFSet.prod (aleph1In V) (aleph1In V)), IsBase V U i a := by
  have h1 := aleph1In_mem (M := V)
  have hω := omega_mem (M := V)
  have hO := isOrdinal_aleph1In (M := V)
  have hU := R.open_mem
  have hiV := trans R.index_mem hi
  have hP := prod_mem h1 h1
  obtain ⟨T, hT, hTD⟩ := exists_countable_table hCH
  obtain ⟨J, hJ, hJ1, hJc, hJn⟩ := R.uncovered i hi
  let In (γ x : ZFSet.{u}) : Prop := ∀ η ∈ aleph1In V, ZFSet.pair i (ZFSet.pair η x) ∈ U →
    ∃ y ∈ aleph1In V, ZFSet.pair γ y ∈ T ∧ ZFSet.pair i (ZFSet.pair η y) ∈ U
  let Out (b x : ZFSet.{u}) : Prop := ∀ γ ∈ J, γ ∈ b → ZFSet.pair i (ZFSet.pair γ x) ∉ U
  have hOut {b} (hb : b ∈ aleph1In V) : ∃ x ∈ aleph1In V, Out b x := by
    have hs : ZFSet.sep (· ∈ b) J ∈ V := sep_mem_of_definable
      (by have := trans h1 hb; zfdef) hJ
    obtain ⟨x, hx, h⟩ := hJn (ZFSet.sep (· ∈ b) J) ((mem_ctbl h1).mpr ⟨hs, fun _ h ↦
      hJ1 (ZFSet.mem_sep.mp h).1, isCountableIn_of_subset hs (trans h1 hb)
        (fun _ h ↦ (ZFSet.mem_sep.mp h).2) (isCountableIn_of_mem_aleph1In hb)⟩)
        fun _ h ↦ (ZFSet.mem_sep.mp h).1
    exact ⟨x, hx, fun γ hγ hγb ↦ h γ (ZFSet.mem_sep.mpr ⟨hγ, hγb⟩)⟩
  have hInD : Definable2 V In := by unfold In; zfdef
  have hOutD : Definable2 V Out := by unfold Out; zfdef
  -- the maximal set
  let F := ZFSet.sep (fun k ↦ ∀ b ∈ aleph1In V, ∃ x ∈ aleph1In V, (∀ γ ∈ k, In γ x) ∧ Out b x)
    (fins (aleph1In V))
  have hF : F ∈ V := sep_mem_of_definable (by zfdef [hInD, hOutD]) (fins_mem h1)
  obtain ⟨G, hG, hG1, -, hGF, hGm⟩ := exists_maximal_finite h1 hF (empty_mem V)
    (ZFSet.empty_subset _) fun k hk hk0 ↦ ZFSet.mem_sep.mpr ⟨hk, fun b hb ↦
      let ⟨x, hx, h⟩ := hOut hb
      ⟨x, hx, fun γ hγ ↦ (ZFSet.notMem_empty _ (hk0 hγ)).elim, h⟩⟩
  let a := ZFSet.sep (fun e ↦ ∃ z ∈ aleph1In V, ∃ x ∈ aleph1In V, e = ZFSet.pair z x ∧
    (∀ γ ∈ G, γ ∈ z → In γ x) ∧ Out z x) (ZFSet.prod (aleph1In V) (aleph1In V))
  have ha : a ∈ V := sep_mem_of_definable (by zfdef [hInD, hOutD]) hP
  have hma {z x} (hz : z ∈ aleph1In V) (hx : x ∈ aleph1In V) :
      ZFSet.pair z x ∈ a ↔ (∀ γ ∈ G, γ ∈ z → In γ x) ∧ Out z x := by
    refine ⟨fun h ↦ ?_, fun h ↦
      ZFSet.mem_sep.mpr ⟨ZFSet.pair_mem_prod.mpr ⟨hz, hx⟩, z, hz, x, hx, rfl, h⟩⟩
    obtain ⟨-, z', -, x', -, he, h⟩ := ZFSet.mem_sep.mp h
    obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp he
    exact h
  have hInc {γ x} (hx : x ∈ aleph1In V) (h : ¬ In γ x) :
      ∃ η ∈ aleph1In V, At U i η x ∧ ∀ y ∈ aleph1In V, At U i η y → ¬ In γ y := by
    simp only [In] at h
    push Not at h
    obtain ⟨η, hη, h2, h3⟩ := h
    exact ⟨η, hη, h2, fun y hy hyη hyI ↦
      let ⟨w, hw, h4, h5⟩ := hyI η hη hyη
      h3 w hw h4 h5⟩
  refine ⟨a, (mem_powersetIn hP).mpr ⟨ha, ZFSet.sep_subset⟩,
    ⟨fun z hz y hy x hx h ↦ ?_, fun z hz x hx h ↦ ?_, fun z hz ↦ ?_, fun x hx ↦ ?_⟩,
    fun x hx ↦ ?_, fun z hz hl x hx h ↦ ?_, fun C hC hCc hCm ↦ ?_⟩
  · have hyz := (hO.mem hz).isTransitive _ hy
    obtain ⟨h2, h3⟩ := (hma hz hx).mp h
    exact (hma (hO.isTransitive.mem_trans hy hz) hx).mpr
      ⟨fun γ hγ h ↦ h2 γ hγ (hyz h), fun γ hγ h ↦ h3 γ hγ (hyz h)⟩
  · by_cases h2 : ∀ γ ∈ G, γ ∈ z → In γ x
    · have h3 : ¬ Out z x := fun h3 ↦ h ((hma hz hx).mpr ⟨h2, h3⟩)
      simp only [Out] at h3
      push Not at h3
      obtain ⟨γ, hγ, hγz, h3⟩ := h3
      exact ⟨γ, hJ1 hγ, h3, fun y hy hyγ h ↦ ((hma hz hy).mp h).2 γ hγ hγz hyγ⟩
    · push Not at h2
      obtain ⟨γ, hγ, hγz, h2⟩ := h2
      obtain ⟨η, hη, h3, h4⟩ := hInc hx h2
      exact ⟨η, hη, h3, fun y hy hyη h ↦ h4 y hy hyη (((hma hz hy).mp h).1 γ hγ hγz)⟩
  · rcases ZFSet.eq_empty_or_nonempty z with rfl | ⟨y, hy⟩
    · obtain ⟨x, hx, h⟩ := hOut hz
      exact ⟨x, hx, (hma hz hx).mpr ⟨fun _ _ h ↦ (ZFSet.notMem_empty _ h).elim, h⟩⟩
    have hzV := trans h1 hz
    obtain ⟨e, he, hef, hes⟩ := hasSurjectionIn_of_hasInjectionIn hzV hω hy
      (isCountableIn_of_mem_aleph1In hz)
    obtain ⟨s, hs, hsf, hsP⟩ := exists_selector_of_definable hω h1
      (P := fun n x ↦ (∀ m ∈ n, ∀ γ ∈ G, ZFSet.pair m γ ∈ e → In γ x) ∧ Out z x)
      (by zfdef [hInD, hOutD]) fun n hn ↦ by
        obtain ⟨n, rfl⟩ := mem_omega_iff.mp hn
        have hk : ZFSet.sep (fun γ ↦ ∃ m ∈ (zfNat n : ZFSet.{u}), ZFSet.pair m γ ∈ e) G ∈
            fins (aleph1In V) := by
          refine mem_fins.mpr ⟨fun _ h ↦ hG1 (ZFSet.mem_sep.mp h).1,
            ((Set.finite_lt_nat n).image fun m ↦ apply e (zfNat m)).subset fun γ hγ ↦ ?_⟩
          obtain ⟨-, m, hm, h⟩ := ZFSet.mem_sep.mp hγ
          obtain ⟨m, rfl⟩ := mem_omega_iff.mp (isOrdinal_omega.isTransitive _ hn hm)
          exact ⟨m, zfNat_mem_iff.mp hm, ((pair_mem_func hef).mp h).2.symm⟩
        obtain ⟨-, h⟩ := ZFSet.mem_sep.mp (hGF _ hk fun _ h ↦ (ZFSet.mem_sep.mp h).1)
        obtain ⟨x, hx, h2, h3⟩ := h z hz
        exact ⟨x, hx, fun m hm γ hγ h ↦ h2 γ (ZFSet.mem_sep.mpr ⟨hγ, m, hm, h⟩), h3⟩
    obtain ⟨x, hx, h⟩ := R.cluster_at hi hω ⟨fun _ h ↦ h, fun n hn ↦
      ⟨_, ZFSet.omega_succ hn, ZFSet.mem_insert _ _⟩⟩ hs hsf
    refine ⟨x, hx, (hma hz hx).mpr ⟨fun γ hγ hγz η hη hxη ↦ ?_, fun γ hγ hγz hxγ ↦ ?_⟩⟩
    · obtain ⟨m, hm, hmγ⟩ := hes γ hγz
      obtain ⟨k, hk, hmk, h2⟩ := h η hη hxη m hm
      exact (hsP k hk).1 m hmk γ hγ hmγ η hη h2
    · obtain ⟨k, hk, -, h2⟩ := h γ (hJ1 hγ) hxγ _ ZFSet.omega_zero
      exact (hsP k hk).2 γ hγ hγz h2
  · obtain ⟨γ, hγ, h⟩ := hJc x hx
    have hγ' := succ_mem_aleph1 (hJ1 hγ)
    exact ⟨_, hγ', fun h' ↦ ((hma hγ' hx).mp h').2 γ hγ (ZFSet.mem_insert _ _) h⟩
  · exact (hma (omega_subset_aleph1In ZFSet.omega_zero) hx).mpr
      ⟨fun _ _ h ↦ (ZFSet.notMem_empty _ h).elim, fun _ _ h ↦ (ZFSet.notMem_empty _ h).elim⟩
  · refine (hma hz hx).mpr ⟨fun γ hγ hγz ↦ ?_, fun γ hγ hγz ↦ ?_⟩
    all_goals
      obtain ⟨y, hy, hγy⟩ := hl.2 γ hγz
      have h := (hma (hO.isTransitive.mem_trans hy hz) hx).mp (h y hy)
    exacts [h.1 γ hγ hγy, h.2 γ hγ hγy]
  · obtain ⟨hCV, hC1⟩ := (mem_powersetIn h1).mp hC
    obtain ⟨D, hD, hDC, hDd⟩ := R.separable i hi C hCV hC1
    obtain ⟨γ, hγ, hγD⟩ := hTD D hD
    have hCI {x} (hx : x ∈ aleph1In V) : In γ x ↔ x ∈ C := by
      refine ⟨fun h ↦ by_contra fun hn ↦ ?_, fun h η hη hxη ↦ ?_⟩
      · obtain ⟨η, hη, h2, h3⟩ := hCc x hx hn
        obtain ⟨y, -, h4, h5⟩ := h η hη h2
        exact h3 y (hDC ((hγD y).mp h4)) h5
      · obtain ⟨y, hy, h2⟩ := hDd x h η hη hxη
        exact ⟨y, hC1 (hDC hy), (hγD y).mpr hy, h2⟩
    have hγ' := succ_mem_aleph1 hγ
    suffices hγG : γ ∈ G from ⟨_, hγ', fun x hx h ↦
      (hCI hx).mp (((hma hγ' hx).mp h).1 γ hγG (ZFSet.mem_insert _ _))⟩
    by_contra hγG
    obtain ⟨k, hk, hkF, hkG⟩ := hGm γ hγ hγG
    refine hkF (ZFSet.mem_sep.mpr ⟨hk, fun b hb ↦ ?_⟩)
    obtain ⟨hk1, hkf⟩ := mem_fins.mp hk
    obtain ⟨z, hz, hbz, hkz⟩ : ∃ z ∈ aleph1In V, b ⊆ z ∧ ∀ β ∈ {β | β ∈ k}, β ∈ z := by
      refine hkf.induction_on_subset _ ⟨b, hb, fun _ h ↦ h, fun _ h ↦ h.elim⟩ ?_
      rintro β K hβ hK - ⟨z, hz, h2, h3⟩
      obtain ⟨m, hm, h4, h5⟩ := exists_max hz (succ_mem_aleph1 (hk1 hβ))
      refine ⟨m, hm, fun _ h ↦ h4 (h2 h), fun β' hβ' ↦ ?_⟩
      rcases Set.mem_insert_iff.mp hβ' with rfl | hβ'
      exacts [h5 (ZFSet.mem_insert _ _), h4 (h3 β' hβ')]
    obtain ⟨x, hxC, h⟩ := hCm z hz
    have hx := hC1 hxC
    obtain ⟨h2, h3⟩ := (hma hz hx).mp h
    refine ⟨x, hx, fun β hβ ↦ ?_, fun β hβ hβb ↦ h3 β hβ (hbz hβb)⟩
    rcases hkG β hβ with h | rfl
    exacts [h2 β h (hkz β hβ), (hCI hx).mpr hxC]

end Raw

/-- A closed set which meets all closed sets of the sequence contains one of them. -/
def Captures (V : Set ZFSet.{u}) [TransitiveModel V] (X U A : ZFSet.{u}) : Prop :=
  ∀ i ∈ X, ∀ C ∈ powersetIn V (aleph1In V), ClosedAt V U i C →
    (∀ z ∈ aleph1In V, ∃ x ∈ C, At A i z x) →
      ∃ z ∈ aleph1In V, ∀ x ∈ aleph1In V, At A i z x → x ∈ C

/-- **The closed sequences.** Under the continuum hypothesis there are sequences of closed sets for
all spaces of the family such that each of them generates a maximal filter of closed sets. -/
theorem Raw.exists_closed_subset (R : Raw V X U I) (hCH : CHIn V) : ∃ A,
    A ⊆ ZFSet.prod X (ZFSet.prod (aleph1In V) (aleph1In V)) ∧ Spaces V X U A ∧
    (∀ i ∈ X, ∀ x ∈ aleph1In V, At A i ∅ x) ∧
    (∀ i ∈ X, ∀ z ∈ aleph1In V, Lim z → ∀ x ∈ aleph1In V,
      (∀ y ∈ z, At A i y x) → At A i z x) ∧ Captures V X U A := by
  have h1 := aleph1In_mem (M := V)
  have hX := R.index_mem
  have hU := R.open_mem
  have hP := prod_mem h1 h1
  have hQ := powersetIn_mem hP
  have hQ1 := powersetIn_mem h1
  have h0 := empty_mem V
  obtain ⟨F, hF, hFf, hFb⟩ := exists_selector_of_definable hX hQ (P := IsBase V U)
    (by unfold IsBase ClosedAt At Lim; zfdef) fun i hi ↦ R.exists_isBase hCH hi
  let A := ZFSet.sep (fun e ↦ ∃ i ∈ X, ∃ a ∈ powersetIn V (ZFSet.prod (aleph1In V) (aleph1In V)),
    ∃ d ∈ a, ZFSet.pair i a ∈ F ∧ e = ZFSet.pair i d)
      (ZFSet.prod X (ZFSet.prod (aleph1In V) (aleph1In V)))
  have hA : A ∈ V := sep_mem_of_definable (by zfdef) (prod_mem hX hP)
  have hm {i z x} (hi : i ∈ X) : At A i z x ↔ ZFSet.pair z x ∈ apply F i := by
    have hFi := apply_mem_codomain hFf hi
    refine ⟨fun h ↦ ?_, fun h ↦ ZFSet.mem_sep.mpr ⟨ZFSet.pair_mem_prod.mpr
      ⟨hi, ((mem_powersetIn hP).mp hFi).2 h⟩, i, hi, _, hFi, _, h, mem_of_func hFf hi, rfl⟩⟩
    obtain ⟨-, i', -, a, -, d, hd, h, he⟩ := ZFSet.mem_sep.mp h
    obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp he
    rwa [((pair_mem_func hFf).mp h).2] at hd
  refine ⟨A, ZFSet.sep_subset, ⟨hX, hU, hA, R.cover, R.inter, R.separate, fun i hi ↦ ?_,
    fun i hi ↦ ?_, fun i hi ↦ ?_, fun i hi ↦ ?_⟩, fun i hi ↦ ?_, fun i hi ↦ ?_, fun i hi ↦ ?_⟩
  all_goals
    obtain ⟨⟨h2, h3, h4, h5⟩, h6, h7, h8⟩ := hFb i hi
    simp only [hm hi]
    assumption

/-- There are closed sequences for all spaces of the family. -/
theorem Raw.exists_closed (R : Raw V X U I) (hCH : CHIn V) : ∃ A, Spaces V X U A ∧
    (∀ i ∈ X, ∀ x ∈ aleph1In V, At A i ∅ x) ∧
    (∀ i ∈ X, ∀ z ∈ aleph1In V, Lim z → ∀ x ∈ aleph1In V,
      (∀ y ∈ z, At A i y x) → At A i z x) ∧ Captures V X U A :=
  let ⟨A, _, h⟩ := R.exists_closed_subset hCH
  ⟨A, h⟩

end TopologyByExample.Forcing.SpacePromise
