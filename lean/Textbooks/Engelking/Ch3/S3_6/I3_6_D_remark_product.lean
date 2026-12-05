import Engelking.Glossary.Ch3
open Set Topology
namespace Engelking

universe u

/-- Engelking 3.6.D.remark-product (helper): a product of Tychonoff spaces is Tychonoff, so the
Čech–Stone compactification of the product is defined. Proved from `isTychonoff_iff`. -/
theorem isTychonoff_pi {ι : Type u} (X : ι → Type u) [∀ s, TopologicalSpace (X s)]
    (hX : ∀ s, IsTychonoff (X s)) : IsTychonoff (∀ s, X s) := by
  have h1 : ∀ s, T1Space (X s) := fun s => (isTychonoff_iff.1 (hX s)).1
  have h2 : ∀ s, CompletelyRegularSpace (X s) := fun s => (isTychonoff_iff.1 (hX s)).2
  exact isTychonoff_iff.2 ⟨inferInstance, inferInstance⟩

-- LOCAL DEF: the statement `∏_{s∈S} βX_s = β∏_{s∈S} X_s` of Engelking 3.6.D.remark-product. It is a
-- construction used only in this item, so it is not in the glossary. Read it as: the product compactification
-- `∏ βX_s` of `∏ X_s` and `β(∏ X_s)` are equivalent compactifications of `∏ X_s`, i.e. there is a homeomorphism
-- `e` between their compact spaces which commutes with the embeddings.
/-- Engelking 3.6.D.remark-product (local): the equality `∏ βX_s = β∏ X_s` of compactifications, as a
homeomorphism `e` between the compact spaces `∏ βX_s` and `β(∏ X_s)` with `e ∘ (∏ c_s) = c`. -/
def ProdBetaEquiv {ι : Type u} (X : ι → Type u) [∀ s, TopologicalSpace (X s)]
    (hX : ∀ s, IsTychonoff (X s)) : Prop :=
  ∃ e : (∀ s, (betaCompactification (X s) (hX s)).Y) ≃ₜ
      (betaCompactification (∀ s, X s) (isTychonoff_pi X hX)).Y,
    ∀ x : ∀ s, X s,
      e (fun s => (betaCompactification (X s) (hX s)).c (x s)) =
        (betaCompactification (∀ s, X s) (isTychonoff_pi X hX)).c x

/-- Engelking 3.6.D.remark-product (cited from Problem 3.12.21(d)): for every family of Tychonoff spaces, the
equality `∏ βX_s = β∏ X_s` (`ProdBetaEquiv`) holds exactly when some condition holds, namely the condition
given in Problem 3.12.21(d). The condition is not transcribed in this item, so this form only records that a
characterisation exists. -/
def Cited.prodBeta_iff_condition : Prop :=
  ∀ (ι : Type u) (X : ι → Type u) [∀ s, TopologicalSpace (X s)] (hX : ∀ s, IsTychonoff (X s)),
    ∃ C : Prop, ProdBetaEquiv X hX ↔ C

end Engelking
