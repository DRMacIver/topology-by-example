/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.OneSidedCoding.Extend
import TopologyByExample.Forcing.Internal.Selector
import TopologyByExample.Forcing.PartitionForcing.Definability
import TopologyByExample.Forcing.TreeIteration.SouslinDistributive
import Mathlib.Order.Filter.Finite

/-!
# The extension step of the one-sided coding in a countable submodel

Let `N` be a countable elementary submodel with height `δ` and `p` a condition in `N`. Suppose that
`D ∈ N` is a relation such that for each `K` some extension `r` of `p` without new values up to `K`
satisfies `(K, r) ∈ D`. Then for almost all points `K` of the set `B δ` of the tower there is such a
condition `r` in `N` which has no values on `B δ` beyond `K`.

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing.OneSidedCoding

open TransitiveModel PartitionForcing PPointLimit
open BoundedQSet (Ev ev_iff Has Free IsCode IsTower Has.mono Free.mono definable_has definable_free
  empty_mem_two one_mem_two one_ne_empty mem_two not_free)

/-- The condition `r` has no new values up to `K`. -/
def Keeps (e p r K : ZFSet.{u}) : Prop :=
  ∀ k ∈ ZFSet.omega.{u}, k ⊆ K → Free e p k → Free e r k

/-- The condition `s` is defined up to `K`. -/
def Total (e s K : ZFSet.{u}) : Prop := ∀ k ∈ ZFSet.omega.{u}, k ⊆ K → ¬Free e s k

/-- The condition `r` extends `p` without new values up to `K`, satisfies `D`, and has no values on
the row `i` of `B` beyond `z`. -/
def Fits (B e p D i K z r : ZFSet.{u}) : Prop :=
  r ⊆ p ∧ Keeps e p r K ∧ ZFSet.pair K r ∈ D ∧
    ∀ k ∈ ZFSet.omega.{u}, z ⊆ k → ZFSet.pair i k ∈ B → Free e r k

/-- The condition `s` follows `r` with zeros between `K` and `m`, and is defined almost everywhere
on the row `l` of `A`. New values beyond `m` are only on this row, and beyond `m'`. -/
def Follows (A e r K m m' l s : ZFSet.{u}) : Prop :=
  s ⊆ r ∧ Keeps e r s K ∧ (∀ k ∈ m, K ∈ k → Free e r k → Has e s k ∅) ∧
    (∀ k ∈ ZFSet.omega.{u}, m ⊆ k → (ZFSet.pair l k ∈ A → k ∈ m') → Free e r k → Free e s k) ∧
    Ev fun k ↦ ZFSet.pair l k ∈ A → ¬Free e s k

/-- The operations for finding conditions inside a submodel. -/
structure StepClosed (V : Set ZFSet.{u}) [TransitiveModel V] (N C A B e : ZFSet.{u}) : Prop where
  first : ClosedSections N (aleph1In V) [C, powersetIn V (ZFSet.prod ZFSet.omega C)] fun ν ↦
    ∀ K ∈ ZFSet.omega.{u}, ∃ z ∈ ZFSet.omega.{u}, ∃ r ∈ C, Fits B e (ν 1) (ν 2) (ν 0) K z r
  second : ClosedSections N (aleph1In V)
    [aleph1In V, C, powersetIn V (ZFSet.prod ZFSet.omega C)] fun ν ↦
      Ev fun x ↦ ZFSet.pair (ν 0) x ∈ B → ∃ z ∈ ZFSet.omega.{u},
        (∃ r ∈ C, Fits B e (ν 2) (ν 3) (ν 1) x z r) ∧
          ∀ y ∈ ZFSet.omega.{u}, ZFSet.pair (ν 0) y ∈ B → x ∈ y → z ⊆ y
  third : ClosedSections N C
    [ZFSet.omega, ZFSet.omega, aleph1In V, C, powersetIn V (ZFSet.prod ZFSet.omega C)] fun ν ↦
      Fits B e (ν 4) (ν 5) (ν 3) (ν 2) (ν 1) (ν 0)
  fourth : ClosedSections N C [aleph1In V, ZFSet.omega, ZFSet.omega, ZFSet.omega, C] fun ν ↦
      Follows A e (ν 5) (ν 4) (ν 3) (ν 2) (ν 1) (ν 0)

/-- A single parameter makes all operations available. -/
theorem exists_stepCode {V : Set ZFSet.{u}} [TransitiveModel V] {C A B e : ZFSet.{u}} (hC : C ∈ V)
    (hA : A ∈ V) (hB : B ∈ V) (he : e ∈ V) :
    ∃ c ∈ V, ∀ θ N, Model V θ N → c ∈ N → StepClosed V N C A B e := by
  have h1 := aleph1In_mem (M := V)
  have hω := omega_mem (M := V)
  have h0 := empty_mem V
  have hP := powersetIn_mem (prod_mem hω hC)
  have hh := definable_has he
  have hf := definable_free he
  obtain ⟨T₁, h₁, hT₁⟩ := code_sections (V := V)
    (domains := [C, powersetIn V (ZFSet.prod ZFSet.omega C)]) h1 (by simp [hC, hP])
    (R := fun ν ↦ ∀ K ∈ ZFSet.omega.{u}, ∃ z ∈ ZFSet.omega.{u}, ∃ r ∈ C,
      Fits B e (ν 1) (ν 2) (ν 0) K z r)
    (by unfold Fits Keeps; zfdef [hh, hf])
  obtain ⟨T₂, h₂, hT₂⟩ := code_sections (V := V)
    (domains := [aleph1In V, C, powersetIn V (ZFSet.prod ZFSet.omega C)]) h1
    (by simp [hC, hP, h1])
    (R := fun ν ↦ Ev fun x ↦ ZFSet.pair (ν 0) x ∈ B → ∃ z ∈ ZFSet.omega.{u},
        (∃ r ∈ C, Fits B e (ν 2) (ν 3) (ν 1) x z r) ∧
          ∀ y ∈ ZFSet.omega.{u}, ZFSet.pair (ν 0) y ∈ B → x ∈ y → z ⊆ y)
    (by unfold Fits Keeps Ev; zfdef [hh, hf])
  obtain ⟨T₃, h₃, hT₃⟩ := code_sections (V := V) (domains := [ZFSet.omega, ZFSet.omega,
      aleph1In V, C, powersetIn V (ZFSet.prod ZFSet.omega C)]) hC (by simp [hC, hP, h1, hω])
    (R := fun ν ↦ Fits B e (ν 4) (ν 5) (ν 3) (ν 2) (ν 1) (ν 0))
    (by unfold Fits Keeps; zfdef [hh, hf])
  obtain ⟨T₄, h₄, hT₄⟩ := code_sections (V := V) (domains := [aleph1In V, ZFSet.omega,
      ZFSet.omega, ZFSet.omega, C]) hC (by simp [hC, h1, hω])
    (R := fun ν ↦ Follows A e (ν 5) (ν 4) (ν 3) (ν 2) (ν 1) (ν 0))
    (by unfold Follows Keeps Ev; zfdef [hh, hf])
  refine ⟨_, pair_mem h₁ (pair_mem h₂ (pair_mem h₃ h₄)), fun θ N hm hN ↦ ?_⟩
  obtain ⟨n₁, hN⟩ := hm.unpair hN
  obtain ⟨n₂, hN⟩ := hm.unpair hN
  obtain ⟨n₃, n₄⟩ := hm.unpair hN
  exact ⟨hT₁ θ N hm n₁, hT₂ θ N hm n₂, hT₃ θ N hm n₃, hT₄ θ N hm n₄⟩

variable {V : Set ZFSet.{u}} [TransitiveModel V] {B A e Y p r D l θ N : ZFSet.{u}}

/-- Keeping the free places is transitive. -/
theorem Keeps.trans {K q : ZFSet.{u}} (h : Keeps e p q K) (h' : Keeps e q r K) : Keeps e p r K :=
  fun k hk hkK hf ↦ h' k hk hkK (h k hk hkK hf)

namespace Setting

variable (S : Setting V B A e Y)

include S

/-- One index serves for conditions belonging to all numbers. -/
private theorem exists_index (hp : p ∈ Cnd V B A e Y) (hD : D ∈ V)
    (h : ∀ K : ℕ, ∃ r ∈ Cnd V B A e Y, r ⊆ p ∧ Keeps e p r (zfNat K) ∧
      ZFSet.pair (zfNat K) r ∈ D) :
    ∃ i ∈ aleph1In V, ∀ K ∈ ZFSet.omega.{u}, ∃ z ∈ ZFSet.omega.{u}, ∃ r ∈ Cnd V B A e Y,
      Fits B e p D i K z r := by
  have hω := omega_mem (M := V)
  have hC := S.memC
  have hpV := trans hC hp
  have hB := S.memB
  have hh := definable_has S.meme
  have hf := definable_free S.meme
  obtain ⟨α, hα, hb⟩ := exists_countable_bound (N := V) hω isCountableIn_omega
    (R := fun K i ↦ ∃ z ∈ ZFSet.omega.{u}, ∃ r ∈ Cnd V B A e Y, Fits B e p D i K z r)
    (by unfold Fits Keeps; zfdef [hh, hf]) fun K hK ↦ by
      obtain ⟨K, rfl⟩ := mem_omega_iff.mp hK
      obtain ⟨r, hr, hrp, hrK, hrD⟩ := h K
      obtain ⟨i, hi, hir⟩ := S.exists_free hr
      obtain ⟨z, hz⟩ := Filter.eventually_atTop.mp hir
      refine ⟨i, hi, _, zfNat_mem_omega z, r, hr, hrp, hrK, hrD, fun k hk hzk hkB ↦ ?_⟩
      obtain ⟨k, rfl⟩ := mem_omega_iff.mp hk
      exact hz k (zfNat_subset_iff.mp hzk) hkB
  refine ⟨α, hα, fun K hK ↦ ?_⟩
  obtain ⟨i, hi, z, hz, r, hr, hrp, hrK, hrD, hir⟩ := hb K hK
  obtain ⟨z, rfl⟩ := mem_omega_iff.mp hz
  obtain ⟨z', hz'⟩ := Filter.eventually_atTop.mp (S.index_mono (p := r) hα (.inr hi)
    (Filter.eventually_atTop.mpr ⟨z, fun k hk ↦ hir _ (zfNat_mem_omega k)
      (zfNat_subset_iff.mpr hk)⟩))
  refine ⟨_, zfNat_mem_omega z', r, hr, hrp, hrK, hrD, fun k hk hzk hkB ↦ ?_⟩
  obtain ⟨k, rfl⟩ := mem_omega_iff.mp hk
  exact hz' k (zfNat_subset_iff.mp hzk) hkB

/-- **The extension step.** For almost all points `K` of the set of the tower at the height of `N`
the extension can be found in `N` without values on this set beyond `K`. -/
theorem exists_step (hm : Model V θ N) (hcl : StepClosed V N (Cnd V B A e Y) A B e)
    (hp : p ∈ Cnd V B A e Y) (hpN : p ∈ N) (hDN : D ∈ N)
    (hD : D ⊆ ZFSet.prod ZFSet.omega (Cnd V B A e Y))
    (h : ∀ K : ℕ, ∃ r ∈ Cnd V B A e Y, r ⊆ p ∧ Keeps e p r (zfNat K) ∧
      ZFSet.pair (zfNat K) r ∈ D) :
    ∀ᶠ K : ℕ in Filter.atTop, ZFSet.pair (Model.height V N) (zfNat K) ∈ B →
      ∃ r ∈ N, r ∈ Cnd V B A e Y ∧ r ⊆ p ∧ Keeps e p r (zfNat K) ∧ ZFSet.pair (zfNat K) r ∈ D ∧
        ∀ k : ℕ, K < k → ZFSet.pair (Model.height V N) (zfNat k) ∈ B → Free e r (zfNat k) := by
  have hω := omega_mem (M := V)
  have hC := S.memC
  have hωN {n : ZFSet.{u}} (hn : n ∈ ZFSet.omega) : n ∈ N := elemSubmodel_omega_subset hm.mem
    hm.regular hm.omega hm.elem.2.2 ⟨p, hpN⟩ hn
  have hDV := hm.trans hDN
  have hDP : D ∈ powersetIn V (ZFSet.prod ZFSet.omega (Cnd V B A e Y)) :=
    (mem_powersetIn (prod_mem hω hC)).mpr ⟨hDV, hD⟩
  have hδ := hm.height_mem
  -- the index of all conditions
  obtain ⟨i, hiN, hi⟩ := hm.pick (hcl.first [p, D] (.cons ⟨hpN, hp⟩ (.cons ⟨hDN, hDP⟩ .nil))) (by
    obtain ⟨i, hi, h⟩ := S.exists_index hp hDV h
    exact ⟨i, ZFSet.mem_sep.mpr ⟨hi, h⟩⟩)
  obtain ⟨hi1, hi⟩ := ZFSet.mem_sep.mp hi
  replace hi : ∀ K ∈ ZFSet.omega.{u}, ∃ z ∈ ZFSet.omega.{u}, ∃ r ∈ Cnd V B A e Y,
    Fits B e p D i K z r := hi
  -- a row with gaps longer than the bounds
  obtain ⟨j, hjN, hj⟩ := hm.pick (hcl.second [i, p, D] (.cons ⟨hiN, hi1⟩ (.cons ⟨hpN, hp⟩
    (.cons ⟨hDN, hDP⟩ .nil)))) (by
      have hiV := hm.trans hiN
      have hpV := hm.trans hpN
      have hB := S.memB
      have hh := definable_has S.meme
      have hf := definable_free S.meme
      obtain ⟨g, hg, hgf, hgs⟩ := exists_selector_of_definable (P := fun x z ↦
        ∃ r ∈ Cnd V B A e Y, Fits B e p D i x z r) hω hω
        (by unfold Fits Keeps; zfdef [hh, hf]) hi
      obtain ⟨j, hj, m, hm, hjg⟩ := S.tower.2.2.2.2 g hg hgf
      refine ⟨j, ZFSet.mem_sep.mpr ⟨hj, m, hm, fun x hx hmx hxB ↦ ⟨_, apply_mem_codomain hgf hx,
        hgs x hx, fun y hy hyB hxy ↦ ?_⟩⟩⟩
      exact (isOrdinal_omega.mem hy).isTransitive _ (hjg x hx hmx hxB y hy hyB hxy _
        (apply_mem_codomain hgf hx) (pair_apply_mem (isFunction_of_isFunc hgf)
          ((dom_eq_of_isFunc hgf).symm ▸ hx))))
  obtain ⟨hj1, hj⟩ := ZFSet.mem_sep.mp hj
  replace hj : Ev fun x ↦ ZFSet.pair j x ∈ B → ∃ z ∈ ZFSet.omega.{u},
        (∃ r ∈ Cnd V B A e Y, Fits B e p D i x z r) ∧
          ∀ y ∈ ZFSet.omega.{u}, ZFSet.pair j y ∈ B → x ∈ y → z ⊆ y := hj
  have hrow {i} (hiN : i ∈ N) (hi : i ∈ aleph1In V) :=
    ev_iff.mp (S.tower.1 _ hδ i (ZFSet.mem_inter.mpr ⟨hiN, hi⟩))
  obtain ⟨a, ha⟩ := Filter.eventually_atTop.mp ((hrow hiN hi1).and ((hrow hjN hj1).and
    (ev_iff.mp hj)))
  filter_upwards [Filter.eventually_ge_atTop a] with K haK hKB
  have hKω := zfNat_mem_omega.{u} K
  obtain ⟨-, hKj, hz⟩ := ha K haK
  obtain ⟨z, hzω, hz, hgap⟩ := hz (hKj hKB)
  obtain ⟨r, hrN, hr⟩ := hm.pick (hcl.third [z, zfNat K, i, p, D] (.cons ⟨hωN hzω, hzω⟩
    (.cons ⟨hωN hKω, hKω⟩ (.cons ⟨hiN, hi1⟩ (.cons ⟨hpN, hp⟩ (.cons ⟨hDN, hDP⟩ .nil)))))) (by
      obtain ⟨r, hr, h⟩ := hz
      exact ⟨r, ZFSet.mem_sep.mpr ⟨hr, h⟩⟩)
  obtain ⟨hr, hrp, hrK, hrD, hrz⟩ := ZFSet.mem_sep.mp hr
  replace hrz : ∀ k ∈ ZFSet.omega.{u}, z ⊆ k → ZFSet.pair i k ∈ B → Free e r k := hrz
  refine ⟨r, hrN, hr, hrp, hrK, hrD, fun k hKk hkB ↦ ?_⟩
  obtain ⟨h₁, h₂, -⟩ := ha k (by omega)
  exact hrz _ (zfNat_mem_omega k) (hgap _ (zfNat_mem_omega k) (h₂ hkB) (zfNat_mem_iff.mpr hKk))
    (h₁ hkB)

/-- A condition can be followed by zeros and then be extended on a row of `A`. -/
private theorem exists_follows (hr : r ∈ Cnd V B A e Y) (hl : l ∈ aleph1In V) (K m m' : ℕ) :
    ∃ s ∈ Cnd V B A e Y, Follows A e r (zfNat K) (zfNat (max m (K + 1)))
      (zfNat (max m' (max m (K + 1)))) l s := by
  have hω := omega_mem (M := V)
  have hn (n : ℕ) : zfNat.{u} n ∈ V := trans hω (zfNat_mem_omega n)
  obtain ⟨q, hq, hqr, hqf, hq0⟩ := S.exists_fill hr (hn (K + 1)) (empty_mem V) (max m (K + 1))
  obtain ⟨s, hs, hsq, hsf, hsl⟩ := S.exists_decide hq (hn (max m' (max m (K + 1)))) hl fun _ h ↦ h
  refine ⟨s, hs, fun _ h ↦ hqr (hsq h), fun k hk hkK hf ↦ ?_, fun k hk hKk hf ↦ ?_,
    fun k hk hmk hkl hf ↦ hsf k hk hkl (hqf k (.inr fun h ↦ ?_) hf hk), ev_iff.mpr hsl⟩
  · obtain ⟨k, rfl⟩ := mem_omega_iff.mp hk
    have hkK := zfNat_subset_iff.mp hkK
    exact hsf _ hk (fun _ ↦ zfNat_mem_iff.mpr (by omega))
      (hqf _ (.inl (zfNat_mem_iff.mpr (by omega))) hf hk)
  · obtain ⟨k, hk, rfl⟩ := mem_zfNat_nat_iff.mp hk
    have hKk := zfNat_mem_iff.mp hKk
    exact ((hq0 _ hk (fun h ↦ absurd (zfNat_mem_iff.mp h) (by omega)) hf).2
      (ZFSet.notMem_empty _)).mono hsq
  · exact ZFSet.mem_irrefl _ (hmk h)

/-- If a condition of the submodel has no values on the row of the tower at its height beyond `K`,
then in the submodel we can follow it by zeros up to a given number and then define it on a row of
`A`, such that new values on the row of the tower are zeros at a bounded set of places. -/
theorem exists_followed (hm : Model V θ N) (hcl : StepClosed V N (Cnd V B A e Y) A B e)
    (hr : r ∈ Cnd V B A e Y) (hrN : r ∈ N) (hl : l ∈ aleph1In V) (hlN : l ∈ N) {K : ℕ}
    (hrK : ∀ k : ℕ, K < k → ZFSet.pair (Model.height V N) (zfNat k) ∈ B → Free e r (zfNat k))
    (m : ℕ) :
    ∃ M : ℕ, ∃ s ∈ N, s ∈ Cnd V B A e Y ∧ s ⊆ r ∧ Keeps e r s (zfNat K) ∧
      (∀ k : ℕ, K < k → k < m → Free e r (zfNat k) → Has e s (zfNat k) ∅) ∧
      (∀ᶠ k : ℕ in Filter.atTop, ZFSet.pair l (zfNat k) ∈ A → ¬Free e s (zfNat k)) ∧
      (∀ k : ℕ, K < k → ZFSet.pair (Model.height V N) (zfNat k) ∈ B →
        ¬Has e s (zfNat k) (zfNat 1)) ∧
      ∀ k : ℕ, M ≤ k → ZFSet.pair (Model.height V N) (zfNat k) ∈ B → Free e s (zfNat k) := by
  have hωN (n : ℕ) : zfNat.{u} n ∈ N ∧ zfNat.{u} n ∈ ZFSet.omega := ⟨elemSubmodel_omega_subset
    hm.mem hm.regular hm.omega hm.elem.2.2 ⟨r, hrN⟩ (zfNat_mem_omega n), zfNat_mem_omega n⟩
  obtain ⟨m', hm'⟩ := Filter.eventually_atTop.mp (ev_iff.mp (S.tower.2.2.1 _ hm.height_mem l
    (ZFSet.mem_inter.mpr ⟨hlN, hl⟩)))
  obtain ⟨s, hsN, hs⟩ := hm.pick (hcl.fourth [l, zfNat (max m' (max m (K + 1))),
    zfNat (max m (K + 1)), zfNat K, r] (.cons ⟨hlN, hl⟩ (.cons (hωN _) (.cons (hωN _)
      (.cons (hωN _) (.cons ⟨hrN, hr⟩ .nil)))))) (by
        obtain ⟨s, hs, h⟩ := S.exists_follows hr hl K m m'
        exact ⟨s, ZFSet.mem_sep.mpr ⟨hs, h⟩⟩)
  obtain ⟨hs, hsr, hsK, hs0, hsf, hsl⟩ := ZFSet.mem_sep.mp hs
  replace hs0 : ∀ k ∈ zfNat (max m (K + 1)), zfNat K ∈ k → Free e r k → Has e s k ∅ := hs0
  replace hsf : ∀ k ∈ ZFSet.omega.{u}, zfNat (max m (K + 1)) ⊆ k →
    (ZFSet.pair l k ∈ A → k ∈ zfNat (max m' (max m (K + 1)))) → Free e r k → Free e s k := hsf
  have hfree (k : ℕ) (hk : max m (K + 1) ≤ k)
      (hkB : ZFSet.pair (Model.height V N) (zfNat k) ∈ B) : Free e s (zfNat k) := by
    refine hsf _ (zfNat_mem_omega k) (zfNat_subset_iff.mpr hk) (fun hkA ↦ ?_)
      (hrK k (by omega) hkB)
    by_contra hlt
    exact hm' k (by have := mt zfNat_mem_iff.mpr hlt; omega) hkA hkB
  refine ⟨max m (K + 1), s, hsN, hs, hsr, hsK, fun k hKk hkm hf ↦ hs0 _
    (zfNat_mem_iff.mpr (by omega)) (zfNat_mem_iff.mpr hKk) hf, ev_iff.mp hsl,
    fun k hKk hkB h ↦ ?_, hfree⟩
  rcases lt_or_ge k (max m (K + 1)) with hk | hk
  · exact S.single hs (zfNat_mem_omega k) (hs0 _ (zfNat_mem_iff.mpr hk) (zfNat_mem_iff.mpr hKk)
      (hrK k hKk hkB)) h
  · exact hfree k hk hkB _ one_mem_two h

end Setting

end TopologyByExample.Forcing.OneSidedCoding
