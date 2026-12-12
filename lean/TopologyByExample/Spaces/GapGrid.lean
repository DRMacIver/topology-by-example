/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.RefinementOrder

/-!
# A grid with a gap in the vertical order

An order cover increases either the first coordinate by one or the second by two
or three. A coincidence of a two-edge path with a three-edge path identifies the
vertical edges. Every homeomorphism is therefore a translation.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public section

open Set Filter Topology

namespace TopologyByExample.Spaces.GapGrid

/-- Points of the gap grid. -/
@[ext] structure X where
  /-- Horizontal coordinate. -/
  i : ℤ
  /-- Vertical coordinate. -/
  j : ℤ

instance : Countable X := Function.Injective.countable (f := fun x : X ↦ (x.i, x.j))
  (fun _ _ h ↦ X.ext_iff.mpr (Prod.mk.inj h))

instance : Infinite X := Infinite.of_injective (fun i : ℤ ↦ X.mk i 0)
  (fun _ _ h ↦ congrArg X.i h)

instance : PartialOrder X where
  le x y := x.i ≤ y.i ∧ (x.j = y.j ∨ x.j + 2 ≤ y.j)
  le_refl x := ⟨le_rfl, Or.inl rfl⟩
  le_trans x y z := by omega
  le_antisymm x y := by rw [X.ext_iff]; omega

instance : TopologicalSpace X := Topology.upperSet X
instance : Topology.IsUpperSet X := ⟨rfl⟩

private theorem le_def {x y : X} : x ≤ y ↔ x.i ≤ y.i ∧ (x.j = y.j ∨ x.j + 2 ≤ y.j) := Iff.rfl

private def E (x : X) : X := ⟨x.i + 1, x.j⟩
private def V (x : X) (k : ℤ) : X := ⟨x.i, x.j + k⟩

private def Edge (x y : X) : Prop := x ≤ y ∧ x ≠ y ∧
    ∀ z, x ≤ z → z ≤ y → z = x ∨ z = y

private theorem edge_iff {x y : X} : Edge x y ↔ y = E x ∨ y = V x 2 ∨ y = V x 3 := by
  constructor
  · rintro ⟨h, hn, hmin⟩
    have h₁ := hmin (E x)
    have h₂ := hmin (V x 2)
    simp [le_def, ne_eq, X.ext_iff, E, V] at h hn h₁ h₂ ⊢
    omega
  · intro h
    refine ⟨?_, ?_, fun z ↦ ?_⟩ <;> simp only [le_def, ne_eq, X.ext_iff, E, V] at h ⊢ <;> omega

private theorem mono (f : X ≃ₜ X) : Monotone f := fun _ _ h ↦
  Topology.IsUpperSet.specializes_iff_le.mp
    ((Topology.IsUpperSet.specializes_iff_le.mpr h).map f.continuous)

private theorem map_edge (f : X ≃ₜ X) {x y : X} (h : Edge x y) : Edge (f x) (f y) := by
  refine ⟨mono f h.1, f.injective.ne h.2.1, ?_⟩
  intro z hz hz'
  obtain ⟨w, rfl⟩ := f.surjective z
  have h₁ : x ≤ w := by simpa using mono f.symm hz
  have h₂ : w ≤ y := by simpa using mono f.symm hz'
  exact (h.2.2 _ h₁ h₂).imp (congrArg f) (congrArg f)

private theorem weight {x y : X} (h : Edge x y) :
    2 ≤ 2 * (y.i - x.i) + y.j - x.j ∧ 2 * (y.i - x.i) + y.j - x.j ≤ 3 ∧ x.i ≤ y.i := by
  simp only [edge_iff, X.ext_iff, E, V] at h
  omega

private theorem paths {x y z t w : X} (a : Edge x y) (b : Edge y w)
    (c : Edge x z) (d : Edge z t) (e : Edge t w) : y = V x 3 ∧ z = V x 2 := by
  have ha := weight a
  have hb := weight b
  have hc := weight c
  have hd := weight d
  have he := weight e
  simp only [edge_iff, X.ext_iff, E, V] at a b c ⊢
  omega

private theorem vertical (f : X ≃ₜ X) (x : X) :
    f (V x 3) = V (f x) 3 ∧ f (V x 2) = V (f x) 2 := by
  apply paths (t := f (V x 4)) (w := f (V x 6)) <;> apply map_edge <;>
    simp [edge_iff, E, V, add_assoc]

private theorem horizontal (f : X ≃ₜ X) (x : X) : f (E x) = E (f x) := by
  rcases edge_iff.mp (map_edge f (edge_iff.mpr (Or.inl (rfl : E x = _)))) with h | h | h
  · exact h
  · have := f.injective (h.trans (vertical f x).2.symm)
    simp [E, V] at this
  · have := f.injective (h.trans (vertical f x).1.symm)
    simp [E, V] at this

private theorem const_of_step (g : ℤ → ℤ × ℤ) (step : ∀ n, g (n + 1) = g n) (n : ℤ) :
    g n = g 0 := by
  induction n using Int.induction_on with
  | zero => rfl
  | succ n ih => exact (step _).trans ih
  | pred n ih => exact (show g (-↑n - 1) = g (-↑n) by simpa using (step (-↑n - 1)).symm).trans ih

private theorem translation (f : X ≃ₜ X) (x y : X) :
    (f x).i - x.i = (f y).i - y.i ∧ (f x).j - x.j = (f y).j - y.j := by
  let g (i j : ℤ) := ((f ⟨i, j⟩).i - i, (f ⟨i, j⟩).j - j)
  have hc (i j : ℤ) : g i j = g 0 0 := by
    refine (const_of_step (fun k ↦ g k j) ?_ i).trans (const_of_step (g 0) ?_ j)
    · intro n
      have h := horizontal f ⟨n, j⟩
      simp only [g, E, X.ext_iff, Prod.mk.injEq] at h ⊢
      omega
    · intro n
      have h := (vertical f ⟨0, n + 1⟩).2
      have k := (vertical f ⟨0, n⟩).1
      simp only [V, add_assoc, show (1 : ℤ) + 2 = 3 by decide] at h k
      rw [k] at h
      simp only [g, X.ext_iff, Prod.mk.injEq] at h ⊢
      omega
  exact Prod.mk.inj ((hc x.i x.j).trans (hc y.i y.j).symm)

private theorem cont {a b : ℤ} : Continuous (fun x : X ↦ X.mk (x.i + a) (x.j + b)) := by
  refine continuous_def.mpr fun _ hu ↦ Topology.IsUpperSet.isOpen_iff_isUpperSet.mpr
    ((Topology.IsUpperSet.isOpen_iff_isUpperSet.mp hu).preimage ?_)
  intro x y h
  simp only [le_def] at h ⊢
  omega

private def shift (a b : ℤ) : X ≃ₜ X where
  toFun x := ⟨x.i + a, x.j + b⟩
  invFun x := ⟨x.i + -a, x.j + -b⟩
  left_inv x := by simp
  right_inv x := by simp
  continuous_toFun := cont
  continuous_invFun := cont

/-- Each ordered pair of points specifies exactly one translation. -/
theorem unique : UniquelyHomogeneousSpace X where
  out x y := by
    refine ⟨shift (y.i - x.i) (y.j - x.j), ?_, fun f hf ↦ Homeomorph.ext fun z ↦ ?_⟩
    · change X.mk _ _ = y
      rw [X.ext_iff]
      dsimp
      omega
    · have h := translation f z x
      rw [hf] at h
      change f z = X.mk _ _
      rw [X.ext_iff]
      dsimp
      omega

/-- Coordinate translations commute. -/
theorem abelian : AbelianHomeomorphismGroup X where
  out f g := by
    apply Homeomorph.ext
    intro x
    have := translation f (g x) x
    have := translation g (f x) x
    change g (f x) = f (g x)
    rw [X.ext_iff]
    omega

/-- The specialization order is antisymmetric. -/
theorem t0Space : T0Space X :=
  (t0Space_iff_inseparable _).2 fun _ _ h ↦
    le_antisymm (Topology.IsUpperSet.specializes_iff_le.mp h.symm.specializes)
      (Topology.IsUpperSet.specializes_iff_le.mp h.specializes)

/-- Strictly comparable points witness the failure of T₁. -/
theorem not_t1 : ¬ T1Space X := by
  intro h
  have hs : (X.mk 1 0) ⤳ (X.mk 0 0) :=
    Topology.IsUpperSet.specializes_iff_le.mpr (by simp [le_def])
  exact (by simp : X.mk 1 0 ≠ X.mk 0 0) (specializes_iff_eq.mp hs)

open CofiniteRefinement

private theorem separates : SeparatesInfinitely X := by
  intro x y h
  by_cases hi : x.i ≤ y.i
  · let f := fun n : ℕ ↦ X.mk (y.i + n) y.j
    have hinj : Function.Injective f := by
      intro n m he
      simpa [f] using congrArg X.i he
    refine (infinite_range_of_injective hinj).mono ?_
    rintro _ ⟨n, rfl⟩
    simp only [Set.mem_sdiff, mem_Ici, le_def, f, true_or, and_true] at *
    omega
  · let f := fun n : ℕ ↦ X.mk y.i (y.j + 2 + n)
    have hinj : Function.Injective f := by
      intro n m he
      simpa [f] using congrArg X.j he
    refine (infinite_range_of_injective hinj).mono ?_
    rintro _ ⟨n, rfl⟩
    simp only [Set.mem_sdiff, mem_Ici, le_def, f]
    omega

/-- The refined grid has the same commuting translations. -/
theorem refined_abelian : AbelianHomeomorphismGroup (CofiniteRefinement X) := by
  have := abelian
  exact CofiniteRefinement.abelian separates

/-- Horizontal translations by natural numbers witness discontinuity of inversion. -/
theorem refined_not_cog : ¬ CompactOpenHomeoGroup (CofiniteRefinement X) := by
  apply CofiniteRefinement.not_compactOpen (fun n ↦ shift n 0)
  · intro n x
    change x ≤ X.mk _ _
    simp [le_def]
  intro x z
  filter_upwards [eventually_ge_atTop (z.i - x.i + 1).toNat] with n hn
  change ¬ X.mk _ _ ≤ z
  simp only [le_def]
  omega

/-- Every nonempty open set in the refinement contains a final diagonal segment. -/
private theorem diagonal {U : Set (CofiniteRefinement X)} (hu : IsOpen U) (x) (hx : x ∈ U) :
    ∀ᶠ n : ℤ in atTop, mk (X.mk n n) ∈ U := by
  obtain ⟨V, F, hv, hf, h, hs⟩ := isOpen_iff.mp hu x hx
  obtain ⟨b, hb⟩ := (hf.image X.i).bddAbove
  filter_upwards [eventually_ge_atTop (b + 1), eventually_ge_atTop x.val.i,
    eventually_ge_atTop (x.val.j + 2)] with n hn hi hj
  refine hs ⟨Topology.IsUpperSet.isOpen_iff_isUpperSet.mp hv ?_ h.1, ?_⟩
  · exact ⟨hi, Or.inr hj⟩
  · intro he
    have hnb : n ≤ b := hb (mem_image_of_mem X.i he)
    omega

/-- Two nonempty opens meet along the diagonal after refinement. -/
theorem refined_hyperconnected : PreirreducibleSpace (CofiniteRefinement X) where
  isPreirreducible_univ := by
    rintro U V hu hv ⟨x, -, hx⟩ ⟨y, -, hy⟩
    obtain ⟨n, hn, hn'⟩ := ((diagonal hu x hx).and (diagonal hv y hy)).exists
    exact ⟨_, trivial, hn, hn'⟩

/-- Two nonempty opens in the original grid meet along the same diagonal. -/
theorem hyperconnected : PreirreducibleSpace X where
  isPreirreducible_univ := by
    rintro U V hu hv ⟨x, -, hx⟩ ⟨y, -, hy⟩
    obtain ⟨n, hn, hn'⟩ := ((diagonal (hu.preimage continuous_val) (mk x) hx).and
      (diagonal (hv.preimage continuous_val) (mk y) hy)).exists
    exact ⟨X.mk n n, trivial, hn, hn'⟩

end TopologyByExample.Spaces.GapGrid
