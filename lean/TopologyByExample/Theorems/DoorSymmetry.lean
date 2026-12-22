/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.DoorRecognitionGroups
public import TopologyByExample.Theorems.PolishSpacesProperties
public import TopologyByExample.Spaces.OrbitPairs
public import Mathlib.Topology.ExtremallyDisconnected
import Mathlib.Topology.NhdsKer

/-!
# Homeomorphisms of door spaces

A door space has at most three kinds of point, according to whether the singleton is open, closed
or both, and points of the same kind can be exchanged. Two nontrivial specialisations in a door
space always share their first or their second point. Together these determine which small door
spaces are rigid, have an abelian homeomorphism group, or have trivial point stabilisers.

## Main statements

* `DoorSpace.homeomorphismFixedPointProperty`: every homeomorphism of a door space that is not T₁
  has a fixed point.
* `DoorSpace.abelian_of_trivial_stabilizer`: a door space in which some point is fixed by the
  identity only has an abelian homeomorphism group.
* `DoorSpace.eq_of_abelian`, `DoorSpace.abelian_of_kinds`: the homeomorphism group of a door space
  is abelian if and only if there are at most two points of each kind.
* `DoorSpace.cardinal_lt_four_of_rigid`, `DoorSpace.cardinal_lt_four_of_connected_abelian`: such
  spaces have at most three points.
* `DoorSpace.dimAtMostOneSpace_of_abelian`: a door space with an abelian homeomorphism group has
  covering dimension at most one.
* `DoorSpace.exists_trivial_stabilizer`: a normal, extremally disconnected door space that is not
  T₁ and has an abelian homeomorphism group has a point fixed by the identity only.

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver.
-/

public section

open Set Topology Cardinal

universe u

namespace TopologyByExample

/-- A space with at most two nonisolated points has covering dimension at most one. -/
theorem dimAtMostOneSpace_of_nonisolated {X : Type u} [TopologicalSpace X] (c d : X)
    (h : ∀ x, x ≠ c → x ≠ d → IsOpen ({x} : Set X)) : DimAtMostOneSpace X := by
  classical
  refine ⟨fun m U hU hc ↦ ?_⟩
  choose i hi using fun x ↦ mem_iUnion.mp (hc.ge (mem_univ x))
  let W := U (i c) ∪ U (i d)
  have hW : IsOpen W := (hU _).union (hU _)
  let V (j : Fin m) : Set X := if j = i c ∨ j = i d then U j else {x | x ∉ W ∧ i x = j}
  have hx (x : X) (hx : x ∉ W) : IsOpen ({x} : Set X) :=
    h x (fun e ↦ hx (.inl (e ▸ hi c))) fun e ↦ hx (.inr (e ▸ hi d))
  refine ⟨V, fun j ↦ ?_, fun j ↦ ?_, eq_univ_of_forall fun x ↦ ?_, fun x ↦ ?_⟩
  · by_cases hj : j = i c ∨ j = i d
    · simpa only [V, ite_eq_left hj] using hU j
    · simp only [V, ite_eq_right hj]
      exact isOpen_iff_mem_nhds.mpr fun x hx' ↦
        Filter.mem_of_superset ((hx x hx'.1).mem_nhds rfl) (singleton_subset_iff.mpr hx')
  · by_cases hj : j = i c ∨ j = i d
    · simp only [V, ite_eq_left hj, subset_refl]
    · simp only [V, ite_eq_right hj]
      rintro x ⟨-, rfl⟩
      exact hi x
  · by_cases hw : x ∈ W
    · rcases hw with hw | hw
      · exact mem_iUnion.mpr ⟨i c, by simpa [V] using hw⟩
      · exact mem_iUnion.mpr ⟨i d, by simpa [V] using hw⟩
    · refine mem_iUnion.mpr ⟨i x, ?_⟩
      by_cases hj : i x = i c ∨ i x = i d
      · simpa only [V, ite_eq_left hj] using hi x
      · simpa only [V, ite_eq_right hj] using ⟨hw, rfl⟩
  · by_cases hw : x ∈ W
    · refine (ncard_le_ncard (t := {i c, i d}) (fun j hj ↦ ?_) (toFinite _)).trans
        ((ncard_insert_le _ _).trans (by rw [ncard_singleton]))
      by_contra hn
      have hn' : ¬ (j = i c ∨ j = i d) := hn
      simp only [V, mem_ofPred_eq, ite_eq_right hn'] at hj
      exact hj.1 hw
    · refine (ncard_le_ncard (t := {i x}) (fun j hj ↦ ?_) (toFinite _)).trans
        ((ncard_singleton _).le.trans one_le_two)
      by_cases hj' : j = i c ∨ j = i d
      · simp only [V, mem_ofPred_eq, ite_eq_left hj'] at hj
        rcases hj' with rfl | rfl
        exacts [(hw (.inl hj)).elim, (hw (.inr hj)).elim]
      · simp only [V, mem_ofPred_eq, ite_eq_right hj'] at hj
        exact hj.2.symm

namespace DoorSpace

variable {X : Type u} [TopologicalSpace X] [DoorSpace X]

/-- Two nontrivial specialisations in a door space share their first or their second point. -/
theorem specializes_share {a b c d : X} (h : a ⤳ b) (hab : a ≠ b) (h' : c ⤳ d) (hcd : c ≠ d) :
    a = c ∨ b = d := by
  by_contra! hn
  rcases DoorSpace.out ({a, d} : Set X) with ho | hc
  · rcases h'.mem_open ho (.inr rfl) with e | e
    exacts [hn.1 e.symm, hcd e]
  · rcases h.mem_closed hc (.inl rfl) with e | e
    exacts [hab e.symm, hn.2 e]

/-- Every homeomorphism of a door space that is not T₁ has a fixed point. -/
theorem homeomorphismFixedPointProperty (h : ¬ T1Space X) : HomeomorphismFixedPointProperty X := by
  rw [t1Space_iff_specializes_imp_eq] at h
  push Not at h
  obtain ⟨a, b, hab, hne⟩ := h
  refine ⟨fun f ↦ ?_⟩
  rcases specializes_share hab hne (hab.map f.continuous) (f.injective.ne hne) with e | e
  exacts [⟨a, e.symm⟩, ⟨b, e.symm⟩]

/-- Two points have the same kind if their singletons are both open or both not open, and both
closed or both not closed. -/
@[expose]
def SameKind (x y : X) : Prop :=
  (IsOpen ({x} : Set X) ↔ IsOpen ({y} : Set X)) ∧ (IsClosed ({x} : Set X) ↔ IsClosed ({y} : Set X))

omit [DoorSpace X] in
theorem SameKind.symm {x y : X} (h : SameKind x y) : SameKind y x := ⟨h.1.symm, h.2.symm⟩

omit [DoorSpace X] in
theorem SameKind.trans {x y z : X} (h : SameKind x y) (h' : SameKind y z) : SameKind x z :=
  ⟨h.1.trans h'.1, h.2.trans h'.2⟩

omit [DoorSpace X] in
theorem sameKind_apply (f : X ≃ₜ X) (x : X) : SameKind x (f x) := by
  constructor
  · rw [← image_singleton, f.isOpen_image]
  · rw [← image_singleton, f.isClosed_image]

/-- Two points of the same kind are exchanged by a homeomorphism that fixes all other points. -/
theorem exists_swap {x y : X} (h : SameKind x y) :
    ∃ f : X ≃ₜ X, f x = y ∧ f y = x ∧ ∀ z, z ≠ x → z ≠ y → f z = z := by
  classical
  exact ⟨⟨Equiv.swap x y, DoorSpace.swap h.1 h.2, DoorSpace.swap h.1 h.2⟩,
    Equiv.swap_apply_left x y, Equiv.swap_apply_right x y,
    fun _ hx hy ↦ Equiv.swap_apply_of_ne_of_ne hx hy⟩

/-- If the homeomorphism group is abelian, there are at most two points of each kind. -/
theorem eq_of_abelian [AbelianHomeomorphismGroup X] {x y z : X} (h : SameKind x y)
    (h' : SameKind y z) (hxy : x ≠ y) (hyz : y ≠ z) : x = z := by
  by_contra hxz
  obtain ⟨f, hx, hy, hf⟩ := exists_swap h
  obtain ⟨g, gy, gz, hg⟩ := exists_swap h'
  have := congrArg (fun e : X ≃ₜ X ↦ e x) (AbelianHomeomorphismGroup.out f g)
  simp only [Homeomorph.trans_apply, hx, gy, hg x hxy hxz] at this
  exact hyz this.symm

/-- A door space in which some point is fixed by the identity only has an abelian homeomorphism
group. -/
theorem abelian_of_trivial_stabilizer {x : X} (h : ∀ e : X ≃ₜ X, e x = x → e = Homeomorph.refl X) :
    AbelianHomeomorphismGroup X := by
  have key {y z : X} (hy : y ≠ x) (hz : z ≠ x) (hk : SameKind y z) : y = z := by
    obtain ⟨f, h1, -, h3⟩ := exists_swap hk
    rw [h f (h3 x hy.symm hz.symm)] at h1
    exact h1
  refine ⟨fun f g ↦ ?_⟩
  by_cases hf : f x = x
  · rw [h f hf]; rfl
  by_cases hg : g x = x
  · rw [h g hg]; rfl
  have he : f x = g x := key hf hg ((sameKind_apply f x).symm.trans (sameKind_apply g x))
  have : f.trans g.symm = Homeomorph.refl X :=
    h _ (by rw [Homeomorph.trans_apply, he, Homeomorph.symm_apply_apply])
  have hfg : f = g := Homeomorph.ext fun y ↦ by
    simpa using congrArg (fun e : X ≃ₜ X ↦ g (e y)) this
  rw [hfg]

omit [DoorSpace X] in
/-- If there are at most two points of each kind, the homeomorphism group is abelian. -/
theorem abelian_of_kinds
    (h : ∀ x y z : X, SameKind x y → SameKind y z → x = y ∨ y = z ∨ x = z) :
    AbelianHomeomorphismGroup X := by
  have key (f g : X ≃ₜ X) (x : X) (hf : f x = x) : f (g x) = g x := by
    rcases h x (g x) (f (g x)) (sameKind_apply g x) (sameKind_apply f _) with e | e | e
    · rw [← e, hf]
    · exact e.symm
    · rw [← f.injective (hf.trans e), hf]
  refine ⟨fun f g ↦ Homeomorph.ext fun x ↦ ?_⟩
  change g (f x) = f (g x)
  rcases h (f x) x (g x) (sameKind_apply f x).symm (sameKind_apply g x) with e | e | e
  · rw [key f g x e, e]
  · rw [key g f x e.symm, ← e]
  · by_cases hx : f x = x
    · rw [key f g x hx, hx]
    have hback (k : X ≃ₜ X) (hk : k x = f x) : k (f x) = x := by
      rcases h x (f x) (k (f x)) (sameKind_apply f x) (sameKind_apply k _) with e' | e' | e'
      · exact (hx e'.symm).elim
      · exact (hx (k.injective (e'.symm.trans hk.symm))).elim
      · exact e'.symm
    rw [hback g e.symm, ← e, hback f rfl]

omit [DoorSpace X] in
/-- A space with at most two points of each kind has an abelian homeomorphism group, and a door
space with an abelian homeomorphism group has at most two points of each kind. -/
theorem abelian_kinds :
    ((∀ x y z : X, SameKind x y → SameKind y z → x = y ∨ y = z ∨ x = z) →
      AbelianHomeomorphismGroup X) ∧
    (DoorSpace X → AbelianHomeomorphismGroup X →
      ∀ x y z : X, SameKind x y → SameKind y z → x = y ∨ y = z ∨ x = z) := by
  refine ⟨abelian_of_kinds, fun _ _ x y z h h' ↦ ?_⟩
  by_cases hxy : x = y
  · exact .inl hxy
  by_cases hyz : y = z
  · exact .inr (.inl hyz)
  exact .inr (.inr (eq_of_abelian h h' hxy hyz))

/-- A door space with a nonabelian homeomorphism group has nontrivial point stabilisers. -/
theorem nontrivial_stabilizers (h : ¬ AbelianHomeomorphismGroup X) (x : X) :
    ∃ e : X ≃ₜ X, e x = x ∧ e ≠ Homeomorph.refl X := by
  by_contra! hn
  exact h (abelian_of_trivial_stabilizer hn)

/-- A rigid door space has at most three points. -/
theorem cardinal_lt_four_of_rigid [RigidSpace X] : ¬ 4 ≤ #X := by
  classical
  intro h
  obtain ⟨f⟩ : Nonempty (Fin 4 ↪ X) := by
    rw [← Cardinal.lift_mk_le']
    simpa using h
  have key {i j : Fin 4} (hk : SameKind (f i) (f j)) : i = j := by
    obtain ⟨g, h1, -, -⟩ := exists_swap hk
    rw [RigidSpace.out g] at h1
    exact f.injective h1
  have := Fintype.exists_ne_map_eq_of_card_lt
    (fun i ↦ if IsOpen ({f i} : Set X) then if IsClosed ({f i} : Set X) then (0 : Fin 3) else 1
      else 2) (by simp)
  obtain ⟨i, j, hij, he⟩ := this
  refine hij (key ?_)
  have hi := DoorSpace.out ({f i} : Set X)
  have hj := DoorSpace.out ({f j} : Set X)
  unfold SameKind
  by_cases h1 : IsOpen ({f i} : Set X) <;> by_cases h2 : IsOpen ({f j} : Set X) <;>
    by_cases h3 : IsClosed ({f i} : Set X) <;> by_cases h4 : IsClosed ({f j} : Set X) <;>
    simp_all

omit [DoorSpace X] in
private theorem exists_specializes_of_not_isClosed {x : X} (h : ¬ IsClosed ({x} : Set X)) :
    ∃ y, x ⤳ y ∧ x ≠ y := by
  by_contra! hn
  exact h (isClosed_of_closure_subset fun y hy ↦ (hn y (specializes_iff_mem_closure.mpr hy)).symm)

omit [DoorSpace X] in
private theorem exists_specializes_of_not_isOpen [Finite X] {x : X} (h : ¬ IsOpen ({x} : Set X)) :
    ∃ y, y ⤳ x ∧ y ≠ x := by
  by_contra! hn
  have he : nhdsKer ({x} : Set X) = {x} := subset_antisymm
    (fun y hy ↦ hn y (mem_nhdsKer_singleton.mp hy)) subset_nhdsKer
  exact h (he ▸ isOpen_nhdsKer)

private theorem unique_of_finite [Finite X] {a b c d : X} (ha : ¬ IsClosed ({a} : Set X))
    (hb : ¬ IsClosed ({b} : Set X)) (hab : a ≠ b) (hc : ¬ IsOpen ({c} : Set X))
    (hd : ¬ IsOpen ({d} : Set X)) : c = d := by
  by_contra hcd
  obtain ⟨p, hp, hpc⟩ := exists_specializes_of_not_isOpen hc
  obtain ⟨q, hq, hqd⟩ := exists_specializes_of_not_isOpen hd
  obtain rfl := (specializes_share hp hpc hq hqd).resolve_right hcd
  obtain ⟨b', hb', hne⟩ : ∃ b', ¬ IsClosed ({b'} : Set X) ∧ b' ≠ p := by
    by_cases h : a = p
    exacts [⟨b, hb, fun e ↦ hab (h.trans e.symm)⟩, ⟨a, ha, h⟩]
  obtain ⟨e, he, hne'⟩ := exists_specializes_of_not_isClosed hb'
  exact hcd (((specializes_share he hne' hp hpc).resolve_left hne).symm.trans
    ((specializes_share he hne' hq hqd).resolve_left hne))

/-- A connected door space with an abelian homeomorphism group has at most three points. -/
theorem cardinal_lt_four_of_connected_abelian [PreconnectedSpace X] [AbelianHomeomorphismGroup X] :
    ¬ 4 ≤ #X := by
  classical
  intro h
  have := finite_of_abelian (X := X)
  obtain ⟨f⟩ : Nonempty (Fin 4 ↪ X) := by
    rw [← Cardinal.lift_mk_le']
    simpa using h
  have hc (i : Fin 4) : IsClosed ({f i} : Set X) ↔ ¬ IsOpen ({f i} : Set X) := by
    refine ⟨fun h1 h2 ↦ ?_, (DoorSpace.out _).resolve_left⟩
    rcases isClopen_iff.mp ⟨h1, h2⟩ with e | e
    · exact (singleton_nonempty _).ne_empty e
    · have h0 : ∀ j, f j = f i := fun j ↦ mem_singleton_iff.mp (e ▸ mem_univ (f j))
      exact absurd (f.injective ((h0 0).trans (h0 1).symm)) (by decide)
  have hcomb : ∀ g : Fin 4 → Bool, (∃ i j k, i ≠ j ∧ j ≠ k ∧ i ≠ k ∧ g i = g j ∧ g j = g k) ∨
      ∃ i j k l, i ≠ j ∧ k ≠ l ∧ g i = true ∧ g j = true ∧ g k = false ∧ g l = false := by
    decide
  rcases hcomb fun i ↦ decide (IsOpen ({f i} : Set X)) with
    ⟨i, j, k, hij, hjk, hik, h1, h2⟩ | ⟨i, j, k, l, hij, hkl, h1, h2, h3, h4⟩
  · have hs {i j : Fin 4} (h : decide (IsOpen ({f i} : Set X)) = decide (IsOpen ({f j} : Set X))) :
        SameKind (f i) (f j) :=
      ⟨decide_eq_decide.mp h, by rw [hc, hc, decide_eq_decide.mp h]⟩
    exact hik (f.injective (eq_of_abelian (hs h1) (hs h2) (f.injective.ne hij)
      (f.injective.ne hjk)))
  · exact hkl (f.injective (unique_of_finite
      ((hc i).not.mpr (not_not.mpr (of_decide_eq_true h1)))
      ((hc j).not.mpr (not_not.mpr (of_decide_eq_true h2))) (f.injective.ne hij)
      (of_decide_eq_false h3) (of_decide_eq_false h4)))

/-- A door space with an abelian homeomorphism group has covering dimension at most one. -/
theorem dimAtMostOneSpace_of_abelian [AbelianHomeomorphismGroup X] : DimAtMostOneSpace X := by
  have hs {x y : X} (hx : ¬ IsOpen ({x} : Set X)) (hy : ¬ IsOpen ({y} : Set X)) : SameKind x y :=
    ⟨iff_of_false hx hy, iff_of_true ((DoorSpace.out _).resolve_left hx)
      ((DoorSpace.out _).resolve_left hy)⟩
  rcases isEmpty_or_nonempty X with _ | ⟨⟨x⟩⟩
  · exact ⟨fun m U hU hc ↦ ⟨U, hU, fun _ ↦ subset_rfl, hc, fun x ↦ isEmptyElim x⟩⟩
  by_cases h1 : ∃ c : X, ¬ IsOpen ({c} : Set X)
  · obtain ⟨c, hc⟩ := h1
    by_cases h2 : ∃ d : X, d ≠ c ∧ ¬ IsOpen ({d} : Set X)
    · obtain ⟨d, hdc, hd⟩ := h2
      refine dimAtMostOneSpace_of_nonisolated c d fun x hx hx' ↦ by_contra fun hn ↦ ?_
      exact hx (eq_of_abelian (hs hn hd) (hs hd hc) hx' hdc)
    · push Not at h2
      exact dimAtMostOneSpace_of_nonisolated c c fun x hx _ ↦ h2 x hx
  · push Not at h1
    exact dimAtMostOneSpace_of_nonisolated x x fun y _ _ ↦ h1 y

/-- A normal, extremally disconnected door space that is not T₁ and has an abelian homeomorphism
group has a point fixed by the identity only. -/
theorem exists_trivial_stabilizer [NormalSpace X] [ExtremallyDisconnected X]
    [AbelianHomeomorphismGroup X] (h : ¬ T1Space X) :
    ¬ ∀ x : X, ∃ e : X ≃ₜ X, e x = x ∧ e ≠ Homeomorph.refl X := by
  have := finite_of_abelian (X := X)
  rw [t1Space_iff_specializes_imp_eq] at h
  push Not at h
  obtain ⟨a, b, hab, hne⟩ := h
  have hac : ¬ IsClosed ({a} : Set X) := fun hc ↦ hne (hab.mem_closed hc rfl).symm
  have hbo : ¬ IsOpen ({b} : Set X) := fun ho ↦ hne (hab.mem_open ho rfl)
  have hao : IsOpen ({a} : Set X) := (DoorSpace.out _).resolve_right hac
  have hbc : IsClosed ({b} : Set X) := (DoorSpace.out _).resolve_left hbo
  have ua (x : X) (hx : ¬ IsClosed ({x} : Set X)) : x = a := by
    by_contra hxa
    obtain ⟨y, hy, hxy⟩ := exists_specializes_of_not_isClosed hx
    obtain rfl := (specializes_share hy hxy hab hne).resolve_left hxa
    have hxc : x ∈ closure ({a} : Set X) :=
      hy.mem_open (ExtremallyDisconnected.open_closure _ hao) hab.mem_closure
    rcases specializes_share (specializes_iff_mem_closure.mpr hxc) (Ne.symm hxa) hy hxy with e | e
    exacts [hxa e.symm, hxy e]
  have ub (x : X) (hx : ¬ IsOpen ({x} : Set X)) : x = b := by
    by_contra hxb
    obtain ⟨y, hy, hyx⟩ := exists_specializes_of_not_isOpen hx
    obtain rfl := (specializes_share hy hyx hab hne).resolve_right hxb
    obtain ⟨U, V, hU, hV, hxU, hbV, hd⟩ := normal_separation
      ((DoorSpace.out _).resolve_left hx) hbc (disjoint_singleton.mpr hxb)
    exact disjoint_left.mp hd (hy.mem_open hU (hxU rfl)) (hab.mem_open hV (hbV rfl))
  have fa (f : X ≃ₜ X) : f a = a := ua _ ((sameKind_apply f a).2.not.mp hac)
  have fb (f : X ≃ₜ X) : f b = b := ub _ ((sameKind_apply f b).1.not.mp hbo)
  have hs {x y : X} (hxa : x ≠ a) (hxb : x ≠ b) (hya : y ≠ a) (hyb : y ≠ b) : SameKind x y :=
    ⟨iff_of_true (not_not.mp (hxb ∘ ub x)) (not_not.mp (hyb ∘ ub y)),
      iff_of_true (not_not.mp (hxa ∘ ua x)) (not_not.mp (hya ∘ ua y))⟩
  intro hn
  by_cases hx : ∃ x : X, x ≠ a ∧ x ≠ b
  · obtain ⟨x, hxa, hxb⟩ := hx
    obtain ⟨f, hf, hf'⟩ := hn x
    refine hf' (Homeomorph.ext fun y ↦ by_contra fun hy ↦ ?_)
    change f y ≠ y at hy
    have hya : y ≠ a := by rintro rfl; exact hy (fa f)
    have hyb : y ≠ b := by rintro rfl; exact hy (fb f)
    have hyx : y ≠ x := by rintro rfl; exact hy hf
    have := eq_of_abelian (hs hxa hxb hya hyb) (sameKind_apply f y) hyx.symm hy.symm
    exact hyx (f.injective (this.symm.trans hf.symm))
  · push Not at hx
    obtain ⟨f, -, hf'⟩ := hn a
    refine hf' (Homeomorph.ext fun y ↦ ?_)
    change f y = y
    by_cases hy : y = a
    · rw [hy, fa]
    · rw [hx y hy, fb]

/-- The sum of a door space and a discrete space is a door space. -/
theorem sum_discrete {Y : Type*} [TopologicalSpace Y] [DiscreteTopology Y] : DoorSpace (X ⊕ Y) := by
  refine ⟨fun s ↦ ?_⟩
  rcases DoorSpace.out (Sum.inl ⁻¹' s : Set X) with h | h
  · exact .inl (isOpen_sum_iff.mpr ⟨h, isOpen_discrete _⟩)
  · exact .inr (isClosed_sum_iff.mpr ⟨h, isClosed_discrete _⟩)

/-- The sum of a discrete space and a door space is a door space. -/
theorem discrete_sum {Y : Type*} [TopologicalSpace Y] [DiscreteTopology Y] : DoorSpace (Y ⊕ X) :=
  (DoorSpace.invariant (Homeomorph.sumComm Y X)).mpr sum_discrete

end DoorSpace

/-- If neither summand is rigid, every point of the sum is fixed by a homeomorphism other than the
identity. -/
theorem nontrivial_stabilizers_sum {X Y : Type*} [TopologicalSpace X] [TopologicalSpace Y]
    (hX : ¬ RigidSpace X) (hY : ¬ RigidSpace Y) (z : X ⊕ Y) :
    ∃ e : (X ⊕ Y) ≃ₜ (X ⊕ Y), e z = z ∧ e ≠ Homeomorph.refl (X ⊕ Y) := by
  obtain ⟨f, hf⟩ := not_forall.mp fun h ↦ hX ⟨h⟩
  obtain ⟨g, hg⟩ := not_forall.mp fun h ↦ hY ⟨h⟩
  rcases z with x | y
  · refine ⟨(Homeomorph.refl X).sumCongr g, rfl, fun h ↦ hg (Homeomorph.ext fun y ↦ ?_)⟩
    exact Sum.inr_injective (congrArg (fun e : (X ⊕ Y) ≃ₜ (X ⊕ Y) ↦ e (.inr y)) h)
  · refine ⟨f.sumCongr (Homeomorph.refl Y), rfl, fun h ↦ hf (Homeomorph.ext fun x ↦ ?_)⟩
    exact Sum.inl_injective (congrArg (fun e : (X ⊕ Y) ≃ₜ (X ⊕ Y) ↦ e (.inl x)) h)

end TopologyByExample
