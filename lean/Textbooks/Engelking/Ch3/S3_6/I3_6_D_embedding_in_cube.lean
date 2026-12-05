import Engelking.Glossary.Ch3
import Engelking.Ch2.S2_3.I2_3_23
import Engelking.Ch3.S3_6.I3_6_11
open Set Topology
namespace Engelking

universe u

/-- The finite case: when `m` is finite, `D(m)` is a finite discrete space, its Čech–Stone compactification
is the space itself (the image of `D(m)` is closed and dense), and a finite discrete space of `m` points
embeds into the cube of dimension `2^m`, which has more than `m` coordinates' worth of room. -/
private theorem isEmbeddableIn_cube_of_lt_aleph0 (m : Cardinal.{u}) (hm : m < Cardinal.aleph0)
    (hX : IsTychonoff (DiscreteSpace m)) :
    IsEmbeddableIn (betaCompactification (DiscreteSpace m) hX).Y (TychonoffCube (2 ^ m : Cardinal.{u})) := by
  classical
  have hfin : Finite (DiscreteSpace m) := by
    apply Cardinal.lt_aleph0_iff_finite.1
    rw [mk_discreteSpace]
    exact hm
  set K := betaCompactification (DiscreteSpace m) hX with hK
  -- the canonical map of `D(m)` into `βD(m)` is onto
  have hsurj : Function.Surjective K.c := by
    have hcl : IsClosed (Set.range K.c) := (isCompact_range K.isEmbedding.continuous).isClosed
    have hr : Set.range K.c = Set.univ := by
      rw [← hcl.closure_eq]
      exact K.dense.closure_range
    exact Set.range_eq_univ.1 hr
  have hfinY : Finite K.Y := Finite.of_surjective K.c hsurj
  have hdisc : DiscreteTopology K.Y := Finite.instDiscreteTopology
  -- an injection of the `m` points into the `2^m` coordinates
  have hle : Cardinal.mk (DiscreteSpace m) ≤ Cardinal.mk (2 ^ m : Cardinal.{u}).out := by
    rw [mk_discreteSpace, Cardinal.mk_out]
    exact (Cardinal.cantor m).le
  obtain ⟨e⟩ := (Cardinal.le_def _ _).1 hle
  let G : DiscreteSpace m → TychonoffCube (2 ^ m : Cardinal.{u}) :=
    fun d s => if s = e d then 0 else 1
  have hG : Function.Injective G := by
    intro d d' h
    have h2 : e d = e d' := by
      by_contra hne
      have := congrFun h (e d)
      simp [G, hne] at this
    exact e.injective h2
  let g : K.Y → TychonoffCube (2 ^ m : Cardinal.{u}) := fun y => G (Function.surjInv hsurj y)
  have hg : Continuous g := continuous_of_discreteTopology
  have hgi : Function.Injective g := by
    intro y y' h
    have h1 : Function.surjInv hsurj y = Function.surjInv hsurj y' := hG h
    calc y = K.c (Function.surjInv hsurj y) := (Function.surjInv_eq hsurj y).symm
      _ = K.c (Function.surjInv hsurj y') := by rw [h1]
      _ = y' := Function.surjInv_eq hsurj y'
  unfold IsEmbeddableIn
  exact ⟨g, (hg.isClosedEmbedding hgi).isEmbedding⟩

/-- Engelking 3.6.D.embedding-in-cube. The Čech–Stone compactification of the discrete space `D(𝔪)`
is embeddable in the Tychonoff cube of weight `2^𝔪`. The hypothesis `hX` is the Tychonoff property of
`D(𝔪)`, which is needed to form `betaCompactification`; it is a proposition, so it carries no content. -/
theorem betaDiscreteSpace_isEmbeddableIn_tychonoffCube (m : Cardinal.{u})
    (hX : IsTychonoff (DiscreteSpace m)) :
    IsEmbeddableIn (betaCompactification (DiscreteSpace m) hX).Y (TychonoffCube (2 ^ m : Cardinal.{u})) := by
  by_cases hm : Cardinal.aleph0 ≤ m
  · -- infinite case: `βD(m)` is Tychonoff of weight `2^m` (3.6.11), so 2.3.23 applies to the cube `I^{2^m}`
    have hT : IsTychonoff (betaCompactification (DiscreteSpace m) hX).Y :=
      isTychonoff_iff.2 ⟨inferInstance, inferInstance⟩
    have hw := weight_betaCompactification_discreteSpace m hm hX
    have hY : IsTychonoffOfWeight (2 ^ m : Cardinal.{u}) (betaCompactification (DiscreteSpace m) hX).Y :=
      ⟨hT, hw⟩
    exact isEmbeddableIn_tychonoffCube (2 ^ m : Cardinal.{u})
      (hm.trans (Cardinal.cantor m).le) _ hY
  · exact isEmbeddableIn_cube_of_lt_aleph0 m (not_le.1 hm) hX

end Engelking
