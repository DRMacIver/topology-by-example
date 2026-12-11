/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import Mathlib.Topology.Homotopy.Contractible
public import Mathlib.Topology.Homotopy.HSpaces
public import TopologyByExample.Slices.FiniteT0.Maps
public import TopologyByExample.Theorems.CWComplexProperties
public import TopologyByExample.Slices.FiniteT0.BeatDefs

/-!
# Removing beat points from finite spaces

Let `s` be a finite subposet of a partial order and `x` a beat point of `s`, witnessed by `y`.
The map sending `x` to `y` and fixing the other points is an order-preserving retraction of `s`
onto `s \ {x}` which is comparable with the identity. In the topology of upper sets, comparable
maps are homotopic relative to the set where they agree, so `s \ {x}` is a strong deformation
retract of `s`. For the fixed-point property comparability is also enough: a fixed point `p` of
`r ∘ f` satisfies `p = r (f p)`, which is comparable with `f p`, and iterating `f` from a point
comparable with its image reaches a fixed point.

A finset *dismantles* onto another if the second is reached from the first by removing beat
points one at a time. Dismantling is the shape of the certificates used for finite spaces:
`DismantlesAlong s l t` checks the list `l` of removed points, and is decidable.

## Main results

* `TopologyByExample.FinitePoset.orderFixedPointProperty_iff_of_retract`: the order fixed-point
  property passes between a finite poset and a retract along a retraction comparable with the
  identity.
* `TopologyByExample.FinitePoset.Dismantles.orderFixedPointProperty_iff`: dismantling preserves
  the order fixed-point property.
* `TopologyByExample.FinitePoset.Dismantles.homotopicRel`: dismantling `s` onto `t` gives a
  retraction `r` with `i ∘ r` homotopic to the identity relative to `t`.
* `TopologyByExample.FinitePoset.Dismantles.homotopyEquiv`: so `s` and `t` are homotopy
  equivalent.
* `TopologyByExample.FinitePoset.contractibleSpace_of_dismantles`,
  `admitsHSpaceStructure_of_dismantles`, `fixedPointProperty_of_dismantles`: a finite space that
  dismantles to a point is contractible, admits an H-space structure and has the fixed-point
  property.

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public section

namespace TopologyByExample.FinitePoset

open Topology ContinuousMap

section Order

variable {α : Type*} [PartialOrder α]

/-- A monotone self-map of a finite poset has a fixed point above any point below its image. -/
theorem exists_apply_eq_of_le_apply [Finite α] {f : α → α} (hf : Monotone f) {a : α}
    (ha : a ≤ f a) : ∃ b, f b = b := by
  let u : ℕ → α := fun n ↦ f^[n] a
  have hstep (n : ℕ) : f^[n] a ≤ f^[n + 1] a := by
    induction n with
    | zero => exact ha
    | succ n ih =>
      rw [Function.iterate_succ_apply' f (n + 1) a]
      conv_lhs => rw [Function.iterate_succ_apply']
      exact hf ih
  have hu : Monotone u := monotone_nat_of_le_succ hstep
  obtain ⟨n, m, hne, heq⟩ := Finite.exists_ne_map_eq_of_infinite u
  have key (n m : ℕ) (hnm : n < m) (heq : u n = u m) : f (u n) = u n := by
    have h1 : u n ≤ u (n + 1) := hu (Nat.le_succ n)
    have h2 : u (n + 1) ≤ u m := hu hnm
    have : u (n + 1) = f (u n) := Function.iterate_succ_apply' f n a
    rw [← this]
    exact le_antisymm (h2.trans heq.ge) h1
  rcases lt_or_gt_of_ne hne with h | h
  · exact ⟨u n, key n m h heq⟩
  · exact ⟨u m, key m n h heq.symm⟩

/-- A monotone self-map of a finite poset has a fixed point below any point above its image. -/
theorem exists_apply_eq_of_apply_le [Finite α] {f : α → α} (hf : Monotone f) {a : α}
    (ha : f a ≤ a) : ∃ b, f b = b :=
  exists_apply_eq_of_le_apply (α := αᵒᵈ) (f := fun b ↦ OrderDual.toDual (f (OrderDual.ofDual b)))
    hf.dual (a := OrderDual.toDual a) ha

/-- The order fixed-point property passes between a finite subposet `s` and a subposet `t ⊆ s`
which is a retract of `s` along an order-preserving retraction comparable with the identity. -/
theorem orderFixedPointProperty_iff_of_retract {s t : Finset α} (hts : t ⊆ s) (r : α → α)
    (hmem : ∀ a ∈ s, r a ∈ t) (hfix : ∀ a ∈ t, r a = a)
    (hmono : ∀ a ∈ s, ∀ b ∈ s, a ≤ b → r a ≤ r b)
    (hcomp : ∀ a ∈ s, r a ≤ a ∨ a ≤ r a) :
    OrderFixedPointProperty s ↔ OrderFixedPointProperty t := by
  constructor
  · intro h g hg
    obtain ⟨p, hp⟩ := h (fun a ↦ ⟨g ⟨r a, hmem a a.property⟩, hts (g _).property⟩)
      (fun a b hab ↦ hg _ _ (hmono _ a.property _ b.property hab))
    have hpt : (p : α) ∈ t := by
      rw [← congrArg Subtype.val hp]
      exact (g _).property
    refine ⟨⟨p, hpt⟩, Subtype.ext ?_⟩
    have hv := congrArg Subtype.val hp
    have hr : (⟨r p, hmem p p.property⟩ : t) = ⟨p, hpt⟩ := Subtype.ext (hfix _ hpt)
    rw [hr] at hv
    exact hv
  · intro h f hf
    obtain ⟨p, hp⟩ := h (fun a ↦ ⟨r (f ⟨a, hts a.property⟩), hmem _ (f _).property⟩)
      (fun a b hab ↦ hmono _ (f _).property _ (f _).property (hf _ _ hab))
    let q : s := ⟨p, hts p.property⟩
    have hq : r (f q) = q := congrArg Subtype.val hp
    rcases hcomp _ (f q).property with h1 | h1
    · exact exists_apply_eq_of_le_apply (fun a b h ↦ hf a b h) (a := q)
        (show (q : α) ≤ f q from hq ▸ h1)
    · exact exists_apply_eq_of_apply_le (fun a b h ↦ hf a b h) (a := q)
        (show (f q : α) ≤ q from hq ▸ h1)

variable [DecidableEq α]

/-- Removing a beat point: the retraction sending the beat point to its witness preserves the
order on `s`, fixes `s \ {x}` and is comparable with the identity, uniformly in one
direction. -/
theorem exists_retract_of_isBeatPointIn {s : Finset α} {x : α} (h : IsBeatPointIn s x) :
    ∃ r : α → α, (∀ a ∈ s, r a ∈ s.erase x) ∧ (∀ a ∈ s.erase x, r a = a) ∧
      (∀ a ∈ s, ∀ b ∈ s, a ≤ b → r a ≤ r b) ∧
      ((∀ a ∈ s, r a ≤ a) ∨ (∀ a ∈ s, a ≤ r a)) := by
  rcases h with ⟨hx, y, hy, hyx, hmax⟩ | ⟨hx, y, hy, hxy, hmin⟩
  · refine ⟨fun a ↦ if a = x then y else a, ?_, ?_, ?_, Or.inl ?_⟩
    · intro a ha
      by_cases hax : a = x
      · simp only [hax, ↓reduceIte]
        exact Finset.mem_erase.2 ⟨hyx.ne, hy⟩
      · simp only [hax, ↓reduceIte]
        exact Finset.mem_erase.2 ⟨hax, ha⟩
    · intro a ha
      simp [(Finset.mem_erase.1 ha).1]
    · intro a ha b hb hab
      by_cases hax : a = x <;> by_cases hbx : b = x
      · simp [hax, hbx]
      · subst hax
        simpa [hbx] using hyx.le.trans hab
      · subst hbx
        simpa [hax] using hmax a ha (lt_of_le_of_ne hab hax)
      · simpa [hax, hbx] using hab
    · intro a _
      by_cases hax : a = x
      · simp only [hax, ↓reduceIte]
        exact hyx.le
      · simp [hax]
  · refine ⟨fun a ↦ if a = x then y else a, ?_, ?_, ?_, Or.inr ?_⟩
    · intro a ha
      by_cases hax : a = x
      · simp only [hax, ↓reduceIte]
        exact Finset.mem_erase.2 ⟨hxy.ne', hy⟩
      · simp only [hax, ↓reduceIte]
        exact Finset.mem_erase.2 ⟨hax, ha⟩
    · intro a ha
      simp [(Finset.mem_erase.1 ha).1]
    · intro a ha b hb hab
      by_cases hax : a = x <;> by_cases hbx : b = x
      · simp [hax, hbx]
      · subst hax
        simpa [hbx] using hmin b hb (lt_of_le_of_ne hab (Ne.symm hbx))
      · subst hbx
        simpa [hax] using hab.trans hxy.le
      · simpa [hax, hbx] using hab
    · intro a _
      by_cases hax : a = x
      · simp only [hax, ↓reduceIte]
        exact hxy.le
      · simp [hax]

/-- Removing a beat point preserves the order fixed-point property. -/
theorem orderFixedPointProperty_erase_iff {s : Finset α} {x : α} (h : IsBeatPointIn s x) :
    OrderFixedPointProperty s ↔ OrderFixedPointProperty (s.erase x) := by
  obtain ⟨r, hmem, hfix, hmono, hcomp⟩ := exists_retract_of_isBeatPointIn h
  refine orderFixedPointProperty_iff_of_retract (Finset.erase_subset x s) r hmem hfix hmono ?_
  rcases hcomp with hc | hc
  · exact fun a ha ↦ Or.inl (hc a ha)
  · exact fun a ha ↦ Or.inr (hc a ha)

/-- `Dismantles s t`: the finset `t` is obtained from `s` by removing beat points one at a
time. -/
inductive Dismantles : Finset α → Finset α → Prop
  /-- Every finset dismantles onto itself. -/
  | refl (s : Finset α) : Dismantles s s
  /-- Remove a beat point of `s`, then continue. -/
  | erase {s t : Finset α} {x : α} : IsBeatPointIn s x → Dismantles (s.erase x) t →
      Dismantles s t

/-- A dismantling certificate: the list of beat points removed, in order. -/
def DismantlesAlong : Finset α → List α → Finset α → Prop
  | s, [], t => s = t
  | s, x :: l, t => IsBeatPointIn s x ∧ DismantlesAlong (s.erase x) l t

instance decidableDismantlesAlong [DecidableLE α] [DecidableLT α] :
    (s : Finset α) → (l : List α) → (t : Finset α) → Decidable (DismantlesAlong s l t)
  | s, [], t => inferInstanceAs (Decidable (s = t))
  | s, x :: l, t =>
    have := decidableDismantlesAlong (s.erase x) l t
    inferInstanceAs (Decidable (IsBeatPointIn s x ∧ DismantlesAlong (s.erase x) l t))

/-- A checked dismantling certificate gives a dismantling. -/
theorem DismantlesAlong.dismantles : {s t : Finset α} → {l : List α} →
    DismantlesAlong s l t → Dismantles s t
  | s, _, [], h => h ▸ Dismantles.refl s
  | _, _, _ :: _, h => Dismantles.erase h.1 (DismantlesAlong.dismantles h.2)

/-- Every dismantling is witnessed by a certificate. -/
theorem Dismantles.exists_dismantlesAlong {s t : Finset α} (h : Dismantles s t) :
    ∃ l, DismantlesAlong s l t := by
  induction h with
  | refl s => exact ⟨[], rfl⟩
  | erase hx _ ih =>
    obtain ⟨l, hl⟩ := ih
    exact ⟨_ :: l, hx, hl⟩

/-- Dismantling only removes points. -/
theorem Dismantles.subset {s t : Finset α} (h : Dismantles s t) : t ⊆ s := by
  induction h with
  | refl s => exact subset_rfl
  | erase _ _ ih => exact ih.trans (Finset.erase_subset _ _)

/-- Dismantlings compose. -/
theorem Dismantles.trans {s t u : Finset α} (h : Dismantles s t) (h' : Dismantles t u) :
    Dismantles s u := by
  induction h with
  | refl s => exact h'
  | erase hx _ ih => exact .erase hx (ih h')

/-- Dismantling preserves the order fixed-point property. -/
theorem Dismantles.orderFixedPointProperty_iff {s t : Finset α} (h : Dismantles s t) :
    OrderFixedPointProperty s ↔ OrderFixedPointProperty t := by
  induction h with
  | refl s => exact Iff.rfl
  | erase hx _ ih => exact (orderFixedPointProperty_erase_iff hx).trans ih

omit [DecidableEq α] in
/-- A one-point poset has the order fixed-point property. -/
theorem orderFixedPointProperty_singleton (e : α) :
    OrderFixedPointProperty ({e} : Finset α) :=
  fun f _ ↦ ⟨⟨e, Finset.mem_singleton_self e⟩,
    Subtype.ext (Finset.mem_singleton.1 (f _).property)⟩

omit [DecidableEq α] in
/-- The order fixed-point property of a finite poset is that of its universal finset. -/
theorem orderFixedPointProperty_univ_iff [Fintype α] :
    OrderFixedPointProperty (Finset.univ : Finset α) ↔ OrderFixedPointProperty α := by
  constructor
  · intro h f hf
    obtain ⟨p, hp⟩ := h (fun a ↦ ⟨f a, Finset.mem_univ _⟩) (fun a b hab ↦ hf _ _ hab)
    exact ⟨p, congrArg Subtype.val hp⟩
  · intro h f hf
    obtain ⟨p, hp⟩ := h (fun a ↦ f ⟨a, Finset.mem_univ _⟩) (fun a b hab ↦ hf _ _ hab)
    exact ⟨⟨p, Finset.mem_univ _⟩, Subtype.ext hp⟩

/-- A finite poset dismantling onto `t` has the order fixed-point property exactly when `t`
does. -/
theorem orderFixedPointProperty_iff_of_dismantles [Fintype α] {t : Finset α}
    (h : Dismantles Finset.univ t) :
    OrderFixedPointProperty α ↔ OrderFixedPointProperty t :=
  orderFixedPointProperty_univ_iff.symm.trans h.orderFixedPointProperty_iff

/-- A finite poset dismantling onto a point has the order fixed-point property. -/
theorem orderFixedPointProperty_of_dismantles [Fintype α] {e : α}
    (h : Dismantles Finset.univ {e}) : OrderFixedPointProperty α :=
  (orderFixedPointProperty_iff_of_dismantles h).2 (orderFixedPointProperty_singleton e)

end Order

section Topology

variable {α : Type*} [PartialOrder α] [TopologicalSpace α] [Topology.IsUpperSet α]

/-- A subspace of a space with the topology of upper sets has the topology of upper sets of the
induced order. -/
instance isUpperSet_subtype (p : α → Prop) : Topology.IsUpperSet {a // p a} := by
  rw [Topology.isUpperSet_iff_nhds]
  intro a
  rw [nhds_subtype, Topology.IsUpperSet.nhds_eq_principal_Ici, Filter.comap_principal]
  rfl

/-- Two continuous maps into a space with the topology of upper sets, comparable at every point,
are homotopic relative to the set where they agree. -/
theorem homotopicRel_of_le {X Y : Type*} [TopologicalSpace X] [TopologicalSpace Y] [Preorder Y]
    [Topology.IsUpperSet Y] {f g : C(X, Y)} (h : ∀ x, f x ≤ g x) :
    g.HomotopicRel f {x | f x = g x} := by
  classical
  let S : Set (unitInterval × X) := Prod.fst ⁻¹' ({1} : Set unitInterval)
  have hS : IsClosed S := isClosed_singleton.preimage continuous_fst
  have hcont : Continuous (S.piecewise (fun p ↦ f p.2) (fun p ↦ g p.2)) :=
    hS.continuous_piecewise_of_specializes (f.continuous.comp continuous_snd)
      (g.continuous.comp continuous_snd)
      (fun p ↦ Topology.IsUpperSet.specializes_iff_le.2 (h p.2))
  refine ⟨⟨⟨⟨_, hcont⟩, fun x ↦ ?_, fun x ↦ ?_⟩, fun t x hx ↦ ?_⟩⟩
  · simp [S, Set.piecewise]
  · simp [S, Set.piecewise]
  · change S.piecewise (fun p ↦ f p.2) (fun p ↦ g p.2) (t, x) = g x
    by_cases ht : (t, x) ∈ S
    · rw [Set.piecewise_eq_of_mem _ _ _ ht]
      exact hx
    · rw [Set.piecewise_eq_of_notMem _ _ _ ht]

/-- A homotopy relative to `S` can be restricted to a smaller set. -/
theorem _root_.ContinuousMap.HomotopicRel.mono' {X Y : Type*} [TopologicalSpace X]
    [TopologicalSpace Y] {f g : C(X, Y)} {S T : Set X} (h : f.HomotopicRel g S) (hTS : T ⊆ S) :
    f.HomotopicRel g T :=
  h.map fun F ↦ ⟨F.toHomotopy, fun t x hx ↦ F.prop t x (hTS hx)⟩

/-- Precomposing a homotopy relative to `S` with a map gives a homotopy relative to the preimage
of `S`. -/
theorem _root_.ContinuousMap.HomotopicRel.precomp {X Y Z : Type*} [TopologicalSpace X]
    [TopologicalSpace Y] [TopologicalSpace Z] {f g : C(Y, Z)} {S : Set Y}
    (h : f.HomotopicRel g S) (k : C(X, Y)) :
    (f.comp k).HomotopicRel (g.comp k) (k ⁻¹' S) :=
  h.map fun F ↦ ⟨F.toHomotopy.comp (ContinuousMap.Homotopy.refl k), fun t x hx ↦ F.prop t (k x) hx⟩

/-- The inclusion of finsets as a continuous map. -/
def finsetInclusion {s t : Finset α} (hts : t ⊆ s) : C(t, s) :=
  ⟨fun a ↦ ⟨a, hts a.property⟩, Topology.IsUpperSet.monotone_iff_continuous.1 fun _ _ h ↦ h⟩

/-- The inclusion of finsets does not move points. -/
@[simp] theorem finsetInclusion_apply {s t : Finset α} (hts : t ⊆ s) (a : t) :
    (finsetInclusion hts a : α) = a := rfl

variable [DecidableEq α]

/-- Dismantling `s` onto `t` gives a continuous retraction `r` of `s` onto `t` such that the
composite with the inclusion is homotopic to the identity relative to `t`. -/
theorem Dismantles.homotopicRel {s t : Finset α} (h : Dismantles s t) :
    ∃ r : C(s, t), (∀ a : t, r (finsetInclusion h.subset a) = a) ∧
      (ContinuousMap.id s).HomotopicRel ((finsetInclusion h.subset).comp r)
        {a | (a : α) ∈ t} := by
  induction h with
  | refl s =>
    refine ⟨ContinuousMap.id s, fun a ↦ rfl, ?_⟩
    exact HomotopicRel.refl _
  | @erase s t x hx ht ih =>
    obtain ⟨r', hr', hH'⟩ := ih
    obtain ⟨r, hmem, hfix, hmono, hcomp⟩ := exists_retract_of_isBeatPointIn hx
    let r1 : C(s, s.erase x) := ⟨fun a ↦ ⟨r a, hmem a a.property⟩,
      Topology.IsUpperSet.monotone_iff_continuous.1 fun a b hab ↦
        hmono _ a.property _ b.property hab⟩
    let i1 := finsetInclusion (Finset.erase_subset x s)
    have hsub : t ⊆ s.erase x := ht.subset
    have h1 : (ContinuousMap.id s).HomotopicRel (i1.comp r1) {a | (a : α) ∈ s.erase x} := by
      rcases hcomp with hc | hc
      · refine (homotopicRel_of_le (f := i1.comp r1) (g := ContinuousMap.id s)
          fun a ↦ hc a a.property).mono' fun a ha ↦ ?_
        exact Subtype.ext (hfix a ha)
      · refine (homotopicRel_of_le (f := ContinuousMap.id s) (g := i1.comp r1)
          fun a ↦ hc a a.property).symm.mono' fun a ha ↦ ?_
        exact Subtype.ext (hfix a ha).symm
    have h2 : (i1.comp r1).HomotopicRel (i1.comp (((finsetInclusion hsub).comp r').comp r1))
        (r1 ⁻¹' {a | (a : α) ∈ t}) := by
      simpa using (hH'.comp_continuousMap i1).precomp r1
    refine ⟨r'.comp r1, fun a ↦ ?_, ?_⟩
    · have : r1 (finsetInclusion (hsub.trans (Finset.erase_subset x s)) a) =
          finsetInclusion hsub a := Subtype.ext (hfix a (hsub a.property))
      simp only [ContinuousMap.comp_apply, this, hr']
    · refine (h1.mono' fun a ha ↦ hsub ha).trans (h2.mono' fun a (ha : (a : α) ∈ t) ↦ ?_)
      change r a ∈ t
      rwa [hfix a (hsub ha)]

/-- Dismantling `s` onto `t` makes `s` and `t` homotopy equivalent. -/
noncomputable def Dismantles.homotopyEquiv {s t : Finset α} (h : Dismantles s t) : s ≃ₕ t where
  toFun := h.homotopicRel.choose
  invFun := finsetInclusion h.subset
  left_inv := h.homotopicRel.choose_spec.2.homotopic.symm
  right_inv := by
    have : (h.homotopicRel.choose).comp (finsetInclusion h.subset) = ContinuousMap.id t :=
      ContinuousMap.ext h.homotopicRel.choose_spec.1
    rw [this]

/-- A finite subposet dismantling onto a point is contractible. -/
theorem Dismantles.contractibleSpace {s : Finset α} {e : α} (h : Dismantles s {e}) :
    ContractibleSpace s := by
  have : Nonempty ({e} : Finset α) := ⟨⟨e, Finset.mem_singleton_self e⟩⟩
  have : Subsingleton ({e} : Finset α) := ⟨fun a b ↦ Subtype.ext
    ((Finset.mem_singleton.1 a.property).trans (Finset.mem_singleton.1 b.property).symm)⟩
  exact h.homotopyEquiv.contractibleSpace

/-- A finite subposet dismantling onto a point `e` deforms onto `e` relative to `e`. -/
theorem Dismantles.homotopicRel_const {s : Finset α} {e : α} (h : Dismantles s {e}) :
    ∃ he : e ∈ s, (ContinuousMap.id s).HomotopicRel (ContinuousMap.const s ⟨e, he⟩)
      {⟨e, he⟩} := by
  have he : e ∈ s := h.subset (Finset.mem_singleton_self e)
  obtain ⟨r, -, hH⟩ := h.homotopicRel
  refine ⟨he, ?_⟩
  have hc : (finsetInclusion h.subset).comp r = ContinuousMap.const s ⟨e, he⟩ :=
    ContinuousMap.ext fun a ↦ Subtype.ext (Finset.mem_singleton.1 (r a).property)
  rw [hc] at hH
  exact hH.mono' fun a ha ↦ by
    rw [Set.mem_singleton_iff] at ha
    subst ha
    exact Finset.mem_singleton_self e

/-- A space with a point `e` and a deformation of the identity onto `e` relative to `e` has an
H-space structure, with constant multiplication. -/
theorem admitsHSpaceStructure_of_homotopicRel_const {X : Type*} [TopologicalSpace X] (e : X)
    (h : (ContinuousMap.id X).HomotopicRel (ContinuousMap.const X e) {e}) :
    AdmitsHSpaceStructure X := by
  obtain ⟨K⟩ := h.symm
  exact ⟨⟨{
    hmul := ContinuousMap.const (X × X) e
    e := e
    hmul_e_e := rfl
    eHmul := K.cast (by ext; rfl) rfl
    hmulE := K.cast (by ext; rfl) rfl }⟩⟩

/-- A finite subposet dismantling onto a point admits an H-space structure. -/
theorem Dismantles.admitsHSpaceStructure {s : Finset α} {e : α} (h : Dismantles s {e}) :
    AdmitsHSpaceStructure s := by
  obtain ⟨he, hH⟩ := h.homotopicRel_const
  exact admitsHSpaceStructure_of_homotopicRel_const _ hH

/-- The universal finset of a finite space is homeomorphic to the space. -/
def univHomeomorph [Fintype α] : (Finset.univ : Finset α) ≃ₜ α where
  toFun a := a
  invFun a := ⟨a, Finset.mem_univ a⟩
  left_inv _ := rfl
  right_inv _ := rfl
  continuous_toFun := continuous_subtypeVal
  continuous_invFun := continuous_id.subtype_mk _

/-- A finite space with the topology of upper sets dismantling onto `t` is homotopy equivalent
to `t`. -/
noncomputable def homotopyEquivOfDismantles [Fintype α] {t : Finset α}
    (h : Dismantles Finset.univ t) : α ≃ₕ t :=
  univHomeomorph.symm.toHomotopyEquiv.trans h.homotopyEquiv

/-- A finite space with the topology of upper sets dismantling onto a point is contractible. -/
theorem contractibleSpace_of_dismantles [Fintype α] {e : α} (h : Dismantles Finset.univ {e}) :
    ContractibleSpace α :=
  have := h.contractibleSpace
  univHomeomorph.symm.contractibleSpace

/-- A finite space with the topology of upper sets dismantling onto a point admits an H-space
structure. -/
theorem admitsHSpaceStructure_of_dismantles [Fintype α] {e : α}
    (h : Dismantles Finset.univ {e}) : AdmitsHSpaceStructure α := by
  have := h.admitsHSpaceStructure
  exact admitsHSpaceStructure_of_homeomorph univHomeomorph

/-- The fixed-point property of a finite space with the topology of upper sets is that of any
finset it dismantles onto. -/
theorem fixedPointProperty_iff_of_dismantles [Fintype α] {t : Finset α}
    (h : Dismantles Finset.univ t) :
    FixedPointProperty α ↔ OrderFixedPointProperty t :=
  fixedPointProperty_iff.trans (orderFixedPointProperty_iff_of_dismantles h)

/-- A finite space with the topology of upper sets dismantling onto a point has the fixed-point
property. -/
theorem fixedPointProperty_of_dismantles [Fintype α] {e : α}
    (h : Dismantles Finset.univ {e}) : FixedPointProperty α :=
  fixedPointProperty_iff.2 (orderFixedPointProperty_of_dismantles h)

end Topology

end TopologyByExample.FinitePoset
