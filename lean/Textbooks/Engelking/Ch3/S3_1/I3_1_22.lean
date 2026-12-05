import Engelking.Glossary.Ch3
import Engelking.Ch1.S1_4.I1_4_1
import Engelking.Ch2.S2_3.I2_3_13

open Set Topology

namespace Engelking

universe u

/-- A continuous injection cannot increase the weight: pulling back a base of the target along an
embedding gives a base of the source. -/
private theorem weight_le_of_isEmbedding_aux {X Y : Type u} [TopologicalSpace X]
    [TopologicalSpace Y] {f : X → Y} (hf : Topology.IsEmbedding f) : weight X ≤ weight Y := by
  obtain ⟨B, hB, hcard⟩ := exists_isBase_mk_eq_weight (X := Y)
  have hB' : IsBase ((fun U : Set Y => f ⁻¹' U) '' B) := by
    refine ⟨?_, ?_⟩
    · rintro _ ⟨U, hU, rfl⟩
      exact (hB.1 U hU).preimage hf.continuous
    · intro V hV hne
      obtain ⟨W, hW, rfl⟩ := (hf.isInducing.isOpen_iff).1 hV
      have hWne : W.Nonempty := by
        obtain ⟨x, hx⟩ := hne
        exact ⟨f x, hx⟩
      obtain ⟨A, hAB, hA⟩ := hB.2 W hW hWne
      refine ⟨(fun U : Set Y => f ⁻¹' U) '' A, ?_, ?_⟩
      · rintro _ ⟨U, hU, rfl⟩
        exact ⟨U, hAB hU, rfl⟩
      · rw [hA]
        ext x
        simp
  calc weight X ≤ Cardinal.mk ((fun U : Set Y => f ⁻¹' U) '' B) := weight_le_mk hB'
    _ ≤ Cardinal.mk B := Cardinal.mk_image_le
    _ = weight Y := hcard

/-- If `B` is a base of `X` and `f : X → Y` is a continuous surjection, then every neighbourhood
`K` of `y = f x` contains the image of a member of `B` that contains `x`; the image contains `y`. -/
private theorem exists_base_image_subset {X Y : Type u} [TopologicalSpace X]
    [TopologicalSpace Y] {B : Set (Set X)} (hB : IsBase B) {f : X → Y} (hf : Continuous f)
    (hsurj : Function.Surjective f) {y : Y} {K : Set Y} (hK : IsNbhd y K) :
    ∃ M ∈ B, y ∈ f '' M ∧ f '' M ⊆ K := by
  obtain ⟨x, rfl⟩ := hsurj y
  have hx : IsNbhd x (f ⁻¹' K) := ⟨hK.1.preimage hf, hK.2⟩
  obtain ⟨M, hM, hxM, hMK⟩ := (isBase_iff_forall_isNbhd.1 hB).2 x _ hx
  exact ⟨M, hM, ⟨x, hxM, rfl⟩, Set.image_subset_iff.2 hMK⟩

/-- In a compact Hausdorff space that is a continuous image of a space with base `B`, two distinct
points lie in images `f '' M`, `f '' N` (with `M, N ∈ B`) whose closures are disjoint. -/
private theorem exists_pair_of_ne {X Y : Type u} [TopologicalSpace X] [TopologicalSpace Y]
    [T2Space Y] [RegularSpace Y] {B : Set (Set X)} (hB : IsBase B) {f : X → Y}
    (hf : Continuous f) (hsurj : Function.Surjective f) {y z : Y} (hyz : y ≠ z) :
    ∃ M ∈ B, ∃ N ∈ B, y ∈ f '' M ∧ z ∈ f '' N ∧
      Disjoint (closure (f '' M)) (closure (f '' N)) := by
  obtain ⟨U, V, hU, hV, hyU, hzV, hUV⟩ := t2_separation hyz
  obtain ⟨K₁, hK₁, hK₁c, hK₁U⟩ := exists_mem_nhds_isClosed_subset (hU.mem_nhds hyU)
  obtain ⟨K₂, hK₂, hK₂c, hK₂V⟩ := exists_mem_nhds_isClosed_subset (hV.mem_nhds hzV)
  obtain ⟨M, hM, hyM, hMK⟩ := exists_base_image_subset hB hf hsurj
    (⟨isOpen_interior, mem_interior_iff_mem_nhds.2 hK₁⟩ : IsNbhd y (interior K₁))
  obtain ⟨N, hN, hzN, hNK⟩ := exists_base_image_subset hB hf hsurj
    (⟨isOpen_interior, mem_interior_iff_mem_nhds.2 hK₂⟩ : IsNbhd z (interior K₂))
  have hcM : closure (f '' M) ⊆ K₁ := closure_minimal (hMK.trans interior_subset) hK₁c
  have hcN : closure (f '' N) ⊆ K₂ := closure_minimal (hNK.trans interior_subset) hK₂c
  exact ⟨M, hM, N, hN, hyM, hzN, Disjoint.mono hcM hcN (Disjoint.mono hK₁U hK₂V hUV)⟩

/-- Finite base case: if `X` has a finite base, then so does the compact Hausdorff image `Y`
(of no larger weight). `Y` is finite and discrete, and each point of `Y` pulls back to a
nonempty open set of `X` containing a base member, giving an injection `Y → B`. -/
private theorem weight_le_mk_of_finite {X Y : Type u} [TopologicalSpace X] [TopologicalSpace Y]
    [T2Space Y] {B : Set (Set X)} (hB : IsBase B) {f : X → Y} (hf : Continuous f)
    (hsurj : Function.Surjective f) [Finite B] :
    weight Y ≤ Cardinal.mk B := by
  have hinj : Function.Injective (fun y : Y => ({M : B | y ∈ f '' (M : Set X)} : Set B)) := by
    intro y z hyz
    by_contra hne
    obtain ⟨M, hM, hyM, hMK⟩ := exists_base_image_subset hB hf hsurj
      (⟨isOpen_compl_singleton, Set.mem_compl_singleton_iff.2 hne⟩ : IsNbhd y {z}ᶜ)
    have hzM : z ∉ f '' M := fun h => Set.mem_compl_singleton_iff.1 (hMK h) rfl
    have h2 : ({M' : B | y ∈ f '' (M' : Set X)} : Set B) =
        {M' : B | z ∈ f '' (M' : Set X)} := hyz
    have h3 : y ∈ f '' M ↔ z ∈ f '' M := Set.ext_iff.1 h2 ⟨M, hM⟩
    exact hzM (h3.1 hyM)
  have : Finite Y := Finite.of_injective _ hinj
  have : DiscreteTopology Y := Finite.instDiscreteTopology
  have hloc : ∀ y : Y, ∃ M ∈ B, y ∈ f '' M ∧ f '' M ⊆ {y} := fun y =>
    exists_base_image_subset hB hf hsurj (⟨isOpen_discrete _, rfl⟩ : IsNbhd y {y})
  choose M hMB hyM hMsub using hloc
  have hinjM : Function.Injective (fun y : Y => (⟨M y, hMB y⟩ : B)) := by
    intro y z h
    have hMeq : M y = M z := congrArg Subtype.val h
    have hz : z ∈ f '' M y := by
      rw [hMeq]
      exact hyM z
    exact (Set.mem_singleton_iff.1 (hMsub y hz)).symm
  have hrange : {s : Set Y | ∃ x, s = {x}} = Set.range (singleton : Y → Set Y) :=
    Set.ext fun s => ⟨fun ⟨x, hx⟩ => ⟨x, hx.symm⟩, fun ⟨x, hx⟩ => ⟨x, hx.symm⟩⟩
  calc weight Y ≤ Cardinal.mk {s : Set Y | ∃ x, s = {x}} :=
        weight_le_mk (isBase_iff_isTopologicalBasis.2 (isTopologicalBasis_singletons Y))
    _ = Cardinal.mk (Set.range (singleton : Y → Set Y)) := by rw [hrange]
    _ ≤ Cardinal.mk Y := Cardinal.mk_range_le
    _ ≤ Cardinal.mk B := Cardinal.mk_le_of_injective hinjM

/-- Infinite base case: the compact Hausdorff image `Y` embeds into a product of at most
`m = |B|` copies of `ℝ`, where `m` is the (infinite) cardinality of the base `B` of `X`. The
coordinates are Urysohn functions attached to pairs of base members with disjoint closed images. -/
private theorem weight_le_mk_of_infinite {X Y : Type u} [TopologicalSpace X]
    [TopologicalSpace Y] [CompactSpace Y] [T2Space Y] {B : Set (Set X)} (hB : IsBase B)
    {f : X → Y} (hf : Continuous f) (hsurj : Function.Surjective f)
    (hinf : Cardinal.aleph0 ≤ Cardinal.mk B) :
    weight Y ≤ Cardinal.mk B := by
  -- the index set: pairs of members of `B` whose images have disjoint closures
  let S : Set (Set X × Set X) :=
    {p | p.1 ∈ B ∧ p.2 ∈ B ∧ Disjoint (closure (f '' p.1)) (closure (f '' p.2))}
  have hS : Cardinal.mk S ≤ Cardinal.mk B := by
    have h1 : Cardinal.mk S ≤ Cardinal.mk ↥(B ×ˢ B) :=
      Cardinal.mk_le_mk_of_subset (fun p hp => ⟨hp.1, hp.2.1⟩)
    have h2 : Cardinal.mk ↥(B ×ˢ B) = Cardinal.mk B * Cardinal.mk B := by
      rw [Cardinal.mk_congr (Equiv.Set.prod B B), Cardinal.mk_prod]
      simp only [Cardinal.lift_id]
    calc Cardinal.mk S ≤ Cardinal.mk ↥(B ×ˢ B) := h1
      _ = Cardinal.mk B * Cardinal.mk B := h2
      _ = Cardinal.mk B := Cardinal.mul_eq_self hinf
  have hdisj : ∀ p : S, Disjoint (closure (f '' p.1.1)) (closure (f '' p.1.2)) :=
    fun p => p.2.2.2
  -- Urysohn functions: `0` on the closure of the first image, `1` on the closure of the second
  choose g hg0 hg1 _ using fun p : S => exists_continuous_zero_one_of_isClosed
    (s := closure (f '' p.1.1)) (t := closure (f '' p.1.2)) isClosed_closure isClosed_closure
    (hdisj p)
  let G : Y → (↥S → ULift.{u} ℝ) := fun y p => ULift.up (g p y)
  have hGc : Continuous G := continuous_pi fun p => continuous_uliftUp.comp (g p).continuous
  have hGi : Function.Injective G := by
    intro y z h
    by_contra hne
    obtain ⟨M, hM, N, hN, hyM, hzN, hMN⟩ := exists_pair_of_ne hB hf hsurj hne
    let p : S := ⟨(M, N), hM, hN, hMN⟩
    have h2 : g p y = g p z := congrArg ULift.down (congrFun h p)
    have hy0 : g p y = 0 := hg0 p (subset_closure hyM)
    have hz1 : g p z = 1 := hg1 p (subset_closure hzN)
    rw [hy0, hz1] at h2
    exact zero_ne_one h2
  have hemb : Topology.IsEmbedding G := (hGc.isClosedEmbedding hGi).isEmbedding
  have hwU : weight (ULift.{u} ℝ) ≤ Cardinal.aleph0 := secondCountable_iff.2 inferInstance
  calc weight Y ≤ weight (↥S → ULift.{u} ℝ) := weight_le_of_isEmbedding_aux hemb
    _ ≤ Cardinal.mk B :=
      weight_pi_le_of_forall_weight_le (S := ↥S) (X := fun _ : ↥S => ULift.{u} ℝ) hinf
        (fun _ => hwU.trans hinf) hS

/-- Engelking 3.1.22. If a compact space `Y` is a continuous image of a space `X`, then the
weight of `Y` is at most the weight of `X`. Both spaces live in `Type u`, since `weight` takes
values in `Cardinal.{u}`. -/
theorem weight_le_weight_of_isCompactSpace_of_continuous_image {X Y : Type u}
    [TopologicalSpace X] [TopologicalSpace Y] (hY : IsCompactSpace Y)
    (himage : ∃ f : X → Y, Continuous f ∧ Function.Surjective f) :
    weight Y ≤ weight X := by
  obtain ⟨f, hf, hsurj⟩ := himage
  obtain ⟨hT2, hcs⟩ := hY
  obtain ⟨B, hB, hBcard⟩ := exists_isBase_mk_eq_weight (X := X)
  rw [← hBcard]
  rcases lt_or_ge (Cardinal.mk B) Cardinal.aleph0 with hfin | hinf
  · have : Finite B := Cardinal.lt_aleph0_iff_finite.1 hfin
    exact weight_le_mk_of_finite hB hf hsurj
  · exact weight_le_mk_of_infinite hB hf hsurj hinf

end Engelking
