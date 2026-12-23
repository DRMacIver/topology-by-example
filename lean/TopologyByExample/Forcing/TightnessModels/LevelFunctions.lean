/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.BoundedQSet.Coding
public import TopologyByExample.Forcing.CreatureQSet.AvoidingFamily
import TopologyByExample.Forcing.BoundedQSet.Ground
import TopologyByExample.Forcing.Examples.CardinalInjectionHelpers
import TopologyByExample.Forcing.Internal.Selector
import Mathlib.Data.Set.Finite.Lattice
import Mathlib.Order.Filter.Finite
import all TopologyByExample.Forcing.CreatureQSet.AvoidingFamily

/-!
# Partial functions which increase along a tower and avoid small slaloms

Let `B` be a decreasing tower of length `ω₁`. Under CH there are functions `f i` such that for
`j < i` the function `f i` agrees with `f j` at almost all places outside `B j`. So the
restrictions of `f i` to the complements of `B i` increase up to finite sets. The new values, that
is, the values of `f i` at the places in `B j`, avoid the slaloms with numbers up to `j` in a given
list. There is also a family of functions `y i` which avoid the slaloms and the functions `f j`.

The construction is a recursion. Let `α` be a countable ordinal. At a place `k` we choose a value
which satisfies as many as possible of the first `k` requirements for `f α`. Finitely many
requirements can be satisfied at almost all places: let `μ` be the largest ordinal which occurs in
them. Outside `B μ` we take the value of `f μ`, and in `B μ` the value of a function which avoids
the slaloms and functions with numbers below `α`.

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver.
-/

public section

universe u

namespace TopologyByExample.Forcing.LevelCoding

open TransitiveModel PartitionForcing CreatureQSet Filter
open BoundedQSet hiding IsTower

/-- The rows of `f` are functions which agree with each other along the complements of the rows of
the decreasing tower `B`. The new values avoid the slaloms listed by `φ` and the functions in the
family `y`. -/
structure IsLevelTower (M : Set ZFSet.{u}) [TransitiveModel M] (P : ℕ → ℕ)
    (φ B f y : ZFSet.{u}) : Prop where
  memB : B ∈ M
  memf : f ∈ M
  family : IsFamily M P y
  val : ∀ i ∈ aleph1In M, ∀ k : ℕ, ∃ a < P k, ∀ b,
    ZFSet.pair i (ZFSet.pair (zfNat k) b) ∈ f ↔ b = zfNat a
  anti : ∀ i ∈ aleph1In M, ∀ j ∈ i, ∀ᶠ k : ℕ in atTop,
    ZFSet.pair i (zfNat k) ∈ B → ZFSet.pair j (zfNat k) ∈ B
  large : ∀ i ∈ aleph1In M, ∀ n : ℕ, ∃ k ≥ n, ZFSet.pair i (zfNat k) ∉ B
  gap : ∀ i ∈ aleph1In M, ∀ j ∈ i, ∀ n : ℕ, ∃ k ≥ n,
    ZFSet.pair j (zfNat k) ∈ B ∧ ZFSet.pair i (zfNat k) ∉ B
  agree : ∀ i ∈ aleph1In M, ∀ j ∈ i, ∀ᶠ k : ℕ in atTop, ZFSet.pair j (zfNat k) ∉ B →
    ∀ a, ZFSet.pair i (ZFSet.pair (zfNat k) a) ∈ f → ZFSet.pair j (ZFSet.pair (zfNat k) a) ∈ f
  new : ∀ i ∈ aleph1In M, ∀ j ∈ i, ∀ l ∈ insert j j, ∀ᶠ k : ℕ in atTop,
    ZFSet.pair j (zfNat k) ∈ B → ∀ a, ZFSet.pair i (ZFSet.pair (zfNat k) a) ∈ f →
      ZFSet.pair l (ZFSet.pair (zfNat k) a) ∉ y
  old : ∀ i ∈ aleph1In M, ∀ᶠ k : ℕ in atTop, ∀ a, ZFSet.pair i (ZFSet.pair (zfNat k) a) ∈ f →
    ZFSet.pair i (ZFSet.pair (zfNat k) a) ∉ y
  slalom_new : ∀ i ∈ aleph1In M, ∀ j ∈ i, ∀ l ∈ insert j j, ∀ S, ZFSet.pair l S ∈ φ →
    ∀ᶠ k : ℕ in atTop, ZFSet.pair j (zfNat k) ∈ B → ∀ a,
      ZFSet.pair i (ZFSet.pair (zfNat k) a) ∈ f → ZFSet.pair (zfNat k) a ∉ S
  slalom_family : ∀ i ∈ aleph1In M, ∀ l ∈ insert i i, ∀ S, ZFSet.pair l S ∈ φ →
    ∀ᶠ k : ℕ in atTop, Misses y i S (zfNat k)

variable {V : Set ZFSet.{u}} [TransitiveModel V] {B T φ π α r f g h : ZFSet.{u}} {P s : ℕ → ℕ}

/-- The values of `f` are below the bound. -/
private def Below (π f : ZFSet.{u}) : Prop :=
  ∀ k ∈ ZFSet.omega.{u}, ∀ a ∈ ZFSet.omega.{u}, ZFSet.pair k a ∈ f →
    ∀ b ∈ ZFSet.omega.{u}, ZFSet.pair k b ∈ π → a ∈ b

/-- The requirement on the value `a` at the place `k` which is given by the indices `β` and `l`. The
sequence `r` gives pairs of functions. -/
private def Req (F T φ B r β l k a : ZFSet.{u}) : Prop :=
  (ZFSet.pair β k ∉ B → ∀ g ∈ F, ∀ h ∈ F, ZFSet.pair β (ZFSet.pair g h) ∈ r →
    ZFSet.pair k a ∈ g) ∧
  (ZFSet.pair β k ∈ B → (∀ g ∈ F, ∀ h ∈ F, ZFSet.pair l (ZFSet.pair g h) ∈ r →
    ZFSet.pair k a ∉ h) ∧ ∀ S ∈ T, ZFSet.pair l S ∈ φ → ZFSet.pair k a ∉ S)

/-- The requirements on the first function with number `α`. -/
private def StepF (F T φ B π α r f : ZFSet.{u}) : Prop :=
  Below π f ∧ ∀ β ∈ α, ∀ l ∈ α, (l ∈ β ∨ l = β) →
    Ev fun k ↦ ∀ a ∈ ZFSet.omega.{u}, ZFSet.pair k a ∈ f → Req F T φ B r β l k a

/-- The requirements on the second function with number `α`, after the choice of the first one. -/
private def StepY (F T φ π α r f h : ZFSet.{u}) : Prop :=
  Below π h ∧ (Ev fun k ↦ ∀ a ∈ ZFSet.omega.{u}, ZFSet.pair k a ∈ h → ZFSet.pair k a ∉ f) ∧
  (∀ β ∈ α, Ev fun k ↦ ∀ a ∈ ZFSet.omega.{u}, ZFSet.pair k a ∈ h → ∀ g ∈ F, ∀ h' ∈ F,
    ZFSet.pair β (ZFSet.pair g h') ∈ r → ZFSet.pair k a ∉ h') ∧
  ∀ l, (l ∈ α ∨ l = α) → ∀ S ∈ T, ZFSet.pair l S ∈ φ →
    Ev fun k ↦ ∀ a ∈ ZFSet.omega.{u}, ZFSet.pair k a ∈ h → ZFSet.pair k a ∉ S

private theorem pair_mem_pairSep' {R : ZFSet.{u} → ZFSet.{u} → Prop} {X Y a b : ZFSet.{u}} :
    ZFSet.pair a b ∈ ZFSet.pairSep R X Y ↔ a ∈ X ∧ b ∈ Y ∧ R a b := by
  refine ZFSet.mem_pairSep.trans ⟨?_, fun ⟨h, h', h''⟩ ↦ ⟨a, h, b, h', rfl, h''⟩⟩
  rintro ⟨x, hx, y, hy, he, h⟩
  obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp he
  exact ⟨hx, hy, h⟩

/-- The data for the recursion. -/
private structure Data (V : Set ZFSet.{u}) [TransitiveModel V] (P s : ℕ → ℕ)
    (π T φ B : ZFSet.{u}) : Prop where
  width : Width V P π
  memT : T ∈ V
  slim : ∀ S ∈ T, Slim V ZFSet.omega s S
  memφ : φ ∈ V
  func : ZFSet.IsFunc (aleph1In V) T φ
  large : ∀ j, (j + 1) * (s j + 1) < P j
  memB : B ∈ V
  anti : ∀ i ∈ aleph1In V, ∀ j ∈ i, ∀ᶠ k : ℕ in atTop,
    ZFSet.pair i (zfNat k) ∈ B → ZFSet.pair j (zfNat k) ∈ B

private theorem Data.unique (D : Data V P s π T φ B) :
    ∀ β, ∀ S S', ZFSet.pair β S ∈ φ → ZFSet.pair β S' ∈ φ → S = S' :=
  fun _ _ _ h h' ↦ (isFunction_of_isFunc D.func).2 _ _ _ h h'

/-- There is a second function if the first one is given. -/
private theorem exists_second (D : Data V P s π T φ B) (hα : α ∈ aleph1In V)
    (hr : r ∈ V)
    (hrf : ZFSet.IsFunc α (ZFSet.prod (omegaFunsIn V) (omegaFunsIn V)) r)
    (hf : f ∈ omegaFunsIn V) :
    ∃ h ∈ omegaFunsIn V, StepY (omegaFunsIn V) T φ π α r f h := by
  have hω := omega_mem (M := V)
  have h1 := aleph1In_mem (M := V)
  have hαV := trans h1 hα
  have hF := omegaFunsIn_mem (M := V)
  have hfV := trans hF hf
  have hα1 : insert α α ∈ aleph1In V := isLimitOrdinal_aleph1In.2.2 α hα
  have hα1V := trans h1 hα1
  have hrn := isFunction_of_isFunc hrf
  let r' := ZFSet.pairSep (fun β h ↦ (β ∈ α ∧ ∃ g ∈ omegaFunsIn V,
    ZFSet.pair β (ZFSet.pair g h) ∈ r) ∨ (β = α ∧ h = f)) (insert α α) (omegaFunsIn V)
  have hr' : r' ∈ V := pairSep_mem (by zfdef) hα1V hF
  have hri {β h} : ZFSet.pair β h ∈ r' ↔ β ∈ insert α α ∧ h ∈ omegaFunsIn V ∧
      ((β ∈ α ∧ ∃ g ∈ omegaFunsIn V, ZFSet.pair β (ZFSet.pair g h) ∈ r) ∨ (β = α ∧ h = f)) :=
    pair_mem_pairSep'
  have hrf' : ZFSet.IsFunc (insert α α) (omegaFunsIn V) r' := by
    refine ⟨fun z hz ↦ ?_, fun β hβ ↦ ?_⟩
    · obtain ⟨a, ha, b, hb, rfl, -⟩ := ZFSet.mem_pairSep.mp hz
      exact ZFSet.pair_mem_prod.mpr ⟨ha, hb⟩
    · rcases ZFSet.mem_insert_iff.mp hβ with rfl | hβα
      · refine ⟨f, hri.mpr ⟨hβ, hf, .inr ⟨rfl, rfl⟩⟩, fun h hh ↦ ?_⟩
        exact (((hri.mp hh).2.2).resolve_left fun h ↦ ZFSet.mem_irrefl _ h.1).2
      · obtain ⟨p, hp, -⟩ := hrf.2 β hβα
        obtain ⟨g, hg, h, hh, rfl⟩ := ZFSet.mem_prod.mp (ZFSet.pair_mem_prod.mp (hrf.1 hp)).2
        refine ⟨h, hri.mpr ⟨hβ, hh, .inl ⟨hβα, g, hg, hp⟩⟩, fun h' hh' ↦ ?_⟩
        obtain ⟨-, g', -, hg'⟩ := ((hri.mp hh').2.2).resolve_right fun h ↦
          ZFSet.mem_irrefl _ (h.1 ▸ hβα)
        exact (ZFSet.pair_inj.mp (hrn.2 _ _ _ hg' hp)).2
  obtain ⟨h, hh, hb, hS, hg⟩ := exists_step (s := s) D.width D.memT D.slim D.memφ
    (fun β _ ↦ D.unique β) D.large hα1V (isCountableIn_of_mem_aleph1In hα1) hr' hrf'
  refine ⟨h, hh, fun k hk a ha hka ↦ hb _ hka k hk a ha rfl, ?_, fun β hβ ↦ ?_,
    fun l hl S hST hl' ↦ ?_⟩
  · obtain ⟨m, hm, h'⟩ := hg α (ZFSet.mem_insert _ _) f hf
      (hri.mpr ⟨ZFSet.mem_insert _ _, hf, .inr ⟨rfl, rfl⟩⟩)
    exact ⟨m, hm, h'⟩
  · obtain ⟨p, hp, hu⟩ := hrf.2 β hβ
    obtain ⟨g, hg', h₁, hh₁, rfl⟩ := ZFSet.mem_prod.mp (ZFSet.pair_mem_prod.mp (hrf.1 hp)).2
    obtain ⟨m, hm, h'⟩ := hg β (ZFSet.mem_insert_iff.mpr (.inr hβ)) h₁ hh₁
      (hri.mpr ⟨ZFSet.mem_insert_iff.mpr (.inr hβ), hh₁, .inl ⟨hβ, g, hg', hp⟩⟩)
    refine ⟨m, hm, fun k hk hmk a ha hka g₂ _ h₂ _ h₃ ↦ ?_⟩
    obtain ⟨-, rfl⟩ := ZFSet.pair_inj.mp (hu _ h₃)
    exact h' k hk hmk a ha hka
  · obtain ⟨m, hm, h'⟩ := hS l (ZFSet.mem_insert_iff.mpr hl.symm) S hST hl'
    exact ⟨m, hm, h'⟩

/-- Finitely many requirements can be satisfied at almost all places. -/
private theorem exists_value (D : Data V P s π T φ B) (hα : α ∈ aleph1In V)
    (hrf : ZFSet.IsFunc α (ZFSet.prod (omegaFunsIn V) (omegaFunsIn V)) r)
    (hprev : ∀ μ ∈ α, ∃ g ∈ omegaFunsIn V, ∃ h ∈ omegaFunsIn V,
      ZFSet.pair μ (ZFSet.pair g h) ∈ r ∧ StepF (omegaFunsIn V) T φ B π μ (restrict r μ) g ∧
        StepY (omegaFunsIn V) T φ π μ (restrict r μ) g h)
    (hw : h ∈ omegaFunsIn V) (hwY : StepY (omegaFunsIn V) T φ π α r ∅ h)
    {t : Set ZFSet.{u}} (ht : t.Finite) (htα : ∀ β ∈ t, β ∈ α) :
    ∀ᶠ k : ℕ in atTop, ∃ a : ℕ, a < P k ∧ ∀ β ∈ t, ∀ l ∈ t, (l ∈ β ∨ l = β) →
      Req (omegaFunsIn V) T φ B r β l (zfNat k) (zfNat a) := by
  have ho := isOrdinal_aleph1In (M := V)
  have hrn := isFunction_of_isFunc hrf
  have hα1 {β} (hβ : β ∈ α) : β ∈ aleph1In V := ho.isTransitive _ hα hβ
  -- The value of a function in the model.
  have hv {g : ZFSet.{u}} (hg : g ∈ omegaFunsIn V) (hb : Below π g) (k : ℕ) : ∃ a : ℕ,
      a < P k ∧ ZFSet.pair (zfNat k) (zfNat a) ∈ g ∧
        ∀ b, ZFSet.pair (zfNat k) b ∈ g → b = zfNat a := by
    have hgf := (mem_omegaFunsIn.mp hg).2
    obtain ⟨a, ha, hu⟩ := hgf.2 _ (zfNat_mem_omega k)
    have haω := (ZFSet.pair_mem_prod.mp (hgf.1 ha)).2
    obtain ⟨a, rfl⟩ := mem_omega_iff.mp haω
    exact ⟨a, zfNat_mem_iff.mp (hb _ (zfNat_mem_omega k) _ haω ha _ (zfNat_mem_omega _)
      (D.width.val k)), ha, hu⟩
  obtain ⟨hwb, -, hwp, hwS⟩ := hwY
  -- The value of the last function avoids everything.
  have hwe : ∀ l ∈ t, ∀ᶠ k : ℕ in atTop, ∀ a ∈ ZFSet.omega.{u}, ZFSet.pair (zfNat k) a ∈ h →
      (∀ g ∈ omegaFunsIn V, ∀ h' ∈ omegaFunsIn V, ZFSet.pair l (ZFSet.pair g h') ∈ r →
        ZFSet.pair (zfNat k) a ∉ h') ∧ ∀ S ∈ T, ZFSet.pair l S ∈ φ →
          ZFSet.pair (zfNat k) a ∉ S := fun l hl ↦ by
    obtain ⟨S, hS, -⟩ := D.func.2 l (hα1 (htα l hl))
    have hST := (ZFSet.pair_mem_prod.mp (D.func.1 hS)).2
    filter_upwards [ev_iff.mp (hwp l (htα l hl)), ev_iff.mp (hwS l (.inl (htα l hl)) S hST hS)]
      with k h₁ h₂ a ha hka
    exact ⟨h₁ a ha hka, fun S' _ hS' ↦ D.unique _ _ _ hS hS' ▸ h₂ a ha hka⟩
  rcases t.eq_empty_or_nonempty with rfl | hne
  · refine .of_forall fun k ↦ ⟨0, by have := D.large k; omega, fun β hβ ↦ hβ.elim⟩
  obtain ⟨μ, hμ, hmax⟩ := ht.exists_maximalFor ZFSet.rank t hne
  have hμα := htα μ hμ
  have hle {β} (hβ : β ∈ t) : β ∈ μ ∨ β = μ := by
    rcases (ho.mem (hα1 (htα β hβ))).mem_trichotomous (ho.mem (hα1 hμα)) with h | h | h
    exacts [.inl h, .inr h,
      ((ZFSet.rank_lt_of_mem h).not_ge (hmax hβ (ZFSet.rank_lt_of_mem h).le)).elim]
  obtain ⟨g, hg, h₀, hh₀, hgr, ⟨hgb, hgF⟩, -⟩ := hprev μ hμα
  have hanti : ∀ β ∈ t, ∀ᶠ k : ℕ in atTop, ZFSet.pair μ (zfNat k) ∈ B →
      ZFSet.pair β (zfNat k) ∈ B := fun β hβ ↦ by
    rcases hle hβ with h | rfl
    exacts [D.anti μ (hα1 hμα) β h, .of_forall fun _ h ↦ h]
  have hgood : ∀ β ∈ t, ∀ l ∈ t, ∀ᶠ k : ℕ in atTop, β ∈ μ → (l ∈ β ∨ l = β) →
      ∀ a ∈ ZFSet.omega.{u}, ZFSet.pair (zfNat k) a ∈ g →
        Req (omegaFunsIn V) T φ B (restrict r μ) β l (zfNat k) a := fun β hβ l hl ↦ by
    by_cases hβμ : β ∈ μ
    · by_cases hlβ : l ∈ β ∨ l = β
      · have hlμ : l ∈ μ := hlβ.elim (fun h ↦ (ho.mem (hα1 hμα)).isTransitive _ hβμ h)
          fun h ↦ h ▸ hβμ
        exact (ev_iff.mp (hgF β hβμ l hlμ hlβ)).mono fun _ h _ _ ↦ h
      · exact .of_forall fun _ _ h ↦ (hlβ h).elim
    · exact .of_forall fun _ h ↦ (hβμ h).elim
  filter_upwards [(eventually_all_finite ht).mpr hwe, (eventually_all_finite ht).mpr hanti,
    (eventually_all_finite ht).mpr fun β hβ ↦ (eventually_all_finite ht).mpr (hgood β hβ)]
    with k h₁ h₂ h₃
  by_cases hk : ZFSet.pair μ (zfNat k) ∈ B
  · obtain ⟨a, ha, hka, -⟩ := hv hw hwb k
    exact ⟨a, ha, fun β hβ l hl _ ↦ ⟨fun h ↦ (h (h₂ β hβ hk)).elim,
      fun _ ↦ h₁ l hl _ (zfNat_mem_omega a) hka⟩⟩
  · obtain ⟨a, ha, hka, -⟩ := hv hg hgb k
    refine ⟨a, ha, fun β hβ l hl hlβ ↦ ?_⟩
    rcases hle hβ with hβμ | rfl
    · have h := h₃ β hβ l hl hβμ hlβ _ (zfNat_mem_omega a) hka
      have hlμ : l ∈ μ := hlβ.elim (fun h ↦ (ho.mem (hα1 hμα)).isTransitive _ hβμ h)
        fun h ↦ h ▸ hβμ
      exact ⟨fun hB g' hg' h' hh' hr ↦ h.1 hB g' hg' h' hh' (pair_mem_restrict.mpr ⟨hr, hβμ⟩),
        fun hB ↦ ⟨fun g' hg' h' hh' hr ↦ (h.2 hB).1 g' hg' h' hh'
          (pair_mem_restrict.mpr ⟨hr, hlμ⟩), (h.2 hB).2⟩⟩
    · refine ⟨fun _ g' _ h' _ hr ↦ ?_, fun h ↦ (hk h).elim⟩
      obtain ⟨rfl, -⟩ := ZFSet.pair_inj.mp (hrn.2 _ _ _ hr hgr)
      exact hka

/-- There is a first function which satisfies the requirements. -/
private theorem exists_first (D : Data V P s π T φ B) (hα : α ∈ aleph1In V) (hr : r ∈ V)
    (hrf : ZFSet.IsFunc α (ZFSet.prod (omegaFunsIn V) (omegaFunsIn V)) r)
    (hprev : ∀ μ ∈ α, ∃ g ∈ omegaFunsIn V, ∃ h ∈ omegaFunsIn V,
      ZFSet.pair μ (ZFSet.pair g h) ∈ r ∧ StepF (omegaFunsIn V) T φ B π μ (restrict r μ) g ∧
        StepY (omegaFunsIn V) T φ π μ (restrict r μ) g h) :
    ∃ f ∈ omegaFunsIn V, StepF (omegaFunsIn V) T φ B π α r f := by
  have hω := omega_mem (M := V)
  have h1 := aleph1In_mem (M := V)
  have hαV := trans h1 hα
  have hF := omegaFunsIn_mem (M := V)
  have hid : ZFSet.prod ZFSet.omega.{u} {∅} ∈ omegaFunsIn V := by
    refine mem_omegaFunsIn.mpr ⟨prod_mem hω (singleton_mem (empty_mem V)), fun z hz ↦ ?_,
      fun a ha ↦ ⟨∅, ZFSet.pair_mem_prod.mpr ⟨ha, ZFSet.mem_singleton.mpr rfl⟩,
        fun b hb ↦ ZFSet.mem_singleton.mp (ZFSet.pair_mem_prod.mp hb).2⟩⟩
    obtain ⟨a, ha, b, hb, rfl⟩ := ZFSet.mem_prod.mp hz
    exact ZFSet.pair_mem_prod.mpr ⟨ha, ZFSet.mem_singleton.mp hb ▸ ZFSet.omega_zero⟩
  obtain ⟨h, hh, hY⟩ := exists_second D hα hr hrf hid
  have hY : StepY (omegaFunsIn V) T φ π α r ∅ h :=
    ⟨hY.1, ⟨∅, ZFSet.omega_zero, fun _ _ _ _ _ _ ↦ ZFSet.notMem_empty _⟩, hY.2.2⟩
  obtain ⟨e, he, hef, hinj⟩ := isCountableIn_of_mem_aleph1In hα
  have hπ := D.width.mem
  have hTV := D.memT
  have hφ := D.memφ
  have hB := D.memB
  let Q (n k a : ZFSet.{u}) := (∀ b ∈ ZFSet.omega.{u}, ZFSet.pair k b ∈ π → a ∈ b) ∧
    ∀ β ∈ α, ∀ l ∈ α, (l ∈ β ∨ l = β) → (∃ i ∈ n, ZFSet.pair β i ∈ e) →
      (∃ i ∈ n, ZFSet.pair l i ∈ e) → Req (omegaFunsIn V) T φ B r β l k a
  have hQ : Definable3 V Q := by unfold Q Req; zfdef
  have hev (n : ℕ) : ∀ᶠ k : ℕ in atTop, ∃ a : ℕ, Q (zfNat n) (zfNat k) (zfNat a) := by
    have hfin : {β | β ∈ α ∧ ∃ i ∈ zfNat n, ZFSet.pair β i ∈ e}.Finite := by
      refine Set.Finite.of_finite_image (f := fun β ↦ apply e β)
        (((Set.finite_lt_nat n).image zfNat).subset ?_) fun a ha b hb hab ↦ ?_
      · rintro _ ⟨β, ⟨-, i, hi, hp⟩, rfl⟩
        obtain ⟨m, hm, rfl⟩ := mem_zfNat_nat_iff.mp hi
        exact ⟨m, hm, (apply_eq_of_mem (isFunction_of_isFunc hef) hp).symm⟩
      · obtain ⟨ha, i, -, hai⟩ := ha
        obtain ⟨hb, i', -, hbi⟩ := hb
        have hab : apply e a = apply e b := hab
        rw [apply_eq_of_mem (isFunction_of_isFunc hef) hai,
          apply_eq_of_mem (isFunction_of_isFunc hef) hbi] at hab
        subst hab
        exact hinj a ha b hb i (ZFSet.pair_mem_prod.mp (hef.1 hai)).2 hai hbi
    refine (exists_value D hα hrf hprev hh hY hfin fun β hβ ↦ hβ.1).mono fun k ⟨a, ha, h⟩ ↦
      ⟨a, fun b _ hb ↦ D.width.eq hb ▸ zfNat_mem_iff.mpr ha,
        fun β hβ l hl hlβ h₁ h₂ ↦ h β ⟨hβ, h₁⟩ l ⟨hl, h₂⟩ hlβ⟩
  obtain ⟨f, hf, hff, hfs⟩ := exists_selector_of_definable
    (P := fun k a ↦ (∀ b ∈ ZFSet.omega.{u}, ZFSet.pair k b ∈ π → a ∈ b) ∧
      ∀ n ∈ ZFSet.omega.{u}, n ⊆ k → (∃ c ∈ ZFSet.omega.{u}, Q n k c) → Q n k a) hω hω
    (by zfdef [hQ]) fun k hk ↦ by
      obtain ⟨k, rfl⟩ := mem_omega_iff.mp hk
      by_cases hex : ∃ n ≤ k, ∃ c : ℕ, Q (zfNat n) (zfNat k) (zfNat c)
      · classical
        obtain ⟨n, ⟨hn, c, hc⟩, hmax⟩ := Set.Finite.exists_maximalFor id
          {n | n ≤ k ∧ ∃ c : ℕ, Q (zfNat n) (zfNat k) (zfNat c)}
          ((Set.finite_le_nat k).subset fun n h ↦ h.1) hex
        refine ⟨_, zfNat_mem_omega c, hc.1, fun n' hn' hnk ⟨c', hc'ω, hc'⟩ ↦ ⟨hc.1, ?_⟩⟩
        obtain ⟨n', rfl⟩ := mem_omega_iff.mp hn'
        obtain ⟨c', rfl⟩ := mem_omega_iff.mp hc'ω
        have hle : n' ≤ n := (le_total n' n).elim id
          fun h ↦ hmax ⟨zfNat_subset_iff.mp hnk, c', hc'⟩ h
        have hs := zfNat_subset_iff.mpr hle
        exact fun β hβ l hl hlβ ⟨i, hi, hβi⟩ ⟨i', hi', hli⟩ ↦
          hc.2 β hβ l hl hlβ ⟨i, hs hi, hβi⟩ ⟨i', hs hi', hli⟩
      · refine ⟨_, zfNat_mem_omega 0, fun b _ hb ↦ D.width.eq hb ▸ zfNat_mem_iff.mpr (by
          have := D.large k; omega), fun n hn hnk ⟨c, hcω, hc⟩ ↦ ?_⟩
        obtain ⟨n, rfl⟩ := mem_omega_iff.mp hn
        obtain ⟨c, rfl⟩ := mem_omega_iff.mp hcω
        exact (hex ⟨n, zfNat_subset_iff.mp hnk, c, hc⟩).elim
  have hval {k a : ZFSet.{u}} (h : ZFSet.pair k a ∈ f) : apply f k = a :=
    apply_eq_of_mem (isFunction_of_isFunc hff) h
  refine ⟨f, mem_omegaFunsIn.mpr ⟨hf, hff⟩, fun k hk a _ hka b hb hkb ↦
    hval hka ▸ (hfs k hk).1 b hb hkb, fun β hβ l hl hlβ ↦ ?_⟩
  obtain ⟨i, hi, -⟩ := hef.2 β hβ
  obtain ⟨i', hi', -⟩ := hef.2 l hl
  obtain ⟨m, rfl⟩ := mem_omega_iff.mp (ZFSet.pair_mem_prod.mp (hef.1 hi)).2
  obtain ⟨m', rfl⟩ := mem_omega_iff.mp (ZFSet.pair_mem_prod.mp (hef.1 hi')).2
  rw [ev_iff]
  filter_upwards [hev (max m m' + 1), eventually_ge_atTop (max m m' + 1)] with k ⟨c, hc⟩ hk a _ hka
  have h := (hfs _ (zfNat_mem_omega k)).2 _ (zfNat_mem_omega (max m m' + 1))
    (zfNat_subset_iff.mpr hk) ⟨_, zfNat_mem_omega c, hc⟩
  rw [hval hka] at h
  exact h.2 β hβ l hl hlβ ⟨_, zfNat_mem_iff.mpr (by omega), hi⟩
    ⟨_, zfNat_mem_iff.mpr (by omega), hi'⟩

/-- Under CH there is a tower of length `ω₁` whose rows have infinite complements. -/
private theorem exists_levels (hCH : CHIn V) : ∃ B ∈ V,
    (∀ i ∈ aleph1In V, ∀ j ∈ i, ∀ᶠ k : ℕ in atTop,
      ZFSet.pair i (zfNat k) ∈ B → ZFSet.pair j (zfNat k) ∈ B) ∧
    (∀ i ∈ aleph1In V, ∀ n : ℕ, ∃ k ≥ n, ZFSet.pair i (zfNat k) ∉ B) ∧
    ∀ i ∈ aleph1In V, ∀ j ∈ i, ∀ n : ℕ, ∃ k ≥ n,
      ZFSet.pair j (zfNat k) ∈ B ∧ ZFSet.pair i (zfNat k) ∉ B := by
  have h1 := aleph1In_mem (M := V)
  have hω := omega_mem (M := V)
  have ho := isOrdinal_aleph1In (M := V)
  obtain ⟨B, hB, A, hA, hB1, hB2, hB3, hB4, -⟩ := exists_isTower hCH
  have hs {i} (hi : i ∈ aleph1In V) : insert i i ∈ aleph1In V := isLimitOrdinal_aleph1In.2.2 i hi
  have hss {i j} (hi : i ∈ aleph1In V) (hj : j ∈ i) : insert j j ∈ insert i i := by
    have hio := ho.mem hi
    have hj1 := ho.isTransitive _ hi hj
    refine ZFSet.mem_insert_iff.mpr ?_
    rcases (ho.mem (hs hj1)).mem_trichotomous hio with h | h | h
    · exact .inr h
    · exact .inl h
    · rcases ZFSet.mem_insert_iff.mp h with rfl | h
      · exact (ZFSet.mem_irrefl _ hj).elim
      · exact (ZFSet.mem_asymm hj h).elim
  have hi' {i} (hi : i ∈ aleph1In V) (k : ℕ) : ZFSet.pair i (zfNat k) ∈
      ZFSet.pairSep (fun i k ↦ ZFSet.pair (insert i i) k ∈ B) (aleph1In V) ZFSet.omega ↔
        ZFSet.pair (insert i i) (zfNat k) ∈ B :=
    pair_mem_pairSep'.trans ⟨fun h ↦ h.2.2, fun h ↦ ⟨hi, zfNat_mem_omega k, h⟩⟩
  refine ⟨_, pairSep_mem (P := fun i k ↦ ZFSet.pair (insert i i) k ∈ B) (by zfdef) h1 hω,
    fun i hi j hj ↦ ?_, fun i hi n ↦ ?_, fun i hi j hj n ↦ ?_⟩
  · refine (ev_iff.mp (hB1 _ (hs hi) _ (hss hi hj))).mono fun k h ↦ ?_
    rwa [hi' hi, hi' (ho.isTransitive _ hi hj)]
  · obtain ⟨m, hm⟩ := eventually_atTop.mp
      (ev_iff.mp (hB3 _ (hs hi) i (ZFSet.mem_insert _ _)))
    obtain ⟨k, hk, hmk, hkA⟩ := hB4 i hi _ (zfNat_mem_omega (max m n))
    obtain ⟨k, rfl⟩ := mem_omega_iff.mp hk
    have hmk := zfNat_subset_iff.mp hmk
    exact ⟨k, by omega, mt (hi' hi k).mp (hm k (by omega) hkA)⟩
  · have hj1 := ho.isTransitive _ hi hj
    obtain ⟨m, hm⟩ := eventually_atTop.mp
      ((ev_iff.mp (hB2 _ (hs hj1))).and (ev_iff.mp (hB3 _ (hs hi) _ (hss hi hj))))
    obtain ⟨k, hk, hmk, hkA⟩ := hB4 _ (hs hj1) _ (zfNat_mem_omega (max m n))
    obtain ⟨k, rfl⟩ := mem_omega_iff.mp hk
    have hmk := zfNat_subset_iff.mp hmk
    obtain ⟨h₁, h₂⟩ := hm k (by omega)
    exact ⟨k, by omega, (hi' hj1 k).mpr (h₁ hkA), mt (hi' hi k).mp (h₂ hkA)⟩

/-- **Partial functions which increase along a tower and avoid the slaloms in a list.** -/
theorem exists_isLevelTower (hCH : CHIn V) (hπ : Width V P π) (hT : T ∈ V)
    (hTs : ∀ S ∈ T, Slim V ZFSet.omega s S) (hφ : φ ∈ V)
    (hφf : ZFSet.IsFunc (aleph1In V) T φ) (hP : ∀ j, (j + 1) * (s j + 1) < P j) :
    ∃ B f y, IsLevelTower V P φ B f y := by
  have hω := omega_mem (M := V)
  have hωω := prod_mem hω hω
  have h1 := aleph1In_mem (M := V)
  have ho := isOrdinal_aleph1In (M := V)
  have hF := omegaFunsIn_mem (M := V)
  have hFF := prod_mem hF hF
  have hπV := hπ.mem
  obtain ⟨B, hB, hB1, hB2, hB3⟩ := exists_levels hCH
  have D : Data V P s π T φ B := ⟨hπ, hT, hTs, hφ, hφf, hP, hB, hB1⟩
  have hid : ZFSet.prod ZFSet.omega.{u} {∅} ∈ omegaFunsIn V := by
    refine mem_omegaFunsIn.mpr ⟨prod_mem hω (singleton_mem (empty_mem V)), fun z hz ↦ ?_,
      fun a ha ↦ ⟨∅, ZFSet.pair_mem_prod.mpr ⟨ha, ZFSet.mem_singleton.mpr rfl⟩,
        fun b hb ↦ ZFSet.mem_singleton.mp (ZFSet.pair_mem_prod.mp hb).2⟩⟩
    obtain ⟨a, ha, b, hb, rfl⟩ := ZFSet.mem_prod.mp hz
    exact ZFSet.pair_mem_prod.mpr ⟨ha, ZFSet.mem_singleton.mp hb ▸ ZFSet.omega_zero⟩
  let Step (α r p : ZFSet.{u}) := ∃ f ∈ omegaFunsIn V, ∃ h ∈ omegaFunsIn V, p = ZFSet.pair f h ∧
    StepF (omegaFunsIn V) T φ B π α r f ∧ StepY (omegaFunsIn V) T φ π α r f h
  have hdef : Definable3 V Step := by
    have h₁ : Definable3 V fun α r p ↦ ∃ f ∈ omegaFunsIn V, ∃ h ∈ omegaFunsIn V,
        p = ZFSet.pair f h ∧ StepF (omegaFunsIn V) T φ B π α r f ∧
          (Below π h ∧ (Ev fun k ↦ ∀ a ∈ ZFSet.omega.{u}, ZFSet.pair k a ∈ h →
            ZFSet.pair k a ∉ f) ∧
          (∀ β ∈ α, Ev fun k ↦ ∀ a ∈ ZFSet.omega.{u}, ZFSet.pair k a ∈ h →
            ∀ g ∈ omegaFunsIn V, ∀ h' ∈ omegaFunsIn V, ZFSet.pair β (ZFSet.pair g h') ∈ r →
              ZFSet.pair k a ∉ h') ∧
          ∀ l ∈ aleph1In V, (l ∈ α ∨ l = α) → ∀ S ∈ T, ZFSet.pair l S ∈ φ →
            Ev fun k ↦ ∀ a ∈ ZFSet.omega.{u}, ZFSet.pair k a ∈ h → ZFSet.pair k a ∉ S) := by
      unfold StepF Below Req Ev
      zfdef
    refine h₁.of_iff fun ρ _ ↦ ?_
    refine exists_congr fun f ↦ and_congr_right fun _ ↦ exists_congr fun h ↦
      and_congr_right fun _ ↦ and_congr_right fun _ ↦ and_congr_right fun _ ↦
        and_congr_right fun _ ↦ and_congr_right fun _ ↦ and_congr_right fun _ ↦ ?_
    exact ⟨fun H l hl S hS hlS ↦ H l (ZFSet.pair_mem_prod.mp (hφf.1 hlS)).1 hl S hS hlS,
      fun H l _ ↦ H l⟩
  obtain ⟨t, ht, hstep⟩ := exists_ord_seq_of_step h1 ho hFF
    (ZFSet.pair_mem_prod.mpr ⟨hid, hid⟩) hdef fun α hα r hr hrf hprev ↦ by
      have hp : ∀ μ ∈ α, ∃ g ∈ omegaFunsIn V, ∃ h ∈ omegaFunsIn V,
          ZFSet.pair μ (ZFSet.pair g h) ∈ r ∧ StepF (omegaFunsIn V) T φ B π μ (restrict r μ) g ∧
            StepY (omegaFunsIn V) T φ π μ (restrict r μ) g h := fun μ hμ ↦ by
        obtain ⟨g, hg, h, hh, he, h₁, h₂⟩ := hprev μ hμ
        exact ⟨g, hg, h, hh, he ▸ pair_apply_mem (isFunction_of_isFunc hrf)
          ((dom_eq_of_isFunc hrf).symm ▸ hμ), h₁, h₂⟩
      obtain ⟨f, hf, h₁⟩ := exists_first D hα hr hrf hp
      obtain ⟨h, hh, h₂⟩ := exists_second D hα hr hrf hf
      exact ⟨_, ZFSet.pair_mem_prod.mpr ⟨hf, hh⟩, f, hf, h, hh, rfl, h₁, h₂⟩
  obtain ⟨htV, htf⟩ := (mem_funsIn h1 hFF).mp ht
  have htn := isFunction_of_isFunc htf
  choose! f' hf' y' hy' he hsF hsY using hstep
  have hta {l} (hl : l ∈ aleph1In V) : ZFSet.pair l (ZFSet.pair (f' l) (y' l)) ∈ t :=
    he l hl ▸ pair_apply_mem htn ((dom_eq_of_isFunc htf).symm ▸ hl)
  let f := ZFSet.pairSep (fun l z ↦ ∃ g ∈ omegaFunsIn V, ∃ h ∈ omegaFunsIn V,
    ZFSet.pair l (ZFSet.pair g h) ∈ t ∧ z ∈ g) (aleph1In V) (ZFSet.prod ZFSet.omega ZFSet.omega)
  let y := ZFSet.pairSep (fun l z ↦ ∃ g ∈ omegaFunsIn V, ∃ h ∈ omegaFunsIn V,
    ZFSet.pair l (ZFSet.pair g h) ∈ t ∧ z ∈ h) (aleph1In V) (ZFSet.prod ZFSet.omega ZFSet.omega)
  have hfV : f ∈ V := pairSep_mem (by zfdef) h1 hωω
  have hyV : y ∈ V := pairSep_mem (by zfdef) h1 hωω
  have hfi {l z} : ZFSet.pair l z ∈ f ↔ l ∈ aleph1In V ∧ z ∈ f' l := by
    refine pair_mem_pairSep'.trans ⟨?_, fun ⟨hl, hz⟩ ↦ ⟨hl,
      (mem_omegaFunsIn.mp (hf' l hl)).2.1 hz, _, hf' l hl, _, hy' l hl, hta hl, hz⟩⟩
    rintro ⟨hl, -, g, -, h, -, hp, hz⟩
    obtain ⟨rfl, -⟩ := ZFSet.pair_inj.mp (htn.2 _ _ _ hp (hta hl))
    exact ⟨hl, hz⟩
  have hyi {l z} : ZFSet.pair l z ∈ y ↔ l ∈ aleph1In V ∧ z ∈ y' l := by
    refine pair_mem_pairSep'.trans ⟨?_, fun ⟨hl, hz⟩ ↦ ⟨hl,
      (mem_omegaFunsIn.mp (hy' l hl)).2.1 hz, _, hf' l hl, _, hy' l hl, hta hl, hz⟩⟩
    rintro ⟨hl, -, g, -, h, -, hp, hz⟩
    obtain ⟨-, rfl⟩ := ZFSet.pair_inj.mp (htn.2 _ _ _ hp (hta hl))
    exact ⟨hl, hz⟩
  have hv {g : ZFSet.{u}} (hg : g ∈ omegaFunsIn V) (hb : Below π g) (k : ℕ) : ∃ a < P k,
      ∀ b, ZFSet.pair (zfNat k) b ∈ g ↔ b = zfNat a := by
    have hgf := (mem_omegaFunsIn.mp hg).2
    obtain ⟨a, ha, hu⟩ := hgf.2 _ (zfNat_mem_omega k)
    have haω := (ZFSet.pair_mem_prod.mp (hgf.1 ha)).2
    obtain ⟨a, rfl⟩ := mem_omega_iff.mp haω
    exact ⟨a, zfNat_mem_iff.mp (hb _ (zfNat_mem_omega k) _ haω ha _ (zfNat_mem_omega _)
      (hπ.val k)), fun b ↦ ⟨hu b, fun h ↦ h ▸ ha⟩⟩
  have hω2 {g k a : ZFSet.{u}} (hg : g ∈ omegaFunsIn V) (h : ZFSet.pair k a ∈ g) :
      a ∈ ZFSet.omega := (ZFSet.pair_mem_prod.mp ((mem_omegaFunsIn.mp hg).2.1 h)).2
  have hlt {i j} (hi : i ∈ aleph1In V) (hj : j ∈ i) : j ∈ aleph1In V := ho.isTransitive _ hi hj
  have hres {i j} (hi : i ∈ aleph1In V) (hj : j ∈ i) :
      ZFSet.pair j (ZFSet.pair (f' j) (y' j)) ∈ restrict t i :=
    pair_mem_restrict.mpr ⟨hta (hlt hi hj), hj⟩
  have hreq {i j l} (hi : i ∈ aleph1In V) (hj : j ∈ i) (hl : l ∈ insert j j) :
      l ∈ i ∧ ∀ᶠ k : ℕ in atTop, ∀ a, ZFSet.pair i (ZFSet.pair (zfNat k) a) ∈ f →
        Req (omegaFunsIn V) T φ B (restrict t i) j l (zfNat k) a := by
    have hlj := (ZFSet.mem_insert_iff.mp hl).symm
    have hli : l ∈ i := hlj.elim (fun h ↦ (ho.mem hi).isTransitive _ hj h) fun h ↦ h ▸ hj
    refine ⟨hli, (ev_iff.mp ((hsF i hi).2 j hj l hli hlj)).mono fun k h a ha ↦ ?_⟩
    have ha := (hfi.mp ha).2
    exact h a (hω2 (hf' i hi) ha) ha
  refine ⟨B, f, y, {
    memB := hB
    memf := hfV
    family := ⟨hyV, fun z hz ↦ ?_, fun l hl k ↦ ?_, fun l hl l' hl' ↦ ?_⟩
    val := fun l hl k ↦ ?_
    anti := D.anti
    large := hB2
    gap := hB3
    agree := fun i hi j hj ↦ ?_
    new := fun i hi j hj l hl ↦ ?_
    old := fun i hi ↦ ?_
    slalom_new := fun i hi j hj l hl S hS ↦ ?_
    slalom_family := fun i hi l hl S hS ↦ ?_ }⟩
  · obtain ⟨l, hl, z, hz', rfl, -⟩ := ZFSet.mem_pairSep.mp hz
    exact ZFSet.pair_mem_prod.mpr ⟨hl, hz'⟩
  · obtain ⟨a, ha, h⟩ := hv (hy' l hl) (hsY l hl).1 k
    exact ⟨a, ha, fun b ↦ (hyi.trans (and_iff_right hl)).trans (h b)⟩
  · refine (ev_iff.mp ((hsY l hl).2.2.1 l' hl')).mono fun k h a ha ha' ↦ ?_
    have ha := (hyi.mp ha).2
    exact h a (hω2 (hy' l hl) ha) ha _ (hf' l' (hlt hl hl')) _ (hy' l' (hlt hl hl'))
      (hres hl hl') (hyi.mp ha').2
  · obtain ⟨a, ha, h⟩ := hv (hf' l hl) (hsF l hl).1 k
    exact ⟨a, ha, fun b ↦ (hfi.trans (and_iff_right hl)).trans (h b)⟩
  · refine (hreq hi hj (ZFSet.mem_insert j j)).2.mono fun k h hB a ha ↦ ?_
    have hj1 := hlt hi hj
    exact hfi.mpr ⟨hj1, (h a ha).1 hB _ (hf' j hj1) _ (hy' j hj1) (hres hi hj)⟩
  · obtain ⟨hli, h⟩ := hreq hi hj hl
    refine h.mono fun k h hB a ha hy ↦ ?_
    have hl1 := hlt hi hli
    exact ((h a ha).2 hB).1 _ (hf' l hl1) _ (hy' l hl1) (hres hi hli) (hyi.mp hy).2
  · refine (ev_iff.mp (hsY i hi).2.1).mono fun k h a ha hy ↦ ?_
    have hy := (hyi.mp hy).2
    exact h a (hω2 (hy' i hi) hy) hy (hfi.mp ha).2
  · refine (hreq hi hj hl).2.mono fun k h hB a ha ↦ ?_
    exact ((h a ha).2 hB).2 S (ZFSet.pair_mem_prod.mp (hφf.1 hS)).2 hS
  · refine (ev_iff.mp ((hsY i hi).2.2.2 l (ZFSet.mem_insert_iff.mp hl).symm S
      (ZFSet.pair_mem_prod.mp (hφf.1 hS)).2 hS)).mono fun k h a ha ↦ ?_
    have ha := (hyi.mp ha).2
    exact h a (hω2 (hy' i hi) ha) ha

/-- **Partial functions which increase along a tower and avoid slaloms.** Under CH the list of
slaloms may contain all slaloms of the width `s`. -/
theorem exists_isLevelTower_slaloms {σ : ZFSet.{u}} (hCH : CHIn V) (hσ : Width V s σ)
    (hπ : Width V P π) (hP : ∀ j, (j + 1) * (s j + 1) < P j) :
    ∃ φ B f y, IsLevelTower V P φ B f y ∧
      ∀ S, Slim V ZFSet.omega s S → ∃ v ∈ aleph1In V, ZFSet.pair v S ∈ φ := by
  have hω := omega_mem (M := V)
  have hωω := prod_mem hω hω
  have h1 := aleph1In_mem (M := V)
  have h2 := powersetIn_mem hωω
  let T := ZFSet.sep (fun S ↦ Slim V ZFSet.omega s S)
    (powersetIn V (ZFSet.prod ZFSet.omega ZFSet.omega))
  have hT : T ∈ V := sep_mem_of_definable (definable_slim hσ hω) h2
  have hTi {S} : S ∈ T ↔ Slim V ZFSet.omega s S :=
    ZFSet.mem_sep.trans (and_iff_right_of_imp fun h ↦ (mem_powersetIn hωω).mpr ⟨h.mem, h.sub⟩)
  have h0 : ∅ ∈ T := hTi.mpr ⟨empty_mem V, ZFSet.empty_subset _, fun n ↦
    le_of_eq_of_le (Set.encard_eq_zero.mpr (Set.eq_empty_iff_forall_notMem.mpr
      fun _ ↦ ZFSet.notMem_empty _)) zero_le⟩
  have hT1 : HasInjectionIn V T (aleph1In V) :=
    hasInjectionIn_trans hT h2 h1 (hasInjectionIn_of_subset hT fun _ h ↦ (ZFSet.mem_sep.mp h).1)
      (hasInjectionIn_trans h2 (powersetIn_mem hω) h1
        (hasInjectionIn_powersetIn_of_hasInjectionIn hωω hω hasInjectionIn_omega_prod_omega) hCH)
  obtain ⟨φ, hφ, hφf, hφs⟩ := hasSurjectionIn_of_hasInjectionIn hT h1 h0 hT1
  obtain ⟨B, f, y, h⟩ := exists_isLevelTower hCH hπ hT (fun S hS ↦ hTi.mp hS) hφ hφf hP
  exact ⟨φ, B, f, y, h, fun S hS ↦ hφs S (hTi.mpr hS)⟩

end TopologyByExample.Forcing.LevelCoding
