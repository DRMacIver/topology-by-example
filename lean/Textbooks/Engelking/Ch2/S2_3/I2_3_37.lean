import Engelking.Glossary.Ch2
import Engelking.Ch2.S2_3.I2_3_16
import Engelking.Ch2.S2_3.I2_3_24

open Set Topology

namespace Engelking

universe u

/-- A neighbourhood `U` of `x` in a subspace `Y` of a product of two-point spaces contains a
"cylinder" at `x`: the points agreeing with `x` on some finite set of coordinates. -/
private theorem cylinder_of_isNbhd {ι : Type u} {Y : Set (ι → TwoPoint)} (x : Y) (U : Set Y)
    (hU : IsNbhd x U) :
    ∃ F : Finset ι, ∀ y : Y, (∀ s ∈ F, (y : ι → TwoPoint) s = (x : ι → TwoPoint) s) → y ∈ U := by
  obtain ⟨hUo, hxU⟩ := hU
  obtain ⟨W, hW, hWU⟩ := isOpen_induced_iff.1 hUo
  have hx : (x : ι → TwoPoint) ∈ W := by
    rw [← hWU] at hxU
    exact hxU
  obtain ⟨I, v, hv, hsub⟩ := isOpen_pi_iff.1 hW _ hx
  refine ⟨I, fun y hy => ?_⟩
  rw [← hWU]
  apply hsub
  intro a ha
  rw [hy a (Finset.mem_coe.1 ha)]
  exact (hv a (Finset.mem_coe.1 ha)).2

/-- The set of points that agree with `x0` on the finite set `F` and differ from it at `s0`
is open in the Cantor cube. -/
private theorem isOpen_cyl_ne {ι : Type u} (F : Finset ι) (x0 : ι → TwoPoint) (s0 : ι) :
    IsOpen {y : ι → TwoPoint | (∀ s ∈ F, y s = x0 s) ∧ y s0 ≠ x0 s0} := by
  have h1 : IsOpen {y : ι → TwoPoint | ∀ s ∈ F, y s = x0 s} := by
    have h : {y : ι → TwoPoint | ∀ s ∈ F, y s = x0 s} =
        ⋂ s ∈ F, (fun y : ι → TwoPoint => y s) ⁻¹' {x0 s} := by
      ext y
      simp
    rw [h]
    exact isOpen_biInter_finset fun s _ =>
      IsOpen.preimage (continuous_apply s) (isOpen_discrete _)
  have h2 : IsOpen ((fun y : ι → TwoPoint => y s0) ⁻¹' {x0 s0}ᶜ) :=
    IsOpen.preimage (continuous_apply s0) (isOpen_discrete _)
  exact h1.inter h2

/-- Any two-point space has a point different from a given one. -/
private theorem twoPoint_exists_ne (a : TwoPoint) : ∃ t : TwoPoint, t ≠ a := by
  by_cases h : a = (true : TwoPoint)
  · exact ⟨false, fun h' => Bool.false_ne_true (h'.trans h)⟩
  · exact ⟨true, fun h' => h h'.symm⟩

/-- Engelking 2.3.37. Let `X` be a countable dense subspace of the Cantor cube `D^𝔠`, the
product of `𝔠` copies of the two-point discrete space. Then every point of `X` has character
greater than `ℵ₀` in `X`, so `X` is not first-countable at any of its points. -/
theorem aleph0_lt_charAt_of_countable_dense_subset_cantorCube
    (X : Set (CantorCube.{u} Cardinal.continuum.{u}))
    (hX : X.Countable) (hdense : Dense X) :
    ∀ x : X, Cardinal.aleph0 < charAt x := by
  have _hXcount : X.Countable := hX
  intro x
  by_contra hle
  rw [not_lt] at hle
  obtain ⟨B, hB, hcard⟩ := charAt_le_iff.1 hle
  have hBc : B.Countable := Set.countable_coe_iff.1 (Cardinal.mk_le_aleph0_iff.1 hcard)
  -- every member of the base contains a cylinder at `x`
  have hF : ∀ U ∈ B, ∃ F : Finset (Cardinal.continuum.{u}).out, ∀ y : X,
      (∀ s ∈ F, (y : CantorCube.{u} Cardinal.continuum.{u}) s =
        (x : CantorCube.{u} Cardinal.continuum.{u}) s) → y ∈ U :=
    fun U hU => cylinder_of_isNbhd x U (hB.1 U hU)
  choose! F hF using hF
  -- the coordinates used by the cylinders form a countable set, so some coordinate is free
  have hunc : ¬ Countable (Cardinal.continuum.{u}).out := by
    intro h
    have h1 : Cardinal.mk (Cardinal.continuum.{u}).out ≤ Cardinal.aleph0 :=
      Cardinal.mk_le_aleph0
    rw [Cardinal.mk_out] at h1
    exact absurd h1 (not_le.2 Cardinal.aleph0_lt_continuum)
  have hcount : (⋃ U ∈ B, (F U : Set (Cardinal.continuum.{u}).out)).Countable :=
    hBc.biUnion fun U _ => (F U).finite_toSet.countable
  obtain ⟨s0, hs0⟩ : (⋃ U ∈ B, (F U : Set (Cardinal.continuum.{u}).out))ᶜ.Nonempty := by
    rw [Set.nonempty_compl]
    intro h
    exact hunc (Set.countable_univ_iff.1 (h ▸ hcount))
  classical
  -- the neighbourhood `U0 = {y | y s0 = x s0}` of `x` in `X`
  have hU0 : IsNbhd x {y : X | (y : CantorCube.{u} Cardinal.continuum.{u}) s0 =
      (x : CantorCube.{u} Cardinal.continuum.{u}) s0} := by
    refine ⟨?_, rfl⟩
    have hc : IsOpen ((fun z : CantorCube.{u} Cardinal.continuum.{u} => z s0) ⁻¹'
        {(x : CantorCube.{u} Cardinal.continuum.{u}) s0}) :=
      IsOpen.preimage (continuous_apply s0) (isOpen_discrete _)
    exact isOpen_induced_iff.2 ⟨_, hc, rfl⟩
  obtain ⟨U, hUB, _, hUU0⟩ := hB.2 _ hU0
  obtain ⟨t, ht⟩ := twoPoint_exists_ne ((x : CantorCube.{u} Cardinal.continuum.{u}) s0)
  -- an open set of the cube: cylinder at `x` over `F U`, with coordinate `s0` changed
  have hsF : ∀ s ∈ F U, s ≠ s0 := fun s hs h =>
    hs0 (mem_biUnion hUB (Finset.mem_coe.2 (h ▸ hs)))
  have hAne : ({y : CantorCube.{u} Cardinal.continuum.{u} |
      (∀ s ∈ F U, y s = (x : CantorCube.{u} Cardinal.continuum.{u}) s) ∧
        y s0 ≠ (x : CantorCube.{u} Cardinal.continuum.{u}) s0}).Nonempty := by
    refine ⟨Function.update (x : CantorCube.{u} Cardinal.continuum.{u}) s0 t, ?_, ?_⟩
    · intro s hs
      rw [Function.update_of_ne (hsF s hs)]
    · rw [Function.update_self]
      exact ht
  obtain ⟨z, hzX, hzA⟩ := hdense.exists_mem_open (isOpen_cyl_ne (F U)
    (x : CantorCube.{u} Cardinal.continuum.{u}) s0) hAne
  have hzU : (⟨z, hzX⟩ : X) ∈ U := hF U hUB ⟨z, hzX⟩ (fun s hs => hzA.1 s hs)
  exact hzA.2 (hUU0 hzU)

/-- Engelking 2.3.37. There is a countable space, namely a countable dense subspace of the
Cantor cube `D^𝔠`, in which every point has character greater than `ℵ₀`. -/
theorem exists_countable_space_charAt_gt_aleph0 :
    ∃ X : Set (CantorCube.{u} Cardinal.continuum.{u}), X.Countable ∧ Dense X ∧
      ∀ x : X, Cardinal.aleph0 < charAt x := by
  -- The cube is separable: a product of at most `𝔠` separable spaces (2.3.16). The factors are
  -- placed in `Type u` via `ULift`, and the product is transported back by a homeomorphism.
  have hfac : ∀ _ : (Cardinal.continuum.{u}).out, Separable (ULift.{u} TwoPoint) := fun _ =>
    density_le_iff.2 ⟨univ, dense_univ, by
      have : Countable TwoPoint := inferInstanceAs (Countable Bool)
      exact Cardinal.mk_le_aleph0⟩
  have hcard : Cardinal.mk (Cardinal.continuum.{u}).out ≤ Cardinal.continuum.{u} :=
    (Cardinal.mk_out _).le
  have hsepP := separable_isMMultiplicative_continuum.{u} (Cardinal.continuum.{u}).out
    (fun _ => ULift.{u} TwoPoint) hcard hfac
  have hsp : TopologicalSpace.SeparableSpace ((s : (Cardinal.continuum.{u}).out) → ULift.{u} TwoPoint) :=
    separable_iff.1 hsepP
  let e : ((s : (Cardinal.continuum.{u}).out) → ULift.{u} TwoPoint) ≃ₜ
      CantorCube.{u} Cardinal.continuum.{u} :=
    Homeomorph.piCongrRight fun _ => Homeomorph.ulift
  have hsep : Separable (CantorCube.{u} Cardinal.continuum.{u}) :=
    separable_iff.2 (e.surjective.denseRange.separableSpace e.continuous)
  obtain ⟨A, hA, hmk⟩ := density_le_iff.1 hsep
  have hAc : A.Countable := Set.countable_coe_iff.1 (Cardinal.mk_le_aleph0_iff.1 hmk)
  exact ⟨A, hAc, hA,
    aleph0_lt_charAt_of_countable_dense_subset_cantorCube A hAc hA⟩

end Engelking
