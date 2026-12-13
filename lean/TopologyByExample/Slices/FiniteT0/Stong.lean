/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Slices.FiniteT0.Components
public import TopologyByExample.Slices.FiniteT0.Beat

/-!
# Stong's theorem on minimal finite spaces

Two homotopic maps from a finite space into a space with the topology of upper sets are joined by
a *fence*: a finite sequence of maps, each comparable pointwise with the next. Indeed, for a
homotopy `H` and a time `t`, every point `x` has `H (s, x) ≥ H (t, x)` for `s` near `t`; as there
are finitely many points, `H s ≥ H t` pointwise for `s` near `t`, so the times fence-related to
`0` form a clopen subset of the unit interval.

A finite poset without beat points is a *core* (a minimal finite space). If a self-map `f` of a
core satisfies `f ≤ id`, then `f` fixes every point: inductively from the minimal points, a point
`x` with `f x < x` would be a down beat point witnessed by `f x`. Dually for `f ≥ id`. Along a
fence the identity propagates, so a self-map of a core homotopic to the identity is the identity
(Stong). Consequently a core with two points is not contractible, a finite space is contractible
exactly when it dismantles to a point, and a finite space admits an H-space structure exactly
when one of its clopen subspaces dismantles to a point, or equivalently when the core it
dismantles to has an isolated point.

## Main results

* `TopologyByExample.FinitePoset.eqvGen_le_of_homotopic`: homotopic maps into a space with the
  topology of upper sets, from a finite space, are joined by a fence of comparable maps.
* `TopologyByExample.FinitePoset.eq_id_of_homotopic`: Stong's theorem, a self-map of a core
  homotopic to the identity is the identity.
* `TopologyByExample.FinitePoset.subsingleton_of_contractibleSpace`: a contractible core has at
  most one point.
* `TopologyByExample.FinitePoset.exists_dismantles_core`: every finite subposet dismantles onto a
  core.
* `TopologyByExample.FinitePoset.contractibleSpace_iff_exists_dismantles`: a finite space is
  contractible if and only if it dismantles to a point.
* `TopologyByExample.FinitePoset.admitsHSpaceStructure_iff_exists_clopen_dismantles`: a finite
  space admits an H-space structure if and only if a clopen subspace dismantles to a point.
* `TopologyByExample.FinitePoset.admitsHSpaceStructure_iff_of_dismantles_core`: if the space
  dismantles onto a core `c`, it admits an H-space structure if and only if `c` has a point
  comparable with no other point of `c`.

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public section

namespace TopologyByExample.FinitePoset

open Topology ContinuousMap Set

section Fence

/-- Homotopic maps from a finite space into a space with the topology of upper sets are joined
by a fence of maps, each comparable pointwise with the next. -/
theorem eqvGen_le_of_homotopic {X Y : Type*} [TopologicalSpace X] [Finite X]
    [TopologicalSpace Y] [Preorder Y] [Topology.IsUpperSet Y] {f g : C(X, Y)}
    (h : f.Homotopic g) : Relation.EqvGen (fun u v : C(X, Y) ↦ ∀ x, u x ≤ v x) f g := by
  obtain ⟨H⟩ := h
  let R := Relation.EqvGen (fun u v : C(X, Y) ↦ ∀ x, u x ≤ v x)
  have hloc (t : unitInterval) : ∀ᶠ s in 𝓝 t, ∀ x, H.curry t x ≤ H.curry s x := by
    rw [Filter.eventually_all]
    intro x
    have hc : Continuous fun s : unitInterval ↦ H (s, x) :=
      H.continuous.comp (continuous_id.prodMk continuous_const)
    have := hc.tendsto t
    rw [Topology.IsUpperSet.nhds_eq_principal_Ici (H (t, x)), Filter.tendsto_principal] at this
    exact this
  let A : Set unitInterval := {t | R f (H.curry t)}
  have hopen : IsOpen A := by
    rw [isOpen_iff_mem_nhds]
    intro t ht
    filter_upwards [hloc t] with s hs
    exact Relation.EqvGen.trans _ _ _ ht (Relation.EqvGen.rel _ _ hs)
  have hclosed : IsClosed A := by
    rw [← isOpen_compl_iff, isOpen_iff_mem_nhds]
    intro t ht
    filter_upwards [hloc t] with s hs hsA
    exact ht (Relation.EqvGen.trans _ _ _ hsA
      (Relation.EqvGen.symm _ _ (Relation.EqvGen.rel _ _ hs)))
  have h0 : (0 : unitInterval) ∈ A := by
    change R f (H.curry 0)
    have : H.curry 0 = f := ContinuousMap.ext fun x ↦ H.apply_zero x
    rw [this]
    exact Relation.EqvGen.refl _
  have hA : A = univ := IsClopen.eq_univ ⟨hclosed, hopen⟩ ⟨0, h0⟩
  have h1 : (1 : unitInterval) ∈ A := hA ▸ mem_univ _
  have : H.curry 1 = g := ContinuousMap.ext fun x ↦ H.apply_one x
  rw [← this]
  exact h1

end Fence

section Stong

variable {α : Type*} [PartialOrder α]

/-- On a finite poset without down beat points, a monotone map below the identity is the
identity. -/
theorem eq_of_le_self [Finite α] (hcore : ∀ x : α, ¬ IsDownBeatPoint x) {f : α → α}
    (hf : Monotone f) (hle : ∀ x, f x ≤ x) (x : α) : f x = x := by
  induction x using WellFoundedLT.induction with
  | _ x ih =>
    by_contra hne
    exact hcore x ⟨f x, lt_of_le_of_ne (hle x) hne, fun z hz ↦ (ih z hz) ▸ hf hz.le⟩

/-- On a finite poset without up beat points, a monotone map above the identity is the
identity. -/
theorem eq_of_self_le [Finite α] (hcore : ∀ x : α, ¬ IsUpBeatPoint x) {f : α → α}
    (hf : Monotone f) (hle : ∀ x, x ≤ f x) (x : α) : f x = x := by
  induction x using WellFoundedGT.induction with
  | _ x ih =>
    by_contra hne
    exact hcore x ⟨f x, lt_of_le_of_ne (hle x) (Ne.symm hne), fun z hz ↦ (ih z hz) ▸ hf hz.le⟩

variable [TopologicalSpace α] [Topology.IsUpperSet α]

/-- **Stong's theorem.** On a finite space with the topology of upper sets and without beat
points, a self-map homotopic to the identity is the identity. -/
theorem eq_id_of_homotopic [Finite α] (hcore : ∀ x : α, ¬ IsBeatPoint x) {f : C(α, α)}
    (h : f.Homotopic (ContinuousMap.id α)) : f = ContinuousMap.id α := by
  have hdown (x : α) : ¬ IsDownBeatPoint x := fun hx ↦ hcore x (Or.inl hx)
  have hup (x : α) : ¬ IsUpBeatPoint x := fun hx ↦ hcore x (Or.inr hx)
  have hmono (u : C(α, α)) : Monotone u :=
    Topology.IsUpperSet.monotone_iff_continuous.2 u.continuous
  have key : ∀ u v : C(α, α), Relation.EqvGen (fun u v : C(α, α) ↦ ∀ x, u x ≤ v x) u v →
      (u = ContinuousMap.id α ↔ v = ContinuousMap.id α) := by
    intro u v huv
    induction huv with
    | rel u v hle =>
      constructor
      · rintro rfl
        exact ContinuousMap.ext (eq_of_self_le hup (hmono v) hle)
      · rintro rfl
        exact ContinuousMap.ext (eq_of_le_self hdown (hmono u) hle)
    | refl => exact Iff.rfl
    | symm _ _ _ ih => exact ih.symm
    | trans _ _ _ _ _ ih1 ih2 => exact ih1.trans ih2
  exact (key _ _ (eqvGen_le_of_homotopic h)).2 rfl

/-- A contractible finite space with the topology of upper sets and without beat points has at
most one point. -/
theorem subsingleton_of_contractibleSpace [Finite α] (hcore : ∀ x : α, ¬ IsBeatPoint x)
    [ContractibleSpace α] : Subsingleton α := by
  obtain ⟨c, hc⟩ := id_nullhomotopic α
  have := eq_id_of_homotopic hcore hc.symm
  exact ⟨fun a b ↦ by
    have ha := DFunLike.congr_fun this a
    have hb := DFunLike.congr_fun this b
    simp only [ContinuousMap.const_apply, ContinuousMap.id_apply] at ha hb
    rw [← ha, ← hb]⟩

/-- A finite space with the topology of upper sets, without beat points and with two points, is
not contractible. -/
theorem not_contractibleSpace_of_nontrivial [Finite α] (hcore : ∀ x : α, ¬ IsBeatPoint x)
    [Nontrivial α] : ¬ ContractibleSpace α := fun _ ↦
  not_subsingleton α (subsingleton_of_contractibleSpace hcore)

end Stong

section Finsets

variable {α : Type*} [PartialOrder α]

/-- A point of a finset is a down beat point of the subposet exactly when it is a down beat
point of the finset in the relative sense. -/
theorem isDownBeatPoint_subtype_iff {s : Finset α} (x : s) :
    IsDownBeatPoint x ↔ IsDownBeatPointIn s x := by
  simp only [IsDownBeatPoint, IsDownBeatPointIn, Subtype.exists, Subtype.forall,
    Subtype.mk_le_mk, x.property, true_and]
  constructor
  · rintro ⟨y, hy, hyx, h⟩
    exact ⟨y, hy, hyx, h⟩
  · rintro ⟨y, hy, hyx, h⟩
    exact ⟨y, hy, hyx, h⟩

/-- A point of a finset is an up beat point of the subposet exactly when it is an up beat point
of the finset in the relative sense. -/
theorem isUpBeatPoint_subtype_iff {s : Finset α} (x : s) :
    IsUpBeatPoint x ↔ IsUpBeatPointIn s x := by
  simp only [IsUpBeatPoint, IsUpBeatPointIn, Subtype.exists, Subtype.forall,
    Subtype.mk_le_mk, x.property, true_and]
  constructor
  · rintro ⟨y, hy, hyx, h⟩
    exact ⟨y, hy, hyx, h⟩
  · rintro ⟨y, hy, hyx, h⟩
    exact ⟨y, hy, hyx, h⟩

/-- A finset has no beat points exactly when its subposet has none. -/
theorem hasNoBeatPointIn_iff {s : Finset α} :
    HasNoBeatPointIn s ↔ ∀ x : s, ¬ IsBeatPoint x := by
  simp only [HasNoBeatPointIn, IsBeatPoint, IsBeatPointIn, isDownBeatPoint_subtype_iff,
    isUpBeatPoint_subtype_iff, Subtype.forall]

variable [DecidableEq α]

/-- Every finset dismantles onto a finset without beat points. -/
theorem exists_dismantles_core (s : Finset α) : ∃ c, Dismantles s c ∧ HasNoBeatPointIn c := by
  induction s using Finset.strongInduction with
  | H s ih =>
    by_cases hs : HasNoBeatPointIn s
    · exact ⟨s, .refl s, hs⟩
    · simp only [HasNoBeatPointIn, not_forall, not_not] at hs
      obtain ⟨x, hx, hbeat⟩ := hs
      obtain ⟨c, hc, hcore⟩ := ih (s.erase x) (Finset.erase_ssubset hx)
      exact ⟨c, .erase hbeat hc, hcore⟩

/-- Dismantling never empties a nonempty finset. -/
theorem Dismantles.nonempty {s t : Finset α} (h : Dismantles s t) (hs : s.Nonempty) :
    t.Nonempty := by
  induction h with
  | refl s => exact hs
  | erase hx _ ih =>
    apply ih
    rcases hx with ⟨-, y, hy, hyx, -⟩ | ⟨-, y, hy, hxy, -⟩
    · exact ⟨y, Finset.mem_erase.2 ⟨hyx.ne, hy⟩⟩
    · exact ⟨y, Finset.mem_erase.2 ⟨hxy.ne', hy⟩⟩

/-- Restricting a dismantling to a subset that is both an upper and a lower set. -/
theorem Dismantles.inter {s t P : Finset α} (h : Dismantles s t)
    (hup : IsUpperSet (P : Set α)) (hlow : IsLowerSet (P : Set α)) :
    Dismantles (s ∩ P) (t ∩ P) := by
  induction h with
  | refl s => exact .refl _
  | @erase s t x hx _ ih =>
    by_cases hxP : x ∈ P
    · have heq : s.erase x ∩ P = (s ∩ P).erase x := Finset.erase_inter _ _ _
      rw [heq] at ih
      refine .erase ?_ ih
      rcases hx with ⟨hxs, y, hy, hyx, hmax⟩ | ⟨hxs, y, hy, hxy, hmin⟩
      · refine Or.inl ⟨Finset.mem_inter.2 ⟨hxs, hxP⟩, y,
          Finset.mem_inter.2 ⟨hy, hlow hyx.le hxP⟩, hyx, fun z hz hzx ↦ ?_⟩
        exact hmax z (Finset.mem_inter.1 hz).1 hzx
      · refine Or.inr ⟨Finset.mem_inter.2 ⟨hxs, hxP⟩, y,
          Finset.mem_inter.2 ⟨hy, hup hxy.le hxP⟩, hxy, fun z hz hxz ↦ ?_⟩
        exact hmin z (Finset.mem_inter.1 hz).1 hxz
    · have heq : s.erase x ∩ P = s ∩ P := by
        ext z
        simp only [Finset.mem_inter, Finset.mem_erase]
        constructor
        · rintro ⟨⟨-, hz⟩, hzP⟩
          exact ⟨hz, hzP⟩
        · rintro ⟨hz, hzP⟩
          exact ⟨⟨fun h ↦ hxP (h ▸ hzP), hz⟩, hzP⟩
      rwa [heq] at ih

/-- Intersecting a finset without beat points with an upper and lower set leaves no beat
points. -/
theorem HasNoBeatPointIn.inter {c P : Finset α} (hc : HasNoBeatPointIn c)
    (hup : IsUpperSet (P : Set α)) (hlow : IsLowerSet (P : Set α)) :
    HasNoBeatPointIn (c ∩ P) := by
  intro x hx hbeat
  obtain ⟨hxc, hxP⟩ := Finset.mem_inter.1 hx
  apply hc x hxc
  rcases hbeat with ⟨-, y, hy, hyx, hmax⟩ | ⟨-, y, hy, hxy, hmin⟩
  · exact Or.inl ⟨hxc, y, (Finset.mem_inter.1 hy).1, hyx, fun z hz hzx ↦
      hmax z (Finset.mem_inter.2 ⟨hz, hlow hzx.le hxP⟩) hzx⟩
  · exact Or.inr ⟨hxc, y, (Finset.mem_inter.1 hy).1, hxy, fun z hz hxz ↦
      hmin z (Finset.mem_inter.2 ⟨hz, hup hxz.le hxP⟩) hxz⟩

variable [TopologicalSpace α] [Topology.IsUpperSet α]

omit [DecidableEq α] in
/-- A finset without beat points whose subspace is contractible is a single point. -/
theorem HasNoBeatPointIn.eq_singleton_of_contractibleSpace {c : Finset α}
    (hc : HasNoBeatPointIn c) [ContractibleSpace c] : ∃ e, c = {e} := by
  have := subsingleton_of_contractibleSpace (hasNoBeatPointIn_iff.1 hc)
  obtain ⟨⟨e, he⟩⟩ := (inferInstance : Nonempty c)
  exact ⟨e, Finset.eq_singleton_iff_unique_mem.2 ⟨he, fun z hz ↦
    congrArg Subtype.val (Subsingleton.elim (⟨z, hz⟩ : c) ⟨e, he⟩)⟩⟩

/-- A finite subspace is contractible exactly when it dismantles to a point. -/
theorem Finset.contractibleSpace_iff_exists_dismantles (s : Finset α) :
    ContractibleSpace s ↔ ∃ e, Dismantles s {e} := by
  constructor
  · intro hs
    obtain ⟨c, hsc, hc⟩ := exists_dismantles_core s
    have : ContractibleSpace c := hsc.homotopyEquiv.symm.contractibleSpace
    obtain ⟨e, rfl⟩ := hc.eq_singleton_of_contractibleSpace
    exact ⟨e, hsc⟩
  · rintro ⟨e, h⟩
    exact h.contractibleSpace

/-- If a finite subspace dismantles onto `c` without beat points, it is contractible exactly
when `c` is a single point. -/
theorem Dismantles.contractibleSpace_iff {s c : Finset α} (h : Dismantles s c)
    (hc : HasNoBeatPointIn c) : ContractibleSpace s ↔ ∃ e, c = {e} := by
  constructor
  · intro _
    have : ContractibleSpace c := h.homotopyEquiv.symm.contractibleSpace
    exact hc.eq_singleton_of_contractibleSpace
  · rintro ⟨e, rfl⟩
    exact h.contractibleSpace

/-- A finite space with the topology of upper sets is contractible exactly when it dismantles to
a point. -/
theorem contractibleSpace_iff_exists_dismantles [Fintype α] :
    ContractibleSpace α ↔ ∃ e : α, Dismantles Finset.univ {e} :=
  univHomeomorph.contractibleSpace_iff.symm.trans
    (Finset.contractibleSpace_iff_exists_dismantles _)

/-- A finite space with the topology of upper sets dismantling onto a finset without beat
points and with at least two points is not contractible. -/
theorem not_contractibleSpace_of_dismantles [Fintype α] {c : Finset α}
    (h : Dismantles Finset.univ c) (hc : HasNoBeatPointIn c) (hcard : 1 < c.card) :
    ¬ ContractibleSpace α := by
  intro hα
  have : ContractibleSpace (Finset.univ : Finset α) := univHomeomorph.contractibleSpace
  obtain ⟨e, rfl⟩ := (h.contractibleSpace_iff hc).1 this
  simp at hcard

omit [DecidableEq α] in
/-- The topology of upper sets of a partial order is T₀. -/
theorem t0Space_of_isUpperSet : T0Space α :=
  t0Space_iff_inseparable α |>.2 fun _ _ h ↦ le_antisymm
    (Topology.IsUpperSet.specializes_iff_le.1 h.specializes')
    (Topology.IsUpperSet.specializes_iff_le.1 h.specializes)

omit [DecidableEq α] in
/-- A finset is clopen in the topology of upper sets when it is an upper and a lower set. -/
theorem isClopen_finset_iff {s : Finset α} :
    IsClopen (s : Set α) ↔ IsUpperSet (s : Set α) ∧ IsLowerSet (s : Set α) := by
  rw [IsClopen, Topology.IsUpperSet.isClosed_iff_isLower, Topology.IsUpperSet.isOpen_iff_isUpperSet,
    and_comm]

/-- A finite space with the topology of upper sets admits an H-space structure if one of its
clopen subspaces dismantles to a point. -/
theorem admitsHSpaceStructure_of_clopen_dismantles {s : Finset α} {e : α}
    (hup : IsUpperSet (s : Set α)) (hlow : IsLowerSet (s : Set α)) (h : Dismantles s {e}) :
    AdmitsHSpaceStructure α := by
  obtain ⟨⟨hs⟩⟩ := h.admitsHSpaceStructure
  exact ⟨⟨FiniteT0.hSpaceOfClopenSubtype (s := (s : Set α)) (isClopen_finset_iff.2 ⟨hup, hlow⟩)
    hs⟩⟩

/-- A finite space with the topology of upper sets admits an H-space structure if and only if
one of its clopen subspaces dismantles to a point. -/
theorem admitsHSpaceStructure_iff_exists_clopen_dismantles [Finite α] :
    AdmitsHSpaceStructure α ↔ ∃ (s : Finset α) (e : α),
      IsUpperSet (s : Set α) ∧ IsLowerSet (s : Set α) ∧ Dismantles s {e} := by
  constructor
  · intro h
    have := t0Space_of_isUpperSet (α := α)
    obtain ⟨x, hx⟩ := FiniteT0.exists_contractible_pathComponent h
    classical
    let s : Finset α := (Set.toFinite (pathComponent x)).toFinset
    have hcoe : (s : Set α) = pathComponent x := Set.Finite.coe_toFinset _
    have hclopen : IsClopen (s : Set α) := hcoe ▸ FiniteT0.isClopen_pathComponent x
    have h1 : ContractibleSpace (s : Set α) :=
      (Homeomorph.setCongr hcoe).contractibleSpace
    have : ContractibleSpace s := h1
    obtain ⟨e, he⟩ := (Finset.contractibleSpace_iff_exists_dismantles s).1 this
    exact ⟨s, e, (isClopen_finset_iff.1 hclopen).1, (isClopen_finset_iff.1 hclopen).2, he⟩
  · rintro ⟨s, e, hup, hlow, h⟩
    exact admitsHSpaceStructure_of_clopen_dismantles hup hlow h

/-- A point of a finset comparable with no other point of it. -/
def IsIsolatedIn (c : Finset α) (q : α) : Prop :=
  q ∈ c ∧ ∀ z ∈ c, z ≤ q ∨ q ≤ z → z = q

instance [DecidableLE α] (c : Finset α) (q : α) : Decidable (IsIsolatedIn c q) := by
  unfold IsIsolatedIn
  infer_instance

/-- If a finite space admits an H-space structure, any finset without beat points it dismantles
onto has an isolated point. -/
theorem exists_isIsolatedIn_of_admitsHSpaceStructure [Fintype α] {c : Finset α}
    (h : Dismantles Finset.univ c) (hc : HasNoBeatPointIn c) (hH : AdmitsHSpaceStructure α) :
    ∃ q, IsIsolatedIn c q := by
  obtain ⟨P, e, hup, hlow, hP⟩ := admitsHSpaceStructure_iff_exists_clopen_dismantles.1 hH
  have hPc : Dismantles P (c ∩ P) := by
    simpa using h.inter hup hlow
  have : ContractibleSpace P := hP.contractibleSpace
  obtain ⟨q, hq⟩ := (hPc.contractibleSpace_iff (hc.inter hup hlow)).1 this
  have hqcP : q ∈ c ∩ P := hq ▸ Finset.mem_singleton_self q
  obtain ⟨hqc, hqP⟩ := Finset.mem_inter.1 hqcP
  refine ⟨q, hqc, fun z hz hcomp ↦ ?_⟩
  have hzP : z ∈ P := hcomp.elim (fun hzq ↦ hlow hzq hqP) (fun hqz ↦ hup hqz hqP)
  have : z ∈ c ∩ P := Finset.mem_inter.2 ⟨hz, hzP⟩
  rw [hq] at this
  exact Finset.mem_singleton.1 this

/-- A finite space dismantling onto a finset without beat points with no isolated point admits
no H-space structure. -/
theorem not_admitsHSpaceStructure_of_dismantles [Fintype α] {c : Finset α}
    (h : Dismantles Finset.univ c) (hc : HasNoBeatPointIn c) (hiso : ∀ q ∈ c, ¬ IsIsolatedIn c q) :
    ¬ AdmitsHSpaceStructure α := fun hH ↦ by
  obtain ⟨q, hq⟩ := exists_isIsolatedIn_of_admitsHSpaceStructure h hc hH
  exact hiso q hq.1 hq

/-- A finite space with the topology of upper sets admits an H-space structure if a finset it
dismantles onto has an isolated point. The path component of that point dismantles onto it. -/
theorem admitsHSpaceStructure_of_isIsolatedIn [Fintype α] {c : Finset α} {q : α}
    (h : Dismantles Finset.univ c) (hq : IsIsolatedIn c q) : AdmitsHSpaceStructure α := by
  classical
  let P : Finset α := (Set.toFinite (pathComponent q)).toFinset
  have hcoe : (P : Set α) = pathComponent q := Set.Finite.coe_toFinset _
  have hclopen : IsClopen (P : Set α) := hcoe ▸ FiniteT0.isClopen_pathComponent q
  obtain ⟨hup, hlow⟩ := isClopen_finset_iff.1 hclopen
  have hPc : Dismantles P (c ∩ P) := by
    simpa using h.inter hup hlow
  have hqP : q ∈ P := by
    rw [← Finset.mem_coe, hcoe]
    exact mem_pathComponent_self q
  have hqcP : q ∈ c ∩ P := Finset.mem_inter.2 ⟨hq.1, hqP⟩
  suffices hcP : c ∩ P = {q} by
    exact admitsHSpaceStructure_of_clopen_dismantles hup hlow (hcP ▸ hPc)
  obtain ⟨r, hr, -⟩ := hPc.homotopicRel
  have hPconn : PreconnectedSpace P := by
    have : IsPreconnected (P : Set α) := hcoe ▸
      (isPathConnected_pathComponent (x := q)).isConnected.isPreconnected
    exact isPreconnected_iff_preconnectedSpace.1 this
  have hsurj : Function.Surjective r := fun a ↦ ⟨_, hr a⟩
  have hconn : PreconnectedSpace (c ∩ P : Finset α) := ⟨by
    rw [← hsurj.range_eq]
    exact isPreconnected_range r.continuous⟩
  let q' : (c ∩ P : Finset α) := ⟨q, hqcP⟩
  have hiso (w : (c ∩ P : Finset α)) (hw : q' ≤ w ∨ w ≤ q') : w = q' :=
    Subtype.ext (hq.2 w (Finset.mem_inter.1 w.property).1 hw.symm)
  have hcl : IsClopen ({q'} : Set (c ∩ P : Finset α)) := by
    refine ⟨Topology.IsUpperSet.isClosed_iff_isLower.2 ?_,
      Topology.IsUpperSet.isOpen_iff_isUpperSet.2 ?_⟩
    · intro a b hab ha
      rw [Set.mem_singleton_iff] at ha ⊢
      subst ha
      exact hiso b (Or.inr hab)
    · intro a b hab ha
      rw [Set.mem_singleton_iff] at ha ⊢
      subst ha
      exact hiso b (Or.inl hab)
  have huniv := hcl.eq_univ ⟨q', rfl⟩
  refine Finset.eq_singleton_iff_unique_mem.2 ⟨hqcP, fun z hz ↦ ?_⟩
  have : (⟨z, hz⟩ : (c ∩ P : Finset α)) ∈ ({q'} : Set (c ∩ P : Finset α)) := huniv ▸ mem_univ _
  exact congrArg Subtype.val (Set.mem_singleton_iff.1 this)

/-- **Certificate form.** If a finite space with the topology of upper sets dismantles onto a
finset `c` without beat points, it admits an H-space structure if and only if some point of `c`
is comparable with no other point of `c`. -/
theorem admitsHSpaceStructure_iff_of_dismantles_core [Fintype α] {c : Finset α}
    (h : Dismantles Finset.univ c) (hc : HasNoBeatPointIn c) :
    AdmitsHSpaceStructure α ↔ ∃ q, IsIsolatedIn c q :=
  ⟨exists_isIsolatedIn_of_admitsHSpaceStructure h hc,
    fun ⟨_, hq⟩ ↦ admitsHSpaceStructure_of_isIsolatedIn h hq⟩

end Finsets

end TopologyByExample.FinitePoset
