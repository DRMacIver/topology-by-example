/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module
public import TopologyByExample.Prelude
public import TopologyByExample.Crosswalk.AssertDecl
public import TopologyByExample.Slices.Sparse
public import TopologyByExample.Slices.CompactConnectedCWComplexes.CandidateTable
public import TopologyByExample.Generated.StudyTheory
public import TopologyByExample.Theorems.CWComplexProperties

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
namespace TopologyByExample.Slices.CompactConnectedCWComplexes.Candidates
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
-- Coordinate 84: door
-- Coordinate 85: dowker
-- Coordinate 86: dyadic
-- Coordinate 87: eberlein-compact
-- Coordinate 88: embeddable-in-euclidean-space
-- Coordinate 89: embeddable-in-real-line
-- Coordinate 90: embedded-arc-connected
-- Coordinate 91: embeds-in-w-group
-- Coordinate 92: empty-space-property
-- Coordinate 93: euler-characteristic-zero
-- Coordinate 94: extremally-disconnected
-- Coordinate 95: f-space
-- Coordinate 96: finite-cantor-bendixson-rank
-- Coordinate 97: finite-dimensional
-- Coordinate 98: finite-fundamental-group
-- Coordinate 99: finite-homeomorphism-group
-- Coordinate 100: finite
-- Coordinate 101: finitely-generated-fundamental-group
-- Coordinate 102: finitely-generated-homology
-- Coordinate 103: finitely-many-open-sets
-- Coordinate 104: finitely-many-orbits
-- Coordinate 105: first-countable
-- Coordinate 106: fixed-point-property
-- Coordinate 107: frechet-urysohn
-- Coordinate 108: fully-normal
-- Coordinate 109: fully-t4
-- Coordinate 110: functionally-hausdorff
-- Coordinate 111: gdelta-diagonal
-- Coordinate 112: gdelta-points
-- Coordinate 113: gdelta-space
-- Coordinate 114: go-space
-- Coordinate 115: h-space
-- Coordinate 116: has-closed-point
-- Coordinate 117: has-cofinite-topology
-- Coordinate 118: has-countable-dispersion-set
-- Coordinate 119: has-cut-point
-- Coordinate 120: has-dispersion-point
-- Coordinate 121: has-focal-point
-- Coordinate 122: has-generic-point
-- Coordinate 123: has-isolated-point
-- Coordinate 124: has-nontrivial-convergent-sequence
-- Coordinate 125: hemicompact
-- Coordinate 126: hereditarily-collectionwise-normal
-- Coordinate 127: hereditarily-connected
-- Coordinate 128: hereditarily-lindelof
-- Coordinate 129: hereditarily-paracompact
-- Coordinate 130: hereditarily-realcompact
-- Coordinate 131: hereditarily-separable
-- Coordinate 132: homeomorphism-fixed-point-property
-- Coordinate 133: homogeneous
-- Coordinate 134: hyperconnected
-- Coordinate 135: indiscrete
-- Coordinate 136: k-lindelof
-- Coordinate 137: k-menger
-- Coordinate 138: k-omega-1-space
-- Coordinate 139: k-omega-3-space
-- Coordinate 140: k-rothberger
-- Coordinate 141: k1-hausdorff
-- Coordinate 142: k1-space
-- Coordinate 143: k2-hausdorff
-- Coordinate 144: k2-space
-- Coordinate 145: k3-space
-- Coordinate 146: kc-space
-- Coordinate 147: kc-square
-- Coordinate 148: lc-one
-- Coordinate 149: lc
-- Coordinate 150: limit-point-compact
-- Coordinate 151: lindelof
-- Coordinate 152: linearly-orderable
-- Coordinate 153: locally-arc-connected
-- Coordinate 154: locally-compact
-- Coordinate 155: locally-connected
-- Coordinate 156: locally-contractible
-- Coordinate 157: locally-countable
-- Coordinate 158: locally-embedded-arc-connected
-- Coordinate 159: locally-euclidean-half-space
-- Coordinate 160: locally-euclidean
-- Coordinate 161: locally-finite
-- Coordinate 162: locally-half-line
-- Coordinate 163: locally-hausdorff
-- Coordinate 164: locally-metrizable
-- Coordinate 165: locally-n-euclidean-half-space
-- Coordinate 166: locally-n-euclidean
-- Coordinate 167: locally-one-euclidean
-- Coordinate 168: locally-orderable
-- Coordinate 169: locally-path-connected
-- Coordinate 170: locally-pseudometrizable
-- Coordinate 171: locally-relatively-compact
-- Coordinate 172: locally-simply-connected
-- Coordinate 173: markov-k-menger
-- Coordinate 174: markov-k-rothberger
-- Coordinate 175: markov-menger
-- Coordinate 176: markov-rothberger
-- Coordinate 177: menger
-- Coordinate 178: meta-lindelof
-- Coordinate 179: metacompact
-- Coordinate 180: metrizable
-- Coordinate 181: monotonically-normal
-- Coordinate 182: moore-space
-- Coordinate 183: noetherian
-- Coordinate 184: normal-hausdorff
-- Coordinate 185: normal
-- Coordinate 186: nowhere-locally-compact
-- Coordinate 187: omega-bounded
-- Coordinate 188: omega-lindelof
-- Coordinate 189: omega-menger
-- Coordinate 190: omega-rothberger
-- Coordinate 191: open-components
-- Coordinate 192: open-orbits
-- Coordinate 193: open-path-components
-- Coordinate 194: ordinal-space
-- Coordinate 195: p-space
-- Coordinate 196: para-lindelof
-- Coordinate 197: paracompact
-- Coordinate 198: partition-topology
-- Coordinate 199: path-connected
-- Coordinate 200: perfectly-normal-t1
-- Coordinate 201: perfectly-normal
-- Coordinate 202: polish
-- Coordinate 203: proximal
-- Coordinate 204: pseudocompact
-- Coordinate 205: pseudometrizable
-- Coordinate 206: pseudonormal
-- Coordinate 207: pseudoradial
-- Coordinate 208: punctiform
-- Coordinate 209: quasi-sober
-- Coordinate 210: r0
-- Coordinate 211: r1
-- Coordinate 212: radial
-- Coordinate 213: rationally-acyclic
-- Coordinate 214: real-tvs-topology
-- Coordinate 215: realcompact
-- Coordinate 216: regular-hausdorff
-- Coordinate 217: regular
-- Coordinate 218: rigid
-- Coordinate 219: rothberger
-- Coordinate 220: scattered
-- Coordinate 221: scott
-- Coordinate 222: second-category
-- Coordinate 223: second-countable
-- Coordinate 224: semi-hausdorff
-- Coordinate 225: semilocally-contractible
-- Coordinate 226: semilocally-simply-connected
-- Coordinate 227: semimetrizable
-- Coordinate 228: semiregular
-- Coordinate 229: separable-compression
-- Coordinate 230: separable
-- Coordinate 231: sequential
-- Coordinate 232: sequentially-compact
-- Coordinate 233: sequentially-discrete
-- Coordinate 234: shrinking
-- Coordinate 235: sigma-compact
-- Coordinate 236: sigma-connected
-- Coordinate 237: sigma-locally-compact
-- Coordinate 238: sigma-locally-finite-base
-- Coordinate 239: sigma-locally-finite-k-network
-- Coordinate 240: sigma-locally-finite-network
-- Coordinate 241: sigma-relatively-compact
-- Coordinate 242: sigma-space
-- Coordinate 243: simply-connected
-- Coordinate 244: sober
-- Coordinate 245: spectral
-- Coordinate 246: stone-space
-- Coordinate 247: stonean
-- Coordinate 248: strategically-k-menger
-- Coordinate 249: strategically-k-rothberger
-- Coordinate 250: strategically-menger
-- Coordinate 251: strategically-rothberger
-- Coordinate 252: strongly-2-homogeneous
-- Coordinate 253: strongly-choquet
-- Coordinate 254: strongly-collectionwise-normal
-- Coordinate 255: strongly-connected
-- Coordinate 256: strongly-kc
-- Coordinate 257: strongly-locally-homogeneous
-- Coordinate 258: strongly-paracompact
-- Coordinate 259: strongly-zero-dimensional
-- Coordinate 260: submetacompact
-- Coordinate 261: submetrizable
-- Coordinate 262: subparacompact
-- Coordinate 263: subsingleton
-- Coordinate 264: symmetrizable
-- Coordinate 265: t-d
-- Coordinate 266: t0
-- Coordinate 267: t1
-- Coordinate 268: t2
-- Coordinate 269: topological-manifold-with-boundary
-- Coordinate 270: topological-manifold
-- Coordinate 271: toronto
-- Coordinate 272: torsion-free-fundamental-group
-- Coordinate 273: torsion-free-homology
-- Coordinate 274: torsion-homeomorphism-group
-- Coordinate 275: totally-disconnected
-- Coordinate 276: totally-path-disconnected
-- Coordinate 277: totally-separated
-- Coordinate 278: trivial-first-homology
-- Coordinate 279: tychonoff-space
-- Coordinate 280: ultraconnected
-- Coordinate 281: ultrametrizable
-- Coordinate 282: ultranormal
-- Coordinate 283: ultraparacompact
-- Coordinate 284: unique-path-class
-- Coordinate 285: unique-sequential-limits
-- Coordinate 286: uniquely-homogeneous
-- Coordinate 287: urysohn
-- Coordinate 288: w-space
-- Coordinate 289: weak-hausdorff
-- Coordinate 290: weakly-contractible
-- Coordinate 291: weakly-first-countable
-- Coordinate 292: weakly-infinite-dimensional
-- Coordinate 293: weakly-lindelof
-- Coordinate 294: weakly-locally-compact
-- Coordinate 295: weakly-locally-contractible
-- Coordinate 296: weakly-locally-simply-connected
-- Coordinate 297: weight-at-most-c
-- Coordinate 298: well-based
-- Coordinate 299: well-filtered
-- Coordinate 300: zero-dimensional
-- Coordinate 301: zero-set-f-space
-- Coordinate 302: ?nonempty
-- Coordinate 303: ?nontrivial
@[expose] section
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
/-- The topological proposition represented by each coordinate of the full Boolean theory. -/
def proposition (X : Type u) [TopologicalSpace X] (i : Fin 304) : Prop := TopologyByExample.Generated.StudyTheory.proposition X i
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
/-- The truth values of the full Boolean theory on a topological space. -/
noncomputable def topologyRow (X : Type u) [TopologicalSpace X] : Row 304 := TopologyByExample.Generated.StudyTheory.topologyRow X
end
private theorem satisfies1789 (X : Type u) [TopologicalSpace X] (h_amb : TopologyByExample.CWComplexSpace X) : Satisfies [(⟨77, of_decide_eq_true rfl⟩, true)] (topologyRow X) :=
  Satisfies.singleton_true (P := proposition X) (h_amb)
private theorem satisfies1790 (X : Type u) [TopologicalSpace X] (h_amb : PreconnectedSpace X) : Satisfies [(⟨50, of_decide_eq_true rfl⟩, true)] (topologyRow X) :=
  Satisfies.singleton_true (P := proposition X) (h_amb)
private theorem satisfies1791 (X : Type u) [TopologicalSpace X] (h_amb : CompactSpace X) : Satisfies [(⟨43, of_decide_eq_true rfl⟩, true)] (topologyRow X) :=
  Satisfies.singleton_true (P := proposition X) (h_amb)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem topology_satisfies (X : Type u) [TopologicalSpace X] (h_amb_0 : TopologyByExample.CWComplexSpace X) (h_amb_1 : PreconnectedSpace X) (h_amb_2 : CompactSpace X) : ∀ i, Satisfies (clauses i) (topologyRow X) := fun i ↦
  if h : i.val < 1789 then by
    rw [clauses, dite_eq_left h]
    exact TopologyByExample.Generated.StudyTheory.topology_satisfies X ⟨i.val, h⟩
  else if h0 : i.val < 1790 then Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h0) (Nat.not_lt.mp h)) : i = ⟨1789, of_decide_eq_true rfl⟩).symm (satisfies1789 X h_amb_0) else if h1 : i.val < 1791 then Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h1) (Nat.not_lt.mp h0)) : i = ⟨1790, of_decide_eq_true rfl⟩).symm (satisfies1790 X h_amb_1) else Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ i.isLt) (Nat.not_lt.mp h1)) : i = ⟨1791, of_decide_eq_true rfl⟩).symm (satisfies1791 X h_amb_2)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem topology_coverage (X : Type u) [TopologicalSpace X] (h_amb_0 : TopologyByExample.CWComplexSpace X) (h_amb_1 : PreconnectedSpace X) (h_amb_2 : CompactSpace X) : ∃ j, (fun i ↦ topologyRow X (projection i)) = candidates j :=
  coverage (topologyRow X) (topology_satisfies X h_amb_0 h_amb_1 h_amb_2)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
assert_standard_axioms topology_coverage
end TopologyByExample.Slices.CompactConnectedCWComplexes.Candidates
