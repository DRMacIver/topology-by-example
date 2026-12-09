/-
Copyright (c) 2026 Lucas Wiman. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Lucas Wiman
-/
module

public import TopologyByExample.OpenProblems.Solutions.TbeOp3216.StoneCech

/-!
# Definitions for the transfer of `κ`-pseudocompactness along function-space maps

* `IsGKappa κ G`: `G` is the intersection of at most `κ` open sets.
* `GKappaMeets κ P`: every nonempty `G_κ`-subset of `StoneCech P` meets the image of `P`.
  For Tychonoff `P` and infinite `κ` this is equivalent to `κ`-pseudocompactness (a theorem of
  T. Retta, extending Hewitt's characterization of pseudocompactness; we prove what we use).
* `InA Φ n q K`, for a map `Φ : C_p(P) → C_p(Q)`, a point `q` of `StoneCech Q`, `n : ℕ` and a
  closed set `K ⊆ StoneCech P`: whenever the extensions of `f` and `g` differ by less than `1` on
  `K`, the extensions of `Φ f` and `Φ g` differ by at most `n` at `q`. This is the family
  `A_n(q)` of M. Krupski, *On κ-pseudocompactess and uniform homeomorphisms of function spaces*,
  arXiv:2211.13266, Section 2 (there `K` is compact; in `StoneCech P` this is the same).
* `supp Φ q`: the intersection of all `K` with `InA Φ n q K` for some `n` (Krupski's `K(y)`,
  extending Gul'ko's support).

This file was written by Claude (Anthropic's AI model) working under the direction of
Lucas Wiman (lucaswiman).
-/

@[expose] public section

open Set TopologyByExample.OpenProblems
open scoped Cardinal

namespace TopologyByExample.OpenProblems.Solutions.TbeOp3216

/-- `G` is a `G_κ`-set: the intersection of a family of at most `κ` open sets. -/
def IsGKappa (κ : Cardinal.{0}) {Z : Type} [TopologicalSpace Z] (G : Set Z) : Prop :=
  ∃ 𝒰 : Set (Set Z), (∀ U ∈ 𝒰, IsOpen U) ∧ #𝒰 ≤ κ ∧ G = ⋂₀ 𝒰

/-- Every nonempty `G_κ`-subset of the Stone–Čech compactification of `P` meets `P`. -/
def GKappaMeets (κ : Cardinal.{0}) (P : Type) [TopologicalSpace P] : Prop :=
  ∀ G : Set (StoneCech P), IsGKappa κ G → G.Nonempty → ∃ x : P, stoneCechUnit x ∈ G

variable {P Q : Type} [TopologicalSpace P] [TopologicalSpace Q]
  [PseudocompactSpace P] [PseudocompactSpace Q]

/-- Krupski's family `A_n(q)`: `K` is closed, and functions whose extensions differ by less than
`1` on `K` are sent by `Φ` to functions whose extensions differ by at most `n` at `q`. -/
def InA (Φ : CpSpace P → CpSpace Q) (n : ℕ) (q : StoneCech Q) (K : Set (StoneCech P)) : Prop :=
  IsClosed K ∧ ∀ f g : CpSpace P, (∀ x ∈ K, |ext f x - ext g x| < 1) →
    |ext (Φ f) q - ext (Φ g) q| ≤ n

/-- Krupski's family `A(q)`, the union of the `A_n(q)`. -/
def InAny (Φ : CpSpace P → CpSpace Q) (q : StoneCech Q) (K : Set (StoneCech P)) : Prop :=
  ∃ n, InA Φ n q K

/-- Krupski's support `K(q)`: the intersection of the family `A(q)`. -/
def supp (Φ : CpSpace P → CpSpace Q) (q : StoneCech Q) : Set (StoneCech P) :=
  ⋂₀ {K | InAny Φ q K}

end TopologyByExample.OpenProblems.Solutions.TbeOp3216
