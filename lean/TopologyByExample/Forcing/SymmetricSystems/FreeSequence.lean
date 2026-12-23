/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.SymmetricSystems.Levels
public import TopologyByExample.Forcing.SymmetricSystems.FarData
import TopologyByExample.Forcing.PartitionForcing.Definability
import TopologyByExample.Forcing.TreeIteration.SouslinDistributive

/-!
# The forcing with symmetric systems adds a free sequence

* `Points.exists_pair`: finitely many neighbourhoods and members of the generic filter give one
  pair of far sets.
* `Points.hasFreeSequenceOver`: if the data are the ones of `Points.exists_data`, then the forcing
  with symmetric systems adds a free sequence.
* `hasFreeSequenceOver_infPoset`: free sequences over the extension by the poset of infinite sets
  modulo finite sets are free sequences over the model.
* `exists_sys_of_far`: for a splitting relation of being far, which has no free sequence in the
  extensions by the branches of a Souslin tree, there is a forcing with symmetric systems in the
  extension by the poset of infinite sets modulo finite sets, which has the properness isomorphism
  condition, keeps the Souslin tree and adds a free sequence.

We choose levels `d ξ`, for `ξ < ω₁`, in increasing order. The point of the level `d (η + 1)` is in
the neighbourhoods which belong to `d ξ` for `ξ > η`, and it contains the members of the generic
filter which belong to `d ξ` for `ξ ≤ η`.

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver.
-/

public section

universe u

namespace TopologyByExample.SymmetricSystems

open Forcing TransitiveModel ProperIteration

namespace Points

variable {V : Set ZFSet.{u}} [TransitiveModel V] (Q : Points V) {X B i j : ZFSet.{u}}

local notation "𝒫ω" => powersetIn V ZFSet.omega

/-- A point which is off a set contains the complement of the set. -/
theorem compl_mem_of_off (hi : i ∈ aleph1In V) (hX : X ∈ 𝒫ω) (h : Q.Off X i) :
    ZFSet.omega \ X ∈ apply Q.k i := by
  obtain ⟨C, hC, h⟩ := h
  have hC' := Q.pow_of_mem hi hC
  have hc := (mem_powersetIn omega_mem).mp (compl_pow hX)
  exact (Q.k_ultra i hi).upward C hC _ hc.1 hc.2 fun n hn ↦ ZFSet.mem_sdiff.mpr
    ⟨((mem_powersetIn omega_mem).mp hC').2 hn, fun hn' ↦ Q.far.2.1 X hX C hC' h n hn' hn⟩

/-- Finitely many neighbourhoods and members of the generic filter give one pair of far sets. -/
theorem exists_pair (hX : ZFSet.IsFunc (aleph1In V) 𝒫ω X)
    (hB : ZFSet.IsFunc (aleph1In V) (infs V) B)
    (hR : ∀ j ∈ aleph1In V, ZFSet.pair (ZFSet.omega \ apply X j) (apply B j) ∈ Q.R)
    {s : Set ZFSet.{u}} (hs : s.Finite) (hne : s.Nonempty) (hs1 : ∀ x ∈ s, x ∈ aleph1In V) :
    ∃ A ∈ 𝒫ω, ∃ C ∈ 𝒫ω, ZFSet.pair A C ∈ Q.R ∧ ∀ i ∈ aleph1In V,
      ((∃ x ∈ s, Q.Off (apply X x) i) → A ∈ apply Q.k i) ∧
        ((∀ x ∈ s, apply B x ∈ apply Q.k i) → C ∈ apply Q.k i) := by
  have hA' {x} (hx : x ∈ aleph1In V) := compl_pow (apply_mem_codomain hX hx)
  have hC' {x} (hx : x ∈ aleph1In V) := infs_sub (apply_mem_codomain hB hx)
  induction s, hs using Set.Finite.induction_on with
  | empty => exact (Set.not_nonempty_empty hne).elim
  | @insert a s _ _ ih =>
    have ha := hs1 a (.inl rfl)
    by_cases h : s.Nonempty
    swap
    · refine ⟨_, hA' ha, _, hC' ha, hR a ha, fun i hi ↦ ⟨?_, fun h ↦ h a (.inl rfl)⟩⟩
      rintro ⟨x, rfl | hx, hxi⟩
      exacts [Q.compl_mem_of_off hi (apply_mem_codomain hX ha) hxi, (h ⟨x, hx⟩).elim]
    obtain ⟨A, hA, C, hC, hAC, h⟩ := ih h fun x hx ↦ hs1 x (.inr hx)
    have hI := inter_pow hC (hC' ha)
    refine ⟨_, union_pow hA (hA' ha), _, hI, Q.union hA (hA' ha) hI
      (Q.mono_right hI hC hA (fun _ h ↦ (ZFSet.mem_inter.mp h).1) hAC)
      (Q.mono_right hI (hC' ha) (hA' ha) (fun _ h ↦ (ZFSet.mem_inter.mp h).2) (hR a ha)),
      fun i hi ↦ ⟨?_, fun h' ↦ (Q.k_ultra i hi).inter _
        ((h i hi).2 fun x hx ↦ h' x (.inr hx)) _ (h' a (.inl rfl))⟩⟩
    have hU := (mem_powersetIn omega_mem).mp (union_pow hA (hA' ha))
    rintro ⟨x, rfl | hx, hxi⟩
    · exact (Q.k_ultra i hi).upward _ (Q.compl_mem_of_off hi (apply_mem_codomain hX ha) hxi) _
        hU.1 hU.2 fun _ h ↦ ZFSet.mem_union.mpr (.inr h)
    · exact (Q.k_ultra i hi).upward _ ((h i hi).1 ⟨x, hx, hxi⟩) _
        hU.1 hU.2 fun _ h ↦ ZFSet.mem_union.mpr (.inl h)

end Points

variable {M : CTM.{u}}

/-- There is an increasing sequence of levels of length `ω₁`. -/
theorem exists_increasing_levels {N : CTM.{u}} {E : Sys N.carrier} {G : Set ZFSet.{u}}
    (hG : IsGeneric (symPoset E) G) : ∃ d ∈ (N.extend _ hG).carrier,
      ZFSet.IsFunc (aleph1In N.carrier) (aleph1In N.carrier) d ∧
      (∀ ξ ∈ aleph1In N.carrier, ∃ i, IsLevel E G (apply d ξ) i) ∧
      ∀ η ∈ aleph1In N.carrier, ∀ ξ ∈ η, apply d ξ ∈ apply d η := by
  have h1 := symPoset_aleph1In_eq hG
  obtain ⟨L, hL, hLi⟩ := exists_levels hG
  have hω₁ := aleph1In_mem (M := (N.extend _ hG).carrier)
  rw [← h1]
  let I := ZFSet.sep (fun α ↦ ∃ i ∈ aleph1In (N.extend _ hG).carrier, ZFSet.pair α i ∈ L)
    (aleph1In (N.extend _ hG).carrier)
  have hI : I ∈ (N.extend _ hG).carrier := sep_mem_of_definable (by zfdef) hω₁
  have hIi {α : ZFSet.{u}} : α ∈ I ↔ ∃ i, IsLevel E G α i :=
    ZFSet.mem_sep.trans ⟨fun ⟨_, i, _, h⟩ ↦ ⟨i, (hLi _ _).mp h⟩,
      fun ⟨i, h⟩ ↦ ⟨h1 ▸ h.level_mem, i, h1 ▸ h.point_mem, (hLi _ _).mpr h⟩⟩
  have hI1 : I ⊆ aleph1In (N.extend _ hG).carrier := ZFSet.sep_subset
  let R := ZFSet.sep (fun z ↦ ∃ α ∈ I, ∃ β ∈ I, z = ZFSet.pair α β ∧ α ∈ β) (ZFSet.prod I I)
  have hR : R ∈ (N.extend _ hG).carrier := sep_mem_of_definable (by zfdef) (prod_mem hI hI)
  have hRi {α β : ZFSet.{u}} : ZFSet.pair α β ∈ R ↔ (α ∈ I ∧ β ∈ I) ∧ α ∈ β := by
    refine ZFSet.mem_sep.trans ⟨?_, fun ⟨h, h'⟩ ↦ ⟨ZFSet.pair_mem_prod.mpr h, α, h.1, β, h.2,
      rfl, h'⟩⟩
    rintro ⟨-, α, hα, β, hβ, he, h⟩
    obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp he
    exact ⟨⟨hα, hβ⟩, h⟩
  obtain ⟨d, hd, hdf, h⟩ := exists_chain hI hR fun α hα g hg hgf _ ↦ by
    obtain ⟨β, hβ, h⟩ := exists_countable_bound (trans hω₁ hα) (isCountableIn_of_mem_aleph1In hα)
      (R := fun ξ γ ↦ ZFSet.pair ξ γ ∈ g) (by zfdef) fun ξ hξ ↦
        ⟨_, hI1 (apply_mem_codomain hgf hξ), pair_apply_mem (isFunction_of_isFunc hgf)
          ((dom_eq_of_isFunc hgf).symm ▸ hξ)⟩
    obtain ⟨y, i, hy, hβy⟩ := exists_level hG (h1 ▸ hβ)
    refine ⟨y, hIi.mpr ⟨i, hy⟩, fun ξ hξ ↦ hRi.mpr ⟨⟨apply_mem_codomain hgf hξ,
      hIi.mpr ⟨i, hy⟩⟩, ?_⟩⟩
    obtain ⟨γ, hγ, h⟩ := h ξ hξ
    rw [apply_eq_of_mem (isFunction_of_isFunc hgf) h]
    exact (isOrdinal_aleph1In.mem hy.level_mem).isTransitive _ hβy hγ
  refine ⟨d, hd, ⟨fun z hz ↦ ?_, hdf.2⟩, fun ξ hξ ↦ hIi.mp (apply_mem_codomain hdf hξ),
    fun η hη ξ hξ ↦ (hRi.mp (h η hη ξ hξ)).2⟩
  obtain ⟨a, ha, b, hb, rfl⟩ := ZFSet.mem_prod.mp (hdf.1 hz)
  exact ZFSet.pair_mem_prod.mpr ⟨ha, hI1 hb⟩

variable {M : CTM.{u}}

/-- **The forcing with symmetric systems adds a free sequence.** -/
theorem Points.hasFreeSequenceOver (Q : Points M.carrier) {N : CTM.{u}}
    (hMN : M.carrier ⊆ N.carrier) (h1 : aleph1In N.carrier = aleph1In M.carrier)
    {E : Sys N.carrier} {X B : ZFSet.{u}}
    (hX : ZFSet.IsFunc (aleph1In M.carrier) (powersetIn M.carrier ZFSet.omega) X)
    (hB : ZFSet.IsFunc (aleph1In M.carrier) (infs M.carrier) B)
    (hR : ∀ j ∈ aleph1In M.carrier, ZFSet.pair (ZFSet.omega \ apply X j) (apply B j) ∈ Q.R)
    (hinn : ∀ i j, ZFSet.pair i j ∈ E.inn → Q.Off (apply X j) i)
    (hok : ∀ α i, ZFSet.pair α i ∈ E.ok → ∀ j ∈ α, apply B j ∈ apply Q.k i)
    {G : Set ZFSet.{u}} (hG : IsGeneric (symPoset E) G) :
    HasFreeSequenceOver M.carrier (N.extend _ hG).carrier Q.R := by
  have hsub : M.carrier ⊆ (N.extend _ hG).carrier :=
    hMN.trans (subset_genericExtension _ hG.one_mem)
  obtain ⟨L, hL, hLi⟩ := exists_levels hG
  obtain ⟨d, hd, hdf, hdl, hdi⟩ := exists_increasing_levels hG
  rw [h1] at hdf hdl hdi
  have hω₁ := hsub (aleph1In_mem (M := M.carrier))
  have hP := hsub (powersetIn_mem (omega_mem (M := M.carrier)))
  have hRM := hsub Q.R_mem
  have hk := hsub Q.tab_mem
  have hdp {ξ : ZFSet.{u}} (hξ : ξ ∈ aleph1In M.carrier) : ZFSet.pair ξ (apply d ξ) ∈ d :=
    pair_apply_mem (isFunction_of_isFunc hdf) ((dom_eq_of_isFunc hdf).symm ▸ hξ)
  -- the pairs of sets for a level
  let P (δ A C : ZFSet.{u}) := ZFSet.pair A C ∈ Q.R ∧ ∀ α ∈ aleph1In M.carrier,
    ∀ i ∈ aleph1In M.carrier, ZFSet.pair α i ∈ L →
      (α ⊆ δ → ZFSet.pair i A ∈ Q.tab) ∧ (δ ∈ α → ZFSet.pair i C ∈ Q.tab)
  have hex (ξ) (hξ : ξ ∈ aleph1In M.carrier) : ∃ A ∈ powersetIn M.carrier ZFSet.omega,
      ∃ C ∈ powersetIn M.carrier ZFSet.omega, ∃ δ ∈ aleph1In M.carrier,
        ZFSet.pair ξ δ ∈ d ∧ P δ A C := by
    obtain ⟨j, hj⟩ := hdl ξ hξ
    obtain ⟨s, hs, hne, hs1, h⟩ := hj.exists_finite hG
    obtain ⟨A, hA, C, hC, hAC, h'⟩ := Q.exists_pair hX hB hR hs hne (h1 ▸ hs1)
    refine ⟨A, hA, C, hC, _, apply_mem_codomain hdf hξ, hdp hξ, hAC, fun α _ i hi hαi ↦ ?_⟩
    have hl := (hLi _ _).mp hαi
    refine ⟨fun hα ↦ Q.mem_tab.mpr ⟨hi, (h' i hi).1 ?_⟩,
      fun hα ↦ Q.mem_tab.mpr ⟨hi, (h' i hi).2 fun x hx ↦ hok _ _ hl.ok x ((h α i hl).2 hα x hx)⟩⟩
    obtain ⟨x, hx, hix⟩ := (h α i hl).1 hα
    exact ⟨x, hx, hinn _ _ hix⟩
  obtain ⟨a, ha, haf, has⟩ := exists_selector_of_definable hω₁ hP (P := fun ξ A ↦
    ∃ C ∈ powersetIn M.carrier ZFSet.omega, ∃ δ ∈ aleph1In M.carrier, ZFSet.pair ξ δ ∈ d ∧ P δ A C)
      (by zfdef) hex
  have hap {ξ : ZFSet.{u}} (hξ : ξ ∈ aleph1In M.carrier) : ZFSet.pair ξ (apply a ξ) ∈ a :=
    pair_apply_mem (isFunction_of_isFunc haf) ((dom_eq_of_isFunc haf).symm ▸ hξ)
  obtain ⟨c, hc, hcf, hcs⟩ := exists_selector_of_definable hω₁ hP (P := fun ξ C ↦
    ∃ A ∈ powersetIn M.carrier ZFSet.omega, ZFSet.pair ξ A ∈ a ∧
      ∃ δ ∈ aleph1In M.carrier, ZFSet.pair ξ δ ∈ d ∧ P δ A C) (by zfdef) fun ξ hξ ↦
        let ⟨C, hC, h⟩ := has ξ hξ
        ⟨C, hC, _, apply_mem_codomain haf hξ, hap hξ, h⟩
  have hfin (ξ) (hξ : ξ ∈ aleph1In M.carrier) : P (apply d ξ) (apply a ξ) (apply c ξ) := by
    obtain ⟨A, -, hA, δ, -, hδ, h⟩ := hcs ξ hξ
    rwa [apply_eq_of_mem (isFunction_of_isFunc haf) hA,
      apply_eq_of_mem (isFunction_of_isFunc hdf) hδ]
  refine ⟨a, ha, c, hc, Q.isFreeSequenceOn haf hcf (fun ξ hξ ↦ (hfin ξ hξ).1) fun η hη ↦ ?_⟩
  have hη' := isLimitOrdinal_aleph1In.2.2 η hη
  obtain ⟨i, hi⟩ := hdl _ hη'
  have hi1 : i ∈ aleph1In M.carrier := h1 ▸ hi.point_mem
  have hdη := apply_mem_codomain hdf hη'
  have ho {ξ : ZFSet.{u}} (hξ : ξ ∈ aleph1In M.carrier) := isOrdinal_aleph1In.mem hξ
  refine ⟨i, hi1, fun ξ hξ ↦ ?_⟩
  obtain ⟨-, h⟩ := hfin ξ hξ
  obtain ⟨h, h'⟩ := h _ hdη i hi1 ((hLi _ _).mpr hi)
  refine ⟨fun hs ↦ (Q.mem_tab.mp (h' (hdi _ hη' ξ (ZFSet.mem_insert_iff.mpr ?_)))).2,
    fun hs ↦ (Q.mem_tab.mp (h ?_)).2⟩
  · rcases (ho hξ).mem_trichotomous (ho hη) with h | h | h
    exacts [.inr h, .inl h, (ZFSet.mem_irrefl _ (hs h)).elim]
  · rcases (ho hη').mem_trichotomous (ho hξ) with h | h | h
    · exact (ho (apply_mem_codomain hdf hξ)).isTransitive _ (hdi _ hξ _ h)
    · exact h ▸ subset_rfl
    · rcases ZFSet.mem_insert_iff.mp h with rfl | h
      exacts [(ZFSet.mem_irrefl _ hs).elim, (ZFSet.mem_asymm h hs).elim]

/-- The poset of infinite sets modulo finite sets adds no sets of natural numbers and keeps `ℵ₁`.
Hence free sequences over the extension are free sequences over the model. -/
theorem hasFreeSequenceOver_infPoset {U : Set ZFSet.{u}} (hU : IsGeneric (infPoset M.carrier) U)
    {L : Set ZFSet.{u}} {R : ZFSet.{u}} : HasFreeSequenceOver (M.extend _ hU).carrier L R ↔
      HasFreeSequenceOver M.carrier L R := by
  unfold HasFreeSequenceOver
  rw [countablyClosed_aleph1In_eq M _ infPoset_isCountablyClosed hU,
    countablyClosed_powersetIn_omega_eq M _ infPoset_isCountablyClosed hU]

/-- **The forcing for a relation of being far.** Let `R` be a splitting relation of being far in a
model of the continuum hypothesis, and let `T` be a Souslin tree none of whose branches adds a free
sequence for `R`. In the extension by the poset of infinite sets modulo finite sets there is a
forcing with symmetric systems which has the properness isomorphism condition, keeps the Souslin
tree and adds a free sequence for `R`. -/
theorem exists_sys_of_far (hCH : CHIn M.carrier) {R T : ZFSet.{u}} (hRM : R ∈ M.carrier)
    (hf : IsFarOn ZFSet.omega (powersetIn M.carrier ZFSet.omega) R)
    (hs : IsSplittingFarOn ZFSet.omega (powersetIn M.carrier ZFSet.omega) R)
    (hTM : T ∈ M.carrier) (hT : IsBinarySouslinTreeIn M.carrier T)
    (hno : ∀ b (hb : IsGeneric (b3SouslinTreePoset T hTM hT) b),
      ¬ HasFreeSequenceOver M.carrier (M.extend _ hb).carrier R)
    {U : Set ZFSet.{u}} (hU : IsGeneric (infPoset M.carrier) U) :
    ∃ E : Sys (M.extend _ hU).carrier, IsPicIn (M.extend _ hU).carrier (symPoset E) ∧
      ∀ G (hG : IsGeneric (symPoset E) G),
        IsBinarySouslinTreeIn ((M.extend _ hU).extend _ hG).carrier T ∧
          HasFreeSequenceOver M.carrier ((M.extend _ hU).extend _ hG).carrier R := by
  obtain ⟨Q, rfl⟩ := exists_points hCH hRM hf hs
  have hsub : M.carrier ⊆ (M.extend _ hU).carrier := subset_genericExtension _ hU.one_mem
  have hT' := countablyClosed_preserves_souslin_tree M _ infPoset_isCountablyClosed hU hTM hT
  obtain ⟨D, hS, X, -, B, -, hX, hB, hR, hinn, hok⟩ :=
    Q.exists_data hTM hT hU hno (hsub hTM) hT'
  obtain ⟨E, rfl⟩ := D.exists_sys
  exact ⟨E, isPicIn_symPoset E, fun G hG ↦ ⟨symPoset_keeps_souslin (hsub hTM) hT' hS hG,
    Q.hasFreeSequenceOver hsub (countablyClosed_aleph1In_eq M _ infPoset_isCountablyClosed hU)
      hX hB hR hinn hok hG⟩⟩

end TopologyByExample.SymmetricSystems
