# Topology in the membership language

This Lake package builds with the pinned Lean toolchain and no other packages.
In the TBE repository, run the following command from `lean/Foundations`.
In an exported archive, run it from the unpacked root.

```sh
lake build --wfail
```

The standalone package uses the same modules as TBE. To check the import
boundary or create a self-contained copy, run these commands at the TBE
repository root. Export requires a fresh output path.

```sh
python3 tools/lean_foundations.py --list
python3 tools/lean_foundations.py --export foundations.zip
```

## First proof

```lean
import TopologyByExample.Forcing.Logic

open TopologyByExample.Forcing
open MembershipModel.Topology

example : Provable AxiomSystem.zermeloWithoutFoundation.theory
    CantorSeqCompact.formula := by
  apply AxiomSystem.prove_zermelo
  intro M _ _ _ _ _ w hw
  exact (CantorSeqCompact.holds M).mpr ((onCantor_iff hw _).mpr (Cube.cantor_seqCompact hw))
```

The theory uses Extensionality, Pairing, Union, Power Set, Separation and
inductive Infinity. The proof works with an arbitrary membership relation.
The last line uses the model's own ω, power set and open sets. The
completeness theorem gives a Hilbert derivation. The objects in that
derivation are first-order formulas, including individual instances of
Separation. Lean's classical metatheory is separate from the assumptions
on the membership structure.

## Where to start

All paths below are module names under `TopologyByExample.Forcing.Logic`.

| Module | Start with |
| --- | --- |
| `Theory`, `Fragments` | `M.profile .choice`, `M.Has .separation`, `S.drop .foundation` |
| `Completeness`, `Supports` | `S.prove`, `S.Needs p a`, `AxiomSystem.minimal_fragment` |
| `Principles`, `Answers` | the fourteen questions, signed lists and choice profiles |
| `Compile`, `DefinitionTests` | `derive_membership` for declarations, `set_definable` for local proofs |
| `FiniteInduction`, `Recursion` | induction on internal finite sets and recursion into a fixed set |
| `CubeLaws` | `CubeSplitting.proof`, `CountableCubes.proof` |
| `CantorChoice` | `CantorTight.equivalence`, `CantorFrechet.equivalence` |
| `SwitchPrinciples` | changing Foundation while retaining answers to the fourteen questions |

The splitting criterion uses an indexed family. Repeated columns are
allowed. Converting a surjection onto its range to an injection back into
the index set would require a separate justification in a model without
Choice.

The transitive-model bridges and forcing constructions live in the main
TBE package. They apply theorems from this library. This standalone
target does not import those bridges.

Code is licensed under Apache 2.0. The file headers record authorship and
AI assistance.
