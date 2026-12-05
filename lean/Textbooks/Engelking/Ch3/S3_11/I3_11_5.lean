import Engelking.Glossary.Ch3
import Engelking.Ch2.S2_3.I2_3_4
import Engelking.Ch2.S2_3.I2_3_7
import Engelking.Ch3.S3_11.I3_11_3
import Engelking.Ch3.S3_11.I3_11_4

open Set Topology

namespace Engelking

universe u

/-- Private helper: a closed embedding into `ι → ℝ` (with `ι` in the universe `u`) gives a closed
embedding into a power `RealPower m` of the real line, with `m` the cardinality of `ι`. This
reindexes the coordinates along `ι ≃ (#ι).out`. -/
private theorem i3115_exists_realPower_of_isClosedEmbedding {X : Type u} [TopologicalSpace X]
    {ι : Type u} {P : X → (ι → ℝ)} (hP : IsClosedEmbedding P) :
    ∃ (m : Cardinal.{u}) (f : X → RealPower m), IsEmbedding f ∧ IsClosed (Set.range f) := by
  let Q : (ι → ℝ) ≃ₜ RealPower (Cardinal.mk ι) :=
    Homeomorph.piCongrLeft (Y := fun _ : (Cardinal.mk ι).out => ℝ)
      (Cardinal.outMkEquiv (α := ι)).symm
  refine ⟨Cardinal.mk ι, Q ∘ P, Q.isEmbedding.comp hP.isEmbedding, ?_⟩
  rw [Set.range_comp]
  exact Q.isClosed_image.2 hP.isClosed_range

/-- Engelking 3.11.5. A Cartesian product of a family of nonempty spaces is realcompact exactly when
each factor is realcompact. -/
theorem isRealcompactSpace_pi_iff {S : Type u} {X : S → Type u} [∀ s, TopologicalSpace (X s)]
    (hne : ∀ s, Nonempty (X s)) :
    IsRealcompactSpace (∀ s, X s) ↔ ∀ s, IsRealcompactSpace (X s) := by
  classical
  constructor
  · intro h s
    obtain ⟨m, f, hfe, hfc⟩ :=
      (isRealcompactSpace_iff_exists_isEmbedding_isClosed_range_realPower).mp h
    -- the product is Tychonoff, in particular `T₁`; every factor embeds in it, so is `T₁` too
    have : T1Space (∀ t, X t) := h.isTychonoff.1
    -- a base point `c` of the product; each factor sits in the product as the fibre through `c`
    let c : ∀ t, X t := fun t => (hne t).some
    have hemb : ∀ t, IsEmbedding (fun x : X t => Function.update c t x) := fun t =>
      Function.LeftInverse.isEmbedding (f := fun y : (∀ t, X t) => y t) (by intro x; simp)
        (continuous_apply t) (continuous_const.update t continuous_id)
    have hT1 : ∀ t, T1Space (X t) := fun t => (hemb t).t1Space
    have hi := hemb s
    -- this fibre is closed in the product, since it is cut out by the coordinates `t ≠ s`
    have hCl : IsClosed (Set.range (fun x : X s => Function.update c s x)) := by
      have key : Set.range (fun x : X s => Function.update c s x) =
          ⋂ t, ⋂ (_ : t ≠ s), (fun y : (∀ t, X t) => y t) ⁻¹' {c t} := by
        ext y
        simp only [Set.mem_range, Set.mem_iInter, Set.mem_preimage, Set.mem_singleton_iff]
        constructor
        · rintro ⟨x, rfl⟩ t ht
          rw [Function.update_of_ne ht]
        · intro hy
          refine ⟨y s, ?_⟩
          funext t
          by_cases ht : t = s
          · subst ht
            simp
          · rw [Function.update_of_ne ht]
            exact (hy t ht).symm
      rw [key]
      exact isClosed_iInter fun t => isClosed_iInter fun _ => by
        have := hT1 t
        exact isClosed_singleton.preimage (continuous_apply t)
    have hfE : IsClosedEmbedding f := ⟨hfe, hfc⟩
    refine (isRealcompactSpace_iff_exists_isEmbedding_isClosed_range_realPower).mpr
      ⟨m, fun x => f (Function.update c s x), hfe.comp hi, ?_⟩
    rw [show (fun x : X s => f (Function.update c s x)) =
        f ∘ (fun x : X s => Function.update c s x) from rfl, Set.range_comp]
    exact hfE.isClosedMap _ hCl
  · intro h
    choose m f hfe hfc using fun s =>
      (isRealcompactSpace_iff_exists_isEmbedding_isClosed_range_realPower).mp (h s)
    -- reindex the coordinates of all the powers `RealPower (m s)` by pairs `⟨s, t⟩`
    let Ψ : (∀ s, (m s).out → ℝ) ≃ₜ ((Σ s, (m s).out) → ℝ) :=
      { toEquiv :=
          { toFun := fun g p => g p.1 p.2
            invFun := fun h s t => h ⟨s, t⟩
            left_inv := fun g => rfl
            right_inv := fun h => funext fun p => rfl }
        continuous_toFun := continuous_pi fun p =>
          (continuous_apply p.2).comp (continuous_apply p.1)
        continuous_invFun := continuous_pi fun s => continuous_pi fun t =>
          continuous_apply (⟨s, t⟩ : Σ s, (m s).out) }
    have hPi : IsClosedEmbedding (Pi.map f) :=
      IsClosedEmbedding.piMap fun s => ⟨hfe s, hfc s⟩
    have hP : IsClosedEmbedding (Ψ ∘ Pi.map f) := Ψ.isClosedEmbedding.comp hPi
    exact (isRealcompactSpace_iff_exists_isEmbedding_isClosed_range_realPower).mpr
      (i3115_exists_realPower_of_isClosedEmbedding hP)

end Engelking
