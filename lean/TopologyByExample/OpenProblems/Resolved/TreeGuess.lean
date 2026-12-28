/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.OpenProblems.Resolved.TreeDensity
public import TopologyByExample.OpenProblems.Resolved.TreeClosed
import TopologyByExample.Forcing.Internal.DependentChoice

/-!
# Guessing functions into `ω₁` on the generic tree

Let `d` assign a countable ordinal to every row of the generic tree. Then there is a countable
height `δ` such that below `δ` every row agrees with a row at which `d` has a value less than `δ`.
To prove this, build a descending sequence of conditions, each deciding the values of `d` at the
indices of the previous one, and take the limit.

This file was written by Claude Opus 5.6 (Anthropic's AI model) working under the direction of
Deklan Webster.
-/

@[expose] public section

universe u

namespace TopologyByExample.OpenProblems.Resolved.LuzinTree

open Forcing

variable {M : Set ZFSet.{u}} [TransitiveModel M] {κ : ZFSet.{u}}

/-- The condition `u` is a witness for the pair of `a` and `ξ`. -/
def Wit (M : Set ZFSet.{u}) (F a ξ u : ZFSet.{u}) : Prop :=
  ∃ w ∈ M, ZFSet.pair (ZFSet.pair a ξ) w ∈ F ∧ u ∈ w

/-- The condition `p` decides a value at `a`, or it excludes all values. -/
def Dec (P : ForcingPoset M) (F p a : ZFSet.{u}) : Prop :=
  (∃ A ∈ M, ∃ δ ∈ M, ∃ s ∈ M, p = tr A δ s ∧ ∃ ξ ∈ δ, ∃ u ∈ P.P, Wit M F a ξ u ∧ P.Le p u) ∨
    ∀ ξ ∈ aleph1In M, ∀ u ∈ P.P, Wit M F a ξ u → ¬ ∃ r ∈ P.P, P.Le r p ∧ P.Le r u

theorem definable_dec (P : ForcingPoset M) {F : ZFSet.{u}} (hF : F ∈ M) :
    Definable2 M (Dec P F) := by
  have h1 : aleph1In M ∈ M := aleph1In_mem
  have hP := P.P_mem
  have hle := definable_le P
  unfold Dec tr Wit
  zfdef [hle]

variable {F p q a : ZFSet.{u}}

theorem Dec.mono (hκ : κ ∈ M) (h0 : ∅ ∈ κ) (h : Dec (treePoset M κ hκ h0) F p a)
    (hq : (treePoset M κ hκ h0).Le q p) : Dec (treePoset M κ hκ h0) F q a := by
  rcases h with ⟨A, -, δ, -, s, -, rfl, ξ, hξ, u, hu, hw, hle⟩ | h
  · obtain ⟨A', δ', s', rfl, h'⟩ := exists_of_mem_P hκ h0 hq.mem_left
    exact .inl ⟨A', h'.mem hκ, δ', h'.height_mem, s', h'.2.2.2.1, rfl, ξ,
      ((le_iff hκ h0).mp hq).2.2.2.1 hξ, u, hu, hw, hq.trans hle⟩
  · exact .inr fun ξ hξ u hu hw ⟨r, hr, h1, h2⟩ ↦ h ξ hξ u hu hw ⟨r, hr, h1.trans hq, h2⟩

theorem exists_dec (hκ : κ ∈ M) (h0 : ∅ ∈ κ) (hp : p ∈ (treePoset M κ hκ h0).P) (a : ZFSet.{u}) :
    ∃ q, (treePoset M κ hκ h0).Le q p ∧ Dec (treePoset M κ hκ h0) F q a := by
  by_cases h : ∀ ξ ∈ aleph1In M, ∀ u ∈ (treePoset M κ hκ h0).P, Wit M F a ξ u →
      ¬ ∃ r ∈ (treePoset M κ hκ h0).P, (treePoset M κ hκ h0).Le r p ∧ (treePoset M κ hκ h0).Le r u
  · exact ⟨p, .refl hp, .inr h⟩
  push Not at h
  obtain ⟨ξ, hξ, u, hu, hw, r, hr, hrp, hru⟩ := h
  obtain ⟨A, δ, s, rfl, hc⟩ := exists_of_mem_P hκ h0 hr
  obtain ⟨δ', h1, h2, h3⟩ := exists_height hc hξ
  have hle := (le_iff hκ h0).mpr ⟨h1, hc, h2⟩
  exact ⟨_, hle.trans hrp, .inl ⟨A, h1.mem hκ, δ', h1.height_mem, s, h1.2.2.2.1, rfl, ξ, h3, u, hu,
    hw, hle.trans hru⟩⟩

/-- A descending sequence obtained from a definable relation which refines the order. -/
theorem exists_chain (hκ : κ ∈ M) (h0 : ∅ ∈ κ) (hp : p ∈ (treePoset M κ hκ h0).P)
    {R : ZFSet.{u} → ZFSet.{u} → ZFSet.{u} → Prop} (hR : Definable3 M R)
    (h : ∀ k ∈ ZFSet.omega, ∀ x ∈ (treePoset M κ hκ h0).P,
      ∃ y, (treePoset M κ hκ h0).Le y x ∧ R k x y) :
    ∃ A δ s, IsCond M κ A δ s ∧ (treePoset M κ hκ h0).Le (tr A δ s) p ∧
      ∃ f : ℕ → ZFSet.{u}, f 0 = p ∧ (∀ k, R (zfNat k) (f k) (f (k + 1))) ∧
        (∀ k, (treePoset M κ hκ h0).Le (tr A δ s) (f k)) ∧
        ∀ a ∈ A, ∃ k A' δ' s', f k = tr A' δ' s' ∧ a ∈ A' := by
  have hle := definable_le (treePoset M κ hκ h0)
  obtain ⟨f, hf, hF, hf0, hfR⟩ := exists_sequence_of_definable (treePoset M κ hκ h0).P_mem hp
    (R := fun k x y ↦ (treePoset M κ hκ h0).Le y x ∧ R k x y) (by zfdef [hle, hR])
    fun k hk x hx ↦ by
      obtain ⟨y, hy, h'⟩ := h k hk x hx
      exact ⟨y, hy.mem_left, hy, h'⟩
  obtain ⟨A, δ, s, hc, hl, hn⟩ := exists_limit hκ h0 hf hF
    fun k ↦ (hfR (zfNat k) (zfNat_mem_omega k)).1
  exact ⟨A, δ, s, hc, hf0 ▸ hl 0, fun k ↦ apply f (zfNat k), hf0,
    fun k ↦ (hfR (zfNat k) (zfNat_mem_omega k)).2, hl, hn⟩

/-- A condition can be extended to decide the values at all of its indices. -/
theorem exists_dec_all (hκ : κ ∈ M) (h0 : ∅ ∈ κ) (hF : F ∈ M) {A δ s : ZFSet.{u}}
    (h : IsCond M κ A δ s) : ∃ q, (treePoset M κ hκ h0).Le q (tr A δ s) ∧
      ∀ a ∈ A, Dec (treePoset M κ hκ h0) F q a := by
  have hA := h.mem hκ
  rcases (isCountableIn_iff_empty_or_surj hA).mp (h.countable hκ) with rfl | ⟨e, he, hef, hes⟩
  · exact (ZFSet.notMem_empty _ h.2.1).elim
  have hD := definable_dec (treePoset M κ hκ h0) hF
  obtain ⟨A', δ', s', hc, hle, f, -, hR, hl, -⟩ := exists_chain hκ h0 ((mem_P hκ h0).mpr h)
    (R := fun k _ y ↦ ∀ a ∈ A, ZFSet.pair k a ∈ e → Dec (treePoset M κ hκ h0) F y a)
    (by zfdef [hD]) fun k hk x hx ↦ by
      obtain ⟨y, hy, hd⟩ := exists_dec (F := F) hκ h0 hx (apply e k)
      exact ⟨y, hy, fun a _ hka ↦ apply_eq_of_mem (isFunction_of_isFunc hef) hka ▸ hd⟩
  refine ⟨_, hle, fun a ha ↦ ?_⟩
  obtain ⟨k, hk, hka⟩ := hes a ha
  obtain ⟨n, rfl⟩ := mem_omega_iff.mp hk
  exact (hR n a ha hka).mono hκ h0 (hl _)

/-- There is an extension which decides the values at all of its own indices. -/
theorem exists_closed (hκ : κ ∈ M) (h0 : ∅ ∈ κ) (hF : F ∈ M)
    (hp : p ∈ (treePoset M κ hκ h0).P) :
    ∃ A δ s, IsCond M κ A δ s ∧ (treePoset M κ hκ h0).Le (tr A δ s) p ∧
      ∀ a ∈ A, Dec (treePoset M κ hκ h0) F (tr A δ s) a := by
  have hD := definable_dec (treePoset M κ hκ h0) hF
  obtain ⟨A, δ, s, hc, hle, f, -, hR, hl, hn⟩ := exists_chain hκ h0 hp
    (R := fun _ x y ↦ ∀ A ∈ M, ∀ δ ∈ M, ∀ s ∈ M, x = ZFSet.pair (ZFSet.pair A δ) s →
      ∀ a ∈ A, Dec (treePoset M κ hκ h0) F y a)
    (by zfdef [hD]) fun k hk x hx ↦ by
      obtain ⟨A, δ, s, rfl, h⟩ := exists_of_mem_P hκ h0 hx
      obtain ⟨y, hy, hd⟩ := exists_dec_all hκ h0 hF h
      refine ⟨y, hy, fun A' _ δ' _ s' _ he a ha ↦ hd a ?_⟩
      exact (tr_inj.mp (he : tr A δ s = tr A' δ' s')).1 ▸ ha
  refine ⟨A, δ, s, hc, hle, fun a ha ↦ ?_⟩
  obtain ⟨k, A', δ', s', he, ha'⟩ := hn a ha
  have h' := (mem_P hκ h0).mp (he ▸ (hl k).mem_right)
  exact (hR k A' (h'.mem hκ) δ' h'.height_mem s' h'.2.2.2.1 he a ha').mono hκ h0 (hl _)

/-- For every function from the rows to `ω₁` there is a countable height below which every row
agrees with a row at which the function has a smaller value. -/
theorem gen_guess {hκ : κ ∈ M} {h0 : ∅ ∈ κ} {G : Set ZFSet.{u}} {E d : ZFSet.{u}}
    (hG : IsGeneric (treePoset M κ hκ h0) G) (hE : ∀ z, z ∈ E ↔ InGen G z) (hF : F ∈ M)
    (hff : ZFSet.IsFunc (ZFSet.prod κ (aleph1In M)) (antichainsIn M (treePoset M κ hκ h0)) F)
    (hd : ∀ x ∈ ZFSet.prod κ (aleph1In M), x ∈ d ↔ ∃ u ∈ apply F x, u ∈ G)
    (ht : ∀ a ∈ κ, ∃ ξ ∈ aleph1In M, ZFSet.pair a ξ ∈ d) :
    ∃ δ ∈ aleph1In M, ∀ b ∈ κ, ∃ a ∈ κ, ∃ ξ ∈ δ, ZFSet.pair a ξ ∈ d ∧ Agr E δ a b := by
  have hD := definable_dec (treePoset M κ hκ h0) hF
  have hfn := isFunction_of_isFunc hff
  have hwit {a ξ u : ZFSet.{u}} (ha : a ∈ κ) (hξ : ξ ∈ aleph1In M) :
      Wit M F a ξ u ↔ u ∈ apply F (ZFSet.pair a ξ) := by
    have hx := ZFSet.pair_mem_prod.mpr ⟨ha, hξ⟩
    constructor
    · rintro ⟨w, -, hw, hu⟩
      exact (apply_eq_of_mem hfn hw).symm ▸ hu
    · exact fun hu ↦ ⟨_, TransitiveModel.trans (antichainsIn_mem _) (apply_mem_codomain hff hx),
        pair_apply_mem hfn ((dom_eq_of_isFunc hff).symm ▸ hx), hu⟩
  obtain ⟨r, hr, A, -, δ, -, s, -, rfl, hdec⟩ := CohenSymmetry.meets_of_cofinal hG
    (Q := fun r ↦ ∃ A ∈ M, ∃ δ ∈ M, ∃ s ∈ M, r = ZFSet.pair (ZFSet.pair A δ) s ∧
      ∀ a ∈ A, Dec (treePoset M κ hκ h0) F r a)
    (by zfdef [hD]) fun q hq ↦ by
      obtain ⟨A, δ, s, hc, hle, h⟩ := exists_closed hκ h0 hF (hG.subset hq)
      exact ⟨_, (mem_P hκ h0).mpr hc, hle, A, hc.mem hκ, δ, hc.height_mem, s, hc.2.2.2.1, rfl, h⟩
  have hc := (mem_P hκ h0).mp (hG.subset hr)
  refine ⟨δ, hc.2.2.1, fun b hb ↦ ?_⟩
  obtain ⟨a, ha, hab⟩ := gen_row hG hE hr hb
  have haκ := hc.sub hκ ha
  refine ⟨a, haκ, ?_⟩
  rcases hdec a ha with ⟨A', -, δ', -, s', -, he, ξ, hξ, u, hu, hw, hle⟩ | hno
  · obtain ⟨rfl, rfl, rfl⟩ := tr_inj.mp (he : tr A δ s = tr A' δ' s')
    have hξ1 := hc.sub_height hξ
    exact ⟨ξ, hξ, (hd _ (ZFSet.pair_mem_prod.mpr ⟨haκ, hξ1⟩)).mpr
      ⟨u, (hwit haκ hξ1).mp hw, hG.upward hr hu hle⟩, hab⟩
  · obtain ⟨ξ, hξ, hz⟩ := ht a haκ
    obtain ⟨u, hu, huG⟩ := (hd _ (ZFSet.pair_mem_prod.mpr ⟨haκ, hξ⟩)).mp hz
    obtain ⟨t, htG, h1, h2⟩ := hG.directed hr huG
    exact (hno ξ hξ u (hG.subset huG) ((hwit haκ hξ).mpr hu) ⟨t, hG.subset htG, h1, h2⟩).elim

end TopologyByExample.OpenProblems.Resolved.LuzinTree
