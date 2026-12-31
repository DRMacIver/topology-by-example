# Finite checks for the working arguments

[Further arguments](../README.md) · [Illustrated accounts](../illustrated/README.md)

These are small, self-contained calculations. They have no role in the site or the Lean build. Run the following commands from this directory with Python 3.10 or later. Keep assertions enabled. The Python files use only the standard library.

| Argument | What the check establishes | Run |
| --- | --- | --- |
| [A poset of size ten](../arguments/102.md#102-retract) | Searches for a fixed-point-free monotone map of the poset and checks the retract and the map on all 55 unordered pairs. The [Lean proof](../../../../lean/TopologyByExample/Theorems/SymmetricSquareFixedPoints.lean) is independent of the computation. | `python3 102-replay.py` |
| [Collapsing a double](../arguments/153.md#153-certificate) | Reconstructs both copies and verifies the free face and coface at every step of the [collapse](153-double.tsv). The obstruction for just one copy is a separate argument. | `python3 replay153.py` |
| [Flat three-tori](../arguments/240.md#240-three) | Checks the equality patterns in the seven-point lemma. | `python3 240-replay.py` |
| [A Koch arc](../arguments/242.md#242-threshold) | Replays integer bounds for the threshold calculation. The [projection note](../illustrated/koch.tex) explains the analytic error estimates. | `python3 242-replay.py` |
| [Inscribed polyhedra](../arguments/337.md#337-annulus) | Checks the two-ended Delaunay drawings and the terminal assignments for successive versions of the construction. The [last drawing](../arguments/337.md#337-six) has 31 vertices. | `python3 337-replay.py` |
| [Carpet drawings](../arguments/346.md#346-folds) | Tests a particular lattice scheme. Its failure leaves other drawings possible. | `python3 346-replay.py` |
| [Repeated edge lengths](../arguments/350.md#350-repeat) | Checks the small determinants and arithmetic estimates in the argument. | `python3 350-repeat.py` |
| [Unit trees](../arguments/350.md#350-unit) | Compares the five saved pairs by exact arithmetic. In every case the three-point means differ. | `python3 350-compare.py < 350-pairs.tsv` |

## Two searches

Use a C++20 compiler with unsigned 128-bit integers, such as GCC on 64-bit Linux. These commands keep the outputs outside the source tree.

```sh
bin=$(mktemp -d)
g++ -std=c++20 -O3 102-search.cpp -o "$bin/posets"
"$bin/posets" 9
g++ -std=c++20 -O3 350-search.cpp -o "$bin/trees"
"$bin/trees" 18 > "$bin/counts.tsv"
head -n 18 350-runs.tsv | diff -u - "$bin/counts.tsv"
```

The [poset search](102-search.cpp) stops with exit status 2 on finding a counterexample. Run `"$bin/posets" 10` to see the first one. The [enumeration argument](../arguments/102.md#102-search) explains the filters and why the output counts presentations. Minimality is a separate computational question.

The [tree search](350-search.cpp) compares two evaluations of a weighted subtree count. Equality calls for a further comparison. The [recorded counts](350-runs.tsv) and [tied pairs](350-pairs.tsv) were reproduced through 27 vertices, a total of 1,198,738,055 trees. The short run above checks through 18 vertices, before the first tie at 23. Replaying the [full search](../arguments/350.md#350-unit) uses about 6 GB at the last size. These checks concern finite unit trees. They leave the reconstruction problem for arbitrary metric trees undecided.

Written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
