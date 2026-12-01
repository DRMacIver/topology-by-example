---
value: true
status: lean
lean: instance
---
At an interior point, open radial intervals form a neighbourhood basis, and each
such interval is arc connected. At a rim point, take a small open arc on the rim
and, on each radius ending in that arc, retain all points above a fixed positive
radius. Every finite intersection of generators containing a rim point consists of
relative Euclidean opens, since interior radial intervals contain no rim point.
The collars are open and form a neighbourhood basis: for a rim point $v$,
choose the arc and $1-a$ sufficiently small and use
$|ru-v|\le(1-r)+|u-v|$, where $a$ is the lower radial bound.

Two distinct points in a collar can be joined by an injective radial path if they lie on
the same radius. Otherwise, join them by radial paths to the rim and an injective
arc along the rim, omitting a radial piece if its endpoint is already on the rim. The path stays in the collar, and its pieces meet only at the
joining endpoints. Thus every collar is arc connected. $\blacksquare$
