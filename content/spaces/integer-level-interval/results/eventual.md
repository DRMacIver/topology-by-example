---
name: Eventual coverage on the integer levels
order: 4
status: lean
lean: TopologyByExample.IntegerLevelInterval.eventualCovers
---
## Statement

The second player can achieve
[eventual coverage of finite sets](../../../theorems/short-words-eventual.md)
with finitely many choices per round.

## Proof

Use the [strategy on the increasing bands of levels](../strategically-k-menger.md).
It uses only that each family catches every finite set, and the
auxiliary strategy on the interval with countable deletions
[allows the whole interval](../../../theorems/countable-errors-strategy.md)
in the families. Every finite set of the integer levels lies in a
band and has finite projection to the interval. Once the band is
large enough and the projected finite set is caught, one of the
selected members contains the given set. Both conditions hold in
every sufficiently late round. $\blacksquare$
