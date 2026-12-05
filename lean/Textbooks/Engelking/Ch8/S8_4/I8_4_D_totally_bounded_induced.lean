import Engelking.Glossary.Ch8
open Set Topology
namespace Engelking

universe u

/-- Engelking 8.4.D.totally-bounded-induced (the first claim). If a proximity `δ` is the proximity induced by a
totally bounded uniformity `𝒰`, then the uniformity induced by `δ` is `𝒰` itself. The book cites Exercise 8.4.D
for this fact, so it is stated as a `Cited` proposition. -/
def Cited.proximityUniformity_eq_of_totallyBounded {X : Type u} (U : Set (Set (X × X))) : Prop :=
  IsUniformity U → IsTotallyBoundedUniform U →
    ∀ δ : Set X → Set X → Prop, δ = proxOfUniformity U → proximityUniformity δ = U

/-- Engelking 8.4.D.totally-bounded-induced (the second claim). On a set `X`, the passage from a proximity to its
induced uniformity and the passage from a totally bounded uniformity to its induced proximity are mutually inverse,
so they give a one-to-one correspondence between proximities and totally bounded uniformities. The book derives this
from the first claim, so it is stated as a `Cited` proposition. -/
def Cited.proximity_totallyBounded_correspondence (X : Type u) : Prop :=
  (∀ δ : Set X → Set X → Prop, IsProximity δ →
      IsUniformity (proximityUniformity δ) ∧ IsTotallyBoundedUniform (proximityUniformity δ) ∧
        proxOfUniformity (proximityUniformity δ) = δ) ∧
  (∀ U : Set (Set (X × X)), IsUniformity U → IsTotallyBoundedUniform U →
      IsProximity (proxOfUniformity U) ∧ proximityUniformity (proxOfUniformity U) = U)

end Engelking
