/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.ConvergenceModels.Small
public import TopologyByExample.Forcing.ConvergenceModels.StageReflect
public import TopologyByExample.Forcing.ProperModels.Assembly

/-!
# Splitting columns after countable support iterations

Consider a countable support iteration of proper row preserving posets of length `ω₂` with the
`ℵ₂`-chain condition and CH at all proper initial stages. Let `F` be a free filter and `K` a
dense family of infinite sets of naturals in the last model. At some stage the model `N` contains
the trace `F'` of `F` and a part `K'` of `K` which is dense for the sets in `N`. If all sets in
`N` which contain `A` belong to `F`, then `A` meets every set in `N` which is positive for `F'`.
A sequence of sets in `N` with this property consists of members of `F'`, so some member of `K'`
meets all of them. Row preserving iterations keep this property of `K'`, so for two sets `A` and
`B` of the last model as above there is a member of `K'` which meets both in infinite sets. Hence
the `ℵ₁` sets of naturals in `N` test `F` and `K`.

This file was written by Claude (Anthropic's AI model) and Codex (OpenAI's AI model) working
under the direction of David R. MacIver.
-/

public section

universe u

namespace TopologyByExample.Forcing.SplittingColumns

open TransitiveModel ProperIteration IndexedRows TreePoset

section Rows

variable {N : Set ZFSet.{u}} [TransitiveModel N] {F K g J : ZFSet.{u}}

/-- A set of naturals is positive for `F` if its complement does not belong to `F`. -/
def Positive (F a : ZFSet.{u}) : Prop :=
  ∀ E ∈ F, ∃ i ∈ E, i ∈ a

private theorem complement_mem {a : ZFSet.{u}} (ha : a ∈ N) :
    ZFSet.sep (fun i ↦ i ∉ a) ZFSet.omega ∈ N := by
  have hω : ZFSet.omega.{u} ∈ N := omega_mem
  exact sep_mem_of_definable (by zfdef) hω

/-- A set of an outer model meets all positive sets of `N` if all sets of `N` which contain it
belong to the filter. -/
theorem meets_positive (hF : FreeFilterIn N F) {A a : ZFSet.{u}} (hA : A ⊆ ZFSet.omega)
    (hAF : ∀ E ∈ N, E ⊆ ZFSet.omega → A ⊆ E → E ∈ F) (ha : a ∈ N)
    (hp : Positive F a) {k : ZFSet.{u}} (hk : k ∈ ZFSet.omega) : ∃ i ∈ A, k ∈ i ∧ i ∈ a := by
  have hω : ZFSet.omega.{u} ∈ N := omega_mem
  have hkN := trans hω hk
  by_contra h
  have hX : ZFSet.sep (fun i ↦ ¬ (k ∈ i ∧ i ∈ a)) ZFSet.omega ∈ N :=
    sep_mem_of_definable (by zfdef) hω
  have hXF := hAF _ hX ZFSet.sep_subset fun i hi ↦
    ZFSet.mem_sep.mpr ⟨hA hi, fun hi' ↦ h ⟨i, hi, hi'⟩⟩
  have hY := hF.2.2.2 _ (complement_mem ha) ZFSet.sep_subset _ hXF k hk fun n hn hkn ↦
    ZFSet.mem_sep.mpr ⟨(ZFSet.mem_sep.mp hn).1, fun hna ↦ (ZFSet.mem_sep.mp hn).2 ⟨hkn, hna⟩⟩
  obtain ⟨i, hi, hia⟩ := hp _ hY
  exact (ZFSet.mem_sep.mp hi).2 hia

/-- The relation whose rows are the positive sets, indexed by means of `g`. The remaining rows
contain all numbers. -/
noncomputable def positiveRows (N : Set ZFSet.{u}) [TransitiveModel N]
    (F g J : ZFSet.{u}) : ZFSet.{u} :=
  ZFSet.pairSep (fun m i ↦ ∀ a ∈ powersetIn N ZFSet.omega, Positive F a → ZFSet.pair a m ∈ g →
    i ∈ a) J ZFSet.omega

theorem pair_positiveRows {m i : ZFSet.{u}} : ZFSet.pair m i ∈ positiveRows N F g J ↔
    m ∈ J ∧ i ∈ ZFSet.omega ∧ ∀ a ∈ powersetIn N ZFSet.omega, Positive F a → ZFSet.pair a m ∈ g →
      i ∈ a := by
  rw [positiveRows, ZFSet.mem_pairSep]
  constructor
  · rintro ⟨m', hm, i', hi, he, h⟩
    obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp he
    exact ⟨hm, hi, h⟩
  · exact fun ⟨hm, hi, h⟩ ↦ ⟨m, hm, i, hi, rfl, h⟩

theorem positiveRows_mem (hF : F ∈ N) (hg : g ∈ N) (hJ : J ∈ N) :
    positiveRows N F g J ∈ N := by
  have hω : ZFSet.omega.{u} ∈ N := omega_mem
  have hR := powersetIn_mem hω
  refine pairSep_mem ?_ hJ hω
  unfold Positive
  zfdef

/-- A set which meets all positive sets above each number meets all rows. -/
theorem exists_mem_row (hF : FreeFilterIn N F)
    (hg : IsInjection (powersetIn N ZFSet.omega) J g) {X m : ZFSet.{u}} (hm : m ∈ J)
    (hXω : X ⊆ ZFSet.omega)
    (hX : ∀ a ∈ N, a ⊆ ZFSet.omega → Positive F a → ∃ i ∈ X, i ∈ a) :
    ∃ i ∈ X, ZFSet.pair m i ∈ positiveRows N F g J := by
  have hω : ZFSet.omega.{u} ∈ N := omega_mem
  by_cases h : ∃ a ∈ powersetIn N ZFSet.omega, Positive F a ∧ ZFSet.pair a m ∈ g
  · obtain ⟨a, ha, hp, hag⟩ := h
    obtain ⟨haN, haω⟩ := (mem_powersetIn hω).mp ha
    obtain ⟨i, hi, hia⟩ := hX a haN haω hp
    refine ⟨i, hi, pair_positiveRows.mpr ⟨hm, hXω hi, fun b hb _ hbg ↦ ?_⟩⟩
    have hf := isFunction_of_isFunc hg.1
    exact hg.apply_inj ha hb ((apply_eq_of_mem hf hag).trans (apply_eq_of_mem hf hbg).symm) ▸ hia
  · obtain ⟨i, hi, -⟩ := hX _ hω (fun _ h ↦ h) fun E hE ↦ by
      obtain ⟨i, hi, -⟩ := (hF.2.1 E hE).2 _ (zfNat_mem_omega 0)
      exact ⟨i, hi, (hF.2.1 E hE).1 hi⟩
    exact ⟨i, hi, pair_positiveRows.mpr ⟨hm, hXω hi, fun a ha hp hag ↦ (h ⟨a, ha, hp, hag⟩).elim⟩⟩

/-- A dense family catches the rows given by the positive sets. -/
theorem catchesRows_positiveRows (hFN : F ∈ N) (hF : FreeFilterIn N F) (hK : DenseFamilyIn N K)
    (hg : IsInjection (powersetIn N ZFSet.omega) J g) :
    CatchesRows N ZFSet.omega J (positiveRows N F g J) K := by
  intro D hD hDs
  have hω : ZFSet.omega.{u} ∈ N := omega_mem
  have hR := powersetIn_mem hω
  let X (n : ZFSet.{u}) := ZFSet.sep (fun i ↦ ZFSet.pair n i ∈ D) ZFSet.omega
  have hXN {n : ZFSet.{u}} (hn : n ∈ ZFSet.omega) : X n ∈ N := by
    have := trans hω hn
    exact sep_mem_of_definable (by zfdef) hω
  -- The members of the sequence belong to the filter.
  have hXF {n : ZFSet.{u}} (hn : n ∈ ZFSet.omega) : X n ∈ F := by
    by_contra h
    have hc := complement_mem (hXN hn)
    have hp : Positive F (ZFSet.sep (fun i ↦ i ∉ X n) ZFSet.omega) := fun E hE ↦ by
      by_contra h'
      refine h (hF.superset hE (hXN hn) ZFSet.sep_subset fun i hi ↦ ?_)
      by_contra hiX
      exact h' ⟨i, hi, ZFSet.mem_sep.mpr ⟨hF.sub hE hi, hiX⟩⟩
    have hcR := (mem_powersetIn hω).mpr ⟨hc, ZFSet.sep_subset⟩
    obtain ⟨m, hm, -⟩ := hg.1.2 _ hcR
    obtain ⟨i, hi, hie, hiD⟩ := hDs n hn m (ZFSet.pair_mem_prod.mp (hg.1.1 hm)).2
    exact (ZFSet.mem_sep.mp ((pair_positiveRows.mp hie).2.2 _ hcR hp hm)).2
      (ZFSet.mem_sep.mpr ⟨hi, hiD⟩)
  let Y := ZFSet.sep (fun x ↦ ∃ n ∈ ZFSet.omega, ∀ i ∈ ZFSet.omega, (i ∈ x ↔ ZFSet.pair n i ∈ D))
    (powersetIn N ZFSet.omega)
  have hY : Y ∈ N := sep_mem_of_definable (by zfdef) hR
  have hXeq {x n : ZFSet.{u}} (hx : x ⊆ ZFSet.omega)
      (h : ∀ i ∈ ZFSet.omega, (i ∈ x ↔ ZFSet.pair n i ∈ D)) : x = X n := ZFSet.ext fun i ↦
    ⟨fun hi ↦ ZFSet.mem_sep.mpr ⟨hx hi, (h i (hx hi)).mp hi⟩, fun hi ↦
      (h i (ZFSet.mem_sep.mp hi).1).mpr (ZFSet.mem_sep.mp hi).2⟩
  have hYR {x : ZFSet.{u}} (hx : x ∈ Y) : x ⊆ ZFSet.omega :=
    ((mem_powersetIn hω).mp (ZFSet.mem_sep.mp hx).1).2
  have hYc : IsCountableIn N Y := by
    obtain ⟨f, hf, hff, hfs⟩ := exists_selector_of_definable hY hω
      (P := fun x n ↦ ∀ i ∈ ZFSet.omega, (i ∈ x ↔ ZFSet.pair n i ∈ D)) (by zfdef)
      fun x hx ↦ (ZFSet.mem_sep.mp hx).2
    refine ⟨f, hf, hff, fun x hx y hy n _ hxn hyn ↦ ?_⟩
    have hfn := isFunction_of_isFunc hff
    have h := hfs x hx
    have h' := hfs y hy
    rw [apply_eq_of_mem hfn hxn] at h
    rw [apply_eq_of_mem hfn hyn] at h'
    exact (hXeq (hYR hx) h).trans (hXeq (hYR hy) h').symm
  obtain ⟨P, hP, hPi, hPa⟩ := hF.exists_pseudointersection hFN hY (fun x hx ↦ by
    obtain ⟨n, hn, h⟩ := (ZFSet.mem_sep.mp hx).2
    exact hXeq (hYR hx) h ▸ hXF hn) hYc
  obtain ⟨T, hT, hTP, hTi⟩ := hK P hP hPi
  refine ⟨T, hT, fun n hn ↦ ?_⟩
  obtain ⟨m, hm, h⟩ := hPa (X n) (ZFSet.mem_sep.mpr
    ⟨(mem_powersetIn hω).mpr ⟨hXN hn, ZFSet.sep_subset⟩, n, hn, fun i hi ↦
      ZFSet.mem_sep.trans (and_iff_right hi)⟩)
  obtain ⟨i, hi, hmi⟩ := hTi.2 m hm
  obtain ⟨hiω, hiD⟩ := ZFSet.mem_sep.mp (h i (hTP hi) hmi)
  exact ⟨i, hiω, hiD, hi⟩

/-- If the rows given by the positive sets are caught in `W`, then for two sets in `W` such that
all sets of `N` containing one of them belong to the filter there is a member of the family which
meets both in infinite sets. -/
theorem exists_meetsBoth_of_catchesRows {W : Set ZFSet.{u}} [TransitiveModel W]
    (hF : FreeFilterIn N F) (hg : IsInjection (powersetIn N ZFSet.omega) J g)
    (h : CatchesRows W ZFSet.omega J (positiveRows N F g J) K) {A B : ZFSet.{u}}
    (hA : A ∈ W) (hAω : A ⊆ ZFSet.omega) (hAF : ∀ E ∈ N, E ⊆ ZFSet.omega → A ⊆ E → E ∈ F)
    (hB : B ∈ W) (hBω : B ⊆ ZFSet.omega) (hBF : ∀ E ∈ N, E ⊆ ZFSet.omega → B ⊆ E → E ∈ F) :
    ∃ T ∈ K, MeetsBoth T A B := by
  have hω : ZFSet.omega.{u} ∈ W := omega_mem
  have hE := evens_mem hω
  let D := ZFSet.pairSep (fun n i ↦ n ∈ i ∧ (n ∈ evens ZFSet.omega → i ∈ A) ∧
    (n ∉ evens ZFSet.omega → i ∈ B)) ZFSet.omega ZFSet.omega
  have hD : D ∈ W := pairSep_mem (by zfdef) hω hω
  have hmem {n i : ZFSet.{u}} (hn : n ∈ ZFSet.omega) (hi : i ∈ ZFSet.omega) (hni : n ∈ i)
      (ha : n ∈ evens ZFSet.omega → i ∈ A) (hb : n ∉ evens ZFSet.omega → i ∈ B) :
      ZFSet.pair n i ∈ D := ZFSet.mem_pairSep.mpr ⟨n, hn, i, hi, rfl, hni, ha, hb⟩
  have hrow {X n m : ZFSet.{u}} (hX : X ⊆ ZFSet.omega)
      (hXF : ∀ E ∈ N, E ⊆ ZFSet.omega → X ⊆ E → E ∈ F) (hn : n ∈ ZFSet.omega) (hm : m ∈ J) :
      ∃ i ∈ X, n ∈ i ∧ ZFSet.pair m i ∈ positiveRows N F g J := by
    obtain ⟨i, hi, hie⟩ := exists_mem_row (X := ZFSet.sep (fun i ↦ n ∈ i) X) hF hg hm
      (fun i hi ↦ hX (ZFSet.mem_sep.mp hi).1) fun a ha _ hp ↦ by
        obtain ⟨i, hi, hni, hia⟩ := meets_positive hF hX hXF ha hp hn
        exact ⟨i, ZFSet.mem_sep.mpr ⟨hi, hni⟩, hia⟩
    exact ⟨i, (ZFSet.mem_sep.mp hi).1, (ZFSet.mem_sep.mp hi).2, hie⟩
  obtain ⟨T, hT, hTD⟩ := h D hD fun n hn m hm ↦ by
    by_cases he : n ∈ evens ZFSet.omega
    · obtain ⟨i, hi, hni, hie⟩ := hrow hAω hAF hn hm
      exact ⟨i, hAω hi, hie, hmem hn (hAω hi) hni (fun _ ↦ hi) fun h ↦ (h he).elim⟩
    · obtain ⟨i, hi, hni, hie⟩ := hrow hBω hBF hn hm
      exact ⟨i, hBω hi, hie, hmem hn (hBω hi) hni (fun h ↦ (he h).elim) fun _ ↦ hi⟩
  have hget {n : ZFSet.{u}} (hn : n ∈ ZFSet.omega) : ∃ i ∈ T, n ∈ i ∧
      (n ∈ evens ZFSet.omega → i ∈ A) ∧ (n ∉ evens ZFSet.omega → i ∈ B) := by
    obtain ⟨i, -, hi, hiT⟩ := hTD n hn
    obtain ⟨n', -, i', -, he, h⟩ := ZFSet.mem_pairSep.mp hi
    obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp he
    exact ⟨i, hiT, h⟩
  have hsucc {n : ZFSet.{u}} (hn : n ∈ ZFSet.omega) : insert n n ∈ ZFSet.omega :=
    ZFSet.omega_succ hn
  refine ⟨T, hT, fun m hm ↦ ?_, fun m hm ↦ ?_⟩
  · by_cases he : m ∈ evens ZFSet.omega
    · obtain ⟨i, hi, hmi, ha, -⟩ := hget hm
      exact ⟨i, hi, hmi, ha he⟩
    · obtain ⟨i, hi, hmi, ha, -⟩ := hget (hsucc hm)
      have hiω := hAω (ha ((succ_mem_evens hm (hsucc hm)).mpr he))
      exact ⟨i, hi, (isOrdinal_omega.mem hiω).mem_trans (ZFSet.mem_insert _ _) hmi,
        ha ((succ_mem_evens hm (hsucc hm)).mpr he)⟩
  · by_cases he : m ∈ evens ZFSet.omega
    · obtain ⟨i, hi, hmi, -, hb⟩ := hget (hsucc hm)
      have hib := hb fun h ↦ (succ_mem_evens hm (hsucc hm)).mp h he
      exact ⟨i, hi, (isOrdinal_omega.mem (hBω hib)).mem_trans (ZFSet.mem_insert _ _) hmi, hib⟩
    · obtain ⟨i, hi, hmi, -, hb⟩ := hget hm
      exact ⟨i, hi, hmi, hb he⟩

end Rows

section Iteration

variable {M : CTM.{u}} {S : CSIterSpec M (aleph2In M.carrier)} {G : Set ZFSet.{u}}

/-- **Small testing families after an iteration.** In the final model of a row preserving
iteration with CH at all proper initial stages and the `ℵ₂`-chain condition, every free filter and
every dense family of infinite sets of naturals are tested by at most `ℵ₁` sets. -/
theorem smallTestsIn_of_chStages (hAll : CHStages S)
    (hrow : ∀ γ (hγ : γ ∈ aleph2In M.carrier) K
      (hK : IsGeneric (csIterPoset M S (ZFSet.mem_insert_of_mem _ hγ)) K),
      RowPreserving (M.extend _ hK).carrier ((csIterStageQ M S hγ).eval hK))
    (hG : IsGeneric (csIterPoset M S (ZFSet.mem_insert _ _)) G) :
    SmallTestsIn (M.extend _ hG).carrier := by
  intro F hF K hK hFf hKs hKd
  let W := (StageReflect.finalModel hG).carrier
  have hω : ZFSet.omega.{u} ∈ M.carrier := omega_mem
  have hFW := hF
  have hKW := hK
  obtain ⟨φ, hφ, hφn, rfl⟩ := hF
  obtain ⟨κ, hκ, hκn, rfl⟩ := hK
  let T (x β : ZFSet.{u}) : Prop := (x ∈ val G φ → StageReflect.Trace S G φ x β) ∧
    (IsInfiniteSubOmega x → ∃ t ∈ val G κ, (t ⊆ x ∧ IsInfiniteSubOmega t) ∧
      StageReflect.Trace S G κ t β)
  have hT : Definable2 W T := by
    have h1 := StageReflect.trace_def hG hφ
    have h2 := StageReflect.trace_def hG hκ
    unfold T IsInfiniteSubOmega
    zfdef [h1, h2]
  have hmono (x β γ : ZFSet.{u}) (hβγ : β ⊆ γ) (h : T x β) : T x γ :=
    ⟨fun hx ↦ (h.1 hx).mono hβγ, fun hx ↦ by
      obtain ⟨t, ht, h', htr⟩ := h.2 hx
      exact ⟨t, ht, h', htr.mono hβγ⟩⟩
  have hex : ∀ x ∈ powersetIn W ZFSet.omega, ∃ β ∈ aleph2In M.carrier, T x β := by
    intro x hx
    have h1 : ∃ β ∈ aleph2In M.carrier, x ∈ val G φ → StageReflect.Trace S G φ x β := by
      by_cases h : x ∈ val G φ
      · obtain ⟨β, hβ, h⟩ := StageReflect.trace_eventually_of_chStages hG hAll hφ hφn h hx
        exact ⟨β, hβ, fun _ ↦ h⟩
      · exact ⟨_, aleph1In_mem_aleph2In, fun h' ↦ (h h').elim⟩
    have h2 : ∃ β ∈ aleph2In M.carrier, IsInfiniteSubOmega x → ∃ t ∈ val G κ,
        (t ⊆ x ∧ IsInfiniteSubOmega t) ∧ StageReflect.Trace S G κ t β := by
      by_cases h : IsInfiniteSubOmega x
      · obtain ⟨t, ht, h'⟩ := hKd x ((mem_powersetIn omega_mem).mp hx).1 h
        obtain ⟨β, hβ, h⟩ := StageReflect.trace_eventually_of_chStages hG hAll hκ hκn ht (hKs ht)
        exact ⟨β, hβ, fun _ ↦ ⟨t, ht, h', h⟩⟩
      · exact ⟨_, aleph1In_mem_aleph2In, fun h' ↦ (h h').elim⟩
    obtain ⟨β, hβ, h1⟩ := h1
    obtain ⟨γ, hγ, h2⟩ := h2
    have h2' {δ : ZFSet.{u}} (hδ : γ ⊆ δ) (hx : IsInfiniteSubOmega x) : ∃ t ∈ val G κ,
        (t ⊆ x ∧ IsInfiniteSubOmega t) ∧ StageReflect.Trace S G κ t δ := by
      obtain ⟨t, ht, h', h⟩ := h2 hx
      exact ⟨t, ht, h', h.mono hδ⟩
    rcases (isOrdinal_aleph2In.mem hβ).mem_trichotomous (isOrdinal_aleph2In.mem hγ) with h | rfl | h
    · exact ⟨γ, hγ, fun hx ↦ (h1 hx).mono ((isOrdinal_aleph2In.mem hγ).isTransitive _ h),
        h2' fun _ h ↦ h⟩
    · exact ⟨β, hβ, h1, h2⟩
    · exact ⟨β, hβ, h1, h2' ((isOrdinal_aleph2In.mem hβ).isTransitive _ h)⟩
  obtain ⟨α, hα, -, hrefl⟩ := StageReflect.reflect_of_chStages hG hAll hω
    (hasInjectionIn_refl hω) hT hex
    fun x _ ↦ hmono x
  let N := (StageReflect.stage hG hα).carrier
  have hNW : N ⊆ W := StageReflect.stage_subset hG hα
  have hMN : M.carrier ⊆ N := StageReflect.ground_stage hG hα
  have hωN : ZFSet.omega.{u} ∈ N := omega_mem
  have hR : powersetIn N ZFSet.omega ∈ N := powersetIn_mem hωN
  -- The traces of the filter and of the dense family.
  let F' := ZFSet.sep (fun a ↦ StageReflect.Trace S G φ a α) (powersetIn N ZFSet.omega)
  let K' := ZFSet.sep (fun a ↦ StageReflect.Trace S G κ a α) (powersetIn N ZFSet.omega)
  have hF'N : F' ∈ N := sep_mem_of_definable (StageReflect.trace_early_def hG hα hφ) hR
  have hK'N : K' ∈ N := sep_mem_of_definable (StageReflect.trace_early_def hG hα hκ) hR
  have hF' (x : ZFSet.{u}) : x ∈ F' ↔ x ∈ val G φ ∧ x ∈ N := by
    refine ⟨fun hx ↦ ?_, fun ⟨hx, hxN⟩ ↦ ?_⟩
    · obtain ⟨hx, h⟩ := ZFSet.mem_sep.mp hx
      exact StageReflect.trace_sound hG hα hφ hφn h ((mem_powersetIn hωN).mp hx).2
    · have hxR := (mem_powersetIn hωN).mpr ⟨hxN, hFf.sub hx⟩
      exact ZFSet.mem_sep.mpr ⟨hxR, (hrefl x hxR).1 hx⟩
  have hK' {t : ZFSet.{u}} (ht : t ∈ K') : t ∈ val G κ := by
    obtain ⟨ht, h⟩ := ZFSet.mem_sep.mp ht
    exact (StageReflect.trace_sound hG hα hκ hκn h ((mem_powersetIn hωN).mp ht).2).1
  have hF'f : FreeFilterIn N F' := hFf.trace hFW hNW hF'
  have hK'd : DenseFamilyIn N K' := fun x hx hxi ↦ by
    obtain ⟨t, -, ⟨htx, hti⟩, h⟩ := (hrefl x ((mem_powersetIn hωN).mpr ⟨hx, hxi.1⟩)).2 hxi
    exact ⟨t, ZFSet.mem_sep.mpr ⟨(mem_powersetIn hωN).mpr
      ⟨(StageReflect.trace_sound hG hα hκ hκn h hti.1).2, hti.1⟩, h⟩, htx, hti⟩
  -- The rows given by the positive sets are caught in the last model.
  have hJ : aleph1In M.carrier ∈ M.carrier := aleph1In_mem
  obtain ⟨g, hg, hgi⟩ : HasInjectionIn N (powersetIn N ZFSet.omega) (aleph1In M.carrier) := by
    rw [← ProperIteration.iter_aleph1 hAll.proper _ (StageReflect.stageGeneric hG hα)]
    exact hAll.ch hα (StageReflect.stageGeneric hG hα)
  have hcatch := catchesRows_positiveRows hF'N hF'f hK'd hgi
  have hcatch' := hcatch.preserved hAll.proper isLimitOrdinal_aleph2In.2.2 hrow
    (ZFSet.mem_insert_of_mem _ hα) (ZFSet.mem_insert _ _) (isOrdinal_aleph2In.isTransitive _ hα)
    hJ hG (positiveRows_mem hF'N hg (hMN hJ))
    ⟨fun z hz ↦ by
      obtain ⟨m, hm, i, hi, rfl, -⟩ := ZFSet.mem_pairSep.mp hz
      exact ZFSet.pair_mem_prod.mpr ⟨hm, hi⟩, fun m hm ↦
        exists_mem_row hF'f hgi hm (fun _ h ↦ h) fun a ha haω hp ↦ by
          obtain ⟨i, hi, hia⟩ := hp _ hF'f.1
          exact ⟨i, hi, hia⟩⟩ hK'N
  refine ⟨powersetIn N ZFSet.omega, hNW hR, fun x hx ↦ ?_,
    StageReflect.small_of_chStages hG hAll hα hω (hasInjectionIn_refl hω),
    fun A hA B hB hBω hBF ↦ ?_⟩
  · obtain ⟨hx, hxω⟩ := (mem_powersetIn hωN).mp hx
    exact (mem_powersetIn omega_mem).mpr ⟨hNW hx, hxω⟩
  · obtain ⟨T, hT, h⟩ := exists_meetsBoth_of_catchesRows (W := W) hF'f hgi hcatch'
      (trans hFW hA) (hFf.sub hA)
      (fun E hE hEω hAE ↦ (hF' E).mpr ⟨hFf.superset hA (hNW hE) hEω hAE, hE⟩) hB hBω
      fun E hE hEω hBE ↦ (hF' E).mpr ⟨hBF E ((mem_powersetIn hωN).mpr ⟨hE, hEω⟩) hBE, hE⟩
    exact ⟨T, hK' hT, h⟩

/-- Small testing families from row preserving iterands satisfying the isomorphism condition. -/
theorem smallTestsIn_iteration (hAll : AllPic S)
    (hrow : ∀ γ (hγ : γ ∈ aleph2In M.carrier) K
      (hK : IsGeneric (csIterPoset M S (ZFSet.mem_insert_of_mem _ hγ)) K),
      RowPreserving (M.extend _ hK).carrier ((csIterStageQ M S hγ).eval hK))
    (hCH : CHIn M.carrier) (hG : IsGeneric (csIterPoset M S (ZFSet.mem_insert _ _)) G) :
    SmallTestsIn (M.extend _ hG).carrier :=
  smallTestsIn_of_chStages (hAll.chStages hCH) hrow hG

/-- Small testing families in the model given by an iterand which is row preserving, alternated with
the poset destroying all Souslin trees. -/
theorem smallTestsIn_souslinFree {A : CSIterSpec M (aleph2In M.carrier)}
    (hA : Supplies A fun N Q ↦ IsPicIn N.carrier Q)
    (hrow : Supplies A fun N Q ↦ RowPreserving N.carrier Q) (hCH : CHIn M.carrier)
    (hG : IsGeneric (csIterPoset M (souslinFree A) (ZFSet.mem_insert _ _)) G) :
    SmallTestsIn (M.extend _ hG).carrier := by
  refine smallTestsIn_iteration (allPic_souslinFree hA) (fun γ hγ K hK ↦ ?_) hCH hG
  by_cases he : γ ∈ evens (aleph2In M.carrier)
  · exact mix_of_mem (evens_mem A.κ_mem) hrow hγ he hK
  · exact mix_of_notMem (evens_mem A.κ_mem) ((supplies_treePoset A.κ_mem A.κ_ord).mono
      fun _ _ h ↦ h ▸ IndexedRows.rowPreserving_orderPoset _) hγ he hK

end Iteration

end TopologyByExample.Forcing.SplittingColumns
