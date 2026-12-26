/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.UrysohnSphere.ShiftOrbit
public import TopologyByExample.Theorems.UrysohnSphere.ShiftGraph
public import TopologyByExample.Theorems.UrysohnSphere.Continuity.Gluing
import Mathlib.Data.Int.Interval

/-!
# Arbitrarily small isometries of the Urysohn sphere without square roots

A complete separable metric space of diameter at most one with the one-point extension
property admits an arbitrarily small surjective isometry exchanging two points and having
no other points fixed by its square. We keep finite configurations in the space, labelled
by a pseudometric system with an integer action. At each stage we adjoin a formal orbit
for the next point of a dense sequence, but only realize a finite path of that orbit.
These paths supply the witnesses that exclude further points of period two.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public section

open Finset Filter TopologicalSpace

namespace TopologyByExample

namespace SphereShift

variable {X : Type*} [MetricSpace X] {ρ : ℝ} {a b : X}

/-- Every one-point distance prescription on a finite tuple is realized.
Repeated entries in the tuple are allowed. -/
def OnePoint (X : Type*) [MetricSpace X] : Prop :=
  ∀ {I : Type} [Finite I] (e : I → X) (f : I → ℝ), (∀ i, 0 ≤ f i) → (∀ i, f i ≤ 1) →
    (∀ i j, f i ≤ dist (e i) (e j) + f j) → (∀ i j, dist (e i) (e j) ≤ f i + f j) →
    ∃ x : X, ∀ i, dist (e i) x = f i

/-- Realize a finite extension of a system of labels, leaving all labels from S in place. -/
theorem OnePoint.realize (h : OnePoint X) (M : System ρ) [DecidableEq M.Label]
    (S : Finset M.Label) (e : M.Label → X)
    (he : ∀ i ∈ S, ∀ j ∈ S, dist (e i) (e j) = M.d i j) (T : Finset M.Label) :
    ∃ g : M.Label → X, (∀ i ∈ S, g i = e i) ∧
      ∀ i ∈ S ∪ T, ∀ j ∈ S ∪ T, dist (g i) (g j) = M.d i j := by
  induction T using Finset.induction_on with
  | empty =>
    rw [union_empty]
    exact ⟨e, fun _ _ ↦ rfl, he⟩
  | @insert y T _ ih =>
    rw [union_insert]
    obtain ⟨g, hg, hd⟩ := ih
    by_cases hy : y ∈ S ∪ T
    · rw [insert_eq_of_mem hy]
      exact ⟨g, hg, hd⟩
    have hl (i j : ↥(S ∪ T)) : M.d i y ≤ dist (g i) (g j) + M.d j y := by
      rw [hd _ i.property _ j.property]
      exact M.tri i j y
    have hs (i j : ↥(S ∪ T)) : dist (g i) (g j) ≤ M.d i y + M.d j y := by
      rw [hd _ i.property _ j.property, M.symm j.val y]
      exact M.tri i y j
    obtain ⟨x, hx⟩ := h (fun i : ↥(S ∪ T) ↦ g i) (fun i ↦ M.d i y)
      (fun i ↦ M.nonneg _ _) (fun i ↦ M.diam _ _) hl hs
    let k := Function.update g y x
    have hky : k y = x := Function.update_self _ _ _
    have hk (i) (hi : i ∈ S ∪ T) : k i = g i :=
      Function.update_of_ne (ne_of_mem_of_not_mem hi hy) _ _
    refine ⟨k, fun i hi ↦ (hk i (mem_union_left _ hi)).trans (hg i hi), fun i hi j hj ↦ ?_⟩
    rcases mem_insert.mp hi with rfl | hi' <;> rcases mem_insert.mp hj with rfl | hj'
    · rw [dist_self, M.self]
    · rw [hky, hk _ hj', dist_comm, M.symm]
      exact hx ⟨_, hj'⟩
    · rw [hky, hk _ hi']
      exact hx ⟨_, hi'⟩
    · rw [hk _ hi', hk _ hj']
      exact hd _ hi' _ hj'

/-- A finite placement of labels, including the distinguished pair. -/
structure Chart (ρ : ℝ) (a b : X) where
  /-- The system with all formal translates of each label. -/
  M : System ρ
  /-- The labels placed so far. -/
  S : Finset M.Label
  /-- The placement, with arbitrary values outside S. -/
  e : M.Label → X
  /-- The chosen distances are realized. -/
  embed : ∀ i ∈ S, ∀ j ∈ S, dist (e i) (e j) = M.d i j
  /-- The first distinguished label is placed. -/
  ha : M.a ∈ S
  /-- The second distinguished label is placed. -/
  hb : M.b ∈ S
  /-- Its value at the first label. -/
  ea : e M.a = a
  /-- Its value at the second label. -/
  eb : e M.b = b

namespace Chart

variable (C : Chart ρ a b)

/-- Begin with just the two exchanged points. -/
noncomputable def start (hρ : 0 < ρ) (h₁ : ρ ≤ 1) (hab : dist a b = ρ) : Chart ρ a b where
  M := System.pair hρ h₁
  S := (univ : Finset Bool)
  e := fun i : Bool ↦ cond i b a
  embed := by
    rintro (x : Bool) _ (y : Bool) _
    cases x <;> cases y
    · exact dist_self a
    · exact hab
    · exact (dist_comm _ _).trans hab
    · exact dist_self b
  ha := mem_univ false
  hb := mem_univ true
  ea := rfl
  eb := rfl

/-- Keep every directed edge between placed labels. -/
def graph : Set (X × X) :=
  {p | ∃ i ∈ C.S, C.M.shift 1 i ∈ C.S ∧ p = (C.e i, C.e (C.M.shift 1 i))}

/-- Each finite placement gives an admissible graph. -/
theorem admissible : Admissible ρ a b C.graph := by
  constructor
  · rintro _ ⟨i, hi, hi', rfl⟩ _ ⟨j, hj, hj', rfl⟩
    exact (C.embed _ hi _ hj).trans ((C.M.iso 1 i j).symm.trans (C.embed _ hi' _ hj').symm)
  · rintro _ ⟨i, hi, hi', rfl⟩
    rw [dist_comm]
    exact (C.embed _ hi' _ hi).trans_le (C.M.small 1 i)
  · refine ⟨C.M.a, C.ha, ?_⟩
    rw [C.M.swap_a, C.ea, C.eb]
    exact ⟨C.hb, rfl⟩
  · refine ⟨C.M.b, C.hb, ?_⟩
    rw [C.M.swap_b, C.ea, C.eb]
    exact ⟨C.ha, rfl⟩

/-- Prescribe the distances to the next point of the dense sequence. -/
noncomputable def request (hd : ∀ x y : X, dist x y ≤ 1) (x : X) : Request C.M where
  S := C.S
  ne := ⟨_, C.ha⟩
  f i := dist x (C.e i)
  nonneg _ _ := dist_nonneg
  le_one _ _ := hd _ _
  lip i hi j hj := by
    rw [← C.embed _ hi _ hj, dist_comm (C.e i)]
    exact dist_triangle _ _ _
  sum i hi j hj := by
    rw [← C.embed _ hi _ hj, dist_comm x (C.e i)]
    exact dist_triangle _ _ _

/-- Include a given point in both projections and certify separation from any
further point fixed by the square. Only finitely many new labels need to be placed. -/
theorem step (h : OnePoint X) (hd : ∀ x y : X, dist x y ≤ 1) (x : X) :
    ∃ C' : Chart ρ a b, C.graph ⊆ C'.graph ∧ Witness ρ a b C'.graph x := by
  classical
  let p := C.request hd x
  let D := p.extend
  let old : C.M.Label → D.Label := Sum.inl
  let u : ℤ → D.Label := Sum.inr
  let S := insert (u 0) (C.S.image old)
  let f : D.Label → X := Sum.elim C.e (fun _ ↦ x)
  have cross (i) (hi : i ∈ C.S) : D.d (u 0) (old i) = dist x (C.e i) := by
    have he := p.cross_shift 0 (s := i) hi
    rw [C.M.zero] at he
    exact he
  have hs : ∀ i ∈ S, ∀ j ∈ S, dist (f i) (f j) = D.d i j := by
    intro i hi j hj
    simp only [S, mem_insert, mem_image] at hi hj
    rcases hi with rfl | ⟨s, hs, rfl⟩ <;> rcases hj with rfl | ⟨t, ht, rfl⟩
    · rw [dist_self, D.self]
    · exact (cross t ht).symm
    · rw [dist_comm, D.symm]
      exact (cross s hs).symm
    · exact C.embed _ hs _ ht
  obtain ⟨k, hk⟩ := eventually_atTop.mp (D.far (u 0) (u 0))
  let n := k.toNat
  have hfar := hk (2 * n) (by omega)
  have hshift : D.shift (2 * n) (u 0) = u (2 * n) := congrArg u (add_zero _)
  rw [hshift] at hfar
  let T := (Icc (-1 : ℤ) (2 * n + 1)).image u
  obtain ⟨g, hg, hmetric⟩ := h.realize D S f hs T
  have hold (i) (hi : i ∈ C.S) : old i ∈ S :=
    mem_insert_of_mem (mem_image_of_mem old hi)
  have hkeep (i) (hi : i ∈ C.S) : g (old i) = C.e i := hg _ (hold i hi)
  have hmem (i) (hi : i ∈ C.S) : old i ∈ S ∪ T := mem_union_left _ (hold i hi)
  let C' : Chart ρ a b := ⟨D, S ∪ T, g, hmetric, hmem _ C.ha, hmem _ C.hb,
    (hkeep _ C.ha).trans C.ea, (hkeep _ C.hb).trans C.eb⟩
  refine ⟨C', ?_, ?_⟩
  · rintro _ ⟨i, hi, hi', rfl⟩
    exact ⟨old i, hmem _ hi, hmem _ hi', Prod.ext (hkeep _ hi).symm (hkeep _ hi').symm⟩
  have hu (i : ℤ) (hi : -1 ≤ i) (hj : i ≤ 2 * n + 1) : u i ∈ S ∪ T :=
    mem_union_right _ (mem_image_of_mem u (mem_Icc.mpr ⟨hi, hj⟩))
  have h₀ : g (u 0) = x := hg _ (mem_insert_self _ _)
  rw [← h₀]
  refine Witness.of_path (fun i ↦ g (u i)) n ?_ ?_
  · intro i hi hj
    refine ⟨u i, hu i hi (by omega), ?_⟩
    have he : C'.M.shift 1 (u i) = u (i + 1) := congrArg u (add_comm _ _)
    rw [he]
    exact ⟨hu _ (by omega) (by omega), rfl⟩
  · have hz := hu 0 (by omega) (by omega)
    have h₁ : g D.a = a := C'.ea
    have h₂ : g D.b = b := C'.eb
    rw [← h₁, ← h₂, hmetric _ hz _ C'.ha, hmetric _ hz _ C'.hb,
      hmetric _ (hu (2 * n) (by omega) (by omega)) _ hz]
    exact hfar

end Chart

/-- There is a bounded surjective isometry whose square fixes just two points
at distance ρ, which it exchanges. -/
theorem OnePoint.exists_exchanging_pair [CompleteSpace X] [SeparableSpace X]
    (h : OnePoint X) (hd : ∀ x y : X, dist x y ≤ 1) (hρ : 0 < ρ) (h₁ : ρ ≤ 1) :
    ∃ (a b : X) (f : X → X), dist a b = ρ ∧ Isometry f ∧ Function.Surjective f ∧
      (∀ x, dist x (f x) ≤ ρ) ∧ f a = b ∧ f b = a ∧ ∀ z, f (f z) = z → z = a ∨ z = b := by
  obtain ⟨a, -⟩ := h (I := Empty) Empty.elim (fun _ ↦ 0) (fun _ ↦ le_rfl)
    (fun _ ↦ zero_le_one) (fun i ↦ i.elim) (fun i ↦ i.elim)
  obtain ⟨b, hb⟩ := h (I := Unit) (fun _ ↦ a) (fun _ ↦ ρ) (fun _ ↦ hρ.le) (fun _ ↦ h₁)
    (fun _ _ ↦ le_add_of_nonneg_left dist_nonneg) (fun _ _ ↦ by
      rw [dist_self]
      exact add_nonneg hρ.le hρ.le)
  obtain ⟨f, hf⟩ := exists_of_witnesses hρ (Chart.start hρ h₁ (hb ())) Chart.graph
    Chart.admissible (fun C ↦ C.step h hd)
  exact ⟨a, b, f, hb (), hf⟩

/-- Every positive uniform ball contains an isometry without a square root. -/
theorem OnePoint.exists_small_non_square [CompleteSpace X] [SeparableSpace X]
    (h : OnePoint X) (hd : ∀ x y : X, dist x y ≤ 1) {ε : ℝ} (hε : 0 < ε) :
    ∃ f : X ≃ᵢ X, f ≠ 1 ∧ (∀ x, dist x (f x) < ε) ∧ ¬ ∃ g : X → X, ∀ x, g (g x) = f x := by
  have hρ : 0 < min (ε / 2) 1 := lt_min (half_pos hε) zero_lt_one
  obtain ⟨a, b, f, hab, hi, hs, hm, ha, hb, hfix⟩ :=
    h.exists_exchanging_pair hd hρ (min_le_right _ _)
  let e : X ≃ᵢ X := ⟨Equiv.ofBijective f ⟨hi.injective, hs⟩, hi⟩
  have hne : a ≠ b := dist_pos.mp (hab.symm ▸ hρ)
  refine ⟨e, ?_, fun x ↦ (hm x).trans_lt ((min_le_left _ _).trans_lt (half_lt_self hε)),
    not_square_of_pair hne ha hb hfix⟩
  intro he
  exact hne ((congrArg (fun u : X ≃ᵢ X ↦ u a) he).symm.trans ha)

end SphereShift

namespace Urysohn

variable {U : Type} [MetricSpace U]

/-- Glue a singleton to a finite tuple to realize any distance prescription. -/
theorem Sphere.onePoint (h : Sphere U) : SphereShift.OnePoint U := by
  obtain ⟨g, _⟩ := h.2.2.2.2 Unit inferInstance (by
    intro x y
    rw [Subsingleton.elim x y, dist_self]
    exact zero_le_one)
  intro I _ e f hn hb hl hs
  have hc : CrossDistances e g (fun i _ ↦ f i) := by
    refine ⟨fun i _ ↦ hb i, fun i j _ ↦ hl i j, ?_, fun i j _ ↦ hs i j, ?_⟩
    · exact fun _ _ _ ↦ le_add_of_nonneg_left dist_nonneg
    · intro i j k
      rw [Subsingleton.elim j k, dist_self]
      exact add_nonneg (hn i) (hn i)
  obtain ⟨t, ht⟩ := h.glue hc
  exact ⟨t (g ()), fun i ↦ ht i ()⟩

/-- In every Urysohn sphere there are arbitrarily small nonidentity isometries
which have no square root, even among arbitrary self-maps. -/
theorem Sphere.exists_small_non_square (h : Sphere U) {ε : ℝ} (hε : 0 < ε) :
    ∃ f : U ≃ᵢ U, f ≠ 1 ∧ (∀ x, dist x (f x) < ε) ∧ ¬ ∃ g : U → U, ∀ x, g (g x) = f x := by
  have : CompleteSpace U := h.1
  have : SeparableSpace U := h.2.1
  exact SphereShift.OnePoint.exists_small_non_square h.onePoint h.2.2.1 hε

/-- In an arbitrary presentation of the isometry group, no open neighbourhood for
the uniform topology consists entirely of squares. -/
theorem Sphere.not_all_squares (h : Sphere U) {G : Type} [Group G]
    (e : G ≃ {φ : U → U // Function.Bijective φ ∧ Isometry φ})
    (hm : ∀ g k x, (e (g * k)).val x = (e g).val ((e k).val x))
    {V : Set G} {ε : ℝ} (hε : 0 < ε)
    (hv : ∀ g, (∀ x, dist x ((e g).val x) < ε) → g ∈ V) :
    ∃ g ∈ V, ¬ ∃ k : G, k * k = g := by
  obtain ⟨f, _, hf, hn⟩ := h.exists_small_non_square hε
  obtain ⟨g, hg⟩ := e.surjective ⟨f, f.bijective, f.isometry⟩
  refine ⟨g, hv g (by rw [hg]; exact hf), ?_⟩
  rintro ⟨k, rfl⟩
  apply hn
  exact ⟨(e k).val, fun x ↦ (hm k k x).symm.trans (congrArg (fun v ↦ v.val x) hg)⟩

/-- Pestov's Question 9. The uniform topology on the isometry group of the Urysohn
sphere is nondiscrete. Only the neighbourhood condition at the identity is needed. -/
theorem Sphere.not_discrete_uniform (h : Sphere U) {G : Type} [Group G] [TopologicalSpace G]
    (e : G ≃ {φ : U → U // Function.Bijective φ ∧ Isometry φ})
    (hm : ∀ g k x, (e (g * k)).val x = (e g).val ((e k).val x))
    (ho : ∀ V : Set G, IsOpen V → 1 ∈ V → ∃ ε : ℝ, 0 < ε ∧
      ∀ g, (∀ x, dist x ((e g).val x) < ε) → g ∈ V) : ¬ DiscreteTopology G := by
  intro hd
  obtain ⟨_, hε, hv⟩ := ho {1} (isOpen_discrete _) (Set.mem_singleton _)
  obtain ⟨g, hg, hn⟩ := h.not_all_squares e hm hε hv
  exact hn ⟨1, (one_mul 1).trans (Set.mem_singleton_iff.1 hg).symm⟩

end Urysohn
end TopologyByExample
