/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.PartitionForcing.Table
import TopologyByExample.Forcing.Iteration.Splice
import TopologyByExample.Forcing.PPoint.LimitPairs

/-!
# Approximations to a function at a stage of an iteration

A slalom approximates a function given by a table, relative to a stage `k` of an iteration, when
in the extension at stage `k` any finite number of values of the function can be put into the
slalom by extending the given condition inside the quotient. If the extension at stage `k` has
the slalom property then such approximations by slaloms of any width exist.

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public section

universe u

namespace TopologyByExample.Forcing.PartitionForcing

open TransitiveModel PPointLimit

/-- A sequence of nonempty sets has a choice function in the model. -/
theorem exists_selection {W : Set ZFSet.{u}} [TransitiveModel W] {A F : ZFSet.{u}} (hA : A ∈ W)
    (hF : F ∈ W) (h : ∀ n : ℕ, ∃ y ∈ A, ZFSet.pair (zfNat n) y ∈ F) :
    ∃ h ∈ W, ∃ a : ℕ → ZFSet.{u}, (∀ n, a n ∈ A ∧ ZFSet.pair (zfNat n) (a n) ∈ F) ∧
      ∀ (n : ℕ) y, ZFSet.pair (zfNat n) y ∈ h ↔ y = a n := by
  obtain ⟨x₀, hx₀, -⟩ := h 0
  obtain ⟨e, he, hef, a, b, -, -, hab, hstep⟩ := partial_sequence (V := W) (A := A) (B := {∅}) hA
    (singleton_mem (empty_mem _)) hx₀ (ZFSet.mem_singleton.mpr rfl)
    (R := fun n _ _ c _ ↦ ZFSet.pair n c ∈ F) (by zfdef)
  have hmem (n : ℕ) : a n ∈ A ∧ b n = ∅ := by
    have := apply_mem_codomain hef (zfNat_mem_omega n)
    rw [hab] at this
    exact ⟨(ZFSet.pair_mem_prod.mp this).1, ZFSet.mem_singleton.mp (ZFSet.pair_mem_prod.mp this).2⟩
  have hent (n : ℕ) (c) : ZFSet.pair (zfNat n) (ZFSet.pair c ∅) ∈ e ↔ c = a n := by
    have hh' := isFunction_of_isFunc hef
    constructor
    · intro hc
      have := apply_eq_of_mem hh' hc
      rw [hab] at this
      exact (ZFSet.pair_inj.mp this).1.symm
    · rintro rfl
      have := pair_apply_mem hh' ((dom_eq_of_isFunc hef).symm ▸ zfNat_mem_omega n)
      rwa [hab, (hmem n).2] at this
  have hd : Definable2 W fun n y ↦ ZFSet.pair (insert n n) (ZFSet.pair y ∅) ∈ e := by zfdef
  refine ⟨_, pairSep_mem hd omega_mem hA, fun n ↦ a (n+1), fun n ↦ ⟨(hmem _).1, ?_⟩, fun n y ↦ ?_⟩
  · obtain ⟨y, hy, hF⟩ := h n
    exact hstep n ⟨y, hy, ∅, ZFSet.mem_singleton.mpr rfl, hF⟩
  · constructor
    · intro h
      obtain ⟨_, -, _, -, heq, h⟩ := ZFSet.mem_pairSep.mp h
      obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp heq
      exact (hent (n+1) y).mp h
    · rintro rfl
      exact ZFSet.mem_pairSep.mpr ⟨_, zfNat_mem_omega n, _, (hmem _).1, rfl, (hent (n+1) _).mpr rfl⟩

/-- Any finite number of values can be put into the slalom below `s`, with the projection to `k`
of the witnessing condition arbitrarily refined. -/
def App {V : Set ZFSet.{u}} [TransitiveModel V] (Q : ForcingPoset V) (D k s S : ZFSet.{u}) : Prop :=
  ∀ m ∈ ZFSet.omega.{u}, ∀ t, Q.Le t s →
    ∃ q, Q.Le q s ∧ Q.Le q (restrict t k) ∧ ∀ n ∈ m, Hit Q D q S n

/-- The approximation relation of a table is definable. -/
theorem Table.definable_app {V : Set ZFSet.{u}} [TransitiveModel V] {Q : ForcingPoset V}
    {p X D : ZFSet.{u}} (hD : Table Q p X D) : Definable3 V (App Q D) := by
  have hP := Q.P_mem
  have hh := hD.definable_hit
  have hle := definable_le Q
  have hd : Definable3 V fun k s S ↦ ∀ m ∈ ZFSet.omega.{u}, ∀ t ∈ Q.P, Q.Le t s →
      ∃ q ∈ Q.P, Q.Le q s ∧ Q.Le q (restrict t k) ∧ ∀ n ∈ m, Hit Q D q S n := by
    zfdef [hh, hle]
  refine hd.of_iff fun _ _ ↦ forall_congr' fun m ↦ imp_congr Iff.rfl (forall_congr' fun t ↦
    ⟨fun h ht ↦ ?_, fun h _ ht ↦ ?_⟩)
  · obtain ⟨q, -, h⟩ := h ht.mem_left ht
    exact ⟨q, h⟩
  · obtain ⟨q, h⟩ := h ht
    exact ⟨q, h.1.mem_left, h⟩

variable {M : CTM.{u}} {κ : ZFSet.{u}} {S : CSIterSpec M κ}
  {β k s p X D Z : ZFSet.{u}} {hβ : β ∈ insert κ κ} {hk : k ∈ insert κ κ}
  {G : Set ZFSet.{u}}

/-- An approximation is realised in the generic extension. -/
theorem App.generic (hb : k ⊆ β) (hD : Table (P S hβ) p X D) (hZ : Z ∈ M.carrier)
    (h : App (P S hβ) D k s Z) (hs : s ∈ (P S hβ).P)
    (hG : IsGeneric (P S hk) G) (hg : restrict s k ∈ G) {m : ZFSet.{u}} (hm : m ∈ ZFSet.omega) :
    ∃ q, (P S hβ).Le q s ∧ restrict q k ∈ G ∧ ∀ n ∈ m, Hit (P S hβ) D q Z n := by
  have hP := (P S hβ).P_mem
  have hh := hD.definable_hit
  have hle := definable_le (P S hβ)
  have hle' := definable_le (P S hk)
  have hsV : s ∈ M.carrier := trans hP hs
  have hkV := csIter_mem_M S hk
  have hmV : m ∈ M.carrier := trans omega_mem hm
  obtain ⟨t, ht, ⟨q, -, hqs, htq, hq⟩, -⟩ := hG.meets_definable_denseBelow hg
    (Q := fun t ↦ ∃ q ∈ (P S hβ).P, (P S hβ).Le q s ∧ (P S hk).Le t (restrict q k) ∧
      ∀ n ∈ m, Hit (P S hβ) D q Z n) (by zfdef [hh, hle, hle']) (fun v hv hvs ↦ by
      obtain ⟨hc, he, hcs, -⟩ := csIterConcat_props S hk hβ hb hv hs hvs
      obtain ⟨q, hqs, hqt, hq⟩ := h m hm _ hcs
      rw [he] at hqt
      have hqv := proj_le hk hqt hv
      exact ⟨_, hqv.mem_left, hqv, q, hqs.mem_left, hqs, .refl hqv.mem_left, hq⟩)
  exact ⟨q, hqs, hG.upward ht htq.mem_right htq, hq⟩

/-- Finite approximations in the generic extension come from a single condition. -/
theorem exists_app_of_generic (hb : k ⊆ β) (hD : Table (P S hβ) p X D) (hZ : Z ∈ M.carrier)
    (hs : s ∈ (P S hβ).P) (hG : IsGeneric (P S hk) G) (hg : restrict s k ∈ G)
    (ha : ∀ m ∈ ZFSet.omega, ∃ q, (P S hβ).Le q s ∧ restrict q k ∈ G ∧
      ∀ n ∈ m, Hit (P S hβ) D q Z n) :
    ∃ r, (P S hβ).Le r s ∧ restrict r k ∈ G ∧ App (P S hβ) D k r Z := by
  have hP := (P S hβ).P_mem
  have hh := hD.definable_hit
  have hle := definable_le (P S hβ)
  have hle' := definable_le (P S hk)
  have hsV : s ∈ M.carrier := trans hP hs
  have hkV := csIter_mem_M S hk
  obtain ⟨u, hu, hus, hd⟩ := simultaneous_dense hG hg omega_mem
    (R := fun m t ↦ ∃ q ∈ (P S hβ).P, (P S hβ).Le q s ∧ (P S hk).Le t (restrict q k) ∧
      ∀ n ∈ m, Hit (P S hβ) D q Z n) (by zfdef [hh, hle, hle'])
    (fun _ _ _ ⟨q, hq, hqs, htq, h⟩ _ hv ↦ ⟨q, hq, hqs, hv.trans htq, h⟩) (fun m hm ↦ by
      obtain ⟨q, hqs, hq, h⟩ := ha m hm
      exact ⟨_, hq, q, hqs.mem_left, hqs, .refl (hG.subset hq), h⟩)
  obtain ⟨-, he, hrs, hru⟩ := csIterConcat_props S hk hβ hb hus.mem_left hs hus
  refine ⟨_, hrs, he.symm ▸ hu, fun m hm t ht ↦ ?_⟩
  have htu := csIter_le_restrict S hk hβ ht
  rw [he] at htu
  obtain ⟨v, hv, q, hq, hqs, hvq, h⟩ := hd m hm _ htu
  obtain ⟨-, he', hwq, hwv⟩ := csIterConcat_props S hk hβ hb hvq.mem_left hq hvq
  refine ⟨_, ?_, hwv.trans (lift_le hβ hb hv), fun n hn ↦ (h n hn).below hwq⟩
  refine CSIter.le_concat S hk hβ hb hus (hwq.trans hqs) ?_
  rw [he']
  exact hv.trans htu

/-- In the extension at stage `k` there is a function whose values are decided, step by step, by
conditions of the quotient. -/
theorem exists_run (hb : k ⊆ β) (hD : Table (P S hβ) p X D) (hs : (P S hβ).Le s p)
    (hG : IsGeneric (P S hk) G) (hg : restrict s k ∈ G) :
    ∃ f ∈ (M.extend _ hG).carrier, ZFSet.IsFunc ZFSet.omega X f ∧ ∀ m : ℕ, ∃ q,
      (P S hβ).Le q s ∧ restrict q k ∈ G ∧ ∀ n < m, ∃ x, ZFSet.pair (zfNat n) x ∈ f ∧
        ZFSet.pair q (ZFSet.pair (zfNat n) x) ∈ D := by
  have hVW : M.carrier ⊆ (M.extend _ hG).carrier := subset_genericExtension _ hG.one_mem
  have hP := hVW (P S hβ).P_mem
  have hL := hVW (P S hβ).le_mem
  have hDW := hVW hD.mem
  have hX := hVW hD.set
  have hkW := hVW (csIter_mem_M S hk)
  have hGW : genericSet (P S hk) G ∈ (M.extend _ hG).carrier :=
    genericSet_mem_genericExtension _ hG.toIsFilter
  have hgs {t} : t ∈ genericSet (P S hk) G ↔ t ∈ G := mem_genericSet hG.subset
  obtain ⟨h, hh, hhf, a, b, ha0, hb0, hab, hstep⟩ := partial_sequence
    (V := (M.extend _ hG).carrier) (A := (P S hβ).P) (B := {∅}) hP (singleton_mem (empty_mem _))
    hs.mem_left (ZFSet.mem_singleton.mpr rfl) (R := fun n a _ c _ ↦ ZFSet.pair c a ∈ (P S hβ).le ∧
      restrict c k ∈ genericSet (P S hk) G ∧ ∃ x ∈ X, ZFSet.pair c (ZFSet.pair n x) ∈ D) (by zfdef)
  have hinv (i : ℕ) : (P S hβ).Le (a i) s ∧ restrict (a i) k ∈ G ∧
      (P S hβ).Le (a (i+1)) (a i) ∧ restrict (a (i+1)) k ∈ G ∧
      ∃ x ∈ X, ZFSet.pair (a (i+1)) (ZFSet.pair (zfNat i) x) ∈ D := by
    have key (i : ℕ) (h₁ : (P S hβ).Le (a i) s) (h₂ : restrict (a i) k ∈ G) :
        (P S hβ).Le (a (i+1)) (a i) ∧ restrict (a (i+1)) k ∈ G ∧
        ∃ x ∈ X, ZFSet.pair (a (i+1)) (ZFSet.pair (zfNat i) x) ∈ D := by
      have hle := definable_le (P S hβ)
      have hle' := definable_le (P S hk)
      have hPm := (P S hβ).P_mem
      have hDm := hD.mem
      have hXm := hD.set
      have hkm := csIter_mem_M S hk
      have ham : a i ∈ M.carrier := trans hPm h₁.mem_left
      have hiM : zfNat.{u} i ∈ M.carrier := trans omega_mem (zfNat_mem_omega i)
      have := hstep i (by
        obtain ⟨t, ht, ⟨q, -, hqs, htq, x, hx, hq⟩, -⟩ := hG.meets_definable_denseBelow h₂
          (Q := fun t ↦ ∃ q ∈ (P S hβ).P, (P S hβ).Le q (a i) ∧ (P S hk).Le t (restrict q k) ∧
            ∃ x ∈ X, ZFSet.pair q (ZFSet.pair (zfNat i) x) ∈ D) (by zfdef [hle, hle'])
          (fun v hv hvs ↦ by
            obtain ⟨hc, he, hcs, -⟩ := csIterConcat_props S hk hβ hb hv h₁.mem_left hvs
            obtain ⟨q, hq, x, hx⟩ := hD.dense _ (zfNat_mem_omega i) _ (hcs.trans (h₁.trans hs))
            have hqv := csIter_le_restrict S hk hβ hq
            rw [he] at hqv
            exact ⟨_, hqv.mem_left, hqv, q, hq.mem_left, hq.trans hcs, .refl hqv.mem_left, x,
              (hD.sub _ _ _ hx).2.2, hx⟩)
        exact ⟨q, hqs.mem_left, ∅, ZFSet.mem_singleton.mpr rfl, hqs,
          hgs.mpr (hG.upward ht htq.mem_right htq), x, hx, hq⟩)
      exact ⟨this.1, hgs.mp this.2.1, this.2.2⟩
    have h : (P S hβ).Le (a i) s ∧ restrict (a i) k ∈ G := by
      induction i with
      | zero => rw [ha0]; exact ⟨.refl hs.mem_left, hg⟩
      | succ i ih =>
        have := key i ih.1 ih.2
        exact ⟨this.1.trans ih.1, this.2.1⟩
    exact ⟨h.1, h.2, key i h.1 h.2⟩
  have hbe (i : ℕ) : b i = ∅ := by
    have := apply_mem_codomain hhf (zfNat_mem_omega i)
    rw [hab] at this
    exact ZFSet.mem_singleton.mp (ZFSet.pair_mem_prod.mp this).2
  have hent (i : ℕ) (c) : ZFSet.pair (zfNat i) (ZFSet.pair c ∅) ∈ h ↔ c = a i := by
    have hh' := isFunction_of_isFunc hhf
    constructor
    · intro hc
      have := apply_eq_of_mem hh' hc
      rw [hab] at this
      exact (ZFSet.pair_inj.mp this).1.symm
    · rintro rfl
      have := pair_apply_mem hh' ((dom_eq_of_isFunc hhf).symm ▸ zfNat_mem_omega i)
      rwa [hab, hbe] at this
  let f := ZFSet.pairSep (fun n x ↦ ∃ c ∈ (P S hβ).P, ZFSet.pair (insert n n) (ZFSet.pair c ∅) ∈ h ∧
    ZFSet.pair c (ZFSet.pair n x) ∈ D) ZFSet.omega X
  have hf : f ∈ (M.extend _ hG).carrier := pairSep_mem (by zfdef) omega_mem hX
  have hfi (n : ℕ) (x) : ZFSet.pair (zfNat n) x ∈ f ↔
      ZFSet.pair (a (n+1)) (ZFSet.pair (zfNat n) x) ∈ D := by
    constructor
    · intro h
      obtain ⟨_, -, _, -, heq, c, -, hc, h⟩ := ZFSet.mem_pairSep.mp h
      obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp heq
      obtain rfl := (hent (n+1) c).mp hc
      exact h
    · intro h
      exact ZFSet.mem_pairSep.mpr ⟨_, zfNat_mem_omega n, _, (hD.sub _ _ _ h).2.2, rfl, _,
        (hinv n).2.2.1.mem_left, (hent (n+1) _).mpr rfl, h⟩
  refine ⟨f, hf, ⟨fun z hz ↦ ?_, fun n hn ↦ ?_⟩, fun m ↦ ⟨a m, (hinv m).1, (hinv m).2.1, ?_⟩⟩
  · obtain ⟨n, hn, y, hy, rfl, -⟩ := ZFSet.mem_pairSep.mp hz
    exact ZFSet.pair_mem_prod.mpr ⟨hn, hy⟩
  · obtain ⟨n, rfl⟩ := mem_omega_iff.mp hn
    obtain ⟨x, hx, h⟩ := (hinv n).2.2.2.2
    exact ⟨x, (hfi _ _).mpr h, fun y hy ↦ hD.uniq _ _ _ _ ((hfi _ _).mp hy) h⟩
  · intro n hn
    obtain ⟨x, hx, h⟩ := (hinv n).2.2.2.2
    refine ⟨x, (hfi _ _).mpr h, ?_⟩
    have hmono : ∀ j, (P S hβ).Le (a (n+1+j)) (a (n+1)) := fun j ↦ by
      induction j with
      | zero => exact .refl (hinv n).2.2.1.mem_left
      | succ j ih => exact (hinv _).2.2.1.trans ih
    obtain ⟨j, rfl⟩ := Nat.exists_eq_add_of_le (Nat.succ_le_iff.mpr hn)
    exact hD.down _ _ _ _ h (hmono j)

/-- If the extension at stage `k` has the slalom property, there are approximations by slaloms of
any width. -/
theorem Slalom.exists_app (hb : k ⊆ β) (hD : Table (P S hβ) p X D) (hs : (P S hβ).Le s p)
    (hG : IsGeneric (P S hk) G) (hg : restrict s k ∈ G)
    (hsl : Slalom M.carrier (M.extend _ hG).carrier) {c : ℕ → ℕ} {γ : ZFSet.{u}}
    (hc : Width M.carrier c γ) (hcg : Grows c) (h1 : ∀ n, 1 ≤ c n) :
    ∃ r, (P S hβ).Le r s ∧ restrict r k ∈ G ∧ ∃ Z, Slim M.carrier X c Z ∧
      App (P S hβ) D k r Z := by
  obtain ⟨f, hf, hfun, h⟩ := exists_run hb hD hs hG hg
  obtain ⟨Z, hZ, hfZ⟩ := hsl c γ hc hcg h1 X hD.set f hf hfun
  obtain ⟨r, hr, hrG, ha⟩ := exists_app_of_generic hb hD hZ.mem hs.mem_left hG hg (fun m hm ↦ by
    obtain ⟨m, rfl⟩ := mem_omega_iff.mp hm
    obtain ⟨q, hqs, hq, h⟩ := h m
    refine ⟨q, hqs, hq, fun n hn t ht ↦ ?_⟩
    obtain ⟨n, hnm, rfl⟩ := mem_zfNat_nat_iff.mp hn
    obtain ⟨x, hxf, hx⟩ := h n hnm
    exact ⟨t, .refl ht.mem_left, x, hD.down _ _ _ _ hx ht, hfZ hxf⟩)
  exact ⟨r, hr, hrG, Z, hZ, ha⟩

end TopologyByExample.Forcing.PartitionForcing
