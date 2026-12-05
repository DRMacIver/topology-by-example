import Engelking.Glossary.Ch1
open Set Topology
namespace Engelking

universe u

/-- Engelking 1.5.3. A Hausdorff space has cardinality at most `2` raised to the power `2` raised
to its density `d(X)`. -/
theorem card_le_two_pow_two_pow_density_of_t2Space (X : Type u) [TopologicalSpace X] [T2Space X] :
    Cardinal.mk X ≤ (2 : Cardinal.{u}) ^ ((2 : Cardinal.{u}) ^ density X) := by
  obtain ⟨A, hAd, hAc⟩ := exists_dense_mk_eq_density (X := X)
  -- To a point `x` assign the family of traces `U ∩ A` of its neighbourhoods.
  let φ : X → Set (Set A) := fun x => (fun U : Set X => (Subtype.val ⁻¹' U : Set A)) '' {U | U ∈ 𝓝 x}
  have hφ : Function.Injective φ := by
    intro x y hxy
    by_contra hne
    obtain ⟨U, V, hU, hV, hxU, hyV, hUV⟩ := t2_separation hne
    have h1 : (Subtype.val ⁻¹' U : Set A) ∈ φ x := ⟨U, hU.mem_nhds hxU, rfl⟩
    rw [hxy] at h1
    obtain ⟨V', hV', heq⟩ := h1
    -- A dense set meets the neighbourhood `V ∩ V'` of `y`; that point is in `V'`, hence in `U`.
    obtain ⟨a, haA, haW⟩ := hAd.inter_nhds_nonempty (Filter.inter_mem (hV.mem_nhds hyV) hV')
    have heq' : (Subtype.val ⁻¹' V' : Set A) = Subtype.val ⁻¹' U := heq
    have haU : a ∈ U := by
      have h3 : (⟨a, haA⟩ : A) ∈ (Subtype.val ⁻¹' U : Set A) := by
        rw [← heq']
        exact haW.2
      exact h3
    exact Set.disjoint_left.1 hUV haU haW.1
  calc Cardinal.mk X ≤ Cardinal.mk (Set (Set A)) := Cardinal.mk_le_of_injective hφ
    _ = (2 : Cardinal.{u}) ^ ((2 : Cardinal.{u}) ^ density X) := by
      simp only [Cardinal.mk_set, hAc]

/-- Engelking 1.5.3. A Hausdorff space has cardinality at most its density `d(X)` raised to the
power of its character `χ(X)`. -/
theorem card_le_density_pow_character_of_t2Space (X : Type u) [TopologicalSpace X] [T2Space X] :
    Cardinal.mk X ≤ density X ^ character X := by
  obtain ⟨A, hAd, hAc⟩ := exists_dense_mk_eq_density (X := X)
  rcases isEmpty_or_nonempty X with hX | hX
  · rw [Cardinal.mk_eq_zero X]
    exact zero_le
  obtain ⟨x0⟩ := hX
  -- Choose for every point a base of size at most `χ(X)`.
  have hB : ∀ x : X, ∃ B : Set (Set X), IsBaseAt x B ∧ Cardinal.mk B ≤ character X :=
    fun x => charAt_le_iff.1 (charAt_le_character x)
  choose B hBb hBc using hB
  -- The character is at least `1`, since a base at `x0` is nonempty (use `univ`).
  have hκ1 : 1 ≤ character X := by
    obtain ⟨U, hU, -⟩ := (hBb x0).2 univ ⟨isOpen_univ, mem_univ x0⟩
    calc (1 : Cardinal.{u}) = Cardinal.mk ({U} : Set (Set X)) := (Cardinal.mk_singleton U).symm
      _ ≤ Cardinal.mk (B x0) := Cardinal.mk_le_mk_of_subset (singleton_subset_iff.2 hU)
      _ ≤ character X := hBc x0
  -- Either `A = X`, or both `d(X)` and `χ(X)` are infinite.
  have hcase : A = univ ∨ (Cardinal.aleph0 ≤ density X ∧ Cardinal.aleph0 ≤ character X) := by
    by_cases hd : density X < Cardinal.aleph0
    · left
      have hAfin : A.Finite := Cardinal.lt_aleph0_iff_set_finite.1 (by rw [hAc]; exact hd)
      exact (hAfin.isClosed.closure_eq).symm.trans hAd.closure_eq
    by_cases hκ : character X < Cardinal.aleph0
    · left
      -- Finite character: every point has a finite base, so `{x}` is a neighbourhood of `x`.
      have hx : ∀ x : X, x ∈ A := by
        intro x
        have hfin : (B x).Finite := Cardinal.lt_aleph0_iff_set_finite.1 ((hBc x).trans_lt hκ)
        have hW : (⋂ U ∈ B x, U) ∈ 𝓝 x :=
          (Filter.biInter_mem hfin).2 fun U hU => ((hBb x).1 U hU).mem_nhds
        have hsub : (⋂ U ∈ B x, U) ⊆ {x} := by
          intro z hz
          by_contra hzx
          have hxz : x ∈ ({z}ᶜ : Set X) := fun h => hzx (mem_singleton_iff.2 (Eq.symm h))
          obtain ⟨U, hU, -, hUsub⟩ := (hBb x).2 {z}ᶜ ⟨isOpen_compl_singleton, hxz⟩
          exact hUsub (mem_iInter₂.1 hz U hU) rfl
        have hxs : ({x} : Set X) ∈ 𝓝 x := Filter.mem_of_superset hW hsub
        obtain ⟨z, hzA, hzx⟩ := hAd.inter_nhds_nonempty hxs
        rw [mem_singleton_iff.1 hzx] at hzA
        exact hzA
      exact eq_univ_of_forall hx
    · right
      exact ⟨not_lt.1 hd, not_lt.1 hκ⟩
  rcases hcase with hAu | ⟨hd, hκ⟩
  · -- Here `X = A`, so `|X| = d(X) ≤ d(X)^χ(X)`.
    have hXd : Cardinal.mk X ≤ density X := by
      rw [← hAc, hAu]
      exact Cardinal.mk_univ.ge
    exact hXd.trans (Cardinal.self_le_power _ hκ1)
  · -- Main case: both cardinals infinite.
    -- Choose, for each `x`, a point of `U ∩ A` for every `U` in the base at `x`.
    have hpX : ∀ x : X, ∀ U ∈ B x, ∃ z : X, z ∈ U ∩ A := fun x U hU =>
      by
      obtain ⟨z, hzA, hzU⟩ := hAd.inter_nhds_nonempty ((hBb x).1 U hU).mem_nhds
      exact ⟨z, hzU, hzA⟩
    choose! p hp using hpX
    -- The chosen points at `x`, and the traces of the base members on them.
    let G : X → Set X := fun x => p x '' B x
    let S : X → Set X → Set A := fun x U => Subtype.val ⁻¹' (U ∩ G x)
    have hGc : ∀ x, Cardinal.mk (G x) ≤ character X := fun x =>
      Cardinal.mk_image_le.trans (hBc x)
    have hSc : ∀ x U, Cardinal.mk (S x U) ≤ character X := fun x U =>
      (Cardinal.mk_preimage_of_injective _ _ Subtype.val_injective).trans
        ((Cardinal.mk_le_mk_of_subset inter_subset_right).trans (hGc x))
    -- The family of sets of cardinality at most `χ(X)` in `A`.
    let T : Set (Set A) := {S' | Cardinal.mk S' ≤ character X}
    let F : X → Set T := fun x => (fun U : Set X => (⟨S x U, hSc x U⟩ : T)) '' B x
    let Fam : Set (Set T) := {F' | Cardinal.mk F' ≤ character X}
    have hFc : ∀ x, Cardinal.mk (F x) ≤ character X := fun x => Cardinal.mk_image_le.trans (hBc x)
    have hinj : Function.Injective (fun x => (⟨F x, hFc x⟩ : Fam)) := by
      intro x y hxy
      have hF : F x = F y := congrArg Subtype.val hxy
      by_contra hne
      obtain ⟨U0, V0, hU0, hV0, hxU0, hyV0, hdisj⟩ := t2_separation hne
      obtain ⟨U, hUB, -, hUU0⟩ := (hBb x).2 U0 ⟨hU0, hxU0⟩
      have hmem : (⟨S x U, hSc x U⟩ : T) ∈ F x := ⟨U, hUB, rfl⟩
      rw [hF] at hmem
      obtain ⟨V, hVB, hV_eq⟩ := hmem
      have hSeq : S y V = S x U := congrArg Subtype.val hV_eq
      have hIV : IsNbhd y (V ∩ V0) :=
        ⟨((hBb y).1 V hVB).1.inter hV0, ⟨((hBb y).1 V hVB).2, hyV0⟩⟩
      obtain ⟨W, hWB, hyW, hWsub⟩ := (hBb y).2 (V ∩ V0) hIV
      obtain ⟨hzW, hzA⟩ := hp y W hWB
      -- The chosen point `p y W` lies in `W ⊆ V ∩ V0` and in `G y`.
      have hzV : p y W ∈ V := (hWsub hzW).1
      have hzV0 : p y W ∈ V0 := (hWsub hzW).2
      have hmemS : (⟨p y W, hzA⟩ : A) ∈ S y V := ⟨hzV, ⟨W, hWB, rfl⟩⟩
      rw [hSeq] at hmemS
      exact Set.disjoint_left.1 hdisj (hUU0 hmemS.1) hzV0
    have hg : Cardinal.mk X ≤ Cardinal.mk Fam :=
      Cardinal.mk_le_of_injective hinj
    have hT : Cardinal.mk T ≤ density X ^ character X := by
      have h := Cardinal.mk_bounded_set_le A (character X)
      rw [hAc, max_eq_left hd] at h
      exact h
    have hTd : max (Cardinal.mk T) Cardinal.aleph0 ≤ density X ^ character X :=
      max_le hT (hd.trans (Cardinal.self_le_power _ hκ1))
    calc Cardinal.mk X ≤ Cardinal.mk Fam := hg
      _ ≤ max (Cardinal.mk T) Cardinal.aleph0 ^ character X := Cardinal.mk_bounded_set_le T _
      _ ≤ (density X ^ character X) ^ character X := Cardinal.power_le_power_right hTd
      _ = density X ^ character X := by
        rw [← Cardinal.power_mul, Cardinal.mul_eq_self hκ]

end Engelking
