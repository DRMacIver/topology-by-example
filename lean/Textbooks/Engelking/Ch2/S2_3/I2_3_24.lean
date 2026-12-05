import Engelking.Glossary.Ch2

open Set Topology

namespace Engelking

universe u

/-- Engelking 2.3.24. For an infinite cardinal `m` (`ℵ₀ ≤ m`) and any point `x` of the Cantor
cube `D^m`, the character of `x` in `D^m` equals `m`. -/
theorem charAt_cantorCube_eq_of_aleph0_le (m : Cardinal.{u}) (hm : Cardinal.aleph0 ≤ m)
    (x : CantorCube m) :
    charAt x = m := by
  classical
  have : Infinite m.out := Cardinal.infinite_iff.2 (by rw [Cardinal.mk_out]; exact hm)
  have hcard : Cardinal.mk m.out = m := Cardinal.mk_out m
  -- Every neighbourhood of `x` contains a "cylinder" fixing the coordinates in some finite set.
  have key : ∀ V : Set (CantorCube m), IsNbhd x V →
      ∃ F : Finset m.out, ∀ y : CantorCube m, (∀ s ∈ F, y s = x s) → y ∈ V := by
    intro V hV
    obtain ⟨I', u, hu, hsub⟩ := (isOpen_pi_iff.1 hV.1) x hV.2
    refine ⟨I', fun y hy => hsub ?_⟩
    rw [Set.mem_pi]
    intro i hi
    rw [hy i (Finset.mem_coe.1 hi)]
    exact (hu i (Finset.mem_coe.1 hi)).2
  -- The cylinders are open, since the coordinate maps are continuous and `D` is discrete.
  have cylOpen : ∀ F : Finset m.out,
      IsOpen {y : CantorCube m | ∀ s ∈ F, y s = x s} := by
    intro F
    have h : {y : CantorCube m | ∀ s ∈ F, y s = x s} =
        ⋂ s ∈ F, (fun y : CantorCube m => y s) ⁻¹' {x s} := by
      ext y
      simp
    rw [h]
    exact isOpen_biInter_finset fun s _ =>
      IsOpen.preimage (continuous_apply s) (isOpen_discrete _)
  -- Upper bound: the cylinders at `x`, indexed by finite sets, form a base of size `m`.
  have upper : charAt x ≤ m := by
    rw [charAt_le_iff]
    refine ⟨Set.range (fun F : Finset m.out => {y : CantorCube m | ∀ s ∈ F, y s = x s}),
      ⟨?_, ?_⟩, ?_⟩
    · rintro _ ⟨F, rfl⟩
      exact ⟨cylOpen F, fun s _ => rfl⟩
    · intro V hV
      obtain ⟨F, hF⟩ := key V hV
      exact ⟨_, ⟨F, rfl⟩, fun s _ => rfl, hF⟩
    · calc Cardinal.mk (Set.range (fun F : Finset m.out =>
              {y : CantorCube m | ∀ s ∈ F, y s = x s}))
          ≤ Cardinal.mk (Finset m.out) := Cardinal.mk_range_le
        _ = m := by rw [Cardinal.mk_finset_of_infinite, hcard]
  -- Lower bound: no base at `x` of cardinality `< m` exists.
  have lower : ∀ B : Set (Set (CantorCube m)), IsBaseAt x B → m ≤ Cardinal.mk B := by
    intro B hB
    by_contra hlt
    have hlt : Cardinal.mk B < m := not_le.1 hlt
    have hS : ∀ U ∈ B, ∃ F : Finset m.out, ∀ y : CantorCube m,
        (∀ s ∈ F, y s = x s) → y ∈ U :=
      fun U hU => key U (hB.1 U hU)
    choose! S hS using hS
    -- Some coordinate `s0` is not used by any of the chosen finite sets.
    have hTs : ∃ s0 : m.out, s0 ∉ ⋃ U ∈ B, (S U : Set m.out) := by
      rcases B.finite_or_infinite with hBf | hBi
      · have hfin : (⋃ U ∈ B, (S U : Set m.out)).Finite :=
          hBf.biUnion fun U _ => (S U).finite_toSet
        by_contra h
        have h' : ∀ s, s ∈ ⋃ U ∈ B, (S U : Set m.out) := fun s => by
          by_contra hs
          exact h ⟨s, hs⟩
        exact Set.infinite_univ (hfin.subset fun s _ => h' s)
      · have : Infinite B := hBi.to_subtype
        have hBle : Cardinal.aleph0 ≤ Cardinal.mk B := Cardinal.infinite_iff.1 inferInstance
        have hfin_bound : ∀ U : B, Cardinal.mk ((S U.1 : Set m.out)) ≤ Cardinal.aleph0 :=
          fun U => Cardinal.mk_le_aleph0_iff.2 (S U.1).finite_toSet.countable
        have hsup : (⨆ U : B, Cardinal.mk ((S U.1 : Set m.out))) ≤ Cardinal.aleph0 :=
          ciSup_le' hfin_bound
        have hprod : Cardinal.mk B * (⨆ U : B, Cardinal.mk ((S U.1 : Set m.out)))
            ≤ Cardinal.mk B * Cardinal.aleph0 := by
          gcongr
        have hT : Cardinal.mk (⋃ U ∈ B, (S U : Set m.out)) ≤ Cardinal.mk B :=
          (Cardinal.mk_biUnion_le _ _).trans
            (hprod.trans (Cardinal.mul_eq_left hBle hBle Cardinal.aleph0_ne_zero).le)
        by_contra h
        have h' : ∀ s, s ∈ ⋃ U ∈ B, (S U : Set m.out) := fun s => by
          by_contra hs
          exact h ⟨s, hs⟩
        have hTu : (⋃ U ∈ B, (S U : Set m.out)) = Set.univ := Set.eq_univ_of_forall h'
        have hTm : Cardinal.mk (⋃ U ∈ B, (S U : Set m.out)) = m := by
          rw [hTu, Cardinal.mk_univ, hcard]
        rw [hTm] at hT
        exact absurd hT (not_le.2 hlt)
    obtain ⟨s0, hs0⟩ := hTs
    -- The neighbourhood `{y | y s0 = x s0}` contains no member of `B`.
    have hV : IsNbhd x ((fun y : CantorCube m => y s0) ⁻¹' {x s0}) :=
      ⟨IsOpen.preimage (continuous_apply s0) (isOpen_discrete _), rfl⟩
    obtain ⟨U, hU, -, hUV⟩ := hB.2 _ hV
    -- The point of `D` other than `x s0`, and the fact that it differs from `x s0`.
    let flip : TwoPoint → TwoPoint := fun b => !(b : Bool)
    have hflip : ∀ b : TwoPoint, flip b ≠ b := fun b => Bool.not_ne_self (b : Bool)
    have hyU : Function.update x s0 (flip (x s0)) ∈ U := by
      apply hS U hU
      intro s hs
      have hne : s ≠ s0 := by
        rintro rfl
        exact hs0 (Set.mem_biUnion hU (Finset.mem_coe.2 hs))
      exact Function.update_of_ne hne _ _
    have h2 : Function.update x s0 (flip (x s0)) s0 = x s0 := hUV hyU
    rw [Function.update_self] at h2
    exact hflip _ h2
  obtain ⟨B, hB, hBeq⟩ := exists_isBaseAt_mk_eq_charAt x
  exact le_antisymm upper (hBeq ▸ lower B hB)

end Engelking
