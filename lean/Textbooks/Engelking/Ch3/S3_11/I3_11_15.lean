import Engelking.Glossary.Ch3

open Set Topology

namespace Engelking

universe u

/-- Engelking 3.11.15 (first claim). Let `A` be a subspace of `X`, and suppose every continuous real-valued
function on `A` extends continuously over `X`. Then every continuous map from `A` into a power `R^m` of the
real line also extends continuously over `X`. -/
theorem continuous_extension_realPower_of_real_extension {X : Type u} [TopologicalSpace X] (A : Set X)
    (hA : ∀ g : A → ℝ, Continuous g → ∃ G : X → ℝ, Continuous G ∧ ∀ a : A, G a = g a) :
    ∀ (m : Cardinal.{u}) (f : A → RealPower m), Continuous f →
      ∃ F : X → RealPower m, Continuous F ∧ ∀ a : A, F a = f a := by
  intro m f hf
  -- Extend each coordinate of `f` separately, then glue the extensions into one map.
  choose G hGc hGa using fun s : m.out => hA (fun a : A => f a s) ((continuous_apply s).comp hf)
  exact ⟨fun x s => G s x, continuous_pi fun s => hGc s, fun a => funext fun s => hGa s a⟩

/-- Engelking 3.11.15 (second claim). Under the same hypothesis on real-valued functions, and assuming that
`A` is dense in `X`, every continuous map from `A` into a closed subspace `B` of a power `R^m` of the real
line extends continuously over `X` with values in `B`. -/
theorem continuous_extension_closedSubspace_realPower_of_dense {X : Type u} [TopologicalSpace X] (A : Set X)
    (hA : ∀ g : A → ℝ, Continuous g → ∃ G : X → ℝ, Continuous G ∧ ∀ a : A, G a = g a)
    (hdense : Dense A) :
    ∀ (m : Cardinal.{u}) (B : Set (RealPower m)), IsClosed B → ∀ f : A → B, Continuous f →
      ∃ F : X → B, Continuous F ∧ ∀ a : A, F a = f a := by
  intro m B hB f hf
  -- Extend `f` into the whole power first; the extension takes values in `B` on the dense set `A`,
  -- and `B` is closed, so the extension takes values in `B` everywhere.
  have hf' : Continuous (fun a => ((f a : B) : RealPower m)) := continuous_subtype_val.comp hf
  obtain ⟨F, hF, hFa⟩ :=
    continuous_extension_realPower_of_real_extension A hA m (fun a => ((f a : B) : RealPower m)) hf'
  have hsub : A ⊆ F ⁻¹' B := by
    intro a ha
    have h1 : F a = ((f ⟨a, ha⟩ : B) : RealPower m) := hFa ⟨a, ha⟩
    show F a ∈ B
    rw [h1]
    exact (f ⟨a, ha⟩).2
  have hcl : closure A ⊆ F ⁻¹' B := closure_minimal hsub (hB.preimage hF)
  have hall : ∀ x, F x ∈ B := fun x => by
    have hx : x ∈ closure A := by
      rw [hdense.closure_eq]
      exact mem_univ x
    exact hcl hx
  exact ⟨fun x => ⟨F x, hall x⟩, Continuous.subtype_mk hF hall, fun a => Subtype.ext (hFa a)⟩

end Engelking
