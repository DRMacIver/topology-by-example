/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Wip.CountableTightness4.Extension
public import TopologyByExample.Wip.CountableTightness5.Codes
import TopologyByExample.Forcing.Precaliber.Toolkit
import TopologyByExample.Forcing.TightnessModels.IncreasingEnumeration
import TopologyByExample.Wip.CountableTightness5.Escape
import TopologyByExample.Wip.CountableTightness5.Trace

/-!
# Codes for sets of points of a compact family

Let `Y` be a compact regular family of subsets of `ω₁` in a transitive model which is not
left-separated, and let `E` be an uncountable set of at most `ℵ₁` points of `Y`. A bijection of `ω₁`
onto `E` gives a code of the space `E`. If `E` has an open cover without countable subcover, a
single function bounds each decreasing table of countable subsets of `E`, and all sequences in `E`
have limits in `E` along the ultrafilter `P`, then the code is relevant. In an extension in which
the space with this code has a left-separated sequence, each family which contains `E` is
left-separated.

If `E` contains limits along `P`, meets all nonempty basic sets of `Y` and does not contain all
points of `Y`, then `E` has an open cover without countable subcover.

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing.SpacePromise

open TransitiveModel TreePoset PPointLimit
open IndependentSplitting (IsUltrafilterIn)

variable {V W : Set ZFSet.{u}} [TransitiveModel V] [TransitiveModel W]
variable {Y E P Z : ZFSet.{u}} {c e i j k x y z β γ : ZFSet.{u}}

/-- Each sequence in `E` has a limit in `E` along `P`. -/
def LimitsIn (V : Set ZFSet.{u}) (P E : ZFSet.{u}) : Prop :=
  ∀ s ∈ V, ZFSet.IsFunc ZFSet.omega E s → ∃ x ∈ E, ∀ γ ∈ x,
    ZFSet.sep (fun k ↦ γ ∈ apply s k) ZFSet.omega ∈ P

/-- A single function serves for all basic open sets, for each decreasing table of countable
subsets of `E`. -/
def BoundedIn (V : Set ZFSet.{u}) [TransitiveModel V] (E : ZFSet.{u}) : Prop :=
  ∀ D ∈ V, D ⊆ ZFSet.prod ZFSet.omega (ZFSet.prod ZFSet.omega E) →
    IsCountableIn V D → (∀ k ∈ ZFSet.omega, ∀ m ∈ ZFSet.omega, ∀ j ∈ m, ∀ x ∈ E,
      ZFSet.pair k (ZFSet.pair m x) ∈ D → ZFSet.pair k (ZFSet.pair j x) ∈ D) →
    ∃ r ∈ V, ZFSet.IsFunc ZFSet.omega ZFSet.omega r ∧ ∀ γ ∈ aleph1In V, ∃ n ∈ ZFSet.omega,
      ∀ k ∈ ZFSet.omega, n ∈ k → (∃ j ∈ ZFSet.omega, ∀ x ∈ E,
        ZFSet.pair k (ZFSet.pair j x) ∈ D → γ ∈ x) →
          ∀ x ∈ E, ZFSet.pair k (ZFSet.pair (apply r k) x) ∈ D → γ ∈ x

/-- Some open cover of `E` has no countable subcover. -/
def UncoveredIn (V : Set ZFSet.{u}) [TransitiveModel V] (E : ZFSet.{u}) : Prop :=
  ∃ J ∈ V, J ⊆ aleph1In V ∧ (∀ x ∈ E, ∃ γ ∈ J, γ ∈ x) ∧
    ∀ c ∈ ctbl V (aleph1In V), c ⊆ J → ∃ x ∈ E, ∀ γ ∈ c, γ ∉ x

/-- The code `i` describes the set `E` of points, listed by the function `e`. -/
structure CodeOf (V : Set ZFSet.{u}) [TransitiveModel V] (E e i : ZFSet.{u}) : Prop where
  mem_codes : i ∈ codes V
  mem : e ∈ V
  func : ZFSet.IsFunc (aleph1In V) E e
  inj : ∀ x ∈ aleph1In V, ∀ y ∈ aleph1In V, apply e x = apply e y → x = y
  surj : ∀ z ∈ E, ∃ x ∈ aleph1In V, apply e x = z
  sub : ∀ z ∈ E, z ⊆ aleph1In V
  iff : ∀ γ, ∀ x ∈ aleph1In V, At (codeTable V) i γ x ↔ γ ∈ apply e x

/-- An uncountable set of at most `ℵ₁` points has a code. -/
theorem exists_codeOf (hE : E ∈ V) (hs : ∀ z ∈ E, z ⊆ aleph1In V) (hc : ¬ IsCountableIn V E)
    (h1E : HasInjectionIn V E (aleph1In V)) : ∃ e i, CodeOf V E e i := by
  have h1 := aleph1In_mem (M := V)
  have hO := isOrdinal_aleph1In (M := V)
  obtain ⟨h, hh, hhf, hhi⟩ := h1E
  let C := ZFSet.sep (fun x ↦ ∃ z ∈ E, ZFSet.pair z x ∈ h) (aleph1In V)
  have hC : C ∈ V := sep_mem_of_definable (by zfdef) h1
  have hC1 : C ⊆ aleph1In V := ZFSet.sep_subset
  have hu : ∀ α ∈ aleph1In V, ∃ β ∈ C, α ∈ β := by
    by_contra! hno
    obtain ⟨α, hα, hno⟩ := hno
    have hα' := isLimitOrdinal_aleph1In.2.2 _ hα
    refine hc (hasInjectionIn_trans hE (trans h1 hα') omega_mem ⟨h, hh, ⟨⟨fun p hp ↦ ?_,
      hhf.2⟩, fun x hx x' hx' y hy ↦ hhi x hx x' hx' y ?_⟩⟩ (isCountableIn_of_mem_aleph1In hα'))
    · obtain ⟨z, hz, x, hx, rfl⟩ := ZFSet.mem_prod.mp (hhf.1 hp)
      refine ZFSet.pair_mem_prod.mpr ⟨hz, ?_⟩
      have h2 := hno x (ZFSet.mem_sep.mpr ⟨hx, z, hz, hp⟩)
      rcases (hO.mem hx).mem_trichotomous (hO.mem hα) with h3 | rfl | h3
      exacts [ZFSet.mem_insert_of_mem _ h3, ZFSet.mem_insert _ _, (h2 h3).elim]
    · exact hO.isTransitive _ hα' hy
  obtain ⟨g, hg, hgf, hgm, hgs⟩ := exists_increasing_enumeration hC hC1 hu
  obtain ⟨e, he, hef, heP⟩ := exists_selector_of_definable h1 hE
    (P := fun x z ↦ ∃ y ∈ aleph1In V, ZFSet.pair x y ∈ g ∧ ZFSet.pair z y ∈ h) (by zfdef)
      fun x hx ↦ by
        have hgx := apply_mem_codomain hgf hx
        obtain ⟨hgx, z, hz, h2⟩ := ZFSet.mem_sep.mp hgx
        exact ⟨z, hz, _, hgx, mem_of_func hgf hx, h2⟩
  have heg {x} (hx : x ∈ aleph1In V) : ZFSet.pair (apply e x) (apply g x) ∈ h := by
    obtain ⟨y, -, h2, h3⟩ := heP x hx
    exact ((pair_mem_func hgf).mp h2).2 ▸ h3
  let i := ZFSet.sep (fun c ↦ ∃ γ ∈ aleph1In V, ∃ x ∈ aleph1In V, c = ZFSet.pair γ x ∧
    ∃ z ∈ E, ZFSet.pair x z ∈ e ∧ γ ∈ z) (ZFSet.prod (aleph1In V) (aleph1In V))
  have hi : i ∈ codes V := mem_codes.mpr
    ⟨sep_mem_of_definable (by zfdef) (prod_mem h1 h1), ZFSet.sep_subset⟩
  refine ⟨e, i, hi, he, hef, fun x hx y hy hxy ↦ ?_, fun z hz ↦ ?_, hs, fun γ x hx ↦ ?_⟩
  · have h2 : apply g x = apply g y :=
      (((pair_mem_func hhf).mp (heg hx)).2).trans (hxy ▸ (((pair_mem_func hhf).mp (heg hy)).2).symm)
    rcases (hO.mem hx).mem_trichotomous (hO.mem hy) with h3 | h3 | h3
    · exact (ZFSet.mem_irrefl _ (h2 ▸ hgm y hy x h3)).elim
    · exact h3
    · exact (ZFSet.mem_irrefl _ (h2 ▸ hgm x hx y h3)).elim
  · have hz' := apply_mem_codomain hhf hz
    obtain ⟨x, hx, h2⟩ := hgs _ (ZFSet.mem_sep.mpr ⟨hz', z, hz, mem_of_func hhf hz⟩)
    refine ⟨x, hx, hhi _ (apply_mem_codomain hef hx) z hz _ hz' ?_ (mem_of_func hhf hz)⟩
    exact h2 ▸ heg hx
  · rw [at_codeTable hi]
    constructor
    · intro h
      obtain ⟨-, γ', -, x', -, h2, z, -, h3, h4⟩ := ZFSet.mem_sep.mp h
      obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp h2
      exact ((pair_mem_func hef).mp h3).2 ▸ h4
    · intro h
      have hz := apply_mem_codomain hef hx
      exact ZFSet.mem_sep.mpr ⟨ZFSet.pair_mem_prod.mpr ⟨hs _ hz h, hx⟩, γ, hs _ hz h, x, hx, rfl,
        _, hz, mem_of_func hef hx, h⟩

namespace CodeOf

variable (K : CodeOf V E e i)

include K

theorem apply_mem (hx : x ∈ aleph1In V) : apply e x ∈ E := apply_mem_codomain K.func hx

theorem trace_eq (hx : x ∈ aleph1In V) : trace V (codeTable V) i x = apply e x := by
  ext γ
  rw [mem_trace, K.iff γ x hx, and_iff_right_of_imp fun h ↦ K.sub _ (K.apply_mem hx) h]

theorem hullAt (hEY : E ⊆ Y) (hr : RegularFamilyIn (aleph1In V) Y)
    (hc : CompactFamilyIn V (aleph1In V) ZFSet.omega Y)
    (hl : ¬ LeftSeparatedIn V (aleph1In V) Y) : HullAt V (codeTable V) i Y :=
  ⟨hr, hc, hl, fun _ hx ↦ K.trace_eq hx ▸ hEY (K.apply_mem hx)⟩

theorem separateAt (hEY : E ⊆ Y) (hr : RegularFamilyIn (aleph1In V) Y) :
    SeparateAt V (codeTable V) i := by
  intro x hx y hy hxy
  obtain ⟨γ, h, h'⟩ := exists_mem_not_mem hr (hEY (K.apply_mem hx)) (hEY (K.apply_mem hy))
    fun h ↦ hxy (K.inj x hx y hy h)
  exact ⟨γ, K.sub _ (K.apply_mem hx) h, (K.iff γ x hx).mpr h, fun h2 ↦ h' ((K.iff γ y hy).mp h2)⟩

theorem uncoveredAt (h : UncoveredIn V E) : UncoveredAt V (codeTable V) i := by
  obtain ⟨J, hJ, hJ1, h2, h3⟩ := h
  refine ⟨J, hJ, hJ1, fun x hx ↦ ?_, fun c hc hcJ ↦ ?_⟩
  · obtain ⟨γ, hγ, h⟩ := h2 _ (K.apply_mem hx)
    exact ⟨γ, hγ, (K.iff γ x hx).mpr h⟩
  · obtain ⟨z, hz, h⟩ := h3 c hc hcJ
    obtain ⟨x, hx, rfl⟩ := K.surj z hz
    exact ⟨x, hx, fun γ hγ h2 ↦ h γ hγ ((K.iff γ x hx).mp h2)⟩

theorem limitsAt (h : LimitsIn V P E) : LimitsAt V (codeTable V) P i := by
  intro s hs hsf
  have hω := omega_mem (M := V)
  have he := K.mem
  obtain ⟨t, ht, htf, htP⟩ := exists_selector_of_definable hω (B := ran e) (ran_mem he)
    (P := fun k z ↦ ∃ x ∈ aleph1In V, ZFSet.pair k x ∈ s ∧ ZFSet.pair x z ∈ e)
      (by have h1 := aleph1In_mem (M := V); zfdef) fun k hk ↦ by
        have hx := apply_mem_codomain hsf hk
        exact ⟨_, mem_ran.mpr ⟨_, mem_of_func K.func hx⟩, _, hx, mem_of_func hsf hk,
          mem_of_func K.func hx⟩
  have hts {k} (hk : k ∈ ZFSet.omega) : apply t k = apply e (apply s k) := by
    obtain ⟨x, -, h2, h3⟩ := htP k hk
    rw [((pair_mem_func K.func).mp h3).2, ((pair_mem_func hsf).mp h2).2]
  have htE : ZFSet.IsFunc ZFSet.omega E t := by
    refine ⟨fun p hp ↦ ?_, htf.2⟩
    obtain ⟨k, hk, z, -, rfl⟩ := ZFSet.mem_prod.mp (htf.1 hp)
    refine ZFSet.pair_mem_prod.mpr ⟨hk, ?_⟩
    rw [((pair_mem_func htf).mp hp).2, hts hk]
    exact K.apply_mem (apply_mem_codomain hsf hk)
  obtain ⟨z, hz, h2⟩ := h t ht htE
  obtain ⟨x, hx, rfl⟩ := K.surj z hz
  refine ⟨x, hx, fun γ _ hγx ↦ ?_⟩
  convert h2 γ ((K.iff γ x hx).mp hγx) using 1
  ext k
  rw [ZFSet.mem_sep, ZFSet.mem_sep]
  exact and_congr_right fun hk ↦ by rw [K.iff γ _ (apply_mem_codomain hsf hk), hts hk]

theorem boundedAt (hE : E ∈ V) (h : BoundedIn V E) : BoundedAt V (codeTable V) i := by
  intro D hD hDs hDc hDm
  have h1 := aleph1In_mem (M := V)
  have hω := omega_mem (M := V)
  have he := K.mem
  let R (d d' : ZFSet.{u}) : Prop := ∃ k ∈ ZFSet.omega, ∃ m ∈ ZFSet.omega, ∃ x ∈ aleph1In V,
    ∃ z ∈ E, d = ZFSet.pair k (ZFSet.pair m x) ∧ d' = ZFSet.pair k (ZFSet.pair m z) ∧
      ZFSet.pair x z ∈ e
  have hR : Definable2 V R := by unfold R; zfdef
  have hPr := prod_mem hω (prod_mem hω hE)
  let D' := ZFSet.sep (fun d' ↦ ∃ d ∈ D, R d d') (ZFSet.prod ZFSet.omega (ZFSet.prod ZFSet.omega E))
  have hD' : D' ∈ V := sep_mem_of_definable (by zfdef [hR]) hPr
  have hDi {k m x} (hx : x ∈ aleph1In V) :
      ZFSet.pair k (ZFSet.pair m (apply e x)) ∈ D' ↔ ZFSet.pair k (ZFSet.pair m x) ∈ D := by
    constructor
    · intro h
      obtain ⟨-, d, hd, k', -, m', -, x', hx', z, -, rfl, h3, h4⟩ := ZFSet.mem_sep.mp h
      obtain ⟨rfl, h5⟩ := ZFSet.pair_inj.mp h3
      obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp h5
      rwa [K.inj x hx x' hx' ((pair_mem_func K.func).mp h4).2]
    · intro h
      obtain ⟨hk, h2⟩ := ZFSet.pair_mem_prod.mp (hDs h)
      have hm := (ZFSet.pair_mem_prod.mp h2).1
      exact ZFSet.mem_sep.mpr ⟨ZFSet.pair_mem_prod.mpr ⟨hk, ZFSet.pair_mem_prod.mpr
        ⟨hm, K.apply_mem hx⟩⟩, _, h, k, hk, m, hm, x, hx, _, K.apply_mem hx, rfl, rfl,
          mem_of_func K.func hx⟩
  have hDc' : IsCountableIn V D' := CccPrecaliber.isCountableIn_biUnion hD hPr hDc hR
    fun d hd ↦ by
      have hdV := trans hD hd
      refine CccPrecaliber.isCountableIn_of_finite (sep_mem_of_definable (by zfdef [hR]) hPr)
        (Set.Subsingleton.finite ?_)
      intro a ha b hb
      obtain ⟨-, k, -, m, -, x, -, z, -, h2, rfl, h3⟩ := ZFSet.mem_sep.mp ha
      obtain ⟨-, k', -, m', -, x', -, z', -, h2', rfl, h3'⟩ := ZFSet.mem_sep.mp hb
      obtain ⟨rfl, h4⟩ := ZFSet.pair_inj.mp (h2.symm.trans h2')
      obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp h4
      rw [((pair_mem_func K.func).mp h3).2, ((pair_mem_func K.func).mp h3').2]
  obtain ⟨r, hr, hrf, h2⟩ := h D' hD' ZFSet.sep_subset hDc' fun k hk m hm j hj z hz h ↦ by
    obtain ⟨x, hx, rfl⟩ := K.surj z hz
    exact (hDi hx).mpr (hDm k hk m hm j hj x hx ((hDi hx).mp h))
  refine ⟨r, hr, hrf, fun γ hγ ↦ ?_⟩
  obtain ⟨n, hn, h3⟩ := h2 γ hγ
  refine ⟨n, hn, fun k hk hnk ⟨j, hj, h4⟩ x hx h5 ↦ ?_⟩
  refine (K.iff γ x hx).mpr (h3 k hk hnk ⟨j, hj, fun z hz h ↦ ?_⟩ _ (K.apply_mem hx)
    ((hDi hx).mpr h5))
  obtain ⟨y, hy, rfl⟩ := K.surj z hz
  exact (K.iff γ y hy).mp (h4 y hy ((hDi hy).mp h))

/-- If the coded space has a left-separated sequence in an extension, then each family which
contains the points is left-separated. -/
theorem leftSeparatedIn (hVW : V ⊆ W) (h1 : aleph1In W = aleph1In V)
    (h : SeparatedAt W (codeTable V) i) (hZ : Z ∈ W) (hEZ : E ⊆ Z) :
    LeftSeparatedIn W (aleph1In W) Z := by
  obtain ⟨x, hx, hxf, g, -, hgf, h⟩ := h
  have hO := aleph1In_mem (M := W)
  have he := hVW K.mem
  have hx1 {a} (ha : a ∈ aleph1In W) : apply x a ∈ aleph1In V := h1 ▸ apply_mem_codomain hxf ha
  obtain ⟨s, hs, hsf, hsP⟩ := exists_selector_of_definable hO hZ
    (P := fun a z ↦ ∃ y ∈ aleph1In W, ZFSet.pair a y ∈ x ∧ ZFSet.pair y z ∈ e) (by zfdef)
      fun a ha ↦ ⟨_, hEZ (K.apply_mem (hx1 ha)), _, apply_mem_codomain hxf ha, mem_of_func hxf ha,
        mem_of_func K.func (hx1 ha)⟩
  have hse {a} (ha : a ∈ aleph1In W) : apply s a = apply e (apply x a) := by
    obtain ⟨y, -, h2, h3⟩ := hsP a ha
    rw [((pair_mem_func K.func).mp h3).2, ((pair_mem_func hxf).mp h2).2]
  refine ⟨s, hs, hsf, fun a ha ↦ ⟨_, apply_mem_codomain hsf ha, mem_of_func hsf ha,
    apply g a, ?_, fun b hb v _ hbv ↦ ?_⟩⟩
  · rw [hse ha]
    exact (K.iff _ _ (hx1 ha)).mp (h a ha).1
  · have hb1 := isOrdinal_aleph1In.isTransitive.mem_trans hb ha
    rw [((pair_mem_func hsf).mp hbv).2, hse hb1]
    exact fun h2 ↦ (h a ha).2 b hb ((K.iff _ _ (hx1 hb1)).mpr h2)

end CodeOf

/-- **Open covers without countable subcovers.** Let `E` contain limits along the ultrafilter `P`
and meet each nonempty basic set of the regular family `Y`. If `E` does not contain the point `y` of
`Y`, then `E` has an open cover without countable subcover. -/
theorem uncoveredIn_of_limits (hP : IsUltrafilterIn V P) (hY : Y ∈ V) (hE : E ∈ V) (hEY : E ⊆ Y)
    (hr : RegularFamilyIn (aleph1In V) Y) (hl : LimitsIn V P E)
    (hd : ∀ i ∈ aleph1In V, (∃ y ∈ Y, i ∈ y) → ∃ y ∈ E, i ∈ y) (hy : y ∈ Y) (hyE : y ∉ E) :
    UncoveredIn V E := by
  have h1 := aleph1In_mem (M := V)
  have hω := omega_mem (M := V)
  have hyV := trans hY hy
  refine ⟨ZFSet.sep (fun k ↦ ∃ i ∈ y, ∀ v ∈ Y, i ∈ v → k ∉ v) (aleph1In V),
    sep_mem_of_definable (by zfdef) h1, ZFSet.sep_subset, fun x hx ↦ ?_, fun c hc hcJ ↦ ?_⟩
  · obtain ⟨i, hi, hix⟩ := exists_mem_not_mem hr hy (hEY hx) fun h ↦ hyE (h ▸ hx)
    obtain ⟨j, hj, h⟩ := hr.2.2 y hy i hi
    obtain ⟨k, hk, h⟩ := (h x (hEY hx)).resolve_left hix
    exact ⟨k, ZFSet.mem_sep.mpr ⟨(hr.1 x (hEY hx)).1 hk, j, hj, h⟩, hk⟩
  by_contra! hno
  obtain ⟨hcV, hc1, hcc⟩ := (mem_ctbl h1).mp hc
  -- no finite part of the cover suffices
  have hfin (f : Set ZFSet.{u}) (hf : f.Finite) (hfc : ∀ k ∈ f, k ∈ c) :
      ∃ x ∈ E, ∀ k ∈ f, k ∉ x := by
    have hch : ∀ k ∈ f, ∃ i ∈ y, ∀ v ∈ Y, i ∈ v → k ∉ v :=
      fun k hk ↦ (ZFSet.mem_sep.mp (hcJ (hfc k hk))).2
    choose! F hFy hF using hch
    obtain ⟨l, hl, h⟩ := exists_below hr hy (hf.image F) (Set.forall_mem_image.mpr hFy)
    obtain ⟨x, hx, hlx⟩ := hd l ((hr.1 y hy).1 hl) ⟨y, hy, hl⟩
    exact ⟨x, hx, fun k hk ↦ hF k hk x (hEY hx) (h x (hEY hx) hlx _ (Set.mem_image_of_mem F hk))⟩
  obtain ⟨g, hg, hgf, hgi⟩ := hcc
  obtain ⟨s, hs, hsf, hsP⟩ := exists_selector_of_definable hω hE
    (P := fun n x ↦ ∀ k ∈ c, ∀ m ∈ n, ZFSet.pair k m ∈ g → k ∉ x) (by zfdef) fun n hn ↦ by
      obtain ⟨x, hx, h⟩ := hfin {k | k ∈ c ∧ ∃ m ∈ n, ZFSet.pair k m ∈ g} (by
        obtain ⟨n, rfl⟩ := mem_omega_iff.mp hn
        refine CohenSymmetry.finite_relation ((Set.finite_lt_nat n).image zfNat.{u})
          (fun m k ↦ k ∈ c ∧ ZFSet.pair k m ∈ g) (fun m _ k k' h h' ↦ ?_) fun k hk ↦ ?_
        · exact hgi k h.1 k' h'.1 m (ZFSet.pair_mem_prod.mp (hgf.1 h.2)).2 h.2 h'.2
        · obtain ⟨hk, m, hm, h⟩ := hk
          obtain ⟨m, rfl⟩ := mem_omega_iff.mp (isOrdinal_omega.isTransitive.mem_trans hm hn)
          exact ⟨_, Set.mem_image_of_mem _ (zfNat_mem_iff.mp hm), hk, h⟩) fun k hk ↦ hk.1
      exact ⟨x, hx, fun k hk m hm hkm ↦ h k ⟨hk, m, hm, hkm⟩⟩
  obtain ⟨x, hx, h⟩ := hl s hs hsf
  obtain ⟨k, hk, hkx⟩ := hno x hx
  have hgk := apply_mem_codomain hgf hk
  obtain ⟨n, -, hn, h2⟩ := hP.often _ (h k hkx) _ hgk
  obtain ⟨hnω, h2⟩ := ZFSet.mem_sep.mp h2
  exact hsP n hnω k hk _ hn (mem_of_func hgf hk) h2

/-- A set with an open cover without countable subcover is not countable. -/
theorem UncoveredIn.not_countable (hE : E ∈ V) (h : UncoveredIn V E) : ¬ IsCountableIn V E := by
  intro hc
  have h1 := aleph1In_mem (M := V)
  obtain ⟨J, hJ, hJ1, h2, h3⟩ := h
  obtain ⟨f, hf, hff, hfP⟩ := exists_selector_of_definable hE hJ (P := fun x γ ↦ γ ∈ x)
    (by zfdef) h2
  have hcV : ZFSet.sep (fun γ ↦ ∃ x ∈ E, ZFSet.pair x γ ∈ f) J ∈ V :=
    sep_mem_of_definable (by zfdef) hJ
  obtain ⟨x, hx, h⟩ := h3 _ ((mem_ctbl h1).mpr ⟨hcV, fun _ h ↦ hJ1 (ZFSet.mem_sep.mp h).1,
    CccPrecaliber.isCountableIn_biUnion (R := fun x γ ↦ ZFSet.pair x γ ∈ f) hE hJ hc (by zfdef)
      fun x hx ↦ by
        have hxV := trans hE hx
        refine CccPrecaliber.isCountableIn_of_finite (sep_mem_of_definable (by zfdef) hJ)
          (Set.Subsingleton.finite fun a ha b hb ↦ ?_)
        rw [((pair_mem_func hff).mp (ZFSet.mem_sep.mp ha).2).2,
          ((pair_mem_func hff).mp (ZFSet.mem_sep.mp hb).2).2]⟩) ZFSet.sep_subset
  exact h _ (ZFSet.mem_sep.mpr ⟨apply_mem_codomain hff hx, x, hx, mem_of_func hff hx⟩) (hfP x hx)

/-- **Relevant spaces from compact families.** Let `Y` be a compact regular family in which no point
is determined by countably many indices, and which is not left-separated. Let `E` be a set of at
most `ℵ₁` points of `Y` which meets all nonempty basic sets, contains limits along the ultrafilter
`P`, and is bounded. Then `E` has a relevant code. -/
theorem exists_relevantCode (hP : IsUltrafilterIn V P) (hY : Y ∈ V) (hE : E ∈ V) (hEY : E ⊆ Y)
    (hr : RegularFamilyIn (aleph1In V) Y) (hc : CompactFamilyIn V (aleph1In V) ZFSet.omega Y)
    (hs : ¬ LeftSeparatedIn V (aleph1In V) Y) (hn : ¬ PointedFamilyIn V ZFSet.omega Y)
    (hne : ∃ x, x ∈ E) (h1E : HasInjectionIn V E (aleph1In V)) (hl : LimitsIn V P E)
    (hd : ∀ i ∈ aleph1In V, (∃ y ∈ Y, i ∈ y) → ∃ y ∈ E, i ∈ y) (hb : BoundedIn V E) :
    ∃ e i, CodeOf V E e i ∧ i ∈ relevantCodes V P := by
  have h1 := aleph1In_mem (M := V)
  obtain ⟨x, hx⟩ := hne
  obtain ⟨g, hg, hgf, hgs⟩ := hasSurjectionIn_of_hasInjectionIn hE h1 hx h1E
  obtain ⟨y, hy, hyg⟩ := exists_unlisted hY hr hc hn hg
    ⟨fun p hp ↦ by
      obtain ⟨a, ha, b, hb, rfl⟩ := ZFSet.mem_prod.mp (hgf.1 hp)
      exact ZFSet.pair_mem_prod.mpr ⟨ha, hEY hb⟩, hgf.2⟩
  have hu := uncoveredIn_of_limits hP hY hE hEY hr hl hd hy fun hyE ↦ by
    obtain ⟨a, ha, h⟩ := hgs y hyE
    exact hyg a ha ((pair_mem_func hgf).mp h).2
  obtain ⟨e, i, K⟩ := exists_codeOf hE (fun z hz ↦ (hr.1 z (hEY hz)).1) (hu.not_countable hE) h1E
  exact ⟨e, i, K, mem_relevantCodes.mpr ⟨K.mem_codes, ⟨Y, hY, K.hullAt hEY hr hc hs⟩,
    K.separateAt hEY hr, K.boundedAt hE hb, K.uncoveredAt hu, .inr (K.limitsAt hl)⟩⟩

end TopologyByExample.Forcing.SpacePromise
