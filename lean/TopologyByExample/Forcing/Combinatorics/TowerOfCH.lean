/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Combinatorics.InfiniteSets
import TopologyByExample.Forcing.Combinatorics.BoundingNumber
import TopologyByExample.Forcing.PPoint.Recursion
import TopologyByExample.Forcing.PartitionForcing.Definability

/-!
# Towers of length `ω₁`

* `not_isCountableIn_of_isTowerIn`: no tower has countable length, since a countable sequence which
  decreases modulo finite sets has an infinite pseudointersection.
* `exists_thin_subset`: an infinite subset of `ω` has an infinite subset whose gaps are longer than
  a given function requires.
* `boundingNumberEqAleph1In_implies_towerNumberEqAleph1In`: if a transitive model has an unbounded
  family of `ℵ₁` functions, it has a tower of length `ω₁`.
* `chIn_implies_towerNumberEqAleph1In`: this holds under the continuum hypothesis.

The tower is built by recursion. The sets chosen so far have an infinite pseudointersection. A
subset of it with long gaps is chosen for the next function of the unbounded family. If the infinite
set `S` were almost contained in all sets of the tower, the function which maps `n` to the second
member of `S` above `n` would bound the family.

This file was written by Gemini (Google's AI model) and Claude (Anthropic's AI model) working under
the direction of David R. MacIver.
-/

public section

universe u

namespace TopologyByExample.Forcing

open TransitiveModel

variable {M : Set ZFSet.{u}} [TransitiveModel M]

/-- Every tower in `M` has uncountable length in `M`. -/
theorem not_isCountableIn_of_isTowerIn {κ T : ZFSet.{u}} (hκM : κ ∈ M) (hTM : T ∈ M)
    (hT : IsTowerIn M κ T) : ¬ IsCountableIn M κ := fun hc ↦ by
  obtain ⟨ho, -, hi, hd, hmax⟩ := hT
  obtain ⟨P, hP, hPi, hPd⟩ := exists_pseudointersection_of_decreasing hκM ho hc hTM hi
    fun β hβ γ hγ ↦ (hd γ (ho.mem_trans hγ hβ) β hβ hγ).1
  obtain ⟨α, hα, h⟩ := hmax P ((mem_powersetIn omega_mem).mpr ⟨hP, hPi.1⟩) hPi
  exact h (hPd α hα)

/-- Under `CH` every tower in `M` has length at least `𝔠`. -/
theorem chIn_implies_towerNumberEqContinuumIn (hCH : CHIn M) : TowerNumberEqContinuumIn M := by
  intro κ hκM hκOrd ⟨T, hTM, hT⟩
  have hunc : ¬ IsCountableIn M κ := not_isCountableIn_of_isTowerIn hκM hTM hT
  have h1sub : aleph1In M ⊆ κ := by
    rcases ZFSet.IsOrdinal.mem_trichotomous (isOrdinal_aleph1In (M := M)) hκOrd with hlt | rfl | hgt
    · exact hκOrd.isTransitive _ hlt
    · exact fun _ h => h
    · exact (hunc (isCountableIn_of_mem_aleph1In hgt)).elim
  exact hasInjectionIn_trans (TransitiveModel.powersetIn_mem TransitiveModel.omega_mem)
    aleph1In_mem hκM hCH (hasInjectionIn_of_subset aleph1In_mem h1sub)

/-- Each infinite subset of `ω` has an infinite subset `A` such that for `a < b` in `A` the values
of a given function up to `a` are less than `b`. -/
theorem exists_thin_subset {S f : ZFSet.{u}} (hS : S ∈ M) (hSi : IsInfiniteSubOmega S)
    (hf : f ∈ omegaFunsIn M) : ∃ A ∈ M, A ⊆ S ∧ IsInfiniteSubOmega A ∧
      ∀ a ∈ A, ∀ b ∈ A, a ∈ b → ∀ i ∈ ZFSet.omega.{u}, i ⊆ a → apply f i ∈ b := by
  have hw : ZFSet.omega.{u} ∈ M := omega_mem
  have hfM := trans omegaFunsIn_mem hf
  have hfv {i : ZFSet.{u}} (hi : i ∈ ZFSet.omega.{u}) :=
    apply_mem_codomain (mem_omegaFunsIn.mp hf).2 hi
  have htr {a b c : ZFSet.{u}} (hc : c ∈ ZFSet.omega.{u}) (h1 : a ∈ b) (h2 : b ∈ c) : a ∈ c :=
    (isOrdinal_omega.mem hc).isTransitive.mem_trans h1 h2
  obtain ⟨s₀, hs₀, -⟩ := hSi.2 ∅ ZFSet.omega_zero
  let R (n r y : ZFSet.{u}) : Prop := ∀ k ∈ n, ∀ a ∈ S, ZFSet.pair k a ∈ r →
    a ∈ y ∧ ∀ i ∈ ZFSet.omega.{u}, i ⊆ a → apply f i ∈ y
  obtain ⟨x, hx, hxf, hxR⟩ := exists_recursion_of_definable hw isOrdinal_omega hS hs₀ (R := R)
    (by zfdef)
  have hxv {n : ZFSet.{u}} (hn : n ∈ ZFSet.omega.{u}) := apply_mem_codomain hxf hn
  have hxp {n a : ZFSet.{u}} (h : ZFSet.pair n a ∈ x) : apply x n = a :=
    apply_eq_of_mem (isFunction_of_isFunc hxf) h
  -- finitely many values are bounded
  have hbf (j : ℕ) : ∃ v ∈ ZFSet.omega.{u}, ∀ i ∈ zfNat j, apply f i ∈ v := by
    induction j with
    | zero => exact ⟨∅, ZFSet.omega_zero, fun i hi ↦ (ZFSet.notMem_empty i hi).elim⟩
    | succ j ih =>
      obtain ⟨v, hv, h⟩ := ih
      obtain ⟨N, hN, hmax⟩ := omega_max hv (hfv (zfNat_mem_omega j))
      have h1 := hmax _ (ZFSet.omega_succ hN) (ZFSet.mem_insert _ _)
      refine ⟨_, ZFSet.omega_succ hN, fun i hi ↦ ?_⟩
      rcases ZFSet.mem_insert_iff.mp hi with rfl | hi
      · exact h1.2
      · exact htr (ZFSet.omega_succ hN) (h i hi) h1.1
  have hbx (j : ℕ) : ∃ v ∈ ZFSet.omega.{u}, ∀ k ∈ zfNat j, apply x k ∈ v ∧
      ∀ i ∈ ZFSet.omega.{u}, i ⊆ apply x k → apply f i ∈ v := by
    induction j with
    | zero => exact ⟨∅, ZFSet.omega_zero, fun i hi ↦ (ZFSet.notMem_empty i hi).elim⟩
    | succ j ih =>
      obtain ⟨v, hv, h⟩ := ih
      obtain ⟨m, hm⟩ := mem_omega_iff.mp (hSi.1 (hxv (zfNat_mem_omega j)))
      obtain ⟨w, hw', hwf⟩ := hbf (m + 1)
      obtain ⟨N, hN, hmax⟩ := omega_max hv hw'
      obtain ⟨N', hN', hmax'⟩ := omega_max hN (zfNat_mem_omega m)
      have h2 := hmax' _ (ZFSet.omega_succ hN') (ZFSet.mem_insert _ _)
      have h1 := hmax _ (ZFSet.omega_succ hN') h2.1
      refine ⟨_, ZFSet.omega_succ hN', fun k hk ↦ ?_⟩
      rcases ZFSet.mem_insert_iff.mp hk with rfl | hk
      · refine ⟨hm ▸ h2.2, fun i hi him ↦ htr (ZFSet.omega_succ hN') (hwf i ?_) h1.2⟩
        obtain ⟨l, rfl⟩ := mem_omega_iff.mp hi
        rw [hm] at him
        exact zfNat_mem_iff.mpr (Nat.lt_succ_of_le (zfNat_subset_iff.mp him))
      · exact ⟨htr (ZFSet.omega_succ hN') (h k hk).1 h1.1,
          fun i hi hik ↦ htr (ZFSet.omega_succ hN') ((h k hk).2 i hi hik) h1.1⟩
  have key {n : ZFSet.{u}} (hn : n ∈ ZFSet.omega.{u}) {k : ZFSet.{u}} (hk : k ∈ n) :
      apply x k ∈ apply x n ∧ ∀ i ∈ ZFSet.omega.{u}, i ⊆ apply x k → apply f i ∈ apply x n := by
    have hkw := isOrdinal_omega.isTransitive.mem_trans hk hn
    refine hxR n hn ?_ k hk _ (hxv hkw) (mem_restrict.mpr ⟨pair_apply_mem (isFunction_of_isFunc hxf)
      ((dom_eq_of_isFunc hxf).symm ▸ hkw), k, hk, _, rfl⟩)
    obtain ⟨j, rfl⟩ := mem_omega_iff.mp hn
    obtain ⟨v, hv, h⟩ := hbx j
    obtain ⟨y, hy, hvy⟩ := hSi.2 v hv
    refine ⟨y, hy, fun k hk a _ ha ↦ ?_⟩
    obtain rfl := hxp (mem_restrict.mp ha).1
    exact ⟨htr (hSi.1 hy) (h k hk).1 hvy, fun i hi hia ↦ htr (hSi.1 hy) ((h k hk).2 i hi hia) hvy⟩
  have hge (n : ZFSet.{u}) : n ∈ ZFSet.omega.{u} → n ⊆ apply x n := by
    induction n using ZFSet.inductionOn with
    | _ n ih =>
      intro hn k hk
      have hkw := isOrdinal_omega.isTransitive.mem_trans hk hn
      have h1 := (key hn hk).1
      rcases (isOrdinal_omega.mem hkw).mem_trichotomous (isOrdinal_omega.mem (hSi.1 (hxv hkw)))
        with h | h | h
      · exact htr (hSi.1 (hxv hn)) h h1
      · exact h ▸ h1
      · exact (ZFSet.mem_irrefl _ (ih k hk hkw h)).elim
  refine ⟨ZFSet.sep (fun a ↦ ∃ n ∈ ZFSet.omega.{u}, a = apply x n) S,
    sep_mem_of_definable (by zfdef) hS, ZFSet.sep_subset,
    ⟨fun a ha ↦ hSi.1 (ZFSet.mem_sep.mp ha).1, fun N hN ↦ ?_⟩, fun a ha b hb hab ↦ ?_⟩
  · have hN' := ZFSet.omega_succ hN
    exact ⟨_, ZFSet.mem_sep.mpr ⟨hxv hN', _, hN', rfl⟩, hge _ hN' (ZFSet.mem_insert _ _)⟩
  · obtain ⟨-, k, hk, rfl⟩ := ZFSet.mem_sep.mp ha
    obtain ⟨-, n, hn, rfl⟩ := ZFSet.mem_sep.mp hb
    rcases (isOrdinal_omega.mem hk).mem_trichotomous (isOrdinal_omega.mem hn) with h | rfl | h
    · exact (key hn h).2
    · exact (ZFSet.mem_irrefl _ hab).elim
    · exact (ZFSet.mem_asymm hab (key hk h).1).elim

/-- **The tower number is at most the bounding number**, for the value `ℵ₁`: a model with an
unbounded family of `ℵ₁` functions has a tower of length `ω₁`. -/
theorem boundingNumberEqAleph1In_implies_towerNumberEqAleph1In
    (hB : BoundingNumberEqAleph1In M) : TowerNumberEqAleph1In M := by
  have hw : ZFSet.omega.{u} ∈ M := omega_mem
  have h1 : aleph1In M ∈ M := aleph1In_mem
  have hpw := powersetIn_mem (M := M) hw
  obtain ⟨F, hF, hFi, hFs, hFu⟩ := hB
  obtain ⟨f₀, hf₀, -⟩ := hFu (idFunc ZFSet.omega) (mem_omegaFunsIn.mpr ⟨idFunc_mem hw,
    (isBijection_idFunc _).1.1⟩)
  obtain ⟨e, he, hef, hes⟩ := hasSurjectionIn_of_hasInjectionIn hF h1 hf₀ hFi
  let I := ZFSet.sep IsInfiniteSubOmega (powersetIn M ZFSet.omega)
  have hI : I ∈ M := sep_mem_of_definable (by unfold IsInfiniteSubOmega; zfdef) hpw
  have hIm {y : ZFSet.{u}} : y ∈ I ↔ y ∈ M ∧ IsInfiniteSubOmega y :=
    ZFSet.mem_sep.trans ⟨fun h ↦ ⟨((mem_powersetIn hw).mp h.1).1, h.2⟩,
      fun h ↦ ⟨(mem_powersetIn hw).mpr ⟨h.1, h.2.1⟩, h.2⟩⟩
  have hwI : ZFSet.omega.{u} ∈ I := hIm.mpr ⟨hw, fun _ h ↦ h,
    fun N hN ↦ ⟨_, ZFSet.omega_succ hN, ZFSet.mem_insert _ _⟩⟩
  let R (α r y : ZFSet.{u}) : Prop := (∀ β ∈ α, ∀ z ∈ I, ZFSet.pair β z ∈ r →
    AlmostSubset y z ∧ ¬ AlmostSubset z y) ∧
      ∀ a ∈ y, ∀ b ∈ y, a ∈ b → ∀ i ∈ ZFSet.omega.{u}, i ⊆ a → apply (apply e α) i ∈ b
  obtain ⟨T, hT, hTf, hTR⟩ := exists_recursion_of_definable h1 isOrdinal_aleph1In hI hwI (R := R)
    (by unfold R AlmostSubset; zfdef)
  have hTv {α : ZFSet.{u}} (hα : α ∈ aleph1In M) := hIm.mp (apply_mem_codomain hTf hα)
  have hTr {α β : ZFSet.{u}} (hα : α ∈ aleph1In M) (hβ : β ∈ α) :
      ZFSet.pair β (apply T β) ∈ restrict T α := mem_restrict.mpr ⟨pair_apply_mem
    (isFunction_of_isFunc hTf) ((dom_eq_of_isFunc hTf).symm ▸
      isOrdinal_aleph1In.isTransitive.mem_trans hβ hα), β, hβ, _, rfl⟩
  have key (α : ZFSet.{u}) : α ∈ aleph1In M → R α (restrict T α) (apply T α) := by
    induction α using ZFSet.inductionOn with
    | _ α ih =>
      intro hα
      have h1t {β : ZFSet.{u}} (hβ : β ∈ α) := isOrdinal_aleph1In.isTransitive.mem_trans hβ hα
      have hfr : ZFSet.IsFunc α (powersetIn M ZFSet.omega) (restrict T α) := by
        refine ⟨fun p hp ↦ ?_, fun β hβ ↦ ⟨_, hTr hα hβ, fun y hy ↦
          (apply_eq_of_mem (isFunction_of_isFunc hTf) (mem_restrict.mp hy).1).symm⟩⟩
        obtain ⟨hp, β, hβ, y, rfl⟩ := mem_restrict.mp hp
        exact ZFSet.pair_mem_prod.mpr ⟨hβ, (ZFSet.mem_sep.mp
          (ZFSet.pair_mem_prod.mp (hTf.1 hp)).2).1⟩
      have hra {β : ZFSet.{u}} (hβ : β ∈ α) : apply (restrict T α) β = apply T β :=
        apply_eq_of_mem (isFunction_of_isFunc hfr) (hTr hα hβ)
      -- a sequence of countable length is not a tower
      obtain ⟨P, hP, hPT⟩ : ∃ P ∈ I, ∀ β ∈ α, AlmostSubset P (apply T β) := by
        by_contra! hno
        refine not_isCountableIn_of_isTowerIn (trans h1 hα) (restrict_mem hT (trans h1 hα))
          ⟨isOrdinal_aleph1In.mem hα, hfr, fun β hβ ↦ hra hβ ▸ (hTv (h1t hβ)).2,
            fun β hβ γ hγ hβγ ↦ ?_, fun P hP hPi ↦ ?_⟩ (isCountableIn_of_mem_aleph1In hα)
        · rw [hra hβ, hra hγ]
          exact (ih γ hγ (h1t hγ)).1 β hβγ _ (apply_mem_codomain hTf (h1t hβ)) (hTr (h1t hγ) hβγ)
        · obtain ⟨β, hβ, h⟩ := hno P (ZFSet.mem_sep.mpr ⟨hP, hPi⟩)
          exact ⟨β, hβ, hra hβ ▸ h⟩
      obtain ⟨hP, hPi⟩ := hIm.mp hP
      obtain ⟨P₀, hP₀, P₁, -, h0, h1', hd, hi0, hi1⟩ := exists_disjoint_infinite_split hP hPi
      obtain ⟨y, hy, hyP, hyi, hyt⟩ := exists_thin_subset hP₀ hi0
        (hFs (apply_mem_codomain hef hα))
      refine hTR α hα ⟨y, hIm.mpr ⟨hy, hyi⟩, fun β hβ z _ hz ↦ ?_, hyt⟩
      obtain rfl := apply_eq_of_mem (isFunction_of_isFunc hTf) (mem_restrict.mp hz).1
      have hP {Y : ZFSet.{u}} (hY : Y ⊆ P) (hi : IsInfiniteSubOmega Y) :
          AlmostSubset Y (apply T β) := (AlmostSubset.of_subset hY).trans (hPT β hβ) hi.1
      exact ⟨hP (hyP.trans h0) hyi, fun h ↦ hi1.not_almostSubset_of_inter hd
        (((hP h1' hi1).trans h hi1.1).trans (.of_subset hyP) hi1.1) (.of_subset fun _ h ↦ h)⟩
  refine ⟨T, hT, isOrdinal_aleph1In, ⟨fun p hp ↦ ?_, hTf.2⟩, fun α hα ↦ (hTv hα).2,
    fun α hα β hβ hαβ ↦ (key β hβ).1 α hαβ _ (apply_mem_codomain hTf hα) (hTr hβ hαβ),
    fun S hS hSi ↦ ?_⟩
  · obtain ⟨β, hβ, y, hy, rfl⟩ := ZFSet.mem_prod.mp (hTf.1 hp)
    exact ZFSet.pair_mem_prod.mpr ⟨hβ, (ZFSet.mem_sep.mp hy).1⟩
  by_contra! hno
  have hSM := ((mem_powersetIn hw).mp hS).1
  -- the function which maps a number to the second member of the set above it
  obtain ⟨g, hg, hgf, hgS⟩ := exists_selector_of_definable (M := M) (I := ZFSet.omega)
    (B := ZFSet.omega) (P := fun n v ↦ v ∈ S ∧ ∃ a ∈ S, n ∈ a ∧ a ∈ v) hw hw (by zfdef)
    fun n hn ↦ by
      obtain ⟨a, ha, h1⟩ := hSi.2 n hn
      obtain ⟨b, hb, h2⟩ := hSi.2 a (hSi.1 ha)
      exact ⟨b, hSi.1 hb, hb, a, ha, h1, h2⟩
  obtain ⟨f, hf, hfg⟩ := hFu g (mem_omegaFunsIn.mpr ⟨hg, hgf⟩)
  obtain ⟨α, hα, hαf⟩ := hes f hf
  obtain rfl := apply_eq_of_mem (isFunction_of_isFunc hef) hαf
  obtain ⟨N, hN, h⟩ := hno α hα
  refine hfg ⟨N, hN, fun n hn hNn ↦ ?_⟩
  obtain ⟨hb, a, ha, hna, hab⟩ := hgS n hn
  have hbw := isOrdinal_omega.mem (hSi.1 hb)
  have haw := isOrdinal_omega.mem (hSi.1 ha)
  have hNa : N ∈ a := by
    obtain ⟨i, rfl⟩ := mem_omega_iff.mp hN
    obtain ⟨j, rfl⟩ := mem_omega_iff.mp hn
    obtain ⟨k, rfl⟩ := mem_omega_iff.mp (hSi.1 ha)
    exact zfNat_mem_iff.mpr ((zfNat_subset_iff.mp hNn).trans_lt (zfNat_mem_iff.mp hna))
  exact hbw.isTransitive _ ((key α hα).2 a (h a ha hNa) _
    (h _ hb (hbw.isTransitive.mem_trans hNa hab)) hab n hn (haw.isTransitive _ hna))

/-- The continuum hypothesis gives a tower of length `ω₁`. -/
theorem chIn_implies_towerNumberEqAleph1In (hCH : CHIn M) : TowerNumberEqAleph1In M :=
  boundingNumberEqAleph1In_implies_towerNumberEqAleph1In (chIn_implies_boundingNumberEqAleph1In hCH)

end TopologyByExample.Forcing
