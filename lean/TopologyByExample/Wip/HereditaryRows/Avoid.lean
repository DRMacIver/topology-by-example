/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.HereditaryRows.FreePoset
import TopologyByExample.Forcing.CohenSymmetry.Finite
import TopologyByExample.Forcing.IndependentSplitting.Uniform
import TopologyByExample.Forcing.PartitionForcing.Definability
import TopologyByExample.Forcing.PartitionPromise.Fusion

/-!
# Finite free sets which avoid sets outside the model

Let `S` be a thin relation on `ω₁` in a model `N`, and let `δ` be a countable ordinal of `N`.
Consider finitely many subsets of `δ`, which need not belong to `N`, such that all finite subsets of
each of them have strict upper bounds for `S`. Each dense set of `N` in the poset of finite free
sets contains an extension of a given condition whose new elements below `δ` are in none of these
sets. The proof takes limits in `N` of finite approximations along an ultrafilter.

* `FreePoset.Thin.exists_avoiding`: this statement.

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver.
-/

public section

universe u

namespace TopologyByExample.Forcing.FreePoset

open TransitiveModel IndependentSplitting

variable {N : Set ZFSet.{u}} [TransitiveModel N]

private theorem omega_mem_ultrafilter {U : ZFSet.{u}} (hU : IsUltrafilterIn N U) :
    ZFSet.omega ∈ U := by
  rcases hU.ultra _ omega_mem fun _ h ↦ h with h | h
  · exact h
  · obtain ⟨j, -, -, hj⟩ := hU.often _ h ∅ ZFSet.omega_zero
    exact ((ZFSet.mem_sdiff.mp hj).2 (ZFSet.mem_sdiff.mp hj).1).elim

/-- Finitely many properties which hold almost everywhere hold together almost everywhere. -/
private theorem forall_ultrafilter {ι : Type*} {U : ZFSet.{u}} (hU : IsUltrafilterIn N U)
    (F : Finset ι) {P : ι → ZFSet.{u} → Prop} (h : ∀ i ∈ F, ∃ A ∈ U, ∀ n ∈ A, P i n) :
    ∃ A ∈ U, ∀ n ∈ A, ∀ i ∈ F, P i n := by
  induction F using Finset.cons_induction with
  | empty => exact ⟨_, omega_mem_ultrafilter hU, by simp⟩
  | cons i F _ ih =>
    obtain ⟨A, hA, h1⟩ := h i (Finset.mem_cons_self _ _)
    obtain ⟨A', hA', h2⟩ := ih fun i hi ↦ h i (Finset.mem_cons_of_mem hi)
    refine ⟨_, hU.inter _ hA _ hA', fun n hn i' hi' ↦ ?_⟩
    obtain ⟨h3, h4⟩ := ZFSet.mem_inter.mp hn
    rcases Finset.mem_cons.mp hi' with rfl | hi'
    exacts [h1 n h3, h2 n h4 i' hi']

/-- Let `T` be a set of finite sets, and suppose that finitely many subsets of the countable set
`δ`, whose finite subsets have upper bounds for `S`, meet all members of `T` outside `s`. Then
there are such subsets in the model. -/
private theorem exists_inner {S T δ s : ZFSet.{u}} (hS : S ∈ N) (hT : T ∈ N)
    (hTf : ∀ t ∈ T, {x | x ∈ t}.Finite) (hδ : δ ∈ aleph1In N) (hs : s ∈ N) {m : ℕ}
    {Z : ℕ → ZFSet.{u}} (hZ : ∀ j, ∀ c ∈ N, c ⊆ δ → {x | x ∈ c}.Finite → (∀ α ∈ c, α ∈ Z j) →
      ∃ β ∈ aleph1In N, ∀ α ∈ c, α ∈ β ∧ ZFSet.pair α β ∈ S)
    (hmeet : ∀ t ∈ T, ∃ α ∈ t, α ∉ s ∧ α ∈ δ ∧ ∃ j < m, α ∈ Z j) :
    ∃ W : ℕ → ZFSet.{u}, (∀ j < m, W j ∈ N ∧ W j ⊆ δ ∧ ∀ c ∈ N, c ⊆ W j → {x | x ∈ c}.Finite →
      ∃ β ∈ aleph1In N, ∀ α ∈ c, α ∈ β ∧ ZFSet.pair α β ∈ S) ∧
      ∀ t ∈ T, ∃ α ∈ t, α ∉ s ∧ ∃ j < m, α ∈ W j := by
  classical
  have h1 := aleph1In_mem (M := N)
  have hw := omega_mem (M := N)
  have hδN := TransitiveModel.trans h1 hδ
  obtain ⟨h, hh, hhf, hhi⟩ := isCountableIn_of_mem_aleph1In hδ
  have hhfn := isFunction_of_isFunc hhf
  obtain ⟨U, hU⟩ := exists_isUltrafilterIn (N := N)
  have hUN := hU.mem
  obtain ⟨μ, hμ⟩ : ∃ μ : ZFSet.{u}, μ = zfNat m := ⟨_, rfl⟩
  have hμw : μ ∈ ZFSet.omega := hμ ▸ zfNat_mem_omega m
  have hμN := TransitiveModel.trans hw hμw
  have hX : ZFSet.prod μ δ ∈ N := prod_mem hμN hδN
  let R (n w : ZFSet.{u}) : Prop := (∀ j ∈ μ, ∃ β ∈ aleph1In N, ∀ α ∈ δ,
    ZFSet.pair j α ∈ w → α ∈ β ∧ ZFSet.pair α β ∈ S) ∧
      ∀ t ∈ T, (∀ α ∈ t, α ∉ s → α ∈ δ → ∃ k ∈ n, ZFSet.pair α k ∈ h) →
        ∃ α ∈ t, α ∉ s ∧ ∃ j ∈ μ, ZFSet.pair j α ∈ w
  have hR : Definable2 N R := by zfdef
  obtain ⟨g, hg, hgf, hgR⟩ := exists_selector_of_definable hw (powersetIn_mem hX) hR
    fun n hn ↦ by
      obtain ⟨n, rfl⟩ := mem_omega_iff.mp hn
      -- the elements with number below `n`
      have hE : {α | α ∈ δ ∧ ∃ k ∈ zfNat.{u} n, ZFSet.pair α k ∈ h}.Finite := by
        refine CohenSymmetry.finite_relation (Set.finite_lt_nat n)
          (fun k α ↦ α ∈ δ ∧ ZFSet.pair α (zfNat k) ∈ h)
          (fun k _ y z hy hz ↦ hhi y hy.1 z hz.1 _ (zfNat_mem_omega k) hy.2 hz.2) ?_
        rintro α ⟨hα, k, hk, hαk⟩
        obtain ⟨k, rfl⟩ := mem_omega_iff.mp (isOrdinal_omega.isTransitive _ hn hk)
        exact ⟨k, zfNat_mem_iff.mp hk, hα, hαk⟩
      obtain ⟨w, hwN, -, hwm⟩ := CohenSymmetry.realise_finite (M := N)
        (s := (fun p : ℕ × ZFSet.{u} ↦ ZFSet.pair (zfNat p.1) p.2) '' {p | p.1 < m ∧
          (p.2 ∈ δ ∧ ∃ k ∈ zfNat.{u} n, ZFSet.pair p.2 k ∈ h) ∧ p.2 ∈ Z p.1})
        (Set.Finite.image _ (((Set.finite_lt_nat m).prod hE).subset fun p hp ↦ ⟨hp.1, hp.2.1⟩))
        (by
          rintro _ ⟨p, hp, rfl⟩
          exact pair_mem (TransitiveModel.trans hw (zfNat_mem_omega _))
            (TransitiveModel.trans hδN hp.2.1.1))
      have hwm' {j : ℕ} {α : ZFSet.{u}} : ZFSet.pair (zfNat j) α ∈ w ↔ j < m ∧
          (α ∈ δ ∧ ∃ k ∈ zfNat.{u} n, ZFSet.pair α k ∈ h) ∧ α ∈ Z j := by
        rw [hwm]
        constructor
        · rintro ⟨p, hp, he⟩
          obtain ⟨h1, rfl⟩ := ZFSet.pair_inj.mp he
          obtain rfl := zfNat_injective h1
          exact hp
        · exact fun h ↦ ⟨(j, α), h, rfl⟩
      refine ⟨w, (mem_powersetIn hX).mpr ⟨hwN, fun z hz ↦ ?_⟩, fun j hj ↦ ?_, fun t ht hall ↦ ?_⟩
      · obtain ⟨p, hp, rfl⟩ := (hwm z).mp hz
        exact ZFSet.pair_mem_prod.mpr ⟨hμ ▸ zfNat_mem_iff.mpr hp.1, hp.2.1.1⟩
      · obtain ⟨j, rfl⟩ := mem_omega_iff.mp (isOrdinal_omega.isTransitive _ hμw hj)
        have hc : ZFSet.sep (fun α ↦ ZFSet.pair (zfNat j) α ∈ w) δ ∈ N := by
          have hjN := TransitiveModel.trans hw (zfNat_mem_omega.{u} j)
          generalize zfNat.{u} j = j' at *
          exact sep_mem_of_definable (by zfdef) hδN
        obtain ⟨β, hβ, hb⟩ := hZ j _ hc ZFSet.sep_subset (hE.subset fun α hα ↦
          (hwm'.mp (ZFSet.mem_sep.mp hα).2).2.1) fun α hα ↦
            (hwm'.mp (ZFSet.mem_sep.mp hα).2).2.2
        exact ⟨β, hβ, fun α hα h ↦ hb α (ZFSet.mem_sep.mpr ⟨hα, h⟩)⟩
      · obtain ⟨α, hα, hαs, hαδ, j, hj, hαZ⟩ := hmeet t ht
        exact ⟨α, hα, hαs, zfNat j, hμ ▸ zfNat_mem_iff.mpr hj,
          hwm'.mpr ⟨hj, ⟨hαδ, hall α hα hαs hαδ⟩, hαZ⟩⟩
  have hPw := powersetIn_mem hX
  let W (j : ℕ) := ZFSet.sep (fun α ↦ ∃ A ∈ U, ∀ n ∈ A, ∀ w ∈ powersetIn N (ZFSet.prod μ δ),
    ZFSet.pair n w ∈ g → ZFSet.pair (zfNat j) α ∈ w) δ
  have hWN (j : ℕ) : W j ∈ N := by
    have hjN := TransitiveModel.trans hw (zfNat_mem_omega.{u} j)
    change ZFSet.sep _ _ ∈ N
    generalize zfNat.{u} j = j' at *
    generalize powersetIn N (ZFSet.prod μ δ) = Pw at *
    exact sep_mem_of_definable (by zfdef) hδN
  have hgn {n : ZFSet.{u}} (hn : n ∈ ZFSet.omega) : ZFSet.pair n (apply g n) ∈ g :=
    pair_apply_mem (isFunction_of_isFunc hgf) ((dom_eq_of_isFunc hgf).symm ▸ hn)
  refine ⟨W, fun j hj ↦ ⟨hWN j, ZFSet.sep_subset, fun c hc hcW hcf ↦ ?_⟩, fun t ht ↦ ?_⟩
  · obtain ⟨A, hA, hAc⟩ := forall_ultrafilter hU hcf.toFinset (P := fun α n ↦
      ∀ w ∈ powersetIn N (ZFSet.prod μ δ), ZFSet.pair n w ∈ g → ZFSet.pair (zfNat j) α ∈ w)
        fun α hα ↦ (ZFSet.mem_sep.mp (hcW (hcf.mem_toFinset.mp hα))).2
    obtain ⟨n, hn, -, hnA⟩ := hU.often A hA ∅ ZFSet.omega_zero
    obtain ⟨β, hβ, hb⟩ := (hgR n hn).1 (zfNat j) (hμ ▸ zfNat_mem_iff.mpr hj)
    exact ⟨β, hβ, fun α hα ↦ hb α (ZFSet.mem_sep.mp (hcW hα)).1 (hAc n hnA α
      (hcf.mem_toFinset.mpr hα) _ (apply_mem_codomain hgf hn) (hgn hn))⟩
  · by_contra! hno
    have hf := hTf t ht
    obtain ⟨A, hA, hAt⟩ := forall_ultrafilter hU (hf.toFinset ×ˢ Finset.range m)
      (P := fun p n ↦ p.1 ∉ s → ZFSet.pair (zfNat p.2) p.1 ∉ apply g n) fun p hp ↦ by
        obtain ⟨hp1, hp2⟩ := Finset.mem_product.mp hp
        by_cases hps : p.1 ∈ s
        · exact ⟨_, omega_mem_ultrafilter hU, fun _ _ h ↦ (h hps).elim⟩
        have hn := hno p.1 (hf.mem_toFinset.mp hp1) hps p.2 (Finset.mem_range.mp hp2)
        have hpN := TransitiveModel.trans (TransitiveModel.trans hT ht) (hf.mem_toFinset.mp hp1)
        have hjN := TransitiveModel.trans hw (zfNat_mem_omega.{u} p.2)
        have hB : ZFSet.sep (fun n ↦ ∃ w ∈ powersetIn N (ZFSet.prod μ δ), ZFSet.pair n w ∈ g ∧
            ZFSet.pair (zfNat p.2) p.1 ∈ w) ZFSet.omega ∈ N := by
          generalize zfNat.{u} p.2 = j' at *
          generalize powersetIn N (ZFSet.prod μ δ) = Pw at *
          generalize p.1 = a at *
          exact sep_mem_of_definable (by zfdef) hw
        rcases hU.ultra _ hB ZFSet.sep_subset with h | h
        · refine (hn ?_).elim
          refine ZFSet.mem_sep.mpr ⟨?_, _, h, fun n hn w hw' hnw ↦ ?_⟩
          · obtain ⟨n, -, -, hn⟩ := hU.often _ h ∅ ZFSet.omega_zero
            obtain ⟨w, hw, -, hpw⟩ := (ZFSet.mem_sep.mp hn).2
            exact (ZFSet.pair_mem_prod.mp (((mem_powersetIn hX).mp hw).2 hpw)).2
          · obtain ⟨-, w', -, h3, h4⟩ := ZFSet.mem_sep.mp hn
            rwa [(isFunction_of_isFunc hgf).2 _ _ _ hnw h3]
        · refine ⟨_, h, fun n hn _ h' ↦ ?_⟩
          obtain ⟨hn, h2⟩ := ZFSet.mem_sdiff.mp hn
          exact h2 (ZFSet.mem_sep.mpr ⟨hn, _, apply_mem_codomain hgf hn, hgn hn, h'⟩)
    obtain ⟨A', hA', hAk⟩ := forall_ultrafilter hU hf.toFinset (P := fun α n ↦
      α ∈ δ → ∃ k ∈ n, ZFSet.pair α k ∈ h) fun α hα ↦ by
        by_cases hαδ : α ∈ δ
        swap
        · exact ⟨_, omega_mem_ultrafilter hU, fun _ _ h ↦ (hαδ h).elim⟩
        have hk := apply_mem_codomain hhf hαδ
        have hkN := TransitiveModel.trans hw hk
        have hB : ZFSet.sep (fun n ↦ apply h α ∈ n) ZFSet.omega ∈ N := by
          generalize apply h α = k at *
          exact sep_mem_of_definable (by zfdef) hw
        rcases hU.ultra _ hB ZFSet.sep_subset with h' | h'
        · exact ⟨_, h', fun n hn _ ↦ ⟨_, (ZFSet.mem_sep.mp hn).2, pair_apply_mem hhfn
            ((dom_eq_of_isFunc hhf).symm ▸ hαδ)⟩⟩
        · obtain ⟨n, hn, hkn, h2⟩ := hU.often _ h' _ hk
          exact ((ZFSet.mem_sdiff.mp h2).2 (ZFSet.mem_sep.mpr ⟨hn, hkn⟩)).elim
    obtain ⟨n, hn, -, hnA⟩ := hU.often _ (hU.inter _ hA _ hA') ∅ ZFSet.omega_zero
    obtain ⟨h2, h3⟩ := ZFSet.mem_inter.mp hnA
    obtain ⟨α, hα, hαs, j, hj, hαj⟩ := (hgR n hn).2 t ht fun α hα _ hαδ ↦
      hAk n h3 α (hf.mem_toFinset.mpr hα) hαδ
    obtain ⟨j, rfl⟩ := mem_omega_iff.mp (isOrdinal_omega.isTransitive _ hμw hj)
    exact hAt n h2 (α, j) (Finset.mem_product.mpr ⟨hf.mem_toFinset.mpr hα,
      Finset.mem_range.mpr (zfNat_mem_iff.mp (hμ ▸ hj))⟩) hαs hαj

/-- **Avoiding sets outside the model.** Let finitely many subsets of the countable ordinal `δ` be
given, all of whose finite subsets have strict upper bounds. Each dense set of the model contains an
extension of a given condition whose new elements below `δ` are in none of these sets. -/
theorem Thin.exists_avoiding {S D δ s F : ZFSet.{u}} (hS : Thin N S) (hD : D ∈ N)
    (hd : ∀ s ∈ freeParts N S, ∀ F ∈ promises N S, ∃ t ∈ freeParts N S, ∃ H ∈ promises N S,
      ZFSet.pair t H ∈ D ∧ FLe t H s F) (hδ : δ ∈ aleph1In N) (hs : s ∈ freeParts N S)
    (hF : F ∈ promises N S) {𝒵 : Set ZFSet.{u}} (h𝒵 : 𝒵.Finite)
    (hZ : ∀ z ∈ 𝒵, ∀ c ∈ N, c ⊆ δ → {x | x ∈ c}.Finite → c ⊆ z →
      ∃ β ∈ aleph1In N, ∀ α ∈ c, α ∈ β ∧ ZFSet.pair α β ∈ S) :
    ∃ t ∈ freeParts N S, ∃ H ∈ promises N S, ZFSet.pair t H ∈ D ∧ FLe t H s F ∧
      ∀ α ∈ t, α ∉ s → α ∈ δ → ∀ z ∈ 𝒵, α ∉ z := by
  classical
  have hSN := hS.mem
  have hFr := freeParts_mem hSN
  have hPr := promises_mem hSN
  have hBd := boundedSets_mem hSN
  have hsN := TransitiveModel.trans hFr hs
  have hFN := TransitiveModel.trans hPr hF
  have hδN := TransitiveModel.trans aleph1In_mem hδ
  obtain ⟨m, e, he, hem⟩ : ∃ (m : ℕ) (e : ℕ → ZFSet.{u}), (∀ z ∈ 𝒵, ∃ j < m, e j = z) ∧
      ∀ j, e j ∈ 𝒵 ∨ e j = ∅ := by
    obtain ⟨m, f, -, hf⟩ := h𝒵.fin_param
    refine ⟨m, fun j ↦ if h : j < m then f ⟨j, h⟩ else ∅, fun z hz ↦ ?_, fun j ↦ ?_⟩
    · obtain ⟨i, rfl⟩ := (hf ▸ hz : z ∈ Set.range f)
      exact ⟨i, i.isLt, by simp⟩
    · by_cases h : j < m
      · refine .inl ?_
        simp only [h, dite_true]
        exact hf ▸ Set.mem_range_self _
      · exact .inr (by simp [h])
  by_contra! hno
  let T := ZFSet.sep (fun t ↦ ∃ H ∈ promises N S, ZFSet.pair t H ∈ D ∧ FLe t H s F) (freeParts N S)
  have hT : T ∈ N := by
    refine sep_mem_of_definable ?_ hFr
    unfold FLe
    generalize promises N S = P at *
    zfdef
  obtain ⟨W, hW, hWT⟩ := exists_inner (m := m) (Z := e) hSN hT
    (fun t ht ↦ (mem_freeParts.mp (ZFSet.mem_sep.mp ht).1).2.2.1) hδ hsN
    (fun j c hc hcδ hcf hcZ ↦ by
      rcases hem j with h | h
      · exact hZ _ h c hc hcδ hcf hcZ
      · exact ⟨_, omega_mem_aleph1In, fun α hα ↦ (ZFSet.notMem_empty α (h ▸ hcZ α hα)).elim⟩)
    fun t ht ↦ by
      obtain ⟨ht, H, hH, h1, h2⟩ := ZFSet.mem_sep.mp ht
      obtain ⟨α, hα, hαs, hαδ, z, hz, hαz⟩ := hno t ht H hH h1 h2
      obtain ⟨j, hj, rfl⟩ := he z hz
      exact ⟨α, hα, hαs, hαδ, j, hj, hαz⟩
  have hδW := isOrdinal_aleph1In.isTransitive _ hδ
  obtain ⟨-, hFB, hFf⟩ := (mem_promises hBd).mp hF
  obtain ⟨F', hF', -, hF'm⟩ := CohenSymmetry.realise_finite (M := N)
    (s := {x | x ∈ F} ∪ W '' {j | j < m}) (hFf.union ((Set.finite_lt_nat m).image W)) (by
      rintro x (hx | ⟨j, hj, rfl⟩)
      exacts [TransitiveModel.trans hFN hx, (hW j hj).1])
  have hF'P : F' ∈ promises N S := (mem_promises hBd).mpr ⟨hF', fun x hx ↦ by
    rcases (hF'm x).mp hx with hx | ⟨j, hj, rfl⟩
    · exact hFB hx
    · exact mem_boundedSets.mpr ⟨(hW j hj).1, (hW j hj).2.1.trans hδW, (hW j hj).2.2⟩,
    (hFf.union ((Set.finite_lt_nat m).image W)).subset fun x hx ↦ (hF'm x).mp hx⟩
  obtain ⟨t, ht, H, hH, htD, hle⟩ := hd s hs F' hF'P
  have hle' : FLe t H s F := ⟨hle.1, fun x hx ↦ hle.2.1 ((hF'm x).mpr (.inl hx)),
    fun α hα h z hz ↦ hle.2.2 α hα h z ((hF'm z).mpr (.inl hz))⟩
  obtain ⟨α, hα, hαs, j, hj, hαW⟩ := hWT t (ZFSet.mem_sep.mpr ⟨ht, H, hH, htD, hle'⟩)
  exact hle.2.2 α hα hαs _ ((hF'm _).mpr (.inr ⟨j, hj, rfl⟩)) hαW

end TopologyByExample.Forcing.FreePoset
