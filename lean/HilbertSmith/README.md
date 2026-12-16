# Hilbert–Smith for p-adic actions

The [catalogue proofs](../TopologyByExample/OpenProblems/Resolved/ExternalHilbertSmith.lean)
apply p-adic exclusion to the effective and free actions of TBE-OP-0028 and TBE-OP-0114.

The input theorem excludes a continuous faithful action of the additive group of p-adic
integers on a connected Hausdorff second-countable manifold without boundary. The group
in the catalogue is presented by compatible residues. [The residue presentation](../TopologyByExample/OpenProblems/Resolved/EncyclopediaAndHandbook.lean)
identifies these presentations by a homeomorphism preserving the group law.
[The action transport](../TopologyByExample/OpenProblems/Resolved/ExternalHilbertSmith.lean)
builds the charts from the given open neighbourhoods and transports the action.
Freeness implies effectiveness because the connected manifold is nonempty.

## Source and scope

* The [HSFormal snapshot](https://github.com/adbrw/HS_proof/tree/b75523f0036bc857f31620ee18af970151036311)
  supplies the proof of Theorem 1.1 of
  [*Integral tail signatures and the Hilbert–Smith conjecture*](https://github.com/adbrw/HS_proof/blob/b75523f0036bc857f31620ee18af970151036311/HSproof.pdf).
  The [project metadata](https://github.com/adbrw/HS_proof/blob/b75523f0036bc857f31620ee18af970151036311/formalization.yaml)
  describes the original AI-assisted work directed by A. Dabrowski.
  The [Apache 2.0 license](LICENSE) accompanies the port.
* The [Tau Ceti snapshot](https://github.com/TauCetiProject/TauCeti/tree/c7af81f021f76fa11afcd61c894e5fc861ab6e78)
  supplies the homology dependencies under its [Apache 2.0 license](TauCeti/LICENSE).
* The five Brouwer modules kept their source notices and the
  [MIT license](HSFormal/Brouwer/LICENSE) for harfe's work.

The 214 HSFormal and 56 Tau Ceti modules are the transitive source dependencies of
[the exclusion assembly](../TopologyByExample/Theorems/Consolidated/ExternalHilbertSmith.lean).
That file assembles the lower L-theory model, Newman's theorem and the pinch signature
calculation directly in the universe of the catalogue. This avoids importing the separate
reduction from locally compact groups to p-adic actions.

## Port and verification

The port keeps the repository's Lean and Mathlib pins. It adapts category endomorphisms
to the bundled API, updates matrix and topology lemmas, adjusts implicit arguments and
proofs, and removes redundant tactics and section assumptions. The imported libraries
use their own elaboration settings. The four application modules use the usual project
settings. No external Lake dependency is needed.

From `lean/`, run `lake build --wfail TopologyByExample.OpenProblems.Solutions.HilbertSmith.Results`.
In a file importing that module, `#print axioms TopologyByExample.HilbertSmith.effective`
and `#print axioms TopologyByExample.HilbertSmith.free` check the entire proof dependencies.

This port and the catalogue application were written by Codex (OpenAI's AI model) under
the direction of Lucas Wiman.
