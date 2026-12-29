# Reproducing the inventory

Use a clean checkout. Before the compiled pass, install the pinned
Mathlib cache as described in [Lean setup](../../lean/README.md#setup).
Run these commands from the repository root. The compiled survey
checks that the ordinary build is current.

```sh
uv run python tools/algebraic_topology.py --out work/topology-source
(cd lean && lake exe cache get && lake build --wfail)
uv run python tools/algebraic_topology.py --compiled --out work/topology-compiled
```

The [scanner](../../tools/algebraic_topology.py) uses tracked paths for Lean,
prose and software. The content and award loaders read the filesystem.
An untracked module in the build graph can also stop the compiled
pass. Module names are relative to the source roots in
[the Lake configuration](../../lean/lakefile.toml). For instance
`lean/Moise/DifferentialGeometry/Topology/PiecewiseLinear/ChartGluing.lean`
gives `DifferentialGeometry.Topology.PiecewiseLinear.ChartGluing`.
Check `git status --short` before and after the survey.
`manifest.json` records the mode, row counts and digests, with the
commit and a change flag for selected directories at each end. This
flag omits some paths including root files and `rust/`.
Use the CSV files for exploration. The site reads the canonical records.

## Reading the evidence

| Table | What one row means |
|---|---|
| `modules.csv` | A tracked Lean file, including files with no hits. Look at text and declaration evidence separately. |
| `declarations.csv` | A declaration with a match in its name, type or body. The three topic columns distinguish them. |
| `uses.csv` | One side of a compiled declaration with matching constant references. The references are a JSON array. |
| `questions.csv` | A catalogue question, with its statement name, status, possible survivor, solution names and three sources of topic evidence. |
| `properties.csv` | A tracked property and coverage counts over the spaces. |
| `profiles.csv` | A space’s signs and unknowns under its construction requirements. |
| `content.csv` | A matching record from the canonical catalogue. |
| `prose.csv` | A prose source selected for inspection. |
| `tools.csv` | A file on the software side of the survey. |

For a theorem, the type expresses what it says. References in the
proof can explain how it was obtained. For a definition the body
may itself be the statement of a question. An occurrence in a
namespace or generated helper name is weaker evidence. A homology
calculation in the proof of a fixed-point theorem does not make
the conclusion a homology calculation.

The [Lean reader](../../tools/lean_uses.lean) reads the local module
data, including the private part where the elaborator puts proofs
and auxiliary declarations. It reports constants in the type and
body separately. This is direct use. A lemma hidden behind another
lemma need not appear in the caller's row. The build graph selects
eligible modules, so an old artifact left from moving a proof
cannot silently enter the survey. Modules outside the graph retain
source evidence. A source hit has no authority to certify a proof.

The topic vocabulary deliberately separates algebraic invariants
from their interfaces. A path-connectedness value, a fixed-point
assertion or a manifold chart alone need not use algebraic topology.
A cover in a selection game need not be a covering space. A name
containing “Hurewicz” can refer to quite different mathematics.
Conversely a proof of an invariant can work entirely with a bespoke
combinatorial model. Use the terms to find candidates, then check
the declaration and construction. In particular, summing topic
counts double-counts overlaps.

## Coverage at `634f5ce85`

The tables describe this checkout. The [library guide](library.md)
and [questions](questions.md) also link to subsequent results on
[main at `f5e71b497`](https://github.com/DRMacIver/topology-by-example/commit/f5e71b49762054d3de966afda410cd434c82475e).
Those links come from a separate reading of the changed sources.
For counts on a later revision, rerun the scanner there.

The core topics are homotopy, fundamental groups, covering spaces,
homology, cohomology, CW cells and Lefschetz theory. The interface
topics are paths, fixed points, retracts, manifolds and polyhedra.
Core takes precedence when both are present.

### Lean

The compiled pass reads 518,514 local declarations, including
compiler-generated ones. Of these, 39,724 match a core topic and
22,087 match only interface topics. Another 24,299 matching declarations
come from source analysis. The 99,011 rows of `uses.csv` consist of
44,947 types and 54,064 bodies. A declaration can contribute both.

| Area | Files | Compiled | Core in declarations | Core in text |
|---|---:|---:|---:|---:|
| Main library | 8,694 | 8,687 | 1,768 | 1,876 |
| Questions and conditional results | 162 | 162 | 46 | 49 |
| Resolved questions | 3,052 | 3,052 | 205 | 273 |
| HilbertSmith | 126 | 126 | 94 | 104 |
| Farhangi | 196 | 196 | 0 | 4 |
| OAI | 3 | 3 | 0 | 1 |
| Vaught | 180 | 180 | 0 | 2 |
| Textbooks | 156 | 0 | 1 | 1 |
| Work in progress | 534 | 0 | 300 | 328 |
| Tools and tests | 11 | 0 | 0 | 0 |
| **Total** | **13,114** | **12,406** | **2,414** | **2,638** |

The last two columns count files. A declaration match uses the
available evidence for that file. All files get a text scan including
comments and module names. Where only source is available, declaration
parsing runs on files with topic hits. A blank declaration count means
no such inspection. The seven main-library files with source alone
are three parts of the finite $T_0$ development, `Slices.NatTable`
and three study certificate files. The separate textbook package
and work in progress have no compiled evidence in this inventory.

### Problems, canonical records and supporting material

Every one of the 11,689 questions has its statement indexed, and
every named award declaration was found. In compiled mode,
formal topic matching follows definitions and private helpers in
the `TopologyByExample` namespace used in the statement. External
constants are matched by name. The proof column follows auxiliaries
in the same module, omitting the question declarations themselves.
The source pass uses lexical evidence. Solution topics do not affect the scope
of a question. Thus one can search also for the 79 questions
outside the core with a core match in a recorded solution.

| Inventory | Core | Interface only | Other | Total |
|---|---:|---:|---:|---:|
| Questions | 675 | 1,913 | 9,101 | 11,689 |
| Matching canonical records | 6,562 | 4,539 | | 11,101 |
| Matching prose files | 388 | 308 | | 696 |
| Matching software files | 151 | 95 | | 246 |

Canonical records include individual values and results within a
space or family. A theorem can match by the properties it mentions,
its formal names or its text. There are 2,399 core theorem records.
The [guide to questions](questions.md) also covers open question
pages that are separate from the numbered catalogue.

Prose includes 421 files of notes, 145 monograph files and 97
journal files. The scanner reads the tracked Markdown, TeX, RST
and text sources outside `content/`, omitting this survey directory.
The software table covers Python, Rust, JavaScript and shell sources
other than the scanner and its tests. Both tables locate mentions,
including historical ones. For example, an old brief can describe
a different construction or a weaker preliminary result. Always
follow through to the corresponding current record.

### Profiles

There are 3,721 spaces without additional requirements and 159
with requirements. `+` and `-` are the two verified signs after
deduction, and `?` means that this computation establishes neither
sign. The `requires` column applies to the whole space. The
individual records in `content.csv` also retain case distinctions,
axioms and conditions. For example, [local path connectedness of
the cofinite row space](../../content/spaces/cofinite-rows-omega-one/locally-path-connected.md)
has two conditional answers and a question mark in the profile. `direct` counts matching signs recorded
directly with a Lean proof, already included in the sign totals.

| Property group | Tests | Yes | No | Unknown | Direct | Conditional yes | Conditional no | Conditional unknown | Conditional direct |
|---|---:|---:|---:|---:|---:|---:|---:|---:|---:|
| Homotopy | 10 | 9,384 | 17,792 | 10,034 | 595 | 191 | 1,091 | 308 | 2 |
| Fundamental groups | 9 | 14,718 | 9,731 | 9,040 | 642 | 678 | 541 | 212 | 0 |
| Homology and Euler characteristic | 6 | 6,682 | 9,850 | 5,794 | 795 | 274 | 536 | 144 | 1 |
| CW structure | 1 | 452 | 3,105 | 164 | 206 | 0 | 158 | 1 | 0 |
| Fixed points | 2 | 1,760 | 2,791 | 2,891 | 731 | 8 | 68 | 242 | 0 |
| Paths | 8 | 8,658 | 17,613 | 3,497 | 727 | 182 | 984 | 106 | 15 |
| Retracts | 1 | 2,259 | 878 | 584 | 43 | 135 | 5 | 19 | 3 |
| Manifolds | 7 | 842 | 23,692 | 1,513 | 30 | 4 | 1,092 | 17 | 1 |
| **Total** | **44** | **44,755** | **85,452** | **33,517** | **3,769** | **1,472** | **4,475** | **1,049** | **22** |

Read each total as a number of space–property pairs. For instance,
a single space can contribute nine affirmative values under
fundamental groups. Multiple spaces can realise the same assignment
in a particular study. Use the study certificates for counts of
distinct assignments.

## Two lookups

Run this Python example from the repository root after the compiled
survey. The first query starts with a question and follows its proof.
The second starts with desired signs and finds spaces.

```python
from pathlib import Path
import csv
import json

root = Path("work/topology-compiled")

def rows(name):
    with (root / f"{name}.csv").open(encoding="utf-8", newline="") as f:
        yield from csv.DictReader(f)

# Follow a solution into the library.
q = next(q for q in rows("questions") if q["id"] == "TBE-OP-11645")
print(q["file"], q["line"], q["state"])
for use in rows("uses"):
    if use["declaration"] in q["solutions"].split() and use["part"] == "body":
        print(use["module"], json.loads(use["references"]))

# Find CW examples separating the two fixed-point properties.
for p in rows("profiles"):
    if (not p["requires"] and p["cw-complex"] == "+"
            and p["fixed-point-property"] == "-"
            and p["homeomorphism-fixed-point-property"] == "+"):
        print(p["space"])
```

To inspect the answer, open the space page and follow the links to
the witnesses and property statements. Consult [verification of
the mathematical records](../../docs/verification.md) for the
independent checks against the compiled library. To reproduce the
study totals, run `uv run python -m topology_by_example.rows summary`
and compare the distinct assignments in the relevant witness file.
The full test suite includes study replay, content integrity and
the strict site build.

## Checks behind this snapshot

The snapshot above uses revision `634f5ce8587e79dd35f1848949b27f70daa75a74`.
The corresponding Git trees start with `0ae2b39620` for Lean,
`d494b7d79f` for content and `a257d01d5d` for data.
The full Lean build passed with warnings treated as errors. The
[original claim checker](../../tools/check_catalogue.lean) accepted
52,539 claims against the compiled library. All 5,824 decisions of
the six handwritten studies matched. The [award checker](../../tools/check_awards.py)
verified 9,246 claims, including the earlier awards.

On the survey machine one process could not map all the compiled
files at once. The checks used batches of the original claims,
retaining their indices so each was accounted for. The core and
the other subject and problem modules were linted with the
[project's batch driver](../../tools/lean_solution_lint.py) and
Lake. For the ordinary commands see [verification](../../docs/verification.md).
The [test suite for the scanner](../../tests/test_algebraic_topology.py)
covers the separation of statement and proof evidence, cyclic
dependencies, lexical ambiguities and profiles with conditions.

This note was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
