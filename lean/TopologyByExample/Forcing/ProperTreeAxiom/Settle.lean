/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.PartitionForcing.Definability
public import TopologyByExample.Forcing.SequentialModels.FreeTransfer
public import TopologyByExample.Forcing.SymmetricSystems.Far
import TopologyByExample.Forcing.SequentialModels.DenseFamilies
import TopologyByExample.Forcing.SouslinExtension.Basic
import TopologyByExample.Forcing.SymmetricSystems.Decide

/-!
# Sets of points in the extension by infinite sets modulo finite sets

Let `U` be a generic filter for the poset of infinite sets of natural numbers modulo finite sets,
and suppose that the extension has no free sequence for the splitting relation of being far.

* `exists_settled`: for every set `Y` of points in the extension there is a member `b` of
  `U` such that either `b` belongs to no point of `Y`, or `b` is in the closure of a countable
  subset of `Y`. Otherwise a recursion of length `ω₁` gives a free sequence: its sets are members
  of `U`, and its points are members of `Y`.
* `exists_lower_family`: if no tower has length `ω₁`, then every family of `ℵ₁` members of `U` in
  the extension has a lower bound in `U`.

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver.
-/

public section

universe u

namespace TopologyByExample.FiniteChains

open Forcing TransitiveModel IndependentSplitting SymmetricSystems
open TopologyByExample.Forcing (isOrdinal_omega)

/-! ### Lower bounds for families of size `ℵ₁` -/

section Ground

variable {V : Set ZFSet.{u}} [TransitiveModel V] {I X Z : ZFSet.{u}}

private theorem exists_least {A : ZFSet.{u}} (hA : A ⊆ ZFSet.omega) (hne : ∃ a, a ∈ A) :
    ∃ a ∈ A, ∀ m ∈ A, a ⊆ m := by
  classical
  obtain ⟨a, ha⟩ := hne
  obtain ⟨n, rfl⟩ := mem_omega_iff.mp (hA ha)
  have h : ∃ n, zfNat.{u} n ∈ A := ⟨n, ha⟩
  refine ⟨_, Nat.find_spec h, fun m hm ↦ ?_⟩
  obtain ⟨k, rfl⟩ := mem_omega_iff.mp (hA hm)
  rcases (Nat.find_min' h hm).eq_or_lt with he | hl
  · rw [he]
  · exact (isOrdinal_omega.mem (zfNat_mem_omega k)).isTransitive _ (zfNat_mem_iff.mpr hl)

/-- **Lower bounds below a given set.** If no tower has length `ω₁`, then below each infinite set
`X` there is a common almost lower bound of `ℵ₁` dense families of infinite sets. -/
theorem exists_almostSubset_below (ht : ¬ TowerNumberEqAleph1In V) (hI : I ∈ V)
    (hI1 : HasInjectionIn V I (aleph1In V)) (hZ : Z ∈ V)
    (hd : ∀ i ∈ I, ∀ X ∈ infs V, ∃ a ∈ infs V, a ⊆ X ∧ ZFSet.pair i a ∈ Z) (hX : X ∈ infs V) :
    ∃ S ∈ infs V, S ⊆ X ∧ ∀ i ∈ I, ∃ a ∈ infs V, ZFSet.pair i a ∈ Z ∧ AlmostSubset S a := by
  have hω := omega_mem (M := V)
  have hP := powersetIn_mem hω
  have hi := infs_mem (V := V)
  obtain ⟨hXV, hXω, hXi⟩ := mem_infs.mp hX
  have ho {n : ZFSet.{u}} (h : n ∈ ZFSet.omega) := isOrdinal_omega.mem h
  -- the next element of `X`
  obtain ⟨e, he, hef, hes⟩ := exists_selector_of_definable (M := V) (I := ZFSet.omega) (B := X)
    (P := fun n m ↦ n ∈ m ∧ ∀ k ∈ X, n ∈ k → m ⊆ k) hω hXV (by zfdef) fun n hn ↦ by
      obtain ⟨m, hm, h⟩ := exists_least (A := ZFSet.sep (fun m ↦ n ∈ m) X)
        (fun _ h ↦ hXω (ZFSet.mem_sep.mp h).1)
        (let ⟨m, hm, h⟩ := hXi n hn; ⟨m, ZFSet.mem_sep.mpr ⟨hm, h⟩⟩)
      obtain ⟨hm, hnm⟩ := ZFSet.mem_sep.mp hm
      exact ⟨m, hm, hnm, fun k hk hnk ↦ h k (ZFSet.mem_sep.mpr ⟨hk, hnk⟩)⟩
  have hei := isFunction_of_isFunc hef
  have heX {n : ZFSet.{u}} (hn : n ∈ ZFSet.omega) : apply e n ∈ X := apply_mem_codomain hef hn
  have hp {n m : ZFSet.{u}} (hn : n ∈ ZFSet.omega) : ZFSet.pair n m ∈ e ↔ m = apply e n :=
    ⟨fun h ↦ (apply_eq_of_mem hei h).symm, fun h ↦ h ▸
      pair_apply_mem hei ((dom_eq_of_isFunc hef).symm ▸ hn)⟩
  -- a large value has a large argument
  have hlarge {n k : ZFSet.{u}} (hn : n ∈ ZFSet.omega) (hk : k ∈ ZFSet.omega)
      (h : apply e k ∈ apply e n) : k ∈ n := by
    rcases (ho hk).mem_trichotomous (ho hn) with h' | rfl | h'
    · exact h'
    · exact (ZFSet.mem_irrefl _ h).elim
    · refine (ZFSet.mem_irrefl _ ((hes n hn).2 _ (heX hk) ?_ h)).elim
      exact (ho (hXω (heX hk))).isTransitive.mem_trans h' (hes k hk).1
  let im (Y : ZFSet.{u}) := ZFSet.sep (fun m ↦ ∃ n ∈ Y, ZFSet.pair n m ∈ e) X
  have him {Y m : ZFSet.{u}} (hY : Y ⊆ ZFSet.omega) : m ∈ im Y ↔ ∃ n ∈ Y, m = apply e n := by
    refine ZFSet.mem_sep.trans ⟨fun ⟨_, n, hn, h⟩ ↦ ⟨n, hn, (hp (hY hn)).mp h⟩, ?_⟩
    rintro ⟨n, hn, rfl⟩
    exact ⟨heX (hY hn), n, hn, (hp (hY hn)).mpr rfl⟩
  have himi {Y : ZFSet.{u}} (hY : Y ∈ infs V) : im Y ∈ infs V := by
    obtain ⟨hYV, hYω, hYi⟩ := mem_infs.mp hY
    refine mem_infs.mpr ⟨sep_mem_of_definable (by zfdef) hXV, fun _ h ↦
      hXω (ZFSet.mem_sep.mp h).1, fun k hk ↦ ?_⟩
    obtain ⟨n, hn, hkn⟩ := hYi k hk
    exact ⟨_, (him hYω).mpr ⟨n, hn, rfl⟩,
      (ho (hXω (heX (hYω hn)))).isTransitive.mem_trans hkn (hes n (hYω hn)).1⟩
  let Z' := ZFSet.sep (fun z ↦ ∃ i ∈ I, ∃ a ∈ infs V, z = ZFSet.pair i a ∧ ∃ a' ∈ infs V,
    ZFSet.pair i a' ∈ Z ∧ ∀ n ∈ a, ∀ m ∈ X, ZFSet.pair n m ∈ e → m ∈ a') (ZFSet.prod I (infs V))
  have hZ' : Z' ∈ V := sep_mem_of_definable (by zfdef) (prod_mem hI hi)
  have hmZ {i a : ZFSet.{u}} : ZFSet.pair i a ∈ Z' ↔ i ∈ I ∧ a ∈ infs V ∧ ∃ a' ∈ infs V,
      ZFSet.pair i a' ∈ Z ∧ ∀ n ∈ a, apply e n ∈ a' := by
    refine ZFSet.mem_sep.trans ⟨?_, fun ⟨hi, ha, a', ha', h, h'⟩ ↦
      ⟨ZFSet.pair_mem_prod.mpr ⟨hi, ha⟩, i, hi, a, ha, rfl, a', ha', h, fun n hn m _ hm ↦ ?_⟩⟩
    · rintro ⟨-, i, hi, a, ha, h, a', ha', hZ, h'⟩
      obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp h
      exact ⟨hi, ha, a', ha', hZ, fun n hn ↦ h' n hn _ (heX (infs_omega ha hn))
        ((hp (infs_omega ha hn)).mpr rfl)⟩
    · exact (hp (infs_omega ha hn)).mp hm ▸ h' n hn
  obtain ⟨S, hS, hSi, h⟩ := exists_almostSubset_of_dense ht hI hI1 hZ' fun i hi' Y hY hYi ↦ by
    have hY' : Y ∈ infs V := mem_infs.mpr ⟨((mem_powersetIn hω).mp hY).1, hYi⟩
    obtain ⟨a', ha', has, haZ⟩ := hd i hi' _ (himi hY')
    have ha'V := trans hi ha'
    let a := ZFSet.sep (fun n ↦ ∃ m ∈ a', ZFSet.pair n m ∈ e) Y
    have ha : a ∈ infs V := by
      refine mem_infs.mpr ⟨sep_mem_of_definable (by zfdef) ((mem_powersetIn hω).mp hY).1,
        fun _ h ↦ hYi.1 (ZFSet.mem_sep.mp h).1, fun k hk ↦ ?_⟩
      obtain ⟨m, hm, hkm⟩ := (mem_infs.mp ha').2.2 _ (hXω (heX hk))
      obtain ⟨n, hn, rfl⟩ := (him hYi.1).mp (has hm)
      exact ⟨n, ZFSet.mem_sep.mpr ⟨hn, _, hm, (hp (hYi.1 hn)).mpr rfl⟩, hlarge (hYi.1 hn) hk hkm⟩
    refine ⟨a, infs_sub ha, (mem_infs.mp ha).2, ZFSet.sep_subset, hmZ.mpr ⟨hi', ha, a', ha', haZ,
      fun n hn ↦ ?_⟩⟩
    obtain ⟨hn, m, hm, hnm⟩ := ZFSet.mem_sep.mp hn
    exact (hp (hYi.1 hn)).mp hnm ▸ hm
  have hS' : S ∈ infs V := mem_infs.mpr ⟨((mem_powersetIn hω).mp hS).1, hSi⟩
  refine ⟨_, himi hS', ZFSet.sep_subset, fun i hi ↦ ?_⟩
  obtain ⟨a, -, haZ, N, hN, hSa⟩ := h i hi
  obtain ⟨-, -, a', ha', haZ, h⟩ := hmZ.mp haZ
  refine ⟨a', ha', haZ, _, hXω (heX hN), fun m hm hNm ↦ ?_⟩
  obtain ⟨n, hn, rfl⟩ := (him hSi.1).mp hm
  exact h n (hSa n hn (hlarge (hSi.1 hn) hN hNm))

end Ground

variable {M : CTM.{u}} {U : Set ZFSet.{u}} (hU : IsGeneric (infPoset M.carrier) U)

include hU in
/-- The intersection of two members of the generic filter is in the filter. -/
theorem inter_mem_generic {a b : ZFSet.{u}} (ha : a ∈ U) (hb : b ∈ U) : a ∩ b ∈ U := by
  obtain ⟨p, hp, hpa, hpb⟩ := hU.directed ha hb
  obtain ⟨hpi, hai, hpa⟩ := infPoset_le.mp hpa
  obtain ⟨-, hbi, hpb⟩ := infPoset_le.mp hpb
  have h := hpa.inter hpb (infs_omega hpi)
  have hi := infs_mono hpi (inter_pow (infs_sub hai) (infs_sub hbi)) h
  exact hU.upward hp hi (infPoset_le.mpr ⟨hpi, hi, h⟩)

/-- **Lower bounds of `ℵ₁` members of the generic filter.** -/
theorem exists_lower_family (ht : ¬ TowerNumberEqAleph1In M.carrier) {I f : ZFSet.{u}}
    (hI : I ∈ M.carrier) (hI1 : HasInjectionIn M.carrier I (aleph1In M.carrier))
    (hf : f ∈ (M.extend _ hU).carrier) (hff : ZFSet.IsFunc I (infs M.carrier) f)
    (hfU : ∀ i ∈ I, apply f i ∈ U) : ∃ S ∈ U, ∀ i ∈ I, AlmostSubset S (apply f i) := by
  have hi := infs_mem (V := M.carrier)
  obtain ⟨F, hF, hFm, hFf⟩ := exists_decisions M _ hU hf (prod_mem hI hi)
  have hp {i b : ZFSet.{u}} (hi : i ∈ I) : ZFSet.pair i b ∈ f ↔ b = apply f i :=
    ⟨fun h ↦ (apply_eq_of_mem (isFunction_of_isFunc hff) h).symm, fun h ↦ h ▸
      pair_apply_mem (isFunction_of_isFunc hff) ((dom_eq_of_isFunc hff).symm ▸ hi)⟩
  let P (i a : ZFSet.{u}) := ∃ b ∈ infs M.carrier, ZFSet.pair a (ZFSet.pair i b) ∈ F ∧ a ⊆ b
  have hPd : Definable2 M.carrier P := by zfdef
  let Z := ZFSet.sep (fun z ↦ ∃ i ∈ I, ∃ a ∈ infs M.carrier, z = ZFSet.pair i a ∧
    (P i a ∨ ∀ a' ∈ infs M.carrier, a' ⊆ a → ¬ P i a')) (ZFSet.prod I (infs M.carrier))
  have hZ : Z ∈ M.carrier := sep_mem_of_definable (by zfdef [hPd]) (prod_mem hI hi)
  have hmZ {i a : ZFSet.{u}} : ZFSet.pair i a ∈ Z ↔ i ∈ I ∧ a ∈ infs M.carrier ∧
      (P i a ∨ ∀ a' ∈ infs M.carrier, a' ⊆ a → ¬ P i a') := by
    refine ZFSet.mem_sep.trans ⟨?_, fun ⟨hi, ha, h⟩ ↦
      ⟨ZFSet.pair_mem_prod.mpr ⟨hi, ha⟩, i, hi, a, ha, rfl, h⟩⟩
    rintro ⟨-, i, hi, a, ha, h, h'⟩
    obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp h
    exact ⟨hi, ha, h'⟩
  have halm := definable2_almostSubset (M := M.carrier)
  obtain ⟨S, hS, hSD⟩ := hU.meets_dense (ZFSet.sep (fun S ↦ ∀ i ∈ I, ∃ a ∈ infs M.carrier,
    ZFSet.pair i a ∈ Z ∧ AlmostSubset S a) (infs M.carrier))
    (sep_mem_of_definable (by zfdef [halm]) hi) fun X hX ↦ by
      obtain ⟨S, hS, hSX, h⟩ := exists_almostSubset_below ht hI hI1 hZ (fun i hi X hX ↦ by
        by_cases h : ∃ a ∈ infs M.carrier, a ⊆ X ∧ P i a
        · obtain ⟨a, ha, haX, h⟩ := h
          exact ⟨a, ha, haX, hmZ.mpr ⟨hi, ha, .inl h⟩⟩
        · exact ⟨X, hX, fun _ h ↦ h, hmZ.mpr ⟨hi, hX, .inr fun a ha haX h' ↦
            h ⟨a, ha, haX, h'⟩⟩⟩) hX
      exact ⟨S, ZFSet.mem_sep.mpr ⟨hS, h⟩, infPoset_le.mpr ⟨hS, hX, .of_subset hSX⟩⟩
  refine ⟨S, hS, fun i hi ↦ ?_⟩
  obtain ⟨a, ha, haZ, hSa⟩ := (ZFSet.mem_sep.mp hSD).2 i hi
  have haU := hU.upward hS ha (infPoset_le.mpr ⟨hU.subset hS, ha, hSa⟩)
  have hbU := hfU i hi
  have hbi := hU.subset hbU
  refine hSa.trans ?_ (infs_omega (hU.subset hS))
  rcases (hmZ.mp haZ).2.2 with ⟨b, hb, hbF, hab⟩ | h
  · have := (hFf _ (ZFSet.pair_mem_prod.mpr ⟨hi, hb⟩)).mpr ⟨a, haU, hbF⟩
    exact (hp hi).mp this ▸ .of_subset hab
  · obtain ⟨p, hp', hpF⟩ := (hFf _ (ZFSet.pair_mem_prod.mpr ⟨hi, hbi⟩)).mp ((hp hi).mpr rfl)
    have hr := inter_mem_generic hU (inter_mem_generic hU hp' haU) hbU
    have hrs : (p ∩ a) ∩ apply f i ⊆ p := fun _ h ↦
      (ZFSet.mem_inter.mp (ZFSet.mem_inter.mp h).1).1
    exact (h _ (hU.subset hr) (fun _ h ↦ (ZFSet.mem_inter.mp (ZFSet.mem_inter.mp h).1).2)
      ⟨_, hbi, hFm _ _ _ (infPoset_le.mpr ⟨hU.subset hr, hU.subset hp', .of_subset hrs⟩) hpF,
        fun _ h ↦ (ZFSet.mem_inter.mp h).2⟩).elim

/-! ### Sets of points -/

/-- The sets of natural numbers in the ground model. -/
local notation "𝒫ω" => powersetIn (CTM.carrier M) ZFSet.omega

variable (Q : FarFamily M.carrier) {Y : ZFSet.{u}}

/-- **The dichotomy.** Suppose that the extension has no free sequence. For each set `Y` of points
in the extension some member `b` of the generic filter belongs to no point of `Y` or is in the
closure of a countable subset of `Y`. -/
theorem exists_settled (hno : ¬ HasFreeSequenceOver M.carrier (M.extend _ hU).carrier Q.R)
    (hY : Y ∈ (M.extend _ hU).carrier) (hYs : Y ⊆ Q.Pt) : ∃ b ∈ U, (∀ y ∈ Y, b ∉ Q.val y) ∨
      ∃ c ∈ (M.extend _ hU).carrier, IsCountableIn (M.extend _ hU).carrier c ∧ c ⊆ Y ∧
        Q.InCl c b := by
  by_contra! hcon
  let N := (M.extend _ hU).carrier
  have hsub : M.carrier ⊆ N := subset_genericExtension _ hU.one_mem
  have hcl := infPoset_isCountablyClosed (V := M.carrier)
  have he1 : aleph1In N = aleph1In M.carrier := countablyClosed_aleph1In_eq M _ hcl hU
  have hi := infs_mem (V := M.carrier)
  have hP := powersetIn_mem (omega_mem (M := M.carrier))
  have hiN := hsub hi
  have hPN := hsub hP
  have hRN := hsub Q.R_mem
  have hkN := hsub Q.tab_mem
  have halm := definable2_almostSubset (M := N)
  obtain ⟨H, hHN, hH⟩ : ∃ H ∈ N, ∀ t, t ∈ H ↔ t ∈ U :=
    ⟨_, genericSet_mem_genericExtension _ hU.toIsFilter, fun t ↦ mem_genericSet hU.subset⟩
  -- the steps of the recursion
  let W := ZFSet.prod (ZFSet.prod 𝒫ω (infs M.carrier)) Y
  have hW : W ∈ N := prod_mem (prod_mem hPN hiN) hY
  let I := ZFSet.sep (fun z ↦ ∃ A ∈ 𝒫ω, ∃ b ∈ infs M.carrier, ∃ y ∈ Y,
    z = ZFSet.pair (ZFSet.pair A b) y ∧ ZFSet.pair A b ∈ Q.R ∧ b ∈ H ∧ ZFSet.pair y b ∈ Q.tab) W
  have hI : I ∈ N := sep_mem_of_definable (by zfdef) hW
  have hmI {z : ZFSet.{u}} : z ∈ I ↔ ∃ A ∈ 𝒫ω, ∃ b ∈ U, ∃ y ∈ Y,
      z = ZFSet.pair (ZFSet.pair A b) y ∧ ZFSet.pair A b ∈ Q.R ∧ b ∈ Q.val y := by
    refine ZFSet.mem_sep.trans ⟨?_, ?_⟩
    · rintro ⟨-, A, hA, b, -, y, hy, h, hR, hb, hby⟩
      exact ⟨A, hA, b, (hH b).mp hb, y, hy, h, hR, (Q.mem_tab.mp hby).2⟩
    · rintro ⟨A, hA, b, hb, y, hy, rfl, hR, hby⟩
      have hbi := hU.subset hb
      exact ⟨ZFSet.pair_mem_prod.mpr ⟨ZFSet.pair_mem_prod.mpr ⟨hA, hbi⟩, hy⟩, A, hA, b, hbi, y, hy,
        rfl, hR, (hH b).mpr hb, Q.mem_tab.mpr ⟨hYs hy, hby⟩⟩
  let E := ZFSet.sep (fun w ↦ ∃ A ∈ 𝒫ω, ∃ b ∈ infs M.carrier, ∃ y ∈ Y, ∃ A' ∈ 𝒫ω,
    ∃ b' ∈ infs M.carrier, ∃ y' ∈ Y, w = ZFSet.pair (ZFSet.pair (ZFSet.pair A b) y)
      (ZFSet.pair (ZFSet.pair A' b') y') ∧ AlmostSubset b' b ∧ ZFSet.pair y A' ∈ Q.tab)
        (ZFSet.prod W W)
  have hE : E ∈ N := by
    refine sep_mem_of_definable ?_ (prod_mem hW hW)
    refine .bex' (.const hPN) (.bex' (.const hiN) (.bex' (.const hY) (.bex' (.const hPN)
      (.bex' (.const hiN) (.bex' (.const hY) (.and (by zfdef) (.and (by zfdef [halm])
        (by zfdef))))))))
  have hmE {A b y A' b' y' : ZFSet.{u}} (h : ZFSet.pair (ZFSet.pair (ZFSet.pair A b) y)
      (ZFSet.pair (ZFSet.pair A' b') y') ∈ E) : AlmostSubset b' b ∧ A' ∈ Q.val y := by
    obtain ⟨-, A₁, -, b₁, -, y₁, -, A₂, -, b₂, -, y₂, -, he, h⟩ := ZFSet.mem_sep.mp h
    obtain ⟨h₁, h₂⟩ := ZFSet.pair_inj.mp he
    obtain ⟨h₃, rfl⟩ := ZFSet.pair_inj.mp h₁
    obtain ⟨h₄, rfl⟩ := ZFSet.pair_inj.mp h₂
    obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp h₃
    obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp h₄
    exact ⟨h.1, (Q.mem_tab.mp h.2).2⟩
  have hpr {β B f ξ y : ZFSet.{u}} (hf : ZFSet.IsFunc β B f) (hξ : ξ ∈ β) :
      ZFSet.pair ξ y ∈ f ↔ y = apply f ξ :=
    ⟨fun h ↦ (apply_eq_of_mem (isFunction_of_isFunc hf) h).symm, fun h ↦ h ▸
      pair_apply_mem (isFunction_of_isFunc hf) ((dom_eq_of_isFunc hf).symm ▸ hξ)⟩
  obtain ⟨g, hg, hgf, hgE⟩ := exists_chain hI hE fun α hα g hg hgf _ ↦ by
    have hα1 : α ∈ aleph1In M.carrier := he1 ▸ hα
    have hαM := TransitiveModel.trans aleph1In_mem hα1
    have hαN := hsub hαM
    -- the sets and the points chosen so far
    obtain ⟨f, hf, hff, hfs⟩ := exists_selector_of_definable (M := N) hαN hiN
      (P := fun ξ b ↦ ∃ A ∈ 𝒫ω, ∃ y ∈ Y, ZFSet.pair ξ (ZFSet.pair (ZFSet.pair A b) y) ∈ g)
      (by zfdef) fun ξ hξ ↦ by
        obtain ⟨A, hA, b, hb, y, hy, he, -⟩ := hmI.mp (apply_mem_codomain hgf hξ)
        exact ⟨b, hU.subset hb, A, hA, y, hy, (hpr hgf hξ).mpr he.symm⟩
    obtain ⟨k, hk, hkf, hks⟩ := exists_selector_of_definable (M := N) hαN (hsub Q.Pt_mem)
      (P := fun ξ y ↦ y ∈ Y ∧ ∃ A ∈ 𝒫ω, ∃ b ∈ infs M.carrier,
        ZFSet.pair ξ (ZFSet.pair (ZFSet.pair A b) y) ∈ g) (by zfdef) fun ξ hξ ↦ by
        obtain ⟨A, hA, b, hb, y, hy, he, -⟩ := hmI.mp (apply_mem_codomain hgf hξ)
        exact ⟨y, hYs hy, hy, A, hA, b, hU.subset hb, (hpr hgf hξ).mpr he.symm⟩
    obtain ⟨q, hq, hqf⟩ := exists_lower_generic M hU (he1 ▸ hα) hf hff fun ξ hξ ↦ by
      obtain ⟨A, -, y, -, h⟩ := hfs ξ hξ
      obtain ⟨A', -, b, hb, y', -, he, -⟩ := hmI.mp (apply_mem_codomain hgf hξ)
      rw [← (hpr hgf hξ).mp h] at he
      exact (ZFSet.pair_inj.mp (ZFSet.pair_inj.mp he).1).2 ▸ hb
    replace hk := closed_func_mem M hcl hU (he1 ▸ hα) Q.Pt_mem hk hkf
    let c := ZFSet.sep (fun y ↦ ∃ ξ ∈ α, ZFSet.pair ξ y ∈ k) Q.Pt
    have hPt := Q.Pt_mem
    have hc : c ∈ M.carrier := sep_mem_of_definable (by zfdef) hPt
    have hmc {y : ZFSet.{u}} : y ∈ c ↔ ∃ ξ ∈ α, y = apply k ξ := by
      refine ZFSet.mem_sep.trans ⟨fun ⟨_, ξ, hξ, h⟩ ↦ ⟨ξ, hξ, (hpr hkf hξ).mp h⟩, ?_⟩
      rintro ⟨ξ, hξ, rfl⟩
      exact ⟨apply_mem_codomain hkf hξ, ξ, hξ, (hpr hkf hξ).mpr rfl⟩
    have hcY : c ⊆ Y := fun y hy ↦ by
      obtain ⟨ξ, hξ, rfl⟩ := hmc.mp hy
      exact (hks ξ hξ).1
    have hcc : IsCountableIn N c := by
      refine isCountableIn_of_hasSurjectionIn (hsub hc) hαN ⟨k, hsub hk, ⟨fun z hz ↦ ?_, hkf.2⟩,
        fun y hy ↦ ?_⟩ (isCountableIn_of_mem_aleph1In hα)
      · obtain ⟨ξ, hξ, y, -, rfl⟩ := ZFSet.mem_prod.mp (hkf.1 hz)
        exact ZFSet.pair_mem_prod.mpr ⟨hξ, hmc.mpr ⟨ξ, hξ, (hpr hkf hξ).mp hz⟩⟩
      · obtain ⟨ξ, hξ, rfl⟩ := hmc.mp hy
        exact ⟨ξ, hξ, (hpr hkf hξ).mpr rfl⟩
    -- a member of the filter which is far from a common member of the points
    let D₀ (a : ZFSet.{u}) := ∃ A ∈ 𝒫ω, ZFSet.pair A a ∈ Q.R ∧ ∀ y ∈ c, ZFSet.pair y A ∈ Q.tab
    have hRM := Q.R_mem
    have hkM := Q.tab_mem
    have hD₀ : Definable1 M.carrier D₀ := by zfdef
    obtain ⟨a, ha, haD⟩ := hU.meets_dense (ZFSet.sep (fun a ↦ D₀ a ∨ ∀ a' ∈ infs M.carrier,
      a' ⊆ a → ¬ D₀ a') (infs M.carrier)) (sep_mem_of_definable (by zfdef [hD₀]) hi) fun a ha ↦ by
        by_cases h : ∃ a' ∈ infs M.carrier, a' ⊆ a ∧ D₀ a'
        · obtain ⟨a', ha', hs, h⟩ := h
          exact ⟨a', ZFSet.mem_sep.mpr ⟨ha', .inl h⟩, infPoset_le.mpr ⟨ha', ha, .of_subset hs⟩⟩
        · exact ⟨a, ZFSet.mem_sep.mpr ⟨ha, .inr fun a' ha' hs h' ↦ h ⟨a', ha', hs, h'⟩⟩,
            (infPoset M.carrier).le_refl a ha⟩
    obtain ⟨hai, haD⟩ := ZFSet.mem_sep.mp haD
    obtain ⟨A, hA, hAa, hAc⟩ := haD.resolve_right fun h ↦
      (hcon a ha).2 c (hsub hc) hcc hcY ((Q.inCl_iff ZFSet.sep_subset).mpr fun ⟨a', ha', hs, h'⟩ ↦
        h a' ha' hs h')
    have hb := inter_mem_generic hU hq ha
    have hbi := hU.subset hb
    obtain ⟨y, hy, hby⟩ := (hcon _ hb).1
    have hAb := Q.mono_right (infs_sub hbi) (infs_sub hai) hA
      (fun _ h ↦ (ZFSet.mem_inter.mp h).2) hAa
    have hyI : ZFSet.pair (ZFSet.pair A (q ∩ a)) y ∈ I := hmI.mpr ⟨A, hA, _, hb, y, hy, rfl, hAb,
      hby⟩
    refine ⟨_, hyI, fun ξ hξ ↦ ?_⟩
    have hgI := apply_mem_codomain hgf hξ
    refine ZFSet.mem_sep.mpr ⟨ZFSet.pair_mem_prod.mpr ⟨ZFSet.sep_subset hgI,
      ZFSet.sep_subset hyI⟩, ?_⟩
    obtain ⟨A₁, hA₁, b₁, hb₁, y₁, hy₁, he, -⟩ := hmI.mp hgI
    refine ⟨A₁, hA₁, b₁, hU.subset hb₁, y₁, hy₁, A, hA, _, hbi, y, hy, he ▸ rfl, ?_, ?_⟩
    · obtain ⟨A₂, -, y₂, -, h⟩ := hfs ξ hξ
      rw [hpr hgf hξ, he] at h
      rw [← (ZFSet.pair_inj.mp (ZFSet.pair_inj.mp h).1).2]
      exact .trans (.of_subset fun _ h ↦ (ZFSet.mem_inter.mp h).1) (hqf ξ hξ) (infs_omega hbi)
    · obtain ⟨-, A₂, -, b₂, -, h⟩ := hks ξ hξ
      rw [hpr hgf hξ, he] at h
      rw [← (ZFSet.pair_inj.mp h).2]
      exact hAc _ (hmc.mpr ⟨ξ, hξ, rfl⟩)
  -- the free sequence
  rw [he1] at hgf hgE
  have hω₁ := hsub (aleph1In_mem (M := M.carrier))
  have hgI (ξ) (hξ : ξ ∈ aleph1In M.carrier) := hmI.mp (apply_mem_codomain hgf hξ)
  choose! A hA b hb y hy he hAb hby using hgI
  obtain ⟨a, ha, haf, has⟩ := exists_selector_of_definable (M := N) hω₁ hPN
    (P := fun ξ A ↦ ∃ b ∈ infs M.carrier, ∃ y ∈ Y,
      ZFSet.pair ξ (ZFSet.pair (ZFSet.pair A b) y) ∈ g) (by zfdef) fun ξ hξ ↦
        ⟨A ξ, hA ξ hξ, b ξ, hU.subset (hb ξ hξ), y ξ, hy ξ hξ, (hpr hgf hξ).mpr (he ξ hξ).symm⟩
  obtain ⟨d, hd, hdf, hds⟩ := exists_selector_of_definable (M := N) hω₁ hPN
    (P := fun ξ b ↦ ∃ A ∈ 𝒫ω, ∃ y ∈ Y,
      ZFSet.pair ξ (ZFSet.pair (ZFSet.pair A b) y) ∈ g) (by zfdef) fun ξ hξ ↦
        ⟨b ξ, infs_sub (hU.subset (hb ξ hξ)), A ξ, hA ξ hξ, y ξ, hy ξ hξ,
          (hpr hgf hξ).mpr (he ξ hξ).symm⟩
  have haA (ξ) (hξ : ξ ∈ aleph1In M.carrier) : apply a ξ = A ξ := by
    obtain ⟨_, -, _, -, h⟩ := has ξ hξ
    rw [hpr hgf hξ, he ξ hξ] at h
    exact (ZFSet.pair_inj.mp (ZFSet.pair_inj.mp h).1).1
  have hdb (ξ) (hξ : ξ ∈ aleph1In M.carrier) : apply d ξ = b ξ := by
    obtain ⟨_, -, _, -, h⟩ := hds ξ hξ
    rw [hpr hgf hξ, he ξ hξ] at h
    exact (ZFSet.pair_inj.mp (ZFSet.pair_inj.mp h).1).2
  refine hno ⟨a, ha, d, hd, Q.isFreeSequenceOn haf hdf (fun ξ hξ ↦ ?_) fun η hη ↦
    ⟨y η, hYs (hy η hη), fun ξ hξ ↦ ⟨fun h ↦ ?_, fun h ↦ ?_⟩⟩⟩
  · rw [haA ξ hξ, hdb ξ hξ]
    exact hAb ξ hξ
  · rw [hdb ξ hξ]
    have hηo := isOrdinal_aleph1In.mem hη
    rcases (isOrdinal_aleph1In.mem hξ).mem_trichotomous hηo with h' | rfl | h'
    · have := hgE η hη ξ h'
      rw [he ξ hξ, he η hη] at this
      exact Q.mem_of_almost (hYs (hy η hη)) (hby η hη) (infs_sub (hU.subset (hb ξ hξ))) (hmE this).1
    · exact hby _ hη
    · exact (ZFSet.mem_irrefl _ (h h')).elim
  · rw [haA ξ hξ]
    have := hgE ξ hξ η h
    rw [he ξ hξ, he η hη] at this
    exact (hmE this).2

end TopologyByExample.FiniteChains
