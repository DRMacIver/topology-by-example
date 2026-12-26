/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.TowerQSet.Poset
public import TopologyByExample.Forcing.FilterLaver.Internal
import TopologyByExample.Forcing.PartitionForcing.Definability

/-!
# Filter-Laver forcing for a sequential family

Let `v` be a sequential family of sets of natural numbers. By the first property of such a family
the sets which are not positive form an ideal. A condition is a pair of a finite sequence of
natural numbers and an assignment of a set which is not positive to each finite sequence.
Extensions avoid the assigned values. This is Laver forcing with a filter: the filter consists of
the complements of the sets which are not positive, and it contains the members of the family. The
poset is σ-centred, and under the continuum hypothesis it has a copy on `ω₁`.

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver.
-/

public section

universe u

namespace TopologyByExample.Forcing

open TransitiveModel Hechler Avoid

variable {N : Set ZFSet.{u}} [TransitiveModel N] {o v φ ψ : ZFSet.{u}}

/-- A property implied by a positive one is positive. -/
theorem PositiveOn.mono {P Q : ZFSet.{u} → Prop} (h : PositiveOn o v P)
    (hPQ : ∀ n ∈ ZFSet.omega.{u}, P n → Q n) : PositiveOn o v Q := fun a ha k hk ↦
  let ⟨n, hn, hkn, hP, hv⟩ := h a ha k hk
  ⟨n, hn, hkn, hPQ n hn hP, hv⟩

/-- A property with only finitely many instances is not positive. -/
theorem not_positiveOn {P : ZFSet.{u} → Prop} (ho : ∃ a, a ∈ o) (h : ¬ Often P) :
    ¬ PositiveOn o v P := fun hP ↦
  let ⟨a, ha⟩ := ho
  h fun k hk ↦ let ⟨n, hn, hkn, hPn, _⟩ := hP a ha k hk; ⟨n, hn, hkn, hPn⟩

/-- One of two sets with a positive union is positive. -/
theorem IsSequentialIn.or {A Y : ZFSet.{u}} (h : IsSequentialIn N o v) (hA : A ∈ N) (hY : Y ∈ N)
    (hp : PositiveOn o v fun n ↦ n ∈ A ∨ n ∈ Y) :
    PositiveOn o v (· ∈ A) ∨ PositiveOn o v (· ∈ Y) :=
  (h.split _ (union_mem hA hY) _ hA (hp.mono fun _ _ h ↦ ZFSet.mem_union.mpr h)).imp
    (fun h ↦ h.mono fun _ _ h ↦ h.2)
    fun h ↦ h.mono fun _ _ h ↦ (ZFSet.mem_union.mp h.1).resolve_left h.2

namespace FilterLaver

/-- The assignments of sets which are not positive. -/
@[expose] noncomputable def null (N : Set ZFSet.{u}) [TransitiveModel N] (o v : ZFSet.{u}) :
    ZFSet.{u} :=
  ZFSet.sep (fun φ ↦ ∀ u ∈ FS.{u}, ¬ PositiveOn o v fun k ↦ ZFSet.pair u k ∈ φ)
    (powersetIn N (ZFSet.prod FS ZFSet.omega))

/-- Membership in the set of assignments. -/
theorem mem_null : φ ∈ null N o v ↔ φ ∈ N ∧ φ ⊆ ZFSet.prod FS ZFSet.omega ∧
    ∀ u ∈ FS.{u}, ¬ PositiveOn o v fun k ↦ ZFSet.pair u k ∈ φ :=
  ZFSet.mem_sep.trans (by rw [mem_powersetIn (prod_mem FS_mem omega_mem), and_assoc])

/-- The set of assignments belongs to the model. -/
theorem null_mem (ho : o ∈ N) (hv : v ∈ N) : null N o v ∈ N := by
  have hF : FS.{u} ∈ N := FS_mem
  exact sep_mem_of_definable (by unfold PositiveOn; zfdef)
    (powersetIn_mem (prod_mem FS_mem omega_mem))

/-- The empty assignment is allowed. -/
theorem empty_null (ho : ∃ a, a ∈ o) : ∅ ∈ null N o v :=
  mem_null.mpr ⟨empty_mem N, ZFSet.empty_subset _, fun _ _ ↦ not_positiveOn ho fun h ↦
    let ⟨_, _, _, h⟩ := h ∅ ZFSet.omega_zero; ZFSet.notMem_empty _ h⟩

/-- The section of a set of pairs belongs to the model. -/
theorem section_mem {u : ZFSet.{u}} (hu : u ∈ N) (hφ : φ ∈ N) :
    ZFSet.sep (fun k ↦ ZFSet.pair u k ∈ φ) ZFSet.omega ∈ N :=
  sep_mem_of_definable (by zfdef) omega_mem

/-- The union of two assignments is allowed. -/
theorem union_null (h : IsSequentialIn N o v) (hφ : φ ∈ null N o v) (hψ : ψ ∈ null N o v) :
    φ ∪ ψ ∈ null N o v := by
  obtain ⟨h1, h2, h3⟩ := mem_null.mp hφ
  obtain ⟨h1', h2', h3'⟩ := mem_null.mp hψ
  refine mem_null.mpr ⟨union_mem h1 h1', fun z hz ↦ (ZFSet.mem_union.mp hz).elim (h2 ·) (h2' ·),
    fun u hu hp ↦ ?_⟩
  have huN : u ∈ N := TransitiveModel.trans FS_mem hu
  rcases h.or (section_mem huN h1) (section_mem huN h1') (hp.mono fun k hk h ↦
    (ZFSet.mem_union.mp h).imp (ZFSet.mem_sep.mpr ⟨hk, ·⟩) (ZFSet.mem_sep.mpr ⟨hk, ·⟩)) with h | h
  · exact h3 u hu (h.mono fun _ _ h ↦ (ZFSet.mem_sep.mp h).2)
  · exact h3' u hu (h.mono fun _ _ h ↦ (ZFSet.mem_sep.mp h).2)

/-- Under the continuum hypothesis the poset has a copy on `ω₁`. -/
theorem exists_isCopy (hCH : CHIn N) (ho : o ∈ N) (hv : v ∈ N) (hne : ∃ a, a ∈ o) :
    ∃ R ∈ N, R ⊆ ZFSet.prod (aleph1In N) (aleph1In N) ∧
      ∃ e ∈ N, IsCopy (null N o v) R (aleph1In N) e :=
  Tower.exists_isCopy hCH (null_mem ho hv) ZFSet.sep_subset (empty_null hne)

/-- The copies of the poset are σ-centred. -/
theorem isSigmaCentredIn_of_copy {R O e : ZFSet.{u}} (h : IsCopy (null N o v) R O e)
    (hs : IsSequentialIn N o v) (ho : o ∈ N) (hv : v ∈ N) (hne : ∃ a, a ∈ o)
    {P : ForcingPoset N} (hP : P.P = O) (hR : P.le = R) (he : e ∈ N) : IsSigmaCentredIn N P :=
  Tower.isSigmaCentredIn_of_copy h (null_mem ho hv) (empty_null hne)
    (fun _ hφ _ hψ ↦ union_null hs hφ hψ) hP hR he

end FilterLaver

end TopologyByExample.Forcing
