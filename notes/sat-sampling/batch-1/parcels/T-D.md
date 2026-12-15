# Parcel T-D: theorems of `D-generalized-metric`

Follow `CONDITIONS.md` in this directory. Parcel name for paths: `D` (`staging/theory/sat-D/`,
`lean/TopologyByExample/Wip/SatD*.lean`). Results file: `notes/sat-sampling/results/D-generalized-metric.md` (and its
`.check.md`, which wins where they differ).

Formalise and stage, as theorem records, the results below (index = position in the results file's JSON
list; the combination is the forbidden one, so read it as an implication). Spaces and values on spaces are
other parcels' work.

- [0] Semimetrizable normal spaces are perfectly normal (semimetrizable spaces are semi-stratifiable, so closed sets are G-delta).
  - forbidden: normal, not perfectly-normal, semimetrizable
- [1] Collectionwise normal semimetrizable spaces are paracompact (semi-stratifiable implies subparacompact; CWN + subparacompact + T1 implies paracompact).
  - forbidden: collectionwise-normal, not paracompact, semimetrizable
- [2] Hereditarily collectionwise normal semimetrizable spaces are hereditarily paracompact.
  - forbidden: hereditarily-collectionwise-normal, not hereditarily-paracompact, semimetrizable
- [4] Hausdorff symmetrizable Frechet-Urysohn spaces are semimetrizable.
  - forbidden: frechet-urysohn, not semimetrizable, symmetrizable, t2
- [5] Separable subspaces of topological W-groups are pseudometrizable (countable W-spaces are first countable; closure of a first countable subgroup is first countable).
  - forbidden: embeds-in-w-group, not pseudometrizable, separable
- [6] Countable W-spaces are first countable.
  - forbidden: countable, not first-countable, w-space
- [7] A well-based space with G-delta points is first countable.
  - forbidden: not first-countable, gdelta-points, well-based

You own every semimetrizable result: semimetrizable ⇒ semi-stratifiable ⇒ closed sets G_δ and subparacompact; + normal ⇒ perfectly normal; + collectionwise normal ⇒ paracompact; + hereditarily collectionwise normal ⇒ hereditarily paracompact. The rejected claim (index 3, "⇒ σ-space") is out of scope.

This brief was written by Claude (Anthropic's AI model) working under the direction of David R. MacIver,
who reviews it and is responsible for it.
