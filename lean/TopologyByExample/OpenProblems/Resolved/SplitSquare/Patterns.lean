/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.OpenProblems.Resolved.SplitSquare.Commit

/-!
# Reflecting a finite evaluation test

Replace constraints at old labels by basic patches in those fibres, ordinary
ones by open patches in the Cantor set, and constraints at new labels by tests
at variable positions. Distinct new labels are varied independently. Since the
function is constant on each of their fibres, all the constraints on any one
of them can be met by approaching through a single direction.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

open Set Topology TopologicalSpace Filter Function Order
open scoped Cardinal

namespace TopologyByExample.OpenProblems.Resolved.SplitSquare

variable {L : Labels} {p : Plan} {g : Coord → ℝ} {t : Z} {n : ℕ} {i : I}

/-- The three possible kinds of evaluation locations. -/
public abbrev Place (n : ℕ) := (I × Basis C) ⊕ (Basis Z ⊕ Fin n)
/-- A finite list of allowed locations and target sets for evaluations. -/
public abbrev Pattern (n : ℕ) := Finset (Place n × Box)

/-- Every explicit index in the pattern precedes the given stage. -/
@[expose] public def Old (i : I) (q : Pattern n) :=
  ∀ j V B, (Sum.inl (j, V), B) ∈ q → j < i

/-- The given coordinates match an allowed location after substitution. -/
@[expose] public def Permits (L : Labels) (z : Fin n → Z) (x : Coord) : Place n → Prop
  | .inl (j, V) => x.1 = L.r j ∧ x.2 ∈ V.val
  | .inr (.inl W) => x.1 ∈ W.val
  | .inr (.inr k) => x.1 = z k

/-- Every constraint of the test has an authorized location and target. -/
@[expose] public def Fits (L : Labels) (q : Pattern n) (z : Fin n → Z) (T : Test) :=
  ∀ a ∈ T, ∃ c, (c, a.2) ∈ q ∧ Permits L z a.1 c

private theorem open_patch (h : Valid p g) {W : Set Z} (hw : W ∈ 𝓝 t)
    {U : Set ℝ} (hu : U ∈ 𝓝 (g (t, 0))) :
    ∃ S : Set Z, IsOpen S ∧ S.Nonempty ∧ S ⊆ W ∧ ∀ z ∈ S, ∀ d, g (z, d) ∈ U := by
  obtain ⟨D, hd, V, hv, hh⟩ := h t 0 U hu
  have he : ∃ a, lens (p t) a = centre (p t) 0 := by
    rcases p t with _ | (_ | ⟨a, b, e⟩)
    · exact ⟨0, rfl⟩
    · exact ⟨0, rfl⟩
    exact ⟨a, by simp [lens, centre]⟩
  obtain ⟨a, he⟩ := he
  have hn : (lens (p t) ⁻¹' interior V).Nonempty :=
    ⟨a, mem_interior_iff_mem_nhds.mpr (he.symm ▸ hv)⟩
  let O := interior (W ∩ D)
  let A := lens (p t) ⁻¹' interior V
  obtain ⟨x, hx, hxt, hvx⟩ :=
    direction_dense (interior_mem_nhds.mpr (inter_mem hw hd))
      (isOpen_interior.preimage (continuous_lens _)) hn
  refine ⟨O ∩ {x | x ≠ t ∧ direction t x ∈ A}, isOpen_interior.inter (direction_open t A),
    ⟨x, hx, hxt, hvx⟩, fun z hz ↦ (interior_subset hz.1).1, fun z hz d ↦ ?_⟩
  refine hh (z, d) (interior_subset hz.1).2 ?_
  rw [view_ne _ hz.2.1]
  exact interior_subset hz.2.2

private theorem perturb (h : Valid p g) {z : Fin n → Z}
    {S : Set (Fin n → Z)} (hs : z ∈ interior (closure S))
    (U : Fin n → Set ℝ) (hu : ∀ k, U k ∈ 𝓝 (g (z k, 0))) :
    ∃ y ∈ S, ∀ k d, g (y k, d) ∈ U k := by
  have hz := mem_interior_iff_mem_nhds.mp hs
  rw [nhds_pi, Filter.mem_pi'] at hz
  obtain ⟨F, W, hw, hwc⟩ := hz
  choose V ho hn hsub hhit using fun k ↦ open_patch h (hw k) (hu k)
  choose x hx using hn
  let O := (univ : Set (Fin n)).pi V
  have hcx : x ∈ closure S := hwc (fun k _ ↦ hsub _ (hx k))
  obtain ⟨y, hy, hyS⟩ := mem_closure_iff.mp hcx O
    (isOpen_set_pi finite_univ fun k _ ↦ ho k) (fun k _ ↦ hx k)
  exact ⟨y, hyS, fun k ↦ hhit _ _ (hy k trivial)⟩

private def Safe (L : Labels) (i : I) (g : Coord → ℝ) (z : Fin n → Z)
    (B : Box) : Place n → Prop
  | .inl (j, V) => j < i ∧ ∀ d ∈ V.val, g (L.r j, d) ∈ B.val
  | .inr (.inl W) => ∀ t ∈ W.val, ∀ d, g (t, d) ∈ B.val
  | .inr (.inr k) => g (z k, 0) ∈ B.val

private theorem place_of_hit (hs : Supported L p) (h : Valid p g)
    (hc : ∀ j, i ≤ j → ∀ a b : C, g (L.r j, a) = g (L.r j, b))
    {a : Coord × Box} (ha : g a.1 ∈ a.2.val) (b : Fin n → I)
    (hb : ∀ j, i ≤ j → L.r j = a.1.1 → j ∈ range b) :
    ∃ c, Permits L (L.r ∘ b) a.1 c ∧ Safe L i g (L.r ∘ b) a.2 c := by
  obtain ⟨⟨t, d⟩, B⟩ := a
  change g (t, d) ∈ B.val at ha
  by_cases ht : t ∈ range L.r
  · obtain ⟨j, rfl⟩ := ht
    rcases lt_or_ge j i with hj | hj
    · have ho : IsOpen ((fun u ↦ g (L.r j, u)) ⁻¹' B.val) :=
        (isOpen_of_mem_countableBasis B.property).preimage (h _).on_fibre
      obtain ⟨V, hv, hd, he⟩ := (isBasis_countableBasis C).exists_subset_of_mem_open ha ho
      exact ⟨.inl (j, ⟨V, hv⟩), ⟨rfl, hd⟩, hj, fun d hd ↦ he hd⟩
    obtain ⟨k, rfl⟩ := hb j hj rfl
    refine ⟨.inr (.inr k), rfl, ?_⟩
    change g (L.r (b k), 0) ∈ B.val
    rwa [← hc _ hj d 0]
  have ho : Allows none t g := hs t ht ▸ h t
  obtain ⟨W, hw, he⟩ := ho.plain d ((isOpen_of_mem_countableBasis B.property).mem_nhds ha)
  obtain ⟨V, hv, ht, hsub⟩ := (isBasis_countableBasis Z).mem_nhds_iff.mp hw
  exact ⟨.inr (.inl ⟨V, hv⟩), ht, fun z hz ↦ he z (hsub hz)⟩

/-- A covering test yields a pattern such that a dense set of nearby
realizations supplies a new covering test. -/
public theorem pattern_of_hit (hs : Supported L p) (h : Valid p g)
    (hc : ∀ j, i ≤ j → ∀ a b : C, g (L.r j, a) = g (L.r j, b))
    {T : Test} (ht : Hits T g) :
    ∃ (n : ℕ) (q : Pattern n) (b : Fin n → I), Old i q ∧ Injective b ∧
      (∀ k, i ≤ b k) ∧ Fits L q (L.r ∘ b) T ∧
      ∀ S : Set (Fin n → Z), L.r ∘ b ∈ interior (closure S) →
        ∃ y ∈ S, ∀ A, Fits L q y A → Hits A g := by
  classical
  let E := Ici i ∩ (L.r ⁻¹' ((fun a : Coord × Box ↦ a.1.1) '' (T : Set _)))
  have hE : E.Finite := ((T.finite_toSet.image _).preimage L.inj.injOn).inter_of_right _
  let _ := hE.fintype
  let m := Fintype.card E
  let e : Fin m ≃ E := (Fintype.equivFin E).symm
  let b : Fin m → I := fun k ↦ e k
  let z := L.r ∘ b
  have hb (a : T) (j : I) (hj : i ≤ j) (he : L.r j = a.val.1.1) : j ∈ range b := by
    let u : E := ⟨j, hj, a.val, a.property, he.symm⟩
    exact ⟨e.symm u, congrArg Subtype.val (e.apply_symm_apply u)⟩
  choose c hcp hcs using fun a : T ↦
    place_of_hit hs h hc (ht a.val a.property) b (hb a)
  let q : Pattern m := T.attach.image fun a ↦ (c a, a.val.2)
  have hs' {v : Place m} {B : Box} (h : (v, B) ∈ q) : Safe L i g z B v := by
    obtain ⟨a, _, he⟩ := Finset.mem_image.mp h
    obtain ⟨rfl, rfl⟩ := Prod.mk.inj he
    exact hcs a
  refine ⟨m, q, b, fun j V B h ↦ (hs' h).1, Subtype.val_injective.comp e.injective,
    fun k ↦ (e k).property.1, fun a ha ↦ ?_, ?_⟩
  · let u : T := ⟨a, ha⟩
    exact ⟨c u, Finset.mem_image.mpr ⟨u, T.mem_attach u, rfl⟩, hcp u⟩
  intro S hS
  let K (k : Fin m) := {a : q // a.val.1 = Sum.inr (Sum.inr k)}
  let U (k : Fin m) := ⋂ a : K k, a.val.val.2.val
  have hu (k : Fin m) : U k ∈ 𝓝 (g (z k, 0)) := by
    refine (isOpen_iInter_of_finite fun a : K k ↦
      isOpen_of_mem_countableBasis a.val.val.2.property).mem_nhds (mem_iInter.mpr ?_)
    intro a
    have he : (Sum.inr (Sum.inr k), a.val.val.2) ∈ q := by
      exact (congrArg (fun c ↦ (c, a.val.val.2) ∈ q) a.property).mp a.val.property
    exact hs' he
  obtain ⟨y, hy, hyu⟩ := perturb h hS U hu
  refine ⟨y, hy, fun A hA ↦ ?_⟩
  rintro ⟨⟨x, d⟩, B⟩ ha
  obtain ⟨⟨j, V⟩ | W | k, hm, hp⟩ := hA _ ha
  · obtain ⟨rfl, hd⟩ := show x = L.r j ∧ d ∈ V.val from hp
    exact (hs' hm).2 _ hd
  · exact hs' hm _ hp d
  · change x = y k at hp
    subst x
    exact mem_iInter.mp (hyu k d) ⟨⟨_, hm⟩, rfl⟩

end TopologyByExample.OpenProblems.Resolved.SplitSquare
