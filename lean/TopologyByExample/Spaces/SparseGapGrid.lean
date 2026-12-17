/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.GapGrid
import all TopologyByExample.Spaces.GapGrid

/-!
# A sparse refinement of the gap grid

Require horizontal and vertical rays and a sparse diagonal sequence based at each
point to converge to all points below it. Adjoining one extra point to an upper
cone detects the order, so every homeomorphism is still a translation. A single
compact-open test isolates the identity by excluding sparse square boundaries.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public section

open Set Filter Topology

namespace TopologyByExample.Spaces.SparseGapGrid

/-- The same points as the gap grid with a finer topology. -/
@[ext] structure X where
  /-- The underlying grid point. -/
  val : GapGrid.X

instance : Countable X := Function.Injective.countable (f := X.val) fun _ _ ↦ X.ext

/-- Translate a point of the grid by a vector. -/
def shift (x : X) (a b : ℤ) : X := ⟨⟨x.val.i + a, x.val.j + b⟩⟩

/-- Positions of the sparse diagonal points. -/
def t : ℕ → ℤ
  | 0 => 2
  | n + 1 => t n + 2 * n + 4

/-- Membership of the tails of three sequences. -/
def Tails (U : Set X) (x : X) : Prop :=
  ∀ᶠ n : ℕ in atTop, shift x n 0 ∈ U ∧ shift x 0 n ∈ U ∧ shift x (t n) (t n) ∈ U

instance : TopologicalSpace X where
  IsOpen U := ∀ x ∈ U, ∀ y : X, x.val ≤ y.val → Tails U y
  isOpen_univ := fun _ _ _ _ ↦ Eventually.of_forall (fun _ ↦ ⟨trivial, trivial, trivial⟩)
  isOpen_inter A B ha hb x hx y hy := by
    filter_upwards [ha x hx.1 y hy, hb x hx.2 y hy] with n hn hm
    exact ⟨⟨hn.1, hm.1⟩, ⟨hn.2.1, hm.2.1⟩, hn.2.2, hm.2.2⟩
  isOpen_sUnion s hs x hx y hy := by
    obtain ⟨U, hu, hx⟩ := hx
    filter_upwards [hs U hu x hx y hy] with n hn
    exact ⟨mem_sUnion_of_mem hn.1 hu, mem_sUnion_of_mem hn.2.1 hu, mem_sUnion_of_mem hn.2.2 hu⟩

private theorem isOpen_iff {U : Set X} :
    IsOpen U ↔ ∀ x ∈ U, ∀ y : X, x.val ≤ y.val → Tails U y := Iff.rfl

private theorem t_large (n : ℕ) : (n : ℤ) + 2 ≤ t n := by
  induction n with
  | zero => simp [t]
  | succ n ih => rw [t]; omega

private theorem tails_upper (y : X) : Tails {x | y.val ≤ x.val} y := by
  filter_upwards [eventually_ge_atTop 2] with n hn
  have := t_large n
  simp [shift, GapGrid.le_def]
  omega

private theorem open_upper (U : Set GapGrid.X) (hu : IsUpperSet U) :
    IsOpen (X.val ⁻¹' U) := by
  apply isOpen_iff.mpr
  intro x hx y hy
  filter_upwards [tails_upper y] with n hn
  exact ⟨hu hn.1 (hu hy hx), hu hn.2.1 (hu hy hx), hu hn.2.2 (hu hy hx)⟩

instance : T1Space X where
  t1 p := by
    apply isOpen_compl_iff.mp
    apply isOpen_iff.mpr
    intro x hx y hy
    filter_upwards [eventually_ge_atTop (p.val.i - y.val.i + 1).toNat,
      eventually_ge_atTop (p.val.j - y.val.j + 1).toNat] with n hi hj
    have := t_large n
    simp [shift, X.ext_iff, GapGrid.X.ext_iff]
    omega

private theorem insert_open {x y : X} (h : x.val ≤ y.val) {U : Set X}
    (hu : IsOpen U) (hx : x ∈ U) : IsOpen (insert y U) := by
  apply isOpen_iff.mpr
  rintro z (rfl | hz) w hw
  · filter_upwards [isOpen_iff.mp hu x hx w (h.trans hw)] with n hn
    exact ⟨Or.inr hn.1, Or.inr hn.2.1, Or.inr hn.2.2⟩
  · filter_upwards [isOpen_iff.mp hu z hz w hw] with n hn
    exact ⟨Or.inr hn.1, Or.inr hn.2.1, Or.inr hn.2.2⟩

private theorem recover (x y : X) (h : IsOpen (insert y (X.val ⁻¹' Ici x.val))) :
    x.val ≤ y.val := by
  obtain ⟨n, hn, hi, hj, -⟩ := ((eventually_ge_atTop 1).and
    (isOpen_iff.mp h y (mem_insert _ _) y le_rfl)).exists
  simp [shift, X.ext_iff, GapGrid.X.ext_iff, GapGrid.le_def] at hi hj ⊢
  omega

private theorem mono (f : X ≃ₜ X) {x y : X} (h : x.val ≤ y.val) : (f x).val ≤ (f y).val := by
  apply recover
  have hu := open_upper (Ici (f x).val) (IsUpperSet.Ici _)
  have ho := insert_open (x := x) h (hu.preimage f.continuous) (by simp)
  simpa [image_insert_eq, image_preimage_eq _ f.surjective] using f.isOpenMap _ ho

private theorem cont {f : GapGrid.X → GapGrid.X} (hf : Monotone f) : Continuous f :=
  continuous_def.mpr fun _ hu ↦ Topology.IsUpperSet.isOpen_iff_isUpperSet.mpr
    ((Topology.IsUpperSet.isOpen_iff_isUpperSet.mp hu).preimage hf)

private def original (f : X ≃ₜ X) : GapGrid.X ≃ₜ GapGrid.X where
  toFun p := (f ⟨p⟩).val
  invFun p := (f.symm ⟨p⟩).val
  left_inv p := congrArg X.val (f.symm_apply_apply ⟨p⟩)
  right_inv p := congrArg X.val (f.apply_symm_apply ⟨p⟩)
  continuous_toFun := cont (fun {x y} h ↦ mono f (x := ⟨x⟩) (y := ⟨y⟩) h)
  continuous_invFun := cont (fun {x y} h ↦ mono f.symm (x := ⟨x⟩) (y := ⟨y⟩) h)

private theorem linear (f : X ≃ₜ X) (x y : X) :
    (f x).val.i - x.val.i = (f y).val.i - y.val.i ∧
      (f x).val.j - x.val.j = (f y).val.j - y.val.j :=
  GapGrid.translation (original f) x.val y.val

private theorem continuous_shift (a b : ℤ) : Continuous (fun x ↦ shift x a b) := by
  refine continuous_def.mpr fun U hu ↦ isOpen_iff.mpr ?_
  intro x hx y hy
  have h : (shift x a b).val ≤ (shift y a b).val := by
    simp [shift, GapGrid.le_def] at hy ⊢
    omega
  filter_upwards [isOpen_iff.mp hu (shift x a b) hx (shift y a b) h] with n hn
  simpa [shift, add_right_comm _ a, add_right_comm _ b] using hn

private def translate (a b : ℤ) : X ≃ₜ X where
  toFun x := shift x a b
  invFun x := shift x (-a) (-b)
  left_inv x := by simp [shift]
  right_inv x := by simp [shift]
  continuous_toFun := continuous_shift a b
  continuous_invFun := continuous_shift (-a) (-b)

/-- Translations act transitively. -/
theorem homogeneous : HomogeneousSpace X := by
  refine ⟨fun x y ↦ ⟨translate (y.val.i - x.val.i) (y.val.j - x.val.j), ?_⟩⟩
  change shift x _ _ = y
  simp [shift]

/-- Every homeomorphism acts by translation. -/
theorem abelian : AbelianHomeomorphismGroup X where
  out f g := by
    apply Homeomorph.ext
    intro x
    have := linear f (g x) x
    have := linear g (f x) x
    change g (f x) = f (g x)
    rw [X.ext_iff, GapGrid.X.ext_iff]
    omega

private def o : X := ⟨⟨0, 0⟩⟩

/-- The horizontal coordinate has no lower bound. -/
theorem not_compact : ¬ CompactSpace X := by
  intro hc
  obtain ⟨s, hs⟩ := isCompact_univ.elim_finite_subcover (fun i : ℤ ↦ {x : X | i ≤ x.val.i})
    (fun i ↦ open_upper {p | i ≤ p.i} (fun _ _ h hx ↦ le_trans hx (GapGrid.le_def.mp h).1))
    (fun x _ ↦ mem_iUnion.mpr ⟨x.val.i, le_refl x.val.i⟩)
  obtain ⟨b, hb⟩ := s.finite_toSet.bddBelow
  obtain ⟨i, h, hi⟩ := mem_iUnion₂.mp (hs (show (⟨⟨b - 1, 0⟩⟩ : X) ∈ univ from trivial))
  have := hb h
  change i ≤ b - 1 at hi
  omega

/-- Two nonempty open sets contain a common horizontal tail. -/
theorem hyperconnected : PreirreducibleSpace X where
  isPreirreducible_univ := by
    rintro U V hu hv ⟨x, -, hx⟩ ⟨y, -, hy⟩
    let z : X := ⟨⟨max x.val.i y.val.i, max x.val.j y.val.j + 2⟩⟩
    have h₁ : x.val ≤ z.val := by simp only [GapGrid.le_def, z]; omega
    have h₂ : y.val ≤ z.val := by simp only [GapGrid.le_def, z]; omega
    obtain ⟨n, hn, hm⟩ := ((isOpen_iff.mp hu x hx z h₁).and (isOpen_iff.mp hv y hy z h₂)).exists
    exact ⟨_, trivial, hn.1, hm.1⟩

/-- Horizontal translation by one has infinite order. -/
theorem not_torsion : ¬ TorsionHomeomorphismGroup X := by
  intro h
  let f := translate 1 0
  have iter (n : ℕ) : ((f : X → X)^[n] o).val.i = n := by
    induction n with
    | zero => rfl
    | succ n ih =>
      rw [Function.iterate_succ_apply']
      change ((f : X → X)^[n] o).val.i + 1 = _
      omega
  obtain ⟨n, hn, he⟩ := h.out f
  have := iter n
  rw [he] at this
  change (0 : ℤ) = n at this
  omega

private def K := insert o (range fun n ↦ shift o (t n) (t n))

private theorem compact_K : IsCompact K := by
  have ht : Tendsto (fun n ↦ shift o (t n) (t n)) atTop (𝓝 o) := by
    apply tendsto_nhds.mpr
    intro U ho hu
    filter_upwards [isOpen_iff.mp ho o hu o le_rfl] with n hn
    exact hn.2.2
  exact ht.isCompact_insert_range

private def Avoid (p : X) : Prop := ∀ m : ℕ, t m ≤ p.val.i → t m ≤ p.val.j →
    max p.val.i p.val.j ≠ t m + m + 1

private theorem t_mono : Monotone t := monotone_nat_of_le_succ fun n ↦ by rw [t]; omega

private theorem gap (m n : ℕ) (h : m + 1 ≤ n) : t m + m + 1 ≤ t n - n - 1 := by
  induction n, h using Nat.le_induction with
  | base => rw [t]; omega
  | succ k hk ih => rw [t]; omega

private theorem avoids_diag (y : X) (n : ℕ)
    (hi : y.val.i ≤ n) (hj : y.val.j ≤ n) (hl : -(n : ℤ) ≤ y.val.i) :
    Avoid (shift y (t n) (t n)) := by
  intro m _ _
  simp only [shift]
  rcases lt_trichotomy m n with h | rfl | h
  · have := gap m n h
    omega
  · omega
  · have h₁ := t_mono (show n + 1 ≤ m from h)
    rw [t] at h₁
    omega

private theorem avoids_open : IsOpen {p | Avoid p} := by
  apply isOpen_iff.mpr
  intro x hx y hy
  filter_upwards [eventually_ge_atTop (y.val.i.natAbs * 3 + y.val.j.natAbs * 3 + 3)] with n hn
  refine ⟨?_, ?_, avoids_diag _ _ (by omega) (by omega) (by omega)⟩
  · intro m hi hj
    have := t_large m
    simp only [shift] at hi hj ⊢
    omega
  · intro m hi hj
    have := t_large m
    simp only [shift] at hi hj ⊢
    omega

private def U := X.val ⁻¹' Ici o.val ∩ {p | Avoid p}

private theorem open_U : IsOpen U :=
  (open_upper (Ici o.val) (IsUpperSet.Ici _)).inter avoids_open

private theorem K_sub : K ⊆ U := by
  rintro x (rfl | ⟨n, rfl⟩)
  · refine ⟨le_refl o.val, fun m hi _ ↦ ?_⟩
    have := t_large m
    change t m ≤ 0 at hi
    omega
  · refine ⟨?_, avoids_diag _ _ (by simp [o]) (by simp [o]) (by simp [o])⟩
    have := t_large n
    simp [o, shift, GapGrid.le_def]
    omega

private theorem detects (f : X ≃ₜ X) (hf : MapsTo f K U) : f = Homeomorph.refl X := by
  have h : o.val ≤ (f o).val := (hf (mem_insert o _)).1
  simp only [GapGrid.le_def, o] at h
  have he : f o = o := by
    by_contra hn
    let n := (max (f o).val.i (f o).val.j - 1).toNat
    let d := shift o (t n) (t n)
    have hd : Avoid (f d) := (hf (show d ∈ K from Or.inr ⟨n, rfl⟩)).2
    have he := linear f d o
    simp only [X.ext_iff, GapGrid.X.ext_iff, o, d, shift, n] at he hn
    apply hd n <;> dsimp [d, o, n, shift] <;> omega
  apply Homeomorph.ext
  intro p
  have := linear f p o
  rw [he] at this
  change f p = p
  rw [X.ext_iff, GapGrid.X.ext_iff]
  omega

/-- A compact-open test isolates each translation. -/
theorem compactOpen : CompactOpenHomeoGroup X := by
  let : TopologicalSpace (X ≃ₜ X) := compactOpenHomeoTopology X
  have hd : DiscreteTopology (X ≃ₜ X) := by
    rw [discreteTopology_iff_isOpen_singleton]
    intro f
    have hset : {f} = {g : X ≃ₜ X | MapsTo g K (f '' U)} := by
      ext g
      constructor
      · rintro rfl
        exact fun x hx ↦ mem_image_of_mem _ (K_sub hx)
      · intro hg
        have he : g.trans f.symm = Homeomorph.refl X := by
          apply detects
          intro x hx
          obtain ⟨y, hy, he⟩ := hg hx
          change f.symm (g x) ∈ U
          rwa [← he, f.symm_apply_apply]
        apply mem_singleton_iff.mpr
        apply Homeomorph.ext
        intro x
        exact f.symm_apply_eq.mp (DFunLike.congr_fun he x)
    rw [hset]
    exact (ContinuousMap.isOpen_setOfPred_mapsTo compact_K (f.isOpenMap U open_U)).preimage
      continuous_induced_dom
  exact ⟨continuous_of_discreteTopology, continuous_of_discreteTopology⟩

end TopologyByExample.Spaces.SparseGapGrid
