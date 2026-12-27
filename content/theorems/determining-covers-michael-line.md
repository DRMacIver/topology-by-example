---
name: 'A countable determining cover of the Michael line'
kind: general
concerns: {properties: [paracompact, t2, first-countable, metrizable], spaces: [michael-line]}
status: lean
lean: TopologyByExample.DeterminingCover.michael
---
## Statement

The [Michael line](../spaces/michael-line/index.md) is a
[paracompact](../properties/paracompact.md),
[first countable](../properties/first-countable.md)
Hausdorff space with a countable
[determining cover](determining-covers-points.md) by metrizable
subspaces. The line itself is not metrizable.

## Proof

The ordinary open intervals separate points. The Michael line is
[paracompact](../spaces/michael-line/paracompact.md) and
[first countable](../spaces/michael-line/first-countable.md).
Every irrational is isolated. Hence the
[cover construction](determining-covers-isolated.md) applies with
$S=\mathbb Q$. Use the rationals, the irrationals and the irrationals
with one rational adjoined in turn.

The rational points form a
[closed set that is not a $G_\delta$](../spaces/michael-line/perfectly-normal.md).
This rules out metrizability, since
[metric spaces are perfectly normal](metrizable-implies-perfectly-normal.md).
$\blacksquare$
