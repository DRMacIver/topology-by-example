import Engelking.Glossary.Ch8
import Engelking.Ch4.S4_3.I4_3_3
open Set Topology
namespace Engelking

universe u v

/-- Helper: a cylinder set `{p | ∀ s ∈ F, (p₁ s, p₂ s) ∈ W s}` with all `W s ∈ 𝒰_s` is an entourage of the
product uniformity. -/
private theorem cylinder_mem_productUniformity {ι : Type u} {Z : ι → Type v}
    {U : ∀ s, Set (Set (Z s × Z s))} (hU : ∀ s, IsUniformity (U s)) (F : Finset ι)
    (W : ∀ s, Set (Z s × Z s)) (hW : ∀ s, W s ∈ U s) :
    {p : (∀ s, Z s) × (∀ s, Z s) | ∀ s ∈ F, (p.1 s, p.2 s) ∈ W s} ∈ productUniformity U := by
  refine ⟨⟨fun p hp s _ => ?_, ?_⟩, _, mem_productBase.2 ⟨F, W, hW, rfl⟩, subset_rfl⟩
  · have hp' : p.1 = p.2 := hp
    rw [hp']
    exact (hU s).diag (W s) (hW s) |>.1 rfl
  · ext p
    exact forall_congr' fun s => imp_congr_right fun _ =>
      isDiag_mem_swap_iff ((hU s).diag (W s) (hW s)) _ _

/-- Engelking 8.3.3. For a family of non-empty uniform spaces `(Z s, 𝒰_s)`, the Cartesian product
uniformity on `∀ s, Z s` is totally bounded if and only if every factor uniformity is totally bounded. -/
theorem isTotallyBoundedUniform_productUniformity_iff {ι : Type u} {Z : ι → Type v}
    (U : ∀ s, Set (Set (Z s × Z s))) (hU : ∀ s, IsUniformity (U s))
    (hne : ∀ s, Nonempty (Z s)) :
    IsTotallyBoundedUniform (productUniformity U) ↔ ∀ s, IsTotallyBoundedUniform (U s) := by
  classical
  constructor
  · -- Necessity: a finite net for the cylinder over `s` projects to a finite net in `Z s`.
    intro hP s V hV
    choose V0 hV0 using fun t => (hU t).nonempty
    let W : ∀ t, Set (Z t × Z t) := fun t => Function.update V0 s V t
    have hW : ∀ t, W t ∈ U t := by
      intro t
      by_cases h : t = s
      · subst h
        simpa [W] using hV
      · simp only [W, Function.update_of_ne h]
        exact hV0 t
    obtain ⟨A, hAf, hA⟩ := hP _ (cylinder_mem_productUniformity hU {s} W hW)
    refine ⟨(fun y : ∀ t, Z t => y s) '' A, hAf.image _, fun x0 => ?_⟩
    let a : ∀ t, Z t := fun t => (hne t).some
    obtain ⟨y, hyA, hy⟩ := hA (Function.update a s x0)
    refine ⟨y s, ⟨y, hyA, rfl⟩, ?_⟩
    have hy' : ∀ t ∈ ({s} : Finset ι), ((Function.update a s x0) t, y t) ∈ W t := hy
    have h := hy' s (Finset.mem_singleton_self s)
    show (x0, y s) ∈ V
    simpa [W] using h
  · -- Sufficiency: approximate the finitely many coordinates of a cylinder entourage and freeze the others.
    intro hT V hV
    have hV' : V ∈ uniformityOfBase (productBase U) := hV
    obtain ⟨-, W, hWB, hWV⟩ := hV'
    obtain ⟨F, Wf, hWf, rfl⟩ := mem_productBase.1 hWB
    choose A hAf hAd using fun s => hT s (Wf s) (hWf s)
    let a : ∀ t, Z t := fun t => (hne t).some
    let G : (∀ t : F, Z t.1) → (∀ t, Z t) := fun c t => if h : t ∈ F then c ⟨t, h⟩ else a t
    refine ⟨G '' Set.pi univ (fun t : F => A t.1), ?_, ?_⟩
    · exact (Set.Finite.pi fun t : F => hAf t.1).image _
    · intro x
      choose yy hyA hyd using fun t => hAd t (x t)
      refine ⟨G (fun t : F => yy t.1), ⟨fun t : F => yy t.1, fun t _ => hyA t.1, rfl⟩, hWV ?_⟩
      intro t ht
      have hG : G (fun t : F => yy t.1) t = yy t := by simp [G, ht]
      show (x t, G (fun t : F => yy t.1) t) ∈ Wf t
      rw [hG]
      exact hyd t

end Engelking
