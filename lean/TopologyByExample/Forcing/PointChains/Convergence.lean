/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.PointChains.Sample

/-!
# Limits of subsequences in one family

Restrict sequential compactness of products to the one-coordinate case.
A limit of the sequence of test-avoiding points still avoids the tests.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public noncomputable section

universe u

namespace TopologyByExample.Forcing.PointProduct.Single

open TransitiveModel TreePoset PPointLimit

variable {V : Set ZFSet.{u}} [TransitiveModel V] {Q : ForcingPoset V}
variable {K T J σ a b t : ZFSet.{u}}

/-- Convergence to the point with neighbourhoods specified by the rows of `t`. -/
@[expose] def Converges (σ a t : ZFSet.{u}) : Prop :=
  ∀ k ∈ ZFSet.omega, ∃ m ∈ ZFSet.omega, ∀ l ∈ a, m ∈ l →
    NearIn (apply σ l) fun j ↦ ZFSet.pair k j ∈ t

/-- Convergence expressed as a bounded formula. -/
@[expose] def ConvAt (σ a t T w : ZFSet.{u}) : Prop :=
  ∀ k ∈ w, ∃ m ∈ w, ∀ l ∈ a, m ∈ l →
    ∃ x ∈ T, ZFSet.pair l x ∈ σ ∧ ∃ i ∈ w, ∀ j ∈ w, ZFSet.pair i j ∈ x → ZFSet.pair k j ∈ t

theorem pure_convAt (σ a t T w : ℕ) :
    PureDelta0 fun ρ : ℕ → ZFSet.{u} ↦ ConvAt (ρ σ) (ρ a) (ρ t) (ρ T) (ρ w) :=
  PureDelta0.ball w (.bex (w + 1) (.ball (a + 2) ((PureDelta0.mem 1 0).imp
    (.bex (T + 3) ((PureDelta0.pair_mem 1 0 (σ + 4)).and
      (.bex (w + 4) (.ball (w + 5) ((PureDelta0.pair_mem 1 0 2).imp
        (PureDelta0.pair_mem 5 0 (t + 6))))))))))

theorem convAt_iff (hs : Sample V T J K σ) (ha : a ⊆ ZFSet.omega) :
    ConvAt σ a t T ZFSet.omega ↔ Converges σ a t := by
  refine ⟨fun h k hk ↦ ?_, fun h k hk ↦ ?_⟩
  · obtain ⟨m, hm, h⟩ := h k hk
    refine ⟨m, hm, fun l hl hml ↦ ?_⟩
    obtain ⟨x, _, hx, h⟩ := h l hl hml
    rw [apply_eq_of_mem (isFunction_of_isFunc hs.1) hx]
    exact h
  · obtain ⟨m, hm, h⟩ := h k hk
    exact ⟨m, hm, fun l hl hml ↦ ⟨_, (hs.mem (ha hl)).1, hs.pair (ha hl), h l hl hml⟩⟩

theorem Converges.thin (h : Converges σ a t) (hb : b ⊆ ZFSet.omega)
    (hs : ∃ m ∈ ZFSet.omega, ∀ l ∈ b, m ∈ l → l ∈ a) : Converges σ b t := by
  intro k hk
  obtain ⟨m, hm, h⟩ := h k hk
  obtain ⟨n, hn, hn'⟩ := hs
  obtain ⟨r, hr, hr'⟩ := exists_omega_bound_finite (T := {m, n}) (Set.toFinite _)
    (by rintro _ (rfl | rfl) <;> assumption)
  refine ⟨r, hr, fun l hl hrl ↦ ?_⟩
  have ht := (isOrdinal_omega.mem (hb hl)).isTransitive _ hrl
  exact h l (hn' l hl (ht (hr' _ (.inr rfl)))) (ht (hr' _ (.inl rfl)))

namespace Diagram

variable (A : Diagram Q)

theorem exists_lift (ht : t ∈ A.points) :
    ∃ y ∈ pts V {∅} A.τ, Picks y ∅ t := by
  have hx := A.single.fams.index_mem
  have h : Picks (ZFSet.prod {∅} t) ∅ t :=
    fun _ _ ↦ ZFSet.pair_mem_prod.trans ⟨And.right, fun h ↦ ⟨A.single.mem, h⟩⟩
  refine ⟨_, A.single.fams.mem_pts.mpr ⟨prod_mem hx (trans A.single.points_mem ht),
    fun p hp ↦ ?_, fun i hi ↦ ?_⟩, h⟩
  · obtain ⟨i, hi, j, hj, rfl⟩ := ZFSet.mem_prod.mp hp
    exact ZFSet.pair_mem_prod.mpr ⟨hi, A.single.family.subset t ht hj⟩
  · obtain rfl := A.single.eq hi
    exact ⟨t, ht, h⟩

theorem subsequence (hσ : σ ∈ V) (hs : Sample V A.points A.J K σ)
    (ha : a ∈ V) (hi : IsInfiniteSubOmega a) :
    ∃ b ∈ V, IsInfiniteSubOmega b ∧ b ⊆ a ∧ ∃ t ∈ A.points, Converges σ b t := by
  have hT : A.points ∈ V := A.single.points_mem
  have hν := natPairs_mem (V := V)
  obtain ⟨f, hf, hff, hfv⟩ := exists_selector_of_definable (I := ZFSet.omega)
    (B := pts V {∅} A.τ) (P := fun l y ↦ ∃ t ∈ A.points, ZFSet.pair l t ∈ σ ∧ Picks y ∅ t)
    omega_mem A.single.fams.pts_mem (by unfold Picks; zfdef) fun l hl ↦ by
      obtain ⟨y, hy, hp⟩ := A.exists_lift (hs.mem hl).1
      exact ⟨y, hy, _, (hs.mem hl).1, hs.pair hl, hp⟩
  obtain ⟨b, hb, hbi, hba, y, hy, hc⟩ := A.single.fams.exists_conv hf hff ha hi
    A.single.fams.index_mem (fun _ h ↦ h) (isCountableIn_singleton (empty_mem V))
  obtain ⟨t, ht, hp⟩ := A.single.fams.exists_pick hy A.single.mem
  refine ⟨b, hb, hbi, hba, t, ht, fun k hk ↦ ?_⟩
  obtain ⟨m, hm, h⟩ := hc _ A.single.mem k hk
  refine ⟨m, hm, fun l hl hml ↦ ?_⟩
  obtain ⟨s, -, hs', hp'⟩ := hfv l (hbi.1 hl)
  rw [apply_eq_of_mem (isFunction_of_isFunc hs.1) hs']
  exact hp'.near_iff.mp ((h l hl hml).mono fun j hj h ↦ (hp.row_iff hk hj).mp h)

theorem avoids (hs : Sample V A.points A.J K σ) (hi : IsInfiniteSubOmega a)
    (ht : t ∈ A.points) (hc : Converges σ a t) :
    ∃ y, Avoids V {∅} A.τ A.J K y ∧ Picks y ∅ t := by
  obtain ⟨y, hy, hp⟩ := A.exists_lift ht
  refine ⟨y, ⟨hy, fun O hO hOK ↦ ?_⟩, hp⟩
  rintro ⟨b, hb, hby⟩
  have hb' := ((mem_fms A.single.fams.index_mem).mp (A.single.ideal.sub hO)).2.1 hb
  obtain ⟨k, hk, href⟩ := A.single.refines ht hb' ((A.single.boxes_iff hp).mp hby)
  obtain ⟨m, hm, h⟩ := hc k hk
  obtain ⟨n, hn, hn'⟩ := Sample.tail hs hO hOK
  obtain ⟨r, hr, hr'⟩ := exists_omega_bound_finite (T := {m, n}) (Set.toFinite _)
    (by rintro _ (rfl | rfl) <;> assumption)
  obtain ⟨l, hl, hrl⟩ := hi.2 r hr
  have hl' := (isOrdinal_omega.mem (hi.1 hl)).isTransitive _ hrl
  exact hn' l (hi.1 hl) (hl' (hr' _ (.inr rfl))) ⟨b, hb,
    href _ (h l hl (hl' (hr' _ (.inl rfl))))⟩

end Diagram

end TopologyByExample.Forcing.PointProduct.Single
