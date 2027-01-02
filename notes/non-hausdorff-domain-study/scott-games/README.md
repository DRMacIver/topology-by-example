# W-spaces, sequences and Scott sobriety

[First countability](../first-countable-scott-sobriety.md) makes a locally compact Scott dcpo
sober. How much can we weaken it?

* **Sequentiality does not suffice in ZFC.** There is a [bisequential example](SeqPacket/Proof.md)
  of cardinality $\mathfrak c$. One sequence converges to every point, yet no directed set meets
  all the dense height opens. The whole space is irreducible and has no generic point.
* **The W-space assertion is independent relative to ZFC.** This is the statement that every
  locally compact Scott dcpo which is a [W-space](../../../content/properties/w-space.md) is
  sober. Under $\mathrm{MA}(\aleph_1)$ a
  winning point in any core-compact Scott space has countable character. This recovers the
  [whole first-countable argument](Proof.md). A [Luzin set](Construction.md), in particular
  under CH, gives a locally compact Scott W dcpo that is neither sober nor Baire.
* **The universal W assertion is equivalent over ZFC to the question from
  [the quasi-Polish extension](../quasi-polish.md).** Does every first-countable locally
  compact Scott dcpo admit a convergent strong Choquet strategy? The
  [equivalence](Expanded.md) uses different spaces in the two directions. It makes all
  four conditional profiles in that study rise and fall together with failure of the W
  assertion.

## Where the winning strategy helps

At a fixed point $d$, the neighbourhood player can force a sequence of replies to converge
to $d$. Even countable sets of replies can be handled, by interleaving the tests coming
from their finite histories. The proof of [#3098](https://github.com/DRMacIver/topology-by-example/pull/3098)
also needs an order comparison at the end of a nested sequence of compact sets. A countable
local base forces every point of the intersection above $d$. The game controls the replies.
An intersection point can escape every list of replies chosen during the play.

This distinction is visible [inside the original proof](AnchorProof.md). Under the negative
hypothesis one can arrange legitimate neighbourhood refinements throughout, with the new
marks above $d$, while **no point of the compact intersection is above $d$**. Even choosing
each reply after seeing the current compact set and all the preceding ones can fail.

The [compact antichain argument](Cantor.md) and the [selection argument](Survivors.md)
describe what can still be recovered in ZFC. The [covering criterion](Equivalence.md)
explains why a failure at a single winning point suffices to produce a nonsober example.
See also [the bound from He's space](HeCardinal.md), the [CH construction](SequentialScott/Thin.md)
and [compact targets and the patch topology](Patch.md).

## Study and monograph

The calculations here are separate trials. They leave the 27-property study, its certificates
and the 23-property monograph unchanged.

| Trial | Outcome |
|---|---|
| [23 original properties plus W](study/Study.md) | 1,725 unconditional profiles and 28 independent |
| [27 properties plus W](study3112/Study.md) | 2,200 unconditional profiles and 32 independent |
| [Scott part with W and three convergence properties](studyConvergence/Study.md) | 673 unconditional, 32 independent, 139 impossible and 28 unclassified here |

W is the most informative single addition here. On core-compact Scott spaces, countable
tightness, sequentiality, Fréchet–Urysohn, strong Fréchet–Urysohn and bisequentiality are
[equivalent](Convergence.md). W distinguishes spaces even within this class. In particular,
the split interval gives a compact coherent sober example with a compact-open basis that
is strongly Fréchet–Urysohn and fails W.

For the monograph, the [sequence of peaks](SeqPacket/Proof.md) and the
[failed comparison](AnchorProof.md) fit beside the increasing choice theorem. A second
route starts from upper Vietoris neighbourhoods in the Smyth powerdomain. The
[diagonal of the split pair](Convergence.md) shows why countable bases at individual
points need not give a countable outer base at a compact set. Both arguments lead to
the compact tests for convergent strong Choquet play in [#3112](https://github.com/DRMacIver/topology-by-example/pull/3112).

## Lean entry points

The [proofs](../../../lean/TopologyByExample/Theorems/ScottGames) are part of the main
library. Declaration names below omit `TopologyByExample.`. The universal statements
quantify over Lean's `Type`. The order convention is $x\le y$ if $x\in\overline{\{y\}}$.

| Question | Declarations |
|---|---|
| Sequential example | [`SeqPacket.refutation`](../../../lean/TopologyByExample/Theorems/ScottGames/SeqPacket/Counterexample.lean), [`SeqPacket.bisequential`](../../../lean/TopologyByExample/Theorems/ScottGames/SeqPacket/Bisequential.lean), [`SeqPacket.Game.not_w`](../../../lean/TopologyByExample/Theorems/ScottGames/SeqPacket/Game.lean) |
| W and countable bases | [`ScottGame.Batches.point_iff_countable`](../../../lean/TopologyByExample/Theorems/ScottGames/ScottGame/Batches.lean), [`ScottGame.countable_at`](../../../lean/TopologyByExample/Theorems/ScottGames/ScottGame/Positive.lean) |
| Opposite hypotheses | [`ScottGame.Luzin.negative_of_luzin`](../../../lean/TopologyByExample/Theorems/ScottGames/ScottGame/LuzinExample.lean), [`ScottGame.sobrietySplit`](../../../lean/TopologyByExample/Theorems/ScottGames/ScottGame/Split.lean) |
| Original proof steps | [`WAnchors.Passage.plays`](../../../lean/TopologyByExample/Theorems/ScottGames/WAnchors/Adaptive.lean), [`WAnchors.stage_iff`](../../../lean/TopologyByExample/Theorems/ScottGames/WAnchors/Whole.lean) |
| Equivalences | [`ScottGame.equivalences`](../../../lean/TopologyByExample/Theorems/ScottGames/ScottGame/Equivalence.lean), [`ScottGame.choquet_iff` and `ScottGame.Study.twin_iff_bad`](../../../lean/TopologyByExample/Theorems/ScottGames/Expanded/Equivalence.lean) |
| Fréchet selection | [`ScottGame.Convergence.equivalent`](../../../lean/TopologyByExample/Theorems/ScottGames/Convergence/Equivalences.lean), [`ScottGame.External.locally_compact`](../../../lean/TopologyByExample/Theorems/ScottGames/Convergence/Local.lean) |
| Compact targets | [`ScottGame.Convergence.Split.counterexample`](../../../lean/TopologyByExample/Theorems/ScottGames/Convergence/Games.lean), [`ScottGame.Convergence.smyth_lattice_iff`](../../../lean/TopologyByExample/Theorems/ScottGames/Convergence/Targets.lean) |

The Lean results prove the implications with explicit set-theoretic hypotheses. The
project's consistency certificates for those hypotheses permit either answer even with
$\mathfrak c=2^{\aleph_1}=\aleph_2$. The inference of relative independence applies the
implications in models. There is no internal translation of the topology into first-order
ZFC. The profile counts use a separate finite check.

## Replaying the checks

With the pinned dependencies and Mathlib cache in place, run in Bash from `lean/`.

```bash
mapfile -t mods < <(find TopologyByExample/Theorems/ScottGames -name '*.lean' |
  sed 's|/|.|g; s/\.lean$//' | LC_ALL=C sort)
lake build --wfail "${mods[@]}"
lake env python3 ../tools/lean_solution_lint.py --only "${mods[@]}"
```

For a separate kernel replay, export the [selected declarations](declarations.txt) with
their dependencies. This needs about half a gigabyte of temporary disk space.

```bash
mapfile -t targets < ../notes/non-hausdorff-domain-study/scott-games/declarations.txt
out=$(mktemp -d)
lake env leanexport "${mods[@]}" -- "${targets[@]}" > "$out/proofs.ndjson"
lake env leanchecker --from-export "$out/proofs.ndjson"
```

From this note's directory, use Python without optimization.

```bash
python3 -B study/check.py
python3 -B study3112/check.py
python3 -B study3112/minimal.py
python3 -B studyConvergence/check.py
```

For the catalogue replay of the last two trials, run from the project root with the
project environment active.

```bash
n=notes/non-hausdorff-domain-study/scott-games
PYTHONPATH=src python -B "$n/study3112/check.py" --project
PYTHONPATH=src python -B "$n/studyConvergence/check.py" --project
```

The historical 23-property calculation has its own [pinned revision](study/Study.md).

The examples adapt the [rational-height construction](../../../content/spaces/he-dcpo/index.md)
from Zhengmao He, [*A locally compact dcpo is not Scott sober*](https://arxiv.org/abs/2612.04077).
The sequence proofs use [He and Zhang, Lemma 4.1](https://arxiv.org/abs/2610.17759).

This note was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
