/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.IndependentSplitting.Uniform
public import TopologyByExample.Forcing.RandomSouslin.Unbounded
import TopologyByExample.Forcing.CohenSymmetry.Finite
import TopologyByExample.Forcing.FanGuessing.Iteration
import TopologyByExample.Forcing.Layer008
import TopologyByExample.Forcing.OstaszewskiTrees.Reflect
import TopologyByExample.Forcing.PartitionForcing.Definability
import TopologyByExample.Forcing.PartitionPromise.Fusion
import TopologyByExample.Forcing.SouslinPair.Coherent

/-!
# Limits along two ultrafilters, and families of finite sets indexed by countable ordinals

* `EventuallyIn V U P`: for `V`-almost all `j`, the relation `P j ζ` holds for `U`-almost all `ζ`.
  When `V` is a nonprincipal ultrafilter on `ω` and `U` is a uniform ultrafilter on `ω₁`, this
  commutes with finite conjunctions and with negation.
* `exists_root`: a family of finite subsets of `ω₁`, indexed by an unbounded set of countable
  ordinals, has an unbounded subfamily with a common root, such that the parts of its members
  outside the root lie above any given countable ordinal from some point on.

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver.
-/

public section

universe u

namespace TopologyByExample.Forcing

open TransitiveModel IndependentSplitting

/-- For `V`-almost all `j` the relation `P j ζ` holds for `U`-almost all `ζ`. -/
@[expose] def EventuallyIn (V U : ZFSet.{u}) (P : ZFSet.{u} → ZFSet.{u} → Prop) : Prop :=
  ∃ Y ∈ V, ∀ j ∈ Y, ∃ Z ∈ U, ∀ ζ ∈ Z, P j ζ

namespace EventuallyIn

variable {N : Set ZFSet.{u}} [TransitiveModel N] {V U : ZFSet.{u}}
  {P Q : ZFSet.{u} → ZFSet.{u} → Prop}

/-- Weaker relations also hold eventually. -/
theorem mono (h : EventuallyIn V U P) (hPQ : ∀ j ζ, P j ζ → Q j ζ) : EventuallyIn V U Q :=
  let ⟨Y, hY, h⟩ := h
  ⟨Y, hY, fun j hj ↦ let ⟨Z, hZ, h⟩ := h j hj; ⟨Z, hZ, fun ζ hζ ↦ hPQ _ _ (h ζ hζ)⟩⟩

/-- Two relations which hold eventually hold together eventually. -/
theorem and (hV : IsUltrafilterIn N V) (hU : IsUniformUltrafilterIn N U)
    (h : EventuallyIn V U P) (h' : EventuallyIn V U Q) :
    EventuallyIn V U fun j ζ ↦ P j ζ ∧ Q j ζ := by
  obtain ⟨Y, hY, h⟩ := h
  obtain ⟨Y', hY', h'⟩ := h'
  refine ⟨_, hV.inter _ hY _ hY', fun j hj ↦ ?_⟩
  obtain ⟨hj, hj'⟩ := ZFSet.mem_inter.mp hj
  obtain ⟨Z, hZ, h⟩ := h j hj
  obtain ⟨Z', hZ', h'⟩ := h' j hj'
  exact ⟨_, hU.inter _ hZ _ hZ', fun ζ hζ ↦
    ⟨h ζ (ZFSet.mem_inter.mp hζ).1, h' ζ (ZFSet.mem_inter.mp hζ).2⟩⟩

/-- A relation which always holds, holds eventually. -/
theorem of_forall (hV : IsUltrafilterIn N V) (hU : IsUniformUltrafilterIn N U)
    (h : ∀ j ∈ ZFSet.omega, ∀ ζ ∈ aleph1In N, P j ζ) : EventuallyIn V U P := by
  have hω : ZFSet.omega ∈ V := by
    rcases hV.ultra _ omega_mem fun _ h ↦ h with h | h
    · exact h
    · obtain ⟨j, -, -, hj⟩ := hV.often _ h ∅ ZFSet.omega_zero
      exact ((ZFSet.mem_sdiff.mp hj).2 (ZFSet.mem_sdiff.mp hj).1).elim
  have hW : aleph1In N ∈ U := by
    rcases hU.ultra _ aleph1In_mem fun _ h ↦ h with h | h
    · exact h
    · obtain ⟨j, hj, -⟩ := hU.unbounded _ h ∅ (omega_subset_aleph1In ZFSet.omega_zero)
      exact ((ZFSet.mem_sdiff.mp hj).2 (ZFSet.mem_sdiff.mp hj).1).elim
  exact ⟨_, hω, fun j hj ↦ ⟨_, hW, h j hj⟩⟩

/-- Finitely many relations which hold eventually hold together eventually. -/
theorem ball {ι : Type*} (hV : IsUltrafilterIn N V) (hU : IsUniformUltrafilterIn N U)
    (F : Finset ι) {P : ι → ZFSet.{u} → ZFSet.{u} → Prop}
    (h : ∀ i ∈ F, EventuallyIn V U (P i)) : EventuallyIn V U fun j ζ ↦ ∀ i ∈ F, P i j ζ := by
  induction F using Finset.cons_induction with
  | empty => exact of_forall hV hU fun _ _ _ _ ↦ by simp
  | cons i F _ ih =>
    refine ((h i (Finset.mem_cons_self _ _)).and hV hU
      (ih fun i hi ↦ h i (Finset.mem_cons_of_mem hi))).mono fun j ζ h' i' hi' ↦ ?_
    rcases Finset.mem_cons.mp hi' with rfl | hi'
    exacts [h'.1, h'.2 i' hi']

/-- A relation which holds eventually holds for some pair above given bounds. -/
theorem exists_above (hV : IsUltrafilterIn N V) (hU : IsUniformUltrafilterIn N U)
    (h : EventuallyIn V U P) {k γ : ZFSet.{u}} (hk : k ∈ ZFSet.omega) (hγ : γ ∈ aleph1In N) :
    ∃ j ∈ ZFSet.omega, k ∈ j ∧ ∃ ζ ∈ aleph1In N, γ ∈ ζ ∧ P j ζ := by
  obtain ⟨Y, hY, h⟩ := h
  obtain ⟨j, hj, hkj, hjY⟩ := hV.often Y hY k hk
  obtain ⟨Z, hZ, h⟩ := h j hjY
  obtain ⟨ζ, hζ, hγζ⟩ := hU.unbounded Z hZ γ hγ
  exact ⟨j, hj, hkj, ζ, hU.subset Z hZ hζ, hγζ, h ζ hζ⟩

/-- A definable relation or its negation holds eventually. -/
theorem or_not (hV : IsUltrafilterIn N V) (hU : IsUniformUltrafilterIn N U)
    (hP : Definable2 N P) : EventuallyIn V U P ∨ EventuallyIn V U fun j ζ ↦ ¬P j ζ := by
  have hVN := hV.mem
  have hUN := hU.mem
  have hw := omega_mem (M := N)
  have h1 := aleph1In_mem (M := N)
  have hA : ZFSet.sep (fun j ↦ ∃ Z ∈ U, ∀ ζ ∈ Z, P j ζ) ZFSet.omega ∈ N :=
    sep_mem_of_definable (by zfdef [hP]) hw
  rcases hV.ultra _ hA ZFSet.sep_subset with h | h
  · exact .inl ⟨_, h, fun j hj ↦ (ZFSet.mem_sep.mp hj).2⟩
  refine .inr ⟨_, h, fun j hj ↦ ?_⟩
  obtain ⟨hj, hn⟩ := ZFSet.mem_sdiff.mp hj
  have hjN := trans hw hj
  have hB : ZFSet.sep (fun ζ ↦ P j ζ) (aleph1In N) ∈ N :=
    sep_mem_of_definable (by zfdef [hP]) h1
  rcases hU.ultra _ hB ZFSet.sep_subset with h | h
  · exact (hn (ZFSet.mem_sep.mpr ⟨hj, _, h, fun ζ hζ ↦ (ZFSet.mem_sep.mp hζ).2⟩)).elim
  · refine ⟨_, h, fun ζ hζ hP ↦ ?_⟩
    obtain ⟨h2, h3⟩ := ZFSet.mem_sdiff.mp hζ
    exact h3 (ZFSet.mem_sep.mpr ⟨h2, hP⟩)

end EventuallyIn

variable {N : Set ZFSet.{u}} [TransitiveModel N]

/-- **A root for an indexed family.** Let `g` assign to each index in an unbounded set `A` of
countable ordinals a finite set of countable ordinals. Then there are an unbounded set `B ⊆ A` and
a set `r` contained in all sets with index in `B`, such that for each countable ordinal `γ`, all
sets with sufficiently large index in `B` have only elements above `γ` outside `r`. -/
theorem exists_root {A g : ZFSet.{u}} (hA : A ∈ N) (hAW : A ⊆ aleph1In N)
    (hu : IsCofinalAleph1In N A) (hg : g ∈ N)
    (hgs : ∀ ξ ∈ A, ∃ s ∈ N, ZFSet.pair ξ s ∈ g ∧ s ⊆ aleph1In N ∧ {x | x ∈ s}.Finite)
    (hgu : ∀ ξ s t, ZFSet.pair ξ s ∈ g → ZFSet.pair ξ t ∈ g → s = t) :
    ∃ B ∈ N, B ⊆ A ∧ IsCofinalAleph1In N B ∧ ∃ r ∈ N,
      (∀ ξ ∈ B, ∀ s, ZFSet.pair ξ s ∈ g → r ⊆ s) ∧
      ∀ γ ∈ aleph1In N, ∃ δ ∈ aleph1In N, ∀ ξ ∈ B, δ ∈ ξ → ∀ s, ZFSet.pair ξ s ∈ g →
        ∀ α ∈ s, α ∉ r → γ ∈ α := by
  classical
  have h1 := aleph1In_mem (M := N)
  have hPW := powersetIn_mem h1
  have hX := powersetIn_mem (union_mem h1 (prod_mem h1 h1))
  have hno {α x y : ZFSet.{u}} (hα : α ∈ aleph1In N) : α ≠ ZFSet.pair x y := by
    rintro rfl
    exact Capturing.pair_notMem_ordinal isOrdinal_aleph1In hα
  -- the finite set with its index added
  let D (ξ d : ZFSet.{u}) : Prop := ∃ s ∈ powersetIn N (aleph1In N), ZFSet.pair ξ s ∈ g ∧
    ∀ x ∈ aleph1In N ∪ ZFSet.prod (aleph1In N) (aleph1In N), x ∈ d ↔ x ∈ s ∨ x = ZFSet.pair ξ ξ
  let F := ZFSet.sep (fun d ↦ ∃ ξ ∈ A, D ξ d)
    (powersetIn N (aleph1In N ∪ ZFSet.prod (aleph1In N) (aleph1In N)))
  have hWX := union_mem h1 (prod_mem h1 h1)
  have hDd : Definable2 N D := by
    unfold D
    generalize aleph1In N ∪ ZFSet.prod (aleph1In N) (aleph1In N) = X at *
    generalize powersetIn N (aleph1In N) = PW at *
    zfdef
  have hF : F ∈ N := sep_mem_of_definable (by zfdef [hDd]) hX
  have hmem {ξ d s : ZFSet.{u}} (hξ : ξ ∈ A) (hd : d ∈ F) (h : D ξ d)
      (hs : ZFSet.pair ξ s ∈ g) : s ⊆ aleph1In N ∧ ∀ x, x ∈ d ↔ x ∈ s ∨ x = ZFSet.pair ξ ξ := by
    obtain ⟨s', hs', hgs', hx⟩ := h
    obtain rfl := hgu _ _ _ hs hgs'
    have hs' := ((mem_powersetIn h1).mp hs').2
    have hdX := ((mem_powersetIn hWX).mp (ZFSet.mem_sep.mp hd).1).2
    refine ⟨hs', fun x ↦ ⟨fun h ↦ (hx x (hdX h)).mp h,
      fun h ↦ (hx x (ZFSet.mem_union.mpr ?_)).mpr h⟩⟩
    rcases h with h | rfl
    exacts [.inl (hs' h), .inr (ZFSet.pair_mem_prod.mpr ⟨hAW hξ, hAW hξ⟩)]
  have hinj {ξ η d : ZFSet.{u}} (hξ : ξ ∈ A) (hη : η ∈ A) (hd : d ∈ F) (h : D ξ d)
      (h' : D η d) : ξ = η := by
    obtain ⟨s, -, hs, -⟩ := id h
    obtain ⟨t, -, ht, -⟩ := id h'
    obtain ⟨-, h2⟩ := hmem hξ hd h hs
    obtain ⟨h3, h4⟩ := hmem hη hd h' ht
    rcases (h4 _).mp ((h2 _).mpr (.inr rfl)) with h5 | h5
    exacts [(hno (h3 h5) rfl).elim, (ZFSet.pair_inj.mp h5).1]
  have hex {ξ : ZFSet.{u}} (hξ : ξ ∈ A) : ∃ d ∈ F, D ξ d := by
    obtain ⟨s, hs, hξs, hsW, -⟩ := hgs ξ hξ
    have hξN := trans hA hξ
    have hd : s ∪ {ZFSet.pair ξ ξ} ∈ N := union_mem hs (singleton_mem (pair_mem hξN hξN))
    have h : D ξ (s ∪ {ZFSet.pair ξ ξ}) :=
      ⟨s, (mem_powersetIn h1).mpr ⟨hs, hsW⟩, hξs, fun x _ ↦ by simp⟩
    refine ⟨_, ZFSet.mem_sep.mpr ⟨(mem_powersetIn hWX).mpr ⟨hd, fun x hx ↦ ?_⟩, ξ, hξ, h⟩, h⟩
    rcases ZFSet.mem_union.mp hx with hx | hx
    · exact ZFSet.mem_union.mpr (.inl (hsW hx))
    · obtain rfl := ZFSet.mem_singleton.mp hx
      exact ZFSet.mem_union.mpr (.inr (ZFSet.pair_mem_prod.mpr ⟨hAW hξ, hAW hξ⟩))
  have hFu : ¬IsCountableIn N F := fun hc ↦ SubOstaszewski.not_isCountableIn_of_unbounded hA
    hAW hu (SouslinPair.countable_of_relation hA hF hc hDd
      (fun ξ hξ ↦ hex hξ) fun ξ hξ η hη d hd h h' ↦ hinj hξ hη hd h h')
  obtain ⟨C, hC, hCF, hCu, r, hr, hΔ⟩ := delta_system_lemma hF hFu fun d hd ↦ by
    refine PartitionPromise.isFiniteIn_of_finite (trans hF hd) ?_
    obtain ⟨-, ξ, hξ, h⟩ := ZFSet.mem_sep.mp hd
    obtain ⟨s, -, hξs, -, hfin⟩ := hgs ξ hξ
    exact (hfin.union (Set.finite_singleton (ZFSet.pair ξ ξ))).subset fun x hx ↦
      ((hmem hξ hd h hξs).2 x).mp hx
  let B := ZFSet.sep (fun ξ ↦ ∃ d ∈ C, D ξ d) A
  have hB : B ∈ N := sep_mem_of_definable (by zfdef [hDd]) hA
  have hBA : B ⊆ A := ZFSet.sep_subset
  have hBu : ¬IsCountableIn N B := fun hc ↦ hCu <|
    SouslinPair.countable_of_relation hC hB hc (R := fun d ξ ↦ D ξ d) (by zfdef [hDd])
      (fun d hd ↦ by
        obtain ⟨-, ξ, hξ, h⟩ := ZFSet.mem_sep.mp (hCF hd)
        exact ⟨ξ, ZFSet.mem_sep.mpr ⟨hξ, d, hd, h⟩, h⟩) fun d hd d' hd' ξ hξ h h' ↦ by
        obtain ⟨s, -, hs, -⟩ := id h
        have h2 := (hmem (hBA hξ) (hCF hd) h hs).2
        have h3 := (hmem (hBA hξ) (hCF hd') h' hs).2
        exact ZFSet.ext fun x ↦ (h2 x).trans (h3 x).symm
  have hBc : IsCofinalAleph1In N B := by
    intro γ hγ
    by_contra hno
    push Not at hno
    refine hBu (isCountableIn_of_subset hB (trans h1 (isLimitOrdinal_aleph1In.2.2 γ hγ))
      (fun ξ hξ ↦ ?_) (isCountableIn_of_mem_aleph1In (isLimitOrdinal_aleph1In.2.2 γ hγ)))
    rcases (isOrdinal_aleph1In.mem (hAW (hBA hξ))).mem_trichotomous (isOrdinal_aleph1In.mem hγ)
      with h | h | h
    exacts [ZFSet.mem_insert_of_mem _ h, h ▸ ZFSet.mem_insert _ _, (hno ξ hξ h).elim]
  -- the root contains no pair
  have hroot {ξ s d : ZFSet.{u}} (hξ : ξ ∈ B) (hs : ZFSet.pair ξ s ∈ g) (hd : d ∈ C)
      (h : D ξ d) : r ⊆ s := by
    intro x hx
    obtain ⟨η, hη, hξη⟩ := hBc ξ (hAW (hBA hξ))
    obtain ⟨hηA, d', hd', h'⟩ := ZFSet.mem_sep.mp hη
    have hne : d ≠ d' := by
      rintro rfl
      obtain rfl := hinj (hBA hξ) hηA (hCF hd) h h'
      exact ZFSet.mem_irrefl _ hξη
    obtain ⟨h2, h3⟩ := ZFSet.mem_inter.mp ((hΔ d hd d' hd' hne).symm ▸ hx)
    rcases ((hmem (hBA hξ) (hCF hd) h hs).2 x).mp h2 with h4 | rfl
    · exact h4
    obtain ⟨t, -, ht, -⟩ := id h'
    obtain ⟨h5, h6⟩ := hmem hηA (hCF hd') h' ht
    rcases (h6 _).mp h3 with h7 | h7
    · exact (hno (h5 h7) rfl).elim
    · exact (ZFSet.mem_irrefl _ ((ZFSet.pair_inj.mp h7).1 ▸ hξη)).elim
  refine ⟨B, hB, hBA, hBc, r, hr, fun ξ hξ s hs ↦ ?_, fun γ hγ ↦ ?_⟩
  · obtain ⟨-, d, hd, h⟩ := ZFSet.mem_sep.mp hξ
    exact hroot hξ hs hd h
  -- an ordinal outside the root belongs to at most one of the sets
  have hγ' := isLimitOrdinal_aleph1In.2.2 γ hγ
  have hγN := trans h1 hγ
  have hgN {ξ s : ZFSet.{u}} (hξ : ξ ∈ A) (hs : ZFSet.pair ξ s ∈ g) :
      s ∈ powersetIn N (aleph1In N) := by
    obtain ⟨t, ht, hξt, htW, -⟩ := hgs ξ hξ
    exact hgu _ _ _ hs hξt ▸ (mem_powersetIn h1).mpr ⟨ht, htW⟩
  let L := ZFSet.sep (fun ξ ↦ ∃ s ∈ powersetIn N (aleph1In N), ZFSet.pair ξ s ∈ g ∧
    ∃ α ∈ insert γ γ, α ∈ s ∧ α ∉ r) B
  have hγs := trans h1 hγ'
  have hL : L ∈ N := by
    refine sep_mem_of_definable ?_ hB
    generalize powersetIn N (aleph1In N) = PW at *
    generalize insert γ γ = γ' at *
    zfdef
  have hLc : IsCountableIn N L := by
    refine SouslinPair.countable_of_relation hL hγs (isCountableIn_of_mem_aleph1In hγ')
      (R := fun ξ α ↦ ∃ s ∈ powersetIn N (aleph1In N), ZFSet.pair ξ s ∈ g ∧ α ∈ s ∧ α ∉ r) ?_
      (fun ξ hξ ↦ ?_) fun ξ hξ η hη α _ h h' ↦ ?_
    · generalize powersetIn N (aleph1In N) = PW at *
      zfdef
    · obtain ⟨-, s, hs, h2, α, hα, h3⟩ := ZFSet.mem_sep.mp hξ
      exact ⟨α, hα, s, hs, h2, h3⟩
    obtain ⟨s, -, hs, hαs, hαr⟩ := h
    obtain ⟨t, -, ht, hαt, -⟩ := h'
    obtain ⟨hξA, d, hd, h⟩ := ZFSet.mem_sep.mp (ZFSet.mem_sep.mp hξ).1
    obtain ⟨hηA, d', hd', h'⟩ := ZFSet.mem_sep.mp (ZFSet.mem_sep.mp hη).1
    have h2 := ((hmem hξA (hCF hd) h hs).2 α).mpr (.inl hαs)
    have h3 := ((hmem hηA (hCF hd') h' ht).2 α).mpr (.inl hαt)
    by_cases hdd : d = d'
    · subst hdd
      exact hinj hξA hηA (hCF hd) h h'
    · exact (hαr (hΔ d hd d' hd' hdd ▸ ZFSet.mem_inter.mpr ⟨h2, h3⟩)).elim
  obtain ⟨δ, hδ, hb⟩ := exists_bound_of_isCountableIn_aleph1 hL
    (fun ξ hξ ↦ hAW (hBA (ZFSet.mem_sep.mp hξ).1)) hLc
  refine ⟨δ, hδ, fun ξ hξ hδξ s hs α hα hαr ↦ ?_⟩
  by_contra hγα
  have hsW := ((mem_powersetIn h1).mp (hgN (hBA hξ) hs)).2
  refine ZFSet.mem_asymm hδξ (hb ξ (ZFSet.mem_sep.mpr ⟨hξ, s, hgN (hBA hξ) hs, hs, α, ?_, hα,
    hαr⟩))
  rcases (isOrdinal_aleph1In.mem (hsW hα)).mem_trichotomous (isOrdinal_aleph1In.mem hγ)
    with h | h | h
  exacts [ZFSet.mem_insert_of_mem _ h, h ▸ ZFSet.mem_insert _ _, (hγα h).elim]

end TopologyByExample.Forcing
