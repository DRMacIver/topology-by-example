/-
Copyright (c) 2026 Lucas Wiman. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Lucas Wiman
-/
module

public import TopologyByExample.OpenProblems.Solutions.TreeLike.SimplicialCoincidence
public import TopologyByExample.OpenProblems.Solutions.TreeLike.NaturalExtension

/-!
# Ladders of finite trees

A *simplicial ladder* (`SimplicialLadder`) is a sequence of finite trees `G n` on vertex types
`V n` with two families of vertex maps `φ n, ψ n : V (n + 1) → V n`, each sending edges to vertices
or edges, surjective on vertices and on edges, and commuting: `φ n ∘ ψ (n + 1) = ψ n ∘ φ (n + 1)`.
Some tree has an edge.

The inverse limit `L.Limit` of the geometric realizations with the simplicial bonding maps of the
`φ n` is a tree-like continuum (`isTreeLikeContinuum_limit`), and the simplicial maps of the `ψ n`
induce a continuous surjection `L.map` of it (`surjective_map`). Its iterates are computed from
the composite vertex maps, so by the description of coincidence points of simplicial maps
(`exists_simplicialMap_eq_iff`) it has no periodic point as soon as the combinatorial
condition `NoPeriodicCondition` holds: for every `k > 0` there is a level `n` at which the
`k`-fold composites of the `φ`'s and of the `ψ`'s, maps `V (n + k) → V n`, agree at no vertex and
exchange the endpoints of no edge (`not_periodic_map`).

Combined with the natural-extension reduction `PeriodicPoint.not_all_three_of_surjective_ppf`, a
single ladder satisfying `NoPeriodicCondition` would give negative answers to the three catalogue
forms of the periodic-point question for tree-like continua (`SimplicialLadder.not_all_three`). This
file thus gives a sufficient condition for the existence of a tree-like continuum with a
periodic-point-free surjection: a combinatorial condition on ladders of finite trees, consisting
of one finite check for each period. It is a conditional reduction: no ladder
satisfying `NoPeriodicCondition` is constructed here, and none of the three questions is settled
here. They are answered negatively by P. Minc (Trans. Amer. Math. Soc. 348 (1996)), whose
construction uses building blocks taken from his 1992 paper, itself a modification of
D. P. Bellamy's 1980 tree-like continuum without the fixed-point property; those two papers could
not be obtained, and the construction is not formalized. Hernández-Gutiérrez and Hoehn
(arXiv:1608.08094) construct a fixed-point-free map of a tree-like continuum as an inverse limit of
finite trees; they treat fixed points only. Simple attempts to design a ladder satisfying
`NoPeriodicCondition` directly were not successful.

This file was written by Claude (Anthropic's AI model) working under the direction of
Lucas Wiman (lucaswiman).
-/

@[expose] public section

open Set Function Topology TopologicalSpace TopologyByExample.SequentialInverseLimit

namespace TopologyByExample.TreeLike

/-! ### Surjectivity of induced maps -/

section Surjective

variable {X : ℕ → Type*} [∀ n, TopologicalSpace (X n)]
variable {f g : ∀ n, C(X (n + 1), X n)}

/-- For nonempty compact Hausdorff coordinate spaces with surjective bonding maps, a ladder of
surjective maps induces a surjective self-map of the limit. -/
theorem surjective_inducedMap [∀ n, T2Space (X n)] [∀ n, CompactSpace (X n)]
    [∀ n, Nonempty (X n)] (hsurj : ∀ n, Surjective (f n)) (hg : ∀ n, Surjective (g n))
    (hc : ∀ n y, f n (g (n + 1) y) = g n (f (n + 1) y)) :
    Surjective (inducedMap f g hc) := by
  intro y
  let S : ℕ → Set (Limit f) :=
    fun n ↦ {x | projection f n (inducedMap f g hc x) = projection f n y}
  have hanti : Antitone S := by
    refine antitone_nat_of_succ_le fun n x hx ↦ ?_
    change projection f n _ = projection f n y
    rw [← bonding_projection, ← bonding_projection f n y]
    exact congrArg (f n) hx
  have hclosed (n : ℕ) : IsClosed (S n) :=
    isClosed_eq ((projection f n).continuous.comp (inducedMap f g hc).continuous)
      continuous_const
  have hne (n : ℕ) : (S n).Nonempty := by
    obtain ⟨z, hz⟩ := hg n (projection f n y)
    obtain ⟨x, rfl⟩ := surjective_projection f hsurj (n + 1) z
    exact ⟨x, hz⟩
  obtain ⟨x, hx⟩ := IsCompact.nonempty_iInter_of_directed_nonempty_isCompact_isClosed
    S hanti.directed_ge hne (fun n ↦ (hclosed n).isCompact) hclosed
  exact ⟨x, Subtype.ext (funext fun n ↦ mem_iInter.mp hx n)⟩

end Surjective

/-! ### Ladders of finite trees -/

/-- A ladder of finite trees: trees `G n` with two commuting families of vertex maps
`φ n, ψ n : V (n + 1) → V n`, each sending edges to vertices or edges and surjective on vertices
and on edges, with an edge in some tree. -/
structure SimplicialLadder where
  /-- The vertex types. -/
  V : ℕ → Type
  /-- The vertex types are finite. -/
  [instFintype : ∀ n, Fintype (V n)]
  /-- The vertex types have decidable equality. -/
  [instDecEq : ∀ n, DecidableEq (V n)]
  /-- The trees. -/
  G : ∀ n, SimpleGraph (V n)
  /-- Each graph is a tree. -/
  isTree : ∀ n, (G n).IsTree
  /-- The bonding vertex maps. -/
  φ : ∀ n, V (n + 1) → V n
  /-- The ladder vertex maps. -/
  ψ : ∀ n, V (n + 1) → V n
  /-- The bonding maps send edges to vertices or edges. -/
  φ_adj : ∀ n a b, (G (n + 1)).Adj a b → φ n a = φ n b ∨ (G n).Adj (φ n a) (φ n b)
  /-- The ladder maps send edges to vertices or edges. -/
  ψ_adj : ∀ n a b, (G (n + 1)).Adj a b → ψ n a = ψ n b ∨ (G n).Adj (ψ n a) (ψ n b)
  /-- The bonding maps are surjective on vertices. -/
  φ_surj : ∀ n, Surjective (φ n)
  /-- Every edge is the image of an edge under the bonding map. -/
  φ_edge : ∀ n c d, (G n).Adj c d → ∃ a b, (G (n + 1)).Adj a b ∧ φ n a = c ∧ φ n b = d
  /-- The ladder maps are surjective on vertices. -/
  ψ_surj : ∀ n, Surjective (ψ n)
  /-- Every edge is the image of an edge under the ladder map. -/
  ψ_edge : ∀ n c d, (G n).Adj c d → ∃ a b, (G (n + 1)).Adj a b ∧ ψ n a = c ∧ ψ n b = d
  /-- The bonding maps and the ladder maps commute. -/
  comm : ∀ n x, φ n (ψ (n + 1) x) = ψ n (φ (n + 1) x)
  /-- Some tree has an edge. -/
  nontrivial : ∃ n a b, (G n).Adj a b

namespace SimplicialLadder

attribute [instance] instFintype instDecEq

variable (L : SimplicialLadder)

/-- The vertex types of a ladder are nonempty, since trees are connected. -/
instance instNonemptyV (n : ℕ) : Nonempty (L.V n) := (L.isTree n).connected.nonempty

/-- The realizations of the trees of a ladder are connected. -/
instance instConnectedSpace (n : ℕ) : ConnectedSpace (Realization (L.G n)) :=
  connectedSpace_realization (L.isTree n).connected

/-- The coordinate spaces: the geometric realizations of the trees. -/
abbrev X (n : ℕ) : Type := Realization (L.G n)

/-- The bonding maps: the simplicial maps of the `φ n`. -/
def bond (n : ℕ) : C(L.X (n + 1), L.X n) := simplicialMap (L.φ n) (L.φ_adj n)

/-- The ladder maps: the simplicial maps of the `ψ n`. -/
def rung (n : ℕ) : C(L.X (n + 1), L.X n) := simplicialMap (L.ψ n) (L.ψ_adj n)

/-- The inverse limit of the realizations of the trees under the bonding maps. -/
abbrev Limit : Type := SequentialInverseLimit.Limit L.bond

/-- The bonding maps of a ladder are surjective. -/
theorem surjective_bond (n : ℕ) : Surjective (L.bond n) :=
  simplicialMap_surjective (L.φ_surj n) (L.φ_edge n)

/-- The ladder maps of a ladder are surjective. -/
theorem surjective_rung (n : ℕ) : Surjective (L.rung n) :=
  simplicialMap_surjective (L.ψ_surj n) (L.ψ_edge n)

/-- The bonding maps and the ladder maps of the realizations commute. -/
theorem bond_rung (n : ℕ) (y : L.X (n + 2)) :
    L.bond n (L.rung (n + 1) y) = L.rung n (L.bond (n + 1) y) := by
  refine Subtype.ext ?_
  change pushforward (L.φ n) (pushforward (L.ψ (n + 1)) y) =
    pushforward (L.ψ n) (pushforward (L.φ (n + 1)) y)
  rw [pushforward_pushforward, pushforward_pushforward]
  congr 1
  funext x
  exact L.comm n x

/-- The self-map of the limit induced by the ladder maps. -/
def map : C(L.Limit, L.Limit) := inducedMap L.bond L.rung L.bond_rung

/-- The inverse limit of a ladder is a tree-like continuum. -/
theorem isTreeLikeContinuum_limit :
    OpenProblems.Opit1GeneralContinuaAlgCp.IsTreeLikeContinuum L.Limit := by
  obtain ⟨n, a, b, hab⟩ := L.nontrivial
  have : Nontrivial (L.X n) := nontrivial_realization hab
  exact treeLike_limit L.bond L.surjective_bond (fun n ↦ hasTreeCovers_realization (L.isTree n))
    (surjective_projection L.bond L.surjective_bond n).nontrivial

/-- The self-map of the limit induced by the ladder maps is surjective. -/
theorem surjective_map : Surjective L.map :=
  surjective_inducedMap L.surjective_bond L.surjective_rung L.bond_rung

/-- The combinatorial condition excluding periodic points: for every `k > 0` there is a level `n`
at which the `k`-fold composite vertex maps `V (n + k) → V n` of the bonding maps and of the
ladder maps agree at no vertex and exchange the endpoints of no edge. -/
def NoPeriodicCondition : Prop :=
  ∀ k, 0 < k → ∃ n, (∀ v, vIter L.φ k n v ≠ vIter L.ψ k n v) ∧
    ∀ a b, (L.G (n + k)).Adj a b →
      ¬ (vIter L.φ k n a = vIter L.ψ k n b ∧ vIter L.φ k n b = vIter L.ψ k n a)

/-- Under `NoPeriodicCondition`, the self-map of the limit induced by the ladder maps has no
periodic point. -/
theorem not_periodic_map (hL : L.NoPeriodicCondition) (k : ℕ) (hk : 0 < k) (x : L.Limit) :
    (⇑L.map)^[k] x ≠ x := by
  refine not_periodic_inducedMap L.bond_rung (fun k hk ↦ ?_) x k hk
  obtain ⟨n, hv, he⟩ := hL k hk
  refine ⟨n, fun y hy ↦ ?_⟩
  have hφ := iter_simplicialMap (G := L.G) (h := L.φ) L.φ_adj k n
  have hψ := iter_simplicialMap (G := L.G) (h := L.ψ) L.ψ_adj k n
  have hy' : simplicialMap (vIter L.φ k n) (vIter_adj L.φ_adj k n) y =
      simplicialMap (vIter L.ψ k n) (vIter_adj L.ψ_adj k n) y := by
    rw [← hφ, ← hψ]
    exact hy
  rcases (exists_simplicialMap_eq_iff _ _).mp ⟨y, hy'⟩ with ⟨v, hv'⟩ | ⟨a, b, hab, h1, h2⟩
  · exact hv v hv'
  · exact he a b hab ⟨h1, h2⟩

/-- A ladder of finite trees satisfying `NoPeriodicCondition` gives negative answers to the three
catalogue forms of the periodic-point question for tree-like continua. -/
theorem not_all_three (hL : L.NoPeriodicCondition) :
    ¬ OpenProblems.PearlTopologyProceedings2.Lewis35EdwardsTreeLikeHomeoHasPeriodicPoint ∧
      ¬ OpenProblems.PearlTopologyProceedings2.Lewis35EdwardsTreeLikeSelfMapHasPeriodicPoint ∧
      ¬ OpenProblems.Opit1GeneralContinuaAlgCp.CookIngramLelekTreeLikePeriodicPoint :=
  PeriodicPoint.not_all_three_of_surjective_ppf ⟨L.Limit, inferInstance, L.map,
    L.isTreeLikeContinuum_limit, L.map.continuous, L.surjective_map,
    fun k hk x ↦ L.not_periodic_map hL k hk x⟩

end SimplicialLadder

end TopologyByExample.TreeLike
