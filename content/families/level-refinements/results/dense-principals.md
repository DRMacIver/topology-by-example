---
name: Density of the principal ultrafilters
order: 4
when: [bounded-principals]
status: lean
lean: TopologyByExample.LevelRefinement.Beta.dense_principals
---
## Statement

If $h$ is bounded on $D$, the principal ultrafilters are dense in $X_h$.

## Proof

The [closure of $D$ is unchanged](bounded-closure.md). In the ordinary
topology every nonempty basic clopen $\widehat A$ contains $\hat n$
for any $n\in A$. Hence the ordinary closure of $D$ is all of
$\beta\mathbb N$. $\blacksquare$
