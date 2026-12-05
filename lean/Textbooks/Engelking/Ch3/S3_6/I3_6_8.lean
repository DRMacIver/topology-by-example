import Engelking.Glossary.Ch3
import Engelking.Ch2.S2_1.I2_1_8
import Engelking.Ch3.S3_6.I3_6_7
open Set Topology
namespace Engelking

universe u

/-- Engelking 3.6.8 (first part). Let `M` be a closed subspace of a normal space `X`. Then the closure of `M` in the
Čech–Stone compactification `βX` (with `X` identified with its image there) is a compactification of `M`: there is a
compactification `K` of `M` whose space is homeomorphic to that closure, compatibly with the embedding of `M`.
The hypothesis `hXT` is the Tychonoff property that the glossary requires for `βX` to be defined (it follows from
normality, but is stated explicitly so that `betaCompactification` applies), and `hMT` is the same for the subspace `M`
(a closed subspace of a normal space is normal, hence Tychonoff). -/
theorem closure_betaCompactification_closed_subspace_isCompactification
    {X : Type u} [TopologicalSpace X] (hX : IsNormalSpace X) (hXT : IsTychonoff X)
    (M : Set X) (hM : IsClosed M) :
    ∃ K : Compactification ↥M,
      ∃ h : K.Y ≃ₜ ↥(closure ((betaCompactification X hXT).c '' M)),
        ∀ x : M, ((h (K.c x) : closure ((betaCompactification X hXT).c '' M)) : (betaCompactification X hXT).Y)
          = (betaCompactification X hXT).c (x : X) := by
  -- Tietze: every map `M → I` extends over `X`, which is what 3.6.7 needs.
  have hM' : ∀ f : M → unitInterval, Continuous f → IsContinuouslyExtendable M f :=
    fun f hf => isContinuouslyExtendable_unitInterval_of_isClosed hX hM f hf
  obtain ⟨K, hK, -⟩ := closure_betaCompactification_subspace_isCompactification_equiv hXT M hM'
  exact ⟨K, hK⟩

/-- Engelking 3.6.8 (second part). In the setting of the first part, let `K` be any compactification of the closed
subspace `M` whose space is the closure of `M` in `βX`, compatibly with the embedding of `M`. Then `K` is equivalent
to the Čech–Stone compactification `βM` of `M`. -/
theorem compactificationEquiv_betaCompactification_of_closure_closed_subspace
    {X : Type u} [TopologicalSpace X] (hX : IsNormalSpace X) (hXT : IsTychonoff X)
    (M : Set X) (hM : IsClosed M) (hMT : IsTychonoff ↥M) (K : Compactification ↥M)
    (h : ∃ h : K.Y ≃ₜ ↥(closure ((betaCompactification X hXT).c '' M)),
        ∀ x : M, ((h (K.c x) : closure ((betaCompactification X hXT).c '' M)) : (betaCompactification X hXT).Y)
          = (betaCompactification X hXT).c (x : X)) :
    CompactificationEquiv K (betaCompactification ↥M hMT) := by
  have hM' : ∀ f : M → unitInterval, Continuous f → IsContinuouslyExtendable M f :=
    fun f hf => isContinuouslyExtendable_unitInterval_of_isClosed hX hM f hf
  -- The closure compactification `K0` of 3.6.7 is equivalent to `βM`; `K` is equivalent to `K0` because both
  -- are compatible with the embedding of `M` into the same space `closure (c(M))`.
  obtain ⟨K0, ⟨h0, hh0⟩, hequiv⟩ := closure_betaCompactification_subspace_isCompactification_equiv hXT M hM'
  obtain ⟨g, hg⟩ := h
  have step : CompactificationEquiv K K0 := by
    refine ⟨g.trans h0.symm, fun x => ?_⟩
    rw [Homeomorph.trans_apply, Homeomorph.symm_apply_eq]
    exact Subtype.ext ((hg x).trans (hh0 x).symm)
  exact step.trans hequiv

end Engelking
