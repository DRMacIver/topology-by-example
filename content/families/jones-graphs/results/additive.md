---
name: 'An additive Jones graph failing countable dense homogeneity'
order: 26
status: lean
lean: TopologyByExample.JonesGraph.exists_additive
references:
  - source: van-mill-reed-1990-open-problems
    locator: 'Fitzpatrick and Zhou, Chapter 15, pp. 254–255'
    note: 'The authors attribute a ZFC example of a Jones group failing countable dense homogeneity to Saltsman.'
---
## Statement

There is a Jones graph which is a rational vector subspace and fails
countable dense homogeneity.

## Proof

Use the second [construction](construction.md). Its graph is a rational
vector subspace and excludes every eligible linear relation. This
[prevents countable dense homogeneity](../values/not-cdh-linear.md). $\blacksquare$
