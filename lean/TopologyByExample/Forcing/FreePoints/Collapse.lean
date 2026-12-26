/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.JointProfiles.Profiles
public import TopologyByExample.Forcing.PointFamilies.Internal
import TopologyByExample.Forcing.FarRelationRows.Collapse
import TopologyByExample.Forcing.Iteration.FiniteSupport
import TopologyByExample.Forcing.Layer008
import TopologyByExample.Forcing.Layer018
import TopologyByExample.Forcing.Layer028
import TopologyByExample.Forcing.MillerModels.CollapseReflection
import TopologyByExample.Forcing.PartitionForcing.Definability
import all TopologyByExample.Forcing.PowerCollapse.Sequences

/-!
# Point families after a collapse

Suppose that `𝔠 = ℵ₂` and that every point family has an uncountable free set of points. Collapse a
set to `ω₂` by partial functions of size at most `ℵ₁`. Then every point family of the extension has
an uncountable free set of points.

A point family of the extension may be new. We describe it by the set of all true statements which
say that a point or a set belongs to the family or does not belong to it, or that a point is
separated from a set. In the ground model consider a set of such statements which decides
sufficiently much. Either it contains two contradictory statements, or it describes a point family
of the ground model, and this has a free set of `ℵ₁` points. By reflection below the collapse the
set of the true statements contains two contradictory statements or uncountably many points of a
free set. The first is impossible.

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver.
-/

public section

universe u

namespace TopologyByExample.Forcing

open TransitiveModel

/-- The square of `ω`. -/
private noncomputable abbrev Z₂ : ZFSet.{u} := ZFSet.prod ZFSet.omega ZFSet.omega

/-- The rows of the point `t` are decreasing and not empty. -/
private def Fine (t : ZFSet.{u}) : Prop :=
  (∀ n ∈ ZFSet.omega, ∀ m ∈ n, ∀ j ∈ ZFSet.omega, ZFSet.pair n j ∈ t → ZFSet.pair m j ∈ t) ∧
    ∀ n ∈ ZFSet.omega, ∃ j ∈ ZFSet.omega, ZFSet.pair n j ∈ t

/-- The point `s` is near `A`, or it has a row disjoint from the row of `t` with number `n`. -/
private def Sep (s t n A : ZFSet.{u}) : Prop :=
  NearIn s (· ∈ A) ∨ NearIn s fun j ↦ ZFSet.pair n j ∉ t

/-- The point `t` is a cluster point of the sequence `s` of members of `P`. -/
private def Clus (P s t : ZFSet.{u}) : Prop :=
  ∀ n ∈ ZFSet.omega, ∀ i ∈ ZFSet.omega, ∃ k ∈ ZFSet.omega, i ∈ k ∧ ∃ y ∈ P,
    ZFSet.pair k y ∈ s ∧ NearIn y fun j ↦ ZFSet.pair n j ∈ t

/-- The point `t` is near no member of the sequence `a`. -/
private def Far (Q a t : ZFSet.{u}) : Prop :=
  ∀ i ∈ ZFSet.omega, ∀ A ∈ Q, ZFSet.pair i A ∈ a → ¬ NearIn t (· ∈ A)

/-- The statements in `K` contradict each other. -/
private def Contra (P Q K : ZFSet.{u}) : Prop :=
  (∃ t ∈ P, ZFSet.pair (zfNat 0) t ∈ K ∧ ZFSet.pair (zfNat 1) t ∈ K) ∨
  (∃ A ∈ Q, ZFSet.pair (zfNat 2) A ∈ K ∧ ZFSet.pair (zfNat 3) A ∈ K) ∨
  (∃ t ∈ P, ZFSet.pair (zfNat 0) t ∈ K ∧ ¬ Fine t) ∨
  ∃ t ∈ P, ∃ n ∈ ZFSet.omega, ∃ A ∈ Q,
    ZFSet.pair (zfNat 4) (ZFSet.pair t (ZFSet.pair n A)) ∈ K ∧
      (ZFSet.pair (zfNat 3) A ∈ K ∨ ∃ s ∈ P, ZFSet.pair (zfNat 0) s ∈ K ∧ ¬ Sep s t n A)

/-- The statement `z` settles the requirement `i`. -/
private def SettlesReq (P Q S S' i z : ZFSet.{u}) : Prop :=
  (i = ZFSet.pair (zfNat 0) (zfNat 0) ∧ ∃ t ∈ P, z = ZFSet.pair (zfNat 0) t) ∨
  (∃ t ∈ P, i = ZFSet.pair (zfNat 1) t ∧ (z = ZFSet.pair (zfNat 1) t ∨
    ∃ n ∈ ZFSet.omega, ∃ A ∈ Q, z = ZFSet.pair (zfNat 4) (ZFSet.pair t (ZFSet.pair n A)))) ∨
  (∃ A ∈ Q, i = ZFSet.pair (zfNat 2) A ∧
    (z = ZFSet.pair (zfNat 2) A ∨ z = ZFSet.pair (zfNat 3) A)) ∨
  (∃ s ∈ S, i = ZFSet.pair (zfNat 3) s ∧
    ((∃ k ∈ ZFSet.omega, ∃ y ∈ P, ZFSet.pair k y ∈ s ∧ z = ZFSet.pair (zfNat 1) y) ∨
      ∃ t ∈ P, z = ZFSet.pair (zfNat 0) t ∧ Clus P s t)) ∨
  ∃ a ∈ S', i = ZFSet.pair (zfNat 4) a ∧
    ((∃ k ∈ ZFSet.omega, ∃ A ∈ Q, ZFSet.pair k A ∈ a ∧ z = ZFSet.pair (zfNat 3) A) ∨
      ∃ t ∈ P, z = ZFSet.pair (zfNat 0) t ∧ Far Q a t)

/-- The requirements. -/
private def Req (P Q S S' i : ZFSet.{u}) : Prop :=
  i = ZFSet.pair (zfNat 0) (zfNat 0) ∨ (∃ t ∈ P, i = ZFSet.pair (zfNat 1) t) ∨
  (∃ A ∈ Q, i = ZFSet.pair (zfNat 2) A) ∨ (∃ s ∈ S, i = ZFSet.pair (zfNat 3) s) ∨
  ∃ a ∈ S', i = ZFSet.pair (zfNat 4) a

/-- The true statements about the family `T` with the cover `F`. -/
private def Holds (P Q T F z : ZFSet.{u}) : Prop :=
  (∃ t ∈ T, z = ZFSet.pair (zfNat 0) t) ∨ (∃ t ∈ P, t ∉ T ∧ z = ZFSet.pair (zfNat 1) t) ∨
  (∃ A ∈ F, z = ZFSet.pair (zfNat 2) A) ∨ (∃ A ∈ Q, A ∉ F ∧ z = ZFSet.pair (zfNat 3) A) ∨
  ∃ t ∈ T, ∃ n ∈ ZFSet.omega, ∃ A ∈ F,
    z = ZFSet.pair (zfNat 4) (ZFSet.pair t (ZFSet.pair n A)) ∧ ∀ s ∈ T, Sep s t n A

section Statements

variable {P Q T F K : ZFSet.{u}}

private theorem tag_inj {n : ℕ} {a b : ZFSet.{u}} :
    ZFSet.pair (zfNat n) a = ZFSet.pair (zfNat n) b ↔ a = b :=
  ZFSet.pair_inj.trans (and_iff_right rfl)

private theorem holds_zero {t : ZFSet.{u}} : Holds P Q T F (ZFSet.pair (zfNat 0) t) ↔ t ∈ T := by
  refine ⟨?_, fun h ↦ .inl ⟨t, h, rfl⟩⟩
  rintro (⟨t', h, he⟩ | ⟨_, _, _, he⟩ | ⟨_, _, he⟩ | ⟨_, _, _, he⟩ | ⟨_, _, _, _, _, _, he, _⟩)
  · exact tag_inj.mp he ▸ h
  all_goals exact (pair_zfNat_ne (by decide) he).elim

private theorem holds_one {t : ZFSet.{u}} (h : Holds P Q T F (ZFSet.pair (zfNat 1) t)) :
    t ∉ T := by
  rcases h with ⟨_, _, he⟩ | ⟨t', _, h, he⟩ | ⟨_, _, he⟩ | ⟨_, _, _, he⟩ | ⟨_, _, _, _, _, _, he, _⟩
  · exact (pair_zfNat_ne (by decide) he).elim
  · exact tag_inj.mp he ▸ h
  all_goals exact (pair_zfNat_ne (by decide) he).elim

private theorem holds_two {A : ZFSet.{u}} (h : Holds P Q T F (ZFSet.pair (zfNat 2) A)) :
    A ∈ F := by
  rcases h with ⟨_, _, he⟩ | ⟨_, _, _, he⟩ | ⟨A', h, he⟩ | ⟨_, _, _, he⟩ | ⟨_, _, _, _, _, _, he, _⟩
  · exact (pair_zfNat_ne (by decide) he).elim
  · exact (pair_zfNat_ne (by decide) he).elim
  · exact tag_inj.mp he ▸ h
  all_goals exact (pair_zfNat_ne (by decide) he).elim

private theorem holds_three {A : ZFSet.{u}} (h : Holds P Q T F (ZFSet.pair (zfNat 3) A)) :
    A ∉ F := by
  rcases h with ⟨_, _, he⟩ | ⟨_, _, _, he⟩ | ⟨_, _, he⟩ | ⟨A', _, h, he⟩ | ⟨_, _, _, _, _, _, he, _⟩
  · exact (pair_zfNat_ne (by decide) he).elim
  · exact (pair_zfNat_ne (by decide) he).elim
  · exact (pair_zfNat_ne (by decide) he).elim
  · exact tag_inj.mp he ▸ h
  · exact (pair_zfNat_ne (by decide) he).elim

private theorem holds_four {t n A : ZFSet.{u}}
    (h : Holds P Q T F (ZFSet.pair (zfNat 4) (ZFSet.pair t (ZFSet.pair n A)))) :
    A ∈ F ∧ ∀ s ∈ T, Sep s t n A := by
  rcases h with ⟨_, _, he⟩ | ⟨_, _, _, he⟩ | ⟨_, _, he⟩ | ⟨_, _, _, he⟩ | ⟨_, _, _, _, _, hA, he, h⟩
  · exact (pair_zfNat_ne (by decide) he).elim
  · exact (pair_zfNat_ne (by decide) he).elim
  · exact (pair_zfNat_ne (by decide) he).elim
  · exact (pair_zfNat_ne (by decide) he).elim
  · have h₁ := ZFSet.pair_inj.mp (tag_inj.mp he)
    have h₂ := ZFSet.pair_inj.mp h₁.2
    rw [h₁.1, h₂.1, h₂.2]
    exact ⟨hA, h⟩

/-- The true statements do not contradict each other. -/
private theorem not_contra (hT : ∀ t ∈ T, Fine t) (hK : ∀ z ∈ K, Holds P Q T F z) :
    ¬ Contra P Q K := by
  rintro (⟨t, _, h, h'⟩ | ⟨A, _, h, h'⟩ | ⟨t, _, h, h'⟩ | ⟨t, _, n, _, A, _, h, h'⟩)
  · exact holds_one (hK _ h') (holds_zero.mp (hK _ h))
  · exact holds_three (hK _ h') (holds_two (hK _ h))
  · exact h' (hT t (holds_zero.mp (hK _ h)))
  · obtain ⟨hA, hs⟩ := holds_four (hK _ h)
    rcases h' with h' | ⟨s, _, hs', h'⟩
    · exact holds_three (hK _ h') hA
    · exact h' (hs s (holds_zero.mp (hK _ hs')))

/-- Two statements suffice for a contradiction. -/
private theorem Contra.exists_pair (h : Contra P Q K) :
    ∃ a ∈ K, ∃ b ∈ K, Contra P Q {a, b} := by
  have hl (a b : ZFSet.{u}) : a ∈ ({a, b} : ZFSet.{u}) := ZFSet.mem_pair.mpr (.inl rfl)
  have hr (a b : ZFSet.{u}) : b ∈ ({a, b} : ZFSet.{u}) := ZFSet.mem_pair.mpr (.inr rfl)
  rcases h with ⟨t, ht, h, h'⟩ | ⟨A, hA, h, h'⟩ | ⟨t, ht, h, h'⟩ | ⟨t, ht, n, hn, A, hA, h, h'⟩
  · exact ⟨_, h, _, h', .inl ⟨t, ht, hl _ _, hr _ _⟩⟩
  · exact ⟨_, h, _, h', .inr (.inl ⟨A, hA, hl _ _, hr _ _⟩)⟩
  · exact ⟨_, h, _, h, .inr (.inr (.inl ⟨t, ht, hl _ _, h'⟩))⟩
  · rcases h' with h' | ⟨s, hs, hsK, h'⟩
    · exact ⟨_, h, _, h', .inr (.inr (.inr ⟨t, ht, n, hn, A, hA, hl _ _, .inl (hr _ _)⟩))⟩
    · exact ⟨_, h, _, hsK, .inr (.inr (.inr
        ⟨t, ht, n, hn, A, hA, hl _ _, .inr ⟨s, hs, hr _ _, h'⟩⟩))⟩

end Statements

section Ground

variable {M : Set ZFSet.{u}} [TransitiveModel M]

/-- The set of all subsets of the square of `ω`. -/
private noncomputable abbrev Pts (M : Set ZFSet.{u}) [TransitiveModel M] : ZFSet.{u} :=
  powersetIn M Z₂

/-- The set of all subsets of `ω`. -/
private noncomputable abbrev Sets (M : Set ZFSet.{u}) [TransitiveModel M] : ZFSet.{u} :=
  powersetIn M ZFSet.omega

private theorem nat_mem (n : ℕ) : zfNat.{u} n ∈ M := trans (M := M) omega_mem (zfNat_mem_omega n)

private theorem z₂_mem : Z₂ ∈ M := prod_mem omega_mem omega_mem

private theorem pts_mem : Pts M ∈ M := powersetIn_mem z₂_mem

private theorem sets_mem : Sets M ∈ M := powersetIn_mem omega_mem

/-- A set of statements which settles all requirements and has no contradiction describes a point
family. -/
private theorem isPointFamilyIn_of_settles {B : ZFSet.{u}}
    (hB : ∀ i, Req (Pts M) (Sets M) (funsIn M ZFSet.omega (Pts M))
      (funsIn M ZFSet.omega (Sets M)) i →
      ∃ z ∈ B, SettlesReq (Pts M) (Sets M) (funsIn M ZFSet.omega (Pts M))
        (funsIn M ZFSet.omega (Sets M)) i z)
    (hc : ¬ Contra (Pts M) (Sets M) B) :
    IsPointFamilyIn M (ZFSet.sep (fun t ↦ ZFSet.pair (zfNat 0) t ∈ B) (Pts M))
      (ZFSet.sep (fun A ↦ ZFSet.pair (zfNat 2) A ∈ B) (Sets M)) := by
  obtain ⟨h1, hc⟩ := not_or.mp hc
  obtain ⟨h2, hc⟩ := not_or.mp hc
  obtain ⟨h3, h4⟩ := not_or.mp hc
  have hf {t : ZFSet.{u}} (ht : t ∈ ZFSet.sep (fun t ↦ ZFSet.pair (zfNat 0) t ∈ B) (Pts M)) :
      Fine t := by
    obtain ⟨ht, htB⟩ := ZFSet.mem_sep.mp ht
    by_contra h
    exact h3 ⟨t, ht, htB, h⟩
  constructor
  · exact fun t ht ↦ ((mem_powersetIn z₂_mem).mp (ZFSet.mem_sep.mp ht).1).2
  · exact fun A hA ↦ ((mem_powersetIn omega_mem).mp (ZFSet.mem_sep.mp hA).1).2
  · obtain ⟨z, hz, h⟩ := hB _ (.inl rfl)
    rcases h with ⟨_, t, ht, rfl⟩ | ⟨_, _, he, _⟩ | ⟨_, _, he, _⟩ | ⟨_, _, he, _⟩ | ⟨_, _, he, _⟩
    · exact ⟨t, ZFSet.mem_sep.mpr ⟨ht, hz⟩⟩
    all_goals exact (pair_zfNat_ne (by decide) he).elim
  · exact fun t ht ↦ (hf ht).1
  · exact fun t ht ↦ (hf ht).2
  · intro s hs hsf
    have hsS : s ∈ funsIn M ZFSet.omega (Pts M) := (mem_funsIn omega_mem pts_mem).mpr
      ⟨hs, fun z hz ↦ by
        obtain ⟨a, ha, b, hb, rfl⟩ := ZFSet.mem_prod.mp (hsf.1 hz)
        exact ZFSet.pair_mem_prod.mpr ⟨ha, (ZFSet.mem_sep.mp hb).1⟩, hsf.2⟩
    obtain ⟨z, hz, h⟩ := hB _ (.inr (.inr (.inr (.inl ⟨s, hsS, rfl⟩))))
    rcases h with ⟨he, _⟩ | ⟨_, _, he, _⟩ | ⟨_, _, he, _⟩ | ⟨s', _, he, h⟩ | ⟨_, _, he, _⟩
    · exact (pair_zfNat_ne (by decide) he).elim
    · exact (pair_zfNat_ne (by decide) he).elim
    · exact (pair_zfNat_ne (by decide) he).elim
    · obtain rfl := tag_inj.mp he
      rcases h with ⟨k, _, y, hy, hky, rfl⟩ | ⟨t, ht, rfl, h⟩
      · exact (h1 ⟨y, hy, (ZFSet.mem_sep.mp (ZFSet.pair_mem_prod.mp (hsf.1 hky)).2).2, hz⟩).elim
      · refine ⟨t, ZFSet.mem_sep.mpr ⟨ht, hz⟩, fun n hn i hi ↦ ?_⟩
        obtain ⟨k, hk, hik, y, _, hky, h⟩ := h n hn i hi
        exact ⟨k, hk, hik, y, (ZFSet.pair_mem_prod.mp (hsf.1 hky)).2, hky, h⟩
    · exact (pair_zfNat_ne (by decide) he).elim
  · intro t ht
    obtain ⟨ht, htB⟩ := ZFSet.mem_sep.mp ht
    obtain ⟨z, hz, h⟩ := hB _ (.inr (.inl ⟨t, ht, rfl⟩))
    rcases h with ⟨he, _⟩ | ⟨t', _, he, h⟩ | ⟨_, _, he, _⟩ | ⟨_, _, he, _⟩ | ⟨_, _, he, _⟩
    · exact (pair_zfNat_ne (by decide) he).elim
    · obtain rfl := tag_inj.mp he
      rcases h with rfl | ⟨n, hn, A, hA, rfl⟩
      · exact (h1 ⟨t, ht, htB, hz⟩).elim
      refine ⟨n, hn, A, ZFSet.mem_sep.mpr ⟨hA, ?_⟩, fun s hs ↦ ?_⟩
      · obtain ⟨w, hw, h⟩ := hB _ (.inr (.inr (.inl ⟨A, hA, rfl⟩)))
        rcases h with ⟨he, _⟩ | ⟨_, _, he, _⟩ | ⟨A', _, he, h⟩ | ⟨_, _, he, _⟩ | ⟨_, _, he, _⟩
        · exact (pair_zfNat_ne (by decide) he).elim
        · exact (pair_zfNat_ne (by decide) he).elim
        · obtain rfl := tag_inj.mp he
          rcases h with rfl | rfl
          · exact hw
          · exact (h4 ⟨t, ht, n, hn, A, hA, hz, .inl hw⟩).elim
        · exact (pair_zfNat_ne (by decide) he).elim
        · exact (pair_zfNat_ne (by decide) he).elim
      · obtain ⟨hs, hsB⟩ := ZFSet.mem_sep.mp hs
        by_contra h
        exact h4 ⟨t, ht, n, hn, A, hA, hz, .inr ⟨s, hs, hsB, h⟩⟩
    all_goals exact (pair_zfNat_ne (by decide) he).elim
  · intro a ha haf
    have haS : a ∈ funsIn M ZFSet.omega (Sets M) := (mem_funsIn omega_mem sets_mem).mpr
      ⟨ha, fun z hz ↦ by
        obtain ⟨i, hi, b, hb, rfl⟩ := ZFSet.mem_prod.mp (haf.1 hz)
        exact ZFSet.pair_mem_prod.mpr ⟨hi, (ZFSet.mem_sep.mp hb).1⟩, haf.2⟩
    obtain ⟨z, hz, h⟩ := hB _ (.inr (.inr (.inr (.inr ⟨a, haS, rfl⟩))))
    rcases h with ⟨he, _⟩ | ⟨_, _, he, _⟩ | ⟨_, _, he, _⟩ | ⟨_, _, he, _⟩ | ⟨a', _, he, h⟩
    · exact (pair_zfNat_ne (by decide) he).elim
    · exact (pair_zfNat_ne (by decide) he).elim
    · exact (pair_zfNat_ne (by decide) he).elim
    · exact (pair_zfNat_ne (by decide) he).elim
    · obtain rfl := tag_inj.mp he
      rcases h with ⟨k, _, A, hA, hkA, rfl⟩ | ⟨t, ht, rfl, h⟩
      · exact (h2 ⟨A, hA, (ZFSet.mem_sep.mp (ZFSet.pair_mem_prod.mp (haf.1 hkA)).2).2, hz⟩).elim
      · exact ⟨t, ZFSet.mem_sep.mpr ⟨ht, hz⟩, fun i hi A hA ↦ h i hi A (ZFSet.mem_sep.mp hA).1⟩

/-- In a model of `𝔠 = ℵ₂` there are at most `ℵ₂` requirements. -/
private theorem req_le (hc : ContinuumEqAleph2In M) :
    ∃ I ∈ M, HasInjectionIn M I (aleph2In M) ∧ ∀ i, i ∈ I ↔
      Req (Pts M) (Sets M) (funsIn M ZFSet.omega (Pts M)) (funsIn M ZFSet.omega (Sets M)) i := by
  have hw : ZFSet.omega.{u} ∈ M := omega_mem
  have hP := pts_mem (M := M)
  have hQ := sets_mem (M := M)
  have hS := funsIn_mem hw hP
  have hS' := funsIn_mem hw hQ
  have h2 : aleph2In M ∈ M := aleph2In_mem
  have h2c : IsCardinalIn M (aleph2In M) := isCardinalIn_aleph2In
  have hω2 : ZFSet.omega ⊆ aleph2In M := omega_subset_alephNatIn 2
  have cP : HasInjectionIn M (Pts M) (aleph2In M) := hasInjectionIn_trans hP hQ h2
    (hasInjectionIn_powersetIn_of_hasInjectionIn z₂_mem hw hasInjectionIn_omega_prod_omega) hc.2
  have cS' : HasInjectionIn M (funsIn M ZFSet.omega (Sets M)) (aleph2In M) :=
    hasInjectionIn_trans hS' hP h2 (hasInjectionIn_funsIn_powersetIn hw hw) cP
  have cS : HasInjectionIn M (funsIn M ZFSet.omega (Pts M)) (aleph2In M) :=
    hasInjectionIn_trans hS hS' h2 (hasInjectionIn_funsIn_of_codomain hw hP hQ
      (hasInjectionIn_powersetIn_of_hasInjectionIn z₂_mem hw hasInjectionIn_omega_prod_omega)) cS'
  have hun {a b : ZFSet.{u}} (ha : a ∈ M) (hb : b ∈ M) (h : HasInjectionIn M a (aleph2In M))
      (h' : HasInjectionIn M b (aleph2In M)) : HasInjectionIn M (a ∪ b) (aleph2In M) :=
    hasInjectionIn_union_of_card h2 h2c hω2 ha hb h h'
  let U := ZFSet.omega ∪ (Pts M ∪ (Sets M ∪ (funsIn M ZFSet.omega (Pts M) ∪
    funsIn M ZFSet.omega (Sets M))))
  have u1 := union_mem hS hS'
  have u2 := union_mem hQ u1
  have u3 := union_mem hP u2
  have hU : U ∈ M := union_mem hw u3
  have cU : HasInjectionIn M U (aleph2In M) := hun hw u3 (hasInjectionIn_of_subset hw hω2)
    (hun hP u2 cP (hun hQ u1 hc.2 (hun hS hS' cS cS')))
  have hd : Definable1 M (Req (Pts M) (Sets M) (funsIn M ZFSet.omega (Pts M))
      (funsIn M ZFSet.omega (Sets M))) := by
    have n0 := nat_mem (M := M) 0
    have n1 := nat_mem (M := M) 1
    have n2 := nat_mem (M := M) 2
    have n3 := nat_mem (M := M) 3
    have n4 := nat_mem (M := M) 4
    unfold Req
    zfdef
  have hwU := prod_mem hw hU
  have hI := sep_mem_of_definable hd hwU
  refine ⟨_, hI, hasInjectionIn_trans hI hwU h2 (hasInjectionIn_of_subset hI ZFSet.sep_subset)
    (hasInjectionIn_prod_of_bounds h2 h2c hω2 hw hU (hasInjectionIn_of_subset hw hω2) cU),
    fun i ↦ ZFSet.mem_sep.trans (and_iff_right_of_imp fun h ↦ ?_)⟩
  have hn (n : ℕ) : zfNat.{u} n ∈ ZFSet.omega := zfNat_mem_omega n
  rcases h with rfl | ⟨t, ht, rfl⟩ | ⟨A, hA, rfl⟩ | ⟨s, hs, rfl⟩ | ⟨a, ha, rfl⟩ <;>
    refine ZFSet.pair_mem_prod.mpr ⟨hn _, ?_⟩ <;> simp only [U, ZFSet.mem_union]
  · exact .inl (hn 0)
  · exact .inr (.inl ht)
  · exact .inr (.inr (.inl hA))
  · exact .inr (.inr (.inr (.inl hs)))
  · exact .inr (.inr (.inr (.inr ha)))

/-- The statements in `K` contradict each other or contain the points of an uncountable free
set. -/
private def Good (M : Set ZFSet.{u}) [TransitiveModel M] (K : ZFSet.{u}) : Prop :=
  Contra (Pts M) (Sets M) K ∨ ∃ D ∈ powersetIn M (Pts M), ¬ IsCountableIn M D ∧ IsFreeIn D ∧
    ∀ t ∈ D, ZFSet.pair (zfNat 0) t ∈ K

private theorem good_def : Definable1 M (Good M) := by
  have hw : ZFSet.omega.{u} ∈ M := omega_mem
  have hP := pts_mem (M := M)
  have hQ := sets_mem (M := M)
  have hPP := powersetIn_mem hP
  have hc := definable1_isCountableIn (M := M)
  have n0 := nat_mem (M := M) 0
  have n1 := nat_mem (M := M) 1
  have n2 := nat_mem (M := M) 2
  have n3 := nat_mem (M := M) 3
  have n4 := nat_mem (M := M) 4
  unfold Good Contra IsFreeIn Sep NearIn Fine
  zfdef [hc]

private theorem settles_def {S S' : ZFSet.{u}} (hS : S ∈ M) (hS' : S' ∈ M) :
    Definable2 M (SettlesReq (Pts M) (Sets M) S S') := by
  have hP := pts_mem (M := M)
  have hQ := sets_mem (M := M)
  have n0 := nat_mem (M := M) 0
  have n1 := nat_mem (M := M) 1
  have n2 := nat_mem (M := M) 2
  have n3 := nat_mem (M := M) 3
  have n4 := nat_mem (M := M) 4
  unfold SettlesReq Clus Far NearIn
  zfdef

/-- In a model in which point families have uncountable free sets, each set of statements which
settles all requirements has a good subset of size at most `ℵ₁`. -/
private theorem exists_good (h : PointFamiliesFreeIn M) {B : ZFSet.{u}} (hBM : B ∈ M)
    (hB : ∀ i, Req (Pts M) (Sets M) (funsIn M ZFSet.omega (Pts M))
      (funsIn M ZFSet.omega (Sets M)) i →
      ∃ z ∈ B, SettlesReq (Pts M) (Sets M) (funsIn M ZFSet.omega (Pts M))
        (funsIn M ZFSet.omega (Sets M)) i z) :
    ∃ K ∈ M, K ⊆ B ∧ HasInjectionIn M K (aleph1In M) ∧ Good M K := by
  have h1 : aleph1In M ∈ M := aleph1In_mem
  by_cases hc : Contra (Pts M) (Sets M) B
  · obtain ⟨a, ha, b, hb, hab⟩ := hc.exists_pair
    have ha' := trans hBM ha
    have hb' := trans hBM hb
    refine ⟨{a, b}, insert_mem ha' (singleton_mem hb'), fun z hz ↦ ?_,
      smallIn_insert ha' (singleton_mem hb') ?_, .inl hab⟩
    · rcases ZFSet.mem_pair.mp hz with rfl | rfl <;> assumption
    · have := smallIn_insert hb' (empty_mem M) smallIn_empty
      rwa [LawfulSingleton.insert_empty_eq] at this
  have hP := pts_mem (M := M)
  have hQ := sets_mem (M := M)
  have n0 := nat_mem (M := M) 0
  have n2 := nat_mem (M := M) 2
  obtain ⟨D, hD, hDT, hDc, hDf⟩ := h _ (sep_mem_of_definable (by zfdef) hP) _
    (sep_mem_of_definable (by zfdef) hQ) (isPointFamilyIn_of_settles hB hc)
  obtain ⟨e, he, hef, hei⟩ := hasInjectionIn_aleph1_of_not_isCountableIn hD hDc
  have hR := ran_mem he
  have hRD : ran e ⊆ D := ran_subset hef
  have hR1 := hasInjectionIn_ran_of_func h1 he hef
  have h0 : ({zfNat 0} : ZFSet.{u}) ∈ M := singleton_mem (nat_mem 0)
  have hKR := prod_mem h0 hR
  have hω1 : ZFSet.omega ⊆ aleph1In M := omega_subset_alephNatIn 1
  refine ⟨ZFSet.prod {zfNat 0} (ran e), hKR, fun z hz ↦ ?_,
    hasInjectionIn_prod_of_bounds h1 isCardinalIn_aleph1In hω1 h0 hR ?_ hR1, .inr
      ⟨ran e, (mem_powersetIn hP).mpr ⟨hR, fun t ht ↦ (ZFSet.mem_sep.mp (hDT (hRD ht))).1⟩,
        fun hRc ↦ ?_, fun t ht ↦ ?_, fun t ht ↦
          ZFSet.pair_mem_prod.mpr ⟨ZFSet.mem_singleton.mpr rfl, ht⟩⟩⟩
  · obtain ⟨a, ha, t, ht, rfl⟩ := ZFSet.mem_prod.mp hz
    rw [ZFSet.mem_singleton.mp ha]
    exact (ZFSet.mem_sep.mp (hDT (hRD ht))).2
  · have := smallIn_insert (nat_mem 0) (empty_mem M) smallIn_empty
    rwa [LawfulSingleton.insert_empty_eq] at this
  · refine not_isCountableIn_aleph1In (M := M) (hasInjectionIn_trans h1 hR omega_mem
      ⟨e, he, ⟨fun p hp ↦ ?_, hef.2⟩, fun x hx y hy z hz ↦ hei x hx y hy z (hRD hz)⟩ hRc)
    obtain ⟨x, hx, y, -, rfl⟩ := ZFSet.mem_prod.mp (hef.1 hp)
    exact ZFSet.pair_mem_prod.mpr ⟨hx, mem_ran.mpr ⟨x, hp⟩⟩
  · obtain ⟨n, hn, h⟩ := hDf t (hRD ht)
    exact ⟨n, hn, fun s hs ↦ h s (hRD hs)⟩

end Ground

variable (M : CTM.{u}) {A : ZFSet.{u}} (hA : A ∈ M.carrier) {G : Set ZFSet.{u}}
  (hG : IsGeneric (collapseAleph2Poset M.carrier A hA) G)

/-- **Point families after the collapse.** If `𝔠 = ℵ₂` and every point family has an uncountable
free set of points, then this remains true after a set is collapsed to `ω₂`. -/
theorem PointFamiliesFreeIn.collapseAleph2 (h : PointFamiliesFreeIn M.carrier)
    (hc : ContinuumEqAleph2In M.carrier) :
    PointFamiliesFreeIn (M.extend (collapseAleph2Poset M.carrier A hA) hG).carrier := by
  intro T hT F hF hTF
  have hN := collapseAleph2_noNewAleph1Sequences M hA hG
  let N := (M.extend (collapseAleph2Poset M.carrier A hA) hG).carrier
  have hw : ZFSet.omega.{u} ∈ M.carrier := omega_mem
  have hP := pts_mem (M := M.carrier)
  have hQ := sets_mem (M := M.carrier)
  have hS := funsIn_mem hw hP
  have hS' := funsIn_mem hw hQ
  have hPN : Pts N = Pts M.carrier := hN.powersetIn_eq z₂_mem (small_of_countable
    (hN.subset z₂_mem) hasInjectionIn_omega_prod_omega)
  have hTP : T ⊆ Pts M.carrier := fun t ht ↦
    hPN ▸ (mem_powersetIn (hN.subset z₂_mem)).mpr ⟨trans hT ht, hTF.subset t ht⟩
  have hQN : Sets N = Sets M.carrier := hN.powersetIn_omega_eq
  have hFQ : F ⊆ Sets M.carrier := fun A hA ↦
    hQN ▸ (mem_powersetIn omega_mem).mpr ⟨trans hF hA, hTF.subset_omega A hA⟩
  obtain ⟨I, hI, hI2, hIR⟩ := req_le hc
  -- The set of all true statements.
  let Z := ZFSet.prod ZFSet.omega (Pts M.carrier ∪ (Sets M.carrier ∪
    ZFSet.prod (Pts M.carrier) (ZFSet.prod ZFSet.omega (Sets M.carrier))))
  have hZ : Z ∈ M.carrier :=
    prod_mem hw (union_mem hP (union_mem hQ (prod_mem hP (prod_mem hw hQ))))
  have hd : Definable1 N (Holds (Pts M.carrier) (Sets M.carrier) T F) := by
    have hP' := hN.subset hP
    have hQ' := hN.subset hQ
    have n0 := nat_mem (M := N) 0
    have n1 := nat_mem (M := N) 1
    have n2 := nat_mem (M := N) 2
    have n3 := nat_mem (M := N) 3
    have n4 := nat_mem (M := N) 4
    unfold Holds Sep NearIn
    zfdef
  have hH := sep_mem_of_definable hd (hN.subset hZ)
  have hmem {z : ZFSet.{u}} (hz : Holds (Pts M.carrier) (Sets M.carrier) T F z) :
      z ∈ ZFSet.sep (Holds (Pts M.carrier) (Sets M.carrier) T F) Z := by
    refine ZFSet.mem_sep.mpr ⟨?_, hz⟩
    rcases hz with ⟨t, ht, rfl⟩ | ⟨t, ht, -, rfl⟩ | ⟨A, hA, rfl⟩ | ⟨A, hA, -, rfl⟩ |
      ⟨t, ht, n, hn, A, hA, rfl, -⟩ <;>
      refine ZFSet.pair_mem_prod.mpr ⟨zfNat_mem_omega _, ?_⟩ <;> simp only [ZFSet.mem_union]
    · exact .inl (hTP ht)
    · exact .inl ht
    · exact .inr (.inl (hFQ hA))
    · exact .inr (.inl hA)
    · exact .inr (.inr (ZFSet.pair_mem_prod.mpr ⟨hTP ht, ZFSet.pair_mem_prod.mpr ⟨hn, hFQ hA⟩⟩))
  obtain ⟨K, hK, hKH, -, hg⟩ := collapseAleph2_reflection M hA hG hI hZ hI2
    (settles_def hS hS') good_def hH ZFSet.sep_subset (fun i hi ↦ by
      rcases (hIR i).mp hi with rfl | ⟨t, ht, rfl⟩ | ⟨A, hA, rfl⟩ | ⟨s, hs, rfl⟩ | ⟨a, ha, rfl⟩
      · obtain ⟨t, ht⟩ := hTF.nonempty
        exact ⟨_, hmem (.inl ⟨t, ht, rfl⟩), .inl ⟨rfl, t, hTP ht, rfl⟩⟩
      · by_cases htT : t ∈ T
        · obtain ⟨n, hn, A, hA, h⟩ := hTF.separated t htT
          exact ⟨_, hmem (.inr (.inr (.inr (.inr ⟨t, htT, n, hn, A, hA, rfl, h⟩)))),
            .inr (.inl ⟨t, ht, rfl, .inr ⟨n, hn, A, hFQ hA, rfl⟩⟩)⟩
        · exact ⟨_, hmem (.inr (.inl ⟨t, ht, htT, rfl⟩)), .inr (.inl ⟨t, ht, rfl, .inl rfl⟩)⟩
      · by_cases hAF : A ∈ F
        · exact ⟨_, hmem (.inr (.inr (.inl ⟨A, hAF, rfl⟩))),
            .inr (.inr (.inl ⟨A, hA, rfl, .inl rfl⟩))⟩
        · exact ⟨_, hmem (.inr (.inr (.inr (.inl ⟨A, hA, hAF, rfl⟩)))),
            .inr (.inr (.inl ⟨A, hA, rfl, .inr rfl⟩))⟩
      · obtain ⟨hsM, hsf⟩ := (mem_funsIn hw hP).mp hs
        by_cases hsT : ∀ k ∈ ZFSet.omega, ∀ y, ZFSet.pair k y ∈ s → y ∈ T
        · obtain ⟨t, ht, h⟩ := hTF.cluster s (hN.subset hsM) ⟨fun z hz ↦ by
            obtain ⟨k, hk, y, _, rfl⟩ := ZFSet.mem_prod.mp (hsf.1 hz)
            exact ZFSet.pair_mem_prod.mpr ⟨hk, hsT k hk y hz⟩, hsf.2⟩
          refine ⟨_, hmem (.inl ⟨t, ht, rfl⟩), .inr (.inr (.inr (.inl
            ⟨s, hs, rfl, .inr ⟨t, hTP ht, rfl, fun n hn i hi ↦ ?_⟩⟩)))⟩
          obtain ⟨k, hk, hik, y, hy, h⟩ := h n hn i hi
          exact ⟨k, hk, hik, y, hTP hy, h⟩
        · push Not at hsT
          obtain ⟨k, hk, y, hky, hy⟩ := hsT
          have hyP := (ZFSet.pair_mem_prod.mp (hsf.1 hky)).2
          exact ⟨_, hmem (.inr (.inl ⟨y, hyP, hy, rfl⟩)), .inr (.inr (.inr (.inl
            ⟨s, hs, rfl, .inl ⟨k, hk, y, hyP, hky, rfl⟩⟩)))⟩
      · obtain ⟨haM, haf⟩ := (mem_funsIn hw hQ).mp ha
        by_cases haF : ∀ k ∈ ZFSet.omega, ∀ A, ZFSet.pair k A ∈ a → A ∈ F
        · obtain ⟨t, ht, h⟩ := hTF.not_covered a (hN.subset haM) ⟨fun z hz ↦ by
            obtain ⟨k, hk, y, _, rfl⟩ := ZFSet.mem_prod.mp (haf.1 hz)
            exact ZFSet.pair_mem_prod.mpr ⟨hk, haF k hk y hz⟩, haf.2⟩
          exact ⟨_, hmem (.inl ⟨t, ht, rfl⟩), .inr (.inr (.inr (.inr
            ⟨a, ha, rfl, .inr ⟨t, hTP ht, rfl, fun i hi A _ hiA ↦
              h i hi A (haF i hi A hiA) hiA⟩⟩)))⟩
        · push Not at haF
          obtain ⟨k, hk, A, hkA, hAF⟩ := haF
          have hAQ := (ZFSet.pair_mem_prod.mp (haf.1 hkA)).2
          exact ⟨_, hmem (.inr (.inr (.inr (.inl ⟨A, hAQ, hAF, rfl⟩)))), .inr (.inr (.inr (.inr
            ⟨a, ha, rfl, .inl ⟨k, hk, A, hAQ, hkA, rfl⟩⟩)))⟩)
    fun B hB _ hBs ↦ exists_good h hB fun i hi ↦ hBs i ((hIR i).mpr hi)
  have hKh (z : ZFSet.{u}) (hz : z ∈ K) := (ZFSet.mem_sep.mp (hKH hz)).2
  rcases hg with hg | ⟨D, hD, hDc, hDf, hDK⟩
  · exact (not_contra (fun t ht ↦ ⟨hTF.antitone t ht, hTF.row_nonempty t ht⟩) hKh hg).elim
  · obtain ⟨hDM, hDP⟩ := (mem_powersetIn hP).mp hD
    exact ⟨D, hN.subset hDM, fun t ht ↦ holds_zero.mp (hKh _ (hDK t ht)),
      fun h ↦ hDc (hN.countable_mem (hN.subset hDM) hP hDP h).2, hDf⟩

/-- If there are no Souslin trees and `𝔠 = ℵ₂`, then the last step of the constructions of universes
keeps the statement that every point family has an uncountable free set of points. -/
theorem LastStep.pointFamiliesFreeIn {W N : CTM.{u}} (hWN : LastStep W N)
    (hT : ¬ ExistsBinarySouslinTreeIn W.carrier) (hc : ContinuumEqAleph2In W.carrier)
    (h : PointFamiliesFreeIn W.carrier) : PointFamiliesFreeIn N.carrier := by
  cases hWN with
  | refl => exact h
  | souslinTree hS hS' _ => exact (hT ⟨_, hS, hS'⟩).elim
  | collapse hG => exact h.collapseAleph2 W _ hG hc

assert_standard_axioms PointFamiliesFreeIn.collapseAleph2
assert_standard_axioms LastStep.pointFamiliesFreeIn

end TopologyByExample.Forcing
