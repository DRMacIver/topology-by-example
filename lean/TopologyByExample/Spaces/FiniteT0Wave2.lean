/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Slices.FiniteT0.DecideProfile

/-!
# Finite T₀ poset witnesses

Seven small finite posets with the upper-set topology (`FinitePoset.Code.Space`) realizing
connected finite T₀ property combinations (and, via disjoint unions with a point, their
disconnected counterparts):

* `FourPointYPoset`: `[1, 2, 7, 15]` (four points, `0, 1 < 2 < 3`).
* `FourPointChain`: `[1, 3, 7, 15]` (four-point chain `0 < 1 < 2 < 3`).
* `FourPointAsymmetricFork`: `[1, 3, 7, 9]` (four points, `0 < 1 < 2` and `0 < 3`).
* `FivePointRootedTree`: `[1, 3, 7, 11, 17]` (five points, `0 < 1 < 2, 3` and `0 < 4`).
* `FivePointDiamondWithLeaf`: `[1, 3, 5, 15, 17]` (five points, `0 < 1, 2 < 3` and `0 < 4`).
* `FivePointFence`: `[1, 2, 7, 10, 17]` (five-point fence `4 > 0 < 2 > 1 < 3`).
* `PointedFivePointFence`: `[1, 3, 5, 15, 21, 35]` (five-point fence with a bottom element `0`).

Each topological property is verified by kernel evaluation via `FinitePoset.Code.cheapCheck`.

This file was written by Gemini (Google's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public section

open TopologyByExample.FinitePoset

namespace TopologyByExample

/-! ### Four-point Y poset (`0, 1 < 2 < 3`) -/

/-- Code for the four-point Y poset (`0 < 2 < 3`, `1 < 2 < 3`). -/
def fourPointYPosetCode : Code := ⟨[1, 2, 7, 15], by decide +kernel⟩

/-- The four-point Y poset with the upper-set topology. -/
abbrev FourPointYPoset : Type := fourPointYPosetCode.Space

namespace FourPointYPoset

instance : Nonempty FourPointYPoset := ⟨⟨0, by decide⟩⟩

theorem hyperconnected : PreirreducibleSpace FourPointYPoset :=
  Code.holds_of_cheapCheck (p := .hyperconnected) (by decide +kernel)

theorem not_ultraconnected : ¬UltraconnectedSpace FourPointYPoset :=
  Code.not_holds_of_cheapCheck (p := .ultraconnected) (by decide +kernel)

theorem not_biconnected : ¬BiconnectedSpace FourPointYPoset :=
  Code.not_holds_of_cheapCheck (p := .biconnected) (by decide +kernel)

end FourPointYPoset

/-! ### Four-point chain (`0 < 1 < 2 < 3`) -/

/-- Code for the four-point chain (`0 < 1 < 2 < 3`). -/
def fourPointChainCode : Code := ⟨[1, 3, 7, 15], by decide +kernel⟩

/-- The four-point chain with the upper-set topology. -/
abbrev FourPointChain : Type := fourPointChainCode.Space

namespace FourPointChain

instance : Nonempty FourPointChain := ⟨⟨0, by decide⟩⟩

theorem hyperconnected : PreirreducibleSpace FourPointChain :=
  Code.holds_of_cheapCheck (p := .hyperconnected) (by decide +kernel)

theorem completelyNormal : CompletelyNormalSpace FourPointChain :=
  Code.holds_of_cheapCheck (p := .completelyNormal) (by decide +kernel)

theorem not_biconnected : ¬BiconnectedSpace FourPointChain :=
  Code.not_holds_of_cheapCheck (p := .biconnected) (by decide +kernel)

end FourPointChain

/-! ### Four-point asymmetric fork (`0 < 1 < 2`, `0 < 3`) -/

/-- Code for the four-point asymmetric fork (`0 < 1 < 2`, `0 < 3`). -/
def fourPointAsymmetricForkCode : Code := ⟨[1, 3, 7, 9], by decide +kernel⟩

/-- The four-point asymmetric fork with the upper-set topology. -/
abbrev FourPointAsymmetricFork : Type := fourPointAsymmetricForkCode.Space

namespace FourPointAsymmetricFork

instance : Nonempty FourPointAsymmetricFork := ⟨⟨0, by decide⟩⟩

theorem connected : PreconnectedSpace FourPointAsymmetricFork :=
  Code.holds_of_cheapCheck (p := .connected) (by decide +kernel)

theorem not_hyperconnected : ¬PreirreducibleSpace FourPointAsymmetricFork :=
  Code.not_holds_of_cheapCheck (p := .hyperconnected) (by decide +kernel)

theorem completelyNormal : CompletelyNormalSpace FourPointAsymmetricFork :=
  Code.holds_of_cheapCheck (p := .completelyNormal) (by decide +kernel)

theorem not_semiregular : ¬SemiregularSpace FourPointAsymmetricFork :=
  Code.not_holds_of_cheapCheck (p := .semiregular) (by decide +kernel)

theorem not_biconnected : ¬BiconnectedSpace FourPointAsymmetricFork :=
  Code.not_holds_of_cheapCheck (p := .biconnected) (by decide +kernel)

end FourPointAsymmetricFork

/-! ### Five-point rooted tree (`0 < 1 < 2, 3`, `0 < 4`) -/

/-- Code for the five-point rooted tree (`0 < 1 < 2`, `0 < 1 < 3`, `0 < 4`). -/
def fivePointRootedTreeCode : Code := ⟨[1, 3, 7, 11, 17], by decide +kernel⟩

/-- The five-point rooted tree with the upper-set topology. -/
abbrev FivePointRootedTree : Type := fivePointRootedTreeCode.Space

namespace FivePointRootedTree

instance : Nonempty FivePointRootedTree := ⟨⟨0, by decide⟩⟩

theorem connected : PreconnectedSpace FivePointRootedTree :=
  Code.holds_of_cheapCheck (p := .connected) (by decide +kernel)

theorem completelyNormal : CompletelyNormalSpace FivePointRootedTree :=
  Code.holds_of_cheapCheck (p := .completelyNormal) (by decide +kernel)

theorem semiregular : SemiregularSpace FivePointRootedTree :=
  Code.holds_of_cheapCheck (p := .semiregular) (by decide +kernel)

theorem not_biconnected : ¬BiconnectedSpace FivePointRootedTree :=
  Code.not_holds_of_cheapCheck (p := .biconnected) (by decide +kernel)

end FivePointRootedTree

/-! ### Five-point diamond with leaf (`0 < 1, 2 < 3`, `0 < 4`) -/

/-- Code for the five-point diamond with an extra maximal leaf (`0 < 1, 2 < 3`, `0 < 4`). -/
def fivePointDiamondWithLeafCode : Code := ⟨[1, 3, 5, 15, 17], by decide +kernel⟩

/-- The five-point diamond with leaf with the upper-set topology. -/
abbrev FivePointDiamondWithLeaf : Type := fivePointDiamondWithLeafCode.Space

namespace FivePointDiamondWithLeaf

instance : Nonempty FivePointDiamondWithLeaf := ⟨⟨0, by decide⟩⟩

theorem not_hyperconnected : ¬PreirreducibleSpace FivePointDiamondWithLeaf :=
  Code.not_holds_of_cheapCheck (p := .hyperconnected) (by decide +kernel)

theorem ultraconnected : UltraconnectedSpace FivePointDiamondWithLeaf :=
  Code.holds_of_cheapCheck (p := .ultraconnected) (by decide +kernel)

theorem not_completelyNormal : ¬CompletelyNormalSpace FivePointDiamondWithLeaf :=
  Code.not_holds_of_cheapCheck (p := .completelyNormal) (by decide +kernel)

theorem not_semiregular : ¬SemiregularSpace FivePointDiamondWithLeaf :=
  Code.not_holds_of_cheapCheck (p := .semiregular) (by decide +kernel)

end FivePointDiamondWithLeaf

/-! ### Five-point fence (`4 > 0 < 2 > 1 < 3`) -/

/-- Code for the five-point fence (`0 < 4`, `0 < 2`, `1 < 2`, `1 < 3`). -/
def fivePointFenceCode : Code := ⟨[1, 2, 7, 10, 17], by decide +kernel⟩

/-- The five-point fence with the upper-set topology. -/
abbrev FivePointFence : Type := fivePointFenceCode.Space

namespace FivePointFence

instance : Nonempty FivePointFence := ⟨⟨0, by decide⟩⟩

theorem connected : PreconnectedSpace FivePointFence :=
  Code.holds_of_cheapCheck (p := .connected) (by decide +kernel)

theorem not_ultraconnected : ¬UltraconnectedSpace FivePointFence :=
  Code.not_holds_of_cheapCheck (p := .ultraconnected) (by decide +kernel)

theorem semiregular : SemiregularSpace FivePointFence :=
  Code.holds_of_cheapCheck (p := .semiregular) (by decide +kernel)

end FivePointFence

/-! ### Pointed five-point fence (`0` below a five-point fence) -/

/-- Code for the pointed five-point fence (`0 < 1, 2`; `1 < 3, 5`; `2 < 3, 4`). -/
def pointedFivePointFenceCode : Code := ⟨[1, 3, 5, 15, 21, 35], by decide +kernel⟩

/-- The pointed five-point fence with the upper-set topology. -/
abbrev PointedFivePointFence : Type := pointedFivePointFenceCode.Space

namespace PointedFivePointFence

instance : Nonempty PointedFivePointFence := ⟨⟨0, by decide⟩⟩

theorem ultraconnected : UltraconnectedSpace PointedFivePointFence :=
  Code.holds_of_cheapCheck (p := .ultraconnected) (by decide +kernel)

theorem not_completelyNormal : ¬CompletelyNormalSpace PointedFivePointFence :=
  Code.not_holds_of_cheapCheck (p := .completelyNormal) (by decide +kernel)

theorem semiregular : SemiregularSpace PointedFivePointFence :=
  Code.holds_of_cheapCheck (p := .semiregular) (by decide +kernel)

end PointedFivePointFence

end TopologyByExample
