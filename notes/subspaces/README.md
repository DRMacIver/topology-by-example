# Subspaces by example

Fix a single inclusion $Y\subseteq X$ with the induced topology. We allow
$Y=\varnothing$, $Y=X$ and $X=\varnothing$. At the checkpoint in this branch
543 signed pairs of an ambient and a subspace property lacked answers.
**36 remain** in the default experiment, of which **three require a proper
inclusion** in the present theory. All three ask for a Dowker subspace.
Every signed pair involving an image property has an example or an exclusion.

These are research counts from the [original experiment](https://github.com/DRMacIver/topology-by-example/pull/1866),
before the [follow-up on Dowker subspaces](dowker.md). The reusable theorems
and many maps are checked in Lean. The inventory includes informal
constructions, and the classification and bounds also rely on external
computations. SAT compatibility by itself
never supplies an example. This experiment changes no canonical content,
awards, site data or ordinary bounds.

| Scope | Lower | Upper |
| --- | ---: | ---: |
| 25 elementary signs at the checkpoint | 260 | 2,517 |
| 25 elementary signs now | 2,463 | 2,463 |
| 553 counted signs at the checkpoint | 9,702 | about $2^{269.31}$ |
| 553 counted signs now | 9,627,991,436,308,450,481 | about $2^{122.76}$ |

See the [elementary classification](core.md), [bounds and their hypotheses](bounds.md),
[restriction theorems](restrictions.md), [map inventory](examples.md),
[Corson subspaces](corson.md) and
[Stonean example](stonean.md). The original [handoff](cloud-prompt.md) describes
the checkpoint on `bc1c08a364f3d55beca7e2b637ebbd1035ff1ab9`.

## What a query asserts

There are two copies of the ordinary vocabulary, including hereditary properties.
Heredity gives $X.P\Rightarrow Y.P$, leaving room for a space failing $P$
which contains a subspace with $P$. Use an embedding from **Y to X** or the
equivalent `contains` relation with arguments **X then Y**. The following
qualifications refer to its image $A$ in $X$.

| Qualifier | Test |
| --- | --- |
| `open` | $A$ is open |
| `closed` | $A$ is closed |
| `dense` | $\overline A=X$ |
| `nowhere-dense` | $\operatorname{int}_X\overline A=\varnothing$ |
| `locally-closed` | $A$ is open in $\overline A$, equivalently open intersected with closed |
| `compact-closure` | $\overline A$ is compact in $X$ |
| `proper` | $A\ne X$ |

Prefix a qualifier with `~` to require its failure on **that very map**.
Omitting it leaves either sign possible. The convenience spelling `clopen`
requires both open and closed. To fail clopenness specify which condition
fails, or take a disjunction. Negating an entire relation denies the
existence of *any* embedding satisfying its list of qualifications.

For instance these two statements are both true.

```text
embeds(open dense ~closed, one-point-space, sierpinski-space)
contains(closed nowhere-dense ~open, sierpinski-space, one-point-space)
```

Their witnesses are different. The conjunction does not give a clopen
singleton. In particular `embeds(~open, one-point-space, sierpinski-space)`
is true and `~embeds(open, one-point-space, sierpinski-space)` is false.
The infix spellings work too, as in
`one-point-space embeds proper open dense in sierpinski-space`.
One can ask for all seven signs together.

```sh
uv run python -m topology_by_example.query --no-sweep --verify \
  'embeds(open dense proper ~closed ~nowhere-dense locally-closed compact-closure, one-point-space, sierpinski-space)'
uv run python -m topology_by_example.query --no-sweep --verify \
  'forall(x,y, (embeds(y,x) & discrete(y) & t-d(x)) -> embeds(locally-closed,y,x))'
```

For an identity, properness fails, nowhere density requires an empty space,
and compact closure requires compactness. The empty image is proper just
when the target is nonempty. A compact target guarantees compact closure
without separation. A closed image has compact closure precisely when its
source is compact. A dense image has compact closure precisely when its
target is compact.

Under composition open, closed, locally closed and dense embeddings each
compose. Either factor being proper or nowhere dense suffices for the
corresponding property of the composite. A dense first image leaves the
closure of the second image unchanged. A dense second embedding reflects
nowhere density. Indeed if a relatively open piece of the middle space
lies in the relative closure of the first image, the corresponding ambient
open set lies in the closure of the composite by density.
A closed second embedding preserves
and reflects compactness of the first closure. An arbitrary second embedding
can destroy it. For example include a singleton in itself, then embed it at
the greatest point of the noncompact space of integer final segments with
a top [described here](core.md). The second image is dense. Conversely an
embedding in a compactification can turn a noncompact closure into a compact one.

The [image rules](../../rust/tbe-query-core/src/image.rs) drive both inference
and proof reconstruction. [Map derivations](../../rust/tbe-query-core/src/maps.rs)
keep the contributing maps and endpoint hypotheses. Consequences are combined
only within a derivation. The serialized fields from older knowledge bases
retain their meaning. For instance `open: false` leaves openness unspecified,
and `not_open: true` requests nonopenness. The Lean statement includes
the requested negative predicates as well as the positive ones.

The seven signs alone have **24 complete patterns**. Projecting the
[elementary examples](core.md) gives all 24. For each of the $3^7$ choices
of positive, negative or unspecified on each sign, the Rust test
`signed_qualifier_laws` checks that the rules detect inconsistency or infer
exactly the common signs of its completions. This completeness test concerns
one image with no hypotheses on its endpoints. It makes no corresponding
claim for arbitrary compositions or formulas with quantifiers.

## Signed-pair results

There are 313 properties per side internally. The default counts 273 on
each side and all seven image signs. Test all four sign assignments for each
pair of different coordinates, omitting pairs entirely on one side from
this report. Signs on the two copies of the same property are included.

| Pair | Example | Excluded | Inherited gap | Other diagonal gap | Proper inclusion required |
| --- | ---: | ---: | ---: | ---: | ---: |
| $X$ by $Y$ | 293,671 | 4,409 | 29 | 4 | 3 |
| $X$ by image | 7,612 | 32 | 0 | 0 | 0 |
| $Y$ by image | 7,639 | 5 | 0 | 0 | 0 |
| Image by image | 78 | 6 | 0 | 0 | 0 |

An **example** has both signs on a single witnessed inclusion. An
**exclusion** is a contradiction from the clauses. For an unanswered
$X.P,Y.Q$, where $P,Q$ already include their signs, test the following.

1. If adding equality is impossible, this is a `gap` requiring a proper
   inclusion.
2. Otherwise test the simultaneous failures of $Y.P$ and $X.Q$.
   If that is impossible, at least one endpoint realizes both $P$ and $Q$
   in any example. Conversely any ordinary example gives the identity.
   Thus an `inherited-gap` is exactly the ordinary existence question,
   even if the endpoint can vary between examples.
3. The remaining `diagonal-gap` entries allow equality in the Boolean theory,
   but the reverse implication above has not been established.

### Measuring the contribution of search

We reran the query `exists(x,y,P(x) & Q(y) & embeds(y,x))` on all 543
missing signed assignments from checkpoint `c43463bd1`. For time limits of
220 and then 1,800 milliseconds, the original search gave 275 yes, no
refutations and 268 unknown after retrying. Initially 43 calls timed out
on this machine. The search timings depend on the load. A recipe records
the two expressions and its goals. The 275 yes answers used 80 ordered
pairs of expressions. On the original theory with only those maps added,
the packing rose from 9,702 to 9,767, and the elementary packing from 260
to 262. This separates the marginal effect of search from later additions.

| Stage on the 543 | Examples from the 343 allowing equality | Examples from the other 200 | Excluded | Unanswered |
| --- | ---: | ---: | ---: | ---: |
| Original engine | 271 | 4 | 0 | 268 |
| Extended engine | 271 | 35 | 30 | 207 |
| Full survey | 310 | 167 | 30 | 36 |

At 220 milliseconds the final search gave 300 yes, 30 no, 123 unknown
and 90 timeouts. Earlier runs had as many as 203 timeouts in this first
pass. After retrying at 1,800 milliseconds the runs agreed on all 543
answers, including the witnesses. Retrying the 207 remaining queries at
7,500 milliseconds changed no answers. The [306 saved goals](query-recipes.tsv)
use 85 pairs of operands. In 266 goals the expressions agree. Distinct
expressions alone do not prove properness. The examples include the copy of
modified Fort space in its closed extension and in its uniform cone.
The survey uses a placement only after rebuilding the operands, checking
their signs without the experimental inclusion rules and recovering a
single applicable embedding. The proof terms of a search and the recipe
replay are two separate checks. Lean checked the original proof text for
each of the 306 positive answers and the 30 refutations against its own
imports. None required additional axioms. These checks certify the answers
to the individual queries. They leave the extra constructions and the
counting arguments to be checked separately.

For example, a product law may give information in both orders of its two
factors. To use the reverse order the proof applies the stated theorem with
the arguments exchanged, then transports the result by the homeomorphism
$X\times Y\cong Y\times X$. A condition on the first factor of the theorem
must then be checked on $Y$. The same reasoning applies to sums and to
wedges at closed points. Testing each of the 88 laws in isolation gave
88 proofs that checked in Lean.

The order in which the rules are tried also affects the length of a
proof. For example, take the product of the Hawaiian earring with the
discrete real line. It is neither semilocally simply connected nor weakly
Lindelöf. The projection onto the second factor suffices for the second
failure. A much longer proof via cardinal bounds had already finished
before the search considered the projection. For large contradictions
the engine now tries the same clauses with the map rules available
earlier and keeps the shorter set of premises.

### Sources of evidence

* The [ordinary theory](../../src/topology_by_example/pair_coverage.py)
  contributes separate copies of its canonical clauses, extra forbidden
  patterns and unconditional catalogue evidence. A CH case split can add
  the disjunction of two conclusions proved on opposite sides. Neither CH
  nor its negation is assumed. The private condition variables of $X$
  and $Y$ are disjoint. An existential witness is kept separate from facts
  on other witnesses. No conditional witness or pair of consistency
  results is used as an unconditional example.
* [Embedding transfers](../../src/topology_by_example/query_relations.py)
  grew from 44 to 296 unconditional records. Operator embedding records went
  from 14 to 19, universal schemes from 8 to 9, concrete placements from
  3 to 19. The [translation](../../src/topology_by_example/subspaces/theory.py)
  preserves image qualifications, signed guards and their endpoint roles.
  A restriction goes from $X$ to $Y$. For transfers in the other direction
  the premise and conclusion swap sides, and the source of the map remains $Y$.
  For example separability of a dense subspace gives ambient separability.
* The remaining clauses express equality, empty and singleton images, and
  elementary image tests. See [the core arguments](core.md),
  [Images](../../lean/TopologyByExample/Theorems/Subspaces/Images.lean)
  and [the experiment endpoint](../../lean/TopologyByExample/Wip/SubspaceExperiment.lean).
  In particular compact sets are closed in KC spaces. Compact neighbourhoods
  of a weakly locally compact subspace are then closed in the ambient space,
  giving local closedness. A locally closed subspace with compact closure
  in a Hausdorff space is open in that compact Hausdorff closure and locally
  compact. Anticompactness makes a compact closure finite. In a $T_1$ P-space
  every countable set is closed, whence countable subspaces are discrete.
  A subspace of a linearly ordered space is generalized ordered by definition.
* The survey starts with 3,539 unconditional named profiles and uses 20,558
  ordinary profiles including constructions. It checks 62,847 placements
  against 57,314 distinct clauses, propagating only consequences of known
  signs. The greedy packing distinguishes 38,998 explicit inclusions.
  The stronger lower bound counts whole families, as explained in [bounds](bounds.md).
  The exclusion report names a sufficient set of clauses for each of the 4,452
  contradictions and checks it with another SAT solver. These explanations
  need not be minimal.

## What remains

Of the 29 inherited questions, three separate Arhangelʹskiĭ's $\alpha$
properties, eight involve failure of realcompactness or hereditary
realcompactness for a metrizable space or a special case, and 18 ask for a
Dowker space with another property. The ordinary evidence has conditional
witnesses for all 29, and conditional exclusions as well for 13. For
example, the discrete space on a measurable cardinal fails realcompactness.
In the absence of measurable cardinals even metrizable spaces are
hereditarily realcompact. The ordinary answers and the assumptions on
each side are available in the gap report.

In the four other cases allowing equality, $Y$ is Dowker and $X$ is
sequential, weakly first countable, locally orderable or symmetrizable.
The first three have conditional ordinary examples. The fourth includes
the recorded question of a [symmetrizable Dowker space](../../content/problems/symmetrizable-dowker.md).
An arbitrary subspace need not inherit the ambient property merely
because an open or a closed subspace does. The status of that ordinary
question does not settle the mixed one.

### A Dowker subspace in one of three ambient classes

A Dowker space here is normal Hausdorff and fails countable paracompactness.
Can such a space occur inside an **Eberlein compactum**, a **Corson compactum**
or a **proximal space**? These are the three gaps forcing a proper inclusion.
The [follow-up on Dowker subspaces](dowker.md) gives obstructions and a
literature search. All three unrestricted questions remain unanswered here.

* The classes are nested in that order by the
  [Eberlein to Corson](../../content/theorems/eberlein-compact-implies-corson-compact.md)
  and [Corson to proximal](../../content/theorems/corson-compact-implies-proximal.md)
  theorems. The last class already has
  [countable paracompactness](../../content/theorems/proximal-implies-countably-paracompact.md),
  which passes to closed subspaces. Hence an example cannot be closed.
  One may replace the ambient space by the closure of the image in all three
  cases. Compact subspaces inherit the defining representation in the first
  two cases, and proximality passes to closed subspaces. Thus dense examples
  suffice. Every candidate subspace is a $W$-space and contains an uncountable
  closed discrete set. In fact, every $T_1$ subspace of
  [countable extent](../../lean/TopologyByExample/Theorems/Subspaces/Proximal.lean)
  in a proximal space is countably paracompact, even without normality.
* In a Corson compactum the subspace is meta-Lindelöf and a
  [D-space in van Douwen's sense](corson.md). The compactum cannot be
  scattered, and the subspace cannot be both locally compact and
  [scattered](../../lean/TopologyByExample/Theorems/Subspaces/Scattered.lean).
  It cannot be separable, since that would confine the supports to a countable
  set of coordinates and give metrizability. In the Eberlein case even the countable
  chain condition would imply metrizability. See
  [Compacta](../../lean/TopologyByExample/Theorems/Subspaces/Compacta.lean).
* A positive answer for either compact class would also answer the recorded
  question about [Dowker subspaces of topological $W$-groups](../../content/problems/w-group-embeddings.md).
  Indeed a [Corson compactum embeds in such a group](../../content/theorems/corson-compact-implies-embeds-in-w-group.md)
  and embeddings compose. That ordinary property is included in the
  wider survey below.
* The [punctured power](examples.md#covering-properties-in-eberlein-compacta)
  shows that even an open dense
  subspace of an Eberlein compactum can fail countable metacompactness.
  It fails normality too. The simpler deleted Fort plank is metacompact.
  Conversely [the Stonean construction](examples.md#stonean-ambient-spaces)
  accommodates a genuine Dowker subspace, even a dense one. It gives no
  Eberlein, Corson or proximal representation.

The follow-up adds three embedding transfers, bringing the count to 299.
The following restrictions of the three questions have negative answers.

```sh
uv run python -m topology_by_example.query --no-sweep --timeout-ms 0 --verify \
  'exists(x,y, embeds(y,x) & proximal(x) & dowker(y) & countable-extent(y))'
uv run python -m topology_by_example.query --no-sweep --timeout-ms 0 --verify \
  'exists(x,y, embeds(y,x) & corson-compact(x) & dowker(y) & scattered(x))'
uv run python -m topology_by_example.query --no-sweep --timeout-ms 0 --verify \
  'exists(x,y, embeds(y,x) & eberlein-compact(x) & dowker(y) & scattered(y) & locally-compact(y))'
```

### Counting the other properties as well

With `--all`, the 633 signs give the following check on the wider vocabulary.

| Pair | Example | Excluded | Inherited gap | Other diagonal gap | Other gap |
| --- | ---: | ---: | ---: | ---: | ---: |
| $X$ by $Y$ | 384,325 | 6,230 | 795 | 493 | 33 |
| $X$ by image | 8,713 | 37 | 0 | 0 | 14 |
| $Y$ by image | 8,745 | 5 | 0 | 0 | 14 |
| Image by image | 78 | 6 | 0 | 0 | 0 |

Here the last column still requires proper inclusion for $X$ by $Y$.
On a pair involving an image sign it just means unanswered.
Of the 1,349 gaps, 1,253 involve failure of `below-measurable`, which
already requires a measurable cardinal. Away from that axis there are four
further pairs requiring a proper inclusion. Two ask for a Dowker subspace of
a space locally modelled on the line or half-line, with no global separation
assumption on the ambient space. Two ask for a cut-point space inside a
Toronto space or a space with only countably many continuous self-maps.
These too are search results. The sum bound here is 28,883,974,291,745,482,257
and the simpler block upper bound is about $2^{245.11}$.

## Reproduction

From the repository root, use the pinned Lean installation and cached
Mathlib as in the [build guide](../../docs/agents/lean.md). The main library
does not import the experimental endpoint.

```sh
uv sync --locked
mkdir -p work/subspaces
(cd lean && lake build --wfail TopologyByExample.Wip.SubspaceExperiment)
uv run python tools/subspaces.py --core-only --core work/subspaces/core.tsv
uv run python tools/subspaces.py --sums-only --sums work/subspaces/moves.tsv
uv run --with pyganak==2.11.0 python tools/subspaces.py \
  --report work/subspaces/pairs.tsv --gaps work/subspaces/gaps.tsv --ordinary \
  --refutations work/subspaces/exclusions.tsv --rules work/subspaces/rules.tsv \
  --cells work/subspaces/cells.tsv
uv run python tools/subspaces.py --all --gaps work/subspaces/all-gaps.tsv
```

Omit `--cells` and the optional dependency for the faster block bound.
Use `--projected-upper` to compute the tighter bound without writing the cells.
The default survey replays the saved recipes. To redo the search, first get
the original questions from the branch checkpoint. The underlying content
and ordinary coverage code are unchanged between these two runs.

```sh
git show c43463bd1:tools/subspaces.py > work/subspaces/checkpoint.py
uv run python work/subspaces/checkpoint.py --report work/subspaces/original.tsv
uv run python tools/subspaces.py --search work/subspaces/original.tsv \
  --timeouts 220 1800 7500 --replies work/subspaces/replies.jsonl \
  --save-recipes work/subspaces/replayed.tsv --verify
uv run python tools/subspaces.py --recipes work/subspaces/replayed.tsv
```

Build the full Lean library before using `--verify`, which checks fresh
positive and negative proof terms. The JSONL keeps timeouts and retries.
Omit `--verify` for a faster exploratory search. The replay checks operands,
signs and maps separately. To test the two implementations use

```sh
uv run pytest -n 0 tests/test_subspaces.py tests/test_subspace_core.py tests/test_query_engine.py
uv run python -m topology_by_example.query --compile-kb work/subspaces/kb.json
TBE_QUERY_KB="$PWD/work/subspaces/kb.json" TBE_VERIFY_LEAN=1 \
  cargo test --manifest-path rust/Cargo.toml -p tbe-query-core -- --test-threads=1
```

With `TBE_VERIFY_LEAN=1` the Rust integration tests also check the proofs
against the compiled library.

This note was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
