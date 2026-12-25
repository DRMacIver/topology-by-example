/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.OpenProblems.Resolved.BlowHom
public import Mathlib.Topology.Subpath

/-!
# Loops in the blow-up and in the original space

A loop in a union of two open path-connected sets with path-connected intersection is
contractible if paths in each of the two sets are determined up to homotopy in the union by
their endpoints. We apply this to the open ball and the complement of its centre: if the
blow-up is simply connected, then so is the original space.

This file was written by Claude Opus 5.6 (Anthropic's AI model) working under the direction
of Deklan Webster.
-/

public section

open Set Topology Metric unitInterval

namespace TopologyByExample.OpenProblems.Resolved.BlowUp

private theorem front {Y : Type} [TopologicalSpace Y] {x z u w : Y} (h : x = z) (p : Path z u)
    (τ : Path u w) (q : Path z w) (hq : (p.trans τ).Homotopic q) :
    ((p.cast h rfl).trans τ).Homotopic (q.cast h rfl) := by
  subst h
  exact hq

private theorem back {Y : Type} [TopologicalSpace Y] {x z w : Y} (h : w = z) (p q : Path x z)
    (hq : p.Homotopic q) : (p.cast rfl h).Homotopic (q.cast rfl h) := by
  subst h
  exact hq

/-- A loop in a union of two sets in which paths are determined by their endpoints. -/
theorem loop_of_cover {Y : Type} [TopologicalSpace Y] {W : Bool → Set Y}
    (ho : ∀ i, IsOpen (W i)) (hc : ∀ y, ∃ i, y ∈ W i) (hp : ∀ i, IsPathConnected (W i))
    (hint : IsPathConnected (W false ∩ W true))
    (hh : ∀ i {a b : Y} (p q : Path a b), (∀ t, p t ∈ W i) → (∀ t, q t ∈ W i) → p.Homotopic q)
    {x : Y} (hx : ∀ i, x ∈ W i) (γ : Path x x) : γ.Homotopic (Path.refl x) := by
  obtain ⟨t, t0, mono, ⟨N, hN⟩, ht⟩ := exists_monotone_Icc_subset_open_cover_unitInterval
    (fun i ↦ (ho i).preimage γ.continuous) (fun s _ ↦ by
      obtain ⟨i, hi⟩ := hc (γ s)
      exact mem_iUnion.mpr ⟨i, hi⟩)
  have both (i j : Bool) (y : Y) (hi : y ∈ W i) (hj : y ∈ W j) (hij : i ≠ j) :
      ∃ β : Path x y, (∀ s, β s ∈ W i) ∧ ∀ s, β s ∈ W j := by
    have h1 : W i ∩ W j = W false ∩ W true := by
      cases i <;> cases j <;> first | exact (hij rfl).elim | rfl | exact inter_comm _ _
    obtain ⟨β, hβ⟩ := (h1.symm ▸ hint : IsPathConnected (W i ∩ W j)).joinedIn x ⟨hx i, hx j⟩ y
      ⟨hi, hj⟩
    exact ⟨β, fun s ↦ (hβ s).1, fun s ↦ (hβ s).2⟩
  have start (s : I) (hs : s = 0) (i : Bool) (β : Path x (γ s)) (hβ : ∀ r, β r ∈ W i) :
      ((γ.subpath 0 s).cast γ.source.symm rfl).Homotopic β := by
    subst hs
    refine hh i _ _ (fun r ↦ ?_) hβ
    rw [Path.cast_coe, Path.subpath_self, Path.refl_apply, γ.source]
    exact hx i
  have key (n : ℕ) : ∀ (i : Bool) (β : Path x (γ (t n))), (∀ r, β r ∈ W i) →
      ((γ.subpath 0 (t n)).cast γ.source.symm rfl).Homotopic β := by
    induction n with
    | zero => exact start _ t0
    | succ n ih =>
      intro i β hβ
      obtain ⟨j, hj⟩ := ht n
      have ha : γ (t n) ∈ W j := hj ⟨le_rfl, mono n.le_succ⟩
      have hb : γ (t (n + 1)) ∈ W j := hj ⟨mono n.le_succ, le_rfl⟩
      have hσ (r : I) : γ.subpath (t n) (t (n + 1)) r ∈ W j := by
        have h1 := mem_range_self (f := γ.subpath (t n) (t (n + 1))) r
        rw [Path.range_subpath_of_le _ _ _ (mono n.le_succ)] at h1
        obtain ⟨r', hr', h2⟩ := h1
        exact h2 ▸ hj hr'
      obtain ⟨β₁, hβ₁⟩ := (hp j).joinedIn x (hx j) _ ha
      have h1 := front γ.source.symm _ _ _
        ⟨Path.Homotopy.subpathTransSubpath γ 0 (t n) (t (n + 1))⟩
      have h2 := h1.symm.trans ((ih j β₁ hβ₁).hcomp
        (Path.Homotopic.refl (γ.subpath (t n) (t (n + 1)))))
      have h3 (r : I) : (β₁.trans (γ.subpath (t n) (t (n + 1)))) r ∈ W j := by
        rw [Path.trans_apply]
        split_ifs
        · exact hβ₁ _
        · exact hσ _
      by_cases hij : i = j
      · subst hij
        exact h2.trans (hh i _ _ h3 hβ)
      · obtain ⟨β₂, h4, h5⟩ := both i j _ (β.target ▸ hβ 1) hb hij
        exact (h2.trans (hh j _ _ h3 h5)).trans (hh i _ _ h4 hβ)
  have fin (s : I) (hs : s = 1) (h : ∀ (i : Bool) (β : Path x (γ s)), (∀ r, β r ∈ W i) →
      ((γ.subpath 0 s).cast γ.source.symm rfl).Homotopic β) : γ.Homotopic (Path.refl x) := by
    subst hs
    have h1 := h false ((Path.refl x).cast rfl γ.target) fun _ ↦ hx false
    rw [Path.subpath_zero_one] at h1
    exact back γ.target.symm _ _ h1
  exact fin _ (hN N le_rfl) (key N)

/-- Paths in the image of an open embedding with simply connected domain. -/
theorem paths_of_homeo {X Y : Type} [TopologicalSpace X] [TopologicalSpace Y]
    [SimplyConnectedSpace X] (f : C(X, Y)) {V : Set Y} (e : (f ⁻¹' V) ≃ₜ V)
    (he : ∀ z, (e z).val = f z.val) {a b : Y} (p q : Path a b) (hp : ∀ t, p t ∈ V)
    (hq : ∀ t, q t ∈ V) : p.Homotopic q := by
  have onto (y : V) : ∃ z, z ∈ f ⁻¹' V ∧ f z = y.val :=
    ⟨(e.symm y).val, (e.symm y).property, by rw [← he, e.apply_symm_apply]⟩
  have ha : a ∈ V := by simpa only [p.source] using hp 0
  have hb : b ∈ V := by simpa only [p.target] using hp 1
  obtain ⟨a', ha', rfl⟩ := onto ⟨a, ha⟩
  obtain ⟨b', hb', rfl⟩ := onto ⟨b, hb⟩
  have inv (z : X) (hz : z ∈ f ⁻¹' V) (y : V) (hy : y.val = f z) : (e.symm y).val = z := by
    have h : y = e ⟨z, hz⟩ := Subtype.ext (hy.trans (he ⟨z, hz⟩).symm)
    rw [h, e.symm_apply_apply]
  let lift (p : Path (f a') (f b')) (hp : ∀ t, p t ∈ V) : Path a' b' :=
    { toFun := fun t ↦ (e.symm ⟨p t, hp t⟩).val
      continuous_toFun := continuous_subtypeVal.comp
        (e.symm.continuous.comp (p.continuous.subtype_mk hp))
      source' := inv a' ha' _ p.source
      target' := inv b' hb' _ p.target }
  have hl (p : Path (f a') (f b')) (hp : ∀ t, p t ∈ V) :
      (lift p hp).map f.continuous = p := by
    ext t
    change f (e.symm ⟨p t, hp t⟩).val = p t
    rw [← he, e.apply_symm_apply]
  have h := (SimplyConnectedSpace.paths_homotopic (lift p hp) (lift q hq)).map f
  rw [← hl p hp, ← hl q hq]
  exact h

/-- The complement of the centre is connected. -/
theorem preconnected_punctured {M : Type} [TopologicalSpace M] [T2Space M] [PreconnectedSpace M]
    {m : ℕ} (b : Ball M (m + 1)) : IsPreconnected ({centre b}ᶜ : Set M) := by
  have hI : IsPreconnected (inside b ∩ {centre b}ᶜ) := by
    have := inter_connected b
    exact isPreconnected_iff_preconnectedSpace.mpr inferInstance
  have hV := isOpen_centre b
  have key (u v : Set M) (hu : IsOpen u) (hv : IsOpen v) (hc : ({centre b}ᶜ : Set M) ⊆ u ∪ v)
      (hd : ({centre b}ᶜ : Set M) ∩ (u ∩ v) = ∅) (h : inside b ∩ {centre b}ᶜ ⊆ u) :
      ({centre b}ᶜ : Set M) ⊆ u := by
    have none (y : M) (h1 : y ≠ centre b) (h2 : y ∈ u) (h3 : y ∈ v) : False := by
      have : y ∈ ({centre b}ᶜ : Set M) ∩ (u ∩ v) := ⟨h1, h2, h3⟩
      rw [hd] at this
      exact this
    have h1 := isPreconnected_iff_subset_of_disjoint.mp (isPreconnected_univ (α := M))
      (u ∩ {centre b}ᶜ ∪ inside b) (v ∩ {centre b}ᶜ) ((hu.inter hV).union b.isOpen_image)
      (hv.inter hV) (fun y _ ↦ by
        by_cases hy : y = centre b
        · exact Or.inl (Or.inr ⟨0, mem_ball_self one_pos, hy.symm⟩)
        · exact (hc hy).imp (fun h ↦ Or.inl ⟨h, hy⟩) fun h ↦ ⟨h, hy⟩) (by
        refine eq_empty_of_forall_notMem fun y ⟨_, h2, h3, h4⟩ ↦ ?_
        rcases h2 with h2 | h2
        · exact none y h4 h2.1 h3
        · exact none y h4 (h ⟨h2, h4⟩) h3)
    rcases h1 with h1 | h1
    · intro y hy
      rcases h1 (mem_univ y) with h2 | h2
      · exact h2.1
      · exact h ⟨h2, hy⟩
    · exact ((h1 (mem_univ (centre b))).2 rfl).elim
  refine isPreconnected_iff_subset_of_disjoint.mpr fun u v hu hv hc hd ↦ ?_
  rcases isPreconnected_iff_subset_of_disjoint.mp hI u v hu hv (inter_subset_right.trans hc)
    (by rw [inter_assoc, hd, inter_empty]) with h | h
  · exact Or.inl (key u v hu hv hc hd h)
  · exact Or.inr (key v u hv hu (by rwa [union_comm]) (by rwa [inter_comm v u]) h)

/-- If the blow-up is simply connected, then so is the original space. -/
theorem simplyConnected_original {M : Type} [TopologicalSpace M] [CompactSpace M] [T2Space M]
    [PathConnectedSpace M] [LocallyPathConnectedSpace M] {m : ℕ} (b : Ball M (m + 1))
    [SimplyConnectedSpace (Space b)] : SimplyConnectedSpace M := by
  obtain ⟨e, he⟩ := exists_outsideHomeo b
  let W : Bool → Set M := fun i ↦ if i then inside b else {centre b}ᶜ
  have hc := contractible_inside b
  have hsc : SimplyConnectedSpace (inside b) := SimplyConnectedSpace.ofContractible _
  have hi := inter_connected b
  have hint : IsPathConnected (W false ∩ W true) := by
    change IsPathConnected ({centre b}ᶜ ∩ inside b)
    rw [inter_comm]
    exact isPathConnected_iff_pathConnectedSpace.mpr hi
  obtain ⟨x, hx⟩ := hint.nonempty
  have hV : IsPathConnected ({centre b}ᶜ : Set M) :=
    (isOpen_centre b).isConnected_iff_isPathConnected.mp ⟨⟨x, hx.1⟩, preconnected_punctured b⟩
  have hx' (i : Bool) : x ∈ W i := by
    cases i
    · exact hx.1
    · exact hx.2
  have main (γ : Path x x) : γ.Homotopic (Path.refl x) := by
    refine loop_of_cover (W := W) ?_ ?_ ?_ hint ?_ hx' γ
    · intro i
      cases i
      · exact isOpen_centre b
      · exact b.isOpen_image
    · intro y
      rcases (cover_original b).symm ▸ mem_univ y with h | h
      · exact ⟨true, h⟩
      · exact ⟨false, h⟩
    · intro i
      cases i
      · exact hV
      · exact isPathConnected_iff_pathConnectedSpace.mpr
          (inferInstanceAs (PathConnectedSpace (inside b)))
    · intro i a c p q hp hq
      cases i
      · exact paths_of_homeo (down b) e he p q hp hq
      · let j : C(inside b, M) := ⟨Subtype.val, continuous_subtypeVal⟩
        let k : (j ⁻¹' inside b) ≃ₜ inside b :=
          { toFun := fun z ↦ z.val
            invFun := fun z ↦ ⟨z, z.property⟩
            left_inv := fun _ ↦ rfl
            right_inv := fun _ ↦ rfl
            continuous_toFun := continuous_subtypeVal
            continuous_invFun := continuous_id.subtype_mk _ }
        exact paths_of_homeo j k (fun _ ↦ rfl) p q hp hq
  rw [simply_connected_iff_loops_nullhomotopic]
  refine ⟨inferInstance, fun y γ ↦ ?_⟩
  let φ := FundamentalGroup.fundamentalGroupMulEquivOfPathConnected (X := M) (x₀ := y) (x₁ := x)
  have h0 : Subsingleton (FundamentalGroup M x) := ⟨fun a c ↦ by
    rcases a with ⟨p⟩
    rcases c with ⟨q⟩
    congr 1
    refine Quotient.inductionOn₂ p q fun γ₁ γ₂ ↦
      (Quotient.sound (main γ₁)).trans (Quotient.sound (main γ₂)).symm⟩
  have h1 : Subsingleton (FundamentalGroup M y) := φ.toEquiv.subsingleton
  have h2 : (CategoryTheory.End.of ⟦γ⟧ : FundamentalGroup M y) =
      CategoryTheory.End.of ⟦Path.refl y⟧ := Subsingleton.elim _ _
  exact Quotient.exact (congrArg CategoryTheory.End.asHom h2)

end TopologyByExample.OpenProblems.Resolved.BlowUp
