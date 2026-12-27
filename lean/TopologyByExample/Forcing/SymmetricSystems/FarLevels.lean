/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.PartitionForcing.Definability
public import TopologyByExample.Forcing.SequentialModels.FreeTransfer
public import TopologyByExample.Forcing.SymmetricSystems.Far
import TopologyByExample.Forcing.SymmetricSystems.Decide

/-!
# Free sequences from neighbourhoods and levels

Let `R` be a splitting relation of being far with a family of points in a model, and let `U` be a
generic filter for the poset of infinite sets modulo finite sets.

* `FarFamily.exists_nbhds`: in the extension by `U` there are neighbourhoods of all points which are
  far from members of `U`.
* `exists_sequences_of_levels`: sequences of pairs of sets from a set of levels.
* `FarFamily.hasFreeSequenceOver`: suppose that in a larger model there is a set of pairs of a
  countable ordinal, called a level, and a point. If the levels are unbounded, and for each level
  finitely many of the neighbourhoods cover the points of the smaller levels, while the points of
  the larger levels contain the corresponding members of `U`, then `R` has a free sequence.

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver.
-/

public section

universe u

namespace TopologyByExample.SymmetricSystems

open Forcing TransitiveModel

variable {M : CTM.{u}} {V K : Set ZFSet.{u}} [TransitiveModel V] [TransitiveModel K]

/-- **Neighbourhoods.** In the extension there are functions `X` and `B` such that the point `j` is
off the set `X j`, whose complement is far from the member `B j` of the generic filter. -/
theorem FarFamily.exists_nbhds (Q : FarFamily M.carrier) {U : Set ZFSet.{u}}
    (hU : IsGeneric (infPoset M.carrier) U) : ∃ X ∈ (M.extend _ hU).carrier,
      ∃ B ∈ (M.extend _ hU).carrier, ZFSet.IsFunc Q.Pt (powersetIn M.carrier ZFSet.omega) X ∧
      ZFSet.IsFunc Q.Pt (infs M.carrier) B ∧
        ∀ j ∈ Q.Pt, Q.Off (apply X j) j ∧ apply B j ∈ U ∧
          ZFSet.pair (ZFSet.omega \ apply X j) (apply B j) ∈ Q.R := by
  let N := (M.extend _ hU).carrier
  have hsub : M.carrier ⊆ N := subset_genericExtension _ hU.one_mem
  have h1 := Q.Pt_mem
  have hω := omega_mem (M := M.carrier)
  have hi := infs_mem (V := M.carrier)
  have hP := powersetIn_mem hω
  have hR := Q.R_mem
  have hW := Q.offTab_mem
  obtain ⟨H, hHN, hH⟩ : ∃ H ∈ N, ∀ t, t ∈ H ↔ t ∈ U :=
    ⟨_, genericSet_mem_genericExtension _ hU.toIsFilter, fun t ↦ mem_genericSet hU.subset⟩
  let P (j b X : ZFSet.{u}) := ZFSet.pair X j ∈ Q.offTab ∧ ∃ W ∈ powersetIn M.carrier ZFSet.omega,
    (∀ n ∈ ZFSet.omega, n ∈ W ↔ n ∉ X) ∧ ZFSet.pair W b ∈ Q.R
  have hgen (j) (hj : j ∈ Q.Pt) : ∃ b ∈ infs M.carrier, b ∈ H ∧
      ∃ X ∈ powersetIn M.carrier ZFSet.omega, P j b X := by
    have hjM := trans h1 hj
    obtain ⟨b, hb, hbD⟩ := hU.meets_dense
      (ZFSet.sep (fun b ↦ ∃ X ∈ powersetIn M.carrier ZFSet.omega, P j b X) (infs M.carrier))
      (sep_mem_of_definable (by dsimp only [P]; zfdef) hi) fun b₀ hb₀ ↦ by
        obtain ⟨W, hW, a, ha, hab, h, ho⟩ := Q.exists_nbhd hj hb₀
        refine ⟨a, ZFSet.mem_sep.mpr ⟨ha, _, compl_pow hW, Q.mem_offTab.mpr
          ⟨compl_pow hW, hj, ho⟩, W, hW, fun n hn ↦ ?_, h⟩, infPoset_le.mpr
            ⟨ha, hb₀, .of_subset hab⟩⟩
        rw [ZFSet.mem_sdiff, not_and_not_right]
        exact ⟨fun h _ ↦ h, fun h ↦ h hn⟩
    obtain ⟨hbi, h⟩ := ZFSet.mem_sep.mp hbD
    exact ⟨b, hbi, (hH b).mpr hb, h⟩
  replace h1 := hsub h1
  replace hω := hsub hω
  replace hi := hsub hi
  replace hP := hsub hP
  replace hR := hsub hR
  replace hW := hsub hW
  have hPd : Definable3 N P := by zfdef
  obtain ⟨B, hB, hBf, hBs⟩ := exists_selector_of_definable (M := N) h1 hi
    (P := fun j b ↦ b ∈ H ∧ ∃ X ∈ powersetIn M.carrier ZFSet.omega, P j b X) (by zfdef [hPd]) hgen
  have hBp {j : ZFSet.{u}} (hj : j ∈ Q.Pt) : ZFSet.pair j (apply B j) ∈ B :=
    pair_apply_mem (isFunction_of_isFunc hBf) ((dom_eq_of_isFunc hBf).symm ▸ hj)
  obtain ⟨X, hX, hXf, hXs⟩ := exists_selector_of_definable (M := N) h1 hP
    (P := fun j X ↦ ∃ b ∈ infs M.carrier, ZFSet.pair j b ∈ B ∧ P j b X) (by zfdef [hPd])
    fun j hj ↦ by
      obtain ⟨X, hX, h⟩ := (hBs j hj).2
      exact ⟨X, hX, _, apply_mem_codomain hBf hj, hBp hj, h⟩
  refine ⟨X, hX, B, hB, hXf, hBf, fun j hj ↦ ?_⟩
  obtain ⟨b, -, hjb, h, W, hW, hWX, hWR⟩ := hXs j hj
  obtain rfl := apply_eq_of_mem (isFunction_of_isFunc hBf) hjb
  refine ⟨(Q.mem_offTab.mp h).2.2, (hH _).mp (hBs j hj).1, ?_⟩
  convert hWR
  ext n
  rw [ZFSet.mem_sdiff]
  exact ⟨fun h ↦ (hWX n h.1).mpr h.2, fun h ↦
    have hn := ((mem_powersetIn omega_mem).mp hW).2 h
    ⟨hn, (hWX n hn).mp h⟩⟩

/-- A set of ordinals which is unbounded in `ω₁` contains an increasing sequence of length `ω₁`. -/
theorem exists_increasing {I : ZFSet.{u}} (hI : I ∈ V) (hI1 : I ⊆ aleph1In V)
    (hIu : ∀ β ∈ aleph1In V, ∃ y ∈ I, β ∈ y) : ∃ d ∈ V,
      ZFSet.IsFunc (aleph1In V) (aleph1In V) d ∧ (∀ ξ ∈ aleph1In V, apply d ξ ∈ I) ∧
        ∀ η ∈ aleph1In V, ∀ ξ ∈ η, apply d ξ ∈ apply d η := by
  let R := ZFSet.sep (fun z ↦ ∃ α ∈ I, ∃ β ∈ I, z = ZFSet.pair α β ∧ α ∈ β) (ZFSet.prod I I)
  have hR : R ∈ V := sep_mem_of_definable (by zfdef) (prod_mem hI hI)
  have hRi {α β : ZFSet.{u}} : ZFSet.pair α β ∈ R ↔ (α ∈ I ∧ β ∈ I) ∧ α ∈ β := by
    refine ZFSet.mem_sep.trans ⟨?_, fun ⟨h, h'⟩ ↦ ⟨ZFSet.pair_mem_prod.mpr h, α, h.1, β, h.2,
      rfl, h'⟩⟩
    rintro ⟨-, α, hα, β, hβ, he, h⟩
    obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp he
    exact ⟨⟨hα, hβ⟩, h⟩
  obtain ⟨d, hd, hdf, h⟩ := exists_chain hI hR fun α hα g hg hgf _ ↦ by
    obtain ⟨β, hβ, h⟩ := exists_countable_bound (trans aleph1In_mem hα)
      (isCountableIn_of_mem_aleph1In hα) (R := fun ξ γ ↦ ZFSet.pair ξ γ ∈ g) (by zfdef) fun ξ hξ ↦
        ⟨_, hI1 (apply_mem_codomain hgf hξ), pair_apply_mem (isFunction_of_isFunc hgf)
          ((dom_eq_of_isFunc hgf).symm ▸ hξ)⟩
    obtain ⟨y, hy, hβy⟩ := hIu β hβ
    refine ⟨y, hy, fun ξ hξ ↦ hRi.mpr ⟨⟨apply_mem_codomain hgf hξ, hy⟩, ?_⟩⟩
    obtain ⟨γ, hγ, h⟩ := h ξ hξ
    rw [apply_eq_of_mem (isFunction_of_isFunc hgf) h]
    exact (isOrdinal_aleph1In.mem (hI1 hy)).isTransitive _ hβy hγ
  refine ⟨d, hd, ⟨fun z hz ↦ ?_, hdf.2⟩, fun ξ hξ ↦ apply_mem_codomain hdf hξ,
    fun η hη ξ hξ ↦ (hRi.mp (h η hη ξ hξ)).2⟩
  obtain ⟨a, ha, b, hb, rfl⟩ := ZFSet.mem_prod.mp (hdf.1 hz)
  exact ZFSet.pair_mem_prod.mpr ⟨ha, hI1 hb⟩

/-- **Sequences from levels.** Let `L` be a set of pairs of a countable ordinal, called a level, and
an index, with unbounded levels. If for each level `δ` there is a pair of sets in `R` whose first
member belongs to the points of the levels up to `δ` and whose second member belongs to the points
of the larger levels, then there is an `ω₁`-sequence of such pairs for increasing levels. -/
theorem exists_sequences_of_levels {R I k L S : ZFSet.{u}} (hR : R ∈ V) (hI : I ∈ V) (hk : k ∈ V)
    (hS : S ∈ V) (hL : L ∈ V) (hLs : ∀ α i, ZFSet.pair α i ∈ L → α ∈ aleph1In V ∧ i ∈ I)
    (hLu : ∀ β ∈ aleph1In V, ∃ α i, ZFSet.pair α i ∈ L ∧ β ∈ α)
    (hLf : ∀ δ j, ZFSet.pair δ j ∈ L → ∃ A ∈ S, ∃ C ∈ S, ZFSet.pair A C ∈ R ∧
      ∀ α i, ZFSet.pair α i ∈ L →
        (α ⊆ δ → ZFSet.pair i A ∈ k) ∧ (δ ∈ α → ZFSet.pair i C ∈ k)) :
    ∃ a ∈ V, ∃ c ∈ V, ZFSet.IsFunc (aleph1In V) S a ∧ ZFSet.IsFunc (aleph1In V) S c ∧
      (∀ ξ ∈ aleph1In V, ZFSet.pair (apply a ξ) (apply c ξ) ∈ R) ∧
        ∀ η ∈ aleph1In V, ∃ i ∈ I, ∀ ξ ∈ aleph1In V,
          (ξ ⊆ η → ZFSet.pair i (apply c ξ) ∈ k) ∧ (η ∈ ξ → ZFSet.pair i (apply a ξ) ∈ k) := by
  have hω₁ := aleph1In_mem (M := V)
  obtain ⟨d, hd, hdf, hdl, hdi⟩ := exists_increasing
    (I := ZFSet.sep (fun α ↦ ∃ i ∈ I, ZFSet.pair α i ∈ L) (aleph1In V))
    (sep_mem_of_definable (by zfdef) hω₁) ZFSet.sep_subset fun β hβ ↦
      let ⟨α, i, h, hβα⟩ := hLu β hβ
      ⟨α, ZFSet.mem_sep.mpr ⟨(hLs _ _ h).1, i, (hLs _ _ h).2, h⟩, hβα⟩
  replace hdl (ξ) (hξ : ξ ∈ aleph1In V) := (ZFSet.mem_sep.mp (hdl ξ hξ)).2
  have hdp {ξ : ZFSet.{u}} (hξ : ξ ∈ aleph1In V) : ZFSet.pair ξ (apply d ξ) ∈ d :=
    pair_apply_mem (isFunction_of_isFunc hdf) ((dom_eq_of_isFunc hdf).symm ▸ hξ)
  -- the pairs of sets for a level
  let P (δ A C : ZFSet.{u}) := ZFSet.pair A C ∈ R ∧ ∀ α ∈ aleph1In V, ∀ i ∈ I,
    ZFSet.pair α i ∈ L → (α ⊆ δ → ZFSet.pair i A ∈ k) ∧ (δ ∈ α → ZFSet.pair i C ∈ k)
  obtain ⟨a, ha, haf, has⟩ := exists_selector_of_definable hω₁ hS (P := fun ξ A ↦
    ∃ C ∈ S, ∃ δ ∈ aleph1In V, ZFSet.pair ξ δ ∈ d ∧ P δ A C) (by zfdef) fun ξ hξ ↦ by
      obtain ⟨j, -, hj⟩ := hdl ξ hξ
      obtain ⟨A, hA, C, hC, hAC, h⟩ := hLf _ _ hj
      exact ⟨A, hA, C, hC, _, apply_mem_codomain hdf hξ, hdp hξ, hAC, fun α _ i _ ↦ h α i⟩
  have hap {ξ : ZFSet.{u}} (hξ : ξ ∈ aleph1In V) : ZFSet.pair ξ (apply a ξ) ∈ a :=
    pair_apply_mem (isFunction_of_isFunc haf) ((dom_eq_of_isFunc haf).symm ▸ hξ)
  obtain ⟨c, hc, hcf, hcs⟩ := exists_selector_of_definable hω₁ hS (P := fun ξ C ↦
    ∃ A ∈ S, ZFSet.pair ξ A ∈ a ∧ ∃ δ ∈ aleph1In V, ZFSet.pair ξ δ ∈ d ∧ P δ A C) (by zfdef)
      fun ξ hξ ↦
        let ⟨C, hC, h⟩ := has ξ hξ
        ⟨C, hC, _, apply_mem_codomain haf hξ, hap hξ, h⟩
  have hfin (ξ) (hξ : ξ ∈ aleph1In V) : P (apply d ξ) (apply a ξ) (apply c ξ) := by
    obtain ⟨A, -, hA, δ, -, hδ, h⟩ := hcs ξ hξ
    rwa [apply_eq_of_mem (isFunction_of_isFunc haf) hA,
      apply_eq_of_mem (isFunction_of_isFunc hdf) hδ]
  refine ⟨a, ha, c, hc, haf, hcf, fun ξ hξ ↦ (hfin ξ hξ).1, fun η hη ↦ ?_⟩
  have hη' := isLimitOrdinal_aleph1In.2.2 η hη
  obtain ⟨i, hi1, hi⟩ := hdl _ hη'
  have hdη := apply_mem_codomain hdf hη'
  have ho {ξ : ZFSet.{u}} (hξ : ξ ∈ aleph1In V) := isOrdinal_aleph1In.mem hξ
  refine ⟨i, hi1, fun ξ hξ ↦ ?_⟩
  obtain ⟨h, h'⟩ := (hfin ξ hξ).2 _ hdη i hi1 hi
  refine ⟨fun hs ↦ h' (hdi _ hη' ξ (ZFSet.mem_insert_iff.mpr ?_)), fun hs ↦ h ?_⟩
  · rcases (ho hξ).mem_trichotomous (ho hη) with h | h | h
    exacts [.inr h, .inl h, (ZFSet.mem_irrefl _ (hs h)).elim]
  · rcases (ho hη').mem_trichotomous (ho hξ) with h | h | h
    · exact (ho (apply_mem_codomain hdf hξ)).isTransitive _ (hdi _ hξ _ h)
    · exact h ▸ subset_rfl
    · rcases ZFSet.mem_insert_iff.mp h with rfl | h
      exacts [(ZFSet.mem_irrefl _ hs).elim, (ZFSet.mem_asymm h hs).elim]

/-- **Free sequences from levels.** -/
theorem FarFamily.hasFreeSequenceOver (Q : FarFamily V) (hVK : V ⊆ K)
    (h1 : aleph1In K = aleph1In V) {L X B : ZFSet.{u}} (hL : L ∈ K)
    (hX : ZFSet.IsFunc Q.Pt (powersetIn V ZFSet.omega) X) (hB : ZFSet.IsFunc Q.Pt (infs V) B)
    (hR : ∀ j ∈ Q.Pt, ZFSet.pair (ZFSet.omega \ apply X j) (apply B j) ∈ Q.R)
    (hLs : ∀ α i, ZFSet.pair α i ∈ L → α ∈ aleph1In K ∧ i ∈ Q.Pt)
    (hLu : ∀ β ∈ aleph1In K, ∃ α i, ZFSet.pair α i ∈ L ∧ β ∈ α)
    (hLf : ∀ δ j, ZFSet.pair δ j ∈ L → ∃ s : Set ZFSet.{u}, s.Finite ∧ s.Nonempty ∧
      (∀ x ∈ s, x ∈ Q.Pt) ∧ ∀ α i, ZFSet.pair α i ∈ L →
        (α ⊆ δ → ∃ x ∈ s, Q.Off (apply X x) i) ∧ (δ ∈ α → ∀ x ∈ s, apply B x ∈ Q.val i)) :
    HasFreeSequenceOver V K Q.R := by
  obtain ⟨a, ha, c, hc, haf, hcf, hac, h⟩ := exists_sequences_of_levels (hVK Q.R_mem)
    (hVK Q.Pt_mem) (hVK Q.tab_mem) (hVK (powersetIn_mem omega_mem)) hL hLs hLu fun δ j hj ↦ by
      obtain ⟨s, hs, hne, hs1, h⟩ := hLf _ _ hj
      obtain ⟨A, hA, C, hC, hAC, h'⟩ := Q.exists_pair hX hB hR hs hne hs1
      refine ⟨A, hA, C, hC, hAC, fun α i hαi ↦ ?_⟩
      have hi := (hLs _ _ hαi).2
      exact ⟨fun hα ↦ Q.mem_tab.mpr ⟨hi, (h' i hi).1 ((h α i hαi).1 hα)⟩,
        fun hα ↦ Q.mem_tab.mpr ⟨hi, (h' i hi).2 ((h α i hαi).2 hα)⟩⟩
  rw [h1] at haf hcf hac h
  refine ⟨a, ha, c, hc, Q.isFreeSequenceOn haf hcf hac fun η hη ↦ ?_⟩
  obtain ⟨i, hi, h⟩ := h η hη
  exact ⟨i, hi, fun ξ hξ ↦ ⟨fun hs ↦ (Q.mem_tab.mp ((h ξ hξ).1 hs)).2,
    fun hs ↦ (Q.mem_tab.mp ((h ξ hξ).2 hs)).2⟩⟩

end TopologyByExample.SymmetricSystems
