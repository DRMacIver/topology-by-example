# Large spaces with finitely many orbits

The [frontier](frontier.md) listed twelve missing assignments combining a torsion
homeomorphism group and finitely many homeomorphism orbits with the failure of a
third property. The two spaces below fill all twelve in ZFC.

## Why the incidence construction does not extend directly

The countable [incidence spaces](../../content/families/incidence-spaces/index.md) recover the
difference of two points, up to inversion, from the number of blocks through both. These numbers are finite
and must be different for different differences. So the group is countable, and
counting blocks cannot work for a larger group.

The replacement is an order that uses only four relations. Let $I$ be a well-ordered set
in the order type of an infinite cardinal, and let $G$ be the group of finite subsets of two copies of $I$ under
symmetric difference. Record when two elements of $G$ differ by one element of the first copy, by
one element of the second copy, or by a pair $\{i,j\}$ with $i\le j$ taken from the first and
second copies in that order. The first two relations reduce a symmetry to a translation
followed by permutations of the two copies. The third recovers the order of $I$. A well-order is rigid, so
only translations remain. Four levels of an order record these relations together with
equality, and every translation has order at most two.

## The two spaces

Any topology that is invariant under translation and has this specialization order inherits a
torsion homeomorphism group and finitely many orbits.

* [Countably generated closed sets](../../content/spaces/finite-subset-order/index.md). The proper
  closed sets are the lower sets below countable sets. Compact sets have finitely many minimal
  points, which controls the compact-open topology and maps from compact Hausdorff spaces.
* [Coded limits](../../content/spaces/finite-subset-limits/index.md). The order alone forces real functions to
  be constant. So add an isolated point for each element of $G$, converging to the third level
  along translates of a set of labels. The labels code every countable subset of $G$
  uncountably often. This uses $|I|^{\aleph_0}=|I|$. A homeomorphism is then a translation up to
  finitely many isolated points. A group topology on the lowest level destroys radiality.

Both take $|I|=2^{2^{\mathfrak c}}$.

| Failing property | Space |
| --- | --- |
| `cardinality-at-most-2-to-c` | both |
| `compact-open-homeo-group`, `countable-pi-character`, `k2-space` | `finite-subset-order` |
| `cozero-complemented`, `countable-extent`, `density-at-most-c`, `finitely-generated-fundamental-group`, `locally-connected`, `meta-lindelof`, `radial`, `weakly-lindelof` | `finite-subset-limits` |

The replay was run at revision `d088e5e1` with
`--extension-faces 4 --addition torsion-homeomorphism-group`
(input fingerprint `d4db6a28f58f0a622c0486d4232a473917f3b0ffabebe648abe61b90e94424cd`).

| Properties in the face | Faces | Every assignment has a witness | An assignment is missing | Waiting on a smaller face |
| ---: | ---: | ---: | ---: | ---: |
| 3 | 768 | 740 | 28 | 0 |
| 4 | 9,444 | 6,863 | 1,607 | 974 |

Before the two spaces, 728 of the three-property faces were complete. The 28 that remain lack 30
assignments between them, and none involves finitely many orbits. All twenty candidate extensions
of the size-34 cube by the torsion property are still undecided, so no larger cube follows yet.

This note was written by Claude (Anthropic's AI model) working under the direction of David R. MacIver.
