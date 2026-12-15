/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Slices.CompactHausdorff.AllWitnessRows
import TopologyByExample.Generated.ContentCheck

/-!
# Implications used to complete partial compact Hausdorff profiles

A compact Hausdorff space satisfies the following implications directly by the indicated
catalogue theorems. The auxiliary propositions include hypotheses outside the study such
as Lindelöfness. They can be eliminated by ordinary propositional reasoning.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

public section
namespace TopologyByExample.Slices.CompactHausdorff
open Witnesses Generated.ContentCheck TopologicalSpace Set Cardinal

/-- Necessary conditions on the 28 flags used in these constructions. -/
@[expose] def Compatible (r : Fin 28 → Bool) : Prop :=
  ∃ a : Fin 24 → Prop,
    -- basically-disconnected-connected-implies-strongly-connected
    (a 0 → r 27 = true → a 17) ∧
    -- cech-complete-perfectly-normal-implies-first-countable
    (a 1 → r 15 = true → r 7 = true) ∧
    -- closed-retracts-implies-t1
    (a 2 → a 20) ∧
    -- compact-hausdorff-implies-realcompact
    (a 3 → a 21 → a 12) ∧
    -- compact-implies-countably-compact
    (a 3 → a 5) ∧
    -- compact-implies-paracompact
    (a 3 → a 11) ∧
    -- compact-implies-sigma-compact
    (a 3 → a 16) ∧
    -- compact-implies-weakly-locally-compact
    (a 3 → a 23) ∧
    -- compact-scattered-implies-sequentially-compact
    (a 3 → r 19 = true → r 12 = true) ∧
    -- compact-t2-cardinality-at-most-c-implies-weight-at-most-c
    (a 3 → a 21 → r 2 = true → r 3 = true) ∧
    -- compact-t2-countable-implies-scattered
    (a 3 → a 21 → r 1 = true → r 19 = true) ∧
    -- compact-t2-frechet-urysohn-ccc-implies-cardinality-at-most-c
    (a 3 → a 21 → r 8 = true → r 6 = true → r 2 = true) ∧
    -- compact-t2-hereditarily-paracompact-implies-frechet-urysohn
    (a 3 → a 21 → r 16 = true → r 8 = true) ∧
    -- compact-t2-metrizable-zero-dimensional-implies-linearly-orderable
    (a 3 → a 21 → r 4 = true → r 20 = true → r 23 = true) ∧
    -- compact-t2-scattered-first-countable-implies-countable
    (a 3 → a 21 → r 19 = true → r 7 = true → r 1 = true) ∧
    -- completely-normal-connected-scattered-implies-strongly-connected
    (r 17 = true → r 27 = true → r 19 = true → a 17) ∧
    -- completely-regular-countable-chain-condition-implies-cozero-complemented
    (a 4 → r 6 = true → a 6) ∧
    -- completely-regular-implies-regular
    (a 4 → a 13) ∧
    -- completely-regular-t0-implies-functionally-hausdorff
    (a 4 → a 19 → a 7) ∧
    -- connected-zero-dimensional-implies-indiscrete
    (r 27 = true → r 20 = true → a 9) ∧
    -- contains-beta-nat-implies-not-cardinality-at-most-c
    (r 14 = true → r 2 = false) ∧
    -- contains-beta-nat-implies-not-completely-normal
    (r 14 = true → r 17 = false) ∧
    -- contains-beta-nat-implies-not-countable-tightness
    (r 14 = true → r 10 = false) ∧
    -- contains-beta-nat-implies-not-hereditarily-paracompact
    (r 14 = true → r 16 = false) ∧
    -- contains-beta-nat-implies-not-radial
    (r 14 = true → r 11 = false) ∧
    -- contains-beta-nat-implies-not-scattered
    (r 14 = true → r 19 = false) ∧
    -- contains-beta-nat-t2-implies-not-sequentially-compact
    (r 14 = true → a 21 → r 12 = false) ∧
    -- corson-compact-connected-linearly-orderable-implies-separable
    (r 26 = true → r 27 = true → r 23 = true → r 5 = true) ∧
    -- corson-compact-implies-frechet-urysohn
    (r 26 = true → r 8 = true) ∧
    -- corson-compact-separable-implies-metrizable
    (r 26 = true → r 5 = true → r 4 = true) ∧
    -- countable-implies-separable
    (r 1 = true → r 5 = true) ∧
    -- dyadic-countable-tightness-implies-metrizable
    (r 24 = true → r 10 = true → r 4 = true) ∧
    -- dyadic-implies-ccc
    (r 24 = true → r 6 = true) ∧
    -- dyadic-infinite-implies-has-nontrivial-convergent-sequence
    (r 24 = true → r 0 = false → r 13 = true) ∧
    -- eberlein-compact-ccc-implies-metrizable
    (r 25 = true → r 6 = true → r 4 = true) ∧
    -- eberlein-compact-implies-corson-compact
    (r 25 = true → r 26 = true) ∧
    -- extremally-disconnected-implies-f-space
    (r 21 = true → r 22 = true) ∧
    -- extremally-disconnected-semiregular-implies-zero-dimensional
    (r 21 = true → a 14 → r 20 = true) ∧
    -- extremally-disconnected-t2-implies-sequentially-discrete
    (r 21 = true → a 21 → a 15) ∧
    -- f-space-compact-t2-infinite-implies-contains-beta-nat
    (r 22 = true → a 3 → a 21 → r 0 = false → r 14 = true) ∧
    -- f-space-cozero-complemented-implies-basically-disconnected
    (r 22 = true → a 6 → a 0) ∧
    -- finite-implies-hereditarily-paracompact
    (r 0 = true → r 16 = true) ∧
    -- finite-t0-implies-scattered
    (r 0 = true → a 19 → r 19 = true) ∧
    -- finite-t1-implies-linearly-orderable
    (r 0 = true → a 20 → r 23 = true) ∧
    -- finite-t2-implies-dyadic
    (r 0 = true → a 21 → r 24 = true) ∧
    -- first-countable-ccc-hausdorff-cardinality
    (a 21 → r 6 = true → r 7 = true → r 2 = true) ∧
    -- first-countable-implies-frechet-urysohn
    (r 7 = true → r 8 = true) ∧
    -- first-countable-lindelof-cardinality
    (a 21 → r 7 = true → a 10 → r 2 = true) ∧
    -- frechet-urysohn-implies-radial
    (r 8 = true → r 11 = true) ∧
    -- frechet-urysohn-implies-sequential
    (r 8 = true → r 9 = true) ∧
    -- hereditarily-lindelof-implies-countable-chain-condition
    (a 8 → r 6 = true) ∧
    -- hereditarily-paracompact-t2-implies-completely-normal
    (r 16 = true → a 21 → r 17 = true) ∧
    -- hereditarily-separable-implies-countable-tightness
    (r 18 = true → r 10 = true) ∧
    -- hereditarily-separable-implies-separable
    (r 18 = true → r 5 = true) ∧
    -- indiscrete-implies-sequentially-compact
    (a 9 → r 12 = true) ∧
    -- lindelof-metrizable-implies-separable
    (r 4 = true → a 10 → r 5 = true) ∧
    -- lindelof-perfectly-normal-implies-hereditarily-lindelof
    (a 10 → r 15 = true → a 8) ∧
    -- linearly-orderable-implies-completely-normal
    (r 23 = true → r 17 = true) ∧
    -- linearly-orderable-implies-radial
    (r 23 = true → r 11 = true) ∧
    -- mazurkiewicz-sierpinski-countable-compact-t2-linearly-orderable
    (a 3 → a 21 → r 1 = true → r 23 = true) ∧
    -- metrizable-implies-first-countable
    (r 4 = true → r 7 = true) ∧
    -- metrizable-implies-hereditarily-paracompact
    (r 4 = true → r 16 = true) ∧
    -- paracompact-perfectly-normal-implies-hereditarily-paracompact
    (a 11 → r 15 = true → r 16 = true) ∧
    -- perfectly-normal-implies-completely-normal
    (r 15 = true → r 17 = true) ∧
    -- radial-countable-tightness-implies-frechet-urysohn
    (r 11 = true → r 10 = true → r 8 = true) ∧
    -- realcompact-implies-completely-regular
    (a 12 → a 4) ∧
    -- regular-implies-semiregular
    (a 13 → a 14) ∧
    -- scattered-weight-at-most-c-implies-cardinality-at-most-c
    (r 19 = true → r 3 = true → r 2 = true) ∧
    -- separable-implies-countable-chain-condition
    (r 5 = true → r 6 = true) ∧
    -- separable-regular-implies-weight-at-most-c
    (r 5 = true → a 13 → r 3 = true) ∧
    -- sequential-countably-compact-implies-sequentially-compact
    (r 9 = true → a 5 → r 12 = true) ∧
    -- sequential-implies-countable-tightness
    (r 9 = true → r 10 = true) ∧
    -- sequentially-compact-infinite-implies-has-nontrivial-convergent-sequence
    (r 12 = true → r 0 = false → r 13 = true) ∧
    -- sequentially-discrete-implies-not-has-nontrivial-convergent-sequence
    (a 15 → r 13 = false) ∧
    -- sequentially-discrete-sequentially-compact-implies-finite
    (a 15 → r 12 = true → r 0 = true) ∧
    -- sigma-compact-implies-lindelof
    (a 16 → a 10) ∧
    -- strongly-connected-functionally-hausdorff-implies-subsingleton
    (a 17 → a 7 → a 18) ∧
    -- t1-implies-t0
    (a 20 → a 19) ∧
    -- t2-implies-closed-retracts
    (a 21 → a 2) ∧
    -- t2-sequential-weight-at-most-c-implies-cardinality-at-most-c
    (a 21 → r 9 = true → r 3 = true → r 2 = true) ∧
    -- ultraparacompact-connected-t1-implies-subsingleton
    (a 22 → r 27 = true → a 20 → a 18) ∧
    -- weakly-locally-compact-t2-implies-cech-complete
    (a 23 → a 21 → a 1) ∧
    -- zero-dimensional-lindelof-implies-ultraparacompact
    (r 20 = true → a 10 → a 22) ∧
    -- subsingleton-characterisation
    (a 18 → r 2 = true) ∧
    -- subsingleton-characterisation
    (a 18 → r 17 = true) ∧
    -- subsingleton-characterisation
    (a 18 → r 14 = false) ∧
    -- subsingleton-characterisation
    (a 18 → r 6 = true) ∧
    -- ambient:compact
    (a 3) ∧
    -- ambient:t2
    (a 21)

set_option maxRecDepth 4096 in
set_option maxHeartbeats 2000000 in
-- Check the catalogue theorems at a common carrier.
theorem compatible (X : Type) [TopologicalSpace X] [CompactSpace X] [T2Space X] :
    Compatible (studyRow X) := by
  classical
  unfold Compatible
  simp only [studyRow, decide_eq_true_eq, decide_eq_false_iff_not]
  refine ⟨![TopologyByExample.BasicallyDisconnectedSpace X,
    TopologyByExample.CechCompleteSpace X,
    TopologyByExample.ClosedRetracts X,
    CompactSpace X,
    CompletelyRegularSpace X,
    CountablyCompactSpace X,
    TopologyByExample.CozeroComplementedSpace X,
    TopologyByExample.FunctionallyHausdorffSpace X,
    HereditarilyLindelofSpace X,
    IndiscreteTopology X,
    LindelofSpace X,
    ParacompactSpace X,
    TopologyByExample.RealcompactSpace X,
    RegularSpace X,
    TopologyByExample.SemiregularSpace X,
    TopologyByExample.SequentiallyDiscreteSpace X,
    SigmaCompactSpace X,
    TopologyByExample.StronglyConnectedSpace X,
    Subsingleton X,
    T0Space X,
    T1Space X,
    T2Space X,
    TopologyByExample.UltraparacompactSpace X,
    WeaklyLocallyCompactSpace X], ?_⟩
  exact ⟨@Theorems02.cert2173c9594cbbc131 X _,
    @Theorems00.certf71efe342ed569aa X _,
    @Theorems00.cert4aa62d98ec2c487b X _,
    @Theorems00.cert29ae2e47633b90a6 X _,
    @Theorems00.certb6be5c2e44fa657c X _,
    @Theorems03.certc1a1553b98308530 X _,
    @Theorems01.cert0ae563d356d975b1 X _,
    @Theorems01.cert8c79f2b09436b597 X _,
    @Theorems02.cert7c65a4c07f0d7737 X _,
    @Theorems01.cert472efd4dc516d8f5 X _,
    @Theorems01.cert1043ce50e7f8f632 X _,
    @Theorems02.cert5a35024bcc2d1827 X _,
    @Theorems03.certf289de0fac89e6bf X _,
    @Theorems00.cert44820e2327af5bab X _,
    @Theorems01.certb887136de17bca26 X _,
    @Theorems01.certdb74502dcdf975c4 X _,
    @Theorems03.certfafce0b82ba3ee0c X _,
    @Theorems02.certc149ff30aa521389 X _,
    @Theorems03.cert454c54509e9c0db9 X _,
    @Theorems03.certbd8b844fc1a42d88 X _,
    @Theorems01.cert41cd3dada0e8bd4e X _,
    @Theorems00.certe8b22ef981961e50 X _,
    @Theorems01.cert9922ce8ccde7a855 X _,
    @Theorems03.certd241eb18477137d4 X _,
    @Theorems02.certfe829fa1ed68c9a6 X _,
    @Theorems03.cert4c796034c37551ae X _,
    @Theorems02.cert7d09b99ed4b27a64 X _,
    @Theorems01.certe46dfd116e985872 X _,
    @Theorems00.cert6b0cea354dee1810 X _,
    @Theorems01.cert15f21a58d3e8e3ca X _,
    @Theorems01.cert25e6a051e48dc8e9 X _,
    @Theorems01.cert08e7d2047e3fac1a X _,
    @Theorems03.certcdf4ab1ac8a3bd2a X _,
    @Theorems01.cert9a8c4e49f9b4398c X _,
    @Theorems01.cert4d737957a73cc4a1 X _,
    @Theorems02.cert3d710c193efb70da X _,
    @Theorems01.cert11a8cbf3e9fc9ba7 X _,
    @Theorems01.cert927f96eed9770ced X _,
    @Theorems01.cert42cee557a63047b0 X _,
    @Theorems01.cert08eb0be304d2bf54 X _,
    @Theorems03.cert98bb205882d78691 X _,
    @Theorems00.certe740bf809b9b95be X _,
    @Theorems00.certe219722bd74a325e X _,
    @Theorems02.cert5cf902a0a883e989 X _,
    @Theorems01.cert030e71a697580acf X _,
    @Theorems03.cert7205e2d2b8d97880 X _,
    @Theorems00.certe22fea79863f6917 X _,
    @Theorems01.certbe2a6bf00eee06bd X _,
    @Theorems01.cert82f5dff6b0d6d38a X _,
    @Theorems00.certcfb9c48a2e25de6d X _,
    @Theorems02.cert919b6db2128e9a2d X _,
    @Theorems02.certbf7e21fdfe22c198 X _,
    @Theorems01.cert60071b6218796f1e X _,
    @Theorems02.certe263466fa7d45fa8 X _,
    @Theorems01.cert42922562bfaa7c3a X _,
    @Theorems00.cert2d4197cf0ef8e49e X _,
    @Theorems03.certc06ecc836708b466 X _,
    @Theorems02.cert540505e25d1f6527 X _,
    @Theorems00.certea927a5b98e9de75 X _,
    @Theorems01.cert1c0b9f07440d8385 X _,
    @Theorems02.cert116b9a1e38d6c9b3 X _,
    @Theorems00.cert7a9042797435f5ff X _,
    @Theorems00.cert7391b1858a6deb3f X _,
    @Theorems02.certd15746385a1fbec7 X _,
    @Theorems03.certf8989673172df7b7 X _,
    @Theorems02.cert71722ef59cdd9733 X _,
    @Theorems02.cert38bd674568569662 X _,
    @Theorems01.cert68373d371920ed77 X _,
    @Theorems02.cert04b2e09ce2d0ffd2 X _,
    @Theorems03.certedba9016f20af925 X _,
    @Theorems00.cert8b5550d8adbb229e X _,
    @Theorems02.certdc6b98e1cd3c8128 X _,
    @Theorems03.cert1847c3d894d75cc7 X _,
    @Theorems03.certa69bd642c37858cc X _,
    @Theorems01.certf48fa598a0941bc2 X _,
    @Theorems03.cert37363487ddd73744 X _,
    @Theorems02.certbc85af5473a16021 X _,
    @Theorems01.cert9ba74868f1fc7ea4 X _,
    @Theorems03.certd6df041a43fc08cf X _,
    @Theorems01.cert7b12d3427aff7660 X _,
    @Theorems02.cert1179a8f80ae50a5c X _,
    @Theorems02.certcc3133d7eec03c3c X _,
    @Theorems02.cert9b376ff2a7999145 X _,
    @Theorems01.cert16b9a94bd18876f5 X _,
    @Theorems01.cert0cbe1f194ce565ff X _,
    @Theorems01.certf4c56645b519bacf X _,
    @Theorems01.cert59abaab4f8a1b52e X _,
    (inferInstance : CompactSpace X),
    (inferInstance : T2Space X)⟩


/-- Completing a profile amounts to proving its coordinates. -/
theorem ext {r s : Fin 28 → Bool}
    (h : r 0 = s 0 ∧
      r 1 = s 1 ∧
      r 2 = s 2 ∧
      r 3 = s 3 ∧
      r 4 = s 4 ∧
      r 5 = s 5 ∧
      r 6 = s 6 ∧
      r 7 = s 7 ∧
      r 8 = s 8 ∧
      r 9 = s 9 ∧
      r 10 = s 10 ∧
      r 11 = s 11 ∧
      r 12 = s 12 ∧
      r 13 = s 13 ∧
      r 14 = s 14 ∧
      r 15 = s 15 ∧
      r 16 = s 16 ∧
      r 17 = s 17 ∧
      r 18 = s 18 ∧
      r 19 = s 19 ∧
      r 20 = s 20 ∧
      r 21 = s 21 ∧
      r 22 = s 22 ∧
      r 23 = s 23 ∧
      r 24 = s 24 ∧
      r 25 = s 25 ∧
      r 26 = s 26 ∧
      r 27 = s 27) : r = s := by
  obtain ⟨h0, h1, h2, h3, h4, h5, h6, h7, h8, h9, h10, h11, h12, h13, h14,
    h15, h16, h17, h18, h19, h20, h21, h22, h23, h24, h25, h26, h27⟩ := h
  funext i
  fin_cases i <;> assumption

end TopologyByExample.Slices.CompactHausdorff
