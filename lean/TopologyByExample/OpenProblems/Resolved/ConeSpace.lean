/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.OpenProblems.Opit2Ch01To17
public import TopologyByExample.OpenProblems.Resolved.ConeSystem

/-!
# The topology of a cone system

In the topology in which the cones of a cone system are clopen, the space is compact, Hausdorff and
scattered. If every infinite set whose ranks converge to `ε` from below has infinitely many points
in the cone of some point of rank `ε + 1`, then the space is sequential and its sequential order is
the largest rank: a point of rank `α` in the closure of a set belongs to its `α`-th sequential
closure, and the `β`-th sequential closure of the set of points of rank `0` consists of points of
rank at most `β`.

This file was written by Claude Opus 5.6 (Anthropic's AI model) working under the direction of
Deklan Webster.
-/


@[expose] public section

open Set Filter Topology TopologicalSpace

namespace TopologyByExample.OpenProblems.Resolved.ConeSystem

open Opit2Ch01To17

variable {P : Type}

/-- The set of points with the topology in which the cones are clopen. -/
def Sp (_ : P → P → Prop) : Type := P

namespace Sp

/-- The subbase formed by the cones and their complements. -/
def base (R : P → P → Prop) : Set (Set (Sp R)) :=
  {U | ∃ q, U = {y : P | R y q} ∨ U = {y : P | ¬ R y q}}

instance (R : P → P → Prop) : TopologicalSpace (Sp R) := generateFrom (base R)

variable {R : P → P → Prop} {rk : P → Ordinal.{0}}

/-- The cone of a point. -/
def cone (R : P → P → Prop) (q : P) : Set (Sp R) := {y : P | R y q}

theorem isClopen_cone (q : P) : IsClopen (cone R q) :=
  ⟨isOpen_compl_iff.1 (isOpen_generateFrom_of_mem ⟨q, Or.inr rfl⟩),
    isOpen_generateFrom_of_mem ⟨q, Or.inl rfl⟩⟩

theorem le_nhds {F : Filter (Sp R)} {x : Sp R}
    (h : ∀ q, ∀ᶠ y in F, (R (y : P) q ↔ R (x : P) q)) : F ≤ 𝓝 x := by
  rw [nhds_generateFrom]
  refine le_iInf₂ fun U hU ↦ le_principal_iff.2 ?_
  obtain ⟨hx, q, rfl | rfl⟩ := hU
  · exact (h q).mono fun y hy ↦ hy.2 hx
  · exact (h q).mono fun y hy hyq ↦ hx (hy.1 hyq)

/-! ### Separation and compactness -/

section

variable (h : Cones univ R rk)
include h

theorem compactSpace : CompactSpace (Sp R) := by
  refine ⟨isCompact_iff_ultrafilter_le_nhds.2 fun u _ ↦ ?_⟩
  obtain ⟨x, -, hx⟩ := h.exists_limit u univ_mem
  refine ⟨x, trivial, le_nhds fun q ↦ ?_⟩
  by_cases hq : R x q
  · exact mem_of_superset ((hx q trivial).2 hq) fun y hy ↦ iff_of_true hy hq
  · exact mem_of_superset (Ultrafilter.compl_mem_iff_notMem.2 fun h1 ↦ hq ((hx q trivial).1 h1))
      fun y hy ↦ iff_of_false hy hq

theorem exists_cone {p q : P} (hpq : p ≠ q) : ∃ r, ¬ (R p r ↔ R q r) := by
  by_contra! h1
  have h2 := h.lt p trivial q trivial ((h1 p).1 (h.refl p trivial)) hpq.symm
  exact lt_asymm h2 (h.lt q trivial p trivial ((h1 q).2 (h.refl q trivial)) hpq)

/-- Two points are separated by a clopen set. -/
theorem exists_isClopen {p q : Sp R} (hpq : p ≠ q) :
    ∃ U : Set (Sp R), IsClopen U ∧ p ∈ U ∧ q ∉ U := by
  obtain ⟨r, hr⟩ := exists_cone h hpq
  by_cases hp : R p r
  · exact ⟨cone R r, isClopen_cone r, hp, fun hq ↦ hr (iff_of_true hp hq)⟩
  · exact ⟨(cone R r)ᶜ, (isClopen_cone r).compl, hp, fun hq ↦ hr (iff_of_false hp hq)⟩

theorem t2Space : T2Space (Sp R) := by
  refine ⟨fun p q hpq ↦ ?_⟩
  obtain ⟨U, hU, hp, hq⟩ := exists_isClopen h hpq
  exact ⟨U, Uᶜ, hU.isOpen, hU.compl.isOpen, hp, hq, disjoint_compl_right⟩

theorem scatteredSpace : ScatteredSpace (Sp R) := by
  refine ⟨fun S hS ↦ not_nonempty_iff_eq_empty.1 fun hne ↦ ?_⟩
  obtain ⟨p, hp, hmin⟩ := (InvImage.wf rk Ordinal.lt_wf).has_min S hne
  obtain ⟨y, hy, hyp⟩ := accPt_iff_nhds.1 (hS p hp) (cone R p)
    ((isClopen_cone p).isOpen.mem_nhds (h.refl p trivial))
  exact hmin y hy.2 (h.lt p trivial y trivial hy.1 hyp)

/-- Points of positive rank are in the closure of the set of points of rank `0`. -/
theorem mem_closure_zero (p : Sp R) : p ∈ closure {y : Sp R | rk y = 0} := by
  refine mem_closure_iff.2 fun U hU hpU ↦ ?_
  obtain ⟨y, hy, hmin⟩ := (InvImage.wf rk Ordinal.lt_wf).has_min U ⟨p, hpU⟩
  refine ⟨y, hy, ?_⟩
  by_contra h0
  obtain ⟨ε, S, hε, -, hSy, hS⟩ := (h.pos y trivial).resolve_left h0
  -- the set `S` converges to `y`
  have : (cofinite ⊓ 𝓟 S : Filter P).NeBot := cofinite_inf_principal_neBot_iff.2 hS.1
  let u : Ultrafilter P := Ultrafilter.of (cofinite ⊓ 𝓟 S)
  have hu : (u : Filter P) ≤ cofinite ⊓ 𝓟 S := Ultrafilter.of_le _
  have h1 : @LE.le (Filter (Sp R)) _ (u : Filter P) (𝓝 y) := le_nhds fun q ↦ by
    have h2 := h.finite_of_subset (subset_univ S) hS trivial hε hSy (q := q) trivial
    filter_upwards [hu.trans inf_le_left h2.compl_mem_cofinite,
      hu.trans inf_le_right (mem_principal_self S)] with z hz hzS
    exact by_contra fun h3 ↦ hz ⟨hzS, h3⟩
  have h4 : ({y}ᶜ : Set P) ∈ u := hu.trans inf_le_left (finite_singleton y).compl_mem_cofinite
  obtain ⟨z, ⟨hzU, hzy⟩, hzS⟩ := (u.neBot.nonempty_of_mem (inter_mem (inter_mem
    (h1 (hU.mem_nhds hy)) h4) (hu.trans inf_le_right (mem_principal_self S))))
  exact hmin z hzU (h.lt y trivial z trivial (hSy z hzS) hzy)

end

/-! ### Convergent sequences -/

section

variable (h : Cones univ R rk)
  (hhit : ∀ S : Set P, ∀ ε, RankLim rk S ε → ∃ z, rk z = ε + 1 ∧ {y ∈ S | R y z}.Infinite)
include h hhit

/-- A set with a limit of ranks contains a convergent sequence. -/
theorem exists_tendsto {S : Set P} {ε : Ordinal.{0}} (hS : RankLim rk S ε) :
    ∃ (z : Sp R) (s : ℕ → Sp R), rk z = ε + 1 ∧ Function.Injective s ∧ (∀ n, s n ∈ S) ∧
      Tendsto s atTop (𝓝 z) := by
  obtain ⟨z, hz, hinf⟩ := hhit S ε hS
  let s := hinf.natEmbedding
  have hs : Function.Injective fun n ↦ (s n).val := Subtype.val_injective.comp s.injective
  refine ⟨z, fun n ↦ (s n).val, hz, hs, fun n ↦ (s n).property.1, le_nhds fun q ↦ ?_⟩
  have h1 := h.finite_of_subset (subset_univ _) (hS.subset (sep_subset _ _) hinf) trivial hz
    (fun y hy ↦ And.right hy) (q := q) trivial
  have h2 := hs.tendsto_cofinite h1.compl_mem_cofinite
  rw [Nat.cofinite_eq_atTop] at h2
  exact mem_map.2 (mem_of_superset h2 fun n hn ↦
    by_contra fun h3 ↦ hn ⟨(s n).property, h3⟩)

/-- The rank of the limit of a sequence of points of rank at most `β` is at most `β + 1`. -/
theorem rank_le_of_tendsto {β : Ordinal.{0}} {s : ℕ → Sp R} (hs : ∀ n, rk (s n) ≤ β) {x : Sp R}
    (hx : Tendsto s atTop (𝓝 x)) : rk x ≤ β + 1 := by
  have := t2Space h
  by_cases hfin : (range s).Finite
  · obtain ⟨n, hn⟩ : x ∈ range s := hfin.isClosed.mem_of_tendsto hx
      (Eventually.of_forall mem_range_self)
    exact hn ▸ (hs n).trans (Order.le_succ β)
  obtain ⟨ε, S, hS, hSε⟩ := exists_rankLim (rk := rk) hfin
  have hεβ : ε ≤ β := by
    by_contra! hlt
    refine hSε.1 ((hSε.2.2 β hlt).subset fun y hy ↦ ⟨hy, ?_⟩)
    obtain ⟨n, rfl⟩ := hS hy
    exact hs n
  obtain ⟨z, s', hz, hs', hsS, hlim⟩ := exists_tendsto h hhit hSε
  suffices hxz : x = z by
    rw [hxz, hz]
    exact add_le_add_left hεβ 1
  by_contra hne
  obtain ⟨U, hU, hxU, hzU⟩ := exists_isClopen h hne
  have h1 : {n | s n ∈ Uᶜ}.Finite := by
    have h2 := hx (hU.isOpen.mem_nhds hxU)
    rw [← Nat.cofinite_eq_atTop] at h2
    exact h2
  have h2 : ∀ᶠ n in atTop, (s' n : Sp R) ∈ Uᶜ := hlim (hU.compl.isOpen.mem_nhds hzU)
  obtain ⟨N, hN⟩ := eventually_atTop.1 h2
  refine (infinite_range_of_injective (hs'.comp (add_left_injective N))) ((h1.image s).subset ?_)
  rintro _ ⟨n, rfl⟩
  obtain ⟨m, hm⟩ := hS (hsS (n + N))
  exact ⟨m, show s m ∈ Uᶜ from hm.symm ▸ hN _ (Nat.le_add_left _ _), hm⟩

/-- A point in the closure of `N` is the limit of a sequence in `N` if `N` contains all points of
smaller rank in its closure. -/
theorem exists_seq_of_mem_closure (hrk : ∀ p, rk p < Ordinal.omega 1) {N : Set (Sp R)} {x : Sp R}
    (hx : x ∈ closure N) (hxN : ∀ y ∈ N, rk y < rk x)
    (hN : ∀ z ∈ closure N, rk z < rk x → z ∈ N) :
    ∃ (ε : Ordinal.{0}) (s : ℕ → Sp R), rk x = ε + 1 ∧ (∀ n, s n ∈ N ∧ rk (s n) ≤ ε) ∧
      Tendsto s atTop (𝓝 x) := by
  let Δ : Set Ordinal.{0} := {δ | ∃ U : Set (Sp R), IsClopen U ∧ x ∈ U ∧ U ⊆ cone R x ∧
    ∀ y ∈ N ∩ U, rk y ≤ δ}
  have hΔ : sInf Δ ∈ Δ := csInf_mem ⟨rk x, cone R x, isClopen_cone x, h.refl x trivial, Subset.rfl,
    fun y hy ↦ (hxN y hy.1).le⟩
  obtain ⟨U, hU, hxU, hUx, hUδ⟩ := hΔ
  set δ := sInf Δ with hδ
  -- removing finitely many points
  have hrem {F : Set (Sp R)} (hF : F.Finite) (hFN : F ⊆ N) : ∃ V : Set (Sp R), IsClopen V ∧
      x ∈ V ∧ V ⊆ U ∧ ∀ y ∈ F, y ∉ V := by
    refine ⟨U ∩ (⋃ y ∈ F, cone R y)ᶜ, hU.inter (hF.isClopen_biUnion fun y _ ↦
      isClopen_cone y).compl, ⟨hxU, ?_⟩, inter_subset_left, fun y hy hyV ↦
        hyV.2 (mem_iUnion₂.2 ⟨y, hy, h.refl y trivial⟩)⟩
    intro hxF
    obtain ⟨y, hy, hxy⟩ := mem_iUnion₂.1 hxF
    have h1 := hxN y (hFN hy)
    by_cases hne : x = y
    · exact h1.ne (hne ▸ rfl)
    · exact lt_asymm h1 (h.lt y trivial x trivial hxy hne)
  have hinf : (N ∩ U).Infinite := by
    intro hfin
    obtain ⟨V, hV, hxV, hVU, hVF⟩ := hrem hfin inter_subset_left
    obtain ⟨y, hyV, hyN⟩ := mem_closure_iff.1 hx V hV.isOpen hxV
    exact hVF y ⟨hyN, hVU hyV⟩ hyV
  have hinf' (γ : Ordinal.{0}) (hγ : γ < δ) : {y ∈ N ∩ U | γ < rk y}.Infinite := by
    intro hfin
    obtain ⟨V, hV, hxV, hVU, hVF⟩ := hrem hfin fun y hy ↦ And.left (And.left hy)
    refine not_le.2 hγ (csInf_le' ⟨V, hV, hxV, hVU.trans hUx, fun y hy ↦ ?_⟩)
    exact not_lt.1 fun h1 ↦ hVF y ⟨⟨hy.1, hVU hy.2⟩, h1⟩ hy.2
  -- a sequence whose ranks converge to `δ`
  have hδx : δ ≤ rk x := csInf_le' ⟨cone R x, isClopen_cone x, h.refl x trivial, Subset.rfl,
    fun y hy ↦ (hxN y hy.1).le⟩
  have hcount : (Iio δ).Countable :=
    Cardinal.countable_Iio_of_lt_omega_one (hδx.trans_lt (hrk x))
  obtain ⟨g, hg⟩ : ∃ g : ℕ → Option Ordinal.{0}, ∀ γ < δ, ∃ n, g n = some γ := by
    obtain ⟨g, hg⟩ := ((hcount.image some).insert none).exists_eq_range (insert_nonempty _ _)
    exact ⟨g, fun γ hγ ↦ hg.subset (Or.inr (mem_image_of_mem _ hγ))⟩
  let A (n : ℕ) : Set P := {y | y ∈ N ∩ U ∧ ∀ i < n, ∀ γ < δ, g i = some γ → γ < rk y}
  have hA (n : ℕ) : (A n).Infinite := by
    have h1 : ∃ γ₀, (γ₀ = none ∨ ∃ γ < δ, γ₀ = some γ) ∧ ∀ i < n, ∀ γ < δ, g i = some γ →
        ∃ γ' < δ, γ₀ = some γ' ∧ γ ≤ γ' := by
      induction n with
      | zero => exact ⟨none, Or.inl rfl, fun i hi ↦ absurd hi (Nat.not_lt_zero i)⟩
      | succ n ih =>
        obtain ⟨γ₀, h0, h1⟩ := ih
        by_cases h2 : ∃ γ < δ, g n = some γ ∧ ∀ γ' < δ, γ₀ = some γ' → γ' < γ
        · obtain ⟨γ, hγ, hgn, h2⟩ := h2
          refine ⟨some γ, Or.inr ⟨γ, hγ, rfl⟩, fun i hi β hβ hgi ↦ ⟨γ, hγ, rfl, ?_⟩⟩
          rcases Nat.lt_succ_iff_lt_or_eq.1 hi with hi | rfl
          · obtain ⟨γ', hγ', h3, h4⟩ := h1 i hi β hβ hgi
            exact h4.trans (h2 γ' hγ' h3).le
          · exact (Option.some_injective _ (hgi.symm.trans hgn)).le
        · refine ⟨γ₀, h0, fun i hi β hβ hgi ↦ ?_⟩
          rcases Nat.lt_succ_iff_lt_or_eq.1 hi with hi | rfl
          · exact h1 i hi β hβ hgi
          · by_contra! h3
            exact h2 ⟨β, hβ, hgi, h3⟩
    obtain ⟨γ₀, h0 | ⟨γ, hγ, rfl⟩, h1⟩ := h1
    · refine hinf.mono fun y hy ↦ ⟨hy, fun i hi γ hγ hgi ↦ ?_⟩
      obtain ⟨γ', -, h2, -⟩ := h1 i hi γ hγ hgi
      rw [h0] at h2
      cases h2
    · refine (hinf' γ hγ).mono fun y hy ↦ ⟨And.left hy, fun i hi β hβ hgi ↦ ?_⟩
      obtain ⟨γ', -, h2, h3⟩ := h1 i hi β hβ hgi
      exact (h3.trans_eq (Option.some_injective _ h2).symm).trans_lt (And.right hy)
  obtain ⟨s, hs, hsA⟩ := exists_injective hA fun m n hmn y hy ↦
    ⟨And.left hy, fun i hi ↦ And.right hy i (hi.trans_le hmn)⟩
  have hS : RankLim rk (range s) δ := by
    refine ⟨infinite_range_of_injective hs, ?_, fun γ hγ ↦ ?_⟩
    · rintro _ ⟨n, rfl⟩
      exact hUδ _ (hsA n).1
    · obtain ⟨i, hi⟩ := hg γ hγ
      refine ((finite_Iic i).image s).subset ?_
      rintro _ ⟨⟨n, rfl⟩, hn⟩
      refine ⟨n, mem_Iic.2 (not_lt.1 fun hin ↦ ?_), rfl⟩
      exact not_le.2 ((hsA n).2 i hin γ hγ hi) hn
  obtain ⟨z, s', hz, -, hsS, hlim⟩ := exists_tendsto h hhit hS
  have hsN (n : ℕ) : (s' n : Sp R) ∈ N ∩ U := by
    obtain ⟨m, hm⟩ := hsS n
    exact hm ▸ (hsA m).1
  have hzU : (z : Sp R) ∈ U := hU.isClosed.mem_of_tendsto hlim
    (Eventually.of_forall fun n ↦ (hsN n).2)
  have hzx : z = x := by
    by_contra hne
    have h1 : rk z < rk x := h.lt x trivial z trivial (hUx hzU) hne
    have h2 := hN z (mem_closure_of_tendsto hlim (Eventually.of_forall fun n ↦ (hsN n).1)) h1
    have h3 := hUδ z ⟨h2, hzU⟩
    rw [hz] at h3
    exact not_le.2 (Order.lt_succ δ) h3
  subst hzx
  exact ⟨δ, s', hz, fun n ↦ ⟨(hsN n).1, hS.2.1 _ (hsS n)⟩, hlim⟩

end

end Sp

/-! ### The sequential order -/

/-- The iterated sequential closures increase. -/
theorem seqClosure_mono {X : Type} [TopologicalSpace X] {F : Ordinal.{0} → Set X}
    (h1 : ∀ β, seqClosureStep (F β) ⊆ F (β + 1))
    (h2 : ∀ γ, γ ≠ 0 → (∀ β < γ, β + 1 < γ) → (⋃ β ∈ Iio γ, F β) ⊆ F γ) {β γ : Ordinal.{0}}
    (h : β ≤ γ) : F β ⊆ F γ := by
  induction γ using WellFoundedLT.induction with
  | _ γ ih =>
    rcases h.eq_or_lt with rfl | hlt
    · exact Subset.rfl
    by_cases hlim : ∀ β < γ, β + 1 < γ
    · exact fun x hx ↦ h2 γ hlt.ne_bot hlim
        (mem_iUnion₂.2 ⟨β, hlt, hx⟩)
    · push Not at hlim
      obtain ⟨δ, hδ, hγδ⟩ := hlim
      obtain rfl : γ = δ + 1 := le_antisymm hγδ (Order.succ_le_of_lt hδ)
      refine (ih δ hδ (Order.lt_succ_iff.1 hlt)).trans fun x hx ↦ h1 δ ?_
      exact ⟨fun _ ↦ x, fun _ ↦ hx, tendsto_const_nhds⟩

/-- A space with a bound for the sequential order is sequential. -/
theorem sequentialSpace_of_forall {X : Type} [TopologicalSpace X] {α : Ordinal.{0}}
    (h : ∀ A : Set X, ∀ x ∈ closure A, InSeqClosureOrd A α x) : SequentialSpace X := by
  refine ⟨fun M hM ↦ isClosed_of_closure_subset fun x hx ↦ ?_⟩
  refine h M x hx (fun _ ↦ M) Subset.rfl (fun _ y ⟨s, hs, hsy⟩ ↦ hM hs hsy) fun γ _ _ ↦ ?_
  exact iUnion₂_subset fun _ _ ↦ Subset.rfl

namespace Sp

variable {R : P → P → Prop} {rk : P → Ordinal.{0}} (h : Cones univ R rk)
  (hhit : ∀ S : Set P, ∀ ε, RankLim rk S ε → ∃ z, rk z = ε + 1 ∧ {y ∈ S | R y z}.Infinite)
include h hhit

/-- The sequential order of the space is the largest rank. -/
theorem hasExactSeqOrder {t : P} (ht : ∀ y, R y t) (htω : rk t < Ordinal.omega 1) :
    HasExactSeqOrder (Sp R) (rk t) := by
  have hle (y : P) : rk y ≤ rk t := by
    by_cases hy : y = t
    · rw [hy]
    · exact (h.lt t trivial y trivial (ht y) hy).le
  refine ⟨fun M x hx F hF0 hF1 hF2 ↦ ?_, fun β hβ ↦
    ⟨{y : Sp R | rk y = 0}, t, mem_closure_zero h t, fun hF ↦ ?_⟩⟩
  · suffices key : ∀ x : Sp R, x ∈ closure M → x ∈ F (rk x) from
      seqClosure_mono hF1 hF2 (hle x) (key x hx)
    intro x
    induction hr : rk x using WellFoundedLT.induction generalizing x with
    | _ r ih =>
      intro hx
      subst hr
      by_cases hxM : x ∈ M
      · exact seqClosure_mono hF1 hF2 bot_le (hF0 hxM)
      let N : Set (Sp R) := {y | y ∈ closure M ∧ rk y < rk x}
      have hNx : x ∈ closure N := by
        refine mem_closure_iff.2 fun U hU hxU ↦ ?_
        obtain ⟨y, ⟨hyU, hyx⟩, hyM⟩ := mem_closure_iff.1 hx (U ∩ cone R x)
          (hU.inter (isClopen_cone x).isOpen) ⟨hxU, h.refl x trivial⟩
        exact ⟨y, hyU, subset_closure hyM, h.lt x trivial y trivial hyx fun h1 ↦ hxM (h1 ▸ hyM)⟩
      obtain ⟨ε, s, hε, hs, hlim⟩ := exists_seq_of_mem_closure h hhit
        (fun p ↦ (hle p).trans_lt htω) hNx (fun y hy ↦ hy.2) fun z hz hzx ↦
          ⟨closure_minimal (sep_subset _ _) isClosed_closure hz, hzx⟩
      rw [hε]
      refine hF1 ε ⟨s, fun n ↦ ?_, hlim⟩
      exact seqClosure_mono hF1 hF2 (hs n).2 (ih _ (hs n).1.2 (s n) rfl (hs n).1.1)
  · refine not_le.2 hβ (hF (fun β ↦ {y : Sp R | rk y ≤ β}) (fun y hy ↦ hy.le)
      (fun β x ⟨s, hs, hlim⟩ ↦ rank_le_of_tendsto h hhit hs hlim) fun γ _ _ ↦ ?_)
    exact iUnion₂_subset fun β hβ y hy ↦ le_trans (show rk y ≤ β from hy) (le_of_lt hβ)

end Sp

end TopologyByExample.OpenProblems.Resolved.ConeSystem

end
