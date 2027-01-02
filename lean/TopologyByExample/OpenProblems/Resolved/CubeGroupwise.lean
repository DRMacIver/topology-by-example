/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.OpenProblems.QagtPartQ3
import Mathlib.Tactic
import TopologyByExample.OpenProblems.Resolved.CubeCoordinates
import TopologyByExample.OpenProblems.Resolved.CubeFaces
import TopologyByExample.OpenProblems.Resolved.GrpCubePattern
import TopologyByExample.Theorems.CubeRecursion
import TopologyByExample.OpenProblems.Resolved.CubeWall

/-!
# Compact subsets of topological groups in Tychonoff cubes

Let `τ` be an uncountable set and let `X` be a compact subspace of the cube `I^τ`. We prove that the
following conditions are equivalent.

* `X` is contained in a subspace of the cube which is homeomorphic to a topological group.
* `X` is covered by countably many subspaces of the cube which are homeomorphic to topological
  groups.
* `X` contains no nonempty intersection of fewer than `|τ|` open sets.

The main step starts with a compact set `X` that contains no face given by fewer than `|τ|`
coordinates. For every set `S` of fewer than `|τ|` coordinates a finite pattern with coordinates
outside `S` is omitted by `X`. So `τ` can be split into sequences such that every tail of each
sequence contains the coordinates of an omitted pattern. This makes the projection of `X` to the
Hilbert cube given by such a sequence a `Z`-set, and by a theorem of R. D. Anderson a homeomorphism
of this Hilbert cube moves the projection into the product of the open intervals. The product of
these homeomorphisms moves `X` into a copy of `ℝ^τ`.

In the other direction a subspace homeomorphic to a topological group misses a subface of every
face given by fewer than `|τ|` coordinates.

These are Questions 4.5 and 4.6 of A. V. Arhangel'skii and J. van Mill, Questions Answers Gen.
Topology 40 (2022), p. 107.

This file was written by Claude Opus 5.6 (Anthropic's AI model) working under the direction of
Deklan Webster.
-/

open Set Topology Function Cardinal unitInterval

namespace TopologyByExample.OpenProblems.Resolved.CubeFaces

open TopologyByExample.CubeFaces

open CubeMatch CubeUnknot QagtPartQ3

/-- A closed subset of the Hilbert cube is a `Z`-set if it omits a finite pattern in every tail of
the coordinates. -/
theorem zset_of_patterns {E : Set Cube} (hE : IsClosed E)
    (h : ∀ n : ℕ, ∃ (F : Finset ℕ) (q : Cube), (∀ j ∈ F, n ≤ j) ∧ ∀ x ∈ E, ¬EqOn x q F) :
    Zset E := by
  classical
  refine ⟨hE, fun n δ hδ ↦ ?_⟩
  obtain ⟨F, q, hF, hq⟩ := h n
  refine ⟨fun x j ↦ if j ∈ F then q j else x j, continuous_pi fun j ↦ ?_, fun x j hj ↦ ?_,
    fun x hx ↦ hq _ hx fun j hj ↦ ite_eq_left (Finset.mem_coe.1 hj)⟩
  · by_cases hj : j ∈ F
    · simpa only [hj, ite_true] using continuous_const
    · simpa only [hj, ite_false] using continuous_apply j
  · have h1 : j ∉ F := fun h ↦ absurd (hF j h) hj.not_ge
    simp only [h1, ite_false, sub_self, abs_zero]
    exact hδ.le

variable {τ : Type}

/-- The homeomorphism from the unit interval to the segment. -/
noncomputable def seg : I ≃ₜ Seg := (iccHomeoI (-1 : ℝ) 1 (by norm_num)).symm

/-- A splitting of the coordinates into sequences and homeomorphisms of the corresponding Hilbert
cubes give a homeomorphism of the Tychonoff cube. -/
noncomputable def cubeHomeo (e : τ ≃ τ × ℕ) (θ : τ → Cube ≃ₜ Cube) :
    (τ → I) ≃ₜ (τ → Cube) where
  toFun x l := θ l fun j ↦ seg (x (e.symm (l, j)))
  invFun y a := seg.symm ((θ (e a).1).symm (y (e a).1) (e a).2)
  left_inv x := by
    funext a
    simp only [Homeomorph.symm_apply_apply, Prod.mk.eta, Equiv.symm_apply_apply]
  right_inv y := by
    funext l
    simp only [Equiv.apply_symm_apply, Homeomorph.apply_symm_apply]
  continuous_toFun := continuous_pi fun l ↦ (θ l).continuous.comp
    (continuous_pi fun _ ↦ seg.continuous.comp (continuous_apply _))
  continuous_invFun := continuous_pi fun a ↦ seg.symm.continuous.comp
    ((continuous_apply _).comp ((θ _).symm.continuous.comp (continuous_apply _)))

/-- A compact set without large faces is contained in a copy of `ℝ^τ`. -/
theorem Faceless.isGroupwiseEmbedded {X : Set (τ → I)} (hX : Faceless X) (hc : IsCompact X)
    (hτ : ℵ₀ < #τ) : IsGroupwiseEmbedded X := by
  classical
  have key : ∃ H : (τ → I) ≃ₜ (τ → Cube), ∀ x ∈ X, ∀ l j, Inner (H x l j) := by
    rcases X.eq_empty_or_nonempty with rfl | ⟨x₀, hx₀⟩
    · obtain ⟨e⟩ : Nonempty (τ ≃ τ × ℕ) := Cardinal.eq.1 (by
        rw [mk_prod, lift_id, lift_id, mk_nat, mul_aleph0_eq hτ.le])
      exact ⟨cubeHomeo e fun _ ↦ .refl _, fun x hx ↦ absurd hx (notMem_empty x)⟩
    obtain ⟨e, he⟩ := exists_coordinates hτ (fun F ↦ ∃ q : τ → I, ∀ x ∈ X, ¬EqOn x q F)
      (fun ⟨q, hq⟩ ↦ hq x₀ hx₀ fun a ha ↦ absurd ha (Finset.notMem_empty a)) fun S hS ↦ by
        obtain ⟨F, q, hd, hq⟩ := hX.exists_pattern hc hτ hS
        exact ⟨F, ⟨q, hq⟩, hd⟩
    let r (l : τ) (x : τ → I) : Cube := fun j ↦ seg (x (e.symm (l, j)))
    have hr (l : τ) : Continuous (r l) :=
      continuous_pi fun _ ↦ seg.continuous.comp (continuous_apply _)
    have hz (l : τ) : Zset (r l '' X) := by
      refine zset_of_patterns (hc.image (hr l)).isClosed fun n ↦ ?_
      obtain ⟨F, ⟨q, hq⟩, hF⟩ := he l n
      refine ⟨F.image fun a ↦ (e a).2, r l q, fun j hj ↦ ?_, ?_⟩
      · obtain ⟨a, ha, rfl⟩ := Finset.mem_image.1 hj
        exact (hF a ha).2
      · rintro _ ⟨x, hx, rfl⟩ h
        refine hq x hx fun a ha ↦ ?_
        have h1 : seg (x (e.symm (l, (e a).2))) = seg (q (e.symm (l, (e a).2))) :=
          h (Finset.mem_coe.2 (Finset.mem_image_of_mem _ ha))
        rw [← (hF a ha).1, Prod.mk.eta, e.symm_apply_apply] at h1
        exact seg.injective h1
    choose θ hθ using fun l ↦ (hz l).exists_inner 0 one_pos
    exact ⟨cubeHomeo e θ, fun x hx l j ↦ (hθ l).2 _ ⟨x, hx, rfl⟩ j (Nat.zero_le j)⟩
  obtain ⟨H, hH⟩ := key
  let φ : (τ → ℕ → ℝ) → (τ → I) := fun v ↦ H.symm fun l j ↦ CubeWall.line (v l j)
  have hφ : IsEmbedding φ := H.symm.isEmbedding.comp
    (IsEmbedding.piMap fun _ ↦ IsEmbedding.piMap fun _ ↦ CubeWall.isEmbedding_line)
  refine ⟨range φ, fun x hx ↦ ?_,
    CubeWall.exists_group (G := Multiplicative (τ → ℕ → ℝ)) hφ.toHomeomorph.symm⟩
  choose v hv using fun l j ↦ CubeWall.mem_range_line (hH x hx l j)
  refine ⟨v, ?_⟩
  change H.symm (fun l j ↦ CubeWall.line (v l j)) = x
  rw [Homeomorph.symm_apply_eq]
  exact funext fun l ↦ funext (hv l)

/-- A nonempty intersection of fewer than `|τ|` open sets contains a face given by fewer than `|τ|`
coordinates. -/
theorem exists_face_subset {U : Set (Set (τ → I))} (hU : #U < #τ) (hτ : ℵ₀ < #τ)
    (hUo : ∀ V ∈ U, IsOpen V) {p : τ → I} (hp : p ∈ ⋂₀ U) :
    ∃ A : Set τ, #A < #τ ∧ ∀ x, EqOn x p A → x ∈ ⋂₀ U := by
  have h (V : U) : ∃ F : Finset τ, ∀ x, EqOn x p F → x ∈ V.val := by
    obtain ⟨F, u, hu, hF⟩ := isOpen_pi_iff.1 (hUo V V.property) p (hp V V.property)
    exact ⟨F, fun x hx ↦ hF fun a ha ↦ hx ha ▸ (hu a ha).2⟩
  choose F hF using h
  refine ⟨⋃ V : U, (F V : Set τ), ?_, fun x hx V hV ↦
    hF ⟨V, hV⟩ x (hx.mono (subset_iUnion (fun V : U ↦ (F V : Set τ)) ⟨V, hV⟩))⟩
  refine ((mk_iUnion_le fun V : U ↦ (F V : Set τ)).trans (mul_le_mul' (le_max_left _ ℵ₀)
    (ciSup_le' fun V ↦ ?_))).trans_lt
      ((mul_eq_self (le_max_right _ _)).trans_lt (max_lt hU hτ))
  exact (F V).countable_toSet.le_aleph0.trans (le_max_right _ _)

/-- A face given by fewer than `|τ|` coordinates is an intersection of fewer than `|τ|` open
sets. -/
theorem faceless_of_isZTauSet {X : Set (τ → I)} (hX : IsZTauSetInCube X) (hτ : ℵ₀ < #τ) :
    Faceless X := by
  intro A p hA
  let W (s : A × ℕ) : Set (τ → I) := {x | dist (x s.1) (p s.1) < 1 / ((s.2 : ℝ) + 1)}
  have hW : #(range W) < #τ := by
    refine mk_range_le.trans_lt ?_
    rw [mk_prod, lift_id, lift_id, mk_nat]
    exact (mul_le_mul' (le_max_left _ ℵ₀) (le_max_right _ _)).trans_lt
      ((mul_eq_self (le_max_right _ _)).trans_lt (max_lt hA hτ))
  have h := hX.2 (range W) hW (by
      rintro _ ⟨s, rfl⟩
      exact isOpen_lt ((continuous_apply _).dist continuous_const) continuous_const)
    ⟨p, by
      rintro _ ⟨s, rfl⟩
      change dist (p s.1) (p s.1) < _
      rw [dist_self]
      positivity⟩
  obtain ⟨z, hz, hzX⟩ := not_subset.1 h
  refine ⟨z, hzX, fun a ha ↦ ?_⟩
  by_contra hne
  obtain ⟨n, hn⟩ := exists_nat_one_div_lt (dist_pos.2 hne)
  exact lt_asymm hn (hz (W (⟨a, ha⟩, n)) (mem_range_self _))

/-- A set covered by countably many copies of topological groups contains no face given by fewer
than `|τ|` coordinates. -/
theorem faceless_of_isWeaklyGroupwiseEmbedded {X : Set (τ → I)}
    (hX : IsWeaklyGroupwiseEmbedded X) (hτ : ℵ₀ < #τ) : Faceless X := by
  obtain ⟨Z, hXZ, hZ⟩ := hX
  intro A p hA
  have hm (n : ℕ) : max (max #A ℵ₀) #(Iio n) = max #A ℵ₀ :=
    max_eq_left ((to_countable (Iio n)).le_aleph0.trans (le_max_right _ _))
  obtain ⟨x, B, hx, -, hxB⟩ := exists_point (le_max_right #A ℵ₀)
    (fun n B q ↦ ∀ x ∈ Z n, ¬EqOn x q B)
    (fun n B q r hqr h x hx hxr ↦ h x hx (hxr.trans hqr))
    (fun n A₀ p₀ hA₀ ↦ by
      rw [hm] at hA₀ ⊢
      obtain ⟨_, _⟩ := hZ n
      obtain ⟨B, h1, h2, q, h3, h4⟩ := exists_face (X := Z n) hτ
        (hA₀.trans_lt (max_lt hA hτ)) p₀
      exact ⟨B, q, h1, h2.trans (max_le hA₀ (le_max_right _ _)), h3, h4⟩)
    (le_max_left _ _) p
  refine ⟨x, fun hxX ↦ ?_, hx⟩
  obtain ⟨n, hn⟩ := mem_iUnion.1 (hXZ hxX)
  exact hxB n x hn fun _ _ ↦ rfl

/-- **TBE-OP-1989.** A compact subspace of `I^τ` for uncountable `τ` which is covered by countably
many subspaces homeomorphic to topological groups is contained in one such subspace. -/
public theorem op1989 : ArhangelskiiVanMillWeaklyGroupwiseImpliesGroupwise :=
  fun _ _ hτ hc hX ↦ (faceless_of_isWeaklyGroupwiseEmbedded hX hτ).isGroupwiseEmbedded hc hτ

/-- **TBE-OP-1554.** A compact subspace of `I^τ` for uncountable `τ` is contained in a subspace
homeomorphic to a topological group if and only if it is a `Z_τ`-set. -/
public theorem op1554 : ArhangelskiiVanMillCompactGroupwiseIffZTauSet := by
  refine fun τ X hτ hc ↦ ⟨fun ⟨Z, hXZ, hZ⟩ ↦ ⟨hc.isClosed, fun U hU hUo ⟨p, hp⟩ hUX ↦ ?_⟩,
    fun hX ↦ (faceless_of_isZTauSet hX hτ).isGroupwiseEmbedded hc hτ⟩
  obtain ⟨A, hA, hAU⟩ := exists_face_subset hU hτ hUo hp
  obtain ⟨z, hzX, hz⟩ := faceless_of_isWeaklyGroupwiseEmbedded (X := X)
    ⟨fun _ ↦ Z, fun x hx ↦ mem_iUnion.2 ⟨0, hXZ hx⟩, fun _ ↦ hZ⟩ hτ A p hA
  exact hzX (hUX (hAU z hz))

end TopologyByExample.OpenProblems.Resolved.CubeFaces
