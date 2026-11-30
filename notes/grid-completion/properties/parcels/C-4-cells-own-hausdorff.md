# Parcel C-4: Mysior's space, the non-Urysohn space, the two-limit sequence, the cone

Brief for one agent. Size: **medium** (one medium-hard cell). Depends on: T-K (isolated-points
pseudocompactness theorem), T-P (the Ishikawa direction), F0 (regular-open API).

Read: research §5.3 rows for these spaces; the spaces' pages, results and Lean files
(`Spaces/Mysior.lean`, `Spaces/NonUrysohn.lean`, `Spaces/TwoLimitSequence.lean`,
`Spaces/ConeLexicographicSquare.lean`). Mysior's existing results
(`content/spaces/mysior-space/results/*.md`: wedges, Mysior's lemma) are the model for the hard cell.

## Lean file

`lean/TopologyByExample/Wip/GridCellsOwn.lean`.

## The facts

| space | facts |
|---|---|
| Mysior's space | not ccc; scattered (upper points isolated, base-line points isolated in the base line, then ∞); not pseudocompact (points (−n, 1) are a closed discrete set of isolated points avoiding the tails); **not countably paracompact** (medium-hard, [own]; research §5.3: Ishikawa direction with Fₙ = {(1/k, 0) : k ≥ n}; all but countably many base-line points of (1, 2) lie in every cl Gₙ. Check the argument on paper before formalising; if it fails, report: this cell would then be open) |
| non-Urysohn space | semiregular (check every basic neighbourhood is regular open: **medium**); scattered; **pseudocompact** (continuity at a pole bounds f on all but finitely many columns: **medium**, [own]) |
| two-limit sequence | not semiregular; not extremally disconnected; scattered |
| cone over the lexicographic square | not ccc (an open copy of L × (0,1); L has uncountably many disjoint open intervals) |

## Done when

As C-1.
