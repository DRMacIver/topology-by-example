# Notebook: the fan criterion in Lean (cell 12 with a Souslin tree)

Target: not A and not B in the rows over `exists_noPartition_tree` (power T, plain T).
Mathematics: `property-B-check-12.md`, sections 3 and 4. Started 23 Dec 2026, 03:44 UTC (`date`).

## 0. Two points for the coordinator
1. **The criterion does not give FG.** It shows that one run of the ground model captures in the extension.
   A task in V[G] may read x|d through an enumeration which is not in N[G][b], and then nothing bounds the
   reading. So the row theorems should say `CapturingPrinciple` (internally: a run which captures), not
   `FanGuessingIn`. That suffices: not A and not B follow from `CapturingPrinciple.exists_compactum`.
   "The row with `FanGuessingIn`" would need another argument; I do not have one.
2. **`Forcing/RandomGuess` already has a preservation theorem with fixed bounds** (`TestSystem`, `Free g e n`,
   `FatouAt`, `OneStep`, `Limit`, `Successor`, `Supply`). `FatouAt` plays the part of the tail lemma. It cannot be
   applied as it stands: its names are double sequences indexed by omega x omega. Here the names are
   n -> x'|L_d(n) with L_d cofinal in d = N cap omega1, so L_d is not in any elementary submodel of height d.
   It is the pattern for the iteration theorem, and its tools (`BDef`, `Table`, `exists_game`) are used directly.

## 1. A simplification of the proof (confirmed by Lean for the one-step theorems; see the log)
No model N[b] is needed. Let Seq be the set of finite sequences of a set A in N, and b a branch through Seq with all
b|n in N. Everything in N[b] which the proof uses has the form n -> Phi(b|n) with Phi in N a function on Seq.
* V *covers* N along b: for each Phi in N on Seq whose values are finite sets of size at most w(length), w slow,
  Phi(b|n) is contained in V_n for almost all n.
* A *fan* x in N: a point z in N, and for each t in Seq a condition p_x(t) inside a piece off z of index at
  least length t, and values Psi_x(t), such that p_x(t) decides the names at all t' <= t with value Psi_x(t').
  Existence: interpret below each piece and take limits along an ultrafilter of N on omega (A is uncountable, so
  one convergent subsequence does not do; a set of the ultrafilter for each t does).
* Successors of x: for each t choose in N an extension e(t) of t and a fan x_t below p_x(t), meeting the dense
  set, with e(t) in the given name of a dense subset of Seq. By genericity e(b|k) is an initial segment of b for
  infinitely many k, also with k in the thin set A. The tail lemma applied to
  Theta(t) = union of the Psi_{x_{t|k}}(t), k in A, k <= length t, gives good k.

## 2. Existing declarations used
`PartitionPromise`: `StateTree`, `exists_fused`, `thin_fused`, `near`, `anti`, `apart` (private, by `import all`),
`exists_doubling`, `Thin.of_cuts`, `compat_of_thin`, `cone_le`, `Rows.union`. `PartitionTight/Closure`: `BDef`,
`sep_mem_model`, `exists_mem_model`. `RandomGuess`: `Table`, `omega_in`, `prod_in`; `MillerGame.exists_game` as pattern.
A fan is put into the binary fusion: `false` drops pieces near z, `true` enters a piece.

## 3. Files (`lean/TopologyByExample/Wip/FanCriterion/`) and estimated lines
| file | content | lines |
|---|---|---|
| Tail | tail lemma, thin index sets | 100 |
| PromiseGame | fusion along definable steps for the promises | 350 |
| SacksGame | the same for Sacks forcing | 150 |
| Path, Cover | covering along b, successors of fans (abstract) | 500 |
| PromiseStep, SacksStep | existence of fans in N, one-step lemma | 700 |
| later: Iteration, Run, Rows, Collapse | 3.4-3.5, run from diamond, rows | 3000 or more |

## 4. Log
23 Dec 2026, 04:43 UTC (`date`). The one-step theorems are proved, without sorry, each module with
`lake build --wfail`; axioms propext, Classical.choice, Quot.sound.

| file | main declarations |
|---|---|
| Tail | `eventually_forall_subset`, `exists_infinite_card_le` (now unused: see 2 below) |
| PromiseGame | `exists_follows`: fusion along definable steps |
| GenericRun | `Follows.exists_run` (promises), `Follows.exists_run_sacks` |
| Fan | `Stock`, `Widths`, `Name`, `Fan`, `exists_fan` |
| Guide | `Guide`, `exists_reflecting`, `value_mem`, `Joined`, `exists_joined` |
| FanStep | `Interp`, `Reflects`, `exists_reflects`, `exists_step` |
| Keep | `KeepsGuides`, `keepsGuides_promise`, `keepsGuides_sacks` |

Changes against section 1:
1. *One name with bound 0.* Finitely many names Y_i with bounds m_i are replaced by the single name
   n -> union of the Y_i(n) with n >= m_i. A new name is joined in the same way, from its bound on.
2. *Marked sequences in place of a thin set A.* K is a set of finite sequences; the marked initial segments of b|n play
   the part of A up to n. So the thin set is read from b, as the widths are.
3. *No ultrafilter.* The values of a fan are chosen by length. If every value of a name at t failed in late pieces,
   then finitely many failures would contradict one late piece.
4. *Definability is not a problem.* All choices are made in V; a submodel containing one parameter P reflects them.
   `KeepsGuides` therefore says: there is P such that for all N containing P, and so on.
5. *Sacks forcing* is the stock of conditions (T, empty family).

Not done, and not checked:
* no instance of `Widths` and no existence of a `Guide` is formalised (expected: |X| <= G(t)^(j+1) for subsets of a finite
  set at t, marks where G increases, G >= 2; v by diagonalising over N);
* the iteration theorem. It needs `KeepsGuides` for names for iterands, so P must be chosen as a name for each stage;
* the passage from a P x B-name of a point to `NameOver`; the run from diamond; the rows; the collapse.

## Task C (23 Dec 2026): instances, iteration theorem (`Wip/FanCriterion2`)

**Rejected short cuts.**
1. Coding a guide as a `RandomGuess.TestSystem`: `Good.avoid` controls almost all rows. Here only the rows at marked
   nodes of the path can be controlled, since `v` is slower than every function in `N`.
2. Columns in omega and rows in an uncountable set: works for one name, but in the limit step a name of a table of rows
   cannot be merged into one row in `N`. The index has to be the tree `finSeqs A`.

**Plan.** Names are `RandomGuess.Table P (finSeqs A) B rho D`; `bad` is the set of pairs `(b n, X)` with `X` not
contained in `v n`. Reused as they are: `Start`, `exists_names`, `exists_table`, `Proj`, `proj_stage`, `Fusion` (its
labels are arbitrary), `quot_table`, `exists_eval`, `exists_last_name`, `exists_param_hered`.

| file | content | lines (estimate) |
|---|---|---|
| `TreeTables` | reading a table along the initial segments of a sequence; existence; division at an intermediate stage | 450 |
| `TreeModel` | the same in a submodel | 150 |
| `Instance` | an instance of `Widths`; guides exist | 300 |
| `Push` | the pushing lemma (P) of the report, 3.2 | 400 |
| `Limit` | labels, rules of the fusion, limit step | 500 |
| `Successor` | successor step from the one-step theorem in the extension | 600 |
| `Param` | the parameter of the one-step theorems is explicit | 250 |
| `Iteration` | the theorem | 100 |

Division in the tree version: a node `w` is *bad* below `v` if agreement up to the proper initial segments of `w` is
possible below `v`, and agreement at `w` is not. Below `v` there is at most one bad node on each branch. The new table
follows `E` up to the first bad node, and from there on an interpretation below the condition chosen at that node.

**Result (23 Dec 2026).** The final files in `Wip/FanCriterion2` differ from the plan above: `Tables`, `NameChoice`,
`Branchwise`, `Divide`, `Joint`, `Push`, `Step`, `Good`, `Labels`, `Limit`, `Join`, `Successor`, `Trace`, `Iteration`
(`exists_guide_extend`), `Instance` (`Growth.widths`), `GuideExists` (`Growth.exists_guide`), `Concrete`
(`exists_guide_perfect`). All build with `--wfail`; no `sorry`.

* Widths: a growth function `c` on `finSeqs A`, increasing and unbounded along extensions; `X` has width `j` at `t` if
  it is in the finite pool at `t` and has at most `2 ^ (j * (c t + 1))` elements; marks are the `t` with a new value
  of `c`. The sets are the same in all larger models. `c` may be as slow as the run needs.
* The guide has width `c t + 1` at each `t` on its path.

**Not done.** The run from diamond with `K`; `CapturingPrincipleIn`, sentence and bridge; the rows of cell 12 with a
Souslin tree. Next: fix `A`, the pools and `c` for the run (a level of the path codes `L_d(n)` and `f_d(n)`; `c` below
the double logarithm of `f_d(n)`), construct `K` in the ground model from diamond, and derive capturing in the
extension from `exists_guide_perfect`.

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver.
