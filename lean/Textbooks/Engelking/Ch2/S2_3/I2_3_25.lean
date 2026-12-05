import Engelking.Glossary.Ch2
import Engelking.Ch2.S2_3.I2_3_24

open Set Topology

namespace Engelking

universe u

/-- Engelking 2.3.25. For an infinite cardinal `m`, every point `x` of the Tychonoff cube `I^m`
has character `χ(x, I^m) = m`. -/
theorem charAt_tychonoffCube (m : Cardinal.{u}) (hm : Cardinal.aleph0 ≤ m)
    (x : TychonoffCube m) :
    charAt x = m := by
  classical
  have : Infinite m.out := Cardinal.infinite_iff.2 (by rw [Cardinal.mk_out]; exact hm)
  have hcard : Cardinal.mk m.out = m := Cardinal.mk_out m
  -- Each coordinate has a countable family of open neighbourhoods of `x s` that is a base at
  -- `x s`, with the whole interval as the first member (so that unused coordinates are free).
  have hN : ∀ s : m.out, ∃ N : ℕ → Set unitInterval, (∀ n, IsNbhd (x s) (N n)) ∧ N 0 = univ ∧
      ∀ V ∈ 𝓝 (x s), ∃ n, N n ⊆ V := by
    intro s
    obtain ⟨f, hf⟩ := (𝓝 (x s)).exists_antitone_basis
    refine ⟨fun n => if n = 0 then univ else interior (f (n - 1)), ?_, by simp, ?_⟩
    · intro n
      dsimp only
      split_ifs with hn
      · exact ⟨isOpen_univ, mem_univ _⟩
      · exact ⟨isOpen_interior,
          mem_interior_iff_mem_nhds.2 (hf.1.mem_of_mem (i := n - 1) trivial)⟩
    · intro V hV
      obtain ⟨k, -, hk⟩ := hf.1.mem_iff.1 hV
      refine ⟨k + 1, ?_⟩
      dsimp only
      simp only [Nat.add_one_ne_zero, ite_false, Nat.add_sub_cancel]
      exact interior_subset.trans hk
  choose N hNnb hNzero hNcov using hN
  -- Upper bound: cylinders over finitely supported exponents form a base of size `m`.
  have upper : charAt x ≤ m := by
    have hcardB : Cardinal.mk (Set.range (fun g : m.out →₀ ℕ =>
        Set.pi (g.support : Set m.out) (fun s => N s (g s)))) ≤ m := by
      calc _ ≤ Cardinal.mk (m.out →₀ ℕ) := Cardinal.mk_range_le
        _ = m := by rw [Cardinal.mk_finsupp_nat, hcard, max_eq_left hm]
    refine charAt_le_iff.2 ⟨_, ⟨?_, ?_⟩, hcardB⟩
    · rintro _ ⟨g, rfl⟩
      exact ⟨isOpen_set_pi g.support.finite_toSet (fun s _ => (hNnb s (g s)).1),
        Set.mem_pi.2 fun s _ => (hNnb s (g s)).2⟩
    · intro V hV
      have hVn : V ∈ 𝓝 x := hV.mem_nhds
      rw [nhds_pi, Filter.mem_pi'] at hVn
      obtain ⟨I', t, ht, hsub⟩ := hVn
      choose n hn using fun s => hNcov s (t s) (ht s)
      let g : m.out →₀ ℕ := Finsupp.onFinset I' (fun s => if s ∈ I' then n s else 0)
        (by
          intro s hs
          by_contra h
          exact hs (by simp [h]))
      have hgs : ∀ s ∈ I', g s = n s := fun s hs => by
        simp [g, Finsupp.onFinset_apply, hs]
      have hcover : ∀ y ∈ Set.pi (g.support : Set m.out) (fun s => N s (g s)),
          ∀ s, y s ∈ N s (g s) := by
        intro y hy s
        by_cases hs : s ∈ g.support
        · exact Set.mem_pi.1 hy s (Finset.mem_coe.2 hs)
        · rw [Finsupp.notMem_support_iff.1 hs, hNzero s]
          exact mem_univ _
      refine ⟨Set.pi (g.support : Set m.out) (fun s => N s (g s)), ⟨g, rfl⟩,
        Set.mem_pi.2 fun s _ => (hNnb s (g s)).2, ?_⟩
      intro y hy
      refine hsub (Set.mem_pi.2 fun s hs => ?_)
      have h1 := hcover y hy s
      rw [hgs s (Finset.mem_coe.1 hs)] at h1
      exact hn s h1
  -- Lower bound: no base at `x` of cardinality `< m` exists.
  have lower : ∀ B : Set (Set (TychonoffCube m)), IsBaseAt x B → m ≤ Cardinal.mk B := by
    intro B hB
    by_contra hlt
    have hlt : Cardinal.mk B < m := not_le.1 hlt
    have hS : ∀ U ∈ B, ∃ (F : Finset m.out) (T : m.out → Set unitInterval),
        (∀ i, T i ∈ 𝓝 (x i)) ∧ Set.pi (F : Set m.out) T ⊆ U := by
      intro U hU
      have hUn : U ∈ 𝓝 x := (hB.1 U hU).mem_nhds
      rw [nhds_pi, Filter.mem_pi'] at hUn
      exact hUn
    choose! S T hTn hsub using hS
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
    -- A point `t0 ≠ x s0` of `I`; the neighbourhood `{y | y s0 ≠ t0}` of `x` misses `y`.
    obtain ⟨t0, ht0⟩ := exists_ne (x s0)
    have hV : IsNbhd x ((fun y : TychonoffCube m => y s0) ⁻¹' {t | t ≠ t0}) :=
      ⟨(isOpen_ne : IsOpen {t : unitInterval | t ≠ t0}).preimage (continuous_apply s0),
        ht0.symm⟩
    obtain ⟨U, hU, -, hUV⟩ := hB.2 _ hV
    -- The point `x` with coordinate `s0` changed to `t0` lies in every member of `B`.
    have hyU : Function.update x s0 t0 ∈ U := by
      refine hsub U hU ?_
      rw [Set.mem_pi]
      intro s hs
      have hne : s ≠ s0 := by
        rintro rfl
        exact hs0 (Set.mem_biUnion hU (Finset.mem_coe.2 hs))
      rw [Function.update_of_ne hne]
      exact mem_of_mem_nhds (hTn U hU s)
    have h3 : Function.update x s0 t0 s0 ≠ t0 := hUV hyU
    exact h3 (by simp)
  obtain ⟨B, hB, hBeq⟩ := exists_isBaseAt_mk_eq_charAt x
  exact le_antisymm upper (hBeq ▸ lower B hB)

end Engelking
