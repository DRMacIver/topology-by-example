# Quadratic complex dynamics

This directory contains Lean source for four Apache-2.0 libraries used by
Topology by Example. The [catalogue proof](../TopologyByExample/Spaces/Mandelbrot/LocalConnectivity.lean)
and [applications](../TopologyByExample/Spaces/Mandelbrot/) are in the main
library. All builds use the project's own pinned Lean and Mathlib. No external
proof service, downloaded object file for these four libraries, paper PDF,
floating-point computation or audit script is an input to the proof.

## What to check

The short statement `TopologyByExample.mandelbrot_locallyConnected` uses the
standard topology on the complex plane and the subspace of parameters whose
critical orbit is bounded.

```lean
theorem mandelbrot_locallyConnected :
    LocallyConnectedSpace {c : ℂ | Bornology.IsBounded
      (Set.range fun n : ℕ ↦ (fun z : ℂ ↦ z ^ 2 + c)^[n] 0)}
```

In [QuadraticDynamics](../TopologyByExample/Theorems/ComplexDynamics/QuadraticDynamics.lean)
the same set is defined by membership of zero in the filled Julia set.
`mandelbrotSet_eq` identifies it with `MLC.M` by reflexivity.
[QuadraticCoordinates](../TopologyByExample/Theorems/ComplexDynamics/QuadraticCoordinates.lean)
proves the coordinate recurrence and the equivalence of boundedness with
a uniform bound on the sum of squares. This gives the homeomorphism used
for [both original open problems](../TopologyByExample/OpenProblems/Resolved/Mandelbrot.lean).

From the directory containing `lakefile.toml`, with the usual Mathlib cache
installed, the following command builds the proof and examples directly.

```sh
lake build --wfail MLC.Main \
  TopologyByExample.Spaces.Mandelbrot.LocalConnectivity \
  TopologyByExample.Spaces.Mandelbrot.Hyperbolicity \
  TopologyByExample.Spaces.Mandelbrot.RealCantor \
  TopologyByExample.OpenProblems.Resolved.Mandelbrot
```

The ordinary catalogue verifier checks claims against the compiled
declarations, invokes the Lean kernel on their applications and rejects
dependencies on axioms other than `propext`, `Classical.choice` and
`Quot.sound`. See [verification](../../docs/verification.md).

## From the audit to the proof

The starting point is the [audit of Manvir Jaswal's papers, release
audit-v1.0.0](https://github.com/elliotglazer/mlc-audit/tree/audit-v1.0.0),
commit `242eef79a65955d26c7975f92cfb57486daa4030`. The section on
[F 1.1 and F 4.3](https://github.com/elliotglazer/mlc-audit/blob/242eef79a65955d26c7975f92cfb57486daa4030/PROJECT.md)
separates the cases by the sequence of relative periods. Its references
identify the [main paper](https://doi.org/10.5281/zenodo.25506929),
[primitive estimates and supplement](https://doi.org/10.5281/zenodo.25506930),
[nearly neutral estimates](https://doi.org/10.5281/zenodo.25506946) and
[satellite estimates](https://doi.org/10.5281/zenodo.25506943).

There are two assemblies with **shared mathematical inputs**.
[MLC.Main](MLC/Main.lean) proves `MLC.mlc_unconditional` by
`Bus.mlc_of_wave waveBd`. The catalogue assembly independently combines
Kurik's estimates, tuning construction and rigidity lemmas.
[The general reduction](../TopologyByExample/Theorems/ComplexDynamics/TuningReduction.lean)
takes just the primitive and record estimates and uniqueness in the
bounded satellite case. It proves convergence of the diameters of the
nested copies for every infinite word. The lemmas on
[limits of nests](../TopologyByExample/Theorems/ComplexDynamics/TuningLimits.lean)
also yield continuous coding maps.

| Case in the audit | Lean proof used by the catalogue |
| --- | --- |
| Finitely renormalisable | The puzzle and transfer theorems give local connectivity outside a countable set via `Bd.yoc_countable`. The continuum lemma `Bd.lcAt_of_countable` removes the exceptions after both finite and infinite cases have been treated. |
| Infinitely many primitive levels | The [copy estimates](MLC/BdG.lean) and [shrinking lemmas](MLC/Shrink.lean) give arbitrarily small levels. Compactness and nesting turn uniqueness of the common point into convergence of diameters. |
| Eventually satellite, bounded relative periods | Kurik's wave bound gives the rigidity needed for the satellite tail via `Bus.dlfib_of_wave`. This replaces the use of Dudko and Lyubich's Theorem B in the audit. We make no claim here to formalise that theorem. |
| Eventually satellite, unbounded relative periods | Use strict record periods in the satellite tail and `shrink_satellite`. Uniform continuity restores the fixed prefix of any length by `Tuning.tendsto_diam_of_tail`. |
| From shrinking to local connectivity | The fibre criterion in `Bd.Out₀` applies to the unique point of each nest. Combining the cases gives `locallyConnectedSpace_mandelbrotSet`. |

[RenormalisationBoundary](../TopologyByExample/Theorems/ComplexDynamics/RenormalisationBoundary.lean)
uses the same shrinking theorem to put the all-repelling, infinite-orbit
locus on the boundary. Parameter puzzle pieces handle the nonrenormalisable
case. Preservation of centres under tuning handles finite prefixes.
The exceptional set of parameters with a repeated critical value is
countable. Approximation and the multiplier charts then show that every
interior component is attracting. The
[hyperbolicity results](../TopologyByExample/Spaces/Mandelbrot/Hyperbolicity.lean)
use this to prove density, and identify the expansion locus with the
complement of the boundary. This is a topological density statement.
The planar area of the boundary, almost-everywhere hyperbolicity and the
other conclusions of the papers are outside the scope of this verification.

## Source revisions and changes

* [MLC](MLC/) comes from Kaarel Kurik's
  [mandelbrot-mlc](https://github.com/KaarelKurik/mandelbrot-mlc/tree/1927e00ddc59c199d6968d699b3ab8f20c5e8296),
  commit `1927e00ddc59c199d6968d699b3ab8f20c5e8296`, [licence](LICENSE).
  His [map of the proof](https://github.com/KaarelKurik/mandelbrot-mlc/blob/1927e00ddc59c199d6968d699b3ab8f20c5e8296/lean/PLAN.md)
  explains the upstream filenames. His
  [formalisation record](https://github.com/KaarelKurik/mandelbrot-mlc/blob/1927e00ddc59c199d6968d699b3ab8f20c5e8296/lean/formalization.yaml)
  credits Claude Opus 5.5 and 5.6 for the upstream formalisation.
  We include the required proof modules only, leaving out the challenge
  template. We changed imports, adapted tactics, reducibility and Mathlib
  APIs, and split large files at mathematical boundaries while keeping
  the original module names as entry points. This includes the vertex,
  area, transport, hybrid chart and satellite arguments. In
  [TnOD](MLC/TnOD.lean) we factored out `return_in_letter` from the proof
  about centres. In [BdG](MLC/BdG.lean) we retain the rotation and cusp
  facts produced in the proof of the estimates. These support the real
  tuning and Cantor set applications. The extraction of the estimates
  also draws on [LyTop2](MLC/LyTop2.lean) and [BdE](MLC/BdE.lean).
  In [QSmallA](MLC/QSmallA.lean) we generalised the relative distance
  estimate from dilatation three to an arbitrary bound, retaining
  the original result as a special case. Our applications to Julia
  sets also use the motion extension [Slod.ext](MLC/SlodE.lean), the
  distortion estimate [BersR.motion_qc](MLC/BersRE.lean), and the
  composition rule [QcCompo.qcComp](MLC/QcCompB.lean).
* [TauCetiPlane](TauCetiPlane/) comes from
  [Tau Ceti](https://github.com/TauCetiProject/TauCeti/tree/e0e414ce57522ba17560057ad0d7f2edab91bf0c),
  commit `e0e414ce57522ba17560057ad0d7f2edab91bf0c`, [licence](LICENSE-TauCeti).
  This is the release for the pinned Lean version. We changed the module
  prefix, preserving declaration namespaces. Seven shared modules come
  from the [existing Tau Ceti library](../HilbertSmith/TauCeti/).
  Compatibility work includes reduced homology, zero-spheres,
  simple connectivity of covering spaces, path concatenation, convexity,
  the upper half-plane and matrix APIs. All required source is local.
* [NoWanderingDomains](NoWanderingDomains/) and [Carleson](Carleson/)
  use Kurik's [ported sources and change log](https://github.com/KaarelKurik/mandelbrot-mlc/tree/1927e00ddc59c199d6968d699b3ab8f20c5e8296/lean/ported).
  The original projects are Ziang Li and Yusheng Luo's
  [no-wandering-domains](https://github.com/will1491/no-wandering-domains/tree/0a6497b0cc9ed39a6a705bf013449635894b56d0)
  at `0a6497b0cc9ed39a6a705bf013449635894b56d0` ([licence](LICENSE-NoWanderingDomains))
  and [Carleson](https://github.com/fpvandoorn/carleson/tree/v4.33.0)
  at `v4.33.0` ([licence](LICENSE-Carleson)). We need the analysis
  and quasiconformal arguments, in particular the measurable Riemann
  mapping theorem, uniqueness, analytic dependence and Weyl regularity.
  Changes include conditional lemmas, explicit defining equations,
  measurability and integration APIs, estimates for continuous linear
  maps, and removal of duplicated results now supplied by Mathlib.

The port and the new catalogue assembly were written by Codex (OpenAI's
AI model) working under the direction of David R. MacIver. Existing
author and licence notices are retained. The cited checks of the
mathematics in this repository concern the Lean statements. They do not
certify every informal argument in the papers or the audit.

The source papers are 2026 preprints. Kurik's formalisation record and the
audit report no review by a human expert and no contact with the author of
the papers.

Some docstrings in [MLC](MLC/) keep upstream labels such as "OPEN INPUT",
"OPEN TARGET" and "ACCEPTED". They describe earlier stages of that project.
The final theorems have no such hypotheses. References there to
`notes-review/`, `ACCEPTED.md` and `CHANGES.md` are to files upstream that
are not included here.
