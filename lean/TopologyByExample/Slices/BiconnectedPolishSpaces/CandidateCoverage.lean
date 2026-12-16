/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module
public import TopologyByExample.Prelude
public import TopologyByExample.Crosswalk.AssertDecl
public import TopologyByExample.Slices.Sparse
public import TopologyByExample.Slices.BiconnectedPolishSpaces.CandidateTable
public import TopologyByExample.Generated.StudyTheory
public import TopologyByExample.Theorems.DispersionPoint

/-!
Generated link between the Boolean coverage certificate and topology.

The generator was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/
-- Generated expressions and proof tables are not manually line-wrapped.
set_option linter.style.longLine false
-- Exhaustive finite tables and case proofs can exceed the hand-written declaration limit.
set_option linter.longDeclaration false
-- Per-command style linters for hand-written source are a large share of this module's cost.
set_option linter.dupNamespace false
set_option linter.unnecessarySeqFocus false
set_option linter.style.docString false
set_option linter.style.nameCheck false
set_option linter.internalConstructors false
set_option linter.tacticAnalysis false
set_option linter.overlappingInstances false
set_option linter.concreteInstances false
set_option linter.unusedDecidableInType false
set_option linter.unusedFintypeInType false
set_option linter.style.whitespace false
open TopologyByExample.Slices TopologyByExample.Slices.Sparse
set_option maxRecDepth 20000
public section
namespace TopologyByExample.Slices.BiconnectedPolishSpaces.Candidates
universe u
open Set Filter Topology Cardinal
-- Coordinate 0: 2-markov-menger
-- Coordinate 1: abelian-fundamental-group
-- Coordinate 2: abelian-homeomorphism-group
-- Coordinate 3: acyclic
-- Coordinate 4: admits-topological-group-structure
-- Coordinate 5: aleph-space
-- Coordinate 6: aleph-zero-space
-- Coordinate 7: alexandrov
-- Coordinate 8: almost-discrete
-- Coordinate 9: alpha-1-5
-- Coordinate 10: alpha-1
-- Coordinate 11: alpha-2
-- Coordinate 12: alpha-3
-- Coordinate 13: alpha-4
-- Coordinate 14: anticompact
-- Coordinate 15: arc-connected
-- Coordinate 16: artinian
-- Coordinate 17: aspherical
-- Coordinate 18: at-least-four-points
-- Coordinate 19: at-least-three-points
-- Coordinate 20: b-space
-- Coordinate 21: baire
-- Coordinate 22: basically-disconnected
-- Coordinate 23: below-measurable
-- Coordinate 24: biconnected
-- Coordinate 25: bihomogeneous
-- Coordinate 26: c-space
-- Coordinate 27: cardinality-2-to-c
-- Coordinate 28: cardinality-aleph-one
-- Coordinate 29: cardinality-at-most-2-to-c
-- Coordinate 30: cardinality-at-most-c
-- Coordinate 31: cardinality-c
-- Coordinate 32: cardinality-less-than-2-to-c
-- Coordinate 33: cardinality-less-than-c
-- Coordinate 34: cech-complete
-- Coordinate 35: cgwh
-- Coordinate 36: closed-discrete-continuum
-- Coordinate 37: closed-retracts
-- Coordinate 38: coherent
-- Coordinate 39: collectionwise-hausdorff
-- Coordinate 40: collectionwise-normal
-- Coordinate 41: compact-open-basis
-- Coordinate 42: compact-open-homeo-group
-- Coordinate 43: compact
-- Coordinate 44: complete-linearly-orderable
-- Coordinate 45: completely-metrizable
-- Coordinate 46: completely-normal-hausdorff
-- Coordinate 47: completely-normal
-- Coordinate 48: completely-regular
-- Coordinate 49: connected-quasicomponents
-- Coordinate 50: connected
-- Coordinate 51: contains-beta-nat
-- Coordinate 52: continuum-space
-- Coordinate 53: contractible
-- Coordinate 54: core-compact
-- Coordinate 55: corson-compact
-- Coordinate 56: cosmic
-- Coordinate 57: countable-chain-condition
-- Coordinate 58: countable-dense-homogeneous
-- Coordinate 59: countable-dimensional
-- Coordinate 60: countable-endomorphisms
-- Coordinate 61: countable-extent
-- Coordinate 62: countable-homeomorphism-group
-- Coordinate 63: countable-k-network
-- Coordinate 64: countable-network
-- Coordinate 65: countable-pi-character
-- Coordinate 66: countable-pi-weight
-- Coordinate 67: countable-sets-closed
-- Coordinate 68: countable-spread
-- Coordinate 69: countable-tightness
-- Coordinate 70: countable
-- Coordinate 71: countably-compact
-- Coordinate 72: countably-infinite
-- Coordinate 73: countably-metacompact
-- Coordinate 74: countably-paracompact
-- Coordinate 75: cozero-complemented
-- Coordinate 76: cut-point-space
-- Coordinate 77: cw-complex
-- Coordinate 78: d-space
-- Coordinate 79: density-at-most-c
-- Coordinate 80: developable
-- Coordinate 81: dieudonne-complete
-- Coordinate 82: dim-at-most-one
-- Coordinate 83: discrete
-- Coordinate 84: dispersion-free
-- Coordinate 85: door
-- Coordinate 86: dowker
-- Coordinate 87: dyadic
-- Coordinate 88: eberlein-compact
-- Coordinate 89: embeddable-in-euclidean-space
-- Coordinate 90: embeddable-in-real-line
-- Coordinate 91: embedded-arc-connected
-- Coordinate 92: embeds-in-w-group
-- Coordinate 93: empty-space-property
-- Coordinate 94: euler-characteristic-zero
-- Coordinate 95: extremally-disconnected
-- Coordinate 96: f-space
-- Coordinate 97: finite-cantor-bendixson-rank
-- Coordinate 98: finite-dimensional
-- Coordinate 99: finite-fundamental-group
-- Coordinate 100: finite-homeomorphism-group
-- Coordinate 101: finite
-- Coordinate 102: finitely-generated-fundamental-group
-- Coordinate 103: finitely-generated-homology
-- Coordinate 104: finitely-many-open-sets
-- Coordinate 105: finitely-many-orbits
-- Coordinate 106: first-countable
-- Coordinate 107: fixed-point-property
-- Coordinate 108: frechet-urysohn
-- Coordinate 109: fully-normal
-- Coordinate 110: fully-t4
-- Coordinate 111: functionally-hausdorff
-- Coordinate 112: gdelta-diagonal
-- Coordinate 113: gdelta-points
-- Coordinate 114: gdelta-space
-- Coordinate 115: go-space
-- Coordinate 116: h-space
-- Coordinate 117: has-closed-point
-- Coordinate 118: has-cofinite-topology
-- Coordinate 119: has-countable-dispersion-set
-- Coordinate 120: has-cut-point
-- Coordinate 121: has-dispersion-point
-- Coordinate 122: has-focal-point
-- Coordinate 123: has-generic-point
-- Coordinate 124: has-isolated-point
-- Coordinate 125: has-nontrivial-convergent-sequence
-- Coordinate 126: hemicompact
-- Coordinate 127: hereditarily-collectionwise-normal
-- Coordinate 128: hereditarily-connected
-- Coordinate 129: hereditarily-lindelof
-- Coordinate 130: hereditarily-paracompact
-- Coordinate 131: hereditarily-realcompact
-- Coordinate 132: hereditarily-separable
-- Coordinate 133: homeomorphism-fixed-point-property
-- Coordinate 134: homogeneous
-- Coordinate 135: hyperconnected
-- Coordinate 136: indiscrete
-- Coordinate 137: k-lindelof
-- Coordinate 138: k-menger
-- Coordinate 139: k-omega-1-space
-- Coordinate 140: k-omega-3-space
-- Coordinate 141: k-rothberger
-- Coordinate 142: k1-hausdorff
-- Coordinate 143: k1-space
-- Coordinate 144: k2-hausdorff
-- Coordinate 145: k2-space
-- Coordinate 146: k3-space
-- Coordinate 147: kc-space
-- Coordinate 148: kc-square
-- Coordinate 149: lc-one
-- Coordinate 150: lc
-- Coordinate 151: limit-point-compact
-- Coordinate 152: lindelof
-- Coordinate 153: linearly-orderable
-- Coordinate 154: locally-arc-connected
-- Coordinate 155: locally-compact
-- Coordinate 156: locally-connected
-- Coordinate 157: locally-contractible
-- Coordinate 158: locally-countable
-- Coordinate 159: locally-embedded-arc-connected
-- Coordinate 160: locally-euclidean-half-space
-- Coordinate 161: locally-euclidean
-- Coordinate 162: locally-finite
-- Coordinate 163: locally-half-line
-- Coordinate 164: locally-hausdorff
-- Coordinate 165: locally-metrizable
-- Coordinate 166: locally-n-euclidean-half-space
-- Coordinate 167: locally-n-euclidean
-- Coordinate 168: locally-one-euclidean
-- Coordinate 169: locally-orderable
-- Coordinate 170: locally-path-connected
-- Coordinate 171: locally-pseudometrizable
-- Coordinate 172: locally-relatively-compact
-- Coordinate 173: locally-simply-connected
-- Coordinate 174: markov-k-menger
-- Coordinate 175: markov-k-rothberger
-- Coordinate 176: markov-menger
-- Coordinate 177: markov-rothberger
-- Coordinate 178: menger
-- Coordinate 179: meta-lindelof
-- Coordinate 180: metacompact
-- Coordinate 181: metrizable
-- Coordinate 182: monotonically-normal
-- Coordinate 183: moore-space
-- Coordinate 184: noetherian
-- Coordinate 185: nondegenerate
-- Coordinate 186: normal-hausdorff
-- Coordinate 187: normal
-- Coordinate 188: nowhere-locally-compact
-- Coordinate 189: omega-bounded
-- Coordinate 190: omega-lindelof
-- Coordinate 191: omega-menger
-- Coordinate 192: omega-rothberger
-- Coordinate 193: open-components
-- Coordinate 194: open-orbits
-- Coordinate 195: open-path-components
-- Coordinate 196: ordinal-space
-- Coordinate 197: p-space
-- Coordinate 198: para-lindelof
-- Coordinate 199: paracompact
-- Coordinate 200: partition-topology
-- Coordinate 201: path-connected
-- Coordinate 202: perfectly-normal-t1
-- Coordinate 203: perfectly-normal
-- Coordinate 204: polish
-- Coordinate 205: proximal
-- Coordinate 206: pseudocompact
-- Coordinate 207: pseudometrizable
-- Coordinate 208: pseudonormal
-- Coordinate 209: pseudoradial
-- Coordinate 210: punctiform
-- Coordinate 211: quasi-sober
-- Coordinate 212: r0
-- Coordinate 213: r1
-- Coordinate 214: radial
-- Coordinate 215: rationally-acyclic
-- Coordinate 216: real-tvs-topology
-- Coordinate 217: realcompact
-- Coordinate 218: regular-hausdorff
-- Coordinate 219: regular
-- Coordinate 220: rigid
-- Coordinate 221: rothberger
-- Coordinate 222: scattered
-- Coordinate 223: scott
-- Coordinate 224: second-category
-- Coordinate 225: second-countable
-- Coordinate 226: semi-hausdorff
-- Coordinate 227: semilocally-contractible
-- Coordinate 228: semilocally-simply-connected
-- Coordinate 229: semimetrizable
-- Coordinate 230: semiregular
-- Coordinate 231: separable-compression
-- Coordinate 232: separable
-- Coordinate 233: sequential
-- Coordinate 234: sequentially-compact
-- Coordinate 235: sequentially-discrete
-- Coordinate 236: shrinking
-- Coordinate 237: sigma-compact
-- Coordinate 238: sigma-connected
-- Coordinate 239: sigma-locally-compact
-- Coordinate 240: sigma-locally-finite-base
-- Coordinate 241: sigma-locally-finite-k-network
-- Coordinate 242: sigma-locally-finite-network
-- Coordinate 243: sigma-relatively-compact
-- Coordinate 244: sigma-space
-- Coordinate 245: simply-connected
-- Coordinate 246: sober
-- Coordinate 247: spectral
-- Coordinate 248: stone-space
-- Coordinate 249: stonean
-- Coordinate 250: strategically-k-menger
-- Coordinate 251: strategically-k-rothberger
-- Coordinate 252: strategically-menger
-- Coordinate 253: strategically-rothberger
-- Coordinate 254: strongly-2-homogeneous
-- Coordinate 255: strongly-choquet
-- Coordinate 256: strongly-collectionwise-normal
-- Coordinate 257: strongly-connected
-- Coordinate 258: strongly-kc
-- Coordinate 259: strongly-locally-homogeneous
-- Coordinate 260: strongly-paracompact
-- Coordinate 261: strongly-zero-dimensional
-- Coordinate 262: submetacompact
-- Coordinate 263: submetrizable
-- Coordinate 264: subparacompact
-- Coordinate 265: subsingleton
-- Coordinate 266: symmetrizable
-- Coordinate 267: t-d
-- Coordinate 268: t0
-- Coordinate 269: t1
-- Coordinate 270: t2
-- Coordinate 271: topological-manifold-with-boundary
-- Coordinate 272: topological-manifold
-- Coordinate 273: toronto
-- Coordinate 274: torsion-free-fundamental-group
-- Coordinate 275: torsion-free-homology
-- Coordinate 276: torsion-homeomorphism-group
-- Coordinate 277: totally-disconnected
-- Coordinate 278: totally-path-disconnected
-- Coordinate 279: totally-separated
-- Coordinate 280: trivial-first-homology
-- Coordinate 281: tychonoff-space
-- Coordinate 282: ultraconnected
-- Coordinate 283: ultrametrizable
-- Coordinate 284: ultranormal
-- Coordinate 285: ultraparacompact
-- Coordinate 286: unique-path-class
-- Coordinate 287: unique-sequential-limits
-- Coordinate 288: uniquely-homogeneous
-- Coordinate 289: urysohn
-- Coordinate 290: van-douwen-d-space
-- Coordinate 291: w-space
-- Coordinate 292: weak-hausdorff
-- Coordinate 293: weakly-contractible
-- Coordinate 294: weakly-first-countable
-- Coordinate 295: weakly-infinite-dimensional
-- Coordinate 296: weakly-lindelof
-- Coordinate 297: weakly-locally-compact
-- Coordinate 298: weakly-locally-contractible
-- Coordinate 299: weakly-locally-simply-connected
-- Coordinate 300: weight-at-most-c
-- Coordinate 301: well-based
-- Coordinate 302: well-filtered
-- Coordinate 303: zero-dimensional
-- Coordinate 304: zero-set-f-space
-- Coordinate 305: ?nonempty
-- Coordinate 306: ?nontrivial
@[expose] section
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
/-- The topological proposition represented by each coordinate of the full Boolean theory. -/
def proposition (X : Type u) [TopologicalSpace X] (i : Fin 307) : Prop := TopologyByExample.Generated.StudyTheory.proposition X i
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
/-- The truth values of the full Boolean theory on a topological space. -/
noncomputable def topologyRow (X : Type u) [TopologicalSpace X] : Row 307 := TopologyByExample.Generated.StudyTheory.topologyRow X
end
private theorem satisfies3008 (X : Type u) [TopologicalSpace X] (h_amb : TopologyByExample.BiconnectedSpace X) : Satisfies [(⟨24, of_decide_eq_true rfl⟩, true)] (topologyRow X) :=
  Satisfies.singleton_true (P := proposition X) (h_amb)
private theorem satisfies3009 (X : Type u) [TopologicalSpace X] (h_amb : TopologicalSpace.IsCompletelyMetrizableSpace X) : Satisfies [(⟨45, of_decide_eq_true rfl⟩, true)] (topologyRow X) :=
  Satisfies.singleton_true (P := proposition X) (h_amb)
private theorem satisfies3010 (X : Type u) [TopologicalSpace X] (h_amb : TopologicalSpace.SeparableSpace X) : Satisfies [(⟨232, of_decide_eq_true rfl⟩, true)] (topologyRow X) :=
  Satisfies.singleton_true (P := proposition X) (h_amb)
private theorem satisfies3011 (X : Type u) [TopologicalSpace X] (h_amb : Nontrivial X) : Satisfies [(⟨185, of_decide_eq_true rfl⟩, true)] (topologyRow X) :=
  Satisfies.singleton_true (P := proposition X) (h_amb)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem topology_satisfies (X : Type u) [TopologicalSpace X] (h_amb_0 : TopologyByExample.BiconnectedSpace X) (h_amb_1 : TopologicalSpace.IsCompletelyMetrizableSpace X) (h_amb_2 : TopologicalSpace.SeparableSpace X) (h_amb_3 : Nontrivial X) : ∀ i, Satisfies (clauses i) (topologyRow X) := fun i ↦
  if h : i.val < 3008 then by
    rw [clauses, dite_eq_left h]
    exact TopologyByExample.Generated.StudyTheory.topology_satisfies X ⟨i.val, h⟩
  else if h0 : i.val < 3010 then if h1 : i.val < 3009 then Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h1) (Nat.not_lt.mp h)) : i = ⟨3008, of_decide_eq_true rfl⟩).symm (satisfies3008 X h_amb_0) else Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h0) (Nat.not_lt.mp h1)) : i = ⟨3009, of_decide_eq_true rfl⟩).symm (satisfies3009 X h_amb_1) else if h1 : i.val < 3011 then Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h1) (Nat.not_lt.mp h0)) : i = ⟨3010, of_decide_eq_true rfl⟩).symm (satisfies3010 X h_amb_2) else Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ i.isLt) (Nat.not_lt.mp h1)) : i = ⟨3011, of_decide_eq_true rfl⟩).symm (satisfies3011 X h_amb_3)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem topology_coverage (X : Type u) [TopologicalSpace X] (h_amb_0 : TopologyByExample.BiconnectedSpace X) (h_amb_1 : TopologicalSpace.IsCompletelyMetrizableSpace X) (h_amb_2 : TopologicalSpace.SeparableSpace X) (h_amb_3 : Nontrivial X) : ∃ j, (fun i ↦ topologyRow X (projection i)) = candidates j :=
  coverage (topologyRow X) (topology_satisfies X h_amb_0 h_amb_1 h_amb_2 h_amb_3)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
assert_standard_axioms topology_coverage
end TopologyByExample.Slices.BiconnectedPolishSpaces.Candidates
