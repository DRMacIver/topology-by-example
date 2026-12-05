import Engelking.Glossary.Ch3
import Engelking.Ch2.S2_3.I2_3_20
import Engelking.Ch3.S3_11.I3_11_3

open Set Topology

namespace Engelking

universe u

-- LOCAL DEF
/-- Engelking 3.11.D.other-construction (local definition, LOCAL DEF). The diagonal map
`F = Δ_{f ∈ 𝓕} f : X → ∏_{f ∈ 𝓕} ℝ`, where the index family `𝓕` is the family `C(X, ℝ)` of all continuous
real-valued functions on `X`, and each factor is a copy of `ℝ`. The point `F x` has coordinate `f x` at `f`. -/
def realcompactDiagonal (X : Type u) [TopologicalSpace X] : X → (C(X, ℝ) → ℝ) :=
  fun x f => f x

-- LOCAL DEF
/-- Engelking 3.11.D.other-construction (local definition, LOCAL DEF). The diagonal map `F` corestricted to the
closure `cl F(X)` of its image in the product, as a map into the subspace. -/
def realcompactDiagonalEmb (X : Type u) [TopologicalSpace X] :
    X → ↥(closure (range (realcompactDiagonal X))) :=
  fun x => ⟨realcompactDiagonal X x, subset_closure (mem_range_self x)⟩

/-- Private helper: for a Tychonoff space, a point outside a closed set is separated from that set
by a continuous real function (value `0` at the point, value `1` on the set). -/
private theorem realcompactDiagonal_exists_cont (X : Type u) [TopologicalSpace X]
    (hX : IsTychonoff X) {F : Set X} (hF : IsClosed F) {x : X} (hxF : x ∉ F) :
    ∃ g : C(X, ℝ), g x = 0 ∧ ∀ y ∈ F, g y = 1 := by
  obtain ⟨φ, hφ, h0, h1⟩ := hX.2 x F hF hxF
  exact ⟨⟨fun z => (φ z : ℝ), continuous_subtype_val.comp hφ⟩, by simp [h0],
    fun y hy => by simp [h1 y hy]⟩

/-- Private helper: the family of all continuous real functions separates points of a Tychonoff
space. -/
private theorem realcompactDiagonal_separatesPoints (X : Type u) [TopologicalSpace X]
    (hX : IsTychonoff X) :
    FamilySeparatesPoints (fun s : C(X, ℝ) => fun x : X => s x) := by
  have : T1Space X := hX.1
  intro x y hxy
  obtain ⟨g, hg0, hg1⟩ :=
    realcompactDiagonal_exists_cont X hX (isClosed_singleton) (show x ∉ ({y} : Set X) from hxy)
  refine ⟨g, ?_⟩
  show g x ≠ g y
  rw [hg0, hg1 y (Set.mem_singleton y)]
  norm_num

/-- Private helper: the family of all continuous real functions separates points and closed sets of
a Tychonoff space. -/
private theorem realcompactDiagonal_separatesClosed (X : Type u) [TopologicalSpace X]
    (hX : IsTychonoff X) :
    FamilySeparatesPointsAndClosedSets (fun s : C(X, ℝ) => fun x : X => s x) := by
  intro x F hF hxF
  obtain ⟨g, hg0, hg1⟩ := realcompactDiagonal_exists_cont X hX hF hxF
  refine ⟨g, ?_⟩
  have hcl : closure ((fun z => g z) '' F) ⊆ {1} :=
    closure_minimal (by rintro _ ⟨y, hy, rfl⟩; simp [hg1 y hy]) isClosed_singleton
  intro hmem
  have h1 : g x ∈ ({1} : Set ℝ) := hcl hmem
  rw [Set.mem_singleton_iff, hg0] at h1
  norm_num at h1

/-- Engelking 3.11.D.other-construction. For a Tychonoff space `X`, the closure of the image of `X` under the
diagonal map into the product of copies of `ℝ` indexed by all continuous real-valued functions on `X` is a
realcompact space. -/
theorem realcompactDiagonal_closure_isRealcompactSpace (X : Type u) [TopologicalSpace X] (hX : IsTychonoff X) :
    IsRealcompactSpace ↥(closure (range (realcompactDiagonal X))) := by
  -- the argument only needs the ambient power, so the Tychonoff hypothesis is not used here
  have _hXused := hX
  -- the power `ℝ^{C(X,ℝ)}` is homeomorphic to `ℝ^𝔪` with `𝔪` the cardinality of the index family
  have H : (C(X, ℝ) → ℝ) ≃ₜ RealPower (Cardinal.mk C(X, ℝ)) :=
    (Homeomorph.piCongrLeft (Y := fun _ : C(X, ℝ) => ℝ)
      (Cardinal.outMkEquiv (α := C(X, ℝ)))).symm
  refine isRealcompactSpace_iff_exists_isEmbedding_isClosed_range_realPower.mpr
    ⟨Cardinal.mk C(X, ℝ), H ∘ Subtype.val, H.isEmbedding.comp Topology.IsEmbedding.subtypeVal, ?_⟩
  rw [Set.range_comp, Subtype.range_val]
  exact H.isClosed_image.mpr isClosed_closure

/-- Engelking 3.11.D.other-construction. For a Tychonoff space `X`, the diagonal map `X → cl F(X)` is a
homeomorphic embedding. -/
theorem realcompactDiagonalEmb_isEmbedding (X : Type u) [TopologicalSpace X] (hX : IsTychonoff X) :
    IsEmbedding (realcompactDiagonalEmb X) := by
  have hF : IsEmbedding (realcompactDiagonal X) :=
    isEmbedding_diagonalMap_of_familySeparatesPointsAndClosedSets
      (Y := fun _ : C(X, ℝ) => ℝ) (fun s : C(X, ℝ) => fun x : X => s x)
      (fun s => s.continuous) (realcompactDiagonal_separatesPoints X hX)
      (realcompactDiagonal_separatesClosed X hX)
  exact Topology.IsEmbedding.subtypeVal.of_comp_iff.mp
    (show IsEmbedding (Subtype.val ∘ realcompactDiagonalEmb X) from hF)

/-- Engelking 3.11.D.other-construction. The image of `X` under the diagonal map is dense in its closure
`cl F(X)` in the product, so the closure of the image of `X` is the whole closure. -/
theorem realcompactDiagonalEmb_closure_range (X : Type u) [TopologicalSpace X] :
    closure (range (realcompactDiagonalEmb X)) = univ := by
  refine Set.eq_univ_of_forall fun y => ?_
  rw [closure_subtype]
  have himg : ((↑) : closure (range (realcompactDiagonal X)) → (C(X, ℝ) → ℝ)) ''
      range (realcompactDiagonalEmb X) = range (realcompactDiagonal X) := by
    ext z
    constructor
    · rintro ⟨_, ⟨x, rfl⟩, rfl⟩
      exact ⟨x, rfl⟩
    · rintro ⟨x, rfl⟩
      exact ⟨realcompactDiagonalEmb X x, mem_range_self x, rfl⟩
  rw [himg]
  exact y.2

/-- Engelking 3.11.D.other-construction. Every continuous real-valued function on `X` extends continuously over
the closure `cl F(X)` through the diagonal map: each `f` is a coordinate of the product, restricted to the closure. -/
theorem realcompactDiagonalEmb_extends (X : Type u) [TopologicalSpace X] :
    ∀ f : X → ℝ, Continuous f →
      ∃ g : ↥(closure (range (realcompactDiagonal X))) → ℝ,
        Continuous g ∧ g ∘ realcompactDiagonalEmb X = f := by
  intro f hf
  refine ⟨fun y => y.1 ⟨f, hf⟩, (continuous_apply _).comp continuous_subtype_val, ?_⟩
  funext x
  rfl

end Engelking
