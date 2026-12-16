# Main-property triples after PR #895

Keep all 297 signed queries in [the original list](../narrow/triples.csv)
fixed. The multiplicities count hits in a sample and do not weight coverage.
On the local merge at 43d4e8392 a first replay of the existing pair recipes,
catalogue evidence and study constructions produced 67 witnesses. A search
of disjoint sums and products with three large spaces produced 126 further
hits. Those were exploratory counts. The [final replay](README.md) uses
only the canonical evidence and 42 chosen recipes, with an additional
comparison to the broader search including the consolidated solutions.

The coordinator owns the replay, operator search, remaining assignments and
integration. Independent work on [dispersion](parcels/dispersion.md),
[category](parcels/category.md) and [ultrafilters](parcels/ultrafilters.md)
investigates the indicated families. Treat proposed constructions as
unverified until proved. Check for duplicate coverage and keep a witness
separate from any relative consistency assertion.

## Punctured continuum cube

[Verified ZFC example](../../../../content/spaces/punctured-continuum-cube/index.md)
for local relative compactness with failure of countable
metacompactness, and each of separability, ccc and pseudocompactness.
Remove zero from the unit interval power indexed by the unit interval.
The separability and weak local compactness proofs already occur in the
library. For an unbounded continuous real function, take open sets
on which the absolute value exceeds each successive natural number. Choose
a nonempty cylinder in each. Restrict to a compact face fixing to one a
coordinate missed by every cylinder. The restriction is still unbounded.

The diagonal sequence line has a base of continuum many compact open sets.
In its one-point compactification they are clopen. Their indicators separate
all points including infinity and give an embedding into the cube taking
infinity to zero. Its compact image is closed, so after deleting zero a
closed copy of the line remains. Countable metacompactness would pass to it.

## Second countability after adding Cohen reals

This is an informal exploration of the other direction of TBE-OP-4858.
The [formal exclusion](../../../../content/theorems/ch-second-countable-biconnected-implies-countable-dispersion-set.md)
uses CH. The model below shows why simply raising the continuum by adding
Cohen reals is unlikely to produce the opposite example. The model
calculation has no role in the ledger.

Work over GCH. Put $\kappa=\omega_2$ and force with finite partial
functions from $\kappa$ to $2$, ordered by extension. The forcing is ccc
by the Δ-system lemma. Partition the coordinates into $\kappa$ countably
infinite blocks to obtain $\kappa$ distinct Cohen reals. Counting nice
names using $\kappa^\omega=\kappa$ gives the opposite bound on the
continuum.

In the extension fix a sequence of reals $(r_\xi)_{\xi<\mu}$ with
$\mu\le\kappa$ and an arithmetic relation $R$ on pairs of reals. There is
a single colouring of $\mu$ with two colours such that for **every** real
$s$ the trace
$$
T_s=\{\xi:R(r_\xi,s)\}
$$
contains both colours whenever it is uncountable. In fact both colours
occur uncountably often in each such trace.

To see this, work below a condition deciding the length and choose nice
names for the individual codes. Their supports $S_\xi$ are countable.
Recursively choose distinct coordinates $j_\xi$ outside $S_\xi$ and the
domain of the condition. Colour index $\xi$ by the bit at $j_\xi$.
If some condition forces an uncountable trace with at most countably
many occurrences of one colour, strengthen it to decide which colour
and take a name for an enumeration of the exceptions. By ccc their
indices lie in a ground-model countable set. The parameter $s$ has a name
supported on countably many coordinates $T$. There is an extension forcing
membership in the trace of a specific index outside the countable exception
set whose $j_\xi$ misses $T$ and the domain of the strengthened condition.
Flipping this bit fixes the condition and the two names involved in the
membership test. Consequently either colour can be forced there while
retaining membership, a contradiction.

Now suppose $X$ were second countable and biconnected without a countable
dispersion set. The part of the formal argument preceding the use of CH
gives a nondegenerate connected subspace $C$ such that, for every pair of
open sets $U,V$ meeting it,
$$
C\cap((U\cap V)\cup(X\setminus(U\cup V)))
$$
is uncountable. Code a point by its membership in a fixed countable base.
Keep up to $\aleph_1$ representatives of each pattern, retaining the
uncountability of each displayed set even without $T_0$. There are at
most $\kappa$ representatives. Membership in a displayed set is arithmetic
in the point code and a real coding which basic sets form $U$ and $V$.
Apply the colouring argument. Both colours occur in every displayed set,
so neither colour class admits a separation. Both have more than one point,
contradicting biconnectedness.

This particular splitting argument need not work for arbitrary uncountable
traces in every model. Under Martin's axiom for σ-centred orders and
$\neg\mathrm{CH}$, take $\aleph_1$ points of the Cantor set. Each subset
is relatively $F_\sigma$ by applying the [compact covering lemma](scattered.md)
to its singletons with the other points as obstacles. In every colouring,
an uncountable colour class therefore contains an uncountable relatively
closed set. A single colouring cannot split all such closed traces.
Constructing a connected space with the necessary family of separators
would be a further step. No independence conclusion follows.

This note was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver, who reviews it and is responsible for it.
