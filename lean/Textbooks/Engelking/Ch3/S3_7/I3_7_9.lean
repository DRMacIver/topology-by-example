import Engelking.Glossary.Ch3
import Engelking.Ch1.S1_4.I1_4_13
import Engelking.Ch2.S2_3.I2_3_11
import Engelking.Ch3.S3_7.I3_7_6
open Set Topology
namespace Engelking

universe u

/-- A copy of the factor `X s` inside the product, obtained by fixing the coordinates of a point
`x0` away from `s`. This is a closed embedding when the factors are `T₁`. -/
private theorem isClosedEmbedding_update_base {S : Type u} {X : S → Type u}
    [∀ s, TopologicalSpace (X s)] [DecidableEq S] (x0 : ∀ t, X t) (s : S)
    (hT1 : ∀ t, T1Space (X t)) :
    IsClosedEmbedding (fun a : X s => Function.update x0 s a) := by
  have hemb : IsEmbedding (fun a : X s => Function.update x0 s a) :=
    Function.LeftInverse.isEmbedding (f := fun x : ∀ t, X t => x s)
      (fun a => Function.update_self s a x0) (continuous_apply s)
      ((continuous_const (y := x0)).update s continuous_id)
  refine ⟨hemb, ?_⟩
  have hrange : Set.range (fun a : X s => Function.update x0 s a) =
      ⋂ t, ⋂ (_ : t ≠ s), {x : ∀ t, X t | x t = x0 t} := by
    ext x
    simp only [Set.mem_range, Set.mem_iInter, Set.mem_ofPred_eq]
    constructor
    · rintro ⟨a, rfl⟩ t ht
      exact Function.update_of_ne ht a x0
    · intro hx
      refine ⟨x s, ?_⟩
      funext t
      by_cases ht : t = s
      · subst ht
        simp
      · rw [Function.update_of_ne ht]
        exact (hx t ht).symm
  rw [hrange]
  refine isClosed_iInter fun t => isClosed_iInter fun _ => ?_
  exact (isClosed_singleton (x := x0 t)).preimage (continuous_apply t)

/-- Engelking 3.7.9. Let `f_s : X_s → Y_s` be mappings, with every `X_s` nonempty. The Cartesian
product `∏ f_s` is a perfect mapping if and only if every factor `f_s` is a perfect mapping. -/
theorem isPerfectMapping_productMap_iff {S : Type u} {X Y : S → Type u}
    [∀ s, TopologicalSpace (X s)] [∀ s, TopologicalSpace (Y s)]
    (f : ∀ s, X s → Y s) (hne : ∀ s, Nonempty (X s)) :
    IsPerfectMapping (productMap f) ↔ ∀ s, IsPerfectMapping (f s) := by
  classical
  constructor
  · intro hP
    have hPp : IsProperMap (productMap f) := isAlmostPerfectMapping_iff_isProperMap.mp
      hP.isAlmostPerfectMapping
    -- a base point of the product, and its image
    let x0 : ∀ t, X t := fun t => Classical.choice (hne t)
    let y0 : ∀ t, Y t := productMap f x0
    have hT2 : T2Space (∀ t, X t) := hP.t2Space
    have hemb : ∀ s, IsEmbedding (fun a : X s => Function.update x0 s a) := fun s =>
      Function.LeftInverse.isEmbedding (f := fun x : ∀ t, X t => x s)
        (fun a => Function.update_self s a x0) (continuous_apply s)
        ((continuous_const (y := x0)).update s continuous_id)
    intro s
    have hT1 : ∀ t, T1Space (X t) := fun t => by
      have : T2Space (X t) := (hemb t).t2Space
      infer_instance
    have hcl : IsClosedEmbedding (fun a : X s => Function.update x0 s a) :=
      isClosedEmbedding_update_base x0 s hT1
    -- the copy of `Y s` through `y0`
    have hc' : Continuous (fun b : Y s => Function.update y0 s b) :=
      (continuous_const (y := y0)).update s continuous_id
    have hinj' : Function.Injective (fun b : Y s => Function.update y0 s b) := by
      intro a b h
      have := congrFun h s
      simpa using this
    -- the square commutes: `∏ f ∘ e = e' ∘ f_s`
    have hsq : ∀ a : X s, productMap f (Function.update x0 s a) =
        Function.update y0 s (f s a) := by
      intro a
      funext t
      by_cases ht : t = s
      · subst ht
        simp [productMap]
      · rw [Function.update_of_ne ht, productMap, Function.update_of_ne ht]
        rfl
    have hcomp : IsProperMap (productMap f ∘ fun a : X s => Function.update x0 s a) :=
      hPp.comp hcl.isProperMap
    have hcomp' : IsProperMap ((fun b : Y s => Function.update y0 s b) ∘ f s) := by
      have : ((fun b : Y s => Function.update y0 s b) ∘ f s) =
          productMap f ∘ fun a : X s => Function.update x0 s a := by
        funext a
        exact (hsq a).symm
      rw [this]
      exact hcomp
    have hfs_cont : Continuous (f s) := by
      have hEval : f s = (fun x : ∀ t, Y t => x s) ∘ productMap f ∘
          (fun a : X s => Function.update x0 s a) := by
        funext a
        simp [productMap]
      rw [hEval]
      exact (continuous_apply s).comp (hPp.continuous.comp hcl.continuous)
    have hprop : IsProperMap (f s) :=
      isProperMap_of_comp_of_inj hfs_cont hc' hcomp' hinj'
    exact isPerfectMapping_iff_isProperMap.mpr ⟨(hemb s).t2Space, hprop⟩
  · intro h
    have : ∀ s, T2Space (X s) := fun s => (h s).t2Space
    have hprop : IsProperMap (productMap f) :=
      IsProperMap.pi_map fun s => (isPerfectMapping_iff_isProperMap.mp (h s)).2
    exact isPerfectMapping_iff_isProperMap.mpr ⟨inferInstance, hprop⟩

end Engelking
