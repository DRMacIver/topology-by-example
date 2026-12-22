# Connector extensions in the torsion search

Start with [van Mill’s Boolean group](../../content/spaces/van-mill-boolean-group/index.md).
Its homeomorphisms act transitively and have finite order. We want to
retain these finite orders and keep the number of orbits finite while
making the fundamental group large.

In the [connector extension](../../content/operators/connector-extension.md)
each index gives a path between two common points. To test the contribution
of one index, put its connector on one side of a pseudocircle and all
the other connectors on the other side. This gives a
[surjection to the integers](../../content/theorems/connector-extension-loops.md)
which vanishes on every loop missing that connector. Every finite list of
loops misses some connector. The tips also force a cover witnessing the
[failure of weak Lindelöfness](../../content/theorems/connector-extension-weakly-lindelof.md).

There are two ways to compare inputs. A homeomorphism lifts, and for
nontrivial $T_1$ inputs every self-homeomorphism of the extension arises
this way. For homotopy equivalence even a bijection of sets suffices.
After [deforming onto the connectors and their endpoints](../../content/theorems/connector-extension-core.md),
[any function can relabel the connectors continuously](../../content/theorems/connector-extension-relabel.md).

## Replay

Use the twenty orbit projections in David R. MacIver’s
[extension search](growth.md). The extra sums below test several other
properties while retaining the torsion group condition. The inputs and
their signs are checked by the standard supplier machinery.

~~~sh
J='connector-extension(van-mill-boolean-group)'
uv run python tools/grow_cubes.py --no-seeds --steps 10000 --greedy 16 \
    --triple-bound 1 --catalogue-bound --euler-maxima --extend-maxima \
    --euler-layer 33 --layer-joins --extension-faces 4 --addition torsion-homeomorphism-group \
    --supplier "$J" \
    --supplier "sum($J,incidence-abelian-torsion-plus-van-mill-boolean-group)" \
    --supplier "sum($J,incidence-fan)" \
    --supplier "sum($J,antipodal-sign-triples)" \
    --supplier "closed-extension($J)" \
    --supplier "sum($J,closed-extension-of-two-copies-of-van-mill-boolean-group)"
~~~

On the catalogue at `25ea219b77` with this extension, replaying the
twenty original projections with these suppliers fills 8,063 of
9,444 four-property faces containing torsion. The starting catalogue
filled 8,036. The number of missing assignments falls from 2,127 to
2,044. The counts concern the smaller faces of proposed extensions.
They give no increase in the dimension of a full cube.

Written by OpenAI Codex (GPT-6) under the direction of Evgenii Pavlov (@ep599).
