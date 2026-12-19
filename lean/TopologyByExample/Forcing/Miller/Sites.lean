/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Miller.Keep

/-!
# Grafting sites at a Miller fusion step

Graft below an immediate successor of a protected split as soon as
that successor's graph leaves the bounded square. Such sites are
incomparable, since all splits strictly preceding a protected split
occur before a bounded prefix.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing

open TransitiveModel

variable {M : Set ZFSet.{u}} [TransitiveModel M]

variable {T t u v w n k : ZFSet.{u}}

/-- A possible root for a graft below the protected splits at level n. -/
def MillerSite (n T v : ZFSet.{u}) : Prop :=
  v ∈ T ∧ ¬ MillerBounded n v ∧ ∃ u ∈ T,
    MillerProtected n T u ∧ ∃ k ∈ ZFSet.omega, v = snoc u k

theorem DefinablePred.millerSite (n T v : ℕ) : DefinablePred M (fun ρ ↦
    MillerSite (ρ n) (ρ T) (ρ v)) :=
  (mem nonempty v T).and ((PureDelta0.millerBounded n v).toDefinablePred.not.and
    (bex trans T ((millerProtected (n + 1) (T + 1) 0).and (bex_const trans omega_mem
      (PureDelta0.isSnoc 1 0 (v + 2)).toDefinablePred))))

theorem millerSite_mem (hn : n ∈ M) (hT : T ∈ M) : ZFSet.sep (MillerSite n T) T ∈ M := by
  refine sep_mem_of_definable ?_ hT
  exact ((DefinablePred.millerSite 0 1 2).spec hn).spec hT

omit [TransitiveModel M]

theorem MillerProtected.site (hu : MillerProtected n T u) (hk : k ∈ ZFSet.omega)
    (hm : snoc u k ∈ T) (hn : ¬ MillerBounded n (snoc u k)) : MillerSite n T (snoc u k) :=
  ⟨hm, hn, u, hu.mem, hu, k, hk, rfl⟩

theorem MillerProtected.sites (hu : MillerProtected n T u) (hn : n ∈ ZFSet.omega)
    {m : ZFSet.{u}} (hm : m ∈ ZFSet.omega) :
    ∃ k ∈ ZFSet.omega, m ∈ k ∧ MillerSite n T (snoc u k) := by
  obtain ⟨k, hk, hl, hchild⟩ := hu.split _ (union_mem_of_isOrdinal isOrdinal_omega hn hm)
  have hg := (isOrdinal_omega.mem hk).isTransitive _ hl
  have hnk : n ⊆ k := fun _ hx ↦ hg (ZFSet.mem_union.mpr (.inl hx))
  have hmk : m ∈ k := by
    rcases (isOrdinal_omega.mem hm).mem_trichotomous (isOrdinal_omega.mem hk) with h | h | h
    · exact h
    · subst m
      exact (ZFSet.mem_irrefl _ (ZFSet.mem_union.mpr (.inr hl) : n ∪ k ∈ n ∪ k)).elim
    exact (ZFSet.mem_irrefl _ (hg (ZFSet.mem_union.mpr (.inr h)))).elim
  exact ⟨k, hk, hmk, hu.site hk hchild fun hb ↦ ZFSet.mem_irrefl _ (hnk hb.snoc_index)⟩

theorem snoc_not_subset_self (t k : ZFSet.{u}) : ¬ snoc t k ⊆ t :=
  fun hs ↦ ZFSet.mem_irrefl (dom t) (mem_dom.mpr ⟨k, hs (mem_snoc.mpr (.inl rfl))⟩)

theorem MillerSite.not_below (hv : MillerSite n T v) (hT : IsMillerTree M T)
    (hw : MillerProtected n T w) : ¬ v ⊆ w := by
  obtain ⟨hv, hb, u, hu, hp, k, hk, rfl⟩ := hv
  intro h
  have huw : u ⊆ w := fun _ hx ↦ h (subset_snoc _ _ hx)
  have hne : u ≠ w := by
    rintro rfl
    exact snoc_not_subset_self u k h
  obtain ⟨t, ht, hbt, hut, hne, htw⟩ := hw.earlier hT hu hp.split huw hne
  have hnt : ¬ t ⊆ u := fun htu ↦ hne (ZFSet.ext fun _ ↦ ⟨fun a ↦ hut a, fun a ↦ htu a⟩)
  exact hb (hbt.subset (snoc_subset_of_comparable (hT.2.1 hu) (hT.2.1 ht) hk hnt
    (finSeqs_prefix_linear (hT.2.1 hv) (hT.2.1 ht) (hT.2.1 hw.mem) h htw)))

theorem MillerSite.equal_of_subset (hv : MillerSite n T v) (hT : IsMillerTree M T)
    (hw : MillerSite n T w) (hs : v ⊆ w) : v = w := by
  obtain ⟨-, -, u, hu, hp, k, hk, rfl⟩ := hw
  exact ((subset_snoc_iff (hT.2.1 hv.1) (hT.2.1 hu) hk).mp hs).resolve_right
    (hv.not_below hT hp)

theorem MillerSite.protected_of_below (hv : MillerSite n T v) (hT : IsMillerTree M T)
    (ht : t ∈ T) (hsp : MillerSplit T t) (hs : t ⊆ v) (hne : t ≠ v) :
    MillerProtected n T t := by
  obtain ⟨-, -, u, hu, hp, k, hk, rfl⟩ := hv
  have htu := ((subset_snoc_iff (hT.2.1 ht) (hT.2.1 hu) hk).mp hs).resolve_left hne
  by_cases he : t = u
  · exact he.symm ▸ hp
  obtain ⟨_, -, hb, h, -, -⟩ := hp.earlier hT ht hsp htu he
  exact (hb.subset h).protected ht hsp

/-- Below any refinement there is a split outside the protected set. -/
theorem IsMillerTree.unprotected {R : ZFSet.{u}} (hT : IsMillerTree M T)
    (hR : IsMillerTree M R) (hs : R ⊆ T) (hn : n ∈ ZFSet.omega) :
    ∃ t ∈ R, MillerSplit T t ∧ ¬ MillerProtected n T t := by
  obtain ⟨u, hu, -, hsp, hh⟩ := hR.long_split hR.2.2.1 (ZFSet.omega_succ hn)
  obtain ⟨k, -, -, hk⟩ := hsp _ ZFSet.omega_zero
  obtain ⟨t, ht, hsub, hsp'⟩ := hR.exists_split hk
  refine ⟨t, ht, hsp'.mono hs, fun hp ↦ ?_⟩
  have hut : u ⊆ t := fun _ hx ↦ hsub (subset_snoc _ _ hx)
  have hne : u ≠ t := by
    rintro rfl
    exact snoc_not_subset_self _ _ hsub
  obtain ⟨_, -, hb, h, -, -⟩ := hp.earlier hT (hs hu) (hsp.mono hs) hut hne
  exact ZFSet.mem_irrefl n ((hb.subset h).dom_subset (hh (ZFSet.mem_insert _ _)))

end TopologyByExample.Forcing
