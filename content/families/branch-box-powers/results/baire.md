---
name: 'Closed copies of Baire space'
order: 8
status: lean
lean: TopologyByExample.BranchBox.closed_pack
---
## Statement

Prescribe any sequence of words, give position $n$ level
$n$ and vary just the data. This gives a closed copy of
[Baire space](../../../spaces/baire-space/index.md) in $X_A$.

## Proof

Reading the data is continuous into the ordinary product.
In the opposite direction each bound restricts only finitely
many data and all tests are constant on the copy. Thus the
map is an embedding. The range is closed since a wrong level
or word can be detected at a single position.

If the prescribed words come from a tested branch, the copy
is also open. Requiring the given levels and success at every
position for that one test specifies the entire copy.
$\blacksquare$
