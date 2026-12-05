import Engelking.Glossary.Ch1
open Set Topology
namespace Engelking

universe u v w

variable {X : Type u} [TopologicalSpace X]

/-- Index set for the third part of 1.6.1: pairs `(σ, U)` with `U` a neighbourhood of the
cluster point `x` and `x_σ ∈ U`, ordered by `(σ₁, U₁) ≤ (σ₂, U₂)` iff `σ₁ ≤ σ₂` and `U₂ ⊆ U₁`. -/
def ClusterIndex (S : Net.{u, v} X) (x : X) : Type (max u v) :=
  {p : S.Idx × Set X // IsNbhd x p.2 ∧ S.pt p.1 ∈ p.2}

instance (S : Net.{u, v} X) (x : X) : Preorder (ClusterIndex S x) where
  le a b := a.1.1 ≤ b.1.1 ∧ b.1.2 ⊆ a.1.2
  le_refl a := ⟨le_refl _, subset_rfl⟩
  le_trans a b c h₁ h₂ := by
    obtain ⟨p₁, q₁⟩ := h₁
    obtain ⟨p₂, q₂⟩ := h₂
    exact ⟨p₁.trans p₂, q₂.trans q₁⟩

/-- The index set of the third part of 1.6.1 is directed, because a cluster point meets every
neighbourhood frequently. -/
theorem clusterIndex_directed (S : Net.{u, v} X) {x : X} (hc : S.IsCluster x) :
    IsDirected (ClusterIndex S x) (· ≤ ·) := by
  refine ⟨fun a b => ?_⟩
  obtain ⟨σ₀, h1, h2⟩ := exists_ge_ge a.1.1 b.1.1
  have hUn : IsNbhd x (a.1.2 ∩ b.1.2) :=
    ⟨a.2.1.1.inter b.2.1.1, ⟨a.2.1.2, b.2.1.2⟩⟩
  obtain ⟨σ, hσ₀, hσU⟩ := hc _ hUn σ₀
  refine ⟨⟨(σ, a.1.2 ∩ b.1.2), hUn, hσU⟩, ?_, ?_⟩
  · exact (show a.1.1 ≤ σ ∧ a.1.2 ∩ b.1.2 ⊆ a.1.2 from
      ⟨h1.trans hσ₀, inter_subset_left⟩)
  · exact (show b.1.1 ≤ σ ∧ a.1.2 ∩ b.1.2 ⊆ b.1.2 from
      ⟨h2.trans hσ₀, inter_subset_right⟩)

/-- The index set of the third part of 1.6.1 is non-empty, since a cluster point exists
(the whole space is a neighbourhood of `x`). -/
theorem clusterIndex_nonempty (S : Net.{u, v} X) {x : X} (hc : S.IsCluster x) :
    Nonempty (ClusterIndex S x) := by
  obtain ⟨σ₀⟩ := S.nonempty
  obtain ⟨σ, -, hσ⟩ := hc univ ⟨isOpen_univ, mem_univ x⟩ σ₀
  exact ⟨⟨(σ, univ), ⟨isOpen_univ, mem_univ x⟩, hσ⟩⟩

/-- The net of the third part of 1.6.1: indexed by pairs `(σ, U)`, with value `x_σ`. -/
def clusterNet (S : Net.{u, v} X) (x : X) (hc : S.IsCluster x) : Net.{u, max u v} X where
  Idx := ClusterIndex S x
  directed := clusterIndex_directed S hc
  nonempty := clusterIndex_nonempty S hc
  pt := fun a => S.pt a.1.1

/-- Engelking 1.6.1. A cluster point of a net `S'` that is finer than a net `S` is a cluster
point of `S`. -/
theorem Net.isCluster_of_isFiner_of_isCluster {S' : Net.{u, w} X} {S : Net.{u, v} X}
    (hf : S'.IsFiner S) {x : X} (hc : S'.IsCluster x) : S.IsCluster x := by
  obtain ⟨φ, hFN1, hFN2⟩ := hf
  intro U hU σ₀
  obtain ⟨σ₀', hσ₀'⟩ := hFN1 σ₀
  obtain ⟨σ'', h1, h2⟩ := hc U hU σ₀'
  refine ⟨φ σ'', hσ₀' σ'' h1, ?_⟩
  rw [hFN2]
  exact h2

/-- Engelking 1.6.1. A limit of a net `S` is a limit of every net `S'` finer than `S`. -/
theorem Net.isLimit_of_isFiner_of_isLimit {S' : Net.{u, w} X} {S : Net.{u, v} X}
    (hf : S'.IsFiner S) {x : X} (hl : S.IsLimit x) : S'.IsLimit x := by
  obtain ⟨φ, hFN1, hFN2⟩ := hf
  intro U hU
  obtain ⟨σ₀, hσ₀⟩ := hl U hU
  obtain ⟨σ₀', hσ₀'⟩ := hFN1 σ₀
  refine ⟨σ₀', fun σ' h => ?_⟩
  rw [← hFN2]
  exact hσ₀ _ (hσ₀' σ' h)

/-- Engelking 1.6.1. A cluster point of a net `S` is a limit of some net `S'` finer than `S`.
The finer net can be taken on pairs consisting of an index of `S` and a neighbourhood of
the cluster point that contains the corresponding value. -/
theorem Net.exists_isFiner_isLimit_of_isCluster {S : Net.{u, v} X} {x : X}
    (hc : S.IsCluster x) : ∃ S' : Net.{u, max u v} X, S'.IsFiner S ∧ S'.IsLimit x := by
  refine ⟨clusterNet S x hc, ⟨fun a => a.1.1, ?_, fun a => rfl⟩, ?_⟩
  · intro σ₀
    obtain ⟨σ, hσ, -⟩ := hc univ ⟨isOpen_univ, mem_univ x⟩ σ₀
    refine ⟨⟨(σ, univ), ⟨isOpen_univ, mem_univ x⟩, mem_univ _⟩, fun σ' h => ?_⟩
    have h' : σ ≤ σ'.1.1 := h.1
    exact hσ.trans h'
  · intro U hU
    obtain ⟨σ₀⟩ := S.nonempty
    obtain ⟨σ, -, hσ⟩ := hc U hU σ₀
    refine ⟨⟨(σ, U), hU, hσ⟩, fun σ' h => ?_⟩
    have h2 : σ'.1.2 ⊆ U := h.2
    exact h2 σ'.2.2

end Engelking
